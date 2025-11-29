#set page(
  margin: 1in,
  header: none,
  footer: none,
  numbering: "1"
)
#set heading(numbering: "1.1")

#show title: set text(size: 24pt, weight: "bold")
#show title: set align(center)

#align(center)[

// 1. University and Faculty Name at the Very Top
#v(1cm) // Small vertical space after margin
#text(size: 17pt)[
    Slovenská technická univerzita v Bratislava \
    Fakulta informatiky a informačných technológii \
    BIT - Information Technologies Security
]

// Add significant vertical space to push the topic and author to the middle
#v(4cm)

// 2. Topic Name in the Middle in Bold
#title[
  Software-implemented detection and mittigation of bit-flips in DRAM caused by rowhammer attacks
]

#v(4cm)

This project will explore the rowhammer attack vector and analyze the various ways it can effect the target system, with special focus on embedded RISC-V processor. For the purposes of the project, we will only be considering the scenario where the attacker has direct physical access to the target hardware, this means the project only focuses on detection and mittigation of attacks without the possibility of prevention. We will also assume the system does not contain any special hardware capabilities and that it does not implement memory error correction via ECCs or otherwise. Attack mittigation will be implemented entirely in software. Due to the selected scenario and constraints, the goal of the project will not be to prevent the system from crashing during a rowhammer attack, but rather to safeguard sensitive data against unauthorized access.

// Add flexible space to push the last element (supervisor) to the bottom
#v(1fr)

// 5. Name of the Thesis Supervisor at the Bottom Left
// We use a block and alignment setting to place it specifically at the bottom-left.
#align(left)[
  #text(size: 12pt)[
    *Filip Ďuriš*
  ]
]

#align(right)[
  #text(size: 12pt)[
    *November 28, 2025* \
  ]
]
]

#pagebreak()

#outline()

#pagebreak()

= Introduction

== Rowhammer attack

Rowhammer is a hardware-based attack that exploits a vulnerability in modern DRAM memory chips. Because DRAM cells are packed very tightly, repeatedly and rapidly accessing (or "hammering") one row of memory can cause electrical interference that flips bits in adjacent rows. This means an attacker can manipulate data in memory without directly accessing it, potentially breaking system security boundaries. For example, in a common Rowhammer attack, a malicious program repeatedly reads from two memory rows surrounding a protected row containing page table entries. After enough hammering, one or more bits in the protected row may flip—such as turning a “0” into a “1”—allowing the attacker to modify the page table and gain elevated privileges like root access. This makes Rowhammer especially dangerous because it can bypass traditional software-based protections entirely by exploiting the underlying hardware.


== Environment

The main focus of this project will be on embedded devices that run an RTOS (such as FreeRTOS). On these devices, the threat of RowHammer attacks is even higher and often more dangerous than on other systems due to various reasons:

#table(
  columns: 2,
  align: (left, left),
  stroke: none,
  fill: (_, row) => if calc.odd(row) { luma(240) } else { white },
  table.header(
    [*#text(weight: 700)[Factor]*],
    [*#text(weight: 700)[Why RowHammer is particularly severe on RTOS devices]*]
  ),

  [1. Extremely old or unmitigated DRAM],
  [Most Cortex-M7/M33/A53/A55-class MCUs and MPUs in RTOS products still ship with LPDDR3, LPDDR4, or early LPDDR4X from 2016–2021 that have zero TRR or very weak TRR.],

  [2. No ECC whatsoever],
  [99.9 % of RTOS devices use cost-optimized non-ECC DRAM. One RowHammer-induced bit flip = immediate silent corruption.],

  [3. No memory protection at all],
  [Many RTOS configurations run everything in privileged mode or with the MPU completely disabled or weakly configured → a single bit flip in a function pointer, jump table, or task control block instantly gives full system compromise.],

  [4. Static memory layout],
  [RTOS applications typically have fixed, non-randomized addresses (no ASLR/KASLR). Attackers know exactly where page tables, TCBs, or secure boot keys live.]
)
== Goals

The goal of this project will be to develop a set of software-implemented tools capable of detecting and mittigating bit-flips in DRAM caused by rowhammer attacks. The implementation will be done on a RISC-V platform simulated via ModelSim. The implementation will use FreeRTOS as the basis to modify and build upon, however, certain aspect of the tooling will be OS agnostic.

= Implementation

== Checkpoint system

Checkpoint system is the backbone of the attack mittigation. It allows us to set an arbitrary point the system can roll-back into if an error is detected. 

#figure(
```rust
let result = checkpoint(NUM_RETRIES, || {
  // Checkpoint block to be executed within the checkpoint context
  ...
  Ok(())
});

match result {
  Ok(_) => println!("Checkpoint executed successfully!"),
  Err(e) => println!("Error: {}", e),
}
```,
caption: "Example of using the checkpoint function"
)<fig_checkpoint>


When `checkpoint` is called, the state of all CPU registers is saved into a protected data segment. The checkpoint block is then executed, should an error be encountered, the registers are restored to their previous state and the block is retried if NUM_RETRIES is set.

This system does not however make any guarantees about the state of memory. If the underlying error stems from a variable outside of the checkpoint context, the repetion of the checkpoint block will not solve our issue. For this reason, using checkpoint is best done without many any assumptions about the state of memory outside of the checkpoint block.

Checkoint system is also merely a form of "backwards" or "rollback" mittigation, it does not help detect errors on its own.

== Memory duplication/triplication

In order to be able to detect corruption of memory we employ the method of storing multiple copies of the same variable and comparing the copies to ensure validity. If we merely care about ensuring a variable has not been tampered with, storing two copies is sufficient, however, if we want to be able to determine which value is correct, in the case of corrupting, at least 3 copies are necessary.

Since this method effectively doubles or even triples the memory requirements, it is recommended to only use it for critical, long-lived variables.

#figure(
```rust
pub fn fib_multivar(n: u32) -> Result<u32, ()> {
    let mut a   = MultiVar::new(0);
    let mut b   = MultiVar::new(1);
    let mut tmp = MultiVar::new(0);

    for _ in 0..n {
        if tmp.edit(|t| *t = *a).is_err() {
            return Err(());
        }

        if a.edit(|a| *a = *b).is_err() {
            return Err(());
        }

        if b.edit(|b| *b += *tmp).is_err() {
            return Err(());
        }
    }
    Ok(*a)
}
```,
caption: "Fibonacci sequence function using variable triplication" 
)<fig_multivar>

== CFCSS (Control-flow Checking via Software Signatures)

CFCSS is a method which allows us to protect critical parts of the program from unintended control-flow transitions

#figure(
```rust
#[cfcss_root]
pub mod cfc {
    #[entry]
    pub fn entry_point() {
        println!("This is the only function that can be called directly!");
        second();
        third();
    }

    // Critical function 1
    pub fn second() {
        println!("Can only be called from `entry_point`!");
        third();
    }

    // Critical function 2
    pub fn third() {
        println!("Can only be called from `entry_point` and `second`!");
    }
}
```,
caption: "Example of using CFCSS macro to protect the control flow"
)

= Testing



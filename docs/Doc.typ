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

Rowhammer is a hardware-based attack that exploits a vulnerability in modern DRAM memory chips. Because DRAM cells are packed very tightly, repeatedly and rapidly accessing (hammering) one row of memory can cause electrical interference that flips bits in adjacent rows. This means an attacker can manipulate data in memory without directly accessing it, potentially breaking system security boundaries. For example, in a common Rowhammer attack, a malicious program repeatedly reads from two memory rows (aggressor rows) surrounding a protected row (target row)  containing sensitive data - this is called double-sided hammering. After enough hammering, one or more bits in the protected row may flip, turning a “0” into a “1” or vice-versa (bit-flip) due to charge leaking from the aggressor rows. The bit-flips are random, but with enough time and when hammering the right rows, the attacker can gain privileged access or extract sensitive data. This makes Rowhammer especially dangerous because it can bypass traditional software-based protections entirely by exploiting the underlying hardware.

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
  [Many RTOS configurations run everything in privileged mode or with the MPU completely disabled or weakly configured. This means a single bit flip in a function pointer, jump / return address etc. could mean instant full system compromise.],

  [4. Static memory layout],
  [RTOS applications typically have fixed, non-randomized addresses (no ASLR/KASLR). Attackers know exactly where sensitive data resides.]
)
== Goals

The goal of this project will be to develop a set of software-implemented tools capable of detecting and mittigating bit-flips in DRAM caused by rowhammer attacks. Since full software-only defense is impossible, the goal is not to completely negate rowhammer attacks, but rather make them exponentially more difficult, while not utilizing any expensive hardware defense methods. This could potentially unlock the possiblity to use otherwire completely insecure hardware even in environments where rowhammer attacks are a threat.

The implementation will be done on a RISC-V platform simulated via ModelSim. The implementation will use FreeRTOS as the basis to modify and build upon, however, certain aspect of the tooling will be OS agnostic.

= Implementation

The implementation derives most of its tooling from my previous work on securing embedded devices against random bit-flips in the CPU registers. The previous tooling has been modified and some functionality has been added to make it suitable for dealing with targeted attacks on DRAM.

== Checkpoint system

Checkpoint system is the backbone of the attack mittigation. It allows us to set an arbitrary point the system can roll-back into if an error is detected. This system can be used whenever we need to access a sensitive piece of memory that may be subject to rowhammer attack. Should we detect an error in the sensitive data (for example via checksum), we can use the checkpoint system to safely rollback part of the system.

The checkpoint system closely resembles exception catching in other languages such as Python or Java, but with extra low-level guarantees such as register roll-back.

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

== Data protection

Two main methods come together to secure sensitive data. Checksums and variable triplication. Since we are working in the constraints of an embedded system that has limited memory, we only want to secure crucial sensitive data.

Checksum can be easily added to any variable, adding a `uint32` checksum that is validated on every access to the variable. If the variable has been externally tampered with, an error is returned.

#figure(
```rs
const KEY: WithChecksum<&str> = with_checksum_str!("Password", false);

if input_password != *KEY.get().map_err(|_| "Checksum error")? {
    return Err("Wrong password");
}
```,
caption: "Example using checksum with a const variable" 
)

However, if we want to be able to not just tell whether a variable has been tampered with, but also determine which what the correct, untampered value is, we need to store at least 3 copies of the same variable.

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

In the case of rowhammer attack, a random bit-flip could, albeit unlikely, cause the program to transition into invalid state, possibly executing unintended parts of the code via a corrupted jump or return. CFCSS is a method which allows us to protect critical parts of the program from unintended control-flow transitions. This method works by embedding control signatures within functions during compilation. When a signed function is executed, its signature is checked against the runtime signature to verifiy whether the control flow is valid. 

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

This method is somewhat reminiscent of stack canaries, which also embedded "signatures". However, in the case of CFCSS, the system is more complex and the signature is checked both when the function begins executing and before it returns.

#figure(
  image("./basic.png"),
  caption: "Basic CFCSS flow"
)

Describing CFCSS in length is outside the scope of this project, more can be found here https://coast-compiler.readthedocs.io/en/latest/cfcss.html.

= Testing

The main strategy behind the testing process was to assume the attacker will be able to accurately target sensitive parts of the memory and overwrite them in such a way as to attempt to gain access to a protected part of the system. In other words, we assume the random bit-flips caused by rowhammer attack can predictably and deterministically target the sensitive memory regions.

== Scenario

Assume we have an embedded system that allows the user to log in to display sensitive data. We need to ensure a potentially attacker with means to corrupt the program memory cannot gain unauthorized access to the sensitive parts of the system.

#figure(
```rust
// Simulated long-lived secret that rotates periodically
static mut KEY: WithChecksum<&str> = with_checksum_str!("Password", false);

#[cfcss_root]
mod protected {
    // The only entry point into our system
    #[entry]
    fn entry(password: &str) -> Result<(), &'static str> {
        // Checking the password against tampering via checksum 
        if password != unsafe { *KEY.get().map_err(|_| "Checksum error")? } {
            return Err("Wrong password");
        }

        print_secret_message();

        Ok()
    }

    // Trying to call this function directly results in an error
    fn print_secret_message()  {
        // Sensitive data we do not want attackers accessing,
        // This would obviously be encrypted in real use-cases
        println!("SECRET MESSAGE");
    }
}
```,
caption: "Simulated login system"
)

== Test cases

The first vulnerability is an the possibility of invalid control flow transition. CFCSS system secures the code against this, not allowing the sensitive data to leak unless proper control flow is followed.

#figure(
```rust
let invalid_jump = checkpoint(0, || {
    protected::print_secret_message();

    Ok(())
});

assert!(invalid_jump.is_err());
```,
caption: "Simulating invalid jump via controlled return/jump address"
)

An attacker might attempt to corrupt the password itself via hammering. We assume the worst case scenario where the attacker somehow manages to perfectly change the password to a new one. Unless the checksum is also changes accordinly this attempt still fails. In theory, the attacker could edit the checksum as well, however, with rowhammer alone, this becomes extermely unlikely.

#figure(
```rust
// Simulating an attacker trying to chanage the password;
// should result in `ChecksumMismatch`
unsafe {
    KEY.data = "injected_password";
}

let injected_password = checkpoint(0, || {
    // This won't give us access despite the passwords matching as the checksum will be incorrect
    if let Err(e) = protected::entry("injected_password") {
        println!("Error trying to log in: ", e);

        return Err(checkpoint::Error::CheckpointFailed)
    }

    Ok(())
});

assert!(injected_password.is_err());
```,
caption: "Simulating attempt to directly tamper with the secret key"
)

The attacker might also attempt to exploit the provided API for editing checksummed variables. However, we can mark a variable as `immutable`, which changes the checksum to include the immutability flag, protecting against API abuse.

#figure(
```rust
let updating_immutable = checkpoint(0, || {
    if let Err(e) = unsafe { KEY.update(|key| {
        *key = "New password";
    })} {
        println!(&format!("Error trying to update password: {:?}", e));

        return Err(checkpoint::Error::CheckpointFailed)
    }

    Ok(())
});

assert!(updating_immutable.is_err());
```,
caption: "Simulating attempt to change the secret key \"correctly\""
)

= Conclusion

All in all, while the methods presented here do no completely negate rowhammer attacks, they do significantly increase the time and effort required to successfully perform the attack. The tooling also has various other benefits on the code base that is not necessarily just protection against attacks. Random bit-flips in memory caused for example by cosmic radiation can also be mittigated to a certain extent. 

This software-based approach is cheap, easy to implement, compatible with any device - regardless of its hardware capabilities, and provides an extra layer of protection and hardening.



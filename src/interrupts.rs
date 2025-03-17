use core::arch::asm;
use riscv::interrupt::Interrupt;
use riscv::interrupt::machine::Interrupt::{MachineExternal, MachineSoft, MachineTimer};

use crate::println;

#[riscv_rt::core_interrupt(Interrupt::SupervisorSoft)]
fn supervisor_soft() -> ! {
    println("SupervisorSoft Interrupt");
    panic!("SupervisorSoft Interrupt");
}

#[riscv_rt::core_interrupt(MachineSoft)]
fn machine_soft() -> ! {
    println("MachineSoft Interrupt");
    panic!("MachineSoft Interrupt");
}

#[riscv_rt::core_interrupt(Interrupt::SupervisorTimer)]
fn supervisor_timer() -> ! {
    println("SupervisorTimer Interrupt");
    panic!("SupervisorTimer Interrupt");
}

#[riscv_rt::core_interrupt(MachineTimer)]
fn machine_timer() -> ! {
    // println("MachineTimer Interrupt");

    unsafe { asm!("j freertos_risc_v_mtimer_interrupt_handler") }

    println("MTI we shouldn't be here!");

    panic!("MachineTimer Interrupt");
}

#[riscv_rt::core_interrupt(Interrupt::SupervisorExternal)]
fn supervisor_external() -> ! {
    println("SupervisorExternal Interrupt");
    panic!("SupervisorExternal Interrupt");
}

#[riscv_rt::core_interrupt(MachineExternal)]
fn machine_external() -> ! {
    println("MachineExternal Interrupt");
    panic!("MachineExternal Interrupt");
}

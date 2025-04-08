use core::arch::asm;
use riscv::interrupt::Interrupt;
use riscv::interrupt::machine::Interrupt::{MachineExternal, MachineSoft, MachineTimer};

use crate::println;

#[riscv_rt::core_interrupt(Interrupt::SupervisorSoft)]
fn supervisor_soft() -> ! {
    panic!("SupervisorSoft Interrupt");
}

#[riscv_rt::core_interrupt(MachineSoft)]
fn machine_soft() -> ! {
    panic!("MachineSoft Interrupt");
}

#[riscv_rt::core_interrupt(Interrupt::SupervisorTimer)]
fn supervisor_timer() -> ! {
    panic!("SupervisorTimer Interrupt");
}

#[riscv_rt::core_interrupt(MachineTimer)]
fn machine_timer() -> ! {
    panic!("MachineTimer Interrupt");
}

#[riscv_rt::core_interrupt(Interrupt::SupervisorExternal)]
fn supervisor_external() -> ! {
    panic!("SupervisorExternal Interrupt");
}

#[riscv_rt::core_interrupt(MachineExternal)]
fn machine_external() -> ! {
    panic!("MachineExternal Interrupt");
}

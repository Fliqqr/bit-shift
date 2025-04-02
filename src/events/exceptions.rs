use alloc::format;
use core::arch::asm;
use riscv::interrupt::machine::Exception::MachineEnvCall;
use riscv::{
    interrupt::Exception,
    register::{
        mcause::{self},
        mepc, mstatus,
    },
};
use riscv_rt::TrapFrame;

use crate::checkpoint::return_to_checkpoint;
use crate::{panic, println};
// use crate::safe::return_to_checkpoint;

fn printtrap_frame(trap_frame: &TrapFrame) {
    let mcause = mcause::read();
    let mstatus = mstatus::read();
    let mepc = mepc::read();

    println(&format!(
        "Exception - mcasue: {} mstatus: {:?} mepc: {:x}",
        mcause.code(),
        mstatus,
        mepc
    ));

    println("--TRAP FRAME--");

    println(&format!("ra: {:x}", trap_frame.ra));

    println(&format!("t0: {:x}", trap_frame.t0));
    println(&format!("t1: {:x}", trap_frame.t1));
    println(&format!("t2: {:x}", trap_frame.t2));
    println(&format!("t3: {:x}", trap_frame.t3));
    println(&format!("t4: {:x}", trap_frame.t4));
    println(&format!("t5: {:x}", trap_frame.t5));
    println(&format!("t6: {:x}", trap_frame.t6));

    println(&format!("a0: {:x}", trap_frame.a0));
    println(&format!("a1: {:x}", trap_frame.a1));
    println(&format!("a2: {:x}", trap_frame.a2));
    println(&format!("a3: {:x}", trap_frame.a3));
    println(&format!("a4: {:x}", trap_frame.a4));
    println(&format!("a5: {:x}", trap_frame.a5));
    println(&format!("a6: {:x}", trap_frame.a6));
    println(&format!("a7: {:x}", trap_frame.a7));

    println("--END OF TRAP FRAME--");
}

#[riscv_rt::exception(Exception::InstructionMisaligned)]
fn instruction_misaligned(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("InstructionMisaligned");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("InstructionMisaligned") }

    // panic!("InstructionMisaligned");
}

#[riscv_rt::exception(Exception::InstructionFault)]
fn instruction_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("InstructionFault");
    // println("Restoring checkpoint...");
    unsafe { return_to_checkpoint("InstructionFault") }
}

#[riscv_rt::exception(Exception::IllegalInstruction)]
fn illegal_instruction(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("IllegalInstruction");
    // println("Restoring checkpoint...");
    unsafe { return_to_checkpoint("IllegalInstruction") }
}

#[riscv_rt::exception(Exception::Breakpoint)]
fn breakpoint(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("Breakpoint");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("Breakpoint") }

    // panic!("Breakpoint");
}

#[riscv_rt::exception(Exception::LoadMisaligned)]
fn load_misaligned(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("LoadMisaligned");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("LoadMisaligned") }

    // panic!("LoadMisaligned");
}

#[riscv_rt::exception(Exception::LoadFault)]
fn load_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("LoadFault");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("LoadFault") }

    // panic!("LoadFault");
}

#[riscv_rt::exception(Exception::StoreMisaligned)]
fn store_misaligned(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("StoreMisaligned");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("StoreMisaligned") }

    // panic!("StoreMisaligned");
}

#[riscv_rt::exception(Exception::StoreFault)]
fn store_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("StoreFault");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("StoreFault") }

    // panic!("StoreFault");
}

#[riscv_rt::exception(Exception::UserEnvCall)]
fn user_env_call(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    println("UserEnvCall");
    printtrap_frame(trap_frame);

    panic!("UserEnvCall");
}

#[riscv_rt::exception(Exception::SupervisorEnvCall)]
fn supervisor_env_call(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    println("SupervisorEnvCall");
    printtrap_frame(trap_frame);

    panic!("SupervisorEnvCall");
}

#[riscv_rt::exception(MachineEnvCall)]
fn machine_env_call(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    println("MachineEnvCall");

    // This is necessary to let FreeRTOS handle U-mode ECALLs correctly
    // unsafe { asm!("j freertos_risc_v_trap_handler") }

    println("MEC we shouldn't be here!");
    printtrap_frame(trap_frame);

    panic!("MachineEnvCall");
}

#[riscv_rt::exception(Exception::InstructionPageFault)]
fn instruction_page_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("InstructionPageFault");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("InstructionPageFault") }

    // panic!("InstructionPageFault");
}

#[riscv_rt::exception(Exception::LoadPageFault)]
fn load_page_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("LoadPageFault");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("LoadPageFault") }

    // panic!("LoadPageFault");
}

#[riscv_rt::exception(Exception::StorePageFault)]
fn store_page_fault(trap_frame: &mut riscv_rt::TrapFrame) -> ! {
    // println("StorePageFault");
    // printtrap_frame(trap_frame);

    unsafe { return_to_checkpoint("StorePageFault") }

    // panic!("StorePageFault");
}

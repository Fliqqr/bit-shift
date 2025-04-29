use core::{arch::asm, hint::unreachable_unchecked};

use freertos_rust::{freertos_rs_enter_critical, freertos_rs_vPortFree};
use riscv::register::mcause;

use crate::{
    checkpoint::{CHECKPOINT, return_to_checkpoint},
    utils::print::println,
};

#[unsafe(no_mangle)]
static mut EXCEPTION: bool = false;

unsafe extern "C" {
    static vector_table: u8;
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
    }
}

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn freertos_exception_handler() -> ! {
    unsafe {
        asm!("j _start_trap", options(noreturn));
    }
}

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn));
    }
}

#[unsafe(export_name = "pre_exception_handler")]
pub unsafe extern "Rust" fn pre_exception_handler() -> ! {
    unsafe {
        asm!(
            "csrr a0, mcause",
            "csrr a1, mepc",
            "li   t0, 11",
            "bne  a0, t0, non_ecall_exception",
            "j freertos_risc_v_exception_handler",
            options(noreturn)
        );
    }
}

unsafe extern "C" {
    fn vPortHeapResetState();
}

#[unsafe(no_mangle)]
fn exception_during_exception() -> ! {
    panic!("Exception happened while handling another exception")
}

#[unsafe(no_mangle)]
fn restart_program() -> ! {
    unsafe {
        vPortHeapResetState();
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
    }
}

#[unsafe(export_name = "non_ecall_exception")]
pub unsafe extern "Rust" fn non_ecall_exception() -> ! {
    unsafe {
        if EXCEPTION {
            asm!("call exception_during_exception")
        }

        EXCEPTION = true;

        // Crash before first checkpoint was set, restart or end program
        if unsafe { CHECKPOINT.ret_addr } == 0 {
            // println("Attempting restart...");

            // if CHECKPOINT.retries == 0 {
            //     panic!("MAX RESTARTS REACHED - END")
            // }

            // CHECKPOINT.retries -= 1;

            EXCEPTION = false;
            asm!("call restart_program", options(noreturn))
        };

        // Restore SP before returning to checkpoint
        asm!(
            "lui   t0, %hi(CHECKPOINT)",
            "addi  t0, t0, %lo(CHECKPOINT)",
            "lw x2,   8(t0)",
        );

        EXCEPTION = false;
    }
    // a0 and a1 are set to mcause and mepc respectively
    unsafe { return_to_checkpoint("exception") }
}

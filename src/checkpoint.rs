#![allow(static_mut_refs)]

use alloc::format;
use core::{arch::asm, char::MAX, option};

use crate::utils::{
    print::{self, print, println},
    reg::read_register,
};

pub static MAX_PROGRAM_RESTARTS: u32 = 1;

/*
The first checkpoint is set to the program start
and keeps track of how many times the program restarted
*/
#[unsafe(no_mangle)]
pub static mut CHECKPOINT: Checkpoint = Checkpoint {
    registers: [0; 32],
    retries: MAX_PROGRAM_RESTARTS,
    ret_addr: 0,
};
static mut CHECKPOINT_RETURN: CheckpointReturn = CheckpointReturn::None;

#[derive(Debug, Clone)]
pub enum Error {
    Message(&'static str),
    MaxRetriesReached(u32),
}

#[derive(Clone, PartialEq, Default)]
pub struct Checkpoint {
    registers: [u32; 32],
    pub retries: u32,
    pub ret_addr: u32,
}

/*
Indicates whether the checkpoint was just set,
or we are returning back from exception handler
*/
enum CheckpointReturn {
    None,
    Set,
    Return(u32, Error),
}

// Note: additional registers: mstatus, mcause etc.
#[inline(always)]
pub fn save_registers() {
    unsafe {
        asm!(
            "lui   t0, %hi(CHECKPOINT)",
            "addi  t0, t0, %lo(CHECKPOINT)",
            "sw x1,   4(t0)",
            "sw x2,   8(t0)",
            "sw x3,  12(t0)",
            "sw x4,  16(t0)",
            "sw x5,  20(t0)",
            "sw x6,  24(t0)",
            "sw x7,  28(t0)",
            "sw x8,  32(t0)",
            "sw x9,  36(t0)",
            "sw x10, 40(t0)",
            "sw x11, 44(t0)",
            "sw x12, 48(t0)",
            "sw x13, 52(t0)",
            "sw x14, 56(t0)",
            "sw x15, 60(t0)",
            "sw x16, 64(t0)",
            "sw x17, 68(t0)",
            "sw x18, 72(t0)",
            "sw x19, 76(t0)",
            "sw x20, 80(t0)",
            "sw x21, 84(t0)",
            "sw x22, 88(t0)",
            "sw x23, 92(t0)",
            "sw x24, 96(t0)",
            "sw x25,100(t0)",
            "sw x26,104(t0)",
            "sw x27,108(t0)",
            "sw x28,112(t0)",
            "sw x29,116(t0)",
            "sw x30,120(t0)",
            "sw x31,124(t0)",
        );
    }
}

#[inline(always)]
pub fn restore_registers() {
    unsafe {
        asm!(
            "lui   t0, %hi(CHECKPOINT)",
            "addi  t0, t0, %lo(CHECKPOINT)",
            "lw x1,   4(t0)",
            "lw x2,   8(t0)",
            "lw x3,  12(t0)",
            "lw x4,  16(t0)",
            "lw x5,  20(t0)",
            "lw x6,  24(t0)",
            "lw x7,  28(t0)",
            "lw x8,  32(t0)",
            "lw x9,  36(t0)",
            "lw x10, 40(t0)",
            "lw x11, 44(t0)",
            "lw x12, 48(t0)",
            "lw x13, 52(t0)",
            "lw x14, 56(t0)",
            "lw x15, 60(t0)",
            "lw x16, 64(t0)",
            "lw x17, 68(t0)",
            "lw x18, 72(t0)",
            "lw x19, 76(t0)",
            "lw x20, 80(t0)",
            "lw x21, 84(t0)",
            "lw x22, 88(t0)",
            "lw x23, 92(t0)",
            "lw x24, 96(t0)",
            "lw x25,100(t0)",
            "lw x26,104(t0)",
            "lw x27,108(t0)",
            "lw x28,112(t0)",
            "lw x29,116(t0)",
            "lw x30,120(t0)",
            "lw x31,124(t0)",
        );
    }
}

#[unsafe(no_mangle)]
fn set_checkpoint() {
    unsafe {
        CHECKPOINT.retries = 0;
        asm!(
            "sw ra, ({0})",
            in(reg) &(CHECKPOINT.ret_addr),
        );
    }
}

#[inline(always)]
pub fn checkpoint(max_retries: u32) -> Result<(), Error> {
    let last_checkpoint = unsafe {
        CHECKPOINT_RETURN = CheckpointReturn::Set;
        CHECKPOINT.clone()
    };

    // Save registers, set checkpoint and restore registers
    unsafe {
        asm!(
            "lui   t0, %hi(CHECKPOINT)",
            "addi  t0, t0, %lo(CHECKPOINT)",
            "sw x1,   4(t0)",
            "sw x2,   8(t0)",
            "sw x3,  12(t0)",
            "sw x4,  16(t0)",
            "sw x5,  20(t0)",
            "sw x6,  24(t0)",
            "sw x7,  28(t0)",
            "sw x8,  32(t0)",
            "sw x9,  36(t0)",
            "sw x10, 40(t0)",
            "sw x11, 44(t0)",
            "sw x12, 48(t0)",
            "sw x13, 52(t0)",
            "sw x14, 56(t0)",
            "sw x15, 60(t0)",
            "sw x16, 64(t0)",
            "sw x17, 68(t0)",
            "sw x18, 72(t0)",
            "sw x19, 76(t0)",
            "sw x20, 80(t0)",
            "sw x21, 84(t0)",
            "sw x22, 88(t0)",
            "sw x23, 92(t0)",
            "sw x24, 96(t0)",
            "sw x25,100(t0)",
            "sw x26,104(t0)",
            "sw x27,108(t0)",
            "sw x28,112(t0)",
            "sw x29,116(t0)",
            "sw x30,120(t0)",
            "sw x31,124(t0)",
            "call set_checkpoint",
            "lui   t0, %hi(CHECKPOINT)",
            "addi  t0, t0, %lo(CHECKPOINT)",
            "lw x1,   4(t0)",
            "lw x2,   8(t0)",
            "lw x3,  12(t0)",
            "lw x4,  16(t0)",
            "lw x5,  20(t0)",
            "lw x6,  24(t0)",
            "lw x7,  28(t0)",
            "lw x8,  32(t0)",
            "lw x9,  36(t0)",
            "lw x10, 40(t0)",
            "lw x11, 44(t0)",
            "lw x12, 48(t0)",
            "lw x13, 52(t0)",
            "lw x14, 56(t0)",
            "lw x15, 60(t0)",
            "lw x16, 64(t0)",
            "lw x17, 68(t0)",
            "lw x18, 72(t0)",
            "lw x19, 76(t0)",
            "lw x20, 80(t0)",
            "lw x21, 84(t0)",
            "lw x22, 88(t0)",
            "lw x23, 92(t0)",
            "lw x24, 96(t0)",
            "lw x25,100(t0)",
            "lw x26,104(t0)",
            "lw x27,108(t0)",
            "lw x28,112(t0)",
            "lw x29,116(t0)",
            "lw x30,120(t0)",
            "lw x31,124(t0)",
        );
    }

    unsafe {
        if let CheckpointReturn::None = CHECKPOINT_RETURN {
            panic!("CheckpointReturn::None")
        }

        if let CheckpointReturn::Return(retries, _) = &CHECKPOINT_RETURN {
            if retries > &max_retries {
                CHECKPOINT = last_checkpoint;

                return Err(Error::MaxRetriesReached(*retries - 1));
            }
        }

        Ok(())
    }
}

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub fn return_to_checkpoint(error: &'static str) -> ! {
    print("Return to checkpoint: ");
    println(error);

    unsafe {
        // if CHECKPOINT.ret_addr == 0 {
        //     // Crash before first checkpoint was set, restart program
        //     asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
        // };

        CHECKPOINT.retries += 1;
        CHECKPOINT_RETURN = CheckpointReturn::Return(CHECKPOINT.retries, Error::Message(error));

        asm!(
            "jr {addr}",
            addr = in(reg) CHECKPOINT.ret_addr,
            options(noreturn)
        );
    }
}

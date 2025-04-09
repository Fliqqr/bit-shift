#![allow(static_mut_refs)]

use alloc::format;
use core::{arch::asm, panic::AssertUnwindSafe};
use riscv::register::mepc;

use crate::utils::print::println;
use signature::cfcss_root;

pub static mut ERROR: Option<&'static str> = None;
static mut CHECKPOINT: Checkpoint = Checkpoint {
    registers: [0; 32],
    ret: 0,
};
const MAX_RETRIES: u32 = 2;

#[derive(Debug)]
pub enum Error {
    Message(&'static str),
    MaxRetriesReached(u32),
    CheckpointFailed,
    CheckpointReturn,
}

#[derive(Clone, Copy, PartialEq)]
pub struct Checkpoint {
    // Without sp and ra
    registers: [u32; 32],
    ret: u32,
}

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
    println("Return to checkpoint...");
    unsafe {
        ERROR = Some(error);

        // Crash before first checkpoint was set, restart program
        if CHECKPOINT.ret == 0 {
            // Jump back to program start and try again
            asm!("lui ra,0x10000", "jr 8(ra)",);
        }

        // println(&format!("Return to - sp:{:x} ra: {:x}", SAVED_SP, SAVED_RA));
        // asm!(
        //     "lw sp, 0({0})",
        //     // "lw ra, 0({1})",
        //     in(reg) &(CHECKPOINT.sp),
        //     // in(reg) &(CHECKPOINT.ra),
        // );
        // restore_registers();
        // println(&format!("restored registers, jumping to: {:x}", SAVED_RA));
        asm!("jr {addr}", addr = in(reg) CHECKPOINT.ret);
        core::hint::unreachable_unchecked();
    }
}

#[cfcss_root]
pub mod cfc {
    use core::arch::asm;

    use super::{CHECKPOINT, ERROR, Error, MAX_RETRIES};
    use signature::entry;

    #[inline(always)]
    fn save_registers() {
        unsafe {
            asm!(
                "sw x1,  4({0})",
                "sw x2,  8({0})",
                "sw x3,  12({0})",
                "sw x4,  16({0})",
                "sw x5,  20({0})",
                "sw x6,  24({0})",
                "sw x7,  28({0})",
                "sw x8,  32({0})",
                "sw x9,  36({0})",
                "sw x10, 40({0})",
                "sw x11, 44({0})",
                "sw x12, 48({0})",
                "sw x13, 52({0})",
                "sw x14, 56({0})",
                "sw x15, 60({0})",
                "sw x16, 64({0})",
                "sw x17, 68({0})",
                "sw x18, 72({0})",
                "sw x19, 76({0})",
                "sw x20, 80({0})",
                "sw x21, 84({0})",
                "sw x22, 88({0})",
                "sw x23, 92({0})",
                "sw x24, 96({0})",
                "sw x25, 100({0})",
                "sw x26, 104({0})",
                "sw x27, 108({0})",
                "sw x28, 112({0})",
                "sw x29, 116({0})",
                "sw x30, 120({0})",
                "sw x31, 124({0})",
                in(reg) &CHECKPOINT.registers,
            );
        }
    }

    #[inline(always)]
    fn restore_registers() {
        unsafe {
            asm!(
                "lw x1,  4({0})",
                "lw x2,  8({0})",
                "lw x3,  12({0})",
                "lw x4,  16({0})",
                "lw x5,  20({0})",
                "lw x6,  24({0})",
                "lw x7,  28({0})",
                "lw x8,  32({0})",
                "lw x9,  36({0})",
                "lw x10, 40({0})",
                "lw x11, 44({0})",
                "lw x12, 48({0})",
                "lw x13, 52({0})",
                "lw x14, 56({0})",
                "lw x15, 60({0})",
                "lw x16, 64({0})",
                "lw x17, 68({0})",
                "lw x18, 72({0})",
                "lw x19, 76({0})",
                "lw x20, 80({0})",
                "lw x21, 84({0})",
                "lw x22, 88({0})",
                "lw x23, 92({0})",
                "lw x24, 96({0})",
                "lw x25, 100({0})",
                "lw x26, 104({0})",
                "lw x27, 108({0})",
                "lw x28, 112({0})",
                "lw x29, 116({0})",
                "lw x30, 120({0})",
                "lw x31, 124({0})",
                in(reg) &CHECKPOINT.registers,
            );
        }
    }

    fn set_checkpoint() {
        unsafe {
            asm!(
                "sw ra, ({0})",
                in(reg) &(CHECKPOINT.ret),
            );
        }
    }

    fn wrapper<F, T>(mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> T,
    {
        unsafe {
            ERROR = None;
        }

        save_registers();
        /*
        If exception occurs ERROR is set and we return to this point.
        This function is only called and returned from once,
        every subsequent checkpoint return doesn't cross CFCSS check
        */
        set_checkpoint();

        if let Some(msg) = unsafe { ERROR } {
            restore_registers();

            Err(Error::Message(msg))
        } else {
            // Result could be corrupted
            // We could compute result here multiple times and use voter for comparison
            Ok(func())
        }
    }

    /// Execute a function safely, restarting if necessary
    #[entry]
    pub fn checkpoint<F, T>(mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> Result<T, Error>,
    {
        // Saving checkpoint on stack allows for nesting of checkpoints
        let last_checkpoint1 = unsafe { CHECKPOINT };
        let last_checkpoint2 = unsafe { CHECKPOINT };
        let mut retries1 = 0;
        let mut retries2 = 0;

        let result = loop {
            if retries1 != retries2 {
                return Err(Error::CheckpointFailed);
            }

            if retries1 == MAX_RETRIES + 1 {
                unsafe {
                    ERROR = None;

                    // TODO: Use some checksum instead of PartialEq
                    if last_checkpoint1 != last_checkpoint2 {
                        return Err(Error::CheckpointFailed);
                    }

                    CHECKPOINT = last_checkpoint1;
                }
                return Err(Error::MaxRetriesReached(retries1 - 1));
            }

            let Ok(res) = wrapper(&mut func) else {
                retries1 += 1;
                retries2 += 1;
                continue;
            };

            break res;
        };

        unsafe {
            ERROR = None;
            // TODO: Use some checksum instead of PartialEq
            if last_checkpoint1 != last_checkpoint2 {
                return Err(Error::CheckpointFailed);
            }
            CHECKPOINT = last_checkpoint1;
        }

        result
    }
}

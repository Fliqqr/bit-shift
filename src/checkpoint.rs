#![allow(static_mut_refs)]

use alloc::format;
use core::arch::asm;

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

#[derive(Clone, Copy, PartialEq, Default)]
pub struct Checkpoint {
    // Without sp and ra
    registers: [u32; 32],
    ret: u32,
}

// // Has to stay outside the CFC for now due to how returning to checkpoint works
// fn set_checkpoint() {
//     unsafe {
//         asm!(
//             "sw ra, ({0})",
//             in(reg) &(CHECKPOINT.ret),
//         );
//     }
// }

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
    println(error);
    println("Return to checkpoint...");
    unsafe {
        ERROR = Some(error);

        // Crash before first checkpoint was set, restart program
        if CHECKPOINT.ret == 0 {
            // Jump back to program start and try again
            asm!("lui ra,0x10000", "jr 8(ra)",);
        }

        asm!("jr {addr}", addr = in(reg) CHECKPOINT.ret);
        core::hint::unreachable_unchecked();
    }
}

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

// 10003354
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

#[cfcss_root]
pub mod cfc {
    use core::arch::asm;

    use crate::utils::print::println;

    use super::{CHECKPOINT, ERROR, Error, MAX_RETRIES, restore_registers, save_registers};
    use alloc::boxed::Box;
    use signature::entry;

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
        // set_checkpoint();
        #[allow(clippy::redundant_closure_call)]
        // New way to set checkpoint that bypasses CFCSS
        (|| unsafe {
            asm!(
                "sw ra, ({0})",
                in(reg) &(CHECKPOINT.ret),
            );
        })();

        // This is to avoid stack use
        if unsafe { ERROR.is_some() } {
            restore_registers()
        }

        if let Some(msg) = unsafe { ERROR } {
            Err(Error::Message(msg))
        } else {
            // Result could be corrupted
            // We could compute result here multiple times and use voter for comparison
            let res = func();
            Ok(res)
        }
    }

    /// Execute a function safely, restarting if necessary
    #[entry]
    pub fn checkpoint<F, T>(mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> Result<T, Error>,
    {
        // Saving checkpoint on stack/heap allows for nesting of checkpoints
        let last_checkpoint1 = unsafe { CHECKPOINT };
        // let last_checkpoint2 = Box::new(unsafe { CHECKPOINT });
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
                    // if *last_checkpoint1 != *last_checkpoint2 {
                    //     return Err(Error::CheckpointFailed);
                    // }

                    CHECKPOINT = last_checkpoint1;
                }
                return Err(Error::MaxRetriesReached(retries1 - 1));
            }

            // println("Attempt");

            match wrapper(&mut func) {
                Ok(res) => break res,
                Err(error) => {
                    retries1 += 1;
                    retries2 += 1;
                    // println("Failed");
                }
            }
        };

        unsafe {
            ERROR = None;
            // TODO: Use some checksum instead of PartialEq
            // if *last_checkpoint1 != *last_checkpoint2 {
            //     return Err(Error::CheckpointFailed);
            // }
            CHECKPOINT = last_checkpoint1;
        }

        result
    }
}

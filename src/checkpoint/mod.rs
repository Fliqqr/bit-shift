#![allow(static_mut_refs)]

use alloc::format;
use core::arch::asm;

use crate::utils::print::{self, print, println};
use signature::cfcss_root;

pub static MAX_PROGRAM_RESTARTS: u32 = 1;
pub static mut ERROR: Option<&'static str> = None;
#[unsafe(no_mangle)]
pub static mut CHECKPOINT: Checkpoint = Checkpoint {
    registers: [0; 32],
    retries: MAX_PROGRAM_RESTARTS,
    ret_addr: 0,
};
const MAX_RETRIES: u32 = 2;

#[derive(Debug)]
pub enum Error {
    Message(&'static str),

    MaxRetriesReached(u32),
    // Returned when checkpoint's internal fault checks fail
    CheckpointFailed,
    // Immediatelly abort checkpoint if this is returned
    Abort,
}

#[derive(Clone, PartialEq, Default)]
pub struct Checkpoint {
    registers: [u32; 32],
    pub retries: u32,
    pub ret_addr: u32,
}

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
    print("Return to checkpoint: ");
    println(error);
    unsafe {
        ERROR = Some(error);

        asm!(
            "jr {addr}",
            addr = in(reg) CHECKPOINT.ret_addr,
            options(noreturn)
        );
    }
}

// TODO: Make this inline
#[unsafe(no_mangle)]
fn set_checkpoint() {
    unsafe {
        asm!(
            "sw ra, ({0})",
            in(reg) &(CHECKPOINT.ret_addr),
        );
    }
}

// #[cfcss_root]
pub mod cfc {
    use core::arch::asm;

    use crate::utils::print::println;

    use crate::checkpoint::{CHECKPOINT, ERROR, Error, MAX_RETRIES};
    use crate::vars::repeat_modification::MultiVar;
    use alloc::boxed::Box;
    use signature::entry;

    fn wrapper<F, T>(mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> T,
    {
        unsafe {
            ERROR = None;
        }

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
    // #[entry]
    pub fn checkpoint<F, T>(max_retries: u32, mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> Result<T, Error>,
    {
        // Saving checkpoint on stack/heap allows for nesting of checkpoints
        let last_checkpoint1 = unsafe { CHECKPOINT.clone() };
        // let mut retries1 = 0;
        // let mut retries2 = 0;

        let mut retries = MultiVar::new(0);

        let result = loop {
            // if retries1 != retries2 {
            //     return Err(Error::CheckpointFailed);
            // }

            if retries.check().is_err() {
                return Err(Error::CheckpointFailed);
            }

            if *retries == max_retries + 1 {
                unsafe {
                    ERROR = None;

                    // TODO: Use some checksum instead of PartialEq
                    // if *last_checkpoint1 != *last_checkpoint2 {
                    //     return Err(Error::CheckpointFailed);
                    // }

                    CHECKPOINT = last_checkpoint1;
                }
                return Err(Error::MaxRetriesReached(*retries - 1));
            }

            // println("Attempt");

            match wrapper(&mut func) {
                Ok(res) => break res,
                Err(Error::Abort) => return Err(Error::Abort),
                Err(error) => {
                    // retries1 += 1;
                    // retries2 += 1;

                    if retries
                        .edit(|v| {
                            *v += 1;
                        })
                        .is_err()
                    {
                        return Err(Error::CheckpointFailed);
                    };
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

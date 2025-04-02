#![allow(static_mut_refs)]

use alloc::format;
use core::{arch::asm, panic::AssertUnwindSafe};
use riscv::register::mepc;

use crate::utils::print::println;

static mut ERROR: Option<&'static str> = None;
static mut CHECKPOINT: Checkpoint = Checkpoint {
    registers: [0; 32],
    sp: 0,
    ra: 0,
};
static mut CF_SIGNATURE: u32 = 0;
const MAX_RETRIES: u32 = 1;

#[derive(Debug)]
pub enum Error {
    Message(&'static str),
    MaxRetriesReached(u32),
}

#[derive(Clone, Copy)]
pub struct Checkpoint {
    // Without sp and ra
    registers: [u32; 32],
    sp: u32,
    ra: u32,
}

impl Checkpoint {
    fn save_registers(&self) {
        unsafe {
            asm!(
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
                in(reg) &self.registers,
            );
        }
    }

    fn restore_registers(&self) {
        unsafe {
            asm!(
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
                in(reg) &self.registers,
            );
        }
    }
}

// Nested checkpoints will override each-other
// we need to store the registers on the stack
fn set_checkpoint() {
    unsafe {
        asm!(
            "sw sp, ({0})",
            "sw ra, ({1})",
            in(reg) &(CHECKPOINT.sp),
            in(reg) &(CHECKPOINT.ra),
        );
    }
}

/// Restart execution from the last checkpoint
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
    unsafe {
        ERROR = Some(error);

        // Crash before first checkpoint was set, restart program
        if CHECKPOINT.ra == 0 {
            // todo!()
            // Jump back to program start and try again
            asm!("lui ra,0x10000", "jr 8(ra)",);
        }

        // println(&format!("Return to - sp:{:x} ra: {:x}", SAVED_SP, SAVED_RA));
        asm!(
            "lw sp, 0({0})",
            "lw ra, 0({1})",
            in(reg) &(CHECKPOINT.sp),
            in(reg) &(CHECKPOINT.ra),
        );
        // println(&format!("restored registers, jumping to: {:x}", SAVED_RA));
        asm!("jr {addr}", addr = in(reg) CHECKPOINT.ra);
        core::hint::unreachable_unchecked();
    }
}

fn inner<F, T>(mut func: F) -> T
where
    F: FnMut() -> T,
{
    // This ensures `inner` returns if an error
    // occurs during the exectuion of func
    set_checkpoint();
    func()
}

fn wrapper<F, T>(mut func: F) -> Result<T, Error>
where
    F: FnMut() -> T,
{
    unsafe {
        ERROR = None;
        CHECKPOINT.save_registers();
    }
    // Result could be corrupted
    // We could compute result here multiple times and use voter for comparison
    let result = inner(func);

    unsafe {
        if let Some(msg) = ERROR {
            CHECKPOINT.restore_registers();

            return Err(Error::Message(msg));
        }
    }

    Ok(result)
}

/// Execute a function safely, restarting if necessary
pub fn checkpoint<F, T>(mut func: F) -> Result<T, Error>
where
    F: FnMut() -> Result<T, Error>,
{
    // We need some sort of hash to be stored with the checkpoint
    let last_checkpoint = unsafe { CHECKPOINT };
    let mut retries = 0;

    let result = loop {
        if retries == MAX_RETRIES + 1 {
            unsafe {
                CHECKPOINT = last_checkpoint;
            }
            return Err(Error::MaxRetriesReached(retries - 1));
        }

        match wrapper(&mut func) {
            Ok(res) => break res,
            Err(e) => {
                // println(&format!("Error: {:?}", e));

                retries += 1;
                continue;
            }
        }
    };

    unsafe {
        CHECKPOINT = last_checkpoint;
    }

    result
}

#![allow(static_mut_refs)]

use alloc::format;
use core::{arch::asm, panic::AssertUnwindSafe};
use riscv::register::mepc;

use crate::utils::print::println;

static mut SAVED_REGISTERS: [u32; 32] = [0; 32];
static mut SAVED_SP: u32 = 0;
static mut SAVED_RA: u32 = 0;
static mut ERROR: Option<&'static str> = None;

const MAX_RETRIES: u32 = 3;

#[derive(Debug)]
pub enum Error {
    Message(&'static str),
    MaxRetriesReached(u32),
}

/// Set a checkpoint
#[inline]
fn set_checkpoint() {
    unsafe {
        asm!(
            "sw sp, ({0})",
            "sw ra, ({1})",
            in(reg) &SAVED_SP,
            in(reg) &SAVED_RA,
        );
    }
}

/// Restart execution from the last checkpoint
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
    unsafe {
        ERROR = Some(error);

        // println(&format!("Return to - sp:{:x} ra: {:x}", SAVED_SP, SAVED_RA));
        asm!(
            "lw sp, 0({0})",
            "lw ra, 0({1})",
            in(reg) &SAVED_SP,
            in(reg) &SAVED_RA,
        );
        // println(&format!("restored registers, jumping to: {:x}", SAVED_RA));
        asm!("jr {addr}", addr = in(reg) SAVED_RA);
        core::hint::unreachable_unchecked();
    }
}

fn inner<F, T>(mut func: F) -> T
where
    F: FnMut() -> T,
{
    set_checkpoint();
    func()
}

fn wrapper<F, T>(mut func: F) -> Result<T, Error>
where
    F: FnMut() -> T,
{
    unsafe {
        ERROR = None;
    }

    let result = inner(func);

    unsafe {
        if let Some(msg) = ERROR {
            return Err(Error::Message(msg));
        }
    }

    Ok(result)
}

/// Execute a function safely, restarting if necessary
pub fn safe_execute<F, T>(mut func: F) -> Result<T, Error>
where
    F: FnMut() -> Result<T, Error>,
{
    let mut retries = 0;

    loop {
        if retries == MAX_RETRIES + 1 {
            return Err(Error::MaxRetriesReached(retries - 1));
        }

        match wrapper(&mut func) {
            Ok(res) => break res,
            Err(e) => {
                println(&format!("Error: {:?}", e));

                retries += 1;
                continue;
            }
        }
    }
}

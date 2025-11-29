#![no_main]
#![no_std]
#![allow(unused)]
#![feature(box_as_ptr)]
#![feature(str_from_raw_parts)]
#![allow(static_mut_refs)]
#![feature(stmt_expr_attributes)]

extern crate alloc;
use alloc::{
    boxed::Box,
    string::{String, ToString},
    *,
};
use core::{fmt::Write, panic::PanicInfo};
use riscv::register::time;
use rng::SimpleRNG;

use freertos_rust::*;
use riscv_rt::entry;

mod benchmarks;
mod checkpoint;
mod events;
mod majority;
mod setup_interrupts;
mod utils;
mod vars;
mod version_dispatch;
mod tests;

use benchmarks::{freertos, osless};
use checkpoint::{cfc::checkpoint, return_to_checkpoint};
use utils::{
    exit::{exit, exit_with_message},
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    // unsafe { return_to_checkpoint("panic") }
    exit_with_message(&format!("Panic: {}", info.message()))
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

#[entry]
fn main() -> ! {
    tests::static_key_login();

    // We don't need the FreeRTOS runtime to test Rowhammer protection
    // println!("Starting scheduler...");
    // FreeRtosUtils::start_scheduler();

    exit_with_message("Main returned");
}

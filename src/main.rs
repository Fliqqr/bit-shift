#![no_main]
#![no_std]
#![allow(unused)]
#![feature(box_as_ptr)]
#![feature(str_from_raw_parts)]
#![feature(let_chains)]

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

use benchmarks::{freertos, osless};
use checkpoint::{cfc::checkpoint, return_to_checkpoint};
use utils::{
    allocator::SafeFreeRtosAllocator,
    exit::{exit, exit_with_message},
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    unsafe { return_to_checkpoint("panic") }
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

#[entry]
fn main() -> ! {
    // We do not need to protect this section
    // as the startup is exempt form fault-insertion
    freertos::benchmarks();

    println!("Starting scheduler...");

    // Fault-insertion starts after the scheduler begins
    // execution of the first task
    FreeRtosUtils::start_scheduler();

    exit_with_message("Scheduler returned");
}

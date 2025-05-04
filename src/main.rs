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
use benchmarks::benchmarks;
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

use checkpoint::cfc::checkpoint;
use utils::exit::exit;
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println!("Panic: ", &info.message().to_string());
    // Panic exists with error status code
    exit(1);
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

#[entry]
fn main() -> ! {
    // Queues up the benchmark task
    benchmarks();

    #[cfg(not(feature = "no_prot"))]
    {
        if let Err(e) = checkpoint(2, || {
            println!("Starting protected scheduler...");
            FreeRtosUtils::start_scheduler();
            // This should never return under normal conditions
            Ok(())
        }) {
            match e {
                checkpoint::Error::Message(m) => panic!("{}", m),
                checkpoint::Error::MaxRetriesReached(_) => {
                    panic!("Scheduler couldn't start, max retries reached")
                }
                checkpoint::Error::CheckpointFailed => panic!("Checkpoint internal failure"),
                _ => panic!("Abort or Retry - this should never occur"),
            }
        }
    }
    #[cfg(feature = "no_prot")]
    {
        println!("Starting unprotected scheduler...");
        FreeRtosUtils::start_scheduler();
    }

    panic!("Scheduler returned");
}

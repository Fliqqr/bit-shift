#![no_main]
#![no_std]
// #![feature(lang_items)]
// #![feature(alloc_error_handler)]
#![feature(box_as_ptr)]
#![allow(unused)]
#![feature(str_from_raw_parts)]
#![feature(let_chains)]

extern crate alloc;
use alloc::{
    boxed::Box,
    string::{String, ToString},
    *,
};
use benchmarks::fib::cfc::test;
use core::{fmt::Write, panic::PanicInfo};
use riscv::register::time;
use rng::SimpleRNG;

use freertos_rust::*;
use riscv_rt::entry;

mod benchmarks;
mod checkpoint;
mod events;
mod setup_interrupts;
mod utils;
mod vars;
mod version_dispatch;

use checkpoint::cfc::checkpoint;
use utils::{
    exit::exit,
    print::{StackString, println},
    reg::corrupt_ra,
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    loop {}
}

// https://doc.rust-lang.org/cargo/reference/profiles.html

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

static mut COUNT: u64 = 0;

// Fib, Matrix, CFCSS, Bubblesort, CRC
const TESTS: [bool; 5] = [true, false, false, false, false];
const TEST_PROTECTION: bool = true;

#[entry]
fn main() -> ! {
    if !TEST_PROTECTION {
        Task::new().name("Baseline tests").start(|_| {
            println("== Baseline tests ==");

            if TESTS[0] {
                let start = utils::time::cycles();
                benchmarks::fib::cfc::test();
                let diff = utils::time::cycles() - start;

                println(&format!("Cycles: {}", diff));
            }

            if TESTS[1] {
                let start = utils::time::cycles();
                benchmarks::matrix::dot_product_test();
                let diff = utils::time::cycles() - start;

                println(&format!("Cycles: {}", diff));
            }

            if TESTS[2] {
                let start = utils::time::cycles();
                benchmarks::cfcss::cfc::test0();
                let diff = utils::time::cycles() - start;

                println(&format!("Cycles: {}", diff));
            }

            if TESTS[3] {
                let start = utils::time::cycles();
                benchmarks::bubblesort::cfc::test_sort();
                let diff = utils::time::cycles() - start;

                println(&format!("Cycles: {}", diff));
            }

            if TESTS[4] {
                let start = utils::time::cycles();
                benchmarks::crc::cfc::test_crcu16();
                let diff = utils::time::cycles() - start;

                println(&format!("Cycles: {}", diff));
            }
        });
    } else if TEST_PROTECTION {
        checkpoint(1, || {
            Task::new().name("Protected tests").start(|_| {
                println("== Protected tests ==");

                // Fib
                if TESTS[0] {
                    let start = utils::time::cycles();

                    checkpoint(1, || {
                        benchmarks::fib::cfc::test();
                        Ok(())
                    })
                    .expect("Fib test failed to execute.");

                    let diff = utils::time::cycles() - start;
                    println(&format!("Cycles: {}", diff));
                }

                // Matrix
                if TESTS[1] {
                    let start = utils::time::cycles();

                    checkpoint(1, || {
                        benchmarks::matrix::dot_product_test();
                        Ok(())
                    })
                    .expect("Matrix test failed to execute.");

                    let diff = utils::time::cycles() - start;
                    println(&format!("Cycles: {}", diff));
                }

                // CFCSS
                if TESTS[2] {
                    let start = utils::time::cycles();

                    checkpoint(1, || {
                        benchmarks::cfcss::cfc::test0();
                        Ok(())
                    })
                    .expect("CFCSS test failed to execute.");

                    let diff = utils::time::cycles() - start;
                    println(&format!("Cycles: {}", diff));
                }

                // Bubblesort
                if TESTS[3] {
                    let start = utils::time::cycles();

                    checkpoint(1, || {
                        benchmarks::bubblesort::cfc::test_sort();
                        Ok(())
                    })
                    .expect("Bubblesort test failed to execute.");

                    let diff = utils::time::cycles() - start;
                    println(&format!("Cycles: {}", diff));
                }

                // CRC
                if TESTS[4] {
                    let start = utils::time::cycles();

                    checkpoint(1, || {
                        benchmarks::crc::cfc::test_crcu16();
                        Ok(())
                    })
                    .expect("CRC test failed to execute.");

                    let diff = utils::time::cycles() - start;
                    println(&format!("Cycles: {}", diff));
                }

                println("All tests OK");
                exit(0);
            });

            Ok(())
        })
        .expect("Tests failed to start");
    }

    if let Err(e) = checkpoint(2, || {
        println("Starting scheduler...");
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
            checkpoint::Error::Abort => panic!("Scheduler abort - this should never occur"),
        }
    }

    panic!("Scheduler returned");
}

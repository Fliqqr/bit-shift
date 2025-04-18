#![no_main]
#![no_std]
// #![feature(lang_items)]
// #![feature(alloc_error_handler)]
#![feature(box_as_ptr)]
#![allow(unused)]
#![feature(str_from_raw_parts)]

extern crate alloc;
use alloc::{
    string::{String, ToString},
    *,
};
use checkpoint::{ERROR, cfc::checkpoint, return_to_checkpoint};
use core::{fmt::Write, panic::PanicInfo};
use riscv::register::time;
use rng::SimpleRNG;
use safe_mutable::{Foo, SafeMut};
use utils::{
    print::{StackString, println},
    reg::corrupt_ra,
};
use version_dispatch::VersionDispatch;

use freertos_rust::*;
use riscv_rt::entry;

mod benchmarks;
mod checkpoint;
mod events;
mod safe_mutable;
mod setup_interrupts;
mod utils;
mod version_dispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    if let Some(e) = unsafe { ERROR } {
        println(e);
    }
    loop {}
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

static mut COUNT: u64 = 0;
static TIMEOUT: u64 = 3;

#[entry]
fn main() -> ! {
    if checkpoint(|| {
        Task::new().name("Watchdog").start(|_| {
            loop {
                unsafe {
                    if COUNT >= TIMEOUT {
                        panic!("Timeout!");
                    }

                    COUNT += 1;
                }
                freertos_rust::CurrentTask::delay(Duration::ms(1));
            }
        });
        Ok(())
    })
    .is_ok()
    {
        println("Watchdog started.");
    } else {
        println("Watchdog failed to start.");
    }

    if checkpoint(|| {
        Task::new().name("Fib").start(|_| {
            checkpoint(|| {
                benchmarks::fib::cfc::test();
                Ok(())
            })
            .expect("Fib test failed to execute.");
        });

        // Task::new().name("Matrix").start(|_| {
        //     checkpoint(|| {
        //         benchmarks::matrix::dot_product_test();
        //         Ok(())
        //     })
        //     .expect("Matrix test failed to execute.");
        // });

        // Task::new().name("CRC").start(|_| {
        //     checkpoint(|| {
        //         benchmarks::crc::cfc::test_crcu16();
        //         Ok(())
        //     })
        //     .expect("CRC test failed to execute.");
        // });

        // Task::new().name("Bubblesort").start(|_| {
        //     checkpoint(|| {
        //         benchmarks::bubblesort::cfc::test_sort();
        //         Ok(())
        //     })
        //     .expect("Bubblesort test failed to execute.");
        // });

        Ok(())
    })
    .is_ok()
    {
        println("Tests started.");
    } else {
        println("Tests failed to start.");
    }

    // This checkpoint should never return
    checkpoint(|| {
        println("Starting scheduler...");
        // corrupt_ra();
        FreeRtosUtils::start_scheduler();
        Ok(())
    })
    .expect("Scheduler failed to start.");

    panic!("End of program");
}

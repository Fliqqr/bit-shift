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
mod safe_mutable;
mod setup_interrupts;
mod utils;
mod version_dispatch;

use checkpoint::{checkpoint, return_to_checkpoint};
use safe_mutable::{Foo, SafeMut};
use utils::{
    print::{StackString, println},
    reg::corrupt_ra,
};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    // if let Some(e) = unsafe { ERROR } {
    //     println(e);
    // }
    loop {}
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

static mut COUNT: u64 = 0;
static TIMEOUT: u64 = 3;

pub fn fib(n: u8) -> u32 {
    let mut a1 = 0;
    let mut b1 = 1;
    let mut tmp1 = 0;

    for _ in 0..n {
        tmp1 = a1;
        a1 = b1;
        b1 += tmp1;
    }
    a1
}

#[entry]
fn main() -> ! {
    Task::new().name("test").start(|_| {
        println("Yay");

        if let Err(checkpoint::Error::MaxRetriesReached(r)) = checkpoint(1) {
            // backtrack
            println(&format!("Max retries reached: {}", r));

            return_to_checkpoint("backtrack");
        };

        println("Hello");

        corrupt_ra();
    });

    // Task::new().name("timer").start(|_| {
    //     println("timer");
    // });

    // if checkpoint(|| {
    //     Task::new().name("Watchdog").start(|_| {
    //         loop {
    //             unsafe {
    //                 if COUNT >= TIMEOUT {
    //                     panic!("Timeout!");
    //                 }

    //                 COUNT += 1;
    //             }
    //             freertos_rust::CurrentTask::delay(Duration::ms(1));
    //         }
    //     });
    //     Ok(())
    // })
    // .is_ok()
    // {
    //     println("Watchdog started.");
    // } else {
    //     println("Watchdog failed to start.");
    // }

    // if checkpoint(|| {
    //     Task::new().name("Fib").start(|_| {
    //         checkpoint(|| {
    //             benchmarks::fib::cfc::test();
    //             Ok(())
    //         })
    //         .expect("Fib test failed to execute.");
    //     });

    //     // Task::new().name("Matrix").start(|_| {
    //     //     checkpoint(|| {
    //     //         benchmarks::matrix::dot_product_test();
    //     //         Ok(())
    //     //     })
    //     //     .expect("Matrix test failed to execute.");
    //     // });

    //     // Task::new().name("CRC").start(|_| {
    //     //     checkpoint(|| {
    //     //         benchmarks::crc::cfc::test_crcu16();
    //     //         Ok(())
    //     //     })
    //     //     .expect("CRC test failed to execute.");
    //     // });

    //     // Task::new().name("Bubblesort").start(|_| {
    //     //     checkpoint(|| {
    //     //         benchmarks::bubblesort::cfc::test_sort();
    //     //         Ok(())
    //     //     })
    //     //     .expect("Bubblesort test failed to execute.");
    //     // });

    //     Ok(())
    // })
    // .is_ok()
    // {
    //     println("Tests started.");
    // } else {
    //     println("Tests failed to start.");
    // }

    // // This checkpoint should never return
    // checkpoint(|| {
    //     println("Starting scheduler...");
    //     // corrupt_ra();
    //     FreeRtosUtils::start_scheduler();
    //     Ok(())
    // })
    // .expect("Scheduler failed to start.");

    // NOTE: If exception happens before scheduler starts
    // we end in a dead loop of exceptions
    println("Starting scheduler...");

    FreeRtosUtils::start_scheduler();

    panic!("End of program");
}

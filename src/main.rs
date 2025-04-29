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
    print::{StackString, println},
    reg::corrupt_ra,
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    // if let Some(e) = unsafe { ERROR } {
    //     println(e);
    // }
    loop {}
}

// https://doc.rust-lang.org/cargo/reference/profiles.html

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

static mut COUNT: u64 = 0;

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

fn bar(mut a: CopyCommit<u32>) {
    *a += 1;
    a.commit();
}

fn foo() {
    let mut a = 1;

    bar(CopyCommit::new(&mut a));

    println(&format!("a: {}", a));
}

#[entry]
fn main() -> ! {
    foo();
    // Task::new().name("test").start(|_| {
    //     checkpoint(2, || {
    //         println("Fib sequence");

    //         for i in 0..10 {
    //             if let Err(checkpoint2::Error::MaxRetriesReached(r)) = checkpoint(2, || {
    //                 println(&format!("Fib {}:", i));

    //                 // if (i + 1) % 3 == 0 {
    //                 //     corrupt_ra();
    //                 // }

    //                 let f = fib(i);

    //                 println(&format!("Fib {} = {}", i, f));

    //                 Ok(())
    //             }) {
    //                 println(&format!("Max retries reached: {}", r));
    //                 // return Err(checkpoint2::Error::Abort);
    //             }
    //         }

    //         Ok(())
    //     });
    // });

    checkpoint(1, || {
        Task::new().name("Fib").start(|_| {
            checkpoint(1, || {
                benchmarks::fib::cfc::test();
                Ok(())
            })
            .expect("Fib test failed to execute.");
        });

        Ok(())
    });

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

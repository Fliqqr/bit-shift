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

#[entry]
fn main() -> ! {
    checkpoint(|| {
        // Task::new().name("CFCSS Test").start(|_| {
        //     checkpoint(|| {
        //         benchmarks::cfcss::cfc::test0();

        //         Ok(())
        //     })
        //     .expect("CFCSS test failed to execute")
        // });

        Task::new().name("Fib").start(|_| {
            checkpoint::cfc::unlock();

            checkpoint(|| {
                benchmarks::fib::cfc::test();
                Ok(())
            })
            .expect("Fib test failed to execute.");
        });

        // Task::new().name("Matrix").start(|_| {
        //     benchmarks::fib::cfc::test();
        // });

        Ok(())
    })
    .expect("Tests failed to execute.");

    checkpoint(|| {
        println("Starting scheduler...");
        FreeRtosUtils::start_scheduler();
        Ok(())
    })
    .expect("Scheduler failed to start.");

    panic!("End of program");
}

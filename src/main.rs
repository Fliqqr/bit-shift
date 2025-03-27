#![no_main]
#![no_std]
// #![feature(lang_items)]
// #![feature(alloc_error_handler)]
#![feature(box_as_ptr)]
#![allow(unused)]

extern crate alloc;
use alloc::*;
use core::panic::PanicInfo;
use riscv::register::time;
use safe::safe_execute;
use utils::{
    print::println,
    reg::corrupt_ra,
    rng::{self, SimpleRNG},
};

use freertos_rust::*;
use riscv_rt::entry;

mod events;
mod safe;
mod setup_interrupts;
mod utils;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    loop {}
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

fn fib(n: u8, random: &mut SimpleRNG) -> u32 {
    let mut a = 0;
    let mut b = 1;
    let mut tmp;

    if random.next() % 3 == 0 {
        corrupt_ra();
    }

    for _ in 0..n {
        tmp = a;
        a = b;
        b += tmp;
    }
    a
}

#[entry]
fn main() -> ! {
    safe_execute(|| {
        Task::new().name("test").start(|_| {
            let mut random = rng::SimpleRNG::new(7);

            safe_execute(|| {
                println("Fib sequence:");

                for i in 0..10 {
                    let f = safe_execute(|| Ok(fib(i, &mut random)))?;

                    println(&format!("fib. num. {}: {}", i, f));
                }

                Ok(())
            })
            .expect("Outer checkpoint reached");
        });

        println("Starting scheduler...");

        FreeRtosUtils::start_scheduler();
        Ok(())
    })
    .expect("Final checkpoint reached");
    panic!("End of program");
}

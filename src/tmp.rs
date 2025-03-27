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
use utils::{print::println, reg::corrupt_ra};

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

fn fib(n: u8) -> u32 {
    let mut a = 0;
    let mut b = 1;
    let mut tmp;

    // let t = time::read();
    // if t % 7 == 0 {
    //     corrupt_ra();
    // }

    if (n + 1) % 7 == 0 {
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
    for i in 0..10 {
        println(&format!("fib. num. {}: {}", i, fib(i)));
    }

    panic!("End of program");
}

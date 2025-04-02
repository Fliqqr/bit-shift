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
use cfcss::branch_protected_functions;
use checkpoint::{checkpoint, return_to_checkpoint};
use core::{fmt::Write, panic::PanicInfo};
use riscv::register::time;
use rng::SimpleRNG;
use safe_mutable::{Foo, SafeMut};
use signature::signed;
use utils::{
    print::{StackString, println},
    reg::corrupt_ra,
};

use freertos_rust::*;
use riscv_rt::entry;

mod cfcss;
mod checkpoint;
mod events;
mod safe_mutable;
mod setup_interrupts;
mod utils;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    // unsafe { return_to_checkpoint("Trying panic recovery") }
    loop {}
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
static mut RUNTIME_SIGNATURE: u32 = 0;

fn fib(n: u8, random: &mut SimpleRNG) -> u32 {
    let mut a = 0;
    let mut b = 1;
    let mut tmp = 0;

    for _ in 0..n {
        tmp = a;
        a = b;
        b += tmp;
    }
    a
}

fn fib_checkpoint(n: u8, random: &mut SimpleRNG) -> u32 {
    let mut a = 0;
    let mut b = 1;
    let mut tmp = 0;

    for _ in 0..n {
        (a, b, tmp) = checkpoint(|| {
            tmp = a;
            a = b;
            b += tmp;

            Ok((a, b, tmp))
        })
        .expect("Computing fib number failed");
    }
    a
}

fn fib_safe_mut(n: u8, random: &mut SimpleRNG) -> u32 {
    #[derive(PartialEq, Clone)]
    struct Data {
        a: u32,
        b: u32,
        tmp: u32,
    }

    impl SafeMut for Data {}

    let mut data = Data { a: 0, b: 1, tmp: 0 };

    for _ in 0..n {
        data.safe_mut(|data| {
            data.tmp = data.a;
            data.a = data.b;
            data.b += data.tmp;
        })
        .expect("Computing fib number failed");
    }
    data.a
}

#[entry]
fn main() -> ! {
    branch_protected_functions::test2();

    checkpoint(|| {
        Task::new().name("test").start(|_| {
            let mut random = rng::SimpleRNG::new(7);

            checkpoint(|| {
                println("Fib sequence:");

                for i in 0..100 {
                    let f = match checkpoint(|| Ok(fib_checkpoint(i, &mut random))) {
                        Ok(f) => f,
                        Err(e) => {
                            // println(&format!("{:?}", e));

                            // This return might be causing another instruction fault
                            return Err(e);
                        }
                    };

                    let mut buf = StackString::<30>::new();
                    write!(&mut buf, "fib. num. {}: {}", i, f);
                    println(buf.as_str().unwrap());

                    // println(&format!("fib. num. {}: {}", i, f));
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

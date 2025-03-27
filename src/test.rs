#![no_main]
#![no_std]
// #![feature(lang_items)]
// #![feature(alloc_error_handler)]
#![feature(box_as_ptr)]

extern crate alloc;
use alloc::*;
use core::arch::asm;
use core::{ffi::c_char, panic::PanicInfo};
use riscv::register;

use freertos_rust::*;
use riscv_rt::entry;

mod events;
mod setup_interrupts;
mod utils;

use utils::debug::{print_heap_info, print_stack_info};
use utils::narc::Narc;
use utils::reg::read_register;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(&format!("Panic: {}", info.message()));
    loop {}
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

// #[link(name = "write", kind = "static")]
unsafe extern "C" {
    fn puts(string: *const c_char, len: usize) -> i32;
}

fn println(string: &str) {
    unsafe {
        freertos_rs_enter_critical();
        puts(string.as_ptr(), string.len());
        puts("\n".as_ptr(), 1);
        freertos_rs_exit_critical();
    }
}

fn send_task(queue: Narc<Queue<i32>>) {
    for index in 0..10 {
        println(&format!("Sending: {}", index));

        match queue.send(index, Duration::infinite()) {
            Ok(_) => println("Sent!"),
            Err(e) => println(&format!("Failed to sent: {:?}", e)),
        }
    }
    println("Done sending!");
}

fn recv_task(queue: Narc<Queue<i32>>) {
    loop {
        println("Waiting to receive...");

        let index = match queue.receive(Duration::infinite()) {
            Ok(index) => index,
            Err(e) => {
                println(&format!("Failed to receive: {:?}", e));
                panic!();
            }
        };

        println(&format!("Received: {}", index));

        if index == 9 {
            println("Done receiving!");
            break;
        }
    }
}

fn inside_task() {
    for i in 0..100 {
        println(&format!("A task: {}", i));
    }
}

fn check_registers() {
    println("Reg dump:");
    for i in 0..32 {
        println(&format!("x{} = {}", i, read_register(i)));
    }
}

#[entry]
fn main() -> ! {
    print_stack_info();
    print_heap_info();

    println(&format!(
        "Max wait: {}",
        FreeRtosTimeUnitsShimmed::get_max_wait()
    ));

    check_registers();

    let queue = Narc::new(match Queue::<i32>::new(1) {
        Ok(queue) => queue,
        Err(error) => {
            println(&format!("Failed to initialize a queue: {:?}", error));
            panic!()
        }
    });

    Task::new()
        .name("send")
        .priority(TaskPriority(2))
        .start({
            let queue = queue.clone();
            |_| {
                send_task(queue);
            }
        })
        .expect("Send task failed to start");

    Task::new()
        .name("recv")
        .priority(TaskPriority(1))
        .start({
            let queue = queue.clone();
            |_| {
                recv_task(queue);
            }
        })
        .expect("Receive task failed to start");

    Task::new()
        .name("task1")
        .priority(TaskPriority(1))
        .stack_size(1024 * 2)
        .start(|_| {
            inside_task();
        })
        .expect("Failed to start");

    println("Starting scheduler");
    FreeRtosUtils::start_scheduler();
}

#![no_main]
#![no_std]
// #![feature(lang_items)]
#![feature(alloc_error_handler)]

use core::{ffi::c_char, panic::PanicInfo};
use freertos_rust::*;
use riscv_rt::entry;

extern crate alloc;
use alloc::{format, string::String};

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    println(
        info.message()
            .as_str()
            .expect("Failed to unwrap panic message"),
    );
    loop {
        println("panic");
    }
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

// #[link(name = "write", kind = "static")]
unsafe extern "C" {
    fn puts(string: *const c_char, len: usize) -> i32;
}

fn println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
        puts("\n".as_ptr(), 1);
    }
}

fn inside_task() {
    println("This is from within a task!");
}

#[entry]
fn main() -> ! {
    let mut s = String::new();
    s.push('S');
    s.push_str("tring!");
    println(&s);

    for i in 0..3 {
        unsafe {
            let message = format!("BEGIN {}", i);
            // let message = "BEGIN";

            freertos_rs_enter_critical();
            println(&message);
            // println(str::from_utf8_unchecked(&[(i + 48) as u8]));
            freertos_rs_exit_critical();
        }
    }

    // let mutex = Arc::new(Mutex::new(0).unwrap());

    let hello_task = Task::new()
        .name("hello_task")
        .priority(TaskPriority(1))
        .start(inside_task)
        .unwrap();

    unsafe {
        freertos_rs_enter_critical();
        println("Starting hello task: ");
        println(&hello_task.get_name().unwrap());

        println("All tasks: ");
        freertos_rs_exit_critical();
    }

    let tasks = FreeRtosUtils::get_all_tasks(None);
    for task in tasks.tasks {
        let name = task.name;

        unsafe {
            freertos_rs_enter_critical();
            println(&name);

            match task.task_state {
                FreeRtosTaskState::Running => println("Running"),
                FreeRtosTaskState::Ready => println("Ready"),
                FreeRtosTaskState::Blocked => println("Blocked"),
                FreeRtosTaskState::Suspended => println("Suspended"),
                FreeRtosTaskState::Deleted => println("Deleted"),
            };

            freertos_rs_exit_critical();
        }
    }

    let curr_task = Task::current().unwrap();

    unsafe {
        freertos_rs_enter_critical();
        println("Current task: ");
        println(&curr_task.get_name().unwrap());

        println("STARTING SCHEDULER");
        freertos_rs_exit_critical();
    }

    // let lock = mutex.lock(Duration::infinite()).unwrap();
    // if *lock == 1 {
    //     println("Lets goooo");
    // }

    // unsafe {
    //     freertos_rs_vTaskStartScheduler();
    // }

    FreeRtosUtils::start_scheduler();
}

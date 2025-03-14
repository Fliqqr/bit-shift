#![no_main]
#![no_std]
// #![feature(lang_items)]
#![feature(alloc_error_handler)]

use freertos_rust::*;
use riscv_rt::entry;

extern crate panic_halt;

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

use checksum::WithChecksum;

#[derive(WithChecksum)]
struct Test {
    test: i64,
}

// #[link(name = "c", kind = "static")]
// unsafe extern "C" {
//     fn puts(string: *const u8) -> i32;
// }

#[entry]
fn main() -> ! {
    let mut i = 0;
    let mut t = Test { test: 2 };

    Task::new()
        .name("hello")
        .stack_size(128)
        .priority(TaskPriority(1))
        .start(move || {
            i += 1;
            t.test += 1;

            if i > 100 && t.test > 420 {
                panic!("End");
            }

            // unsafe {
            //     puts("Hello world".as_ptr());
            // }

            freertos_rust::CurrentTask::delay(Duration::ms(1000));
        })
        .unwrap();

    FreeRtosUtils::start_scheduler();
}

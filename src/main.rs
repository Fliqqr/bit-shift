#![no_main]
#![no_std]

#![feature(lang_items)]
#![feature(alloc_error_handler)]

use core::panic::PanicInfo;

use freertos_rust::*;
use riscv_rt::entry;

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;

use checksum::WithChecksum;

#[derive(WithChecksum)]
struct Test {
    test: i64,
}

#[panic_handler]
fn panic(_panic: &PanicInfo<'_>) -> ! {
    loop {}
}


#[entry]
fn main() -> ! {
    loop {}
}
#![no_main]
// #![no_std]

use core::panic::PanicInfo;

struct Test {
    test: i64,
}

#[panic_handler]
fn panic(_panic: &PanicInfo<'_>) -> ! {
    let t = Test { test: 6 };

    loop {}
}

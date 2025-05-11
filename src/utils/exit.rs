use core::{ffi::c_int, hint::unreachable_unchecked};

use freertos_rust::freertos_rs_enter_critical;

use crate::println;

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) -> ! {
    unsafe {
        // This should prevent any interrupts
        freertos_rs_enter_critical();
        _exit(status);

        #[allow(clippy::empty_loop)]
        loop {}
        unreachable_unchecked();
    }
}

pub fn exit_with_message(message: &str) -> ! {
    unsafe {
        println!(message);
        exit(1);
    }
}

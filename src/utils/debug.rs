extern crate alloc;
use alloc::*;

use crate::utils::print::println;

pub fn print_heap_info() {
    unsafe extern "C" {
        static _heap_size: u8;
    }
    unsafe {
        let heap_start = riscv_rt::heap_start() as usize;
        let heap_size = &_heap_size as *const u8 as usize;

        println(&format!("Heap size: {}", heap_size));
        println(&format!(
            "Heap range: 0x{:x} - 0x{:x}",
            heap_start,
            heap_start + heap_size
        ));
    }
}

pub fn print_stack_info() {
    unsafe extern "C" {
        static _stack_start: u8;
        static _hart_stack_size: u8;
    }
    unsafe {
        let stack_start = &_stack_start as *const u8 as usize;
        let stack_size = &_hart_stack_size as *const u8 as usize;

        println(&format!("Stack size: {}", stack_size));
        println(&format!(
            "Stack range: 0x{:x} - 0x{:x}",
            stack_start,
            stack_start + stack_size
        ));
    }
}

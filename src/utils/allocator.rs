use freertos_rust::{FreeRtosVoidPtr, freertos_rs_pvPortMalloc, freertos_rs_vPortFree};

use crate::checkpoint;
use core::alloc::{GlobalAlloc, Layout};

// 1MB
const SAFE_HEAP_SIZE: u32 = 1 * 1000 * 1000;

pub struct SafeFreeRtosAllocator;

unsafe impl GlobalAlloc for SafeFreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        todo!()
    }

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
        todo!()
    }
}

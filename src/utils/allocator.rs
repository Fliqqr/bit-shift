use freertos_rust::{FreeRtosVoidPtr, freertos_rs_pvPortMalloc, freertos_rs_vPortFree};

use crate::checkpoint;
use core::alloc::{GlobalAlloc, Layout};

pub struct SafeFreeRtosAllocator;

unsafe impl GlobalAlloc for SafeFreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        checkpoint(2, || {
            let res = unsafe { freertos_rs_pvPortMalloc(layout.size() as u32) };
            Ok(res as *mut u8)
        })
        .expect("Alloc failed")
    }

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
        checkpoint(2, || {
            unsafe { freertos_rs_vPortFree(ptr as FreeRtosVoidPtr) };
            Ok(())
        })
        .expect("Dealloc failed");
    }
}

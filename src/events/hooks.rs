#![allow(non_snake_case)]

// extern crate alloc;
// use alloc::*;
use freertos_rust::{FreeRtosCharPtr, FreeRtosTaskHandle};

use crate::println;

#[unsafe(no_mangle)]
fn vApplicationMallocFailedHook() {
    println("Malloc failed");
}

#[unsafe(no_mangle)]
fn vApplicationStackOverflowHook(_pxTask: FreeRtosTaskHandle, pcTaskName: FreeRtosCharPtr) {
    // println(&format!("Stack overflow: {:?}", pcTaskName));
    println("Stack overflow");
}

#[unsafe(no_mangle)]
fn vApplicationIdleHook() {}

#[unsafe(no_mangle)]
fn vApplicationTickHook() {}

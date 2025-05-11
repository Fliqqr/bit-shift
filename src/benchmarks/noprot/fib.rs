use core::fmt::Write;

use alloc::format;
use freertos_rust::CriticalRegion;
use rng::random;
use signature::entry;

use crate::{
    bench_assert_eq,
    checkpoint::{self, Error, cfc::checkpoint},
    println,
    utils::{exit::exit, reg::corrupt_ra},
    vars::{repeat_modification::MultiVar, safe_mutable::SafeMut},
};

pub fn fib(n: u8) -> u32 {
    let mut a1 = 0;
    let mut b1 = 1;
    let mut tmp1 = 0;

    for _ in 0..n {
        tmp1 = a1;

        a1 = b1;

        b1 += tmp1;
    }
    a1
}

pub fn test() {
    println!("TEST: Fib (no prot)");

    let mut sum = 0;

    for i in 0..15 {
        sum += fib(i);
    }

    bench_assert_eq!(sum, 986);

    println!("TEST: Fib - PASSED");
}

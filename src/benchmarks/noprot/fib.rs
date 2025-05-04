use core::fmt::Write;

use signature::entry;

use crate::{
    checkpoint::{self, cfc::checkpoint},
    println,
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
    println!("TEST: Fib");
    let mut sum = 0;

    for i in 0..10 {
        let f = fib(i);
        sum += f;
    }

    assert_eq!(sum, 88);

    println!("TEST: Fib - PASSED");
}

#![allow(static_mut_refs)]

use alloc::string::String;
use signature::cfcss_root;

#[cfcss_root]
pub mod cfc {
    use alloc::format;
    use signature::entry;

    use crate::utils::print::println;

    #[entry]
    pub fn test0() {
        println("Test 0");
        for _ in 0..3 {
            test1();
        }
        test3();
    }

    fn test1() {
        println("Test 1");
        test2();
        test4();
    }

    fn test2() {
        println("Test 2");
    }

    fn test3() {
        println("Test 3");
        test4();
        test5();
    }

    fn test4() {
        println("Test 4");
    }

    fn test5() {
        println("Test 5");
        foo();
    }

    fn foo() {
        println("Foo");
    }
}

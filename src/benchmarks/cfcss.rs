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
        println("TEST: CFCSS");

        let res = test1(1) + test3(3);

        assert_eq!(res, 78125065);

        println("TEST: CFCSS - PASSED");
    }

    fn test1(x: u32) -> u32 {
        test2(x + 2) + test4(x + 4)
    }

    fn test2(mut x: u32) -> u32 {
        for _ in 0..10 {
            x += 1;
        }
        x
    }

    fn test3(x: u32) -> u32 {
        test4(x + 4) + test5(x + 5)
    }

    fn test4(mut x: u32) -> u32 {
        for _ in 0..20 {
            x += 1;
        }
        x
    }

    fn test5(mut x: u32) -> u32 {
        for _ in 0..10 {
            x *= 5
        }
        x
    }
}

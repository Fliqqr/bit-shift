use signature::cfcss_root;

// #[cfcss_root]
pub mod cfc {
    use core::fmt::Write;

    use alloc::format;
    use rng::random;
    use signature::entry;

    use crate::{
        bench_assert_eq,
        checkpoint::{self, cfc::checkpoint},
        majority::find_majority,
        println,
        utils::{
            exit::{exit, exit_with_message},
            reg::corrupt_ra,
        },
        vars::{repeat_modification::MultiVar, safe_mutable::SafeMut},
    };

    pub fn fib(n: u32) -> Result<u32, ()> {
        let mut a = 0;
        let mut b = 1;
        let mut tmp = 0;

        for _ in 0..n {
            tmp = a;
            a = b;
            b += tmp;
        }

        Ok(a)
    }

    pub fn fib_dupl(n: u32) -> Result<u32, ()> {
        let mut a1 = 0;
        let mut a2 = 0;
        let mut b1 = 1;
        let mut b2 = 1;
        let mut tmp1 = 0;
        let mut tmp2 = 0;

        // if random() % 3 == 0 {
        //     corrupt_ra();
        // }

        for _ in 0..n {
            tmp1 = a1;
            tmp2 = a1;

            // if random() % 11 == 0 {
            //     return Err(());
            // }

            if tmp1 != tmp2 {
                return Err(());
            }

            a1 = b1;
            a2 = b1;

            if a1 != b2 {
                return Err(());
            }

            b1 += tmp1;
            b2 += tmp1;

            if b1 != b2 {
                return Err(());
            }
        }
        Ok(a1)
    }

    pub fn fib_multivar(n: u32) -> Result<u32, ()> {
        let mut a = MultiVar::new(0);
        let mut b = MultiVar::new(1);
        let mut tmp = MultiVar::new(0);

        for _ in 0..n {
            if tmp.edit(|t| *t = *a).is_err() {
                return Err(());
            }

            if a.edit(|a| *a = *b).is_err() {
                return Err(());
            }

            if b.edit(|b| *b += *tmp).is_err() {
                return Err(());
            }
        }
        Ok(*a)
    }

    pub fn execute(x: u32) -> Result<u32, &'static str> {
        let mut results = [0; 3];

        checkpoint(2, || {
            if let Ok(res) = fib(x) {
                results[0] = res;
            } else {
                return Err(checkpoint::Error::Retry);
            }
            Ok(())
        });

        checkpoint(2, || {
            if let Ok(res) = fib_dupl(x) {
                results[1] = res;
            } else {
                return Err(checkpoint::Error::Retry);
            }
            Ok(())
        });

        checkpoint(2, || {
            if let Ok(res) = fib_multivar(x) {
                results[2] = res;
            } else {
                return Err(checkpoint::Error::Retry);
            }
            Ok(())
        });

        find_majority(&results)
    }

    // #[entry]
    pub fn test() {
        println!("TEST: Fib (prot)");

        let mut sum = MultiVar::new(0);
        let mut ind = MultiVar::new(0);

        while *ind < 15 {
            // println!(&format!("i: {}", *ind));

            let Ok(res) = checkpoint(2, || match fib_dupl(*ind) {
                Ok(f) => Ok(f),
                Err(_) => Err(checkpoint::Error::Retry),
            }) else {
                exit_with_message("message");
            };

            sum.edit(|s| *s += res);
            ind.edit(|i| *i += 1);
        }

        bench_assert_eq!(*sum, 986);

        println!("TEST: Fib - PASSED");
    }
}

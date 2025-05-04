use signature::cfcss_root;

// #[cfcss_root]
pub mod cfc {
    use core::fmt::Write;

    use signature::entry;

    use crate::{
        checkpoint::{self, cfc::checkpoint},
        println,
        vars::{repeat_modification::MultiVar, safe_mutable::SafeMut},
    };

    pub fn fib(n: u8) -> Result<u32, ()> {
        let mut a1 = 0;
        let mut a2 = 0;
        let mut b1 = 1;
        let mut b2 = 1;
        let mut tmp1 = 0;
        let mut tmp2 = 0;

        for _ in 0..n {
            tmp1 = a1;
            tmp2 = a1;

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

    pub fn fib_multivar(n: u8) -> Result<u32, ()> {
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

    pub fn fib_safe_mut(n: u8) -> Result<u32, ()> {
        #[derive(PartialEq, Clone)]
        struct Data {
            a: u32,
            b: u32,
            tmp: u32,
        }

        impl SafeMut for Data {}

        let mut data = Data { a: 0, b: 1, tmp: 0 };

        for _ in 0..n {
            data.safe_mut(|data| {
                data.tmp = data.a;
                data.a = data.b;
                data.b += data.tmp;
            })
            .map_err(|_| ())?;
        }
        Ok(data.a)
    }

    pub fn execute(x: u8) -> Result<u32, &'static str> {
        if let Ok(res) = checkpoint(1, || match fib(x) {
            Ok(res) => Ok(res),
            Err(_) => Err(checkpoint::Error::Abort),
        }) {
            return Ok(res);
        }

        if let Ok(res) = checkpoint(0, || match fib_safe_mut(x) {
            Ok(res) => Ok(res),
            Err(_) => Err(checkpoint::Error::Abort),
        }) {
            return Ok(res);
        }

        if let Ok(res) = checkpoint(0, || match fib_multivar(x) {
            Ok(res) => Ok(res),
            Err(_) => Err(checkpoint::Error::Abort),
        }) {
            return Ok(res);
        }

        Err("Fib versions exhausted")
    }

    // #[entry]
    pub fn test() {
        println!("TEST: Fib");
        let mut sum = 0;

        for i in 0..10 {
            let f = execute(i).unwrap();
            sum += f;
        }

        assert_eq!(sum, 88);

        println!("TEST: Fib - PASSED");
    }
}

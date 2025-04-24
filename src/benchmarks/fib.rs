use signature::cfcss_root;

#[cfcss_root]
pub mod cfc {
    use core::fmt::Write;

    use signature::entry;

    use crate::{
        checkpoint,
        safe_mutable::{self, SafeMut},
        utils::{
            print::{StackString, println},
            reg::corrupt_ra,
        },
        version_dispatch::VersionDispatch,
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

    // pub fn fib_checkpoint(n: u8) -> Result<u32, ()> {
    //     let mut a1 = 0;
    //     let mut a2 = 0;
    //     let mut b1 = 1;
    //     let mut b2 = 1;
    //     let mut tmp1 = 0;
    //     let mut tmp2 = 0;

    //     for _ in 0..n {
    //         (a1, b1, tmp1) = checkpoint(|| {
    //             tmp1 = a1;
    //             a1 = b1;
    //             b1 += tmp1;

    //             Ok((a1, b1, tmp1))
    //         })
    //         .map_err(|_| ())?;

    //         (a2, b2, tmp2) = checkpoint(|| {
    //             tmp2 = a2;
    //             a2 = b2;
    //             b2 += tmp2;

    //             Ok((a2, b2, tmp2))
    //         })
    //         .map_err(|_| ())?;
    //     }

    //     if a1 != a2 {
    //         return Err(());
    //     }

    //     Ok(a1)
    // }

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
        if let Ok(res) = fib(x) {
            return Ok(res);
        }

        // if let Ok(res) = fib_checkpoint(x) {
        //     return Ok(res);
        // }

        if let Ok(res) = fib_safe_mut(x) {
            return Ok(res);
        }

        Err("Fib versions exhausted")
    }

    #[entry]
    pub fn test() {
        println("TEST: Fib");
        let mut sum = 0;

        for i in 0..10 {
            let f = execute(i).unwrap();

            // let mut buf = StackString::<30>::new();
            // write!(&mut buf, "fib. num. {}: {}", i, f);
            // println(buf.as_str().unwrap());

            // println(&format!("fib. num. {}: {}", i, f));
            sum += f;
        }

        assert_eq!(sum, 88);

        println("TEST: Fib - PASSED");
    }
}

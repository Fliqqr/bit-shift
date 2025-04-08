use signature::cfcss_root;

#[cfcss_root]
pub mod cfc {
    use core::fmt::Write;

    use signature::entry;

    use crate::{
        checkpoint,
        safe_mutable::{self, SafeMut},
        utils::print::{StackString, println},
        version_dispatch::VersionDispatch,
    };

    pub fn fib(n: u8) -> Result<u32, ()> {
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

    pub fn fib_checkpoint(n: u8) -> Result<u32, ()> {
        let mut a = 0;
        let mut b = 1;
        let mut tmp = 0;

        for _ in 0..n {
            (a, b, tmp) = checkpoint(|| {
                tmp = a;
                a = b;
                b += tmp;

                Ok((a, b, tmp))
            })
            .map_err(|_| ())?;
        }
        Ok(a)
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
        if let Ok(res) = fib(x) {
            return Ok(res);
        }

        if let Ok(res) = fib_checkpoint(x) {
            return Ok(res);
        }

        if let Ok(res) = fib_safe_mut(x) {
            return Ok(res);
        }

        Err("Fib versions exhausted")
    }

    #[entry]
    pub fn test() {
        println("TEST: Fib");
        let mut sum = 0;

        for i in 0..20 {
            let f = execute(i).unwrap();

            // let mut buf = StackString::<30>::new();
            // write!(&mut buf, "fib. num. {}: {}", i, f);
            // println(buf.as_str().unwrap());

            // println(&format!("fib. num. {}: {}", i, f));
            sum += f;
        }

        assert_eq!(sum, 10945);

        println("TEST: Fib - PASSED");
    }
}

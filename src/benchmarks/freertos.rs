use alloc::format;
use freertos_rust::Task;

use super::{noprot, prot};
use crate::{println, utils};

#[cfg(feature = "no_prot")]
use noprot::*;
#[cfg(not(feature = "no_prot"))]
use prot::*;

#[cfg(feature = "no_prot")]
pub fn benchmarks() {
    use crate::{benchmarks, utils::exit::exit};

    Task::new().name("Baseline tests").start(|_| {
        println!("== Baseline tests ==");

        #[cfg(feature = "fib")]
        {
            let start = utils::time::cycles();
            fib::test();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "matrix")]
        {
            let start = utils::time::cycles();
            matrix::dot_product_test();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "cfcss")]
        {
            let start = utils::time::cycles();
            cfcss::test0();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "bubblesort")]
        {
            let start = utils::time::cycles();
            bubblesort::test_sort();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "crc")]
        {
            let start = utils::time::cycles();
            crc::test_crcu16();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
    });
}

#[cfg(not(feature = "no_prot"))]
pub fn benchmarks() {
    use crate::{
        benchmarks,
        checkpoint::cfc::checkpoint,
        utils::exit::{exit, exit_with_message},
    };

    // checkpoint(2, || {
    Task::new().name("Protected tests").start(|_| {
        println!("== Protected tests ==");

        #[cfg(feature = "fib")]
        {
            let start = utils::time::cycles();

            if checkpoint(1, || {
                fib::cfc::test();
                Ok(())
            })
            .is_err()
            {
                exit_with_message("Fib test failed to execute.")
            }

            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "matrix")]
        {
            let start = utils::time::cycles();

            checkpoint(2, || {
                matrix::dot_product_test();
                Ok(())
            })
            .expect("Matrix test failed to execute.");

            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "cfcss")]
        {
            let start = utils::time::cycles();

            checkpoint(2, || {
                cfcss::cfc::test0();
                Ok(())
            })
            .expect("CFCSS test failed to execute.");

            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "bubblesort")]
        {
            let start = utils::time::cycles();

            checkpoint(2, || {
                bubblesort::cfc::test_sort();
                Ok(())
            })
            .expect("Bubblesort test failed to execute.");

            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "crc")]
        {
            let start = utils::time::cycles();

            checkpoint(2, || {
                crc::cfc::test_crcu16();
                Ok(())
            })
            .expect("CRC test failed to execute.");

            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
    });

    //     Ok(())
    // })
    // .expect("Tests failed to start");
}

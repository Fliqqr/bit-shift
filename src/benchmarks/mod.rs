pub mod noprot;
pub mod prot;

use alloc::format;
use freertos_rust::Task;

#[cfg(feature = "no_prot")]
use noprot::*;
#[cfg(not(feature = "no_prot"))]
use prot::*;

use crate::{println, utils};

#[cfg(feature = "no_prot")]
pub fn benchmarks() {
    use crate::{benchmarks, utils::exit::exit};

    Task::new().name("Baseline tests").start(|_| {
        println!("== Baseline tests ==");

        #[cfg(feature = "fib")]
        {
            let start = utils::time::cycles();
            benchmarks::fib::test();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "matrix")]
        {
            let start = utils::time::cycles();
            benchmarks::matrix::dot_product_test();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "cfcss")]
        {
            let start = utils::time::cycles();
            benchmarks::cfcss::test0();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "bubblesort")]
        {
            let start = utils::time::cycles();
            benchmarks::bubblesort::test_sort();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "crc")]
        {
            let start = utils::time::cycles();
            benchmarks::crc::test_crcu16();
            let diff = utils::time::cycles() - start;

            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
    });
}

#[cfg(not(feature = "no_prot"))]
pub fn benchmarks() {
    use crate::{benchmarks, checkpoint::cfc::checkpoint, utils::exit::exit};

    checkpoint(2, || {
        Task::new().name("Protected tests").start(|_| {
            println!("== Protected tests ==");

            #[cfg(feature = "fib")]
            {
                let start = utils::time::cycles();

                checkpoint(2, || {
                    benchmarks::fib::cfc::test();
                    Ok(())
                })
                .expect("Fib test failed to execute.");

                let diff = utils::time::cycles() - start;
                println!(&format!("Cycles: {}", diff));
            }

            #[cfg(feature = "matrix")]
            {
                let start = utils::time::cycles();

                checkpoint(2, || {
                    benchmarks::matrix::dot_product_test();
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
                    benchmarks::cfcss::cfc::test0();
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
                    benchmarks::bubblesort::cfc::test_sort();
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
                    benchmarks::crc::cfc::test_crcu16();
                    Ok(())
                })
                .expect("CRC test failed to execute.");

                let diff = utils::time::cycles() - start;
                println!(&format!("Cycles: {}", diff));
            }

            println!("All tests OK");
            exit(0);
        });

        Ok(())
    })
    .expect("Tests failed to start");
}

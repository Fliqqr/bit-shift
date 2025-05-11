use signature::cfcss_root;

// #[cfcss_root]
pub mod cfc {
    use alloc::vec::Vec;
    use freertos_rust::{CriticalRegion, freertos_rs_enter_critical, freertos_rs_exit_critical};
    use signature::entry;

    use crate::{
        checkpoint::cfc::checkpoint,
        majority::find_majority,
        println,
        utils::exit::{exit, exit_with_message},
        vars::repeat_modification::MultiVar,
    };

    fn sort(arr: &mut [u32]) -> Result<(), ()> {
        let mut end = arr.len() - 1;

        while end > 0 {
            for i in 0..end {
                if arr[i] > arr[i + 1] {
                    arr.swap(i, i + 1);
                }
            }
            end -= 1;
        }

        Ok(())
    }

    fn sort2(arr: &mut [u32]) -> Result<(), ()> {
        let mut end = MultiVar::new(arr.len() - 1);

        while *end > 0 {
            let mut i = MultiVar::new(0);

            while *i < *end {
                if arr[*i] > arr[*i + 1] {
                    arr.swap(*i, *i + 1);
                }
                if i.edit(|i| *i += 1).is_err() {
                    return Err(());
                }
            }
            if end.edit(|e| *e -= 1).is_err() {
                return Err(());
            }
        }

        Ok(())
    }

    // #[entry]
    pub fn test_sort() {
        println!("TEST: Bubblesort");

        // let mut results = Vec::new();

        let Ok(res) = checkpoint(2, || {
            let mut arr = [4, 2, 6, 5, 1, 3];
            sort(&mut arr);
            Ok(arr)
        }) else {
            exit_with_message("failed")
        };
        // {
        //     results.push(res)
        // }

        // if let Ok(res) = checkpoint(1, || {
        //     let mut arr = [4, 2, 6, 5, 1, 3];
        //     sort2(&mut arr);
        //     Ok(arr)
        // }) {
        //     results.push(res)
        // }

        // if let Ok(res) = checkpoint(1, || {
        //     let mut arr = [4, 2, 6, 5, 1, 3];
        //     sort(&mut arr);
        //     Ok(arr)
        // }) {
        //     results.push(res)
        // }

        // let Ok(maj) = find_majority(&results) else {
        //     panic!("No majority element");
        // };

        assert_eq!(res, [1, 2, 3, 4, 5, 6]);

        println!("TEST: Bubblesort - PASSED");
        // exit(0);
    }
}

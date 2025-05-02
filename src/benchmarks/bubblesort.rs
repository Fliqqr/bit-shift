use signature::cfcss_root;

#[cfcss_root]
pub mod cfc {
    use signature::entry;

    use crate::utils::print::println;

    fn sort(arr: &mut [u32]) {
        let mut end = arr.len() - 1;
        while end > 0 {
            for i in 0..end {
                if arr[i] > arr[i + 1] {
                    arr.swap(i, i + 1);
                }
            }
            end -= 1;
        }
    }

    #[entry]
    pub fn test_sort() {
        println("TEST: Bubblesort");

        let mut arr = [4, 2, 6, 5, 1, 3];
        sort(&mut arr);

        assert_eq!(arr, [1, 2, 3, 4, 5, 6]);

        println("TEST: Bubblesort - PASSED");
    }
}

#[macro_export]
macro_rules! bench_assert_eq {
    ($left:expr, $right:expr) => {
        if $left != $right {
            exit(2)
        }
    };
}

use signature::{cfcss_root, signed};

#[cfcss_root]
pub mod branch_protected_functions {
    use signature::signed;

    static mut RUNTIME_SIGNATURE: u32 = 0;
    static mut SOURCE_SIGNATURE: u32 = 0;

    #[signed]
    pub(crate) fn test1() -> Result<(), &'static str> {
        todo!()
    }

    #[signed]
    pub(crate) fn test2() -> Result<(), &'static str> {
        let sig = test2_FUNC_SIGN;

        let diff = test2_TO_test1_EDGE_SIGNATURE;

        test1();

        Ok(())
    }

    #[signed]
    pub(crate) fn test3() -> Result<(), &'static str> {
        let sig = test3_FUNC_SIGN;

        let edge = test3_TO_test2_EDGE_SIGNATURE;

        test2();

        Ok(())
    }
}

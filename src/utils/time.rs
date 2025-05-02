unsafe extern "C" {
    fn get_cycles() -> u64;
}

pub fn cycles() -> u64 {
    unsafe { get_cycles() }
}

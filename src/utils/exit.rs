use core::ffi::c_int;

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) {
    unsafe {
        _exit(status);
    }
}

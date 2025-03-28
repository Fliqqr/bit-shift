use core::{ffi::c_char, fmt::Write, str};
use freertos_rust::{freertos_rs_enter_critical, freertos_rs_exit_critical};

unsafe extern "C" {
    fn puts(string: *const c_char, len: usize) -> i32;
}

pub fn println(string: &str) {
    unsafe {
        // Entering critical here is very dangerous and will cause
        // a failure if the system enters an interrupt during it

        // freertos_rs_enter_critical();
        puts(string.as_ptr(), string.len());
        puts("\n".as_ptr(), 1);
        // freertos_rs_exit_critical();
    }
}

// Possibly a safe way to print from interrupt, needs to be tested
// Probably not safe actually, FreeRTOS-rust does not implement taskENTER_CRITICAL_FROM_ISR()
pub fn println_critical(string: &'static str) {
    unsafe {
        freertos_rs_enter_critical();
        puts(string.as_ptr(), string.len());
        puts("\n".as_ptr(), 1);
        freertos_rs_exit_critical();
    }
}

#[derive(Debug)]
pub enum WriteBufferError {
    BufferOverflow,
}

// Simple stack allocated string
pub struct StackString<const N: usize> {
    buf: [u8; N],
    cur: usize,
}

impl<const N: usize> StackString<N> {
    pub fn new() -> Self {
        Self {
            buf: [u8::default(); N],
            cur: 0,
        }
    }

    pub fn write(&mut self, string: &str) {
        for ch in string.as_bytes() {
            if self.cur < N {
                self.buf[self.cur] = *ch;
            }
            self.cur += 1;
        }
    }

    pub fn as_str(&self) -> Result<&'static str, WriteBufferError> {
        if self.cur >= N {
            return Err(WriteBufferError::BufferOverflow);
        }

        let string = unsafe { str::from_raw_parts(self.buf.as_ptr(), self.cur) };

        Ok(string)
    }
}

impl<const N: usize> Write for StackString<N> {
    fn write_str(&mut self, s: &str) -> core::fmt::Result {
        self.write(s);
        if self.cur > N {
            return Err(core::fmt::Error);
        }
        Ok(())
    }
}

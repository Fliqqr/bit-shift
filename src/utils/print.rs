use core::{ffi::c_char, fmt::Write, str};
use freertos_rust::{freertos_rs_enter_critical, freertos_rs_exit_critical};

unsafe extern "C" {
    fn puts(string: *const c_char, len: usize) -> i32;
}

#[inline(always)]
pub fn _println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
        puts("\n".as_ptr(), 1);
    }
}

#[inline(always)]
pub fn _print(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
    }
}

#[macro_export]
macro_rules! println {
    ($last:expr) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_println};

            _println($last);
        }
    };
    ($first:expr, $($rest:expr),+) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_print};

            _print($first);
            $crate::println!($($rest),*);
        }
    };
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

// This can cause stack stack overflow?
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

    pub fn flush(&mut self) {
        while self.cur != 0 {
            self.cur -= 1;
            self.buf[self.cur] = u8::default();
        }
    }

    pub fn as_str(&self) -> Result<&str, WriteBufferError> {
        if self.cur >= N {
            return Err(WriteBufferError::BufferOverflow);
        }
        Ok(unsafe { str::from_raw_parts(self.buf.as_ptr(), self.cur) })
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

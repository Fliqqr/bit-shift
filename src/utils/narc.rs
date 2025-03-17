use alloc::boxed::Box;
use core::ops::Deref;

pub struct Narc<T> {
    inner: *mut Inner<T>,
}

struct Inner<T> {
    value: T,
    ref_count: usize, // Non-atomic reference count
}

impl<T> Narc<T> {
    pub fn new(value: T) -> Self {
        let inner = Box::new(Inner {
            value,
            ref_count: 1,
        });

        Self {
            inner: Box::into_raw(inner),
        }
    }

    pub fn clone(&self) -> Self {
        unsafe {
            (*self.inner).ref_count += 1;
        }

        Self { inner: self.inner }
    }
}

impl<T> Deref for Narc<T> {
    type Target = T;

    fn deref(&self) -> &Self::Target {
        unsafe { &(*self.inner).value }
    }
}

impl<T> Drop for Narc<T> {
    fn drop(&mut self) {
        unsafe {
            (*self.inner).ref_count -= 1;
            if (*self.inner).ref_count == 0 {
                drop(Box::from_raw(self.inner));
            }
        }
    }
}

// SAFETY: This implementation is valid because we only mark Narc<T> as Send if T itself is Send.
// However, it is still *not* thread-safe and must not be shared between threads simultaneously.
unsafe impl<T: Send> Send for Narc<T> {}

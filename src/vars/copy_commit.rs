use core::ops::{Deref, DerefMut};

pub struct CopyCommit<T> {
    ptr: *mut T,
    clone: T,
}

impl<T: Clone> CopyCommit<T> {
    pub fn new(ptr: *mut T) -> Self {
        Self {
            ptr,
            clone: unsafe { (*ptr).clone() },
        }
    }

    pub fn commit(self) -> Result<(), ()> {
        unsafe { *self.ptr = self.clone };
        Ok(())
    }
}

impl<T> Deref for CopyCommit<T> {
    type Target = T;

    fn deref(&self) -> &Self::Target {
        unsafe { &self.clone }
    }
}

impl<T> DerefMut for CopyCommit<T> {
    fn deref_mut(&mut self) -> &mut Self::Target {
        unsafe { &mut self.clone }
    }
}

pub struct Commitable<T> {
    value: T,
    clone: T,
}

impl<T: Clone> Commitable<T> {
    pub fn sync(&mut self) {
        self.clone = self.value.clone();
    }

    pub fn commit(&mut self) {
        self.value = self.clone.clone();
    }
}

impl<T> Deref for Commitable<T> {
    type Target = T;

    fn deref(&self) -> &Self::Target {
        unsafe { &self.clone }
    }
}

impl<T> DerefMut for Commitable<T> {
    fn deref_mut(&mut self) -> &mut Self::Target {
        unsafe { &mut self.clone }
    }
}

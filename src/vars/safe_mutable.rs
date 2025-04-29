use core::ops::{Deref, DerefMut};

use alloc::vec::Vec;

#[derive(Debug)]
pub enum Error {
    MutFailed,
}

fn inner<F, T>(mut func: F, mut param: T) -> T
where
    F: FnMut(&mut T),
{
    func(&mut param);
    param
}

pub trait SafeMut: Clone + PartialEq {
    fn safe_mut<F>(&mut self, mut func: F) -> Result<(), Error>
    where
        Self: Sized,
        F: FnMut(&mut Self),
    {
        let r1 = inner(&mut func, self.clone());
        let r2 = inner(&mut func, self.clone());
        let r3 = inner(&mut func, self.clone());

        if r1 == r2 || r1 == r3 {
            *self = r1;
        } else if r2 == r3 {
            *self = r2;
        } else {
            return Err(Error::MutFailed);
        }

        Ok(())
    }
}

#[derive(Clone, Default, PartialEq)]
pub struct Foo {
    pub value: u32,
}

impl SafeMut for Foo {}

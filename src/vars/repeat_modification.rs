use core::ops::{Deref, DerefMut};

pub enum Error {
    EditFailed,
}

pub struct MultiVar<T> {
    vars: [T; 3],
}

impl<T: Clone + PartialEq> MultiVar<T> {
    #[inline(always)]
    pub fn new(var: T) -> Self {
        let copy1 = var.clone();
        let copy2 = var.clone();
        Self {
            vars: [var, copy1, copy2],
        }
    }

    // This also acts as a synchronization point after which
    // all the variable copies should be set to the same value
    #[inline(always)]
    pub fn check(&mut self) -> Result<(), Error> {
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
            self.vars[1] = self.vars[0].clone();
            self.vars[2] = self.vars[0].clone();
        } else if self.vars[1] == self.vars[2] {
            self.vars[0] = self.vars[1].clone();
        } else {
            return Err(Error::EditFailed);
        }

        Ok(())
    }

    #[inline(always)]
    pub fn edit<F>(&mut self, func: F) -> Result<(), Error>
    where
        F: Fn(&mut T),
    {
        func(&mut self.vars[0]);
        func(&mut self.vars[1]);
        func(&mut self.vars[2]);

        self.check()?;

        Ok(())
    }
}

impl<T> Deref for MultiVar<T> {
    type Target = T;

    fn deref(&self) -> &Self::Target {
        &self.vars[0]
    }
}

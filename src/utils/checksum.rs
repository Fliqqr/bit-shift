use crate::println;
use alloc::format;

const fn to_bytes<T>(value: &T) -> &[u8] {
    unsafe {
        core::slice::from_raw_parts(
            value as *const T as *const u8,
            core::mem::size_of::<T>(),
        )
    }
}

pub const fn const_checksum_u32(bytes: &[u8]) -> u32 {
    let mut hash: u32 = 0x811c9dc5; // FNV-1a prime
    let mut i = 0;

    while i < bytes.len() {
        hash ^= bytes[i] as u32;
        hash = hash.wrapping_mul(0x01000193); // FNV-1a 32-bit prime
        i += 1;
    }

    // Final avalanche
    hash ^= hash >> 16;
    hash = hash.wrapping_mul(0x85ebca6b);
    hash ^= hash >> 13;
    hash = hash.wrapping_mul(0xc2b2ae35);
    hash ^= hash >> 16;

    hash
}

#[macro_export]
macro_rules! with_checksum_str {
    ($s:literal, $mutable:literal) => {
        WithChecksum {
            data: $s,
            // The macro ensures $s.as_bytes() is evaluated into a
            // constant byte array literal before calling the const fn.
            checksum: checksum::const_checksum_u32($s.as_bytes()) ^ $mutable as u32,
            mutable: $mutable
        }
    };
}

impl<'a> Checksum for &'a str {
    fn checksum(&self) -> u32 {
        let bytes = self.as_bytes();

        const_checksum_u32(bytes)
    }
}

pub trait Checksum {
    fn checksum(&self) -> u32;
}

pub struct WithChecksum<T> {
    pub(crate) data: T,
    pub(crate) checksum: u32,
    pub(crate) mutable: bool,
}

#[derive(Debug)]
pub enum Error {
    ChecksumMismatch,
    Immutable
}

impl<T: Checksum> WithChecksum<T> {
    pub fn new(data: T, mutable: bool) -> Self {
        Self {
            checksum: data.checksum() ^ mutable as u32,
            data: data,
            mutable,
        }
    }

    pub fn is_checksum_valid(&self) -> bool {
        // Optionally, we could erase data at this point if our main goal is to
        // prevent sensitive data from leaking
        (self.data.checksum() ^ self.mutable as u32) == self.checksum 
    }

    pub fn get<'a>(&'a self) -> Result<&'a T, Error> {
        if !self.is_checksum_valid() {
            return Err(Error::ChecksumMismatch);
        }

        Ok(&self.data)
    } 

    pub fn update<F>(&mut self, func: F) -> Result<(), Error> 
    where
        F: Fn(&mut T)
    {
        if !self.is_checksum_valid() {
            return Err(Error::ChecksumMismatch);
        }

        if !self.mutable {
            return Err(Error::Immutable);
        } 

        func(&mut self.data);

        self.checksum = self.data.checksum() ^ self.mutable as u32;

        Ok(())
    }
}


use alloc::string::{String, ToString};

use crate::utils::checksum::{Checksum, WithChecksum, const_checksum_u32};

pub struct SecretKey {
    pub(crate) key: String,
}

impl Checksum for SecretKey {
    fn checksum(&self) -> u32
        where
            Self: Sized {
        
        const_checksum_u32(self.key.as_bytes())
    }
}

impl SecretKey {
    fn new(key: impl ToString) -> Self {
        Self { key: key.to_string() }
    }
}

pub struct SecretsManager {
    pub(crate) secret: WithChecksum<SecretKey>,
}

impl SecretsManager {
    pub fn new() -> Self {
        Self {
            // Pretend this is loaded from secure file or via API call
            secret: WithChecksum::new(SecretKey::new("Password"),  true)
        }
    }
}
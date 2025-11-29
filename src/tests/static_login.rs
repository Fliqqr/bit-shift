/*
This testing scenario assumes the attacker can manipulate sensitive memory (KEY)
via Rowhammer attacks in an attempt to gain the protected secret ("SECRET MESSAGE").

We assume the worst case scenario, where the attackers manages perfect access to the desired
pieces of memory. Our goal here is to secure the KEY and the SECRET against being leaked.
*/

use alloc::{format, string::ToString, vec};
use signature::cfcss_root;

use crate::{
    checkpoint::{self, cfc::checkpoint}, 
    println,
    tests::secret::SecretsManager, utils::checksum::{self, WithChecksum},
    with_checksum_str,
};

unsafe extern "C" {
    unsafe static TOTAL_HEAP_SIZE: usize;
}

// Simulating config/env variable; this would be encrypted in real use-cases
static mut KEY: WithChecksum<&str> = with_checksum_str!("Password", false);

#[cfcss_root]
mod protected {
    use signature::entry;
    use alloc::format;

    use crate::{
        println, 
        tests::{
            secret::SecretsManager, 
            static_login::KEY
        }, 
        utils::checksum::WithChecksum
    };

    #[entry]
    fn entry(password: &str) -> Result<SecretsManager, &'static str> {    
        if password != unsafe { *KEY.get().map_err(|_| "Checksum error")? } {
            return Err("Wrong password");
        }

        print_secret_message();

        Ok(SecretsManager::new())
    }

    fn print_secret_message()  {
        println!("SECRET MESSAGE");
    }
}

pub(crate) fn static_key_login() {
    println!(&format!("Total heap size: {}", unsafe { TOTAL_HEAP_SIZE }));

    // Simulating an attacker trying to jump directly to protected function;
    // should result in panic due to `invalid signature`
    let invalid_jump = checkpoint(0, || {
        protected::print_secret_message();

        Ok(())
    });
    
    assert!(invalid_jump.is_err());

    // Simulating an attacker trying to chanage the password;
    // should result in `ChecksumMismatch`
    unsafe {
        KEY.data = "Password1";
    }

    let injected_password = checkpoint(0, || {
        // This won't give us access despite the passwords matching as the checksum will be incorrect
        if let Err(e) = protected::entry("Password1") {
            println!("Error trying to log in: ", e);

            return Err(checkpoint::Error::CheckpointFailed)
        }

        Ok(())
    });

    assert!(injected_password.is_err());

    // Undoing corruption
    unsafe {
        KEY.data = "Password";
    }

    // Simulating attacker trying to change immutable variable by calling the `update` function
    let updating_immutable = checkpoint(0, || {
        if let Err(e) = unsafe { KEY.update(|key| {
            *key = "New password";
        })} {
            println!(&format!("Error trying to update password: {:?}", e));

            return Err(checkpoint::Error::CheckpointFailed)
        }

        Ok(())
    });

    assert!(updating_immutable.is_err());

    // Correct login that should work
    let correct_loggin = checkpoint(0, || {
        protected::entry("Password").map_err(|_| checkpoint::Error::Message("Failed to log in"))?;

        Ok(())
    });

    assert!(correct_loggin.is_ok());

    // Since update failed the underlying data shouldn't have been touched
    assert!(unsafe { KEY.is_checksum_valid() });

    println!("Test OK");
}
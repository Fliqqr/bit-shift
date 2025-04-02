use core::arch::asm;

unsafe extern "C" {
    static vector_table: u8;
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        // let _ = &vector_table;

        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
    }
}

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn exception_handler() {
    unsafe {
        asm!("j _start_trap");
    }
}

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!(
            // "la a0, vector_table",
            // "ori a0, a0, 0x1",
            // "csrw mtvec, a0",
            // Temporary solution
            "lui ra,0x10000",
            "jr 8(ra)",
        );
        core::hint::unreachable_unchecked();
    }
}

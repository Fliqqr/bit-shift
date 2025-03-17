use core::arch::asm;

unsafe extern "C" {
    static vector_table: u8;
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        let _ = &vector_table;

        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
    }
}

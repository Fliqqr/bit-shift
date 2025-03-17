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

// #[unsafe(export_name = "_setup_interrupts")]
// pub unsafe extern "Rust" fn setup_interrupts() {
//     unsafe {
//         let vector_start = &vector_table as *const u8 as usize;

//         asm!(
//             "ori {tmp}, {start}, 0x1",  // Set bit 0 to enable vectored mode
//             "csrw mtvec, {tmp}",        // Write to mtvec register
//             tmp = out(reg) _,           // Output register to hold modified address
//             start = in(reg) vector_start, // Input register with vector table address
//         );
//     }
// }

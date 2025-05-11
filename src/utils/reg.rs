use core::arch::asm;

#[inline(always)]
pub fn read_register(reg_num: u8) -> u32 {
    let reg_val: u32;
    unsafe {
        match reg_num {
            0 => asm!("mv {0}, x0", out(reg) reg_val),
            1 => asm!("mv {0}, x1", out(reg) reg_val),
            2 => asm!("mv {0}, x2", out(reg) reg_val),
            3 => asm!("mv {0}, x3", out(reg) reg_val),
            4 => asm!("mv {0}, x4", out(reg) reg_val),
            5 => asm!("mv {0}, x5", out(reg) reg_val),
            6 => asm!("mv {0}, x6", out(reg) reg_val),
            7 => asm!("mv {0}, x7", out(reg) reg_val),
            8 => asm!("mv {0}, x8", out(reg) reg_val),
            9 => asm!("mv {0}, x9", out(reg) reg_val),
            10 => asm!("mv {0}, x10", out(reg) reg_val),
            11 => asm!("mv {0}, x11", out(reg) reg_val),
            12 => asm!("mv {0}, x12", out(reg) reg_val),
            13 => asm!("mv {0}, x13", out(reg) reg_val),
            14 => asm!("mv {0}, x14", out(reg) reg_val),
            15 => asm!("mv {0}, x15", out(reg) reg_val),
            16 => asm!("mv {0}, x16", out(reg) reg_val),
            17 => asm!("mv {0}, x17", out(reg) reg_val),
            18 => asm!("mv {0}, x18", out(reg) reg_val),
            19 => asm!("mv {0}, x19", out(reg) reg_val),
            20 => asm!("mv {0}, x20", out(reg) reg_val),
            21 => asm!("mv {0}, x21", out(reg) reg_val),
            22 => asm!("mv {0}, x22", out(reg) reg_val),
            23 => asm!("mv {0}, x23", out(reg) reg_val),
            24 => asm!("mv {0}, x24", out(reg) reg_val),
            25 => asm!("mv {0}, x25", out(reg) reg_val),
            26 => asm!("mv {0}, x26", out(reg) reg_val),
            27 => asm!("mv {0}, x27", out(reg) reg_val),
            28 => asm!("mv {0}, x28", out(reg) reg_val),
            29 => asm!("mv {0}, x29", out(reg) reg_val),
            30 => asm!("mv {0}, x30", out(reg) reg_val),
            31 => asm!("mv {0}, x31", out(reg) reg_val),
            _ => panic!("Invalid register number!"),
        }
    }
    reg_val
}

#[inline(always)]
pub fn corrupt_ra() {
    unsafe {
        asm!(
            "li x1, 0xDEADBEEF", // Load the hardcoded corrupted value into x1 (RA)
            "li x2, 0xDEADBEEF", // Load the hardcoded corrupted value into x2 (SP)
            "ret",               // Return will trigger exception
            options(noreturn)
        );
    }
}

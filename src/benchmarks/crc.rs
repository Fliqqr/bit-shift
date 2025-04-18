use signature::cfcss_root;

#[cfcss_root]
pub mod cfc {
    use signature::entry;

    use crate::utils::print::println;

    /// CRC update using a u8
    pub fn crcu8(data: u8, mut crc: u16) -> u16 {
        let mut data = data;
        for _ in 0..8 {
            let x16 = (data & 1) ^ (crc as u8 & 1);
            data >>= 1;

            let carry = if x16 == 1 {
                crc ^= 0x4002;
                1
            } else {
                0
            };

            crc >>= 1;
            if carry != 0 {
                crc |= 0x8000;
            } else {
                crc &= 0x7FFF;
            }
        }
        crc
    }

    /// CRC update using a u16
    pub fn crcu16(newval: u16, crc: u16) -> u16 {
        let crc = crcu8((newval & 0x00FF) as u8, crc);
        crcu8((newval >> 8) as u8, crc)
    }

    /// CRC update using a u32 (by converting to two i16 segments)
    pub fn crcu32(newval: u32, crc: u16) -> u16 {
        let lower = (newval & 0xFFFF) as i16;
        let upper = ((newval >> 16) & 0xFFFF) as i16;
        let crc = crc16(lower, crc);
        crc16(upper, crc)
    }

    /// CRC update using a signed 16-bit integer
    pub fn crc16(newval: i16, crc: u16) -> u16 {
        crcu16(newval as u16, crc)
    }

    #[entry]
    pub fn test_crcu16() {
        println("TEST: CRC");
        // Example known input and expected output pairs
        let crc_initial = 0x0000;
        let input = 0x1234;
        let result = crcu16(input, crc_initial);

        assert_eq!(result, 0xCD96, "CRC did not match expected value");

        println("TEST: CRC - PASSED");
    }
}

#![no_std]

// Global generator for pseudo-random numbers
static mut GLOBAL_RANDOM: SimpleRNG = SimpleRNG { state: 0 };
static mut COUNT: u32 = 0;

// This is only safe on single threaded systems
#[allow(static_mut_refs)]
pub fn random() -> u32 {
    unsafe { GLOBAL_RANDOM.next() }
}

pub fn increment() -> u32 {
    unsafe {
        COUNT += 1;
        COUNT
    }
}

pub struct SimpleRNG {
    pub(crate) state: u32,
}

impl SimpleRNG {
    pub fn new(seed: u32) -> Self {
        Self { state: seed }
    }

    #[allow(clippy::should_implement_trait)]
    pub fn next(&mut self) -> u32 {
        self.state = self.state.wrapping_mul(1664525).wrapping_add(1013904223);
        self.state
    }
}

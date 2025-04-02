use std::env;
use std::fs;
use std::fs::copy;
use std::path::PathBuf;

fn main() {
    println!("OUT_DIR: {}", env::var("OUT_DIR").unwrap());

    let mut b = freertos_cargo_build::Builder::new();

    // Path to FreeRTOS kernel or set ENV "FREERTOS_SRC" instead
    b.freertos("../FreeRTOS-Kernel");

    b.freertos_config("."); // Location of `FreeRTOSConfig.h`

    b.freertos_port("GCC/RISC-V".to_string()); // Port dir relativ to 'FreeRTOS-Kernel/portable' 
    // b.heap("heap_4.c".into()); // Set the heap_?.c allocator to use from
    // 'FreeRTOS-Kernel/portable/MemMang' (Default: heap_4.c)
    b.heap::<String>("heap_4.c".to_string());

    b.get_cc()
        .file("../FreeRTOS-Kernel/portable/GCC/RISC-V/portASM.S")
        // .file("./link_files/crt0.S")
        .file("./link_files/vectors.S")
        .file("./src/write.c");
    // .file("hooks.c");

    b.get_cc().
        include("../FreeRTOS-Kernel/include")
        .include(
        "../FreeRTOS-Kernel/portable/GCC/RISC-V/chip_specific_extensions/RV32I_CLINT_no_extensions",
        )
        .include("../FreeRTOS-Kernel/portable/GCC/RISC-V");

    b.get_cc().flag("-march=rv32imac_zicsr");
    b.get_cc().flag("-mabi=ilp32");
    b.get_cc().flag("-w");
    // b.get_cc().pic(false);
    // b.get_cc().flag("--verbose");

    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());

    copy(
        "./link_files/memory.x",
        PathBuf::from(&out_dir).join("memory.x"),
    )
    .unwrap();

    // // Put the linker script somewhere the linker can find it.
    fs::write(
        out_dir.join("memory.x"),
        include_bytes!("./link_files/memory.x"),
    )
    .unwrap();

    // println!("cargo:rustc-link-search=native=lib");
    println!("cargo:rustc-link-search={}", out_dir.display());
    println!("cargo:rerun-if-changed=memory.x");

    println!("cargo:rustc--emit=llvm-ir");

    b.compile().unwrap_or_else(|e| panic!("{}", e.to_string()));
}

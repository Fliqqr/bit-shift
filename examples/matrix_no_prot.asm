
./target/riscv32imac-unknown-none-elf/debug/shift-test:     file format elf32-littleriscv


Disassembly of section .text:

10000000 <__stext>:
10000000:	100000b7          	lui	ra,0x10000
10000004:	00808067          	jr	8(ra) # 10000008 <_abs_start>

10000008 <_abs_start>:
10000008:	00000293          	li	t0,0
1000000c:	30429073          	csrw	mie,t0
10000010:	34429073          	csrw	mip,t0

10000014 <.Lpcrel_hi0>:
10000014:	00001297          	auipc	t0,0x1
10000018:	95428293          	addi	t0,t0,-1708 # 10000968 <_pre_init_trap>
1000001c:	30529073          	csrw	mtvec,t0
10000020:	00000093          	li	ra,0
10000024:	00000113          	li	sp,0
10000028:	00000193          	li	gp,0
1000002c:	00000213          	li	tp,0
10000030:	00000293          	li	t0,0
10000034:	00000313          	li	t1,0
10000038:	00000393          	li	t2,0
1000003c:	00000413          	li	s0,0
10000040:	00000493          	li	s1,0
10000044:	00000693          	li	a3,0
10000048:	00000713          	li	a4,0
1000004c:	00000793          	li	a5,0
10000050:	00000813          	li	a6,0
10000054:	00000893          	li	a7,0
10000058:	00000913          	li	s2,0
1000005c:	00000993          	li	s3,0
10000060:	00000a13          	li	s4,0
10000064:	00000a93          	li	s5,0
10000068:	00000b13          	li	s6,0
1000006c:	00000b93          	li	s7,0
10000070:	00000c13          	li	s8,0
10000074:	00000c93          	li	s9,0
10000078:	00000d13          	li	s10,0
1000007c:	00000d93          	li	s11,0
10000080:	00000e13          	li	t3,0
10000084:	00000e93          	li	t4,0
10000088:	00000f13          	li	t5,0
1000008c:	00000f93          	li	t6,0

10000090 <.Lpcrel_hi1>:
10000090:	0000d197          	auipc	gp,0xd
10000094:	b5018193          	addi	gp,gp,-1200 # 1000cbe0 <__global_pointer$>
10000098:	f14023f3          	csrr	t2,mhartid
1000009c:	000002b7          	lui	t0,0x0
100000a0:	00128293          	addi	t0,t0,1 # 1 <_max_hart_id>
100000a4:	0072f463          	bgeu	t0,t2,100000ac <.Lpcrel_hi1+0x1c>
100000a8:	1ba0006f          	j	10000262 <abort>
100000ac:	000022b7          	lui	t0,0x2
100000b0:	00028293          	mv	t0,t0
100000b4:	025382b3          	mul	t0,t2,t0

100000b8 <.Lpcrel_hi2>:
100000b8:	00100317          	auipc	t1,0x100
100000bc:	f4830313          	addi	t1,t1,-184 # 10100000 <__sstack>
100000c0:	40530333          	sub	t1,t1,t0
100000c4:	ff037113          	andi	sp,t1,-16
100000c8:	00010433          	add	s0,sp,zero
100000cc:	ff010113          	addi	sp,sp,-16
100000d0:	00a12023          	sw	a0,0(sp)
100000d4:	00b12223          	sw	a1,4(sp)
100000d8:	00c12423          	sw	a2,8(sp)
100000dc:	f1402573          	csrr	a0,mhartid
100000e0:	00000097          	auipc	ra,0x0
100000e4:	068080e7          	jalr	104(ra) # 10000148 <_mp_hook>
100000e8:	00050293          	mv	t0,a0
100000ec:	02050e63          	beqz	a0,10000128 <.Lpcrel_hi5+0x20>
100000f0:	00000097          	auipc	ra,0x0
100000f4:	054080e7          	jalr	84(ra) # 10000144 <__pre_init>

100000f8 <.Lpcrel_hi3>:
100000f8:	0000c297          	auipc	t0,0xc
100000fc:	2e828293          	addi	t0,t0,744 # 1000c3e0 <pullNextTime>

10000100 <.Lpcrel_hi4>:
10000100:	0000c517          	auipc	a0,0xc
10000104:	38050513          	addi	a0,a0,896 # 1000c480 <shift_test::checkpoint::ERROR>

10000108 <.Lpcrel_hi5>:
10000108:	0000c317          	auipc	t1,0xc
1000010c:	2d830313          	addi	t1,t1,728 # 1000c3e0 <pullNextTime>
10000110:	04a2f263          	bgeu	t0,a0,10000154 <_mp_hook+0xc>
10000114:	00032383          	lw	t2,0(t1)
10000118:	00430313          	addi	t1,t1,4
1000011c:	0072a023          	sw	t2,0(t0)
10000120:	00428293          	addi	t0,t0,4
10000124:	fea2e8e3          	bltu	t0,a0,10000114 <.Lpcrel_hi5+0xc>
10000128:	00001097          	auipc	ra,0x1
1000012c:	828080e7          	jalr	-2008(ra) # 10000950 <_setup_interrupts>
10000130:	00012503          	lw	a0,0(sp)
10000134:	00412583          	lw	a1,4(sp)
10000138:	00812603          	lw	a2,8(sp)
1000013c:	01010113          	addi	sp,sp,16
10000140:	2120006f          	j	10000352 <main>

10000144 <__pre_init>:
10000144:	00008067          	ret

10000148 <_mp_hook>:
10000148:	00050663          	beqz	a0,10000154 <_mp_hook+0xc>
1000014c:	10500073          	wfi
10000150:	ffdff06f          	j	1000014c <_mp_hook+0x4>
10000154:	00100513          	li	a0,1
10000158:	00008067          	ret

1000015c <.Lpcrel_hi6>:
1000015c:	00000297          	auipc	t0,0x0
10000160:	02428293          	addi	t0,t0,36 # 10000180 <_start_trap>
10000164:	30529073          	csrw	mtvec,t0
10000168:	00008067          	ret

1000016c <Breakpoint>:
1000016c:	0000006f          	j	1000016c <Breakpoint>

10000170 <MachineExternal>:
10000170:	0000006f          	j	10000170 <MachineExternal>
10000174:	7f40006f          	j	10000968 <_pre_init_trap>
	...

10000180 <_start_trap>:
10000180:	fc010113          	addi	sp,sp,-64
10000184:	00112023          	sw	ra,0(sp)
10000188:	00512223          	sw	t0,4(sp)
1000018c:	00612423          	sw	t1,8(sp)
10000190:	00712623          	sw	t2,12(sp)
10000194:	01c12823          	sw	t3,16(sp)
10000198:	01d12a23          	sw	t4,20(sp)
1000019c:	01e12c23          	sw	t5,24(sp)
100001a0:	01f12e23          	sw	t6,28(sp)
100001a4:	02a12023          	sw	a0,32(sp)
100001a8:	02b12223          	sw	a1,36(sp)
100001ac:	02c12423          	sw	a2,40(sp)
100001b0:	02d12623          	sw	a3,44(sp)
100001b4:	02e12823          	sw	a4,48(sp)
100001b8:	02f12a23          	sw	a5,52(sp)
100001bc:	03012c23          	sw	a6,56(sp)
100001c0:	03112e23          	sw	a7,60(sp)
100001c4:	00010533          	add	a0,sp,zero
100001c8:	04c000ef          	jal	10000214 <_start_trap_rust>
100001cc:	00012083          	lw	ra,0(sp)
100001d0:	00412283          	lw	t0,4(sp)
100001d4:	00812303          	lw	t1,8(sp)
100001d8:	00c12383          	lw	t2,12(sp)
100001dc:	01012e03          	lw	t3,16(sp)
100001e0:	01412e83          	lw	t4,20(sp)
100001e4:	01812f03          	lw	t5,24(sp)
100001e8:	01c12f83          	lw	t6,28(sp)
100001ec:	02012503          	lw	a0,32(sp)
100001f0:	02412583          	lw	a1,36(sp)
100001f4:	02812603          	lw	a2,40(sp)
100001f8:	02c12683          	lw	a3,44(sp)
100001fc:	03012703          	lw	a4,48(sp)
10000200:	03412783          	lw	a5,52(sp)
10000204:	03812803          	lw	a6,56(sp)
10000208:	03c12883          	lw	a7,60(sp)
1000020c:	04010113          	addi	sp,sp,64
10000210:	30200073          	mret

10000214 <_start_trap_rust>:
#[cfg_attr(
    any(target_arch = "riscv32", target_arch = "riscv64"),
    link_section = ".trap.rust"
)]
#[export_name = "_start_trap_rust"]
pub unsafe extern "C" fn start_trap_rust(trap_frame: *const TrapFrame) {
10000214:	7179                	addi	sp,sp,-48
10000216:	d606                	sw	ra,44(sp)
10000218:	c62a                	sw	a0,12(sp)
1000021a:	ce2a                	sw	a0,28(sp)
        #[cfg(feature = "v-trap")]
        fn DefaultHandler();
        fn _dispatch_exception(trap_frame: &TrapFrame, code: usize);
    }

    match xcause::read().cause() {
1000021c:	00005097          	auipc	ra,0x5
10000220:	bde080e7          	jalr	-1058(ra) # 10004dfa <riscv::register::mcause::read>
10000224:	d02a                	sw	a0,32(sp)
10000226:	5502                	lw	a0,32(sp)
10000228:	cc2a                	sw	a0,24(sp)
1000022a:	0828                	addi	a0,sp,24
1000022c:	00005097          	auipc	ra,0x5
10000230:	c64080e7          	jalr	-924(ra) # 10004e90 <riscv::register::mcause::Mcause::cause>
10000234:	c82a                	sw	a0,16(sp)
10000236:	ca2e                	sw	a1,20(sp)
10000238:	4542                	lw	a0,16(sp)
1000023a:	e909                	bnez	a0,1000024c <_start_trap_rust+0x38>
1000023c:	a009                	j	1000023e <_start_trap_rust+0x2a>
        #[cfg(not(feature = "v-trap"))]
        xcause::Trap::Interrupt(code) => _dispatch_core_interrupt(code),
1000023e:	4552                	lw	a0,20(sp)
10000240:	d22a                	sw	a0,36(sp)
10000242:	00005097          	auipc	ra,0x5
10000246:	a94080e7          	jalr	-1388(ra) # 10004cd6 <_dispatch_core_interrupt>
1000024a:	a809                	j	1000025c <_start_trap_rust+0x48>
1000024c:	4532                	lw	a0,12(sp)
        #[cfg(feature = "v-trap")]
        xcause::Trap::Interrupt(_) => DefaultHandler(),
        xcause::Trap::Exception(code) => _dispatch_exception(&*trap_frame, code),
1000024e:	45d2                	lw	a1,20(sp)
10000250:	d42e                	sw	a1,40(sp)
10000252:	00005097          	auipc	ra,0x5
10000256:	b5c080e7          	jalr	-1188(ra) # 10004dae <_dispatch_exception>
1000025a:	a009                	j	1000025c <_start_trap_rust+0x48>
    }
}
1000025c:	50b2                	lw	ra,44(sp)
1000025e:	6145                	addi	sp,sp,48
10000260:	8082                	ret

10000262 <abort>:
10000262:	0000006f          	j	10000262 <abort>

10000266 <rust_begin_unwind>:
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
10000266:	1141                	addi	sp,sp,-16
10000268:	c62a                	sw	a0,12(sp)
    unsafe { return_to_checkpoint("panic") }
1000026a:	10009537          	lui	a0,0x10009
1000026e:	25150513          	addi	a0,a0,593 # 10009251 <.Lanon.316445ad640185183fda10fe3239fa4d.1>
10000272:	4595                	li	a1,5
10000274:	00001097          	auipc	ra,0x1
10000278:	53c080e7          	jalr	1340(ra) # 100017b0 <shift_test::checkpoint::return_to_checkpoint>

1000027c <__rust_alloc>:
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
1000027c:	1141                	addi	sp,sp,-16
1000027e:	c606                	sw	ra,12(sp)
10000280:	c22a                	sw	a0,4(sp)
10000282:	c42e                	sw	a1,8(sp)
10000284:	00001097          	auipc	ra,0x1
10000288:	774080e7          	jalr	1908(ra) # 100019f8 <core::alloc::layout::Layout::from_size_align_unchecked>
1000028c:	c02a                	sw	a0,0(sp)
1000028e:	862e                	mv	a2,a1
10000290:	4582                	lw	a1,0(sp)
10000292:	10009537          	lui	a0,0x10009
10000296:	25650513          	addi	a0,a0,598 # 10009256 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
1000029a:	00006097          	auipc	ra,0x6
1000029e:	e10080e7          	jalr	-496(ra) # 100060aa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100002a2:	40b2                	lw	ra,12(sp)
100002a4:	0141                	addi	sp,sp,16
100002a6:	8082                	ret

100002a8 <__rust_dealloc>:
100002a8:	1101                	addi	sp,sp,-32
100002aa:	ce06                	sw	ra,28(sp)
100002ac:	c232                	sw	a2,4(sp)
100002ae:	862e                	mv	a2,a1
100002b0:	4592                	lw	a1,4(sp)
100002b2:	c432                	sw	a2,8(sp)
100002b4:	862a                	mv	a2,a0
100002b6:	4522                	lw	a0,8(sp)
100002b8:	c632                	sw	a2,12(sp)
100002ba:	c832                	sw	a2,16(sp)
100002bc:	ca2a                	sw	a0,20(sp)
100002be:	cc2e                	sw	a1,24(sp)
100002c0:	00001097          	auipc	ra,0x1
100002c4:	738080e7          	jalr	1848(ra) # 100019f8 <core::alloc::layout::Layout::from_size_align_unchecked>
100002c8:	862a                	mv	a2,a0
100002ca:	86ae                	mv	a3,a1
100002cc:	45b2                	lw	a1,12(sp)
100002ce:	10009537          	lui	a0,0x10009
100002d2:	25650513          	addi	a0,a0,598 # 10009256 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
100002d6:	00006097          	auipc	ra,0x6
100002da:	df8080e7          	jalr	-520(ra) # 100060ce <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
100002de:	40f2                	lw	ra,28(sp)
100002e0:	6105                	addi	sp,sp,32
100002e2:	8082                	ret

100002e4 <__rust_realloc>:
100002e4:	7179                	addi	sp,sp,-48
100002e6:	d606                	sw	ra,44(sp)
100002e8:	ca36                	sw	a3,20(sp)
100002ea:	c632                	sw	a2,12(sp)
100002ec:	862e                	mv	a2,a1
100002ee:	45b2                	lw	a1,12(sp)
100002f0:	c832                	sw	a2,16(sp)
100002f2:	862a                	mv	a2,a0
100002f4:	4542                	lw	a0,16(sp)
100002f6:	cc32                	sw	a2,24(sp)
100002f8:	ce32                	sw	a2,28(sp)
100002fa:	d02a                	sw	a0,32(sp)
100002fc:	d22e                	sw	a1,36(sp)
100002fe:	d436                	sw	a3,40(sp)
10000300:	00001097          	auipc	ra,0x1
10000304:	6f8080e7          	jalr	1784(ra) # 100019f8 <core::alloc::layout::Layout::from_size_align_unchecked>
10000308:	4752                	lw	a4,20(sp)
1000030a:	862a                	mv	a2,a0
1000030c:	86ae                	mv	a3,a1
1000030e:	45e2                	lw	a1,24(sp)
10000310:	10009537          	lui	a0,0x10009
10000314:	25650513          	addi	a0,a0,598 # 10009256 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000318:	00000097          	auipc	ra,0x0
1000031c:	6dc080e7          	jalr	1756(ra) # 100009f4 <core::alloc::global::GlobalAlloc::realloc>
10000320:	50b2                	lw	ra,44(sp)
10000322:	6145                	addi	sp,sp,48
10000324:	8082                	ret

10000326 <__rust_alloc_zeroed>:
10000326:	1141                	addi	sp,sp,-16
10000328:	c606                	sw	ra,12(sp)
1000032a:	c22a                	sw	a0,4(sp)
1000032c:	c42e                	sw	a1,8(sp)
1000032e:	00001097          	auipc	ra,0x1
10000332:	6ca080e7          	jalr	1738(ra) # 100019f8 <core::alloc::layout::Layout::from_size_align_unchecked>
10000336:	c02a                	sw	a0,0(sp)
10000338:	862e                	mv	a2,a1
1000033a:	4582                	lw	a1,0(sp)
1000033c:	10009537          	lui	a0,0x10009
10000340:	25650513          	addi	a0,a0,598 # 10009256 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000344:	00000097          	auipc	ra,0x0
10000348:	650080e7          	jalr	1616(ra) # 10000994 <core::alloc::global::GlobalAlloc::alloc_zeroed>
1000034c:	40b2                	lw	ra,12(sp)
1000034e:	0141                	addi	sp,sp,16
10000350:	8082                	ret

10000352 <main>:

#[entry]
10000352:	1101                	addi	sp,sp,-32
10000354:	ce06                	sw	ra,28(sp)
fn main() -> ! {
    // We do not need to protect this section
    // as the startup is exempt form fault-insertion
    freertos::benchmarks();
10000356:	00001097          	auipc	ra,0x1
1000035a:	0bc080e7          	jalr	188(ra) # 10001412 <shift_test::benchmarks::freertos::benchmarks>
1000035e:	10009537          	lui	a0,0x10009
10000362:	25650513          	addi	a0,a0,598 # 10009256 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000366:	c02a                	sw	a0,0(sp)
10000368:	c22a                	sw	a0,4(sp)
1000036a:	45d5                	li	a1,21
1000036c:	c42e                	sw	a1,8(sp)
1000036e:	ca2a                	sw	a0,20(sp)
10000370:	cc2e                	sw	a1,24(sp)
}

#[inline(always)]
pub fn _println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
10000372:	00000097          	auipc	ra,0x0
10000376:	4a6080e7          	jalr	1190(ra) # 10000818 <core::str::<impl str>::len>
1000037a:	85aa                	mv	a1,a0
1000037c:	4502                	lw	a0,0(sp)
1000037e:	00002097          	auipc	ra,0x2
10000382:	b92080e7          	jalr	-1134(ra) # 10001f10 <puts>
10000386:	10009537          	lui	a0,0x10009
1000038a:	25050513          	addi	a0,a0,592 # 10009250 <.Lanon.316445ad640185183fda10fe3239fa4d.0>
1000038e:	c62a                	sw	a0,12(sp)
10000390:	4585                	li	a1,1
10000392:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10000394:	00002097          	auipc	ra,0x2
10000398:	b7c080e7          	jalr	-1156(ra) # 10001f10 <puts>

    println!("Starting scheduler...");

    // Fault-insertion starts after the scheduler begins
    // execution of the first task
    FreeRtosUtils::start_scheduler();
1000039c:	00005097          	auipc	ra,0x5
100003a0:	798080e7          	jalr	1944(ra) # 10005b34 <freertos_rust::task::FreeRtosUtils::start_scheduler>

100003a4 <core::fmt::rt::Argument::new_display>:
            },
        }
    }

    #[inline]
    pub fn new_display<T: Display>(x: &T) -> Argument<'_> {
100003a4:	1141                	addi	sp,sp,-16
100003a6:	c02e                	sw	a1,0(sp)
100003a8:	85aa                	mv	a1,a0
100003aa:	4502                	lw	a0,0(sp)
100003ac:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
100003ae:	c22a                	sw	a0,4(sp)
100003b0:	10009537          	lui	a0,0x10009
100003b4:	88c50513          	addi	a0,a0,-1908 # 1000888c <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>
100003b8:	c42a                	sw	a0,8(sp)
        Argument {
100003ba:	4522                	lw	a0,8(sp)
100003bc:	c1c8                	sw	a0,4(a1)
100003be:	4512                	lw	a0,4(sp)
100003c0:	c188                	sw	a0,0(a1)
        Self::new(x, Display::fmt)
    }
100003c2:	0141                	addi	sp,sp,16
100003c4:	8082                	ret

100003c6 <alloc::alloc::alloc_zeroed>:
/// ```
#[stable(feature = "global_alloc", since = "1.28.0")]
#[must_use = "losing the pointer will leak memory"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
100003c6:	1101                	addi	sp,sp,-32
100003c8:	ce06                	sw	ra,28(sp)
100003ca:	c02a                	sw	a0,0(sp)
100003cc:	c22e                	sw	a1,4(sp)
/// ```
#[inline]
#[stable(feature = "volatile", since = "1.9.0")]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
#[rustc_diagnostic_item = "ptr_read_volatile"]
pub unsafe fn read_volatile<T>(src: *const T) -> T {
100003ce:	1000c537          	lui	a0,0x1000c
100003d2:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
100003d6:	c62a                	sw	a0,12(sp)
                        "\n\nThis indicates a bug in the program. \
                        This Undefined Behavior check is optional, and cannot be relied on for safety."));
                }
            }

            if ::core::ub_checks::$kind() {
100003d8:	a009                	j	100003da <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
100003da:	1000c537          	lui	a0,0x1000c
100003de:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
100003e2:	4585                	li	a1,1
100003e4:	4601                	li	a2,0
100003e6:	00001097          	auipc	ra,0x1
100003ea:	666080e7          	jalr	1638(ra) # 10001a4c <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
100003ee:	a009                	j	100003f0 <alloc::alloc::alloc_zeroed+0x2a>
                addr: *const () = src as *const (),
                align: usize = align_of::<T>(),
                is_zst: bool = T::IS_ZST,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
        );
        intrinsics::volatile_load(src)
100003f0:	1000c537          	lui	a0,0x1000c
100003f4:	48954503          	lbu	a0,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
100003f8:	00a109a3          	sb	a0,19(sp)
100003fc:	858a                	mv	a1,sp
    unsafe {
        // Make sure we don't accidentally allow omitting the allocator shim in
        // stable code until it is actually stabilized.
        core::ptr::read_volatile(&__rust_no_alloc_shim_is_unstable);

        __rust_alloc_zeroed(layout.size(), layout.align())
100003fe:	ca2e                	sw	a1,20(sp)
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use]
    #[inline]
    pub const fn size(&self) -> usize {
        self.size
10000400:	4512                	lw	a0,4(sp)
10000402:	cc2e                	sw	a1,24(sp)
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use = "this returns the minimum alignment, \
                  without modifying the layout"]
    #[inline]
    pub const fn align(&self) -> usize {
        self.align.as_usize()
10000404:	4582                	lw	a1,0(sp)

    /// Returns the alignment as a [`usize`].
    #[unstable(feature = "ptr_alignment_type", issue = "102070")]
    #[inline]
    pub const fn as_usize(self) -> usize {
        self.0 as usize
10000406:	c42e                	sw	a1,8(sp)
10000408:	45a2                	lw	a1,8(sp)
1000040a:	00000097          	auipc	ra,0x0
1000040e:	f1c080e7          	jalr	-228(ra) # 10000326 <__rust_alloc_zeroed>
    }
}
10000412:	40f2                	lw	ra,28(sp)
10000414:	6105                	addi	sp,sp,32
10000416:	8082                	ret

10000418 <alloc::alloc::exchange_malloc>:
/// The allocator for `Box`.
#[cfg(all(not(no_global_oom_handling), not(test)))]
#[lang = "exchange_malloc"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10000418:	7179                	addi	sp,sp,-48
1000041a:	d606                	sw	ra,44(sp)
1000041c:	c02e                	sw	a1,0(sp)
1000041e:	c22a                	sw	a0,4(sp)
10000420:	c82a                	sw	a0,16(sp)
10000422:	ca2e                	sw	a1,20(sp)
10000424:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10000426:	cc2a                	sw	a0,24(sp)
10000428:	a009                	j	1000042a <alloc::alloc::exchange_malloc+0x12>
1000042a:	4582                	lw	a1,0(sp)
1000042c:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
1000042e:	00001097          	auipc	ra,0x1
10000432:	5f0080e7          	jalr	1520(ra) # 10001a1e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000436:	a009                	j	10000438 <alloc::alloc::exchange_malloc+0x20>
10000438:	4612                	lw	a2,4(sp)
1000043a:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
1000043c:	ce2e                	sw	a1,28(sp)
1000043e:	d032                	sw	a2,32(sp)
10000440:	4505                	li	a0,1
10000442:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10000444:	00000097          	auipc	ra,0x0
10000448:	07e080e7          	jalr	126(ra) # 100004c2 <alloc::alloc::Global::alloc_impl>
1000044c:	c42a                	sw	a0,8(sp)
1000044e:	c62e                	sw	a1,12(sp)
    let layout = unsafe { Layout::from_size_align_unchecked(size, align) };
    match Global.allocate(layout) {
10000450:	4522                	lw	a0,8(sp)
10000452:	c909                	beqz	a0,10000464 <alloc::alloc::exchange_malloc+0x4c>
10000454:	a009                	j	10000456 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10000456:	4522                	lw	a0,8(sp)
10000458:	45b2                	lw	a1,12(sp)
1000045a:	d22a                	sw	a0,36(sp)
1000045c:	d42e                	sw	a1,40(sp)
        Err(_) => handle_alloc_error(layout),
    }
}
1000045e:	50b2                	lw	ra,44(sp)
10000460:	6145                	addi	sp,sp,48
10000462:	8082                	ret
10000464:	4592                	lw	a1,4(sp)
10000466:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10000468:	00006097          	auipc	ra,0x6
1000046c:	f8e080e7          	jalr	-114(ra) # 100063f6 <alloc::alloc::handle_alloc_error>

10000470 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10000470:	1101                	addi	sp,sp,-32
10000472:	ce06                	sw	ra,28(sp)
10000474:	c02a                	sw	a0,0(sp)
10000476:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000478:	1000c537          	lui	a0,0x1000c
1000047c:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
10000480:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000482:	a009                	j	10000484 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10000484:	1000c537          	lui	a0,0x1000c
10000488:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
1000048c:	4585                	li	a1,1
1000048e:	4601                	li	a2,0
10000490:	00001097          	auipc	ra,0x1
10000494:	5bc080e7          	jalr	1468(ra) # 10001a4c <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000498:	a009                	j	1000049a <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
1000049a:	1000c537          	lui	a0,0x1000c
1000049e:	48954503          	lbu	a0,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
100004a2:	00a109a3          	sb	a0,19(sp)
100004a6:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
100004a8:	ca2e                	sw	a1,20(sp)
        self.size
100004aa:	4512                	lw	a0,4(sp)
100004ac:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
100004ae:	4582                	lw	a1,0(sp)
100004b0:	c42e                	sw	a1,8(sp)
100004b2:	45a2                	lw	a1,8(sp)
100004b4:	00000097          	auipc	ra,0x0
100004b8:	dc8080e7          	jalr	-568(ra) # 1000027c <__rust_alloc>
}
100004bc:	40f2                	lw	ra,28(sp)
100004be:	6105                	addi	sp,sp,32
100004c0:	8082                	ret

100004c2 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
100004c2:	7175                	addi	sp,sp,-144
100004c4:	c706                	sw	ra,140(sp)
100004c6:	8736                	mv	a4,a3
100004c8:	ca3a                	sw	a4,20(sp)
100004ca:	ce2e                	sw	a1,28(sp)
100004cc:	d032                	sw	a2,32(sp)
100004ce:	de2a                	sw	a0,60(sp)
100004d0:	04d10123          	sb	a3,66(sp)
100004d4:	4501                	li	a0,0
    /// but `let slice = NonNull::from(&x[..]);` would be a better way to write code like this.)
    #[stable(feature = "nonnull_slice_from_raw_parts", since = "1.70.0")]
    #[rustc_const_stable(feature = "const_slice_from_raw_parts_mut", since = "1.83.0")]
    #[must_use]
    #[inline]
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
100004d6:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
100004d8:	c4aa                	sw	a0,72(sp)
100004da:	0868                	addi	a0,sp,28
        match layout.size() {
100004dc:	caaa                	sw	a0,84(sp)
        self.size
100004de:	5502                	lw	a0,32(sp)
100004e0:	cc2a                	sw	a0,24(sp)
100004e2:	ccaa                	sw	a0,88(sp)
100004e4:	ed11                	bnez	a0,10000500 <alloc::alloc::Global::alloc_impl+0x3e>
100004e6:	a009                	j	100004e8 <alloc::alloc::Global::alloc_impl+0x26>
100004e8:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
100004ea:	ceaa                	sw	a0,92(sp)
    /// some other means.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[must_use]
    #[inline]
    pub const fn dangling(&self) -> NonNull<u8> {
        NonNull::without_provenance(self.align.as_nonzero())
100004ec:	4572                	lw	a0,28(sp)
100004ee:	c62a                	sw	a0,12(sp)
100004f0:	85aa                	mv	a1,a0
100004f2:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
100004f4:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100004f6:	d2aa                	sw	a0,100(sp)
#[inline]
pub const fn from_raw_parts_mut<T: ?Sized>(
    data_pointer: *mut impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *mut T {
    aggregate_raw_ptr(data_pointer, metadata)
100004f8:	d4aa                	sw	a0,104(sp)
100004fa:	4501                	li	a0,0
100004fc:	d6aa                	sw	a0,108(sp)
100004fe:	a029                	j	10000508 <alloc::alloc::Global::alloc_impl+0x46>
10000500:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000502:	8905                	andi	a0,a0,1
10000504:	e915                	bnez	a0,10000538 <alloc::alloc::Global::alloc_impl+0x76>
10000506:	a00d                	j	10000528 <alloc::alloc::Global::alloc_impl+0x66>
10000508:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
1000050a:	00001097          	auipc	ra,0x1
1000050e:	ba6080e7          	jalr	-1114(ra) # 100010b0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000512:	a009                	j	10000514 <alloc::alloc::Global::alloc_impl+0x52>
10000514:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000516:	d22a                	sw	a0,36(sp)
10000518:	4501                	li	a0,0
1000051a:	d42a                	sw	a0,40(sp)
1000051c:	a009                	j	1000051e <alloc::alloc::Global::alloc_impl+0x5c>
    }
1000051e:	5512                	lw	a0,36(sp)
10000520:	55a2                	lw	a1,40(sp)
10000522:	40ba                	lw	ra,140(sp)
10000524:	6149                	addi	sp,sp,144
10000526:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000528:	4572                	lw	a0,28(sp)
1000052a:	5582                	lw	a1,32(sp)
1000052c:	00000097          	auipc	ra,0x0
10000530:	f44080e7          	jalr	-188(ra) # 10000470 <alloc::alloc::alloc>
10000534:	d62a                	sw	a0,44(sp)
10000536:	a809                	j	10000548 <alloc::alloc::Global::alloc_impl+0x86>
10000538:	4572                	lw	a0,28(sp)
1000053a:	5582                	lw	a1,32(sp)
1000053c:	00000097          	auipc	ra,0x0
10000540:	e8a080e7          	jalr	-374(ra) # 100003c6 <alloc::alloc::alloc_zeroed>
10000544:	d62a                	sw	a0,44(sp)
10000546:	a009                	j	10000548 <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000548:	5532                	lw	a0,44(sp)
1000054a:	c42a                	sw	a0,8(sp)
1000054c:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
1000054e:	ed19                	bnez	a0,1000056c <alloc::alloc::Global::alloc_impl+0xaa>
10000550:	a009                	j	10000552 <alloc::alloc::Global::alloc_impl+0x90>
10000552:	4501                	li	a0,0
            None
10000554:	dc2a                	sw	a0,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub fn ok_or<E>(self, err: E) -> Result<T, E> {
        match self {
            Some(v) => Ok(v),
            None => Err(err),
10000556:	da2a                	sw	a0,52(sp)
impl<T, E, F: From<E>> ops::FromResidual<Result<convert::Infallible, E>> for Result<T, F> {
    #[inline]
    #[track_caller]
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
        match residual {
            Err(e) => Err(From::from(e)),
10000558:	10009537          	lui	a0,0x10009
1000055c:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10000560:	26c50513          	addi	a0,a0,620
10000564:	4148                	lw	a0,4(a0)
10000566:	d22e                	sw	a1,36(sp)
10000568:	d42a                	sw	a0,40(sp)
    }
1000056a:	bf55                	j	1000051e <alloc::alloc::Global::alloc_impl+0x5c>
1000056c:	a009                	j	1000056e <alloc::alloc::Global::alloc_impl+0xac>
1000056e:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000570:	00001097          	auipc	ra,0x1
10000574:	b40080e7          	jalr	-1216(ra) # 100010b0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000578:	a009                	j	1000057a <alloc::alloc::Global::alloc_impl+0xb8>
1000057a:	4562                	lw	a0,24(sp)
1000057c:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
1000057e:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10000580:	55e2                	lw	a1,56(sp)
10000582:	daae                	sw	a1,116(sp)
10000584:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10000586:	55d2                	lw	a1,52(sp)
10000588:	dcae                	sw	a1,120(sp)
1000058a:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
1000058c:	55c2                	lw	a1,48(sp)
1000058e:	c22e                	sw	a1,4(sp)
10000590:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000592:	c12e                	sw	a1,128(sp)
10000594:	c32e                	sw	a1,132(sp)
10000596:	c52a                	sw	a0,136(sp)
10000598:	a009                	j	1000059a <alloc::alloc::Global::alloc_impl+0xd8>
1000059a:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
1000059c:	00001097          	auipc	ra,0x1
100005a0:	b14080e7          	jalr	-1260(ra) # 100010b0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100005a4:	a009                	j	100005a6 <alloc::alloc::Global::alloc_impl+0xe4>
100005a6:	4562                	lw	a0,24(sp)
100005a8:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
100005aa:	d22e                	sw	a1,36(sp)
100005ac:	d42a                	sw	a0,40(sp)
            },
100005ae:	bf85                	j	1000051e <alloc::alloc::Global::alloc_impl+0x5c>

100005b0 <alloc::string::String::as_str>:
    #[inline]
    #[must_use]
    #[stable(feature = "string_as_str", since = "1.7.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "string_as_str")]
    #[rustc_const_unstable(feature = "const_vec_string_slice", issue = "129041")]
    pub const fn as_str(&self) -> &str {
100005b0:	7179                	addi	sp,sp,-48
100005b2:	d606                	sw	ra,44(sp)
100005b4:	ca2a                	sw	a0,20(sp)
        // SAFETY: String contents are stipulated to be valid UTF-8, invalid contents are an error
        // at construction.
        unsafe { str::from_utf8_unchecked(self.vec.as_slice()) }
100005b6:	cc2a                	sw	a0,24(sp)
        self.non_null::<T>().as_ptr()
    }

    #[inline]
    const fn non_null<T>(&self) -> NonNull<T> {
        self.ptr.cast().as_non_null_ptr()
100005b8:	414c                	lw	a1,4(a0)
100005ba:	c62e                	sw	a1,12(sp)
    #[rustc_as_ptr]
    #[inline]
    pub const fn as_ptr(&self) -> *const T {
        // We shadow the slice method of the same name to avoid going through
        // `deref`, which creates an intermediate reference.
        self.buf.ptr()
100005bc:	ce2e                	sw	a1,28(sp)
        unsafe { slice::from_raw_parts(self.as_ptr(), self.len) }
100005be:	4508                	lw	a0,8(a0)
100005c0:	c82a                	sw	a0,16(sp)
100005c2:	d02a                	sw	a0,32(sp)
100005c4:	a009                	j	100005c6 <alloc::string::String::as_str+0x16>
100005c6:	46c2                	lw	a3,16(sp)
100005c8:	4532                	lw	a0,12(sp)
100005ca:	4605                	li	a2,1
                precondition_check($($arg,)*);
100005cc:	85b2                	mv	a1,a2
100005ce:	00000097          	auipc	ra,0x0
100005d2:	25a080e7          	jalr	602(ra) # 10000828 <core::slice::raw::from_raw_parts::precondition_check>
            if ::core::ub_checks::$kind() {
100005d6:	a009                	j	100005d8 <alloc::string::String::as_str+0x28>
100005d8:	45c2                	lw	a1,16(sp)
100005da:	4532                	lw	a0,12(sp)
    aggregate_raw_ptr(data_pointer, metadata)
100005dc:	d22a                	sw	a0,36(sp)
100005de:	d42e                	sw	a1,40(sp)
    }
100005e0:	50b2                	lw	ra,44(sp)
100005e2:	6145                	addi	sp,sp,48
100005e4:	8082                	ret

100005e6 <<alloc::string::String as core::ops::deref::Deref>::deref>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ops::Deref for String {
    type Target = str;

    #[inline]
    fn deref(&self) -> &str {
100005e6:	1141                	addi	sp,sp,-16
100005e8:	c606                	sw	ra,12(sp)
100005ea:	c42a                	sw	a0,8(sp)
        self.as_str()
100005ec:	00000097          	auipc	ra,0x0
100005f0:	fc4080e7          	jalr	-60(ra) # 100005b0 <alloc::string::String::as_str>
    }
100005f4:	40b2                	lw	ra,12(sp)
100005f6:	0141                	addi	sp,sp,16
100005f8:	8082                	ret

100005fa <alloc::fmt::format>:
/// [`format!`]: crate::format
#[cfg(not(no_global_oom_handling))]
#[must_use]
#[stable(feature = "rust1", since = "1.0.0")]
#[inline]
pub fn format(args: Arguments<'_>) -> string::String {
100005fa:	711d                	addi	sp,sp,-96
100005fc:	ce86                	sw	ra,92(sp)
100005fe:	c42e                	sw	a1,8(sp)
10000600:	c62a                	sw	a0,12(sp)
            .write_fmt(args)
            .expect("a formatting trait implementation returned an error when the underlying stream did not");
        output
    }

    args.as_str().map_or_else(|| format_inner(args), crate::borrow::ToOwned::to_owned)
10000602:	c4ae                	sw	a1,72(sp)
    #[stable(feature = "fmt_as_str", since = "1.52.0")]
    #[rustc_const_stable(feature = "const_arguments_as_str", since = "1.84.0")]
    #[must_use]
    #[inline]
    pub const fn as_str(&self) -> Option<&'static str> {
        match (self.pieces, self.args) {
10000604:	4188                	lw	a0,0(a1)
10000606:	c82a                	sw	a0,16(sp)
10000608:	41c8                	lw	a0,4(a1)
1000060a:	ca2a                	sw	a0,20(sp)
1000060c:	45cc                	lw	a1,12(a1)
1000060e:	cc2e                	sw	a1,24(sp)
            ([], []) => Some(""),
10000610:	e509                	bnez	a0,1000061a <alloc::fmt::format+0x20>
10000612:	a009                	j	10000614 <alloc::fmt::format+0x1a>
10000614:	4562                	lw	a0,24(sp)
10000616:	c519                	beqz	a0,10000624 <alloc::fmt::format+0x2a>
10000618:	a839                	j	10000636 <alloc::fmt::format+0x3c>
1000061a:	4552                	lw	a0,20(sp)
1000061c:	4585                	li	a1,1
            ([s], []) => Some(s),
1000061e:	06b50963          	beq	a0,a1,10000690 <alloc::fmt::format+0x96>
10000622:	a811                	j	10000636 <alloc::fmt::format+0x3c>
10000624:	4522                	lw	a0,8(sp)
10000626:	4585                	li	a1,1
            ([], []) => Some(""),
10000628:	ce2e                	sw	a1,28(sp)
1000062a:	4581                	li	a1,0
1000062c:	d02e                	sw	a1,32(sp)
1000062e:	d22a                	sw	a0,36(sp)
10000630:	5512                	lw	a0,36(sp)
10000632:	c0aa                	sw	a0,64(sp)
        match self {
10000634:	a0a1                	j	1000067c <alloc::fmt::format+0x82>
10000636:	4532                	lw	a0,12(sp)
10000638:	45a2                	lw	a1,8(sp)
            _ => None,
1000063a:	10009637          	lui	a2,0x10009
1000063e:	26c62683          	lw	a3,620(a2) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10000642:	26c60613          	addi	a2,a2,620
10000646:	4250                	lw	a2,4(a2)
10000648:	ce36                	sw	a3,28(sp)
1000064a:	d032                	sw	a2,32(sp)
1000064c:	d22e                	sw	a1,36(sp)
1000064e:	5592                	lw	a1,36(sp)
10000650:	c0ae                	sw	a1,64(sp)
            None => default(),
10000652:	5592                	lw	a1,36(sp)
10000654:	ccae                	sw	a1,88(sp)
10000656:	5592                	lw	a1,36(sp)
10000658:	49d0                	lw	a2,20(a1)
1000065a:	de32                	sw	a2,60(sp)
1000065c:	4990                	lw	a2,16(a1)
1000065e:	dc32                	sw	a2,56(sp)
10000660:	45d0                	lw	a2,12(a1)
10000662:	da32                	sw	a2,52(sp)
10000664:	4590                	lw	a2,8(a1)
10000666:	d832                	sw	a2,48(sp)
10000668:	41d0                	lw	a2,4(a1)
1000066a:	d632                	sw	a2,44(sp)
1000066c:	418c                	lw	a1,0(a1)
1000066e:	d42e                	sw	a1,40(sp)
10000670:	102c                	addi	a1,sp,40
10000672:	00006097          	auipc	ra,0x6
10000676:	e46080e7          	jalr	-442(ra) # 100064b8 <alloc::fmt::format::format_inner>
    }
1000067a:	a80d                	j	100006ac <alloc::fmt::format+0xb2>
1000067c:	4532                	lw	a0,12(sp)
            Some(t) => f(t),
1000067e:	45f2                	lw	a1,28(sp)
10000680:	5602                	lw	a2,32(sp)
10000682:	c8ae                	sw	a1,80(sp)
10000684:	cab2                	sw	a2,84(sp)
10000686:	00001097          	auipc	ra,0x1
1000068a:	a62080e7          	jalr	-1438(ra) # 100010e8 <core::ops::function::FnOnce::call_once>
    }
1000068e:	a839                	j	100006ac <alloc::fmt::format+0xb2>
10000690:	4562                	lw	a0,24(sp)
            ([s], []) => Some(s),
10000692:	f155                	bnez	a0,10000636 <alloc::fmt::format+0x3c>
10000694:	a009                	j	10000696 <alloc::fmt::format+0x9c>
10000696:	4522                	lw	a0,8(sp)
10000698:	45c2                	lw	a1,16(sp)
1000069a:	c6ae                	sw	a1,76(sp)
1000069c:	4190                	lw	a2,0(a1)
1000069e:	41cc                	lw	a1,4(a1)
100006a0:	ce32                	sw	a2,28(sp)
100006a2:	d02e                	sw	a1,32(sp)
100006a4:	d22a                	sw	a0,36(sp)
100006a6:	5512                	lw	a0,36(sp)
100006a8:	c0aa                	sw	a0,64(sp)
        match self {
100006aa:	bfc9                	j	1000067c <alloc::fmt::format+0x82>
}
100006ac:	40f6                	lw	ra,92(sp)
100006ae:	6125                	addi	sp,sp,96
100006b0:	8082                	ret

100006b2 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
            $(#[$compiletime_attr:meta])* $compiletime:block
        else
            $(#[$runtime_attr:meta])* $runtime:block
    ) => {{
        $(#[$runtime_attr])*
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
100006b2:	7139                	addi	sp,sp,-64
100006b4:	ce2a                	sw	a0,28(sp)
100006b6:	d02e                	sw	a1,32(sp)
100006b8:	d232                	sw	a2,36(sp)
100006ba:	d436                	sw	a3,40(sp)
        // A pointer-to-integer transmute currently has exactly the right semantics: it returns the
        // address without exposing the provenance. Note that this is *not* a stable guarantee about
        // transmute semantics, it relies on sysroot crates having special status.
        // SAFETY: Pointer-to-integer transmutes are valid (if you are okay with losing the
        // provenance).
        unsafe { mem::transmute(self.cast::<()>()) }
100006bc:	872a                	mv	a4,a0
100006be:	c23a                	sw	a4,4(sp)
100006c0:	d62a                	sw	a0,44(sp)
100006c2:	852e                	mv	a0,a1
100006c4:	c42a                	sw	a0,8(sp)
100006c6:	d82e                	sw	a1,48(sp)
        #[rustc_const_stable(feature = "const_wrapping_math", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                          without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_mul(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
100006c8:	02d605b3          	mul	a1,a2,a3
100006cc:	c62e                	sw	a1,12(sp)
100006ce:	02d63533          	mulhu	a0,a2,a3
100006d2:	00a03633          	snez	a2,a0
100006d6:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
100006da:	dc2e                	sw	a1,56(sp)
    if b {
100006dc:	ed11                	bnez	a0,100006f8 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100006de:	a009                	j	100006e0 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100006e0:	4512                	lw	a0,4(sp)
100006e2:	45a2                	lw	a1,8(sp)
100006e4:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
100006e6:	ca32                	sw	a2,20(sp)
100006e8:	4605                	li	a2,1
100006ea:	c832                	sw	a2,16(sp)
        if const {
            true
        } else {
            let src_usize = src.addr();
            let dst_usize = dst.addr();
            let Some(size) = size.checked_mul(count) else {
100006ec:	4652                	lw	a2,20(sp)
100006ee:	c032                	sw	a2,0(sp)
100006f0:	de32                	sw	a2,60(sp)
                if self < other {
100006f2:	02b56263          	bltu	a0,a1,10000716 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100006f6:	a819                	j	1000070c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
100006f8:	10009537          	lui	a0,0x10009
100006fc:	28450513          	addi	a0,a0,644 # 10009284 <.Lanon.b7e88c8d699590d1697281fa533741f7.0>
10000700:	03d00593          	li	a1,61
10000704:	00006097          	auipc	ra,0x6
10000708:	5e8080e7          	jalr	1512(ra) # 10006cec <core::panicking::panic_nounwind>
1000070c:	4512                	lw	a0,4(sp)
1000070e:	45a2                	lw	a1,8(sp)
                    self - other
10000710:	8d0d                	sub	a0,a0,a1
10000712:	cc2a                	sw	a0,24(sp)
                if self < other {
10000714:	a031                	j	10000720 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10000716:	4522                	lw	a0,8(sp)
10000718:	4592                	lw	a1,4(sp)
                    other - self
1000071a:	8d0d                	sub	a0,a0,a1
1000071c:	cc2a                	sw	a0,24(sp)
                if self < other {
1000071e:	a009                	j	10000720 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10000720:	4582                	lw	a1,0(sp)
                )
            };
            let diff = src_usize.abs_diff(dst_usize);
            // If the absolute distance between the ptrs is at least as big as the size of the buffer,
            // they do not overlap.
            diff >= size
10000722:	4562                	lw	a0,24(sp)
10000724:	00b53533          	sltu	a0,a0,a1
10000728:	00154513          	xori	a0,a0,1
            $runtime
        }
1000072c:	6121                	addi	sp,sp,64
1000072e:	8082                	ret

10000730 <<i32 as core::ops::arith::Mul>::mul>:
            type Output = $t;

            #[inline]
            #[track_caller]
            #[rustc_inherit_overflow_checks]
            fn mul(self, other: $t) -> $t { self * other }
10000730:	1141                	addi	sp,sp,-16
10000732:	c42a                	sw	a0,8(sp)
10000734:	c62e                	sw	a1,12(sp)
10000736:	02b50533          	mul	a0,a0,a1
1000073a:	0141                	addi	sp,sp,16
1000073c:	8082                	ret

1000073e <<i32 as core::ops::arith::AddAssign>::add_assign>:
        #[stable(feature = "op_assign_traits", since = "1.8.0")]
        impl AddAssign for $t {
            #[inline]
            #[track_caller]
            #[rustc_inherit_overflow_checks]
            fn add_assign(&mut self, other: $t) { *self += other }
1000073e:	1141                	addi	sp,sp,-16
10000740:	862e                	mv	a2,a1
10000742:	85aa                	mv	a1,a0
10000744:	c42e                	sw	a1,8(sp)
10000746:	c632                	sw	a2,12(sp)
10000748:	4188                	lw	a0,0(a1)
1000074a:	9532                	add	a0,a0,a2
1000074c:	c188                	sw	a0,0(a1)
1000074e:	0141                	addi	sp,sp,16
10000750:	8082                	ret

10000752 <shift_test::utils::time::cycles>:
unsafe extern "C" {
    fn get_cycles() -> u64;
}

pub fn cycles() -> u64 {
10000752:	1141                	addi	sp,sp,-16
10000754:	c606                	sw	ra,12(sp)
    unsafe { get_cycles() }
10000756:	00002097          	auipc	ra,0x2
1000075a:	80c080e7          	jalr	-2036(ra) # 10001f62 <get_cycles>
}
1000075e:	40b2                	lw	ra,12(sp)
10000760:	0141                	addi	sp,sp,16
10000762:	8082                	ret

10000764 <vApplicationMallocFailedHook>:
use freertos_rust::{FreeRtosCharPtr, FreeRtosTaskHandle};

use crate::println;

#[unsafe(no_mangle)]
fn vApplicationMallocFailedHook() {
10000764:	1101                	addi	sp,sp,-32
10000766:	ce06                	sw	ra,28(sp)
10000768:	10009537          	lui	a0,0x10009
1000076c:	2c150513          	addi	a0,a0,705 # 100092c1 <.Lanon.7c36272dd584fc217ec871c511a976a1.0>
10000770:	c02a                	sw	a0,0(sp)
10000772:	c22a                	sw	a0,4(sp)
10000774:	45b5                	li	a1,13
10000776:	c42e                	sw	a1,8(sp)
10000778:	ca2a                	sw	a0,20(sp)
1000077a:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
1000077c:	00000097          	auipc	ra,0x0
10000780:	09c080e7          	jalr	156(ra) # 10000818 <core::str::<impl str>::len>
10000784:	85aa                	mv	a1,a0
10000786:	4502                	lw	a0,0(sp)
10000788:	00001097          	auipc	ra,0x1
1000078c:	788080e7          	jalr	1928(ra) # 10001f10 <puts>
10000790:	10009537          	lui	a0,0x10009
10000794:	2dc50513          	addi	a0,a0,732 # 100092dc <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
10000798:	c62a                	sw	a0,12(sp)
1000079a:	4585                	li	a1,1
1000079c:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
1000079e:	00001097          	auipc	ra,0x1
100007a2:	772080e7          	jalr	1906(ra) # 10001f10 <puts>
    println!("Malloc failed");
}
100007a6:	40f2                	lw	ra,28(sp)
100007a8:	6105                	addi	sp,sp,32
100007aa:	8082                	ret

100007ac <vApplicationStackOverflowHook>:

#[unsafe(no_mangle)]
fn vApplicationStackOverflowHook(_pxTask: FreeRtosTaskHandle, pcTaskName: FreeRtosCharPtr) {
100007ac:	7179                	addi	sp,sp,-48
100007ae:	d606                	sw	ra,44(sp)
100007b0:	c62a                	sw	a0,12(sp)
100007b2:	c82e                	sw	a1,16(sp)
100007b4:	10009537          	lui	a0,0x10009
100007b8:	2ce50513          	addi	a0,a0,718 # 100092ce <.Lanon.7c36272dd584fc217ec871c511a976a1.1>
100007bc:	c42a                	sw	a0,8(sp)
100007be:	ca2a                	sw	a0,20(sp)
100007c0:	45b9                	li	a1,14
100007c2:	cc2e                	sw	a1,24(sp)
100007c4:	d22a                	sw	a0,36(sp)
100007c6:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
100007c8:	00000097          	auipc	ra,0x0
100007cc:	050080e7          	jalr	80(ra) # 10000818 <core::str::<impl str>::len>
100007d0:	85aa                	mv	a1,a0
100007d2:	4522                	lw	a0,8(sp)
100007d4:	00001097          	auipc	ra,0x1
100007d8:	73c080e7          	jalr	1852(ra) # 10001f10 <puts>
100007dc:	10009537          	lui	a0,0x10009
100007e0:	2dc50513          	addi	a0,a0,732 # 100092dc <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
100007e4:	ce2a                	sw	a0,28(sp)
100007e6:	4585                	li	a1,1
100007e8:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
100007ea:	00001097          	auipc	ra,0x1
100007ee:	726080e7          	jalr	1830(ra) # 10001f10 <puts>
    // println(&format!("Stack overflow: {:?}", pcTaskName));
    println!("Stack overflow");
}
100007f2:	50b2                	lw	ra,44(sp)
100007f4:	6145                	addi	sp,sp,48
100007f6:	8082                	ret

100007f8 <vApplicationTickHook>:

#[unsafe(no_mangle)]
fn vApplicationIdleHook() {}

#[unsafe(no_mangle)]
fn vApplicationTickHook() {}
100007f8:	8082                	ret

100007fa <shift_test::utils::exit::exit>:

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) -> ! {
100007fa:	1141                	addi	sp,sp,-16
100007fc:	c606                	sw	ra,12(sp)
100007fe:	c22a                	sw	a0,4(sp)
10000800:	c42a                	sw	a0,8(sp)
    unsafe {
        // This should prevent any interrupts
        freertos_rs_enter_critical();
10000802:	00004097          	auipc	ra,0x4
10000806:	4aa080e7          	jalr	1194(ra) # 10004cac <freertos_rs_enter_critical>
1000080a:	4512                	lw	a0,4(sp)
        _exit(status);
1000080c:	00001097          	auipc	ra,0x1
10000810:	7c4080e7          	jalr	1988(ra) # 10001fd0 <_exit>
10000814:	a009                	j	10000816 <shift_test::utils::exit::exit+0x1c>

        #[allow(clippy::empty_loop)]
        loop {}
10000816:	a001                	j	10000816 <shift_test::utils::exit::exit+0x1c>

10000818 <core::str::<impl str>::len>:
    #[stable(feature = "rust1", since = "1.0.0")]
    #[rustc_const_stable(feature = "const_str_len", since = "1.39.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "str_len")]
    #[must_use]
    #[inline]
    pub const fn len(&self) -> usize {
10000818:	1141                	addi	sp,sp,-16
1000081a:	c22e                	sw	a1,4(sp)
1000081c:	85aa                	mv	a1,a0
1000081e:	4512                	lw	a0,4(sp)
10000820:	c42e                	sw	a1,8(sp)
10000822:	c62a                	sw	a0,12(sp)
        self.as_bytes().len()
    }
10000824:	0141                	addi	sp,sp,16
10000826:	8082                	ret

10000828 <core::slice::raw::from_raw_parts::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000828:	711d                	addi	sp,sp,-96
1000082a:	ca36                	sw	a3,20(sp)
1000082c:	cc32                	sw	a2,24(sp)
1000082e:	ce2e                	sw	a1,28(sp)
10000830:	d02a                	sw	a0,32(sp)
10000832:	c0aa                	sw	a0,64(sp)
10000834:	c2ae                	sw	a1,68(sp)
10000836:	c4b2                	sw	a2,72(sp)
10000838:	c6b6                	sw	a3,76(sp)
1000083a:	4581                	li	a1,0
    is_zst: bool,
1000083c:	04b10923          	sb	a1,82(sp)
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10000840:	04b109a3          	sb	a1,83(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000844:	100095b7          	lui	a1,0x10009
10000848:	30858593          	addi	a1,a1,776 # 10009308 <.Lanon.d572cbcf6c7fb39d41909bc1afc7c0dc.1>
1000084c:	caae                	sw	a1,84(sp)
                data: *mut () = data as *mut (),
                size: usize = size_of::<T>(),
                align: usize = align_of::<T>(),
                len: usize = len,
            ) =>
            ub_checks::maybe_is_aligned_and_not_null(data, align, false)
1000084e:	ccaa                	sw	a0,88(sp)
            return intrinsics::ctpop(self);
10000850:	00165513          	srli	a0,a2,0x1
10000854:	555555b7          	lui	a1,0x55555
10000858:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45455555>
1000085c:	8d6d                	and	a0,a0,a1
1000085e:	40a605b3          	sub	a1,a2,a0
10000862:	33333537          	lui	a0,0x33333
10000866:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000086a:	00c5f533          	and	a0,a1,a2
1000086e:	8189                	srli	a1,a1,0x2
10000870:	8df1                	and	a1,a1,a2
10000872:	952e                	add	a0,a0,a1
10000874:	00455593          	srli	a1,a0,0x4
10000878:	952e                	add	a0,a0,a1
1000087a:	0f0f15b7          	lui	a1,0xf0f1
1000087e:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10000882:	8d6d                	and	a0,a0,a1
10000884:	010105b7          	lui	a1,0x1010
10000888:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
1000088c:	02b50533          	mul	a0,a0,a1
10000890:	8161                	srli	a0,a0,0x18
10000892:	ceaa                	sw	a0,92(sp)
10000894:	4576                	lw	a0,92(sp)
10000896:	4585                	li	a1,1
    /// ```
    #[must_use]
    #[inline]
    #[unstable(feature = "pointer_is_aligned_to", issue = "96284")]
    pub fn is_aligned_to(self, align: usize) -> bool {
        if !align.is_power_of_two() {
10000898:	00b51b63          	bne	a0,a1,100008ae <core::slice::raw::from_raw_parts::precondition_check+0x86>
1000089c:	a009                	j	1000089e <core::slice::raw::from_raw_parts::precondition_check+0x76>
1000089e:	5502                	lw	a0,32(sp)
100008a0:	45e2                	lw	a1,24(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100008a2:	862a                	mv	a2,a0
100008a4:	c832                	sw	a2,16(sp)
            panic!("is_aligned_to: align is not a power-of-two");
        }

        self.addr() & (align - 1) == 0
100008a6:	15fd                	addi	a1,a1,-1
100008a8:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100008aa:	cd1d                	beqz	a0,100008e8 <core::slice::raw::from_raw_parts::precondition_check+0xc0>
100008ac:	a089                	j	100008ee <core::slice::raw::from_raw_parts::precondition_check+0xc6>
        Arguments { pieces, fmt: None, args: &[] }
100008ae:	10009537          	lui	a0,0x10009
100008b2:	30850513          	addi	a0,a0,776 # 10009308 <.Lanon.d572cbcf6c7fb39d41909bc1afc7c0dc.1>
100008b6:	d22a                	sw	a0,36(sp)
100008b8:	4505                	li	a0,1
100008ba:	d42a                	sw	a0,40(sp)
100008bc:	10009537          	lui	a0,0x10009
100008c0:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100008c4:	26c50513          	addi	a0,a0,620
100008c8:	4148                	lw	a0,4(a0)
100008ca:	da2e                	sw	a1,52(sp)
100008cc:	dc2a                	sw	a0,56(sp)
100008ce:	4511                	li	a0,4
100008d0:	d62a                	sw	a0,44(sp)
100008d2:	4501                	li	a0,0
100008d4:	d82a                	sw	a0,48(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100008d6:	100095b7          	lui	a1,0x10009
100008da:	52458593          	addi	a1,a1,1316 # 10009524 <.Lanon.d572cbcf6c7fb39d41909bc1afc7c0dc.7>
100008de:	1048                	addi	a0,sp,36
100008e0:	00006097          	auipc	ra,0x6
100008e4:	360080e7          	jalr	864(ra) # 10006c40 <core::panicking::panic_fmt>
100008e8:	4542                	lw	a0,16(sp)
100008ea:	e501                	bnez	a0,100008f2 <core::slice::raw::from_raw_parts::precondition_check+0xca>
100008ec:	a011                	j	100008f0 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
100008ee:	a009                	j	100008f0 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
100008f0:	a0b1                	j	1000093c <core::slice::raw::from_raw_parts::precondition_check+0x114>
100008f2:	4572                	lw	a0,28(sp)
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
100008f4:	00153593          	seqz	a1,a0
100008f8:	c62e                	sw	a1,12(sp)
100008fa:	e509                	bnez	a0,10000904 <core::slice::raw::from_raw_parts::precondition_check+0xdc>
100008fc:	a009                	j	100008fe <core::slice::raw::from_raw_parts::precondition_check+0xd6>
100008fe:	557d                	li	a0,-1
10000900:	de2a                	sw	a0,60(sp)
10000902:	a029                	j	1000090c <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10000904:	4532                	lw	a0,12(sp)
10000906:	8905                	andi	a0,a0,1
10000908:	ed19                	bnez	a0,10000926 <core::slice::raw::from_raw_parts::precondition_check+0xfe>
1000090a:	a031                	j	10000916 <core::slice::raw::from_raw_parts::precondition_check+0xee>
1000090c:	45d2                	lw	a1,20(sp)
    len <= max_len
1000090e:	5572                	lw	a0,60(sp)
                && ub_checks::is_valid_allocation_size(size, len)
10000910:	02b57463          	bgeu	a0,a1,10000938 <core::slice::raw::from_raw_parts::precondition_check+0x110>
10000914:	a00d                	j	10000936 <core::slice::raw::from_raw_parts::precondition_check+0x10e>
10000916:	45f2                	lw	a1,28(sp)
10000918:	80000537          	lui	a0,0x80000
1000091c:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6fefffff>
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
1000091e:	02b55533          	divu	a0,a0,a1
10000922:	de2a                	sw	a0,60(sp)
10000924:	b7e5                	j	1000090c <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10000926:	10009537          	lui	a0,0x10009
1000092a:	38450513          	addi	a0,a0,900 # 10009384 <.Lanon.d572cbcf6c7fb39d41909bc1afc7c0dc.3>
1000092e:	00008097          	auipc	ra,0x8
10000932:	cce080e7          	jalr	-818(ra) # 100085fc <core::panicking::panic_const::panic_const_div_by_zero>
10000936:	a019                	j	1000093c <core::slice::raw::from_raw_parts::precondition_check+0x114>
            }
10000938:	6125                	addi	sp,sp,96
1000093a:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000093c:	10009537          	lui	a0,0x10009
10000940:	39450513          	addi	a0,a0,916 # 10009394 <.Lanon.d572cbcf6c7fb39d41909bc1afc7c0dc.4>
10000944:	11700593          	li	a1,279
10000948:	00006097          	auipc	ra,0x6
1000094c:	3a4080e7          	jalr	932(ra) # 10006cec <core::panicking::panic_nounwind>

10000950 <_setup_interrupts>:
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
10000950:	00001517          	auipc	a0,0x1
10000954:	52050513          	addi	a0,a0,1312 # 10001e70 <vector_table>
10000958:	00156513          	ori	a0,a0,1
1000095c:	30551073          	csrw	mtvec,a0
    }
}
10000960:	8082                	ret

10000962 <freertos_risc_v_application_exception_handler>:

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn freertos_exception_handler() -> ! {
    unsafe {
        asm!("j _start_trap", options(noreturn));
10000962:	81fff06f          	j	10000180 <_start_trap>
	...

10000968 <_pre_init_trap>:

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn));
10000968:	100000b7          	lui	ra,0x10000
1000096c:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

10000972 <pre_exception_handler>:
}

#[unsafe(export_name = "pre_exception_handler")]
pub unsafe extern "Rust" fn pre_exception_handler() -> ! {
    unsafe {
        asm!(
10000972:	34202573          	csrr	a0,mcause
10000976:	341025f3          	csrr	a1,mepc
1000097a:	42ad                	li	t0,11
1000097c:	00550463          	beq	a0,t0,10000984 <pre_exception_handler+0x12>
10000980:	00a0006f          	j	1000098a <non_ecall_exception>
10000984:	2960106f          	j	10001c1a <freertos_risc_v_exception_handler>
	...

1000098a <non_ecall_exception>:
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
    }
}

#[unsafe(export_name = "non_ecall_exception")]
pub unsafe extern "Rust" fn non_ecall_exception() -> ! {
1000098a:	4505                	li	a0,1
    unsafe {
        #[cfg(feature = "no_prot")]
        {
            exit(1);
1000098c:	00000097          	auipc	ra,0x0
10000990:	e6e080e7          	jalr	-402(ra) # 100007fa <shift_test::utils::exit::exit>

10000994 <core::alloc::global::GlobalAlloc::alloc_zeroed>:
    /// allocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn alloc_zeroed(&self, layout: Layout) -> *mut u8 {
10000994:	7179                	addi	sp,sp,-48
10000996:	d606                	sw	ra,44(sp)
10000998:	c82e                	sw	a1,16(sp)
1000099a:	ca32                	sw	a2,20(sp)
1000099c:	cc2a                	sw	a0,24(sp)
1000099e:	4581                	li	a1,0
#[rustc_allowed_through_unstable_modules = "import this function via `std::mem` instead"]
#[rustc_const_stable(feature = "const_ptr_write", since = "1.83.0")]
#[inline(always)]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
#[rustc_diagnostic_item = "ptr_write_bytes"]
pub const unsafe fn write_bytes<T>(dst: *mut T, val: u8, count: usize) {
100009a0:	00b10fa3          	sb	a1,31(sp)
100009a4:	080c                	addi	a1,sp,16
        let size = layout.size();
100009a6:	d02e                	sw	a1,32(sp)
        self.size
100009a8:	45d2                	lw	a1,20(sp)
100009aa:	c42e                	sw	a1,8(sp)
100009ac:	d22e                	sw	a1,36(sp)
        // SAFETY: the safety contract for `alloc` must be upheld by the caller.
        let ptr = unsafe { self.alloc(layout) };
100009ae:	45c2                	lw	a1,16(sp)
100009b0:	4652                	lw	a2,20(sp)
100009b2:	00005097          	auipc	ra,0x5
100009b6:	6f8080e7          	jalr	1784(ra) # 100060aa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100009ba:	85aa                	mv	a1,a0
100009bc:	c62e                	sw	a1,12(sp)
100009be:	d42a                	sw	a0,40(sp)
        if !ptr.is_null() {
100009c0:	e119                	bnez	a0,100009c6 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
100009c2:	a009                	j	100009c4 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
100009c4:	a011                	j	100009c8 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
            if ::core::ub_checks::$kind() {
100009c6:	a029                	j	100009d0 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
100009c8:	4532                	lw	a0,12(sp)
            // SAFETY: as allocation succeeded, the region from `ptr`
            // of size `size` is guaranteed to be valid for writes.
            unsafe { ptr::write_bytes(ptr, 0, size) };
        }
        ptr
    }
100009ca:	50b2                	lw	ra,44(sp)
100009cc:	6145                	addi	sp,sp,48
100009ce:	8082                	ret
100009d0:	4532                	lw	a0,12(sp)
100009d2:	45a2                	lw	a1,8(sp)
            check_language_ub,
            "ptr::write_bytes requires that the destination pointer is aligned and non-null",
            (
                addr: *const () = dst as *const (),
                align: usize = align_of::<T>(),
                zero_size: bool = T::IS_ZST || count == 0,
100009d4:	0015b613          	seqz	a2,a1
100009d8:	4585                	li	a1,1
                precondition_check($($arg,)*);
100009da:	00001097          	auipc	ra,0x1
100009de:	a78080e7          	jalr	-1416(ra) # 10001452 <core::intrinsics::write_bytes::precondition_check>
            if ::core::ub_checks::$kind() {
100009e2:	a009                	j	100009e4 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
100009e4:	4622                	lw	a2,8(sp)
100009e6:	4532                	lw	a0,12(sp)
100009e8:	4581                	li	a1,0
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
        );
        write_bytes(dst, val, count)
100009ea:	00008097          	auipc	ra,0x8
100009ee:	420080e7          	jalr	1056(ra) # 10008e0a <memset>
        if !ptr.is_null() {
100009f2:	bfd9                	j	100009c8 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

100009f4 <core::alloc::global::GlobalAlloc::realloc>:
    /// reallocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
100009f4:	711d                	addi	sp,sp,-96
100009f6:	ce86                	sw	ra,92(sp)
100009f8:	c23a                	sw	a4,4(sp)
100009fa:	c42e                	sw	a1,8(sp)
100009fc:	c62a                	sw	a0,12(sp)
100009fe:	ca32                	sw	a2,20(sp)
10000a00:	cc36                	sw	a3,24(sp)
10000a02:	d62a                	sw	a0,44(sp)
10000a04:	d82e                	sw	a1,48(sp)
10000a06:	da3a                	sw	a4,52(sp)
10000a08:	0848                	addi	a0,sp,20
        // SAFETY: the caller must ensure that the `new_size` does not overflow.
        // `layout.align()` comes from a `Layout` and is thus guaranteed to be valid.
        let new_layout = unsafe { Layout::from_size_align_unchecked(new_size, layout.align()) };
10000a0a:	dc2a                	sw	a0,56(sp)
        self.align.as_usize()
10000a0c:	4552                	lw	a0,20(sp)
10000a0e:	d42a                	sw	a0,40(sp)
10000a10:	5522                	lw	a0,40(sp)
10000a12:	c82a                	sw	a0,16(sp)
10000a14:	de2a                	sw	a0,60(sp)
10000a16:	a009                	j	10000a18 <core::alloc::global::GlobalAlloc::realloc+0x24>
10000a18:	45c2                	lw	a1,16(sp)
10000a1a:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000a1c:	00001097          	auipc	ra,0x1
10000a20:	002080e7          	jalr	2(ra) # 10001a1e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000a24:	a009                	j	10000a26 <core::alloc::global::GlobalAlloc::realloc+0x32>
10000a26:	4612                	lw	a2,4(sp)
10000a28:	45c2                	lw	a1,16(sp)
10000a2a:	4532                	lw	a0,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10000a2c:	c0ae                	sw	a1,64(sp)
10000a2e:	c2b2                	sw	a2,68(sp)
        // SAFETY: the caller must ensure that `new_layout` is greater than zero.
        let new_ptr = unsafe { self.alloc(new_layout) };
10000a30:	00005097          	auipc	ra,0x5
10000a34:	67a080e7          	jalr	1658(ra) # 100060aa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000a38:	85aa                	mv	a1,a0
10000a3a:	c02e                	sw	a1,0(sp)
10000a3c:	c4aa                	sw	a0,72(sp)
        if !new_ptr.is_null() {
10000a3e:	e119                	bnez	a0,10000a44 <core::alloc::global::GlobalAlloc::realloc+0x50>
10000a40:	a009                	j	10000a42 <core::alloc::global::GlobalAlloc::realloc+0x4e>
10000a42:	a00d                	j	10000a64 <core::alloc::global::GlobalAlloc::realloc+0x70>
10000a44:	4512                	lw	a0,4(sp)
10000a46:	45a2                	lw	a1,8(sp)
            // SAFETY: the previously allocated block cannot overlap the newly allocated block.
            // The safety contract for `dealloc` must be upheld by the caller.
            unsafe {
                ptr::copy_nonoverlapping(ptr, new_ptr, cmp::min(layout.size(), new_size));
10000a48:	c6ae                	sw	a1,76(sp)
10000a4a:	084c                	addi	a1,sp,20
10000a4c:	c8ae                	sw	a1,80(sp)
        self.size
10000a4e:	45e2                	lw	a1,24(sp)
10000a50:	d02e                	sw	a1,32(sp)
10000a52:	d22a                	sw	a0,36(sp)
10000a54:	104c                	addi	a1,sp,36
    #[rustc_diagnostic_item = "cmp_ord_min"]
    fn min(self, other: Self) -> Self
    where
        Self: Sized,
    {
        if other < self { other } else { self }
10000a56:	caae                	sw	a1,84(sp)
10000a58:	100c                	addi	a1,sp,32
10000a5a:	ccae                	sw	a1,88(sp)
                #[inline]
                fn partial_cmp(&self, other: &$t) -> Option<Ordering> {
                    Some(crate::intrinsics::three_way_compare(*self, *other))
                }
                #[inline(always)]
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10000a5c:	5582                	lw	a1,32(sp)
        if other < self { other } else { self }
10000a5e:	00b56a63          	bltu	a0,a1,10000a72 <core::alloc::global::GlobalAlloc::realloc+0x7e>
10000a62:	a029                	j	10000a6c <core::alloc::global::GlobalAlloc::realloc+0x78>
10000a64:	4502                	lw	a0,0(sp)
                self.dealloc(ptr, layout);
            }
        }
        new_ptr
    }
10000a66:	40f6                	lw	ra,92(sp)
10000a68:	6125                	addi	sp,sp,96
10000a6a:	8082                	ret
10000a6c:	5502                	lw	a0,32(sp)
10000a6e:	ce2a                	sw	a0,28(sp)
    }
10000a70:	a021                	j	10000a78 <core::alloc::global::GlobalAlloc::realloc+0x84>
10000a72:	4512                	lw	a0,4(sp)
        if other < self { other } else { self }
10000a74:	ce2a                	sw	a0,28(sp)
    }
10000a76:	a009                	j	10000a78 <core::alloc::global::GlobalAlloc::realloc+0x84>
            if ::core::ub_checks::$kind() {
10000a78:	a009                	j	10000a7a <core::alloc::global::GlobalAlloc::realloc+0x86>
10000a7a:	4582                	lw	a1,0(sp)
10000a7c:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000a7e:	4772                	lw	a4,28(sp)
10000a80:	4685                	li	a3,1
10000a82:	8636                	mv	a2,a3
10000a84:	00001097          	auipc	ra,0x1
10000a88:	aaa080e7          	jalr	-1366(ra) # 1000152e <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
10000a8c:	a009                	j	10000a8e <core::alloc::global::GlobalAlloc::realloc+0x9a>
10000a8e:	45a2                	lw	a1,8(sp)
10000a90:	4502                	lw	a0,0(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10000a92:	4672                	lw	a2,28(sp)
10000a94:	00008097          	auipc	ra,0x8
10000a98:	2aa080e7          	jalr	682(ra) # 10008d3e <memcpy>
10000a9c:	45a2                	lw	a1,8(sp)
10000a9e:	4532                	lw	a0,12(sp)
                self.dealloc(ptr, layout);
10000aa0:	4652                	lw	a2,20(sp)
10000aa2:	46e2                	lw	a3,24(sp)
10000aa4:	00005097          	auipc	ra,0x5
10000aa8:	62a080e7          	jalr	1578(ra) # 100060ce <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000aac:	bf65                	j	10000a64 <core::alloc::global::GlobalAlloc::realloc+0x70>

10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
#[stable(feature = "rust1", since = "1.0.0")]
impl<A: Step> Iterator for ops::Range<A> {
    type Item = A;

    #[inline]
    fn next(&mut self) -> Option<A> {
10000aae:	1141                	addi	sp,sp,-16
10000ab0:	c606                	sw	ra,12(sp)
10000ab2:	c42a                	sw	a0,8(sp)
        self.spec_next()
10000ab4:	00000097          	auipc	ra,0x0
10000ab8:	018080e7          	jalr	24(ra) # 10000acc <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
    }
10000abc:	40b2                	lw	ra,12(sp)
10000abe:	0141                	addi	sp,sp,16
10000ac0:	8082                	ret

10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
impl<I: Iterator> IntoIterator for I {
    type Item = I::Item;
    type IntoIter = I;

    #[inline]
    fn into_iter(self) -> I {
10000ac2:	1141                	addi	sp,sp,-16
10000ac4:	c42a                	sw	a0,8(sp)
10000ac6:	c62e                	sw	a1,12(sp)
        self
    }
10000ac8:	0141                	addi	sp,sp,16
10000aca:	8082                	ret

10000acc <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
    fn spec_next(&mut self) -> Option<T> {
10000acc:	7179                	addi	sp,sp,-48
10000ace:	d606                	sw	ra,44(sp)
10000ad0:	85aa                	mv	a1,a0
10000ad2:	c82e                	sw	a1,16(sp)
10000ad4:	ce2e                	sw	a1,28(sp)
        if self.start < self.end {
10000ad6:	00458513          	addi	a0,a1,4
10000ada:	d22e                	sw	a1,36(sp)
10000adc:	d42a                	sw	a0,40(sp)
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10000ade:	4188                	lw	a0,0(a1)
10000ae0:	41cc                	lw	a1,4(a1)
10000ae2:	00b56663          	bltu	a0,a1,10000aee <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x22>
10000ae6:	a009                	j	10000ae8 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x1c>
10000ae8:	4501                	li	a0,0
            None
10000aea:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10000aec:	a01d                	j	10000b12 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
10000aee:	4542                	lw	a0,16(sp)
            let old = self.start;
10000af0:	4108                	lw	a0,0(a0)
10000af2:	c42a                	sw	a0,8(sp)
10000af4:	d02a                	sw	a0,32(sp)
10000af6:	4585                	li	a1,1
10000af8:	c62e                	sw	a1,12(sp)
            self.start = unsafe { Step::forward_unchecked(old, 1) };
10000afa:	00001097          	auipc	ra,0x1
10000afe:	02e080e7          	jalr	46(ra) # 10001b28 <<usize as core::iter::range::Step>::forward_unchecked>
10000b02:	46c2                	lw	a3,16(sp)
10000b04:	45a2                	lw	a1,8(sp)
10000b06:	862a                	mv	a2,a0
10000b08:	4532                	lw	a0,12(sp)
10000b0a:	c290                	sw	a2,0(a3)
            Some(old)
10000b0c:	cc2e                	sw	a1,24(sp)
10000b0e:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10000b10:	a009                	j	10000b12 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
    }
10000b12:	4552                	lw	a0,20(sp)
10000b14:	45e2                	lw	a1,24(sp)
10000b16:	50b2                	lw	ra,44(sp)
10000b18:	6145                	addi	sp,sp,48
10000b1a:	8082                	ret

10000b1c <core::array::equality::<impl core::cmp::PartialEq<[U; N]> for [T; N]>::eq>:
impl<T, U, const N: usize> PartialEq<[U; N]> for [T; N]
where
    T: PartialEq<U>,
{
    #[inline]
    fn eq(&self, other: &[U; N]) -> bool {
10000b1c:	1141                	addi	sp,sp,-16
10000b1e:	c606                	sw	ra,12(sp)
10000b20:	c22a                	sw	a0,4(sp)
10000b22:	c42e                	sw	a1,8(sp)
        SpecArrayEq::spec_eq(self, other)
10000b24:	00000097          	auipc	ra,0x0
10000b28:	00e080e7          	jalr	14(ra) # 10000b32 <<T as core::array::equality::SpecArrayEq<U,_>>::spec_eq>
    }
10000b2c:	40b2                	lw	ra,12(sp)
10000b2e:	0141                	addi	sp,sp,16
10000b30:	8082                	ret

10000b32 <<T as core::array::equality::SpecArrayEq<U,_>>::spec_eq>:
        a[..] != b[..]
    }
}

impl<T: BytewiseEq<U>, U, const N: usize> SpecArrayEq<U, N> for T {
    fn spec_eq(a: &[T; N], b: &[U; N]) -> bool {
10000b32:	1141                	addi	sp,sp,-16
10000b34:	c606                	sw	ra,12(sp)
10000b36:	c02a                	sw	a0,0(sp)
10000b38:	c22e                	sw	a1,4(sp)
10000b3a:	04000613          	li	a2,64
        // SAFETY: Arrays are compared element-wise, and don't add any padding
        // between elements, so when the elements are `BytewiseEq`, we can
        // compare the entire array at once.
        unsafe { crate::intrinsics::raw_eq(a, crate::mem::transmute(b)) }
10000b3e:	00008097          	auipc	ra,0x8
10000b42:	154080e7          	jalr	340(ra) # 10008c92 <memcmp>
10000b46:	00153513          	seqz	a0,a0
10000b4a:	00a105a3          	sb	a0,11(sp)
10000b4e:	00b14503          	lbu	a0,11(sp)
    }
10000b52:	40b2                	lw	ra,12(sp)
10000b54:	0141                	addi	sp,sp,16
10000b56:	8082                	ret

10000b58 <core::cmp::PartialEq::ne>:
    fn ne(&self, other: &Rhs) -> bool {
10000b58:	1141                	addi	sp,sp,-16
10000b5a:	c606                	sw	ra,12(sp)
10000b5c:	c22a                	sw	a0,4(sp)
10000b5e:	c42e                	sw	a1,8(sp)
        !self.eq(other)
10000b60:	00000097          	auipc	ra,0x0
10000b64:	4ba080e7          	jalr	1210(ra) # 1000101a <<shift_test::benchmarks::noprot::matrix::Matrix<T,_,_> as core::cmp::PartialEq>::eq>
10000b68:	00154513          	xori	a0,a0,1
    }
10000b6c:	40b2                	lw	ra,12(sp)
10000b6e:	0141                	addi	sp,sp,16
10000b70:	8082                	ret

10000b72 <shift_test::benchmarks::noprot::matrix::mult_sum_array>:
use core::ops::{AddAssign, Mul, MulAssign};

use crate::{bench_assert_eq, checkpoint::cfc::checkpoint, println, utils::exit::exit};

fn mult_sum_array<T, const N: usize>(a: [T; N], b: [T; N]) -> T
10000b72:	7139                	addi	sp,sp,-64
10000b74:	de06                	sw	ra,60(sp)
10000b76:	ce2e                	sw	a1,28(sp)
10000b78:	d02a                	sw	a0,32(sp)
10000b7a:	4501                	li	a0,0
where
    T: Default + Copy + Mul<Output = T> + AddAssign,
{
    let mut out = T::default();
10000b7c:	d22a                	sw	a0,36(sp)
10000b7e:	458d                	li	a1,3
    for i in 0..N {
10000b80:	00000097          	auipc	ra,0x0
10000b84:	f42080e7          	jalr	-190(ra) # 10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000b88:	d42a                	sw	a0,40(sp)
10000b8a:	d62e                	sw	a1,44(sp)
10000b8c:	a009                	j	10000b8e <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x1c>
10000b8e:	1028                	addi	a0,sp,40
10000b90:	00000097          	auipc	ra,0x0
10000b94:	f1e080e7          	jalr	-226(ra) # 10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000b98:	d82a                	sw	a0,48(sp)
10000b9a:	da2e                	sw	a1,52(sp)
10000b9c:	5542                	lw	a0,48(sp)
10000b9e:	e511                	bnez	a0,10000baa <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x38>
10000ba0:	a009                	j	10000ba2 <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x30>
        out += a[i] * b[i];
    }
    out
10000ba2:	5512                	lw	a0,36(sp)
}
10000ba4:	50f2                	lw	ra,60(sp)
10000ba6:	6121                	addi	sp,sp,64
10000ba8:	8082                	ret
    for i in 0..N {
10000baa:	55d2                	lw	a1,52(sp)
10000bac:	ca2e                	sw	a1,20(sp)
10000bae:	dc2e                	sw	a1,56(sp)
10000bb0:	4509                	li	a0,2
10000bb2:	862e                	mv	a2,a1
10000bb4:	cc32                	sw	a2,24(sp)
        out += a[i] * b[i];
10000bb6:	02b56063          	bltu	a0,a1,10000bd6 <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x64>
10000bba:	a009                	j	10000bbc <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x4a>
10000bbc:	4552                	lw	a0,20(sp)
10000bbe:	5582                	lw	a1,32(sp)
10000bc0:	00251613          	slli	a2,a0,0x2
10000bc4:	95b2                	add	a1,a1,a2
10000bc6:	418c                	lw	a1,0(a1)
10000bc8:	c62e                	sw	a1,12(sp)
10000bca:	458d                	li	a1,3
10000bcc:	862a                	mv	a2,a0
10000bce:	c832                	sw	a2,16(sp)
10000bd0:	00b56d63          	bltu	a0,a1,10000bea <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x78>
10000bd4:	a0a1                	j	10000c1c <shift_test::benchmarks::noprot::matrix::mult_sum_array+0xaa>
10000bd6:	4562                	lw	a0,24(sp)
10000bd8:	10009637          	lui	a2,0x10009
10000bdc:	55460613          	addi	a2,a2,1364 # 10009554 <.Lanon.d7b031e400ef516f072204d66703097e.1>
10000be0:	458d                	li	a1,3
10000be2:	00006097          	auipc	ra,0x6
10000be6:	14c080e7          	jalr	332(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000bea:	4532                	lw	a0,12(sp)
10000bec:	45f2                	lw	a1,28(sp)
10000bee:	4652                	lw	a2,20(sp)
10000bf0:	060a                	slli	a2,a2,0x2
10000bf2:	95b2                	add	a1,a1,a2
10000bf4:	418c                	lw	a1,0(a1)
10000bf6:	10009637          	lui	a2,0x10009
10000bfa:	55460613          	addi	a2,a2,1364 # 10009554 <.Lanon.d7b031e400ef516f072204d66703097e.1>
10000bfe:	00000097          	auipc	ra,0x0
10000c02:	b32080e7          	jalr	-1230(ra) # 10000730 <<i32 as core::ops::arith::Mul>::mul>
10000c06:	85aa                	mv	a1,a0
10000c08:	10009637          	lui	a2,0x10009
10000c0c:	57460613          	addi	a2,a2,1396 # 10009574 <.Lanon.d7b031e400ef516f072204d66703097e.3>
10000c10:	1048                	addi	a0,sp,36
10000c12:	00000097          	auipc	ra,0x0
10000c16:	b2c080e7          	jalr	-1236(ra) # 1000073e <<i32 as core::ops::arith::AddAssign>::add_assign>
10000c1a:	bf95                	j	10000b8e <shift_test::benchmarks::noprot::matrix::mult_sum_array+0x1c>
10000c1c:	4542                	lw	a0,16(sp)
10000c1e:	10009637          	lui	a2,0x10009
10000c22:	56460613          	addi	a2,a2,1380 # 10009564 <.Lanon.d7b031e400ef516f072204d66703097e.2>
10000c26:	458d                	li	a1,3
10000c28:	00006097          	auipc	ra,0x6
10000c2c:	106080e7          	jalr	262(ra) # 10006d2e <core::panicking::panic_bounds_check>

10000c30 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero>:

impl<T, const R: usize, const C: usize> Matrix<T, R, C>
where
    T: Default + Copy + Mul<Output = T> + AddAssign,
{
    pub fn zero() -> Self {
10000c30:	7159                	addi	sp,sp,-112
10000c32:	d686                	sw	ra,108(sp)
10000c34:	ca2a                	sw	a0,20(sp)
10000c36:	4501                	li	a0,0
10000c38:	cc2a                	sw	a0,24(sp)
        Matrix {
            matrix: [[T::default(); C]; R],
10000c3a:	a009                	j	10000c3c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0xc>
10000c3c:	45e2                	lw	a1,24(sp)
10000c3e:	c82e                	sw	a1,16(sp)
10000c40:	450d                	li	a0,3
10000c42:	00b56d63          	bltu	a0,a1,10000c5c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x2c>
10000c46:	a009                	j	10000c48 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x18>
10000c48:	4542                	lw	a0,16(sp)
10000c4a:	00251613          	slli	a2,a0,0x2
10000c4e:	08ec                	addi	a1,sp,92
10000c50:	962e                	add	a2,a2,a1
10000c52:	4581                	li	a1,0
10000c54:	c20c                	sw	a1,0(a2)
10000c56:	0505                	addi	a0,a0,1
10000c58:	cc2a                	sw	a0,24(sp)
10000c5a:	b7cd                	j	10000c3c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0xc>
10000c5c:	4501                	li	a0,0
10000c5e:	c62a                	sw	a0,12(sp)
10000c60:	a009                	j	10000c62 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x32>
10000c62:	45b2                	lw	a1,12(sp)
10000c64:	c42e                	sw	a1,8(sp)
10000c66:	450d                	li	a0,3
10000c68:	02b56363          	bltu	a0,a1,10000c8e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x5e>
10000c6c:	a009                	j	10000c6e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x3e>
10000c6e:	4522                	lw	a0,8(sp)
10000c70:	00451613          	slli	a2,a0,0x4
10000c74:	086c                	addi	a1,sp,28
10000c76:	962e                	add	a2,a2,a1
10000c78:	55a6                	lw	a1,104(sp)
10000c7a:	c64c                	sw	a1,12(a2)
10000c7c:	5596                	lw	a1,100(sp)
10000c7e:	c60c                	sw	a1,8(a2)
10000c80:	5586                	lw	a1,96(sp)
10000c82:	c24c                	sw	a1,4(a2)
10000c84:	45f6                	lw	a1,92(sp)
10000c86:	c20c                	sw	a1,0(a2)
10000c88:	0505                	addi	a0,a0,1
10000c8a:	c62a                	sw	a0,12(sp)
10000c8c:	bfd9                	j	10000c62 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x32>
10000c8e:	4552                	lw	a0,20(sp)
10000c90:	086c                	addi	a1,sp,28
10000c92:	04000613          	li	a2,64
        Matrix {
10000c96:	00008097          	auipc	ra,0x8
10000c9a:	0a8080e7          	jalr	168(ra) # 10008d3e <memcpy>
        }
    }
10000c9e:	50b6                	lw	ra,108(sp)
10000ca0:	6165                	addi	sp,sp,112
10000ca2:	8082                	ret

10000ca4 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero>:
    pub fn zero() -> Self {
10000ca4:	711d                	addi	sp,sp,-96
10000ca6:	ce86                	sw	ra,92(sp)
10000ca8:	cc2a                	sw	a0,24(sp)
10000caa:	4501                	li	a0,0
10000cac:	ce2a                	sw	a0,28(sp)
            matrix: [[T::default(); C]; R],
10000cae:	a009                	j	10000cb0 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0xc>
10000cb0:	45f2                	lw	a1,28(sp)
10000cb2:	ca2e                	sw	a1,20(sp)
10000cb4:	4509                	li	a0,2
10000cb6:	00b56d63          	bltu	a0,a1,10000cd0 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x2c>
10000cba:	a009                	j	10000cbc <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x18>
10000cbc:	4552                	lw	a0,20(sp)
10000cbe:	00251613          	slli	a2,a0,0x2
10000cc2:	088c                	addi	a1,sp,80
10000cc4:	962e                	add	a2,a2,a1
10000cc6:	4581                	li	a1,0
10000cc8:	c20c                	sw	a1,0(a2)
10000cca:	0505                	addi	a0,a0,1
10000ccc:	ce2a                	sw	a0,28(sp)
10000cce:	b7cd                	j	10000cb0 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0xc>
10000cd0:	4501                	li	a0,0
10000cd2:	c82a                	sw	a0,16(sp)
10000cd4:	a009                	j	10000cd6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x32>
10000cd6:	45c2                	lw	a1,16(sp)
10000cd8:	c62e                	sw	a1,12(sp)
10000cda:	450d                	li	a0,3
10000cdc:	02b56563          	bltu	a0,a1,10000d06 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x62>
10000ce0:	a009                	j	10000ce2 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x3e>
10000ce2:	4532                	lw	a0,12(sp)
10000ce4:	00251613          	slli	a2,a0,0x2
10000ce8:	00451593          	slli	a1,a0,0x4
10000cec:	40c58633          	sub	a2,a1,a2
10000cf0:	100c                	addi	a1,sp,32
10000cf2:	962e                	add	a2,a2,a1
10000cf4:	45e6                	lw	a1,88(sp)
10000cf6:	c60c                	sw	a1,8(a2)
10000cf8:	45d6                	lw	a1,84(sp)
10000cfa:	c24c                	sw	a1,4(a2)
10000cfc:	45c6                	lw	a1,80(sp)
10000cfe:	c20c                	sw	a1,0(a2)
10000d00:	0505                	addi	a0,a0,1
10000d02:	c82a                	sw	a0,16(sp)
10000d04:	bfc9                	j	10000cd6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero+0x32>
10000d06:	4562                	lw	a0,24(sp)
10000d08:	100c                	addi	a1,sp,32
10000d0a:	03000613          	li	a2,48
        Matrix {
10000d0e:	00008097          	auipc	ra,0x8
10000d12:	030080e7          	jalr	48(ra) # 10008d3e <memcpy>
    }
10000d16:	40f6                	lw	ra,92(sp)
10000d18:	6125                	addi	sp,sp,96
10000d1a:	8082                	ret

10000d1c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>:

    pub fn from(matrix: [[T; C]; R]) -> Self {
10000d1c:	1141                	addi	sp,sp,-16
10000d1e:	c606                	sw	ra,12(sp)
10000d20:	04000613          	li	a2,64
        Self { matrix }
10000d24:	00008097          	auipc	ra,0x8
10000d28:	01a080e7          	jalr	26(ra) # 10008d3e <memcpy>
    }
10000d2c:	40b2                	lw	ra,12(sp)
10000d2e:	0141                	addi	sp,sp,16
10000d30:	8082                	ret

10000d32 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>:
    pub fn from(matrix: [[T; C]; R]) -> Self {
10000d32:	1141                	addi	sp,sp,-16
10000d34:	c606                	sw	ra,12(sp)
10000d36:	03000613          	li	a2,48
        Self { matrix }
10000d3a:	00008097          	auipc	ra,0x8
10000d3e:	004080e7          	jalr	4(ra) # 10008d3e <memcpy>
    }
10000d42:	40b2                	lw	ra,12(sp)
10000d44:	0141                	addi	sp,sp,16
10000d46:	8082                	ret

10000d48 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>:
    pub fn from(matrix: [[T; C]; R]) -> Self {
10000d48:	1141                	addi	sp,sp,-16
10000d4a:	c606                	sw	ra,12(sp)
10000d4c:	03000613          	li	a2,48
        Self { matrix }
10000d50:	00008097          	auipc	ra,0x8
10000d54:	fee080e7          	jalr	-18(ra) # 10008d3e <memcpy>
    }
10000d58:	40b2                	lw	ra,12(sp)
10000d5a:	0141                	addi	sp,sp,16
10000d5c:	8082                	ret

10000d5e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip>:

    // Mirrors the matrix along f(x) = -x
    pub fn flip(&self) -> Matrix<T, C, R> {
10000d5e:	7175                	addi	sp,sp,-144
10000d60:	c706                	sw	ra,140(sp)
10000d62:	d02e                	sw	a1,32(sp)
10000d64:	d22a                	sw	a0,36(sp)
10000d66:	dcae                	sw	a1,120(sp)
10000d68:	1028                	addi	a0,sp,40
        let mut flipped = Matrix::zero();
10000d6a:	00000097          	auipc	ra,0x0
10000d6e:	f3a080e7          	jalr	-198(ra) # 10000ca4 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero>
10000d72:	458d                	li	a1,3

        let col_len = self.matrix.len();
10000d74:	deae                	sw	a1,124(sp)
10000d76:	4511                	li	a0,4
        let row_len = self.matrix[0].len();
10000d78:	c12a                	sw	a0,128(sp)
10000d7a:	4501                	li	a0,0

        for r in 0..col_len {
10000d7c:	00000097          	auipc	ra,0x0
10000d80:	d46080e7          	jalr	-698(ra) # 10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000d84:	ccaa                	sw	a0,88(sp)
10000d86:	ceae                	sw	a1,92(sp)
10000d88:	a011                	j	10000d8c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x2e>
10000d8a:	a009                	j	10000d8c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x2e>
10000d8c:	08a8                	addi	a0,sp,88
10000d8e:	00000097          	auipc	ra,0x0
10000d92:	d20080e7          	jalr	-736(ra) # 10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000d96:	d0aa                	sw	a0,96(sp)
10000d98:	d2ae                	sw	a1,100(sp)
10000d9a:	5506                	lw	a0,96(sp)
10000d9c:	ed09                	bnez	a0,10000db6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x58>
10000d9e:	a009                	j	10000da0 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x42>
10000da0:	5512                	lw	a0,36(sp)
10000da2:	102c                	addi	a1,sp,40
10000da4:	03000613          	li	a2,48
            for c in 0..row_len {
                flipped.matrix[c][r] = self.matrix[r][c];
            }
        }

        flipped
10000da8:	00008097          	auipc	ra,0x8
10000dac:	f96080e7          	jalr	-106(ra) # 10008d3e <memcpy>
    }
10000db0:	40ba                	lw	ra,140(sp)
10000db2:	6149                	addi	sp,sp,144
10000db4:	8082                	ret
        for r in 0..col_len {
10000db6:	5516                	lw	a0,100(sp)
10000db8:	ce2a                	sw	a0,28(sp)
10000dba:	c32a                	sw	a0,132(sp)
10000dbc:	4501                	li	a0,0
10000dbe:	4591                	li	a1,4
            for c in 0..row_len {
10000dc0:	00000097          	auipc	ra,0x0
10000dc4:	d02080e7          	jalr	-766(ra) # 10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000dc8:	d4aa                	sw	a0,104(sp)
10000dca:	d6ae                	sw	a1,108(sp)
10000dcc:	a009                	j	10000dce <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x70>
10000dce:	10a8                	addi	a0,sp,104
10000dd0:	00000097          	auipc	ra,0x0
10000dd4:	cde080e7          	jalr	-802(ra) # 10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000dd8:	d8aa                	sw	a0,112(sp)
10000dda:	daae                	sw	a1,116(sp)
10000ddc:	5546                	lw	a0,112(sp)
10000dde:	d555                	beqz	a0,10000d8a <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x2c>
10000de0:	a009                	j	10000de2 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x84>
10000de2:	45f2                	lw	a1,28(sp)
10000de4:	5556                	lw	a0,116(sp)
10000de6:	ca2a                	sw	a0,20(sp)
10000de8:	c52a                	sw	a0,136(sp)
10000dea:	4509                	li	a0,2
10000dec:	862e                	mv	a2,a1
10000dee:	cc32                	sw	a2,24(sp)
                flipped.matrix[c][r] = self.matrix[r][c];
10000df0:	00b56a63          	bltu	a0,a1,10000e04 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0xa6>
10000df4:	a009                	j	10000df6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x98>
10000df6:	4552                	lw	a0,20(sp)
10000df8:	4591                	li	a1,4
10000dfa:	862a                	mv	a2,a0
10000dfc:	c832                	sw	a2,16(sp)
10000dfe:	00b56d63          	bltu	a0,a1,10000e18 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0xba>
10000e02:	a81d                	j	10000e38 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0xda>
10000e04:	4562                	lw	a0,24(sp)
10000e06:	10009637          	lui	a2,0x10009
10000e0a:	58460613          	addi	a2,a2,1412 # 10009584 <.Lanon.d7b031e400ef516f072204d66703097e.4>
10000e0e:	458d                	li	a1,3
10000e10:	00006097          	auipc	ra,0x6
10000e14:	f1e080e7          	jalr	-226(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000e18:	4552                	lw	a0,20(sp)
10000e1a:	5582                	lw	a1,32(sp)
10000e1c:	4672                	lw	a2,28(sp)
10000e1e:	0612                	slli	a2,a2,0x4
10000e20:	95b2                	add	a1,a1,a2
10000e22:	00251613          	slli	a2,a0,0x2
10000e26:	95b2                	add	a1,a1,a2
10000e28:	418c                	lw	a1,0(a1)
10000e2a:	c42e                	sw	a1,8(sp)
10000e2c:	4591                	li	a1,4
10000e2e:	862a                	mv	a2,a0
10000e30:	c632                	sw	a2,12(sp)
10000e32:	00b56d63          	bltu	a0,a1,10000e4c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0xee>
10000e36:	a015                	j	10000e5a <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0xfc>
10000e38:	4542                	lw	a0,16(sp)
10000e3a:	10009637          	lui	a2,0x10009
10000e3e:	58460613          	addi	a2,a2,1412 # 10009584 <.Lanon.d7b031e400ef516f072204d66703097e.4>
10000e42:	4591                	li	a1,4
10000e44:	00006097          	auipc	ra,0x6
10000e48:	eea080e7          	jalr	-278(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000e4c:	4572                	lw	a0,28(sp)
10000e4e:	458d                	li	a1,3
10000e50:	862a                	mv	a2,a0
10000e52:	c232                	sw	a2,4(sp)
10000e54:	00b56d63          	bltu	a0,a1,10000e6e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x110>
10000e58:	a80d                	j	10000e8a <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x12c>
10000e5a:	4532                	lw	a0,12(sp)
10000e5c:	10009637          	lui	a2,0x10009
10000e60:	59460613          	addi	a2,a2,1428 # 10009594 <.Lanon.d7b031e400ef516f072204d66703097e.5>
10000e64:	4591                	li	a1,4
10000e66:	00006097          	auipc	ra,0x6
10000e6a:	ec8080e7          	jalr	-312(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000e6e:	4522                	lw	a0,8(sp)
10000e70:	4672                	lw	a2,28(sp)
10000e72:	45d2                	lw	a1,20(sp)
10000e74:	00259693          	slli	a3,a1,0x2
10000e78:	0592                	slli	a1,a1,0x4
10000e7a:	40d586b3          	sub	a3,a1,a3
10000e7e:	102c                	addi	a1,sp,40
10000e80:	95b6                	add	a1,a1,a3
10000e82:	060a                	slli	a2,a2,0x2
10000e84:	95b2                	add	a1,a1,a2
10000e86:	c188                	sw	a0,0(a1)
            for c in 0..row_len {
10000e88:	b799                	j	10000dce <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip+0x70>
10000e8a:	4512                	lw	a0,4(sp)
                flipped.matrix[c][r] = self.matrix[r][c];
10000e8c:	10009637          	lui	a2,0x10009
10000e90:	59460613          	addi	a2,a2,1428 # 10009594 <.Lanon.d7b031e400ef516f072204d66703097e.5>
10000e94:	458d                	li	a1,3
10000e96:	00006097          	auipc	ra,0x6
10000e9a:	e98080e7          	jalr	-360(ra) # 10006d2e <core::panicking::panic_bounds_check>

10000e9e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot>:

    pub fn dot<const N: usize>(&self, other: &Matrix<T, C, N>) -> Matrix<T, R, N> {
10000e9e:	7151                	addi	sp,sp,-240
10000ea0:	d786                	sw	ra,236(sp)
10000ea2:	d632                	sw	a2,44(sp)
10000ea4:	d22e                	sw	a1,36(sp)
10000ea6:	d42a                	sw	a0,40(sp)
10000ea8:	cdae                	sw	a1,216(sp)
10000eaa:	cfb2                	sw	a2,220(sp)
10000eac:	1808                	addi	a0,sp,48
        let mut out = Matrix::zero();
10000eae:	00000097          	auipc	ra,0x0
10000eb2:	d82080e7          	jalr	-638(ra) # 10000c30 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::zero>
10000eb6:	55b2                	lw	a1,44(sp)
10000eb8:	1888                	addi	a0,sp,112
        let other = other.flip();
10000eba:	00000097          	auipc	ra,0x0
10000ebe:	ea4080e7          	jalr	-348(ra) # 10000d5e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::flip>
10000ec2:	4501                	li	a0,0
10000ec4:	4591                	li	a1,4

        for r in 0..self.matrix.len() {
10000ec6:	00000097          	auipc	ra,0x0
10000eca:	bfc080e7          	jalr	-1028(ra) # 10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000ece:	d12a                	sw	a0,160(sp)
10000ed0:	d32e                	sw	a1,164(sp)
10000ed2:	a011                	j	10000ed6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x38>
10000ed4:	a009                	j	10000ed6 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x38>
10000ed6:	1108                	addi	a0,sp,160
10000ed8:	00000097          	auipc	ra,0x0
10000edc:	bd6080e7          	jalr	-1066(ra) # 10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000ee0:	d52a                	sw	a0,168(sp)
10000ee2:	d72e                	sw	a1,172(sp)
10000ee4:	552a                	lw	a0,168(sp)
10000ee6:	ed09                	bnez	a0,10000f00 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x62>
10000ee8:	a009                	j	10000eea <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x4c>
10000eea:	5522                	lw	a0,40(sp)
10000eec:	180c                	addi	a1,sp,48
10000eee:	04000613          	li	a2,64
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
                out.matrix[r][c] = sm;
            }
        }

        out
10000ef2:	00008097          	auipc	ra,0x8
10000ef6:	e4c080e7          	jalr	-436(ra) # 10008d3e <memcpy>
    }
10000efa:	50be                	lw	ra,236(sp)
10000efc:	616d                	addi	sp,sp,240
10000efe:	8082                	ret
        for r in 0..self.matrix.len() {
10000f00:	553a                	lw	a0,172(sp)
10000f02:	d02a                	sw	a0,32(sp)
10000f04:	d1aa                	sw	a0,224(sp)
10000f06:	4501                	li	a0,0
10000f08:	4591                	li	a1,4
            for c in 0..other.matrix.len() {
10000f0a:	00000097          	auipc	ra,0x0
10000f0e:	bb8080e7          	jalr	-1096(ra) # 10000ac2 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000f12:	d92a                	sw	a0,176(sp)
10000f14:	db2e                	sw	a1,180(sp)
10000f16:	a009                	j	10000f18 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x7a>
10000f18:	1908                	addi	a0,sp,176
10000f1a:	00000097          	auipc	ra,0x0
10000f1e:	b94080e7          	jalr	-1132(ra) # 10000aae <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000f22:	dd2a                	sw	a0,184(sp)
10000f24:	df2e                	sw	a1,188(sp)
10000f26:	556a                	lw	a0,184(sp)
10000f28:	d555                	beqz	a0,10000ed4 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x36>
10000f2a:	a009                	j	10000f2c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x8e>
10000f2c:	5582                	lw	a1,32(sp)
10000f2e:	557a                	lw	a0,188(sp)
10000f30:	cc2a                	sw	a0,24(sp)
10000f32:	d3aa                	sw	a0,228(sp)
10000f34:	450d                	li	a0,3
10000f36:	862e                	mv	a2,a1
10000f38:	ce32                	sw	a2,28(sp)
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
10000f3a:	02b56763          	bltu	a0,a1,10000f68 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0xca>
10000f3e:	a009                	j	10000f40 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0xa2>
10000f40:	4562                	lw	a0,24(sp)
10000f42:	5592                	lw	a1,36(sp)
10000f44:	5602                	lw	a2,32(sp)
10000f46:	00261693          	slli	a3,a2,0x2
10000f4a:	0612                	slli	a2,a2,0x4
10000f4c:	8e15                	sub	a2,a2,a3
10000f4e:	95b2                	add	a1,a1,a2
10000f50:	4590                	lw	a2,8(a1)
10000f52:	c5b2                	sw	a2,200(sp)
10000f54:	41d0                	lw	a2,4(a1)
10000f56:	c3b2                	sw	a2,196(sp)
10000f58:	418c                	lw	a1,0(a1)
10000f5a:	c1ae                	sw	a1,192(sp)
10000f5c:	4591                	li	a1,4
10000f5e:	862a                	mv	a2,a0
10000f60:	ca32                	sw	a2,20(sp)
10000f62:	00b56d63          	bltu	a0,a1,10000f7c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0xde>
10000f66:	a891                	j	10000fba <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x11c>
10000f68:	4572                	lw	a0,28(sp)
10000f6a:	10009637          	lui	a2,0x10009
10000f6e:	5a460613          	addi	a2,a2,1444 # 100095a4 <.Lanon.d7b031e400ef516f072204d66703097e.6>
10000f72:	4591                	li	a1,4
10000f74:	00006097          	auipc	ra,0x6
10000f78:	dba080e7          	jalr	-582(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000f7c:	4562                	lw	a0,24(sp)
10000f7e:	00251593          	slli	a1,a0,0x2
10000f82:	0512                	slli	a0,a0,0x4
10000f84:	40b505b3          	sub	a1,a0,a1
10000f88:	1888                	addi	a0,sp,112
10000f8a:	952e                	add	a0,a0,a1
10000f8c:	450c                	lw	a1,8(a0)
10000f8e:	cbae                	sw	a1,212(sp)
10000f90:	414c                	lw	a1,4(a0)
10000f92:	c9ae                	sw	a1,208(sp)
10000f94:	4108                	lw	a0,0(a0)
10000f96:	c7aa                	sw	a0,204(sp)
10000f98:	0188                	addi	a0,sp,192
10000f9a:	01ec                	addi	a1,sp,204
10000f9c:	00000097          	auipc	ra,0x0
10000fa0:	bd6080e7          	jalr	-1066(ra) # 10000b72 <shift_test::benchmarks::noprot::matrix::mult_sum_array>
10000fa4:	85aa                	mv	a1,a0
10000fa6:	5502                	lw	a0,32(sp)
10000fa8:	862e                	mv	a2,a1
10000faa:	c632                	sw	a2,12(sp)
10000fac:	d5ae                	sw	a1,232(sp)
10000fae:	4591                	li	a1,4
10000fb0:	862a                	mv	a2,a0
10000fb2:	c832                	sw	a2,16(sp)
                out.matrix[r][c] = sm;
10000fb4:	00b56d63          	bltu	a0,a1,10000fce <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x130>
10000fb8:	a015                	j	10000fdc <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x13e>
10000fba:	4552                	lw	a0,20(sp)
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
10000fbc:	10009637          	lui	a2,0x10009
10000fc0:	5b460613          	addi	a2,a2,1460 # 100095b4 <.Lanon.d7b031e400ef516f072204d66703097e.7>
10000fc4:	4591                	li	a1,4
10000fc6:	00006097          	auipc	ra,0x6
10000fca:	d68080e7          	jalr	-664(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000fce:	4562                	lw	a0,24(sp)
10000fd0:	4591                	li	a1,4
10000fd2:	862a                	mv	a2,a0
10000fd4:	c432                	sw	a2,8(sp)
                out.matrix[r][c] = sm;
10000fd6:	00b56d63          	bltu	a0,a1,10000ff0 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x152>
10000fda:	a035                	j	10001006 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x168>
10000fdc:	4542                	lw	a0,16(sp)
10000fde:	10009637          	lui	a2,0x10009
10000fe2:	5c460613          	addi	a2,a2,1476 # 100095c4 <.Lanon.d7b031e400ef516f072204d66703097e.8>
10000fe6:	4591                	li	a1,4
10000fe8:	00006097          	auipc	ra,0x6
10000fec:	d46080e7          	jalr	-698(ra) # 10006d2e <core::panicking::panic_bounds_check>
10000ff0:	4532                	lw	a0,12(sp)
10000ff2:	4662                	lw	a2,24(sp)
10000ff4:	5582                	lw	a1,32(sp)
10000ff6:	00459693          	slli	a3,a1,0x4
10000ffa:	180c                	addi	a1,sp,48
10000ffc:	95b6                	add	a1,a1,a3
10000ffe:	060a                	slli	a2,a2,0x2
10001000:	95b2                	add	a1,a1,a2
10001002:	c188                	sw	a0,0(a1)
            for c in 0..other.matrix.len() {
10001004:	bf11                	j	10000f18 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot+0x7a>
10001006:	4522                	lw	a0,8(sp)
                out.matrix[r][c] = sm;
10001008:	10009637          	lui	a2,0x10009
1000100c:	5c460613          	addi	a2,a2,1476 # 100095c4 <.Lanon.d7b031e400ef516f072204d66703097e.8>
10001010:	4591                	li	a1,4
10001012:	00006097          	auipc	ra,0x6
10001016:	d1c080e7          	jalr	-740(ra) # 10006d2e <core::panicking::panic_bounds_check>

1000101a <<shift_test::benchmarks::noprot::matrix::Matrix<T,_,_> as core::cmp::PartialEq>::eq>:
#[derive(Debug, PartialEq)]
1000101a:	1141                	addi	sp,sp,-16
1000101c:	c606                	sw	ra,12(sp)
1000101e:	c22a                	sw	a0,4(sp)
10001020:	c42e                	sw	a1,8(sp)
    matrix: [[T; C]; R],
10001022:	00000097          	auipc	ra,0x0
10001026:	afa080e7          	jalr	-1286(ra) # 10000b1c <core::array::equality::<impl core::cmp::PartialEq<[U; N]> for [T; N]>::eq>
#[derive(Debug, PartialEq)]
1000102a:	40b2                	lw	ra,12(sp)
1000102c:	0141                	addi	sp,sp,16
1000102e:	8082                	ret

10001030 <freertos_rust::task::TaskBuilder::start>:
        self.task_priority = priority;
        self
    }

    /// Start a new task that can't return a value.
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
10001030:	1101                	addi	sp,sp,-32
10001032:	ce06                	sw	ra,28(sp)
10001034:	c42e                	sw	a1,8(sp)
10001036:	85aa                	mv	a1,a0
10001038:	4522                	lw	a0,8(sp)
1000103a:	c62e                	sw	a1,12(sp)
1000103c:	ca2a                	sw	a0,20(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        Task::spawn(
            &self.task_name,
1000103e:	fffff097          	auipc	ra,0xfffff
10001042:	5a8080e7          	jalr	1448(ra) # 100005e6 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001046:	4722                	lw	a4,8(sp)
10001048:	862a                	mv	a2,a0
1000104a:	4532                	lw	a0,12(sp)
1000104c:	c832                	sw	a2,16(sp)
1000104e:	862e                	mv	a2,a1
10001050:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
10001052:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
10001056:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
1000105a:	00000097          	auipc	ra,0x0
1000105e:	00e080e7          	jalr	14(ra) # 10001068 <freertos_rust::task::Task::spawn>
            func,
        )
    }
10001062:	40f2                	lw	ra,28(sp)
10001064:	6105                	addi	sp,sp,32
10001066:	8082                	ret

10001068 <freertos_rust::task::Task::spawn>:
        }

        Ok(Task { task_handle })
    }

    fn spawn<F>(
10001068:	7179                	addi	sp,sp,-48
1000106a:	d606                	sw	ra,44(sp)
1000106c:	cc3a                	sw	a4,24(sp)
1000106e:	ca36                	sw	a3,20(sp)
10001070:	c832                	sw	a2,16(sp)
10001072:	c62e                	sw	a1,12(sp)
10001074:	ce2a                	sw	a0,28(sp)
10001076:	d02e                	sw	a1,32(sp)
10001078:	d232                	sw	a2,36(sp)
1000107a:	02d11423          	sh	a3,40(sp)
1000107e:	02e10523          	sb	a4,42(sp)
10001082:	4501                	li	a0,0
10001084:	4585                	li	a1,1
    #[stable(feature = "rust1", since = "1.0.0")]
    #[must_use]
    #[rustc_diagnostic_item = "box_new"]
    #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
    pub fn new(x: T) -> Self {
        return box_new(x);
10001086:	fffff097          	auipc	ra,0xfffff
1000108a:	392080e7          	jalr	914(ra) # 10000418 <alloc::alloc::exchange_malloc>
1000108e:	46b2                	lw	a3,12(sp)
10001090:	4742                	lw	a4,16(sp)
10001092:	47d2                	lw	a5,20(sp)
10001094:	4862                	lw	a6,24(sp)
10001096:	85aa                	mv	a1,a0
10001098:	4572                	lw	a0,28(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        unsafe {
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
1000109a:	10009637          	lui	a2,0x10009
1000109e:	5d460613          	addi	a2,a2,1492 # 100095d4 <.Lanon.39c86d0d67f9a9897d9abd7a2aebe538.0>
100010a2:	00005097          	auipc	ra,0x5
100010a6:	980080e7          	jalr	-1664(ra) # 10005a22 <freertos_rust::task::Task::spawn_inner>
        }
    }
100010aa:	50b2                	lw	ra,44(sp)
100010ac:	6145                	addi	sp,sp,48
100010ae:	8082                	ret

100010b0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100010b0:	1141                	addi	sp,sp,-16
100010b2:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
100010b4:	ed01                	bnez	a0,100010cc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
100010b6:	a009                	j	100010b8 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100010b8:	10009537          	lui	a0,0x10009
100010bc:	5e450513          	addi	a0,a0,1508 # 100095e4 <.Lanon.1d2d1c9d3b42d4070133505376afeea3.0>
100010c0:	0d200593          	li	a1,210
100010c4:	00006097          	auipc	ra,0x6
100010c8:	c28080e7          	jalr	-984(ra) # 10006cec <core::panicking::panic_nounwind>
            }
100010cc:	0141                	addi	sp,sp,16
100010ce:	8082                	ret

100010d0 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
    #[stable(feature = "fn_once_output", since = "1.12.0")]
    type Output;

    /// Performs the call operation.
    #[unstable(feature = "fn_traits", issue = "29625")]
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output;
100010d0:	1141                	addi	sp,sp,-16
100010d2:	c606                	sw	ra,12(sp)
100010d4:	c22e                	sw	a1,4(sp)
100010d6:	c42a                	sw	a0,8(sp)
100010d8:	4512                	lw	a0,4(sp)
100010da:	00000097          	auipc	ra,0x0
100010de:	7d6080e7          	jalr	2006(ra) # 100018b0 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>
100010e2:	40b2                	lw	ra,12(sp)
100010e4:	0141                	addi	sp,sp,16
100010e6:	8082                	ret

100010e8 <core::ops::function::FnOnce::call_once>:
100010e8:	1141                	addi	sp,sp,-16
100010ea:	c606                	sw	ra,12(sp)
100010ec:	c02e                	sw	a1,0(sp)
100010ee:	c232                	sw	a2,4(sp)
100010f0:	4582                	lw	a1,0(sp)
100010f2:	4612                	lw	a2,4(sp)
100010f4:	00000097          	auipc	ra,0x0
100010f8:	790080e7          	jalr	1936(ra) # 10001884 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
100010fc:	40b2                	lw	ra,12(sp)
100010fe:	0141                	addi	sp,sp,16
10001100:	8082                	ret

10001102 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10001102:	1141                	addi	sp,sp,-16
10001104:	c606                	sw	ra,12(sp)
10001106:	c42a                	sw	a0,8(sp)
10001108:	00005097          	auipc	ra,0x5
1000110c:	d34080e7          	jalr	-716(ra) # 10005e3c <core::ptr::drop_in_place<alloc::string::String>>
10001110:	40b2                	lw	ra,12(sp)
10001112:	0141                	addi	sp,sp,16
10001114:	8082                	ret

10001116 <shift_test::benchmarks::noprot::matrix::dot_product_test>:
}

pub fn dot_product_test() {
10001116:	d8010113          	addi	sp,sp,-640
1000111a:	26112e23          	sw	ra,636(sp)
1000111e:	10009537          	lui	a0,0x10009
10001122:	6b650513          	addi	a0,a0,1718 # 100096b6 <.Lanon.de80d91218125bdb4f57e0c6bb2743bf.0>
10001126:	c82a                	sw	a0,16(sp)
10001128:	26a12223          	sw	a0,612(sp)
1000112c:	45b1                	li	a1,12
1000112e:	cc2e                	sw	a1,24(sp)
10001130:	26b12423          	sw	a1,616(sp)
10001134:	26a12a23          	sw	a0,628(sp)
10001138:	26b12c23          	sw	a1,632(sp)
        puts(string.as_ptr(), string.len());
1000113c:	fffff097          	auipc	ra,0xfffff
10001140:	6dc080e7          	jalr	1756(ra) # 10000818 <core::str::<impl str>::len>
10001144:	85aa                	mv	a1,a0
10001146:	4542                	lw	a0,16(sp)
10001148:	00001097          	auipc	ra,0x1
1000114c:	dc8080e7          	jalr	-568(ra) # 10001f10 <puts>
10001150:	10009537          	lui	a0,0x10009
10001154:	6d750513          	addi	a0,a0,1751 # 100096d7 <.Lanon.de80d91218125bdb4f57e0c6bb2743bf.2>
10001158:	26a12623          	sw	a0,620(sp)
1000115c:	4585                	li	a1,1
1000115e:	ca2e                	sw	a1,20(sp)
10001160:	26b12823          	sw	a1,624(sp)
        puts("\n".as_ptr(), 1);
10001164:	00001097          	auipc	ra,0x1
10001168:	dac080e7          	jalr	-596(ra) # 10001f10 <puts>
1000116c:	45d2                	lw	a1,20(sp)
1000116e:	4562                	lw	a0,24(sp)
    println!("TEST: Matrix");

    let m1 = Matrix::from([[1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12]]);
10001170:	c72e                	sw	a1,140(sp)
10001172:	4589                	li	a1,2
10001174:	c92e                	sw	a1,144(sp)
10001176:	458d                	li	a1,3
10001178:	cb2e                	sw	a1,148(sp)
1000117a:	4591                	li	a1,4
1000117c:	cd2e                	sw	a1,152(sp)
1000117e:	4595                	li	a1,5
10001180:	cf2e                	sw	a1,156(sp)
10001182:	4599                	li	a1,6
10001184:	d12e                	sw	a1,160(sp)
10001186:	459d                	li	a1,7
10001188:	d32e                	sw	a1,164(sp)
1000118a:	45a1                	li	a1,8
1000118c:	d52e                	sw	a1,168(sp)
1000118e:	45a5                	li	a1,9
10001190:	d72e                	sw	a1,172(sp)
10001192:	45a9                	li	a1,10
10001194:	d92e                	sw	a1,176(sp)
10001196:	45ad                	li	a1,11
10001198:	db2e                	sw	a1,180(sp)
1000119a:	dd2a                	sw	a0,184(sp)
1000119c:	455a                	lw	a0,148(sp)
1000119e:	d2aa                	sw	a0,100(sp)
100011a0:	454a                	lw	a0,144(sp)
100011a2:	d0aa                	sw	a0,96(sp)
100011a4:	453a                	lw	a0,140(sp)
100011a6:	ceaa                	sw	a0,92(sp)
100011a8:	550a                	lw	a0,160(sp)
100011aa:	d8aa                	sw	a0,112(sp)
100011ac:	457a                	lw	a0,156(sp)
100011ae:	d6aa                	sw	a0,108(sp)
100011b0:	456a                	lw	a0,152(sp)
100011b2:	d4aa                	sw	a0,104(sp)
100011b4:	553a                	lw	a0,172(sp)
100011b6:	deaa                	sw	a0,124(sp)
100011b8:	552a                	lw	a0,168(sp)
100011ba:	dcaa                	sw	a0,120(sp)
100011bc:	551a                	lw	a0,164(sp)
100011be:	daaa                	sw	a0,116(sp)
100011c0:	556a                	lw	a0,184(sp)
100011c2:	c52a                	sw	a0,136(sp)
100011c4:	555a                	lw	a0,180(sp)
100011c6:	c32a                	sw	a0,132(sp)
100011c8:	554a                	lw	a0,176(sp)
100011ca:	c12a                	sw	a0,128(sp)
100011cc:	1068                	addi	a0,sp,44
100011ce:	ce2a                	sw	a0,28(sp)
100011d0:	08ec                	addi	a1,sp,92
100011d2:	00000097          	auipc	ra,0x0
100011d6:	b60080e7          	jalr	-1184(ra) # 10000d32 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>
100011da:	4535                	li	a0,13
    let m2 = Matrix::from([[13, 14, 15, 16], [17, 18, 19, 20], [21, 22, 23, 24]]);
100011dc:	10a12e23          	sw	a0,284(sp)
100011e0:	4539                	li	a0,14
100011e2:	12a12023          	sw	a0,288(sp)
100011e6:	453d                	li	a0,15
100011e8:	12a12223          	sw	a0,292(sp)
100011ec:	4541                	li	a0,16
100011ee:	12a12423          	sw	a0,296(sp)
100011f2:	4545                	li	a0,17
100011f4:	12a12623          	sw	a0,300(sp)
100011f8:	4549                	li	a0,18
100011fa:	12a12823          	sw	a0,304(sp)
100011fe:	454d                	li	a0,19
10001200:	12a12a23          	sw	a0,308(sp)
10001204:	4551                	li	a0,20
10001206:	12a12c23          	sw	a0,312(sp)
1000120a:	4555                	li	a0,21
1000120c:	12a12e23          	sw	a0,316(sp)
10001210:	4559                	li	a0,22
10001212:	14a12023          	sw	a0,320(sp)
10001216:	455d                	li	a0,23
10001218:	14a12223          	sw	a0,324(sp)
1000121c:	4561                	li	a0,24
1000121e:	14a12423          	sw	a0,328(sp)
10001222:	12812503          	lw	a0,296(sp)
10001226:	ddaa                	sw	a0,248(sp)
10001228:	12412503          	lw	a0,292(sp)
1000122c:	dbaa                	sw	a0,244(sp)
1000122e:	12012503          	lw	a0,288(sp)
10001232:	d9aa                	sw	a0,240(sp)
10001234:	11c12503          	lw	a0,284(sp)
10001238:	d7aa                	sw	a0,236(sp)
1000123a:	13812503          	lw	a0,312(sp)
1000123e:	10a12423          	sw	a0,264(sp)
10001242:	13412503          	lw	a0,308(sp)
10001246:	10a12223          	sw	a0,260(sp)
1000124a:	13012503          	lw	a0,304(sp)
1000124e:	10a12023          	sw	a0,256(sp)
10001252:	12c12503          	lw	a0,300(sp)
10001256:	dfaa                	sw	a0,252(sp)
10001258:	14812503          	lw	a0,328(sp)
1000125c:	10a12c23          	sw	a0,280(sp)
10001260:	14412503          	lw	a0,324(sp)
10001264:	10a12a23          	sw	a0,276(sp)
10001268:	14012503          	lw	a0,320(sp)
1000126c:	10a12823          	sw	a0,272(sp)
10001270:	13c12503          	lw	a0,316(sp)
10001274:	10a12623          	sw	a0,268(sp)
10001278:	1968                	addi	a0,sp,188
1000127a:	d02a                	sw	a0,32(sp)
1000127c:	11ec                	addi	a1,sp,236
1000127e:	00000097          	auipc	ra,0x0
10001282:	aca080e7          	jalr	-1334(ra) # 10000d48 <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>
10001286:	45f2                	lw	a1,28(sp)
10001288:	5602                	lw	a2,32(sp)
1000128a:	02e8                	addi	a0,sp,332
1000128c:	d22a                	sw	a0,36(sp)
    let res = m1.dot(&m2);
1000128e:	00000097          	auipc	ra,0x0
10001292:	c10080e7          	jalr	-1008(ra) # 10000e9e <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::dot>
10001296:	06e00513          	li	a0,110
    // assert_eq!(res, Matrix::from([[58, 64], [139, 154]]));

    bench_assert_eq!(
        res,
        Matrix::from([
            [110, 116, 122, 128],
1000129a:	20a12623          	sw	a0,524(sp)
1000129e:	07400513          	li	a0,116
100012a2:	20a12823          	sw	a0,528(sp)
100012a6:	07a00513          	li	a0,122
100012aa:	20a12a23          	sw	a0,532(sp)
100012ae:	08000513          	li	a0,128
100012b2:	20a12c23          	sw	a0,536(sp)
100012b6:	10700513          	li	a0,263
            [263, 278, 293, 308],
100012ba:	20a12e23          	sw	a0,540(sp)
100012be:	11600513          	li	a0,278
100012c2:	22a12023          	sw	a0,544(sp)
100012c6:	12500513          	li	a0,293
100012ca:	22a12223          	sw	a0,548(sp)
100012ce:	13400513          	li	a0,308
100012d2:	22a12423          	sw	a0,552(sp)
100012d6:	1a000513          	li	a0,416
            [416, 440, 464, 488],
100012da:	22a12623          	sw	a0,556(sp)
100012de:	1b800513          	li	a0,440
100012e2:	22a12823          	sw	a0,560(sp)
100012e6:	1d000513          	li	a0,464
100012ea:	22a12a23          	sw	a0,564(sp)
100012ee:	1e800513          	li	a0,488
100012f2:	22a12c23          	sw	a0,568(sp)
100012f6:	23900513          	li	a0,569
            [569, 602, 635, 668],
100012fa:	22a12e23          	sw	a0,572(sp)
100012fe:	25a00513          	li	a0,602
10001302:	24a12023          	sw	a0,576(sp)
10001306:	27b00513          	li	a0,635
1000130a:	24a12223          	sw	a0,580(sp)
1000130e:	29c00513          	li	a0,668
10001312:	24a12423          	sw	a0,584(sp)
        Matrix::from([
10001316:	21812503          	lw	a0,536(sp)
1000131a:	1ca12c23          	sw	a0,472(sp)
1000131e:	21412503          	lw	a0,532(sp)
10001322:	1ca12a23          	sw	a0,468(sp)
10001326:	21012503          	lw	a0,528(sp)
1000132a:	1ca12823          	sw	a0,464(sp)
1000132e:	20c12503          	lw	a0,524(sp)
10001332:	1ca12623          	sw	a0,460(sp)
10001336:	22812503          	lw	a0,552(sp)
1000133a:	1ea12423          	sw	a0,488(sp)
1000133e:	22412503          	lw	a0,548(sp)
10001342:	1ea12223          	sw	a0,484(sp)
10001346:	22012503          	lw	a0,544(sp)
1000134a:	1ea12023          	sw	a0,480(sp)
1000134e:	21c12503          	lw	a0,540(sp)
10001352:	1ca12e23          	sw	a0,476(sp)
10001356:	23812503          	lw	a0,568(sp)
1000135a:	1ea12c23          	sw	a0,504(sp)
1000135e:	23412503          	lw	a0,564(sp)
10001362:	1ea12a23          	sw	a0,500(sp)
10001366:	23012503          	lw	a0,560(sp)
1000136a:	1ea12823          	sw	a0,496(sp)
1000136e:	22c12503          	lw	a0,556(sp)
10001372:	1ea12623          	sw	a0,492(sp)
10001376:	24812503          	lw	a0,584(sp)
1000137a:	20a12423          	sw	a0,520(sp)
1000137e:	24412503          	lw	a0,580(sp)
10001382:	20a12223          	sw	a0,516(sp)
10001386:	24012503          	lw	a0,576(sp)
1000138a:	20a12023          	sw	a0,512(sp)
1000138e:	23c12503          	lw	a0,572(sp)
10001392:	1ea12e23          	sw	a0,508(sp)
10001396:	0368                	addi	a0,sp,396
10001398:	d42a                	sw	a0,40(sp)
1000139a:	03ec                	addi	a1,sp,460
1000139c:	00000097          	auipc	ra,0x0
100013a0:	980080e7          	jalr	-1664(ra) # 10000d1c <shift_test::benchmarks::noprot::matrix::Matrix<T,_,_>::from>
100013a4:	5512                	lw	a0,36(sp)
100013a6:	55a2                	lw	a1,40(sp)
#[macro_export]
macro_rules! bench_assert_eq {
    ($left:expr, $right:expr) => {
        if $left != $right {
100013a8:	fffff097          	auipc	ra,0xfffff
100013ac:	7b0080e7          	jalr	1968(ra) # 10000b58 <core::cmp::PartialEq::ne>
100013b0:	ed21                	bnez	a0,10001408 <shift_test::benchmarks::noprot::matrix::dot_product_test+0x2f2>
100013b2:	a009                	j	100013b4 <shift_test::benchmarks::noprot::matrix::dot_product_test+0x29e>
100013b4:	10009537          	lui	a0,0x10009
100013b8:	6c250513          	addi	a0,a0,1730 # 100096c2 <.Lanon.de80d91218125bdb4f57e0c6bb2743bf.1>
100013bc:	c62a                	sw	a0,12(sp)
100013be:	24a12623          	sw	a0,588(sp)
100013c2:	45d5                	li	a1,21
100013c4:	24b12823          	sw	a1,592(sp)
100013c8:	24a12e23          	sw	a0,604(sp)
100013cc:	26b12023          	sw	a1,608(sp)
        puts(string.as_ptr(), string.len());
100013d0:	fffff097          	auipc	ra,0xfffff
100013d4:	448080e7          	jalr	1096(ra) # 10000818 <core::str::<impl str>::len>
100013d8:	85aa                	mv	a1,a0
100013da:	4532                	lw	a0,12(sp)
100013dc:	00001097          	auipc	ra,0x1
100013e0:	b34080e7          	jalr	-1228(ra) # 10001f10 <puts>
100013e4:	10009537          	lui	a0,0x10009
100013e8:	6d750513          	addi	a0,a0,1751 # 100096d7 <.Lanon.de80d91218125bdb4f57e0c6bb2743bf.2>
100013ec:	24a12a23          	sw	a0,596(sp)
100013f0:	4585                	li	a1,1
100013f2:	24b12c23          	sw	a1,600(sp)
        puts("\n".as_ptr(), 1);
100013f6:	00001097          	auipc	ra,0x1
100013fa:	b1a080e7          	jalr	-1254(ra) # 10001f10 <puts>
        ])
    );

    println!("TEST: Matrix - PASSED");
}
100013fe:	27c12083          	lw	ra,636(sp)
10001402:	28010113          	addi	sp,sp,640
10001406:	8082                	ret
10001408:	4509                	li	a0,2
            exit(2)
1000140a:	fffff097          	auipc	ra,0xfffff
1000140e:	3f0080e7          	jalr	1008(ra) # 100007fa <shift_test::utils::exit::exit>

10001412 <shift_test::benchmarks::freertos::benchmarks>:
use noprot::*;
#[cfg(not(feature = "no_prot"))]
use prot::*;

#[cfg(feature = "no_prot")]
pub fn benchmarks() {
10001412:	1101                	addi	sp,sp,-32
10001414:	ce06                	sw	ra,28(sp)
10001416:	0068                	addi	a0,sp,12
10001418:	c02a                	sw	a0,0(sp)
    use crate::{benchmarks, utils::exit::exit};

    Task::new().name("Baseline tests").start(|_| {
1000141a:	00004097          	auipc	ra,0x4
1000141e:	5c4080e7          	jalr	1476(ra) # 100059de <freertos_rust::task::Task::new>
10001422:	4502                	lw	a0,0(sp)
10001424:	100095b7          	lui	a1,0x10009
10001428:	6d858593          	addi	a1,a1,1752 # 100096d8 <.Lanon.8318e5718e9164ce12a365f3568a79bb.0>
1000142c:	4639                	li	a2,14
1000142e:	00004097          	auipc	ra,0x4
10001432:	574080e7          	jalr	1396(ra) # 100059a2 <freertos_rust::task::TaskBuilder::name>
10001436:	85aa                	mv	a1,a0
10001438:	0048                	addi	a0,sp,4
1000143a:	00000097          	auipc	ra,0x0
1000143e:	bf6080e7          	jalr	-1034(ra) # 10001030 <freertos_rust::task::TaskBuilder::start>
10001442:	4502                	lw	a0,0(sp)
            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
    });
10001444:	00000097          	auipc	ra,0x0
10001448:	cbe080e7          	jalr	-834(ra) # 10001102 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>
}
1000144c:	40f2                	lw	ra,28(sp)
1000144e:	6105                	addi	sp,sp,32
10001450:	8082                	ret

10001452 <core::intrinsics::write_bytes::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001452:	7139                	addi	sp,sp,-64
10001454:	c42e                	sw	a1,8(sp)
10001456:	c62a                	sw	a0,12(sp)
10001458:	86b2                	mv	a3,a2
1000145a:	c836                	sw	a3,16(sp)
1000145c:	d62a                	sw	a0,44(sp)
1000145e:	d82e                	sw	a1,48(sp)
10001460:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001464:	10009537          	lui	a0,0x10009
10001468:	71050513          	addi	a0,a0,1808 # 10009710 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.1>
1000146c:	dc2a                	sw	a0,56(sp)
1000146e:	0015d513          	srli	a0,a1,0x1
10001472:	55555637          	lui	a2,0x55555
10001476:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
1000147a:	8d71                	and	a0,a0,a2
1000147c:	8d89                	sub	a1,a1,a0
1000147e:	33333537          	lui	a0,0x33333
10001482:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001486:	00c5f533          	and	a0,a1,a2
1000148a:	8189                	srli	a1,a1,0x2
1000148c:	8df1                	and	a1,a1,a2
1000148e:	952e                	add	a0,a0,a1
10001490:	00455593          	srli	a1,a0,0x4
10001494:	952e                	add	a0,a0,a1
10001496:	0f0f15b7          	lui	a1,0xf0f1
1000149a:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
1000149e:	8d6d                	and	a0,a0,a1
100014a0:	010105b7          	lui	a1,0x1010
100014a4:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
100014a8:	02b50533          	mul	a0,a0,a1
100014ac:	8161                	srli	a0,a0,0x18
100014ae:	de2a                	sw	a0,60(sp)
100014b0:	5572                	lw	a0,60(sp)
100014b2:	4585                	li	a1,1
        if !align.is_power_of_two() {
100014b4:	00b51b63          	bne	a0,a1,100014ca <core::intrinsics::write_bytes::precondition_check+0x78>
100014b8:	a009                	j	100014ba <core::intrinsics::write_bytes::precondition_check+0x68>
100014ba:	4532                	lw	a0,12(sp)
100014bc:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100014be:	862a                	mv	a2,a0
100014c0:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
100014c2:	15fd                	addi	a1,a1,-1
100014c4:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100014c6:	cd1d                	beqz	a0,10001504 <core::intrinsics::write_bytes::precondition_check+0xb2>
100014c8:	a091                	j	1000150c <core::intrinsics::write_bytes::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
100014ca:	10009537          	lui	a0,0x10009
100014ce:	71050513          	addi	a0,a0,1808 # 10009710 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.1>
100014d2:	ca2a                	sw	a0,20(sp)
100014d4:	4505                	li	a0,1
100014d6:	cc2a                	sw	a0,24(sp)
100014d8:	10009537          	lui	a0,0x10009
100014dc:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100014e0:	26c50513          	addi	a0,a0,620
100014e4:	4148                	lw	a0,4(a0)
100014e6:	d22e                	sw	a1,36(sp)
100014e8:	d42a                	sw	a0,40(sp)
100014ea:	4511                	li	a0,4
100014ec:	ce2a                	sw	a0,28(sp)
100014ee:	4501                	li	a0,0
100014f0:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100014f2:	1000a5b7          	lui	a1,0x1000a
100014f6:	87458593          	addi	a1,a1,-1932 # 10009874 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.5>
100014fa:	0848                	addi	a0,sp,20
100014fc:	00005097          	auipc	ra,0x5
10001500:	744080e7          	jalr	1860(ra) # 10006c40 <core::panicking::panic_fmt>
10001504:	4542                	lw	a0,16(sp)
10001506:	8905                	andi	a0,a0,1
10001508:	e511                	bnez	a0,10001514 <core::intrinsics::write_bytes::precondition_check+0xc2>
1000150a:	a011                	j	1000150e <core::intrinsics::write_bytes::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
1000150c:	a029                	j	10001516 <core::intrinsics::write_bytes::precondition_check+0xc4>
1000150e:	4512                	lw	a0,4(sp)
10001510:	ed09                	bnez	a0,1000152a <core::intrinsics::write_bytes::precondition_check+0xd8>
10001512:	a011                	j	10001516 <core::intrinsics::write_bytes::precondition_check+0xc4>
10001514:	a819                	j	1000152a <core::intrinsics::write_bytes::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001516:	10009537          	lui	a0,0x10009
1000151a:	71850513          	addi	a0,a0,1816 # 10009718 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.2>
1000151e:	0e400593          	li	a1,228
10001522:	00005097          	auipc	ra,0x5
10001526:	7ca080e7          	jalr	1994(ra) # 10006cec <core::panicking::panic_nounwind>
            }
1000152a:	6121                	addi	sp,sp,64
1000152c:	8082                	ret

1000152e <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000152e:	7135                	addi	sp,sp,-160
10001530:	cf06                	sw	ra,156(sp)
10001532:	ca3a                	sw	a4,20(sp)
10001534:	cc36                	sw	a3,24(sp)
10001536:	ce32                	sw	a2,28(sp)
10001538:	d02e                	sw	a1,32(sp)
1000153a:	d22a                	sw	a0,36(sp)
1000153c:	daaa                	sw	a0,116(sp)
1000153e:	dcae                	sw	a1,120(sp)
10001540:	deb2                	sw	a2,124(sp)
10001542:	c136                	sw	a3,128(sp)
10001544:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001546:	10009537          	lui	a0,0x10009
1000154a:	71050513          	addi	a0,a0,1808 # 10009710 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.1>
1000154e:	c52a                	sw	a0,136(sp)
10001550:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10001552:	e32d                	bnez	a4,100015b4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10001554:	a009                	j	10001556 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10001556:	4562                	lw	a0,24(sp)
10001558:	4585                	li	a1,1
1000155a:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000155e:	d62a                	sw	a0,44(sp)
10001560:	02b14603          	lbu	a2,43(sp)
10001564:	02c109a3          	sb	a2,51(sp)
10001568:	00155613          	srli	a2,a0,0x1
1000156c:	555556b7          	lui	a3,0x55555
10001570:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10001574:	8e75                	and	a2,a2,a3
10001576:	40c50633          	sub	a2,a0,a2
1000157a:	33333537          	lui	a0,0x33333
1000157e:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
10001582:	00d67533          	and	a0,a2,a3
10001586:	8209                	srli	a2,a2,0x2
10001588:	8e75                	and	a2,a2,a3
1000158a:	9532                	add	a0,a0,a2
1000158c:	00455613          	srli	a2,a0,0x4
10001590:	9532                	add	a0,a0,a2
10001592:	0f0f1637          	lui	a2,0xf0f1
10001596:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
1000159a:	8d71                	and	a0,a0,a2
1000159c:	01010637          	lui	a2,0x1010
100015a0:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc93d8>
100015a4:	02c50533          	mul	a0,a0,a2
100015a8:	8161                	srli	a0,a0,0x18
100015aa:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
100015ac:	4566                	lw	a0,88(sp)
100015ae:	06b50563          	beq	a0,a1,10001618 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
100015b2:	a8bd                	j	10001630 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100015b4:	4562                	lw	a0,24(sp)
100015b6:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
100015b8:	0015b593          	seqz	a1,a1
100015bc:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
100015c0:	d62a                	sw	a0,44(sp)
100015c2:	02b14583          	lbu	a1,43(sp)
100015c6:	02b109a3          	sb	a1,51(sp)
100015ca:	00155593          	srli	a1,a0,0x1
100015ce:	55555637          	lui	a2,0x55555
100015d2:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
100015d6:	8df1                	and	a1,a1,a2
100015d8:	40b505b3          	sub	a1,a0,a1
100015dc:	33333537          	lui	a0,0x33333
100015e0:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100015e4:	00c5f533          	and	a0,a1,a2
100015e8:	8189                	srli	a1,a1,0x2
100015ea:	8df1                	and	a1,a1,a2
100015ec:	952e                	add	a0,a0,a1
100015ee:	00455593          	srli	a1,a0,0x4
100015f2:	952e                	add	a0,a0,a1
100015f4:	0f0f15b7          	lui	a1,0xf0f1
100015f8:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
100015fc:	8d6d                	and	a0,a0,a1
100015fe:	010105b7          	lui	a1,0x1010
10001602:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10001606:	02b50533          	mul	a0,a0,a1
1000160a:	8161                	srli	a0,a0,0x18
1000160c:	ccaa                	sw	a0,88(sp)
1000160e:	4566                	lw	a0,88(sp)
10001610:	4585                	li	a1,1
10001612:	04b50f63          	beq	a0,a1,10001670 <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
10001616:	a829                	j	10001630 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10001618:	4562                	lw	a0,24(sp)
1000161a:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000161c:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
1000161e:	157d                	addi	a0,a0,-1
10001620:	caaa                	sw	a0,84(sp)
10001622:	4546                	lw	a0,80(sp)
10001624:	45d6                	lw	a1,84(sp)
10001626:	8d6d                	and	a0,a0,a1
10001628:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
1000162a:	4536                	lw	a0,76(sp)
1000162c:	cd1d                	beqz	a0,1000166a <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
1000162e:	a83d                	j	1000166c <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
10001630:	10009537          	lui	a0,0x10009
10001634:	71050513          	addi	a0,a0,1808 # 10009710 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.1>
10001638:	da2a                	sw	a0,52(sp)
1000163a:	4505                	li	a0,1
1000163c:	dc2a                	sw	a0,56(sp)
1000163e:	10009537          	lui	a0,0x10009
10001642:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10001646:	26c50513          	addi	a0,a0,620
1000164a:	4148                	lw	a0,4(a0)
1000164c:	c2ae                	sw	a1,68(sp)
1000164e:	c4aa                	sw	a0,72(sp)
10001650:	4511                	li	a0,4
10001652:	de2a                	sw	a0,60(sp)
10001654:	4501                	li	a0,0
10001656:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001658:	1000a5b7          	lui	a1,0x1000a
1000165c:	87458593          	addi	a1,a1,-1932 # 10009874 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.5>
10001660:	1848                	addi	a0,sp,52
10001662:	00005097          	auipc	ra,0x5
10001666:	5de080e7          	jalr	1502(ra) # 10006c40 <core::panicking::panic_fmt>
1000166a:	a011                	j	1000166e <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000166c:	a035                	j	10001698 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
1000166e:	a035                	j	1000169a <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001670:	4562                	lw	a0,24(sp)
10001672:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001674:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10001676:	157d                	addi	a0,a0,-1
10001678:	caaa                	sw	a0,84(sp)
1000167a:	4546                	lw	a0,80(sp)
1000167c:	45d6                	lw	a1,84(sp)
1000167e:	8d6d                	and	a0,a0,a1
10001680:	c6aa                	sw	a0,76(sp)
10001682:	4536                	lw	a0,76(sp)
10001684:	f565                	bnez	a0,1000166c <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10001686:	a009                	j	10001688 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10001688:	03314503          	lbu	a0,51(sp)
1000168c:	8905                	andi	a0,a0,1
1000168e:	f165                	bnez	a0,1000166e <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10001690:	a009                	j	10001692 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10001692:	4546                	lw	a0,80(sp)
10001694:	e119                	bnez	a0,1000169a <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001696:	a009                	j	10001698 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10001698:	a0ed                	j	10001782 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
1000169a:	4562                	lw	a0,24(sp)
1000169c:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
1000169e:	c92e                	sw	a1,144(sp)
100016a0:	02b14583          	lbu	a1,43(sp)
100016a4:	c82e                	sw	a1,16(sp)
100016a6:	08b10ba3          	sb	a1,151(sp)
100016aa:	00155593          	srli	a1,a0,0x1
100016ae:	55555637          	lui	a2,0x55555
100016b2:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
100016b6:	8df1                	and	a1,a1,a2
100016b8:	40b505b3          	sub	a1,a0,a1
100016bc:	33333537          	lui	a0,0x33333
100016c0:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100016c4:	00c5f533          	and	a0,a1,a2
100016c8:	8189                	srli	a1,a1,0x2
100016ca:	8df1                	and	a1,a1,a2
100016cc:	952e                	add	a0,a0,a1
100016ce:	00455593          	srli	a1,a0,0x4
100016d2:	952e                	add	a0,a0,a1
100016d4:	0f0f15b7          	lui	a1,0xf0f1
100016d8:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
100016dc:	8d6d                	and	a0,a0,a1
100016de:	010105b7          	lui	a1,0x1010
100016e2:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
100016e6:	02b50533          	mul	a0,a0,a1
100016ea:	8161                	srli	a0,a0,0x18
100016ec:	cd2a                	sw	a0,152(sp)
100016ee:	456a                	lw	a0,152(sp)
100016f0:	4585                	li	a1,1
        if !align.is_power_of_two() {
100016f2:	00b51a63          	bne	a0,a1,10001706 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100016f6:	a009                	j	100016f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100016f8:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100016fa:	85aa                	mv	a1,a0
100016fc:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
100016fe:	45d6                	lw	a1,84(sp)
10001700:	8d6d                	and	a0,a0,a1
10001702:	cd1d                	beqz	a0,10001740 <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10001704:	a091                	j	10001748 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10001706:	10009537          	lui	a0,0x10009
1000170a:	71050513          	addi	a0,a0,1808 # 10009710 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.1>
1000170e:	ceaa                	sw	a0,92(sp)
10001710:	4505                	li	a0,1
10001712:	d0aa                	sw	a0,96(sp)
10001714:	10009537          	lui	a0,0x10009
10001718:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
1000171c:	26c50513          	addi	a0,a0,620
10001720:	4148                	lw	a0,4(a0)
10001722:	d6ae                	sw	a1,108(sp)
10001724:	d8aa                	sw	a0,112(sp)
10001726:	4511                	li	a0,4
10001728:	d2aa                	sw	a0,100(sp)
1000172a:	4501                	li	a0,0
1000172c:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000172e:	1000a5b7          	lui	a1,0x1000a
10001732:	87458593          	addi	a1,a1,-1932 # 10009874 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.5>
10001736:	08e8                	addi	a0,sp,92
10001738:	00005097          	auipc	ra,0x5
1000173c:	508080e7          	jalr	1288(ra) # 10006c40 <core::panicking::panic_fmt>
10001740:	4542                	lw	a0,16(sp)
10001742:	8905                	andi	a0,a0,1
10001744:	e511                	bnez	a0,10001750 <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10001746:	a011                	j	1000174a <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10001748:	a029                	j	10001752 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
1000174a:	4532                	lw	a0,12(sp)
1000174c:	e501                	bnez	a0,10001754 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
1000174e:	a011                	j	10001752 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10001750:	a011                	j	10001754 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10001752:	a805                	j	10001782 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10001754:	46d2                	lw	a3,20(sp)
10001756:	4672                	lw	a2,28(sp)
10001758:	5582                	lw	a1,32(sp)
1000175a:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
1000175c:	fffff097          	auipc	ra,0xfffff
10001760:	f56080e7          	jalr	-170(ra) # 100006b2 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10001764:	ed01                	bnez	a0,1000177c <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10001766:	a009                	j	10001768 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001768:	1000a537          	lui	a0,0x1000a
1000176c:	88450513          	addi	a0,a0,-1916 # 10009884 <.Lanon.33e537dbaf4aecdfee2be98cbb9f035d.6>
10001770:	11b00593          	li	a1,283
10001774:	00005097          	auipc	ra,0x5
10001778:	578080e7          	jalr	1400(ra) # 10006cec <core::panicking::panic_nounwind>
            }
1000177c:	40fa                	lw	ra,156(sp)
1000177e:	610d                	addi	sp,sp,160
10001780:	8082                	ret
10001782:	b7dd                	j	10001768 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10001784 <core::num::<impl usize>::unchecked_add::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001784:	1141                	addi	sp,sp,-16
10001786:	c22e                	sw	a1,4(sp)
10001788:	85aa                	mv	a1,a0
1000178a:	4512                	lw	a0,4(sp)
1000178c:	c42e                	sw	a1,8(sp)
1000178e:	c62a                	sw	a0,12(sp)
            let (a, b) = intrinsics::add_with_overflow(self as $ActualT, rhs as $ActualT);
10001790:	952e                	add	a0,a0,a1
                ) => !lhs.overflowing_add(rhs).1,
10001792:	00b56563          	bltu	a0,a1,1000179c <core::num::<impl usize>::unchecked_add::precondition_check+0x18>
10001796:	a009                	j	10001798 <core::num::<impl usize>::unchecked_add::precondition_check+0x14>
            }
10001798:	0141                	addi	sp,sp,16
1000179a:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000179c:	1000a537          	lui	a0,0x1000a
100017a0:	99f50513          	addi	a0,a0,-1633 # 1000999f <.Lanon.7466fb7a90a636e4eecb0835ea99d6b9.0>
100017a4:	0ba00593          	li	a1,186
100017a8:	00005097          	auipc	ra,0x5
100017ac:	544080e7          	jalr	1348(ra) # 10006cec <core::panicking::panic_nounwind>

100017b0 <shift_test::checkpoint::return_to_checkpoint>:
    pub ret_addr: u32,
}

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
100017b0:	715d                	addi	sp,sp,-80
100017b2:	c686                	sw	ra,76(sp)
100017b4:	c82e                	sw	a1,16(sp)
100017b6:	c62a                	sw	a0,12(sp)
100017b8:	ce2a                	sw	a0,28(sp)
100017ba:	d02e                	sw	a1,32(sp)
100017bc:	1000a537          	lui	a0,0x1000a
100017c0:	a5950513          	addi	a0,a0,-1447 # 10009a59 <.Lanon.c90978b1200a45b4a5d0e302e3306dfa.0>
100017c4:	c42a                	sw	a0,8(sp)
100017c6:	de2a                	sw	a0,60(sp)
100017c8:	45d9                	li	a1,22
100017ca:	c0ae                	sw	a1,64(sp)
100017cc:	c2aa                	sw	a0,68(sp)
100017ce:	c4ae                	sw	a1,72(sp)
}

#[inline(always)]
pub fn _print(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
100017d0:	fffff097          	auipc	ra,0xfffff
100017d4:	048080e7          	jalr	72(ra) # 10000818 <core::str::<impl str>::len>
100017d8:	85aa                	mv	a1,a0
100017da:	4522                	lw	a0,8(sp)
100017dc:	00000097          	auipc	ra,0x0
100017e0:	734080e7          	jalr	1844(ra) # 10001f10 <puts>
100017e4:	45c2                	lw	a1,16(sp)
100017e6:	4532                	lw	a0,12(sp)
100017e8:	d22a                	sw	a0,36(sp)
100017ea:	d42e                	sw	a1,40(sp)
100017ec:	da2a                	sw	a0,52(sp)
100017ee:	dc2e                	sw	a1,56(sp)
        puts(string.as_ptr(), string.len());
100017f0:	fffff097          	auipc	ra,0xfffff
100017f4:	028080e7          	jalr	40(ra) # 10000818 <core::str::<impl str>::len>
100017f8:	85aa                	mv	a1,a0
100017fa:	4532                	lw	a0,12(sp)
100017fc:	00000097          	auipc	ra,0x0
10001800:	714080e7          	jalr	1812(ra) # 10001f10 <puts>
10001804:	1000a537          	lui	a0,0x1000a
10001808:	aa450513          	addi	a0,a0,-1372 # 10009aa4 <.Lanon.c90978b1200a45b4a5d0e302e3306dfa.5>
1000180c:	d62a                	sw	a0,44(sp)
1000180e:	4585                	li	a1,1
10001810:	d82e                	sw	a1,48(sp)
        puts("\n".as_ptr(), 1);
10001812:	00000097          	auipc	ra,0x0
10001816:	6fe080e7          	jalr	1790(ra) # 10001f10 <puts>
    println!("Return to checkpoint: ", error);
    unsafe {
        freertos_rs_enter_critical();
1000181a:	00003097          	auipc	ra,0x3
1000181e:	492080e7          	jalr	1170(ra) # 10004cac <freertos_rs_enter_critical>
10001822:	4532                	lw	a0,12(sp)
10001824:	45c2                	lw	a1,16(sp)

        ERROR = Some(error);
10001826:	ca2a                	sw	a0,20(sp)
10001828:	cc2e                	sw	a1,24(sp)
1000182a:	1000c537          	lui	a0,0x1000c
1000182e:	48050513          	addi	a0,a0,1152 # 1000c480 <shift_test::checkpoint::ERROR>
10001832:	c10d                	beqz	a0,10001854 <shift_test::checkpoint::return_to_checkpoint+0xa4>
10001834:	a009                	j	10001836 <shift_test::checkpoint::return_to_checkpoint+0x86>
10001836:	4652                	lw	a2,20(sp)
10001838:	4562                	lw	a0,24(sp)
1000183a:	1000c5b7          	lui	a1,0x1000c
1000183e:	48c5a023          	sw	a2,1152(a1) # 1000c480 <shift_test::checkpoint::ERROR>
10001842:	48058593          	addi	a1,a1,1152
10001846:	c1c8                	sw	a0,4(a1)

        asm!(
            "jr {addr}",
            addr = in(reg) CHECKPOINT.ret_addr,
10001848:	1000c537          	lui	a0,0x1000c
1000184c:	3ec50513          	addi	a0,a0,1004 # 1000c3ec <CHECKPOINT>
10001850:	e911                	bnez	a0,10001864 <shift_test::checkpoint::return_to_checkpoint+0xb4>
10001852:	a00d                	j	10001874 <shift_test::checkpoint::return_to_checkpoint+0xc4>
        ERROR = Some(error);
10001854:	1000a537          	lui	a0,0x1000a
10001858:	a8450513          	addi	a0,a0,-1404 # 10009a84 <.Lanon.c90978b1200a45b4a5d0e302e3306dfa.2>
1000185c:	00005097          	auipc	ra,0x5
10001860:	52c080e7          	jalr	1324(ra) # 10006d88 <core::panicking::panic_null_pointer_dereference>
            addr = in(reg) CHECKPOINT.ret_addr,
10001864:	1000c537          	lui	a0,0x1000c
10001868:	3ec50513          	addi	a0,a0,1004 # 1000c3ec <CHECKPOINT>
1000186c:	08452503          	lw	a0,132(a0)
        asm!(
10001870:	8502                	jr	a0
10001872:	0000                	unimp
            addr = in(reg) CHECKPOINT.ret_addr,
10001874:	1000a537          	lui	a0,0x1000a
10001878:	a9450513          	addi	a0,a0,-1388 # 10009a94 <.Lanon.c90978b1200a45b4a5d0e302e3306dfa.3>
1000187c:	00005097          	auipc	ra,0x5
10001880:	50c080e7          	jalr	1292(ra) # 10006d88 <core::panicking::panic_null_pointer_dereference>

10001884 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ToOwned for str {
    type Owned = String;

    #[inline]
    fn to_owned(&self) -> String {
10001884:	7179                	addi	sp,sp,-48
10001886:	d606                	sw	ra,44(sp)
10001888:	c42a                	sw	a0,8(sp)
1000188a:	cc2e                	sw	a1,24(sp)
1000188c:	ce32                	sw	a2,28(sp)
    #[must_use]
    #[inline(always)]
    #[allow(unused_attributes)]
    pub const fn as_bytes(&self) -> &[u8] {
        // SAFETY: const sound because we transmute two types with the same layout
        unsafe { mem::transmute(self) }
1000188e:	d22e                	sw	a1,36(sp)
10001890:	d432                	sw	a2,40(sp)
10001892:	0068                	addi	a0,sp,12

    #[cfg(not(no_global_oom_handling))]
    #[allow(missing_docs)]
    #[inline]
    pub fn to_vec<T: ConvertVec, A: Allocator>(s: &[T], alloc: A) -> Vec<T, A> {
        T::to_vec(s, alloc)
10001894:	00004097          	auipc	ra,0x4
10001898:	632080e7          	jalr	1586(ra) # 10005ec6 <<T as alloc::slice::hack::ConvertVec>::to_vec>
1000189c:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
1000189e:	4552                	lw	a0,20(sp)
100018a0:	c588                	sw	a0,8(a1)
100018a2:	4542                	lw	a0,16(sp)
100018a4:	c1c8                	sw	a0,4(a1)
100018a6:	4532                	lw	a0,12(sp)
100018a8:	c188                	sw	a0,0(a1)
        unsafe { String::from_utf8_unchecked(self.as_bytes().to_owned()) }
    }
100018aa:	50b2                	lw	ra,44(sp)
100018ac:	6145                	addi	sp,sp,48
100018ae:	8082                	ret

100018b0 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>:
    Task::new().name("Baseline tests").start(|_| {
100018b0:	7155                	addi	sp,sp,-208
100018b2:	c786                	sw	ra,204(sp)
100018b4:	daaa                	sw	a0,116(sp)
100018b6:	1000a537          	lui	a0,0x1000a
100018ba:	aa550513          	addi	a0,a0,-1371 # 10009aa5 <.Lanon.a2e2bf8bcba8e60d7aa0cf0b4b4b4a94.0>
100018be:	c02a                	sw	a0,0(sp)
100018c0:	db2a                	sw	a0,180(sp)
100018c2:	45d1                	li	a1,20
100018c4:	dd2e                	sw	a1,184(sp)
100018c6:	c3aa                	sw	a0,196(sp)
100018c8:	c5ae                	sw	a1,200(sp)
        puts(string.as_ptr(), string.len());
100018ca:	fffff097          	auipc	ra,0xfffff
100018ce:	f4e080e7          	jalr	-178(ra) # 10000818 <core::str::<impl str>::len>
100018d2:	85aa                	mv	a1,a0
100018d4:	4502                	lw	a0,0(sp)
100018d6:	00000097          	auipc	ra,0x0
100018da:	63a080e7          	jalr	1594(ra) # 10001f10 <puts>
100018de:	1000a537          	lui	a0,0x1000a
100018e2:	ad050513          	addi	a0,a0,-1328 # 10009ad0 <.Lanon.a2e2bf8bcba8e60d7aa0cf0b4b4b4a94.4>
100018e6:	d22a                	sw	a0,36(sp)
100018e8:	df2a                	sw	a0,188(sp)
100018ea:	4585                	li	a1,1
100018ec:	d02e                	sw	a1,32(sp)
100018ee:	c1ae                	sw	a1,192(sp)
        puts("\n".as_ptr(), 1);
100018f0:	00000097          	auipc	ra,0x0
100018f4:	620080e7          	jalr	1568(ra) # 10001f10 <puts>
            let start = utils::time::cycles();
100018f8:	fffff097          	auipc	ra,0xfffff
100018fc:	e5a080e7          	jalr	-422(ra) # 10000752 <shift_test::utils::time::cycles>
10001900:	c42a                	sw	a0,8(sp)
10001902:	c22e                	sw	a1,4(sp)
10001904:	deae                	sw	a1,124(sp)
10001906:	dcaa                	sw	a0,120(sp)
            matrix::dot_product_test();
10001908:	00000097          	auipc	ra,0x0
1000190c:	80e080e7          	jalr	-2034(ra) # 10001116 <shift_test::benchmarks::noprot::matrix::dot_product_test>
            let diff = utils::time::cycles() - start;
10001910:	fffff097          	auipc	ra,0xfffff
10001914:	e42080e7          	jalr	-446(ra) # 10000752 <shift_test::utils::time::cycles>
10001918:	4712                	lw	a4,4(sp)
1000191a:	4622                	lw	a2,8(sp)
1000191c:	c62a                	sw	a0,12(sp)
1000191e:	852e                	mv	a0,a1
10001920:	45b2                	lw	a1,12(sp)
10001922:	00c5b6b3          	sltu	a3,a1,a2
10001926:	8d19                	sub	a0,a0,a4
10001928:	8d15                	sub	a0,a0,a3
1000192a:	8d91                	sub	a1,a1,a2
1000192c:	d42e                	sw	a1,40(sp)
1000192e:	d62a                	sw	a0,44(sp)
10001930:	10a8                	addi	a0,sp,104
10001932:	102c                	addi	a1,sp,40
            println!(&format!("Cycles: {}", diff));
10001934:	fffff097          	auipc	ra,0xfffff
10001938:	a70080e7          	jalr	-1424(ra) # 100003a4 <core::fmt::rt::Argument::new_display>
1000193c:	5536                	lw	a0,108(sp)
1000193e:	d2aa                	sw	a0,100(sp)
10001940:	5526                	lw	a0,104(sp)
10001942:	d0aa                	sw	a0,96(sp)
10001944:	1000a5b7          	lui	a1,0x1000a
10001948:	abc58593          	addi	a1,a1,-1348 # 10009abc <.Lanon.a2e2bf8bcba8e60d7aa0cf0b4b4b4a94.2>
1000194c:	00a8                	addi	a0,sp,72
1000194e:	c82a                	sw	a0,16(sp)
10001950:	1090                	addi	a2,sp,96
10001952:	00004097          	auipc	ra,0x4
10001956:	440080e7          	jalr	1088(ra) # 10005d92 <core::fmt::Arguments::new_v1>
1000195a:	45c2                	lw	a1,16(sp)
1000195c:	1868                	addi	a0,sp,60
1000195e:	fffff097          	auipc	ra,0xfffff
10001962:	c9c080e7          	jalr	-868(ra) # 100005fa <alloc::fmt::format>
///   ```
#[unstable(feature = "hint_must_use", issue = "94745")]
#[must_use] // <-- :)
#[inline(always)]
pub const fn must_use<T>(value: T) -> T {
    value
10001966:	4516                	lw	a0,68(sp)
10001968:	dc2a                	sw	a0,56(sp)
1000196a:	4506                	lw	a0,64(sp)
1000196c:	da2a                	sw	a0,52(sp)
1000196e:	5572                	lw	a0,60(sp)
10001970:	d82a                	sw	a0,48(sp)
10001972:	1808                	addi	a0,sp,48
10001974:	cc2a                	sw	a0,24(sp)
10001976:	fffff097          	auipc	ra,0xfffff
1000197a:	c70080e7          	jalr	-912(ra) # 100005e6 <<alloc::string::String as core::ops::deref::Deref>::deref>
1000197e:	ca2a                	sw	a0,20(sp)
10001980:	cf2a                	sw	a0,156(sp)
10001982:	d12e                	sw	a1,160(sp)
10001984:	d72a                	sw	a0,172(sp)
10001986:	d92e                	sw	a1,176(sp)
        puts(string.as_ptr(), string.len());
10001988:	fffff097          	auipc	ra,0xfffff
1000198c:	e90080e7          	jalr	-368(ra) # 10000818 <core::str::<impl str>::len>
10001990:	85aa                	mv	a1,a0
10001992:	4552                	lw	a0,20(sp)
10001994:	00000097          	auipc	ra,0x0
10001998:	57c080e7          	jalr	1404(ra) # 10001f10 <puts>
1000199c:	5582                	lw	a1,32(sp)
1000199e:	5512                	lw	a0,36(sp)
100019a0:	d32a                	sw	a0,164(sp)
100019a2:	d52e                	sw	a1,168(sp)
        puts("\n".as_ptr(), 1);
100019a4:	00000097          	auipc	ra,0x0
100019a8:	56c080e7          	jalr	1388(ra) # 10001f10 <puts>
100019ac:	4562                	lw	a0,24(sp)
    ($last:expr) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_println};

            _println($last);
100019ae:	00004097          	auipc	ra,0x4
100019b2:	48e080e7          	jalr	1166(ra) # 10005e3c <core::ptr::drop_in_place<alloc::string::String>>
100019b6:	1000a537          	lui	a0,0x1000a
100019ba:	ac450513          	addi	a0,a0,-1340 # 10009ac4 <.Lanon.a2e2bf8bcba8e60d7aa0cf0b4b4b4a94.3>
100019be:	ce2a                	sw	a0,28(sp)
100019c0:	c32a                	sw	a0,132(sp)
100019c2:	45b1                	li	a1,12
100019c4:	c52e                	sw	a1,136(sp)
100019c6:	cb2a                	sw	a0,148(sp)
100019c8:	cd2e                	sw	a1,152(sp)
        puts(string.as_ptr(), string.len());
100019ca:	fffff097          	auipc	ra,0xfffff
100019ce:	e4e080e7          	jalr	-434(ra) # 10000818 <core::str::<impl str>::len>
100019d2:	85aa                	mv	a1,a0
100019d4:	4572                	lw	a0,28(sp)
100019d6:	00000097          	auipc	ra,0x0
100019da:	53a080e7          	jalr	1338(ra) # 10001f10 <puts>
100019de:	5582                	lw	a1,32(sp)
100019e0:	5512                	lw	a0,36(sp)
100019e2:	c72a                	sw	a0,140(sp)
100019e4:	c92e                	sw	a1,144(sp)
        puts("\n".as_ptr(), 1);
100019e6:	00000097          	auipc	ra,0x0
100019ea:	52a080e7          	jalr	1322(ra) # 10001f10 <puts>
100019ee:	4501                	li	a0,0
        exit(0);
100019f0:	fffff097          	auipc	ra,0xfffff
100019f4:	e0a080e7          	jalr	-502(ra) # 100007fa <shift_test::utils::exit::exit>

100019f8 <core::alloc::layout::Layout::from_size_align_unchecked>:
    pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Self {
100019f8:	1101                	addi	sp,sp,-32
100019fa:	ce06                	sw	ra,28(sp)
100019fc:	c62e                	sw	a1,12(sp)
100019fe:	c82a                	sw	a0,16(sp)
10001a00:	ca2a                	sw	a0,20(sp)
10001a02:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
10001a04:	a009                	j	10001a06 <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
10001a06:	45b2                	lw	a1,12(sp)
10001a08:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10001a0a:	00000097          	auipc	ra,0x0
10001a0e:	014080e7          	jalr	20(ra) # 10001a1e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10001a12:	a009                	j	10001a14 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
10001a14:	45c2                	lw	a1,16(sp)
10001a16:	4532                	lw	a0,12(sp)
    }
10001a18:	40f2                	lw	ra,28(sp)
10001a1a:	6105                	addi	sp,sp,32
10001a1c:	8082                	ret

10001a1e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001a1e:	1141                	addi	sp,sp,-16
10001a20:	c606                	sw	ra,12(sp)
10001a22:	c22a                	sw	a0,4(sp)
10001a24:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10001a26:	00007097          	auipc	ra,0x7
10001a2a:	bac080e7          	jalr	-1108(ra) # 100085d2 <core::alloc::layout::Layout::is_size_align_valid>
10001a2e:	ed01                	bnez	a0,10001a46 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10001a30:	a009                	j	10001a32 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001a32:	1000a537          	lui	a0,0x1000a
10001a36:	ad150513          	addi	a0,a0,-1327 # 10009ad1 <.Lanon.503e9d50c6a589bc13f4e59b0e0ea49a.0>
10001a3a:	11900593          	li	a1,281
10001a3e:	00005097          	auipc	ra,0x5
10001a42:	2ae080e7          	jalr	686(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10001a46:	40b2                	lw	ra,12(sp)
10001a48:	0141                	addi	sp,sp,16
10001a4a:	8082                	ret

10001a4c <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001a4c:	7139                	addi	sp,sp,-64
10001a4e:	c42e                	sw	a1,8(sp)
10001a50:	c62a                	sw	a0,12(sp)
10001a52:	86b2                	mv	a3,a2
10001a54:	c836                	sw	a3,16(sp)
10001a56:	d62a                	sw	a0,44(sp)
10001a58:	d82e                	sw	a1,48(sp)
10001a5a:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001a5e:	1000a537          	lui	a0,0x1000a
10001a62:	c1450513          	addi	a0,a0,-1004 # 10009c14 <.Lanon.c55b2713c317adddfbda7f5b05c7fa32.1>
10001a66:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
10001a68:	0015d513          	srli	a0,a1,0x1
10001a6c:	55555637          	lui	a2,0x55555
10001a70:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001a74:	8d71                	and	a0,a0,a2
10001a76:	8d89                	sub	a1,a1,a0
10001a78:	33333537          	lui	a0,0x33333
10001a7c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001a80:	00c5f533          	and	a0,a1,a2
10001a84:	8189                	srli	a1,a1,0x2
10001a86:	8df1                	and	a1,a1,a2
10001a88:	952e                	add	a0,a0,a1
10001a8a:	00455593          	srli	a1,a0,0x4
10001a8e:	952e                	add	a0,a0,a1
10001a90:	0f0f15b7          	lui	a1,0xf0f1
10001a94:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10001a98:	8d6d                	and	a0,a0,a1
10001a9a:	010105b7          	lui	a1,0x1010
10001a9e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10001aa2:	02b50533          	mul	a0,a0,a1
10001aa6:	8161                	srli	a0,a0,0x18
10001aa8:	de2a                	sw	a0,60(sp)
10001aaa:	5572                	lw	a0,60(sp)
10001aac:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001aae:	00b51b63          	bne	a0,a1,10001ac4 <core::ptr::read_volatile::precondition_check+0x78>
10001ab2:	a009                	j	10001ab4 <core::ptr::read_volatile::precondition_check+0x68>
10001ab4:	4532                	lw	a0,12(sp)
10001ab6:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001ab8:	862a                	mv	a2,a0
10001aba:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10001abc:	15fd                	addi	a1,a1,-1
10001abe:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001ac0:	cd1d                	beqz	a0,10001afe <core::ptr::read_volatile::precondition_check+0xb2>
10001ac2:	a091                	j	10001b06 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10001ac4:	1000a537          	lui	a0,0x1000a
10001ac8:	c1450513          	addi	a0,a0,-1004 # 10009c14 <.Lanon.c55b2713c317adddfbda7f5b05c7fa32.1>
10001acc:	ca2a                	sw	a0,20(sp)
10001ace:	4505                	li	a0,1
10001ad0:	cc2a                	sw	a0,24(sp)
10001ad2:	10009537          	lui	a0,0x10009
10001ad6:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10001ada:	26c50513          	addi	a0,a0,620
10001ade:	4148                	lw	a0,4(a0)
10001ae0:	d22e                	sw	a1,36(sp)
10001ae2:	d42a                	sw	a0,40(sp)
10001ae4:	4511                	li	a0,4
10001ae6:	ce2a                	sw	a0,28(sp)
10001ae8:	4501                	li	a0,0
10001aea:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001aec:	1000a5b7          	lui	a1,0x1000a
10001af0:	d7858593          	addi	a1,a1,-648 # 10009d78 <.Lanon.c55b2713c317adddfbda7f5b05c7fa32.5>
10001af4:	0848                	addi	a0,sp,20
10001af6:	00005097          	auipc	ra,0x5
10001afa:	14a080e7          	jalr	330(ra) # 10006c40 <core::panicking::panic_fmt>
10001afe:	4542                	lw	a0,16(sp)
10001b00:	8905                	andi	a0,a0,1
10001b02:	e511                	bnez	a0,10001b0e <core::ptr::read_volatile::precondition_check+0xc2>
10001b04:	a011                	j	10001b08 <core::ptr::read_volatile::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10001b06:	a029                	j	10001b10 <core::ptr::read_volatile::precondition_check+0xc4>
10001b08:	4512                	lw	a0,4(sp)
10001b0a:	ed09                	bnez	a0,10001b24 <core::ptr::read_volatile::precondition_check+0xd8>
10001b0c:	a011                	j	10001b10 <core::ptr::read_volatile::precondition_check+0xc4>
10001b0e:	a819                	j	10001b24 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001b10:	1000a537          	lui	a0,0x1000a
10001b14:	c1c50513          	addi	a0,a0,-996 # 10009c1c <.Lanon.c55b2713c317adddfbda7f5b05c7fa32.2>
10001b18:	0e300593          	li	a1,227
10001b1c:	00005097          	auipc	ra,0x5
10001b20:	1d0080e7          	jalr	464(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10001b24:	6121                	addi	sp,sp,64
10001b26:	8082                	ret

10001b28 <<usize as core::iter::range::Step>::forward_unchecked>:
        unsafe fn forward_unchecked(start: Self, n: usize) -> Self {
10001b28:	1101                	addi	sp,sp,-32
10001b2a:	ce06                	sw	ra,28(sp)
10001b2c:	c62e                	sw	a1,12(sp)
10001b2e:	c82a                	sw	a0,16(sp)
10001b30:	ca2a                	sw	a0,20(sp)
10001b32:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
10001b34:	a009                	j	10001b36 <<usize as core::iter::range::Step>::forward_unchecked+0xe>
10001b36:	45b2                	lw	a1,12(sp)
10001b38:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10001b3a:	00000097          	auipc	ra,0x0
10001b3e:	c4a080e7          	jalr	-950(ra) # 10001784 <core::num::<impl usize>::unchecked_add::precondition_check>
10001b42:	a009                	j	10001b44 <<usize as core::iter::range::Step>::forward_unchecked+0x1c>
10001b44:	4542                	lw	a0,16(sp)
10001b46:	45b2                	lw	a1,12(sp)
                intrinsics::unchecked_add(self, rhs)
10001b48:	952e                	add	a0,a0,a1
        }
10001b4a:	40f2                	lw	ra,28(sp)
10001b4c:	6105                	addi	sp,sp,32
10001b4e:	8082                	ret

10001b50 <__rust_alloc_error_handler>:
10001b50:	00005317          	auipc	t1,0x5
10001b54:	8bc30067          	jr	-1860(t1) # 1000640c <__rdl_oom>

10001b58 <pxPortInitialiseStack>:
 * [chip specific registers go here]
 * mstatus
 * pxCode
 */
pxPortInitialiseStack:
    addi a0, a0, -portWORD_SIZE         /* Space for critical nesting count. */
10001b58:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Critical nesting count starts at 0 for every task. */
10001b5a:	00052023          	sw	zero,0(a0)

#ifdef __riscv_32e
    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x10-x15. */
#else
    addi a0, a0, -(22 * portWORD_SIZE)  /* Space for registers x10-x31. */
10001b5e:	fa850513          	addi	a0,a0,-88
#endif
    store_x a2, 0(a0)                   /* Task parameters (pvParameters parameter) goes into register x10/a0 on the stack. */
10001b62:	c110                	sw	a2,0(a0)

    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x5-x9 + taskReturnAddress (register x1). */
10001b64:	1521                	addi	a0,a0,-24
    load_x t0, xTaskReturnAddress
10001b66:	0001e297          	auipc	t0,0x1e
10001b6a:	6f62a283          	lw	t0,1782(t0) # 1002025c <xTaskReturnAddress>
    store_x t0, 0(a0)                   /* Return address onto the stack. */
10001b6e:	00552023          	sw	t0,0(a0)

    addi t0, x0, portasmADDITIONAL_CONTEXT_SIZE /* The number of chip specific additional registers. */
10001b72:	4281                	li	t0,0

10001b74 <chip_specific_stack_frame>:
chip_specific_stack_frame:              /* First add any chip specific registers to the stack frame being created. */
    beq t0, x0, 1f                      /* No more chip specific registers to save. */
10001b74:	00028763          	beqz	t0,10001b82 <.L1^B1>
    addi a0, a0, -portWORD_SIZE         /* Make space for chip specific register. */
10001b78:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Give the chip specific register an initial value of zero. */
10001b7a:	00052023          	sw	zero,0(a0)
    addi t0, t0, -1                     /* Decrement the count of chip specific registers remaining. */
10001b7e:	12fd                	addi	t0,t0,-1
    j chip_specific_stack_frame         /* Until no more chip specific registers. */
10001b80:	bfd5                	j	10001b74 <chip_specific_stack_frame>

10001b82 <.L1^B1>:
1:
    csrr t0, mstatus                    /* Obtain current mstatus value. */
10001b82:	300022f3          	csrr	t0,mstatus
    andi t0, t0, ~0x8                   /* Ensure interrupts are disabled when the stack is restored within an ISR.  Required when a task is created after the scheduler has been started, otherwise interrupts would be disabled anyway. */
10001b86:	ff72f293          	andi	t0,t0,-9
    addi t1, x0, 0x188                  /* Generate the value 0x1880, which are the MPIE=1 and MPP=M_Mode in mstatus. */
10001b8a:	18800313          	li	t1,392
    slli t1, t1, 4
10001b8e:	0312                	slli	t1,t1,0x4
    or t0, t0, t1                       /* Set MPIE and MPP bits in mstatus value. */
10001b90:	0062e2b3          	or	t0,t0,t1
    and t0, t0, t1
    li t1, MSTATUS_VS_CLEAN
    or t0, t0, t1
#endif

    addi a0, a0, -portWORD_SIZE
10001b94:	1571                	addi	a0,a0,-4
    store_x t0, 0(a0)                   /* mstatus onto the stack. */
10001b96:	00552023          	sw	t0,0(a0)

    addi a0, a0, -portWORD_SIZE
10001b9a:	1571                	addi	a0,a0,-4
    store_x a1, 0(a0)                   /* mret value (pxCode parameter) onto the stack. */
10001b9c:	c10c                	sw	a1,0(a0)
    ret
10001b9e:	8082                	ret

10001ba0 <xPortStartFirstTask>:
/*-----------------------------------------------------------*/

xPortStartFirstTask:
    load_x  sp, pxCurrentTCB            /* Load pxCurrentTCB. */
10001ba0:	0001a117          	auipc	sp,0x1a
10001ba4:	50812103          	lw	sp,1288(sp) # 1001c0a8 <pxCurrentTCB>
    load_x  sp, 0( sp )                 /* Read sp from first TCB member. */
10001ba8:	4102                	lw	sp,0(sp)

    load_x  x1, 0( sp ) /* Note for starting the scheduler the exception return address is used as the function return address. */
10001baa:	4082                	lw	ra,0(sp)

    load_x  x5, 1 * portWORD_SIZE( sp ) /* Initial mstatus into x5 (t0). */
10001bac:	4292                	lw	t0,4(sp)
    addi    x5, x5, 0x08                /* Set MIE bit so the first task starts with interrupts enabled - required as returns with ret not eret. */
10001bae:	02a1                	addi	t0,t0,8
    csrw    mstatus, x5                 /* Interrupts enabled from here! */
10001bb0:	30029073          	csrw	mstatus,t0

    portasmRESTORE_ADDITIONAL_REGISTERS /* Defined in freertos_risc_v_chip_specific_extensions.h to restore any registers unique to the RISC-V implementation. */

    load_x  x7,  5  * portWORD_SIZE( sp )   /* t2 */
10001bb4:	43d2                	lw	t2,20(sp)
    load_x  x8,  6  * portWORD_SIZE( sp )   /* s0/fp */
10001bb6:	4462                	lw	s0,24(sp)
    load_x  x9,  7  * portWORD_SIZE( sp )   /* s1 */
10001bb8:	44f2                	lw	s1,28(sp)
    load_x  x10, 8  * portWORD_SIZE( sp )   /* a0 */
10001bba:	5502                	lw	a0,32(sp)
    load_x  x11, 9  * portWORD_SIZE( sp )   /* a1 */
10001bbc:	5592                	lw	a1,36(sp)
    load_x  x12, 10 * portWORD_SIZE( sp )   /* a2 */
10001bbe:	5622                	lw	a2,40(sp)
    load_x  x13, 11 * portWORD_SIZE( sp )   /* a3 */
10001bc0:	56b2                	lw	a3,44(sp)
    load_x  x14, 12 * portWORD_SIZE( sp )   /* a4 */
10001bc2:	5742                	lw	a4,48(sp)
    load_x  x15, 13 * portWORD_SIZE( sp )   /* a5 */
10001bc4:	57d2                	lw	a5,52(sp)
#ifndef __riscv_32e
    load_x  x16, 14 * portWORD_SIZE( sp )   /* a6 */
10001bc6:	5862                	lw	a6,56(sp)
    load_x  x17, 15 * portWORD_SIZE( sp )   /* a7 */
10001bc8:	58f2                	lw	a7,60(sp)
    load_x  x18, 16 * portWORD_SIZE( sp )   /* s2 */
10001bca:	4906                	lw	s2,64(sp)
    load_x  x19, 17 * portWORD_SIZE( sp )   /* s3 */
10001bcc:	4996                	lw	s3,68(sp)
    load_x  x20, 18 * portWORD_SIZE( sp )   /* s4 */
10001bce:	4a26                	lw	s4,72(sp)
    load_x  x21, 19 * portWORD_SIZE( sp )   /* s5 */
10001bd0:	4ab6                	lw	s5,76(sp)
    load_x  x22, 20 * portWORD_SIZE( sp )   /* s6 */
10001bd2:	4b46                	lw	s6,80(sp)
    load_x  x23, 21 * portWORD_SIZE( sp )   /* s7 */
10001bd4:	4bd6                	lw	s7,84(sp)
    load_x  x24, 22 * portWORD_SIZE( sp )   /* s8 */
10001bd6:	4c66                	lw	s8,88(sp)
    load_x  x25, 23 * portWORD_SIZE( sp )   /* s9 */
10001bd8:	4cf6                	lw	s9,92(sp)
    load_x  x26, 24 * portWORD_SIZE( sp )   /* s10 */
10001bda:	5d06                	lw	s10,96(sp)
    load_x  x27, 25 * portWORD_SIZE( sp )   /* s11 */
10001bdc:	5d96                	lw	s11,100(sp)
    load_x  x28, 26 * portWORD_SIZE( sp )   /* t3 */
10001bde:	5e26                	lw	t3,104(sp)
    load_x  x29, 27 * portWORD_SIZE( sp )   /* t4 */
10001be0:	5eb6                	lw	t4,108(sp)
    load_x  x30, 28 * portWORD_SIZE( sp )   /* t5 */
10001be2:	5f46                	lw	t5,112(sp)
    load_x  x31, 29 * portWORD_SIZE( sp )   /* t6 */
10001be4:	5fd6                	lw	t6,116(sp)
#endif

    load_x  x5, portCRITICAL_NESTING_OFFSET * portWORD_SIZE( sp )    /* Obtain xCriticalNesting value for this task from task's stack. */
10001be6:	52e6                	lw	t0,120(sp)
    load_x  x6, pxCriticalNesting           /* Load the address of xCriticalNesting into x6. */
10001be8:	0000b317          	auipc	t1,0xb
10001bec:	80032303          	lw	t1,-2048(t1) # 1000c3e8 <pxCriticalNesting>
    store_x x5, 0( x6 )                     /* Restore the critical nesting value for this task. */
10001bf0:	00532023          	sw	t0,0(t1)

    load_x  x5, 3 * portWORD_SIZE( sp )     /* Initial x5 (t0) value. */
10001bf4:	42b2                	lw	t0,12(sp)
    load_x  x6, 4 * portWORD_SIZE( sp )     /* Initial x6 (t1) value. */
10001bf6:	4342                	lw	t1,16(sp)

    addi    sp, sp, portCONTEXT_SIZE
10001bf8:	07c10113          	addi	sp,sp,124
    ret
10001bfc:	8082                	ret
/*-----------------------------------------------------------*/

freertos_risc_v_application_exception_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001bfe:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10001c02:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10001c06:	300023f3          	csrr	t2,mstatus
    j .
10001c0a:	a001                	j	10001c0a <xPortStartFirstTask+0x6a>

10001c0c <freertos_risc_v_application_interrupt_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_interrupt_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001c0c:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10001c10:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10001c14:	300023f3          	csrr	t2,mstatus
    j .
10001c18:	a001                	j	10001c18 <freertos_risc_v_application_interrupt_handler+0xc>

10001c1a <freertos_risc_v_exception_handler>:
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_exception_handler
freertos_risc_v_exception_handler:
    portcontextSAVE_EXCEPTION_CONTEXT
10001c1a:	f8410113          	addi	sp,sp,-124
10001c1e:	c406                	sw	ra,8(sp)
10001c20:	c616                	sw	t0,12(sp)
10001c22:	c81a                	sw	t1,16(sp)
10001c24:	ca1e                	sw	t2,20(sp)
10001c26:	cc22                	sw	s0,24(sp)
10001c28:	ce26                	sw	s1,28(sp)
10001c2a:	d02a                	sw	a0,32(sp)
10001c2c:	d22e                	sw	a1,36(sp)
10001c2e:	d432                	sw	a2,40(sp)
10001c30:	d636                	sw	a3,44(sp)
10001c32:	d83a                	sw	a4,48(sp)
10001c34:	da3e                	sw	a5,52(sp)
10001c36:	dc42                	sw	a6,56(sp)
10001c38:	de46                	sw	a7,60(sp)
10001c3a:	c0ca                	sw	s2,64(sp)
10001c3c:	c2ce                	sw	s3,68(sp)
10001c3e:	c4d2                	sw	s4,72(sp)
10001c40:	c6d6                	sw	s5,76(sp)
10001c42:	c8da                	sw	s6,80(sp)
10001c44:	cade                	sw	s7,84(sp)
10001c46:	cce2                	sw	s8,88(sp)
10001c48:	cee6                	sw	s9,92(sp)
10001c4a:	d0ea                	sw	s10,96(sp)
10001c4c:	d2ee                	sw	s11,100(sp)
10001c4e:	d4f2                	sw	t3,104(sp)
10001c50:	d6f6                	sw	t4,108(sp)
10001c52:	d8fa                	sw	t5,112(sp)
10001c54:	dafe                	sw	t6,116(sp)
10001c56:	0000a297          	auipc	t0,0xa
10001c5a:	78e2a283          	lw	t0,1934(t0) # 1000c3e4 <xCriticalNesting>
10001c5e:	dc96                	sw	t0,120(sp)
10001c60:	300022f3          	csrr	t0,mstatus
10001c64:	c216                	sw	t0,4(sp)
10001c66:	0001a297          	auipc	t0,0x1a
10001c6a:	4422a283          	lw	t0,1090(t0) # 1001c0a8 <pxCurrentTCB>
10001c6e:	0022a023          	sw	sp,0(t0)
10001c72:	34202573          	csrr	a0,mcause
10001c76:	341025f3          	csrr	a1,mepc
10001c7a:	0591                	addi	a1,a1,4
10001c7c:	c02e                	sw	a1,0(sp)
10001c7e:	00007117          	auipc	sp,0x7
10001c82:	5ca12103          	lw	sp,1482(sp) # 10009248 <xISRStackTop>
    /* a0 now contains mcause. */
    li t0, 11                           /* 11 == environment call. */
10001c86:	42ad                	li	t0,11
    bne a0, t0, other_exception         /* Not an M environment call, so some other exception. */
10001c88:	06551763          	bne	a0,t0,10001cf6 <other_exception>
    call vTaskSwitchContext
10001c8c:	4ae010ef          	jal	1000313a <vTaskSwitchContext>
    portcontextRESTORE_CONTEXT
10001c90:	0001a317          	auipc	t1,0x1a
10001c94:	41832303          	lw	t1,1048(t1) # 1001c0a8 <pxCurrentTCB>
10001c98:	00032103          	lw	sp,0(t1)
10001c9c:	4282                	lw	t0,0(sp)
10001c9e:	34129073          	csrw	mepc,t0
10001ca2:	4292                	lw	t0,4(sp)
10001ca4:	30029073          	csrw	mstatus,t0
10001ca8:	52e6                	lw	t0,120(sp)
10001caa:	0000a317          	auipc	t1,0xa
10001cae:	73e32303          	lw	t1,1854(t1) # 1000c3e8 <pxCriticalNesting>
10001cb2:	00532023          	sw	t0,0(t1)
10001cb6:	40a2                	lw	ra,8(sp)
10001cb8:	42b2                	lw	t0,12(sp)
10001cba:	4342                	lw	t1,16(sp)
10001cbc:	43d2                	lw	t2,20(sp)
10001cbe:	4462                	lw	s0,24(sp)
10001cc0:	44f2                	lw	s1,28(sp)
10001cc2:	5502                	lw	a0,32(sp)
10001cc4:	5592                	lw	a1,36(sp)
10001cc6:	5622                	lw	a2,40(sp)
10001cc8:	56b2                	lw	a3,44(sp)
10001cca:	5742                	lw	a4,48(sp)
10001ccc:	57d2                	lw	a5,52(sp)
10001cce:	5862                	lw	a6,56(sp)
10001cd0:	58f2                	lw	a7,60(sp)
10001cd2:	4906                	lw	s2,64(sp)
10001cd4:	4996                	lw	s3,68(sp)
10001cd6:	4a26                	lw	s4,72(sp)
10001cd8:	4ab6                	lw	s5,76(sp)
10001cda:	4b46                	lw	s6,80(sp)
10001cdc:	4bd6                	lw	s7,84(sp)
10001cde:	4c66                	lw	s8,88(sp)
10001ce0:	4cf6                	lw	s9,92(sp)
10001ce2:	5d06                	lw	s10,96(sp)
10001ce4:	5d96                	lw	s11,100(sp)
10001ce6:	5e26                	lw	t3,104(sp)
10001ce8:	5eb6                	lw	t4,108(sp)
10001cea:	5f46                	lw	t5,112(sp)
10001cec:	5fd6                	lw	t6,116(sp)
10001cee:	07c10113          	addi	sp,sp,124
10001cf2:	30200073          	mret

10001cf6 <other_exception>:

other_exception:
    call freertos_risc_v_application_exception_handler
10001cf6:	c6dfe0ef          	jal	10000962 <freertos_risc_v_application_exception_handler>
    portcontextRESTORE_CONTEXT
10001cfa:	0001a317          	auipc	t1,0x1a
10001cfe:	3ae32303          	lw	t1,942(t1) # 1001c0a8 <pxCurrentTCB>
10001d02:	00032103          	lw	sp,0(t1)
10001d06:	4282                	lw	t0,0(sp)
10001d08:	34129073          	csrw	mepc,t0
10001d0c:	4292                	lw	t0,4(sp)
10001d0e:	30029073          	csrw	mstatus,t0
10001d12:	52e6                	lw	t0,120(sp)
10001d14:	0000a317          	auipc	t1,0xa
10001d18:	6d432303          	lw	t1,1748(t1) # 1000c3e8 <pxCriticalNesting>
10001d1c:	00532023          	sw	t0,0(t1)
10001d20:	40a2                	lw	ra,8(sp)
10001d22:	42b2                	lw	t0,12(sp)
10001d24:	4342                	lw	t1,16(sp)
10001d26:	43d2                	lw	t2,20(sp)
10001d28:	4462                	lw	s0,24(sp)
10001d2a:	44f2                	lw	s1,28(sp)
10001d2c:	5502                	lw	a0,32(sp)
10001d2e:	5592                	lw	a1,36(sp)
10001d30:	5622                	lw	a2,40(sp)
10001d32:	56b2                	lw	a3,44(sp)
10001d34:	5742                	lw	a4,48(sp)
10001d36:	57d2                	lw	a5,52(sp)
10001d38:	5862                	lw	a6,56(sp)
10001d3a:	58f2                	lw	a7,60(sp)
10001d3c:	4906                	lw	s2,64(sp)
10001d3e:	4996                	lw	s3,68(sp)
10001d40:	4a26                	lw	s4,72(sp)
10001d42:	4ab6                	lw	s5,76(sp)
10001d44:	4b46                	lw	s6,80(sp)
10001d46:	4bd6                	lw	s7,84(sp)
10001d48:	4c66                	lw	s8,88(sp)
10001d4a:	4cf6                	lw	s9,92(sp)
10001d4c:	5d06                	lw	s10,96(sp)
10001d4e:	5d96                	lw	s11,100(sp)
10001d50:	5e26                	lw	t3,104(sp)
10001d52:	5eb6                	lw	t4,108(sp)
10001d54:	5f46                	lw	t5,112(sp)
10001d56:	5fd6                	lw	t6,116(sp)
10001d58:	07c10113          	addi	sp,sp,124
10001d5c:	30200073          	mret

10001d60 <freertos_risc_v_mtimer_interrupt_handler>:
    portcontextRESTORE_CONTEXT
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_mtimer_interrupt_handler
freertos_risc_v_mtimer_interrupt_handler:
    portcontextSAVE_INTERRUPT_CONTEXT
10001d60:	f8410113          	addi	sp,sp,-124
10001d64:	c406                	sw	ra,8(sp)
10001d66:	c616                	sw	t0,12(sp)
10001d68:	c81a                	sw	t1,16(sp)
10001d6a:	ca1e                	sw	t2,20(sp)
10001d6c:	cc22                	sw	s0,24(sp)
10001d6e:	ce26                	sw	s1,28(sp)
10001d70:	d02a                	sw	a0,32(sp)
10001d72:	d22e                	sw	a1,36(sp)
10001d74:	d432                	sw	a2,40(sp)
10001d76:	d636                	sw	a3,44(sp)
10001d78:	d83a                	sw	a4,48(sp)
10001d7a:	da3e                	sw	a5,52(sp)
10001d7c:	dc42                	sw	a6,56(sp)
10001d7e:	de46                	sw	a7,60(sp)
10001d80:	c0ca                	sw	s2,64(sp)
10001d82:	c2ce                	sw	s3,68(sp)
10001d84:	c4d2                	sw	s4,72(sp)
10001d86:	c6d6                	sw	s5,76(sp)
10001d88:	c8da                	sw	s6,80(sp)
10001d8a:	cade                	sw	s7,84(sp)
10001d8c:	cce2                	sw	s8,88(sp)
10001d8e:	cee6                	sw	s9,92(sp)
10001d90:	d0ea                	sw	s10,96(sp)
10001d92:	d2ee                	sw	s11,100(sp)
10001d94:	d4f2                	sw	t3,104(sp)
10001d96:	d6f6                	sw	t4,108(sp)
10001d98:	d8fa                	sw	t5,112(sp)
10001d9a:	dafe                	sw	t6,116(sp)
10001d9c:	0000a297          	auipc	t0,0xa
10001da0:	6482a283          	lw	t0,1608(t0) # 1000c3e4 <xCriticalNesting>
10001da4:	dc96                	sw	t0,120(sp)
10001da6:	300022f3          	csrr	t0,mstatus
10001daa:	c216                	sw	t0,4(sp)
10001dac:	0001a297          	auipc	t0,0x1a
10001db0:	2fc2a283          	lw	t0,764(t0) # 1001c0a8 <pxCurrentTCB>
10001db4:	0022a023          	sw	sp,0(t0)
10001db8:	34202573          	csrr	a0,mcause
10001dbc:	341025f3          	csrr	a1,mepc
10001dc0:	c02e                	sw	a1,0(sp)
10001dc2:	00007117          	auipc	sp,0x7
10001dc6:	48612103          	lw	sp,1158(sp) # 10009248 <xISRStackTop>
    portUPDATE_MTIMER_COMPARE_REGISTER
10001dca:	0001e517          	auipc	a0,0x1e
10001dce:	48e52503          	lw	a0,1166(a0) # 10020258 <pullMachineTimerCompareRegister>
10001dd2:	0000a597          	auipc	a1,0xa
10001dd6:	60e5a583          	lw	a1,1550(a1) # 1000c3e0 <pullNextTime>
10001dda:	577d                	li	a4,-1
10001ddc:	4190                	lw	a2,0(a1)
10001dde:	41d4                	lw	a3,4(a1)
10001de0:	c118                	sw	a4,0(a0)
10001de2:	c154                	sw	a3,4(a0)
10001de4:	c110                	sw	a2,0(a0)
10001de6:	00007297          	auipc	t0,0x7
10001dea:	4662a283          	lw	t0,1126(t0) # 1000924c <uxTimerIncrementsForOneTick>
10001dee:	00c28733          	add	a4,t0,a2
10001df2:	00c73333          	sltu	t1,a4,a2
10001df6:	006683b3          	add	t2,a3,t1
10001dfa:	c198                	sw	a4,0(a1)
10001dfc:	0075a223          	sw	t2,4(a1)
    call xTaskIncrementTick
10001e00:	05a010ef          	jal	10002e5a <xTaskIncrementTick>
    beqz a0, exit_without_context_switch    /* Don't switch context if incrementing tick didn't unblock a task. */
10001e04:	c119                	beqz	a0,10001e0a <exit_without_context_switch>
    call vTaskSwitchContext
10001e06:	334010ef          	jal	1000313a <vTaskSwitchContext>

10001e0a <exit_without_context_switch>:
exit_without_context_switch:
    portcontextRESTORE_CONTEXT
10001e0a:	0001a317          	auipc	t1,0x1a
10001e0e:	29e32303          	lw	t1,670(t1) # 1001c0a8 <pxCurrentTCB>
10001e12:	00032103          	lw	sp,0(t1)
10001e16:	4282                	lw	t0,0(sp)
10001e18:	34129073          	csrw	mepc,t0
10001e1c:	4292                	lw	t0,4(sp)
10001e1e:	30029073          	csrw	mstatus,t0
10001e22:	52e6                	lw	t0,120(sp)
10001e24:	0000a317          	auipc	t1,0xa
10001e28:	5c432303          	lw	t1,1476(t1) # 1000c3e8 <pxCriticalNesting>
10001e2c:	00532023          	sw	t0,0(t1)
10001e30:	40a2                	lw	ra,8(sp)
10001e32:	42b2                	lw	t0,12(sp)
10001e34:	4342                	lw	t1,16(sp)
10001e36:	43d2                	lw	t2,20(sp)
10001e38:	4462                	lw	s0,24(sp)
10001e3a:	44f2                	lw	s1,28(sp)
10001e3c:	5502                	lw	a0,32(sp)
10001e3e:	5592                	lw	a1,36(sp)
10001e40:	5622                	lw	a2,40(sp)
10001e42:	56b2                	lw	a3,44(sp)
10001e44:	5742                	lw	a4,48(sp)
10001e46:	57d2                	lw	a5,52(sp)
10001e48:	5862                	lw	a6,56(sp)
10001e4a:	58f2                	lw	a7,60(sp)
10001e4c:	4906                	lw	s2,64(sp)
10001e4e:	4996                	lw	s3,68(sp)
10001e50:	4a26                	lw	s4,72(sp)
10001e52:	4ab6                	lw	s5,76(sp)
10001e54:	4b46                	lw	s6,80(sp)
10001e56:	4bd6                	lw	s7,84(sp)
10001e58:	4c66                	lw	s8,88(sp)
10001e5a:	4cf6                	lw	s9,92(sp)
10001e5c:	5d06                	lw	s10,96(sp)
10001e5e:	5d96                	lw	s11,100(sp)
10001e60:	5e26                	lw	t3,104(sp)
10001e62:	5eb6                	lw	t4,108(sp)
10001e64:	5f46                	lw	t5,112(sp)
10001e66:	5fd6                	lw	t6,116(sp)
10001e68:	07c10113          	addi	sp,sp,124
10001e6c:	30200073          	mret

10001e70 <vector_table>:
.extern freertos_risc_v_mtimer_interrupt_handler
.section .text, "ax"
.option norvc
.align 4
vector_table:
	j pre_exception_handler //User software interrupt / Exception entry handler
10001e70:	b03fe06f          	j	10000972 <pre_exception_handler>
	j _start_trap   //Supervisor software interrupt
10001e74:	b0cfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
10001e78:	b08fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine software interrupt
10001e7c:	b04fe06f          	j	10000180 <_start_trap>
	j _start_trap   //User timer interrupt
10001e80:	b00fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor timer interrupt
10001e84:	afcfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
10001e88:	af8fe06f          	j	10000180 <_start_trap>
	j freertos_risc_v_mtimer_interrupt_handler   //Machine timer interrupt
10001e8c:	ed5ff06f          	j	10001d60 <freertos_risc_v_mtimer_interrupt_handler>
	j _start_trap   //User external interrupt
10001e90:	af0fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor external interrupt
10001e94:	aecfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
10001e98:	ae8fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine external interrupt
10001e9c:	ae4fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
10001ea0:	ae0fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
10001ea4:	adcfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
10001ea8:	ad8fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
10001eac:	ad4fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Uncorrectable error in the register file - early indication
10001eb0:	ad0fe06f          	j	10000180 <_start_trap>
    j _fcer_irq_handler //Fetch correctable error
10001eb4:	0180006f          	j	10001ecc <_fcer_irq_handler>
    j _lcer_irq_handler //Load correctable error
10001eb8:	02c0006f          	j	10001ee4 <_lcer_irq_handler>
    j _start_trap   //NMI - Fetch uncorrectable error
10001ebc:	ac4fe06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Load uncorrectable error
10001ec0:	ac0fe06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Register-file uncorrectable error during execution
10001ec4:	abcfe06f          	j	10000180 <_start_trap>

10001ec8 <_exc_handler>:

_exc_handler:
    tail abort
10001ec8:	b9afe06f          	j	10000262 <abort>

10001ecc <_fcer_irq_handler>:

_fcer_irq_handler:
    csrw mscratch, a0   //save context of a0
10001ecc:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10001ed0:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
10001ed4:	fc002573          	csrr	a0,0xfc0
    /* It is not detectable whether the error is on lower or upper 16-bits of unaligned RVI
       For the sake of simplicity, we always correct also the following aligned address */
    lw a1, 0x4(a0)      //load value with correctable error - the error is corrected during loading
10001ed8:	00452583          	lw	a1,4(a0)
    sw a1, 0x4(a0)      //store corrected value
10001edc:	00b52223          	sw	a1,4(a0)
    j _cer_irq_finish   //finish the correction
10001ee0:	0100006f          	j	10001ef0 <_cer_irq_finish>

10001ee4 <_lcer_irq_handler>:

_lcer_irq_handler:
    csrw mscratch, a0   //save context of a0
10001ee4:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10001ee8:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
10001eec:	fc002573          	csrr	a0,0xfc0

10001ef0 <_cer_irq_finish>:
_cer_irq_finish:
    lw a1, 0x0(a0)      //load value with correctable error - the error is corrected during loading
10001ef0:	00052583          	lw	a1,0(a0)
    sw a1, 0x0(a0)      //store corrected value
10001ef4:	00b52023          	sw	a1,0(a0)
    /* Since the maddrerr CSR holds the address value for both, fetch and load, it is required to clear 
       both interrupt sources. The maddrerr is not rewritten if one of the interrupt is already pending. */
    li a0, 3            
10001ef8:	00300513          	li	a0,3
	slli a0, a0, 13
10001efc:	00d51513          	slli	a0,a0,0xd
    csrc mip, a0        //clear interrupts
10001f00:	34453073          	csrc	mip,a0
    csrr a0, mscratch   //restore context of a0
10001f04:	34002573          	csrr	a0,mscratch
    csrr a1, mcause     //restore context of a1
10001f08:	342025f3          	csrr	a1,mcause
    mret                //return to execute the corrected instruction 
10001f0c:	30200073          	mret

10001f10 <puts>:
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

ssize_t puts(char *char_ptr, size_t len)
{
10001f10:	7179                	addi	sp,sp,-48
10001f12:	d606                	sw	ra,44(sp)
10001f14:	d422                	sw	s0,40(sp)
10001f16:	1800                	addi	s0,sp,48
10001f18:	fca42e23          	sw	a0,-36(s0)
10001f1c:	fcb42c23          	sw	a1,-40(s0)
    const char *end_ptr = char_ptr + len;
10001f20:	fdc42703          	lw	a4,-36(s0)
10001f24:	fd842783          	lw	a5,-40(s0)
10001f28:	97ba                	add	a5,a5,a4
10001f2a:	fef42623          	sw	a5,-20(s0)
    while (char_ptr != end_ptr)
10001f2e:	a829                	j	10001f48 <.L2>

10001f30 <.L3>:
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
10001f30:	fdc42783          	lw	a5,-36(s0)
10001f34:	0007c703          	lbu	a4,0(a5)
10001f38:	800007b7          	lui	a5,0x80000
10001f3c:	c398                	sw	a4,0(a5)
        char_ptr++;
10001f3e:	fdc42783          	lw	a5,-36(s0)
10001f42:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ff00001>
10001f44:	fcf42e23          	sw	a5,-36(s0)

10001f48 <.L2>:
    while (char_ptr != end_ptr)
10001f48:	fdc42703          	lw	a4,-36(s0)
10001f4c:	fec42783          	lw	a5,-20(s0)
10001f50:	fef710e3          	bne	a4,a5,10001f30 <.L3>
    }
    return len;
10001f54:	fd842783          	lw	a5,-40(s0)
}
10001f58:	853e                	mv	a0,a5
10001f5a:	50b2                	lw	ra,44(sp)
10001f5c:	5422                	lw	s0,40(sp)
10001f5e:	6145                	addi	sp,sp,48
10001f60:	8082                	ret

10001f62 <get_cycles>:
    *_t = (uint64_t)tmp1 << 32 | (uint64_t)tmp2;

uint64_t cycles;

uint64_t get_cycles()
{
10001f62:	1101                	addi	sp,sp,-32
10001f64:	ce06                	sw	ra,28(sp)
10001f66:	cc22                	sw	s0,24(sp)
10001f68:	1000                	addi	s0,sp,32

10001f6a <.L6>:
    GETMYTIME(&cycles);
10001f6a:	b8002ef3          	csrr	t4,mcycleh
10001f6e:	b0002e73          	csrr	t3,mcycle
10001f72:	b8002373          	csrr	t1,mcycleh
10001f76:	ffd42623          	sw	t4,-20(s0)
10001f7a:	ffc42423          	sw	t3,-24(s0)
10001f7e:	fe642223          	sw	t1,-28(s0)
10001f82:	fec42e03          	lw	t3,-20(s0)
10001f86:	fe442303          	lw	t1,-28(s0)
10001f8a:	fe6e10e3          	bne	t3,t1,10001f6a <.L6>
10001f8e:	fec42303          	lw	t1,-20(s0)
10001f92:	881a                	mv	a6,t1
10001f94:	4881                	li	a7,0
10001f96:	00081793          	slli	a5,a6,0x0
10001f9a:	4701                	li	a4,0
10001f9c:	fe842803          	lw	a6,-24(s0)
10001fa0:	8642                	mv	a2,a6
10001fa2:	4681                	li	a3,0
10001fa4:	00c76533          	or	a0,a4,a2
10001fa8:	00d7e5b3          	or	a1,a5,a3
10001fac:	1000c7b7          	lui	a5,0x1000c
10001fb0:	48a7a823          	sw	a0,1168(a5) # 1000c490 <cycles>
10001fb4:	48b7aa23          	sw	a1,1172(a5)
    return cycles;
10001fb8:	1000c7b7          	lui	a5,0x1000c
10001fbc:	4907a703          	lw	a4,1168(a5) # 1000c490 <cycles>
10001fc0:	4947a783          	lw	a5,1172(a5)
}
10001fc4:	853a                	mv	a0,a4
10001fc6:	85be                	mv	a1,a5
10001fc8:	40f2                	lw	ra,28(sp)
10001fca:	4462                	lw	s0,24(sp)
10001fcc:	6105                	addi	sp,sp,32
10001fce:	8082                	ret

10001fd0 <_exit>:

void _exit(int exit_status)
{
10001fd0:	1101                	addi	sp,sp,-32
10001fd2:	ce06                	sw	ra,28(sp)
10001fd4:	cc22                	sw	s0,24(sp)
10001fd6:	1000                	addi	s0,sp,32
10001fd8:	fea42623          	sw	a0,-20(s0)
    *(volatile int *)EXIT_REG = exit_status;
10001fdc:	800007b7          	lui	a5,0x80000
10001fe0:	0791                	addi	a5,a5,4 # 80000004 <__sstack+0x6ff00004>
10001fe2:	fec42703          	lw	a4,-20(s0)
10001fe6:	c398                	sw	a4,0(a5)
}
10001fe8:	0001                	nop
10001fea:	40f2                	lw	ra,28(sp)
10001fec:	4462                	lw	s0,24(sp)
10001fee:	6105                	addi	sp,sp,32
10001ff0:	8082                	ret

10001ff2 <pvPortMalloc>:
PRIVILEGED_DATA static size_t xNumberOfSuccessfulFrees = ( size_t ) 0U;

/*-----------------------------------------------------------*/

void * pvPortMalloc( size_t xWantedSize )
{
10001ff2:	7139                	addi	sp,sp,-64
10001ff4:	de06                	sw	ra,60(sp)
10001ff6:	dc22                	sw	s0,56(sp)
10001ff8:	0080                	addi	s0,sp,64
10001ffa:	fca42623          	sw	a0,-52(s0)
    BlockLink_t * pxBlock;
    BlockLink_t * pxPreviousBlock;
    BlockLink_t * pxNewBlockLink;
    void * pvReturn = NULL;
10001ffe:	fe042223          	sw	zero,-28(s0)
    size_t xAdditionalRequiredSize;
    size_t xAllocatedBlockSize = 0;
10002002:	fe042023          	sw	zero,-32(s0)

    if( xWantedSize > 0 )
10002006:	fcc42783          	lw	a5,-52(s0)
1000200a:	cfb9                	beqz	a5,10002068 <.L2>
    {
        /* The wanted size must be increased so it can contain a BlockLink_t
         * structure in addition to the requested amount of bytes. */
        if( heapADD_WILL_OVERFLOW( xWantedSize, xHeapStructSize ) == 0 )
1000200c:	47c1                	li	a5,16
1000200e:	fff7c793          	not	a5,a5
10002012:	fcc42703          	lw	a4,-52(s0)
10002016:	04e7e763          	bltu	a5,a4,10002064 <.L3>
        {
            xWantedSize += xHeapStructSize;
1000201a:	47c1                	li	a5,16
1000201c:	fcc42703          	lw	a4,-52(s0)
10002020:	97ba                	add	a5,a5,a4
10002022:	fcf42623          	sw	a5,-52(s0)

            /* Ensure that blocks are always aligned to the required number
             * of bytes. */
            if( ( xWantedSize & portBYTE_ALIGNMENT_MASK ) != 0x00 )
10002026:	fcc42783          	lw	a5,-52(s0)
1000202a:	8bbd                	andi	a5,a5,15
1000202c:	cf95                	beqz	a5,10002068 <.L2>
            {
                /* Byte alignment required. */
                xAdditionalRequiredSize = portBYTE_ALIGNMENT - ( xWantedSize & portBYTE_ALIGNMENT_MASK );
1000202e:	fcc42783          	lw	a5,-52(s0)
10002032:	8bbd                	andi	a5,a5,15
10002034:	4741                	li	a4,16
10002036:	40f707b3          	sub	a5,a4,a5
1000203a:	fcf42e23          	sw	a5,-36(s0)

                if( heapADD_WILL_OVERFLOW( xWantedSize, xAdditionalRequiredSize ) == 0 )
1000203e:	fdc42783          	lw	a5,-36(s0)
10002042:	fff7c793          	not	a5,a5
10002046:	fcc42703          	lw	a4,-52(s0)
1000204a:	00e7ea63          	bltu	a5,a4,1000205e <.L4>
                {
                    xWantedSize += xAdditionalRequiredSize;
1000204e:	fcc42703          	lw	a4,-52(s0)
10002052:	fdc42783          	lw	a5,-36(s0)
10002056:	97ba                	add	a5,a5,a4
10002058:	fcf42623          	sw	a5,-52(s0)
1000205c:	a031                	j	10002068 <.L2>

1000205e <.L4>:
                }
                else
                {
                    xWantedSize = 0;
1000205e:	fc042623          	sw	zero,-52(s0)
10002062:	a019                	j	10002068 <.L2>

10002064 <.L3>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        else
        {
            xWantedSize = 0;
10002064:	fc042623          	sw	zero,-52(s0)

10002068 <.L2>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    vTaskSuspendAll();
10002068:	2ef000ef          	jal	10002b56 <vTaskSuspendAll>
    {
        /* If this is the first call to malloc then the heap will require
         * initialisation to setup the list of free blocks. */
        if( pxEnd == NULL )
1000206c:	1001c7b7          	lui	a5,0x1001c
10002070:	0947a783          	lw	a5,148(a5) # 1001c094 <pxEnd>
10002074:	e391                	bnez	a5,10002078 <.L5>
        {
            prvHeapInit();
10002076:	2c01                	jal	10002286 <prvHeapInit>

10002078 <.L5>:

        /* Check the block size we are trying to allocate is not so large that the
         * top bit is set.  The top bit of the block size member of the BlockLink_t
         * structure is used to determine who owns the block - the application or
         * the kernel, so it must be free. */
        if( heapBLOCK_SIZE_IS_VALID( xWantedSize ) != 0 )
10002078:	fcc42783          	lw	a5,-52(s0)
1000207c:	1407c963          	bltz	a5,100021ce <.L6>
        {
            if( ( xWantedSize > 0 ) && ( xWantedSize <= xFreeBytesRemaining ) )
10002080:	fcc42783          	lw	a5,-52(s0)
10002084:	14078563          	beqz	a5,100021ce <.L6>
10002088:	1001c7b7          	lui	a5,0x1001c
1000208c:	0987a783          	lw	a5,152(a5) # 1001c098 <xFreeBytesRemaining>
10002090:	fcc42703          	lw	a4,-52(s0)
10002094:	12e7ed63          	bltu	a5,a4,100021ce <.L6>
            {
                /* Traverse the list from the start (lowest address) block until
                 * one of adequate size is found. */
                pxPreviousBlock = &xStart;
10002098:	1001c7b7          	lui	a5,0x1001c
1000209c:	08c78793          	addi	a5,a5,140 # 1001c08c <xStart>
100020a0:	fef42423          	sw	a5,-24(s0)
                pxBlock = heapPROTECT_BLOCK_POINTER( xStart.pxNextFreeBlock );
100020a4:	1001c7b7          	lui	a5,0x1001c
100020a8:	08c78793          	addi	a5,a5,140 # 1001c08c <xStart>
100020ac:	439c                	lw	a5,0(a5)
100020ae:	fef42623          	sw	a5,-20(s0)
                heapVALIDATE_BLOCK_POINTER( pxBlock );

                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
100020b2:	a811                	j	100020c6 <.L7>

100020b4 <.L9>:
                {
                    pxPreviousBlock = pxBlock;
100020b4:	fec42783          	lw	a5,-20(s0)
100020b8:	fef42423          	sw	a5,-24(s0)
                    pxBlock = heapPROTECT_BLOCK_POINTER( pxBlock->pxNextFreeBlock );
100020bc:	fec42783          	lw	a5,-20(s0)
100020c0:	439c                	lw	a5,0(a5)
100020c2:	fef42623          	sw	a5,-20(s0)

100020c6 <.L7>:
                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
100020c6:	fec42783          	lw	a5,-20(s0)
100020ca:	43dc                	lw	a5,4(a5)
100020cc:	fcc42703          	lw	a4,-52(s0)
100020d0:	00e7f663          	bgeu	a5,a4,100020dc <.L8>
100020d4:	fec42783          	lw	a5,-20(s0)
100020d8:	439c                	lw	a5,0(a5)
100020da:	ffe9                	bnez	a5,100020b4 <.L9>

100020dc <.L8>:
                    heapVALIDATE_BLOCK_POINTER( pxBlock );
                }

                /* If the end marker was reached then a block of adequate size
                 * was not found. */
                if( pxBlock != pxEnd )
100020dc:	1001c7b7          	lui	a5,0x1001c
100020e0:	0947a783          	lw	a5,148(a5) # 1001c094 <pxEnd>
100020e4:	fec42703          	lw	a4,-20(s0)
100020e8:	0ef70363          	beq	a4,a5,100021ce <.L6>
                {
                    /* Return the memory space pointed to - jumping over the
                     * BlockLink_t structure at its start. */
                    pvReturn = ( void * ) ( ( ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxPreviousBlock->pxNextFreeBlock ) ) + xHeapStructSize );
100020ec:	fe842783          	lw	a5,-24(s0)
100020f0:	4398                	lw	a4,0(a5)
100020f2:	47c1                	li	a5,16
100020f4:	97ba                	add	a5,a5,a4
100020f6:	fef42223          	sw	a5,-28(s0)
                    heapVALIDATE_BLOCK_POINTER( pvReturn );

                    /* This block is being returned for use so must be taken out
                     * of the list of free blocks. */
                    pxPreviousBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
100020fa:	fec42783          	lw	a5,-20(s0)
100020fe:	4398                	lw	a4,0(a5)
10002100:	fe842783          	lw	a5,-24(s0)
10002104:	c398                	sw	a4,0(a5)

                    /* If the block is larger than required it can be split into
                     * two. */
                    configASSERT( heapSUBTRACT_WILL_UNDERFLOW( pxBlock->xBlockSize, xWantedSize ) == 0 );

                    if( ( pxBlock->xBlockSize - xWantedSize ) > heapMINIMUM_BLOCK_SIZE )
10002106:	fec42783          	lw	a5,-20(s0)
1000210a:	43d8                	lw	a4,4(a5)
1000210c:	fcc42783          	lw	a5,-52(s0)
10002110:	8f1d                	sub	a4,a4,a5
10002112:	47c1                	li	a5,16
10002114:	0786                	slli	a5,a5,0x1
10002116:	04e7f263          	bgeu	a5,a4,1000215a <.L10>
                    {
                        /* This block is to be split into two.  Create a new
                         * block following the number of bytes requested. The void
                         * cast is used to prevent byte alignment warnings from the
                         * compiler. */
                        pxNewBlockLink = ( void * ) ( ( ( uint8_t * ) pxBlock ) + xWantedSize );
1000211a:	fec42703          	lw	a4,-20(s0)
1000211e:	fcc42783          	lw	a5,-52(s0)
10002122:	97ba                	add	a5,a5,a4
10002124:	fcf42c23          	sw	a5,-40(s0)
                        configASSERT( ( ( ( size_t ) pxNewBlockLink ) & portBYTE_ALIGNMENT_MASK ) == 0 );

                        /* Calculate the sizes of two blocks split from the
                         * single block. */
                        pxNewBlockLink->xBlockSize = pxBlock->xBlockSize - xWantedSize;
10002128:	fec42783          	lw	a5,-20(s0)
1000212c:	43d8                	lw	a4,4(a5)
1000212e:	fcc42783          	lw	a5,-52(s0)
10002132:	8f1d                	sub	a4,a4,a5
10002134:	fd842783          	lw	a5,-40(s0)
10002138:	c3d8                	sw	a4,4(a5)
                        pxBlock->xBlockSize = xWantedSize;
1000213a:	fec42783          	lw	a5,-20(s0)
1000213e:	fcc42703          	lw	a4,-52(s0)
10002142:	c3d8                	sw	a4,4(a5)

                        /* Insert the new block into the list of free blocks. */
                        pxNewBlockLink->pxNextFreeBlock = pxPreviousBlock->pxNextFreeBlock;
10002144:	fe842783          	lw	a5,-24(s0)
10002148:	4398                	lw	a4,0(a5)
1000214a:	fd842783          	lw	a5,-40(s0)
1000214e:	c398                	sw	a4,0(a5)
                        pxPreviousBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxNewBlockLink );
10002150:	fe842783          	lw	a5,-24(s0)
10002154:	fd842703          	lw	a4,-40(s0)
10002158:	c398                	sw	a4,0(a5)

1000215a <.L10>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xFreeBytesRemaining -= pxBlock->xBlockSize;
1000215a:	1001c7b7          	lui	a5,0x1001c
1000215e:	0987a703          	lw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>
10002162:	fec42783          	lw	a5,-20(s0)
10002166:	43dc                	lw	a5,4(a5)
10002168:	8f1d                	sub	a4,a4,a5
1000216a:	1001c7b7          	lui	a5,0x1001c
1000216e:	08e7ac23          	sw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>

                    if( xFreeBytesRemaining < xMinimumEverFreeBytesRemaining )
10002172:	1001c7b7          	lui	a5,0x1001c
10002176:	0987a703          	lw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>
1000217a:	1001c7b7          	lui	a5,0x1001c
1000217e:	09c7a783          	lw	a5,156(a5) # 1001c09c <xMinimumEverFreeBytesRemaining>
10002182:	00f77a63          	bgeu	a4,a5,10002196 <.L11>
                    {
                        xMinimumEverFreeBytesRemaining = xFreeBytesRemaining;
10002186:	1001c7b7          	lui	a5,0x1001c
1000218a:	0987a703          	lw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>
1000218e:	1001c7b7          	lui	a5,0x1001c
10002192:	08e7ae23          	sw	a4,156(a5) # 1001c09c <xMinimumEverFreeBytesRemaining>

10002196 <.L11>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xAllocatedBlockSize = pxBlock->xBlockSize;
10002196:	fec42783          	lw	a5,-20(s0)
1000219a:	43dc                	lw	a5,4(a5)
1000219c:	fef42023          	sw	a5,-32(s0)

                    /* The block is being returned - it is allocated and owned
                     * by the application and has no "next" block. */
                    heapALLOCATE_BLOCK( pxBlock );
100021a0:	fec42783          	lw	a5,-20(s0)
100021a4:	43d8                	lw	a4,4(a5)
100021a6:	800007b7          	lui	a5,0x80000
100021aa:	8f5d                	or	a4,a4,a5
100021ac:	fec42783          	lw	a5,-20(s0)
100021b0:	c3d8                	sw	a4,4(a5)
                    pxBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
100021b2:	fec42783          	lw	a5,-20(s0)
100021b6:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ff00000>
                    xNumberOfSuccessfulAllocations++;
100021ba:	1001c7b7          	lui	a5,0x1001c
100021be:	0a07a783          	lw	a5,160(a5) # 1001c0a0 <xNumberOfSuccessfulAllocations>
100021c2:	00178713          	addi	a4,a5,1
100021c6:	1001c7b7          	lui	a5,0x1001c
100021ca:	0ae7a023          	sw	a4,160(a5) # 1001c0a0 <xNumberOfSuccessfulAllocations>

100021ce <.L6>:
        traceMALLOC( pvReturn, xAllocatedBlockSize );

        /* Prevent compiler warnings when trace macros are not used. */
        ( void ) xAllocatedBlockSize;
    }
    ( void ) xTaskResumeAll();
100021ce:	1af000ef          	jal	10002b7c <xTaskResumeAll>

    #if ( configUSE_MALLOC_FAILED_HOOK == 1 )
    {
        if( pvReturn == NULL )
100021d2:	fe442783          	lw	a5,-28(s0)
100021d6:	e399                	bnez	a5,100021dc <.L12>
        {
            vApplicationMallocFailedHook();
100021d8:	d8cfe0ef          	jal	10000764 <vApplicationMallocFailedHook>

100021dc <.L12>:
        }
    }
    #endif /* if ( configUSE_MALLOC_FAILED_HOOK == 1 ) */

    configASSERT( ( ( ( size_t ) pvReturn ) & ( size_t ) portBYTE_ALIGNMENT_MASK ) == 0 );
    return pvReturn;
100021dc:	fe442783          	lw	a5,-28(s0)
}
100021e0:	853e                	mv	a0,a5
100021e2:	50f2                	lw	ra,60(sp)
100021e4:	5462                	lw	s0,56(sp)
100021e6:	6121                	addi	sp,sp,64
100021e8:	8082                	ret

100021ea <vPortFree>:
/*-----------------------------------------------------------*/

void vPortFree( void * pv )
{
100021ea:	7179                	addi	sp,sp,-48
100021ec:	d606                	sw	ra,44(sp)
100021ee:	d422                	sw	s0,40(sp)
100021f0:	1800                	addi	s0,sp,48
100021f2:	fca42e23          	sw	a0,-36(s0)
    uint8_t * puc = ( uint8_t * ) pv;
100021f6:	fdc42783          	lw	a5,-36(s0)
100021fa:	fef42623          	sw	a5,-20(s0)
    BlockLink_t * pxLink;

    if( pv != NULL )
100021fe:	fdc42783          	lw	a5,-36(s0)
10002202:	cfad                	beqz	a5,1000227c <.L16>
    {
        /* The memory being freed will have an BlockLink_t structure immediately
         * before it. */
        puc -= xHeapStructSize;
10002204:	47c1                	li	a5,16
10002206:	40f007b3          	neg	a5,a5
1000220a:	fec42703          	lw	a4,-20(s0)
1000220e:	97ba                	add	a5,a5,a4
10002210:	fef42623          	sw	a5,-20(s0)

        /* This casting is to keep the compiler from issuing warnings. */
        pxLink = ( void * ) puc;
10002214:	fec42783          	lw	a5,-20(s0)
10002218:	fef42423          	sw	a5,-24(s0)

        heapVALIDATE_BLOCK_POINTER( pxLink );
        configASSERT( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 );
        configASSERT( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) );

        if( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 )
1000221c:	fe842783          	lw	a5,-24(s0)
10002220:	43dc                	lw	a5,4(a5)
10002222:	0407dd63          	bgez	a5,1000227c <.L16>
        {
            if( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) )
10002226:	fe842783          	lw	a5,-24(s0)
1000222a:	439c                	lw	a5,0(a5)
1000222c:	eba1                	bnez	a5,1000227c <.L16>
            {
                /* The block is being returned to the heap - it is no longer
                 * allocated. */
                heapFREE_BLOCK( pxLink );
1000222e:	fe842783          	lw	a5,-24(s0)
10002232:	43d8                	lw	a4,4(a5)
10002234:	800007b7          	lui	a5,0x80000
10002238:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6fefffff>
1000223a:	8f7d                	and	a4,a4,a5
1000223c:	fe842783          	lw	a5,-24(s0)
10002240:	c3d8                	sw	a4,4(a5)
                        ( void ) memset( puc + xHeapStructSize, 0, pxLink->xBlockSize - xHeapStructSize );
                    }
                }
                #endif

                vTaskSuspendAll();
10002242:	115000ef          	jal	10002b56 <vTaskSuspendAll>
                {
                    /* Add this block to the list of free blocks. */
                    xFreeBytesRemaining += pxLink->xBlockSize;
10002246:	fe842783          	lw	a5,-24(s0)
1000224a:	43d8                	lw	a4,4(a5)
1000224c:	1001c7b7          	lui	a5,0x1001c
10002250:	0987a783          	lw	a5,152(a5) # 1001c098 <xFreeBytesRemaining>
10002254:	973e                	add	a4,a4,a5
10002256:	1001c7b7          	lui	a5,0x1001c
1000225a:	08e7ac23          	sw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>
                    traceFREE( pv, pxLink->xBlockSize );
                    prvInsertBlockIntoFreeList( ( ( BlockLink_t * ) pxLink ) );
1000225e:	fe842503          	lw	a0,-24(s0)
10002262:	221d                	jal	10002388 <prvInsertBlockIntoFreeList>
                    xNumberOfSuccessfulFrees++;
10002264:	1001c7b7          	lui	a5,0x1001c
10002268:	0a47a783          	lw	a5,164(a5) # 1001c0a4 <xNumberOfSuccessfulFrees>
1000226c:	00178713          	addi	a4,a5,1
10002270:	1001c7b7          	lui	a5,0x1001c
10002274:	0ae7a223          	sw	a4,164(a5) # 1001c0a4 <xNumberOfSuccessfulFrees>
                }
                ( void ) xTaskResumeAll();
10002278:	105000ef          	jal	10002b7c <xTaskResumeAll>

1000227c <.L16>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
}
1000227c:	0001                	nop
1000227e:	50b2                	lw	ra,44(sp)
10002280:	5422                	lw	s0,40(sp)
10002282:	6145                	addi	sp,sp,48
10002284:	8082                	ret

10002286 <prvHeapInit>:
    return pv;
}
/*-----------------------------------------------------------*/

static void prvHeapInit( void ) /* PRIVILEGED_FUNCTION */
{
10002286:	1101                	addi	sp,sp,-32
10002288:	ce06                	sw	ra,28(sp)
1000228a:	cc22                	sw	s0,24(sp)
1000228c:	1000                	addi	s0,sp,32
    BlockLink_t * pxFirstFreeBlock;
    portPOINTER_SIZE_TYPE uxStartAddress, uxEndAddress;
    size_t xTotalHeapSize = configTOTAL_HEAP_SIZE;
1000228e:	67c1                	lui	a5,0x10
10002290:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Ldebug_info0+0x20a6>
10002294:	fef42423          	sw	a5,-24(s0)

    /* Ensure the heap starts on a correctly aligned boundary. */
    uxStartAddress = ( portPOINTER_SIZE_TYPE ) ucHeap;
10002298:	1000c7b7          	lui	a5,0x1000c
1000229c:	49878793          	addi	a5,a5,1176 # 1000c498 <ucHeap>
100022a0:	fef42623          	sw	a5,-20(s0)

    if( ( uxStartAddress & portBYTE_ALIGNMENT_MASK ) != 0 )
100022a4:	fec42783          	lw	a5,-20(s0)
100022a8:	8bbd                	andi	a5,a5,15
100022aa:	c79d                	beqz	a5,100022d8 <.L29>
    {
        uxStartAddress += ( portBYTE_ALIGNMENT - 1 );
100022ac:	fec42783          	lw	a5,-20(s0)
100022b0:	07bd                	addi	a5,a5,15
100022b2:	fef42623          	sw	a5,-20(s0)
        uxStartAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
100022b6:	fec42783          	lw	a5,-20(s0)
100022ba:	9bc1                	andi	a5,a5,-16
100022bc:	fef42623          	sw	a5,-20(s0)
        xTotalHeapSize -= ( size_t ) ( uxStartAddress - ( portPOINTER_SIZE_TYPE ) ucHeap );
100022c0:	fe842703          	lw	a4,-24(s0)
100022c4:	fec42783          	lw	a5,-20(s0)
100022c8:	8f1d                	sub	a4,a4,a5
100022ca:	1000c7b7          	lui	a5,0x1000c
100022ce:	49878793          	addi	a5,a5,1176 # 1000c498 <ucHeap>
100022d2:	97ba                	add	a5,a5,a4
100022d4:	fef42423          	sw	a5,-24(s0)

100022d8 <.L29>:
    }
    #endif

    /* xStart is used to hold a pointer to the first item in the list of free
     * blocks.  The void cast is used to prevent compiler warnings. */
    xStart.pxNextFreeBlock = ( void * ) heapPROTECT_BLOCK_POINTER( uxStartAddress );
100022d8:	fec42703          	lw	a4,-20(s0)
100022dc:	1001c7b7          	lui	a5,0x1001c
100022e0:	08c78793          	addi	a5,a5,140 # 1001c08c <xStart>
100022e4:	c398                	sw	a4,0(a5)
    xStart.xBlockSize = ( size_t ) 0;
100022e6:	1001c7b7          	lui	a5,0x1001c
100022ea:	08c78793          	addi	a5,a5,140 # 1001c08c <xStart>
100022ee:	0007a223          	sw	zero,4(a5)

    /* pxEnd is used to mark the end of the list of free blocks and is inserted
     * at the end of the heap space. */
    uxEndAddress = uxStartAddress + ( portPOINTER_SIZE_TYPE ) xTotalHeapSize;
100022f2:	fec42703          	lw	a4,-20(s0)
100022f6:	fe842783          	lw	a5,-24(s0)
100022fa:	97ba                	add	a5,a5,a4
100022fc:	fef42223          	sw	a5,-28(s0)
    uxEndAddress -= ( portPOINTER_SIZE_TYPE ) xHeapStructSize;
10002300:	47c1                	li	a5,16
10002302:	fe442703          	lw	a4,-28(s0)
10002306:	40f707b3          	sub	a5,a4,a5
1000230a:	fef42223          	sw	a5,-28(s0)
    uxEndAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
1000230e:	fe442783          	lw	a5,-28(s0)
10002312:	9bc1                	andi	a5,a5,-16
10002314:	fef42223          	sw	a5,-28(s0)
    pxEnd = ( BlockLink_t * ) uxEndAddress;
10002318:	fe442703          	lw	a4,-28(s0)
1000231c:	1001c7b7          	lui	a5,0x1001c
10002320:	08e7aa23          	sw	a4,148(a5) # 1001c094 <pxEnd>
    pxEnd->xBlockSize = 0;
10002324:	1001c7b7          	lui	a5,0x1001c
10002328:	0947a783          	lw	a5,148(a5) # 1001c094 <pxEnd>
1000232c:	0007a223          	sw	zero,4(a5)
    pxEnd->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10002330:	1001c7b7          	lui	a5,0x1001c
10002334:	0947a783          	lw	a5,148(a5) # 1001c094 <pxEnd>
10002338:	0007a023          	sw	zero,0(a5)

    /* To start with there is a single free block that is sized to take up the
     * entire heap space, minus the space taken by pxEnd. */
    pxFirstFreeBlock = ( BlockLink_t * ) uxStartAddress;
1000233c:	fec42783          	lw	a5,-20(s0)
10002340:	fef42023          	sw	a5,-32(s0)
    pxFirstFreeBlock->xBlockSize = ( size_t ) ( uxEndAddress - ( portPOINTER_SIZE_TYPE ) pxFirstFreeBlock );
10002344:	fe042783          	lw	a5,-32(s0)
10002348:	fe442703          	lw	a4,-28(s0)
1000234c:	8f1d                	sub	a4,a4,a5
1000234e:	fe042783          	lw	a5,-32(s0)
10002352:	c3d8                	sw	a4,4(a5)
    pxFirstFreeBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002354:	1001c7b7          	lui	a5,0x1001c
10002358:	0947a703          	lw	a4,148(a5) # 1001c094 <pxEnd>
1000235c:	fe042783          	lw	a5,-32(s0)
10002360:	c398                	sw	a4,0(a5)

    /* Only one block exists - and it covers the entire usable heap space. */
    xMinimumEverFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10002362:	fe042783          	lw	a5,-32(s0)
10002366:	43d8                	lw	a4,4(a5)
10002368:	1001c7b7          	lui	a5,0x1001c
1000236c:	08e7ae23          	sw	a4,156(a5) # 1001c09c <xMinimumEverFreeBytesRemaining>
    xFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10002370:	fe042783          	lw	a5,-32(s0)
10002374:	43d8                	lw	a4,4(a5)
10002376:	1001c7b7          	lui	a5,0x1001c
1000237a:	08e7ac23          	sw	a4,152(a5) # 1001c098 <xFreeBytesRemaining>
}
1000237e:	0001                	nop
10002380:	40f2                	lw	ra,28(sp)
10002382:	4462                	lw	s0,24(sp)
10002384:	6105                	addi	sp,sp,32
10002386:	8082                	ret

10002388 <prvInsertBlockIntoFreeList>:
/*-----------------------------------------------------------*/

static void prvInsertBlockIntoFreeList( BlockLink_t * pxBlockToInsert ) /* PRIVILEGED_FUNCTION */
{
10002388:	7179                	addi	sp,sp,-48
1000238a:	d606                	sw	ra,44(sp)
1000238c:	d422                	sw	s0,40(sp)
1000238e:	1800                	addi	s0,sp,48
10002390:	fca42e23          	sw	a0,-36(s0)
    BlockLink_t * pxIterator;
    uint8_t * puc;

    /* Iterate through the list until a block is found that has a higher address
     * than the block being inserted. */
    for( pxIterator = &xStart; heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) < pxBlockToInsert; pxIterator = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10002394:	1001c7b7          	lui	a5,0x1001c
10002398:	08c78793          	addi	a5,a5,140 # 1001c08c <xStart>
1000239c:	fef42623          	sw	a5,-20(s0)
100023a0:	a031                	j	100023ac <.L31>

100023a2 <.L32>:
100023a2:	fec42783          	lw	a5,-20(s0)
100023a6:	439c                	lw	a5,0(a5)
100023a8:	fef42623          	sw	a5,-20(s0)

100023ac <.L31>:
100023ac:	fec42783          	lw	a5,-20(s0)
100023b0:	439c                	lw	a5,0(a5)
100023b2:	fdc42703          	lw	a4,-36(s0)
100023b6:	fee7e6e3          	bltu	a5,a4,100023a2 <.L32>
        heapVALIDATE_BLOCK_POINTER( pxIterator );
    }

    /* Do the block being inserted, and the block it is being inserted after
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxIterator;
100023ba:	fec42783          	lw	a5,-20(s0)
100023be:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxIterator->xBlockSize ) == ( uint8_t * ) pxBlockToInsert )
100023c2:	fec42783          	lw	a5,-20(s0)
100023c6:	43dc                	lw	a5,4(a5)
100023c8:	fe842703          	lw	a4,-24(s0)
100023cc:	97ba                	add	a5,a5,a4
100023ce:	fdc42703          	lw	a4,-36(s0)
100023d2:	02f71063          	bne	a4,a5,100023f2 <.L33>
    {
        pxIterator->xBlockSize += pxBlockToInsert->xBlockSize;
100023d6:	fec42783          	lw	a5,-20(s0)
100023da:	43d8                	lw	a4,4(a5)
100023dc:	fdc42783          	lw	a5,-36(s0)
100023e0:	43dc                	lw	a5,4(a5)
100023e2:	973e                	add	a4,a4,a5
100023e4:	fec42783          	lw	a5,-20(s0)
100023e8:	c3d8                	sw	a4,4(a5)
        pxBlockToInsert = pxIterator;
100023ea:	fec42783          	lw	a5,-20(s0)
100023ee:	fcf42e23          	sw	a5,-36(s0)

100023f2 <.L33>:
        mtCOVERAGE_TEST_MARKER();
    }

    /* Do the block being inserted, and the block it is being inserted before
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxBlockToInsert;
100023f2:	fdc42783          	lw	a5,-36(s0)
100023f6:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxBlockToInsert->xBlockSize ) == ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
100023fa:	fdc42783          	lw	a5,-36(s0)
100023fe:	43dc                	lw	a5,4(a5)
10002400:	fe842703          	lw	a4,-24(s0)
10002404:	973e                	add	a4,a4,a5
10002406:	fec42783          	lw	a5,-20(s0)
1000240a:	439c                	lw	a5,0(a5)
1000240c:	04f71663          	bne	a4,a5,10002458 <.L34>
    {
        if( heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) != pxEnd )
10002410:	fec42783          	lw	a5,-20(s0)
10002414:	4398                	lw	a4,0(a5)
10002416:	1001c7b7          	lui	a5,0x1001c
1000241a:	0947a783          	lw	a5,148(a5) # 1001c094 <pxEnd>
1000241e:	02f70563          	beq	a4,a5,10002448 <.L35>
        {
            /* Form one big block from the two blocks. */
            pxBlockToInsert->xBlockSize += heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->xBlockSize;
10002422:	fdc42783          	lw	a5,-36(s0)
10002426:	43d8                	lw	a4,4(a5)
10002428:	fec42783          	lw	a5,-20(s0)
1000242c:	439c                	lw	a5,0(a5)
1000242e:	43dc                	lw	a5,4(a5)
10002430:	973e                	add	a4,a4,a5
10002432:	fdc42783          	lw	a5,-36(s0)
10002436:	c3d8                	sw	a4,4(a5)
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->pxNextFreeBlock;
10002438:	fec42783          	lw	a5,-20(s0)
1000243c:	439c                	lw	a5,0(a5)
1000243e:	4398                	lw	a4,0(a5)
10002440:	fdc42783          	lw	a5,-36(s0)
10002444:	c398                	sw	a4,0(a5)
10002446:	a839                	j	10002464 <.L36>

10002448 <.L35>:
        }
        else
        {
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002448:	1001c7b7          	lui	a5,0x1001c
1000244c:	0947a703          	lw	a4,148(a5) # 1001c094 <pxEnd>
10002450:	fdc42783          	lw	a5,-36(s0)
10002454:	c398                	sw	a4,0(a5)
10002456:	a039                	j	10002464 <.L36>

10002458 <.L34>:
        }
    }
    else
    {
        pxBlockToInsert->pxNextFreeBlock = pxIterator->pxNextFreeBlock;
10002458:	fec42783          	lw	a5,-20(s0)
1000245c:	4398                	lw	a4,0(a5)
1000245e:	fdc42783          	lw	a5,-36(s0)
10002462:	c398                	sw	a4,0(a5)

10002464 <.L36>:

    /* If the block being inserted plugged a gap, so was merged with the block
     * before and the block after, then it's pxNextFreeBlock pointer will have
     * already been set, and should not be set here as that would make it point
     * to itself. */
    if( pxIterator != pxBlockToInsert )
10002464:	fec42703          	lw	a4,-20(s0)
10002468:	fdc42783          	lw	a5,-36(s0)
1000246c:	00f70763          	beq	a4,a5,1000247a <.L38>
    {
        pxIterator->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxBlockToInsert );
10002470:	fec42783          	lw	a5,-20(s0)
10002474:	fdc42703          	lw	a4,-36(s0)
10002478:	c398                	sw	a4,0(a5)

1000247a <.L38>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
1000247a:	0001                	nop
1000247c:	50b2                	lw	ra,44(sp)
1000247e:	5422                	lw	s0,40(sp)
10002480:	6145                	addi	sp,sp,48
10002482:	8082                	ret

10002484 <prvCreateTask>:
                                  const char * const pcName,
                                  const configSTACK_DEPTH_TYPE uxStackDepth,
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask )
    {
10002484:	7139                	addi	sp,sp,-64
10002486:	de06                	sw	ra,60(sp)
10002488:	dc22                	sw	s0,56(sp)
1000248a:	0080                	addi	s0,sp,64
1000248c:	fca42e23          	sw	a0,-36(s0)
10002490:	fcb42c23          	sw	a1,-40(s0)
10002494:	fcc42a23          	sw	a2,-44(s0)
10002498:	fcd42823          	sw	a3,-48(s0)
1000249c:	fce42623          	sw	a4,-52(s0)
100024a0:	fcf42423          	sw	a5,-56(s0)

100024a4 <.LBB2>:

            /* Allocate space for the stack used by the task being created. */
            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxStack = pvPortMallocStack( ( ( ( size_t ) uxStackDepth ) * sizeof( StackType_t ) ) );
100024a4:	fd442783          	lw	a5,-44(s0)
100024a8:	078a                	slli	a5,a5,0x2
100024aa:	853e                	mv	a0,a5
100024ac:	3699                	jal	10001ff2 <pvPortMalloc>
100024ae:	fea42423          	sw	a0,-24(s0)

            if( pxStack != NULL )
100024b2:	fe842783          	lw	a5,-24(s0)
100024b6:	cb95                	beqz	a5,100024ea <.L2>
            {
                /* Allocate space for the TCB. */
                /* MISRA Ref 11.5.1 [Malloc memory assignment] */
                /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                /* coverity[misra_c_2012_rule_11_5_violation] */
                pxNewTCB = ( TCB_t * ) pvPortMalloc( sizeof( TCB_t ) );
100024b8:	05c00513          	li	a0,92
100024bc:	3e1d                	jal	10001ff2 <pvPortMalloc>
100024be:	fea42623          	sw	a0,-20(s0)

                if( pxNewTCB != NULL )
100024c2:	fec42783          	lw	a5,-20(s0)
100024c6:	cf91                	beqz	a5,100024e2 <.L3>
                {
                    ( void ) memset( ( void * ) pxNewTCB, 0x00, sizeof( TCB_t ) );
100024c8:	05c00613          	li	a2,92
100024cc:	4581                	li	a1,0
100024ce:	fec42503          	lw	a0,-20(s0)
100024d2:	139060ef          	jal	10008e0a <memset>

                    /* Store the stack location in the TCB. */
                    pxNewTCB->pxStack = pxStack;
100024d6:	fec42783          	lw	a5,-20(s0)
100024da:	fe842703          	lw	a4,-24(s0)
100024de:	db98                	sw	a4,48(a5)
100024e0:	a039                	j	100024ee <.L4>

100024e2 <.L3>:
                }
                else
                {
                    /* The stack cannot be used as the TCB was not created.  Free
                     * it again. */
                    vPortFreeStack( pxStack );
100024e2:	fe842503          	lw	a0,-24(s0)
100024e6:	3311                	jal	100021ea <vPortFree>
100024e8:	a019                	j	100024ee <.L4>

100024ea <.L2>:
                }
            }
            else
            {
                pxNewTCB = NULL;
100024ea:	fe042623          	sw	zero,-20(s0)

100024ee <.L4>:
            }
        }
        #endif /* portSTACK_GROWTH */

        if( pxNewTCB != NULL )
100024ee:	fec42783          	lw	a5,-20(s0)
100024f2:	c38d                	beqz	a5,10002514 <.L5>
                 * task was created dynamically in case it is later deleted. */
                pxNewTCB->ucStaticallyAllocated = tskDYNAMICALLY_ALLOCATED_STACK_AND_TCB;
            }
            #endif /* tskSTATIC_AND_DYNAMIC_ALLOCATION_POSSIBLE */

            prvInitialiseNewTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask, pxNewTCB, NULL );
100024f4:	4881                	li	a7,0
100024f6:	fec42803          	lw	a6,-20(s0)
100024fa:	fc842783          	lw	a5,-56(s0)
100024fe:	fcc42703          	lw	a4,-52(s0)
10002502:	fd042683          	lw	a3,-48(s0)
10002506:	fd442603          	lw	a2,-44(s0)
1000250a:	fd842583          	lw	a1,-40(s0)
1000250e:	fdc42503          	lw	a0,-36(s0)
10002512:	289d                	jal	10002588 <prvInitialiseNewTask>

10002514 <.L5>:
        }

        return pxNewTCB;
10002514:	fec42783          	lw	a5,-20(s0)
    }
10002518:	853e                	mv	a0,a5
1000251a:	50f2                	lw	ra,60(sp)
1000251c:	5462                	lw	s0,56(sp)
1000251e:	6121                	addi	sp,sp,64
10002520:	8082                	ret

10002522 <xTaskCreate>:
                            const char * const pcName,
                            const configSTACK_DEPTH_TYPE uxStackDepth,
                            void * const pvParameters,
                            UBaseType_t uxPriority,
                            TaskHandle_t * const pxCreatedTask )
    {
10002522:	7139                	addi	sp,sp,-64
10002524:	de06                	sw	ra,60(sp)
10002526:	dc22                	sw	s0,56(sp)
10002528:	0080                	addi	s0,sp,64
1000252a:	fca42e23          	sw	a0,-36(s0)
1000252e:	fcb42c23          	sw	a1,-40(s0)
10002532:	fcc42a23          	sw	a2,-44(s0)
10002536:	fcd42823          	sw	a3,-48(s0)
1000253a:	fce42623          	sw	a4,-52(s0)
1000253e:	fcf42423          	sw	a5,-56(s0)
        TCB_t * pxNewTCB;
        BaseType_t xReturn;

        traceENTER_xTaskCreate( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );

        pxNewTCB = prvCreateTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );
10002542:	fc842783          	lw	a5,-56(s0)
10002546:	fcc42703          	lw	a4,-52(s0)
1000254a:	fd042683          	lw	a3,-48(s0)
1000254e:	fd442603          	lw	a2,-44(s0)
10002552:	fd842583          	lw	a1,-40(s0)
10002556:	fdc42503          	lw	a0,-36(s0)
1000255a:	372d                	jal	10002484 <prvCreateTask>
1000255c:	fea42423          	sw	a0,-24(s0)

        if( pxNewTCB != NULL )
10002560:	fe842783          	lw	a5,-24(s0)
10002564:	cb81                	beqz	a5,10002574 <.L8>
                /* Set the task's affinity before scheduling it. */
                pxNewTCB->uxCoreAffinityMask = configTASK_DEFAULT_CORE_AFFINITY;
            }
            #endif

            prvAddNewTaskToReadyList( pxNewTCB );
10002566:	fe842503          	lw	a0,-24(s0)
1000256a:	22ad                	jal	100026d4 <prvAddNewTaskToReadyList>
            xReturn = pdPASS;
1000256c:	4785                	li	a5,1
1000256e:	fef42623          	sw	a5,-20(s0)
10002572:	a021                	j	1000257a <.L9>

10002574 <.L8>:
        }
        else
        {
            xReturn = errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
10002574:	57fd                	li	a5,-1
10002576:	fef42623          	sw	a5,-20(s0)

1000257a <.L9>:
        }

        traceRETURN_xTaskCreate( xReturn );

        return xReturn;
1000257a:	fec42783          	lw	a5,-20(s0)
    }
1000257e:	853e                	mv	a0,a5
10002580:	50f2                	lw	ra,60(sp)
10002582:	5462                	lw	s0,56(sp)
10002584:	6121                	addi	sp,sp,64
10002586:	8082                	ret

10002588 <prvInitialiseNewTask>:
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask,
                                  TCB_t * pxNewTCB,
                                  const MemoryRegion_t * const xRegions )
{
10002588:	7139                	addi	sp,sp,-64
1000258a:	de06                	sw	ra,60(sp)
1000258c:	dc22                	sw	s0,56(sp)
1000258e:	0080                	addi	s0,sp,64
10002590:	fca42e23          	sw	a0,-36(s0)
10002594:	fcb42c23          	sw	a1,-40(s0)
10002598:	fcc42a23          	sw	a2,-44(s0)
1000259c:	fcd42823          	sw	a3,-48(s0)
100025a0:	fce42623          	sw	a4,-52(s0)
100025a4:	fcf42423          	sw	a5,-56(s0)
100025a8:	fd042223          	sw	a6,-60(s0)
100025ac:	fd142023          	sw	a7,-64(s0)

    /* Avoid dependency on memset() if it is not required. */
    #if ( tskSET_NEW_STACKS_TO_KNOWN_VALUE == 1 )
    {
        /* Fill the stack with a known value to assist debugging. */
        ( void ) memset( pxNewTCB->pxStack, ( int ) tskSTACK_FILL_BYTE, ( size_t ) uxStackDepth * sizeof( StackType_t ) );
100025b0:	fc442783          	lw	a5,-60(s0)
100025b4:	5b98                	lw	a4,48(a5)
100025b6:	fd442783          	lw	a5,-44(s0)
100025ba:	078a                	slli	a5,a5,0x2
100025bc:	863e                	mv	a2,a5
100025be:	0a500593          	li	a1,165
100025c2:	853a                	mv	a0,a4
100025c4:	047060ef          	jal	10008e0a <memset>
     * grows from high memory to low (as per the 80x86) or vice versa.
     * portSTACK_GROWTH is used to make the result positive or negative as required
     * by the port. */
    #if ( portSTACK_GROWTH < 0 )
    {
        pxTopOfStack = &( pxNewTCB->pxStack[ uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 ] );
100025c8:	fc442783          	lw	a5,-60(s0)
100025cc:	5b98                	lw	a4,48(a5)
100025ce:	fd442683          	lw	a3,-44(s0)
100025d2:	400007b7          	lui	a5,0x40000
100025d6:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2fefffff>
100025d8:	97b6                	add	a5,a5,a3
100025da:	078a                	slli	a5,a5,0x2
100025dc:	97ba                	add	a5,a5,a4
100025de:	fef42423          	sw	a5,-24(s0)
        pxTopOfStack = ( StackType_t * ) ( ( ( portPOINTER_SIZE_TYPE ) pxTopOfStack ) & ( ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK ) ) );
100025e2:	fe842783          	lw	a5,-24(s0)
100025e6:	9bc1                	andi	a5,a5,-16
100025e8:	fef42423          	sw	a5,-24(s0)
        pxNewTCB->pxEndOfStack = pxNewTCB->pxStack + ( uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 );
    }
    #endif /* portSTACK_GROWTH */

    /* Store the task name in the TCB. */
    if( pcName != NULL )
100025ec:	fd842783          	lw	a5,-40(s0)
100025f0:	cbb1                	beqz	a5,10002644 <.L12>
    {
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
100025f2:	fe042623          	sw	zero,-20(s0)
100025f6:	a825                	j	1000262e <.L13>

100025f8 <.L16>:
        {
            pxNewTCB->pcTaskName[ x ] = pcName[ x ];
100025f8:	fd842703          	lw	a4,-40(s0)
100025fc:	fec42783          	lw	a5,-20(s0)
10002600:	97ba                	add	a5,a5,a4
10002602:	0007c703          	lbu	a4,0(a5)
10002606:	fc442683          	lw	a3,-60(s0)
1000260a:	fec42783          	lw	a5,-20(s0)
1000260e:	97b6                	add	a5,a5,a3
10002610:	02e78a23          	sb	a4,52(a5)

            /* Don't copy all configMAX_TASK_NAME_LEN if the string is shorter than
             * configMAX_TASK_NAME_LEN characters just in case the memory after the
             * string is not accessible (extremely unlikely). */
            if( pcName[ x ] == ( char ) 0x00 )
10002614:	fd842703          	lw	a4,-40(s0)
10002618:	fec42783          	lw	a5,-20(s0)
1000261c:	97ba                	add	a5,a5,a4
1000261e:	0007c783          	lbu	a5,0(a5)
10002622:	cf81                	beqz	a5,1000263a <.L19>
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
10002624:	fec42783          	lw	a5,-20(s0)
10002628:	0785                	addi	a5,a5,1
1000262a:	fef42623          	sw	a5,-20(s0)

1000262e <.L13>:
1000262e:	fec42703          	lw	a4,-20(s0)
10002632:	47bd                	li	a5,15
10002634:	fce7f2e3          	bgeu	a5,a4,100025f8 <.L16>
10002638:	a011                	j	1000263c <.L15>

1000263a <.L19>:
            {
                break;
1000263a:	0001                	nop

1000263c <.L15>:
            }
        }

        /* Ensure the name string is terminated in the case that the string length
         * was greater or equal to configMAX_TASK_NAME_LEN. */
        pxNewTCB->pcTaskName[ configMAX_TASK_NAME_LEN - 1U ] = '\0';
1000263c:	fc442783          	lw	a5,-60(s0)
10002640:	040781a3          	sb	zero,67(a5)

10002644 <.L12>:
    }

    /* This is used as an array index so must ensure it's not too large. */
    configASSERT( uxPriority < configMAX_PRIORITIES );

    if( uxPriority >= ( UBaseType_t ) configMAX_PRIORITIES )
10002644:	fcc42703          	lw	a4,-52(s0)
10002648:	4799                	li	a5,6
1000264a:	00e7f563          	bgeu	a5,a4,10002654 <.L17>
    {
        uxPriority = ( UBaseType_t ) configMAX_PRIORITIES - ( UBaseType_t ) 1U;
1000264e:	4799                	li	a5,6
10002650:	fcf42623          	sw	a5,-52(s0)

10002654 <.L17>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxNewTCB->uxPriority = uxPriority;
10002654:	fc442783          	lw	a5,-60(s0)
10002658:	fcc42703          	lw	a4,-52(s0)
1000265c:	d7d8                	sw	a4,44(a5)
    #if ( configUSE_MUTEXES == 1 )
    {
        pxNewTCB->uxBasePriority = uxPriority;
1000265e:	fc442783          	lw	a5,-60(s0)
10002662:	fcc42703          	lw	a4,-52(s0)
10002666:	c7f8                	sw	a4,76(a5)
    }
    #endif /* configUSE_MUTEXES */

    vListInitialiseItem( &( pxNewTCB->xStateListItem ) );
10002668:	fc442783          	lw	a5,-60(s0)
1000266c:	0791                	addi	a5,a5,4
1000266e:	853e                	mv	a0,a5
10002670:	412010ef          	jal	10003a82 <vListInitialiseItem>
    vListInitialiseItem( &( pxNewTCB->xEventListItem ) );
10002674:	fc442783          	lw	a5,-60(s0)
10002678:	07e1                	addi	a5,a5,24
1000267a:	853e                	mv	a0,a5
1000267c:	406010ef          	jal	10003a82 <vListInitialiseItem>

    /* Set the pxNewTCB as a link back from the ListItem_t.  This is so we can get
     * back to  the containing TCB from a generic item in a list. */
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xStateListItem ), pxNewTCB );
10002680:	fc442783          	lw	a5,-60(s0)
10002684:	fc442703          	lw	a4,-60(s0)
10002688:	cb98                	sw	a4,16(a5)

    /* Event lists are always in priority order. */
    listSET_LIST_ITEM_VALUE( &( pxNewTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) uxPriority );
1000268a:	471d                	li	a4,7
1000268c:	fcc42783          	lw	a5,-52(s0)
10002690:	8f1d                	sub	a4,a4,a5
10002692:	fc442783          	lw	a5,-60(s0)
10002696:	cf98                	sw	a4,24(a5)
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xEventListItem ), pxNewTCB );
10002698:	fc442783          	lw	a5,-60(s0)
1000269c:	fc442703          	lw	a4,-60(s0)
100026a0:	d3d8                	sw	a4,36(a5)
            }
            #endif /* portSTACK_GROWTH */
        }
        #else /* portHAS_STACK_OVERFLOW_CHECKING */
        {
            pxNewTCB->pxTopOfStack = pxPortInitialiseStack( pxTopOfStack, pxTaskCode, pvParameters );
100026a2:	fd042603          	lw	a2,-48(s0)
100026a6:	fdc42583          	lw	a1,-36(s0)
100026aa:	fe842503          	lw	a0,-24(s0)
100026ae:	caaff0ef          	jal	10001b58 <pxPortInitialiseStack>
100026b2:	872a                	mv	a4,a0
100026b4:	fc442783          	lw	a5,-60(s0)
100026b8:	c398                	sw	a4,0(a5)
            pxNewTCB->uxTaskAttributes |= taskATTRIBUTE_IS_IDLE;
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES > 1 ) */

    if( pxCreatedTask != NULL )
100026ba:	fc842783          	lw	a5,-56(s0)
100026be:	c791                	beqz	a5,100026ca <.L20>
    {
        /* Pass the handle out in an anonymous way.  The handle can be used to
         * change the created task's priority, delete the created task, etc.*/
        *pxCreatedTask = ( TaskHandle_t ) pxNewTCB;
100026c0:	fc842783          	lw	a5,-56(s0)
100026c4:	fc442703          	lw	a4,-60(s0)
100026c8:	c398                	sw	a4,0(a5)

100026ca <.L20>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
100026ca:	0001                	nop
100026cc:	50f2                	lw	ra,60(sp)
100026ce:	5462                	lw	s0,56(sp)
100026d0:	6121                	addi	sp,sp,64
100026d2:	8082                	ret

100026d4 <prvAddNewTaskToReadyList>:
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )

    static void prvAddNewTaskToReadyList( TCB_t * pxNewTCB )
    {
100026d4:	7179                	addi	sp,sp,-48
100026d6:	d606                	sw	ra,44(sp)
100026d8:	d422                	sw	s0,40(sp)
100026da:	1800                	addi	s0,sp,48
100026dc:	fca42e23          	sw	a0,-36(s0)
        /* Ensure interrupts don't access the task lists while the lists are being
         * updated. */
        taskENTER_CRITICAL();
100026e0:	30047073          	csrci	mstatus,8
100026e4:	1000c7b7          	lui	a5,0x1000c
100026e8:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100026ec:	00178713          	addi	a4,a5,1
100026f0:	1000c7b7          	lui	a5,0x1000c
100026f4:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
        {
            uxCurrentNumberOfTasks = ( UBaseType_t ) ( uxCurrentNumberOfTasks + 1U );
100026f8:	1001c7b7          	lui	a5,0x1001c
100026fc:	1a87a783          	lw	a5,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
10002700:	00178713          	addi	a4,a5,1
10002704:	1001c7b7          	lui	a5,0x1001c
10002708:	1ae7a423          	sw	a4,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>

            if( pxCurrentTCB == NULL )
1000270c:	1001c7b7          	lui	a5,0x1001c
10002710:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002714:	e38d                	bnez	a5,10002736 <.L22>
            {
                /* There are no other tasks, or all the other tasks are in
                 * the suspended state - make this the current task. */
                pxCurrentTCB = pxNewTCB;
10002716:	1001c7b7          	lui	a5,0x1001c
1000271a:	fdc42703          	lw	a4,-36(s0)
1000271e:	0ae7a423          	sw	a4,168(a5) # 1001c0a8 <pxCurrentTCB>

                if( uxCurrentNumberOfTasks == ( UBaseType_t ) 1 )
10002722:	1001c7b7          	lui	a5,0x1001c
10002726:	1a87a703          	lw	a4,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
1000272a:	4785                	li	a5,1
1000272c:	02f71a63          	bne	a4,a5,10002760 <.L23>
                {
                    /* This is the first task to be created so do the preliminary
                     * initialisation required.  We will not recover if this call
                     * fails, but we will report the failure. */
                    prvInitialiseTaskLists();
10002730:	7c5000ef          	jal	100036f4 <prvInitialiseTaskLists>
10002734:	a035                	j	10002760 <.L23>

10002736 <.L22>:
            else
            {
                /* If the scheduler is not already running, make this task the
                 * current task if it is the highest priority task to be created
                 * so far. */
                if( xSchedulerRunning == pdFALSE )
10002736:	1001c7b7          	lui	a5,0x1001c
1000273a:	1b47a783          	lw	a5,436(a5) # 1001c1b4 <xSchedulerRunning>
1000273e:	e38d                	bnez	a5,10002760 <.L23>
                {
                    if( pxCurrentTCB->uxPriority <= pxNewTCB->uxPriority )
10002740:	1001c7b7          	lui	a5,0x1001c
10002744:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002748:	57d8                	lw	a4,44(a5)
1000274a:	fdc42783          	lw	a5,-36(s0)
1000274e:	57dc                	lw	a5,44(a5)
10002750:	00e7e863          	bltu	a5,a4,10002760 <.L23>
                    {
                        pxCurrentTCB = pxNewTCB;
10002754:	1001c7b7          	lui	a5,0x1001c
10002758:	fdc42703          	lw	a4,-36(s0)
1000275c:	0ae7a423          	sw	a4,168(a5) # 1001c0a8 <pxCurrentTCB>

10002760 <.L23>:
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }

            uxTaskNumber++;
10002760:	1001c7b7          	lui	a5,0x1001c
10002764:	1c47a783          	lw	a5,452(a5) # 1001c1c4 <uxTaskNumber>
10002768:	00178713          	addi	a4,a5,1
1000276c:	1001c7b7          	lui	a5,0x1001c
10002770:	1ce7a223          	sw	a4,452(a5) # 1001c1c4 <uxTaskNumber>

            #if ( configUSE_TRACE_FACILITY == 1 )
            {
                /* Add a counter into the TCB for tracing only. */
                pxNewTCB->uxTCBNumber = uxTaskNumber;
10002774:	1001c7b7          	lui	a5,0x1001c
10002778:	1c47a703          	lw	a4,452(a5) # 1001c1c4 <uxTaskNumber>
1000277c:	fdc42783          	lw	a5,-36(s0)
10002780:	c3f8                	sw	a4,68(a5)
            }
            #endif /* configUSE_TRACE_FACILITY */
            traceTASK_CREATE( pxNewTCB );

            prvAddTaskToReadyList( pxNewTCB );
10002782:	fdc42783          	lw	a5,-36(s0)
10002786:	57dc                	lw	a5,44(a5)
10002788:	4705                	li	a4,1
1000278a:	00f71733          	sll	a4,a4,a5
1000278e:	1001c7b7          	lui	a5,0x1001c
10002792:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10002796:	8f5d                	or	a4,a4,a5
10002798:	1001c7b7          	lui	a5,0x1001c
1000279c:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

100027a0 <.LBB3>:
100027a0:	fdc42783          	lw	a5,-36(s0)
100027a4:	57d8                	lw	a4,44(a5)
100027a6:	1001c7b7          	lui	a5,0x1001c
100027aa:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
100027ae:	87ba                	mv	a5,a4
100027b0:	078a                	slli	a5,a5,0x2
100027b2:	97ba                	add	a5,a5,a4
100027b4:	078a                	slli	a5,a5,0x2
100027b6:	97b6                	add	a5,a5,a3
100027b8:	43dc                	lw	a5,4(a5)
100027ba:	fef42623          	sw	a5,-20(s0)
100027be:	fdc42783          	lw	a5,-36(s0)
100027c2:	fec42703          	lw	a4,-20(s0)
100027c6:	c798                	sw	a4,8(a5)
100027c8:	fec42783          	lw	a5,-20(s0)
100027cc:	4798                	lw	a4,8(a5)
100027ce:	fdc42783          	lw	a5,-36(s0)
100027d2:	c7d8                	sw	a4,12(a5)
100027d4:	fec42783          	lw	a5,-20(s0)
100027d8:	479c                	lw	a5,8(a5)
100027da:	fdc42703          	lw	a4,-36(s0)
100027de:	0711                	addi	a4,a4,4
100027e0:	c3d8                	sw	a4,4(a5)
100027e2:	fdc42783          	lw	a5,-36(s0)
100027e6:	00478713          	addi	a4,a5,4
100027ea:	fec42783          	lw	a5,-20(s0)
100027ee:	c798                	sw	a4,8(a5)
100027f0:	fdc42783          	lw	a5,-36(s0)
100027f4:	57d8                	lw	a4,44(a5)
100027f6:	87ba                	mv	a5,a4
100027f8:	078a                	slli	a5,a5,0x2
100027fa:	97ba                	add	a5,a5,a4
100027fc:	078a                	slli	a5,a5,0x2
100027fe:	1001c737          	lui	a4,0x1001c
10002802:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
10002806:	973e                	add	a4,a4,a5
10002808:	fdc42783          	lw	a5,-36(s0)
1000280c:	cbd8                	sw	a4,20(a5)
1000280e:	fdc42783          	lw	a5,-36(s0)
10002812:	57d8                	lw	a4,44(a5)
10002814:	1001c7b7          	lui	a5,0x1001c
10002818:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
1000281c:	87ba                	mv	a5,a4
1000281e:	078a                	slli	a5,a5,0x2
10002820:	97ba                	add	a5,a5,a4
10002822:	078a                	slli	a5,a5,0x2
10002824:	97b6                	add	a5,a5,a3
10002826:	439c                	lw	a5,0(a5)
10002828:	fdc42703          	lw	a4,-36(s0)
1000282c:	5758                	lw	a4,44(a4)
1000282e:	00178693          	addi	a3,a5,1
10002832:	1001c7b7          	lui	a5,0x1001c
10002836:	0ac78613          	addi	a2,a5,172 # 1001c0ac <pxReadyTasksLists>
1000283a:	87ba                	mv	a5,a4
1000283c:	078a                	slli	a5,a5,0x2
1000283e:	97ba                	add	a5,a5,a4
10002840:	078a                	slli	a5,a5,0x2
10002842:	97b2                	add	a5,a5,a2
10002844:	c394                	sw	a3,0(a5)

10002846 <.LBE3>:

            portSETUP_TCB( pxNewTCB );
        }
        taskEXIT_CRITICAL();
10002846:	1000c7b7          	lui	a5,0x1000c
1000284a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000284e:	fff78713          	addi	a4,a5,-1
10002852:	1000c7b7          	lui	a5,0x1000c
10002856:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
1000285a:	1000c7b7          	lui	a5,0x1000c
1000285e:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10002862:	e399                	bnez	a5,10002868 <.L24>
10002864:	30046073          	csrsi	mstatus,8

10002868 <.L24>:

        if( xSchedulerRunning != pdFALSE )
10002868:	1001c7b7          	lui	a5,0x1001c
1000286c:	1b47a783          	lw	a5,436(a5) # 1001c1b4 <xSchedulerRunning>
10002870:	cf89                	beqz	a5,1000288a <.L26>
        {
            /* If the created task is of a higher priority than the current task
             * then it should run now. */
            taskYIELD_ANY_CORE_IF_USING_PREEMPTION( pxNewTCB );
10002872:	1001c7b7          	lui	a5,0x1001c
10002876:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
1000287a:	57d8                	lw	a4,44(a5)
1000287c:	fdc42783          	lw	a5,-36(s0)
10002880:	57dc                	lw	a5,44(a5)
10002882:	00f77463          	bgeu	a4,a5,1000288a <.L26>
10002886:	00000073          	ecall

1000288a <.L26>:
        }
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
1000288a:	0001                	nop
1000288c:	50b2                	lw	ra,44(sp)
1000288e:	5422                	lw	s0,40(sp)
10002890:	6145                	addi	sp,sp,48
10002892:	8082                	ret

10002894 <vTaskDelete>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    void vTaskDelete( TaskHandle_t xTaskToDelete )
    {
10002894:	7179                	addi	sp,sp,-48
10002896:	d606                	sw	ra,44(sp)
10002898:	d422                	sw	s0,40(sp)
1000289a:	1800                	addi	s0,sp,48
1000289c:	fca42e23          	sw	a0,-36(s0)
        TCB_t * pxTCB;
        BaseType_t xDeleteTCBInIdleTask = pdFALSE;
100028a0:	fe042623          	sw	zero,-20(s0)
        BaseType_t xTaskIsRunningOrYielding;

        traceENTER_vTaskDelete( xTaskToDelete );

        taskENTER_CRITICAL();
100028a4:	30047073          	csrci	mstatus,8
100028a8:	1000c7b7          	lui	a5,0x1000c
100028ac:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100028b0:	00178713          	addi	a4,a5,1
100028b4:	1000c7b7          	lui	a5,0x1000c
100028b8:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
        {
            /* If null is passed in here then it is the calling task that is
             * being deleted. */
            pxTCB = prvGetTCBFromHandle( xTaskToDelete );
100028bc:	fdc42783          	lw	a5,-36(s0)
100028c0:	e791                	bnez	a5,100028cc <.L28>
100028c2:	1001c7b7          	lui	a5,0x1001c
100028c6:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100028ca:	a019                	j	100028d0 <.L29>

100028cc <.L28>:
100028cc:	fdc42783          	lw	a5,-36(s0)

100028d0 <.L29>:
100028d0:	fef42423          	sw	a5,-24(s0)
            configASSERT( pxTCB != NULL );

            /* Remove task from the ready/delayed list. */
            if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
100028d4:	fe842783          	lw	a5,-24(s0)
100028d8:	0791                	addi	a5,a5,4
100028da:	853e                	mv	a0,a5
100028dc:	2d4010ef          	jal	10003bb0 <uxListRemove>
100028e0:	87aa                	mv	a5,a0
100028e2:	e3a1                	bnez	a5,10002922 <.L30>
            {
                taskRESET_READY_PRIORITY( pxTCB->uxPriority );
100028e4:	fe842783          	lw	a5,-24(s0)
100028e8:	57d8                	lw	a4,44(a5)
100028ea:	1001c7b7          	lui	a5,0x1001c
100028ee:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
100028f2:	87ba                	mv	a5,a4
100028f4:	078a                	slli	a5,a5,0x2
100028f6:	97ba                	add	a5,a5,a4
100028f8:	078a                	slli	a5,a5,0x2
100028fa:	97b6                	add	a5,a5,a3
100028fc:	439c                	lw	a5,0(a5)
100028fe:	e395                	bnez	a5,10002922 <.L30>
10002900:	fe842783          	lw	a5,-24(s0)
10002904:	57dc                	lw	a5,44(a5)
10002906:	4705                	li	a4,1
10002908:	00f717b3          	sll	a5,a4,a5
1000290c:	fff7c713          	not	a4,a5
10002910:	1001c7b7          	lui	a5,0x1001c
10002914:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10002918:	8f7d                	and	a4,a4,a5
1000291a:	1001c7b7          	lui	a5,0x1001c
1000291e:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

10002922 <.L30>:
            {
                mtCOVERAGE_TEST_MARKER();
            }

            /* Is the task waiting on an event also? */
            if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10002922:	fe842783          	lw	a5,-24(s0)
10002926:	579c                	lw	a5,40(a5)
10002928:	c799                	beqz	a5,10002936 <.L31>
            {
                ( void ) uxListRemove( &( pxTCB->xEventListItem ) );
1000292a:	fe842783          	lw	a5,-24(s0)
1000292e:	07e1                	addi	a5,a5,24
10002930:	853e                	mv	a0,a5
10002932:	27e010ef          	jal	10003bb0 <uxListRemove>

10002936 <.L31>:

            /* Increment the uxTaskNumber also so kernel aware debuggers can
             * detect that the task lists need re-generating.  This is done before
             * portPRE_TASK_DELETE_HOOK() as in the Windows port that macro will
             * not return. */
            uxTaskNumber++;
10002936:	1001c7b7          	lui	a5,0x1001c
1000293a:	1c47a783          	lw	a5,452(a5) # 1001c1c4 <uxTaskNumber>
1000293e:	00178713          	addi	a4,a5,1
10002942:	1001c7b7          	lui	a5,0x1001c
10002946:	1ce7a223          	sw	a4,452(a5) # 1001c1c4 <uxTaskNumber>

            /* Use temp variable as distinct sequence points for reading volatile
             * variables prior to a logical operator to ensure compliance with
             * MISRA C 2012 Rule 13.5. */
            xTaskIsRunningOrYielding = taskTASK_IS_RUNNING_OR_SCHEDULED_TO_YIELD( pxTCB );
1000294a:	1001c7b7          	lui	a5,0x1001c
1000294e:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002952:	fe842703          	lw	a4,-24(s0)
10002956:	00f71463          	bne	a4,a5,1000295e <.L32>
1000295a:	4785                	li	a5,1
1000295c:	a011                	j	10002960 <.L33>

1000295e <.L32>:
1000295e:	4781                	li	a5,0

10002960 <.L33>:
10002960:	fef42223          	sw	a5,-28(s0)

            /* If the task is running (or yielding), we must add it to the
             * termination list so that an idle task can delete it when it is
             * no longer running. */
            if( ( xSchedulerRunning != pdFALSE ) && ( xTaskIsRunningOrYielding != pdFALSE ) )
10002964:	1001c7b7          	lui	a5,0x1001c
10002968:	1b47a783          	lw	a5,436(a5) # 1001c1b4 <xSchedulerRunning>
1000296c:	cf85                	beqz	a5,100029a4 <.L34>
1000296e:	fe442783          	lw	a5,-28(s0)
10002972:	cb8d                	beqz	a5,100029a4 <.L34>
                 * deleted. This cannot complete when the task is still running
                 * on a core, as a context switch to another task is required.
                 * Place the task in the termination list. The idle task will check
                 * the termination list and free up any memory allocated by the
                 * scheduler for the TCB and stack of the deleted task. */
                vListInsertEnd( &xTasksWaitingTermination, &( pxTCB->xStateListItem ) );
10002974:	fe842783          	lw	a5,-24(s0)
10002978:	0791                	addi	a5,a5,4
1000297a:	85be                	mv	a1,a5
1000297c:	1001c7b7          	lui	a5,0x1001c
10002980:	17c78513          	addi	a0,a5,380 # 1001c17c <xTasksWaitingTermination>
10002984:	11c010ef          	jal	10003aa0 <vListInsertEnd>

                /* Increment the ucTasksDeleted variable so the idle task knows
                 * there is a task that has been deleted and that it should therefore
                 * check the xTasksWaitingTermination list. */
                ++uxDeletedTasksWaitingCleanUp;
10002988:	1001c7b7          	lui	a5,0x1001c
1000298c:	1907a783          	lw	a5,400(a5) # 1001c190 <uxDeletedTasksWaitingCleanUp>
10002990:	00178713          	addi	a4,a5,1
10002994:	1001c7b7          	lui	a5,0x1001c
10002998:	18e7a823          	sw	a4,400(a5) # 1001c190 <uxDeletedTasksWaitingCleanUp>
                /* Call the delete hook before portPRE_TASK_DELETE_HOOK() as
                 * portPRE_TASK_DELETE_HOOK() does not return in the Win32 port. */
                traceTASK_DELETE( pxTCB );

                /* Delete the task TCB in idle task. */
                xDeleteTCBInIdleTask = pdTRUE;
1000299c:	4785                	li	a5,1
1000299e:	fef42623          	sw	a5,-20(s0)
100029a2:	a829                	j	100029bc <.L35>

100029a4 <.L34>:
                }
                #endif /* #if ( configNUMBER_OF_CORES > 1 ) */
            }
            else
            {
                --uxCurrentNumberOfTasks;
100029a4:	1001c7b7          	lui	a5,0x1001c
100029a8:	1a87a783          	lw	a5,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
100029ac:	fff78713          	addi	a4,a5,-1
100029b0:	1001c7b7          	lui	a5,0x1001c
100029b4:	1ae7a423          	sw	a4,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
                traceTASK_DELETE( pxTCB );

                /* Reset the next expected unblock time in case it referred to
                 * the task that has just been deleted. */
                prvResetNextTaskUnblockTime();
100029b8:	6a1000ef          	jal	10003858 <prvResetNextTaskUnblockTime>

100029bc <.L35>:
            }
        }
        taskEXIT_CRITICAL();
100029bc:	1000c7b7          	lui	a5,0x1000c
100029c0:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100029c4:	fff78713          	addi	a4,a5,-1
100029c8:	1000c7b7          	lui	a5,0x1000c
100029cc:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
100029d0:	1000c7b7          	lui	a5,0x1000c
100029d4:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100029d8:	e399                	bnez	a5,100029de <.L36>
100029da:	30046073          	csrsi	mstatus,8

100029de <.L36>:

        /* If the task is not deleting itself, call prvDeleteTCB from outside of
         * critical section. If a task deletes itself, prvDeleteTCB is called
         * from prvCheckTasksWaitingTermination which is called from Idle task. */
        if( xDeleteTCBInIdleTask != pdTRUE )
100029de:	fec42703          	lw	a4,-20(s0)
100029e2:	4785                	li	a5,1
100029e4:	00f70663          	beq	a4,a5,100029f0 <.L37>
        {
            prvDeleteTCB( pxTCB );
100029e8:	fe842503          	lw	a0,-24(s0)
100029ec:	643000ef          	jal	1000382e <prvDeleteTCB>

100029f0 <.L37>:

        /* Force a reschedule if it is the currently running task that has just
         * been deleted. */
        #if ( configNUMBER_OF_CORES == 1 )
        {
            if( xSchedulerRunning != pdFALSE )
100029f0:	1001c7b7          	lui	a5,0x1001c
100029f4:	1b47a783          	lw	a5,436(a5) # 1001c1b4 <xSchedulerRunning>
100029f8:	cb99                	beqz	a5,10002a0e <.L39>
            {
                if( pxTCB == pxCurrentTCB )
100029fa:	1001c7b7          	lui	a5,0x1001c
100029fe:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002a02:	fe842703          	lw	a4,-24(s0)
10002a06:	00f71463          	bne	a4,a5,10002a0e <.L39>
                {
                    configASSERT( uxSchedulerSuspended == 0 );
                    taskYIELD_WITHIN_API();
10002a0a:	00000073          	ecall

10002a0e <.L39>:
            }
        }
        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

        traceRETURN_vTaskDelete();
    }
10002a0e:	0001                	nop
10002a10:	50b2                	lw	ra,44(sp)
10002a12:	5422                	lw	s0,40(sp)
10002a14:	6145                	addi	sp,sp,48
10002a16:	8082                	ret

10002a18 <prvCreateIdleTasks>:

#endif /* ( ( INCLUDE_xTaskResumeFromISR == 1 ) && ( INCLUDE_vTaskSuspend == 1 ) ) */
/*-----------------------------------------------------------*/

static BaseType_t prvCreateIdleTasks( void )
{
10002a18:	7179                	addi	sp,sp,-48
10002a1a:	d606                	sw	ra,44(sp)
10002a1c:	d422                	sw	s0,40(sp)
10002a1e:	1800                	addi	s0,sp,48
    BaseType_t xReturn = pdPASS;
10002a20:	4785                	li	a5,1
10002a22:	fef42623          	sw	a5,-20(s0)
    BaseType_t xCoreID;
    char cIdleName[ configMAX_TASK_NAME_LEN ] = { 0 };
10002a26:	fc042823          	sw	zero,-48(s0)
10002a2a:	fc042a23          	sw	zero,-44(s0)
10002a2e:	fc042c23          	sw	zero,-40(s0)
10002a32:	fc042e23          	sw	zero,-36(s0)
    TaskFunction_t pxIdleTaskFunction = NULL;
10002a36:	fe042023          	sw	zero,-32(s0)
    UBaseType_t xIdleTaskNameIndex;

    /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
    /* coverity[misra_c_2012_rule_14_3_violation] */
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002a3a:	fe042223          	sw	zero,-28(s0)
10002a3e:	a825                	j	10002a76 <.L130>

10002a40 <.L133>:
    {
        /* MISRA Ref 18.1.1 [Configuration dependent bounds checking] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-181. */
        /* coverity[misra_c_2012_rule_18_1_violation] */
        cIdleName[ xIdleTaskNameIndex ] = configIDLE_TASK_NAME[ xIdleTaskNameIndex ];
10002a40:	1000a7b7          	lui	a5,0x1000a
10002a44:	d8878713          	addi	a4,a5,-632 # 10009d88 <.LC0>
10002a48:	fe442783          	lw	a5,-28(s0)
10002a4c:	97ba                	add	a5,a5,a4
10002a4e:	0007c703          	lbu	a4,0(a5)
10002a52:	fe442783          	lw	a5,-28(s0)
10002a56:	17c1                	addi	a5,a5,-16
10002a58:	97a2                	add	a5,a5,s0
10002a5a:	fee78023          	sb	a4,-32(a5)

        if( cIdleName[ xIdleTaskNameIndex ] == ( char ) 0x00 )
10002a5e:	fe442783          	lw	a5,-28(s0)
10002a62:	17c1                	addi	a5,a5,-16
10002a64:	97a2                	add	a5,a5,s0
10002a66:	fe07c783          	lbu	a5,-32(a5)
10002a6a:	cf81                	beqz	a5,10002a82 <.L139>
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002a6c:	fe442783          	lw	a5,-28(s0)
10002a70:	0785                	addi	a5,a5,1
10002a72:	fef42223          	sw	a5,-28(s0)

10002a76 <.L130>:
10002a76:	fe442703          	lw	a4,-28(s0)
10002a7a:	47b9                	li	a5,14
10002a7c:	fce7f2e3          	bgeu	a5,a4,10002a40 <.L133>
10002a80:	a011                	j	10002a84 <.L132>

10002a82 <.L139>:
        {
            break;
10002a82:	0001                	nop

10002a84 <.L132>:
            mtCOVERAGE_TEST_MARKER();
        }
    }

    /* Ensure null termination. */
    cIdleName[ xIdleTaskNameIndex ] = '\0';
10002a84:	fe442783          	lw	a5,-28(s0)
10002a88:	17c1                	addi	a5,a5,-16
10002a8a:	97a2                	add	a5,a5,s0
10002a8c:	fe078023          	sb	zero,-32(a5)

    /* Add each idle task at the lowest priority. */
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002a90:	fe042423          	sw	zero,-24(s0)
10002a94:	a0a1                	j	10002adc <.L134>

10002a96 <.L137>:
    {
        #if ( configNUMBER_OF_CORES == 1 )
        {
            pxIdleTaskFunction = &prvIdleTask;
10002a96:	100037b7          	lui	a5,0x10003
10002a9a:	6e478793          	addi	a5,a5,1764 # 100036e4 <prvIdleTask>
10002a9e:	fef42023          	sw	a5,-32(s0)
            }
        }
        #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
        {
            /* The Idle task is being created using dynamically allocated RAM. */
            xReturn = xTaskCreate( pxIdleTaskFunction,
10002aa2:	fe842783          	lw	a5,-24(s0)
10002aa6:	00279713          	slli	a4,a5,0x2
10002aaa:	1001c7b7          	lui	a5,0x1001c
10002aae:	1cc78793          	addi	a5,a5,460 # 1001c1cc <xIdleTaskHandles>
10002ab2:	97ba                	add	a5,a5,a4
10002ab4:	fd040593          	addi	a1,s0,-48
10002ab8:	4701                	li	a4,0
10002aba:	4681                	li	a3,0
10002abc:	6605                	lui	a2,0x1
10002abe:	fe042503          	lw	a0,-32(s0)
10002ac2:	3485                	jal	10002522 <xTaskCreate>
10002ac4:	fea42623          	sw	a0,-20(s0)
                                   &xIdleTaskHandles[ xCoreID ] );
        }
        #endif /* configSUPPORT_STATIC_ALLOCATION */

        /* Break the loop if any of the idle task is failed to be created. */
        if( xReturn != pdPASS )
10002ac8:	fec42703          	lw	a4,-20(s0)
10002acc:	4785                	li	a5,1
10002ace:	00f71c63          	bne	a4,a5,10002ae6 <.L140>
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002ad2:	fe842783          	lw	a5,-24(s0)
10002ad6:	0785                	addi	a5,a5,1
10002ad8:	fef42423          	sw	a5,-24(s0)

10002adc <.L134>:
10002adc:	fe842783          	lw	a5,-24(s0)
10002ae0:	faf05be3          	blez	a5,10002a96 <.L137>
10002ae4:	a011                	j	10002ae8 <.L136>

10002ae6 <.L140>:
        {
            break;
10002ae6:	0001                	nop

10002ae8 <.L136>:
            }
            #endif
        }
    }

    return xReturn;
10002ae8:	fec42783          	lw	a5,-20(s0)
}
10002aec:	853e                	mv	a0,a5
10002aee:	50b2                	lw	ra,44(sp)
10002af0:	5422                	lw	s0,40(sp)
10002af2:	6145                	addi	sp,sp,48
10002af4:	8082                	ret

10002af6 <vTaskStartScheduler>:

/*-----------------------------------------------------------*/

void vTaskStartScheduler( void )
{
10002af6:	1101                	addi	sp,sp,-32
10002af8:	ce06                	sw	ra,28(sp)
10002afa:	cc22                	sw	s0,24(sp)
10002afc:	1000                	addi	s0,sp,32
         * the number of bits as confNUMBER_OF_CORES. */
        configASSERT( ( sizeof( UBaseType_t ) * taskBITS_PER_BYTE ) >= configNUMBER_OF_CORES );
    }
    #endif /* #if ( configUSE_CORE_AFFINITY == 1 ) && ( configNUMBER_OF_CORES > 1 ) */

    xReturn = prvCreateIdleTasks();
10002afe:	3f29                	jal	10002a18 <prvCreateIdleTasks>
10002b00:	fea42623          	sw	a0,-20(s0)

    #if ( configUSE_TIMERS == 1 )
    {
        if( xReturn == pdPASS )
10002b04:	fec42703          	lw	a4,-20(s0)
10002b08:	4785                	li	a5,1
10002b0a:	00f71663          	bne	a4,a5,10002b16 <.L142>
        {
            xReturn = xTimerCreateTimerTask();
10002b0e:	116010ef          	jal	10003c24 <xTimerCreateTimerTask>
10002b12:	fea42623          	sw	a0,-20(s0)

10002b16 <.L142>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    #endif /* configUSE_TIMERS */

    if( xReturn == pdPASS )
10002b16:	fec42703          	lw	a4,-20(s0)
10002b1a:	4785                	li	a5,1
10002b1c:	02f71463          	bne	a4,a5,10002b44 <.L143>
        /* Interrupts are turned off here, to ensure a tick does not occur
         * before or during the call to xPortStartScheduler().  The stacks of
         * the created tasks contain a status word with interrupts switched on
         * so interrupts will automatically get re-enabled when the first task
         * starts to run. */
        portDISABLE_INTERRUPTS();
10002b20:	30047073          	csrci	mstatus,8
             * block specific to the task that will run first. */
            configSET_TLS_BLOCK( pxCurrentTCB->xTLSBlock );
        }
        #endif

        xNextTaskUnblockTime = portMAX_DELAY;
10002b24:	1001c7b7          	lui	a5,0x1001c
10002b28:	577d                	li	a4,-1
10002b2a:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
        xSchedulerRunning = pdTRUE;
10002b2e:	1001c7b7          	lui	a5,0x1001c
10002b32:	4705                	li	a4,1
10002b34:	1ae7aa23          	sw	a4,436(a5) # 1001c1b4 <xSchedulerRunning>
        xTickCount = ( TickType_t ) configINITIAL_TICK_COUNT;
10002b38:	1001c7b7          	lui	a5,0x1001c
10002b3c:	1a07a623          	sw	zero,428(a5) # 1001c1ac <xTickCount>
        /* Setting up the timer tick is hardware specific and thus in the
         * portable interface. */

        /* The return value for xPortStartScheduler is not required
         * hence using a void datatype. */
        ( void ) xPortStartScheduler();
10002b40:	008020ef          	jal	10004b48 <xPortStartScheduler>

10002b44 <.L143>:
     * meaning xIdleTaskHandles are not used anywhere else. */
    ( void ) xIdleTaskHandles;

    /* OpenOCD makes use of uxTopUsedPriority for thread debugging. Prevent uxTopUsedPriority
     * from getting optimized out as it is no longer used by the kernel. */
    ( void ) uxTopUsedPriority;
10002b44:	100097b7          	lui	a5,0x10009
10002b48:	2447a783          	lw	a5,580(a5) # 10009244 <__etext>

    traceRETURN_vTaskStartScheduler();
}
10002b4c:	0001                	nop
10002b4e:	40f2                	lw	ra,28(sp)
10002b50:	4462                	lw	s0,24(sp)
10002b52:	6105                	addi	sp,sp,32
10002b54:	8082                	ret

10002b56 <vTaskSuspendAll>:
    traceRETURN_vTaskEndScheduler();
}
/*----------------------------------------------------------*/

void vTaskSuspendAll( void )
{
10002b56:	1141                	addi	sp,sp,-16
10002b58:	c606                	sw	ra,12(sp)
10002b5a:	c422                	sw	s0,8(sp)
10002b5c:	0800                	addi	s0,sp,16
         * do not otherwise exhibit real time behaviour. */
        portSOFTWARE_BARRIER();

        /* The scheduler is suspended if uxSchedulerSuspended is non-zero.  An increment
         * is used to allow calls to vTaskSuspendAll() to nest. */
        uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended + 1U );
10002b5e:	1001c7b7          	lui	a5,0x1001c
10002b62:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
10002b66:	00178713          	addi	a4,a5,1
10002b6a:	1001c7b7          	lui	a5,0x1001c
10002b6e:	1ce7a823          	sw	a4,464(a5) # 1001c1d0 <uxSchedulerSuspended>
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_vTaskSuspendAll();
}
10002b72:	0001                	nop
10002b74:	40b2                	lw	ra,12(sp)
10002b76:	4422                	lw	s0,8(sp)
10002b78:	0141                	addi	sp,sp,16
10002b7a:	8082                	ret

10002b7c <xTaskResumeAll>:

#endif /* configUSE_TICKLESS_IDLE */
/*----------------------------------------------------------*/

BaseType_t xTaskResumeAll( void )
{
10002b7c:	7179                	addi	sp,sp,-48
10002b7e:	d606                	sw	ra,44(sp)
10002b80:	d422                	sw	s0,40(sp)
10002b82:	1800                	addi	s0,sp,48
    TCB_t * pxTCB = NULL;
10002b84:	fe042623          	sw	zero,-20(s0)
    BaseType_t xAlreadyYielded = pdFALSE;
10002b88:	fe042423          	sw	zero,-24(s0)
        /* It is possible that an ISR caused a task to be removed from an event
         * list while the scheduler was suspended.  If this was the case then the
         * removed task will have been added to the xPendingReadyList.  Once the
         * scheduler has been resumed it is safe to move all the pending ready
         * tasks from this list into their appropriate ready list. */
        taskENTER_CRITICAL();
10002b8c:	30047073          	csrci	mstatus,8
10002b90:	1000c7b7          	lui	a5,0x1000c
10002b94:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10002b98:	00178713          	addi	a4,a5,1
10002b9c:	1000c7b7          	lui	a5,0x1000c
10002ba0:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>

10002ba4 <.LBB15>:
        {
            const BaseType_t xCoreID = ( BaseType_t ) portGET_CORE_ID();
10002ba4:	fe042023          	sw	zero,-32(s0)

            /* If uxSchedulerSuspended is zero then this function does not match a
             * previous call to vTaskSuspendAll(). */
            configASSERT( uxSchedulerSuspended != 0U );

            uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended - 1U );
10002ba8:	1001c7b7          	lui	a5,0x1001c
10002bac:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
10002bb0:	fff78713          	addi	a4,a5,-1
10002bb4:	1001c7b7          	lui	a5,0x1001c
10002bb8:	1ce7a823          	sw	a4,464(a5) # 1001c1d0 <uxSchedulerSuspended>
            portRELEASE_TASK_LOCK( xCoreID );

            if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10002bbc:	1001c7b7          	lui	a5,0x1001c
10002bc0:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
10002bc4:	24079263          	bnez	a5,10002e08 <.L149>
            {
                if( uxCurrentNumberOfTasks > ( UBaseType_t ) 0U )
10002bc8:	1001c7b7          	lui	a5,0x1001c
10002bcc:	1a87a783          	lw	a5,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
10002bd0:	22078c63          	beqz	a5,10002e08 <.L149>
                {
                    /* Move any readied tasks from the pending list into the
                     * appropriate ready list. */
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
10002bd4:	aa4d                	j	10002d86 <.L150>

10002bd6 <.L154>:
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xPendingReadyList ) );
10002bd6:	1001c7b7          	lui	a5,0x1001c
10002bda:	16878793          	addi	a5,a5,360 # 1001c168 <xPendingReadyList>
10002bde:	47dc                	lw	a5,12(a5)
10002be0:	47dc                	lw	a5,12(a5)
10002be2:	fef42623          	sw	a5,-20(s0)

10002be6 <.LBB16>:
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10002be6:	fec42783          	lw	a5,-20(s0)
10002bea:	579c                	lw	a5,40(a5)
10002bec:	fcf42e23          	sw	a5,-36(s0)
10002bf0:	fec42783          	lw	a5,-20(s0)
10002bf4:	4fdc                	lw	a5,28(a5)
10002bf6:	fec42703          	lw	a4,-20(s0)
10002bfa:	5318                	lw	a4,32(a4)
10002bfc:	c798                	sw	a4,8(a5)
10002bfe:	fec42783          	lw	a5,-20(s0)
10002c02:	539c                	lw	a5,32(a5)
10002c04:	fec42703          	lw	a4,-20(s0)
10002c08:	4f58                	lw	a4,28(a4)
10002c0a:	c3d8                	sw	a4,4(a5)
10002c0c:	fdc42783          	lw	a5,-36(s0)
10002c10:	43d8                	lw	a4,4(a5)
10002c12:	fec42783          	lw	a5,-20(s0)
10002c16:	07e1                	addi	a5,a5,24
10002c18:	00f71863          	bne	a4,a5,10002c28 <.L151>
10002c1c:	fec42783          	lw	a5,-20(s0)
10002c20:	5398                	lw	a4,32(a5)
10002c22:	fdc42783          	lw	a5,-36(s0)
10002c26:	c3d8                	sw	a4,4(a5)

10002c28 <.L151>:
10002c28:	fec42783          	lw	a5,-20(s0)
10002c2c:	0207a423          	sw	zero,40(a5)
10002c30:	fdc42783          	lw	a5,-36(s0)
10002c34:	439c                	lw	a5,0(a5)
10002c36:	fff78713          	addi	a4,a5,-1
10002c3a:	fdc42783          	lw	a5,-36(s0)
10002c3e:	c398                	sw	a4,0(a5)

10002c40 <.LBB17>:
                        portMEMORY_BARRIER();
                        listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10002c40:	fec42783          	lw	a5,-20(s0)
10002c44:	4bdc                	lw	a5,20(a5)
10002c46:	fcf42c23          	sw	a5,-40(s0)
10002c4a:	fec42783          	lw	a5,-20(s0)
10002c4e:	479c                	lw	a5,8(a5)
10002c50:	fec42703          	lw	a4,-20(s0)
10002c54:	4758                	lw	a4,12(a4)
10002c56:	c798                	sw	a4,8(a5)
10002c58:	fec42783          	lw	a5,-20(s0)
10002c5c:	47dc                	lw	a5,12(a5)
10002c5e:	fec42703          	lw	a4,-20(s0)
10002c62:	4718                	lw	a4,8(a4)
10002c64:	c3d8                	sw	a4,4(a5)
10002c66:	fd842783          	lw	a5,-40(s0)
10002c6a:	43d8                	lw	a4,4(a5)
10002c6c:	fec42783          	lw	a5,-20(s0)
10002c70:	0791                	addi	a5,a5,4
10002c72:	00f71863          	bne	a4,a5,10002c82 <.L152>
10002c76:	fec42783          	lw	a5,-20(s0)
10002c7a:	47d8                	lw	a4,12(a5)
10002c7c:	fd842783          	lw	a5,-40(s0)
10002c80:	c3d8                	sw	a4,4(a5)

10002c82 <.L152>:
10002c82:	fec42783          	lw	a5,-20(s0)
10002c86:	0007aa23          	sw	zero,20(a5)
10002c8a:	fd842783          	lw	a5,-40(s0)
10002c8e:	439c                	lw	a5,0(a5)
10002c90:	fff78713          	addi	a4,a5,-1
10002c94:	fd842783          	lw	a5,-40(s0)
10002c98:	c398                	sw	a4,0(a5)

10002c9a <.LBE17>:
                        prvAddTaskToReadyList( pxTCB );
10002c9a:	fec42783          	lw	a5,-20(s0)
10002c9e:	57dc                	lw	a5,44(a5)
10002ca0:	4705                	li	a4,1
10002ca2:	00f71733          	sll	a4,a4,a5
10002ca6:	1001c7b7          	lui	a5,0x1001c
10002caa:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10002cae:	8f5d                	or	a4,a4,a5
10002cb0:	1001c7b7          	lui	a5,0x1001c
10002cb4:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

10002cb8 <.LBB18>:
10002cb8:	fec42783          	lw	a5,-20(s0)
10002cbc:	57d8                	lw	a4,44(a5)
10002cbe:	1001c7b7          	lui	a5,0x1001c
10002cc2:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
10002cc6:	87ba                	mv	a5,a4
10002cc8:	078a                	slli	a5,a5,0x2
10002cca:	97ba                	add	a5,a5,a4
10002ccc:	078a                	slli	a5,a5,0x2
10002cce:	97b6                	add	a5,a5,a3
10002cd0:	43dc                	lw	a5,4(a5)
10002cd2:	fcf42a23          	sw	a5,-44(s0)
10002cd6:	fec42783          	lw	a5,-20(s0)
10002cda:	fd442703          	lw	a4,-44(s0)
10002cde:	c798                	sw	a4,8(a5)
10002ce0:	fd442783          	lw	a5,-44(s0)
10002ce4:	4798                	lw	a4,8(a5)
10002ce6:	fec42783          	lw	a5,-20(s0)
10002cea:	c7d8                	sw	a4,12(a5)
10002cec:	fd442783          	lw	a5,-44(s0)
10002cf0:	479c                	lw	a5,8(a5)
10002cf2:	fec42703          	lw	a4,-20(s0)
10002cf6:	0711                	addi	a4,a4,4
10002cf8:	c3d8                	sw	a4,4(a5)
10002cfa:	fec42783          	lw	a5,-20(s0)
10002cfe:	00478713          	addi	a4,a5,4
10002d02:	fd442783          	lw	a5,-44(s0)
10002d06:	c798                	sw	a4,8(a5)
10002d08:	fec42783          	lw	a5,-20(s0)
10002d0c:	57d8                	lw	a4,44(a5)
10002d0e:	87ba                	mv	a5,a4
10002d10:	078a                	slli	a5,a5,0x2
10002d12:	97ba                	add	a5,a5,a4
10002d14:	078a                	slli	a5,a5,0x2
10002d16:	1001c737          	lui	a4,0x1001c
10002d1a:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
10002d1e:	973e                	add	a4,a4,a5
10002d20:	fec42783          	lw	a5,-20(s0)
10002d24:	cbd8                	sw	a4,20(a5)
10002d26:	fec42783          	lw	a5,-20(s0)
10002d2a:	57d8                	lw	a4,44(a5)
10002d2c:	1001c7b7          	lui	a5,0x1001c
10002d30:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
10002d34:	87ba                	mv	a5,a4
10002d36:	078a                	slli	a5,a5,0x2
10002d38:	97ba                	add	a5,a5,a4
10002d3a:	078a                	slli	a5,a5,0x2
10002d3c:	97b6                	add	a5,a5,a3
10002d3e:	439c                	lw	a5,0(a5)
10002d40:	fec42703          	lw	a4,-20(s0)
10002d44:	5758                	lw	a4,44(a4)
10002d46:	00178693          	addi	a3,a5,1
10002d4a:	1001c7b7          	lui	a5,0x1001c
10002d4e:	0ac78613          	addi	a2,a5,172 # 1001c0ac <pxReadyTasksLists>
10002d52:	87ba                	mv	a5,a4
10002d54:	078a                	slli	a5,a5,0x2
10002d56:	97ba                	add	a5,a5,a4
10002d58:	078a                	slli	a5,a5,0x2
10002d5a:	97b2                	add	a5,a5,a2
10002d5c:	c394                	sw	a3,0(a5)

10002d5e <.LBE18>:

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            /* If the moved task has a priority higher than the current
                             * task then a yield must be performed. */
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
10002d5e:	fec42783          	lw	a5,-20(s0)
10002d62:	57d8                	lw	a4,44(a5)
10002d64:	1001c7b7          	lui	a5,0x1001c
10002d68:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002d6c:	57dc                	lw	a5,44(a5)
10002d6e:	00e7fc63          	bgeu	a5,a4,10002d86 <.L150>
                            {
                                xYieldPendings[ xCoreID ] = pdTRUE;
10002d72:	1001c7b7          	lui	a5,0x1001c
10002d76:	fe042703          	lw	a4,-32(s0)
10002d7a:	070a                	slli	a4,a4,0x2
10002d7c:	1bc78793          	addi	a5,a5,444 # 1001c1bc <xYieldPendings>
10002d80:	97ba                	add	a5,a5,a4
10002d82:	4705                	li	a4,1
10002d84:	c398                	sw	a4,0(a5)

10002d86 <.L150>:
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
10002d86:	1001c7b7          	lui	a5,0x1001c
10002d8a:	16878793          	addi	a5,a5,360 # 1001c168 <xPendingReadyList>
10002d8e:	439c                	lw	a5,0(a5)
10002d90:	e40793e3          	bnez	a5,10002bd6 <.L154>
                             * which sets xYieldPendings for the current core to pdTRUE. */
                        }
                        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */
                    }

                    if( pxTCB != NULL )
10002d94:	fec42783          	lw	a5,-20(s0)
10002d98:	c399                	beqz	a5,10002d9e <.L155>
                         * which may have prevented the next unblock time from being
                         * re-calculated, in which case re-calculate it now.  Mainly
                         * important for low power tickless implementations, where
                         * this can prevent an unnecessary exit from low power
                         * state. */
                        prvResetNextTaskUnblockTime();
10002d9a:	2bf000ef          	jal	10003858 <prvResetNextTaskUnblockTime>

10002d9e <.L155>:
                     * It should be safe to call xTaskIncrementTick here from any core
                     * since we are in a critical section and xTaskIncrementTick itself
                     * protects itself within a critical section. Suspending the scheduler
                     * from any core causes xTaskIncrementTick to increment uxPendedCounts. */
                    {
                        TickType_t xPendedCounts = xPendedTicks; /* Non-volatile copy. */
10002d9e:	1001c7b7          	lui	a5,0x1001c
10002da2:	1b87a783          	lw	a5,440(a5) # 1001c1b8 <xPendedTicks>
10002da6:	fef42223          	sw	a5,-28(s0)

                        if( xPendedCounts > ( TickType_t ) 0U )
10002daa:	fe442783          	lw	a5,-28(s0)
10002dae:	cb95                	beqz	a5,10002de2 <.L156>

10002db0 <.L158>:
                        {
                            do
                            {
                                if( xTaskIncrementTick() != pdFALSE )
10002db0:	206d                	jal	10002e5a <xTaskIncrementTick>
10002db2:	87aa                	mv	a5,a0
10002db4:	cb99                	beqz	a5,10002dca <.L157>
                                {
                                    /* Other cores are interrupted from
                                     * within xTaskIncrementTick(). */
                                    xYieldPendings[ xCoreID ] = pdTRUE;
10002db6:	1001c7b7          	lui	a5,0x1001c
10002dba:	fe042703          	lw	a4,-32(s0)
10002dbe:	070a                	slli	a4,a4,0x2
10002dc0:	1bc78793          	addi	a5,a5,444 # 1001c1bc <xYieldPendings>
10002dc4:	97ba                	add	a5,a5,a4
10002dc6:	4705                	li	a4,1
10002dc8:	c398                	sw	a4,0(a5)

10002dca <.L157>:
                                else
                                {
                                    mtCOVERAGE_TEST_MARKER();
                                }

                                --xPendedCounts;
10002dca:	fe442783          	lw	a5,-28(s0)
10002dce:	17fd                	addi	a5,a5,-1
10002dd0:	fef42223          	sw	a5,-28(s0)
                            } while( xPendedCounts > ( TickType_t ) 0U );
10002dd4:	fe442783          	lw	a5,-28(s0)
10002dd8:	ffe1                	bnez	a5,10002db0 <.L158>

                            xPendedTicks = 0;
10002dda:	1001c7b7          	lui	a5,0x1001c
10002dde:	1a07ac23          	sw	zero,440(a5) # 1001c1b8 <xPendedTicks>

10002de2 <.L156>:
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }

                    if( xYieldPendings[ xCoreID ] != pdFALSE )
10002de2:	1001c7b7          	lui	a5,0x1001c
10002de6:	fe042703          	lw	a4,-32(s0)
10002dea:	070a                	slli	a4,a4,0x2
10002dec:	1bc78793          	addi	a5,a5,444 # 1001c1bc <xYieldPendings>
10002df0:	97ba                	add	a5,a5,a4
10002df2:	439c                	lw	a5,0(a5)
10002df4:	cb91                	beqz	a5,10002e08 <.L149>
                    {
                        #if ( configUSE_PREEMPTION != 0 )
                        {
                            xAlreadyYielded = pdTRUE;
10002df6:	4785                	li	a5,1
10002df8:	fef42423          	sw	a5,-24(s0)
                        }
                        #endif /* #if ( configUSE_PREEMPTION != 0 ) */

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            taskYIELD_TASK_CORE_IF_USING_PREEMPTION( pxCurrentTCB );
10002dfc:	1001c7b7          	lui	a5,0x1001c
10002e00:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10002e04:	00000073          	ecall

10002e08 <.L149>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10002e08:	1000c7b7          	lui	a5,0x1000c
10002e0c:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10002e10:	fff78713          	addi	a4,a5,-1
10002e14:	1000c7b7          	lui	a5,0x1000c
10002e18:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10002e1c:	1000c7b7          	lui	a5,0x1000c
10002e20:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10002e24:	e399                	bnez	a5,10002e2a <.L159>
10002e26:	30046073          	csrsi	mstatus,8

10002e2a <.L159>:
    }

    traceRETURN_xTaskResumeAll( xAlreadyYielded );

    return xAlreadyYielded;
10002e2a:	fe842783          	lw	a5,-24(s0)
}
10002e2e:	853e                	mv	a0,a5
10002e30:	50b2                	lw	ra,44(sp)
10002e32:	5422                	lw	s0,40(sp)
10002e34:	6145                	addi	sp,sp,48
10002e36:	8082                	ret

10002e38 <xTaskGetTickCount>:
/*-----------------------------------------------------------*/

TickType_t xTaskGetTickCount( void )
{
10002e38:	1101                	addi	sp,sp,-32
10002e3a:	ce06                	sw	ra,28(sp)
10002e3c:	cc22                	sw	s0,24(sp)
10002e3e:	1000                	addi	s0,sp,32
    traceENTER_xTaskGetTickCount();

    /* Critical section required if running on a 16 bit processor. */
    portTICK_TYPE_ENTER_CRITICAL();
    {
        xTicks = xTickCount;
10002e40:	1001c7b7          	lui	a5,0x1001c
10002e44:	1ac7a783          	lw	a5,428(a5) # 1001c1ac <xTickCount>
10002e48:	fef42623          	sw	a5,-20(s0)
    }
    portTICK_TYPE_EXIT_CRITICAL();

    traceRETURN_xTaskGetTickCount( xTicks );

    return xTicks;
10002e4c:	fec42783          	lw	a5,-20(s0)
}
10002e50:	853e                	mv	a0,a5
10002e52:	40f2                	lw	ra,28(sp)
10002e54:	4462                	lw	s0,24(sp)
10002e56:	6105                	addi	sp,sp,32
10002e58:	8082                	ret

10002e5a <xTaskIncrementTick>:

#endif /* INCLUDE_xTaskAbortDelay */
/*----------------------------------------------------------*/

BaseType_t xTaskIncrementTick( void )
{
10002e5a:	7179                	addi	sp,sp,-48
10002e5c:	d606                	sw	ra,44(sp)
10002e5e:	d422                	sw	s0,40(sp)
10002e60:	1800                	addi	s0,sp,48
    TCB_t * pxTCB;
    TickType_t xItemValue;
    BaseType_t xSwitchRequired = pdFALSE;
10002e62:	fe042623          	sw	zero,-20(s0)

    /* Tick increment should occur on every kernel timer event. Core 0 has the
     * responsibility to increment the tick, or increment the pended ticks if the
     * scheduler is suspended.  If pended ticks is greater than zero, the core that
     * calls xTaskResumeAll has the responsibility to increment the tick. */
    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10002e66:	1001c7b7          	lui	a5,0x1001c
10002e6a:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
10002e6e:	2a079363          	bnez	a5,10003114 <.L210>

10002e72 <.LBB21>:
    {
        /* Minor optimisation.  The tick count cannot change in this
         * block. */
        const TickType_t xConstTickCount = xTickCount + ( TickType_t ) 1;
10002e72:	1001c7b7          	lui	a5,0x1001c
10002e76:	1ac7a783          	lw	a5,428(a5) # 1001c1ac <xTickCount>
10002e7a:	0785                	addi	a5,a5,1
10002e7c:	fef42423          	sw	a5,-24(s0)

        /* Increment the RTOS tick, switching the delayed and overflowed
         * delayed lists if it wraps to 0. */
        xTickCount = xConstTickCount;
10002e80:	1001c7b7          	lui	a5,0x1001c
10002e84:	fe842703          	lw	a4,-24(s0)
10002e88:	1ae7a623          	sw	a4,428(a5) # 1001c1ac <xTickCount>

        if( xConstTickCount == ( TickType_t ) 0U )
10002e8c:	fe842783          	lw	a5,-24(s0)
10002e90:	e3a9                	bnez	a5,10002ed2 <.L211>

10002e92 <.LBB22>:
        {
            taskSWITCH_DELAYED_LISTS();
10002e92:	1001c7b7          	lui	a5,0x1001c
10002e96:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
10002e9a:	fef42223          	sw	a5,-28(s0)
10002e9e:	1001c7b7          	lui	a5,0x1001c
10002ea2:	1647a703          	lw	a4,356(a5) # 1001c164 <pxOverflowDelayedTaskList>
10002ea6:	1001c7b7          	lui	a5,0x1001c
10002eaa:	16e7a023          	sw	a4,352(a5) # 1001c160 <pxDelayedTaskList>
10002eae:	1001c7b7          	lui	a5,0x1001c
10002eb2:	fe442703          	lw	a4,-28(s0)
10002eb6:	16e7a223          	sw	a4,356(a5) # 1001c164 <pxOverflowDelayedTaskList>
10002eba:	1001c7b7          	lui	a5,0x1001c
10002ebe:	1c07a783          	lw	a5,448(a5) # 1001c1c0 <xNumOfOverflows>
10002ec2:	00178713          	addi	a4,a5,1
10002ec6:	1001c7b7          	lui	a5,0x1001c
10002eca:	1ce7a023          	sw	a4,448(a5) # 1001c1c0 <xNumOfOverflows>
10002ece:	18b000ef          	jal	10003858 <prvResetNextTaskUnblockTime>

10002ed2 <.L211>:

        /* See if this tick has made a timeout expire.  Tasks are stored in
         * the  queue in the order of their wake time - meaning once one task
         * has been found whose block time has not expired there is no need to
         * look any further down the list. */
        if( xConstTickCount >= xNextTaskUnblockTime )
10002ed2:	1001c7b7          	lui	a5,0x1001c
10002ed6:	1c87a783          	lw	a5,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
10002eda:	fe842703          	lw	a4,-24(s0)
10002ede:	1ef76663          	bltu	a4,a5,100030ca <.L212>

10002ee2 <.L219>:
        {
            for( ; ; )
            {
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10002ee2:	1001c7b7          	lui	a5,0x1001c
10002ee6:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
10002eea:	439c                	lw	a5,0(a5)
10002eec:	e799                	bnez	a5,10002efa <.L213>
                    /* The delayed list is empty.  Set xNextTaskUnblockTime
                     * to the maximum possible value so it is extremely
                     * unlikely that the
                     * if( xTickCount >= xNextTaskUnblockTime ) test will pass
                     * next time through. */
                    xNextTaskUnblockTime = portMAX_DELAY;
10002eee:	1001c7b7          	lui	a5,0x1001c
10002ef2:	577d                	li	a4,-1
10002ef4:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
                    break;
10002ef8:	aac9                	j	100030ca <.L212>

10002efa <.L213>:
                     * at which the task at the head of the delayed list must
                     * be removed from the Blocked state. */
                    /* MISRA Ref 11.5.3 [Void pointer assignment] */
                    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                    /* coverity[misra_c_2012_rule_11_5_violation] */
                    pxTCB = listGET_OWNER_OF_HEAD_ENTRY( pxDelayedTaskList );
10002efa:	1001c7b7          	lui	a5,0x1001c
10002efe:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
10002f02:	47dc                	lw	a5,12(a5)
10002f04:	47dc                	lw	a5,12(a5)
10002f06:	fef42023          	sw	a5,-32(s0)
                    xItemValue = listGET_LIST_ITEM_VALUE( &( pxTCB->xStateListItem ) );
10002f0a:	fe042783          	lw	a5,-32(s0)
10002f0e:	43dc                	lw	a5,4(a5)
10002f10:	fcf42e23          	sw	a5,-36(s0)

                    if( xConstTickCount < xItemValue )
10002f14:	fe842703          	lw	a4,-24(s0)
10002f18:	fdc42783          	lw	a5,-36(s0)
10002f1c:	00f77963          	bgeu	a4,a5,10002f2e <.L214>
                        /* It is not time to unblock this item yet, but the
                         * item value is the time at which the task at the head
                         * of the blocked list must be removed from the Blocked
                         * state -  so record the item value in
                         * xNextTaskUnblockTime. */
                        xNextTaskUnblockTime = xItemValue;
10002f20:	1001c7b7          	lui	a5,0x1001c
10002f24:	fdc42703          	lw	a4,-36(s0)
10002f28:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
                        break;
10002f2c:	aa79                	j	100030ca <.L212>

10002f2e <.L214>:
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* It is time to remove the item from the Blocked state. */
                    listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10002f2e:	fe042783          	lw	a5,-32(s0)
10002f32:	4bdc                	lw	a5,20(a5)
10002f34:	fcf42c23          	sw	a5,-40(s0)
10002f38:	fe042783          	lw	a5,-32(s0)
10002f3c:	479c                	lw	a5,8(a5)
10002f3e:	fe042703          	lw	a4,-32(s0)
10002f42:	4758                	lw	a4,12(a4)
10002f44:	c798                	sw	a4,8(a5)
10002f46:	fe042783          	lw	a5,-32(s0)
10002f4a:	47dc                	lw	a5,12(a5)
10002f4c:	fe042703          	lw	a4,-32(s0)
10002f50:	4718                	lw	a4,8(a4)
10002f52:	c3d8                	sw	a4,4(a5)
10002f54:	fd842783          	lw	a5,-40(s0)
10002f58:	43d8                	lw	a4,4(a5)
10002f5a:	fe042783          	lw	a5,-32(s0)
10002f5e:	0791                	addi	a5,a5,4
10002f60:	00f71863          	bne	a4,a5,10002f70 <.L215>
10002f64:	fe042783          	lw	a5,-32(s0)
10002f68:	47d8                	lw	a4,12(a5)
10002f6a:	fd842783          	lw	a5,-40(s0)
10002f6e:	c3d8                	sw	a4,4(a5)

10002f70 <.L215>:
10002f70:	fe042783          	lw	a5,-32(s0)
10002f74:	0007aa23          	sw	zero,20(a5)
10002f78:	fd842783          	lw	a5,-40(s0)
10002f7c:	439c                	lw	a5,0(a5)
10002f7e:	fff78713          	addi	a4,a5,-1
10002f82:	fd842783          	lw	a5,-40(s0)
10002f86:	c398                	sw	a4,0(a5)

10002f88 <.LBE23>:

                    /* Is the task waiting on an event also?  If so remove
                     * it from the event list. */
                    if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10002f88:	fe042783          	lw	a5,-32(s0)
10002f8c:	579c                	lw	a5,40(a5)
10002f8e:	cfb1                	beqz	a5,10002fea <.L216>

10002f90 <.LBB24>:
                    {
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10002f90:	fe042783          	lw	a5,-32(s0)
10002f94:	579c                	lw	a5,40(a5)
10002f96:	fcf42a23          	sw	a5,-44(s0)
10002f9a:	fe042783          	lw	a5,-32(s0)
10002f9e:	4fdc                	lw	a5,28(a5)
10002fa0:	fe042703          	lw	a4,-32(s0)
10002fa4:	5318                	lw	a4,32(a4)
10002fa6:	c798                	sw	a4,8(a5)
10002fa8:	fe042783          	lw	a5,-32(s0)
10002fac:	539c                	lw	a5,32(a5)
10002fae:	fe042703          	lw	a4,-32(s0)
10002fb2:	4f58                	lw	a4,28(a4)
10002fb4:	c3d8                	sw	a4,4(a5)
10002fb6:	fd442783          	lw	a5,-44(s0)
10002fba:	43d8                	lw	a4,4(a5)
10002fbc:	fe042783          	lw	a5,-32(s0)
10002fc0:	07e1                	addi	a5,a5,24
10002fc2:	00f71863          	bne	a4,a5,10002fd2 <.L217>
10002fc6:	fe042783          	lw	a5,-32(s0)
10002fca:	5398                	lw	a4,32(a5)
10002fcc:	fd442783          	lw	a5,-44(s0)
10002fd0:	c3d8                	sw	a4,4(a5)

10002fd2 <.L217>:
10002fd2:	fe042783          	lw	a5,-32(s0)
10002fd6:	0207a423          	sw	zero,40(a5)
10002fda:	fd442783          	lw	a5,-44(s0)
10002fde:	439c                	lw	a5,0(a5)
10002fe0:	fff78713          	addi	a4,a5,-1
10002fe4:	fd442783          	lw	a5,-44(s0)
10002fe8:	c398                	sw	a4,0(a5)

10002fea <.L216>:
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* Place the unblocked task into the appropriate ready
                     * list. */
                    prvAddTaskToReadyList( pxTCB );
10002fea:	fe042783          	lw	a5,-32(s0)
10002fee:	57dc                	lw	a5,44(a5)
10002ff0:	4705                	li	a4,1
10002ff2:	00f71733          	sll	a4,a4,a5
10002ff6:	1001c7b7          	lui	a5,0x1001c
10002ffa:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10002ffe:	8f5d                	or	a4,a4,a5
10003000:	1001c7b7          	lui	a5,0x1001c
10003004:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

10003008 <.LBB25>:
10003008:	fe042783          	lw	a5,-32(s0)
1000300c:	57d8                	lw	a4,44(a5)
1000300e:	1001c7b7          	lui	a5,0x1001c
10003012:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
10003016:	87ba                	mv	a5,a4
10003018:	078a                	slli	a5,a5,0x2
1000301a:	97ba                	add	a5,a5,a4
1000301c:	078a                	slli	a5,a5,0x2
1000301e:	97b6                	add	a5,a5,a3
10003020:	43dc                	lw	a5,4(a5)
10003022:	fcf42823          	sw	a5,-48(s0)
10003026:	fe042783          	lw	a5,-32(s0)
1000302a:	fd042703          	lw	a4,-48(s0)
1000302e:	c798                	sw	a4,8(a5)
10003030:	fd042783          	lw	a5,-48(s0)
10003034:	4798                	lw	a4,8(a5)
10003036:	fe042783          	lw	a5,-32(s0)
1000303a:	c7d8                	sw	a4,12(a5)
1000303c:	fd042783          	lw	a5,-48(s0)
10003040:	479c                	lw	a5,8(a5)
10003042:	fe042703          	lw	a4,-32(s0)
10003046:	0711                	addi	a4,a4,4
10003048:	c3d8                	sw	a4,4(a5)
1000304a:	fe042783          	lw	a5,-32(s0)
1000304e:	00478713          	addi	a4,a5,4
10003052:	fd042783          	lw	a5,-48(s0)
10003056:	c798                	sw	a4,8(a5)
10003058:	fe042783          	lw	a5,-32(s0)
1000305c:	57d8                	lw	a4,44(a5)
1000305e:	87ba                	mv	a5,a4
10003060:	078a                	slli	a5,a5,0x2
10003062:	97ba                	add	a5,a5,a4
10003064:	078a                	slli	a5,a5,0x2
10003066:	1001c737          	lui	a4,0x1001c
1000306a:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
1000306e:	973e                	add	a4,a4,a5
10003070:	fe042783          	lw	a5,-32(s0)
10003074:	cbd8                	sw	a4,20(a5)
10003076:	fe042783          	lw	a5,-32(s0)
1000307a:	57d8                	lw	a4,44(a5)
1000307c:	1001c7b7          	lui	a5,0x1001c
10003080:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
10003084:	87ba                	mv	a5,a4
10003086:	078a                	slli	a5,a5,0x2
10003088:	97ba                	add	a5,a5,a4
1000308a:	078a                	slli	a5,a5,0x2
1000308c:	97b6                	add	a5,a5,a3
1000308e:	439c                	lw	a5,0(a5)
10003090:	fe042703          	lw	a4,-32(s0)
10003094:	5758                	lw	a4,44(a4)
10003096:	00178693          	addi	a3,a5,1
1000309a:	1001c7b7          	lui	a5,0x1001c
1000309e:	0ac78613          	addi	a2,a5,172 # 1001c0ac <pxReadyTasksLists>
100030a2:	87ba                	mv	a5,a4
100030a4:	078a                	slli	a5,a5,0x2
100030a6:	97ba                	add	a5,a5,a4
100030a8:	078a                	slli	a5,a5,0x2
100030aa:	97b2                	add	a5,a5,a2
100030ac:	c394                	sw	a3,0(a5)

100030ae <.LBE25>:
                             * task.
                             * The case of equal priority tasks sharing
                             * processing time (which happens when both
                             * preemption and time slicing are on) is
                             * handled below.*/
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
100030ae:	fe042783          	lw	a5,-32(s0)
100030b2:	57d8                	lw	a4,44(a5)
100030b4:	1001c7b7          	lui	a5,0x1001c
100030b8:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100030bc:	57dc                	lw	a5,44(a5)
100030be:	e2e7f2e3          	bgeu	a5,a4,10002ee2 <.L219>
                            {
                                xSwitchRequired = pdTRUE;
100030c2:	4785                	li	a5,1
100030c4:	fef42623          	sw	a5,-20(s0)
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
100030c8:	bd29                	j	10002ee2 <.L219>

100030ca <.L212>:
         * writer has not explicitly turned time slicing off. */
        #if ( ( configUSE_PREEMPTION == 1 ) && ( configUSE_TIME_SLICING == 1 ) )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                if( listCURRENT_LIST_LENGTH( &( pxReadyTasksLists[ pxCurrentTCB->uxPriority ] ) ) > 1U )
100030ca:	1001c7b7          	lui	a5,0x1001c
100030ce:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100030d2:	57d8                	lw	a4,44(a5)
100030d4:	1001c7b7          	lui	a5,0x1001c
100030d8:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
100030dc:	87ba                	mv	a5,a4
100030de:	078a                	slli	a5,a5,0x2
100030e0:	97ba                	add	a5,a5,a4
100030e2:	078a                	slli	a5,a5,0x2
100030e4:	97b6                	add	a5,a5,a3
100030e6:	4398                	lw	a4,0(a5)
100030e8:	4785                	li	a5,1
100030ea:	00e7f563          	bgeu	a5,a4,100030f4 <.L220>
                {
                    xSwitchRequired = pdTRUE;
100030ee:	4785                	li	a5,1
100030f0:	fef42623          	sw	a5,-20(s0)

100030f4 <.L220>:

        #if ( configUSE_TICK_HOOK == 1 )
        {
            /* Guard against the tick hook being called when the pended tick
             * count is being unwound (when the scheduler is being unlocked). */
            if( xPendedTicks == ( TickType_t ) 0 )
100030f4:	1001c7b7          	lui	a5,0x1001c
100030f8:	1b87a783          	lw	a5,440(a5) # 1001c1b8 <xPendedTicks>
100030fc:	e399                	bnez	a5,10003102 <.L221>
            {
                vApplicationTickHook();
100030fe:	efafd0ef          	jal	100007f8 <vApplicationTickHook>

10003102 <.L221>:
        #if ( configUSE_PREEMPTION == 1 )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                /* For single core the core ID is always 0. */
                if( xYieldPendings[ 0 ] != pdFALSE )
10003102:	1001c7b7          	lui	a5,0x1001c
10003106:	1bc7a783          	lw	a5,444(a5) # 1001c1bc <xYieldPendings>
1000310a:	c38d                	beqz	a5,1000312c <.L222>
                {
                    xSwitchRequired = pdTRUE;
1000310c:	4785                	li	a5,1
1000310e:	fef42623          	sw	a5,-20(s0)
10003112:	a829                	j	1000312c <.L222>

10003114 <.L210>:
        }
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    else
    {
        xPendedTicks += 1U;
10003114:	1001c7b7          	lui	a5,0x1001c
10003118:	1b87a783          	lw	a5,440(a5) # 1001c1b8 <xPendedTicks>
1000311c:	00178713          	addi	a4,a5,1
10003120:	1001c7b7          	lui	a5,0x1001c
10003124:	1ae7ac23          	sw	a4,440(a5) # 1001c1b8 <xPendedTicks>

        /* The tick hook gets called at regular intervals, even if the
         * scheduler is locked. */
        #if ( configUSE_TICK_HOOK == 1 )
        {
            vApplicationTickHook();
10003128:	ed0fd0ef          	jal	100007f8 <vApplicationTickHook>

1000312c <.L222>:
        #endif
    }

    traceRETURN_xTaskIncrementTick( xSwitchRequired );

    return xSwitchRequired;
1000312c:	fec42783          	lw	a5,-20(s0)
}
10003130:	853e                	mv	a0,a5
10003132:	50b2                	lw	ra,44(sp)
10003134:	5422                	lw	s0,40(sp)
10003136:	6145                	addi	sp,sp,48
10003138:	8082                	ret

1000313a <vTaskSwitchContext>:
#endif /* configUSE_APPLICATION_TASK_TAG */
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )
    void vTaskSwitchContext( void )
    {
1000313a:	7179                	addi	sp,sp,-48
1000313c:	d606                	sw	ra,44(sp)
1000313e:	d422                	sw	s0,40(sp)
10003140:	1800                	addi	s0,sp,48
        traceENTER_vTaskSwitchContext();

        if( uxSchedulerSuspended != ( UBaseType_t ) 0U )
10003142:	1001c7b7          	lui	a5,0x1001c
10003146:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
1000314a:	c799                	beqz	a5,10003158 <.L225>
        {
            /* The scheduler is currently suspended - do not allow a context
             * switch. */
            xYieldPendings[ 0 ] = pdTRUE;
1000314c:	1001c7b7          	lui	a5,0x1001c
10003150:	4705                	li	a4,1
10003152:	1ae7ae23          	sw	a4,444(a5) # 1001c1bc <xYieldPendings>
            }
            #endif
        }

        traceRETURN_vTaskSwitchContext();
    }
10003156:	aa09                	j	10003268 <.L230>

10003158 <.L225>:
            xYieldPendings[ 0 ] = pdFALSE;
10003158:	1001c7b7          	lui	a5,0x1001c
1000315c:	1a07ae23          	sw	zero,444(a5) # 1001c1bc <xYieldPendings>

10003160 <.LBB26>:
            taskCHECK_FOR_STACK_OVERFLOW();
10003160:	1001c7b7          	lui	a5,0x1001c
10003164:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003168:	5b9c                	lw	a5,48(a5)
1000316a:	fef42623          	sw	a5,-20(s0)
1000316e:	a5a5a7b7          	lui	a5,0xa5a5a
10003172:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__sstack+0x9595a5a5>
10003176:	fef42423          	sw	a5,-24(s0)
1000317a:	1001c7b7          	lui	a5,0x1001c
1000317e:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003182:	4398                	lw	a4,0(a5)
10003184:	1001c7b7          	lui	a5,0x1001c
10003188:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
1000318c:	5b9c                	lw	a5,48(a5)
1000318e:	04e7f163          	bgeu	a5,a4,100031d0 <.L227>
10003192:	fec42783          	lw	a5,-20(s0)
10003196:	439c                	lw	a5,0(a5)
10003198:	fe842703          	lw	a4,-24(s0)
1000319c:	02f71a63          	bne	a4,a5,100031d0 <.L227>
100031a0:	fec42783          	lw	a5,-20(s0)
100031a4:	0791                	addi	a5,a5,4
100031a6:	439c                	lw	a5,0(a5)
100031a8:	fe842703          	lw	a4,-24(s0)
100031ac:	02f71263          	bne	a4,a5,100031d0 <.L227>
100031b0:	fec42783          	lw	a5,-20(s0)
100031b4:	07a1                	addi	a5,a5,8
100031b6:	439c                	lw	a5,0(a5)
100031b8:	fe842703          	lw	a4,-24(s0)
100031bc:	00f71a63          	bne	a4,a5,100031d0 <.L227>
100031c0:	fec42783          	lw	a5,-20(s0)
100031c4:	07b1                	addi	a5,a5,12
100031c6:	439c                	lw	a5,0(a5)
100031c8:	fe842703          	lw	a4,-24(s0)
100031cc:	02f70363          	beq	a4,a5,100031f2 <.L228>

100031d0 <.L227>:
100031d0:	1001c7b7          	lui	a5,0x1001c
100031d4:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100031d8:	03478793          	addi	a5,a5,52
100031dc:	fef42223          	sw	a5,-28(s0)
100031e0:	1001c7b7          	lui	a5,0x1001c
100031e4:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100031e8:	fe442583          	lw	a1,-28(s0)
100031ec:	853e                	mv	a0,a5
100031ee:	dbefd0ef          	jal	100007ac <vApplicationStackOverflowHook>

100031f2 <.L228>:
            taskSELECT_HIGHEST_PRIORITY_TASK();
100031f2:	1001c7b7          	lui	a5,0x1001c
100031f6:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
100031fa:	853e                	mv	a0,a5
100031fc:	2cf050ef          	jal	10008cca <__clzsi2>
10003200:	87aa                	mv	a5,a0
10003202:	873e                	mv	a4,a5
10003204:	47fd                	li	a5,31
10003206:	8f99                	sub	a5,a5,a4
10003208:	fef42023          	sw	a5,-32(s0)

1000320c <.LBB29>:
1000320c:	fe042703          	lw	a4,-32(s0)
10003210:	87ba                	mv	a5,a4
10003212:	078a                	slli	a5,a5,0x2
10003214:	97ba                	add	a5,a5,a4
10003216:	078a                	slli	a5,a5,0x2
10003218:	1001c737          	lui	a4,0x1001c
1000321c:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
10003220:	97ba                	add	a5,a5,a4
10003222:	fcf42e23          	sw	a5,-36(s0)
10003226:	fdc42783          	lw	a5,-36(s0)
1000322a:	43dc                	lw	a5,4(a5)
1000322c:	43d8                	lw	a4,4(a5)
1000322e:	fdc42783          	lw	a5,-36(s0)
10003232:	c3d8                	sw	a4,4(a5)
10003234:	fdc42783          	lw	a5,-36(s0)
10003238:	43d8                	lw	a4,4(a5)
1000323a:	fdc42783          	lw	a5,-36(s0)
1000323e:	07a1                	addi	a5,a5,8
10003240:	00f71863          	bne	a4,a5,10003250 <.L229>
10003244:	fdc42783          	lw	a5,-36(s0)
10003248:	47d8                	lw	a4,12(a5)
1000324a:	fdc42783          	lw	a5,-36(s0)
1000324e:	c3d8                	sw	a4,4(a5)

10003250 <.L229>:
10003250:	fdc42783          	lw	a5,-36(s0)
10003254:	43dc                	lw	a5,4(a5)
10003256:	47d8                	lw	a4,12(a5)
10003258:	1001c7b7          	lui	a5,0x1001c
1000325c:	0ae7a423          	sw	a4,168(a5) # 1001c0a8 <pxCurrentTCB>

10003260 <.LBE28>:
            portTASK_SWITCH_HOOK( pxCurrentTCB );
10003260:	1001c7b7          	lui	a5,0x1001c
10003264:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>

10003268 <.L230>:
    }
10003268:	0001                	nop
1000326a:	50b2                	lw	ra,44(sp)
1000326c:	5422                	lw	s0,40(sp)
1000326e:	6145                	addi	sp,sp,48
10003270:	8082                	ret

10003272 <vTaskPlaceOnEventList>:
#endif /* if ( configNUMBER_OF_CORES > 1 ) */
/*-----------------------------------------------------------*/

void vTaskPlaceOnEventList( List_t * const pxEventList,
                            const TickType_t xTicksToWait )
{
10003272:	1101                	addi	sp,sp,-32
10003274:	ce06                	sw	ra,28(sp)
10003276:	cc22                	sw	s0,24(sp)
10003278:	1000                	addi	s0,sp,32
1000327a:	fea42623          	sw	a0,-20(s0)
1000327e:	feb42423          	sw	a1,-24(s0)
     *      xItemValue = ( configMAX_PRIORITIES - uxPriority )
     * Therefore, the event list is sorted in descending priority order.
     *
     * The queue that contains the event list is locked, preventing
     * simultaneous access from interrupts. */
    vListInsert( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10003282:	1001c7b7          	lui	a5,0x1001c
10003286:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
1000328a:	07e1                	addi	a5,a5,24
1000328c:	85be                	mv	a1,a5
1000328e:	fec42503          	lw	a0,-20(s0)
10003292:	079000ef          	jal	10003b0a <vListInsert>

    prvAddCurrentTaskToDelayedList( xTicksToWait, pdTRUE );
10003296:	4585                	li	a1,1
10003298:	fe842503          	lw	a0,-24(s0)
1000329c:	2d31                	jal	100038b8 <prvAddCurrentTaskToDelayedList>

    traceRETURN_vTaskPlaceOnEventList();
}
1000329e:	0001                	nop
100032a0:	40f2                	lw	ra,28(sp)
100032a2:	4462                	lw	s0,24(sp)
100032a4:	6105                	addi	sp,sp,32
100032a6:	8082                	ret

100032a8 <vTaskPlaceOnEventListRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vTaskPlaceOnEventListRestricted( List_t * const pxEventList,
                                          TickType_t xTicksToWait,
                                          const BaseType_t xWaitIndefinitely )
    {
100032a8:	7179                	addi	sp,sp,-48
100032aa:	d606                	sw	ra,44(sp)
100032ac:	d422                	sw	s0,40(sp)
100032ae:	1800                	addi	s0,sp,48
100032b0:	fca42e23          	sw	a0,-36(s0)
100032b4:	fcb42c23          	sw	a1,-40(s0)
100032b8:	fcc42a23          	sw	a2,-44(s0)

100032bc <.LBB31>:

        /* Place the event list item of the TCB in the appropriate event list.
         * In this case it is assume that this is the only task that is going to
         * be waiting on this event list, so the faster vListInsertEnd() function
         * can be used in place of vListInsert. */
        listINSERT_END( pxEventList, &( pxCurrentTCB->xEventListItem ) );
100032bc:	fdc42783          	lw	a5,-36(s0)
100032c0:	43dc                	lw	a5,4(a5)
100032c2:	fef42623          	sw	a5,-20(s0)
100032c6:	1001c7b7          	lui	a5,0x1001c
100032ca:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100032ce:	fec42703          	lw	a4,-20(s0)
100032d2:	cfd8                	sw	a4,28(a5)
100032d4:	1001c7b7          	lui	a5,0x1001c
100032d8:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100032dc:	fec42703          	lw	a4,-20(s0)
100032e0:	4718                	lw	a4,8(a4)
100032e2:	d398                	sw	a4,32(a5)
100032e4:	1001c7b7          	lui	a5,0x1001c
100032e8:	0a87a703          	lw	a4,168(a5) # 1001c0a8 <pxCurrentTCB>
100032ec:	fec42783          	lw	a5,-20(s0)
100032f0:	479c                	lw	a5,8(a5)
100032f2:	0761                	addi	a4,a4,24
100032f4:	c3d8                	sw	a4,4(a5)
100032f6:	1001c7b7          	lui	a5,0x1001c
100032fa:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100032fe:	01878713          	addi	a4,a5,24
10003302:	fec42783          	lw	a5,-20(s0)
10003306:	c798                	sw	a4,8(a5)
10003308:	1001c7b7          	lui	a5,0x1001c
1000330c:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003310:	fdc42703          	lw	a4,-36(s0)
10003314:	d798                	sw	a4,40(a5)
10003316:	fdc42783          	lw	a5,-36(s0)
1000331a:	439c                	lw	a5,0(a5)
1000331c:	00178713          	addi	a4,a5,1
10003320:	fdc42783          	lw	a5,-36(s0)
10003324:	c398                	sw	a4,0(a5)

10003326 <.LBE31>:

        /* If the task should block indefinitely then set the block time to a
         * value that will be recognised as an indefinite delay inside the
         * prvAddCurrentTaskToDelayedList() function. */
        if( xWaitIndefinitely != pdFALSE )
10003326:	fd442783          	lw	a5,-44(s0)
1000332a:	c781                	beqz	a5,10003332 <.L234>
        {
            xTicksToWait = portMAX_DELAY;
1000332c:	57fd                	li	a5,-1
1000332e:	fcf42c23          	sw	a5,-40(s0)

10003332 <.L234>:
        }

        traceTASK_DELAY_UNTIL( ( xTickCount + xTicksToWait ) );
        prvAddCurrentTaskToDelayedList( xTicksToWait, xWaitIndefinitely );
10003332:	fd442583          	lw	a1,-44(s0)
10003336:	fd842503          	lw	a0,-40(s0)
1000333a:	2bbd                	jal	100038b8 <prvAddCurrentTaskToDelayedList>

        traceRETURN_vTaskPlaceOnEventListRestricted();
    }
1000333c:	0001                	nop
1000333e:	50b2                	lw	ra,44(sp)
10003340:	5422                	lw	s0,40(sp)
10003342:	6145                	addi	sp,sp,48
10003344:	8082                	ret

10003346 <xTaskRemoveFromEventList>:

#endif /* configUSE_TIMERS */
/*-----------------------------------------------------------*/

BaseType_t xTaskRemoveFromEventList( const List_t * const pxEventList )
{
10003346:	7139                	addi	sp,sp,-64
10003348:	de06                	sw	ra,60(sp)
1000334a:	dc22                	sw	s0,56(sp)
1000334c:	0080                	addi	s0,sp,64
1000334e:	fca42623          	sw	a0,-52(s0)
     * This function assumes that a check has already been made to ensure that
     * pxEventList is not empty. */
    /* MISRA Ref 11.5.3 [Void pointer assignment] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
    /* coverity[misra_c_2012_rule_11_5_violation] */
    pxUnblockedTCB = listGET_OWNER_OF_HEAD_ENTRY( pxEventList );
10003352:	fcc42783          	lw	a5,-52(s0)
10003356:	47dc                	lw	a5,12(a5)
10003358:	47dc                	lw	a5,12(a5)
1000335a:	fef42423          	sw	a5,-24(s0)

1000335e <.LBB32>:
    configASSERT( pxUnblockedTCB );
    listREMOVE_ITEM( &( pxUnblockedTCB->xEventListItem ) );
1000335e:	fe842783          	lw	a5,-24(s0)
10003362:	579c                	lw	a5,40(a5)
10003364:	fef42223          	sw	a5,-28(s0)
10003368:	fe842783          	lw	a5,-24(s0)
1000336c:	4fdc                	lw	a5,28(a5)
1000336e:	fe842703          	lw	a4,-24(s0)
10003372:	5318                	lw	a4,32(a4)
10003374:	c798                	sw	a4,8(a5)
10003376:	fe842783          	lw	a5,-24(s0)
1000337a:	539c                	lw	a5,32(a5)
1000337c:	fe842703          	lw	a4,-24(s0)
10003380:	4f58                	lw	a4,28(a4)
10003382:	c3d8                	sw	a4,4(a5)
10003384:	fe442783          	lw	a5,-28(s0)
10003388:	43d8                	lw	a4,4(a5)
1000338a:	fe842783          	lw	a5,-24(s0)
1000338e:	07e1                	addi	a5,a5,24
10003390:	00f71863          	bne	a4,a5,100033a0 <.L236>
10003394:	fe842783          	lw	a5,-24(s0)
10003398:	5398                	lw	a4,32(a5)
1000339a:	fe442783          	lw	a5,-28(s0)
1000339e:	c3d8                	sw	a4,4(a5)

100033a0 <.L236>:
100033a0:	fe842783          	lw	a5,-24(s0)
100033a4:	0207a423          	sw	zero,40(a5)
100033a8:	fe442783          	lw	a5,-28(s0)
100033ac:	439c                	lw	a5,0(a5)
100033ae:	fff78713          	addi	a4,a5,-1
100033b2:	fe442783          	lw	a5,-28(s0)
100033b6:	c398                	sw	a4,0(a5)

100033b8 <.LBE32>:

    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100033b8:	1001c7b7          	lui	a5,0x1001c
100033bc:	1d07a783          	lw	a5,464(a5) # 1001c1d0 <uxSchedulerSuspended>
100033c0:	12079263          	bnez	a5,100034e4 <.L237>

100033c4 <.LBB33>:
    {
        listREMOVE_ITEM( &( pxUnblockedTCB->xStateListItem ) );
100033c4:	fe842783          	lw	a5,-24(s0)
100033c8:	4bdc                	lw	a5,20(a5)
100033ca:	fcf42e23          	sw	a5,-36(s0)
100033ce:	fe842783          	lw	a5,-24(s0)
100033d2:	479c                	lw	a5,8(a5)
100033d4:	fe842703          	lw	a4,-24(s0)
100033d8:	4758                	lw	a4,12(a4)
100033da:	c798                	sw	a4,8(a5)
100033dc:	fe842783          	lw	a5,-24(s0)
100033e0:	47dc                	lw	a5,12(a5)
100033e2:	fe842703          	lw	a4,-24(s0)
100033e6:	4718                	lw	a4,8(a4)
100033e8:	c3d8                	sw	a4,4(a5)
100033ea:	fdc42783          	lw	a5,-36(s0)
100033ee:	43d8                	lw	a4,4(a5)
100033f0:	fe842783          	lw	a5,-24(s0)
100033f4:	0791                	addi	a5,a5,4
100033f6:	00f71863          	bne	a4,a5,10003406 <.L238>
100033fa:	fe842783          	lw	a5,-24(s0)
100033fe:	47d8                	lw	a4,12(a5)
10003400:	fdc42783          	lw	a5,-36(s0)
10003404:	c3d8                	sw	a4,4(a5)

10003406 <.L238>:
10003406:	fe842783          	lw	a5,-24(s0)
1000340a:	0007aa23          	sw	zero,20(a5)
1000340e:	fdc42783          	lw	a5,-36(s0)
10003412:	439c                	lw	a5,0(a5)
10003414:	fff78713          	addi	a4,a5,-1
10003418:	fdc42783          	lw	a5,-36(s0)
1000341c:	c398                	sw	a4,0(a5)

1000341e <.LBE33>:
        prvAddTaskToReadyList( pxUnblockedTCB );
1000341e:	fe842783          	lw	a5,-24(s0)
10003422:	57dc                	lw	a5,44(a5)
10003424:	4705                	li	a4,1
10003426:	00f71733          	sll	a4,a4,a5
1000342a:	1001c7b7          	lui	a5,0x1001c
1000342e:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10003432:	8f5d                	or	a4,a4,a5
10003434:	1001c7b7          	lui	a5,0x1001c
10003438:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

1000343c <.LBB34>:
1000343c:	fe842783          	lw	a5,-24(s0)
10003440:	57d8                	lw	a4,44(a5)
10003442:	1001c7b7          	lui	a5,0x1001c
10003446:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
1000344a:	87ba                	mv	a5,a4
1000344c:	078a                	slli	a5,a5,0x2
1000344e:	97ba                	add	a5,a5,a4
10003450:	078a                	slli	a5,a5,0x2
10003452:	97b6                	add	a5,a5,a3
10003454:	43dc                	lw	a5,4(a5)
10003456:	fcf42c23          	sw	a5,-40(s0)
1000345a:	fe842783          	lw	a5,-24(s0)
1000345e:	fd842703          	lw	a4,-40(s0)
10003462:	c798                	sw	a4,8(a5)
10003464:	fd842783          	lw	a5,-40(s0)
10003468:	4798                	lw	a4,8(a5)
1000346a:	fe842783          	lw	a5,-24(s0)
1000346e:	c7d8                	sw	a4,12(a5)
10003470:	fd842783          	lw	a5,-40(s0)
10003474:	479c                	lw	a5,8(a5)
10003476:	fe842703          	lw	a4,-24(s0)
1000347a:	0711                	addi	a4,a4,4
1000347c:	c3d8                	sw	a4,4(a5)
1000347e:	fe842783          	lw	a5,-24(s0)
10003482:	00478713          	addi	a4,a5,4
10003486:	fd842783          	lw	a5,-40(s0)
1000348a:	c798                	sw	a4,8(a5)
1000348c:	fe842783          	lw	a5,-24(s0)
10003490:	57d8                	lw	a4,44(a5)
10003492:	87ba                	mv	a5,a4
10003494:	078a                	slli	a5,a5,0x2
10003496:	97ba                	add	a5,a5,a4
10003498:	078a                	slli	a5,a5,0x2
1000349a:	1001c737          	lui	a4,0x1001c
1000349e:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
100034a2:	973e                	add	a4,a4,a5
100034a4:	fe842783          	lw	a5,-24(s0)
100034a8:	cbd8                	sw	a4,20(a5)
100034aa:	fe842783          	lw	a5,-24(s0)
100034ae:	57d8                	lw	a4,44(a5)
100034b0:	1001c7b7          	lui	a5,0x1001c
100034b4:	0ac78693          	addi	a3,a5,172 # 1001c0ac <pxReadyTasksLists>
100034b8:	87ba                	mv	a5,a4
100034ba:	078a                	slli	a5,a5,0x2
100034bc:	97ba                	add	a5,a5,a4
100034be:	078a                	slli	a5,a5,0x2
100034c0:	97b6                	add	a5,a5,a3
100034c2:	439c                	lw	a5,0(a5)
100034c4:	fe842703          	lw	a4,-24(s0)
100034c8:	5758                	lw	a4,44(a4)
100034ca:	00178693          	addi	a3,a5,1
100034ce:	1001c7b7          	lui	a5,0x1001c
100034d2:	0ac78613          	addi	a2,a5,172 # 1001c0ac <pxReadyTasksLists>
100034d6:	87ba                	mv	a5,a4
100034d8:	078a                	slli	a5,a5,0x2
100034da:	97ba                	add	a5,a5,a4
100034dc:	078a                	slli	a5,a5,0x2
100034de:	97b2                	add	a5,a5,a2
100034e0:	c394                	sw	a3,0(a5)

100034e2 <.LBE34>:
100034e2:	a0a5                	j	1000354a <.L239>

100034e4 <.L237>:
    }
    else
    {
        /* The delayed and ready lists cannot be accessed, so hold this task
         * pending until the scheduler is resumed. */
        listINSERT_END( &( xPendingReadyList ), &( pxUnblockedTCB->xEventListItem ) );
100034e4:	1001c7b7          	lui	a5,0x1001c
100034e8:	16878793          	addi	a5,a5,360 # 1001c168 <xPendingReadyList>
100034ec:	43dc                	lw	a5,4(a5)
100034ee:	fef42023          	sw	a5,-32(s0)
100034f2:	fe842783          	lw	a5,-24(s0)
100034f6:	fe042703          	lw	a4,-32(s0)
100034fa:	cfd8                	sw	a4,28(a5)
100034fc:	fe042783          	lw	a5,-32(s0)
10003500:	4798                	lw	a4,8(a5)
10003502:	fe842783          	lw	a5,-24(s0)
10003506:	d398                	sw	a4,32(a5)
10003508:	fe042783          	lw	a5,-32(s0)
1000350c:	479c                	lw	a5,8(a5)
1000350e:	fe842703          	lw	a4,-24(s0)
10003512:	0761                	addi	a4,a4,24
10003514:	c3d8                	sw	a4,4(a5)
10003516:	fe842783          	lw	a5,-24(s0)
1000351a:	01878713          	addi	a4,a5,24
1000351e:	fe042783          	lw	a5,-32(s0)
10003522:	c798                	sw	a4,8(a5)
10003524:	fe842783          	lw	a5,-24(s0)
10003528:	1001c737          	lui	a4,0x1001c
1000352c:	16870713          	addi	a4,a4,360 # 1001c168 <xPendingReadyList>
10003530:	d798                	sw	a4,40(a5)
10003532:	1001c7b7          	lui	a5,0x1001c
10003536:	16878793          	addi	a5,a5,360 # 1001c168 <xPendingReadyList>
1000353a:	439c                	lw	a5,0(a5)
1000353c:	00178713          	addi	a4,a5,1
10003540:	1001c7b7          	lui	a5,0x1001c
10003544:	16878793          	addi	a5,a5,360 # 1001c168 <xPendingReadyList>
10003548:	c398                	sw	a4,0(a5)

1000354a <.L239>:
    }

    #if ( configNUMBER_OF_CORES == 1 )
    {
        if( pxUnblockedTCB->uxPriority > pxCurrentTCB->uxPriority )
1000354a:	fe842783          	lw	a5,-24(s0)
1000354e:	57d8                	lw	a4,44(a5)
10003550:	1001c7b7          	lui	a5,0x1001c
10003554:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003558:	57dc                	lw	a5,44(a5)
1000355a:	00e7fb63          	bgeu	a5,a4,10003570 <.L240>
        {
            /* Return true if the task removed from the event list has a higher
             * priority than the calling task.  This allows the calling task to know if
             * it should force a context switch now. */
            xReturn = pdTRUE;
1000355e:	4785                	li	a5,1
10003560:	fef42623          	sw	a5,-20(s0)

            /* Mark that a yield is pending in case the user is not using the
             * "xHigherPriorityTaskWoken" parameter to an ISR safe FreeRTOS function. */
            xYieldPendings[ 0 ] = pdTRUE;
10003564:	1001c7b7          	lui	a5,0x1001c
10003568:	4705                	li	a4,1
1000356a:	1ae7ae23          	sw	a4,444(a5) # 1001c1bc <xYieldPendings>
1000356e:	a019                	j	10003574 <.L241>

10003570 <.L240>:
        }
        else
        {
            xReturn = pdFALSE;
10003570:	fe042623          	sw	zero,-20(s0)

10003574 <.L241>:
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_xTaskRemoveFromEventList( xReturn );
    return xReturn;
10003574:	fec42783          	lw	a5,-20(s0)
}
10003578:	853e                	mv	a0,a5
1000357a:	50f2                	lw	ra,60(sp)
1000357c:	5462                	lw	s0,56(sp)
1000357e:	6121                	addi	sp,sp,64
10003580:	8082                	ret

10003582 <vTaskInternalSetTimeOutState>:
    traceRETURN_vTaskSetTimeOutState();
}
/*-----------------------------------------------------------*/

void vTaskInternalSetTimeOutState( TimeOut_t * const pxTimeOut )
{
10003582:	1101                	addi	sp,sp,-32
10003584:	ce06                	sw	ra,28(sp)
10003586:	cc22                	sw	s0,24(sp)
10003588:	1000                	addi	s0,sp,32
1000358a:	fea42623          	sw	a0,-20(s0)
    traceENTER_vTaskInternalSetTimeOutState( pxTimeOut );

    /* For internal use only as it does not use a critical section. */
    pxTimeOut->xOverflowCount = xNumOfOverflows;
1000358e:	1001c7b7          	lui	a5,0x1001c
10003592:	1c07a703          	lw	a4,448(a5) # 1001c1c0 <xNumOfOverflows>
10003596:	fec42783          	lw	a5,-20(s0)
1000359a:	c398                	sw	a4,0(a5)
    pxTimeOut->xTimeOnEntering = xTickCount;
1000359c:	1001c7b7          	lui	a5,0x1001c
100035a0:	1ac7a703          	lw	a4,428(a5) # 1001c1ac <xTickCount>
100035a4:	fec42783          	lw	a5,-20(s0)
100035a8:	c3d8                	sw	a4,4(a5)

    traceRETURN_vTaskInternalSetTimeOutState();
}
100035aa:	0001                	nop
100035ac:	40f2                	lw	ra,28(sp)
100035ae:	4462                	lw	s0,24(sp)
100035b0:	6105                	addi	sp,sp,32
100035b2:	8082                	ret

100035b4 <xTaskCheckForTimeOut>:
/*-----------------------------------------------------------*/

BaseType_t xTaskCheckForTimeOut( TimeOut_t * const pxTimeOut,
                                 TickType_t * const pxTicksToWait )
{
100035b4:	7179                	addi	sp,sp,-48
100035b6:	d606                	sw	ra,44(sp)
100035b8:	d422                	sw	s0,40(sp)
100035ba:	1800                	addi	s0,sp,48
100035bc:	fca42e23          	sw	a0,-36(s0)
100035c0:	fcb42c23          	sw	a1,-40(s0)
    traceENTER_xTaskCheckForTimeOut( pxTimeOut, pxTicksToWait );

    configASSERT( pxTimeOut );
    configASSERT( pxTicksToWait );

    taskENTER_CRITICAL();
100035c4:	30047073          	csrci	mstatus,8
100035c8:	1000c7b7          	lui	a5,0x1000c
100035cc:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100035d0:	00178713          	addi	a4,a5,1
100035d4:	1000c7b7          	lui	a5,0x1000c
100035d8:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>

100035dc <.LBB39>:
    {
        /* Minor optimisation.  The tick count cannot change in this block. */
        const TickType_t xConstTickCount = xTickCount;
100035dc:	1001c7b7          	lui	a5,0x1001c
100035e0:	1ac7a783          	lw	a5,428(a5) # 1001c1ac <xTickCount>
100035e4:	fef42423          	sw	a5,-24(s0)
        const TickType_t xElapsedTime = xConstTickCount - pxTimeOut->xTimeOnEntering;
100035e8:	fdc42783          	lw	a5,-36(s0)
100035ec:	43dc                	lw	a5,4(a5)
100035ee:	fe842703          	lw	a4,-24(s0)
100035f2:	40f707b3          	sub	a5,a4,a5
100035f6:	fef42223          	sw	a5,-28(s0)

        #if ( INCLUDE_xTaskAbortDelay == 1 )
            if( pxCurrentTCB->ucDelayAborted != ( uint8_t ) pdFALSE )
100035fa:	1001c7b7          	lui	a5,0x1001c
100035fe:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003602:	0597c783          	lbu	a5,89(a5)
10003606:	cb99                	beqz	a5,1000361c <.L253>
            {
                /* The delay was aborted, which is not the same as a time out,
                 * but has the same result. */
                pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10003608:	1001c7b7          	lui	a5,0x1001c
1000360c:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003610:	04078ca3          	sb	zero,89(a5)
                xReturn = pdTRUE;
10003614:	4785                	li	a5,1
10003616:	fef42623          	sw	a5,-20(s0)
1000361a:	a8bd                	j	10003698 <.L254>

1000361c <.L253>:
            }
            else
        #endif

        #if ( INCLUDE_vTaskSuspend == 1 )
            if( *pxTicksToWait == portMAX_DELAY )
1000361c:	fd842783          	lw	a5,-40(s0)
10003620:	4398                	lw	a4,0(a5)
10003622:	57fd                	li	a5,-1
10003624:	00f71563          	bne	a4,a5,1000362e <.L255>
            {
                /* If INCLUDE_vTaskSuspend is set to 1 and the block time
                 * specified is the maximum block time then the task should block
                 * indefinitely, and therefore never time out. */
                xReturn = pdFALSE;
10003628:	fe042623          	sw	zero,-20(s0)
1000362c:	a0b5                	j	10003698 <.L254>

1000362e <.L255>:
            }
            else
        #endif

        if( ( xNumOfOverflows != pxTimeOut->xOverflowCount ) && ( xConstTickCount >= pxTimeOut->xTimeOnEntering ) )
1000362e:	fdc42783          	lw	a5,-36(s0)
10003632:	4398                	lw	a4,0(a5)
10003634:	1001c7b7          	lui	a5,0x1001c
10003638:	1c07a783          	lw	a5,448(a5) # 1001c1c0 <xNumOfOverflows>
1000363c:	02f70163          	beq	a4,a5,1000365e <.L256>
10003640:	fdc42783          	lw	a5,-36(s0)
10003644:	43dc                	lw	a5,4(a5)
10003646:	fe842703          	lw	a4,-24(s0)
1000364a:	00f76a63          	bltu	a4,a5,1000365e <.L256>
            /* The tick count is greater than the time at which
             * vTaskSetTimeout() was called, but has also overflowed since
             * vTaskSetTimeOut() was called.  It must have wrapped all the way
             * around and gone past again. This passed since vTaskSetTimeout()
             * was called. */
            xReturn = pdTRUE;
1000364e:	4785                	li	a5,1
10003650:	fef42623          	sw	a5,-20(s0)
            *pxTicksToWait = ( TickType_t ) 0;
10003654:	fd842783          	lw	a5,-40(s0)
10003658:	0007a023          	sw	zero,0(a5)
1000365c:	a835                	j	10003698 <.L254>

1000365e <.L256>:
        }
        else if( xElapsedTime < *pxTicksToWait )
1000365e:	fd842783          	lw	a5,-40(s0)
10003662:	439c                	lw	a5,0(a5)
10003664:	fe442703          	lw	a4,-28(s0)
10003668:	02f77163          	bgeu	a4,a5,1000368a <.L257>
        {
            /* Not a genuine timeout. Adjust parameters for time remaining. */
            *pxTicksToWait -= xElapsedTime;
1000366c:	fd842783          	lw	a5,-40(s0)
10003670:	4398                	lw	a4,0(a5)
10003672:	fe442783          	lw	a5,-28(s0)
10003676:	8f1d                	sub	a4,a4,a5
10003678:	fd842783          	lw	a5,-40(s0)
1000367c:	c398                	sw	a4,0(a5)
            vTaskInternalSetTimeOutState( pxTimeOut );
1000367e:	fdc42503          	lw	a0,-36(s0)
10003682:	3701                	jal	10003582 <vTaskInternalSetTimeOutState>
            xReturn = pdFALSE;
10003684:	fe042623          	sw	zero,-20(s0)
10003688:	a801                	j	10003698 <.L254>

1000368a <.L257>:
        }
        else
        {
            *pxTicksToWait = ( TickType_t ) 0;
1000368a:	fd842783          	lw	a5,-40(s0)
1000368e:	0007a023          	sw	zero,0(a5)
            xReturn = pdTRUE;
10003692:	4785                	li	a5,1
10003694:	fef42623          	sw	a5,-20(s0)

10003698 <.L254>:
        }
    }
    taskEXIT_CRITICAL();
10003698:	1000c7b7          	lui	a5,0x1000c
1000369c:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100036a0:	fff78713          	addi	a4,a5,-1
100036a4:	1000c7b7          	lui	a5,0x1000c
100036a8:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
100036ac:	1000c7b7          	lui	a5,0x1000c
100036b0:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100036b4:	e399                	bnez	a5,100036ba <.L258>
100036b6:	30046073          	csrsi	mstatus,8

100036ba <.L258>:

    traceRETURN_xTaskCheckForTimeOut( xReturn );

    return xReturn;
100036ba:	fec42783          	lw	a5,-20(s0)
}
100036be:	853e                	mv	a0,a5
100036c0:	50b2                	lw	ra,44(sp)
100036c2:	5422                	lw	s0,40(sp)
100036c4:	6145                	addi	sp,sp,48
100036c6:	8082                	ret

100036c8 <vTaskMissedYield>:
/*-----------------------------------------------------------*/

void vTaskMissedYield( void )
{
100036c8:	1141                	addi	sp,sp,-16
100036ca:	c606                	sw	ra,12(sp)
100036cc:	c422                	sw	s0,8(sp)
100036ce:	0800                	addi	s0,sp,16
    traceENTER_vTaskMissedYield();

    /* Must be called from within a critical section. */
    xYieldPendings[ portGET_CORE_ID() ] = pdTRUE;
100036d0:	1001c7b7          	lui	a5,0x1001c
100036d4:	4705                	li	a4,1
100036d6:	1ae7ae23          	sw	a4,444(a5) # 1001c1bc <xYieldPendings>

    traceRETURN_vTaskMissedYield();
}
100036da:	0001                	nop
100036dc:	40b2                	lw	ra,12(sp)
100036de:	4422                	lw	s0,8(sp)
100036e0:	0141                	addi	sp,sp,16
100036e2:	8082                	ret

100036e4 <prvIdleTask>:
 * void prvIdleTask( void *pvParameters );
 *
 */

static portTASK_FUNCTION( prvIdleTask, pvParameters )
{
100036e4:	1101                	addi	sp,sp,-32
100036e6:	ce06                	sw	ra,28(sp)
100036e8:	cc22                	sw	s0,24(sp)
100036ea:	1000                	addi	s0,sp,32
100036ec:	fea42623          	sw	a0,-20(s0)

100036f0 <.L269>:

    for( ; configCONTROL_INFINITE_LOOP(); )
    {
        /* See if any tasks have deleted themselves - if so then the idle task
         * is responsible for freeing the deleted task's TCB and stack. */
        prvCheckTasksWaitingTermination();
100036f0:	2871                	jal	1000378c <prvCheckTasksWaitingTermination>
100036f2:	bffd                	j	100036f0 <.L269>

100036f4 <prvInitialiseTaskLists>:

#endif /* portUSING_MPU_WRAPPERS */
/*-----------------------------------------------------------*/

static void prvInitialiseTaskLists( void )
{
100036f4:	1101                	addi	sp,sp,-32
100036f6:	ce06                	sw	ra,28(sp)
100036f8:	cc22                	sw	s0,24(sp)
100036fa:	1000                	addi	s0,sp,32
    UBaseType_t uxPriority;

    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
100036fc:	fe042623          	sw	zero,-20(s0)
10003700:	a01d                	j	10003726 <.L271>

10003702 <.L272>:
    {
        vListInitialise( &( pxReadyTasksLists[ uxPriority ] ) );
10003702:	fec42703          	lw	a4,-20(s0)
10003706:	87ba                	mv	a5,a4
10003708:	078a                	slli	a5,a5,0x2
1000370a:	97ba                	add	a5,a5,a4
1000370c:	078a                	slli	a5,a5,0x2
1000370e:	1001c737          	lui	a4,0x1001c
10003712:	0ac70713          	addi	a4,a4,172 # 1001c0ac <pxReadyTasksLists>
10003716:	97ba                	add	a5,a5,a4
10003718:	853e                	mv	a0,a5
1000371a:	2e21                	jal	10003a32 <vListInitialise>
    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
1000371c:	fec42783          	lw	a5,-20(s0)
10003720:	0785                	addi	a5,a5,1
10003722:	fef42623          	sw	a5,-20(s0)

10003726 <.L271>:
10003726:	fec42703          	lw	a4,-20(s0)
1000372a:	4799                	li	a5,6
1000372c:	fce7fbe3          	bgeu	a5,a4,10003702 <.L272>
    }

    vListInitialise( &xDelayedTaskList1 );
10003730:	1001c7b7          	lui	a5,0x1001c
10003734:	13878513          	addi	a0,a5,312 # 1001c138 <xDelayedTaskList1>
10003738:	2ced                	jal	10003a32 <vListInitialise>
    vListInitialise( &xDelayedTaskList2 );
1000373a:	1001c7b7          	lui	a5,0x1001c
1000373e:	14c78513          	addi	a0,a5,332 # 1001c14c <xDelayedTaskList2>
10003742:	2cc5                	jal	10003a32 <vListInitialise>
    vListInitialise( &xPendingReadyList );
10003744:	1001c7b7          	lui	a5,0x1001c
10003748:	16878513          	addi	a0,a5,360 # 1001c168 <xPendingReadyList>
1000374c:	24dd                	jal	10003a32 <vListInitialise>

    #if ( INCLUDE_vTaskDelete == 1 )
    {
        vListInitialise( &xTasksWaitingTermination );
1000374e:	1001c7b7          	lui	a5,0x1001c
10003752:	17c78513          	addi	a0,a5,380 # 1001c17c <xTasksWaitingTermination>
10003756:	2cf1                	jal	10003a32 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskDelete */

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        vListInitialise( &xSuspendedTaskList );
10003758:	1001c7b7          	lui	a5,0x1001c
1000375c:	19478513          	addi	a0,a5,404 # 1001c194 <xSuspendedTaskList>
10003760:	2cc9                	jal	10003a32 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskSuspend */

    /* Start with pxDelayedTaskList using list1 and the pxOverflowDelayedTaskList
     * using list2. */
    pxDelayedTaskList = &xDelayedTaskList1;
10003762:	1001c7b7          	lui	a5,0x1001c
10003766:	1001c737          	lui	a4,0x1001c
1000376a:	13870713          	addi	a4,a4,312 # 1001c138 <xDelayedTaskList1>
1000376e:	16e7a023          	sw	a4,352(a5) # 1001c160 <pxDelayedTaskList>
    pxOverflowDelayedTaskList = &xDelayedTaskList2;
10003772:	1001c7b7          	lui	a5,0x1001c
10003776:	1001c737          	lui	a4,0x1001c
1000377a:	14c70713          	addi	a4,a4,332 # 1001c14c <xDelayedTaskList2>
1000377e:	16e7a223          	sw	a4,356(a5) # 1001c164 <pxOverflowDelayedTaskList>
}
10003782:	0001                	nop
10003784:	40f2                	lw	ra,28(sp)
10003786:	4462                	lw	s0,24(sp)
10003788:	6105                	addi	sp,sp,32
1000378a:	8082                	ret

1000378c <prvCheckTasksWaitingTermination>:
/*-----------------------------------------------------------*/

static void prvCheckTasksWaitingTermination( void )
{
1000378c:	1101                	addi	sp,sp,-32
1000378e:	ce06                	sw	ra,28(sp)
10003790:	cc22                	sw	s0,24(sp)
10003792:	1000                	addi	s0,sp,32

10003794 <.LBB40>:
    {
        TCB_t * pxTCB;

        /* uxDeletedTasksWaitingCleanUp is used to prevent taskENTER_CRITICAL()
         * being called too often in the idle task. */
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003794:	a051                	j	10003818 <.L274>

10003796 <.L276>:
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                taskENTER_CRITICAL();
10003796:	30047073          	csrci	mstatus,8
1000379a:	1000c7b7          	lui	a5,0x1000c
1000379e:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100037a2:	00178713          	addi	a4,a5,1
100037a6:	1000c7b7          	lui	a5,0x1000c
100037aa:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
                {
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xTasksWaitingTermination ) );
100037ae:	1001c7b7          	lui	a5,0x1001c
100037b2:	17c78793          	addi	a5,a5,380 # 1001c17c <xTasksWaitingTermination>
100037b6:	47dc                	lw	a5,12(a5)
100037b8:	47dc                	lw	a5,12(a5)
100037ba:	fef42623          	sw	a5,-20(s0)
                        ( void ) uxListRemove( &( pxTCB->xStateListItem ) );
100037be:	fec42783          	lw	a5,-20(s0)
100037c2:	0791                	addi	a5,a5,4
100037c4:	853e                	mv	a0,a5
100037c6:	26ed                	jal	10003bb0 <uxListRemove>
                        --uxCurrentNumberOfTasks;
100037c8:	1001c7b7          	lui	a5,0x1001c
100037cc:	1a87a783          	lw	a5,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
100037d0:	fff78713          	addi	a4,a5,-1
100037d4:	1001c7b7          	lui	a5,0x1001c
100037d8:	1ae7a423          	sw	a4,424(a5) # 1001c1a8 <uxCurrentNumberOfTasks>
                        --uxDeletedTasksWaitingCleanUp;
100037dc:	1001c7b7          	lui	a5,0x1001c
100037e0:	1907a783          	lw	a5,400(a5) # 1001c190 <uxDeletedTasksWaitingCleanUp>
100037e4:	fff78713          	addi	a4,a5,-1
100037e8:	1001c7b7          	lui	a5,0x1001c
100037ec:	18e7a823          	sw	a4,400(a5) # 1001c190 <uxDeletedTasksWaitingCleanUp>
                    }
                }
                taskEXIT_CRITICAL();
100037f0:	1000c7b7          	lui	a5,0x1000c
100037f4:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100037f8:	fff78713          	addi	a4,a5,-1
100037fc:	1000c7b7          	lui	a5,0x1000c
10003800:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10003804:	1000c7b7          	lui	a5,0x1000c
10003808:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000380c:	e399                	bnez	a5,10003812 <.L275>
1000380e:	30046073          	csrsi	mstatus,8

10003812 <.L275>:

                prvDeleteTCB( pxTCB );
10003812:	fec42503          	lw	a0,-20(s0)
10003816:	2821                	jal	1000382e <prvDeleteTCB>

10003818 <.L274>:
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003818:	1001c7b7          	lui	a5,0x1001c
1000381c:	1907a783          	lw	a5,400(a5) # 1001c190 <uxDeletedTasksWaitingCleanUp>
10003820:	fbbd                	bnez	a5,10003796 <.L276>

10003822 <.LBE40>:
            }
            #endif /* #if( configNUMBER_OF_CORES == 1 ) */
        }
    }
    #endif /* INCLUDE_vTaskDelete */
}
10003822:	0001                	nop
10003824:	0001                	nop
10003826:	40f2                	lw	ra,28(sp)
10003828:	4462                	lw	s0,24(sp)
1000382a:	6105                	addi	sp,sp,32
1000382c:	8082                	ret

1000382e <prvDeleteTCB>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    static void prvDeleteTCB( TCB_t * pxTCB )
    {
1000382e:	1101                	addi	sp,sp,-32
10003830:	ce06                	sw	ra,28(sp)
10003832:	cc22                	sw	s0,24(sp)
10003834:	1000                	addi	s0,sp,32
10003836:	fea42623          	sw	a0,-20(s0)

        #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) && ( portUSING_MPU_WRAPPERS == 0 ) )
        {
            /* The task can only have been allocated dynamically - free both
             * the stack and TCB. */
            vPortFreeStack( pxTCB->pxStack );
1000383a:	fec42783          	lw	a5,-20(s0)
1000383e:	5b9c                	lw	a5,48(a5)
10003840:	853e                	mv	a0,a5
10003842:	9a9fe0ef          	jal	100021ea <vPortFree>
            vPortFree( pxTCB );
10003846:	fec42503          	lw	a0,-20(s0)
1000384a:	9a1fe0ef          	jal	100021ea <vPortFree>
                configASSERT( pxTCB->ucStaticallyAllocated == tskSTATICALLY_ALLOCATED_STACK_AND_TCB );
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
    }
1000384e:	0001                	nop
10003850:	40f2                	lw	ra,28(sp)
10003852:	4462                	lw	s0,24(sp)
10003854:	6105                	addi	sp,sp,32
10003856:	8082                	ret

10003858 <prvResetNextTaskUnblockTime>:

#endif /* INCLUDE_vTaskDelete */
/*-----------------------------------------------------------*/

static void prvResetNextTaskUnblockTime( void )
{
10003858:	1141                	addi	sp,sp,-16
1000385a:	c606                	sw	ra,12(sp)
1000385c:	c422                	sw	s0,8(sp)
1000385e:	0800                	addi	s0,sp,16
    if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10003860:	1001c7b7          	lui	a5,0x1001c
10003864:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
10003868:	439c                	lw	a5,0(a5)
1000386a:	e799                	bnez	a5,10003878 <.L304>
    {
        /* The new current delayed list is empty.  Set xNextTaskUnblockTime to
         * the maximum possible value so it is  extremely unlikely that the
         * if( xTickCount >= xNextTaskUnblockTime ) test will pass until
         * there is an item in the delayed list. */
        xNextTaskUnblockTime = portMAX_DELAY;
1000386c:	1001c7b7          	lui	a5,0x1001c
10003870:	577d                	li	a4,-1
10003872:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
         * the item at the head of the delayed list.  This is the time at
         * which the task at the head of the delayed list should be removed
         * from the Blocked state. */
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
    }
}
10003876:	a819                	j	1000388c <.L306>

10003878 <.L304>:
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
10003878:	1001c7b7          	lui	a5,0x1001c
1000387c:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
10003880:	47dc                	lw	a5,12(a5)
10003882:	4398                	lw	a4,0(a5)
10003884:	1001c7b7          	lui	a5,0x1001c
10003888:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>

1000388c <.L306>:
}
1000388c:	0001                	nop
1000388e:	40b2                	lw	ra,12(sp)
10003890:	4422                	lw	s0,8(sp)
10003892:	0141                	addi	sp,sp,16
10003894:	8082                	ret

10003896 <xTaskGetCurrentTaskHandle>:

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_RECURSIVE_MUTEXES == 1 ) ) || ( configNUMBER_OF_CORES > 1 )

    #if ( configNUMBER_OF_CORES == 1 )
        TaskHandle_t xTaskGetCurrentTaskHandle( void )
        {
10003896:	1101                	addi	sp,sp,-32
10003898:	ce06                	sw	ra,28(sp)
1000389a:	cc22                	sw	s0,24(sp)
1000389c:	1000                	addi	s0,sp,32
            traceENTER_xTaskGetCurrentTaskHandle();

            /* A critical section is not required as this is not called from
             * an interrupt and the current TCB will always be the same for any
             * individual execution thread. */
            xReturn = pxCurrentTCB;
1000389e:	1001c7b7          	lui	a5,0x1001c
100038a2:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100038a6:	fef42623          	sw	a5,-20(s0)

            traceRETURN_xTaskGetCurrentTaskHandle( xReturn );

            return xReturn;
100038aa:	fec42783          	lw	a5,-20(s0)
        }
100038ae:	853e                	mv	a0,a5
100038b0:	40f2                	lw	ra,28(sp)
100038b2:	4462                	lw	s0,24(sp)
100038b4:	6105                	addi	sp,sp,32
100038b6:	8082                	ret

100038b8 <prvAddCurrentTaskToDelayedList>:
#endif /* if ( ( configGENERATE_RUN_TIME_STATS == 1 ) && ( INCLUDE_xTaskGetIdleTaskHandle == 1 ) ) */
/*-----------------------------------------------------------*/

static void prvAddCurrentTaskToDelayedList( TickType_t xTicksToWait,
                                            const BaseType_t xCanBlockIndefinitely )
{
100038b8:	7139                	addi	sp,sp,-64
100038ba:	de06                	sw	ra,60(sp)
100038bc:	dc22                	sw	s0,56(sp)
100038be:	0080                	addi	s0,sp,64
100038c0:	fca42623          	sw	a0,-52(s0)
100038c4:	fcb42423          	sw	a1,-56(s0)
    TickType_t xTimeToWake;
    const TickType_t xConstTickCount = xTickCount;
100038c8:	1001c7b7          	lui	a5,0x1001c
100038cc:	1ac7a783          	lw	a5,428(a5) # 1001c1ac <xTickCount>
100038d0:	fef42623          	sw	a5,-20(s0)
    List_t * const pxDelayedList = pxDelayedTaskList;
100038d4:	1001c7b7          	lui	a5,0x1001c
100038d8:	1607a783          	lw	a5,352(a5) # 1001c160 <pxDelayedTaskList>
100038dc:	fef42423          	sw	a5,-24(s0)
    List_t * const pxOverflowDelayedList = pxOverflowDelayedTaskList;
100038e0:	1001c7b7          	lui	a5,0x1001c
100038e4:	1647a783          	lw	a5,356(a5) # 1001c164 <pxOverflowDelayedTaskList>
100038e8:	fef42223          	sw	a5,-28(s0)
    #if ( INCLUDE_xTaskAbortDelay == 1 )
    {
        /* About to enter a delayed list, so ensure the ucDelayAborted flag is
         * reset to pdFALSE so it can be detected as having been set to pdTRUE
         * when the task leaves the Blocked state. */
        pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
100038ec:	1001c7b7          	lui	a5,0x1001c
100038f0:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100038f4:	04078ca3          	sb	zero,89(a5)
    }
    #endif

    /* Remove the task from the ready list before adding it to the blocked list
     * as the same list item is used for both lists. */
    if( uxListRemove( &( pxCurrentTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
100038f8:	1001c7b7          	lui	a5,0x1001c
100038fc:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003900:	0791                	addi	a5,a5,4
10003902:	853e                	mv	a0,a5
10003904:	2475                	jal	10003bb0 <uxListRemove>
10003906:	87aa                	mv	a5,a0
10003908:	e785                	bnez	a5,10003930 <.L418>
    {
        /* The current task must be in a ready list, so there is no need to
         * check, and the port reset macro can be called directly. */
        portRESET_READY_PRIORITY( pxCurrentTCB->uxPriority, uxTopReadyPriority );
1000390a:	1001c7b7          	lui	a5,0x1001c
1000390e:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003912:	57dc                	lw	a5,44(a5)
10003914:	4705                	li	a4,1
10003916:	00f717b3          	sll	a5,a4,a5
1000391a:	fff7c713          	not	a4,a5
1000391e:	1001c7b7          	lui	a5,0x1001c
10003922:	1b07a783          	lw	a5,432(a5) # 1001c1b0 <uxTopReadyPriority>
10003926:	8f7d                	and	a4,a4,a5
10003928:	1001c7b7          	lui	a5,0x1001c
1000392c:	1ae7a823          	sw	a4,432(a5) # 1001c1b0 <uxTopReadyPriority>

10003930 <.L418>:
        mtCOVERAGE_TEST_MARKER();
    }

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        if( ( xTicksToWait == portMAX_DELAY ) && ( xCanBlockIndefinitely != pdFALSE ) )
10003930:	fcc42703          	lw	a4,-52(s0)
10003934:	57fd                	li	a5,-1
10003936:	08f71463          	bne	a4,a5,100039be <.L419>
1000393a:	fc842783          	lw	a5,-56(s0)
1000393e:	c3c1                	beqz	a5,100039be <.L419>

10003940 <.LBB53>:
        {
            /* Add the task to the suspended task list instead of a delayed task
             * list to ensure it is not woken by a timing event.  It will block
             * indefinitely. */
            listINSERT_END( &xSuspendedTaskList, &( pxCurrentTCB->xStateListItem ) );
10003940:	1001c7b7          	lui	a5,0x1001c
10003944:	19478793          	addi	a5,a5,404 # 1001c194 <xSuspendedTaskList>
10003948:	43dc                	lw	a5,4(a5)
1000394a:	fef42023          	sw	a5,-32(s0)
1000394e:	1001c7b7          	lui	a5,0x1001c
10003952:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003956:	fe042703          	lw	a4,-32(s0)
1000395a:	c798                	sw	a4,8(a5)
1000395c:	1001c7b7          	lui	a5,0x1001c
10003960:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003964:	fe042703          	lw	a4,-32(s0)
10003968:	4718                	lw	a4,8(a4)
1000396a:	c7d8                	sw	a4,12(a5)
1000396c:	1001c7b7          	lui	a5,0x1001c
10003970:	0a87a703          	lw	a4,168(a5) # 1001c0a8 <pxCurrentTCB>
10003974:	fe042783          	lw	a5,-32(s0)
10003978:	479c                	lw	a5,8(a5)
1000397a:	0711                	addi	a4,a4,4
1000397c:	c3d8                	sw	a4,4(a5)
1000397e:	1001c7b7          	lui	a5,0x1001c
10003982:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003986:	00478713          	addi	a4,a5,4
1000398a:	fe042783          	lw	a5,-32(s0)
1000398e:	c798                	sw	a4,8(a5)
10003990:	1001c7b7          	lui	a5,0x1001c
10003994:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003998:	1001c737          	lui	a4,0x1001c
1000399c:	19470713          	addi	a4,a4,404 # 1001c194 <xSuspendedTaskList>
100039a0:	cbd8                	sw	a4,20(a5)
100039a2:	1001c7b7          	lui	a5,0x1001c
100039a6:	19478793          	addi	a5,a5,404 # 1001c194 <xSuspendedTaskList>
100039aa:	439c                	lw	a5,0(a5)
100039ac:	00178713          	addi	a4,a5,1
100039b0:	1001c7b7          	lui	a5,0x1001c
100039b4:	19478793          	addi	a5,a5,404 # 1001c194 <xSuspendedTaskList>
100039b8:	c398                	sw	a4,0(a5)

100039ba <.LBE53>:
100039ba:	0001                	nop

        /* Avoid compiler warning when INCLUDE_vTaskSuspend is not 1. */
        ( void ) xCanBlockIndefinitely;
    }
    #endif /* INCLUDE_vTaskSuspend */
}
100039bc:	a0b5                	j	10003a28 <.L422>

100039be <.L419>:
            xTimeToWake = xConstTickCount + xTicksToWait;
100039be:	fec42703          	lw	a4,-20(s0)
100039c2:	fcc42783          	lw	a5,-52(s0)
100039c6:	97ba                	add	a5,a5,a4
100039c8:	fcf42e23          	sw	a5,-36(s0)
            listSET_LIST_ITEM_VALUE( &( pxCurrentTCB->xStateListItem ), xTimeToWake );
100039cc:	1001c7b7          	lui	a5,0x1001c
100039d0:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100039d4:	fdc42703          	lw	a4,-36(s0)
100039d8:	c3d8                	sw	a4,4(a5)
            if( xTimeToWake < xConstTickCount )
100039da:	fdc42703          	lw	a4,-36(s0)
100039de:	fec42783          	lw	a5,-20(s0)
100039e2:	00f77c63          	bgeu	a4,a5,100039fa <.L421>
                vListInsert( pxOverflowDelayedList, &( pxCurrentTCB->xStateListItem ) );
100039e6:	1001c7b7          	lui	a5,0x1001c
100039ea:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
100039ee:	0791                	addi	a5,a5,4
100039f0:	85be                	mv	a1,a5
100039f2:	fe442503          	lw	a0,-28(s0)
100039f6:	2a11                	jal	10003b0a <vListInsert>
}
100039f8:	a805                	j	10003a28 <.L422>

100039fa <.L421>:
                vListInsert( pxDelayedList, &( pxCurrentTCB->xStateListItem ) );
100039fa:	1001c7b7          	lui	a5,0x1001c
100039fe:	0a87a783          	lw	a5,168(a5) # 1001c0a8 <pxCurrentTCB>
10003a02:	0791                	addi	a5,a5,4
10003a04:	85be                	mv	a1,a5
10003a06:	fe842503          	lw	a0,-24(s0)
10003a0a:	2201                	jal	10003b0a <vListInsert>
                if( xTimeToWake < xNextTaskUnblockTime )
10003a0c:	1001c7b7          	lui	a5,0x1001c
10003a10:	1c87a783          	lw	a5,456(a5) # 1001c1c8 <xNextTaskUnblockTime>
10003a14:	fdc42703          	lw	a4,-36(s0)
10003a18:	00f77863          	bgeu	a4,a5,10003a28 <.L422>
                    xNextTaskUnblockTime = xTimeToWake;
10003a1c:	1001c7b7          	lui	a5,0x1001c
10003a20:	fdc42703          	lw	a4,-36(s0)
10003a24:	1ce7a423          	sw	a4,456(a5) # 1001c1c8 <xNextTaskUnblockTime>

10003a28 <.L422>:
}
10003a28:	0001                	nop
10003a2a:	50f2                	lw	ra,60(sp)
10003a2c:	5462                	lw	s0,56(sp)
10003a2e:	6121                	addi	sp,sp,64
10003a30:	8082                	ret

10003a32 <vListInitialise>:
/*-----------------------------------------------------------
* PUBLIC LIST API documented in list.h
*----------------------------------------------------------*/

void vListInitialise( List_t * const pxList )
{
10003a32:	1101                	addi	sp,sp,-32
10003a34:	ce06                	sw	ra,28(sp)
10003a36:	cc22                	sw	s0,24(sp)
10003a38:	1000                	addi	s0,sp,32
10003a3a:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialise( pxList );

    /* The list structure contains a list item which is used to mark the
     * end of the list.  To initialise the list the list end is inserted
     * as the only list entry. */
    pxList->pxIndex = ( ListItem_t * ) &( pxList->xListEnd );
10003a3e:	fec42783          	lw	a5,-20(s0)
10003a42:	00878713          	addi	a4,a5,8
10003a46:	fec42783          	lw	a5,-20(s0)
10003a4a:	c3d8                	sw	a4,4(a5)

    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );

    /* The list end value is the highest possible value in the list to
     * ensure it remains at the end of the list. */
    pxList->xListEnd.xItemValue = portMAX_DELAY;
10003a4c:	fec42783          	lw	a5,-20(s0)
10003a50:	577d                	li	a4,-1
10003a52:	c798                	sw	a4,8(a5)

    /* The list end next and previous pointers point to itself so we know
     * when the list is empty. */
    pxList->xListEnd.pxNext = ( ListItem_t * ) &( pxList->xListEnd );
10003a54:	fec42783          	lw	a5,-20(s0)
10003a58:	00878713          	addi	a4,a5,8
10003a5c:	fec42783          	lw	a5,-20(s0)
10003a60:	c7d8                	sw	a4,12(a5)
    pxList->xListEnd.pxPrevious = ( ListItem_t * ) &( pxList->xListEnd );
10003a62:	fec42783          	lw	a5,-20(s0)
10003a66:	00878713          	addi	a4,a5,8
10003a6a:	fec42783          	lw	a5,-20(s0)
10003a6e:	cb98                	sw	a4,16(a5)
        pxList->xListEnd.pxContainer = NULL;
        listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );
    }
    #endif

    pxList->uxNumberOfItems = ( UBaseType_t ) 0U;
10003a70:	fec42783          	lw	a5,-20(s0)
10003a74:	0007a023          	sw	zero,0(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_LIST_INTEGRITY_CHECK_1_VALUE( pxList );
    listSET_LIST_INTEGRITY_CHECK_2_VALUE( pxList );

    traceRETURN_vListInitialise();
}
10003a78:	0001                	nop
10003a7a:	40f2                	lw	ra,28(sp)
10003a7c:	4462                	lw	s0,24(sp)
10003a7e:	6105                	addi	sp,sp,32
10003a80:	8082                	ret

10003a82 <vListInitialiseItem>:
/*-----------------------------------------------------------*/

void vListInitialiseItem( ListItem_t * const pxItem )
{
10003a82:	1101                	addi	sp,sp,-32
10003a84:	ce06                	sw	ra,28(sp)
10003a86:	cc22                	sw	s0,24(sp)
10003a88:	1000                	addi	s0,sp,32
10003a8a:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialiseItem( pxItem );

    /* Make sure the list item is not recorded as being on a list. */
    pxItem->pxContainer = NULL;
10003a8e:	fec42783          	lw	a5,-20(s0)
10003a92:	0007a823          	sw	zero,16(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );
    listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );

    traceRETURN_vListInitialiseItem();
}
10003a96:	0001                	nop
10003a98:	40f2                	lw	ra,28(sp)
10003a9a:	4462                	lw	s0,24(sp)
10003a9c:	6105                	addi	sp,sp,32
10003a9e:	8082                	ret

10003aa0 <vListInsertEnd>:
/*-----------------------------------------------------------*/

void vListInsertEnd( List_t * const pxList,
                     ListItem_t * const pxNewListItem )
{
10003aa0:	7179                	addi	sp,sp,-48
10003aa2:	d606                	sw	ra,44(sp)
10003aa4:	d422                	sw	s0,40(sp)
10003aa6:	1800                	addi	s0,sp,48
10003aa8:	fca42e23          	sw	a0,-36(s0)
10003aac:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * const pxIndex = pxList->pxIndex;
10003ab0:	fdc42783          	lw	a5,-36(s0)
10003ab4:	43dc                	lw	a5,4(a5)
10003ab6:	fef42623          	sw	a5,-20(s0)
    listTEST_LIST_ITEM_INTEGRITY( pxNewListItem );

    /* Insert a new list item into pxList, but rather than sort the list,
     * makes the new list item the last item to be removed by a call to
     * listGET_OWNER_OF_NEXT_ENTRY(). */
    pxNewListItem->pxNext = pxIndex;
10003aba:	fd842783          	lw	a5,-40(s0)
10003abe:	fec42703          	lw	a4,-20(s0)
10003ac2:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxPrevious = pxIndex->pxPrevious;
10003ac4:	fec42783          	lw	a5,-20(s0)
10003ac8:	4798                	lw	a4,8(a5)
10003aca:	fd842783          	lw	a5,-40(s0)
10003ace:	c798                	sw	a4,8(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    pxIndex->pxPrevious->pxNext = pxNewListItem;
10003ad0:	fec42783          	lw	a5,-20(s0)
10003ad4:	479c                	lw	a5,8(a5)
10003ad6:	fd842703          	lw	a4,-40(s0)
10003ada:	c3d8                	sw	a4,4(a5)
    pxIndex->pxPrevious = pxNewListItem;
10003adc:	fec42783          	lw	a5,-20(s0)
10003ae0:	fd842703          	lw	a4,-40(s0)
10003ae4:	c798                	sw	a4,8(a5)

    /* Remember which list the item is in. */
    pxNewListItem->pxContainer = pxList;
10003ae6:	fd842783          	lw	a5,-40(s0)
10003aea:	fdc42703          	lw	a4,-36(s0)
10003aee:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003af0:	fdc42783          	lw	a5,-36(s0)
10003af4:	439c                	lw	a5,0(a5)
10003af6:	00178713          	addi	a4,a5,1
10003afa:	fdc42783          	lw	a5,-36(s0)
10003afe:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsertEnd();
}
10003b00:	0001                	nop
10003b02:	50b2                	lw	ra,44(sp)
10003b04:	5422                	lw	s0,40(sp)
10003b06:	6145                	addi	sp,sp,48
10003b08:	8082                	ret

10003b0a <vListInsert>:
/*-----------------------------------------------------------*/

void vListInsert( List_t * const pxList,
                  ListItem_t * const pxNewListItem )
{
10003b0a:	7179                	addi	sp,sp,-48
10003b0c:	d606                	sw	ra,44(sp)
10003b0e:	d422                	sw	s0,40(sp)
10003b10:	1800                	addi	s0,sp,48
10003b12:	fca42e23          	sw	a0,-36(s0)
10003b16:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * pxIterator;
    const TickType_t xValueOfInsertion = pxNewListItem->xItemValue;
10003b1a:	fd842783          	lw	a5,-40(s0)
10003b1e:	439c                	lw	a5,0(a5)
10003b20:	fef42423          	sw	a5,-24(s0)
     * new list item should be placed after it.  This ensures that TCBs which are
     * stored in ready lists (all of which have the same xItemValue value) get a
     * share of the CPU.  However, if the xItemValue is the same as the back marker
     * the iteration loop below will not end.  Therefore the value is checked
     * first, and the algorithm slightly modified if necessary. */
    if( xValueOfInsertion == portMAX_DELAY )
10003b24:	fe842703          	lw	a4,-24(s0)
10003b28:	57fd                	li	a5,-1
10003b2a:	00f71863          	bne	a4,a5,10003b3a <.L5>
    {
        pxIterator = pxList->xListEnd.pxPrevious;
10003b2e:	fdc42783          	lw	a5,-36(s0)
10003b32:	4b9c                	lw	a5,16(a5)
10003b34:	fef42623          	sw	a5,-20(s0)
10003b38:	a025                	j	10003b60 <.L6>

10003b3a <.L5>:
        *   5) If the FreeRTOS port supports interrupt nesting then ensure that
        *      the priority of the tick interrupt is at or below
        *      configMAX_SYSCALL_INTERRUPT_PRIORITY.
        **********************************************************************/

        for( pxIterator = ( ListItem_t * ) &( pxList->xListEnd ); pxIterator->pxNext->xItemValue <= xValueOfInsertion; pxIterator = pxIterator->pxNext )
10003b3a:	fdc42783          	lw	a5,-36(s0)
10003b3e:	07a1                	addi	a5,a5,8
10003b40:	fef42623          	sw	a5,-20(s0)
10003b44:	a031                	j	10003b50 <.L7>

10003b46 <.L8>:
10003b46:	fec42783          	lw	a5,-20(s0)
10003b4a:	43dc                	lw	a5,4(a5)
10003b4c:	fef42623          	sw	a5,-20(s0)

10003b50 <.L7>:
10003b50:	fec42783          	lw	a5,-20(s0)
10003b54:	43dc                	lw	a5,4(a5)
10003b56:	439c                	lw	a5,0(a5)
10003b58:	fe842703          	lw	a4,-24(s0)
10003b5c:	fef775e3          	bgeu	a4,a5,10003b46 <.L8>

10003b60 <.L6>:
             * IF YOU FIND YOUR CODE STUCK HERE, SEE THE NOTE JUST ABOVE.
             */
        }
    }

    pxNewListItem->pxNext = pxIterator->pxNext;
10003b60:	fec42783          	lw	a5,-20(s0)
10003b64:	43d8                	lw	a4,4(a5)
10003b66:	fd842783          	lw	a5,-40(s0)
10003b6a:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxNext->pxPrevious = pxNewListItem;
10003b6c:	fd842783          	lw	a5,-40(s0)
10003b70:	43dc                	lw	a5,4(a5)
10003b72:	fd842703          	lw	a4,-40(s0)
10003b76:	c798                	sw	a4,8(a5)
    pxNewListItem->pxPrevious = pxIterator;
10003b78:	fd842783          	lw	a5,-40(s0)
10003b7c:	fec42703          	lw	a4,-20(s0)
10003b80:	c798                	sw	a4,8(a5)
    pxIterator->pxNext = pxNewListItem;
10003b82:	fec42783          	lw	a5,-20(s0)
10003b86:	fd842703          	lw	a4,-40(s0)
10003b8a:	c3d8                	sw	a4,4(a5)

    /* Remember which list the item is in.  This allows fast removal of the
     * item later. */
    pxNewListItem->pxContainer = pxList;
10003b8c:	fd842783          	lw	a5,-40(s0)
10003b90:	fdc42703          	lw	a4,-36(s0)
10003b94:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003b96:	fdc42783          	lw	a5,-36(s0)
10003b9a:	439c                	lw	a5,0(a5)
10003b9c:	00178713          	addi	a4,a5,1
10003ba0:	fdc42783          	lw	a5,-36(s0)
10003ba4:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsert();
}
10003ba6:	0001                	nop
10003ba8:	50b2                	lw	ra,44(sp)
10003baa:	5422                	lw	s0,40(sp)
10003bac:	6145                	addi	sp,sp,48
10003bae:	8082                	ret

10003bb0 <uxListRemove>:
/*-----------------------------------------------------------*/


UBaseType_t uxListRemove( ListItem_t * const pxItemToRemove )
{
10003bb0:	7179                	addi	sp,sp,-48
10003bb2:	d606                	sw	ra,44(sp)
10003bb4:	d422                	sw	s0,40(sp)
10003bb6:	1800                	addi	s0,sp,48
10003bb8:	fca42e23          	sw	a0,-36(s0)
    /* The list item knows which list it is in.  Obtain the list from the list
     * item. */
    List_t * const pxList = pxItemToRemove->pxContainer;
10003bbc:	fdc42783          	lw	a5,-36(s0)
10003bc0:	4b9c                	lw	a5,16(a5)
10003bc2:	fef42623          	sw	a5,-20(s0)

    traceENTER_uxListRemove( pxItemToRemove );

    pxItemToRemove->pxNext->pxPrevious = pxItemToRemove->pxPrevious;
10003bc6:	fdc42783          	lw	a5,-36(s0)
10003bca:	43dc                	lw	a5,4(a5)
10003bcc:	fdc42703          	lw	a4,-36(s0)
10003bd0:	4718                	lw	a4,8(a4)
10003bd2:	c798                	sw	a4,8(a5)
    pxItemToRemove->pxPrevious->pxNext = pxItemToRemove->pxNext;
10003bd4:	fdc42783          	lw	a5,-36(s0)
10003bd8:	479c                	lw	a5,8(a5)
10003bda:	fdc42703          	lw	a4,-36(s0)
10003bde:	4358                	lw	a4,4(a4)
10003be0:	c3d8                	sw	a4,4(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    /* Make sure the index is left pointing to a valid item. */
    if( pxList->pxIndex == pxItemToRemove )
10003be2:	fec42783          	lw	a5,-20(s0)
10003be6:	43dc                	lw	a5,4(a5)
10003be8:	fdc42703          	lw	a4,-36(s0)
10003bec:	00f71863          	bne	a4,a5,10003bfc <.L10>
    {
        pxList->pxIndex = pxItemToRemove->pxPrevious;
10003bf0:	fdc42783          	lw	a5,-36(s0)
10003bf4:	4798                	lw	a4,8(a5)
10003bf6:	fec42783          	lw	a5,-20(s0)
10003bfa:	c3d8                	sw	a4,4(a5)

10003bfc <.L10>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxItemToRemove->pxContainer = NULL;
10003bfc:	fdc42783          	lw	a5,-36(s0)
10003c00:	0007a823          	sw	zero,16(a5)
    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems - 1U );
10003c04:	fec42783          	lw	a5,-20(s0)
10003c08:	439c                	lw	a5,0(a5)
10003c0a:	fff78713          	addi	a4,a5,-1
10003c0e:	fec42783          	lw	a5,-20(s0)
10003c12:	c398                	sw	a4,0(a5)

    traceRETURN_uxListRemove( pxList->uxNumberOfItems );

    return pxList->uxNumberOfItems;
10003c14:	fec42783          	lw	a5,-20(s0)
10003c18:	439c                	lw	a5,0(a5)
}
10003c1a:	853e                	mv	a0,a5
10003c1c:	50b2                	lw	ra,44(sp)
10003c1e:	5422                	lw	s0,40(sp)
10003c20:	6145                	addi	sp,sp,48
10003c22:	8082                	ret

10003c24 <xTimerCreateTimerTask>:
                                       TimerCallbackFunction_t pxCallbackFunction,
                                       Timer_t * pxNewTimer ) PRIVILEGED_FUNCTION;
/*-----------------------------------------------------------*/

    BaseType_t xTimerCreateTimerTask( void )
    {
10003c24:	1101                	addi	sp,sp,-32
10003c26:	ce06                	sw	ra,28(sp)
10003c28:	cc22                	sw	s0,24(sp)
10003c2a:	1000                	addi	s0,sp,32
        BaseType_t xReturn = pdFAIL;
10003c2c:	fe042623          	sw	zero,-20(s0)

        /* This function is called when the scheduler is started if
         * configUSE_TIMERS is set to 1.  Check that the infrastructure used by the
         * timer service task has been created/initialised.  If timers have already
         * been created then the initialisation will already have been performed. */
        prvCheckForValidListAndQueue();
10003c30:	2ba9                	jal	1000418a <prvCheckForValidListAndQueue>

        if( xTimerQueue != NULL )
10003c32:	1001c7b7          	lui	a5,0x1001c
10003c36:	2047a783          	lw	a5,516(a5) # 1001c204 <xTimerQueue>
10003c3a:	c78d                	beqz	a5,10003c64 <.L2>
                        xReturn = pdPASS;
                    }
                }
                #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
                {
                    xReturn = xTaskCreate( &prvTimerTask,
10003c3c:	1001c7b7          	lui	a5,0x1001c
10003c40:	20878793          	addi	a5,a5,520 # 1001c208 <xTimerTaskHandle>
10003c44:	4719                	li	a4,6
10003c46:	4681                	li	a3,0
10003c48:	06e00613          	li	a2,110
10003c4c:	1000a5b7          	lui	a1,0x1000a
10003c50:	d9058593          	addi	a1,a1,-624 # 10009d90 <.LC0>
10003c54:	10004537          	lui	a0,0x10004
10003c58:	d4250513          	addi	a0,a0,-702 # 10003d42 <prvTimerTask>
10003c5c:	8c7fe0ef          	jal	10002522 <xTaskCreate>
10003c60:	fea42623          	sw	a0,-20(s0)

10003c64 <.L2>:

        configASSERT( xReturn );

        traceRETURN_xTimerCreateTimerTask( xReturn );

        return xReturn;
10003c64:	fec42783          	lw	a5,-20(s0)
    }
10003c68:	853e                	mv	a0,a5
10003c6a:	40f2                	lw	ra,28(sp)
10003c6c:	4462                	lw	s0,24(sp)
10003c6e:	6105                	addi	sp,sp,32
10003c70:	8082                	ret

10003c72 <prvReloadTimer>:
/*-----------------------------------------------------------*/

    static void prvReloadTimer( Timer_t * const pxTimer,
                                TickType_t xExpiredTime,
                                const TickType_t xTimeNow )
    {
10003c72:	1101                	addi	sp,sp,-32
10003c74:	ce06                	sw	ra,28(sp)
10003c76:	cc22                	sw	s0,24(sp)
10003c78:	1000                	addi	s0,sp,32
10003c7a:	fea42623          	sw	a0,-20(s0)
10003c7e:	feb42423          	sw	a1,-24(s0)
10003c82:	fec42223          	sw	a2,-28(s0)
        /* Insert the timer into the appropriate list for the next expiry time.
         * If the next expiry time has already passed, advance the expiry time,
         * call the callback function, and try again. */
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
10003c86:	a839                	j	10003ca4 <.L38>

10003c88 <.L39>:
        {
            /* Advance the expiry time. */
            xExpiredTime += pxTimer->xTimerPeriodInTicks;
10003c88:	fec42783          	lw	a5,-20(s0)
10003c8c:	4f9c                	lw	a5,24(a5)
10003c8e:	fe842703          	lw	a4,-24(s0)
10003c92:	97ba                	add	a5,a5,a4
10003c94:	fef42423          	sw	a5,-24(s0)

            /* Call the timer callback. */
            traceTIMER_EXPIRED( pxTimer );
            pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10003c98:	fec42783          	lw	a5,-20(s0)
10003c9c:	539c                	lw	a5,32(a5)
10003c9e:	fec42503          	lw	a0,-20(s0)
10003ca2:	9782                	jalr	a5

10003ca4 <.L38>:
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
10003ca4:	fec42783          	lw	a5,-20(s0)
10003ca8:	4f98                	lw	a4,24(a5)
10003caa:	fe842783          	lw	a5,-24(s0)
10003cae:	97ba                	add	a5,a5,a4
10003cb0:	fe842683          	lw	a3,-24(s0)
10003cb4:	fe442603          	lw	a2,-28(s0)
10003cb8:	85be                	mv	a1,a5
10003cba:	fec42503          	lw	a0,-20(s0)
10003cbe:	2ac5                	jal	10003eae <prvInsertTimerInActiveList>
10003cc0:	87aa                	mv	a5,a0
10003cc2:	f3f9                	bnez	a5,10003c88 <.L39>
        }
    }
10003cc4:	0001                	nop
10003cc6:	0001                	nop
10003cc8:	40f2                	lw	ra,28(sp)
10003cca:	4462                	lw	s0,24(sp)
10003ccc:	6105                	addi	sp,sp,32
10003cce:	8082                	ret

10003cd0 <prvProcessExpiredTimer>:
/*-----------------------------------------------------------*/

    static void prvProcessExpiredTimer( const TickType_t xNextExpireTime,
                                        const TickType_t xTimeNow )
    {
10003cd0:	7179                	addi	sp,sp,-48
10003cd2:	d606                	sw	ra,44(sp)
10003cd4:	d422                	sw	s0,40(sp)
10003cd6:	1800                	addi	s0,sp,48
10003cd8:	fca42e23          	sw	a0,-36(s0)
10003cdc:	fcb42c23          	sw	a1,-40(s0)
        /* MISRA Ref 11.5.3 [Void pointer assignment] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
        /* coverity[misra_c_2012_rule_11_5_violation] */
        Timer_t * const pxTimer = ( Timer_t * ) listGET_OWNER_OF_HEAD_ENTRY( pxCurrentTimerList );
10003ce0:	1001c7b7          	lui	a5,0x1001c
10003ce4:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
10003ce8:	47dc                	lw	a5,12(a5)
10003cea:	47dc                	lw	a5,12(a5)
10003cec:	fef42623          	sw	a5,-20(s0)

        /* Remove the timer from the list of active timers.  A check has already
         * been performed to ensure the list is not empty. */

        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10003cf0:	fec42783          	lw	a5,-20(s0)
10003cf4:	0791                	addi	a5,a5,4
10003cf6:	853e                	mv	a0,a5
10003cf8:	3d65                	jal	10003bb0 <uxListRemove>

        /* If the timer is an auto-reload timer then calculate the next
         * expiry time and re-insert the timer in the list of active timers. */
        if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10003cfa:	fec42783          	lw	a5,-20(s0)
10003cfe:	0287c783          	lbu	a5,40(a5)
10003d02:	8b91                	andi	a5,a5,4
10003d04:	cb89                	beqz	a5,10003d16 <.L41>
        {
            prvReloadTimer( pxTimer, xNextExpireTime, xTimeNow );
10003d06:	fd842603          	lw	a2,-40(s0)
10003d0a:	fdc42583          	lw	a1,-36(s0)
10003d0e:	fec42503          	lw	a0,-20(s0)
10003d12:	3785                	jal	10003c72 <prvReloadTimer>
10003d14:	a821                	j	10003d2c <.L42>

10003d16 <.L41>:
        }
        else
        {
            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10003d16:	fec42783          	lw	a5,-20(s0)
10003d1a:	0287c783          	lbu	a5,40(a5)
10003d1e:	9bf9                	andi	a5,a5,-2
10003d20:	0ff7f713          	zext.b	a4,a5
10003d24:	fec42783          	lw	a5,-20(s0)
10003d28:	02e78423          	sb	a4,40(a5)

10003d2c <.L42>:
        }

        /* Call the timer callback. */
        traceTIMER_EXPIRED( pxTimer );
        pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10003d2c:	fec42783          	lw	a5,-20(s0)
10003d30:	539c                	lw	a5,32(a5)
10003d32:	fec42503          	lw	a0,-20(s0)
10003d36:	9782                	jalr	a5
    }
10003d38:	0001                	nop
10003d3a:	50b2                	lw	ra,44(sp)
10003d3c:	5422                	lw	s0,40(sp)
10003d3e:	6145                	addi	sp,sp,48
10003d40:	8082                	ret

10003d42 <prvTimerTask>:
/*-----------------------------------------------------------*/

    static portTASK_FUNCTION( prvTimerTask, pvParameters )
    {
10003d42:	7179                	addi	sp,sp,-48
10003d44:	d606                	sw	ra,44(sp)
10003d46:	d422                	sw	s0,40(sp)
10003d48:	1800                	addi	s0,sp,48
10003d4a:	fca42e23          	sw	a0,-36(s0)

10003d4e <.L44>:

        for( ; configCONTROL_INFINITE_LOOP(); )
        {
            /* Query the timers list to see if it contains any timers, and if so,
             * obtain the time at which the next timer will expire. */
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
10003d4e:	fe840793          	addi	a5,s0,-24
10003d52:	853e                	mv	a0,a5
10003d54:	2865                	jal	10003e0c <prvGetNextExpireTime>
10003d56:	fea42623          	sw	a0,-20(s0)

            /* If a timer has expired, process it.  Otherwise, block this task
             * until either a timer does expire, or a command is received. */
            prvProcessTimerOrBlockTask( xNextExpireTime, xListWasEmpty );
10003d5a:	fe842783          	lw	a5,-24(s0)
10003d5e:	85be                	mv	a1,a5
10003d60:	fec42503          	lw	a0,-20(s0)
10003d64:	2021                	jal	10003d6c <prvProcessTimerOrBlockTask>

            /* Empty the command queue. */
            prvProcessReceivedCommands();
10003d66:	2ae5                	jal	10003f5e <prvProcessReceivedCommands>
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
10003d68:	0001                	nop
10003d6a:	b7d5                	j	10003d4e <.L44>

10003d6c <prvProcessTimerOrBlockTask>:
    }
/*-----------------------------------------------------------*/

    static void prvProcessTimerOrBlockTask( const TickType_t xNextExpireTime,
                                            BaseType_t xListWasEmpty )
    {
10003d6c:	7179                	addi	sp,sp,-48
10003d6e:	d606                	sw	ra,44(sp)
10003d70:	d422                	sw	s0,40(sp)
10003d72:	1800                	addi	s0,sp,48
10003d74:	fca42e23          	sw	a0,-36(s0)
10003d78:	fcb42c23          	sw	a1,-40(s0)
        TickType_t xTimeNow;
        BaseType_t xTimerListsWereSwitched;

        vTaskSuspendAll();
10003d7c:	ddbfe0ef          	jal	10002b56 <vTaskSuspendAll>
            /* Obtain the time now to make an assessment as to whether the timer
             * has expired or not.  If obtaining the time causes the lists to switch
             * then don't process this timer as any timers that remained in the list
             * when the lists were switched will have been processed within the
             * prvSampleTimeNow() function. */
            xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
10003d80:	fe840793          	addi	a5,s0,-24
10003d84:	853e                	mv	a0,a5
10003d86:	28d9                	jal	10003e5c <prvSampleTimeNow>
10003d88:	fea42623          	sw	a0,-20(s0)

            if( xTimerListsWereSwitched == pdFALSE )
10003d8c:	fe842783          	lw	a5,-24(s0)
10003d90:	e7bd                	bnez	a5,10003dfe <.L46>
            {
                /* The tick count has not overflowed, has the timer expired? */
                if( ( xListWasEmpty == pdFALSE ) && ( xNextExpireTime <= xTimeNow ) )
10003d92:	fd842783          	lw	a5,-40(s0)
10003d96:	ef99                	bnez	a5,10003db4 <.L47>
10003d98:	fdc42703          	lw	a4,-36(s0)
10003d9c:	fec42783          	lw	a5,-20(s0)
10003da0:	00e7ea63          	bltu	a5,a4,10003db4 <.L47>
                {
                    ( void ) xTaskResumeAll();
10003da4:	dd9fe0ef          	jal	10002b7c <xTaskResumeAll>
                    prvProcessExpiredTimer( xNextExpireTime, xTimeNow );
10003da8:	fec42583          	lw	a1,-20(s0)
10003dac:	fdc42503          	lw	a0,-36(s0)
10003db0:	3705                	jal	10003cd0 <prvProcessExpiredTimer>
            else
            {
                ( void ) xTaskResumeAll();
            }
        }
    }
10003db2:	a881                	j	10003e02 <.L53>

10003db4 <.L47>:
                    if( xListWasEmpty != pdFALSE )
10003db4:	fd842783          	lw	a5,-40(s0)
10003db8:	cf81                	beqz	a5,10003dd0 <.L49>
                        xListWasEmpty = listLIST_IS_EMPTY( pxOverflowTimerList );
10003dba:	1001c7b7          	lui	a5,0x1001c
10003dbe:	2007a783          	lw	a5,512(a5) # 1001c200 <pxOverflowTimerList>
10003dc2:	439c                	lw	a5,0(a5)
10003dc4:	e399                	bnez	a5,10003dca <.L50>
10003dc6:	4785                	li	a5,1
10003dc8:	a011                	j	10003dcc <.L51>

10003dca <.L50>:
10003dca:	4781                	li	a5,0

10003dcc <.L51>:
10003dcc:	fcf42c23          	sw	a5,-40(s0)

10003dd0 <.L49>:
                    vQueueWaitForMessageRestricted( xTimerQueue, ( xNextExpireTime - xTimeNow ), xListWasEmpty );
10003dd0:	1001c7b7          	lui	a5,0x1001c
10003dd4:	2047a683          	lw	a3,516(a5) # 1001c204 <xTimerQueue>
10003dd8:	fdc42703          	lw	a4,-36(s0)
10003ddc:	fec42783          	lw	a5,-20(s0)
10003de0:	40f707b3          	sub	a5,a4,a5
10003de4:	fd842603          	lw	a2,-40(s0)
10003de8:	85be                	mv	a1,a5
10003dea:	8536                	mv	a0,a3
10003dec:	355000ef          	jal	10004940 <vQueueWaitForMessageRestricted>
                    if( xTaskResumeAll() == pdFALSE )
10003df0:	d8dfe0ef          	jal	10002b7c <xTaskResumeAll>
10003df4:	87aa                	mv	a5,a0
10003df6:	e791                	bnez	a5,10003e02 <.L53>
                        taskYIELD_WITHIN_API();
10003df8:	00000073          	ecall
    }
10003dfc:	a019                	j	10003e02 <.L53>

10003dfe <.L46>:
                ( void ) xTaskResumeAll();
10003dfe:	d7ffe0ef          	jal	10002b7c <xTaskResumeAll>

10003e02 <.L53>:
    }
10003e02:	0001                	nop
10003e04:	50b2                	lw	ra,44(sp)
10003e06:	5422                	lw	s0,40(sp)
10003e08:	6145                	addi	sp,sp,48
10003e0a:	8082                	ret

10003e0c <prvGetNextExpireTime>:
/*-----------------------------------------------------------*/

    static TickType_t prvGetNextExpireTime( BaseType_t * const pxListWasEmpty )
    {
10003e0c:	7179                	addi	sp,sp,-48
10003e0e:	d606                	sw	ra,44(sp)
10003e10:	d422                	sw	s0,40(sp)
10003e12:	1800                	addi	s0,sp,48
10003e14:	fca42e23          	sw	a0,-36(s0)
         * the timer with the nearest expiry time will expire.  If there are no
         * active timers then just set the next expire time to 0.  That will cause
         * this task to unblock when the tick count overflows, at which point the
         * timer lists will be switched and the next expiry time can be
         * re-assessed.  */
        *pxListWasEmpty = listLIST_IS_EMPTY( pxCurrentTimerList );
10003e18:	1001c7b7          	lui	a5,0x1001c
10003e1c:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
10003e20:	439c                	lw	a5,0(a5)
10003e22:	e399                	bnez	a5,10003e28 <.L55>
10003e24:	4785                	li	a5,1
10003e26:	a011                	j	10003e2a <.L56>

10003e28 <.L55>:
10003e28:	4781                	li	a5,0

10003e2a <.L56>:
10003e2a:	fdc42703          	lw	a4,-36(s0)
10003e2e:	c31c                	sw	a5,0(a4)

        if( *pxListWasEmpty == pdFALSE )
10003e30:	fdc42783          	lw	a5,-36(s0)
10003e34:	439c                	lw	a5,0(a5)
10003e36:	eb91                	bnez	a5,10003e4a <.L57>
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10003e38:	1001c7b7          	lui	a5,0x1001c
10003e3c:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
10003e40:	47dc                	lw	a5,12(a5)
10003e42:	439c                	lw	a5,0(a5)
10003e44:	fef42623          	sw	a5,-20(s0)
10003e48:	a019                	j	10003e4e <.L58>

10003e4a <.L57>:
        }
        else
        {
            /* Ensure the task unblocks when the tick count rolls over. */
            xNextExpireTime = ( TickType_t ) 0U;
10003e4a:	fe042623          	sw	zero,-20(s0)

10003e4e <.L58>:
        }

        return xNextExpireTime;
10003e4e:	fec42783          	lw	a5,-20(s0)
    }
10003e52:	853e                	mv	a0,a5
10003e54:	50b2                	lw	ra,44(sp)
10003e56:	5422                	lw	s0,40(sp)
10003e58:	6145                	addi	sp,sp,48
10003e5a:	8082                	ret

10003e5c <prvSampleTimeNow>:
/*-----------------------------------------------------------*/

    static TickType_t prvSampleTimeNow( BaseType_t * const pxTimerListsWereSwitched )
    {
10003e5c:	7179                	addi	sp,sp,-48
10003e5e:	d606                	sw	ra,44(sp)
10003e60:	d422                	sw	s0,40(sp)
10003e62:	1800                	addi	s0,sp,48
10003e64:	fca42e23          	sw	a0,-36(s0)
        TickType_t xTimeNow;
        PRIVILEGED_DATA static TickType_t xLastTime = ( TickType_t ) 0U;

        xTimeNow = xTaskGetTickCount();
10003e68:	fd1fe0ef          	jal	10002e38 <xTaskGetTickCount>
10003e6c:	fea42623          	sw	a0,-20(s0)

        if( xTimeNow < xLastTime )
10003e70:	1001c7b7          	lui	a5,0x1001c
10003e74:	20c7a783          	lw	a5,524(a5) # 1001c20c <xLastTime.0>
10003e78:	fec42703          	lw	a4,-20(s0)
10003e7c:	00f77863          	bgeu	a4,a5,10003e8c <.L61>
        {
            prvSwitchTimerLists();
10003e80:	246d                	jal	1000412a <prvSwitchTimerLists>
            *pxTimerListsWereSwitched = pdTRUE;
10003e82:	fdc42783          	lw	a5,-36(s0)
10003e86:	4705                	li	a4,1
10003e88:	c398                	sw	a4,0(a5)
10003e8a:	a029                	j	10003e94 <.L62>

10003e8c <.L61>:
        }
        else
        {
            *pxTimerListsWereSwitched = pdFALSE;
10003e8c:	fdc42783          	lw	a5,-36(s0)
10003e90:	0007a023          	sw	zero,0(a5)

10003e94 <.L62>:
        }

        xLastTime = xTimeNow;
10003e94:	1001c7b7          	lui	a5,0x1001c
10003e98:	fec42703          	lw	a4,-20(s0)
10003e9c:	20e7a623          	sw	a4,524(a5) # 1001c20c <xLastTime.0>

        return xTimeNow;
10003ea0:	fec42783          	lw	a5,-20(s0)
    }
10003ea4:	853e                	mv	a0,a5
10003ea6:	50b2                	lw	ra,44(sp)
10003ea8:	5422                	lw	s0,40(sp)
10003eaa:	6145                	addi	sp,sp,48
10003eac:	8082                	ret

10003eae <prvInsertTimerInActiveList>:

    static BaseType_t prvInsertTimerInActiveList( Timer_t * const pxTimer,
                                                  const TickType_t xNextExpiryTime,
                                                  const TickType_t xTimeNow,
                                                  const TickType_t xCommandTime )
    {
10003eae:	7179                	addi	sp,sp,-48
10003eb0:	d606                	sw	ra,44(sp)
10003eb2:	d422                	sw	s0,40(sp)
10003eb4:	1800                	addi	s0,sp,48
10003eb6:	fca42e23          	sw	a0,-36(s0)
10003eba:	fcb42c23          	sw	a1,-40(s0)
10003ebe:	fcc42a23          	sw	a2,-44(s0)
10003ec2:	fcd42823          	sw	a3,-48(s0)
        BaseType_t xProcessTimerNow = pdFALSE;
10003ec6:	fe042623          	sw	zero,-20(s0)

        listSET_LIST_ITEM_VALUE( &( pxTimer->xTimerListItem ), xNextExpiryTime );
10003eca:	fdc42783          	lw	a5,-36(s0)
10003ece:	fd842703          	lw	a4,-40(s0)
10003ed2:	c3d8                	sw	a4,4(a5)
        listSET_LIST_ITEM_OWNER( &( pxTimer->xTimerListItem ), pxTimer );
10003ed4:	fdc42783          	lw	a5,-36(s0)
10003ed8:	fdc42703          	lw	a4,-36(s0)
10003edc:	cb98                	sw	a4,16(a5)

        if( xNextExpiryTime <= xTimeNow )
10003ede:	fd842703          	lw	a4,-40(s0)
10003ee2:	fd442783          	lw	a5,-44(s0)
10003ee6:	02e7eb63          	bltu	a5,a4,10003f1c <.L65>
        {
            /* Has the expiry time elapsed between the command to start/reset a
             * timer was issued, and the time the command was processed? */
            if( ( ( TickType_t ) ( xTimeNow - xCommandTime ) ) >= pxTimer->xTimerPeriodInTicks )
10003eea:	fd442703          	lw	a4,-44(s0)
10003eee:	fd042783          	lw	a5,-48(s0)
10003ef2:	8f1d                	sub	a4,a4,a5
10003ef4:	fdc42783          	lw	a5,-36(s0)
10003ef8:	4f9c                	lw	a5,24(a5)
10003efa:	00f76663          	bltu	a4,a5,10003f06 <.L66>
            {
                /* The time between a command being issued and the command being
                 * processed actually exceeds the timers period.  */
                xProcessTimerNow = pdTRUE;
10003efe:	4785                	li	a5,1
10003f00:	fef42623          	sw	a5,-20(s0)
10003f04:	a0b1                	j	10003f50 <.L67>

10003f06 <.L66>:
            }
            else
            {
                vListInsert( pxOverflowTimerList, &( pxTimer->xTimerListItem ) );
10003f06:	1001c7b7          	lui	a5,0x1001c
10003f0a:	2007a703          	lw	a4,512(a5) # 1001c200 <pxOverflowTimerList>
10003f0e:	fdc42783          	lw	a5,-36(s0)
10003f12:	0791                	addi	a5,a5,4
10003f14:	85be                	mv	a1,a5
10003f16:	853a                	mv	a0,a4
10003f18:	3ecd                	jal	10003b0a <vListInsert>
10003f1a:	a81d                	j	10003f50 <.L67>

10003f1c <.L65>:
            }
        }
        else
        {
            if( ( xTimeNow < xCommandTime ) && ( xNextExpiryTime >= xCommandTime ) )
10003f1c:	fd442703          	lw	a4,-44(s0)
10003f20:	fd042783          	lw	a5,-48(s0)
10003f24:	00f77c63          	bgeu	a4,a5,10003f3c <.L68>
10003f28:	fd842703          	lw	a4,-40(s0)
10003f2c:	fd042783          	lw	a5,-48(s0)
10003f30:	00f76663          	bltu	a4,a5,10003f3c <.L68>
            {
                /* If, since the command was issued, the tick count has overflowed
                 * but the expiry time has not, then the timer must have already passed
                 * its expiry time and should be processed immediately. */
                xProcessTimerNow = pdTRUE;
10003f34:	4785                	li	a5,1
10003f36:	fef42623          	sw	a5,-20(s0)
10003f3a:	a819                	j	10003f50 <.L67>

10003f3c <.L68>:
            }
            else
            {
                vListInsert( pxCurrentTimerList, &( pxTimer->xTimerListItem ) );
10003f3c:	1001c7b7          	lui	a5,0x1001c
10003f40:	1fc7a703          	lw	a4,508(a5) # 1001c1fc <pxCurrentTimerList>
10003f44:	fdc42783          	lw	a5,-36(s0)
10003f48:	0791                	addi	a5,a5,4
10003f4a:	85be                	mv	a1,a5
10003f4c:	853a                	mv	a0,a4
10003f4e:	3e75                	jal	10003b0a <vListInsert>

10003f50 <.L67>:
            }
        }

        return xProcessTimerNow;
10003f50:	fec42783          	lw	a5,-20(s0)
    }
10003f54:	853e                	mv	a0,a5
10003f56:	50b2                	lw	ra,44(sp)
10003f58:	5422                	lw	s0,40(sp)
10003f5a:	6145                	addi	sp,sp,48
10003f5c:	8082                	ret

10003f5e <prvProcessReceivedCommands>:
/*-----------------------------------------------------------*/

    static void prvProcessReceivedCommands( void )
    {
10003f5e:	7179                	addi	sp,sp,-48
10003f60:	d606                	sw	ra,44(sp)
10003f62:	d422                	sw	s0,40(sp)
10003f64:	1800                	addi	s0,sp,48
        DaemonTaskMessage_t xMessage = { 0 };
10003f66:	fc042a23          	sw	zero,-44(s0)
10003f6a:	fc042c23          	sw	zero,-40(s0)
10003f6e:	fc042e23          	sw	zero,-36(s0)
10003f72:	fe042023          	sw	zero,-32(s0)
        Timer_t * pxTimer;
        BaseType_t xTimerListsWereSwitched;
        TickType_t xTimeNow;

        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
10003f76:	a279                	j	10004104 <.L71>

10003f78 <.L87>:
        {
            #if ( INCLUDE_xTimerPendFunctionCall == 1 )
            {
                /* Negative commands are pended function calls rather than timer
                 * commands. */
                if( xMessage.xMessageID < ( BaseType_t ) 0 )
10003f78:	fd442783          	lw	a5,-44(s0)
10003f7c:	0207d363          	bgez	a5,10003fa2 <.L72>

10003f80 <.LBB2>:
                {
                    const CallbackParameters_t * const pxCallback = &( xMessage.u.xCallbackParameters );
10003f80:	fd440793          	addi	a5,s0,-44
10003f84:	0791                	addi	a5,a5,4
10003f86:	fef42623          	sw	a5,-20(s0)
                    /* The timer uses the xCallbackParameters member to request a
                     * callback be executed.  Check the callback is not NULL. */
                    configASSERT( pxCallback );

                    /* Call the function. */
                    pxCallback->pxCallbackFunction( pxCallback->pvParameter1, pxCallback->ulParameter2 );
10003f8a:	fec42783          	lw	a5,-20(s0)
10003f8e:	439c                	lw	a5,0(a5)
10003f90:	fec42703          	lw	a4,-20(s0)
10003f94:	4354                	lw	a3,4(a4)
10003f96:	fec42703          	lw	a4,-20(s0)
10003f9a:	4718                	lw	a4,8(a4)
10003f9c:	85ba                	mv	a1,a4
10003f9e:	8536                	mv	a0,a3
10003fa0:	9782                	jalr	a5

10003fa2 <.L72>:
            }
            #endif /* INCLUDE_xTimerPendFunctionCall */

            /* Commands that are positive are timer commands rather than pended
             * function calls. */
            if( xMessage.xMessageID >= ( BaseType_t ) 0 )
10003fa2:	fd442783          	lw	a5,-44(s0)
10003fa6:	1407cf63          	bltz	a5,10004104 <.L71>
            {
                /* The messages uses the xTimerParameters member to work on a
                 * software timer. */
                pxTimer = xMessage.u.xTimerParameters.pxTimer;
10003faa:	fdc42783          	lw	a5,-36(s0)
10003fae:	fef42423          	sw	a5,-24(s0)

                if( pxTimer != NULL )
10003fb2:	fe842783          	lw	a5,-24(s0)
10003fb6:	14078763          	beqz	a5,10004104 <.L71>
                {
                    if( listIS_CONTAINED_WITHIN( NULL, &( pxTimer->xTimerListItem ) ) == pdFALSE )
10003fba:	fe842783          	lw	a5,-24(s0)
10003fbe:	4bdc                	lw	a5,20(a5)
10003fc0:	c791                	beqz	a5,10003fcc <.L74>
                    {
                        /* The timer is in a list, remove it. */
                        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10003fc2:	fe842783          	lw	a5,-24(s0)
10003fc6:	0791                	addi	a5,a5,4
10003fc8:	853e                	mv	a0,a5
10003fca:	36dd                	jal	10003bb0 <uxListRemove>

10003fcc <.L74>:
                     *  it must be present in the function call.  prvSampleTimeNow() must be
                     *  called after the message is received from xTimerQueue so there is no
                     *  possibility of a higher priority task adding a message to the message
                     *  queue with a time that is ahead of the timer daemon task (because it
                     *  pre-empted the timer daemon task after the xTimeNow value was set). */
                    xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
10003fcc:	fd040793          	addi	a5,s0,-48
10003fd0:	853e                	mv	a0,a5
10003fd2:	3569                	jal	10003e5c <prvSampleTimeNow>
10003fd4:	fea42223          	sw	a0,-28(s0)

                    switch( xMessage.xMessageID )
10003fd8:	fd442783          	lw	a5,-44(s0)
10003fdc:	4725                	li	a4,9
10003fde:	12f76063          	bltu	a4,a5,100040fe <.L88>
10003fe2:	00279713          	slli	a4,a5,0x2
10003fe6:	1000a7b7          	lui	a5,0x1000a
10003fea:	da078793          	addi	a5,a5,-608 # 10009da0 <.L77>
10003fee:	97ba                	add	a5,a5,a4
10003ff0:	439c                	lw	a5,0(a5)
10003ff2:	8782                	jr	a5

10003ff4 <.L79>:
                        case tmrCOMMAND_START:
                        case tmrCOMMAND_START_FROM_ISR:
                        case tmrCOMMAND_RESET:
                        case tmrCOMMAND_RESET_FROM_ISR:
                            /* Start or restart a timer. */
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10003ff4:	fe842783          	lw	a5,-24(s0)
10003ff8:	0287c783          	lbu	a5,40(a5)
10003ffc:	0017e793          	ori	a5,a5,1
10004000:	0ff7f713          	zext.b	a4,a5
10004004:	fe842783          	lw	a5,-24(s0)
10004008:	02e78423          	sb	a4,40(a5)

                            if( prvInsertTimerInActiveList( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow, xMessage.u.xTimerParameters.xMessageValue ) != pdFALSE )
1000400c:	fd842703          	lw	a4,-40(s0)
10004010:	fe842783          	lw	a5,-24(s0)
10004014:	4f9c                	lw	a5,24(a5)
10004016:	97ba                	add	a5,a5,a4
10004018:	fd842703          	lw	a4,-40(s0)
1000401c:	86ba                	mv	a3,a4
1000401e:	fe442603          	lw	a2,-28(s0)
10004022:	85be                	mv	a1,a5
10004024:	fe842503          	lw	a0,-24(s0)
10004028:	3559                	jal	10003eae <prvInsertTimerInActiveList>
1000402a:	87aa                	mv	a5,a0
1000402c:	cbf9                	beqz	a5,10004102 <.L89>
                            {
                                /* The timer expired before it was added to the active
                                 * timer list.  Process it now. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
1000402e:	fe842783          	lw	a5,-24(s0)
10004032:	0287c783          	lbu	a5,40(a5)
10004036:	8b91                	andi	a5,a5,4
10004038:	cf91                	beqz	a5,10004054 <.L82>
                                {
                                    prvReloadTimer( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow );
1000403a:	fd842703          	lw	a4,-40(s0)
1000403e:	fe842783          	lw	a5,-24(s0)
10004042:	4f9c                	lw	a5,24(a5)
10004044:	97ba                	add	a5,a5,a4
10004046:	fe442603          	lw	a2,-28(s0)
1000404a:	85be                	mv	a1,a5
1000404c:	fe842503          	lw	a0,-24(s0)
10004050:	310d                	jal	10003c72 <prvReloadTimer>
10004052:	a821                	j	1000406a <.L83>

10004054 <.L82>:
                                }
                                else
                                {
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004054:	fe842783          	lw	a5,-24(s0)
10004058:	0287c783          	lbu	a5,40(a5)
1000405c:	9bf9                	andi	a5,a5,-2
1000405e:	0ff7f713          	zext.b	a4,a5
10004062:	fe842783          	lw	a5,-24(s0)
10004066:	02e78423          	sb	a4,40(a5)

1000406a <.L83>:
                                }

                                /* Call the timer callback. */
                                traceTIMER_EXPIRED( pxTimer );
                                pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
1000406a:	fe842783          	lw	a5,-24(s0)
1000406e:	539c                	lw	a5,32(a5)
10004070:	fe842503          	lw	a0,-24(s0)
10004074:	9782                	jalr	a5
                            else
                            {
                                mtCOVERAGE_TEST_MARKER();
                            }

                            break;
10004076:	a071                	j	10004102 <.L89>

10004078 <.L78>:

                        case tmrCOMMAND_STOP:
                        case tmrCOMMAND_STOP_FROM_ISR:
                            /* The timer has already been removed from the active list. */
                            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004078:	fe842783          	lw	a5,-24(s0)
1000407c:	0287c783          	lbu	a5,40(a5)
10004080:	9bf9                	andi	a5,a5,-2
10004082:	0ff7f713          	zext.b	a4,a5
10004086:	fe842783          	lw	a5,-24(s0)
1000408a:	02e78423          	sb	a4,40(a5)
                            break;
1000408e:	a89d                	j	10004104 <.L71>

10004090 <.L76>:

                        case tmrCOMMAND_CHANGE_PERIOD:
                        case tmrCOMMAND_CHANGE_PERIOD_FROM_ISR:
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10004090:	fe842783          	lw	a5,-24(s0)
10004094:	0287c783          	lbu	a5,40(a5)
10004098:	0017e793          	ori	a5,a5,1
1000409c:	0ff7f713          	zext.b	a4,a5
100040a0:	fe842783          	lw	a5,-24(s0)
100040a4:	02e78423          	sb	a4,40(a5)
                            pxTimer->xTimerPeriodInTicks = xMessage.u.xTimerParameters.xMessageValue;
100040a8:	fd842703          	lw	a4,-40(s0)
100040ac:	fe842783          	lw	a5,-24(s0)
100040b0:	cf98                	sw	a4,24(a5)
                             * be longer or shorter than the old one.  The command time is
                             * therefore set to the current time, and as the period cannot
                             * be zero the next expiry time can only be in the future,
                             * meaning (unlike for the xTimerStart() case above) there is
                             * no fail case that needs to be handled here. */
                            ( void ) prvInsertTimerInActiveList( pxTimer, ( xTimeNow + pxTimer->xTimerPeriodInTicks ), xTimeNow, xTimeNow );
100040b2:	fe842783          	lw	a5,-24(s0)
100040b6:	4f98                	lw	a4,24(a5)
100040b8:	fe442783          	lw	a5,-28(s0)
100040bc:	97ba                	add	a5,a5,a4
100040be:	fe442683          	lw	a3,-28(s0)
100040c2:	fe442603          	lw	a2,-28(s0)
100040c6:	85be                	mv	a1,a5
100040c8:	fe842503          	lw	a0,-24(s0)
100040cc:	33cd                	jal	10003eae <prvInsertTimerInActiveList>
                            break;
100040ce:	a81d                	j	10004104 <.L71>

100040d0 <.L80>:
                            #if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )
                            {
                                /* The timer has already been removed from the active list,
                                 * just free up the memory if the memory was dynamically
                                 * allocated. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_STATICALLY_ALLOCATED ) == ( uint8_t ) 0 )
100040d0:	fe842783          	lw	a5,-24(s0)
100040d4:	0287c783          	lbu	a5,40(a5)
100040d8:	8b89                	andi	a5,a5,2
100040da:	e791                	bnez	a5,100040e6 <.L85>
                                {
                                    vPortFree( pxTimer );
100040dc:	fe842503          	lw	a0,-24(s0)
100040e0:	90afe0ef          	jal	100021ea <vPortFree>
                                 * no need to free the memory - just mark the timer as
                                 * "not active". */
                                pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
                            }
                            #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
                            break;
100040e4:	a005                	j	10004104 <.L71>

100040e6 <.L85>:
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100040e6:	fe842783          	lw	a5,-24(s0)
100040ea:	0287c783          	lbu	a5,40(a5)
100040ee:	9bf9                	andi	a5,a5,-2
100040f0:	0ff7f713          	zext.b	a4,a5
100040f4:	fe842783          	lw	a5,-24(s0)
100040f8:	02e78423          	sb	a4,40(a5)
                            break;
100040fc:	a021                	j	10004104 <.L71>

100040fe <.L88>:

                        default:
                            /* Don't expect to get here. */
                            break;
100040fe:	0001                	nop
10004100:	a011                	j	10004104 <.L71>

10004102 <.L89>:
                            break;
10004102:	0001                	nop

10004104 <.L71>:
        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
10004104:	1001c7b7          	lui	a5,0x1001c
10004108:	2047a783          	lw	a5,516(a5) # 1001c204 <xTimerQueue>
1000410c:	fd440713          	addi	a4,s0,-44
10004110:	4601                	li	a2,0
10004112:	85ba                	mv	a1,a4
10004114:	853e                	mv	a0,a5
10004116:	2651                	jal	1000449a <xQueueReceive>
10004118:	87aa                	mv	a5,a0
1000411a:	e4079fe3          	bnez	a5,10003f78 <.L87>
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
    }
1000411e:	0001                	nop
10004120:	0001                	nop
10004122:	50b2                	lw	ra,44(sp)
10004124:	5422                	lw	s0,40(sp)
10004126:	6145                	addi	sp,sp,48
10004128:	8082                	ret

1000412a <prvSwitchTimerLists>:
/*-----------------------------------------------------------*/

    static void prvSwitchTimerLists( void )
    {
1000412a:	1101                	addi	sp,sp,-32
1000412c:	ce06                	sw	ra,28(sp)
1000412e:	cc22                	sw	s0,24(sp)
10004130:	1000                	addi	s0,sp,32

        /* The tick count has overflowed.  The timer lists must be switched.
         * If there are any timers still referenced from the current timer list
         * then they must have expired and should be processed before the lists
         * are switched. */
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10004132:	a829                	j	1000414c <.L91>

10004134 <.L92>:
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10004134:	1001c7b7          	lui	a5,0x1001c
10004138:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
1000413c:	47dc                	lw	a5,12(a5)
1000413e:	439c                	lw	a5,0(a5)
10004140:	fef42423          	sw	a5,-24(s0)

            /* Process the expired timer.  For auto-reload timers, be careful to
             * process only expirations that occur on the current list.  Further
             * expirations must wait until after the lists are switched. */
            prvProcessExpiredTimer( xNextExpireTime, tmrMAX_TIME_BEFORE_OVERFLOW );
10004144:	55fd                	li	a1,-1
10004146:	fe842503          	lw	a0,-24(s0)
1000414a:	3659                	jal	10003cd0 <prvProcessExpiredTimer>

1000414c <.L91>:
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
1000414c:	1001c7b7          	lui	a5,0x1001c
10004150:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
10004154:	439c                	lw	a5,0(a5)
10004156:	fff9                	bnez	a5,10004134 <.L92>
        }

        pxTemp = pxCurrentTimerList;
10004158:	1001c7b7          	lui	a5,0x1001c
1000415c:	1fc7a783          	lw	a5,508(a5) # 1001c1fc <pxCurrentTimerList>
10004160:	fef42623          	sw	a5,-20(s0)
        pxCurrentTimerList = pxOverflowTimerList;
10004164:	1001c7b7          	lui	a5,0x1001c
10004168:	2007a703          	lw	a4,512(a5) # 1001c200 <pxOverflowTimerList>
1000416c:	1001c7b7          	lui	a5,0x1001c
10004170:	1ee7ae23          	sw	a4,508(a5) # 1001c1fc <pxCurrentTimerList>
        pxOverflowTimerList = pxTemp;
10004174:	1001c7b7          	lui	a5,0x1001c
10004178:	fec42703          	lw	a4,-20(s0)
1000417c:	20e7a023          	sw	a4,512(a5) # 1001c200 <pxOverflowTimerList>
    }
10004180:	0001                	nop
10004182:	40f2                	lw	ra,28(sp)
10004184:	4462                	lw	s0,24(sp)
10004186:	6105                	addi	sp,sp,32
10004188:	8082                	ret

1000418a <prvCheckForValidListAndQueue>:
/*-----------------------------------------------------------*/

    static void prvCheckForValidListAndQueue( void )
    {
1000418a:	1141                	addi	sp,sp,-16
1000418c:	c606                	sw	ra,12(sp)
1000418e:	c422                	sw	s0,8(sp)
10004190:	0800                	addi	s0,sp,16
        /* Check that the list from which active timers are referenced, and the
         * queue used to communicate with the timer service, have been
         * initialised. */
        taskENTER_CRITICAL();
10004192:	30047073          	csrci	mstatus,8
10004196:	1000c7b7          	lui	a5,0x1000c
1000419a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000419e:	00178713          	addi	a4,a5,1
100041a2:	1000c7b7          	lui	a5,0x1000c
100041a6:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
        {
            if( xTimerQueue == NULL )
100041aa:	1001c7b7          	lui	a5,0x1001c
100041ae:	2047a783          	lw	a5,516(a5) # 1001c204 <xTimerQueue>
100041b2:	e3bd                	bnez	a5,10004218 <.L94>
            {
                vListInitialise( &xActiveTimerList1 );
100041b4:	1001c7b7          	lui	a5,0x1001c
100041b8:	1d478513          	addi	a0,a5,468 # 1001c1d4 <xActiveTimerList1>
100041bc:	389d                	jal	10003a32 <vListInitialise>
                vListInitialise( &xActiveTimerList2 );
100041be:	1001c7b7          	lui	a5,0x1001c
100041c2:	1e878513          	addi	a0,a5,488 # 1001c1e8 <xActiveTimerList2>
100041c6:	30b5                	jal	10003a32 <vListInitialise>
                pxCurrentTimerList = &xActiveTimerList1;
100041c8:	1001c7b7          	lui	a5,0x1001c
100041cc:	1001c737          	lui	a4,0x1001c
100041d0:	1d470713          	addi	a4,a4,468 # 1001c1d4 <xActiveTimerList1>
100041d4:	1ee7ae23          	sw	a4,508(a5) # 1001c1fc <pxCurrentTimerList>
                pxOverflowTimerList = &xActiveTimerList2;
100041d8:	1001c7b7          	lui	a5,0x1001c
100041dc:	1001c737          	lui	a4,0x1001c
100041e0:	1e870713          	addi	a4,a4,488 # 1001c1e8 <xActiveTimerList2>
100041e4:	20e7a023          	sw	a4,512(a5) # 1001c200 <pxOverflowTimerList>

                    xTimerQueue = xQueueCreateStatic( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ), &( ucStaticTimerQueueStorage[ 0 ] ), &xStaticTimerQueue );
                }
                #else
                {
                    xTimerQueue = xQueueCreate( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ) );
100041e8:	4601                	li	a2,0
100041ea:	45c1                	li	a1,16
100041ec:	4519                	li	a0,6
100041ee:	2a51                	jal	10004382 <xQueueGenericCreate>
100041f0:	872a                	mv	a4,a0
100041f2:	1001c7b7          	lui	a5,0x1001c
100041f6:	20e7a223          	sw	a4,516(a5) # 1001c204 <xTimerQueue>
                }
                #endif /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */

                #if ( configQUEUE_REGISTRY_SIZE > 0 )
                {
                    if( xTimerQueue != NULL )
100041fa:	1001c7b7          	lui	a5,0x1001c
100041fe:	2047a783          	lw	a5,516(a5) # 1001c204 <xTimerQueue>
10004202:	cb99                	beqz	a5,10004218 <.L94>
                    {
                        vQueueAddToRegistry( xTimerQueue, "TmrQ" );
10004204:	1001c7b7          	lui	a5,0x1001c
10004208:	2047a703          	lw	a4,516(a5) # 1001c204 <xTimerQueue>
1000420c:	1000a7b7          	lui	a5,0x1000a
10004210:	d9878593          	addi	a1,a5,-616 # 10009d98 <.LC1>
10004214:	853a                	mv	a0,a4
10004216:	2d85                	jal	10004886 <vQueueAddToRegistry>

10004218 <.L94>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10004218:	1000c7b7          	lui	a5,0x1000c
1000421c:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004220:	fff78713          	addi	a4,a5,-1
10004224:	1000c7b7          	lui	a5,0x1000c
10004228:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
1000422c:	1000c7b7          	lui	a5,0x1000c
10004230:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004234:	e399                	bnez	a5,1000423a <.L96>
10004236:	30046073          	csrsi	mstatus,8

1000423a <.L96>:
    }
1000423a:	0001                	nop
1000423c:	40b2                	lw	ra,12(sp)
1000423e:	4422                	lw	s0,8(sp)
10004240:	0141                	addi	sp,sp,16
10004242:	8082                	ret

10004244 <xQueueGenericReset>:
    } while( 0 )
/*-----------------------------------------------------------*/

BaseType_t xQueueGenericReset( QueueHandle_t xQueue,
                               BaseType_t xNewQueue )
{
10004244:	7179                	addi	sp,sp,-48
10004246:	d606                	sw	ra,44(sp)
10004248:	d422                	sw	s0,40(sp)
1000424a:	1800                	addi	s0,sp,48
1000424c:	fca42e23          	sw	a0,-36(s0)
10004250:	fcb42c23          	sw	a1,-40(s0)
    BaseType_t xReturn = pdPASS;
10004254:	4785                	li	a5,1
10004256:	fef42623          	sw	a5,-20(s0)
    Queue_t * const pxQueue = xQueue;
1000425a:	fdc42783          	lw	a5,-36(s0)
1000425e:	fef42423          	sw	a5,-24(s0)

    traceENTER_xQueueGenericReset( xQueue, xNewQueue );

    configASSERT( pxQueue );

    if( ( pxQueue != NULL ) &&
10004262:	fe842783          	lw	a5,-24(s0)
10004266:	10078563          	beqz	a5,10004370 <.L2>
        ( pxQueue->uxLength >= 1U ) &&
1000426a:	fe842783          	lw	a5,-24(s0)
1000426e:	5fdc                	lw	a5,60(a5)
    if( ( pxQueue != NULL ) &&
10004270:	10078063          	beqz	a5,10004370 <.L2>
        /* Check for multiplication overflow. */
        ( ( SIZE_MAX / pxQueue->uxLength ) >= pxQueue->uxItemSize ) )
10004274:	fe842783          	lw	a5,-24(s0)
10004278:	43b8                	lw	a4,64(a5)
1000427a:	fe842783          	lw	a5,-24(s0)
1000427e:	5fdc                	lw	a5,60(a5)
10004280:	4681                	li	a3,0
10004282:	02f737b3          	mulhu	a5,a4,a5
10004286:	c391                	beqz	a5,1000428a <.L3>
10004288:	4685                	li	a3,1

1000428a <.L3>:
1000428a:	87b6                	mv	a5,a3
        ( pxQueue->uxLength >= 1U ) &&
1000428c:	e3f5                	bnez	a5,10004370 <.L2>
    {
        taskENTER_CRITICAL();
1000428e:	30047073          	csrci	mstatus,8
10004292:	1000c7b7          	lui	a5,0x1000c
10004296:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000429a:	00178713          	addi	a4,a5,1
1000429e:	1000c7b7          	lui	a5,0x1000c
100042a2:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
        {
            pxQueue->u.xQueue.pcTail = pxQueue->pcHead + ( pxQueue->uxLength * pxQueue->uxItemSize );
100042a6:	fe842783          	lw	a5,-24(s0)
100042aa:	4398                	lw	a4,0(a5)
100042ac:	fe842783          	lw	a5,-24(s0)
100042b0:	5fd4                	lw	a3,60(a5)
100042b2:	fe842783          	lw	a5,-24(s0)
100042b6:	43bc                	lw	a5,64(a5)
100042b8:	02f687b3          	mul	a5,a3,a5
100042bc:	973e                	add	a4,a4,a5
100042be:	fe842783          	lw	a5,-24(s0)
100042c2:	c798                	sw	a4,8(a5)
            pxQueue->uxMessagesWaiting = ( UBaseType_t ) 0U;
100042c4:	fe842783          	lw	a5,-24(s0)
100042c8:	0207ac23          	sw	zero,56(a5)
            pxQueue->pcWriteTo = pxQueue->pcHead;
100042cc:	fe842783          	lw	a5,-24(s0)
100042d0:	4398                	lw	a4,0(a5)
100042d2:	fe842783          	lw	a5,-24(s0)
100042d6:	c3d8                	sw	a4,4(a5)
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead + ( ( pxQueue->uxLength - 1U ) * pxQueue->uxItemSize );
100042d8:	fe842783          	lw	a5,-24(s0)
100042dc:	4398                	lw	a4,0(a5)
100042de:	fe842783          	lw	a5,-24(s0)
100042e2:	5fdc                	lw	a5,60(a5)
100042e4:	fff78693          	addi	a3,a5,-1
100042e8:	fe842783          	lw	a5,-24(s0)
100042ec:	43bc                	lw	a5,64(a5)
100042ee:	02f687b3          	mul	a5,a3,a5
100042f2:	973e                	add	a4,a4,a5
100042f4:	fe842783          	lw	a5,-24(s0)
100042f8:	c7d8                	sw	a4,12(a5)
            pxQueue->cRxLock = queueUNLOCKED;
100042fa:	fe842783          	lw	a5,-24(s0)
100042fe:	577d                	li	a4,-1
10004300:	04e78223          	sb	a4,68(a5)
            pxQueue->cTxLock = queueUNLOCKED;
10004304:	fe842783          	lw	a5,-24(s0)
10004308:	577d                	li	a4,-1
1000430a:	04e782a3          	sb	a4,69(a5)

            if( xNewQueue == pdFALSE )
1000430e:	fd842783          	lw	a5,-40(s0)
10004312:	e385                	bnez	a5,10004332 <.L5>
                /* If there are tasks blocked waiting to read from the queue, then
                 * the tasks will remain blocked as after this function exits the queue
                 * will still be empty.  If there are tasks blocked waiting to write to
                 * the queue, then one should be unblocked as after this function exits
                 * it will be possible to write to it. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004314:	fe842783          	lw	a5,-24(s0)
10004318:	4b9c                	lw	a5,16(a5)
1000431a:	cb8d                	beqz	a5,1000434c <.L6>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
1000431c:	fe842783          	lw	a5,-24(s0)
10004320:	07c1                	addi	a5,a5,16
10004322:	853e                	mv	a0,a5
10004324:	822ff0ef          	jal	10003346 <xTaskRemoveFromEventList>
10004328:	87aa                	mv	a5,a0
1000432a:	c38d                	beqz	a5,1000434c <.L6>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
1000432c:	00000073          	ecall
10004330:	a831                	j	1000434c <.L6>

10004332 <.L5>:
                }
            }
            else
            {
                /* Ensure the event queues start in the correct state. */
                vListInitialise( &( pxQueue->xTasksWaitingToSend ) );
10004332:	fe842783          	lw	a5,-24(s0)
10004336:	07c1                	addi	a5,a5,16
10004338:	853e                	mv	a0,a5
1000433a:	ef8ff0ef          	jal	10003a32 <vListInitialise>
                vListInitialise( &( pxQueue->xTasksWaitingToReceive ) );
1000433e:	fe842783          	lw	a5,-24(s0)
10004342:	02478793          	addi	a5,a5,36
10004346:	853e                	mv	a0,a5
10004348:	eeaff0ef          	jal	10003a32 <vListInitialise>

1000434c <.L6>:
            }
        }
        taskEXIT_CRITICAL();
1000434c:	1000c7b7          	lui	a5,0x1000c
10004350:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004354:	fff78713          	addi	a4,a5,-1
10004358:	1000c7b7          	lui	a5,0x1000c
1000435c:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004360:	1000c7b7          	lui	a5,0x1000c
10004364:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004368:	e791                	bnez	a5,10004374 <.L8>
1000436a:	30046073          	csrsi	mstatus,8
1000436e:	a019                	j	10004374 <.L8>

10004370 <.L2>:
    }
    else
    {
        xReturn = pdFAIL;
10004370:	fe042623          	sw	zero,-20(s0)

10004374 <.L8>:

    /* A value is returned for calling semantic consistency with previous
     * versions. */
    traceRETURN_xQueueGenericReset( xReturn );

    return xReturn;
10004374:	fec42783          	lw	a5,-20(s0)
}
10004378:	853e                	mv	a0,a5
1000437a:	50b2                	lw	ra,44(sp)
1000437c:	5422                	lw	s0,40(sp)
1000437e:	6145                	addi	sp,sp,48
10004380:	8082                	ret

10004382 <xQueueGenericCreate>:
#if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )

    QueueHandle_t xQueueGenericCreate( const UBaseType_t uxQueueLength,
                                       const UBaseType_t uxItemSize,
                                       const uint8_t ucQueueType )
    {
10004382:	7179                	addi	sp,sp,-48
10004384:	d606                	sw	ra,44(sp)
10004386:	d422                	sw	s0,40(sp)
10004388:	1800                	addi	s0,sp,48
1000438a:	fca42e23          	sw	a0,-36(s0)
1000438e:	fcb42c23          	sw	a1,-40(s0)
10004392:	87b2                	mv	a5,a2
10004394:	fcf40ba3          	sb	a5,-41(s0)
        Queue_t * pxNewQueue = NULL;
10004398:	fe042623          	sw	zero,-20(s0)
        size_t xQueueSizeInBytes;
        uint8_t * pucQueueStorage;

        traceENTER_xQueueGenericCreate( uxQueueLength, uxItemSize, ucQueueType );

        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
1000439c:	fdc42783          	lw	a5,-36(s0)
100043a0:	c3c1                	beqz	a5,10004420 <.L11>
            /* Check for multiplication overflow. */
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
100043a2:	4681                	li	a3,0
100043a4:	fd842703          	lw	a4,-40(s0)
100043a8:	fdc42783          	lw	a5,-36(s0)
100043ac:	02f737b3          	mulhu	a5,a4,a5
100043b0:	c391                	beqz	a5,100043b4 <.L12>
100043b2:	4685                	li	a3,1

100043b4 <.L12>:
100043b4:	87b6                	mv	a5,a3
        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
100043b6:	e7ad                	bnez	a5,10004420 <.L11>
            /* Check for addition overflow. */
            /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
            /* coverity[misra_c_2012_rule_14_3_violation] */
            ( ( SIZE_MAX - sizeof( Queue_t ) ) >= ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize ) ) )
100043b8:	fdc42703          	lw	a4,-36(s0)
100043bc:	fd842783          	lw	a5,-40(s0)
100043c0:	02f70733          	mul	a4,a4,a5
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
100043c4:	faf00793          	li	a5,-81
100043c8:	04e7ec63          	bltu	a5,a4,10004420 <.L11>
        {
            /* Allocate enough space to hold the maximum number of items that
             * can be in the queue at any time.  It is valid for uxItemSize to be
             * zero in the case the queue is used as a semaphore. */
            xQueueSizeInBytes = ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize );
100043cc:	fdc42703          	lw	a4,-36(s0)
100043d0:	fd842783          	lw	a5,-40(s0)
100043d4:	02f707b3          	mul	a5,a4,a5
100043d8:	fef42423          	sw	a5,-24(s0)

            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxNewQueue = ( Queue_t * ) pvPortMalloc( sizeof( Queue_t ) + xQueueSizeInBytes );
100043dc:	fe842783          	lw	a5,-24(s0)
100043e0:	05078793          	addi	a5,a5,80
100043e4:	853e                	mv	a0,a5
100043e6:	c0dfd0ef          	jal	10001ff2 <pvPortMalloc>
100043ea:	fea42623          	sw	a0,-20(s0)

            if( pxNewQueue != NULL )
100043ee:	fec42783          	lw	a5,-20(s0)
100043f2:	c79d                	beqz	a5,10004420 <.L11>
            {
                /* Jump past the queue structure to find the location of the queue
                 * storage area. */
                pucQueueStorage = ( uint8_t * ) pxNewQueue;
100043f4:	fec42783          	lw	a5,-20(s0)
100043f8:	fef42223          	sw	a5,-28(s0)
                pucQueueStorage += sizeof( Queue_t );
100043fc:	fe442783          	lw	a5,-28(s0)
10004400:	05078793          	addi	a5,a5,80
10004404:	fef42223          	sw	a5,-28(s0)
                     * deleted. */
                    pxNewQueue->ucStaticallyAllocated = pdFALSE;
                }
                #endif /* configSUPPORT_STATIC_ALLOCATION */

                prvInitialiseNewQueue( uxQueueLength, uxItemSize, pucQueueStorage, ucQueueType, pxNewQueue );
10004408:	fd744783          	lbu	a5,-41(s0)
1000440c:	fec42703          	lw	a4,-20(s0)
10004410:	86be                	mv	a3,a5
10004412:	fe442603          	lw	a2,-28(s0)
10004416:	fd842583          	lw	a1,-40(s0)
1000441a:	fdc42503          	lw	a0,-36(s0)
1000441e:	2801                	jal	1000442e <prvInitialiseNewQueue>

10004420 <.L11>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xQueueGenericCreate( pxNewQueue );

        return pxNewQueue;
10004420:	fec42783          	lw	a5,-20(s0)
    }
10004424:	853e                	mv	a0,a5
10004426:	50b2                	lw	ra,44(sp)
10004428:	5422                	lw	s0,40(sp)
1000442a:	6145                	addi	sp,sp,48
1000442c:	8082                	ret

1000442e <prvInitialiseNewQueue>:
static void prvInitialiseNewQueue( const UBaseType_t uxQueueLength,
                                   const UBaseType_t uxItemSize,
                                   uint8_t * pucQueueStorage,
                                   const uint8_t ucQueueType,
                                   Queue_t * pxNewQueue )
{
1000442e:	7179                	addi	sp,sp,-48
10004430:	d606                	sw	ra,44(sp)
10004432:	d422                	sw	s0,40(sp)
10004434:	1800                	addi	s0,sp,48
10004436:	fea42623          	sw	a0,-20(s0)
1000443a:	feb42423          	sw	a1,-24(s0)
1000443e:	fec42223          	sw	a2,-28(s0)
10004442:	87b6                	mv	a5,a3
10004444:	fce42e23          	sw	a4,-36(s0)
10004448:	fef401a3          	sb	a5,-29(s0)
    /* Remove compiler warnings about unused parameters should
     * configUSE_TRACE_FACILITY not be set to 1. */
    ( void ) ucQueueType;

    if( uxItemSize == ( UBaseType_t ) 0 )
1000444c:	fe842783          	lw	a5,-24(s0)
10004450:	e799                	bnez	a5,1000445e <.L16>
    {
        /* No RAM was allocated for the queue storage area, but PC head cannot
         * be set to NULL because NULL is used as a key to say the queue is used as
         * a mutex.  Therefore just set pcHead to point to the queue as a benign
         * value that is known to be within the memory map. */
        pxNewQueue->pcHead = ( int8_t * ) pxNewQueue;
10004452:	fdc42783          	lw	a5,-36(s0)
10004456:	fdc42703          	lw	a4,-36(s0)
1000445a:	c398                	sw	a4,0(a5)
1000445c:	a031                	j	10004468 <.L17>

1000445e <.L16>:
    }
    else
    {
        /* Set the head to the start of the queue storage area. */
        pxNewQueue->pcHead = ( int8_t * ) pucQueueStorage;
1000445e:	fdc42783          	lw	a5,-36(s0)
10004462:	fe442703          	lw	a4,-28(s0)
10004466:	c398                	sw	a4,0(a5)

10004468 <.L17>:
    }

    /* Initialise the queue members as described where the queue type is
     * defined. */
    pxNewQueue->uxLength = uxQueueLength;
10004468:	fdc42783          	lw	a5,-36(s0)
1000446c:	fec42703          	lw	a4,-20(s0)
10004470:	dfd8                	sw	a4,60(a5)
    pxNewQueue->uxItemSize = uxItemSize;
10004472:	fdc42783          	lw	a5,-36(s0)
10004476:	fe842703          	lw	a4,-24(s0)
1000447a:	c3b8                	sw	a4,64(a5)
    ( void ) xQueueGenericReset( pxNewQueue, pdTRUE );
1000447c:	4585                	li	a1,1
1000447e:	fdc42503          	lw	a0,-36(s0)
10004482:	33c9                	jal	10004244 <xQueueGenericReset>

    #if ( configUSE_TRACE_FACILITY == 1 )
    {
        pxNewQueue->ucQueueType = ucQueueType;
10004484:	fdc42783          	lw	a5,-36(s0)
10004488:	fe344703          	lbu	a4,-29(s0)
1000448c:	04e78623          	sb	a4,76(a5)
        pxNewQueue->pxQueueSetContainer = NULL;
    }
    #endif /* configUSE_QUEUE_SETS */

    traceQUEUE_CREATE( pxNewQueue );
}
10004490:	0001                	nop
10004492:	50b2                	lw	ra,44(sp)
10004494:	5422                	lw	s0,40(sp)
10004496:	6145                	addi	sp,sp,48
10004498:	8082                	ret

1000449a <xQueueReceive>:
/*-----------------------------------------------------------*/

BaseType_t xQueueReceive( QueueHandle_t xQueue,
                          void * const pvBuffer,
                          TickType_t xTicksToWait )
{
1000449a:	7139                	addi	sp,sp,-64
1000449c:	de06                	sw	ra,60(sp)
1000449e:	dc22                	sw	s0,56(sp)
100044a0:	0080                	addi	s0,sp,64
100044a2:	fca42623          	sw	a0,-52(s0)
100044a6:	fcb42423          	sw	a1,-56(s0)
100044aa:	fcc42223          	sw	a2,-60(s0)
    BaseType_t xEntryTimeSet = pdFALSE;
100044ae:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
100044b2:	fcc42783          	lw	a5,-52(s0)
100044b6:	fef42423          	sw	a5,-24(s0)

100044ba <.L91>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
100044ba:	30047073          	csrci	mstatus,8
100044be:	1000c7b7          	lui	a5,0x1000c
100044c2:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100044c6:	00178713          	addi	a4,a5,1
100044ca:	1000c7b7          	lui	a5,0x1000c
100044ce:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>

100044d2 <.LBB7>:
        {
            const UBaseType_t uxMessagesWaiting = pxQueue->uxMessagesWaiting;
100044d2:	fe842783          	lw	a5,-24(s0)
100044d6:	5f9c                	lw	a5,56(a5)
100044d8:	fef42223          	sw	a5,-28(s0)

            /* Is there data in the queue now?  To be running the calling task
             * must be the highest priority task wanting to access the queue. */
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
100044dc:	fe442783          	lw	a5,-28(s0)
100044e0:	cfb1                	beqz	a5,1000453c <.L77>
            {
                /* Data available, remove one item. */
                prvCopyDataFromQueue( pxQueue, pvBuffer );
100044e2:	fc842583          	lw	a1,-56(s0)
100044e6:	fe842503          	lw	a0,-24(s0)
100044ea:	224d                	jal	1000468c <prvCopyDataFromQueue>
                traceQUEUE_RECEIVE( pxQueue );
                pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting - ( UBaseType_t ) 1 );
100044ec:	fe442783          	lw	a5,-28(s0)
100044f0:	fff78713          	addi	a4,a5,-1
100044f4:	fe842783          	lw	a5,-24(s0)
100044f8:	df98                	sw	a4,56(a5)

                /* There is now space in the queue, were any tasks waiting to
                 * post to the queue?  If so, unblock the highest priority waiting
                 * task. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
100044fa:	fe842783          	lw	a5,-24(s0)
100044fe:	4b9c                	lw	a5,16(a5)
10004500:	cb99                	beqz	a5,10004516 <.L78>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004502:	fe842783          	lw	a5,-24(s0)
10004506:	07c1                	addi	a5,a5,16
10004508:	853e                	mv	a0,a5
1000450a:	e3dfe0ef          	jal	10003346 <xTaskRemoveFromEventList>
1000450e:	87aa                	mv	a5,a0
10004510:	c399                	beqz	a5,10004516 <.L78>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004512:	00000073          	ecall

10004516 <.L78>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                taskEXIT_CRITICAL();
10004516:	1000c7b7          	lui	a5,0x1000c
1000451a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000451e:	fff78713          	addi	a4,a5,-1
10004522:	1000c7b7          	lui	a5,0x1000c
10004526:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
1000452a:	1000c7b7          	lui	a5,0x1000c
1000452e:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004532:	e399                	bnez	a5,10004538 <.L79>
10004534:	30046073          	csrsi	mstatus,8

10004538 <.L79>:

                traceRETURN_xQueueReceive( pdPASS );

                return pdPASS;
10004538:	4785                	li	a5,1
1000453a:	a2a1                	j	10004682 <.L92>

1000453c <.L77>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
1000453c:	fc442783          	lw	a5,-60(s0)
10004540:	e785                	bnez	a5,10004568 <.L81>
                {
                    /* The queue was empty and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
10004542:	1000c7b7          	lui	a5,0x1000c
10004546:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000454a:	fff78713          	addi	a4,a5,-1
1000454e:	1000c7b7          	lui	a5,0x1000c
10004552:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004556:	1000c7b7          	lui	a5,0x1000c
1000455a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000455e:	e399                	bnez	a5,10004564 <.L82>
10004560:	30046073          	csrsi	mstatus,8

10004564 <.L82>:

                    traceQUEUE_RECEIVE_FAILED( pxQueue );
                    traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                    return errQUEUE_EMPTY;
10004564:	4781                	li	a5,0
10004566:	aa31                	j	10004682 <.L92>

10004568 <.L81>:
                }
                else if( xEntryTimeSet == pdFALSE )
10004568:	fec42783          	lw	a5,-20(s0)
1000456c:	eb89                	bnez	a5,1000457e <.L83>
                {
                    /* The queue was empty and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
1000456e:	fdc40793          	addi	a5,s0,-36
10004572:	853e                	mv	a0,a5
10004574:	80eff0ef          	jal	10003582 <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
10004578:	4785                	li	a5,1
1000457a:	fef42623          	sw	a5,-20(s0)

1000457e <.L83>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
1000457e:	1000c7b7          	lui	a5,0x1000c
10004582:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004586:	fff78713          	addi	a4,a5,-1
1000458a:	1000c7b7          	lui	a5,0x1000c
1000458e:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004592:	1000c7b7          	lui	a5,0x1000c
10004596:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000459a:	e399                	bnez	a5,100045a0 <.L84>
1000459c:	30046073          	csrsi	mstatus,8

100045a0 <.L84>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
100045a0:	db6fe0ef          	jal	10002b56 <vTaskSuspendAll>
        prvLockQueue( pxQueue );
100045a4:	30047073          	csrci	mstatus,8
100045a8:	1000c7b7          	lui	a5,0x1000c
100045ac:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100045b0:	00178713          	addi	a4,a5,1
100045b4:	1000c7b7          	lui	a5,0x1000c
100045b8:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
100045bc:	fe842783          	lw	a5,-24(s0)
100045c0:	0447c783          	lbu	a5,68(a5)
100045c4:	01879713          	slli	a4,a5,0x18
100045c8:	8761                	srai	a4,a4,0x18
100045ca:	57fd                	li	a5,-1
100045cc:	00f71663          	bne	a4,a5,100045d8 <.L85>
100045d0:	fe842783          	lw	a5,-24(s0)
100045d4:	04078223          	sb	zero,68(a5)

100045d8 <.L85>:
100045d8:	fe842783          	lw	a5,-24(s0)
100045dc:	0457c783          	lbu	a5,69(a5)
100045e0:	01879713          	slli	a4,a5,0x18
100045e4:	8761                	srai	a4,a4,0x18
100045e6:	57fd                	li	a5,-1
100045e8:	00f71663          	bne	a4,a5,100045f4 <.L86>
100045ec:	fe842783          	lw	a5,-24(s0)
100045f0:	040782a3          	sb	zero,69(a5)

100045f4 <.L86>:
100045f4:	1000c7b7          	lui	a5,0x1000c
100045f8:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100045fc:	fff78713          	addi	a4,a5,-1
10004600:	1000c7b7          	lui	a5,0x1000c
10004604:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004608:	1000c7b7          	lui	a5,0x1000c
1000460c:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004610:	e399                	bnez	a5,10004616 <.L87>
10004612:	30046073          	csrsi	mstatus,8

10004616 <.L87>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10004616:	fc440713          	addi	a4,s0,-60
1000461a:	fdc40793          	addi	a5,s0,-36
1000461e:	85ba                	mv	a1,a4
10004620:	853e                	mv	a0,a5
10004622:	f93fe0ef          	jal	100035b4 <xTaskCheckForTimeOut>
10004626:	87aa                	mv	a5,a0
10004628:	e3a9                	bnez	a5,1000466a <.L88>
        {
            /* The timeout has not expired.  If the queue is still empty place
             * the task on the list of tasks waiting to receive from the queue. */
            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
1000462a:	fe842503          	lw	a0,-24(s0)
1000462e:	2ac5                	jal	1000481e <prvIsQueueEmpty>
10004630:	87aa                	mv	a5,a0
10004632:	c795                	beqz	a5,1000465e <.L89>
            {
                traceBLOCKING_ON_QUEUE_RECEIVE( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait );
10004634:	fe842783          	lw	a5,-24(s0)
10004638:	02478793          	addi	a5,a5,36
1000463c:	fc442703          	lw	a4,-60(s0)
10004640:	85ba                	mv	a1,a4
10004642:	853e                	mv	a0,a5
10004644:	c2ffe0ef          	jal	10003272 <vTaskPlaceOnEventList>
                prvUnlockQueue( pxQueue );
10004648:	fe842503          	lw	a0,-24(s0)
1000464c:	206d                	jal	100046f6 <prvUnlockQueue>

                if( xTaskResumeAll() == pdFALSE )
1000464e:	d2efe0ef          	jal	10002b7c <xTaskResumeAll>
10004652:	87aa                	mv	a5,a0
10004654:	e60793e3          	bnez	a5,100044ba <.L91>
                {
                    taskYIELD_WITHIN_API();
10004658:	00000073          	ecall
1000465c:	bdb9                	j	100044ba <.L91>

1000465e <.L89>:
            }
            else
            {
                /* The queue contains data again.  Loop back to try and read the
                 * data. */
                prvUnlockQueue( pxQueue );
1000465e:	fe842503          	lw	a0,-24(s0)
10004662:	2851                	jal	100046f6 <prvUnlockQueue>
                ( void ) xTaskResumeAll();
10004664:	d18fe0ef          	jal	10002b7c <xTaskResumeAll>
10004668:	bd89                	j	100044ba <.L91>

1000466a <.L88>:
        }
        else
        {
            /* Timed out.  If there is no data in the queue exit, otherwise loop
             * back and attempt to read the data. */
            prvUnlockQueue( pxQueue );
1000466a:	fe842503          	lw	a0,-24(s0)
1000466e:	2061                	jal	100046f6 <prvUnlockQueue>
            ( void ) xTaskResumeAll();
10004670:	d0cfe0ef          	jal	10002b7c <xTaskResumeAll>

            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10004674:	fe842503          	lw	a0,-24(s0)
10004678:	225d                	jal	1000481e <prvIsQueueEmpty>
1000467a:	87aa                	mv	a5,a0
1000467c:	e2078fe3          	beqz	a5,100044ba <.L91>
            {
                traceQUEUE_RECEIVE_FAILED( pxQueue );
                traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                return errQUEUE_EMPTY;
10004680:	4781                	li	a5,0

10004682 <.L92>:
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
    }
}
10004682:	853e                	mv	a0,a5
10004684:	50f2                	lw	ra,60(sp)
10004686:	5462                	lw	s0,56(sp)
10004688:	6121                	addi	sp,sp,64
1000468a:	8082                	ret

1000468c <prvCopyDataFromQueue>:
}
/*-----------------------------------------------------------*/

static void prvCopyDataFromQueue( Queue_t * const pxQueue,
                                  void * const pvBuffer )
{
1000468c:	1101                	addi	sp,sp,-32
1000468e:	ce06                	sw	ra,28(sp)
10004690:	cc22                	sw	s0,24(sp)
10004692:	1000                	addi	s0,sp,32
10004694:	fea42623          	sw	a0,-20(s0)
10004698:	feb42423          	sw	a1,-24(s0)
    if( pxQueue->uxItemSize != ( UBaseType_t ) 0 )
1000469c:	fec42783          	lw	a5,-20(s0)
100046a0:	43bc                	lw	a5,64(a5)
100046a2:	c7a9                	beqz	a5,100046ec <.L171>
    {
        pxQueue->u.xQueue.pcReadFrom += pxQueue->uxItemSize;
100046a4:	fec42783          	lw	a5,-20(s0)
100046a8:	47d8                	lw	a4,12(a5)
100046aa:	fec42783          	lw	a5,-20(s0)
100046ae:	43bc                	lw	a5,64(a5)
100046b0:	973e                	add	a4,a4,a5
100046b2:	fec42783          	lw	a5,-20(s0)
100046b6:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom >= pxQueue->u.xQueue.pcTail )
100046b8:	fec42783          	lw	a5,-20(s0)
100046bc:	47d8                	lw	a4,12(a5)
100046be:	fec42783          	lw	a5,-20(s0)
100046c2:	479c                	lw	a5,8(a5)
100046c4:	00f76863          	bltu	a4,a5,100046d4 <.L170>
        {
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead;
100046c8:	fec42783          	lw	a5,-20(s0)
100046cc:	4398                	lw	a4,0(a5)
100046ce:	fec42783          	lw	a5,-20(s0)
100046d2:	c7d8                	sw	a4,12(a5)

100046d4 <.L170>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        ( void ) memcpy( ( void * ) pvBuffer, ( void * ) pxQueue->u.xQueue.pcReadFrom, ( size_t ) pxQueue->uxItemSize );
100046d4:	fec42783          	lw	a5,-20(s0)
100046d8:	47d8                	lw	a4,12(a5)
100046da:	fec42783          	lw	a5,-20(s0)
100046de:	43bc                	lw	a5,64(a5)
100046e0:	863e                	mv	a2,a5
100046e2:	85ba                	mv	a1,a4
100046e4:	fe842503          	lw	a0,-24(s0)
100046e8:	656040ef          	jal	10008d3e <memcpy>

100046ec <.L171>:
    }
}
100046ec:	0001                	nop
100046ee:	40f2                	lw	ra,28(sp)
100046f0:	4462                	lw	s0,24(sp)
100046f2:	6105                	addi	sp,sp,32
100046f4:	8082                	ret

100046f6 <prvUnlockQueue>:
/*-----------------------------------------------------------*/

static void prvUnlockQueue( Queue_t * const pxQueue )
{
100046f6:	7179                	addi	sp,sp,-48
100046f8:	d606                	sw	ra,44(sp)
100046fa:	d422                	sw	s0,40(sp)
100046fc:	1800                	addi	s0,sp,48
100046fe:	fca42e23          	sw	a0,-36(s0)

    /* The lock counts contains the number of extra data items placed or
     * removed from the queue while the queue was locked.  When a queue is
     * locked items can be added or removed, but the event lists cannot be
     * updated. */
    taskENTER_CRITICAL();
10004702:	30047073          	csrci	mstatus,8
10004706:	1000c7b7          	lui	a5,0x1000c
1000470a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000470e:	00178713          	addi	a4,a5,1
10004712:	1000c7b7          	lui	a5,0x1000c
10004716:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>

1000471a <.LBB14>:
    {
        int8_t cTxLock = pxQueue->cTxLock;
1000471a:	fdc42783          	lw	a5,-36(s0)
1000471e:	0457c783          	lbu	a5,69(a5)
10004722:	fef407a3          	sb	a5,-17(s0)

        /* See if data was added to the queue while it was locked. */
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004726:	a03d                	j	10004754 <.L173>

10004728 <.L177>:
            }
            #else /* configUSE_QUEUE_SETS */
            {
                /* Tasks that are removed from the event list will get added to
                 * the pending ready list as the scheduler is still suspended. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
10004728:	fdc42783          	lw	a5,-36(s0)
1000472c:	53dc                	lw	a5,36(a5)
1000472e:	cb85                	beqz	a5,1000475e <.L185>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
10004730:	fdc42783          	lw	a5,-36(s0)
10004734:	02478793          	addi	a5,a5,36
10004738:	853e                	mv	a0,a5
1000473a:	c0dfe0ef          	jal	10003346 <xTaskRemoveFromEventList>
1000473e:	87aa                	mv	a5,a0
10004740:	c399                	beqz	a5,10004746 <.L175>
                    {
                        /* The task waiting has a higher priority so record that
                         * a context switch is required. */
                        vTaskMissedYield();
10004742:	f87fe0ef          	jal	100036c8 <vTaskMissedYield>

10004746 <.L175>:
                    break;
                }
            }
            #endif /* configUSE_QUEUE_SETS */

            --cTxLock;
10004746:	fef44783          	lbu	a5,-17(s0)
1000474a:	17fd                	addi	a5,a5,-1
1000474c:	0ff7f793          	zext.b	a5,a5
10004750:	fef407a3          	sb	a5,-17(s0)

10004754 <.L173>:
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004754:	fef40783          	lb	a5,-17(s0)
10004758:	fcf048e3          	bgtz	a5,10004728 <.L177>
1000475c:	a011                	j	10004760 <.L176>

1000475e <.L185>:
                    break;
1000475e:	0001                	nop

10004760 <.L176>:
        }

        pxQueue->cTxLock = queueUNLOCKED;
10004760:	fdc42783          	lw	a5,-36(s0)
10004764:	577d                	li	a4,-1
10004766:	04e782a3          	sb	a4,69(a5)

1000476a <.LBE14>:
    }
    taskEXIT_CRITICAL();
1000476a:	1000c7b7          	lui	a5,0x1000c
1000476e:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004772:	fff78713          	addi	a4,a5,-1
10004776:	1000c7b7          	lui	a5,0x1000c
1000477a:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
1000477e:	1000c7b7          	lui	a5,0x1000c
10004782:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004786:	e399                	bnez	a5,1000478c <.L178>
10004788:	30046073          	csrsi	mstatus,8

1000478c <.L178>:

    /* Do the same for the Rx lock. */
    taskENTER_CRITICAL();
1000478c:	30047073          	csrci	mstatus,8
10004790:	1000c7b7          	lui	a5,0x1000c
10004794:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004798:	00178713          	addi	a4,a5,1
1000479c:	1000c7b7          	lui	a5,0x1000c
100047a0:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>

100047a4 <.LBB15>:
    {
        int8_t cRxLock = pxQueue->cRxLock;
100047a4:	fdc42783          	lw	a5,-36(s0)
100047a8:	0447c783          	lbu	a5,68(a5)
100047ac:	fef40723          	sb	a5,-18(s0)

        while( cRxLock > queueLOCKED_UNMODIFIED )
100047b0:	a035                	j	100047dc <.L179>

100047b2 <.L183>:
        {
            if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
100047b2:	fdc42783          	lw	a5,-36(s0)
100047b6:	4b9c                	lw	a5,16(a5)
100047b8:	c79d                	beqz	a5,100047e6 <.L186>
            {
                if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
100047ba:	fdc42783          	lw	a5,-36(s0)
100047be:	07c1                	addi	a5,a5,16
100047c0:	853e                	mv	a0,a5
100047c2:	b85fe0ef          	jal	10003346 <xTaskRemoveFromEventList>
100047c6:	87aa                	mv	a5,a0
100047c8:	c399                	beqz	a5,100047ce <.L181>
                {
                    vTaskMissedYield();
100047ca:	efffe0ef          	jal	100036c8 <vTaskMissedYield>

100047ce <.L181>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                --cRxLock;
100047ce:	fee44783          	lbu	a5,-18(s0)
100047d2:	17fd                	addi	a5,a5,-1
100047d4:	0ff7f793          	zext.b	a5,a5
100047d8:	fef40723          	sb	a5,-18(s0)

100047dc <.L179>:
        while( cRxLock > queueLOCKED_UNMODIFIED )
100047dc:	fee40783          	lb	a5,-18(s0)
100047e0:	fcf049e3          	bgtz	a5,100047b2 <.L183>
100047e4:	a011                	j	100047e8 <.L182>

100047e6 <.L186>:
            }
            else
            {
                break;
100047e6:	0001                	nop

100047e8 <.L182>:
            }
        }

        pxQueue->cRxLock = queueUNLOCKED;
100047e8:	fdc42783          	lw	a5,-36(s0)
100047ec:	577d                	li	a4,-1
100047ee:	04e78223          	sb	a4,68(a5)

100047f2 <.LBE15>:
    }
    taskEXIT_CRITICAL();
100047f2:	1000c7b7          	lui	a5,0x1000c
100047f6:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100047fa:	fff78713          	addi	a4,a5,-1
100047fe:	1000c7b7          	lui	a5,0x1000c
10004802:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004806:	1000c7b7          	lui	a5,0x1000c
1000480a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000480e:	e399                	bnez	a5,10004814 <.L187>
10004810:	30046073          	csrsi	mstatus,8

10004814 <.L187>:
}
10004814:	0001                	nop
10004816:	50b2                	lw	ra,44(sp)
10004818:	5422                	lw	s0,40(sp)
1000481a:	6145                	addi	sp,sp,48
1000481c:	8082                	ret

1000481e <prvIsQueueEmpty>:
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueEmpty( const Queue_t * pxQueue )
{
1000481e:	7179                	addi	sp,sp,-48
10004820:	d606                	sw	ra,44(sp)
10004822:	d422                	sw	s0,40(sp)
10004824:	1800                	addi	s0,sp,48
10004826:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
1000482a:	30047073          	csrci	mstatus,8
1000482e:	1000c7b7          	lui	a5,0x1000c
10004832:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004836:	00178713          	addi	a4,a5,1
1000483a:	1000c7b7          	lui	a5,0x1000c
1000483e:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0 )
10004842:	fdc42783          	lw	a5,-36(s0)
10004846:	5f9c                	lw	a5,56(a5)
10004848:	e789                	bnez	a5,10004852 <.L189>
        {
            xReturn = pdTRUE;
1000484a:	4785                	li	a5,1
1000484c:	fef42623          	sw	a5,-20(s0)
10004850:	a019                	j	10004856 <.L190>

10004852 <.L189>:
        }
        else
        {
            xReturn = pdFALSE;
10004852:	fe042623          	sw	zero,-20(s0)

10004856 <.L190>:
        }
    }
    taskEXIT_CRITICAL();
10004856:	1000c7b7          	lui	a5,0x1000c
1000485a:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
1000485e:	fff78713          	addi	a4,a5,-1
10004862:	1000c7b7          	lui	a5,0x1000c
10004866:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
1000486a:	1000c7b7          	lui	a5,0x1000c
1000486e:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004872:	e399                	bnez	a5,10004878 <.L191>
10004874:	30046073          	csrsi	mstatus,8

10004878 <.L191>:

    return xReturn;
10004878:	fec42783          	lw	a5,-20(s0)
}
1000487c:	853e                	mv	a0,a5
1000487e:	50b2                	lw	ra,44(sp)
10004880:	5422                	lw	s0,40(sp)
10004882:	6145                	addi	sp,sp,48
10004884:	8082                	ret

10004886 <vQueueAddToRegistry>:

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueAddToRegistry( QueueHandle_t xQueue,
                              const char * pcQueueName )
    {
10004886:	7179                	addi	sp,sp,-48
10004888:	d606                	sw	ra,44(sp)
1000488a:	d422                	sw	s0,40(sp)
1000488c:	1800                	addi	s0,sp,48
1000488e:	fca42e23          	sw	a0,-36(s0)
10004892:	fcb42c23          	sw	a1,-40(s0)
        UBaseType_t ux;
        QueueRegistryItem_t * pxEntryToWrite = NULL;
10004896:	fe042423          	sw	zero,-24(s0)

        traceENTER_vQueueAddToRegistry( xQueue, pcQueueName );

        configASSERT( xQueue );

        if( pcQueueName != NULL )
1000489a:	fd842783          	lw	a5,-40(s0)
1000489e:	cfbd                	beqz	a5,1000491c <.L207>
        {
            /* See if there is an empty space in the registry.  A NULL name denotes
             * a free slot. */
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
100048a0:	fe042623          	sw	zero,-20(s0)
100048a4:	a0bd                	j	10004912 <.L208>

100048a6 <.L211>:
            {
                /* Replace an existing entry if the queue is already in the registry. */
                if( xQueue == xQueueRegistry[ ux ].xHandle )
100048a6:	1001c7b7          	lui	a5,0x1001c
100048aa:	21078713          	addi	a4,a5,528 # 1001c210 <xQueueRegistry>
100048ae:	fec42783          	lw	a5,-20(s0)
100048b2:	078e                	slli	a5,a5,0x3
100048b4:	97ba                	add	a5,a5,a4
100048b6:	43dc                	lw	a5,4(a5)
100048b8:	fdc42703          	lw	a4,-36(s0)
100048bc:	00f71e63          	bne	a4,a5,100048d8 <.L209>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
100048c0:	fec42783          	lw	a5,-20(s0)
100048c4:	00379713          	slli	a4,a5,0x3
100048c8:	1001c7b7          	lui	a5,0x1001c
100048cc:	21078793          	addi	a5,a5,528 # 1001c210 <xQueueRegistry>
100048d0:	97ba                	add	a5,a5,a4
100048d2:	fef42423          	sw	a5,-24(s0)
                    break;
100048d6:	a099                	j	1000491c <.L207>

100048d8 <.L209>:
                }
                /* Otherwise, store in the next empty location */
                else if( ( pxEntryToWrite == NULL ) && ( xQueueRegistry[ ux ].pcQueueName == NULL ) )
100048d8:	fe842783          	lw	a5,-24(s0)
100048dc:	e795                	bnez	a5,10004908 <.L210>
100048de:	1001c7b7          	lui	a5,0x1001c
100048e2:	21078713          	addi	a4,a5,528 # 1001c210 <xQueueRegistry>
100048e6:	fec42783          	lw	a5,-20(s0)
100048ea:	078e                	slli	a5,a5,0x3
100048ec:	97ba                	add	a5,a5,a4
100048ee:	439c                	lw	a5,0(a5)
100048f0:	ef81                	bnez	a5,10004908 <.L210>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
100048f2:	fec42783          	lw	a5,-20(s0)
100048f6:	00379713          	slli	a4,a5,0x3
100048fa:	1001c7b7          	lui	a5,0x1001c
100048fe:	21078793          	addi	a5,a5,528 # 1001c210 <xQueueRegistry>
10004902:	97ba                	add	a5,a5,a4
10004904:	fef42423          	sw	a5,-24(s0)

10004908 <.L210>:
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10004908:	fec42783          	lw	a5,-20(s0)
1000490c:	0785                	addi	a5,a5,1
1000490e:	fef42623          	sw	a5,-20(s0)

10004912 <.L208>:
10004912:	fec42703          	lw	a4,-20(s0)
10004916:	479d                	li	a5,7
10004918:	f8e7f7e3          	bgeu	a5,a4,100048a6 <.L211>

1000491c <.L207>:
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }

        if( pxEntryToWrite != NULL )
1000491c:	fe842783          	lw	a5,-24(s0)
10004920:	cb99                	beqz	a5,10004936 <.L213>
        {
            /* Store the information on this queue. */
            pxEntryToWrite->pcQueueName = pcQueueName;
10004922:	fe842783          	lw	a5,-24(s0)
10004926:	fd842703          	lw	a4,-40(s0)
1000492a:	c398                	sw	a4,0(a5)
            pxEntryToWrite->xHandle = xQueue;
1000492c:	fe842783          	lw	a5,-24(s0)
10004930:	fdc42703          	lw	a4,-36(s0)
10004934:	c3d8                	sw	a4,4(a5)

10004936 <.L213>:

            traceQUEUE_REGISTRY_ADD( xQueue, pcQueueName );
        }

        traceRETURN_vQueueAddToRegistry();
    }
10004936:	0001                	nop
10004938:	50b2                	lw	ra,44(sp)
1000493a:	5422                	lw	s0,40(sp)
1000493c:	6145                	addi	sp,sp,48
1000493e:	8082                	ret

10004940 <vQueueWaitForMessageRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vQueueWaitForMessageRestricted( QueueHandle_t xQueue,
                                         TickType_t xTicksToWait,
                                         const BaseType_t xWaitIndefinitely )
    {
10004940:	7179                	addi	sp,sp,-48
10004942:	d606                	sw	ra,44(sp)
10004944:	d422                	sw	s0,40(sp)
10004946:	1800                	addi	s0,sp,48
10004948:	fca42e23          	sw	a0,-36(s0)
1000494c:	fcb42c23          	sw	a1,-40(s0)
10004950:	fcc42a23          	sw	a2,-44(s0)
        Queue_t * const pxQueue = xQueue;
10004954:	fdc42783          	lw	a5,-36(s0)
10004958:	fef42623          	sw	a5,-20(s0)
         *  will not actually cause the task to block, just place it on a blocked
         *  list.  It will not block until the scheduler is unlocked - at which
         *  time a yield will be performed.  If an item is added to the queue while
         *  the queue is locked, and the calling task blocks on the queue, then the
         *  calling task will be immediately unblocked when the queue is unlocked. */
        prvLockQueue( pxQueue );
1000495c:	30047073          	csrci	mstatus,8
10004960:	1000c7b7          	lui	a5,0x1000c
10004964:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004968:	00178713          	addi	a4,a5,1
1000496c:	1000c7b7          	lui	a5,0x1000c
10004970:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
10004974:	fec42783          	lw	a5,-20(s0)
10004978:	0447c783          	lbu	a5,68(a5)
1000497c:	01879713          	slli	a4,a5,0x18
10004980:	8761                	srai	a4,a4,0x18
10004982:	57fd                	li	a5,-1
10004984:	00f71663          	bne	a4,a5,10004990 <.L226>
10004988:	fec42783          	lw	a5,-20(s0)
1000498c:	04078223          	sb	zero,68(a5)

10004990 <.L226>:
10004990:	fec42783          	lw	a5,-20(s0)
10004994:	0457c783          	lbu	a5,69(a5)
10004998:	01879713          	slli	a4,a5,0x18
1000499c:	8761                	srai	a4,a4,0x18
1000499e:	57fd                	li	a5,-1
100049a0:	00f71663          	bne	a4,a5,100049ac <.L227>
100049a4:	fec42783          	lw	a5,-20(s0)
100049a8:	040782a3          	sb	zero,69(a5)

100049ac <.L227>:
100049ac:	1000c7b7          	lui	a5,0x1000c
100049b0:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100049b4:	fff78713          	addi	a4,a5,-1
100049b8:	1000c7b7          	lui	a5,0x1000c
100049bc:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
100049c0:	1000c7b7          	lui	a5,0x1000c
100049c4:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
100049c8:	e399                	bnez	a5,100049ce <.L228>
100049ca:	30046073          	csrsi	mstatus,8

100049ce <.L228>:

        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0U )
100049ce:	fec42783          	lw	a5,-20(s0)
100049d2:	5f9c                	lw	a5,56(a5)
100049d4:	ef81                	bnez	a5,100049ec <.L229>
        {
            /* There is nothing in the queue, block for the specified period. */
            vTaskPlaceOnEventListRestricted( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait, xWaitIndefinitely );
100049d6:	fec42783          	lw	a5,-20(s0)
100049da:	02478793          	addi	a5,a5,36
100049de:	fd442603          	lw	a2,-44(s0)
100049e2:	fd842583          	lw	a1,-40(s0)
100049e6:	853e                	mv	a0,a5
100049e8:	8c1fe0ef          	jal	100032a8 <vTaskPlaceOnEventListRestricted>

100049ec <.L229>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        prvUnlockQueue( pxQueue );
100049ec:	fec42503          	lw	a0,-20(s0)
100049f0:	3319                	jal	100046f6 <prvUnlockQueue>

        traceRETURN_vQueueWaitForMessageRestricted();
    }
100049f2:	0001                	nop
100049f4:	50b2                	lw	ra,44(sp)
100049f6:	5422                	lw	s0,40(sp)
100049f8:	6145                	addi	sp,sp,48
100049fa:	8082                	ret

100049fc <vPortSetupTimerInterrupt>:
/*-----------------------------------------------------------*/

#if ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 )

    void vPortSetupTimerInterrupt( void )
    {
100049fc:	7179                	addi	sp,sp,-48
100049fe:	d606                	sw	ra,44(sp)
10004a00:	d422                	sw	s0,40(sp)
10004a02:	1800                	addi	s0,sp,48
        uint32_t ulCurrentTimeHigh, ulCurrentTimeLow;
        volatile uint32_t * const pulTimeHigh = ( volatile uint32_t * const ) ( ( configMTIME_BASE_ADDRESS ) + 4UL ); /* 8-byte type so high 32-bit word is 4 bytes up. */
10004a04:	80001f37          	lui	t5,0x80001
10004a08:	0f11                	addi	t5,t5,4 # 80001004 <__sstack+0x6ff01004>
10004a0a:	ffe42623          	sw	t5,-20(s0)
        volatile uint32_t * const pulTimeLow = ( volatile uint32_t * const ) ( configMTIME_BASE_ADDRESS );
10004a0e:	80001f37          	lui	t5,0x80001
10004a12:	ffe42423          	sw	t5,-24(s0)
        volatile uint32_t ulHartId;

        __asm volatile ( "csrr %0, mhartid" : "=r" ( ulHartId ) );
10004a16:	f1402f73          	csrr	t5,mhartid
10004a1a:	fde42e23          	sw	t5,-36(s0)

        pullMachineTimerCompareRegister = ( volatile uint64_t * ) ( ullMachineTimerCompareRegisterBase + ( ulHartId * sizeof( uint64_t ) ) );
10004a1e:	fdc42f03          	lw	t5,-36(s0)
10004a22:	003f1f93          	slli	t6,t5,0x3
10004a26:	80001f37          	lui	t5,0x80001
10004a2a:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ff01008>
10004a2c:	9f7e                	add	t5,t5,t6
10004a2e:	8ffa                	mv	t6,t5
10004a30:	10020f37          	lui	t5,0x10020
10004a34:	25ff2c23          	sw	t6,600(t5) # 10020258 <pullMachineTimerCompareRegister>

10004a38 <.L2>:

        do
        {
            ulCurrentTimeHigh = *pulTimeHigh;
10004a38:	fec42f03          	lw	t5,-20(s0)
10004a3c:	000f2f03          	lw	t5,0(t5)
10004a40:	ffe42223          	sw	t5,-28(s0)
            ulCurrentTimeLow = *pulTimeLow;
10004a44:	fe842f03          	lw	t5,-24(s0)
10004a48:	000f2f03          	lw	t5,0(t5)
10004a4c:	ffe42023          	sw	t5,-32(s0)
        } while( ulCurrentTimeHigh != *pulTimeHigh );
10004a50:	fec42f03          	lw	t5,-20(s0)
10004a54:	000f2f03          	lw	t5,0(t5)
10004a58:	fe442f83          	lw	t6,-28(s0)
10004a5c:	fdef9ee3          	bne	t6,t5,10004a38 <.L2>

        ullNextTime = ( uint64_t ) ulCurrentTimeHigh;
10004a60:	fe442f03          	lw	t5,-28(s0)
10004a64:	8e7a                	mv	t3,t5
10004a66:	4e81                	li	t4,0
10004a68:	10020f37          	lui	t5,0x10020
10004a6c:	25cf2823          	sw	t3,592(t5) # 10020250 <ullNextTime>
10004a70:	25df2a23          	sw	t4,596(t5)
        ullNextTime <<= 32ULL; /* High 4-byte word is 32-bits up. */
10004a74:	10020e37          	lui	t3,0x10020
10004a78:	254e2e83          	lw	t4,596(t3) # 10020254 <ullNextTime+0x4>
10004a7c:	250e2e03          	lw	t3,592(t3)
10004a80:	000e1393          	slli	t2,t3,0x0
10004a84:	4301                	li	t1,0
10004a86:	10020e37          	lui	t3,0x10020
10004a8a:	246e2823          	sw	t1,592(t3) # 10020250 <ullNextTime>
10004a8e:	247e2a23          	sw	t2,596(t3)
        ullNextTime |= ( uint64_t ) ulCurrentTimeLow;
10004a92:	fe042303          	lw	t1,-32(s0)
10004a96:	871a                	mv	a4,t1
10004a98:	4781                	li	a5,0
10004a9a:	10020337          	lui	t1,0x10020
10004a9e:	25432383          	lw	t2,596(t1) # 10020254 <ullNextTime+0x4>
10004aa2:	25032303          	lw	t1,592(t1)
10004aa6:	00676833          	or	a6,a4,t1
10004aaa:	0077e8b3          	or	a7,a5,t2
10004aae:	100207b7          	lui	a5,0x10020
10004ab2:	2507a823          	sw	a6,592(a5) # 10020250 <ullNextTime>
10004ab6:	2517aa23          	sw	a7,596(a5)
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10004aba:	6789                	lui	a5,0x2
10004abc:	71078793          	addi	a5,a5,1808 # 2710 <.Lline_table_start0+0x11b>
10004ac0:	853e                	mv	a0,a5
10004ac2:	4581                	li	a1,0
10004ac4:	100207b7          	lui	a5,0x10020
10004ac8:	2507a803          	lw	a6,592(a5) # 10020250 <ullNextTime>
10004acc:	2547a883          	lw	a7,596(a5)
10004ad0:	01050733          	add	a4,a0,a6
10004ad4:	833a                	mv	t1,a4
10004ad6:	00a33333          	sltu	t1,t1,a0
10004ada:	011587b3          	add	a5,a1,a7
10004ade:	00f305b3          	add	a1,t1,a5
10004ae2:	87ae                	mv	a5,a1
10004ae4:	100205b7          	lui	a1,0x10020
10004ae8:	24e5a823          	sw	a4,592(a1) # 10020250 <ullNextTime>
10004aec:	24f5aa23          	sw	a5,596(a1)
        *pullMachineTimerCompareRegister = ullNextTime;
10004af0:	100207b7          	lui	a5,0x10020
10004af4:	2587a583          	lw	a1,600(a5) # 10020258 <pullMachineTimerCompareRegister>
10004af8:	100207b7          	lui	a5,0x10020
10004afc:	2507a703          	lw	a4,592(a5) # 10020250 <ullNextTime>
10004b00:	2547a783          	lw	a5,596(a5)
10004b04:	c198                	sw	a4,0(a1)
10004b06:	c1dc                	sw	a5,4(a1)

        /* Prepare the time to use after the next tick interrupt. */
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10004b08:	6789                	lui	a5,0x2
10004b0a:	71078793          	addi	a5,a5,1808 # 2710 <.Lline_table_start0+0x11b>
10004b0e:	863e                	mv	a2,a5
10004b10:	4681                	li	a3,0
10004b12:	100207b7          	lui	a5,0x10020
10004b16:	2507a503          	lw	a0,592(a5) # 10020250 <ullNextTime>
10004b1a:	2547a583          	lw	a1,596(a5)
10004b1e:	00a60733          	add	a4,a2,a0
10004b22:	883a                	mv	a6,a4
10004b24:	00c83833          	sltu	a6,a6,a2
10004b28:	00b687b3          	add	a5,a3,a1
10004b2c:	00f806b3          	add	a3,a6,a5
10004b30:	87b6                	mv	a5,a3
10004b32:	100206b7          	lui	a3,0x10020
10004b36:	24e6a823          	sw	a4,592(a3) # 10020250 <ullNextTime>
10004b3a:	24f6aa23          	sw	a5,596(a3)
    }
10004b3e:	0001                	nop
10004b40:	50b2                	lw	ra,44(sp)
10004b42:	5422                	lw	s0,40(sp)
10004b44:	6145                	addi	sp,sp,48
10004b46:	8082                	ret

10004b48 <xPortStartScheduler>:

#endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIME_BASE_ADDRESS != 0 ) */
/*-----------------------------------------------------------*/

BaseType_t xPortStartScheduler( void )
{
10004b48:	1141                	addi	sp,sp,-16
10004b4a:	c606                	sw	ra,12(sp)
10004b4c:	c422                	sw	s0,8(sp)
10004b4e:	0800                	addi	s0,sp,16
    #endif /* configASSERT_DEFINED */

    /* If there is a CLINT then it is ok to use the default implementation
     * in this file, otherwise vPortSetupTimerInterrupt() must be implemented to
     * configure whichever clock is to be used to generate the tick interrupt. */
    vPortSetupTimerInterrupt();
10004b50:	3575                	jal	100049fc <vPortSetupTimerInterrupt>
    #if ( ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) )
    {
        /* Enable mtime and external interrupts.  1<<7 for timer interrupt,
         * 1<<11 for external interrupt.  _RB_ What happens here when mtime is
         * not present as with pulpino? */
        __asm volatile ( "csrs mie, %0" ::"r" ( 0x880 ) );
10004b52:	6785                	lui	a5,0x1
10004b54:	88078793          	addi	a5,a5,-1920 # 880 <.Lline_table_start0+0xa4>
10004b58:	3047a073          	csrs	mie,a5
    }
    #endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) */

    xPortStartFirstTask();
10004b5c:	844fd0ef          	jal	10001ba0 <xPortStartFirstTask>

    /* Should not get here as after calling xPortStartFirstTask() only tasks
     * should be executing. */
    return pdFAIL;
10004b60:	4781                	li	a5,0
}
10004b62:	853e                	mv	a0,a5
10004b64:	40b2                	lw	ra,12(sp)
10004b66:	4422                	lw	s0,8(sp)
10004b68:	0141                	addi	sp,sp,16
10004b6a:	8082                	ret

10004b6c <freertos_rs_vTaskStartScheduler>:
// Just for testing
void freertos_rs_invoke_configASSERT() {
	configASSERT(0);
}

void freertos_rs_vTaskStartScheduler() {
10004b6c:	1141                	addi	sp,sp,-16
10004b6e:	c606                	sw	ra,12(sp)
10004b70:	c422                	sw	s0,8(sp)
10004b72:	0800                	addi	s0,sp,16
	vTaskStartScheduler();
10004b74:	f83fd0ef          	jal	10002af6 <vTaskStartScheduler>
}
10004b78:	0001                	nop
10004b7a:	40b2                	lw	ra,12(sp)
10004b7c:	4422                	lw	s0,8(sp)
10004b7e:	0141                	addi	sp,sp,16
10004b80:	8082                	ret

10004b82 <freertos_rs_pvPortMalloc>:

BaseType_t freertos_rt_xTaskGetSchedulerState(void) {
	return xTaskGetSchedulerState();
}

void *freertos_rs_pvPortMalloc(size_t xWantedSize) {
10004b82:	1101                	addi	sp,sp,-32
10004b84:	ce06                	sw	ra,28(sp)
10004b86:	cc22                	sw	s0,24(sp)
10004b88:	1000                	addi	s0,sp,32
10004b8a:	fea42623          	sw	a0,-20(s0)
	return pvPortMalloc(xWantedSize);
10004b8e:	fec42503          	lw	a0,-20(s0)
10004b92:	c60fd0ef          	jal	10001ff2 <pvPortMalloc>
10004b96:	87aa                	mv	a5,a0
}
10004b98:	853e                	mv	a0,a5
10004b9a:	40f2                	lw	ra,28(sp)
10004b9c:	4462                	lw	s0,24(sp)
10004b9e:	6105                	addi	sp,sp,32
10004ba0:	8082                	ret

10004ba2 <freertos_rs_vPortFree>:

void freertos_rs_vPortFree(void *pv) {
10004ba2:	1101                	addi	sp,sp,-32
10004ba4:	ce06                	sw	ra,28(sp)
10004ba6:	cc22                	sw	s0,24(sp)
10004ba8:	1000                	addi	s0,sp,32
10004baa:	fea42623          	sw	a0,-20(s0)
	vPortFree(pv);
10004bae:	fec42503          	lw	a0,-20(s0)
10004bb2:	e38fd0ef          	jal	100021ea <vPortFree>
}
10004bb6:	0001                	nop
10004bb8:	40f2                	lw	ra,28(sp)
10004bba:	4462                	lw	s0,24(sp)
10004bbc:	6105                	addi	sp,sp,32
10004bbe:	8082                	ret

10004bc0 <freertos_rs_spawn_task>:

	return 1;
}


UBaseType_t freertos_rs_spawn_task(TaskFunction_t entry_point, void* pvParameters, const char * const name, uint8_t name_len, uint16_t stack_size, UBaseType_t priority, TaskHandle_t* task_handle) {
10004bc0:	715d                	addi	sp,sp,-80
10004bc2:	c686                	sw	ra,76(sp)
10004bc4:	c4a2                	sw	s0,72(sp)
10004bc6:	0880                	addi	s0,sp,80
10004bc8:	fca42623          	sw	a0,-52(s0)
10004bcc:	fcb42423          	sw	a1,-56(s0)
10004bd0:	fcc42223          	sw	a2,-60(s0)
10004bd4:	faf42e23          	sw	a5,-68(s0)
10004bd8:	fb042c23          	sw	a6,-72(s0)
10004bdc:	87b6                	mv	a5,a3
10004bde:	fcf401a3          	sb	a5,-61(s0)
10004be2:	87ba                	mv	a5,a4
10004be4:	fcf41023          	sh	a5,-64(s0)
	char c_name[configMAX_TASK_NAME_LEN] = {0};
10004be8:	fc042c23          	sw	zero,-40(s0)
10004bec:	fc042e23          	sw	zero,-36(s0)
10004bf0:	fe042023          	sw	zero,-32(s0)
10004bf4:	fe042223          	sw	zero,-28(s0)

10004bf8 <.LBB2>:
	for (int i = 0; i < name_len; i++) {
10004bf8:	fe042623          	sw	zero,-20(s0)
10004bfc:	a805                	j	10004c2c <.L68>

10004bfe <.L71>:
		c_name[i] = name[i];
10004bfe:	fec42783          	lw	a5,-20(s0)
10004c02:	fc442703          	lw	a4,-60(s0)
10004c06:	97ba                	add	a5,a5,a4
10004c08:	0007c703          	lbu	a4,0(a5)
10004c0c:	fec42783          	lw	a5,-20(s0)
10004c10:	17c1                	addi	a5,a5,-16
10004c12:	97a2                	add	a5,a5,s0
10004c14:	fee78423          	sb	a4,-24(a5)

		if (i == configMAX_TASK_NAME_LEN - 1) {
10004c18:	fec42703          	lw	a4,-20(s0)
10004c1c:	47bd                	li	a5,15
10004c1e:	00f70e63          	beq	a4,a5,10004c3a <.L75>
	for (int i = 0; i < name_len; i++) {
10004c22:	fec42783          	lw	a5,-20(s0)
10004c26:	0785                	addi	a5,a5,1
10004c28:	fef42623          	sw	a5,-20(s0)

10004c2c <.L68>:
10004c2c:	fc344783          	lbu	a5,-61(s0)
10004c30:	fec42703          	lw	a4,-20(s0)
10004c34:	fcf745e3          	blt	a4,a5,10004bfe <.L71>
10004c38:	a011                	j	10004c3c <.L70>

10004c3a <.L75>:
			break;
10004c3a:	0001                	nop

10004c3c <.L70>:
		}
	}

	BaseType_t ret = xTaskCreate(entry_point, c_name, stack_size, pvParameters, priority, task_handle);
10004c3c:	fc045603          	lhu	a2,-64(s0)
10004c40:	fd840593          	addi	a1,s0,-40
10004c44:	fb842783          	lw	a5,-72(s0)
10004c48:	fbc42703          	lw	a4,-68(s0)
10004c4c:	fc842683          	lw	a3,-56(s0)
10004c50:	fcc42503          	lw	a0,-52(s0)
10004c54:	8cffd0ef          	jal	10002522 <xTaskCreate>
10004c58:	fea42423          	sw	a0,-24(s0)

	if (ret != pdPASS) {
10004c5c:	fe842703          	lw	a4,-24(s0)
10004c60:	4785                	li	a5,1
10004c62:	00f70463          	beq	a4,a5,10004c6a <.L72>
		return 1;
10004c66:	4785                	li	a5,1
10004c68:	a011                	j	10004c6c <.L74>

10004c6a <.L72>:
	}

	configASSERT(task_handle);

	return 0;
10004c6a:	4781                	li	a5,0

10004c6c <.L74>:
}
10004c6c:	853e                	mv	a0,a5
10004c6e:	40b6                	lw	ra,76(sp)
10004c70:	4426                	lw	s0,72(sp)
10004c72:	6161                	addi	sp,sp,80
10004c74:	8082                	ret

10004c76 <freertos_rs_delete_task>:

#if (INCLUDE_vTaskDelete == 1)
void freertos_rs_delete_task(TaskHandle_t task) {
10004c76:	1101                	addi	sp,sp,-32
10004c78:	ce06                	sw	ra,28(sp)
10004c7a:	cc22                	sw	s0,24(sp)
10004c7c:	1000                	addi	s0,sp,32
10004c7e:	fea42623          	sw	a0,-20(s0)
	vTaskDelete(task);
10004c82:	fec42503          	lw	a0,-20(s0)
10004c86:	c0ffd0ef          	jal	10002894 <vTaskDelete>
}
10004c8a:	0001                	nop
10004c8c:	40f2                	lw	ra,28(sp)
10004c8e:	4462                	lw	s0,24(sp)
10004c90:	6105                	addi	sp,sp,32
10004c92:	8082                	ret

10004c94 <freertos_rs_get_current_task>:
	}
	return 0;
}

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_MUTEXES == 1 ) )
TaskHandle_t freertos_rs_get_current_task() {
10004c94:	1141                	addi	sp,sp,-16
10004c96:	c606                	sw	ra,12(sp)
10004c98:	c422                	sw	s0,8(sp)
10004c9a:	0800                	addi	s0,sp,16
	return xTaskGetCurrentTaskHandle();
10004c9c:	bfbfe0ef          	jal	10003896 <xTaskGetCurrentTaskHandle>
10004ca0:	87aa                	mv	a5,a0
}
10004ca2:	853e                	mv	a0,a5
10004ca4:	40b2                	lw	ra,12(sp)
10004ca6:	4422                	lw	s0,8(sp)
10004ca8:	0141                	addi	sp,sp,16
10004caa:	8082                	ret

10004cac <freertos_rs_enter_critical>:
	return pvTimerGetTimerID(timer);
}

#endif

void freertos_rs_enter_critical() {
10004cac:	1141                	addi	sp,sp,-16
10004cae:	c606                	sw	ra,12(sp)
10004cb0:	c422                	sw	s0,8(sp)
10004cb2:	0800                	addi	s0,sp,16
	taskENTER_CRITICAL();
10004cb4:	30047073          	csrci	mstatus,8
10004cb8:	1000c7b7          	lui	a5,0x1000c
10004cbc:	3e47a783          	lw	a5,996(a5) # 1000c3e4 <xCriticalNesting>
10004cc0:	00178713          	addi	a4,a5,1
10004cc4:	1000c7b7          	lui	a5,0x1000c
10004cc8:	3ee7a223          	sw	a4,996(a5) # 1000c3e4 <xCriticalNesting>
}
10004ccc:	0001                	nop
10004cce:	40b2                	lw	ra,12(sp)
10004cd0:	4422                	lw	s0,8(sp)
10004cd2:	0141                	addi	sp,sp,16
10004cd4:	8082                	ret

10004cd6 <_dispatch_core_interrupt>:
//! to adapt for the target needs (and is responsible for any alignment constraint). In this case,
//! you may need to opt out this module. To do so, activate the `no-interrupts` feature of the
//! `riscv-rt` crate.

// In vectored mode, we also must provide a vector table
#[riscv::pac_enum(unsafe CoreInterruptNumber)]
10004cd6:	1141                	addi	sp,sp,-16
10004cd8:	c606                	sw	ra,12(sp)
10004cda:	862a                	mv	a2,a0
10004cdc:	c232                	sw	a2,4(sp)
10004cde:	1000a537          	lui	a0,0x1000a
10004ce2:	dc850513          	addi	a0,a0,-568 # 10009dc8 <__CORE_INTERRUPTS>
10004ce6:	45b1                	li	a1,12
10004ce8:	00000097          	auipc	ra,0x0
10004cec:	032080e7          	jalr	50(ra) # 10004d1a <core::slice::<impl [T]>::get>
10004cf0:	c02a                	sw	a0,0(sp)
10004cf2:	4502                	lw	a0,0(sp)
10004cf4:	c511                	beqz	a0,10004d00 <_dispatch_core_interrupt+0x2a>
10004cf6:	a009                	j	10004cf8 <_dispatch_core_interrupt+0x22>
10004cf8:	4502                	lw	a0,0(sp)
10004cfa:	4108                	lw	a0,0(a0)
10004cfc:	e519                	bnez	a0,10004d0a <_dispatch_core_interrupt+0x34>
10004cfe:	a009                	j	10004d00 <_dispatch_core_interrupt+0x2a>
10004d00:	ffffb097          	auipc	ra,0xffffb
10004d04:	470080e7          	jalr	1136(ra) # 10000170 <MachineExternal>
10004d08:	a031                	j	10004d14 <_dispatch_core_interrupt+0x3e>
10004d0a:	4502                	lw	a0,0(sp)
10004d0c:	c42a                	sw	a0,8(sp)
10004d0e:	4108                	lw	a0,0(a0)
10004d10:	9502                	jalr	a0
10004d12:	a009                	j	10004d14 <_dispatch_core_interrupt+0x3e>
10004d14:	40b2                	lw	ra,12(sp)
10004d16:	0141                	addi	sp,sp,16
10004d18:	8082                	ret

10004d1a <core::slice::<impl [T]>::get>:
    /// assert_eq!(None, v.get(0..4));
    /// ```
    #[stable(feature = "rust1", since = "1.0.0")]
    #[inline]
    #[must_use]
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
10004d1a:	1101                	addi	sp,sp,-32
10004d1c:	ce06                	sw	ra,28(sp)
10004d1e:	c632                	sw	a2,12(sp)
10004d20:	862e                	mv	a2,a1
10004d22:	85aa                	mv	a1,a0
10004d24:	4532                	lw	a0,12(sp)
10004d26:	c82e                	sw	a1,16(sp)
10004d28:	ca32                	sw	a2,20(sp)
10004d2a:	cc2a                	sw	a0,24(sp)
    where
        I: SliceIndex<Self>,
    {
        index.get(self)
10004d2c:	00000097          	auipc	ra,0x0
10004d30:	058080e7          	jalr	88(ra) # 10004d84 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10004d34:	40f2                	lw	ra,28(sp)
10004d36:	6105                	addi	sp,sp,32
10004d38:	8082                	ret

10004d3a <core::slice::<impl [T]>::get>:
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
10004d3a:	1101                	addi	sp,sp,-32
10004d3c:	ce06                	sw	ra,28(sp)
10004d3e:	c632                	sw	a2,12(sp)
10004d40:	862e                	mv	a2,a1
10004d42:	85aa                	mv	a1,a0
10004d44:	4532                	lw	a0,12(sp)
10004d46:	c82e                	sw	a1,16(sp)
10004d48:	ca32                	sw	a2,20(sp)
10004d4a:	cc2a                	sw	a0,24(sp)
        index.get(self)
10004d4c:	00000097          	auipc	ra,0x0
10004d50:	00e080e7          	jalr	14(ra) # 10004d5a <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10004d54:	40f2                	lw	ra,28(sp)
10004d56:	6105                	addi	sp,sp,32
10004d58:	8082                	ret

10004d5a <<usize as core::slice::index::SliceIndex<[T]>>::get>:
#[stable(feature = "slice_get_slice_impls", since = "1.15.0")]
unsafe impl<T> SliceIndex<[T]> for usize {
    type Output = T;

    #[inline]
    fn get(self, slice: &[T]) -> Option<&T> {
10004d5a:	1101                	addi	sp,sp,-32
10004d5c:	c42e                	sw	a1,8(sp)
10004d5e:	c62a                	sw	a0,12(sp)
10004d60:	ca2a                	sw	a0,20(sp)
10004d62:	cc2e                	sw	a1,24(sp)
10004d64:	ce32                	sw	a2,28(sp)
        // SAFETY: `self` is checked to be in bounds.
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10004d66:	00c56663          	bltu	a0,a2,10004d72 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10004d6a:	a009                	j	10004d6c <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10004d6c:	4501                	li	a0,0
10004d6e:	c82a                	sw	a0,16(sp)
10004d70:	a039                	j	10004d7e <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10004d72:	4522                	lw	a0,8(sp)
10004d74:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10004d76:	058a                	slli	a1,a1,0x2
10004d78:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10004d7a:	c82a                	sw	a0,16(sp)
10004d7c:	a009                	j	10004d7e <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10004d7e:	4542                	lw	a0,16(sp)
10004d80:	6105                	addi	sp,sp,32
10004d82:	8082                	ret

10004d84 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
    fn get(self, slice: &[T]) -> Option<&T> {
10004d84:	1101                	addi	sp,sp,-32
10004d86:	c42e                	sw	a1,8(sp)
10004d88:	c62a                	sw	a0,12(sp)
10004d8a:	ca2a                	sw	a0,20(sp)
10004d8c:	cc2e                	sw	a1,24(sp)
10004d8e:	ce32                	sw	a2,28(sp)
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10004d90:	00c56663          	bltu	a0,a2,10004d9c <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10004d94:	a009                	j	10004d96 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10004d96:	4501                	li	a0,0
10004d98:	c82a                	sw	a0,16(sp)
10004d9a:	a039                	j	10004da8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10004d9c:	4522                	lw	a0,8(sp)
10004d9e:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10004da0:	058a                	slli	a1,a1,0x2
10004da2:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10004da4:	c82a                	sw	a0,16(sp)
10004da6:	a009                	j	10004da8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10004da8:	4542                	lw	a0,16(sp)
10004daa:	6105                	addi	sp,sp,32
10004dac:	8082                	ret

10004dae <_dispatch_exception>:
///
/// This function must be called only from the [`crate::start_trap_rust`] function.
/// Do **NOT** call this function directly.
#[inline]
#[no_mangle]
pub unsafe extern "C" fn _dispatch_exception(trap_frame: &TrapFrame, code: usize) {
10004dae:	1101                	addi	sp,sp,-32
10004db0:	ce06                	sw	ra,28(sp)
10004db2:	862e                	mv	a2,a1
10004db4:	c42a                	sw	a0,8(sp)
10004db6:	c82a                	sw	a0,16(sp)
10004db8:	ca32                	sw	a2,20(sp)
    extern "C" {
        fn ExceptionHandler(trap_frame: &TrapFrame);
    }
    match __EXCEPTIONS.get(code) {
10004dba:	1000a537          	lui	a0,0x1000a
10004dbe:	df850513          	addi	a0,a0,-520 # 10009df8 <__EXCEPTIONS>
10004dc2:	45c1                	li	a1,16
10004dc4:	00000097          	auipc	ra,0x0
10004dc8:	f76080e7          	jalr	-138(ra) # 10004d3a <core::slice::<impl [T]>::get>
10004dcc:	c62a                	sw	a0,12(sp)
10004dce:	4532                	lw	a0,12(sp)
10004dd0:	c511                	beqz	a0,10004ddc <_dispatch_exception+0x2e>
10004dd2:	a009                	j	10004dd4 <_dispatch_exception+0x26>
10004dd4:	4532                	lw	a0,12(sp)
10004dd6:	4108                	lw	a0,0(a0)
10004dd8:	e901                	bnez	a0,10004de8 <_dispatch_exception+0x3a>
10004dda:	a009                	j	10004ddc <_dispatch_exception+0x2e>
10004ddc:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
        _ => ExceptionHandler(trap_frame),
10004dde:	ffffb097          	auipc	ra,0xffffb
10004de2:	38e080e7          	jalr	910(ra) # 1000016c <Breakpoint>
10004de6:	a039                	j	10004df4 <_dispatch_exception+0x46>
10004de8:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
10004dea:	45b2                	lw	a1,12(sp)
10004dec:	cc2e                	sw	a1,24(sp)
10004dee:	418c                	lw	a1,0(a1)
10004df0:	9582                	jalr	a1
10004df2:	a009                	j	10004df4 <_dispatch_exception+0x46>
    }
}
10004df4:	40f2                	lw	ra,28(sp)
10004df6:	6105                	addi	sp,sp,32
10004df8:	8082                	ret

10004dfa <riscv::register::mcause::read>:

        /// Reads the CSR.
        ///
        /// **WARNING**: panics on non-`riscv` targets.
        #[inline]
        pub fn read() -> $register {
10004dfa:	7139                	addi	sp,sp,-64
                    core::arch::asm!(concat!("csrrs {0}, ", stringify!($csr_number), ", x0"), out(reg) r);
10004dfc:	34202573          	csrr	a0,mcause
10004e00:	de2a                	sw	a0,60(sp)
                    Ok(r)
10004e02:	5572                	lw	a0,60(sp)
10004e04:	ca2a                	sw	a0,20(sp)
10004e06:	4599                	li	a1,6
10004e08:	c82e                	sw	a1,16(sp)
        match self {
10004e0a:	4542                	lw	a0,16(sp)
10004e0c:	04b50063          	beq	a0,a1,10004e4c <riscv::register::mcause::read+0x52>
10004e10:	a009                	j	10004e12 <riscv::register::mcause::read+0x18>
            Err(e) => unwrap_failed("called `Result::unwrap()` on an `Err` value", &e),
10004e12:	5502                	lw	a0,32(sp)
10004e14:	da2a                	sw	a0,52(sp)
10004e16:	4572                	lw	a0,28(sp)
10004e18:	d82a                	sw	a0,48(sp)
10004e1a:	4562                	lw	a0,24(sp)
10004e1c:	d62a                	sw	a0,44(sp)
10004e1e:	4552                	lw	a0,20(sp)
10004e20:	d42a                	sw	a0,40(sp)
10004e22:	4542                	lw	a0,16(sp)
10004e24:	d22a                	sw	a0,36(sp)
10004e26:	1000a537          	lui	a0,0x1000a
10004e2a:	e4850513          	addi	a0,a0,-440 # 10009e48 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.1>
10004e2e:	1000a6b7          	lui	a3,0x1000a
10004e32:	e3868693          	addi	a3,a3,-456 # 10009e38 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.0>
10004e36:	1000a737          	lui	a4,0x1000a
10004e3a:	ebc70713          	addi	a4,a4,-324 # 10009ebc <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.3>
10004e3e:	02b00593          	li	a1,43
10004e42:	1050                	addi	a2,sp,36
10004e44:	00002097          	auipc	ra,0x2
10004e48:	f7a080e7          	jalr	-134(ra) # 10006dbe <core::result::unwrap_failed>
            Ok(t) => t,
10004e4c:	4552                	lw	a0,20(sp)
10004e4e:	dc2a                	sw	a0,56(sp)
            $register {
10004e50:	c62a                	sw	a0,12(sp)
                bits: unsafe { _read() },
            }
        }
10004e52:	4532                	lw	a0,12(sp)
10004e54:	6121                	addi	sp,sp,64
10004e56:	8082                	ret

10004e58 <riscv::register::mcause::Mcause::is_interrupt>:
        const _: () = assert!($bit < usize::BITS);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> bool {
10004e58:	1141                	addi	sp,sp,-16
10004e5a:	c606                	sw	ra,12(sp)
10004e5c:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit, 1) != 0
10004e5e:	4108                	lw	a0,0(a0)
10004e60:	45fd                	li	a1,31
10004e62:	4605                	li	a2,1
10004e64:	00000097          	auipc	ra,0x0
10004e68:	06e080e7          	jalr	110(ra) # 10004ed2 <riscv::bits::bf_extract>
10004e6c:	00a03533          	snez	a0,a0
            }
10004e70:	40b2                	lw	ra,12(sp)
10004e72:	0141                	addi	sp,sp,16
10004e74:	8082                	ret

10004e76 <riscv::register::mcause::Mcause::code>:
        const _: () = assert!($bit_start < $bit_end);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> usize {
10004e76:	1141                	addi	sp,sp,-16
10004e78:	c606                	sw	ra,12(sp)
10004e7a:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
10004e7c:	4108                	lw	a0,0(a0)
10004e7e:	4581                	li	a1,0
10004e80:	467d                	li	a2,31
10004e82:	00000097          	auipc	ra,0x0
10004e86:	050080e7          	jalr	80(ra) # 10004ed2 <riscv::bits::bf_extract>
            }
10004e8a:	40b2                	lw	ra,12(sp)
10004e8c:	0141                	addi	sp,sp,16
10004e8e:	8082                	ret

10004e90 <riscv::register::mcause::Mcause::cause>:
    /// # Note
    ///
    /// This method returns a **raw trap cause**, which means that values are represented as `usize`.
    /// To get a target-specific trap cause, use [`Trap::try_into`] with your target-specific M-Mode trap cause types.
    #[inline]
    pub fn cause(&self) -> Trap<usize, usize> {
10004e90:	1101                	addi	sp,sp,-32
10004e92:	ce06                	sw	ra,28(sp)
10004e94:	c62a                	sw	a0,12(sp)
10004e96:	cc2a                	sw	a0,24(sp)
        if self.is_interrupt() {
10004e98:	00000097          	auipc	ra,0x0
10004e9c:	fc0080e7          	jalr	-64(ra) # 10004e58 <riscv::register::mcause::Mcause::is_interrupt>
10004ea0:	e919                	bnez	a0,10004eb6 <riscv::register::mcause::Mcause::cause+0x26>
10004ea2:	a009                	j	10004ea4 <riscv::register::mcause::Mcause::cause+0x14>
10004ea4:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
        } else {
            Trap::Exception(self.code())
10004ea6:	00000097          	auipc	ra,0x0
10004eaa:	fd0080e7          	jalr	-48(ra) # 10004e76 <riscv::register::mcause::Mcause::code>
10004eae:	ca2a                	sw	a0,20(sp)
10004eb0:	4505                	li	a0,1
10004eb2:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10004eb4:	a811                	j	10004ec8 <riscv::register::mcause::Mcause::cause+0x38>
10004eb6:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
10004eb8:	00000097          	auipc	ra,0x0
10004ebc:	fbe080e7          	jalr	-66(ra) # 10004e76 <riscv::register::mcause::Mcause::code>
10004ec0:	ca2a                	sw	a0,20(sp)
10004ec2:	4501                	li	a0,0
10004ec4:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10004ec6:	a009                	j	10004ec8 <riscv::register::mcause::Mcause::cause+0x38>
        }
    }
10004ec8:	4542                	lw	a0,16(sp)
10004eca:	45d2                	lw	a1,20(sp)
10004ecc:	40f2                	lw	ra,28(sp)
10004ece:	6105                	addi	sp,sp,32
10004ed0:	8082                	ret

10004ed2 <riscv::bits::bf_extract>:

/// Extract a value from a bitfield
///
/// Extracts `width` bits from bit offset `bit` and returns it shifted to bit 0.s
#[inline]
pub fn bf_extract(orig: usize, bit: usize, width: usize) -> usize {
10004ed2:	1141                	addi	sp,sp,-16
10004ed4:	86b2                	mv	a3,a2
10004ed6:	862e                	mv	a2,a1
10004ed8:	c02a                	sw	a0,0(sp)
10004eda:	c232                	sw	a2,4(sp)
10004edc:	c436                	sw	a3,8(sp)
10004ede:	4585                	li	a1,1
    let mask = (1 << width) - 1;
10004ee0:	00d595b3          	sll	a1,a1,a3
10004ee4:	15fd                	addi	a1,a1,-1
10004ee6:	c62e                	sw	a1,12(sp)
    (orig >> bit) & mask
10004ee8:	00c55533          	srl	a0,a0,a2
10004eec:	8d6d                	and	a0,a0,a1
}
10004eee:	0141                	addi	sp,sp,16
10004ef0:	8082                	ret

10004ef2 <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:

/// Convenience alias for the [Result](core::result::Result) type for the library.
pub type Result<T> = core::result::Result<T, Error>;

/// Represents error variants for the library.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10004ef2:	7159                	addi	sp,sp,-112
10004ef4:	d686                	sw	ra,108(sp)
10004ef6:	d42e                	sw	a1,40(sp)
10004ef8:	d62a                	sw	a0,44(sp)
10004efa:	c6aa                	sw	a0,76(sp)
10004efc:	c8ae                	sw	a1,80(sp)
10004efe:	4108                	lw	a0,0(a0)
10004f00:	d82a                	sw	a0,48(sp)
10004f02:	5542                	lw	a0,48(sp)
10004f04:	050a                	slli	a0,a0,0x2
10004f06:	1000a5b7          	lui	a1,0x1000a
10004f0a:	ecc58593          	addi	a1,a1,-308 # 10009ecc <.LJTI0_0>
10004f0e:	952e                	add	a0,a0,a1
10004f10:	4108                	lw	a0,0(a0)
10004f12:	8502                	jr	a0
10004f14:	0000                	unimp
10004f16:	5522                	lw	a0,40(sp)
10004f18:	55b2                	lw	a1,44(sp)
pub enum Error {
    /// Attempted out-of-bounds access.
    IndexOutOfBounds {
        index: usize,
10004f1a:	00458793          	addi	a5,a1,4
10004f1e:	cabe                	sw	a5,84(sp)
        min: usize,
10004f20:	00858693          	addi	a3,a1,8
10004f24:	ccb6                	sw	a3,88(sp)
        max: usize,
10004f26:	05b1                	addi	a1,a1,12
10004f28:	dc2e                	sw	a1,56(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10004f2a:	1000a5b7          	lui	a1,0x1000a
10004f2e:	f4458593          	addi	a1,a1,-188 # 10009f44 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10004f32:	860a                	mv	a2,sp
10004f34:	ce0c                	sw	a1,24(a2)
10004f36:	182c                	addi	a1,sp,56
10004f38:	ca4c                	sw	a1,20(a2)
10004f3a:	458d                	li	a1,3
10004f3c:	ca0c                	sw	a1,16(a2)
10004f3e:	1000a737          	lui	a4,0x1000a
10004f42:	f3f70713          	addi	a4,a4,-193 # 10009f3f <.Lanon.9f9c64543fd514a847959e619e9ac5e2.4>
10004f46:	c658                	sw	a4,12(a2)
10004f48:	1000a837          	lui	a6,0x1000a
10004f4c:	f2c80813          	addi	a6,a6,-212 # 10009f2c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10004f50:	01062423          	sw	a6,8(a2) # 1008 <.Lline_table_start0+0x240>
10004f54:	c254                	sw	a3,4(a2)
10004f56:	c20c                	sw	a1,0(a2)
10004f58:	1000a5b7          	lui	a1,0x1000a
10004f5c:	f0458593          	addi	a1,a1,-252 # 10009f04 <.LJTI0_0+0x38>
10004f60:	1000a6b7          	lui	a3,0x1000a
10004f64:	f2468693          	addi	a3,a3,-220 # 10009f24 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.1>
10004f68:	1000a8b7          	lui	a7,0x1000a
10004f6c:	f3c88893          	addi	a7,a7,-196 # 10009f3c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.3>
10004f70:	4641                	li	a2,16
10004f72:	4715                	li	a4,5
10004f74:	00003097          	auipc	ra,0x3
10004f78:	974080e7          	jalr	-1676(ra) # 100078e8 <core::fmt::Formatter::debug_struct_field3_finish>
10004f7c:	02a10ba3          	sb	a0,55(sp)
10004f80:	aab9                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004f82:	5522                	lw	a0,40(sp)
10004f84:	55b2                	lw	a1,44(sp)
    },
    /// Invalid field value.
    InvalidFieldValue {
        field: &'static str,
10004f86:	00c58793          	addi	a5,a1,12
10004f8a:	cebe                	sw	a5,92(sp)
        value: usize,
10004f8c:	00458613          	addi	a2,a1,4
10004f90:	d0b2                	sw	a2,96(sp)
        bitmask: usize,
10004f92:	05a1                	addi	a1,a1,8
10004f94:	de2e                	sw	a1,60(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10004f96:	1000a6b7          	lui	a3,0x1000a
10004f9a:	f4468693          	addi	a3,a3,-188 # 10009f44 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10004f9e:	858a                	mv	a1,sp
10004fa0:	cd94                	sw	a3,24(a1)
10004fa2:	1874                	addi	a3,sp,60
10004fa4:	c9d4                	sw	a3,20(a1)
10004fa6:	469d                	li	a3,7
10004fa8:	c994                	sw	a3,16(a1)
10004faa:	1000a6b7          	lui	a3,0x1000a
10004fae:	f8168693          	addi	a3,a3,-127 # 10009f81 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10004fb2:	c5d4                	sw	a3,12(a1)
10004fb4:	1000a6b7          	lui	a3,0x1000a
10004fb8:	f2c68693          	addi	a3,a3,-212 # 10009f2c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10004fbc:	c594                	sw	a3,8(a1)
10004fbe:	c1d0                	sw	a2,4(a1)
10004fc0:	4715                	li	a4,5
10004fc2:	c198                	sw	a4,0(a1)
10004fc4:	1000a5b7          	lui	a1,0x1000a
10004fc8:	f5458593          	addi	a1,a1,-172 # 10009f54 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.6>
10004fcc:	1000a6b7          	lui	a3,0x1000a
10004fd0:	f6568693          	addi	a3,a3,-155 # 10009f65 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10004fd4:	1000a837          	lui	a6,0x1000a
10004fd8:	f6c80813          	addi	a6,a6,-148 # 10009f6c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
10004fdc:	1000a8b7          	lui	a7,0x1000a
10004fe0:	f7c88893          	addi	a7,a7,-132 # 10009f7c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10004fe4:	4645                	li	a2,17
10004fe6:	00003097          	auipc	ra,0x3
10004fea:	902080e7          	jalr	-1790(ra) # 100078e8 <core::fmt::Formatter::debug_struct_field3_finish>
10004fee:	02a10ba3          	sb	a0,55(sp)
10004ff2:	a0f5                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004ff4:	5522                	lw	a0,40(sp)
10004ff6:	55b2                	lw	a1,44(sp)
    },
    /// Invalid value of a register field that does not match any known variants.
    InvalidFieldVariant { field: &'static str, value: usize },
10004ff8:	00858793          	addi	a5,a1,8
10004ffc:	d2be                	sw	a5,100(sp)
10004ffe:	0591                	addi	a1,a1,4
10005000:	c0ae                	sw	a1,64(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005002:	1000a637          	lui	a2,0x1000a
10005006:	f4460613          	addi	a2,a2,-188 # 10009f44 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
1000500a:	858a                	mv	a1,sp
1000500c:	c590                	sw	a2,8(a1)
1000500e:	0090                	addi	a2,sp,64
10005010:	c1d0                	sw	a2,4(a1)
10005012:	4715                	li	a4,5
10005014:	c198                	sw	a4,0(a1)
10005016:	1000a5b7          	lui	a1,0x1000a
1000501a:	f8858593          	addi	a1,a1,-120 # 10009f88 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.11>
1000501e:	1000a6b7          	lui	a3,0x1000a
10005022:	f6568693          	addi	a3,a3,-155 # 10009f65 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10005026:	1000a837          	lui	a6,0x1000a
1000502a:	f6c80813          	addi	a6,a6,-148 # 10009f6c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
1000502e:	1000a8b7          	lui	a7,0x1000a
10005032:	f7c88893          	addi	a7,a7,-132 # 10009f7c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005036:	464d                	li	a2,19
10005038:	00002097          	auipc	ra,0x2
1000503c:	7e4080e7          	jalr	2020(ra) # 1000781c <core::fmt::Formatter::debug_struct_field2_finish>
10005040:	02a10ba3          	sb	a0,55(sp)
10005044:	a869                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005046:	5522                	lw	a0,40(sp)
10005048:	55b2                	lw	a1,44(sp)
    /// Invalid value.
    InvalidValue { value: usize, bitmask: usize },
1000504a:	00458793          	addi	a5,a1,4
1000504e:	d4be                	sw	a5,104(sp)
10005050:	05a1                	addi	a1,a1,8
10005052:	c2ae                	sw	a1,68(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005054:	1000a5b7          	lui	a1,0x1000a
10005058:	f4458593          	addi	a1,a1,-188 # 10009f44 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
1000505c:	860a                	mv	a2,sp
1000505e:	c60c                	sw	a1,8(a2)
10005060:	00cc                	addi	a1,sp,68
10005062:	c24c                	sw	a1,4(a2)
10005064:	459d                	li	a1,7
10005066:	c20c                	sw	a1,0(a2)
10005068:	1000a5b7          	lui	a1,0x1000a
1000506c:	f9b58593          	addi	a1,a1,-101 # 10009f9b <.Lanon.9f9c64543fd514a847959e619e9ac5e2.12>
10005070:	1000a6b7          	lui	a3,0x1000a
10005074:	f7c68693          	addi	a3,a3,-132 # 10009f7c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005078:	1000a837          	lui	a6,0x1000a
1000507c:	f2c80813          	addi	a6,a6,-212 # 10009f2c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10005080:	1000a8b7          	lui	a7,0x1000a
10005084:	f8188893          	addi	a7,a7,-127 # 10009f81 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10005088:	4631                	li	a2,12
1000508a:	4715                	li	a4,5
1000508c:	00002097          	auipc	ra,0x2
10005090:	790080e7          	jalr	1936(ra) # 1000781c <core::fmt::Formatter::debug_struct_field2_finish>
10005094:	02a10ba3          	sb	a0,55(sp)
10005098:	a099                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
1000509a:	5522                	lw	a0,40(sp)
1000509c:	55b2                	lw	a1,44(sp)
    /// Invalid value that does not match any known variants.
    InvalidVariant(usize),
1000509e:	0591                	addi	a1,a1,4
100050a0:	c4ae                	sw	a1,72(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100050a2:	1000a5b7          	lui	a1,0x1000a
100050a6:	fa758593          	addi	a1,a1,-89 # 10009fa7 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.13>
100050aa:	1000a737          	lui	a4,0x1000a
100050ae:	f4470713          	addi	a4,a4,-188 # 10009f44 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100050b2:	4639                	li	a2,14
100050b4:	00b4                	addi	a3,sp,72
100050b6:	00003097          	auipc	ra,0x3
100050ba:	932080e7          	jalr	-1742(ra) # 100079e8 <core::fmt::Formatter::debug_tuple_field1_finish>
100050be:	02a10ba3          	sb	a0,55(sp)
100050c2:	a831                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100050c4:	5522                	lw	a0,40(sp)
100050c6:	1000a5b7          	lui	a1,0x1000a
100050ca:	fb558593          	addi	a1,a1,-75 # 10009fb5 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.14>
100050ce:	4635                	li	a2,13
100050d0:	00002097          	auipc	ra,0x2
100050d4:	736080e7          	jalr	1846(ra) # 10007806 <core::fmt::Formatter::write_str>
100050d8:	02a10ba3          	sb	a0,55(sp)
100050dc:	a009                	j	100050de <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100050de:	03714503          	lbu	a0,55(sp)
100050e2:	50b6                	lw	ra,108(sp)
100050e4:	6165                	addi	sp,sp,112
100050e6:	8082                	ret

100050e8 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
    ($($T:ident)*) => {
        $(
            #[stable(feature = "rust1", since = "1.0.0")]
            impl fmt::Debug for $T {
                #[inline]
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
100050e8:	1101                	addi	sp,sp,-32
100050ea:	ce06                	sw	ra,28(sp)
100050ec:	c42e                	sw	a1,8(sp)
100050ee:	c62a                	sw	a0,12(sp)
100050f0:	ca2a                	sw	a0,20(sp)
100050f2:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
100050f4:	0145c503          	lbu	a0,20(a1)
100050f8:	8941                	andi	a0,a0,16
100050fa:	e909                	bnez	a0,1000510c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
100050fc:	a009                	j	100050fe <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
100050fe:	4522                	lw	a0,8(sp)
                        fmt::LowerHex::fmt(self, f)
                    } else if f.debug_upper_hex() {
10005100:	01454503          	lbu	a0,20(a0)
10005104:	02057513          	andi	a0,a0,32
10005108:	c919                	beqz	a0,1000511e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
1000510a:	a01d                	j	10005130 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
1000510c:	45a2                	lw	a1,8(sp)
1000510e:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10005110:	00003097          	auipc	ra,0x3
10005114:	522080e7          	jalr	1314(ra) # 10008632 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10005118:	00a109a3          	sb	a0,19(sp)
1000511c:	a025                	j	10005144 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
1000511e:	45a2                	lw	a1,8(sp)
10005120:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
                    } else {
                        fmt::Display::fmt(self, f)
10005122:	00003097          	auipc	ra,0x3
10005126:	5dc080e7          	jalr	1500(ra) # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000512a:	00a109a3          	sb	a0,19(sp)
1000512e:	a811                	j	10005142 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005130:	45a2                	lw	a1,8(sp)
10005132:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10005134:	00003097          	auipc	ra,0x3
10005138:	564080e7          	jalr	1380(ra) # 10008698 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
1000513c:	00a109a3          	sb	a0,19(sp)
10005140:	a009                	j	10005142 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10005142:	a009                	j	10005144 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                    }
                }
10005144:	01314503          	lbu	a0,19(sp)
10005148:	40f2                	lw	ra,28(sp)
1000514a:	6105                	addi	sp,sp,32
1000514c:	8082                	ret

1000514e <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000514e:	7139                	addi	sp,sp,-64
10005150:	c42e                	sw	a1,8(sp)
10005152:	c62a                	sw	a0,12(sp)
10005154:	86b2                	mv	a3,a2
10005156:	c836                	sw	a3,16(sp)
10005158:	d62a                	sw	a0,44(sp)
1000515a:	d82e                	sw	a1,48(sp)
1000515c:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005160:	1000a537          	lui	a0,0x1000a
10005164:	fec50513          	addi	a0,a0,-20 # 10009fec <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10005168:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
1000516a:	0015d513          	srli	a0,a1,0x1
1000516e:	55555637          	lui	a2,0x55555
10005172:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005176:	8d71                	and	a0,a0,a2
10005178:	8d89                	sub	a1,a1,a0
1000517a:	33333537          	lui	a0,0x33333
1000517e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005182:	00c5f533          	and	a0,a1,a2
10005186:	8189                	srli	a1,a1,0x2
10005188:	8df1                	and	a1,a1,a2
1000518a:	952e                	add	a0,a0,a1
1000518c:	00455593          	srli	a1,a0,0x4
10005190:	952e                	add	a0,a0,a1
10005192:	0f0f15b7          	lui	a1,0xf0f1
10005196:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
1000519a:	8d6d                	and	a0,a0,a1
1000519c:	010105b7          	lui	a1,0x1010
100051a0:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
100051a4:	02b50533          	mul	a0,a0,a1
100051a8:	8161                	srli	a0,a0,0x18
100051aa:	de2a                	sw	a0,60(sp)
100051ac:	5572                	lw	a0,60(sp)
100051ae:	4585                	li	a1,1
        if !align.is_power_of_two() {
100051b0:	00b51b63          	bne	a0,a1,100051c6 <core::ptr::read_volatile::precondition_check+0x78>
100051b4:	a009                	j	100051b6 <core::ptr::read_volatile::precondition_check+0x68>
100051b6:	4532                	lw	a0,12(sp)
100051b8:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100051ba:	862a                	mv	a2,a0
100051bc:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
100051be:	15fd                	addi	a1,a1,-1
100051c0:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100051c2:	cd1d                	beqz	a0,10005200 <core::ptr::read_volatile::precondition_check+0xb2>
100051c4:	a091                	j	10005208 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
100051c6:	1000a537          	lui	a0,0x1000a
100051ca:	fec50513          	addi	a0,a0,-20 # 10009fec <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
100051ce:	ca2a                	sw	a0,20(sp)
100051d0:	4505                	li	a0,1
100051d2:	cc2a                	sw	a0,24(sp)
100051d4:	10009537          	lui	a0,0x10009
100051d8:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100051dc:	26c50513          	addi	a0,a0,620
100051e0:	4148                	lw	a0,4(a0)
100051e2:	d22e                	sw	a1,36(sp)
100051e4:	d42a                	sw	a0,40(sp)
100051e6:	4511                	li	a0,4
100051e8:	ce2a                	sw	a0,28(sp)
100051ea:	4501                	li	a0,0
100051ec:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100051ee:	1000a5b7          	lui	a1,0x1000a
100051f2:	15058593          	addi	a1,a1,336 # 1000a150 <.Lanon.020bddc9f1e9bf5e26381305f2840689.5>
100051f6:	0848                	addi	a0,sp,20
100051f8:	00002097          	auipc	ra,0x2
100051fc:	a48080e7          	jalr	-1464(ra) # 10006c40 <core::panicking::panic_fmt>
10005200:	4542                	lw	a0,16(sp)
10005202:	8905                	andi	a0,a0,1
10005204:	e511                	bnez	a0,10005210 <core::ptr::read_volatile::precondition_check+0xc2>
10005206:	a011                	j	1000520a <core::ptr::read_volatile::precondition_check+0xbc>
10005208:	a029                	j	10005212 <core::ptr::read_volatile::precondition_check+0xc4>
1000520a:	4512                	lw	a0,4(sp)
1000520c:	ed09                	bnez	a0,10005226 <core::ptr::read_volatile::precondition_check+0xd8>
1000520e:	a011                	j	10005212 <core::ptr::read_volatile::precondition_check+0xc4>
10005210:	a819                	j	10005226 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005212:	1000a537          	lui	a0,0x1000a
10005216:	ff450513          	addi	a0,a0,-12 # 10009ff4 <.Lanon.020bddc9f1e9bf5e26381305f2840689.2>
1000521a:	0e300593          	li	a1,227
1000521e:	00002097          	auipc	ra,0x2
10005222:	ace080e7          	jalr	-1330(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10005226:	6121                	addi	sp,sp,64
10005228:	8082                	ret

1000522a <core::alloc::layout::Layout::repeat_packed>:
    /// aligned.
    ///
    /// On arithmetic overflow, returns `LayoutError`.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[inline]
    pub const fn repeat_packed(&self, n: usize) -> Result<Self, LayoutError> {
1000522a:	7139                	addi	sp,sp,-64
1000522c:	862e                	mv	a2,a1
1000522e:	c42a                	sw	a0,8(sp)
10005230:	d22a                	sw	a0,36(sp)
10005232:	d432                	sw	a2,40(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005234:	4148                	lw	a0,4(a0)
10005236:	d62a                	sw	a0,44(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005238:	02c505b3          	mul	a1,a0,a2
1000523c:	c62e                	sw	a1,12(sp)
1000523e:	02c53533          	mulhu	a0,a0,a2
10005242:	00a03633          	snez	a2,a0
10005246:	02c109a3          	sb	a2,51(sp)
            (a as Self, b)
1000524a:	da2e                	sw	a1,52(sp)
    if b {
1000524c:	e50d                	bnez	a0,10005276 <core::alloc::layout::Layout::repeat_packed+0x4c>
1000524e:	a009                	j	10005250 <core::alloc::layout::Layout::repeat_packed+0x26>
10005250:	4522                	lw	a0,8(sp)
10005252:	45b2                	lw	a1,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005254:	ce2e                	sw	a1,28(sp)
10005256:	4585                	li	a1,1
10005258:	cc2e                	sw	a1,24(sp)
1000525a:	45f2                	lw	a1,28(sp)
1000525c:	c02e                	sw	a1,0(sp)
1000525e:	dc2e                	sw	a1,56(sp)
            // The safe constructor is called here to enforce the isize size limit.
            Layout::from_size_alignment(size, self.align)
10005260:	4108                	lw	a0,0(a0)
10005262:	c22a                	sw	a0,4(sp)
10005264:	de2a                	sw	a0,60(sp)
10005266:	d02a                	sw	a0,32(sp)
10005268:	5602                	lw	a2,32(sp)
1000526a:	80000537          	lui	a0,0x80000
        unsafe { unchecked_sub(isize::MAX as usize + 1, align.as_usize()) }
1000526e:	8d11                	sub	a0,a0,a2
        if size > Self::max_size_for_align(align) {
10005270:	02b56263          	bltu	a0,a1,10005294 <core::alloc::layout::Layout::repeat_packed+0x6a>
10005274:	a819                	j	1000528a <core::alloc::layout::Layout::repeat_packed+0x60>
        } else {
            Err(LayoutError)
10005276:	10009537          	lui	a0,0x10009
1000527a:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
1000527e:	26c50513          	addi	a0,a0,620
10005282:	4148                	lw	a0,4(a0)
10005284:	c82e                	sw	a1,16(sp)
10005286:	ca2a                	sw	a0,20(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005288:	a00d                	j	100052aa <core::alloc::layout::Layout::repeat_packed+0x80>
1000528a:	4502                	lw	a0,0(sp)
1000528c:	4592                	lw	a1,4(sp)
        Ok(Layout { size, align })
1000528e:	c82e                	sw	a1,16(sp)
10005290:	ca2a                	sw	a0,20(sp)
    }
10005292:	a819                	j	100052a8 <core::alloc::layout::Layout::repeat_packed+0x7e>
            return Err(LayoutError);
10005294:	10009537          	lui	a0,0x10009
10005298:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
1000529c:	26c50513          	addi	a0,a0,620
100052a0:	4148                	lw	a0,4(a0)
100052a2:	c82e                	sw	a1,16(sp)
100052a4:	ca2a                	sw	a0,20(sp)
    }
100052a6:	a009                	j	100052a8 <core::alloc::layout::Layout::repeat_packed+0x7e>
        if let Some(size) = self.size.checked_mul(n) {
100052a8:	a009                	j	100052aa <core::alloc::layout::Layout::repeat_packed+0x80>
        }
    }
100052aa:	4542                	lw	a0,16(sp)
100052ac:	45d2                	lw	a1,20(sp)
100052ae:	6121                	addi	sp,sp,64
100052b0:	8082                	ret

100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100052b2:	1141                	addi	sp,sp,-16
100052b4:	c606                	sw	ra,12(sp)
100052b6:	c22a                	sw	a0,4(sp)
100052b8:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
100052ba:	00003097          	auipc	ra,0x3
100052be:	318080e7          	jalr	792(ra) # 100085d2 <core::alloc::layout::Layout::is_size_align_valid>
100052c2:	ed01                	bnez	a0,100052da <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
100052c4:	a009                	j	100052c6 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100052c6:	1000a537          	lui	a0,0x1000a
100052ca:	16050513          	addi	a0,a0,352 # 1000a160 <.Lanon.020bddc9f1e9bf5e26381305f2840689.12>
100052ce:	11900593          	li	a1,281
100052d2:	00002097          	auipc	ra,0x2
100052d6:	a1a080e7          	jalr	-1510(ra) # 10006cec <core::panicking::panic_nounwind>
            }
100052da:	40b2                	lw	ra,12(sp)
100052dc:	0141                	addi	sp,sp,16
100052de:	8082                	ret

100052e0 <core::alloc::layout::Layout::size>:
    pub const fn size(&self) -> usize {
100052e0:	1141                	addi	sp,sp,-16
100052e2:	c62a                	sw	a0,12(sp)
        self.size
100052e4:	4148                	lw	a0,4(a0)
    }
100052e6:	0141                	addi	sp,sp,16
100052e8:	8082                	ret

100052ea <core::alloc::layout::Layout::repeat>:
    pub const fn repeat(&self, n: usize) -> Result<(Self, usize), LayoutError> {
100052ea:	711d                	addi	sp,sp,-96
100052ec:	ce86                	sw	ra,92(sp)
100052ee:	c432                	sw	a2,8(sp)
100052f0:	c62a                	sw	a0,12(sp)
100052f2:	de2e                	sw	a1,60(sp)
100052f4:	c0b2                	sw	a2,64(sp)
        let new_size = self.size_rounded_up_to_custom_align(self.align);
100052f6:	4188                	lw	a0,0(a1)
100052f8:	c2aa                	sw	a0,68(sp)
100052fa:	da2a                	sw	a0,52(sp)
100052fc:	56d2                	lw	a3,52(sp)
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
100052fe:	41c8                	lw	a0,4(a1)
            let align_m1 = unchecked_sub(align.as_usize(), 1);
10005300:	9536                	add	a0,a0,a3
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10005302:	157d                	addi	a0,a0,-1
10005304:	4601                	li	a2,0
10005306:	8e15                	sub	a2,a2,a3
10005308:	8d71                	and	a0,a0,a2
1000530a:	c82a                	sw	a0,16(sp)
1000530c:	c4aa                	sw	a0,72(sp)
        self.align.as_usize()
1000530e:	4188                	lw	a0,0(a1)
10005310:	dc2a                	sw	a0,56(sp)
10005312:	5562                	lw	a0,56(sp)
10005314:	ca2a                	sw	a0,20(sp)
10005316:	c6aa                	sw	a0,76(sp)
            if ::core::ub_checks::$kind() {
10005318:	a009                	j	1000531a <core::alloc::layout::Layout::repeat+0x30>
1000531a:	45d2                	lw	a1,20(sp)
1000531c:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
1000531e:	00000097          	auipc	ra,0x0
10005322:	f94080e7          	jalr	-108(ra) # 100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005326:	a009                	j	10005328 <core::alloc::layout::Layout::repeat+0x3e>
10005328:	45a2                	lw	a1,8(sp)
1000532a:	4552                	lw	a0,20(sp)
1000532c:	4642                	lw	a2,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
1000532e:	ce32                	sw	a2,28(sp)
10005330:	cc2a                	sw	a0,24(sp)
10005332:	0828                	addi	a0,sp,24
        if let Ok(repeated) = padded.repeat_packed(n) {
10005334:	00000097          	auipc	ra,0x0
10005338:	ef6080e7          	jalr	-266(ra) # 1000522a <core::alloc::layout::Layout::repeat_packed>
1000533c:	d02a                	sw	a0,32(sp)
1000533e:	d22e                	sw	a1,36(sp)
10005340:	5502                	lw	a0,32(sp)
10005342:	c505                	beqz	a0,1000536a <core::alloc::layout::Layout::repeat+0x80>
10005344:	a009                	j	10005346 <core::alloc::layout::Layout::repeat+0x5c>
10005346:	45b2                	lw	a1,12(sp)
10005348:	4542                	lw	a0,16(sp)
1000534a:	5682                	lw	a3,32(sp)
1000534c:	5612                	lw	a2,36(sp)
1000534e:	c8b6                	sw	a3,80(sp)
10005350:	cab2                	sw	a2,84(sp)
10005352:	0838                	addi	a4,sp,24
            Ok((repeated, padded.size()))
10005354:	ccba                	sw	a4,88(sp)
10005356:	d436                	sw	a3,40(sp)
10005358:	d632                	sw	a2,44(sp)
1000535a:	d82a                	sw	a0,48(sp)
1000535c:	5542                	lw	a0,48(sp)
1000535e:	c588                	sw	a0,8(a1)
10005360:	5532                	lw	a0,44(sp)
10005362:	c1c8                	sw	a0,4(a1)
10005364:	5522                	lw	a0,40(sp)
10005366:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005368:	a029                	j	10005372 <core::alloc::layout::Layout::repeat+0x88>
1000536a:	45b2                	lw	a1,12(sp)
1000536c:	4501                	li	a0,0
            Err(LayoutError)
1000536e:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005370:	a009                	j	10005372 <core::alloc::layout::Layout::repeat+0x88>
    }
10005372:	40f6                	lw	ra,92(sp)
10005374:	6125                	addi	sp,sp,96
10005376:	8082                	ret

10005378 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10005378:	7139                	addi	sp,sp,-64
1000537a:	ce2a                	sw	a0,28(sp)
1000537c:	d02e                	sw	a1,32(sp)
1000537e:	d232                	sw	a2,36(sp)
10005380:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005382:	872a                	mv	a4,a0
10005384:	c23a                	sw	a4,4(sp)
10005386:	d62a                	sw	a0,44(sp)
10005388:	852e                	mv	a0,a1
1000538a:	c42a                	sw	a0,8(sp)
1000538c:	d82e                	sw	a1,48(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000538e:	02d605b3          	mul	a1,a2,a3
10005392:	c62e                	sw	a1,12(sp)
10005394:	02d63533          	mulhu	a0,a2,a3
10005398:	00a03633          	snez	a2,a0
1000539c:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
100053a0:	dc2e                	sw	a1,56(sp)
    if b {
100053a2:	ed11                	bnez	a0,100053be <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100053a4:	a009                	j	100053a6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100053a6:	4512                	lw	a0,4(sp)
100053a8:	45a2                	lw	a1,8(sp)
100053aa:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
100053ac:	ca32                	sw	a2,20(sp)
100053ae:	4605                	li	a2,1
100053b0:	c832                	sw	a2,16(sp)
            let Some(size) = size.checked_mul(count) else {
100053b2:	4652                	lw	a2,20(sp)
100053b4:	c032                	sw	a2,0(sp)
100053b6:	de32                	sw	a2,60(sp)
                if self < other {
100053b8:	02b56263          	bltu	a0,a1,100053dc <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100053bc:	a819                	j	100053d2 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
100053be:	1000a537          	lui	a0,0x1000a
100053c2:	27950513          	addi	a0,a0,633 # 1000a279 <.Lanon.020bddc9f1e9bf5e26381305f2840689.15>
100053c6:	03d00593          	li	a1,61
100053ca:	00002097          	auipc	ra,0x2
100053ce:	922080e7          	jalr	-1758(ra) # 10006cec <core::panicking::panic_nounwind>
100053d2:	4512                	lw	a0,4(sp)
100053d4:	45a2                	lw	a1,8(sp)
                    self - other
100053d6:	8d0d                	sub	a0,a0,a1
100053d8:	cc2a                	sw	a0,24(sp)
                if self < other {
100053da:	a031                	j	100053e6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100053dc:	4522                	lw	a0,8(sp)
100053de:	4592                	lw	a1,4(sp)
                    other - self
100053e0:	8d0d                	sub	a0,a0,a1
100053e2:	cc2a                	sw	a0,24(sp)
                if self < other {
100053e4:	a009                	j	100053e6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100053e6:	4582                	lw	a1,0(sp)
            diff >= size
100053e8:	4562                	lw	a0,24(sp)
100053ea:	00b53533          	sltu	a0,a0,a1
100053ee:	00154513          	xori	a0,a0,1
        }
100053f2:	6121                	addi	sp,sp,64
100053f4:	8082                	ret

100053f6 <<T as core::convert::Into<U>>::into>:
    ///
    /// That is, this conversion is whatever the implementation of
    /// <code>[From]&lt;T&gt; for U</code> chooses to do.
    #[inline]
    #[track_caller]
    fn into(self) -> U {
100053f6:	1141                	addi	sp,sp,-16
100053f8:	c606                	sw	ra,12(sp)
100053fa:	c22e                	sw	a1,4(sp)
100053fc:	c432                	sw	a2,8(sp)
        U::from(self)
100053fe:	00001097          	auipc	ra,0x1
10005402:	c2e080e7          	jalr	-978(ra) # 1000602c <<alloc::string::String as core::convert::From<&str>>::from>
    }
10005406:	40b2                	lw	ra,12(sp)
10005408:	0141                	addi	sp,sp,16
1000540a:	8082                	ret

1000540c <alloc::alloc::alloc_zeroed>:
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
1000540c:	1101                	addi	sp,sp,-32
1000540e:	ce06                	sw	ra,28(sp)
10005410:	c02a                	sw	a0,0(sp)
10005412:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10005414:	1000c537          	lui	a0,0x1000c
10005418:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
1000541c:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
1000541e:	a009                	j	10005420 <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10005420:	1000c537          	lui	a0,0x1000c
10005424:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
10005428:	4585                	li	a1,1
1000542a:	4601                	li	a2,0
1000542c:	00000097          	auipc	ra,0x0
10005430:	d22080e7          	jalr	-734(ra) # 1000514e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10005434:	a009                	j	10005436 <alloc::alloc::alloc_zeroed+0x2a>
        intrinsics::volatile_load(src)
10005436:	1000c537          	lui	a0,0x1000c
1000543a:	48954503          	lbu	a0,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
1000543e:	00a109a3          	sb	a0,19(sp)
10005442:	858a                	mv	a1,sp
        __rust_alloc_zeroed(layout.size(), layout.align())
10005444:	ca2e                	sw	a1,20(sp)
        self.size
10005446:	4512                	lw	a0,4(sp)
10005448:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
1000544a:	4582                	lw	a1,0(sp)
1000544c:	c42e                	sw	a1,8(sp)
1000544e:	45a2                	lw	a1,8(sp)
10005450:	ffffb097          	auipc	ra,0xffffb
10005454:	ed6080e7          	jalr	-298(ra) # 10000326 <__rust_alloc_zeroed>
}
10005458:	40f2                	lw	ra,28(sp)
1000545a:	6105                	addi	sp,sp,32
1000545c:	8082                	ret

1000545e <alloc::alloc::exchange_malloc>:
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
1000545e:	7179                	addi	sp,sp,-48
10005460:	d606                	sw	ra,44(sp)
10005462:	c02e                	sw	a1,0(sp)
10005464:	c22a                	sw	a0,4(sp)
10005466:	c82a                	sw	a0,16(sp)
10005468:	ca2e                	sw	a1,20(sp)
1000546a:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
1000546c:	cc2a                	sw	a0,24(sp)
1000546e:	a009                	j	10005470 <alloc::alloc::exchange_malloc+0x12>
10005470:	4582                	lw	a1,0(sp)
10005472:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005474:	00000097          	auipc	ra,0x0
10005478:	e3e080e7          	jalr	-450(ra) # 100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000547c:	a009                	j	1000547e <alloc::alloc::exchange_malloc+0x20>
1000547e:	4612                	lw	a2,4(sp)
10005480:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005482:	ce2e                	sw	a1,28(sp)
10005484:	d032                	sw	a2,32(sp)
10005486:	4505                	li	a0,1
10005488:	4681                	li	a3,0
        self.alloc_impl(layout, false)
1000548a:	00000097          	auipc	ra,0x0
1000548e:	07e080e7          	jalr	126(ra) # 10005508 <alloc::alloc::Global::alloc_impl>
10005492:	c42a                	sw	a0,8(sp)
10005494:	c62e                	sw	a1,12(sp)
    match Global.allocate(layout) {
10005496:	4522                	lw	a0,8(sp)
10005498:	c909                	beqz	a0,100054aa <alloc::alloc::exchange_malloc+0x4c>
1000549a:	a009                	j	1000549c <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
1000549c:	4522                	lw	a0,8(sp)
1000549e:	45b2                	lw	a1,12(sp)
100054a0:	d22a                	sw	a0,36(sp)
100054a2:	d42e                	sw	a1,40(sp)
}
100054a4:	50b2                	lw	ra,44(sp)
100054a6:	6145                	addi	sp,sp,48
100054a8:	8082                	ret
100054aa:	4592                	lw	a1,4(sp)
100054ac:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
100054ae:	00001097          	auipc	ra,0x1
100054b2:	f48080e7          	jalr	-184(ra) # 100063f6 <alloc::alloc::handle_alloc_error>

100054b6 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
100054b6:	1101                	addi	sp,sp,-32
100054b8:	ce06                	sw	ra,28(sp)
100054ba:	c02a                	sw	a0,0(sp)
100054bc:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
100054be:	1000c537          	lui	a0,0x1000c
100054c2:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
100054c6:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
100054c8:	a009                	j	100054ca <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
100054ca:	1000c537          	lui	a0,0x1000c
100054ce:	48950513          	addi	a0,a0,1161 # 1000c489 <__rust_no_alloc_shim_is_unstable>
100054d2:	4585                	li	a1,1
100054d4:	4601                	li	a2,0
100054d6:	00000097          	auipc	ra,0x0
100054da:	c78080e7          	jalr	-904(ra) # 1000514e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
100054de:	a009                	j	100054e0 <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
100054e0:	1000c537          	lui	a0,0x1000c
100054e4:	48954503          	lbu	a0,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
100054e8:	00a109a3          	sb	a0,19(sp)
100054ec:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
100054ee:	ca2e                	sw	a1,20(sp)
        self.size
100054f0:	4512                	lw	a0,4(sp)
100054f2:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
100054f4:	4582                	lw	a1,0(sp)
100054f6:	c42e                	sw	a1,8(sp)
100054f8:	45a2                	lw	a1,8(sp)
100054fa:	ffffb097          	auipc	ra,0xffffb
100054fe:	d82080e7          	jalr	-638(ra) # 1000027c <__rust_alloc>
}
10005502:	40f2                	lw	ra,28(sp)
10005504:	6105                	addi	sp,sp,32
10005506:	8082                	ret

10005508 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10005508:	7175                	addi	sp,sp,-144
1000550a:	c706                	sw	ra,140(sp)
1000550c:	8736                	mv	a4,a3
1000550e:	ca3a                	sw	a4,20(sp)
10005510:	ce2e                	sw	a1,28(sp)
10005512:	d032                	sw	a2,32(sp)
10005514:	de2a                	sw	a0,60(sp)
10005516:	04d10123          	sb	a3,66(sp)
1000551a:	4501                	li	a0,0
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
1000551c:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
1000551e:	c4aa                	sw	a0,72(sp)
10005520:	0868                	addi	a0,sp,28
        match layout.size() {
10005522:	caaa                	sw	a0,84(sp)
        self.size
10005524:	5502                	lw	a0,32(sp)
10005526:	cc2a                	sw	a0,24(sp)
10005528:	ccaa                	sw	a0,88(sp)
1000552a:	ed11                	bnez	a0,10005546 <alloc::alloc::Global::alloc_impl+0x3e>
1000552c:	a009                	j	1000552e <alloc::alloc::Global::alloc_impl+0x26>
1000552e:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10005530:	ceaa                	sw	a0,92(sp)
        NonNull::without_provenance(self.align.as_nonzero())
10005532:	4572                	lw	a0,28(sp)
10005534:	c62a                	sw	a0,12(sp)
10005536:	85aa                	mv	a1,a0
10005538:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
1000553a:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
1000553c:	d2aa                	sw	a0,100(sp)
    aggregate_raw_ptr(data_pointer, metadata)
1000553e:	d4aa                	sw	a0,104(sp)
10005540:	4501                	li	a0,0
10005542:	d6aa                	sw	a0,108(sp)
10005544:	a029                	j	1000554e <alloc::alloc::Global::alloc_impl+0x46>
10005546:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10005548:	8905                	andi	a0,a0,1
1000554a:	e915                	bnez	a0,1000557e <alloc::alloc::Global::alloc_impl+0x76>
1000554c:	a00d                	j	1000556e <alloc::alloc::Global::alloc_impl+0x66>
1000554e:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10005550:	00001097          	auipc	ra,0x1
10005554:	934080e7          	jalr	-1740(ra) # 10005e84 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10005558:	a009                	j	1000555a <alloc::alloc::Global::alloc_impl+0x52>
1000555a:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
1000555c:	d22a                	sw	a0,36(sp)
1000555e:	4501                	li	a0,0
10005560:	d42a                	sw	a0,40(sp)
10005562:	a009                	j	10005564 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10005564:	5512                	lw	a0,36(sp)
10005566:	55a2                	lw	a1,40(sp)
10005568:	40ba                	lw	ra,140(sp)
1000556a:	6149                	addi	sp,sp,144
1000556c:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
1000556e:	4572                	lw	a0,28(sp)
10005570:	5582                	lw	a1,32(sp)
10005572:	00000097          	auipc	ra,0x0
10005576:	f44080e7          	jalr	-188(ra) # 100054b6 <alloc::alloc::alloc>
1000557a:	d62a                	sw	a0,44(sp)
1000557c:	a809                	j	1000558e <alloc::alloc::Global::alloc_impl+0x86>
1000557e:	4572                	lw	a0,28(sp)
10005580:	5582                	lw	a1,32(sp)
10005582:	00000097          	auipc	ra,0x0
10005586:	e8a080e7          	jalr	-374(ra) # 1000540c <alloc::alloc::alloc_zeroed>
1000558a:	d62a                	sw	a0,44(sp)
1000558c:	a009                	j	1000558e <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
1000558e:	5532                	lw	a0,44(sp)
10005590:	c42a                	sw	a0,8(sp)
10005592:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10005594:	ed19                	bnez	a0,100055b2 <alloc::alloc::Global::alloc_impl+0xaa>
10005596:	a009                	j	10005598 <alloc::alloc::Global::alloc_impl+0x90>
10005598:	4501                	li	a0,0
            None
1000559a:	dc2a                	sw	a0,56(sp)
            None => Err(err),
1000559c:	da2a                	sw	a0,52(sp)
            Err(e) => Err(From::from(e)),
1000559e:	10009537          	lui	a0,0x10009
100055a2:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100055a6:	26c50513          	addi	a0,a0,620
100055aa:	4148                	lw	a0,4(a0)
100055ac:	d22e                	sw	a1,36(sp)
100055ae:	d42a                	sw	a0,40(sp)
    }
100055b0:	bf55                	j	10005564 <alloc::alloc::Global::alloc_impl+0x5c>
100055b2:	a009                	j	100055b4 <alloc::alloc::Global::alloc_impl+0xac>
100055b4:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
100055b6:	00001097          	auipc	ra,0x1
100055ba:	8ce080e7          	jalr	-1842(ra) # 10005e84 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100055be:	a009                	j	100055c0 <alloc::alloc::Global::alloc_impl+0xb8>
100055c0:	4562                	lw	a0,24(sp)
100055c2:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
100055c4:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
100055c6:	55e2                	lw	a1,56(sp)
100055c8:	daae                	sw	a1,116(sp)
100055ca:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
100055cc:	55d2                	lw	a1,52(sp)
100055ce:	dcae                	sw	a1,120(sp)
100055d0:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
100055d2:	55c2                	lw	a1,48(sp)
100055d4:	c22e                	sw	a1,4(sp)
100055d6:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100055d8:	c12e                	sw	a1,128(sp)
100055da:	c32e                	sw	a1,132(sp)
100055dc:	c52a                	sw	a0,136(sp)
100055de:	a009                	j	100055e0 <alloc::alloc::Global::alloc_impl+0xd8>
100055e0:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
100055e2:	00001097          	auipc	ra,0x1
100055e6:	8a2080e7          	jalr	-1886(ra) # 10005e84 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100055ea:	a009                	j	100055ec <alloc::alloc::Global::alloc_impl+0xe4>
100055ec:	4562                	lw	a0,24(sp)
100055ee:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
100055f0:	d22e                	sw	a1,36(sp)
100055f2:	d42a                	sw	a0,40(sp)
            },
100055f4:	bf85                	j	10005564 <alloc::alloc::Global::alloc_impl+0x5c>

100055f6 <alloc::raw_vec::RawVecInner<A>::deallocate>:
    /// This function deallocates the owned allocation, but does not update `ptr` or `cap` to
    /// prevent double-free or use-after-free. Essentially, do not do anything with the caller
    /// after this function returns.
    /// Ideally this function would take `self` by move, but it cannot because it exists to be
    /// called from a `Drop` impl.
    unsafe fn deallocate(&mut self, elem_layout: Layout) {
100055f6:	7179                	addi	sp,sp,-48
100055f8:	d606                	sw	ra,44(sp)
100055fa:	86b2                	mv	a3,a2
100055fc:	862e                	mv	a2,a1
100055fe:	85aa                	mv	a1,a0
10005600:	c22e                	sw	a1,4(sp)
10005602:	ca2e                	sw	a1,20(sp)
10005604:	cc32                	sw	a2,24(sp)
10005606:	ce36                	sw	a3,28(sp)
10005608:	0028                	addi	a0,sp,8
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
1000560a:	00000097          	auipc	ra,0x0
1000560e:	02e080e7          	jalr	46(ra) # 10005638 <alloc::raw_vec::RawVecInner<A>::current_memory>
10005612:	4532                	lw	a0,12(sp)
10005614:	cd19                	beqz	a0,10005632 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
10005616:	a009                	j	10005618 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
10005618:	4512                	lw	a0,4(sp)
1000561a:	45a2                	lw	a1,8(sp)
1000561c:	d02e                	sw	a1,32(sp)
1000561e:	4632                	lw	a2,12(sp)
10005620:	46c2                	lw	a3,16(sp)
10005622:	d232                	sw	a2,36(sp)
10005624:	d436                	sw	a3,40(sp)
            unsafe {
                self.alloc.deallocate(ptr, layout);
10005626:	0521                	addi	a0,a0,8
10005628:	00000097          	auipc	ra,0x0
1000562c:	2b4080e7          	jalr	692(ra) # 100058dc <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
10005630:	a009                	j	10005632 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
            }
        }
    }
10005632:	50b2                	lw	ra,44(sp)
10005634:	6145                	addi	sp,sp,48
10005636:	8082                	ret

10005638 <alloc::raw_vec::RawVecInner<A>::current_memory>:
    fn current_memory(&self, elem_layout: Layout) -> Option<(NonNull<u8>, Layout)> {
10005638:	7159                	addi	sp,sp,-112
1000563a:	d686                	sw	ra,108(sp)
1000563c:	c82e                	sw	a1,16(sp)
1000563e:	ca2a                	sw	a0,20(sp)
10005640:	ce32                	sw	a2,28(sp)
10005642:	d036                	sw	a3,32(sp)
10005644:	de2e                	sw	a1,60(sp)
10005646:	0868                	addi	a0,sp,28
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10005648:	c0aa                	sw	a0,64(sp)
        self.size
1000564a:	5502                	lw	a0,32(sp)
1000564c:	cc2a                	sw	a0,24(sp)
1000564e:	c2aa                	sw	a0,68(sp)
10005650:	e511                	bnez	a0,1000565c <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
10005652:	a009                	j	10005654 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10005654:	45d2                	lw	a1,20(sp)
10005656:	4501                	li	a0,0
            None
10005658:	c1c8                	sw	a0,4(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
1000565a:	a839                	j	10005678 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
1000565c:	4542                	lw	a0,16(sp)
1000565e:	4108                	lw	a0,0(a0)
10005660:	c4aa                	sw	a0,72(sp)
10005662:	e119                	bnez	a0,10005668 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10005664:	a009                	j	10005666 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10005666:	b7fd                	j	10005654 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10005668:	4542                	lw	a0,16(sp)
1000566a:	086c                	addi	a1,sp,28
                let alloc_size = elem_layout.size().unchecked_mul(self.cap.as_inner());
1000566c:	c6ae                	sw	a1,76(sp)
1000566e:	4108                	lw	a0,0(a0)
10005670:	c62a                	sw	a0,12(sp)
10005672:	c8aa                	sw	a0,80(sp)

            #[inline]
            pub const fn as_inner(self) -> $int {
                // SAFETY: This is a transparent wrapper, so unwrapping it is sound
                // (Not using `.0` due to MCP#807.)
                unsafe { crate::mem::transmute(self) }
10005674:	caaa                	sw	a0,84(sp)
10005676:	a021                	j	1000567e <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
    }
10005678:	50b6                	lw	ra,108(sp)
1000567a:	6165                	addi	sp,sp,112
1000567c:	8082                	ret
1000567e:	4562                	lw	a0,24(sp)
10005680:	45b2                	lw	a1,12(sp)
                precondition_check($($arg,)*);
10005682:	00000097          	auipc	ra,0x0
10005686:	744080e7          	jalr	1860(ra) # 10005dc6 <core::num::<impl usize>::unchecked_mul::precondition_check>
1000568a:	45b2                	lw	a1,12(sp)
1000568c:	4562                	lw	a0,24(sp)
                intrinsics::unchecked_mul(self, rhs)
1000568e:	02b50533          	mul	a0,a0,a1
10005692:	d22a                	sw	a0,36(sp)
                let layout = Layout::from_size_align_unchecked(alloc_size, elem_layout.align());
10005694:	5512                	lw	a0,36(sp)
10005696:	ccaa                	sw	a0,88(sp)
10005698:	0868                	addi	a0,sp,28
1000569a:	ceaa                	sw	a0,92(sp)
        self.align.as_usize()
1000569c:	4572                	lw	a0,28(sp)
1000569e:	dc2a                	sw	a0,56(sp)
100056a0:	5562                	lw	a0,56(sp)
100056a2:	d42a                	sw	a0,40(sp)
            if ::core::ub_checks::$kind() {
100056a4:	a009                	j	100056a6 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
                precondition_check($($arg,)*);
100056a6:	5512                	lw	a0,36(sp)
100056a8:	55a2                	lw	a1,40(sp)
100056aa:	00000097          	auipc	ra,0x0
100056ae:	c08080e7          	jalr	-1016(ra) # 100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100056b2:	a009                	j	100056b4 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
100056b4:	45d2                	lw	a1,20(sp)
100056b6:	46c2                	lw	a3,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100056b8:	5622                	lw	a2,40(sp)
100056ba:	5512                	lw	a0,36(sp)
100056bc:	d0b2                	sw	a2,96(sp)
100056be:	d2aa                	sw	a0,100(sp)
                Some((self.ptr.into(), layout))
100056c0:	42d4                	lw	a3,4(a3)
100056c2:	d4b6                	sw	a3,104(sp)
100056c4:	d636                	sw	a3,44(sp)
100056c6:	d832                	sw	a2,48(sp)
100056c8:	da2a                	sw	a0,52(sp)
100056ca:	5552                	lw	a0,52(sp)
100056cc:	c588                	sw	a0,8(a1)
100056ce:	5542                	lw	a0,48(sp)
100056d0:	c1c8                	sw	a0,4(a1)
100056d2:	5532                	lw	a0,44(sp)
100056d4:	c188                	sw	a0,0(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
100056d6:	b74d                	j	10005678 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

100056d8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
    fn try_allocate_in(
100056d8:	7115                	addi	sp,sp,-224
100056da:	cf86                	sw	ra,220(sp)
100056dc:	87b2                	mv	a5,a2
100056de:	862e                	mv	a2,a1
100056e0:	c632                	sw	a2,12(sp)
100056e2:	c82a                	sw	a0,16(sp)
100056e4:	10009537          	lui	a0,0x10009
100056e8:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100056ec:	26c50513          	addi	a0,a0,620
100056f0:	4148                	lw	a0,4(a0)
100056f2:	00f10b23          	sb	a5,22(sp)
100056f6:	cc36                	sw	a3,24(sp)
100056f8:	ce3a                	sw	a4,28(sp)
100056fa:	d6b2                	sw	a2,108(sp)
    fn into(self) -> U {
100056fc:	dcae                	sw	a1,120(sp)
100056fe:	deaa                	sw	a0,124(sp)
    reason = "Uncertain how much info should be exposed",
    issue = "48043"
)]
impl From<TryReserveErrorKind> for TryReserveError {
    #[inline]
    fn from(kind: TryReserveErrorKind) -> Self {
10005700:	c12e                	sw	a1,128(sp)
10005702:	c32a                	sw	a0,132(sp)
10005704:	c52e                	sw	a1,136(sp)
10005706:	c72a                	sw	a0,140(sp)
10005708:	c92e                	sw	a1,144(sp)
1000570a:	cb2a                	sw	a0,148(sp)
        let layout = match layout_array(capacity, elem_layout) {
1000570c:	45e2                	lw	a1,24(sp)
1000570e:	4572                	lw	a0,28(sp)
10005710:	da2e                	sw	a1,52(sp)
10005712:	dc2a                	sw	a0,56(sp)
10005714:	08e8                	addi	a0,sp,92
10005716:	184c                	addi	a1,sp,52
    }
}

#[inline]
fn layout_array(cap: usize, elem_layout: Layout) -> Result<Layout, TryReserveError> {
    elem_layout.repeat(cap).map(|(layout, _pad)| layout).map_err(|_| CapacityOverflow.into())
10005718:	00000097          	auipc	ra,0x0
1000571c:	bd2080e7          	jalr	-1070(ra) # 100052ea <core::alloc::layout::Layout::repeat>
        match self {
10005720:	4576                	lw	a0,92(sp)
10005722:	cd1d                	beqz	a0,10005760 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
10005724:	a009                	j	10005726 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
            Ok(t) => Ok(op(t)),
10005726:	45f6                	lw	a1,92(sp)
10005728:	5506                	lw	a0,96(sp)
1000572a:	cd2e                	sw	a1,152(sp)
1000572c:	cf2a                	sw	a0,156(sp)
1000572e:	5616                	lw	a2,100(sp)
10005730:	d132                	sw	a2,160(sp)
10005732:	caae                	sw	a1,84(sp)
10005734:	ccaa                	sw	a0,88(sp)
            Ok(t) => Ok(t),
10005736:	45d6                	lw	a1,84(sp)
10005738:	4566                	lw	a0,88(sp)
1000573a:	d32e                	sw	a1,164(sp)
1000573c:	d52a                	sw	a0,168(sp)
1000573e:	d62e                	sw	a1,44(sp)
10005740:	d82a                	sw	a0,48(sp)
10005742:	4501                	li	a0,0
10005744:	d42a                	sw	a0,40(sp)
            Ok(layout) => layout,
10005746:	55b2                	lw	a1,44(sp)
10005748:	c22e                	sw	a1,4(sp)
1000574a:	5542                	lw	a0,48(sp)
1000574c:	c42a                	sw	a0,8(sp)
1000574e:	d72e                	sw	a1,172(sp)
10005750:	d92a                	sw	a0,176(sp)
10005752:	d02e                	sw	a1,32(sp)
10005754:	d22a                	sw	a0,36(sp)
10005756:	100c                	addi	a1,sp,32
        if layout.size() == 0 {
10005758:	db2e                	sw	a1,180(sp)
        self.size
1000575a:	dd2a                	sw	a0,184(sp)
1000575c:	c505                	beqz	a0,10005784 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
1000575e:	a83d                	j	1000579c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
10005760:	45c2                	lw	a1,16(sp)
            Err(e) => Err(e),
10005762:	10009637          	lui	a2,0x10009
10005766:	26c62703          	lw	a4,620(a2) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
1000576a:	26c60513          	addi	a0,a2,620
1000576e:	4154                	lw	a3,4(a0)
10005770:	caba                	sw	a4,84(sp)
10005772:	ccb6                	sw	a3,88(sp)
            Err(_) => return Err(CapacityOverflow.into()),
10005774:	26c62603          	lw	a2,620(a2)
10005778:	4148                	lw	a0,4(a0)
1000577a:	c1d0                	sw	a2,4(a1)
1000577c:	c588                	sw	a0,8(a1)
1000577e:	4505                	li	a0,1
10005780:	c188                	sw	a0,0(a1)
    }
10005782:	a0c1                	j	10005842 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10005784:	45c2                	lw	a1,16(sp)
10005786:	0828                	addi	a0,sp,24
            return Ok(Self::new_in(alloc, elem_layout.align()));
10005788:	df2a                	sw	a0,188(sp)
        self.align.as_usize()
1000578a:	4562                	lw	a0,24(sp)
1000578c:	d4aa                	sw	a0,104(sp)
1000578e:	5626                	lw	a2,104(sp)
10005790:	c1b2                	sw	a2,192(sp)
10005792:	4501                	li	a0,0
10005794:	c1c8                	sw	a0,4(a1)
10005796:	c590                	sw	a2,8(a1)
10005798:	c188                	sw	a0,0(a1)
    }
1000579a:	a039                	j	100057a8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
1000579c:	4522                	lw	a0,8(sp)
1000579e:	100c                	addi	a1,sp,32
        if let Err(err) = alloc_guard(layout.size()) {
100057a0:	c3ae                	sw	a1,196(sp)
    if usize::BITS < 64 && alloc_size > isize::MAX as usize {
100057a2:	00054b63          	bltz	a0,100057b8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
100057a6:	a021                	j	100057ae <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
    }
100057a8:	40fe                	lw	ra,220(sp)
100057aa:	612d                	addi	sp,sp,224
100057ac:	8082                	ret
        let result = match init {
100057ae:	01614503          	lbu	a0,22(sp)
100057b2:	8905                	andi	a0,a0,1
100057b4:	c50d                	beqz	a0,100057de <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
100057b6:	a83d                	j	100057f4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
100057b8:	45c2                	lw	a1,16(sp)
        Err(CapacityOverflow.into())
100057ba:	10009537          	lui	a0,0x10009
100057be:	26c52603          	lw	a2,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
100057c2:	26c50513          	addi	a0,a0,620
100057c6:	4148                	lw	a0,4(a0)
100057c8:	de32                	sw	a2,60(sp)
100057ca:	c0aa                	sw	a0,64(sp)
        if let Err(err) = alloc_guard(layout.size()) {
100057cc:	5672                	lw	a2,60(sp)
100057ce:	4506                	lw	a0,64(sp)
100057d0:	cbb2                	sw	a2,212(sp)
100057d2:	cdaa                	sw	a0,216(sp)
            return Err(err);
100057d4:	c1d0                	sw	a2,4(a1)
100057d6:	c588                	sw	a0,8(a1)
100057d8:	4505                	li	a0,1
100057da:	c188                	sw	a0,0(a1)
100057dc:	a095                	j	10005840 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
100057de:	4622                	lw	a2,8(sp)
100057e0:	4592                	lw	a1,4(sp)
100057e2:	01710513          	addi	a0,sp,23
            AllocInit::Uninitialized => alloc.allocate(layout),
100057e6:	00000097          	auipc	ra,0x0
100057ea:	154080e7          	jalr	340(ra) # 1000593a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
100057ee:	c2aa                	sw	a0,68(sp)
100057f0:	c4ae                	sw	a1,72(sp)
100057f2:	a821                	j	1000580a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
100057f4:	4622                	lw	a2,8(sp)
100057f6:	4592                	lw	a1,4(sp)
100057f8:	01710513          	addi	a0,sp,23
            AllocInit::Zeroed => alloc.allocate_zeroed(layout),
100057fc:	00000097          	auipc	ra,0x0
10005800:	124080e7          	jalr	292(ra) # 10005920 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
10005804:	c2aa                	sw	a0,68(sp)
10005806:	c4ae                	sw	a1,72(sp)
10005808:	a009                	j	1000580a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
        let ptr = match result {
1000580a:	4516                	lw	a0,68(sp)
1000580c:	cd11                	beqz	a0,10005828 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
1000580e:	a009                	j	10005810 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
10005810:	45c2                	lw	a1,16(sp)
10005812:	4632                	lw	a2,12(sp)
            Ok(ptr) => ptr,
10005814:	4516                	lw	a0,68(sp)
10005816:	46a6                	lw	a3,72(sp)
10005818:	c5aa                	sw	a0,200(sp)
1000581a:	c7b6                	sw	a3,204(sp)
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
1000581c:	c9aa                	sw	a0,208(sp)
        Ok(Self {
1000581e:	c1d0                	sw	a2,4(a1)
10005820:	c588                	sw	a0,8(a1)
10005822:	4501                	li	a0,0
10005824:	c188                	sw	a0,0(a1)
    }
10005826:	b749                	j	100057a8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10005828:	45c2                	lw	a1,16(sp)
1000582a:	4522                	lw	a0,8(sp)
1000582c:	4612                	lw	a2,4(sp)
            Err(_) => return Err(AllocError { layout, non_exhaustive: () }.into()),
1000582e:	c6b2                	sw	a2,76(sp)
10005830:	c8aa                	sw	a0,80(sp)
        Self { kind }
10005832:	4636                	lw	a2,76(sp)
10005834:	4546                	lw	a0,80(sp)
10005836:	c1d0                	sw	a2,4(a1)
10005838:	c588                	sw	a0,8(a1)
1000583a:	4505                	li	a0,1
1000583c:	c188                	sw	a0,0(a1)
1000583e:	a009                	j	10005840 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
    }
10005840:	a009                	j	10005842 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10005842:	b79d                	j	100057a8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

10005844 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
    fn with_capacity_in(capacity: usize, alloc: A, elem_layout: Layout) -> Self {
10005844:	7159                	addi	sp,sp,-112
10005846:	d686                	sw	ra,108(sp)
10005848:	c436                	sw	a3,8(sp)
1000584a:	8732                	mv	a4,a2
1000584c:	c63a                	sw	a4,12(sp)
1000584e:	86ae                	mv	a3,a1
10005850:	c836                	sw	a3,16(sp)
10005852:	85aa                	mv	a1,a0
10005854:	ca2e                	sw	a1,20(sp)
10005856:	dc2e                	sw	a1,56(sp)
10005858:	c0b6                	sw	a3,64(sp)
1000585a:	c2ba                	sw	a4,68(sp)
1000585c:	4601                	li	a2,0
    fn needs_to_grow(&self, len: usize, additional: usize, elem_layout: Layout) -> bool {
1000585e:	c4b2                	sw	a2,72(sp)
        pub const fn wrapping_sub(self, rhs: Self) -> Self {
10005860:	c6b2                	sw	a2,76(sp)
10005862:	0828                	addi	a0,sp,24
        match Self::try_allocate_in(capacity, AllocInit::Uninitialized, alloc, elem_layout) {
10005864:	00000097          	auipc	ra,0x0
10005868:	e74080e7          	jalr	-396(ra) # 100056d8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
1000586c:	4562                	lw	a0,24(sp)
1000586e:	e10d                	bnez	a0,10005890 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
10005870:	a009                	j	10005872 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
10005872:	4532                	lw	a0,12(sp)
10005874:	45c2                	lw	a1,16(sp)
            Ok(this) => {
10005876:	46f2                	lw	a3,28(sp)
10005878:	5602                	lw	a2,32(sp)
1000587a:	d236                	sw	a3,36(sp)
1000587c:	d432                	sw	a2,40(sp)
1000587e:	1050                	addi	a2,sp,36
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
10005880:	c8b2                	sw	a2,80(sp)
10005882:	d62e                	sw	a1,44(sp)
10005884:	d82a                	sw	a0,48(sp)
10005886:	106c                	addi	a1,sp,44
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10005888:	caae                	sw	a1,84(sp)
        self.size
1000588a:	ccaa                	sw	a0,88(sp)
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
1000588c:	c919                	beqz	a0,100058a2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
1000588e:	a829                	j	100058a8 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
10005890:	4622                	lw	a2,8(sp)
            Err(err) => handle_error(err),
10005892:	4572                	lw	a0,28(sp)
10005894:	5582                	lw	a1,32(sp)
10005896:	d2aa                	sw	a0,100(sp)
10005898:	d4ae                	sw	a1,104(sp)
1000589a:	00001097          	auipc	ra,0x1
1000589e:	b40080e7          	jalr	-1216(ra) # 100063da <alloc::raw_vec::handle_error>
100058a2:	557d                	li	a0,-1
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
100058a4:	da2a                	sw	a0,52(sp)
100058a6:	a029                	j	100058b0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
100058a8:	5512                	lw	a0,36(sp)
100058aa:	ceaa                	sw	a0,92(sp)
100058ac:	da2a                	sw	a0,52(sp)
100058ae:	a009                	j	100058b0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
100058b0:	45d2                	lw	a1,20(sp)
            intrinsics::wrapping_sub(self, rhs)
100058b2:	5552                	lw	a0,52(sp)
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
100058b4:	00b53533          	sltu	a0,a0,a1
100058b8:	00154513          	xori	a0,a0,1
100058bc:	c22a                	sw	a0,4(sp)
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
100058be:	06a101a3          	sb	a0,99(sp)
            if ::core::ub_checks::$kind() {
100058c2:	a009                	j	100058c4 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
100058c4:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
100058c6:	8905                	andi	a0,a0,1
100058c8:	00000097          	auipc	ra,0x0
100058cc:	5dc080e7          	jalr	1500(ra) # 10005ea4 <core::hint::assert_unchecked::precondition_check>
100058d0:	a009                	j	100058d2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
                this
100058d2:	5512                	lw	a0,36(sp)
100058d4:	55a2                	lw	a1,40(sp)
    }
100058d6:	50b6                	lw	ra,108(sp)
100058d8:	6165                	addi	sp,sp,112
100058da:	8082                	ret

100058dc <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
100058dc:	7139                	addi	sp,sp,-64
100058de:	de06                	sw	ra,60(sp)
100058e0:	c42e                	sw	a1,8(sp)
100058e2:	c832                	sw	a2,16(sp)
100058e4:	ca36                	sw	a3,20(sp)
100058e6:	d22a                	sw	a0,36(sp)
100058e8:	d42e                	sw	a1,40(sp)
100058ea:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
100058ec:	d62a                	sw	a0,44(sp)
100058ee:	4552                	lw	a0,20(sp)
100058f0:	c62a                	sw	a0,12(sp)
100058f2:	e509                	bnez	a0,100058fc <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
100058f4:	a009                	j	100058f6 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
100058f6:	50f2                	lw	ra,60(sp)
100058f8:	6121                	addi	sp,sp,64
100058fa:	8082                	ret
100058fc:	45b2                	lw	a1,12(sp)
100058fe:	4522                	lw	a0,8(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005900:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
10005902:	46c2                	lw	a3,16(sp)
10005904:	4652                	lw	a2,20(sp)
10005906:	cc36                	sw	a3,24(sp)
10005908:	ce32                	sw	a2,28(sp)
1000590a:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
1000590c:	da32                	sw	a2,52(sp)
1000590e:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
10005910:	4642                	lw	a2,16(sp)
10005912:	d032                	sw	a2,32(sp)
10005914:	5602                	lw	a2,32(sp)
10005916:	ffffb097          	auipc	ra,0xffffb
1000591a:	992080e7          	jalr	-1646(ra) # 100002a8 <__rust_dealloc>
        if layout.size() != 0 {
1000591e:	bfe1                	j	100058f6 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

10005920 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005920:	1141                	addi	sp,sp,-16
10005922:	c606                	sw	ra,12(sp)
10005924:	c02a                	sw	a0,0(sp)
10005926:	c22e                	sw	a1,4(sp)
10005928:	c432                	sw	a2,8(sp)
1000592a:	4685                	li	a3,1
        self.alloc_impl(layout, true)
1000592c:	00000097          	auipc	ra,0x0
10005930:	bdc080e7          	jalr	-1060(ra) # 10005508 <alloc::alloc::Global::alloc_impl>
    }
10005934:	40b2                	lw	ra,12(sp)
10005936:	0141                	addi	sp,sp,16
10005938:	8082                	ret

1000593a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
1000593a:	1141                	addi	sp,sp,-16
1000593c:	c606                	sw	ra,12(sp)
1000593e:	c02a                	sw	a0,0(sp)
10005940:	c22e                	sw	a1,4(sp)
10005942:	c432                	sw	a2,8(sp)
10005944:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10005946:	00000097          	auipc	ra,0x0
1000594a:	bc2080e7          	jalr	-1086(ra) # 10005508 <alloc::alloc::Global::alloc_impl>
    }
1000594e:	40b2                	lw	ra,12(sp)
10005950:	0141                	addi	sp,sp,16
10005952:	8082                	ret

10005954 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
    }
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T, A: Allocator> Drop for Vec<T, A> {
    fn drop(&mut self) {
10005954:	1101                	addi	sp,sp,-32
10005956:	ca2a                	sw	a0,20(sp)
        self.ptr.cast().as_non_null_ptr()
10005958:	414c                	lw	a1,4(a0)
1000595a:	cc2e                	sw	a1,24(sp)
        unsafe {
            // use drop for [T]
            // use a raw slice to refer to the elements of the vector as weakest necessary type;
            // could avoid questions of validity in certain cases
            ptr::drop_in_place(ptr::slice_from_raw_parts_mut(self.as_mut_ptr(), self.len))
1000595c:	4508                	lw	a0,8(a0)
1000595e:	c62a                	sw	a0,12(sp)
10005960:	ce2a                	sw	a0,28(sp)
10005962:	4501                	li	a0,0
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10005964:	c82a                	sw	a0,16(sp)
10005966:	a009                	j	10005968 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
10005968:	45b2                	lw	a1,12(sp)
1000596a:	4542                	lw	a0,16(sp)
1000596c:	00b50763          	beq	a0,a1,1000597a <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
10005970:	a009                	j	10005972 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
10005972:	4542                	lw	a0,16(sp)
10005974:	0505                	addi	a0,a0,1
10005976:	c82a                	sw	a0,16(sp)
10005978:	bfc5                	j	10005968 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
        }
        // RawVec handles deallocation
    }
1000597a:	6105                	addi	sp,sp,32
1000597c:	8082                	ret

1000597e <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
1000597e:	1141                	addi	sp,sp,-16
10005980:	c606                	sw	ra,12(sp)
10005982:	c42a                	sw	a0,8(sp)
10005984:	4605                	li	a2,1
        unsafe { self.inner.deallocate(T::LAYOUT) }
10005986:	85b2                	mv	a1,a2
10005988:	00000097          	auipc	ra,0x0
1000598c:	c6e080e7          	jalr	-914(ra) # 100055f6 <alloc::raw_vec::RawVecInner<A>::deallocate>
    }
10005990:	40b2                	lw	ra,12(sp)
10005992:	0141                	addi	sp,sp,16
10005994:	8082                	ret

10005996 <freertos_rust::task::TaskPriority::to_freertos>:
    fn to_freertos(&self) -> FreeRtosUBaseType {
10005996:	1141                	addi	sp,sp,-16
10005998:	c62a                	sw	a0,12(sp)
        self.0 as FreeRtosUBaseType
1000599a:	00054503          	lbu	a0,0(a0)
    }
1000599e:	0141                	addi	sp,sp,16
100059a0:	8082                	ret

100059a2 <freertos_rust::task::TaskBuilder::name>:
    pub fn name(&mut self, name: &str) -> &mut Self {
100059a2:	1101                	addi	sp,sp,-32
100059a4:	ce06                	sw	ra,28(sp)
100059a6:	c02a                	sw	a0,0(sp)
100059a8:	c82a                	sw	a0,16(sp)
100059aa:	ca2e                	sw	a1,20(sp)
100059ac:	cc32                	sw	a2,24(sp)
        self.task_name = name.into();
100059ae:	1000a6b7          	lui	a3,0x1000a
100059b2:	31868693          	addi	a3,a3,792 # 1000a318 <.Lanon.020bddc9f1e9bf5e26381305f2840689.30>
100059b6:	0048                	addi	a0,sp,4
100059b8:	00000097          	auipc	ra,0x0
100059bc:	a3e080e7          	jalr	-1474(ra) # 100053f6 <<T as core::convert::Into<U>>::into>
100059c0:	4502                	lw	a0,0(sp)
100059c2:	00000097          	auipc	ra,0x0
100059c6:	47a080e7          	jalr	1146(ra) # 10005e3c <core::ptr::drop_in_place<alloc::string::String>>
100059ca:	4502                	lw	a0,0(sp)
100059cc:	45b2                	lw	a1,12(sp)
100059ce:	c50c                	sw	a1,8(a0)
100059d0:	45a2                	lw	a1,8(sp)
100059d2:	c14c                	sw	a1,4(a0)
100059d4:	4592                	lw	a1,4(sp)
100059d6:	c10c                	sw	a1,0(a0)
    }
100059d8:	40f2                	lw	ra,28(sp)
100059da:	6105                	addi	sp,sp,32
100059dc:	8082                	ret

100059de <freertos_rust::task::Task::new>:
    pub fn new() -> TaskBuilder {
100059de:	1101                	addi	sp,sp,-32
100059e0:	ce06                	sw	ra,28(sp)
100059e2:	c62a                	sw	a0,12(sp)
            task_name: "rust_task".into(),
100059e4:	1000a5b7          	lui	a1,0x1000a
100059e8:	32858593          	addi	a1,a1,808 # 1000a328 <.Lanon.020bddc9f1e9bf5e26381305f2840689.31>
100059ec:	1000a6b7          	lui	a3,0x1000a
100059f0:	33468693          	addi	a3,a3,820 # 1000a334 <.Lanon.020bddc9f1e9bf5e26381305f2840689.32>
100059f4:	0808                	addi	a0,sp,16
100059f6:	4625                	li	a2,9
100059f8:	00000097          	auipc	ra,0x0
100059fc:	9fe080e7          	jalr	-1538(ra) # 100053f6 <<T as core::convert::Into<U>>::into>
10005a00:	45b2                	lw	a1,12(sp)
        TaskBuilder {
10005a02:	4562                	lw	a0,24(sp)
10005a04:	c588                	sw	a0,8(a1)
10005a06:	4552                	lw	a0,20(sp)
10005a08:	c1c8                	sw	a0,4(a1)
10005a0a:	4542                	lw	a0,16(sp)
10005a0c:	c188                	sw	a0,0(a1)
10005a0e:	40000513          	li	a0,1024
10005a12:	00a59623          	sh	a0,12(a1)
10005a16:	4505                	li	a0,1
10005a18:	00a58723          	sb	a0,14(a1)
    }
10005a1c:	40f2                	lw	ra,28(sp)
10005a1e:	6105                	addi	sp,sp,32
10005a20:	8082                	ret

10005a22 <freertos_rust::task::Task::spawn_inner>:
    unsafe fn spawn_inner<'a>(
10005a22:	7119                	addi	sp,sp,-128
10005a24:	de86                	sw	ra,124(sp)
10005a26:	cc3e                	sw	a5,24(sp)
10005a28:	ce3a                	sw	a4,28(sp)
10005a2a:	ca36                	sw	a3,20(sp)
10005a2c:	c632                	sw	a2,12(sp)
10005a2e:	c42e                	sw	a1,8(sp)
10005a30:	c22a                	sw	a0,4(sp)
10005a32:	030103a3          	sb	a6,39(sp)
10005a36:	da2e                	sw	a1,52(sp)
10005a38:	dc32                	sw	a2,56(sp)
10005a3a:	de36                	sw	a3,60(sp)
10005a3c:	c0ba                	sw	a4,64(sp)
10005a3e:	04f11323          	sh	a5,70(sp)
10005a42:	daae                	sw	a1,116(sp)
10005a44:	dcb2                	sw	a2,120(sp)
10005a46:	4521                	li	a0,8
10005a48:	4591                	li	a1,4
10005a4a:	00000097          	auipc	ra,0x0
10005a4e:	a14080e7          	jalr	-1516(ra) # 1000545e <alloc::alloc::exchange_malloc>
10005a52:	45a2                	lw	a1,8(sp)
10005a54:	4632                	lw	a2,12(sp)
10005a56:	4772                	lw	a4,28(sp)
10005a58:	46d2                	lw	a3,20(sp)
10005a5a:	c10c                	sw	a1,0(a0)
10005a5c:	c150                	sw	a2,4(a0)
        let f = Box::new(f);
10005a5e:	d42a                	sw	a0,40(sp)
        let param_ptr = &*f as *const _ as *mut _;
10005a60:	5522                	lw	a0,40(sp)
10005a62:	c82a                	sw	a0,16(sp)
10005a64:	c4aa                	sw	a0,72(sp)
10005a66:	d2b6                	sw	a3,100(sp)
10005a68:	d4ba                	sw	a4,104(sp)
            let name = name.as_bytes();
10005a6a:	c6b6                	sw	a3,76(sp)
10005a6c:	c8ba                	sw	a4,80(sp)
            let name_len = name.len();
10005a6e:	caba                	sw	a4,84(sp)
10005a70:	4501                	li	a0,0
            let mut task_handle = core::ptr::null();
10005a72:	d62a                	sw	a0,44(sp)
10005a74:	d6b6                	sw	a3,108(sp)
10005a76:	d8ba                	sw	a4,112(sp)
10005a78:	02710513          	addi	a0,sp,39
                priority.to_freertos(),
10005a7c:	00000097          	auipc	ra,0x0
10005a80:	f1a080e7          	jalr	-230(ra) # 10005996 <freertos_rust::task::TaskPriority::to_freertos>
10005a84:	45c2                	lw	a1,16(sp)
10005a86:	4652                	lw	a2,20(sp)
10005a88:	4762                	lw	a4,24(sp)
10005a8a:	87aa                	mv	a5,a0
10005a8c:	4572                	lw	a0,28(sp)
            let ret = freertos_rs_spawn_task(
10005a8e:	0ff57693          	zext.b	a3,a0
10005a92:	10006537          	lui	a0,0x10006
10005a96:	afa50513          	addi	a0,a0,-1286 # 10005afa <freertos_rust::task::Task::spawn_inner::thread_start>
10005a9a:	02c10813          	addi	a6,sp,44
10005a9e:	fffff097          	auipc	ra,0xfffff
10005aa2:	122080e7          	jalr	290(ra) # 10004bc0 <freertos_rs_spawn_task>
10005aa6:	ccaa                	sw	a0,88(sp)
            (ret == 0, task_handle)
10005aa8:	00153613          	seqz	a2,a0
10005aac:	55b2                	lw	a1,44(sp)
10005aae:	d02e                	sw	a1,32(sp)
        let (success, task_handle) = {
10005ab0:	04c10fa3          	sb	a2,95(sp)
10005ab4:	d0ae                	sw	a1,96(sp)
        if success {
10005ab6:	c11d                	beqz	a0,10005adc <freertos_rust::task::Task::spawn_inner+0xba>
10005ab8:	a009                	j	10005aba <freertos_rust::task::Task::spawn_inner+0x98>
10005aba:	4592                	lw	a1,4(sp)
10005abc:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
10005abe:	02a109a3          	sb	a0,51(sp)
10005ac2:	03314503          	lbu	a0,51(sp)
10005ac6:	00a580a3          	sb	a0,1(a1)
10005aca:	4505                	li	a0,1
10005acc:	00a58023          	sb	a0,0(a1)
10005ad0:	1028                	addi	a0,sp,40
    }
10005ad2:	00000097          	auipc	ra,0x0
10005ad6:	348080e7          	jalr	840(ra) # 10005e1a <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>
10005ada:	a829                	j	10005af4 <freertos_rust::task::Task::spawn_inner+0xd2>
            mem::forget(f);
10005adc:	5522                	lw	a0,40(sp)
10005ade:	00000097          	auipc	ra,0x0
10005ae2:	2e0080e7          	jalr	736(ra) # 10005dbe <core::mem::forget>
10005ae6:	5502                	lw	a0,32(sp)
10005ae8:	4592                	lw	a1,4(sp)
        Ok(Task { task_handle })
10005aea:	c1c8                	sw	a0,4(a1)
10005aec:	4501                	li	a0,0
10005aee:	00a58023          	sb	a0,0(a1)
    }
10005af2:	a009                	j	10005af4 <freertos_rust::task::Task::spawn_inner+0xd2>
10005af4:	50f6                	lw	ra,124(sp)
10005af6:	6109                	addi	sp,sp,128
10005af8:	8082                	ret

10005afa <freertos_rust::task::Task::spawn_inner::thread_start>:
        extern "C" fn thread_start(main: *mut c_void) -> *mut c_void {
10005afa:	1101                	addi	sp,sp,-32
10005afc:	ce06                	sw	ra,28(sp)
10005afe:	ca2a                	sw	a0,20(sp)
                    let b = Box::from_raw(main as *mut Box<dyn FnOnce(Task)>);
10005b00:	00000097          	auipc	ra,0x0
10005b04:	448080e7          	jalr	1096(ra) # 10005f48 <alloc::boxed::Box<T>::from_raw>
10005b08:	c62a                	sw	a0,12(sp)
10005b0a:	cc2a                	sw	a0,24(sp)
                        task_handle: freertos_rs_get_current_task(),
10005b0c:	fffff097          	auipc	ra,0xfffff
10005b10:	188080e7          	jalr	392(ra) # 10004c94 <freertos_rs_get_current_task>
10005b14:	85aa                	mv	a1,a0
10005b16:	4532                	lw	a0,12(sp)
                    b(Task {
10005b18:	00000097          	auipc	ra,0x0
10005b1c:	540080e7          	jalr	1344(ra) # 10006058 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10005b20:	4501                	li	a0,0
10005b22:	c82a                	sw	a0,16(sp)
                freertos_rs_delete_task(0 as *const _);
10005b24:	fffff097          	auipc	ra,0xfffff
10005b28:	152080e7          	jalr	338(ra) # 10004c76 <freertos_rs_delete_task>
10005b2c:	4542                	lw	a0,16(sp)
        }
10005b2e:	40f2                	lw	ra,28(sp)
10005b30:	6105                	addi	sp,sp,32
10005b32:	8082                	ret

10005b34 <freertos_rust::task::FreeRtosUtils::start_scheduler>:
            freertos_rs_invoke_configASSERT();
        }
    }
    pub fn start_scheduler() -> ! {
        unsafe {
            freertos_rs_vTaskStartScheduler();
10005b34:	fffff097          	auipc	ra,0xfffff
10005b38:	038080e7          	jalr	56(ra) # 10004b6c <freertos_rs_vTaskStartScheduler>

10005b3c <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005b3c:	7135                	addi	sp,sp,-160
10005b3e:	cf06                	sw	ra,156(sp)
10005b40:	ca3a                	sw	a4,20(sp)
10005b42:	cc36                	sw	a3,24(sp)
10005b44:	ce32                	sw	a2,28(sp)
10005b46:	d02e                	sw	a1,32(sp)
10005b48:	d22a                	sw	a0,36(sp)
10005b4a:	daaa                	sw	a0,116(sp)
10005b4c:	dcae                	sw	a1,120(sp)
10005b4e:	deb2                	sw	a2,124(sp)
10005b50:	c136                	sw	a3,128(sp)
10005b52:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005b54:	1000a537          	lui	a0,0x1000a
10005b58:	37050513          	addi	a0,a0,880 # 1000a370 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
10005b5c:	c52a                	sw	a0,136(sp)
10005b5e:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10005b60:	e32d                	bnez	a4,10005bc2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10005b62:	a009                	j	10005b64 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10005b64:	4562                	lw	a0,24(sp)
10005b66:	4585                	li	a1,1
10005b68:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10005b6c:	d62a                	sw	a0,44(sp)
10005b6e:	02b14603          	lbu	a2,43(sp)
10005b72:	02c109a3          	sb	a2,51(sp)
            return intrinsics::ctpop(self);
10005b76:	00155613          	srli	a2,a0,0x1
10005b7a:	555556b7          	lui	a3,0x55555
10005b7e:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10005b82:	8e75                	and	a2,a2,a3
10005b84:	40c50633          	sub	a2,a0,a2
10005b88:	33333537          	lui	a0,0x33333
10005b8c:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
10005b90:	00d67533          	and	a0,a2,a3
10005b94:	8209                	srli	a2,a2,0x2
10005b96:	8e75                	and	a2,a2,a3
10005b98:	9532                	add	a0,a0,a2
10005b9a:	00455613          	srli	a2,a0,0x4
10005b9e:	9532                	add	a0,a0,a2
10005ba0:	0f0f1637          	lui	a2,0xf0f1
10005ba4:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10005ba8:	8d71                	and	a0,a0,a2
10005baa:	01010637          	lui	a2,0x1010
10005bae:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10005bb2:	02c50533          	mul	a0,a0,a2
10005bb6:	8161                	srli	a0,a0,0x18
10005bb8:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10005bba:	4566                	lw	a0,88(sp)
10005bbc:	06b50563          	beq	a0,a1,10005c26 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10005bc0:	a8bd                	j	10005c3e <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10005bc2:	4562                	lw	a0,24(sp)
10005bc4:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10005bc6:	0015b593          	seqz	a1,a1
10005bca:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10005bce:	d62a                	sw	a0,44(sp)
10005bd0:	02b14583          	lbu	a1,43(sp)
10005bd4:	02b109a3          	sb	a1,51(sp)
10005bd8:	00155593          	srli	a1,a0,0x1
10005bdc:	55555637          	lui	a2,0x55555
10005be0:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005be4:	8df1                	and	a1,a1,a2
10005be6:	40b505b3          	sub	a1,a0,a1
10005bea:	33333537          	lui	a0,0x33333
10005bee:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005bf2:	00c5f533          	and	a0,a1,a2
10005bf6:	8189                	srli	a1,a1,0x2
10005bf8:	8df1                	and	a1,a1,a2
10005bfa:	952e                	add	a0,a0,a1
10005bfc:	00455593          	srli	a1,a0,0x4
10005c00:	952e                	add	a0,a0,a1
10005c02:	0f0f15b7          	lui	a1,0xf0f1
10005c06:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10005c0a:	8d6d                	and	a0,a0,a1
10005c0c:	010105b7          	lui	a1,0x1010
10005c10:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10005c14:	02b50533          	mul	a0,a0,a1
10005c18:	8161                	srli	a0,a0,0x18
10005c1a:	ccaa                	sw	a0,88(sp)
10005c1c:	4566                	lw	a0,88(sp)
10005c1e:	4585                	li	a1,1
10005c20:	04b50f63          	beq	a0,a1,10005c7e <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
10005c24:	a829                	j	10005c3e <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10005c26:	4562                	lw	a0,24(sp)
10005c28:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005c2a:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10005c2c:	157d                	addi	a0,a0,-1
10005c2e:	caaa                	sw	a0,84(sp)
10005c30:	4546                	lw	a0,80(sp)
10005c32:	45d6                	lw	a1,84(sp)
10005c34:	8d6d                	and	a0,a0,a1
10005c36:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10005c38:	4536                	lw	a0,76(sp)
10005c3a:	cd1d                	beqz	a0,10005c78 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
10005c3c:	a83d                	j	10005c7a <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
10005c3e:	1000a537          	lui	a0,0x1000a
10005c42:	37050513          	addi	a0,a0,880 # 1000a370 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
10005c46:	da2a                	sw	a0,52(sp)
10005c48:	4505                	li	a0,1
10005c4a:	dc2a                	sw	a0,56(sp)
10005c4c:	10009537          	lui	a0,0x10009
10005c50:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10005c54:	26c50513          	addi	a0,a0,620
10005c58:	4148                	lw	a0,4(a0)
10005c5a:	c2ae                	sw	a1,68(sp)
10005c5c:	c4aa                	sw	a0,72(sp)
10005c5e:	4511                	li	a0,4
10005c60:	de2a                	sw	a0,60(sp)
10005c62:	4501                	li	a0,0
10005c64:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10005c66:	1000a5b7          	lui	a1,0x1000a
10005c6a:	3f058593          	addi	a1,a1,1008 # 1000a3f0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
10005c6e:	1848                	addi	a0,sp,52
10005c70:	00001097          	auipc	ra,0x1
10005c74:	fd0080e7          	jalr	-48(ra) # 10006c40 <core::panicking::panic_fmt>
10005c78:	a011                	j	10005c7c <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10005c7a:	a035                	j	10005ca6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10005c7c:	a035                	j	10005ca8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10005c7e:	4562                	lw	a0,24(sp)
10005c80:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005c82:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10005c84:	157d                	addi	a0,a0,-1
10005c86:	caaa                	sw	a0,84(sp)
10005c88:	4546                	lw	a0,80(sp)
10005c8a:	45d6                	lw	a1,84(sp)
10005c8c:	8d6d                	and	a0,a0,a1
10005c8e:	c6aa                	sw	a0,76(sp)
10005c90:	4536                	lw	a0,76(sp)
10005c92:	f565                	bnez	a0,10005c7a <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10005c94:	a009                	j	10005c96 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10005c96:	03314503          	lbu	a0,51(sp)
10005c9a:	8905                	andi	a0,a0,1
10005c9c:	f165                	bnez	a0,10005c7c <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10005c9e:	a009                	j	10005ca0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10005ca0:	4546                	lw	a0,80(sp)
10005ca2:	e119                	bnez	a0,10005ca8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10005ca4:	a009                	j	10005ca6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10005ca6:	a0ed                	j	10005d90 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10005ca8:	4562                	lw	a0,24(sp)
10005caa:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
10005cac:	c92e                	sw	a1,144(sp)
10005cae:	02b14583          	lbu	a1,43(sp)
10005cb2:	c82e                	sw	a1,16(sp)
10005cb4:	08b10ba3          	sb	a1,151(sp)
10005cb8:	00155593          	srli	a1,a0,0x1
10005cbc:	55555637          	lui	a2,0x55555
10005cc0:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005cc4:	8df1                	and	a1,a1,a2
10005cc6:	40b505b3          	sub	a1,a0,a1
10005cca:	33333537          	lui	a0,0x33333
10005cce:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005cd2:	00c5f533          	and	a0,a1,a2
10005cd6:	8189                	srli	a1,a1,0x2
10005cd8:	8df1                	and	a1,a1,a2
10005cda:	952e                	add	a0,a0,a1
10005cdc:	00455593          	srli	a1,a0,0x4
10005ce0:	952e                	add	a0,a0,a1
10005ce2:	0f0f15b7          	lui	a1,0xf0f1
10005ce6:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10005cea:	8d6d                	and	a0,a0,a1
10005cec:	010105b7          	lui	a1,0x1010
10005cf0:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10005cf4:	02b50533          	mul	a0,a0,a1
10005cf8:	8161                	srli	a0,a0,0x18
10005cfa:	cd2a                	sw	a0,152(sp)
10005cfc:	456a                	lw	a0,152(sp)
10005cfe:	4585                	li	a1,1
        if !align.is_power_of_two() {
10005d00:	00b51a63          	bne	a0,a1,10005d14 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10005d04:	a009                	j	10005d06 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10005d06:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005d08:	85aa                	mv	a1,a0
10005d0a:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
10005d0c:	45d6                	lw	a1,84(sp)
10005d0e:	8d6d                	and	a0,a0,a1
10005d10:	cd1d                	beqz	a0,10005d4e <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10005d12:	a091                	j	10005d56 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10005d14:	1000a537          	lui	a0,0x1000a
10005d18:	37050513          	addi	a0,a0,880 # 1000a370 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
10005d1c:	ceaa                	sw	a0,92(sp)
10005d1e:	4505                	li	a0,1
10005d20:	d0aa                	sw	a0,96(sp)
10005d22:	10009537          	lui	a0,0x10009
10005d26:	26c52583          	lw	a1,620(a0) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10005d2a:	26c50513          	addi	a0,a0,620
10005d2e:	4148                	lw	a0,4(a0)
10005d30:	d6ae                	sw	a1,108(sp)
10005d32:	d8aa                	sw	a0,112(sp)
10005d34:	4511                	li	a0,4
10005d36:	d2aa                	sw	a0,100(sp)
10005d38:	4501                	li	a0,0
10005d3a:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10005d3c:	1000a5b7          	lui	a1,0x1000a
10005d40:	3f058593          	addi	a1,a1,1008 # 1000a3f0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
10005d44:	08e8                	addi	a0,sp,92
10005d46:	00001097          	auipc	ra,0x1
10005d4a:	efa080e7          	jalr	-262(ra) # 10006c40 <core::panicking::panic_fmt>
10005d4e:	4542                	lw	a0,16(sp)
10005d50:	8905                	andi	a0,a0,1
10005d52:	e511                	bnez	a0,10005d5e <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10005d54:	a011                	j	10005d58 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10005d56:	a029                	j	10005d60 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10005d58:	4532                	lw	a0,12(sp)
10005d5a:	e501                	bnez	a0,10005d62 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10005d5c:	a011                	j	10005d60 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10005d5e:	a011                	j	10005d62 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10005d60:	a805                	j	10005d90 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10005d62:	46d2                	lw	a3,20(sp)
10005d64:	4672                	lw	a2,28(sp)
10005d66:	5582                	lw	a1,32(sp)
10005d68:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10005d6a:	fffff097          	auipc	ra,0xfffff
10005d6e:	60e080e7          	jalr	1550(ra) # 10005378 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10005d72:	ed01                	bnez	a0,10005d8a <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10005d74:	a009                	j	10005d76 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005d76:	1000a537          	lui	a0,0x1000a
10005d7a:	40050513          	addi	a0,a0,1024 # 1000a400 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.11>
10005d7e:	11b00593          	li	a1,283
10005d82:	00001097          	auipc	ra,0x1
10005d86:	f6a080e7          	jalr	-150(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10005d8a:	40fa                	lw	ra,156(sp)
10005d8c:	610d                	addi	sp,sp,160
10005d8e:	8082                	ret
10005d90:	b7dd                	j	10005d76 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10005d92 <core::fmt::Arguments::new_v1>:
    pub const fn new_v1<const P: usize, const A: usize>(
10005d92:	1141                	addi	sp,sp,-16
10005d94:	c22e                	sw	a1,4(sp)
10005d96:	85aa                	mv	a1,a0
10005d98:	4512                	lw	a0,4(sp)
10005d9a:	c42a                	sw	a0,8(sp)
10005d9c:	c632                	sw	a2,12(sp)
        Arguments { pieces, fmt: None, args }
10005d9e:	c188                	sw	a0,0(a1)
10005da0:	4505                	li	a0,1
10005da2:	c1c8                	sw	a0,4(a1)
10005da4:	100096b7          	lui	a3,0x10009
10005da8:	26c6a703          	lw	a4,620(a3) # 1000926c <.Lanon.316445ad640185183fda10fe3239fa4d.2+0x16>
10005dac:	26c68693          	addi	a3,a3,620
10005db0:	42d4                	lw	a3,4(a3)
10005db2:	c998                	sw	a4,16(a1)
10005db4:	c9d4                	sw	a3,20(a1)
10005db6:	c590                	sw	a2,8(a1)
10005db8:	c5c8                	sw	a0,12(a1)
    }
10005dba:	0141                	addi	sp,sp,16
10005dbc:	8082                	ret

10005dbe <core::mem::forget>:
/// [ub]: ../../reference/behavior-considered-undefined.html
#[inline]
#[rustc_const_stable(feature = "const_forget", since = "1.46.0")]
#[stable(feature = "rust1", since = "1.0.0")]
#[cfg_attr(not(test), rustc_diagnostic_item = "mem_forget")]
pub const fn forget<T>(t: T) {
10005dbe:	1141                	addi	sp,sp,-16
10005dc0:	c62a                	sw	a0,12(sp)
    let _ = ManuallyDrop::new(t);
}
10005dc2:	0141                	addi	sp,sp,16
10005dc4:	8082                	ret

10005dc6 <core::num::<impl usize>::unchecked_mul::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005dc6:	1141                	addi	sp,sp,-16
10005dc8:	c42a                	sw	a0,8(sp)
10005dca:	c62e                	sw	a1,12(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005dcc:	02b53533          	mulhu	a0,a0,a1
                ) => !lhs.overflowing_mul(rhs).1,
10005dd0:	e501                	bnez	a0,10005dd8 <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
10005dd2:	a009                	j	10005dd4 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
            }
10005dd4:	0141                	addi	sp,sp,16
10005dd6:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005dd8:	1000a537          	lui	a0,0x1000a
10005ddc:	51b50513          	addi	a0,a0,1307 # 1000a51b <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.13>
10005de0:	0ba00593          	li	a1,186
10005de4:	00001097          	auipc	ra,0x1
10005de8:	f08080e7          	jalr	-248(ra) # 10006cec <core::panicking::panic_nounwind>

10005dec <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>:
10005dec:	1101                	addi	sp,sp,-32
10005dee:	ce06                	sw	ra,28(sp)
10005df0:	c62a                	sw	a0,12(sp)
10005df2:	cc2a                	sw	a0,24(sp)
10005df4:	410c                	lw	a1,0(a0)
10005df6:	c82e                	sw	a1,16(sp)
10005df8:	4148                	lw	a0,4(a0)
10005dfa:	4108                	lw	a0,0(a0)
10005dfc:	ca2a                	sw	a0,20(sp)
10005dfe:	c511                	beqz	a0,10005e0a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
10005e00:	a009                	j	10005e02 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x16>
10005e02:	45d2                	lw	a1,20(sp)
10005e04:	4542                	lw	a0,16(sp)
10005e06:	9582                	jalr	a1
10005e08:	a009                	j	10005e0a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
10005e0a:	4532                	lw	a0,12(sp)
10005e0c:	00000097          	auipc	ra,0x0
10005e10:	15a080e7          	jalr	346(ra) # 10005f66 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005e14:	40f2                	lw	ra,28(sp)
10005e16:	6105                	addi	sp,sp,32
10005e18:	8082                	ret

10005e1a <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>:
10005e1a:	1141                	addi	sp,sp,-16
10005e1c:	c606                	sw	ra,12(sp)
10005e1e:	c22a                	sw	a0,4(sp)
10005e20:	c42a                	sw	a0,8(sp)
10005e22:	4108                	lw	a0,0(a0)
10005e24:	00000097          	auipc	ra,0x0
10005e28:	fc8080e7          	jalr	-56(ra) # 10005dec <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>
10005e2c:	4512                	lw	a0,4(sp)
10005e2e:	00000097          	auipc	ra,0x0
10005e32:	19e080e7          	jalr	414(ra) # 10005fcc <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005e36:	40b2                	lw	ra,12(sp)
10005e38:	0141                	addi	sp,sp,16
10005e3a:	8082                	ret

10005e3c <core::ptr::drop_in_place<alloc::string::String>>:
10005e3c:	1141                	addi	sp,sp,-16
10005e3e:	c606                	sw	ra,12(sp)
10005e40:	c42a                	sw	a0,8(sp)
10005e42:	00000097          	auipc	ra,0x0
10005e46:	00e080e7          	jalr	14(ra) # 10005e50 <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
10005e4a:	40b2                	lw	ra,12(sp)
10005e4c:	0141                	addi	sp,sp,16
10005e4e:	8082                	ret

10005e50 <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
10005e50:	1141                	addi	sp,sp,-16
10005e52:	c606                	sw	ra,12(sp)
10005e54:	c22a                	sw	a0,4(sp)
10005e56:	c42a                	sw	a0,8(sp)
10005e58:	00000097          	auipc	ra,0x0
10005e5c:	afc080e7          	jalr	-1284(ra) # 10005954 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
10005e60:	4512                	lw	a0,4(sp)
10005e62:	00000097          	auipc	ra,0x0
10005e66:	00e080e7          	jalr	14(ra) # 10005e70 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
10005e6a:	40b2                	lw	ra,12(sp)
10005e6c:	0141                	addi	sp,sp,16
10005e6e:	8082                	ret

10005e70 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
10005e70:	1141                	addi	sp,sp,-16
10005e72:	c606                	sw	ra,12(sp)
10005e74:	c42a                	sw	a0,8(sp)
10005e76:	00000097          	auipc	ra,0x0
10005e7a:	b08080e7          	jalr	-1272(ra) # 1000597e <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
10005e7e:	40b2                	lw	ra,12(sp)
10005e80:	0141                	addi	sp,sp,16
10005e82:	8082                	ret

10005e84 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005e84:	1141                	addi	sp,sp,-16
10005e86:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10005e88:	ed01                	bnez	a0,10005ea0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10005e8a:	a009                	j	10005e8c <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005e8c:	1000a537          	lui	a0,0x1000a
10005e90:	5d550513          	addi	a0,a0,1493 # 1000a5d5 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.14>
10005e94:	0d200593          	li	a1,210
10005e98:	00001097          	auipc	ra,0x1
10005e9c:	e54080e7          	jalr	-428(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10005ea0:	0141                	addi	sp,sp,16
10005ea2:	8082                	ret

10005ea4 <core::hint::assert_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005ea4:	1141                	addi	sp,sp,-16
10005ea6:	00a107a3          	sb	a0,15(sp)
            (cond: bool = cond) => cond,
10005eaa:	ed01                	bnez	a0,10005ec2 <core::hint::assert_unchecked::precondition_check+0x1e>
10005eac:	a009                	j	10005eae <core::hint::assert_unchecked::precondition_check+0xa>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005eae:	1000a537          	lui	a0,0x1000a
10005eb2:	6a750513          	addi	a0,a0,1703 # 1000a6a7 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.17>
10005eb6:	0dd00593          	li	a1,221
10005eba:	00001097          	auipc	ra,0x1
10005ebe:	e32080e7          	jalr	-462(ra) # 10006cec <core::panicking::panic_nounwind>
            }
10005ec2:	0141                	addi	sp,sp,16
10005ec4:	8082                	ret

10005ec6 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
    }

    #[cfg(not(no_global_oom_handling))]
    impl<T: Copy> ConvertVec for T {
        #[inline]
        fn to_vec<A: Allocator>(s: &[Self], alloc: A) -> Vec<Self, A> {
10005ec6:	7139                	addi	sp,sp,-64
10005ec8:	de06                	sw	ra,60(sp)
10005eca:	c032                	sw	a2,0(sp)
10005ecc:	c42e                	sw	a1,8(sp)
10005ece:	862a                	mv	a2,a0
10005ed0:	4502                	lw	a0,0(sp)
10005ed2:	c232                	sw	a2,4(sp)
10005ed4:	ce2e                	sw	a1,28(sp)
10005ed6:	d02a                	sw	a0,32(sp)
            let mut v = Vec::with_capacity_in(s.len(), alloc);
10005ed8:	d42a                	sw	a0,40(sp)
            inner: RawVecInner::with_capacity_in(capacity, alloc, T::LAYOUT),
10005eda:	1000a6b7          	lui	a3,0x1000a
10005ede:	7f468693          	addi	a3,a3,2036 # 1000a7f4 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.26>
10005ee2:	4605                	li	a2,1
10005ee4:	85b2                	mv	a1,a2
10005ee6:	00000097          	auipc	ra,0x0
10005eea:	95e080e7          	jalr	-1698(ra) # 10005844 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
10005eee:	862a                	mv	a2,a0
10005ef0:	852e                	mv	a0,a1
10005ef2:	45a2                	lw	a1,8(sp)
        Vec { buf: RawVec::with_capacity_in(capacity, alloc), len: 0 }
10005ef4:	c832                	sw	a2,16(sp)
10005ef6:	ca2a                	sw	a0,20(sp)
10005ef8:	4501                	li	a0,0
10005efa:	cc2a                	sw	a0,24(sp)
    #[rustc_never_returns_null_ptr]
    #[rustc_as_ptr]
    #[inline(always)]
    #[must_use]
    pub const fn as_ptr(&self) -> *const T {
        self as *const [T] as *const T
10005efc:	d62e                	sw	a1,44(sp)
10005efe:	0808                	addi	a0,sp,16
            // SAFETY:
            // allocated above with the capacity of `s`, and initialize to `s.len()` in
            // ptr::copy_to_non_overlapping below.
            unsafe {
                s.as_ptr().copy_to_nonoverlapping(v.as_mut_ptr(), s.len());
10005f00:	d82a                	sw	a0,48(sp)
        self.ptr.cast().as_non_null_ptr()
10005f02:	4552                	lw	a0,20(sp)
10005f04:	c62a                	sw	a0,12(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005f06:	da2a                	sw	a0,52(sp)
            if ::core::ub_checks::$kind() {
10005f08:	a009                	j	10005f0a <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
10005f0a:	4702                	lw	a4,0(sp)
10005f0c:	45b2                	lw	a1,12(sp)
10005f0e:	4522                	lw	a0,8(sp)
10005f10:	4685                	li	a3,1
                precondition_check($($arg,)*);
10005f12:	8636                	mv	a2,a3
10005f14:	00000097          	auipc	ra,0x0
10005f18:	c28080e7          	jalr	-984(ra) # 10005b3c <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
10005f1c:	a009                	j	10005f1e <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
10005f1e:	4602                	lw	a2,0(sp)
10005f20:	45a2                	lw	a1,8(sp)
10005f22:	4532                	lw	a0,12(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10005f24:	00003097          	auipc	ra,0x3
10005f28:	e1a080e7          	jalr	-486(ra) # 10008d3e <memcpy>
10005f2c:	4592                	lw	a1,4(sp)
10005f2e:	4502                	lw	a0,0(sp)
10005f30:	0810                	addi	a2,sp,16
                v.set_len(s.len());
10005f32:	dc32                	sw	a2,56(sp)
        self.len = new_len;
10005f34:	cc2a                	sw	a0,24(sp)
            }
            v
10005f36:	4562                	lw	a0,24(sp)
10005f38:	c588                	sw	a0,8(a1)
10005f3a:	4552                	lw	a0,20(sp)
10005f3c:	c1c8                	sw	a0,4(a1)
10005f3e:	4542                	lw	a0,16(sp)
10005f40:	c188                	sw	a0,0(a1)
        }
10005f42:	50f2                	lw	ra,60(sp)
10005f44:	6121                	addi	sp,sp,64
10005f46:	8082                	ret

10005f48 <alloc::boxed::Box<T>::from_raw>:
    ///
    /// [memory layout]: self#memory-layout
    #[stable(feature = "box_raw", since = "1.4.0")]
    #[inline]
    #[must_use = "call `drop(Box::from_raw(ptr))` if you intend to drop the `Box`"]
    pub unsafe fn from_raw(raw: *mut T) -> Self {
10005f48:	1141                	addi	sp,sp,-16
10005f4a:	c606                	sw	ra,12(sp)
10005f4c:	c02a                	sw	a0,0(sp)
10005f4e:	c22a                	sw	a0,4(sp)
10005f50:	a009                	j	10005f52 <alloc::boxed::Box<T>::from_raw+0xa>
10005f52:	4502                	lw	a0,0(sp)
                precondition_check($($arg,)*);
10005f54:	00000097          	auipc	ra,0x0
10005f58:	f30080e7          	jalr	-208(ra) # 10005e84 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10005f5c:	a009                	j	10005f5e <alloc::boxed::Box<T>::from_raw+0x16>
10005f5e:	4502                	lw	a0,0(sp)
        unsafe { Self::from_raw_in(raw, Global) }
    }
10005f60:	40b2                	lw	ra,12(sp)
10005f62:	0141                	addi	sp,sp,16
10005f64:	8082                	ret

10005f66 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T: ?Sized, A: Allocator> Drop for Box<T, A> {
    #[inline]
    fn drop(&mut self) {
10005f66:	715d                	addi	sp,sp,-80
10005f68:	c686                	sw	ra,76(sp)
10005f6a:	c42a                	sw	a0,8(sp)
10005f6c:	d02a                	sw	a0,32(sp)
        // the T in the Box is dropped by the compiler before the destructor is run

        let ptr = self.0;
10005f6e:	410c                	lw	a1,0(a0)
10005f70:	c62e                	sw	a1,12(sp)
10005f72:	4148                	lw	a0,4(a0)
10005f74:	d22e                	sw	a1,36(sp)
10005f76:	d42a                	sw	a0,40(sp)

        unsafe {
            let layout = Layout::for_value_raw(ptr.as_ptr());
10005f78:	d62e                	sw	a1,44(sp)
10005f7a:	d82a                	sw	a0,48(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn size_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::size_of_val(val) }
10005f7c:	414c                	lw	a1,4(a0)
10005f7e:	da2e                	sw	a1,52(sp)
10005f80:	55d2                	lw	a1,52(sp)
10005f82:	c82e                	sw	a1,16(sp)
10005f84:	dc2e                	sw	a1,56(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn align_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::min_align_of_val(val) }
10005f86:	4508                	lw	a0,8(a0)
10005f88:	de2a                	sw	a0,60(sp)
10005f8a:	5572                	lw	a0,60(sp)
10005f8c:	ca2a                	sw	a0,20(sp)
10005f8e:	c0aa                	sw	a0,64(sp)
10005f90:	a009                	j	10005f92 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
10005f92:	45d2                	lw	a1,20(sp)
10005f94:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10005f96:	fffff097          	auipc	ra,0xfffff
10005f9a:	31c080e7          	jalr	796(ra) # 100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005f9e:	a009                	j	10005fa0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
10005fa0:	4542                	lw	a0,16(sp)
10005fa2:	45d2                	lw	a1,20(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005fa4:	ce2a                	sw	a0,28(sp)
10005fa6:	cc2e                	sw	a1,24(sp)
10005fa8:	082c                	addi	a1,sp,24
            if layout.size() != 0 {
10005faa:	c2ae                	sw	a1,68(sp)
10005fac:	e509                	bnez	a0,10005fb6 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
10005fae:	a009                	j	10005fb0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
                self.1.deallocate(From::from(ptr.cast()), layout);
            }
        }
    }
10005fb0:	40b6                	lw	ra,76(sp)
10005fb2:	6161                	addi	sp,sp,80
10005fb4:	8082                	ret
10005fb6:	45b2                	lw	a1,12(sp)
10005fb8:	4522                	lw	a0,8(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10005fba:	0521                	addi	a0,a0,8
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
10005fbc:	c4ae                	sw	a1,72(sp)
10005fbe:	4662                	lw	a2,24(sp)
10005fc0:	46f2                	lw	a3,28(sp)
10005fc2:	00000097          	auipc	ra,0x0
10005fc6:	91a080e7          	jalr	-1766(ra) # 100058dc <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10005fca:	b7dd                	j	10005fb0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

10005fcc <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
10005fcc:	7139                	addi	sp,sp,-64
10005fce:	de06                	sw	ra,60(sp)
10005fd0:	c02a                	sw	a0,0(sp)
10005fd2:	cc2a                	sw	a0,24(sp)
        let ptr = self.0;
10005fd4:	4108                	lw	a0,0(a0)
10005fd6:	c22a                	sw	a0,4(sp)
10005fd8:	ce2a                	sw	a0,28(sp)
            let layout = Layout::for_value_raw(ptr.as_ptr());
10005fda:	d02a                	sw	a0,32(sp)
10005fdc:	4521                	li	a0,8
    unsafe { intrinsics::size_of_val(val) }
10005fde:	d22a                	sw	a0,36(sp)
10005fe0:	5512                	lw	a0,36(sp)
10005fe2:	c42a                	sw	a0,8(sp)
10005fe4:	d42a                	sw	a0,40(sp)
10005fe6:	4511                	li	a0,4
    unsafe { intrinsics::min_align_of_val(val) }
10005fe8:	d62a                	sw	a0,44(sp)
10005fea:	5532                	lw	a0,44(sp)
10005fec:	c62a                	sw	a0,12(sp)
10005fee:	d82a                	sw	a0,48(sp)
            if ::core::ub_checks::$kind() {
10005ff0:	a009                	j	10005ff2 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
10005ff2:	45b2                	lw	a1,12(sp)
10005ff4:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10005ff6:	fffff097          	auipc	ra,0xfffff
10005ffa:	2bc080e7          	jalr	700(ra) # 100052b2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005ffe:	a009                	j	10006000 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
10006000:	4522                	lw	a0,8(sp)
10006002:	45b2                	lw	a1,12(sp)
10006004:	ca2a                	sw	a0,20(sp)
10006006:	c82e                	sw	a1,16(sp)
10006008:	080c                	addi	a1,sp,16
            if layout.size() != 0 {
1000600a:	da2e                	sw	a1,52(sp)
1000600c:	e509                	bnez	a0,10006016 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
1000600e:	a009                	j	10006010 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
    }
10006010:	50f2                	lw	ra,60(sp)
10006012:	6121                	addi	sp,sp,64
10006014:	8082                	ret
10006016:	4592                	lw	a1,4(sp)
10006018:	4502                	lw	a0,0(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
1000601a:	0511                	addi	a0,a0,4
1000601c:	dc2e                	sw	a1,56(sp)
1000601e:	4642                	lw	a2,16(sp)
10006020:	46d2                	lw	a3,20(sp)
10006022:	00000097          	auipc	ra,0x0
10006026:	8ba080e7          	jalr	-1862(ra) # 100058dc <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
1000602a:	b7dd                	j	10006010 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

1000602c <<alloc::string::String as core::convert::From<&str>>::from>:
impl From<&str> for String {
    /// Converts a `&str` into a [`String`].
    ///
    /// The result is allocated on the heap.
    #[inline]
    fn from(s: &str) -> String {
1000602c:	7179                	addi	sp,sp,-48
1000602e:	d606                	sw	ra,44(sp)
10006030:	c42a                	sw	a0,8(sp)
10006032:	cc2e                	sw	a1,24(sp)
10006034:	ce32                	sw	a2,28(sp)
10006036:	d22e                	sw	a1,36(sp)
10006038:	d432                	sw	a2,40(sp)
1000603a:	0068                	addi	a0,sp,12
        T::to_vec(s, alloc)
1000603c:	00000097          	auipc	ra,0x0
10006040:	e8a080e7          	jalr	-374(ra) # 10005ec6 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10006044:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10006046:	4552                	lw	a0,20(sp)
10006048:	c588                	sw	a0,8(a1)
1000604a:	4542                	lw	a0,16(sp)
1000604c:	c1c8                	sw	a0,4(a1)
1000604e:	4532                	lw	a0,12(sp)
10006050:	c188                	sw	a0,0(a1)
        s.to_owned()
    }
10006052:	50b2                	lw	ra,44(sp)
10006054:	6145                	addi	sp,sp,48
10006056:	8082                	ret

10006058 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:

#[stable(feature = "boxed_closure_impls", since = "1.35.0")]
impl<Args: Tuple, F: FnOnce<Args> + ?Sized, A: Allocator> FnOnce<Args> for Box<F, A> {
    type Output = <F as FnOnce<Args>>::Output;

    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006058:	1141                	addi	sp,sp,-16
1000605a:	c606                	sw	ra,12(sp)
1000605c:	c02e                	sw	a1,0(sp)
1000605e:	c42a                	sw	a0,8(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006060:	c22a                	sw	a0,4(sp)
10006062:	4592                	lw	a1,4(sp)
10006064:	4188                	lw	a0,0(a1)
10006066:	41cc                	lw	a1,4(a1)
10006068:	4602                	lw	a2,0(sp)
1000606a:	00000097          	auipc	ra,0x0
1000606e:	018080e7          	jalr	24(ra) # 10006082 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10006072:	0048                	addi	a0,sp,4
10006074:	00000097          	auipc	ra,0x0
10006078:	f58080e7          	jalr	-168(ra) # 10005fcc <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
1000607c:	40b2                	lw	ra,12(sp)
1000607e:	0141                	addi	sp,sp,16
10006080:	8082                	ret

10006082 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006082:	1101                	addi	sp,sp,-32
10006084:	ce06                	sw	ra,28(sp)
10006086:	c432                	sw	a2,8(sp)
10006088:	ca2a                	sw	a0,20(sp)
1000608a:	cc2e                	sw	a1,24(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
1000608c:	c62a                	sw	a0,12(sp)
1000608e:	c82e                	sw	a1,16(sp)
10006090:	4532                	lw	a0,12(sp)
10006092:	45c2                	lw	a1,16(sp)
10006094:	45d0                	lw	a2,12(a1)
10006096:	45a2                	lw	a1,8(sp)
10006098:	9602                	jalr	a2
1000609a:	0068                	addi	a0,sp,12
1000609c:	00000097          	auipc	ra,0x0
100060a0:	eca080e7          	jalr	-310(ra) # 10005f66 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
100060a4:	40f2                	lw	ra,28(sp)
100060a6:	6105                	addi	sp,sp,32
100060a8:	8082                	ret

100060aa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
*/

pub struct FreeRtosAllocator;

unsafe impl GlobalAlloc for FreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
100060aa:	1101                	addi	sp,sp,-32
100060ac:	ce06                	sw	ra,28(sp)
100060ae:	c62e                	sw	a1,12(sp)
100060b0:	c832                	sw	a2,16(sp)
100060b2:	ca2a                	sw	a0,20(sp)
100060b4:	0068                	addi	a0,sp,12
        let res = freertos_rs_pvPortMalloc(layout.size() as u32);
100060b6:	fffff097          	auipc	ra,0xfffff
100060ba:	22a080e7          	jalr	554(ra) # 100052e0 <core::alloc::layout::Layout::size>
100060be:	fffff097          	auipc	ra,0xfffff
100060c2:	ac4080e7          	jalr	-1340(ra) # 10004b82 <freertos_rs_pvPortMalloc>
100060c6:	cc2a                	sw	a0,24(sp)
        return res as *mut u8;
    }
100060c8:	40f2                	lw	ra,28(sp)
100060ca:	6105                	addi	sp,sp,32
100060cc:	8082                	ret

100060ce <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
100060ce:	1101                	addi	sp,sp,-32
100060d0:	ce06                	sw	ra,28(sp)
100060d2:	c42e                	sw	a1,8(sp)
100060d4:	85aa                	mv	a1,a0
100060d6:	4522                	lw	a0,8(sp)
100060d8:	c62e                	sw	a1,12(sp)
100060da:	c82a                	sw	a0,16(sp)
100060dc:	ca32                	sw	a2,20(sp)
100060de:	cc36                	sw	a3,24(sp)
        freertos_rs_vPortFree(ptr as FreeRtosVoidPtr)
100060e0:	fffff097          	auipc	ra,0xfffff
100060e4:	ac2080e7          	jalr	-1342(ra) # 10004ba2 <freertos_rs_vPortFree>
    }
100060e8:	40f2                	lw	ra,28(sp)
100060ea:	6105                	addi	sp,sp,32
100060ec:	8082                	ret

100060ee <<&T as core::fmt::Debug>::fmt>:
macro_rules! fmt_refs {
    ($($tr:ident),*) => {
        $(
        #[stable(feature = "rust1", since = "1.0.0")]
        impl<T: ?Sized + $tr> $tr for &T {
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
100060ee:	1141                	addi	sp,sp,-16
100060f0:	c606                	sw	ra,12(sp)
100060f2:	862e                	mv	a2,a1
100060f4:	85aa                	mv	a1,a0
100060f6:	c22e                	sw	a1,4(sp)
100060f8:	c432                	sw	a2,8(sp)
100060fa:	4188                	lw	a0,0(a1)
100060fc:	41cc                	lw	a1,4(a1)
100060fe:	00002097          	auipc	ra,0x2
10006102:	a38080e7          	jalr	-1480(ra) # 10007b36 <<str as core::fmt::Debug>::fmt>
10006106:	40b2                	lw	ra,12(sp)
10006108:	0141                	addi	sp,sp,16
1000610a:	8082                	ret

1000610c <<&T as core::fmt::Debug>::fmt>:
1000610c:	1141                	addi	sp,sp,-16
1000610e:	c606                	sw	ra,12(sp)
10006110:	c22a                	sw	a0,4(sp)
10006112:	c42e                	sw	a1,8(sp)
10006114:	4108                	lw	a0,0(a0)
10006116:	00000097          	auipc	ra,0x0
1000611a:	00e080e7          	jalr	14(ra) # 10006124 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
1000611e:	40b2                	lw	ra,12(sp)
10006120:	0141                	addi	sp,sp,16
10006122:	8082                	ret

10006124 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10006124:	1101                	addi	sp,sp,-32
10006126:	ce06                	sw	ra,28(sp)
10006128:	c42e                	sw	a1,8(sp)
1000612a:	c62a                	sw	a0,12(sp)
1000612c:	ca2a                	sw	a0,20(sp)
1000612e:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10006130:	0145c503          	lbu	a0,20(a1)
10006134:	8941                	andi	a0,a0,16
10006136:	e909                	bnez	a0,10006148 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10006138:	a009                	j	1000613a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
1000613a:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
1000613c:	01454503          	lbu	a0,20(a0)
10006140:	02057513          	andi	a0,a0,32
10006144:	c919                	beqz	a0,1000615a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10006146:	a01d                	j	1000616c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10006148:	45a2                	lw	a1,8(sp)
1000614a:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
1000614c:	00002097          	auipc	ra,0x2
10006150:	4e6080e7          	jalr	1254(ra) # 10008632 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10006154:	00a109a3          	sb	a0,19(sp)
10006158:	a025                	j	10006180 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
1000615a:	45a2                	lw	a1,8(sp)
1000615c:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
1000615e:	00002097          	auipc	ra,0x2
10006162:	5a0080e7          	jalr	1440(ra) # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006166:	00a109a3          	sb	a0,19(sp)
1000616a:	a811                	j	1000617e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
1000616c:	45a2                	lw	a1,8(sp)
1000616e:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10006170:	00002097          	auipc	ra,0x2
10006174:	528080e7          	jalr	1320(ra) # 10008698 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10006178:	00a109a3          	sb	a0,19(sp)
1000617c:	a009                	j	1000617e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
1000617e:	a009                	j	10006180 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
10006180:	01314503          	lbu	a0,19(sp)
10006184:	40f2                	lw	ra,28(sp)
10006186:	6105                	addi	sp,sp,32
10006188:	8082                	ret

1000618a <core::fmt::Write::write_fmt>:
1000618a:	1141                	addi	sp,sp,-16
1000618c:	c606                	sw	ra,12(sp)
1000618e:	c422                	sw	s0,8(sp)
10006190:	0800                	addi	s0,sp,16
10006192:	862e                	mv	a2,a1
10006194:	1000b5b7          	lui	a1,0x1000b
10006198:	80c58593          	addi	a1,a1,-2036 # 1000a80c <.Lanon.b44582d197ea574d8712d3415ff70331.6>
1000619c:	40b2                	lw	ra,12(sp)
1000619e:	4422                	lw	s0,8(sp)
100061a0:	0141                	addi	sp,sp,16
100061a2:	00001317          	auipc	t1,0x1
100061a6:	0a430067          	jr	164(t1) # 10007246 <core::fmt::write>

100061aa <core::ptr::drop_in_place<alloc::string::String>>:
100061aa:	1141                	addi	sp,sp,-16
100061ac:	c606                	sw	ra,12(sp)
100061ae:	c422                	sw	s0,8(sp)
100061b0:	0800                	addi	s0,sp,16
100061b2:	410c                	lw	a1,0(a0)
100061b4:	c991                	beqz	a1,100061c8 <core::ptr::drop_in_place<alloc::string::String>+0x1e>
100061b6:	4148                	lw	a0,4(a0)
100061b8:	4605                	li	a2,1
100061ba:	40b2                	lw	ra,12(sp)
100061bc:	4422                	lw	s0,8(sp)
100061be:	0141                	addi	sp,sp,16
100061c0:	ffffa317          	auipc	t1,0xffffa
100061c4:	0e830067          	jr	232(t1) # 100002a8 <__rust_dealloc>
100061c8:	40b2                	lw	ra,12(sp)
100061ca:	4422                	lw	s0,8(sp)
100061cc:	0141                	addi	sp,sp,16
100061ce:	8082                	ret

100061d0 <<core::fmt::Error as core::fmt::Debug>::fmt>:
100061d0:	1141                	addi	sp,sp,-16
100061d2:	c606                	sw	ra,12(sp)
100061d4:	c422                	sw	s0,8(sp)
100061d6:	0800                	addi	s0,sp,16
100061d8:	1000b6b7          	lui	a3,0x1000b
100061dc:	80468693          	addi	a3,a3,-2044 # 1000a804 <.Lanon.b44582d197ea574d8712d3415ff70331.1>
100061e0:	4615                	li	a2,5
100061e2:	852e                	mv	a0,a1
100061e4:	85b6                	mv	a1,a3
100061e6:	40b2                	lw	ra,12(sp)
100061e8:	4422                	lw	s0,8(sp)
100061ea:	0141                	addi	sp,sp,16
100061ec:	00001317          	auipc	t1,0x1
100061f0:	61a30067          	jr	1562(t1) # 10007806 <core::fmt::Formatter::write_str>

100061f4 <alloc::raw_vec::capacity_overflow>:
100061f4:	1101                	addi	sp,sp,-32
100061f6:	ce06                	sw	ra,28(sp)
100061f8:	cc22                	sw	s0,24(sp)
100061fa:	1000                	addi	s0,sp,32
100061fc:	85aa                	mv	a1,a0
100061fe:	1000b537          	lui	a0,0x1000b
10006202:	83850513          	addi	a0,a0,-1992 # 1000a838 <.Lanon.b44582d197ea574d8712d3415ff70331.8>
10006206:	4605                	li	a2,1
10006208:	fe042823          	sw	zero,-16(s0)
1000620c:	4691                	li	a3,4
1000620e:	fea42023          	sw	a0,-32(s0)
10006212:	fec42223          	sw	a2,-28(s0)
10006216:	fed42423          	sw	a3,-24(s0)
1000621a:	fe042623          	sw	zero,-20(s0)
1000621e:	fe040513          	addi	a0,s0,-32
10006222:	00001097          	auipc	ra,0x1
10006226:	a1e080e7          	jalr	-1506(ra) # 10006c40 <core::panicking::panic_fmt>

1000622a <alloc::raw_vec::RawVec<T,A>::grow_one>:
1000622a:	7179                	addi	sp,sp,-48
1000622c:	d606                	sw	ra,44(sp)
1000622e:	d422                	sw	s0,40(sp)
10006230:	d226                	sw	s1,36(sp)
10006232:	d04a                	sw	s2,32(sp)
10006234:	ce4e                	sw	s3,28(sp)
10006236:	1800                	addi	s0,sp,48
10006238:	89aa                	mv	s3,a0
1000623a:	4108                	lw	a0,0(a0)
1000623c:	00151493          	slli	s1,a0,0x1
10006240:	4621                	li	a2,8
10006242:	892e                	mv	s2,a1
10006244:	00966363          	bltu	a2,s1,1000624a <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
10006248:	44a1                	li	s1,8
1000624a:	0404c663          	bltz	s1,10006296 <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
1000624e:	c901                	beqz	a0,1000625e <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
10006250:	0049a583          	lw	a1,4(s3)
10006254:	feb42023          	sw	a1,-32(s0)
10006258:	fea42423          	sw	a0,-24(s0)
1000625c:	4505                	li	a0,1
1000625e:	fea42223          	sw	a0,-28(s0)
10006262:	fd440513          	addi	a0,s0,-44
10006266:	4585                	li	a1,1
10006268:	fe040693          	addi	a3,s0,-32
1000626c:	8626                	mv	a2,s1
1000626e:	00000097          	auipc	ra,0x0
10006272:	0ee080e7          	jalr	238(ra) # 1000635c <alloc::raw_vec::finish_grow>
10006276:	fd442503          	lw	a0,-44(s0)
1000627a:	e505                	bnez	a0,100062a2 <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
1000627c:	fd842503          	lw	a0,-40(s0)
10006280:	0099a023          	sw	s1,0(s3)
10006284:	00a9a223          	sw	a0,4(s3)
10006288:	50b2                	lw	ra,44(sp)
1000628a:	5422                	lw	s0,40(sp)
1000628c:	5492                	lw	s1,36(sp)
1000628e:	5902                	lw	s2,32(sp)
10006290:	49f2                	lw	s3,28(sp)
10006292:	6145                	addi	sp,sp,48
10006294:	8082                	ret
10006296:	4501                	li	a0,0
10006298:	864a                	mv	a2,s2
1000629a:	00000097          	auipc	ra,0x0
1000629e:	140080e7          	jalr	320(ra) # 100063da <alloc::raw_vec::handle_error>
100062a2:	fd842503          	lw	a0,-40(s0)
100062a6:	fdc42583          	lw	a1,-36(s0)
100062aa:	864a                	mv	a2,s2
100062ac:	00000097          	auipc	ra,0x0
100062b0:	12e080e7          	jalr	302(ra) # 100063da <alloc::raw_vec::handle_error>

100062b4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
100062b4:	7179                	addi	sp,sp,-48
100062b6:	d606                	sw	ra,44(sp)
100062b8:	d422                	sw	s0,40(sp)
100062ba:	d226                	sw	s1,36(sp)
100062bc:	d04a                	sw	s2,32(sp)
100062be:	1800                	addi	s0,sp,48
100062c0:	00c584b3          	add	s1,a1,a2
100062c4:	06b4e763          	bltu	s1,a1,10006332 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
100062c8:	892a                	mv	s2,a0
100062ca:	4108                	lw	a0,0(a0)
100062cc:	00151593          	slli	a1,a0,0x1
100062d0:	0495fa63          	bgeu	a1,s1,10006324 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
100062d4:	45a1                	li	a1,8
100062d6:	0495fb63          	bgeu	a1,s1,1000632c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
100062da:	0404cc63          	bltz	s1,10006332 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
100062de:	c901                	beqz	a0,100062ee <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
100062e0:	00492583          	lw	a1,4(s2)
100062e4:	feb42223          	sw	a1,-28(s0)
100062e8:	fea42623          	sw	a0,-20(s0)
100062ec:	4505                	li	a0,1
100062ee:	fea42423          	sw	a0,-24(s0)
100062f2:	fd840513          	addi	a0,s0,-40
100062f6:	4585                	li	a1,1
100062f8:	fe440693          	addi	a3,s0,-28
100062fc:	8626                	mv	a2,s1
100062fe:	00000097          	auipc	ra,0x0
10006302:	05e080e7          	jalr	94(ra) # 1000635c <alloc::raw_vec::finish_grow>
10006306:	fd842503          	lw	a0,-40(s0)
1000630a:	ed0d                	bnez	a0,10006344 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
1000630c:	fdc42503          	lw	a0,-36(s0)
10006310:	00992023          	sw	s1,0(s2)
10006314:	00a92223          	sw	a0,4(s2)
10006318:	50b2                	lw	ra,44(sp)
1000631a:	5422                	lw	s0,40(sp)
1000631c:	5492                	lw	s1,36(sp)
1000631e:	5902                	lw	s2,32(sp)
10006320:	6145                	addi	sp,sp,48
10006322:	8082                	ret
10006324:	84ae                	mv	s1,a1
10006326:	45a1                	li	a1,8
10006328:	fa95e9e3          	bltu	a1,s1,100062da <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
1000632c:	44a1                	li	s1,8
1000632e:	fa04d8e3          	bgez	s1,100062de <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
10006332:	4501                	li	a0,0
10006334:	1000b637          	lui	a2,0x1000b
10006338:	85c60613          	addi	a2,a2,-1956 # 1000a85c <.Lanon.b44582d197ea574d8712d3415ff70331.10>
1000633c:	00000097          	auipc	ra,0x0
10006340:	09e080e7          	jalr	158(ra) # 100063da <alloc::raw_vec::handle_error>
10006344:	fdc42503          	lw	a0,-36(s0)
10006348:	fe042583          	lw	a1,-32(s0)
1000634c:	1000b637          	lui	a2,0x1000b
10006350:	85c60613          	addi	a2,a2,-1956 # 1000a85c <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10006354:	00000097          	auipc	ra,0x0
10006358:	086080e7          	jalr	134(ra) # 100063da <alloc::raw_vec::handle_error>

1000635c <alloc::raw_vec::finish_grow>:
1000635c:	1101                	addi	sp,sp,-32
1000635e:	ce06                	sw	ra,28(sp)
10006360:	cc22                	sw	s0,24(sp)
10006362:	ca26                	sw	s1,20(sp)
10006364:	c84a                	sw	s2,16(sp)
10006366:	c64e                	sw	s3,12(sp)
10006368:	1000                	addi	s0,sp,32
1000636a:	892a                	mv	s2,a0
1000636c:	04064763          	bltz	a2,100063ba <alloc::raw_vec::finish_grow+0x5e>
10006370:	84b2                	mv	s1,a2
10006372:	89ae                	mv	s3,a1
10006374:	42c8                	lw	a0,4(a3)
10006376:	c10d                	beqz	a0,10006398 <alloc::raw_vec::finish_grow+0x3c>
10006378:	468c                	lw	a1,8(a3)
1000637a:	cd99                	beqz	a1,10006398 <alloc::raw_vec::finish_grow+0x3c>
1000637c:	4288                	lw	a0,0(a3)
1000637e:	864e                	mv	a2,s3
10006380:	86a6                	mv	a3,s1
10006382:	ffffa097          	auipc	ra,0xffffa
10006386:	f62080e7          	jalr	-158(ra) # 100002e4 <__rust_realloc>
1000638a:	c11d                	beqz	a0,100063b0 <alloc::raw_vec::finish_grow+0x54>
1000638c:	4581                	li	a1,0
1000638e:	00a92223          	sw	a0,4(s2)
10006392:	00992423          	sw	s1,8(s2)
10006396:	a02d                	j	100063c0 <alloc::raw_vec::finish_grow+0x64>
10006398:	cc8d                	beqz	s1,100063d2 <alloc::raw_vec::finish_grow+0x76>
1000639a:	1000c537          	lui	a0,0x1000c
1000639e:	48954003          	lbu	zero,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
100063a2:	8526                	mv	a0,s1
100063a4:	85ce                	mv	a1,s3
100063a6:	ffffa097          	auipc	ra,0xffffa
100063aa:	ed6080e7          	jalr	-298(ra) # 1000027c <__rust_alloc>
100063ae:	fd79                	bnez	a0,1000638c <alloc::raw_vec::finish_grow+0x30>
100063b0:	01392223          	sw	s3,4(s2)
100063b4:	00992423          	sw	s1,8(s2)
100063b8:	a019                	j	100063be <alloc::raw_vec::finish_grow+0x62>
100063ba:	00092223          	sw	zero,4(s2)
100063be:	4585                	li	a1,1
100063c0:	00b92023          	sw	a1,0(s2)
100063c4:	40f2                	lw	ra,28(sp)
100063c6:	4462                	lw	s0,24(sp)
100063c8:	44d2                	lw	s1,20(sp)
100063ca:	4942                	lw	s2,16(sp)
100063cc:	49b2                	lw	s3,12(sp)
100063ce:	6105                	addi	sp,sp,32
100063d0:	8082                	ret
100063d2:	854e                	mv	a0,s3
100063d4:	fa099ce3          	bnez	s3,1000638c <alloc::raw_vec::finish_grow+0x30>
100063d8:	bfe1                	j	100063b0 <alloc::raw_vec::finish_grow+0x54>

100063da <alloc::raw_vec::handle_error>:
100063da:	1141                	addi	sp,sp,-16
100063dc:	c606                	sw	ra,12(sp)
100063de:	c422                	sw	s0,8(sp)
100063e0:	0800                	addi	s0,sp,16
100063e2:	e511                	bnez	a0,100063ee <alloc::raw_vec::handle_error+0x14>
100063e4:	8532                	mv	a0,a2
100063e6:	00000097          	auipc	ra,0x0
100063ea:	e0e080e7          	jalr	-498(ra) # 100061f4 <alloc::raw_vec::capacity_overflow>
100063ee:	00000097          	auipc	ra,0x0
100063f2:	008080e7          	jalr	8(ra) # 100063f6 <alloc::alloc::handle_alloc_error>

100063f6 <alloc::alloc::handle_alloc_error>:
100063f6:	1141                	addi	sp,sp,-16
100063f8:	c606                	sw	ra,12(sp)
100063fa:	c422                	sw	s0,8(sp)
100063fc:	0800                	addi	s0,sp,16
100063fe:	862a                	mv	a2,a0
10006400:	852e                	mv	a0,a1
10006402:	85b2                	mv	a1,a2
10006404:	ffffb097          	auipc	ra,0xffffb
10006408:	74c080e7          	jalr	1868(ra) # 10001b50 <__rust_alloc_error_handler>

1000640c <__rdl_oom>:
1000640c:	7179                	addi	sp,sp,-48
1000640e:	d606                	sw	ra,44(sp)
10006410:	d422                	sw	s0,40(sp)
10006412:	1800                	addi	s0,sp,48
10006414:	1000c5b7          	lui	a1,0x1000c
10006418:	4885c583          	lbu	a1,1160(a1) # 1000c488 <__rust_alloc_error_handler_should_panic>
1000641c:	fca42a23          	sw	a0,-44(s0)
10006420:	fd440513          	addi	a0,s0,-44
10006424:	e5b1                	bnez	a1,10006470 <__rdl_oom+0x64>
10006426:	100085b7          	lui	a1,0x10008
1000642a:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000642e:	1000b637          	lui	a2,0x1000b
10006432:	8a860613          	addi	a2,a2,-1880 # 1000a8a8 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006436:	4689                	li	a3,2
10006438:	fe042423          	sw	zero,-24(s0)
1000643c:	ff040713          	addi	a4,s0,-16
10006440:	fea42823          	sw	a0,-16(s0)
10006444:	feb42a23          	sw	a1,-12(s0)
10006448:	4505                	li	a0,1
1000644a:	fcc42c23          	sw	a2,-40(s0)
1000644e:	fcd42e23          	sw	a3,-36(s0)
10006452:	fee42023          	sw	a4,-32(s0)
10006456:	fea42223          	sw	a0,-28(s0)
1000645a:	1000b637          	lui	a2,0x1000b
1000645e:	8b860613          	addi	a2,a2,-1864 # 1000a8b8 <.Lanon.b44582d197ea574d8712d3415ff70331.18>
10006462:	fd840513          	addi	a0,s0,-40
10006466:	4581                	li	a1,0
10006468:	00000097          	auipc	ra,0x0
1000646c:	7fa080e7          	jalr	2042(ra) # 10006c62 <core::panicking::panic_nounwind_fmt>
10006470:	100085b7          	lui	a1,0x10008
10006474:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006478:	1000b637          	lui	a2,0x1000b
1000647c:	8a860613          	addi	a2,a2,-1880 # 1000a8a8 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006480:	4689                	li	a3,2
10006482:	fe042423          	sw	zero,-24(s0)
10006486:	ff040713          	addi	a4,s0,-16
1000648a:	fea42823          	sw	a0,-16(s0)
1000648e:	feb42a23          	sw	a1,-12(s0)
10006492:	4505                	li	a0,1
10006494:	fcc42c23          	sw	a2,-40(s0)
10006498:	fcd42e23          	sw	a3,-36(s0)
1000649c:	fee42023          	sw	a4,-32(s0)
100064a0:	fea42223          	sw	a0,-28(s0)
100064a4:	1000b5b7          	lui	a1,0x1000b
100064a8:	8c858593          	addi	a1,a1,-1848 # 1000a8c8 <.Lanon.b44582d197ea574d8712d3415ff70331.19>
100064ac:	fd840513          	addi	a0,s0,-40
100064b0:	00000097          	auipc	ra,0x0
100064b4:	790080e7          	jalr	1936(ra) # 10006c40 <core::panicking::panic_fmt>

100064b8 <alloc::fmt::format::format_inner>:
100064b8:	7179                	addi	sp,sp,-48
100064ba:	d606                	sw	ra,44(sp)
100064bc:	d422                	sw	s0,40(sp)
100064be:	d226                	sw	s1,36(sp)
100064c0:	d04a                	sw	s2,32(sp)
100064c2:	ce4e                	sw	s3,28(sp)
100064c4:	cc52                	sw	s4,24(sp)
100064c6:	1800                	addi	s0,sp,48
100064c8:	89ae                	mv	s3,a1
100064ca:	41cc                	lw	a1,4(a1)
100064cc:	892a                	mv	s2,a0
100064ce:	c585                	beqz	a1,100064f6 <alloc::fmt::format::format_inner+0x3e>
100064d0:	4481                	li	s1,0
100064d2:	0009a503          	lw	a0,0(s3)
100064d6:	00450613          	addi	a2,a0,4
100064da:	4214                	lw	a3,0(a2)
100064dc:	15fd                	addi	a1,a1,-1
100064de:	94b6                	add	s1,s1,a3
100064e0:	0621                	addi	a2,a2,8
100064e2:	fde5                	bnez	a1,100064da <alloc::fmt::format::format_inner+0x22>
100064e4:	00c9a583          	lw	a1,12(s3)
100064e8:	c195                	beqz	a1,1000650c <alloc::fmt::format::format_inner+0x54>
100064ea:	45bd                	li	a1,15
100064ec:	0095e963          	bltu	a1,s1,100064fe <alloc::fmt::format::format_inner+0x46>
100064f0:	4148                	lw	a0,4(a0)
100064f2:	cd0d                	beqz	a0,1000652c <alloc::fmt::format::format_inner+0x74>
100064f4:	a029                	j	100064fe <alloc::fmt::format::format_inner+0x46>
100064f6:	00c9a503          	lw	a0,12(s3)
100064fa:	c90d                	beqz	a0,1000652c <alloc::fmt::format::format_inner+0x74>
100064fc:	4481                	li	s1,0
100064fe:	00902533          	sgtz	a0,s1
10006502:	40a00533          	neg	a0,a0
10006506:	8d65                	and	a0,a0,s1
10006508:	00151493          	slli	s1,a0,0x1
1000650c:	0804cc63          	bltz	s1,100065a4 <alloc::fmt::format::format_inner+0xec>
10006510:	cc99                	beqz	s1,1000652e <alloc::fmt::format::format_inner+0x76>
10006512:	1000c537          	lui	a0,0x1000c
10006516:	48954003          	lbu	zero,1161(a0) # 1000c489 <__rust_no_alloc_shim_is_unstable>
1000651a:	4585                	li	a1,1
1000651c:	4a05                	li	s4,1
1000651e:	8526                	mv	a0,s1
10006520:	ffffa097          	auipc	ra,0xffffa
10006524:	d5c080e7          	jalr	-676(ra) # 1000027c <__rust_alloc>
10006528:	e501                	bnez	a0,10006530 <alloc::fmt::format::format_inner+0x78>
1000652a:	a8b5                	j	100065a6 <alloc::fmt::format::format_inner+0xee>
1000652c:	4481                	li	s1,0
1000652e:	4505                	li	a0,1
10006530:	fc942c23          	sw	s1,-40(s0)
10006534:	fca42e23          	sw	a0,-36(s0)
10006538:	fe042023          	sw	zero,-32(s0)
1000653c:	1000b5b7          	lui	a1,0x1000b
10006540:	80c58593          	addi	a1,a1,-2036 # 1000a80c <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10006544:	fd840513          	addi	a0,s0,-40
10006548:	864e                	mv	a2,s3
1000654a:	00001097          	auipc	ra,0x1
1000654e:	cfc080e7          	jalr	-772(ra) # 10007246 <core::fmt::write>
10006552:	e50d                	bnez	a0,1000657c <alloc::fmt::format::format_inner+0xc4>
10006554:	fd842503          	lw	a0,-40(s0)
10006558:	fdc42583          	lw	a1,-36(s0)
1000655c:	fe042603          	lw	a2,-32(s0)
10006560:	00a92023          	sw	a0,0(s2)
10006564:	00b92223          	sw	a1,4(s2)
10006568:	00c92423          	sw	a2,8(s2)
1000656c:	50b2                	lw	ra,44(sp)
1000656e:	5422                	lw	s0,40(sp)
10006570:	5492                	lw	s1,36(sp)
10006572:	5902                	lw	s2,32(sp)
10006574:	49f2                	lw	s3,28(sp)
10006576:	4a62                	lw	s4,24(sp)
10006578:	6145                	addi	sp,sp,48
1000657a:	8082                	ret
1000657c:	1000b537          	lui	a0,0x1000b
10006580:	91450513          	addi	a0,a0,-1772 # 1000a914 <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10006584:	1000b6b7          	lui	a3,0x1000b
10006588:	90468693          	addi	a3,a3,-1788 # 1000a904 <.Lanon.b44582d197ea574d8712d3415ff70331.40>
1000658c:	1000b737          	lui	a4,0x1000b
10006590:	98470713          	addi	a4,a4,-1660 # 1000a984 <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10006594:	05600593          	li	a1,86
10006598:	fe740613          	addi	a2,s0,-25
1000659c:	00001097          	auipc	ra,0x1
100065a0:	822080e7          	jalr	-2014(ra) # 10006dbe <core::result::unwrap_failed>
100065a4:	4a01                	li	s4,0
100065a6:	1000b637          	lui	a2,0x1000b
100065aa:	8f460613          	addi	a2,a2,-1804 # 1000a8f4 <.Lanon.b44582d197ea574d8712d3415ff70331.25>
100065ae:	8552                	mv	a0,s4
100065b0:	85a6                	mv	a1,s1
100065b2:	00000097          	auipc	ra,0x0
100065b6:	e28080e7          	jalr	-472(ra) # 100063da <alloc::raw_vec::handle_error>

100065ba <<alloc::string::String as core::fmt::Write>::write_str>:
100065ba:	1101                	addi	sp,sp,-32
100065bc:	ce06                	sw	ra,28(sp)
100065be:	cc22                	sw	s0,24(sp)
100065c0:	ca26                	sw	s1,20(sp)
100065c2:	c84a                	sw	s2,16(sp)
100065c4:	c64e                	sw	s3,12(sp)
100065c6:	c452                	sw	s4,8(sp)
100065c8:	1000                	addi	s0,sp,32
100065ca:	8932                	mv	s2,a2
100065cc:	84aa                	mv	s1,a0
100065ce:	4108                	lw	a0,0(a0)
100065d0:	0084a983          	lw	s3,8(s1)
100065d4:	41350533          	sub	a0,a0,s3
100065d8:	02c56563          	bltu	a0,a2,10006602 <<alloc::string::String as core::fmt::Write>::write_str+0x48>
100065dc:	40c8                	lw	a0,4(s1)
100065de:	954e                	add	a0,a0,s3
100065e0:	864a                	mv	a2,s2
100065e2:	00002097          	auipc	ra,0x2
100065e6:	75c080e7          	jalr	1884(ra) # 10008d3e <memcpy>
100065ea:	994e                	add	s2,s2,s3
100065ec:	0124a423          	sw	s2,8(s1)
100065f0:	4501                	li	a0,0
100065f2:	40f2                	lw	ra,28(sp)
100065f4:	4462                	lw	s0,24(sp)
100065f6:	44d2                	lw	s1,20(sp)
100065f8:	4942                	lw	s2,16(sp)
100065fa:	49b2                	lw	s3,12(sp)
100065fc:	4a22                	lw	s4,8(sp)
100065fe:	6105                	addi	sp,sp,32
10006600:	8082                	ret
10006602:	8526                	mv	a0,s1
10006604:	8a2e                	mv	s4,a1
10006606:	85ce                	mv	a1,s3
10006608:	864a                	mv	a2,s2
1000660a:	00000097          	auipc	ra,0x0
1000660e:	caa080e7          	jalr	-854(ra) # 100062b4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10006612:	85d2                	mv	a1,s4
10006614:	0084a983          	lw	s3,8(s1)
10006618:	b7d1                	j	100065dc <<alloc::string::String as core::fmt::Write>::write_str+0x22>

1000661a <<alloc::string::String as core::fmt::Write>::write_char>:
1000661a:	1101                	addi	sp,sp,-32
1000661c:	ce06                	sw	ra,28(sp)
1000661e:	cc22                	sw	s0,24(sp)
10006620:	ca26                	sw	s1,20(sp)
10006622:	c84a                	sw	s2,16(sp)
10006624:	c64e                	sw	s3,12(sp)
10006626:	1000                	addi	s0,sp,32
10006628:	08000613          	li	a2,128
1000662c:	89aa                	mv	s3,a0
1000662e:	02c5fb63          	bgeu	a1,a2,10006664 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
10006632:	0009a503          	lw	a0,0(s3)
10006636:	0089a483          	lw	s1,8(s3)
1000663a:	00a49e63          	bne	s1,a0,10006656 <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
1000663e:	1000b637          	lui	a2,0x1000b
10006642:	99460613          	addi	a2,a2,-1644 # 1000a994 <.Lanon.b44582d197ea574d8712d3415ff70331.55>
10006646:	854e                	mv	a0,s3
10006648:	892e                	mv	s2,a1
1000664a:	85b2                	mv	a1,a2
1000664c:	00000097          	auipc	ra,0x0
10006650:	bde080e7          	jalr	-1058(ra) # 1000622a <alloc::raw_vec::RawVec<T,A>::grow_one>
10006654:	85ca                	mv	a1,s2
10006656:	0049a503          	lw	a0,4(s3)
1000665a:	9526                	add	a0,a0,s1
1000665c:	0485                	addi	s1,s1,1
1000665e:	00b50023          	sb	a1,0(a0)
10006662:	a05d                	j	10006708 <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10006664:	00b5d513          	srli	a0,a1,0xb
10006668:	fe042423          	sw	zero,-24(s0)
1000666c:	e919                	bnez	a0,10006682 <<alloc::string::String as core::fmt::Write>::write_char+0x68>
1000666e:	fe940513          	addi	a0,s0,-23
10006672:	0065d613          	srli	a2,a1,0x6
10006676:	0c066613          	ori	a2,a2,192
1000667a:	fec40423          	sb	a2,-24(s0)
1000667e:	4909                	li	s2,2
10006680:	a8a1                	j	100066d8 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10006682:	0105d513          	srli	a0,a1,0x10
10006686:	e115                	bnez	a0,100066aa <<alloc::string::String as core::fmt::Write>::write_char+0x90>
10006688:	fea40513          	addi	a0,s0,-22
1000668c:	00c5d613          	srli	a2,a1,0xc
10006690:	01459693          	slli	a3,a1,0x14
10006694:	0e066613          	ori	a2,a2,224
10006698:	82e9                	srli	a3,a3,0x1a
1000669a:	08068693          	addi	a3,a3,128
1000669e:	fec40423          	sb	a2,-24(s0)
100066a2:	fed404a3          	sb	a3,-23(s0)
100066a6:	490d                	li	s2,3
100066a8:	a805                	j	100066d8 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
100066aa:	feb40513          	addi	a0,s0,-21
100066ae:	0125d613          	srli	a2,a1,0x12
100066b2:	00e59693          	slli	a3,a1,0xe
100066b6:	01459713          	slli	a4,a1,0x14
100066ba:	0f066613          	ori	a2,a2,240
100066be:	82e9                	srli	a3,a3,0x1a
100066c0:	8369                	srli	a4,a4,0x1a
100066c2:	08068693          	addi	a3,a3,128
100066c6:	08070713          	addi	a4,a4,128
100066ca:	fec40423          	sb	a2,-24(s0)
100066ce:	fed404a3          	sb	a3,-23(s0)
100066d2:	fee40523          	sb	a4,-22(s0)
100066d6:	4911                	li	s2,4
100066d8:	0009a603          	lw	a2,0(s3)
100066dc:	0089a483          	lw	s1,8(s3)
100066e0:	03f5f593          	andi	a1,a1,63
100066e4:	08058593          	addi	a1,a1,128
100066e8:	8e05                	sub	a2,a2,s1
100066ea:	00b50023          	sb	a1,0(a0)
100066ee:	03266763          	bltu	a2,s2,1000671c <<alloc::string::String as core::fmt::Write>::write_char+0x102>
100066f2:	0049a503          	lw	a0,4(s3)
100066f6:	9526                	add	a0,a0,s1
100066f8:	fe840593          	addi	a1,s0,-24
100066fc:	864a                	mv	a2,s2
100066fe:	00002097          	auipc	ra,0x2
10006702:	640080e7          	jalr	1600(ra) # 10008d3e <memcpy>
10006706:	94ca                	add	s1,s1,s2
10006708:	0099a423          	sw	s1,8(s3)
1000670c:	4501                	li	a0,0
1000670e:	40f2                	lw	ra,28(sp)
10006710:	4462                	lw	s0,24(sp)
10006712:	44d2                	lw	s1,20(sp)
10006714:	4942                	lw	s2,16(sp)
10006716:	49b2                	lw	s3,12(sp)
10006718:	6105                	addi	sp,sp,32
1000671a:	8082                	ret
1000671c:	854e                	mv	a0,s3
1000671e:	85a6                	mv	a1,s1
10006720:	864a                	mv	a2,s2
10006722:	00000097          	auipc	ra,0x0
10006726:	b92080e7          	jalr	-1134(ra) # 100062b4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
1000672a:	0089a483          	lw	s1,8(s3)
1000672e:	b7d1                	j	100066f2 <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

10006730 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
10006730:	7135                	addi	sp,sp,-160
10006732:	cf06                	sw	ra,156(sp)
10006734:	cd22                	sw	s0,152(sp)
10006736:	cb26                	sw	s1,148(sp)
10006738:	c94a                	sw	s2,144(sp)
1000673a:	c74e                	sw	s3,140(sp)
1000673c:	1100                	addi	s0,sp,160
1000673e:	89ae                	mv	s3,a1
10006740:	49cc                	lw	a1,20(a1)
10006742:	0105f613          	andi	a2,a1,16
10006746:	892a                	mv	s2,a0
10006748:	ee19                	bnez	a2,10006766 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
1000674a:	0205f513          	andi	a0,a1,32
1000674e:	e921                	bnez	a0,1000679e <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
10006750:	00092503          	lw	a0,0(s2)
10006754:	4585                	li	a1,1
10006756:	4485                	li	s1,1
10006758:	864e                	mv	a2,s3
1000675a:	00002097          	auipc	ra,0x2
1000675e:	fc0080e7          	jalr	-64(ra) # 1000871a <core::fmt::num::imp::<impl u32>::_fmt>
10006762:	c959                	beqz	a0,100067f8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
10006764:	a28d                	j	100068c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006766:	4781                	li	a5,0
10006768:	00092503          	lw	a0,0(s2)
1000676c:	feb40593          	addi	a1,s0,-21
10006770:	4629                	li	a2,10
10006772:	a809                	j	10006784 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10006774:	05768693          	addi	a3,a3,87
10006778:	8111                	srli	a0,a0,0x4
1000677a:	00d58023          	sb	a3,0(a1)
1000677e:	0785                	addi	a5,a5,1
10006780:	15fd                	addi	a1,a1,-1
10006782:	c929                	beqz	a0,100067d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10006784:	00f57693          	andi	a3,a0,15
10006788:	fec6f6e3          	bgeu	a3,a2,10006774 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
1000678c:	03068693          	addi	a3,a3,48
10006790:	8111                	srli	a0,a0,0x4
10006792:	00d58023          	sb	a3,0(a1)
10006796:	0785                	addi	a5,a5,1
10006798:	15fd                	addi	a1,a1,-1
1000679a:	f56d                	bnez	a0,10006784 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
1000679c:	a825                	j	100067d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
1000679e:	4781                	li	a5,0
100067a0:	00092503          	lw	a0,0(s2)
100067a4:	feb40593          	addi	a1,s0,-21
100067a8:	4629                	li	a2,10
100067aa:	a809                	j	100067bc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100067ac:	03768693          	addi	a3,a3,55
100067b0:	8111                	srli	a0,a0,0x4
100067b2:	00d58023          	sb	a3,0(a1)
100067b6:	0785                	addi	a5,a5,1
100067b8:	15fd                	addi	a1,a1,-1
100067ba:	cd09                	beqz	a0,100067d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
100067bc:	00f57693          	andi	a3,a0,15
100067c0:	fec6f6e3          	bgeu	a3,a2,100067ac <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
100067c4:	03068693          	addi	a3,a3,48
100067c8:	8111                	srli	a0,a0,0x4
100067ca:	00d58023          	sb	a3,0(a1)
100067ce:	0785                	addi	a5,a5,1
100067d0:	15fd                	addi	a1,a1,-1
100067d2:	f56d                	bnez	a0,100067bc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100067d4:	f6c40513          	addi	a0,s0,-148
100067d8:	8d1d                	sub	a0,a0,a5
100067da:	08050713          	addi	a4,a0,128
100067de:	1000b637          	lui	a2,0x1000b
100067e2:	b5560613          	addi	a2,a2,-1195 # 1000ab55 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100067e6:	4585                	li	a1,1
100067e8:	4689                	li	a3,2
100067ea:	4485                	li	s1,1
100067ec:	854e                	mv	a0,s3
100067ee:	00001097          	auipc	ra,0x1
100067f2:	c0a080e7          	jalr	-1014(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
100067f6:	e961                	bnez	a0,100068c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100067f8:	0209a583          	lw	a1,32(s3)
100067fc:	01c9a503          	lw	a0,28(s3)
10006800:	45d4                	lw	a3,12(a1)
10006802:	1000b5b7          	lui	a1,0x1000b
10006806:	a6558593          	addi	a1,a1,-1435 # 1000aa65 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
1000680a:	4609                	li	a2,2
1000680c:	9682                	jalr	a3
1000680e:	c119                	beqz	a0,10006814 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
10006810:	4485                	li	s1,1
10006812:	a855                	j	100068c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006814:	0149a503          	lw	a0,20(s3)
10006818:	01057593          	andi	a1,a0,16
1000681c:	ed89                	bnez	a1,10006836 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
1000681e:	02057513          	andi	a0,a0,32
10006822:	e531                	bnez	a0,1000686e <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
10006824:	00492503          	lw	a0,4(s2)
10006828:	4585                	li	a1,1
1000682a:	864e                	mv	a2,s3
1000682c:	00002097          	auipc	ra,0x2
10006830:	eee080e7          	jalr	-274(ra) # 1000871a <core::fmt::num::imp::<impl u32>::_fmt>
10006834:	a841                	j	100068c4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
10006836:	4781                	li	a5,0
10006838:	00492503          	lw	a0,4(s2)
1000683c:	feb40593          	addi	a1,s0,-21
10006840:	4629                	li	a2,10
10006842:	a809                	j	10006854 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10006844:	05768693          	addi	a3,a3,87
10006848:	8111                	srli	a0,a0,0x4
1000684a:	00d58023          	sb	a3,0(a1)
1000684e:	0785                	addi	a5,a5,1
10006850:	15fd                	addi	a1,a1,-1
10006852:	c929                	beqz	a0,100068a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10006854:	00f57693          	andi	a3,a0,15
10006858:	fec6f6e3          	bgeu	a3,a2,10006844 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
1000685c:	03068693          	addi	a3,a3,48
10006860:	8111                	srli	a0,a0,0x4
10006862:	00d58023          	sb	a3,0(a1)
10006866:	0785                	addi	a5,a5,1
10006868:	15fd                	addi	a1,a1,-1
1000686a:	f56d                	bnez	a0,10006854 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
1000686c:	a825                	j	100068a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000686e:	4781                	li	a5,0
10006870:	00492503          	lw	a0,4(s2)
10006874:	feb40593          	addi	a1,s0,-21
10006878:	4629                	li	a2,10
1000687a:	a809                	j	1000688c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
1000687c:	03768693          	addi	a3,a3,55
10006880:	8111                	srli	a0,a0,0x4
10006882:	00d58023          	sb	a3,0(a1)
10006886:	0785                	addi	a5,a5,1
10006888:	15fd                	addi	a1,a1,-1
1000688a:	cd09                	beqz	a0,100068a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000688c:	00f57693          	andi	a3,a0,15
10006890:	fec6f6e3          	bgeu	a3,a2,1000687c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
10006894:	03068693          	addi	a3,a3,48
10006898:	8111                	srli	a0,a0,0x4
1000689a:	00d58023          	sb	a3,0(a1)
1000689e:	0785                	addi	a5,a5,1
100068a0:	15fd                	addi	a1,a1,-1
100068a2:	f56d                	bnez	a0,1000688c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
100068a4:	f6c40513          	addi	a0,s0,-148
100068a8:	8d1d                	sub	a0,a0,a5
100068aa:	08050713          	addi	a4,a0,128
100068ae:	1000b637          	lui	a2,0x1000b
100068b2:	b5560613          	addi	a2,a2,-1195 # 1000ab55 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100068b6:	4585                	li	a1,1
100068b8:	4689                	li	a3,2
100068ba:	854e                	mv	a0,s3
100068bc:	00001097          	auipc	ra,0x1
100068c0:	b3c080e7          	jalr	-1220(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
100068c4:	84aa                	mv	s1,a0
100068c6:	8526                	mv	a0,s1
100068c8:	40fa                	lw	ra,156(sp)
100068ca:	446a                	lw	s0,152(sp)
100068cc:	44da                	lw	s1,148(sp)
100068ce:	494a                	lw	s2,144(sp)
100068d0:	49ba                	lw	s3,140(sp)
100068d2:	610d                	addi	sp,sp,160
100068d4:	8082                	ret

100068d6 <core::char::methods::<impl char>::escape_debug_ext>:
100068d6:	7179                	addi	sp,sp,-48
100068d8:	d606                	sw	ra,44(sp)
100068da:	d422                	sw	s0,40(sp)
100068dc:	d226                	sw	s1,36(sp)
100068de:	d04a                	sw	s2,32(sp)
100068e0:	1800                	addi	s0,sp,48
100068e2:	02700693          	li	a3,39
100068e6:	02b6e163          	bltu	a3,a1,10006908 <core::char::methods::<impl char>::escape_debug_ext+0x32>
100068ea:	00259693          	slli	a3,a1,0x2
100068ee:	1000b737          	lui	a4,0x1000b
100068f2:	9c470713          	addi	a4,a4,-1596 # 1000a9c4 <.LJTI68_0>
100068f6:	96ba                	add	a3,a3,a4
100068f8:	4294                	lw	a3,0(a3)
100068fa:	8682                	jr	a3
100068fc:	658d                	lui	a1,0x3
100068fe:	20000613          	li	a2,512
10006902:	05c58593          	addi	a1,a1,92 # 305c <.Ldebug_abbrev0+0x186>
10006906:	acfd                	j	10006c04 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006908:	05c00693          	li	a3,92
1000690c:	00d59863          	bne	a1,a3,1000691c <core::char::methods::<impl char>::escape_debug_ext+0x46>
10006910:	6599                	lui	a1,0x6
10006912:	20000613          	li	a2,512
10006916:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0x1202>
1000691a:	a4ed                	j	10006c04 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000691c:	8a05                	andi	a2,a2,1
1000691e:	18060463          	beqz	a2,10006aa6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006922:	2ff00613          	li	a2,767
10006926:	18b67063          	bgeu	a2,a1,10006aa6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
1000692a:	892a                	mv	s2,a0
1000692c:	852e                	mv	a0,a1
1000692e:	84ae                	mv	s1,a1
10006930:	00002097          	auipc	ra,0x2
10006934:	20a080e7          	jalr	522(ra) # 10008b3a <core::unicode::unicode_data::grapheme_extend::lookup_slow>
10006938:	85a6                	mv	a1,s1
1000693a:	862a                	mv	a2,a0
1000693c:	854a                	mv	a0,s2
1000693e:	16060463          	beqz	a2,10006aa6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006942:	0015d313          	srli	t1,a1,0x1
10006946:	555552b7          	lui	t0,0x55555
1000694a:	333338b7          	lui	a7,0x33333
1000694e:	0f0f1837          	lui	a6,0xf0f1
10006952:	0145d393          	srli	t2,a1,0x14
10006956:	1000a937          	lui	s2,0x1000a
1000695a:	f1490913          	addi	s2,s2,-236 # 10009f14 <.LJTI0_0+0x48>
1000695e:	00c59e13          	slli	t3,a1,0xc
10006962:	01059e93          	slli	t4,a1,0x10
10006966:	01459f13          	slli	t5,a1,0x14
1000696a:	01859f93          	slli	t6,a1,0x18
1000696e:	0065e633          	or	a2,a1,t1
10006972:	89bd                	andi	a1,a1,15
10006974:	93ca                	add	t2,t2,s2
10006976:	01ce5713          	srli	a4,t3,0x1c
1000697a:	01ced793          	srli	a5,t4,0x1c
1000697e:	01cf5493          	srli	s1,t5,0x1c
10006982:	01cfd693          	srli	a3,t6,0x1c
10006986:	95ca                	add	a1,a1,s2
10006988:	974a                	add	a4,a4,s2
1000698a:	97ca                	add	a5,a5,s2
1000698c:	94ca                	add	s1,s1,s2
1000698e:	9936                	add	s2,s2,a3
10006990:	00265693          	srli	a3,a2,0x2
10006994:	8e55                	or	a2,a2,a3
10006996:	00465693          	srli	a3,a2,0x4
1000699a:	8e55                	or	a2,a2,a3
1000699c:	00865693          	srli	a3,a2,0x8
100069a0:	8e55                	or	a2,a2,a3
100069a2:	01010337          	lui	t1,0x1010
100069a6:	0003c683          	lbu	a3,0(t2)
100069aa:	00074703          	lbu	a4,0(a4)
100069ae:	0007c783          	lbu	a5,0(a5)
100069b2:	0004c483          	lbu	s1,0(s1)
100069b6:	fc041c23          	sh	zero,-40(s0)
100069ba:	fc040d23          	sb	zero,-38(s0)
100069be:	fcd40da3          	sb	a3,-37(s0)
100069c2:	fce40e23          	sb	a4,-36(s0)
100069c6:	07d00393          	li	t2,125
100069ca:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45455555>
100069ce:	00094683          	lbu	a3,0(s2)
100069d2:	0005c583          	lbu	a1,0(a1)
100069d6:	fcf40ea3          	sb	a5,-35(s0)
100069da:	fc940f23          	sb	s1,-34(s0)
100069de:	fcd40fa3          	sb	a3,-33(s0)
100069e2:	fe7400a3          	sb	t2,-31(s0)
100069e6:	01065693          	srli	a3,a2,0x10
100069ea:	8e55                	or	a2,a2,a3
100069ec:	fff64613          	not	a2,a2
100069f0:	00165693          	srli	a3,a2,0x1
100069f4:	8ef9                	and	a3,a3,a4
100069f6:	fd840713          	addi	a4,s0,-40
100069fa:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x23233333>
100069fe:	9a79                	andi	a2,a2,-2
10006a00:	8e15                	sub	a2,a2,a3
10006a02:	00f676b3          	and	a3,a2,a5
10006a06:	8209                	srli	a2,a2,0x2
10006a08:	8e7d                	and	a2,a2,a5
10006a0a:	05c00893          	li	a7,92
10006a0e:	9636                	add	a2,a2,a3
10006a10:	00465693          	srli	a3,a2,0x4
10006a14:	9636                	add	a2,a2,a3
10006a16:	07500693          	li	a3,117
10006a1a:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10006a1e:	8e65                	and	a2,a2,s1
10006a20:	07b00493          	li	s1,123
10006a24:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10006a28:	02f60633          	mul	a2,a2,a5
10006a2c:	8269                	srli	a2,a2,0x1a
10006a2e:	ffe60793          	addi	a5,a2,-2
10006a32:	963a                	add	a2,a2,a4
10006a34:	973e                	add	a4,a4,a5
10006a36:	01170023          	sb	a7,0(a4)
10006a3a:	fed60fa3          	sb	a3,-1(a2)
10006a3e:	00960023          	sb	s1,0(a2)
10006a42:	feb40023          	sb	a1,-32(s0)
10006a46:	fd842583          	lw	a1,-40(s0)
10006a4a:	fdc42603          	lw	a2,-36(s0)
10006a4e:	fe041683          	lh	a3,-32(s0)
10006a52:	4729                	li	a4,10
10006a54:	c10c                	sw	a1,0(a0)
10006a56:	c150                	sw	a2,4(a0)
10006a58:	00d51423          	sh	a3,8(a0)
10006a5c:	00f50523          	sb	a5,10(a0)
10006a60:	00e505a3          	sb	a4,11(a0)
10006a64:	50b2                	lw	ra,44(sp)
10006a66:	5422                	lw	s0,40(sp)
10006a68:	5492                	lw	s1,36(sp)
10006a6a:	5902                	lw	s2,32(sp)
10006a6c:	6145                	addi	sp,sp,48
10006a6e:	8082                	ret
10006a70:	659d                	lui	a1,0x7
10006a72:	20000613          	li	a2,512
10006a76:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x2402>
10006a7a:	a269                	j	10006c04 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006a7c:	10067613          	andi	a2,a2,256
10006a80:	c21d                	beqz	a2,10006aa6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006a82:	6589                	lui	a1,0x2
10006a84:	20000613          	li	a2,512
10006a88:	75c58593          	addi	a1,a1,1884 # 275c <.Lline_table_start0+0x8>
10006a8c:	aaa5                	j	10006c04 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006a8e:	659d                	lui	a1,0x7
10006a90:	a2b5                	j	10006bfc <core::char::methods::<impl char>::escape_debug_ext+0x326>
10006a92:	659d                	lui	a1,0x7
10006a94:	20000613          	li	a2,512
10006a98:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x2a02>
10006a9c:	a2a5                	j	10006c04 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006a9e:	0622                	slli	a2,a2,0x8
10006aa0:	8261                	srli	a2,a2,0x18
10006aa2:	14061c63          	bnez	a2,10006bfa <core::char::methods::<impl char>::escape_debug_ext+0x324>
10006aa6:	892a                	mv	s2,a0
10006aa8:	84ae                	mv	s1,a1
10006aaa:	852e                	mv	a0,a1
10006aac:	00002097          	auipc	ra,0x2
10006ab0:	9d8080e7          	jalr	-1576(ra) # 10008484 <core::unicode::printable::is_printable>
10006ab4:	cd09                	beqz	a0,10006ace <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
10006ab6:	08000513          	li	a0,128
10006aba:	00a90023          	sb	a0,0(s2)
10006abe:	00992223          	sw	s1,4(s2)
10006ac2:	50b2                	lw	ra,44(sp)
10006ac4:	5422                	lw	s0,40(sp)
10006ac6:	5492                	lw	s1,36(sp)
10006ac8:	5902                	lw	s2,32(sp)
10006aca:	6145                	addi	sp,sp,48
10006acc:	8082                	ret
10006ace:	86a6                	mv	a3,s1
10006ad0:	0014d313          	srli	t1,s1,0x1
10006ad4:	555552b7          	lui	t0,0x55555
10006ad8:	333338b7          	lui	a7,0x33333
10006adc:	0f0f1837          	lui	a6,0xf0f1
10006ae0:	0144d393          	srli	t2,s1,0x14
10006ae4:	1000a7b7          	lui	a5,0x1000a
10006ae8:	f1478793          	addi	a5,a5,-236 # 10009f14 <.LJTI0_0+0x48>
10006aec:	00c49513          	slli	a0,s1,0xc
10006af0:	01049593          	slli	a1,s1,0x10
10006af4:	01449613          	slli	a2,s1,0x14
10006af8:	01849713          	slli	a4,s1,0x18
10006afc:	0064e4b3          	or	s1,s1,t1
10006b00:	8abd                	andi	a3,a3,15
10006b02:	93be                	add	t2,t2,a5
10006b04:	8171                	srli	a0,a0,0x1c
10006b06:	81f1                	srli	a1,a1,0x1c
10006b08:	8271                	srli	a2,a2,0x1c
10006b0a:	8371                	srli	a4,a4,0x1c
10006b0c:	96be                	add	a3,a3,a5
10006b0e:	953e                	add	a0,a0,a5
10006b10:	95be                	add	a1,a1,a5
10006b12:	963e                	add	a2,a2,a5
10006b14:	973e                	add	a4,a4,a5
10006b16:	0024d793          	srli	a5,s1,0x2
10006b1a:	8cdd                	or	s1,s1,a5
10006b1c:	0044d793          	srli	a5,s1,0x4
10006b20:	8cdd                	or	s1,s1,a5
10006b22:	0084d793          	srli	a5,s1,0x8
10006b26:	8fc5                	or	a5,a5,s1
10006b28:	01010337          	lui	t1,0x1010
10006b2c:	0003c483          	lbu	s1,0(t2)
10006b30:	00054503          	lbu	a0,0(a0)
10006b34:	0005c583          	lbu	a1,0(a1)
10006b38:	00064603          	lbu	a2,0(a2)
10006b3c:	fe041223          	sh	zero,-28(s0)
10006b40:	fe040323          	sb	zero,-26(s0)
10006b44:	fe9403a3          	sb	s1,-25(s0)
10006b48:	fea40423          	sb	a0,-24(s0)
10006b4c:	07d00513          	li	a0,125
10006b50:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45455555>
10006b54:	00074703          	lbu	a4,0(a4)
10006b58:	0006c683          	lbu	a3,0(a3)
10006b5c:	feb404a3          	sb	a1,-23(s0)
10006b60:	fec40523          	sb	a2,-22(s0)
10006b64:	fee405a3          	sb	a4,-21(s0)
10006b68:	fea406a3          	sb	a0,-19(s0)
10006b6c:	0107d513          	srli	a0,a5,0x10
10006b70:	8d5d                	or	a0,a0,a5
10006b72:	fff54513          	not	a0,a0
10006b76:	00155593          	srli	a1,a0,0x1
10006b7a:	8de5                	and	a1,a1,s1
10006b7c:	fe440613          	addi	a2,s0,-28
10006b80:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x23233333>
10006b84:	9979                	andi	a0,a0,-2
10006b86:	8d0d                	sub	a0,a0,a1
10006b88:	00e575b3          	and	a1,a0,a4
10006b8c:	8109                	srli	a0,a0,0x2
10006b8e:	8d79                	and	a0,a0,a4
10006b90:	05c00713          	li	a4,92
10006b94:	952e                	add	a0,a0,a1
10006b96:	00455593          	srli	a1,a0,0x4
10006b9a:	952e                	add	a0,a0,a1
10006b9c:	07500593          	li	a1,117
10006ba0:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0aa1e6>
10006ba4:	8d7d                	and	a0,a0,a5
10006ba6:	07b00793          	li	a5,123
10006baa:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10006bae:	02950533          	mul	a0,a0,s1
10006bb2:	8169                	srli	a0,a0,0x1a
10006bb4:	ffe50493          	addi	s1,a0,-2
10006bb8:	9532                	add	a0,a0,a2
10006bba:	9626                	add	a2,a2,s1
10006bbc:	00e60023          	sb	a4,0(a2)
10006bc0:	feb50fa3          	sb	a1,-1(a0)
10006bc4:	00f50023          	sb	a5,0(a0)
10006bc8:	fed40623          	sb	a3,-20(s0)
10006bcc:	fe442503          	lw	a0,-28(s0)
10006bd0:	fe842583          	lw	a1,-24(s0)
10006bd4:	fec41603          	lh	a2,-20(s0)
10006bd8:	46a9                	li	a3,10
10006bda:	00a92023          	sw	a0,0(s2)
10006bde:	00b92223          	sw	a1,4(s2)
10006be2:	00c91423          	sh	a2,8(s2)
10006be6:	00990523          	sb	s1,10(s2)
10006bea:	00d905a3          	sb	a3,11(s2)
10006bee:	50b2                	lw	ra,44(sp)
10006bf0:	5422                	lw	s0,40(sp)
10006bf2:	5492                	lw	s1,36(sp)
10006bf4:	5902                	lw	s2,32(sp)
10006bf6:	6145                	addi	sp,sp,48
10006bf8:	8082                	ret
10006bfa:	6589                	lui	a1,0x2
10006bfc:	20000613          	li	a2,512
10006c00:	25c58593          	addi	a1,a1,604 # 225c <.Ldebug_abbrev0+0x25>
10006c04:	c10c                	sw	a1,0(a0)
10006c06:	00051223          	sh	zero,4(a0)
10006c0a:	00051323          	sh	zero,6(a0)
10006c0e:	00051423          	sh	zero,8(a0)
10006c12:	00c51523          	sh	a2,10(a0)
10006c16:	50b2                	lw	ra,44(sp)
10006c18:	5422                	lw	s0,40(sp)
10006c1a:	5492                	lw	s1,36(sp)
10006c1c:	5902                	lw	s2,32(sp)
10006c1e:	6145                	addi	sp,sp,48
10006c20:	8082                	ret

10006c22 <core::option::unwrap_failed>:
10006c22:	1141                	addi	sp,sp,-16
10006c24:	c606                	sw	ra,12(sp)
10006c26:	c422                	sw	s0,8(sp)
10006c28:	0800                	addi	s0,sp,16
10006c2a:	862a                	mv	a2,a0
10006c2c:	1000b537          	lui	a0,0x1000b
10006c30:	a6f50513          	addi	a0,a0,-1425 # 1000aa6f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
10006c34:	02b00593          	li	a1,43
10006c38:	00000097          	auipc	ra,0x0
10006c3c:	07a080e7          	jalr	122(ra) # 10006cb2 <core::panicking::panic>

10006c40 <core::panicking::panic_fmt>:
10006c40:	1101                	addi	sp,sp,-32
10006c42:	ce06                	sw	ra,28(sp)
10006c44:	cc22                	sw	s0,24(sp)
10006c46:	1000                	addi	s0,sp,32
10006c48:	4605                	li	a2,1
10006c4a:	fea42623          	sw	a0,-20(s0)
10006c4e:	feb42823          	sw	a1,-16(s0)
10006c52:	fec41a23          	sh	a2,-12(s0)
10006c56:	fec40513          	addi	a0,s0,-20
10006c5a:	ffff9097          	auipc	ra,0xffff9
10006c5e:	60c080e7          	jalr	1548(ra) # 10000266 <rust_begin_unwind>

10006c62 <core::panicking::panic_nounwind_fmt>:
10006c62:	7179                	addi	sp,sp,-48
10006c64:	d606                	sw	ra,44(sp)
10006c66:	d422                	sw	s0,40(sp)
10006c68:	1800                	addi	s0,sp,48
10006c6a:	01052803          	lw	a6,16(a0)
10006c6e:	01452883          	lw	a7,20(a0)
10006c72:	411c                	lw	a5,0(a0)
10006c74:	4154                	lw	a3,4(a0)
10006c76:	4518                	lw	a4,8(a0)
10006c78:	4548                	lw	a0,12(a0)
10006c7a:	ff042223          	sw	a6,-28(s0)
10006c7e:	ff142423          	sw	a7,-24(s0)
10006c82:	fd440813          	addi	a6,s0,-44
10006c86:	fcf42a23          	sw	a5,-44(s0)
10006c8a:	fcd42c23          	sw	a3,-40(s0)
10006c8e:	fce42e23          	sw	a4,-36(s0)
10006c92:	fea42023          	sw	a0,-32(s0)
10006c96:	ff042623          	sw	a6,-20(s0)
10006c9a:	fec42823          	sw	a2,-16(s0)
10006c9e:	fe040a23          	sb	zero,-12(s0)
10006ca2:	feb40aa3          	sb	a1,-11(s0)
10006ca6:	fec40513          	addi	a0,s0,-20
10006caa:	ffff9097          	auipc	ra,0xffff9
10006cae:	5bc080e7          	jalr	1468(ra) # 10000266 <rust_begin_unwind>

10006cb2 <core::panicking::panic>:
10006cb2:	7179                	addi	sp,sp,-48
10006cb4:	d606                	sw	ra,44(sp)
10006cb6:	d422                	sw	s0,40(sp)
10006cb8:	1800                	addi	s0,sp,48
10006cba:	fea42823          	sw	a0,-16(s0)
10006cbe:	feb42a23          	sw	a1,-12(s0)
10006cc2:	ff040513          	addi	a0,s0,-16
10006cc6:	4585                	li	a1,1
10006cc8:	fe042423          	sw	zero,-24(s0)
10006ccc:	4691                	li	a3,4
10006cce:	fca42c23          	sw	a0,-40(s0)
10006cd2:	fcb42e23          	sw	a1,-36(s0)
10006cd6:	fed42023          	sw	a3,-32(s0)
10006cda:	fe042223          	sw	zero,-28(s0)
10006cde:	fd840513          	addi	a0,s0,-40
10006ce2:	85b2                	mv	a1,a2
10006ce4:	00000097          	auipc	ra,0x0
10006ce8:	f5c080e7          	jalr	-164(ra) # 10006c40 <core::panicking::panic_fmt>

10006cec <core::panicking::panic_nounwind>:
10006cec:	7179                	addi	sp,sp,-48
10006cee:	d606                	sw	ra,44(sp)
10006cf0:	d422                	sw	s0,40(sp)
10006cf2:	1800                	addi	s0,sp,48
10006cf4:	fea42823          	sw	a0,-16(s0)
10006cf8:	feb42a23          	sw	a1,-12(s0)
10006cfc:	ff040513          	addi	a0,s0,-16
10006d00:	4585                	li	a1,1
10006d02:	fe042423          	sw	zero,-24(s0)
10006d06:	4611                	li	a2,4
10006d08:	fca42c23          	sw	a0,-40(s0)
10006d0c:	fcb42e23          	sw	a1,-36(s0)
10006d10:	fec42023          	sw	a2,-32(s0)
10006d14:	fe042223          	sw	zero,-28(s0)
10006d18:	1000b637          	lui	a2,0x1000b
10006d1c:	ab860613          	addi	a2,a2,-1352 # 1000aab8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
10006d20:	fd840513          	addi	a0,s0,-40
10006d24:	4581                	li	a1,0
10006d26:	00000097          	auipc	ra,0x0
10006d2a:	f3c080e7          	jalr	-196(ra) # 10006c62 <core::panicking::panic_nounwind_fmt>

10006d2e <core::panicking::panic_bounds_check>:
10006d2e:	7139                	addi	sp,sp,-64
10006d30:	de06                	sw	ra,60(sp)
10006d32:	dc22                	sw	s0,56(sp)
10006d34:	0080                	addi	s0,sp,64
10006d36:	fca42423          	sw	a0,-56(s0)
10006d3a:	fcb42623          	sw	a1,-52(s0)
10006d3e:	fcc40513          	addi	a0,s0,-52
10006d42:	100085b7          	lui	a1,0x10008
10006d46:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006d4a:	fc840693          	addi	a3,s0,-56
10006d4e:	1000b737          	lui	a4,0x1000b
10006d52:	adc70713          	addi	a4,a4,-1316 # 1000aadc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
10006d56:	4789                	li	a5,2
10006d58:	fe042023          	sw	zero,-32(s0)
10006d5c:	fea42423          	sw	a0,-24(s0)
10006d60:	feb42623          	sw	a1,-20(s0)
10006d64:	fed42823          	sw	a3,-16(s0)
10006d68:	f8040693          	addi	a3,s0,-128
10006d6c:	daec                	sw	a1,116(a3)
10006d6e:	fe840513          	addi	a0,s0,-24
10006d72:	cab8                	sw	a4,80(a3)
10006d74:	cafc                	sw	a5,84(a3)
10006d76:	cea8                	sw	a0,88(a3)
10006d78:	cefc                	sw	a5,92(a3)
10006d7a:	fd040513          	addi	a0,s0,-48
10006d7e:	85b2                	mv	a1,a2
10006d80:	00000097          	auipc	ra,0x0
10006d84:	ec0080e7          	jalr	-320(ra) # 10006c40 <core::panicking::panic_fmt>

10006d88 <core::panicking::panic_null_pointer_dereference>:
10006d88:	1101                	addi	sp,sp,-32
10006d8a:	ce06                	sw	ra,28(sp)
10006d8c:	cc22                	sw	s0,24(sp)
10006d8e:	1000                	addi	s0,sp,32
10006d90:	862a                	mv	a2,a0
10006d92:	1000b537          	lui	a0,0x1000b
10006d96:	b1050513          	addi	a0,a0,-1264 # 1000ab10 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.238>
10006d9a:	4585                	li	a1,1
10006d9c:	fe042823          	sw	zero,-16(s0)
10006da0:	4691                	li	a3,4
10006da2:	f8040713          	addi	a4,s0,-128
10006da6:	d328                	sw	a0,96(a4)
10006da8:	d36c                	sw	a1,100(a4)
10006daa:	d734                	sw	a3,104(a4)
10006dac:	fe042623          	sw	zero,-20(s0)
10006db0:	fe040513          	addi	a0,s0,-32
10006db4:	4581                	li	a1,0
10006db6:	00000097          	auipc	ra,0x0
10006dba:	eac080e7          	jalr	-340(ra) # 10006c62 <core::panicking::panic_nounwind_fmt>

10006dbe <core::result::unwrap_failed>:
10006dbe:	7139                	addi	sp,sp,-64
10006dc0:	de06                	sw	ra,60(sp)
10006dc2:	dc22                	sw	s0,56(sp)
10006dc4:	0080                	addi	s0,sp,64
10006dc6:	fca42023          	sw	a0,-64(s0)
10006dca:	fcb42223          	sw	a1,-60(s0)
10006dce:	fcc42423          	sw	a2,-56(s0)
10006dd2:	fcd42623          	sw	a3,-52(s0)
10006dd6:	fc040813          	addi	a6,s0,-64
10006dda:	100098b7          	lui	a7,0x10009
10006dde:	a5c88893          	addi	a7,a7,-1444 # 10008a5c <<&T as core::fmt::Display>::fmt>
10006de2:	fc840613          	addi	a2,s0,-56
10006de6:	100096b7          	lui	a3,0x10009
10006dea:	a4668693          	addi	a3,a3,-1466 # 10008a46 <<&T as core::fmt::Debug>::fmt>
10006dee:	1000b7b7          	lui	a5,0x1000b
10006df2:	b1c78793          	addi	a5,a5,-1252 # 1000ab1c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
10006df6:	4509                	li	a0,2
10006df8:	fe042023          	sw	zero,-32(s0)
10006dfc:	fe840593          	addi	a1,s0,-24
10006e00:	ff042423          	sw	a6,-24(s0)
10006e04:	ff142623          	sw	a7,-20(s0)
10006e08:	fec42823          	sw	a2,-16(s0)
10006e0c:	fed42a23          	sw	a3,-12(s0)
10006e10:	fcf42823          	sw	a5,-48(s0)
10006e14:	fca42a23          	sw	a0,-44(s0)
10006e18:	fcb42c23          	sw	a1,-40(s0)
10006e1c:	fca42e23          	sw	a0,-36(s0)
10006e20:	fd040513          	addi	a0,s0,-48
10006e24:	85ba                	mv	a1,a4
10006e26:	00000097          	auipc	ra,0x0
10006e2a:	e1a080e7          	jalr	-486(ra) # 10006c40 <core::panicking::panic_fmt>

10006e2e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
10006e2e:	715d                	addi	sp,sp,-80
10006e30:	c686                	sw	ra,76(sp)
10006e32:	c4a2                	sw	s0,72(sp)
10006e34:	c2a6                	sw	s1,68(sp)
10006e36:	c0ca                	sw	s2,64(sp)
10006e38:	de4e                	sw	s3,60(sp)
10006e3a:	dc52                	sw	s4,56(sp)
10006e3c:	da56                	sw	s5,52(sp)
10006e3e:	d85a                	sw	s6,48(sp)
10006e40:	d65e                	sw	s7,44(sp)
10006e42:	d462                	sw	s8,40(sp)
10006e44:	d266                	sw	s9,36(sp)
10006e46:	d06a                	sw	s10,32(sp)
10006e48:	ce6e                	sw	s11,28(sp)
10006e4a:	0880                	addi	s0,sp,80
10006e4c:	8c32                	mv	s8,a2
10006e4e:	892e                	mv	s2,a1
10006e50:	4981                	li	s3,0
10006e52:	4b01                	li	s6,0
10006e54:	4b81                	li	s7,0
10006e56:	0a0a15b7          	lui	a1,0xa0a1
10006e5a:	01010637          	lui	a2,0x1010
10006e5e:	4114                	lw	a3,0(a0)
10006e60:	fcd42223          	sw	a3,-60(s0)
10006e64:	4154                	lw	a3,4(a0)
10006e66:	fcd42023          	sw	a3,-64(s0)
10006e6a:	4508                	lw	a0,8(a0)
10006e6c:	fca42423          	sw	a0,-56(s0)
10006e70:	fff90513          	addi	a0,s2,-1
10006e74:	faa42c23          	sw	a0,-72(s0)
10006e78:	41800533          	neg	a0,s8
10006e7c:	faa42e23          	sw	a0,-68(s0)
10006e80:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa059ce1>
10006e84:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc93d7>
10006e88:	4d29                	li	s10,10
10006e8a:	80808537          	lui	a0,0x80808
10006e8e:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x70708080>
10006e92:	a815                	j	10006ec6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
10006e94:	fb842503          	lw	a0,-72(s0)
10006e98:	9556                	add	a0,a0,s5
10006e9a:	00054503          	lbu	a0,0(a0)
10006e9e:	1559                	addi	a0,a0,-10
10006ea0:	00153513          	seqz	a0,a0
10006ea4:	fc842583          	lw	a1,-56(s0)
10006ea8:	00a58023          	sb	a0,0(a1)
10006eac:	fc042503          	lw	a0,-64(s0)
10006eb0:	4554                	lw	a3,12(a0)
10006eb2:	413a8633          	sub	a2,s5,s3
10006eb6:	013905b3          	add	a1,s2,s3
10006eba:	fc442503          	lw	a0,-60(s0)
10006ebe:	9682                	jalr	a3
10006ec0:	89a6                	mv	s3,s1
10006ec2:	12051863          	bnez	a0,10006ff2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10006ec6:	001bf513          	andi	a0,s7,1
10006eca:	12051263          	bnez	a0,10006fee <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10006ece:	016c7763          	bgeu	s8,s6,10006edc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
10006ed2:	0f3c1663          	bne	s8,s3,10006fbe <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
10006ed6:	aa21                	j	10006fee <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10006ed8:	ff6c6de3          	bltu	s8,s6,10006ed2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
10006edc:	416c0833          	sub	a6,s8,s6
10006ee0:	01690533          	add	a0,s2,s6
10006ee4:	459d                	li	a1,7
10006ee6:	0305e263          	bltu	a1,a6,10006f0a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
10006eea:	0d6c0763          	beq	s8,s6,10006fb8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10006eee:	4581                	li	a1,0
10006ef0:	fbc42603          	lw	a2,-68(s0)
10006ef4:	965a                	add	a2,a2,s6
10006ef6:	86aa                	mv	a3,a0
10006ef8:	0006c703          	lbu	a4,0(a3)
10006efc:	09a70863          	beq	a4,s10,10006f8c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10006f00:	15fd                	addi	a1,a1,-1
10006f02:	0685                	addi	a3,a3,1
10006f04:	feb61ae3          	bne	a2,a1,10006ef8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
10006f08:	a845                	j	10006fb8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10006f0a:	00350713          	addi	a4,a0,3
10006f0e:	9b71                	andi	a4,a4,-4
10006f10:	40a70633          	sub	a2,a4,a0
10006f14:	c205                	beqz	a2,10006f34 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
10006f16:	4681                	li	a3,0
10006f18:	00d505b3          	add	a1,a0,a3
10006f1c:	0005c583          	lbu	a1,0(a1)
10006f20:	07a58863          	beq	a1,s10,10006f90 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
10006f24:	0685                	addi	a3,a3,1
10006f26:	fed619e3          	bne	a2,a3,10006f18 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
10006f2a:	ff880693          	addi	a3,a6,-8
10006f2e:	00c6f563          	bgeu	a3,a2,10006f38 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
10006f32:	a81d                	j	10006f68 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10006f34:	ff880693          	addi	a3,a6,-8
10006f38:	4591                	li	a1,4
10006f3a:	972e                	add	a4,a4,a1
10006f3c:	ffc72783          	lw	a5,-4(a4)
10006f40:	4304                	lw	s1,0(a4)
10006f42:	0147c5b3          	xor	a1,a5,s4
10006f46:	0144c4b3          	xor	s1,s1,s4
10006f4a:	40bc85b3          	sub	a1,s9,a1
10006f4e:	8ddd                	or	a1,a1,a5
10006f50:	409c87b3          	sub	a5,s9,s1
10006f54:	8fc5                	or	a5,a5,s1
10006f56:	8dfd                	and	a1,a1,a5
10006f58:	01b5f5b3          	and	a1,a1,s11
10006f5c:	01b59663          	bne	a1,s11,10006f68 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10006f60:	0621                	addi	a2,a2,8
10006f62:	0721                	addi	a4,a4,8
10006f64:	fcc6fce3          	bgeu	a3,a2,10006f3c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
10006f68:	04c80863          	beq	a6,a2,10006fb8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10006f6c:	00c506b3          	add	a3,a0,a2
10006f70:	40c005b3          	neg	a1,a2
10006f74:	fbc42603          	lw	a2,-68(s0)
10006f78:	965a                	add	a2,a2,s6
10006f7a:	0006c703          	lbu	a4,0(a3)
10006f7e:	01a70763          	beq	a4,s10,10006f8c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10006f82:	15fd                	addi	a1,a1,-1
10006f84:	0685                	addi	a3,a3,1
10006f86:	feb61ae3          	bne	a2,a1,10006f7a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
10006f8a:	a03d                	j	10006fb8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10006f8c:	40b006b3          	neg	a3,a1
10006f90:	016685b3          	add	a1,a3,s6
10006f94:	00158b13          	addi	s6,a1,1
10006f98:	f585f0e3          	bgeu	a1,s8,10006ed8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10006f9c:	9536                	add	a0,a0,a3
10006f9e:	00054503          	lbu	a0,0(a0)
10006fa2:	f3a51be3          	bne	a0,s10,10006ed8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10006fa6:	4b81                	li	s7,0
10006fa8:	84da                	mv	s1,s6
10006faa:	8ada                	mv	s5,s6
10006fac:	fc842503          	lw	a0,-56(s0)
10006fb0:	00054503          	lbu	a0,0(a0)
10006fb4:	c90d                	beqz	a0,10006fe6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10006fb6:	a821                	j	10006fce <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10006fb8:	8b62                	mv	s6,s8
10006fba:	033c0a63          	beq	s8,s3,10006fee <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10006fbe:	4b85                	li	s7,1
10006fc0:	84ce                	mv	s1,s3
10006fc2:	8ae2                	mv	s5,s8
10006fc4:	fc842503          	lw	a0,-56(s0)
10006fc8:	00054503          	lbu	a0,0(a0)
10006fcc:	cd09                	beqz	a0,10006fe6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10006fce:	fc042503          	lw	a0,-64(s0)
10006fd2:	4554                	lw	a3,12(a0)
10006fd4:	4611                	li	a2,4
10006fd6:	fc442503          	lw	a0,-60(s0)
10006fda:	1000b5b7          	lui	a1,0x1000b
10006fde:	a6b58593          	addi	a1,a1,-1429 # 1000aa6b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
10006fe2:	9682                	jalr	a3
10006fe4:	e519                	bnez	a0,10006ff2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10006fe6:	eb3a97e3          	bne	s5,s3,10006e94 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
10006fea:	4501                	li	a0,0
10006fec:	bd65                	j	10006ea4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
10006fee:	4501                	li	a0,0
10006ff0:	a011                	j	10006ff4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
10006ff2:	4505                	li	a0,1
10006ff4:	40b6                	lw	ra,76(sp)
10006ff6:	4426                	lw	s0,72(sp)
10006ff8:	4496                	lw	s1,68(sp)
10006ffa:	4906                	lw	s2,64(sp)
10006ffc:	59f2                	lw	s3,60(sp)
10006ffe:	5a62                	lw	s4,56(sp)
10007000:	5ad2                	lw	s5,52(sp)
10007002:	5b42                	lw	s6,48(sp)
10007004:	5bb2                	lw	s7,44(sp)
10007006:	5c22                	lw	s8,40(sp)
10007008:	5c92                	lw	s9,36(sp)
1000700a:	5d02                	lw	s10,32(sp)
1000700c:	4df2                	lw	s11,28(sp)
1000700e:	6161                	addi	sp,sp,80
10007010:	8082                	ret

10007012 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
10007012:	1101                	addi	sp,sp,-32
10007014:	ce06                	sw	ra,28(sp)
10007016:	cc22                	sw	s0,24(sp)
10007018:	ca26                	sw	s1,20(sp)
1000701a:	c84a                	sw	s2,16(sp)
1000701c:	c64e                	sw	s3,12(sp)
1000701e:	c452                	sw	s4,8(sp)
10007020:	1000                	addi	s0,sp,32
10007022:	4504                	lw	s1,8(a0)
10007024:	0004c603          	lbu	a2,0(s1)
10007028:	00052903          	lw	s2,0(a0)
1000702c:	00452983          	lw	s3,4(a0)
10007030:	c61d                	beqz	a2,1000705e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10007032:	00c9a703          	lw	a4,12(s3)
10007036:	1000b6b7          	lui	a3,0x1000b
1000703a:	a6b68693          	addi	a3,a3,-1429 # 1000aa6b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
1000703e:	4611                	li	a2,4
10007040:	854a                	mv	a0,s2
10007042:	8a2e                	mv	s4,a1
10007044:	85b6                	mv	a1,a3
10007046:	9702                	jalr	a4
10007048:	85d2                	mv	a1,s4
1000704a:	c911                	beqz	a0,1000705e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
1000704c:	4505                	li	a0,1
1000704e:	40f2                	lw	ra,28(sp)
10007050:	4462                	lw	s0,24(sp)
10007052:	44d2                	lw	s1,20(sp)
10007054:	4942                	lw	s2,16(sp)
10007056:	49b2                	lw	s3,12(sp)
10007058:	4a22                	lw	s4,8(sp)
1000705a:	6105                	addi	sp,sp,32
1000705c:	8082                	ret
1000705e:	ff658513          	addi	a0,a1,-10
10007062:	00153513          	seqz	a0,a0
10007066:	00a48023          	sb	a0,0(s1)
1000706a:	0109a783          	lw	a5,16(s3)
1000706e:	854a                	mv	a0,s2
10007070:	40f2                	lw	ra,28(sp)
10007072:	4462                	lw	s0,24(sp)
10007074:	44d2                	lw	s1,20(sp)
10007076:	4942                	lw	s2,16(sp)
10007078:	49b2                	lw	s3,12(sp)
1000707a:	4a22                	lw	s4,8(sp)
1000707c:	6105                	addi	sp,sp,32
1000707e:	8782                	jr	a5

10007080 <core::fmt::builders::DebugStruct::field>:
10007080:	711d                	addi	sp,sp,-96
10007082:	ce86                	sw	ra,92(sp)
10007084:	cca2                	sw	s0,88(sp)
10007086:	caa6                	sw	s1,84(sp)
10007088:	c8ca                	sw	s2,80(sp)
1000708a:	c6ce                	sw	s3,76(sp)
1000708c:	c4d2                	sw	s4,72(sp)
1000708e:	c2d6                	sw	s5,68(sp)
10007090:	c0da                	sw	s6,64(sp)
10007092:	de5e                	sw	s7,60(sp)
10007094:	dc62                	sw	s8,56(sp)
10007096:	1080                	addi	s0,sp,96
10007098:	8aaa                	mv	s5,a0
1000709a:	00454503          	lbu	a0,4(a0)
1000709e:	4b05                	li	s6,1
100070a0:	4485                	li	s1,1
100070a2:	c115                	beqz	a0,100070c6 <core::fmt::builders::DebugStruct::field+0x46>
100070a4:	009a8223          	sb	s1,4(s5)
100070a8:	016a82a3          	sb	s6,5(s5)
100070ac:	8556                	mv	a0,s5
100070ae:	40f6                	lw	ra,92(sp)
100070b0:	4466                	lw	s0,88(sp)
100070b2:	44d6                	lw	s1,84(sp)
100070b4:	4946                	lw	s2,80(sp)
100070b6:	49b6                	lw	s3,76(sp)
100070b8:	4a26                	lw	s4,72(sp)
100070ba:	4a96                	lw	s5,68(sp)
100070bc:	4b06                	lw	s6,64(sp)
100070be:	5bf2                	lw	s7,60(sp)
100070c0:	5c62                	lw	s8,56(sp)
100070c2:	6125                	addi	sp,sp,96
100070c4:	8082                	ret
100070c6:	89ba                	mv	s3,a4
100070c8:	8936                	mv	s2,a3
100070ca:	000aaa03          	lw	s4,0(s5)
100070ce:	005ac683          	lbu	a3,5(s5)
100070d2:	014a4503          	lbu	a0,20(s4)
100070d6:	8911                	andi	a0,a0,4
100070d8:	e909                	bnez	a0,100070ea <core::fmt::builders::DebugStruct::field+0x6a>
100070da:	8bae                	mv	s7,a1
100070dc:	8c32                	mv	s8,a2
100070de:	e6ed                	bnez	a3,100071c8 <core::fmt::builders::DebugStruct::field+0x148>
100070e0:	1000b5b7          	lui	a1,0x1000b
100070e4:	b4458593          	addi	a1,a1,-1212 # 1000ab44 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
100070e8:	a0e5                	j	100071d0 <core::fmt::builders::DebugStruct::field+0x150>
100070ea:	e29d                	bnez	a3,10007110 <core::fmt::builders::DebugStruct::field+0x90>
100070ec:	020a2683          	lw	a3,32(s4)
100070f0:	01ca2503          	lw	a0,28(s4)
100070f4:	46d8                	lw	a4,12(a3)
100070f6:	1000b6b7          	lui	a3,0x1000b
100070fa:	b4968693          	addi	a3,a3,-1207 # 1000ab49 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
100070fe:	8bb2                	mv	s7,a2
10007100:	460d                	li	a2,3
10007102:	84ae                	mv	s1,a1
10007104:	85b6                	mv	a1,a3
10007106:	9702                	jalr	a4
10007108:	85a6                	mv	a1,s1
1000710a:	865e                	mv	a2,s7
1000710c:	4485                	li	s1,1
1000710e:	f959                	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
10007110:	000a2503          	lw	a0,0(s4)
10007114:	01ca2683          	lw	a3,28(s4)
10007118:	faa42a23          	sw	a0,-76(s0)
1000711c:	004a2503          	lw	a0,4(s4)
10007120:	020a2703          	lw	a4,32(s4)
10007124:	faa42c23          	sw	a0,-72(s0)
10007128:	008a2503          	lw	a0,8(s4)
1000712c:	faa42e23          	sw	a0,-68(s0)
10007130:	00ca2503          	lw	a0,12(s4)
10007134:	fca42023          	sw	a0,-64(s0)
10007138:	010a2503          	lw	a0,16(s4)
1000713c:	fca42223          	sw	a0,-60(s0)
10007140:	014a2503          	lw	a0,20(s4)
10007144:	4485                	li	s1,1
10007146:	fb340793          	addi	a5,s0,-77
1000714a:	fca42423          	sw	a0,-56(s0)
1000714e:	fa440813          	addi	a6,s0,-92
10007152:	018a2503          	lw	a0,24(s4)
10007156:	fad42223          	sw	a3,-92(s0)
1000715a:	fae42423          	sw	a4,-88(s0)
1000715e:	faf42623          	sw	a5,-84(s0)
10007162:	1000b6b7          	lui	a3,0x1000b
10007166:	b2c68693          	addi	a3,a3,-1236 # 1000ab2c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
1000716a:	fa9409a3          	sb	s1,-77(s0)
1000716e:	fca42623          	sw	a0,-52(s0)
10007172:	fd042823          	sw	a6,-48(s0)
10007176:	fcd42a23          	sw	a3,-44(s0)
1000717a:	fa440513          	addi	a0,s0,-92
1000717e:	00000097          	auipc	ra,0x0
10007182:	cb0080e7          	jalr	-848(ra) # 10006e2e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007186:	fd19                	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
10007188:	1000b5b7          	lui	a1,0x1000b
1000718c:	b1858593          	addi	a1,a1,-1256 # 1000ab18 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10007190:	fa440513          	addi	a0,s0,-92
10007194:	4609                	li	a2,2
10007196:	00000097          	auipc	ra,0x0
1000719a:	c98080e7          	jalr	-872(ra) # 10006e2e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
1000719e:	f119                	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
100071a0:	00c9a603          	lw	a2,12(s3)
100071a4:	fb440593          	addi	a1,s0,-76
100071a8:	854a                	mv	a0,s2
100071aa:	9602                	jalr	a2
100071ac:	ee051ce3          	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
100071b0:	fd442583          	lw	a1,-44(s0)
100071b4:	fd042503          	lw	a0,-48(s0)
100071b8:	45d4                	lw	a3,12(a1)
100071ba:	1000b5b7          	lui	a1,0x1000b
100071be:	b4c58593          	addi	a1,a1,-1204 # 1000ab4c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
100071c2:	4609                	li	a2,2
100071c4:	9682                	jalr	a3
100071c6:	a8b1                	j	10007222 <core::fmt::builders::DebugStruct::field+0x1a2>
100071c8:	1000b5b7          	lui	a1,0x1000b
100071cc:	b4758593          	addi	a1,a1,-1209 # 1000ab47 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
100071d0:	020a2603          	lw	a2,32(s4)
100071d4:	01ca2503          	lw	a0,28(s4)
100071d8:	4658                	lw	a4,12(a2)
100071da:	0036c613          	xori	a2,a3,3
100071de:	9702                	jalr	a4
100071e0:	4485                	li	s1,1
100071e2:	ec0511e3          	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
100071e6:	8662                	mv	a2,s8
100071e8:	85de                	mv	a1,s7
100071ea:	020a2683          	lw	a3,32(s4)
100071ee:	01ca2503          	lw	a0,28(s4)
100071f2:	46d4                	lw	a3,12(a3)
100071f4:	9682                	jalr	a3
100071f6:	4485                	li	s1,1
100071f8:	ea0516e3          	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
100071fc:	020a2583          	lw	a1,32(s4)
10007200:	01ca2503          	lw	a0,28(s4)
10007204:	45d4                	lw	a3,12(a1)
10007206:	1000b5b7          	lui	a1,0x1000b
1000720a:	b1858593          	addi	a1,a1,-1256 # 1000ab18 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
1000720e:	4609                	li	a2,2
10007210:	9682                	jalr	a3
10007212:	4485                	li	s1,1
10007214:	e80518e3          	bnez	a0,100070a4 <core::fmt::builders::DebugStruct::field+0x24>
10007218:	00c9a603          	lw	a2,12(s3)
1000721c:	854a                	mv	a0,s2
1000721e:	85d2                	mv	a1,s4
10007220:	9602                	jalr	a2
10007222:	84aa                	mv	s1,a0
10007224:	b541                	j	100070a4 <core::fmt::builders::DebugStruct::field+0x24>

10007226 <core::fmt::Write::write_fmt>:
10007226:	1141                	addi	sp,sp,-16
10007228:	c606                	sw	ra,12(sp)
1000722a:	c422                	sw	s0,8(sp)
1000722c:	0800                	addi	s0,sp,16
1000722e:	862e                	mv	a2,a1
10007230:	1000b5b7          	lui	a1,0x1000b
10007234:	b2c58593          	addi	a1,a1,-1236 # 1000ab2c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007238:	40b2                	lw	ra,12(sp)
1000723a:	4422                	lw	s0,8(sp)
1000723c:	0141                	addi	sp,sp,16
1000723e:	00000317          	auipc	t1,0x0
10007242:	00830067          	jr	8(t1) # 10007246 <core::fmt::write>

10007246 <core::fmt::write>:
10007246:	715d                	addi	sp,sp,-80
10007248:	c686                	sw	ra,76(sp)
1000724a:	c4a2                	sw	s0,72(sp)
1000724c:	c2a6                	sw	s1,68(sp)
1000724e:	c0ca                	sw	s2,64(sp)
10007250:	de4e                	sw	s3,60(sp)
10007252:	dc52                	sw	s4,56(sp)
10007254:	da56                	sw	s5,52(sp)
10007256:	d85a                	sw	s6,48(sp)
10007258:	d65e                	sw	s7,44(sp)
1000725a:	d462                	sw	s8,40(sp)
1000725c:	0880                	addi	s0,sp,80
1000725e:	89b2                	mv	s3,a2
10007260:	02000613          	li	a2,32
10007264:	0109a483          	lw	s1,16(s3)
10007268:	fa042a23          	sw	zero,-76(s0)
1000726c:	fa042e23          	sw	zero,-68(s0)
10007270:	fcc42223          	sw	a2,-60(s0)
10007274:	fc042423          	sw	zero,-56(s0)
10007278:	460d                	li	a2,3
1000727a:	fcc40623          	sb	a2,-52(s0)
1000727e:	fca42823          	sw	a0,-48(s0)
10007282:	fcb42a23          	sw	a1,-44(s0)
10007286:	c8f9                	beqz	s1,1000735c <core::fmt::write+0x116>
10007288:	0149aa83          	lw	s5,20(s3)
1000728c:	120a8363          	beqz	s5,100073b2 <core::fmt::write+0x16c>
10007290:	0009ab83          	lw	s7,0(s3)
10007294:	0089aa03          	lw	s4,8(s3)
10007298:	fffa8513          	addi	a0,s5,-1
1000729c:	0a96                	slli	s5,s5,0x5
1000729e:	04c1                	addi	s1,s1,16
100072a0:	4b09                	li	s6,2
100072a2:	0516                	slli	a0,a0,0x5
100072a4:	8115                	srli	a0,a0,0x5
100072a6:	00150913          	addi	s2,a0,1
100072aa:	0b91                	addi	s7,s7,4
100072ac:	4c05                	li	s8,1
100072ae:	000ba603          	lw	a2,0(s7)
100072b2:	ca19                	beqz	a2,100072c8 <core::fmt::write+0x82>
100072b4:	fd442683          	lw	a3,-44(s0)
100072b8:	fd042503          	lw	a0,-48(s0)
100072bc:	ffcba583          	lw	a1,-4(s7)
100072c0:	46d4                	lw	a3,12(a3)
100072c2:	9682                	jalr	a3
100072c4:	10051b63          	bnez	a0,100073da <core::fmt::write+0x194>
100072c8:	00c4c603          	lbu	a2,12(s1)
100072cc:	4094                	lw	a3,0(s1)
100072ce:	4498                	lw	a4,8(s1)
100072d0:	ff84a583          	lw	a1,-8(s1)
100072d4:	ffc4a503          	lw	a0,-4(s1)
100072d8:	fcd42223          	sw	a3,-60(s0)
100072dc:	fce42423          	sw	a4,-56(s0)
100072e0:	fcc40623          	sb	a2,-52(s0)
100072e4:	c18d                	beqz	a1,10007306 <core::fmt::write+0xc0>
100072e6:	01859663          	bne	a1,s8,100072f2 <core::fmt::write+0xac>
100072ea:	050e                	slli	a0,a0,0x3
100072ec:	9552                	add	a0,a0,s4
100072ee:	410c                	lw	a1,0(a0)
100072f0:	c991                	beqz	a1,10007304 <core::fmt::write+0xbe>
100072f2:	ff04a603          	lw	a2,-16(s1)
100072f6:	fa042a23          	sw	zero,-76(s0)
100072fa:	faa42c23          	sw	a0,-72(s0)
100072fe:	01661d63          	bne	a2,s6,10007318 <core::fmt::write+0xd2>
10007302:	a025                	j	1000732a <core::fmt::write+0xe4>
10007304:	4148                	lw	a0,4(a0)
10007306:	4585                	li	a1,1
10007308:	ff04a603          	lw	a2,-16(s1)
1000730c:	fab42a23          	sw	a1,-76(s0)
10007310:	faa42c23          	sw	a0,-72(s0)
10007314:	01660b63          	beq	a2,s6,1000732a <core::fmt::write+0xe4>
10007318:	ff44a583          	lw	a1,-12(s1)
1000731c:	01861a63          	bne	a2,s8,10007330 <core::fmt::write+0xea>
10007320:	00359513          	slli	a0,a1,0x3
10007324:	9552                	add	a0,a0,s4
10007326:	410c                	lw	a1,0(a0)
10007328:	c199                	beqz	a1,1000732e <core::fmt::write+0xe8>
1000732a:	4601                	li	a2,0
1000732c:	a019                	j	10007332 <core::fmt::write+0xec>
1000732e:	414c                	lw	a1,4(a0)
10007330:	4605                	li	a2,1
10007332:	40c8                	lw	a0,4(s1)
10007334:	050e                	slli	a0,a0,0x3
10007336:	00aa06b3          	add	a3,s4,a0
1000733a:	4288                	lw	a0,0(a3)
1000733c:	42d4                	lw	a3,4(a3)
1000733e:	fac42e23          	sw	a2,-68(s0)
10007342:	fcb42023          	sw	a1,-64(s0)
10007346:	fb440593          	addi	a1,s0,-76
1000734a:	9682                	jalr	a3
1000734c:	e559                	bnez	a0,100073da <core::fmt::write+0x194>
1000734e:	0ba1                	addi	s7,s7,8
10007350:	1a81                	addi	s5,s5,-32
10007352:	02048493          	addi	s1,s1,32
10007356:	f40a9ce3          	bnez	s5,100072ae <core::fmt::write+0x68>
1000735a:	a0b9                	j	100073a8 <core::fmt::write+0x162>
1000735c:	00c9a503          	lw	a0,12(s3)
10007360:	c929                	beqz	a0,100073b2 <core::fmt::write+0x16c>
10007362:	0009aa83          	lw	s5,0(s3)
10007366:	0089a483          	lw	s1,8(s3)
1000736a:	00351a13          	slli	s4,a0,0x3
1000736e:	157d                	addi	a0,a0,-1
10007370:	050e                	slli	a0,a0,0x3
10007372:	810d                	srli	a0,a0,0x3
10007374:	00150913          	addi	s2,a0,1
10007378:	9a26                	add	s4,s4,s1
1000737a:	0a91                	addi	s5,s5,4
1000737c:	000aa603          	lw	a2,0(s5)
10007380:	ca11                	beqz	a2,10007394 <core::fmt::write+0x14e>
10007382:	fd442683          	lw	a3,-44(s0)
10007386:	fd042503          	lw	a0,-48(s0)
1000738a:	ffcaa583          	lw	a1,-4(s5)
1000738e:	46d4                	lw	a3,12(a3)
10007390:	9682                	jalr	a3
10007392:	e521                	bnez	a0,100073da <core::fmt::write+0x194>
10007394:	4088                	lw	a0,0(s1)
10007396:	40d0                	lw	a2,4(s1)
10007398:	fb440593          	addi	a1,s0,-76
1000739c:	9602                	jalr	a2
1000739e:	ed15                	bnez	a0,100073da <core::fmt::write+0x194>
100073a0:	04a1                	addi	s1,s1,8
100073a2:	0aa1                	addi	s5,s5,8
100073a4:	fd449ce3          	bne	s1,s4,1000737c <core::fmt::write+0x136>
100073a8:	0049a503          	lw	a0,4(s3)
100073ac:	00a96863          	bltu	s2,a0,100073bc <core::fmt::write+0x176>
100073b0:	a03d                	j	100073de <core::fmt::write+0x198>
100073b2:	4901                	li	s2,0
100073b4:	0049a503          	lw	a0,4(s3)
100073b8:	02a07363          	bgeu	zero,a0,100073de <core::fmt::write+0x198>
100073bc:	0009a583          	lw	a1,0(s3)
100073c0:	090e                	slli	s2,s2,0x3
100073c2:	fd042503          	lw	a0,-48(s0)
100073c6:	fd442683          	lw	a3,-44(s0)
100073ca:	992e                	add	s2,s2,a1
100073cc:	00092583          	lw	a1,0(s2)
100073d0:	00492603          	lw	a2,4(s2)
100073d4:	46d4                	lw	a3,12(a3)
100073d6:	9682                	jalr	a3
100073d8:	c119                	beqz	a0,100073de <core::fmt::write+0x198>
100073da:	4505                	li	a0,1
100073dc:	a011                	j	100073e0 <core::fmt::write+0x19a>
100073de:	4501                	li	a0,0
100073e0:	40b6                	lw	ra,76(sp)
100073e2:	4426                	lw	s0,72(sp)
100073e4:	4496                	lw	s1,68(sp)
100073e6:	4906                	lw	s2,64(sp)
100073e8:	59f2                	lw	s3,60(sp)
100073ea:	5a62                	lw	s4,56(sp)
100073ec:	5ad2                	lw	s5,52(sp)
100073ee:	5b42                	lw	s6,48(sp)
100073f0:	5bb2                	lw	s7,44(sp)
100073f2:	5c22                	lw	s8,40(sp)
100073f4:	6161                	addi	sp,sp,80
100073f6:	8082                	ret

100073f8 <core::fmt::Formatter::pad_integral>:
100073f8:	7139                	addi	sp,sp,-64
100073fa:	de06                	sw	ra,60(sp)
100073fc:	dc22                	sw	s0,56(sp)
100073fe:	da26                	sw	s1,52(sp)
10007400:	d84a                	sw	s2,48(sp)
10007402:	d64e                	sw	s3,44(sp)
10007404:	d452                	sw	s4,40(sp)
10007406:	d256                	sw	s5,36(sp)
10007408:	d05a                	sw	s6,32(sp)
1000740a:	ce5e                	sw	s7,28(sp)
1000740c:	cc62                	sw	s8,24(sp)
1000740e:	ca66                	sw	s9,20(sp)
10007410:	c86a                	sw	s10,16(sp)
10007412:	c66e                	sw	s11,12(sp)
10007414:	0080                	addi	s0,sp,64
10007416:	89be                	mv	s3,a5
10007418:	893a                	mv	s2,a4
1000741a:	8a36                	mv	s4,a3
1000741c:	8b32                	mv	s6,a2
1000741e:	c5a9                	beqz	a1,10007468 <core::fmt::Formatter::pad_integral+0x70>
10007420:	4944                	lw	s1,20(a0)
10007422:	0014fc13          	andi	s8,s1,1
10007426:	00110ab7          	lui	s5,0x110
1000742a:	000c0463          	beqz	s8,10007432 <core::fmt::Formatter::pad_integral+0x3a>
1000742e:	02b00a93          	li	s5,43
10007432:	9c4e                	add	s8,s8,s3
10007434:	0044f593          	andi	a1,s1,4
10007438:	c1a1                	beqz	a1,10007478 <core::fmt::Formatter::pad_integral+0x80>
1000743a:	45c1                	li	a1,16
1000743c:	04ba7263          	bgeu	s4,a1,10007480 <core::fmt::Formatter::pad_integral+0x88>
10007440:	4581                	li	a1,0
10007442:	000a0f63          	beqz	s4,10007460 <core::fmt::Formatter::pad_integral+0x68>
10007446:	014b0633          	add	a2,s6,s4
1000744a:	86da                	mv	a3,s6
1000744c:	00068703          	lb	a4,0(a3)
10007450:	0685                	addi	a3,a3,1
10007452:	fc072713          	slti	a4,a4,-64
10007456:	00174713          	xori	a4,a4,1
1000745a:	95ba                	add	a1,a1,a4
1000745c:	fec698e3          	bne	a3,a2,1000744c <core::fmt::Formatter::pad_integral+0x54>
10007460:	9c2e                	add	s8,s8,a1
10007462:	410c                	lw	a1,0(a0)
10007464:	e99d                	bnez	a1,1000749a <core::fmt::Formatter::pad_integral+0xa2>
10007466:	a8b9                	j	100074c4 <core::fmt::Formatter::pad_integral+0xcc>
10007468:	4944                	lw	s1,20(a0)
1000746a:	00198c13          	addi	s8,s3,1
1000746e:	02d00a93          	li	s5,45
10007472:	0044f593          	andi	a1,s1,4
10007476:	f1f1                	bnez	a1,1000743a <core::fmt::Formatter::pad_integral+0x42>
10007478:	4b01                	li	s6,0
1000747a:	410c                	lw	a1,0(a0)
1000747c:	c5a1                	beqz	a1,100074c4 <core::fmt::Formatter::pad_integral+0xcc>
1000747e:	a831                	j	1000749a <core::fmt::Formatter::pad_integral+0xa2>
10007480:	8baa                	mv	s7,a0
10007482:	855a                	mv	a0,s6
10007484:	85d2                	mv	a1,s4
10007486:	00001097          	auipc	ra,0x1
1000748a:	a4a080e7          	jalr	-1462(ra) # 10007ed0 <core::str::count::do_count_chars>
1000748e:	85aa                	mv	a1,a0
10007490:	855e                	mv	a0,s7
10007492:	9c2e                	add	s8,s8,a1
10007494:	000ba583          	lw	a1,0(s7)
10007498:	c595                	beqz	a1,100074c4 <core::fmt::Formatter::pad_integral+0xcc>
1000749a:	00452c83          	lw	s9,4(a0)
1000749e:	039c7363          	bgeu	s8,s9,100074c4 <core::fmt::Formatter::pad_integral+0xcc>
100074a2:	88a1                	andi	s1,s1,8
100074a4:	e0c1                	bnez	s1,10007524 <core::fmt::Formatter::pad_integral+0x12c>
100074a6:	01854583          	lbu	a1,24(a0)
100074aa:	460d                	li	a2,3
100074ac:	00c59363          	bne	a1,a2,100074b2 <core::fmt::Formatter::pad_integral+0xba>
100074b0:	4585                	li	a1,1
100074b2:	418c8cb3          	sub	s9,s9,s8
100074b6:	c5e1                	beqz	a1,1000757e <core::fmt::Formatter::pad_integral+0x186>
100074b8:	4605                	li	a2,1
100074ba:	0ac59d63          	bne	a1,a2,10007574 <core::fmt::Formatter::pad_integral+0x17c>
100074be:	85e6                	mv	a1,s9
100074c0:	4c81                	li	s9,0
100074c2:	a875                	j	1000757e <core::fmt::Formatter::pad_integral+0x186>
100074c4:	01c52b83          	lw	s7,28(a0)
100074c8:	5104                	lw	s1,32(a0)
100074ca:	855e                	mv	a0,s7
100074cc:	85a6                	mv	a1,s1
100074ce:	8656                	mv	a2,s5
100074d0:	86da                	mv	a3,s6
100074d2:	8752                	mv	a4,s4
100074d4:	00000097          	auipc	ra,0x0
100074d8:	144080e7          	jalr	324(ra) # 10007618 <core::fmt::Formatter::pad_integral::write_prefix>
100074dc:	c10d                	beqz	a0,100074fe <core::fmt::Formatter::pad_integral+0x106>
100074de:	4505                	li	a0,1
100074e0:	50f2                	lw	ra,60(sp)
100074e2:	5462                	lw	s0,56(sp)
100074e4:	54d2                	lw	s1,52(sp)
100074e6:	5942                	lw	s2,48(sp)
100074e8:	59b2                	lw	s3,44(sp)
100074ea:	5a22                	lw	s4,40(sp)
100074ec:	5a92                	lw	s5,36(sp)
100074ee:	5b02                	lw	s6,32(sp)
100074f0:	4bf2                	lw	s7,28(sp)
100074f2:	4c62                	lw	s8,24(sp)
100074f4:	4cd2                	lw	s9,20(sp)
100074f6:	4d42                	lw	s10,16(sp)
100074f8:	4db2                	lw	s11,12(sp)
100074fa:	6121                	addi	sp,sp,64
100074fc:	8082                	ret
100074fe:	44dc                	lw	a5,12(s1)
10007500:	855e                	mv	a0,s7
10007502:	85ca                	mv	a1,s2
10007504:	864e                	mv	a2,s3
10007506:	50f2                	lw	ra,60(sp)
10007508:	5462                	lw	s0,56(sp)
1000750a:	54d2                	lw	s1,52(sp)
1000750c:	5942                	lw	s2,48(sp)
1000750e:	59b2                	lw	s3,44(sp)
10007510:	5a22                	lw	s4,40(sp)
10007512:	5a92                	lw	s5,36(sp)
10007514:	5b02                	lw	s6,32(sp)
10007516:	4bf2                	lw	s7,28(sp)
10007518:	4c62                	lw	s8,24(sp)
1000751a:	4cd2                	lw	s9,20(sp)
1000751c:	4d42                	lw	s10,16(sp)
1000751e:	4db2                	lw	s11,12(sp)
10007520:	6121                	addi	sp,sp,64
10007522:	8782                	jr	a5
10007524:	03000593          	li	a1,48
10007528:	4904                	lw	s1,16(a0)
1000752a:	01854603          	lbu	a2,24(a0)
1000752e:	fcc42423          	sw	a2,-56(s0)
10007532:	01c52b83          	lw	s7,28(a0)
10007536:	02052d03          	lw	s10,32(a0)
1000753a:	4605                	li	a2,1
1000753c:	c90c                	sw	a1,16(a0)
1000753e:	8daa                	mv	s11,a0
10007540:	00c50c23          	sb	a2,24(a0)
10007544:	855e                	mv	a0,s7
10007546:	85ea                	mv	a1,s10
10007548:	8656                	mv	a2,s5
1000754a:	86da                	mv	a3,s6
1000754c:	8752                	mv	a4,s4
1000754e:	00000097          	auipc	ra,0x0
10007552:	0ca080e7          	jalr	202(ra) # 10007618 <core::fmt::Formatter::pad_integral::write_prefix>
10007556:	f541                	bnez	a0,100074de <core::fmt::Formatter::pad_integral+0xe6>
10007558:	8a26                	mv	s4,s1
1000755a:	418c84b3          	sub	s1,s9,s8
1000755e:	0485                	addi	s1,s1,1
10007560:	14fd                	addi	s1,s1,-1
10007562:	c4d1                	beqz	s1,100075ee <core::fmt::Formatter::pad_integral+0x1f6>
10007564:	010d2603          	lw	a2,16(s10)
10007568:	03000593          	li	a1,48
1000756c:	855e                	mv	a0,s7
1000756e:	9602                	jalr	a2
10007570:	d965                	beqz	a0,10007560 <core::fmt::Formatter::pad_integral+0x168>
10007572:	b7b5                	j	100074de <core::fmt::Formatter::pad_integral+0xe6>
10007574:	001cd593          	srli	a1,s9,0x1
10007578:	0c85                	addi	s9,s9,1
1000757a:	001cdc93          	srli	s9,s9,0x1
1000757e:	01052b83          	lw	s7,16(a0)
10007582:	01c52c03          	lw	s8,28(a0)
10007586:	02052d03          	lw	s10,32(a0)
1000758a:	00158493          	addi	s1,a1,1
1000758e:	14fd                	addi	s1,s1,-1
10007590:	c881                	beqz	s1,100075a0 <core::fmt::Formatter::pad_integral+0x1a8>
10007592:	010d2603          	lw	a2,16(s10)
10007596:	8562                	mv	a0,s8
10007598:	85de                	mv	a1,s7
1000759a:	9602                	jalr	a2
1000759c:	d96d                	beqz	a0,1000758e <core::fmt::Formatter::pad_integral+0x196>
1000759e:	b781                	j	100074de <core::fmt::Formatter::pad_integral+0xe6>
100075a0:	8562                	mv	a0,s8
100075a2:	85ea                	mv	a1,s10
100075a4:	8656                	mv	a2,s5
100075a6:	86da                	mv	a3,s6
100075a8:	8752                	mv	a4,s4
100075aa:	00000097          	auipc	ra,0x0
100075ae:	06e080e7          	jalr	110(ra) # 10007618 <core::fmt::Formatter::pad_integral::write_prefix>
100075b2:	85aa                	mv	a1,a0
100075b4:	4505                	li	a0,1
100075b6:	f58d                	bnez	a1,100074e0 <core::fmt::Formatter::pad_integral+0xe8>
100075b8:	00cd2683          	lw	a3,12(s10)
100075bc:	8562                	mv	a0,s8
100075be:	85ca                	mv	a1,s2
100075c0:	864e                	mv	a2,s3
100075c2:	9682                	jalr	a3
100075c4:	85aa                	mv	a1,a0
100075c6:	4505                	li	a0,1
100075c8:	fd81                	bnez	a1,100074e0 <core::fmt::Formatter::pad_integral+0xe8>
100075ca:	41900933          	neg	s2,s9
100075ce:	59fd                	li	s3,-1
100075d0:	54fd                	li	s1,-1
100075d2:	00990533          	add	a0,s2,s1
100075d6:	03350e63          	beq	a0,s3,10007612 <core::fmt::Formatter::pad_integral+0x21a>
100075da:	010d2603          	lw	a2,16(s10)
100075de:	8562                	mv	a0,s8
100075e0:	85de                	mv	a1,s7
100075e2:	9602                	jalr	a2
100075e4:	0485                	addi	s1,s1,1
100075e6:	d575                	beqz	a0,100075d2 <core::fmt::Formatter::pad_integral+0x1da>
100075e8:	0194b533          	sltu	a0,s1,s9
100075ec:	bdd5                	j	100074e0 <core::fmt::Formatter::pad_integral+0xe8>
100075ee:	00cd2683          	lw	a3,12(s10)
100075f2:	855e                	mv	a0,s7
100075f4:	85ca                	mv	a1,s2
100075f6:	864e                	mv	a2,s3
100075f8:	9682                	jalr	a3
100075fa:	85aa                	mv	a1,a0
100075fc:	4505                	li	a0,1
100075fe:	ee0591e3          	bnez	a1,100074e0 <core::fmt::Formatter::pad_integral+0xe8>
10007602:	4501                	li	a0,0
10007604:	014da823          	sw	s4,16(s11)
10007608:	fc842583          	lw	a1,-56(s0)
1000760c:	00bd8c23          	sb	a1,24(s11)
10007610:	bdc1                	j	100074e0 <core::fmt::Formatter::pad_integral+0xe8>
10007612:	019cb533          	sltu	a0,s9,s9
10007616:	b5e9                	j	100074e0 <core::fmt::Formatter::pad_integral+0xe8>

10007618 <core::fmt::Formatter::pad_integral::write_prefix>:
10007618:	1101                	addi	sp,sp,-32
1000761a:	ce06                	sw	ra,28(sp)
1000761c:	cc22                	sw	s0,24(sp)
1000761e:	ca26                	sw	s1,20(sp)
10007620:	c84a                	sw	s2,16(sp)
10007622:	c64e                	sw	s3,12(sp)
10007624:	c452                	sw	s4,8(sp)
10007626:	1000                	addi	s0,sp,32
10007628:	893a                	mv	s2,a4
1000762a:	8a36                	mv	s4,a3
1000762c:	89ae                	mv	s3,a1
1000762e:	001105b7          	lui	a1,0x110
10007632:	00b60c63          	beq	a2,a1,1000764a <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10007636:	0109a683          	lw	a3,16(s3)
1000763a:	84aa                	mv	s1,a0
1000763c:	85b2                	mv	a1,a2
1000763e:	9682                	jalr	a3
10007640:	85aa                	mv	a1,a0
10007642:	8526                	mv	a0,s1
10007644:	c199                	beqz	a1,1000764a <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10007646:	4505                	li	a0,1
10007648:	a005                	j	10007668 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
1000764a:	000a0e63          	beqz	s4,10007666 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
1000764e:	00c9a783          	lw	a5,12(s3)
10007652:	85d2                	mv	a1,s4
10007654:	864a                	mv	a2,s2
10007656:	40f2                	lw	ra,28(sp)
10007658:	4462                	lw	s0,24(sp)
1000765a:	44d2                	lw	s1,20(sp)
1000765c:	4942                	lw	s2,16(sp)
1000765e:	49b2                	lw	s3,12(sp)
10007660:	4a22                	lw	s4,8(sp)
10007662:	6105                	addi	sp,sp,32
10007664:	8782                	jr	a5
10007666:	4501                	li	a0,0
10007668:	40f2                	lw	ra,28(sp)
1000766a:	4462                	lw	s0,24(sp)
1000766c:	44d2                	lw	s1,20(sp)
1000766e:	4942                	lw	s2,16(sp)
10007670:	49b2                	lw	s3,12(sp)
10007672:	4a22                	lw	s4,8(sp)
10007674:	6105                	addi	sp,sp,32
10007676:	8082                	ret

10007678 <core::fmt::Formatter::pad>:
10007678:	7179                	addi	sp,sp,-48
1000767a:	d606                	sw	ra,44(sp)
1000767c:	d422                	sw	s0,40(sp)
1000767e:	d226                	sw	s1,36(sp)
10007680:	d04a                	sw	s2,32(sp)
10007682:	ce4e                	sw	s3,28(sp)
10007684:	cc52                	sw	s4,24(sp)
10007686:	ca56                	sw	s5,20(sp)
10007688:	c85a                	sw	s6,16(sp)
1000768a:	c65e                	sw	s7,12(sp)
1000768c:	1800                	addi	s0,sp,48
1000768e:	8bb2                	mv	s7,a2
10007690:	00052983          	lw	s3,0(a0)
10007694:	4510                	lw	a2,8(a0)
10007696:	00c9e6b3          	or	a3,s3,a2
1000769a:	892e                	mv	s2,a1
1000769c:	cae1                	beqz	a3,1000776c <core::fmt::Formatter::pad+0xf4>
1000769e:	8a05                	andi	a2,a2,1
100076a0:	ca39                	beqz	a2,100076f6 <core::fmt::Formatter::pad+0x7e>
100076a2:	454c                	lw	a1,12(a0)
100076a4:	c9d9                	beqz	a1,1000773a <core::fmt::Formatter::pad+0xc2>
100076a6:	017906b3          	add	a3,s2,s7
100076aa:	0e000893          	li	a7,224
100076ae:	0f000813          	li	a6,240
100076b2:	862e                	mv	a2,a1
100076b4:	87ca                	mv	a5,s2
100076b6:	4b81                	li	s7,0
100076b8:	a811                	j	100076cc <core::fmt::Formatter::pad+0x54>
100076ba:	00178713          	addi	a4,a5,1
100076be:	417787b3          	sub	a5,a5,s7
100076c2:	167d                	addi	a2,a2,-1
100076c4:	40f70bb3          	sub	s7,a4,a5
100076c8:	87ba                	mv	a5,a4
100076ca:	ca35                	beqz	a2,1000773e <core::fmt::Formatter::pad+0xc6>
100076cc:	06d78963          	beq	a5,a3,1000773e <core::fmt::Formatter::pad+0xc6>
100076d0:	00078703          	lb	a4,0(a5)
100076d4:	fe0753e3          	bgez	a4,100076ba <core::fmt::Formatter::pad+0x42>
100076d8:	0ff77713          	zext.b	a4,a4
100076dc:	01176763          	bltu	a4,a7,100076ea <core::fmt::Formatter::pad+0x72>
100076e0:	01076863          	bltu	a4,a6,100076f0 <core::fmt::Formatter::pad+0x78>
100076e4:	00478713          	addi	a4,a5,4
100076e8:	bfd9                	j	100076be <core::fmt::Formatter::pad+0x46>
100076ea:	00278713          	addi	a4,a5,2
100076ee:	bfc1                	j	100076be <core::fmt::Formatter::pad+0x46>
100076f0:	00378713          	addi	a4,a5,3
100076f4:	b7e9                	j	100076be <core::fmt::Formatter::pad+0x46>
100076f6:	45c1                	li	a1,16
100076f8:	02bbf563          	bgeu	s7,a1,10007722 <core::fmt::Formatter::pad+0xaa>
100076fc:	4581                	li	a1,0
100076fe:	000b8f63          	beqz	s7,1000771c <core::fmt::Formatter::pad+0xa4>
10007702:	01790633          	add	a2,s2,s7
10007706:	86ca                	mv	a3,s2
10007708:	00068703          	lb	a4,0(a3)
1000770c:	0685                	addi	a3,a3,1
1000770e:	fc072713          	slti	a4,a4,-64
10007712:	00174713          	xori	a4,a4,1
10007716:	95ba                	add	a1,a1,a4
10007718:	fec698e3          	bne	a3,a2,10007708 <core::fmt::Formatter::pad+0x90>
1000771c:	02099463          	bnez	s3,10007744 <core::fmt::Formatter::pad+0xcc>
10007720:	a0b1                	j	1000776c <core::fmt::Formatter::pad+0xf4>
10007722:	84aa                	mv	s1,a0
10007724:	854a                	mv	a0,s2
10007726:	85de                	mv	a1,s7
10007728:	00000097          	auipc	ra,0x0
1000772c:	7a8080e7          	jalr	1960(ra) # 10007ed0 <core::str::count::do_count_chars>
10007730:	85aa                	mv	a1,a0
10007732:	8526                	mv	a0,s1
10007734:	00099863          	bnez	s3,10007744 <core::fmt::Formatter::pad+0xcc>
10007738:	a815                	j	1000776c <core::fmt::Formatter::pad+0xf4>
1000773a:	4b81                	li	s7,0
1000773c:	4601                	li	a2,0
1000773e:	8d91                	sub	a1,a1,a2
10007740:	02098663          	beqz	s3,1000776c <core::fmt::Formatter::pad+0xf4>
10007744:	4154                	lw	a3,4(a0)
10007746:	02d5f363          	bgeu	a1,a3,1000776c <core::fmt::Formatter::pad+0xf4>
1000774a:	01854603          	lbu	a2,24(a0)
1000774e:	ffd60713          	addi	a4,a2,-3
10007752:	00173713          	seqz	a4,a4
10007756:	177d                	addi	a4,a4,-1
10007758:	8e79                	and	a2,a2,a4
1000775a:	40b68ab3          	sub	s5,a3,a1
1000775e:	ce05                	beqz	a2,10007796 <core::fmt::Formatter::pad+0x11e>
10007760:	4585                	li	a1,1
10007762:	02b61563          	bne	a2,a1,1000778c <core::fmt::Formatter::pad+0x114>
10007766:	8656                	mv	a2,s5
10007768:	4a81                	li	s5,0
1000776a:	a035                	j	10007796 <core::fmt::Formatter::pad+0x11e>
1000776c:	510c                	lw	a1,32(a0)
1000776e:	4d48                	lw	a0,28(a0)
10007770:	45dc                	lw	a5,12(a1)
10007772:	85ca                	mv	a1,s2
10007774:	865e                	mv	a2,s7
10007776:	50b2                	lw	ra,44(sp)
10007778:	5422                	lw	s0,40(sp)
1000777a:	5492                	lw	s1,36(sp)
1000777c:	5902                	lw	s2,32(sp)
1000777e:	49f2                	lw	s3,28(sp)
10007780:	4a62                	lw	s4,24(sp)
10007782:	4ad2                	lw	s5,20(sp)
10007784:	4b42                	lw	s6,16(sp)
10007786:	4bb2                	lw	s7,12(sp)
10007788:	6145                	addi	sp,sp,48
1000778a:	8782                	jr	a5
1000778c:	001ad613          	srli	a2,s5,0x1
10007790:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc92d8>
10007792:	001ada93          	srli	s5,s5,0x1
10007796:	01052983          	lw	s3,16(a0)
1000779a:	01c52a03          	lw	s4,28(a0)
1000779e:	02052b03          	lw	s6,32(a0)
100077a2:	00160493          	addi	s1,a2,1
100077a6:	14fd                	addi	s1,s1,-1
100077a8:	c881                	beqz	s1,100077b8 <core::fmt::Formatter::pad+0x140>
100077aa:	010b2603          	lw	a2,16(s6)
100077ae:	8552                	mv	a0,s4
100077b0:	85ce                	mv	a1,s3
100077b2:	9602                	jalr	a2
100077b4:	d96d                	beqz	a0,100077a6 <core::fmt::Formatter::pad+0x12e>
100077b6:	a801                	j	100077c6 <core::fmt::Formatter::pad+0x14e>
100077b8:	00cb2683          	lw	a3,12(s6)
100077bc:	8552                	mv	a0,s4
100077be:	85ca                	mv	a1,s2
100077c0:	865e                	mv	a2,s7
100077c2:	9682                	jalr	a3
100077c4:	c119                	beqz	a0,100077ca <core::fmt::Formatter::pad+0x152>
100077c6:	4505                	li	a0,1
100077c8:	a025                	j	100077f0 <core::fmt::Formatter::pad+0x178>
100077ca:	41500933          	neg	s2,s5
100077ce:	5bfd                	li	s7,-1
100077d0:	54fd                	li	s1,-1
100077d2:	00990533          	add	a0,s2,s1
100077d6:	01750a63          	beq	a0,s7,100077ea <core::fmt::Formatter::pad+0x172>
100077da:	010b2603          	lw	a2,16(s6)
100077de:	8552                	mv	a0,s4
100077e0:	85ce                	mv	a1,s3
100077e2:	9602                	jalr	a2
100077e4:	0485                	addi	s1,s1,1
100077e6:	d575                	beqz	a0,100077d2 <core::fmt::Formatter::pad+0x15a>
100077e8:	a011                	j	100077ec <core::fmt::Formatter::pad+0x174>
100077ea:	84d6                	mv	s1,s5
100077ec:	0154b533          	sltu	a0,s1,s5
100077f0:	50b2                	lw	ra,44(sp)
100077f2:	5422                	lw	s0,40(sp)
100077f4:	5492                	lw	s1,36(sp)
100077f6:	5902                	lw	s2,32(sp)
100077f8:	49f2                	lw	s3,28(sp)
100077fa:	4a62                	lw	s4,24(sp)
100077fc:	4ad2                	lw	s5,20(sp)
100077fe:	4b42                	lw	s6,16(sp)
10007800:	4bb2                	lw	s7,12(sp)
10007802:	6145                	addi	sp,sp,48
10007804:	8082                	ret

10007806 <core::fmt::Formatter::write_str>:
10007806:	1141                	addi	sp,sp,-16
10007808:	c606                	sw	ra,12(sp)
1000780a:	c422                	sw	s0,8(sp)
1000780c:	0800                	addi	s0,sp,16
1000780e:	5114                	lw	a3,32(a0)
10007810:	4d48                	lw	a0,28(a0)
10007812:	46dc                	lw	a5,12(a3)
10007814:	40b2                	lw	ra,12(sp)
10007816:	4422                	lw	s0,8(sp)
10007818:	0141                	addi	sp,sp,16
1000781a:	8782                	jr	a5

1000781c <core::fmt::Formatter::debug_struct_field2_finish>:
1000781c:	7139                	addi	sp,sp,-64
1000781e:	de06                	sw	ra,60(sp)
10007820:	dc22                	sw	s0,56(sp)
10007822:	da26                	sw	s1,52(sp)
10007824:	d84a                	sw	s2,48(sp)
10007826:	d64e                	sw	s3,44(sp)
10007828:	d452                	sw	s4,40(sp)
1000782a:	d256                	sw	s5,36(sp)
1000782c:	d05a                	sw	s6,32(sp)
1000782e:	ce5e                	sw	s7,28(sp)
10007830:	cc62                	sw	s8,24(sp)
10007832:	ca66                	sw	s9,20(sp)
10007834:	0080                	addi	s0,sp,64
10007836:	8946                	mv	s2,a7
10007838:	89c2                	mv	s3,a6
1000783a:	8a3e                	mv	s4,a5
1000783c:	8aba                	mv	s5,a4
1000783e:	8b36                	mv	s6,a3
10007840:	84aa                	mv	s1,a0
10007842:	4d48                	lw	a0,28(a0)
10007844:	5094                	lw	a3,32(s1)
10007846:	00042b83          	lw	s7,0(s0)
1000784a:	00442c03          	lw	s8,4(s0)
1000784e:	00842c83          	lw	s9,8(s0)
10007852:	46d4                	lw	a3,12(a3)
10007854:	9682                	jalr	a3
10007856:	fc942623          	sw	s1,-52(s0)
1000785a:	fca40823          	sb	a0,-48(s0)
1000785e:	fc0408a3          	sb	zero,-47(s0)
10007862:	fcc40513          	addi	a0,s0,-52
10007866:	85da                	mv	a1,s6
10007868:	8656                	mv	a2,s5
1000786a:	86d2                	mv	a3,s4
1000786c:	874e                	mv	a4,s3
1000786e:	00000097          	auipc	ra,0x0
10007872:	812080e7          	jalr	-2030(ra) # 10007080 <core::fmt::builders::DebugStruct::field>
10007876:	fcc40513          	addi	a0,s0,-52
1000787a:	85ca                	mv	a1,s2
1000787c:	865e                	mv	a2,s7
1000787e:	86e2                	mv	a3,s8
10007880:	8766                	mv	a4,s9
10007882:	fffff097          	auipc	ra,0xfffff
10007886:	7fe080e7          	jalr	2046(ra) # 10007080 <core::fmt::builders::DebugStruct::field>
1000788a:	fd044583          	lbu	a1,-48(s0)
1000788e:	fd144603          	lbu	a2,-47(s0)
10007892:	00b66533          	or	a0,a2,a1
10007896:	ca1d                	beqz	a2,100078cc <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
10007898:	8985                	andi	a1,a1,1
1000789a:	e98d                	bnez	a1,100078cc <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
1000789c:	fcc42503          	lw	a0,-52(s0)
100078a0:	01454583          	lbu	a1,20(a0)
100078a4:	8991                	andi	a1,a1,4
100078a6:	e991                	bnez	a1,100078ba <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
100078a8:	510c                	lw	a1,32(a0)
100078aa:	4d48                	lw	a0,28(a0)
100078ac:	45d4                	lw	a3,12(a1)
100078ae:	1000b5b7          	lui	a1,0x1000b
100078b2:	b4f58593          	addi	a1,a1,-1201 # 1000ab4f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100078b6:	4609                	li	a2,2
100078b8:	a809                	j	100078ca <core::fmt::Formatter::debug_struct_field2_finish+0xae>
100078ba:	510c                	lw	a1,32(a0)
100078bc:	4d48                	lw	a0,28(a0)
100078be:	45d4                	lw	a3,12(a1)
100078c0:	1000b5b7          	lui	a1,0x1000b
100078c4:	b4e58593          	addi	a1,a1,-1202 # 1000ab4e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100078c8:	4605                	li	a2,1
100078ca:	9682                	jalr	a3
100078cc:	8905                	andi	a0,a0,1
100078ce:	50f2                	lw	ra,60(sp)
100078d0:	5462                	lw	s0,56(sp)
100078d2:	54d2                	lw	s1,52(sp)
100078d4:	5942                	lw	s2,48(sp)
100078d6:	59b2                	lw	s3,44(sp)
100078d8:	5a22                	lw	s4,40(sp)
100078da:	5a92                	lw	s5,36(sp)
100078dc:	5b02                	lw	s6,32(sp)
100078de:	4bf2                	lw	s7,28(sp)
100078e0:	4c62                	lw	s8,24(sp)
100078e2:	4cd2                	lw	s9,20(sp)
100078e4:	6121                	addi	sp,sp,64
100078e6:	8082                	ret

100078e8 <core::fmt::Formatter::debug_struct_field3_finish>:
100078e8:	715d                	addi	sp,sp,-80
100078ea:	c686                	sw	ra,76(sp)
100078ec:	c4a2                	sw	s0,72(sp)
100078ee:	c2a6                	sw	s1,68(sp)
100078f0:	c0ca                	sw	s2,64(sp)
100078f2:	de4e                	sw	s3,60(sp)
100078f4:	dc52                	sw	s4,56(sp)
100078f6:	da56                	sw	s5,52(sp)
100078f8:	d85a                	sw	s6,48(sp)
100078fa:	d65e                	sw	s7,44(sp)
100078fc:	d462                	sw	s8,40(sp)
100078fe:	d266                	sw	s9,36(sp)
10007900:	d06a                	sw	s10,32(sp)
10007902:	ce6e                	sw	s11,28(sp)
10007904:	0880                	addi	s0,sp,80
10007906:	fd142023          	sw	a7,-64(s0)
1000790a:	89c2                	mv	s3,a6
1000790c:	8a3e                	mv	s4,a5
1000790e:	8aba                	mv	s5,a4
10007910:	8b36                	mv	s6,a3
10007912:	84aa                	mv	s1,a0
10007914:	4448                	lw	a0,12(s0)
10007916:	faa42e23          	sw	a0,-68(s0)
1000791a:	01042c03          	lw	s8,16(s0)
1000791e:	01442c83          	lw	s9,20(s0)
10007922:	01842d03          	lw	s10,24(s0)
10007926:	4cc8                	lw	a0,28(s1)
10007928:	5094                	lw	a3,32(s1)
1000792a:	00042d83          	lw	s11,0(s0)
1000792e:	00442903          	lw	s2,4(s0)
10007932:	00842b83          	lw	s7,8(s0)
10007936:	46d4                	lw	a3,12(a3)
10007938:	9682                	jalr	a3
1000793a:	fc942223          	sw	s1,-60(s0)
1000793e:	fca40423          	sb	a0,-56(s0)
10007942:	fc0404a3          	sb	zero,-55(s0)
10007946:	fc440513          	addi	a0,s0,-60
1000794a:	85da                	mv	a1,s6
1000794c:	8656                	mv	a2,s5
1000794e:	86d2                	mv	a3,s4
10007950:	874e                	mv	a4,s3
10007952:	fffff097          	auipc	ra,0xfffff
10007956:	72e080e7          	jalr	1838(ra) # 10007080 <core::fmt::builders::DebugStruct::field>
1000795a:	fc440513          	addi	a0,s0,-60
1000795e:	fc042583          	lw	a1,-64(s0)
10007962:	866e                	mv	a2,s11
10007964:	86ca                	mv	a3,s2
10007966:	875e                	mv	a4,s7
10007968:	fffff097          	auipc	ra,0xfffff
1000796c:	718080e7          	jalr	1816(ra) # 10007080 <core::fmt::builders::DebugStruct::field>
10007970:	fc440513          	addi	a0,s0,-60
10007974:	fbc42583          	lw	a1,-68(s0)
10007978:	8662                	mv	a2,s8
1000797a:	86e6                	mv	a3,s9
1000797c:	876a                	mv	a4,s10
1000797e:	fffff097          	auipc	ra,0xfffff
10007982:	702080e7          	jalr	1794(ra) # 10007080 <core::fmt::builders::DebugStruct::field>
10007986:	fc844583          	lbu	a1,-56(s0)
1000798a:	fc944603          	lbu	a2,-55(s0)
1000798e:	00b66533          	or	a0,a2,a1
10007992:	ca1d                	beqz	a2,100079c8 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10007994:	8985                	andi	a1,a1,1
10007996:	e98d                	bnez	a1,100079c8 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10007998:	fc442503          	lw	a0,-60(s0)
1000799c:	01454583          	lbu	a1,20(a0)
100079a0:	8991                	andi	a1,a1,4
100079a2:	e991                	bnez	a1,100079b6 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
100079a4:	510c                	lw	a1,32(a0)
100079a6:	4d48                	lw	a0,28(a0)
100079a8:	45d4                	lw	a3,12(a1)
100079aa:	1000b5b7          	lui	a1,0x1000b
100079ae:	b4f58593          	addi	a1,a1,-1201 # 1000ab4f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100079b2:	4609                	li	a2,2
100079b4:	a809                	j	100079c6 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
100079b6:	510c                	lw	a1,32(a0)
100079b8:	4d48                	lw	a0,28(a0)
100079ba:	45d4                	lw	a3,12(a1)
100079bc:	1000b5b7          	lui	a1,0x1000b
100079c0:	b4e58593          	addi	a1,a1,-1202 # 1000ab4e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100079c4:	4605                	li	a2,1
100079c6:	9682                	jalr	a3
100079c8:	8905                	andi	a0,a0,1
100079ca:	40b6                	lw	ra,76(sp)
100079cc:	4426                	lw	s0,72(sp)
100079ce:	4496                	lw	s1,68(sp)
100079d0:	4906                	lw	s2,64(sp)
100079d2:	59f2                	lw	s3,60(sp)
100079d4:	5a62                	lw	s4,56(sp)
100079d6:	5ad2                	lw	s5,52(sp)
100079d8:	5b42                	lw	s6,48(sp)
100079da:	5bb2                	lw	s7,44(sp)
100079dc:	5c22                	lw	s8,40(sp)
100079de:	5c92                	lw	s9,36(sp)
100079e0:	5d02                	lw	s10,32(sp)
100079e2:	4df2                	lw	s11,28(sp)
100079e4:	6161                	addi	sp,sp,80
100079e6:	8082                	ret

100079e8 <core::fmt::Formatter::debug_tuple_field1_finish>:
100079e8:	711d                	addi	sp,sp,-96
100079ea:	ce86                	sw	ra,92(sp)
100079ec:	cca2                	sw	s0,88(sp)
100079ee:	caa6                	sw	s1,84(sp)
100079f0:	c8ca                	sw	s2,80(sp)
100079f2:	c6ce                	sw	s3,76(sp)
100079f4:	c4d2                	sw	s4,72(sp)
100079f6:	c2d6                	sw	s5,68(sp)
100079f8:	c0da                	sw	s6,64(sp)
100079fa:	de5e                	sw	s7,60(sp)
100079fc:	dc62                	sw	s8,56(sp)
100079fe:	1080                	addi	s0,sp,96
10007a00:	8aba                	mv	s5,a4
10007a02:	8a36                	mv	s4,a3
10007a04:	8932                	mv	s2,a2
10007a06:	8b2a                	mv	s6,a0
10007a08:	02052b83          	lw	s7,32(a0)
10007a0c:	01c52c03          	lw	s8,28(a0)
10007a10:	00cba483          	lw	s1,12(s7)
10007a14:	8562                	mv	a0,s8
10007a16:	9482                	jalr	s1
10007a18:	4985                	li	s3,1
10007a1a:	cd11                	beqz	a0,10007a36 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
10007a1c:	854e                	mv	a0,s3
10007a1e:	40f6                	lw	ra,92(sp)
10007a20:	4466                	lw	s0,88(sp)
10007a22:	44d6                	lw	s1,84(sp)
10007a24:	4946                	lw	s2,80(sp)
10007a26:	49b6                	lw	s3,76(sp)
10007a28:	4a26                	lw	s4,72(sp)
10007a2a:	4a96                	lw	s5,68(sp)
10007a2c:	4b06                	lw	s6,64(sp)
10007a2e:	5bf2                	lw	s7,60(sp)
10007a30:	5c62                	lw	s8,56(sp)
10007a32:	6125                	addi	sp,sp,96
10007a34:	8082                	ret
10007a36:	014b4503          	lbu	a0,20(s6)
10007a3a:	8911                	andi	a0,a0,4
10007a3c:	e10d                	bnez	a0,10007a5e <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
10007a3e:	1000b5b7          	lui	a1,0x1000b
10007a42:	b5158593          	addi	a1,a1,-1199 # 1000ab51 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
10007a46:	4605                	li	a2,1
10007a48:	4985                	li	s3,1
10007a4a:	8562                	mv	a0,s8
10007a4c:	9482                	jalr	s1
10007a4e:	f579                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007a50:	00caa603          	lw	a2,12(s5)
10007a54:	8552                	mv	a0,s4
10007a56:	85da                	mv	a1,s6
10007a58:	9602                	jalr	a2
10007a5a:	f169                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007a5c:	a869                	j	10007af6 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
10007a5e:	1000b5b7          	lui	a1,0x1000b
10007a62:	b5258593          	addi	a1,a1,-1198 # 1000ab52 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
10007a66:	4609                	li	a2,2
10007a68:	8562                	mv	a0,s8
10007a6a:	9482                	jalr	s1
10007a6c:	f945                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007a6e:	4985                	li	s3,1
10007a70:	fb340813          	addi	a6,s0,-77
10007a74:	000b2583          	lw	a1,0(s6)
10007a78:	004b2603          	lw	a2,4(s6)
10007a7c:	008b2683          	lw	a3,8(s6)
10007a80:	00cb2703          	lw	a4,12(s6)
10007a84:	010b2783          	lw	a5,16(s6)
10007a88:	014b2483          	lw	s1,20(s6)
10007a8c:	018b2503          	lw	a0,24(s6)
10007a90:	fb842223          	sw	s8,-92(s0)
10007a94:	fb742423          	sw	s7,-88(s0)
10007a98:	fb042623          	sw	a6,-84(s0)
10007a9c:	fa440813          	addi	a6,s0,-92
10007aa0:	fab42a23          	sw	a1,-76(s0)
10007aa4:	fac42c23          	sw	a2,-72(s0)
10007aa8:	fad42e23          	sw	a3,-68(s0)
10007aac:	fce42023          	sw	a4,-64(s0)
10007ab0:	1000b5b7          	lui	a1,0x1000b
10007ab4:	b2c58593          	addi	a1,a1,-1236 # 1000ab2c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007ab8:	00caa603          	lw	a2,12(s5)
10007abc:	fb3409a3          	sb	s3,-77(s0)
10007ac0:	fcf42223          	sw	a5,-60(s0)
10007ac4:	fc942423          	sw	s1,-56(s0)
10007ac8:	fca42623          	sw	a0,-52(s0)
10007acc:	fd042823          	sw	a6,-48(s0)
10007ad0:	fcb42a23          	sw	a1,-44(s0)
10007ad4:	fb440593          	addi	a1,s0,-76
10007ad8:	8552                	mv	a0,s4
10007ada:	9602                	jalr	a2
10007adc:	f121                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007ade:	fd442583          	lw	a1,-44(s0)
10007ae2:	fd042503          	lw	a0,-48(s0)
10007ae6:	45d4                	lw	a3,12(a1)
10007ae8:	1000b5b7          	lui	a1,0x1000b
10007aec:	b4c58593          	addi	a1,a1,-1204 # 1000ab4c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10007af0:	4609                	li	a2,2
10007af2:	9682                	jalr	a3
10007af4:	f505                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007af6:	02091363          	bnez	s2,10007b1c <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10007afa:	014b4503          	lbu	a0,20(s6)
10007afe:	8911                	andi	a0,a0,4
10007b00:	ed11                	bnez	a0,10007b1c <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10007b02:	020b2583          	lw	a1,32(s6)
10007b06:	01cb2503          	lw	a0,28(s6)
10007b0a:	45d4                	lw	a3,12(a1)
10007b0c:	1000b5b7          	lui	a1,0x1000b
10007b10:	b5458593          	addi	a1,a1,-1196 # 1000ab54 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
10007b14:	4605                	li	a2,1
10007b16:	4985                	li	s3,1
10007b18:	9682                	jalr	a3
10007b1a:	f109                	bnez	a0,10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007b1c:	020b2583          	lw	a1,32(s6)
10007b20:	01cb2503          	lw	a0,28(s6)
10007b24:	45d4                	lw	a3,12(a1)
10007b26:	1000b5b7          	lui	a1,0x1000b
10007b2a:	a6458593          	addi	a1,a1,-1436 # 1000aa64 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
10007b2e:	4605                	li	a2,1
10007b30:	9682                	jalr	a3
10007b32:	89aa                	mv	s3,a0
10007b34:	b5e5                	j	10007a1c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

10007b36 <<str as core::fmt::Debug>::fmt>:
10007b36:	711d                	addi	sp,sp,-96
10007b38:	ce86                	sw	ra,92(sp)
10007b3a:	cca2                	sw	s0,88(sp)
10007b3c:	caa6                	sw	s1,84(sp)
10007b3e:	c8ca                	sw	s2,80(sp)
10007b40:	c6ce                	sw	s3,76(sp)
10007b42:	c4d2                	sw	s4,72(sp)
10007b44:	c2d6                	sw	s5,68(sp)
10007b46:	c0da                	sw	s6,64(sp)
10007b48:	de5e                	sw	s7,60(sp)
10007b4a:	dc62                	sw	s8,56(sp)
10007b4c:	da66                	sw	s9,52(sp)
10007b4e:	d86a                	sw	s10,48(sp)
10007b50:	d66e                	sw	s11,44(sp)
10007b52:	1080                	addi	s0,sp,96
10007b54:	8aae                	mv	s5,a1
10007b56:	5204                	lw	s1,32(a2)
10007b58:	01c62a03          	lw	s4,28(a2)
10007b5c:	0104ac83          	lw	s9,16(s1)
10007b60:	8c2a                	mv	s8,a0
10007b62:	02200593          	li	a1,34
10007b66:	8552                	mv	a0,s4
10007b68:	9c82                	jalr	s9
10007b6a:	4905                	li	s2,1
10007b6c:	24051f63          	bnez	a0,10007dca <<str as core::fmt::Debug>::fmt+0x294>
10007b70:	200a8d63          	beqz	s5,10007d8a <<str as core::fmt::Debug>::fmt+0x254>
10007b74:	fa942823          	sw	s1,-80(s0)
10007b78:	4b81                	li	s7,0
10007b7a:	4981                	li	s3,0
10007b7c:	41500533          	neg	a0,s5
10007b80:	faa42423          	sw	a0,-88(s0)
10007b84:	fa100d93          	li	s11,-95
10007b88:	6541                	lui	a0,0x10
10007b8a:	02200b13          	li	s6,34
10007b8e:	0505                	addi	a0,a0,1 # 10001 <.Ldebug_info0+0x24b3>
10007b90:	faa42c23          	sw	a0,-72(s0)
10007b94:	05c00913          	li	s2,92
10007b98:	fb842a23          	sw	s8,-76(s0)
10007b9c:	86d6                	mv	a3,s5
10007b9e:	a819                	j	10007bb4 <<str as core::fmt::Debug>::fmt+0x7e>
10007ba0:	4505                	li	a0,1
10007ba2:	954e                	add	a0,a0,s3
10007ba4:	fbc42583          	lw	a1,-68(s0)
10007ba8:	418586b3          	sub	a3,a1,s8
10007bac:	01a509b3          	add	s3,a0,s10
10007bb0:	22068d63          	beqz	a3,10007dea <<str as core::fmt::Debug>::fmt+0x2b4>
10007bb4:	4d01                	li	s10,0
10007bb6:	00dc07b3          	add	a5,s8,a3
10007bba:	40d005b3          	neg	a1,a3
10007bbe:	01ac0533          	add	a0,s8,s10
10007bc2:	00054603          	lbu	a2,0(a0)
10007bc6:	f8160713          	addi	a4,a2,-127
10007bca:	01b76b63          	bltu	a4,s11,10007be0 <<str as core::fmt::Debug>::fmt+0xaa>
10007bce:	01660963          	beq	a2,s6,10007be0 <<str as core::fmt::Debug>::fmt+0xaa>
10007bd2:	01260763          	beq	a2,s2,10007be0 <<str as core::fmt::Debug>::fmt+0xaa>
10007bd6:	0d05                	addi	s10,s10,1
10007bd8:	01a58533          	add	a0,a1,s10
10007bdc:	f16d                	bnez	a0,10007bbe <<str as core::fmt::Debug>::fmt+0x88>
10007bde:	a249                	j	10007d60 <<str as core::fmt::Debug>::fmt+0x22a>
10007be0:	faf42e23          	sw	a5,-68(s0)
10007be4:	00050583          	lb	a1,0(a0)
10007be8:	00150c13          	addi	s8,a0,1
10007bec:	0ff5f493          	zext.b	s1,a1
10007bf0:	0405df63          	bgez	a1,10007c4e <<str as core::fmt::Debug>::fmt+0x118>
10007bf4:	000c4603          	lbu	a2,0(s8)
10007bf8:	01f4f593          	andi	a1,s1,31
10007bfc:	00250c13          	addi	s8,a0,2
10007c00:	03f67693          	andi	a3,a2,63
10007c04:	0e000613          	li	a2,224
10007c08:	02c4eb63          	bltu	s1,a2,10007c3e <<str as core::fmt::Debug>::fmt+0x108>
10007c0c:	000c4703          	lbu	a4,0(s8)
10007c10:	00350613          	addi	a2,a0,3
10007c14:	069a                	slli	a3,a3,0x6
10007c16:	03f77713          	andi	a4,a4,63
10007c1a:	8ed9                	or	a3,a3,a4
10007c1c:	0f000713          	li	a4,240
10007c20:	02e4e363          	bltu	s1,a4,10007c46 <<str as core::fmt::Debug>::fmt+0x110>
10007c24:	00450c13          	addi	s8,a0,4
10007c28:	00064503          	lbu	a0,0(a2)
10007c2c:	05f6                	slli	a1,a1,0x1d
10007c2e:	81ad                	srli	a1,a1,0xb
10007c30:	069a                	slli	a3,a3,0x6
10007c32:	03f57513          	andi	a0,a0,63
10007c36:	8d4d                	or	a0,a0,a1
10007c38:	00a6e4b3          	or	s1,a3,a0
10007c3c:	a809                	j	10007c4e <<str as core::fmt::Debug>::fmt+0x118>
10007c3e:	059a                	slli	a1,a1,0x6
10007c40:	00d5e4b3          	or	s1,a1,a3
10007c44:	a029                	j	10007c4e <<str as core::fmt::Debug>::fmt+0x118>
10007c46:	05b2                	slli	a1,a1,0xc
10007c48:	00b6e4b3          	or	s1,a3,a1
10007c4c:	8c32                	mv	s8,a2
10007c4e:	fc040513          	addi	a0,s0,-64
10007c52:	85a6                	mv	a1,s1
10007c54:	fb842603          	lw	a2,-72(s0)
10007c58:	fffff097          	auipc	ra,0xfffff
10007c5c:	c7e080e7          	jalr	-898(ra) # 100068d6 <core::char::methods::<impl char>::escape_debug_ext>
10007c60:	fc044503          	lbu	a0,-64(s0)
10007c64:	08000593          	li	a1,128
10007c68:	0cb50e63          	beq	a0,a1,10007d44 <<str as core::fmt::Debug>::fmt+0x20e>
10007c6c:	fca44503          	lbu	a0,-54(s0)
10007c70:	fcb44583          	lbu	a1,-53(s0)
10007c74:	8d89                	sub	a1,a1,a0
10007c76:	0ff5f513          	zext.b	a0,a1
10007c7a:	4585                	li	a1,1
10007c7c:	0cb50463          	beq	a0,a1,10007d44 <<str as core::fmt::Debug>::fmt+0x20e>
10007c80:	fb942623          	sw	s9,-84(s0)
10007c84:	01a986b3          	add	a3,s3,s10
10007c88:	1976e463          	bltu	a3,s7,10007e10 <<str as core::fmt::Debug>::fmt+0x2da>
10007c8c:	fb442583          	lw	a1,-76(s0)
10007c90:	95de                	add	a1,a1,s7
10007c92:	000b8d63          	beqz	s7,10007cac <<str as core::fmt::Debug>::fmt+0x176>
10007c96:	015bf963          	bgeu	s7,s5,10007ca8 <<str as core::fmt::Debug>::fmt+0x172>
10007c9a:	00058503          	lb	a0,0(a1)
10007c9e:	fbf00613          	li	a2,-65
10007ca2:	00a64563          	blt	a2,a0,10007cac <<str as core::fmt::Debug>::fmt+0x176>
10007ca6:	a2ad                	j	10007e10 <<str as core::fmt::Debug>::fmt+0x2da>
10007ca8:	175b9463          	bne	s7,s5,10007e10 <<str as core::fmt::Debug>::fmt+0x2da>
10007cac:	c29d                	beqz	a3,10007cd2 <<str as core::fmt::Debug>::fmt+0x19c>
10007cae:	0156fd63          	bgeu	a3,s5,10007cc8 <<str as core::fmt::Debug>::fmt+0x192>
10007cb2:	fb442503          	lw	a0,-76(s0)
10007cb6:	954e                	add	a0,a0,s3
10007cb8:	956a                	add	a0,a0,s10
10007cba:	00050503          	lb	a0,0(a0)
10007cbe:	fbf00613          	li	a2,-65
10007cc2:	00a64863          	blt	a2,a0,10007cd2 <<str as core::fmt::Debug>::fmt+0x19c>
10007cc6:	a2a9                	j	10007e10 <<str as core::fmt::Debug>::fmt+0x2da>
10007cc8:	fa842503          	lw	a0,-88(s0)
10007ccc:	9536                	add	a0,a0,a3
10007cce:	14051163          	bnez	a0,10007e10 <<str as core::fmt::Debug>::fmt+0x2da>
10007cd2:	fb042503          	lw	a0,-80(s0)
10007cd6:	00c52c83          	lw	s9,12(a0)
10007cda:	41798633          	sub	a2,s3,s7
10007cde:	966a                	add	a2,a2,s10
10007ce0:	8552                	mv	a0,s4
10007ce2:	9c82                	jalr	s9
10007ce4:	12051463          	bnez	a0,10007e0c <<str as core::fmt::Debug>::fmt+0x2d6>
10007ce8:	fc044503          	lbu	a0,-64(s0)
10007cec:	08000593          	li	a1,128
10007cf0:	00b51a63          	bne	a0,a1,10007d04 <<str as core::fmt::Debug>::fmt+0x1ce>
10007cf4:	fc442583          	lw	a1,-60(s0)
10007cf8:	8552                	mv	a0,s4
10007cfa:	fac42603          	lw	a2,-84(s0)
10007cfe:	9602                	jalr	a2
10007d00:	cd09                	beqz	a0,10007d1a <<str as core::fmt::Debug>::fmt+0x1e4>
10007d02:	a229                	j	10007e0c <<str as core::fmt::Debug>::fmt+0x2d6>
10007d04:	fca44583          	lbu	a1,-54(s0)
10007d08:	fcb44603          	lbu	a2,-53(s0)
10007d0c:	8e0d                	sub	a2,a2,a1
10007d0e:	fc040513          	addi	a0,s0,-64
10007d12:	95aa                	add	a1,a1,a0
10007d14:	8552                	mv	a0,s4
10007d16:	9c82                	jalr	s9
10007d18:	e975                	bnez	a0,10007e0c <<str as core::fmt::Debug>::fmt+0x2d6>
10007d1a:	08000513          	li	a0,128
10007d1e:	00a4f463          	bgeu	s1,a0,10007d26 <<str as core::fmt::Debug>::fmt+0x1f0>
10007d22:	4b85                	li	s7,1
10007d24:	a819                	j	10007d3a <<str as core::fmt::Debug>::fmt+0x204>
10007d26:	00b4d513          	srli	a0,s1,0xb
10007d2a:	e119                	bnez	a0,10007d30 <<str as core::fmt::Debug>::fmt+0x1fa>
10007d2c:	4b89                	li	s7,2
10007d2e:	a031                	j	10007d3a <<str as core::fmt::Debug>::fmt+0x204>
10007d30:	0104d513          	srli	a0,s1,0x10
10007d34:	00a03bb3          	snez	s7,a0
10007d38:	0b8d                	addi	s7,s7,3
10007d3a:	01a98533          	add	a0,s3,s10
10007d3e:	9baa                	add	s7,s7,a0
10007d40:	fac42c83          	lw	s9,-84(s0)
10007d44:	08000513          	li	a0,128
10007d48:	e4a4ece3          	bltu	s1,a0,10007ba0 <<str as core::fmt::Debug>::fmt+0x6a>
10007d4c:	00b4d513          	srli	a0,s1,0xb
10007d50:	e119                	bnez	a0,10007d56 <<str as core::fmt::Debug>::fmt+0x220>
10007d52:	4509                	li	a0,2
10007d54:	b5b9                	j	10007ba2 <<str as core::fmt::Debug>::fmt+0x6c>
10007d56:	80c1                	srli	s1,s1,0x10
10007d58:	00903533          	snez	a0,s1
10007d5c:	050d                	addi	a0,a0,3
10007d5e:	b591                	j	10007ba2 <<str as core::fmt::Debug>::fmt+0x6c>
10007d60:	96ce                	add	a3,a3,s3
10007d62:	fb442c03          	lw	s8,-76(s0)
10007d66:	0976e863          	bltu	a3,s7,10007df6 <<str as core::fmt::Debug>::fmt+0x2c0>
10007d6a:	4905                	li	s2,1
10007d6c:	fb042483          	lw	s1,-80(s0)
10007d70:	020b8263          	beqz	s7,10007d94 <<str as core::fmt::Debug>::fmt+0x25e>
10007d74:	015bfe63          	bgeu	s7,s5,10007d90 <<str as core::fmt::Debug>::fmt+0x25a>
10007d78:	017c0533          	add	a0,s8,s7
10007d7c:	00050503          	lb	a0,0(a0)
10007d80:	fbf00593          	li	a1,-65
10007d84:	00a5c863          	blt	a1,a0,10007d94 <<str as core::fmt::Debug>::fmt+0x25e>
10007d88:	a0bd                	j	10007df6 <<str as core::fmt::Debug>::fmt+0x2c0>
10007d8a:	4681                	li	a3,0
10007d8c:	4b81                	li	s7,0
10007d8e:	a00d                	j	10007db0 <<str as core::fmt::Debug>::fmt+0x27a>
10007d90:	075b9363          	bne	s7,s5,10007df6 <<str as core::fmt::Debug>::fmt+0x2c0>
10007d94:	ce91                	beqz	a3,10007db0 <<str as core::fmt::Debug>::fmt+0x27a>
10007d96:	0156fb63          	bgeu	a3,s5,10007dac <<str as core::fmt::Debug>::fmt+0x276>
10007d9a:	00dc0533          	add	a0,s8,a3
10007d9e:	00050503          	lb	a0,0(a0)
10007da2:	fbf00593          	li	a1,-65
10007da6:	00a5c563          	blt	a1,a0,10007db0 <<str as core::fmt::Debug>::fmt+0x27a>
10007daa:	a0b1                	j	10007df6 <<str as core::fmt::Debug>::fmt+0x2c0>
10007dac:	05569563          	bne	a3,s5,10007df6 <<str as core::fmt::Debug>::fmt+0x2c0>
10007db0:	44d8                	lw	a4,12(s1)
10007db2:	41768633          	sub	a2,a3,s7
10007db6:	017c05b3          	add	a1,s8,s7
10007dba:	8552                	mv	a0,s4
10007dbc:	9702                	jalr	a4
10007dbe:	e511                	bnez	a0,10007dca <<str as core::fmt::Debug>::fmt+0x294>
10007dc0:	02200593          	li	a1,34
10007dc4:	8552                	mv	a0,s4
10007dc6:	9c82                	jalr	s9
10007dc8:	892a                	mv	s2,a0
10007dca:	854a                	mv	a0,s2
10007dcc:	40f6                	lw	ra,92(sp)
10007dce:	4466                	lw	s0,88(sp)
10007dd0:	44d6                	lw	s1,84(sp)
10007dd2:	4946                	lw	s2,80(sp)
10007dd4:	49b6                	lw	s3,76(sp)
10007dd6:	4a26                	lw	s4,72(sp)
10007dd8:	4a96                	lw	s5,68(sp)
10007dda:	4b06                	lw	s6,64(sp)
10007ddc:	5bf2                	lw	s7,60(sp)
10007dde:	5c62                	lw	s8,56(sp)
10007de0:	5cd2                	lw	s9,52(sp)
10007de2:	5d42                	lw	s10,48(sp)
10007de4:	5db2                	lw	s11,44(sp)
10007de6:	6125                	addi	sp,sp,96
10007de8:	8082                	ret
10007dea:	01a506b3          	add	a3,a0,s10
10007dee:	fb442c03          	lw	s8,-76(s0)
10007df2:	f776fce3          	bgeu	a3,s7,10007d6a <<str as core::fmt::Debug>::fmt+0x234>
10007df6:	1000b737          	lui	a4,0x1000b
10007dfa:	c4c70713          	addi	a4,a4,-948 # 1000ac4c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
10007dfe:	8562                	mv	a0,s8
10007e00:	85d6                	mv	a1,s5
10007e02:	865e                	mv	a2,s7
10007e04:	00000097          	auipc	ra,0x0
10007e08:	260080e7          	jalr	608(ra) # 10008064 <core::str::slice_error_fail>
10007e0c:	4905                	li	s2,1
10007e0e:	bf75                	j	10007dca <<str as core::fmt::Debug>::fmt+0x294>
10007e10:	1000b737          	lui	a4,0x1000b
10007e14:	c3c70713          	addi	a4,a4,-964 # 1000ac3c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
10007e18:	fb442503          	lw	a0,-76(s0)
10007e1c:	85d6                	mv	a1,s5
10007e1e:	865e                	mv	a2,s7
10007e20:	00000097          	auipc	ra,0x0
10007e24:	244080e7          	jalr	580(ra) # 10008064 <core::str::slice_error_fail>

10007e28 <<char as core::fmt::Debug>::fmt>:
10007e28:	7179                	addi	sp,sp,-48
10007e2a:	d606                	sw	ra,44(sp)
10007e2c:	d422                	sw	s0,40(sp)
10007e2e:	d226                	sw	s1,36(sp)
10007e30:	d04a                	sw	s2,32(sp)
10007e32:	ce4e                	sw	s3,28(sp)
10007e34:	cc52                	sw	s4,24(sp)
10007e36:	1800                	addi	s0,sp,48
10007e38:	0205aa03          	lw	s4,32(a1)
10007e3c:	01c5a903          	lw	s2,28(a1)
10007e40:	010a2983          	lw	s3,16(s4)
10007e44:	84aa                	mv	s1,a0
10007e46:	02700593          	li	a1,39
10007e4a:	854a                	mv	a0,s2
10007e4c:	9982                	jalr	s3
10007e4e:	c119                	beqz	a0,10007e54 <<char as core::fmt::Debug>::fmt+0x2c>
10007e50:	4505                	li	a0,1
10007e52:	a0b9                	j	10007ea0 <<char as core::fmt::Debug>::fmt+0x78>
10007e54:	408c                	lw	a1,0(s1)
10007e56:	fdc40513          	addi	a0,s0,-36
10007e5a:	10100613          	li	a2,257
10007e5e:	fdc40493          	addi	s1,s0,-36
10007e62:	fffff097          	auipc	ra,0xfffff
10007e66:	a74080e7          	jalr	-1420(ra) # 100068d6 <core::char::methods::<impl char>::escape_debug_ext>
10007e6a:	fdc44503          	lbu	a0,-36(s0)
10007e6e:	08000593          	li	a1,128
10007e72:	00b51863          	bne	a0,a1,10007e82 <<char as core::fmt::Debug>::fmt+0x5a>
10007e76:	fe042583          	lw	a1,-32(s0)
10007e7a:	854a                	mv	a0,s2
10007e7c:	9982                	jalr	s3
10007e7e:	f969                	bnez	a0,10007e50 <<char as core::fmt::Debug>::fmt+0x28>
10007e80:	a821                	j	10007e98 <<char as core::fmt::Debug>::fmt+0x70>
10007e82:	fe644583          	lbu	a1,-26(s0)
10007e86:	fe744603          	lbu	a2,-25(s0)
10007e8a:	00ca2683          	lw	a3,12(s4)
10007e8e:	8e0d                	sub	a2,a2,a1
10007e90:	95a6                	add	a1,a1,s1
10007e92:	854a                	mv	a0,s2
10007e94:	9682                	jalr	a3
10007e96:	fd4d                	bnez	a0,10007e50 <<char as core::fmt::Debug>::fmt+0x28>
10007e98:	02700593          	li	a1,39
10007e9c:	854a                	mv	a0,s2
10007e9e:	9982                	jalr	s3
10007ea0:	50b2                	lw	ra,44(sp)
10007ea2:	5422                	lw	s0,40(sp)
10007ea4:	5492                	lw	s1,36(sp)
10007ea6:	5902                	lw	s2,32(sp)
10007ea8:	49f2                	lw	s3,28(sp)
10007eaa:	4a62                	lw	s4,24(sp)
10007eac:	6145                	addi	sp,sp,48
10007eae:	8082                	ret

10007eb0 <core::slice::index::slice_end_index_len_fail>:
10007eb0:	1141                	addi	sp,sp,-16
10007eb2:	c606                	sw	ra,12(sp)
10007eb4:	c422                	sw	s0,8(sp)
10007eb6:	0800                	addi	s0,sp,16
10007eb8:	00001097          	auipc	ra,0x1
10007ebc:	bc2080e7          	jalr	-1086(ra) # 10008a7a <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

10007ec0 <core::slice::index::slice_index_order_fail>:
10007ec0:	1141                	addi	sp,sp,-16
10007ec2:	c606                	sw	ra,12(sp)
10007ec4:	c422                	sw	s0,8(sp)
10007ec6:	0800                	addi	s0,sp,16
10007ec8:	00001097          	auipc	ra,0x1
10007ecc:	c12080e7          	jalr	-1006(ra) # 10008ada <core::slice::index::slice_index_order_fail::do_panic::runtime>

10007ed0 <core::str::count::do_count_chars>:
10007ed0:	1141                	addi	sp,sp,-16
10007ed2:	c606                	sw	ra,12(sp)
10007ed4:	c422                	sw	s0,8(sp)
10007ed6:	c226                	sw	s1,4(sp)
10007ed8:	0800                	addi	s0,sp,16
10007eda:	862a                	mv	a2,a0
10007edc:	050d                	addi	a0,a0,3
10007ede:	9971                	andi	a0,a0,-4
10007ee0:	40c507b3          	sub	a5,a0,a2
10007ee4:	02f5f463          	bgeu	a1,a5,10007f0c <core::str::count::do_count_chars+0x3c>
10007ee8:	4501                	li	a0,0
10007eea:	cd81                	beqz	a1,10007f02 <core::str::count::do_count_chars+0x32>
10007eec:	95b2                	add	a1,a1,a2
10007eee:	00060683          	lb	a3,0(a2)
10007ef2:	0605                	addi	a2,a2,1
10007ef4:	fc06a693          	slti	a3,a3,-64
10007ef8:	0016c693          	xori	a3,a3,1
10007efc:	9536                	add	a0,a0,a3
10007efe:	feb618e3          	bne	a2,a1,10007eee <core::str::count::do_count_chars+0x1e>
10007f02:	40b2                	lw	ra,12(sp)
10007f04:	4422                	lw	s0,8(sp)
10007f06:	4492                	lw	s1,4(sp)
10007f08:	0141                	addi	sp,sp,16
10007f0a:	8082                	ret
10007f0c:	40f586b3          	sub	a3,a1,a5
10007f10:	0026d293          	srli	t0,a3,0x2
10007f14:	fc028ae3          	beqz	t0,10007ee8 <core::str::count::do_count_chars+0x18>
10007f18:	97b2                	add	a5,a5,a2
10007f1a:	0036f593          	andi	a1,a3,3
10007f1e:	00c51463          	bne	a0,a2,10007f26 <core::str::count::do_count_chars+0x56>
10007f22:	4501                	li	a0,0
10007f24:	a821                	j	10007f3c <core::str::count::do_count_chars+0x6c>
10007f26:	4501                	li	a0,0
10007f28:	00060703          	lb	a4,0(a2)
10007f2c:	0605                	addi	a2,a2,1
10007f2e:	fc072713          	slti	a4,a4,-64
10007f32:	00174713          	xori	a4,a4,1
10007f36:	953a                	add	a0,a0,a4
10007f38:	fef618e3          	bne	a2,a5,10007f28 <core::str::count::do_count_chars+0x58>
10007f3c:	4601                	li	a2,0
10007f3e:	cd89                	beqz	a1,10007f58 <core::str::count::do_count_chars+0x88>
10007f40:	9af1                	andi	a3,a3,-4
10007f42:	96be                	add	a3,a3,a5
10007f44:	00068703          	lb	a4,0(a3)
10007f48:	15fd                	addi	a1,a1,-1
10007f4a:	fc072713          	slti	a4,a4,-64
10007f4e:	00174713          	xori	a4,a4,1
10007f52:	963a                	add	a2,a2,a4
10007f54:	0685                	addi	a3,a3,1
10007f56:	f5fd                	bnez	a1,10007f44 <core::str::count::do_count_chars+0x74>
10007f58:	010105b7          	lui	a1,0x1010
10007f5c:	00ff06b7          	lui	a3,0xff0
10007f60:	9532                	add	a0,a0,a2
10007f62:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10007f66:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa93d6>
10007f6a:	4811                	li	a6,4
10007f6c:	a025                	j	10007f94 <core::str::count::do_count_chars+0xc4>
10007f6e:	005387b3          	add	a5,t2,t0
10007f72:	406e02b3          	sub	t0,t3,t1
10007f76:	00337593          	andi	a1,t1,3
10007f7a:	011ff633          	and	a2,t6,a7
10007f7e:	008fd693          	srli	a3,t6,0x8
10007f82:	0116f6b3          	and	a3,a3,a7
10007f86:	9636                	add	a2,a2,a3
10007f88:	01061693          	slli	a3,a2,0x10
10007f8c:	9636                	add	a2,a2,a3
10007f8e:	8241                	srli	a2,a2,0x10
10007f90:	9532                	add	a0,a0,a2
10007f92:	edb5                	bnez	a1,1000800e <core::str::count::do_count_chars+0x13e>
10007f94:	f60287e3          	beqz	t0,10007f02 <core::str::count::do_count_chars+0x32>
10007f98:	8e16                	mv	t3,t0
10007f9a:	83be                	mv	t2,a5
10007f9c:	0c000593          	li	a1,192
10007fa0:	8316                	mv	t1,t0
10007fa2:	00b2e463          	bltu	t0,a1,10007faa <core::str::count::do_count_chars+0xda>
10007fa6:	0c000313          	li	t1,192
10007faa:	00231293          	slli	t0,t1,0x2
10007fae:	4f81                	li	t6,0
10007fb0:	fb0e6fe3          	bltu	t3,a6,10007f6e <core::str::count::do_count_chars+0x9e>
10007fb4:	3f02f593          	andi	a1,t0,1008
10007fb8:	00b38eb3          	add	t4,t2,a1
10007fbc:	879e                	mv	a5,t2
10007fbe:	4394                	lw	a3,0(a5)
10007fc0:	43cc                	lw	a1,4(a5)
10007fc2:	4790                	lw	a2,8(a5)
10007fc4:	47d8                	lw	a4,12(a5)
10007fc6:	fff6c493          	not	s1,a3
10007fca:	8299                	srli	a3,a3,0x6
10007fcc:	809d                	srli	s1,s1,0x7
10007fce:	8ec5                	or	a3,a3,s1
10007fd0:	fff5c493          	not	s1,a1
10007fd4:	8199                	srli	a1,a1,0x6
10007fd6:	809d                	srli	s1,s1,0x7
10007fd8:	8dc5                	or	a1,a1,s1
10007fda:	fff64493          	not	s1,a2
10007fde:	8219                	srli	a2,a2,0x6
10007fe0:	809d                	srli	s1,s1,0x7
10007fe2:	8e45                	or	a2,a2,s1
10007fe4:	fff74493          	not	s1,a4
10007fe8:	8319                	srli	a4,a4,0x6
10007fea:	809d                	srli	s1,s1,0x7
10007fec:	8f45                	or	a4,a4,s1
10007fee:	01e6f6b3          	and	a3,a3,t5
10007ff2:	96fe                	add	a3,a3,t6
10007ff4:	01e5f5b3          	and	a1,a1,t5
10007ff8:	01e67633          	and	a2,a2,t5
10007ffc:	01e77fb3          	and	t6,a4,t5
10008000:	95b2                	add	a1,a1,a2
10008002:	95b6                	add	a1,a1,a3
10008004:	07c1                	addi	a5,a5,16
10008006:	9fae                	add	t6,t6,a1
10008008:	fbd79be3          	bne	a5,t4,10007fbe <core::str::count::do_count_chars+0xee>
1000800c:	b78d                	j	10007f6e <core::str::count::do_count_chars+0x9e>
1000800e:	4581                	li	a1,0
10008010:	0fc37613          	andi	a2,t1,252
10008014:	060a                	slli	a2,a2,0x2
10008016:	93b2                	add	t2,t2,a2
10008018:	0c0e3613          	sltiu	a2,t3,192
1000801c:	40c00633          	neg	a2,a2
10008020:	00ce7633          	and	a2,t3,a2
10008024:	8a0d                	andi	a2,a2,3
10008026:	00261693          	slli	a3,a2,0x2
1000802a:	0003a603          	lw	a2,0(t2)
1000802e:	0391                	addi	t2,t2,4
10008030:	fff64713          	not	a4,a2
10008034:	8219                	srli	a2,a2,0x6
10008036:	831d                	srli	a4,a4,0x7
10008038:	8e59                	or	a2,a2,a4
1000803a:	01e67633          	and	a2,a2,t5
1000803e:	16f1                	addi	a3,a3,-4
10008040:	95b2                	add	a1,a1,a2
10008042:	f6e5                	bnez	a3,1000802a <core::str::count::do_count_chars+0x15a>
10008044:	0115f633          	and	a2,a1,a7
10008048:	81a1                	srli	a1,a1,0x8
1000804a:	0115f5b3          	and	a1,a1,a7
1000804e:	95b2                	add	a1,a1,a2
10008050:	01059613          	slli	a2,a1,0x10
10008054:	95b2                	add	a1,a1,a2
10008056:	81c1                	srli	a1,a1,0x10
10008058:	952e                	add	a0,a0,a1
1000805a:	40b2                	lw	ra,12(sp)
1000805c:	4422                	lw	s0,8(sp)
1000805e:	4492                	lw	s1,4(sp)
10008060:	0141                	addi	sp,sp,16
10008062:	8082                	ret

10008064 <core::str::slice_error_fail>:
10008064:	1141                	addi	sp,sp,-16
10008066:	c606                	sw	ra,12(sp)
10008068:	c422                	sw	s0,8(sp)
1000806a:	0800                	addi	s0,sp,16
1000806c:	00000097          	auipc	ra,0x0
10008070:	008080e7          	jalr	8(ra) # 10008074 <core::str::slice_error_fail_rt>

10008074 <core::str::slice_error_fail_rt>:
10008074:	7159                	addi	sp,sp,-112
10008076:	d686                	sw	ra,108(sp)
10008078:	d4a2                	sw	s0,104(sp)
1000807a:	1880                	addi	s0,sp,112
1000807c:	f8c42823          	sw	a2,-112(s0)
10008080:	10100793          	li	a5,257
10008084:	f8d42a23          	sw	a3,-108(s0)
10008088:	02f5e163          	bltu	a1,a5,100080aa <core::str::slice_error_fail_rt+0x36>
1000808c:	10050783          	lb	a5,256(a0)
10008090:	fbf00813          	li	a6,-65
10008094:	02f85763          	bge	a6,a5,100080c2 <core::str::slice_error_fail_rt+0x4e>
10008098:	10000293          	li	t0,256
1000809c:	005507b3          	add	a5,a0,t0
100080a0:	00078783          	lb	a5,0(a5)
100080a4:	02f85b63          	bge	a6,a5,100080da <core::str::slice_error_fail_rt+0x66>
100080a8:	a8a9                	j	10008102 <core::str::slice_error_fail_rt+0x8e>
100080aa:	4885                	li	a7,1
100080ac:	f8a42c23          	sw	a0,-104(s0)
100080b0:	f8b42e23          	sw	a1,-100(s0)
100080b4:	fb142023          	sw	a7,-96(s0)
100080b8:	fa042223          	sw	zero,-92(s0)
100080bc:	06c5f263          	bgeu	a1,a2,10008120 <core::str::slice_error_fail_rt+0xac>
100080c0:	a8e1                	j	10008198 <core::str::slice_error_fail_rt+0x124>
100080c2:	0ff50783          	lb	a5,255(a0)
100080c6:	02f85063          	bge	a6,a5,100080e6 <core::str::slice_error_fail_rt+0x72>
100080ca:	0ff00293          	li	t0,255
100080ce:	005507b3          	add	a5,a0,t0
100080d2:	00078783          	lb	a5,0(a5)
100080d6:	02f84663          	blt	a6,a5,10008102 <core::str::slice_error_fail_rt+0x8e>
100080da:	4601                	li	a2,0
100080dc:	8696                	mv	a3,t0
100080de:	00000097          	auipc	ra,0x0
100080e2:	f86080e7          	jalr	-122(ra) # 10008064 <core::str::slice_error_fail>
100080e6:	0fe50783          	lb	a5,254(a0)
100080ea:	fc07a793          	slti	a5,a5,-64
100080ee:	0017c793          	xori	a5,a5,1
100080f2:	0fd78293          	addi	t0,a5,253
100080f6:	005507b3          	add	a5,a0,t0
100080fa:	00078783          	lb	a5,0(a5)
100080fe:	fcf85ee3          	bge	a6,a5,100080da <core::str::slice_error_fail_rt+0x66>
10008102:	4815                	li	a6,5
10008104:	1000b8b7          	lui	a7,0x1000b
10008108:	c7788893          	addi	a7,a7,-905 # 1000ac77 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
1000810c:	f8a42c23          	sw	a0,-104(s0)
10008110:	f8542e23          	sw	t0,-100(s0)
10008114:	fb142023          	sw	a7,-96(s0)
10008118:	fb042223          	sw	a6,-92(s0)
1000811c:	06c5ee63          	bltu	a1,a2,10008198 <core::str::slice_error_fail_rt+0x124>
10008120:	06d5ec63          	bltu	a1,a3,10008198 <core::str::slice_error_fail_rt+0x124>
10008124:	0ec6f163          	bgeu	a3,a2,10008206 <core::str::slice_error_fail_rt+0x192>
10008128:	f9040513          	addi	a0,s0,-112
1000812c:	100085b7          	lui	a1,0x10008
10008130:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008134:	f9440613          	addi	a2,s0,-108
10008138:	f9840813          	addi	a6,s0,-104
1000813c:	100097b7          	lui	a5,0x10009
10008140:	a5c78793          	addi	a5,a5,-1444 # 10008a5c <<&T as core::fmt::Display>::fmt>
10008144:	fa040693          	addi	a3,s0,-96
10008148:	1000b8b7          	lui	a7,0x1000b
1000814c:	c8c88893          	addi	a7,a7,-884 # 1000ac8c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
10008150:	fca42823          	sw	a0,-48(s0)
10008154:	fcb42a23          	sw	a1,-44(s0)
10008158:	fcc42c23          	sw	a2,-40(s0)
1000815c:	fcb42e23          	sw	a1,-36(s0)
10008160:	4511                	li	a0,4
10008162:	fc042423          	sw	zero,-56(s0)
10008166:	ff042023          	sw	a6,-32(s0)
1000816a:	fef42223          	sw	a5,-28(s0)
1000816e:	fed42423          	sw	a3,-24(s0)
10008172:	fef42623          	sw	a5,-20(s0)
10008176:	fd040593          	addi	a1,s0,-48
1000817a:	fb142c23          	sw	a7,-72(s0)
1000817e:	faa42e23          	sw	a0,-68(s0)
10008182:	fcb42023          	sw	a1,-64(s0)
10008186:	fca42223          	sw	a0,-60(s0)
1000818a:	fb840513          	addi	a0,s0,-72
1000818e:	85ba                	mv	a1,a4
10008190:	fffff097          	auipc	ra,0xfffff
10008194:	ab0080e7          	jalr	-1360(ra) # 10006c40 <core::panicking::panic_fmt>
10008198:	00c5e363          	bltu	a1,a2,1000819e <core::str::slice_error_fail_rt+0x12a>
1000819c:	8636                	mv	a2,a3
1000819e:	fac42823          	sw	a2,-80(s0)
100081a2:	fb040813          	addi	a6,s0,-80
100081a6:	100088b7          	lui	a7,0x10008
100081aa:	6fe88893          	addi	a7,a7,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100081ae:	f9840613          	addi	a2,s0,-104
100081b2:	100096b7          	lui	a3,0x10009
100081b6:	a5c68693          	addi	a3,a3,-1444 # 10008a5c <<&T as core::fmt::Display>::fmt>
100081ba:	fa040793          	addi	a5,s0,-96
100081be:	1000b537          	lui	a0,0x1000b
100081c2:	d2450513          	addi	a0,a0,-732 # 1000ad24 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
100081c6:	458d                	li	a1,3
100081c8:	fc042423          	sw	zero,-56(s0)
100081cc:	fd042823          	sw	a6,-48(s0)
100081d0:	fd142a23          	sw	a7,-44(s0)
100081d4:	fcc42c23          	sw	a2,-40(s0)
100081d8:	fcd42e23          	sw	a3,-36(s0)
100081dc:	fef42023          	sw	a5,-32(s0)
100081e0:	fed42223          	sw	a3,-28(s0)
100081e4:	fd040613          	addi	a2,s0,-48
100081e8:	faa42c23          	sw	a0,-72(s0)
100081ec:	fab42e23          	sw	a1,-68(s0)
100081f0:	fcc42023          	sw	a2,-64(s0)
100081f4:	fcb42223          	sw	a1,-60(s0)
100081f8:	fb840513          	addi	a0,s0,-72
100081fc:	85ba                	mv	a1,a4
100081fe:	fffff097          	auipc	ra,0xfffff
10008202:	a42080e7          	jalr	-1470(ra) # 10006c40 <core::panicking::panic_fmt>
10008206:	ce19                	beqz	a2,10008224 <core::str::slice_error_fail_rt+0x1b0>
10008208:	00b67e63          	bgeu	a2,a1,10008224 <core::str::slice_error_fail_rt+0x1b0>
1000820c:	962a                	add	a2,a2,a0
1000820e:	00060683          	lb	a3,0(a2)
10008212:	fbf00793          	li	a5,-65
10008216:	f9440613          	addi	a2,s0,-108
1000821a:	00d7c463          	blt	a5,a3,10008222 <core::str::slice_error_fail_rt+0x1ae>
1000821e:	f9040613          	addi	a2,s0,-112
10008222:	4214                	lw	a3,0(a2)
10008224:	fad42423          	sw	a3,-88(s0)
10008228:	862e                	mv	a2,a1
1000822a:	02b6fa63          	bgeu	a3,a1,1000825e <core::str::slice_error_fail_rt+0x1ea>
1000822e:	ffd68613          	addi	a2,a3,-3
10008232:	00c6b7b3          	sltu	a5,a3,a2
10008236:	17fd                	addi	a5,a5,-1
10008238:	00c7f833          	and	a6,a5,a2
1000823c:	00168793          	addi	a5,a3,1
10008240:	1507ea63          	bltu	a5,a6,10008394 <core::str::slice_error_fail_rt+0x320>
10008244:	41078633          	sub	a2,a5,a6
10008248:	96aa                	add	a3,a3,a0
1000824a:	fc000893          	li	a7,-64
1000824e:	c619                	beqz	a2,1000825c <core::str::slice_error_fail_rt+0x1e8>
10008250:	00068783          	lb	a5,0(a3)
10008254:	167d                	addi	a2,a2,-1
10008256:	16fd                	addi	a3,a3,-1
10008258:	ff17cbe3          	blt	a5,a7,1000824e <core::str::slice_error_fail_rt+0x1da>
1000825c:	9642                	add	a2,a2,a6
1000825e:	00c506b3          	add	a3,a0,a2
10008262:	ea01                	bnez	a2,10008272 <core::str::slice_error_fail_rt+0x1fe>
10008264:	02b61063          	bne	a2,a1,10008284 <core::str::slice_error_fail_rt+0x210>
10008268:	853a                	mv	a0,a4
1000826a:	fffff097          	auipc	ra,0xfffff
1000826e:	9b8080e7          	jalr	-1608(ra) # 10006c22 <core::option::unwrap_failed>
10008272:	02b67363          	bgeu	a2,a1,10008298 <core::str::slice_error_fail_rt+0x224>
10008276:	00068803          	lb	a6,0(a3)
1000827a:	fbf00793          	li	a5,-65
1000827e:	ff07c3e3          	blt	a5,a6,10008264 <core::str::slice_error_fail_rt+0x1f0>
10008282:	a829                	j	1000829c <core::str::slice_error_fail_rt+0x228>
10008284:	00068583          	lb	a1,0(a3)
10008288:	0ff5f513          	zext.b	a0,a1
1000828c:	0005cd63          	bltz	a1,100082a6 <core::str::slice_error_fail_rt+0x232>
10008290:	faa42623          	sw	a0,-84(s0)
10008294:	4505                	li	a0,1
10008296:	a061                	j	1000831e <core::str::slice_error_fail_rt+0x2aa>
10008298:	fcb606e3          	beq	a2,a1,10008264 <core::str::slice_error_fail_rt+0x1f0>
1000829c:	86ae                	mv	a3,a1
1000829e:	00000097          	auipc	ra,0x0
100082a2:	dc6080e7          	jalr	-570(ra) # 10008064 <core::str::slice_error_fail>
100082a6:	0016c783          	lbu	a5,1(a3)
100082aa:	01f57593          	andi	a1,a0,31
100082ae:	0df00813          	li	a6,223
100082b2:	03f7f793          	andi	a5,a5,63
100082b6:	02a87c63          	bgeu	a6,a0,100082ee <core::str::slice_error_fail_rt+0x27a>
100082ba:	0026c803          	lbu	a6,2(a3)
100082be:	00679893          	slli	a7,a5,0x6
100082c2:	03f87793          	andi	a5,a6,63
100082c6:	0f000813          	li	a6,240
100082ca:	00f8e7b3          	or	a5,a7,a5
100082ce:	03056463          	bltu	a0,a6,100082f6 <core::str::slice_error_fail_rt+0x282>
100082d2:	0036c503          	lbu	a0,3(a3)
100082d6:	05f6                	slli	a1,a1,0x1d
100082d8:	079a                	slli	a5,a5,0x6
100082da:	81ad                	srli	a1,a1,0xb
100082dc:	03f57513          	andi	a0,a0,63
100082e0:	8d5d                	or	a0,a0,a5
100082e2:	8d4d                	or	a0,a0,a1
100082e4:	001105b7          	lui	a1,0x110
100082e8:	f8b500e3          	beq	a0,a1,10008268 <core::str::slice_error_fail_rt+0x1f4>
100082ec:	a801                	j	100082fc <core::str::slice_error_fail_rt+0x288>
100082ee:	00659513          	slli	a0,a1,0x6
100082f2:	8d5d                	or	a0,a0,a5
100082f4:	a021                	j	100082fc <core::str::slice_error_fail_rt+0x288>
100082f6:	00c59513          	slli	a0,a1,0xc
100082fa:	8d5d                	or	a0,a0,a5
100082fc:	08000593          	li	a1,128
10008300:	faa42623          	sw	a0,-84(s0)
10008304:	00b57463          	bgeu	a0,a1,1000830c <core::str::slice_error_fail_rt+0x298>
10008308:	4505                	li	a0,1
1000830a:	a811                	j	1000831e <core::str::slice_error_fail_rt+0x2aa>
1000830c:	00b55593          	srli	a1,a0,0xb
10008310:	e199                	bnez	a1,10008316 <core::str::slice_error_fail_rt+0x2a2>
10008312:	4509                	li	a0,2
10008314:	a029                	j	1000831e <core::str::slice_error_fail_rt+0x2aa>
10008316:	8141                	srli	a0,a0,0x10
10008318:	00a03533          	snez	a0,a0
1000831c:	050d                	addi	a0,a0,3
1000831e:	9532                	add	a0,a0,a2
10008320:	fa840813          	addi	a6,s0,-88
10008324:	100083b7          	lui	t2,0x10008
10008328:	6fe38393          	addi	t2,t2,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000832c:	fac40e13          	addi	t3,s0,-84
10008330:	100085b7          	lui	a1,0x10008
10008334:	e2858593          	addi	a1,a1,-472 # 10007e28 <<char as core::fmt::Debug>::fmt>
10008338:	fb040893          	addi	a7,s0,-80
1000833c:	100062b7          	lui	t0,0x10006
10008340:	73028293          	addi	t0,t0,1840 # 10006730 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
10008344:	f9840313          	addi	t1,s0,-104
10008348:	100096b7          	lui	a3,0x10009
1000834c:	a5c68693          	addi	a3,a3,-1444 # 10008a5c <<&T as core::fmt::Display>::fmt>
10008350:	fa040793          	addi	a5,s0,-96
10008354:	fac42823          	sw	a2,-80(s0)
10008358:	faa42a23          	sw	a0,-76(s0)
1000835c:	1000b537          	lui	a0,0x1000b
10008360:	ce450513          	addi	a0,a0,-796 # 1000ace4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
10008364:	fd042823          	sw	a6,-48(s0)
10008368:	fc742a23          	sw	t2,-44(s0)
1000836c:	fdc42c23          	sw	t3,-40(s0)
10008370:	fcb42e23          	sw	a1,-36(s0)
10008374:	4595                	li	a1,5
10008376:	fc042423          	sw	zero,-56(s0)
1000837a:	ff142023          	sw	a7,-32(s0)
1000837e:	fe542223          	sw	t0,-28(s0)
10008382:	fe642423          	sw	t1,-24(s0)
10008386:	fed42623          	sw	a3,-20(s0)
1000838a:	fef42823          	sw	a5,-16(s0)
1000838e:	fed42a23          	sw	a3,-12(s0)
10008392:	bd89                	j	100081e4 <core::str::slice_error_fail_rt+0x170>
10008394:	1000b637          	lui	a2,0x1000b
10008398:	d3c60613          	addi	a2,a2,-708 # 1000ad3c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
1000839c:	8542                	mv	a0,a6
1000839e:	85be                	mv	a1,a5
100083a0:	00000097          	auipc	ra,0x0
100083a4:	b20080e7          	jalr	-1248(ra) # 10007ec0 <core::slice::index::slice_index_order_fail>

100083a8 <core::unicode::printable::check>:
100083a8:	1141                	addi	sp,sp,-16
100083aa:	c606                	sw	ra,12(sp)
100083ac:	c422                	sw	s0,8(sp)
100083ae:	0800                	addi	s0,sp,16
100083b0:	4281                	li	t0,0
100083b2:	00855313          	srli	t1,a0,0x8
100083b6:	0606                	slli	a2,a2,0x1
100083b8:	00c583b3          	add	t2,a1,a2
100083bc:	0ff57e13          	zext.b	t3,a0
100083c0:	0005ce83          	lbu	t4,0(a1)
100083c4:	0015c603          	lbu	a2,1(a1)
100083c8:	0589                	addi	a1,a1,2
100083ca:	00c288b3          	add	a7,t0,a2
100083ce:	006e9f63          	bne	t4,t1,100083ec <core::unicode::printable::check+0x44>
100083d2:	0658ed63          	bltu	a7,t0,1000844c <core::unicode::printable::check+0xa4>
100083d6:	09176563          	bltu	a4,a7,10008460 <core::unicode::printable::check+0xb8>
100083da:	92b6                	add	t0,t0,a3
100083dc:	ca11                	beqz	a2,100083f0 <core::unicode::printable::check+0x48>
100083de:	0002ce83          	lbu	t4,0(t0)
100083e2:	0285                	addi	t0,t0,1
100083e4:	167d                	addi	a2,a2,-1
100083e6:	ffce9be3          	bne	t4,t3,100083dc <core::unicode::printable::check+0x34>
100083ea:	a899                	j	10008440 <core::unicode::printable::check+0x98>
100083ec:	01d36563          	bltu	t1,t4,100083f6 <core::unicode::printable::check+0x4e>
100083f0:	82c6                	mv	t0,a7
100083f2:	fc7597e3          	bne	a1,t2,100083c0 <core::unicode::printable::check+0x18>
100083f6:	983e                	add	a6,a6,a5
100083f8:	4585                	li	a1,1
100083fa:	00078703          	lb	a4,0(a5)
100083fe:	00178693          	addi	a3,a5,1
10008402:	0ff77613          	zext.b	a2,a4
10008406:	00074763          	bltz	a4,10008414 <core::unicode::printable::check+0x6c>
1000840a:	87b6                	mv	a5,a3
1000840c:	8d11                	sub	a0,a0,a2
1000840e:	00055f63          	bgez	a0,1000842c <core::unicode::printable::check+0x84>
10008412:	a00d                	j	10008434 <core::unicode::printable::check+0x8c>
10008414:	07068063          	beq	a3,a6,10008474 <core::unicode::printable::check+0xcc>
10008418:	0017c683          	lbu	a3,1(a5)
1000841c:	0789                	addi	a5,a5,2
1000841e:	07f67613          	andi	a2,a2,127
10008422:	0622                	slli	a2,a2,0x8
10008424:	8e55                	or	a2,a2,a3
10008426:	8d11                	sub	a0,a0,a2
10008428:	00054663          	bltz	a0,10008434 <core::unicode::printable::check+0x8c>
1000842c:	0015c593          	xori	a1,a1,1
10008430:	fd0795e3          	bne	a5,a6,100083fa <core::unicode::printable::check+0x52>
10008434:	0015f513          	andi	a0,a1,1
10008438:	40b2                	lw	ra,12(sp)
1000843a:	4422                	lw	s0,8(sp)
1000843c:	0141                	addi	sp,sp,16
1000843e:	8082                	ret
10008440:	00107513          	andi	a0,zero,1
10008444:	40b2                	lw	ra,12(sp)
10008446:	4422                	lw	s0,8(sp)
10008448:	0141                	addi	sp,sp,16
1000844a:	8082                	ret
1000844c:	1000b637          	lui	a2,0x1000b
10008450:	d8460613          	addi	a2,a2,-636 # 1000ad84 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008454:	8516                	mv	a0,t0
10008456:	85c6                	mv	a1,a7
10008458:	00000097          	auipc	ra,0x0
1000845c:	a68080e7          	jalr	-1432(ra) # 10007ec0 <core::slice::index::slice_index_order_fail>
10008460:	1000b637          	lui	a2,0x1000b
10008464:	d8460613          	addi	a2,a2,-636 # 1000ad84 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008468:	8546                	mv	a0,a7
1000846a:	85ba                	mv	a1,a4
1000846c:	00000097          	auipc	ra,0x0
10008470:	a44080e7          	jalr	-1468(ra) # 10007eb0 <core::slice::index::slice_end_index_len_fail>
10008474:	1000b537          	lui	a0,0x1000b
10008478:	d7450513          	addi	a0,a0,-652 # 1000ad74 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
1000847c:	ffffe097          	auipc	ra,0xffffe
10008480:	7a6080e7          	jalr	1958(ra) # 10006c22 <core::option::unwrap_failed>

10008484 <core::unicode::printable::is_printable>:
10008484:	02000593          	li	a1,32
10008488:	00b57463          	bgeu	a0,a1,10008490 <core::unicode::printable::is_printable+0xc>
1000848c:	4501                	li	a0,0
1000848e:	8082                	ret
10008490:	07f00593          	li	a1,127
10008494:	00b57463          	bgeu	a0,a1,1000849c <core::unicode::printable::is_printable+0x18>
10008498:	4505                	li	a0,1
1000849a:	8082                	ret
1000849c:	01055593          	srli	a1,a0,0x10
100084a0:	e98d                	bnez	a1,100084d2 <core::unicode::printable::is_printable+0x4e>
100084a2:	0542                	slli	a0,a0,0x10
100084a4:	1000b5b7          	lui	a1,0x1000b
100084a8:	0a258593          	addi	a1,a1,162 # 1000b0a2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
100084ac:	1000b6b7          	lui	a3,0x1000b
100084b0:	0f268693          	addi	a3,a3,242 # 1000b0f2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
100084b4:	1000b7b7          	lui	a5,0x1000b
100084b8:	21478793          	addi	a5,a5,532 # 1000b214 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
100084bc:	02800613          	li	a2,40
100084c0:	12200713          	li	a4,290
100084c4:	8141                	srli	a0,a0,0x10
100084c6:	12900813          	li	a6,297
100084ca:	00000317          	auipc	t1,0x0
100084ce:	ede30067          	jr	-290(t1) # 100083a8 <core::unicode::printable::check>
100084d2:	01155593          	srli	a1,a0,0x11
100084d6:	e98d                	bnez	a1,10008508 <core::unicode::printable::is_printable+0x84>
100084d8:	0542                	slli	a0,a0,0x10
100084da:	1000b5b7          	lui	a1,0x1000b
100084de:	d9458593          	addi	a1,a1,-620 # 1000ad94 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
100084e2:	1000b6b7          	lui	a3,0x1000b
100084e6:	dec68693          	addi	a3,a3,-532 # 1000adec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
100084ea:	1000b7b7          	lui	a5,0x1000b
100084ee:	ebc78793          	addi	a5,a5,-324 # 1000aebc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
100084f2:	02c00613          	li	a2,44
100084f6:	0d000713          	li	a4,208
100084fa:	8141                	srli	a0,a0,0x10
100084fc:	1e600813          	li	a6,486
10008500:	00000317          	auipc	t1,0x0
10008504:	ea830067          	jr	-344(t1) # 100083a8 <core::unicode::printable::check>
10008508:	1141                	addi	sp,sp,-16
1000850a:	c606                	sw	ra,12(sp)
1000850c:	c422                	sw	s0,8(sp)
1000850e:	c226                	sw	s1,4(sp)
10008510:	0800                	addi	s0,sp,16
10008512:	00200837          	lui	a6,0x200
10008516:	0002a8b7          	lui	a7,0x2a
1000851a:	fffd52b7          	lui	t0,0xfffd5
1000851e:	fffd3337          	lui	t1,0xfffd3
10008522:	fffd1f37          	lui	t5,0xfffd1
10008526:	fffd03b7          	lui	t2,0xfffd0
1000852a:	fffcfe37          	lui	t3,0xfffcf
1000852e:	fff20eb7          	lui	t4,0xfff20
10008532:	000e0fb7          	lui	t6,0xe0
10008536:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b92b7>
10008538:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xdeaa>
1000853c:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xefed48c0>
10008540:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xefed3150>
10008544:	010577b3          	and	a5,a0,a6
10008548:	00b7c8b3          	xor	a7,a5,a1
1000854c:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xefed1410>
10008550:	800f0713          	addi	a4,t5,-2048
10008554:	93aa                	add	t2,t2,a0
10008556:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xefececb0>
1000855a:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefe1ff00>
1000855e:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x994c7>
10008562:	94aa                	add	s1,s1,a0
10008564:	0879                	addi	a6,a6,30
10008566:	92aa                	add	t0,t0,a0
10008568:	97aa                	add	a5,a5,a0
1000856a:	972a                	add	a4,a4,a0
1000856c:	95aa                	add	a1,a1,a0
1000856e:	96aa                	add	a3,a3,a0
10008570:	00c53333          	sltu	t1,a0,a2
10008574:	01057533          	and	a0,a0,a6
10008578:	767d                	lui	a2,0xfffff
1000857a:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xefeff65e>
1000857e:	00c73633          	sltu	a2,a4,a2
10008582:	fff52737          	lui	a4,0xfff52
10008586:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xefe522b0>
1000858a:	00e6b6b3          	sltu	a3,a3,a4
1000858e:	0002c737          	lui	a4,0x2c
10008592:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xefe8>
10008596:	8d39                	xor	a0,a0,a4
10008598:	ff22b713          	sltiu	a4,t0,-14
1000859c:	ff17b793          	sltiu	a5,a5,-15
100085a0:	8f7d                	and	a4,a4,a5
100085a2:	ffb5b593          	sltiu	a1,a1,-5
100085a6:	8df5                	and	a1,a1,a3
100085a8:	ffa4b693          	sltiu	a3,s1,-6
100085ac:	011037b3          	snez	a5,a7
100085b0:	8efd                	and	a3,a3,a5
100085b2:	8e79                	and	a2,a2,a4
100085b4:	00a03533          	snez	a0,a0
100085b8:	8d75                	and	a0,a0,a3
100085ba:	a1e3b693          	sltiu	a3,t2,-1506
100085be:	8e75                	and	a2,a2,a3
100085c0:	8d71                	and	a0,a0,a2
100085c2:	0065f5b3          	and	a1,a1,t1
100085c6:	8d6d                	and	a0,a0,a1
100085c8:	40b2                	lw	ra,12(sp)
100085ca:	4422                	lw	s0,8(sp)
100085cc:	4492                	lw	s1,4(sp)
100085ce:	0141                	addi	sp,sp,16
100085d0:	8082                	ret

100085d2 <core::alloc::layout::Layout::is_size_align_valid>:
100085d2:	1141                	addi	sp,sp,-16
100085d4:	c606                	sw	ra,12(sp)
100085d6:	c422                	sw	s0,8(sp)
100085d8:	0800                	addi	s0,sp,16
100085da:	fff58613          	addi	a2,a1,-1
100085de:	800006b7          	lui	a3,0x80000
100085e2:	8e8d                	sub	a3,a3,a1
100085e4:	8db1                	xor	a1,a1,a2
100085e6:	00b635b3          	sltu	a1,a2,a1
100085ea:	00a6b533          	sltu	a0,a3,a0
100085ee:	00154513          	xori	a0,a0,1
100085f2:	8d6d                	and	a0,a0,a1
100085f4:	40b2                	lw	ra,12(sp)
100085f6:	4422                	lw	s0,8(sp)
100085f8:	0141                	addi	sp,sp,16
100085fa:	8082                	ret

100085fc <core::panicking::panic_const::panic_const_div_by_zero>:
100085fc:	1101                	addi	sp,sp,-32
100085fe:	ce06                	sw	ra,28(sp)
10008600:	cc22                	sw	s0,24(sp)
10008602:	1000                	addi	s0,sp,32
10008604:	85aa                	mv	a1,a0
10008606:	1000b537          	lui	a0,0x1000b
1000860a:	3a450513          	addi	a0,a0,932 # 1000b3a4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
1000860e:	4605                	li	a2,1
10008610:	fe042823          	sw	zero,-16(s0)
10008614:	4691                	li	a3,4
10008616:	fea42023          	sw	a0,-32(s0)
1000861a:	fec42223          	sw	a2,-28(s0)
1000861e:	fed42423          	sw	a3,-24(s0)
10008622:	fe042623          	sw	zero,-20(s0)
10008626:	fe040513          	addi	a0,s0,-32
1000862a:	ffffe097          	auipc	ra,0xffffe
1000862e:	616080e7          	jalr	1558(ra) # 10006c40 <core::panicking::panic_fmt>

10008632 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
10008632:	7175                	addi	sp,sp,-144
10008634:	c706                	sw	ra,140(sp)
10008636:	c522                	sw	s0,136(sp)
10008638:	0900                	addi	s0,sp,144
1000863a:	882e                	mv	a6,a1
1000863c:	4781                	li	a5,0
1000863e:	4108                	lw	a0,0(a0)
10008640:	ff740593          	addi	a1,s0,-9
10008644:	4629                	li	a2,10
10008646:	a809                	j	10008658 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10008648:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ff00057>
1000864c:	8111                	srli	a0,a0,0x4
1000864e:	00d58023          	sb	a3,0(a1)
10008652:	0785                	addi	a5,a5,1
10008654:	15fd                	addi	a1,a1,-1
10008656:	cd09                	beqz	a0,10008670 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
10008658:	00f57693          	andi	a3,a0,15
1000865c:	fec6f6e3          	bgeu	a3,a2,10008648 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
10008660:	03068693          	addi	a3,a3,48
10008664:	8111                	srli	a0,a0,0x4
10008666:	00d58023          	sb	a3,0(a1)
1000866a:	0785                	addi	a5,a5,1
1000866c:	15fd                	addi	a1,a1,-1
1000866e:	f56d                	bnez	a0,10008658 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10008670:	f7840513          	addi	a0,s0,-136
10008674:	8d1d                	sub	a0,a0,a5
10008676:	08050713          	addi	a4,a0,128
1000867a:	1000b637          	lui	a2,0x1000b
1000867e:	b5560613          	addi	a2,a2,-1195 # 1000ab55 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10008682:	4585                	li	a1,1
10008684:	4689                	li	a3,2
10008686:	8542                	mv	a0,a6
10008688:	fffff097          	auipc	ra,0xfffff
1000868c:	d70080e7          	jalr	-656(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
10008690:	40ba                	lw	ra,140(sp)
10008692:	442a                	lw	s0,136(sp)
10008694:	6149                	addi	sp,sp,144
10008696:	8082                	ret

10008698 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
10008698:	7175                	addi	sp,sp,-144
1000869a:	c706                	sw	ra,140(sp)
1000869c:	c522                	sw	s0,136(sp)
1000869e:	0900                	addi	s0,sp,144
100086a0:	882e                	mv	a6,a1
100086a2:	4781                	li	a5,0
100086a4:	4108                	lw	a0,0(a0)
100086a6:	ff740593          	addi	a1,s0,-9
100086aa:	4629                	li	a2,10
100086ac:	a809                	j	100086be <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
100086ae:	03768693          	addi	a3,a3,55
100086b2:	8111                	srli	a0,a0,0x4
100086b4:	00d58023          	sb	a3,0(a1)
100086b8:	0785                	addi	a5,a5,1
100086ba:	15fd                	addi	a1,a1,-1
100086bc:	cd09                	beqz	a0,100086d6 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
100086be:	00f57693          	andi	a3,a0,15
100086c2:	fec6f6e3          	bgeu	a3,a2,100086ae <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
100086c6:	03068693          	addi	a3,a3,48
100086ca:	8111                	srli	a0,a0,0x4
100086cc:	00d58023          	sb	a3,0(a1)
100086d0:	0785                	addi	a5,a5,1
100086d2:	15fd                	addi	a1,a1,-1
100086d4:	f56d                	bnez	a0,100086be <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
100086d6:	f7840513          	addi	a0,s0,-136
100086da:	8d1d                	sub	a0,a0,a5
100086dc:	08050713          	addi	a4,a0,128
100086e0:	1000b637          	lui	a2,0x1000b
100086e4:	b5560613          	addi	a2,a2,-1195 # 1000ab55 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100086e8:	4585                	li	a1,1
100086ea:	4689                	li	a3,2
100086ec:	8542                	mv	a0,a6
100086ee:	fffff097          	auipc	ra,0xfffff
100086f2:	d0a080e7          	jalr	-758(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
100086f6:	40ba                	lw	ra,140(sp)
100086f8:	442a                	lw	s0,136(sp)
100086fa:	6149                	addi	sp,sp,144
100086fc:	8082                	ret

100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
100086fe:	1141                	addi	sp,sp,-16
10008700:	c606                	sw	ra,12(sp)
10008702:	c422                	sw	s0,8(sp)
10008704:	0800                	addi	s0,sp,16
10008706:	4108                	lw	a0,0(a0)
10008708:	862e                	mv	a2,a1
1000870a:	4585                	li	a1,1
1000870c:	40b2                	lw	ra,12(sp)
1000870e:	4422                	lw	s0,8(sp)
10008710:	0141                	addi	sp,sp,16
10008712:	00000317          	auipc	t1,0x0
10008716:	00830067          	jr	8(t1) # 1000871a <core::fmt::num::imp::<impl u32>::_fmt>

1000871a <core::fmt::num::imp::<impl u32>::_fmt>:
1000871a:	7139                	addi	sp,sp,-64
1000871c:	de06                	sw	ra,60(sp)
1000871e:	dc22                	sw	s0,56(sp)
10008720:	da26                	sw	s1,52(sp)
10008722:	d84a                	sw	s2,48(sp)
10008724:	d64e                	sw	s3,44(sp)
10008726:	d452                	sw	s4,40(sp)
10008728:	d256                	sw	s5,36(sp)
1000872a:	d05a                	sw	s6,32(sp)
1000872c:	ce5e                	sw	s7,28(sp)
1000872e:	cc62                	sw	s8,24(sp)
10008730:	ca66                	sw	s9,20(sp)
10008732:	0080                	addi	s0,sp,64
10008734:	8832                	mv	a6,a2
10008736:	3e800613          	li	a2,1000
1000873a:	1000beb7          	lui	t4,0x1000b
1000873e:	b57e8e93          	addi	t4,t4,-1193 # 1000ab57 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10008742:	0ac56763          	bltu	a0,a2,100087f0 <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
10008746:	4781                	li	a5,0
10008748:	fd040893          	addi	a7,s0,-48
1000874c:	fd340293          	addi	t0,s0,-45
10008750:	fd240313          	addi	t1,s0,-46
10008754:	fd140393          	addi	t2,s0,-47
10008758:	d1b71637          	lui	a2,0xd1b71
1000875c:	6689                	lui	a3,0x2
1000875e:	6705                	lui	a4,0x1
10008760:	06400e13          	li	t3,100
10008764:	009894b7          	lui	s1,0x989
10008768:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1a71759>
1000876c:	71068f93          	addi	t6,a3,1808 # 2710 <.Lline_table_start0+0x11b>
10008770:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x8>
10008774:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x942956>
10008778:	8baa                	mv	s7,a0
1000877a:	8cde                	mv	s9,s7
1000877c:	03ebb6b3          	mulhu	a3,s7,t5
10008780:	00f88a33          	add	s4,a7,a5
10008784:	00f38ab3          	add	s5,t2,a5
10008788:	00f30b33          	add	s6,t1,a5
1000878c:	00f28c33          	add	s8,t0,a5
10008790:	00d6db93          	srli	s7,a3,0xd
10008794:	03fb86b3          	mul	a3,s7,t6
10008798:	40dc84b3          	sub	s1,s9,a3
1000879c:	01049693          	slli	a3,s1,0x10
100087a0:	82c9                	srli	a3,a3,0x12
100087a2:	032686b3          	mul	a3,a3,s2
100087a6:	0106d613          	srli	a2,a3,0x10
100087aa:	82c5                	srli	a3,a3,0x11
100087ac:	03c686b3          	mul	a3,a3,t3
100087b0:	7fe67613          	andi	a2,a2,2046
100087b4:	8c95                	sub	s1,s1,a3
100087b6:	9676                	add	a2,a2,t4
100087b8:	04c6                	slli	s1,s1,0x11
100087ba:	80c1                	srli	s1,s1,0x10
100087bc:	94f6                	add	s1,s1,t4
100087be:	00064683          	lbu	a3,0(a2)
100087c2:	00164603          	lbu	a2,1(a2)
100087c6:	0004c703          	lbu	a4,0(s1)
100087ca:	0014c483          	lbu	s1,1(s1)
100087ce:	00da0023          	sb	a3,0(s4)
100087d2:	00ca8023          	sb	a2,0(s5)
100087d6:	00eb0023          	sb	a4,0(s6)
100087da:	009c0023          	sb	s1,0(s8)
100087de:	17f1                	addi	a5,a5,-4
100087e0:	f999ede3          	bltu	s3,s9,1000877a <core::fmt::num::imp::<impl u32>::_fmt+0x60>
100087e4:	00a78693          	addi	a3,a5,10
100087e8:	4625                	li	a2,9
100087ea:	01766863          	bltu	a2,s7,100087fa <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
100087ee:	a0b9                	j	1000883c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
100087f0:	46a9                	li	a3,10
100087f2:	8baa                	mv	s7,a0
100087f4:	4625                	li	a2,9
100087f6:	04a67363          	bgeu	a2,a0,1000883c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
100087fa:	010b9613          	slli	a2,s7,0x10
100087fe:	6705                	lui	a4,0x1
10008800:	06400893          	li	a7,100
10008804:	fca40293          	addi	t0,s0,-54
10008808:	8249                	srli	a2,a2,0x12
1000880a:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x8>
1000880e:	00d284b3          	add	s1,t0,a3
10008812:	02e60633          	mul	a2,a2,a4
10008816:	8245                	srli	a2,a2,0x11
10008818:	03160733          	mul	a4,a2,a7
1000881c:	40eb8733          	sub	a4,s7,a4
10008820:	0746                	slli	a4,a4,0x11
10008822:	8341                	srli	a4,a4,0x10
10008824:	9776                	add	a4,a4,t4
10008826:	00074783          	lbu	a5,0(a4)
1000882a:	00174703          	lbu	a4,1(a4)
1000882e:	16f9                	addi	a3,a3,-2
10008830:	92b6                	add	t0,t0,a3
10008832:	00f28023          	sb	a5,0(t0)
10008836:	fee48fa3          	sb	a4,-1(s1)
1000883a:	8bb2                	mv	s7,a2
1000883c:	c119                	beqz	a0,10008842 <core::fmt::num::imp::<impl u32>::_fmt+0x128>
1000883e:	000b8e63          	beqz	s7,1000885a <core::fmt::num::imp::<impl u32>::_fmt+0x140>
10008842:	0b86                	slli	s7,s7,0x1
10008844:	01ebf513          	andi	a0,s7,30
10008848:	9576                	add	a0,a0,t4
1000884a:	00154503          	lbu	a0,1(a0)
1000884e:	16fd                	addi	a3,a3,-1
10008850:	fca40613          	addi	a2,s0,-54
10008854:	9636                	add	a2,a2,a3
10008856:	00a60023          	sb	a0,0(a2)
1000885a:	47a9                	li	a5,10
1000885c:	fca40713          	addi	a4,s0,-54
10008860:	8f95                	sub	a5,a5,a3
10008862:	9736                	add	a4,a4,a3
10008864:	4605                	li	a2,1
10008866:	8542                	mv	a0,a6
10008868:	4681                	li	a3,0
1000886a:	fffff097          	auipc	ra,0xfffff
1000886e:	b8e080e7          	jalr	-1138(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
10008872:	50f2                	lw	ra,60(sp)
10008874:	5462                	lw	s0,56(sp)
10008876:	54d2                	lw	s1,52(sp)
10008878:	5942                	lw	s2,48(sp)
1000887a:	59b2                	lw	s3,44(sp)
1000887c:	5a22                	lw	s4,40(sp)
1000887e:	5a92                	lw	s5,36(sp)
10008880:	5b02                	lw	s6,32(sp)
10008882:	4bf2                	lw	s7,28(sp)
10008884:	4c62                	lw	s8,24(sp)
10008886:	4cd2                	lw	s9,20(sp)
10008888:	6121                	addi	sp,sp,64
1000888a:	8082                	ret

1000888c <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>:
1000888c:	1141                	addi	sp,sp,-16
1000888e:	c606                	sw	ra,12(sp)
10008890:	c422                	sw	s0,8(sp)
10008892:	0800                	addi	s0,sp,16
10008894:	4114                	lw	a3,0(a0)
10008896:	4158                	lw	a4,4(a0)
10008898:	4605                	li	a2,1
1000889a:	87ae                	mv	a5,a1
1000889c:	8536                	mv	a0,a3
1000889e:	85ba                	mv	a1,a4
100088a0:	86be                	mv	a3,a5
100088a2:	40b2                	lw	ra,12(sp)
100088a4:	4422                	lw	s0,8(sp)
100088a6:	0141                	addi	sp,sp,16
100088a8:	00000317          	auipc	t1,0x0
100088ac:	00830067          	jr	8(t1) # 100088b0 <core::fmt::num::imp::<impl u64>::_fmt>

100088b0 <core::fmt::num::imp::<impl u64>::_fmt>:
100088b0:	711d                	addi	sp,sp,-96
100088b2:	ce86                	sw	ra,92(sp)
100088b4:	cca2                	sw	s0,88(sp)
100088b6:	caa6                	sw	s1,84(sp)
100088b8:	c8ca                	sw	s2,80(sp)
100088ba:	c6ce                	sw	s3,76(sp)
100088bc:	c4d2                	sw	s4,72(sp)
100088be:	c2d6                	sw	s5,68(sp)
100088c0:	c0da                	sw	s6,64(sp)
100088c2:	de5e                	sw	s7,60(sp)
100088c4:	dc62                	sw	s8,56(sp)
100088c6:	da66                	sw	s9,52(sp)
100088c8:	d86a                	sw	s10,48(sp)
100088ca:	d66e                	sw	s11,44(sp)
100088cc:	1080                	addi	s0,sp,96
100088ce:	fad42a23          	sw	a3,-76(s0)
100088d2:	fac42823          	sw	a2,-80(s0)
100088d6:	8aaa                	mv	s5,a0
100088d8:	3e853513          	sltiu	a0,a0,1000
100088dc:	0015b613          	seqz	a2,a1
100088e0:	8d71                	and	a0,a0,a2
100088e2:	1000bc37          	lui	s8,0x1000b
100088e6:	b57c0c13          	addi	s8,s8,-1193 # 1000ab57 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
100088ea:	fab42623          	sw	a1,-84(s0)
100088ee:	14051363          	bnez	a0,10008a34 <core::fmt::num::imp::<impl u64>::_fmt+0x184>
100088f2:	4cd1                	li	s9,20
100088f4:	fcb40d13          	addi	s10,s0,-53
100088f8:	6509                	lui	a0,0x2
100088fa:	6685                	lui	a3,0x1
100088fc:	06400d93          	li	s11,100
10008900:	00989637          	lui	a2,0x989
10008904:	71050b13          	addi	s6,a0,1808 # 2710 <.Lline_table_start0+0x11b>
10008908:	47b68913          	addi	s2,a3,1147 # 147b <.Lline_table_start0+0x8>
1000890c:	67f60993          	addi	s3,a2,1663 # 98967f <.Lline_table_start0+0x942956>
10008910:	84d6                	mv	s1,s5
10008912:	8bae                	mv	s7,a1
10008914:	ffcc8a13          	addi	s4,s9,-4
10008918:	8526                	mv	a0,s1
1000891a:	85de                	mv	a1,s7
1000891c:	865a                	mv	a2,s6
1000891e:	4681                	li	a3,0
10008920:	00001097          	auipc	ra,0x1
10008924:	8f8080e7          	jalr	-1800(ra) # 10009218 <__udivdi3>
10008928:	03650633          	mul	a2,a0,s6
1000892c:	9cea                	add	s9,s9,s10
1000892e:	0099b6b3          	sltu	a3,s3,s1
10008932:	01703733          	snez	a4,s7
10008936:	8c91                	sub	s1,s1,a2
10008938:	8ed9                	or	a3,a3,a4
1000893a:	01049613          	slli	a2,s1,0x10
1000893e:	8249                	srli	a2,a2,0x12
10008940:	03260633          	mul	a2,a2,s2
10008944:	01065713          	srli	a4,a2,0x10
10008948:	8245                	srli	a2,a2,0x11
1000894a:	03b60633          	mul	a2,a2,s11
1000894e:	7fe77713          	andi	a4,a4,2046
10008952:	8c91                	sub	s1,s1,a2
10008954:	9762                	add	a4,a4,s8
10008956:	04c6                	slli	s1,s1,0x11
10008958:	80c1                	srli	s1,s1,0x10
1000895a:	94e2                	add	s1,s1,s8
1000895c:	00074603          	lbu	a2,0(a4)
10008960:	00174703          	lbu	a4,1(a4)
10008964:	0004c783          	lbu	a5,0(s1)
10008968:	0014c483          	lbu	s1,1(s1)
1000896c:	fecc84a3          	sb	a2,-23(s9)
10008970:	feec8523          	sb	a4,-22(s9)
10008974:	fefc85a3          	sb	a5,-21(s9)
10008978:	fe9c8623          	sb	s1,-20(s9)
1000897c:	84aa                	mv	s1,a0
1000897e:	8bae                	mv	s7,a1
10008980:	8cd2                	mv	s9,s4
10008982:	fac9                	bnez	a3,10008914 <core::fmt::num::imp::<impl u64>::_fmt+0x64>
10008984:	00a53613          	sltiu	a2,a0,10
10008988:	0015b693          	seqz	a3,a1
1000898c:	8e75                	and	a2,a2,a3
1000898e:	e231                	bnez	a2,100089d2 <core::fmt::num::imp::<impl u64>::_fmt+0x122>
10008990:	4581                	li	a1,0
10008992:	01051613          	slli	a2,a0,0x10
10008996:	6685                	lui	a3,0x1
10008998:	06400713          	li	a4,100
1000899c:	fb840793          	addi	a5,s0,-72
100089a0:	8249                	srli	a2,a2,0x12
100089a2:	47b68693          	addi	a3,a3,1147 # 147b <.Lline_table_start0+0x8>
100089a6:	02d60633          	mul	a2,a2,a3
100089aa:	014786b3          	add	a3,a5,s4
100089ae:	8245                	srli	a2,a2,0x11
100089b0:	02e60733          	mul	a4,a2,a4
100089b4:	8d19                	sub	a0,a0,a4
100089b6:	0546                	slli	a0,a0,0x11
100089b8:	8141                	srli	a0,a0,0x10
100089ba:	9562                	add	a0,a0,s8
100089bc:	00054703          	lbu	a4,0(a0)
100089c0:	00154503          	lbu	a0,1(a0)
100089c4:	1a79                	addi	s4,s4,-2
100089c6:	97d2                	add	a5,a5,s4
100089c8:	00e78023          	sb	a4,0(a5)
100089cc:	fea68fa3          	sb	a0,-1(a3)
100089d0:	8532                	mv	a0,a2
100089d2:	fac42603          	lw	a2,-84(s0)
100089d6:	00cae633          	or	a2,s5,a2
100089da:	c219                	beqz	a2,100089e0 <core::fmt::num::imp::<impl u64>::_fmt+0x130>
100089dc:	8dc9                	or	a1,a1,a0
100089de:	cd81                	beqz	a1,100089f6 <core::fmt::num::imp::<impl u64>::_fmt+0x146>
100089e0:	0506                	slli	a0,a0,0x1
100089e2:	8979                	andi	a0,a0,30
100089e4:	9562                	add	a0,a0,s8
100089e6:	00154503          	lbu	a0,1(a0)
100089ea:	1a7d                	addi	s4,s4,-1
100089ec:	fb840593          	addi	a1,s0,-72
100089f0:	95d2                	add	a1,a1,s4
100089f2:	00a58023          	sb	a0,0(a1)
100089f6:	4551                	li	a0,20
100089f8:	fb840713          	addi	a4,s0,-72
100089fc:	414507b3          	sub	a5,a0,s4
10008a00:	9752                	add	a4,a4,s4
10008a02:	4605                	li	a2,1
10008a04:	fb442503          	lw	a0,-76(s0)
10008a08:	fb042583          	lw	a1,-80(s0)
10008a0c:	4681                	li	a3,0
10008a0e:	fffff097          	auipc	ra,0xfffff
10008a12:	9ea080e7          	jalr	-1558(ra) # 100073f8 <core::fmt::Formatter::pad_integral>
10008a16:	40f6                	lw	ra,92(sp)
10008a18:	4466                	lw	s0,88(sp)
10008a1a:	44d6                	lw	s1,84(sp)
10008a1c:	4946                	lw	s2,80(sp)
10008a1e:	49b6                	lw	s3,76(sp)
10008a20:	4a26                	lw	s4,72(sp)
10008a22:	4a96                	lw	s5,68(sp)
10008a24:	4b06                	lw	s6,64(sp)
10008a26:	5bf2                	lw	s7,60(sp)
10008a28:	5c62                	lw	s8,56(sp)
10008a2a:	5cd2                	lw	s9,52(sp)
10008a2c:	5d42                	lw	s10,48(sp)
10008a2e:	5db2                	lw	s11,44(sp)
10008a30:	6125                	addi	sp,sp,96
10008a32:	8082                	ret
10008a34:	4a51                	li	s4,20
10008a36:	8556                	mv	a0,s5
10008a38:	00aab613          	sltiu	a2,s5,10
10008a3c:	0015b693          	seqz	a3,a1
10008a40:	8e75                	and	a2,a2,a3
10008a42:	d639                	beqz	a2,10008990 <core::fmt::num::imp::<impl u64>::_fmt+0xe0>
10008a44:	b779                	j	100089d2 <core::fmt::num::imp::<impl u64>::_fmt+0x122>

10008a46 <<&T as core::fmt::Debug>::fmt>:
10008a46:	1141                	addi	sp,sp,-16
10008a48:	c606                	sw	ra,12(sp)
10008a4a:	c422                	sw	s0,8(sp)
10008a4c:	0800                	addi	s0,sp,16
10008a4e:	4150                	lw	a2,4(a0)
10008a50:	4108                	lw	a0,0(a0)
10008a52:	465c                	lw	a5,12(a2)
10008a54:	40b2                	lw	ra,12(sp)
10008a56:	4422                	lw	s0,8(sp)
10008a58:	0141                	addi	sp,sp,16
10008a5a:	8782                	jr	a5

10008a5c <<&T as core::fmt::Display>::fmt>:
10008a5c:	1141                	addi	sp,sp,-16
10008a5e:	c606                	sw	ra,12(sp)
10008a60:	c422                	sw	s0,8(sp)
10008a62:	0800                	addi	s0,sp,16
10008a64:	4114                	lw	a3,0(a0)
10008a66:	4150                	lw	a2,4(a0)
10008a68:	852e                	mv	a0,a1
10008a6a:	85b6                	mv	a1,a3
10008a6c:	40b2                	lw	ra,12(sp)
10008a6e:	4422                	lw	s0,8(sp)
10008a70:	0141                	addi	sp,sp,16
10008a72:	fffff317          	auipc	t1,0xfffff
10008a76:	c0630067          	jr	-1018(t1) # 10007678 <core::fmt::Formatter::pad>

10008a7a <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
10008a7a:	7139                	addi	sp,sp,-64
10008a7c:	de06                	sw	ra,60(sp)
10008a7e:	dc22                	sw	s0,56(sp)
10008a80:	0080                	addi	s0,sp,64
10008a82:	fca42423          	sw	a0,-56(s0)
10008a86:	fcb42623          	sw	a1,-52(s0)
10008a8a:	fc840513          	addi	a0,s0,-56
10008a8e:	100085b7          	lui	a1,0x10008
10008a92:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008a96:	fcc40693          	addi	a3,s0,-52
10008a9a:	1000b737          	lui	a4,0x1000b
10008a9e:	3d070713          	addi	a4,a4,976 # 1000b3d0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
10008aa2:	4789                	li	a5,2
10008aa4:	fe042023          	sw	zero,-32(s0)
10008aa8:	fea42423          	sw	a0,-24(s0)
10008aac:	feb42623          	sw	a1,-20(s0)
10008ab0:	fed42823          	sw	a3,-16(s0)
10008ab4:	feb42a23          	sw	a1,-12(s0)
10008ab8:	fe840513          	addi	a0,s0,-24
10008abc:	fce42823          	sw	a4,-48(s0)
10008ac0:	fcf42a23          	sw	a5,-44(s0)
10008ac4:	fca42c23          	sw	a0,-40(s0)
10008ac8:	fcf42e23          	sw	a5,-36(s0)
10008acc:	fd040513          	addi	a0,s0,-48
10008ad0:	85b2                	mv	a1,a2
10008ad2:	ffffe097          	auipc	ra,0xffffe
10008ad6:	16e080e7          	jalr	366(ra) # 10006c40 <core::panicking::panic_fmt>

10008ada <core::slice::index::slice_index_order_fail::do_panic::runtime>:
10008ada:	7139                	addi	sp,sp,-64
10008adc:	de06                	sw	ra,60(sp)
10008ade:	dc22                	sw	s0,56(sp)
10008ae0:	0080                	addi	s0,sp,64
10008ae2:	fca42423          	sw	a0,-56(s0)
10008ae6:	fcb42623          	sw	a1,-52(s0)
10008aea:	fc840513          	addi	a0,s0,-56
10008aee:	100085b7          	lui	a1,0x10008
10008af2:	6fe58593          	addi	a1,a1,1790 # 100086fe <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008af6:	fcc40693          	addi	a3,s0,-52
10008afa:	1000b737          	lui	a4,0x1000b
10008afe:	40470713          	addi	a4,a4,1028 # 1000b404 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
10008b02:	4789                	li	a5,2
10008b04:	fe042023          	sw	zero,-32(s0)
10008b08:	fea42423          	sw	a0,-24(s0)
10008b0c:	feb42623          	sw	a1,-20(s0)
10008b10:	fed42823          	sw	a3,-16(s0)
10008b14:	feb42a23          	sw	a1,-12(s0)
10008b18:	fe840513          	addi	a0,s0,-24
10008b1c:	fce42823          	sw	a4,-48(s0)
10008b20:	fcf42a23          	sw	a5,-44(s0)
10008b24:	fca42c23          	sw	a0,-40(s0)
10008b28:	fcf42e23          	sw	a5,-36(s0)
10008b2c:	fd040513          	addi	a0,s0,-48
10008b30:	85b2                	mv	a1,a2
10008b32:	ffffe097          	auipc	ra,0xffffe
10008b36:	10e080e7          	jalr	270(ra) # 10006c40 <core::panicking::panic_fmt>

10008b3a <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
10008b3a:	1141                	addi	sp,sp,-16
10008b3c:	c606                	sw	ra,12(sp)
10008b3e:	c422                	sw	s0,8(sp)
10008b40:	0800                	addi	s0,sp,16
10008b42:	6649                	lui	a2,0x12
10008b44:	1000b5b7          	lui	a1,0x1000b
10008b48:	41458593          	addi	a1,a1,1044 # 1000b414 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
10008b4c:	82f60613          	addi	a2,a2,-2001 # 1182f <.Lline_table_start0+0x13fb>
10008b50:	00c53633          	sltu	a2,a0,a2
10008b54:	167d                	addi	a2,a2,-1
10008b56:	8a45                	andi	a2,a2,17
10008b58:	00261693          	slli	a3,a2,0x2
10008b5c:	96ae                	add	a3,a3,a1
10008b5e:	5294                	lw	a3,32(a3)
10008b60:	00b51713          	slli	a4,a0,0xb
10008b64:	06ae                	slli	a3,a3,0xb
10008b66:	00d736b3          	sltu	a3,a4,a3
10008b6a:	0016c693          	xori	a3,a3,1
10008b6e:	068e                	slli	a3,a3,0x3
10008b70:	8e55                	or	a2,a2,a3
10008b72:	00261693          	slli	a3,a2,0x2
10008b76:	96ae                	add	a3,a3,a1
10008b78:	4a94                	lw	a3,16(a3)
10008b7a:	06ae                	slli	a3,a3,0xb
10008b7c:	00d736b3          	sltu	a3,a4,a3
10008b80:	0016c693          	xori	a3,a3,1
10008b84:	068a                	slli	a3,a3,0x2
10008b86:	8e55                	or	a2,a2,a3
10008b88:	00261693          	slli	a3,a2,0x2
10008b8c:	96ae                	add	a3,a3,a1
10008b8e:	4694                	lw	a3,8(a3)
10008b90:	06ae                	slli	a3,a3,0xb
10008b92:	00d736b3          	sltu	a3,a4,a3
10008b96:	0016c693          	xori	a3,a3,1
10008b9a:	0686                	slli	a3,a3,0x1
10008b9c:	8e55                	or	a2,a2,a3
10008b9e:	00261693          	slli	a3,a2,0x2
10008ba2:	96ae                	add	a3,a3,a1
10008ba4:	42d4                	lw	a3,4(a3)
10008ba6:	06ae                	slli	a3,a3,0xb
10008ba8:	00d736b3          	sltu	a3,a4,a3
10008bac:	0016c693          	xori	a3,a3,1
10008bb0:	9636                	add	a2,a2,a3
10008bb2:	00261693          	slli	a3,a2,0x2
10008bb6:	96ae                	add	a3,a3,a1
10008bb8:	42d4                	lw	a3,4(a3)
10008bba:	06ae                	slli	a3,a3,0xb
10008bbc:	00d736b3          	sltu	a3,a4,a3
10008bc0:	0016c693          	xori	a3,a3,1
10008bc4:	9636                	add	a2,a2,a3
10008bc6:	00261693          	slli	a3,a2,0x2
10008bca:	96ae                	add	a3,a3,a1
10008bcc:	4294                	lw	a3,0(a3)
10008bce:	06ae                	slli	a3,a3,0xb
10008bd0:	00e6c7b3          	xor	a5,a3,a4
10008bd4:	00e6b6b3          	sltu	a3,a3,a4
10008bd8:	0017b713          	seqz	a4,a5
10008bdc:	9636                	add	a2,a2,a3
10008bde:	00c706b3          	add	a3,a4,a2
10008be2:	02100613          	li	a2,33
10008be6:	08d66b63          	bltu	a2,a3,10008c7c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
10008bea:	00269713          	slli	a4,a3,0x2
10008bee:	972e                	add	a4,a4,a1
10008bf0:	430c                	lw	a1,0(a4)
10008bf2:	0155d793          	srli	a5,a1,0x15
10008bf6:	00c69563          	bne	a3,a2,10008c00 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
10008bfa:	2ef00613          	li	a2,751
10008bfe:	a021                	j	10008c06 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
10008c00:	4350                	lw	a2,4(a4)
10008c02:	8255                	srli	a2,a2,0x15
10008c04:	cab9                	beqz	a3,10008c5a <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
10008c06:	ffc72683          	lw	a3,-4(a4)
10008c0a:	06ae                	slli	a3,a3,0xb
10008c0c:	00b6d593          	srli	a1,a3,0xb
10008c10:	fff7c693          	not	a3,a5
10008c14:	96b2                	add	a3,a3,a2
10008c16:	ce85                	beqz	a3,10008c4e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10008c18:	2ef00713          	li	a4,751
10008c1c:	86be                	mv	a3,a5
10008c1e:	00f76463          	bltu	a4,a5,10008c26 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
10008c22:	2ef00693          	li	a3,751
10008c26:	4701                	li	a4,0
10008c28:	8d0d                	sub	a0,a0,a1
10008c2a:	167d                	addi	a2,a2,-1
10008c2c:	1000b837          	lui	a6,0x1000b
10008c30:	49c80813          	addi	a6,a6,1180 # 1000b49c <core::unicode::unicode_data::grapheme_extend::OFFSETS>
10008c34:	02f68963          	beq	a3,a5,10008c66 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
10008c38:	00f805b3          	add	a1,a6,a5
10008c3c:	0005c583          	lbu	a1,0(a1)
10008c40:	972e                	add	a4,a4,a1
10008c42:	00e56663          	bltu	a0,a4,10008c4e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10008c46:	0785                	addi	a5,a5,1
10008c48:	fef616e3          	bne	a2,a5,10008c34 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
10008c4c:	87b2                	mv	a5,a2
10008c4e:	0017f513          	andi	a0,a5,1
10008c52:	40b2                	lw	ra,12(sp)
10008c54:	4422                	lw	s0,8(sp)
10008c56:	0141                	addi	sp,sp,16
10008c58:	8082                	ret
10008c5a:	4581                	li	a1,0
10008c5c:	fff7c693          	not	a3,a5
10008c60:	96b2                	add	a3,a3,a2
10008c62:	fadd                	bnez	a3,10008c18 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
10008c64:	b7ed                	j	10008c4e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10008c66:	1000b637          	lui	a2,0x1000b
10008c6a:	37860613          	addi	a2,a2,888 # 1000b378 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
10008c6e:	2ef00593          	li	a1,751
10008c72:	8536                	mv	a0,a3
10008c74:	ffffe097          	auipc	ra,0xffffe
10008c78:	0ba080e7          	jalr	186(ra) # 10006d2e <core::panicking::panic_bounds_check>
10008c7c:	1000b637          	lui	a2,0x1000b
10008c80:	36860613          	addi	a2,a2,872 # 1000b368 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
10008c84:	02200593          	li	a1,34
10008c88:	8536                	mv	a0,a3
10008c8a:	ffffe097          	auipc	ra,0xffffe
10008c8e:	0a4080e7          	jalr	164(ra) # 10006d2e <core::panicking::panic_bounds_check>

10008c92 <memcmp>:
10008c92:	c605                	beqz	a2,10008cba <memcmp+0x28>
10008c94:	1141                	addi	sp,sp,-16
10008c96:	c606                	sw	ra,12(sp)
10008c98:	c422                	sw	s0,8(sp)
10008c9a:	0800                	addi	s0,sp,16
10008c9c:	00054683          	lbu	a3,0(a0)
10008ca0:	0005c703          	lbu	a4,0(a1)
10008ca4:	00e69d63          	bne	a3,a4,10008cbe <memcmp+0x2c>
10008ca8:	167d                	addi	a2,a2,-1
10008caa:	0585                	addi	a1,a1,1
10008cac:	0505                	addi	a0,a0,1
10008cae:	f67d                	bnez	a2,10008c9c <memcmp+0xa>
10008cb0:	4501                	li	a0,0
10008cb2:	40b2                	lw	ra,12(sp)
10008cb4:	4422                	lw	s0,8(sp)
10008cb6:	0141                	addi	sp,sp,16
10008cb8:	8082                	ret
10008cba:	4501                	li	a0,0
10008cbc:	8082                	ret
10008cbe:	40e68533          	sub	a0,a3,a4
10008cc2:	40b2                	lw	ra,12(sp)
10008cc4:	4422                	lw	s0,8(sp)
10008cc6:	0141                	addi	sp,sp,16
10008cc8:	8082                	ret

10008cca <__clzsi2>:
10008cca:	1141                	addi	sp,sp,-16
10008ccc:	c606                	sw	ra,12(sp)
10008cce:	c422                	sw	s0,8(sp)
10008cd0:	0800                	addi	s0,sp,16
10008cd2:	01055793          	srli	a5,a0,0x10
10008cd6:	00f035b3          	snez	a1,a5
10008cda:	0592                	slli	a1,a1,0x4
10008cdc:	00b555b3          	srl	a1,a0,a1
10008ce0:	1005b513          	sltiu	a0,a1,256
10008ce4:	00154613          	xori	a2,a0,1
10008ce8:	157d                	addi	a0,a0,-1
10008cea:	9961                	andi	a0,a0,-8
10008cec:	060e                	slli	a2,a2,0x3
10008cee:	00c5d633          	srl	a2,a1,a2
10008cf2:	01063593          	sltiu	a1,a2,16
10008cf6:	0015c693          	xori	a3,a1,1
10008cfa:	15fd                	addi	a1,a1,-1
10008cfc:	99f1                	andi	a1,a1,-4
10008cfe:	068a                	slli	a3,a3,0x2
10008d00:	00d656b3          	srl	a3,a2,a3
10008d04:	0046b613          	sltiu	a2,a3,4
10008d08:	00164713          	xori	a4,a2,1
10008d0c:	167d                	addi	a2,a2,-1
10008d0e:	9a79                	andi	a2,a2,-2
10008d10:	0706                	slli	a4,a4,0x1
10008d12:	00e6d733          	srl	a4,a3,a4
10008d16:	00273693          	sltiu	a3,a4,2
10008d1a:	0016c693          	xori	a3,a3,1
10008d1e:	00d75733          	srl	a4,a4,a3
10008d22:	e781                	bnez	a5,10008d2a <__clzsi2+0x60>
10008d24:	02000793          	li	a5,32
10008d28:	a011                	j	10008d2c <__clzsi2+0x62>
10008d2a:	47c1                	li	a5,16
10008d2c:	953e                	add	a0,a0,a5
10008d2e:	952e                	add	a0,a0,a1
10008d30:	9532                	add	a0,a0,a2
10008d32:	8d15                	sub	a0,a0,a3
10008d34:	8d19                	sub	a0,a0,a4
10008d36:	40b2                	lw	ra,12(sp)
10008d38:	4422                	lw	s0,8(sp)
10008d3a:	0141                	addi	sp,sp,16
10008d3c:	8082                	ret

10008d3e <memcpy>:
10008d3e:	1141                	addi	sp,sp,-16
10008d40:	c606                	sw	ra,12(sp)
10008d42:	c422                	sw	s0,8(sp)
10008d44:	0800                	addi	s0,sp,16
10008d46:	46c1                	li	a3,16
10008d48:	06d66163          	bltu	a2,a3,10008daa <memcpy+0x6c>
10008d4c:	40a006b3          	neg	a3,a0
10008d50:	0036f813          	andi	a6,a3,3
10008d54:	01050333          	add	t1,a0,a6
10008d58:	00657d63          	bgeu	a0,t1,10008d72 <memcpy+0x34>
10008d5c:	87c2                	mv	a5,a6
10008d5e:	86aa                	mv	a3,a0
10008d60:	872e                	mv	a4,a1
10008d62:	00074883          	lbu	a7,0(a4)
10008d66:	17fd                	addi	a5,a5,-1
10008d68:	01168023          	sb	a7,0(a3)
10008d6c:	0685                	addi	a3,a3,1
10008d6e:	0705                	addi	a4,a4,1
10008d70:	fbed                	bnez	a5,10008d62 <memcpy+0x24>
10008d72:	95c2                	add	a1,a1,a6
10008d74:	410603b3          	sub	t2,a2,a6
10008d78:	ffc3f793          	andi	a5,t2,-4
10008d7c:	0035f713          	andi	a4,a1,3
10008d80:	00f306b3          	add	a3,t1,a5
10008d84:	e721                	bnez	a4,10008dcc <memcpy+0x8e>
10008d86:	00d37a63          	bgeu	t1,a3,10008d9a <memcpy+0x5c>
10008d8a:	872e                	mv	a4,a1
10008d8c:	4310                	lw	a2,0(a4)
10008d8e:	00c32023          	sw	a2,0(t1)
10008d92:	0311                	addi	t1,t1,4
10008d94:	0711                	addi	a4,a4,4
10008d96:	fed36be3          	bltu	t1,a3,10008d8c <memcpy+0x4e>
10008d9a:	95be                	add	a1,a1,a5
10008d9c:	0033f613          	andi	a2,t2,3
10008da0:	00c68733          	add	a4,a3,a2
10008da4:	00e6e863          	bltu	a3,a4,10008db4 <memcpy+0x76>
10008da8:	a831                	j	10008dc4 <memcpy+0x86>
10008daa:	86aa                	mv	a3,a0
10008dac:	00c50733          	add	a4,a0,a2
10008db0:	00e57a63          	bgeu	a0,a4,10008dc4 <memcpy+0x86>
10008db4:	0005c703          	lbu	a4,0(a1)
10008db8:	167d                	addi	a2,a2,-1
10008dba:	00e68023          	sb	a4,0(a3)
10008dbe:	0685                	addi	a3,a3,1
10008dc0:	0585                	addi	a1,a1,1
10008dc2:	fa6d                	bnez	a2,10008db4 <memcpy+0x76>
10008dc4:	40b2                	lw	ra,12(sp)
10008dc6:	4422                	lw	s0,8(sp)
10008dc8:	0141                	addi	sp,sp,16
10008dca:	8082                	ret
10008dcc:	fcd377e3          	bgeu	t1,a3,10008d9a <memcpy+0x5c>
10008dd0:	00359613          	slli	a2,a1,0x3
10008dd4:	ffc5f293          	andi	t0,a1,-4
10008dd8:	01867813          	andi	a6,a2,24
10008ddc:	0002a703          	lw	a4,0(t0)
10008de0:	40c00633          	neg	a2,a2
10008de4:	01867893          	andi	a7,a2,24
10008de8:	0291                	addi	t0,t0,4
10008dea:	0002a603          	lw	a2,0(t0)
10008dee:	01075e33          	srl	t3,a4,a6
10008df2:	01161733          	sll	a4,a2,a7
10008df6:	01c76733          	or	a4,a4,t3
10008dfa:	00e32023          	sw	a4,0(t1)
10008dfe:	0311                	addi	t1,t1,4
10008e00:	0291                	addi	t0,t0,4
10008e02:	8732                	mv	a4,a2
10008e04:	fed363e3          	bltu	t1,a3,10008dea <memcpy+0xac>
10008e08:	bf49                	j	10008d9a <memcpy+0x5c>

10008e0a <memset>:
10008e0a:	1141                	addi	sp,sp,-16
10008e0c:	c606                	sw	ra,12(sp)
10008e0e:	c422                	sw	s0,8(sp)
10008e10:	0800                	addi	s0,sp,16
10008e12:	46c1                	li	a3,16
10008e14:	06d66263          	bltu	a2,a3,10008e78 <memset+0x6e>
10008e18:	40a006b3          	neg	a3,a0
10008e1c:	0036f813          	andi	a6,a3,3
10008e20:	01050733          	add	a4,a0,a6
10008e24:	00e57963          	bgeu	a0,a4,10008e36 <memset+0x2c>
10008e28:	87c2                	mv	a5,a6
10008e2a:	86aa                	mv	a3,a0
10008e2c:	00b68023          	sb	a1,0(a3)
10008e30:	17fd                	addi	a5,a5,-1
10008e32:	0685                	addi	a3,a3,1
10008e34:	ffe5                	bnez	a5,10008e2c <memset+0x22>
10008e36:	41060633          	sub	a2,a2,a6
10008e3a:	ffc67693          	andi	a3,a2,-4
10008e3e:	96ba                	add	a3,a3,a4
10008e40:	00d77e63          	bgeu	a4,a3,10008e5c <memset+0x52>
10008e44:	0ff5f813          	zext.b	a6,a1
10008e48:	010107b7          	lui	a5,0x1010
10008e4c:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc93d8>
10008e50:	02f807b3          	mul	a5,a6,a5
10008e54:	c31c                	sw	a5,0(a4)
10008e56:	0711                	addi	a4,a4,4
10008e58:	fed76ee3          	bltu	a4,a3,10008e54 <memset+0x4a>
10008e5c:	8a0d                	andi	a2,a2,3
10008e5e:	00c68733          	add	a4,a3,a2
10008e62:	00e6f763          	bgeu	a3,a4,10008e70 <memset+0x66>
10008e66:	00b68023          	sb	a1,0(a3)
10008e6a:	167d                	addi	a2,a2,-1
10008e6c:	0685                	addi	a3,a3,1
10008e6e:	fe65                	bnez	a2,10008e66 <memset+0x5c>
10008e70:	40b2                	lw	ra,12(sp)
10008e72:	4422                	lw	s0,8(sp)
10008e74:	0141                	addi	sp,sp,16
10008e76:	8082                	ret
10008e78:	86aa                	mv	a3,a0
10008e7a:	00c50733          	add	a4,a0,a2
10008e7e:	fee564e3          	bltu	a0,a4,10008e66 <memset+0x5c>
10008e82:	b7fd                	j	10008e70 <memset+0x66>

10008e84 <compiler_builtins::int::specialized_div_rem::u64_div_rem>:
10008e84:	1141                	addi	sp,sp,-16
10008e86:	c606                	sw	ra,12(sp)
10008e88:	c422                	sw	s0,8(sp)
10008e8a:	0800                	addi	s0,sp,16
10008e8c:	ced9                	beqz	a3,10008f2a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
10008e8e:	ef51                	bnez	a4,10008f2a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
10008e90:	18060863          	beqz	a2,10009020 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x19c>
10008e94:	18d67e63          	bgeu	a2,a3,10009030 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ac>
10008e98:	0106d893          	srli	a7,a3,0x10
10008e9c:	00c8b7b3          	sltu	a5,a7,a2
10008ea0:	0017c813          	xori	a6,a5,1
10008ea4:	8336                	mv	t1,a3
10008ea6:	1ec8fb63          	bgeu	a7,a2,1000909c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x218>
10008eaa:	0812                	slli	a6,a6,0x4
10008eac:	00835293          	srli	t0,t1,0x8
10008eb0:	00c2b7b3          	sltu	a5,t0,a2
10008eb4:	0017c893          	xori	a7,a5,1
10008eb8:	1ec2fc63          	bgeu	t0,a2,100090b0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x22c>
10008ebc:	00389793          	slli	a5,a7,0x3
10008ec0:	00435893          	srli	a7,t1,0x4
10008ec4:	0107e833          	or	a6,a5,a6
10008ec8:	00c8b7b3          	sltu	a5,a7,a2
10008ecc:	0017c293          	xori	t0,a5,1
10008ed0:	1ec8fd63          	bgeu	a7,a2,100090ca <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x246>
10008ed4:	028a                	slli	t0,t0,0x2
10008ed6:	00235893          	srli	a7,t1,0x2
10008eda:	00586833          	or	a6,a6,t0
10008ede:	00c8b7b3          	sltu	a5,a7,a2
10008ee2:	0017c293          	xori	t0,a5,1
10008ee6:	00c8e363          	bltu	a7,a2,10008eec <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
10008eea:	8346                	mv	t1,a7
10008eec:	0286                	slli	t0,t0,0x1
10008eee:	00135793          	srli	a5,t1,0x1
10008ef2:	00c7b7b3          	sltu	a5,a5,a2
10008ef6:	0017c793          	xori	a5,a5,1
10008efa:	00f2e7b3          	or	a5,t0,a5
10008efe:	00f86833          	or	a6,a6,a5
10008f02:	1e081163          	bnez	a6,100090e4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x260>
10008f06:	487d                	li	a6,31
10008f08:	fe080313          	addi	t1,a6,-32
10008f0c:	010698b3          	sll	a7,a3,a6
10008f10:	1e035463          	bgez	t1,100090f8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x274>
10008f14:	010712b3          	sll	t0,a4,a6
10008f18:	fff84793          	not	a5,a6
10008f1c:	0016d713          	srli	a4,a3,0x1
10008f20:	00f75733          	srl	a4,a4,a5
10008f24:	00e2e3b3          	or	t2,t0,a4
10008f28:	aac9                	j	100090fa <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x276>
10008f2a:	00e60763          	beq	a2,a4,10008f38 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xb4>
10008f2e:	00e637b3          	sltu	a5,a2,a4
10008f32:	4281                	li	t0,0
10008f34:	c791                	beqz	a5,10008f40 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xbc>
10008f36:	a0c5                	j	10009016 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
10008f38:	00d5b7b3          	sltu	a5,a1,a3
10008f3c:	4281                	li	t0,0
10008f3e:	efe1                	bnez	a5,10009016 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
10008f40:	ca79                	beqz	a2,10009016 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
10008f42:	01065893          	srli	a7,a2,0x10
10008f46:	00e8b7b3          	sltu	a5,a7,a4
10008f4a:	0017c813          	xori	a6,a5,1
10008f4e:	8332                	mv	t1,a2
10008f50:	10e8f163          	bgeu	a7,a4,10009052 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ce>
10008f54:	0812                	slli	a6,a6,0x4
10008f56:	00835293          	srli	t0,t1,0x8
10008f5a:	00e2b7b3          	sltu	a5,t0,a4
10008f5e:	0017c893          	xori	a7,a5,1
10008f62:	10e2f263          	bgeu	t0,a4,10009066 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1e2>
10008f66:	00389793          	slli	a5,a7,0x3
10008f6a:	00435893          	srli	a7,t1,0x4
10008f6e:	0107e833          	or	a6,a5,a6
10008f72:	00e8b7b3          	sltu	a5,a7,a4
10008f76:	0017c293          	xori	t0,a5,1
10008f7a:	10e8f363          	bgeu	a7,a4,10009080 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1fc>
10008f7e:	00229793          	slli	a5,t0,0x2
10008f82:	00235293          	srli	t0,t1,0x2
10008f86:	00f86833          	or	a6,a6,a5
10008f8a:	00e2b7b3          	sltu	a5,t0,a4
10008f8e:	0017c893          	xori	a7,a5,1
10008f92:	00e2e363          	bltu	t0,a4,10008f98 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
10008f96:	8316                	mv	t1,t0
10008f98:	4281                	li	t0,0
10008f9a:	0886                	slli	a7,a7,0x1
10008f9c:	00135793          	srli	a5,t1,0x1
10008fa0:	00e7b7b3          	sltu	a5,a5,a4
10008fa4:	0017c793          	xori	a5,a5,1
10008fa8:	00f8e8b3          	or	a7,a7,a5
10008fac:	0016d313          	srli	t1,a3,0x1
10008fb0:	011868b3          	or	a7,a6,a7
10008fb4:	01f8c793          	xori	a5,a7,31
10008fb8:	00f35833          	srl	a6,t1,a5
10008fbc:	011717b3          	sll	a5,a4,a7
10008fc0:	0107e333          	or	t1,a5,a6
10008fc4:	4785                	li	a5,1
10008fc6:	01179833          	sll	a6,a5,a7
10008fca:	011693b3          	sll	t2,a3,a7
10008fce:	a819                	j	10008fe4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x160>
10008fd0:	0013d893          	srli	a7,t2,0x1
10008fd4:	01f31793          	slli	a5,t1,0x1f
10008fd8:	00135313          	srli	t1,t1,0x1
10008fdc:	00f8e3b3          	or	t2,a7,a5
10008fe0:	00185813          	srli	a6,a6,0x1
10008fe4:	0075b8b3          	sltu	a7,a1,t2
10008fe8:	406607b3          	sub	a5,a2,t1
10008fec:	411788b3          	sub	a7,a5,a7
10008ff0:	fe08c0e3          	bltz	a7,10008fd0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
10008ff4:	407585b3          	sub	a1,a1,t2
10008ff8:	00e88863          	beq	a7,a4,10009008 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x184>
10008ffc:	00e8b633          	sltu	a2,a7,a4
10009000:	005862b3          	or	t0,a6,t0
10009004:	c619                	beqz	a2,10009012 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x18e>
10009006:	a819                	j	1000901c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10009008:	00d5b633          	sltu	a2,a1,a3
1000900c:	005862b3          	or	t0,a6,t0
10009010:	e611                	bnez	a2,1000901c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10009012:	8646                	mv	a2,a7
10009014:	bf75                	j	10008fd0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
10009016:	8816                	mv	a6,t0
10009018:	88b2                	mv	a7,a2
1000901a:	aa15                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
1000901c:	4801                	li	a6,0
1000901e:	aa05                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009020:	4801                	li	a6,0
10009022:	4881                	li	a7,0
10009024:	02d5d2b3          	divu	t0,a1,a3
10009028:	02d28633          	mul	a2,t0,a3
1000902c:	8d91                	sub	a1,a1,a2
1000902e:	a205                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009030:	12d61a63          	bne	a2,a3,10009164 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2e0>
10009034:	4881                	li	a7,0
10009036:	02c5d6b3          	divu	a3,a1,a2
1000903a:	02c68633          	mul	a2,a3,a2
1000903e:	00d03833          	snez	a6,a3
10009042:	16fd                	addi	a3,a3,-1
10009044:	8d91                	sub	a1,a1,a2
10009046:	00168293          	addi	t0,a3,1
1000904a:	0012b613          	seqz	a2,t0
1000904e:	9832                	add	a6,a6,a2
10009050:	a8fd                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009052:	8346                	mv	t1,a7
10009054:	0812                	slli	a6,a6,0x4
10009056:	0088d293          	srli	t0,a7,0x8
1000905a:	00e2b7b3          	sltu	a5,t0,a4
1000905e:	0017c893          	xori	a7,a5,1
10009062:	f0e2e2e3          	bltu	t0,a4,10008f66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xe2>
10009066:	8316                	mv	t1,t0
10009068:	00389793          	slli	a5,a7,0x3
1000906c:	0042d893          	srli	a7,t0,0x4
10009070:	0107e833          	or	a6,a5,a6
10009074:	00e8b7b3          	sltu	a5,a7,a4
10009078:	0017c293          	xori	t0,a5,1
1000907c:	f0e8e1e3          	bltu	a7,a4,10008f7e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xfa>
10009080:	8346                	mv	t1,a7
10009082:	00229793          	slli	a5,t0,0x2
10009086:	0028d293          	srli	t0,a7,0x2
1000908a:	00f86833          	or	a6,a6,a5
1000908e:	00e2b7b3          	sltu	a5,t0,a4
10009092:	0017c893          	xori	a7,a5,1
10009096:	f0e2f0e3          	bgeu	t0,a4,10008f96 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x112>
1000909a:	bdfd                	j	10008f98 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
1000909c:	8346                	mv	t1,a7
1000909e:	0812                	slli	a6,a6,0x4
100090a0:	0088d293          	srli	t0,a7,0x8
100090a4:	00c2b7b3          	sltu	a5,t0,a2
100090a8:	0017c893          	xori	a7,a5,1
100090ac:	e0c2e8e3          	bltu	t0,a2,10008ebc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x38>
100090b0:	8316                	mv	t1,t0
100090b2:	00389793          	slli	a5,a7,0x3
100090b6:	0042d893          	srli	a7,t0,0x4
100090ba:	0107e833          	or	a6,a5,a6
100090be:	00c8b7b3          	sltu	a5,a7,a2
100090c2:	0017c293          	xori	t0,a5,1
100090c6:	e0c8e7e3          	bltu	a7,a2,10008ed4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x50>
100090ca:	8346                	mv	t1,a7
100090cc:	028a                	slli	t0,t0,0x2
100090ce:	0028d893          	srli	a7,a7,0x2
100090d2:	00586833          	or	a6,a6,t0
100090d6:	00c8b7b3          	sltu	a5,a7,a2
100090da:	0017c293          	xori	t0,a5,1
100090de:	e0c8f6e3          	bgeu	a7,a2,10008eea <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x66>
100090e2:	b529                	j	10008eec <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
100090e4:	02000793          	li	a5,32
100090e8:	41078833          	sub	a6,a5,a6
100090ec:	fe080313          	addi	t1,a6,-32
100090f0:	010698b3          	sll	a7,a3,a6
100090f4:	e20340e3          	bltz	t1,10008f14 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x90>
100090f8:	83c6                	mv	t2,a7
100090fa:	4281                	li	t0,0
100090fc:	41f35713          	srai	a4,t1,0x1f
10009100:	011778b3          	and	a7,a4,a7
10009104:	4785                	li	a5,1
10009106:	01079833          	sll	a6,a5,a6
1000910a:	a819                	j	10009120 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x29c>
1000910c:	0018d713          	srli	a4,a7,0x1
10009110:	01f39793          	slli	a5,t2,0x1f
10009114:	0013d393          	srli	t2,t2,0x1
10009118:	00f768b3          	or	a7,a4,a5
1000911c:	00185813          	srli	a6,a6,0x1
10009120:	0115b733          	sltu	a4,a1,a7
10009124:	407607b3          	sub	a5,a2,t2
10009128:	8f99                	sub	a5,a5,a4
1000912a:	fe07c1e3          	bltz	a5,1000910c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
1000912e:	411585b3          	sub	a1,a1,a7
10009132:	005862b3          	or	t0,a6,t0
10009136:	c399                	beqz	a5,1000913c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2b8>
10009138:	863e                	mv	a2,a5
1000913a:	bfc9                	j	1000910c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
1000913c:	4801                	li	a6,0
1000913e:	4881                	li	a7,0
10009140:	02d5d633          	divu	a2,a1,a3
10009144:	02d606b3          	mul	a3,a2,a3
10009148:	8d95                	sub	a1,a1,a3
1000914a:	005662b3          	or	t0,a2,t0
1000914e:	00552023          	sw	t0,0(a0)
10009152:	01052223          	sw	a6,4(a0)
10009156:	c50c                	sw	a1,8(a0)
10009158:	01152623          	sw	a7,12(a0)
1000915c:	40b2                	lw	ra,12(sp)
1000915e:	4422                	lw	s0,8(sp)
10009160:	0141                	addi	sp,sp,16
10009162:	8082                	ret
10009164:	0106d293          	srli	t0,a3,0x10
10009168:	02d65833          	divu	a6,a2,a3
1000916c:	02d807b3          	mul	a5,a6,a3
10009170:	40f608b3          	sub	a7,a2,a5
10009174:	02029e63          	bnez	t0,100091b0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x32c>
10009178:	0105d613          	srli	a2,a1,0x10
1000917c:	08c2                	slli	a7,a7,0x10
1000917e:	05c2                	slli	a1,a1,0x10
10009180:	00c8e733          	or	a4,a7,a2
10009184:	81c1                	srli	a1,a1,0x10
10009186:	02d75733          	divu	a4,a4,a3
1000918a:	02d707b3          	mul	a5,a4,a3
1000918e:	8e1d                	sub	a2,a2,a5
10009190:	01071793          	slli	a5,a4,0x10
10009194:	8341                	srli	a4,a4,0x10
10009196:	01076833          	or	a6,a4,a6
1000919a:	0642                	slli	a2,a2,0x10
1000919c:	8dd1                	or	a1,a1,a2
1000919e:	02d5d633          	divu	a2,a1,a3
100091a2:	02d606b3          	mul	a3,a2,a3
100091a6:	8d95                	sub	a1,a1,a3
100091a8:	00c7e2b3          	or	t0,a5,a2
100091ac:	4881                	li	a7,0
100091ae:	b745                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
100091b0:	00e88563          	beq	a7,a4,100091ba <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x336>
100091b4:	00e8b633          	sltu	a2,a7,a4
100091b8:	a019                	j	100091be <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x33a>
100091ba:	00d5b633          	sltu	a2,a1,a3
100091be:	c219                	beqz	a2,100091c4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x340>
100091c0:	4281                	li	t0,0
100091c2:	b771                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
100091c4:	4301                	li	t1,0
100091c6:	0016d613          	srli	a2,a3,0x1
100091ca:	077e                	slli	a4,a4,0x1f
100091cc:	01f69393          	slli	t2,a3,0x1f
100091d0:	8f51                	or	a4,a4,a2
100091d2:	800002b7          	lui	t0,0x80000
100091d6:	a811                	j	100091ea <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x366>
100091d8:	0013d613          	srli	a2,t2,0x1
100091dc:	01f71793          	slli	a5,a4,0x1f
100091e0:	8305                	srli	a4,a4,0x1
100091e2:	00f663b3          	or	t2,a2,a5
100091e6:	0012d293          	srli	t0,t0,0x1
100091ea:	0075b7b3          	sltu	a5,a1,t2
100091ee:	40e88633          	sub	a2,a7,a4
100091f2:	8e1d                	sub	a2,a2,a5
100091f4:	fe0642e3          	bltz	a2,100091d8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
100091f8:	407585b3          	sub	a1,a1,t2
100091fc:	0062e333          	or	t1,t0,t1
10009200:	c219                	beqz	a2,10009206 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x382>
10009202:	88b2                	mv	a7,a2
10009204:	bfd1                	j	100091d8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
10009206:	4881                	li	a7,0
10009208:	02d5d633          	divu	a2,a1,a3
1000920c:	02d606b3          	mul	a3,a2,a3
10009210:	8d95                	sub	a1,a1,a3
10009212:	006662b3          	or	t0,a2,t1
10009216:	bf25                	j	1000914e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>

10009218 <__udivdi3>:
10009218:	1101                	addi	sp,sp,-32
1000921a:	ce06                	sw	ra,28(sp)
1000921c:	cc22                	sw	s0,24(sp)
1000921e:	1000                	addi	s0,sp,32
10009220:	8736                	mv	a4,a3
10009222:	86b2                	mv	a3,a2
10009224:	862e                	mv	a2,a1
10009226:	85aa                	mv	a1,a0
10009228:	fe840513          	addi	a0,s0,-24
1000922c:	00000097          	auipc	ra,0x0
10009230:	c58080e7          	jalr	-936(ra) # 10008e84 <compiler_builtins::int::specialized_div_rem::u64_div_rem>
10009234:	fe842503          	lw	a0,-24(s0)
10009238:	fec42583          	lw	a1,-20(s0)
1000923c:	40f2                	lw	ra,28(sp)
1000923e:	4462                	lw	s0,24(sp)
10009240:	6105                	addi	sp,sp,32
10009242:	8082                	ret

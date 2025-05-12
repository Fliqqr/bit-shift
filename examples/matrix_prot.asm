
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
10000014:	00002297          	auipc	t0,0x2
10000018:	8c828293          	addi	t0,t0,-1848 # 100018dc <_pre_init_trap>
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
10000094:	71018193          	addi	gp,gp,1808 # 1000d7a0 <__global_pointer$>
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
100000f8:	0000d297          	auipc	t0,0xd
100000fc:	ea828293          	addi	t0,t0,-344 # 1000cfa0 <pullNextTime>

10000100 <.Lpcrel_hi4>:
10000100:	0000d517          	auipc	a0,0xd
10000104:	f4050513          	addi	a0,a0,-192 # 1000d040 <shift_test::checkpoint::ERROR>

10000108 <.Lpcrel_hi5>:
10000108:	0000d317          	auipc	t1,0xd
1000010c:	e9830313          	addi	t1,t1,-360 # 1000cfa0 <pullNextTime>
10000110:	04a2f263          	bgeu	t0,a0,10000154 <_mp_hook+0xc>
10000114:	00032383          	lw	t2,0(t1)
10000118:	00430313          	addi	t1,t1,4
1000011c:	0072a023          	sw	t2,0(t0)
10000120:	00428293          	addi	t0,t0,4
10000124:	fea2e8e3          	bltu	t0,a0,10000114 <.Lpcrel_hi5+0xc>
10000128:	00001097          	auipc	ra,0x1
1000012c:	79c080e7          	jalr	1948(ra) # 100018c4 <_setup_interrupts>
10000130:	00012503          	lw	a0,0(sp)
10000134:	00412583          	lw	a1,4(sp)
10000138:	00812603          	lw	a2,8(sp)
1000013c:	01010113          	addi	sp,sp,16
10000140:	4840106f          	j	100015c4 <main>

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
10000174:	7680106f          	j	100018dc <_pre_init_trap>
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
10000220:	68c080e7          	jalr	1676(ra) # 100058a8 <riscv::register::mcause::read>
10000224:	d02a                	sw	a0,32(sp)
10000226:	5502                	lw	a0,32(sp)
10000228:	cc2a                	sw	a0,24(sp)
1000022a:	0828                	addi	a0,sp,24
1000022c:	00005097          	auipc	ra,0x5
10000230:	712080e7          	jalr	1810(ra) # 1000593e <riscv::register::mcause::Mcause::cause>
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
10000246:	542080e7          	jalr	1346(ra) # 10005784 <_dispatch_core_interrupt>
1000024a:	a809                	j	1000025c <_start_trap_rust+0x48>
1000024c:	4532                	lw	a0,12(sp)
        #[cfg(feature = "v-trap")]
        xcause::Trap::Interrupt(_) => DefaultHandler(),
        xcause::Trap::Exception(code) => _dispatch_exception(&*trap_frame, code),
1000024e:	45d2                	lw	a1,20(sp)
10000250:	d42e                	sw	a1,40(sp)
10000252:	00005097          	auipc	ra,0x5
10000256:	60a080e7          	jalr	1546(ra) # 1000585c <_dispatch_exception>
1000025a:	a009                	j	1000025c <_start_trap_rust+0x48>
    }
}
1000025c:	50b2                	lw	ra,44(sp)
1000025e:	6145                	addi	sp,sp,48
10000260:	8082                	ret

10000262 <abort>:
10000262:	0000006f          	j	10000262 <abort>

10000266 <core::ptr::read_volatile::precondition_check>:
            // LLVM on the other hand sees the constant branch, so if it's `false`, it can immediately delete it without
            // inlining the check. If it's `true`, it can inline it and get significantly better performance.
            #[rustc_no_mir_inline]
            #[inline]
            #[rustc_nounwind]
            const fn precondition_check($($name:$ty),*) {
10000266:	7139                	addi	sp,sp,-64
10000268:	c42e                	sw	a1,8(sp)
1000026a:	c62a                	sw	a0,12(sp)
1000026c:	86b2                	mv	a3,a2
1000026e:	c836                	sw	a3,16(sp)
10000270:	d62a                	sw	a0,44(sp)
10000272:	d82e                	sw	a1,48(sp)
10000274:	02c10ba3          	sb	a2,55(sp)
/// Used by the format_args!() macro to create a fmt::Arguments object.
#[doc(hidden)]
#[unstable(feature = "fmt_internals", issue = "none")]
impl<'a> Arguments<'a> {
    #[inline]
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000278:	1000a537          	lui	a0,0x1000a
1000027c:	d2c50513          	addi	a0,a0,-724 # 10009d2c <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.1>
10000280:	dc2a                	sw	a0,56(sp)
        #[doc(alias = "popcnt")]
        #[must_use = "this returns the result of the operation, \
                      without modifying the original"]
        #[inline(always)]
        pub const fn count_ones(self) -> u32 {
            return intrinsics::ctpop(self);
10000282:	0015d513          	srli	a0,a1,0x1
10000286:	55555637          	lui	a2,0x55555
1000028a:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
1000028e:	8d71                	and	a0,a0,a2
10000290:	8d89                	sub	a1,a1,a0
10000292:	33333537          	lui	a0,0x33333
10000296:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000029a:	00c5f533          	and	a0,a1,a2
1000029e:	8189                	srli	a1,a1,0x2
100002a0:	8df1                	and	a1,a1,a2
100002a2:	952e                	add	a0,a0,a1
100002a4:	00455593          	srli	a1,a0,0x4
100002a8:	952e                	add	a0,a0,a1
100002aa:	0f0f15b7          	lui	a1,0xf0f1
100002ae:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
100002b2:	8d6d                	and	a0,a0,a1
100002b4:	010105b7          	lui	a1,0x1010
100002b8:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
100002bc:	02b50533          	mul	a0,a0,a1
100002c0:	8161                	srli	a0,a0,0x18
100002c2:	de2a                	sw	a0,60(sp)
100002c4:	5572                	lw	a0,60(sp)
100002c6:	4585                	li	a1,1
    /// ```
    #[must_use]
    #[inline]
    #[unstable(feature = "pointer_is_aligned_to", issue = "96284")]
    pub fn is_aligned_to(self, align: usize) -> bool {
        if !align.is_power_of_two() {
100002c8:	00b51b63          	bne	a0,a1,100002de <core::ptr::read_volatile::precondition_check+0x78>
100002cc:	a009                	j	100002ce <core::ptr::read_volatile::precondition_check+0x68>
100002ce:	4532                	lw	a0,12(sp)
100002d0:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100002d2:	862a                	mv	a2,a0
100002d4:	c232                	sw	a2,4(sp)
            panic!("is_aligned_to: align is not a power-of-two");
        }

        self.addr() & (align - 1) == 0
100002d6:	15fd                	addi	a1,a1,-1
100002d8:	8d6d                	and	a0,a0,a1
    const_eval_select!(
        @capture { ptr: *const (), align: usize, is_zst: bool } -> bool:
        if const {
            is_zst || !ptr.is_null()
        } else {
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100002da:	cd1d                	beqz	a0,10000318 <core::ptr::read_volatile::precondition_check+0xb2>
100002dc:	a091                	j	10000320 <core::ptr::read_volatile::precondition_check+0xba>
        const { assert!(N <= 1) };
        Arguments { pieces, fmt: None, args: &[] }
100002de:	1000a537          	lui	a0,0x1000a
100002e2:	d2c50513          	addi	a0,a0,-724 # 10009d2c <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.1>
100002e6:	ca2a                	sw	a0,20(sp)
100002e8:	4505                	li	a0,1
100002ea:	cc2a                	sw	a0,24(sp)
100002ec:	1000a537          	lui	a0,0x1000a
100002f0:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
100002f4:	e1850513          	addi	a0,a0,-488
100002f8:	4148                	lw	a0,4(a0)
100002fa:	d22e                	sw	a1,36(sp)
100002fc:	d42a                	sw	a0,40(sp)
100002fe:	4511                	li	a0,4
10000300:	ce2a                	sw	a0,28(sp)
10000302:	4501                	li	a0,0
10000304:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10000306:	1000a5b7          	lui	a1,0x1000a
1000030a:	ea858593          	addi	a1,a1,-344 # 10009ea8 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.5>
1000030e:	0848                	addi	a0,sp,20
10000310:	00007097          	auipc	ra,0x7
10000314:	3de080e7          	jalr	990(ra) # 100076ee <core::panicking::panic_fmt>
10000318:	4542                	lw	a0,16(sp)
1000031a:	8905                	andi	a0,a0,1
1000031c:	e511                	bnez	a0,10000328 <core::ptr::read_volatile::precondition_check+0xc2>
1000031e:	a011                	j	10000322 <core::ptr::read_volatile::precondition_check+0xbc>
            "ptr::read_volatile requires that the pointer argument is aligned and non-null",
            (
                addr: *const () = src as *const (),
                align: usize = align_of::<T>(),
                is_zst: bool = T::IS_ZST,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10000320:	a029                	j	1000032a <core::ptr::read_volatile::precondition_check+0xc4>
10000322:	4512                	lw	a0,4(sp)
10000324:	ed09                	bnez	a0,1000033e <core::ptr::read_volatile::precondition_check+0xd8>
10000326:	a011                	j	1000032a <core::ptr::read_volatile::precondition_check+0xc4>
10000328:	a819                	j	1000033e <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000032a:	1000a537          	lui	a0,0x1000a
1000032e:	d3450513          	addi	a0,a0,-716 # 10009d34 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2>
10000332:	0e300593          	li	a1,227
10000336:	00007097          	auipc	ra,0x7
1000033a:	464080e7          	jalr	1124(ra) # 1000779a <core::panicking::panic_nounwind>
            }
1000033e:	6121                	addi	sp,sp,64
10000340:	8082                	ret

10000342 <alloc::alloc::alloc_zeroed>:
/// ```
#[stable(feature = "global_alloc", since = "1.28.0")]
#[must_use = "losing the pointer will leak memory"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10000342:	1101                	addi	sp,sp,-32
10000344:	ce06                	sw	ra,28(sp)
10000346:	c02a                	sw	a0,0(sp)
10000348:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
1000034a:	1000d537          	lui	a0,0x1000d
1000034e:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10000352:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000354:	a009                	j	10000356 <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10000356:	1000d537          	lui	a0,0x1000d
1000035a:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
1000035e:	4585                	li	a1,1
10000360:	4601                	li	a2,0
10000362:	00000097          	auipc	ra,0x0
10000366:	f04080e7          	jalr	-252(ra) # 10000266 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
1000036a:	a009                	j	1000036c <alloc::alloc::alloc_zeroed+0x2a>
        );
        intrinsics::volatile_load(src)
1000036c:	1000d537          	lui	a0,0x1000d
10000370:	04954503          	lbu	a0,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
10000374:	00a109a3          	sb	a0,19(sp)
10000378:	858a                	mv	a1,sp
    unsafe {
        // Make sure we don't accidentally allow omitting the allocator shim in
        // stable code until it is actually stabilized.
        core::ptr::read_volatile(&__rust_no_alloc_shim_is_unstable);

        __rust_alloc_zeroed(layout.size(), layout.align())
1000037a:	ca2e                	sw	a1,20(sp)
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use]
    #[inline]
    pub const fn size(&self) -> usize {
        self.size
1000037c:	4512                	lw	a0,4(sp)
1000037e:	cc2e                	sw	a1,24(sp)
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use = "this returns the minimum alignment, \
                  without modifying the layout"]
    #[inline]
    pub const fn align(&self) -> usize {
        self.align.as_usize()
10000380:	4582                	lw	a1,0(sp)

    /// Returns the alignment as a [`usize`].
    #[unstable(feature = "ptr_alignment_type", issue = "102070")]
    #[inline]
    pub const fn as_usize(self) -> usize {
        self.0 as usize
10000382:	c42e                	sw	a1,8(sp)
10000384:	45a2                	lw	a1,8(sp)
10000386:	00001097          	auipc	ra,0x1
1000038a:	212080e7          	jalr	530(ra) # 10001598 <__rust_alloc_zeroed>
    }
}
1000038e:	40f2                	lw	ra,28(sp)
10000390:	6105                	addi	sp,sp,32
10000392:	8082                	ret

10000394 <alloc::alloc::exchange_malloc>:
/// The allocator for `Box`.
#[cfg(all(not(no_global_oom_handling), not(test)))]
#[lang = "exchange_malloc"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10000394:	7179                	addi	sp,sp,-48
10000396:	d606                	sw	ra,44(sp)
10000398:	c02e                	sw	a1,0(sp)
1000039a:	c22a                	sw	a0,4(sp)
1000039c:	c82a                	sw	a0,16(sp)
1000039e:	ca2e                	sw	a1,20(sp)
100003a0:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
100003a2:	cc2a                	sw	a0,24(sp)
100003a4:	a009                	j	100003a6 <alloc::alloc::exchange_malloc+0x12>
100003a6:	4582                	lw	a1,0(sp)
100003a8:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
100003aa:	00001097          	auipc	ra,0x1
100003ae:	fc6080e7          	jalr	-58(ra) # 10001370 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100003b2:	a009                	j	100003b4 <alloc::alloc::exchange_malloc+0x20>
100003b4:	4612                	lw	a2,4(sp)
100003b6:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100003b8:	ce2e                	sw	a1,28(sp)
100003ba:	d032                	sw	a2,32(sp)
100003bc:	4505                	li	a0,1
100003be:	4681                	li	a3,0
        self.alloc_impl(layout, false)
100003c0:	00000097          	auipc	ra,0x0
100003c4:	07e080e7          	jalr	126(ra) # 1000043e <alloc::alloc::Global::alloc_impl>
100003c8:	c42a                	sw	a0,8(sp)
100003ca:	c62e                	sw	a1,12(sp)
    let layout = unsafe { Layout::from_size_align_unchecked(size, align) };
    match Global.allocate(layout) {
100003cc:	4522                	lw	a0,8(sp)
100003ce:	c909                	beqz	a0,100003e0 <alloc::alloc::exchange_malloc+0x4c>
100003d0:	a009                	j	100003d2 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
100003d2:	4522                	lw	a0,8(sp)
100003d4:	45b2                	lw	a1,12(sp)
100003d6:	d22a                	sw	a0,36(sp)
100003d8:	d42e                	sw	a1,40(sp)
        Err(_) => handle_alloc_error(layout),
    }
}
100003da:	50b2                	lw	ra,44(sp)
100003dc:	6145                	addi	sp,sp,48
100003de:	8082                	ret
100003e0:	4592                	lw	a1,4(sp)
100003e2:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
100003e4:	00007097          	auipc	ra,0x7
100003e8:	ac0080e7          	jalr	-1344(ra) # 10006ea4 <alloc::alloc::handle_alloc_error>

100003ec <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
100003ec:	1101                	addi	sp,sp,-32
100003ee:	ce06                	sw	ra,28(sp)
100003f0:	c02a                	sw	a0,0(sp)
100003f2:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
100003f4:	1000d537          	lui	a0,0x1000d
100003f8:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
100003fc:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
100003fe:	a009                	j	10000400 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10000400:	1000d537          	lui	a0,0x1000d
10000404:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10000408:	4585                	li	a1,1
1000040a:	4601                	li	a2,0
1000040c:	00000097          	auipc	ra,0x0
10000410:	e5a080e7          	jalr	-422(ra) # 10000266 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000414:	a009                	j	10000416 <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10000416:	1000d537          	lui	a0,0x1000d
1000041a:	04954503          	lbu	a0,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
1000041e:	00a109a3          	sb	a0,19(sp)
10000422:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10000424:	ca2e                	sw	a1,20(sp)
        self.size
10000426:	4512                	lw	a0,4(sp)
10000428:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
1000042a:	4582                	lw	a1,0(sp)
1000042c:	c42e                	sw	a1,8(sp)
1000042e:	45a2                	lw	a1,8(sp)
10000430:	00001097          	auipc	ra,0x1
10000434:	0be080e7          	jalr	190(ra) # 100014ee <__rust_alloc>
}
10000438:	40f2                	lw	ra,28(sp)
1000043a:	6105                	addi	sp,sp,32
1000043c:	8082                	ret

1000043e <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
1000043e:	7175                	addi	sp,sp,-144
10000440:	c706                	sw	ra,140(sp)
10000442:	8736                	mv	a4,a3
10000444:	ca3a                	sw	a4,20(sp)
10000446:	ce2e                	sw	a1,28(sp)
10000448:	d032                	sw	a2,32(sp)
1000044a:	de2a                	sw	a0,60(sp)
1000044c:	04d10123          	sb	a3,66(sp)
10000450:	4501                	li	a0,0
    /// but `let slice = NonNull::from(&x[..]);` would be a better way to write code like this.)
    #[stable(feature = "nonnull_slice_from_raw_parts", since = "1.70.0")]
    #[rustc_const_stable(feature = "const_slice_from_raw_parts_mut", since = "1.83.0")]
    #[must_use]
    #[inline]
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10000452:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10000454:	c4aa                	sw	a0,72(sp)
10000456:	0868                	addi	a0,sp,28
        match layout.size() {
10000458:	caaa                	sw	a0,84(sp)
        self.size
1000045a:	5502                	lw	a0,32(sp)
1000045c:	cc2a                	sw	a0,24(sp)
1000045e:	ccaa                	sw	a0,88(sp)
10000460:	ed11                	bnez	a0,1000047c <alloc::alloc::Global::alloc_impl+0x3e>
10000462:	a009                	j	10000464 <alloc::alloc::Global::alloc_impl+0x26>
10000464:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000466:	ceaa                	sw	a0,92(sp)
    /// some other means.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[must_use]
    #[inline]
    pub const fn dangling(&self) -> NonNull<u8> {
        NonNull::without_provenance(self.align.as_nonzero())
10000468:	4572                	lw	a0,28(sp)
1000046a:	c62a                	sw	a0,12(sp)
1000046c:	85aa                	mv	a1,a0
1000046e:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10000470:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000472:	d2aa                	sw	a0,100(sp)
#[inline]
pub const fn from_raw_parts_mut<T: ?Sized>(
    data_pointer: *mut impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *mut T {
    aggregate_raw_ptr(data_pointer, metadata)
10000474:	d4aa                	sw	a0,104(sp)
10000476:	4501                	li	a0,0
10000478:	d6aa                	sw	a0,108(sp)
1000047a:	a029                	j	10000484 <alloc::alloc::Global::alloc_impl+0x46>
1000047c:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
1000047e:	8905                	andi	a0,a0,1
10000480:	e915                	bnez	a0,100004b4 <alloc::alloc::Global::alloc_impl+0x76>
10000482:	a00d                	j	100004a4 <alloc::alloc::Global::alloc_impl+0x66>
10000484:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10000486:	00000097          	auipc	ra,0x0
1000048a:	7f8080e7          	jalr	2040(ra) # 10000c7e <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
1000048e:	a009                	j	10000490 <alloc::alloc::Global::alloc_impl+0x52>
10000490:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000492:	d22a                	sw	a0,36(sp)
10000494:	4501                	li	a0,0
10000496:	d42a                	sw	a0,40(sp)
10000498:	a009                	j	1000049a <alloc::alloc::Global::alloc_impl+0x5c>
    }
1000049a:	5512                	lw	a0,36(sp)
1000049c:	55a2                	lw	a1,40(sp)
1000049e:	40ba                	lw	ra,140(sp)
100004a0:	6149                	addi	sp,sp,144
100004a2:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
100004a4:	4572                	lw	a0,28(sp)
100004a6:	5582                	lw	a1,32(sp)
100004a8:	00000097          	auipc	ra,0x0
100004ac:	f44080e7          	jalr	-188(ra) # 100003ec <alloc::alloc::alloc>
100004b0:	d62a                	sw	a0,44(sp)
100004b2:	a809                	j	100004c4 <alloc::alloc::Global::alloc_impl+0x86>
100004b4:	4572                	lw	a0,28(sp)
100004b6:	5582                	lw	a1,32(sp)
100004b8:	00000097          	auipc	ra,0x0
100004bc:	e8a080e7          	jalr	-374(ra) # 10000342 <alloc::alloc::alloc_zeroed>
100004c0:	d62a                	sw	a0,44(sp)
100004c2:	a009                	j	100004c4 <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
100004c4:	5532                	lw	a0,44(sp)
100004c6:	c42a                	sw	a0,8(sp)
100004c8:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
100004ca:	ed19                	bnez	a0,100004e8 <alloc::alloc::Global::alloc_impl+0xaa>
100004cc:	a009                	j	100004ce <alloc::alloc::Global::alloc_impl+0x90>
100004ce:	4501                	li	a0,0
            None
100004d0:	dc2a                	sw	a0,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub fn ok_or<E>(self, err: E) -> Result<T, E> {
        match self {
            Some(v) => Ok(v),
            None => Err(err),
100004d2:	da2a                	sw	a0,52(sp)
impl<T, E, F: From<E>> ops::FromResidual<Result<convert::Infallible, E>> for Result<T, F> {
    #[inline]
    #[track_caller]
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
        match residual {
            Err(e) => Err(From::from(e)),
100004d4:	1000a537          	lui	a0,0x1000a
100004d8:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
100004dc:	e1850513          	addi	a0,a0,-488
100004e0:	4148                	lw	a0,4(a0)
100004e2:	d22e                	sw	a1,36(sp)
100004e4:	d42a                	sw	a0,40(sp)
    }
100004e6:	bf55                	j	1000049a <alloc::alloc::Global::alloc_impl+0x5c>
100004e8:	a009                	j	100004ea <alloc::alloc::Global::alloc_impl+0xac>
100004ea:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
100004ec:	00000097          	auipc	ra,0x0
100004f0:	792080e7          	jalr	1938(ra) # 10000c7e <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100004f4:	a009                	j	100004f6 <alloc::alloc::Global::alloc_impl+0xb8>
100004f6:	4562                	lw	a0,24(sp)
100004f8:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
100004fa:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
100004fc:	55e2                	lw	a1,56(sp)
100004fe:	daae                	sw	a1,116(sp)
10000500:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10000502:	55d2                	lw	a1,52(sp)
10000504:	dcae                	sw	a1,120(sp)
10000506:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000508:	55c2                	lw	a1,48(sp)
1000050a:	c22e                	sw	a1,4(sp)
1000050c:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
1000050e:	c12e                	sw	a1,128(sp)
10000510:	c32e                	sw	a1,132(sp)
10000512:	c52a                	sw	a0,136(sp)
10000514:	a009                	j	10000516 <alloc::alloc::Global::alloc_impl+0xd8>
10000516:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000518:	00000097          	auipc	ra,0x0
1000051c:	766080e7          	jalr	1894(ra) # 10000c7e <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000520:	a009                	j	10000522 <alloc::alloc::Global::alloc_impl+0xe4>
10000522:	4562                	lw	a0,24(sp)
10000524:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10000526:	d22e                	sw	a1,36(sp)
10000528:	d42a                	sw	a0,40(sp)
            },
1000052a:	bf85                	j	1000049a <alloc::alloc::Global::alloc_impl+0x5c>

1000052c <vApplicationMallocFailedHook>:
use freertos_rust::{FreeRtosCharPtr, FreeRtosTaskHandle};

use crate::println;

#[unsafe(no_mangle)]
fn vApplicationMallocFailedHook() {
1000052c:	1101                	addi	sp,sp,-32
1000052e:	ce06                	sw	ra,28(sp)
10000530:	1000a537          	lui	a0,0x1000a
10000534:	eb850513          	addi	a0,a0,-328 # 10009eb8 <.Lanon.7c36272dd584fc217ec871c511a976a1.0>
10000538:	c02a                	sw	a0,0(sp)
1000053a:	c22a                	sw	a0,4(sp)
1000053c:	45b5                	li	a1,13
1000053e:	c42e                	sw	a1,8(sp)
10000540:	ca2a                	sw	a0,20(sp)
10000542:	cc2e                	sw	a1,24(sp)
}

#[inline(always)]
pub fn _println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
10000544:	00000097          	auipc	ra,0x0
10000548:	75a080e7          	jalr	1882(ra) # 10000c9e <core::str::<impl str>::len>
1000054c:	85aa                	mv	a1,a0
1000054e:	4502                	lw	a0,0(sp)
10000550:	00002097          	auipc	ra,0x2
10000554:	400080e7          	jalr	1024(ra) # 10002950 <puts>
10000558:	1000a537          	lui	a0,0x1000a
1000055c:	ed350513          	addi	a0,a0,-301 # 10009ed3 <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
10000560:	c62a                	sw	a0,12(sp)
10000562:	4585                	li	a1,1
10000564:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10000566:	00002097          	auipc	ra,0x2
1000056a:	3ea080e7          	jalr	1002(ra) # 10002950 <puts>
    println!("Malloc failed");
}
1000056e:	40f2                	lw	ra,28(sp)
10000570:	6105                	addi	sp,sp,32
10000572:	8082                	ret

10000574 <vApplicationStackOverflowHook>:

#[unsafe(no_mangle)]
fn vApplicationStackOverflowHook(_pxTask: FreeRtosTaskHandle, pcTaskName: FreeRtosCharPtr) {
10000574:	7179                	addi	sp,sp,-48
10000576:	d606                	sw	ra,44(sp)
10000578:	c62a                	sw	a0,12(sp)
1000057a:	c82e                	sw	a1,16(sp)
1000057c:	1000a537          	lui	a0,0x1000a
10000580:	ec550513          	addi	a0,a0,-315 # 10009ec5 <.Lanon.7c36272dd584fc217ec871c511a976a1.1>
10000584:	c42a                	sw	a0,8(sp)
10000586:	ca2a                	sw	a0,20(sp)
10000588:	45b9                	li	a1,14
1000058a:	cc2e                	sw	a1,24(sp)
1000058c:	d22a                	sw	a0,36(sp)
1000058e:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
10000590:	00000097          	auipc	ra,0x0
10000594:	70e080e7          	jalr	1806(ra) # 10000c9e <core::str::<impl str>::len>
10000598:	85aa                	mv	a1,a0
1000059a:	4522                	lw	a0,8(sp)
1000059c:	00002097          	auipc	ra,0x2
100005a0:	3b4080e7          	jalr	948(ra) # 10002950 <puts>
100005a4:	1000a537          	lui	a0,0x1000a
100005a8:	ed350513          	addi	a0,a0,-301 # 10009ed3 <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
100005ac:	ce2a                	sw	a0,28(sp)
100005ae:	4585                	li	a1,1
100005b0:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
100005b2:	00002097          	auipc	ra,0x2
100005b6:	39e080e7          	jalr	926(ra) # 10002950 <puts>
    // println(&format!("Stack overflow: {:?}", pcTaskName));
    println!("Stack overflow");
}
100005ba:	50b2                	lw	ra,44(sp)
100005bc:	6145                	addi	sp,sp,48
100005be:	8082                	ret

100005c0 <vApplicationTickHook>:

#[unsafe(no_mangle)]
fn vApplicationIdleHook() {}

#[unsafe(no_mangle)]
fn vApplicationTickHook() {}
100005c0:	8082                	ret

100005c2 <alloc::fmt::format>:
/// [`format!`]: crate::format
#[cfg(not(no_global_oom_handling))]
#[must_use]
#[stable(feature = "rust1", since = "1.0.0")]
#[inline]
pub fn format(args: Arguments<'_>) -> string::String {
100005c2:	711d                	addi	sp,sp,-96
100005c4:	ce86                	sw	ra,92(sp)
100005c6:	c42e                	sw	a1,8(sp)
100005c8:	c62a                	sw	a0,12(sp)
            .write_fmt(args)
            .expect("a formatting trait implementation returned an error when the underlying stream did not");
        output
    }

    args.as_str().map_or_else(|| format_inner(args), crate::borrow::ToOwned::to_owned)
100005ca:	c4ae                	sw	a1,72(sp)
    #[stable(feature = "fmt_as_str", since = "1.52.0")]
    #[rustc_const_stable(feature = "const_arguments_as_str", since = "1.84.0")]
    #[must_use]
    #[inline]
    pub const fn as_str(&self) -> Option<&'static str> {
        match (self.pieces, self.args) {
100005cc:	4188                	lw	a0,0(a1)
100005ce:	c82a                	sw	a0,16(sp)
100005d0:	41c8                	lw	a0,4(a1)
100005d2:	ca2a                	sw	a0,20(sp)
100005d4:	45cc                	lw	a1,12(a1)
100005d6:	cc2e                	sw	a1,24(sp)
            ([], []) => Some(""),
100005d8:	e509                	bnez	a0,100005e2 <alloc::fmt::format+0x20>
100005da:	a009                	j	100005dc <alloc::fmt::format+0x1a>
100005dc:	4562                	lw	a0,24(sp)
100005de:	c519                	beqz	a0,100005ec <alloc::fmt::format+0x2a>
100005e0:	a839                	j	100005fe <alloc::fmt::format+0x3c>
100005e2:	4552                	lw	a0,20(sp)
100005e4:	4585                	li	a1,1
            ([s], []) => Some(s),
100005e6:	06b50963          	beq	a0,a1,10000658 <alloc::fmt::format+0x96>
100005ea:	a811                	j	100005fe <alloc::fmt::format+0x3c>
100005ec:	4522                	lw	a0,8(sp)
100005ee:	4585                	li	a1,1
            ([], []) => Some(""),
100005f0:	ce2e                	sw	a1,28(sp)
100005f2:	4581                	li	a1,0
100005f4:	d02e                	sw	a1,32(sp)
100005f6:	d22a                	sw	a0,36(sp)
100005f8:	5512                	lw	a0,36(sp)
100005fa:	c0aa                	sw	a0,64(sp)
        match self {
100005fc:	a0a1                	j	10000644 <alloc::fmt::format+0x82>
100005fe:	4532                	lw	a0,12(sp)
10000600:	45a2                	lw	a1,8(sp)
            _ => None,
10000602:	1000a637          	lui	a2,0x1000a
10000606:	e1862683          	lw	a3,-488(a2) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
1000060a:	e1860613          	addi	a2,a2,-488
1000060e:	4250                	lw	a2,4(a2)
10000610:	ce36                	sw	a3,28(sp)
10000612:	d032                	sw	a2,32(sp)
10000614:	d22e                	sw	a1,36(sp)
10000616:	5592                	lw	a1,36(sp)
10000618:	c0ae                	sw	a1,64(sp)
            None => default(),
1000061a:	5592                	lw	a1,36(sp)
1000061c:	ccae                	sw	a1,88(sp)
1000061e:	5592                	lw	a1,36(sp)
10000620:	49d0                	lw	a2,20(a1)
10000622:	de32                	sw	a2,60(sp)
10000624:	4990                	lw	a2,16(a1)
10000626:	dc32                	sw	a2,56(sp)
10000628:	45d0                	lw	a2,12(a1)
1000062a:	da32                	sw	a2,52(sp)
1000062c:	4590                	lw	a2,8(a1)
1000062e:	d832                	sw	a2,48(sp)
10000630:	41d0                	lw	a2,4(a1)
10000632:	d632                	sw	a2,44(sp)
10000634:	418c                	lw	a1,0(a1)
10000636:	d42e                	sw	a1,40(sp)
10000638:	102c                	addi	a1,sp,40
1000063a:	00007097          	auipc	ra,0x7
1000063e:	92c080e7          	jalr	-1748(ra) # 10006f66 <alloc::fmt::format::format_inner>
    }
10000642:	a80d                	j	10000674 <alloc::fmt::format+0xb2>
10000644:	4532                	lw	a0,12(sp)
            Some(t) => f(t),
10000646:	45f2                	lw	a1,28(sp)
10000648:	5602                	lw	a2,32(sp)
1000064a:	c8ae                	sw	a1,80(sp)
1000064c:	cab2                	sw	a2,84(sp)
1000064e:	00000097          	auipc	ra,0x0
10000652:	50e080e7          	jalr	1294(ra) # 10000b5c <core::ops::function::FnOnce::call_once>
    }
10000656:	a839                	j	10000674 <alloc::fmt::format+0xb2>
10000658:	4562                	lw	a0,24(sp)
            ([s], []) => Some(s),
1000065a:	f155                	bnez	a0,100005fe <alloc::fmt::format+0x3c>
1000065c:	a009                	j	1000065e <alloc::fmt::format+0x9c>
1000065e:	4522                	lw	a0,8(sp)
10000660:	45c2                	lw	a1,16(sp)
10000662:	c6ae                	sw	a1,76(sp)
10000664:	4190                	lw	a2,0(a1)
10000666:	41cc                	lw	a1,4(a1)
10000668:	ce32                	sw	a2,28(sp)
1000066a:	d02e                	sw	a1,32(sp)
1000066c:	d22a                	sw	a0,36(sp)
1000066e:	5512                	lw	a0,36(sp)
10000670:	c0aa                	sw	a0,64(sp)
        match self {
10000672:	bfc9                	j	10000644 <alloc::fmt::format+0x82>
}
10000674:	40f6                	lw	ra,92(sp)
10000676:	6125                	addi	sp,sp,96
10000678:	8082                	ret

1000067a <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>:
    #[stable(feature = "rust1", since = "1.0.0")]
    impl<A: Tuple, F: ?Sized> FnMut<A> for &mut F
    where
        F: FnMut<A>,
    {
        extern "rust-call" fn call_mut(&mut self, args: A) -> F::Output {
1000067a:	1141                	addi	sp,sp,-16
1000067c:	c606                	sw	ra,12(sp)
1000067e:	c42e                	sw	a1,8(sp)
            (*self).call_mut(args)
10000680:	418c                	lw	a1,0(a1)
10000682:	00000097          	auipc	ra,0x0
10000686:	4a6080e7          	jalr	1190(ra) # 10000b28 <shift_test::benchmarks::freertos::benchmarks::{{closure}}::{{closure}}>
        }
1000068a:	40b2                	lw	ra,12(sp)
1000068c:	0141                	addi	sp,sp,16
1000068e:	8082                	ret

10000690 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>:
        checkpoint::cfc::checkpoint,
        utils::exit::{exit, exit_with_message},
    };

    // checkpoint(2, || {
    Task::new().name("Protected tests").start(|_| {
10000690:	7141                	addi	sp,sp,-496
10000692:	1e112623          	sw	ra,492(sp)
10000696:	cb2a                	sw	a0,148(sp)
10000698:	1000a537          	lui	a0,0x1000a
1000069c:	ed450513          	addi	a0,a0,-300 # 10009ed4 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.0>
100006a0:	d62a                	sw	a0,44(sp)
100006a2:	1ca12a23          	sw	a0,468(sp)
100006a6:	45d5                	li	a1,21
100006a8:	1cb12c23          	sw	a1,472(sp)
100006ac:	1ea12223          	sw	a0,484(sp)
100006b0:	1eb12423          	sw	a1,488(sp)
        puts(string.as_ptr(), string.len());
100006b4:	00000097          	auipc	ra,0x0
100006b8:	5ea080e7          	jalr	1514(ra) # 10000c9e <core::str::<impl str>::len>
100006bc:	85aa                	mv	a1,a0
100006be:	5532                	lw	a0,44(sp)
100006c0:	00002097          	auipc	ra,0x2
100006c4:	290080e7          	jalr	656(ra) # 10002950 <puts>
100006c8:	1000a537          	lui	a0,0x1000a
100006cc:	f4850513          	addi	a0,a0,-184 # 10009f48 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.15>
100006d0:	1ca12e23          	sw	a0,476(sp)
100006d4:	4585                	li	a1,1
100006d6:	1eb12023          	sw	a1,480(sp)
        puts("\n".as_ptr(), 1);
100006da:	00002097          	auipc	ra,0x2
100006de:	276080e7          	jalr	630(ra) # 10002950 <puts>
            println!(&format!("Cycles: {}", diff));
        }

        #[cfg(feature = "matrix")]
        {
            let start = utils::time::cycles();
100006e2:	00001097          	auipc	ra,0x1
100006e6:	cbc080e7          	jalr	-836(ra) # 1000139e <shift_test::utils::time::cycles>
100006ea:	862e                	mv	a2,a1
100006ec:	d832                	sw	a2,48(sp)
100006ee:	862a                	mv	a2,a0
100006f0:	da32                	sw	a2,52(sp)
100006f2:	cf2e                	sw	a1,156(sp)
100006f4:	cd2a                	sw	a0,152(sp)
100006f6:	4509                	li	a0,2
100006f8:	16a12c23          	sw	a0,376(sp)
100006fc:	4501                	li	a0,0
100006fe:	dc2a                	sw	a0,56(sp)
    pub fn checkpoint<F, T>(max_retries: u32, mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> Result<T, Error>,
    {
        // Saving checkpoint on stack/heap allows for nesting of checkpoints
        let last_checkpoint = unsafe {
10000700:	16a10ba3          	sb	a0,375(sp)
            freertos_rs_enter_critical();
10000704:	00005097          	auipc	ra,0x5
10000708:	022080e7          	jalr	34(ra) # 10005726 <freertos_rs_enter_critical>

            CHECKPOINT.clone()
1000070c:	1000d5b7          	lui	a1,0x1000d
10000710:	fac58593          	addi	a1,a1,-84 # 1000cfac <CHECKPOINT>
10000714:	1128                	addi	a0,sp,168
10000716:	00001097          	auipc	ra,0x1
1000071a:	424080e7          	jalr	1060(ra) # 10001b3a <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>
1000071e:	5562                	lw	a0,56(sp)
        };
        let mut retries = 0;
10000720:	12a12823          	sw	a0,304(sp)

        let result = loop {
10000724:	a009                	j	10000726 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x96>
            // println!(&format!("ret: {}", retries));

            if retries == max_retries + 1 {
10000726:	13012503          	lw	a0,304(sp)
1000072a:	458d                	li	a1,3
1000072c:	1ab50863          	beq	a0,a1,100008dc <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x24c>
10000730:	a009                	j	10000732 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0xa2>
10000732:	0a710513          	addi	a0,sp,167
10000736:	16a12e23          	sw	a0,380(sp)
1000073a:	4501                	li	a0,0
            ERROR = None;
1000073c:	18a12023          	sw	a0,384(sp)
10000740:	18012503          	lw	a0,384(sp)
10000744:	18412603          	lw	a2,388(sp)
10000748:	1000d5b7          	lui	a1,0x1000d
1000074c:	04a5a023          	sw	a0,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
10000750:	04058513          	addi	a0,a1,64
10000754:	c150                	sw	a2,4(a0)
            asm!(
10000756:	1000d2b7          	lui	t0,0x1000d
1000075a:	fac28293          	addi	t0,t0,-84 # 1000cfac <CHECKPOINT>
1000075e:	0012a223          	sw	ra,4(t0)
10000762:	0022a423          	sw	sp,8(t0)
10000766:	0032a623          	sw	gp,12(t0)
1000076a:	0042a823          	sw	tp,16(t0)
1000076e:	0052aa23          	sw	t0,20(t0)
10000772:	0062ac23          	sw	t1,24(t0)
10000776:	0072ae23          	sw	t2,28(t0)
1000077a:	0282a023          	sw	s0,32(t0)
1000077e:	0292a223          	sw	s1,36(t0)
10000782:	02a2a423          	sw	a0,40(t0)
10000786:	02b2a623          	sw	a1,44(t0)
1000078a:	02c2a823          	sw	a2,48(t0)
1000078e:	02d2aa23          	sw	a3,52(t0)
10000792:	02e2ac23          	sw	a4,56(t0)
10000796:	02f2ae23          	sw	a5,60(t0)
1000079a:	0502a023          	sw	a6,64(t0)
1000079e:	0512a223          	sw	a7,68(t0)
100007a2:	0522a423          	sw	s2,72(t0)
100007a6:	0532a623          	sw	s3,76(t0)
100007aa:	0542a823          	sw	s4,80(t0)
100007ae:	0552aa23          	sw	s5,84(t0)
100007b2:	0562ac23          	sw	s6,88(t0)
100007b6:	0572ae23          	sw	s7,92(t0)
100007ba:	0782a023          	sw	s8,96(t0)
100007be:	0792a223          	sw	s9,100(t0)
100007c2:	07a2a423          	sw	s10,104(t0)
100007c6:	07b2a623          	sw	s11,108(t0)
100007ca:	07c2a823          	sw	t3,112(t0)
100007ce:	07d2aa23          	sw	t4,116(t0)
100007d2:	07e2ac23          	sw	t5,120(t0)
100007d6:	07f2ae23          	sw	t6,124(t0)
100007da:	00001097          	auipc	ra,0x1
100007de:	262080e7          	jalr	610(ra) # 10001a3c <set_checkpoint>
100007e2:	1000d2b7          	lui	t0,0x1000d
100007e6:	fac28293          	addi	t0,t0,-84 # 1000cfac <CHECKPOINT>
100007ea:	0042a083          	lw	ra,4(t0)
100007ee:	0082a103          	lw	sp,8(t0)
100007f2:	00c2a183          	lw	gp,12(t0)
100007f6:	0102a203          	lw	tp,16(t0)
100007fa:	0142a283          	lw	t0,20(t0)
100007fe:	0182a303          	lw	t1,24(t0)
10000802:	01c2a383          	lw	t2,28(t0)
10000806:	0202a403          	lw	s0,32(t0)
1000080a:	0242a483          	lw	s1,36(t0)
1000080e:	0282a503          	lw	a0,40(t0)
10000812:	02c2a583          	lw	a1,44(t0)
10000816:	0302a603          	lw	a2,48(t0)
1000081a:	0342a683          	lw	a3,52(t0)
1000081e:	0382a703          	lw	a4,56(t0)
10000822:	03c2a783          	lw	a5,60(t0)
10000826:	0402a803          	lw	a6,64(t0)
1000082a:	0442a883          	lw	a7,68(t0)
1000082e:	0482a903          	lw	s2,72(t0)
10000832:	04c2a983          	lw	s3,76(t0)
10000836:	0502aa03          	lw	s4,80(t0)
1000083a:	0542aa83          	lw	s5,84(t0)
1000083e:	0582ab03          	lw	s6,88(t0)
10000842:	05c2ab83          	lw	s7,92(t0)
10000846:	0602ac03          	lw	s8,96(t0)
1000084a:	0642ac83          	lw	s9,100(t0)
1000084e:	0682ad03          	lw	s10,104(t0)
10000852:	06c2ad83          	lw	s11,108(t0)
10000856:	0702ae03          	lw	t3,112(t0)
1000085a:	0742ae83          	lw	t4,116(t0)
1000085e:	0782af03          	lw	t5,120(t0)
10000862:	07c2af83          	lw	t6,124(t0)
        if let Some(msg) = unsafe { ERROR } {
10000866:	0405a583          	lw	a1,64(a1)
1000086a:	4148                	lw	a0,4(a0)
1000086c:	18b12423          	sw	a1,392(sp)
10000870:	18a12623          	sw	a0,396(sp)
10000874:	18812503          	lw	a0,392(sp)
10000878:	cd15                	beqz	a0,100008b4 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x224>
1000087a:	a009                	j	1000087c <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x1ec>
1000087c:	18812583          	lw	a1,392(sp)
10000880:	18c12503          	lw	a0,396(sp)
10000884:	18b12e23          	sw	a1,412(sp)
10000888:	1aa12023          	sw	a0,416(sp)
            Err(Error::Message(msg))
1000088c:	18b12a23          	sw	a1,404(sp)
10000890:	18a12c23          	sw	a0,408(sp)
10000894:	4501                	li	a0,0
10000896:	18a12823          	sw	a0,400(sp)
1000089a:	19812503          	lw	a0,408(sp)
1000089e:	14a12e23          	sw	a0,348(sp)
100008a2:	19412503          	lw	a0,404(sp)
100008a6:	14a12c23          	sw	a0,344(sp)
100008aa:	19012503          	lw	a0,400(sp)
100008ae:	14a12a23          	sw	a0,340(sp)
        if let Some(msg) = unsafe { ERROR } {
100008b2:	a821                	j	100008ca <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x23a>
                freertos_rs_exit_critical();
100008b4:	00005097          	auipc	ra,0x5
100008b8:	e9c080e7          	jalr	-356(ra) # 10005750 <freertos_rs_exit_critical>
100008bc:	0ac8                	addi	a0,sp,340
100008be:	1aec                	addi	a1,sp,380
            func()
100008c0:	00000097          	auipc	ra,0x0
100008c4:	dba080e7          	jalr	-582(ra) # 1000067a <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>
100008c8:	a009                	j	100008ca <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x23a>
100008ca:	4505                	li	a0,1
                    freertos_rs_exit_critical();
                }
                return Err(Error::MaxRetriesReached(retries - 1));
            }

            match wrapper(&mut func) {
100008cc:	16a10ba3          	sb	a0,375(sp)
100008d0:	15412503          	lw	a0,340(sp)
100008d4:	4595                	li	a1,5
100008d6:	06b50263          	beq	a0,a1,1000093a <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x2aa>
100008da:	a0e1                	j	100009a2 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x312>
100008dc:	4501                	li	a0,0
                    ERROR = None;
100008de:	14a12023          	sw	a0,320(sp)
100008e2:	14012603          	lw	a2,320(sp)
100008e6:	14412503          	lw	a0,324(sp)
100008ea:	1000d5b7          	lui	a1,0x1000d
100008ee:	04c5a023          	sw	a2,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
100008f2:	04058593          	addi	a1,a1,64
100008f6:	c1c8                	sw	a0,4(a1)
                    CHECKPOINT = last_checkpoint;
100008f8:	1000d537          	lui	a0,0x1000d
100008fc:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10000900:	112c                	addi	a1,sp,168
10000902:	08800613          	li	a2,136
10000906:	00009097          	auipc	ra,0x9
1000090a:	ee6080e7          	jalr	-282(ra) # 100097ec <memcpy>
                    freertos_rs_exit_critical();
1000090e:	00005097          	auipc	ra,0x5
10000912:	e42080e7          	jalr	-446(ra) # 10005750 <freertos_rs_exit_critical>
                return Err(Error::MaxRetriesReached(retries - 1));
10000916:	13012503          	lw	a0,304(sp)
1000091a:	157d                	addi	a0,a0,-1
1000091c:	14a12623          	sw	a0,332(sp)
10000920:	4505                	li	a0,1
10000922:	14a12423          	sw	a0,328(sp)
10000926:	15012503          	lw	a0,336(sp)
1000092a:	c2aa                	sw	a0,68(sp)
1000092c:	14c12503          	lw	a0,332(sp)
10000930:	c0aa                	sw	a0,64(sp)
10000932:	14812503          	lw	a0,328(sp)
10000936:	de2a                	sw	a0,60(sp)
10000938:	a855                	j	100009ec <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x35c>
1000093a:	4501                	li	a0,0
1000093c:	d42a                	sw	a0,40(sp)
                // If Ok is returned we are not in critical region anymore
                Ok(res) => break Ok(res),
1000093e:	16a10ba3          	sb	a0,375(sp)
10000942:	4595                	li	a1,5
10000944:	12b12a23          	sw	a1,308(sp)

                    return Err(Error::Abort);
                }

                _ => retries += 1,
            };
10000948:	16a10ba3          	sb	a0,375(sp)
        };

        unsafe {
            freertos_rs_enter_critical();
1000094c:	00005097          	auipc	ra,0x5
10000950:	dda080e7          	jalr	-550(ra) # 10005726 <freertos_rs_enter_critical>
10000954:	5522                	lw	a0,40(sp)

            ERROR = None;
10000956:	16a12623          	sw	a0,364(sp)
1000095a:	16c12603          	lw	a2,364(sp)
1000095e:	17012503          	lw	a0,368(sp)
10000962:	1000d5b7          	lui	a1,0x1000d
10000966:	04c5a023          	sw	a2,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
1000096a:	04058593          	addi	a1,a1,64
1000096e:	c1c8                	sw	a0,4(a1)
            CHECKPOINT = last_checkpoint;
10000970:	1000d537          	lui	a0,0x1000d
10000974:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10000978:	112c                	addi	a1,sp,168
1000097a:	08800613          	li	a2,136
1000097e:	00009097          	auipc	ra,0x9
10000982:	e6e080e7          	jalr	-402(ra) # 100097ec <memcpy>

            freertos_rs_exit_critical();
10000986:	00005097          	auipc	ra,0x5
1000098a:	dca080e7          	jalr	-566(ra) # 10005750 <freertos_rs_exit_critical>
        }

        result
1000098e:	13c12503          	lw	a0,316(sp)
10000992:	c2aa                	sw	a0,68(sp)
10000994:	13812503          	lw	a0,312(sp)
10000998:	c0aa                	sw	a0,64(sp)
1000099a:	13412503          	lw	a0,308(sp)
1000099e:	de2a                	sw	a0,60(sp)
    }
100009a0:	a08d                	j	10000a02 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x372>
            match wrapper(&mut func) {
100009a2:	15412503          	lw	a0,340(sp)
100009a6:	458d                	li	a1,3
100009a8:	02b51763          	bne	a0,a1,100009d6 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x346>
100009ac:	a009                	j	100009ae <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x31e>
                    unsafe { freertos_rs_exit_critical() }
100009ae:	00005097          	auipc	ra,0x5
100009b2:	da2080e7          	jalr	-606(ra) # 10005750 <freertos_rs_exit_critical>
100009b6:	450d                	li	a0,3
                    return Err(Error::Abort);
100009b8:	16a12023          	sw	a0,352(sp)
100009bc:	16812503          	lw	a0,360(sp)
100009c0:	c2aa                	sw	a0,68(sp)
100009c2:	16412503          	lw	a0,356(sp)
100009c6:	c0aa                	sw	a0,64(sp)
100009c8:	16012503          	lw	a0,352(sp)
100009cc:	de2a                	sw	a0,60(sp)
100009ce:	4501                	li	a0,0
            };
100009d0:	16a10ba3          	sb	a0,375(sp)
100009d4:	a821                	j	100009ec <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x35c>
                _ => retries += 1,
100009d6:	13012503          	lw	a0,304(sp)
100009da:	0505                	addi	a0,a0,1
100009dc:	12a12823          	sw	a0,304(sp)
            };
100009e0:	15412503          	lw	a0,340(sp)
100009e4:	4595                	li	a1,5
100009e6:	00b50463          	beq	a0,a1,100009ee <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x35e>
100009ea:	a039                	j	100009f8 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x368>
    }
100009ec:	a819                	j	10000a02 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x372>
            };
100009ee:	17714503          	lbu	a0,375(sp)
100009f2:	8905                	andi	a0,a0,1
100009f4:	e511                	bnez	a0,10000a00 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x370>
100009f6:	a009                	j	100009f8 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x368>
100009f8:	4501                	li	a0,0
100009fa:	16a10ba3          	sb	a0,375(sp)
        let result = loop {
100009fe:	b325                	j	10000726 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x96>
            };
10000a00:	bfe5                	j	100009f8 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x368>

            checkpoint(2, || {
10000a02:	1000a5b7          	lui	a1,0x1000a
10000a06:	ee958593          	addi	a1,a1,-279 # 10009ee9 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.1>
10000a0a:	1000a6b7          	lui	a3,0x1000a
10000a0e:	f2468693          	addi	a3,a3,-220 # 10009f24 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.3>
10000a12:	1868                	addi	a0,sp,60
10000a14:	4679                	li	a2,30
10000a16:	00001097          	auipc	ra,0x1
10000a1a:	e6c080e7          	jalr	-404(ra) # 10001882 <core::result::Result<T,E>::expect>
                matrix::dot_product_test();
                Ok(())
            })
            .expect("Matrix test failed to execute.");

            let diff = utils::time::cycles() - start;
10000a1e:	00001097          	auipc	ra,0x1
10000a22:	980080e7          	jalr	-1664(ra) # 1000139e <shift_test::utils::time::cycles>
10000a26:	5742                	lw	a4,48(sp)
10000a28:	5652                	lw	a2,52(sp)
10000a2a:	c62a                	sw	a0,12(sp)
10000a2c:	852e                	mv	a0,a1
10000a2e:	45b2                	lw	a1,12(sp)
10000a30:	00c5b6b3          	sltu	a3,a1,a2
10000a34:	8d19                	sub	a0,a0,a4
10000a36:	8d15                	sub	a0,a0,a3
10000a38:	8d91                	sub	a1,a1,a2
10000a3a:	c4ae                	sw	a1,72(sp)
10000a3c:	c6aa                	sw	a0,76(sp)
10000a3e:	0128                	addi	a0,sp,136
10000a40:	00ac                	addi	a1,sp,72
            println!(&format!("Cycles: {}", diff));
10000a42:	00001097          	auipc	ra,0x1
10000a46:	1ba080e7          	jalr	442(ra) # 10001bfc <core::fmt::rt::Argument::new_display>
10000a4a:	453a                	lw	a0,140(sp)
10000a4c:	c32a                	sw	a0,132(sp)
10000a4e:	452a                	lw	a0,136(sp)
10000a50:	c12a                	sw	a0,128(sp)
10000a52:	1000a5b7          	lui	a1,0x1000a
10000a56:	f3458593          	addi	a1,a1,-204 # 10009f34 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.5>
10000a5a:	10a8                	addi	a0,sp,104
10000a5c:	c82a                	sw	a0,16(sp)
10000a5e:	0110                	addi	a2,sp,128
10000a60:	00006097          	auipc	ra,0x6
10000a64:	de0080e7          	jalr	-544(ra) # 10006840 <core::fmt::Arguments::new_v1>
10000a68:	45c2                	lw	a1,16(sp)
10000a6a:	08e8                	addi	a0,sp,92
10000a6c:	00000097          	auipc	ra,0x0
10000a70:	b56080e7          	jalr	-1194(ra) # 100005c2 <alloc::fmt::format>
///   ```
#[unstable(feature = "hint_must_use", issue = "94745")]
#[must_use] // <-- :)
#[inline(always)]
pub const fn must_use<T>(value: T) -> T {
    value
10000a74:	5516                	lw	a0,100(sp)
10000a76:	ccaa                	sw	a0,88(sp)
10000a78:	5506                	lw	a0,96(sp)
10000a7a:	caaa                	sw	a0,84(sp)
10000a7c:	4576                	lw	a0,92(sp)
10000a7e:	c8aa                	sw	a0,80(sp)
10000a80:	0888                	addi	a0,sp,80
10000a82:	cc2a                	sw	a0,24(sp)
10000a84:	00001097          	auipc	ra,0x1
10000a88:	138080e7          	jalr	312(ra) # 10001bbc <<alloc::string::String as core::ops::deref::Deref>::deref>
10000a8c:	ca2a                	sw	a0,20(sp)
10000a8e:	1aa12e23          	sw	a0,444(sp)
10000a92:	1cb12023          	sw	a1,448(sp)
10000a96:	1ca12623          	sw	a0,460(sp)
10000a9a:	1cb12823          	sw	a1,464(sp)
        puts(string.as_ptr(), string.len());
10000a9e:	00000097          	auipc	ra,0x0
10000aa2:	200080e7          	jalr	512(ra) # 10000c9e <core::str::<impl str>::len>
10000aa6:	85aa                	mv	a1,a0
10000aa8:	4552                	lw	a0,20(sp)
10000aaa:	00002097          	auipc	ra,0x2
10000aae:	ea6080e7          	jalr	-346(ra) # 10002950 <puts>
10000ab2:	1000a537          	lui	a0,0x1000a
10000ab6:	f4850513          	addi	a0,a0,-184 # 10009f48 <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.15>
10000aba:	d22a                	sw	a0,36(sp)
10000abc:	1ca12223          	sw	a0,452(sp)
10000ac0:	4585                	li	a1,1
10000ac2:	d02e                	sw	a1,32(sp)
10000ac4:	1cb12423          	sw	a1,456(sp)
        puts("\n".as_ptr(), 1);
10000ac8:	00002097          	auipc	ra,0x2
10000acc:	e88080e7          	jalr	-376(ra) # 10002950 <puts>
10000ad0:	4562                	lw	a0,24(sp)
    ($last:expr) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_println};

            _println($last);
10000ad2:	00006097          	auipc	ra,0x6
10000ad6:	e18080e7          	jalr	-488(ra) # 100068ea <core::ptr::drop_in_place<alloc::string::String>>
10000ada:	1000a537          	lui	a0,0x1000a
10000ade:	f3c50513          	addi	a0,a0,-196 # 10009f3c <.Lanon.d993a1d693ce395e2099f4a33d50d7f3.6>
10000ae2:	ce2a                	sw	a0,28(sp)
10000ae4:	1aa12223          	sw	a0,420(sp)
10000ae8:	45b1                	li	a1,12
10000aea:	1ab12423          	sw	a1,424(sp)
10000aee:	1aa12a23          	sw	a0,436(sp)
10000af2:	1ab12c23          	sw	a1,440(sp)
        puts(string.as_ptr(), string.len());
10000af6:	00000097          	auipc	ra,0x0
10000afa:	1a8080e7          	jalr	424(ra) # 10000c9e <core::str::<impl str>::len>
10000afe:	85aa                	mv	a1,a0
10000b00:	4572                	lw	a0,28(sp)
10000b02:	00002097          	auipc	ra,0x2
10000b06:	e4e080e7          	jalr	-434(ra) # 10002950 <puts>
10000b0a:	5582                	lw	a1,32(sp)
10000b0c:	5512                	lw	a0,36(sp)
10000b0e:	1aa12623          	sw	a0,428(sp)
10000b12:	1ab12823          	sw	a1,432(sp)
        puts("\n".as_ptr(), 1);
10000b16:	00002097          	auipc	ra,0x2
10000b1a:	e3a080e7          	jalr	-454(ra) # 10002950 <puts>
10000b1e:	4501                	li	a0,0
            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
10000b20:	00001097          	auipc	ra,0x1
10000b24:	cfc080e7          	jalr	-772(ra) # 1000181c <shift_test::utils::exit::exit>

10000b28 <shift_test::benchmarks::freertos::benchmarks::{{closure}}::{{closure}}>:
            checkpoint(2, || {
10000b28:	1141                	addi	sp,sp,-16
10000b2a:	c606                	sw	ra,12(sp)
10000b2c:	c22a                	sw	a0,4(sp)
10000b2e:	c42e                	sw	a1,8(sp)
                matrix::dot_product_test();
10000b30:	00001097          	auipc	ra,0x1
10000b34:	45c080e7          	jalr	1116(ra) # 10001f8c <shift_test::benchmarks::prot::matrix::dot_product_test>
10000b38:	4592                	lw	a1,4(sp)
10000b3a:	4515                	li	a0,5
                Ok(())
10000b3c:	c188                	sw	a0,0(a1)
            })
10000b3e:	40b2                	lw	ra,12(sp)
10000b40:	0141                	addi	sp,sp,16
10000b42:	8082                	ret

10000b44 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output;
10000b44:	1141                	addi	sp,sp,-16
10000b46:	c606                	sw	ra,12(sp)
10000b48:	c22e                	sw	a1,4(sp)
10000b4a:	c42a                	sw	a0,8(sp)
10000b4c:	4512                	lw	a0,4(sp)
10000b4e:	00000097          	auipc	ra,0x0
10000b52:	b42080e7          	jalr	-1214(ra) # 10000690 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>
10000b56:	40b2                	lw	ra,12(sp)
10000b58:	0141                	addi	sp,sp,16
10000b5a:	8082                	ret

10000b5c <core::ops::function::FnOnce::call_once>:
10000b5c:	1141                	addi	sp,sp,-16
10000b5e:	c606                	sw	ra,12(sp)
10000b60:	c02e                	sw	a1,0(sp)
10000b62:	c232                	sw	a2,4(sp)
10000b64:	4582                	lw	a1,0(sp)
10000b66:	4612                	lw	a2,4(sp)
10000b68:	00000097          	auipc	ra,0x0
10000b6c:	062080e7          	jalr	98(ra) # 10000bca <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
10000b70:	40b2                	lw	ra,12(sp)
10000b72:	0141                	addi	sp,sp,16
10000b74:	8082                	ret

10000b76 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10000b76:	1141                	addi	sp,sp,-16
10000b78:	c606                	sw	ra,12(sp)
10000b7a:	c42a                	sw	a0,8(sp)
10000b7c:	00006097          	auipc	ra,0x6
10000b80:	d6e080e7          	jalr	-658(ra) # 100068ea <core::ptr::drop_in_place<alloc::string::String>>
10000b84:	40b2                	lw	ra,12(sp)
10000b86:	0141                	addi	sp,sp,16
10000b88:	8082                	ret

10000b8a <shift_test::benchmarks::freertos::benchmarks>:
pub fn benchmarks() {
10000b8a:	1101                	addi	sp,sp,-32
10000b8c:	ce06                	sw	ra,28(sp)
10000b8e:	0068                	addi	a0,sp,12
10000b90:	c02a                	sw	a0,0(sp)
    Task::new().name("Protected tests").start(|_| {
10000b92:	00006097          	auipc	ra,0x6
10000b96:	8fa080e7          	jalr	-1798(ra) # 1000648c <freertos_rust::task::Task::new>
10000b9a:	4502                	lw	a0,0(sp)
10000b9c:	1000a5b7          	lui	a1,0x1000a
10000ba0:	f4958593          	addi	a1,a1,-183 # 10009f49 <.Lanon.3c42adf2921ad62830aeaae27a78650e.0>
10000ba4:	463d                	li	a2,15
10000ba6:	00006097          	auipc	ra,0x6
10000baa:	8aa080e7          	jalr	-1878(ra) # 10006450 <freertos_rust::task::TaskBuilder::name>
10000bae:	85aa                	mv	a1,a0
10000bb0:	0048                	addi	a0,sp,4
10000bb2:	00002097          	auipc	ra,0x2
10000bb6:	8fa080e7          	jalr	-1798(ra) # 100024ac <freertos_rust::task::TaskBuilder::start>
10000bba:	4502                	lw	a0,0(sp)
    });
10000bbc:	00000097          	auipc	ra,0x0
10000bc0:	fba080e7          	jalr	-70(ra) # 10000b76 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>

    //     Ok(())
    // })
    // .expect("Tests failed to start");
}
10000bc4:	40f2                	lw	ra,28(sp)
10000bc6:	6105                	addi	sp,sp,32
10000bc8:	8082                	ret

10000bca <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ToOwned for str {
    type Owned = String;

    #[inline]
    fn to_owned(&self) -> String {
10000bca:	7179                	addi	sp,sp,-48
10000bcc:	d606                	sw	ra,44(sp)
10000bce:	c42a                	sw	a0,8(sp)
10000bd0:	cc2e                	sw	a1,24(sp)
10000bd2:	ce32                	sw	a2,28(sp)
    #[must_use]
    #[inline(always)]
    #[allow(unused_attributes)]
    pub const fn as_bytes(&self) -> &[u8] {
        // SAFETY: const sound because we transmute two types with the same layout
        unsafe { mem::transmute(self) }
10000bd4:	d22e                	sw	a1,36(sp)
10000bd6:	d432                	sw	a2,40(sp)
10000bd8:	0068                	addi	a0,sp,12

    #[cfg(not(no_global_oom_handling))]
    #[allow(missing_docs)]
    #[inline]
    pub fn to_vec<T: ConvertVec, A: Allocator>(s: &[T], alloc: A) -> Vec<T, A> {
        T::to_vec(s, alloc)
10000bda:	00006097          	auipc	ra,0x6
10000bde:	d9a080e7          	jalr	-614(ra) # 10006974 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10000be2:	45a2                	lw	a1,8(sp)
    /// ```
    #[inline]
    #[must_use]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub unsafe fn from_utf8_unchecked(bytes: Vec<u8>) -> String {
        String { vec: bytes }
10000be4:	4552                	lw	a0,20(sp)
10000be6:	c588                	sw	a0,8(a1)
10000be8:	4542                	lw	a0,16(sp)
10000bea:	c1c8                	sw	a0,4(a1)
10000bec:	4532                	lw	a0,12(sp)
10000bee:	c188                	sw	a0,0(a1)
        unsafe { String::from_utf8_unchecked(self.as_bytes().to_owned()) }
    }
10000bf0:	50b2                	lw	ra,44(sp)
10000bf2:	6145                	addi	sp,sp,48
10000bf4:	8082                	ret

10000bf6 <<i32 as core::ops::arith::Mul>::mul>:
            type Output = $t;

            #[inline]
            #[track_caller]
            #[rustc_inherit_overflow_checks]
            fn mul(self, other: $t) -> $t { self * other }
10000bf6:	1141                	addi	sp,sp,-16
10000bf8:	c42a                	sw	a0,8(sp)
10000bfa:	c62e                	sw	a1,12(sp)
10000bfc:	02b50533          	mul	a0,a0,a1
10000c00:	0141                	addi	sp,sp,16
10000c02:	8082                	ret

10000c04 <<i32 as core::ops::arith::AddAssign>::add_assign>:
        #[stable(feature = "op_assign_traits", since = "1.8.0")]
        impl AddAssign for $t {
            #[inline]
            #[track_caller]
            #[rustc_inherit_overflow_checks]
            fn add_assign(&mut self, other: $t) { *self += other }
10000c04:	1141                	addi	sp,sp,-16
10000c06:	862e                	mv	a2,a1
10000c08:	85aa                	mv	a1,a0
10000c0a:	c42e                	sw	a1,8(sp)
10000c0c:	c632                	sw	a2,12(sp)
10000c0e:	4188                	lw	a0,0(a1)
10000c10:	9532                	add	a0,a0,a2
10000c12:	c188                	sw	a0,0(a1)
10000c14:	0141                	addi	sp,sp,16
10000c16:	8082                	ret

10000c18 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt>:
    ($($T:ident)*) => {
        $(
            #[stable(feature = "rust1", since = "1.0.0")]
            impl fmt::Debug for $T {
                #[inline]
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10000c18:	1101                	addi	sp,sp,-32
10000c1a:	ce06                	sw	ra,28(sp)
10000c1c:	c42e                	sw	a1,8(sp)
10000c1e:	c62a                	sw	a0,12(sp)
10000c20:	ca2a                	sw	a0,20(sp)
10000c22:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10000c24:	0145c503          	lbu	a0,20(a1)
10000c28:	8941                	andi	a0,a0,16
10000c2a:	e909                	bnez	a0,10000c3c <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x24>
10000c2c:	a009                	j	10000c2e <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x16>
10000c2e:	4522                	lw	a0,8(sp)
                        fmt::LowerHex::fmt(self, f)
                    } else if f.debug_upper_hex() {
10000c30:	01454503          	lbu	a0,20(a0)
10000c34:	02057513          	andi	a0,a0,32
10000c38:	c919                	beqz	a0,10000c4e <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x36>
10000c3a:	a01d                	j	10000c60 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x48>
10000c3c:	45a2                	lw	a1,8(sp)
10000c3e:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10000c40:	00008097          	auipc	ra,0x8
10000c44:	4a0080e7          	jalr	1184(ra) # 100090e0 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10000c48:	00a109a3          	sb	a0,19(sp)
10000c4c:	a025                	j	10000c74 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x5c>
10000c4e:	45a2                	lw	a1,8(sp)
10000c50:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
                    } else {
                        fmt::Display::fmt(self, f)
10000c52:	00008097          	auipc	ra,0x8
10000c56:	55a080e7          	jalr	1370(ra) # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10000c5a:	00a109a3          	sb	a0,19(sp)
10000c5e:	a811                	j	10000c72 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x5a>
10000c60:	45a2                	lw	a1,8(sp)
10000c62:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10000c64:	00008097          	auipc	ra,0x8
10000c68:	4e2080e7          	jalr	1250(ra) # 10009146 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10000c6c:	00a109a3          	sb	a0,19(sp)
10000c70:	a009                	j	10000c72 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x5a>
                    if f.debug_lower_hex() {
10000c72:	a009                	j	10000c74 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt+0x5c>
                    }
                }
10000c74:	01314503          	lbu	a0,19(sp)
10000c78:	40f2                	lw	ra,28(sp)
10000c7a:	6105                	addi	sp,sp,32
10000c7c:	8082                	ret

10000c7e <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000c7e:	1141                	addi	sp,sp,-16
10000c80:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10000c82:	ed01                	bnez	a0,10000c9a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10000c84:	a009                	j	10000c86 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000c86:	1000a537          	lui	a0,0x1000a
10000c8a:	f5850513          	addi	a0,a0,-168 # 10009f58 <.Lanon.85a9ac9c4b06aba26e3d51a8156a02f9.0>
10000c8e:	0d200593          	li	a1,210
10000c92:	00007097          	auipc	ra,0x7
10000c96:	b08080e7          	jalr	-1272(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10000c9a:	0141                	addi	sp,sp,16
10000c9c:	8082                	ret

10000c9e <core::str::<impl str>::len>:
    pub const fn len(&self) -> usize {
10000c9e:	1141                	addi	sp,sp,-16
10000ca0:	c22e                	sw	a1,4(sp)
10000ca2:	85aa                	mv	a1,a0
10000ca4:	4512                	lw	a0,4(sp)
10000ca6:	c42e                	sw	a1,8(sp)
10000ca8:	c62a                	sw	a0,12(sp)
    }
10000caa:	0141                	addi	sp,sp,16
10000cac:	8082                	ret

10000cae <core::cmp::PartialEq::ne>:
    /// and should not be overridden without very good reason.
    #[inline]
    #[must_use]
    #[stable(feature = "rust1", since = "1.0.0")]
    #[rustc_diagnostic_item = "cmp_partialeq_ne"]
    fn ne(&self, other: &Rhs) -> bool {
10000cae:	1141                	addi	sp,sp,-16
10000cb0:	c606                	sw	ra,12(sp)
10000cb2:	c22a                	sw	a0,4(sp)
10000cb4:	c42e                	sw	a1,8(sp)
        !self.eq(other)
10000cb6:	00000097          	auipc	ra,0x0
10000cba:	67e080e7          	jalr	1662(ra) # 10001334 <<shift_test::benchmarks::prot::matrix::Matrix<T,_,_> as core::cmp::PartialEq>::eq>
10000cbe:	00154513          	xori	a0,a0,1
    }
10000cc2:	40b2                	lw	ra,12(sp)
10000cc4:	0141                	addi	sp,sp,16
10000cc6:	8082                	ret

10000cc8 <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>:
        extern "rust-call" fn call_mut(&mut self, args: A) -> F::Output {
10000cc8:	1141                	addi	sp,sp,-16
10000cca:	c606                	sw	ra,12(sp)
10000ccc:	c42e                	sw	a1,8(sp)
            (*self).call_mut(args)
10000cce:	418c                	lw	a1,0(a1)
10000cd0:	00000097          	auipc	ra,0x0
10000cd4:	4de080e7          	jalr	1246(ra) # 100011ae <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}>
        }
10000cd8:	40b2                	lw	ra,12(sp)
10000cda:	0141                	addi	sp,sp,16
10000cdc:	8082                	ret

10000cde <shift_test::benchmarks::prot::matrix::mult_sum_array>:
    println,
    utils::exit::{exit, exit_with_message},
    vars::repeat_modification::{self, MultiVar},
};

fn mult_sum_array<T, const N: usize>(a: [T; N], b: [T; N]) -> T
10000cde:	7139                	addi	sp,sp,-64
10000ce0:	de06                	sw	ra,60(sp)
10000ce2:	ce2e                	sw	a1,28(sp)
10000ce4:	d02a                	sw	a0,32(sp)
10000ce6:	4501                	li	a0,0
where
    T: Default + Copy + Mul<Output = T> + AddAssign,
{
    let mut out = T::default();
10000ce8:	d22a                	sw	a0,36(sp)
10000cea:	458d                	li	a1,3
    for i in 0..N {
10000cec:	00001097          	auipc	ra,0x1
10000cf0:	a58080e7          	jalr	-1448(ra) # 10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000cf4:	d42a                	sw	a0,40(sp)
10000cf6:	d62e                	sw	a1,44(sp)
10000cf8:	a009                	j	10000cfa <shift_test::benchmarks::prot::matrix::mult_sum_array+0x1c>
10000cfa:	1028                	addi	a0,sp,40
10000cfc:	00001097          	auipc	ra,0x1
10000d00:	a34080e7          	jalr	-1484(ra) # 10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000d04:	d82a                	sw	a0,48(sp)
10000d06:	da2e                	sw	a1,52(sp)
10000d08:	5542                	lw	a0,48(sp)
10000d0a:	e511                	bnez	a0,10000d16 <shift_test::benchmarks::prot::matrix::mult_sum_array+0x38>
10000d0c:	a009                	j	10000d0e <shift_test::benchmarks::prot::matrix::mult_sum_array+0x30>
        out += a[i] * b[i];
    }
    out
10000d0e:	5512                	lw	a0,36(sp)
}
10000d10:	50f2                	lw	ra,60(sp)
10000d12:	6121                	addi	sp,sp,64
10000d14:	8082                	ret
    for i in 0..N {
10000d16:	55d2                	lw	a1,52(sp)
10000d18:	ca2e                	sw	a1,20(sp)
10000d1a:	dc2e                	sw	a1,56(sp)
10000d1c:	4509                	li	a0,2
10000d1e:	862e                	mv	a2,a1
10000d20:	cc32                	sw	a2,24(sp)
        out += a[i] * b[i];
10000d22:	02b56063          	bltu	a0,a1,10000d42 <shift_test::benchmarks::prot::matrix::mult_sum_array+0x64>
10000d26:	a009                	j	10000d28 <shift_test::benchmarks::prot::matrix::mult_sum_array+0x4a>
10000d28:	4552                	lw	a0,20(sp)
10000d2a:	5582                	lw	a1,32(sp)
10000d2c:	00251613          	slli	a2,a0,0x2
10000d30:	95b2                	add	a1,a1,a2
10000d32:	418c                	lw	a1,0(a1)
10000d34:	c62e                	sw	a1,12(sp)
10000d36:	458d                	li	a1,3
10000d38:	862a                	mv	a2,a0
10000d3a:	c832                	sw	a2,16(sp)
10000d3c:	00b56d63          	bltu	a0,a1,10000d56 <shift_test::benchmarks::prot::matrix::mult_sum_array+0x78>
10000d40:	a0a1                	j	10000d88 <shift_test::benchmarks::prot::matrix::mult_sum_array+0xaa>
10000d42:	4562                	lw	a0,24(sp)
10000d44:	1000a637          	lui	a2,0x1000a
10000d48:	04860613          	addi	a2,a2,72 # 1000a048 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.1>
10000d4c:	458d                	li	a1,3
10000d4e:	00007097          	auipc	ra,0x7
10000d52:	a8e080e7          	jalr	-1394(ra) # 100077dc <core::panicking::panic_bounds_check>
10000d56:	4532                	lw	a0,12(sp)
10000d58:	45f2                	lw	a1,28(sp)
10000d5a:	4652                	lw	a2,20(sp)
10000d5c:	060a                	slli	a2,a2,0x2
10000d5e:	95b2                	add	a1,a1,a2
10000d60:	418c                	lw	a1,0(a1)
10000d62:	1000a637          	lui	a2,0x1000a
10000d66:	04860613          	addi	a2,a2,72 # 1000a048 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.1>
10000d6a:	00000097          	auipc	ra,0x0
10000d6e:	e8c080e7          	jalr	-372(ra) # 10000bf6 <<i32 as core::ops::arith::Mul>::mul>
10000d72:	85aa                	mv	a1,a0
10000d74:	1000a637          	lui	a2,0x1000a
10000d78:	06860613          	addi	a2,a2,104 # 1000a068 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.3>
10000d7c:	1048                	addi	a0,sp,36
10000d7e:	00000097          	auipc	ra,0x0
10000d82:	e86080e7          	jalr	-378(ra) # 10000c04 <<i32 as core::ops::arith::AddAssign>::add_assign>
10000d86:	bf95                	j	10000cfa <shift_test::benchmarks::prot::matrix::mult_sum_array+0x1c>
10000d88:	4542                	lw	a0,16(sp)
10000d8a:	1000a637          	lui	a2,0x1000a
10000d8e:	05860613          	addi	a2,a2,88 # 1000a058 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.2>
10000d92:	458d                	li	a1,3
10000d94:	00007097          	auipc	ra,0x7
10000d98:	a48080e7          	jalr	-1464(ra) # 100077dc <core::panicking::panic_bounds_check>

10000d9c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero>:

impl<T, const R: usize, const C: usize> Matrix<T, R, C>
where
    T: Default + Copy + Mul<Output = T> + AddAssign + Clone + PartialEq,
{
    pub fn zero() -> Self {
10000d9c:	7159                	addi	sp,sp,-112
10000d9e:	d686                	sw	ra,108(sp)
10000da0:	ca2a                	sw	a0,20(sp)
10000da2:	4501                	li	a0,0
10000da4:	cc2a                	sw	a0,24(sp)
        Matrix {
            matrix: [[T::default(); C]; R],
10000da6:	a009                	j	10000da8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0xc>
10000da8:	45e2                	lw	a1,24(sp)
10000daa:	c82e                	sw	a1,16(sp)
10000dac:	450d                	li	a0,3
10000dae:	00b56d63          	bltu	a0,a1,10000dc8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x2c>
10000db2:	a009                	j	10000db4 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x18>
10000db4:	4542                	lw	a0,16(sp)
10000db6:	00251613          	slli	a2,a0,0x2
10000dba:	08ec                	addi	a1,sp,92
10000dbc:	962e                	add	a2,a2,a1
10000dbe:	4581                	li	a1,0
10000dc0:	c20c                	sw	a1,0(a2)
10000dc2:	0505                	addi	a0,a0,1
10000dc4:	cc2a                	sw	a0,24(sp)
10000dc6:	b7cd                	j	10000da8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0xc>
10000dc8:	4501                	li	a0,0
10000dca:	c62a                	sw	a0,12(sp)
10000dcc:	a009                	j	10000dce <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x32>
10000dce:	45b2                	lw	a1,12(sp)
10000dd0:	c42e                	sw	a1,8(sp)
10000dd2:	450d                	li	a0,3
10000dd4:	02b56363          	bltu	a0,a1,10000dfa <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x5e>
10000dd8:	a009                	j	10000dda <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x3e>
10000dda:	4522                	lw	a0,8(sp)
10000ddc:	00451613          	slli	a2,a0,0x4
10000de0:	086c                	addi	a1,sp,28
10000de2:	962e                	add	a2,a2,a1
10000de4:	55a6                	lw	a1,104(sp)
10000de6:	c64c                	sw	a1,12(a2)
10000de8:	5596                	lw	a1,100(sp)
10000dea:	c60c                	sw	a1,8(a2)
10000dec:	5586                	lw	a1,96(sp)
10000dee:	c24c                	sw	a1,4(a2)
10000df0:	45f6                	lw	a1,92(sp)
10000df2:	c20c                	sw	a1,0(a2)
10000df4:	0505                	addi	a0,a0,1
10000df6:	c62a                	sw	a0,12(sp)
10000df8:	bfd9                	j	10000dce <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x32>
10000dfa:	4552                	lw	a0,20(sp)
10000dfc:	086c                	addi	a1,sp,28
10000dfe:	04000613          	li	a2,64
        Matrix {
10000e02:	00009097          	auipc	ra,0x9
10000e06:	9ea080e7          	jalr	-1558(ra) # 100097ec <memcpy>
        }
    }
10000e0a:	50b6                	lw	ra,108(sp)
10000e0c:	6165                	addi	sp,sp,112
10000e0e:	8082                	ret

10000e10 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero>:
    pub fn zero() -> Self {
10000e10:	711d                	addi	sp,sp,-96
10000e12:	ce86                	sw	ra,92(sp)
10000e14:	cc2a                	sw	a0,24(sp)
10000e16:	4501                	li	a0,0
10000e18:	ce2a                	sw	a0,28(sp)
            matrix: [[T::default(); C]; R],
10000e1a:	a009                	j	10000e1c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0xc>
10000e1c:	45f2                	lw	a1,28(sp)
10000e1e:	ca2e                	sw	a1,20(sp)
10000e20:	4509                	li	a0,2
10000e22:	00b56d63          	bltu	a0,a1,10000e3c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x2c>
10000e26:	a009                	j	10000e28 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x18>
10000e28:	4552                	lw	a0,20(sp)
10000e2a:	00251613          	slli	a2,a0,0x2
10000e2e:	088c                	addi	a1,sp,80
10000e30:	962e                	add	a2,a2,a1
10000e32:	4581                	li	a1,0
10000e34:	c20c                	sw	a1,0(a2)
10000e36:	0505                	addi	a0,a0,1
10000e38:	ce2a                	sw	a0,28(sp)
10000e3a:	b7cd                	j	10000e1c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0xc>
10000e3c:	4501                	li	a0,0
10000e3e:	c82a                	sw	a0,16(sp)
10000e40:	a009                	j	10000e42 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x32>
10000e42:	45c2                	lw	a1,16(sp)
10000e44:	c62e                	sw	a1,12(sp)
10000e46:	450d                	li	a0,3
10000e48:	02b56563          	bltu	a0,a1,10000e72 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x62>
10000e4c:	a009                	j	10000e4e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x3e>
10000e4e:	4532                	lw	a0,12(sp)
10000e50:	00251613          	slli	a2,a0,0x2
10000e54:	00451593          	slli	a1,a0,0x4
10000e58:	40c58633          	sub	a2,a1,a2
10000e5c:	100c                	addi	a1,sp,32
10000e5e:	962e                	add	a2,a2,a1
10000e60:	45e6                	lw	a1,88(sp)
10000e62:	c60c                	sw	a1,8(a2)
10000e64:	45d6                	lw	a1,84(sp)
10000e66:	c24c                	sw	a1,4(a2)
10000e68:	45c6                	lw	a1,80(sp)
10000e6a:	c20c                	sw	a1,0(a2)
10000e6c:	0505                	addi	a0,a0,1
10000e6e:	c82a                	sw	a0,16(sp)
10000e70:	bfc9                	j	10000e42 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero+0x32>
10000e72:	4562                	lw	a0,24(sp)
10000e74:	100c                	addi	a1,sp,32
10000e76:	03000613          	li	a2,48
        Matrix {
10000e7a:	00009097          	auipc	ra,0x9
10000e7e:	972080e7          	jalr	-1678(ra) # 100097ec <memcpy>
    }
10000e82:	40f6                	lw	ra,92(sp)
10000e84:	6125                	addi	sp,sp,96
10000e86:	8082                	ret

10000e88 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>:

    pub fn from(matrix: [[T; C]; R]) -> Self {
10000e88:	1141                	addi	sp,sp,-16
10000e8a:	c606                	sw	ra,12(sp)
10000e8c:	03000613          	li	a2,48
        Self { matrix }
10000e90:	00009097          	auipc	ra,0x9
10000e94:	95c080e7          	jalr	-1700(ra) # 100097ec <memcpy>
    }
10000e98:	40b2                	lw	ra,12(sp)
10000e9a:	0141                	addi	sp,sp,16
10000e9c:	8082                	ret

10000e9e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>:
    pub fn from(matrix: [[T; C]; R]) -> Self {
10000e9e:	1141                	addi	sp,sp,-16
10000ea0:	c606                	sw	ra,12(sp)
10000ea2:	03000613          	li	a2,48
        Self { matrix }
10000ea6:	00009097          	auipc	ra,0x9
10000eaa:	946080e7          	jalr	-1722(ra) # 100097ec <memcpy>
    }
10000eae:	40b2                	lw	ra,12(sp)
10000eb0:	0141                	addi	sp,sp,16
10000eb2:	8082                	ret

10000eb4 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>:
    pub fn from(matrix: [[T; C]; R]) -> Self {
10000eb4:	1141                	addi	sp,sp,-16
10000eb6:	c606                	sw	ra,12(sp)
10000eb8:	04000613          	li	a2,64
        Self { matrix }
10000ebc:	00009097          	auipc	ra,0x9
10000ec0:	930080e7          	jalr	-1744(ra) # 100097ec <memcpy>
    }
10000ec4:	40b2                	lw	ra,12(sp)
10000ec6:	0141                	addi	sp,sp,16
10000ec8:	8082                	ret

10000eca <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip>:

    // Mirrors the matrix along f(x) = -x
    pub fn flip(&self) -> Matrix<T, C, R> {
10000eca:	7175                	addi	sp,sp,-144
10000ecc:	c706                	sw	ra,140(sp)
10000ece:	d02e                	sw	a1,32(sp)
10000ed0:	d22a                	sw	a0,36(sp)
10000ed2:	dcae                	sw	a1,120(sp)
10000ed4:	1028                	addi	a0,sp,40
        let mut flipped = Matrix::zero();
10000ed6:	00000097          	auipc	ra,0x0
10000eda:	f3a080e7          	jalr	-198(ra) # 10000e10 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero>
10000ede:	458d                	li	a1,3

        let col_len = self.matrix.len();
10000ee0:	deae                	sw	a1,124(sp)
10000ee2:	4511                	li	a0,4
        let row_len = self.matrix[0].len();
10000ee4:	c12a                	sw	a0,128(sp)
10000ee6:	4501                	li	a0,0

        for r in 0..col_len {
10000ee8:	00001097          	auipc	ra,0x1
10000eec:	85c080e7          	jalr	-1956(ra) # 10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000ef0:	ccaa                	sw	a0,88(sp)
10000ef2:	ceae                	sw	a1,92(sp)
10000ef4:	a011                	j	10000ef8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x2e>
10000ef6:	a009                	j	10000ef8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x2e>
10000ef8:	08a8                	addi	a0,sp,88
10000efa:	00001097          	auipc	ra,0x1
10000efe:	836080e7          	jalr	-1994(ra) # 10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000f02:	d0aa                	sw	a0,96(sp)
10000f04:	d2ae                	sw	a1,100(sp)
10000f06:	5506                	lw	a0,96(sp)
10000f08:	ed09                	bnez	a0,10000f22 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x58>
10000f0a:	a009                	j	10000f0c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x42>
10000f0c:	5512                	lw	a0,36(sp)
10000f0e:	102c                	addi	a1,sp,40
10000f10:	03000613          	li	a2,48
            for c in 0..row_len {
                flipped.matrix[c][r] = self.matrix[r][c];
            }
        }

        flipped
10000f14:	00009097          	auipc	ra,0x9
10000f18:	8d8080e7          	jalr	-1832(ra) # 100097ec <memcpy>
    }
10000f1c:	40ba                	lw	ra,140(sp)
10000f1e:	6149                	addi	sp,sp,144
10000f20:	8082                	ret
        for r in 0..col_len {
10000f22:	5516                	lw	a0,100(sp)
10000f24:	ce2a                	sw	a0,28(sp)
10000f26:	c32a                	sw	a0,132(sp)
10000f28:	4501                	li	a0,0
10000f2a:	4591                	li	a1,4
            for c in 0..row_len {
10000f2c:	00001097          	auipc	ra,0x1
10000f30:	818080e7          	jalr	-2024(ra) # 10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10000f34:	d4aa                	sw	a0,104(sp)
10000f36:	d6ae                	sw	a1,108(sp)
10000f38:	a009                	j	10000f3a <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x70>
10000f3a:	10a8                	addi	a0,sp,104
10000f3c:	00000097          	auipc	ra,0x0
10000f40:	7f4080e7          	jalr	2036(ra) # 10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10000f44:	d8aa                	sw	a0,112(sp)
10000f46:	daae                	sw	a1,116(sp)
10000f48:	5546                	lw	a0,112(sp)
10000f4a:	d555                	beqz	a0,10000ef6 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x2c>
10000f4c:	a009                	j	10000f4e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x84>
10000f4e:	45f2                	lw	a1,28(sp)
10000f50:	5556                	lw	a0,116(sp)
10000f52:	ca2a                	sw	a0,20(sp)
10000f54:	c52a                	sw	a0,136(sp)
10000f56:	4509                	li	a0,2
10000f58:	862e                	mv	a2,a1
10000f5a:	cc32                	sw	a2,24(sp)
                flipped.matrix[c][r] = self.matrix[r][c];
10000f5c:	00b56a63          	bltu	a0,a1,10000f70 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0xa6>
10000f60:	a009                	j	10000f62 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x98>
10000f62:	4552                	lw	a0,20(sp)
10000f64:	4591                	li	a1,4
10000f66:	862a                	mv	a2,a0
10000f68:	c832                	sw	a2,16(sp)
10000f6a:	00b56d63          	bltu	a0,a1,10000f84 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0xba>
10000f6e:	a81d                	j	10000fa4 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0xda>
10000f70:	4562                	lw	a0,24(sp)
10000f72:	1000a637          	lui	a2,0x1000a
10000f76:	07860613          	addi	a2,a2,120 # 1000a078 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.4>
10000f7a:	458d                	li	a1,3
10000f7c:	00007097          	auipc	ra,0x7
10000f80:	860080e7          	jalr	-1952(ra) # 100077dc <core::panicking::panic_bounds_check>
10000f84:	4552                	lw	a0,20(sp)
10000f86:	5582                	lw	a1,32(sp)
10000f88:	4672                	lw	a2,28(sp)
10000f8a:	0612                	slli	a2,a2,0x4
10000f8c:	95b2                	add	a1,a1,a2
10000f8e:	00251613          	slli	a2,a0,0x2
10000f92:	95b2                	add	a1,a1,a2
10000f94:	418c                	lw	a1,0(a1)
10000f96:	c42e                	sw	a1,8(sp)
10000f98:	4591                	li	a1,4
10000f9a:	862a                	mv	a2,a0
10000f9c:	c632                	sw	a2,12(sp)
10000f9e:	00b56d63          	bltu	a0,a1,10000fb8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0xee>
10000fa2:	a015                	j	10000fc6 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0xfc>
10000fa4:	4542                	lw	a0,16(sp)
10000fa6:	1000a637          	lui	a2,0x1000a
10000faa:	07860613          	addi	a2,a2,120 # 1000a078 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.4>
10000fae:	4591                	li	a1,4
10000fb0:	00007097          	auipc	ra,0x7
10000fb4:	82c080e7          	jalr	-2004(ra) # 100077dc <core::panicking::panic_bounds_check>
10000fb8:	4572                	lw	a0,28(sp)
10000fba:	458d                	li	a1,3
10000fbc:	862a                	mv	a2,a0
10000fbe:	c232                	sw	a2,4(sp)
10000fc0:	00b56d63          	bltu	a0,a1,10000fda <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x110>
10000fc4:	a80d                	j	10000ff6 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x12c>
10000fc6:	4532                	lw	a0,12(sp)
10000fc8:	1000a637          	lui	a2,0x1000a
10000fcc:	08860613          	addi	a2,a2,136 # 1000a088 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.5>
10000fd0:	4591                	li	a1,4
10000fd2:	00007097          	auipc	ra,0x7
10000fd6:	80a080e7          	jalr	-2038(ra) # 100077dc <core::panicking::panic_bounds_check>
10000fda:	4522                	lw	a0,8(sp)
10000fdc:	4672                	lw	a2,28(sp)
10000fde:	45d2                	lw	a1,20(sp)
10000fe0:	00259693          	slli	a3,a1,0x2
10000fe4:	0592                	slli	a1,a1,0x4
10000fe6:	40d586b3          	sub	a3,a1,a3
10000fea:	102c                	addi	a1,sp,40
10000fec:	95b6                	add	a1,a1,a3
10000fee:	060a                	slli	a2,a2,0x2
10000ff0:	95b2                	add	a1,a1,a2
10000ff2:	c188                	sw	a0,0(a1)
            for c in 0..row_len {
10000ff4:	b799                	j	10000f3a <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip+0x70>
10000ff6:	4512                	lw	a0,4(sp)
                flipped.matrix[c][r] = self.matrix[r][c];
10000ff8:	1000a637          	lui	a2,0x1000a
10000ffc:	08860613          	addi	a2,a2,136 # 1000a088 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.5>
10001000:	458d                	li	a1,3
10001002:	00006097          	auipc	ra,0x6
10001006:	7da080e7          	jalr	2010(ra) # 100077dc <core::panicking::panic_bounds_check>

1000100a <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot>:

    pub fn dot<const N: usize>(&self, other: &Matrix<T, C, N>) -> Result<Matrix<T, R, N>, ()> {
1000100a:	7169                	addi	sp,sp,-304
1000100c:	12112623          	sw	ra,300(sp)
10001010:	d632                	sw	a2,44(sp)
10001012:	d22e                	sw	a1,36(sp)
10001014:	d42a                	sw	a0,40(sp)
10001016:	10b12c23          	sw	a1,280(sp)
1000101a:	10c12e23          	sw	a2,284(sp)
1000101e:	1808                	addi	a0,sp,48
        let mut out = Matrix::zero();
10001020:	00000097          	auipc	ra,0x0
10001024:	d7c080e7          	jalr	-644(ra) # 10000d9c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::zero>
10001028:	55b2                	lw	a1,44(sp)
1000102a:	1888                	addi	a0,sp,112
        let other = other.flip();
1000102c:	00000097          	auipc	ra,0x0
10001030:	e9e080e7          	jalr	-354(ra) # 10000eca <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::flip>
10001034:	4501                	li	a0,0
10001036:	4591                	li	a1,4

        for r in 0..self.matrix.len() {
10001038:	00000097          	auipc	ra,0x0
1000103c:	70c080e7          	jalr	1804(ra) # 10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10001040:	d12a                	sw	a0,160(sp)
10001042:	d32e                	sw	a1,164(sp)
10001044:	a011                	j	10001048 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x3e>
10001046:	a009                	j	10001048 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x3e>
10001048:	1108                	addi	a0,sp,160
1000104a:	00000097          	auipc	ra,0x0
1000104e:	6e6080e7          	jalr	1766(ra) # 10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10001052:	d52a                	sw	a0,168(sp)
10001054:	d72e                	sw	a1,172(sp)
10001056:	552a                	lw	a0,168(sp)
10001058:	e91d                	bnez	a0,1000108e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x84>
1000105a:	a009                	j	1000105c <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x52>
1000105c:	09a8                	addi	a0,sp,216
1000105e:	ce2a                	sw	a0,28(sp)
10001060:	180c                	addi	a1,sp,48
10001062:	04000613          	li	a2,64
10001066:	d032                	sw	a2,32(sp)
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
                out.matrix[r][c] = sm;
            }
        }

        Ok(out)
10001068:	00008097          	auipc	ra,0x8
1000106c:	784080e7          	jalr	1924(ra) # 100097ec <memcpy>
10001070:	45f2                	lw	a1,28(sp)
10001072:	5602                	lw	a2,32(sp)
10001074:	5522                	lw	a0,40(sp)
10001076:	0511                	addi	a0,a0,4
10001078:	00008097          	auipc	ra,0x8
1000107c:	774080e7          	jalr	1908(ra) # 100097ec <memcpy>
10001080:	55a2                	lw	a1,40(sp)
10001082:	4501                	li	a0,0
10001084:	c188                	sw	a0,0(a1)
    }
10001086:	12c12083          	lw	ra,300(sp)
1000108a:	6155                	addi	sp,sp,304
1000108c:	8082                	ret
        for r in 0..self.matrix.len() {
1000108e:	553a                	lw	a0,172(sp)
10001090:	cc2a                	sw	a0,24(sp)
10001092:	12a12023          	sw	a0,288(sp)
10001096:	4501                	li	a0,0
10001098:	4591                	li	a1,4
            for c in 0..other.matrix.len() {
1000109a:	00000097          	auipc	ra,0x0
1000109e:	6aa080e7          	jalr	1706(ra) # 10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
100010a2:	d92a                	sw	a0,176(sp)
100010a4:	db2e                	sw	a1,180(sp)
100010a6:	a009                	j	100010a8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x9e>
100010a8:	1908                	addi	a0,sp,176
100010aa:	00000097          	auipc	ra,0x0
100010ae:	686080e7          	jalr	1670(ra) # 10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
100010b2:	dd2a                	sw	a0,184(sp)
100010b4:	df2e                	sw	a1,188(sp)
100010b6:	556a                	lw	a0,184(sp)
100010b8:	d559                	beqz	a0,10001046 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x3c>
100010ba:	a009                	j	100010bc <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0xb2>
100010bc:	45e2                	lw	a1,24(sp)
100010be:	557a                	lw	a0,188(sp)
100010c0:	c82a                	sw	a0,16(sp)
100010c2:	12a12223          	sw	a0,292(sp)
100010c6:	450d                	li	a0,3
100010c8:	862e                	mv	a2,a1
100010ca:	ca32                	sw	a2,20(sp)
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
100010cc:	02b56763          	bltu	a0,a1,100010fa <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0xf0>
100010d0:	a009                	j	100010d2 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0xc8>
100010d2:	4542                	lw	a0,16(sp)
100010d4:	5592                	lw	a1,36(sp)
100010d6:	4662                	lw	a2,24(sp)
100010d8:	00261693          	slli	a3,a2,0x2
100010dc:	0612                	slli	a2,a2,0x4
100010de:	8e15                	sub	a2,a2,a3
100010e0:	95b2                	add	a1,a1,a2
100010e2:	4590                	lw	a2,8(a1)
100010e4:	c5b2                	sw	a2,200(sp)
100010e6:	41d0                	lw	a2,4(a1)
100010e8:	c3b2                	sw	a2,196(sp)
100010ea:	418c                	lw	a1,0(a1)
100010ec:	c1ae                	sw	a1,192(sp)
100010ee:	4591                	li	a1,4
100010f0:	862a                	mv	a2,a0
100010f2:	c632                	sw	a2,12(sp)
100010f4:	00b56d63          	bltu	a0,a1,1000110e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x104>
100010f8:	a899                	j	1000114e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x144>
100010fa:	4552                	lw	a0,20(sp)
100010fc:	1000a637          	lui	a2,0x1000a
10001100:	09860613          	addi	a2,a2,152 # 1000a098 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.6>
10001104:	4591                	li	a1,4
10001106:	00006097          	auipc	ra,0x6
1000110a:	6d6080e7          	jalr	1750(ra) # 100077dc <core::panicking::panic_bounds_check>
1000110e:	4542                	lw	a0,16(sp)
10001110:	00251593          	slli	a1,a0,0x2
10001114:	0512                	slli	a0,a0,0x4
10001116:	40b505b3          	sub	a1,a0,a1
1000111a:	1888                	addi	a0,sp,112
1000111c:	952e                	add	a0,a0,a1
1000111e:	450c                	lw	a1,8(a0)
10001120:	cbae                	sw	a1,212(sp)
10001122:	414c                	lw	a1,4(a0)
10001124:	c9ae                	sw	a1,208(sp)
10001126:	4108                	lw	a0,0(a0)
10001128:	c7aa                	sw	a0,204(sp)
1000112a:	0188                	addi	a0,sp,192
1000112c:	01ec                	addi	a1,sp,204
1000112e:	00000097          	auipc	ra,0x0
10001132:	bb0080e7          	jalr	-1104(ra) # 10000cde <shift_test::benchmarks::prot::matrix::mult_sum_array>
10001136:	85aa                	mv	a1,a0
10001138:	4562                	lw	a0,24(sp)
1000113a:	862e                	mv	a2,a1
1000113c:	c232                	sw	a2,4(sp)
1000113e:	12b12423          	sw	a1,296(sp)
10001142:	4591                	li	a1,4
10001144:	862a                	mv	a2,a0
10001146:	c432                	sw	a2,8(sp)
                out.matrix[r][c] = sm;
10001148:	00b56d63          	bltu	a0,a1,10001162 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x158>
1000114c:	a015                	j	10001170 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x166>
1000114e:	4532                	lw	a0,12(sp)
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
10001150:	1000a637          	lui	a2,0x1000a
10001154:	0a860613          	addi	a2,a2,168 # 1000a0a8 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.7>
10001158:	4591                	li	a1,4
1000115a:	00006097          	auipc	ra,0x6
1000115e:	682080e7          	jalr	1666(ra) # 100077dc <core::panicking::panic_bounds_check>
10001162:	4542                	lw	a0,16(sp)
10001164:	4591                	li	a1,4
10001166:	862a                	mv	a2,a0
10001168:	c032                	sw	a2,0(sp)
                out.matrix[r][c] = sm;
1000116a:	00b56d63          	bltu	a0,a1,10001184 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x17a>
1000116e:	a035                	j	1000119a <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x190>
10001170:	4522                	lw	a0,8(sp)
10001172:	1000a637          	lui	a2,0x1000a
10001176:	0b860613          	addi	a2,a2,184 # 1000a0b8 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.8>
1000117a:	4591                	li	a1,4
1000117c:	00006097          	auipc	ra,0x6
10001180:	660080e7          	jalr	1632(ra) # 100077dc <core::panicking::panic_bounds_check>
10001184:	4512                	lw	a0,4(sp)
10001186:	4642                	lw	a2,16(sp)
10001188:	45e2                	lw	a1,24(sp)
1000118a:	00459693          	slli	a3,a1,0x4
1000118e:	180c                	addi	a1,sp,48
10001190:	95b6                	add	a1,a1,a3
10001192:	060a                	slli	a2,a2,0x2
10001194:	95b2                	add	a1,a1,a2
10001196:	c188                	sw	a0,0(a1)
            for c in 0..other.matrix.len() {
10001198:	bf01                	j	100010a8 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot+0x9e>
1000119a:	4502                	lw	a0,0(sp)
                out.matrix[r][c] = sm;
1000119c:	1000a637          	lui	a2,0x1000a
100011a0:	0b860613          	addi	a2,a2,184 # 1000a0b8 <.Lanon.27f36de79b20d0cb1ea31939ef33fc63.8>
100011a4:	4591                	li	a1,4
100011a6:	00006097          	auipc	ra,0x6
100011aa:	636080e7          	jalr	1590(ra) # 100077dc <core::panicking::panic_bounds_check>

100011ae <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}>:
    //     );
    //     println!("TEST: Matrix - PASSED");
    //     return;
    // }

    if let Ok(res) = checkpoint(2, || {
100011ae:	7145                	addi	sp,sp,-464
100011b0:	1c112623          	sw	ra,460(sp)
100011b4:	c62a                	sw	a0,12(sp)
100011b6:	1cb12423          	sw	a1,456(sp)
100011ba:	4505                	li	a0,1
        let m1 = Matrix::from([[1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12]]);
100011bc:	dcaa                	sw	a0,120(sp)
100011be:	4509                	li	a0,2
100011c0:	deaa                	sw	a0,124(sp)
100011c2:	450d                	li	a0,3
100011c4:	c12a                	sw	a0,128(sp)
100011c6:	4511                	li	a0,4
100011c8:	c32a                	sw	a0,132(sp)
100011ca:	4515                	li	a0,5
100011cc:	c52a                	sw	a0,136(sp)
100011ce:	4519                	li	a0,6
100011d0:	c72a                	sw	a0,140(sp)
100011d2:	451d                	li	a0,7
100011d4:	c92a                	sw	a0,144(sp)
100011d6:	4521                	li	a0,8
100011d8:	cb2a                	sw	a0,148(sp)
100011da:	4525                	li	a0,9
100011dc:	cd2a                	sw	a0,152(sp)
100011de:	4529                	li	a0,10
100011e0:	cf2a                	sw	a0,156(sp)
100011e2:	452d                	li	a0,11
100011e4:	d12a                	sw	a0,160(sp)
100011e6:	4531                	li	a0,12
100011e8:	d32a                	sw	a0,164(sp)
100011ea:	450a                	lw	a0,128(sp)
100011ec:	c8aa                	sw	a0,80(sp)
100011ee:	5576                	lw	a0,124(sp)
100011f0:	c6aa                	sw	a0,76(sp)
100011f2:	5566                	lw	a0,120(sp)
100011f4:	c4aa                	sw	a0,72(sp)
100011f6:	453a                	lw	a0,140(sp)
100011f8:	ceaa                	sw	a0,92(sp)
100011fa:	452a                	lw	a0,136(sp)
100011fc:	ccaa                	sw	a0,88(sp)
100011fe:	451a                	lw	a0,132(sp)
10001200:	caaa                	sw	a0,84(sp)
10001202:	456a                	lw	a0,152(sp)
10001204:	d4aa                	sw	a0,104(sp)
10001206:	455a                	lw	a0,148(sp)
10001208:	d2aa                	sw	a0,100(sp)
1000120a:	454a                	lw	a0,144(sp)
1000120c:	d0aa                	sw	a0,96(sp)
1000120e:	551a                	lw	a0,164(sp)
10001210:	daaa                	sw	a0,116(sp)
10001212:	550a                	lw	a0,160(sp)
10001214:	d8aa                	sw	a0,112(sp)
10001216:	457a                	lw	a0,156(sp)
10001218:	d6aa                	sw	a0,108(sp)
1000121a:	0828                	addi	a0,sp,24
1000121c:	c82a                	sw	a0,16(sp)
1000121e:	00ac                	addi	a1,sp,72
10001220:	00000097          	auipc	ra,0x0
10001224:	c7e080e7          	jalr	-898(ra) # 10000e9e <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>
10001228:	4535                	li	a0,13
        let m2 = Matrix::from([[13, 14, 15, 16], [17, 18, 19, 20], [21, 22, 23, 24]]);
1000122a:	10a12423          	sw	a0,264(sp)
1000122e:	4539                	li	a0,14
10001230:	10a12623          	sw	a0,268(sp)
10001234:	453d                	li	a0,15
10001236:	10a12823          	sw	a0,272(sp)
1000123a:	4541                	li	a0,16
1000123c:	10a12a23          	sw	a0,276(sp)
10001240:	4545                	li	a0,17
10001242:	10a12c23          	sw	a0,280(sp)
10001246:	4549                	li	a0,18
10001248:	10a12e23          	sw	a0,284(sp)
1000124c:	454d                	li	a0,19
1000124e:	12a12023          	sw	a0,288(sp)
10001252:	4551                	li	a0,20
10001254:	12a12223          	sw	a0,292(sp)
10001258:	4555                	li	a0,21
1000125a:	12a12423          	sw	a0,296(sp)
1000125e:	4559                	li	a0,22
10001260:	12a12623          	sw	a0,300(sp)
10001264:	455d                	li	a0,23
10001266:	12a12823          	sw	a0,304(sp)
1000126a:	4561                	li	a0,24
1000126c:	12a12a23          	sw	a0,308(sp)
10001270:	11412503          	lw	a0,276(sp)
10001274:	d3aa                	sw	a0,228(sp)
10001276:	11012503          	lw	a0,272(sp)
1000127a:	d1aa                	sw	a0,224(sp)
1000127c:	10c12503          	lw	a0,268(sp)
10001280:	cfaa                	sw	a0,220(sp)
10001282:	10812503          	lw	a0,264(sp)
10001286:	cdaa                	sw	a0,216(sp)
10001288:	12412503          	lw	a0,292(sp)
1000128c:	dbaa                	sw	a0,244(sp)
1000128e:	12012503          	lw	a0,288(sp)
10001292:	d9aa                	sw	a0,240(sp)
10001294:	11c12503          	lw	a0,284(sp)
10001298:	d7aa                	sw	a0,236(sp)
1000129a:	11812503          	lw	a0,280(sp)
1000129e:	d5aa                	sw	a0,232(sp)
100012a0:	13412503          	lw	a0,308(sp)
100012a4:	10a12223          	sw	a0,260(sp)
100012a8:	13012503          	lw	a0,304(sp)
100012ac:	10a12023          	sw	a0,256(sp)
100012b0:	12c12503          	lw	a0,300(sp)
100012b4:	dfaa                	sw	a0,252(sp)
100012b6:	12812503          	lw	a0,296(sp)
100012ba:	ddaa                	sw	a0,248(sp)
100012bc:	1128                	addi	a0,sp,168
100012be:	ca2a                	sw	a0,20(sp)
100012c0:	09ac                	addi	a1,sp,216
100012c2:	00000097          	auipc	ra,0x0
100012c6:	bc6080e7          	jalr	-1082(ra) # 10000e88 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>
100012ca:	45c2                	lw	a1,16(sp)
100012cc:	4652                	lw	a2,20(sp)
100012ce:	1a28                	addi	a0,sp,312

        match m1.dot(&m2) {
100012d0:	00000097          	auipc	ra,0x0
100012d4:	d3a080e7          	jalr	-710(ra) # 1000100a <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::dot>
100012d8:	13812503          	lw	a0,312(sp)
100012dc:	e905                	bnez	a0,1000130c <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}+0x15e>
100012de:	a009                	j	100012e0 <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}+0x132>
            Ok(res) => Ok(res),
100012e0:	1a6c                	addi	a1,sp,316
100012e2:	1ae8                	addi	a0,sp,380
100012e4:	c22a                	sw	a0,4(sp)
100012e6:	04000613          	li	a2,64
100012ea:	c432                	sw	a2,8(sp)
100012ec:	00008097          	auipc	ra,0x8
100012f0:	500080e7          	jalr	1280(ra) # 100097ec <memcpy>
100012f4:	4592                	lw	a1,4(sp)
100012f6:	4622                	lw	a2,8(sp)
100012f8:	4532                	lw	a0,12(sp)
100012fa:	0511                	addi	a0,a0,4
100012fc:	00008097          	auipc	ra,0x8
10001300:	4f0080e7          	jalr	1264(ra) # 100097ec <memcpy>
10001304:	45b2                	lw	a1,12(sp)
10001306:	4501                	li	a0,0
10001308:	c188                	sw	a0,0(a1)
1000130a:	a00d                	j	1000132c <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}+0x17e>
1000130c:	45b2                	lw	a1,12(sp)
1000130e:	4511                	li	a0,4
            Err(_) => Err(Error::Retry),
10001310:	1aa12e23          	sw	a0,444(sp)
10001314:	1c412503          	lw	a0,452(sp)
10001318:	c5c8                	sw	a0,12(a1)
1000131a:	1c012503          	lw	a0,448(sp)
1000131e:	c588                	sw	a0,8(a1)
10001320:	1bc12503          	lw	a0,444(sp)
10001324:	c1c8                	sw	a0,4(a1)
10001326:	4505                	li	a0,1
10001328:	c188                	sw	a0,0(a1)
1000132a:	a009                	j	1000132c <shift_test::benchmarks::prot::matrix::dot_product_test::{{closure}}+0x17e>
        }
    }) {
1000132c:	1cc12083          	lw	ra,460(sp)
10001330:	6179                	addi	sp,sp,464
10001332:	8082                	ret

10001334 <<shift_test::benchmarks::prot::matrix::Matrix<T,_,_> as core::cmp::PartialEq>::eq>:
#[derive(Debug, PartialEq)]
10001334:	1141                	addi	sp,sp,-16
10001336:	c606                	sw	ra,12(sp)
10001338:	c22a                	sw	a0,4(sp)
1000133a:	c42e                	sw	a1,8(sp)
    matrix: [[T; C]; R],
1000133c:	00001097          	auipc	ra,0x1
10001340:	c14080e7          	jalr	-1004(ra) # 10001f50 <core::array::equality::<impl core::cmp::PartialEq<[U; N]> for [T; N]>::eq>
#[derive(Debug, PartialEq)]
10001344:	40b2                	lw	ra,12(sp)
10001346:	0141                	addi	sp,sp,16
10001348:	8082                	ret

1000134a <core::alloc::layout::Layout::from_size_align_unchecked>:
    pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Self {
1000134a:	1101                	addi	sp,sp,-32
1000134c:	ce06                	sw	ra,28(sp)
1000134e:	c62e                	sw	a1,12(sp)
10001350:	c82a                	sw	a0,16(sp)
10001352:	ca2a                	sw	a0,20(sp)
10001354:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
10001356:	a009                	j	10001358 <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
10001358:	45b2                	lw	a1,12(sp)
1000135a:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
1000135c:	00000097          	auipc	ra,0x0
10001360:	014080e7          	jalr	20(ra) # 10001370 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10001364:	a009                	j	10001366 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
10001366:	45c2                	lw	a1,16(sp)
10001368:	4532                	lw	a0,12(sp)
    }
1000136a:	40f2                	lw	ra,28(sp)
1000136c:	6105                	addi	sp,sp,32
1000136e:	8082                	ret

10001370 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001370:	1141                	addi	sp,sp,-16
10001372:	c606                	sw	ra,12(sp)
10001374:	c22a                	sw	a0,4(sp)
10001376:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10001378:	00008097          	auipc	ra,0x8
1000137c:	d08080e7          	jalr	-760(ra) # 10009080 <core::alloc::layout::Layout::is_size_align_valid>
10001380:	ed01                	bnez	a0,10001398 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10001382:	a009                	j	10001384 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001384:	1000a537          	lui	a0,0x1000a
10001388:	0c850513          	addi	a0,a0,200 # 1000a0c8 <.Lanon.3a4621c18689c65eb79062568f8adf96.0>
1000138c:	11900593          	li	a1,281
10001390:	00006097          	auipc	ra,0x6
10001394:	40a080e7          	jalr	1034(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10001398:	40b2                	lw	ra,12(sp)
1000139a:	0141                	addi	sp,sp,16
1000139c:	8082                	ret

1000139e <shift_test::utils::time::cycles>:
unsafe extern "C" {
    fn get_cycles() -> u64;
}

pub fn cycles() -> u64 {
1000139e:	1141                	addi	sp,sp,-16
100013a0:	c606                	sw	ra,12(sp)
    unsafe { get_cycles() }
100013a2:	00001097          	auipc	ra,0x1
100013a6:	600080e7          	jalr	1536(ra) # 100029a2 <get_cycles>
}
100013aa:	40b2                	lw	ra,12(sp)
100013ac:	0141                	addi	sp,sp,16
100013ae:	8082                	ret

100013b0 <core::slice::raw::from_raw_parts::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100013b0:	711d                	addi	sp,sp,-96
100013b2:	ca36                	sw	a3,20(sp)
100013b4:	cc32                	sw	a2,24(sp)
100013b6:	ce2e                	sw	a1,28(sp)
100013b8:	d02a                	sw	a0,32(sp)
100013ba:	c0aa                	sw	a0,64(sp)
100013bc:	c2ae                	sw	a1,68(sp)
100013be:	c4b2                	sw	a2,72(sp)
100013c0:	c6b6                	sw	a3,76(sp)
100013c2:	4581                	li	a1,0
    is_zst: bool,
100013c4:	04b10923          	sb	a1,82(sp)
            $(#[$compiletime_attr:meta])* $compiletime:block
        else
            $(#[$runtime_attr:meta])* $runtime:block
    ) => {{
        $(#[$runtime_attr])*
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
100013c8:	04b109a3          	sb	a1,83(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100013cc:	1000a5b7          	lui	a1,0x1000a
100013d0:	20c58593          	addi	a1,a1,524 # 1000a20c <.Lanon.4470304ab5e34ce41c5b1f449781ca38.1>
100013d4:	caae                	sw	a1,84(sp)
                data: *mut () = data as *mut (),
                size: usize = size_of::<T>(),
                align: usize = align_of::<T>(),
                len: usize = len,
            ) =>
            ub_checks::maybe_is_aligned_and_not_null(data, align, false)
100013d6:	ccaa                	sw	a0,88(sp)
100013d8:	00165513          	srli	a0,a2,0x1
100013dc:	555555b7          	lui	a1,0x55555
100013e0:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45455555>
100013e4:	8d6d                	and	a0,a0,a1
100013e6:	40a605b3          	sub	a1,a2,a0
100013ea:	33333537          	lui	a0,0x33333
100013ee:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100013f2:	00c5f533          	and	a0,a1,a2
100013f6:	8189                	srli	a1,a1,0x2
100013f8:	8df1                	and	a1,a1,a2
100013fa:	952e                	add	a0,a0,a1
100013fc:	00455593          	srli	a1,a0,0x4
10001400:	952e                	add	a0,a0,a1
10001402:	0f0f15b7          	lui	a1,0xf0f1
10001406:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
1000140a:	8d6d                	and	a0,a0,a1
1000140c:	010105b7          	lui	a1,0x1010
10001410:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10001414:	02b50533          	mul	a0,a0,a1
10001418:	8161                	srli	a0,a0,0x18
1000141a:	ceaa                	sw	a0,92(sp)
1000141c:	4576                	lw	a0,92(sp)
1000141e:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001420:	00b51b63          	bne	a0,a1,10001436 <core::slice::raw::from_raw_parts::precondition_check+0x86>
10001424:	a009                	j	10001426 <core::slice::raw::from_raw_parts::precondition_check+0x76>
10001426:	5502                	lw	a0,32(sp)
10001428:	45e2                	lw	a1,24(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000142a:	862a                	mv	a2,a0
1000142c:	c832                	sw	a2,16(sp)
        self.addr() & (align - 1) == 0
1000142e:	15fd                	addi	a1,a1,-1
10001430:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001432:	cd1d                	beqz	a0,10001470 <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10001434:	a089                	j	10001476 <core::slice::raw::from_raw_parts::precondition_check+0xc6>
        Arguments { pieces, fmt: None, args: &[] }
10001436:	1000a537          	lui	a0,0x1000a
1000143a:	20c50513          	addi	a0,a0,524 # 1000a20c <.Lanon.4470304ab5e34ce41c5b1f449781ca38.1>
1000143e:	d22a                	sw	a0,36(sp)
10001440:	4505                	li	a0,1
10001442:	d42a                	sw	a0,40(sp)
10001444:	1000a537          	lui	a0,0x1000a
10001448:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
1000144c:	e1850513          	addi	a0,a0,-488
10001450:	4148                	lw	a0,4(a0)
10001452:	da2e                	sw	a1,52(sp)
10001454:	dc2a                	sw	a0,56(sp)
10001456:	4511                	li	a0,4
10001458:	d62a                	sw	a0,44(sp)
1000145a:	4501                	li	a0,0
1000145c:	d82a                	sw	a0,48(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000145e:	1000a5b7          	lui	a1,0x1000a
10001462:	42858593          	addi	a1,a1,1064 # 1000a428 <.Lanon.4470304ab5e34ce41c5b1f449781ca38.7>
10001466:	1048                	addi	a0,sp,36
10001468:	00006097          	auipc	ra,0x6
1000146c:	286080e7          	jalr	646(ra) # 100076ee <core::panicking::panic_fmt>
10001470:	4542                	lw	a0,16(sp)
10001472:	e501                	bnez	a0,1000147a <core::slice::raw::from_raw_parts::precondition_check+0xca>
10001474:	a011                	j	10001478 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001476:	a009                	j	10001478 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001478:	a0b1                	j	100014c4 <core::slice::raw::from_raw_parts::precondition_check+0x114>
1000147a:	4572                	lw	a0,28(sp)
    )
}

#[inline]
pub(crate) const fn is_valid_allocation_size(size: usize, len: usize) -> bool {
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
1000147c:	00153593          	seqz	a1,a0
10001480:	c62e                	sw	a1,12(sp)
10001482:	e509                	bnez	a0,1000148c <core::slice::raw::from_raw_parts::precondition_check+0xdc>
10001484:	a009                	j	10001486 <core::slice::raw::from_raw_parts::precondition_check+0xd6>
10001486:	557d                	li	a0,-1
10001488:	de2a                	sw	a0,60(sp)
1000148a:	a029                	j	10001494 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
1000148c:	4532                	lw	a0,12(sp)
1000148e:	8905                	andi	a0,a0,1
10001490:	ed19                	bnez	a0,100014ae <core::slice::raw::from_raw_parts::precondition_check+0xfe>
10001492:	a031                	j	1000149e <core::slice::raw::from_raw_parts::precondition_check+0xee>
10001494:	45d2                	lw	a1,20(sp)
    len <= max_len
10001496:	5572                	lw	a0,60(sp)
                && ub_checks::is_valid_allocation_size(size, len)
10001498:	02b57463          	bgeu	a0,a1,100014c0 <core::slice::raw::from_raw_parts::precondition_check+0x110>
1000149c:	a00d                	j	100014be <core::slice::raw::from_raw_parts::precondition_check+0x10e>
1000149e:	45f2                	lw	a1,28(sp)
100014a0:	80000537          	lui	a0,0x80000
100014a4:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6fefffff>
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
100014a6:	02b55533          	divu	a0,a0,a1
100014aa:	de2a                	sw	a0,60(sp)
100014ac:	b7e5                	j	10001494 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
100014ae:	1000a537          	lui	a0,0x1000a
100014b2:	28850513          	addi	a0,a0,648 # 1000a288 <.Lanon.4470304ab5e34ce41c5b1f449781ca38.3>
100014b6:	00008097          	auipc	ra,0x8
100014ba:	bf4080e7          	jalr	-1036(ra) # 100090aa <core::panicking::panic_const::panic_const_div_by_zero>
100014be:	a019                	j	100014c4 <core::slice::raw::from_raw_parts::precondition_check+0x114>
            }
100014c0:	6125                	addi	sp,sp,96
100014c2:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100014c4:	1000a537          	lui	a0,0x1000a
100014c8:	29850513          	addi	a0,a0,664 # 1000a298 <.Lanon.4470304ab5e34ce41c5b1f449781ca38.4>
100014cc:	11700593          	li	a1,279
100014d0:	00006097          	auipc	ra,0x6
100014d4:	2ca080e7          	jalr	714(ra) # 1000779a <core::panicking::panic_nounwind>

100014d8 <rust_begin_unwind>:
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
100014d8:	1141                	addi	sp,sp,-16
100014da:	c62a                	sw	a0,12(sp)
    unsafe { return_to_checkpoint("panic") }
100014dc:	1000a537          	lui	a0,0x1000a
100014e0:	43950513          	addi	a0,a0,1081 # 1000a439 <.Lanon.316445ad640185183fda10fe3239fa4d.1>
100014e4:	4595                	li	a1,5
100014e6:	00000097          	auipc	ra,0x0
100014ea:	482080e7          	jalr	1154(ra) # 10001968 <shift_test::checkpoint::return_to_checkpoint>

100014ee <__rust_alloc>:
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
100014ee:	1141                	addi	sp,sp,-16
100014f0:	c606                	sw	ra,12(sp)
100014f2:	c22a                	sw	a0,4(sp)
100014f4:	c42e                	sw	a1,8(sp)
100014f6:	00000097          	auipc	ra,0x0
100014fa:	e54080e7          	jalr	-428(ra) # 1000134a <core::alloc::layout::Layout::from_size_align_unchecked>
100014fe:	c02a                	sw	a0,0(sp)
10001500:	862e                	mv	a2,a1
10001502:	4582                	lw	a1,0(sp)
10001504:	1000a537          	lui	a0,0x1000a
10001508:	43e50513          	addi	a0,a0,1086 # 1000a43e <.Lanon.316445ad640185183fda10fe3239fa4d.2>
1000150c:	00005097          	auipc	ra,0x5
10001510:	64c080e7          	jalr	1612(ra) # 10006b58 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10001514:	40b2                	lw	ra,12(sp)
10001516:	0141                	addi	sp,sp,16
10001518:	8082                	ret

1000151a <__rust_dealloc>:
1000151a:	1101                	addi	sp,sp,-32
1000151c:	ce06                	sw	ra,28(sp)
1000151e:	c232                	sw	a2,4(sp)
10001520:	862e                	mv	a2,a1
10001522:	4592                	lw	a1,4(sp)
10001524:	c432                	sw	a2,8(sp)
10001526:	862a                	mv	a2,a0
10001528:	4522                	lw	a0,8(sp)
1000152a:	c632                	sw	a2,12(sp)
1000152c:	c832                	sw	a2,16(sp)
1000152e:	ca2a                	sw	a0,20(sp)
10001530:	cc2e                	sw	a1,24(sp)
10001532:	00000097          	auipc	ra,0x0
10001536:	e18080e7          	jalr	-488(ra) # 1000134a <core::alloc::layout::Layout::from_size_align_unchecked>
1000153a:	862a                	mv	a2,a0
1000153c:	86ae                	mv	a3,a1
1000153e:	45b2                	lw	a1,12(sp)
10001540:	1000a537          	lui	a0,0x1000a
10001544:	43e50513          	addi	a0,a0,1086 # 1000a43e <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10001548:	00005097          	auipc	ra,0x5
1000154c:	634080e7          	jalr	1588(ra) # 10006b7c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10001550:	40f2                	lw	ra,28(sp)
10001552:	6105                	addi	sp,sp,32
10001554:	8082                	ret

10001556 <__rust_realloc>:
10001556:	7179                	addi	sp,sp,-48
10001558:	d606                	sw	ra,44(sp)
1000155a:	ca36                	sw	a3,20(sp)
1000155c:	c632                	sw	a2,12(sp)
1000155e:	862e                	mv	a2,a1
10001560:	45b2                	lw	a1,12(sp)
10001562:	c832                	sw	a2,16(sp)
10001564:	862a                	mv	a2,a0
10001566:	4542                	lw	a0,16(sp)
10001568:	cc32                	sw	a2,24(sp)
1000156a:	ce32                	sw	a2,28(sp)
1000156c:	d02a                	sw	a0,32(sp)
1000156e:	d22e                	sw	a1,36(sp)
10001570:	d436                	sw	a3,40(sp)
10001572:	00000097          	auipc	ra,0x0
10001576:	dd8080e7          	jalr	-552(ra) # 1000134a <core::alloc::layout::Layout::from_size_align_unchecked>
1000157a:	4752                	lw	a4,20(sp)
1000157c:	862a                	mv	a2,a0
1000157e:	86ae                	mv	a3,a1
10001580:	45e2                	lw	a1,24(sp)
10001582:	1000a537          	lui	a0,0x1000a
10001586:	43e50513          	addi	a0,a0,1086 # 1000a43e <.Lanon.316445ad640185183fda10fe3239fa4d.2>
1000158a:	00000097          	auipc	ra,0x0
1000158e:	0ec080e7          	jalr	236(ra) # 10001676 <core::alloc::global::GlobalAlloc::realloc>
10001592:	50b2                	lw	ra,44(sp)
10001594:	6145                	addi	sp,sp,48
10001596:	8082                	ret

10001598 <__rust_alloc_zeroed>:
10001598:	1141                	addi	sp,sp,-16
1000159a:	c606                	sw	ra,12(sp)
1000159c:	c22a                	sw	a0,4(sp)
1000159e:	c42e                	sw	a1,8(sp)
100015a0:	00000097          	auipc	ra,0x0
100015a4:	daa080e7          	jalr	-598(ra) # 1000134a <core::alloc::layout::Layout::from_size_align_unchecked>
100015a8:	c02a                	sw	a0,0(sp)
100015aa:	862e                	mv	a2,a1
100015ac:	4582                	lw	a1,0(sp)
100015ae:	1000a537          	lui	a0,0x1000a
100015b2:	43e50513          	addi	a0,a0,1086 # 1000a43e <.Lanon.316445ad640185183fda10fe3239fa4d.2>
100015b6:	00000097          	auipc	ra,0x0
100015ba:	060080e7          	jalr	96(ra) # 10001616 <core::alloc::global::GlobalAlloc::alloc_zeroed>
100015be:	40b2                	lw	ra,12(sp)
100015c0:	0141                	addi	sp,sp,16
100015c2:	8082                	ret

100015c4 <main>:

#[entry]
100015c4:	1101                	addi	sp,sp,-32
100015c6:	ce06                	sw	ra,28(sp)
fn main() -> ! {
    // We do not need to protect this section
    // as the startup is exempt form fault-insertion
    freertos::benchmarks();
100015c8:	fffff097          	auipc	ra,0xfffff
100015cc:	5c2080e7          	jalr	1474(ra) # 10000b8a <shift_test::benchmarks::freertos::benchmarks>
100015d0:	1000a537          	lui	a0,0x1000a
100015d4:	43e50513          	addi	a0,a0,1086 # 1000a43e <.Lanon.316445ad640185183fda10fe3239fa4d.2>
100015d8:	c02a                	sw	a0,0(sp)
100015da:	c22a                	sw	a0,4(sp)
100015dc:	45d5                	li	a1,21
100015de:	c42e                	sw	a1,8(sp)
100015e0:	ca2a                	sw	a0,20(sp)
100015e2:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
100015e4:	fffff097          	auipc	ra,0xfffff
100015e8:	6ba080e7          	jalr	1722(ra) # 10000c9e <core::str::<impl str>::len>
100015ec:	85aa                	mv	a1,a0
100015ee:	4502                	lw	a0,0(sp)
100015f0:	00001097          	auipc	ra,0x1
100015f4:	360080e7          	jalr	864(ra) # 10002950 <puts>
100015f8:	1000a537          	lui	a0,0x1000a
100015fc:	43850513          	addi	a0,a0,1080 # 1000a438 <.Lanon.316445ad640185183fda10fe3239fa4d.0>
10001600:	c62a                	sw	a0,12(sp)
10001602:	4585                	li	a1,1
10001604:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10001606:	00001097          	auipc	ra,0x1
1000160a:	34a080e7          	jalr	842(ra) # 10002950 <puts>

    println!("Starting scheduler...");

    // Fault-insertion starts after the scheduler begins
    // execution of the first task
    FreeRtosUtils::start_scheduler();
1000160e:	00005097          	auipc	ra,0x5
10001612:	fd4080e7          	jalr	-44(ra) # 100065e2 <freertos_rust::task::FreeRtosUtils::start_scheduler>

10001616 <core::alloc::global::GlobalAlloc::alloc_zeroed>:
    /// allocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn alloc_zeroed(&self, layout: Layout) -> *mut u8 {
10001616:	7179                	addi	sp,sp,-48
10001618:	d606                	sw	ra,44(sp)
1000161a:	c82e                	sw	a1,16(sp)
1000161c:	ca32                	sw	a2,20(sp)
1000161e:	cc2a                	sw	a0,24(sp)
10001620:	4581                	li	a1,0
#[rustc_allowed_through_unstable_modules = "import this function via `std::mem` instead"]
#[rustc_const_stable(feature = "const_ptr_write", since = "1.83.0")]
#[inline(always)]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
#[rustc_diagnostic_item = "ptr_write_bytes"]
pub const unsafe fn write_bytes<T>(dst: *mut T, val: u8, count: usize) {
10001622:	00b10fa3          	sb	a1,31(sp)
10001626:	080c                	addi	a1,sp,16
        let size = layout.size();
10001628:	d02e                	sw	a1,32(sp)
        self.size
1000162a:	45d2                	lw	a1,20(sp)
1000162c:	c42e                	sw	a1,8(sp)
1000162e:	d22e                	sw	a1,36(sp)
        // SAFETY: the safety contract for `alloc` must be upheld by the caller.
        let ptr = unsafe { self.alloc(layout) };
10001630:	45c2                	lw	a1,16(sp)
10001632:	4652                	lw	a2,20(sp)
10001634:	00005097          	auipc	ra,0x5
10001638:	524080e7          	jalr	1316(ra) # 10006b58 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
1000163c:	85aa                	mv	a1,a0
1000163e:	c62e                	sw	a1,12(sp)
10001640:	d42a                	sw	a0,40(sp)
        if !ptr.is_null() {
10001642:	e119                	bnez	a0,10001648 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
10001644:	a009                	j	10001646 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
10001646:	a011                	j	1000164a <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
            if ::core::ub_checks::$kind() {
10001648:	a029                	j	10001652 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
1000164a:	4532                	lw	a0,12(sp)
            // SAFETY: as allocation succeeded, the region from `ptr`
            // of size `size` is guaranteed to be valid for writes.
            unsafe { ptr::write_bytes(ptr, 0, size) };
        }
        ptr
    }
1000164c:	50b2                	lw	ra,44(sp)
1000164e:	6145                	addi	sp,sp,48
10001650:	8082                	ret
10001652:	4532                	lw	a0,12(sp)
10001654:	45a2                	lw	a1,8(sp)
            check_language_ub,
            "ptr::write_bytes requires that the destination pointer is aligned and non-null",
            (
                addr: *const () = dst as *const (),
                align: usize = align_of::<T>(),
                zero_size: bool = T::IS_ZST || count == 0,
10001656:	0015b613          	seqz	a2,a1
1000165a:	4585                	li	a1,1
                precondition_check($($arg,)*);
1000165c:	00000097          	auipc	ra,0x0
10001660:	5c2080e7          	jalr	1474(ra) # 10001c1e <core::intrinsics::write_bytes::precondition_check>
            if ::core::ub_checks::$kind() {
10001664:	a009                	j	10001666 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
10001666:	4622                	lw	a2,8(sp)
10001668:	4532                	lw	a0,12(sp)
1000166a:	4581                	li	a1,0
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
        );
        write_bytes(dst, val, count)
1000166c:	00008097          	auipc	ra,0x8
10001670:	24c080e7          	jalr	588(ra) # 100098b8 <memset>
        if !ptr.is_null() {
10001674:	bfd9                	j	1000164a <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

10001676 <core::alloc::global::GlobalAlloc::realloc>:
    /// reallocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
10001676:	711d                	addi	sp,sp,-96
10001678:	ce86                	sw	ra,92(sp)
1000167a:	c23a                	sw	a4,4(sp)
1000167c:	c42e                	sw	a1,8(sp)
1000167e:	c62a                	sw	a0,12(sp)
10001680:	ca32                	sw	a2,20(sp)
10001682:	cc36                	sw	a3,24(sp)
10001684:	d62a                	sw	a0,44(sp)
10001686:	d82e                	sw	a1,48(sp)
10001688:	da3a                	sw	a4,52(sp)
1000168a:	0848                	addi	a0,sp,20
        // SAFETY: the caller must ensure that the `new_size` does not overflow.
        // `layout.align()` comes from a `Layout` and is thus guaranteed to be valid.
        let new_layout = unsafe { Layout::from_size_align_unchecked(new_size, layout.align()) };
1000168c:	dc2a                	sw	a0,56(sp)
        self.align.as_usize()
1000168e:	4552                	lw	a0,20(sp)
10001690:	d42a                	sw	a0,40(sp)
10001692:	5522                	lw	a0,40(sp)
10001694:	c82a                	sw	a0,16(sp)
10001696:	de2a                	sw	a0,60(sp)
10001698:	a009                	j	1000169a <core::alloc::global::GlobalAlloc::realloc+0x24>
1000169a:	45c2                	lw	a1,16(sp)
1000169c:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
1000169e:	00000097          	auipc	ra,0x0
100016a2:	cd2080e7          	jalr	-814(ra) # 10001370 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100016a6:	a009                	j	100016a8 <core::alloc::global::GlobalAlloc::realloc+0x32>
100016a8:	4612                	lw	a2,4(sp)
100016aa:	45c2                	lw	a1,16(sp)
100016ac:	4532                	lw	a0,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100016ae:	c0ae                	sw	a1,64(sp)
100016b0:	c2b2                	sw	a2,68(sp)
        // SAFETY: the caller must ensure that `new_layout` is greater than zero.
        let new_ptr = unsafe { self.alloc(new_layout) };
100016b2:	00005097          	auipc	ra,0x5
100016b6:	4a6080e7          	jalr	1190(ra) # 10006b58 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100016ba:	85aa                	mv	a1,a0
100016bc:	c02e                	sw	a1,0(sp)
100016be:	c4aa                	sw	a0,72(sp)
        if !new_ptr.is_null() {
100016c0:	e119                	bnez	a0,100016c6 <core::alloc::global::GlobalAlloc::realloc+0x50>
100016c2:	a009                	j	100016c4 <core::alloc::global::GlobalAlloc::realloc+0x4e>
100016c4:	a00d                	j	100016e6 <core::alloc::global::GlobalAlloc::realloc+0x70>
100016c6:	4512                	lw	a0,4(sp)
100016c8:	45a2                	lw	a1,8(sp)
            // SAFETY: the previously allocated block cannot overlap the newly allocated block.
            // The safety contract for `dealloc` must be upheld by the caller.
            unsafe {
                ptr::copy_nonoverlapping(ptr, new_ptr, cmp::min(layout.size(), new_size));
100016ca:	c6ae                	sw	a1,76(sp)
100016cc:	084c                	addi	a1,sp,20
100016ce:	c8ae                	sw	a1,80(sp)
        self.size
100016d0:	45e2                	lw	a1,24(sp)
100016d2:	d02e                	sw	a1,32(sp)
100016d4:	d22a                	sw	a0,36(sp)
100016d6:	104c                	addi	a1,sp,36
    #[rustc_diagnostic_item = "cmp_ord_min"]
    fn min(self, other: Self) -> Self
    where
        Self: Sized,
    {
        if other < self { other } else { self }
100016d8:	caae                	sw	a1,84(sp)
100016da:	100c                	addi	a1,sp,32
100016dc:	ccae                	sw	a1,88(sp)
                #[inline]
                fn partial_cmp(&self, other: &$t) -> Option<Ordering> {
                    Some(crate::intrinsics::three_way_compare(*self, *other))
                }
                #[inline(always)]
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
100016de:	5582                	lw	a1,32(sp)
        if other < self { other } else { self }
100016e0:	00b56a63          	bltu	a0,a1,100016f4 <core::alloc::global::GlobalAlloc::realloc+0x7e>
100016e4:	a029                	j	100016ee <core::alloc::global::GlobalAlloc::realloc+0x78>
100016e6:	4502                	lw	a0,0(sp)
                self.dealloc(ptr, layout);
            }
        }
        new_ptr
    }
100016e8:	40f6                	lw	ra,92(sp)
100016ea:	6125                	addi	sp,sp,96
100016ec:	8082                	ret
100016ee:	5502                	lw	a0,32(sp)
100016f0:	ce2a                	sw	a0,28(sp)
    }
100016f2:	a021                	j	100016fa <core::alloc::global::GlobalAlloc::realloc+0x84>
100016f4:	4512                	lw	a0,4(sp)
        if other < self { other } else { self }
100016f6:	ce2a                	sw	a0,28(sp)
    }
100016f8:	a009                	j	100016fa <core::alloc::global::GlobalAlloc::realloc+0x84>
            if ::core::ub_checks::$kind() {
100016fa:	a009                	j	100016fc <core::alloc::global::GlobalAlloc::realloc+0x86>
100016fc:	4582                	lw	a1,0(sp)
100016fe:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10001700:	4772                	lw	a4,28(sp)
10001702:	4685                	li	a3,1
10001704:	8636                	mv	a2,a3
10001706:	00000097          	auipc	ra,0x0
1000170a:	5f4080e7          	jalr	1524(ra) # 10001cfa <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
1000170e:	a009                	j	10001710 <core::alloc::global::GlobalAlloc::realloc+0x9a>
10001710:	45a2                	lw	a1,8(sp)
10001712:	4502                	lw	a0,0(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10001714:	4672                	lw	a2,28(sp)
10001716:	00008097          	auipc	ra,0x8
1000171a:	0d6080e7          	jalr	214(ra) # 100097ec <memcpy>
1000171e:	45a2                	lw	a1,8(sp)
10001720:	4532                	lw	a0,12(sp)
                self.dealloc(ptr, layout);
10001722:	4652                	lw	a2,20(sp)
10001724:	46e2                	lw	a3,24(sp)
10001726:	00005097          	auipc	ra,0x5
1000172a:	456080e7          	jalr	1110(ra) # 10006b7c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
1000172e:	bf65                	j	100016e6 <core::alloc::global::GlobalAlloc::realloc+0x70>

10001730 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
#[stable(feature = "rust1", since = "1.0.0")]
impl<A: Step> Iterator for ops::Range<A> {
    type Item = A;

    #[inline]
    fn next(&mut self) -> Option<A> {
10001730:	1141                	addi	sp,sp,-16
10001732:	c606                	sw	ra,12(sp)
10001734:	c42a                	sw	a0,8(sp)
        self.spec_next()
10001736:	00000097          	auipc	ra,0x0
1000173a:	018080e7          	jalr	24(ra) # 1000174e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
    }
1000173e:	40b2                	lw	ra,12(sp)
10001740:	0141                	addi	sp,sp,16
10001742:	8082                	ret

10001744 <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
impl<I: Iterator> IntoIterator for I {
    type Item = I::Item;
    type IntoIter = I;

    #[inline]
    fn into_iter(self) -> I {
10001744:	1141                	addi	sp,sp,-16
10001746:	c42a                	sw	a0,8(sp)
10001748:	c62e                	sw	a1,12(sp)
        self
    }
1000174a:	0141                	addi	sp,sp,16
1000174c:	8082                	ret

1000174e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
    fn spec_next(&mut self) -> Option<T> {
1000174e:	7179                	addi	sp,sp,-48
10001750:	d606                	sw	ra,44(sp)
10001752:	85aa                	mv	a1,a0
10001754:	c82e                	sw	a1,16(sp)
10001756:	ce2e                	sw	a1,28(sp)
        if self.start < self.end {
10001758:	00458513          	addi	a0,a1,4
1000175c:	d22e                	sw	a1,36(sp)
1000175e:	d42a                	sw	a0,40(sp)
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10001760:	4188                	lw	a0,0(a1)
10001762:	41cc                	lw	a1,4(a1)
10001764:	00b56663          	bltu	a0,a1,10001770 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x22>
10001768:	a009                	j	1000176a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x1c>
1000176a:	4501                	li	a0,0
            None
1000176c:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
1000176e:	a01d                	j	10001794 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
10001770:	4542                	lw	a0,16(sp)
            let old = self.start;
10001772:	4108                	lw	a0,0(a0)
10001774:	c42a                	sw	a0,8(sp)
10001776:	d02a                	sw	a0,32(sp)
10001778:	4585                	li	a1,1
1000177a:	c62e                	sw	a1,12(sp)
            self.start = unsafe { Step::forward_unchecked(old, 1) };
1000177c:	00001097          	auipc	ra,0x1
10001780:	db0080e7          	jalr	-592(ra) # 1000252c <<usize as core::iter::range::Step>::forward_unchecked>
10001784:	46c2                	lw	a3,16(sp)
10001786:	45a2                	lw	a1,8(sp)
10001788:	862a                	mv	a2,a0
1000178a:	4532                	lw	a0,12(sp)
1000178c:	c290                	sw	a2,0(a3)
            Some(old)
1000178e:	cc2e                	sw	a1,24(sp)
10001790:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10001792:	a009                	j	10001794 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
    }
10001794:	4552                	lw	a0,20(sp)
10001796:	45e2                	lw	a1,24(sp)
10001798:	50b2                	lw	ra,44(sp)
1000179a:	6145                	addi	sp,sp,48
1000179c:	8082                	ret

1000179e <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
1000179e:	7139                	addi	sp,sp,-64
100017a0:	ce2a                	sw	a0,28(sp)
100017a2:	d02e                	sw	a1,32(sp)
100017a4:	d232                	sw	a2,36(sp)
100017a6:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100017a8:	872a                	mv	a4,a0
100017aa:	c23a                	sw	a4,4(sp)
100017ac:	d62a                	sw	a0,44(sp)
100017ae:	852e                	mv	a0,a1
100017b0:	c42a                	sw	a0,8(sp)
100017b2:	d82e                	sw	a1,48(sp)
        #[rustc_const_stable(feature = "const_wrapping_math", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                          without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_mul(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
100017b4:	02d605b3          	mul	a1,a2,a3
100017b8:	c62e                	sw	a1,12(sp)
100017ba:	02d63533          	mulhu	a0,a2,a3
100017be:	00a03633          	snez	a2,a0
100017c2:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
100017c6:	dc2e                	sw	a1,56(sp)
    if b {
100017c8:	ed11                	bnez	a0,100017e4 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100017ca:	a009                	j	100017cc <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100017cc:	4512                	lw	a0,4(sp)
100017ce:	45a2                	lw	a1,8(sp)
100017d0:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
100017d2:	ca32                	sw	a2,20(sp)
100017d4:	4605                	li	a2,1
100017d6:	c832                	sw	a2,16(sp)
        if const {
            true
        } else {
            let src_usize = src.addr();
            let dst_usize = dst.addr();
            let Some(size) = size.checked_mul(count) else {
100017d8:	4652                	lw	a2,20(sp)
100017da:	c032                	sw	a2,0(sp)
100017dc:	de32                	sw	a2,60(sp)
                if self < other {
100017de:	02b56263          	bltu	a0,a1,10001802 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100017e2:	a819                	j	100017f8 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
100017e4:	1000a537          	lui	a0,0x1000a
100017e8:	45350513          	addi	a0,a0,1107 # 1000a453 <.Lanon.95d1ba0a7243a5deac35d3857e89970e.0>
100017ec:	03d00593          	li	a1,61
100017f0:	00006097          	auipc	ra,0x6
100017f4:	faa080e7          	jalr	-86(ra) # 1000779a <core::panicking::panic_nounwind>
100017f8:	4512                	lw	a0,4(sp)
100017fa:	45a2                	lw	a1,8(sp)
                    self - other
100017fc:	8d0d                	sub	a0,a0,a1
100017fe:	cc2a                	sw	a0,24(sp)
                if self < other {
10001800:	a031                	j	1000180c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10001802:	4522                	lw	a0,8(sp)
10001804:	4592                	lw	a1,4(sp)
                    other - self
10001806:	8d0d                	sub	a0,a0,a1
10001808:	cc2a                	sw	a0,24(sp)
                if self < other {
1000180a:	a009                	j	1000180c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
1000180c:	4582                	lw	a1,0(sp)
                )
            };
            let diff = src_usize.abs_diff(dst_usize);
            // If the absolute distance between the ptrs is at least as big as the size of the buffer,
            // they do not overlap.
            diff >= size
1000180e:	4562                	lw	a0,24(sp)
10001810:	00b53533          	sltu	a0,a0,a1
10001814:	00154513          	xori	a0,a0,1
        }
10001818:	6121                	addi	sp,sp,64
1000181a:	8082                	ret

1000181c <shift_test::utils::exit::exit>:

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) -> ! {
1000181c:	1141                	addi	sp,sp,-16
1000181e:	c606                	sw	ra,12(sp)
10001820:	c22a                	sw	a0,4(sp)
10001822:	c42a                	sw	a0,8(sp)
    unsafe {
        // This should prevent any interrupts
        freertos_rs_enter_critical();
10001824:	00004097          	auipc	ra,0x4
10001828:	f02080e7          	jalr	-254(ra) # 10005726 <freertos_rs_enter_critical>
1000182c:	4512                	lw	a0,4(sp)
        _exit(status);
1000182e:	00001097          	auipc	ra,0x1
10001832:	1e2080e7          	jalr	482(ra) # 10002a10 <_exit>
10001836:	a009                	j	10001838 <shift_test::utils::exit::exit+0x1c>

        #[allow(clippy::empty_loop)]
        loop {}
10001838:	a001                	j	10001838 <shift_test::utils::exit::exit+0x1c>

1000183a <shift_test::utils::exit::exit_with_message>:
        unreachable_unchecked();
    }
}

pub fn exit_with_message(message: &str) -> ! {
1000183a:	7179                	addi	sp,sp,-48
1000183c:	d606                	sw	ra,44(sp)
1000183e:	c22a                	sw	a0,4(sp)
10001840:	c62a                	sw	a0,12(sp)
10001842:	c82e                	sw	a1,16(sp)
10001844:	ca2a                	sw	a0,20(sp)
10001846:	cc2e                	sw	a1,24(sp)
10001848:	d22a                	sw	a0,36(sp)
1000184a:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
1000184c:	fffff097          	auipc	ra,0xfffff
10001850:	452080e7          	jalr	1106(ra) # 10000c9e <core::str::<impl str>::len>
10001854:	85aa                	mv	a1,a0
10001856:	4512                	lw	a0,4(sp)
10001858:	00001097          	auipc	ra,0x1
1000185c:	0f8080e7          	jalr	248(ra) # 10002950 <puts>
10001860:	1000a537          	lui	a0,0x1000a
10001864:	49050513          	addi	a0,a0,1168 # 1000a490 <.Lanon.052a457d88a3a83c4198845542ca6f94.0>
10001868:	ce2a                	sw	a0,28(sp)
1000186a:	4585                	li	a1,1
1000186c:	c42e                	sw	a1,8(sp)
1000186e:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
10001870:	00001097          	auipc	ra,0x1
10001874:	0e0080e7          	jalr	224(ra) # 10002950 <puts>
10001878:	4522                	lw	a0,8(sp)
    unsafe {
        println!(message);
        exit(1);
1000187a:	00000097          	auipc	ra,0x0
1000187e:	fa2080e7          	jalr	-94(ra) # 1000181c <shift_test::utils::exit::exit>

10001882 <core::result::Result<T,E>::expect>:
    pub fn expect(self, msg: &str) -> T
10001882:	7179                	addi	sp,sp,-48
10001884:	c436                	sw	a3,8(sp)
10001886:	c632                	sw	a2,12(sp)
10001888:	c82e                	sw	a1,16(sp)
1000188a:	ca2a                	sw	a0,20(sp)
1000188c:	d42e                	sw	a1,40(sp)
1000188e:	d632                	sw	a2,44(sp)
        match self {
10001890:	4108                	lw	a0,0(a0)
10001892:	4595                	li	a1,5
10001894:	00b51563          	bne	a0,a1,1000189e <core::result::Result<T,E>::expect+0x1c>
10001898:	a009                	j	1000189a <core::result::Result<T,E>::expect+0x18>
    }
1000189a:	6145                	addi	sp,sp,48
1000189c:	8082                	ret
1000189e:	4722                	lw	a4,8(sp)
100018a0:	45b2                	lw	a1,12(sp)
100018a2:	4542                	lw	a0,16(sp)
100018a4:	4652                	lw	a2,20(sp)
            Err(e) => unwrap_failed(msg, &e),
100018a6:	4614                	lw	a3,8(a2)
100018a8:	d036                	sw	a3,32(sp)
100018aa:	4254                	lw	a3,4(a2)
100018ac:	ce36                	sw	a3,28(sp)
100018ae:	4210                	lw	a2,0(a2)
100018b0:	cc32                	sw	a2,24(sp)
100018b2:	1000a6b7          	lui	a3,0x1000a
100018b6:	49468693          	addi	a3,a3,1172 # 1000a494 <.Lanon.cd2bd474fbfbb1e1cf7f10949ede4424.0>
100018ba:	0830                	addi	a2,sp,24
100018bc:	00006097          	auipc	ra,0x6
100018c0:	fb0080e7          	jalr	-80(ra) # 1000786c <core::result::unwrap_failed>

100018c4 <_setup_interrupts>:
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
100018c4:	00001517          	auipc	a0,0x1
100018c8:	fec50513          	addi	a0,a0,-20 # 100028b0 <vector_table>
100018cc:	00156513          	ori	a0,a0,1
100018d0:	30551073          	csrw	mtvec,a0
    }
}
100018d4:	8082                	ret

100018d6 <freertos_risc_v_application_exception_handler>:

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn freertos_exception_handler() -> ! {
    unsafe {
        asm!("j _start_trap", options(noreturn));
100018d6:	8abfe06f          	j	10000180 <_start_trap>
	...

100018dc <_pre_init_trap>:

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn));
100018dc:	100000b7          	lui	ra,0x10000
100018e0:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

100018e6 <pre_exception_handler>:
}

#[unsafe(export_name = "pre_exception_handler")]
pub unsafe extern "Rust" fn pre_exception_handler() -> ! {
    unsafe {
        asm!(
100018e6:	34202573          	csrr	a0,mcause
100018ea:	341025f3          	csrr	a1,mepc
100018ee:	42ad                	li	t0,11
100018f0:	00550463          	beq	a0,t0,100018f8 <pre_exception_handler+0x12>
100018f4:	0200006f          	j	10001914 <non_ecall_exception>
100018f8:	5570006f          	j	1000264e <freertos_risc_v_exception_handler>
	...

100018fe <restart_program>:
fn exception_during_exception() -> ! {
    exit_with_message("Exception happened while handling another exception")
}

#[unsafe(no_mangle)]
fn restart_program() -> ! {
100018fe:	1141                	addi	sp,sp,-16
10001900:	c606                	sw	ra,12(sp)
    unsafe {
        vPortHeapResetState();
10001902:	00001097          	auipc	ra,0x1
10001906:	5c2080e7          	jalr	1474(ra) # 10002ec4 <vPortHeapResetState>
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
1000190a:	100000b7          	lui	ra,0x10000
1000190e:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

10001914 <non_ecall_exception>:
        {
            exit(1);
        }

        // Crash before first checkpoint was set, restart or end program
        if unsafe { CHECKPOINT.ret_addr } == 0 {
10001914:	1000d537          	lui	a0,0x1000d
10001918:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
1000191c:	c911                	beqz	a0,10001930 <non_ecall_exception+0x1c>
1000191e:	a009                	j	10001920 <non_ecall_exception+0xc>
10001920:	1000d537          	lui	a0,0x1000d
10001924:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10001928:	08452503          	lw	a0,132(a0)
1000192c:	c911                	beqz	a0,10001940 <non_ecall_exception+0x2c>
1000192e:	a831                	j	1000194a <non_ecall_exception+0x36>
10001930:	1000a537          	lui	a0,0x1000a
10001934:	4bc50513          	addi	a0,a0,1212 # 1000a4bc <.Lanon.ab0865193b4dda73e93152ccebf92108.2>
10001938:	00006097          	auipc	ra,0x6
1000193c:	efe080e7          	jalr	-258(ra) # 10007836 <core::panicking::panic_null_pointer_dereference>
            asm!("call restart_program", options(noreturn))
10001940:	00000097          	auipc	ra,0x0
10001944:	fbe080e7          	jalr	-66(ra) # 100018fe <restart_program>
10001948:	0000                	unimp
        };

        // Restore SP before returning to checkpoint
        asm!(
1000194a:	1000d2b7          	lui	t0,0x1000d
1000194e:	fac28293          	addi	t0,t0,-84 # 1000cfac <CHECKPOINT>
10001952:	0082a103          	lw	sp,8(t0)
            "addi  t0, t0, %lo(CHECKPOINT)",
            "lw x2,   8(t0)",
        );
    }
    // a0 and a1 are set to mcause and mepc respectively
    unsafe { return_to_checkpoint("exception") }
10001956:	1000a537          	lui	a0,0x1000a
1000195a:	4cc50513          	addi	a0,a0,1228 # 1000a4cc <.Lanon.ab0865193b4dda73e93152ccebf92108.3>
1000195e:	45a5                	li	a1,9
10001960:	00000097          	auipc	ra,0x0
10001964:	008080e7          	jalr	8(ra) # 10001968 <shift_test::checkpoint::return_to_checkpoint>

10001968 <shift_test::checkpoint::return_to_checkpoint>:
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
10001968:	715d                	addi	sp,sp,-80
1000196a:	c686                	sw	ra,76(sp)
1000196c:	c82e                	sw	a1,16(sp)
1000196e:	c62a                	sw	a0,12(sp)
10001970:	ce2a                	sw	a0,28(sp)
10001972:	d02e                	sw	a1,32(sp)
10001974:	1000a537          	lui	a0,0x1000a
10001978:	4ec50513          	addi	a0,a0,1260 # 1000a4ec <.Lanon.45060a02521daaef3da55bced8ddc615.0>
1000197c:	c42a                	sw	a0,8(sp)
1000197e:	de2a                	sw	a0,60(sp)
10001980:	45d9                	li	a1,22
10001982:	c0ae                	sw	a1,64(sp)
10001984:	c2aa                	sw	a0,68(sp)
10001986:	c4ae                	sw	a1,72(sp)
        puts(string.as_ptr(), string.len());
10001988:	fffff097          	auipc	ra,0xfffff
1000198c:	316080e7          	jalr	790(ra) # 10000c9e <core::str::<impl str>::len>
10001990:	85aa                	mv	a1,a0
10001992:	4522                	lw	a0,8(sp)
10001994:	00001097          	auipc	ra,0x1
10001998:	fbc080e7          	jalr	-68(ra) # 10002950 <puts>
1000199c:	45c2                	lw	a1,16(sp)
1000199e:	4532                	lw	a0,12(sp)
100019a0:	d22a                	sw	a0,36(sp)
100019a2:	d42e                	sw	a1,40(sp)
100019a4:	da2a                	sw	a0,52(sp)
100019a6:	dc2e                	sw	a1,56(sp)
        puts(string.as_ptr(), string.len());
100019a8:	fffff097          	auipc	ra,0xfffff
100019ac:	2f6080e7          	jalr	758(ra) # 10000c9e <core::str::<impl str>::len>
100019b0:	85aa                	mv	a1,a0
100019b2:	4532                	lw	a0,12(sp)
100019b4:	00001097          	auipc	ra,0x1
100019b8:	f9c080e7          	jalr	-100(ra) # 10002950 <puts>
100019bc:	1000a537          	lui	a0,0x1000a
100019c0:	54850513          	addi	a0,a0,1352 # 1000a548 <.Lanon.45060a02521daaef3da55bced8ddc615.5>
100019c4:	d62a                	sw	a0,44(sp)
100019c6:	4585                	li	a1,1
100019c8:	d82e                	sw	a1,48(sp)
        puts("\n".as_ptr(), 1);
100019ca:	00001097          	auipc	ra,0x1
100019ce:	f86080e7          	jalr	-122(ra) # 10002950 <puts>
        freertos_rs_enter_critical();
100019d2:	00004097          	auipc	ra,0x4
100019d6:	d54080e7          	jalr	-684(ra) # 10005726 <freertos_rs_enter_critical>
100019da:	4532                	lw	a0,12(sp)
100019dc:	45c2                	lw	a1,16(sp)
        ERROR = Some(error);
100019de:	ca2a                	sw	a0,20(sp)
100019e0:	cc2e                	sw	a1,24(sp)
100019e2:	1000d537          	lui	a0,0x1000d
100019e6:	04050513          	addi	a0,a0,64 # 1000d040 <shift_test::checkpoint::ERROR>
100019ea:	c10d                	beqz	a0,10001a0c <shift_test::checkpoint::return_to_checkpoint+0xa4>
100019ec:	a009                	j	100019ee <shift_test::checkpoint::return_to_checkpoint+0x86>
100019ee:	4652                	lw	a2,20(sp)
100019f0:	4562                	lw	a0,24(sp)
100019f2:	1000d5b7          	lui	a1,0x1000d
100019f6:	04c5a023          	sw	a2,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
100019fa:	04058593          	addi	a1,a1,64
100019fe:	c1c8                	sw	a0,4(a1)
            addr = in(reg) CHECKPOINT.ret_addr,
10001a00:	1000d537          	lui	a0,0x1000d
10001a04:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10001a08:	e911                	bnez	a0,10001a1c <shift_test::checkpoint::return_to_checkpoint+0xb4>
10001a0a:	a00d                	j	10001a2c <shift_test::checkpoint::return_to_checkpoint+0xc4>
        ERROR = Some(error);
10001a0c:	1000a537          	lui	a0,0x1000a
10001a10:	51850513          	addi	a0,a0,1304 # 1000a518 <.Lanon.45060a02521daaef3da55bced8ddc615.2>
10001a14:	00006097          	auipc	ra,0x6
10001a18:	e22080e7          	jalr	-478(ra) # 10007836 <core::panicking::panic_null_pointer_dereference>
            addr = in(reg) CHECKPOINT.ret_addr,
10001a1c:	1000d537          	lui	a0,0x1000d
10001a20:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10001a24:	08452503          	lw	a0,132(a0)
        asm!(
10001a28:	8502                	jr	a0
10001a2a:	0000                	unimp
            addr = in(reg) CHECKPOINT.ret_addr,
10001a2c:	1000a537          	lui	a0,0x1000a
10001a30:	52850513          	addi	a0,a0,1320 # 1000a528 <.Lanon.45060a02521daaef3da55bced8ddc615.3>
10001a34:	00006097          	auipc	ra,0x6
10001a38:	e02080e7          	jalr	-510(ra) # 10007836 <core::panicking::panic_null_pointer_dereference>

10001a3c <set_checkpoint>:
            in(reg) &(CHECKPOINT.ret_addr),
10001a3c:	1000d537          	lui	a0,0x1000d
10001a40:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10001a44:	c919                	beqz	a0,10001a5a <set_checkpoint+0x1e>
10001a46:	a009                	j	10001a48 <set_checkpoint+0xc>
        asm!(
10001a48:	1000d537          	lui	a0,0x1000d
10001a4c:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10001a50:	08450513          	addi	a0,a0,132
10001a54:	00152023          	sw	ra,0(a0)
}
10001a58:	8082                	ret
            in(reg) &(CHECKPOINT.ret_addr),
10001a5a:	1000a537          	lui	a0,0x1000a
10001a5e:	53850513          	addi	a0,a0,1336 # 1000a538 <.Lanon.45060a02521daaef3da55bced8ddc615.4>
10001a62:	00006097          	auipc	ra,0x6
10001a66:	dd4080e7          	jalr	-556(ra) # 10007836 <core::panicking::panic_null_pointer_dereference>

10001a6a <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt>:
#[derive(Debug)]
10001a6a:	7179                	addi	sp,sp,-48
10001a6c:	d606                	sw	ra,44(sp)
10001a6e:	c62e                	sw	a1,12(sp)
10001a70:	c82a                	sw	a0,16(sp)
10001a72:	d22a                	sw	a0,36(sp)
10001a74:	d42e                	sw	a1,40(sp)
10001a76:	4108                	lw	a0,0(a0)
10001a78:	ca2a                	sw	a0,20(sp)
10001a7a:	4552                	lw	a0,20(sp)
10001a7c:	050a                	slli	a0,a0,0x2
10001a7e:	1000a5b7          	lui	a1,0x1000a
10001a82:	4d858593          	addi	a1,a1,1240 # 1000a4d8 <.LJTI2_0>
10001a86:	952e                	add	a0,a0,a1
10001a88:	4108                	lw	a0,0(a0)
10001a8a:	8502                	jr	a0
10001a8c:	0000                	unimp
10001a8e:	4532                	lw	a0,12(sp)
10001a90:	45c2                	lw	a1,16(sp)
    Message(&'static str),
10001a92:	0591                	addi	a1,a1,4
10001a94:	ce2e                	sw	a1,28(sp)
#[derive(Debug)]
10001a96:	1000a5b7          	lui	a1,0x1000a
10001a9a:	54958593          	addi	a1,a1,1353 # 1000a549 <.Lanon.45060a02521daaef3da55bced8ddc615.6>
10001a9e:	1000a737          	lui	a4,0x1000a
10001aa2:	55070713          	addi	a4,a4,1360 # 1000a550 <.Lanon.45060a02521daaef3da55bced8ddc615.7>
10001aa6:	461d                	li	a2,7
10001aa8:	0874                	addi	a3,sp,28
10001aaa:	00007097          	auipc	ra,0x7
10001aae:	9ec080e7          	jalr	-1556(ra) # 10008496 <core::fmt::Formatter::debug_tuple_field1_finish>
10001ab2:	00a10da3          	sb	a0,27(sp)
10001ab6:	a8ad                	j	10001b30 <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt+0xc6>
10001ab8:	4532                	lw	a0,12(sp)
10001aba:	45c2                	lw	a1,16(sp)
    MaxRetriesReached(u32),
10001abc:	0591                	addi	a1,a1,4
10001abe:	d02e                	sw	a1,32(sp)
#[derive(Debug)]
10001ac0:	1000a5b7          	lui	a1,0x1000a
10001ac4:	56058593          	addi	a1,a1,1376 # 1000a560 <.Lanon.45060a02521daaef3da55bced8ddc615.8>
10001ac8:	1000a737          	lui	a4,0x1000a
10001acc:	57470713          	addi	a4,a4,1396 # 1000a574 <.Lanon.45060a02521daaef3da55bced8ddc615.9>
10001ad0:	4645                	li	a2,17
10001ad2:	1014                	addi	a3,sp,32
10001ad4:	00007097          	auipc	ra,0x7
10001ad8:	9c2080e7          	jalr	-1598(ra) # 10008496 <core::fmt::Formatter::debug_tuple_field1_finish>
10001adc:	00a10da3          	sb	a0,27(sp)
10001ae0:	a881                	j	10001b30 <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt+0xc6>
10001ae2:	4532                	lw	a0,12(sp)
10001ae4:	1000a5b7          	lui	a1,0x1000a
10001ae8:	5b458593          	addi	a1,a1,1460 # 1000a5b4 <.Lanon.45060a02521daaef3da55bced8ddc615.9+0x40>
10001aec:	4641                	li	a2,16
10001aee:	00006097          	auipc	ra,0x6
10001af2:	7c6080e7          	jalr	1990(ra) # 100082b4 <core::fmt::Formatter::write_str>
10001af6:	00a10da3          	sb	a0,27(sp)
10001afa:	a81d                	j	10001b30 <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt+0xc6>
10001afc:	4532                	lw	a0,12(sp)
10001afe:	1000a5b7          	lui	a1,0x1000a
10001b02:	5d458593          	addi	a1,a1,1492 # 1000a5d4 <.Lanon.45060a02521daaef3da55bced8ddc615.11>
10001b06:	4615                	li	a2,5
10001b08:	00006097          	auipc	ra,0x6
10001b0c:	7ac080e7          	jalr	1964(ra) # 100082b4 <core::fmt::Formatter::write_str>
10001b10:	00a10da3          	sb	a0,27(sp)
10001b14:	a831                	j	10001b30 <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt+0xc6>
10001b16:	4532                	lw	a0,12(sp)
10001b18:	1000a5b7          	lui	a1,0x1000a
10001b1c:	5d958593          	addi	a1,a1,1497 # 1000a5d9 <.Lanon.45060a02521daaef3da55bced8ddc615.12>
10001b20:	4615                	li	a2,5
10001b22:	00006097          	auipc	ra,0x6
10001b26:	792080e7          	jalr	1938(ra) # 100082b4 <core::fmt::Formatter::write_str>
10001b2a:	00a10da3          	sb	a0,27(sp)
10001b2e:	a009                	j	10001b30 <<shift_test::checkpoint::Error as core::fmt::Debug>::fmt+0xc6>
10001b30:	01b14503          	lbu	a0,27(sp)
10001b34:	50b2                	lw	ra,44(sp)
10001b36:	6145                	addi	sp,sp,48
10001b38:	8082                	ret

10001b3a <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>:
#[derive(Clone, PartialEq, Default)]
10001b3a:	7135                	addi	sp,sp,-160
10001b3c:	cf06                	sw	ra,156(sp)
10001b3e:	c02e                	sw	a1,0(sp)
10001b40:	c82a                	sw	a0,16(sp)
10001b42:	cd2e                	sw	a1,152(sp)
10001b44:	0828                	addi	a0,sp,24
10001b46:	c22a                	sw	a0,4(sp)
10001b48:	08000613          	li	a2,128
10001b4c:	c432                	sw	a2,8(sp)
    registers: [u32; 32],
10001b4e:	00008097          	auipc	ra,0x8
10001b52:	c9e080e7          	jalr	-866(ra) # 100097ec <memcpy>
10001b56:	4682                	lw	a3,0(sp)
10001b58:	4592                	lw	a1,4(sp)
10001b5a:	4622                	lw	a2,8(sp)
10001b5c:	4542                	lw	a0,16(sp)
    pub retries: u32,
10001b5e:	0806a703          	lw	a4,128(a3)
10001b62:	c63a                	sw	a4,12(sp)
    pub ret_addr: u32,
10001b64:	0846a683          	lw	a3,132(a3)
10001b68:	ca36                	sw	a3,20(sp)
#[derive(Clone, PartialEq, Default)]
10001b6a:	00008097          	auipc	ra,0x8
10001b6e:	c82080e7          	jalr	-894(ra) # 100097ec <memcpy>
10001b72:	4632                	lw	a2,12(sp)
10001b74:	45c2                	lw	a1,16(sp)
10001b76:	4552                	lw	a0,20(sp)
10001b78:	08c5a023          	sw	a2,128(a1)
10001b7c:	08a5a223          	sw	a0,132(a1)
10001b80:	40fa                	lw	ra,156(sp)
10001b82:	610d                	addi	sp,sp,160
10001b84:	8082                	ret

10001b86 <alloc::string::String::as_str>:
    #[inline]
    #[must_use]
    #[stable(feature = "string_as_str", since = "1.7.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "string_as_str")]
    #[rustc_const_unstable(feature = "const_vec_string_slice", issue = "129041")]
    pub const fn as_str(&self) -> &str {
10001b86:	7179                	addi	sp,sp,-48
10001b88:	d606                	sw	ra,44(sp)
10001b8a:	ca2a                	sw	a0,20(sp)
        // SAFETY: String contents are stipulated to be valid UTF-8, invalid contents are an error
        // at construction.
        unsafe { str::from_utf8_unchecked(self.vec.as_slice()) }
10001b8c:	cc2a                	sw	a0,24(sp)
        self.non_null::<T>().as_ptr()
    }

    #[inline]
    const fn non_null<T>(&self) -> NonNull<T> {
        self.ptr.cast().as_non_null_ptr()
10001b8e:	414c                	lw	a1,4(a0)
10001b90:	c62e                	sw	a1,12(sp)
    #[rustc_as_ptr]
    #[inline]
    pub const fn as_ptr(&self) -> *const T {
        // We shadow the slice method of the same name to avoid going through
        // `deref`, which creates an intermediate reference.
        self.buf.ptr()
10001b92:	ce2e                	sw	a1,28(sp)
        unsafe { slice::from_raw_parts(self.as_ptr(), self.len) }
10001b94:	4508                	lw	a0,8(a0)
10001b96:	c82a                	sw	a0,16(sp)
10001b98:	d02a                	sw	a0,32(sp)
            if ::core::ub_checks::$kind() {
10001b9a:	a009                	j	10001b9c <alloc::string::String::as_str+0x16>
10001b9c:	46c2                	lw	a3,16(sp)
10001b9e:	4532                	lw	a0,12(sp)
10001ba0:	4605                	li	a2,1
                precondition_check($($arg,)*);
10001ba2:	85b2                	mv	a1,a2
10001ba4:	00000097          	auipc	ra,0x0
10001ba8:	80c080e7          	jalr	-2036(ra) # 100013b0 <core::slice::raw::from_raw_parts::precondition_check>
            if ::core::ub_checks::$kind() {
10001bac:	a009                	j	10001bae <alloc::string::String::as_str+0x28>
10001bae:	45c2                	lw	a1,16(sp)
10001bb0:	4532                	lw	a0,12(sp)
    aggregate_raw_ptr(data_pointer, metadata)
10001bb2:	d22a                	sw	a0,36(sp)
10001bb4:	d42e                	sw	a1,40(sp)
    }
10001bb6:	50b2                	lw	ra,44(sp)
10001bb8:	6145                	addi	sp,sp,48
10001bba:	8082                	ret

10001bbc <<alloc::string::String as core::ops::deref::Deref>::deref>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ops::Deref for String {
    type Target = str;

    #[inline]
    fn deref(&self) -> &str {
10001bbc:	1141                	addi	sp,sp,-16
10001bbe:	c606                	sw	ra,12(sp)
10001bc0:	c42a                	sw	a0,8(sp)
        self.as_str()
10001bc2:	00000097          	auipc	ra,0x0
10001bc6:	fc4080e7          	jalr	-60(ra) # 10001b86 <alloc::string::String::as_str>
    }
10001bca:	40b2                	lw	ra,12(sp)
10001bcc:	0141                	addi	sp,sp,16
10001bce:	8082                	ret

10001bd0 <core::num::<impl usize>::unchecked_add::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001bd0:	1141                	addi	sp,sp,-16
10001bd2:	c22e                	sw	a1,4(sp)
10001bd4:	85aa                	mv	a1,a0
10001bd6:	4512                	lw	a0,4(sp)
10001bd8:	c42e                	sw	a1,8(sp)
10001bda:	c62a                	sw	a0,12(sp)
            let (a, b) = intrinsics::add_with_overflow(self as $ActualT, rhs as $ActualT);
10001bdc:	952e                	add	a0,a0,a1
                ) => !lhs.overflowing_add(rhs).1,
10001bde:	00b56563          	bltu	a0,a1,10001be8 <core::num::<impl usize>::unchecked_add::precondition_check+0x18>
10001be2:	a009                	j	10001be4 <core::num::<impl usize>::unchecked_add::precondition_check+0x14>
            }
10001be4:	0141                	addi	sp,sp,16
10001be6:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001be8:	1000a537          	lui	a0,0x1000a
10001bec:	5de50513          	addi	a0,a0,1502 # 1000a5de <.Lanon.379c1048753c257cbbcc37f73bda0833.0>
10001bf0:	0ba00593          	li	a1,186
10001bf4:	00006097          	auipc	ra,0x6
10001bf8:	ba6080e7          	jalr	-1114(ra) # 1000779a <core::panicking::panic_nounwind>

10001bfc <core::fmt::rt::Argument::new_display>:
            },
        }
    }

    #[inline]
    pub fn new_display<T: Display>(x: &T) -> Argument<'_> {
10001bfc:	1141                	addi	sp,sp,-16
10001bfe:	c02e                	sw	a1,0(sp)
10001c00:	85aa                	mv	a1,a0
10001c02:	4502                	lw	a0,0(sp)
10001c04:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
10001c06:	c22a                	sw	a0,4(sp)
10001c08:	10009537          	lui	a0,0x10009
10001c0c:	33a50513          	addi	a0,a0,826 # 1000933a <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>
10001c10:	c42a                	sw	a0,8(sp)
        Argument {
10001c12:	4522                	lw	a0,8(sp)
10001c14:	c1c8                	sw	a0,4(a1)
10001c16:	4512                	lw	a0,4(sp)
10001c18:	c188                	sw	a0,0(a1)
        Self::new(x, Display::fmt)
    }
10001c1a:	0141                	addi	sp,sp,16
10001c1c:	8082                	ret

10001c1e <core::intrinsics::write_bytes::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001c1e:	7139                	addi	sp,sp,-64
10001c20:	c42e                	sw	a1,8(sp)
10001c22:	c62a                	sw	a0,12(sp)
10001c24:	86b2                	mv	a3,a2
10001c26:	c836                	sw	a3,16(sp)
10001c28:	d62a                	sw	a0,44(sp)
10001c2a:	d82e                	sw	a1,48(sp)
10001c2c:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001c30:	1000a537          	lui	a0,0x1000a
10001c34:	6c450513          	addi	a0,a0,1732 # 1000a6c4 <.Lanon.df5438cac4c4f677732e84a0d67976ca.1>
10001c38:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
10001c3a:	0015d513          	srli	a0,a1,0x1
10001c3e:	55555637          	lui	a2,0x55555
10001c42:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001c46:	8d71                	and	a0,a0,a2
10001c48:	8d89                	sub	a1,a1,a0
10001c4a:	33333537          	lui	a0,0x33333
10001c4e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001c52:	00c5f533          	and	a0,a1,a2
10001c56:	8189                	srli	a1,a1,0x2
10001c58:	8df1                	and	a1,a1,a2
10001c5a:	952e                	add	a0,a0,a1
10001c5c:	00455593          	srli	a1,a0,0x4
10001c60:	952e                	add	a0,a0,a1
10001c62:	0f0f15b7          	lui	a1,0xf0f1
10001c66:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10001c6a:	8d6d                	and	a0,a0,a1
10001c6c:	010105b7          	lui	a1,0x1010
10001c70:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10001c74:	02b50533          	mul	a0,a0,a1
10001c78:	8161                	srli	a0,a0,0x18
10001c7a:	de2a                	sw	a0,60(sp)
10001c7c:	5572                	lw	a0,60(sp)
10001c7e:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001c80:	00b51b63          	bne	a0,a1,10001c96 <core::intrinsics::write_bytes::precondition_check+0x78>
10001c84:	a009                	j	10001c86 <core::intrinsics::write_bytes::precondition_check+0x68>
10001c86:	4532                	lw	a0,12(sp)
10001c88:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001c8a:	862a                	mv	a2,a0
10001c8c:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10001c8e:	15fd                	addi	a1,a1,-1
10001c90:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001c92:	cd1d                	beqz	a0,10001cd0 <core::intrinsics::write_bytes::precondition_check+0xb2>
10001c94:	a091                	j	10001cd8 <core::intrinsics::write_bytes::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10001c96:	1000a537          	lui	a0,0x1000a
10001c9a:	6c450513          	addi	a0,a0,1732 # 1000a6c4 <.Lanon.df5438cac4c4f677732e84a0d67976ca.1>
10001c9e:	ca2a                	sw	a0,20(sp)
10001ca0:	4505                	li	a0,1
10001ca2:	cc2a                	sw	a0,24(sp)
10001ca4:	1000a537          	lui	a0,0x1000a
10001ca8:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10001cac:	e1850513          	addi	a0,a0,-488
10001cb0:	4148                	lw	a0,4(a0)
10001cb2:	d22e                	sw	a1,36(sp)
10001cb4:	d42a                	sw	a0,40(sp)
10001cb6:	4511                	li	a0,4
10001cb8:	ce2a                	sw	a0,28(sp)
10001cba:	4501                	li	a0,0
10001cbc:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001cbe:	1000b5b7          	lui	a1,0x1000b
10001cc2:	82858593          	addi	a1,a1,-2008 # 1000a828 <.Lanon.df5438cac4c4f677732e84a0d67976ca.5>
10001cc6:	0848                	addi	a0,sp,20
10001cc8:	00006097          	auipc	ra,0x6
10001ccc:	a26080e7          	jalr	-1498(ra) # 100076ee <core::panicking::panic_fmt>
10001cd0:	4542                	lw	a0,16(sp)
10001cd2:	8905                	andi	a0,a0,1
10001cd4:	e511                	bnez	a0,10001ce0 <core::intrinsics::write_bytes::precondition_check+0xc2>
10001cd6:	a011                	j	10001cda <core::intrinsics::write_bytes::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
10001cd8:	a029                	j	10001ce2 <core::intrinsics::write_bytes::precondition_check+0xc4>
10001cda:	4512                	lw	a0,4(sp)
10001cdc:	ed09                	bnez	a0,10001cf6 <core::intrinsics::write_bytes::precondition_check+0xd8>
10001cde:	a011                	j	10001ce2 <core::intrinsics::write_bytes::precondition_check+0xc4>
10001ce0:	a819                	j	10001cf6 <core::intrinsics::write_bytes::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001ce2:	1000a537          	lui	a0,0x1000a
10001ce6:	6cc50513          	addi	a0,a0,1740 # 1000a6cc <.Lanon.df5438cac4c4f677732e84a0d67976ca.2>
10001cea:	0e400593          	li	a1,228
10001cee:	00006097          	auipc	ra,0x6
10001cf2:	aac080e7          	jalr	-1364(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10001cf6:	6121                	addi	sp,sp,64
10001cf8:	8082                	ret

10001cfa <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001cfa:	7135                	addi	sp,sp,-160
10001cfc:	cf06                	sw	ra,156(sp)
10001cfe:	ca3a                	sw	a4,20(sp)
10001d00:	cc36                	sw	a3,24(sp)
10001d02:	ce32                	sw	a2,28(sp)
10001d04:	d02e                	sw	a1,32(sp)
10001d06:	d22a                	sw	a0,36(sp)
10001d08:	daaa                	sw	a0,116(sp)
10001d0a:	dcae                	sw	a1,120(sp)
10001d0c:	deb2                	sw	a2,124(sp)
10001d0e:	c136                	sw	a3,128(sp)
10001d10:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001d12:	1000a537          	lui	a0,0x1000a
10001d16:	6c450513          	addi	a0,a0,1732 # 1000a6c4 <.Lanon.df5438cac4c4f677732e84a0d67976ca.1>
10001d1a:	c52a                	sw	a0,136(sp)
10001d1c:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10001d1e:	e32d                	bnez	a4,10001d80 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10001d20:	a009                	j	10001d22 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10001d22:	4562                	lw	a0,24(sp)
10001d24:	4585                	li	a1,1
10001d26:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10001d2a:	d62a                	sw	a0,44(sp)
10001d2c:	02b14603          	lbu	a2,43(sp)
10001d30:	02c109a3          	sb	a2,51(sp)
10001d34:	00155613          	srli	a2,a0,0x1
10001d38:	555556b7          	lui	a3,0x55555
10001d3c:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10001d40:	8e75                	and	a2,a2,a3
10001d42:	40c50633          	sub	a2,a0,a2
10001d46:	33333537          	lui	a0,0x33333
10001d4a:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
10001d4e:	00d67533          	and	a0,a2,a3
10001d52:	8209                	srli	a2,a2,0x2
10001d54:	8e75                	and	a2,a2,a3
10001d56:	9532                	add	a0,a0,a2
10001d58:	00455613          	srli	a2,a0,0x4
10001d5c:	9532                	add	a0,a0,a2
10001d5e:	0f0f1637          	lui	a2,0xf0f1
10001d62:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10001d66:	8d71                	and	a0,a0,a2
10001d68:	01010637          	lui	a2,0x1010
10001d6c:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc899d>
10001d70:	02c50533          	mul	a0,a0,a2
10001d74:	8161                	srli	a0,a0,0x18
10001d76:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10001d78:	4566                	lw	a0,88(sp)
10001d7a:	06b50563          	beq	a0,a1,10001de4 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10001d7e:	a8bd                	j	10001dfc <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10001d80:	4562                	lw	a0,24(sp)
10001d82:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10001d84:	0015b593          	seqz	a1,a1
10001d88:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10001d8c:	d62a                	sw	a0,44(sp)
10001d8e:	02b14583          	lbu	a1,43(sp)
10001d92:	02b109a3          	sb	a1,51(sp)
10001d96:	00155593          	srli	a1,a0,0x1
10001d9a:	55555637          	lui	a2,0x55555
10001d9e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001da2:	8df1                	and	a1,a1,a2
10001da4:	40b505b3          	sub	a1,a0,a1
10001da8:	33333537          	lui	a0,0x33333
10001dac:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001db0:	00c5f533          	and	a0,a1,a2
10001db4:	8189                	srli	a1,a1,0x2
10001db6:	8df1                	and	a1,a1,a2
10001db8:	952e                	add	a0,a0,a1
10001dba:	00455593          	srli	a1,a0,0x4
10001dbe:	952e                	add	a0,a0,a1
10001dc0:	0f0f15b7          	lui	a1,0xf0f1
10001dc4:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10001dc8:	8d6d                	and	a0,a0,a1
10001dca:	010105b7          	lui	a1,0x1010
10001dce:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10001dd2:	02b50533          	mul	a0,a0,a1
10001dd6:	8161                	srli	a0,a0,0x18
10001dd8:	ccaa                	sw	a0,88(sp)
10001dda:	4566                	lw	a0,88(sp)
10001ddc:	4585                	li	a1,1
10001dde:	04b50f63          	beq	a0,a1,10001e3c <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
10001de2:	a829                	j	10001dfc <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10001de4:	4562                	lw	a0,24(sp)
10001de6:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001de8:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10001dea:	157d                	addi	a0,a0,-1
10001dec:	caaa                	sw	a0,84(sp)
10001dee:	4546                	lw	a0,80(sp)
10001df0:	45d6                	lw	a1,84(sp)
10001df2:	8d6d                	and	a0,a0,a1
10001df4:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001df6:	4536                	lw	a0,76(sp)
10001df8:	cd1d                	beqz	a0,10001e36 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
10001dfa:	a83d                	j	10001e38 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
10001dfc:	1000a537          	lui	a0,0x1000a
10001e00:	6c450513          	addi	a0,a0,1732 # 1000a6c4 <.Lanon.df5438cac4c4f677732e84a0d67976ca.1>
10001e04:	da2a                	sw	a0,52(sp)
10001e06:	4505                	li	a0,1
10001e08:	dc2a                	sw	a0,56(sp)
10001e0a:	1000a537          	lui	a0,0x1000a
10001e0e:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10001e12:	e1850513          	addi	a0,a0,-488
10001e16:	4148                	lw	a0,4(a0)
10001e18:	c2ae                	sw	a1,68(sp)
10001e1a:	c4aa                	sw	a0,72(sp)
10001e1c:	4511                	li	a0,4
10001e1e:	de2a                	sw	a0,60(sp)
10001e20:	4501                	li	a0,0
10001e22:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001e24:	1000b5b7          	lui	a1,0x1000b
10001e28:	82858593          	addi	a1,a1,-2008 # 1000a828 <.Lanon.df5438cac4c4f677732e84a0d67976ca.5>
10001e2c:	1848                	addi	a0,sp,52
10001e2e:	00006097          	auipc	ra,0x6
10001e32:	8c0080e7          	jalr	-1856(ra) # 100076ee <core::panicking::panic_fmt>
10001e36:	a011                	j	10001e3a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10001e38:	a035                	j	10001e64 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10001e3a:	a035                	j	10001e66 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001e3c:	4562                	lw	a0,24(sp)
10001e3e:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001e40:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10001e42:	157d                	addi	a0,a0,-1
10001e44:	caaa                	sw	a0,84(sp)
10001e46:	4546                	lw	a0,80(sp)
10001e48:	45d6                	lw	a1,84(sp)
10001e4a:	8d6d                	and	a0,a0,a1
10001e4c:	c6aa                	sw	a0,76(sp)
10001e4e:	4536                	lw	a0,76(sp)
10001e50:	f565                	bnez	a0,10001e38 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10001e52:	a009                	j	10001e54 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10001e54:	03314503          	lbu	a0,51(sp)
10001e58:	8905                	andi	a0,a0,1
10001e5a:	f165                	bnez	a0,10001e3a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10001e5c:	a009                	j	10001e5e <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10001e5e:	4546                	lw	a0,80(sp)
10001e60:	e119                	bnez	a0,10001e66 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001e62:	a009                	j	10001e64 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10001e64:	a0ed                	j	10001f4e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10001e66:	4562                	lw	a0,24(sp)
10001e68:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
10001e6a:	c92e                	sw	a1,144(sp)
10001e6c:	02b14583          	lbu	a1,43(sp)
10001e70:	c82e                	sw	a1,16(sp)
10001e72:	08b10ba3          	sb	a1,151(sp)
10001e76:	00155593          	srli	a1,a0,0x1
10001e7a:	55555637          	lui	a2,0x55555
10001e7e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001e82:	8df1                	and	a1,a1,a2
10001e84:	40b505b3          	sub	a1,a0,a1
10001e88:	33333537          	lui	a0,0x33333
10001e8c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001e90:	00c5f533          	and	a0,a1,a2
10001e94:	8189                	srli	a1,a1,0x2
10001e96:	8df1                	and	a1,a1,a2
10001e98:	952e                	add	a0,a0,a1
10001e9a:	00455593          	srli	a1,a0,0x4
10001e9e:	952e                	add	a0,a0,a1
10001ea0:	0f0f15b7          	lui	a1,0xf0f1
10001ea4:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10001ea8:	8d6d                	and	a0,a0,a1
10001eaa:	010105b7          	lui	a1,0x1010
10001eae:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10001eb2:	02b50533          	mul	a0,a0,a1
10001eb6:	8161                	srli	a0,a0,0x18
10001eb8:	cd2a                	sw	a0,152(sp)
10001eba:	456a                	lw	a0,152(sp)
10001ebc:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001ebe:	00b51a63          	bne	a0,a1,10001ed2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10001ec2:	a009                	j	10001ec4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10001ec4:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001ec6:	85aa                	mv	a1,a0
10001ec8:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
10001eca:	45d6                	lw	a1,84(sp)
10001ecc:	8d6d                	and	a0,a0,a1
10001ece:	cd1d                	beqz	a0,10001f0c <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10001ed0:	a091                	j	10001f14 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10001ed2:	1000a537          	lui	a0,0x1000a
10001ed6:	6c450513          	addi	a0,a0,1732 # 1000a6c4 <.Lanon.df5438cac4c4f677732e84a0d67976ca.1>
10001eda:	ceaa                	sw	a0,92(sp)
10001edc:	4505                	li	a0,1
10001ede:	d0aa                	sw	a0,96(sp)
10001ee0:	1000a537          	lui	a0,0x1000a
10001ee4:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10001ee8:	e1850513          	addi	a0,a0,-488
10001eec:	4148                	lw	a0,4(a0)
10001eee:	d6ae                	sw	a1,108(sp)
10001ef0:	d8aa                	sw	a0,112(sp)
10001ef2:	4511                	li	a0,4
10001ef4:	d2aa                	sw	a0,100(sp)
10001ef6:	4501                	li	a0,0
10001ef8:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001efa:	1000b5b7          	lui	a1,0x1000b
10001efe:	82858593          	addi	a1,a1,-2008 # 1000a828 <.Lanon.df5438cac4c4f677732e84a0d67976ca.5>
10001f02:	08e8                	addi	a0,sp,92
10001f04:	00005097          	auipc	ra,0x5
10001f08:	7ea080e7          	jalr	2026(ra) # 100076ee <core::panicking::panic_fmt>
10001f0c:	4542                	lw	a0,16(sp)
10001f0e:	8905                	andi	a0,a0,1
10001f10:	e511                	bnez	a0,10001f1c <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10001f12:	a011                	j	10001f16 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10001f14:	a029                	j	10001f1e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10001f16:	4532                	lw	a0,12(sp)
10001f18:	e501                	bnez	a0,10001f20 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10001f1a:	a011                	j	10001f1e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10001f1c:	a011                	j	10001f20 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10001f1e:	a805                	j	10001f4e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10001f20:	46d2                	lw	a3,20(sp)
10001f22:	4672                	lw	a2,28(sp)
10001f24:	5582                	lw	a1,32(sp)
10001f26:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10001f28:	00000097          	auipc	ra,0x0
10001f2c:	876080e7          	jalr	-1930(ra) # 1000179e <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10001f30:	ed01                	bnez	a0,10001f48 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10001f32:	a009                	j	10001f34 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001f34:	1000b537          	lui	a0,0x1000b
10001f38:	83850513          	addi	a0,a0,-1992 # 1000a838 <.Lanon.df5438cac4c4f677732e84a0d67976ca.6>
10001f3c:	11b00593          	li	a1,283
10001f40:	00006097          	auipc	ra,0x6
10001f44:	85a080e7          	jalr	-1958(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10001f48:	40fa                	lw	ra,156(sp)
10001f4a:	610d                	addi	sp,sp,160
10001f4c:	8082                	ret
10001f4e:	b7dd                	j	10001f34 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10001f50 <core::array::equality::<impl core::cmp::PartialEq<[U; N]> for [T; N]>::eq>:
impl<T, U, const N: usize> PartialEq<[U; N]> for [T; N]
where
    T: PartialEq<U>,
{
    #[inline]
    fn eq(&self, other: &[U; N]) -> bool {
10001f50:	1141                	addi	sp,sp,-16
10001f52:	c606                	sw	ra,12(sp)
10001f54:	c22a                	sw	a0,4(sp)
10001f56:	c42e                	sw	a1,8(sp)
        SpecArrayEq::spec_eq(self, other)
10001f58:	00000097          	auipc	ra,0x0
10001f5c:	00e080e7          	jalr	14(ra) # 10001f66 <<T as core::array::equality::SpecArrayEq<U,_>>::spec_eq>
    }
10001f60:	40b2                	lw	ra,12(sp)
10001f62:	0141                	addi	sp,sp,16
10001f64:	8082                	ret

10001f66 <<T as core::array::equality::SpecArrayEq<U,_>>::spec_eq>:
        a[..] != b[..]
    }
}

impl<T: BytewiseEq<U>, U, const N: usize> SpecArrayEq<U, N> for T {
    fn spec_eq(a: &[T; N], b: &[U; N]) -> bool {
10001f66:	1141                	addi	sp,sp,-16
10001f68:	c606                	sw	ra,12(sp)
10001f6a:	c02a                	sw	a0,0(sp)
10001f6c:	c22e                	sw	a1,4(sp)
10001f6e:	04000613          	li	a2,64
        // SAFETY: Arrays are compared element-wise, and don't add any padding
        // between elements, so when the elements are `BytewiseEq`, we can
        // compare the entire array at once.
        unsafe { crate::intrinsics::raw_eq(a, crate::mem::transmute(b)) }
10001f72:	00007097          	auipc	ra,0x7
10001f76:	7ce080e7          	jalr	1998(ra) # 10009740 <memcmp>
10001f7a:	00153513          	seqz	a0,a0
10001f7e:	00a105a3          	sb	a0,11(sp)
10001f82:	00b14503          	lbu	a0,11(sp)
    }
10001f86:	40b2                	lw	ra,12(sp)
10001f88:	0141                	addi	sp,sp,16
10001f8a:	8082                	ret

10001f8c <shift_test::benchmarks::prot::matrix::dot_product_test>:
pub fn dot_product_test() {
10001f8c:	cb010113          	addi	sp,sp,-848
10001f90:	34112623          	sw	ra,844(sp)
10001f94:	1000b537          	lui	a0,0x1000b
10001f98:	95350513          	addi	a0,a0,-1709 # 1000a953 <.Lanon.dd8eebd99b6c31768b9c4b880e48c176.0>
10001f9c:	d02a                	sw	a0,32(sp)
10001f9e:	32a12a23          	sw	a0,820(sp)
10001fa2:	45b1                	li	a1,12
10001fa4:	32b12c23          	sw	a1,824(sp)
10001fa8:	34a12223          	sw	a0,836(sp)
10001fac:	34b12423          	sw	a1,840(sp)
        puts(string.as_ptr(), string.len());
10001fb0:	fffff097          	auipc	ra,0xfffff
10001fb4:	cee080e7          	jalr	-786(ra) # 10000c9e <core::str::<impl str>::len>
10001fb8:	85aa                	mv	a1,a0
10001fba:	5502                	lw	a0,32(sp)
10001fbc:	00001097          	auipc	ra,0x1
10001fc0:	994080e7          	jalr	-1644(ra) # 10002950 <puts>
10001fc4:	1000b537          	lui	a0,0x1000b
10001fc8:	98650513          	addi	a0,a0,-1658 # 1000a986 <.Lanon.dd8eebd99b6c31768b9c4b880e48c176.11>
10001fcc:	32a12e23          	sw	a0,828(sp)
10001fd0:	4585                	li	a1,1
10001fd2:	34b12023          	sw	a1,832(sp)
        puts("\n".as_ptr(), 1);
10001fd6:	00001097          	auipc	ra,0x1
10001fda:	97a080e7          	jalr	-1670(ra) # 10002950 <puts>
10001fde:	4509                	li	a0,2
10001fe0:	2ea12823          	sw	a0,752(sp)
10001fe4:	4501                	li	a0,0
10001fe6:	d22a                	sw	a0,36(sp)
        let last_checkpoint = unsafe {
10001fe8:	2ea107a3          	sb	a0,751(sp)
            freertos_rs_enter_critical();
10001fec:	00003097          	auipc	ra,0x3
10001ff0:	73a080e7          	jalr	1850(ra) # 10005726 <freertos_rs_enter_critical>
            CHECKPOINT.clone()
10001ff4:	1000d5b7          	lui	a1,0x1000d
10001ff8:	fac58593          	addi	a1,a1,-84 # 1000cfac <CHECKPOINT>
10001ffc:	1a88                	addi	a0,sp,368
10001ffe:	00000097          	auipc	ra,0x0
10002002:	b3c080e7          	jalr	-1220(ra) # 10001b3a <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>
10002006:	5512                	lw	a0,36(sp)
        let mut retries = 0;
10002008:	1ea12c23          	sw	a0,504(sp)
        let result = loop {
1000200c:	a009                	j	1000200e <shift_test::benchmarks::prot::matrix::dot_product_test+0x82>
            if retries == max_retries + 1 {
1000200e:	1f812503          	lw	a0,504(sp)
10002012:	458d                	li	a1,3
10002014:	1ab50963          	beq	a0,a1,100021c6 <shift_test::benchmarks::prot::matrix::dot_product_test+0x23a>
10002018:	a009                	j	1000201a <shift_test::benchmarks::prot::matrix::dot_product_test+0x8e>
1000201a:	16f10513          	addi	a0,sp,367
1000201e:	2ea12a23          	sw	a0,756(sp)
10002022:	4501                	li	a0,0
            ERROR = None;
10002024:	2ea12c23          	sw	a0,760(sp)
10002028:	2f812503          	lw	a0,760(sp)
1000202c:	2fc12603          	lw	a2,764(sp)
10002030:	1000d5b7          	lui	a1,0x1000d
10002034:	04a5a023          	sw	a0,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
10002038:	04058513          	addi	a0,a1,64
1000203c:	c150                	sw	a2,4(a0)
            asm!(
1000203e:	1000d2b7          	lui	t0,0x1000d
10002042:	fac28293          	addi	t0,t0,-84 # 1000cfac <CHECKPOINT>
10002046:	0012a223          	sw	ra,4(t0)
1000204a:	0022a423          	sw	sp,8(t0)
1000204e:	0032a623          	sw	gp,12(t0)
10002052:	0042a823          	sw	tp,16(t0)
10002056:	0052aa23          	sw	t0,20(t0)
1000205a:	0062ac23          	sw	t1,24(t0)
1000205e:	0072ae23          	sw	t2,28(t0)
10002062:	0282a023          	sw	s0,32(t0)
10002066:	0292a223          	sw	s1,36(t0)
1000206a:	02a2a423          	sw	a0,40(t0)
1000206e:	02b2a623          	sw	a1,44(t0)
10002072:	02c2a823          	sw	a2,48(t0)
10002076:	02d2aa23          	sw	a3,52(t0)
1000207a:	02e2ac23          	sw	a4,56(t0)
1000207e:	02f2ae23          	sw	a5,60(t0)
10002082:	0502a023          	sw	a6,64(t0)
10002086:	0512a223          	sw	a7,68(t0)
1000208a:	0522a423          	sw	s2,72(t0)
1000208e:	0532a623          	sw	s3,76(t0)
10002092:	0542a823          	sw	s4,80(t0)
10002096:	0552aa23          	sw	s5,84(t0)
1000209a:	0562ac23          	sw	s6,88(t0)
1000209e:	0572ae23          	sw	s7,92(t0)
100020a2:	0782a023          	sw	s8,96(t0)
100020a6:	0792a223          	sw	s9,100(t0)
100020aa:	07a2a423          	sw	s10,104(t0)
100020ae:	07b2a623          	sw	s11,108(t0)
100020b2:	07c2a823          	sw	t3,112(t0)
100020b6:	07d2aa23          	sw	t4,116(t0)
100020ba:	07e2ac23          	sw	t5,120(t0)
100020be:	07f2ae23          	sw	t6,124(t0)
100020c2:	00000097          	auipc	ra,0x0
100020c6:	97a080e7          	jalr	-1670(ra) # 10001a3c <set_checkpoint>
100020ca:	1000d2b7          	lui	t0,0x1000d
100020ce:	fac28293          	addi	t0,t0,-84 # 1000cfac <CHECKPOINT>
100020d2:	0042a083          	lw	ra,4(t0)
100020d6:	0082a103          	lw	sp,8(t0)
100020da:	00c2a183          	lw	gp,12(t0)
100020de:	0102a203          	lw	tp,16(t0)
100020e2:	0142a283          	lw	t0,20(t0)
100020e6:	0182a303          	lw	t1,24(t0)
100020ea:	01c2a383          	lw	t2,28(t0)
100020ee:	0202a403          	lw	s0,32(t0)
100020f2:	0242a483          	lw	s1,36(t0)
100020f6:	0282a503          	lw	a0,40(t0)
100020fa:	02c2a583          	lw	a1,44(t0)
100020fe:	0302a603          	lw	a2,48(t0)
10002102:	0342a683          	lw	a3,52(t0)
10002106:	0382a703          	lw	a4,56(t0)
1000210a:	03c2a783          	lw	a5,60(t0)
1000210e:	0402a803          	lw	a6,64(t0)
10002112:	0442a883          	lw	a7,68(t0)
10002116:	0482a903          	lw	s2,72(t0)
1000211a:	04c2a983          	lw	s3,76(t0)
1000211e:	0502aa03          	lw	s4,80(t0)
10002122:	0542aa83          	lw	s5,84(t0)
10002126:	0582ab03          	lw	s6,88(t0)
1000212a:	05c2ab83          	lw	s7,92(t0)
1000212e:	0602ac03          	lw	s8,96(t0)
10002132:	0642ac83          	lw	s9,100(t0)
10002136:	0682ad03          	lw	s10,104(t0)
1000213a:	06c2ad83          	lw	s11,108(t0)
1000213e:	0702ae03          	lw	t3,112(t0)
10002142:	0742ae83          	lw	t4,116(t0)
10002146:	0782af03          	lw	t5,120(t0)
1000214a:	07c2af83          	lw	t6,124(t0)
        if let Some(msg) = unsafe { ERROR } {
1000214e:	0405a583          	lw	a1,64(a1)
10002152:	4148                	lw	a0,4(a0)
10002154:	30b12023          	sw	a1,768(sp)
10002158:	30a12223          	sw	a0,772(sp)
1000215c:	30012503          	lw	a0,768(sp)
10002160:	c129                	beqz	a0,100021a2 <shift_test::benchmarks::prot::matrix::dot_product_test+0x216>
10002162:	a009                	j	10002164 <shift_test::benchmarks::prot::matrix::dot_product_test+0x1d8>
10002164:	30012583          	lw	a1,768(sp)
10002168:	30412503          	lw	a0,772(sp)
1000216c:	30b12a23          	sw	a1,788(sp)
10002170:	30a12c23          	sw	a0,792(sp)
            Err(Error::Message(msg))
10002174:	30b12623          	sw	a1,780(sp)
10002178:	30a12823          	sw	a0,784(sp)
1000217c:	4501                	li	a0,0
1000217e:	30a12423          	sw	a0,776(sp)
10002182:	31012503          	lw	a0,784(sp)
10002186:	26a12023          	sw	a0,608(sp)
1000218a:	30c12503          	lw	a0,780(sp)
1000218e:	24a12e23          	sw	a0,604(sp)
10002192:	30812503          	lw	a0,776(sp)
10002196:	24a12c23          	sw	a0,600(sp)
1000219a:	4505                	li	a0,1
1000219c:	24a12a23          	sw	a0,596(sp)
        if let Some(msg) = unsafe { ERROR } {
100021a0:	a821                	j	100021b8 <shift_test::benchmarks::prot::matrix::dot_product_test+0x22c>
                freertos_rs_exit_critical();
100021a2:	00003097          	auipc	ra,0x3
100021a6:	5ae080e7          	jalr	1454(ra) # 10005750 <freertos_rs_exit_critical>
100021aa:	0cc8                	addi	a0,sp,596
100021ac:	1dcc                	addi	a1,sp,756
            func()
100021ae:	fffff097          	auipc	ra,0xfffff
100021b2:	b1a080e7          	jalr	-1254(ra) # 10000cc8 <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>
100021b6:	a009                	j	100021b8 <shift_test::benchmarks::prot::matrix::dot_product_test+0x22c>
100021b8:	4505                	li	a0,1
            match wrapper(&mut func) {
100021ba:	2ea107a3          	sb	a0,751(sp)
100021be:	25412503          	lw	a0,596(sp)
100021c2:	c135                	beqz	a0,10002226 <shift_test::benchmarks::prot::matrix::dot_product_test+0x29a>
100021c4:	a0ed                	j	100022ae <shift_test::benchmarks::prot::matrix::dot_product_test+0x322>
100021c6:	4501                	li	a0,0
                    ERROR = None;
100021c8:	24a12023          	sw	a0,576(sp)
100021cc:	24012603          	lw	a2,576(sp)
100021d0:	24412503          	lw	a0,580(sp)
100021d4:	1000d5b7          	lui	a1,0x1000d
100021d8:	04c5a023          	sw	a2,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
100021dc:	04058593          	addi	a1,a1,64
100021e0:	c1c8                	sw	a0,4(a1)
                    CHECKPOINT = last_checkpoint;
100021e2:	1000d537          	lui	a0,0x1000d
100021e6:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
100021ea:	1a8c                	addi	a1,sp,368
100021ec:	08800613          	li	a2,136
100021f0:	00007097          	auipc	ra,0x7
100021f4:	5fc080e7          	jalr	1532(ra) # 100097ec <memcpy>
                    freertos_rs_exit_critical();
100021f8:	00003097          	auipc	ra,0x3
100021fc:	558080e7          	jalr	1368(ra) # 10005750 <freertos_rs_exit_critical>
                return Err(Error::MaxRetriesReached(retries - 1));
10002200:	1f812503          	lw	a0,504(sp)
10002204:	157d                	addi	a0,a0,-1
10002206:	24a12623          	sw	a0,588(sp)
1000220a:	4505                	li	a0,1
1000220c:	24a12423          	sw	a0,584(sp)
10002210:	25012583          	lw	a1,592(sp)
10002214:	da2e                	sw	a1,52(sp)
10002216:	24c12583          	lw	a1,588(sp)
1000221a:	d82e                	sw	a1,48(sp)
1000221c:	24812583          	lw	a1,584(sp)
10002220:	d62e                	sw	a1,44(sp)
10002222:	d42a                	sw	a0,40(sp)
10002224:	a8d1                	j	100022f8 <shift_test::benchmarks::prot::matrix::dot_product_test+0x36c>
10002226:	4501                	li	a0,0
10002228:	ce2a                	sw	a0,28(sp)
                Ok(res) => break Ok(res),
1000222a:	2ea107a3          	sb	a0,751(sp)
1000222e:	0cac                	addi	a1,sp,600
10002230:	0d28                	addi	a0,sp,664
10002232:	ca2a                	sw	a0,20(sp)
10002234:	04000613          	li	a2,64
10002238:	cc32                	sw	a2,24(sp)
1000223a:	00007097          	auipc	ra,0x7
1000223e:	5b2080e7          	jalr	1458(ra) # 100097ec <memcpy>
10002242:	45d2                	lw	a1,20(sp)
10002244:	4662                	lw	a2,24(sp)
10002246:	0408                	addi	a0,sp,512
10002248:	00007097          	auipc	ra,0x7
1000224c:	5a4080e7          	jalr	1444(ra) # 100097ec <memcpy>
10002250:	4572                	lw	a0,28(sp)
10002252:	1ea12e23          	sw	a0,508(sp)
            };
10002256:	2ea107a3          	sb	a0,751(sp)
            freertos_rs_enter_critical();
1000225a:	00003097          	auipc	ra,0x3
1000225e:	4cc080e7          	jalr	1228(ra) # 10005726 <freertos_rs_enter_critical>
10002262:	4572                	lw	a0,28(sp)
            ERROR = None;
10002264:	2ea12223          	sw	a0,740(sp)
10002268:	2e412603          	lw	a2,740(sp)
1000226c:	2e812503          	lw	a0,744(sp)
10002270:	1000d5b7          	lui	a1,0x1000d
10002274:	04c5a023          	sw	a2,64(a1) # 1000d040 <shift_test::checkpoint::ERROR>
10002278:	04058593          	addi	a1,a1,64
1000227c:	c1c8                	sw	a0,4(a1)
            CHECKPOINT = last_checkpoint;
1000227e:	1000d537          	lui	a0,0x1000d
10002282:	fac50513          	addi	a0,a0,-84 # 1000cfac <CHECKPOINT>
10002286:	1a8c                	addi	a1,sp,368
10002288:	08800613          	li	a2,136
1000228c:	00007097          	auipc	ra,0x7
10002290:	560080e7          	jalr	1376(ra) # 100097ec <memcpy>
            freertos_rs_exit_critical();
10002294:	00003097          	auipc	ra,0x3
10002298:	4bc080e7          	jalr	1212(ra) # 10005750 <freertos_rs_exit_critical>
1000229c:	1028                	addi	a0,sp,40
1000229e:	1bec                	addi	a1,sp,508
100022a0:	04400613          	li	a2,68
        result
100022a4:	00007097          	auipc	ra,0x7
100022a8:	548080e7          	jalr	1352(ra) # 100097ec <memcpy>
    }
100022ac:	a08d                	j	1000230e <shift_test::benchmarks::prot::matrix::dot_product_test+0x382>
            match wrapper(&mut func) {
100022ae:	25812503          	lw	a0,600(sp)
100022b2:	458d                	li	a1,3
100022b4:	02b51963          	bne	a0,a1,100022e6 <shift_test::benchmarks::prot::matrix::dot_product_test+0x35a>
100022b8:	a009                	j	100022ba <shift_test::benchmarks::prot::matrix::dot_product_test+0x32e>
                    unsafe { freertos_rs_exit_critical() }
100022ba:	00003097          	auipc	ra,0x3
100022be:	496080e7          	jalr	1174(ra) # 10005750 <freertos_rs_exit_critical>
100022c2:	450d                	li	a0,3
                    return Err(Error::Abort);
100022c4:	2ca12c23          	sw	a0,728(sp)
100022c8:	2e012503          	lw	a0,736(sp)
100022cc:	da2a                	sw	a0,52(sp)
100022ce:	2dc12503          	lw	a0,732(sp)
100022d2:	d82a                	sw	a0,48(sp)
100022d4:	2d812503          	lw	a0,728(sp)
100022d8:	d62a                	sw	a0,44(sp)
100022da:	4505                	li	a0,1
100022dc:	d42a                	sw	a0,40(sp)
100022de:	4501                	li	a0,0
            };
100022e0:	2ea107a3          	sb	a0,751(sp)
100022e4:	a811                	j	100022f8 <shift_test::benchmarks::prot::matrix::dot_product_test+0x36c>
                _ => retries += 1,
100022e6:	1f812503          	lw	a0,504(sp)
100022ea:	0505                	addi	a0,a0,1
100022ec:	1ea12c23          	sw	a0,504(sp)
            };
100022f0:	25412503          	lw	a0,596(sp)
100022f4:	c119                	beqz	a0,100022fa <shift_test::benchmarks::prot::matrix::dot_product_test+0x36e>
100022f6:	a039                	j	10002304 <shift_test::benchmarks::prot::matrix::dot_product_test+0x378>
    }
100022f8:	a819                	j	1000230e <shift_test::benchmarks::prot::matrix::dot_product_test+0x382>
            };
100022fa:	2ef14503          	lbu	a0,751(sp)
100022fe:	8905                	andi	a0,a0,1
10002300:	e511                	bnez	a0,1000230c <shift_test::benchmarks::prot::matrix::dot_product_test+0x380>
10002302:	a009                	j	10002304 <shift_test::benchmarks::prot::matrix::dot_product_test+0x378>
10002304:	4501                	li	a0,0
10002306:	2ea107a3          	sb	a0,751(sp)
        let result = loop {
1000230a:	b311                	j	1000200e <shift_test::benchmarks::prot::matrix::dot_product_test+0x82>
            };
1000230c:	bfe5                	j	10002304 <shift_test::benchmarks::prot::matrix::dot_product_test+0x378>
    if let Ok(res) = checkpoint(2, || {
1000230e:	5522                	lw	a0,40(sp)
10002310:	12051663          	bnez	a0,1000243c <shift_test::benchmarks::prot::matrix::dot_product_test+0x4b0>
10002314:	a009                	j	10002316 <shift_test::benchmarks::prot::matrix::dot_product_test+0x38a>
10002316:	106c                	addi	a1,sp,44
10002318:	10e8                	addi	a0,sp,108
1000231a:	c62a                	sw	a0,12(sp)
1000231c:	04000613          	li	a2,64
10002320:	00007097          	auipc	ra,0x7
10002324:	4cc080e7          	jalr	1228(ra) # 100097ec <memcpy>
10002328:	06e00513          	li	a0,110
        bench_assert_eq!(
            res,
            Matrix::from([
                [110, 116, 122, 128],
1000232c:	12a12623          	sw	a0,300(sp)
10002330:	07400513          	li	a0,116
10002334:	12a12823          	sw	a0,304(sp)
10002338:	07a00513          	li	a0,122
1000233c:	12a12a23          	sw	a0,308(sp)
10002340:	08000513          	li	a0,128
10002344:	12a12c23          	sw	a0,312(sp)
10002348:	10700513          	li	a0,263
                [263, 278, 293, 308],
1000234c:	12a12e23          	sw	a0,316(sp)
10002350:	11600513          	li	a0,278
10002354:	14a12023          	sw	a0,320(sp)
10002358:	12500513          	li	a0,293
1000235c:	14a12223          	sw	a0,324(sp)
10002360:	13400513          	li	a0,308
10002364:	14a12423          	sw	a0,328(sp)
10002368:	1a000513          	li	a0,416
                [416, 440, 464, 488],
1000236c:	14a12623          	sw	a0,332(sp)
10002370:	1b800513          	li	a0,440
10002374:	14a12823          	sw	a0,336(sp)
10002378:	1d000513          	li	a0,464
1000237c:	14a12a23          	sw	a0,340(sp)
10002380:	1e800513          	li	a0,488
10002384:	14a12c23          	sw	a0,344(sp)
10002388:	23900513          	li	a0,569
                [569, 602, 635, 668],
1000238c:	14a12e23          	sw	a0,348(sp)
10002390:	25a00513          	li	a0,602
10002394:	16a12023          	sw	a0,352(sp)
10002398:	27b00513          	li	a0,635
1000239c:	16a12223          	sw	a0,356(sp)
100023a0:	29c00513          	li	a0,668
100023a4:	16a12423          	sw	a0,360(sp)
            Matrix::from([
100023a8:	13812503          	lw	a0,312(sp)
100023ac:	ddaa                	sw	a0,248(sp)
100023ae:	13412503          	lw	a0,308(sp)
100023b2:	dbaa                	sw	a0,244(sp)
100023b4:	13012503          	lw	a0,304(sp)
100023b8:	d9aa                	sw	a0,240(sp)
100023ba:	12c12503          	lw	a0,300(sp)
100023be:	d7aa                	sw	a0,236(sp)
100023c0:	14812503          	lw	a0,328(sp)
100023c4:	10a12423          	sw	a0,264(sp)
100023c8:	14412503          	lw	a0,324(sp)
100023cc:	10a12223          	sw	a0,260(sp)
100023d0:	14012503          	lw	a0,320(sp)
100023d4:	10a12023          	sw	a0,256(sp)
100023d8:	13c12503          	lw	a0,316(sp)
100023dc:	dfaa                	sw	a0,252(sp)
100023de:	15812503          	lw	a0,344(sp)
100023e2:	10a12c23          	sw	a0,280(sp)
100023e6:	15412503          	lw	a0,340(sp)
100023ea:	10a12a23          	sw	a0,276(sp)
100023ee:	15012503          	lw	a0,336(sp)
100023f2:	10a12823          	sw	a0,272(sp)
100023f6:	14c12503          	lw	a0,332(sp)
100023fa:	10a12623          	sw	a0,268(sp)
100023fe:	16812503          	lw	a0,360(sp)
10002402:	12a12423          	sw	a0,296(sp)
10002406:	16412503          	lw	a0,356(sp)
1000240a:	12a12223          	sw	a0,292(sp)
1000240e:	16012503          	lw	a0,352(sp)
10002412:	12a12023          	sw	a0,288(sp)
10002416:	15c12503          	lw	a0,348(sp)
1000241a:	10a12e23          	sw	a0,284(sp)
1000241e:	1168                	addi	a0,sp,172
10002420:	c82a                	sw	a0,16(sp)
10002422:	11ec                	addi	a1,sp,236
10002424:	fffff097          	auipc	ra,0xfffff
10002428:	a90080e7          	jalr	-1392(ra) # 10000eb4 <shift_test::benchmarks::prot::matrix::Matrix<T,_,_>::from>
1000242c:	4532                	lw	a0,12(sp)
1000242e:	45c2                	lw	a1,16(sp)
#[macro_export]
macro_rules! bench_assert_eq {
    ($left:expr, $right:expr) => {
        if $left != $right {
10002430:	fffff097          	auipc	ra,0xfffff
10002434:	87e080e7          	jalr	-1922(ra) # 10000cae <core::cmp::PartialEq::ne>
10002438:	e52d                	bnez	a0,100024a2 <shift_test::benchmarks::prot::matrix::dot_product_test+0x516>
1000243a:	a811                	j	1000244e <shift_test::benchmarks::prot::matrix::dot_product_test+0x4c2>
        );
        println!("TEST: Matrix - PASSED");
        return;
    }

    exit_with_message("Matrix test failed");
1000243c:	1000b537          	lui	a0,0x1000b
10002440:	97450513          	addi	a0,a0,-1676 # 1000a974 <.Lanon.dd8eebd99b6c31768b9c4b880e48c176.2>
10002444:	45c9                	li	a1,18
10002446:	fffff097          	auipc	ra,0xfffff
1000244a:	3f4080e7          	jalr	1012(ra) # 1000183a <shift_test::utils::exit::exit_with_message>
1000244e:	1000b537          	lui	a0,0x1000b
10002452:	95f50513          	addi	a0,a0,-1697 # 1000a95f <.Lanon.dd8eebd99b6c31768b9c4b880e48c176.1>
10002456:	c42a                	sw	a0,8(sp)
10002458:	30a12e23          	sw	a0,796(sp)
1000245c:	45d5                	li	a1,21
1000245e:	32b12023          	sw	a1,800(sp)
10002462:	32a12623          	sw	a0,812(sp)
10002466:	32b12823          	sw	a1,816(sp)
        puts(string.as_ptr(), string.len());
1000246a:	fffff097          	auipc	ra,0xfffff
1000246e:	834080e7          	jalr	-1996(ra) # 10000c9e <core::str::<impl str>::len>
10002472:	85aa                	mv	a1,a0
10002474:	4522                	lw	a0,8(sp)
10002476:	00000097          	auipc	ra,0x0
1000247a:	4da080e7          	jalr	1242(ra) # 10002950 <puts>
1000247e:	1000b537          	lui	a0,0x1000b
10002482:	98650513          	addi	a0,a0,-1658 # 1000a986 <.Lanon.dd8eebd99b6c31768b9c4b880e48c176.11>
10002486:	32a12223          	sw	a0,804(sp)
1000248a:	4585                	li	a1,1
1000248c:	32b12423          	sw	a1,808(sp)
        puts("\n".as_ptr(), 1);
10002490:	00000097          	auipc	ra,0x0
10002494:	4c0080e7          	jalr	1216(ra) # 10002950 <puts>
}
10002498:	34c12083          	lw	ra,844(sp)
1000249c:	35010113          	addi	sp,sp,848
100024a0:	8082                	ret
100024a2:	4509                	li	a0,2
            exit(2)
100024a4:	fffff097          	auipc	ra,0xfffff
100024a8:	378080e7          	jalr	888(ra) # 1000181c <shift_test::utils::exit::exit>

100024ac <freertos_rust::task::TaskBuilder::start>:
        self.task_priority = priority;
        self
    }

    /// Start a new task that can't return a value.
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
100024ac:	1101                	addi	sp,sp,-32
100024ae:	ce06                	sw	ra,28(sp)
100024b0:	c42e                	sw	a1,8(sp)
100024b2:	85aa                	mv	a1,a0
100024b4:	4522                	lw	a0,8(sp)
100024b6:	c62e                	sw	a1,12(sp)
100024b8:	ca2a                	sw	a0,20(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        Task::spawn(
            &self.task_name,
100024ba:	fffff097          	auipc	ra,0xfffff
100024be:	702080e7          	jalr	1794(ra) # 10001bbc <<alloc::string::String as core::ops::deref::Deref>::deref>
100024c2:	4722                	lw	a4,8(sp)
100024c4:	862a                	mv	a2,a0
100024c6:	4532                	lw	a0,12(sp)
100024c8:	c832                	sw	a2,16(sp)
100024ca:	862e                	mv	a2,a1
100024cc:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
100024ce:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
100024d2:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
100024d6:	00000097          	auipc	ra,0x0
100024da:	00e080e7          	jalr	14(ra) # 100024e4 <freertos_rust::task::Task::spawn>
            func,
        )
    }
100024de:	40f2                	lw	ra,28(sp)
100024e0:	6105                	addi	sp,sp,32
100024e2:	8082                	ret

100024e4 <freertos_rust::task::Task::spawn>:
        }

        Ok(Task { task_handle })
    }

    fn spawn<F>(
100024e4:	7179                	addi	sp,sp,-48
100024e6:	d606                	sw	ra,44(sp)
100024e8:	cc3a                	sw	a4,24(sp)
100024ea:	ca36                	sw	a3,20(sp)
100024ec:	c832                	sw	a2,16(sp)
100024ee:	c62e                	sw	a1,12(sp)
100024f0:	ce2a                	sw	a0,28(sp)
100024f2:	d02e                	sw	a1,32(sp)
100024f4:	d232                	sw	a2,36(sp)
100024f6:	02d11423          	sh	a3,40(sp)
100024fa:	02e10523          	sb	a4,42(sp)
100024fe:	4501                	li	a0,0
10002500:	4585                	li	a1,1
    #[stable(feature = "rust1", since = "1.0.0")]
    #[must_use]
    #[rustc_diagnostic_item = "box_new"]
    #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
    pub fn new(x: T) -> Self {
        return box_new(x);
10002502:	ffffe097          	auipc	ra,0xffffe
10002506:	e92080e7          	jalr	-366(ra) # 10000394 <alloc::alloc::exchange_malloc>
1000250a:	46b2                	lw	a3,12(sp)
1000250c:	4742                	lw	a4,16(sp)
1000250e:	47d2                	lw	a5,20(sp)
10002510:	4862                	lw	a6,24(sp)
10002512:	85aa                	mv	a1,a0
10002514:	4572                	lw	a0,28(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        unsafe {
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
10002516:	1000b637          	lui	a2,0x1000b
1000251a:	98860613          	addi	a2,a2,-1656 # 1000a988 <.Lanon.83c15fb72fc912b6c65226b34bf8b6a9.0>
1000251e:	00004097          	auipc	ra,0x4
10002522:	fb2080e7          	jalr	-78(ra) # 100064d0 <freertos_rust::task::Task::spawn_inner>
        }
    }
10002526:	50b2                	lw	ra,44(sp)
10002528:	6145                	addi	sp,sp,48
1000252a:	8082                	ret

1000252c <<usize as core::iter::range::Step>::forward_unchecked>:
        unsafe fn forward_unchecked(start: Self, n: usize) -> Self {
1000252c:	1101                	addi	sp,sp,-32
1000252e:	ce06                	sw	ra,28(sp)
10002530:	c62e                	sw	a1,12(sp)
10002532:	c82a                	sw	a0,16(sp)
10002534:	ca2a                	sw	a0,20(sp)
10002536:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
10002538:	a009                	j	1000253a <<usize as core::iter::range::Step>::forward_unchecked+0xe>
1000253a:	45b2                	lw	a1,12(sp)
1000253c:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
1000253e:	fffff097          	auipc	ra,0xfffff
10002542:	692080e7          	jalr	1682(ra) # 10001bd0 <core::num::<impl usize>::unchecked_add::precondition_check>
10002546:	a009                	j	10002548 <<usize as core::iter::range::Step>::forward_unchecked+0x1c>
10002548:	4542                	lw	a0,16(sp)
1000254a:	45b2                	lw	a1,12(sp)
                intrinsics::unchecked_add(self, rhs)
1000254c:	952e                	add	a0,a0,a1
        }
1000254e:	40f2                	lw	ra,28(sp)
10002550:	6105                	addi	sp,sp,32
10002552:	8082                	ret

10002554 <<&T as core::fmt::Debug>::fmt>:
macro_rules! fmt_refs {
    ($($tr:ident),*) => {
        $(
        #[stable(feature = "rust1", since = "1.0.0")]
        impl<T: ?Sized + $tr> $tr for &T {
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
10002554:	1141                	addi	sp,sp,-16
10002556:	c606                	sw	ra,12(sp)
10002558:	c22a                	sw	a0,4(sp)
1000255a:	c42e                	sw	a1,8(sp)
1000255c:	4108                	lw	a0,0(a0)
1000255e:	00004097          	auipc	ra,0x4
10002562:	63e080e7          	jalr	1598(ra) # 10006b9c <<&T as core::fmt::Debug>::fmt>
10002566:	40b2                	lw	ra,12(sp)
10002568:	0141                	addi	sp,sp,16
1000256a:	8082                	ret

1000256c <<&T as core::fmt::Debug>::fmt>:
1000256c:	1141                	addi	sp,sp,-16
1000256e:	c606                	sw	ra,12(sp)
10002570:	c22a                	sw	a0,4(sp)
10002572:	c42e                	sw	a1,8(sp)
10002574:	4108                	lw	a0,0(a0)
10002576:	ffffe097          	auipc	ra,0xffffe
1000257a:	6a2080e7          	jalr	1698(ra) # 10000c18 <core::fmt::num::<impl core::fmt::Debug for u32>::fmt>
1000257e:	40b2                	lw	ra,12(sp)
10002580:	0141                	addi	sp,sp,16
10002582:	8082                	ret

10002584 <__rust_alloc_error_handler>:
10002584:	00005317          	auipc	t1,0x5
10002588:	93630067          	jr	-1738(t1) # 10006eba <__rdl_oom>

1000258c <pxPortInitialiseStack>:
 * [chip specific registers go here]
 * mstatus
 * pxCode
 */
pxPortInitialiseStack:
    addi a0, a0, -portWORD_SIZE         /* Space for critical nesting count. */
1000258c:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Critical nesting count starts at 0 for every task. */
1000258e:	00052023          	sw	zero,0(a0)

#ifdef __riscv_32e
    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x10-x15. */
#else
    addi a0, a0, -(22 * portWORD_SIZE)  /* Space for registers x10-x31. */
10002592:	fa850513          	addi	a0,a0,-88
#endif
    store_x a2, 0(a0)                   /* Task parameters (pvParameters parameter) goes into register x10/a0 on the stack. */
10002596:	c110                	sw	a2,0(a0)

    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x5-x9 + taskReturnAddress (register x1). */
10002598:	1521                	addi	a0,a0,-24
    load_x t0, xTaskReturnAddress
1000259a:	0001f297          	auipc	t0,0x1f
1000259e:	8822a283          	lw	t0,-1918(t0) # 10020e1c <xTaskReturnAddress>
    store_x t0, 0(a0)                   /* Return address onto the stack. */
100025a2:	00552023          	sw	t0,0(a0)

    addi t0, x0, portasmADDITIONAL_CONTEXT_SIZE /* The number of chip specific additional registers. */
100025a6:	4281                	li	t0,0

100025a8 <chip_specific_stack_frame>:
chip_specific_stack_frame:              /* First add any chip specific registers to the stack frame being created. */
    beq t0, x0, 1f                      /* No more chip specific registers to save. */
100025a8:	00028763          	beqz	t0,100025b6 <.L1^B1>
    addi a0, a0, -portWORD_SIZE         /* Make space for chip specific register. */
100025ac:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Give the chip specific register an initial value of zero. */
100025ae:	00052023          	sw	zero,0(a0)
    addi t0, t0, -1                     /* Decrement the count of chip specific registers remaining. */
100025b2:	12fd                	addi	t0,t0,-1
    j chip_specific_stack_frame         /* Until no more chip specific registers. */
100025b4:	bfd5                	j	100025a8 <chip_specific_stack_frame>

100025b6 <.L1^B1>:
1:
    csrr t0, mstatus                    /* Obtain current mstatus value. */
100025b6:	300022f3          	csrr	t0,mstatus
    andi t0, t0, ~0x8                   /* Ensure interrupts are disabled when the stack is restored within an ISR.  Required when a task is created after the scheduler has been started, otherwise interrupts would be disabled anyway. */
100025ba:	ff72f293          	andi	t0,t0,-9
    addi t1, x0, 0x188                  /* Generate the value 0x1880, which are the MPIE=1 and MPP=M_Mode in mstatus. */
100025be:	18800313          	li	t1,392
    slli t1, t1, 4
100025c2:	0312                	slli	t1,t1,0x4
    or t0, t0, t1                       /* Set MPIE and MPP bits in mstatus value. */
100025c4:	0062e2b3          	or	t0,t0,t1
    and t0, t0, t1
    li t1, MSTATUS_VS_CLEAN
    or t0, t0, t1
#endif

    addi a0, a0, -portWORD_SIZE
100025c8:	1571                	addi	a0,a0,-4
    store_x t0, 0(a0)                   /* mstatus onto the stack. */
100025ca:	00552023          	sw	t0,0(a0)

    addi a0, a0, -portWORD_SIZE
100025ce:	1571                	addi	a0,a0,-4
    store_x a1, 0(a0)                   /* mret value (pxCode parameter) onto the stack. */
100025d0:	c10c                	sw	a1,0(a0)
    ret
100025d2:	8082                	ret

100025d4 <xPortStartFirstTask>:
/*-----------------------------------------------------------*/

xPortStartFirstTask:
    load_x  sp, pxCurrentTCB            /* Load pxCurrentTCB. */
100025d4:	0001a117          	auipc	sp,0x1a
100025d8:	69412103          	lw	sp,1684(sp) # 1001cc68 <pxCurrentTCB>
    load_x  sp, 0( sp )                 /* Read sp from first TCB member. */
100025dc:	4102                	lw	sp,0(sp)

    load_x  x1, 0( sp ) /* Note for starting the scheduler the exception return address is used as the function return address. */
100025de:	4082                	lw	ra,0(sp)

    load_x  x5, 1 * portWORD_SIZE( sp ) /* Initial mstatus into x5 (t0). */
100025e0:	4292                	lw	t0,4(sp)
    addi    x5, x5, 0x08                /* Set MIE bit so the first task starts with interrupts enabled - required as returns with ret not eret. */
100025e2:	02a1                	addi	t0,t0,8
    csrw    mstatus, x5                 /* Interrupts enabled from here! */
100025e4:	30029073          	csrw	mstatus,t0

    portasmRESTORE_ADDITIONAL_REGISTERS /* Defined in freertos_risc_v_chip_specific_extensions.h to restore any registers unique to the RISC-V implementation. */

    load_x  x7,  5  * portWORD_SIZE( sp )   /* t2 */
100025e8:	43d2                	lw	t2,20(sp)
    load_x  x8,  6  * portWORD_SIZE( sp )   /* s0/fp */
100025ea:	4462                	lw	s0,24(sp)
    load_x  x9,  7  * portWORD_SIZE( sp )   /* s1 */
100025ec:	44f2                	lw	s1,28(sp)
    load_x  x10, 8  * portWORD_SIZE( sp )   /* a0 */
100025ee:	5502                	lw	a0,32(sp)
    load_x  x11, 9  * portWORD_SIZE( sp )   /* a1 */
100025f0:	5592                	lw	a1,36(sp)
    load_x  x12, 10 * portWORD_SIZE( sp )   /* a2 */
100025f2:	5622                	lw	a2,40(sp)
    load_x  x13, 11 * portWORD_SIZE( sp )   /* a3 */
100025f4:	56b2                	lw	a3,44(sp)
    load_x  x14, 12 * portWORD_SIZE( sp )   /* a4 */
100025f6:	5742                	lw	a4,48(sp)
    load_x  x15, 13 * portWORD_SIZE( sp )   /* a5 */
100025f8:	57d2                	lw	a5,52(sp)
#ifndef __riscv_32e
    load_x  x16, 14 * portWORD_SIZE( sp )   /* a6 */
100025fa:	5862                	lw	a6,56(sp)
    load_x  x17, 15 * portWORD_SIZE( sp )   /* a7 */
100025fc:	58f2                	lw	a7,60(sp)
    load_x  x18, 16 * portWORD_SIZE( sp )   /* s2 */
100025fe:	4906                	lw	s2,64(sp)
    load_x  x19, 17 * portWORD_SIZE( sp )   /* s3 */
10002600:	4996                	lw	s3,68(sp)
    load_x  x20, 18 * portWORD_SIZE( sp )   /* s4 */
10002602:	4a26                	lw	s4,72(sp)
    load_x  x21, 19 * portWORD_SIZE( sp )   /* s5 */
10002604:	4ab6                	lw	s5,76(sp)
    load_x  x22, 20 * portWORD_SIZE( sp )   /* s6 */
10002606:	4b46                	lw	s6,80(sp)
    load_x  x23, 21 * portWORD_SIZE( sp )   /* s7 */
10002608:	4bd6                	lw	s7,84(sp)
    load_x  x24, 22 * portWORD_SIZE( sp )   /* s8 */
1000260a:	4c66                	lw	s8,88(sp)
    load_x  x25, 23 * portWORD_SIZE( sp )   /* s9 */
1000260c:	4cf6                	lw	s9,92(sp)
    load_x  x26, 24 * portWORD_SIZE( sp )   /* s10 */
1000260e:	5d06                	lw	s10,96(sp)
    load_x  x27, 25 * portWORD_SIZE( sp )   /* s11 */
10002610:	5d96                	lw	s11,100(sp)
    load_x  x28, 26 * portWORD_SIZE( sp )   /* t3 */
10002612:	5e26                	lw	t3,104(sp)
    load_x  x29, 27 * portWORD_SIZE( sp )   /* t4 */
10002614:	5eb6                	lw	t4,108(sp)
    load_x  x30, 28 * portWORD_SIZE( sp )   /* t5 */
10002616:	5f46                	lw	t5,112(sp)
    load_x  x31, 29 * portWORD_SIZE( sp )   /* t6 */
10002618:	5fd6                	lw	t6,116(sp)
#endif

    load_x  x5, portCRITICAL_NESTING_OFFSET * portWORD_SIZE( sp )    /* Obtain xCriticalNesting value for this task from task's stack. */
1000261a:	52e6                	lw	t0,120(sp)
    load_x  x6, pxCriticalNesting           /* Load the address of xCriticalNesting into x6. */
1000261c:	0000b317          	auipc	t1,0xb
10002620:	98c32303          	lw	t1,-1652(t1) # 1000cfa8 <pxCriticalNesting>
    store_x x5, 0( x6 )                     /* Restore the critical nesting value for this task. */
10002624:	00532023          	sw	t0,0(t1)

    load_x  x5, 3 * portWORD_SIZE( sp )     /* Initial x5 (t0) value. */
10002628:	42b2                	lw	t0,12(sp)
    load_x  x6, 4 * portWORD_SIZE( sp )     /* Initial x6 (t1) value. */
1000262a:	4342                	lw	t1,16(sp)

    addi    sp, sp, portCONTEXT_SIZE
1000262c:	07c10113          	addi	sp,sp,124
    ret
10002630:	8082                	ret
/*-----------------------------------------------------------*/

freertos_risc_v_application_exception_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10002632:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10002636:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
1000263a:	300023f3          	csrr	t2,mstatus
    j .
1000263e:	a001                	j	1000263e <xPortStartFirstTask+0x6a>

10002640 <freertos_risc_v_application_interrupt_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_interrupt_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10002640:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10002644:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10002648:	300023f3          	csrr	t2,mstatus
    j .
1000264c:	a001                	j	1000264c <freertos_risc_v_application_interrupt_handler+0xc>

1000264e <freertos_risc_v_exception_handler>:
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_exception_handler
freertos_risc_v_exception_handler:
    portcontextSAVE_EXCEPTION_CONTEXT
1000264e:	f8410113          	addi	sp,sp,-124
10002652:	c406                	sw	ra,8(sp)
10002654:	c616                	sw	t0,12(sp)
10002656:	c81a                	sw	t1,16(sp)
10002658:	ca1e                	sw	t2,20(sp)
1000265a:	cc22                	sw	s0,24(sp)
1000265c:	ce26                	sw	s1,28(sp)
1000265e:	d02a                	sw	a0,32(sp)
10002660:	d22e                	sw	a1,36(sp)
10002662:	d432                	sw	a2,40(sp)
10002664:	d636                	sw	a3,44(sp)
10002666:	d83a                	sw	a4,48(sp)
10002668:	da3e                	sw	a5,52(sp)
1000266a:	dc42                	sw	a6,56(sp)
1000266c:	de46                	sw	a7,60(sp)
1000266e:	c0ca                	sw	s2,64(sp)
10002670:	c2ce                	sw	s3,68(sp)
10002672:	c4d2                	sw	s4,72(sp)
10002674:	c6d6                	sw	s5,76(sp)
10002676:	c8da                	sw	s6,80(sp)
10002678:	cade                	sw	s7,84(sp)
1000267a:	cce2                	sw	s8,88(sp)
1000267c:	cee6                	sw	s9,92(sp)
1000267e:	d0ea                	sw	s10,96(sp)
10002680:	d2ee                	sw	s11,100(sp)
10002682:	d4f2                	sw	t3,104(sp)
10002684:	d6f6                	sw	t4,108(sp)
10002686:	d8fa                	sw	t5,112(sp)
10002688:	dafe                	sw	t6,116(sp)
1000268a:	0000b297          	auipc	t0,0xb
1000268e:	91a2a283          	lw	t0,-1766(t0) # 1000cfa4 <xCriticalNesting>
10002692:	dc96                	sw	t0,120(sp)
10002694:	300022f3          	csrr	t0,mstatus
10002698:	c216                	sw	t0,4(sp)
1000269a:	0001a297          	auipc	t0,0x1a
1000269e:	5ce2a283          	lw	t0,1486(t0) # 1001cc68 <pxCurrentTCB>
100026a2:	0022a023          	sw	sp,0(t0)
100026a6:	34202573          	csrr	a0,mcause
100026aa:	341025f3          	csrr	a1,mepc
100026ae:	0591                	addi	a1,a1,4
100026b0:	c02e                	sw	a1,0(sp)
100026b2:	00007117          	auipc	sp,0x7
100026b6:	64612103          	lw	sp,1606(sp) # 10009cf8 <xISRStackTop>
    /* a0 now contains mcause. */
    li t0, 11                           /* 11 == environment call. */
100026ba:	42ad                	li	t0,11
    bne a0, t0, other_exception         /* Not an M environment call, so some other exception. */
100026bc:	06551763          	bne	a0,t0,1000272a <other_exception>
    call vTaskSwitchContext
100026c0:	4f4010ef          	jal	10003bb4 <vTaskSwitchContext>
    portcontextRESTORE_CONTEXT
100026c4:	0001a317          	auipc	t1,0x1a
100026c8:	5a432303          	lw	t1,1444(t1) # 1001cc68 <pxCurrentTCB>
100026cc:	00032103          	lw	sp,0(t1)
100026d0:	4282                	lw	t0,0(sp)
100026d2:	34129073          	csrw	mepc,t0
100026d6:	4292                	lw	t0,4(sp)
100026d8:	30029073          	csrw	mstatus,t0
100026dc:	52e6                	lw	t0,120(sp)
100026de:	0000b317          	auipc	t1,0xb
100026e2:	8ca32303          	lw	t1,-1846(t1) # 1000cfa8 <pxCriticalNesting>
100026e6:	00532023          	sw	t0,0(t1)
100026ea:	40a2                	lw	ra,8(sp)
100026ec:	42b2                	lw	t0,12(sp)
100026ee:	4342                	lw	t1,16(sp)
100026f0:	43d2                	lw	t2,20(sp)
100026f2:	4462                	lw	s0,24(sp)
100026f4:	44f2                	lw	s1,28(sp)
100026f6:	5502                	lw	a0,32(sp)
100026f8:	5592                	lw	a1,36(sp)
100026fa:	5622                	lw	a2,40(sp)
100026fc:	56b2                	lw	a3,44(sp)
100026fe:	5742                	lw	a4,48(sp)
10002700:	57d2                	lw	a5,52(sp)
10002702:	5862                	lw	a6,56(sp)
10002704:	58f2                	lw	a7,60(sp)
10002706:	4906                	lw	s2,64(sp)
10002708:	4996                	lw	s3,68(sp)
1000270a:	4a26                	lw	s4,72(sp)
1000270c:	4ab6                	lw	s5,76(sp)
1000270e:	4b46                	lw	s6,80(sp)
10002710:	4bd6                	lw	s7,84(sp)
10002712:	4c66                	lw	s8,88(sp)
10002714:	4cf6                	lw	s9,92(sp)
10002716:	5d06                	lw	s10,96(sp)
10002718:	5d96                	lw	s11,100(sp)
1000271a:	5e26                	lw	t3,104(sp)
1000271c:	5eb6                	lw	t4,108(sp)
1000271e:	5f46                	lw	t5,112(sp)
10002720:	5fd6                	lw	t6,116(sp)
10002722:	07c10113          	addi	sp,sp,124
10002726:	30200073          	mret

1000272a <other_exception>:

other_exception:
    call freertos_risc_v_application_exception_handler
1000272a:	9acff0ef          	jal	100018d6 <freertos_risc_v_application_exception_handler>
    portcontextRESTORE_CONTEXT
1000272e:	0001a317          	auipc	t1,0x1a
10002732:	53a32303          	lw	t1,1338(t1) # 1001cc68 <pxCurrentTCB>
10002736:	00032103          	lw	sp,0(t1)
1000273a:	4282                	lw	t0,0(sp)
1000273c:	34129073          	csrw	mepc,t0
10002740:	4292                	lw	t0,4(sp)
10002742:	30029073          	csrw	mstatus,t0
10002746:	52e6                	lw	t0,120(sp)
10002748:	0000b317          	auipc	t1,0xb
1000274c:	86032303          	lw	t1,-1952(t1) # 1000cfa8 <pxCriticalNesting>
10002750:	00532023          	sw	t0,0(t1)
10002754:	40a2                	lw	ra,8(sp)
10002756:	42b2                	lw	t0,12(sp)
10002758:	4342                	lw	t1,16(sp)
1000275a:	43d2                	lw	t2,20(sp)
1000275c:	4462                	lw	s0,24(sp)
1000275e:	44f2                	lw	s1,28(sp)
10002760:	5502                	lw	a0,32(sp)
10002762:	5592                	lw	a1,36(sp)
10002764:	5622                	lw	a2,40(sp)
10002766:	56b2                	lw	a3,44(sp)
10002768:	5742                	lw	a4,48(sp)
1000276a:	57d2                	lw	a5,52(sp)
1000276c:	5862                	lw	a6,56(sp)
1000276e:	58f2                	lw	a7,60(sp)
10002770:	4906                	lw	s2,64(sp)
10002772:	4996                	lw	s3,68(sp)
10002774:	4a26                	lw	s4,72(sp)
10002776:	4ab6                	lw	s5,76(sp)
10002778:	4b46                	lw	s6,80(sp)
1000277a:	4bd6                	lw	s7,84(sp)
1000277c:	4c66                	lw	s8,88(sp)
1000277e:	4cf6                	lw	s9,92(sp)
10002780:	5d06                	lw	s10,96(sp)
10002782:	5d96                	lw	s11,100(sp)
10002784:	5e26                	lw	t3,104(sp)
10002786:	5eb6                	lw	t4,108(sp)
10002788:	5f46                	lw	t5,112(sp)
1000278a:	5fd6                	lw	t6,116(sp)
1000278c:	07c10113          	addi	sp,sp,124
10002790:	30200073          	mret

10002794 <freertos_risc_v_mtimer_interrupt_handler>:
    portcontextRESTORE_CONTEXT
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_mtimer_interrupt_handler
freertos_risc_v_mtimer_interrupt_handler:
    portcontextSAVE_INTERRUPT_CONTEXT
10002794:	f8410113          	addi	sp,sp,-124
10002798:	c406                	sw	ra,8(sp)
1000279a:	c616                	sw	t0,12(sp)
1000279c:	c81a                	sw	t1,16(sp)
1000279e:	ca1e                	sw	t2,20(sp)
100027a0:	cc22                	sw	s0,24(sp)
100027a2:	ce26                	sw	s1,28(sp)
100027a4:	d02a                	sw	a0,32(sp)
100027a6:	d22e                	sw	a1,36(sp)
100027a8:	d432                	sw	a2,40(sp)
100027aa:	d636                	sw	a3,44(sp)
100027ac:	d83a                	sw	a4,48(sp)
100027ae:	da3e                	sw	a5,52(sp)
100027b0:	dc42                	sw	a6,56(sp)
100027b2:	de46                	sw	a7,60(sp)
100027b4:	c0ca                	sw	s2,64(sp)
100027b6:	c2ce                	sw	s3,68(sp)
100027b8:	c4d2                	sw	s4,72(sp)
100027ba:	c6d6                	sw	s5,76(sp)
100027bc:	c8da                	sw	s6,80(sp)
100027be:	cade                	sw	s7,84(sp)
100027c0:	cce2                	sw	s8,88(sp)
100027c2:	cee6                	sw	s9,92(sp)
100027c4:	d0ea                	sw	s10,96(sp)
100027c6:	d2ee                	sw	s11,100(sp)
100027c8:	d4f2                	sw	t3,104(sp)
100027ca:	d6f6                	sw	t4,108(sp)
100027cc:	d8fa                	sw	t5,112(sp)
100027ce:	dafe                	sw	t6,116(sp)
100027d0:	0000a297          	auipc	t0,0xa
100027d4:	7d42a283          	lw	t0,2004(t0) # 1000cfa4 <xCriticalNesting>
100027d8:	dc96                	sw	t0,120(sp)
100027da:	300022f3          	csrr	t0,mstatus
100027de:	c216                	sw	t0,4(sp)
100027e0:	0001a297          	auipc	t0,0x1a
100027e4:	4882a283          	lw	t0,1160(t0) # 1001cc68 <pxCurrentTCB>
100027e8:	0022a023          	sw	sp,0(t0)
100027ec:	34202573          	csrr	a0,mcause
100027f0:	341025f3          	csrr	a1,mepc
100027f4:	c02e                	sw	a1,0(sp)
100027f6:	00007117          	auipc	sp,0x7
100027fa:	50212103          	lw	sp,1282(sp) # 10009cf8 <xISRStackTop>
    portUPDATE_MTIMER_COMPARE_REGISTER
100027fe:	0001e517          	auipc	a0,0x1e
10002802:	61a52503          	lw	a0,1562(a0) # 10020e18 <pullMachineTimerCompareRegister>
10002806:	0000a597          	auipc	a1,0xa
1000280a:	79a5a583          	lw	a1,1946(a1) # 1000cfa0 <pullNextTime>
1000280e:	577d                	li	a4,-1
10002810:	4190                	lw	a2,0(a1)
10002812:	41d4                	lw	a3,4(a1)
10002814:	c118                	sw	a4,0(a0)
10002816:	c154                	sw	a3,4(a0)
10002818:	c110                	sw	a2,0(a0)
1000281a:	00007297          	auipc	t0,0x7
1000281e:	4e22a283          	lw	t0,1250(t0) # 10009cfc <uxTimerIncrementsForOneTick>
10002822:	00c28733          	add	a4,t0,a2
10002826:	00c73333          	sltu	t1,a4,a2
1000282a:	006683b3          	add	t2,a3,t1
1000282e:	c198                	sw	a4,0(a1)
10002830:	0075a223          	sw	t2,4(a1)
    call xTaskIncrementTick
10002834:	0a0010ef          	jal	100038d4 <xTaskIncrementTick>
    beqz a0, exit_without_context_switch    /* Don't switch context if incrementing tick didn't unblock a task. */
10002838:	c119                	beqz	a0,1000283e <exit_without_context_switch>
    call vTaskSwitchContext
1000283a:	37a010ef          	jal	10003bb4 <vTaskSwitchContext>

1000283e <exit_without_context_switch>:
exit_without_context_switch:
    portcontextRESTORE_CONTEXT
1000283e:	0001a317          	auipc	t1,0x1a
10002842:	42a32303          	lw	t1,1066(t1) # 1001cc68 <pxCurrentTCB>
10002846:	00032103          	lw	sp,0(t1)
1000284a:	4282                	lw	t0,0(sp)
1000284c:	34129073          	csrw	mepc,t0
10002850:	4292                	lw	t0,4(sp)
10002852:	30029073          	csrw	mstatus,t0
10002856:	52e6                	lw	t0,120(sp)
10002858:	0000a317          	auipc	t1,0xa
1000285c:	75032303          	lw	t1,1872(t1) # 1000cfa8 <pxCriticalNesting>
10002860:	00532023          	sw	t0,0(t1)
10002864:	40a2                	lw	ra,8(sp)
10002866:	42b2                	lw	t0,12(sp)
10002868:	4342                	lw	t1,16(sp)
1000286a:	43d2                	lw	t2,20(sp)
1000286c:	4462                	lw	s0,24(sp)
1000286e:	44f2                	lw	s1,28(sp)
10002870:	5502                	lw	a0,32(sp)
10002872:	5592                	lw	a1,36(sp)
10002874:	5622                	lw	a2,40(sp)
10002876:	56b2                	lw	a3,44(sp)
10002878:	5742                	lw	a4,48(sp)
1000287a:	57d2                	lw	a5,52(sp)
1000287c:	5862                	lw	a6,56(sp)
1000287e:	58f2                	lw	a7,60(sp)
10002880:	4906                	lw	s2,64(sp)
10002882:	4996                	lw	s3,68(sp)
10002884:	4a26                	lw	s4,72(sp)
10002886:	4ab6                	lw	s5,76(sp)
10002888:	4b46                	lw	s6,80(sp)
1000288a:	4bd6                	lw	s7,84(sp)
1000288c:	4c66                	lw	s8,88(sp)
1000288e:	4cf6                	lw	s9,92(sp)
10002890:	5d06                	lw	s10,96(sp)
10002892:	5d96                	lw	s11,100(sp)
10002894:	5e26                	lw	t3,104(sp)
10002896:	5eb6                	lw	t4,108(sp)
10002898:	5f46                	lw	t5,112(sp)
1000289a:	5fd6                	lw	t6,116(sp)
1000289c:	07c10113          	addi	sp,sp,124
100028a0:	30200073          	mret
	...

100028b0 <vector_table>:
.extern freertos_risc_v_mtimer_interrupt_handler
.section .text, "ax"
.option norvc
.align 4
vector_table:
	j pre_exception_handler //User software interrupt / Exception entry handler
100028b0:	836ff06f          	j	100018e6 <pre_exception_handler>
	j _start_trap   //Supervisor software interrupt
100028b4:	8cdfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100028b8:	8c9fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine software interrupt
100028bc:	8c5fd06f          	j	10000180 <_start_trap>
	j _start_trap   //User timer interrupt
100028c0:	8c1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor timer interrupt
100028c4:	8bdfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100028c8:	8b9fd06f          	j	10000180 <_start_trap>
	j freertos_risc_v_mtimer_interrupt_handler   //Machine timer interrupt
100028cc:	ec9ff06f          	j	10002794 <freertos_risc_v_mtimer_interrupt_handler>
	j _start_trap   //User external interrupt
100028d0:	8b1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor external interrupt
100028d4:	8adfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100028d8:	8a9fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine external interrupt
100028dc:	8a5fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100028e0:	8a1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100028e4:	89dfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100028e8:	899fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100028ec:	895fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Uncorrectable error in the register file - early indication
100028f0:	891fd06f          	j	10000180 <_start_trap>
    j _fcer_irq_handler //Fetch correctable error
100028f4:	0180006f          	j	1000290c <_fcer_irq_handler>
    j _lcer_irq_handler //Load correctable error
100028f8:	02c0006f          	j	10002924 <_lcer_irq_handler>
    j _start_trap   //NMI - Fetch uncorrectable error
100028fc:	885fd06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Load uncorrectable error
10002900:	881fd06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Register-file uncorrectable error during execution
10002904:	87dfd06f          	j	10000180 <_start_trap>

10002908 <_exc_handler>:

_exc_handler:
    tail abort
10002908:	95bfd06f          	j	10000262 <abort>

1000290c <_fcer_irq_handler>:

_fcer_irq_handler:
    csrw mscratch, a0   //save context of a0
1000290c:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10002910:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
10002914:	fc002573          	csrr	a0,0xfc0
    /* It is not detectable whether the error is on lower or upper 16-bits of unaligned RVI
       For the sake of simplicity, we always correct also the following aligned address */
    lw a1, 0x4(a0)      //load value with correctable error - the error is corrected during loading
10002918:	00452583          	lw	a1,4(a0)
    sw a1, 0x4(a0)      //store corrected value
1000291c:	00b52223          	sw	a1,4(a0)
    j _cer_irq_finish   //finish the correction
10002920:	0100006f          	j	10002930 <_cer_irq_finish>

10002924 <_lcer_irq_handler>:

_lcer_irq_handler:
    csrw mscratch, a0   //save context of a0
10002924:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10002928:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
1000292c:	fc002573          	csrr	a0,0xfc0

10002930 <_cer_irq_finish>:
_cer_irq_finish:
    lw a1, 0x0(a0)      //load value with correctable error - the error is corrected during loading
10002930:	00052583          	lw	a1,0(a0)
    sw a1, 0x0(a0)      //store corrected value
10002934:	00b52023          	sw	a1,0(a0)
    /* Since the maddrerr CSR holds the address value for both, fetch and load, it is required to clear 
       both interrupt sources. The maddrerr is not rewritten if one of the interrupt is already pending. */
    li a0, 3            
10002938:	00300513          	li	a0,3
	slli a0, a0, 13
1000293c:	00d51513          	slli	a0,a0,0xd
    csrc mip, a0        //clear interrupts
10002940:	34453073          	csrc	mip,a0
    csrr a0, mscratch   //restore context of a0
10002944:	34002573          	csrr	a0,mscratch
    csrr a1, mcause     //restore context of a1
10002948:	342025f3          	csrr	a1,mcause
    mret                //return to execute the corrected instruction 
1000294c:	30200073          	mret

10002950 <puts>:
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

ssize_t puts(char *char_ptr, size_t len)
{
10002950:	7179                	addi	sp,sp,-48
10002952:	d606                	sw	ra,44(sp)
10002954:	d422                	sw	s0,40(sp)
10002956:	1800                	addi	s0,sp,48
10002958:	fca42e23          	sw	a0,-36(s0)
1000295c:	fcb42c23          	sw	a1,-40(s0)
    const char *end_ptr = char_ptr + len;
10002960:	fdc42703          	lw	a4,-36(s0)
10002964:	fd842783          	lw	a5,-40(s0)
10002968:	97ba                	add	a5,a5,a4
1000296a:	fef42623          	sw	a5,-20(s0)
    while (char_ptr != end_ptr)
1000296e:	a829                	j	10002988 <.L2>

10002970 <.L3>:
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
10002970:	fdc42783          	lw	a5,-36(s0)
10002974:	0007c703          	lbu	a4,0(a5)
10002978:	800007b7          	lui	a5,0x80000
1000297c:	c398                	sw	a4,0(a5)
        char_ptr++;
1000297e:	fdc42783          	lw	a5,-36(s0)
10002982:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ff00001>
10002984:	fcf42e23          	sw	a5,-36(s0)

10002988 <.L2>:
    while (char_ptr != end_ptr)
10002988:	fdc42703          	lw	a4,-36(s0)
1000298c:	fec42783          	lw	a5,-20(s0)
10002990:	fef710e3          	bne	a4,a5,10002970 <.L3>
    }
    return len;
10002994:	fd842783          	lw	a5,-40(s0)
}
10002998:	853e                	mv	a0,a5
1000299a:	50b2                	lw	ra,44(sp)
1000299c:	5422                	lw	s0,40(sp)
1000299e:	6145                	addi	sp,sp,48
100029a0:	8082                	ret

100029a2 <get_cycles>:
    *_t = (uint64_t)tmp1 << 32 | (uint64_t)tmp2;

uint64_t cycles;

uint64_t get_cycles()
{
100029a2:	1101                	addi	sp,sp,-32
100029a4:	ce06                	sw	ra,28(sp)
100029a6:	cc22                	sw	s0,24(sp)
100029a8:	1000                	addi	s0,sp,32

100029aa <.L6>:
    GETMYTIME(&cycles);
100029aa:	b8002ef3          	csrr	t4,mcycleh
100029ae:	b0002e73          	csrr	t3,mcycle
100029b2:	b8002373          	csrr	t1,mcycleh
100029b6:	ffd42623          	sw	t4,-20(s0)
100029ba:	ffc42423          	sw	t3,-24(s0)
100029be:	fe642223          	sw	t1,-28(s0)
100029c2:	fec42e03          	lw	t3,-20(s0)
100029c6:	fe442303          	lw	t1,-28(s0)
100029ca:	fe6e10e3          	bne	t3,t1,100029aa <.L6>
100029ce:	fec42303          	lw	t1,-20(s0)
100029d2:	881a                	mv	a6,t1
100029d4:	4881                	li	a7,0
100029d6:	00081793          	slli	a5,a6,0x0
100029da:	4701                	li	a4,0
100029dc:	fe842803          	lw	a6,-24(s0)
100029e0:	8642                	mv	a2,a6
100029e2:	4681                	li	a3,0
100029e4:	00c76533          	or	a0,a4,a2
100029e8:	00d7e5b3          	or	a1,a5,a3
100029ec:	1000d7b7          	lui	a5,0x1000d
100029f0:	04a7a823          	sw	a0,80(a5) # 1000d050 <cycles>
100029f4:	04b7aa23          	sw	a1,84(a5)
    return cycles;
100029f8:	1000d7b7          	lui	a5,0x1000d
100029fc:	0507a703          	lw	a4,80(a5) # 1000d050 <cycles>
10002a00:	0547a783          	lw	a5,84(a5)
}
10002a04:	853a                	mv	a0,a4
10002a06:	85be                	mv	a1,a5
10002a08:	40f2                	lw	ra,28(sp)
10002a0a:	4462                	lw	s0,24(sp)
10002a0c:	6105                	addi	sp,sp,32
10002a0e:	8082                	ret

10002a10 <_exit>:

void _exit(int exit_status)
{
10002a10:	1101                	addi	sp,sp,-32
10002a12:	ce06                	sw	ra,28(sp)
10002a14:	cc22                	sw	s0,24(sp)
10002a16:	1000                	addi	s0,sp,32
10002a18:	fea42623          	sw	a0,-20(s0)
    *(volatile int *)EXIT_REG = exit_status;
10002a1c:	800007b7          	lui	a5,0x80000
10002a20:	0791                	addi	a5,a5,4 # 80000004 <__sstack+0x6ff00004>
10002a22:	fec42703          	lw	a4,-20(s0)
10002a26:	c398                	sw	a4,0(a5)
}
10002a28:	0001                	nop
10002a2a:	40f2                	lw	ra,28(sp)
10002a2c:	4462                	lw	s0,24(sp)
10002a2e:	6105                	addi	sp,sp,32
10002a30:	8082                	ret

10002a32 <pvPortMalloc>:
PRIVILEGED_DATA static size_t xNumberOfSuccessfulFrees = ( size_t ) 0U;

/*-----------------------------------------------------------*/

void * pvPortMalloc( size_t xWantedSize )
{
10002a32:	7139                	addi	sp,sp,-64
10002a34:	de06                	sw	ra,60(sp)
10002a36:	dc22                	sw	s0,56(sp)
10002a38:	0080                	addi	s0,sp,64
10002a3a:	fca42623          	sw	a0,-52(s0)
    BlockLink_t * pxBlock;
    BlockLink_t * pxPreviousBlock;
    BlockLink_t * pxNewBlockLink;
    void * pvReturn = NULL;
10002a3e:	fe042223          	sw	zero,-28(s0)
    size_t xAdditionalRequiredSize;
    size_t xAllocatedBlockSize = 0;
10002a42:	fe042023          	sw	zero,-32(s0)

    if( xWantedSize > 0 )
10002a46:	fcc42783          	lw	a5,-52(s0)
10002a4a:	cfb9                	beqz	a5,10002aa8 <.L2>
    {
        /* The wanted size must be increased so it can contain a BlockLink_t
         * structure in addition to the requested amount of bytes. */
        if( heapADD_WILL_OVERFLOW( xWantedSize, xHeapStructSize ) == 0 )
10002a4c:	47c1                	li	a5,16
10002a4e:	fff7c793          	not	a5,a5
10002a52:	fcc42703          	lw	a4,-52(s0)
10002a56:	04e7e763          	bltu	a5,a4,10002aa4 <.L3>
        {
            xWantedSize += xHeapStructSize;
10002a5a:	47c1                	li	a5,16
10002a5c:	fcc42703          	lw	a4,-52(s0)
10002a60:	97ba                	add	a5,a5,a4
10002a62:	fcf42623          	sw	a5,-52(s0)

            /* Ensure that blocks are always aligned to the required number
             * of bytes. */
            if( ( xWantedSize & portBYTE_ALIGNMENT_MASK ) != 0x00 )
10002a66:	fcc42783          	lw	a5,-52(s0)
10002a6a:	8bbd                	andi	a5,a5,15
10002a6c:	cf95                	beqz	a5,10002aa8 <.L2>
            {
                /* Byte alignment required. */
                xAdditionalRequiredSize = portBYTE_ALIGNMENT - ( xWantedSize & portBYTE_ALIGNMENT_MASK );
10002a6e:	fcc42783          	lw	a5,-52(s0)
10002a72:	8bbd                	andi	a5,a5,15
10002a74:	4741                	li	a4,16
10002a76:	40f707b3          	sub	a5,a4,a5
10002a7a:	fcf42e23          	sw	a5,-36(s0)

                if( heapADD_WILL_OVERFLOW( xWantedSize, xAdditionalRequiredSize ) == 0 )
10002a7e:	fdc42783          	lw	a5,-36(s0)
10002a82:	fff7c793          	not	a5,a5
10002a86:	fcc42703          	lw	a4,-52(s0)
10002a8a:	00e7ea63          	bltu	a5,a4,10002a9e <.L4>
                {
                    xWantedSize += xAdditionalRequiredSize;
10002a8e:	fcc42703          	lw	a4,-52(s0)
10002a92:	fdc42783          	lw	a5,-36(s0)
10002a96:	97ba                	add	a5,a5,a4
10002a98:	fcf42623          	sw	a5,-52(s0)
10002a9c:	a031                	j	10002aa8 <.L2>

10002a9e <.L4>:
                }
                else
                {
                    xWantedSize = 0;
10002a9e:	fc042623          	sw	zero,-52(s0)
10002aa2:	a019                	j	10002aa8 <.L2>

10002aa4 <.L3>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        else
        {
            xWantedSize = 0;
10002aa4:	fc042623          	sw	zero,-52(s0)

10002aa8 <.L2>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    vTaskSuspendAll();
10002aa8:	329000ef          	jal	100035d0 <vTaskSuspendAll>
    {
        /* If this is the first call to malloc then the heap will require
         * initialisation to setup the list of free blocks. */
        if( pxEnd == NULL )
10002aac:	1001d7b7          	lui	a5,0x1001d
10002ab0:	c547a783          	lw	a5,-940(a5) # 1001cc54 <pxEnd>
10002ab4:	e391                	bnez	a5,10002ab8 <.L5>
        {
            prvHeapInit();
10002ab6:	2c01                	jal	10002cc6 <prvHeapInit>

10002ab8 <.L5>:

        /* Check the block size we are trying to allocate is not so large that the
         * top bit is set.  The top bit of the block size member of the BlockLink_t
         * structure is used to determine who owns the block - the application or
         * the kernel, so it must be free. */
        if( heapBLOCK_SIZE_IS_VALID( xWantedSize ) != 0 )
10002ab8:	fcc42783          	lw	a5,-52(s0)
10002abc:	1407c963          	bltz	a5,10002c0e <.L6>
        {
            if( ( xWantedSize > 0 ) && ( xWantedSize <= xFreeBytesRemaining ) )
10002ac0:	fcc42783          	lw	a5,-52(s0)
10002ac4:	14078563          	beqz	a5,10002c0e <.L6>
10002ac8:	1001d7b7          	lui	a5,0x1001d
10002acc:	c587a783          	lw	a5,-936(a5) # 1001cc58 <xFreeBytesRemaining>
10002ad0:	fcc42703          	lw	a4,-52(s0)
10002ad4:	12e7ed63          	bltu	a5,a4,10002c0e <.L6>
            {
                /* Traverse the list from the start (lowest address) block until
                 * one of adequate size is found. */
                pxPreviousBlock = &xStart;
10002ad8:	1001d7b7          	lui	a5,0x1001d
10002adc:	c4c78793          	addi	a5,a5,-948 # 1001cc4c <xStart>
10002ae0:	fef42423          	sw	a5,-24(s0)
                pxBlock = heapPROTECT_BLOCK_POINTER( xStart.pxNextFreeBlock );
10002ae4:	1001d7b7          	lui	a5,0x1001d
10002ae8:	c4c78793          	addi	a5,a5,-948 # 1001cc4c <xStart>
10002aec:	439c                	lw	a5,0(a5)
10002aee:	fef42623          	sw	a5,-20(s0)
                heapVALIDATE_BLOCK_POINTER( pxBlock );

                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10002af2:	a811                	j	10002b06 <.L7>

10002af4 <.L9>:
                {
                    pxPreviousBlock = pxBlock;
10002af4:	fec42783          	lw	a5,-20(s0)
10002af8:	fef42423          	sw	a5,-24(s0)
                    pxBlock = heapPROTECT_BLOCK_POINTER( pxBlock->pxNextFreeBlock );
10002afc:	fec42783          	lw	a5,-20(s0)
10002b00:	439c                	lw	a5,0(a5)
10002b02:	fef42623          	sw	a5,-20(s0)

10002b06 <.L7>:
                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10002b06:	fec42783          	lw	a5,-20(s0)
10002b0a:	43dc                	lw	a5,4(a5)
10002b0c:	fcc42703          	lw	a4,-52(s0)
10002b10:	00e7f663          	bgeu	a5,a4,10002b1c <.L8>
10002b14:	fec42783          	lw	a5,-20(s0)
10002b18:	439c                	lw	a5,0(a5)
10002b1a:	ffe9                	bnez	a5,10002af4 <.L9>

10002b1c <.L8>:
                    heapVALIDATE_BLOCK_POINTER( pxBlock );
                }

                /* If the end marker was reached then a block of adequate size
                 * was not found. */
                if( pxBlock != pxEnd )
10002b1c:	1001d7b7          	lui	a5,0x1001d
10002b20:	c547a783          	lw	a5,-940(a5) # 1001cc54 <pxEnd>
10002b24:	fec42703          	lw	a4,-20(s0)
10002b28:	0ef70363          	beq	a4,a5,10002c0e <.L6>
                {
                    /* Return the memory space pointed to - jumping over the
                     * BlockLink_t structure at its start. */
                    pvReturn = ( void * ) ( ( ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxPreviousBlock->pxNextFreeBlock ) ) + xHeapStructSize );
10002b2c:	fe842783          	lw	a5,-24(s0)
10002b30:	4398                	lw	a4,0(a5)
10002b32:	47c1                	li	a5,16
10002b34:	97ba                	add	a5,a5,a4
10002b36:	fef42223          	sw	a5,-28(s0)
                    heapVALIDATE_BLOCK_POINTER( pvReturn );

                    /* This block is being returned for use so must be taken out
                     * of the list of free blocks. */
                    pxPreviousBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
10002b3a:	fec42783          	lw	a5,-20(s0)
10002b3e:	4398                	lw	a4,0(a5)
10002b40:	fe842783          	lw	a5,-24(s0)
10002b44:	c398                	sw	a4,0(a5)

                    /* If the block is larger than required it can be split into
                     * two. */
                    configASSERT( heapSUBTRACT_WILL_UNDERFLOW( pxBlock->xBlockSize, xWantedSize ) == 0 );

                    if( ( pxBlock->xBlockSize - xWantedSize ) > heapMINIMUM_BLOCK_SIZE )
10002b46:	fec42783          	lw	a5,-20(s0)
10002b4a:	43d8                	lw	a4,4(a5)
10002b4c:	fcc42783          	lw	a5,-52(s0)
10002b50:	8f1d                	sub	a4,a4,a5
10002b52:	47c1                	li	a5,16
10002b54:	0786                	slli	a5,a5,0x1
10002b56:	04e7f263          	bgeu	a5,a4,10002b9a <.L10>
                    {
                        /* This block is to be split into two.  Create a new
                         * block following the number of bytes requested. The void
                         * cast is used to prevent byte alignment warnings from the
                         * compiler. */
                        pxNewBlockLink = ( void * ) ( ( ( uint8_t * ) pxBlock ) + xWantedSize );
10002b5a:	fec42703          	lw	a4,-20(s0)
10002b5e:	fcc42783          	lw	a5,-52(s0)
10002b62:	97ba                	add	a5,a5,a4
10002b64:	fcf42c23          	sw	a5,-40(s0)
                        configASSERT( ( ( ( size_t ) pxNewBlockLink ) & portBYTE_ALIGNMENT_MASK ) == 0 );

                        /* Calculate the sizes of two blocks split from the
                         * single block. */
                        pxNewBlockLink->xBlockSize = pxBlock->xBlockSize - xWantedSize;
10002b68:	fec42783          	lw	a5,-20(s0)
10002b6c:	43d8                	lw	a4,4(a5)
10002b6e:	fcc42783          	lw	a5,-52(s0)
10002b72:	8f1d                	sub	a4,a4,a5
10002b74:	fd842783          	lw	a5,-40(s0)
10002b78:	c3d8                	sw	a4,4(a5)
                        pxBlock->xBlockSize = xWantedSize;
10002b7a:	fec42783          	lw	a5,-20(s0)
10002b7e:	fcc42703          	lw	a4,-52(s0)
10002b82:	c3d8                	sw	a4,4(a5)

                        /* Insert the new block into the list of free blocks. */
                        pxNewBlockLink->pxNextFreeBlock = pxPreviousBlock->pxNextFreeBlock;
10002b84:	fe842783          	lw	a5,-24(s0)
10002b88:	4398                	lw	a4,0(a5)
10002b8a:	fd842783          	lw	a5,-40(s0)
10002b8e:	c398                	sw	a4,0(a5)
                        pxPreviousBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxNewBlockLink );
10002b90:	fe842783          	lw	a5,-24(s0)
10002b94:	fd842703          	lw	a4,-40(s0)
10002b98:	c398                	sw	a4,0(a5)

10002b9a <.L10>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xFreeBytesRemaining -= pxBlock->xBlockSize;
10002b9a:	1001d7b7          	lui	a5,0x1001d
10002b9e:	c587a703          	lw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>
10002ba2:	fec42783          	lw	a5,-20(s0)
10002ba6:	43dc                	lw	a5,4(a5)
10002ba8:	8f1d                	sub	a4,a4,a5
10002baa:	1001d7b7          	lui	a5,0x1001d
10002bae:	c4e7ac23          	sw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>

                    if( xFreeBytesRemaining < xMinimumEverFreeBytesRemaining )
10002bb2:	1001d7b7          	lui	a5,0x1001d
10002bb6:	c587a703          	lw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>
10002bba:	1001d7b7          	lui	a5,0x1001d
10002bbe:	c5c7a783          	lw	a5,-932(a5) # 1001cc5c <xMinimumEverFreeBytesRemaining>
10002bc2:	00f77a63          	bgeu	a4,a5,10002bd6 <.L11>
                    {
                        xMinimumEverFreeBytesRemaining = xFreeBytesRemaining;
10002bc6:	1001d7b7          	lui	a5,0x1001d
10002bca:	c587a703          	lw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>
10002bce:	1001d7b7          	lui	a5,0x1001d
10002bd2:	c4e7ae23          	sw	a4,-932(a5) # 1001cc5c <xMinimumEverFreeBytesRemaining>

10002bd6 <.L11>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xAllocatedBlockSize = pxBlock->xBlockSize;
10002bd6:	fec42783          	lw	a5,-20(s0)
10002bda:	43dc                	lw	a5,4(a5)
10002bdc:	fef42023          	sw	a5,-32(s0)

                    /* The block is being returned - it is allocated and owned
                     * by the application and has no "next" block. */
                    heapALLOCATE_BLOCK( pxBlock );
10002be0:	fec42783          	lw	a5,-20(s0)
10002be4:	43d8                	lw	a4,4(a5)
10002be6:	800007b7          	lui	a5,0x80000
10002bea:	8f5d                	or	a4,a4,a5
10002bec:	fec42783          	lw	a5,-20(s0)
10002bf0:	c3d8                	sw	a4,4(a5)
                    pxBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10002bf2:	fec42783          	lw	a5,-20(s0)
10002bf6:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ff00000>
                    xNumberOfSuccessfulAllocations++;
10002bfa:	1001d7b7          	lui	a5,0x1001d
10002bfe:	c607a783          	lw	a5,-928(a5) # 1001cc60 <xNumberOfSuccessfulAllocations>
10002c02:	00178713          	addi	a4,a5,1
10002c06:	1001d7b7          	lui	a5,0x1001d
10002c0a:	c6e7a023          	sw	a4,-928(a5) # 1001cc60 <xNumberOfSuccessfulAllocations>

10002c0e <.L6>:
        traceMALLOC( pvReturn, xAllocatedBlockSize );

        /* Prevent compiler warnings when trace macros are not used. */
        ( void ) xAllocatedBlockSize;
    }
    ( void ) xTaskResumeAll();
10002c0e:	1e9000ef          	jal	100035f6 <xTaskResumeAll>

    #if ( configUSE_MALLOC_FAILED_HOOK == 1 )
    {
        if( pvReturn == NULL )
10002c12:	fe442783          	lw	a5,-28(s0)
10002c16:	e399                	bnez	a5,10002c1c <.L12>
        {
            vApplicationMallocFailedHook();
10002c18:	915fd0ef          	jal	1000052c <vApplicationMallocFailedHook>

10002c1c <.L12>:
        }
    }
    #endif /* if ( configUSE_MALLOC_FAILED_HOOK == 1 ) */

    configASSERT( ( ( ( size_t ) pvReturn ) & ( size_t ) portBYTE_ALIGNMENT_MASK ) == 0 );
    return pvReturn;
10002c1c:	fe442783          	lw	a5,-28(s0)
}
10002c20:	853e                	mv	a0,a5
10002c22:	50f2                	lw	ra,60(sp)
10002c24:	5462                	lw	s0,56(sp)
10002c26:	6121                	addi	sp,sp,64
10002c28:	8082                	ret

10002c2a <vPortFree>:
/*-----------------------------------------------------------*/

void vPortFree( void * pv )
{
10002c2a:	7179                	addi	sp,sp,-48
10002c2c:	d606                	sw	ra,44(sp)
10002c2e:	d422                	sw	s0,40(sp)
10002c30:	1800                	addi	s0,sp,48
10002c32:	fca42e23          	sw	a0,-36(s0)
    uint8_t * puc = ( uint8_t * ) pv;
10002c36:	fdc42783          	lw	a5,-36(s0)
10002c3a:	fef42623          	sw	a5,-20(s0)
    BlockLink_t * pxLink;

    if( pv != NULL )
10002c3e:	fdc42783          	lw	a5,-36(s0)
10002c42:	cfad                	beqz	a5,10002cbc <.L16>
    {
        /* The memory being freed will have an BlockLink_t structure immediately
         * before it. */
        puc -= xHeapStructSize;
10002c44:	47c1                	li	a5,16
10002c46:	40f007b3          	neg	a5,a5
10002c4a:	fec42703          	lw	a4,-20(s0)
10002c4e:	97ba                	add	a5,a5,a4
10002c50:	fef42623          	sw	a5,-20(s0)

        /* This casting is to keep the compiler from issuing warnings. */
        pxLink = ( void * ) puc;
10002c54:	fec42783          	lw	a5,-20(s0)
10002c58:	fef42423          	sw	a5,-24(s0)

        heapVALIDATE_BLOCK_POINTER( pxLink );
        configASSERT( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 );
        configASSERT( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) );

        if( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 )
10002c5c:	fe842783          	lw	a5,-24(s0)
10002c60:	43dc                	lw	a5,4(a5)
10002c62:	0407dd63          	bgez	a5,10002cbc <.L16>
        {
            if( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) )
10002c66:	fe842783          	lw	a5,-24(s0)
10002c6a:	439c                	lw	a5,0(a5)
10002c6c:	eba1                	bnez	a5,10002cbc <.L16>
            {
                /* The block is being returned to the heap - it is no longer
                 * allocated. */
                heapFREE_BLOCK( pxLink );
10002c6e:	fe842783          	lw	a5,-24(s0)
10002c72:	43d8                	lw	a4,4(a5)
10002c74:	800007b7          	lui	a5,0x80000
10002c78:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6fefffff>
10002c7a:	8f7d                	and	a4,a4,a5
10002c7c:	fe842783          	lw	a5,-24(s0)
10002c80:	c3d8                	sw	a4,4(a5)
                        ( void ) memset( puc + xHeapStructSize, 0, pxLink->xBlockSize - xHeapStructSize );
                    }
                }
                #endif

                vTaskSuspendAll();
10002c82:	14f000ef          	jal	100035d0 <vTaskSuspendAll>
                {
                    /* Add this block to the list of free blocks. */
                    xFreeBytesRemaining += pxLink->xBlockSize;
10002c86:	fe842783          	lw	a5,-24(s0)
10002c8a:	43d8                	lw	a4,4(a5)
10002c8c:	1001d7b7          	lui	a5,0x1001d
10002c90:	c587a783          	lw	a5,-936(a5) # 1001cc58 <xFreeBytesRemaining>
10002c94:	973e                	add	a4,a4,a5
10002c96:	1001d7b7          	lui	a5,0x1001d
10002c9a:	c4e7ac23          	sw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>
                    traceFREE( pv, pxLink->xBlockSize );
                    prvInsertBlockIntoFreeList( ( ( BlockLink_t * ) pxLink ) );
10002c9e:	fe842503          	lw	a0,-24(s0)
10002ca2:	221d                	jal	10002dc8 <prvInsertBlockIntoFreeList>
                    xNumberOfSuccessfulFrees++;
10002ca4:	1001d7b7          	lui	a5,0x1001d
10002ca8:	c647a783          	lw	a5,-924(a5) # 1001cc64 <xNumberOfSuccessfulFrees>
10002cac:	00178713          	addi	a4,a5,1
10002cb0:	1001d7b7          	lui	a5,0x1001d
10002cb4:	c6e7a223          	sw	a4,-924(a5) # 1001cc64 <xNumberOfSuccessfulFrees>
                }
                ( void ) xTaskResumeAll();
10002cb8:	13f000ef          	jal	100035f6 <xTaskResumeAll>

10002cbc <.L16>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
}
10002cbc:	0001                	nop
10002cbe:	50b2                	lw	ra,44(sp)
10002cc0:	5422                	lw	s0,40(sp)
10002cc2:	6145                	addi	sp,sp,48
10002cc4:	8082                	ret

10002cc6 <prvHeapInit>:
    return pv;
}
/*-----------------------------------------------------------*/

static void prvHeapInit( void ) /* PRIVILEGED_FUNCTION */
{
10002cc6:	1101                	addi	sp,sp,-32
10002cc8:	ce06                	sw	ra,28(sp)
10002cca:	cc22                	sw	s0,24(sp)
10002ccc:	1000                	addi	s0,sp,32
    BlockLink_t * pxFirstFreeBlock;
    portPOINTER_SIZE_TYPE uxStartAddress, uxEndAddress;
    size_t xTotalHeapSize = configTOTAL_HEAP_SIZE;
10002cce:	67c1                	lui	a5,0x10
10002cd0:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Ldebug_info0+0x965>
10002cd4:	fef42423          	sw	a5,-24(s0)

    /* Ensure the heap starts on a correctly aligned boundary. */
    uxStartAddress = ( portPOINTER_SIZE_TYPE ) ucHeap;
10002cd8:	1000d7b7          	lui	a5,0x1000d
10002cdc:	05878793          	addi	a5,a5,88 # 1000d058 <ucHeap>
10002ce0:	fef42623          	sw	a5,-20(s0)

    if( ( uxStartAddress & portBYTE_ALIGNMENT_MASK ) != 0 )
10002ce4:	fec42783          	lw	a5,-20(s0)
10002ce8:	8bbd                	andi	a5,a5,15
10002cea:	c79d                	beqz	a5,10002d18 <.L29>
    {
        uxStartAddress += ( portBYTE_ALIGNMENT - 1 );
10002cec:	fec42783          	lw	a5,-20(s0)
10002cf0:	07bd                	addi	a5,a5,15
10002cf2:	fef42623          	sw	a5,-20(s0)
        uxStartAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10002cf6:	fec42783          	lw	a5,-20(s0)
10002cfa:	9bc1                	andi	a5,a5,-16
10002cfc:	fef42623          	sw	a5,-20(s0)
        xTotalHeapSize -= ( size_t ) ( uxStartAddress - ( portPOINTER_SIZE_TYPE ) ucHeap );
10002d00:	fe842703          	lw	a4,-24(s0)
10002d04:	fec42783          	lw	a5,-20(s0)
10002d08:	8f1d                	sub	a4,a4,a5
10002d0a:	1000d7b7          	lui	a5,0x1000d
10002d0e:	05878793          	addi	a5,a5,88 # 1000d058 <ucHeap>
10002d12:	97ba                	add	a5,a5,a4
10002d14:	fef42423          	sw	a5,-24(s0)

10002d18 <.L29>:
    }
    #endif

    /* xStart is used to hold a pointer to the first item in the list of free
     * blocks.  The void cast is used to prevent compiler warnings. */
    xStart.pxNextFreeBlock = ( void * ) heapPROTECT_BLOCK_POINTER( uxStartAddress );
10002d18:	fec42703          	lw	a4,-20(s0)
10002d1c:	1001d7b7          	lui	a5,0x1001d
10002d20:	c4c78793          	addi	a5,a5,-948 # 1001cc4c <xStart>
10002d24:	c398                	sw	a4,0(a5)
    xStart.xBlockSize = ( size_t ) 0;
10002d26:	1001d7b7          	lui	a5,0x1001d
10002d2a:	c4c78793          	addi	a5,a5,-948 # 1001cc4c <xStart>
10002d2e:	0007a223          	sw	zero,4(a5)

    /* pxEnd is used to mark the end of the list of free blocks and is inserted
     * at the end of the heap space. */
    uxEndAddress = uxStartAddress + ( portPOINTER_SIZE_TYPE ) xTotalHeapSize;
10002d32:	fec42703          	lw	a4,-20(s0)
10002d36:	fe842783          	lw	a5,-24(s0)
10002d3a:	97ba                	add	a5,a5,a4
10002d3c:	fef42223          	sw	a5,-28(s0)
    uxEndAddress -= ( portPOINTER_SIZE_TYPE ) xHeapStructSize;
10002d40:	47c1                	li	a5,16
10002d42:	fe442703          	lw	a4,-28(s0)
10002d46:	40f707b3          	sub	a5,a4,a5
10002d4a:	fef42223          	sw	a5,-28(s0)
    uxEndAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10002d4e:	fe442783          	lw	a5,-28(s0)
10002d52:	9bc1                	andi	a5,a5,-16
10002d54:	fef42223          	sw	a5,-28(s0)
    pxEnd = ( BlockLink_t * ) uxEndAddress;
10002d58:	fe442703          	lw	a4,-28(s0)
10002d5c:	1001d7b7          	lui	a5,0x1001d
10002d60:	c4e7aa23          	sw	a4,-940(a5) # 1001cc54 <pxEnd>
    pxEnd->xBlockSize = 0;
10002d64:	1001d7b7          	lui	a5,0x1001d
10002d68:	c547a783          	lw	a5,-940(a5) # 1001cc54 <pxEnd>
10002d6c:	0007a223          	sw	zero,4(a5)
    pxEnd->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10002d70:	1001d7b7          	lui	a5,0x1001d
10002d74:	c547a783          	lw	a5,-940(a5) # 1001cc54 <pxEnd>
10002d78:	0007a023          	sw	zero,0(a5)

    /* To start with there is a single free block that is sized to take up the
     * entire heap space, minus the space taken by pxEnd. */
    pxFirstFreeBlock = ( BlockLink_t * ) uxStartAddress;
10002d7c:	fec42783          	lw	a5,-20(s0)
10002d80:	fef42023          	sw	a5,-32(s0)
    pxFirstFreeBlock->xBlockSize = ( size_t ) ( uxEndAddress - ( portPOINTER_SIZE_TYPE ) pxFirstFreeBlock );
10002d84:	fe042783          	lw	a5,-32(s0)
10002d88:	fe442703          	lw	a4,-28(s0)
10002d8c:	8f1d                	sub	a4,a4,a5
10002d8e:	fe042783          	lw	a5,-32(s0)
10002d92:	c3d8                	sw	a4,4(a5)
    pxFirstFreeBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002d94:	1001d7b7          	lui	a5,0x1001d
10002d98:	c547a703          	lw	a4,-940(a5) # 1001cc54 <pxEnd>
10002d9c:	fe042783          	lw	a5,-32(s0)
10002da0:	c398                	sw	a4,0(a5)

    /* Only one block exists - and it covers the entire usable heap space. */
    xMinimumEverFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10002da2:	fe042783          	lw	a5,-32(s0)
10002da6:	43d8                	lw	a4,4(a5)
10002da8:	1001d7b7          	lui	a5,0x1001d
10002dac:	c4e7ae23          	sw	a4,-932(a5) # 1001cc5c <xMinimumEverFreeBytesRemaining>
    xFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10002db0:	fe042783          	lw	a5,-32(s0)
10002db4:	43d8                	lw	a4,4(a5)
10002db6:	1001d7b7          	lui	a5,0x1001d
10002dba:	c4e7ac23          	sw	a4,-936(a5) # 1001cc58 <xFreeBytesRemaining>
}
10002dbe:	0001                	nop
10002dc0:	40f2                	lw	ra,28(sp)
10002dc2:	4462                	lw	s0,24(sp)
10002dc4:	6105                	addi	sp,sp,32
10002dc6:	8082                	ret

10002dc8 <prvInsertBlockIntoFreeList>:
/*-----------------------------------------------------------*/

static void prvInsertBlockIntoFreeList( BlockLink_t * pxBlockToInsert ) /* PRIVILEGED_FUNCTION */
{
10002dc8:	7179                	addi	sp,sp,-48
10002dca:	d606                	sw	ra,44(sp)
10002dcc:	d422                	sw	s0,40(sp)
10002dce:	1800                	addi	s0,sp,48
10002dd0:	fca42e23          	sw	a0,-36(s0)
    BlockLink_t * pxIterator;
    uint8_t * puc;

    /* Iterate through the list until a block is found that has a higher address
     * than the block being inserted. */
    for( pxIterator = &xStart; heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) < pxBlockToInsert; pxIterator = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10002dd4:	1001d7b7          	lui	a5,0x1001d
10002dd8:	c4c78793          	addi	a5,a5,-948 # 1001cc4c <xStart>
10002ddc:	fef42623          	sw	a5,-20(s0)
10002de0:	a031                	j	10002dec <.L31>

10002de2 <.L32>:
10002de2:	fec42783          	lw	a5,-20(s0)
10002de6:	439c                	lw	a5,0(a5)
10002de8:	fef42623          	sw	a5,-20(s0)

10002dec <.L31>:
10002dec:	fec42783          	lw	a5,-20(s0)
10002df0:	439c                	lw	a5,0(a5)
10002df2:	fdc42703          	lw	a4,-36(s0)
10002df6:	fee7e6e3          	bltu	a5,a4,10002de2 <.L32>
        heapVALIDATE_BLOCK_POINTER( pxIterator );
    }

    /* Do the block being inserted, and the block it is being inserted after
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxIterator;
10002dfa:	fec42783          	lw	a5,-20(s0)
10002dfe:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxIterator->xBlockSize ) == ( uint8_t * ) pxBlockToInsert )
10002e02:	fec42783          	lw	a5,-20(s0)
10002e06:	43dc                	lw	a5,4(a5)
10002e08:	fe842703          	lw	a4,-24(s0)
10002e0c:	97ba                	add	a5,a5,a4
10002e0e:	fdc42703          	lw	a4,-36(s0)
10002e12:	02f71063          	bne	a4,a5,10002e32 <.L33>
    {
        pxIterator->xBlockSize += pxBlockToInsert->xBlockSize;
10002e16:	fec42783          	lw	a5,-20(s0)
10002e1a:	43d8                	lw	a4,4(a5)
10002e1c:	fdc42783          	lw	a5,-36(s0)
10002e20:	43dc                	lw	a5,4(a5)
10002e22:	973e                	add	a4,a4,a5
10002e24:	fec42783          	lw	a5,-20(s0)
10002e28:	c3d8                	sw	a4,4(a5)
        pxBlockToInsert = pxIterator;
10002e2a:	fec42783          	lw	a5,-20(s0)
10002e2e:	fcf42e23          	sw	a5,-36(s0)

10002e32 <.L33>:
        mtCOVERAGE_TEST_MARKER();
    }

    /* Do the block being inserted, and the block it is being inserted before
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxBlockToInsert;
10002e32:	fdc42783          	lw	a5,-36(s0)
10002e36:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxBlockToInsert->xBlockSize ) == ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10002e3a:	fdc42783          	lw	a5,-36(s0)
10002e3e:	43dc                	lw	a5,4(a5)
10002e40:	fe842703          	lw	a4,-24(s0)
10002e44:	973e                	add	a4,a4,a5
10002e46:	fec42783          	lw	a5,-20(s0)
10002e4a:	439c                	lw	a5,0(a5)
10002e4c:	04f71663          	bne	a4,a5,10002e98 <.L34>
    {
        if( heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) != pxEnd )
10002e50:	fec42783          	lw	a5,-20(s0)
10002e54:	4398                	lw	a4,0(a5)
10002e56:	1001d7b7          	lui	a5,0x1001d
10002e5a:	c547a783          	lw	a5,-940(a5) # 1001cc54 <pxEnd>
10002e5e:	02f70563          	beq	a4,a5,10002e88 <.L35>
        {
            /* Form one big block from the two blocks. */
            pxBlockToInsert->xBlockSize += heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->xBlockSize;
10002e62:	fdc42783          	lw	a5,-36(s0)
10002e66:	43d8                	lw	a4,4(a5)
10002e68:	fec42783          	lw	a5,-20(s0)
10002e6c:	439c                	lw	a5,0(a5)
10002e6e:	43dc                	lw	a5,4(a5)
10002e70:	973e                	add	a4,a4,a5
10002e72:	fdc42783          	lw	a5,-36(s0)
10002e76:	c3d8                	sw	a4,4(a5)
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->pxNextFreeBlock;
10002e78:	fec42783          	lw	a5,-20(s0)
10002e7c:	439c                	lw	a5,0(a5)
10002e7e:	4398                	lw	a4,0(a5)
10002e80:	fdc42783          	lw	a5,-36(s0)
10002e84:	c398                	sw	a4,0(a5)
10002e86:	a839                	j	10002ea4 <.L36>

10002e88 <.L35>:
        }
        else
        {
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002e88:	1001d7b7          	lui	a5,0x1001d
10002e8c:	c547a703          	lw	a4,-940(a5) # 1001cc54 <pxEnd>
10002e90:	fdc42783          	lw	a5,-36(s0)
10002e94:	c398                	sw	a4,0(a5)
10002e96:	a039                	j	10002ea4 <.L36>

10002e98 <.L34>:
        }
    }
    else
    {
        pxBlockToInsert->pxNextFreeBlock = pxIterator->pxNextFreeBlock;
10002e98:	fec42783          	lw	a5,-20(s0)
10002e9c:	4398                	lw	a4,0(a5)
10002e9e:	fdc42783          	lw	a5,-36(s0)
10002ea2:	c398                	sw	a4,0(a5)

10002ea4 <.L36>:

    /* If the block being inserted plugged a gap, so was merged with the block
     * before and the block after, then it's pxNextFreeBlock pointer will have
     * already been set, and should not be set here as that would make it point
     * to itself. */
    if( pxIterator != pxBlockToInsert )
10002ea4:	fec42703          	lw	a4,-20(s0)
10002ea8:	fdc42783          	lw	a5,-36(s0)
10002eac:	00f70763          	beq	a4,a5,10002eba <.L38>
    {
        pxIterator->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxBlockToInsert );
10002eb0:	fec42783          	lw	a5,-20(s0)
10002eb4:	fdc42703          	lw	a4,-36(s0)
10002eb8:	c398                	sw	a4,0(a5)

10002eba <.L38>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10002eba:	0001                	nop
10002ebc:	50b2                	lw	ra,44(sp)
10002ebe:	5422                	lw	s0,40(sp)
10002ec0:	6145                	addi	sp,sp,48
10002ec2:	8082                	ret

10002ec4 <vPortHeapResetState>:
 * Reset the state in this file. This state is normally initialized at start up.
 * This function must be called by the application before restarting the
 * scheduler.
 */
void vPortHeapResetState( void )
{
10002ec4:	1141                	addi	sp,sp,-16
10002ec6:	c606                	sw	ra,12(sp)
10002ec8:	c422                	sw	s0,8(sp)
10002eca:	0800                	addi	s0,sp,16
    pxEnd = NULL;
10002ecc:	1001d7b7          	lui	a5,0x1001d
10002ed0:	c407aa23          	sw	zero,-940(a5) # 1001cc54 <pxEnd>

    xFreeBytesRemaining = ( size_t ) 0U;
10002ed4:	1001d7b7          	lui	a5,0x1001d
10002ed8:	c407ac23          	sw	zero,-936(a5) # 1001cc58 <xFreeBytesRemaining>
    xMinimumEverFreeBytesRemaining = ( size_t ) 0U;
10002edc:	1001d7b7          	lui	a5,0x1001d
10002ee0:	c407ae23          	sw	zero,-932(a5) # 1001cc5c <xMinimumEverFreeBytesRemaining>
    xNumberOfSuccessfulAllocations = ( size_t ) 0U;
10002ee4:	1001d7b7          	lui	a5,0x1001d
10002ee8:	c607a023          	sw	zero,-928(a5) # 1001cc60 <xNumberOfSuccessfulAllocations>
    xNumberOfSuccessfulFrees = ( size_t ) 0U;
10002eec:	1001d7b7          	lui	a5,0x1001d
10002ef0:	c607a223          	sw	zero,-924(a5) # 1001cc64 <xNumberOfSuccessfulFrees>
}
10002ef4:	0001                	nop
10002ef6:	40b2                	lw	ra,12(sp)
10002ef8:	4422                	lw	s0,8(sp)
10002efa:	0141                	addi	sp,sp,16
10002efc:	8082                	ret

10002efe <prvCreateTask>:
                                  const char * const pcName,
                                  const configSTACK_DEPTH_TYPE uxStackDepth,
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask )
    {
10002efe:	7139                	addi	sp,sp,-64
10002f00:	de06                	sw	ra,60(sp)
10002f02:	dc22                	sw	s0,56(sp)
10002f04:	0080                	addi	s0,sp,64
10002f06:	fca42e23          	sw	a0,-36(s0)
10002f0a:	fcb42c23          	sw	a1,-40(s0)
10002f0e:	fcc42a23          	sw	a2,-44(s0)
10002f12:	fcd42823          	sw	a3,-48(s0)
10002f16:	fce42623          	sw	a4,-52(s0)
10002f1a:	fcf42423          	sw	a5,-56(s0)

10002f1e <.LBB2>:

            /* Allocate space for the stack used by the task being created. */
            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxStack = pvPortMallocStack( ( ( ( size_t ) uxStackDepth ) * sizeof( StackType_t ) ) );
10002f1e:	fd442783          	lw	a5,-44(s0)
10002f22:	078a                	slli	a5,a5,0x2
10002f24:	853e                	mv	a0,a5
10002f26:	3631                	jal	10002a32 <pvPortMalloc>
10002f28:	fea42423          	sw	a0,-24(s0)

            if( pxStack != NULL )
10002f2c:	fe842783          	lw	a5,-24(s0)
10002f30:	cb95                	beqz	a5,10002f64 <.L2>
            {
                /* Allocate space for the TCB. */
                /* MISRA Ref 11.5.1 [Malloc memory assignment] */
                /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                /* coverity[misra_c_2012_rule_11_5_violation] */
                pxNewTCB = ( TCB_t * ) pvPortMalloc( sizeof( TCB_t ) );
10002f32:	05c00513          	li	a0,92
10002f36:	3cf5                	jal	10002a32 <pvPortMalloc>
10002f38:	fea42623          	sw	a0,-20(s0)

                if( pxNewTCB != NULL )
10002f3c:	fec42783          	lw	a5,-20(s0)
10002f40:	cf91                	beqz	a5,10002f5c <.L3>
                {
                    ( void ) memset( ( void * ) pxNewTCB, 0x00, sizeof( TCB_t ) );
10002f42:	05c00613          	li	a2,92
10002f46:	4581                	li	a1,0
10002f48:	fec42503          	lw	a0,-20(s0)
10002f4c:	16d060ef          	jal	100098b8 <memset>

                    /* Store the stack location in the TCB. */
                    pxNewTCB->pxStack = pxStack;
10002f50:	fec42783          	lw	a5,-20(s0)
10002f54:	fe842703          	lw	a4,-24(s0)
10002f58:	db98                	sw	a4,48(a5)
10002f5a:	a039                	j	10002f68 <.L4>

10002f5c <.L3>:
                }
                else
                {
                    /* The stack cannot be used as the TCB was not created.  Free
                     * it again. */
                    vPortFreeStack( pxStack );
10002f5c:	fe842503          	lw	a0,-24(s0)
10002f60:	31e9                	jal	10002c2a <vPortFree>
10002f62:	a019                	j	10002f68 <.L4>

10002f64 <.L2>:
                }
            }
            else
            {
                pxNewTCB = NULL;
10002f64:	fe042623          	sw	zero,-20(s0)

10002f68 <.L4>:
            }
        }
        #endif /* portSTACK_GROWTH */

        if( pxNewTCB != NULL )
10002f68:	fec42783          	lw	a5,-20(s0)
10002f6c:	c38d                	beqz	a5,10002f8e <.L5>
                 * task was created dynamically in case it is later deleted. */
                pxNewTCB->ucStaticallyAllocated = tskDYNAMICALLY_ALLOCATED_STACK_AND_TCB;
            }
            #endif /* tskSTATIC_AND_DYNAMIC_ALLOCATION_POSSIBLE */

            prvInitialiseNewTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask, pxNewTCB, NULL );
10002f6e:	4881                	li	a7,0
10002f70:	fec42803          	lw	a6,-20(s0)
10002f74:	fc842783          	lw	a5,-56(s0)
10002f78:	fcc42703          	lw	a4,-52(s0)
10002f7c:	fd042683          	lw	a3,-48(s0)
10002f80:	fd442603          	lw	a2,-44(s0)
10002f84:	fd842583          	lw	a1,-40(s0)
10002f88:	fdc42503          	lw	a0,-36(s0)
10002f8c:	289d                	jal	10003002 <prvInitialiseNewTask>

10002f8e <.L5>:
        }

        return pxNewTCB;
10002f8e:	fec42783          	lw	a5,-20(s0)
    }
10002f92:	853e                	mv	a0,a5
10002f94:	50f2                	lw	ra,60(sp)
10002f96:	5462                	lw	s0,56(sp)
10002f98:	6121                	addi	sp,sp,64
10002f9a:	8082                	ret

10002f9c <xTaskCreate>:
                            const char * const pcName,
                            const configSTACK_DEPTH_TYPE uxStackDepth,
                            void * const pvParameters,
                            UBaseType_t uxPriority,
                            TaskHandle_t * const pxCreatedTask )
    {
10002f9c:	7139                	addi	sp,sp,-64
10002f9e:	de06                	sw	ra,60(sp)
10002fa0:	dc22                	sw	s0,56(sp)
10002fa2:	0080                	addi	s0,sp,64
10002fa4:	fca42e23          	sw	a0,-36(s0)
10002fa8:	fcb42c23          	sw	a1,-40(s0)
10002fac:	fcc42a23          	sw	a2,-44(s0)
10002fb0:	fcd42823          	sw	a3,-48(s0)
10002fb4:	fce42623          	sw	a4,-52(s0)
10002fb8:	fcf42423          	sw	a5,-56(s0)
        TCB_t * pxNewTCB;
        BaseType_t xReturn;

        traceENTER_xTaskCreate( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );

        pxNewTCB = prvCreateTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );
10002fbc:	fc842783          	lw	a5,-56(s0)
10002fc0:	fcc42703          	lw	a4,-52(s0)
10002fc4:	fd042683          	lw	a3,-48(s0)
10002fc8:	fd442603          	lw	a2,-44(s0)
10002fcc:	fd842583          	lw	a1,-40(s0)
10002fd0:	fdc42503          	lw	a0,-36(s0)
10002fd4:	372d                	jal	10002efe <prvCreateTask>
10002fd6:	fea42423          	sw	a0,-24(s0)

        if( pxNewTCB != NULL )
10002fda:	fe842783          	lw	a5,-24(s0)
10002fde:	cb81                	beqz	a5,10002fee <.L8>
                /* Set the task's affinity before scheduling it. */
                pxNewTCB->uxCoreAffinityMask = configTASK_DEFAULT_CORE_AFFINITY;
            }
            #endif

            prvAddNewTaskToReadyList( pxNewTCB );
10002fe0:	fe842503          	lw	a0,-24(s0)
10002fe4:	22ad                	jal	1000314e <prvAddNewTaskToReadyList>
            xReturn = pdPASS;
10002fe6:	4785                	li	a5,1
10002fe8:	fef42623          	sw	a5,-20(s0)
10002fec:	a021                	j	10002ff4 <.L9>

10002fee <.L8>:
        }
        else
        {
            xReturn = errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
10002fee:	57fd                	li	a5,-1
10002ff0:	fef42623          	sw	a5,-20(s0)

10002ff4 <.L9>:
        }

        traceRETURN_xTaskCreate( xReturn );

        return xReturn;
10002ff4:	fec42783          	lw	a5,-20(s0)
    }
10002ff8:	853e                	mv	a0,a5
10002ffa:	50f2                	lw	ra,60(sp)
10002ffc:	5462                	lw	s0,56(sp)
10002ffe:	6121                	addi	sp,sp,64
10003000:	8082                	ret

10003002 <prvInitialiseNewTask>:
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask,
                                  TCB_t * pxNewTCB,
                                  const MemoryRegion_t * const xRegions )
{
10003002:	7139                	addi	sp,sp,-64
10003004:	de06                	sw	ra,60(sp)
10003006:	dc22                	sw	s0,56(sp)
10003008:	0080                	addi	s0,sp,64
1000300a:	fca42e23          	sw	a0,-36(s0)
1000300e:	fcb42c23          	sw	a1,-40(s0)
10003012:	fcc42a23          	sw	a2,-44(s0)
10003016:	fcd42823          	sw	a3,-48(s0)
1000301a:	fce42623          	sw	a4,-52(s0)
1000301e:	fcf42423          	sw	a5,-56(s0)
10003022:	fd042223          	sw	a6,-60(s0)
10003026:	fd142023          	sw	a7,-64(s0)

    /* Avoid dependency on memset() if it is not required. */
    #if ( tskSET_NEW_STACKS_TO_KNOWN_VALUE == 1 )
    {
        /* Fill the stack with a known value to assist debugging. */
        ( void ) memset( pxNewTCB->pxStack, ( int ) tskSTACK_FILL_BYTE, ( size_t ) uxStackDepth * sizeof( StackType_t ) );
1000302a:	fc442783          	lw	a5,-60(s0)
1000302e:	5b98                	lw	a4,48(a5)
10003030:	fd442783          	lw	a5,-44(s0)
10003034:	078a                	slli	a5,a5,0x2
10003036:	863e                	mv	a2,a5
10003038:	0a500593          	li	a1,165
1000303c:	853a                	mv	a0,a4
1000303e:	07b060ef          	jal	100098b8 <memset>
     * grows from high memory to low (as per the 80x86) or vice versa.
     * portSTACK_GROWTH is used to make the result positive or negative as required
     * by the port. */
    #if ( portSTACK_GROWTH < 0 )
    {
        pxTopOfStack = &( pxNewTCB->pxStack[ uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 ] );
10003042:	fc442783          	lw	a5,-60(s0)
10003046:	5b98                	lw	a4,48(a5)
10003048:	fd442683          	lw	a3,-44(s0)
1000304c:	400007b7          	lui	a5,0x40000
10003050:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2fefffff>
10003052:	97b6                	add	a5,a5,a3
10003054:	078a                	slli	a5,a5,0x2
10003056:	97ba                	add	a5,a5,a4
10003058:	fef42423          	sw	a5,-24(s0)
        pxTopOfStack = ( StackType_t * ) ( ( ( portPOINTER_SIZE_TYPE ) pxTopOfStack ) & ( ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK ) ) );
1000305c:	fe842783          	lw	a5,-24(s0)
10003060:	9bc1                	andi	a5,a5,-16
10003062:	fef42423          	sw	a5,-24(s0)
        pxNewTCB->pxEndOfStack = pxNewTCB->pxStack + ( uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 );
    }
    #endif /* portSTACK_GROWTH */

    /* Store the task name in the TCB. */
    if( pcName != NULL )
10003066:	fd842783          	lw	a5,-40(s0)
1000306a:	cbb1                	beqz	a5,100030be <.L12>
    {
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
1000306c:	fe042623          	sw	zero,-20(s0)
10003070:	a825                	j	100030a8 <.L13>

10003072 <.L16>:
        {
            pxNewTCB->pcTaskName[ x ] = pcName[ x ];
10003072:	fd842703          	lw	a4,-40(s0)
10003076:	fec42783          	lw	a5,-20(s0)
1000307a:	97ba                	add	a5,a5,a4
1000307c:	0007c703          	lbu	a4,0(a5)
10003080:	fc442683          	lw	a3,-60(s0)
10003084:	fec42783          	lw	a5,-20(s0)
10003088:	97b6                	add	a5,a5,a3
1000308a:	02e78a23          	sb	a4,52(a5)

            /* Don't copy all configMAX_TASK_NAME_LEN if the string is shorter than
             * configMAX_TASK_NAME_LEN characters just in case the memory after the
             * string is not accessible (extremely unlikely). */
            if( pcName[ x ] == ( char ) 0x00 )
1000308e:	fd842703          	lw	a4,-40(s0)
10003092:	fec42783          	lw	a5,-20(s0)
10003096:	97ba                	add	a5,a5,a4
10003098:	0007c783          	lbu	a5,0(a5)
1000309c:	cf81                	beqz	a5,100030b4 <.L19>
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
1000309e:	fec42783          	lw	a5,-20(s0)
100030a2:	0785                	addi	a5,a5,1
100030a4:	fef42623          	sw	a5,-20(s0)

100030a8 <.L13>:
100030a8:	fec42703          	lw	a4,-20(s0)
100030ac:	47bd                	li	a5,15
100030ae:	fce7f2e3          	bgeu	a5,a4,10003072 <.L16>
100030b2:	a011                	j	100030b6 <.L15>

100030b4 <.L19>:
            {
                break;
100030b4:	0001                	nop

100030b6 <.L15>:
            }
        }

        /* Ensure the name string is terminated in the case that the string length
         * was greater or equal to configMAX_TASK_NAME_LEN. */
        pxNewTCB->pcTaskName[ configMAX_TASK_NAME_LEN - 1U ] = '\0';
100030b6:	fc442783          	lw	a5,-60(s0)
100030ba:	040781a3          	sb	zero,67(a5)

100030be <.L12>:
    }

    /* This is used as an array index so must ensure it's not too large. */
    configASSERT( uxPriority < configMAX_PRIORITIES );

    if( uxPriority >= ( UBaseType_t ) configMAX_PRIORITIES )
100030be:	fcc42703          	lw	a4,-52(s0)
100030c2:	4799                	li	a5,6
100030c4:	00e7f563          	bgeu	a5,a4,100030ce <.L17>
    {
        uxPriority = ( UBaseType_t ) configMAX_PRIORITIES - ( UBaseType_t ) 1U;
100030c8:	4799                	li	a5,6
100030ca:	fcf42623          	sw	a5,-52(s0)

100030ce <.L17>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxNewTCB->uxPriority = uxPriority;
100030ce:	fc442783          	lw	a5,-60(s0)
100030d2:	fcc42703          	lw	a4,-52(s0)
100030d6:	d7d8                	sw	a4,44(a5)
    #if ( configUSE_MUTEXES == 1 )
    {
        pxNewTCB->uxBasePriority = uxPriority;
100030d8:	fc442783          	lw	a5,-60(s0)
100030dc:	fcc42703          	lw	a4,-52(s0)
100030e0:	c7f8                	sw	a4,76(a5)
    }
    #endif /* configUSE_MUTEXES */

    vListInitialiseItem( &( pxNewTCB->xStateListItem ) );
100030e2:	fc442783          	lw	a5,-60(s0)
100030e6:	0791                	addi	a5,a5,4
100030e8:	853e                	mv	a0,a5
100030ea:	412010ef          	jal	100044fc <vListInitialiseItem>
    vListInitialiseItem( &( pxNewTCB->xEventListItem ) );
100030ee:	fc442783          	lw	a5,-60(s0)
100030f2:	07e1                	addi	a5,a5,24
100030f4:	853e                	mv	a0,a5
100030f6:	406010ef          	jal	100044fc <vListInitialiseItem>

    /* Set the pxNewTCB as a link back from the ListItem_t.  This is so we can get
     * back to  the containing TCB from a generic item in a list. */
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xStateListItem ), pxNewTCB );
100030fa:	fc442783          	lw	a5,-60(s0)
100030fe:	fc442703          	lw	a4,-60(s0)
10003102:	cb98                	sw	a4,16(a5)

    /* Event lists are always in priority order. */
    listSET_LIST_ITEM_VALUE( &( pxNewTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) uxPriority );
10003104:	471d                	li	a4,7
10003106:	fcc42783          	lw	a5,-52(s0)
1000310a:	8f1d                	sub	a4,a4,a5
1000310c:	fc442783          	lw	a5,-60(s0)
10003110:	cf98                	sw	a4,24(a5)
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xEventListItem ), pxNewTCB );
10003112:	fc442783          	lw	a5,-60(s0)
10003116:	fc442703          	lw	a4,-60(s0)
1000311a:	d3d8                	sw	a4,36(a5)
            }
            #endif /* portSTACK_GROWTH */
        }
        #else /* portHAS_STACK_OVERFLOW_CHECKING */
        {
            pxNewTCB->pxTopOfStack = pxPortInitialiseStack( pxTopOfStack, pxTaskCode, pvParameters );
1000311c:	fd042603          	lw	a2,-48(s0)
10003120:	fdc42583          	lw	a1,-36(s0)
10003124:	fe842503          	lw	a0,-24(s0)
10003128:	c64ff0ef          	jal	1000258c <pxPortInitialiseStack>
1000312c:	872a                	mv	a4,a0
1000312e:	fc442783          	lw	a5,-60(s0)
10003132:	c398                	sw	a4,0(a5)
            pxNewTCB->uxTaskAttributes |= taskATTRIBUTE_IS_IDLE;
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES > 1 ) */

    if( pxCreatedTask != NULL )
10003134:	fc842783          	lw	a5,-56(s0)
10003138:	c791                	beqz	a5,10003144 <.L20>
    {
        /* Pass the handle out in an anonymous way.  The handle can be used to
         * change the created task's priority, delete the created task, etc.*/
        *pxCreatedTask = ( TaskHandle_t ) pxNewTCB;
1000313a:	fc842783          	lw	a5,-56(s0)
1000313e:	fc442703          	lw	a4,-60(s0)
10003142:	c398                	sw	a4,0(a5)

10003144 <.L20>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10003144:	0001                	nop
10003146:	50f2                	lw	ra,60(sp)
10003148:	5462                	lw	s0,56(sp)
1000314a:	6121                	addi	sp,sp,64
1000314c:	8082                	ret

1000314e <prvAddNewTaskToReadyList>:
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )

    static void prvAddNewTaskToReadyList( TCB_t * pxNewTCB )
    {
1000314e:	7179                	addi	sp,sp,-48
10003150:	d606                	sw	ra,44(sp)
10003152:	d422                	sw	s0,40(sp)
10003154:	1800                	addi	s0,sp,48
10003156:	fca42e23          	sw	a0,-36(s0)
        /* Ensure interrupts don't access the task lists while the lists are being
         * updated. */
        taskENTER_CRITICAL();
1000315a:	30047073          	csrci	mstatus,8
1000315e:	1000d7b7          	lui	a5,0x1000d
10003162:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10003166:	00178713          	addi	a4,a5,1
1000316a:	1000d7b7          	lui	a5,0x1000d
1000316e:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
        {
            uxCurrentNumberOfTasks = ( UBaseType_t ) ( uxCurrentNumberOfTasks + 1U );
10003172:	1001d7b7          	lui	a5,0x1001d
10003176:	d687a783          	lw	a5,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
1000317a:	00178713          	addi	a4,a5,1
1000317e:	1001d7b7          	lui	a5,0x1001d
10003182:	d6e7a423          	sw	a4,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>

            if( pxCurrentTCB == NULL )
10003186:	1001d7b7          	lui	a5,0x1001d
1000318a:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000318e:	e38d                	bnez	a5,100031b0 <.L22>
            {
                /* There are no other tasks, or all the other tasks are in
                 * the suspended state - make this the current task. */
                pxCurrentTCB = pxNewTCB;
10003190:	1001d7b7          	lui	a5,0x1001d
10003194:	fdc42703          	lw	a4,-36(s0)
10003198:	c6e7a423          	sw	a4,-920(a5) # 1001cc68 <pxCurrentTCB>

                if( uxCurrentNumberOfTasks == ( UBaseType_t ) 1 )
1000319c:	1001d7b7          	lui	a5,0x1001d
100031a0:	d687a703          	lw	a4,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
100031a4:	4785                	li	a5,1
100031a6:	02f71a63          	bne	a4,a5,100031da <.L23>
                {
                    /* This is the first task to be created so do the preliminary
                     * initialisation required.  We will not recover if this call
                     * fails, but we will report the failure. */
                    prvInitialiseTaskLists();
100031aa:	7c5000ef          	jal	1000416e <prvInitialiseTaskLists>
100031ae:	a035                	j	100031da <.L23>

100031b0 <.L22>:
            else
            {
                /* If the scheduler is not already running, make this task the
                 * current task if it is the highest priority task to be created
                 * so far. */
                if( xSchedulerRunning == pdFALSE )
100031b0:	1001d7b7          	lui	a5,0x1001d
100031b4:	d747a783          	lw	a5,-652(a5) # 1001cd74 <xSchedulerRunning>
100031b8:	e38d                	bnez	a5,100031da <.L23>
                {
                    if( pxCurrentTCB->uxPriority <= pxNewTCB->uxPriority )
100031ba:	1001d7b7          	lui	a5,0x1001d
100031be:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100031c2:	57d8                	lw	a4,44(a5)
100031c4:	fdc42783          	lw	a5,-36(s0)
100031c8:	57dc                	lw	a5,44(a5)
100031ca:	00e7e863          	bltu	a5,a4,100031da <.L23>
                    {
                        pxCurrentTCB = pxNewTCB;
100031ce:	1001d7b7          	lui	a5,0x1001d
100031d2:	fdc42703          	lw	a4,-36(s0)
100031d6:	c6e7a423          	sw	a4,-920(a5) # 1001cc68 <pxCurrentTCB>

100031da <.L23>:
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }

            uxTaskNumber++;
100031da:	1001d7b7          	lui	a5,0x1001d
100031de:	d847a783          	lw	a5,-636(a5) # 1001cd84 <uxTaskNumber>
100031e2:	00178713          	addi	a4,a5,1
100031e6:	1001d7b7          	lui	a5,0x1001d
100031ea:	d8e7a223          	sw	a4,-636(a5) # 1001cd84 <uxTaskNumber>

            #if ( configUSE_TRACE_FACILITY == 1 )
            {
                /* Add a counter into the TCB for tracing only. */
                pxNewTCB->uxTCBNumber = uxTaskNumber;
100031ee:	1001d7b7          	lui	a5,0x1001d
100031f2:	d847a703          	lw	a4,-636(a5) # 1001cd84 <uxTaskNumber>
100031f6:	fdc42783          	lw	a5,-36(s0)
100031fa:	c3f8                	sw	a4,68(a5)
            }
            #endif /* configUSE_TRACE_FACILITY */
            traceTASK_CREATE( pxNewTCB );

            prvAddTaskToReadyList( pxNewTCB );
100031fc:	fdc42783          	lw	a5,-36(s0)
10003200:	57dc                	lw	a5,44(a5)
10003202:	4705                	li	a4,1
10003204:	00f71733          	sll	a4,a4,a5
10003208:	1001d7b7          	lui	a5,0x1001d
1000320c:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003210:	8f5d                	or	a4,a4,a5
10003212:	1001d7b7          	lui	a5,0x1001d
10003216:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

1000321a <.LBB3>:
1000321a:	fdc42783          	lw	a5,-36(s0)
1000321e:	57d8                	lw	a4,44(a5)
10003220:	1001d7b7          	lui	a5,0x1001d
10003224:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003228:	87ba                	mv	a5,a4
1000322a:	078a                	slli	a5,a5,0x2
1000322c:	97ba                	add	a5,a5,a4
1000322e:	078a                	slli	a5,a5,0x2
10003230:	97b6                	add	a5,a5,a3
10003232:	43dc                	lw	a5,4(a5)
10003234:	fef42623          	sw	a5,-20(s0)
10003238:	fdc42783          	lw	a5,-36(s0)
1000323c:	fec42703          	lw	a4,-20(s0)
10003240:	c798                	sw	a4,8(a5)
10003242:	fec42783          	lw	a5,-20(s0)
10003246:	4798                	lw	a4,8(a5)
10003248:	fdc42783          	lw	a5,-36(s0)
1000324c:	c7d8                	sw	a4,12(a5)
1000324e:	fec42783          	lw	a5,-20(s0)
10003252:	479c                	lw	a5,8(a5)
10003254:	fdc42703          	lw	a4,-36(s0)
10003258:	0711                	addi	a4,a4,4
1000325a:	c3d8                	sw	a4,4(a5)
1000325c:	fdc42783          	lw	a5,-36(s0)
10003260:	00478713          	addi	a4,a5,4
10003264:	fec42783          	lw	a5,-20(s0)
10003268:	c798                	sw	a4,8(a5)
1000326a:	fdc42783          	lw	a5,-36(s0)
1000326e:	57d8                	lw	a4,44(a5)
10003270:	87ba                	mv	a5,a4
10003272:	078a                	slli	a5,a5,0x2
10003274:	97ba                	add	a5,a5,a4
10003276:	078a                	slli	a5,a5,0x2
10003278:	1001d737          	lui	a4,0x1001d
1000327c:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10003280:	973e                	add	a4,a4,a5
10003282:	fdc42783          	lw	a5,-36(s0)
10003286:	cbd8                	sw	a4,20(a5)
10003288:	fdc42783          	lw	a5,-36(s0)
1000328c:	57d8                	lw	a4,44(a5)
1000328e:	1001d7b7          	lui	a5,0x1001d
10003292:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003296:	87ba                	mv	a5,a4
10003298:	078a                	slli	a5,a5,0x2
1000329a:	97ba                	add	a5,a5,a4
1000329c:	078a                	slli	a5,a5,0x2
1000329e:	97b6                	add	a5,a5,a3
100032a0:	439c                	lw	a5,0(a5)
100032a2:	fdc42703          	lw	a4,-36(s0)
100032a6:	5758                	lw	a4,44(a4)
100032a8:	00178693          	addi	a3,a5,1
100032ac:	1001d7b7          	lui	a5,0x1001d
100032b0:	c6c78613          	addi	a2,a5,-916 # 1001cc6c <pxReadyTasksLists>
100032b4:	87ba                	mv	a5,a4
100032b6:	078a                	slli	a5,a5,0x2
100032b8:	97ba                	add	a5,a5,a4
100032ba:	078a                	slli	a5,a5,0x2
100032bc:	97b2                	add	a5,a5,a2
100032be:	c394                	sw	a3,0(a5)

100032c0 <.LBE3>:

            portSETUP_TCB( pxNewTCB );
        }
        taskEXIT_CRITICAL();
100032c0:	1000d7b7          	lui	a5,0x1000d
100032c4:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100032c8:	fff78713          	addi	a4,a5,-1
100032cc:	1000d7b7          	lui	a5,0x1000d
100032d0:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
100032d4:	1000d7b7          	lui	a5,0x1000d
100032d8:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100032dc:	e399                	bnez	a5,100032e2 <.L24>
100032de:	30046073          	csrsi	mstatus,8

100032e2 <.L24>:

        if( xSchedulerRunning != pdFALSE )
100032e2:	1001d7b7          	lui	a5,0x1001d
100032e6:	d747a783          	lw	a5,-652(a5) # 1001cd74 <xSchedulerRunning>
100032ea:	cf89                	beqz	a5,10003304 <.L26>
        {
            /* If the created task is of a higher priority than the current task
             * then it should run now. */
            taskYIELD_ANY_CORE_IF_USING_PREEMPTION( pxNewTCB );
100032ec:	1001d7b7          	lui	a5,0x1001d
100032f0:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100032f4:	57d8                	lw	a4,44(a5)
100032f6:	fdc42783          	lw	a5,-36(s0)
100032fa:	57dc                	lw	a5,44(a5)
100032fc:	00f77463          	bgeu	a4,a5,10003304 <.L26>
10003300:	00000073          	ecall

10003304 <.L26>:
        }
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
10003304:	0001                	nop
10003306:	50b2                	lw	ra,44(sp)
10003308:	5422                	lw	s0,40(sp)
1000330a:	6145                	addi	sp,sp,48
1000330c:	8082                	ret

1000330e <vTaskDelete>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    void vTaskDelete( TaskHandle_t xTaskToDelete )
    {
1000330e:	7179                	addi	sp,sp,-48
10003310:	d606                	sw	ra,44(sp)
10003312:	d422                	sw	s0,40(sp)
10003314:	1800                	addi	s0,sp,48
10003316:	fca42e23          	sw	a0,-36(s0)
        TCB_t * pxTCB;
        BaseType_t xDeleteTCBInIdleTask = pdFALSE;
1000331a:	fe042623          	sw	zero,-20(s0)
        BaseType_t xTaskIsRunningOrYielding;

        traceENTER_vTaskDelete( xTaskToDelete );

        taskENTER_CRITICAL();
1000331e:	30047073          	csrci	mstatus,8
10003322:	1000d7b7          	lui	a5,0x1000d
10003326:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000332a:	00178713          	addi	a4,a5,1
1000332e:	1000d7b7          	lui	a5,0x1000d
10003332:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
        {
            /* If null is passed in here then it is the calling task that is
             * being deleted. */
            pxTCB = prvGetTCBFromHandle( xTaskToDelete );
10003336:	fdc42783          	lw	a5,-36(s0)
1000333a:	e791                	bnez	a5,10003346 <.L28>
1000333c:	1001d7b7          	lui	a5,0x1001d
10003340:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003344:	a019                	j	1000334a <.L29>

10003346 <.L28>:
10003346:	fdc42783          	lw	a5,-36(s0)

1000334a <.L29>:
1000334a:	fef42423          	sw	a5,-24(s0)
            configASSERT( pxTCB != NULL );

            /* Remove task from the ready/delayed list. */
            if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
1000334e:	fe842783          	lw	a5,-24(s0)
10003352:	0791                	addi	a5,a5,4
10003354:	853e                	mv	a0,a5
10003356:	2d4010ef          	jal	1000462a <uxListRemove>
1000335a:	87aa                	mv	a5,a0
1000335c:	e3a1                	bnez	a5,1000339c <.L30>
            {
                taskRESET_READY_PRIORITY( pxTCB->uxPriority );
1000335e:	fe842783          	lw	a5,-24(s0)
10003362:	57d8                	lw	a4,44(a5)
10003364:	1001d7b7          	lui	a5,0x1001d
10003368:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
1000336c:	87ba                	mv	a5,a4
1000336e:	078a                	slli	a5,a5,0x2
10003370:	97ba                	add	a5,a5,a4
10003372:	078a                	slli	a5,a5,0x2
10003374:	97b6                	add	a5,a5,a3
10003376:	439c                	lw	a5,0(a5)
10003378:	e395                	bnez	a5,1000339c <.L30>
1000337a:	fe842783          	lw	a5,-24(s0)
1000337e:	57dc                	lw	a5,44(a5)
10003380:	4705                	li	a4,1
10003382:	00f717b3          	sll	a5,a4,a5
10003386:	fff7c713          	not	a4,a5
1000338a:	1001d7b7          	lui	a5,0x1001d
1000338e:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003392:	8f7d                	and	a4,a4,a5
10003394:	1001d7b7          	lui	a5,0x1001d
10003398:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

1000339c <.L30>:
            {
                mtCOVERAGE_TEST_MARKER();
            }

            /* Is the task waiting on an event also? */
            if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
1000339c:	fe842783          	lw	a5,-24(s0)
100033a0:	579c                	lw	a5,40(a5)
100033a2:	c799                	beqz	a5,100033b0 <.L31>
            {
                ( void ) uxListRemove( &( pxTCB->xEventListItem ) );
100033a4:	fe842783          	lw	a5,-24(s0)
100033a8:	07e1                	addi	a5,a5,24
100033aa:	853e                	mv	a0,a5
100033ac:	27e010ef          	jal	1000462a <uxListRemove>

100033b0 <.L31>:

            /* Increment the uxTaskNumber also so kernel aware debuggers can
             * detect that the task lists need re-generating.  This is done before
             * portPRE_TASK_DELETE_HOOK() as in the Windows port that macro will
             * not return. */
            uxTaskNumber++;
100033b0:	1001d7b7          	lui	a5,0x1001d
100033b4:	d847a783          	lw	a5,-636(a5) # 1001cd84 <uxTaskNumber>
100033b8:	00178713          	addi	a4,a5,1
100033bc:	1001d7b7          	lui	a5,0x1001d
100033c0:	d8e7a223          	sw	a4,-636(a5) # 1001cd84 <uxTaskNumber>

            /* Use temp variable as distinct sequence points for reading volatile
             * variables prior to a logical operator to ensure compliance with
             * MISRA C 2012 Rule 13.5. */
            xTaskIsRunningOrYielding = taskTASK_IS_RUNNING_OR_SCHEDULED_TO_YIELD( pxTCB );
100033c4:	1001d7b7          	lui	a5,0x1001d
100033c8:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100033cc:	fe842703          	lw	a4,-24(s0)
100033d0:	00f71463          	bne	a4,a5,100033d8 <.L32>
100033d4:	4785                	li	a5,1
100033d6:	a011                	j	100033da <.L33>

100033d8 <.L32>:
100033d8:	4781                	li	a5,0

100033da <.L33>:
100033da:	fef42223          	sw	a5,-28(s0)

            /* If the task is running (or yielding), we must add it to the
             * termination list so that an idle task can delete it when it is
             * no longer running. */
            if( ( xSchedulerRunning != pdFALSE ) && ( xTaskIsRunningOrYielding != pdFALSE ) )
100033de:	1001d7b7          	lui	a5,0x1001d
100033e2:	d747a783          	lw	a5,-652(a5) # 1001cd74 <xSchedulerRunning>
100033e6:	cf85                	beqz	a5,1000341e <.L34>
100033e8:	fe442783          	lw	a5,-28(s0)
100033ec:	cb8d                	beqz	a5,1000341e <.L34>
                 * deleted. This cannot complete when the task is still running
                 * on a core, as a context switch to another task is required.
                 * Place the task in the termination list. The idle task will check
                 * the termination list and free up any memory allocated by the
                 * scheduler for the TCB and stack of the deleted task. */
                vListInsertEnd( &xTasksWaitingTermination, &( pxTCB->xStateListItem ) );
100033ee:	fe842783          	lw	a5,-24(s0)
100033f2:	0791                	addi	a5,a5,4
100033f4:	85be                	mv	a1,a5
100033f6:	1001d7b7          	lui	a5,0x1001d
100033fa:	d3c78513          	addi	a0,a5,-708 # 1001cd3c <xTasksWaitingTermination>
100033fe:	11c010ef          	jal	1000451a <vListInsertEnd>

                /* Increment the ucTasksDeleted variable so the idle task knows
                 * there is a task that has been deleted and that it should therefore
                 * check the xTasksWaitingTermination list. */
                ++uxDeletedTasksWaitingCleanUp;
10003402:	1001d7b7          	lui	a5,0x1001d
10003406:	d507a783          	lw	a5,-688(a5) # 1001cd50 <uxDeletedTasksWaitingCleanUp>
1000340a:	00178713          	addi	a4,a5,1
1000340e:	1001d7b7          	lui	a5,0x1001d
10003412:	d4e7a823          	sw	a4,-688(a5) # 1001cd50 <uxDeletedTasksWaitingCleanUp>
                /* Call the delete hook before portPRE_TASK_DELETE_HOOK() as
                 * portPRE_TASK_DELETE_HOOK() does not return in the Win32 port. */
                traceTASK_DELETE( pxTCB );

                /* Delete the task TCB in idle task. */
                xDeleteTCBInIdleTask = pdTRUE;
10003416:	4785                	li	a5,1
10003418:	fef42623          	sw	a5,-20(s0)
1000341c:	a829                	j	10003436 <.L35>

1000341e <.L34>:
                }
                #endif /* #if ( configNUMBER_OF_CORES > 1 ) */
            }
            else
            {
                --uxCurrentNumberOfTasks;
1000341e:	1001d7b7          	lui	a5,0x1001d
10003422:	d687a783          	lw	a5,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
10003426:	fff78713          	addi	a4,a5,-1
1000342a:	1001d7b7          	lui	a5,0x1001d
1000342e:	d6e7a423          	sw	a4,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
                traceTASK_DELETE( pxTCB );

                /* Reset the next expected unblock time in case it referred to
                 * the task that has just been deleted. */
                prvResetNextTaskUnblockTime();
10003432:	6a1000ef          	jal	100042d2 <prvResetNextTaskUnblockTime>

10003436 <.L35>:
            }
        }
        taskEXIT_CRITICAL();
10003436:	1000d7b7          	lui	a5,0x1000d
1000343a:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000343e:	fff78713          	addi	a4,a5,-1
10003442:	1000d7b7          	lui	a5,0x1000d
10003446:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
1000344a:	1000d7b7          	lui	a5,0x1000d
1000344e:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10003452:	e399                	bnez	a5,10003458 <.L36>
10003454:	30046073          	csrsi	mstatus,8

10003458 <.L36>:

        /* If the task is not deleting itself, call prvDeleteTCB from outside of
         * critical section. If a task deletes itself, prvDeleteTCB is called
         * from prvCheckTasksWaitingTermination which is called from Idle task. */
        if( xDeleteTCBInIdleTask != pdTRUE )
10003458:	fec42703          	lw	a4,-20(s0)
1000345c:	4785                	li	a5,1
1000345e:	00f70663          	beq	a4,a5,1000346a <.L37>
        {
            prvDeleteTCB( pxTCB );
10003462:	fe842503          	lw	a0,-24(s0)
10003466:	643000ef          	jal	100042a8 <prvDeleteTCB>

1000346a <.L37>:

        /* Force a reschedule if it is the currently running task that has just
         * been deleted. */
        #if ( configNUMBER_OF_CORES == 1 )
        {
            if( xSchedulerRunning != pdFALSE )
1000346a:	1001d7b7          	lui	a5,0x1001d
1000346e:	d747a783          	lw	a5,-652(a5) # 1001cd74 <xSchedulerRunning>
10003472:	cb99                	beqz	a5,10003488 <.L39>
            {
                if( pxTCB == pxCurrentTCB )
10003474:	1001d7b7          	lui	a5,0x1001d
10003478:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000347c:	fe842703          	lw	a4,-24(s0)
10003480:	00f71463          	bne	a4,a5,10003488 <.L39>
                {
                    configASSERT( uxSchedulerSuspended == 0 );
                    taskYIELD_WITHIN_API();
10003484:	00000073          	ecall

10003488 <.L39>:
            }
        }
        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

        traceRETURN_vTaskDelete();
    }
10003488:	0001                	nop
1000348a:	50b2                	lw	ra,44(sp)
1000348c:	5422                	lw	s0,40(sp)
1000348e:	6145                	addi	sp,sp,48
10003490:	8082                	ret

10003492 <prvCreateIdleTasks>:

#endif /* ( ( INCLUDE_xTaskResumeFromISR == 1 ) && ( INCLUDE_vTaskSuspend == 1 ) ) */
/*-----------------------------------------------------------*/

static BaseType_t prvCreateIdleTasks( void )
{
10003492:	7179                	addi	sp,sp,-48
10003494:	d606                	sw	ra,44(sp)
10003496:	d422                	sw	s0,40(sp)
10003498:	1800                	addi	s0,sp,48
    BaseType_t xReturn = pdPASS;
1000349a:	4785                	li	a5,1
1000349c:	fef42623          	sw	a5,-20(s0)
    BaseType_t xCoreID;
    char cIdleName[ configMAX_TASK_NAME_LEN ] = { 0 };
100034a0:	fc042823          	sw	zero,-48(s0)
100034a4:	fc042a23          	sw	zero,-44(s0)
100034a8:	fc042c23          	sw	zero,-40(s0)
100034ac:	fc042e23          	sw	zero,-36(s0)
    TaskFunction_t pxIdleTaskFunction = NULL;
100034b0:	fe042023          	sw	zero,-32(s0)
    UBaseType_t xIdleTaskNameIndex;

    /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
    /* coverity[misra_c_2012_rule_14_3_violation] */
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
100034b4:	fe042223          	sw	zero,-28(s0)
100034b8:	a825                	j	100034f0 <.L130>

100034ba <.L133>:
    {
        /* MISRA Ref 18.1.1 [Configuration dependent bounds checking] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-181. */
        /* coverity[misra_c_2012_rule_18_1_violation] */
        cIdleName[ xIdleTaskNameIndex ] = configIDLE_TASK_NAME[ xIdleTaskNameIndex ];
100034ba:	1000b7b7          	lui	a5,0x1000b
100034be:	99878713          	addi	a4,a5,-1640 # 1000a998 <.LC0>
100034c2:	fe442783          	lw	a5,-28(s0)
100034c6:	97ba                	add	a5,a5,a4
100034c8:	0007c703          	lbu	a4,0(a5)
100034cc:	fe442783          	lw	a5,-28(s0)
100034d0:	17c1                	addi	a5,a5,-16
100034d2:	97a2                	add	a5,a5,s0
100034d4:	fee78023          	sb	a4,-32(a5)

        if( cIdleName[ xIdleTaskNameIndex ] == ( char ) 0x00 )
100034d8:	fe442783          	lw	a5,-28(s0)
100034dc:	17c1                	addi	a5,a5,-16
100034de:	97a2                	add	a5,a5,s0
100034e0:	fe07c783          	lbu	a5,-32(a5)
100034e4:	cf81                	beqz	a5,100034fc <.L139>
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
100034e6:	fe442783          	lw	a5,-28(s0)
100034ea:	0785                	addi	a5,a5,1
100034ec:	fef42223          	sw	a5,-28(s0)

100034f0 <.L130>:
100034f0:	fe442703          	lw	a4,-28(s0)
100034f4:	47b9                	li	a5,14
100034f6:	fce7f2e3          	bgeu	a5,a4,100034ba <.L133>
100034fa:	a011                	j	100034fe <.L132>

100034fc <.L139>:
        {
            break;
100034fc:	0001                	nop

100034fe <.L132>:
            mtCOVERAGE_TEST_MARKER();
        }
    }

    /* Ensure null termination. */
    cIdleName[ xIdleTaskNameIndex ] = '\0';
100034fe:	fe442783          	lw	a5,-28(s0)
10003502:	17c1                	addi	a5,a5,-16
10003504:	97a2                	add	a5,a5,s0
10003506:	fe078023          	sb	zero,-32(a5)

    /* Add each idle task at the lowest priority. */
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
1000350a:	fe042423          	sw	zero,-24(s0)
1000350e:	a0a1                	j	10003556 <.L134>

10003510 <.L137>:
    {
        #if ( configNUMBER_OF_CORES == 1 )
        {
            pxIdleTaskFunction = &prvIdleTask;
10003510:	100047b7          	lui	a5,0x10004
10003514:	15e78793          	addi	a5,a5,350 # 1000415e <prvIdleTask>
10003518:	fef42023          	sw	a5,-32(s0)
            }
        }
        #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
        {
            /* The Idle task is being created using dynamically allocated RAM. */
            xReturn = xTaskCreate( pxIdleTaskFunction,
1000351c:	fe842783          	lw	a5,-24(s0)
10003520:	00279713          	slli	a4,a5,0x2
10003524:	1001d7b7          	lui	a5,0x1001d
10003528:	d8c78793          	addi	a5,a5,-628 # 1001cd8c <xIdleTaskHandles>
1000352c:	97ba                	add	a5,a5,a4
1000352e:	fd040593          	addi	a1,s0,-48
10003532:	4701                	li	a4,0
10003534:	4681                	li	a3,0
10003536:	6605                	lui	a2,0x1
10003538:	fe042503          	lw	a0,-32(s0)
1000353c:	3485                	jal	10002f9c <xTaskCreate>
1000353e:	fea42623          	sw	a0,-20(s0)
                                   &xIdleTaskHandles[ xCoreID ] );
        }
        #endif /* configSUPPORT_STATIC_ALLOCATION */

        /* Break the loop if any of the idle task is failed to be created. */
        if( xReturn != pdPASS )
10003542:	fec42703          	lw	a4,-20(s0)
10003546:	4785                	li	a5,1
10003548:	00f71c63          	bne	a4,a5,10003560 <.L140>
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
1000354c:	fe842783          	lw	a5,-24(s0)
10003550:	0785                	addi	a5,a5,1
10003552:	fef42423          	sw	a5,-24(s0)

10003556 <.L134>:
10003556:	fe842783          	lw	a5,-24(s0)
1000355a:	faf05be3          	blez	a5,10003510 <.L137>
1000355e:	a011                	j	10003562 <.L136>

10003560 <.L140>:
        {
            break;
10003560:	0001                	nop

10003562 <.L136>:
            }
            #endif
        }
    }

    return xReturn;
10003562:	fec42783          	lw	a5,-20(s0)
}
10003566:	853e                	mv	a0,a5
10003568:	50b2                	lw	ra,44(sp)
1000356a:	5422                	lw	s0,40(sp)
1000356c:	6145                	addi	sp,sp,48
1000356e:	8082                	ret

10003570 <vTaskStartScheduler>:

/*-----------------------------------------------------------*/

void vTaskStartScheduler( void )
{
10003570:	1101                	addi	sp,sp,-32
10003572:	ce06                	sw	ra,28(sp)
10003574:	cc22                	sw	s0,24(sp)
10003576:	1000                	addi	s0,sp,32
         * the number of bits as confNUMBER_OF_CORES. */
        configASSERT( ( sizeof( UBaseType_t ) * taskBITS_PER_BYTE ) >= configNUMBER_OF_CORES );
    }
    #endif /* #if ( configUSE_CORE_AFFINITY == 1 ) && ( configNUMBER_OF_CORES > 1 ) */

    xReturn = prvCreateIdleTasks();
10003578:	3f29                	jal	10003492 <prvCreateIdleTasks>
1000357a:	fea42623          	sw	a0,-20(s0)

    #if ( configUSE_TIMERS == 1 )
    {
        if( xReturn == pdPASS )
1000357e:	fec42703          	lw	a4,-20(s0)
10003582:	4785                	li	a5,1
10003584:	00f71663          	bne	a4,a5,10003590 <.L142>
        {
            xReturn = xTimerCreateTimerTask();
10003588:	116010ef          	jal	1000469e <xTimerCreateTimerTask>
1000358c:	fea42623          	sw	a0,-20(s0)

10003590 <.L142>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    #endif /* configUSE_TIMERS */

    if( xReturn == pdPASS )
10003590:	fec42703          	lw	a4,-20(s0)
10003594:	4785                	li	a5,1
10003596:	02f71463          	bne	a4,a5,100035be <.L143>
        /* Interrupts are turned off here, to ensure a tick does not occur
         * before or during the call to xPortStartScheduler().  The stacks of
         * the created tasks contain a status word with interrupts switched on
         * so interrupts will automatically get re-enabled when the first task
         * starts to run. */
        portDISABLE_INTERRUPTS();
1000359a:	30047073          	csrci	mstatus,8
             * block specific to the task that will run first. */
            configSET_TLS_BLOCK( pxCurrentTCB->xTLSBlock );
        }
        #endif

        xNextTaskUnblockTime = portMAX_DELAY;
1000359e:	1001d7b7          	lui	a5,0x1001d
100035a2:	577d                	li	a4,-1
100035a4:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
        xSchedulerRunning = pdTRUE;
100035a8:	1001d7b7          	lui	a5,0x1001d
100035ac:	4705                	li	a4,1
100035ae:	d6e7aa23          	sw	a4,-652(a5) # 1001cd74 <xSchedulerRunning>
        xTickCount = ( TickType_t ) configINITIAL_TICK_COUNT;
100035b2:	1001d7b7          	lui	a5,0x1001d
100035b6:	d607a623          	sw	zero,-660(a5) # 1001cd6c <xTickCount>
        /* Setting up the timer tick is hardware specific and thus in the
         * portable interface. */

        /* The return value for xPortStartScheduler is not required
         * hence using a void datatype. */
        ( void ) xPortStartScheduler();
100035ba:	008020ef          	jal	100055c2 <xPortStartScheduler>

100035be <.L143>:
     * meaning xIdleTaskHandles are not used anywhere else. */
    ( void ) xIdleTaskHandles;

    /* OpenOCD makes use of uxTopUsedPriority for thread debugging. Prevent uxTopUsedPriority
     * from getting optimized out as it is no longer used by the kernel. */
    ( void ) uxTopUsedPriority;
100035be:	1000a7b7          	lui	a5,0x1000a
100035c2:	cf47a783          	lw	a5,-780(a5) # 10009cf4 <__etext>

    traceRETURN_vTaskStartScheduler();
}
100035c6:	0001                	nop
100035c8:	40f2                	lw	ra,28(sp)
100035ca:	4462                	lw	s0,24(sp)
100035cc:	6105                	addi	sp,sp,32
100035ce:	8082                	ret

100035d0 <vTaskSuspendAll>:
    traceRETURN_vTaskEndScheduler();
}
/*----------------------------------------------------------*/

void vTaskSuspendAll( void )
{
100035d0:	1141                	addi	sp,sp,-16
100035d2:	c606                	sw	ra,12(sp)
100035d4:	c422                	sw	s0,8(sp)
100035d6:	0800                	addi	s0,sp,16
         * do not otherwise exhibit real time behaviour. */
        portSOFTWARE_BARRIER();

        /* The scheduler is suspended if uxSchedulerSuspended is non-zero.  An increment
         * is used to allow calls to vTaskSuspendAll() to nest. */
        uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended + 1U );
100035d8:	1001d7b7          	lui	a5,0x1001d
100035dc:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
100035e0:	00178713          	addi	a4,a5,1
100035e4:	1001d7b7          	lui	a5,0x1001d
100035e8:	d8e7a823          	sw	a4,-624(a5) # 1001cd90 <uxSchedulerSuspended>
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_vTaskSuspendAll();
}
100035ec:	0001                	nop
100035ee:	40b2                	lw	ra,12(sp)
100035f0:	4422                	lw	s0,8(sp)
100035f2:	0141                	addi	sp,sp,16
100035f4:	8082                	ret

100035f6 <xTaskResumeAll>:

#endif /* configUSE_TICKLESS_IDLE */
/*----------------------------------------------------------*/

BaseType_t xTaskResumeAll( void )
{
100035f6:	7179                	addi	sp,sp,-48
100035f8:	d606                	sw	ra,44(sp)
100035fa:	d422                	sw	s0,40(sp)
100035fc:	1800                	addi	s0,sp,48
    TCB_t * pxTCB = NULL;
100035fe:	fe042623          	sw	zero,-20(s0)
    BaseType_t xAlreadyYielded = pdFALSE;
10003602:	fe042423          	sw	zero,-24(s0)
        /* It is possible that an ISR caused a task to be removed from an event
         * list while the scheduler was suspended.  If this was the case then the
         * removed task will have been added to the xPendingReadyList.  Once the
         * scheduler has been resumed it is safe to move all the pending ready
         * tasks from this list into their appropriate ready list. */
        taskENTER_CRITICAL();
10003606:	30047073          	csrci	mstatus,8
1000360a:	1000d7b7          	lui	a5,0x1000d
1000360e:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10003612:	00178713          	addi	a4,a5,1
10003616:	1000d7b7          	lui	a5,0x1000d
1000361a:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>

1000361e <.LBB15>:
        {
            const BaseType_t xCoreID = ( BaseType_t ) portGET_CORE_ID();
1000361e:	fe042023          	sw	zero,-32(s0)

            /* If uxSchedulerSuspended is zero then this function does not match a
             * previous call to vTaskSuspendAll(). */
            configASSERT( uxSchedulerSuspended != 0U );

            uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended - 1U );
10003622:	1001d7b7          	lui	a5,0x1001d
10003626:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
1000362a:	fff78713          	addi	a4,a5,-1
1000362e:	1001d7b7          	lui	a5,0x1001d
10003632:	d8e7a823          	sw	a4,-624(a5) # 1001cd90 <uxSchedulerSuspended>
            portRELEASE_TASK_LOCK( xCoreID );

            if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10003636:	1001d7b7          	lui	a5,0x1001d
1000363a:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
1000363e:	24079263          	bnez	a5,10003882 <.L149>
            {
                if( uxCurrentNumberOfTasks > ( UBaseType_t ) 0U )
10003642:	1001d7b7          	lui	a5,0x1001d
10003646:	d687a783          	lw	a5,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
1000364a:	22078c63          	beqz	a5,10003882 <.L149>
                {
                    /* Move any readied tasks from the pending list into the
                     * appropriate ready list. */
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
1000364e:	aa4d                	j	10003800 <.L150>

10003650 <.L154>:
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xPendingReadyList ) );
10003650:	1001d7b7          	lui	a5,0x1001d
10003654:	d2878793          	addi	a5,a5,-728 # 1001cd28 <xPendingReadyList>
10003658:	47dc                	lw	a5,12(a5)
1000365a:	47dc                	lw	a5,12(a5)
1000365c:	fef42623          	sw	a5,-20(s0)

10003660 <.LBB16>:
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10003660:	fec42783          	lw	a5,-20(s0)
10003664:	579c                	lw	a5,40(a5)
10003666:	fcf42e23          	sw	a5,-36(s0)
1000366a:	fec42783          	lw	a5,-20(s0)
1000366e:	4fdc                	lw	a5,28(a5)
10003670:	fec42703          	lw	a4,-20(s0)
10003674:	5318                	lw	a4,32(a4)
10003676:	c798                	sw	a4,8(a5)
10003678:	fec42783          	lw	a5,-20(s0)
1000367c:	539c                	lw	a5,32(a5)
1000367e:	fec42703          	lw	a4,-20(s0)
10003682:	4f58                	lw	a4,28(a4)
10003684:	c3d8                	sw	a4,4(a5)
10003686:	fdc42783          	lw	a5,-36(s0)
1000368a:	43d8                	lw	a4,4(a5)
1000368c:	fec42783          	lw	a5,-20(s0)
10003690:	07e1                	addi	a5,a5,24
10003692:	00f71863          	bne	a4,a5,100036a2 <.L151>
10003696:	fec42783          	lw	a5,-20(s0)
1000369a:	5398                	lw	a4,32(a5)
1000369c:	fdc42783          	lw	a5,-36(s0)
100036a0:	c3d8                	sw	a4,4(a5)

100036a2 <.L151>:
100036a2:	fec42783          	lw	a5,-20(s0)
100036a6:	0207a423          	sw	zero,40(a5)
100036aa:	fdc42783          	lw	a5,-36(s0)
100036ae:	439c                	lw	a5,0(a5)
100036b0:	fff78713          	addi	a4,a5,-1
100036b4:	fdc42783          	lw	a5,-36(s0)
100036b8:	c398                	sw	a4,0(a5)

100036ba <.LBB17>:
                        portMEMORY_BARRIER();
                        listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
100036ba:	fec42783          	lw	a5,-20(s0)
100036be:	4bdc                	lw	a5,20(a5)
100036c0:	fcf42c23          	sw	a5,-40(s0)
100036c4:	fec42783          	lw	a5,-20(s0)
100036c8:	479c                	lw	a5,8(a5)
100036ca:	fec42703          	lw	a4,-20(s0)
100036ce:	4758                	lw	a4,12(a4)
100036d0:	c798                	sw	a4,8(a5)
100036d2:	fec42783          	lw	a5,-20(s0)
100036d6:	47dc                	lw	a5,12(a5)
100036d8:	fec42703          	lw	a4,-20(s0)
100036dc:	4718                	lw	a4,8(a4)
100036de:	c3d8                	sw	a4,4(a5)
100036e0:	fd842783          	lw	a5,-40(s0)
100036e4:	43d8                	lw	a4,4(a5)
100036e6:	fec42783          	lw	a5,-20(s0)
100036ea:	0791                	addi	a5,a5,4
100036ec:	00f71863          	bne	a4,a5,100036fc <.L152>
100036f0:	fec42783          	lw	a5,-20(s0)
100036f4:	47d8                	lw	a4,12(a5)
100036f6:	fd842783          	lw	a5,-40(s0)
100036fa:	c3d8                	sw	a4,4(a5)

100036fc <.L152>:
100036fc:	fec42783          	lw	a5,-20(s0)
10003700:	0007aa23          	sw	zero,20(a5)
10003704:	fd842783          	lw	a5,-40(s0)
10003708:	439c                	lw	a5,0(a5)
1000370a:	fff78713          	addi	a4,a5,-1
1000370e:	fd842783          	lw	a5,-40(s0)
10003712:	c398                	sw	a4,0(a5)

10003714 <.LBE17>:
                        prvAddTaskToReadyList( pxTCB );
10003714:	fec42783          	lw	a5,-20(s0)
10003718:	57dc                	lw	a5,44(a5)
1000371a:	4705                	li	a4,1
1000371c:	00f71733          	sll	a4,a4,a5
10003720:	1001d7b7          	lui	a5,0x1001d
10003724:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003728:	8f5d                	or	a4,a4,a5
1000372a:	1001d7b7          	lui	a5,0x1001d
1000372e:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

10003732 <.LBB18>:
10003732:	fec42783          	lw	a5,-20(s0)
10003736:	57d8                	lw	a4,44(a5)
10003738:	1001d7b7          	lui	a5,0x1001d
1000373c:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003740:	87ba                	mv	a5,a4
10003742:	078a                	slli	a5,a5,0x2
10003744:	97ba                	add	a5,a5,a4
10003746:	078a                	slli	a5,a5,0x2
10003748:	97b6                	add	a5,a5,a3
1000374a:	43dc                	lw	a5,4(a5)
1000374c:	fcf42a23          	sw	a5,-44(s0)
10003750:	fec42783          	lw	a5,-20(s0)
10003754:	fd442703          	lw	a4,-44(s0)
10003758:	c798                	sw	a4,8(a5)
1000375a:	fd442783          	lw	a5,-44(s0)
1000375e:	4798                	lw	a4,8(a5)
10003760:	fec42783          	lw	a5,-20(s0)
10003764:	c7d8                	sw	a4,12(a5)
10003766:	fd442783          	lw	a5,-44(s0)
1000376a:	479c                	lw	a5,8(a5)
1000376c:	fec42703          	lw	a4,-20(s0)
10003770:	0711                	addi	a4,a4,4
10003772:	c3d8                	sw	a4,4(a5)
10003774:	fec42783          	lw	a5,-20(s0)
10003778:	00478713          	addi	a4,a5,4
1000377c:	fd442783          	lw	a5,-44(s0)
10003780:	c798                	sw	a4,8(a5)
10003782:	fec42783          	lw	a5,-20(s0)
10003786:	57d8                	lw	a4,44(a5)
10003788:	87ba                	mv	a5,a4
1000378a:	078a                	slli	a5,a5,0x2
1000378c:	97ba                	add	a5,a5,a4
1000378e:	078a                	slli	a5,a5,0x2
10003790:	1001d737          	lui	a4,0x1001d
10003794:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10003798:	973e                	add	a4,a4,a5
1000379a:	fec42783          	lw	a5,-20(s0)
1000379e:	cbd8                	sw	a4,20(a5)
100037a0:	fec42783          	lw	a5,-20(s0)
100037a4:	57d8                	lw	a4,44(a5)
100037a6:	1001d7b7          	lui	a5,0x1001d
100037aa:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
100037ae:	87ba                	mv	a5,a4
100037b0:	078a                	slli	a5,a5,0x2
100037b2:	97ba                	add	a5,a5,a4
100037b4:	078a                	slli	a5,a5,0x2
100037b6:	97b6                	add	a5,a5,a3
100037b8:	439c                	lw	a5,0(a5)
100037ba:	fec42703          	lw	a4,-20(s0)
100037be:	5758                	lw	a4,44(a4)
100037c0:	00178693          	addi	a3,a5,1
100037c4:	1001d7b7          	lui	a5,0x1001d
100037c8:	c6c78613          	addi	a2,a5,-916 # 1001cc6c <pxReadyTasksLists>
100037cc:	87ba                	mv	a5,a4
100037ce:	078a                	slli	a5,a5,0x2
100037d0:	97ba                	add	a5,a5,a4
100037d2:	078a                	slli	a5,a5,0x2
100037d4:	97b2                	add	a5,a5,a2
100037d6:	c394                	sw	a3,0(a5)

100037d8 <.LBE18>:

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            /* If the moved task has a priority higher than the current
                             * task then a yield must be performed. */
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
100037d8:	fec42783          	lw	a5,-20(s0)
100037dc:	57d8                	lw	a4,44(a5)
100037de:	1001d7b7          	lui	a5,0x1001d
100037e2:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100037e6:	57dc                	lw	a5,44(a5)
100037e8:	00e7fc63          	bgeu	a5,a4,10003800 <.L150>
                            {
                                xYieldPendings[ xCoreID ] = pdTRUE;
100037ec:	1001d7b7          	lui	a5,0x1001d
100037f0:	fe042703          	lw	a4,-32(s0)
100037f4:	070a                	slli	a4,a4,0x2
100037f6:	d7c78793          	addi	a5,a5,-644 # 1001cd7c <xYieldPendings>
100037fa:	97ba                	add	a5,a5,a4
100037fc:	4705                	li	a4,1
100037fe:	c398                	sw	a4,0(a5)

10003800 <.L150>:
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
10003800:	1001d7b7          	lui	a5,0x1001d
10003804:	d2878793          	addi	a5,a5,-728 # 1001cd28 <xPendingReadyList>
10003808:	439c                	lw	a5,0(a5)
1000380a:	e40793e3          	bnez	a5,10003650 <.L154>
                             * which sets xYieldPendings for the current core to pdTRUE. */
                        }
                        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */
                    }

                    if( pxTCB != NULL )
1000380e:	fec42783          	lw	a5,-20(s0)
10003812:	c399                	beqz	a5,10003818 <.L155>
                         * which may have prevented the next unblock time from being
                         * re-calculated, in which case re-calculate it now.  Mainly
                         * important for low power tickless implementations, where
                         * this can prevent an unnecessary exit from low power
                         * state. */
                        prvResetNextTaskUnblockTime();
10003814:	2bf000ef          	jal	100042d2 <prvResetNextTaskUnblockTime>

10003818 <.L155>:
                     * It should be safe to call xTaskIncrementTick here from any core
                     * since we are in a critical section and xTaskIncrementTick itself
                     * protects itself within a critical section. Suspending the scheduler
                     * from any core causes xTaskIncrementTick to increment uxPendedCounts. */
                    {
                        TickType_t xPendedCounts = xPendedTicks; /* Non-volatile copy. */
10003818:	1001d7b7          	lui	a5,0x1001d
1000381c:	d787a783          	lw	a5,-648(a5) # 1001cd78 <xPendedTicks>
10003820:	fef42223          	sw	a5,-28(s0)

                        if( xPendedCounts > ( TickType_t ) 0U )
10003824:	fe442783          	lw	a5,-28(s0)
10003828:	cb95                	beqz	a5,1000385c <.L156>

1000382a <.L158>:
                        {
                            do
                            {
                                if( xTaskIncrementTick() != pdFALSE )
1000382a:	206d                	jal	100038d4 <xTaskIncrementTick>
1000382c:	87aa                	mv	a5,a0
1000382e:	cb99                	beqz	a5,10003844 <.L157>
                                {
                                    /* Other cores are interrupted from
                                     * within xTaskIncrementTick(). */
                                    xYieldPendings[ xCoreID ] = pdTRUE;
10003830:	1001d7b7          	lui	a5,0x1001d
10003834:	fe042703          	lw	a4,-32(s0)
10003838:	070a                	slli	a4,a4,0x2
1000383a:	d7c78793          	addi	a5,a5,-644 # 1001cd7c <xYieldPendings>
1000383e:	97ba                	add	a5,a5,a4
10003840:	4705                	li	a4,1
10003842:	c398                	sw	a4,0(a5)

10003844 <.L157>:
                                else
                                {
                                    mtCOVERAGE_TEST_MARKER();
                                }

                                --xPendedCounts;
10003844:	fe442783          	lw	a5,-28(s0)
10003848:	17fd                	addi	a5,a5,-1
1000384a:	fef42223          	sw	a5,-28(s0)
                            } while( xPendedCounts > ( TickType_t ) 0U );
1000384e:	fe442783          	lw	a5,-28(s0)
10003852:	ffe1                	bnez	a5,1000382a <.L158>

                            xPendedTicks = 0;
10003854:	1001d7b7          	lui	a5,0x1001d
10003858:	d607ac23          	sw	zero,-648(a5) # 1001cd78 <xPendedTicks>

1000385c <.L156>:
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }

                    if( xYieldPendings[ xCoreID ] != pdFALSE )
1000385c:	1001d7b7          	lui	a5,0x1001d
10003860:	fe042703          	lw	a4,-32(s0)
10003864:	070a                	slli	a4,a4,0x2
10003866:	d7c78793          	addi	a5,a5,-644 # 1001cd7c <xYieldPendings>
1000386a:	97ba                	add	a5,a5,a4
1000386c:	439c                	lw	a5,0(a5)
1000386e:	cb91                	beqz	a5,10003882 <.L149>
                    {
                        #if ( configUSE_PREEMPTION != 0 )
                        {
                            xAlreadyYielded = pdTRUE;
10003870:	4785                	li	a5,1
10003872:	fef42423          	sw	a5,-24(s0)
                        }
                        #endif /* #if ( configUSE_PREEMPTION != 0 ) */

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            taskYIELD_TASK_CORE_IF_USING_PREEMPTION( pxCurrentTCB );
10003876:	1001d7b7          	lui	a5,0x1001d
1000387a:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000387e:	00000073          	ecall

10003882 <.L149>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10003882:	1000d7b7          	lui	a5,0x1000d
10003886:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000388a:	fff78713          	addi	a4,a5,-1
1000388e:	1000d7b7          	lui	a5,0x1000d
10003892:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10003896:	1000d7b7          	lui	a5,0x1000d
1000389a:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000389e:	e399                	bnez	a5,100038a4 <.L159>
100038a0:	30046073          	csrsi	mstatus,8

100038a4 <.L159>:
    }

    traceRETURN_xTaskResumeAll( xAlreadyYielded );

    return xAlreadyYielded;
100038a4:	fe842783          	lw	a5,-24(s0)
}
100038a8:	853e                	mv	a0,a5
100038aa:	50b2                	lw	ra,44(sp)
100038ac:	5422                	lw	s0,40(sp)
100038ae:	6145                	addi	sp,sp,48
100038b0:	8082                	ret

100038b2 <xTaskGetTickCount>:
/*-----------------------------------------------------------*/

TickType_t xTaskGetTickCount( void )
{
100038b2:	1101                	addi	sp,sp,-32
100038b4:	ce06                	sw	ra,28(sp)
100038b6:	cc22                	sw	s0,24(sp)
100038b8:	1000                	addi	s0,sp,32
    traceENTER_xTaskGetTickCount();

    /* Critical section required if running on a 16 bit processor. */
    portTICK_TYPE_ENTER_CRITICAL();
    {
        xTicks = xTickCount;
100038ba:	1001d7b7          	lui	a5,0x1001d
100038be:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <xTickCount>
100038c2:	fef42623          	sw	a5,-20(s0)
    }
    portTICK_TYPE_EXIT_CRITICAL();

    traceRETURN_xTaskGetTickCount( xTicks );

    return xTicks;
100038c6:	fec42783          	lw	a5,-20(s0)
}
100038ca:	853e                	mv	a0,a5
100038cc:	40f2                	lw	ra,28(sp)
100038ce:	4462                	lw	s0,24(sp)
100038d0:	6105                	addi	sp,sp,32
100038d2:	8082                	ret

100038d4 <xTaskIncrementTick>:

#endif /* INCLUDE_xTaskAbortDelay */
/*----------------------------------------------------------*/

BaseType_t xTaskIncrementTick( void )
{
100038d4:	7179                	addi	sp,sp,-48
100038d6:	d606                	sw	ra,44(sp)
100038d8:	d422                	sw	s0,40(sp)
100038da:	1800                	addi	s0,sp,48
    TCB_t * pxTCB;
    TickType_t xItemValue;
    BaseType_t xSwitchRequired = pdFALSE;
100038dc:	fe042623          	sw	zero,-20(s0)

    /* Tick increment should occur on every kernel timer event. Core 0 has the
     * responsibility to increment the tick, or increment the pended ticks if the
     * scheduler is suspended.  If pended ticks is greater than zero, the core that
     * calls xTaskResumeAll has the responsibility to increment the tick. */
    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100038e0:	1001d7b7          	lui	a5,0x1001d
100038e4:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
100038e8:	2a079363          	bnez	a5,10003b8e <.L210>

100038ec <.LBB21>:
    {
        /* Minor optimisation.  The tick count cannot change in this
         * block. */
        const TickType_t xConstTickCount = xTickCount + ( TickType_t ) 1;
100038ec:	1001d7b7          	lui	a5,0x1001d
100038f0:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <xTickCount>
100038f4:	0785                	addi	a5,a5,1
100038f6:	fef42423          	sw	a5,-24(s0)

        /* Increment the RTOS tick, switching the delayed and overflowed
         * delayed lists if it wraps to 0. */
        xTickCount = xConstTickCount;
100038fa:	1001d7b7          	lui	a5,0x1001d
100038fe:	fe842703          	lw	a4,-24(s0)
10003902:	d6e7a623          	sw	a4,-660(a5) # 1001cd6c <xTickCount>

        if( xConstTickCount == ( TickType_t ) 0U )
10003906:	fe842783          	lw	a5,-24(s0)
1000390a:	e3a9                	bnez	a5,1000394c <.L211>

1000390c <.LBB22>:
        {
            taskSWITCH_DELAYED_LISTS();
1000390c:	1001d7b7          	lui	a5,0x1001d
10003910:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
10003914:	fef42223          	sw	a5,-28(s0)
10003918:	1001d7b7          	lui	a5,0x1001d
1000391c:	d247a703          	lw	a4,-732(a5) # 1001cd24 <pxOverflowDelayedTaskList>
10003920:	1001d7b7          	lui	a5,0x1001d
10003924:	d2e7a023          	sw	a4,-736(a5) # 1001cd20 <pxDelayedTaskList>
10003928:	1001d7b7          	lui	a5,0x1001d
1000392c:	fe442703          	lw	a4,-28(s0)
10003930:	d2e7a223          	sw	a4,-732(a5) # 1001cd24 <pxOverflowDelayedTaskList>
10003934:	1001d7b7          	lui	a5,0x1001d
10003938:	d807a783          	lw	a5,-640(a5) # 1001cd80 <xNumOfOverflows>
1000393c:	00178713          	addi	a4,a5,1
10003940:	1001d7b7          	lui	a5,0x1001d
10003944:	d8e7a023          	sw	a4,-640(a5) # 1001cd80 <xNumOfOverflows>
10003948:	18b000ef          	jal	100042d2 <prvResetNextTaskUnblockTime>

1000394c <.L211>:

        /* See if this tick has made a timeout expire.  Tasks are stored in
         * the  queue in the order of their wake time - meaning once one task
         * has been found whose block time has not expired there is no need to
         * look any further down the list. */
        if( xConstTickCount >= xNextTaskUnblockTime )
1000394c:	1001d7b7          	lui	a5,0x1001d
10003950:	d887a783          	lw	a5,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
10003954:	fe842703          	lw	a4,-24(s0)
10003958:	1ef76663          	bltu	a4,a5,10003b44 <.L212>

1000395c <.L219>:
        {
            for( ; ; )
            {
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
1000395c:	1001d7b7          	lui	a5,0x1001d
10003960:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
10003964:	439c                	lw	a5,0(a5)
10003966:	e799                	bnez	a5,10003974 <.L213>
                    /* The delayed list is empty.  Set xNextTaskUnblockTime
                     * to the maximum possible value so it is extremely
                     * unlikely that the
                     * if( xTickCount >= xNextTaskUnblockTime ) test will pass
                     * next time through. */
                    xNextTaskUnblockTime = portMAX_DELAY;
10003968:	1001d7b7          	lui	a5,0x1001d
1000396c:	577d                	li	a4,-1
1000396e:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
                    break;
10003972:	aac9                	j	10003b44 <.L212>

10003974 <.L213>:
                     * at which the task at the head of the delayed list must
                     * be removed from the Blocked state. */
                    /* MISRA Ref 11.5.3 [Void pointer assignment] */
                    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                    /* coverity[misra_c_2012_rule_11_5_violation] */
                    pxTCB = listGET_OWNER_OF_HEAD_ENTRY( pxDelayedTaskList );
10003974:	1001d7b7          	lui	a5,0x1001d
10003978:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
1000397c:	47dc                	lw	a5,12(a5)
1000397e:	47dc                	lw	a5,12(a5)
10003980:	fef42023          	sw	a5,-32(s0)
                    xItemValue = listGET_LIST_ITEM_VALUE( &( pxTCB->xStateListItem ) );
10003984:	fe042783          	lw	a5,-32(s0)
10003988:	43dc                	lw	a5,4(a5)
1000398a:	fcf42e23          	sw	a5,-36(s0)

                    if( xConstTickCount < xItemValue )
1000398e:	fe842703          	lw	a4,-24(s0)
10003992:	fdc42783          	lw	a5,-36(s0)
10003996:	00f77963          	bgeu	a4,a5,100039a8 <.L214>
                        /* It is not time to unblock this item yet, but the
                         * item value is the time at which the task at the head
                         * of the blocked list must be removed from the Blocked
                         * state -  so record the item value in
                         * xNextTaskUnblockTime. */
                        xNextTaskUnblockTime = xItemValue;
1000399a:	1001d7b7          	lui	a5,0x1001d
1000399e:	fdc42703          	lw	a4,-36(s0)
100039a2:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
                        break;
100039a6:	aa79                	j	10003b44 <.L212>

100039a8 <.L214>:
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* It is time to remove the item from the Blocked state. */
                    listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
100039a8:	fe042783          	lw	a5,-32(s0)
100039ac:	4bdc                	lw	a5,20(a5)
100039ae:	fcf42c23          	sw	a5,-40(s0)
100039b2:	fe042783          	lw	a5,-32(s0)
100039b6:	479c                	lw	a5,8(a5)
100039b8:	fe042703          	lw	a4,-32(s0)
100039bc:	4758                	lw	a4,12(a4)
100039be:	c798                	sw	a4,8(a5)
100039c0:	fe042783          	lw	a5,-32(s0)
100039c4:	47dc                	lw	a5,12(a5)
100039c6:	fe042703          	lw	a4,-32(s0)
100039ca:	4718                	lw	a4,8(a4)
100039cc:	c3d8                	sw	a4,4(a5)
100039ce:	fd842783          	lw	a5,-40(s0)
100039d2:	43d8                	lw	a4,4(a5)
100039d4:	fe042783          	lw	a5,-32(s0)
100039d8:	0791                	addi	a5,a5,4
100039da:	00f71863          	bne	a4,a5,100039ea <.L215>
100039de:	fe042783          	lw	a5,-32(s0)
100039e2:	47d8                	lw	a4,12(a5)
100039e4:	fd842783          	lw	a5,-40(s0)
100039e8:	c3d8                	sw	a4,4(a5)

100039ea <.L215>:
100039ea:	fe042783          	lw	a5,-32(s0)
100039ee:	0007aa23          	sw	zero,20(a5)
100039f2:	fd842783          	lw	a5,-40(s0)
100039f6:	439c                	lw	a5,0(a5)
100039f8:	fff78713          	addi	a4,a5,-1
100039fc:	fd842783          	lw	a5,-40(s0)
10003a00:	c398                	sw	a4,0(a5)

10003a02 <.LBE23>:

                    /* Is the task waiting on an event also?  If so remove
                     * it from the event list. */
                    if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10003a02:	fe042783          	lw	a5,-32(s0)
10003a06:	579c                	lw	a5,40(a5)
10003a08:	cfb1                	beqz	a5,10003a64 <.L216>

10003a0a <.LBB24>:
                    {
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10003a0a:	fe042783          	lw	a5,-32(s0)
10003a0e:	579c                	lw	a5,40(a5)
10003a10:	fcf42a23          	sw	a5,-44(s0)
10003a14:	fe042783          	lw	a5,-32(s0)
10003a18:	4fdc                	lw	a5,28(a5)
10003a1a:	fe042703          	lw	a4,-32(s0)
10003a1e:	5318                	lw	a4,32(a4)
10003a20:	c798                	sw	a4,8(a5)
10003a22:	fe042783          	lw	a5,-32(s0)
10003a26:	539c                	lw	a5,32(a5)
10003a28:	fe042703          	lw	a4,-32(s0)
10003a2c:	4f58                	lw	a4,28(a4)
10003a2e:	c3d8                	sw	a4,4(a5)
10003a30:	fd442783          	lw	a5,-44(s0)
10003a34:	43d8                	lw	a4,4(a5)
10003a36:	fe042783          	lw	a5,-32(s0)
10003a3a:	07e1                	addi	a5,a5,24
10003a3c:	00f71863          	bne	a4,a5,10003a4c <.L217>
10003a40:	fe042783          	lw	a5,-32(s0)
10003a44:	5398                	lw	a4,32(a5)
10003a46:	fd442783          	lw	a5,-44(s0)
10003a4a:	c3d8                	sw	a4,4(a5)

10003a4c <.L217>:
10003a4c:	fe042783          	lw	a5,-32(s0)
10003a50:	0207a423          	sw	zero,40(a5)
10003a54:	fd442783          	lw	a5,-44(s0)
10003a58:	439c                	lw	a5,0(a5)
10003a5a:	fff78713          	addi	a4,a5,-1
10003a5e:	fd442783          	lw	a5,-44(s0)
10003a62:	c398                	sw	a4,0(a5)

10003a64 <.L216>:
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* Place the unblocked task into the appropriate ready
                     * list. */
                    prvAddTaskToReadyList( pxTCB );
10003a64:	fe042783          	lw	a5,-32(s0)
10003a68:	57dc                	lw	a5,44(a5)
10003a6a:	4705                	li	a4,1
10003a6c:	00f71733          	sll	a4,a4,a5
10003a70:	1001d7b7          	lui	a5,0x1001d
10003a74:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003a78:	8f5d                	or	a4,a4,a5
10003a7a:	1001d7b7          	lui	a5,0x1001d
10003a7e:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

10003a82 <.LBB25>:
10003a82:	fe042783          	lw	a5,-32(s0)
10003a86:	57d8                	lw	a4,44(a5)
10003a88:	1001d7b7          	lui	a5,0x1001d
10003a8c:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003a90:	87ba                	mv	a5,a4
10003a92:	078a                	slli	a5,a5,0x2
10003a94:	97ba                	add	a5,a5,a4
10003a96:	078a                	slli	a5,a5,0x2
10003a98:	97b6                	add	a5,a5,a3
10003a9a:	43dc                	lw	a5,4(a5)
10003a9c:	fcf42823          	sw	a5,-48(s0)
10003aa0:	fe042783          	lw	a5,-32(s0)
10003aa4:	fd042703          	lw	a4,-48(s0)
10003aa8:	c798                	sw	a4,8(a5)
10003aaa:	fd042783          	lw	a5,-48(s0)
10003aae:	4798                	lw	a4,8(a5)
10003ab0:	fe042783          	lw	a5,-32(s0)
10003ab4:	c7d8                	sw	a4,12(a5)
10003ab6:	fd042783          	lw	a5,-48(s0)
10003aba:	479c                	lw	a5,8(a5)
10003abc:	fe042703          	lw	a4,-32(s0)
10003ac0:	0711                	addi	a4,a4,4
10003ac2:	c3d8                	sw	a4,4(a5)
10003ac4:	fe042783          	lw	a5,-32(s0)
10003ac8:	00478713          	addi	a4,a5,4
10003acc:	fd042783          	lw	a5,-48(s0)
10003ad0:	c798                	sw	a4,8(a5)
10003ad2:	fe042783          	lw	a5,-32(s0)
10003ad6:	57d8                	lw	a4,44(a5)
10003ad8:	87ba                	mv	a5,a4
10003ada:	078a                	slli	a5,a5,0x2
10003adc:	97ba                	add	a5,a5,a4
10003ade:	078a                	slli	a5,a5,0x2
10003ae0:	1001d737          	lui	a4,0x1001d
10003ae4:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10003ae8:	973e                	add	a4,a4,a5
10003aea:	fe042783          	lw	a5,-32(s0)
10003aee:	cbd8                	sw	a4,20(a5)
10003af0:	fe042783          	lw	a5,-32(s0)
10003af4:	57d8                	lw	a4,44(a5)
10003af6:	1001d7b7          	lui	a5,0x1001d
10003afa:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003afe:	87ba                	mv	a5,a4
10003b00:	078a                	slli	a5,a5,0x2
10003b02:	97ba                	add	a5,a5,a4
10003b04:	078a                	slli	a5,a5,0x2
10003b06:	97b6                	add	a5,a5,a3
10003b08:	439c                	lw	a5,0(a5)
10003b0a:	fe042703          	lw	a4,-32(s0)
10003b0e:	5758                	lw	a4,44(a4)
10003b10:	00178693          	addi	a3,a5,1
10003b14:	1001d7b7          	lui	a5,0x1001d
10003b18:	c6c78613          	addi	a2,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003b1c:	87ba                	mv	a5,a4
10003b1e:	078a                	slli	a5,a5,0x2
10003b20:	97ba                	add	a5,a5,a4
10003b22:	078a                	slli	a5,a5,0x2
10003b24:	97b2                	add	a5,a5,a2
10003b26:	c394                	sw	a3,0(a5)

10003b28 <.LBE25>:
                             * task.
                             * The case of equal priority tasks sharing
                             * processing time (which happens when both
                             * preemption and time slicing are on) is
                             * handled below.*/
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
10003b28:	fe042783          	lw	a5,-32(s0)
10003b2c:	57d8                	lw	a4,44(a5)
10003b2e:	1001d7b7          	lui	a5,0x1001d
10003b32:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003b36:	57dc                	lw	a5,44(a5)
10003b38:	e2e7f2e3          	bgeu	a5,a4,1000395c <.L219>
                            {
                                xSwitchRequired = pdTRUE;
10003b3c:	4785                	li	a5,1
10003b3e:	fef42623          	sw	a5,-20(s0)
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10003b42:	bd29                	j	1000395c <.L219>

10003b44 <.L212>:
         * writer has not explicitly turned time slicing off. */
        #if ( ( configUSE_PREEMPTION == 1 ) && ( configUSE_TIME_SLICING == 1 ) )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                if( listCURRENT_LIST_LENGTH( &( pxReadyTasksLists[ pxCurrentTCB->uxPriority ] ) ) > 1U )
10003b44:	1001d7b7          	lui	a5,0x1001d
10003b48:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003b4c:	57d8                	lw	a4,44(a5)
10003b4e:	1001d7b7          	lui	a5,0x1001d
10003b52:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003b56:	87ba                	mv	a5,a4
10003b58:	078a                	slli	a5,a5,0x2
10003b5a:	97ba                	add	a5,a5,a4
10003b5c:	078a                	slli	a5,a5,0x2
10003b5e:	97b6                	add	a5,a5,a3
10003b60:	4398                	lw	a4,0(a5)
10003b62:	4785                	li	a5,1
10003b64:	00e7f563          	bgeu	a5,a4,10003b6e <.L220>
                {
                    xSwitchRequired = pdTRUE;
10003b68:	4785                	li	a5,1
10003b6a:	fef42623          	sw	a5,-20(s0)

10003b6e <.L220>:

        #if ( configUSE_TICK_HOOK == 1 )
        {
            /* Guard against the tick hook being called when the pended tick
             * count is being unwound (when the scheduler is being unlocked). */
            if( xPendedTicks == ( TickType_t ) 0 )
10003b6e:	1001d7b7          	lui	a5,0x1001d
10003b72:	d787a783          	lw	a5,-648(a5) # 1001cd78 <xPendedTicks>
10003b76:	e399                	bnez	a5,10003b7c <.L221>
            {
                vApplicationTickHook();
10003b78:	a49fc0ef          	jal	100005c0 <vApplicationTickHook>

10003b7c <.L221>:
        #if ( configUSE_PREEMPTION == 1 )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                /* For single core the core ID is always 0. */
                if( xYieldPendings[ 0 ] != pdFALSE )
10003b7c:	1001d7b7          	lui	a5,0x1001d
10003b80:	d7c7a783          	lw	a5,-644(a5) # 1001cd7c <xYieldPendings>
10003b84:	c38d                	beqz	a5,10003ba6 <.L222>
                {
                    xSwitchRequired = pdTRUE;
10003b86:	4785                	li	a5,1
10003b88:	fef42623          	sw	a5,-20(s0)
10003b8c:	a829                	j	10003ba6 <.L222>

10003b8e <.L210>:
        }
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    else
    {
        xPendedTicks += 1U;
10003b8e:	1001d7b7          	lui	a5,0x1001d
10003b92:	d787a783          	lw	a5,-648(a5) # 1001cd78 <xPendedTicks>
10003b96:	00178713          	addi	a4,a5,1
10003b9a:	1001d7b7          	lui	a5,0x1001d
10003b9e:	d6e7ac23          	sw	a4,-648(a5) # 1001cd78 <xPendedTicks>

        /* The tick hook gets called at regular intervals, even if the
         * scheduler is locked. */
        #if ( configUSE_TICK_HOOK == 1 )
        {
            vApplicationTickHook();
10003ba2:	a1ffc0ef          	jal	100005c0 <vApplicationTickHook>

10003ba6 <.L222>:
        #endif
    }

    traceRETURN_xTaskIncrementTick( xSwitchRequired );

    return xSwitchRequired;
10003ba6:	fec42783          	lw	a5,-20(s0)
}
10003baa:	853e                	mv	a0,a5
10003bac:	50b2                	lw	ra,44(sp)
10003bae:	5422                	lw	s0,40(sp)
10003bb0:	6145                	addi	sp,sp,48
10003bb2:	8082                	ret

10003bb4 <vTaskSwitchContext>:
#endif /* configUSE_APPLICATION_TASK_TAG */
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )
    void vTaskSwitchContext( void )
    {
10003bb4:	7179                	addi	sp,sp,-48
10003bb6:	d606                	sw	ra,44(sp)
10003bb8:	d422                	sw	s0,40(sp)
10003bba:	1800                	addi	s0,sp,48
        traceENTER_vTaskSwitchContext();

        if( uxSchedulerSuspended != ( UBaseType_t ) 0U )
10003bbc:	1001d7b7          	lui	a5,0x1001d
10003bc0:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
10003bc4:	c799                	beqz	a5,10003bd2 <.L225>
        {
            /* The scheduler is currently suspended - do not allow a context
             * switch. */
            xYieldPendings[ 0 ] = pdTRUE;
10003bc6:	1001d7b7          	lui	a5,0x1001d
10003bca:	4705                	li	a4,1
10003bcc:	d6e7ae23          	sw	a4,-644(a5) # 1001cd7c <xYieldPendings>
            }
            #endif
        }

        traceRETURN_vTaskSwitchContext();
    }
10003bd0:	aa09                	j	10003ce2 <.L230>

10003bd2 <.L225>:
            xYieldPendings[ 0 ] = pdFALSE;
10003bd2:	1001d7b7          	lui	a5,0x1001d
10003bd6:	d607ae23          	sw	zero,-644(a5) # 1001cd7c <xYieldPendings>

10003bda <.LBB26>:
            taskCHECK_FOR_STACK_OVERFLOW();
10003bda:	1001d7b7          	lui	a5,0x1001d
10003bde:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003be2:	5b9c                	lw	a5,48(a5)
10003be4:	fef42623          	sw	a5,-20(s0)
10003be8:	a5a5a7b7          	lui	a5,0xa5a5a
10003bec:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__sstack+0x9595a5a5>
10003bf0:	fef42423          	sw	a5,-24(s0)
10003bf4:	1001d7b7          	lui	a5,0x1001d
10003bf8:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003bfc:	4398                	lw	a4,0(a5)
10003bfe:	1001d7b7          	lui	a5,0x1001d
10003c02:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003c06:	5b9c                	lw	a5,48(a5)
10003c08:	04e7f163          	bgeu	a5,a4,10003c4a <.L227>
10003c0c:	fec42783          	lw	a5,-20(s0)
10003c10:	439c                	lw	a5,0(a5)
10003c12:	fe842703          	lw	a4,-24(s0)
10003c16:	02f71a63          	bne	a4,a5,10003c4a <.L227>
10003c1a:	fec42783          	lw	a5,-20(s0)
10003c1e:	0791                	addi	a5,a5,4
10003c20:	439c                	lw	a5,0(a5)
10003c22:	fe842703          	lw	a4,-24(s0)
10003c26:	02f71263          	bne	a4,a5,10003c4a <.L227>
10003c2a:	fec42783          	lw	a5,-20(s0)
10003c2e:	07a1                	addi	a5,a5,8
10003c30:	439c                	lw	a5,0(a5)
10003c32:	fe842703          	lw	a4,-24(s0)
10003c36:	00f71a63          	bne	a4,a5,10003c4a <.L227>
10003c3a:	fec42783          	lw	a5,-20(s0)
10003c3e:	07b1                	addi	a5,a5,12
10003c40:	439c                	lw	a5,0(a5)
10003c42:	fe842703          	lw	a4,-24(s0)
10003c46:	02f70363          	beq	a4,a5,10003c6c <.L228>

10003c4a <.L227>:
10003c4a:	1001d7b7          	lui	a5,0x1001d
10003c4e:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003c52:	03478793          	addi	a5,a5,52
10003c56:	fef42223          	sw	a5,-28(s0)
10003c5a:	1001d7b7          	lui	a5,0x1001d
10003c5e:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003c62:	fe442583          	lw	a1,-28(s0)
10003c66:	853e                	mv	a0,a5
10003c68:	90dfc0ef          	jal	10000574 <vApplicationStackOverflowHook>

10003c6c <.L228>:
            taskSELECT_HIGHEST_PRIORITY_TASK();
10003c6c:	1001d7b7          	lui	a5,0x1001d
10003c70:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003c74:	853e                	mv	a0,a5
10003c76:	303050ef          	jal	10009778 <__clzsi2>
10003c7a:	87aa                	mv	a5,a0
10003c7c:	873e                	mv	a4,a5
10003c7e:	47fd                	li	a5,31
10003c80:	8f99                	sub	a5,a5,a4
10003c82:	fef42023          	sw	a5,-32(s0)

10003c86 <.LBB29>:
10003c86:	fe042703          	lw	a4,-32(s0)
10003c8a:	87ba                	mv	a5,a4
10003c8c:	078a                	slli	a5,a5,0x2
10003c8e:	97ba                	add	a5,a5,a4
10003c90:	078a                	slli	a5,a5,0x2
10003c92:	1001d737          	lui	a4,0x1001d
10003c96:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10003c9a:	97ba                	add	a5,a5,a4
10003c9c:	fcf42e23          	sw	a5,-36(s0)
10003ca0:	fdc42783          	lw	a5,-36(s0)
10003ca4:	43dc                	lw	a5,4(a5)
10003ca6:	43d8                	lw	a4,4(a5)
10003ca8:	fdc42783          	lw	a5,-36(s0)
10003cac:	c3d8                	sw	a4,4(a5)
10003cae:	fdc42783          	lw	a5,-36(s0)
10003cb2:	43d8                	lw	a4,4(a5)
10003cb4:	fdc42783          	lw	a5,-36(s0)
10003cb8:	07a1                	addi	a5,a5,8
10003cba:	00f71863          	bne	a4,a5,10003cca <.L229>
10003cbe:	fdc42783          	lw	a5,-36(s0)
10003cc2:	47d8                	lw	a4,12(a5)
10003cc4:	fdc42783          	lw	a5,-36(s0)
10003cc8:	c3d8                	sw	a4,4(a5)

10003cca <.L229>:
10003cca:	fdc42783          	lw	a5,-36(s0)
10003cce:	43dc                	lw	a5,4(a5)
10003cd0:	47d8                	lw	a4,12(a5)
10003cd2:	1001d7b7          	lui	a5,0x1001d
10003cd6:	c6e7a423          	sw	a4,-920(a5) # 1001cc68 <pxCurrentTCB>

10003cda <.LBE28>:
            portTASK_SWITCH_HOOK( pxCurrentTCB );
10003cda:	1001d7b7          	lui	a5,0x1001d
10003cde:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>

10003ce2 <.L230>:
    }
10003ce2:	0001                	nop
10003ce4:	50b2                	lw	ra,44(sp)
10003ce6:	5422                	lw	s0,40(sp)
10003ce8:	6145                	addi	sp,sp,48
10003cea:	8082                	ret

10003cec <vTaskPlaceOnEventList>:
#endif /* if ( configNUMBER_OF_CORES > 1 ) */
/*-----------------------------------------------------------*/

void vTaskPlaceOnEventList( List_t * const pxEventList,
                            const TickType_t xTicksToWait )
{
10003cec:	1101                	addi	sp,sp,-32
10003cee:	ce06                	sw	ra,28(sp)
10003cf0:	cc22                	sw	s0,24(sp)
10003cf2:	1000                	addi	s0,sp,32
10003cf4:	fea42623          	sw	a0,-20(s0)
10003cf8:	feb42423          	sw	a1,-24(s0)
     *      xItemValue = ( configMAX_PRIORITIES - uxPriority )
     * Therefore, the event list is sorted in descending priority order.
     *
     * The queue that contains the event list is locked, preventing
     * simultaneous access from interrupts. */
    vListInsert( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10003cfc:	1001d7b7          	lui	a5,0x1001d
10003d00:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d04:	07e1                	addi	a5,a5,24
10003d06:	85be                	mv	a1,a5
10003d08:	fec42503          	lw	a0,-20(s0)
10003d0c:	079000ef          	jal	10004584 <vListInsert>

    prvAddCurrentTaskToDelayedList( xTicksToWait, pdTRUE );
10003d10:	4585                	li	a1,1
10003d12:	fe842503          	lw	a0,-24(s0)
10003d16:	2d31                	jal	10004332 <prvAddCurrentTaskToDelayedList>

    traceRETURN_vTaskPlaceOnEventList();
}
10003d18:	0001                	nop
10003d1a:	40f2                	lw	ra,28(sp)
10003d1c:	4462                	lw	s0,24(sp)
10003d1e:	6105                	addi	sp,sp,32
10003d20:	8082                	ret

10003d22 <vTaskPlaceOnEventListRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vTaskPlaceOnEventListRestricted( List_t * const pxEventList,
                                          TickType_t xTicksToWait,
                                          const BaseType_t xWaitIndefinitely )
    {
10003d22:	7179                	addi	sp,sp,-48
10003d24:	d606                	sw	ra,44(sp)
10003d26:	d422                	sw	s0,40(sp)
10003d28:	1800                	addi	s0,sp,48
10003d2a:	fca42e23          	sw	a0,-36(s0)
10003d2e:	fcb42c23          	sw	a1,-40(s0)
10003d32:	fcc42a23          	sw	a2,-44(s0)

10003d36 <.LBB31>:

        /* Place the event list item of the TCB in the appropriate event list.
         * In this case it is assume that this is the only task that is going to
         * be waiting on this event list, so the faster vListInsertEnd() function
         * can be used in place of vListInsert. */
        listINSERT_END( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10003d36:	fdc42783          	lw	a5,-36(s0)
10003d3a:	43dc                	lw	a5,4(a5)
10003d3c:	fef42623          	sw	a5,-20(s0)
10003d40:	1001d7b7          	lui	a5,0x1001d
10003d44:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d48:	fec42703          	lw	a4,-20(s0)
10003d4c:	cfd8                	sw	a4,28(a5)
10003d4e:	1001d7b7          	lui	a5,0x1001d
10003d52:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d56:	fec42703          	lw	a4,-20(s0)
10003d5a:	4718                	lw	a4,8(a4)
10003d5c:	d398                	sw	a4,32(a5)
10003d5e:	1001d7b7          	lui	a5,0x1001d
10003d62:	c687a703          	lw	a4,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d66:	fec42783          	lw	a5,-20(s0)
10003d6a:	479c                	lw	a5,8(a5)
10003d6c:	0761                	addi	a4,a4,24
10003d6e:	c3d8                	sw	a4,4(a5)
10003d70:	1001d7b7          	lui	a5,0x1001d
10003d74:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d78:	01878713          	addi	a4,a5,24
10003d7c:	fec42783          	lw	a5,-20(s0)
10003d80:	c798                	sw	a4,8(a5)
10003d82:	1001d7b7          	lui	a5,0x1001d
10003d86:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003d8a:	fdc42703          	lw	a4,-36(s0)
10003d8e:	d798                	sw	a4,40(a5)
10003d90:	fdc42783          	lw	a5,-36(s0)
10003d94:	439c                	lw	a5,0(a5)
10003d96:	00178713          	addi	a4,a5,1
10003d9a:	fdc42783          	lw	a5,-36(s0)
10003d9e:	c398                	sw	a4,0(a5)

10003da0 <.LBE31>:

        /* If the task should block indefinitely then set the block time to a
         * value that will be recognised as an indefinite delay inside the
         * prvAddCurrentTaskToDelayedList() function. */
        if( xWaitIndefinitely != pdFALSE )
10003da0:	fd442783          	lw	a5,-44(s0)
10003da4:	c781                	beqz	a5,10003dac <.L234>
        {
            xTicksToWait = portMAX_DELAY;
10003da6:	57fd                	li	a5,-1
10003da8:	fcf42c23          	sw	a5,-40(s0)

10003dac <.L234>:
        }

        traceTASK_DELAY_UNTIL( ( xTickCount + xTicksToWait ) );
        prvAddCurrentTaskToDelayedList( xTicksToWait, xWaitIndefinitely );
10003dac:	fd442583          	lw	a1,-44(s0)
10003db0:	fd842503          	lw	a0,-40(s0)
10003db4:	2bbd                	jal	10004332 <prvAddCurrentTaskToDelayedList>

        traceRETURN_vTaskPlaceOnEventListRestricted();
    }
10003db6:	0001                	nop
10003db8:	50b2                	lw	ra,44(sp)
10003dba:	5422                	lw	s0,40(sp)
10003dbc:	6145                	addi	sp,sp,48
10003dbe:	8082                	ret

10003dc0 <xTaskRemoveFromEventList>:

#endif /* configUSE_TIMERS */
/*-----------------------------------------------------------*/

BaseType_t xTaskRemoveFromEventList( const List_t * const pxEventList )
{
10003dc0:	7139                	addi	sp,sp,-64
10003dc2:	de06                	sw	ra,60(sp)
10003dc4:	dc22                	sw	s0,56(sp)
10003dc6:	0080                	addi	s0,sp,64
10003dc8:	fca42623          	sw	a0,-52(s0)
     * This function assumes that a check has already been made to ensure that
     * pxEventList is not empty. */
    /* MISRA Ref 11.5.3 [Void pointer assignment] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
    /* coverity[misra_c_2012_rule_11_5_violation] */
    pxUnblockedTCB = listGET_OWNER_OF_HEAD_ENTRY( pxEventList );
10003dcc:	fcc42783          	lw	a5,-52(s0)
10003dd0:	47dc                	lw	a5,12(a5)
10003dd2:	47dc                	lw	a5,12(a5)
10003dd4:	fef42423          	sw	a5,-24(s0)

10003dd8 <.LBB32>:
    configASSERT( pxUnblockedTCB );
    listREMOVE_ITEM( &( pxUnblockedTCB->xEventListItem ) );
10003dd8:	fe842783          	lw	a5,-24(s0)
10003ddc:	579c                	lw	a5,40(a5)
10003dde:	fef42223          	sw	a5,-28(s0)
10003de2:	fe842783          	lw	a5,-24(s0)
10003de6:	4fdc                	lw	a5,28(a5)
10003de8:	fe842703          	lw	a4,-24(s0)
10003dec:	5318                	lw	a4,32(a4)
10003dee:	c798                	sw	a4,8(a5)
10003df0:	fe842783          	lw	a5,-24(s0)
10003df4:	539c                	lw	a5,32(a5)
10003df6:	fe842703          	lw	a4,-24(s0)
10003dfa:	4f58                	lw	a4,28(a4)
10003dfc:	c3d8                	sw	a4,4(a5)
10003dfe:	fe442783          	lw	a5,-28(s0)
10003e02:	43d8                	lw	a4,4(a5)
10003e04:	fe842783          	lw	a5,-24(s0)
10003e08:	07e1                	addi	a5,a5,24
10003e0a:	00f71863          	bne	a4,a5,10003e1a <.L236>
10003e0e:	fe842783          	lw	a5,-24(s0)
10003e12:	5398                	lw	a4,32(a5)
10003e14:	fe442783          	lw	a5,-28(s0)
10003e18:	c3d8                	sw	a4,4(a5)

10003e1a <.L236>:
10003e1a:	fe842783          	lw	a5,-24(s0)
10003e1e:	0207a423          	sw	zero,40(a5)
10003e22:	fe442783          	lw	a5,-28(s0)
10003e26:	439c                	lw	a5,0(a5)
10003e28:	fff78713          	addi	a4,a5,-1
10003e2c:	fe442783          	lw	a5,-28(s0)
10003e30:	c398                	sw	a4,0(a5)

10003e32 <.LBE32>:

    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10003e32:	1001d7b7          	lui	a5,0x1001d
10003e36:	d907a783          	lw	a5,-624(a5) # 1001cd90 <uxSchedulerSuspended>
10003e3a:	12079263          	bnez	a5,10003f5e <.L237>

10003e3e <.LBB33>:
    {
        listREMOVE_ITEM( &( pxUnblockedTCB->xStateListItem ) );
10003e3e:	fe842783          	lw	a5,-24(s0)
10003e42:	4bdc                	lw	a5,20(a5)
10003e44:	fcf42e23          	sw	a5,-36(s0)
10003e48:	fe842783          	lw	a5,-24(s0)
10003e4c:	479c                	lw	a5,8(a5)
10003e4e:	fe842703          	lw	a4,-24(s0)
10003e52:	4758                	lw	a4,12(a4)
10003e54:	c798                	sw	a4,8(a5)
10003e56:	fe842783          	lw	a5,-24(s0)
10003e5a:	47dc                	lw	a5,12(a5)
10003e5c:	fe842703          	lw	a4,-24(s0)
10003e60:	4718                	lw	a4,8(a4)
10003e62:	c3d8                	sw	a4,4(a5)
10003e64:	fdc42783          	lw	a5,-36(s0)
10003e68:	43d8                	lw	a4,4(a5)
10003e6a:	fe842783          	lw	a5,-24(s0)
10003e6e:	0791                	addi	a5,a5,4
10003e70:	00f71863          	bne	a4,a5,10003e80 <.L238>
10003e74:	fe842783          	lw	a5,-24(s0)
10003e78:	47d8                	lw	a4,12(a5)
10003e7a:	fdc42783          	lw	a5,-36(s0)
10003e7e:	c3d8                	sw	a4,4(a5)

10003e80 <.L238>:
10003e80:	fe842783          	lw	a5,-24(s0)
10003e84:	0007aa23          	sw	zero,20(a5)
10003e88:	fdc42783          	lw	a5,-36(s0)
10003e8c:	439c                	lw	a5,0(a5)
10003e8e:	fff78713          	addi	a4,a5,-1
10003e92:	fdc42783          	lw	a5,-36(s0)
10003e96:	c398                	sw	a4,0(a5)

10003e98 <.LBE33>:
        prvAddTaskToReadyList( pxUnblockedTCB );
10003e98:	fe842783          	lw	a5,-24(s0)
10003e9c:	57dc                	lw	a5,44(a5)
10003e9e:	4705                	li	a4,1
10003ea0:	00f71733          	sll	a4,a4,a5
10003ea4:	1001d7b7          	lui	a5,0x1001d
10003ea8:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
10003eac:	8f5d                	or	a4,a4,a5
10003eae:	1001d7b7          	lui	a5,0x1001d
10003eb2:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

10003eb6 <.LBB34>:
10003eb6:	fe842783          	lw	a5,-24(s0)
10003eba:	57d8                	lw	a4,44(a5)
10003ebc:	1001d7b7          	lui	a5,0x1001d
10003ec0:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003ec4:	87ba                	mv	a5,a4
10003ec6:	078a                	slli	a5,a5,0x2
10003ec8:	97ba                	add	a5,a5,a4
10003eca:	078a                	slli	a5,a5,0x2
10003ecc:	97b6                	add	a5,a5,a3
10003ece:	43dc                	lw	a5,4(a5)
10003ed0:	fcf42c23          	sw	a5,-40(s0)
10003ed4:	fe842783          	lw	a5,-24(s0)
10003ed8:	fd842703          	lw	a4,-40(s0)
10003edc:	c798                	sw	a4,8(a5)
10003ede:	fd842783          	lw	a5,-40(s0)
10003ee2:	4798                	lw	a4,8(a5)
10003ee4:	fe842783          	lw	a5,-24(s0)
10003ee8:	c7d8                	sw	a4,12(a5)
10003eea:	fd842783          	lw	a5,-40(s0)
10003eee:	479c                	lw	a5,8(a5)
10003ef0:	fe842703          	lw	a4,-24(s0)
10003ef4:	0711                	addi	a4,a4,4
10003ef6:	c3d8                	sw	a4,4(a5)
10003ef8:	fe842783          	lw	a5,-24(s0)
10003efc:	00478713          	addi	a4,a5,4
10003f00:	fd842783          	lw	a5,-40(s0)
10003f04:	c798                	sw	a4,8(a5)
10003f06:	fe842783          	lw	a5,-24(s0)
10003f0a:	57d8                	lw	a4,44(a5)
10003f0c:	87ba                	mv	a5,a4
10003f0e:	078a                	slli	a5,a5,0x2
10003f10:	97ba                	add	a5,a5,a4
10003f12:	078a                	slli	a5,a5,0x2
10003f14:	1001d737          	lui	a4,0x1001d
10003f18:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10003f1c:	973e                	add	a4,a4,a5
10003f1e:	fe842783          	lw	a5,-24(s0)
10003f22:	cbd8                	sw	a4,20(a5)
10003f24:	fe842783          	lw	a5,-24(s0)
10003f28:	57d8                	lw	a4,44(a5)
10003f2a:	1001d7b7          	lui	a5,0x1001d
10003f2e:	c6c78693          	addi	a3,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003f32:	87ba                	mv	a5,a4
10003f34:	078a                	slli	a5,a5,0x2
10003f36:	97ba                	add	a5,a5,a4
10003f38:	078a                	slli	a5,a5,0x2
10003f3a:	97b6                	add	a5,a5,a3
10003f3c:	439c                	lw	a5,0(a5)
10003f3e:	fe842703          	lw	a4,-24(s0)
10003f42:	5758                	lw	a4,44(a4)
10003f44:	00178693          	addi	a3,a5,1
10003f48:	1001d7b7          	lui	a5,0x1001d
10003f4c:	c6c78613          	addi	a2,a5,-916 # 1001cc6c <pxReadyTasksLists>
10003f50:	87ba                	mv	a5,a4
10003f52:	078a                	slli	a5,a5,0x2
10003f54:	97ba                	add	a5,a5,a4
10003f56:	078a                	slli	a5,a5,0x2
10003f58:	97b2                	add	a5,a5,a2
10003f5a:	c394                	sw	a3,0(a5)

10003f5c <.LBE34>:
10003f5c:	a0a5                	j	10003fc4 <.L239>

10003f5e <.L237>:
    }
    else
    {
        /* The delayed and ready lists cannot be accessed, so hold this task
         * pending until the scheduler is resumed. */
        listINSERT_END( &( xPendingReadyList ), &( pxUnblockedTCB->xEventListItem ) );
10003f5e:	1001d7b7          	lui	a5,0x1001d
10003f62:	d2878793          	addi	a5,a5,-728 # 1001cd28 <xPendingReadyList>
10003f66:	43dc                	lw	a5,4(a5)
10003f68:	fef42023          	sw	a5,-32(s0)
10003f6c:	fe842783          	lw	a5,-24(s0)
10003f70:	fe042703          	lw	a4,-32(s0)
10003f74:	cfd8                	sw	a4,28(a5)
10003f76:	fe042783          	lw	a5,-32(s0)
10003f7a:	4798                	lw	a4,8(a5)
10003f7c:	fe842783          	lw	a5,-24(s0)
10003f80:	d398                	sw	a4,32(a5)
10003f82:	fe042783          	lw	a5,-32(s0)
10003f86:	479c                	lw	a5,8(a5)
10003f88:	fe842703          	lw	a4,-24(s0)
10003f8c:	0761                	addi	a4,a4,24
10003f8e:	c3d8                	sw	a4,4(a5)
10003f90:	fe842783          	lw	a5,-24(s0)
10003f94:	01878713          	addi	a4,a5,24
10003f98:	fe042783          	lw	a5,-32(s0)
10003f9c:	c798                	sw	a4,8(a5)
10003f9e:	fe842783          	lw	a5,-24(s0)
10003fa2:	1001d737          	lui	a4,0x1001d
10003fa6:	d2870713          	addi	a4,a4,-728 # 1001cd28 <xPendingReadyList>
10003faa:	d798                	sw	a4,40(a5)
10003fac:	1001d7b7          	lui	a5,0x1001d
10003fb0:	d2878793          	addi	a5,a5,-728 # 1001cd28 <xPendingReadyList>
10003fb4:	439c                	lw	a5,0(a5)
10003fb6:	00178713          	addi	a4,a5,1
10003fba:	1001d7b7          	lui	a5,0x1001d
10003fbe:	d2878793          	addi	a5,a5,-728 # 1001cd28 <xPendingReadyList>
10003fc2:	c398                	sw	a4,0(a5)

10003fc4 <.L239>:
    }

    #if ( configNUMBER_OF_CORES == 1 )
    {
        if( pxUnblockedTCB->uxPriority > pxCurrentTCB->uxPriority )
10003fc4:	fe842783          	lw	a5,-24(s0)
10003fc8:	57d8                	lw	a4,44(a5)
10003fca:	1001d7b7          	lui	a5,0x1001d
10003fce:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10003fd2:	57dc                	lw	a5,44(a5)
10003fd4:	00e7fb63          	bgeu	a5,a4,10003fea <.L240>
        {
            /* Return true if the task removed from the event list has a higher
             * priority than the calling task.  This allows the calling task to know if
             * it should force a context switch now. */
            xReturn = pdTRUE;
10003fd8:	4785                	li	a5,1
10003fda:	fef42623          	sw	a5,-20(s0)

            /* Mark that a yield is pending in case the user is not using the
             * "xHigherPriorityTaskWoken" parameter to an ISR safe FreeRTOS function. */
            xYieldPendings[ 0 ] = pdTRUE;
10003fde:	1001d7b7          	lui	a5,0x1001d
10003fe2:	4705                	li	a4,1
10003fe4:	d6e7ae23          	sw	a4,-644(a5) # 1001cd7c <xYieldPendings>
10003fe8:	a019                	j	10003fee <.L241>

10003fea <.L240>:
        }
        else
        {
            xReturn = pdFALSE;
10003fea:	fe042623          	sw	zero,-20(s0)

10003fee <.L241>:
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_xTaskRemoveFromEventList( xReturn );
    return xReturn;
10003fee:	fec42783          	lw	a5,-20(s0)
}
10003ff2:	853e                	mv	a0,a5
10003ff4:	50f2                	lw	ra,60(sp)
10003ff6:	5462                	lw	s0,56(sp)
10003ff8:	6121                	addi	sp,sp,64
10003ffa:	8082                	ret

10003ffc <vTaskInternalSetTimeOutState>:
    traceRETURN_vTaskSetTimeOutState();
}
/*-----------------------------------------------------------*/

void vTaskInternalSetTimeOutState( TimeOut_t * const pxTimeOut )
{
10003ffc:	1101                	addi	sp,sp,-32
10003ffe:	ce06                	sw	ra,28(sp)
10004000:	cc22                	sw	s0,24(sp)
10004002:	1000                	addi	s0,sp,32
10004004:	fea42623          	sw	a0,-20(s0)
    traceENTER_vTaskInternalSetTimeOutState( pxTimeOut );

    /* For internal use only as it does not use a critical section. */
    pxTimeOut->xOverflowCount = xNumOfOverflows;
10004008:	1001d7b7          	lui	a5,0x1001d
1000400c:	d807a703          	lw	a4,-640(a5) # 1001cd80 <xNumOfOverflows>
10004010:	fec42783          	lw	a5,-20(s0)
10004014:	c398                	sw	a4,0(a5)
    pxTimeOut->xTimeOnEntering = xTickCount;
10004016:	1001d7b7          	lui	a5,0x1001d
1000401a:	d6c7a703          	lw	a4,-660(a5) # 1001cd6c <xTickCount>
1000401e:	fec42783          	lw	a5,-20(s0)
10004022:	c3d8                	sw	a4,4(a5)

    traceRETURN_vTaskInternalSetTimeOutState();
}
10004024:	0001                	nop
10004026:	40f2                	lw	ra,28(sp)
10004028:	4462                	lw	s0,24(sp)
1000402a:	6105                	addi	sp,sp,32
1000402c:	8082                	ret

1000402e <xTaskCheckForTimeOut>:
/*-----------------------------------------------------------*/

BaseType_t xTaskCheckForTimeOut( TimeOut_t * const pxTimeOut,
                                 TickType_t * const pxTicksToWait )
{
1000402e:	7179                	addi	sp,sp,-48
10004030:	d606                	sw	ra,44(sp)
10004032:	d422                	sw	s0,40(sp)
10004034:	1800                	addi	s0,sp,48
10004036:	fca42e23          	sw	a0,-36(s0)
1000403a:	fcb42c23          	sw	a1,-40(s0)
    traceENTER_xTaskCheckForTimeOut( pxTimeOut, pxTicksToWait );

    configASSERT( pxTimeOut );
    configASSERT( pxTicksToWait );

    taskENTER_CRITICAL();
1000403e:	30047073          	csrci	mstatus,8
10004042:	1000d7b7          	lui	a5,0x1000d
10004046:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000404a:	00178713          	addi	a4,a5,1
1000404e:	1000d7b7          	lui	a5,0x1000d
10004052:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>

10004056 <.LBB39>:
    {
        /* Minor optimisation.  The tick count cannot change in this block. */
        const TickType_t xConstTickCount = xTickCount;
10004056:	1001d7b7          	lui	a5,0x1001d
1000405a:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <xTickCount>
1000405e:	fef42423          	sw	a5,-24(s0)
        const TickType_t xElapsedTime = xConstTickCount - pxTimeOut->xTimeOnEntering;
10004062:	fdc42783          	lw	a5,-36(s0)
10004066:	43dc                	lw	a5,4(a5)
10004068:	fe842703          	lw	a4,-24(s0)
1000406c:	40f707b3          	sub	a5,a4,a5
10004070:	fef42223          	sw	a5,-28(s0)

        #if ( INCLUDE_xTaskAbortDelay == 1 )
            if( pxCurrentTCB->ucDelayAborted != ( uint8_t ) pdFALSE )
10004074:	1001d7b7          	lui	a5,0x1001d
10004078:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000407c:	0597c783          	lbu	a5,89(a5)
10004080:	cb99                	beqz	a5,10004096 <.L253>
            {
                /* The delay was aborted, which is not the same as a time out,
                 * but has the same result. */
                pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10004082:	1001d7b7          	lui	a5,0x1001d
10004086:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000408a:	04078ca3          	sb	zero,89(a5)
                xReturn = pdTRUE;
1000408e:	4785                	li	a5,1
10004090:	fef42623          	sw	a5,-20(s0)
10004094:	a8bd                	j	10004112 <.L254>

10004096 <.L253>:
            }
            else
        #endif

        #if ( INCLUDE_vTaskSuspend == 1 )
            if( *pxTicksToWait == portMAX_DELAY )
10004096:	fd842783          	lw	a5,-40(s0)
1000409a:	4398                	lw	a4,0(a5)
1000409c:	57fd                	li	a5,-1
1000409e:	00f71563          	bne	a4,a5,100040a8 <.L255>
            {
                /* If INCLUDE_vTaskSuspend is set to 1 and the block time
                 * specified is the maximum block time then the task should block
                 * indefinitely, and therefore never time out. */
                xReturn = pdFALSE;
100040a2:	fe042623          	sw	zero,-20(s0)
100040a6:	a0b5                	j	10004112 <.L254>

100040a8 <.L255>:
            }
            else
        #endif

        if( ( xNumOfOverflows != pxTimeOut->xOverflowCount ) && ( xConstTickCount >= pxTimeOut->xTimeOnEntering ) )
100040a8:	fdc42783          	lw	a5,-36(s0)
100040ac:	4398                	lw	a4,0(a5)
100040ae:	1001d7b7          	lui	a5,0x1001d
100040b2:	d807a783          	lw	a5,-640(a5) # 1001cd80 <xNumOfOverflows>
100040b6:	02f70163          	beq	a4,a5,100040d8 <.L256>
100040ba:	fdc42783          	lw	a5,-36(s0)
100040be:	43dc                	lw	a5,4(a5)
100040c0:	fe842703          	lw	a4,-24(s0)
100040c4:	00f76a63          	bltu	a4,a5,100040d8 <.L256>
            /* The tick count is greater than the time at which
             * vTaskSetTimeout() was called, but has also overflowed since
             * vTaskSetTimeOut() was called.  It must have wrapped all the way
             * around and gone past again. This passed since vTaskSetTimeout()
             * was called. */
            xReturn = pdTRUE;
100040c8:	4785                	li	a5,1
100040ca:	fef42623          	sw	a5,-20(s0)
            *pxTicksToWait = ( TickType_t ) 0;
100040ce:	fd842783          	lw	a5,-40(s0)
100040d2:	0007a023          	sw	zero,0(a5)
100040d6:	a835                	j	10004112 <.L254>

100040d8 <.L256>:
        }
        else if( xElapsedTime < *pxTicksToWait )
100040d8:	fd842783          	lw	a5,-40(s0)
100040dc:	439c                	lw	a5,0(a5)
100040de:	fe442703          	lw	a4,-28(s0)
100040e2:	02f77163          	bgeu	a4,a5,10004104 <.L257>
        {
            /* Not a genuine timeout. Adjust parameters for time remaining. */
            *pxTicksToWait -= xElapsedTime;
100040e6:	fd842783          	lw	a5,-40(s0)
100040ea:	4398                	lw	a4,0(a5)
100040ec:	fe442783          	lw	a5,-28(s0)
100040f0:	8f1d                	sub	a4,a4,a5
100040f2:	fd842783          	lw	a5,-40(s0)
100040f6:	c398                	sw	a4,0(a5)
            vTaskInternalSetTimeOutState( pxTimeOut );
100040f8:	fdc42503          	lw	a0,-36(s0)
100040fc:	3701                	jal	10003ffc <vTaskInternalSetTimeOutState>
            xReturn = pdFALSE;
100040fe:	fe042623          	sw	zero,-20(s0)
10004102:	a801                	j	10004112 <.L254>

10004104 <.L257>:
        }
        else
        {
            *pxTicksToWait = ( TickType_t ) 0;
10004104:	fd842783          	lw	a5,-40(s0)
10004108:	0007a023          	sw	zero,0(a5)
            xReturn = pdTRUE;
1000410c:	4785                	li	a5,1
1000410e:	fef42623          	sw	a5,-20(s0)

10004112 <.L254>:
        }
    }
    taskEXIT_CRITICAL();
10004112:	1000d7b7          	lui	a5,0x1000d
10004116:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000411a:	fff78713          	addi	a4,a5,-1
1000411e:	1000d7b7          	lui	a5,0x1000d
10004122:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10004126:	1000d7b7          	lui	a5,0x1000d
1000412a:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000412e:	e399                	bnez	a5,10004134 <.L258>
10004130:	30046073          	csrsi	mstatus,8

10004134 <.L258>:

    traceRETURN_xTaskCheckForTimeOut( xReturn );

    return xReturn;
10004134:	fec42783          	lw	a5,-20(s0)
}
10004138:	853e                	mv	a0,a5
1000413a:	50b2                	lw	ra,44(sp)
1000413c:	5422                	lw	s0,40(sp)
1000413e:	6145                	addi	sp,sp,48
10004140:	8082                	ret

10004142 <vTaskMissedYield>:
/*-----------------------------------------------------------*/

void vTaskMissedYield( void )
{
10004142:	1141                	addi	sp,sp,-16
10004144:	c606                	sw	ra,12(sp)
10004146:	c422                	sw	s0,8(sp)
10004148:	0800                	addi	s0,sp,16
    traceENTER_vTaskMissedYield();

    /* Must be called from within a critical section. */
    xYieldPendings[ portGET_CORE_ID() ] = pdTRUE;
1000414a:	1001d7b7          	lui	a5,0x1001d
1000414e:	4705                	li	a4,1
10004150:	d6e7ae23          	sw	a4,-644(a5) # 1001cd7c <xYieldPendings>

    traceRETURN_vTaskMissedYield();
}
10004154:	0001                	nop
10004156:	40b2                	lw	ra,12(sp)
10004158:	4422                	lw	s0,8(sp)
1000415a:	0141                	addi	sp,sp,16
1000415c:	8082                	ret

1000415e <prvIdleTask>:
 * void prvIdleTask( void *pvParameters );
 *
 */

static portTASK_FUNCTION( prvIdleTask, pvParameters )
{
1000415e:	1101                	addi	sp,sp,-32
10004160:	ce06                	sw	ra,28(sp)
10004162:	cc22                	sw	s0,24(sp)
10004164:	1000                	addi	s0,sp,32
10004166:	fea42623          	sw	a0,-20(s0)

1000416a <.L269>:

    for( ; configCONTROL_INFINITE_LOOP(); )
    {
        /* See if any tasks have deleted themselves - if so then the idle task
         * is responsible for freeing the deleted task's TCB and stack. */
        prvCheckTasksWaitingTermination();
1000416a:	2871                	jal	10004206 <prvCheckTasksWaitingTermination>
1000416c:	bffd                	j	1000416a <.L269>

1000416e <prvInitialiseTaskLists>:

#endif /* portUSING_MPU_WRAPPERS */
/*-----------------------------------------------------------*/

static void prvInitialiseTaskLists( void )
{
1000416e:	1101                	addi	sp,sp,-32
10004170:	ce06                	sw	ra,28(sp)
10004172:	cc22                	sw	s0,24(sp)
10004174:	1000                	addi	s0,sp,32
    UBaseType_t uxPriority;

    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
10004176:	fe042623          	sw	zero,-20(s0)
1000417a:	a01d                	j	100041a0 <.L271>

1000417c <.L272>:
    {
        vListInitialise( &( pxReadyTasksLists[ uxPriority ] ) );
1000417c:	fec42703          	lw	a4,-20(s0)
10004180:	87ba                	mv	a5,a4
10004182:	078a                	slli	a5,a5,0x2
10004184:	97ba                	add	a5,a5,a4
10004186:	078a                	slli	a5,a5,0x2
10004188:	1001d737          	lui	a4,0x1001d
1000418c:	c6c70713          	addi	a4,a4,-916 # 1001cc6c <pxReadyTasksLists>
10004190:	97ba                	add	a5,a5,a4
10004192:	853e                	mv	a0,a5
10004194:	2e21                	jal	100044ac <vListInitialise>
    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
10004196:	fec42783          	lw	a5,-20(s0)
1000419a:	0785                	addi	a5,a5,1
1000419c:	fef42623          	sw	a5,-20(s0)

100041a0 <.L271>:
100041a0:	fec42703          	lw	a4,-20(s0)
100041a4:	4799                	li	a5,6
100041a6:	fce7fbe3          	bgeu	a5,a4,1000417c <.L272>
    }

    vListInitialise( &xDelayedTaskList1 );
100041aa:	1001d7b7          	lui	a5,0x1001d
100041ae:	cf878513          	addi	a0,a5,-776 # 1001ccf8 <xDelayedTaskList1>
100041b2:	2ced                	jal	100044ac <vListInitialise>
    vListInitialise( &xDelayedTaskList2 );
100041b4:	1001d7b7          	lui	a5,0x1001d
100041b8:	d0c78513          	addi	a0,a5,-756 # 1001cd0c <xDelayedTaskList2>
100041bc:	2cc5                	jal	100044ac <vListInitialise>
    vListInitialise( &xPendingReadyList );
100041be:	1001d7b7          	lui	a5,0x1001d
100041c2:	d2878513          	addi	a0,a5,-728 # 1001cd28 <xPendingReadyList>
100041c6:	24dd                	jal	100044ac <vListInitialise>

    #if ( INCLUDE_vTaskDelete == 1 )
    {
        vListInitialise( &xTasksWaitingTermination );
100041c8:	1001d7b7          	lui	a5,0x1001d
100041cc:	d3c78513          	addi	a0,a5,-708 # 1001cd3c <xTasksWaitingTermination>
100041d0:	2cf1                	jal	100044ac <vListInitialise>
    }
    #endif /* INCLUDE_vTaskDelete */

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        vListInitialise( &xSuspendedTaskList );
100041d2:	1001d7b7          	lui	a5,0x1001d
100041d6:	d5478513          	addi	a0,a5,-684 # 1001cd54 <xSuspendedTaskList>
100041da:	2cc9                	jal	100044ac <vListInitialise>
    }
    #endif /* INCLUDE_vTaskSuspend */

    /* Start with pxDelayedTaskList using list1 and the pxOverflowDelayedTaskList
     * using list2. */
    pxDelayedTaskList = &xDelayedTaskList1;
100041dc:	1001d7b7          	lui	a5,0x1001d
100041e0:	1001d737          	lui	a4,0x1001d
100041e4:	cf870713          	addi	a4,a4,-776 # 1001ccf8 <xDelayedTaskList1>
100041e8:	d2e7a023          	sw	a4,-736(a5) # 1001cd20 <pxDelayedTaskList>
    pxOverflowDelayedTaskList = &xDelayedTaskList2;
100041ec:	1001d7b7          	lui	a5,0x1001d
100041f0:	1001d737          	lui	a4,0x1001d
100041f4:	d0c70713          	addi	a4,a4,-756 # 1001cd0c <xDelayedTaskList2>
100041f8:	d2e7a223          	sw	a4,-732(a5) # 1001cd24 <pxOverflowDelayedTaskList>
}
100041fc:	0001                	nop
100041fe:	40f2                	lw	ra,28(sp)
10004200:	4462                	lw	s0,24(sp)
10004202:	6105                	addi	sp,sp,32
10004204:	8082                	ret

10004206 <prvCheckTasksWaitingTermination>:
/*-----------------------------------------------------------*/

static void prvCheckTasksWaitingTermination( void )
{
10004206:	1101                	addi	sp,sp,-32
10004208:	ce06                	sw	ra,28(sp)
1000420a:	cc22                	sw	s0,24(sp)
1000420c:	1000                	addi	s0,sp,32

1000420e <.LBB40>:
    {
        TCB_t * pxTCB;

        /* uxDeletedTasksWaitingCleanUp is used to prevent taskENTER_CRITICAL()
         * being called too often in the idle task. */
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
1000420e:	a051                	j	10004292 <.L274>

10004210 <.L276>:
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                taskENTER_CRITICAL();
10004210:	30047073          	csrci	mstatus,8
10004214:	1000d7b7          	lui	a5,0x1000d
10004218:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000421c:	00178713          	addi	a4,a5,1
10004220:	1000d7b7          	lui	a5,0x1000d
10004224:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
                {
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xTasksWaitingTermination ) );
10004228:	1001d7b7          	lui	a5,0x1001d
1000422c:	d3c78793          	addi	a5,a5,-708 # 1001cd3c <xTasksWaitingTermination>
10004230:	47dc                	lw	a5,12(a5)
10004232:	47dc                	lw	a5,12(a5)
10004234:	fef42623          	sw	a5,-20(s0)
                        ( void ) uxListRemove( &( pxTCB->xStateListItem ) );
10004238:	fec42783          	lw	a5,-20(s0)
1000423c:	0791                	addi	a5,a5,4
1000423e:	853e                	mv	a0,a5
10004240:	26ed                	jal	1000462a <uxListRemove>
                        --uxCurrentNumberOfTasks;
10004242:	1001d7b7          	lui	a5,0x1001d
10004246:	d687a783          	lw	a5,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
1000424a:	fff78713          	addi	a4,a5,-1
1000424e:	1001d7b7          	lui	a5,0x1001d
10004252:	d6e7a423          	sw	a4,-664(a5) # 1001cd68 <uxCurrentNumberOfTasks>
                        --uxDeletedTasksWaitingCleanUp;
10004256:	1001d7b7          	lui	a5,0x1001d
1000425a:	d507a783          	lw	a5,-688(a5) # 1001cd50 <uxDeletedTasksWaitingCleanUp>
1000425e:	fff78713          	addi	a4,a5,-1
10004262:	1001d7b7          	lui	a5,0x1001d
10004266:	d4e7a823          	sw	a4,-688(a5) # 1001cd50 <uxDeletedTasksWaitingCleanUp>
                    }
                }
                taskEXIT_CRITICAL();
1000426a:	1000d7b7          	lui	a5,0x1000d
1000426e:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004272:	fff78713          	addi	a4,a5,-1
10004276:	1000d7b7          	lui	a5,0x1000d
1000427a:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
1000427e:	1000d7b7          	lui	a5,0x1000d
10004282:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004286:	e399                	bnez	a5,1000428c <.L275>
10004288:	30046073          	csrsi	mstatus,8

1000428c <.L275>:

                prvDeleteTCB( pxTCB );
1000428c:	fec42503          	lw	a0,-20(s0)
10004290:	2821                	jal	100042a8 <prvDeleteTCB>

10004292 <.L274>:
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10004292:	1001d7b7          	lui	a5,0x1001d
10004296:	d507a783          	lw	a5,-688(a5) # 1001cd50 <uxDeletedTasksWaitingCleanUp>
1000429a:	fbbd                	bnez	a5,10004210 <.L276>

1000429c <.LBE40>:
            }
            #endif /* #if( configNUMBER_OF_CORES == 1 ) */
        }
    }
    #endif /* INCLUDE_vTaskDelete */
}
1000429c:	0001                	nop
1000429e:	0001                	nop
100042a0:	40f2                	lw	ra,28(sp)
100042a2:	4462                	lw	s0,24(sp)
100042a4:	6105                	addi	sp,sp,32
100042a6:	8082                	ret

100042a8 <prvDeleteTCB>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    static void prvDeleteTCB( TCB_t * pxTCB )
    {
100042a8:	1101                	addi	sp,sp,-32
100042aa:	ce06                	sw	ra,28(sp)
100042ac:	cc22                	sw	s0,24(sp)
100042ae:	1000                	addi	s0,sp,32
100042b0:	fea42623          	sw	a0,-20(s0)

        #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) && ( portUSING_MPU_WRAPPERS == 0 ) )
        {
            /* The task can only have been allocated dynamically - free both
             * the stack and TCB. */
            vPortFreeStack( pxTCB->pxStack );
100042b4:	fec42783          	lw	a5,-20(s0)
100042b8:	5b9c                	lw	a5,48(a5)
100042ba:	853e                	mv	a0,a5
100042bc:	96ffe0ef          	jal	10002c2a <vPortFree>
            vPortFree( pxTCB );
100042c0:	fec42503          	lw	a0,-20(s0)
100042c4:	967fe0ef          	jal	10002c2a <vPortFree>
                configASSERT( pxTCB->ucStaticallyAllocated == tskSTATICALLY_ALLOCATED_STACK_AND_TCB );
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
    }
100042c8:	0001                	nop
100042ca:	40f2                	lw	ra,28(sp)
100042cc:	4462                	lw	s0,24(sp)
100042ce:	6105                	addi	sp,sp,32
100042d0:	8082                	ret

100042d2 <prvResetNextTaskUnblockTime>:

#endif /* INCLUDE_vTaskDelete */
/*-----------------------------------------------------------*/

static void prvResetNextTaskUnblockTime( void )
{
100042d2:	1141                	addi	sp,sp,-16
100042d4:	c606                	sw	ra,12(sp)
100042d6:	c422                	sw	s0,8(sp)
100042d8:	0800                	addi	s0,sp,16
    if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
100042da:	1001d7b7          	lui	a5,0x1001d
100042de:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
100042e2:	439c                	lw	a5,0(a5)
100042e4:	e799                	bnez	a5,100042f2 <.L304>
    {
        /* The new current delayed list is empty.  Set xNextTaskUnblockTime to
         * the maximum possible value so it is  extremely unlikely that the
         * if( xTickCount >= xNextTaskUnblockTime ) test will pass until
         * there is an item in the delayed list. */
        xNextTaskUnblockTime = portMAX_DELAY;
100042e6:	1001d7b7          	lui	a5,0x1001d
100042ea:	577d                	li	a4,-1
100042ec:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
         * the item at the head of the delayed list.  This is the time at
         * which the task at the head of the delayed list should be removed
         * from the Blocked state. */
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
    }
}
100042f0:	a819                	j	10004306 <.L306>

100042f2 <.L304>:
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
100042f2:	1001d7b7          	lui	a5,0x1001d
100042f6:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
100042fa:	47dc                	lw	a5,12(a5)
100042fc:	4398                	lw	a4,0(a5)
100042fe:	1001d7b7          	lui	a5,0x1001d
10004302:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>

10004306 <.L306>:
}
10004306:	0001                	nop
10004308:	40b2                	lw	ra,12(sp)
1000430a:	4422                	lw	s0,8(sp)
1000430c:	0141                	addi	sp,sp,16
1000430e:	8082                	ret

10004310 <xTaskGetCurrentTaskHandle>:

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_RECURSIVE_MUTEXES == 1 ) ) || ( configNUMBER_OF_CORES > 1 )

    #if ( configNUMBER_OF_CORES == 1 )
        TaskHandle_t xTaskGetCurrentTaskHandle( void )
        {
10004310:	1101                	addi	sp,sp,-32
10004312:	ce06                	sw	ra,28(sp)
10004314:	cc22                	sw	s0,24(sp)
10004316:	1000                	addi	s0,sp,32
            traceENTER_xTaskGetCurrentTaskHandle();

            /* A critical section is not required as this is not called from
             * an interrupt and the current TCB will always be the same for any
             * individual execution thread. */
            xReturn = pxCurrentTCB;
10004318:	1001d7b7          	lui	a5,0x1001d
1000431c:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10004320:	fef42623          	sw	a5,-20(s0)

            traceRETURN_xTaskGetCurrentTaskHandle( xReturn );

            return xReturn;
10004324:	fec42783          	lw	a5,-20(s0)
        }
10004328:	853e                	mv	a0,a5
1000432a:	40f2                	lw	ra,28(sp)
1000432c:	4462                	lw	s0,24(sp)
1000432e:	6105                	addi	sp,sp,32
10004330:	8082                	ret

10004332 <prvAddCurrentTaskToDelayedList>:
#endif /* if ( ( configGENERATE_RUN_TIME_STATS == 1 ) && ( INCLUDE_xTaskGetIdleTaskHandle == 1 ) ) */
/*-----------------------------------------------------------*/

static void prvAddCurrentTaskToDelayedList( TickType_t xTicksToWait,
                                            const BaseType_t xCanBlockIndefinitely )
{
10004332:	7139                	addi	sp,sp,-64
10004334:	de06                	sw	ra,60(sp)
10004336:	dc22                	sw	s0,56(sp)
10004338:	0080                	addi	s0,sp,64
1000433a:	fca42623          	sw	a0,-52(s0)
1000433e:	fcb42423          	sw	a1,-56(s0)
    TickType_t xTimeToWake;
    const TickType_t xConstTickCount = xTickCount;
10004342:	1001d7b7          	lui	a5,0x1001d
10004346:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <xTickCount>
1000434a:	fef42623          	sw	a5,-20(s0)
    List_t * const pxDelayedList = pxDelayedTaskList;
1000434e:	1001d7b7          	lui	a5,0x1001d
10004352:	d207a783          	lw	a5,-736(a5) # 1001cd20 <pxDelayedTaskList>
10004356:	fef42423          	sw	a5,-24(s0)
    List_t * const pxOverflowDelayedList = pxOverflowDelayedTaskList;
1000435a:	1001d7b7          	lui	a5,0x1001d
1000435e:	d247a783          	lw	a5,-732(a5) # 1001cd24 <pxOverflowDelayedTaskList>
10004362:	fef42223          	sw	a5,-28(s0)
    #if ( INCLUDE_xTaskAbortDelay == 1 )
    {
        /* About to enter a delayed list, so ensure the ucDelayAborted flag is
         * reset to pdFALSE so it can be detected as having been set to pdTRUE
         * when the task leaves the Blocked state. */
        pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10004366:	1001d7b7          	lui	a5,0x1001d
1000436a:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000436e:	04078ca3          	sb	zero,89(a5)
    }
    #endif

    /* Remove the task from the ready list before adding it to the blocked list
     * as the same list item is used for both lists. */
    if( uxListRemove( &( pxCurrentTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10004372:	1001d7b7          	lui	a5,0x1001d
10004376:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000437a:	0791                	addi	a5,a5,4
1000437c:	853e                	mv	a0,a5
1000437e:	2475                	jal	1000462a <uxListRemove>
10004380:	87aa                	mv	a5,a0
10004382:	e785                	bnez	a5,100043aa <.L418>
    {
        /* The current task must be in a ready list, so there is no need to
         * check, and the port reset macro can be called directly. */
        portRESET_READY_PRIORITY( pxCurrentTCB->uxPriority, uxTopReadyPriority );
10004384:	1001d7b7          	lui	a5,0x1001d
10004388:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000438c:	57dc                	lw	a5,44(a5)
1000438e:	4705                	li	a4,1
10004390:	00f717b3          	sll	a5,a4,a5
10004394:	fff7c713          	not	a4,a5
10004398:	1001d7b7          	lui	a5,0x1001d
1000439c:	d707a783          	lw	a5,-656(a5) # 1001cd70 <uxTopReadyPriority>
100043a0:	8f7d                	and	a4,a4,a5
100043a2:	1001d7b7          	lui	a5,0x1001d
100043a6:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <uxTopReadyPriority>

100043aa <.L418>:
        mtCOVERAGE_TEST_MARKER();
    }

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        if( ( xTicksToWait == portMAX_DELAY ) && ( xCanBlockIndefinitely != pdFALSE ) )
100043aa:	fcc42703          	lw	a4,-52(s0)
100043ae:	57fd                	li	a5,-1
100043b0:	08f71463          	bne	a4,a5,10004438 <.L419>
100043b4:	fc842783          	lw	a5,-56(s0)
100043b8:	c3c1                	beqz	a5,10004438 <.L419>

100043ba <.LBB53>:
        {
            /* Add the task to the suspended task list instead of a delayed task
             * list to ensure it is not woken by a timing event.  It will block
             * indefinitely. */
            listINSERT_END( &xSuspendedTaskList, &( pxCurrentTCB->xStateListItem ) );
100043ba:	1001d7b7          	lui	a5,0x1001d
100043be:	d5478793          	addi	a5,a5,-684 # 1001cd54 <xSuspendedTaskList>
100043c2:	43dc                	lw	a5,4(a5)
100043c4:	fef42023          	sw	a5,-32(s0)
100043c8:	1001d7b7          	lui	a5,0x1001d
100043cc:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100043d0:	fe042703          	lw	a4,-32(s0)
100043d4:	c798                	sw	a4,8(a5)
100043d6:	1001d7b7          	lui	a5,0x1001d
100043da:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
100043de:	fe042703          	lw	a4,-32(s0)
100043e2:	4718                	lw	a4,8(a4)
100043e4:	c7d8                	sw	a4,12(a5)
100043e6:	1001d7b7          	lui	a5,0x1001d
100043ea:	c687a703          	lw	a4,-920(a5) # 1001cc68 <pxCurrentTCB>
100043ee:	fe042783          	lw	a5,-32(s0)
100043f2:	479c                	lw	a5,8(a5)
100043f4:	0711                	addi	a4,a4,4
100043f6:	c3d8                	sw	a4,4(a5)
100043f8:	1001d7b7          	lui	a5,0x1001d
100043fc:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10004400:	00478713          	addi	a4,a5,4
10004404:	fe042783          	lw	a5,-32(s0)
10004408:	c798                	sw	a4,8(a5)
1000440a:	1001d7b7          	lui	a5,0x1001d
1000440e:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10004412:	1001d737          	lui	a4,0x1001d
10004416:	d5470713          	addi	a4,a4,-684 # 1001cd54 <xSuspendedTaskList>
1000441a:	cbd8                	sw	a4,20(a5)
1000441c:	1001d7b7          	lui	a5,0x1001d
10004420:	d5478793          	addi	a5,a5,-684 # 1001cd54 <xSuspendedTaskList>
10004424:	439c                	lw	a5,0(a5)
10004426:	00178713          	addi	a4,a5,1
1000442a:	1001d7b7          	lui	a5,0x1001d
1000442e:	d5478793          	addi	a5,a5,-684 # 1001cd54 <xSuspendedTaskList>
10004432:	c398                	sw	a4,0(a5)

10004434 <.LBE53>:
10004434:	0001                	nop

        /* Avoid compiler warning when INCLUDE_vTaskSuspend is not 1. */
        ( void ) xCanBlockIndefinitely;
    }
    #endif /* INCLUDE_vTaskSuspend */
}
10004436:	a0b5                	j	100044a2 <.L422>

10004438 <.L419>:
            xTimeToWake = xConstTickCount + xTicksToWait;
10004438:	fec42703          	lw	a4,-20(s0)
1000443c:	fcc42783          	lw	a5,-52(s0)
10004440:	97ba                	add	a5,a5,a4
10004442:	fcf42e23          	sw	a5,-36(s0)
            listSET_LIST_ITEM_VALUE( &( pxCurrentTCB->xStateListItem ), xTimeToWake );
10004446:	1001d7b7          	lui	a5,0x1001d
1000444a:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000444e:	fdc42703          	lw	a4,-36(s0)
10004452:	c3d8                	sw	a4,4(a5)
            if( xTimeToWake < xConstTickCount )
10004454:	fdc42703          	lw	a4,-36(s0)
10004458:	fec42783          	lw	a5,-20(s0)
1000445c:	00f77c63          	bgeu	a4,a5,10004474 <.L421>
                vListInsert( pxOverflowDelayedList, &( pxCurrentTCB->xStateListItem ) );
10004460:	1001d7b7          	lui	a5,0x1001d
10004464:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
10004468:	0791                	addi	a5,a5,4
1000446a:	85be                	mv	a1,a5
1000446c:	fe442503          	lw	a0,-28(s0)
10004470:	2a11                	jal	10004584 <vListInsert>
}
10004472:	a805                	j	100044a2 <.L422>

10004474 <.L421>:
                vListInsert( pxDelayedList, &( pxCurrentTCB->xStateListItem ) );
10004474:	1001d7b7          	lui	a5,0x1001d
10004478:	c687a783          	lw	a5,-920(a5) # 1001cc68 <pxCurrentTCB>
1000447c:	0791                	addi	a5,a5,4
1000447e:	85be                	mv	a1,a5
10004480:	fe842503          	lw	a0,-24(s0)
10004484:	2201                	jal	10004584 <vListInsert>
                if( xTimeToWake < xNextTaskUnblockTime )
10004486:	1001d7b7          	lui	a5,0x1001d
1000448a:	d887a783          	lw	a5,-632(a5) # 1001cd88 <xNextTaskUnblockTime>
1000448e:	fdc42703          	lw	a4,-36(s0)
10004492:	00f77863          	bgeu	a4,a5,100044a2 <.L422>
                    xNextTaskUnblockTime = xTimeToWake;
10004496:	1001d7b7          	lui	a5,0x1001d
1000449a:	fdc42703          	lw	a4,-36(s0)
1000449e:	d8e7a423          	sw	a4,-632(a5) # 1001cd88 <xNextTaskUnblockTime>

100044a2 <.L422>:
}
100044a2:	0001                	nop
100044a4:	50f2                	lw	ra,60(sp)
100044a6:	5462                	lw	s0,56(sp)
100044a8:	6121                	addi	sp,sp,64
100044aa:	8082                	ret

100044ac <vListInitialise>:
/*-----------------------------------------------------------
* PUBLIC LIST API documented in list.h
*----------------------------------------------------------*/

void vListInitialise( List_t * const pxList )
{
100044ac:	1101                	addi	sp,sp,-32
100044ae:	ce06                	sw	ra,28(sp)
100044b0:	cc22                	sw	s0,24(sp)
100044b2:	1000                	addi	s0,sp,32
100044b4:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialise( pxList );

    /* The list structure contains a list item which is used to mark the
     * end of the list.  To initialise the list the list end is inserted
     * as the only list entry. */
    pxList->pxIndex = ( ListItem_t * ) &( pxList->xListEnd );
100044b8:	fec42783          	lw	a5,-20(s0)
100044bc:	00878713          	addi	a4,a5,8
100044c0:	fec42783          	lw	a5,-20(s0)
100044c4:	c3d8                	sw	a4,4(a5)

    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );

    /* The list end value is the highest possible value in the list to
     * ensure it remains at the end of the list. */
    pxList->xListEnd.xItemValue = portMAX_DELAY;
100044c6:	fec42783          	lw	a5,-20(s0)
100044ca:	577d                	li	a4,-1
100044cc:	c798                	sw	a4,8(a5)

    /* The list end next and previous pointers point to itself so we know
     * when the list is empty. */
    pxList->xListEnd.pxNext = ( ListItem_t * ) &( pxList->xListEnd );
100044ce:	fec42783          	lw	a5,-20(s0)
100044d2:	00878713          	addi	a4,a5,8
100044d6:	fec42783          	lw	a5,-20(s0)
100044da:	c7d8                	sw	a4,12(a5)
    pxList->xListEnd.pxPrevious = ( ListItem_t * ) &( pxList->xListEnd );
100044dc:	fec42783          	lw	a5,-20(s0)
100044e0:	00878713          	addi	a4,a5,8
100044e4:	fec42783          	lw	a5,-20(s0)
100044e8:	cb98                	sw	a4,16(a5)
        pxList->xListEnd.pxContainer = NULL;
        listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );
    }
    #endif

    pxList->uxNumberOfItems = ( UBaseType_t ) 0U;
100044ea:	fec42783          	lw	a5,-20(s0)
100044ee:	0007a023          	sw	zero,0(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_LIST_INTEGRITY_CHECK_1_VALUE( pxList );
    listSET_LIST_INTEGRITY_CHECK_2_VALUE( pxList );

    traceRETURN_vListInitialise();
}
100044f2:	0001                	nop
100044f4:	40f2                	lw	ra,28(sp)
100044f6:	4462                	lw	s0,24(sp)
100044f8:	6105                	addi	sp,sp,32
100044fa:	8082                	ret

100044fc <vListInitialiseItem>:
/*-----------------------------------------------------------*/

void vListInitialiseItem( ListItem_t * const pxItem )
{
100044fc:	1101                	addi	sp,sp,-32
100044fe:	ce06                	sw	ra,28(sp)
10004500:	cc22                	sw	s0,24(sp)
10004502:	1000                	addi	s0,sp,32
10004504:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialiseItem( pxItem );

    /* Make sure the list item is not recorded as being on a list. */
    pxItem->pxContainer = NULL;
10004508:	fec42783          	lw	a5,-20(s0)
1000450c:	0007a823          	sw	zero,16(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );
    listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );

    traceRETURN_vListInitialiseItem();
}
10004510:	0001                	nop
10004512:	40f2                	lw	ra,28(sp)
10004514:	4462                	lw	s0,24(sp)
10004516:	6105                	addi	sp,sp,32
10004518:	8082                	ret

1000451a <vListInsertEnd>:
/*-----------------------------------------------------------*/

void vListInsertEnd( List_t * const pxList,
                     ListItem_t * const pxNewListItem )
{
1000451a:	7179                	addi	sp,sp,-48
1000451c:	d606                	sw	ra,44(sp)
1000451e:	d422                	sw	s0,40(sp)
10004520:	1800                	addi	s0,sp,48
10004522:	fca42e23          	sw	a0,-36(s0)
10004526:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * const pxIndex = pxList->pxIndex;
1000452a:	fdc42783          	lw	a5,-36(s0)
1000452e:	43dc                	lw	a5,4(a5)
10004530:	fef42623          	sw	a5,-20(s0)
    listTEST_LIST_ITEM_INTEGRITY( pxNewListItem );

    /* Insert a new list item into pxList, but rather than sort the list,
     * makes the new list item the last item to be removed by a call to
     * listGET_OWNER_OF_NEXT_ENTRY(). */
    pxNewListItem->pxNext = pxIndex;
10004534:	fd842783          	lw	a5,-40(s0)
10004538:	fec42703          	lw	a4,-20(s0)
1000453c:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxPrevious = pxIndex->pxPrevious;
1000453e:	fec42783          	lw	a5,-20(s0)
10004542:	4798                	lw	a4,8(a5)
10004544:	fd842783          	lw	a5,-40(s0)
10004548:	c798                	sw	a4,8(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    pxIndex->pxPrevious->pxNext = pxNewListItem;
1000454a:	fec42783          	lw	a5,-20(s0)
1000454e:	479c                	lw	a5,8(a5)
10004550:	fd842703          	lw	a4,-40(s0)
10004554:	c3d8                	sw	a4,4(a5)
    pxIndex->pxPrevious = pxNewListItem;
10004556:	fec42783          	lw	a5,-20(s0)
1000455a:	fd842703          	lw	a4,-40(s0)
1000455e:	c798                	sw	a4,8(a5)

    /* Remember which list the item is in. */
    pxNewListItem->pxContainer = pxList;
10004560:	fd842783          	lw	a5,-40(s0)
10004564:	fdc42703          	lw	a4,-36(s0)
10004568:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
1000456a:	fdc42783          	lw	a5,-36(s0)
1000456e:	439c                	lw	a5,0(a5)
10004570:	00178713          	addi	a4,a5,1
10004574:	fdc42783          	lw	a5,-36(s0)
10004578:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsertEnd();
}
1000457a:	0001                	nop
1000457c:	50b2                	lw	ra,44(sp)
1000457e:	5422                	lw	s0,40(sp)
10004580:	6145                	addi	sp,sp,48
10004582:	8082                	ret

10004584 <vListInsert>:
/*-----------------------------------------------------------*/

void vListInsert( List_t * const pxList,
                  ListItem_t * const pxNewListItem )
{
10004584:	7179                	addi	sp,sp,-48
10004586:	d606                	sw	ra,44(sp)
10004588:	d422                	sw	s0,40(sp)
1000458a:	1800                	addi	s0,sp,48
1000458c:	fca42e23          	sw	a0,-36(s0)
10004590:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * pxIterator;
    const TickType_t xValueOfInsertion = pxNewListItem->xItemValue;
10004594:	fd842783          	lw	a5,-40(s0)
10004598:	439c                	lw	a5,0(a5)
1000459a:	fef42423          	sw	a5,-24(s0)
     * new list item should be placed after it.  This ensures that TCBs which are
     * stored in ready lists (all of which have the same xItemValue value) get a
     * share of the CPU.  However, if the xItemValue is the same as the back marker
     * the iteration loop below will not end.  Therefore the value is checked
     * first, and the algorithm slightly modified if necessary. */
    if( xValueOfInsertion == portMAX_DELAY )
1000459e:	fe842703          	lw	a4,-24(s0)
100045a2:	57fd                	li	a5,-1
100045a4:	00f71863          	bne	a4,a5,100045b4 <.L5>
    {
        pxIterator = pxList->xListEnd.pxPrevious;
100045a8:	fdc42783          	lw	a5,-36(s0)
100045ac:	4b9c                	lw	a5,16(a5)
100045ae:	fef42623          	sw	a5,-20(s0)
100045b2:	a025                	j	100045da <.L6>

100045b4 <.L5>:
        *   5) If the FreeRTOS port supports interrupt nesting then ensure that
        *      the priority of the tick interrupt is at or below
        *      configMAX_SYSCALL_INTERRUPT_PRIORITY.
        **********************************************************************/

        for( pxIterator = ( ListItem_t * ) &( pxList->xListEnd ); pxIterator->pxNext->xItemValue <= xValueOfInsertion; pxIterator = pxIterator->pxNext )
100045b4:	fdc42783          	lw	a5,-36(s0)
100045b8:	07a1                	addi	a5,a5,8
100045ba:	fef42623          	sw	a5,-20(s0)
100045be:	a031                	j	100045ca <.L7>

100045c0 <.L8>:
100045c0:	fec42783          	lw	a5,-20(s0)
100045c4:	43dc                	lw	a5,4(a5)
100045c6:	fef42623          	sw	a5,-20(s0)

100045ca <.L7>:
100045ca:	fec42783          	lw	a5,-20(s0)
100045ce:	43dc                	lw	a5,4(a5)
100045d0:	439c                	lw	a5,0(a5)
100045d2:	fe842703          	lw	a4,-24(s0)
100045d6:	fef775e3          	bgeu	a4,a5,100045c0 <.L8>

100045da <.L6>:
             * IF YOU FIND YOUR CODE STUCK HERE, SEE THE NOTE JUST ABOVE.
             */
        }
    }

    pxNewListItem->pxNext = pxIterator->pxNext;
100045da:	fec42783          	lw	a5,-20(s0)
100045de:	43d8                	lw	a4,4(a5)
100045e0:	fd842783          	lw	a5,-40(s0)
100045e4:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxNext->pxPrevious = pxNewListItem;
100045e6:	fd842783          	lw	a5,-40(s0)
100045ea:	43dc                	lw	a5,4(a5)
100045ec:	fd842703          	lw	a4,-40(s0)
100045f0:	c798                	sw	a4,8(a5)
    pxNewListItem->pxPrevious = pxIterator;
100045f2:	fd842783          	lw	a5,-40(s0)
100045f6:	fec42703          	lw	a4,-20(s0)
100045fa:	c798                	sw	a4,8(a5)
    pxIterator->pxNext = pxNewListItem;
100045fc:	fec42783          	lw	a5,-20(s0)
10004600:	fd842703          	lw	a4,-40(s0)
10004604:	c3d8                	sw	a4,4(a5)

    /* Remember which list the item is in.  This allows fast removal of the
     * item later. */
    pxNewListItem->pxContainer = pxList;
10004606:	fd842783          	lw	a5,-40(s0)
1000460a:	fdc42703          	lw	a4,-36(s0)
1000460e:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10004610:	fdc42783          	lw	a5,-36(s0)
10004614:	439c                	lw	a5,0(a5)
10004616:	00178713          	addi	a4,a5,1
1000461a:	fdc42783          	lw	a5,-36(s0)
1000461e:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsert();
}
10004620:	0001                	nop
10004622:	50b2                	lw	ra,44(sp)
10004624:	5422                	lw	s0,40(sp)
10004626:	6145                	addi	sp,sp,48
10004628:	8082                	ret

1000462a <uxListRemove>:
/*-----------------------------------------------------------*/


UBaseType_t uxListRemove( ListItem_t * const pxItemToRemove )
{
1000462a:	7179                	addi	sp,sp,-48
1000462c:	d606                	sw	ra,44(sp)
1000462e:	d422                	sw	s0,40(sp)
10004630:	1800                	addi	s0,sp,48
10004632:	fca42e23          	sw	a0,-36(s0)
    /* The list item knows which list it is in.  Obtain the list from the list
     * item. */
    List_t * const pxList = pxItemToRemove->pxContainer;
10004636:	fdc42783          	lw	a5,-36(s0)
1000463a:	4b9c                	lw	a5,16(a5)
1000463c:	fef42623          	sw	a5,-20(s0)

    traceENTER_uxListRemove( pxItemToRemove );

    pxItemToRemove->pxNext->pxPrevious = pxItemToRemove->pxPrevious;
10004640:	fdc42783          	lw	a5,-36(s0)
10004644:	43dc                	lw	a5,4(a5)
10004646:	fdc42703          	lw	a4,-36(s0)
1000464a:	4718                	lw	a4,8(a4)
1000464c:	c798                	sw	a4,8(a5)
    pxItemToRemove->pxPrevious->pxNext = pxItemToRemove->pxNext;
1000464e:	fdc42783          	lw	a5,-36(s0)
10004652:	479c                	lw	a5,8(a5)
10004654:	fdc42703          	lw	a4,-36(s0)
10004658:	4358                	lw	a4,4(a4)
1000465a:	c3d8                	sw	a4,4(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    /* Make sure the index is left pointing to a valid item. */
    if( pxList->pxIndex == pxItemToRemove )
1000465c:	fec42783          	lw	a5,-20(s0)
10004660:	43dc                	lw	a5,4(a5)
10004662:	fdc42703          	lw	a4,-36(s0)
10004666:	00f71863          	bne	a4,a5,10004676 <.L10>
    {
        pxList->pxIndex = pxItemToRemove->pxPrevious;
1000466a:	fdc42783          	lw	a5,-36(s0)
1000466e:	4798                	lw	a4,8(a5)
10004670:	fec42783          	lw	a5,-20(s0)
10004674:	c3d8                	sw	a4,4(a5)

10004676 <.L10>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxItemToRemove->pxContainer = NULL;
10004676:	fdc42783          	lw	a5,-36(s0)
1000467a:	0007a823          	sw	zero,16(a5)
    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems - 1U );
1000467e:	fec42783          	lw	a5,-20(s0)
10004682:	439c                	lw	a5,0(a5)
10004684:	fff78713          	addi	a4,a5,-1
10004688:	fec42783          	lw	a5,-20(s0)
1000468c:	c398                	sw	a4,0(a5)

    traceRETURN_uxListRemove( pxList->uxNumberOfItems );

    return pxList->uxNumberOfItems;
1000468e:	fec42783          	lw	a5,-20(s0)
10004692:	439c                	lw	a5,0(a5)
}
10004694:	853e                	mv	a0,a5
10004696:	50b2                	lw	ra,44(sp)
10004698:	5422                	lw	s0,40(sp)
1000469a:	6145                	addi	sp,sp,48
1000469c:	8082                	ret

1000469e <xTimerCreateTimerTask>:
                                       TimerCallbackFunction_t pxCallbackFunction,
                                       Timer_t * pxNewTimer ) PRIVILEGED_FUNCTION;
/*-----------------------------------------------------------*/

    BaseType_t xTimerCreateTimerTask( void )
    {
1000469e:	1101                	addi	sp,sp,-32
100046a0:	ce06                	sw	ra,28(sp)
100046a2:	cc22                	sw	s0,24(sp)
100046a4:	1000                	addi	s0,sp,32
        BaseType_t xReturn = pdFAIL;
100046a6:	fe042623          	sw	zero,-20(s0)

        /* This function is called when the scheduler is started if
         * configUSE_TIMERS is set to 1.  Check that the infrastructure used by the
         * timer service task has been created/initialised.  If timers have already
         * been created then the initialisation will already have been performed. */
        prvCheckForValidListAndQueue();
100046aa:	2ba9                	jal	10004c04 <prvCheckForValidListAndQueue>

        if( xTimerQueue != NULL )
100046ac:	1001d7b7          	lui	a5,0x1001d
100046b0:	dc47a783          	lw	a5,-572(a5) # 1001cdc4 <xTimerQueue>
100046b4:	c78d                	beqz	a5,100046de <.L2>
                        xReturn = pdPASS;
                    }
                }
                #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
                {
                    xReturn = xTaskCreate( &prvTimerTask,
100046b6:	1001d7b7          	lui	a5,0x1001d
100046ba:	dc878793          	addi	a5,a5,-568 # 1001cdc8 <xTimerTaskHandle>
100046be:	4719                	li	a4,6
100046c0:	4681                	li	a3,0
100046c2:	06e00613          	li	a2,110
100046c6:	1000b5b7          	lui	a1,0x1000b
100046ca:	9a058593          	addi	a1,a1,-1632 # 1000a9a0 <.LC0>
100046ce:	10004537          	lui	a0,0x10004
100046d2:	7bc50513          	addi	a0,a0,1980 # 100047bc <prvTimerTask>
100046d6:	8c7fe0ef          	jal	10002f9c <xTaskCreate>
100046da:	fea42623          	sw	a0,-20(s0)

100046de <.L2>:

        configASSERT( xReturn );

        traceRETURN_xTimerCreateTimerTask( xReturn );

        return xReturn;
100046de:	fec42783          	lw	a5,-20(s0)
    }
100046e2:	853e                	mv	a0,a5
100046e4:	40f2                	lw	ra,28(sp)
100046e6:	4462                	lw	s0,24(sp)
100046e8:	6105                	addi	sp,sp,32
100046ea:	8082                	ret

100046ec <prvReloadTimer>:
/*-----------------------------------------------------------*/

    static void prvReloadTimer( Timer_t * const pxTimer,
                                TickType_t xExpiredTime,
                                const TickType_t xTimeNow )
    {
100046ec:	1101                	addi	sp,sp,-32
100046ee:	ce06                	sw	ra,28(sp)
100046f0:	cc22                	sw	s0,24(sp)
100046f2:	1000                	addi	s0,sp,32
100046f4:	fea42623          	sw	a0,-20(s0)
100046f8:	feb42423          	sw	a1,-24(s0)
100046fc:	fec42223          	sw	a2,-28(s0)
        /* Insert the timer into the appropriate list for the next expiry time.
         * If the next expiry time has already passed, advance the expiry time,
         * call the callback function, and try again. */
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
10004700:	a839                	j	1000471e <.L38>

10004702 <.L39>:
        {
            /* Advance the expiry time. */
            xExpiredTime += pxTimer->xTimerPeriodInTicks;
10004702:	fec42783          	lw	a5,-20(s0)
10004706:	4f9c                	lw	a5,24(a5)
10004708:	fe842703          	lw	a4,-24(s0)
1000470c:	97ba                	add	a5,a5,a4
1000470e:	fef42423          	sw	a5,-24(s0)

            /* Call the timer callback. */
            traceTIMER_EXPIRED( pxTimer );
            pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10004712:	fec42783          	lw	a5,-20(s0)
10004716:	539c                	lw	a5,32(a5)
10004718:	fec42503          	lw	a0,-20(s0)
1000471c:	9782                	jalr	a5

1000471e <.L38>:
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
1000471e:	fec42783          	lw	a5,-20(s0)
10004722:	4f98                	lw	a4,24(a5)
10004724:	fe842783          	lw	a5,-24(s0)
10004728:	97ba                	add	a5,a5,a4
1000472a:	fe842683          	lw	a3,-24(s0)
1000472e:	fe442603          	lw	a2,-28(s0)
10004732:	85be                	mv	a1,a5
10004734:	fec42503          	lw	a0,-20(s0)
10004738:	2ac5                	jal	10004928 <prvInsertTimerInActiveList>
1000473a:	87aa                	mv	a5,a0
1000473c:	f3f9                	bnez	a5,10004702 <.L39>
        }
    }
1000473e:	0001                	nop
10004740:	0001                	nop
10004742:	40f2                	lw	ra,28(sp)
10004744:	4462                	lw	s0,24(sp)
10004746:	6105                	addi	sp,sp,32
10004748:	8082                	ret

1000474a <prvProcessExpiredTimer>:
/*-----------------------------------------------------------*/

    static void prvProcessExpiredTimer( const TickType_t xNextExpireTime,
                                        const TickType_t xTimeNow )
    {
1000474a:	7179                	addi	sp,sp,-48
1000474c:	d606                	sw	ra,44(sp)
1000474e:	d422                	sw	s0,40(sp)
10004750:	1800                	addi	s0,sp,48
10004752:	fca42e23          	sw	a0,-36(s0)
10004756:	fcb42c23          	sw	a1,-40(s0)
        /* MISRA Ref 11.5.3 [Void pointer assignment] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
        /* coverity[misra_c_2012_rule_11_5_violation] */
        Timer_t * const pxTimer = ( Timer_t * ) listGET_OWNER_OF_HEAD_ENTRY( pxCurrentTimerList );
1000475a:	1001d7b7          	lui	a5,0x1001d
1000475e:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
10004762:	47dc                	lw	a5,12(a5)
10004764:	47dc                	lw	a5,12(a5)
10004766:	fef42623          	sw	a5,-20(s0)

        /* Remove the timer from the list of active timers.  A check has already
         * been performed to ensure the list is not empty. */

        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
1000476a:	fec42783          	lw	a5,-20(s0)
1000476e:	0791                	addi	a5,a5,4
10004770:	853e                	mv	a0,a5
10004772:	3d65                	jal	1000462a <uxListRemove>

        /* If the timer is an auto-reload timer then calculate the next
         * expiry time and re-insert the timer in the list of active timers. */
        if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10004774:	fec42783          	lw	a5,-20(s0)
10004778:	0287c783          	lbu	a5,40(a5)
1000477c:	8b91                	andi	a5,a5,4
1000477e:	cb89                	beqz	a5,10004790 <.L41>
        {
            prvReloadTimer( pxTimer, xNextExpireTime, xTimeNow );
10004780:	fd842603          	lw	a2,-40(s0)
10004784:	fdc42583          	lw	a1,-36(s0)
10004788:	fec42503          	lw	a0,-20(s0)
1000478c:	3785                	jal	100046ec <prvReloadTimer>
1000478e:	a821                	j	100047a6 <.L42>

10004790 <.L41>:
        }
        else
        {
            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004790:	fec42783          	lw	a5,-20(s0)
10004794:	0287c783          	lbu	a5,40(a5)
10004798:	9bf9                	andi	a5,a5,-2
1000479a:	0ff7f713          	zext.b	a4,a5
1000479e:	fec42783          	lw	a5,-20(s0)
100047a2:	02e78423          	sb	a4,40(a5)

100047a6 <.L42>:
        }

        /* Call the timer callback. */
        traceTIMER_EXPIRED( pxTimer );
        pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100047a6:	fec42783          	lw	a5,-20(s0)
100047aa:	539c                	lw	a5,32(a5)
100047ac:	fec42503          	lw	a0,-20(s0)
100047b0:	9782                	jalr	a5
    }
100047b2:	0001                	nop
100047b4:	50b2                	lw	ra,44(sp)
100047b6:	5422                	lw	s0,40(sp)
100047b8:	6145                	addi	sp,sp,48
100047ba:	8082                	ret

100047bc <prvTimerTask>:
/*-----------------------------------------------------------*/

    static portTASK_FUNCTION( prvTimerTask, pvParameters )
    {
100047bc:	7179                	addi	sp,sp,-48
100047be:	d606                	sw	ra,44(sp)
100047c0:	d422                	sw	s0,40(sp)
100047c2:	1800                	addi	s0,sp,48
100047c4:	fca42e23          	sw	a0,-36(s0)

100047c8 <.L44>:

        for( ; configCONTROL_INFINITE_LOOP(); )
        {
            /* Query the timers list to see if it contains any timers, and if so,
             * obtain the time at which the next timer will expire. */
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100047c8:	fe840793          	addi	a5,s0,-24
100047cc:	853e                	mv	a0,a5
100047ce:	2865                	jal	10004886 <prvGetNextExpireTime>
100047d0:	fea42623          	sw	a0,-20(s0)

            /* If a timer has expired, process it.  Otherwise, block this task
             * until either a timer does expire, or a command is received. */
            prvProcessTimerOrBlockTask( xNextExpireTime, xListWasEmpty );
100047d4:	fe842783          	lw	a5,-24(s0)
100047d8:	85be                	mv	a1,a5
100047da:	fec42503          	lw	a0,-20(s0)
100047de:	2021                	jal	100047e6 <prvProcessTimerOrBlockTask>

            /* Empty the command queue. */
            prvProcessReceivedCommands();
100047e0:	2ae5                	jal	100049d8 <prvProcessReceivedCommands>
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100047e2:	0001                	nop
100047e4:	b7d5                	j	100047c8 <.L44>

100047e6 <prvProcessTimerOrBlockTask>:
    }
/*-----------------------------------------------------------*/

    static void prvProcessTimerOrBlockTask( const TickType_t xNextExpireTime,
                                            BaseType_t xListWasEmpty )
    {
100047e6:	7179                	addi	sp,sp,-48
100047e8:	d606                	sw	ra,44(sp)
100047ea:	d422                	sw	s0,40(sp)
100047ec:	1800                	addi	s0,sp,48
100047ee:	fca42e23          	sw	a0,-36(s0)
100047f2:	fcb42c23          	sw	a1,-40(s0)
        TickType_t xTimeNow;
        BaseType_t xTimerListsWereSwitched;

        vTaskSuspendAll();
100047f6:	ddbfe0ef          	jal	100035d0 <vTaskSuspendAll>
            /* Obtain the time now to make an assessment as to whether the timer
             * has expired or not.  If obtaining the time causes the lists to switch
             * then don't process this timer as any timers that remained in the list
             * when the lists were switched will have been processed within the
             * prvSampleTimeNow() function. */
            xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
100047fa:	fe840793          	addi	a5,s0,-24
100047fe:	853e                	mv	a0,a5
10004800:	28d9                	jal	100048d6 <prvSampleTimeNow>
10004802:	fea42623          	sw	a0,-20(s0)

            if( xTimerListsWereSwitched == pdFALSE )
10004806:	fe842783          	lw	a5,-24(s0)
1000480a:	e7bd                	bnez	a5,10004878 <.L46>
            {
                /* The tick count has not overflowed, has the timer expired? */
                if( ( xListWasEmpty == pdFALSE ) && ( xNextExpireTime <= xTimeNow ) )
1000480c:	fd842783          	lw	a5,-40(s0)
10004810:	ef99                	bnez	a5,1000482e <.L47>
10004812:	fdc42703          	lw	a4,-36(s0)
10004816:	fec42783          	lw	a5,-20(s0)
1000481a:	00e7ea63          	bltu	a5,a4,1000482e <.L47>
                {
                    ( void ) xTaskResumeAll();
1000481e:	dd9fe0ef          	jal	100035f6 <xTaskResumeAll>
                    prvProcessExpiredTimer( xNextExpireTime, xTimeNow );
10004822:	fec42583          	lw	a1,-20(s0)
10004826:	fdc42503          	lw	a0,-36(s0)
1000482a:	3705                	jal	1000474a <prvProcessExpiredTimer>
            else
            {
                ( void ) xTaskResumeAll();
            }
        }
    }
1000482c:	a881                	j	1000487c <.L53>

1000482e <.L47>:
                    if( xListWasEmpty != pdFALSE )
1000482e:	fd842783          	lw	a5,-40(s0)
10004832:	cf81                	beqz	a5,1000484a <.L49>
                        xListWasEmpty = listLIST_IS_EMPTY( pxOverflowTimerList );
10004834:	1001d7b7          	lui	a5,0x1001d
10004838:	dc07a783          	lw	a5,-576(a5) # 1001cdc0 <pxOverflowTimerList>
1000483c:	439c                	lw	a5,0(a5)
1000483e:	e399                	bnez	a5,10004844 <.L50>
10004840:	4785                	li	a5,1
10004842:	a011                	j	10004846 <.L51>

10004844 <.L50>:
10004844:	4781                	li	a5,0

10004846 <.L51>:
10004846:	fcf42c23          	sw	a5,-40(s0)

1000484a <.L49>:
                    vQueueWaitForMessageRestricted( xTimerQueue, ( xNextExpireTime - xTimeNow ), xListWasEmpty );
1000484a:	1001d7b7          	lui	a5,0x1001d
1000484e:	dc47a683          	lw	a3,-572(a5) # 1001cdc4 <xTimerQueue>
10004852:	fdc42703          	lw	a4,-36(s0)
10004856:	fec42783          	lw	a5,-20(s0)
1000485a:	40f707b3          	sub	a5,a4,a5
1000485e:	fd842603          	lw	a2,-40(s0)
10004862:	85be                	mv	a1,a5
10004864:	8536                	mv	a0,a3
10004866:	355000ef          	jal	100053ba <vQueueWaitForMessageRestricted>
                    if( xTaskResumeAll() == pdFALSE )
1000486a:	d8dfe0ef          	jal	100035f6 <xTaskResumeAll>
1000486e:	87aa                	mv	a5,a0
10004870:	e791                	bnez	a5,1000487c <.L53>
                        taskYIELD_WITHIN_API();
10004872:	00000073          	ecall
    }
10004876:	a019                	j	1000487c <.L53>

10004878 <.L46>:
                ( void ) xTaskResumeAll();
10004878:	d7ffe0ef          	jal	100035f6 <xTaskResumeAll>

1000487c <.L53>:
    }
1000487c:	0001                	nop
1000487e:	50b2                	lw	ra,44(sp)
10004880:	5422                	lw	s0,40(sp)
10004882:	6145                	addi	sp,sp,48
10004884:	8082                	ret

10004886 <prvGetNextExpireTime>:
/*-----------------------------------------------------------*/

    static TickType_t prvGetNextExpireTime( BaseType_t * const pxListWasEmpty )
    {
10004886:	7179                	addi	sp,sp,-48
10004888:	d606                	sw	ra,44(sp)
1000488a:	d422                	sw	s0,40(sp)
1000488c:	1800                	addi	s0,sp,48
1000488e:	fca42e23          	sw	a0,-36(s0)
         * the timer with the nearest expiry time will expire.  If there are no
         * active timers then just set the next expire time to 0.  That will cause
         * this task to unblock when the tick count overflows, at which point the
         * timer lists will be switched and the next expiry time can be
         * re-assessed.  */
        *pxListWasEmpty = listLIST_IS_EMPTY( pxCurrentTimerList );
10004892:	1001d7b7          	lui	a5,0x1001d
10004896:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
1000489a:	439c                	lw	a5,0(a5)
1000489c:	e399                	bnez	a5,100048a2 <.L55>
1000489e:	4785                	li	a5,1
100048a0:	a011                	j	100048a4 <.L56>

100048a2 <.L55>:
100048a2:	4781                	li	a5,0

100048a4 <.L56>:
100048a4:	fdc42703          	lw	a4,-36(s0)
100048a8:	c31c                	sw	a5,0(a4)

        if( *pxListWasEmpty == pdFALSE )
100048aa:	fdc42783          	lw	a5,-36(s0)
100048ae:	439c                	lw	a5,0(a5)
100048b0:	eb91                	bnez	a5,100048c4 <.L57>
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
100048b2:	1001d7b7          	lui	a5,0x1001d
100048b6:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
100048ba:	47dc                	lw	a5,12(a5)
100048bc:	439c                	lw	a5,0(a5)
100048be:	fef42623          	sw	a5,-20(s0)
100048c2:	a019                	j	100048c8 <.L58>

100048c4 <.L57>:
        }
        else
        {
            /* Ensure the task unblocks when the tick count rolls over. */
            xNextExpireTime = ( TickType_t ) 0U;
100048c4:	fe042623          	sw	zero,-20(s0)

100048c8 <.L58>:
        }

        return xNextExpireTime;
100048c8:	fec42783          	lw	a5,-20(s0)
    }
100048cc:	853e                	mv	a0,a5
100048ce:	50b2                	lw	ra,44(sp)
100048d0:	5422                	lw	s0,40(sp)
100048d2:	6145                	addi	sp,sp,48
100048d4:	8082                	ret

100048d6 <prvSampleTimeNow>:
/*-----------------------------------------------------------*/

    static TickType_t prvSampleTimeNow( BaseType_t * const pxTimerListsWereSwitched )
    {
100048d6:	7179                	addi	sp,sp,-48
100048d8:	d606                	sw	ra,44(sp)
100048da:	d422                	sw	s0,40(sp)
100048dc:	1800                	addi	s0,sp,48
100048de:	fca42e23          	sw	a0,-36(s0)
        TickType_t xTimeNow;
        PRIVILEGED_DATA static TickType_t xLastTime = ( TickType_t ) 0U;

        xTimeNow = xTaskGetTickCount();
100048e2:	fd1fe0ef          	jal	100038b2 <xTaskGetTickCount>
100048e6:	fea42623          	sw	a0,-20(s0)

        if( xTimeNow < xLastTime )
100048ea:	1001d7b7          	lui	a5,0x1001d
100048ee:	dcc7a783          	lw	a5,-564(a5) # 1001cdcc <xLastTime.0>
100048f2:	fec42703          	lw	a4,-20(s0)
100048f6:	00f77863          	bgeu	a4,a5,10004906 <.L61>
        {
            prvSwitchTimerLists();
100048fa:	246d                	jal	10004ba4 <prvSwitchTimerLists>
            *pxTimerListsWereSwitched = pdTRUE;
100048fc:	fdc42783          	lw	a5,-36(s0)
10004900:	4705                	li	a4,1
10004902:	c398                	sw	a4,0(a5)
10004904:	a029                	j	1000490e <.L62>

10004906 <.L61>:
        }
        else
        {
            *pxTimerListsWereSwitched = pdFALSE;
10004906:	fdc42783          	lw	a5,-36(s0)
1000490a:	0007a023          	sw	zero,0(a5)

1000490e <.L62>:
        }

        xLastTime = xTimeNow;
1000490e:	1001d7b7          	lui	a5,0x1001d
10004912:	fec42703          	lw	a4,-20(s0)
10004916:	dce7a623          	sw	a4,-564(a5) # 1001cdcc <xLastTime.0>

        return xTimeNow;
1000491a:	fec42783          	lw	a5,-20(s0)
    }
1000491e:	853e                	mv	a0,a5
10004920:	50b2                	lw	ra,44(sp)
10004922:	5422                	lw	s0,40(sp)
10004924:	6145                	addi	sp,sp,48
10004926:	8082                	ret

10004928 <prvInsertTimerInActiveList>:

    static BaseType_t prvInsertTimerInActiveList( Timer_t * const pxTimer,
                                                  const TickType_t xNextExpiryTime,
                                                  const TickType_t xTimeNow,
                                                  const TickType_t xCommandTime )
    {
10004928:	7179                	addi	sp,sp,-48
1000492a:	d606                	sw	ra,44(sp)
1000492c:	d422                	sw	s0,40(sp)
1000492e:	1800                	addi	s0,sp,48
10004930:	fca42e23          	sw	a0,-36(s0)
10004934:	fcb42c23          	sw	a1,-40(s0)
10004938:	fcc42a23          	sw	a2,-44(s0)
1000493c:	fcd42823          	sw	a3,-48(s0)
        BaseType_t xProcessTimerNow = pdFALSE;
10004940:	fe042623          	sw	zero,-20(s0)

        listSET_LIST_ITEM_VALUE( &( pxTimer->xTimerListItem ), xNextExpiryTime );
10004944:	fdc42783          	lw	a5,-36(s0)
10004948:	fd842703          	lw	a4,-40(s0)
1000494c:	c3d8                	sw	a4,4(a5)
        listSET_LIST_ITEM_OWNER( &( pxTimer->xTimerListItem ), pxTimer );
1000494e:	fdc42783          	lw	a5,-36(s0)
10004952:	fdc42703          	lw	a4,-36(s0)
10004956:	cb98                	sw	a4,16(a5)

        if( xNextExpiryTime <= xTimeNow )
10004958:	fd842703          	lw	a4,-40(s0)
1000495c:	fd442783          	lw	a5,-44(s0)
10004960:	02e7eb63          	bltu	a5,a4,10004996 <.L65>
        {
            /* Has the expiry time elapsed between the command to start/reset a
             * timer was issued, and the time the command was processed? */
            if( ( ( TickType_t ) ( xTimeNow - xCommandTime ) ) >= pxTimer->xTimerPeriodInTicks )
10004964:	fd442703          	lw	a4,-44(s0)
10004968:	fd042783          	lw	a5,-48(s0)
1000496c:	8f1d                	sub	a4,a4,a5
1000496e:	fdc42783          	lw	a5,-36(s0)
10004972:	4f9c                	lw	a5,24(a5)
10004974:	00f76663          	bltu	a4,a5,10004980 <.L66>
            {
                /* The time between a command being issued and the command being
                 * processed actually exceeds the timers period.  */
                xProcessTimerNow = pdTRUE;
10004978:	4785                	li	a5,1
1000497a:	fef42623          	sw	a5,-20(s0)
1000497e:	a0b1                	j	100049ca <.L67>

10004980 <.L66>:
            }
            else
            {
                vListInsert( pxOverflowTimerList, &( pxTimer->xTimerListItem ) );
10004980:	1001d7b7          	lui	a5,0x1001d
10004984:	dc07a703          	lw	a4,-576(a5) # 1001cdc0 <pxOverflowTimerList>
10004988:	fdc42783          	lw	a5,-36(s0)
1000498c:	0791                	addi	a5,a5,4
1000498e:	85be                	mv	a1,a5
10004990:	853a                	mv	a0,a4
10004992:	3ecd                	jal	10004584 <vListInsert>
10004994:	a81d                	j	100049ca <.L67>

10004996 <.L65>:
            }
        }
        else
        {
            if( ( xTimeNow < xCommandTime ) && ( xNextExpiryTime >= xCommandTime ) )
10004996:	fd442703          	lw	a4,-44(s0)
1000499a:	fd042783          	lw	a5,-48(s0)
1000499e:	00f77c63          	bgeu	a4,a5,100049b6 <.L68>
100049a2:	fd842703          	lw	a4,-40(s0)
100049a6:	fd042783          	lw	a5,-48(s0)
100049aa:	00f76663          	bltu	a4,a5,100049b6 <.L68>
            {
                /* If, since the command was issued, the tick count has overflowed
                 * but the expiry time has not, then the timer must have already passed
                 * its expiry time and should be processed immediately. */
                xProcessTimerNow = pdTRUE;
100049ae:	4785                	li	a5,1
100049b0:	fef42623          	sw	a5,-20(s0)
100049b4:	a819                	j	100049ca <.L67>

100049b6 <.L68>:
            }
            else
            {
                vListInsert( pxCurrentTimerList, &( pxTimer->xTimerListItem ) );
100049b6:	1001d7b7          	lui	a5,0x1001d
100049ba:	dbc7a703          	lw	a4,-580(a5) # 1001cdbc <pxCurrentTimerList>
100049be:	fdc42783          	lw	a5,-36(s0)
100049c2:	0791                	addi	a5,a5,4
100049c4:	85be                	mv	a1,a5
100049c6:	853a                	mv	a0,a4
100049c8:	3e75                	jal	10004584 <vListInsert>

100049ca <.L67>:
            }
        }

        return xProcessTimerNow;
100049ca:	fec42783          	lw	a5,-20(s0)
    }
100049ce:	853e                	mv	a0,a5
100049d0:	50b2                	lw	ra,44(sp)
100049d2:	5422                	lw	s0,40(sp)
100049d4:	6145                	addi	sp,sp,48
100049d6:	8082                	ret

100049d8 <prvProcessReceivedCommands>:
/*-----------------------------------------------------------*/

    static void prvProcessReceivedCommands( void )
    {
100049d8:	7179                	addi	sp,sp,-48
100049da:	d606                	sw	ra,44(sp)
100049dc:	d422                	sw	s0,40(sp)
100049de:	1800                	addi	s0,sp,48
        DaemonTaskMessage_t xMessage = { 0 };
100049e0:	fc042a23          	sw	zero,-44(s0)
100049e4:	fc042c23          	sw	zero,-40(s0)
100049e8:	fc042e23          	sw	zero,-36(s0)
100049ec:	fe042023          	sw	zero,-32(s0)
        Timer_t * pxTimer;
        BaseType_t xTimerListsWereSwitched;
        TickType_t xTimeNow;

        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
100049f0:	a279                	j	10004b7e <.L71>

100049f2 <.L87>:
        {
            #if ( INCLUDE_xTimerPendFunctionCall == 1 )
            {
                /* Negative commands are pended function calls rather than timer
                 * commands. */
                if( xMessage.xMessageID < ( BaseType_t ) 0 )
100049f2:	fd442783          	lw	a5,-44(s0)
100049f6:	0207d363          	bgez	a5,10004a1c <.L72>

100049fa <.LBB2>:
                {
                    const CallbackParameters_t * const pxCallback = &( xMessage.u.xCallbackParameters );
100049fa:	fd440793          	addi	a5,s0,-44
100049fe:	0791                	addi	a5,a5,4
10004a00:	fef42623          	sw	a5,-20(s0)
                    /* The timer uses the xCallbackParameters member to request a
                     * callback be executed.  Check the callback is not NULL. */
                    configASSERT( pxCallback );

                    /* Call the function. */
                    pxCallback->pxCallbackFunction( pxCallback->pvParameter1, pxCallback->ulParameter2 );
10004a04:	fec42783          	lw	a5,-20(s0)
10004a08:	439c                	lw	a5,0(a5)
10004a0a:	fec42703          	lw	a4,-20(s0)
10004a0e:	4354                	lw	a3,4(a4)
10004a10:	fec42703          	lw	a4,-20(s0)
10004a14:	4718                	lw	a4,8(a4)
10004a16:	85ba                	mv	a1,a4
10004a18:	8536                	mv	a0,a3
10004a1a:	9782                	jalr	a5

10004a1c <.L72>:
            }
            #endif /* INCLUDE_xTimerPendFunctionCall */

            /* Commands that are positive are timer commands rather than pended
             * function calls. */
            if( xMessage.xMessageID >= ( BaseType_t ) 0 )
10004a1c:	fd442783          	lw	a5,-44(s0)
10004a20:	1407cf63          	bltz	a5,10004b7e <.L71>
            {
                /* The messages uses the xTimerParameters member to work on a
                 * software timer. */
                pxTimer = xMessage.u.xTimerParameters.pxTimer;
10004a24:	fdc42783          	lw	a5,-36(s0)
10004a28:	fef42423          	sw	a5,-24(s0)

                if( pxTimer != NULL )
10004a2c:	fe842783          	lw	a5,-24(s0)
10004a30:	14078763          	beqz	a5,10004b7e <.L71>
                {
                    if( listIS_CONTAINED_WITHIN( NULL, &( pxTimer->xTimerListItem ) ) == pdFALSE )
10004a34:	fe842783          	lw	a5,-24(s0)
10004a38:	4bdc                	lw	a5,20(a5)
10004a3a:	c791                	beqz	a5,10004a46 <.L74>
                    {
                        /* The timer is in a list, remove it. */
                        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10004a3c:	fe842783          	lw	a5,-24(s0)
10004a40:	0791                	addi	a5,a5,4
10004a42:	853e                	mv	a0,a5
10004a44:	36dd                	jal	1000462a <uxListRemove>

10004a46 <.L74>:
                     *  it must be present in the function call.  prvSampleTimeNow() must be
                     *  called after the message is received from xTimerQueue so there is no
                     *  possibility of a higher priority task adding a message to the message
                     *  queue with a time that is ahead of the timer daemon task (because it
                     *  pre-empted the timer daemon task after the xTimeNow value was set). */
                    xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
10004a46:	fd040793          	addi	a5,s0,-48
10004a4a:	853e                	mv	a0,a5
10004a4c:	3569                	jal	100048d6 <prvSampleTimeNow>
10004a4e:	fea42223          	sw	a0,-28(s0)

                    switch( xMessage.xMessageID )
10004a52:	fd442783          	lw	a5,-44(s0)
10004a56:	4725                	li	a4,9
10004a58:	12f76063          	bltu	a4,a5,10004b78 <.L88>
10004a5c:	00279713          	slli	a4,a5,0x2
10004a60:	1000b7b7          	lui	a5,0x1000b
10004a64:	9b078793          	addi	a5,a5,-1616 # 1000a9b0 <.L77>
10004a68:	97ba                	add	a5,a5,a4
10004a6a:	439c                	lw	a5,0(a5)
10004a6c:	8782                	jr	a5

10004a6e <.L79>:
                        case tmrCOMMAND_START:
                        case tmrCOMMAND_START_FROM_ISR:
                        case tmrCOMMAND_RESET:
                        case tmrCOMMAND_RESET_FROM_ISR:
                            /* Start or restart a timer. */
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10004a6e:	fe842783          	lw	a5,-24(s0)
10004a72:	0287c783          	lbu	a5,40(a5)
10004a76:	0017e793          	ori	a5,a5,1
10004a7a:	0ff7f713          	zext.b	a4,a5
10004a7e:	fe842783          	lw	a5,-24(s0)
10004a82:	02e78423          	sb	a4,40(a5)

                            if( prvInsertTimerInActiveList( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow, xMessage.u.xTimerParameters.xMessageValue ) != pdFALSE )
10004a86:	fd842703          	lw	a4,-40(s0)
10004a8a:	fe842783          	lw	a5,-24(s0)
10004a8e:	4f9c                	lw	a5,24(a5)
10004a90:	97ba                	add	a5,a5,a4
10004a92:	fd842703          	lw	a4,-40(s0)
10004a96:	86ba                	mv	a3,a4
10004a98:	fe442603          	lw	a2,-28(s0)
10004a9c:	85be                	mv	a1,a5
10004a9e:	fe842503          	lw	a0,-24(s0)
10004aa2:	3559                	jal	10004928 <prvInsertTimerInActiveList>
10004aa4:	87aa                	mv	a5,a0
10004aa6:	cbf9                	beqz	a5,10004b7c <.L89>
                            {
                                /* The timer expired before it was added to the active
                                 * timer list.  Process it now. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10004aa8:	fe842783          	lw	a5,-24(s0)
10004aac:	0287c783          	lbu	a5,40(a5)
10004ab0:	8b91                	andi	a5,a5,4
10004ab2:	cf91                	beqz	a5,10004ace <.L82>
                                {
                                    prvReloadTimer( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow );
10004ab4:	fd842703          	lw	a4,-40(s0)
10004ab8:	fe842783          	lw	a5,-24(s0)
10004abc:	4f9c                	lw	a5,24(a5)
10004abe:	97ba                	add	a5,a5,a4
10004ac0:	fe442603          	lw	a2,-28(s0)
10004ac4:	85be                	mv	a1,a5
10004ac6:	fe842503          	lw	a0,-24(s0)
10004aca:	310d                	jal	100046ec <prvReloadTimer>
10004acc:	a821                	j	10004ae4 <.L83>

10004ace <.L82>:
                                }
                                else
                                {
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004ace:	fe842783          	lw	a5,-24(s0)
10004ad2:	0287c783          	lbu	a5,40(a5)
10004ad6:	9bf9                	andi	a5,a5,-2
10004ad8:	0ff7f713          	zext.b	a4,a5
10004adc:	fe842783          	lw	a5,-24(s0)
10004ae0:	02e78423          	sb	a4,40(a5)

10004ae4 <.L83>:
                                }

                                /* Call the timer callback. */
                                traceTIMER_EXPIRED( pxTimer );
                                pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10004ae4:	fe842783          	lw	a5,-24(s0)
10004ae8:	539c                	lw	a5,32(a5)
10004aea:	fe842503          	lw	a0,-24(s0)
10004aee:	9782                	jalr	a5
                            else
                            {
                                mtCOVERAGE_TEST_MARKER();
                            }

                            break;
10004af0:	a071                	j	10004b7c <.L89>

10004af2 <.L78>:

                        case tmrCOMMAND_STOP:
                        case tmrCOMMAND_STOP_FROM_ISR:
                            /* The timer has already been removed from the active list. */
                            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004af2:	fe842783          	lw	a5,-24(s0)
10004af6:	0287c783          	lbu	a5,40(a5)
10004afa:	9bf9                	andi	a5,a5,-2
10004afc:	0ff7f713          	zext.b	a4,a5
10004b00:	fe842783          	lw	a5,-24(s0)
10004b04:	02e78423          	sb	a4,40(a5)
                            break;
10004b08:	a89d                	j	10004b7e <.L71>

10004b0a <.L76>:

                        case tmrCOMMAND_CHANGE_PERIOD:
                        case tmrCOMMAND_CHANGE_PERIOD_FROM_ISR:
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10004b0a:	fe842783          	lw	a5,-24(s0)
10004b0e:	0287c783          	lbu	a5,40(a5)
10004b12:	0017e793          	ori	a5,a5,1
10004b16:	0ff7f713          	zext.b	a4,a5
10004b1a:	fe842783          	lw	a5,-24(s0)
10004b1e:	02e78423          	sb	a4,40(a5)
                            pxTimer->xTimerPeriodInTicks = xMessage.u.xTimerParameters.xMessageValue;
10004b22:	fd842703          	lw	a4,-40(s0)
10004b26:	fe842783          	lw	a5,-24(s0)
10004b2a:	cf98                	sw	a4,24(a5)
                             * be longer or shorter than the old one.  The command time is
                             * therefore set to the current time, and as the period cannot
                             * be zero the next expiry time can only be in the future,
                             * meaning (unlike for the xTimerStart() case above) there is
                             * no fail case that needs to be handled here. */
                            ( void ) prvInsertTimerInActiveList( pxTimer, ( xTimeNow + pxTimer->xTimerPeriodInTicks ), xTimeNow, xTimeNow );
10004b2c:	fe842783          	lw	a5,-24(s0)
10004b30:	4f98                	lw	a4,24(a5)
10004b32:	fe442783          	lw	a5,-28(s0)
10004b36:	97ba                	add	a5,a5,a4
10004b38:	fe442683          	lw	a3,-28(s0)
10004b3c:	fe442603          	lw	a2,-28(s0)
10004b40:	85be                	mv	a1,a5
10004b42:	fe842503          	lw	a0,-24(s0)
10004b46:	33cd                	jal	10004928 <prvInsertTimerInActiveList>
                            break;
10004b48:	a81d                	j	10004b7e <.L71>

10004b4a <.L80>:
                            #if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )
                            {
                                /* The timer has already been removed from the active list,
                                 * just free up the memory if the memory was dynamically
                                 * allocated. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_STATICALLY_ALLOCATED ) == ( uint8_t ) 0 )
10004b4a:	fe842783          	lw	a5,-24(s0)
10004b4e:	0287c783          	lbu	a5,40(a5)
10004b52:	8b89                	andi	a5,a5,2
10004b54:	e791                	bnez	a5,10004b60 <.L85>
                                {
                                    vPortFree( pxTimer );
10004b56:	fe842503          	lw	a0,-24(s0)
10004b5a:	8d0fe0ef          	jal	10002c2a <vPortFree>
                                 * no need to free the memory - just mark the timer as
                                 * "not active". */
                                pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
                            }
                            #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
                            break;
10004b5e:	a005                	j	10004b7e <.L71>

10004b60 <.L85>:
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004b60:	fe842783          	lw	a5,-24(s0)
10004b64:	0287c783          	lbu	a5,40(a5)
10004b68:	9bf9                	andi	a5,a5,-2
10004b6a:	0ff7f713          	zext.b	a4,a5
10004b6e:	fe842783          	lw	a5,-24(s0)
10004b72:	02e78423          	sb	a4,40(a5)
                            break;
10004b76:	a021                	j	10004b7e <.L71>

10004b78 <.L88>:

                        default:
                            /* Don't expect to get here. */
                            break;
10004b78:	0001                	nop
10004b7a:	a011                	j	10004b7e <.L71>

10004b7c <.L89>:
                            break;
10004b7c:	0001                	nop

10004b7e <.L71>:
        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
10004b7e:	1001d7b7          	lui	a5,0x1001d
10004b82:	dc47a783          	lw	a5,-572(a5) # 1001cdc4 <xTimerQueue>
10004b86:	fd440713          	addi	a4,s0,-44
10004b8a:	4601                	li	a2,0
10004b8c:	85ba                	mv	a1,a4
10004b8e:	853e                	mv	a0,a5
10004b90:	2651                	jal	10004f14 <xQueueReceive>
10004b92:	87aa                	mv	a5,a0
10004b94:	e4079fe3          	bnez	a5,100049f2 <.L87>
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
    }
10004b98:	0001                	nop
10004b9a:	0001                	nop
10004b9c:	50b2                	lw	ra,44(sp)
10004b9e:	5422                	lw	s0,40(sp)
10004ba0:	6145                	addi	sp,sp,48
10004ba2:	8082                	ret

10004ba4 <prvSwitchTimerLists>:
/*-----------------------------------------------------------*/

    static void prvSwitchTimerLists( void )
    {
10004ba4:	1101                	addi	sp,sp,-32
10004ba6:	ce06                	sw	ra,28(sp)
10004ba8:	cc22                	sw	s0,24(sp)
10004baa:	1000                	addi	s0,sp,32

        /* The tick count has overflowed.  The timer lists must be switched.
         * If there are any timers still referenced from the current timer list
         * then they must have expired and should be processed before the lists
         * are switched. */
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10004bac:	a829                	j	10004bc6 <.L91>

10004bae <.L92>:
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10004bae:	1001d7b7          	lui	a5,0x1001d
10004bb2:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
10004bb6:	47dc                	lw	a5,12(a5)
10004bb8:	439c                	lw	a5,0(a5)
10004bba:	fef42423          	sw	a5,-24(s0)

            /* Process the expired timer.  For auto-reload timers, be careful to
             * process only expirations that occur on the current list.  Further
             * expirations must wait until after the lists are switched. */
            prvProcessExpiredTimer( xNextExpireTime, tmrMAX_TIME_BEFORE_OVERFLOW );
10004bbe:	55fd                	li	a1,-1
10004bc0:	fe842503          	lw	a0,-24(s0)
10004bc4:	3659                	jal	1000474a <prvProcessExpiredTimer>

10004bc6 <.L91>:
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10004bc6:	1001d7b7          	lui	a5,0x1001d
10004bca:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
10004bce:	439c                	lw	a5,0(a5)
10004bd0:	fff9                	bnez	a5,10004bae <.L92>
        }

        pxTemp = pxCurrentTimerList;
10004bd2:	1001d7b7          	lui	a5,0x1001d
10004bd6:	dbc7a783          	lw	a5,-580(a5) # 1001cdbc <pxCurrentTimerList>
10004bda:	fef42623          	sw	a5,-20(s0)
        pxCurrentTimerList = pxOverflowTimerList;
10004bde:	1001d7b7          	lui	a5,0x1001d
10004be2:	dc07a703          	lw	a4,-576(a5) # 1001cdc0 <pxOverflowTimerList>
10004be6:	1001d7b7          	lui	a5,0x1001d
10004bea:	dae7ae23          	sw	a4,-580(a5) # 1001cdbc <pxCurrentTimerList>
        pxOverflowTimerList = pxTemp;
10004bee:	1001d7b7          	lui	a5,0x1001d
10004bf2:	fec42703          	lw	a4,-20(s0)
10004bf6:	dce7a023          	sw	a4,-576(a5) # 1001cdc0 <pxOverflowTimerList>
    }
10004bfa:	0001                	nop
10004bfc:	40f2                	lw	ra,28(sp)
10004bfe:	4462                	lw	s0,24(sp)
10004c00:	6105                	addi	sp,sp,32
10004c02:	8082                	ret

10004c04 <prvCheckForValidListAndQueue>:
/*-----------------------------------------------------------*/

    static void prvCheckForValidListAndQueue( void )
    {
10004c04:	1141                	addi	sp,sp,-16
10004c06:	c606                	sw	ra,12(sp)
10004c08:	c422                	sw	s0,8(sp)
10004c0a:	0800                	addi	s0,sp,16
        /* Check that the list from which active timers are referenced, and the
         * queue used to communicate with the timer service, have been
         * initialised. */
        taskENTER_CRITICAL();
10004c0c:	30047073          	csrci	mstatus,8
10004c10:	1000d7b7          	lui	a5,0x1000d
10004c14:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004c18:	00178713          	addi	a4,a5,1
10004c1c:	1000d7b7          	lui	a5,0x1000d
10004c20:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
        {
            if( xTimerQueue == NULL )
10004c24:	1001d7b7          	lui	a5,0x1001d
10004c28:	dc47a783          	lw	a5,-572(a5) # 1001cdc4 <xTimerQueue>
10004c2c:	e3bd                	bnez	a5,10004c92 <.L94>
            {
                vListInitialise( &xActiveTimerList1 );
10004c2e:	1001d7b7          	lui	a5,0x1001d
10004c32:	d9478513          	addi	a0,a5,-620 # 1001cd94 <xActiveTimerList1>
10004c36:	389d                	jal	100044ac <vListInitialise>
                vListInitialise( &xActiveTimerList2 );
10004c38:	1001d7b7          	lui	a5,0x1001d
10004c3c:	da878513          	addi	a0,a5,-600 # 1001cda8 <xActiveTimerList2>
10004c40:	30b5                	jal	100044ac <vListInitialise>
                pxCurrentTimerList = &xActiveTimerList1;
10004c42:	1001d7b7          	lui	a5,0x1001d
10004c46:	1001d737          	lui	a4,0x1001d
10004c4a:	d9470713          	addi	a4,a4,-620 # 1001cd94 <xActiveTimerList1>
10004c4e:	dae7ae23          	sw	a4,-580(a5) # 1001cdbc <pxCurrentTimerList>
                pxOverflowTimerList = &xActiveTimerList2;
10004c52:	1001d7b7          	lui	a5,0x1001d
10004c56:	1001d737          	lui	a4,0x1001d
10004c5a:	da870713          	addi	a4,a4,-600 # 1001cda8 <xActiveTimerList2>
10004c5e:	dce7a023          	sw	a4,-576(a5) # 1001cdc0 <pxOverflowTimerList>

                    xTimerQueue = xQueueCreateStatic( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ), &( ucStaticTimerQueueStorage[ 0 ] ), &xStaticTimerQueue );
                }
                #else
                {
                    xTimerQueue = xQueueCreate( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ) );
10004c62:	4601                	li	a2,0
10004c64:	45c1                	li	a1,16
10004c66:	4519                	li	a0,6
10004c68:	2a51                	jal	10004dfc <xQueueGenericCreate>
10004c6a:	872a                	mv	a4,a0
10004c6c:	1001d7b7          	lui	a5,0x1001d
10004c70:	dce7a223          	sw	a4,-572(a5) # 1001cdc4 <xTimerQueue>
                }
                #endif /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */

                #if ( configQUEUE_REGISTRY_SIZE > 0 )
                {
                    if( xTimerQueue != NULL )
10004c74:	1001d7b7          	lui	a5,0x1001d
10004c78:	dc47a783          	lw	a5,-572(a5) # 1001cdc4 <xTimerQueue>
10004c7c:	cb99                	beqz	a5,10004c92 <.L94>
                    {
                        vQueueAddToRegistry( xTimerQueue, "TmrQ" );
10004c7e:	1001d7b7          	lui	a5,0x1001d
10004c82:	dc47a703          	lw	a4,-572(a5) # 1001cdc4 <xTimerQueue>
10004c86:	1000b7b7          	lui	a5,0x1000b
10004c8a:	9a878593          	addi	a1,a5,-1624 # 1000a9a8 <.LC1>
10004c8e:	853a                	mv	a0,a4
10004c90:	2d85                	jal	10005300 <vQueueAddToRegistry>

10004c92 <.L94>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10004c92:	1000d7b7          	lui	a5,0x1000d
10004c96:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004c9a:	fff78713          	addi	a4,a5,-1
10004c9e:	1000d7b7          	lui	a5,0x1000d
10004ca2:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10004ca6:	1000d7b7          	lui	a5,0x1000d
10004caa:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004cae:	e399                	bnez	a5,10004cb4 <.L96>
10004cb0:	30046073          	csrsi	mstatus,8

10004cb4 <.L96>:
    }
10004cb4:	0001                	nop
10004cb6:	40b2                	lw	ra,12(sp)
10004cb8:	4422                	lw	s0,8(sp)
10004cba:	0141                	addi	sp,sp,16
10004cbc:	8082                	ret

10004cbe <xQueueGenericReset>:
    } while( 0 )
/*-----------------------------------------------------------*/

BaseType_t xQueueGenericReset( QueueHandle_t xQueue,
                               BaseType_t xNewQueue )
{
10004cbe:	7179                	addi	sp,sp,-48
10004cc0:	d606                	sw	ra,44(sp)
10004cc2:	d422                	sw	s0,40(sp)
10004cc4:	1800                	addi	s0,sp,48
10004cc6:	fca42e23          	sw	a0,-36(s0)
10004cca:	fcb42c23          	sw	a1,-40(s0)
    BaseType_t xReturn = pdPASS;
10004cce:	4785                	li	a5,1
10004cd0:	fef42623          	sw	a5,-20(s0)
    Queue_t * const pxQueue = xQueue;
10004cd4:	fdc42783          	lw	a5,-36(s0)
10004cd8:	fef42423          	sw	a5,-24(s0)

    traceENTER_xQueueGenericReset( xQueue, xNewQueue );

    configASSERT( pxQueue );

    if( ( pxQueue != NULL ) &&
10004cdc:	fe842783          	lw	a5,-24(s0)
10004ce0:	10078563          	beqz	a5,10004dea <.L2>
        ( pxQueue->uxLength >= 1U ) &&
10004ce4:	fe842783          	lw	a5,-24(s0)
10004ce8:	5fdc                	lw	a5,60(a5)
    if( ( pxQueue != NULL ) &&
10004cea:	10078063          	beqz	a5,10004dea <.L2>
        /* Check for multiplication overflow. */
        ( ( SIZE_MAX / pxQueue->uxLength ) >= pxQueue->uxItemSize ) )
10004cee:	fe842783          	lw	a5,-24(s0)
10004cf2:	43b8                	lw	a4,64(a5)
10004cf4:	fe842783          	lw	a5,-24(s0)
10004cf8:	5fdc                	lw	a5,60(a5)
10004cfa:	4681                	li	a3,0
10004cfc:	02f737b3          	mulhu	a5,a4,a5
10004d00:	c391                	beqz	a5,10004d04 <.L3>
10004d02:	4685                	li	a3,1

10004d04 <.L3>:
10004d04:	87b6                	mv	a5,a3
        ( pxQueue->uxLength >= 1U ) &&
10004d06:	e3f5                	bnez	a5,10004dea <.L2>
    {
        taskENTER_CRITICAL();
10004d08:	30047073          	csrci	mstatus,8
10004d0c:	1000d7b7          	lui	a5,0x1000d
10004d10:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004d14:	00178713          	addi	a4,a5,1
10004d18:	1000d7b7          	lui	a5,0x1000d
10004d1c:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
        {
            pxQueue->u.xQueue.pcTail = pxQueue->pcHead + ( pxQueue->uxLength * pxQueue->uxItemSize );
10004d20:	fe842783          	lw	a5,-24(s0)
10004d24:	4398                	lw	a4,0(a5)
10004d26:	fe842783          	lw	a5,-24(s0)
10004d2a:	5fd4                	lw	a3,60(a5)
10004d2c:	fe842783          	lw	a5,-24(s0)
10004d30:	43bc                	lw	a5,64(a5)
10004d32:	02f687b3          	mul	a5,a3,a5
10004d36:	973e                	add	a4,a4,a5
10004d38:	fe842783          	lw	a5,-24(s0)
10004d3c:	c798                	sw	a4,8(a5)
            pxQueue->uxMessagesWaiting = ( UBaseType_t ) 0U;
10004d3e:	fe842783          	lw	a5,-24(s0)
10004d42:	0207ac23          	sw	zero,56(a5)
            pxQueue->pcWriteTo = pxQueue->pcHead;
10004d46:	fe842783          	lw	a5,-24(s0)
10004d4a:	4398                	lw	a4,0(a5)
10004d4c:	fe842783          	lw	a5,-24(s0)
10004d50:	c3d8                	sw	a4,4(a5)
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead + ( ( pxQueue->uxLength - 1U ) * pxQueue->uxItemSize );
10004d52:	fe842783          	lw	a5,-24(s0)
10004d56:	4398                	lw	a4,0(a5)
10004d58:	fe842783          	lw	a5,-24(s0)
10004d5c:	5fdc                	lw	a5,60(a5)
10004d5e:	fff78693          	addi	a3,a5,-1
10004d62:	fe842783          	lw	a5,-24(s0)
10004d66:	43bc                	lw	a5,64(a5)
10004d68:	02f687b3          	mul	a5,a3,a5
10004d6c:	973e                	add	a4,a4,a5
10004d6e:	fe842783          	lw	a5,-24(s0)
10004d72:	c7d8                	sw	a4,12(a5)
            pxQueue->cRxLock = queueUNLOCKED;
10004d74:	fe842783          	lw	a5,-24(s0)
10004d78:	577d                	li	a4,-1
10004d7a:	04e78223          	sb	a4,68(a5)
            pxQueue->cTxLock = queueUNLOCKED;
10004d7e:	fe842783          	lw	a5,-24(s0)
10004d82:	577d                	li	a4,-1
10004d84:	04e782a3          	sb	a4,69(a5)

            if( xNewQueue == pdFALSE )
10004d88:	fd842783          	lw	a5,-40(s0)
10004d8c:	e385                	bnez	a5,10004dac <.L5>
                /* If there are tasks blocked waiting to read from the queue, then
                 * the tasks will remain blocked as after this function exits the queue
                 * will still be empty.  If there are tasks blocked waiting to write to
                 * the queue, then one should be unblocked as after this function exits
                 * it will be possible to write to it. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004d8e:	fe842783          	lw	a5,-24(s0)
10004d92:	4b9c                	lw	a5,16(a5)
10004d94:	cb8d                	beqz	a5,10004dc6 <.L6>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004d96:	fe842783          	lw	a5,-24(s0)
10004d9a:	07c1                	addi	a5,a5,16
10004d9c:	853e                	mv	a0,a5
10004d9e:	822ff0ef          	jal	10003dc0 <xTaskRemoveFromEventList>
10004da2:	87aa                	mv	a5,a0
10004da4:	c38d                	beqz	a5,10004dc6 <.L6>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004da6:	00000073          	ecall
10004daa:	a831                	j	10004dc6 <.L6>

10004dac <.L5>:
                }
            }
            else
            {
                /* Ensure the event queues start in the correct state. */
                vListInitialise( &( pxQueue->xTasksWaitingToSend ) );
10004dac:	fe842783          	lw	a5,-24(s0)
10004db0:	07c1                	addi	a5,a5,16
10004db2:	853e                	mv	a0,a5
10004db4:	ef8ff0ef          	jal	100044ac <vListInitialise>
                vListInitialise( &( pxQueue->xTasksWaitingToReceive ) );
10004db8:	fe842783          	lw	a5,-24(s0)
10004dbc:	02478793          	addi	a5,a5,36
10004dc0:	853e                	mv	a0,a5
10004dc2:	eeaff0ef          	jal	100044ac <vListInitialise>

10004dc6 <.L6>:
            }
        }
        taskEXIT_CRITICAL();
10004dc6:	1000d7b7          	lui	a5,0x1000d
10004dca:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004dce:	fff78713          	addi	a4,a5,-1
10004dd2:	1000d7b7          	lui	a5,0x1000d
10004dd6:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10004dda:	1000d7b7          	lui	a5,0x1000d
10004dde:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004de2:	e791                	bnez	a5,10004dee <.L8>
10004de4:	30046073          	csrsi	mstatus,8
10004de8:	a019                	j	10004dee <.L8>

10004dea <.L2>:
    }
    else
    {
        xReturn = pdFAIL;
10004dea:	fe042623          	sw	zero,-20(s0)

10004dee <.L8>:

    /* A value is returned for calling semantic consistency with previous
     * versions. */
    traceRETURN_xQueueGenericReset( xReturn );

    return xReturn;
10004dee:	fec42783          	lw	a5,-20(s0)
}
10004df2:	853e                	mv	a0,a5
10004df4:	50b2                	lw	ra,44(sp)
10004df6:	5422                	lw	s0,40(sp)
10004df8:	6145                	addi	sp,sp,48
10004dfa:	8082                	ret

10004dfc <xQueueGenericCreate>:
#if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )

    QueueHandle_t xQueueGenericCreate( const UBaseType_t uxQueueLength,
                                       const UBaseType_t uxItemSize,
                                       const uint8_t ucQueueType )
    {
10004dfc:	7179                	addi	sp,sp,-48
10004dfe:	d606                	sw	ra,44(sp)
10004e00:	d422                	sw	s0,40(sp)
10004e02:	1800                	addi	s0,sp,48
10004e04:	fca42e23          	sw	a0,-36(s0)
10004e08:	fcb42c23          	sw	a1,-40(s0)
10004e0c:	87b2                	mv	a5,a2
10004e0e:	fcf40ba3          	sb	a5,-41(s0)
        Queue_t * pxNewQueue = NULL;
10004e12:	fe042623          	sw	zero,-20(s0)
        size_t xQueueSizeInBytes;
        uint8_t * pucQueueStorage;

        traceENTER_xQueueGenericCreate( uxQueueLength, uxItemSize, ucQueueType );

        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
10004e16:	fdc42783          	lw	a5,-36(s0)
10004e1a:	c3c1                	beqz	a5,10004e9a <.L11>
            /* Check for multiplication overflow. */
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
10004e1c:	4681                	li	a3,0
10004e1e:	fd842703          	lw	a4,-40(s0)
10004e22:	fdc42783          	lw	a5,-36(s0)
10004e26:	02f737b3          	mulhu	a5,a4,a5
10004e2a:	c391                	beqz	a5,10004e2e <.L12>
10004e2c:	4685                	li	a3,1

10004e2e <.L12>:
10004e2e:	87b6                	mv	a5,a3
        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
10004e30:	e7ad                	bnez	a5,10004e9a <.L11>
            /* Check for addition overflow. */
            /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
            /* coverity[misra_c_2012_rule_14_3_violation] */
            ( ( SIZE_MAX - sizeof( Queue_t ) ) >= ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize ) ) )
10004e32:	fdc42703          	lw	a4,-36(s0)
10004e36:	fd842783          	lw	a5,-40(s0)
10004e3a:	02f70733          	mul	a4,a4,a5
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
10004e3e:	faf00793          	li	a5,-81
10004e42:	04e7ec63          	bltu	a5,a4,10004e9a <.L11>
        {
            /* Allocate enough space to hold the maximum number of items that
             * can be in the queue at any time.  It is valid for uxItemSize to be
             * zero in the case the queue is used as a semaphore. */
            xQueueSizeInBytes = ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize );
10004e46:	fdc42703          	lw	a4,-36(s0)
10004e4a:	fd842783          	lw	a5,-40(s0)
10004e4e:	02f707b3          	mul	a5,a4,a5
10004e52:	fef42423          	sw	a5,-24(s0)

            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxNewQueue = ( Queue_t * ) pvPortMalloc( sizeof( Queue_t ) + xQueueSizeInBytes );
10004e56:	fe842783          	lw	a5,-24(s0)
10004e5a:	05078793          	addi	a5,a5,80
10004e5e:	853e                	mv	a0,a5
10004e60:	bd3fd0ef          	jal	10002a32 <pvPortMalloc>
10004e64:	fea42623          	sw	a0,-20(s0)

            if( pxNewQueue != NULL )
10004e68:	fec42783          	lw	a5,-20(s0)
10004e6c:	c79d                	beqz	a5,10004e9a <.L11>
            {
                /* Jump past the queue structure to find the location of the queue
                 * storage area. */
                pucQueueStorage = ( uint8_t * ) pxNewQueue;
10004e6e:	fec42783          	lw	a5,-20(s0)
10004e72:	fef42223          	sw	a5,-28(s0)
                pucQueueStorage += sizeof( Queue_t );
10004e76:	fe442783          	lw	a5,-28(s0)
10004e7a:	05078793          	addi	a5,a5,80
10004e7e:	fef42223          	sw	a5,-28(s0)
                     * deleted. */
                    pxNewQueue->ucStaticallyAllocated = pdFALSE;
                }
                #endif /* configSUPPORT_STATIC_ALLOCATION */

                prvInitialiseNewQueue( uxQueueLength, uxItemSize, pucQueueStorage, ucQueueType, pxNewQueue );
10004e82:	fd744783          	lbu	a5,-41(s0)
10004e86:	fec42703          	lw	a4,-20(s0)
10004e8a:	86be                	mv	a3,a5
10004e8c:	fe442603          	lw	a2,-28(s0)
10004e90:	fd842583          	lw	a1,-40(s0)
10004e94:	fdc42503          	lw	a0,-36(s0)
10004e98:	2801                	jal	10004ea8 <prvInitialiseNewQueue>

10004e9a <.L11>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xQueueGenericCreate( pxNewQueue );

        return pxNewQueue;
10004e9a:	fec42783          	lw	a5,-20(s0)
    }
10004e9e:	853e                	mv	a0,a5
10004ea0:	50b2                	lw	ra,44(sp)
10004ea2:	5422                	lw	s0,40(sp)
10004ea4:	6145                	addi	sp,sp,48
10004ea6:	8082                	ret

10004ea8 <prvInitialiseNewQueue>:
static void prvInitialiseNewQueue( const UBaseType_t uxQueueLength,
                                   const UBaseType_t uxItemSize,
                                   uint8_t * pucQueueStorage,
                                   const uint8_t ucQueueType,
                                   Queue_t * pxNewQueue )
{
10004ea8:	7179                	addi	sp,sp,-48
10004eaa:	d606                	sw	ra,44(sp)
10004eac:	d422                	sw	s0,40(sp)
10004eae:	1800                	addi	s0,sp,48
10004eb0:	fea42623          	sw	a0,-20(s0)
10004eb4:	feb42423          	sw	a1,-24(s0)
10004eb8:	fec42223          	sw	a2,-28(s0)
10004ebc:	87b6                	mv	a5,a3
10004ebe:	fce42e23          	sw	a4,-36(s0)
10004ec2:	fef401a3          	sb	a5,-29(s0)
    /* Remove compiler warnings about unused parameters should
     * configUSE_TRACE_FACILITY not be set to 1. */
    ( void ) ucQueueType;

    if( uxItemSize == ( UBaseType_t ) 0 )
10004ec6:	fe842783          	lw	a5,-24(s0)
10004eca:	e799                	bnez	a5,10004ed8 <.L16>
    {
        /* No RAM was allocated for the queue storage area, but PC head cannot
         * be set to NULL because NULL is used as a key to say the queue is used as
         * a mutex.  Therefore just set pcHead to point to the queue as a benign
         * value that is known to be within the memory map. */
        pxNewQueue->pcHead = ( int8_t * ) pxNewQueue;
10004ecc:	fdc42783          	lw	a5,-36(s0)
10004ed0:	fdc42703          	lw	a4,-36(s0)
10004ed4:	c398                	sw	a4,0(a5)
10004ed6:	a031                	j	10004ee2 <.L17>

10004ed8 <.L16>:
    }
    else
    {
        /* Set the head to the start of the queue storage area. */
        pxNewQueue->pcHead = ( int8_t * ) pucQueueStorage;
10004ed8:	fdc42783          	lw	a5,-36(s0)
10004edc:	fe442703          	lw	a4,-28(s0)
10004ee0:	c398                	sw	a4,0(a5)

10004ee2 <.L17>:
    }

    /* Initialise the queue members as described where the queue type is
     * defined. */
    pxNewQueue->uxLength = uxQueueLength;
10004ee2:	fdc42783          	lw	a5,-36(s0)
10004ee6:	fec42703          	lw	a4,-20(s0)
10004eea:	dfd8                	sw	a4,60(a5)
    pxNewQueue->uxItemSize = uxItemSize;
10004eec:	fdc42783          	lw	a5,-36(s0)
10004ef0:	fe842703          	lw	a4,-24(s0)
10004ef4:	c3b8                	sw	a4,64(a5)
    ( void ) xQueueGenericReset( pxNewQueue, pdTRUE );
10004ef6:	4585                	li	a1,1
10004ef8:	fdc42503          	lw	a0,-36(s0)
10004efc:	33c9                	jal	10004cbe <xQueueGenericReset>

    #if ( configUSE_TRACE_FACILITY == 1 )
    {
        pxNewQueue->ucQueueType = ucQueueType;
10004efe:	fdc42783          	lw	a5,-36(s0)
10004f02:	fe344703          	lbu	a4,-29(s0)
10004f06:	04e78623          	sb	a4,76(a5)
        pxNewQueue->pxQueueSetContainer = NULL;
    }
    #endif /* configUSE_QUEUE_SETS */

    traceQUEUE_CREATE( pxNewQueue );
}
10004f0a:	0001                	nop
10004f0c:	50b2                	lw	ra,44(sp)
10004f0e:	5422                	lw	s0,40(sp)
10004f10:	6145                	addi	sp,sp,48
10004f12:	8082                	ret

10004f14 <xQueueReceive>:
/*-----------------------------------------------------------*/

BaseType_t xQueueReceive( QueueHandle_t xQueue,
                          void * const pvBuffer,
                          TickType_t xTicksToWait )
{
10004f14:	7139                	addi	sp,sp,-64
10004f16:	de06                	sw	ra,60(sp)
10004f18:	dc22                	sw	s0,56(sp)
10004f1a:	0080                	addi	s0,sp,64
10004f1c:	fca42623          	sw	a0,-52(s0)
10004f20:	fcb42423          	sw	a1,-56(s0)
10004f24:	fcc42223          	sw	a2,-60(s0)
    BaseType_t xEntryTimeSet = pdFALSE;
10004f28:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
10004f2c:	fcc42783          	lw	a5,-52(s0)
10004f30:	fef42423          	sw	a5,-24(s0)

10004f34 <.L91>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
10004f34:	30047073          	csrci	mstatus,8
10004f38:	1000d7b7          	lui	a5,0x1000d
10004f3c:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004f40:	00178713          	addi	a4,a5,1
10004f44:	1000d7b7          	lui	a5,0x1000d
10004f48:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>

10004f4c <.LBB7>:
        {
            const UBaseType_t uxMessagesWaiting = pxQueue->uxMessagesWaiting;
10004f4c:	fe842783          	lw	a5,-24(s0)
10004f50:	5f9c                	lw	a5,56(a5)
10004f52:	fef42223          	sw	a5,-28(s0)

            /* Is there data in the queue now?  To be running the calling task
             * must be the highest priority task wanting to access the queue. */
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
10004f56:	fe442783          	lw	a5,-28(s0)
10004f5a:	cfb1                	beqz	a5,10004fb6 <.L77>
            {
                /* Data available, remove one item. */
                prvCopyDataFromQueue( pxQueue, pvBuffer );
10004f5c:	fc842583          	lw	a1,-56(s0)
10004f60:	fe842503          	lw	a0,-24(s0)
10004f64:	224d                	jal	10005106 <prvCopyDataFromQueue>
                traceQUEUE_RECEIVE( pxQueue );
                pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting - ( UBaseType_t ) 1 );
10004f66:	fe442783          	lw	a5,-28(s0)
10004f6a:	fff78713          	addi	a4,a5,-1
10004f6e:	fe842783          	lw	a5,-24(s0)
10004f72:	df98                	sw	a4,56(a5)

                /* There is now space in the queue, were any tasks waiting to
                 * post to the queue?  If so, unblock the highest priority waiting
                 * task. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004f74:	fe842783          	lw	a5,-24(s0)
10004f78:	4b9c                	lw	a5,16(a5)
10004f7a:	cb99                	beqz	a5,10004f90 <.L78>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004f7c:	fe842783          	lw	a5,-24(s0)
10004f80:	07c1                	addi	a5,a5,16
10004f82:	853e                	mv	a0,a5
10004f84:	e3dfe0ef          	jal	10003dc0 <xTaskRemoveFromEventList>
10004f88:	87aa                	mv	a5,a0
10004f8a:	c399                	beqz	a5,10004f90 <.L78>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004f8c:	00000073          	ecall

10004f90 <.L78>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                taskEXIT_CRITICAL();
10004f90:	1000d7b7          	lui	a5,0x1000d
10004f94:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004f98:	fff78713          	addi	a4,a5,-1
10004f9c:	1000d7b7          	lui	a5,0x1000d
10004fa0:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10004fa4:	1000d7b7          	lui	a5,0x1000d
10004fa8:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004fac:	e399                	bnez	a5,10004fb2 <.L79>
10004fae:	30046073          	csrsi	mstatus,8

10004fb2 <.L79>:

                traceRETURN_xQueueReceive( pdPASS );

                return pdPASS;
10004fb2:	4785                	li	a5,1
10004fb4:	a2a1                	j	100050fc <.L92>

10004fb6 <.L77>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
10004fb6:	fc442783          	lw	a5,-60(s0)
10004fba:	e785                	bnez	a5,10004fe2 <.L81>
                {
                    /* The queue was empty and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
10004fbc:	1000d7b7          	lui	a5,0x1000d
10004fc0:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004fc4:	fff78713          	addi	a4,a5,-1
10004fc8:	1000d7b7          	lui	a5,0x1000d
10004fcc:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10004fd0:	1000d7b7          	lui	a5,0x1000d
10004fd4:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10004fd8:	e399                	bnez	a5,10004fde <.L82>
10004fda:	30046073          	csrsi	mstatus,8

10004fde <.L82>:

                    traceQUEUE_RECEIVE_FAILED( pxQueue );
                    traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                    return errQUEUE_EMPTY;
10004fde:	4781                	li	a5,0
10004fe0:	aa31                	j	100050fc <.L92>

10004fe2 <.L81>:
                }
                else if( xEntryTimeSet == pdFALSE )
10004fe2:	fec42783          	lw	a5,-20(s0)
10004fe6:	eb89                	bnez	a5,10004ff8 <.L83>
                {
                    /* The queue was empty and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
10004fe8:	fdc40793          	addi	a5,s0,-36
10004fec:	853e                	mv	a0,a5
10004fee:	80eff0ef          	jal	10003ffc <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
10004ff2:	4785                	li	a5,1
10004ff4:	fef42623          	sw	a5,-20(s0)

10004ff8 <.L83>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
10004ff8:	1000d7b7          	lui	a5,0x1000d
10004ffc:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005000:	fff78713          	addi	a4,a5,-1
10005004:	1000d7b7          	lui	a5,0x1000d
10005008:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
1000500c:	1000d7b7          	lui	a5,0x1000d
10005010:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005014:	e399                	bnez	a5,1000501a <.L84>
10005016:	30046073          	csrsi	mstatus,8

1000501a <.L84>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
1000501a:	db6fe0ef          	jal	100035d0 <vTaskSuspendAll>
        prvLockQueue( pxQueue );
1000501e:	30047073          	csrci	mstatus,8
10005022:	1000d7b7          	lui	a5,0x1000d
10005026:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000502a:	00178713          	addi	a4,a5,1
1000502e:	1000d7b7          	lui	a5,0x1000d
10005032:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10005036:	fe842783          	lw	a5,-24(s0)
1000503a:	0447c783          	lbu	a5,68(a5)
1000503e:	01879713          	slli	a4,a5,0x18
10005042:	8761                	srai	a4,a4,0x18
10005044:	57fd                	li	a5,-1
10005046:	00f71663          	bne	a4,a5,10005052 <.L85>
1000504a:	fe842783          	lw	a5,-24(s0)
1000504e:	04078223          	sb	zero,68(a5)

10005052 <.L85>:
10005052:	fe842783          	lw	a5,-24(s0)
10005056:	0457c783          	lbu	a5,69(a5)
1000505a:	01879713          	slli	a4,a5,0x18
1000505e:	8761                	srai	a4,a4,0x18
10005060:	57fd                	li	a5,-1
10005062:	00f71663          	bne	a4,a5,1000506e <.L86>
10005066:	fe842783          	lw	a5,-24(s0)
1000506a:	040782a3          	sb	zero,69(a5)

1000506e <.L86>:
1000506e:	1000d7b7          	lui	a5,0x1000d
10005072:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005076:	fff78713          	addi	a4,a5,-1
1000507a:	1000d7b7          	lui	a5,0x1000d
1000507e:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10005082:	1000d7b7          	lui	a5,0x1000d
10005086:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000508a:	e399                	bnez	a5,10005090 <.L87>
1000508c:	30046073          	csrsi	mstatus,8

10005090 <.L87>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10005090:	fc440713          	addi	a4,s0,-60
10005094:	fdc40793          	addi	a5,s0,-36
10005098:	85ba                	mv	a1,a4
1000509a:	853e                	mv	a0,a5
1000509c:	f93fe0ef          	jal	1000402e <xTaskCheckForTimeOut>
100050a0:	87aa                	mv	a5,a0
100050a2:	e3a9                	bnez	a5,100050e4 <.L88>
        {
            /* The timeout has not expired.  If the queue is still empty place
             * the task on the list of tasks waiting to receive from the queue. */
            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
100050a4:	fe842503          	lw	a0,-24(s0)
100050a8:	2ac5                	jal	10005298 <prvIsQueueEmpty>
100050aa:	87aa                	mv	a5,a0
100050ac:	c795                	beqz	a5,100050d8 <.L89>
            {
                traceBLOCKING_ON_QUEUE_RECEIVE( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait );
100050ae:	fe842783          	lw	a5,-24(s0)
100050b2:	02478793          	addi	a5,a5,36
100050b6:	fc442703          	lw	a4,-60(s0)
100050ba:	85ba                	mv	a1,a4
100050bc:	853e                	mv	a0,a5
100050be:	c2ffe0ef          	jal	10003cec <vTaskPlaceOnEventList>
                prvUnlockQueue( pxQueue );
100050c2:	fe842503          	lw	a0,-24(s0)
100050c6:	206d                	jal	10005170 <prvUnlockQueue>

                if( xTaskResumeAll() == pdFALSE )
100050c8:	d2efe0ef          	jal	100035f6 <xTaskResumeAll>
100050cc:	87aa                	mv	a5,a0
100050ce:	e60793e3          	bnez	a5,10004f34 <.L91>
                {
                    taskYIELD_WITHIN_API();
100050d2:	00000073          	ecall
100050d6:	bdb9                	j	10004f34 <.L91>

100050d8 <.L89>:
            }
            else
            {
                /* The queue contains data again.  Loop back to try and read the
                 * data. */
                prvUnlockQueue( pxQueue );
100050d8:	fe842503          	lw	a0,-24(s0)
100050dc:	2851                	jal	10005170 <prvUnlockQueue>
                ( void ) xTaskResumeAll();
100050de:	d18fe0ef          	jal	100035f6 <xTaskResumeAll>
100050e2:	bd89                	j	10004f34 <.L91>

100050e4 <.L88>:
        }
        else
        {
            /* Timed out.  If there is no data in the queue exit, otherwise loop
             * back and attempt to read the data. */
            prvUnlockQueue( pxQueue );
100050e4:	fe842503          	lw	a0,-24(s0)
100050e8:	2061                	jal	10005170 <prvUnlockQueue>
            ( void ) xTaskResumeAll();
100050ea:	d0cfe0ef          	jal	100035f6 <xTaskResumeAll>

            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
100050ee:	fe842503          	lw	a0,-24(s0)
100050f2:	225d                	jal	10005298 <prvIsQueueEmpty>
100050f4:	87aa                	mv	a5,a0
100050f6:	e2078fe3          	beqz	a5,10004f34 <.L91>
            {
                traceQUEUE_RECEIVE_FAILED( pxQueue );
                traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                return errQUEUE_EMPTY;
100050fa:	4781                	li	a5,0

100050fc <.L92>:
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
    }
}
100050fc:	853e                	mv	a0,a5
100050fe:	50f2                	lw	ra,60(sp)
10005100:	5462                	lw	s0,56(sp)
10005102:	6121                	addi	sp,sp,64
10005104:	8082                	ret

10005106 <prvCopyDataFromQueue>:
}
/*-----------------------------------------------------------*/

static void prvCopyDataFromQueue( Queue_t * const pxQueue,
                                  void * const pvBuffer )
{
10005106:	1101                	addi	sp,sp,-32
10005108:	ce06                	sw	ra,28(sp)
1000510a:	cc22                	sw	s0,24(sp)
1000510c:	1000                	addi	s0,sp,32
1000510e:	fea42623          	sw	a0,-20(s0)
10005112:	feb42423          	sw	a1,-24(s0)
    if( pxQueue->uxItemSize != ( UBaseType_t ) 0 )
10005116:	fec42783          	lw	a5,-20(s0)
1000511a:	43bc                	lw	a5,64(a5)
1000511c:	c7a9                	beqz	a5,10005166 <.L171>
    {
        pxQueue->u.xQueue.pcReadFrom += pxQueue->uxItemSize;
1000511e:	fec42783          	lw	a5,-20(s0)
10005122:	47d8                	lw	a4,12(a5)
10005124:	fec42783          	lw	a5,-20(s0)
10005128:	43bc                	lw	a5,64(a5)
1000512a:	973e                	add	a4,a4,a5
1000512c:	fec42783          	lw	a5,-20(s0)
10005130:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom >= pxQueue->u.xQueue.pcTail )
10005132:	fec42783          	lw	a5,-20(s0)
10005136:	47d8                	lw	a4,12(a5)
10005138:	fec42783          	lw	a5,-20(s0)
1000513c:	479c                	lw	a5,8(a5)
1000513e:	00f76863          	bltu	a4,a5,1000514e <.L170>
        {
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead;
10005142:	fec42783          	lw	a5,-20(s0)
10005146:	4398                	lw	a4,0(a5)
10005148:	fec42783          	lw	a5,-20(s0)
1000514c:	c7d8                	sw	a4,12(a5)

1000514e <.L170>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        ( void ) memcpy( ( void * ) pvBuffer, ( void * ) pxQueue->u.xQueue.pcReadFrom, ( size_t ) pxQueue->uxItemSize );
1000514e:	fec42783          	lw	a5,-20(s0)
10005152:	47d8                	lw	a4,12(a5)
10005154:	fec42783          	lw	a5,-20(s0)
10005158:	43bc                	lw	a5,64(a5)
1000515a:	863e                	mv	a2,a5
1000515c:	85ba                	mv	a1,a4
1000515e:	fe842503          	lw	a0,-24(s0)
10005162:	68a040ef          	jal	100097ec <memcpy>

10005166 <.L171>:
    }
}
10005166:	0001                	nop
10005168:	40f2                	lw	ra,28(sp)
1000516a:	4462                	lw	s0,24(sp)
1000516c:	6105                	addi	sp,sp,32
1000516e:	8082                	ret

10005170 <prvUnlockQueue>:
/*-----------------------------------------------------------*/

static void prvUnlockQueue( Queue_t * const pxQueue )
{
10005170:	7179                	addi	sp,sp,-48
10005172:	d606                	sw	ra,44(sp)
10005174:	d422                	sw	s0,40(sp)
10005176:	1800                	addi	s0,sp,48
10005178:	fca42e23          	sw	a0,-36(s0)

    /* The lock counts contains the number of extra data items placed or
     * removed from the queue while the queue was locked.  When a queue is
     * locked items can be added or removed, but the event lists cannot be
     * updated. */
    taskENTER_CRITICAL();
1000517c:	30047073          	csrci	mstatus,8
10005180:	1000d7b7          	lui	a5,0x1000d
10005184:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005188:	00178713          	addi	a4,a5,1
1000518c:	1000d7b7          	lui	a5,0x1000d
10005190:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>

10005194 <.LBB14>:
    {
        int8_t cTxLock = pxQueue->cTxLock;
10005194:	fdc42783          	lw	a5,-36(s0)
10005198:	0457c783          	lbu	a5,69(a5)
1000519c:	fef407a3          	sb	a5,-17(s0)

        /* See if data was added to the queue while it was locked. */
        while( cTxLock > queueLOCKED_UNMODIFIED )
100051a0:	a03d                	j	100051ce <.L173>

100051a2 <.L177>:
            }
            #else /* configUSE_QUEUE_SETS */
            {
                /* Tasks that are removed from the event list will get added to
                 * the pending ready list as the scheduler is still suspended. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
100051a2:	fdc42783          	lw	a5,-36(s0)
100051a6:	53dc                	lw	a5,36(a5)
100051a8:	cb85                	beqz	a5,100051d8 <.L185>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
100051aa:	fdc42783          	lw	a5,-36(s0)
100051ae:	02478793          	addi	a5,a5,36
100051b2:	853e                	mv	a0,a5
100051b4:	c0dfe0ef          	jal	10003dc0 <xTaskRemoveFromEventList>
100051b8:	87aa                	mv	a5,a0
100051ba:	c399                	beqz	a5,100051c0 <.L175>
                    {
                        /* The task waiting has a higher priority so record that
                         * a context switch is required. */
                        vTaskMissedYield();
100051bc:	f87fe0ef          	jal	10004142 <vTaskMissedYield>

100051c0 <.L175>:
                    break;
                }
            }
            #endif /* configUSE_QUEUE_SETS */

            --cTxLock;
100051c0:	fef44783          	lbu	a5,-17(s0)
100051c4:	17fd                	addi	a5,a5,-1
100051c6:	0ff7f793          	zext.b	a5,a5
100051ca:	fef407a3          	sb	a5,-17(s0)

100051ce <.L173>:
        while( cTxLock > queueLOCKED_UNMODIFIED )
100051ce:	fef40783          	lb	a5,-17(s0)
100051d2:	fcf048e3          	bgtz	a5,100051a2 <.L177>
100051d6:	a011                	j	100051da <.L176>

100051d8 <.L185>:
                    break;
100051d8:	0001                	nop

100051da <.L176>:
        }

        pxQueue->cTxLock = queueUNLOCKED;
100051da:	fdc42783          	lw	a5,-36(s0)
100051de:	577d                	li	a4,-1
100051e0:	04e782a3          	sb	a4,69(a5)

100051e4 <.LBE14>:
    }
    taskEXIT_CRITICAL();
100051e4:	1000d7b7          	lui	a5,0x1000d
100051e8:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100051ec:	fff78713          	addi	a4,a5,-1
100051f0:	1000d7b7          	lui	a5,0x1000d
100051f4:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
100051f8:	1000d7b7          	lui	a5,0x1000d
100051fc:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005200:	e399                	bnez	a5,10005206 <.L178>
10005202:	30046073          	csrsi	mstatus,8

10005206 <.L178>:

    /* Do the same for the Rx lock. */
    taskENTER_CRITICAL();
10005206:	30047073          	csrci	mstatus,8
1000520a:	1000d7b7          	lui	a5,0x1000d
1000520e:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005212:	00178713          	addi	a4,a5,1
10005216:	1000d7b7          	lui	a5,0x1000d
1000521a:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>

1000521e <.LBB15>:
    {
        int8_t cRxLock = pxQueue->cRxLock;
1000521e:	fdc42783          	lw	a5,-36(s0)
10005222:	0447c783          	lbu	a5,68(a5)
10005226:	fef40723          	sb	a5,-18(s0)

        while( cRxLock > queueLOCKED_UNMODIFIED )
1000522a:	a035                	j	10005256 <.L179>

1000522c <.L183>:
        {
            if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
1000522c:	fdc42783          	lw	a5,-36(s0)
10005230:	4b9c                	lw	a5,16(a5)
10005232:	c79d                	beqz	a5,10005260 <.L186>
            {
                if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10005234:	fdc42783          	lw	a5,-36(s0)
10005238:	07c1                	addi	a5,a5,16
1000523a:	853e                	mv	a0,a5
1000523c:	b85fe0ef          	jal	10003dc0 <xTaskRemoveFromEventList>
10005240:	87aa                	mv	a5,a0
10005242:	c399                	beqz	a5,10005248 <.L181>
                {
                    vTaskMissedYield();
10005244:	efffe0ef          	jal	10004142 <vTaskMissedYield>

10005248 <.L181>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                --cRxLock;
10005248:	fee44783          	lbu	a5,-18(s0)
1000524c:	17fd                	addi	a5,a5,-1
1000524e:	0ff7f793          	zext.b	a5,a5
10005252:	fef40723          	sb	a5,-18(s0)

10005256 <.L179>:
        while( cRxLock > queueLOCKED_UNMODIFIED )
10005256:	fee40783          	lb	a5,-18(s0)
1000525a:	fcf049e3          	bgtz	a5,1000522c <.L183>
1000525e:	a011                	j	10005262 <.L182>

10005260 <.L186>:
            }
            else
            {
                break;
10005260:	0001                	nop

10005262 <.L182>:
            }
        }

        pxQueue->cRxLock = queueUNLOCKED;
10005262:	fdc42783          	lw	a5,-36(s0)
10005266:	577d                	li	a4,-1
10005268:	04e78223          	sb	a4,68(a5)

1000526c <.LBE15>:
    }
    taskEXIT_CRITICAL();
1000526c:	1000d7b7          	lui	a5,0x1000d
10005270:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005274:	fff78713          	addi	a4,a5,-1
10005278:	1000d7b7          	lui	a5,0x1000d
1000527c:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
10005280:	1000d7b7          	lui	a5,0x1000d
10005284:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005288:	e399                	bnez	a5,1000528e <.L187>
1000528a:	30046073          	csrsi	mstatus,8

1000528e <.L187>:
}
1000528e:	0001                	nop
10005290:	50b2                	lw	ra,44(sp)
10005292:	5422                	lw	s0,40(sp)
10005294:	6145                	addi	sp,sp,48
10005296:	8082                	ret

10005298 <prvIsQueueEmpty>:
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueEmpty( const Queue_t * pxQueue )
{
10005298:	7179                	addi	sp,sp,-48
1000529a:	d606                	sw	ra,44(sp)
1000529c:	d422                	sw	s0,40(sp)
1000529e:	1800                	addi	s0,sp,48
100052a0:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
100052a4:	30047073          	csrci	mstatus,8
100052a8:	1000d7b7          	lui	a5,0x1000d
100052ac:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100052b0:	00178713          	addi	a4,a5,1
100052b4:	1000d7b7          	lui	a5,0x1000d
100052b8:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0 )
100052bc:	fdc42783          	lw	a5,-36(s0)
100052c0:	5f9c                	lw	a5,56(a5)
100052c2:	e789                	bnez	a5,100052cc <.L189>
        {
            xReturn = pdTRUE;
100052c4:	4785                	li	a5,1
100052c6:	fef42623          	sw	a5,-20(s0)
100052ca:	a019                	j	100052d0 <.L190>

100052cc <.L189>:
        }
        else
        {
            xReturn = pdFALSE;
100052cc:	fe042623          	sw	zero,-20(s0)

100052d0 <.L190>:
        }
    }
    taskEXIT_CRITICAL();
100052d0:	1000d7b7          	lui	a5,0x1000d
100052d4:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100052d8:	fff78713          	addi	a4,a5,-1
100052dc:	1000d7b7          	lui	a5,0x1000d
100052e0:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
100052e4:	1000d7b7          	lui	a5,0x1000d
100052e8:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100052ec:	e399                	bnez	a5,100052f2 <.L191>
100052ee:	30046073          	csrsi	mstatus,8

100052f2 <.L191>:

    return xReturn;
100052f2:	fec42783          	lw	a5,-20(s0)
}
100052f6:	853e                	mv	a0,a5
100052f8:	50b2                	lw	ra,44(sp)
100052fa:	5422                	lw	s0,40(sp)
100052fc:	6145                	addi	sp,sp,48
100052fe:	8082                	ret

10005300 <vQueueAddToRegistry>:

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueAddToRegistry( QueueHandle_t xQueue,
                              const char * pcQueueName )
    {
10005300:	7179                	addi	sp,sp,-48
10005302:	d606                	sw	ra,44(sp)
10005304:	d422                	sw	s0,40(sp)
10005306:	1800                	addi	s0,sp,48
10005308:	fca42e23          	sw	a0,-36(s0)
1000530c:	fcb42c23          	sw	a1,-40(s0)
        UBaseType_t ux;
        QueueRegistryItem_t * pxEntryToWrite = NULL;
10005310:	fe042423          	sw	zero,-24(s0)

        traceENTER_vQueueAddToRegistry( xQueue, pcQueueName );

        configASSERT( xQueue );

        if( pcQueueName != NULL )
10005314:	fd842783          	lw	a5,-40(s0)
10005318:	cfbd                	beqz	a5,10005396 <.L207>
        {
            /* See if there is an empty space in the registry.  A NULL name denotes
             * a free slot. */
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
1000531a:	fe042623          	sw	zero,-20(s0)
1000531e:	a0bd                	j	1000538c <.L208>

10005320 <.L211>:
            {
                /* Replace an existing entry if the queue is already in the registry. */
                if( xQueue == xQueueRegistry[ ux ].xHandle )
10005320:	1001d7b7          	lui	a5,0x1001d
10005324:	dd078713          	addi	a4,a5,-560 # 1001cdd0 <xQueueRegistry>
10005328:	fec42783          	lw	a5,-20(s0)
1000532c:	078e                	slli	a5,a5,0x3
1000532e:	97ba                	add	a5,a5,a4
10005330:	43dc                	lw	a5,4(a5)
10005332:	fdc42703          	lw	a4,-36(s0)
10005336:	00f71e63          	bne	a4,a5,10005352 <.L209>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
1000533a:	fec42783          	lw	a5,-20(s0)
1000533e:	00379713          	slli	a4,a5,0x3
10005342:	1001d7b7          	lui	a5,0x1001d
10005346:	dd078793          	addi	a5,a5,-560 # 1001cdd0 <xQueueRegistry>
1000534a:	97ba                	add	a5,a5,a4
1000534c:	fef42423          	sw	a5,-24(s0)
                    break;
10005350:	a099                	j	10005396 <.L207>

10005352 <.L209>:
                }
                /* Otherwise, store in the next empty location */
                else if( ( pxEntryToWrite == NULL ) && ( xQueueRegistry[ ux ].pcQueueName == NULL ) )
10005352:	fe842783          	lw	a5,-24(s0)
10005356:	e795                	bnez	a5,10005382 <.L210>
10005358:	1001d7b7          	lui	a5,0x1001d
1000535c:	dd078713          	addi	a4,a5,-560 # 1001cdd0 <xQueueRegistry>
10005360:	fec42783          	lw	a5,-20(s0)
10005364:	078e                	slli	a5,a5,0x3
10005366:	97ba                	add	a5,a5,a4
10005368:	439c                	lw	a5,0(a5)
1000536a:	ef81                	bnez	a5,10005382 <.L210>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
1000536c:	fec42783          	lw	a5,-20(s0)
10005370:	00379713          	slli	a4,a5,0x3
10005374:	1001d7b7          	lui	a5,0x1001d
10005378:	dd078793          	addi	a5,a5,-560 # 1001cdd0 <xQueueRegistry>
1000537c:	97ba                	add	a5,a5,a4
1000537e:	fef42423          	sw	a5,-24(s0)

10005382 <.L210>:
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10005382:	fec42783          	lw	a5,-20(s0)
10005386:	0785                	addi	a5,a5,1
10005388:	fef42623          	sw	a5,-20(s0)

1000538c <.L208>:
1000538c:	fec42703          	lw	a4,-20(s0)
10005390:	479d                	li	a5,7
10005392:	f8e7f7e3          	bgeu	a5,a4,10005320 <.L211>

10005396 <.L207>:
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }

        if( pxEntryToWrite != NULL )
10005396:	fe842783          	lw	a5,-24(s0)
1000539a:	cb99                	beqz	a5,100053b0 <.L213>
        {
            /* Store the information on this queue. */
            pxEntryToWrite->pcQueueName = pcQueueName;
1000539c:	fe842783          	lw	a5,-24(s0)
100053a0:	fd842703          	lw	a4,-40(s0)
100053a4:	c398                	sw	a4,0(a5)
            pxEntryToWrite->xHandle = xQueue;
100053a6:	fe842783          	lw	a5,-24(s0)
100053aa:	fdc42703          	lw	a4,-36(s0)
100053ae:	c3d8                	sw	a4,4(a5)

100053b0 <.L213>:

            traceQUEUE_REGISTRY_ADD( xQueue, pcQueueName );
        }

        traceRETURN_vQueueAddToRegistry();
    }
100053b0:	0001                	nop
100053b2:	50b2                	lw	ra,44(sp)
100053b4:	5422                	lw	s0,40(sp)
100053b6:	6145                	addi	sp,sp,48
100053b8:	8082                	ret

100053ba <vQueueWaitForMessageRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vQueueWaitForMessageRestricted( QueueHandle_t xQueue,
                                         TickType_t xTicksToWait,
                                         const BaseType_t xWaitIndefinitely )
    {
100053ba:	7179                	addi	sp,sp,-48
100053bc:	d606                	sw	ra,44(sp)
100053be:	d422                	sw	s0,40(sp)
100053c0:	1800                	addi	s0,sp,48
100053c2:	fca42e23          	sw	a0,-36(s0)
100053c6:	fcb42c23          	sw	a1,-40(s0)
100053ca:	fcc42a23          	sw	a2,-44(s0)
        Queue_t * const pxQueue = xQueue;
100053ce:	fdc42783          	lw	a5,-36(s0)
100053d2:	fef42623          	sw	a5,-20(s0)
         *  will not actually cause the task to block, just place it on a blocked
         *  list.  It will not block until the scheduler is unlocked - at which
         *  time a yield will be performed.  If an item is added to the queue while
         *  the queue is locked, and the calling task blocks on the queue, then the
         *  calling task will be immediately unblocked when the queue is unlocked. */
        prvLockQueue( pxQueue );
100053d6:	30047073          	csrci	mstatus,8
100053da:	1000d7b7          	lui	a5,0x1000d
100053de:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
100053e2:	00178713          	addi	a4,a5,1
100053e6:	1000d7b7          	lui	a5,0x1000d
100053ea:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
100053ee:	fec42783          	lw	a5,-20(s0)
100053f2:	0447c783          	lbu	a5,68(a5)
100053f6:	01879713          	slli	a4,a5,0x18
100053fa:	8761                	srai	a4,a4,0x18
100053fc:	57fd                	li	a5,-1
100053fe:	00f71663          	bne	a4,a5,1000540a <.L226>
10005402:	fec42783          	lw	a5,-20(s0)
10005406:	04078223          	sb	zero,68(a5)

1000540a <.L226>:
1000540a:	fec42783          	lw	a5,-20(s0)
1000540e:	0457c783          	lbu	a5,69(a5)
10005412:	01879713          	slli	a4,a5,0x18
10005416:	8761                	srai	a4,a4,0x18
10005418:	57fd                	li	a5,-1
1000541a:	00f71663          	bne	a4,a5,10005426 <.L227>
1000541e:	fec42783          	lw	a5,-20(s0)
10005422:	040782a3          	sb	zero,69(a5)

10005426 <.L227>:
10005426:	1000d7b7          	lui	a5,0x1000d
1000542a:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000542e:	fff78713          	addi	a4,a5,-1
10005432:	1000d7b7          	lui	a5,0x1000d
10005436:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
1000543a:	1000d7b7          	lui	a5,0x1000d
1000543e:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005442:	e399                	bnez	a5,10005448 <.L228>
10005444:	30046073          	csrsi	mstatus,8

10005448 <.L228>:

        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0U )
10005448:	fec42783          	lw	a5,-20(s0)
1000544c:	5f9c                	lw	a5,56(a5)
1000544e:	ef81                	bnez	a5,10005466 <.L229>
        {
            /* There is nothing in the queue, block for the specified period. */
            vTaskPlaceOnEventListRestricted( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait, xWaitIndefinitely );
10005450:	fec42783          	lw	a5,-20(s0)
10005454:	02478793          	addi	a5,a5,36
10005458:	fd442603          	lw	a2,-44(s0)
1000545c:	fd842583          	lw	a1,-40(s0)
10005460:	853e                	mv	a0,a5
10005462:	8c1fe0ef          	jal	10003d22 <vTaskPlaceOnEventListRestricted>

10005466 <.L229>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        prvUnlockQueue( pxQueue );
10005466:	fec42503          	lw	a0,-20(s0)
1000546a:	3319                	jal	10005170 <prvUnlockQueue>

        traceRETURN_vQueueWaitForMessageRestricted();
    }
1000546c:	0001                	nop
1000546e:	50b2                	lw	ra,44(sp)
10005470:	5422                	lw	s0,40(sp)
10005472:	6145                	addi	sp,sp,48
10005474:	8082                	ret

10005476 <vPortSetupTimerInterrupt>:
/*-----------------------------------------------------------*/

#if ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 )

    void vPortSetupTimerInterrupt( void )
    {
10005476:	7179                	addi	sp,sp,-48
10005478:	d606                	sw	ra,44(sp)
1000547a:	d422                	sw	s0,40(sp)
1000547c:	1800                	addi	s0,sp,48
        uint32_t ulCurrentTimeHigh, ulCurrentTimeLow;
        volatile uint32_t * const pulTimeHigh = ( volatile uint32_t * const ) ( ( configMTIME_BASE_ADDRESS ) + 4UL ); /* 8-byte type so high 32-bit word is 4 bytes up. */
1000547e:	80001f37          	lui	t5,0x80001
10005482:	0f11                	addi	t5,t5,4 # 80001004 <__sstack+0x6ff01004>
10005484:	ffe42623          	sw	t5,-20(s0)
        volatile uint32_t * const pulTimeLow = ( volatile uint32_t * const ) ( configMTIME_BASE_ADDRESS );
10005488:	80001f37          	lui	t5,0x80001
1000548c:	ffe42423          	sw	t5,-24(s0)
        volatile uint32_t ulHartId;

        __asm volatile ( "csrr %0, mhartid" : "=r" ( ulHartId ) );
10005490:	f1402f73          	csrr	t5,mhartid
10005494:	fde42e23          	sw	t5,-36(s0)

        pullMachineTimerCompareRegister = ( volatile uint64_t * ) ( ullMachineTimerCompareRegisterBase + ( ulHartId * sizeof( uint64_t ) ) );
10005498:	fdc42f03          	lw	t5,-36(s0)
1000549c:	003f1f93          	slli	t6,t5,0x3
100054a0:	80001f37          	lui	t5,0x80001
100054a4:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ff01008>
100054a6:	9f7e                	add	t5,t5,t6
100054a8:	8ffa                	mv	t6,t5
100054aa:	10021f37          	lui	t5,0x10021
100054ae:	e1ff2c23          	sw	t6,-488(t5) # 10020e18 <pullMachineTimerCompareRegister>

100054b2 <.L2>:

        do
        {
            ulCurrentTimeHigh = *pulTimeHigh;
100054b2:	fec42f03          	lw	t5,-20(s0)
100054b6:	000f2f03          	lw	t5,0(t5)
100054ba:	ffe42223          	sw	t5,-28(s0)
            ulCurrentTimeLow = *pulTimeLow;
100054be:	fe842f03          	lw	t5,-24(s0)
100054c2:	000f2f03          	lw	t5,0(t5)
100054c6:	ffe42023          	sw	t5,-32(s0)
        } while( ulCurrentTimeHigh != *pulTimeHigh );
100054ca:	fec42f03          	lw	t5,-20(s0)
100054ce:	000f2f03          	lw	t5,0(t5)
100054d2:	fe442f83          	lw	t6,-28(s0)
100054d6:	fdef9ee3          	bne	t6,t5,100054b2 <.L2>

        ullNextTime = ( uint64_t ) ulCurrentTimeHigh;
100054da:	fe442f03          	lw	t5,-28(s0)
100054de:	8e7a                	mv	t3,t5
100054e0:	4e81                	li	t4,0
100054e2:	10021f37          	lui	t5,0x10021
100054e6:	e1cf2823          	sw	t3,-496(t5) # 10020e10 <ullNextTime>
100054ea:	e1df2a23          	sw	t4,-492(t5)
        ullNextTime <<= 32ULL; /* High 4-byte word is 32-bits up. */
100054ee:	10021e37          	lui	t3,0x10021
100054f2:	e14e2e83          	lw	t4,-492(t3) # 10020e14 <ullNextTime+0x4>
100054f6:	e10e2e03          	lw	t3,-496(t3)
100054fa:	000e1393          	slli	t2,t3,0x0
100054fe:	4301                	li	t1,0
10005500:	10021e37          	lui	t3,0x10021
10005504:	e06e2823          	sw	t1,-496(t3) # 10020e10 <ullNextTime>
10005508:	e07e2a23          	sw	t2,-492(t3)
        ullNextTime |= ( uint64_t ) ulCurrentTimeLow;
1000550c:	fe042303          	lw	t1,-32(s0)
10005510:	871a                	mv	a4,t1
10005512:	4781                	li	a5,0
10005514:	10021337          	lui	t1,0x10021
10005518:	e1432383          	lw	t2,-492(t1) # 10020e14 <ullNextTime+0x4>
1000551c:	e1032303          	lw	t1,-496(t1)
10005520:	00676833          	or	a6,a4,t1
10005524:	0077e8b3          	or	a7,a5,t2
10005528:	100217b7          	lui	a5,0x10021
1000552c:	e107a823          	sw	a6,-496(a5) # 10020e10 <ullNextTime>
10005530:	e117aa23          	sw	a7,-492(a5)
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10005534:	6789                	lui	a5,0x2
10005536:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x53>
1000553a:	853e                	mv	a0,a5
1000553c:	4581                	li	a1,0
1000553e:	100217b7          	lui	a5,0x10021
10005542:	e107a803          	lw	a6,-496(a5) # 10020e10 <ullNextTime>
10005546:	e147a883          	lw	a7,-492(a5)
1000554a:	01050733          	add	a4,a0,a6
1000554e:	833a                	mv	t1,a4
10005550:	00a33333          	sltu	t1,t1,a0
10005554:	011587b3          	add	a5,a1,a7
10005558:	00f305b3          	add	a1,t1,a5
1000555c:	87ae                	mv	a5,a1
1000555e:	100215b7          	lui	a1,0x10021
10005562:	e0e5a823          	sw	a4,-496(a1) # 10020e10 <ullNextTime>
10005566:	e0f5aa23          	sw	a5,-492(a1)
        *pullMachineTimerCompareRegister = ullNextTime;
1000556a:	100217b7          	lui	a5,0x10021
1000556e:	e187a583          	lw	a1,-488(a5) # 10020e18 <pullMachineTimerCompareRegister>
10005572:	100217b7          	lui	a5,0x10021
10005576:	e107a703          	lw	a4,-496(a5) # 10020e10 <ullNextTime>
1000557a:	e147a783          	lw	a5,-492(a5)
1000557e:	c198                	sw	a4,0(a1)
10005580:	c1dc                	sw	a5,4(a1)

        /* Prepare the time to use after the next tick interrupt. */
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10005582:	6789                	lui	a5,0x2
10005584:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x53>
10005588:	863e                	mv	a2,a5
1000558a:	4681                	li	a3,0
1000558c:	100217b7          	lui	a5,0x10021
10005590:	e107a503          	lw	a0,-496(a5) # 10020e10 <ullNextTime>
10005594:	e147a583          	lw	a1,-492(a5)
10005598:	00a60733          	add	a4,a2,a0
1000559c:	883a                	mv	a6,a4
1000559e:	00c83833          	sltu	a6,a6,a2
100055a2:	00b687b3          	add	a5,a3,a1
100055a6:	00f806b3          	add	a3,a6,a5
100055aa:	87b6                	mv	a5,a3
100055ac:	100216b7          	lui	a3,0x10021
100055b0:	e0e6a823          	sw	a4,-496(a3) # 10020e10 <ullNextTime>
100055b4:	e0f6aa23          	sw	a5,-492(a3)
    }
100055b8:	0001                	nop
100055ba:	50b2                	lw	ra,44(sp)
100055bc:	5422                	lw	s0,40(sp)
100055be:	6145                	addi	sp,sp,48
100055c0:	8082                	ret

100055c2 <xPortStartScheduler>:

#endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIME_BASE_ADDRESS != 0 ) */
/*-----------------------------------------------------------*/

BaseType_t xPortStartScheduler( void )
{
100055c2:	1141                	addi	sp,sp,-16
100055c4:	c606                	sw	ra,12(sp)
100055c6:	c422                	sw	s0,8(sp)
100055c8:	0800                	addi	s0,sp,16
    #endif /* configASSERT_DEFINED */

    /* If there is a CLINT then it is ok to use the default implementation
     * in this file, otherwise vPortSetupTimerInterrupt() must be implemented to
     * configure whichever clock is to be used to generate the tick interrupt. */
    vPortSetupTimerInterrupt();
100055ca:	3575                	jal	10005476 <vPortSetupTimerInterrupt>
    #if ( ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) )
    {
        /* Enable mtime and external interrupts.  1<<7 for timer interrupt,
         * 1<<11 for external interrupt.  _RB_ What happens here when mtime is
         * not present as with pulpino? */
        __asm volatile ( "csrs mie, %0" ::"r" ( 0x880 ) );
100055cc:	6785                	lui	a5,0x1
100055ce:	88078793          	addi	a5,a5,-1920 # 880 <.LLRL0+0x249>
100055d2:	3047a073          	csrs	mie,a5
    }
    #endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) */

    xPortStartFirstTask();
100055d6:	ffffc0ef          	jal	100025d4 <xPortStartFirstTask>

    /* Should not get here as after calling xPortStartFirstTask() only tasks
     * should be executing. */
    return pdFAIL;
100055da:	4781                	li	a5,0
}
100055dc:	853e                	mv	a0,a5
100055de:	40b2                	lw	ra,12(sp)
100055e0:	4422                	lw	s0,8(sp)
100055e2:	0141                	addi	sp,sp,16
100055e4:	8082                	ret

100055e6 <freertos_rs_vTaskStartScheduler>:
// Just for testing
void freertos_rs_invoke_configASSERT() {
	configASSERT(0);
}

void freertos_rs_vTaskStartScheduler() {
100055e6:	1141                	addi	sp,sp,-16
100055e8:	c606                	sw	ra,12(sp)
100055ea:	c422                	sw	s0,8(sp)
100055ec:	0800                	addi	s0,sp,16
	vTaskStartScheduler();
100055ee:	f83fd0ef          	jal	10003570 <vTaskStartScheduler>
}
100055f2:	0001                	nop
100055f4:	40b2                	lw	ra,12(sp)
100055f6:	4422                	lw	s0,8(sp)
100055f8:	0141                	addi	sp,sp,16
100055fa:	8082                	ret

100055fc <freertos_rs_pvPortMalloc>:

BaseType_t freertos_rt_xTaskGetSchedulerState(void) {
	return xTaskGetSchedulerState();
}

void *freertos_rs_pvPortMalloc(size_t xWantedSize) {
100055fc:	1101                	addi	sp,sp,-32
100055fe:	ce06                	sw	ra,28(sp)
10005600:	cc22                	sw	s0,24(sp)
10005602:	1000                	addi	s0,sp,32
10005604:	fea42623          	sw	a0,-20(s0)
	return pvPortMalloc(xWantedSize);
10005608:	fec42503          	lw	a0,-20(s0)
1000560c:	c26fd0ef          	jal	10002a32 <pvPortMalloc>
10005610:	87aa                	mv	a5,a0
}
10005612:	853e                	mv	a0,a5
10005614:	40f2                	lw	ra,28(sp)
10005616:	4462                	lw	s0,24(sp)
10005618:	6105                	addi	sp,sp,32
1000561a:	8082                	ret

1000561c <freertos_rs_vPortFree>:

void freertos_rs_vPortFree(void *pv) {
1000561c:	1101                	addi	sp,sp,-32
1000561e:	ce06                	sw	ra,28(sp)
10005620:	cc22                	sw	s0,24(sp)
10005622:	1000                	addi	s0,sp,32
10005624:	fea42623          	sw	a0,-20(s0)
	vPortFree(pv);
10005628:	fec42503          	lw	a0,-20(s0)
1000562c:	dfefd0ef          	jal	10002c2a <vPortFree>
}
10005630:	0001                	nop
10005632:	40f2                	lw	ra,28(sp)
10005634:	4462                	lw	s0,24(sp)
10005636:	6105                	addi	sp,sp,32
10005638:	8082                	ret

1000563a <freertos_rs_spawn_task>:

	return 1;
}


UBaseType_t freertos_rs_spawn_task(TaskFunction_t entry_point, void* pvParameters, const char * const name, uint8_t name_len, uint16_t stack_size, UBaseType_t priority, TaskHandle_t* task_handle) {
1000563a:	715d                	addi	sp,sp,-80
1000563c:	c686                	sw	ra,76(sp)
1000563e:	c4a2                	sw	s0,72(sp)
10005640:	0880                	addi	s0,sp,80
10005642:	fca42623          	sw	a0,-52(s0)
10005646:	fcb42423          	sw	a1,-56(s0)
1000564a:	fcc42223          	sw	a2,-60(s0)
1000564e:	faf42e23          	sw	a5,-68(s0)
10005652:	fb042c23          	sw	a6,-72(s0)
10005656:	87b6                	mv	a5,a3
10005658:	fcf401a3          	sb	a5,-61(s0)
1000565c:	87ba                	mv	a5,a4
1000565e:	fcf41023          	sh	a5,-64(s0)
	char c_name[configMAX_TASK_NAME_LEN] = {0};
10005662:	fc042c23          	sw	zero,-40(s0)
10005666:	fc042e23          	sw	zero,-36(s0)
1000566a:	fe042023          	sw	zero,-32(s0)
1000566e:	fe042223          	sw	zero,-28(s0)

10005672 <.LBB2>:
	for (int i = 0; i < name_len; i++) {
10005672:	fe042623          	sw	zero,-20(s0)
10005676:	a805                	j	100056a6 <.L68>

10005678 <.L71>:
		c_name[i] = name[i];
10005678:	fec42783          	lw	a5,-20(s0)
1000567c:	fc442703          	lw	a4,-60(s0)
10005680:	97ba                	add	a5,a5,a4
10005682:	0007c703          	lbu	a4,0(a5)
10005686:	fec42783          	lw	a5,-20(s0)
1000568a:	17c1                	addi	a5,a5,-16
1000568c:	97a2                	add	a5,a5,s0
1000568e:	fee78423          	sb	a4,-24(a5)

		if (i == configMAX_TASK_NAME_LEN - 1) {
10005692:	fec42703          	lw	a4,-20(s0)
10005696:	47bd                	li	a5,15
10005698:	00f70e63          	beq	a4,a5,100056b4 <.L75>
	for (int i = 0; i < name_len; i++) {
1000569c:	fec42783          	lw	a5,-20(s0)
100056a0:	0785                	addi	a5,a5,1
100056a2:	fef42623          	sw	a5,-20(s0)

100056a6 <.L68>:
100056a6:	fc344783          	lbu	a5,-61(s0)
100056aa:	fec42703          	lw	a4,-20(s0)
100056ae:	fcf745e3          	blt	a4,a5,10005678 <.L71>
100056b2:	a011                	j	100056b6 <.L70>

100056b4 <.L75>:
			break;
100056b4:	0001                	nop

100056b6 <.L70>:
		}
	}

	BaseType_t ret = xTaskCreate(entry_point, c_name, stack_size, pvParameters, priority, task_handle);
100056b6:	fc045603          	lhu	a2,-64(s0)
100056ba:	fd840593          	addi	a1,s0,-40
100056be:	fb842783          	lw	a5,-72(s0)
100056c2:	fbc42703          	lw	a4,-68(s0)
100056c6:	fc842683          	lw	a3,-56(s0)
100056ca:	fcc42503          	lw	a0,-52(s0)
100056ce:	8cffd0ef          	jal	10002f9c <xTaskCreate>
100056d2:	fea42423          	sw	a0,-24(s0)

	if (ret != pdPASS) {
100056d6:	fe842703          	lw	a4,-24(s0)
100056da:	4785                	li	a5,1
100056dc:	00f70463          	beq	a4,a5,100056e4 <.L72>
		return 1;
100056e0:	4785                	li	a5,1
100056e2:	a011                	j	100056e6 <.L74>

100056e4 <.L72>:
	}

	configASSERT(task_handle);

	return 0;
100056e4:	4781                	li	a5,0

100056e6 <.L74>:
}
100056e6:	853e                	mv	a0,a5
100056e8:	40b6                	lw	ra,76(sp)
100056ea:	4426                	lw	s0,72(sp)
100056ec:	6161                	addi	sp,sp,80
100056ee:	8082                	ret

100056f0 <freertos_rs_delete_task>:

#if (INCLUDE_vTaskDelete == 1)
void freertos_rs_delete_task(TaskHandle_t task) {
100056f0:	1101                	addi	sp,sp,-32
100056f2:	ce06                	sw	ra,28(sp)
100056f4:	cc22                	sw	s0,24(sp)
100056f6:	1000                	addi	s0,sp,32
100056f8:	fea42623          	sw	a0,-20(s0)
	vTaskDelete(task);
100056fc:	fec42503          	lw	a0,-20(s0)
10005700:	c0ffd0ef          	jal	1000330e <vTaskDelete>
}
10005704:	0001                	nop
10005706:	40f2                	lw	ra,28(sp)
10005708:	4462                	lw	s0,24(sp)
1000570a:	6105                	addi	sp,sp,32
1000570c:	8082                	ret

1000570e <freertos_rs_get_current_task>:
	}
	return 0;
}

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_MUTEXES == 1 ) )
TaskHandle_t freertos_rs_get_current_task() {
1000570e:	1141                	addi	sp,sp,-16
10005710:	c606                	sw	ra,12(sp)
10005712:	c422                	sw	s0,8(sp)
10005714:	0800                	addi	s0,sp,16
	return xTaskGetCurrentTaskHandle();
10005716:	bfbfe0ef          	jal	10004310 <xTaskGetCurrentTaskHandle>
1000571a:	87aa                	mv	a5,a0
}
1000571c:	853e                	mv	a0,a5
1000571e:	40b2                	lw	ra,12(sp)
10005720:	4422                	lw	s0,8(sp)
10005722:	0141                	addi	sp,sp,16
10005724:	8082                	ret

10005726 <freertos_rs_enter_critical>:
	return pvTimerGetTimerID(timer);
}

#endif

void freertos_rs_enter_critical() {
10005726:	1141                	addi	sp,sp,-16
10005728:	c606                	sw	ra,12(sp)
1000572a:	c422                	sw	s0,8(sp)
1000572c:	0800                	addi	s0,sp,16
	taskENTER_CRITICAL();
1000572e:	30047073          	csrci	mstatus,8
10005732:	1000d7b7          	lui	a5,0x1000d
10005736:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
1000573a:	00178713          	addi	a4,a5,1
1000573e:	1000d7b7          	lui	a5,0x1000d
10005742:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
}
10005746:	0001                	nop
10005748:	40b2                	lw	ra,12(sp)
1000574a:	4422                	lw	s0,8(sp)
1000574c:	0141                	addi	sp,sp,16
1000574e:	8082                	ret

10005750 <freertos_rs_exit_critical>:

void freertos_rs_exit_critical() {
10005750:	1141                	addi	sp,sp,-16
10005752:	c606                	sw	ra,12(sp)
10005754:	c422                	sw	s0,8(sp)
10005756:	0800                	addi	s0,sp,16
	taskEXIT_CRITICAL();
10005758:	1000d7b7          	lui	a5,0x1000d
1000575c:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005760:	fff78713          	addi	a4,a5,-1
10005764:	1000d7b7          	lui	a5,0x1000d
10005768:	fae7a223          	sw	a4,-92(a5) # 1000cfa4 <xCriticalNesting>
1000576c:	1000d7b7          	lui	a5,0x1000d
10005770:	fa47a783          	lw	a5,-92(a5) # 1000cfa4 <xCriticalNesting>
10005774:	e399                	bnez	a5,1000577a <.L158>
10005776:	30046073          	csrsi	mstatus,8

1000577a <.L158>:
}
1000577a:	0001                	nop
1000577c:	40b2                	lw	ra,12(sp)
1000577e:	4422                	lw	s0,8(sp)
10005780:	0141                	addi	sp,sp,16
10005782:	8082                	ret

10005784 <_dispatch_core_interrupt>:
//! to adapt for the target needs (and is responsible for any alignment constraint). In this case,
//! you may need to opt out this module. To do so, activate the `no-interrupts` feature of the
//! `riscv-rt` crate.

// In vectored mode, we also must provide a vector table
#[riscv::pac_enum(unsafe CoreInterruptNumber)]
10005784:	1141                	addi	sp,sp,-16
10005786:	c606                	sw	ra,12(sp)
10005788:	862a                	mv	a2,a0
1000578a:	c232                	sw	a2,4(sp)
1000578c:	1000b537          	lui	a0,0x1000b
10005790:	9d850513          	addi	a0,a0,-1576 # 1000a9d8 <__CORE_INTERRUPTS>
10005794:	45b1                	li	a1,12
10005796:	00000097          	auipc	ra,0x0
1000579a:	032080e7          	jalr	50(ra) # 100057c8 <core::slice::<impl [T]>::get>
1000579e:	c02a                	sw	a0,0(sp)
100057a0:	4502                	lw	a0,0(sp)
100057a2:	c511                	beqz	a0,100057ae <_dispatch_core_interrupt+0x2a>
100057a4:	a009                	j	100057a6 <_dispatch_core_interrupt+0x22>
100057a6:	4502                	lw	a0,0(sp)
100057a8:	4108                	lw	a0,0(a0)
100057aa:	e519                	bnez	a0,100057b8 <_dispatch_core_interrupt+0x34>
100057ac:	a009                	j	100057ae <_dispatch_core_interrupt+0x2a>
100057ae:	ffffb097          	auipc	ra,0xffffb
100057b2:	9c2080e7          	jalr	-1598(ra) # 10000170 <MachineExternal>
100057b6:	a031                	j	100057c2 <_dispatch_core_interrupt+0x3e>
100057b8:	4502                	lw	a0,0(sp)
100057ba:	c42a                	sw	a0,8(sp)
100057bc:	4108                	lw	a0,0(a0)
100057be:	9502                	jalr	a0
100057c0:	a009                	j	100057c2 <_dispatch_core_interrupt+0x3e>
100057c2:	40b2                	lw	ra,12(sp)
100057c4:	0141                	addi	sp,sp,16
100057c6:	8082                	ret

100057c8 <core::slice::<impl [T]>::get>:
    /// assert_eq!(None, v.get(0..4));
    /// ```
    #[stable(feature = "rust1", since = "1.0.0")]
    #[inline]
    #[must_use]
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
100057c8:	1101                	addi	sp,sp,-32
100057ca:	ce06                	sw	ra,28(sp)
100057cc:	c632                	sw	a2,12(sp)
100057ce:	862e                	mv	a2,a1
100057d0:	85aa                	mv	a1,a0
100057d2:	4532                	lw	a0,12(sp)
100057d4:	c82e                	sw	a1,16(sp)
100057d6:	ca32                	sw	a2,20(sp)
100057d8:	cc2a                	sw	a0,24(sp)
    where
        I: SliceIndex<Self>,
    {
        index.get(self)
100057da:	00000097          	auipc	ra,0x0
100057de:	058080e7          	jalr	88(ra) # 10005832 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
100057e2:	40f2                	lw	ra,28(sp)
100057e4:	6105                	addi	sp,sp,32
100057e6:	8082                	ret

100057e8 <core::slice::<impl [T]>::get>:
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
100057e8:	1101                	addi	sp,sp,-32
100057ea:	ce06                	sw	ra,28(sp)
100057ec:	c632                	sw	a2,12(sp)
100057ee:	862e                	mv	a2,a1
100057f0:	85aa                	mv	a1,a0
100057f2:	4532                	lw	a0,12(sp)
100057f4:	c82e                	sw	a1,16(sp)
100057f6:	ca32                	sw	a2,20(sp)
100057f8:	cc2a                	sw	a0,24(sp)
        index.get(self)
100057fa:	00000097          	auipc	ra,0x0
100057fe:	00e080e7          	jalr	14(ra) # 10005808 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10005802:	40f2                	lw	ra,28(sp)
10005804:	6105                	addi	sp,sp,32
10005806:	8082                	ret

10005808 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
#[stable(feature = "slice_get_slice_impls", since = "1.15.0")]
unsafe impl<T> SliceIndex<[T]> for usize {
    type Output = T;

    #[inline]
    fn get(self, slice: &[T]) -> Option<&T> {
10005808:	1101                	addi	sp,sp,-32
1000580a:	c42e                	sw	a1,8(sp)
1000580c:	c62a                	sw	a0,12(sp)
1000580e:	ca2a                	sw	a0,20(sp)
10005810:	cc2e                	sw	a1,24(sp)
10005812:	ce32                	sw	a2,28(sp)
        // SAFETY: `self` is checked to be in bounds.
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005814:	00c56663          	bltu	a0,a2,10005820 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005818:	a009                	j	1000581a <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
1000581a:	4501                	li	a0,0
1000581c:	c82a                	sw	a0,16(sp)
1000581e:	a039                	j	1000582c <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10005820:	4522                	lw	a0,8(sp)
10005822:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10005824:	058a                	slli	a1,a1,0x2
10005826:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005828:	c82a                	sw	a0,16(sp)
1000582a:	a009                	j	1000582c <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
1000582c:	4542                	lw	a0,16(sp)
1000582e:	6105                	addi	sp,sp,32
10005830:	8082                	ret

10005832 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
    fn get(self, slice: &[T]) -> Option<&T> {
10005832:	1101                	addi	sp,sp,-32
10005834:	c42e                	sw	a1,8(sp)
10005836:	c62a                	sw	a0,12(sp)
10005838:	ca2a                	sw	a0,20(sp)
1000583a:	cc2e                	sw	a1,24(sp)
1000583c:	ce32                	sw	a2,28(sp)
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
1000583e:	00c56663          	bltu	a0,a2,1000584a <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005842:	a009                	j	10005844 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10005844:	4501                	li	a0,0
10005846:	c82a                	sw	a0,16(sp)
10005848:	a039                	j	10005856 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
1000584a:	4522                	lw	a0,8(sp)
1000584c:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
1000584e:	058a                	slli	a1,a1,0x2
10005850:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005852:	c82a                	sw	a0,16(sp)
10005854:	a009                	j	10005856 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10005856:	4542                	lw	a0,16(sp)
10005858:	6105                	addi	sp,sp,32
1000585a:	8082                	ret

1000585c <_dispatch_exception>:
///
/// This function must be called only from the [`crate::start_trap_rust`] function.
/// Do **NOT** call this function directly.
#[inline]
#[no_mangle]
pub unsafe extern "C" fn _dispatch_exception(trap_frame: &TrapFrame, code: usize) {
1000585c:	1101                	addi	sp,sp,-32
1000585e:	ce06                	sw	ra,28(sp)
10005860:	862e                	mv	a2,a1
10005862:	c42a                	sw	a0,8(sp)
10005864:	c82a                	sw	a0,16(sp)
10005866:	ca32                	sw	a2,20(sp)
    extern "C" {
        fn ExceptionHandler(trap_frame: &TrapFrame);
    }
    match __EXCEPTIONS.get(code) {
10005868:	1000b537          	lui	a0,0x1000b
1000586c:	a0850513          	addi	a0,a0,-1528 # 1000aa08 <__EXCEPTIONS>
10005870:	45c1                	li	a1,16
10005872:	00000097          	auipc	ra,0x0
10005876:	f76080e7          	jalr	-138(ra) # 100057e8 <core::slice::<impl [T]>::get>
1000587a:	c62a                	sw	a0,12(sp)
1000587c:	4532                	lw	a0,12(sp)
1000587e:	c511                	beqz	a0,1000588a <_dispatch_exception+0x2e>
10005880:	a009                	j	10005882 <_dispatch_exception+0x26>
10005882:	4532                	lw	a0,12(sp)
10005884:	4108                	lw	a0,0(a0)
10005886:	e901                	bnez	a0,10005896 <_dispatch_exception+0x3a>
10005888:	a009                	j	1000588a <_dispatch_exception+0x2e>
1000588a:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
        _ => ExceptionHandler(trap_frame),
1000588c:	ffffb097          	auipc	ra,0xffffb
10005890:	8e0080e7          	jalr	-1824(ra) # 1000016c <Breakpoint>
10005894:	a039                	j	100058a2 <_dispatch_exception+0x46>
10005896:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
10005898:	45b2                	lw	a1,12(sp)
1000589a:	cc2e                	sw	a1,24(sp)
1000589c:	418c                	lw	a1,0(a1)
1000589e:	9582                	jalr	a1
100058a0:	a009                	j	100058a2 <_dispatch_exception+0x46>
    }
}
100058a2:	40f2                	lw	ra,28(sp)
100058a4:	6105                	addi	sp,sp,32
100058a6:	8082                	ret

100058a8 <riscv::register::mcause::read>:

        /// Reads the CSR.
        ///
        /// **WARNING**: panics on non-`riscv` targets.
        #[inline]
        pub fn read() -> $register {
100058a8:	7139                	addi	sp,sp,-64
                    core::arch::asm!(concat!("csrrs {0}, ", stringify!($csr_number), ", x0"), out(reg) r);
100058aa:	34202573          	csrr	a0,mcause
100058ae:	de2a                	sw	a0,60(sp)
                    Ok(r)
100058b0:	5572                	lw	a0,60(sp)
100058b2:	ca2a                	sw	a0,20(sp)
100058b4:	4599                	li	a1,6
100058b6:	c82e                	sw	a1,16(sp)
        match self {
100058b8:	4542                	lw	a0,16(sp)
100058ba:	04b50063          	beq	a0,a1,100058fa <riscv::register::mcause::read+0x52>
100058be:	a009                	j	100058c0 <riscv::register::mcause::read+0x18>
            Err(e) => unwrap_failed("called `Result::unwrap()` on an `Err` value", &e),
100058c0:	5502                	lw	a0,32(sp)
100058c2:	da2a                	sw	a0,52(sp)
100058c4:	4572                	lw	a0,28(sp)
100058c6:	d82a                	sw	a0,48(sp)
100058c8:	4562                	lw	a0,24(sp)
100058ca:	d62a                	sw	a0,44(sp)
100058cc:	4552                	lw	a0,20(sp)
100058ce:	d42a                	sw	a0,40(sp)
100058d0:	4542                	lw	a0,16(sp)
100058d2:	d22a                	sw	a0,36(sp)
100058d4:	1000b537          	lui	a0,0x1000b
100058d8:	a5850513          	addi	a0,a0,-1448 # 1000aa58 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.1>
100058dc:	1000b6b7          	lui	a3,0x1000b
100058e0:	a4868693          	addi	a3,a3,-1464 # 1000aa48 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.0>
100058e4:	1000b737          	lui	a4,0x1000b
100058e8:	acc70713          	addi	a4,a4,-1332 # 1000aacc <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.3>
100058ec:	02b00593          	li	a1,43
100058f0:	1050                	addi	a2,sp,36
100058f2:	00002097          	auipc	ra,0x2
100058f6:	f7a080e7          	jalr	-134(ra) # 1000786c <core::result::unwrap_failed>
            Ok(t) => t,
100058fa:	4552                	lw	a0,20(sp)
100058fc:	dc2a                	sw	a0,56(sp)
            $register {
100058fe:	c62a                	sw	a0,12(sp)
                bits: unsafe { _read() },
            }
        }
10005900:	4532                	lw	a0,12(sp)
10005902:	6121                	addi	sp,sp,64
10005904:	8082                	ret

10005906 <riscv::register::mcause::Mcause::is_interrupt>:
        const _: () = assert!($bit < usize::BITS);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> bool {
10005906:	1141                	addi	sp,sp,-16
10005908:	c606                	sw	ra,12(sp)
1000590a:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit, 1) != 0
1000590c:	4108                	lw	a0,0(a0)
1000590e:	45fd                	li	a1,31
10005910:	4605                	li	a2,1
10005912:	00000097          	auipc	ra,0x0
10005916:	06e080e7          	jalr	110(ra) # 10005980 <riscv::bits::bf_extract>
1000591a:	00a03533          	snez	a0,a0
            }
1000591e:	40b2                	lw	ra,12(sp)
10005920:	0141                	addi	sp,sp,16
10005922:	8082                	ret

10005924 <riscv::register::mcause::Mcause::code>:
        const _: () = assert!($bit_start < $bit_end);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> usize {
10005924:	1141                	addi	sp,sp,-16
10005926:	c606                	sw	ra,12(sp)
10005928:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
1000592a:	4108                	lw	a0,0(a0)
1000592c:	4581                	li	a1,0
1000592e:	467d                	li	a2,31
10005930:	00000097          	auipc	ra,0x0
10005934:	050080e7          	jalr	80(ra) # 10005980 <riscv::bits::bf_extract>
            }
10005938:	40b2                	lw	ra,12(sp)
1000593a:	0141                	addi	sp,sp,16
1000593c:	8082                	ret

1000593e <riscv::register::mcause::Mcause::cause>:
    /// # Note
    ///
    /// This method returns a **raw trap cause**, which means that values are represented as `usize`.
    /// To get a target-specific trap cause, use [`Trap::try_into`] with your target-specific M-Mode trap cause types.
    #[inline]
    pub fn cause(&self) -> Trap<usize, usize> {
1000593e:	1101                	addi	sp,sp,-32
10005940:	ce06                	sw	ra,28(sp)
10005942:	c62a                	sw	a0,12(sp)
10005944:	cc2a                	sw	a0,24(sp)
        if self.is_interrupt() {
10005946:	00000097          	auipc	ra,0x0
1000594a:	fc0080e7          	jalr	-64(ra) # 10005906 <riscv::register::mcause::Mcause::is_interrupt>
1000594e:	e919                	bnez	a0,10005964 <riscv::register::mcause::Mcause::cause+0x26>
10005950:	a009                	j	10005952 <riscv::register::mcause::Mcause::cause+0x14>
10005952:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
        } else {
            Trap::Exception(self.code())
10005954:	00000097          	auipc	ra,0x0
10005958:	fd0080e7          	jalr	-48(ra) # 10005924 <riscv::register::mcause::Mcause::code>
1000595c:	ca2a                	sw	a0,20(sp)
1000595e:	4505                	li	a0,1
10005960:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10005962:	a811                	j	10005976 <riscv::register::mcause::Mcause::cause+0x38>
10005964:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
10005966:	00000097          	auipc	ra,0x0
1000596a:	fbe080e7          	jalr	-66(ra) # 10005924 <riscv::register::mcause::Mcause::code>
1000596e:	ca2a                	sw	a0,20(sp)
10005970:	4501                	li	a0,0
10005972:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10005974:	a009                	j	10005976 <riscv::register::mcause::Mcause::cause+0x38>
        }
    }
10005976:	4542                	lw	a0,16(sp)
10005978:	45d2                	lw	a1,20(sp)
1000597a:	40f2                	lw	ra,28(sp)
1000597c:	6105                	addi	sp,sp,32
1000597e:	8082                	ret

10005980 <riscv::bits::bf_extract>:

/// Extract a value from a bitfield
///
/// Extracts `width` bits from bit offset `bit` and returns it shifted to bit 0.s
#[inline]
pub fn bf_extract(orig: usize, bit: usize, width: usize) -> usize {
10005980:	1141                	addi	sp,sp,-16
10005982:	86b2                	mv	a3,a2
10005984:	862e                	mv	a2,a1
10005986:	c02a                	sw	a0,0(sp)
10005988:	c232                	sw	a2,4(sp)
1000598a:	c436                	sw	a3,8(sp)
1000598c:	4585                	li	a1,1
    let mask = (1 << width) - 1;
1000598e:	00d595b3          	sll	a1,a1,a3
10005992:	15fd                	addi	a1,a1,-1
10005994:	c62e                	sw	a1,12(sp)
    (orig >> bit) & mask
10005996:	00c55533          	srl	a0,a0,a2
1000599a:	8d6d                	and	a0,a0,a1
}
1000599c:	0141                	addi	sp,sp,16
1000599e:	8082                	ret

100059a0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:

/// Convenience alias for the [Result](core::result::Result) type for the library.
pub type Result<T> = core::result::Result<T, Error>;

/// Represents error variants for the library.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100059a0:	7159                	addi	sp,sp,-112
100059a2:	d686                	sw	ra,108(sp)
100059a4:	d42e                	sw	a1,40(sp)
100059a6:	d62a                	sw	a0,44(sp)
100059a8:	c6aa                	sw	a0,76(sp)
100059aa:	c8ae                	sw	a1,80(sp)
100059ac:	4108                	lw	a0,0(a0)
100059ae:	d82a                	sw	a0,48(sp)
100059b0:	5542                	lw	a0,48(sp)
100059b2:	050a                	slli	a0,a0,0x2
100059b4:	1000b5b7          	lui	a1,0x1000b
100059b8:	adc58593          	addi	a1,a1,-1316 # 1000aadc <.LJTI0_0>
100059bc:	952e                	add	a0,a0,a1
100059be:	4108                	lw	a0,0(a0)
100059c0:	8502                	jr	a0
100059c2:	0000                	unimp
100059c4:	5522                	lw	a0,40(sp)
100059c6:	55b2                	lw	a1,44(sp)
pub enum Error {
    /// Attempted out-of-bounds access.
    IndexOutOfBounds {
        index: usize,
100059c8:	00458793          	addi	a5,a1,4
100059cc:	cabe                	sw	a5,84(sp)
        min: usize,
100059ce:	00858693          	addi	a3,a1,8
100059d2:	ccb6                	sw	a3,88(sp)
        max: usize,
100059d4:	05b1                	addi	a1,a1,12
100059d6:	dc2e                	sw	a1,56(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100059d8:	1000b5b7          	lui	a1,0x1000b
100059dc:	b1458593          	addi	a1,a1,-1260 # 1000ab14 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100059e0:	860a                	mv	a2,sp
100059e2:	ce0c                	sw	a1,24(a2)
100059e4:	182c                	addi	a1,sp,56
100059e6:	ca4c                	sw	a1,20(a2)
100059e8:	458d                	li	a1,3
100059ea:	ca0c                	sw	a1,16(a2)
100059ec:	1000b737          	lui	a4,0x1000b
100059f0:	b0f70713          	addi	a4,a4,-1265 # 1000ab0f <.Lanon.9f9c64543fd514a847959e619e9ac5e2.4>
100059f4:	c658                	sw	a4,12(a2)
100059f6:	1000b837          	lui	a6,0x1000b
100059fa:	afc80813          	addi	a6,a6,-1284 # 1000aafc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
100059fe:	01062423          	sw	a6,8(a2) # 1008 <.Lline_table_start0+0x345>
10005a02:	c254                	sw	a3,4(a2)
10005a04:	c20c                	sw	a1,0(a2)
10005a06:	1000a5b7          	lui	a1,0x1000a
10005a0a:	5a458593          	addi	a1,a1,1444 # 1000a5a4 <.Lanon.45060a02521daaef3da55bced8ddc615.9+0x30>
10005a0e:	1000b6b7          	lui	a3,0x1000b
10005a12:	af468693          	addi	a3,a3,-1292 # 1000aaf4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.1>
10005a16:	1000b8b7          	lui	a7,0x1000b
10005a1a:	b0c88893          	addi	a7,a7,-1268 # 1000ab0c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.3>
10005a1e:	4641                	li	a2,16
10005a20:	4715                	li	a4,5
10005a22:	00003097          	auipc	ra,0x3
10005a26:	974080e7          	jalr	-1676(ra) # 10008396 <core::fmt::Formatter::debug_struct_field3_finish>
10005a2a:	02a10ba3          	sb	a0,55(sp)
10005a2e:	aab9                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005a30:	5522                	lw	a0,40(sp)
10005a32:	55b2                	lw	a1,44(sp)
    },
    /// Invalid field value.
    InvalidFieldValue {
        field: &'static str,
10005a34:	00c58793          	addi	a5,a1,12
10005a38:	cebe                	sw	a5,92(sp)
        value: usize,
10005a3a:	00458613          	addi	a2,a1,4
10005a3e:	d0b2                	sw	a2,96(sp)
        bitmask: usize,
10005a40:	05a1                	addi	a1,a1,8
10005a42:	de2e                	sw	a1,60(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005a44:	1000b6b7          	lui	a3,0x1000b
10005a48:	b1468693          	addi	a3,a3,-1260 # 1000ab14 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10005a4c:	858a                	mv	a1,sp
10005a4e:	cd94                	sw	a3,24(a1)
10005a50:	1874                	addi	a3,sp,60
10005a52:	c9d4                	sw	a3,20(a1)
10005a54:	469d                	li	a3,7
10005a56:	c994                	sw	a3,16(a1)
10005a58:	1000b6b7          	lui	a3,0x1000b
10005a5c:	b5168693          	addi	a3,a3,-1199 # 1000ab51 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10005a60:	c5d4                	sw	a3,12(a1)
10005a62:	1000b6b7          	lui	a3,0x1000b
10005a66:	afc68693          	addi	a3,a3,-1284 # 1000aafc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10005a6a:	c594                	sw	a3,8(a1)
10005a6c:	c1d0                	sw	a2,4(a1)
10005a6e:	4715                	li	a4,5
10005a70:	c198                	sw	a4,0(a1)
10005a72:	1000b5b7          	lui	a1,0x1000b
10005a76:	b2458593          	addi	a1,a1,-1244 # 1000ab24 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.6>
10005a7a:	1000b6b7          	lui	a3,0x1000b
10005a7e:	b3568693          	addi	a3,a3,-1227 # 1000ab35 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10005a82:	1000b837          	lui	a6,0x1000b
10005a86:	b3c80813          	addi	a6,a6,-1220 # 1000ab3c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
10005a8a:	1000b8b7          	lui	a7,0x1000b
10005a8e:	b4c88893          	addi	a7,a7,-1204 # 1000ab4c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005a92:	4645                	li	a2,17
10005a94:	00003097          	auipc	ra,0x3
10005a98:	902080e7          	jalr	-1790(ra) # 10008396 <core::fmt::Formatter::debug_struct_field3_finish>
10005a9c:	02a10ba3          	sb	a0,55(sp)
10005aa0:	a0f5                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005aa2:	5522                	lw	a0,40(sp)
10005aa4:	55b2                	lw	a1,44(sp)
    },
    /// Invalid value of a register field that does not match any known variants.
    InvalidFieldVariant { field: &'static str, value: usize },
10005aa6:	00858793          	addi	a5,a1,8
10005aaa:	d2be                	sw	a5,100(sp)
10005aac:	0591                	addi	a1,a1,4
10005aae:	c0ae                	sw	a1,64(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005ab0:	1000b637          	lui	a2,0x1000b
10005ab4:	b1460613          	addi	a2,a2,-1260 # 1000ab14 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10005ab8:	858a                	mv	a1,sp
10005aba:	c590                	sw	a2,8(a1)
10005abc:	0090                	addi	a2,sp,64
10005abe:	c1d0                	sw	a2,4(a1)
10005ac0:	4715                	li	a4,5
10005ac2:	c198                	sw	a4,0(a1)
10005ac4:	1000b5b7          	lui	a1,0x1000b
10005ac8:	b5858593          	addi	a1,a1,-1192 # 1000ab58 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.11>
10005acc:	1000b6b7          	lui	a3,0x1000b
10005ad0:	b3568693          	addi	a3,a3,-1227 # 1000ab35 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10005ad4:	1000b837          	lui	a6,0x1000b
10005ad8:	b3c80813          	addi	a6,a6,-1220 # 1000ab3c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
10005adc:	1000b8b7          	lui	a7,0x1000b
10005ae0:	b4c88893          	addi	a7,a7,-1204 # 1000ab4c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005ae4:	464d                	li	a2,19
10005ae6:	00002097          	auipc	ra,0x2
10005aea:	7e4080e7          	jalr	2020(ra) # 100082ca <core::fmt::Formatter::debug_struct_field2_finish>
10005aee:	02a10ba3          	sb	a0,55(sp)
10005af2:	a869                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005af4:	5522                	lw	a0,40(sp)
10005af6:	55b2                	lw	a1,44(sp)
    /// Invalid value.
    InvalidValue { value: usize, bitmask: usize },
10005af8:	00458793          	addi	a5,a1,4
10005afc:	d4be                	sw	a5,104(sp)
10005afe:	05a1                	addi	a1,a1,8
10005b00:	c2ae                	sw	a1,68(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005b02:	1000b5b7          	lui	a1,0x1000b
10005b06:	b1458593          	addi	a1,a1,-1260 # 1000ab14 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10005b0a:	860a                	mv	a2,sp
10005b0c:	c60c                	sw	a1,8(a2)
10005b0e:	00cc                	addi	a1,sp,68
10005b10:	c24c                	sw	a1,4(a2)
10005b12:	459d                	li	a1,7
10005b14:	c20c                	sw	a1,0(a2)
10005b16:	1000b5b7          	lui	a1,0x1000b
10005b1a:	b6b58593          	addi	a1,a1,-1173 # 1000ab6b <.Lanon.9f9c64543fd514a847959e619e9ac5e2.12>
10005b1e:	1000b6b7          	lui	a3,0x1000b
10005b22:	b4c68693          	addi	a3,a3,-1204 # 1000ab4c <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005b26:	1000b837          	lui	a6,0x1000b
10005b2a:	afc80813          	addi	a6,a6,-1284 # 1000aafc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10005b2e:	1000b8b7          	lui	a7,0x1000b
10005b32:	b5188893          	addi	a7,a7,-1199 # 1000ab51 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10005b36:	4631                	li	a2,12
10005b38:	4715                	li	a4,5
10005b3a:	00002097          	auipc	ra,0x2
10005b3e:	790080e7          	jalr	1936(ra) # 100082ca <core::fmt::Formatter::debug_struct_field2_finish>
10005b42:	02a10ba3          	sb	a0,55(sp)
10005b46:	a099                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005b48:	5522                	lw	a0,40(sp)
10005b4a:	55b2                	lw	a1,44(sp)
    /// Invalid value that does not match any known variants.
    InvalidVariant(usize),
10005b4c:	0591                	addi	a1,a1,4
10005b4e:	c4ae                	sw	a1,72(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005b50:	1000b5b7          	lui	a1,0x1000b
10005b54:	b7758593          	addi	a1,a1,-1161 # 1000ab77 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.13>
10005b58:	1000b737          	lui	a4,0x1000b
10005b5c:	b1470713          	addi	a4,a4,-1260 # 1000ab14 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10005b60:	4639                	li	a2,14
10005b62:	00b4                	addi	a3,sp,72
10005b64:	00003097          	auipc	ra,0x3
10005b68:	932080e7          	jalr	-1742(ra) # 10008496 <core::fmt::Formatter::debug_tuple_field1_finish>
10005b6c:	02a10ba3          	sb	a0,55(sp)
10005b70:	a831                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005b72:	5522                	lw	a0,40(sp)
10005b74:	1000b5b7          	lui	a1,0x1000b
10005b78:	b8558593          	addi	a1,a1,-1147 # 1000ab85 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.14>
10005b7c:	4635                	li	a2,13
10005b7e:	00002097          	auipc	ra,0x2
10005b82:	736080e7          	jalr	1846(ra) # 100082b4 <core::fmt::Formatter::write_str>
10005b86:	02a10ba3          	sb	a0,55(sp)
10005b8a:	a009                	j	10005b8c <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005b8c:	03714503          	lbu	a0,55(sp)
10005b90:	50b6                	lw	ra,108(sp)
10005b92:	6165                	addi	sp,sp,112
10005b94:	8082                	ret

10005b96 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10005b96:	1101                	addi	sp,sp,-32
10005b98:	ce06                	sw	ra,28(sp)
10005b9a:	c42e                	sw	a1,8(sp)
10005b9c:	c62a                	sw	a0,12(sp)
10005b9e:	ca2a                	sw	a0,20(sp)
10005ba0:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10005ba2:	0145c503          	lbu	a0,20(a1)
10005ba6:	8941                	andi	a0,a0,16
10005ba8:	e909                	bnez	a0,10005bba <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10005baa:	a009                	j	10005bac <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
10005bac:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
10005bae:	01454503          	lbu	a0,20(a0)
10005bb2:	02057513          	andi	a0,a0,32
10005bb6:	c919                	beqz	a0,10005bcc <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10005bb8:	a01d                	j	10005bde <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10005bba:	45a2                	lw	a1,8(sp)
10005bbc:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10005bbe:	00003097          	auipc	ra,0x3
10005bc2:	522080e7          	jalr	1314(ra) # 100090e0 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10005bc6:	00a109a3          	sb	a0,19(sp)
10005bca:	a025                	j	10005bf2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005bcc:	45a2                	lw	a1,8(sp)
10005bce:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
10005bd0:	00003097          	auipc	ra,0x3
10005bd4:	5dc080e7          	jalr	1500(ra) # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005bd8:	00a109a3          	sb	a0,19(sp)
10005bdc:	a811                	j	10005bf0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005bde:	45a2                	lw	a1,8(sp)
10005be0:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10005be2:	00003097          	auipc	ra,0x3
10005be6:	564080e7          	jalr	1380(ra) # 10009146 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10005bea:	00a109a3          	sb	a0,19(sp)
10005bee:	a009                	j	10005bf0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10005bf0:	a009                	j	10005bf2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
10005bf2:	01314503          	lbu	a0,19(sp)
10005bf6:	40f2                	lw	ra,28(sp)
10005bf8:	6105                	addi	sp,sp,32
10005bfa:	8082                	ret

10005bfc <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005bfc:	7139                	addi	sp,sp,-64
10005bfe:	c42e                	sw	a1,8(sp)
10005c00:	c62a                	sw	a0,12(sp)
10005c02:	86b2                	mv	a3,a2
10005c04:	c836                	sw	a3,16(sp)
10005c06:	d62a                	sw	a0,44(sp)
10005c08:	d82e                	sw	a1,48(sp)
10005c0a:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005c0e:	1000b537          	lui	a0,0x1000b
10005c12:	bbc50513          	addi	a0,a0,-1092 # 1000abbc <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10005c16:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
10005c18:	0015d513          	srli	a0,a1,0x1
10005c1c:	55555637          	lui	a2,0x55555
10005c20:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005c24:	8d71                	and	a0,a0,a2
10005c26:	8d89                	sub	a1,a1,a0
10005c28:	33333537          	lui	a0,0x33333
10005c2c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005c30:	00c5f533          	and	a0,a1,a2
10005c34:	8189                	srli	a1,a1,0x2
10005c36:	8df1                	and	a1,a1,a2
10005c38:	952e                	add	a0,a0,a1
10005c3a:	00455593          	srli	a1,a0,0x4
10005c3e:	952e                	add	a0,a0,a1
10005c40:	0f0f15b7          	lui	a1,0xf0f1
10005c44:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10005c48:	8d6d                	and	a0,a0,a1
10005c4a:	010105b7          	lui	a1,0x1010
10005c4e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10005c52:	02b50533          	mul	a0,a0,a1
10005c56:	8161                	srli	a0,a0,0x18
10005c58:	de2a                	sw	a0,60(sp)
10005c5a:	5572                	lw	a0,60(sp)
10005c5c:	4585                	li	a1,1
        if !align.is_power_of_two() {
10005c5e:	00b51b63          	bne	a0,a1,10005c74 <core::ptr::read_volatile::precondition_check+0x78>
10005c62:	a009                	j	10005c64 <core::ptr::read_volatile::precondition_check+0x68>
10005c64:	4532                	lw	a0,12(sp)
10005c66:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005c68:	862a                	mv	a2,a0
10005c6a:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10005c6c:	15fd                	addi	a1,a1,-1
10005c6e:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10005c70:	cd1d                	beqz	a0,10005cae <core::ptr::read_volatile::precondition_check+0xb2>
10005c72:	a091                	j	10005cb6 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10005c74:	1000b537          	lui	a0,0x1000b
10005c78:	bbc50513          	addi	a0,a0,-1092 # 1000abbc <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10005c7c:	ca2a                	sw	a0,20(sp)
10005c7e:	4505                	li	a0,1
10005c80:	cc2a                	sw	a0,24(sp)
10005c82:	1000a537          	lui	a0,0x1000a
10005c86:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10005c8a:	e1850513          	addi	a0,a0,-488
10005c8e:	4148                	lw	a0,4(a0)
10005c90:	d22e                	sw	a1,36(sp)
10005c92:	d42a                	sw	a0,40(sp)
10005c94:	4511                	li	a0,4
10005c96:	ce2a                	sw	a0,28(sp)
10005c98:	4501                	li	a0,0
10005c9a:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10005c9c:	1000b5b7          	lui	a1,0x1000b
10005ca0:	d2058593          	addi	a1,a1,-736 # 1000ad20 <.Lanon.020bddc9f1e9bf5e26381305f2840689.5>
10005ca4:	0848                	addi	a0,sp,20
10005ca6:	00002097          	auipc	ra,0x2
10005caa:	a48080e7          	jalr	-1464(ra) # 100076ee <core::panicking::panic_fmt>
10005cae:	4542                	lw	a0,16(sp)
10005cb0:	8905                	andi	a0,a0,1
10005cb2:	e511                	bnez	a0,10005cbe <core::ptr::read_volatile::precondition_check+0xc2>
10005cb4:	a011                	j	10005cb8 <core::ptr::read_volatile::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10005cb6:	a029                	j	10005cc0 <core::ptr::read_volatile::precondition_check+0xc4>
10005cb8:	4512                	lw	a0,4(sp)
10005cba:	ed09                	bnez	a0,10005cd4 <core::ptr::read_volatile::precondition_check+0xd8>
10005cbc:	a011                	j	10005cc0 <core::ptr::read_volatile::precondition_check+0xc4>
10005cbe:	a819                	j	10005cd4 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005cc0:	1000b537          	lui	a0,0x1000b
10005cc4:	bc450513          	addi	a0,a0,-1084 # 1000abc4 <.Lanon.020bddc9f1e9bf5e26381305f2840689.2>
10005cc8:	0e300593          	li	a1,227
10005ccc:	00002097          	auipc	ra,0x2
10005cd0:	ace080e7          	jalr	-1330(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10005cd4:	6121                	addi	sp,sp,64
10005cd6:	8082                	ret

10005cd8 <core::alloc::layout::Layout::repeat_packed>:
    /// aligned.
    ///
    /// On arithmetic overflow, returns `LayoutError`.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[inline]
    pub const fn repeat_packed(&self, n: usize) -> Result<Self, LayoutError> {
10005cd8:	7139                	addi	sp,sp,-64
10005cda:	862e                	mv	a2,a1
10005cdc:	c42a                	sw	a0,8(sp)
10005cde:	d22a                	sw	a0,36(sp)
10005ce0:	d432                	sw	a2,40(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005ce2:	4148                	lw	a0,4(a0)
10005ce4:	d62a                	sw	a0,44(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005ce6:	02c505b3          	mul	a1,a0,a2
10005cea:	c62e                	sw	a1,12(sp)
10005cec:	02c53533          	mulhu	a0,a0,a2
10005cf0:	00a03633          	snez	a2,a0
10005cf4:	02c109a3          	sb	a2,51(sp)
            (a as Self, b)
10005cf8:	da2e                	sw	a1,52(sp)
    if b {
10005cfa:	e50d                	bnez	a0,10005d24 <core::alloc::layout::Layout::repeat_packed+0x4c>
10005cfc:	a009                	j	10005cfe <core::alloc::layout::Layout::repeat_packed+0x26>
10005cfe:	4522                	lw	a0,8(sp)
10005d00:	45b2                	lw	a1,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005d02:	ce2e                	sw	a1,28(sp)
10005d04:	4585                	li	a1,1
10005d06:	cc2e                	sw	a1,24(sp)
10005d08:	45f2                	lw	a1,28(sp)
10005d0a:	c02e                	sw	a1,0(sp)
10005d0c:	dc2e                	sw	a1,56(sp)
            // The safe constructor is called here to enforce the isize size limit.
            Layout::from_size_alignment(size, self.align)
10005d0e:	4108                	lw	a0,0(a0)
10005d10:	c22a                	sw	a0,4(sp)
10005d12:	de2a                	sw	a0,60(sp)
10005d14:	d02a                	sw	a0,32(sp)
10005d16:	5602                	lw	a2,32(sp)
10005d18:	80000537          	lui	a0,0x80000
        unsafe { unchecked_sub(isize::MAX as usize + 1, align.as_usize()) }
10005d1c:	8d11                	sub	a0,a0,a2
        if size > Self::max_size_for_align(align) {
10005d1e:	02b56263          	bltu	a0,a1,10005d42 <core::alloc::layout::Layout::repeat_packed+0x6a>
10005d22:	a819                	j	10005d38 <core::alloc::layout::Layout::repeat_packed+0x60>
        } else {
            Err(LayoutError)
10005d24:	1000a537          	lui	a0,0x1000a
10005d28:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10005d2c:	e1850513          	addi	a0,a0,-488
10005d30:	4148                	lw	a0,4(a0)
10005d32:	c82e                	sw	a1,16(sp)
10005d34:	ca2a                	sw	a0,20(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005d36:	a00d                	j	10005d58 <core::alloc::layout::Layout::repeat_packed+0x80>
10005d38:	4502                	lw	a0,0(sp)
10005d3a:	4592                	lw	a1,4(sp)
        Ok(Layout { size, align })
10005d3c:	c82e                	sw	a1,16(sp)
10005d3e:	ca2a                	sw	a0,20(sp)
    }
10005d40:	a819                	j	10005d56 <core::alloc::layout::Layout::repeat_packed+0x7e>
            return Err(LayoutError);
10005d42:	1000a537          	lui	a0,0x1000a
10005d46:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10005d4a:	e1850513          	addi	a0,a0,-488
10005d4e:	4148                	lw	a0,4(a0)
10005d50:	c82e                	sw	a1,16(sp)
10005d52:	ca2a                	sw	a0,20(sp)
    }
10005d54:	a009                	j	10005d56 <core::alloc::layout::Layout::repeat_packed+0x7e>
        if let Some(size) = self.size.checked_mul(n) {
10005d56:	a009                	j	10005d58 <core::alloc::layout::Layout::repeat_packed+0x80>
        }
    }
10005d58:	4542                	lw	a0,16(sp)
10005d5a:	45d2                	lw	a1,20(sp)
10005d5c:	6121                	addi	sp,sp,64
10005d5e:	8082                	ret

10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005d60:	1141                	addi	sp,sp,-16
10005d62:	c606                	sw	ra,12(sp)
10005d64:	c22a                	sw	a0,4(sp)
10005d66:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10005d68:	00003097          	auipc	ra,0x3
10005d6c:	318080e7          	jalr	792(ra) # 10009080 <core::alloc::layout::Layout::is_size_align_valid>
10005d70:	ed01                	bnez	a0,10005d88 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10005d72:	a009                	j	10005d74 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005d74:	1000b537          	lui	a0,0x1000b
10005d78:	d3050513          	addi	a0,a0,-720 # 1000ad30 <.Lanon.020bddc9f1e9bf5e26381305f2840689.12>
10005d7c:	11900593          	li	a1,281
10005d80:	00002097          	auipc	ra,0x2
10005d84:	a1a080e7          	jalr	-1510(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10005d88:	40b2                	lw	ra,12(sp)
10005d8a:	0141                	addi	sp,sp,16
10005d8c:	8082                	ret

10005d8e <core::alloc::layout::Layout::size>:
    pub const fn size(&self) -> usize {
10005d8e:	1141                	addi	sp,sp,-16
10005d90:	c62a                	sw	a0,12(sp)
        self.size
10005d92:	4148                	lw	a0,4(a0)
    }
10005d94:	0141                	addi	sp,sp,16
10005d96:	8082                	ret

10005d98 <core::alloc::layout::Layout::repeat>:
    pub const fn repeat(&self, n: usize) -> Result<(Self, usize), LayoutError> {
10005d98:	711d                	addi	sp,sp,-96
10005d9a:	ce86                	sw	ra,92(sp)
10005d9c:	c432                	sw	a2,8(sp)
10005d9e:	c62a                	sw	a0,12(sp)
10005da0:	de2e                	sw	a1,60(sp)
10005da2:	c0b2                	sw	a2,64(sp)
        let new_size = self.size_rounded_up_to_custom_align(self.align);
10005da4:	4188                	lw	a0,0(a1)
10005da6:	c2aa                	sw	a0,68(sp)
10005da8:	da2a                	sw	a0,52(sp)
10005daa:	56d2                	lw	a3,52(sp)
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10005dac:	41c8                	lw	a0,4(a1)
            let align_m1 = unchecked_sub(align.as_usize(), 1);
10005dae:	9536                	add	a0,a0,a3
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10005db0:	157d                	addi	a0,a0,-1
10005db2:	4601                	li	a2,0
10005db4:	8e15                	sub	a2,a2,a3
10005db6:	8d71                	and	a0,a0,a2
10005db8:	c82a                	sw	a0,16(sp)
10005dba:	c4aa                	sw	a0,72(sp)
        self.align.as_usize()
10005dbc:	4188                	lw	a0,0(a1)
10005dbe:	dc2a                	sw	a0,56(sp)
10005dc0:	5562                	lw	a0,56(sp)
10005dc2:	ca2a                	sw	a0,20(sp)
10005dc4:	c6aa                	sw	a0,76(sp)
            if ::core::ub_checks::$kind() {
10005dc6:	a009                	j	10005dc8 <core::alloc::layout::Layout::repeat+0x30>
10005dc8:	45d2                	lw	a1,20(sp)
10005dca:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10005dcc:	00000097          	auipc	ra,0x0
10005dd0:	f94080e7          	jalr	-108(ra) # 10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005dd4:	a009                	j	10005dd6 <core::alloc::layout::Layout::repeat+0x3e>
10005dd6:	45a2                	lw	a1,8(sp)
10005dd8:	4552                	lw	a0,20(sp)
10005dda:	4642                	lw	a2,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005ddc:	ce32                	sw	a2,28(sp)
10005dde:	cc2a                	sw	a0,24(sp)
10005de0:	0828                	addi	a0,sp,24
        if let Ok(repeated) = padded.repeat_packed(n) {
10005de2:	00000097          	auipc	ra,0x0
10005de6:	ef6080e7          	jalr	-266(ra) # 10005cd8 <core::alloc::layout::Layout::repeat_packed>
10005dea:	d02a                	sw	a0,32(sp)
10005dec:	d22e                	sw	a1,36(sp)
10005dee:	5502                	lw	a0,32(sp)
10005df0:	c505                	beqz	a0,10005e18 <core::alloc::layout::Layout::repeat+0x80>
10005df2:	a009                	j	10005df4 <core::alloc::layout::Layout::repeat+0x5c>
10005df4:	45b2                	lw	a1,12(sp)
10005df6:	4542                	lw	a0,16(sp)
10005df8:	5682                	lw	a3,32(sp)
10005dfa:	5612                	lw	a2,36(sp)
10005dfc:	c8b6                	sw	a3,80(sp)
10005dfe:	cab2                	sw	a2,84(sp)
10005e00:	0838                	addi	a4,sp,24
            Ok((repeated, padded.size()))
10005e02:	ccba                	sw	a4,88(sp)
10005e04:	d436                	sw	a3,40(sp)
10005e06:	d632                	sw	a2,44(sp)
10005e08:	d82a                	sw	a0,48(sp)
10005e0a:	5542                	lw	a0,48(sp)
10005e0c:	c588                	sw	a0,8(a1)
10005e0e:	5532                	lw	a0,44(sp)
10005e10:	c1c8                	sw	a0,4(a1)
10005e12:	5522                	lw	a0,40(sp)
10005e14:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005e16:	a029                	j	10005e20 <core::alloc::layout::Layout::repeat+0x88>
10005e18:	45b2                	lw	a1,12(sp)
10005e1a:	4501                	li	a0,0
            Err(LayoutError)
10005e1c:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005e1e:	a009                	j	10005e20 <core::alloc::layout::Layout::repeat+0x88>
    }
10005e20:	40f6                	lw	ra,92(sp)
10005e22:	6125                	addi	sp,sp,96
10005e24:	8082                	ret

10005e26 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10005e26:	7139                	addi	sp,sp,-64
10005e28:	ce2a                	sw	a0,28(sp)
10005e2a:	d02e                	sw	a1,32(sp)
10005e2c:	d232                	sw	a2,36(sp)
10005e2e:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005e30:	872a                	mv	a4,a0
10005e32:	c23a                	sw	a4,4(sp)
10005e34:	d62a                	sw	a0,44(sp)
10005e36:	852e                	mv	a0,a1
10005e38:	c42a                	sw	a0,8(sp)
10005e3a:	d82e                	sw	a1,48(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005e3c:	02d605b3          	mul	a1,a2,a3
10005e40:	c62e                	sw	a1,12(sp)
10005e42:	02d63533          	mulhu	a0,a2,a3
10005e46:	00a03633          	snez	a2,a0
10005e4a:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
10005e4e:	dc2e                	sw	a1,56(sp)
    if b {
10005e50:	ed11                	bnez	a0,10005e6c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10005e52:	a009                	j	10005e54 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10005e54:	4512                	lw	a0,4(sp)
10005e56:	45a2                	lw	a1,8(sp)
10005e58:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005e5a:	ca32                	sw	a2,20(sp)
10005e5c:	4605                	li	a2,1
10005e5e:	c832                	sw	a2,16(sp)
            let Some(size) = size.checked_mul(count) else {
10005e60:	4652                	lw	a2,20(sp)
10005e62:	c032                	sw	a2,0(sp)
10005e64:	de32                	sw	a2,60(sp)
                if self < other {
10005e66:	02b56263          	bltu	a0,a1,10005e8a <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
10005e6a:	a819                	j	10005e80 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
10005e6c:	1000b537          	lui	a0,0x1000b
10005e70:	e4950513          	addi	a0,a0,-439 # 1000ae49 <.Lanon.020bddc9f1e9bf5e26381305f2840689.15>
10005e74:	03d00593          	li	a1,61
10005e78:	00002097          	auipc	ra,0x2
10005e7c:	922080e7          	jalr	-1758(ra) # 1000779a <core::panicking::panic_nounwind>
10005e80:	4512                	lw	a0,4(sp)
10005e82:	45a2                	lw	a1,8(sp)
                    self - other
10005e84:	8d0d                	sub	a0,a0,a1
10005e86:	cc2a                	sw	a0,24(sp)
                if self < other {
10005e88:	a031                	j	10005e94 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005e8a:	4522                	lw	a0,8(sp)
10005e8c:	4592                	lw	a1,4(sp)
                    other - self
10005e8e:	8d0d                	sub	a0,a0,a1
10005e90:	cc2a                	sw	a0,24(sp)
                if self < other {
10005e92:	a009                	j	10005e94 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005e94:	4582                	lw	a1,0(sp)
            diff >= size
10005e96:	4562                	lw	a0,24(sp)
10005e98:	00b53533          	sltu	a0,a0,a1
10005e9c:	00154513          	xori	a0,a0,1
        }
10005ea0:	6121                	addi	sp,sp,64
10005ea2:	8082                	ret

10005ea4 <<T as core::convert::Into<U>>::into>:
    ///
    /// That is, this conversion is whatever the implementation of
    /// <code>[From]&lt;T&gt; for U</code> chooses to do.
    #[inline]
    #[track_caller]
    fn into(self) -> U {
10005ea4:	1141                	addi	sp,sp,-16
10005ea6:	c606                	sw	ra,12(sp)
10005ea8:	c22e                	sw	a1,4(sp)
10005eaa:	c432                	sw	a2,8(sp)
        U::from(self)
10005eac:	00001097          	auipc	ra,0x1
10005eb0:	c2e080e7          	jalr	-978(ra) # 10006ada <<alloc::string::String as core::convert::From<&str>>::from>
    }
10005eb4:	40b2                	lw	ra,12(sp)
10005eb6:	0141                	addi	sp,sp,16
10005eb8:	8082                	ret

10005eba <alloc::alloc::alloc_zeroed>:
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10005eba:	1101                	addi	sp,sp,-32
10005ebc:	ce06                	sw	ra,28(sp)
10005ebe:	c02a                	sw	a0,0(sp)
10005ec0:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10005ec2:	1000d537          	lui	a0,0x1000d
10005ec6:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005eca:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10005ecc:	a009                	j	10005ece <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10005ece:	1000d537          	lui	a0,0x1000d
10005ed2:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005ed6:	4585                	li	a1,1
10005ed8:	4601                	li	a2,0
10005eda:	00000097          	auipc	ra,0x0
10005ede:	d22080e7          	jalr	-734(ra) # 10005bfc <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10005ee2:	a009                	j	10005ee4 <alloc::alloc::alloc_zeroed+0x2a>
        intrinsics::volatile_load(src)
10005ee4:	1000d537          	lui	a0,0x1000d
10005ee8:	04954503          	lbu	a0,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005eec:	00a109a3          	sb	a0,19(sp)
10005ef0:	858a                	mv	a1,sp
        __rust_alloc_zeroed(layout.size(), layout.align())
10005ef2:	ca2e                	sw	a1,20(sp)
        self.size
10005ef4:	4512                	lw	a0,4(sp)
10005ef6:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10005ef8:	4582                	lw	a1,0(sp)
10005efa:	c42e                	sw	a1,8(sp)
10005efc:	45a2                	lw	a1,8(sp)
10005efe:	ffffb097          	auipc	ra,0xffffb
10005f02:	69a080e7          	jalr	1690(ra) # 10001598 <__rust_alloc_zeroed>
}
10005f06:	40f2                	lw	ra,28(sp)
10005f08:	6105                	addi	sp,sp,32
10005f0a:	8082                	ret

10005f0c <alloc::alloc::exchange_malloc>:
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10005f0c:	7179                	addi	sp,sp,-48
10005f0e:	d606                	sw	ra,44(sp)
10005f10:	c02e                	sw	a1,0(sp)
10005f12:	c22a                	sw	a0,4(sp)
10005f14:	c82a                	sw	a0,16(sp)
10005f16:	ca2e                	sw	a1,20(sp)
10005f18:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005f1a:	cc2a                	sw	a0,24(sp)
10005f1c:	a009                	j	10005f1e <alloc::alloc::exchange_malloc+0x12>
10005f1e:	4582                	lw	a1,0(sp)
10005f20:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005f22:	00000097          	auipc	ra,0x0
10005f26:	e3e080e7          	jalr	-450(ra) # 10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005f2a:	a009                	j	10005f2c <alloc::alloc::exchange_malloc+0x20>
10005f2c:	4612                	lw	a2,4(sp)
10005f2e:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005f30:	ce2e                	sw	a1,28(sp)
10005f32:	d032                	sw	a2,32(sp)
10005f34:	4505                	li	a0,1
10005f36:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10005f38:	00000097          	auipc	ra,0x0
10005f3c:	07e080e7          	jalr	126(ra) # 10005fb6 <alloc::alloc::Global::alloc_impl>
10005f40:	c42a                	sw	a0,8(sp)
10005f42:	c62e                	sw	a1,12(sp)
    match Global.allocate(layout) {
10005f44:	4522                	lw	a0,8(sp)
10005f46:	c909                	beqz	a0,10005f58 <alloc::alloc::exchange_malloc+0x4c>
10005f48:	a009                	j	10005f4a <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10005f4a:	4522                	lw	a0,8(sp)
10005f4c:	45b2                	lw	a1,12(sp)
10005f4e:	d22a                	sw	a0,36(sp)
10005f50:	d42e                	sw	a1,40(sp)
}
10005f52:	50b2                	lw	ra,44(sp)
10005f54:	6145                	addi	sp,sp,48
10005f56:	8082                	ret
10005f58:	4592                	lw	a1,4(sp)
10005f5a:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10005f5c:	00001097          	auipc	ra,0x1
10005f60:	f48080e7          	jalr	-184(ra) # 10006ea4 <alloc::alloc::handle_alloc_error>

10005f64 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10005f64:	1101                	addi	sp,sp,-32
10005f66:	ce06                	sw	ra,28(sp)
10005f68:	c02a                	sw	a0,0(sp)
10005f6a:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10005f6c:	1000d537          	lui	a0,0x1000d
10005f70:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005f74:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10005f76:	a009                	j	10005f78 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10005f78:	1000d537          	lui	a0,0x1000d
10005f7c:	04950513          	addi	a0,a0,73 # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005f80:	4585                	li	a1,1
10005f82:	4601                	li	a2,0
10005f84:	00000097          	auipc	ra,0x0
10005f88:	c78080e7          	jalr	-904(ra) # 10005bfc <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10005f8c:	a009                	j	10005f8e <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10005f8e:	1000d537          	lui	a0,0x1000d
10005f92:	04954503          	lbu	a0,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
10005f96:	00a109a3          	sb	a0,19(sp)
10005f9a:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10005f9c:	ca2e                	sw	a1,20(sp)
        self.size
10005f9e:	4512                	lw	a0,4(sp)
10005fa0:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10005fa2:	4582                	lw	a1,0(sp)
10005fa4:	c42e                	sw	a1,8(sp)
10005fa6:	45a2                	lw	a1,8(sp)
10005fa8:	ffffb097          	auipc	ra,0xffffb
10005fac:	546080e7          	jalr	1350(ra) # 100014ee <__rust_alloc>
}
10005fb0:	40f2                	lw	ra,28(sp)
10005fb2:	6105                	addi	sp,sp,32
10005fb4:	8082                	ret

10005fb6 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10005fb6:	7175                	addi	sp,sp,-144
10005fb8:	c706                	sw	ra,140(sp)
10005fba:	8736                	mv	a4,a3
10005fbc:	ca3a                	sw	a4,20(sp)
10005fbe:	ce2e                	sw	a1,28(sp)
10005fc0:	d032                	sw	a2,32(sp)
10005fc2:	de2a                	sw	a0,60(sp)
10005fc4:	04d10123          	sb	a3,66(sp)
10005fc8:	4501                	li	a0,0
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10005fca:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10005fcc:	c4aa                	sw	a0,72(sp)
10005fce:	0868                	addi	a0,sp,28
        match layout.size() {
10005fd0:	caaa                	sw	a0,84(sp)
        self.size
10005fd2:	5502                	lw	a0,32(sp)
10005fd4:	cc2a                	sw	a0,24(sp)
10005fd6:	ccaa                	sw	a0,88(sp)
10005fd8:	ed11                	bnez	a0,10005ff4 <alloc::alloc::Global::alloc_impl+0x3e>
10005fda:	a009                	j	10005fdc <alloc::alloc::Global::alloc_impl+0x26>
10005fdc:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10005fde:	ceaa                	sw	a0,92(sp)
        NonNull::without_provenance(self.align.as_nonzero())
10005fe0:	4572                	lw	a0,28(sp)
10005fe2:	c62a                	sw	a0,12(sp)
10005fe4:	85aa                	mv	a1,a0
10005fe6:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10005fe8:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005fea:	d2aa                	sw	a0,100(sp)
    aggregate_raw_ptr(data_pointer, metadata)
10005fec:	d4aa                	sw	a0,104(sp)
10005fee:	4501                	li	a0,0
10005ff0:	d6aa                	sw	a0,108(sp)
10005ff2:	a029                	j	10005ffc <alloc::alloc::Global::alloc_impl+0x46>
10005ff4:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10005ff6:	8905                	andi	a0,a0,1
10005ff8:	e915                	bnez	a0,1000602c <alloc::alloc::Global::alloc_impl+0x76>
10005ffa:	a00d                	j	1000601c <alloc::alloc::Global::alloc_impl+0x66>
10005ffc:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10005ffe:	00001097          	auipc	ra,0x1
10006002:	934080e7          	jalr	-1740(ra) # 10006932 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10006006:	a009                	j	10006008 <alloc::alloc::Global::alloc_impl+0x52>
10006008:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
1000600a:	d22a                	sw	a0,36(sp)
1000600c:	4501                	li	a0,0
1000600e:	d42a                	sw	a0,40(sp)
10006010:	a009                	j	10006012 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10006012:	5512                	lw	a0,36(sp)
10006014:	55a2                	lw	a1,40(sp)
10006016:	40ba                	lw	ra,140(sp)
10006018:	6149                	addi	sp,sp,144
1000601a:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
1000601c:	4572                	lw	a0,28(sp)
1000601e:	5582                	lw	a1,32(sp)
10006020:	00000097          	auipc	ra,0x0
10006024:	f44080e7          	jalr	-188(ra) # 10005f64 <alloc::alloc::alloc>
10006028:	d62a                	sw	a0,44(sp)
1000602a:	a809                	j	1000603c <alloc::alloc::Global::alloc_impl+0x86>
1000602c:	4572                	lw	a0,28(sp)
1000602e:	5582                	lw	a1,32(sp)
10006030:	00000097          	auipc	ra,0x0
10006034:	e8a080e7          	jalr	-374(ra) # 10005eba <alloc::alloc::alloc_zeroed>
10006038:	d62a                	sw	a0,44(sp)
1000603a:	a009                	j	1000603c <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
1000603c:	5532                	lw	a0,44(sp)
1000603e:	c42a                	sw	a0,8(sp)
10006040:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10006042:	ed19                	bnez	a0,10006060 <alloc::alloc::Global::alloc_impl+0xaa>
10006044:	a009                	j	10006046 <alloc::alloc::Global::alloc_impl+0x90>
10006046:	4501                	li	a0,0
            None
10006048:	dc2a                	sw	a0,56(sp)
            None => Err(err),
1000604a:	da2a                	sw	a0,52(sp)
            Err(e) => Err(From::from(e)),
1000604c:	1000a537          	lui	a0,0x1000a
10006050:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10006054:	e1850513          	addi	a0,a0,-488
10006058:	4148                	lw	a0,4(a0)
1000605a:	d22e                	sw	a1,36(sp)
1000605c:	d42a                	sw	a0,40(sp)
    }
1000605e:	bf55                	j	10006012 <alloc::alloc::Global::alloc_impl+0x5c>
10006060:	a009                	j	10006062 <alloc::alloc::Global::alloc_impl+0xac>
10006062:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10006064:	00001097          	auipc	ra,0x1
10006068:	8ce080e7          	jalr	-1842(ra) # 10006932 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
1000606c:	a009                	j	1000606e <alloc::alloc::Global::alloc_impl+0xb8>
1000606e:	4562                	lw	a0,24(sp)
10006070:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10006072:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10006074:	55e2                	lw	a1,56(sp)
10006076:	daae                	sw	a1,116(sp)
10006078:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
1000607a:	55d2                	lw	a1,52(sp)
1000607c:	dcae                	sw	a1,120(sp)
1000607e:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10006080:	55c2                	lw	a1,48(sp)
10006082:	c22e                	sw	a1,4(sp)
10006084:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10006086:	c12e                	sw	a1,128(sp)
10006088:	c32e                	sw	a1,132(sp)
1000608a:	c52a                	sw	a0,136(sp)
1000608c:	a009                	j	1000608e <alloc::alloc::Global::alloc_impl+0xd8>
1000608e:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10006090:	00001097          	auipc	ra,0x1
10006094:	8a2080e7          	jalr	-1886(ra) # 10006932 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10006098:	a009                	j	1000609a <alloc::alloc::Global::alloc_impl+0xe4>
1000609a:	4562                	lw	a0,24(sp)
1000609c:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
1000609e:	d22e                	sw	a1,36(sp)
100060a0:	d42a                	sw	a0,40(sp)
            },
100060a2:	bf85                	j	10006012 <alloc::alloc::Global::alloc_impl+0x5c>

100060a4 <alloc::raw_vec::RawVecInner<A>::deallocate>:
    /// This function deallocates the owned allocation, but does not update `ptr` or `cap` to
    /// prevent double-free or use-after-free. Essentially, do not do anything with the caller
    /// after this function returns.
    /// Ideally this function would take `self` by move, but it cannot because it exists to be
    /// called from a `Drop` impl.
    unsafe fn deallocate(&mut self, elem_layout: Layout) {
100060a4:	7179                	addi	sp,sp,-48
100060a6:	d606                	sw	ra,44(sp)
100060a8:	86b2                	mv	a3,a2
100060aa:	862e                	mv	a2,a1
100060ac:	85aa                	mv	a1,a0
100060ae:	c22e                	sw	a1,4(sp)
100060b0:	ca2e                	sw	a1,20(sp)
100060b2:	cc32                	sw	a2,24(sp)
100060b4:	ce36                	sw	a3,28(sp)
100060b6:	0028                	addi	a0,sp,8
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
100060b8:	00000097          	auipc	ra,0x0
100060bc:	02e080e7          	jalr	46(ra) # 100060e6 <alloc::raw_vec::RawVecInner<A>::current_memory>
100060c0:	4532                	lw	a0,12(sp)
100060c2:	cd19                	beqz	a0,100060e0 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
100060c4:	a009                	j	100060c6 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
100060c6:	4512                	lw	a0,4(sp)
100060c8:	45a2                	lw	a1,8(sp)
100060ca:	d02e                	sw	a1,32(sp)
100060cc:	4632                	lw	a2,12(sp)
100060ce:	46c2                	lw	a3,16(sp)
100060d0:	d232                	sw	a2,36(sp)
100060d2:	d436                	sw	a3,40(sp)
            unsafe {
                self.alloc.deallocate(ptr, layout);
100060d4:	0521                	addi	a0,a0,8
100060d6:	00000097          	auipc	ra,0x0
100060da:	2b4080e7          	jalr	692(ra) # 1000638a <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
100060de:	a009                	j	100060e0 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
            }
        }
    }
100060e0:	50b2                	lw	ra,44(sp)
100060e2:	6145                	addi	sp,sp,48
100060e4:	8082                	ret

100060e6 <alloc::raw_vec::RawVecInner<A>::current_memory>:
    fn current_memory(&self, elem_layout: Layout) -> Option<(NonNull<u8>, Layout)> {
100060e6:	7159                	addi	sp,sp,-112
100060e8:	d686                	sw	ra,108(sp)
100060ea:	c82e                	sw	a1,16(sp)
100060ec:	ca2a                	sw	a0,20(sp)
100060ee:	ce32                	sw	a2,28(sp)
100060f0:	d036                	sw	a3,32(sp)
100060f2:	de2e                	sw	a1,60(sp)
100060f4:	0868                	addi	a0,sp,28
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
100060f6:	c0aa                	sw	a0,64(sp)
        self.size
100060f8:	5502                	lw	a0,32(sp)
100060fa:	cc2a                	sw	a0,24(sp)
100060fc:	c2aa                	sw	a0,68(sp)
100060fe:	e511                	bnez	a0,1000610a <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
10006100:	a009                	j	10006102 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006102:	45d2                	lw	a1,20(sp)
10006104:	4501                	li	a0,0
            None
10006106:	c1c8                	sw	a0,4(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10006108:	a839                	j	10006126 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
1000610a:	4542                	lw	a0,16(sp)
1000610c:	4108                	lw	a0,0(a0)
1000610e:	c4aa                	sw	a0,72(sp)
10006110:	e119                	bnez	a0,10006116 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10006112:	a009                	j	10006114 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10006114:	b7fd                	j	10006102 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006116:	4542                	lw	a0,16(sp)
10006118:	086c                	addi	a1,sp,28
                let alloc_size = elem_layout.size().unchecked_mul(self.cap.as_inner());
1000611a:	c6ae                	sw	a1,76(sp)
1000611c:	4108                	lw	a0,0(a0)
1000611e:	c62a                	sw	a0,12(sp)
10006120:	c8aa                	sw	a0,80(sp)

            #[inline]
            pub const fn as_inner(self) -> $int {
                // SAFETY: This is a transparent wrapper, so unwrapping it is sound
                // (Not using `.0` due to MCP#807.)
                unsafe { crate::mem::transmute(self) }
10006122:	caaa                	sw	a0,84(sp)
10006124:	a021                	j	1000612c <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
    }
10006126:	50b6                	lw	ra,108(sp)
10006128:	6165                	addi	sp,sp,112
1000612a:	8082                	ret
1000612c:	4562                	lw	a0,24(sp)
1000612e:	45b2                	lw	a1,12(sp)
                precondition_check($($arg,)*);
10006130:	00000097          	auipc	ra,0x0
10006134:	744080e7          	jalr	1860(ra) # 10006874 <core::num::<impl usize>::unchecked_mul::precondition_check>
10006138:	45b2                	lw	a1,12(sp)
1000613a:	4562                	lw	a0,24(sp)
                intrinsics::unchecked_mul(self, rhs)
1000613c:	02b50533          	mul	a0,a0,a1
10006140:	d22a                	sw	a0,36(sp)
                let layout = Layout::from_size_align_unchecked(alloc_size, elem_layout.align());
10006142:	5512                	lw	a0,36(sp)
10006144:	ccaa                	sw	a0,88(sp)
10006146:	0868                	addi	a0,sp,28
10006148:	ceaa                	sw	a0,92(sp)
        self.align.as_usize()
1000614a:	4572                	lw	a0,28(sp)
1000614c:	dc2a                	sw	a0,56(sp)
1000614e:	5562                	lw	a0,56(sp)
10006150:	d42a                	sw	a0,40(sp)
            if ::core::ub_checks::$kind() {
10006152:	a009                	j	10006154 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
                precondition_check($($arg,)*);
10006154:	5512                	lw	a0,36(sp)
10006156:	55a2                	lw	a1,40(sp)
10006158:	00000097          	auipc	ra,0x0
1000615c:	c08080e7          	jalr	-1016(ra) # 10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006160:	a009                	j	10006162 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
10006162:	45d2                	lw	a1,20(sp)
10006164:	46c2                	lw	a3,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10006166:	5622                	lw	a2,40(sp)
10006168:	5512                	lw	a0,36(sp)
1000616a:	d0b2                	sw	a2,96(sp)
1000616c:	d2aa                	sw	a0,100(sp)
                Some((self.ptr.into(), layout))
1000616e:	42d4                	lw	a3,4(a3)
10006170:	d4b6                	sw	a3,104(sp)
10006172:	d636                	sw	a3,44(sp)
10006174:	d832                	sw	a2,48(sp)
10006176:	da2a                	sw	a0,52(sp)
10006178:	5552                	lw	a0,52(sp)
1000617a:	c588                	sw	a0,8(a1)
1000617c:	5542                	lw	a0,48(sp)
1000617e:	c1c8                	sw	a0,4(a1)
10006180:	5532                	lw	a0,44(sp)
10006182:	c188                	sw	a0,0(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10006184:	b74d                	j	10006126 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

10006186 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
    fn try_allocate_in(
10006186:	7115                	addi	sp,sp,-224
10006188:	cf86                	sw	ra,220(sp)
1000618a:	87b2                	mv	a5,a2
1000618c:	862e                	mv	a2,a1
1000618e:	c632                	sw	a2,12(sp)
10006190:	c82a                	sw	a0,16(sp)
10006192:	1000a537          	lui	a0,0x1000a
10006196:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
1000619a:	e1850513          	addi	a0,a0,-488
1000619e:	4148                	lw	a0,4(a0)
100061a0:	00f10b23          	sb	a5,22(sp)
100061a4:	cc36                	sw	a3,24(sp)
100061a6:	ce3a                	sw	a4,28(sp)
100061a8:	d6b2                	sw	a2,108(sp)
    fn into(self) -> U {
100061aa:	dcae                	sw	a1,120(sp)
100061ac:	deaa                	sw	a0,124(sp)
    reason = "Uncertain how much info should be exposed",
    issue = "48043"
)]
impl From<TryReserveErrorKind> for TryReserveError {
    #[inline]
    fn from(kind: TryReserveErrorKind) -> Self {
100061ae:	c12e                	sw	a1,128(sp)
100061b0:	c32a                	sw	a0,132(sp)
100061b2:	c52e                	sw	a1,136(sp)
100061b4:	c72a                	sw	a0,140(sp)
100061b6:	c92e                	sw	a1,144(sp)
100061b8:	cb2a                	sw	a0,148(sp)
        let layout = match layout_array(capacity, elem_layout) {
100061ba:	45e2                	lw	a1,24(sp)
100061bc:	4572                	lw	a0,28(sp)
100061be:	da2e                	sw	a1,52(sp)
100061c0:	dc2a                	sw	a0,56(sp)
100061c2:	08e8                	addi	a0,sp,92
100061c4:	184c                	addi	a1,sp,52
    }
}

#[inline]
fn layout_array(cap: usize, elem_layout: Layout) -> Result<Layout, TryReserveError> {
    elem_layout.repeat(cap).map(|(layout, _pad)| layout).map_err(|_| CapacityOverflow.into())
100061c6:	00000097          	auipc	ra,0x0
100061ca:	bd2080e7          	jalr	-1070(ra) # 10005d98 <core::alloc::layout::Layout::repeat>
        match self {
100061ce:	4576                	lw	a0,92(sp)
100061d0:	cd1d                	beqz	a0,1000620e <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
100061d2:	a009                	j	100061d4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
            Ok(t) => Ok(op(t)),
100061d4:	45f6                	lw	a1,92(sp)
100061d6:	5506                	lw	a0,96(sp)
100061d8:	cd2e                	sw	a1,152(sp)
100061da:	cf2a                	sw	a0,156(sp)
100061dc:	5616                	lw	a2,100(sp)
100061de:	d132                	sw	a2,160(sp)
100061e0:	caae                	sw	a1,84(sp)
100061e2:	ccaa                	sw	a0,88(sp)
            Ok(t) => Ok(t),
100061e4:	45d6                	lw	a1,84(sp)
100061e6:	4566                	lw	a0,88(sp)
100061e8:	d32e                	sw	a1,164(sp)
100061ea:	d52a                	sw	a0,168(sp)
100061ec:	d62e                	sw	a1,44(sp)
100061ee:	d82a                	sw	a0,48(sp)
100061f0:	4501                	li	a0,0
100061f2:	d42a                	sw	a0,40(sp)
            Ok(layout) => layout,
100061f4:	55b2                	lw	a1,44(sp)
100061f6:	c22e                	sw	a1,4(sp)
100061f8:	5542                	lw	a0,48(sp)
100061fa:	c42a                	sw	a0,8(sp)
100061fc:	d72e                	sw	a1,172(sp)
100061fe:	d92a                	sw	a0,176(sp)
10006200:	d02e                	sw	a1,32(sp)
10006202:	d22a                	sw	a0,36(sp)
10006204:	100c                	addi	a1,sp,32
        if layout.size() == 0 {
10006206:	db2e                	sw	a1,180(sp)
        self.size
10006208:	dd2a                	sw	a0,184(sp)
1000620a:	c505                	beqz	a0,10006232 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
1000620c:	a83d                	j	1000624a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
1000620e:	45c2                	lw	a1,16(sp)
            Err(e) => Err(e),
10006210:	1000a637          	lui	a2,0x1000a
10006214:	e1862703          	lw	a4,-488(a2) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10006218:	e1860513          	addi	a0,a2,-488
1000621c:	4154                	lw	a3,4(a0)
1000621e:	caba                	sw	a4,84(sp)
10006220:	ccb6                	sw	a3,88(sp)
            Err(_) => return Err(CapacityOverflow.into()),
10006222:	e1862603          	lw	a2,-488(a2)
10006226:	4148                	lw	a0,4(a0)
10006228:	c1d0                	sw	a2,4(a1)
1000622a:	c588                	sw	a0,8(a1)
1000622c:	4505                	li	a0,1
1000622e:	c188                	sw	a0,0(a1)
    }
10006230:	a0c1                	j	100062f0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10006232:	45c2                	lw	a1,16(sp)
10006234:	0828                	addi	a0,sp,24
            return Ok(Self::new_in(alloc, elem_layout.align()));
10006236:	df2a                	sw	a0,188(sp)
        self.align.as_usize()
10006238:	4562                	lw	a0,24(sp)
1000623a:	d4aa                	sw	a0,104(sp)
1000623c:	5626                	lw	a2,104(sp)
1000623e:	c1b2                	sw	a2,192(sp)
10006240:	4501                	li	a0,0
10006242:	c1c8                	sw	a0,4(a1)
10006244:	c590                	sw	a2,8(a1)
10006246:	c188                	sw	a0,0(a1)
    }
10006248:	a039                	j	10006256 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
1000624a:	4522                	lw	a0,8(sp)
1000624c:	100c                	addi	a1,sp,32
        if let Err(err) = alloc_guard(layout.size()) {
1000624e:	c3ae                	sw	a1,196(sp)
    if usize::BITS < 64 && alloc_size > isize::MAX as usize {
10006250:	00054b63          	bltz	a0,10006266 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
10006254:	a021                	j	1000625c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
    }
10006256:	40fe                	lw	ra,220(sp)
10006258:	612d                	addi	sp,sp,224
1000625a:	8082                	ret
        let result = match init {
1000625c:	01614503          	lbu	a0,22(sp)
10006260:	8905                	andi	a0,a0,1
10006262:	c50d                	beqz	a0,1000628c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
10006264:	a83d                	j	100062a2 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
10006266:	45c2                	lw	a1,16(sp)
        Err(CapacityOverflow.into())
10006268:	1000a537          	lui	a0,0x1000a
1000626c:	e1852603          	lw	a2,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10006270:	e1850513          	addi	a0,a0,-488
10006274:	4148                	lw	a0,4(a0)
10006276:	de32                	sw	a2,60(sp)
10006278:	c0aa                	sw	a0,64(sp)
        if let Err(err) = alloc_guard(layout.size()) {
1000627a:	5672                	lw	a2,60(sp)
1000627c:	4506                	lw	a0,64(sp)
1000627e:	cbb2                	sw	a2,212(sp)
10006280:	cdaa                	sw	a0,216(sp)
            return Err(err);
10006282:	c1d0                	sw	a2,4(a1)
10006284:	c588                	sw	a0,8(a1)
10006286:	4505                	li	a0,1
10006288:	c188                	sw	a0,0(a1)
1000628a:	a095                	j	100062ee <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
1000628c:	4622                	lw	a2,8(sp)
1000628e:	4592                	lw	a1,4(sp)
10006290:	01710513          	addi	a0,sp,23
            AllocInit::Uninitialized => alloc.allocate(layout),
10006294:	00000097          	auipc	ra,0x0
10006298:	154080e7          	jalr	340(ra) # 100063e8 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
1000629c:	c2aa                	sw	a0,68(sp)
1000629e:	c4ae                	sw	a1,72(sp)
100062a0:	a821                	j	100062b8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
100062a2:	4622                	lw	a2,8(sp)
100062a4:	4592                	lw	a1,4(sp)
100062a6:	01710513          	addi	a0,sp,23
            AllocInit::Zeroed => alloc.allocate_zeroed(layout),
100062aa:	00000097          	auipc	ra,0x0
100062ae:	124080e7          	jalr	292(ra) # 100063ce <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
100062b2:	c2aa                	sw	a0,68(sp)
100062b4:	c4ae                	sw	a1,72(sp)
100062b6:	a009                	j	100062b8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
        let ptr = match result {
100062b8:	4516                	lw	a0,68(sp)
100062ba:	cd11                	beqz	a0,100062d6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
100062bc:	a009                	j	100062be <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
100062be:	45c2                	lw	a1,16(sp)
100062c0:	4632                	lw	a2,12(sp)
            Ok(ptr) => ptr,
100062c2:	4516                	lw	a0,68(sp)
100062c4:	46a6                	lw	a3,72(sp)
100062c6:	c5aa                	sw	a0,200(sp)
100062c8:	c7b6                	sw	a3,204(sp)
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
100062ca:	c9aa                	sw	a0,208(sp)
        Ok(Self {
100062cc:	c1d0                	sw	a2,4(a1)
100062ce:	c588                	sw	a0,8(a1)
100062d0:	4501                	li	a0,0
100062d2:	c188                	sw	a0,0(a1)
    }
100062d4:	b749                	j	10006256 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
100062d6:	45c2                	lw	a1,16(sp)
100062d8:	4522                	lw	a0,8(sp)
100062da:	4612                	lw	a2,4(sp)
            Err(_) => return Err(AllocError { layout, non_exhaustive: () }.into()),
100062dc:	c6b2                	sw	a2,76(sp)
100062de:	c8aa                	sw	a0,80(sp)
        Self { kind }
100062e0:	4636                	lw	a2,76(sp)
100062e2:	4546                	lw	a0,80(sp)
100062e4:	c1d0                	sw	a2,4(a1)
100062e6:	c588                	sw	a0,8(a1)
100062e8:	4505                	li	a0,1
100062ea:	c188                	sw	a0,0(a1)
100062ec:	a009                	j	100062ee <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
    }
100062ee:	a009                	j	100062f0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
100062f0:	b79d                	j	10006256 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

100062f2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
    fn with_capacity_in(capacity: usize, alloc: A, elem_layout: Layout) -> Self {
100062f2:	7159                	addi	sp,sp,-112
100062f4:	d686                	sw	ra,108(sp)
100062f6:	c436                	sw	a3,8(sp)
100062f8:	8732                	mv	a4,a2
100062fa:	c63a                	sw	a4,12(sp)
100062fc:	86ae                	mv	a3,a1
100062fe:	c836                	sw	a3,16(sp)
10006300:	85aa                	mv	a1,a0
10006302:	ca2e                	sw	a1,20(sp)
10006304:	dc2e                	sw	a1,56(sp)
10006306:	c0b6                	sw	a3,64(sp)
10006308:	c2ba                	sw	a4,68(sp)
1000630a:	4601                	li	a2,0
    fn needs_to_grow(&self, len: usize, additional: usize, elem_layout: Layout) -> bool {
1000630c:	c4b2                	sw	a2,72(sp)
        pub const fn wrapping_sub(self, rhs: Self) -> Self {
1000630e:	c6b2                	sw	a2,76(sp)
10006310:	0828                	addi	a0,sp,24
        match Self::try_allocate_in(capacity, AllocInit::Uninitialized, alloc, elem_layout) {
10006312:	00000097          	auipc	ra,0x0
10006316:	e74080e7          	jalr	-396(ra) # 10006186 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
1000631a:	4562                	lw	a0,24(sp)
1000631c:	e10d                	bnez	a0,1000633e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
1000631e:	a009                	j	10006320 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
10006320:	4532                	lw	a0,12(sp)
10006322:	45c2                	lw	a1,16(sp)
            Ok(this) => {
10006324:	46f2                	lw	a3,28(sp)
10006326:	5602                	lw	a2,32(sp)
10006328:	d236                	sw	a3,36(sp)
1000632a:	d432                	sw	a2,40(sp)
1000632c:	1050                	addi	a2,sp,36
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
1000632e:	c8b2                	sw	a2,80(sp)
10006330:	d62e                	sw	a1,44(sp)
10006332:	d82a                	sw	a0,48(sp)
10006334:	106c                	addi	a1,sp,44
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10006336:	caae                	sw	a1,84(sp)
        self.size
10006338:	ccaa                	sw	a0,88(sp)
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
1000633a:	c919                	beqz	a0,10006350 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
1000633c:	a829                	j	10006356 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
1000633e:	4622                	lw	a2,8(sp)
            Err(err) => handle_error(err),
10006340:	4572                	lw	a0,28(sp)
10006342:	5582                	lw	a1,32(sp)
10006344:	d2aa                	sw	a0,100(sp)
10006346:	d4ae                	sw	a1,104(sp)
10006348:	00001097          	auipc	ra,0x1
1000634c:	b40080e7          	jalr	-1216(ra) # 10006e88 <alloc::raw_vec::handle_error>
10006350:	557d                	li	a0,-1
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
10006352:	da2a                	sw	a0,52(sp)
10006354:	a029                	j	1000635e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
10006356:	5512                	lw	a0,36(sp)
10006358:	ceaa                	sw	a0,92(sp)
1000635a:	da2a                	sw	a0,52(sp)
1000635c:	a009                	j	1000635e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
1000635e:	45d2                	lw	a1,20(sp)
            intrinsics::wrapping_sub(self, rhs)
10006360:	5552                	lw	a0,52(sp)
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10006362:	00b53533          	sltu	a0,a0,a1
10006366:	00154513          	xori	a0,a0,1
1000636a:	c22a                	sw	a0,4(sp)
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
1000636c:	06a101a3          	sb	a0,99(sp)
            if ::core::ub_checks::$kind() {
10006370:	a009                	j	10006372 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
10006372:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10006374:	8905                	andi	a0,a0,1
10006376:	00000097          	auipc	ra,0x0
1000637a:	5dc080e7          	jalr	1500(ra) # 10006952 <core::hint::assert_unchecked::precondition_check>
1000637e:	a009                	j	10006380 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
                this
10006380:	5512                	lw	a0,36(sp)
10006382:	55a2                	lw	a1,40(sp)
    }
10006384:	50b6                	lw	ra,108(sp)
10006386:	6165                	addi	sp,sp,112
10006388:	8082                	ret

1000638a <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
1000638a:	7139                	addi	sp,sp,-64
1000638c:	de06                	sw	ra,60(sp)
1000638e:	c42e                	sw	a1,8(sp)
10006390:	c832                	sw	a2,16(sp)
10006392:	ca36                	sw	a3,20(sp)
10006394:	d22a                	sw	a0,36(sp)
10006396:	d42e                	sw	a1,40(sp)
10006398:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
1000639a:	d62a                	sw	a0,44(sp)
1000639c:	4552                	lw	a0,20(sp)
1000639e:	c62a                	sw	a0,12(sp)
100063a0:	e509                	bnez	a0,100063aa <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
100063a2:	a009                	j	100063a4 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
100063a4:	50f2                	lw	ra,60(sp)
100063a6:	6121                	addi	sp,sp,64
100063a8:	8082                	ret
100063aa:	45b2                	lw	a1,12(sp)
100063ac:	4522                	lw	a0,8(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100063ae:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
100063b0:	46c2                	lw	a3,16(sp)
100063b2:	4652                	lw	a2,20(sp)
100063b4:	cc36                	sw	a3,24(sp)
100063b6:	ce32                	sw	a2,28(sp)
100063b8:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
100063ba:	da32                	sw	a2,52(sp)
100063bc:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
100063be:	4642                	lw	a2,16(sp)
100063c0:	d032                	sw	a2,32(sp)
100063c2:	5602                	lw	a2,32(sp)
100063c4:	ffffb097          	auipc	ra,0xffffb
100063c8:	156080e7          	jalr	342(ra) # 1000151a <__rust_dealloc>
        if layout.size() != 0 {
100063cc:	bfe1                	j	100063a4 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

100063ce <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
100063ce:	1141                	addi	sp,sp,-16
100063d0:	c606                	sw	ra,12(sp)
100063d2:	c02a                	sw	a0,0(sp)
100063d4:	c22e                	sw	a1,4(sp)
100063d6:	c432                	sw	a2,8(sp)
100063d8:	4685                	li	a3,1
        self.alloc_impl(layout, true)
100063da:	00000097          	auipc	ra,0x0
100063de:	bdc080e7          	jalr	-1060(ra) # 10005fb6 <alloc::alloc::Global::alloc_impl>
    }
100063e2:	40b2                	lw	ra,12(sp)
100063e4:	0141                	addi	sp,sp,16
100063e6:	8082                	ret

100063e8 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
100063e8:	1141                	addi	sp,sp,-16
100063ea:	c606                	sw	ra,12(sp)
100063ec:	c02a                	sw	a0,0(sp)
100063ee:	c22e                	sw	a1,4(sp)
100063f0:	c432                	sw	a2,8(sp)
100063f2:	4681                	li	a3,0
        self.alloc_impl(layout, false)
100063f4:	00000097          	auipc	ra,0x0
100063f8:	bc2080e7          	jalr	-1086(ra) # 10005fb6 <alloc::alloc::Global::alloc_impl>
    }
100063fc:	40b2                	lw	ra,12(sp)
100063fe:	0141                	addi	sp,sp,16
10006400:	8082                	ret

10006402 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
    }
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T, A: Allocator> Drop for Vec<T, A> {
    fn drop(&mut self) {
10006402:	1101                	addi	sp,sp,-32
10006404:	ca2a                	sw	a0,20(sp)
        self.ptr.cast().as_non_null_ptr()
10006406:	414c                	lw	a1,4(a0)
10006408:	cc2e                	sw	a1,24(sp)
        unsafe {
            // use drop for [T]
            // use a raw slice to refer to the elements of the vector as weakest necessary type;
            // could avoid questions of validity in certain cases
            ptr::drop_in_place(ptr::slice_from_raw_parts_mut(self.as_mut_ptr(), self.len))
1000640a:	4508                	lw	a0,8(a0)
1000640c:	c62a                	sw	a0,12(sp)
1000640e:	ce2a                	sw	a0,28(sp)
10006410:	4501                	li	a0,0
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10006412:	c82a                	sw	a0,16(sp)
10006414:	a009                	j	10006416 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
10006416:	45b2                	lw	a1,12(sp)
10006418:	4542                	lw	a0,16(sp)
1000641a:	00b50763          	beq	a0,a1,10006428 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
1000641e:	a009                	j	10006420 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
10006420:	4542                	lw	a0,16(sp)
10006422:	0505                	addi	a0,a0,1
10006424:	c82a                	sw	a0,16(sp)
10006426:	bfc5                	j	10006416 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
        }
        // RawVec handles deallocation
    }
10006428:	6105                	addi	sp,sp,32
1000642a:	8082                	ret

1000642c <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
1000642c:	1141                	addi	sp,sp,-16
1000642e:	c606                	sw	ra,12(sp)
10006430:	c42a                	sw	a0,8(sp)
10006432:	4605                	li	a2,1
        unsafe { self.inner.deallocate(T::LAYOUT) }
10006434:	85b2                	mv	a1,a2
10006436:	00000097          	auipc	ra,0x0
1000643a:	c6e080e7          	jalr	-914(ra) # 100060a4 <alloc::raw_vec::RawVecInner<A>::deallocate>
    }
1000643e:	40b2                	lw	ra,12(sp)
10006440:	0141                	addi	sp,sp,16
10006442:	8082                	ret

10006444 <freertos_rust::task::TaskPriority::to_freertos>:
    fn to_freertos(&self) -> FreeRtosUBaseType {
10006444:	1141                	addi	sp,sp,-16
10006446:	c62a                	sw	a0,12(sp)
        self.0 as FreeRtosUBaseType
10006448:	00054503          	lbu	a0,0(a0)
    }
1000644c:	0141                	addi	sp,sp,16
1000644e:	8082                	ret

10006450 <freertos_rust::task::TaskBuilder::name>:
    pub fn name(&mut self, name: &str) -> &mut Self {
10006450:	1101                	addi	sp,sp,-32
10006452:	ce06                	sw	ra,28(sp)
10006454:	c02a                	sw	a0,0(sp)
10006456:	c82a                	sw	a0,16(sp)
10006458:	ca2e                	sw	a1,20(sp)
1000645a:	cc32                	sw	a2,24(sp)
        self.task_name = name.into();
1000645c:	1000b6b7          	lui	a3,0x1000b
10006460:	ee868693          	addi	a3,a3,-280 # 1000aee8 <.Lanon.020bddc9f1e9bf5e26381305f2840689.30>
10006464:	0048                	addi	a0,sp,4
10006466:	00000097          	auipc	ra,0x0
1000646a:	a3e080e7          	jalr	-1474(ra) # 10005ea4 <<T as core::convert::Into<U>>::into>
1000646e:	4502                	lw	a0,0(sp)
10006470:	00000097          	auipc	ra,0x0
10006474:	47a080e7          	jalr	1146(ra) # 100068ea <core::ptr::drop_in_place<alloc::string::String>>
10006478:	4502                	lw	a0,0(sp)
1000647a:	45b2                	lw	a1,12(sp)
1000647c:	c50c                	sw	a1,8(a0)
1000647e:	45a2                	lw	a1,8(sp)
10006480:	c14c                	sw	a1,4(a0)
10006482:	4592                	lw	a1,4(sp)
10006484:	c10c                	sw	a1,0(a0)
    }
10006486:	40f2                	lw	ra,28(sp)
10006488:	6105                	addi	sp,sp,32
1000648a:	8082                	ret

1000648c <freertos_rust::task::Task::new>:
    pub fn new() -> TaskBuilder {
1000648c:	1101                	addi	sp,sp,-32
1000648e:	ce06                	sw	ra,28(sp)
10006490:	c62a                	sw	a0,12(sp)
            task_name: "rust_task".into(),
10006492:	1000b5b7          	lui	a1,0x1000b
10006496:	ef858593          	addi	a1,a1,-264 # 1000aef8 <.Lanon.020bddc9f1e9bf5e26381305f2840689.31>
1000649a:	1000b6b7          	lui	a3,0x1000b
1000649e:	f0468693          	addi	a3,a3,-252 # 1000af04 <.Lanon.020bddc9f1e9bf5e26381305f2840689.32>
100064a2:	0808                	addi	a0,sp,16
100064a4:	4625                	li	a2,9
100064a6:	00000097          	auipc	ra,0x0
100064aa:	9fe080e7          	jalr	-1538(ra) # 10005ea4 <<T as core::convert::Into<U>>::into>
100064ae:	45b2                	lw	a1,12(sp)
        TaskBuilder {
100064b0:	4562                	lw	a0,24(sp)
100064b2:	c588                	sw	a0,8(a1)
100064b4:	4552                	lw	a0,20(sp)
100064b6:	c1c8                	sw	a0,4(a1)
100064b8:	4542                	lw	a0,16(sp)
100064ba:	c188                	sw	a0,0(a1)
100064bc:	40000513          	li	a0,1024
100064c0:	00a59623          	sh	a0,12(a1)
100064c4:	4505                	li	a0,1
100064c6:	00a58723          	sb	a0,14(a1)
    }
100064ca:	40f2                	lw	ra,28(sp)
100064cc:	6105                	addi	sp,sp,32
100064ce:	8082                	ret

100064d0 <freertos_rust::task::Task::spawn_inner>:
    unsafe fn spawn_inner<'a>(
100064d0:	7119                	addi	sp,sp,-128
100064d2:	de86                	sw	ra,124(sp)
100064d4:	cc3e                	sw	a5,24(sp)
100064d6:	ce3a                	sw	a4,28(sp)
100064d8:	ca36                	sw	a3,20(sp)
100064da:	c632                	sw	a2,12(sp)
100064dc:	c42e                	sw	a1,8(sp)
100064de:	c22a                	sw	a0,4(sp)
100064e0:	030103a3          	sb	a6,39(sp)
100064e4:	da2e                	sw	a1,52(sp)
100064e6:	dc32                	sw	a2,56(sp)
100064e8:	de36                	sw	a3,60(sp)
100064ea:	c0ba                	sw	a4,64(sp)
100064ec:	04f11323          	sh	a5,70(sp)
100064f0:	daae                	sw	a1,116(sp)
100064f2:	dcb2                	sw	a2,120(sp)
100064f4:	4521                	li	a0,8
100064f6:	4591                	li	a1,4
100064f8:	00000097          	auipc	ra,0x0
100064fc:	a14080e7          	jalr	-1516(ra) # 10005f0c <alloc::alloc::exchange_malloc>
10006500:	45a2                	lw	a1,8(sp)
10006502:	4632                	lw	a2,12(sp)
10006504:	4772                	lw	a4,28(sp)
10006506:	46d2                	lw	a3,20(sp)
10006508:	c10c                	sw	a1,0(a0)
1000650a:	c150                	sw	a2,4(a0)
        let f = Box::new(f);
1000650c:	d42a                	sw	a0,40(sp)
        let param_ptr = &*f as *const _ as *mut _;
1000650e:	5522                	lw	a0,40(sp)
10006510:	c82a                	sw	a0,16(sp)
10006512:	c4aa                	sw	a0,72(sp)
10006514:	d2b6                	sw	a3,100(sp)
10006516:	d4ba                	sw	a4,104(sp)
            let name = name.as_bytes();
10006518:	c6b6                	sw	a3,76(sp)
1000651a:	c8ba                	sw	a4,80(sp)
            let name_len = name.len();
1000651c:	caba                	sw	a4,84(sp)
1000651e:	4501                	li	a0,0
            let mut task_handle = core::ptr::null();
10006520:	d62a                	sw	a0,44(sp)
10006522:	d6b6                	sw	a3,108(sp)
10006524:	d8ba                	sw	a4,112(sp)
10006526:	02710513          	addi	a0,sp,39
                priority.to_freertos(),
1000652a:	00000097          	auipc	ra,0x0
1000652e:	f1a080e7          	jalr	-230(ra) # 10006444 <freertos_rust::task::TaskPriority::to_freertos>
10006532:	45c2                	lw	a1,16(sp)
10006534:	4652                	lw	a2,20(sp)
10006536:	4762                	lw	a4,24(sp)
10006538:	87aa                	mv	a5,a0
1000653a:	4572                	lw	a0,28(sp)
            let ret = freertos_rs_spawn_task(
1000653c:	0ff57693          	zext.b	a3,a0
10006540:	10006537          	lui	a0,0x10006
10006544:	5a850513          	addi	a0,a0,1448 # 100065a8 <freertos_rust::task::Task::spawn_inner::thread_start>
10006548:	02c10813          	addi	a6,sp,44
1000654c:	fffff097          	auipc	ra,0xfffff
10006550:	0ee080e7          	jalr	238(ra) # 1000563a <freertos_rs_spawn_task>
10006554:	ccaa                	sw	a0,88(sp)
            (ret == 0, task_handle)
10006556:	00153613          	seqz	a2,a0
1000655a:	55b2                	lw	a1,44(sp)
1000655c:	d02e                	sw	a1,32(sp)
        let (success, task_handle) = {
1000655e:	04c10fa3          	sb	a2,95(sp)
10006562:	d0ae                	sw	a1,96(sp)
        if success {
10006564:	c11d                	beqz	a0,1000658a <freertos_rust::task::Task::spawn_inner+0xba>
10006566:	a009                	j	10006568 <freertos_rust::task::Task::spawn_inner+0x98>
10006568:	4592                	lw	a1,4(sp)
1000656a:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
1000656c:	02a109a3          	sb	a0,51(sp)
10006570:	03314503          	lbu	a0,51(sp)
10006574:	00a580a3          	sb	a0,1(a1)
10006578:	4505                	li	a0,1
1000657a:	00a58023          	sb	a0,0(a1)
1000657e:	1028                	addi	a0,sp,40
    }
10006580:	00000097          	auipc	ra,0x0
10006584:	348080e7          	jalr	840(ra) # 100068c8 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>
10006588:	a829                	j	100065a2 <freertos_rust::task::Task::spawn_inner+0xd2>
            mem::forget(f);
1000658a:	5522                	lw	a0,40(sp)
1000658c:	00000097          	auipc	ra,0x0
10006590:	2e0080e7          	jalr	736(ra) # 1000686c <core::mem::forget>
10006594:	5502                	lw	a0,32(sp)
10006596:	4592                	lw	a1,4(sp)
        Ok(Task { task_handle })
10006598:	c1c8                	sw	a0,4(a1)
1000659a:	4501                	li	a0,0
1000659c:	00a58023          	sb	a0,0(a1)
    }
100065a0:	a009                	j	100065a2 <freertos_rust::task::Task::spawn_inner+0xd2>
100065a2:	50f6                	lw	ra,124(sp)
100065a4:	6109                	addi	sp,sp,128
100065a6:	8082                	ret

100065a8 <freertos_rust::task::Task::spawn_inner::thread_start>:
        extern "C" fn thread_start(main: *mut c_void) -> *mut c_void {
100065a8:	1101                	addi	sp,sp,-32
100065aa:	ce06                	sw	ra,28(sp)
100065ac:	ca2a                	sw	a0,20(sp)
                    let b = Box::from_raw(main as *mut Box<dyn FnOnce(Task)>);
100065ae:	00000097          	auipc	ra,0x0
100065b2:	448080e7          	jalr	1096(ra) # 100069f6 <alloc::boxed::Box<T>::from_raw>
100065b6:	c62a                	sw	a0,12(sp)
100065b8:	cc2a                	sw	a0,24(sp)
                        task_handle: freertos_rs_get_current_task(),
100065ba:	fffff097          	auipc	ra,0xfffff
100065be:	154080e7          	jalr	340(ra) # 1000570e <freertos_rs_get_current_task>
100065c2:	85aa                	mv	a1,a0
100065c4:	4532                	lw	a0,12(sp)
                    b(Task {
100065c6:	00000097          	auipc	ra,0x0
100065ca:	540080e7          	jalr	1344(ra) # 10006b06 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
100065ce:	4501                	li	a0,0
100065d0:	c82a                	sw	a0,16(sp)
                freertos_rs_delete_task(0 as *const _);
100065d2:	fffff097          	auipc	ra,0xfffff
100065d6:	11e080e7          	jalr	286(ra) # 100056f0 <freertos_rs_delete_task>
100065da:	4542                	lw	a0,16(sp)
        }
100065dc:	40f2                	lw	ra,28(sp)
100065de:	6105                	addi	sp,sp,32
100065e0:	8082                	ret

100065e2 <freertos_rust::task::FreeRtosUtils::start_scheduler>:
            freertos_rs_invoke_configASSERT();
        }
    }
    pub fn start_scheduler() -> ! {
        unsafe {
            freertos_rs_vTaskStartScheduler();
100065e2:	fffff097          	auipc	ra,0xfffff
100065e6:	004080e7          	jalr	4(ra) # 100055e6 <freertos_rs_vTaskStartScheduler>

100065ea <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100065ea:	7135                	addi	sp,sp,-160
100065ec:	cf06                	sw	ra,156(sp)
100065ee:	ca3a                	sw	a4,20(sp)
100065f0:	cc36                	sw	a3,24(sp)
100065f2:	ce32                	sw	a2,28(sp)
100065f4:	d02e                	sw	a1,32(sp)
100065f6:	d22a                	sw	a0,36(sp)
100065f8:	daaa                	sw	a0,116(sp)
100065fa:	dcae                	sw	a1,120(sp)
100065fc:	deb2                	sw	a2,124(sp)
100065fe:	c136                	sw	a3,128(sp)
10006600:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10006602:	1000b537          	lui	a0,0x1000b
10006606:	f4050513          	addi	a0,a0,-192 # 1000af40 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
1000660a:	c52a                	sw	a0,136(sp)
1000660c:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
1000660e:	e32d                	bnez	a4,10006670 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10006610:	a009                	j	10006612 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10006612:	4562                	lw	a0,24(sp)
10006614:	4585                	li	a1,1
10006616:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000661a:	d62a                	sw	a0,44(sp)
1000661c:	02b14603          	lbu	a2,43(sp)
10006620:	02c109a3          	sb	a2,51(sp)
            return intrinsics::ctpop(self);
10006624:	00155613          	srli	a2,a0,0x1
10006628:	555556b7          	lui	a3,0x55555
1000662c:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10006630:	8e75                	and	a2,a2,a3
10006632:	40c50633          	sub	a2,a0,a2
10006636:	33333537          	lui	a0,0x33333
1000663a:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
1000663e:	00d67533          	and	a0,a2,a3
10006642:	8209                	srli	a2,a2,0x2
10006644:	8e75                	and	a2,a2,a3
10006646:	9532                	add	a0,a0,a2
10006648:	00455613          	srli	a2,a0,0x4
1000664c:	9532                	add	a0,a0,a2
1000664e:	0f0f1637          	lui	a2,0xf0f1
10006652:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10006656:	8d71                	and	a0,a0,a2
10006658:	01010637          	lui	a2,0x1010
1000665c:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc899d>
10006660:	02c50533          	mul	a0,a0,a2
10006664:	8161                	srli	a0,a0,0x18
10006666:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10006668:	4566                	lw	a0,88(sp)
1000666a:	06b50563          	beq	a0,a1,100066d4 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
1000666e:	a8bd                	j	100066ec <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10006670:	4562                	lw	a0,24(sp)
10006672:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10006674:	0015b593          	seqz	a1,a1
10006678:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000667c:	d62a                	sw	a0,44(sp)
1000667e:	02b14583          	lbu	a1,43(sp)
10006682:	02b109a3          	sb	a1,51(sp)
10006686:	00155593          	srli	a1,a0,0x1
1000668a:	55555637          	lui	a2,0x55555
1000668e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10006692:	8df1                	and	a1,a1,a2
10006694:	40b505b3          	sub	a1,a0,a1
10006698:	33333537          	lui	a0,0x33333
1000669c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100066a0:	00c5f533          	and	a0,a1,a2
100066a4:	8189                	srli	a1,a1,0x2
100066a6:	8df1                	and	a1,a1,a2
100066a8:	952e                	add	a0,a0,a1
100066aa:	00455593          	srli	a1,a0,0x4
100066ae:	952e                	add	a0,a0,a1
100066b0:	0f0f15b7          	lui	a1,0xf0f1
100066b4:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
100066b8:	8d6d                	and	a0,a0,a1
100066ba:	010105b7          	lui	a1,0x1010
100066be:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
100066c2:	02b50533          	mul	a0,a0,a1
100066c6:	8161                	srli	a0,a0,0x18
100066c8:	ccaa                	sw	a0,88(sp)
100066ca:	4566                	lw	a0,88(sp)
100066cc:	4585                	li	a1,1
100066ce:	04b50f63          	beq	a0,a1,1000672c <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100066d2:	a829                	j	100066ec <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100066d4:	4562                	lw	a0,24(sp)
100066d6:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100066d8:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100066da:	157d                	addi	a0,a0,-1
100066dc:	caaa                	sw	a0,84(sp)
100066de:	4546                	lw	a0,80(sp)
100066e0:	45d6                	lw	a1,84(sp)
100066e2:	8d6d                	and	a0,a0,a1
100066e4:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100066e6:	4536                	lw	a0,76(sp)
100066e8:	cd1d                	beqz	a0,10006726 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
100066ea:	a83d                	j	10006728 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
100066ec:	1000b537          	lui	a0,0x1000b
100066f0:	f4050513          	addi	a0,a0,-192 # 1000af40 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
100066f4:	da2a                	sw	a0,52(sp)
100066f6:	4505                	li	a0,1
100066f8:	dc2a                	sw	a0,56(sp)
100066fa:	1000a537          	lui	a0,0x1000a
100066fe:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
10006702:	e1850513          	addi	a0,a0,-488
10006706:	4148                	lw	a0,4(a0)
10006708:	c2ae                	sw	a1,68(sp)
1000670a:	c4aa                	sw	a0,72(sp)
1000670c:	4511                	li	a0,4
1000670e:	de2a                	sw	a0,60(sp)
10006710:	4501                	li	a0,0
10006712:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10006714:	1000b5b7          	lui	a1,0x1000b
10006718:	fc058593          	addi	a1,a1,-64 # 1000afc0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
1000671c:	1848                	addi	a0,sp,52
1000671e:	00001097          	auipc	ra,0x1
10006722:	fd0080e7          	jalr	-48(ra) # 100076ee <core::panicking::panic_fmt>
10006726:	a011                	j	1000672a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10006728:	a035                	j	10006754 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
1000672a:	a035                	j	10006756 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000672c:	4562                	lw	a0,24(sp)
1000672e:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10006730:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10006732:	157d                	addi	a0,a0,-1
10006734:	caaa                	sw	a0,84(sp)
10006736:	4546                	lw	a0,80(sp)
10006738:	45d6                	lw	a1,84(sp)
1000673a:	8d6d                	and	a0,a0,a1
1000673c:	c6aa                	sw	a0,76(sp)
1000673e:	4536                	lw	a0,76(sp)
10006740:	f565                	bnez	a0,10006728 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10006742:	a009                	j	10006744 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10006744:	03314503          	lbu	a0,51(sp)
10006748:	8905                	andi	a0,a0,1
1000674a:	f165                	bnez	a0,1000672a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000674c:	a009                	j	1000674e <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
1000674e:	4546                	lw	a0,80(sp)
10006750:	e119                	bnez	a0,10006756 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10006752:	a009                	j	10006754 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10006754:	a0ed                	j	1000683e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10006756:	4562                	lw	a0,24(sp)
10006758:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
1000675a:	c92e                	sw	a1,144(sp)
1000675c:	02b14583          	lbu	a1,43(sp)
10006760:	c82e                	sw	a1,16(sp)
10006762:	08b10ba3          	sb	a1,151(sp)
10006766:	00155593          	srli	a1,a0,0x1
1000676a:	55555637          	lui	a2,0x55555
1000676e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10006772:	8df1                	and	a1,a1,a2
10006774:	40b505b3          	sub	a1,a0,a1
10006778:	33333537          	lui	a0,0x33333
1000677c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10006780:	00c5f533          	and	a0,a1,a2
10006784:	8189                	srli	a1,a1,0x2
10006786:	8df1                	and	a1,a1,a2
10006788:	952e                	add	a0,a0,a1
1000678a:	00455593          	srli	a1,a0,0x4
1000678e:	952e                	add	a0,a0,a1
10006790:	0f0f15b7          	lui	a1,0xf0f1
10006794:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10006798:	8d6d                	and	a0,a0,a1
1000679a:	010105b7          	lui	a1,0x1010
1000679e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
100067a2:	02b50533          	mul	a0,a0,a1
100067a6:	8161                	srli	a0,a0,0x18
100067a8:	cd2a                	sw	a0,152(sp)
100067aa:	456a                	lw	a0,152(sp)
100067ac:	4585                	li	a1,1
        if !align.is_power_of_two() {
100067ae:	00b51a63          	bne	a0,a1,100067c2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100067b2:	a009                	j	100067b4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100067b4:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100067b6:	85aa                	mv	a1,a0
100067b8:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
100067ba:	45d6                	lw	a1,84(sp)
100067bc:	8d6d                	and	a0,a0,a1
100067be:	cd1d                	beqz	a0,100067fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
100067c0:	a091                	j	10006804 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
100067c2:	1000b537          	lui	a0,0x1000b
100067c6:	f4050513          	addi	a0,a0,-192 # 1000af40 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
100067ca:	ceaa                	sw	a0,92(sp)
100067cc:	4505                	li	a0,1
100067ce:	d0aa                	sw	a0,96(sp)
100067d0:	1000a537          	lui	a0,0x1000a
100067d4:	e1852583          	lw	a1,-488(a0) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
100067d8:	e1850513          	addi	a0,a0,-488
100067dc:	4148                	lw	a0,4(a0)
100067de:	d6ae                	sw	a1,108(sp)
100067e0:	d8aa                	sw	a0,112(sp)
100067e2:	4511                	li	a0,4
100067e4:	d2aa                	sw	a0,100(sp)
100067e6:	4501                	li	a0,0
100067e8:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100067ea:	1000b5b7          	lui	a1,0x1000b
100067ee:	fc058593          	addi	a1,a1,-64 # 1000afc0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
100067f2:	08e8                	addi	a0,sp,92
100067f4:	00001097          	auipc	ra,0x1
100067f8:	efa080e7          	jalr	-262(ra) # 100076ee <core::panicking::panic_fmt>
100067fc:	4542                	lw	a0,16(sp)
100067fe:	8905                	andi	a0,a0,1
10006800:	e511                	bnez	a0,1000680c <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10006802:	a011                	j	10006806 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10006804:	a029                	j	1000680e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10006806:	4532                	lw	a0,12(sp)
10006808:	e501                	bnez	a0,10006810 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
1000680a:	a011                	j	1000680e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
1000680c:	a011                	j	10006810 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
1000680e:	a805                	j	1000683e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10006810:	46d2                	lw	a3,20(sp)
10006812:	4672                	lw	a2,28(sp)
10006814:	5582                	lw	a1,32(sp)
10006816:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10006818:	fffff097          	auipc	ra,0xfffff
1000681c:	60e080e7          	jalr	1550(ra) # 10005e26 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10006820:	ed01                	bnez	a0,10006838 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10006822:	a009                	j	10006824 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006824:	1000b537          	lui	a0,0x1000b
10006828:	fd050513          	addi	a0,a0,-48 # 1000afd0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.11>
1000682c:	11b00593          	li	a1,283
10006830:	00001097          	auipc	ra,0x1
10006834:	f6a080e7          	jalr	-150(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10006838:	40fa                	lw	ra,156(sp)
1000683a:	610d                	addi	sp,sp,160
1000683c:	8082                	ret
1000683e:	b7dd                	j	10006824 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10006840 <core::fmt::Arguments::new_v1>:
    pub const fn new_v1<const P: usize, const A: usize>(
10006840:	1141                	addi	sp,sp,-16
10006842:	c22e                	sw	a1,4(sp)
10006844:	85aa                	mv	a1,a0
10006846:	4512                	lw	a0,4(sp)
10006848:	c42a                	sw	a0,8(sp)
1000684a:	c632                	sw	a2,12(sp)
        Arguments { pieces, fmt: None, args }
1000684c:	c188                	sw	a0,0(a1)
1000684e:	4505                	li	a0,1
10006850:	c1c8                	sw	a0,4(a1)
10006852:	1000a6b7          	lui	a3,0x1000a
10006856:	e186a703          	lw	a4,-488(a3) # 10009e18 <.Lanon.ba77188ee3f3b54e069f73b6a311b2c0.2+0xe4>
1000685a:	e1868693          	addi	a3,a3,-488
1000685e:	42d4                	lw	a3,4(a3)
10006860:	c998                	sw	a4,16(a1)
10006862:	c9d4                	sw	a3,20(a1)
10006864:	c590                	sw	a2,8(a1)
10006866:	c5c8                	sw	a0,12(a1)
    }
10006868:	0141                	addi	sp,sp,16
1000686a:	8082                	ret

1000686c <core::mem::forget>:
/// [ub]: ../../reference/behavior-considered-undefined.html
#[inline]
#[rustc_const_stable(feature = "const_forget", since = "1.46.0")]
#[stable(feature = "rust1", since = "1.0.0")]
#[cfg_attr(not(test), rustc_diagnostic_item = "mem_forget")]
pub const fn forget<T>(t: T) {
1000686c:	1141                	addi	sp,sp,-16
1000686e:	c62a                	sw	a0,12(sp)
    let _ = ManuallyDrop::new(t);
}
10006870:	0141                	addi	sp,sp,16
10006872:	8082                	ret

10006874 <core::num::<impl usize>::unchecked_mul::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006874:	1141                	addi	sp,sp,-16
10006876:	c42a                	sw	a0,8(sp)
10006878:	c62e                	sw	a1,12(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000687a:	02b53533          	mulhu	a0,a0,a1
                ) => !lhs.overflowing_mul(rhs).1,
1000687e:	e501                	bnez	a0,10006886 <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
10006880:	a009                	j	10006882 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
            }
10006882:	0141                	addi	sp,sp,16
10006884:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006886:	1000b537          	lui	a0,0x1000b
1000688a:	0eb50513          	addi	a0,a0,235 # 1000b0eb <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.13>
1000688e:	0ba00593          	li	a1,186
10006892:	00001097          	auipc	ra,0x1
10006896:	f08080e7          	jalr	-248(ra) # 1000779a <core::panicking::panic_nounwind>

1000689a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>:
1000689a:	1101                	addi	sp,sp,-32
1000689c:	ce06                	sw	ra,28(sp)
1000689e:	c62a                	sw	a0,12(sp)
100068a0:	cc2a                	sw	a0,24(sp)
100068a2:	410c                	lw	a1,0(a0)
100068a4:	c82e                	sw	a1,16(sp)
100068a6:	4148                	lw	a0,4(a0)
100068a8:	4108                	lw	a0,0(a0)
100068aa:	ca2a                	sw	a0,20(sp)
100068ac:	c511                	beqz	a0,100068b8 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
100068ae:	a009                	j	100068b0 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x16>
100068b0:	45d2                	lw	a1,20(sp)
100068b2:	4542                	lw	a0,16(sp)
100068b4:	9582                	jalr	a1
100068b6:	a009                	j	100068b8 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
100068b8:	4532                	lw	a0,12(sp)
100068ba:	00000097          	auipc	ra,0x0
100068be:	15a080e7          	jalr	346(ra) # 10006a14 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
100068c2:	40f2                	lw	ra,28(sp)
100068c4:	6105                	addi	sp,sp,32
100068c6:	8082                	ret

100068c8 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>:
100068c8:	1141                	addi	sp,sp,-16
100068ca:	c606                	sw	ra,12(sp)
100068cc:	c22a                	sw	a0,4(sp)
100068ce:	c42a                	sw	a0,8(sp)
100068d0:	4108                	lw	a0,0(a0)
100068d2:	00000097          	auipc	ra,0x0
100068d6:	fc8080e7          	jalr	-56(ra) # 1000689a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>
100068da:	4512                	lw	a0,4(sp)
100068dc:	00000097          	auipc	ra,0x0
100068e0:	19e080e7          	jalr	414(ra) # 10006a7a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
100068e4:	40b2                	lw	ra,12(sp)
100068e6:	0141                	addi	sp,sp,16
100068e8:	8082                	ret

100068ea <core::ptr::drop_in_place<alloc::string::String>>:
100068ea:	1141                	addi	sp,sp,-16
100068ec:	c606                	sw	ra,12(sp)
100068ee:	c42a                	sw	a0,8(sp)
100068f0:	00000097          	auipc	ra,0x0
100068f4:	00e080e7          	jalr	14(ra) # 100068fe <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
100068f8:	40b2                	lw	ra,12(sp)
100068fa:	0141                	addi	sp,sp,16
100068fc:	8082                	ret

100068fe <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
100068fe:	1141                	addi	sp,sp,-16
10006900:	c606                	sw	ra,12(sp)
10006902:	c22a                	sw	a0,4(sp)
10006904:	c42a                	sw	a0,8(sp)
10006906:	00000097          	auipc	ra,0x0
1000690a:	afc080e7          	jalr	-1284(ra) # 10006402 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
1000690e:	4512                	lw	a0,4(sp)
10006910:	00000097          	auipc	ra,0x0
10006914:	00e080e7          	jalr	14(ra) # 1000691e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
10006918:	40b2                	lw	ra,12(sp)
1000691a:	0141                	addi	sp,sp,16
1000691c:	8082                	ret

1000691e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
1000691e:	1141                	addi	sp,sp,-16
10006920:	c606                	sw	ra,12(sp)
10006922:	c42a                	sw	a0,8(sp)
10006924:	00000097          	auipc	ra,0x0
10006928:	b08080e7          	jalr	-1272(ra) # 1000642c <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
1000692c:	40b2                	lw	ra,12(sp)
1000692e:	0141                	addi	sp,sp,16
10006930:	8082                	ret

10006932 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006932:	1141                	addi	sp,sp,-16
10006934:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10006936:	ed01                	bnez	a0,1000694e <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10006938:	a009                	j	1000693a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000693a:	1000b537          	lui	a0,0x1000b
1000693e:	1a550513          	addi	a0,a0,421 # 1000b1a5 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.14>
10006942:	0d200593          	li	a1,210
10006946:	00001097          	auipc	ra,0x1
1000694a:	e54080e7          	jalr	-428(ra) # 1000779a <core::panicking::panic_nounwind>
            }
1000694e:	0141                	addi	sp,sp,16
10006950:	8082                	ret

10006952 <core::hint::assert_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006952:	1141                	addi	sp,sp,-16
10006954:	00a107a3          	sb	a0,15(sp)
            (cond: bool = cond) => cond,
10006958:	ed01                	bnez	a0,10006970 <core::hint::assert_unchecked::precondition_check+0x1e>
1000695a:	a009                	j	1000695c <core::hint::assert_unchecked::precondition_check+0xa>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000695c:	1000b537          	lui	a0,0x1000b
10006960:	27750513          	addi	a0,a0,631 # 1000b277 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.17>
10006964:	0dd00593          	li	a1,221
10006968:	00001097          	auipc	ra,0x1
1000696c:	e32080e7          	jalr	-462(ra) # 1000779a <core::panicking::panic_nounwind>
            }
10006970:	0141                	addi	sp,sp,16
10006972:	8082                	ret

10006974 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
    }

    #[cfg(not(no_global_oom_handling))]
    impl<T: Copy> ConvertVec for T {
        #[inline]
        fn to_vec<A: Allocator>(s: &[Self], alloc: A) -> Vec<Self, A> {
10006974:	7139                	addi	sp,sp,-64
10006976:	de06                	sw	ra,60(sp)
10006978:	c032                	sw	a2,0(sp)
1000697a:	c42e                	sw	a1,8(sp)
1000697c:	862a                	mv	a2,a0
1000697e:	4502                	lw	a0,0(sp)
10006980:	c232                	sw	a2,4(sp)
10006982:	ce2e                	sw	a1,28(sp)
10006984:	d02a                	sw	a0,32(sp)
            let mut v = Vec::with_capacity_in(s.len(), alloc);
10006986:	d42a                	sw	a0,40(sp)
            inner: RawVecInner::with_capacity_in(capacity, alloc, T::LAYOUT),
10006988:	1000b6b7          	lui	a3,0x1000b
1000698c:	3c468693          	addi	a3,a3,964 # 1000b3c4 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.26>
10006990:	4605                	li	a2,1
10006992:	85b2                	mv	a1,a2
10006994:	00000097          	auipc	ra,0x0
10006998:	95e080e7          	jalr	-1698(ra) # 100062f2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
1000699c:	862a                	mv	a2,a0
1000699e:	852e                	mv	a0,a1
100069a0:	45a2                	lw	a1,8(sp)
        Vec { buf: RawVec::with_capacity_in(capacity, alloc), len: 0 }
100069a2:	c832                	sw	a2,16(sp)
100069a4:	ca2a                	sw	a0,20(sp)
100069a6:	4501                	li	a0,0
100069a8:	cc2a                	sw	a0,24(sp)
    #[rustc_never_returns_null_ptr]
    #[rustc_as_ptr]
    #[inline(always)]
    #[must_use]
    pub const fn as_ptr(&self) -> *const T {
        self as *const [T] as *const T
100069aa:	d62e                	sw	a1,44(sp)
100069ac:	0808                	addi	a0,sp,16
            // SAFETY:
            // allocated above with the capacity of `s`, and initialize to `s.len()` in
            // ptr::copy_to_non_overlapping below.
            unsafe {
                s.as_ptr().copy_to_nonoverlapping(v.as_mut_ptr(), s.len());
100069ae:	d82a                	sw	a0,48(sp)
        self.ptr.cast().as_non_null_ptr()
100069b0:	4552                	lw	a0,20(sp)
100069b2:	c62a                	sw	a0,12(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100069b4:	da2a                	sw	a0,52(sp)
            if ::core::ub_checks::$kind() {
100069b6:	a009                	j	100069b8 <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
100069b8:	4702                	lw	a4,0(sp)
100069ba:	45b2                	lw	a1,12(sp)
100069bc:	4522                	lw	a0,8(sp)
100069be:	4685                	li	a3,1
                precondition_check($($arg,)*);
100069c0:	8636                	mv	a2,a3
100069c2:	00000097          	auipc	ra,0x0
100069c6:	c28080e7          	jalr	-984(ra) # 100065ea <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
100069ca:	a009                	j	100069cc <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
100069cc:	4602                	lw	a2,0(sp)
100069ce:	45a2                	lw	a1,8(sp)
100069d0:	4532                	lw	a0,12(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
100069d2:	00003097          	auipc	ra,0x3
100069d6:	e1a080e7          	jalr	-486(ra) # 100097ec <memcpy>
100069da:	4592                	lw	a1,4(sp)
100069dc:	4502                	lw	a0,0(sp)
100069de:	0810                	addi	a2,sp,16
                v.set_len(s.len());
100069e0:	dc32                	sw	a2,56(sp)
        self.len = new_len;
100069e2:	cc2a                	sw	a0,24(sp)
            }
            v
100069e4:	4562                	lw	a0,24(sp)
100069e6:	c588                	sw	a0,8(a1)
100069e8:	4552                	lw	a0,20(sp)
100069ea:	c1c8                	sw	a0,4(a1)
100069ec:	4542                	lw	a0,16(sp)
100069ee:	c188                	sw	a0,0(a1)
        }
100069f0:	50f2                	lw	ra,60(sp)
100069f2:	6121                	addi	sp,sp,64
100069f4:	8082                	ret

100069f6 <alloc::boxed::Box<T>::from_raw>:
    ///
    /// [memory layout]: self#memory-layout
    #[stable(feature = "box_raw", since = "1.4.0")]
    #[inline]
    #[must_use = "call `drop(Box::from_raw(ptr))` if you intend to drop the `Box`"]
    pub unsafe fn from_raw(raw: *mut T) -> Self {
100069f6:	1141                	addi	sp,sp,-16
100069f8:	c606                	sw	ra,12(sp)
100069fa:	c02a                	sw	a0,0(sp)
100069fc:	c22a                	sw	a0,4(sp)
100069fe:	a009                	j	10006a00 <alloc::boxed::Box<T>::from_raw+0xa>
10006a00:	4502                	lw	a0,0(sp)
                precondition_check($($arg,)*);
10006a02:	00000097          	auipc	ra,0x0
10006a06:	f30080e7          	jalr	-208(ra) # 10006932 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10006a0a:	a009                	j	10006a0c <alloc::boxed::Box<T>::from_raw+0x16>
10006a0c:	4502                	lw	a0,0(sp)
        unsafe { Self::from_raw_in(raw, Global) }
    }
10006a0e:	40b2                	lw	ra,12(sp)
10006a10:	0141                	addi	sp,sp,16
10006a12:	8082                	ret

10006a14 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T: ?Sized, A: Allocator> Drop for Box<T, A> {
    #[inline]
    fn drop(&mut self) {
10006a14:	715d                	addi	sp,sp,-80
10006a16:	c686                	sw	ra,76(sp)
10006a18:	c42a                	sw	a0,8(sp)
10006a1a:	d02a                	sw	a0,32(sp)
        // the T in the Box is dropped by the compiler before the destructor is run

        let ptr = self.0;
10006a1c:	410c                	lw	a1,0(a0)
10006a1e:	c62e                	sw	a1,12(sp)
10006a20:	4148                	lw	a0,4(a0)
10006a22:	d22e                	sw	a1,36(sp)
10006a24:	d42a                	sw	a0,40(sp)

        unsafe {
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006a26:	d62e                	sw	a1,44(sp)
10006a28:	d82a                	sw	a0,48(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn size_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::size_of_val(val) }
10006a2a:	414c                	lw	a1,4(a0)
10006a2c:	da2e                	sw	a1,52(sp)
10006a2e:	55d2                	lw	a1,52(sp)
10006a30:	c82e                	sw	a1,16(sp)
10006a32:	dc2e                	sw	a1,56(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn align_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::min_align_of_val(val) }
10006a34:	4508                	lw	a0,8(a0)
10006a36:	de2a                	sw	a0,60(sp)
10006a38:	5572                	lw	a0,60(sp)
10006a3a:	ca2a                	sw	a0,20(sp)
10006a3c:	c0aa                	sw	a0,64(sp)
10006a3e:	a009                	j	10006a40 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
10006a40:	45d2                	lw	a1,20(sp)
10006a42:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10006a44:	fffff097          	auipc	ra,0xfffff
10006a48:	31c080e7          	jalr	796(ra) # 10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006a4c:	a009                	j	10006a4e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
10006a4e:	4542                	lw	a0,16(sp)
10006a50:	45d2                	lw	a1,20(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10006a52:	ce2a                	sw	a0,28(sp)
10006a54:	cc2e                	sw	a1,24(sp)
10006a56:	082c                	addi	a1,sp,24
            if layout.size() != 0 {
10006a58:	c2ae                	sw	a1,68(sp)
10006a5a:	e509                	bnez	a0,10006a64 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
10006a5c:	a009                	j	10006a5e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
                self.1.deallocate(From::from(ptr.cast()), layout);
            }
        }
    }
10006a5e:	40b6                	lw	ra,76(sp)
10006a60:	6161                	addi	sp,sp,80
10006a62:	8082                	ret
10006a64:	45b2                	lw	a1,12(sp)
10006a66:	4522                	lw	a0,8(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10006a68:	0521                	addi	a0,a0,8
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
10006a6a:	c4ae                	sw	a1,72(sp)
10006a6c:	4662                	lw	a2,24(sp)
10006a6e:	46f2                	lw	a3,28(sp)
10006a70:	00000097          	auipc	ra,0x0
10006a74:	91a080e7          	jalr	-1766(ra) # 1000638a <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10006a78:	b7dd                	j	10006a5e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

10006a7a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
10006a7a:	7139                	addi	sp,sp,-64
10006a7c:	de06                	sw	ra,60(sp)
10006a7e:	c02a                	sw	a0,0(sp)
10006a80:	cc2a                	sw	a0,24(sp)
        let ptr = self.0;
10006a82:	4108                	lw	a0,0(a0)
10006a84:	c22a                	sw	a0,4(sp)
10006a86:	ce2a                	sw	a0,28(sp)
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006a88:	d02a                	sw	a0,32(sp)
10006a8a:	4521                	li	a0,8
    unsafe { intrinsics::size_of_val(val) }
10006a8c:	d22a                	sw	a0,36(sp)
10006a8e:	5512                	lw	a0,36(sp)
10006a90:	c42a                	sw	a0,8(sp)
10006a92:	d42a                	sw	a0,40(sp)
10006a94:	4511                	li	a0,4
    unsafe { intrinsics::min_align_of_val(val) }
10006a96:	d62a                	sw	a0,44(sp)
10006a98:	5532                	lw	a0,44(sp)
10006a9a:	c62a                	sw	a0,12(sp)
10006a9c:	d82a                	sw	a0,48(sp)
            if ::core::ub_checks::$kind() {
10006a9e:	a009                	j	10006aa0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
10006aa0:	45b2                	lw	a1,12(sp)
10006aa2:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10006aa4:	fffff097          	auipc	ra,0xfffff
10006aa8:	2bc080e7          	jalr	700(ra) # 10005d60 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006aac:	a009                	j	10006aae <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
10006aae:	4522                	lw	a0,8(sp)
10006ab0:	45b2                	lw	a1,12(sp)
10006ab2:	ca2a                	sw	a0,20(sp)
10006ab4:	c82e                	sw	a1,16(sp)
10006ab6:	080c                	addi	a1,sp,16
            if layout.size() != 0 {
10006ab8:	da2e                	sw	a1,52(sp)
10006aba:	e509                	bnez	a0,10006ac4 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
10006abc:	a009                	j	10006abe <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
    }
10006abe:	50f2                	lw	ra,60(sp)
10006ac0:	6121                	addi	sp,sp,64
10006ac2:	8082                	ret
10006ac4:	4592                	lw	a1,4(sp)
10006ac6:	4502                	lw	a0,0(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10006ac8:	0511                	addi	a0,a0,4
10006aca:	dc2e                	sw	a1,56(sp)
10006acc:	4642                	lw	a2,16(sp)
10006ace:	46d2                	lw	a3,20(sp)
10006ad0:	00000097          	auipc	ra,0x0
10006ad4:	8ba080e7          	jalr	-1862(ra) # 1000638a <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10006ad8:	b7dd                	j	10006abe <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

10006ada <<alloc::string::String as core::convert::From<&str>>::from>:
impl From<&str> for String {
    /// Converts a `&str` into a [`String`].
    ///
    /// The result is allocated on the heap.
    #[inline]
    fn from(s: &str) -> String {
10006ada:	7179                	addi	sp,sp,-48
10006adc:	d606                	sw	ra,44(sp)
10006ade:	c42a                	sw	a0,8(sp)
10006ae0:	cc2e                	sw	a1,24(sp)
10006ae2:	ce32                	sw	a2,28(sp)
        unsafe { mem::transmute(self) }
10006ae4:	d22e                	sw	a1,36(sp)
10006ae6:	d432                	sw	a2,40(sp)
10006ae8:	0068                	addi	a0,sp,12
        T::to_vec(s, alloc)
10006aea:	00000097          	auipc	ra,0x0
10006aee:	e8a080e7          	jalr	-374(ra) # 10006974 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10006af2:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10006af4:	4552                	lw	a0,20(sp)
10006af6:	c588                	sw	a0,8(a1)
10006af8:	4542                	lw	a0,16(sp)
10006afa:	c1c8                	sw	a0,4(a1)
10006afc:	4532                	lw	a0,12(sp)
10006afe:	c188                	sw	a0,0(a1)
        s.to_owned()
    }
10006b00:	50b2                	lw	ra,44(sp)
10006b02:	6145                	addi	sp,sp,48
10006b04:	8082                	ret

10006b06 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:

#[stable(feature = "boxed_closure_impls", since = "1.35.0")]
impl<Args: Tuple, F: FnOnce<Args> + ?Sized, A: Allocator> FnOnce<Args> for Box<F, A> {
    type Output = <F as FnOnce<Args>>::Output;

    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006b06:	1141                	addi	sp,sp,-16
10006b08:	c606                	sw	ra,12(sp)
10006b0a:	c02e                	sw	a1,0(sp)
10006b0c:	c42a                	sw	a0,8(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006b0e:	c22a                	sw	a0,4(sp)
10006b10:	4592                	lw	a1,4(sp)
10006b12:	4188                	lw	a0,0(a1)
10006b14:	41cc                	lw	a1,4(a1)
10006b16:	4602                	lw	a2,0(sp)
10006b18:	00000097          	auipc	ra,0x0
10006b1c:	018080e7          	jalr	24(ra) # 10006b30 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10006b20:	0048                	addi	a0,sp,4
10006b22:	00000097          	auipc	ra,0x0
10006b26:	f58080e7          	jalr	-168(ra) # 10006a7a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006b2a:	40b2                	lw	ra,12(sp)
10006b2c:	0141                	addi	sp,sp,16
10006b2e:	8082                	ret

10006b30 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006b30:	1101                	addi	sp,sp,-32
10006b32:	ce06                	sw	ra,28(sp)
10006b34:	c432                	sw	a2,8(sp)
10006b36:	ca2a                	sw	a0,20(sp)
10006b38:	cc2e                	sw	a1,24(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006b3a:	c62a                	sw	a0,12(sp)
10006b3c:	c82e                	sw	a1,16(sp)
10006b3e:	4532                	lw	a0,12(sp)
10006b40:	45c2                	lw	a1,16(sp)
10006b42:	45d0                	lw	a2,12(a1)
10006b44:	45a2                	lw	a1,8(sp)
10006b46:	9602                	jalr	a2
10006b48:	0068                	addi	a0,sp,12
10006b4a:	00000097          	auipc	ra,0x0
10006b4e:	eca080e7          	jalr	-310(ra) # 10006a14 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006b52:	40f2                	lw	ra,28(sp)
10006b54:	6105                	addi	sp,sp,32
10006b56:	8082                	ret

10006b58 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
*/

pub struct FreeRtosAllocator;

unsafe impl GlobalAlloc for FreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
10006b58:	1101                	addi	sp,sp,-32
10006b5a:	ce06                	sw	ra,28(sp)
10006b5c:	c62e                	sw	a1,12(sp)
10006b5e:	c832                	sw	a2,16(sp)
10006b60:	ca2a                	sw	a0,20(sp)
10006b62:	0068                	addi	a0,sp,12
        let res = freertos_rs_pvPortMalloc(layout.size() as u32);
10006b64:	fffff097          	auipc	ra,0xfffff
10006b68:	22a080e7          	jalr	554(ra) # 10005d8e <core::alloc::layout::Layout::size>
10006b6c:	fffff097          	auipc	ra,0xfffff
10006b70:	a90080e7          	jalr	-1392(ra) # 100055fc <freertos_rs_pvPortMalloc>
10006b74:	cc2a                	sw	a0,24(sp)
        return res as *mut u8;
    }
10006b76:	40f2                	lw	ra,28(sp)
10006b78:	6105                	addi	sp,sp,32
10006b7a:	8082                	ret

10006b7c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
10006b7c:	1101                	addi	sp,sp,-32
10006b7e:	ce06                	sw	ra,28(sp)
10006b80:	c42e                	sw	a1,8(sp)
10006b82:	85aa                	mv	a1,a0
10006b84:	4522                	lw	a0,8(sp)
10006b86:	c62e                	sw	a1,12(sp)
10006b88:	c82a                	sw	a0,16(sp)
10006b8a:	ca32                	sw	a2,20(sp)
10006b8c:	cc36                	sw	a3,24(sp)
        freertos_rs_vPortFree(ptr as FreeRtosVoidPtr)
10006b8e:	fffff097          	auipc	ra,0xfffff
10006b92:	a8e080e7          	jalr	-1394(ra) # 1000561c <freertos_rs_vPortFree>
    }
10006b96:	40f2                	lw	ra,28(sp)
10006b98:	6105                	addi	sp,sp,32
10006b9a:	8082                	ret

10006b9c <<&T as core::fmt::Debug>::fmt>:
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
10006b9c:	1141                	addi	sp,sp,-16
10006b9e:	c606                	sw	ra,12(sp)
10006ba0:	862e                	mv	a2,a1
10006ba2:	85aa                	mv	a1,a0
10006ba4:	c22e                	sw	a1,4(sp)
10006ba6:	c432                	sw	a2,8(sp)
10006ba8:	4188                	lw	a0,0(a1)
10006baa:	41cc                	lw	a1,4(a1)
10006bac:	00002097          	auipc	ra,0x2
10006bb0:	a38080e7          	jalr	-1480(ra) # 100085e4 <<str as core::fmt::Debug>::fmt>
10006bb4:	40b2                	lw	ra,12(sp)
10006bb6:	0141                	addi	sp,sp,16
10006bb8:	8082                	ret

10006bba <<&T as core::fmt::Debug>::fmt>:
10006bba:	1141                	addi	sp,sp,-16
10006bbc:	c606                	sw	ra,12(sp)
10006bbe:	c22a                	sw	a0,4(sp)
10006bc0:	c42e                	sw	a1,8(sp)
10006bc2:	4108                	lw	a0,0(a0)
10006bc4:	00000097          	auipc	ra,0x0
10006bc8:	00e080e7          	jalr	14(ra) # 10006bd2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
10006bcc:	40b2                	lw	ra,12(sp)
10006bce:	0141                	addi	sp,sp,16
10006bd0:	8082                	ret

10006bd2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10006bd2:	1101                	addi	sp,sp,-32
10006bd4:	ce06                	sw	ra,28(sp)
10006bd6:	c42e                	sw	a1,8(sp)
10006bd8:	c62a                	sw	a0,12(sp)
10006bda:	ca2a                	sw	a0,20(sp)
10006bdc:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10006bde:	0145c503          	lbu	a0,20(a1)
10006be2:	8941                	andi	a0,a0,16
10006be4:	e909                	bnez	a0,10006bf6 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10006be6:	a009                	j	10006be8 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
10006be8:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
10006bea:	01454503          	lbu	a0,20(a0)
10006bee:	02057513          	andi	a0,a0,32
10006bf2:	c919                	beqz	a0,10006c08 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10006bf4:	a01d                	j	10006c1a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10006bf6:	45a2                	lw	a1,8(sp)
10006bf8:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10006bfa:	00002097          	auipc	ra,0x2
10006bfe:	4e6080e7          	jalr	1254(ra) # 100090e0 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10006c02:	00a109a3          	sb	a0,19(sp)
10006c06:	a025                	j	10006c2e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10006c08:	45a2                	lw	a1,8(sp)
10006c0a:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
10006c0c:	00002097          	auipc	ra,0x2
10006c10:	5a0080e7          	jalr	1440(ra) # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006c14:	00a109a3          	sb	a0,19(sp)
10006c18:	a811                	j	10006c2c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10006c1a:	45a2                	lw	a1,8(sp)
10006c1c:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10006c1e:	00002097          	auipc	ra,0x2
10006c22:	528080e7          	jalr	1320(ra) # 10009146 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10006c26:	00a109a3          	sb	a0,19(sp)
10006c2a:	a009                	j	10006c2c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10006c2c:	a009                	j	10006c2e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
10006c2e:	01314503          	lbu	a0,19(sp)
10006c32:	40f2                	lw	ra,28(sp)
10006c34:	6105                	addi	sp,sp,32
10006c36:	8082                	ret

10006c38 <core::fmt::Write::write_fmt>:
10006c38:	1141                	addi	sp,sp,-16
10006c3a:	c606                	sw	ra,12(sp)
10006c3c:	c422                	sw	s0,8(sp)
10006c3e:	0800                	addi	s0,sp,16
10006c40:	862e                	mv	a2,a1
10006c42:	1000b5b7          	lui	a1,0x1000b
10006c46:	3dc58593          	addi	a1,a1,988 # 1000b3dc <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10006c4a:	40b2                	lw	ra,12(sp)
10006c4c:	4422                	lw	s0,8(sp)
10006c4e:	0141                	addi	sp,sp,16
10006c50:	00001317          	auipc	t1,0x1
10006c54:	0a430067          	jr	164(t1) # 10007cf4 <core::fmt::write>

10006c58 <core::ptr::drop_in_place<alloc::string::String>>:
10006c58:	1141                	addi	sp,sp,-16
10006c5a:	c606                	sw	ra,12(sp)
10006c5c:	c422                	sw	s0,8(sp)
10006c5e:	0800                	addi	s0,sp,16
10006c60:	410c                	lw	a1,0(a0)
10006c62:	c991                	beqz	a1,10006c76 <core::ptr::drop_in_place<alloc::string::String>+0x1e>
10006c64:	4148                	lw	a0,4(a0)
10006c66:	4605                	li	a2,1
10006c68:	40b2                	lw	ra,12(sp)
10006c6a:	4422                	lw	s0,8(sp)
10006c6c:	0141                	addi	sp,sp,16
10006c6e:	ffffb317          	auipc	t1,0xffffb
10006c72:	8ac30067          	jr	-1876(t1) # 1000151a <__rust_dealloc>
10006c76:	40b2                	lw	ra,12(sp)
10006c78:	4422                	lw	s0,8(sp)
10006c7a:	0141                	addi	sp,sp,16
10006c7c:	8082                	ret

10006c7e <<core::fmt::Error as core::fmt::Debug>::fmt>:
10006c7e:	1141                	addi	sp,sp,-16
10006c80:	c606                	sw	ra,12(sp)
10006c82:	c422                	sw	s0,8(sp)
10006c84:	0800                	addi	s0,sp,16
10006c86:	1000b6b7          	lui	a3,0x1000b
10006c8a:	3d468693          	addi	a3,a3,980 # 1000b3d4 <.Lanon.b44582d197ea574d8712d3415ff70331.1>
10006c8e:	4615                	li	a2,5
10006c90:	852e                	mv	a0,a1
10006c92:	85b6                	mv	a1,a3
10006c94:	40b2                	lw	ra,12(sp)
10006c96:	4422                	lw	s0,8(sp)
10006c98:	0141                	addi	sp,sp,16
10006c9a:	00001317          	auipc	t1,0x1
10006c9e:	61a30067          	jr	1562(t1) # 100082b4 <core::fmt::Formatter::write_str>

10006ca2 <alloc::raw_vec::capacity_overflow>:
10006ca2:	1101                	addi	sp,sp,-32
10006ca4:	ce06                	sw	ra,28(sp)
10006ca6:	cc22                	sw	s0,24(sp)
10006ca8:	1000                	addi	s0,sp,32
10006caa:	85aa                	mv	a1,a0
10006cac:	1000b537          	lui	a0,0x1000b
10006cb0:	40850513          	addi	a0,a0,1032 # 1000b408 <.Lanon.b44582d197ea574d8712d3415ff70331.8>
10006cb4:	4605                	li	a2,1
10006cb6:	fe042823          	sw	zero,-16(s0)
10006cba:	4691                	li	a3,4
10006cbc:	fea42023          	sw	a0,-32(s0)
10006cc0:	fec42223          	sw	a2,-28(s0)
10006cc4:	fed42423          	sw	a3,-24(s0)
10006cc8:	fe042623          	sw	zero,-20(s0)
10006ccc:	fe040513          	addi	a0,s0,-32
10006cd0:	00001097          	auipc	ra,0x1
10006cd4:	a1e080e7          	jalr	-1506(ra) # 100076ee <core::panicking::panic_fmt>

10006cd8 <alloc::raw_vec::RawVec<T,A>::grow_one>:
10006cd8:	7179                	addi	sp,sp,-48
10006cda:	d606                	sw	ra,44(sp)
10006cdc:	d422                	sw	s0,40(sp)
10006cde:	d226                	sw	s1,36(sp)
10006ce0:	d04a                	sw	s2,32(sp)
10006ce2:	ce4e                	sw	s3,28(sp)
10006ce4:	1800                	addi	s0,sp,48
10006ce6:	89aa                	mv	s3,a0
10006ce8:	4108                	lw	a0,0(a0)
10006cea:	00151493          	slli	s1,a0,0x1
10006cee:	4621                	li	a2,8
10006cf0:	892e                	mv	s2,a1
10006cf2:	00966363          	bltu	a2,s1,10006cf8 <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
10006cf6:	44a1                	li	s1,8
10006cf8:	0404c663          	bltz	s1,10006d44 <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
10006cfc:	c901                	beqz	a0,10006d0c <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
10006cfe:	0049a583          	lw	a1,4(s3)
10006d02:	feb42023          	sw	a1,-32(s0)
10006d06:	fea42423          	sw	a0,-24(s0)
10006d0a:	4505                	li	a0,1
10006d0c:	fea42223          	sw	a0,-28(s0)
10006d10:	fd440513          	addi	a0,s0,-44
10006d14:	4585                	li	a1,1
10006d16:	fe040693          	addi	a3,s0,-32
10006d1a:	8626                	mv	a2,s1
10006d1c:	00000097          	auipc	ra,0x0
10006d20:	0ee080e7          	jalr	238(ra) # 10006e0a <alloc::raw_vec::finish_grow>
10006d24:	fd442503          	lw	a0,-44(s0)
10006d28:	e505                	bnez	a0,10006d50 <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
10006d2a:	fd842503          	lw	a0,-40(s0)
10006d2e:	0099a023          	sw	s1,0(s3)
10006d32:	00a9a223          	sw	a0,4(s3)
10006d36:	50b2                	lw	ra,44(sp)
10006d38:	5422                	lw	s0,40(sp)
10006d3a:	5492                	lw	s1,36(sp)
10006d3c:	5902                	lw	s2,32(sp)
10006d3e:	49f2                	lw	s3,28(sp)
10006d40:	6145                	addi	sp,sp,48
10006d42:	8082                	ret
10006d44:	4501                	li	a0,0
10006d46:	864a                	mv	a2,s2
10006d48:	00000097          	auipc	ra,0x0
10006d4c:	140080e7          	jalr	320(ra) # 10006e88 <alloc::raw_vec::handle_error>
10006d50:	fd842503          	lw	a0,-40(s0)
10006d54:	fdc42583          	lw	a1,-36(s0)
10006d58:	864a                	mv	a2,s2
10006d5a:	00000097          	auipc	ra,0x0
10006d5e:	12e080e7          	jalr	302(ra) # 10006e88 <alloc::raw_vec::handle_error>

10006d62 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
10006d62:	7179                	addi	sp,sp,-48
10006d64:	d606                	sw	ra,44(sp)
10006d66:	d422                	sw	s0,40(sp)
10006d68:	d226                	sw	s1,36(sp)
10006d6a:	d04a                	sw	s2,32(sp)
10006d6c:	1800                	addi	s0,sp,48
10006d6e:	00c584b3          	add	s1,a1,a2
10006d72:	06b4e763          	bltu	s1,a1,10006de0 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10006d76:	892a                	mv	s2,a0
10006d78:	4108                	lw	a0,0(a0)
10006d7a:	00151593          	slli	a1,a0,0x1
10006d7e:	0495fa63          	bgeu	a1,s1,10006dd2 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
10006d82:	45a1                	li	a1,8
10006d84:	0495fb63          	bgeu	a1,s1,10006dda <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
10006d88:	0404cc63          	bltz	s1,10006de0 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10006d8c:	c901                	beqz	a0,10006d9c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
10006d8e:	00492583          	lw	a1,4(s2)
10006d92:	feb42223          	sw	a1,-28(s0)
10006d96:	fea42623          	sw	a0,-20(s0)
10006d9a:	4505                	li	a0,1
10006d9c:	fea42423          	sw	a0,-24(s0)
10006da0:	fd840513          	addi	a0,s0,-40
10006da4:	4585                	li	a1,1
10006da6:	fe440693          	addi	a3,s0,-28
10006daa:	8626                	mv	a2,s1
10006dac:	00000097          	auipc	ra,0x0
10006db0:	05e080e7          	jalr	94(ra) # 10006e0a <alloc::raw_vec::finish_grow>
10006db4:	fd842503          	lw	a0,-40(s0)
10006db8:	ed0d                	bnez	a0,10006df2 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
10006dba:	fdc42503          	lw	a0,-36(s0)
10006dbe:	00992023          	sw	s1,0(s2)
10006dc2:	00a92223          	sw	a0,4(s2)
10006dc6:	50b2                	lw	ra,44(sp)
10006dc8:	5422                	lw	s0,40(sp)
10006dca:	5492                	lw	s1,36(sp)
10006dcc:	5902                	lw	s2,32(sp)
10006dce:	6145                	addi	sp,sp,48
10006dd0:	8082                	ret
10006dd2:	84ae                	mv	s1,a1
10006dd4:	45a1                	li	a1,8
10006dd6:	fa95e9e3          	bltu	a1,s1,10006d88 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
10006dda:	44a1                	li	s1,8
10006ddc:	fa04d8e3          	bgez	s1,10006d8c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
10006de0:	4501                	li	a0,0
10006de2:	1000b637          	lui	a2,0x1000b
10006de6:	42c60613          	addi	a2,a2,1068 # 1000b42c <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10006dea:	00000097          	auipc	ra,0x0
10006dee:	09e080e7          	jalr	158(ra) # 10006e88 <alloc::raw_vec::handle_error>
10006df2:	fdc42503          	lw	a0,-36(s0)
10006df6:	fe042583          	lw	a1,-32(s0)
10006dfa:	1000b637          	lui	a2,0x1000b
10006dfe:	42c60613          	addi	a2,a2,1068 # 1000b42c <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10006e02:	00000097          	auipc	ra,0x0
10006e06:	086080e7          	jalr	134(ra) # 10006e88 <alloc::raw_vec::handle_error>

10006e0a <alloc::raw_vec::finish_grow>:
10006e0a:	1101                	addi	sp,sp,-32
10006e0c:	ce06                	sw	ra,28(sp)
10006e0e:	cc22                	sw	s0,24(sp)
10006e10:	ca26                	sw	s1,20(sp)
10006e12:	c84a                	sw	s2,16(sp)
10006e14:	c64e                	sw	s3,12(sp)
10006e16:	1000                	addi	s0,sp,32
10006e18:	892a                	mv	s2,a0
10006e1a:	04064763          	bltz	a2,10006e68 <alloc::raw_vec::finish_grow+0x5e>
10006e1e:	84b2                	mv	s1,a2
10006e20:	89ae                	mv	s3,a1
10006e22:	42c8                	lw	a0,4(a3)
10006e24:	c10d                	beqz	a0,10006e46 <alloc::raw_vec::finish_grow+0x3c>
10006e26:	468c                	lw	a1,8(a3)
10006e28:	cd99                	beqz	a1,10006e46 <alloc::raw_vec::finish_grow+0x3c>
10006e2a:	4288                	lw	a0,0(a3)
10006e2c:	864e                	mv	a2,s3
10006e2e:	86a6                	mv	a3,s1
10006e30:	ffffa097          	auipc	ra,0xffffa
10006e34:	726080e7          	jalr	1830(ra) # 10001556 <__rust_realloc>
10006e38:	c11d                	beqz	a0,10006e5e <alloc::raw_vec::finish_grow+0x54>
10006e3a:	4581                	li	a1,0
10006e3c:	00a92223          	sw	a0,4(s2)
10006e40:	00992423          	sw	s1,8(s2)
10006e44:	a02d                	j	10006e6e <alloc::raw_vec::finish_grow+0x64>
10006e46:	cc8d                	beqz	s1,10006e80 <alloc::raw_vec::finish_grow+0x76>
10006e48:	1000d537          	lui	a0,0x1000d
10006e4c:	04954003          	lbu	zero,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
10006e50:	8526                	mv	a0,s1
10006e52:	85ce                	mv	a1,s3
10006e54:	ffffa097          	auipc	ra,0xffffa
10006e58:	69a080e7          	jalr	1690(ra) # 100014ee <__rust_alloc>
10006e5c:	fd79                	bnez	a0,10006e3a <alloc::raw_vec::finish_grow+0x30>
10006e5e:	01392223          	sw	s3,4(s2)
10006e62:	00992423          	sw	s1,8(s2)
10006e66:	a019                	j	10006e6c <alloc::raw_vec::finish_grow+0x62>
10006e68:	00092223          	sw	zero,4(s2)
10006e6c:	4585                	li	a1,1
10006e6e:	00b92023          	sw	a1,0(s2)
10006e72:	40f2                	lw	ra,28(sp)
10006e74:	4462                	lw	s0,24(sp)
10006e76:	44d2                	lw	s1,20(sp)
10006e78:	4942                	lw	s2,16(sp)
10006e7a:	49b2                	lw	s3,12(sp)
10006e7c:	6105                	addi	sp,sp,32
10006e7e:	8082                	ret
10006e80:	854e                	mv	a0,s3
10006e82:	fa099ce3          	bnez	s3,10006e3a <alloc::raw_vec::finish_grow+0x30>
10006e86:	bfe1                	j	10006e5e <alloc::raw_vec::finish_grow+0x54>

10006e88 <alloc::raw_vec::handle_error>:
10006e88:	1141                	addi	sp,sp,-16
10006e8a:	c606                	sw	ra,12(sp)
10006e8c:	c422                	sw	s0,8(sp)
10006e8e:	0800                	addi	s0,sp,16
10006e90:	e511                	bnez	a0,10006e9c <alloc::raw_vec::handle_error+0x14>
10006e92:	8532                	mv	a0,a2
10006e94:	00000097          	auipc	ra,0x0
10006e98:	e0e080e7          	jalr	-498(ra) # 10006ca2 <alloc::raw_vec::capacity_overflow>
10006e9c:	00000097          	auipc	ra,0x0
10006ea0:	008080e7          	jalr	8(ra) # 10006ea4 <alloc::alloc::handle_alloc_error>

10006ea4 <alloc::alloc::handle_alloc_error>:
10006ea4:	1141                	addi	sp,sp,-16
10006ea6:	c606                	sw	ra,12(sp)
10006ea8:	c422                	sw	s0,8(sp)
10006eaa:	0800                	addi	s0,sp,16
10006eac:	862a                	mv	a2,a0
10006eae:	852e                	mv	a0,a1
10006eb0:	85b2                	mv	a1,a2
10006eb2:	ffffb097          	auipc	ra,0xffffb
10006eb6:	6d2080e7          	jalr	1746(ra) # 10002584 <__rust_alloc_error_handler>

10006eba <__rdl_oom>:
10006eba:	7179                	addi	sp,sp,-48
10006ebc:	d606                	sw	ra,44(sp)
10006ebe:	d422                	sw	s0,40(sp)
10006ec0:	1800                	addi	s0,sp,48
10006ec2:	1000d5b7          	lui	a1,0x1000d
10006ec6:	0485c583          	lbu	a1,72(a1) # 1000d048 <__rust_alloc_error_handler_should_panic>
10006eca:	fca42a23          	sw	a0,-44(s0)
10006ece:	fd440513          	addi	a0,s0,-44
10006ed2:	e5b1                	bnez	a1,10006f1e <__rdl_oom+0x64>
10006ed4:	100095b7          	lui	a1,0x10009
10006ed8:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006edc:	1000b637          	lui	a2,0x1000b
10006ee0:	47860613          	addi	a2,a2,1144 # 1000b478 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006ee4:	4689                	li	a3,2
10006ee6:	fe042423          	sw	zero,-24(s0)
10006eea:	ff040713          	addi	a4,s0,-16
10006eee:	fea42823          	sw	a0,-16(s0)
10006ef2:	feb42a23          	sw	a1,-12(s0)
10006ef6:	4505                	li	a0,1
10006ef8:	fcc42c23          	sw	a2,-40(s0)
10006efc:	fcd42e23          	sw	a3,-36(s0)
10006f00:	fee42023          	sw	a4,-32(s0)
10006f04:	fea42223          	sw	a0,-28(s0)
10006f08:	1000b637          	lui	a2,0x1000b
10006f0c:	48860613          	addi	a2,a2,1160 # 1000b488 <.Lanon.b44582d197ea574d8712d3415ff70331.18>
10006f10:	fd840513          	addi	a0,s0,-40
10006f14:	4581                	li	a1,0
10006f16:	00000097          	auipc	ra,0x0
10006f1a:	7fa080e7          	jalr	2042(ra) # 10007710 <core::panicking::panic_nounwind_fmt>
10006f1e:	100095b7          	lui	a1,0x10009
10006f22:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006f26:	1000b637          	lui	a2,0x1000b
10006f2a:	47860613          	addi	a2,a2,1144 # 1000b478 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006f2e:	4689                	li	a3,2
10006f30:	fe042423          	sw	zero,-24(s0)
10006f34:	ff040713          	addi	a4,s0,-16
10006f38:	fea42823          	sw	a0,-16(s0)
10006f3c:	feb42a23          	sw	a1,-12(s0)
10006f40:	4505                	li	a0,1
10006f42:	fcc42c23          	sw	a2,-40(s0)
10006f46:	fcd42e23          	sw	a3,-36(s0)
10006f4a:	fee42023          	sw	a4,-32(s0)
10006f4e:	fea42223          	sw	a0,-28(s0)
10006f52:	1000b5b7          	lui	a1,0x1000b
10006f56:	49858593          	addi	a1,a1,1176 # 1000b498 <.Lanon.b44582d197ea574d8712d3415ff70331.19>
10006f5a:	fd840513          	addi	a0,s0,-40
10006f5e:	00000097          	auipc	ra,0x0
10006f62:	790080e7          	jalr	1936(ra) # 100076ee <core::panicking::panic_fmt>

10006f66 <alloc::fmt::format::format_inner>:
10006f66:	7179                	addi	sp,sp,-48
10006f68:	d606                	sw	ra,44(sp)
10006f6a:	d422                	sw	s0,40(sp)
10006f6c:	d226                	sw	s1,36(sp)
10006f6e:	d04a                	sw	s2,32(sp)
10006f70:	ce4e                	sw	s3,28(sp)
10006f72:	cc52                	sw	s4,24(sp)
10006f74:	1800                	addi	s0,sp,48
10006f76:	89ae                	mv	s3,a1
10006f78:	41cc                	lw	a1,4(a1)
10006f7a:	892a                	mv	s2,a0
10006f7c:	c585                	beqz	a1,10006fa4 <alloc::fmt::format::format_inner+0x3e>
10006f7e:	4481                	li	s1,0
10006f80:	0009a503          	lw	a0,0(s3)
10006f84:	00450613          	addi	a2,a0,4
10006f88:	4214                	lw	a3,0(a2)
10006f8a:	15fd                	addi	a1,a1,-1
10006f8c:	94b6                	add	s1,s1,a3
10006f8e:	0621                	addi	a2,a2,8
10006f90:	fde5                	bnez	a1,10006f88 <alloc::fmt::format::format_inner+0x22>
10006f92:	00c9a583          	lw	a1,12(s3)
10006f96:	c195                	beqz	a1,10006fba <alloc::fmt::format::format_inner+0x54>
10006f98:	45bd                	li	a1,15
10006f9a:	0095e963          	bltu	a1,s1,10006fac <alloc::fmt::format::format_inner+0x46>
10006f9e:	4148                	lw	a0,4(a0)
10006fa0:	cd0d                	beqz	a0,10006fda <alloc::fmt::format::format_inner+0x74>
10006fa2:	a029                	j	10006fac <alloc::fmt::format::format_inner+0x46>
10006fa4:	00c9a503          	lw	a0,12(s3)
10006fa8:	c90d                	beqz	a0,10006fda <alloc::fmt::format::format_inner+0x74>
10006faa:	4481                	li	s1,0
10006fac:	00902533          	sgtz	a0,s1
10006fb0:	40a00533          	neg	a0,a0
10006fb4:	8d65                	and	a0,a0,s1
10006fb6:	00151493          	slli	s1,a0,0x1
10006fba:	0804cc63          	bltz	s1,10007052 <alloc::fmt::format::format_inner+0xec>
10006fbe:	cc99                	beqz	s1,10006fdc <alloc::fmt::format::format_inner+0x76>
10006fc0:	1000d537          	lui	a0,0x1000d
10006fc4:	04954003          	lbu	zero,73(a0) # 1000d049 <__rust_no_alloc_shim_is_unstable>
10006fc8:	4585                	li	a1,1
10006fca:	4a05                	li	s4,1
10006fcc:	8526                	mv	a0,s1
10006fce:	ffffa097          	auipc	ra,0xffffa
10006fd2:	520080e7          	jalr	1312(ra) # 100014ee <__rust_alloc>
10006fd6:	e501                	bnez	a0,10006fde <alloc::fmt::format::format_inner+0x78>
10006fd8:	a8b5                	j	10007054 <alloc::fmt::format::format_inner+0xee>
10006fda:	4481                	li	s1,0
10006fdc:	4505                	li	a0,1
10006fde:	fc942c23          	sw	s1,-40(s0)
10006fe2:	fca42e23          	sw	a0,-36(s0)
10006fe6:	fe042023          	sw	zero,-32(s0)
10006fea:	1000b5b7          	lui	a1,0x1000b
10006fee:	3dc58593          	addi	a1,a1,988 # 1000b3dc <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10006ff2:	fd840513          	addi	a0,s0,-40
10006ff6:	864e                	mv	a2,s3
10006ff8:	00001097          	auipc	ra,0x1
10006ffc:	cfc080e7          	jalr	-772(ra) # 10007cf4 <core::fmt::write>
10007000:	e50d                	bnez	a0,1000702a <alloc::fmt::format::format_inner+0xc4>
10007002:	fd842503          	lw	a0,-40(s0)
10007006:	fdc42583          	lw	a1,-36(s0)
1000700a:	fe042603          	lw	a2,-32(s0)
1000700e:	00a92023          	sw	a0,0(s2)
10007012:	00b92223          	sw	a1,4(s2)
10007016:	00c92423          	sw	a2,8(s2)
1000701a:	50b2                	lw	ra,44(sp)
1000701c:	5422                	lw	s0,40(sp)
1000701e:	5492                	lw	s1,36(sp)
10007020:	5902                	lw	s2,32(sp)
10007022:	49f2                	lw	s3,28(sp)
10007024:	4a62                	lw	s4,24(sp)
10007026:	6145                	addi	sp,sp,48
10007028:	8082                	ret
1000702a:	1000b537          	lui	a0,0x1000b
1000702e:	4e450513          	addi	a0,a0,1252 # 1000b4e4 <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10007032:	1000b6b7          	lui	a3,0x1000b
10007036:	4d468693          	addi	a3,a3,1236 # 1000b4d4 <.Lanon.b44582d197ea574d8712d3415ff70331.40>
1000703a:	1000b737          	lui	a4,0x1000b
1000703e:	55470713          	addi	a4,a4,1364 # 1000b554 <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10007042:	05600593          	li	a1,86
10007046:	fe740613          	addi	a2,s0,-25
1000704a:	00001097          	auipc	ra,0x1
1000704e:	822080e7          	jalr	-2014(ra) # 1000786c <core::result::unwrap_failed>
10007052:	4a01                	li	s4,0
10007054:	1000b637          	lui	a2,0x1000b
10007058:	4c460613          	addi	a2,a2,1220 # 1000b4c4 <.Lanon.b44582d197ea574d8712d3415ff70331.25>
1000705c:	8552                	mv	a0,s4
1000705e:	85a6                	mv	a1,s1
10007060:	00000097          	auipc	ra,0x0
10007064:	e28080e7          	jalr	-472(ra) # 10006e88 <alloc::raw_vec::handle_error>

10007068 <<alloc::string::String as core::fmt::Write>::write_str>:
10007068:	1101                	addi	sp,sp,-32
1000706a:	ce06                	sw	ra,28(sp)
1000706c:	cc22                	sw	s0,24(sp)
1000706e:	ca26                	sw	s1,20(sp)
10007070:	c84a                	sw	s2,16(sp)
10007072:	c64e                	sw	s3,12(sp)
10007074:	c452                	sw	s4,8(sp)
10007076:	1000                	addi	s0,sp,32
10007078:	8932                	mv	s2,a2
1000707a:	84aa                	mv	s1,a0
1000707c:	4108                	lw	a0,0(a0)
1000707e:	0084a983          	lw	s3,8(s1)
10007082:	41350533          	sub	a0,a0,s3
10007086:	02c56563          	bltu	a0,a2,100070b0 <<alloc::string::String as core::fmt::Write>::write_str+0x48>
1000708a:	40c8                	lw	a0,4(s1)
1000708c:	954e                	add	a0,a0,s3
1000708e:	864a                	mv	a2,s2
10007090:	00002097          	auipc	ra,0x2
10007094:	75c080e7          	jalr	1884(ra) # 100097ec <memcpy>
10007098:	994e                	add	s2,s2,s3
1000709a:	0124a423          	sw	s2,8(s1)
1000709e:	4501                	li	a0,0
100070a0:	40f2                	lw	ra,28(sp)
100070a2:	4462                	lw	s0,24(sp)
100070a4:	44d2                	lw	s1,20(sp)
100070a6:	4942                	lw	s2,16(sp)
100070a8:	49b2                	lw	s3,12(sp)
100070aa:	4a22                	lw	s4,8(sp)
100070ac:	6105                	addi	sp,sp,32
100070ae:	8082                	ret
100070b0:	8526                	mv	a0,s1
100070b2:	8a2e                	mv	s4,a1
100070b4:	85ce                	mv	a1,s3
100070b6:	864a                	mv	a2,s2
100070b8:	00000097          	auipc	ra,0x0
100070bc:	caa080e7          	jalr	-854(ra) # 10006d62 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
100070c0:	85d2                	mv	a1,s4
100070c2:	0084a983          	lw	s3,8(s1)
100070c6:	b7d1                	j	1000708a <<alloc::string::String as core::fmt::Write>::write_str+0x22>

100070c8 <<alloc::string::String as core::fmt::Write>::write_char>:
100070c8:	1101                	addi	sp,sp,-32
100070ca:	ce06                	sw	ra,28(sp)
100070cc:	cc22                	sw	s0,24(sp)
100070ce:	ca26                	sw	s1,20(sp)
100070d0:	c84a                	sw	s2,16(sp)
100070d2:	c64e                	sw	s3,12(sp)
100070d4:	1000                	addi	s0,sp,32
100070d6:	08000613          	li	a2,128
100070da:	89aa                	mv	s3,a0
100070dc:	02c5fb63          	bgeu	a1,a2,10007112 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
100070e0:	0009a503          	lw	a0,0(s3)
100070e4:	0089a483          	lw	s1,8(s3)
100070e8:	00a49e63          	bne	s1,a0,10007104 <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
100070ec:	1000b637          	lui	a2,0x1000b
100070f0:	56460613          	addi	a2,a2,1380 # 1000b564 <.Lanon.b44582d197ea574d8712d3415ff70331.55>
100070f4:	854e                	mv	a0,s3
100070f6:	892e                	mv	s2,a1
100070f8:	85b2                	mv	a1,a2
100070fa:	00000097          	auipc	ra,0x0
100070fe:	bde080e7          	jalr	-1058(ra) # 10006cd8 <alloc::raw_vec::RawVec<T,A>::grow_one>
10007102:	85ca                	mv	a1,s2
10007104:	0049a503          	lw	a0,4(s3)
10007108:	9526                	add	a0,a0,s1
1000710a:	0485                	addi	s1,s1,1
1000710c:	00b50023          	sb	a1,0(a0)
10007110:	a05d                	j	100071b6 <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10007112:	00b5d513          	srli	a0,a1,0xb
10007116:	fe042423          	sw	zero,-24(s0)
1000711a:	e919                	bnez	a0,10007130 <<alloc::string::String as core::fmt::Write>::write_char+0x68>
1000711c:	fe940513          	addi	a0,s0,-23
10007120:	0065d613          	srli	a2,a1,0x6
10007124:	0c066613          	ori	a2,a2,192
10007128:	fec40423          	sb	a2,-24(s0)
1000712c:	4909                	li	s2,2
1000712e:	a8a1                	j	10007186 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10007130:	0105d513          	srli	a0,a1,0x10
10007134:	e115                	bnez	a0,10007158 <<alloc::string::String as core::fmt::Write>::write_char+0x90>
10007136:	fea40513          	addi	a0,s0,-22
1000713a:	00c5d613          	srli	a2,a1,0xc
1000713e:	01459693          	slli	a3,a1,0x14
10007142:	0e066613          	ori	a2,a2,224
10007146:	82e9                	srli	a3,a3,0x1a
10007148:	08068693          	addi	a3,a3,128
1000714c:	fec40423          	sb	a2,-24(s0)
10007150:	fed404a3          	sb	a3,-23(s0)
10007154:	490d                	li	s2,3
10007156:	a805                	j	10007186 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10007158:	feb40513          	addi	a0,s0,-21
1000715c:	0125d613          	srli	a2,a1,0x12
10007160:	00e59693          	slli	a3,a1,0xe
10007164:	01459713          	slli	a4,a1,0x14
10007168:	0f066613          	ori	a2,a2,240
1000716c:	82e9                	srli	a3,a3,0x1a
1000716e:	8369                	srli	a4,a4,0x1a
10007170:	08068693          	addi	a3,a3,128
10007174:	08070713          	addi	a4,a4,128
10007178:	fec40423          	sb	a2,-24(s0)
1000717c:	fed404a3          	sb	a3,-23(s0)
10007180:	fee40523          	sb	a4,-22(s0)
10007184:	4911                	li	s2,4
10007186:	0009a603          	lw	a2,0(s3)
1000718a:	0089a483          	lw	s1,8(s3)
1000718e:	03f5f593          	andi	a1,a1,63
10007192:	08058593          	addi	a1,a1,128
10007196:	8e05                	sub	a2,a2,s1
10007198:	00b50023          	sb	a1,0(a0)
1000719c:	03266763          	bltu	a2,s2,100071ca <<alloc::string::String as core::fmt::Write>::write_char+0x102>
100071a0:	0049a503          	lw	a0,4(s3)
100071a4:	9526                	add	a0,a0,s1
100071a6:	fe840593          	addi	a1,s0,-24
100071aa:	864a                	mv	a2,s2
100071ac:	00002097          	auipc	ra,0x2
100071b0:	640080e7          	jalr	1600(ra) # 100097ec <memcpy>
100071b4:	94ca                	add	s1,s1,s2
100071b6:	0099a423          	sw	s1,8(s3)
100071ba:	4501                	li	a0,0
100071bc:	40f2                	lw	ra,28(sp)
100071be:	4462                	lw	s0,24(sp)
100071c0:	44d2                	lw	s1,20(sp)
100071c2:	4942                	lw	s2,16(sp)
100071c4:	49b2                	lw	s3,12(sp)
100071c6:	6105                	addi	sp,sp,32
100071c8:	8082                	ret
100071ca:	854e                	mv	a0,s3
100071cc:	85a6                	mv	a1,s1
100071ce:	864a                	mv	a2,s2
100071d0:	00000097          	auipc	ra,0x0
100071d4:	b92080e7          	jalr	-1134(ra) # 10006d62 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
100071d8:	0089a483          	lw	s1,8(s3)
100071dc:	b7d1                	j	100071a0 <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

100071de <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
100071de:	7135                	addi	sp,sp,-160
100071e0:	cf06                	sw	ra,156(sp)
100071e2:	cd22                	sw	s0,152(sp)
100071e4:	cb26                	sw	s1,148(sp)
100071e6:	c94a                	sw	s2,144(sp)
100071e8:	c74e                	sw	s3,140(sp)
100071ea:	1100                	addi	s0,sp,160
100071ec:	89ae                	mv	s3,a1
100071ee:	49cc                	lw	a1,20(a1)
100071f0:	0105f613          	andi	a2,a1,16
100071f4:	892a                	mv	s2,a0
100071f6:	ee19                	bnez	a2,10007214 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
100071f8:	0205f513          	andi	a0,a1,32
100071fc:	e921                	bnez	a0,1000724c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
100071fe:	00092503          	lw	a0,0(s2)
10007202:	4585                	li	a1,1
10007204:	4485                	li	s1,1
10007206:	864e                	mv	a2,s3
10007208:	00002097          	auipc	ra,0x2
1000720c:	fc0080e7          	jalr	-64(ra) # 100091c8 <core::fmt::num::imp::<impl u32>::_fmt>
10007210:	c959                	beqz	a0,100072a6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
10007212:	a28d                	j	10007374 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10007214:	4781                	li	a5,0
10007216:	00092503          	lw	a0,0(s2)
1000721a:	feb40593          	addi	a1,s0,-21
1000721e:	4629                	li	a2,10
10007220:	a809                	j	10007232 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10007222:	05768693          	addi	a3,a3,87
10007226:	8111                	srli	a0,a0,0x4
10007228:	00d58023          	sb	a3,0(a1)
1000722c:	0785                	addi	a5,a5,1
1000722e:	15fd                	addi	a1,a1,-1
10007230:	c929                	beqz	a0,10007282 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10007232:	00f57693          	andi	a3,a0,15
10007236:	fec6f6e3          	bgeu	a3,a2,10007222 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
1000723a:	03068693          	addi	a3,a3,48
1000723e:	8111                	srli	a0,a0,0x4
10007240:	00d58023          	sb	a3,0(a1)
10007244:	0785                	addi	a5,a5,1
10007246:	15fd                	addi	a1,a1,-1
10007248:	f56d                	bnez	a0,10007232 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
1000724a:	a825                	j	10007282 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
1000724c:	4781                	li	a5,0
1000724e:	00092503          	lw	a0,0(s2)
10007252:	feb40593          	addi	a1,s0,-21
10007256:	4629                	li	a2,10
10007258:	a809                	j	1000726a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
1000725a:	03768693          	addi	a3,a3,55
1000725e:	8111                	srli	a0,a0,0x4
10007260:	00d58023          	sb	a3,0(a1)
10007264:	0785                	addi	a5,a5,1
10007266:	15fd                	addi	a1,a1,-1
10007268:	cd09                	beqz	a0,10007282 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
1000726a:	00f57693          	andi	a3,a0,15
1000726e:	fec6f6e3          	bgeu	a3,a2,1000725a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
10007272:	03068693          	addi	a3,a3,48
10007276:	8111                	srli	a0,a0,0x4
10007278:	00d58023          	sb	a3,0(a1)
1000727c:	0785                	addi	a5,a5,1
1000727e:	15fd                	addi	a1,a1,-1
10007280:	f56d                	bnez	a0,1000726a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
10007282:	f6c40513          	addi	a0,s0,-148
10007286:	8d1d                	sub	a0,a0,a5
10007288:	08050713          	addi	a4,a0,128
1000728c:	1000b637          	lui	a2,0x1000b
10007290:	72560613          	addi	a2,a2,1829 # 1000b725 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10007294:	4585                	li	a1,1
10007296:	4689                	li	a3,2
10007298:	4485                	li	s1,1
1000729a:	854e                	mv	a0,s3
1000729c:	00001097          	auipc	ra,0x1
100072a0:	c0a080e7          	jalr	-1014(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
100072a4:	e961                	bnez	a0,10007374 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100072a6:	0209a583          	lw	a1,32(s3)
100072aa:	01c9a503          	lw	a0,28(s3)
100072ae:	45d4                	lw	a3,12(a1)
100072b0:	1000b5b7          	lui	a1,0x1000b
100072b4:	63558593          	addi	a1,a1,1589 # 1000b635 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
100072b8:	4609                	li	a2,2
100072ba:	9682                	jalr	a3
100072bc:	c119                	beqz	a0,100072c2 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
100072be:	4485                	li	s1,1
100072c0:	a855                	j	10007374 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100072c2:	0149a503          	lw	a0,20(s3)
100072c6:	01057593          	andi	a1,a0,16
100072ca:	ed89                	bnez	a1,100072e4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
100072cc:	02057513          	andi	a0,a0,32
100072d0:	e531                	bnez	a0,1000731c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
100072d2:	00492503          	lw	a0,4(s2)
100072d6:	4585                	li	a1,1
100072d8:	864e                	mv	a2,s3
100072da:	00002097          	auipc	ra,0x2
100072de:	eee080e7          	jalr	-274(ra) # 100091c8 <core::fmt::num::imp::<impl u32>::_fmt>
100072e2:	a841                	j	10007372 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
100072e4:	4781                	li	a5,0
100072e6:	00492503          	lw	a0,4(s2)
100072ea:	feb40593          	addi	a1,s0,-21
100072ee:	4629                	li	a2,10
100072f0:	a809                	j	10007302 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
100072f2:	05768693          	addi	a3,a3,87
100072f6:	8111                	srli	a0,a0,0x4
100072f8:	00d58023          	sb	a3,0(a1)
100072fc:	0785                	addi	a5,a5,1
100072fe:	15fd                	addi	a1,a1,-1
10007300:	c929                	beqz	a0,10007352 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10007302:	00f57693          	andi	a3,a0,15
10007306:	fec6f6e3          	bgeu	a3,a2,100072f2 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
1000730a:	03068693          	addi	a3,a3,48
1000730e:	8111                	srli	a0,a0,0x4
10007310:	00d58023          	sb	a3,0(a1)
10007314:	0785                	addi	a5,a5,1
10007316:	15fd                	addi	a1,a1,-1
10007318:	f56d                	bnez	a0,10007302 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
1000731a:	a825                	j	10007352 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000731c:	4781                	li	a5,0
1000731e:	00492503          	lw	a0,4(s2)
10007322:	feb40593          	addi	a1,s0,-21
10007326:	4629                	li	a2,10
10007328:	a809                	j	1000733a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
1000732a:	03768693          	addi	a3,a3,55
1000732e:	8111                	srli	a0,a0,0x4
10007330:	00d58023          	sb	a3,0(a1)
10007334:	0785                	addi	a5,a5,1
10007336:	15fd                	addi	a1,a1,-1
10007338:	cd09                	beqz	a0,10007352 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000733a:	00f57693          	andi	a3,a0,15
1000733e:	fec6f6e3          	bgeu	a3,a2,1000732a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
10007342:	03068693          	addi	a3,a3,48
10007346:	8111                	srli	a0,a0,0x4
10007348:	00d58023          	sb	a3,0(a1)
1000734c:	0785                	addi	a5,a5,1
1000734e:	15fd                	addi	a1,a1,-1
10007350:	f56d                	bnez	a0,1000733a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
10007352:	f6c40513          	addi	a0,s0,-148
10007356:	8d1d                	sub	a0,a0,a5
10007358:	08050713          	addi	a4,a0,128
1000735c:	1000b637          	lui	a2,0x1000b
10007360:	72560613          	addi	a2,a2,1829 # 1000b725 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10007364:	4585                	li	a1,1
10007366:	4689                	li	a3,2
10007368:	854e                	mv	a0,s3
1000736a:	00001097          	auipc	ra,0x1
1000736e:	b3c080e7          	jalr	-1220(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
10007372:	84aa                	mv	s1,a0
10007374:	8526                	mv	a0,s1
10007376:	40fa                	lw	ra,156(sp)
10007378:	446a                	lw	s0,152(sp)
1000737a:	44da                	lw	s1,148(sp)
1000737c:	494a                	lw	s2,144(sp)
1000737e:	49ba                	lw	s3,140(sp)
10007380:	610d                	addi	sp,sp,160
10007382:	8082                	ret

10007384 <core::char::methods::<impl char>::escape_debug_ext>:
10007384:	7179                	addi	sp,sp,-48
10007386:	d606                	sw	ra,44(sp)
10007388:	d422                	sw	s0,40(sp)
1000738a:	d226                	sw	s1,36(sp)
1000738c:	d04a                	sw	s2,32(sp)
1000738e:	1800                	addi	s0,sp,48
10007390:	02700693          	li	a3,39
10007394:	02b6e163          	bltu	a3,a1,100073b6 <core::char::methods::<impl char>::escape_debug_ext+0x32>
10007398:	00259693          	slli	a3,a1,0x2
1000739c:	1000b737          	lui	a4,0x1000b
100073a0:	59470713          	addi	a4,a4,1428 # 1000b594 <.LJTI68_0>
100073a4:	96ba                	add	a3,a3,a4
100073a6:	4294                	lw	a3,0(a3)
100073a8:	8682                	jr	a3
100073aa:	658d                	lui	a1,0x3
100073ac:	20000613          	li	a2,512
100073b0:	05c58593          	addi	a1,a1,92 # 305c <.Lline_table_start0+0x50>
100073b4:	acfd                	j	100076b2 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100073b6:	05c00693          	li	a3,92
100073ba:	00d59863          	bne	a1,a3,100073ca <core::char::methods::<impl char>::escape_debug_ext+0x46>
100073be:	6599                	lui	a1,0x6
100073c0:	20000613          	li	a2,512
100073c4:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0x7c7>
100073c8:	a4ed                	j	100076b2 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100073ca:	8a05                	andi	a2,a2,1
100073cc:	18060463          	beqz	a2,10007554 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100073d0:	2ff00613          	li	a2,767
100073d4:	18b67063          	bgeu	a2,a1,10007554 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100073d8:	892a                	mv	s2,a0
100073da:	852e                	mv	a0,a1
100073dc:	84ae                	mv	s1,a1
100073de:	00002097          	auipc	ra,0x2
100073e2:	20a080e7          	jalr	522(ra) # 100095e8 <core::unicode::unicode_data::grapheme_extend::lookup_slow>
100073e6:	85a6                	mv	a1,s1
100073e8:	862a                	mv	a2,a0
100073ea:	854a                	mv	a0,s2
100073ec:	16060463          	beqz	a2,10007554 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100073f0:	0015d313          	srli	t1,a1,0x1
100073f4:	555552b7          	lui	t0,0x55555
100073f8:	333338b7          	lui	a7,0x33333
100073fc:	0f0f1837          	lui	a6,0xf0f1
10007400:	0145d393          	srli	t2,a1,0x14
10007404:	1000a937          	lui	s2,0x1000a
10007408:	5c490913          	addi	s2,s2,1476 # 1000a5c4 <.Lanon.45060a02521daaef3da55bced8ddc615.9+0x50>
1000740c:	00c59e13          	slli	t3,a1,0xc
10007410:	01059e93          	slli	t4,a1,0x10
10007414:	01459f13          	slli	t5,a1,0x14
10007418:	01859f93          	slli	t6,a1,0x18
1000741c:	0065e633          	or	a2,a1,t1
10007420:	89bd                	andi	a1,a1,15
10007422:	93ca                	add	t2,t2,s2
10007424:	01ce5713          	srli	a4,t3,0x1c
10007428:	01ced793          	srli	a5,t4,0x1c
1000742c:	01cf5493          	srli	s1,t5,0x1c
10007430:	01cfd693          	srli	a3,t6,0x1c
10007434:	95ca                	add	a1,a1,s2
10007436:	974a                	add	a4,a4,s2
10007438:	97ca                	add	a5,a5,s2
1000743a:	94ca                	add	s1,s1,s2
1000743c:	9936                	add	s2,s2,a3
1000743e:	00265693          	srli	a3,a2,0x2
10007442:	8e55                	or	a2,a2,a3
10007444:	00465693          	srli	a3,a2,0x4
10007448:	8e55                	or	a2,a2,a3
1000744a:	00865693          	srli	a3,a2,0x8
1000744e:	8e55                	or	a2,a2,a3
10007450:	01010337          	lui	t1,0x1010
10007454:	0003c683          	lbu	a3,0(t2)
10007458:	00074703          	lbu	a4,0(a4)
1000745c:	0007c783          	lbu	a5,0(a5)
10007460:	0004c483          	lbu	s1,0(s1)
10007464:	fc041c23          	sh	zero,-40(s0)
10007468:	fc040d23          	sb	zero,-38(s0)
1000746c:	fcd40da3          	sb	a3,-37(s0)
10007470:	fce40e23          	sb	a4,-36(s0)
10007474:	07d00393          	li	t2,125
10007478:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45455555>
1000747c:	00094683          	lbu	a3,0(s2)
10007480:	0005c583          	lbu	a1,0(a1)
10007484:	fcf40ea3          	sb	a5,-35(s0)
10007488:	fc940f23          	sb	s1,-34(s0)
1000748c:	fcd40fa3          	sb	a3,-33(s0)
10007490:	fe7400a3          	sb	t2,-31(s0)
10007494:	01065693          	srli	a3,a2,0x10
10007498:	8e55                	or	a2,a2,a3
1000749a:	fff64613          	not	a2,a2
1000749e:	00165693          	srli	a3,a2,0x1
100074a2:	8ef9                	and	a3,a3,a4
100074a4:	fd840713          	addi	a4,s0,-40
100074a8:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x23233333>
100074ac:	9a79                	andi	a2,a2,-2
100074ae:	8e15                	sub	a2,a2,a3
100074b0:	00f676b3          	and	a3,a2,a5
100074b4:	8209                	srli	a2,a2,0x2
100074b6:	8e7d                	and	a2,a2,a5
100074b8:	05c00893          	li	a7,92
100074bc:	9636                	add	a2,a2,a3
100074be:	00465693          	srli	a3,a2,0x4
100074c2:	9636                	add	a2,a2,a3
100074c4:	07500693          	li	a3,117
100074c8:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
100074cc:	8e65                	and	a2,a2,s1
100074ce:	07b00493          	li	s1,123
100074d2:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc899d>
100074d6:	02f60633          	mul	a2,a2,a5
100074da:	8269                	srli	a2,a2,0x1a
100074dc:	ffe60793          	addi	a5,a2,-2
100074e0:	963a                	add	a2,a2,a4
100074e2:	973e                	add	a4,a4,a5
100074e4:	01170023          	sb	a7,0(a4)
100074e8:	fed60fa3          	sb	a3,-1(a2)
100074ec:	00960023          	sb	s1,0(a2)
100074f0:	feb40023          	sb	a1,-32(s0)
100074f4:	fd842583          	lw	a1,-40(s0)
100074f8:	fdc42603          	lw	a2,-36(s0)
100074fc:	fe041683          	lh	a3,-32(s0)
10007500:	4729                	li	a4,10
10007502:	c10c                	sw	a1,0(a0)
10007504:	c150                	sw	a2,4(a0)
10007506:	00d51423          	sh	a3,8(a0)
1000750a:	00f50523          	sb	a5,10(a0)
1000750e:	00e505a3          	sb	a4,11(a0)
10007512:	50b2                	lw	ra,44(sp)
10007514:	5422                	lw	s0,40(sp)
10007516:	5492                	lw	s1,36(sp)
10007518:	5902                	lw	s2,32(sp)
1000751a:	6145                	addi	sp,sp,48
1000751c:	8082                	ret
1000751e:	659d                	lui	a1,0x7
10007520:	20000613          	li	a2,512
10007524:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x19c7>
10007528:	a269                	j	100076b2 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000752a:	10067613          	andi	a2,a2,256
1000752e:	c21d                	beqz	a2,10007554 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10007530:	6589                	lui	a1,0x2
10007532:	20000613          	li	a2,512
10007536:	75c58593          	addi	a1,a1,1884 # 275c <.Ldebug_abbrev0+0x9f>
1000753a:	aaa5                	j	100076b2 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000753c:	659d                	lui	a1,0x7
1000753e:	a2b5                	j	100076aa <core::char::methods::<impl char>::escape_debug_ext+0x326>
10007540:	659d                	lui	a1,0x7
10007542:	20000613          	li	a2,512
10007546:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x1fc7>
1000754a:	a2a5                	j	100076b2 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000754c:	0622                	slli	a2,a2,0x8
1000754e:	8261                	srli	a2,a2,0x18
10007550:	14061c63          	bnez	a2,100076a8 <core::char::methods::<impl char>::escape_debug_ext+0x324>
10007554:	892a                	mv	s2,a0
10007556:	84ae                	mv	s1,a1
10007558:	852e                	mv	a0,a1
1000755a:	00002097          	auipc	ra,0x2
1000755e:	9d8080e7          	jalr	-1576(ra) # 10008f32 <core::unicode::printable::is_printable>
10007562:	cd09                	beqz	a0,1000757c <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
10007564:	08000513          	li	a0,128
10007568:	00a90023          	sb	a0,0(s2)
1000756c:	00992223          	sw	s1,4(s2)
10007570:	50b2                	lw	ra,44(sp)
10007572:	5422                	lw	s0,40(sp)
10007574:	5492                	lw	s1,36(sp)
10007576:	5902                	lw	s2,32(sp)
10007578:	6145                	addi	sp,sp,48
1000757a:	8082                	ret
1000757c:	86a6                	mv	a3,s1
1000757e:	0014d313          	srli	t1,s1,0x1
10007582:	555552b7          	lui	t0,0x55555
10007586:	333338b7          	lui	a7,0x33333
1000758a:	0f0f1837          	lui	a6,0xf0f1
1000758e:	0144d393          	srli	t2,s1,0x14
10007592:	1000a7b7          	lui	a5,0x1000a
10007596:	5c478793          	addi	a5,a5,1476 # 1000a5c4 <.Lanon.45060a02521daaef3da55bced8ddc615.9+0x50>
1000759a:	00c49513          	slli	a0,s1,0xc
1000759e:	01049593          	slli	a1,s1,0x10
100075a2:	01449613          	slli	a2,s1,0x14
100075a6:	01849713          	slli	a4,s1,0x18
100075aa:	0064e4b3          	or	s1,s1,t1
100075ae:	8abd                	andi	a3,a3,15
100075b0:	93be                	add	t2,t2,a5
100075b2:	8171                	srli	a0,a0,0x1c
100075b4:	81f1                	srli	a1,a1,0x1c
100075b6:	8271                	srli	a2,a2,0x1c
100075b8:	8371                	srli	a4,a4,0x1c
100075ba:	96be                	add	a3,a3,a5
100075bc:	953e                	add	a0,a0,a5
100075be:	95be                	add	a1,a1,a5
100075c0:	963e                	add	a2,a2,a5
100075c2:	973e                	add	a4,a4,a5
100075c4:	0024d793          	srli	a5,s1,0x2
100075c8:	8cdd                	or	s1,s1,a5
100075ca:	0044d793          	srli	a5,s1,0x4
100075ce:	8cdd                	or	s1,s1,a5
100075d0:	0084d793          	srli	a5,s1,0x8
100075d4:	8fc5                	or	a5,a5,s1
100075d6:	01010337          	lui	t1,0x1010
100075da:	0003c483          	lbu	s1,0(t2)
100075de:	00054503          	lbu	a0,0(a0)
100075e2:	0005c583          	lbu	a1,0(a1)
100075e6:	00064603          	lbu	a2,0(a2)
100075ea:	fe041223          	sh	zero,-28(s0)
100075ee:	fe040323          	sb	zero,-26(s0)
100075f2:	fe9403a3          	sb	s1,-25(s0)
100075f6:	fea40423          	sb	a0,-24(s0)
100075fa:	07d00513          	li	a0,125
100075fe:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45455555>
10007602:	00074703          	lbu	a4,0(a4)
10007606:	0006c683          	lbu	a3,0(a3)
1000760a:	feb404a3          	sb	a1,-23(s0)
1000760e:	fec40523          	sb	a2,-22(s0)
10007612:	fee405a3          	sb	a4,-21(s0)
10007616:	fea406a3          	sb	a0,-19(s0)
1000761a:	0107d513          	srli	a0,a5,0x10
1000761e:	8d5d                	or	a0,a0,a5
10007620:	fff54513          	not	a0,a0
10007624:	00155593          	srli	a1,a0,0x1
10007628:	8de5                	and	a1,a1,s1
1000762a:	fe440613          	addi	a2,s0,-28
1000762e:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x23233333>
10007632:	9979                	andi	a0,a0,-2
10007634:	8d0d                	sub	a0,a0,a1
10007636:	00e575b3          	and	a1,a0,a4
1000763a:	8109                	srli	a0,a0,0x2
1000763c:	8d79                	and	a0,a0,a4
1000763e:	05c00713          	li	a4,92
10007642:	952e                	add	a0,a0,a1
10007644:	00455593          	srli	a1,a0,0x4
10007648:	952e                	add	a0,a0,a1
1000764a:	07500593          	li	a1,117
1000764e:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a97ab>
10007652:	8d7d                	and	a0,a0,a5
10007654:	07b00793          	li	a5,123
10007658:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc899d>
1000765c:	02950533          	mul	a0,a0,s1
10007660:	8169                	srli	a0,a0,0x1a
10007662:	ffe50493          	addi	s1,a0,-2
10007666:	9532                	add	a0,a0,a2
10007668:	9626                	add	a2,a2,s1
1000766a:	00e60023          	sb	a4,0(a2)
1000766e:	feb50fa3          	sb	a1,-1(a0)
10007672:	00f50023          	sb	a5,0(a0)
10007676:	fed40623          	sb	a3,-20(s0)
1000767a:	fe442503          	lw	a0,-28(s0)
1000767e:	fe842583          	lw	a1,-24(s0)
10007682:	fec41603          	lh	a2,-20(s0)
10007686:	46a9                	li	a3,10
10007688:	00a92023          	sw	a0,0(s2)
1000768c:	00b92223          	sw	a1,4(s2)
10007690:	00c91423          	sh	a2,8(s2)
10007694:	00990523          	sb	s1,10(s2)
10007698:	00d905a3          	sb	a3,11(s2)
1000769c:	50b2                	lw	ra,44(sp)
1000769e:	5422                	lw	s0,40(sp)
100076a0:	5492                	lw	s1,36(sp)
100076a2:	5902                	lw	s2,32(sp)
100076a4:	6145                	addi	sp,sp,48
100076a6:	8082                	ret
100076a8:	6589                	lui	a1,0x2
100076aa:	20000613          	li	a2,512
100076ae:	25c58593          	addi	a1,a1,604 # 225c <.Lline_table_start0+0x18a>
100076b2:	c10c                	sw	a1,0(a0)
100076b4:	00051223          	sh	zero,4(a0)
100076b8:	00051323          	sh	zero,6(a0)
100076bc:	00051423          	sh	zero,8(a0)
100076c0:	00c51523          	sh	a2,10(a0)
100076c4:	50b2                	lw	ra,44(sp)
100076c6:	5422                	lw	s0,40(sp)
100076c8:	5492                	lw	s1,36(sp)
100076ca:	5902                	lw	s2,32(sp)
100076cc:	6145                	addi	sp,sp,48
100076ce:	8082                	ret

100076d0 <core::option::unwrap_failed>:
100076d0:	1141                	addi	sp,sp,-16
100076d2:	c606                	sw	ra,12(sp)
100076d4:	c422                	sw	s0,8(sp)
100076d6:	0800                	addi	s0,sp,16
100076d8:	862a                	mv	a2,a0
100076da:	1000b537          	lui	a0,0x1000b
100076de:	63f50513          	addi	a0,a0,1599 # 1000b63f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
100076e2:	02b00593          	li	a1,43
100076e6:	00000097          	auipc	ra,0x0
100076ea:	07a080e7          	jalr	122(ra) # 10007760 <core::panicking::panic>

100076ee <core::panicking::panic_fmt>:
100076ee:	1101                	addi	sp,sp,-32
100076f0:	ce06                	sw	ra,28(sp)
100076f2:	cc22                	sw	s0,24(sp)
100076f4:	1000                	addi	s0,sp,32
100076f6:	4605                	li	a2,1
100076f8:	fea42623          	sw	a0,-20(s0)
100076fc:	feb42823          	sw	a1,-16(s0)
10007700:	fec41a23          	sh	a2,-12(s0)
10007704:	fec40513          	addi	a0,s0,-20
10007708:	ffffa097          	auipc	ra,0xffffa
1000770c:	dd0080e7          	jalr	-560(ra) # 100014d8 <rust_begin_unwind>

10007710 <core::panicking::panic_nounwind_fmt>:
10007710:	7179                	addi	sp,sp,-48
10007712:	d606                	sw	ra,44(sp)
10007714:	d422                	sw	s0,40(sp)
10007716:	1800                	addi	s0,sp,48
10007718:	01052803          	lw	a6,16(a0)
1000771c:	01452883          	lw	a7,20(a0)
10007720:	411c                	lw	a5,0(a0)
10007722:	4154                	lw	a3,4(a0)
10007724:	4518                	lw	a4,8(a0)
10007726:	4548                	lw	a0,12(a0)
10007728:	ff042223          	sw	a6,-28(s0)
1000772c:	ff142423          	sw	a7,-24(s0)
10007730:	fd440813          	addi	a6,s0,-44
10007734:	fcf42a23          	sw	a5,-44(s0)
10007738:	fcd42c23          	sw	a3,-40(s0)
1000773c:	fce42e23          	sw	a4,-36(s0)
10007740:	fea42023          	sw	a0,-32(s0)
10007744:	ff042623          	sw	a6,-20(s0)
10007748:	fec42823          	sw	a2,-16(s0)
1000774c:	fe040a23          	sb	zero,-12(s0)
10007750:	feb40aa3          	sb	a1,-11(s0)
10007754:	fec40513          	addi	a0,s0,-20
10007758:	ffffa097          	auipc	ra,0xffffa
1000775c:	d80080e7          	jalr	-640(ra) # 100014d8 <rust_begin_unwind>

10007760 <core::panicking::panic>:
10007760:	7179                	addi	sp,sp,-48
10007762:	d606                	sw	ra,44(sp)
10007764:	d422                	sw	s0,40(sp)
10007766:	1800                	addi	s0,sp,48
10007768:	fea42823          	sw	a0,-16(s0)
1000776c:	feb42a23          	sw	a1,-12(s0)
10007770:	ff040513          	addi	a0,s0,-16
10007774:	4585                	li	a1,1
10007776:	fe042423          	sw	zero,-24(s0)
1000777a:	4691                	li	a3,4
1000777c:	fca42c23          	sw	a0,-40(s0)
10007780:	fcb42e23          	sw	a1,-36(s0)
10007784:	fed42023          	sw	a3,-32(s0)
10007788:	fe042223          	sw	zero,-28(s0)
1000778c:	fd840513          	addi	a0,s0,-40
10007790:	85b2                	mv	a1,a2
10007792:	00000097          	auipc	ra,0x0
10007796:	f5c080e7          	jalr	-164(ra) # 100076ee <core::panicking::panic_fmt>

1000779a <core::panicking::panic_nounwind>:
1000779a:	7179                	addi	sp,sp,-48
1000779c:	d606                	sw	ra,44(sp)
1000779e:	d422                	sw	s0,40(sp)
100077a0:	1800                	addi	s0,sp,48
100077a2:	fea42823          	sw	a0,-16(s0)
100077a6:	feb42a23          	sw	a1,-12(s0)
100077aa:	ff040513          	addi	a0,s0,-16
100077ae:	4585                	li	a1,1
100077b0:	fe042423          	sw	zero,-24(s0)
100077b4:	4611                	li	a2,4
100077b6:	fca42c23          	sw	a0,-40(s0)
100077ba:	fcb42e23          	sw	a1,-36(s0)
100077be:	fec42023          	sw	a2,-32(s0)
100077c2:	fe042223          	sw	zero,-28(s0)
100077c6:	1000b637          	lui	a2,0x1000b
100077ca:	68860613          	addi	a2,a2,1672 # 1000b688 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
100077ce:	fd840513          	addi	a0,s0,-40
100077d2:	4581                	li	a1,0
100077d4:	00000097          	auipc	ra,0x0
100077d8:	f3c080e7          	jalr	-196(ra) # 10007710 <core::panicking::panic_nounwind_fmt>

100077dc <core::panicking::panic_bounds_check>:
100077dc:	7139                	addi	sp,sp,-64
100077de:	de06                	sw	ra,60(sp)
100077e0:	dc22                	sw	s0,56(sp)
100077e2:	0080                	addi	s0,sp,64
100077e4:	fca42423          	sw	a0,-56(s0)
100077e8:	fcb42623          	sw	a1,-52(s0)
100077ec:	fcc40513          	addi	a0,s0,-52
100077f0:	100095b7          	lui	a1,0x10009
100077f4:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100077f8:	fc840693          	addi	a3,s0,-56
100077fc:	1000b737          	lui	a4,0x1000b
10007800:	6ac70713          	addi	a4,a4,1708 # 1000b6ac <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
10007804:	4789                	li	a5,2
10007806:	fe042023          	sw	zero,-32(s0)
1000780a:	fea42423          	sw	a0,-24(s0)
1000780e:	feb42623          	sw	a1,-20(s0)
10007812:	fed42823          	sw	a3,-16(s0)
10007816:	f8040693          	addi	a3,s0,-128
1000781a:	daec                	sw	a1,116(a3)
1000781c:	fe840513          	addi	a0,s0,-24
10007820:	cab8                	sw	a4,80(a3)
10007822:	cafc                	sw	a5,84(a3)
10007824:	cea8                	sw	a0,88(a3)
10007826:	cefc                	sw	a5,92(a3)
10007828:	fd040513          	addi	a0,s0,-48
1000782c:	85b2                	mv	a1,a2
1000782e:	00000097          	auipc	ra,0x0
10007832:	ec0080e7          	jalr	-320(ra) # 100076ee <core::panicking::panic_fmt>

10007836 <core::panicking::panic_null_pointer_dereference>:
10007836:	1101                	addi	sp,sp,-32
10007838:	ce06                	sw	ra,28(sp)
1000783a:	cc22                	sw	s0,24(sp)
1000783c:	1000                	addi	s0,sp,32
1000783e:	862a                	mv	a2,a0
10007840:	1000b537          	lui	a0,0x1000b
10007844:	6e050513          	addi	a0,a0,1760 # 1000b6e0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.238>
10007848:	4585                	li	a1,1
1000784a:	fe042823          	sw	zero,-16(s0)
1000784e:	4691                	li	a3,4
10007850:	f8040713          	addi	a4,s0,-128
10007854:	d328                	sw	a0,96(a4)
10007856:	d36c                	sw	a1,100(a4)
10007858:	d734                	sw	a3,104(a4)
1000785a:	fe042623          	sw	zero,-20(s0)
1000785e:	fe040513          	addi	a0,s0,-32
10007862:	4581                	li	a1,0
10007864:	00000097          	auipc	ra,0x0
10007868:	eac080e7          	jalr	-340(ra) # 10007710 <core::panicking::panic_nounwind_fmt>

1000786c <core::result::unwrap_failed>:
1000786c:	7139                	addi	sp,sp,-64
1000786e:	de06                	sw	ra,60(sp)
10007870:	dc22                	sw	s0,56(sp)
10007872:	0080                	addi	s0,sp,64
10007874:	fca42023          	sw	a0,-64(s0)
10007878:	fcb42223          	sw	a1,-60(s0)
1000787c:	fcc42423          	sw	a2,-56(s0)
10007880:	fcd42623          	sw	a3,-52(s0)
10007884:	fc040813          	addi	a6,s0,-64
10007888:	100098b7          	lui	a7,0x10009
1000788c:	50a88893          	addi	a7,a7,1290 # 1000950a <<&T as core::fmt::Display>::fmt>
10007890:	fc840613          	addi	a2,s0,-56
10007894:	100096b7          	lui	a3,0x10009
10007898:	4f468693          	addi	a3,a3,1268 # 100094f4 <<&T as core::fmt::Debug>::fmt>
1000789c:	1000b7b7          	lui	a5,0x1000b
100078a0:	6ec78793          	addi	a5,a5,1772 # 1000b6ec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
100078a4:	4509                	li	a0,2
100078a6:	fe042023          	sw	zero,-32(s0)
100078aa:	fe840593          	addi	a1,s0,-24
100078ae:	ff042423          	sw	a6,-24(s0)
100078b2:	ff142623          	sw	a7,-20(s0)
100078b6:	fec42823          	sw	a2,-16(s0)
100078ba:	fed42a23          	sw	a3,-12(s0)
100078be:	fcf42823          	sw	a5,-48(s0)
100078c2:	fca42a23          	sw	a0,-44(s0)
100078c6:	fcb42c23          	sw	a1,-40(s0)
100078ca:	fca42e23          	sw	a0,-36(s0)
100078ce:	fd040513          	addi	a0,s0,-48
100078d2:	85ba                	mv	a1,a4
100078d4:	00000097          	auipc	ra,0x0
100078d8:	e1a080e7          	jalr	-486(ra) # 100076ee <core::panicking::panic_fmt>

100078dc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
100078dc:	715d                	addi	sp,sp,-80
100078de:	c686                	sw	ra,76(sp)
100078e0:	c4a2                	sw	s0,72(sp)
100078e2:	c2a6                	sw	s1,68(sp)
100078e4:	c0ca                	sw	s2,64(sp)
100078e6:	de4e                	sw	s3,60(sp)
100078e8:	dc52                	sw	s4,56(sp)
100078ea:	da56                	sw	s5,52(sp)
100078ec:	d85a                	sw	s6,48(sp)
100078ee:	d65e                	sw	s7,44(sp)
100078f0:	d462                	sw	s8,40(sp)
100078f2:	d266                	sw	s9,36(sp)
100078f4:	d06a                	sw	s10,32(sp)
100078f6:	ce6e                	sw	s11,28(sp)
100078f8:	0880                	addi	s0,sp,80
100078fa:	8c32                	mv	s8,a2
100078fc:	892e                	mv	s2,a1
100078fe:	4981                	li	s3,0
10007900:	4b01                	li	s6,0
10007902:	4b81                	li	s7,0
10007904:	0a0a15b7          	lui	a1,0xa0a1
10007908:	01010637          	lui	a2,0x1010
1000790c:	4114                	lw	a3,0(a0)
1000790e:	fcd42223          	sw	a3,-60(s0)
10007912:	4154                	lw	a3,4(a0)
10007914:	fcd42023          	sw	a3,-64(s0)
10007918:	4508                	lw	a0,8(a0)
1000791a:	fca42423          	sw	a0,-56(s0)
1000791e:	fff90513          	addi	a0,s2,-1
10007922:	faa42c23          	sw	a0,-72(s0)
10007926:	41800533          	neg	a0,s8
1000792a:	faa42e23          	sw	a0,-68(s0)
1000792e:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa0592a6>
10007932:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc899c>
10007936:	4d29                	li	s10,10
10007938:	80808537          	lui	a0,0x80808
1000793c:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x70708080>
10007940:	a815                	j	10007974 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
10007942:	fb842503          	lw	a0,-72(s0)
10007946:	9556                	add	a0,a0,s5
10007948:	00054503          	lbu	a0,0(a0)
1000794c:	1559                	addi	a0,a0,-10
1000794e:	00153513          	seqz	a0,a0
10007952:	fc842583          	lw	a1,-56(s0)
10007956:	00a58023          	sb	a0,0(a1)
1000795a:	fc042503          	lw	a0,-64(s0)
1000795e:	4554                	lw	a3,12(a0)
10007960:	413a8633          	sub	a2,s5,s3
10007964:	013905b3          	add	a1,s2,s3
10007968:	fc442503          	lw	a0,-60(s0)
1000796c:	9682                	jalr	a3
1000796e:	89a6                	mv	s3,s1
10007970:	12051863          	bnez	a0,10007aa0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10007974:	001bf513          	andi	a0,s7,1
10007978:	12051263          	bnez	a0,10007a9c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
1000797c:	016c7763          	bgeu	s8,s6,1000798a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
10007980:	0f3c1663          	bne	s8,s3,10007a6c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
10007984:	aa21                	j	10007a9c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10007986:	ff6c6de3          	bltu	s8,s6,10007980 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
1000798a:	416c0833          	sub	a6,s8,s6
1000798e:	01690533          	add	a0,s2,s6
10007992:	459d                	li	a1,7
10007994:	0305e263          	bltu	a1,a6,100079b8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
10007998:	0d6c0763          	beq	s8,s6,10007a66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
1000799c:	4581                	li	a1,0
1000799e:	fbc42603          	lw	a2,-68(s0)
100079a2:	965a                	add	a2,a2,s6
100079a4:	86aa                	mv	a3,a0
100079a6:	0006c703          	lbu	a4,0(a3)
100079aa:	09a70863          	beq	a4,s10,10007a3a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
100079ae:	15fd                	addi	a1,a1,-1
100079b0:	0685                	addi	a3,a3,1
100079b2:	feb61ae3          	bne	a2,a1,100079a6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
100079b6:	a845                	j	10007a66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
100079b8:	00350713          	addi	a4,a0,3
100079bc:	9b71                	andi	a4,a4,-4
100079be:	40a70633          	sub	a2,a4,a0
100079c2:	c205                	beqz	a2,100079e2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
100079c4:	4681                	li	a3,0
100079c6:	00d505b3          	add	a1,a0,a3
100079ca:	0005c583          	lbu	a1,0(a1)
100079ce:	07a58863          	beq	a1,s10,10007a3e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
100079d2:	0685                	addi	a3,a3,1
100079d4:	fed619e3          	bne	a2,a3,100079c6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
100079d8:	ff880693          	addi	a3,a6,-8
100079dc:	00c6f563          	bgeu	a3,a2,100079e6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
100079e0:	a81d                	j	10007a16 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
100079e2:	ff880693          	addi	a3,a6,-8
100079e6:	4591                	li	a1,4
100079e8:	972e                	add	a4,a4,a1
100079ea:	ffc72783          	lw	a5,-4(a4)
100079ee:	4304                	lw	s1,0(a4)
100079f0:	0147c5b3          	xor	a1,a5,s4
100079f4:	0144c4b3          	xor	s1,s1,s4
100079f8:	40bc85b3          	sub	a1,s9,a1
100079fc:	8ddd                	or	a1,a1,a5
100079fe:	409c87b3          	sub	a5,s9,s1
10007a02:	8fc5                	or	a5,a5,s1
10007a04:	8dfd                	and	a1,a1,a5
10007a06:	01b5f5b3          	and	a1,a1,s11
10007a0a:	01b59663          	bne	a1,s11,10007a16 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10007a0e:	0621                	addi	a2,a2,8
10007a10:	0721                	addi	a4,a4,8
10007a12:	fcc6fce3          	bgeu	a3,a2,100079ea <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
10007a16:	04c80863          	beq	a6,a2,10007a66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007a1a:	00c506b3          	add	a3,a0,a2
10007a1e:	40c005b3          	neg	a1,a2
10007a22:	fbc42603          	lw	a2,-68(s0)
10007a26:	965a                	add	a2,a2,s6
10007a28:	0006c703          	lbu	a4,0(a3)
10007a2c:	01a70763          	beq	a4,s10,10007a3a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10007a30:	15fd                	addi	a1,a1,-1
10007a32:	0685                	addi	a3,a3,1
10007a34:	feb61ae3          	bne	a2,a1,10007a28 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
10007a38:	a03d                	j	10007a66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007a3a:	40b006b3          	neg	a3,a1
10007a3e:	016685b3          	add	a1,a3,s6
10007a42:	00158b13          	addi	s6,a1,1
10007a46:	f585f0e3          	bgeu	a1,s8,10007986 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007a4a:	9536                	add	a0,a0,a3
10007a4c:	00054503          	lbu	a0,0(a0)
10007a50:	f3a51be3          	bne	a0,s10,10007986 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007a54:	4b81                	li	s7,0
10007a56:	84da                	mv	s1,s6
10007a58:	8ada                	mv	s5,s6
10007a5a:	fc842503          	lw	a0,-56(s0)
10007a5e:	00054503          	lbu	a0,0(a0)
10007a62:	c90d                	beqz	a0,10007a94 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10007a64:	a821                	j	10007a7c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10007a66:	8b62                	mv	s6,s8
10007a68:	033c0a63          	beq	s8,s3,10007a9c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10007a6c:	4b85                	li	s7,1
10007a6e:	84ce                	mv	s1,s3
10007a70:	8ae2                	mv	s5,s8
10007a72:	fc842503          	lw	a0,-56(s0)
10007a76:	00054503          	lbu	a0,0(a0)
10007a7a:	cd09                	beqz	a0,10007a94 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10007a7c:	fc042503          	lw	a0,-64(s0)
10007a80:	4554                	lw	a3,12(a0)
10007a82:	4611                	li	a2,4
10007a84:	fc442503          	lw	a0,-60(s0)
10007a88:	1000b5b7          	lui	a1,0x1000b
10007a8c:	63b58593          	addi	a1,a1,1595 # 1000b63b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
10007a90:	9682                	jalr	a3
10007a92:	e519                	bnez	a0,10007aa0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10007a94:	eb3a97e3          	bne	s5,s3,10007942 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
10007a98:	4501                	li	a0,0
10007a9a:	bd65                	j	10007952 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
10007a9c:	4501                	li	a0,0
10007a9e:	a011                	j	10007aa2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
10007aa0:	4505                	li	a0,1
10007aa2:	40b6                	lw	ra,76(sp)
10007aa4:	4426                	lw	s0,72(sp)
10007aa6:	4496                	lw	s1,68(sp)
10007aa8:	4906                	lw	s2,64(sp)
10007aaa:	59f2                	lw	s3,60(sp)
10007aac:	5a62                	lw	s4,56(sp)
10007aae:	5ad2                	lw	s5,52(sp)
10007ab0:	5b42                	lw	s6,48(sp)
10007ab2:	5bb2                	lw	s7,44(sp)
10007ab4:	5c22                	lw	s8,40(sp)
10007ab6:	5c92                	lw	s9,36(sp)
10007ab8:	5d02                	lw	s10,32(sp)
10007aba:	4df2                	lw	s11,28(sp)
10007abc:	6161                	addi	sp,sp,80
10007abe:	8082                	ret

10007ac0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
10007ac0:	1101                	addi	sp,sp,-32
10007ac2:	ce06                	sw	ra,28(sp)
10007ac4:	cc22                	sw	s0,24(sp)
10007ac6:	ca26                	sw	s1,20(sp)
10007ac8:	c84a                	sw	s2,16(sp)
10007aca:	c64e                	sw	s3,12(sp)
10007acc:	c452                	sw	s4,8(sp)
10007ace:	1000                	addi	s0,sp,32
10007ad0:	4504                	lw	s1,8(a0)
10007ad2:	0004c603          	lbu	a2,0(s1)
10007ad6:	00052903          	lw	s2,0(a0)
10007ada:	00452983          	lw	s3,4(a0)
10007ade:	c61d                	beqz	a2,10007b0c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10007ae0:	00c9a703          	lw	a4,12(s3)
10007ae4:	1000b6b7          	lui	a3,0x1000b
10007ae8:	63b68693          	addi	a3,a3,1595 # 1000b63b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
10007aec:	4611                	li	a2,4
10007aee:	854a                	mv	a0,s2
10007af0:	8a2e                	mv	s4,a1
10007af2:	85b6                	mv	a1,a3
10007af4:	9702                	jalr	a4
10007af6:	85d2                	mv	a1,s4
10007af8:	c911                	beqz	a0,10007b0c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10007afa:	4505                	li	a0,1
10007afc:	40f2                	lw	ra,28(sp)
10007afe:	4462                	lw	s0,24(sp)
10007b00:	44d2                	lw	s1,20(sp)
10007b02:	4942                	lw	s2,16(sp)
10007b04:	49b2                	lw	s3,12(sp)
10007b06:	4a22                	lw	s4,8(sp)
10007b08:	6105                	addi	sp,sp,32
10007b0a:	8082                	ret
10007b0c:	ff658513          	addi	a0,a1,-10
10007b10:	00153513          	seqz	a0,a0
10007b14:	00a48023          	sb	a0,0(s1)
10007b18:	0109a783          	lw	a5,16(s3)
10007b1c:	854a                	mv	a0,s2
10007b1e:	40f2                	lw	ra,28(sp)
10007b20:	4462                	lw	s0,24(sp)
10007b22:	44d2                	lw	s1,20(sp)
10007b24:	4942                	lw	s2,16(sp)
10007b26:	49b2                	lw	s3,12(sp)
10007b28:	4a22                	lw	s4,8(sp)
10007b2a:	6105                	addi	sp,sp,32
10007b2c:	8782                	jr	a5

10007b2e <core::fmt::builders::DebugStruct::field>:
10007b2e:	711d                	addi	sp,sp,-96
10007b30:	ce86                	sw	ra,92(sp)
10007b32:	cca2                	sw	s0,88(sp)
10007b34:	caa6                	sw	s1,84(sp)
10007b36:	c8ca                	sw	s2,80(sp)
10007b38:	c6ce                	sw	s3,76(sp)
10007b3a:	c4d2                	sw	s4,72(sp)
10007b3c:	c2d6                	sw	s5,68(sp)
10007b3e:	c0da                	sw	s6,64(sp)
10007b40:	de5e                	sw	s7,60(sp)
10007b42:	dc62                	sw	s8,56(sp)
10007b44:	1080                	addi	s0,sp,96
10007b46:	8aaa                	mv	s5,a0
10007b48:	00454503          	lbu	a0,4(a0)
10007b4c:	4b05                	li	s6,1
10007b4e:	4485                	li	s1,1
10007b50:	c115                	beqz	a0,10007b74 <core::fmt::builders::DebugStruct::field+0x46>
10007b52:	009a8223          	sb	s1,4(s5)
10007b56:	016a82a3          	sb	s6,5(s5)
10007b5a:	8556                	mv	a0,s5
10007b5c:	40f6                	lw	ra,92(sp)
10007b5e:	4466                	lw	s0,88(sp)
10007b60:	44d6                	lw	s1,84(sp)
10007b62:	4946                	lw	s2,80(sp)
10007b64:	49b6                	lw	s3,76(sp)
10007b66:	4a26                	lw	s4,72(sp)
10007b68:	4a96                	lw	s5,68(sp)
10007b6a:	4b06                	lw	s6,64(sp)
10007b6c:	5bf2                	lw	s7,60(sp)
10007b6e:	5c62                	lw	s8,56(sp)
10007b70:	6125                	addi	sp,sp,96
10007b72:	8082                	ret
10007b74:	89ba                	mv	s3,a4
10007b76:	8936                	mv	s2,a3
10007b78:	000aaa03          	lw	s4,0(s5)
10007b7c:	005ac683          	lbu	a3,5(s5)
10007b80:	014a4503          	lbu	a0,20(s4)
10007b84:	8911                	andi	a0,a0,4
10007b86:	e909                	bnez	a0,10007b98 <core::fmt::builders::DebugStruct::field+0x6a>
10007b88:	8bae                	mv	s7,a1
10007b8a:	8c32                	mv	s8,a2
10007b8c:	e6ed                	bnez	a3,10007c76 <core::fmt::builders::DebugStruct::field+0x148>
10007b8e:	1000b5b7          	lui	a1,0x1000b
10007b92:	71458593          	addi	a1,a1,1812 # 1000b714 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
10007b96:	a0e5                	j	10007c7e <core::fmt::builders::DebugStruct::field+0x150>
10007b98:	e29d                	bnez	a3,10007bbe <core::fmt::builders::DebugStruct::field+0x90>
10007b9a:	020a2683          	lw	a3,32(s4)
10007b9e:	01ca2503          	lw	a0,28(s4)
10007ba2:	46d8                	lw	a4,12(a3)
10007ba4:	1000b6b7          	lui	a3,0x1000b
10007ba8:	71968693          	addi	a3,a3,1817 # 1000b719 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
10007bac:	8bb2                	mv	s7,a2
10007bae:	460d                	li	a2,3
10007bb0:	84ae                	mv	s1,a1
10007bb2:	85b6                	mv	a1,a3
10007bb4:	9702                	jalr	a4
10007bb6:	85a6                	mv	a1,s1
10007bb8:	865e                	mv	a2,s7
10007bba:	4485                	li	s1,1
10007bbc:	f959                	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007bbe:	000a2503          	lw	a0,0(s4)
10007bc2:	01ca2683          	lw	a3,28(s4)
10007bc6:	faa42a23          	sw	a0,-76(s0)
10007bca:	004a2503          	lw	a0,4(s4)
10007bce:	020a2703          	lw	a4,32(s4)
10007bd2:	faa42c23          	sw	a0,-72(s0)
10007bd6:	008a2503          	lw	a0,8(s4)
10007bda:	faa42e23          	sw	a0,-68(s0)
10007bde:	00ca2503          	lw	a0,12(s4)
10007be2:	fca42023          	sw	a0,-64(s0)
10007be6:	010a2503          	lw	a0,16(s4)
10007bea:	fca42223          	sw	a0,-60(s0)
10007bee:	014a2503          	lw	a0,20(s4)
10007bf2:	4485                	li	s1,1
10007bf4:	fb340793          	addi	a5,s0,-77
10007bf8:	fca42423          	sw	a0,-56(s0)
10007bfc:	fa440813          	addi	a6,s0,-92
10007c00:	018a2503          	lw	a0,24(s4)
10007c04:	fad42223          	sw	a3,-92(s0)
10007c08:	fae42423          	sw	a4,-88(s0)
10007c0c:	faf42623          	sw	a5,-84(s0)
10007c10:	1000b6b7          	lui	a3,0x1000b
10007c14:	6fc68693          	addi	a3,a3,1788 # 1000b6fc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007c18:	fa9409a3          	sb	s1,-77(s0)
10007c1c:	fca42623          	sw	a0,-52(s0)
10007c20:	fd042823          	sw	a6,-48(s0)
10007c24:	fcd42a23          	sw	a3,-44(s0)
10007c28:	fa440513          	addi	a0,s0,-92
10007c2c:	00000097          	auipc	ra,0x0
10007c30:	cb0080e7          	jalr	-848(ra) # 100078dc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007c34:	fd19                	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007c36:	1000b5b7          	lui	a1,0x1000b
10007c3a:	6e858593          	addi	a1,a1,1768 # 1000b6e8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10007c3e:	fa440513          	addi	a0,s0,-92
10007c42:	4609                	li	a2,2
10007c44:	00000097          	auipc	ra,0x0
10007c48:	c98080e7          	jalr	-872(ra) # 100078dc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007c4c:	f119                	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007c4e:	00c9a603          	lw	a2,12(s3)
10007c52:	fb440593          	addi	a1,s0,-76
10007c56:	854a                	mv	a0,s2
10007c58:	9602                	jalr	a2
10007c5a:	ee051ce3          	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007c5e:	fd442583          	lw	a1,-44(s0)
10007c62:	fd042503          	lw	a0,-48(s0)
10007c66:	45d4                	lw	a3,12(a1)
10007c68:	1000b5b7          	lui	a1,0x1000b
10007c6c:	71c58593          	addi	a1,a1,1820 # 1000b71c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10007c70:	4609                	li	a2,2
10007c72:	9682                	jalr	a3
10007c74:	a8b1                	j	10007cd0 <core::fmt::builders::DebugStruct::field+0x1a2>
10007c76:	1000b5b7          	lui	a1,0x1000b
10007c7a:	71758593          	addi	a1,a1,1815 # 1000b717 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
10007c7e:	020a2603          	lw	a2,32(s4)
10007c82:	01ca2503          	lw	a0,28(s4)
10007c86:	4658                	lw	a4,12(a2)
10007c88:	0036c613          	xori	a2,a3,3
10007c8c:	9702                	jalr	a4
10007c8e:	4485                	li	s1,1
10007c90:	ec0511e3          	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007c94:	8662                	mv	a2,s8
10007c96:	85de                	mv	a1,s7
10007c98:	020a2683          	lw	a3,32(s4)
10007c9c:	01ca2503          	lw	a0,28(s4)
10007ca0:	46d4                	lw	a3,12(a3)
10007ca2:	9682                	jalr	a3
10007ca4:	4485                	li	s1,1
10007ca6:	ea0516e3          	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007caa:	020a2583          	lw	a1,32(s4)
10007cae:	01ca2503          	lw	a0,28(s4)
10007cb2:	45d4                	lw	a3,12(a1)
10007cb4:	1000b5b7          	lui	a1,0x1000b
10007cb8:	6e858593          	addi	a1,a1,1768 # 1000b6e8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10007cbc:	4609                	li	a2,2
10007cbe:	9682                	jalr	a3
10007cc0:	4485                	li	s1,1
10007cc2:	e80518e3          	bnez	a0,10007b52 <core::fmt::builders::DebugStruct::field+0x24>
10007cc6:	00c9a603          	lw	a2,12(s3)
10007cca:	854a                	mv	a0,s2
10007ccc:	85d2                	mv	a1,s4
10007cce:	9602                	jalr	a2
10007cd0:	84aa                	mv	s1,a0
10007cd2:	b541                	j	10007b52 <core::fmt::builders::DebugStruct::field+0x24>

10007cd4 <core::fmt::Write::write_fmt>:
10007cd4:	1141                	addi	sp,sp,-16
10007cd6:	c606                	sw	ra,12(sp)
10007cd8:	c422                	sw	s0,8(sp)
10007cda:	0800                	addi	s0,sp,16
10007cdc:	862e                	mv	a2,a1
10007cde:	1000b5b7          	lui	a1,0x1000b
10007ce2:	6fc58593          	addi	a1,a1,1788 # 1000b6fc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007ce6:	40b2                	lw	ra,12(sp)
10007ce8:	4422                	lw	s0,8(sp)
10007cea:	0141                	addi	sp,sp,16
10007cec:	00000317          	auipc	t1,0x0
10007cf0:	00830067          	jr	8(t1) # 10007cf4 <core::fmt::write>

10007cf4 <core::fmt::write>:
10007cf4:	715d                	addi	sp,sp,-80
10007cf6:	c686                	sw	ra,76(sp)
10007cf8:	c4a2                	sw	s0,72(sp)
10007cfa:	c2a6                	sw	s1,68(sp)
10007cfc:	c0ca                	sw	s2,64(sp)
10007cfe:	de4e                	sw	s3,60(sp)
10007d00:	dc52                	sw	s4,56(sp)
10007d02:	da56                	sw	s5,52(sp)
10007d04:	d85a                	sw	s6,48(sp)
10007d06:	d65e                	sw	s7,44(sp)
10007d08:	d462                	sw	s8,40(sp)
10007d0a:	0880                	addi	s0,sp,80
10007d0c:	89b2                	mv	s3,a2
10007d0e:	02000613          	li	a2,32
10007d12:	0109a483          	lw	s1,16(s3)
10007d16:	fa042a23          	sw	zero,-76(s0)
10007d1a:	fa042e23          	sw	zero,-68(s0)
10007d1e:	fcc42223          	sw	a2,-60(s0)
10007d22:	fc042423          	sw	zero,-56(s0)
10007d26:	460d                	li	a2,3
10007d28:	fcc40623          	sb	a2,-52(s0)
10007d2c:	fca42823          	sw	a0,-48(s0)
10007d30:	fcb42a23          	sw	a1,-44(s0)
10007d34:	c8f9                	beqz	s1,10007e0a <core::fmt::write+0x116>
10007d36:	0149aa83          	lw	s5,20(s3)
10007d3a:	120a8363          	beqz	s5,10007e60 <core::fmt::write+0x16c>
10007d3e:	0009ab83          	lw	s7,0(s3)
10007d42:	0089aa03          	lw	s4,8(s3)
10007d46:	fffa8513          	addi	a0,s5,-1
10007d4a:	0a96                	slli	s5,s5,0x5
10007d4c:	04c1                	addi	s1,s1,16
10007d4e:	4b09                	li	s6,2
10007d50:	0516                	slli	a0,a0,0x5
10007d52:	8115                	srli	a0,a0,0x5
10007d54:	00150913          	addi	s2,a0,1
10007d58:	0b91                	addi	s7,s7,4
10007d5a:	4c05                	li	s8,1
10007d5c:	000ba603          	lw	a2,0(s7)
10007d60:	ca19                	beqz	a2,10007d76 <core::fmt::write+0x82>
10007d62:	fd442683          	lw	a3,-44(s0)
10007d66:	fd042503          	lw	a0,-48(s0)
10007d6a:	ffcba583          	lw	a1,-4(s7)
10007d6e:	46d4                	lw	a3,12(a3)
10007d70:	9682                	jalr	a3
10007d72:	10051b63          	bnez	a0,10007e88 <core::fmt::write+0x194>
10007d76:	00c4c603          	lbu	a2,12(s1)
10007d7a:	4094                	lw	a3,0(s1)
10007d7c:	4498                	lw	a4,8(s1)
10007d7e:	ff84a583          	lw	a1,-8(s1)
10007d82:	ffc4a503          	lw	a0,-4(s1)
10007d86:	fcd42223          	sw	a3,-60(s0)
10007d8a:	fce42423          	sw	a4,-56(s0)
10007d8e:	fcc40623          	sb	a2,-52(s0)
10007d92:	c18d                	beqz	a1,10007db4 <core::fmt::write+0xc0>
10007d94:	01859663          	bne	a1,s8,10007da0 <core::fmt::write+0xac>
10007d98:	050e                	slli	a0,a0,0x3
10007d9a:	9552                	add	a0,a0,s4
10007d9c:	410c                	lw	a1,0(a0)
10007d9e:	c991                	beqz	a1,10007db2 <core::fmt::write+0xbe>
10007da0:	ff04a603          	lw	a2,-16(s1)
10007da4:	fa042a23          	sw	zero,-76(s0)
10007da8:	faa42c23          	sw	a0,-72(s0)
10007dac:	01661d63          	bne	a2,s6,10007dc6 <core::fmt::write+0xd2>
10007db0:	a025                	j	10007dd8 <core::fmt::write+0xe4>
10007db2:	4148                	lw	a0,4(a0)
10007db4:	4585                	li	a1,1
10007db6:	ff04a603          	lw	a2,-16(s1)
10007dba:	fab42a23          	sw	a1,-76(s0)
10007dbe:	faa42c23          	sw	a0,-72(s0)
10007dc2:	01660b63          	beq	a2,s6,10007dd8 <core::fmt::write+0xe4>
10007dc6:	ff44a583          	lw	a1,-12(s1)
10007dca:	01861a63          	bne	a2,s8,10007dde <core::fmt::write+0xea>
10007dce:	00359513          	slli	a0,a1,0x3
10007dd2:	9552                	add	a0,a0,s4
10007dd4:	410c                	lw	a1,0(a0)
10007dd6:	c199                	beqz	a1,10007ddc <core::fmt::write+0xe8>
10007dd8:	4601                	li	a2,0
10007dda:	a019                	j	10007de0 <core::fmt::write+0xec>
10007ddc:	414c                	lw	a1,4(a0)
10007dde:	4605                	li	a2,1
10007de0:	40c8                	lw	a0,4(s1)
10007de2:	050e                	slli	a0,a0,0x3
10007de4:	00aa06b3          	add	a3,s4,a0
10007de8:	4288                	lw	a0,0(a3)
10007dea:	42d4                	lw	a3,4(a3)
10007dec:	fac42e23          	sw	a2,-68(s0)
10007df0:	fcb42023          	sw	a1,-64(s0)
10007df4:	fb440593          	addi	a1,s0,-76
10007df8:	9682                	jalr	a3
10007dfa:	e559                	bnez	a0,10007e88 <core::fmt::write+0x194>
10007dfc:	0ba1                	addi	s7,s7,8
10007dfe:	1a81                	addi	s5,s5,-32
10007e00:	02048493          	addi	s1,s1,32
10007e04:	f40a9ce3          	bnez	s5,10007d5c <core::fmt::write+0x68>
10007e08:	a0b9                	j	10007e56 <core::fmt::write+0x162>
10007e0a:	00c9a503          	lw	a0,12(s3)
10007e0e:	c929                	beqz	a0,10007e60 <core::fmt::write+0x16c>
10007e10:	0009aa83          	lw	s5,0(s3)
10007e14:	0089a483          	lw	s1,8(s3)
10007e18:	00351a13          	slli	s4,a0,0x3
10007e1c:	157d                	addi	a0,a0,-1
10007e1e:	050e                	slli	a0,a0,0x3
10007e20:	810d                	srli	a0,a0,0x3
10007e22:	00150913          	addi	s2,a0,1
10007e26:	9a26                	add	s4,s4,s1
10007e28:	0a91                	addi	s5,s5,4
10007e2a:	000aa603          	lw	a2,0(s5)
10007e2e:	ca11                	beqz	a2,10007e42 <core::fmt::write+0x14e>
10007e30:	fd442683          	lw	a3,-44(s0)
10007e34:	fd042503          	lw	a0,-48(s0)
10007e38:	ffcaa583          	lw	a1,-4(s5)
10007e3c:	46d4                	lw	a3,12(a3)
10007e3e:	9682                	jalr	a3
10007e40:	e521                	bnez	a0,10007e88 <core::fmt::write+0x194>
10007e42:	4088                	lw	a0,0(s1)
10007e44:	40d0                	lw	a2,4(s1)
10007e46:	fb440593          	addi	a1,s0,-76
10007e4a:	9602                	jalr	a2
10007e4c:	ed15                	bnez	a0,10007e88 <core::fmt::write+0x194>
10007e4e:	04a1                	addi	s1,s1,8
10007e50:	0aa1                	addi	s5,s5,8
10007e52:	fd449ce3          	bne	s1,s4,10007e2a <core::fmt::write+0x136>
10007e56:	0049a503          	lw	a0,4(s3)
10007e5a:	00a96863          	bltu	s2,a0,10007e6a <core::fmt::write+0x176>
10007e5e:	a03d                	j	10007e8c <core::fmt::write+0x198>
10007e60:	4901                	li	s2,0
10007e62:	0049a503          	lw	a0,4(s3)
10007e66:	02a07363          	bgeu	zero,a0,10007e8c <core::fmt::write+0x198>
10007e6a:	0009a583          	lw	a1,0(s3)
10007e6e:	090e                	slli	s2,s2,0x3
10007e70:	fd042503          	lw	a0,-48(s0)
10007e74:	fd442683          	lw	a3,-44(s0)
10007e78:	992e                	add	s2,s2,a1
10007e7a:	00092583          	lw	a1,0(s2)
10007e7e:	00492603          	lw	a2,4(s2)
10007e82:	46d4                	lw	a3,12(a3)
10007e84:	9682                	jalr	a3
10007e86:	c119                	beqz	a0,10007e8c <core::fmt::write+0x198>
10007e88:	4505                	li	a0,1
10007e8a:	a011                	j	10007e8e <core::fmt::write+0x19a>
10007e8c:	4501                	li	a0,0
10007e8e:	40b6                	lw	ra,76(sp)
10007e90:	4426                	lw	s0,72(sp)
10007e92:	4496                	lw	s1,68(sp)
10007e94:	4906                	lw	s2,64(sp)
10007e96:	59f2                	lw	s3,60(sp)
10007e98:	5a62                	lw	s4,56(sp)
10007e9a:	5ad2                	lw	s5,52(sp)
10007e9c:	5b42                	lw	s6,48(sp)
10007e9e:	5bb2                	lw	s7,44(sp)
10007ea0:	5c22                	lw	s8,40(sp)
10007ea2:	6161                	addi	sp,sp,80
10007ea4:	8082                	ret

10007ea6 <core::fmt::Formatter::pad_integral>:
10007ea6:	7139                	addi	sp,sp,-64
10007ea8:	de06                	sw	ra,60(sp)
10007eaa:	dc22                	sw	s0,56(sp)
10007eac:	da26                	sw	s1,52(sp)
10007eae:	d84a                	sw	s2,48(sp)
10007eb0:	d64e                	sw	s3,44(sp)
10007eb2:	d452                	sw	s4,40(sp)
10007eb4:	d256                	sw	s5,36(sp)
10007eb6:	d05a                	sw	s6,32(sp)
10007eb8:	ce5e                	sw	s7,28(sp)
10007eba:	cc62                	sw	s8,24(sp)
10007ebc:	ca66                	sw	s9,20(sp)
10007ebe:	c86a                	sw	s10,16(sp)
10007ec0:	c66e                	sw	s11,12(sp)
10007ec2:	0080                	addi	s0,sp,64
10007ec4:	89be                	mv	s3,a5
10007ec6:	893a                	mv	s2,a4
10007ec8:	8a36                	mv	s4,a3
10007eca:	8b32                	mv	s6,a2
10007ecc:	c5a9                	beqz	a1,10007f16 <core::fmt::Formatter::pad_integral+0x70>
10007ece:	4944                	lw	s1,20(a0)
10007ed0:	0014fc13          	andi	s8,s1,1
10007ed4:	00110ab7          	lui	s5,0x110
10007ed8:	000c0463          	beqz	s8,10007ee0 <core::fmt::Formatter::pad_integral+0x3a>
10007edc:	02b00a93          	li	s5,43
10007ee0:	9c4e                	add	s8,s8,s3
10007ee2:	0044f593          	andi	a1,s1,4
10007ee6:	c1a1                	beqz	a1,10007f26 <core::fmt::Formatter::pad_integral+0x80>
10007ee8:	45c1                	li	a1,16
10007eea:	04ba7263          	bgeu	s4,a1,10007f2e <core::fmt::Formatter::pad_integral+0x88>
10007eee:	4581                	li	a1,0
10007ef0:	000a0f63          	beqz	s4,10007f0e <core::fmt::Formatter::pad_integral+0x68>
10007ef4:	014b0633          	add	a2,s6,s4
10007ef8:	86da                	mv	a3,s6
10007efa:	00068703          	lb	a4,0(a3)
10007efe:	0685                	addi	a3,a3,1
10007f00:	fc072713          	slti	a4,a4,-64
10007f04:	00174713          	xori	a4,a4,1
10007f08:	95ba                	add	a1,a1,a4
10007f0a:	fec698e3          	bne	a3,a2,10007efa <core::fmt::Formatter::pad_integral+0x54>
10007f0e:	9c2e                	add	s8,s8,a1
10007f10:	410c                	lw	a1,0(a0)
10007f12:	e99d                	bnez	a1,10007f48 <core::fmt::Formatter::pad_integral+0xa2>
10007f14:	a8b9                	j	10007f72 <core::fmt::Formatter::pad_integral+0xcc>
10007f16:	4944                	lw	s1,20(a0)
10007f18:	00198c13          	addi	s8,s3,1
10007f1c:	02d00a93          	li	s5,45
10007f20:	0044f593          	andi	a1,s1,4
10007f24:	f1f1                	bnez	a1,10007ee8 <core::fmt::Formatter::pad_integral+0x42>
10007f26:	4b01                	li	s6,0
10007f28:	410c                	lw	a1,0(a0)
10007f2a:	c5a1                	beqz	a1,10007f72 <core::fmt::Formatter::pad_integral+0xcc>
10007f2c:	a831                	j	10007f48 <core::fmt::Formatter::pad_integral+0xa2>
10007f2e:	8baa                	mv	s7,a0
10007f30:	855a                	mv	a0,s6
10007f32:	85d2                	mv	a1,s4
10007f34:	00001097          	auipc	ra,0x1
10007f38:	a4a080e7          	jalr	-1462(ra) # 1000897e <core::str::count::do_count_chars>
10007f3c:	85aa                	mv	a1,a0
10007f3e:	855e                	mv	a0,s7
10007f40:	9c2e                	add	s8,s8,a1
10007f42:	000ba583          	lw	a1,0(s7)
10007f46:	c595                	beqz	a1,10007f72 <core::fmt::Formatter::pad_integral+0xcc>
10007f48:	00452c83          	lw	s9,4(a0)
10007f4c:	039c7363          	bgeu	s8,s9,10007f72 <core::fmt::Formatter::pad_integral+0xcc>
10007f50:	88a1                	andi	s1,s1,8
10007f52:	e0c1                	bnez	s1,10007fd2 <core::fmt::Formatter::pad_integral+0x12c>
10007f54:	01854583          	lbu	a1,24(a0)
10007f58:	460d                	li	a2,3
10007f5a:	00c59363          	bne	a1,a2,10007f60 <core::fmt::Formatter::pad_integral+0xba>
10007f5e:	4585                	li	a1,1
10007f60:	418c8cb3          	sub	s9,s9,s8
10007f64:	c5e1                	beqz	a1,1000802c <core::fmt::Formatter::pad_integral+0x186>
10007f66:	4605                	li	a2,1
10007f68:	0ac59d63          	bne	a1,a2,10008022 <core::fmt::Formatter::pad_integral+0x17c>
10007f6c:	85e6                	mv	a1,s9
10007f6e:	4c81                	li	s9,0
10007f70:	a875                	j	1000802c <core::fmt::Formatter::pad_integral+0x186>
10007f72:	01c52b83          	lw	s7,28(a0)
10007f76:	5104                	lw	s1,32(a0)
10007f78:	855e                	mv	a0,s7
10007f7a:	85a6                	mv	a1,s1
10007f7c:	8656                	mv	a2,s5
10007f7e:	86da                	mv	a3,s6
10007f80:	8752                	mv	a4,s4
10007f82:	00000097          	auipc	ra,0x0
10007f86:	144080e7          	jalr	324(ra) # 100080c6 <core::fmt::Formatter::pad_integral::write_prefix>
10007f8a:	c10d                	beqz	a0,10007fac <core::fmt::Formatter::pad_integral+0x106>
10007f8c:	4505                	li	a0,1
10007f8e:	50f2                	lw	ra,60(sp)
10007f90:	5462                	lw	s0,56(sp)
10007f92:	54d2                	lw	s1,52(sp)
10007f94:	5942                	lw	s2,48(sp)
10007f96:	59b2                	lw	s3,44(sp)
10007f98:	5a22                	lw	s4,40(sp)
10007f9a:	5a92                	lw	s5,36(sp)
10007f9c:	5b02                	lw	s6,32(sp)
10007f9e:	4bf2                	lw	s7,28(sp)
10007fa0:	4c62                	lw	s8,24(sp)
10007fa2:	4cd2                	lw	s9,20(sp)
10007fa4:	4d42                	lw	s10,16(sp)
10007fa6:	4db2                	lw	s11,12(sp)
10007fa8:	6121                	addi	sp,sp,64
10007faa:	8082                	ret
10007fac:	44dc                	lw	a5,12(s1)
10007fae:	855e                	mv	a0,s7
10007fb0:	85ca                	mv	a1,s2
10007fb2:	864e                	mv	a2,s3
10007fb4:	50f2                	lw	ra,60(sp)
10007fb6:	5462                	lw	s0,56(sp)
10007fb8:	54d2                	lw	s1,52(sp)
10007fba:	5942                	lw	s2,48(sp)
10007fbc:	59b2                	lw	s3,44(sp)
10007fbe:	5a22                	lw	s4,40(sp)
10007fc0:	5a92                	lw	s5,36(sp)
10007fc2:	5b02                	lw	s6,32(sp)
10007fc4:	4bf2                	lw	s7,28(sp)
10007fc6:	4c62                	lw	s8,24(sp)
10007fc8:	4cd2                	lw	s9,20(sp)
10007fca:	4d42                	lw	s10,16(sp)
10007fcc:	4db2                	lw	s11,12(sp)
10007fce:	6121                	addi	sp,sp,64
10007fd0:	8782                	jr	a5
10007fd2:	03000593          	li	a1,48
10007fd6:	4904                	lw	s1,16(a0)
10007fd8:	01854603          	lbu	a2,24(a0)
10007fdc:	fcc42423          	sw	a2,-56(s0)
10007fe0:	01c52b83          	lw	s7,28(a0)
10007fe4:	02052d03          	lw	s10,32(a0)
10007fe8:	4605                	li	a2,1
10007fea:	c90c                	sw	a1,16(a0)
10007fec:	8daa                	mv	s11,a0
10007fee:	00c50c23          	sb	a2,24(a0)
10007ff2:	855e                	mv	a0,s7
10007ff4:	85ea                	mv	a1,s10
10007ff6:	8656                	mv	a2,s5
10007ff8:	86da                	mv	a3,s6
10007ffa:	8752                	mv	a4,s4
10007ffc:	00000097          	auipc	ra,0x0
10008000:	0ca080e7          	jalr	202(ra) # 100080c6 <core::fmt::Formatter::pad_integral::write_prefix>
10008004:	f541                	bnez	a0,10007f8c <core::fmt::Formatter::pad_integral+0xe6>
10008006:	8a26                	mv	s4,s1
10008008:	418c84b3          	sub	s1,s9,s8
1000800c:	0485                	addi	s1,s1,1
1000800e:	14fd                	addi	s1,s1,-1
10008010:	c4d1                	beqz	s1,1000809c <core::fmt::Formatter::pad_integral+0x1f6>
10008012:	010d2603          	lw	a2,16(s10)
10008016:	03000593          	li	a1,48
1000801a:	855e                	mv	a0,s7
1000801c:	9602                	jalr	a2
1000801e:	d965                	beqz	a0,1000800e <core::fmt::Formatter::pad_integral+0x168>
10008020:	b7b5                	j	10007f8c <core::fmt::Formatter::pad_integral+0xe6>
10008022:	001cd593          	srli	a1,s9,0x1
10008026:	0c85                	addi	s9,s9,1
10008028:	001cdc93          	srli	s9,s9,0x1
1000802c:	01052b83          	lw	s7,16(a0)
10008030:	01c52c03          	lw	s8,28(a0)
10008034:	02052d03          	lw	s10,32(a0)
10008038:	00158493          	addi	s1,a1,1
1000803c:	14fd                	addi	s1,s1,-1
1000803e:	c881                	beqz	s1,1000804e <core::fmt::Formatter::pad_integral+0x1a8>
10008040:	010d2603          	lw	a2,16(s10)
10008044:	8562                	mv	a0,s8
10008046:	85de                	mv	a1,s7
10008048:	9602                	jalr	a2
1000804a:	d96d                	beqz	a0,1000803c <core::fmt::Formatter::pad_integral+0x196>
1000804c:	b781                	j	10007f8c <core::fmt::Formatter::pad_integral+0xe6>
1000804e:	8562                	mv	a0,s8
10008050:	85ea                	mv	a1,s10
10008052:	8656                	mv	a2,s5
10008054:	86da                	mv	a3,s6
10008056:	8752                	mv	a4,s4
10008058:	00000097          	auipc	ra,0x0
1000805c:	06e080e7          	jalr	110(ra) # 100080c6 <core::fmt::Formatter::pad_integral::write_prefix>
10008060:	85aa                	mv	a1,a0
10008062:	4505                	li	a0,1
10008064:	f58d                	bnez	a1,10007f8e <core::fmt::Formatter::pad_integral+0xe8>
10008066:	00cd2683          	lw	a3,12(s10)
1000806a:	8562                	mv	a0,s8
1000806c:	85ca                	mv	a1,s2
1000806e:	864e                	mv	a2,s3
10008070:	9682                	jalr	a3
10008072:	85aa                	mv	a1,a0
10008074:	4505                	li	a0,1
10008076:	fd81                	bnez	a1,10007f8e <core::fmt::Formatter::pad_integral+0xe8>
10008078:	41900933          	neg	s2,s9
1000807c:	59fd                	li	s3,-1
1000807e:	54fd                	li	s1,-1
10008080:	00990533          	add	a0,s2,s1
10008084:	03350e63          	beq	a0,s3,100080c0 <core::fmt::Formatter::pad_integral+0x21a>
10008088:	010d2603          	lw	a2,16(s10)
1000808c:	8562                	mv	a0,s8
1000808e:	85de                	mv	a1,s7
10008090:	9602                	jalr	a2
10008092:	0485                	addi	s1,s1,1
10008094:	d575                	beqz	a0,10008080 <core::fmt::Formatter::pad_integral+0x1da>
10008096:	0194b533          	sltu	a0,s1,s9
1000809a:	bdd5                	j	10007f8e <core::fmt::Formatter::pad_integral+0xe8>
1000809c:	00cd2683          	lw	a3,12(s10)
100080a0:	855e                	mv	a0,s7
100080a2:	85ca                	mv	a1,s2
100080a4:	864e                	mv	a2,s3
100080a6:	9682                	jalr	a3
100080a8:	85aa                	mv	a1,a0
100080aa:	4505                	li	a0,1
100080ac:	ee0591e3          	bnez	a1,10007f8e <core::fmt::Formatter::pad_integral+0xe8>
100080b0:	4501                	li	a0,0
100080b2:	014da823          	sw	s4,16(s11)
100080b6:	fc842583          	lw	a1,-56(s0)
100080ba:	00bd8c23          	sb	a1,24(s11)
100080be:	bdc1                	j	10007f8e <core::fmt::Formatter::pad_integral+0xe8>
100080c0:	019cb533          	sltu	a0,s9,s9
100080c4:	b5e9                	j	10007f8e <core::fmt::Formatter::pad_integral+0xe8>

100080c6 <core::fmt::Formatter::pad_integral::write_prefix>:
100080c6:	1101                	addi	sp,sp,-32
100080c8:	ce06                	sw	ra,28(sp)
100080ca:	cc22                	sw	s0,24(sp)
100080cc:	ca26                	sw	s1,20(sp)
100080ce:	c84a                	sw	s2,16(sp)
100080d0:	c64e                	sw	s3,12(sp)
100080d2:	c452                	sw	s4,8(sp)
100080d4:	1000                	addi	s0,sp,32
100080d6:	893a                	mv	s2,a4
100080d8:	8a36                	mv	s4,a3
100080da:	89ae                	mv	s3,a1
100080dc:	001105b7          	lui	a1,0x110
100080e0:	00b60c63          	beq	a2,a1,100080f8 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
100080e4:	0109a683          	lw	a3,16(s3)
100080e8:	84aa                	mv	s1,a0
100080ea:	85b2                	mv	a1,a2
100080ec:	9682                	jalr	a3
100080ee:	85aa                	mv	a1,a0
100080f0:	8526                	mv	a0,s1
100080f2:	c199                	beqz	a1,100080f8 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
100080f4:	4505                	li	a0,1
100080f6:	a005                	j	10008116 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
100080f8:	000a0e63          	beqz	s4,10008114 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
100080fc:	00c9a783          	lw	a5,12(s3)
10008100:	85d2                	mv	a1,s4
10008102:	864a                	mv	a2,s2
10008104:	40f2                	lw	ra,28(sp)
10008106:	4462                	lw	s0,24(sp)
10008108:	44d2                	lw	s1,20(sp)
1000810a:	4942                	lw	s2,16(sp)
1000810c:	49b2                	lw	s3,12(sp)
1000810e:	4a22                	lw	s4,8(sp)
10008110:	6105                	addi	sp,sp,32
10008112:	8782                	jr	a5
10008114:	4501                	li	a0,0
10008116:	40f2                	lw	ra,28(sp)
10008118:	4462                	lw	s0,24(sp)
1000811a:	44d2                	lw	s1,20(sp)
1000811c:	4942                	lw	s2,16(sp)
1000811e:	49b2                	lw	s3,12(sp)
10008120:	4a22                	lw	s4,8(sp)
10008122:	6105                	addi	sp,sp,32
10008124:	8082                	ret

10008126 <core::fmt::Formatter::pad>:
10008126:	7179                	addi	sp,sp,-48
10008128:	d606                	sw	ra,44(sp)
1000812a:	d422                	sw	s0,40(sp)
1000812c:	d226                	sw	s1,36(sp)
1000812e:	d04a                	sw	s2,32(sp)
10008130:	ce4e                	sw	s3,28(sp)
10008132:	cc52                	sw	s4,24(sp)
10008134:	ca56                	sw	s5,20(sp)
10008136:	c85a                	sw	s6,16(sp)
10008138:	c65e                	sw	s7,12(sp)
1000813a:	1800                	addi	s0,sp,48
1000813c:	8bb2                	mv	s7,a2
1000813e:	00052983          	lw	s3,0(a0)
10008142:	4510                	lw	a2,8(a0)
10008144:	00c9e6b3          	or	a3,s3,a2
10008148:	892e                	mv	s2,a1
1000814a:	cae1                	beqz	a3,1000821a <core::fmt::Formatter::pad+0xf4>
1000814c:	8a05                	andi	a2,a2,1
1000814e:	ca39                	beqz	a2,100081a4 <core::fmt::Formatter::pad+0x7e>
10008150:	454c                	lw	a1,12(a0)
10008152:	c9d9                	beqz	a1,100081e8 <core::fmt::Formatter::pad+0xc2>
10008154:	017906b3          	add	a3,s2,s7
10008158:	0e000893          	li	a7,224
1000815c:	0f000813          	li	a6,240
10008160:	862e                	mv	a2,a1
10008162:	87ca                	mv	a5,s2
10008164:	4b81                	li	s7,0
10008166:	a811                	j	1000817a <core::fmt::Formatter::pad+0x54>
10008168:	00178713          	addi	a4,a5,1
1000816c:	417787b3          	sub	a5,a5,s7
10008170:	167d                	addi	a2,a2,-1
10008172:	40f70bb3          	sub	s7,a4,a5
10008176:	87ba                	mv	a5,a4
10008178:	ca35                	beqz	a2,100081ec <core::fmt::Formatter::pad+0xc6>
1000817a:	06d78963          	beq	a5,a3,100081ec <core::fmt::Formatter::pad+0xc6>
1000817e:	00078703          	lb	a4,0(a5)
10008182:	fe0753e3          	bgez	a4,10008168 <core::fmt::Formatter::pad+0x42>
10008186:	0ff77713          	zext.b	a4,a4
1000818a:	01176763          	bltu	a4,a7,10008198 <core::fmt::Formatter::pad+0x72>
1000818e:	01076863          	bltu	a4,a6,1000819e <core::fmt::Formatter::pad+0x78>
10008192:	00478713          	addi	a4,a5,4
10008196:	bfd9                	j	1000816c <core::fmt::Formatter::pad+0x46>
10008198:	00278713          	addi	a4,a5,2
1000819c:	bfc1                	j	1000816c <core::fmt::Formatter::pad+0x46>
1000819e:	00378713          	addi	a4,a5,3
100081a2:	b7e9                	j	1000816c <core::fmt::Formatter::pad+0x46>
100081a4:	45c1                	li	a1,16
100081a6:	02bbf563          	bgeu	s7,a1,100081d0 <core::fmt::Formatter::pad+0xaa>
100081aa:	4581                	li	a1,0
100081ac:	000b8f63          	beqz	s7,100081ca <core::fmt::Formatter::pad+0xa4>
100081b0:	01790633          	add	a2,s2,s7
100081b4:	86ca                	mv	a3,s2
100081b6:	00068703          	lb	a4,0(a3)
100081ba:	0685                	addi	a3,a3,1
100081bc:	fc072713          	slti	a4,a4,-64
100081c0:	00174713          	xori	a4,a4,1
100081c4:	95ba                	add	a1,a1,a4
100081c6:	fec698e3          	bne	a3,a2,100081b6 <core::fmt::Formatter::pad+0x90>
100081ca:	02099463          	bnez	s3,100081f2 <core::fmt::Formatter::pad+0xcc>
100081ce:	a0b1                	j	1000821a <core::fmt::Formatter::pad+0xf4>
100081d0:	84aa                	mv	s1,a0
100081d2:	854a                	mv	a0,s2
100081d4:	85de                	mv	a1,s7
100081d6:	00000097          	auipc	ra,0x0
100081da:	7a8080e7          	jalr	1960(ra) # 1000897e <core::str::count::do_count_chars>
100081de:	85aa                	mv	a1,a0
100081e0:	8526                	mv	a0,s1
100081e2:	00099863          	bnez	s3,100081f2 <core::fmt::Formatter::pad+0xcc>
100081e6:	a815                	j	1000821a <core::fmt::Formatter::pad+0xf4>
100081e8:	4b81                	li	s7,0
100081ea:	4601                	li	a2,0
100081ec:	8d91                	sub	a1,a1,a2
100081ee:	02098663          	beqz	s3,1000821a <core::fmt::Formatter::pad+0xf4>
100081f2:	4154                	lw	a3,4(a0)
100081f4:	02d5f363          	bgeu	a1,a3,1000821a <core::fmt::Formatter::pad+0xf4>
100081f8:	01854603          	lbu	a2,24(a0)
100081fc:	ffd60713          	addi	a4,a2,-3
10008200:	00173713          	seqz	a4,a4
10008204:	177d                	addi	a4,a4,-1
10008206:	8e79                	and	a2,a2,a4
10008208:	40b68ab3          	sub	s5,a3,a1
1000820c:	ce05                	beqz	a2,10008244 <core::fmt::Formatter::pad+0x11e>
1000820e:	4585                	li	a1,1
10008210:	02b61563          	bne	a2,a1,1000823a <core::fmt::Formatter::pad+0x114>
10008214:	8656                	mv	a2,s5
10008216:	4a81                	li	s5,0
10008218:	a035                	j	10008244 <core::fmt::Formatter::pad+0x11e>
1000821a:	510c                	lw	a1,32(a0)
1000821c:	4d48                	lw	a0,28(a0)
1000821e:	45dc                	lw	a5,12(a1)
10008220:	85ca                	mv	a1,s2
10008222:	865e                	mv	a2,s7
10008224:	50b2                	lw	ra,44(sp)
10008226:	5422                	lw	s0,40(sp)
10008228:	5492                	lw	s1,36(sp)
1000822a:	5902                	lw	s2,32(sp)
1000822c:	49f2                	lw	s3,28(sp)
1000822e:	4a62                	lw	s4,24(sp)
10008230:	4ad2                	lw	s5,20(sp)
10008232:	4b42                	lw	s6,16(sp)
10008234:	4bb2                	lw	s7,12(sp)
10008236:	6145                	addi	sp,sp,48
10008238:	8782                	jr	a5
1000823a:	001ad613          	srli	a2,s5,0x1
1000823e:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc889d>
10008240:	001ada93          	srli	s5,s5,0x1
10008244:	01052983          	lw	s3,16(a0)
10008248:	01c52a03          	lw	s4,28(a0)
1000824c:	02052b03          	lw	s6,32(a0)
10008250:	00160493          	addi	s1,a2,1
10008254:	14fd                	addi	s1,s1,-1
10008256:	c881                	beqz	s1,10008266 <core::fmt::Formatter::pad+0x140>
10008258:	010b2603          	lw	a2,16(s6)
1000825c:	8552                	mv	a0,s4
1000825e:	85ce                	mv	a1,s3
10008260:	9602                	jalr	a2
10008262:	d96d                	beqz	a0,10008254 <core::fmt::Formatter::pad+0x12e>
10008264:	a801                	j	10008274 <core::fmt::Formatter::pad+0x14e>
10008266:	00cb2683          	lw	a3,12(s6)
1000826a:	8552                	mv	a0,s4
1000826c:	85ca                	mv	a1,s2
1000826e:	865e                	mv	a2,s7
10008270:	9682                	jalr	a3
10008272:	c119                	beqz	a0,10008278 <core::fmt::Formatter::pad+0x152>
10008274:	4505                	li	a0,1
10008276:	a025                	j	1000829e <core::fmt::Formatter::pad+0x178>
10008278:	41500933          	neg	s2,s5
1000827c:	5bfd                	li	s7,-1
1000827e:	54fd                	li	s1,-1
10008280:	00990533          	add	a0,s2,s1
10008284:	01750a63          	beq	a0,s7,10008298 <core::fmt::Formatter::pad+0x172>
10008288:	010b2603          	lw	a2,16(s6)
1000828c:	8552                	mv	a0,s4
1000828e:	85ce                	mv	a1,s3
10008290:	9602                	jalr	a2
10008292:	0485                	addi	s1,s1,1
10008294:	d575                	beqz	a0,10008280 <core::fmt::Formatter::pad+0x15a>
10008296:	a011                	j	1000829a <core::fmt::Formatter::pad+0x174>
10008298:	84d6                	mv	s1,s5
1000829a:	0154b533          	sltu	a0,s1,s5
1000829e:	50b2                	lw	ra,44(sp)
100082a0:	5422                	lw	s0,40(sp)
100082a2:	5492                	lw	s1,36(sp)
100082a4:	5902                	lw	s2,32(sp)
100082a6:	49f2                	lw	s3,28(sp)
100082a8:	4a62                	lw	s4,24(sp)
100082aa:	4ad2                	lw	s5,20(sp)
100082ac:	4b42                	lw	s6,16(sp)
100082ae:	4bb2                	lw	s7,12(sp)
100082b0:	6145                	addi	sp,sp,48
100082b2:	8082                	ret

100082b4 <core::fmt::Formatter::write_str>:
100082b4:	1141                	addi	sp,sp,-16
100082b6:	c606                	sw	ra,12(sp)
100082b8:	c422                	sw	s0,8(sp)
100082ba:	0800                	addi	s0,sp,16
100082bc:	5114                	lw	a3,32(a0)
100082be:	4d48                	lw	a0,28(a0)
100082c0:	46dc                	lw	a5,12(a3)
100082c2:	40b2                	lw	ra,12(sp)
100082c4:	4422                	lw	s0,8(sp)
100082c6:	0141                	addi	sp,sp,16
100082c8:	8782                	jr	a5

100082ca <core::fmt::Formatter::debug_struct_field2_finish>:
100082ca:	7139                	addi	sp,sp,-64
100082cc:	de06                	sw	ra,60(sp)
100082ce:	dc22                	sw	s0,56(sp)
100082d0:	da26                	sw	s1,52(sp)
100082d2:	d84a                	sw	s2,48(sp)
100082d4:	d64e                	sw	s3,44(sp)
100082d6:	d452                	sw	s4,40(sp)
100082d8:	d256                	sw	s5,36(sp)
100082da:	d05a                	sw	s6,32(sp)
100082dc:	ce5e                	sw	s7,28(sp)
100082de:	cc62                	sw	s8,24(sp)
100082e0:	ca66                	sw	s9,20(sp)
100082e2:	0080                	addi	s0,sp,64
100082e4:	8946                	mv	s2,a7
100082e6:	89c2                	mv	s3,a6
100082e8:	8a3e                	mv	s4,a5
100082ea:	8aba                	mv	s5,a4
100082ec:	8b36                	mv	s6,a3
100082ee:	84aa                	mv	s1,a0
100082f0:	4d48                	lw	a0,28(a0)
100082f2:	5094                	lw	a3,32(s1)
100082f4:	00042b83          	lw	s7,0(s0)
100082f8:	00442c03          	lw	s8,4(s0)
100082fc:	00842c83          	lw	s9,8(s0)
10008300:	46d4                	lw	a3,12(a3)
10008302:	9682                	jalr	a3
10008304:	fc942623          	sw	s1,-52(s0)
10008308:	fca40823          	sb	a0,-48(s0)
1000830c:	fc0408a3          	sb	zero,-47(s0)
10008310:	fcc40513          	addi	a0,s0,-52
10008314:	85da                	mv	a1,s6
10008316:	8656                	mv	a2,s5
10008318:	86d2                	mv	a3,s4
1000831a:	874e                	mv	a4,s3
1000831c:	00000097          	auipc	ra,0x0
10008320:	812080e7          	jalr	-2030(ra) # 10007b2e <core::fmt::builders::DebugStruct::field>
10008324:	fcc40513          	addi	a0,s0,-52
10008328:	85ca                	mv	a1,s2
1000832a:	865e                	mv	a2,s7
1000832c:	86e2                	mv	a3,s8
1000832e:	8766                	mv	a4,s9
10008330:	fffff097          	auipc	ra,0xfffff
10008334:	7fe080e7          	jalr	2046(ra) # 10007b2e <core::fmt::builders::DebugStruct::field>
10008338:	fd044583          	lbu	a1,-48(s0)
1000833c:	fd144603          	lbu	a2,-47(s0)
10008340:	00b66533          	or	a0,a2,a1
10008344:	ca1d                	beqz	a2,1000837a <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
10008346:	8985                	andi	a1,a1,1
10008348:	e98d                	bnez	a1,1000837a <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
1000834a:	fcc42503          	lw	a0,-52(s0)
1000834e:	01454583          	lbu	a1,20(a0)
10008352:	8991                	andi	a1,a1,4
10008354:	e991                	bnez	a1,10008368 <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
10008356:	510c                	lw	a1,32(a0)
10008358:	4d48                	lw	a0,28(a0)
1000835a:	45d4                	lw	a3,12(a1)
1000835c:	1000b5b7          	lui	a1,0x1000b
10008360:	71f58593          	addi	a1,a1,1823 # 1000b71f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10008364:	4609                	li	a2,2
10008366:	a809                	j	10008378 <core::fmt::Formatter::debug_struct_field2_finish+0xae>
10008368:	510c                	lw	a1,32(a0)
1000836a:	4d48                	lw	a0,28(a0)
1000836c:	45d4                	lw	a3,12(a1)
1000836e:	1000b5b7          	lui	a1,0x1000b
10008372:	71e58593          	addi	a1,a1,1822 # 1000b71e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10008376:	4605                	li	a2,1
10008378:	9682                	jalr	a3
1000837a:	8905                	andi	a0,a0,1
1000837c:	50f2                	lw	ra,60(sp)
1000837e:	5462                	lw	s0,56(sp)
10008380:	54d2                	lw	s1,52(sp)
10008382:	5942                	lw	s2,48(sp)
10008384:	59b2                	lw	s3,44(sp)
10008386:	5a22                	lw	s4,40(sp)
10008388:	5a92                	lw	s5,36(sp)
1000838a:	5b02                	lw	s6,32(sp)
1000838c:	4bf2                	lw	s7,28(sp)
1000838e:	4c62                	lw	s8,24(sp)
10008390:	4cd2                	lw	s9,20(sp)
10008392:	6121                	addi	sp,sp,64
10008394:	8082                	ret

10008396 <core::fmt::Formatter::debug_struct_field3_finish>:
10008396:	715d                	addi	sp,sp,-80
10008398:	c686                	sw	ra,76(sp)
1000839a:	c4a2                	sw	s0,72(sp)
1000839c:	c2a6                	sw	s1,68(sp)
1000839e:	c0ca                	sw	s2,64(sp)
100083a0:	de4e                	sw	s3,60(sp)
100083a2:	dc52                	sw	s4,56(sp)
100083a4:	da56                	sw	s5,52(sp)
100083a6:	d85a                	sw	s6,48(sp)
100083a8:	d65e                	sw	s7,44(sp)
100083aa:	d462                	sw	s8,40(sp)
100083ac:	d266                	sw	s9,36(sp)
100083ae:	d06a                	sw	s10,32(sp)
100083b0:	ce6e                	sw	s11,28(sp)
100083b2:	0880                	addi	s0,sp,80
100083b4:	fd142023          	sw	a7,-64(s0)
100083b8:	89c2                	mv	s3,a6
100083ba:	8a3e                	mv	s4,a5
100083bc:	8aba                	mv	s5,a4
100083be:	8b36                	mv	s6,a3
100083c0:	84aa                	mv	s1,a0
100083c2:	4448                	lw	a0,12(s0)
100083c4:	faa42e23          	sw	a0,-68(s0)
100083c8:	01042c03          	lw	s8,16(s0)
100083cc:	01442c83          	lw	s9,20(s0)
100083d0:	01842d03          	lw	s10,24(s0)
100083d4:	4cc8                	lw	a0,28(s1)
100083d6:	5094                	lw	a3,32(s1)
100083d8:	00042d83          	lw	s11,0(s0)
100083dc:	00442903          	lw	s2,4(s0)
100083e0:	00842b83          	lw	s7,8(s0)
100083e4:	46d4                	lw	a3,12(a3)
100083e6:	9682                	jalr	a3
100083e8:	fc942223          	sw	s1,-60(s0)
100083ec:	fca40423          	sb	a0,-56(s0)
100083f0:	fc0404a3          	sb	zero,-55(s0)
100083f4:	fc440513          	addi	a0,s0,-60
100083f8:	85da                	mv	a1,s6
100083fa:	8656                	mv	a2,s5
100083fc:	86d2                	mv	a3,s4
100083fe:	874e                	mv	a4,s3
10008400:	fffff097          	auipc	ra,0xfffff
10008404:	72e080e7          	jalr	1838(ra) # 10007b2e <core::fmt::builders::DebugStruct::field>
10008408:	fc440513          	addi	a0,s0,-60
1000840c:	fc042583          	lw	a1,-64(s0)
10008410:	866e                	mv	a2,s11
10008412:	86ca                	mv	a3,s2
10008414:	875e                	mv	a4,s7
10008416:	fffff097          	auipc	ra,0xfffff
1000841a:	718080e7          	jalr	1816(ra) # 10007b2e <core::fmt::builders::DebugStruct::field>
1000841e:	fc440513          	addi	a0,s0,-60
10008422:	fbc42583          	lw	a1,-68(s0)
10008426:	8662                	mv	a2,s8
10008428:	86e6                	mv	a3,s9
1000842a:	876a                	mv	a4,s10
1000842c:	fffff097          	auipc	ra,0xfffff
10008430:	702080e7          	jalr	1794(ra) # 10007b2e <core::fmt::builders::DebugStruct::field>
10008434:	fc844583          	lbu	a1,-56(s0)
10008438:	fc944603          	lbu	a2,-55(s0)
1000843c:	00b66533          	or	a0,a2,a1
10008440:	ca1d                	beqz	a2,10008476 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10008442:	8985                	andi	a1,a1,1
10008444:	e98d                	bnez	a1,10008476 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10008446:	fc442503          	lw	a0,-60(s0)
1000844a:	01454583          	lbu	a1,20(a0)
1000844e:	8991                	andi	a1,a1,4
10008450:	e991                	bnez	a1,10008464 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
10008452:	510c                	lw	a1,32(a0)
10008454:	4d48                	lw	a0,28(a0)
10008456:	45d4                	lw	a3,12(a1)
10008458:	1000b5b7          	lui	a1,0x1000b
1000845c:	71f58593          	addi	a1,a1,1823 # 1000b71f <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10008460:	4609                	li	a2,2
10008462:	a809                	j	10008474 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
10008464:	510c                	lw	a1,32(a0)
10008466:	4d48                	lw	a0,28(a0)
10008468:	45d4                	lw	a3,12(a1)
1000846a:	1000b5b7          	lui	a1,0x1000b
1000846e:	71e58593          	addi	a1,a1,1822 # 1000b71e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10008472:	4605                	li	a2,1
10008474:	9682                	jalr	a3
10008476:	8905                	andi	a0,a0,1
10008478:	40b6                	lw	ra,76(sp)
1000847a:	4426                	lw	s0,72(sp)
1000847c:	4496                	lw	s1,68(sp)
1000847e:	4906                	lw	s2,64(sp)
10008480:	59f2                	lw	s3,60(sp)
10008482:	5a62                	lw	s4,56(sp)
10008484:	5ad2                	lw	s5,52(sp)
10008486:	5b42                	lw	s6,48(sp)
10008488:	5bb2                	lw	s7,44(sp)
1000848a:	5c22                	lw	s8,40(sp)
1000848c:	5c92                	lw	s9,36(sp)
1000848e:	5d02                	lw	s10,32(sp)
10008490:	4df2                	lw	s11,28(sp)
10008492:	6161                	addi	sp,sp,80
10008494:	8082                	ret

10008496 <core::fmt::Formatter::debug_tuple_field1_finish>:
10008496:	711d                	addi	sp,sp,-96
10008498:	ce86                	sw	ra,92(sp)
1000849a:	cca2                	sw	s0,88(sp)
1000849c:	caa6                	sw	s1,84(sp)
1000849e:	c8ca                	sw	s2,80(sp)
100084a0:	c6ce                	sw	s3,76(sp)
100084a2:	c4d2                	sw	s4,72(sp)
100084a4:	c2d6                	sw	s5,68(sp)
100084a6:	c0da                	sw	s6,64(sp)
100084a8:	de5e                	sw	s7,60(sp)
100084aa:	dc62                	sw	s8,56(sp)
100084ac:	1080                	addi	s0,sp,96
100084ae:	8aba                	mv	s5,a4
100084b0:	8a36                	mv	s4,a3
100084b2:	8932                	mv	s2,a2
100084b4:	8b2a                	mv	s6,a0
100084b6:	02052b83          	lw	s7,32(a0)
100084ba:	01c52c03          	lw	s8,28(a0)
100084be:	00cba483          	lw	s1,12(s7)
100084c2:	8562                	mv	a0,s8
100084c4:	9482                	jalr	s1
100084c6:	4985                	li	s3,1
100084c8:	cd11                	beqz	a0,100084e4 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
100084ca:	854e                	mv	a0,s3
100084cc:	40f6                	lw	ra,92(sp)
100084ce:	4466                	lw	s0,88(sp)
100084d0:	44d6                	lw	s1,84(sp)
100084d2:	4946                	lw	s2,80(sp)
100084d4:	49b6                	lw	s3,76(sp)
100084d6:	4a26                	lw	s4,72(sp)
100084d8:	4a96                	lw	s5,68(sp)
100084da:	4b06                	lw	s6,64(sp)
100084dc:	5bf2                	lw	s7,60(sp)
100084de:	5c62                	lw	s8,56(sp)
100084e0:	6125                	addi	sp,sp,96
100084e2:	8082                	ret
100084e4:	014b4503          	lbu	a0,20(s6)
100084e8:	8911                	andi	a0,a0,4
100084ea:	e10d                	bnez	a0,1000850c <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
100084ec:	1000b5b7          	lui	a1,0x1000b
100084f0:	72158593          	addi	a1,a1,1825 # 1000b721 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
100084f4:	4605                	li	a2,1
100084f6:	4985                	li	s3,1
100084f8:	8562                	mv	a0,s8
100084fa:	9482                	jalr	s1
100084fc:	f579                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100084fe:	00caa603          	lw	a2,12(s5)
10008502:	8552                	mv	a0,s4
10008504:	85da                	mv	a1,s6
10008506:	9602                	jalr	a2
10008508:	f169                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000850a:	a869                	j	100085a4 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
1000850c:	1000b5b7          	lui	a1,0x1000b
10008510:	72258593          	addi	a1,a1,1826 # 1000b722 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
10008514:	4609                	li	a2,2
10008516:	8562                	mv	a0,s8
10008518:	9482                	jalr	s1
1000851a:	f945                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000851c:	4985                	li	s3,1
1000851e:	fb340813          	addi	a6,s0,-77
10008522:	000b2583          	lw	a1,0(s6)
10008526:	004b2603          	lw	a2,4(s6)
1000852a:	008b2683          	lw	a3,8(s6)
1000852e:	00cb2703          	lw	a4,12(s6)
10008532:	010b2783          	lw	a5,16(s6)
10008536:	014b2483          	lw	s1,20(s6)
1000853a:	018b2503          	lw	a0,24(s6)
1000853e:	fb842223          	sw	s8,-92(s0)
10008542:	fb742423          	sw	s7,-88(s0)
10008546:	fb042623          	sw	a6,-84(s0)
1000854a:	fa440813          	addi	a6,s0,-92
1000854e:	fab42a23          	sw	a1,-76(s0)
10008552:	fac42c23          	sw	a2,-72(s0)
10008556:	fad42e23          	sw	a3,-68(s0)
1000855a:	fce42023          	sw	a4,-64(s0)
1000855e:	1000b5b7          	lui	a1,0x1000b
10008562:	6fc58593          	addi	a1,a1,1788 # 1000b6fc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10008566:	00caa603          	lw	a2,12(s5)
1000856a:	fb3409a3          	sb	s3,-77(s0)
1000856e:	fcf42223          	sw	a5,-60(s0)
10008572:	fc942423          	sw	s1,-56(s0)
10008576:	fca42623          	sw	a0,-52(s0)
1000857a:	fd042823          	sw	a6,-48(s0)
1000857e:	fcb42a23          	sw	a1,-44(s0)
10008582:	fb440593          	addi	a1,s0,-76
10008586:	8552                	mv	a0,s4
10008588:	9602                	jalr	a2
1000858a:	f121                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000858c:	fd442583          	lw	a1,-44(s0)
10008590:	fd042503          	lw	a0,-48(s0)
10008594:	45d4                	lw	a3,12(a1)
10008596:	1000b5b7          	lui	a1,0x1000b
1000859a:	71c58593          	addi	a1,a1,1820 # 1000b71c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
1000859e:	4609                	li	a2,2
100085a0:	9682                	jalr	a3
100085a2:	f505                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100085a4:	02091363          	bnez	s2,100085ca <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
100085a8:	014b4503          	lbu	a0,20(s6)
100085ac:	8911                	andi	a0,a0,4
100085ae:	ed11                	bnez	a0,100085ca <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
100085b0:	020b2583          	lw	a1,32(s6)
100085b4:	01cb2503          	lw	a0,28(s6)
100085b8:	45d4                	lw	a3,12(a1)
100085ba:	1000b5b7          	lui	a1,0x1000b
100085be:	72458593          	addi	a1,a1,1828 # 1000b724 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
100085c2:	4605                	li	a2,1
100085c4:	4985                	li	s3,1
100085c6:	9682                	jalr	a3
100085c8:	f109                	bnez	a0,100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100085ca:	020b2583          	lw	a1,32(s6)
100085ce:	01cb2503          	lw	a0,28(s6)
100085d2:	45d4                	lw	a3,12(a1)
100085d4:	1000b5b7          	lui	a1,0x1000b
100085d8:	63458593          	addi	a1,a1,1588 # 1000b634 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
100085dc:	4605                	li	a2,1
100085de:	9682                	jalr	a3
100085e0:	89aa                	mv	s3,a0
100085e2:	b5e5                	j	100084ca <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

100085e4 <<str as core::fmt::Debug>::fmt>:
100085e4:	711d                	addi	sp,sp,-96
100085e6:	ce86                	sw	ra,92(sp)
100085e8:	cca2                	sw	s0,88(sp)
100085ea:	caa6                	sw	s1,84(sp)
100085ec:	c8ca                	sw	s2,80(sp)
100085ee:	c6ce                	sw	s3,76(sp)
100085f0:	c4d2                	sw	s4,72(sp)
100085f2:	c2d6                	sw	s5,68(sp)
100085f4:	c0da                	sw	s6,64(sp)
100085f6:	de5e                	sw	s7,60(sp)
100085f8:	dc62                	sw	s8,56(sp)
100085fa:	da66                	sw	s9,52(sp)
100085fc:	d86a                	sw	s10,48(sp)
100085fe:	d66e                	sw	s11,44(sp)
10008600:	1080                	addi	s0,sp,96
10008602:	8aae                	mv	s5,a1
10008604:	5204                	lw	s1,32(a2)
10008606:	01c62a03          	lw	s4,28(a2)
1000860a:	0104ac83          	lw	s9,16(s1)
1000860e:	8c2a                	mv	s8,a0
10008610:	02200593          	li	a1,34
10008614:	8552                	mv	a0,s4
10008616:	9c82                	jalr	s9
10008618:	4905                	li	s2,1
1000861a:	24051f63          	bnez	a0,10008878 <<str as core::fmt::Debug>::fmt+0x294>
1000861e:	200a8d63          	beqz	s5,10008838 <<str as core::fmt::Debug>::fmt+0x254>
10008622:	fa942823          	sw	s1,-80(s0)
10008626:	4b81                	li	s7,0
10008628:	4981                	li	s3,0
1000862a:	41500533          	neg	a0,s5
1000862e:	faa42423          	sw	a0,-88(s0)
10008632:	fa100d93          	li	s11,-95
10008636:	6541                	lui	a0,0x10
10008638:	02200b13          	li	s6,34
1000863c:	0505                	addi	a0,a0,1 # 10001 <.Ldebug_info0+0xd72>
1000863e:	faa42c23          	sw	a0,-72(s0)
10008642:	05c00913          	li	s2,92
10008646:	fb842a23          	sw	s8,-76(s0)
1000864a:	86d6                	mv	a3,s5
1000864c:	a819                	j	10008662 <<str as core::fmt::Debug>::fmt+0x7e>
1000864e:	4505                	li	a0,1
10008650:	954e                	add	a0,a0,s3
10008652:	fbc42583          	lw	a1,-68(s0)
10008656:	418586b3          	sub	a3,a1,s8
1000865a:	01a509b3          	add	s3,a0,s10
1000865e:	22068d63          	beqz	a3,10008898 <<str as core::fmt::Debug>::fmt+0x2b4>
10008662:	4d01                	li	s10,0
10008664:	00dc07b3          	add	a5,s8,a3
10008668:	40d005b3          	neg	a1,a3
1000866c:	01ac0533          	add	a0,s8,s10
10008670:	00054603          	lbu	a2,0(a0)
10008674:	f8160713          	addi	a4,a2,-127
10008678:	01b76b63          	bltu	a4,s11,1000868e <<str as core::fmt::Debug>::fmt+0xaa>
1000867c:	01660963          	beq	a2,s6,1000868e <<str as core::fmt::Debug>::fmt+0xaa>
10008680:	01260763          	beq	a2,s2,1000868e <<str as core::fmt::Debug>::fmt+0xaa>
10008684:	0d05                	addi	s10,s10,1
10008686:	01a58533          	add	a0,a1,s10
1000868a:	f16d                	bnez	a0,1000866c <<str as core::fmt::Debug>::fmt+0x88>
1000868c:	a249                	j	1000880e <<str as core::fmt::Debug>::fmt+0x22a>
1000868e:	faf42e23          	sw	a5,-68(s0)
10008692:	00050583          	lb	a1,0(a0)
10008696:	00150c13          	addi	s8,a0,1
1000869a:	0ff5f493          	zext.b	s1,a1
1000869e:	0405df63          	bgez	a1,100086fc <<str as core::fmt::Debug>::fmt+0x118>
100086a2:	000c4603          	lbu	a2,0(s8)
100086a6:	01f4f593          	andi	a1,s1,31
100086aa:	00250c13          	addi	s8,a0,2
100086ae:	03f67693          	andi	a3,a2,63
100086b2:	0e000613          	li	a2,224
100086b6:	02c4eb63          	bltu	s1,a2,100086ec <<str as core::fmt::Debug>::fmt+0x108>
100086ba:	000c4703          	lbu	a4,0(s8)
100086be:	00350613          	addi	a2,a0,3
100086c2:	069a                	slli	a3,a3,0x6
100086c4:	03f77713          	andi	a4,a4,63
100086c8:	8ed9                	or	a3,a3,a4
100086ca:	0f000713          	li	a4,240
100086ce:	02e4e363          	bltu	s1,a4,100086f4 <<str as core::fmt::Debug>::fmt+0x110>
100086d2:	00450c13          	addi	s8,a0,4
100086d6:	00064503          	lbu	a0,0(a2)
100086da:	05f6                	slli	a1,a1,0x1d
100086dc:	81ad                	srli	a1,a1,0xb
100086de:	069a                	slli	a3,a3,0x6
100086e0:	03f57513          	andi	a0,a0,63
100086e4:	8d4d                	or	a0,a0,a1
100086e6:	00a6e4b3          	or	s1,a3,a0
100086ea:	a809                	j	100086fc <<str as core::fmt::Debug>::fmt+0x118>
100086ec:	059a                	slli	a1,a1,0x6
100086ee:	00d5e4b3          	or	s1,a1,a3
100086f2:	a029                	j	100086fc <<str as core::fmt::Debug>::fmt+0x118>
100086f4:	05b2                	slli	a1,a1,0xc
100086f6:	00b6e4b3          	or	s1,a3,a1
100086fa:	8c32                	mv	s8,a2
100086fc:	fc040513          	addi	a0,s0,-64
10008700:	85a6                	mv	a1,s1
10008702:	fb842603          	lw	a2,-72(s0)
10008706:	fffff097          	auipc	ra,0xfffff
1000870a:	c7e080e7          	jalr	-898(ra) # 10007384 <core::char::methods::<impl char>::escape_debug_ext>
1000870e:	fc044503          	lbu	a0,-64(s0)
10008712:	08000593          	li	a1,128
10008716:	0cb50e63          	beq	a0,a1,100087f2 <<str as core::fmt::Debug>::fmt+0x20e>
1000871a:	fca44503          	lbu	a0,-54(s0)
1000871e:	fcb44583          	lbu	a1,-53(s0)
10008722:	8d89                	sub	a1,a1,a0
10008724:	0ff5f513          	zext.b	a0,a1
10008728:	4585                	li	a1,1
1000872a:	0cb50463          	beq	a0,a1,100087f2 <<str as core::fmt::Debug>::fmt+0x20e>
1000872e:	fb942623          	sw	s9,-84(s0)
10008732:	01a986b3          	add	a3,s3,s10
10008736:	1976e463          	bltu	a3,s7,100088be <<str as core::fmt::Debug>::fmt+0x2da>
1000873a:	fb442583          	lw	a1,-76(s0)
1000873e:	95de                	add	a1,a1,s7
10008740:	000b8d63          	beqz	s7,1000875a <<str as core::fmt::Debug>::fmt+0x176>
10008744:	015bf963          	bgeu	s7,s5,10008756 <<str as core::fmt::Debug>::fmt+0x172>
10008748:	00058503          	lb	a0,0(a1)
1000874c:	fbf00613          	li	a2,-65
10008750:	00a64563          	blt	a2,a0,1000875a <<str as core::fmt::Debug>::fmt+0x176>
10008754:	a2ad                	j	100088be <<str as core::fmt::Debug>::fmt+0x2da>
10008756:	175b9463          	bne	s7,s5,100088be <<str as core::fmt::Debug>::fmt+0x2da>
1000875a:	c29d                	beqz	a3,10008780 <<str as core::fmt::Debug>::fmt+0x19c>
1000875c:	0156fd63          	bgeu	a3,s5,10008776 <<str as core::fmt::Debug>::fmt+0x192>
10008760:	fb442503          	lw	a0,-76(s0)
10008764:	954e                	add	a0,a0,s3
10008766:	956a                	add	a0,a0,s10
10008768:	00050503          	lb	a0,0(a0)
1000876c:	fbf00613          	li	a2,-65
10008770:	00a64863          	blt	a2,a0,10008780 <<str as core::fmt::Debug>::fmt+0x19c>
10008774:	a2a9                	j	100088be <<str as core::fmt::Debug>::fmt+0x2da>
10008776:	fa842503          	lw	a0,-88(s0)
1000877a:	9536                	add	a0,a0,a3
1000877c:	14051163          	bnez	a0,100088be <<str as core::fmt::Debug>::fmt+0x2da>
10008780:	fb042503          	lw	a0,-80(s0)
10008784:	00c52c83          	lw	s9,12(a0)
10008788:	41798633          	sub	a2,s3,s7
1000878c:	966a                	add	a2,a2,s10
1000878e:	8552                	mv	a0,s4
10008790:	9c82                	jalr	s9
10008792:	12051463          	bnez	a0,100088ba <<str as core::fmt::Debug>::fmt+0x2d6>
10008796:	fc044503          	lbu	a0,-64(s0)
1000879a:	08000593          	li	a1,128
1000879e:	00b51a63          	bne	a0,a1,100087b2 <<str as core::fmt::Debug>::fmt+0x1ce>
100087a2:	fc442583          	lw	a1,-60(s0)
100087a6:	8552                	mv	a0,s4
100087a8:	fac42603          	lw	a2,-84(s0)
100087ac:	9602                	jalr	a2
100087ae:	cd09                	beqz	a0,100087c8 <<str as core::fmt::Debug>::fmt+0x1e4>
100087b0:	a229                	j	100088ba <<str as core::fmt::Debug>::fmt+0x2d6>
100087b2:	fca44583          	lbu	a1,-54(s0)
100087b6:	fcb44603          	lbu	a2,-53(s0)
100087ba:	8e0d                	sub	a2,a2,a1
100087bc:	fc040513          	addi	a0,s0,-64
100087c0:	95aa                	add	a1,a1,a0
100087c2:	8552                	mv	a0,s4
100087c4:	9c82                	jalr	s9
100087c6:	e975                	bnez	a0,100088ba <<str as core::fmt::Debug>::fmt+0x2d6>
100087c8:	08000513          	li	a0,128
100087cc:	00a4f463          	bgeu	s1,a0,100087d4 <<str as core::fmt::Debug>::fmt+0x1f0>
100087d0:	4b85                	li	s7,1
100087d2:	a819                	j	100087e8 <<str as core::fmt::Debug>::fmt+0x204>
100087d4:	00b4d513          	srli	a0,s1,0xb
100087d8:	e119                	bnez	a0,100087de <<str as core::fmt::Debug>::fmt+0x1fa>
100087da:	4b89                	li	s7,2
100087dc:	a031                	j	100087e8 <<str as core::fmt::Debug>::fmt+0x204>
100087de:	0104d513          	srli	a0,s1,0x10
100087e2:	00a03bb3          	snez	s7,a0
100087e6:	0b8d                	addi	s7,s7,3
100087e8:	01a98533          	add	a0,s3,s10
100087ec:	9baa                	add	s7,s7,a0
100087ee:	fac42c83          	lw	s9,-84(s0)
100087f2:	08000513          	li	a0,128
100087f6:	e4a4ece3          	bltu	s1,a0,1000864e <<str as core::fmt::Debug>::fmt+0x6a>
100087fa:	00b4d513          	srli	a0,s1,0xb
100087fe:	e119                	bnez	a0,10008804 <<str as core::fmt::Debug>::fmt+0x220>
10008800:	4509                	li	a0,2
10008802:	b5b9                	j	10008650 <<str as core::fmt::Debug>::fmt+0x6c>
10008804:	80c1                	srli	s1,s1,0x10
10008806:	00903533          	snez	a0,s1
1000880a:	050d                	addi	a0,a0,3
1000880c:	b591                	j	10008650 <<str as core::fmt::Debug>::fmt+0x6c>
1000880e:	96ce                	add	a3,a3,s3
10008810:	fb442c03          	lw	s8,-76(s0)
10008814:	0976e863          	bltu	a3,s7,100088a4 <<str as core::fmt::Debug>::fmt+0x2c0>
10008818:	4905                	li	s2,1
1000881a:	fb042483          	lw	s1,-80(s0)
1000881e:	020b8263          	beqz	s7,10008842 <<str as core::fmt::Debug>::fmt+0x25e>
10008822:	015bfe63          	bgeu	s7,s5,1000883e <<str as core::fmt::Debug>::fmt+0x25a>
10008826:	017c0533          	add	a0,s8,s7
1000882a:	00050503          	lb	a0,0(a0)
1000882e:	fbf00593          	li	a1,-65
10008832:	00a5c863          	blt	a1,a0,10008842 <<str as core::fmt::Debug>::fmt+0x25e>
10008836:	a0bd                	j	100088a4 <<str as core::fmt::Debug>::fmt+0x2c0>
10008838:	4681                	li	a3,0
1000883a:	4b81                	li	s7,0
1000883c:	a00d                	j	1000885e <<str as core::fmt::Debug>::fmt+0x27a>
1000883e:	075b9363          	bne	s7,s5,100088a4 <<str as core::fmt::Debug>::fmt+0x2c0>
10008842:	ce91                	beqz	a3,1000885e <<str as core::fmt::Debug>::fmt+0x27a>
10008844:	0156fb63          	bgeu	a3,s5,1000885a <<str as core::fmt::Debug>::fmt+0x276>
10008848:	00dc0533          	add	a0,s8,a3
1000884c:	00050503          	lb	a0,0(a0)
10008850:	fbf00593          	li	a1,-65
10008854:	00a5c563          	blt	a1,a0,1000885e <<str as core::fmt::Debug>::fmt+0x27a>
10008858:	a0b1                	j	100088a4 <<str as core::fmt::Debug>::fmt+0x2c0>
1000885a:	05569563          	bne	a3,s5,100088a4 <<str as core::fmt::Debug>::fmt+0x2c0>
1000885e:	44d8                	lw	a4,12(s1)
10008860:	41768633          	sub	a2,a3,s7
10008864:	017c05b3          	add	a1,s8,s7
10008868:	8552                	mv	a0,s4
1000886a:	9702                	jalr	a4
1000886c:	e511                	bnez	a0,10008878 <<str as core::fmt::Debug>::fmt+0x294>
1000886e:	02200593          	li	a1,34
10008872:	8552                	mv	a0,s4
10008874:	9c82                	jalr	s9
10008876:	892a                	mv	s2,a0
10008878:	854a                	mv	a0,s2
1000887a:	40f6                	lw	ra,92(sp)
1000887c:	4466                	lw	s0,88(sp)
1000887e:	44d6                	lw	s1,84(sp)
10008880:	4946                	lw	s2,80(sp)
10008882:	49b6                	lw	s3,76(sp)
10008884:	4a26                	lw	s4,72(sp)
10008886:	4a96                	lw	s5,68(sp)
10008888:	4b06                	lw	s6,64(sp)
1000888a:	5bf2                	lw	s7,60(sp)
1000888c:	5c62                	lw	s8,56(sp)
1000888e:	5cd2                	lw	s9,52(sp)
10008890:	5d42                	lw	s10,48(sp)
10008892:	5db2                	lw	s11,44(sp)
10008894:	6125                	addi	sp,sp,96
10008896:	8082                	ret
10008898:	01a506b3          	add	a3,a0,s10
1000889c:	fb442c03          	lw	s8,-76(s0)
100088a0:	f776fce3          	bgeu	a3,s7,10008818 <<str as core::fmt::Debug>::fmt+0x234>
100088a4:	1000c737          	lui	a4,0x1000c
100088a8:	81c70713          	addi	a4,a4,-2020 # 1000b81c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
100088ac:	8562                	mv	a0,s8
100088ae:	85d6                	mv	a1,s5
100088b0:	865e                	mv	a2,s7
100088b2:	00000097          	auipc	ra,0x0
100088b6:	260080e7          	jalr	608(ra) # 10008b12 <core::str::slice_error_fail>
100088ba:	4905                	li	s2,1
100088bc:	bf75                	j	10008878 <<str as core::fmt::Debug>::fmt+0x294>
100088be:	1000c737          	lui	a4,0x1000c
100088c2:	80c70713          	addi	a4,a4,-2036 # 1000b80c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
100088c6:	fb442503          	lw	a0,-76(s0)
100088ca:	85d6                	mv	a1,s5
100088cc:	865e                	mv	a2,s7
100088ce:	00000097          	auipc	ra,0x0
100088d2:	244080e7          	jalr	580(ra) # 10008b12 <core::str::slice_error_fail>

100088d6 <<char as core::fmt::Debug>::fmt>:
100088d6:	7179                	addi	sp,sp,-48
100088d8:	d606                	sw	ra,44(sp)
100088da:	d422                	sw	s0,40(sp)
100088dc:	d226                	sw	s1,36(sp)
100088de:	d04a                	sw	s2,32(sp)
100088e0:	ce4e                	sw	s3,28(sp)
100088e2:	cc52                	sw	s4,24(sp)
100088e4:	1800                	addi	s0,sp,48
100088e6:	0205aa03          	lw	s4,32(a1)
100088ea:	01c5a903          	lw	s2,28(a1)
100088ee:	010a2983          	lw	s3,16(s4)
100088f2:	84aa                	mv	s1,a0
100088f4:	02700593          	li	a1,39
100088f8:	854a                	mv	a0,s2
100088fa:	9982                	jalr	s3
100088fc:	c119                	beqz	a0,10008902 <<char as core::fmt::Debug>::fmt+0x2c>
100088fe:	4505                	li	a0,1
10008900:	a0b9                	j	1000894e <<char as core::fmt::Debug>::fmt+0x78>
10008902:	408c                	lw	a1,0(s1)
10008904:	fdc40513          	addi	a0,s0,-36
10008908:	10100613          	li	a2,257
1000890c:	fdc40493          	addi	s1,s0,-36
10008910:	fffff097          	auipc	ra,0xfffff
10008914:	a74080e7          	jalr	-1420(ra) # 10007384 <core::char::methods::<impl char>::escape_debug_ext>
10008918:	fdc44503          	lbu	a0,-36(s0)
1000891c:	08000593          	li	a1,128
10008920:	00b51863          	bne	a0,a1,10008930 <<char as core::fmt::Debug>::fmt+0x5a>
10008924:	fe042583          	lw	a1,-32(s0)
10008928:	854a                	mv	a0,s2
1000892a:	9982                	jalr	s3
1000892c:	f969                	bnez	a0,100088fe <<char as core::fmt::Debug>::fmt+0x28>
1000892e:	a821                	j	10008946 <<char as core::fmt::Debug>::fmt+0x70>
10008930:	fe644583          	lbu	a1,-26(s0)
10008934:	fe744603          	lbu	a2,-25(s0)
10008938:	00ca2683          	lw	a3,12(s4)
1000893c:	8e0d                	sub	a2,a2,a1
1000893e:	95a6                	add	a1,a1,s1
10008940:	854a                	mv	a0,s2
10008942:	9682                	jalr	a3
10008944:	fd4d                	bnez	a0,100088fe <<char as core::fmt::Debug>::fmt+0x28>
10008946:	02700593          	li	a1,39
1000894a:	854a                	mv	a0,s2
1000894c:	9982                	jalr	s3
1000894e:	50b2                	lw	ra,44(sp)
10008950:	5422                	lw	s0,40(sp)
10008952:	5492                	lw	s1,36(sp)
10008954:	5902                	lw	s2,32(sp)
10008956:	49f2                	lw	s3,28(sp)
10008958:	4a62                	lw	s4,24(sp)
1000895a:	6145                	addi	sp,sp,48
1000895c:	8082                	ret

1000895e <core::slice::index::slice_end_index_len_fail>:
1000895e:	1141                	addi	sp,sp,-16
10008960:	c606                	sw	ra,12(sp)
10008962:	c422                	sw	s0,8(sp)
10008964:	0800                	addi	s0,sp,16
10008966:	00001097          	auipc	ra,0x1
1000896a:	bc2080e7          	jalr	-1086(ra) # 10009528 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

1000896e <core::slice::index::slice_index_order_fail>:
1000896e:	1141                	addi	sp,sp,-16
10008970:	c606                	sw	ra,12(sp)
10008972:	c422                	sw	s0,8(sp)
10008974:	0800                	addi	s0,sp,16
10008976:	00001097          	auipc	ra,0x1
1000897a:	c12080e7          	jalr	-1006(ra) # 10009588 <core::slice::index::slice_index_order_fail::do_panic::runtime>

1000897e <core::str::count::do_count_chars>:
1000897e:	1141                	addi	sp,sp,-16
10008980:	c606                	sw	ra,12(sp)
10008982:	c422                	sw	s0,8(sp)
10008984:	c226                	sw	s1,4(sp)
10008986:	0800                	addi	s0,sp,16
10008988:	862a                	mv	a2,a0
1000898a:	050d                	addi	a0,a0,3
1000898c:	9971                	andi	a0,a0,-4
1000898e:	40c507b3          	sub	a5,a0,a2
10008992:	02f5f463          	bgeu	a1,a5,100089ba <core::str::count::do_count_chars+0x3c>
10008996:	4501                	li	a0,0
10008998:	cd81                	beqz	a1,100089b0 <core::str::count::do_count_chars+0x32>
1000899a:	95b2                	add	a1,a1,a2
1000899c:	00060683          	lb	a3,0(a2)
100089a0:	0605                	addi	a2,a2,1
100089a2:	fc06a693          	slti	a3,a3,-64
100089a6:	0016c693          	xori	a3,a3,1
100089aa:	9536                	add	a0,a0,a3
100089ac:	feb618e3          	bne	a2,a1,1000899c <core::str::count::do_count_chars+0x1e>
100089b0:	40b2                	lw	ra,12(sp)
100089b2:	4422                	lw	s0,8(sp)
100089b4:	4492                	lw	s1,4(sp)
100089b6:	0141                	addi	sp,sp,16
100089b8:	8082                	ret
100089ba:	40f586b3          	sub	a3,a1,a5
100089be:	0026d293          	srli	t0,a3,0x2
100089c2:	fc028ae3          	beqz	t0,10008996 <core::str::count::do_count_chars+0x18>
100089c6:	97b2                	add	a5,a5,a2
100089c8:	0036f593          	andi	a1,a3,3
100089cc:	00c51463          	bne	a0,a2,100089d4 <core::str::count::do_count_chars+0x56>
100089d0:	4501                	li	a0,0
100089d2:	a821                	j	100089ea <core::str::count::do_count_chars+0x6c>
100089d4:	4501                	li	a0,0
100089d6:	00060703          	lb	a4,0(a2)
100089da:	0605                	addi	a2,a2,1
100089dc:	fc072713          	slti	a4,a4,-64
100089e0:	00174713          	xori	a4,a4,1
100089e4:	953a                	add	a0,a0,a4
100089e6:	fef618e3          	bne	a2,a5,100089d6 <core::str::count::do_count_chars+0x58>
100089ea:	4601                	li	a2,0
100089ec:	cd89                	beqz	a1,10008a06 <core::str::count::do_count_chars+0x88>
100089ee:	9af1                	andi	a3,a3,-4
100089f0:	96be                	add	a3,a3,a5
100089f2:	00068703          	lb	a4,0(a3)
100089f6:	15fd                	addi	a1,a1,-1
100089f8:	fc072713          	slti	a4,a4,-64
100089fc:	00174713          	xori	a4,a4,1
10008a00:	963a                	add	a2,a2,a4
10008a02:	0685                	addi	a3,a3,1
10008a04:	f5fd                	bnez	a1,100089f2 <core::str::count::do_count_chars+0x74>
10008a06:	010105b7          	lui	a1,0x1010
10008a0a:	00ff06b7          	lui	a3,0xff0
10008a0e:	9532                	add	a0,a0,a2
10008a10:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc899d>
10008a14:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa899b>
10008a18:	4811                	li	a6,4
10008a1a:	a025                	j	10008a42 <core::str::count::do_count_chars+0xc4>
10008a1c:	005387b3          	add	a5,t2,t0
10008a20:	406e02b3          	sub	t0,t3,t1
10008a24:	00337593          	andi	a1,t1,3
10008a28:	011ff633          	and	a2,t6,a7
10008a2c:	008fd693          	srli	a3,t6,0x8
10008a30:	0116f6b3          	and	a3,a3,a7
10008a34:	9636                	add	a2,a2,a3
10008a36:	01061693          	slli	a3,a2,0x10
10008a3a:	9636                	add	a2,a2,a3
10008a3c:	8241                	srli	a2,a2,0x10
10008a3e:	9532                	add	a0,a0,a2
10008a40:	edb5                	bnez	a1,10008abc <core::str::count::do_count_chars+0x13e>
10008a42:	f60287e3          	beqz	t0,100089b0 <core::str::count::do_count_chars+0x32>
10008a46:	8e16                	mv	t3,t0
10008a48:	83be                	mv	t2,a5
10008a4a:	0c000593          	li	a1,192
10008a4e:	8316                	mv	t1,t0
10008a50:	00b2e463          	bltu	t0,a1,10008a58 <core::str::count::do_count_chars+0xda>
10008a54:	0c000313          	li	t1,192
10008a58:	00231293          	slli	t0,t1,0x2
10008a5c:	4f81                	li	t6,0
10008a5e:	fb0e6fe3          	bltu	t3,a6,10008a1c <core::str::count::do_count_chars+0x9e>
10008a62:	3f02f593          	andi	a1,t0,1008
10008a66:	00b38eb3          	add	t4,t2,a1
10008a6a:	879e                	mv	a5,t2
10008a6c:	4394                	lw	a3,0(a5)
10008a6e:	43cc                	lw	a1,4(a5)
10008a70:	4790                	lw	a2,8(a5)
10008a72:	47d8                	lw	a4,12(a5)
10008a74:	fff6c493          	not	s1,a3
10008a78:	8299                	srli	a3,a3,0x6
10008a7a:	809d                	srli	s1,s1,0x7
10008a7c:	8ec5                	or	a3,a3,s1
10008a7e:	fff5c493          	not	s1,a1
10008a82:	8199                	srli	a1,a1,0x6
10008a84:	809d                	srli	s1,s1,0x7
10008a86:	8dc5                	or	a1,a1,s1
10008a88:	fff64493          	not	s1,a2
10008a8c:	8219                	srli	a2,a2,0x6
10008a8e:	809d                	srli	s1,s1,0x7
10008a90:	8e45                	or	a2,a2,s1
10008a92:	fff74493          	not	s1,a4
10008a96:	8319                	srli	a4,a4,0x6
10008a98:	809d                	srli	s1,s1,0x7
10008a9a:	8f45                	or	a4,a4,s1
10008a9c:	01e6f6b3          	and	a3,a3,t5
10008aa0:	96fe                	add	a3,a3,t6
10008aa2:	01e5f5b3          	and	a1,a1,t5
10008aa6:	01e67633          	and	a2,a2,t5
10008aaa:	01e77fb3          	and	t6,a4,t5
10008aae:	95b2                	add	a1,a1,a2
10008ab0:	95b6                	add	a1,a1,a3
10008ab2:	07c1                	addi	a5,a5,16
10008ab4:	9fae                	add	t6,t6,a1
10008ab6:	fbd79be3          	bne	a5,t4,10008a6c <core::str::count::do_count_chars+0xee>
10008aba:	b78d                	j	10008a1c <core::str::count::do_count_chars+0x9e>
10008abc:	4581                	li	a1,0
10008abe:	0fc37613          	andi	a2,t1,252
10008ac2:	060a                	slli	a2,a2,0x2
10008ac4:	93b2                	add	t2,t2,a2
10008ac6:	0c0e3613          	sltiu	a2,t3,192
10008aca:	40c00633          	neg	a2,a2
10008ace:	00ce7633          	and	a2,t3,a2
10008ad2:	8a0d                	andi	a2,a2,3
10008ad4:	00261693          	slli	a3,a2,0x2
10008ad8:	0003a603          	lw	a2,0(t2)
10008adc:	0391                	addi	t2,t2,4
10008ade:	fff64713          	not	a4,a2
10008ae2:	8219                	srli	a2,a2,0x6
10008ae4:	831d                	srli	a4,a4,0x7
10008ae6:	8e59                	or	a2,a2,a4
10008ae8:	01e67633          	and	a2,a2,t5
10008aec:	16f1                	addi	a3,a3,-4
10008aee:	95b2                	add	a1,a1,a2
10008af0:	f6e5                	bnez	a3,10008ad8 <core::str::count::do_count_chars+0x15a>
10008af2:	0115f633          	and	a2,a1,a7
10008af6:	81a1                	srli	a1,a1,0x8
10008af8:	0115f5b3          	and	a1,a1,a7
10008afc:	95b2                	add	a1,a1,a2
10008afe:	01059613          	slli	a2,a1,0x10
10008b02:	95b2                	add	a1,a1,a2
10008b04:	81c1                	srli	a1,a1,0x10
10008b06:	952e                	add	a0,a0,a1
10008b08:	40b2                	lw	ra,12(sp)
10008b0a:	4422                	lw	s0,8(sp)
10008b0c:	4492                	lw	s1,4(sp)
10008b0e:	0141                	addi	sp,sp,16
10008b10:	8082                	ret

10008b12 <core::str::slice_error_fail>:
10008b12:	1141                	addi	sp,sp,-16
10008b14:	c606                	sw	ra,12(sp)
10008b16:	c422                	sw	s0,8(sp)
10008b18:	0800                	addi	s0,sp,16
10008b1a:	00000097          	auipc	ra,0x0
10008b1e:	008080e7          	jalr	8(ra) # 10008b22 <core::str::slice_error_fail_rt>

10008b22 <core::str::slice_error_fail_rt>:
10008b22:	7159                	addi	sp,sp,-112
10008b24:	d686                	sw	ra,108(sp)
10008b26:	d4a2                	sw	s0,104(sp)
10008b28:	1880                	addi	s0,sp,112
10008b2a:	f8c42823          	sw	a2,-112(s0)
10008b2e:	10100793          	li	a5,257
10008b32:	f8d42a23          	sw	a3,-108(s0)
10008b36:	02f5e163          	bltu	a1,a5,10008b58 <core::str::slice_error_fail_rt+0x36>
10008b3a:	10050783          	lb	a5,256(a0)
10008b3e:	fbf00813          	li	a6,-65
10008b42:	02f85763          	bge	a6,a5,10008b70 <core::str::slice_error_fail_rt+0x4e>
10008b46:	10000293          	li	t0,256
10008b4a:	005507b3          	add	a5,a0,t0
10008b4e:	00078783          	lb	a5,0(a5)
10008b52:	02f85b63          	bge	a6,a5,10008b88 <core::str::slice_error_fail_rt+0x66>
10008b56:	a8a9                	j	10008bb0 <core::str::slice_error_fail_rt+0x8e>
10008b58:	4885                	li	a7,1
10008b5a:	f8a42c23          	sw	a0,-104(s0)
10008b5e:	f8b42e23          	sw	a1,-100(s0)
10008b62:	fb142023          	sw	a7,-96(s0)
10008b66:	fa042223          	sw	zero,-92(s0)
10008b6a:	06c5f263          	bgeu	a1,a2,10008bce <core::str::slice_error_fail_rt+0xac>
10008b6e:	a8e1                	j	10008c46 <core::str::slice_error_fail_rt+0x124>
10008b70:	0ff50783          	lb	a5,255(a0)
10008b74:	02f85063          	bge	a6,a5,10008b94 <core::str::slice_error_fail_rt+0x72>
10008b78:	0ff00293          	li	t0,255
10008b7c:	005507b3          	add	a5,a0,t0
10008b80:	00078783          	lb	a5,0(a5)
10008b84:	02f84663          	blt	a6,a5,10008bb0 <core::str::slice_error_fail_rt+0x8e>
10008b88:	4601                	li	a2,0
10008b8a:	8696                	mv	a3,t0
10008b8c:	00000097          	auipc	ra,0x0
10008b90:	f86080e7          	jalr	-122(ra) # 10008b12 <core::str::slice_error_fail>
10008b94:	0fe50783          	lb	a5,254(a0)
10008b98:	fc07a793          	slti	a5,a5,-64
10008b9c:	0017c793          	xori	a5,a5,1
10008ba0:	0fd78293          	addi	t0,a5,253
10008ba4:	005507b3          	add	a5,a0,t0
10008ba8:	00078783          	lb	a5,0(a5)
10008bac:	fcf85ee3          	bge	a6,a5,10008b88 <core::str::slice_error_fail_rt+0x66>
10008bb0:	4815                	li	a6,5
10008bb2:	1000c8b7          	lui	a7,0x1000c
10008bb6:	84788893          	addi	a7,a7,-1977 # 1000b847 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
10008bba:	f8a42c23          	sw	a0,-104(s0)
10008bbe:	f8542e23          	sw	t0,-100(s0)
10008bc2:	fb142023          	sw	a7,-96(s0)
10008bc6:	fb042223          	sw	a6,-92(s0)
10008bca:	06c5ee63          	bltu	a1,a2,10008c46 <core::str::slice_error_fail_rt+0x124>
10008bce:	06d5ec63          	bltu	a1,a3,10008c46 <core::str::slice_error_fail_rt+0x124>
10008bd2:	0ec6f163          	bgeu	a3,a2,10008cb4 <core::str::slice_error_fail_rt+0x192>
10008bd6:	f9040513          	addi	a0,s0,-112
10008bda:	100095b7          	lui	a1,0x10009
10008bde:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008be2:	f9440613          	addi	a2,s0,-108
10008be6:	f9840813          	addi	a6,s0,-104
10008bea:	100097b7          	lui	a5,0x10009
10008bee:	50a78793          	addi	a5,a5,1290 # 1000950a <<&T as core::fmt::Display>::fmt>
10008bf2:	fa040693          	addi	a3,s0,-96
10008bf6:	1000c8b7          	lui	a7,0x1000c
10008bfa:	85c88893          	addi	a7,a7,-1956 # 1000b85c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
10008bfe:	fca42823          	sw	a0,-48(s0)
10008c02:	fcb42a23          	sw	a1,-44(s0)
10008c06:	fcc42c23          	sw	a2,-40(s0)
10008c0a:	fcb42e23          	sw	a1,-36(s0)
10008c0e:	4511                	li	a0,4
10008c10:	fc042423          	sw	zero,-56(s0)
10008c14:	ff042023          	sw	a6,-32(s0)
10008c18:	fef42223          	sw	a5,-28(s0)
10008c1c:	fed42423          	sw	a3,-24(s0)
10008c20:	fef42623          	sw	a5,-20(s0)
10008c24:	fd040593          	addi	a1,s0,-48
10008c28:	fb142c23          	sw	a7,-72(s0)
10008c2c:	faa42e23          	sw	a0,-68(s0)
10008c30:	fcb42023          	sw	a1,-64(s0)
10008c34:	fca42223          	sw	a0,-60(s0)
10008c38:	fb840513          	addi	a0,s0,-72
10008c3c:	85ba                	mv	a1,a4
10008c3e:	fffff097          	auipc	ra,0xfffff
10008c42:	ab0080e7          	jalr	-1360(ra) # 100076ee <core::panicking::panic_fmt>
10008c46:	00c5e363          	bltu	a1,a2,10008c4c <core::str::slice_error_fail_rt+0x12a>
10008c4a:	8636                	mv	a2,a3
10008c4c:	fac42823          	sw	a2,-80(s0)
10008c50:	fb040813          	addi	a6,s0,-80
10008c54:	100098b7          	lui	a7,0x10009
10008c58:	1ac88893          	addi	a7,a7,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008c5c:	f9840613          	addi	a2,s0,-104
10008c60:	100096b7          	lui	a3,0x10009
10008c64:	50a68693          	addi	a3,a3,1290 # 1000950a <<&T as core::fmt::Display>::fmt>
10008c68:	fa040793          	addi	a5,s0,-96
10008c6c:	1000c537          	lui	a0,0x1000c
10008c70:	8f450513          	addi	a0,a0,-1804 # 1000b8f4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
10008c74:	458d                	li	a1,3
10008c76:	fc042423          	sw	zero,-56(s0)
10008c7a:	fd042823          	sw	a6,-48(s0)
10008c7e:	fd142a23          	sw	a7,-44(s0)
10008c82:	fcc42c23          	sw	a2,-40(s0)
10008c86:	fcd42e23          	sw	a3,-36(s0)
10008c8a:	fef42023          	sw	a5,-32(s0)
10008c8e:	fed42223          	sw	a3,-28(s0)
10008c92:	fd040613          	addi	a2,s0,-48
10008c96:	faa42c23          	sw	a0,-72(s0)
10008c9a:	fab42e23          	sw	a1,-68(s0)
10008c9e:	fcc42023          	sw	a2,-64(s0)
10008ca2:	fcb42223          	sw	a1,-60(s0)
10008ca6:	fb840513          	addi	a0,s0,-72
10008caa:	85ba                	mv	a1,a4
10008cac:	fffff097          	auipc	ra,0xfffff
10008cb0:	a42080e7          	jalr	-1470(ra) # 100076ee <core::panicking::panic_fmt>
10008cb4:	ce19                	beqz	a2,10008cd2 <core::str::slice_error_fail_rt+0x1b0>
10008cb6:	00b67e63          	bgeu	a2,a1,10008cd2 <core::str::slice_error_fail_rt+0x1b0>
10008cba:	962a                	add	a2,a2,a0
10008cbc:	00060683          	lb	a3,0(a2)
10008cc0:	fbf00793          	li	a5,-65
10008cc4:	f9440613          	addi	a2,s0,-108
10008cc8:	00d7c463          	blt	a5,a3,10008cd0 <core::str::slice_error_fail_rt+0x1ae>
10008ccc:	f9040613          	addi	a2,s0,-112
10008cd0:	4214                	lw	a3,0(a2)
10008cd2:	fad42423          	sw	a3,-88(s0)
10008cd6:	862e                	mv	a2,a1
10008cd8:	02b6fa63          	bgeu	a3,a1,10008d0c <core::str::slice_error_fail_rt+0x1ea>
10008cdc:	ffd68613          	addi	a2,a3,-3
10008ce0:	00c6b7b3          	sltu	a5,a3,a2
10008ce4:	17fd                	addi	a5,a5,-1
10008ce6:	00c7f833          	and	a6,a5,a2
10008cea:	00168793          	addi	a5,a3,1
10008cee:	1507ea63          	bltu	a5,a6,10008e42 <core::str::slice_error_fail_rt+0x320>
10008cf2:	41078633          	sub	a2,a5,a6
10008cf6:	96aa                	add	a3,a3,a0
10008cf8:	fc000893          	li	a7,-64
10008cfc:	c619                	beqz	a2,10008d0a <core::str::slice_error_fail_rt+0x1e8>
10008cfe:	00068783          	lb	a5,0(a3)
10008d02:	167d                	addi	a2,a2,-1
10008d04:	16fd                	addi	a3,a3,-1
10008d06:	ff17cbe3          	blt	a5,a7,10008cfc <core::str::slice_error_fail_rt+0x1da>
10008d0a:	9642                	add	a2,a2,a6
10008d0c:	00c506b3          	add	a3,a0,a2
10008d10:	ea01                	bnez	a2,10008d20 <core::str::slice_error_fail_rt+0x1fe>
10008d12:	02b61063          	bne	a2,a1,10008d32 <core::str::slice_error_fail_rt+0x210>
10008d16:	853a                	mv	a0,a4
10008d18:	fffff097          	auipc	ra,0xfffff
10008d1c:	9b8080e7          	jalr	-1608(ra) # 100076d0 <core::option::unwrap_failed>
10008d20:	02b67363          	bgeu	a2,a1,10008d46 <core::str::slice_error_fail_rt+0x224>
10008d24:	00068803          	lb	a6,0(a3)
10008d28:	fbf00793          	li	a5,-65
10008d2c:	ff07c3e3          	blt	a5,a6,10008d12 <core::str::slice_error_fail_rt+0x1f0>
10008d30:	a829                	j	10008d4a <core::str::slice_error_fail_rt+0x228>
10008d32:	00068583          	lb	a1,0(a3)
10008d36:	0ff5f513          	zext.b	a0,a1
10008d3a:	0005cd63          	bltz	a1,10008d54 <core::str::slice_error_fail_rt+0x232>
10008d3e:	faa42623          	sw	a0,-84(s0)
10008d42:	4505                	li	a0,1
10008d44:	a061                	j	10008dcc <core::str::slice_error_fail_rt+0x2aa>
10008d46:	fcb606e3          	beq	a2,a1,10008d12 <core::str::slice_error_fail_rt+0x1f0>
10008d4a:	86ae                	mv	a3,a1
10008d4c:	00000097          	auipc	ra,0x0
10008d50:	dc6080e7          	jalr	-570(ra) # 10008b12 <core::str::slice_error_fail>
10008d54:	0016c783          	lbu	a5,1(a3)
10008d58:	01f57593          	andi	a1,a0,31
10008d5c:	0df00813          	li	a6,223
10008d60:	03f7f793          	andi	a5,a5,63
10008d64:	02a87c63          	bgeu	a6,a0,10008d9c <core::str::slice_error_fail_rt+0x27a>
10008d68:	0026c803          	lbu	a6,2(a3)
10008d6c:	00679893          	slli	a7,a5,0x6
10008d70:	03f87793          	andi	a5,a6,63
10008d74:	0f000813          	li	a6,240
10008d78:	00f8e7b3          	or	a5,a7,a5
10008d7c:	03056463          	bltu	a0,a6,10008da4 <core::str::slice_error_fail_rt+0x282>
10008d80:	0036c503          	lbu	a0,3(a3)
10008d84:	05f6                	slli	a1,a1,0x1d
10008d86:	079a                	slli	a5,a5,0x6
10008d88:	81ad                	srli	a1,a1,0xb
10008d8a:	03f57513          	andi	a0,a0,63
10008d8e:	8d5d                	or	a0,a0,a5
10008d90:	8d4d                	or	a0,a0,a1
10008d92:	001105b7          	lui	a1,0x110
10008d96:	f8b500e3          	beq	a0,a1,10008d16 <core::str::slice_error_fail_rt+0x1f4>
10008d9a:	a801                	j	10008daa <core::str::slice_error_fail_rt+0x288>
10008d9c:	00659513          	slli	a0,a1,0x6
10008da0:	8d5d                	or	a0,a0,a5
10008da2:	a021                	j	10008daa <core::str::slice_error_fail_rt+0x288>
10008da4:	00c59513          	slli	a0,a1,0xc
10008da8:	8d5d                	or	a0,a0,a5
10008daa:	08000593          	li	a1,128
10008dae:	faa42623          	sw	a0,-84(s0)
10008db2:	00b57463          	bgeu	a0,a1,10008dba <core::str::slice_error_fail_rt+0x298>
10008db6:	4505                	li	a0,1
10008db8:	a811                	j	10008dcc <core::str::slice_error_fail_rt+0x2aa>
10008dba:	00b55593          	srli	a1,a0,0xb
10008dbe:	e199                	bnez	a1,10008dc4 <core::str::slice_error_fail_rt+0x2a2>
10008dc0:	4509                	li	a0,2
10008dc2:	a029                	j	10008dcc <core::str::slice_error_fail_rt+0x2aa>
10008dc4:	8141                	srli	a0,a0,0x10
10008dc6:	00a03533          	snez	a0,a0
10008dca:	050d                	addi	a0,a0,3
10008dcc:	9532                	add	a0,a0,a2
10008dce:	fa840813          	addi	a6,s0,-88
10008dd2:	100093b7          	lui	t2,0x10009
10008dd6:	1ac38393          	addi	t2,t2,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008dda:	fac40e13          	addi	t3,s0,-84
10008dde:	100095b7          	lui	a1,0x10009
10008de2:	8d658593          	addi	a1,a1,-1834 # 100088d6 <<char as core::fmt::Debug>::fmt>
10008de6:	fb040893          	addi	a7,s0,-80
10008dea:	100072b7          	lui	t0,0x10007
10008dee:	1de28293          	addi	t0,t0,478 # 100071de <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
10008df2:	f9840313          	addi	t1,s0,-104
10008df6:	100096b7          	lui	a3,0x10009
10008dfa:	50a68693          	addi	a3,a3,1290 # 1000950a <<&T as core::fmt::Display>::fmt>
10008dfe:	fa040793          	addi	a5,s0,-96
10008e02:	fac42823          	sw	a2,-80(s0)
10008e06:	faa42a23          	sw	a0,-76(s0)
10008e0a:	1000c537          	lui	a0,0x1000c
10008e0e:	8b450513          	addi	a0,a0,-1868 # 1000b8b4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
10008e12:	fd042823          	sw	a6,-48(s0)
10008e16:	fc742a23          	sw	t2,-44(s0)
10008e1a:	fdc42c23          	sw	t3,-40(s0)
10008e1e:	fcb42e23          	sw	a1,-36(s0)
10008e22:	4595                	li	a1,5
10008e24:	fc042423          	sw	zero,-56(s0)
10008e28:	ff142023          	sw	a7,-32(s0)
10008e2c:	fe542223          	sw	t0,-28(s0)
10008e30:	fe642423          	sw	t1,-24(s0)
10008e34:	fed42623          	sw	a3,-20(s0)
10008e38:	fef42823          	sw	a5,-16(s0)
10008e3c:	fed42a23          	sw	a3,-12(s0)
10008e40:	bd89                	j	10008c92 <core::str::slice_error_fail_rt+0x170>
10008e42:	1000c637          	lui	a2,0x1000c
10008e46:	90c60613          	addi	a2,a2,-1780 # 1000b90c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
10008e4a:	8542                	mv	a0,a6
10008e4c:	85be                	mv	a1,a5
10008e4e:	00000097          	auipc	ra,0x0
10008e52:	b20080e7          	jalr	-1248(ra) # 1000896e <core::slice::index::slice_index_order_fail>

10008e56 <core::unicode::printable::check>:
10008e56:	1141                	addi	sp,sp,-16
10008e58:	c606                	sw	ra,12(sp)
10008e5a:	c422                	sw	s0,8(sp)
10008e5c:	0800                	addi	s0,sp,16
10008e5e:	4281                	li	t0,0
10008e60:	00855313          	srli	t1,a0,0x8
10008e64:	0606                	slli	a2,a2,0x1
10008e66:	00c583b3          	add	t2,a1,a2
10008e6a:	0ff57e13          	zext.b	t3,a0
10008e6e:	0005ce83          	lbu	t4,0(a1)
10008e72:	0015c603          	lbu	a2,1(a1)
10008e76:	0589                	addi	a1,a1,2
10008e78:	00c288b3          	add	a7,t0,a2
10008e7c:	006e9f63          	bne	t4,t1,10008e9a <core::unicode::printable::check+0x44>
10008e80:	0658ed63          	bltu	a7,t0,10008efa <core::unicode::printable::check+0xa4>
10008e84:	09176563          	bltu	a4,a7,10008f0e <core::unicode::printable::check+0xb8>
10008e88:	92b6                	add	t0,t0,a3
10008e8a:	ca11                	beqz	a2,10008e9e <core::unicode::printable::check+0x48>
10008e8c:	0002ce83          	lbu	t4,0(t0)
10008e90:	0285                	addi	t0,t0,1
10008e92:	167d                	addi	a2,a2,-1
10008e94:	ffce9be3          	bne	t4,t3,10008e8a <core::unicode::printable::check+0x34>
10008e98:	a899                	j	10008eee <core::unicode::printable::check+0x98>
10008e9a:	01d36563          	bltu	t1,t4,10008ea4 <core::unicode::printable::check+0x4e>
10008e9e:	82c6                	mv	t0,a7
10008ea0:	fc7597e3          	bne	a1,t2,10008e6e <core::unicode::printable::check+0x18>
10008ea4:	983e                	add	a6,a6,a5
10008ea6:	4585                	li	a1,1
10008ea8:	00078703          	lb	a4,0(a5)
10008eac:	00178693          	addi	a3,a5,1
10008eb0:	0ff77613          	zext.b	a2,a4
10008eb4:	00074763          	bltz	a4,10008ec2 <core::unicode::printable::check+0x6c>
10008eb8:	87b6                	mv	a5,a3
10008eba:	8d11                	sub	a0,a0,a2
10008ebc:	00055f63          	bgez	a0,10008eda <core::unicode::printable::check+0x84>
10008ec0:	a00d                	j	10008ee2 <core::unicode::printable::check+0x8c>
10008ec2:	07068063          	beq	a3,a6,10008f22 <core::unicode::printable::check+0xcc>
10008ec6:	0017c683          	lbu	a3,1(a5)
10008eca:	0789                	addi	a5,a5,2
10008ecc:	07f67613          	andi	a2,a2,127
10008ed0:	0622                	slli	a2,a2,0x8
10008ed2:	8e55                	or	a2,a2,a3
10008ed4:	8d11                	sub	a0,a0,a2
10008ed6:	00054663          	bltz	a0,10008ee2 <core::unicode::printable::check+0x8c>
10008eda:	0015c593          	xori	a1,a1,1
10008ede:	fd0795e3          	bne	a5,a6,10008ea8 <core::unicode::printable::check+0x52>
10008ee2:	0015f513          	andi	a0,a1,1
10008ee6:	40b2                	lw	ra,12(sp)
10008ee8:	4422                	lw	s0,8(sp)
10008eea:	0141                	addi	sp,sp,16
10008eec:	8082                	ret
10008eee:	00107513          	andi	a0,zero,1
10008ef2:	40b2                	lw	ra,12(sp)
10008ef4:	4422                	lw	s0,8(sp)
10008ef6:	0141                	addi	sp,sp,16
10008ef8:	8082                	ret
10008efa:	1000c637          	lui	a2,0x1000c
10008efe:	95460613          	addi	a2,a2,-1708 # 1000b954 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008f02:	8516                	mv	a0,t0
10008f04:	85c6                	mv	a1,a7
10008f06:	00000097          	auipc	ra,0x0
10008f0a:	a68080e7          	jalr	-1432(ra) # 1000896e <core::slice::index::slice_index_order_fail>
10008f0e:	1000c637          	lui	a2,0x1000c
10008f12:	95460613          	addi	a2,a2,-1708 # 1000b954 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008f16:	8546                	mv	a0,a7
10008f18:	85ba                	mv	a1,a4
10008f1a:	00000097          	auipc	ra,0x0
10008f1e:	a44080e7          	jalr	-1468(ra) # 1000895e <core::slice::index::slice_end_index_len_fail>
10008f22:	1000c537          	lui	a0,0x1000c
10008f26:	94450513          	addi	a0,a0,-1724 # 1000b944 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
10008f2a:	ffffe097          	auipc	ra,0xffffe
10008f2e:	7a6080e7          	jalr	1958(ra) # 100076d0 <core::option::unwrap_failed>

10008f32 <core::unicode::printable::is_printable>:
10008f32:	02000593          	li	a1,32
10008f36:	00b57463          	bgeu	a0,a1,10008f3e <core::unicode::printable::is_printable+0xc>
10008f3a:	4501                	li	a0,0
10008f3c:	8082                	ret
10008f3e:	07f00593          	li	a1,127
10008f42:	00b57463          	bgeu	a0,a1,10008f4a <core::unicode::printable::is_printable+0x18>
10008f46:	4505                	li	a0,1
10008f48:	8082                	ret
10008f4a:	01055593          	srli	a1,a0,0x10
10008f4e:	e98d                	bnez	a1,10008f80 <core::unicode::printable::is_printable+0x4e>
10008f50:	0542                	slli	a0,a0,0x10
10008f52:	1000c5b7          	lui	a1,0x1000c
10008f56:	c7258593          	addi	a1,a1,-910 # 1000bc72 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
10008f5a:	1000c6b7          	lui	a3,0x1000c
10008f5e:	cc268693          	addi	a3,a3,-830 # 1000bcc2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
10008f62:	1000c7b7          	lui	a5,0x1000c
10008f66:	de478793          	addi	a5,a5,-540 # 1000bde4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
10008f6a:	02800613          	li	a2,40
10008f6e:	12200713          	li	a4,290
10008f72:	8141                	srli	a0,a0,0x10
10008f74:	12900813          	li	a6,297
10008f78:	00000317          	auipc	t1,0x0
10008f7c:	ede30067          	jr	-290(t1) # 10008e56 <core::unicode::printable::check>
10008f80:	01155593          	srli	a1,a0,0x11
10008f84:	e98d                	bnez	a1,10008fb6 <core::unicode::printable::is_printable+0x84>
10008f86:	0542                	slli	a0,a0,0x10
10008f88:	1000c5b7          	lui	a1,0x1000c
10008f8c:	96458593          	addi	a1,a1,-1692 # 1000b964 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
10008f90:	1000c6b7          	lui	a3,0x1000c
10008f94:	9bc68693          	addi	a3,a3,-1604 # 1000b9bc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
10008f98:	1000c7b7          	lui	a5,0x1000c
10008f9c:	a8c78793          	addi	a5,a5,-1396 # 1000ba8c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
10008fa0:	02c00613          	li	a2,44
10008fa4:	0d000713          	li	a4,208
10008fa8:	8141                	srli	a0,a0,0x10
10008faa:	1e600813          	li	a6,486
10008fae:	00000317          	auipc	t1,0x0
10008fb2:	ea830067          	jr	-344(t1) # 10008e56 <core::unicode::printable::check>
10008fb6:	1141                	addi	sp,sp,-16
10008fb8:	c606                	sw	ra,12(sp)
10008fba:	c422                	sw	s0,8(sp)
10008fbc:	c226                	sw	s1,4(sp)
10008fbe:	0800                	addi	s0,sp,16
10008fc0:	00200837          	lui	a6,0x200
10008fc4:	0002a8b7          	lui	a7,0x2a
10008fc8:	fffd52b7          	lui	t0,0xfffd5
10008fcc:	fffd3337          	lui	t1,0xfffd3
10008fd0:	fffd1f37          	lui	t5,0xfffd1
10008fd4:	fffd03b7          	lui	t2,0xfffd0
10008fd8:	fffcfe37          	lui	t3,0xfffcf
10008fdc:	fff20eb7          	lui	t4,0xfff20
10008fe0:	000e0fb7          	lui	t6,0xe0
10008fe4:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b887c>
10008fe6:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xd46f>
10008fea:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xefed48c0>
10008fee:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xefed3150>
10008ff2:	010577b3          	and	a5,a0,a6
10008ff6:	00b7c8b3          	xor	a7,a5,a1
10008ffa:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xefed1410>
10008ffe:	800f0713          	addi	a4,t5,-2048
10009002:	93aa                	add	t2,t2,a0
10009004:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xefececb0>
10009008:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefe1ff00>
1000900c:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x98a8c>
10009010:	94aa                	add	s1,s1,a0
10009012:	0879                	addi	a6,a6,30
10009014:	92aa                	add	t0,t0,a0
10009016:	97aa                	add	a5,a5,a0
10009018:	972a                	add	a4,a4,a0
1000901a:	95aa                	add	a1,a1,a0
1000901c:	96aa                	add	a3,a3,a0
1000901e:	00c53333          	sltu	t1,a0,a2
10009022:	01057533          	and	a0,a0,a6
10009026:	767d                	lui	a2,0xfffff
10009028:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xefeff65e>
1000902c:	00c73633          	sltu	a2,a4,a2
10009030:	fff52737          	lui	a4,0xfff52
10009034:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xefe522b0>
10009038:	00e6b6b3          	sltu	a3,a3,a4
1000903c:	0002c737          	lui	a4,0x2c
10009040:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xe5ad>
10009044:	8d39                	xor	a0,a0,a4
10009046:	ff22b713          	sltiu	a4,t0,-14
1000904a:	ff17b793          	sltiu	a5,a5,-15
1000904e:	8f7d                	and	a4,a4,a5
10009050:	ffb5b593          	sltiu	a1,a1,-5
10009054:	8df5                	and	a1,a1,a3
10009056:	ffa4b693          	sltiu	a3,s1,-6
1000905a:	011037b3          	snez	a5,a7
1000905e:	8efd                	and	a3,a3,a5
10009060:	8e79                	and	a2,a2,a4
10009062:	00a03533          	snez	a0,a0
10009066:	8d75                	and	a0,a0,a3
10009068:	a1e3b693          	sltiu	a3,t2,-1506
1000906c:	8e75                	and	a2,a2,a3
1000906e:	8d71                	and	a0,a0,a2
10009070:	0065f5b3          	and	a1,a1,t1
10009074:	8d6d                	and	a0,a0,a1
10009076:	40b2                	lw	ra,12(sp)
10009078:	4422                	lw	s0,8(sp)
1000907a:	4492                	lw	s1,4(sp)
1000907c:	0141                	addi	sp,sp,16
1000907e:	8082                	ret

10009080 <core::alloc::layout::Layout::is_size_align_valid>:
10009080:	1141                	addi	sp,sp,-16
10009082:	c606                	sw	ra,12(sp)
10009084:	c422                	sw	s0,8(sp)
10009086:	0800                	addi	s0,sp,16
10009088:	fff58613          	addi	a2,a1,-1
1000908c:	800006b7          	lui	a3,0x80000
10009090:	8e8d                	sub	a3,a3,a1
10009092:	8db1                	xor	a1,a1,a2
10009094:	00b635b3          	sltu	a1,a2,a1
10009098:	00a6b533          	sltu	a0,a3,a0
1000909c:	00154513          	xori	a0,a0,1
100090a0:	8d6d                	and	a0,a0,a1
100090a2:	40b2                	lw	ra,12(sp)
100090a4:	4422                	lw	s0,8(sp)
100090a6:	0141                	addi	sp,sp,16
100090a8:	8082                	ret

100090aa <core::panicking::panic_const::panic_const_div_by_zero>:
100090aa:	1101                	addi	sp,sp,-32
100090ac:	ce06                	sw	ra,28(sp)
100090ae:	cc22                	sw	s0,24(sp)
100090b0:	1000                	addi	s0,sp,32
100090b2:	85aa                	mv	a1,a0
100090b4:	1000c537          	lui	a0,0x1000c
100090b8:	f7450513          	addi	a0,a0,-140 # 1000bf74 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
100090bc:	4605                	li	a2,1
100090be:	fe042823          	sw	zero,-16(s0)
100090c2:	4691                	li	a3,4
100090c4:	fea42023          	sw	a0,-32(s0)
100090c8:	fec42223          	sw	a2,-28(s0)
100090cc:	fed42423          	sw	a3,-24(s0)
100090d0:	fe042623          	sw	zero,-20(s0)
100090d4:	fe040513          	addi	a0,s0,-32
100090d8:	ffffe097          	auipc	ra,0xffffe
100090dc:	616080e7          	jalr	1558(ra) # 100076ee <core::panicking::panic_fmt>

100090e0 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
100090e0:	7175                	addi	sp,sp,-144
100090e2:	c706                	sw	ra,140(sp)
100090e4:	c522                	sw	s0,136(sp)
100090e6:	0900                	addi	s0,sp,144
100090e8:	882e                	mv	a6,a1
100090ea:	4781                	li	a5,0
100090ec:	4108                	lw	a0,0(a0)
100090ee:	ff740593          	addi	a1,s0,-9
100090f2:	4629                	li	a2,10
100090f4:	a809                	j	10009106 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
100090f6:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ff00057>
100090fa:	8111                	srli	a0,a0,0x4
100090fc:	00d58023          	sb	a3,0(a1)
10009100:	0785                	addi	a5,a5,1
10009102:	15fd                	addi	a1,a1,-1
10009104:	cd09                	beqz	a0,1000911e <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
10009106:	00f57693          	andi	a3,a0,15
1000910a:	fec6f6e3          	bgeu	a3,a2,100090f6 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
1000910e:	03068693          	addi	a3,a3,48
10009112:	8111                	srli	a0,a0,0x4
10009114:	00d58023          	sb	a3,0(a1)
10009118:	0785                	addi	a5,a5,1
1000911a:	15fd                	addi	a1,a1,-1
1000911c:	f56d                	bnez	a0,10009106 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
1000911e:	f7840513          	addi	a0,s0,-136
10009122:	8d1d                	sub	a0,a0,a5
10009124:	08050713          	addi	a4,a0,128
10009128:	1000b637          	lui	a2,0x1000b
1000912c:	72560613          	addi	a2,a2,1829 # 1000b725 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10009130:	4585                	li	a1,1
10009132:	4689                	li	a3,2
10009134:	8542                	mv	a0,a6
10009136:	fffff097          	auipc	ra,0xfffff
1000913a:	d70080e7          	jalr	-656(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
1000913e:	40ba                	lw	ra,140(sp)
10009140:	442a                	lw	s0,136(sp)
10009142:	6149                	addi	sp,sp,144
10009144:	8082                	ret

10009146 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
10009146:	7175                	addi	sp,sp,-144
10009148:	c706                	sw	ra,140(sp)
1000914a:	c522                	sw	s0,136(sp)
1000914c:	0900                	addi	s0,sp,144
1000914e:	882e                	mv	a6,a1
10009150:	4781                	li	a5,0
10009152:	4108                	lw	a0,0(a0)
10009154:	ff740593          	addi	a1,s0,-9
10009158:	4629                	li	a2,10
1000915a:	a809                	j	1000916c <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
1000915c:	03768693          	addi	a3,a3,55
10009160:	8111                	srli	a0,a0,0x4
10009162:	00d58023          	sb	a3,0(a1)
10009166:	0785                	addi	a5,a5,1
10009168:	15fd                	addi	a1,a1,-1
1000916a:	cd09                	beqz	a0,10009184 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
1000916c:	00f57693          	andi	a3,a0,15
10009170:	fec6f6e3          	bgeu	a3,a2,1000915c <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
10009174:	03068693          	addi	a3,a3,48
10009178:	8111                	srli	a0,a0,0x4
1000917a:	00d58023          	sb	a3,0(a1)
1000917e:	0785                	addi	a5,a5,1
10009180:	15fd                	addi	a1,a1,-1
10009182:	f56d                	bnez	a0,1000916c <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
10009184:	f7840513          	addi	a0,s0,-136
10009188:	8d1d                	sub	a0,a0,a5
1000918a:	08050713          	addi	a4,a0,128
1000918e:	1000b637          	lui	a2,0x1000b
10009192:	72560613          	addi	a2,a2,1829 # 1000b725 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10009196:	4585                	li	a1,1
10009198:	4689                	li	a3,2
1000919a:	8542                	mv	a0,a6
1000919c:	fffff097          	auipc	ra,0xfffff
100091a0:	d0a080e7          	jalr	-758(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
100091a4:	40ba                	lw	ra,140(sp)
100091a6:	442a                	lw	s0,136(sp)
100091a8:	6149                	addi	sp,sp,144
100091aa:	8082                	ret

100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
100091ac:	1141                	addi	sp,sp,-16
100091ae:	c606                	sw	ra,12(sp)
100091b0:	c422                	sw	s0,8(sp)
100091b2:	0800                	addi	s0,sp,16
100091b4:	4108                	lw	a0,0(a0)
100091b6:	862e                	mv	a2,a1
100091b8:	4585                	li	a1,1
100091ba:	40b2                	lw	ra,12(sp)
100091bc:	4422                	lw	s0,8(sp)
100091be:	0141                	addi	sp,sp,16
100091c0:	00000317          	auipc	t1,0x0
100091c4:	00830067          	jr	8(t1) # 100091c8 <core::fmt::num::imp::<impl u32>::_fmt>

100091c8 <core::fmt::num::imp::<impl u32>::_fmt>:
100091c8:	7139                	addi	sp,sp,-64
100091ca:	de06                	sw	ra,60(sp)
100091cc:	dc22                	sw	s0,56(sp)
100091ce:	da26                	sw	s1,52(sp)
100091d0:	d84a                	sw	s2,48(sp)
100091d2:	d64e                	sw	s3,44(sp)
100091d4:	d452                	sw	s4,40(sp)
100091d6:	d256                	sw	s5,36(sp)
100091d8:	d05a                	sw	s6,32(sp)
100091da:	ce5e                	sw	s7,28(sp)
100091dc:	cc62                	sw	s8,24(sp)
100091de:	ca66                	sw	s9,20(sp)
100091e0:	0080                	addi	s0,sp,64
100091e2:	8832                	mv	a6,a2
100091e4:	3e800613          	li	a2,1000
100091e8:	1000beb7          	lui	t4,0x1000b
100091ec:	727e8e93          	addi	t4,t4,1831 # 1000b727 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
100091f0:	0ac56763          	bltu	a0,a2,1000929e <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
100091f4:	4781                	li	a5,0
100091f6:	fd040893          	addi	a7,s0,-48
100091fa:	fd340293          	addi	t0,s0,-45
100091fe:	fd240313          	addi	t1,s0,-46
10009202:	fd140393          	addi	t2,s0,-47
10009206:	d1b71637          	lui	a2,0xd1b71
1000920a:	6689                	lui	a3,0x2
1000920c:	6705                	lui	a4,0x1
1000920e:	06400e13          	li	t3,100
10009212:	009894b7          	lui	s1,0x989
10009216:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1a71759>
1000921a:	71068f93          	addi	t6,a3,1808 # 2710 <.Ldebug_abbrev0+0x53>
1000921e:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x120>
10009222:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x941f1b>
10009226:	8baa                	mv	s7,a0
10009228:	8cde                	mv	s9,s7
1000922a:	03ebb6b3          	mulhu	a3,s7,t5
1000922e:	00f88a33          	add	s4,a7,a5
10009232:	00f38ab3          	add	s5,t2,a5
10009236:	00f30b33          	add	s6,t1,a5
1000923a:	00f28c33          	add	s8,t0,a5
1000923e:	00d6db93          	srli	s7,a3,0xd
10009242:	03fb86b3          	mul	a3,s7,t6
10009246:	40dc84b3          	sub	s1,s9,a3
1000924a:	01049693          	slli	a3,s1,0x10
1000924e:	82c9                	srli	a3,a3,0x12
10009250:	032686b3          	mul	a3,a3,s2
10009254:	0106d613          	srli	a2,a3,0x10
10009258:	82c5                	srli	a3,a3,0x11
1000925a:	03c686b3          	mul	a3,a3,t3
1000925e:	7fe67613          	andi	a2,a2,2046
10009262:	8c95                	sub	s1,s1,a3
10009264:	9676                	add	a2,a2,t4
10009266:	04c6                	slli	s1,s1,0x11
10009268:	80c1                	srli	s1,s1,0x10
1000926a:	94f6                	add	s1,s1,t4
1000926c:	00064683          	lbu	a3,0(a2)
10009270:	00164603          	lbu	a2,1(a2)
10009274:	0004c703          	lbu	a4,0(s1)
10009278:	0014c483          	lbu	s1,1(s1)
1000927c:	00da0023          	sb	a3,0(s4)
10009280:	00ca8023          	sb	a2,0(s5)
10009284:	00eb0023          	sb	a4,0(s6)
10009288:	009c0023          	sb	s1,0(s8)
1000928c:	17f1                	addi	a5,a5,-4
1000928e:	f999ede3          	bltu	s3,s9,10009228 <core::fmt::num::imp::<impl u32>::_fmt+0x60>
10009292:	00a78693          	addi	a3,a5,10
10009296:	4625                	li	a2,9
10009298:	01766863          	bltu	a2,s7,100092a8 <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
1000929c:	a0b9                	j	100092ea <core::fmt::num::imp::<impl u32>::_fmt+0x122>
1000929e:	46a9                	li	a3,10
100092a0:	8baa                	mv	s7,a0
100092a2:	4625                	li	a2,9
100092a4:	04a67363          	bgeu	a2,a0,100092ea <core::fmt::num::imp::<impl u32>::_fmt+0x122>
100092a8:	010b9613          	slli	a2,s7,0x10
100092ac:	6705                	lui	a4,0x1
100092ae:	06400893          	li	a7,100
100092b2:	fca40293          	addi	t0,s0,-54
100092b6:	8249                	srli	a2,a2,0x12
100092b8:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x120>
100092bc:	00d284b3          	add	s1,t0,a3
100092c0:	02e60633          	mul	a2,a2,a4
100092c4:	8245                	srli	a2,a2,0x11
100092c6:	03160733          	mul	a4,a2,a7
100092ca:	40eb8733          	sub	a4,s7,a4
100092ce:	0746                	slli	a4,a4,0x11
100092d0:	8341                	srli	a4,a4,0x10
100092d2:	9776                	add	a4,a4,t4
100092d4:	00074783          	lbu	a5,0(a4)
100092d8:	00174703          	lbu	a4,1(a4)
100092dc:	16f9                	addi	a3,a3,-2
100092de:	92b6                	add	t0,t0,a3
100092e0:	00f28023          	sb	a5,0(t0)
100092e4:	fee48fa3          	sb	a4,-1(s1)
100092e8:	8bb2                	mv	s7,a2
100092ea:	c119                	beqz	a0,100092f0 <core::fmt::num::imp::<impl u32>::_fmt+0x128>
100092ec:	000b8e63          	beqz	s7,10009308 <core::fmt::num::imp::<impl u32>::_fmt+0x140>
100092f0:	0b86                	slli	s7,s7,0x1
100092f2:	01ebf513          	andi	a0,s7,30
100092f6:	9576                	add	a0,a0,t4
100092f8:	00154503          	lbu	a0,1(a0)
100092fc:	16fd                	addi	a3,a3,-1
100092fe:	fca40613          	addi	a2,s0,-54
10009302:	9636                	add	a2,a2,a3
10009304:	00a60023          	sb	a0,0(a2)
10009308:	47a9                	li	a5,10
1000930a:	fca40713          	addi	a4,s0,-54
1000930e:	8f95                	sub	a5,a5,a3
10009310:	9736                	add	a4,a4,a3
10009312:	4605                	li	a2,1
10009314:	8542                	mv	a0,a6
10009316:	4681                	li	a3,0
10009318:	fffff097          	auipc	ra,0xfffff
1000931c:	b8e080e7          	jalr	-1138(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
10009320:	50f2                	lw	ra,60(sp)
10009322:	5462                	lw	s0,56(sp)
10009324:	54d2                	lw	s1,52(sp)
10009326:	5942                	lw	s2,48(sp)
10009328:	59b2                	lw	s3,44(sp)
1000932a:	5a22                	lw	s4,40(sp)
1000932c:	5a92                	lw	s5,36(sp)
1000932e:	5b02                	lw	s6,32(sp)
10009330:	4bf2                	lw	s7,28(sp)
10009332:	4c62                	lw	s8,24(sp)
10009334:	4cd2                	lw	s9,20(sp)
10009336:	6121                	addi	sp,sp,64
10009338:	8082                	ret

1000933a <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>:
1000933a:	1141                	addi	sp,sp,-16
1000933c:	c606                	sw	ra,12(sp)
1000933e:	c422                	sw	s0,8(sp)
10009340:	0800                	addi	s0,sp,16
10009342:	4114                	lw	a3,0(a0)
10009344:	4158                	lw	a4,4(a0)
10009346:	4605                	li	a2,1
10009348:	87ae                	mv	a5,a1
1000934a:	8536                	mv	a0,a3
1000934c:	85ba                	mv	a1,a4
1000934e:	86be                	mv	a3,a5
10009350:	40b2                	lw	ra,12(sp)
10009352:	4422                	lw	s0,8(sp)
10009354:	0141                	addi	sp,sp,16
10009356:	00000317          	auipc	t1,0x0
1000935a:	00830067          	jr	8(t1) # 1000935e <core::fmt::num::imp::<impl u64>::_fmt>

1000935e <core::fmt::num::imp::<impl u64>::_fmt>:
1000935e:	711d                	addi	sp,sp,-96
10009360:	ce86                	sw	ra,92(sp)
10009362:	cca2                	sw	s0,88(sp)
10009364:	caa6                	sw	s1,84(sp)
10009366:	c8ca                	sw	s2,80(sp)
10009368:	c6ce                	sw	s3,76(sp)
1000936a:	c4d2                	sw	s4,72(sp)
1000936c:	c2d6                	sw	s5,68(sp)
1000936e:	c0da                	sw	s6,64(sp)
10009370:	de5e                	sw	s7,60(sp)
10009372:	dc62                	sw	s8,56(sp)
10009374:	da66                	sw	s9,52(sp)
10009376:	d86a                	sw	s10,48(sp)
10009378:	d66e                	sw	s11,44(sp)
1000937a:	1080                	addi	s0,sp,96
1000937c:	fad42a23          	sw	a3,-76(s0)
10009380:	fac42823          	sw	a2,-80(s0)
10009384:	8aaa                	mv	s5,a0
10009386:	3e853513          	sltiu	a0,a0,1000
1000938a:	0015b613          	seqz	a2,a1
1000938e:	8d71                	and	a0,a0,a2
10009390:	1000bc37          	lui	s8,0x1000b
10009394:	727c0c13          	addi	s8,s8,1831 # 1000b727 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10009398:	fab42623          	sw	a1,-84(s0)
1000939c:	14051363          	bnez	a0,100094e2 <core::fmt::num::imp::<impl u64>::_fmt+0x184>
100093a0:	4cd1                	li	s9,20
100093a2:	fcb40d13          	addi	s10,s0,-53
100093a6:	6509                	lui	a0,0x2
100093a8:	6685                	lui	a3,0x1
100093aa:	06400d93          	li	s11,100
100093ae:	00989637          	lui	a2,0x989
100093b2:	71050b13          	addi	s6,a0,1808 # 2710 <.Ldebug_abbrev0+0x53>
100093b6:	47b68913          	addi	s2,a3,1147 # 147b <.Lline_table_start0+0x120>
100093ba:	67f60993          	addi	s3,a2,1663 # 98967f <.Lline_table_start0+0x941f1b>
100093be:	84d6                	mv	s1,s5
100093c0:	8bae                	mv	s7,a1
100093c2:	ffcc8a13          	addi	s4,s9,-4
100093c6:	8526                	mv	a0,s1
100093c8:	85de                	mv	a1,s7
100093ca:	865a                	mv	a2,s6
100093cc:	4681                	li	a3,0
100093ce:	00001097          	auipc	ra,0x1
100093d2:	8f8080e7          	jalr	-1800(ra) # 10009cc6 <__udivdi3>
100093d6:	03650633          	mul	a2,a0,s6
100093da:	9cea                	add	s9,s9,s10
100093dc:	0099b6b3          	sltu	a3,s3,s1
100093e0:	01703733          	snez	a4,s7
100093e4:	8c91                	sub	s1,s1,a2
100093e6:	8ed9                	or	a3,a3,a4
100093e8:	01049613          	slli	a2,s1,0x10
100093ec:	8249                	srli	a2,a2,0x12
100093ee:	03260633          	mul	a2,a2,s2
100093f2:	01065713          	srli	a4,a2,0x10
100093f6:	8245                	srli	a2,a2,0x11
100093f8:	03b60633          	mul	a2,a2,s11
100093fc:	7fe77713          	andi	a4,a4,2046
10009400:	8c91                	sub	s1,s1,a2
10009402:	9762                	add	a4,a4,s8
10009404:	04c6                	slli	s1,s1,0x11
10009406:	80c1                	srli	s1,s1,0x10
10009408:	94e2                	add	s1,s1,s8
1000940a:	00074603          	lbu	a2,0(a4)
1000940e:	00174703          	lbu	a4,1(a4)
10009412:	0004c783          	lbu	a5,0(s1)
10009416:	0014c483          	lbu	s1,1(s1)
1000941a:	fecc84a3          	sb	a2,-23(s9)
1000941e:	feec8523          	sb	a4,-22(s9)
10009422:	fefc85a3          	sb	a5,-21(s9)
10009426:	fe9c8623          	sb	s1,-20(s9)
1000942a:	84aa                	mv	s1,a0
1000942c:	8bae                	mv	s7,a1
1000942e:	8cd2                	mv	s9,s4
10009430:	fac9                	bnez	a3,100093c2 <core::fmt::num::imp::<impl u64>::_fmt+0x64>
10009432:	00a53613          	sltiu	a2,a0,10
10009436:	0015b693          	seqz	a3,a1
1000943a:	8e75                	and	a2,a2,a3
1000943c:	e231                	bnez	a2,10009480 <core::fmt::num::imp::<impl u64>::_fmt+0x122>
1000943e:	4581                	li	a1,0
10009440:	01051613          	slli	a2,a0,0x10
10009444:	6685                	lui	a3,0x1
10009446:	06400713          	li	a4,100
1000944a:	fb840793          	addi	a5,s0,-72
1000944e:	8249                	srli	a2,a2,0x12
10009450:	47b68693          	addi	a3,a3,1147 # 147b <.Lline_table_start0+0x120>
10009454:	02d60633          	mul	a2,a2,a3
10009458:	014786b3          	add	a3,a5,s4
1000945c:	8245                	srli	a2,a2,0x11
1000945e:	02e60733          	mul	a4,a2,a4
10009462:	8d19                	sub	a0,a0,a4
10009464:	0546                	slli	a0,a0,0x11
10009466:	8141                	srli	a0,a0,0x10
10009468:	9562                	add	a0,a0,s8
1000946a:	00054703          	lbu	a4,0(a0)
1000946e:	00154503          	lbu	a0,1(a0)
10009472:	1a79                	addi	s4,s4,-2
10009474:	97d2                	add	a5,a5,s4
10009476:	00e78023          	sb	a4,0(a5)
1000947a:	fea68fa3          	sb	a0,-1(a3)
1000947e:	8532                	mv	a0,a2
10009480:	fac42603          	lw	a2,-84(s0)
10009484:	00cae633          	or	a2,s5,a2
10009488:	c219                	beqz	a2,1000948e <core::fmt::num::imp::<impl u64>::_fmt+0x130>
1000948a:	8dc9                	or	a1,a1,a0
1000948c:	cd81                	beqz	a1,100094a4 <core::fmt::num::imp::<impl u64>::_fmt+0x146>
1000948e:	0506                	slli	a0,a0,0x1
10009490:	8979                	andi	a0,a0,30
10009492:	9562                	add	a0,a0,s8
10009494:	00154503          	lbu	a0,1(a0)
10009498:	1a7d                	addi	s4,s4,-1
1000949a:	fb840593          	addi	a1,s0,-72
1000949e:	95d2                	add	a1,a1,s4
100094a0:	00a58023          	sb	a0,0(a1)
100094a4:	4551                	li	a0,20
100094a6:	fb840713          	addi	a4,s0,-72
100094aa:	414507b3          	sub	a5,a0,s4
100094ae:	9752                	add	a4,a4,s4
100094b0:	4605                	li	a2,1
100094b2:	fb442503          	lw	a0,-76(s0)
100094b6:	fb042583          	lw	a1,-80(s0)
100094ba:	4681                	li	a3,0
100094bc:	fffff097          	auipc	ra,0xfffff
100094c0:	9ea080e7          	jalr	-1558(ra) # 10007ea6 <core::fmt::Formatter::pad_integral>
100094c4:	40f6                	lw	ra,92(sp)
100094c6:	4466                	lw	s0,88(sp)
100094c8:	44d6                	lw	s1,84(sp)
100094ca:	4946                	lw	s2,80(sp)
100094cc:	49b6                	lw	s3,76(sp)
100094ce:	4a26                	lw	s4,72(sp)
100094d0:	4a96                	lw	s5,68(sp)
100094d2:	4b06                	lw	s6,64(sp)
100094d4:	5bf2                	lw	s7,60(sp)
100094d6:	5c62                	lw	s8,56(sp)
100094d8:	5cd2                	lw	s9,52(sp)
100094da:	5d42                	lw	s10,48(sp)
100094dc:	5db2                	lw	s11,44(sp)
100094de:	6125                	addi	sp,sp,96
100094e0:	8082                	ret
100094e2:	4a51                	li	s4,20
100094e4:	8556                	mv	a0,s5
100094e6:	00aab613          	sltiu	a2,s5,10
100094ea:	0015b693          	seqz	a3,a1
100094ee:	8e75                	and	a2,a2,a3
100094f0:	d639                	beqz	a2,1000943e <core::fmt::num::imp::<impl u64>::_fmt+0xe0>
100094f2:	b779                	j	10009480 <core::fmt::num::imp::<impl u64>::_fmt+0x122>

100094f4 <<&T as core::fmt::Debug>::fmt>:
100094f4:	1141                	addi	sp,sp,-16
100094f6:	c606                	sw	ra,12(sp)
100094f8:	c422                	sw	s0,8(sp)
100094fa:	0800                	addi	s0,sp,16
100094fc:	4150                	lw	a2,4(a0)
100094fe:	4108                	lw	a0,0(a0)
10009500:	465c                	lw	a5,12(a2)
10009502:	40b2                	lw	ra,12(sp)
10009504:	4422                	lw	s0,8(sp)
10009506:	0141                	addi	sp,sp,16
10009508:	8782                	jr	a5

1000950a <<&T as core::fmt::Display>::fmt>:
1000950a:	1141                	addi	sp,sp,-16
1000950c:	c606                	sw	ra,12(sp)
1000950e:	c422                	sw	s0,8(sp)
10009510:	0800                	addi	s0,sp,16
10009512:	4114                	lw	a3,0(a0)
10009514:	4150                	lw	a2,4(a0)
10009516:	852e                	mv	a0,a1
10009518:	85b6                	mv	a1,a3
1000951a:	40b2                	lw	ra,12(sp)
1000951c:	4422                	lw	s0,8(sp)
1000951e:	0141                	addi	sp,sp,16
10009520:	fffff317          	auipc	t1,0xfffff
10009524:	c0630067          	jr	-1018(t1) # 10008126 <core::fmt::Formatter::pad>

10009528 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
10009528:	7139                	addi	sp,sp,-64
1000952a:	de06                	sw	ra,60(sp)
1000952c:	dc22                	sw	s0,56(sp)
1000952e:	0080                	addi	s0,sp,64
10009530:	fca42423          	sw	a0,-56(s0)
10009534:	fcb42623          	sw	a1,-52(s0)
10009538:	fc840513          	addi	a0,s0,-56
1000953c:	100095b7          	lui	a1,0x10009
10009540:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10009544:	fcc40693          	addi	a3,s0,-52
10009548:	1000c737          	lui	a4,0x1000c
1000954c:	fa070713          	addi	a4,a4,-96 # 1000bfa0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
10009550:	4789                	li	a5,2
10009552:	fe042023          	sw	zero,-32(s0)
10009556:	fea42423          	sw	a0,-24(s0)
1000955a:	feb42623          	sw	a1,-20(s0)
1000955e:	fed42823          	sw	a3,-16(s0)
10009562:	feb42a23          	sw	a1,-12(s0)
10009566:	fe840513          	addi	a0,s0,-24
1000956a:	fce42823          	sw	a4,-48(s0)
1000956e:	fcf42a23          	sw	a5,-44(s0)
10009572:	fca42c23          	sw	a0,-40(s0)
10009576:	fcf42e23          	sw	a5,-36(s0)
1000957a:	fd040513          	addi	a0,s0,-48
1000957e:	85b2                	mv	a1,a2
10009580:	ffffe097          	auipc	ra,0xffffe
10009584:	16e080e7          	jalr	366(ra) # 100076ee <core::panicking::panic_fmt>

10009588 <core::slice::index::slice_index_order_fail::do_panic::runtime>:
10009588:	7139                	addi	sp,sp,-64
1000958a:	de06                	sw	ra,60(sp)
1000958c:	dc22                	sw	s0,56(sp)
1000958e:	0080                	addi	s0,sp,64
10009590:	fca42423          	sw	a0,-56(s0)
10009594:	fcb42623          	sw	a1,-52(s0)
10009598:	fc840513          	addi	a0,s0,-56
1000959c:	100095b7          	lui	a1,0x10009
100095a0:	1ac58593          	addi	a1,a1,428 # 100091ac <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100095a4:	fcc40693          	addi	a3,s0,-52
100095a8:	1000c737          	lui	a4,0x1000c
100095ac:	fd470713          	addi	a4,a4,-44 # 1000bfd4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
100095b0:	4789                	li	a5,2
100095b2:	fe042023          	sw	zero,-32(s0)
100095b6:	fea42423          	sw	a0,-24(s0)
100095ba:	feb42623          	sw	a1,-20(s0)
100095be:	fed42823          	sw	a3,-16(s0)
100095c2:	feb42a23          	sw	a1,-12(s0)
100095c6:	fe840513          	addi	a0,s0,-24
100095ca:	fce42823          	sw	a4,-48(s0)
100095ce:	fcf42a23          	sw	a5,-44(s0)
100095d2:	fca42c23          	sw	a0,-40(s0)
100095d6:	fcf42e23          	sw	a5,-36(s0)
100095da:	fd040513          	addi	a0,s0,-48
100095de:	85b2                	mv	a1,a2
100095e0:	ffffe097          	auipc	ra,0xffffe
100095e4:	10e080e7          	jalr	270(ra) # 100076ee <core::panicking::panic_fmt>

100095e8 <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
100095e8:	1141                	addi	sp,sp,-16
100095ea:	c606                	sw	ra,12(sp)
100095ec:	c422                	sw	s0,8(sp)
100095ee:	0800                	addi	s0,sp,16
100095f0:	6649                	lui	a2,0x12
100095f2:	1000c5b7          	lui	a1,0x1000c
100095f6:	fe458593          	addi	a1,a1,-28 # 1000bfe4 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
100095fa:	82f60613          	addi	a2,a2,-2001 # 1182f <.Lline_table_start0+0x9c0>
100095fe:	00c53633          	sltu	a2,a0,a2
10009602:	167d                	addi	a2,a2,-1
10009604:	8a45                	andi	a2,a2,17
10009606:	00261693          	slli	a3,a2,0x2
1000960a:	96ae                	add	a3,a3,a1
1000960c:	5294                	lw	a3,32(a3)
1000960e:	00b51713          	slli	a4,a0,0xb
10009612:	06ae                	slli	a3,a3,0xb
10009614:	00d736b3          	sltu	a3,a4,a3
10009618:	0016c693          	xori	a3,a3,1
1000961c:	068e                	slli	a3,a3,0x3
1000961e:	8e55                	or	a2,a2,a3
10009620:	00261693          	slli	a3,a2,0x2
10009624:	96ae                	add	a3,a3,a1
10009626:	4a94                	lw	a3,16(a3)
10009628:	06ae                	slli	a3,a3,0xb
1000962a:	00d736b3          	sltu	a3,a4,a3
1000962e:	0016c693          	xori	a3,a3,1
10009632:	068a                	slli	a3,a3,0x2
10009634:	8e55                	or	a2,a2,a3
10009636:	00261693          	slli	a3,a2,0x2
1000963a:	96ae                	add	a3,a3,a1
1000963c:	4694                	lw	a3,8(a3)
1000963e:	06ae                	slli	a3,a3,0xb
10009640:	00d736b3          	sltu	a3,a4,a3
10009644:	0016c693          	xori	a3,a3,1
10009648:	0686                	slli	a3,a3,0x1
1000964a:	8e55                	or	a2,a2,a3
1000964c:	00261693          	slli	a3,a2,0x2
10009650:	96ae                	add	a3,a3,a1
10009652:	42d4                	lw	a3,4(a3)
10009654:	06ae                	slli	a3,a3,0xb
10009656:	00d736b3          	sltu	a3,a4,a3
1000965a:	0016c693          	xori	a3,a3,1
1000965e:	9636                	add	a2,a2,a3
10009660:	00261693          	slli	a3,a2,0x2
10009664:	96ae                	add	a3,a3,a1
10009666:	42d4                	lw	a3,4(a3)
10009668:	06ae                	slli	a3,a3,0xb
1000966a:	00d736b3          	sltu	a3,a4,a3
1000966e:	0016c693          	xori	a3,a3,1
10009672:	9636                	add	a2,a2,a3
10009674:	00261693          	slli	a3,a2,0x2
10009678:	96ae                	add	a3,a3,a1
1000967a:	4294                	lw	a3,0(a3)
1000967c:	06ae                	slli	a3,a3,0xb
1000967e:	00e6c7b3          	xor	a5,a3,a4
10009682:	00e6b6b3          	sltu	a3,a3,a4
10009686:	0017b713          	seqz	a4,a5
1000968a:	9636                	add	a2,a2,a3
1000968c:	00c706b3          	add	a3,a4,a2
10009690:	02100613          	li	a2,33
10009694:	08d66b63          	bltu	a2,a3,1000972a <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
10009698:	00269713          	slli	a4,a3,0x2
1000969c:	972e                	add	a4,a4,a1
1000969e:	430c                	lw	a1,0(a4)
100096a0:	0155d793          	srli	a5,a1,0x15
100096a4:	00c69563          	bne	a3,a2,100096ae <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
100096a8:	2ef00613          	li	a2,751
100096ac:	a021                	j	100096b4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
100096ae:	4350                	lw	a2,4(a4)
100096b0:	8255                	srli	a2,a2,0x15
100096b2:	cab9                	beqz	a3,10009708 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
100096b4:	ffc72683          	lw	a3,-4(a4)
100096b8:	06ae                	slli	a3,a3,0xb
100096ba:	00b6d593          	srli	a1,a3,0xb
100096be:	fff7c693          	not	a3,a5
100096c2:	96b2                	add	a3,a3,a2
100096c4:	ce85                	beqz	a3,100096fc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100096c6:	2ef00713          	li	a4,751
100096ca:	86be                	mv	a3,a5
100096cc:	00f76463          	bltu	a4,a5,100096d4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
100096d0:	2ef00693          	li	a3,751
100096d4:	4701                	li	a4,0
100096d6:	8d0d                	sub	a0,a0,a1
100096d8:	167d                	addi	a2,a2,-1
100096da:	1000c837          	lui	a6,0x1000c
100096de:	06c80813          	addi	a6,a6,108 # 1000c06c <core::unicode::unicode_data::grapheme_extend::OFFSETS>
100096e2:	02f68963          	beq	a3,a5,10009714 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
100096e6:	00f805b3          	add	a1,a6,a5
100096ea:	0005c583          	lbu	a1,0(a1)
100096ee:	972e                	add	a4,a4,a1
100096f0:	00e56663          	bltu	a0,a4,100096fc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100096f4:	0785                	addi	a5,a5,1
100096f6:	fef616e3          	bne	a2,a5,100096e2 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
100096fa:	87b2                	mv	a5,a2
100096fc:	0017f513          	andi	a0,a5,1
10009700:	40b2                	lw	ra,12(sp)
10009702:	4422                	lw	s0,8(sp)
10009704:	0141                	addi	sp,sp,16
10009706:	8082                	ret
10009708:	4581                	li	a1,0
1000970a:	fff7c693          	not	a3,a5
1000970e:	96b2                	add	a3,a3,a2
10009710:	fadd                	bnez	a3,100096c6 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
10009712:	b7ed                	j	100096fc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10009714:	1000c637          	lui	a2,0x1000c
10009718:	f4860613          	addi	a2,a2,-184 # 1000bf48 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
1000971c:	2ef00593          	li	a1,751
10009720:	8536                	mv	a0,a3
10009722:	ffffe097          	auipc	ra,0xffffe
10009726:	0ba080e7          	jalr	186(ra) # 100077dc <core::panicking::panic_bounds_check>
1000972a:	1000c637          	lui	a2,0x1000c
1000972e:	f3860613          	addi	a2,a2,-200 # 1000bf38 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
10009732:	02200593          	li	a1,34
10009736:	8536                	mv	a0,a3
10009738:	ffffe097          	auipc	ra,0xffffe
1000973c:	0a4080e7          	jalr	164(ra) # 100077dc <core::panicking::panic_bounds_check>

10009740 <memcmp>:
10009740:	c605                	beqz	a2,10009768 <memcmp+0x28>
10009742:	1141                	addi	sp,sp,-16
10009744:	c606                	sw	ra,12(sp)
10009746:	c422                	sw	s0,8(sp)
10009748:	0800                	addi	s0,sp,16
1000974a:	00054683          	lbu	a3,0(a0)
1000974e:	0005c703          	lbu	a4,0(a1)
10009752:	00e69d63          	bne	a3,a4,1000976c <memcmp+0x2c>
10009756:	167d                	addi	a2,a2,-1
10009758:	0585                	addi	a1,a1,1
1000975a:	0505                	addi	a0,a0,1
1000975c:	f67d                	bnez	a2,1000974a <memcmp+0xa>
1000975e:	4501                	li	a0,0
10009760:	40b2                	lw	ra,12(sp)
10009762:	4422                	lw	s0,8(sp)
10009764:	0141                	addi	sp,sp,16
10009766:	8082                	ret
10009768:	4501                	li	a0,0
1000976a:	8082                	ret
1000976c:	40e68533          	sub	a0,a3,a4
10009770:	40b2                	lw	ra,12(sp)
10009772:	4422                	lw	s0,8(sp)
10009774:	0141                	addi	sp,sp,16
10009776:	8082                	ret

10009778 <__clzsi2>:
10009778:	1141                	addi	sp,sp,-16
1000977a:	c606                	sw	ra,12(sp)
1000977c:	c422                	sw	s0,8(sp)
1000977e:	0800                	addi	s0,sp,16
10009780:	01055793          	srli	a5,a0,0x10
10009784:	00f035b3          	snez	a1,a5
10009788:	0592                	slli	a1,a1,0x4
1000978a:	00b555b3          	srl	a1,a0,a1
1000978e:	1005b513          	sltiu	a0,a1,256
10009792:	00154613          	xori	a2,a0,1
10009796:	157d                	addi	a0,a0,-1
10009798:	9961                	andi	a0,a0,-8
1000979a:	060e                	slli	a2,a2,0x3
1000979c:	00c5d633          	srl	a2,a1,a2
100097a0:	01063593          	sltiu	a1,a2,16
100097a4:	0015c693          	xori	a3,a1,1
100097a8:	15fd                	addi	a1,a1,-1
100097aa:	99f1                	andi	a1,a1,-4
100097ac:	068a                	slli	a3,a3,0x2
100097ae:	00d656b3          	srl	a3,a2,a3
100097b2:	0046b613          	sltiu	a2,a3,4
100097b6:	00164713          	xori	a4,a2,1
100097ba:	167d                	addi	a2,a2,-1
100097bc:	9a79                	andi	a2,a2,-2
100097be:	0706                	slli	a4,a4,0x1
100097c0:	00e6d733          	srl	a4,a3,a4
100097c4:	00273693          	sltiu	a3,a4,2
100097c8:	0016c693          	xori	a3,a3,1
100097cc:	00d75733          	srl	a4,a4,a3
100097d0:	e781                	bnez	a5,100097d8 <__clzsi2+0x60>
100097d2:	02000793          	li	a5,32
100097d6:	a011                	j	100097da <__clzsi2+0x62>
100097d8:	47c1                	li	a5,16
100097da:	953e                	add	a0,a0,a5
100097dc:	952e                	add	a0,a0,a1
100097de:	9532                	add	a0,a0,a2
100097e0:	8d15                	sub	a0,a0,a3
100097e2:	8d19                	sub	a0,a0,a4
100097e4:	40b2                	lw	ra,12(sp)
100097e6:	4422                	lw	s0,8(sp)
100097e8:	0141                	addi	sp,sp,16
100097ea:	8082                	ret

100097ec <memcpy>:
100097ec:	1141                	addi	sp,sp,-16
100097ee:	c606                	sw	ra,12(sp)
100097f0:	c422                	sw	s0,8(sp)
100097f2:	0800                	addi	s0,sp,16
100097f4:	46c1                	li	a3,16
100097f6:	06d66163          	bltu	a2,a3,10009858 <memcpy+0x6c>
100097fa:	40a006b3          	neg	a3,a0
100097fe:	0036f813          	andi	a6,a3,3
10009802:	01050333          	add	t1,a0,a6
10009806:	00657d63          	bgeu	a0,t1,10009820 <memcpy+0x34>
1000980a:	87c2                	mv	a5,a6
1000980c:	86aa                	mv	a3,a0
1000980e:	872e                	mv	a4,a1
10009810:	00074883          	lbu	a7,0(a4)
10009814:	17fd                	addi	a5,a5,-1
10009816:	01168023          	sb	a7,0(a3)
1000981a:	0685                	addi	a3,a3,1
1000981c:	0705                	addi	a4,a4,1
1000981e:	fbed                	bnez	a5,10009810 <memcpy+0x24>
10009820:	95c2                	add	a1,a1,a6
10009822:	410603b3          	sub	t2,a2,a6
10009826:	ffc3f793          	andi	a5,t2,-4
1000982a:	0035f713          	andi	a4,a1,3
1000982e:	00f306b3          	add	a3,t1,a5
10009832:	e721                	bnez	a4,1000987a <memcpy+0x8e>
10009834:	00d37a63          	bgeu	t1,a3,10009848 <memcpy+0x5c>
10009838:	872e                	mv	a4,a1
1000983a:	4310                	lw	a2,0(a4)
1000983c:	00c32023          	sw	a2,0(t1)
10009840:	0311                	addi	t1,t1,4
10009842:	0711                	addi	a4,a4,4
10009844:	fed36be3          	bltu	t1,a3,1000983a <memcpy+0x4e>
10009848:	95be                	add	a1,a1,a5
1000984a:	0033f613          	andi	a2,t2,3
1000984e:	00c68733          	add	a4,a3,a2
10009852:	00e6e863          	bltu	a3,a4,10009862 <memcpy+0x76>
10009856:	a831                	j	10009872 <memcpy+0x86>
10009858:	86aa                	mv	a3,a0
1000985a:	00c50733          	add	a4,a0,a2
1000985e:	00e57a63          	bgeu	a0,a4,10009872 <memcpy+0x86>
10009862:	0005c703          	lbu	a4,0(a1)
10009866:	167d                	addi	a2,a2,-1
10009868:	00e68023          	sb	a4,0(a3)
1000986c:	0685                	addi	a3,a3,1
1000986e:	0585                	addi	a1,a1,1
10009870:	fa6d                	bnez	a2,10009862 <memcpy+0x76>
10009872:	40b2                	lw	ra,12(sp)
10009874:	4422                	lw	s0,8(sp)
10009876:	0141                	addi	sp,sp,16
10009878:	8082                	ret
1000987a:	fcd377e3          	bgeu	t1,a3,10009848 <memcpy+0x5c>
1000987e:	00359613          	slli	a2,a1,0x3
10009882:	ffc5f293          	andi	t0,a1,-4
10009886:	01867813          	andi	a6,a2,24
1000988a:	0002a703          	lw	a4,0(t0)
1000988e:	40c00633          	neg	a2,a2
10009892:	01867893          	andi	a7,a2,24
10009896:	0291                	addi	t0,t0,4
10009898:	0002a603          	lw	a2,0(t0)
1000989c:	01075e33          	srl	t3,a4,a6
100098a0:	01161733          	sll	a4,a2,a7
100098a4:	01c76733          	or	a4,a4,t3
100098a8:	00e32023          	sw	a4,0(t1)
100098ac:	0311                	addi	t1,t1,4
100098ae:	0291                	addi	t0,t0,4
100098b0:	8732                	mv	a4,a2
100098b2:	fed363e3          	bltu	t1,a3,10009898 <memcpy+0xac>
100098b6:	bf49                	j	10009848 <memcpy+0x5c>

100098b8 <memset>:
100098b8:	1141                	addi	sp,sp,-16
100098ba:	c606                	sw	ra,12(sp)
100098bc:	c422                	sw	s0,8(sp)
100098be:	0800                	addi	s0,sp,16
100098c0:	46c1                	li	a3,16
100098c2:	06d66263          	bltu	a2,a3,10009926 <memset+0x6e>
100098c6:	40a006b3          	neg	a3,a0
100098ca:	0036f813          	andi	a6,a3,3
100098ce:	01050733          	add	a4,a0,a6
100098d2:	00e57963          	bgeu	a0,a4,100098e4 <memset+0x2c>
100098d6:	87c2                	mv	a5,a6
100098d8:	86aa                	mv	a3,a0
100098da:	00b68023          	sb	a1,0(a3)
100098de:	17fd                	addi	a5,a5,-1
100098e0:	0685                	addi	a3,a3,1
100098e2:	ffe5                	bnez	a5,100098da <memset+0x22>
100098e4:	41060633          	sub	a2,a2,a6
100098e8:	ffc67693          	andi	a3,a2,-4
100098ec:	96ba                	add	a3,a3,a4
100098ee:	00d77e63          	bgeu	a4,a3,1000990a <memset+0x52>
100098f2:	0ff5f813          	zext.b	a6,a1
100098f6:	010107b7          	lui	a5,0x1010
100098fa:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc899d>
100098fe:	02f807b3          	mul	a5,a6,a5
10009902:	c31c                	sw	a5,0(a4)
10009904:	0711                	addi	a4,a4,4
10009906:	fed76ee3          	bltu	a4,a3,10009902 <memset+0x4a>
1000990a:	8a0d                	andi	a2,a2,3
1000990c:	00c68733          	add	a4,a3,a2
10009910:	00e6f763          	bgeu	a3,a4,1000991e <memset+0x66>
10009914:	00b68023          	sb	a1,0(a3)
10009918:	167d                	addi	a2,a2,-1
1000991a:	0685                	addi	a3,a3,1
1000991c:	fe65                	bnez	a2,10009914 <memset+0x5c>
1000991e:	40b2                	lw	ra,12(sp)
10009920:	4422                	lw	s0,8(sp)
10009922:	0141                	addi	sp,sp,16
10009924:	8082                	ret
10009926:	86aa                	mv	a3,a0
10009928:	00c50733          	add	a4,a0,a2
1000992c:	fee564e3          	bltu	a0,a4,10009914 <memset+0x5c>
10009930:	b7fd                	j	1000991e <memset+0x66>

10009932 <compiler_builtins::int::specialized_div_rem::u64_div_rem>:
10009932:	1141                	addi	sp,sp,-16
10009934:	c606                	sw	ra,12(sp)
10009936:	c422                	sw	s0,8(sp)
10009938:	0800                	addi	s0,sp,16
1000993a:	ced9                	beqz	a3,100099d8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
1000993c:	ef51                	bnez	a4,100099d8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
1000993e:	18060863          	beqz	a2,10009ace <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x19c>
10009942:	18d67e63          	bgeu	a2,a3,10009ade <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ac>
10009946:	0106d893          	srli	a7,a3,0x10
1000994a:	00c8b7b3          	sltu	a5,a7,a2
1000994e:	0017c813          	xori	a6,a5,1
10009952:	8336                	mv	t1,a3
10009954:	1ec8fb63          	bgeu	a7,a2,10009b4a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x218>
10009958:	0812                	slli	a6,a6,0x4
1000995a:	00835293          	srli	t0,t1,0x8
1000995e:	00c2b7b3          	sltu	a5,t0,a2
10009962:	0017c893          	xori	a7,a5,1
10009966:	1ec2fc63          	bgeu	t0,a2,10009b5e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x22c>
1000996a:	00389793          	slli	a5,a7,0x3
1000996e:	00435893          	srli	a7,t1,0x4
10009972:	0107e833          	or	a6,a5,a6
10009976:	00c8b7b3          	sltu	a5,a7,a2
1000997a:	0017c293          	xori	t0,a5,1
1000997e:	1ec8fd63          	bgeu	a7,a2,10009b78 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x246>
10009982:	028a                	slli	t0,t0,0x2
10009984:	00235893          	srli	a7,t1,0x2
10009988:	00586833          	or	a6,a6,t0
1000998c:	00c8b7b3          	sltu	a5,a7,a2
10009990:	0017c293          	xori	t0,a5,1
10009994:	00c8e363          	bltu	a7,a2,1000999a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
10009998:	8346                	mv	t1,a7
1000999a:	0286                	slli	t0,t0,0x1
1000999c:	00135793          	srli	a5,t1,0x1
100099a0:	00c7b7b3          	sltu	a5,a5,a2
100099a4:	0017c793          	xori	a5,a5,1
100099a8:	00f2e7b3          	or	a5,t0,a5
100099ac:	00f86833          	or	a6,a6,a5
100099b0:	1e081163          	bnez	a6,10009b92 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x260>
100099b4:	487d                	li	a6,31
100099b6:	fe080313          	addi	t1,a6,-32
100099ba:	010698b3          	sll	a7,a3,a6
100099be:	1e035463          	bgez	t1,10009ba6 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x274>
100099c2:	010712b3          	sll	t0,a4,a6
100099c6:	fff84793          	not	a5,a6
100099ca:	0016d713          	srli	a4,a3,0x1
100099ce:	00f75733          	srl	a4,a4,a5
100099d2:	00e2e3b3          	or	t2,t0,a4
100099d6:	aac9                	j	10009ba8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x276>
100099d8:	00e60763          	beq	a2,a4,100099e6 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xb4>
100099dc:	00e637b3          	sltu	a5,a2,a4
100099e0:	4281                	li	t0,0
100099e2:	c791                	beqz	a5,100099ee <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xbc>
100099e4:	a0c5                	j	10009ac4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
100099e6:	00d5b7b3          	sltu	a5,a1,a3
100099ea:	4281                	li	t0,0
100099ec:	efe1                	bnez	a5,10009ac4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
100099ee:	ca79                	beqz	a2,10009ac4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
100099f0:	01065893          	srli	a7,a2,0x10
100099f4:	00e8b7b3          	sltu	a5,a7,a4
100099f8:	0017c813          	xori	a6,a5,1
100099fc:	8332                	mv	t1,a2
100099fe:	10e8f163          	bgeu	a7,a4,10009b00 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ce>
10009a02:	0812                	slli	a6,a6,0x4
10009a04:	00835293          	srli	t0,t1,0x8
10009a08:	00e2b7b3          	sltu	a5,t0,a4
10009a0c:	0017c893          	xori	a7,a5,1
10009a10:	10e2f263          	bgeu	t0,a4,10009b14 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1e2>
10009a14:	00389793          	slli	a5,a7,0x3
10009a18:	00435893          	srli	a7,t1,0x4
10009a1c:	0107e833          	or	a6,a5,a6
10009a20:	00e8b7b3          	sltu	a5,a7,a4
10009a24:	0017c293          	xori	t0,a5,1
10009a28:	10e8f363          	bgeu	a7,a4,10009b2e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1fc>
10009a2c:	00229793          	slli	a5,t0,0x2
10009a30:	00235293          	srli	t0,t1,0x2
10009a34:	00f86833          	or	a6,a6,a5
10009a38:	00e2b7b3          	sltu	a5,t0,a4
10009a3c:	0017c893          	xori	a7,a5,1
10009a40:	00e2e363          	bltu	t0,a4,10009a46 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
10009a44:	8316                	mv	t1,t0
10009a46:	4281                	li	t0,0
10009a48:	0886                	slli	a7,a7,0x1
10009a4a:	00135793          	srli	a5,t1,0x1
10009a4e:	00e7b7b3          	sltu	a5,a5,a4
10009a52:	0017c793          	xori	a5,a5,1
10009a56:	00f8e8b3          	or	a7,a7,a5
10009a5a:	0016d313          	srli	t1,a3,0x1
10009a5e:	011868b3          	or	a7,a6,a7
10009a62:	01f8c793          	xori	a5,a7,31
10009a66:	00f35833          	srl	a6,t1,a5
10009a6a:	011717b3          	sll	a5,a4,a7
10009a6e:	0107e333          	or	t1,a5,a6
10009a72:	4785                	li	a5,1
10009a74:	01179833          	sll	a6,a5,a7
10009a78:	011693b3          	sll	t2,a3,a7
10009a7c:	a819                	j	10009a92 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x160>
10009a7e:	0013d893          	srli	a7,t2,0x1
10009a82:	01f31793          	slli	a5,t1,0x1f
10009a86:	00135313          	srli	t1,t1,0x1
10009a8a:	00f8e3b3          	or	t2,a7,a5
10009a8e:	00185813          	srli	a6,a6,0x1
10009a92:	0075b8b3          	sltu	a7,a1,t2
10009a96:	406607b3          	sub	a5,a2,t1
10009a9a:	411788b3          	sub	a7,a5,a7
10009a9e:	fe08c0e3          	bltz	a7,10009a7e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
10009aa2:	407585b3          	sub	a1,a1,t2
10009aa6:	00e88863          	beq	a7,a4,10009ab6 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x184>
10009aaa:	00e8b633          	sltu	a2,a7,a4
10009aae:	005862b3          	or	t0,a6,t0
10009ab2:	c619                	beqz	a2,10009ac0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x18e>
10009ab4:	a819                	j	10009aca <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10009ab6:	00d5b633          	sltu	a2,a1,a3
10009aba:	005862b3          	or	t0,a6,t0
10009abe:	e611                	bnez	a2,10009aca <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10009ac0:	8646                	mv	a2,a7
10009ac2:	bf75                	j	10009a7e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
10009ac4:	8816                	mv	a6,t0
10009ac6:	88b2                	mv	a7,a2
10009ac8:	aa15                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009aca:	4801                	li	a6,0
10009acc:	aa05                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009ace:	4801                	li	a6,0
10009ad0:	4881                	li	a7,0
10009ad2:	02d5d2b3          	divu	t0,a1,a3
10009ad6:	02d28633          	mul	a2,t0,a3
10009ada:	8d91                	sub	a1,a1,a2
10009adc:	a205                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009ade:	12d61a63          	bne	a2,a3,10009c12 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2e0>
10009ae2:	4881                	li	a7,0
10009ae4:	02c5d6b3          	divu	a3,a1,a2
10009ae8:	02c68633          	mul	a2,a3,a2
10009aec:	00d03833          	snez	a6,a3
10009af0:	16fd                	addi	a3,a3,-1
10009af2:	8d91                	sub	a1,a1,a2
10009af4:	00168293          	addi	t0,a3,1
10009af8:	0012b613          	seqz	a2,t0
10009afc:	9832                	add	a6,a6,a2
10009afe:	a8fd                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009b00:	8346                	mv	t1,a7
10009b02:	0812                	slli	a6,a6,0x4
10009b04:	0088d293          	srli	t0,a7,0x8
10009b08:	00e2b7b3          	sltu	a5,t0,a4
10009b0c:	0017c893          	xori	a7,a5,1
10009b10:	f0e2e2e3          	bltu	t0,a4,10009a14 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xe2>
10009b14:	8316                	mv	t1,t0
10009b16:	00389793          	slli	a5,a7,0x3
10009b1a:	0042d893          	srli	a7,t0,0x4
10009b1e:	0107e833          	or	a6,a5,a6
10009b22:	00e8b7b3          	sltu	a5,a7,a4
10009b26:	0017c293          	xori	t0,a5,1
10009b2a:	f0e8e1e3          	bltu	a7,a4,10009a2c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xfa>
10009b2e:	8346                	mv	t1,a7
10009b30:	00229793          	slli	a5,t0,0x2
10009b34:	0028d293          	srli	t0,a7,0x2
10009b38:	00f86833          	or	a6,a6,a5
10009b3c:	00e2b7b3          	sltu	a5,t0,a4
10009b40:	0017c893          	xori	a7,a5,1
10009b44:	f0e2f0e3          	bgeu	t0,a4,10009a44 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x112>
10009b48:	bdfd                	j	10009a46 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
10009b4a:	8346                	mv	t1,a7
10009b4c:	0812                	slli	a6,a6,0x4
10009b4e:	0088d293          	srli	t0,a7,0x8
10009b52:	00c2b7b3          	sltu	a5,t0,a2
10009b56:	0017c893          	xori	a7,a5,1
10009b5a:	e0c2e8e3          	bltu	t0,a2,1000996a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x38>
10009b5e:	8316                	mv	t1,t0
10009b60:	00389793          	slli	a5,a7,0x3
10009b64:	0042d893          	srli	a7,t0,0x4
10009b68:	0107e833          	or	a6,a5,a6
10009b6c:	00c8b7b3          	sltu	a5,a7,a2
10009b70:	0017c293          	xori	t0,a5,1
10009b74:	e0c8e7e3          	bltu	a7,a2,10009982 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x50>
10009b78:	8346                	mv	t1,a7
10009b7a:	028a                	slli	t0,t0,0x2
10009b7c:	0028d893          	srli	a7,a7,0x2
10009b80:	00586833          	or	a6,a6,t0
10009b84:	00c8b7b3          	sltu	a5,a7,a2
10009b88:	0017c293          	xori	t0,a5,1
10009b8c:	e0c8f6e3          	bgeu	a7,a2,10009998 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x66>
10009b90:	b529                	j	1000999a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
10009b92:	02000793          	li	a5,32
10009b96:	41078833          	sub	a6,a5,a6
10009b9a:	fe080313          	addi	t1,a6,-32
10009b9e:	010698b3          	sll	a7,a3,a6
10009ba2:	e20340e3          	bltz	t1,100099c2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x90>
10009ba6:	83c6                	mv	t2,a7
10009ba8:	4281                	li	t0,0
10009baa:	41f35713          	srai	a4,t1,0x1f
10009bae:	011778b3          	and	a7,a4,a7
10009bb2:	4785                	li	a5,1
10009bb4:	01079833          	sll	a6,a5,a6
10009bb8:	a819                	j	10009bce <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x29c>
10009bba:	0018d713          	srli	a4,a7,0x1
10009bbe:	01f39793          	slli	a5,t2,0x1f
10009bc2:	0013d393          	srli	t2,t2,0x1
10009bc6:	00f768b3          	or	a7,a4,a5
10009bca:	00185813          	srli	a6,a6,0x1
10009bce:	0115b733          	sltu	a4,a1,a7
10009bd2:	407607b3          	sub	a5,a2,t2
10009bd6:	8f99                	sub	a5,a5,a4
10009bd8:	fe07c1e3          	bltz	a5,10009bba <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
10009bdc:	411585b3          	sub	a1,a1,a7
10009be0:	005862b3          	or	t0,a6,t0
10009be4:	c399                	beqz	a5,10009bea <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2b8>
10009be6:	863e                	mv	a2,a5
10009be8:	bfc9                	j	10009bba <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
10009bea:	4801                	li	a6,0
10009bec:	4881                	li	a7,0
10009bee:	02d5d633          	divu	a2,a1,a3
10009bf2:	02d606b3          	mul	a3,a2,a3
10009bf6:	8d95                	sub	a1,a1,a3
10009bf8:	005662b3          	or	t0,a2,t0
10009bfc:	00552023          	sw	t0,0(a0)
10009c00:	01052223          	sw	a6,4(a0)
10009c04:	c50c                	sw	a1,8(a0)
10009c06:	01152623          	sw	a7,12(a0)
10009c0a:	40b2                	lw	ra,12(sp)
10009c0c:	4422                	lw	s0,8(sp)
10009c0e:	0141                	addi	sp,sp,16
10009c10:	8082                	ret
10009c12:	0106d293          	srli	t0,a3,0x10
10009c16:	02d65833          	divu	a6,a2,a3
10009c1a:	02d807b3          	mul	a5,a6,a3
10009c1e:	40f608b3          	sub	a7,a2,a5
10009c22:	02029e63          	bnez	t0,10009c5e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x32c>
10009c26:	0105d613          	srli	a2,a1,0x10
10009c2a:	08c2                	slli	a7,a7,0x10
10009c2c:	05c2                	slli	a1,a1,0x10
10009c2e:	00c8e733          	or	a4,a7,a2
10009c32:	81c1                	srli	a1,a1,0x10
10009c34:	02d75733          	divu	a4,a4,a3
10009c38:	02d707b3          	mul	a5,a4,a3
10009c3c:	8e1d                	sub	a2,a2,a5
10009c3e:	01071793          	slli	a5,a4,0x10
10009c42:	8341                	srli	a4,a4,0x10
10009c44:	01076833          	or	a6,a4,a6
10009c48:	0642                	slli	a2,a2,0x10
10009c4a:	8dd1                	or	a1,a1,a2
10009c4c:	02d5d633          	divu	a2,a1,a3
10009c50:	02d606b3          	mul	a3,a2,a3
10009c54:	8d95                	sub	a1,a1,a3
10009c56:	00c7e2b3          	or	t0,a5,a2
10009c5a:	4881                	li	a7,0
10009c5c:	b745                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009c5e:	00e88563          	beq	a7,a4,10009c68 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x336>
10009c62:	00e8b633          	sltu	a2,a7,a4
10009c66:	a019                	j	10009c6c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x33a>
10009c68:	00d5b633          	sltu	a2,a1,a3
10009c6c:	c219                	beqz	a2,10009c72 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x340>
10009c6e:	4281                	li	t0,0
10009c70:	b771                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009c72:	4301                	li	t1,0
10009c74:	0016d613          	srli	a2,a3,0x1
10009c78:	077e                	slli	a4,a4,0x1f
10009c7a:	01f69393          	slli	t2,a3,0x1f
10009c7e:	8f51                	or	a4,a4,a2
10009c80:	800002b7          	lui	t0,0x80000
10009c84:	a811                	j	10009c98 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x366>
10009c86:	0013d613          	srli	a2,t2,0x1
10009c8a:	01f71793          	slli	a5,a4,0x1f
10009c8e:	8305                	srli	a4,a4,0x1
10009c90:	00f663b3          	or	t2,a2,a5
10009c94:	0012d293          	srli	t0,t0,0x1
10009c98:	0075b7b3          	sltu	a5,a1,t2
10009c9c:	40e88633          	sub	a2,a7,a4
10009ca0:	8e1d                	sub	a2,a2,a5
10009ca2:	fe0642e3          	bltz	a2,10009c86 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
10009ca6:	407585b3          	sub	a1,a1,t2
10009caa:	0062e333          	or	t1,t0,t1
10009cae:	c219                	beqz	a2,10009cb4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x382>
10009cb0:	88b2                	mv	a7,a2
10009cb2:	bfd1                	j	10009c86 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
10009cb4:	4881                	li	a7,0
10009cb6:	02d5d633          	divu	a2,a1,a3
10009cba:	02d606b3          	mul	a3,a2,a3
10009cbe:	8d95                	sub	a1,a1,a3
10009cc0:	006662b3          	or	t0,a2,t1
10009cc4:	bf25                	j	10009bfc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>

10009cc6 <__udivdi3>:
10009cc6:	1101                	addi	sp,sp,-32
10009cc8:	ce06                	sw	ra,28(sp)
10009cca:	cc22                	sw	s0,24(sp)
10009ccc:	1000                	addi	s0,sp,32
10009cce:	8736                	mv	a4,a3
10009cd0:	86b2                	mv	a3,a2
10009cd2:	862e                	mv	a2,a1
10009cd4:	85aa                	mv	a1,a0
10009cd6:	fe840513          	addi	a0,s0,-24
10009cda:	00000097          	auipc	ra,0x0
10009cde:	c58080e7          	jalr	-936(ra) # 10009932 <compiler_builtins::int::specialized_div_rem::u64_div_rem>
10009ce2:	fe842503          	lw	a0,-24(s0)
10009ce6:	fec42583          	lw	a1,-20(s0)
10009cea:	40f2                	lw	ra,28(sp)
10009cec:	4462                	lw	s0,24(sp)
10009cee:	6105                	addi	sp,sp,32
10009cf0:	8082                	ret
	...

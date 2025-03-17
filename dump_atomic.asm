
target/riscv32imac-unknown-none-elf/debug/shift-test:     file format elf32-littleriscv


Disassembly of section .text:

10000000 <__stext>:
10000000:	100000b7          	lui	ra,0x10000
10000004:	00808067          	jr	8(ra) # 10000008 <_abs_start>

10000008 <_abs_start>:
10000008:	30405073          	csrwi	mie,0
1000000c:	34405073          	csrwi	mip,0

10000010 <.Lpcrel_hi0>:
10000010:	00000297          	auipc	t0,0x0
10000014:	18028293          	addi	t0,t0,384 # 10000190 <_pre_init_trap>
10000018:	30529073          	csrw	mtvec,t0
1000001c:	00000093          	li	ra,0
10000020:	00000113          	li	sp,0
10000024:	00000193          	li	gp,0
10000028:	00000213          	li	tp,0
1000002c:	00000293          	li	t0,0
10000030:	00000313          	li	t1,0
10000034:	00000393          	li	t2,0
10000038:	00000413          	li	s0,0
1000003c:	00000493          	li	s1,0
10000040:	00000693          	li	a3,0
10000044:	00000713          	li	a4,0
10000048:	00000793          	li	a5,0
1000004c:	00000813          	li	a6,0
10000050:	00000893          	li	a7,0
10000054:	00000913          	li	s2,0
10000058:	00000993          	li	s3,0
1000005c:	00000a13          	li	s4,0
10000060:	00000a93          	li	s5,0
10000064:	00000b13          	li	s6,0
10000068:	00000b93          	li	s7,0
1000006c:	00000c13          	li	s8,0
10000070:	00000c93          	li	s9,0
10000074:	00000d13          	li	s10,0
10000078:	00000d93          	li	s11,0
1000007c:	00000e13          	li	t3,0
10000080:	00000e93          	li	t4,0
10000084:	00000f13          	li	t5,0
10000088:	00000f93          	li	t6,0

1000008c <.Lpcrel_hi1>:
1000008c:	0000d197          	auipc	gp,0xd
10000090:	79418193          	addi	gp,gp,1940 # 1000d820 <__global_pointer$>
10000094:	f14023f3          	csrr	t2,mhartid
10000098:	000002b7          	lui	t0,0x0
1000009c:	00128293          	addi	t0,t0,1 # 1 <_max_hart_id>
100000a0:	0072f463          	bgeu	t0,t2,100000a8 <.Lpcrel_hi1+0x1c>
100000a4:	1de0006f          	j	10000282 <abort>
100000a8:	000002b7          	lui	t0,0x0
100000ac:	40028293          	addi	t0,t0,1024 # 400 <_hart_stack_size>
100000b0:	025382b3          	mul	t0,t2,t0

100000b4 <.Lpcrel_hi2>:
100000b4:	00040317          	auipc	t1,0x40
100000b8:	f4c30313          	addi	t1,t1,-180 # 10040000 <__sstack>
100000bc:	40530333          	sub	t1,t1,t0
100000c0:	ff037113          	andi	sp,t1,-16
100000c4:	00010433          	add	s0,sp,zero
100000c8:	ff010113          	addi	sp,sp,-16
100000cc:	00a12023          	sw	a0,0(sp)
100000d0:	00b12223          	sw	a1,4(sp)
100000d4:	00c12423          	sw	a2,8(sp)
100000d8:	f1402573          	csrr	a0,mhartid
100000dc:	00000097          	auipc	ra,0x0
100000e0:	088080e7          	jalr	136(ra) # 10000164 <_mp_hook>
100000e4:	00050293          	mv	t0,a0
100000e8:	04050e63          	beqz	a0,10000144 <.Lpcrel_hi7+0x18>
100000ec:	00000097          	auipc	ra,0x0
100000f0:	074080e7          	jalr	116(ra) # 10000160 <__pre_init>

100000f4 <.Lpcrel_hi3>:
100000f4:	0000d297          	auipc	t0,0xd
100000f8:	f2c28293          	addi	t0,t0,-212 # 1000d020 <pullNextTime>

100000fc <.Lpcrel_hi4>:
100000fc:	0000d517          	auipc	a0,0xd
10000100:	f4450513          	addi	a0,a0,-188 # 1000d040 <__rust_alloc_error_handler_should_panic>

10000104 <.Lpcrel_hi5>:
10000104:	0000d317          	auipc	t1,0xd
10000108:	f1c30313          	addi	t1,t1,-228 # 1000d020 <pullNextTime>
1000010c:	00a2fc63          	bgeu	t0,a0,10000124 <.Lpcrel_hi6>
10000110:	00032383          	lw	t2,0(t1)
10000114:	00430313          	addi	t1,t1,4
10000118:	0072a023          	sw	t2,0(t0)
1000011c:	00428293          	addi	t0,t0,4
10000120:	fea2e8e3          	bltu	t0,a0,10000110 <.Lpcrel_hi5+0xc>

10000124 <.Lpcrel_hi6>:
10000124:	0000d297          	auipc	t0,0xd
10000128:	f1c28293          	addi	t0,t0,-228 # 1000d040 <__rust_alloc_error_handler_should_panic>

1000012c <.Lpcrel_hi7>:
1000012c:	0001f397          	auipc	t2,0x1f
10000130:	cf438393          	addi	t2,t2,-780 # 1001ee20 <__ebss>
10000134:	0072f863          	bgeu	t0,t2,10000144 <.Lpcrel_hi7+0x18>
10000138:	0002a023          	sw	zero,0(t0)
1000013c:	00428293          	addi	t0,t0,4
10000140:	fe72ece3          	bltu	t0,t2,10000138 <.Lpcrel_hi7+0xc>
10000144:	00000097          	auipc	ra,0x0
10000148:	034080e7          	jalr	52(ra) # 10000178 <_setup_interrupts>
1000014c:	00012503          	lw	a0,0(sp)
10000150:	00412583          	lw	a1,4(sp)
10000154:	00812603          	lw	a2,8(sp)
10000158:	01010113          	addi	sp,sp,16
1000015c:	1d30106f          	j	10001b2e <main>

10000160 <__pre_init>:
10000160:	00008067          	ret

10000164 <_mp_hook>:
10000164:	00050663          	beqz	a0,10000170 <_mp_hook+0xc>
10000168:	10500073          	wfi
1000016c:	ffdff06f          	j	10000168 <_mp_hook+0x4>
10000170:	00100513          	li	a0,1
10000174:	00008067          	ret

10000178 <_setup_interrupts>:
10000178:	00000297          	auipc	t0,0x0
1000017c:	02828293          	addi	t0,t0,40 # 100001a0 <_start_trap>
10000180:	30529073          	csrw	mtvec,t0
10000184:	00008067          	ret

10000188 <ExceptionHandler>:
10000188:	0000006f          	j	10000188 <ExceptionHandler>

1000018c <MachineExternal>:
1000018c:	0000006f          	j	1000018c <MachineExternal>

10000190 <_pre_init_trap>:
10000190:	0000006f          	j	10000190 <_pre_init_trap>
	...

100001a0 <_start_trap>:
100001a0:	fc010113          	addi	sp,sp,-64
100001a4:	00112023          	sw	ra,0(sp)
100001a8:	00512223          	sw	t0,4(sp)
100001ac:	00612423          	sw	t1,8(sp)
100001b0:	00712623          	sw	t2,12(sp)
100001b4:	01c12823          	sw	t3,16(sp)
100001b8:	01d12a23          	sw	t4,20(sp)
100001bc:	01e12c23          	sw	t5,24(sp)
100001c0:	01f12e23          	sw	t6,28(sp)
100001c4:	02a12023          	sw	a0,32(sp)
100001c8:	02b12223          	sw	a1,36(sp)
100001cc:	02c12423          	sw	a2,40(sp)
100001d0:	02d12623          	sw	a3,44(sp)
100001d4:	02e12823          	sw	a4,48(sp)
100001d8:	02f12a23          	sw	a5,52(sp)
100001dc:	03012c23          	sw	a6,56(sp)
100001e0:	03112e23          	sw	a7,60(sp)
100001e4:	00010533          	add	a0,sp,zero
100001e8:	04c000ef          	jal	10000234 <_start_trap_rust>
100001ec:	00012083          	lw	ra,0(sp)
100001f0:	00412283          	lw	t0,4(sp)
100001f4:	00812303          	lw	t1,8(sp)
100001f8:	00c12383          	lw	t2,12(sp)
100001fc:	01012e03          	lw	t3,16(sp)
10000200:	01412e83          	lw	t4,20(sp)
10000204:	01812f03          	lw	t5,24(sp)
10000208:	01c12f83          	lw	t6,28(sp)
1000020c:	02012503          	lw	a0,32(sp)
10000210:	02412583          	lw	a1,36(sp)
10000214:	02812603          	lw	a2,40(sp)
10000218:	02c12683          	lw	a3,44(sp)
1000021c:	03012703          	lw	a4,48(sp)
10000220:	03412783          	lw	a5,52(sp)
10000224:	03812803          	lw	a6,56(sp)
10000228:	03c12883          	lw	a7,60(sp)
1000022c:	04010113          	addi	sp,sp,64
10000230:	30200073          	mret

10000234 <_start_trap_rust>:
#[cfg_attr(
    any(target_arch = "riscv32", target_arch = "riscv64"),
    link_section = ".trap.rust"
)]
#[export_name = "_start_trap_rust"]
pub unsafe extern "C" fn start_trap_rust(trap_frame: *const TrapFrame) {
10000234:	7179                	addi	sp,sp,-48
10000236:	d606                	sw	ra,44(sp)
10000238:	c62a                	sw	a0,12(sp)
1000023a:	ce2a                	sw	a0,28(sp)
        #[cfg(feature = "v-trap")]
        fn DefaultHandler();
        fn _dispatch_exception(trap_frame: &TrapFrame, code: usize);
    }

    match xcause::read().cause() {
1000023c:	00005097          	auipc	ra,0x5
10000240:	5b2080e7          	jalr	1458(ra) # 100057ee <riscv::register::mcause::read>
10000244:	d02a                	sw	a0,32(sp)
10000246:	5502                	lw	a0,32(sp)
10000248:	cc2a                	sw	a0,24(sp)
1000024a:	0828                	addi	a0,sp,24
1000024c:	00005097          	auipc	ra,0x5
10000250:	656080e7          	jalr	1622(ra) # 100058a2 <riscv::register::mcause::Mcause::cause>
10000254:	c82a                	sw	a0,16(sp)
10000256:	ca2e                	sw	a1,20(sp)
10000258:	4542                	lw	a0,16(sp)
1000025a:	e909                	bnez	a0,1000026c <_start_trap_rust+0x38>
1000025c:	a009                	j	1000025e <_start_trap_rust+0x2a>
        #[cfg(not(feature = "v-trap"))]
        xcause::Trap::Interrupt(code) => _dispatch_core_interrupt(code),
1000025e:	4552                	lw	a0,20(sp)
10000260:	d22a                	sw	a0,36(sp)
10000262:	00006097          	auipc	ra,0x6
10000266:	918080e7          	jalr	-1768(ra) # 10005b7a <_dispatch_core_interrupt>
1000026a:	a809                	j	1000027c <_start_trap_rust+0x48>
1000026c:	4532                	lw	a0,12(sp)
        #[cfg(feature = "v-trap")]
        xcause::Trap::Interrupt(_) => DefaultHandler(),
        xcause::Trap::Exception(code) => _dispatch_exception(&*trap_frame, code),
1000026e:	45d2                	lw	a1,20(sp)
10000270:	d42e                	sw	a1,40(sp)
10000272:	00006097          	auipc	ra,0x6
10000276:	8bc080e7          	jalr	-1860(ra) # 10005b2e <_dispatch_exception>
1000027a:	a009                	j	1000027c <_start_trap_rust+0x48>
    }
}
1000027c:	50b2                	lw	ra,44(sp)
1000027e:	6145                	addi	sp,sp,48
10000280:	8082                	ret

10000282 <abort>:
10000282:	0000006f          	j	10000282 <abort>

10000286 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
    #[stable(feature = "fn_once_output", since = "1.12.0")]
    type Output;

    /// Performs the call operation.
    #[unstable(feature = "fn_traits", issue = "29625")]
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output;
10000286:	1141                	addi	sp,sp,-16
10000288:	c606                	sw	ra,12(sp)
1000028a:	c22e                	sw	a1,4(sp)
1000028c:	c42a                	sw	a0,8(sp)
1000028e:	4108                	lw	a0,0(a0)
10000290:	4592                	lw	a1,4(sp)
10000292:	00000097          	auipc	ra,0x0
10000296:	2dc080e7          	jalr	732(ra) # 1000056e <shift_test::__risc_v_rt__main::{{closure}}>
1000029a:	40b2                	lw	ra,12(sp)
1000029c:	0141                	addi	sp,sp,16
1000029e:	8082                	ret

100002a0 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
100002a0:	1141                	addi	sp,sp,-16
100002a2:	c606                	sw	ra,12(sp)
100002a4:	c22e                	sw	a1,4(sp)
100002a6:	c42a                	sw	a0,8(sp)
100002a8:	4108                	lw	a0,0(a0)
100002aa:	4592                	lw	a1,4(sp)
100002ac:	00000097          	auipc	ra,0x0
100002b0:	2ac080e7          	jalr	684(ra) # 10000558 <shift_test::__risc_v_rt__main::{{closure}}>
100002b4:	40b2                	lw	ra,12(sp)
100002b6:	0141                	addi	sp,sp,16
100002b8:	8082                	ret

100002ba <core::ops::function::FnOnce::call_once>:
100002ba:	1141                	addi	sp,sp,-16
100002bc:	c606                	sw	ra,12(sp)
100002be:	c02e                	sw	a1,0(sp)
100002c0:	c232                	sw	a2,4(sp)
100002c2:	4582                	lw	a1,0(sp)
100002c4:	4612                	lw	a2,4(sp)
100002c6:	00000097          	auipc	ra,0x0
100002ca:	2d8080e7          	jalr	728(ra) # 1000059e <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
100002ce:	40b2                	lw	ra,12(sp)
100002d0:	0141                	addi	sp,sp,16
100002d2:	8082                	ret

100002d4 <core::ptr::drop_in_place<alloc::sync::Weak<freertos_rust::queue::Queue<i32>,&alloc::alloc::Global>>>:
/// ```
#[stable(feature = "drop_in_place", since = "1.8.0")]
#[lang = "drop_in_place"]
#[allow(unconditional_recursion)]
#[rustc_diagnostic_item = "ptr_drop_in_place"]
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
100002d4:	1141                	addi	sp,sp,-16
100002d6:	c606                	sw	ra,12(sp)
100002d8:	c42a                	sw	a0,8(sp)
100002da:	00000097          	auipc	ra,0x0
100002de:	0d2080e7          	jalr	210(ra) # 100003ac <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop>
100002e2:	40b2                	lw	ra,12(sp)
100002e4:	0141                	addi	sp,sp,16
100002e6:	8082                	ret

100002e8 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
100002e8:	1141                	addi	sp,sp,-16
100002ea:	c606                	sw	ra,12(sp)
100002ec:	c42a                	sw	a0,8(sp)
100002ee:	00006097          	auipc	ra,0x6
100002f2:	76c080e7          	jalr	1900(ra) # 10006a5a <core::ptr::drop_in_place<alloc::string::String>>
100002f6:	40b2                	lw	ra,12(sp)
100002f8:	0141                	addi	sp,sp,16
100002fa:	8082                	ret

100002fc <core::ptr::drop_in_place<freertos_rust::queue::Queue<i32>>>:
100002fc:	1141                	addi	sp,sp,-16
100002fe:	c606                	sw	ra,12(sp)
10000300:	c42a                	sw	a0,8(sp)
10000302:	00000097          	auipc	ra,0x0
10000306:	16e080e7          	jalr	366(ra) # 10000470 <<freertos_rust::queue::Queue<T> as core::ops::drop::Drop>::drop>
1000030a:	40b2                	lw	ra,12(sp)
1000030c:	0141                	addi	sp,sp,16
1000030e:	8082                	ret

10000310 <core::ptr::drop_in_place<shift_test::__risc_v_rt__main::{{closure}}>>:
10000310:	1141                	addi	sp,sp,-16
10000312:	c606                	sw	ra,12(sp)
10000314:	c42a                	sw	a0,8(sp)
10000316:	00000097          	auipc	ra,0x0
1000031a:	022080e7          	jalr	34(ra) # 10000338 <core::ptr::drop_in_place<alloc::sync::Arc<freertos_rust::queue::Queue<i32>>>>
1000031e:	40b2                	lw	ra,12(sp)
10000320:	0141                	addi	sp,sp,16
10000322:	8082                	ret

10000324 <core::ptr::drop_in_place<shift_test::__risc_v_rt__main::{{closure}}>>:
10000324:	1141                	addi	sp,sp,-16
10000326:	c606                	sw	ra,12(sp)
10000328:	c42a                	sw	a0,8(sp)
1000032a:	00000097          	auipc	ra,0x0
1000032e:	00e080e7          	jalr	14(ra) # 10000338 <core::ptr::drop_in_place<alloc::sync::Arc<freertos_rust::queue::Queue<i32>>>>
10000332:	40b2                	lw	ra,12(sp)
10000334:	0141                	addi	sp,sp,16
10000336:	8082                	ret

10000338 <core::ptr::drop_in_place<alloc::sync::Arc<freertos_rust::queue::Queue<i32>>>>:
10000338:	1141                	addi	sp,sp,-16
1000033a:	c606                	sw	ra,12(sp)
1000033c:	c42a                	sw	a0,8(sp)
1000033e:	00000097          	auipc	ra,0x0
10000342:	00e080e7          	jalr	14(ra) # 1000034c <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop>
10000346:	40b2                	lw	ra,12(sp)
10000348:	0141                	addi	sp,sp,16
1000034a:	8082                	ret

1000034c <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop>:
    ///
    /// drop(foo);    // Doesn't print anything
    /// drop(foo2);   // Prints "dropped!"
    /// ```
    #[inline]
    fn drop(&mut self) {
1000034c:	7139                	addi	sp,sp,-64
1000034e:	de06                	sw	ra,60(sp)
10000350:	c62a                	sw	a0,12(sp)
10000352:	c82a                	sw	a0,16(sp)
10000354:	4585                	li	a1,1
            /// ```
            #[inline]
            #[$stable]
            #[$cfg_cas]
            #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
            pub fn fetch_sub(&self, val: $int_type, order: Ordering) -> $int_type {
10000356:	ca2e                	sw	a1,20(sp)
10000358:	00b10da3          	sb	a1,27(sp)

/// Returns the previous value (like __sync_fetch_and_sub).
#[inline]
#[cfg(target_has_atomic)]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn atomic_sub<T: Copy>(dst: *mut T, val: T, order: Ordering) -> T {
1000035c:	ce2e                	sw	a1,28(sp)
1000035e:	02b10123          	sb	a1,34(sp)
10000362:	4609                	li	a2,2
/// ```
#[inline]
#[stable(feature = "rust1", since = "1.0.0")]
#[rustc_diagnostic_item = "fence"]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub fn fence(order: Ordering) {
10000364:	02c101a3          	sb	a2,35(sp)
/// Used by the format_args!() macro to create a fmt::Arguments object.
#[doc(hidden)]
#[unstable(feature = "fmt_internals", issue = "none")]
impl<'a> Arguments<'a> {
    #[inline]
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000368:	1000a637          	lui	a2,0x1000a
1000036c:	8ec60613          	addi	a2,a2,-1812 # 100098ec <.Lanon.06f2b0c035cb6258b21c0a3b563b67db.1>
10000370:	d232                	sw	a2,36(sp)
10000372:	1000a637          	lui	a2,0x1000a
10000376:	97c60613          	addi	a2,a2,-1668 # 1000997c <.Lanon.06f2b0c035cb6258b21c0a3b563b67db.3>
1000037a:	d432                	sw	a2,40(sp)
    #[inline(always)]
    pub const unsafe fn as_ref<'a>(&self) -> &'a T {
        // SAFETY: the caller must guarantee that `self` meets all the
        // requirements for a reference.
        // `cast_const` avoids a mutable raw pointer deref.
        unsafe { &*self.as_ptr().cast_const() }
1000037c:	4108                	lw	a0,0(a0)
        // Because `fetch_sub` is already atomic, we do not need to synchronize
        // with other threads unless we are going to delete the object. This
        // same logic applies to the below `fetch_sub` to the `weak` count.
        if self.inner().strong.fetch_sub(1, Release) != 1 {
1000037e:	d62a                	sw	a0,44(sp)
                unsafe { atomic_sub(self.v.get(), val, order) }
10000380:	d82a                	sw	a0,48(sp)
    #[rustc_never_returns_null_ptr]
    pub const fn get(&self) -> *mut T {
        // We can just cast the pointer from `UnsafeCell<T>` to `T` because of
        // #[repr(transparent)]. This exploits std's special status, there is
        // no guarantee for user code that this will work in future versions of the compiler!
        self as *const UnsafeCell<T> as *const T as *mut T
10000382:	da2a                	sw	a0,52(sp)
10000384:	567d                	li	a2,-1
            Release => intrinsics::atomic_xsub_release(dst, val),
10000386:	02c5252f          	amoadd.w.rl	a0,a2,(a0)
1000038a:	dc2a                	sw	a0,56(sp)
1000038c:	5562                	lw	a0,56(sp)
1000038e:	00b51b63          	bne	a0,a1,100003a4 <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop+0x58>
10000392:	a009                	j	10000394 <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop+0x48>
10000394:	4532                	lw	a0,12(sp)
    // SAFETY: using an atomic fence is safe.
    unsafe {
        match order {
            Acquire => intrinsics::atomic_fence_acquire(),
10000396:	0230000f          	fence	r,rw
            "Arcs backed by a static should never reach a strong count of 0. \
            Likely decrement_strong_count or from_raw were called too many times.",
        );

        unsafe {
            self.drop_slow();
1000039a:	00002097          	auipc	ra,0x2
1000039e:	9d4080e7          	jalr	-1580(ra) # 10001d6e <alloc::sync::Arc<T,A>::drop_slow>
100003a2:	a011                	j	100003a6 <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop+0x5a>
        }
    }
100003a4:	a009                	j	100003a6 <<alloc::sync::Arc<T,A> as core::ops::drop::Drop>::drop+0x5a>
100003a6:	50f2                	lw	ra,60(sp)
100003a8:	6121                	addi	sp,sp,64
100003aa:	8082                	ret

100003ac <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop>:
    /// drop(weak_foo);   // Doesn't print anything
    /// drop(foo);        // Prints "dropped!"
    ///
    /// assert!(other_weak_foo.upgrade().is_none());
    /// ```
    fn drop(&mut self) {
100003ac:	7119                	addi	sp,sp,-128
100003ae:	de86                	sw	ra,124(sp)
100003b0:	ca2a                	sw	a0,20(sp)
100003b2:	d22a                	sw	a0,36(sp)
100003b4:	4585                	li	a1,1
            pub fn fetch_sub(&self, val: $int_type, order: Ordering) -> $int_type {
100003b6:	d42e                	sw	a1,40(sp)
100003b8:	02b107a3          	sb	a1,47(sp)
unsafe fn atomic_sub<T: Copy>(dst: *mut T, val: T, order: Ordering) -> T {
100003bc:	d82e                	sw	a1,48(sp)
100003be:	02b10b23          	sb	a1,54(sp)
100003c2:	4589                	li	a1,2
pub fn fence(order: Ordering) {
100003c4:	02b10ba3          	sb	a1,55(sp)
100003c8:	1000a5b7          	lui	a1,0x1000a
100003cc:	8ec58593          	addi	a1,a1,-1812 # 100098ec <.Lanon.06f2b0c035cb6258b21c0a3b563b67db.1>
100003d0:	dc2e                	sw	a1,56(sp)
100003d2:	1000a5b7          	lui	a1,0x1000a
100003d6:	a0458593          	addi	a1,a1,-1532 # 10009a04 <.Lanon.06f2b0c035cb6258b21c0a3b563b67db.5>
100003da:	de2e                	sw	a1,60(sp)
        let ptr = self.ptr.as_ptr();
100003dc:	4108                	lw	a0,0(a0)
100003de:	cc2a                	sw	a0,24(sp)
100003e0:	c0aa                	sw	a0,64(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100003e2:	c2aa                	sw	a0,68(sp)
        if is_dangling(ptr) {
100003e4:	c4aa                	sw	a0,72(sp)
100003e6:	55fd                	li	a1,-1
100003e8:	02b50763          	beq	a0,a1,10000416 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0x6a>
100003ec:	a009                	j	100003ee <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0x42>
100003ee:	4562                	lw	a0,24(sp)
            Some(unsafe { WeakInner { strong: &(*ptr).strong, weak: &(*ptr).weak } })
100003f0:	00450593          	addi	a1,a0,4
100003f4:	ce2e                	sw	a1,28(sp)
100003f6:	d02a                	sw	a0,32(sp)
        //
        // It's not necessary to check for the locked state here, because the
        // weak count can only be locked if there was precisely one weak ref,
        // meaning that drop could only subsequently run ON that remaining weak
        // ref, which can only happen after the lock is released.
        let inner = if let Some(inner) = self.inner() { inner } else { return };
100003f8:	4572                	lw	a0,28(sp)
100003fa:	c6aa                	sw	a0,76(sp)
100003fc:	5582                	lw	a1,32(sp)
100003fe:	c8ae                	sw	a1,80(sp)
                unsafe { atomic_sub(self.v.get(), val, order) }
10000400:	caaa                	sw	a0,84(sp)
10000402:	ccaa                	sw	a0,88(sp)
10000404:	55fd                	li	a1,-1
            Release => intrinsics::atomic_xsub_release(dst, val),
10000406:	02b5252f          	amoadd.w.rl	a0,a1,(a0)
1000040a:	ceaa                	sw	a0,92(sp)
1000040c:	4576                	lw	a0,92(sp)
1000040e:	4585                	li	a1,1

        if inner.weak.fetch_sub(1, Release) == 1 {
10000410:	00b50463          	beq	a0,a1,10000418 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0x6c>
10000414:	a80d                	j	10000446 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0x9a>

            unsafe {
                self.alloc.deallocate(self.ptr.cast(), Layout::for_value_raw(self.ptr.as_ptr()))
            }
        }
    }
10000416:	a891                	j	1000046a <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0xbe>
10000418:	4552                	lw	a0,20(sp)
            Acquire => intrinsics::atomic_fence_acquire(),
1000041a:	0230000f          	fence	r,rw
                self.alloc.deallocate(self.ptr.cast(), Layout::for_value_raw(self.ptr.as_ptr()))
1000041e:	00450593          	addi	a1,a0,4
10000422:	c22e                	sw	a1,4(sp)
10000424:	410c                	lw	a1,0(a0)
10000426:	c42e                	sw	a1,8(sp)
10000428:	d0ae                	sw	a1,96(sp)
1000042a:	4108                	lw	a0,0(a0)
1000042c:	d2aa                	sw	a0,100(sp)
1000042e:	d4aa                	sw	a0,104(sp)
10000430:	4531                	li	a0,12
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn size_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::size_of_val(val) }
10000432:	d6aa                	sw	a0,108(sp)
10000434:	5536                	lw	a0,108(sp)
10000436:	c62a                	sw	a0,12(sp)
10000438:	d8aa                	sw	a0,112(sp)
1000043a:	4511                	li	a0,4
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn align_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::min_align_of_val(val) }
1000043c:	daaa                	sw	a0,116(sp)
1000043e:	5556                	lw	a0,116(sp)
10000440:	c82a                	sw	a0,16(sp)
10000442:	dcaa                	sw	a0,120(sp)
                        "\n\nThis indicates a bug in the program. \
                        This Undefined Behavior check is optional, and cannot be relied on for safety."));
                }
            }

            if ::core::ub_checks::$kind() {
10000444:	a011                	j	10000448 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0x9c>
        if inner.weak.fetch_sub(1, Release) == 1 {
10000446:	a00d                	j	10000468 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0xbc>
10000448:	45c2                	lw	a1,16(sp)
1000044a:	4532                	lw	a0,12(sp)
                precondition_check($($arg,)*);
1000044c:	00000097          	auipc	ra,0x0
10000450:	2c4080e7          	jalr	708(ra) # 10000710 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000454:	a009                	j	10000456 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0xaa>
10000456:	46b2                	lw	a3,12(sp)
10000458:	4642                	lw	a2,16(sp)
1000045a:	45a2                	lw	a1,8(sp)
1000045c:	4512                	lw	a0,4(sp)
                self.alloc.deallocate(self.ptr.cast(), Layout::for_value_raw(self.ptr.as_ptr()))
1000045e:	00001097          	auipc	ra,0x1
10000462:	d98080e7          	jalr	-616(ra) # 100011f6 <<&A as core::alloc::Allocator>::deallocate>
        if inner.weak.fetch_sub(1, Release) == 1 {
10000466:	a009                	j	10000468 <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0xbc>
    }
10000468:	a009                	j	1000046a <<alloc::sync::Weak<T,A> as core::ops::drop::Drop>::drop+0xbe>
1000046a:	50f6                	lw	ra,124(sp)
1000046c:	6109                	addi	sp,sp,128
1000046e:	8082                	ret

10000470 <<freertos_rust::queue::Queue<T> as core::ops::drop::Drop>::drop>:
        unsafe { freertos_rs_queue_messages_waiting(self.queue) }
    }
}

impl<T: Sized + Send> Drop for Queue<T> {
    fn drop(&mut self) {
10000470:	1141                	addi	sp,sp,-16
10000472:	c606                	sw	ra,12(sp)
10000474:	c42a                	sw	a0,8(sp)
        unsafe {
            freertos_rs_queue_delete(self.queue);
10000476:	4108                	lw	a0,0(a0)
10000478:	00005097          	auipc	ra,0x5
1000047c:	174080e7          	jalr	372(ra) # 100055ec <freertos_rs_queue_delete>
        }
    }
10000480:	40b2                	lw	ra,12(sp)
10000482:	0141                	addi	sp,sp,16
10000484:	8082                	ret

10000486 <core::result::Result<T,E>::expect>:
    /// Styles"](../../std/error/index.html#common-message-styles) in the
    /// [`std::error`](../../std/error/index.html) module docs.
    #[inline]
    #[track_caller]
    #[stable(feature = "result_expect", since = "1.4.0")]
    pub fn expect(self, msg: &str) -> T
10000486:	1101                	addi	sp,sp,-32
10000488:	c036                	sw	a3,0(sp)
1000048a:	c232                	sw	a2,4(sp)
1000048c:	c42e                	sw	a1,8(sp)
1000048e:	c62a                	sw	a0,12(sp)
10000490:	ca2e                	sw	a1,20(sp)
10000492:	cc32                	sw	a2,24(sp)
    where
        E: fmt::Debug,
    {
        match self {
10000494:	00054503          	lbu	a0,0(a0)
10000498:	8905                	andi	a0,a0,1
1000049a:	e519                	bnez	a0,100004a8 <core::result::Result<T,E>::expect+0x22>
1000049c:	a009                	j	1000049e <core::result::Result<T,E>::expect+0x18>
1000049e:	4532                	lw	a0,12(sp)
            Ok(t) => t,
100004a0:	4148                	lw	a0,4(a0)
100004a2:	ce2a                	sw	a0,28(sp)
            Err(e) => unwrap_failed(msg, &e),
        }
    }
100004a4:	6105                	addi	sp,sp,32
100004a6:	8082                	ret
100004a8:	4702                	lw	a4,0(sp)
100004aa:	4592                	lw	a1,4(sp)
100004ac:	4522                	lw	a0,8(sp)
100004ae:	4632                	lw	a2,12(sp)
            Err(e) => unwrap_failed(msg, &e),
100004b0:	00164603          	lbu	a2,1(a2)
100004b4:	00c109a3          	sb	a2,19(sp)
100004b8:	1000a6b7          	lui	a3,0x1000a
100004bc:	a0c68693          	addi	a3,a3,-1524 # 10009a0c <.Lanon.3a64e19e928cd8c5f2fd7693e87e9b8e.0>
100004c0:	01310613          	addi	a2,sp,19
100004c4:	00007097          	auipc	ra,0x7
100004c8:	414080e7          	jalr	1044(ra) # 100078d8 <core::result::unwrap_failed>

100004cc <core::result::Result<T,E>::expect>:
    pub fn expect(self, msg: &str) -> T
100004cc:	7179                	addi	sp,sp,-48
100004ce:	c43a                	sw	a4,8(sp)
100004d0:	c636                	sw	a3,12(sp)
100004d2:	c832                	sw	a2,16(sp)
100004d4:	ca2a                	sw	a0,20(sp)
100004d6:	00b10c23          	sb	a1,24(sp)
100004da:	d432                	sw	a2,40(sp)
100004dc:	d636                	sw	a3,44(sp)
        match self {
100004de:	01814503          	lbu	a0,24(sp)
100004e2:	45a9                	li	a1,10
100004e4:	00b51563          	bne	a0,a1,100004ee <core::result::Result<T,E>::expect+0x22>
100004e8:	a009                	j	100004ea <core::result::Result<T,E>::expect+0x1e>
    }
100004ea:	6145                	addi	sp,sp,48
100004ec:	8082                	ret
100004ee:	4722                	lw	a4,8(sp)
100004f0:	45b2                	lw	a1,12(sp)
100004f2:	4542                	lw	a0,16(sp)
            Err(e) => unwrap_failed(msg, &e),
100004f4:	46d2                	lw	a3,20(sp)
100004f6:	01814603          	lbu	a2,24(sp)
100004fa:	ce36                	sw	a3,28(sp)
100004fc:	02c10023          	sb	a2,32(sp)
10000500:	1000a6b7          	lui	a3,0x1000a
10000504:	a1c68693          	addi	a3,a3,-1508 # 10009a1c <.Lanon.3a64e19e928cd8c5f2fd7693e87e9b8e.1>
10000508:	0870                	addi	a2,sp,28
1000050a:	00007097          	auipc	ra,0x7
1000050e:	3ce080e7          	jalr	974(ra) # 100078d8 <core::result::unwrap_failed>

10000512 <core::result::Result<T,E>::expect>:
    pub fn expect(self, msg: &str) -> T
10000512:	1101                	addi	sp,sp,-32
10000514:	c036                	sw	a3,0(sp)
10000516:	c232                	sw	a2,4(sp)
10000518:	c42e                	sw	a1,8(sp)
1000051a:	c62a                	sw	a0,12(sp)
1000051c:	ca2e                	sw	a1,20(sp)
1000051e:	cc32                	sw	a2,24(sp)
        match self {
10000520:	00054503          	lbu	a0,0(a0)
10000524:	8905                	andi	a0,a0,1
10000526:	e519                	bnez	a0,10000534 <core::result::Result<T,E>::expect+0x22>
10000528:	a009                	j	1000052a <core::result::Result<T,E>::expect+0x18>
1000052a:	4532                	lw	a0,12(sp)
            Ok(t) => t,
1000052c:	4148                	lw	a0,4(a0)
1000052e:	ce2a                	sw	a0,28(sp)
    }
10000530:	6105                	addi	sp,sp,32
10000532:	8082                	ret
10000534:	4702                	lw	a4,0(sp)
10000536:	4592                	lw	a1,4(sp)
10000538:	4522                	lw	a0,8(sp)
1000053a:	4632                	lw	a2,12(sp)
            Err(e) => unwrap_failed(msg, &e),
1000053c:	00164603          	lbu	a2,1(a2)
10000540:	00c109a3          	sb	a2,19(sp)
10000544:	1000a6b7          	lui	a3,0x1000a
10000548:	a0c68693          	addi	a3,a3,-1524 # 10009a0c <.Lanon.3a64e19e928cd8c5f2fd7693e87e9b8e.0>
1000054c:	01310613          	addi	a2,sp,19
10000550:	00007097          	auipc	ra,0x7
10000554:	388080e7          	jalr	904(ra) # 100078d8 <core::result::unwrap_failed>

10000558 <shift_test::__risc_v_rt__main::{{closure}}>:

    Task::new()
        .name("send")
        .start({
            let queue = queue.clone();
            |_| {
10000558:	1141                	addi	sp,sp,-16
1000055a:	c606                	sw	ra,12(sp)
1000055c:	c22a                	sw	a0,4(sp)
1000055e:	c42e                	sw	a1,8(sp)
                send_task(queue);
10000560:	00001097          	auipc	ra,0x1
10000564:	318080e7          	jalr	792(ra) # 10001878 <shift_test::send_task>
            }
10000568:	40b2                	lw	ra,12(sp)
1000056a:	0141                	addi	sp,sp,16
1000056c:	8082                	ret

1000056e <shift_test::__risc_v_rt__main::{{closure}}>:

    Task::new()
        .name("recv")
        .start({
            let queue = queue.clone();
            |_| {
1000056e:	1141                	addi	sp,sp,-16
10000570:	c606                	sw	ra,12(sp)
10000572:	c22a                	sw	a0,4(sp)
10000574:	c42e                	sw	a1,8(sp)
                recv_task(queue);
10000576:	00001097          	auipc	ra,0x1
1000057a:	40c080e7          	jalr	1036(ra) # 10001982 <shift_test::recv_task>
            }
1000057e:	40b2                	lw	ra,12(sp)
10000580:	0141                	addi	sp,sp,16
10000582:	8082                	ret

10000584 <freertos_rust::units::DurationImpl<T>::infinite>:
            _time_units: PhantomData,
        }
    }

    /// An infinite duration
    pub fn infinite() -> Self {
10000584:	1141                	addi	sp,sp,-16
10000586:	c606                	sw	ra,12(sp)
        Self::ticks(T::get_max_wait())
10000588:	00002097          	auipc	ra,0x2
1000058c:	8e2080e7          	jalr	-1822(ra) # 10001e6a <<freertos_rust::units::FreeRtosTimeUnitsShimmed as freertos_rust::units::FreeRtosTimeUnits>::get_max_wait>
10000590:	00006097          	auipc	ra,0x6
10000594:	1b8080e7          	jalr	440(ra) # 10006748 <freertos_rust::units::DurationImpl<T>::ticks>
    }
10000598:	40b2                	lw	ra,12(sp)
1000059a:	0141                	addi	sp,sp,16
1000059c:	8082                	ret

1000059e <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ToOwned for str {
    type Owned = String;

    #[inline]
    fn to_owned(&self) -> String {
1000059e:	7179                	addi	sp,sp,-48
100005a0:	d606                	sw	ra,44(sp)
100005a2:	c42a                	sw	a0,8(sp)
100005a4:	cc2e                	sw	a1,24(sp)
100005a6:	ce32                	sw	a2,28(sp)
    #[must_use]
    #[inline(always)]
    #[allow(unused_attributes)]
    pub const fn as_bytes(&self) -> &[u8] {
        // SAFETY: const sound because we transmute two types with the same layout
        unsafe { mem::transmute(self) }
100005a8:	d22e                	sw	a1,36(sp)
100005aa:	d432                	sw	a2,40(sp)
100005ac:	0068                	addi	a0,sp,12

    #[cfg(not(no_global_oom_handling))]
    #[allow(missing_docs)]
    #[inline]
    pub fn to_vec<T: ConvertVec, A: Allocator>(s: &[T], alloc: A) -> Vec<T, A> {
        T::to_vec(s, alloc)
100005ae:	00006097          	auipc	ra,0x6
100005b2:	998080e7          	jalr	-1640(ra) # 10005f46 <<T as alloc::slice::hack::ConvertVec>::to_vec>
100005b6:	45a2                	lw	a1,8(sp)
    /// ```
    #[inline]
    #[must_use]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub unsafe fn from_utf8_unchecked(bytes: Vec<u8>) -> String {
        String { vec: bytes }
100005b8:	4552                	lw	a0,20(sp)
100005ba:	c588                	sw	a0,8(a1)
100005bc:	4542                	lw	a0,16(sp)
100005be:	c1c8                	sw	a0,4(a1)
100005c0:	4532                	lw	a0,12(sp)
100005c2:	c188                	sw	a0,0(a1)
        unsafe { String::from_utf8_unchecked(self.as_bytes().to_owned()) }
    }
100005c4:	50b2                	lw	ra,44(sp)
100005c6:	6145                	addi	sp,sp,48
100005c8:	8082                	ret

100005ca <core::fmt::rt::Argument::new_display>:
            },
        }
    }

    #[inline]
    pub fn new_display<T: Display>(x: &T) -> Argument<'_> {
100005ca:	1141                	addi	sp,sp,-16
100005cc:	c02e                	sw	a1,0(sp)
100005ce:	85aa                	mv	a1,a0
100005d0:	4502                	lw	a0,0(sp)
100005d2:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
100005d4:	c22a                	sw	a0,4(sp)
100005d6:	10009537          	lui	a0,0x10009
100005da:	30c50513          	addi	a0,a0,780 # 1000930c <core::fmt::num::imp::<impl core::fmt::Display for i32>::fmt>
100005de:	c42a                	sw	a0,8(sp)
        Argument {
100005e0:	4522                	lw	a0,8(sp)
100005e2:	c1c8                	sw	a0,4(a1)
100005e4:	4512                	lw	a0,4(sp)
100005e6:	c188                	sw	a0,0(a1)
        Self::new(x, Display::fmt)
    }
100005e8:	0141                	addi	sp,sp,16
100005ea:	8082                	ret

100005ec <core::fmt::rt::Argument::new_debug>:
    #[inline]
    pub fn new_debug<T: Debug>(x: &T) -> Argument<'_> {
100005ec:	1141                	addi	sp,sp,-16
100005ee:	c02e                	sw	a1,0(sp)
100005f0:	85aa                	mv	a1,a0
100005f2:	4502                	lw	a0,0(sp)
100005f4:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
100005f6:	c22a                	sw	a0,4(sp)
100005f8:	10001537          	lui	a0,0x10001
100005fc:	75a50513          	addi	a0,a0,1882 # 1000175a <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt>
10000600:	c42a                	sw	a0,8(sp)
        Argument {
10000602:	4522                	lw	a0,8(sp)
10000604:	c1c8                	sw	a0,4(a1)
10000606:	4512                	lw	a0,4(sp)
10000608:	c188                	sw	a0,0(a1)
        Self::new(x, Debug::fmt)
    }
1000060a:	0141                	addi	sp,sp,16
1000060c:	8082                	ret

1000060e <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000060e:	7139                	addi	sp,sp,-64
10000610:	c42e                	sw	a1,8(sp)
10000612:	c62a                	sw	a0,12(sp)
10000614:	86b2                	mv	a3,a2
10000616:	c836                	sw	a3,16(sp)
10000618:	d62a                	sw	a0,44(sp)
1000061a:	d82e                	sw	a1,48(sp)
1000061c:	02c10ba3          	sb	a2,55(sp)
10000620:	1000a537          	lui	a0,0x1000a
10000624:	a5850513          	addi	a0,a0,-1448 # 10009a58 <.Lanon.90d482922c46e39667f03cc0cc0499d8.1>
10000628:	dc2a                	sw	a0,56(sp)
        #[doc(alias = "popcnt")]
        #[must_use = "this returns the result of the operation, \
                      without modifying the original"]
        #[inline(always)]
        pub const fn count_ones(self) -> u32 {
            return intrinsics::ctpop(self);
1000062a:	0015d513          	srli	a0,a1,0x1
1000062e:	55555637          	lui	a2,0x55555
10000632:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000636:	8d71                	and	a0,a0,a2
10000638:	8d89                	sub	a1,a1,a0
1000063a:	33333537          	lui	a0,0x33333
1000063e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000642:	00c5f533          	and	a0,a1,a2
10000646:	8189                	srli	a1,a1,0x2
10000648:	8df1                	and	a1,a1,a2
1000064a:	952e                	add	a0,a0,a1
1000064c:	00455593          	srli	a1,a0,0x4
10000650:	952e                	add	a0,a0,a1
10000652:	0f0f15b7          	lui	a1,0xf0f1
10000656:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
1000065a:	8d6d                	and	a0,a0,a1
1000065c:	010105b7          	lui	a1,0x1010
10000660:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10000664:	02b50533          	mul	a0,a0,a1
10000668:	8161                	srli	a0,a0,0x18
1000066a:	de2a                	sw	a0,60(sp)
1000066c:	5572                	lw	a0,60(sp)
1000066e:	4585                	li	a1,1
    /// ```
    #[must_use]
    #[inline]
    #[unstable(feature = "pointer_is_aligned_to", issue = "96284")]
    pub fn is_aligned_to(self, align: usize) -> bool {
        if !align.is_power_of_two() {
10000670:	00b51b63          	bne	a0,a1,10000686 <core::ptr::read_volatile::precondition_check+0x78>
10000674:	a009                	j	10000676 <core::ptr::read_volatile::precondition_check+0x68>
10000676:	4532                	lw	a0,12(sp)
10000678:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000067a:	862a                	mv	a2,a0
1000067c:	c232                	sw	a2,4(sp)
            panic!("is_aligned_to: align is not a power-of-two");
        }

        self.addr() & (align - 1) == 0
1000067e:	15fd                	addi	a1,a1,-1
10000680:	8d6d                	and	a0,a0,a1
    const_eval_select!(
        @capture { ptr: *const (), align: usize, is_zst: bool } -> bool:
        if const {
            is_zst || !ptr.is_null()
        } else {
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10000682:	cd1d                	beqz	a0,100006c0 <core::ptr::read_volatile::precondition_check+0xb2>
10000684:	a091                	j	100006c8 <core::ptr::read_volatile::precondition_check+0xba>
        const { assert!(N <= 1) };
        Arguments { pieces, fmt: None, args: &[] }
10000686:	1000a537          	lui	a0,0x1000a
1000068a:	a5850513          	addi	a0,a0,-1448 # 10009a58 <.Lanon.90d482922c46e39667f03cc0cc0499d8.1>
1000068e:	ca2a                	sw	a0,20(sp)
10000690:	4505                	li	a0,1
10000692:	cc2a                	sw	a0,24(sp)
10000694:	1000a537          	lui	a0,0x1000a
10000698:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
1000069c:	b4c50513          	addi	a0,a0,-1204
100006a0:	4148                	lw	a0,4(a0)
100006a2:	d22e                	sw	a1,36(sp)
100006a4:	d42a                	sw	a0,40(sp)
100006a6:	4511                	li	a0,4
100006a8:	ce2a                	sw	a0,28(sp)
100006aa:	4501                	li	a0,0
100006ac:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100006ae:	1000a5b7          	lui	a1,0x1000a
100006b2:	bd458593          	addi	a1,a1,-1068 # 10009bd4 <.Lanon.90d482922c46e39667f03cc0cc0499d8.5>
100006b6:	0848                	addi	a0,sp,20
100006b8:	00007097          	auipc	ra,0x7
100006bc:	088080e7          	jalr	136(ra) # 10007740 <core::panicking::panic_fmt>
100006c0:	4542                	lw	a0,16(sp)
100006c2:	8905                	andi	a0,a0,1
100006c4:	e511                	bnez	a0,100006d0 <core::ptr::read_volatile::precondition_check+0xc2>
100006c6:	a011                	j	100006ca <core::ptr::read_volatile::precondition_check+0xbc>
            "ptr::read_volatile requires that the pointer argument is aligned and non-null",
            (
                addr: *const () = src as *const (),
                align: usize = align_of::<T>(),
                is_zst: bool = T::IS_ZST,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
100006c8:	a029                	j	100006d2 <core::ptr::read_volatile::precondition_check+0xc4>
100006ca:	4512                	lw	a0,4(sp)
100006cc:	ed09                	bnez	a0,100006e6 <core::ptr::read_volatile::precondition_check+0xd8>
100006ce:	a011                	j	100006d2 <core::ptr::read_volatile::precondition_check+0xc4>
100006d0:	a819                	j	100006e6 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100006d2:	1000a537          	lui	a0,0x1000a
100006d6:	a6050513          	addi	a0,a0,-1440 # 10009a60 <.Lanon.90d482922c46e39667f03cc0cc0499d8.2>
100006da:	0e300593          	li	a1,227
100006de:	00007097          	auipc	ra,0x7
100006e2:	10e080e7          	jalr	270(ra) # 100077ec <core::panicking::panic_nounwind>
            }
100006e6:	6121                	addi	sp,sp,64
100006e8:	8082                	ret

100006ea <core::alloc::layout::Layout::from_size_align_unchecked>:
    /// [`Layout::from_size_align`].
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_unchecked", since = "1.36.0")]
    #[must_use]
    #[inline]
    pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Self {
100006ea:	1101                	addi	sp,sp,-32
100006ec:	ce06                	sw	ra,28(sp)
100006ee:	c62e                	sw	a1,12(sp)
100006f0:	c82a                	sw	a0,16(sp)
100006f2:	ca2a                	sw	a0,20(sp)
100006f4:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
100006f6:	a009                	j	100006f8 <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
100006f8:	45b2                	lw	a1,12(sp)
100006fa:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
100006fc:	00000097          	auipc	ra,0x0
10000700:	014080e7          	jalr	20(ra) # 10000710 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000704:	a009                	j	10000706 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
10000706:	45c2                	lw	a1,16(sp)
10000708:	4532                	lw	a0,12(sp)
                align: usize = align,
            ) => Layout::is_size_align_valid(size, align)
        );
        // SAFETY: the caller is required to uphold the preconditions.
        unsafe { Layout { size, align: mem::transmute(align) } }
    }
1000070a:	40f2                	lw	ra,28(sp)
1000070c:	6105                	addi	sp,sp,32
1000070e:	8082                	ret

10000710 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000710:	1141                	addi	sp,sp,-16
10000712:	c606                	sw	ra,12(sp)
10000714:	c22a                	sw	a0,4(sp)
10000716:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10000718:	00009097          	auipc	ra,0x9
1000071c:	9d4080e7          	jalr	-1580(ra) # 100090ec <core::alloc::layout::Layout::is_size_align_valid>
10000720:	ed01                	bnez	a0,10000738 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10000722:	a009                	j	10000724 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000724:	1000a537          	lui	a0,0x1000a
10000728:	be450513          	addi	a0,a0,-1052 # 10009be4 <.Lanon.724ed0ede757673edd848f72468da463.0>
1000072c:	11900593          	li	a1,281
10000730:	00007097          	auipc	ra,0x7
10000734:	0bc080e7          	jalr	188(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10000738:	40b2                	lw	ra,12(sp)
1000073a:	0141                	addi	sp,sp,16
1000073c:	8082                	ret

1000073e <core::str::<impl str>::len>:
    pub const fn len(&self) -> usize {
1000073e:	1141                	addi	sp,sp,-16
10000740:	c22e                	sw	a1,4(sp)
10000742:	85aa                	mv	a1,a0
10000744:	4512                	lw	a0,4(sp)
10000746:	c42e                	sw	a1,8(sp)
10000748:	c62a                	sw	a0,12(sp)
    }
1000074a:	0141                	addi	sp,sp,16
1000074c:	8082                	ret

1000074e <core::alloc::global::GlobalAlloc::alloc_zeroed>:
    /// allocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn alloc_zeroed(&self, layout: Layout) -> *mut u8 {
1000074e:	7179                	addi	sp,sp,-48
10000750:	d606                	sw	ra,44(sp)
10000752:	c82e                	sw	a1,16(sp)
10000754:	ca32                	sw	a2,20(sp)
10000756:	cc2a                	sw	a0,24(sp)
10000758:	4581                	li	a1,0
#[rustc_allowed_through_unstable_modules = "import this function via `std::mem` instead"]
#[rustc_const_stable(feature = "const_ptr_write", since = "1.83.0")]
#[inline(always)]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
#[rustc_diagnostic_item = "ptr_write_bytes"]
pub const unsafe fn write_bytes<T>(dst: *mut T, val: u8, count: usize) {
1000075a:	00b10fa3          	sb	a1,31(sp)
1000075e:	080c                	addi	a1,sp,16
        let size = layout.size();
10000760:	d02e                	sw	a1,32(sp)
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use]
    #[inline]
    pub const fn size(&self) -> usize {
        self.size
10000762:	45d2                	lw	a1,20(sp)
10000764:	c42e                	sw	a1,8(sp)
10000766:	d22e                	sw	a1,36(sp)
        // SAFETY: the safety contract for `alloc` must be upheld by the caller.
        let ptr = unsafe { self.alloc(layout) };
10000768:	45c2                	lw	a1,16(sp)
1000076a:	4652                	lw	a2,20(sp)
1000076c:	00006097          	auipc	ra,0x6
10000770:	4da080e7          	jalr	1242(ra) # 10006c46 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000774:	85aa                	mv	a1,a0
10000776:	c62e                	sw	a1,12(sp)
10000778:	d42a                	sw	a0,40(sp)
        if !ptr.is_null() {
1000077a:	e119                	bnez	a0,10000780 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
1000077c:	a009                	j	1000077e <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
1000077e:	a011                	j	10000782 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
            if ::core::ub_checks::$kind() {
10000780:	a029                	j	1000078a <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
10000782:	4532                	lw	a0,12(sp)
            // SAFETY: as allocation succeeded, the region from `ptr`
            // of size `size` is guaranteed to be valid for writes.
            unsafe { ptr::write_bytes(ptr, 0, size) };
        }
        ptr
    }
10000784:	50b2                	lw	ra,44(sp)
10000786:	6145                	addi	sp,sp,48
10000788:	8082                	ret
1000078a:	4532                	lw	a0,12(sp)
1000078c:	45a2                	lw	a1,8(sp)
            check_language_ub,
            "ptr::write_bytes requires that the destination pointer is aligned and non-null",
            (
                addr: *const () = dst as *const (),
                align: usize = align_of::<T>(),
                zero_size: bool = T::IS_ZST || count == 0,
1000078e:	0015b613          	seqz	a2,a1
10000792:	4585                	li	a1,1
                precondition_check($($arg,)*);
10000794:	00000097          	auipc	ra,0x0
10000798:	6b2080e7          	jalr	1714(ra) # 10000e46 <core::intrinsics::write_bytes::precondition_check>
            if ::core::ub_checks::$kind() {
1000079c:	a009                	j	1000079e <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
1000079e:	4622                	lw	a2,8(sp)
100007a0:	4532                	lw	a0,12(sp)
100007a2:	4581                	li	a1,0
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
        );
        write_bytes(dst, val, count)
100007a4:	00009097          	auipc	ra,0x9
100007a8:	094080e7          	jalr	148(ra) # 10009838 <memset>
        if !ptr.is_null() {
100007ac:	bfd9                	j	10000782 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

100007ae <core::alloc::global::GlobalAlloc::realloc>:
    /// reallocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
100007ae:	711d                	addi	sp,sp,-96
100007b0:	ce86                	sw	ra,92(sp)
100007b2:	c23a                	sw	a4,4(sp)
100007b4:	c42e                	sw	a1,8(sp)
100007b6:	c62a                	sw	a0,12(sp)
100007b8:	ca32                	sw	a2,20(sp)
100007ba:	cc36                	sw	a3,24(sp)
100007bc:	d62a                	sw	a0,44(sp)
100007be:	d82e                	sw	a1,48(sp)
100007c0:	da3a                	sw	a4,52(sp)
100007c2:	0848                	addi	a0,sp,20
        // SAFETY: the caller must ensure that the `new_size` does not overflow.
        // `layout.align()` comes from a `Layout` and is thus guaranteed to be valid.
        let new_layout = unsafe { Layout::from_size_align_unchecked(new_size, layout.align()) };
100007c4:	dc2a                	sw	a0,56(sp)
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use = "this returns the minimum alignment, \
                  without modifying the layout"]
    #[inline]
    pub const fn align(&self) -> usize {
        self.align.as_usize()
100007c6:	4552                	lw	a0,20(sp)

    /// Returns the alignment as a [`usize`].
    #[unstable(feature = "ptr_alignment_type", issue = "102070")]
    #[inline]
    pub const fn as_usize(self) -> usize {
        self.0 as usize
100007c8:	d42a                	sw	a0,40(sp)
100007ca:	5522                	lw	a0,40(sp)
100007cc:	c82a                	sw	a0,16(sp)
100007ce:	de2a                	sw	a0,60(sp)
100007d0:	a009                	j	100007d2 <core::alloc::global::GlobalAlloc::realloc+0x24>
100007d2:	45c2                	lw	a1,16(sp)
100007d4:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
100007d6:	00000097          	auipc	ra,0x0
100007da:	f3a080e7          	jalr	-198(ra) # 10000710 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100007de:	a009                	j	100007e0 <core::alloc::global::GlobalAlloc::realloc+0x32>
100007e0:	4612                	lw	a2,4(sp)
100007e2:	45c2                	lw	a1,16(sp)
100007e4:	4532                	lw	a0,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100007e6:	c0ae                	sw	a1,64(sp)
100007e8:	c2b2                	sw	a2,68(sp)
        // SAFETY: the caller must ensure that `new_layout` is greater than zero.
        let new_ptr = unsafe { self.alloc(new_layout) };
100007ea:	00006097          	auipc	ra,0x6
100007ee:	45c080e7          	jalr	1116(ra) # 10006c46 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100007f2:	85aa                	mv	a1,a0
100007f4:	c02e                	sw	a1,0(sp)
100007f6:	c4aa                	sw	a0,72(sp)
        if !new_ptr.is_null() {
100007f8:	e119                	bnez	a0,100007fe <core::alloc::global::GlobalAlloc::realloc+0x50>
100007fa:	a009                	j	100007fc <core::alloc::global::GlobalAlloc::realloc+0x4e>
100007fc:	a00d                	j	1000081e <core::alloc::global::GlobalAlloc::realloc+0x70>
100007fe:	4512                	lw	a0,4(sp)
10000800:	45a2                	lw	a1,8(sp)
            // SAFETY: the previously allocated block cannot overlap the newly allocated block.
            // The safety contract for `dealloc` must be upheld by the caller.
            unsafe {
                ptr::copy_nonoverlapping(ptr, new_ptr, cmp::min(layout.size(), new_size));
10000802:	c6ae                	sw	a1,76(sp)
10000804:	084c                	addi	a1,sp,20
10000806:	c8ae                	sw	a1,80(sp)
        self.size
10000808:	45e2                	lw	a1,24(sp)
1000080a:	d02e                	sw	a1,32(sp)
1000080c:	d22a                	sw	a0,36(sp)
1000080e:	104c                	addi	a1,sp,36
    #[rustc_diagnostic_item = "cmp_ord_min"]
    fn min(self, other: Self) -> Self
    where
        Self: Sized,
    {
        if other < self { other } else { self }
10000810:	caae                	sw	a1,84(sp)
10000812:	100c                	addi	a1,sp,32
10000814:	ccae                	sw	a1,88(sp)
                #[inline]
                fn partial_cmp(&self, other: &$t) -> Option<Ordering> {
                    Some(crate::intrinsics::three_way_compare(*self, *other))
                }
                #[inline(always)]
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10000816:	5582                	lw	a1,32(sp)
        if other < self { other } else { self }
10000818:	00b56a63          	bltu	a0,a1,1000082c <core::alloc::global::GlobalAlloc::realloc+0x7e>
1000081c:	a029                	j	10000826 <core::alloc::global::GlobalAlloc::realloc+0x78>
1000081e:	4502                	lw	a0,0(sp)
                self.dealloc(ptr, layout);
            }
        }
        new_ptr
    }
10000820:	40f6                	lw	ra,92(sp)
10000822:	6125                	addi	sp,sp,96
10000824:	8082                	ret
10000826:	5502                	lw	a0,32(sp)
10000828:	ce2a                	sw	a0,28(sp)
    }
1000082a:	a021                	j	10000832 <core::alloc::global::GlobalAlloc::realloc+0x84>
1000082c:	4512                	lw	a0,4(sp)
        if other < self { other } else { self }
1000082e:	ce2a                	sw	a0,28(sp)
    }
10000830:	a009                	j	10000832 <core::alloc::global::GlobalAlloc::realloc+0x84>
            if ::core::ub_checks::$kind() {
10000832:	a009                	j	10000834 <core::alloc::global::GlobalAlloc::realloc+0x86>
10000834:	4582                	lw	a1,0(sp)
10000836:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000838:	4772                	lw	a4,28(sp)
1000083a:	4685                	li	a3,1
1000083c:	8636                	mv	a2,a3
1000083e:	00000097          	auipc	ra,0x0
10000842:	6e4080e7          	jalr	1764(ra) # 10000f22 <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
10000846:	a009                	j	10000848 <core::alloc::global::GlobalAlloc::realloc+0x9a>
10000848:	45a2                	lw	a1,8(sp)
1000084a:	4502                	lw	a0,0(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
1000084c:	4672                	lw	a2,28(sp)
1000084e:	00009097          	auipc	ra,0x9
10000852:	f1e080e7          	jalr	-226(ra) # 1000976c <memcpy>
10000856:	45a2                	lw	a1,8(sp)
10000858:	4532                	lw	a0,12(sp)
                self.dealloc(ptr, layout);
1000085a:	4652                	lw	a2,20(sp)
1000085c:	46e2                	lw	a3,24(sp)
1000085e:	00006097          	auipc	ra,0x6
10000862:	40c080e7          	jalr	1036(ra) # 10006c6a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000866:	bf65                	j	1000081e <core::alloc::global::GlobalAlloc::realloc+0x70>

10000868 <freertos_rust::task::CurrentTask::delay>:
/// Helper methods to be performed on the task that is currently executing.
pub struct CurrentTask;

impl CurrentTask {
    /// Delay the execution of the current task.
    pub fn delay<D: DurationTicks>(delay: D) {
10000868:	1141                	addi	sp,sp,-16
1000086a:	c606                	sw	ra,12(sp)
1000086c:	c42a                	sw	a0,8(sp)
1000086e:	0028                	addi	a0,sp,8
        unsafe {
            freertos_rs_vTaskDelay(delay.to_ticks());
10000870:	00006097          	auipc	ra,0x6
10000874:	ee0080e7          	jalr	-288(ra) # 10006750 <<freertos_rust::units::DurationImpl<T> as freertos_rust::units::DurationTicks>::to_ticks>
10000878:	00005097          	auipc	ra,0x5
1000087c:	c42080e7          	jalr	-958(ra) # 100054ba <freertos_rs_vTaskDelay>
        }
    }
10000880:	40b2                	lw	ra,12(sp)
10000882:	0141                	addi	sp,sp,16
10000884:	8082                	ret

10000886 <freertos_rust::task::TaskBuilder::start>:
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
10000886:	1101                	addi	sp,sp,-32
10000888:	ce06                	sw	ra,28(sp)
1000088a:	c432                	sw	a2,8(sp)
1000088c:	c22e                	sw	a1,4(sp)
1000088e:	85aa                	mv	a1,a0
10000890:	4512                	lw	a0,4(sp)
10000892:	c62e                	sw	a1,12(sp)
10000894:	ca2a                	sw	a0,20(sp)
10000896:	cc32                	sw	a2,24(sp)
            &self.task_name,
10000898:	00001097          	auipc	ra,0x1
1000089c:	484080e7          	jalr	1156(ra) # 10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>
100008a0:	4712                	lw	a4,4(sp)
100008a2:	47a2                	lw	a5,8(sp)
100008a4:	862a                	mv	a2,a0
100008a6:	4532                	lw	a0,12(sp)
100008a8:	c832                	sw	a2,16(sp)
100008aa:	862e                	mv	a2,a1
100008ac:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
100008ae:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
100008b2:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
100008b6:	00000097          	auipc	ra,0x0
100008ba:	09e080e7          	jalr	158(ra) # 10000954 <freertos_rust::task::Task::spawn>
    }
100008be:	40f2                	lw	ra,28(sp)
100008c0:	6105                	addi	sp,sp,32
100008c2:	8082                	ret

100008c4 <freertos_rust::task::TaskBuilder::start>:
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
100008c4:	1101                	addi	sp,sp,-32
100008c6:	ce06                	sw	ra,28(sp)
100008c8:	c432                	sw	a2,8(sp)
100008ca:	c22e                	sw	a1,4(sp)
100008cc:	85aa                	mv	a1,a0
100008ce:	4512                	lw	a0,4(sp)
100008d0:	c62e                	sw	a1,12(sp)
100008d2:	ca2a                	sw	a0,20(sp)
100008d4:	cc32                	sw	a2,24(sp)
            &self.task_name,
100008d6:	00001097          	auipc	ra,0x1
100008da:	446080e7          	jalr	1094(ra) # 10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>
100008de:	4712                	lw	a4,4(sp)
100008e0:	47a2                	lw	a5,8(sp)
100008e2:	862a                	mv	a2,a0
100008e4:	4532                	lw	a0,12(sp)
100008e6:	c832                	sw	a2,16(sp)
100008e8:	862e                	mv	a2,a1
100008ea:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
100008ec:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
100008f0:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
100008f4:	00000097          	auipc	ra,0x0
100008f8:	00e080e7          	jalr	14(ra) # 10000902 <freertos_rust::task::Task::spawn>
    }
100008fc:	40f2                	lw	ra,28(sp)
100008fe:	6105                	addi	sp,sp,32
10000900:	8082                	ret

10000902 <freertos_rust::task::Task::spawn>:
    fn spawn<F>(
10000902:	7179                	addi	sp,sp,-48
10000904:	d606                	sw	ra,44(sp)
10000906:	c03e                	sw	a5,0(sp)
10000908:	c83a                	sw	a4,16(sp)
1000090a:	c636                	sw	a3,12(sp)
1000090c:	c432                	sw	a2,8(sp)
1000090e:	c22e                	sw	a1,4(sp)
10000910:	ca2a                	sw	a0,20(sp)
10000912:	cc2e                	sw	a1,24(sp)
10000914:	ce32                	sw	a2,28(sp)
10000916:	02d11023          	sh	a3,32(sp)
1000091a:	02e101a3          	sb	a4,35(sp)
1000091e:	d23e                	sw	a5,36(sp)
10000920:	d43e                	sw	a5,40(sp)
10000922:	4591                	li	a1,4
    #[stable(feature = "rust1", since = "1.0.0")]
    #[must_use]
    #[rustc_diagnostic_item = "box_new"]
    #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
    pub fn new(x: T) -> Self {
        return box_new(x);
10000924:	852e                	mv	a0,a1
10000926:	00000097          	auipc	ra,0x0
1000092a:	1c6080e7          	jalr	454(ra) # 10000aec <alloc::alloc::exchange_malloc>
1000092e:	4602                	lw	a2,0(sp)
10000930:	4692                	lw	a3,4(sp)
10000932:	4722                	lw	a4,8(sp)
10000934:	47b2                	lw	a5,12(sp)
10000936:	4842                	lw	a6,16(sp)
10000938:	85aa                	mv	a1,a0
1000093a:	4552                	lw	a0,20(sp)
1000093c:	c190                	sw	a2,0(a1)
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
1000093e:	1000a637          	lui	a2,0x1000a
10000942:	d0060613          	addi	a2,a2,-768 # 10009d00 <.Lanon.7f949fc5d7730d9c321b06c720ac4a97.0>
10000946:	00006097          	auipc	ra,0x6
1000094a:	c98080e7          	jalr	-872(ra) # 100065de <freertos_rust::task::Task::spawn_inner>
    }
1000094e:	50b2                	lw	ra,44(sp)
10000950:	6145                	addi	sp,sp,48
10000952:	8082                	ret

10000954 <freertos_rust::task::Task::spawn>:
    fn spawn<F>(
10000954:	7179                	addi	sp,sp,-48
10000956:	d606                	sw	ra,44(sp)
10000958:	c03e                	sw	a5,0(sp)
1000095a:	c83a                	sw	a4,16(sp)
1000095c:	c636                	sw	a3,12(sp)
1000095e:	c432                	sw	a2,8(sp)
10000960:	c22e                	sw	a1,4(sp)
10000962:	ca2a                	sw	a0,20(sp)
10000964:	cc2e                	sw	a1,24(sp)
10000966:	ce32                	sw	a2,28(sp)
10000968:	02d11023          	sh	a3,32(sp)
1000096c:	02e101a3          	sb	a4,35(sp)
10000970:	d23e                	sw	a5,36(sp)
10000972:	d43e                	sw	a5,40(sp)
10000974:	4591                	li	a1,4
10000976:	852e                	mv	a0,a1
10000978:	00000097          	auipc	ra,0x0
1000097c:	174080e7          	jalr	372(ra) # 10000aec <alloc::alloc::exchange_malloc>
10000980:	4602                	lw	a2,0(sp)
10000982:	4692                	lw	a3,4(sp)
10000984:	4722                	lw	a4,8(sp)
10000986:	47b2                	lw	a5,12(sp)
10000988:	4842                	lw	a6,16(sp)
1000098a:	85aa                	mv	a1,a0
1000098c:	4552                	lw	a0,20(sp)
1000098e:	c190                	sw	a2,0(a1)
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
10000990:	1000a637          	lui	a2,0x1000a
10000994:	d1060613          	addi	a2,a2,-752 # 10009d10 <.Lanon.7f949fc5d7730d9c321b06c720ac4a97.1>
10000998:	00006097          	auipc	ra,0x6
1000099c:	c46080e7          	jalr	-954(ra) # 100065de <freertos_rust::task::Task::spawn_inner>
    }
100009a0:	50b2                	lw	ra,44(sp)
100009a2:	6145                	addi	sp,sp,48
100009a4:	8082                	ret

100009a6 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt>:
    ($($T:ident)*) => {
        $(
            #[stable(feature = "rust1", since = "1.0.0")]
            impl fmt::Debug for $T {
                #[inline]
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
100009a6:	1101                	addi	sp,sp,-32
100009a8:	ce06                	sw	ra,28(sp)
100009aa:	c42e                	sw	a1,8(sp)
100009ac:	c62a                	sw	a0,12(sp)
100009ae:	ca2a                	sw	a0,20(sp)
100009b0:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
100009b2:	0145c503          	lbu	a0,20(a1)
100009b6:	8941                	andi	a0,a0,16
100009b8:	e909                	bnez	a0,100009ca <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x24>
100009ba:	a009                	j	100009bc <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x16>
100009bc:	4522                	lw	a0,8(sp)
                        fmt::LowerHex::fmt(self, f)
                    } else if f.debug_upper_hex() {
100009be:	01454503          	lbu	a0,20(a0)
100009c2:	02057513          	andi	a0,a0,32
100009c6:	c919                	beqz	a0,100009dc <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x36>
100009c8:	a01d                	j	100009ee <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x48>
100009ca:	45a2                	lw	a1,8(sp)
100009cc:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
100009ce:	00009097          	auipc	ra,0x9
100009d2:	856080e7          	jalr	-1962(ra) # 10009224 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
100009d6:	00a109a3          	sb	a0,19(sp)
100009da:	a025                	j	10000a02 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x5c>
100009dc:	45a2                	lw	a1,8(sp)
100009de:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
                    } else {
                        fmt::Display::fmt(self, f)
100009e0:	00009097          	auipc	ra,0x9
100009e4:	92c080e7          	jalr	-1748(ra) # 1000930c <core::fmt::num::imp::<impl core::fmt::Display for i32>::fmt>
100009e8:	00a109a3          	sb	a0,19(sp)
100009ec:	a811                	j	10000a00 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x5a>
100009ee:	45a2                	lw	a1,8(sp)
100009f0:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
100009f2:	00009097          	auipc	ra,0x9
100009f6:	898080e7          	jalr	-1896(ra) # 1000928a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
100009fa:	00a109a3          	sb	a0,19(sp)
100009fe:	a009                	j	10000a00 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x5a>
                    if f.debug_lower_hex() {
10000a00:	a009                	j	10000a02 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt+0x5c>
                    }
                }
10000a02:	01314503          	lbu	a0,19(sp)
10000a06:	40f2                	lw	ra,28(sp)
10000a08:	6105                	addi	sp,sp,32
10000a0a:	8082                	ret

10000a0c <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
#[stable(feature = "rust1", since = "1.0.0")]
impl<A: Step> Iterator for ops::Range<A> {
    type Item = A;

    #[inline]
    fn next(&mut self) -> Option<A> {
10000a0c:	1141                	addi	sp,sp,-16
10000a0e:	c606                	sw	ra,12(sp)
10000a10:	c42a                	sw	a0,8(sp)
        self.spec_next()
10000a12:	00000097          	auipc	ra,0x0
10000a16:	018080e7          	jalr	24(ra) # 10000a2a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
    }
10000a1a:	40b2                	lw	ra,12(sp)
10000a1c:	0141                	addi	sp,sp,16
10000a1e:	8082                	ret

10000a20 <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
impl<I: Iterator> IntoIterator for I {
    type Item = I::Item;
    type IntoIter = I;

    #[inline]
    fn into_iter(self) -> I {
10000a20:	1141                	addi	sp,sp,-16
10000a22:	c42a                	sw	a0,8(sp)
10000a24:	c62e                	sw	a1,12(sp)
        self
    }
10000a26:	0141                	addi	sp,sp,16
10000a28:	8082                	ret

10000a2a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
    fn spec_next(&mut self) -> Option<T> {
10000a2a:	7179                	addi	sp,sp,-48
10000a2c:	d606                	sw	ra,44(sp)
10000a2e:	85aa                	mv	a1,a0
10000a30:	c82e                	sw	a1,16(sp)
10000a32:	ce2e                	sw	a1,28(sp)
        if self.start < self.end {
10000a34:	00458513          	addi	a0,a1,4
10000a38:	d22e                	sw	a1,36(sp)
10000a3a:	d42a                	sw	a0,40(sp)
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10000a3c:	4188                	lw	a0,0(a1)
10000a3e:	41cc                	lw	a1,4(a1)
10000a40:	00b54663          	blt	a0,a1,10000a4c <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x22>
10000a44:	a009                	j	10000a46 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x1c>
10000a46:	4501                	li	a0,0
            None
10000a48:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10000a4a:	a01d                	j	10000a70 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
10000a4c:	4542                	lw	a0,16(sp)
            let old = self.start;
10000a4e:	4108                	lw	a0,0(a0)
10000a50:	c42a                	sw	a0,8(sp)
10000a52:	d02a                	sw	a0,32(sp)
10000a54:	4585                	li	a1,1
10000a56:	c62e                	sw	a1,12(sp)
            self.start = unsafe { Step::forward_unchecked(old, 1) };
10000a58:	00001097          	auipc	ra,0x1
10000a5c:	3bc080e7          	jalr	956(ra) # 10001e14 <<i32 as core::iter::range::Step>::forward_unchecked>
10000a60:	46c2                	lw	a3,16(sp)
10000a62:	45a2                	lw	a1,8(sp)
10000a64:	862a                	mv	a2,a0
10000a66:	4532                	lw	a0,12(sp)
10000a68:	c290                	sw	a2,0(a3)
            Some(old)
10000a6a:	cc2e                	sw	a1,24(sp)
10000a6c:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10000a6e:	a009                	j	10000a70 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
    }
10000a70:	4552                	lw	a0,20(sp)
10000a72:	45e2                	lw	a1,24(sp)
10000a74:	50b2                	lw	ra,44(sp)
10000a76:	6145                	addi	sp,sp,48
10000a78:	8082                	ret

10000a7a <<&T as core::fmt::Debug>::fmt>:
macro_rules! fmt_refs {
    ($($tr:ident),*) => {
        $(
        #[stable(feature = "rust1", since = "1.0.0")]
        impl<T: ?Sized + $tr> $tr for &T {
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
10000a7a:	1141                	addi	sp,sp,-16
10000a7c:	c606                	sw	ra,12(sp)
10000a7e:	c22a                	sw	a0,4(sp)
10000a80:	c42e                	sw	a1,8(sp)
10000a82:	4108                	lw	a0,0(a0)
10000a84:	00000097          	auipc	ra,0x0
10000a88:	f22080e7          	jalr	-222(ra) # 100009a6 <core::fmt::num::<impl core::fmt::Debug for i32>::fmt>
10000a8c:	40b2                	lw	ra,12(sp)
10000a8e:	0141                	addi	sp,sp,16
10000a90:	8082                	ret

10000a92 <<alloc::alloc::Global as core::clone::Clone>::clone>:
/// if there is one, or the `std` crate’s default.
///
/// Note: while this type is unstable, the functionality it provides can be
/// accessed through the [free functions in `alloc`](self#functions).
#[unstable(feature = "allocator_api", issue = "32838")]
#[derive(Copy, Clone, Default, Debug)]
10000a92:	1141                	addi	sp,sp,-16
10000a94:	c62a                	sw	a0,12(sp)
10000a96:	0141                	addi	sp,sp,16
10000a98:	8082                	ret

10000a9a <alloc::alloc::alloc_zeroed>:
/// ```
#[stable(feature = "global_alloc", since = "1.28.0")]
#[must_use = "losing the pointer will leak memory"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10000a9a:	1101                	addi	sp,sp,-32
10000a9c:	ce06                	sw	ra,28(sp)
10000a9e:	c02a                	sw	a0,0(sp)
10000aa0:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000aa2:	1000d537          	lui	a0,0x1000d
10000aa6:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000aaa:	c62a                	sw	a0,12(sp)
10000aac:	a009                	j	10000aae <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10000aae:	1000d537          	lui	a0,0x1000d
10000ab2:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000ab6:	4585                	li	a1,1
10000ab8:	4601                	li	a2,0
10000aba:	00000097          	auipc	ra,0x0
10000abe:	b54080e7          	jalr	-1196(ra) # 1000060e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000ac2:	a009                	j	10000ac4 <alloc::alloc::alloc_zeroed+0x2a>
        );
        intrinsics::volatile_load(src)
10000ac4:	1000d537          	lui	a0,0x1000d
10000ac8:	04154503          	lbu	a0,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000acc:	00a109a3          	sb	a0,19(sp)
10000ad0:	858a                	mv	a1,sp
    unsafe {
        // Make sure we don't accidentally allow omitting the allocator shim in
        // stable code until it is actually stabilized.
        core::ptr::read_volatile(&__rust_no_alloc_shim_is_unstable);

        __rust_alloc_zeroed(layout.size(), layout.align())
10000ad2:	ca2e                	sw	a1,20(sp)
10000ad4:	4512                	lw	a0,4(sp)
10000ad6:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000ad8:	4582                	lw	a1,0(sp)
10000ada:	c42e                	sw	a1,8(sp)
10000adc:	45a2                	lw	a1,8(sp)
10000ade:	00001097          	auipc	ra,0x1
10000ae2:	024080e7          	jalr	36(ra) # 10001b02 <__rust_alloc_zeroed>
    }
}
10000ae6:	40f2                	lw	ra,28(sp)
10000ae8:	6105                	addi	sp,sp,32
10000aea:	8082                	ret

10000aec <alloc::alloc::exchange_malloc>:
/// The allocator for `Box`.
#[cfg(all(not(no_global_oom_handling), not(test)))]
#[lang = "exchange_malloc"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10000aec:	7179                	addi	sp,sp,-48
10000aee:	d606                	sw	ra,44(sp)
10000af0:	c02e                	sw	a1,0(sp)
10000af2:	c22a                	sw	a0,4(sp)
10000af4:	c82a                	sw	a0,16(sp)
10000af6:	ca2e                	sw	a1,20(sp)
10000af8:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10000afa:	cc2a                	sw	a0,24(sp)
10000afc:	a009                	j	10000afe <alloc::alloc::exchange_malloc+0x12>
10000afe:	4582                	lw	a1,0(sp)
10000b00:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000b02:	00000097          	auipc	ra,0x0
10000b06:	c0e080e7          	jalr	-1010(ra) # 10000710 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000b0a:	a009                	j	10000b0c <alloc::alloc::exchange_malloc+0x20>
10000b0c:	4612                	lw	a2,4(sp)
10000b0e:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10000b10:	ce2e                	sw	a1,28(sp)
10000b12:	d032                	sw	a2,32(sp)
10000b14:	4505                	li	a0,1
10000b16:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10000b18:	00000097          	auipc	ra,0x0
10000b1c:	07e080e7          	jalr	126(ra) # 10000b96 <alloc::alloc::Global::alloc_impl>
10000b20:	c42a                	sw	a0,8(sp)
10000b22:	c62e                	sw	a1,12(sp)
    let layout = unsafe { Layout::from_size_align_unchecked(size, align) };
    match Global.allocate(layout) {
10000b24:	4522                	lw	a0,8(sp)
10000b26:	c909                	beqz	a0,10000b38 <alloc::alloc::exchange_malloc+0x4c>
10000b28:	a009                	j	10000b2a <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10000b2a:	4522                	lw	a0,8(sp)
10000b2c:	45b2                	lw	a1,12(sp)
10000b2e:	d22a                	sw	a0,36(sp)
10000b30:	d42e                	sw	a1,40(sp)
        Err(_) => handle_alloc_error(layout),
    }
}
10000b32:	50b2                	lw	ra,44(sp)
10000b34:	6145                	addi	sp,sp,48
10000b36:	8082                	ret
10000b38:	4592                	lw	a1,4(sp)
10000b3a:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10000b3c:	00006097          	auipc	ra,0x6
10000b40:	3ba080e7          	jalr	954(ra) # 10006ef6 <alloc::alloc::handle_alloc_error>

10000b44 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10000b44:	1101                	addi	sp,sp,-32
10000b46:	ce06                	sw	ra,28(sp)
10000b48:	c02a                	sw	a0,0(sp)
10000b4a:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000b4c:	1000d537          	lui	a0,0x1000d
10000b50:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000b54:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000b56:	a009                	j	10000b58 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10000b58:	1000d537          	lui	a0,0x1000d
10000b5c:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000b60:	4585                	li	a1,1
10000b62:	4601                	li	a2,0
10000b64:	00000097          	auipc	ra,0x0
10000b68:	aaa080e7          	jalr	-1366(ra) # 1000060e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000b6c:	a009                	j	10000b6e <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10000b6e:	1000d537          	lui	a0,0x1000d
10000b72:	04154503          	lbu	a0,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
10000b76:	00a109a3          	sb	a0,19(sp)
10000b7a:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10000b7c:	ca2e                	sw	a1,20(sp)
        self.size
10000b7e:	4512                	lw	a0,4(sp)
10000b80:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000b82:	4582                	lw	a1,0(sp)
10000b84:	c42e                	sw	a1,8(sp)
10000b86:	45a2                	lw	a1,8(sp)
10000b88:	00001097          	auipc	ra,0x1
10000b8c:	ed0080e7          	jalr	-304(ra) # 10001a58 <__rust_alloc>
}
10000b90:	40f2                	lw	ra,28(sp)
10000b92:	6105                	addi	sp,sp,32
10000b94:	8082                	ret

10000b96 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10000b96:	7175                	addi	sp,sp,-144
10000b98:	c706                	sw	ra,140(sp)
10000b9a:	8736                	mv	a4,a3
10000b9c:	ca3a                	sw	a4,20(sp)
10000b9e:	ce2e                	sw	a1,28(sp)
10000ba0:	d032                	sw	a2,32(sp)
10000ba2:	de2a                	sw	a0,60(sp)
10000ba4:	04d10123          	sb	a3,66(sp)
10000ba8:	4501                	li	a0,0
    /// but `let slice = NonNull::from(&x[..]);` would be a better way to write code like this.)
    #[stable(feature = "nonnull_slice_from_raw_parts", since = "1.70.0")]
    #[rustc_const_stable(feature = "const_slice_from_raw_parts_mut", since = "1.83.0")]
    #[must_use]
    #[inline]
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10000baa:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10000bac:	c4aa                	sw	a0,72(sp)
10000bae:	0868                	addi	a0,sp,28
        match layout.size() {
10000bb0:	caaa                	sw	a0,84(sp)
        self.size
10000bb2:	5502                	lw	a0,32(sp)
10000bb4:	cc2a                	sw	a0,24(sp)
10000bb6:	ccaa                	sw	a0,88(sp)
10000bb8:	ed11                	bnez	a0,10000bd4 <alloc::alloc::Global::alloc_impl+0x3e>
10000bba:	a009                	j	10000bbc <alloc::alloc::Global::alloc_impl+0x26>
10000bbc:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000bbe:	ceaa                	sw	a0,92(sp)
    /// some other means.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[must_use]
    #[inline]
    pub const fn dangling(&self) -> NonNull<u8> {
        NonNull::without_provenance(self.align.as_nonzero())
10000bc0:	4572                	lw	a0,28(sp)
10000bc2:	c62a                	sw	a0,12(sp)
10000bc4:	85aa                	mv	a1,a0
10000bc6:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10000bc8:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000bca:	d2aa                	sw	a0,100(sp)
#[inline]
pub const fn from_raw_parts_mut<T: ?Sized>(
    data_pointer: *mut impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *mut T {
    aggregate_raw_ptr(data_pointer, metadata)
10000bcc:	d4aa                	sw	a0,104(sp)
10000bce:	4501                	li	a0,0
10000bd0:	d6aa                	sw	a0,108(sp)
10000bd2:	a029                	j	10000bdc <alloc::alloc::Global::alloc_impl+0x46>
10000bd4:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000bd6:	8905                	andi	a0,a0,1
10000bd8:	e915                	bnez	a0,10000c0c <alloc::alloc::Global::alloc_impl+0x76>
10000bda:	a00d                	j	10000bfc <alloc::alloc::Global::alloc_impl+0x66>
10000bdc:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10000bde:	00001097          	auipc	ra,0x1
10000be2:	216080e7          	jalr	534(ra) # 10001df4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000be6:	a009                	j	10000be8 <alloc::alloc::Global::alloc_impl+0x52>
10000be8:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000bea:	d22a                	sw	a0,36(sp)
10000bec:	4501                	li	a0,0
10000bee:	d42a                	sw	a0,40(sp)
10000bf0:	a009                	j	10000bf2 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10000bf2:	5512                	lw	a0,36(sp)
10000bf4:	55a2                	lw	a1,40(sp)
10000bf6:	40ba                	lw	ra,140(sp)
10000bf8:	6149                	addi	sp,sp,144
10000bfa:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000bfc:	4572                	lw	a0,28(sp)
10000bfe:	5582                	lw	a1,32(sp)
10000c00:	00000097          	auipc	ra,0x0
10000c04:	f44080e7          	jalr	-188(ra) # 10000b44 <alloc::alloc::alloc>
10000c08:	d62a                	sw	a0,44(sp)
10000c0a:	a809                	j	10000c1c <alloc::alloc::Global::alloc_impl+0x86>
10000c0c:	4572                	lw	a0,28(sp)
10000c0e:	5582                	lw	a1,32(sp)
10000c10:	00000097          	auipc	ra,0x0
10000c14:	e8a080e7          	jalr	-374(ra) # 10000a9a <alloc::alloc::alloc_zeroed>
10000c18:	d62a                	sw	a0,44(sp)
10000c1a:	a009                	j	10000c1c <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000c1c:	5532                	lw	a0,44(sp)
10000c1e:	c42a                	sw	a0,8(sp)
10000c20:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10000c22:	ed19                	bnez	a0,10000c40 <alloc::alloc::Global::alloc_impl+0xaa>
10000c24:	a009                	j	10000c26 <alloc::alloc::Global::alloc_impl+0x90>
10000c26:	4501                	li	a0,0
            None
10000c28:	dc2a                	sw	a0,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub fn ok_or<E>(self, err: E) -> Result<T, E> {
        match self {
            Some(v) => Ok(v),
            None => Err(err),
10000c2a:	da2a                	sw	a0,52(sp)
impl<T, E, F: From<E>> ops::FromResidual<Result<convert::Infallible, E>> for Result<T, F> {
    #[inline]
    #[track_caller]
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
        match residual {
            Err(e) => Err(From::from(e)),
10000c2c:	1000a537          	lui	a0,0x1000a
10000c30:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10000c34:	b4c50513          	addi	a0,a0,-1204
10000c38:	4148                	lw	a0,4(a0)
10000c3a:	d22e                	sw	a1,36(sp)
10000c3c:	d42a                	sw	a0,40(sp)
    }
10000c3e:	bf55                	j	10000bf2 <alloc::alloc::Global::alloc_impl+0x5c>
10000c40:	a009                	j	10000c42 <alloc::alloc::Global::alloc_impl+0xac>
10000c42:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000c44:	00001097          	auipc	ra,0x1
10000c48:	1b0080e7          	jalr	432(ra) # 10001df4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000c4c:	a009                	j	10000c4e <alloc::alloc::Global::alloc_impl+0xb8>
10000c4e:	4562                	lw	a0,24(sp)
10000c50:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10000c52:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10000c54:	55e2                	lw	a1,56(sp)
10000c56:	daae                	sw	a1,116(sp)
10000c58:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10000c5a:	55d2                	lw	a1,52(sp)
10000c5c:	dcae                	sw	a1,120(sp)
10000c5e:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000c60:	55c2                	lw	a1,48(sp)
10000c62:	c22e                	sw	a1,4(sp)
10000c64:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000c66:	c12e                	sw	a1,128(sp)
10000c68:	c32e                	sw	a1,132(sp)
10000c6a:	c52a                	sw	a0,136(sp)
10000c6c:	a009                	j	10000c6e <alloc::alloc::Global::alloc_impl+0xd8>
10000c6e:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000c70:	00001097          	auipc	ra,0x1
10000c74:	184080e7          	jalr	388(ra) # 10001df4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000c78:	a009                	j	10000c7a <alloc::alloc::Global::alloc_impl+0xe4>
10000c7a:	4562                	lw	a0,24(sp)
10000c7c:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10000c7e:	d22e                	sw	a1,36(sp)
10000c80:	d42a                	sw	a0,40(sp)
            },
10000c82:	bf85                	j	10000bf2 <alloc::alloc::Global::alloc_impl+0x5c>

10000c84 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
10000c84:	7139                	addi	sp,sp,-64
10000c86:	de06                	sw	ra,60(sp)
10000c88:	c42e                	sw	a1,8(sp)
10000c8a:	c832                	sw	a2,16(sp)
10000c8c:	ca36                	sw	a3,20(sp)
10000c8e:	d22a                	sw	a0,36(sp)
10000c90:	d42e                	sw	a1,40(sp)
10000c92:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
10000c94:	d62a                	sw	a0,44(sp)
        self.size
10000c96:	4552                	lw	a0,20(sp)
10000c98:	c62a                	sw	a0,12(sp)
10000c9a:	e509                	bnez	a0,10000ca4 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
10000c9c:	a009                	j	10000c9e <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
10000c9e:	50f2                	lw	ra,60(sp)
10000ca0:	6121                	addi	sp,sp,64
10000ca2:	8082                	ret
10000ca4:	45b2                	lw	a1,12(sp)
10000ca6:	4522                	lw	a0,8(sp)
10000ca8:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
10000caa:	46c2                	lw	a3,16(sp)
10000cac:	4652                	lw	a2,20(sp)
10000cae:	cc36                	sw	a3,24(sp)
10000cb0:	ce32                	sw	a2,28(sp)
10000cb2:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
10000cb4:	da32                	sw	a2,52(sp)
10000cb6:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
10000cb8:	4642                	lw	a2,16(sp)
10000cba:	d032                	sw	a2,32(sp)
10000cbc:	5602                	lw	a2,32(sp)
10000cbe:	00001097          	auipc	ra,0x1
10000cc2:	dc6080e7          	jalr	-570(ra) # 10001a84 <__rust_dealloc>
        if layout.size() != 0 {
10000cc6:	bfe1                	j	10000c9e <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

10000cc8 <freertos_rust::queue::Queue<T>::len>:
    pub fn len(&self) -> u32 {
10000cc8:	1141                	addi	sp,sp,-16
10000cca:	c606                	sw	ra,12(sp)
10000ccc:	c42a                	sw	a0,8(sp)
        unsafe { freertos_rs_queue_messages_waiting(self.queue) }
10000cce:	4108                	lw	a0,0(a0)
10000cd0:	00005097          	auipc	ra,0x5
10000cd4:	9b4080e7          	jalr	-1612(ra) # 10005684 <freertos_rs_queue_messages_waiting>
    }
10000cd8:	40b2                	lw	ra,12(sp)
10000cda:	0141                	addi	sp,sp,16
10000cdc:	8082                	ret

10000cde <freertos_rust::queue::Queue<T>::new>:
    pub fn new(max_size: usize) -> Result<Queue<T>, FreeRtosError> {
10000cde:	1101                	addi	sp,sp,-32
10000ce0:	ce06                	sw	ra,28(sp)
10000ce2:	c02e                	sw	a1,0(sp)
10000ce4:	85aa                	mv	a1,a0
10000ce6:	4502                	lw	a0,0(sp)
10000ce8:	c22e                	sw	a1,4(sp)
10000cea:	c82a                	sw	a0,16(sp)
10000cec:	4591                	li	a1,4
        let item_size = mem::size_of::<T>();
10000cee:	ca2e                	sw	a1,20(sp)
        let handle = unsafe { freertos_rs_queue_create(max_size as u32, item_size as u32) };
10000cf0:	00005097          	auipc	ra,0x5
10000cf4:	8d2080e7          	jalr	-1838(ra) # 100055c2 <freertos_rs_queue_create>
10000cf8:	85aa                	mv	a1,a0
10000cfa:	c42e                	sw	a1,8(sp)
10000cfc:	cc2a                	sw	a0,24(sp)
        if handle == 0 as *const _ {
10000cfe:	c909                	beqz	a0,10000d10 <freertos_rust::queue::Queue<T>::new+0x32>
10000d00:	a009                	j	10000d02 <freertos_rust::queue::Queue<T>::new+0x24>
10000d02:	4592                	lw	a1,4(sp)
10000d04:	4522                	lw	a0,8(sp)
        Ok(Queue {
10000d06:	c1c8                	sw	a0,4(a1)
10000d08:	4501                	li	a0,0
10000d0a:	00a58023          	sb	a0,0(a1)
    }
10000d0e:	a829                	j	10000d28 <freertos_rust::queue::Queue<T>::new+0x4a>
10000d10:	4592                	lw	a1,4(sp)
10000d12:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
10000d14:	00a107a3          	sb	a0,15(sp)
10000d18:	00f14503          	lbu	a0,15(sp)
10000d1c:	00a580a3          	sb	a0,1(a1)
10000d20:	4505                	li	a0,1
10000d22:	00a58023          	sb	a0,0(a1)
    }
10000d26:	a009                	j	10000d28 <freertos_rust::queue::Queue<T>::new+0x4a>
10000d28:	40f2                	lw	ra,28(sp)
10000d2a:	6105                	addi	sp,sp,32
10000d2c:	8082                	ret

10000d2e <freertos_rust::queue::Queue<T>::send>:
    pub fn send<D: DurationTicks>(&self, item: T, max_wait: D) -> Result<(), SendError<T>> {
10000d2e:	7139                	addi	sp,sp,-64
10000d30:	de06                	sw	ra,60(sp)
10000d32:	ca32                	sw	a2,20(sp)
10000d34:	d42a                	sw	a0,40(sp)
10000d36:	d62e                	sw	a1,44(sp)
10000d38:	dc2e                	sw	a1,56(sp)
        let item = ManuallyDrop::new(item);
10000d3a:	d02e                	sw	a1,32(sp)
10000d3c:	100c                	addi	a1,sp,32
10000d3e:	c62e                	sw	a1,12(sp)
        let ptr = &item as *const _ as FreeRtosVoidPtr;
10000d40:	d82e                	sw	a1,48(sp)
            if freertos_rs_queue_send(self.queue, ptr, max_wait.to_ticks()) != 0 {
10000d42:	4108                	lw	a0,0(a0)
10000d44:	c82a                	sw	a0,16(sp)
10000d46:	0848                	addi	a0,sp,20
10000d48:	00006097          	auipc	ra,0x6
10000d4c:	a08080e7          	jalr	-1528(ra) # 10006750 <<freertos_rust::units::DurationImpl<T> as freertos_rust::units::DurationTicks>::to_ticks>
10000d50:	45b2                	lw	a1,12(sp)
10000d52:	862a                	mv	a2,a0
10000d54:	4542                	lw	a0,16(sp)
10000d56:	00005097          	auipc	ra,0x5
10000d5a:	8b4080e7          	jalr	-1868(ra) # 1000560a <freertos_rs_queue_send>
10000d5e:	e511                	bnez	a0,10000d6a <freertos_rust::queue::Queue<T>::send+0x3c>
10000d60:	a009                	j	10000d62 <freertos_rust::queue::Queue<T>::send+0x34>
10000d62:	4529                	li	a0,10
                Ok(())
10000d64:	00a10e23          	sb	a0,28(sp)
            if freertos_rs_queue_send(self.queue, ptr, max_wait.to_ticks()) != 0 {
10000d68:	a821                	j	10000d80 <freertos_rust::queue::Queue<T>::send+0x52>
10000d6a:	4505                	li	a0,1
                    err: FreeRtosError::QueueSendTimeout,
10000d6c:	02a103a3          	sb	a0,39(sp)
                    item: ManuallyDrop::into_inner(item),
10000d70:	5582                	lw	a1,32(sp)
10000d72:	da2e                	sw	a1,52(sp)
                Err(SendError {
10000d74:	02714503          	lbu	a0,39(sp)
10000d78:	cc2e                	sw	a1,24(sp)
10000d7a:	00a10e23          	sb	a0,28(sp)
            if freertos_rs_queue_send(self.queue, ptr, max_wait.to_ticks()) != 0 {
10000d7e:	a009                	j	10000d80 <freertos_rust::queue::Queue<T>::send+0x52>
    }
10000d80:	4562                	lw	a0,24(sp)
10000d82:	01c14583          	lbu	a1,28(sp)
10000d86:	50f2                	lw	ra,60(sp)
10000d88:	6121                	addi	sp,sp,64
10000d8a:	8082                	ret

10000d8c <freertos_rust::queue::Queue<T>::receive>:
    pub fn receive<D: DurationTicks>(&self, max_wait: D) -> Result<T, FreeRtosError> {
10000d8c:	7179                	addi	sp,sp,-48
10000d8e:	d606                	sw	ra,44(sp)
10000d90:	c22a                	sw	a0,4(sp)
10000d92:	c632                	sw	a2,12(sp)
10000d94:	cc2e                	sw	a1,24(sp)
    #[must_use]
    #[inline(always)]
    #[rustc_diagnostic_item = "maybe_uninit_uninit"]
    pub const fn uninit() -> MaybeUninit<T> {
        MaybeUninit { uninit: () }
    }
10000d96:	5522                	lw	a0,40(sp)
            let mut buff = MaybeUninit::uninit();
10000d98:	c82a                	sw	a0,16(sp)
                self.queue,
10000d9a:	4188                	lw	a0,0(a1)
10000d9c:	c42a                	sw	a0,8(sp)
10000d9e:	0068                	addi	a0,sp,12
                max_wait.to_ticks(),
10000da0:	00006097          	auipc	ra,0x6
10000da4:	9b0080e7          	jalr	-1616(ra) # 10006750 <<freertos_rust::units::DurationImpl<T> as freertos_rust::units::DurationTicks>::to_ticks>
10000da8:	862a                	mv	a2,a0
10000daa:	4522                	lw	a0,8(sp)
10000dac:	080c                	addi	a1,sp,16
            let r = freertos_rs_queue_receive(
10000dae:	00005097          	auipc	ra,0x5
10000db2:	89a080e7          	jalr	-1894(ra) # 10005648 <freertos_rs_queue_receive>
10000db6:	ce2a                	sw	a0,28(sp)
            if r == 0 {
10000db8:	e919                	bnez	a0,10000dce <freertos_rust::queue::Queue<T>::receive+0x42>
10000dba:	a009                	j	10000dbc <freertos_rust::queue::Queue<T>::receive+0x30>
10000dbc:	4592                	lw	a1,4(sp)
                return Ok(buff.assume_init());
10000dbe:	4542                	lw	a0,16(sp)
10000dc0:	d02a                	sw	a0,32(sp)
    pub const unsafe fn assume_init(self) -> T {
        // SAFETY: the caller must guarantee that `self` is initialized.
        // This also means that `self` must be a `value` variant.
        unsafe {
            intrinsics::assert_inhabited::<T>();
            ManuallyDrop::into_inner(self.value)
10000dc2:	d22a                	sw	a0,36(sp)
10000dc4:	c1c8                	sw	a0,4(a1)
10000dc6:	4501                	li	a0,0
10000dc8:	00a58023          	sb	a0,0(a1)
10000dcc:	a829                	j	10000de6 <freertos_rust::queue::Queue<T>::receive+0x5a>
10000dce:	4592                	lw	a1,4(sp)
10000dd0:	4509                	li	a0,2
                return Err(FreeRtosError::QueueReceiveTimeout);
10000dd2:	00a10ba3          	sb	a0,23(sp)
10000dd6:	01714503          	lbu	a0,23(sp)
10000dda:	00a580a3          	sb	a0,1(a1)
10000dde:	4505                	li	a0,1
10000de0:	00a58023          	sb	a0,0(a1)
10000de4:	a009                	j	10000de6 <freertos_rust::queue::Queue<T>::receive+0x5a>
    }
10000de6:	50b2                	lw	ra,44(sp)
10000de8:	6145                	addi	sp,sp,48
10000dea:	8082                	ret

10000dec <<freertos_rust::queue::SendError<T> as core::fmt::Debug>::fmt>:
#[derive(Debug)]
10000dec:	1101                	addi	sp,sp,-32
10000dee:	ce06                	sw	ra,28(sp)
10000df0:	c62e                	sw	a1,12(sp)
10000df2:	85aa                	mv	a1,a0
10000df4:	4532                	lw	a0,12(sp)
10000df6:	ca2e                	sw	a1,20(sp)
10000df8:	cc2a                	sw	a0,24(sp)
    err: FreeRtosError,
10000dfa:	00458793          	addi	a5,a1,4
    item: T,
10000dfe:	c82e                	sw	a1,16(sp)
#[derive(Debug)]
10000e00:	1000a5b7          	lui	a1,0x1000a
10000e04:	d5058593          	addi	a1,a1,-688 # 10009d50 <.Lanon.79b279551ed7c39f9806ea85466c934e.6>
10000e08:	860a                	mv	a2,sp
10000e0a:	c60c                	sw	a1,8(a2)
10000e0c:	080c                	addi	a1,sp,16
10000e0e:	c24c                	sw	a1,4(a2)
10000e10:	4591                	li	a1,4
10000e12:	c20c                	sw	a1,0(a2)
10000e14:	1000a5b7          	lui	a1,0x1000a
10000e18:	d2058593          	addi	a1,a1,-736 # 10009d20 <.Lanon.79b279551ed7c39f9806ea85466c934e.2>
10000e1c:	1000a6b7          	lui	a3,0x1000a
10000e20:	d2968693          	addi	a3,a3,-727 # 10009d29 <.Lanon.79b279551ed7c39f9806ea85466c934e.3>
10000e24:	1000a837          	lui	a6,0x1000a
10000e28:	d2c80813          	addi	a6,a6,-724 # 10009d2c <.Lanon.79b279551ed7c39f9806ea85466c934e.4>
10000e2c:	1000a8b7          	lui	a7,0x1000a
10000e30:	d4c88893          	addi	a7,a7,-692 # 10009d4c <.Lanon.79b279551ed7c39f9806ea85466c934e.4+0x20>
10000e34:	4625                	li	a2,9
10000e36:	470d                	li	a4,3
10000e38:	00007097          	auipc	ra,0x7
10000e3c:	4fe080e7          	jalr	1278(ra) # 10008336 <core::fmt::Formatter::debug_struct_field2_finish>
10000e40:	40f2                	lw	ra,28(sp)
10000e42:	6105                	addi	sp,sp,32
10000e44:	8082                	ret

10000e46 <core::intrinsics::write_bytes::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000e46:	7139                	addi	sp,sp,-64
10000e48:	c42e                	sw	a1,8(sp)
10000e4a:	c62a                	sw	a0,12(sp)
10000e4c:	86b2                	mv	a3,a2
10000e4e:	c836                	sw	a3,16(sp)
10000e50:	d62a                	sw	a0,44(sp)
10000e52:	d82e                	sw	a1,48(sp)
10000e54:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000e58:	1000a537          	lui	a0,0x1000a
10000e5c:	d8c50513          	addi	a0,a0,-628 # 10009d8c <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.1>
10000e60:	dc2a                	sw	a0,56(sp)
10000e62:	0015d513          	srli	a0,a1,0x1
10000e66:	55555637          	lui	a2,0x55555
10000e6a:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000e6e:	8d71                	and	a0,a0,a2
10000e70:	8d89                	sub	a1,a1,a0
10000e72:	33333537          	lui	a0,0x33333
10000e76:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000e7a:	00c5f533          	and	a0,a1,a2
10000e7e:	8189                	srli	a1,a1,0x2
10000e80:	8df1                	and	a1,a1,a2
10000e82:	952e                	add	a0,a0,a1
10000e84:	00455593          	srli	a1,a0,0x4
10000e88:	952e                	add	a0,a0,a1
10000e8a:	0f0f15b7          	lui	a1,0xf0f1
10000e8e:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10000e92:	8d6d                	and	a0,a0,a1
10000e94:	010105b7          	lui	a1,0x1010
10000e98:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10000e9c:	02b50533          	mul	a0,a0,a1
10000ea0:	8161                	srli	a0,a0,0x18
10000ea2:	de2a                	sw	a0,60(sp)
10000ea4:	5572                	lw	a0,60(sp)
10000ea6:	4585                	li	a1,1
        if !align.is_power_of_two() {
10000ea8:	00b51b63          	bne	a0,a1,10000ebe <core::intrinsics::write_bytes::precondition_check+0x78>
10000eac:	a009                	j	10000eae <core::intrinsics::write_bytes::precondition_check+0x68>
10000eae:	4532                	lw	a0,12(sp)
10000eb0:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10000eb2:	862a                	mv	a2,a0
10000eb4:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10000eb6:	15fd                	addi	a1,a1,-1
10000eb8:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10000eba:	cd1d                	beqz	a0,10000ef8 <core::intrinsics::write_bytes::precondition_check+0xb2>
10000ebc:	a091                	j	10000f00 <core::intrinsics::write_bytes::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10000ebe:	1000a537          	lui	a0,0x1000a
10000ec2:	d8c50513          	addi	a0,a0,-628 # 10009d8c <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.1>
10000ec6:	ca2a                	sw	a0,20(sp)
10000ec8:	4505                	li	a0,1
10000eca:	cc2a                	sw	a0,24(sp)
10000ecc:	1000a537          	lui	a0,0x1000a
10000ed0:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10000ed4:	b4c50513          	addi	a0,a0,-1204
10000ed8:	4148                	lw	a0,4(a0)
10000eda:	d22e                	sw	a1,36(sp)
10000edc:	d42a                	sw	a0,40(sp)
10000ede:	4511                	li	a0,4
10000ee0:	ce2a                	sw	a0,28(sp)
10000ee2:	4501                	li	a0,0
10000ee4:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10000ee6:	1000a5b7          	lui	a1,0x1000a
10000eea:	ef058593          	addi	a1,a1,-272 # 10009ef0 <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.5>
10000eee:	0848                	addi	a0,sp,20
10000ef0:	00007097          	auipc	ra,0x7
10000ef4:	850080e7          	jalr	-1968(ra) # 10007740 <core::panicking::panic_fmt>
10000ef8:	4542                	lw	a0,16(sp)
10000efa:	8905                	andi	a0,a0,1
10000efc:	e511                	bnez	a0,10000f08 <core::intrinsics::write_bytes::precondition_check+0xc2>
10000efe:	a011                	j	10000f02 <core::intrinsics::write_bytes::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
10000f00:	a029                	j	10000f0a <core::intrinsics::write_bytes::precondition_check+0xc4>
10000f02:	4512                	lw	a0,4(sp)
10000f04:	ed09                	bnez	a0,10000f1e <core::intrinsics::write_bytes::precondition_check+0xd8>
10000f06:	a011                	j	10000f0a <core::intrinsics::write_bytes::precondition_check+0xc4>
10000f08:	a819                	j	10000f1e <core::intrinsics::write_bytes::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000f0a:	1000a537          	lui	a0,0x1000a
10000f0e:	d9450513          	addi	a0,a0,-620 # 10009d94 <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.2>
10000f12:	0e400593          	li	a1,228
10000f16:	00007097          	auipc	ra,0x7
10000f1a:	8d6080e7          	jalr	-1834(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10000f1e:	6121                	addi	sp,sp,64
10000f20:	8082                	ret

10000f22 <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000f22:	7135                	addi	sp,sp,-160
10000f24:	cf06                	sw	ra,156(sp)
10000f26:	ca3a                	sw	a4,20(sp)
10000f28:	cc36                	sw	a3,24(sp)
10000f2a:	ce32                	sw	a2,28(sp)
10000f2c:	d02e                	sw	a1,32(sp)
10000f2e:	d22a                	sw	a0,36(sp)
10000f30:	daaa                	sw	a0,116(sp)
10000f32:	dcae                	sw	a1,120(sp)
10000f34:	deb2                	sw	a2,124(sp)
10000f36:	c136                	sw	a3,128(sp)
10000f38:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000f3a:	1000a537          	lui	a0,0x1000a
10000f3e:	d8c50513          	addi	a0,a0,-628 # 10009d8c <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.1>
10000f42:	c52a                	sw	a0,136(sp)
10000f44:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10000f46:	e32d                	bnez	a4,10000fa8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10000f48:	a009                	j	10000f4a <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10000f4a:	4562                	lw	a0,24(sp)
10000f4c:	4585                	li	a1,1
10000f4e:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10000f52:	d62a                	sw	a0,44(sp)
10000f54:	02b14603          	lbu	a2,43(sp)
10000f58:	02c109a3          	sb	a2,51(sp)
10000f5c:	00155613          	srli	a2,a0,0x1
10000f60:	555556b7          	lui	a3,0x55555
10000f64:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45515555>
10000f68:	8e75                	and	a2,a2,a3
10000f6a:	40c50633          	sub	a2,a0,a2
10000f6e:	33333537          	lui	a0,0x33333
10000f72:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x232f3333>
10000f76:	00d67533          	and	a0,a2,a3
10000f7a:	8209                	srli	a2,a2,0x2
10000f7c:	8e75                	and	a2,a2,a3
10000f7e:	9532                	add	a0,a0,a2
10000f80:	00455613          	srli	a2,a0,0x4
10000f84:	9532                	add	a0,a0,a2
10000f86:	0f0f1637          	lui	a2,0xf0f1
10000f8a:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10000f8e:	8d71                	and	a0,a0,a2
10000f90:	01010637          	lui	a2,0x1010
10000f94:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10000f98:	02c50533          	mul	a0,a0,a2
10000f9c:	8161                	srli	a0,a0,0x18
10000f9e:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10000fa0:	4566                	lw	a0,88(sp)
10000fa2:	06b50563          	beq	a0,a1,1000100c <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10000fa6:	a8bd                	j	10001024 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10000fa8:	4562                	lw	a0,24(sp)
10000faa:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10000fac:	0015b593          	seqz	a1,a1
10000fb0:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10000fb4:	d62a                	sw	a0,44(sp)
10000fb6:	02b14583          	lbu	a1,43(sp)
10000fba:	02b109a3          	sb	a1,51(sp)
10000fbe:	00155593          	srli	a1,a0,0x1
10000fc2:	55555637          	lui	a2,0x55555
10000fc6:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000fca:	8df1                	and	a1,a1,a2
10000fcc:	40b505b3          	sub	a1,a0,a1
10000fd0:	33333537          	lui	a0,0x33333
10000fd4:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000fd8:	00c5f533          	and	a0,a1,a2
10000fdc:	8189                	srli	a1,a1,0x2
10000fde:	8df1                	and	a1,a1,a2
10000fe0:	952e                	add	a0,a0,a1
10000fe2:	00455593          	srli	a1,a0,0x4
10000fe6:	952e                	add	a0,a0,a1
10000fe8:	0f0f15b7          	lui	a1,0xf0f1
10000fec:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10000ff0:	8d6d                	and	a0,a0,a1
10000ff2:	010105b7          	lui	a1,0x1010
10000ff6:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10000ffa:	02b50533          	mul	a0,a0,a1
10000ffe:	8161                	srli	a0,a0,0x18
10001000:	ccaa                	sw	a0,88(sp)
10001002:	4566                	lw	a0,88(sp)
10001004:	4585                	li	a1,1
10001006:	04b50f63          	beq	a0,a1,10001064 <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
1000100a:	a829                	j	10001024 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
1000100c:	4562                	lw	a0,24(sp)
1000100e:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001010:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10001012:	157d                	addi	a0,a0,-1
10001014:	caaa                	sw	a0,84(sp)
10001016:	4546                	lw	a0,80(sp)
10001018:	45d6                	lw	a1,84(sp)
1000101a:	8d6d                	and	a0,a0,a1
1000101c:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
1000101e:	4536                	lw	a0,76(sp)
10001020:	cd1d                	beqz	a0,1000105e <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
10001022:	a83d                	j	10001060 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
10001024:	1000a537          	lui	a0,0x1000a
10001028:	d8c50513          	addi	a0,a0,-628 # 10009d8c <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.1>
1000102c:	da2a                	sw	a0,52(sp)
1000102e:	4505                	li	a0,1
10001030:	dc2a                	sw	a0,56(sp)
10001032:	1000a537          	lui	a0,0x1000a
10001036:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
1000103a:	b4c50513          	addi	a0,a0,-1204
1000103e:	4148                	lw	a0,4(a0)
10001040:	c2ae                	sw	a1,68(sp)
10001042:	c4aa                	sw	a0,72(sp)
10001044:	4511                	li	a0,4
10001046:	de2a                	sw	a0,60(sp)
10001048:	4501                	li	a0,0
1000104a:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000104c:	1000a5b7          	lui	a1,0x1000a
10001050:	ef058593          	addi	a1,a1,-272 # 10009ef0 <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.5>
10001054:	1848                	addi	a0,sp,52
10001056:	00006097          	auipc	ra,0x6
1000105a:	6ea080e7          	jalr	1770(ra) # 10007740 <core::panicking::panic_fmt>
1000105e:	a011                	j	10001062 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10001060:	a035                	j	1000108c <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10001062:	a035                	j	1000108e <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001064:	4562                	lw	a0,24(sp)
10001066:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001068:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
1000106a:	157d                	addi	a0,a0,-1
1000106c:	caaa                	sw	a0,84(sp)
1000106e:	4546                	lw	a0,80(sp)
10001070:	45d6                	lw	a1,84(sp)
10001072:	8d6d                	and	a0,a0,a1
10001074:	c6aa                	sw	a0,76(sp)
10001076:	4536                	lw	a0,76(sp)
10001078:	f565                	bnez	a0,10001060 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
1000107a:	a009                	j	1000107c <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
1000107c:	03314503          	lbu	a0,51(sp)
10001080:	8905                	andi	a0,a0,1
10001082:	f165                	bnez	a0,10001062 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10001084:	a009                	j	10001086 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10001086:	4546                	lw	a0,80(sp)
10001088:	e119                	bnez	a0,1000108e <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000108a:	a009                	j	1000108c <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
1000108c:	a0ed                	j	10001176 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
1000108e:	4562                	lw	a0,24(sp)
10001090:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
10001092:	c92e                	sw	a1,144(sp)
10001094:	02b14583          	lbu	a1,43(sp)
10001098:	c82e                	sw	a1,16(sp)
1000109a:	08b10ba3          	sb	a1,151(sp)
1000109e:	00155593          	srli	a1,a0,0x1
100010a2:	55555637          	lui	a2,0x55555
100010a6:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
100010aa:	8df1                	and	a1,a1,a2
100010ac:	40b505b3          	sub	a1,a0,a1
100010b0:	33333537          	lui	a0,0x33333
100010b4:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
100010b8:	00c5f533          	and	a0,a1,a2
100010bc:	8189                	srli	a1,a1,0x2
100010be:	8df1                	and	a1,a1,a2
100010c0:	952e                	add	a0,a0,a1
100010c2:	00455593          	srli	a1,a0,0x4
100010c6:	952e                	add	a0,a0,a1
100010c8:	0f0f15b7          	lui	a1,0xf0f1
100010cc:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
100010d0:	8d6d                	and	a0,a0,a1
100010d2:	010105b7          	lui	a1,0x1010
100010d6:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
100010da:	02b50533          	mul	a0,a0,a1
100010de:	8161                	srli	a0,a0,0x18
100010e0:	cd2a                	sw	a0,152(sp)
100010e2:	456a                	lw	a0,152(sp)
100010e4:	4585                	li	a1,1
        if !align.is_power_of_two() {
100010e6:	00b51a63          	bne	a0,a1,100010fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100010ea:	a009                	j	100010ec <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100010ec:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100010ee:	85aa                	mv	a1,a0
100010f0:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
100010f2:	45d6                	lw	a1,84(sp)
100010f4:	8d6d                	and	a0,a0,a1
100010f6:	cd1d                	beqz	a0,10001134 <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
100010f8:	a091                	j	1000113c <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
100010fa:	1000a537          	lui	a0,0x1000a
100010fe:	d8c50513          	addi	a0,a0,-628 # 10009d8c <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.1>
10001102:	ceaa                	sw	a0,92(sp)
10001104:	4505                	li	a0,1
10001106:	d0aa                	sw	a0,96(sp)
10001108:	1000a537          	lui	a0,0x1000a
1000110c:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10001110:	b4c50513          	addi	a0,a0,-1204
10001114:	4148                	lw	a0,4(a0)
10001116:	d6ae                	sw	a1,108(sp)
10001118:	d8aa                	sw	a0,112(sp)
1000111a:	4511                	li	a0,4
1000111c:	d2aa                	sw	a0,100(sp)
1000111e:	4501                	li	a0,0
10001120:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001122:	1000a5b7          	lui	a1,0x1000a
10001126:	ef058593          	addi	a1,a1,-272 # 10009ef0 <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.5>
1000112a:	08e8                	addi	a0,sp,92
1000112c:	00006097          	auipc	ra,0x6
10001130:	614080e7          	jalr	1556(ra) # 10007740 <core::panicking::panic_fmt>
10001134:	4542                	lw	a0,16(sp)
10001136:	8905                	andi	a0,a0,1
10001138:	e511                	bnez	a0,10001144 <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
1000113a:	a011                	j	1000113e <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
1000113c:	a029                	j	10001146 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
1000113e:	4532                	lw	a0,12(sp)
10001140:	e501                	bnez	a0,10001148 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10001142:	a011                	j	10001146 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10001144:	a011                	j	10001148 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10001146:	a805                	j	10001176 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10001148:	46d2                	lw	a3,20(sp)
1000114a:	4672                	lw	a2,28(sp)
1000114c:	5582                	lw	a1,32(sp)
1000114e:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10001150:	00000097          	auipc	ra,0x0
10001154:	028080e7          	jalr	40(ra) # 10001178 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10001158:	ed01                	bnez	a0,10001170 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
1000115a:	a009                	j	1000115c <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000115c:	1000a537          	lui	a0,0x1000a
10001160:	f0050513          	addi	a0,a0,-256 # 10009f00 <.Lanon.64c8c8a7474faa285cb524e6e5d530e7.6>
10001164:	11b00593          	li	a1,283
10001168:	00006097          	auipc	ra,0x6
1000116c:	684080e7          	jalr	1668(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10001170:	40fa                	lw	ra,156(sp)
10001172:	610d                	addi	sp,sp,160
10001174:	8082                	ret
10001176:	b7dd                	j	1000115c <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10001178 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10001178:	7139                	addi	sp,sp,-64
1000117a:	ce2a                	sw	a0,28(sp)
1000117c:	d02e                	sw	a1,32(sp)
1000117e:	d232                	sw	a2,36(sp)
10001180:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001182:	872a                	mv	a4,a0
10001184:	c23a                	sw	a4,4(sp)
10001186:	d62a                	sw	a0,44(sp)
10001188:	852e                	mv	a0,a1
1000118a:	c42a                	sw	a0,8(sp)
1000118c:	d82e                	sw	a1,48(sp)
        #[rustc_const_stable(feature = "const_wrapping_math", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                          without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_mul(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000118e:	02d605b3          	mul	a1,a2,a3
10001192:	c62e                	sw	a1,12(sp)
10001194:	02d63533          	mulhu	a0,a2,a3
10001198:	00a03633          	snez	a2,a0
1000119c:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
100011a0:	dc2e                	sw	a1,56(sp)
    if b {
100011a2:	ed11                	bnez	a0,100011be <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100011a4:	a009                	j	100011a6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100011a6:	4512                	lw	a0,4(sp)
100011a8:	45a2                	lw	a1,8(sp)
100011aa:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
100011ac:	ca32                	sw	a2,20(sp)
100011ae:	4605                	li	a2,1
100011b0:	c832                	sw	a2,16(sp)
        if const {
            true
        } else {
            let src_usize = src.addr();
            let dst_usize = dst.addr();
            let Some(size) = size.checked_mul(count) else {
100011b2:	4652                	lw	a2,20(sp)
100011b4:	c032                	sw	a2,0(sp)
100011b6:	de32                	sw	a2,60(sp)
                if self < other {
100011b8:	02b56263          	bltu	a0,a1,100011dc <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100011bc:	a819                	j	100011d2 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
100011be:	1000a537          	lui	a0,0x1000a
100011c2:	01b50513          	addi	a0,a0,27 # 1000a01b <.Lanon.ce28f52477350bc51aaa5df4dca4e777.0>
100011c6:	03d00593          	li	a1,61
100011ca:	00006097          	auipc	ra,0x6
100011ce:	622080e7          	jalr	1570(ra) # 100077ec <core::panicking::panic_nounwind>
100011d2:	4512                	lw	a0,4(sp)
100011d4:	45a2                	lw	a1,8(sp)
                    self - other
100011d6:	8d0d                	sub	a0,a0,a1
100011d8:	cc2a                	sw	a0,24(sp)
                if self < other {
100011da:	a031                	j	100011e6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100011dc:	4522                	lw	a0,8(sp)
100011de:	4592                	lw	a1,4(sp)
                    other - self
100011e0:	8d0d                	sub	a0,a0,a1
100011e2:	cc2a                	sw	a0,24(sp)
                if self < other {
100011e4:	a009                	j	100011e6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100011e6:	4582                	lw	a1,0(sp)
                )
            };
            let diff = src_usize.abs_diff(dst_usize);
            // If the absolute distance between the ptrs is at least as big as the size of the buffer,
            // they do not overlap.
            diff >= size
100011e8:	4562                	lw	a0,24(sp)
100011ea:	00b53533          	sltu	a0,a0,a1
100011ee:	00154513          	xori	a0,a0,1
        }
100011f2:	6121                	addi	sp,sp,64
100011f4:	8082                	ret

100011f6 <<&A as core::alloc::Allocator>::deallocate>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
        (**self).allocate_zeroed(layout)
    }

    #[inline]
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
100011f6:	1101                	addi	sp,sp,-32
100011f8:	ce06                	sw	ra,28(sp)
100011fa:	c62a                	sw	a0,12(sp)
100011fc:	c82e                	sw	a1,16(sp)
100011fe:	ca32                	sw	a2,20(sp)
10001200:	cc36                	sw	a3,24(sp)
        // SAFETY: the safety contract must be upheld by the caller
        unsafe { (**self).deallocate(ptr, layout) }
10001202:	4108                	lw	a0,0(a0)
10001204:	00000097          	auipc	ra,0x0
10001208:	a80080e7          	jalr	-1408(ra) # 10000c84 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
    }
1000120c:	40f2                	lw	ra,28(sp)
1000120e:	6105                	addi	sp,sp,32
10001210:	8082                	ret

10001212 <core::slice::raw::from_raw_parts::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001212:	711d                	addi	sp,sp,-96
10001214:	ca36                	sw	a3,20(sp)
10001216:	cc32                	sw	a2,24(sp)
10001218:	ce2e                	sw	a1,28(sp)
1000121a:	d02a                	sw	a0,32(sp)
1000121c:	c0aa                	sw	a0,64(sp)
1000121e:	c2ae                	sw	a1,68(sp)
10001220:	c4b2                	sw	a2,72(sp)
10001222:	c6b6                	sw	a3,76(sp)
10001224:	4581                	li	a1,0
    is_zst: bool,
10001226:	04b10923          	sb	a1,82(sp)
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
1000122a:	04b109a3          	sb	a1,83(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
1000122e:	1000a5b7          	lui	a1,0x1000a
10001232:	08458593          	addi	a1,a1,132 # 1000a084 <.Lanon.f3b93f7d0ad99a4cd4606af1bd5f8620.1>
10001236:	caae                	sw	a1,84(sp)
                data: *mut () = data as *mut (),
                size: usize = size_of::<T>(),
                align: usize = align_of::<T>(),
                len: usize = len,
            ) =>
            ub_checks::maybe_is_aligned_and_not_null(data, align, false)
10001238:	ccaa                	sw	a0,88(sp)
            return intrinsics::ctpop(self);
1000123a:	00165513          	srli	a0,a2,0x1
1000123e:	555555b7          	lui	a1,0x55555
10001242:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45515555>
10001246:	8d6d                	and	a0,a0,a1
10001248:	40a605b3          	sub	a1,a2,a0
1000124c:	33333537          	lui	a0,0x33333
10001250:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10001254:	00c5f533          	and	a0,a1,a2
10001258:	8189                	srli	a1,a1,0x2
1000125a:	8df1                	and	a1,a1,a2
1000125c:	952e                	add	a0,a0,a1
1000125e:	00455593          	srli	a1,a0,0x4
10001262:	952e                	add	a0,a0,a1
10001264:	0f0f15b7          	lui	a1,0xf0f1
10001268:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
1000126c:	8d6d                	and	a0,a0,a1
1000126e:	010105b7          	lui	a1,0x1010
10001272:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10001276:	02b50533          	mul	a0,a0,a1
1000127a:	8161                	srli	a0,a0,0x18
1000127c:	ceaa                	sw	a0,92(sp)
1000127e:	4576                	lw	a0,92(sp)
10001280:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001282:	00b51b63          	bne	a0,a1,10001298 <core::slice::raw::from_raw_parts::precondition_check+0x86>
10001286:	a009                	j	10001288 <core::slice::raw::from_raw_parts::precondition_check+0x76>
10001288:	5502                	lw	a0,32(sp)
1000128a:	45e2                	lw	a1,24(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000128c:	862a                	mv	a2,a0
1000128e:	c832                	sw	a2,16(sp)
        self.addr() & (align - 1) == 0
10001290:	15fd                	addi	a1,a1,-1
10001292:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001294:	cd1d                	beqz	a0,100012d2 <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10001296:	a089                	j	100012d8 <core::slice::raw::from_raw_parts::precondition_check+0xc6>
        Arguments { pieces, fmt: None, args: &[] }
10001298:	1000a537          	lui	a0,0x1000a
1000129c:	08450513          	addi	a0,a0,132 # 1000a084 <.Lanon.f3b93f7d0ad99a4cd4606af1bd5f8620.1>
100012a0:	d22a                	sw	a0,36(sp)
100012a2:	4505                	li	a0,1
100012a4:	d42a                	sw	a0,40(sp)
100012a6:	1000a537          	lui	a0,0x1000a
100012aa:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
100012ae:	b4c50513          	addi	a0,a0,-1204
100012b2:	4148                	lw	a0,4(a0)
100012b4:	da2e                	sw	a1,52(sp)
100012b6:	dc2a                	sw	a0,56(sp)
100012b8:	4511                	li	a0,4
100012ba:	d62a                	sw	a0,44(sp)
100012bc:	4501                	li	a0,0
100012be:	d82a                	sw	a0,48(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100012c0:	1000a5b7          	lui	a1,0x1000a
100012c4:	2a058593          	addi	a1,a1,672 # 1000a2a0 <.Lanon.f3b93f7d0ad99a4cd4606af1bd5f8620.7>
100012c8:	1048                	addi	a0,sp,36
100012ca:	00006097          	auipc	ra,0x6
100012ce:	476080e7          	jalr	1142(ra) # 10007740 <core::panicking::panic_fmt>
100012d2:	4542                	lw	a0,16(sp)
100012d4:	e501                	bnez	a0,100012dc <core::slice::raw::from_raw_parts::precondition_check+0xca>
100012d6:	a011                	j	100012da <core::slice::raw::from_raw_parts::precondition_check+0xc8>
100012d8:	a009                	j	100012da <core::slice::raw::from_raw_parts::precondition_check+0xc8>
100012da:	a0b1                	j	10001326 <core::slice::raw::from_raw_parts::precondition_check+0x114>
100012dc:	4572                	lw	a0,28(sp)
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
100012de:	00153593          	seqz	a1,a0
100012e2:	c62e                	sw	a1,12(sp)
100012e4:	e509                	bnez	a0,100012ee <core::slice::raw::from_raw_parts::precondition_check+0xdc>
100012e6:	a009                	j	100012e8 <core::slice::raw::from_raw_parts::precondition_check+0xd6>
100012e8:	557d                	li	a0,-1
100012ea:	de2a                	sw	a0,60(sp)
100012ec:	a029                	j	100012f6 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
100012ee:	4532                	lw	a0,12(sp)
100012f0:	8905                	andi	a0,a0,1
100012f2:	ed19                	bnez	a0,10001310 <core::slice::raw::from_raw_parts::precondition_check+0xfe>
100012f4:	a031                	j	10001300 <core::slice::raw::from_raw_parts::precondition_check+0xee>
100012f6:	45d2                	lw	a1,20(sp)
    len <= max_len
100012f8:	5572                	lw	a0,60(sp)
                && ub_checks::is_valid_allocation_size(size, len)
100012fa:	02b57463          	bgeu	a0,a1,10001322 <core::slice::raw::from_raw_parts::precondition_check+0x110>
100012fe:	a00d                	j	10001320 <core::slice::raw::from_raw_parts::precondition_check+0x10e>
10001300:	45f2                	lw	a1,28(sp)
10001302:	80000537          	lui	a0,0x80000
10001306:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6ffbffff>
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
10001308:	02b55533          	divu	a0,a0,a1
1000130c:	de2a                	sw	a0,60(sp)
1000130e:	b7e5                	j	100012f6 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10001310:	1000a537          	lui	a0,0x1000a
10001314:	10050513          	addi	a0,a0,256 # 1000a100 <.Lanon.f3b93f7d0ad99a4cd4606af1bd5f8620.3>
10001318:	00008097          	auipc	ra,0x8
1000131c:	ed6080e7          	jalr	-298(ra) # 100091ee <core::panicking::panic_const::panic_const_div_by_zero>
10001320:	a019                	j	10001326 <core::slice::raw::from_raw_parts::precondition_check+0x114>
            }
10001322:	6125                	addi	sp,sp,96
10001324:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001326:	1000a537          	lui	a0,0x1000a
1000132a:	11050513          	addi	a0,a0,272 # 1000a110 <.Lanon.f3b93f7d0ad99a4cd4606af1bd5f8620.4>
1000132e:	11700593          	li	a1,279
10001332:	00006097          	auipc	ra,0x6
10001336:	4ba080e7          	jalr	1210(ra) # 100077ec <core::panicking::panic_nounwind>

1000133a <InstructionMisaligned>:

use crate::println;
use riscv::interrupt::Exception;

#[riscv_rt::exception(Exception::InstructionMisaligned)]
fn instruction_misaligned(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
1000133a:	7179                	addi	sp,sp,-48
1000133c:	d606                	sw	ra,44(sp)
1000133e:	d42a                	sw	a0,40(sp)
    println("InstructionMisaligned");
10001340:	1000a537          	lui	a0,0x1000a
10001344:	2b050513          	addi	a0,a0,688 # 1000a2b0 <.Lanon.6c7426022301892b10c480570ca65a27.0>
10001348:	45d5                	li	a1,21
1000134a:	00000097          	auipc	ra,0x0
1000134e:	4f0080e7          	jalr	1264(ra) # 1000183a <shift_test::println>
    panic!("InstructionMisaligned");
10001352:	1000a5b7          	lui	a1,0x1000a
10001356:	2c858593          	addi	a1,a1,712 # 1000a2c8 <.Lanon.6c7426022301892b10c480570ca65a27.1>
1000135a:	0808                	addi	a0,sp,16
1000135c:	c62a                	sw	a0,12(sp)
1000135e:	00005097          	auipc	ra,0x5
10001362:	8fc080e7          	jalr	-1796(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001366:	4532                	lw	a0,12(sp)
10001368:	1000a5b7          	lui	a1,0x1000a
1000136c:	2e458593          	addi	a1,a1,740 # 1000a2e4 <.Lanon.6c7426022301892b10c480570ca65a27.3>
10001370:	00006097          	auipc	ra,0x6
10001374:	3d0080e7          	jalr	976(ra) # 10007740 <core::panicking::panic_fmt>

10001378 <InstructionFault>:
}

#[riscv_rt::exception(Exception::InstructionFault)]
fn instruction_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001378:	7179                	addi	sp,sp,-48
1000137a:	d606                	sw	ra,44(sp)
1000137c:	d42a                	sw	a0,40(sp)
    println("InstructionFault");
1000137e:	1000a537          	lui	a0,0x1000a
10001382:	31450513          	addi	a0,a0,788 # 1000a314 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x30>
10001386:	45c1                	li	a1,16
10001388:	00000097          	auipc	ra,0x0
1000138c:	4b2080e7          	jalr	1202(ra) # 1000183a <shift_test::println>
    panic!("InstructionFault");
10001390:	1000a5b7          	lui	a1,0x1000a
10001394:	37458593          	addi	a1,a1,884 # 1000a374 <.Lanon.6c7426022301892b10c480570ca65a27.5>
10001398:	0808                	addi	a0,sp,16
1000139a:	c62a                	sw	a0,12(sp)
1000139c:	00005097          	auipc	ra,0x5
100013a0:	8be080e7          	jalr	-1858(ra) # 10005c5a <core::fmt::Arguments::new_const>
100013a4:	4532                	lw	a0,12(sp)
100013a6:	1000a5b7          	lui	a1,0x1000a
100013aa:	37c58593          	addi	a1,a1,892 # 1000a37c <.Lanon.6c7426022301892b10c480570ca65a27.6>
100013ae:	00006097          	auipc	ra,0x6
100013b2:	392080e7          	jalr	914(ra) # 10007740 <core::panicking::panic_fmt>

100013b6 <IllegalInstruction>:
}

#[riscv_rt::exception(Exception::IllegalInstruction)]
fn illegal_instruction(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100013b6:	7179                	addi	sp,sp,-48
100013b8:	d606                	sw	ra,44(sp)
100013ba:	d42a                	sw	a0,40(sp)
    println("IllegalInstruction");
100013bc:	1000a537          	lui	a0,0x1000a
100013c0:	38c50513          	addi	a0,a0,908 # 1000a38c <.Lanon.6c7426022301892b10c480570ca65a27.7>
100013c4:	45c9                	li	a1,18
100013c6:	00000097          	auipc	ra,0x0
100013ca:	474080e7          	jalr	1140(ra) # 1000183a <shift_test::println>
    panic!("IllegalInstruction");
100013ce:	1000a5b7          	lui	a1,0x1000a
100013d2:	3a058593          	addi	a1,a1,928 # 1000a3a0 <.Lanon.6c7426022301892b10c480570ca65a27.8>
100013d6:	0808                	addi	a0,sp,16
100013d8:	c62a                	sw	a0,12(sp)
100013da:	00005097          	auipc	ra,0x5
100013de:	880080e7          	jalr	-1920(ra) # 10005c5a <core::fmt::Arguments::new_const>
100013e2:	4532                	lw	a0,12(sp)
100013e4:	1000a5b7          	lui	a1,0x1000a
100013e8:	3a858593          	addi	a1,a1,936 # 1000a3a8 <.Lanon.6c7426022301892b10c480570ca65a27.9>
100013ec:	00006097          	auipc	ra,0x6
100013f0:	354080e7          	jalr	852(ra) # 10007740 <core::panicking::panic_fmt>

100013f4 <Breakpoint>:
}

#[riscv_rt::exception(Exception::Breakpoint)]
fn breakpoint(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100013f4:	7179                	addi	sp,sp,-48
100013f6:	d606                	sw	ra,44(sp)
100013f8:	d42a                	sw	a0,40(sp)
    println("Breakpoint");
100013fa:	1000a537          	lui	a0,0x1000a
100013fe:	3b850513          	addi	a0,a0,952 # 1000a3b8 <.Lanon.6c7426022301892b10c480570ca65a27.10>
10001402:	45a9                	li	a1,10
10001404:	00000097          	auipc	ra,0x0
10001408:	436080e7          	jalr	1078(ra) # 1000183a <shift_test::println>
    panic!("Breakpoint");
1000140c:	1000a5b7          	lui	a1,0x1000a
10001410:	3c458593          	addi	a1,a1,964 # 1000a3c4 <.Lanon.6c7426022301892b10c480570ca65a27.11>
10001414:	0808                	addi	a0,sp,16
10001416:	c62a                	sw	a0,12(sp)
10001418:	00005097          	auipc	ra,0x5
1000141c:	842080e7          	jalr	-1982(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001420:	4532                	lw	a0,12(sp)
10001422:	1000a5b7          	lui	a1,0x1000a
10001426:	3cc58593          	addi	a1,a1,972 # 1000a3cc <.Lanon.6c7426022301892b10c480570ca65a27.12>
1000142a:	00006097          	auipc	ra,0x6
1000142e:	316080e7          	jalr	790(ra) # 10007740 <core::panicking::panic_fmt>

10001432 <LoadMisaligned>:
}

#[riscv_rt::exception(Exception::LoadMisaligned)]
fn load_misaligned(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001432:	7179                	addi	sp,sp,-48
10001434:	d606                	sw	ra,44(sp)
10001436:	d42a                	sw	a0,40(sp)
    println("LoadMisaligned");
10001438:	1000a537          	lui	a0,0x1000a
1000143c:	3dc50513          	addi	a0,a0,988 # 1000a3dc <.Lanon.6c7426022301892b10c480570ca65a27.13>
10001440:	45b9                	li	a1,14
10001442:	00000097          	auipc	ra,0x0
10001446:	3f8080e7          	jalr	1016(ra) # 1000183a <shift_test::println>
    panic!("LoadMisaligned");
1000144a:	1000a5b7          	lui	a1,0x1000a
1000144e:	3ec58593          	addi	a1,a1,1004 # 1000a3ec <.Lanon.6c7426022301892b10c480570ca65a27.14>
10001452:	0808                	addi	a0,sp,16
10001454:	c62a                	sw	a0,12(sp)
10001456:	00005097          	auipc	ra,0x5
1000145a:	804080e7          	jalr	-2044(ra) # 10005c5a <core::fmt::Arguments::new_const>
1000145e:	4532                	lw	a0,12(sp)
10001460:	1000a5b7          	lui	a1,0x1000a
10001464:	3f458593          	addi	a1,a1,1012 # 1000a3f4 <.Lanon.6c7426022301892b10c480570ca65a27.15>
10001468:	00006097          	auipc	ra,0x6
1000146c:	2d8080e7          	jalr	728(ra) # 10007740 <core::panicking::panic_fmt>

10001470 <LoadFault>:
}

#[riscv_rt::exception(Exception::LoadFault)]
fn load_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001470:	7179                	addi	sp,sp,-48
10001472:	d606                	sw	ra,44(sp)
10001474:	d42a                	sw	a0,40(sp)
    println("LoadFault");
10001476:	1000a537          	lui	a0,0x1000a
1000147a:	40450513          	addi	a0,a0,1028 # 1000a404 <.Lanon.6c7426022301892b10c480570ca65a27.16>
1000147e:	45a5                	li	a1,9
10001480:	00000097          	auipc	ra,0x0
10001484:	3ba080e7          	jalr	954(ra) # 1000183a <shift_test::println>
    panic!("LoadFault");
10001488:	1000a5b7          	lui	a1,0x1000a
1000148c:	41058593          	addi	a1,a1,1040 # 1000a410 <.Lanon.6c7426022301892b10c480570ca65a27.17>
10001490:	0808                	addi	a0,sp,16
10001492:	c62a                	sw	a0,12(sp)
10001494:	00004097          	auipc	ra,0x4
10001498:	7c6080e7          	jalr	1990(ra) # 10005c5a <core::fmt::Arguments::new_const>
1000149c:	4532                	lw	a0,12(sp)
1000149e:	1000a5b7          	lui	a1,0x1000a
100014a2:	41858593          	addi	a1,a1,1048 # 1000a418 <.Lanon.6c7426022301892b10c480570ca65a27.18>
100014a6:	00006097          	auipc	ra,0x6
100014aa:	29a080e7          	jalr	666(ra) # 10007740 <core::panicking::panic_fmt>

100014ae <StoreMisaligned>:
}

#[riscv_rt::exception(Exception::StoreMisaligned)]
fn store_misaligned(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100014ae:	7179                	addi	sp,sp,-48
100014b0:	d606                	sw	ra,44(sp)
100014b2:	d42a                	sw	a0,40(sp)
    println("StoreMisaligned");
100014b4:	1000a537          	lui	a0,0x1000a
100014b8:	42850513          	addi	a0,a0,1064 # 1000a428 <.Lanon.6c7426022301892b10c480570ca65a27.19>
100014bc:	45bd                	li	a1,15
100014be:	00000097          	auipc	ra,0x0
100014c2:	37c080e7          	jalr	892(ra) # 1000183a <shift_test::println>
    panic!("StoreMisaligned");
100014c6:	1000a5b7          	lui	a1,0x1000a
100014ca:	43858593          	addi	a1,a1,1080 # 1000a438 <.Lanon.6c7426022301892b10c480570ca65a27.20>
100014ce:	0808                	addi	a0,sp,16
100014d0:	c62a                	sw	a0,12(sp)
100014d2:	00004097          	auipc	ra,0x4
100014d6:	788080e7          	jalr	1928(ra) # 10005c5a <core::fmt::Arguments::new_const>
100014da:	4532                	lw	a0,12(sp)
100014dc:	1000a5b7          	lui	a1,0x1000a
100014e0:	44058593          	addi	a1,a1,1088 # 1000a440 <.Lanon.6c7426022301892b10c480570ca65a27.21>
100014e4:	00006097          	auipc	ra,0x6
100014e8:	25c080e7          	jalr	604(ra) # 10007740 <core::panicking::panic_fmt>

100014ec <StoreFault>:
}

#[riscv_rt::exception(Exception::StoreFault)]
fn store_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100014ec:	7179                	addi	sp,sp,-48
100014ee:	d606                	sw	ra,44(sp)
100014f0:	d42a                	sw	a0,40(sp)
    println("StoreFault");
100014f2:	1000a537          	lui	a0,0x1000a
100014f6:	45050513          	addi	a0,a0,1104 # 1000a450 <.Lanon.6c7426022301892b10c480570ca65a27.22>
100014fa:	45a9                	li	a1,10
100014fc:	00000097          	auipc	ra,0x0
10001500:	33e080e7          	jalr	830(ra) # 1000183a <shift_test::println>
    panic!("StoreFault");
10001504:	1000a5b7          	lui	a1,0x1000a
10001508:	45c58593          	addi	a1,a1,1116 # 1000a45c <.Lanon.6c7426022301892b10c480570ca65a27.23>
1000150c:	0808                	addi	a0,sp,16
1000150e:	c62a                	sw	a0,12(sp)
10001510:	00004097          	auipc	ra,0x4
10001514:	74a080e7          	jalr	1866(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001518:	4532                	lw	a0,12(sp)
1000151a:	1000a5b7          	lui	a1,0x1000a
1000151e:	46458593          	addi	a1,a1,1124 # 1000a464 <.Lanon.6c7426022301892b10c480570ca65a27.24>
10001522:	00006097          	auipc	ra,0x6
10001526:	21e080e7          	jalr	542(ra) # 10007740 <core::panicking::panic_fmt>

1000152a <UserEnvCall>:
}

#[riscv_rt::exception(Exception::UserEnvCall)]
fn user_env_call(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
1000152a:	7179                	addi	sp,sp,-48
1000152c:	d606                	sw	ra,44(sp)
1000152e:	d42a                	sw	a0,40(sp)
    println("UserEnvCall");
10001530:	1000a537          	lui	a0,0x1000a
10001534:	47450513          	addi	a0,a0,1140 # 1000a474 <.Lanon.6c7426022301892b10c480570ca65a27.25>
10001538:	45ad                	li	a1,11
1000153a:	00000097          	auipc	ra,0x0
1000153e:	300080e7          	jalr	768(ra) # 1000183a <shift_test::println>
    panic!("UserEnvCall");
10001542:	1000a5b7          	lui	a1,0x1000a
10001546:	48058593          	addi	a1,a1,1152 # 1000a480 <.Lanon.6c7426022301892b10c480570ca65a27.26>
1000154a:	0808                	addi	a0,sp,16
1000154c:	c62a                	sw	a0,12(sp)
1000154e:	00004097          	auipc	ra,0x4
10001552:	70c080e7          	jalr	1804(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001556:	4532                	lw	a0,12(sp)
10001558:	1000a5b7          	lui	a1,0x1000a
1000155c:	48858593          	addi	a1,a1,1160 # 1000a488 <.Lanon.6c7426022301892b10c480570ca65a27.27>
10001560:	00006097          	auipc	ra,0x6
10001564:	1e0080e7          	jalr	480(ra) # 10007740 <core::panicking::panic_fmt>

10001568 <SupervisorEnvCall>:
}

#[riscv_rt::exception(Exception::SupervisorEnvCall)]
fn supervisor_env_call(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001568:	7179                	addi	sp,sp,-48
1000156a:	d606                	sw	ra,44(sp)
1000156c:	d42a                	sw	a0,40(sp)
    println("SupervisorEnvCall");
1000156e:	1000a537          	lui	a0,0x1000a
10001572:	49850513          	addi	a0,a0,1176 # 1000a498 <.Lanon.6c7426022301892b10c480570ca65a27.28>
10001576:	45c5                	li	a1,17
10001578:	00000097          	auipc	ra,0x0
1000157c:	2c2080e7          	jalr	706(ra) # 1000183a <shift_test::println>
    panic!("SupervisorEnvCall");
10001580:	1000a5b7          	lui	a1,0x1000a
10001584:	4ac58593          	addi	a1,a1,1196 # 1000a4ac <.Lanon.6c7426022301892b10c480570ca65a27.29>
10001588:	0808                	addi	a0,sp,16
1000158a:	c62a                	sw	a0,12(sp)
1000158c:	00004097          	auipc	ra,0x4
10001590:	6ce080e7          	jalr	1742(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001594:	4532                	lw	a0,12(sp)
10001596:	1000a5b7          	lui	a1,0x1000a
1000159a:	4b458593          	addi	a1,a1,1204 # 1000a4b4 <.Lanon.6c7426022301892b10c480570ca65a27.30>
1000159e:	00006097          	auipc	ra,0x6
100015a2:	1a2080e7          	jalr	418(ra) # 10007740 <core::panicking::panic_fmt>

100015a6 <MachineEnvCall>:
}

#[riscv_rt::exception(Exception::MachineEnvCall)]
fn machine_env_call(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100015a6:	7179                	addi	sp,sp,-48
100015a8:	d606                	sw	ra,44(sp)
100015aa:	d42a                	sw	a0,40(sp)
    println("MachineEnvCall");
100015ac:	1000a537          	lui	a0,0x1000a
100015b0:	4c450513          	addi	a0,a0,1220 # 1000a4c4 <.Lanon.6c7426022301892b10c480570ca65a27.31>
100015b4:	45b9                	li	a1,14
100015b6:	00000097          	auipc	ra,0x0
100015ba:	284080e7          	jalr	644(ra) # 1000183a <shift_test::println>

    // This is necessary to let FreeRTOS handle U-mode ECALLs correctly
    unsafe { asm!("j freertos_risc_v_trap_handler") }
100015be:	2430006f          	j	10002000 <freertos_risc_v_trap_handler>

    panic!("MachineEnvCall");
100015c2:	1000a5b7          	lui	a1,0x1000a
100015c6:	4d458593          	addi	a1,a1,1236 # 1000a4d4 <.Lanon.6c7426022301892b10c480570ca65a27.32>
100015ca:	0808                	addi	a0,sp,16
100015cc:	c62a                	sw	a0,12(sp)
100015ce:	00004097          	auipc	ra,0x4
100015d2:	68c080e7          	jalr	1676(ra) # 10005c5a <core::fmt::Arguments::new_const>
100015d6:	4532                	lw	a0,12(sp)
100015d8:	1000a5b7          	lui	a1,0x1000a
100015dc:	4dc58593          	addi	a1,a1,1244 # 1000a4dc <.Lanon.6c7426022301892b10c480570ca65a27.33>
100015e0:	00006097          	auipc	ra,0x6
100015e4:	160080e7          	jalr	352(ra) # 10007740 <core::panicking::panic_fmt>

100015e8 <InstructionPageFault>:
}

#[riscv_rt::exception(Exception::InstructionPageFault)]
fn instruction_page_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
100015e8:	7179                	addi	sp,sp,-48
100015ea:	d606                	sw	ra,44(sp)
100015ec:	d42a                	sw	a0,40(sp)
    println("InstructionPageFault");
100015ee:	1000a537          	lui	a0,0x1000a
100015f2:	4ec50513          	addi	a0,a0,1260 # 1000a4ec <.Lanon.6c7426022301892b10c480570ca65a27.34>
100015f6:	45d1                	li	a1,20
100015f8:	00000097          	auipc	ra,0x0
100015fc:	242080e7          	jalr	578(ra) # 1000183a <shift_test::println>
    panic!("InstructionPageFault");
10001600:	1000a5b7          	lui	a1,0x1000a
10001604:	50058593          	addi	a1,a1,1280 # 1000a500 <.Lanon.6c7426022301892b10c480570ca65a27.35>
10001608:	0808                	addi	a0,sp,16
1000160a:	c62a                	sw	a0,12(sp)
1000160c:	00004097          	auipc	ra,0x4
10001610:	64e080e7          	jalr	1614(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001614:	4532                	lw	a0,12(sp)
10001616:	1000a5b7          	lui	a1,0x1000a
1000161a:	50858593          	addi	a1,a1,1288 # 1000a508 <.Lanon.6c7426022301892b10c480570ca65a27.36>
1000161e:	00006097          	auipc	ra,0x6
10001622:	122080e7          	jalr	290(ra) # 10007740 <core::panicking::panic_fmt>

10001626 <LoadPageFault>:
}

#[riscv_rt::exception(Exception::LoadPageFault)]
fn load_page_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001626:	7179                	addi	sp,sp,-48
10001628:	d606                	sw	ra,44(sp)
1000162a:	d42a                	sw	a0,40(sp)
    println("LoadPageFault");
1000162c:	1000a537          	lui	a0,0x1000a
10001630:	51850513          	addi	a0,a0,1304 # 1000a518 <.Lanon.6c7426022301892b10c480570ca65a27.37>
10001634:	45b5                	li	a1,13
10001636:	00000097          	auipc	ra,0x0
1000163a:	204080e7          	jalr	516(ra) # 1000183a <shift_test::println>
    panic!("LoadPageFault");
1000163e:	1000a5b7          	lui	a1,0x1000a
10001642:	52858593          	addi	a1,a1,1320 # 1000a528 <.Lanon.6c7426022301892b10c480570ca65a27.38>
10001646:	0808                	addi	a0,sp,16
10001648:	c62a                	sw	a0,12(sp)
1000164a:	00004097          	auipc	ra,0x4
1000164e:	610080e7          	jalr	1552(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001652:	4532                	lw	a0,12(sp)
10001654:	1000a5b7          	lui	a1,0x1000a
10001658:	53058593          	addi	a1,a1,1328 # 1000a530 <.Lanon.6c7426022301892b10c480570ca65a27.39>
1000165c:	00006097          	auipc	ra,0x6
10001660:	0e4080e7          	jalr	228(ra) # 10007740 <core::panicking::panic_fmt>

10001664 <StorePageFault>:
}

#[riscv_rt::exception(Exception::StorePageFault)]
fn store_page_fault(_trap_frame: &mut riscv_rt::TrapFrame) -> ! {
10001664:	7179                	addi	sp,sp,-48
10001666:	d606                	sw	ra,44(sp)
10001668:	d42a                	sw	a0,40(sp)
    println("StorePageFault");
1000166a:	1000a537          	lui	a0,0x1000a
1000166e:	54050513          	addi	a0,a0,1344 # 1000a540 <.Lanon.6c7426022301892b10c480570ca65a27.40>
10001672:	45b9                	li	a1,14
10001674:	00000097          	auipc	ra,0x0
10001678:	1c6080e7          	jalr	454(ra) # 1000183a <shift_test::println>
    panic!("StorePageFault");
1000167c:	1000a5b7          	lui	a1,0x1000a
10001680:	55058593          	addi	a1,a1,1360 # 1000a550 <.Lanon.6c7426022301892b10c480570ca65a27.41>
10001684:	0808                	addi	a0,sp,16
10001686:	c62a                	sw	a0,12(sp)
10001688:	00004097          	auipc	ra,0x4
1000168c:	5d2080e7          	jalr	1490(ra) # 10005c5a <core::fmt::Arguments::new_const>
10001690:	4532                	lw	a0,12(sp)
10001692:	1000a5b7          	lui	a1,0x1000a
10001696:	55858593          	addi	a1,a1,1368 # 1000a558 <.Lanon.6c7426022301892b10c480570ca65a27.42>
1000169a:	00006097          	auipc	ra,0x6
1000169e:	0a6080e7          	jalr	166(ra) # 10007740 <core::panicking::panic_fmt>

100016a2 <alloc::fmt::format>:
/// [`format!`]: crate::format
#[cfg(not(no_global_oom_handling))]
#[must_use]
#[stable(feature = "rust1", since = "1.0.0")]
#[inline]
pub fn format(args: Arguments<'_>) -> string::String {
100016a2:	711d                	addi	sp,sp,-96
100016a4:	ce86                	sw	ra,92(sp)
100016a6:	c42e                	sw	a1,8(sp)
100016a8:	c62a                	sw	a0,12(sp)
            .write_fmt(args)
            .expect("a formatting trait implementation returned an error when the underlying stream did not");
        output
    }

    args.as_str().map_or_else(|| format_inner(args), crate::borrow::ToOwned::to_owned)
100016aa:	c4ae                	sw	a1,72(sp)
        match (self.pieces, self.args) {
100016ac:	4188                	lw	a0,0(a1)
100016ae:	c82a                	sw	a0,16(sp)
100016b0:	41c8                	lw	a0,4(a1)
100016b2:	ca2a                	sw	a0,20(sp)
100016b4:	45cc                	lw	a1,12(a1)
100016b6:	cc2e                	sw	a1,24(sp)
            ([], []) => Some(""),
100016b8:	e509                	bnez	a0,100016c2 <alloc::fmt::format+0x20>
100016ba:	a009                	j	100016bc <alloc::fmt::format+0x1a>
100016bc:	4562                	lw	a0,24(sp)
100016be:	c519                	beqz	a0,100016cc <alloc::fmt::format+0x2a>
100016c0:	a839                	j	100016de <alloc::fmt::format+0x3c>
100016c2:	4552                	lw	a0,20(sp)
100016c4:	4585                	li	a1,1
            ([s], []) => Some(s),
100016c6:	06b50963          	beq	a0,a1,10001738 <alloc::fmt::format+0x96>
100016ca:	a811                	j	100016de <alloc::fmt::format+0x3c>
100016cc:	4522                	lw	a0,8(sp)
100016ce:	4585                	li	a1,1
            ([], []) => Some(""),
100016d0:	ce2e                	sw	a1,28(sp)
100016d2:	4581                	li	a1,0
100016d4:	d02e                	sw	a1,32(sp)
100016d6:	d22a                	sw	a0,36(sp)
100016d8:	5512                	lw	a0,36(sp)
100016da:	c0aa                	sw	a0,64(sp)
        match self {
100016dc:	a0a1                	j	10001724 <alloc::fmt::format+0x82>
100016de:	4532                	lw	a0,12(sp)
100016e0:	45a2                	lw	a1,8(sp)
            _ => None,
100016e2:	1000a637          	lui	a2,0x1000a
100016e6:	b4c62683          	lw	a3,-1204(a2) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
100016ea:	b4c60613          	addi	a2,a2,-1204
100016ee:	4250                	lw	a2,4(a2)
100016f0:	ce36                	sw	a3,28(sp)
100016f2:	d032                	sw	a2,32(sp)
100016f4:	d22e                	sw	a1,36(sp)
100016f6:	5592                	lw	a1,36(sp)
100016f8:	c0ae                	sw	a1,64(sp)
            None => default(),
100016fa:	5592                	lw	a1,36(sp)
100016fc:	ccae                	sw	a1,88(sp)
100016fe:	5592                	lw	a1,36(sp)
10001700:	49d0                	lw	a2,20(a1)
10001702:	de32                	sw	a2,60(sp)
10001704:	4990                	lw	a2,16(a1)
10001706:	dc32                	sw	a2,56(sp)
10001708:	45d0                	lw	a2,12(a1)
1000170a:	da32                	sw	a2,52(sp)
1000170c:	4590                	lw	a2,8(a1)
1000170e:	d832                	sw	a2,48(sp)
10001710:	41d0                	lw	a2,4(a1)
10001712:	d632                	sw	a2,44(sp)
10001714:	418c                	lw	a1,0(a1)
10001716:	d42e                	sw	a1,40(sp)
10001718:	102c                	addi	a1,sp,40
1000171a:	00006097          	auipc	ra,0x6
1000171e:	89e080e7          	jalr	-1890(ra) # 10006fb8 <alloc::fmt::format::format_inner>
    }
10001722:	a80d                	j	10001754 <alloc::fmt::format+0xb2>
10001724:	4532                	lw	a0,12(sp)
            Some(t) => f(t),
10001726:	45f2                	lw	a1,28(sp)
10001728:	5602                	lw	a2,32(sp)
1000172a:	c8ae                	sw	a1,80(sp)
1000172c:	cab2                	sw	a2,84(sp)
1000172e:	fffff097          	auipc	ra,0xfffff
10001732:	b8c080e7          	jalr	-1140(ra) # 100002ba <core::ops::function::FnOnce::call_once>
    }
10001736:	a839                	j	10001754 <alloc::fmt::format+0xb2>
10001738:	4562                	lw	a0,24(sp)
            ([s], []) => Some(s),
1000173a:	f155                	bnez	a0,100016de <alloc::fmt::format+0x3c>
1000173c:	a009                	j	1000173e <alloc::fmt::format+0x9c>
1000173e:	4522                	lw	a0,8(sp)
10001740:	45c2                	lw	a1,16(sp)
10001742:	c6ae                	sw	a1,76(sp)
10001744:	4190                	lw	a2,0(a1)
10001746:	41cc                	lw	a1,4(a1)
10001748:	ce32                	sw	a2,28(sp)
1000174a:	d02e                	sw	a1,32(sp)
1000174c:	d22a                	sw	a0,36(sp)
1000174e:	5512                	lw	a0,36(sp)
10001750:	c0aa                	sw	a0,64(sp)
        match self {
10001752:	bfc9                	j	10001724 <alloc::fmt::format+0x82>
}
10001754:	40f6                	lw	ra,92(sp)
10001756:	6125                	addi	sp,sp,96
10001758:	8082                	ret

1000175a <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt>:
use core::ffi::c_void;

/// Basic error type for the library.
#[derive(Copy, Clone, Debug, Eq, PartialEq)]
1000175a:	1101                	addi	sp,sp,-32
1000175c:	ce06                	sw	ra,28(sp)
1000175e:	c22e                	sw	a1,4(sp)
10001760:	ca2a                	sw	a0,20(sp)
10001762:	cc2e                	sw	a1,24(sp)
10001764:	00054503          	lbu	a0,0(a0)
10001768:	c42a                	sw	a0,8(sp)
1000176a:	4522                	lw	a0,8(sp)
1000176c:	050a                	slli	a0,a0,0x2
1000176e:	1000a5b7          	lui	a1,0x1000a
10001772:	56858593          	addi	a1,a1,1384 # 1000a568 <.LJTI0_0>
10001776:	952e                	add	a0,a0,a1
10001778:	4108                	lw	a0,0(a0)
1000177a:	8502                	jr	a0
1000177c:	0000                	unimp
1000177e:	1000a537          	lui	a0,0x1000a
10001782:	59050513          	addi	a0,a0,1424 # 1000a590 <.Lanon.e071c11d2329ac4046c05cf3959a053f.0>
10001786:	c62a                	sw	a0,12(sp)
10001788:	452d                	li	a0,11
1000178a:	c82a                	sw	a0,16(sp)
1000178c:	a849                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000178e:	1000a537          	lui	a0,0x1000a
10001792:	35450513          	addi	a0,a0,852 # 1000a354 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x70>
10001796:	c62a                	sw	a0,12(sp)
10001798:	4541                	li	a0,16
1000179a:	c82a                	sw	a0,16(sp)
1000179c:	a049                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000179e:	1000a537          	lui	a0,0x1000a
100017a2:	59b50513          	addi	a0,a0,1435 # 1000a59b <.Lanon.e071c11d2329ac4046c05cf3959a053f.2>
100017a6:	c62a                	sw	a0,12(sp)
100017a8:	454d                	li	a0,19
100017aa:	c82a                	sw	a0,16(sp)
100017ac:	a88d                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017ae:	1000a537          	lui	a0,0x1000a
100017b2:	5ae50513          	addi	a0,a0,1454 # 1000a5ae <.Lanon.e071c11d2329ac4046c05cf3959a053f.3>
100017b6:	c62a                	sw	a0,12(sp)
100017b8:	4531                	li	a0,12
100017ba:	c82a                	sw	a0,16(sp)
100017bc:	a08d                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017be:	1000a537          	lui	a0,0x1000a
100017c2:	5ba50513          	addi	a0,a0,1466 # 1000a5ba <.Lanon.e071c11d2329ac4046c05cf3959a053f.4>
100017c6:	c62a                	sw	a0,12(sp)
100017c8:	451d                	li	a0,7
100017ca:	c82a                	sw	a0,16(sp)
100017cc:	a889                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017ce:	1000a537          	lui	a0,0x1000a
100017d2:	5c150513          	addi	a0,a0,1473 # 1000a5c1 <.Lanon.e071c11d2329ac4046c05cf3959a053f.5>
100017d6:	c62a                	sw	a0,12(sp)
100017d8:	4525                	li	a0,9
100017da:	c82a                	sw	a0,16(sp)
100017dc:	a089                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017de:	1000a537          	lui	a0,0x1000a
100017e2:	5ca50513          	addi	a0,a0,1482 # 1000a5ca <.Lanon.e071c11d2329ac4046c05cf3959a053f.6>
100017e6:	c62a                	sw	a0,12(sp)
100017e8:	4555                	li	a0,21
100017ea:	c82a                	sw	a0,16(sp)
100017ec:	a80d                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017ee:	1000a537          	lui	a0,0x1000a
100017f2:	5df50513          	addi	a0,a0,1503 # 1000a5df <.Lanon.e071c11d2329ac4046c05cf3959a053f.7>
100017f6:	c62a                	sw	a0,12(sp)
100017f8:	4531                	li	a0,12
100017fa:	c82a                	sw	a0,16(sp)
100017fc:	a00d                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100017fe:	1000a537          	lui	a0,0x1000a
10001802:	30450513          	addi	a0,a0,772 # 1000a304 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x20>
10001806:	c62a                	sw	a0,12(sp)
10001808:	4541                	li	a0,16
1000180a:	c82a                	sw	a0,16(sp)
1000180c:	a809                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000180e:	1000a537          	lui	a0,0x1000a
10001812:	5eb50513          	addi	a0,a0,1515 # 1000a5eb <.Lanon.e071c11d2329ac4046c05cf3959a053f.9>
10001816:	c62a                	sw	a0,12(sp)
10001818:	4551                	li	a0,20
1000181a:	c82a                	sw	a0,16(sp)
1000181c:	a009                	j	1000181e <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000181e:	4512                	lw	a0,4(sp)
10001820:	45b2                	lw	a1,12(sp)
10001822:	4642                	lw	a2,16(sp)
10001824:	00007097          	auipc	ra,0x7
10001828:	afc080e7          	jalr	-1284(ra) # 10008320 <core::fmt::Formatter::write_str>
1000182c:	40f2                	lw	ra,28(sp)
1000182e:	6105                	addi	sp,sp,32
10001830:	8082                	ret

10001832 <rust_begin_unwind>:
fn panic(_info: &PanicInfo) -> ! {
10001832:	1141                	addi	sp,sp,-16
10001834:	c62a                	sw	a0,12(sp)
    loop {}
10001836:	a009                	j	10001838 <rust_begin_unwind+0x6>
10001838:	a001                	j	10001838 <rust_begin_unwind+0x6>

1000183a <shift_test::println>:
fn println(string: &str) {
1000183a:	1101                	addi	sp,sp,-32
1000183c:	ce06                	sw	ra,28(sp)
1000183e:	c02a                	sw	a0,0(sp)
10001840:	c22a                	sw	a0,4(sp)
10001842:	c42e                	sw	a1,8(sp)
10001844:	ca2a                	sw	a0,20(sp)
10001846:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
10001848:	fffff097          	auipc	ra,0xfffff
1000184c:	ef6080e7          	jalr	-266(ra) # 1000073e <core::str::<impl str>::len>
10001850:	85aa                	mv	a1,a0
10001852:	4502                	lw	a0,0(sp)
10001854:	00001097          	auipc	ra,0x1
10001858:	996080e7          	jalr	-1642(ra) # 100021ea <puts>
1000185c:	1000a537          	lui	a0,0x1000a
10001860:	5ff50513          	addi	a0,a0,1535 # 1000a5ff <.Lanon.5aa607b1a4524116abbe1a0be531829d.0>
10001864:	c62a                	sw	a0,12(sp)
10001866:	4585                	li	a1,1
10001868:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
1000186a:	00001097          	auipc	ra,0x1
1000186e:	980080e7          	jalr	-1664(ra) # 100021ea <puts>
}
10001872:	40f2                	lw	ra,28(sp)
10001874:	6105                	addi	sp,sp,32
10001876:	8082                	ret

10001878 <shift_test::send_task>:
fn send_task(queue: Arc<Queue<i32>>) {
10001878:	7159                	addi	sp,sp,-112
1000187a:	d686                	sw	ra,108(sp)
1000187c:	ca2a                	sw	a0,20(sp)
1000187e:	4501                	li	a0,0
10001880:	45a9                	li	a1,10
    for index in 0..10 {
10001882:	fffff097          	auipc	ra,0xfffff
10001886:	19e080e7          	jalr	414(ra) # 10000a20 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
1000188a:	cc2a                	sw	a0,24(sp)
1000188c:	ce2e                	sw	a1,28(sp)
1000188e:	a009                	j	10001890 <shift_test::send_task+0x18>
10001890:	0828                	addi	a0,sp,24
10001892:	fffff097          	auipc	ra,0xfffff
10001896:	17a080e7          	jalr	378(ra) # 10000a0c <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
1000189a:	d02a                	sw	a0,32(sp)
1000189c:	d22e                	sw	a1,36(sp)
1000189e:	5502                	lw	a0,32(sp)
100018a0:	e911                	bnez	a0,100018b4 <shift_test::send_task+0x3c>
100018a2:	a009                	j	100018a4 <shift_test::send_task+0x2c>
100018a4:	0848                	addi	a0,sp,20
}
100018a6:	fffff097          	auipc	ra,0xfffff
100018aa:	a92080e7          	jalr	-1390(ra) # 10000338 <core::ptr::drop_in_place<alloc::sync::Arc<freertos_rust::queue::Queue<i32>>>>
100018ae:	50b6                	lw	ra,108(sp)
100018b0:	6165                	addi	sp,sp,112
100018b2:	8082                	ret
    for index in 0..10 {
100018b4:	5512                	lw	a0,36(sp)
100018b6:	d42a                	sw	a0,40(sp)
100018b8:	0848                	addi	a0,sp,20
        if queue.len() != 0 {
100018ba:	00000097          	auipc	ra,0x0
100018be:	52e080e7          	jalr	1326(ra) # 10001de8 <<alloc::sync::Arc<T,A> as core::ops::deref::Deref>::deref>
100018c2:	fffff097          	auipc	ra,0xfffff
100018c6:	406080e7          	jalr	1030(ra) # 10000cc8 <freertos_rust::queue::Queue<T>::len>
100018ca:	e155                	bnez	a0,1000196e <shift_test::send_task+0xf6>
100018cc:	a009                	j	100018ce <shift_test::send_task+0x56>
100018ce:	10c8                	addi	a0,sp,100
100018d0:	102c                	addi	a1,sp,40
        println(&format!("Sending: {}", index));
100018d2:	fffff097          	auipc	ra,0xfffff
100018d6:	cf8080e7          	jalr	-776(ra) # 100005ca <core::fmt::rt::Argument::new_display>
100018da:	5526                	lw	a0,104(sp)
100018dc:	d0aa                	sw	a0,96(sp)
100018de:	5516                	lw	a0,100(sp)
100018e0:	ceaa                	sw	a0,92(sp)
100018e2:	1000a5b7          	lui	a1,0x1000a
100018e6:	60c58593          	addi	a1,a1,1548 # 1000a60c <.Lanon.5aa607b1a4524116abbe1a0be531829d.2>
100018ea:	00c8                	addi	a0,sp,68
100018ec:	c42a                	sw	a0,8(sp)
100018ee:	08f0                	addi	a2,sp,92
100018f0:	00005097          	auipc	ra,0x5
100018f4:	0c0080e7          	jalr	192(ra) # 100069b0 <core::fmt::Arguments::new_v1>
100018f8:	45a2                	lw	a1,8(sp)
100018fa:	1828                	addi	a0,sp,56
100018fc:	00000097          	auipc	ra,0x0
10001900:	da6080e7          	jalr	-602(ra) # 100016a2 <alloc::fmt::format>
///   ```
#[unstable(feature = "hint_must_use", issue = "94745")]
#[must_use] // <-- :)
#[inline(always)]
pub const fn must_use<T>(value: T) -> T {
    value
10001904:	4506                	lw	a0,64(sp)
10001906:	da2a                	sw	a0,52(sp)
10001908:	5572                	lw	a0,60(sp)
1000190a:	d82a                	sw	a0,48(sp)
1000190c:	5562                	lw	a0,56(sp)
1000190e:	d62a                	sw	a0,44(sp)
10001910:	1068                	addi	a0,sp,44
10001912:	c62a                	sw	a0,12(sp)
10001914:	00000097          	auipc	ra,0x0
10001918:	408080e7          	jalr	1032(ra) # 10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>
1000191c:	00000097          	auipc	ra,0x0
10001920:	f1e080e7          	jalr	-226(ra) # 1000183a <shift_test::println>
10001924:	4532                	lw	a0,12(sp)
10001926:	00005097          	auipc	ra,0x5
1000192a:	134080e7          	jalr	308(ra) # 10006a5a <core::ptr::drop_in_place<alloc::string::String>>
1000192e:	0848                	addi	a0,sp,20
        queue
10001930:	00000097          	auipc	ra,0x0
10001934:	4b8080e7          	jalr	1208(ra) # 10001de8 <<alloc::sync::Arc<T,A> as core::ops::deref::Deref>::deref>
10001938:	c82a                	sw	a0,16(sp)
            .send(index, Duration::infinite())
1000193a:	fffff097          	auipc	ra,0xfffff
1000193e:	c4a080e7          	jalr	-950(ra) # 10000584 <freertos_rust::units::DurationImpl<T>::infinite>
10001942:	862a                	mv	a2,a0
10001944:	4542                	lw	a0,16(sp)
        queue
10001946:	55a2                	lw	a1,40(sp)
10001948:	fffff097          	auipc	ra,0xfffff
1000194c:	3e6080e7          	jalr	998(ra) # 10000d2e <freertos_rust::queue::Queue<T>::send>
10001950:	1000a637          	lui	a2,0x1000a
10001954:	61460613          	addi	a2,a2,1556 # 1000a614 <.Lanon.5aa607b1a4524116abbe1a0be531829d.3>
10001958:	1000a737          	lui	a4,0x1000a
1000195c:	63070713          	addi	a4,a4,1584 # 1000a630 <.Lanon.5aa607b1a4524116abbe1a0be531829d.5>
10001960:	46bd                	li	a3,15
10001962:	fffff097          	auipc	ra,0xfffff
10001966:	b6a080e7          	jalr	-1174(ra) # 100004cc <core::result::Result<T,E>::expect>
1000196a:	a009                	j	1000196c <shift_test::send_task+0xf4>
    for index in 0..10 {
1000196c:	b715                	j	10001890 <shift_test::send_task+0x18>
1000196e:	4529                	li	a0,10
            CurrentTask::delay(Duration::ms(10));
10001970:	00005097          	auipc	ra,0x5
10001974:	d9a080e7          	jalr	-614(ra) # 1000670a <freertos_rust::units::DurationImpl<T>::ms>
10001978:	fffff097          	auipc	ra,0xfffff
1000197c:	ef0080e7          	jalr	-272(ra) # 10000868 <freertos_rust::task::CurrentTask::delay>
10001980:	b7f5                	j	1000196c <shift_test::send_task+0xf4>

10001982 <shift_test::recv_task>:
fn recv_task(queue: Arc<Queue<i32>>) {
10001982:	7159                	addi	sp,sp,-112
10001984:	d686                	sw	ra,108(sp)
10001986:	ce2a                	sw	a0,28(sp)
    loop {
10001988:	a009                	j	1000198a <shift_test::recv_task+0x8>
1000198a:	0868                	addi	a0,sp,28
        let index = queue
1000198c:	00000097          	auipc	ra,0x0
10001990:	45c080e7          	jalr	1116(ra) # 10001de8 <<alloc::sync::Arc<T,A> as core::ops::deref::Deref>::deref>
10001994:	c62a                	sw	a0,12(sp)
            .receive(Duration::infinite())
10001996:	fffff097          	auipc	ra,0xfffff
1000199a:	bee080e7          	jalr	-1042(ra) # 10000584 <freertos_rust::units::DurationImpl<T>::infinite>
1000199e:	45b2                	lw	a1,12(sp)
100019a0:	862a                	mv	a2,a0
100019a2:	1048                	addi	a0,sp,36
100019a4:	c82a                	sw	a0,16(sp)
        let index = queue
100019a6:	fffff097          	auipc	ra,0xfffff
100019aa:	3e6080e7          	jalr	998(ra) # 10000d8c <freertos_rust::queue::Queue<T>::receive>
100019ae:	4542                	lw	a0,16(sp)
100019b0:	1000a5b7          	lui	a1,0x1000a
100019b4:	34458593          	addi	a1,a1,836 # 1000a344 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x60>
100019b8:	1000a6b7          	lui	a3,0x1000a
100019bc:	64068693          	addi	a3,a3,1600 # 1000a640 <.Lanon.5aa607b1a4524116abbe1a0be531829d.7>
100019c0:	4641                	li	a2,16
100019c2:	fffff097          	auipc	ra,0xfffff
100019c6:	ac4080e7          	jalr	-1340(ra) # 10000486 <core::result::Result<T,E>::expect>
100019ca:	d02a                	sw	a0,32(sp)
100019cc:	10c8                	addi	a0,sp,100
100019ce:	100c                	addi	a1,sp,32
        println(&format!("Received: {}", index));
100019d0:	fffff097          	auipc	ra,0xfffff
100019d4:	bfa080e7          	jalr	-1030(ra) # 100005ca <core::fmt::rt::Argument::new_display>
100019d8:	5526                	lw	a0,104(sp)
100019da:	d0aa                	sw	a0,96(sp)
100019dc:	5516                	lw	a0,100(sp)
100019de:	ceaa                	sw	a0,92(sp)
100019e0:	1000a5b7          	lui	a1,0x1000a
100019e4:	65c58593          	addi	a1,a1,1628 # 1000a65c <.Lanon.5aa607b1a4524116abbe1a0be531829d.9>
100019e8:	00c8                	addi	a0,sp,68
100019ea:	ca2a                	sw	a0,20(sp)
100019ec:	08f0                	addi	a2,sp,92
100019ee:	00005097          	auipc	ra,0x5
100019f2:	fc2080e7          	jalr	-62(ra) # 100069b0 <core::fmt::Arguments::new_v1>
100019f6:	45d2                	lw	a1,20(sp)
100019f8:	1828                	addi	a0,sp,56
100019fa:	00000097          	auipc	ra,0x0
100019fe:	ca8080e7          	jalr	-856(ra) # 100016a2 <alloc::fmt::format>
10001a02:	4506                	lw	a0,64(sp)
10001a04:	da2a                	sw	a0,52(sp)
10001a06:	5572                	lw	a0,60(sp)
10001a08:	d82a                	sw	a0,48(sp)
10001a0a:	5562                	lw	a0,56(sp)
10001a0c:	d62a                	sw	a0,44(sp)
10001a0e:	1068                	addi	a0,sp,44
10001a10:	cc2a                	sw	a0,24(sp)
10001a12:	00000097          	auipc	ra,0x0
10001a16:	30a080e7          	jalr	778(ra) # 10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>
10001a1a:	00000097          	auipc	ra,0x0
10001a1e:	e20080e7          	jalr	-480(ra) # 1000183a <shift_test::println>
10001a22:	4562                	lw	a0,24(sp)
10001a24:	00005097          	auipc	ra,0x5
10001a28:	036080e7          	jalr	54(ra) # 10006a5a <core::ptr::drop_in_place<alloc::string::String>>
        if index == 9 {
10001a2c:	5502                	lw	a0,32(sp)
10001a2e:	45a5                	li	a1,9
10001a30:	f4b51de3          	bne	a0,a1,1000198a <shift_test::recv_task+0x8>
10001a34:	a009                	j	10001a36 <shift_test::recv_task+0xb4>
            println("Done receiving!");
10001a36:	1000a537          	lui	a0,0x1000a
10001a3a:	66450513          	addi	a0,a0,1636 # 1000a664 <.Lanon.5aa607b1a4524116abbe1a0be531829d.10>
10001a3e:	45bd                	li	a1,15
10001a40:	00000097          	auipc	ra,0x0
10001a44:	dfa080e7          	jalr	-518(ra) # 1000183a <shift_test::println>
10001a48:	0868                	addi	a0,sp,28
}
10001a4a:	fffff097          	auipc	ra,0xfffff
10001a4e:	8ee080e7          	jalr	-1810(ra) # 10000338 <core::ptr::drop_in_place<alloc::sync::Arc<freertos_rust::queue::Queue<i32>>>>
10001a52:	50b6                	lw	ra,108(sp)
10001a54:	6165                	addi	sp,sp,112
10001a56:	8082                	ret

10001a58 <__rust_alloc>:
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
10001a58:	1141                	addi	sp,sp,-16
10001a5a:	c606                	sw	ra,12(sp)
10001a5c:	c22a                	sw	a0,4(sp)
10001a5e:	c42e                	sw	a1,8(sp)
10001a60:	fffff097          	auipc	ra,0xfffff
10001a64:	c8a080e7          	jalr	-886(ra) # 100006ea <core::alloc::layout::Layout::from_size_align_unchecked>
10001a68:	c02a                	sw	a0,0(sp)
10001a6a:	862e                	mv	a2,a1
10001a6c:	4582                	lw	a1,0(sp)
10001a6e:	1000a537          	lui	a0,0x1000a
10001a72:	67350513          	addi	a0,a0,1651 # 1000a673 <.Lanon.5aa607b1a4524116abbe1a0be531829d.11>
10001a76:	00005097          	auipc	ra,0x5
10001a7a:	1d0080e7          	jalr	464(ra) # 10006c46 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10001a7e:	40b2                	lw	ra,12(sp)
10001a80:	0141                	addi	sp,sp,16
10001a82:	8082                	ret

10001a84 <__rust_dealloc>:
10001a84:	1101                	addi	sp,sp,-32
10001a86:	ce06                	sw	ra,28(sp)
10001a88:	c232                	sw	a2,4(sp)
10001a8a:	862e                	mv	a2,a1
10001a8c:	4592                	lw	a1,4(sp)
10001a8e:	c432                	sw	a2,8(sp)
10001a90:	862a                	mv	a2,a0
10001a92:	4522                	lw	a0,8(sp)
10001a94:	c632                	sw	a2,12(sp)
10001a96:	c832                	sw	a2,16(sp)
10001a98:	ca2a                	sw	a0,20(sp)
10001a9a:	cc2e                	sw	a1,24(sp)
10001a9c:	fffff097          	auipc	ra,0xfffff
10001aa0:	c4e080e7          	jalr	-946(ra) # 100006ea <core::alloc::layout::Layout::from_size_align_unchecked>
10001aa4:	862a                	mv	a2,a0
10001aa6:	86ae                	mv	a3,a1
10001aa8:	45b2                	lw	a1,12(sp)
10001aaa:	1000a537          	lui	a0,0x1000a
10001aae:	67350513          	addi	a0,a0,1651 # 1000a673 <.Lanon.5aa607b1a4524116abbe1a0be531829d.11>
10001ab2:	00005097          	auipc	ra,0x5
10001ab6:	1b8080e7          	jalr	440(ra) # 10006c6a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10001aba:	40f2                	lw	ra,28(sp)
10001abc:	6105                	addi	sp,sp,32
10001abe:	8082                	ret

10001ac0 <__rust_realloc>:
10001ac0:	7179                	addi	sp,sp,-48
10001ac2:	d606                	sw	ra,44(sp)
10001ac4:	ca36                	sw	a3,20(sp)
10001ac6:	c632                	sw	a2,12(sp)
10001ac8:	862e                	mv	a2,a1
10001aca:	45b2                	lw	a1,12(sp)
10001acc:	c832                	sw	a2,16(sp)
10001ace:	862a                	mv	a2,a0
10001ad0:	4542                	lw	a0,16(sp)
10001ad2:	cc32                	sw	a2,24(sp)
10001ad4:	ce32                	sw	a2,28(sp)
10001ad6:	d02a                	sw	a0,32(sp)
10001ad8:	d22e                	sw	a1,36(sp)
10001ada:	d436                	sw	a3,40(sp)
10001adc:	fffff097          	auipc	ra,0xfffff
10001ae0:	c0e080e7          	jalr	-1010(ra) # 100006ea <core::alloc::layout::Layout::from_size_align_unchecked>
10001ae4:	4752                	lw	a4,20(sp)
10001ae6:	862a                	mv	a2,a0
10001ae8:	86ae                	mv	a3,a1
10001aea:	45e2                	lw	a1,24(sp)
10001aec:	1000a537          	lui	a0,0x1000a
10001af0:	67350513          	addi	a0,a0,1651 # 1000a673 <.Lanon.5aa607b1a4524116abbe1a0be531829d.11>
10001af4:	fffff097          	auipc	ra,0xfffff
10001af8:	cba080e7          	jalr	-838(ra) # 100007ae <core::alloc::global::GlobalAlloc::realloc>
10001afc:	50b2                	lw	ra,44(sp)
10001afe:	6145                	addi	sp,sp,48
10001b00:	8082                	ret

10001b02 <__rust_alloc_zeroed>:
10001b02:	1141                	addi	sp,sp,-16
10001b04:	c606                	sw	ra,12(sp)
10001b06:	c22a                	sw	a0,4(sp)
10001b08:	c42e                	sw	a1,8(sp)
10001b0a:	fffff097          	auipc	ra,0xfffff
10001b0e:	be0080e7          	jalr	-1056(ra) # 100006ea <core::alloc::layout::Layout::from_size_align_unchecked>
10001b12:	c02a                	sw	a0,0(sp)
10001b14:	862e                	mv	a2,a1
10001b16:	4582                	lw	a1,0(sp)
10001b18:	1000a537          	lui	a0,0x1000a
10001b1c:	67350513          	addi	a0,a0,1651 # 1000a673 <.Lanon.5aa607b1a4524116abbe1a0be531829d.11>
10001b20:	fffff097          	auipc	ra,0xfffff
10001b24:	c2e080e7          	jalr	-978(ra) # 1000074e <core::alloc::global::GlobalAlloc::alloc_zeroed>
10001b28:	40b2                	lw	ra,12(sp)
10001b2a:	0141                	addi	sp,sp,16
10001b2c:	8082                	ret

10001b2e <main>:
#[entry]
10001b2e:	7131                	addi	sp,sp,-192
10001b30:	df06                	sw	ra,188(sp)
    println("QUEUE");
10001b32:	1000a537          	lui	a0,0x1000a
10001b36:	67350513          	addi	a0,a0,1651 # 1000a673 <.Lanon.5aa607b1a4524116abbe1a0be531829d.11>
10001b3a:	4595                	li	a1,5
10001b3c:	00000097          	auipc	ra,0x0
10001b40:	cfe080e7          	jalr	-770(ra) # 1000183a <shift_test::println>
10001b44:	1848                	addi	a0,sp,52
10001b46:	4585                	li	a1,1
    let queue = Arc::new(match Queue::<i32>::new(1) {
10001b48:	fffff097          	auipc	ra,0xfffff
10001b4c:	196080e7          	jalr	406(ra) # 10000cde <freertos_rust::queue::Queue<T>::new>
10001b50:	03414503          	lbu	a0,52(sp)
10001b54:	8905                	andi	a0,a0,1
10001b56:	ed6d                	bnez	a0,10001c50 <main+0x122>
10001b58:	a009                	j	10001b5a <main+0x2c>
        Ok(queue) => queue,
10001b5a:	5562                	lw	a0,56(sp)
10001b5c:	d92a                	sw	a0,176(sp)
    let queue = Arc::new(match Queue::<i32>::new(1) {
10001b5e:	00000097          	auipc	ra,0x0
10001b62:	1d2080e7          	jalr	466(ra) # 10001d30 <alloc::sync::Arc<T>::new>
10001b66:	d82a                	sw	a0,48(sp)
10001b68:	0128                	addi	a0,sp,136
10001b6a:	cc2a                	sw	a0,24(sp)
    Task::new()
10001b6c:	00005097          	auipc	ra,0x5
10001b70:	a2e080e7          	jalr	-1490(ra) # 1000659a <freertos_rust::task::Task::new>
10001b74:	4562                	lw	a0,24(sp)
10001b76:	1000a5b7          	lui	a1,0x1000a
10001b7a:	d4058593          	addi	a1,a1,-704 # 10009d40 <.Lanon.79b279551ed7c39f9806ea85466c934e.4+0x14>
10001b7e:	4611                	li	a2,4
10001b80:	ce32                	sw	a2,28(sp)
10001b82:	00005097          	auipc	ra,0x5
10001b86:	9dc080e7          	jalr	-1572(ra) # 1000655e <freertos_rust::task::TaskBuilder::name>
10001b8a:	c82a                	sw	a0,16(sp)
10001b8c:	1808                	addi	a0,sp,48
10001b8e:	d02a                	sw	a0,32(sp)
            let queue = queue.clone();
10001b90:	00000097          	auipc	ra,0x0
10001b94:	20c080e7          	jalr	524(ra) # 10001d9c <<alloc::sync::Arc<T,A> as core::clone::Clone>::clone>
10001b98:	45c2                	lw	a1,16(sp)
10001b9a:	862a                	mv	a2,a0
10001b9c:	db32                	sw	a2,180(sp)
10001b9e:	0108                	addi	a0,sp,128
10001ba0:	ca2a                	sw	a0,20(sp)
    Task::new()
10001ba2:	fffff097          	auipc	ra,0xfffff
10001ba6:	d22080e7          	jalr	-734(ra) # 100008c4 <freertos_rust::task::TaskBuilder::start>
10001baa:	4552                	lw	a0,20(sp)
10001bac:	1000a5b7          	lui	a1,0x1000a
10001bb0:	67858593          	addi	a1,a1,1656 # 1000a678 <.Lanon.5aa607b1a4524116abbe1a0be531829d.13>
10001bb4:	1000a6b7          	lui	a3,0x1000a
10001bb8:	69468693          	addi	a3,a3,1684 # 1000a694 <.Lanon.5aa607b1a4524116abbe1a0be531829d.14>
10001bbc:	4665                	li	a2,25
10001bbe:	fffff097          	auipc	ra,0xfffff
10001bc2:	954080e7          	jalr	-1708(ra) # 10000512 <core::result::Result<T,E>::expect>
10001bc6:	4562                	lw	a0,24(sp)
        .expect("Send task failed to start");
10001bc8:	ffffe097          	auipc	ra,0xffffe
10001bcc:	720080e7          	jalr	1824(ra) # 100002e8 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>
10001bd0:	1108                	addi	a0,sp,160
10001bd2:	d62a                	sw	a0,44(sp)
    Task::new()
10001bd4:	00005097          	auipc	ra,0x5
10001bd8:	9c6080e7          	jalr	-1594(ra) # 1000659a <freertos_rust::task::Task::new>
10001bdc:	4672                	lw	a2,28(sp)
10001bde:	5532                	lw	a0,44(sp)
10001be0:	1000a5b7          	lui	a1,0x1000a
10001be4:	d3c58593          	addi	a1,a1,-708 # 10009d3c <.Lanon.79b279551ed7c39f9806ea85466c934e.4+0x10>
10001be8:	00005097          	auipc	ra,0x5
10001bec:	976080e7          	jalr	-1674(ra) # 1000655e <freertos_rust::task::TaskBuilder::name>
10001bf0:	85aa                	mv	a1,a0
10001bf2:	5502                	lw	a0,32(sp)
10001bf4:	d22e                	sw	a1,36(sp)
            let queue = queue.clone();
10001bf6:	00000097          	auipc	ra,0x0
10001bfa:	1a6080e7          	jalr	422(ra) # 10001d9c <<alloc::sync::Arc<T,A> as core::clone::Clone>::clone>
10001bfe:	5592                	lw	a1,36(sp)
10001c00:	862a                	mv	a2,a0
10001c02:	dd32                	sw	a2,184(sp)
10001c04:	0928                	addi	a0,sp,152
10001c06:	d42a                	sw	a0,40(sp)
    Task::new()
10001c08:	fffff097          	auipc	ra,0xfffff
10001c0c:	c7e080e7          	jalr	-898(ra) # 10000886 <freertos_rust::task::TaskBuilder::start>
10001c10:	5522                	lw	a0,40(sp)
10001c12:	1000a5b7          	lui	a1,0x1000a
10001c16:	6a458593          	addi	a1,a1,1700 # 1000a6a4 <.Lanon.5aa607b1a4524116abbe1a0be531829d.16>
10001c1a:	1000a6b7          	lui	a3,0x1000a
10001c1e:	6c068693          	addi	a3,a3,1728 # 1000a6c0 <.Lanon.5aa607b1a4524116abbe1a0be531829d.17>
10001c22:	4671                	li	a2,28
10001c24:	fffff097          	auipc	ra,0xfffff
10001c28:	8ee080e7          	jalr	-1810(ra) # 10000512 <core::result::Result<T,E>::expect>
10001c2c:	5532                	lw	a0,44(sp)
        })
        .expect("Receive task failed to start");
10001c2e:	ffffe097          	auipc	ra,0xffffe
10001c32:	6ba080e7          	jalr	1722(ra) # 100002e8 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>

    println("Starting scheduler");
10001c36:	1000a537          	lui	a0,0x1000a
10001c3a:	6d050513          	addi	a0,a0,1744 # 1000a6d0 <.Lanon.5aa607b1a4524116abbe1a0be531829d.18>
10001c3e:	45c9                	li	a1,18
10001c40:	00000097          	auipc	ra,0x0
10001c44:	bfa080e7          	jalr	-1030(ra) # 1000183a <shift_test::println>
    FreeRtosUtils::start_scheduler();
10001c48:	00005097          	auipc	ra,0x5
10001c4c:	aa8080e7          	jalr	-1368(ra) # 100066f0 <freertos_rust::task::FreeRtosUtils::start_scheduler>
        Err(error) => {
10001c50:	03514503          	lbu	a0,53(sp)
10001c54:	02a10fa3          	sb	a0,63(sp)
10001c58:	18a8                	addi	a0,sp,120
10001c5a:	03f10593          	addi	a1,sp,63
            println(&format!("Failed to initialize a queue: {:?}", error));
10001c5e:	fffff097          	auipc	ra,0xfffff
10001c62:	98e080e7          	jalr	-1650(ra) # 100005ec <core::fmt::rt::Argument::new_debug>
10001c66:	5576                	lw	a0,124(sp)
10001c68:	daaa                	sw	a0,116(sp)
10001c6a:	5566                	lw	a0,120(sp)
10001c6c:	d8aa                	sw	a0,112(sp)
10001c6e:	1000a5b7          	lui	a1,0x1000a
10001c72:	70058593          	addi	a1,a1,1792 # 1000a700 <.Lanon.5aa607b1a4524116abbe1a0be531829d.20>
10001c76:	08a8                	addi	a0,sp,88
10001c78:	c42a                	sw	a0,8(sp)
10001c7a:	1890                	addi	a2,sp,112
10001c7c:	00005097          	auipc	ra,0x5
10001c80:	d34080e7          	jalr	-716(ra) # 100069b0 <core::fmt::Arguments::new_v1>
10001c84:	45a2                	lw	a1,8(sp)
10001c86:	00e8                	addi	a0,sp,76
10001c88:	00000097          	auipc	ra,0x0
10001c8c:	a1a080e7          	jalr	-1510(ra) # 100016a2 <alloc::fmt::format>
10001c90:	4556                	lw	a0,84(sp)
10001c92:	c4aa                	sw	a0,72(sp)
10001c94:	4546                	lw	a0,80(sp)
10001c96:	c2aa                	sw	a0,68(sp)
10001c98:	4536                	lw	a0,76(sp)
10001c9a:	c0aa                	sw	a0,64(sp)
10001c9c:	0088                	addi	a0,sp,64
10001c9e:	c62a                	sw	a0,12(sp)
10001ca0:	00000097          	auipc	ra,0x0
10001ca4:	07c080e7          	jalr	124(ra) # 10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>
10001ca8:	00000097          	auipc	ra,0x0
10001cac:	b92080e7          	jalr	-1134(ra) # 1000183a <shift_test::println>
10001cb0:	4532                	lw	a0,12(sp)
10001cb2:	00005097          	auipc	ra,0x5
10001cb6:	da8080e7          	jalr	-600(ra) # 10006a5a <core::ptr::drop_in_place<alloc::string::String>>
            panic!()
10001cba:	1000a537          	lui	a0,0x1000a
10001cbe:	70850513          	addi	a0,a0,1800 # 1000a708 <.Lanon.5aa607b1a4524116abbe1a0be531829d.21>
10001cc2:	00000097          	auipc	ra,0x0
10001cc6:	008080e7          	jalr	8(ra) # 10001cca <shift_test::__risc_v_rt__main::panic_cold_explicit>

10001cca <shift_test::__risc_v_rt__main::panic_cold_explicit>:
        // can be moved inside if possible.
        #[cold]
        #[track_caller]
        #[inline(never)]
        const fn panic_cold_explicit() -> ! {
            $crate::panicking::panic_explicit()
10001cca:	00006097          	auipc	ra,0x6
10001cce:	b64080e7          	jalr	-1180(ra) # 1000782e <core::panicking::panic_explicit>

10001cd2 <core::hint::unreachable_unchecked::precondition_check>:
10001cd2:	1000a537          	lui	a0,0x1000a
10001cd6:	71850513          	addi	a0,a0,1816 # 1000a718 <.Lanon.a07d676671c689ea862a967976a753c7.0>
10001cda:	0c700593          	li	a1,199
10001cde:	00006097          	auipc	ra,0x6
10001ce2:	b0e080e7          	jalr	-1266(ra) # 100077ec <core::panicking::panic_nounwind>

10001ce6 <alloc::string::String::as_str>:
    #[inline]
    #[must_use]
    #[stable(feature = "string_as_str", since = "1.7.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "string_as_str")]
    #[rustc_const_unstable(feature = "const_vec_string_slice", issue = "129041")]
    pub const fn as_str(&self) -> &str {
10001ce6:	7179                	addi	sp,sp,-48
10001ce8:	d606                	sw	ra,44(sp)
10001cea:	ca2a                	sw	a0,20(sp)
        // SAFETY: String contents are stipulated to be valid UTF-8, invalid contents are an error
        // at construction.
        unsafe { str::from_utf8_unchecked(self.vec.as_slice()) }
10001cec:	cc2a                	sw	a0,24(sp)
        self.non_null::<T>().as_ptr()
    }

    #[inline]
    const fn non_null<T>(&self) -> NonNull<T> {
        self.ptr.cast().as_non_null_ptr()
10001cee:	414c                	lw	a1,4(a0)
10001cf0:	c62e                	sw	a1,12(sp)
    #[rustc_as_ptr]
    #[inline]
    pub const fn as_ptr(&self) -> *const T {
        // We shadow the slice method of the same name to avoid going through
        // `deref`, which creates an intermediate reference.
        self.buf.ptr()
10001cf2:	ce2e                	sw	a1,28(sp)
        unsafe { slice::from_raw_parts(self.as_ptr(), self.len) }
10001cf4:	4508                	lw	a0,8(a0)
10001cf6:	c82a                	sw	a0,16(sp)
10001cf8:	d02a                	sw	a0,32(sp)
            if ::core::ub_checks::$kind() {
10001cfa:	a009                	j	10001cfc <alloc::string::String::as_str+0x16>
10001cfc:	46c2                	lw	a3,16(sp)
10001cfe:	4532                	lw	a0,12(sp)
10001d00:	4605                	li	a2,1
                precondition_check($($arg,)*);
10001d02:	85b2                	mv	a1,a2
10001d04:	fffff097          	auipc	ra,0xfffff
10001d08:	50e080e7          	jalr	1294(ra) # 10001212 <core::slice::raw::from_raw_parts::precondition_check>
            if ::core::ub_checks::$kind() {
10001d0c:	a009                	j	10001d0e <alloc::string::String::as_str+0x28>
10001d0e:	45c2                	lw	a1,16(sp)
10001d10:	4532                	lw	a0,12(sp)
    aggregate_raw_ptr(data_pointer, metadata)
10001d12:	d22a                	sw	a0,36(sp)
10001d14:	d42e                	sw	a1,40(sp)
    }
10001d16:	50b2                	lw	ra,44(sp)
10001d18:	6145                	addi	sp,sp,48
10001d1a:	8082                	ret

10001d1c <<alloc::string::String as core::ops::deref::Deref>::deref>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ops::Deref for String {
    type Target = str;

    #[inline]
    fn deref(&self) -> &str {
10001d1c:	1141                	addi	sp,sp,-16
10001d1e:	c606                	sw	ra,12(sp)
10001d20:	c42a                	sw	a0,8(sp)
        self.as_str()
10001d22:	00000097          	auipc	ra,0x0
10001d26:	fc4080e7          	jalr	-60(ra) # 10001ce6 <alloc::string::String::as_str>
    }
10001d2a:	40b2                	lw	ra,12(sp)
10001d2c:	0141                	addi	sp,sp,16
10001d2e:	8082                	ret

10001d30 <alloc::sync::Arc<T>::new>:
    pub fn new(data: T) -> Arc<T> {
10001d30:	7179                	addi	sp,sp,-48
10001d32:	d606                	sw	ra,44(sp)
10001d34:	c82a                	sw	a0,16(sp)
10001d36:	4585                	li	a1,1
            pub const fn new(v: $int_type) -> Self {
10001d38:	ca2e                	sw	a1,20(sp)
10001d3a:	cc2e                	sw	a1,24(sp)
                Self {v: UnsafeCell::new(v)}
10001d3c:	c62e                	sw	a1,12(sp)
        let x: Box<_> = Box::new(ArcInner {
10001d3e:	45b2                	lw	a1,12(sp)
10001d40:	c02e                	sw	a1,0(sp)
10001d42:	45b2                	lw	a1,12(sp)
10001d44:	c22e                	sw	a1,4(sp)
10001d46:	c42a                	sw	a0,8(sp)
10001d48:	4531                	li	a0,12
10001d4a:	4591                	li	a1,4
10001d4c:	fffff097          	auipc	ra,0xfffff
10001d50:	da0080e7          	jalr	-608(ra) # 10000aec <alloc::alloc::exchange_malloc>
10001d54:	ce2a                	sw	a0,28(sp)
10001d56:	45a2                	lw	a1,8(sp)
10001d58:	c50c                	sw	a1,8(a0)
10001d5a:	4592                	lw	a1,4(sp)
10001d5c:	c14c                	sw	a1,4(a0)
10001d5e:	4582                	lw	a1,0(sp)
10001d60:	c10c                	sw	a1,0(a0)
        unsafe { Self::from_inner(Box::leak(x).into()) }
10001d62:	d02a                	sw	a0,32(sp)
        // We carefully get the raw pointer out in a way that Miri's aliasing model understands what
        // is happening: using the primitive "deref" of `Box`. In case `A` is *not* `Global`, we
        // want *no* aliasing requirements here!
        // In case `A` *is* `Global`, this does not quite have the right behavior; `into_raw`
        // works around that.
        let ptr = &raw mut **b;
10001d64:	d22a                	sw	a0,36(sp)
        unsafe { NonNull { pointer: r as *mut T } }
10001d66:	d42a                	sw	a0,40(sp)
    }
10001d68:	50b2                	lw	ra,44(sp)
10001d6a:	6145                	addi	sp,sp,48
10001d6c:	8082                	ret

10001d6e <alloc::sync::Arc<T,A>::drop_slow>:
    unsafe fn drop_slow(&mut self) {
10001d6e:	1101                	addi	sp,sp,-32
10001d70:	ce06                	sw	ra,28(sp)
10001d72:	ca2a                	sw	a0,20(sp)
        let _weak = Weak { ptr: self.ptr, alloc: &self.alloc };
10001d74:	4110                	lw	a2,0(a0)
10001d76:	00450593          	addi	a1,a0,4
10001d7a:	c632                	sw	a2,12(sp)
10001d7c:	c82e                	sw	a1,16(sp)
        unsafe { ptr::drop_in_place(&mut (*self.ptr.as_ptr()).data) };
10001d7e:	4108                	lw	a0,0(a0)
10001d80:	cc2a                	sw	a0,24(sp)
10001d82:	0521                	addi	a0,a0,8
10001d84:	ffffe097          	auipc	ra,0xffffe
10001d88:	578080e7          	jalr	1400(ra) # 100002fc <core::ptr::drop_in_place<freertos_rust::queue::Queue<i32>>>
10001d8c:	0068                	addi	a0,sp,12
    }
10001d8e:	ffffe097          	auipc	ra,0xffffe
10001d92:	546080e7          	jalr	1350(ra) # 100002d4 <core::ptr::drop_in_place<alloc::sync::Weak<freertos_rust::queue::Queue<i32>,&alloc::alloc::Global>>>
10001d96:	40f2                	lw	ra,28(sp)
10001d98:	6105                	addi	sp,sp,32
10001d9a:	8082                	ret

10001d9c <<alloc::sync::Arc<T,A> as core::clone::Clone>::clone>:
    fn clone(&self) -> Arc<T, A> {
10001d9c:	7139                	addi	sp,sp,-64
10001d9e:	de06                	sw	ra,60(sp)
10001da0:	c42a                	sw	a0,8(sp)
10001da2:	c62a                	sw	a0,12(sp)
10001da4:	4585                	li	a1,1
            pub fn fetch_add(&self, val: $int_type, order: Ordering) -> $int_type {
10001da6:	ca2e                	sw	a1,20(sp)
10001da8:	4601                	li	a2,0
10001daa:	00c10da3          	sb	a2,27(sp)
unsafe fn atomic_add<T: Copy>(dst: *mut T, val: T, order: Ordering) -> T {
10001dae:	ce2e                	sw	a1,28(sp)
10001db0:	02c101a3          	sb	a2,35(sp)
        unsafe { &*self.as_ptr().cast_const() }
10001db4:	4108                	lw	a0,0(a0)
        let old_size = self.inner().strong.fetch_add(1, Relaxed);
10001db6:	d22a                	sw	a0,36(sp)
                unsafe { atomic_add(self.v.get(), val, order) }
10001db8:	d42a                	sw	a0,40(sp)
10001dba:	d62a                	sw	a0,44(sp)
            Relaxed => intrinsics::atomic_xadd_relaxed(dst, val),
10001dbc:	00b5252f          	amoadd.w	a0,a1,(a0)
10001dc0:	d82a                	sw	a0,48(sp)
10001dc2:	5542                	lw	a0,48(sp)
10001dc4:	da2a                	sw	a0,52(sp)
        if old_size > MAX_REFCOUNT {
10001dc6:	02054063          	bltz	a0,10001de6 <<alloc::sync::Arc<T,A> as core::clone::Clone>::clone+0x4a>
10001dca:	a009                	j	10001dcc <<alloc::sync::Arc<T,A> as core::clone::Clone>::clone+0x30>
10001dcc:	4522                	lw	a0,8(sp)
        unsafe { Self::from_inner_in(self.ptr, self.alloc.clone()) }
10001dce:	410c                	lw	a1,0(a0)
10001dd0:	c22e                	sw	a1,4(sp)
10001dd2:	dc2e                	sw	a1,56(sp)
10001dd4:	0511                	addi	a0,a0,4
10001dd6:	fffff097          	auipc	ra,0xfffff
10001dda:	cbc080e7          	jalr	-836(ra) # 10000a92 <<alloc::alloc::Global as core::clone::Clone>::clone>
10001dde:	4512                	lw	a0,4(sp)
    }
10001de0:	50f2                	lw	ra,60(sp)
10001de2:	6121                	addi	sp,sp,64
10001de4:	8082                	ret
	...

10001de8 <<alloc::sync::Arc<T,A> as core::ops::deref::Deref>::deref>:
    fn deref(&self) -> &T {
10001de8:	1141                	addi	sp,sp,-16
10001dea:	c62a                	sw	a0,12(sp)
10001dec:	4108                	lw	a0,0(a0)
        &self.inner().data
10001dee:	0521                	addi	a0,a0,8
    }
10001df0:	0141                	addi	sp,sp,16
10001df2:	8082                	ret

10001df4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001df4:	1141                	addi	sp,sp,-16
10001df6:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10001df8:	ed01                	bnez	a0,10001e10 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10001dfa:	a009                	j	10001dfc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001dfc:	1000a537          	lui	a0,0x1000a
10001e00:	7df50513          	addi	a0,a0,2015 # 1000a7df <.Lanon.52ee6a9a19b18d4bfa09b551b2bd3cad.0>
10001e04:	0d200593          	li	a1,210
10001e08:	00006097          	auipc	ra,0x6
10001e0c:	9e4080e7          	jalr	-1564(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10001e10:	0141                	addi	sp,sp,16
10001e12:	8082                	ret

10001e14 <<i32 as core::iter::range::Step>::forward_unchecked>:
        unsafe fn forward_unchecked(start: Self, n: usize) -> Self {
10001e14:	7179                	addi	sp,sp,-48
10001e16:	d606                	sw	ra,44(sp)
10001e18:	ca2a                	sw	a0,20(sp)
10001e1a:	cc2e                	sw	a1,24(sp)
            unsafe { start.checked_add_unsigned(n as $unsigned).unwrap_unchecked() }
10001e1c:	ce2e                	sw	a1,28(sp)
        #[rustc_const_stable(feature = "const_int_methods", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                      without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_add(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::add_with_overflow(self as $ActualT, rhs as $ActualT);
10001e1e:	00b506b3          	add	a3,a0,a1
10001e22:	c436                	sw	a3,8(sp)
10001e24:	00a6a633          	slt	a2,a3,a0
10001e28:	0005a593          	slti	a1,a1,0
10001e2c:	00c5c533          	xor	a0,a1,a2
10001e30:	d036                	sw	a3,32(sp)
                      without modifying the original"]
        #[inline]
        pub const fn overflowing_add_unsigned(self, rhs: $UnsignedT) -> (Self, bool) {
            let rhs = rhs as Self;
            let (res, overflowed) = self.overflowing_add(rhs);
            (res, overflowed ^ (rhs < 0))
10001e32:	02c103a3          	sb	a2,39(sp)
    if b {
10001e36:	00b51c63          	bne	a0,a1,10001e4e <<i32 as core::iter::range::Step>::forward_unchecked+0x3a>
10001e3a:	a009                	j	10001e3c <<i32 as core::iter::range::Step>::forward_unchecked+0x28>
10001e3c:	4522                	lw	a0,8(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10001e3e:	c82a                	sw	a0,16(sp)
10001e40:	4505                	li	a0,1
10001e42:	c62a                	sw	a0,12(sp)
            Some(val) => val,
10001e44:	4542                	lw	a0,16(sp)
10001e46:	d42a                	sw	a0,40(sp)
        }
10001e48:	50b2                	lw	ra,44(sp)
10001e4a:	6145                	addi	sp,sp,48
10001e4c:	8082                	ret
10001e4e:	1000a537          	lui	a0,0x1000a
10001e52:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10001e56:	b4c50513          	addi	a0,a0,-1204
10001e5a:	4148                	lw	a0,4(a0)
10001e5c:	c62e                	sw	a1,12(sp)
10001e5e:	c82a                	sw	a0,16(sp)
                precondition_check($($arg,)*);
10001e60:	00000097          	auipc	ra,0x0
10001e64:	e72080e7          	jalr	-398(ra) # 10001cd2 <core::hint::unreachable_unchecked::precondition_check>
	...

10001e6a <<freertos_rust::units::FreeRtosTimeUnitsShimmed as freertos_rust::units::FreeRtosTimeUnits>::get_max_wait>:
    fn get_max_wait() -> u32 {
10001e6a:	1141                	addi	sp,sp,-16
10001e6c:	c606                	sw	ra,12(sp)
        unsafe { freertos_rs_max_wait() }
10001e6e:	00004097          	auipc	ra,0x4
10001e72:	836080e7          	jalr	-1994(ra) # 100056a4 <freertos_rs_max_wait>
    }
10001e76:	40b2                	lw	ra,12(sp)
10001e78:	0141                	addi	sp,sp,16
10001e7a:	8082                	ret

10001e7c <__rust_alloc_error_handler>:
10001e7c:	00005317          	auipc	t1,0x5
10001e80:	09030067          	jr	144(t1) # 10006f0c <__rdl_oom>

10001e84 <pxPortInitialiseStack>:
 * [chip specific registers go here]
 * mstatus
 * pxCode
 */
pxPortInitialiseStack:
    addi a0, a0, -portWORD_SIZE         /* Space for critical nesting count. */
10001e84:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Critical nesting count starts at 0 for every task. */
10001e86:	00052023          	sw	zero,0(a0)

#ifdef __riscv_32e
    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x10-x15. */
#else
    addi a0, a0, -(22 * portWORD_SIZE)  /* Space for registers x10-x31. */
10001e8a:	fa850513          	addi	a0,a0,-88
#endif
    store_x a2, 0(a0)                   /* Task parameters (pvParameters parameter) goes into register x10/a0 on the stack. */
10001e8e:	c110                	sw	a2,0(a0)

    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x5-x9 + taskReturnAddress (register x1). */
10001e90:	1521                	addi	a0,a0,-24
    load_x t0, xTaskReturnAddress
10001e92:	0001d297          	auipc	t0,0x1d
10001e96:	f7a2a283          	lw	t0,-134(t0) # 1001ee0c <xTaskReturnAddress>
    store_x t0, 0(a0)                   /* Return address onto the stack. */
10001e9a:	00552023          	sw	t0,0(a0)

    addi t0, x0, portasmADDITIONAL_CONTEXT_SIZE /* The number of chip specific additional registers. */
10001e9e:	4281                	li	t0,0

10001ea0 <chip_specific_stack_frame>:
chip_specific_stack_frame:              /* First add any chip specific registers to the stack frame being created. */
    beq t0, x0, 1f                      /* No more chip specific registers to save. */
10001ea0:	00028763          	beqz	t0,10001eae <.L1^B1>
    addi a0, a0, -portWORD_SIZE         /* Make space for chip specific register. */
10001ea4:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Give the chip specific register an initial value of zero. */
10001ea6:	00052023          	sw	zero,0(a0)
    addi t0, t0, -1                     /* Decrement the count of chip specific registers remaining. */
10001eaa:	12fd                	addi	t0,t0,-1
    j chip_specific_stack_frame         /* Until no more chip specific registers. */
10001eac:	bfd5                	j	10001ea0 <chip_specific_stack_frame>

10001eae <.L1^B1>:
1:
    csrr t0, mstatus                    /* Obtain current mstatus value. */
10001eae:	300022f3          	csrr	t0,mstatus
    andi t0, t0, ~0x8                   /* Ensure interrupts are disabled when the stack is restored within an ISR.  Required when a task is created after the scheduler has been started, otherwise interrupts would be disabled anyway. */
10001eb2:	ff72f293          	andi	t0,t0,-9
    addi t1, x0, 0x188                  /* Generate the value 0x1880, which are the MPIE=1 and MPP=M_Mode in mstatus. */
10001eb6:	18800313          	li	t1,392
    slli t1, t1, 4
10001eba:	0312                	slli	t1,t1,0x4
    or t0, t0, t1                       /* Set MPIE and MPP bits in mstatus value. */
10001ebc:	0062e2b3          	or	t0,t0,t1
    and t0, t0, t1
    li t1, MSTATUS_FS_CLEAN
    or t0, t0, t1
#endif

    addi a0, a0, -portWORD_SIZE
10001ec0:	1571                	addi	a0,a0,-4
    store_x t0, 0(a0)                   /* mstatus onto the stack. */
10001ec2:	00552023          	sw	t0,0(a0)

    addi a0, a0, -portWORD_SIZE
10001ec6:	1571                	addi	a0,a0,-4
    store_x a1, 0(a0)                   /* mret value (pxCode parameter) onto the stack. */
10001ec8:	c10c                	sw	a1,0(a0)
    ret
10001eca:	8082                	ret

10001ecc <xPortStartFirstTask>:
/*-----------------------------------------------------------*/

xPortStartFirstTask:
    load_x  sp, pxCurrentTCB            /* Load pxCurrentTCB. */
10001ecc:	0000b117          	auipc	sp,0xb
10001ed0:	17812103          	lw	sp,376(sp) # 1000d044 <pxCurrentTCB>
    load_x  sp, 0( sp )                 /* Read sp from first TCB member. */
10001ed4:	4102                	lw	sp,0(sp)

    load_x  x1, 0( sp ) /* Note for starting the scheduler the exception return address is used as the function return address. */
10001ed6:	4082                	lw	ra,0(sp)

    load_x  x5, 1 * portWORD_SIZE( sp ) /* Initial mstatus into x5 (t0). */
10001ed8:	4292                	lw	t0,4(sp)
    addi    x5, x5, 0x08                /* Set MIE bit so the first task starts with interrupts enabled - required as returns with ret not eret. */
10001eda:	02a1                	addi	t0,t0,8
    csrw    mstatus, x5                 /* Interrupts enabled from here! */
10001edc:	30029073          	csrw	mstatus,t0

    portasmRESTORE_ADDITIONAL_REGISTERS /* Defined in freertos_risc_v_chip_specific_extensions.h to restore any registers unique to the RISC-V implementation. */

    load_x  x7,  5  * portWORD_SIZE( sp )   /* t2 */
10001ee0:	43d2                	lw	t2,20(sp)
    load_x  x8,  6  * portWORD_SIZE( sp )   /* s0/fp */
10001ee2:	4462                	lw	s0,24(sp)
    load_x  x9,  7  * portWORD_SIZE( sp )   /* s1 */
10001ee4:	44f2                	lw	s1,28(sp)
    load_x  x10, 8  * portWORD_SIZE( sp )   /* a0 */
10001ee6:	5502                	lw	a0,32(sp)
    load_x  x11, 9  * portWORD_SIZE( sp )   /* a1 */
10001ee8:	5592                	lw	a1,36(sp)
    load_x  x12, 10 * portWORD_SIZE( sp )   /* a2 */
10001eea:	5622                	lw	a2,40(sp)
    load_x  x13, 11 * portWORD_SIZE( sp )   /* a3 */
10001eec:	56b2                	lw	a3,44(sp)
    load_x  x14, 12 * portWORD_SIZE( sp )   /* a4 */
10001eee:	5742                	lw	a4,48(sp)
    load_x  x15, 13 * portWORD_SIZE( sp )   /* a5 */
10001ef0:	57d2                	lw	a5,52(sp)
#ifndef __riscv_32e
    load_x  x16, 14 * portWORD_SIZE( sp )   /* a6 */
10001ef2:	5862                	lw	a6,56(sp)
    load_x  x17, 15 * portWORD_SIZE( sp )   /* a7 */
10001ef4:	58f2                	lw	a7,60(sp)
    load_x  x18, 16 * portWORD_SIZE( sp )   /* s2 */
10001ef6:	4906                	lw	s2,64(sp)
    load_x  x19, 17 * portWORD_SIZE( sp )   /* s3 */
10001ef8:	4996                	lw	s3,68(sp)
    load_x  x20, 18 * portWORD_SIZE( sp )   /* s4 */
10001efa:	4a26                	lw	s4,72(sp)
    load_x  x21, 19 * portWORD_SIZE( sp )   /* s5 */
10001efc:	4ab6                	lw	s5,76(sp)
    load_x  x22, 20 * portWORD_SIZE( sp )   /* s6 */
10001efe:	4b46                	lw	s6,80(sp)
    load_x  x23, 21 * portWORD_SIZE( sp )   /* s7 */
10001f00:	4bd6                	lw	s7,84(sp)
    load_x  x24, 22 * portWORD_SIZE( sp )   /* s8 */
10001f02:	4c66                	lw	s8,88(sp)
    load_x  x25, 23 * portWORD_SIZE( sp )   /* s9 */
10001f04:	4cf6                	lw	s9,92(sp)
    load_x  x26, 24 * portWORD_SIZE( sp )   /* s10 */
10001f06:	5d06                	lw	s10,96(sp)
    load_x  x27, 25 * portWORD_SIZE( sp )   /* s11 */
10001f08:	5d96                	lw	s11,100(sp)
    load_x  x28, 26 * portWORD_SIZE( sp )   /* t3 */
10001f0a:	5e26                	lw	t3,104(sp)
    load_x  x29, 27 * portWORD_SIZE( sp )   /* t4 */
10001f0c:	5eb6                	lw	t4,108(sp)
    load_x  x30, 28 * portWORD_SIZE( sp )   /* t5 */
10001f0e:	5f46                	lw	t5,112(sp)
    load_x  x31, 29 * portWORD_SIZE( sp )   /* t6 */
10001f10:	5fd6                	lw	t6,116(sp)
#endif

    load_x  x5, portCRITICAL_NESTING_OFFSET * portWORD_SIZE( sp )    /* Obtain xCriticalNesting value for this task from task's stack. */
10001f12:	52e6                	lw	t0,120(sp)
    load_x  x6, pxCriticalNesting           /* Load the address of xCriticalNesting into x6. */
10001f14:	0000b317          	auipc	t1,0xb
10001f18:	11432303          	lw	t1,276(t1) # 1000d028 <pxCriticalNesting>
    store_x x5, 0( x6 )                     /* Restore the critical nesting value for this task. */
10001f1c:	00532023          	sw	t0,0(t1)

    load_x  x5, 3 * portWORD_SIZE( sp )     /* Initial x5 (t0) value. */
10001f20:	42b2                	lw	t0,12(sp)
    load_x  x6, 4 * portWORD_SIZE( sp )     /* Initial x6 (t1) value. */
10001f22:	4342                	lw	t1,16(sp)

    addi    sp, sp, portCONTEXT_SIZE
10001f24:	07c10113          	addi	sp,sp,124
    ret
10001f28:	8082                	ret

10001f2a <freertos_risc_v_application_exception_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_exception_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001f2a:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10001f2e:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10001f32:	300023f3          	csrr	t2,mstatus
    j .
10001f36:	a001                	j	10001f36 <freertos_risc_v_application_exception_handler+0xc>

10001f38 <freertos_risc_v_application_interrupt_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_interrupt_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001f38:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10001f3c:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10001f40:	300023f3          	csrr	t2,mstatus
    j .
10001f44:	a001                	j	10001f44 <freertos_risc_v_application_interrupt_handler+0xc>
	...

10002000 <freertos_risc_v_trap_handler>:
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_trap_handler
.align 8
freertos_risc_v_trap_handler:
    portcontextSAVE_CONTEXT_INTERNAL
10002000:	f8410113          	addi	sp,sp,-124
10002004:	c406                	sw	ra,8(sp)
10002006:	c616                	sw	t0,12(sp)
10002008:	c81a                	sw	t1,16(sp)
1000200a:	ca1e                	sw	t2,20(sp)
1000200c:	cc22                	sw	s0,24(sp)
1000200e:	ce26                	sw	s1,28(sp)
10002010:	d02a                	sw	a0,32(sp)
10002012:	d22e                	sw	a1,36(sp)
10002014:	d432                	sw	a2,40(sp)
10002016:	d636                	sw	a3,44(sp)
10002018:	d83a                	sw	a4,48(sp)
1000201a:	da3e                	sw	a5,52(sp)
1000201c:	dc42                	sw	a6,56(sp)
1000201e:	de46                	sw	a7,60(sp)
10002020:	c0ca                	sw	s2,64(sp)
10002022:	c2ce                	sw	s3,68(sp)
10002024:	c4d2                	sw	s4,72(sp)
10002026:	c6d6                	sw	s5,76(sp)
10002028:	c8da                	sw	s6,80(sp)
1000202a:	cade                	sw	s7,84(sp)
1000202c:	cce2                	sw	s8,88(sp)
1000202e:	cee6                	sw	s9,92(sp)
10002030:	d0ea                	sw	s10,96(sp)
10002032:	d2ee                	sw	s11,100(sp)
10002034:	d4f2                	sw	t3,104(sp)
10002036:	d6f6                	sw	t4,108(sp)
10002038:	d8fa                	sw	t5,112(sp)
1000203a:	dafe                	sw	t6,116(sp)
1000203c:	0000b297          	auipc	t0,0xb
10002040:	fe82a283          	lw	t0,-24(t0) # 1000d024 <xCriticalNesting>
10002044:	dc96                	sw	t0,120(sp)
10002046:	300022f3          	csrr	t0,mstatus
1000204a:	c216                	sw	t0,4(sp)
1000204c:	0000b297          	auipc	t0,0xb
10002050:	ff82a283          	lw	t0,-8(t0) # 1000d044 <pxCurrentTCB>
10002054:	0022a023          	sw	sp,0(t0)

    csrr a0, mcause
10002058:	34202573          	csrr	a0,mcause
    csrr a1, mepc
1000205c:	341025f3          	csrr	a1,mepc

    bge a0, x0, synchronous_exception
10002060:	00055863          	bgez	a0,10002070 <synchronous_exception>

10002064 <asynchronous_interrupt>:

asynchronous_interrupt:
    store_x a1, 0( sp )                 /* Asynchronous interrupt so save unmodified exception return address. */
10002064:	c02e                	sw	a1,0(sp)
    load_x sp, xISRStackTop             /* Switch to ISR stack. */
10002066:	00008117          	auipc	sp,0x8
1000206a:	85212103          	lw	sp,-1966(sp) # 100098b8 <xISRStackTop>
    j handle_interrupt
1000206e:	a801                	j	1000207e <handle_interrupt>

10002070 <synchronous_exception>:

synchronous_exception:
    addi a1, a1, 4                      /* Synchronous so update exception return address to the instruction after the instruction that generated the exeption. */
10002070:	0591                	addi	a1,a1,4
    store_x a1, 0( sp )                 /* Save updated exception return address. */
10002072:	c02e                	sw	a1,0(sp)
    load_x sp, xISRStackTop             /* Switch to ISR stack. */
10002074:	00008117          	auipc	sp,0x8
10002078:	84412103          	lw	sp,-1980(sp) # 100098b8 <xISRStackTop>
    j handle_exception
1000207c:	a891                	j	100020d0 <handle_exception>

1000207e <handle_interrupt>:

handle_interrupt:
#if( portasmHAS_MTIME != 0 )

    test_if_mtimer:                     /* If there is a CLINT then the mtimer is used to generate the tick interrupt. */
        addi t0, x0, 1
1000207e:	4285                	li	t0,1
        slli t0, t0, __riscv_xlen - 1   /* LSB is already set, shift into MSB.  Shift 31 on 32-bit or 63 on 64-bit cores. */
10002080:	02fe                	slli	t0,t0,0x1f
        addi t1, t0, 7                  /* 0x8000[]0007 == machine timer interrupt. */
10002082:	00728313          	addi	t1,t0,7
        bne a0, t1, application_interrupt_handler
10002086:	04651363          	bne	a0,t1,100020cc <application_interrupt_handler>

        portUPDATE_MTIMER_COMPARE_REGISTER
1000208a:	0001d517          	auipc	a0,0x1d
1000208e:	d7e52503          	lw	a0,-642(a0) # 1001ee08 <pullMachineTimerCompareRegister>
10002092:	0000b597          	auipc	a1,0xb
10002096:	f8e5a583          	lw	a1,-114(a1) # 1000d020 <pullNextTime>
1000209a:	577d                	li	a4,-1
1000209c:	4190                	lw	a2,0(a1)
1000209e:	41d4                	lw	a3,4(a1)
100020a0:	c118                	sw	a4,0(a0)
100020a2:	c154                	sw	a3,4(a0)
100020a4:	c110                	sw	a2,0(a0)
100020a6:	00008297          	auipc	t0,0x8
100020aa:	8162a283          	lw	t0,-2026(t0) # 100098bc <uxTimerIncrementsForOneTick>
100020ae:	00c28733          	add	a4,t0,a2
100020b2:	00c73333          	sltu	t1,a4,a2
100020b6:	006683b3          	add	t2,a3,t1
100020ba:	c198                	sw	a4,0(a1)
100020bc:	0075a223          	sw	t2,4(a1)
        call xTaskIncrementTick
100020c0:	395000ef          	jal	10002c54 <xTaskIncrementTick>
        beqz a0, processed_source       /* Don't switch context if incrementing tick didn't unblock a task. */
100020c4:	cd11                	beqz	a0,100020e0 <processed_source>
        call vTaskSwitchContext
100020c6:	66f000ef          	jal	10002f34 <vTaskSwitchContext>
        j processed_source
100020ca:	a819                	j	100020e0 <processed_source>

100020cc <application_interrupt_handler>:

#endif /* portasmHAS_MTIME */

application_interrupt_handler:
    call freertos_risc_v_application_interrupt_handler
100020cc:	35b5                	jal	10001f38 <freertos_risc_v_application_interrupt_handler>
    j processed_source
100020ce:	a809                	j	100020e0 <processed_source>

100020d0 <handle_exception>:

handle_exception:
    /* a0 contains mcause. */
    li t0, 11                                   /* 11 == environment call. */
100020d0:	42ad                	li	t0,11
    bne a0, t0, application_exception_handler   /* Not an M environment call, so some other exception. */
100020d2:	00551563          	bne	a0,t0,100020dc <application_exception_handler>
    call vTaskSwitchContext
100020d6:	65f000ef          	jal	10002f34 <vTaskSwitchContext>
    j processed_source
100020da:	a019                	j	100020e0 <processed_source>

100020dc <application_exception_handler>:

application_exception_handler:
    call freertos_risc_v_application_exception_handler
100020dc:	35b9                	jal	10001f2a <freertos_risc_v_application_exception_handler>
    j processed_source                  /* No other exceptions handled yet. */
100020de:	a009                	j	100020e0 <processed_source>

100020e0 <processed_source>:

processed_source:
    portcontextRESTORE_CONTEXT
100020e0:	0000b317          	auipc	t1,0xb
100020e4:	f6432303          	lw	t1,-156(t1) # 1000d044 <pxCurrentTCB>
100020e8:	00032103          	lw	sp,0(t1)
100020ec:	4282                	lw	t0,0(sp)
100020ee:	34129073          	csrw	mepc,t0
100020f2:	4292                	lw	t0,4(sp)
100020f4:	30029073          	csrw	mstatus,t0
100020f8:	52e6                	lw	t0,120(sp)
100020fa:	0000b317          	auipc	t1,0xb
100020fe:	f2e32303          	lw	t1,-210(t1) # 1000d028 <pxCriticalNesting>
10002102:	00532023          	sw	t0,0(t1)
10002106:	40a2                	lw	ra,8(sp)
10002108:	42b2                	lw	t0,12(sp)
1000210a:	4342                	lw	t1,16(sp)
1000210c:	43d2                	lw	t2,20(sp)
1000210e:	4462                	lw	s0,24(sp)
10002110:	44f2                	lw	s1,28(sp)
10002112:	5502                	lw	a0,32(sp)
10002114:	5592                	lw	a1,36(sp)
10002116:	5622                	lw	a2,40(sp)
10002118:	56b2                	lw	a3,44(sp)
1000211a:	5742                	lw	a4,48(sp)
1000211c:	57d2                	lw	a5,52(sp)
1000211e:	5862                	lw	a6,56(sp)
10002120:	58f2                	lw	a7,60(sp)
10002122:	4906                	lw	s2,64(sp)
10002124:	4996                	lw	s3,68(sp)
10002126:	4a26                	lw	s4,72(sp)
10002128:	4ab6                	lw	s5,76(sp)
1000212a:	4b46                	lw	s6,80(sp)
1000212c:	4bd6                	lw	s7,84(sp)
1000212e:	4c66                	lw	s8,88(sp)
10002130:	4cf6                	lw	s9,92(sp)
10002132:	5d06                	lw	s10,96(sp)
10002134:	5d96                	lw	s11,100(sp)
10002136:	5e26                	lw	t3,104(sp)
10002138:	5eb6                	lw	t4,108(sp)
1000213a:	5f46                	lw	t5,112(sp)
1000213c:	5fd6                	lw	t6,116(sp)
1000213e:	07c10113          	addi	sp,sp,124
10002142:	30200073          	mret
	...

100021ea <puts>:
//         *(volatile int *)STDOUT_REG = *(char *)(ptr++);
//     return len;
// }

ssize_t puts(char *char_ptr, size_t len)
{
100021ea:	7179                	addi	sp,sp,-48
100021ec:	d606                	sw	ra,44(sp)
100021ee:	d422                	sw	s0,40(sp)
100021f0:	1800                	addi	s0,sp,48
100021f2:	fca42e23          	sw	a0,-36(s0)
100021f6:	fcb42c23          	sw	a1,-40(s0)
    const char *end_ptr = char_ptr + len;
100021fa:	fdc42703          	lw	a4,-36(s0)
100021fe:	fd842783          	lw	a5,-40(s0)
10002202:	97ba                	add	a5,a5,a4
10002204:	fef42623          	sw	a5,-20(s0)

    while (char_ptr != end_ptr)
10002208:	a829                	j	10002222 <.L2>

1000220a <.L3>:
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
1000220a:	fdc42783          	lw	a5,-36(s0)
1000220e:	0007c703          	lbu	a4,0(a5)
10002212:	800007b7          	lui	a5,0x80000
10002216:	c398                	sw	a4,0(a5)
        char_ptr++;
10002218:	fdc42783          	lw	a5,-36(s0)
1000221c:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ffc0001>
1000221e:	fcf42e23          	sw	a5,-36(s0)

10002222 <.L2>:
    while (char_ptr != end_ptr)
10002222:	fdc42703          	lw	a4,-36(s0)
10002226:	fec42783          	lw	a5,-20(s0)
1000222a:	fef710e3          	bne	a4,a5,1000220a <.L3>
    }

    return len;
1000222e:	fd842783          	lw	a5,-40(s0)
}
10002232:	853e                	mv	a0,a5
10002234:	50b2                	lw	ra,44(sp)
10002236:	5422                	lw	s0,40(sp)
10002238:	6145                	addi	sp,sp,48
1000223a:	8082                	ret

1000223c <prvCreateTask>:
                                  const char * const pcName,
                                  const configSTACK_DEPTH_TYPE uxStackDepth,
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask )
    {
1000223c:	7139                	addi	sp,sp,-64
1000223e:	de06                	sw	ra,60(sp)
10002240:	dc22                	sw	s0,56(sp)
10002242:	0080                	addi	s0,sp,64
10002244:	fca42e23          	sw	a0,-36(s0)
10002248:	fcb42c23          	sw	a1,-40(s0)
1000224c:	fcc42a23          	sw	a2,-44(s0)
10002250:	fcd42823          	sw	a3,-48(s0)
10002254:	fce42623          	sw	a4,-52(s0)
10002258:	fcf42423          	sw	a5,-56(s0)

1000225c <.LBB2>:

            /* Allocate space for the stack used by the task being created. */
            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxStack = pvPortMallocStack( ( ( ( size_t ) uxStackDepth ) * sizeof( StackType_t ) ) );
1000225c:	fd442783          	lw	a5,-44(s0)
10002260:	078a                	slli	a5,a5,0x2
10002262:	853e                	mv	a0,a5
10002264:	742010ef          	jal	100039a6 <pvPortMalloc>
10002268:	fea42423          	sw	a0,-24(s0)

            if( pxStack != NULL )
1000226c:	fe842783          	lw	a5,-24(s0)
10002270:	cf85                	beqz	a5,100022a8 <.L2>
            {
                /* Allocate space for the TCB. */
                /* MISRA Ref 11.5.1 [Malloc memory assignment] */
                /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                /* coverity[misra_c_2012_rule_11_5_violation] */
                pxNewTCB = ( TCB_t * ) pvPortMalloc( sizeof( TCB_t ) );
10002272:	05c00513          	li	a0,92
10002276:	730010ef          	jal	100039a6 <pvPortMalloc>
1000227a:	fea42623          	sw	a0,-20(s0)

                if( pxNewTCB != NULL )
1000227e:	fec42783          	lw	a5,-20(s0)
10002282:	cf91                	beqz	a5,1000229e <.L3>
                {
                    ( void ) memset( ( void * ) pxNewTCB, 0x00, sizeof( TCB_t ) );
10002284:	05c00613          	li	a2,92
10002288:	4581                	li	a1,0
1000228a:	fec42503          	lw	a0,-20(s0)
1000228e:	5aa070ef          	jal	10009838 <memset>

                    /* Store the stack location in the TCB. */
                    pxNewTCB->pxStack = pxStack;
10002292:	fec42783          	lw	a5,-20(s0)
10002296:	fe842703          	lw	a4,-24(s0)
1000229a:	db98                	sw	a4,48(a5)
1000229c:	a801                	j	100022ac <.L4>

1000229e <.L3>:
                }
                else
                {
                    /* The stack cannot be used as the TCB was not created.  Free
                     * it again. */
                    vPortFreeStack( pxStack );
1000229e:	fe842503          	lw	a0,-24(s0)
100022a2:	0fb010ef          	jal	10003b9c <vPortFree>
100022a6:	a019                	j	100022ac <.L4>

100022a8 <.L2>:
                }
            }
            else
            {
                pxNewTCB = NULL;
100022a8:	fe042623          	sw	zero,-20(s0)

100022ac <.L4>:
            }
        }
        #endif /* portSTACK_GROWTH */

        if( pxNewTCB != NULL )
100022ac:	fec42783          	lw	a5,-20(s0)
100022b0:	c38d                	beqz	a5,100022d2 <.L5>
                 * task was created dynamically in case it is later deleted. */
                pxNewTCB->ucStaticallyAllocated = tskDYNAMICALLY_ALLOCATED_STACK_AND_TCB;
            }
            #endif /* tskSTATIC_AND_DYNAMIC_ALLOCATION_POSSIBLE */

            prvInitialiseNewTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask, pxNewTCB, NULL );
100022b2:	4881                	li	a7,0
100022b4:	fec42803          	lw	a6,-20(s0)
100022b8:	fc842783          	lw	a5,-56(s0)
100022bc:	fcc42703          	lw	a4,-52(s0)
100022c0:	fd042683          	lw	a3,-48(s0)
100022c4:	fd442603          	lw	a2,-44(s0)
100022c8:	fd842583          	lw	a1,-40(s0)
100022cc:	fdc42503          	lw	a0,-36(s0)
100022d0:	289d                	jal	10002346 <prvInitialiseNewTask>

100022d2 <.L5>:
        }

        return pxNewTCB;
100022d2:	fec42783          	lw	a5,-20(s0)
    }
100022d6:	853e                	mv	a0,a5
100022d8:	50f2                	lw	ra,60(sp)
100022da:	5462                	lw	s0,56(sp)
100022dc:	6121                	addi	sp,sp,64
100022de:	8082                	ret

100022e0 <xTaskCreate>:
                            const char * const pcName,
                            const configSTACK_DEPTH_TYPE uxStackDepth,
                            void * const pvParameters,
                            UBaseType_t uxPriority,
                            TaskHandle_t * const pxCreatedTask )
    {
100022e0:	7139                	addi	sp,sp,-64
100022e2:	de06                	sw	ra,60(sp)
100022e4:	dc22                	sw	s0,56(sp)
100022e6:	0080                	addi	s0,sp,64
100022e8:	fca42e23          	sw	a0,-36(s0)
100022ec:	fcb42c23          	sw	a1,-40(s0)
100022f0:	fcc42a23          	sw	a2,-44(s0)
100022f4:	fcd42823          	sw	a3,-48(s0)
100022f8:	fce42623          	sw	a4,-52(s0)
100022fc:	fcf42423          	sw	a5,-56(s0)
        TCB_t * pxNewTCB;
        BaseType_t xReturn;

        traceENTER_xTaskCreate( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );

        pxNewTCB = prvCreateTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );
10002300:	fc842783          	lw	a5,-56(s0)
10002304:	fcc42703          	lw	a4,-52(s0)
10002308:	fd042683          	lw	a3,-48(s0)
1000230c:	fd442603          	lw	a2,-44(s0)
10002310:	fd842583          	lw	a1,-40(s0)
10002314:	fdc42503          	lw	a0,-36(s0)
10002318:	3715                	jal	1000223c <prvCreateTask>
1000231a:	fea42423          	sw	a0,-24(s0)

        if( pxNewTCB != NULL )
1000231e:	fe842783          	lw	a5,-24(s0)
10002322:	cb81                	beqz	a5,10002332 <.L8>
                /* Set the task's affinity before scheduling it. */
                pxNewTCB->uxCoreAffinityMask = configTASK_DEFAULT_CORE_AFFINITY;
            }
            #endif

            prvAddNewTaskToReadyList( pxNewTCB );
10002324:	fe842503          	lw	a0,-24(s0)
10002328:	22a5                	jal	10002490 <prvAddNewTaskToReadyList>
            xReturn = pdPASS;
1000232a:	4785                	li	a5,1
1000232c:	fef42623          	sw	a5,-20(s0)
10002330:	a021                	j	10002338 <.L9>

10002332 <.L8>:
        }
        else
        {
            xReturn = errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
10002332:	57fd                	li	a5,-1
10002334:	fef42623          	sw	a5,-20(s0)

10002338 <.L9>:
        }

        traceRETURN_xTaskCreate( xReturn );

        return xReturn;
10002338:	fec42783          	lw	a5,-20(s0)
    }
1000233c:	853e                	mv	a0,a5
1000233e:	50f2                	lw	ra,60(sp)
10002340:	5462                	lw	s0,56(sp)
10002342:	6121                	addi	sp,sp,64
10002344:	8082                	ret

10002346 <prvInitialiseNewTask>:
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask,
                                  TCB_t * pxNewTCB,
                                  const MemoryRegion_t * const xRegions )
{
10002346:	7139                	addi	sp,sp,-64
10002348:	de06                	sw	ra,60(sp)
1000234a:	dc22                	sw	s0,56(sp)
1000234c:	0080                	addi	s0,sp,64
1000234e:	fca42e23          	sw	a0,-36(s0)
10002352:	fcb42c23          	sw	a1,-40(s0)
10002356:	fcc42a23          	sw	a2,-44(s0)
1000235a:	fcd42823          	sw	a3,-48(s0)
1000235e:	fce42623          	sw	a4,-52(s0)
10002362:	fcf42423          	sw	a5,-56(s0)
10002366:	fd042223          	sw	a6,-60(s0)
1000236a:	fd142023          	sw	a7,-64(s0)

    /* Avoid dependency on memset() if it is not required. */
    #if ( tskSET_NEW_STACKS_TO_KNOWN_VALUE == 1 )
    {
        /* Fill the stack with a known value to assist debugging. */
        ( void ) memset( pxNewTCB->pxStack, ( int ) tskSTACK_FILL_BYTE, ( size_t ) uxStackDepth * sizeof( StackType_t ) );
1000236e:	fc442783          	lw	a5,-60(s0)
10002372:	5b98                	lw	a4,48(a5)
10002374:	fd442783          	lw	a5,-44(s0)
10002378:	078a                	slli	a5,a5,0x2
1000237a:	863e                	mv	a2,a5
1000237c:	0a500593          	li	a1,165
10002380:	853a                	mv	a0,a4
10002382:	4b6070ef          	jal	10009838 <memset>
     * grows from high memory to low (as per the 80x86) or vice versa.
     * portSTACK_GROWTH is used to make the result positive or negative as required
     * by the port. */
    #if ( portSTACK_GROWTH < 0 )
    {
        pxTopOfStack = &( pxNewTCB->pxStack[ uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 ] );
10002386:	fc442783          	lw	a5,-60(s0)
1000238a:	5b98                	lw	a4,48(a5)
1000238c:	fd442683          	lw	a3,-44(s0)
10002390:	400007b7          	lui	a5,0x40000
10002394:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2ffbffff>
10002396:	97b6                	add	a5,a5,a3
10002398:	078a                	slli	a5,a5,0x2
1000239a:	97ba                	add	a5,a5,a4
1000239c:	fef42423          	sw	a5,-24(s0)
        pxTopOfStack = ( StackType_t * ) ( ( ( portPOINTER_SIZE_TYPE ) pxTopOfStack ) & ( ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK ) ) );
100023a0:	fe842783          	lw	a5,-24(s0)
100023a4:	9bc1                	andi	a5,a5,-16
100023a6:	fef42423          	sw	a5,-24(s0)
        pxNewTCB->pxEndOfStack = pxNewTCB->pxStack + ( uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 );
    }
    #endif /* portSTACK_GROWTH */

    /* Store the task name in the TCB. */
    if( pcName != NULL )
100023aa:	fd842783          	lw	a5,-40(s0)
100023ae:	cbb1                	beqz	a5,10002402 <.L12>
    {
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
100023b0:	fe042623          	sw	zero,-20(s0)
100023b4:	a825                	j	100023ec <.L13>

100023b6 <.L16>:
        {
            pxNewTCB->pcTaskName[ x ] = pcName[ x ];
100023b6:	fd842703          	lw	a4,-40(s0)
100023ba:	fec42783          	lw	a5,-20(s0)
100023be:	97ba                	add	a5,a5,a4
100023c0:	0007c703          	lbu	a4,0(a5)
100023c4:	fc442683          	lw	a3,-60(s0)
100023c8:	fec42783          	lw	a5,-20(s0)
100023cc:	97b6                	add	a5,a5,a3
100023ce:	02e78a23          	sb	a4,52(a5)

            /* Don't copy all configMAX_TASK_NAME_LEN if the string is shorter than
             * configMAX_TASK_NAME_LEN characters just in case the memory after the
             * string is not accessible (extremely unlikely). */
            if( pcName[ x ] == ( char ) 0x00 )
100023d2:	fd842703          	lw	a4,-40(s0)
100023d6:	fec42783          	lw	a5,-20(s0)
100023da:	97ba                	add	a5,a5,a4
100023dc:	0007c783          	lbu	a5,0(a5)
100023e0:	cf81                	beqz	a5,100023f8 <.L19>
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
100023e2:	fec42783          	lw	a5,-20(s0)
100023e6:	0785                	addi	a5,a5,1
100023e8:	fef42623          	sw	a5,-20(s0)

100023ec <.L13>:
100023ec:	fec42703          	lw	a4,-20(s0)
100023f0:	47bd                	li	a5,15
100023f2:	fce7f2e3          	bgeu	a5,a4,100023b6 <.L16>
100023f6:	a011                	j	100023fa <.L15>

100023f8 <.L19>:
            {
                break;
100023f8:	0001                	nop

100023fa <.L15>:
            }
        }

        /* Ensure the name string is terminated in the case that the string length
         * was greater or equal to configMAX_TASK_NAME_LEN. */
        pxNewTCB->pcTaskName[ configMAX_TASK_NAME_LEN - 1U ] = '\0';
100023fa:	fc442783          	lw	a5,-60(s0)
100023fe:	040781a3          	sb	zero,67(a5)

10002402 <.L12>:
    }

    /* This is used as an array index so must ensure it's not too large. */
    configASSERT( uxPriority < configMAX_PRIORITIES );

    if( uxPriority >= ( UBaseType_t ) configMAX_PRIORITIES )
10002402:	fcc42703          	lw	a4,-52(s0)
10002406:	4799                	li	a5,6
10002408:	00e7f563          	bgeu	a5,a4,10002412 <.L17>
    {
        uxPriority = ( UBaseType_t ) configMAX_PRIORITIES - ( UBaseType_t ) 1U;
1000240c:	4799                	li	a5,6
1000240e:	fcf42623          	sw	a5,-52(s0)

10002412 <.L17>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxNewTCB->uxPriority = uxPriority;
10002412:	fc442783          	lw	a5,-60(s0)
10002416:	fcc42703          	lw	a4,-52(s0)
1000241a:	d7d8                	sw	a4,44(a5)
    #if ( configUSE_MUTEXES == 1 )
    {
        pxNewTCB->uxBasePriority = uxPriority;
1000241c:	fc442783          	lw	a5,-60(s0)
10002420:	fcc42703          	lw	a4,-52(s0)
10002424:	c7f8                	sw	a4,76(a5)
    }
    #endif /* configUSE_MUTEXES */

    vListInitialiseItem( &( pxNewTCB->xStateListItem ) );
10002426:	fc442783          	lw	a5,-60(s0)
1000242a:	0791                	addi	a5,a5,4
1000242c:	853e                	mv	a0,a5
1000242e:	297010ef          	jal	10003ec4 <vListInitialiseItem>
    vListInitialiseItem( &( pxNewTCB->xEventListItem ) );
10002432:	fc442783          	lw	a5,-60(s0)
10002436:	07e1                	addi	a5,a5,24
10002438:	853e                	mv	a0,a5
1000243a:	28b010ef          	jal	10003ec4 <vListInitialiseItem>

    /* Set the pxNewTCB as a link back from the ListItem_t.  This is so we can get
     * back to  the containing TCB from a generic item in a list. */
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xStateListItem ), pxNewTCB );
1000243e:	fc442783          	lw	a5,-60(s0)
10002442:	fc442703          	lw	a4,-60(s0)
10002446:	cb98                	sw	a4,16(a5)

    /* Event lists are always in priority order. */
    listSET_LIST_ITEM_VALUE( &( pxNewTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) uxPriority );
10002448:	471d                	li	a4,7
1000244a:	fcc42783          	lw	a5,-52(s0)
1000244e:	8f1d                	sub	a4,a4,a5
10002450:	fc442783          	lw	a5,-60(s0)
10002454:	cf98                	sw	a4,24(a5)
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xEventListItem ), pxNewTCB );
10002456:	fc442783          	lw	a5,-60(s0)
1000245a:	fc442703          	lw	a4,-60(s0)
1000245e:	d3d8                	sw	a4,36(a5)
            }
            #endif /* portSTACK_GROWTH */
        }
        #else /* portHAS_STACK_OVERFLOW_CHECKING */
        {
            pxNewTCB->pxTopOfStack = pxPortInitialiseStack( pxTopOfStack, pxTaskCode, pvParameters );
10002460:	fd042603          	lw	a2,-48(s0)
10002464:	fdc42583          	lw	a1,-36(s0)
10002468:	fe842503          	lw	a0,-24(s0)
1000246c:	3c21                	jal	10001e84 <pxPortInitialiseStack>
1000246e:	872a                	mv	a4,a0
10002470:	fc442783          	lw	a5,-60(s0)
10002474:	c398                	sw	a4,0(a5)
            pxNewTCB->uxTaskAttributes |= taskATTRIBUTE_IS_IDLE;
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES > 1 ) */

    if( pxCreatedTask != NULL )
10002476:	fc842783          	lw	a5,-56(s0)
1000247a:	c791                	beqz	a5,10002486 <.L20>
    {
        /* Pass the handle out in an anonymous way.  The handle can be used to
         * change the created task's priority, delete the created task, etc.*/
        *pxCreatedTask = ( TaskHandle_t ) pxNewTCB;
1000247c:	fc842783          	lw	a5,-56(s0)
10002480:	fc442703          	lw	a4,-60(s0)
10002484:	c398                	sw	a4,0(a5)

10002486 <.L20>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10002486:	0001                	nop
10002488:	50f2                	lw	ra,60(sp)
1000248a:	5462                	lw	s0,56(sp)
1000248c:	6121                	addi	sp,sp,64
1000248e:	8082                	ret

10002490 <prvAddNewTaskToReadyList>:
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )

    static void prvAddNewTaskToReadyList( TCB_t * pxNewTCB )
    {
10002490:	7179                	addi	sp,sp,-48
10002492:	d606                	sw	ra,44(sp)
10002494:	d422                	sw	s0,40(sp)
10002496:	1800                	addi	s0,sp,48
10002498:	fca42e23          	sw	a0,-36(s0)
        /* Ensure interrupts don't access the task lists while the lists are being
         * updated. */
        taskENTER_CRITICAL();
1000249c:	30047073          	csrci	mstatus,8
100024a0:	1000d7b7          	lui	a5,0x1000d
100024a4:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100024a8:	00178713          	addi	a4,a5,1
100024ac:	1000d7b7          	lui	a5,0x1000d
100024b0:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
        {
            uxCurrentNumberOfTasks = ( UBaseType_t ) ( uxCurrentNumberOfTasks + 1U );
100024b4:	1000d7b7          	lui	a5,0x1000d
100024b8:	1447a783          	lw	a5,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
100024bc:	00178713          	addi	a4,a5,1
100024c0:	1000d7b7          	lui	a5,0x1000d
100024c4:	14e7a223          	sw	a4,324(a5) # 1000d144 <uxCurrentNumberOfTasks>

            if( pxCurrentTCB == NULL )
100024c8:	1000d7b7          	lui	a5,0x1000d
100024cc:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100024d0:	e38d                	bnez	a5,100024f2 <.L22>
            {
                /* There are no other tasks, or all the other tasks are in
                 * the suspended state - make this the current task. */
                pxCurrentTCB = pxNewTCB;
100024d2:	1000d7b7          	lui	a5,0x1000d
100024d6:	fdc42703          	lw	a4,-36(s0)
100024da:	04e7a223          	sw	a4,68(a5) # 1000d044 <pxCurrentTCB>

                if( uxCurrentNumberOfTasks == ( UBaseType_t ) 1 )
100024de:	1000d7b7          	lui	a5,0x1000d
100024e2:	1447a703          	lw	a4,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
100024e6:	4785                	li	a5,1
100024e8:	02f71a63          	bne	a4,a5,1000251c <.L23>
                {
                    /* This is the first task to be created so do the preliminary
                     * initialisation required.  We will not recover if this call
                     * fails, but we will report the failure. */
                    prvInitialiseTaskLists();
100024ec:	002010ef          	jal	100034ee <prvInitialiseTaskLists>
100024f0:	a035                	j	1000251c <.L23>

100024f2 <.L22>:
            else
            {
                /* If the scheduler is not already running, make this task the
                 * current task if it is the highest priority task to be created
                 * so far. */
                if( xSchedulerRunning == pdFALSE )
100024f2:	1000d7b7          	lui	a5,0x1000d
100024f6:	1507a783          	lw	a5,336(a5) # 1000d150 <xSchedulerRunning>
100024fa:	e38d                	bnez	a5,1000251c <.L23>
                {
                    if( pxCurrentTCB->uxPriority <= pxNewTCB->uxPriority )
100024fc:	1000d7b7          	lui	a5,0x1000d
10002500:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002504:	57d8                	lw	a4,44(a5)
10002506:	fdc42783          	lw	a5,-36(s0)
1000250a:	57dc                	lw	a5,44(a5)
1000250c:	00e7e863          	bltu	a5,a4,1000251c <.L23>
                    {
                        pxCurrentTCB = pxNewTCB;
10002510:	1000d7b7          	lui	a5,0x1000d
10002514:	fdc42703          	lw	a4,-36(s0)
10002518:	04e7a223          	sw	a4,68(a5) # 1000d044 <pxCurrentTCB>

1000251c <.L23>:
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }

            uxTaskNumber++;
1000251c:	1000d7b7          	lui	a5,0x1000d
10002520:	1607a783          	lw	a5,352(a5) # 1000d160 <uxTaskNumber>
10002524:	00178713          	addi	a4,a5,1
10002528:	1000d7b7          	lui	a5,0x1000d
1000252c:	16e7a023          	sw	a4,352(a5) # 1000d160 <uxTaskNumber>

            #if ( configUSE_TRACE_FACILITY == 1 )
            {
                /* Add a counter into the TCB for tracing only. */
                pxNewTCB->uxTCBNumber = uxTaskNumber;
10002530:	1000d7b7          	lui	a5,0x1000d
10002534:	1607a703          	lw	a4,352(a5) # 1000d160 <uxTaskNumber>
10002538:	fdc42783          	lw	a5,-36(s0)
1000253c:	c3f8                	sw	a4,68(a5)
            }
            #endif /* configUSE_TRACE_FACILITY */
            traceTASK_CREATE( pxNewTCB );

            prvAddTaskToReadyList( pxNewTCB );
1000253e:	fdc42783          	lw	a5,-36(s0)
10002542:	57dc                	lw	a5,44(a5)
10002544:	4705                	li	a4,1
10002546:	00f71733          	sll	a4,a4,a5
1000254a:	1000d7b7          	lui	a5,0x1000d
1000254e:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
10002552:	8f5d                	or	a4,a4,a5
10002554:	1000d7b7          	lui	a5,0x1000d
10002558:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

1000255c <.LBB3>:
1000255c:	fdc42783          	lw	a5,-36(s0)
10002560:	57d8                	lw	a4,44(a5)
10002562:	1000d7b7          	lui	a5,0x1000d
10002566:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
1000256a:	87ba                	mv	a5,a4
1000256c:	078a                	slli	a5,a5,0x2
1000256e:	97ba                	add	a5,a5,a4
10002570:	078a                	slli	a5,a5,0x2
10002572:	97b6                	add	a5,a5,a3
10002574:	43dc                	lw	a5,4(a5)
10002576:	fef42623          	sw	a5,-20(s0)
1000257a:	fdc42783          	lw	a5,-36(s0)
1000257e:	fec42703          	lw	a4,-20(s0)
10002582:	c798                	sw	a4,8(a5)
10002584:	fec42783          	lw	a5,-20(s0)
10002588:	4798                	lw	a4,8(a5)
1000258a:	fdc42783          	lw	a5,-36(s0)
1000258e:	c7d8                	sw	a4,12(a5)
10002590:	fec42783          	lw	a5,-20(s0)
10002594:	479c                	lw	a5,8(a5)
10002596:	fdc42703          	lw	a4,-36(s0)
1000259a:	0711                	addi	a4,a4,4
1000259c:	c3d8                	sw	a4,4(a5)
1000259e:	fdc42783          	lw	a5,-36(s0)
100025a2:	00478713          	addi	a4,a5,4
100025a6:	fec42783          	lw	a5,-20(s0)
100025aa:	c798                	sw	a4,8(a5)
100025ac:	fdc42783          	lw	a5,-36(s0)
100025b0:	57d8                	lw	a4,44(a5)
100025b2:	87ba                	mv	a5,a4
100025b4:	078a                	slli	a5,a5,0x2
100025b6:	97ba                	add	a5,a5,a4
100025b8:	078a                	slli	a5,a5,0x2
100025ba:	1000d737          	lui	a4,0x1000d
100025be:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
100025c2:	973e                	add	a4,a4,a5
100025c4:	fdc42783          	lw	a5,-36(s0)
100025c8:	cbd8                	sw	a4,20(a5)
100025ca:	fdc42783          	lw	a5,-36(s0)
100025ce:	57d8                	lw	a4,44(a5)
100025d0:	1000d7b7          	lui	a5,0x1000d
100025d4:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
100025d8:	87ba                	mv	a5,a4
100025da:	078a                	slli	a5,a5,0x2
100025dc:	97ba                	add	a5,a5,a4
100025de:	078a                	slli	a5,a5,0x2
100025e0:	97b6                	add	a5,a5,a3
100025e2:	439c                	lw	a5,0(a5)
100025e4:	fdc42703          	lw	a4,-36(s0)
100025e8:	5758                	lw	a4,44(a4)
100025ea:	00178693          	addi	a3,a5,1
100025ee:	1000d7b7          	lui	a5,0x1000d
100025f2:	04878613          	addi	a2,a5,72 # 1000d048 <pxReadyTasksLists>
100025f6:	87ba                	mv	a5,a4
100025f8:	078a                	slli	a5,a5,0x2
100025fa:	97ba                	add	a5,a5,a4
100025fc:	078a                	slli	a5,a5,0x2
100025fe:	97b2                	add	a5,a5,a2
10002600:	c394                	sw	a3,0(a5)

10002602 <.LBE3>:

            portSETUP_TCB( pxNewTCB );
        }
        taskEXIT_CRITICAL();
10002602:	1000d7b7          	lui	a5,0x1000d
10002606:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000260a:	fff78713          	addi	a4,a5,-1
1000260e:	1000d7b7          	lui	a5,0x1000d
10002612:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10002616:	1000d7b7          	lui	a5,0x1000d
1000261a:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000261e:	e399                	bnez	a5,10002624 <.L24>
10002620:	30046073          	csrsi	mstatus,8

10002624 <.L24>:

        if( xSchedulerRunning != pdFALSE )
10002624:	1000d7b7          	lui	a5,0x1000d
10002628:	1507a783          	lw	a5,336(a5) # 1000d150 <xSchedulerRunning>
1000262c:	cf89                	beqz	a5,10002646 <.L26>
        {
            /* If the created task is of a higher priority than the current task
             * then it should run now. */
            taskYIELD_ANY_CORE_IF_USING_PREEMPTION( pxNewTCB );
1000262e:	1000d7b7          	lui	a5,0x1000d
10002632:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002636:	57d8                	lw	a4,44(a5)
10002638:	fdc42783          	lw	a5,-36(s0)
1000263c:	57dc                	lw	a5,44(a5)
1000263e:	00f77463          	bgeu	a4,a5,10002646 <.L26>
10002642:	00000073          	ecall

10002646 <.L26>:
        }
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
10002646:	0001                	nop
10002648:	50b2                	lw	ra,44(sp)
1000264a:	5422                	lw	s0,40(sp)
1000264c:	6145                	addi	sp,sp,48
1000264e:	8082                	ret

10002650 <vTaskDelete>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    void vTaskDelete( TaskHandle_t xTaskToDelete )
    {
10002650:	7179                	addi	sp,sp,-48
10002652:	d606                	sw	ra,44(sp)
10002654:	d422                	sw	s0,40(sp)
10002656:	1800                	addi	s0,sp,48
10002658:	fca42e23          	sw	a0,-36(s0)
        TCB_t * pxTCB;
        BaseType_t xDeleteTCBInIdleTask = pdFALSE;
1000265c:	fe042623          	sw	zero,-20(s0)
        BaseType_t xTaskIsRunningOrYielding;

        traceENTER_vTaskDelete( xTaskToDelete );

        taskENTER_CRITICAL();
10002660:	30047073          	csrci	mstatus,8
10002664:	1000d7b7          	lui	a5,0x1000d
10002668:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000266c:	00178713          	addi	a4,a5,1
10002670:	1000d7b7          	lui	a5,0x1000d
10002674:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
        {
            /* If null is passed in here then it is the calling task that is
             * being deleted. */
            pxTCB = prvGetTCBFromHandle( xTaskToDelete );
10002678:	fdc42783          	lw	a5,-36(s0)
1000267c:	e791                	bnez	a5,10002688 <.L28>
1000267e:	1000d7b7          	lui	a5,0x1000d
10002682:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002686:	a019                	j	1000268c <.L29>

10002688 <.L28>:
10002688:	fdc42783          	lw	a5,-36(s0)

1000268c <.L29>:
1000268c:	fef42423          	sw	a5,-24(s0)
            configASSERT( pxTCB != NULL );

            /* Remove task from the ready/delayed list. */
            if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10002690:	fe842783          	lw	a5,-24(s0)
10002694:	0791                	addi	a5,a5,4
10002696:	853e                	mv	a0,a5
10002698:	15b010ef          	jal	10003ff2 <uxListRemove>
1000269c:	87aa                	mv	a5,a0
1000269e:	e3a1                	bnez	a5,100026de <.L30>
            {
                taskRESET_READY_PRIORITY( pxTCB->uxPriority );
100026a0:	fe842783          	lw	a5,-24(s0)
100026a4:	57d8                	lw	a4,44(a5)
100026a6:	1000d7b7          	lui	a5,0x1000d
100026aa:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
100026ae:	87ba                	mv	a5,a4
100026b0:	078a                	slli	a5,a5,0x2
100026b2:	97ba                	add	a5,a5,a4
100026b4:	078a                	slli	a5,a5,0x2
100026b6:	97b6                	add	a5,a5,a3
100026b8:	439c                	lw	a5,0(a5)
100026ba:	e395                	bnez	a5,100026de <.L30>
100026bc:	fe842783          	lw	a5,-24(s0)
100026c0:	57dc                	lw	a5,44(a5)
100026c2:	4705                	li	a4,1
100026c4:	00f717b3          	sll	a5,a4,a5
100026c8:	fff7c713          	not	a4,a5
100026cc:	1000d7b7          	lui	a5,0x1000d
100026d0:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
100026d4:	8f7d                	and	a4,a4,a5
100026d6:	1000d7b7          	lui	a5,0x1000d
100026da:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

100026de <.L30>:
            {
                mtCOVERAGE_TEST_MARKER();
            }

            /* Is the task waiting on an event also? */
            if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
100026de:	fe842783          	lw	a5,-24(s0)
100026e2:	579c                	lw	a5,40(a5)
100026e4:	c799                	beqz	a5,100026f2 <.L31>
            {
                ( void ) uxListRemove( &( pxTCB->xEventListItem ) );
100026e6:	fe842783          	lw	a5,-24(s0)
100026ea:	07e1                	addi	a5,a5,24
100026ec:	853e                	mv	a0,a5
100026ee:	105010ef          	jal	10003ff2 <uxListRemove>

100026f2 <.L31>:

            /* Increment the uxTaskNumber also so kernel aware debuggers can
             * detect that the task lists need re-generating.  This is done before
             * portPRE_TASK_DELETE_HOOK() as in the Windows port that macro will
             * not return. */
            uxTaskNumber++;
100026f2:	1000d7b7          	lui	a5,0x1000d
100026f6:	1607a783          	lw	a5,352(a5) # 1000d160 <uxTaskNumber>
100026fa:	00178713          	addi	a4,a5,1
100026fe:	1000d7b7          	lui	a5,0x1000d
10002702:	16e7a023          	sw	a4,352(a5) # 1000d160 <uxTaskNumber>

            /* Use temp variable as distinct sequence points for reading volatile
             * variables prior to a logical operator to ensure compliance with
             * MISRA C 2012 Rule 13.5. */
            xTaskIsRunningOrYielding = taskTASK_IS_RUNNING_OR_SCHEDULED_TO_YIELD( pxTCB );
10002706:	1000d7b7          	lui	a5,0x1000d
1000270a:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
1000270e:	fe842703          	lw	a4,-24(s0)
10002712:	00f71463          	bne	a4,a5,1000271a <.L32>
10002716:	4785                	li	a5,1
10002718:	a011                	j	1000271c <.L33>

1000271a <.L32>:
1000271a:	4781                	li	a5,0

1000271c <.L33>:
1000271c:	fef42223          	sw	a5,-28(s0)

            /* If the task is running (or yielding), we must add it to the
             * termination list so that an idle task can delete it when it is
             * no longer running. */
            if( ( xSchedulerRunning != pdFALSE ) && ( xTaskIsRunningOrYielding != pdFALSE ) )
10002720:	1000d7b7          	lui	a5,0x1000d
10002724:	1507a783          	lw	a5,336(a5) # 1000d150 <xSchedulerRunning>
10002728:	cf85                	beqz	a5,10002760 <.L34>
1000272a:	fe442783          	lw	a5,-28(s0)
1000272e:	cb8d                	beqz	a5,10002760 <.L34>
                 * deleted. This cannot complete when the task is still running
                 * on a core, as a context switch to another task is required.
                 * Place the task in the termination list. The idle task will check
                 * the termination list and free up any memory allocated by the
                 * scheduler for the TCB and stack of the deleted task. */
                vListInsertEnd( &xTasksWaitingTermination, &( pxTCB->xStateListItem ) );
10002730:	fe842783          	lw	a5,-24(s0)
10002734:	0791                	addi	a5,a5,4
10002736:	85be                	mv	a1,a5
10002738:	1000d7b7          	lui	a5,0x1000d
1000273c:	11878513          	addi	a0,a5,280 # 1000d118 <xTasksWaitingTermination>
10002740:	7a2010ef          	jal	10003ee2 <vListInsertEnd>

                /* Increment the ucTasksDeleted variable so the idle task knows
                 * there is a task that has been deleted and that it should therefore
                 * check the xTasksWaitingTermination list. */
                ++uxDeletedTasksWaitingCleanUp;
10002744:	1000d7b7          	lui	a5,0x1000d
10002748:	12c7a783          	lw	a5,300(a5) # 1000d12c <uxDeletedTasksWaitingCleanUp>
1000274c:	00178713          	addi	a4,a5,1
10002750:	1000d7b7          	lui	a5,0x1000d
10002754:	12e7a623          	sw	a4,300(a5) # 1000d12c <uxDeletedTasksWaitingCleanUp>
                /* Call the delete hook before portPRE_TASK_DELETE_HOOK() as
                 * portPRE_TASK_DELETE_HOOK() does not return in the Win32 port. */
                traceTASK_DELETE( pxTCB );

                /* Delete the task TCB in idle task. */
                xDeleteTCBInIdleTask = pdTRUE;
10002758:	4785                	li	a5,1
1000275a:	fef42623          	sw	a5,-20(s0)
1000275e:	a829                	j	10002778 <.L35>

10002760 <.L34>:
                }
                #endif /* #if ( configNUMBER_OF_CORES > 1 ) */
            }
            else
            {
                --uxCurrentNumberOfTasks;
10002760:	1000d7b7          	lui	a5,0x1000d
10002764:	1447a783          	lw	a5,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
10002768:	fff78713          	addi	a4,a5,-1
1000276c:	1000d7b7          	lui	a5,0x1000d
10002770:	14e7a223          	sw	a4,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
                traceTASK_DELETE( pxTCB );

                /* Reset the next expected unblock time in case it referred to
                 * the task that has just been deleted. */
                prvResetNextTaskUnblockTime();
10002774:	6e9000ef          	jal	1000365c <prvResetNextTaskUnblockTime>

10002778 <.L35>:
            }
        }
        taskEXIT_CRITICAL();
10002778:	1000d7b7          	lui	a5,0x1000d
1000277c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10002780:	fff78713          	addi	a4,a5,-1
10002784:	1000d7b7          	lui	a5,0x1000d
10002788:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
1000278c:	1000d7b7          	lui	a5,0x1000d
10002790:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10002794:	e399                	bnez	a5,1000279a <.L36>
10002796:	30046073          	csrsi	mstatus,8

1000279a <.L36>:

        /* If the task is not deleting itself, call prvDeleteTCB from outside of
         * critical section. If a task deletes itself, prvDeleteTCB is called
         * from prvCheckTasksWaitingTermination which is called from Idle task. */
        if( xDeleteTCBInIdleTask != pdTRUE )
1000279a:	fec42703          	lw	a4,-20(s0)
1000279e:	4785                	li	a5,1
100027a0:	00f70663          	beq	a4,a5,100027ac <.L37>
        {
            prvDeleteTCB( pxTCB );
100027a4:	fe842503          	lw	a0,-24(s0)
100027a8:	68f000ef          	jal	10003636 <prvDeleteTCB>

100027ac <.L37>:

        /* Force a reschedule if it is the currently running task that has just
         * been deleted. */
        #if ( configNUMBER_OF_CORES == 1 )
        {
            if( xSchedulerRunning != pdFALSE )
100027ac:	1000d7b7          	lui	a5,0x1000d
100027b0:	1507a783          	lw	a5,336(a5) # 1000d150 <xSchedulerRunning>
100027b4:	cb99                	beqz	a5,100027ca <.L39>
            {
                if( pxTCB == pxCurrentTCB )
100027b6:	1000d7b7          	lui	a5,0x1000d
100027ba:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100027be:	fe842703          	lw	a4,-24(s0)
100027c2:	00f71463          	bne	a4,a5,100027ca <.L39>
                {
                    configASSERT( uxSchedulerSuspended == 0 );
                    taskYIELD_WITHIN_API();
100027c6:	00000073          	ecall

100027ca <.L39>:
            }
        }
        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

        traceRETURN_vTaskDelete();
    }
100027ca:	0001                	nop
100027cc:	50b2                	lw	ra,44(sp)
100027ce:	5422                	lw	s0,40(sp)
100027d0:	6145                	addi	sp,sp,48
100027d2:	8082                	ret

100027d4 <vTaskDelay>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelay == 1 )

    void vTaskDelay( const TickType_t xTicksToDelay )
    {
100027d4:	7179                	addi	sp,sp,-48
100027d6:	d606                	sw	ra,44(sp)
100027d8:	d422                	sw	s0,40(sp)
100027da:	1800                	addi	s0,sp,48
100027dc:	fca42e23          	sw	a0,-36(s0)
        BaseType_t xAlreadyYielded = pdFALSE;
100027e0:	fe042623          	sw	zero,-20(s0)

        traceENTER_vTaskDelay( xTicksToDelay );

        /* A delay time of zero just forces a reschedule. */
        if( xTicksToDelay > ( TickType_t ) 0U )
100027e4:	fdc42783          	lw	a5,-36(s0)
100027e8:	cb91                	beqz	a5,100027fc <.L48>
        {
            vTaskSuspendAll();
100027ea:	229d                	jal	10002950 <vTaskSuspendAll>
                 * list or removed from the blocked list until the scheduler
                 * is resumed.
                 *
                 * This task cannot be in an event list as it is the currently
                 * executing task. */
                prvAddCurrentTaskToDelayedList( xTicksToDelay, pdFALSE );
100027ec:	4581                	li	a1,0
100027ee:	fdc42503          	lw	a0,-36(s0)
100027f2:	03a010ef          	jal	1000382c <prvAddCurrentTaskToDelayedList>
            }
            xAlreadyYielded = xTaskResumeAll();
100027f6:	2241                	jal	10002976 <xTaskResumeAll>
100027f8:	fea42623          	sw	a0,-20(s0)

100027fc <.L48>:
            mtCOVERAGE_TEST_MARKER();
        }

        /* Force a reschedule if xTaskResumeAll has not already done so, we may
         * have put ourselves to sleep. */
        if( xAlreadyYielded == pdFALSE )
100027fc:	fec42783          	lw	a5,-20(s0)
10002800:	e399                	bnez	a5,10002806 <.L50>
        {
            taskYIELD_WITHIN_API();
10002802:	00000073          	ecall

10002806 <.L50>:
        {
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_vTaskDelay();
    }
10002806:	0001                	nop
10002808:	50b2                	lw	ra,44(sp)
1000280a:	5422                	lw	s0,40(sp)
1000280c:	6145                	addi	sp,sp,48
1000280e:	8082                	ret

10002810 <prvCreateIdleTasks>:

#endif /* ( ( INCLUDE_xTaskResumeFromISR == 1 ) && ( INCLUDE_vTaskSuspend == 1 ) ) */
/*-----------------------------------------------------------*/

static BaseType_t prvCreateIdleTasks( void )
{
10002810:	7179                	addi	sp,sp,-48
10002812:	d606                	sw	ra,44(sp)
10002814:	d422                	sw	s0,40(sp)
10002816:	1800                	addi	s0,sp,48
    BaseType_t xReturn = pdPASS;
10002818:	4785                	li	a5,1
1000281a:	fef42623          	sw	a5,-20(s0)
    BaseType_t xCoreID;
    char cIdleName[ configMAX_TASK_NAME_LEN ] = { 0 };
1000281e:	fc042823          	sw	zero,-48(s0)
10002822:	fc042a23          	sw	zero,-44(s0)
10002826:	fc042c23          	sw	zero,-40(s0)
1000282a:	fc042e23          	sw	zero,-36(s0)
    TaskFunction_t pxIdleTaskFunction = NULL;
1000282e:	fe042023          	sw	zero,-32(s0)
    UBaseType_t xIdleTaskNameIndex;

    /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
    /* coverity[misra_c_2012_rule_14_3_violation] */
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002832:	fe042223          	sw	zero,-28(s0)
10002836:	a825                	j	1000286e <.L130>

10002838 <.L133>:
    {
        /* MISRA Ref 18.1.1 [Configuration dependent bounds checking] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-181. */
        /* coverity[misra_c_2012_rule_18_1_violation] */
        cIdleName[ xIdleTaskNameIndex ] = configIDLE_TASK_NAME[ xIdleTaskNameIndex ];
10002838:	1000b7b7          	lui	a5,0x1000b
1000283c:	8b478713          	addi	a4,a5,-1868 # 1000a8b4 <.LC0>
10002840:	fe442783          	lw	a5,-28(s0)
10002844:	97ba                	add	a5,a5,a4
10002846:	0007c703          	lbu	a4,0(a5)
1000284a:	fe442783          	lw	a5,-28(s0)
1000284e:	17c1                	addi	a5,a5,-16
10002850:	97a2                	add	a5,a5,s0
10002852:	fee78023          	sb	a4,-32(a5)

        if( cIdleName[ xIdleTaskNameIndex ] == ( char ) 0x00 )
10002856:	fe442783          	lw	a5,-28(s0)
1000285a:	17c1                	addi	a5,a5,-16
1000285c:	97a2                	add	a5,a5,s0
1000285e:	fe07c783          	lbu	a5,-32(a5)
10002862:	cf81                	beqz	a5,1000287a <.L139>
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002864:	fe442783          	lw	a5,-28(s0)
10002868:	0785                	addi	a5,a5,1
1000286a:	fef42223          	sw	a5,-28(s0)

1000286e <.L130>:
1000286e:	fe442703          	lw	a4,-28(s0)
10002872:	47b9                	li	a5,14
10002874:	fce7f2e3          	bgeu	a5,a4,10002838 <.L133>
10002878:	a011                	j	1000287c <.L132>

1000287a <.L139>:
        {
            break;
1000287a:	0001                	nop

1000287c <.L132>:
            mtCOVERAGE_TEST_MARKER();
        }
    }

    /* Ensure null termination. */
    cIdleName[ xIdleTaskNameIndex ] = '\0';
1000287c:	fe442783          	lw	a5,-28(s0)
10002880:	17c1                	addi	a5,a5,-16
10002882:	97a2                	add	a5,a5,s0
10002884:	fe078023          	sb	zero,-32(a5)

    /* Add each idle task at the lowest priority. */
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002888:	fe042423          	sw	zero,-24(s0)
1000288c:	a0a9                	j	100028d6 <.L134>

1000288e <.L137>:
    {
        #if ( configNUMBER_OF_CORES == 1 )
        {
            pxIdleTaskFunction = &prvIdleTask;
1000288e:	100037b7          	lui	a5,0x10003
10002892:	4de78793          	addi	a5,a5,1246 # 100034de <prvIdleTask>
10002896:	fef42023          	sw	a5,-32(s0)
            }
        }
        #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
        {
            /* The Idle task is being created using dynamically allocated RAM. */
            xReturn = xTaskCreate( pxIdleTaskFunction,
1000289a:	fe842783          	lw	a5,-24(s0)
1000289e:	00279713          	slli	a4,a5,0x2
100028a2:	1000d7b7          	lui	a5,0x1000d
100028a6:	16878793          	addi	a5,a5,360 # 1000d168 <xIdleTaskHandles>
100028aa:	97ba                	add	a5,a5,a4
100028ac:	fd040593          	addi	a1,s0,-48
100028b0:	4701                	li	a4,0
100028b2:	4681                	li	a3,0
100028b4:	20000613          	li	a2,512
100028b8:	fe042503          	lw	a0,-32(s0)
100028bc:	3415                	jal	100022e0 <xTaskCreate>
100028be:	fea42623          	sw	a0,-20(s0)
                                   &xIdleTaskHandles[ xCoreID ] );
        }
        #endif /* configSUPPORT_STATIC_ALLOCATION */

        /* Break the loop if any of the idle task is failed to be created. */
        if( xReturn != pdPASS )
100028c2:	fec42703          	lw	a4,-20(s0)
100028c6:	4785                	li	a5,1
100028c8:	00f71c63          	bne	a4,a5,100028e0 <.L140>
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
100028cc:	fe842783          	lw	a5,-24(s0)
100028d0:	0785                	addi	a5,a5,1
100028d2:	fef42423          	sw	a5,-24(s0)

100028d6 <.L134>:
100028d6:	fe842783          	lw	a5,-24(s0)
100028da:	faf05ae3          	blez	a5,1000288e <.L137>
100028de:	a011                	j	100028e2 <.L136>

100028e0 <.L140>:
        {
            break;
100028e0:	0001                	nop

100028e2 <.L136>:
            }
            #endif
        }
    }

    return xReturn;
100028e2:	fec42783          	lw	a5,-20(s0)
}
100028e6:	853e                	mv	a0,a5
100028e8:	50b2                	lw	ra,44(sp)
100028ea:	5422                	lw	s0,40(sp)
100028ec:	6145                	addi	sp,sp,48
100028ee:	8082                	ret

100028f0 <vTaskStartScheduler>:

/*-----------------------------------------------------------*/

void vTaskStartScheduler( void )
{
100028f0:	1101                	addi	sp,sp,-32
100028f2:	ce06                	sw	ra,28(sp)
100028f4:	cc22                	sw	s0,24(sp)
100028f6:	1000                	addi	s0,sp,32
         * the number of bits as confNUMBER_OF_CORES. */
        configASSERT( ( sizeof( UBaseType_t ) * taskBITS_PER_BYTE ) >= configNUMBER_OF_CORES );
    }
    #endif /* #if ( configUSE_CORE_AFFINITY == 1 ) && ( configNUMBER_OF_CORES > 1 ) */

    xReturn = prvCreateIdleTasks();
100028f8:	3f21                	jal	10002810 <prvCreateIdleTasks>
100028fa:	fea42623          	sw	a0,-20(s0)

    #if ( configUSE_TIMERS == 1 )
    {
        if( xReturn == pdPASS )
100028fe:	fec42703          	lw	a4,-20(s0)
10002902:	4785                	li	a5,1
10002904:	00f71663          	bne	a4,a5,10002910 <.L142>
        {
            xReturn = xTimerCreateTimerTask();
10002908:	75e010ef          	jal	10004066 <xTimerCreateTimerTask>
1000290c:	fea42623          	sw	a0,-20(s0)

10002910 <.L142>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    #endif /* configUSE_TIMERS */

    if( xReturn == pdPASS )
10002910:	fec42703          	lw	a4,-20(s0)
10002914:	4785                	li	a5,1
10002916:	02f71463          	bne	a4,a5,1000293e <.L143>
        /* Interrupts are turned off here, to ensure a tick does not occur
         * before or during the call to xPortStartScheduler().  The stacks of
         * the created tasks contain a status word with interrupts switched on
         * so interrupts will automatically get re-enabled when the first task
         * starts to run. */
        portDISABLE_INTERRUPTS();
1000291a:	30047073          	csrci	mstatus,8
             * block specific to the task that will run first. */
            configSET_TLS_BLOCK( pxCurrentTCB->xTLSBlock );
        }
        #endif

        xNextTaskUnblockTime = portMAX_DELAY;
1000291e:	1000d7b7          	lui	a5,0x1000d
10002922:	577d                	li	a4,-1
10002924:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>
        xSchedulerRunning = pdTRUE;
10002928:	1000d7b7          	lui	a5,0x1000d
1000292c:	4705                	li	a4,1
1000292e:	14e7a823          	sw	a4,336(a5) # 1000d150 <xSchedulerRunning>
        xTickCount = ( TickType_t ) configINITIAL_TICK_COUNT;
10002932:	1000d7b7          	lui	a5,0x1000d
10002936:	1407a423          	sw	zero,328(a5) # 1000d148 <xTickCount>
        /* Setting up the timer tick is hardware specific and thus in the
         * portable interface. */

        /* The return value for xPortStartScheduler is not required
         * hence using a void datatype. */
        ( void ) xPortStartScheduler();
1000293a:	309020ef          	jal	10005442 <xPortStartScheduler>

1000293e <.L143>:
     * meaning xIdleTaskHandles are not used anywhere else. */
    ( void ) xIdleTaskHandles;

    /* OpenOCD makes use of uxTopUsedPriority for thread debugging. Prevent uxTopUsedPriority
     * from getting optimized out as it is no longer used by the kernel. */
    ( void ) uxTopUsedPriority;
1000293e:	1000a7b7          	lui	a5,0x1000a
10002942:	8b47a783          	lw	a5,-1868(a5) # 100098b4 <__etext>

    traceRETURN_vTaskStartScheduler();
}
10002946:	0001                	nop
10002948:	40f2                	lw	ra,28(sp)
1000294a:	4462                	lw	s0,24(sp)
1000294c:	6105                	addi	sp,sp,32
1000294e:	8082                	ret

10002950 <vTaskSuspendAll>:
    traceRETURN_vTaskEndScheduler();
}
/*----------------------------------------------------------*/

void vTaskSuspendAll( void )
{
10002950:	1141                	addi	sp,sp,-16
10002952:	c606                	sw	ra,12(sp)
10002954:	c422                	sw	s0,8(sp)
10002956:	0800                	addi	s0,sp,16
         * do not otherwise exhibit real time behaviour. */
        portSOFTWARE_BARRIER();

        /* The scheduler is suspended if uxSchedulerSuspended is non-zero.  An increment
         * is used to allow calls to vTaskSuspendAll() to nest. */
        uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended + 1U );
10002958:	1000d7b7          	lui	a5,0x1000d
1000295c:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
10002960:	00178713          	addi	a4,a5,1
10002964:	1000d7b7          	lui	a5,0x1000d
10002968:	16e7a623          	sw	a4,364(a5) # 1000d16c <uxSchedulerSuspended>
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_vTaskSuspendAll();
}
1000296c:	0001                	nop
1000296e:	40b2                	lw	ra,12(sp)
10002970:	4422                	lw	s0,8(sp)
10002972:	0141                	addi	sp,sp,16
10002974:	8082                	ret

10002976 <xTaskResumeAll>:

#endif /* configUSE_TICKLESS_IDLE */
/*----------------------------------------------------------*/

BaseType_t xTaskResumeAll( void )
{
10002976:	7179                	addi	sp,sp,-48
10002978:	d606                	sw	ra,44(sp)
1000297a:	d422                	sw	s0,40(sp)
1000297c:	1800                	addi	s0,sp,48
    TCB_t * pxTCB = NULL;
1000297e:	fe042623          	sw	zero,-20(s0)
    BaseType_t xAlreadyYielded = pdFALSE;
10002982:	fe042423          	sw	zero,-24(s0)
        /* It is possible that an ISR caused a task to be removed from an event
         * list while the scheduler was suspended.  If this was the case then the
         * removed task will have been added to the xPendingReadyList.  Once the
         * scheduler has been resumed it is safe to move all the pending ready
         * tasks from this list into their appropriate ready list. */
        taskENTER_CRITICAL();
10002986:	30047073          	csrci	mstatus,8
1000298a:	1000d7b7          	lui	a5,0x1000d
1000298e:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10002992:	00178713          	addi	a4,a5,1
10002996:	1000d7b7          	lui	a5,0x1000d
1000299a:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>

1000299e <.LBB15>:
        {
            const BaseType_t xCoreID = ( BaseType_t ) portGET_CORE_ID();
1000299e:	fe042023          	sw	zero,-32(s0)

            /* If uxSchedulerSuspended is zero then this function does not match a
             * previous call to vTaskSuspendAll(). */
            configASSERT( uxSchedulerSuspended != 0U );

            uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended - 1U );
100029a2:	1000d7b7          	lui	a5,0x1000d
100029a6:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
100029aa:	fff78713          	addi	a4,a5,-1
100029ae:	1000d7b7          	lui	a5,0x1000d
100029b2:	16e7a623          	sw	a4,364(a5) # 1000d16c <uxSchedulerSuspended>
            portRELEASE_TASK_LOCK( xCoreID );

            if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100029b6:	1000d7b7          	lui	a5,0x1000d
100029ba:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
100029be:	24079263          	bnez	a5,10002c02 <.L149>
            {
                if( uxCurrentNumberOfTasks > ( UBaseType_t ) 0U )
100029c2:	1000d7b7          	lui	a5,0x1000d
100029c6:	1447a783          	lw	a5,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
100029ca:	22078c63          	beqz	a5,10002c02 <.L149>
                {
                    /* Move any readied tasks from the pending list into the
                     * appropriate ready list. */
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
100029ce:	aa4d                	j	10002b80 <.L150>

100029d0 <.L154>:
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xPendingReadyList ) );
100029d0:	1000d7b7          	lui	a5,0x1000d
100029d4:	10478793          	addi	a5,a5,260 # 1000d104 <xPendingReadyList>
100029d8:	47dc                	lw	a5,12(a5)
100029da:	47dc                	lw	a5,12(a5)
100029dc:	fef42623          	sw	a5,-20(s0)

100029e0 <.LBB16>:
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
100029e0:	fec42783          	lw	a5,-20(s0)
100029e4:	579c                	lw	a5,40(a5)
100029e6:	fcf42e23          	sw	a5,-36(s0)
100029ea:	fec42783          	lw	a5,-20(s0)
100029ee:	4fdc                	lw	a5,28(a5)
100029f0:	fec42703          	lw	a4,-20(s0)
100029f4:	5318                	lw	a4,32(a4)
100029f6:	c798                	sw	a4,8(a5)
100029f8:	fec42783          	lw	a5,-20(s0)
100029fc:	539c                	lw	a5,32(a5)
100029fe:	fec42703          	lw	a4,-20(s0)
10002a02:	4f58                	lw	a4,28(a4)
10002a04:	c3d8                	sw	a4,4(a5)
10002a06:	fdc42783          	lw	a5,-36(s0)
10002a0a:	43d8                	lw	a4,4(a5)
10002a0c:	fec42783          	lw	a5,-20(s0)
10002a10:	07e1                	addi	a5,a5,24
10002a12:	00f71863          	bne	a4,a5,10002a22 <.L151>
10002a16:	fec42783          	lw	a5,-20(s0)
10002a1a:	5398                	lw	a4,32(a5)
10002a1c:	fdc42783          	lw	a5,-36(s0)
10002a20:	c3d8                	sw	a4,4(a5)

10002a22 <.L151>:
10002a22:	fec42783          	lw	a5,-20(s0)
10002a26:	0207a423          	sw	zero,40(a5)
10002a2a:	fdc42783          	lw	a5,-36(s0)
10002a2e:	439c                	lw	a5,0(a5)
10002a30:	fff78713          	addi	a4,a5,-1
10002a34:	fdc42783          	lw	a5,-36(s0)
10002a38:	c398                	sw	a4,0(a5)

10002a3a <.LBB17>:
                        portMEMORY_BARRIER();
                        listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10002a3a:	fec42783          	lw	a5,-20(s0)
10002a3e:	4bdc                	lw	a5,20(a5)
10002a40:	fcf42c23          	sw	a5,-40(s0)
10002a44:	fec42783          	lw	a5,-20(s0)
10002a48:	479c                	lw	a5,8(a5)
10002a4a:	fec42703          	lw	a4,-20(s0)
10002a4e:	4758                	lw	a4,12(a4)
10002a50:	c798                	sw	a4,8(a5)
10002a52:	fec42783          	lw	a5,-20(s0)
10002a56:	47dc                	lw	a5,12(a5)
10002a58:	fec42703          	lw	a4,-20(s0)
10002a5c:	4718                	lw	a4,8(a4)
10002a5e:	c3d8                	sw	a4,4(a5)
10002a60:	fd842783          	lw	a5,-40(s0)
10002a64:	43d8                	lw	a4,4(a5)
10002a66:	fec42783          	lw	a5,-20(s0)
10002a6a:	0791                	addi	a5,a5,4
10002a6c:	00f71863          	bne	a4,a5,10002a7c <.L152>
10002a70:	fec42783          	lw	a5,-20(s0)
10002a74:	47d8                	lw	a4,12(a5)
10002a76:	fd842783          	lw	a5,-40(s0)
10002a7a:	c3d8                	sw	a4,4(a5)

10002a7c <.L152>:
10002a7c:	fec42783          	lw	a5,-20(s0)
10002a80:	0007aa23          	sw	zero,20(a5)
10002a84:	fd842783          	lw	a5,-40(s0)
10002a88:	439c                	lw	a5,0(a5)
10002a8a:	fff78713          	addi	a4,a5,-1
10002a8e:	fd842783          	lw	a5,-40(s0)
10002a92:	c398                	sw	a4,0(a5)

10002a94 <.LBE17>:
                        prvAddTaskToReadyList( pxTCB );
10002a94:	fec42783          	lw	a5,-20(s0)
10002a98:	57dc                	lw	a5,44(a5)
10002a9a:	4705                	li	a4,1
10002a9c:	00f71733          	sll	a4,a4,a5
10002aa0:	1000d7b7          	lui	a5,0x1000d
10002aa4:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
10002aa8:	8f5d                	or	a4,a4,a5
10002aaa:	1000d7b7          	lui	a5,0x1000d
10002aae:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

10002ab2 <.LBB18>:
10002ab2:	fec42783          	lw	a5,-20(s0)
10002ab6:	57d8                	lw	a4,44(a5)
10002ab8:	1000d7b7          	lui	a5,0x1000d
10002abc:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10002ac0:	87ba                	mv	a5,a4
10002ac2:	078a                	slli	a5,a5,0x2
10002ac4:	97ba                	add	a5,a5,a4
10002ac6:	078a                	slli	a5,a5,0x2
10002ac8:	97b6                	add	a5,a5,a3
10002aca:	43dc                	lw	a5,4(a5)
10002acc:	fcf42a23          	sw	a5,-44(s0)
10002ad0:	fec42783          	lw	a5,-20(s0)
10002ad4:	fd442703          	lw	a4,-44(s0)
10002ad8:	c798                	sw	a4,8(a5)
10002ada:	fd442783          	lw	a5,-44(s0)
10002ade:	4798                	lw	a4,8(a5)
10002ae0:	fec42783          	lw	a5,-20(s0)
10002ae4:	c7d8                	sw	a4,12(a5)
10002ae6:	fd442783          	lw	a5,-44(s0)
10002aea:	479c                	lw	a5,8(a5)
10002aec:	fec42703          	lw	a4,-20(s0)
10002af0:	0711                	addi	a4,a4,4
10002af2:	c3d8                	sw	a4,4(a5)
10002af4:	fec42783          	lw	a5,-20(s0)
10002af8:	00478713          	addi	a4,a5,4
10002afc:	fd442783          	lw	a5,-44(s0)
10002b00:	c798                	sw	a4,8(a5)
10002b02:	fec42783          	lw	a5,-20(s0)
10002b06:	57d8                	lw	a4,44(a5)
10002b08:	87ba                	mv	a5,a4
10002b0a:	078a                	slli	a5,a5,0x2
10002b0c:	97ba                	add	a5,a5,a4
10002b0e:	078a                	slli	a5,a5,0x2
10002b10:	1000d737          	lui	a4,0x1000d
10002b14:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
10002b18:	973e                	add	a4,a4,a5
10002b1a:	fec42783          	lw	a5,-20(s0)
10002b1e:	cbd8                	sw	a4,20(a5)
10002b20:	fec42783          	lw	a5,-20(s0)
10002b24:	57d8                	lw	a4,44(a5)
10002b26:	1000d7b7          	lui	a5,0x1000d
10002b2a:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10002b2e:	87ba                	mv	a5,a4
10002b30:	078a                	slli	a5,a5,0x2
10002b32:	97ba                	add	a5,a5,a4
10002b34:	078a                	slli	a5,a5,0x2
10002b36:	97b6                	add	a5,a5,a3
10002b38:	439c                	lw	a5,0(a5)
10002b3a:	fec42703          	lw	a4,-20(s0)
10002b3e:	5758                	lw	a4,44(a4)
10002b40:	00178693          	addi	a3,a5,1
10002b44:	1000d7b7          	lui	a5,0x1000d
10002b48:	04878613          	addi	a2,a5,72 # 1000d048 <pxReadyTasksLists>
10002b4c:	87ba                	mv	a5,a4
10002b4e:	078a                	slli	a5,a5,0x2
10002b50:	97ba                	add	a5,a5,a4
10002b52:	078a                	slli	a5,a5,0x2
10002b54:	97b2                	add	a5,a5,a2
10002b56:	c394                	sw	a3,0(a5)

10002b58 <.LBE18>:

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            /* If the moved task has a priority higher than the current
                             * task then a yield must be performed. */
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
10002b58:	fec42783          	lw	a5,-20(s0)
10002b5c:	57d8                	lw	a4,44(a5)
10002b5e:	1000d7b7          	lui	a5,0x1000d
10002b62:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002b66:	57dc                	lw	a5,44(a5)
10002b68:	00e7fc63          	bgeu	a5,a4,10002b80 <.L150>
                            {
                                xYieldPendings[ xCoreID ] = pdTRUE;
10002b6c:	1000d7b7          	lui	a5,0x1000d
10002b70:	fe042703          	lw	a4,-32(s0)
10002b74:	070a                	slli	a4,a4,0x2
10002b76:	15878793          	addi	a5,a5,344 # 1000d158 <xYieldPendings>
10002b7a:	97ba                	add	a5,a5,a4
10002b7c:	4705                	li	a4,1
10002b7e:	c398                	sw	a4,0(a5)

10002b80 <.L150>:
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
10002b80:	1000d7b7          	lui	a5,0x1000d
10002b84:	10478793          	addi	a5,a5,260 # 1000d104 <xPendingReadyList>
10002b88:	439c                	lw	a5,0(a5)
10002b8a:	e40793e3          	bnez	a5,100029d0 <.L154>
                             * which sets xYieldPendings for the current core to pdTRUE. */
                        }
                        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */
                    }

                    if( pxTCB != NULL )
10002b8e:	fec42783          	lw	a5,-20(s0)
10002b92:	c399                	beqz	a5,10002b98 <.L155>
                         * which may have prevented the next unblock time from being
                         * re-calculated, in which case re-calculate it now.  Mainly
                         * important for low power tickless implementations, where
                         * this can prevent an unnecessary exit from low power
                         * state. */
                        prvResetNextTaskUnblockTime();
10002b94:	2c9000ef          	jal	1000365c <prvResetNextTaskUnblockTime>

10002b98 <.L155>:
                     * It should be safe to call xTaskIncrementTick here from any core
                     * since we are in a critical section and xTaskIncrementTick itself
                     * protects itself within a critical section. Suspending the scheduler
                     * from any core causes xTaskIncrementTick to increment uxPendedCounts. */
                    {
                        TickType_t xPendedCounts = xPendedTicks; /* Non-volatile copy. */
10002b98:	1000d7b7          	lui	a5,0x1000d
10002b9c:	1547a783          	lw	a5,340(a5) # 1000d154 <xPendedTicks>
10002ba0:	fef42223          	sw	a5,-28(s0)

                        if( xPendedCounts > ( TickType_t ) 0U )
10002ba4:	fe442783          	lw	a5,-28(s0)
10002ba8:	cb95                	beqz	a5,10002bdc <.L156>

10002baa <.L158>:
                        {
                            do
                            {
                                if( xTaskIncrementTick() != pdFALSE )
10002baa:	206d                	jal	10002c54 <xTaskIncrementTick>
10002bac:	87aa                	mv	a5,a0
10002bae:	cb99                	beqz	a5,10002bc4 <.L157>
                                {
                                    /* Other cores are interrupted from
                                     * within xTaskIncrementTick(). */
                                    xYieldPendings[ xCoreID ] = pdTRUE;
10002bb0:	1000d7b7          	lui	a5,0x1000d
10002bb4:	fe042703          	lw	a4,-32(s0)
10002bb8:	070a                	slli	a4,a4,0x2
10002bba:	15878793          	addi	a5,a5,344 # 1000d158 <xYieldPendings>
10002bbe:	97ba                	add	a5,a5,a4
10002bc0:	4705                	li	a4,1
10002bc2:	c398                	sw	a4,0(a5)

10002bc4 <.L157>:
                                else
                                {
                                    mtCOVERAGE_TEST_MARKER();
                                }

                                --xPendedCounts;
10002bc4:	fe442783          	lw	a5,-28(s0)
10002bc8:	17fd                	addi	a5,a5,-1
10002bca:	fef42223          	sw	a5,-28(s0)
                            } while( xPendedCounts > ( TickType_t ) 0U );
10002bce:	fe442783          	lw	a5,-28(s0)
10002bd2:	ffe1                	bnez	a5,10002baa <.L158>

                            xPendedTicks = 0;
10002bd4:	1000d7b7          	lui	a5,0x1000d
10002bd8:	1407aa23          	sw	zero,340(a5) # 1000d154 <xPendedTicks>

10002bdc <.L156>:
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }

                    if( xYieldPendings[ xCoreID ] != pdFALSE )
10002bdc:	1000d7b7          	lui	a5,0x1000d
10002be0:	fe042703          	lw	a4,-32(s0)
10002be4:	070a                	slli	a4,a4,0x2
10002be6:	15878793          	addi	a5,a5,344 # 1000d158 <xYieldPendings>
10002bea:	97ba                	add	a5,a5,a4
10002bec:	439c                	lw	a5,0(a5)
10002bee:	cb91                	beqz	a5,10002c02 <.L149>
                    {
                        #if ( configUSE_PREEMPTION != 0 )
                        {
                            xAlreadyYielded = pdTRUE;
10002bf0:	4785                	li	a5,1
10002bf2:	fef42423          	sw	a5,-24(s0)
                        }
                        #endif /* #if ( configUSE_PREEMPTION != 0 ) */

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            taskYIELD_TASK_CORE_IF_USING_PREEMPTION( pxCurrentTCB );
10002bf6:	1000d7b7          	lui	a5,0x1000d
10002bfa:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002bfe:	00000073          	ecall

10002c02 <.L149>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10002c02:	1000d7b7          	lui	a5,0x1000d
10002c06:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10002c0a:	fff78713          	addi	a4,a5,-1
10002c0e:	1000d7b7          	lui	a5,0x1000d
10002c12:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10002c16:	1000d7b7          	lui	a5,0x1000d
10002c1a:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10002c1e:	e399                	bnez	a5,10002c24 <.L159>
10002c20:	30046073          	csrsi	mstatus,8

10002c24 <.L159>:
    }

    traceRETURN_xTaskResumeAll( xAlreadyYielded );

    return xAlreadyYielded;
10002c24:	fe842783          	lw	a5,-24(s0)
}
10002c28:	853e                	mv	a0,a5
10002c2a:	50b2                	lw	ra,44(sp)
10002c2c:	5422                	lw	s0,40(sp)
10002c2e:	6145                	addi	sp,sp,48
10002c30:	8082                	ret

10002c32 <xTaskGetTickCount>:
/*-----------------------------------------------------------*/

TickType_t xTaskGetTickCount( void )
{
10002c32:	1101                	addi	sp,sp,-32
10002c34:	ce06                	sw	ra,28(sp)
10002c36:	cc22                	sw	s0,24(sp)
10002c38:	1000                	addi	s0,sp,32
    traceENTER_xTaskGetTickCount();

    /* Critical section required if running on a 16 bit processor. */
    portTICK_TYPE_ENTER_CRITICAL();
    {
        xTicks = xTickCount;
10002c3a:	1000d7b7          	lui	a5,0x1000d
10002c3e:	1487a783          	lw	a5,328(a5) # 1000d148 <xTickCount>
10002c42:	fef42623          	sw	a5,-20(s0)
    }
    portTICK_TYPE_EXIT_CRITICAL();

    traceRETURN_xTaskGetTickCount( xTicks );

    return xTicks;
10002c46:	fec42783          	lw	a5,-20(s0)
}
10002c4a:	853e                	mv	a0,a5
10002c4c:	40f2                	lw	ra,28(sp)
10002c4e:	4462                	lw	s0,24(sp)
10002c50:	6105                	addi	sp,sp,32
10002c52:	8082                	ret

10002c54 <xTaskIncrementTick>:

#endif /* INCLUDE_xTaskAbortDelay */
/*----------------------------------------------------------*/

BaseType_t xTaskIncrementTick( void )
{
10002c54:	7179                	addi	sp,sp,-48
10002c56:	d606                	sw	ra,44(sp)
10002c58:	d422                	sw	s0,40(sp)
10002c5a:	1800                	addi	s0,sp,48
    TCB_t * pxTCB;
    TickType_t xItemValue;
    BaseType_t xSwitchRequired = pdFALSE;
10002c5c:	fe042623          	sw	zero,-20(s0)

    /* Tick increment should occur on every kernel timer event. Core 0 has the
     * responsibility to increment the tick, or increment the pended ticks if the
     * scheduler is suspended.  If pended ticks is greater than zero, the core that
     * calls xTaskResumeAll has the responsibility to increment the tick. */
    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10002c60:	1000d7b7          	lui	a5,0x1000d
10002c64:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
10002c68:	2a079363          	bnez	a5,10002f0e <.L210>

10002c6c <.LBB21>:
    {
        /* Minor optimisation.  The tick count cannot change in this
         * block. */
        const TickType_t xConstTickCount = xTickCount + ( TickType_t ) 1;
10002c6c:	1000d7b7          	lui	a5,0x1000d
10002c70:	1487a783          	lw	a5,328(a5) # 1000d148 <xTickCount>
10002c74:	0785                	addi	a5,a5,1
10002c76:	fef42423          	sw	a5,-24(s0)

        /* Increment the RTOS tick, switching the delayed and overflowed
         * delayed lists if it wraps to 0. */
        xTickCount = xConstTickCount;
10002c7a:	1000d7b7          	lui	a5,0x1000d
10002c7e:	fe842703          	lw	a4,-24(s0)
10002c82:	14e7a423          	sw	a4,328(a5) # 1000d148 <xTickCount>

        if( xConstTickCount == ( TickType_t ) 0U )
10002c86:	fe842783          	lw	a5,-24(s0)
10002c8a:	e3a9                	bnez	a5,10002ccc <.L211>

10002c8c <.LBB22>:
        {
            taskSWITCH_DELAYED_LISTS();
10002c8c:	1000d7b7          	lui	a5,0x1000d
10002c90:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
10002c94:	fef42223          	sw	a5,-28(s0)
10002c98:	1000d7b7          	lui	a5,0x1000d
10002c9c:	1007a703          	lw	a4,256(a5) # 1000d100 <pxOverflowDelayedTaskList>
10002ca0:	1000d7b7          	lui	a5,0x1000d
10002ca4:	0ee7ae23          	sw	a4,252(a5) # 1000d0fc <pxDelayedTaskList>
10002ca8:	1000d7b7          	lui	a5,0x1000d
10002cac:	fe442703          	lw	a4,-28(s0)
10002cb0:	10e7a023          	sw	a4,256(a5) # 1000d100 <pxOverflowDelayedTaskList>
10002cb4:	1000d7b7          	lui	a5,0x1000d
10002cb8:	15c7a783          	lw	a5,348(a5) # 1000d15c <xNumOfOverflows>
10002cbc:	00178713          	addi	a4,a5,1
10002cc0:	1000d7b7          	lui	a5,0x1000d
10002cc4:	14e7ae23          	sw	a4,348(a5) # 1000d15c <xNumOfOverflows>
10002cc8:	195000ef          	jal	1000365c <prvResetNextTaskUnblockTime>

10002ccc <.L211>:

        /* See if this tick has made a timeout expire.  Tasks are stored in
         * the  queue in the order of their wake time - meaning once one task
         * has been found whose block time has not expired there is no need to
         * look any further down the list. */
        if( xConstTickCount >= xNextTaskUnblockTime )
10002ccc:	1000d7b7          	lui	a5,0x1000d
10002cd0:	1647a783          	lw	a5,356(a5) # 1000d164 <xNextTaskUnblockTime>
10002cd4:	fe842703          	lw	a4,-24(s0)
10002cd8:	1ef76663          	bltu	a4,a5,10002ec4 <.L212>

10002cdc <.L219>:
        {
            for( ; ; )
            {
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10002cdc:	1000d7b7          	lui	a5,0x1000d
10002ce0:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
10002ce4:	439c                	lw	a5,0(a5)
10002ce6:	e799                	bnez	a5,10002cf4 <.L213>
                    /* The delayed list is empty.  Set xNextTaskUnblockTime
                     * to the maximum possible value so it is extremely
                     * unlikely that the
                     * if( xTickCount >= xNextTaskUnblockTime ) test will pass
                     * next time through. */
                    xNextTaskUnblockTime = portMAX_DELAY;
10002ce8:	1000d7b7          	lui	a5,0x1000d
10002cec:	577d                	li	a4,-1
10002cee:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>
                    break;
10002cf2:	aac9                	j	10002ec4 <.L212>

10002cf4 <.L213>:
                     * at which the task at the head of the delayed list must
                     * be removed from the Blocked state. */
                    /* MISRA Ref 11.5.3 [Void pointer assignment] */
                    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                    /* coverity[misra_c_2012_rule_11_5_violation] */
                    pxTCB = listGET_OWNER_OF_HEAD_ENTRY( pxDelayedTaskList );
10002cf4:	1000d7b7          	lui	a5,0x1000d
10002cf8:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
10002cfc:	47dc                	lw	a5,12(a5)
10002cfe:	47dc                	lw	a5,12(a5)
10002d00:	fef42023          	sw	a5,-32(s0)
                    xItemValue = listGET_LIST_ITEM_VALUE( &( pxTCB->xStateListItem ) );
10002d04:	fe042783          	lw	a5,-32(s0)
10002d08:	43dc                	lw	a5,4(a5)
10002d0a:	fcf42e23          	sw	a5,-36(s0)

                    if( xConstTickCount < xItemValue )
10002d0e:	fe842703          	lw	a4,-24(s0)
10002d12:	fdc42783          	lw	a5,-36(s0)
10002d16:	00f77963          	bgeu	a4,a5,10002d28 <.L214>
                        /* It is not time to unblock this item yet, but the
                         * item value is the time at which the task at the head
                         * of the blocked list must be removed from the Blocked
                         * state -  so record the item value in
                         * xNextTaskUnblockTime. */
                        xNextTaskUnblockTime = xItemValue;
10002d1a:	1000d7b7          	lui	a5,0x1000d
10002d1e:	fdc42703          	lw	a4,-36(s0)
10002d22:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>
                        break;
10002d26:	aa79                	j	10002ec4 <.L212>

10002d28 <.L214>:
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* It is time to remove the item from the Blocked state. */
                    listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10002d28:	fe042783          	lw	a5,-32(s0)
10002d2c:	4bdc                	lw	a5,20(a5)
10002d2e:	fcf42c23          	sw	a5,-40(s0)
10002d32:	fe042783          	lw	a5,-32(s0)
10002d36:	479c                	lw	a5,8(a5)
10002d38:	fe042703          	lw	a4,-32(s0)
10002d3c:	4758                	lw	a4,12(a4)
10002d3e:	c798                	sw	a4,8(a5)
10002d40:	fe042783          	lw	a5,-32(s0)
10002d44:	47dc                	lw	a5,12(a5)
10002d46:	fe042703          	lw	a4,-32(s0)
10002d4a:	4718                	lw	a4,8(a4)
10002d4c:	c3d8                	sw	a4,4(a5)
10002d4e:	fd842783          	lw	a5,-40(s0)
10002d52:	43d8                	lw	a4,4(a5)
10002d54:	fe042783          	lw	a5,-32(s0)
10002d58:	0791                	addi	a5,a5,4
10002d5a:	00f71863          	bne	a4,a5,10002d6a <.L215>
10002d5e:	fe042783          	lw	a5,-32(s0)
10002d62:	47d8                	lw	a4,12(a5)
10002d64:	fd842783          	lw	a5,-40(s0)
10002d68:	c3d8                	sw	a4,4(a5)

10002d6a <.L215>:
10002d6a:	fe042783          	lw	a5,-32(s0)
10002d6e:	0007aa23          	sw	zero,20(a5)
10002d72:	fd842783          	lw	a5,-40(s0)
10002d76:	439c                	lw	a5,0(a5)
10002d78:	fff78713          	addi	a4,a5,-1
10002d7c:	fd842783          	lw	a5,-40(s0)
10002d80:	c398                	sw	a4,0(a5)

10002d82 <.LBE23>:

                    /* Is the task waiting on an event also?  If so remove
                     * it from the event list. */
                    if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10002d82:	fe042783          	lw	a5,-32(s0)
10002d86:	579c                	lw	a5,40(a5)
10002d88:	cfb1                	beqz	a5,10002de4 <.L216>

10002d8a <.LBB24>:
                    {
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10002d8a:	fe042783          	lw	a5,-32(s0)
10002d8e:	579c                	lw	a5,40(a5)
10002d90:	fcf42a23          	sw	a5,-44(s0)
10002d94:	fe042783          	lw	a5,-32(s0)
10002d98:	4fdc                	lw	a5,28(a5)
10002d9a:	fe042703          	lw	a4,-32(s0)
10002d9e:	5318                	lw	a4,32(a4)
10002da0:	c798                	sw	a4,8(a5)
10002da2:	fe042783          	lw	a5,-32(s0)
10002da6:	539c                	lw	a5,32(a5)
10002da8:	fe042703          	lw	a4,-32(s0)
10002dac:	4f58                	lw	a4,28(a4)
10002dae:	c3d8                	sw	a4,4(a5)
10002db0:	fd442783          	lw	a5,-44(s0)
10002db4:	43d8                	lw	a4,4(a5)
10002db6:	fe042783          	lw	a5,-32(s0)
10002dba:	07e1                	addi	a5,a5,24
10002dbc:	00f71863          	bne	a4,a5,10002dcc <.L217>
10002dc0:	fe042783          	lw	a5,-32(s0)
10002dc4:	5398                	lw	a4,32(a5)
10002dc6:	fd442783          	lw	a5,-44(s0)
10002dca:	c3d8                	sw	a4,4(a5)

10002dcc <.L217>:
10002dcc:	fe042783          	lw	a5,-32(s0)
10002dd0:	0207a423          	sw	zero,40(a5)
10002dd4:	fd442783          	lw	a5,-44(s0)
10002dd8:	439c                	lw	a5,0(a5)
10002dda:	fff78713          	addi	a4,a5,-1
10002dde:	fd442783          	lw	a5,-44(s0)
10002de2:	c398                	sw	a4,0(a5)

10002de4 <.L216>:
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* Place the unblocked task into the appropriate ready
                     * list. */
                    prvAddTaskToReadyList( pxTCB );
10002de4:	fe042783          	lw	a5,-32(s0)
10002de8:	57dc                	lw	a5,44(a5)
10002dea:	4705                	li	a4,1
10002dec:	00f71733          	sll	a4,a4,a5
10002df0:	1000d7b7          	lui	a5,0x1000d
10002df4:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
10002df8:	8f5d                	or	a4,a4,a5
10002dfa:	1000d7b7          	lui	a5,0x1000d
10002dfe:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

10002e02 <.LBB25>:
10002e02:	fe042783          	lw	a5,-32(s0)
10002e06:	57d8                	lw	a4,44(a5)
10002e08:	1000d7b7          	lui	a5,0x1000d
10002e0c:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10002e10:	87ba                	mv	a5,a4
10002e12:	078a                	slli	a5,a5,0x2
10002e14:	97ba                	add	a5,a5,a4
10002e16:	078a                	slli	a5,a5,0x2
10002e18:	97b6                	add	a5,a5,a3
10002e1a:	43dc                	lw	a5,4(a5)
10002e1c:	fcf42823          	sw	a5,-48(s0)
10002e20:	fe042783          	lw	a5,-32(s0)
10002e24:	fd042703          	lw	a4,-48(s0)
10002e28:	c798                	sw	a4,8(a5)
10002e2a:	fd042783          	lw	a5,-48(s0)
10002e2e:	4798                	lw	a4,8(a5)
10002e30:	fe042783          	lw	a5,-32(s0)
10002e34:	c7d8                	sw	a4,12(a5)
10002e36:	fd042783          	lw	a5,-48(s0)
10002e3a:	479c                	lw	a5,8(a5)
10002e3c:	fe042703          	lw	a4,-32(s0)
10002e40:	0711                	addi	a4,a4,4
10002e42:	c3d8                	sw	a4,4(a5)
10002e44:	fe042783          	lw	a5,-32(s0)
10002e48:	00478713          	addi	a4,a5,4
10002e4c:	fd042783          	lw	a5,-48(s0)
10002e50:	c798                	sw	a4,8(a5)
10002e52:	fe042783          	lw	a5,-32(s0)
10002e56:	57d8                	lw	a4,44(a5)
10002e58:	87ba                	mv	a5,a4
10002e5a:	078a                	slli	a5,a5,0x2
10002e5c:	97ba                	add	a5,a5,a4
10002e5e:	078a                	slli	a5,a5,0x2
10002e60:	1000d737          	lui	a4,0x1000d
10002e64:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
10002e68:	973e                	add	a4,a4,a5
10002e6a:	fe042783          	lw	a5,-32(s0)
10002e6e:	cbd8                	sw	a4,20(a5)
10002e70:	fe042783          	lw	a5,-32(s0)
10002e74:	57d8                	lw	a4,44(a5)
10002e76:	1000d7b7          	lui	a5,0x1000d
10002e7a:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10002e7e:	87ba                	mv	a5,a4
10002e80:	078a                	slli	a5,a5,0x2
10002e82:	97ba                	add	a5,a5,a4
10002e84:	078a                	slli	a5,a5,0x2
10002e86:	97b6                	add	a5,a5,a3
10002e88:	439c                	lw	a5,0(a5)
10002e8a:	fe042703          	lw	a4,-32(s0)
10002e8e:	5758                	lw	a4,44(a4)
10002e90:	00178693          	addi	a3,a5,1
10002e94:	1000d7b7          	lui	a5,0x1000d
10002e98:	04878613          	addi	a2,a5,72 # 1000d048 <pxReadyTasksLists>
10002e9c:	87ba                	mv	a5,a4
10002e9e:	078a                	slli	a5,a5,0x2
10002ea0:	97ba                	add	a5,a5,a4
10002ea2:	078a                	slli	a5,a5,0x2
10002ea4:	97b2                	add	a5,a5,a2
10002ea6:	c394                	sw	a3,0(a5)

10002ea8 <.LBE25>:
                             * task.
                             * The case of equal priority tasks sharing
                             * processing time (which happens when both
                             * preemption and time slicing are on) is
                             * handled below.*/
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
10002ea8:	fe042783          	lw	a5,-32(s0)
10002eac:	57d8                	lw	a4,44(a5)
10002eae:	1000d7b7          	lui	a5,0x1000d
10002eb2:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002eb6:	57dc                	lw	a5,44(a5)
10002eb8:	e2e7f2e3          	bgeu	a5,a4,10002cdc <.L219>
                            {
                                xSwitchRequired = pdTRUE;
10002ebc:	4785                	li	a5,1
10002ebe:	fef42623          	sw	a5,-20(s0)
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10002ec2:	bd29                	j	10002cdc <.L219>

10002ec4 <.L212>:
         * writer has not explicitly turned time slicing off. */
        #if ( ( configUSE_PREEMPTION == 1 ) && ( configUSE_TIME_SLICING == 1 ) )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                if( listCURRENT_LIST_LENGTH( &( pxReadyTasksLists[ pxCurrentTCB->uxPriority ] ) ) > 1U )
10002ec4:	1000d7b7          	lui	a5,0x1000d
10002ec8:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002ecc:	57d8                	lw	a4,44(a5)
10002ece:	1000d7b7          	lui	a5,0x1000d
10002ed2:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10002ed6:	87ba                	mv	a5,a4
10002ed8:	078a                	slli	a5,a5,0x2
10002eda:	97ba                	add	a5,a5,a4
10002edc:	078a                	slli	a5,a5,0x2
10002ede:	97b6                	add	a5,a5,a3
10002ee0:	4398                	lw	a4,0(a5)
10002ee2:	4785                	li	a5,1
10002ee4:	00e7f563          	bgeu	a5,a4,10002eee <.L220>
                {
                    xSwitchRequired = pdTRUE;
10002ee8:	4785                	li	a5,1
10002eea:	fef42623          	sw	a5,-20(s0)

10002eee <.L220>:

        #if ( configUSE_TICK_HOOK == 1 )
        {
            /* Guard against the tick hook being called when the pended tick
             * count is being unwound (when the scheduler is being unlocked). */
            if( xPendedTicks == ( TickType_t ) 0 )
10002eee:	1000d7b7          	lui	a5,0x1000d
10002ef2:	1547a783          	lw	a5,340(a5) # 1000d154 <xPendedTicks>
10002ef6:	e399                	bnez	a5,10002efc <.L221>
            {
                vApplicationTickHook();
10002ef8:	76b000ef          	jal	10003e62 <vApplicationTickHook>

10002efc <.L221>:
        #if ( configUSE_PREEMPTION == 1 )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                /* For single core the core ID is always 0. */
                if( xYieldPendings[ 0 ] != pdFALSE )
10002efc:	1000d7b7          	lui	a5,0x1000d
10002f00:	1587a783          	lw	a5,344(a5) # 1000d158 <xYieldPendings>
10002f04:	c38d                	beqz	a5,10002f26 <.L222>
                {
                    xSwitchRequired = pdTRUE;
10002f06:	4785                	li	a5,1
10002f08:	fef42623          	sw	a5,-20(s0)
10002f0c:	a829                	j	10002f26 <.L222>

10002f0e <.L210>:
        }
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    else
    {
        xPendedTicks += 1U;
10002f0e:	1000d7b7          	lui	a5,0x1000d
10002f12:	1547a783          	lw	a5,340(a5) # 1000d154 <xPendedTicks>
10002f16:	00178713          	addi	a4,a5,1
10002f1a:	1000d7b7          	lui	a5,0x1000d
10002f1e:	14e7aa23          	sw	a4,340(a5) # 1000d154 <xPendedTicks>

        /* The tick hook gets called at regular intervals, even if the
         * scheduler is locked. */
        #if ( configUSE_TICK_HOOK == 1 )
        {
            vApplicationTickHook();
10002f22:	741000ef          	jal	10003e62 <vApplicationTickHook>

10002f26 <.L222>:
        #endif
    }

    traceRETURN_xTaskIncrementTick( xSwitchRequired );

    return xSwitchRequired;
10002f26:	fec42783          	lw	a5,-20(s0)
}
10002f2a:	853e                	mv	a0,a5
10002f2c:	50b2                	lw	ra,44(sp)
10002f2e:	5422                	lw	s0,40(sp)
10002f30:	6145                	addi	sp,sp,48
10002f32:	8082                	ret

10002f34 <vTaskSwitchContext>:
#endif /* configUSE_APPLICATION_TASK_TAG */
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )
    void vTaskSwitchContext( void )
    {
10002f34:	7179                	addi	sp,sp,-48
10002f36:	d606                	sw	ra,44(sp)
10002f38:	d422                	sw	s0,40(sp)
10002f3a:	1800                	addi	s0,sp,48
        traceENTER_vTaskSwitchContext();

        if( uxSchedulerSuspended != ( UBaseType_t ) 0U )
10002f3c:	1000d7b7          	lui	a5,0x1000d
10002f40:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
10002f44:	c799                	beqz	a5,10002f52 <.L225>
        {
            /* The scheduler is currently suspended - do not allow a context
             * switch. */
            xYieldPendings[ 0 ] = pdTRUE;
10002f46:	1000d7b7          	lui	a5,0x1000d
10002f4a:	4705                	li	a4,1
10002f4c:	14e7ac23          	sw	a4,344(a5) # 1000d158 <xYieldPendings>
            }
            #endif
        }

        traceRETURN_vTaskSwitchContext();
    }
10002f50:	aa09                	j	10003062 <.L230>

10002f52 <.L225>:
            xYieldPendings[ 0 ] = pdFALSE;
10002f52:	1000d7b7          	lui	a5,0x1000d
10002f56:	1407ac23          	sw	zero,344(a5) # 1000d158 <xYieldPendings>

10002f5a <.LBB26>:
            taskCHECK_FOR_STACK_OVERFLOW();
10002f5a:	1000d7b7          	lui	a5,0x1000d
10002f5e:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002f62:	5b9c                	lw	a5,48(a5)
10002f64:	fef42623          	sw	a5,-20(s0)
10002f68:	a5a5a7b7          	lui	a5,0xa5a5a
10002f6c:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__sstack+0x95a1a5a5>
10002f70:	fef42423          	sw	a5,-24(s0)
10002f74:	1000d7b7          	lui	a5,0x1000d
10002f78:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002f7c:	4398                	lw	a4,0(a5)
10002f7e:	1000d7b7          	lui	a5,0x1000d
10002f82:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002f86:	5b9c                	lw	a5,48(a5)
10002f88:	04e7f163          	bgeu	a5,a4,10002fca <.L227>
10002f8c:	fec42783          	lw	a5,-20(s0)
10002f90:	439c                	lw	a5,0(a5)
10002f92:	fe842703          	lw	a4,-24(s0)
10002f96:	02f71a63          	bne	a4,a5,10002fca <.L227>
10002f9a:	fec42783          	lw	a5,-20(s0)
10002f9e:	0791                	addi	a5,a5,4
10002fa0:	439c                	lw	a5,0(a5)
10002fa2:	fe842703          	lw	a4,-24(s0)
10002fa6:	02f71263          	bne	a4,a5,10002fca <.L227>
10002faa:	fec42783          	lw	a5,-20(s0)
10002fae:	07a1                	addi	a5,a5,8
10002fb0:	439c                	lw	a5,0(a5)
10002fb2:	fe842703          	lw	a4,-24(s0)
10002fb6:	00f71a63          	bne	a4,a5,10002fca <.L227>
10002fba:	fec42783          	lw	a5,-20(s0)
10002fbe:	07b1                	addi	a5,a5,12
10002fc0:	439c                	lw	a5,0(a5)
10002fc2:	fe842703          	lw	a4,-24(s0)
10002fc6:	02f70363          	beq	a4,a5,10002fec <.L228>

10002fca <.L227>:
10002fca:	1000d7b7          	lui	a5,0x1000d
10002fce:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002fd2:	03478793          	addi	a5,a5,52
10002fd6:	fef42223          	sw	a5,-28(s0)
10002fda:	1000d7b7          	lui	a5,0x1000d
10002fde:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10002fe2:	fe442583          	lw	a1,-28(s0)
10002fe6:	853e                	mv	a0,a5
10002fe8:	661000ef          	jal	10003e48 <vApplicationStackOverflowHook>

10002fec <.L228>:
            taskSELECT_HIGHEST_PRIORITY_TASK();
10002fec:	1000d7b7          	lui	a5,0x1000d
10002ff0:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
10002ff4:	853e                	mv	a0,a5
10002ff6:	702060ef          	jal	100096f8 <__clzsi2>
10002ffa:	87aa                	mv	a5,a0
10002ffc:	873e                	mv	a4,a5
10002ffe:	47fd                	li	a5,31
10003000:	8f99                	sub	a5,a5,a4
10003002:	fef42023          	sw	a5,-32(s0)

10003006 <.LBB29>:
10003006:	fe042703          	lw	a4,-32(s0)
1000300a:	87ba                	mv	a5,a4
1000300c:	078a                	slli	a5,a5,0x2
1000300e:	97ba                	add	a5,a5,a4
10003010:	078a                	slli	a5,a5,0x2
10003012:	1000d737          	lui	a4,0x1000d
10003016:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
1000301a:	97ba                	add	a5,a5,a4
1000301c:	fcf42e23          	sw	a5,-36(s0)
10003020:	fdc42783          	lw	a5,-36(s0)
10003024:	43dc                	lw	a5,4(a5)
10003026:	43d8                	lw	a4,4(a5)
10003028:	fdc42783          	lw	a5,-36(s0)
1000302c:	c3d8                	sw	a4,4(a5)
1000302e:	fdc42783          	lw	a5,-36(s0)
10003032:	43d8                	lw	a4,4(a5)
10003034:	fdc42783          	lw	a5,-36(s0)
10003038:	07a1                	addi	a5,a5,8
1000303a:	00f71863          	bne	a4,a5,1000304a <.L229>
1000303e:	fdc42783          	lw	a5,-36(s0)
10003042:	47d8                	lw	a4,12(a5)
10003044:	fdc42783          	lw	a5,-36(s0)
10003048:	c3d8                	sw	a4,4(a5)

1000304a <.L229>:
1000304a:	fdc42783          	lw	a5,-36(s0)
1000304e:	43dc                	lw	a5,4(a5)
10003050:	47d8                	lw	a4,12(a5)
10003052:	1000d7b7          	lui	a5,0x1000d
10003056:	04e7a223          	sw	a4,68(a5) # 1000d044 <pxCurrentTCB>

1000305a <.LBE28>:
            portTASK_SWITCH_HOOK( pxCurrentTCB );
1000305a:	1000d7b7          	lui	a5,0x1000d
1000305e:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>

10003062 <.L230>:
    }
10003062:	0001                	nop
10003064:	50b2                	lw	ra,44(sp)
10003066:	5422                	lw	s0,40(sp)
10003068:	6145                	addi	sp,sp,48
1000306a:	8082                	ret

1000306c <vTaskPlaceOnEventList>:
#endif /* if ( configNUMBER_OF_CORES > 1 ) */
/*-----------------------------------------------------------*/

void vTaskPlaceOnEventList( List_t * const pxEventList,
                            const TickType_t xTicksToWait )
{
1000306c:	1101                	addi	sp,sp,-32
1000306e:	ce06                	sw	ra,28(sp)
10003070:	cc22                	sw	s0,24(sp)
10003072:	1000                	addi	s0,sp,32
10003074:	fea42623          	sw	a0,-20(s0)
10003078:	feb42423          	sw	a1,-24(s0)
     *      xItemValue = ( configMAX_PRIORITIES - uxPriority )
     * Therefore, the event list is sorted in descending priority order.
     *
     * The queue that contains the event list is locked, preventing
     * simultaneous access from interrupts. */
    vListInsert( pxEventList, &( pxCurrentTCB->xEventListItem ) );
1000307c:	1000d7b7          	lui	a5,0x1000d
10003080:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003084:	07e1                	addi	a5,a5,24
10003086:	85be                	mv	a1,a5
10003088:	fec42503          	lw	a0,-20(s0)
1000308c:	6c1000ef          	jal	10003f4c <vListInsert>

    prvAddCurrentTaskToDelayedList( xTicksToWait, pdTRUE );
10003090:	4585                	li	a1,1
10003092:	fe842503          	lw	a0,-24(s0)
10003096:	2f59                	jal	1000382c <prvAddCurrentTaskToDelayedList>

    traceRETURN_vTaskPlaceOnEventList();
}
10003098:	0001                	nop
1000309a:	40f2                	lw	ra,28(sp)
1000309c:	4462                	lw	s0,24(sp)
1000309e:	6105                	addi	sp,sp,32
100030a0:	8082                	ret

100030a2 <vTaskPlaceOnEventListRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vTaskPlaceOnEventListRestricted( List_t * const pxEventList,
                                          TickType_t xTicksToWait,
                                          const BaseType_t xWaitIndefinitely )
    {
100030a2:	7179                	addi	sp,sp,-48
100030a4:	d606                	sw	ra,44(sp)
100030a6:	d422                	sw	s0,40(sp)
100030a8:	1800                	addi	s0,sp,48
100030aa:	fca42e23          	sw	a0,-36(s0)
100030ae:	fcb42c23          	sw	a1,-40(s0)
100030b2:	fcc42a23          	sw	a2,-44(s0)

100030b6 <.LBB31>:

        /* Place the event list item of the TCB in the appropriate event list.
         * In this case it is assume that this is the only task that is going to
         * be waiting on this event list, so the faster vListInsertEnd() function
         * can be used in place of vListInsert. */
        listINSERT_END( pxEventList, &( pxCurrentTCB->xEventListItem ) );
100030b6:	fdc42783          	lw	a5,-36(s0)
100030ba:	43dc                	lw	a5,4(a5)
100030bc:	fef42623          	sw	a5,-20(s0)
100030c0:	1000d7b7          	lui	a5,0x1000d
100030c4:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100030c8:	fec42703          	lw	a4,-20(s0)
100030cc:	cfd8                	sw	a4,28(a5)
100030ce:	1000d7b7          	lui	a5,0x1000d
100030d2:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100030d6:	fec42703          	lw	a4,-20(s0)
100030da:	4718                	lw	a4,8(a4)
100030dc:	d398                	sw	a4,32(a5)
100030de:	1000d7b7          	lui	a5,0x1000d
100030e2:	0447a703          	lw	a4,68(a5) # 1000d044 <pxCurrentTCB>
100030e6:	fec42783          	lw	a5,-20(s0)
100030ea:	479c                	lw	a5,8(a5)
100030ec:	0761                	addi	a4,a4,24
100030ee:	c3d8                	sw	a4,4(a5)
100030f0:	1000d7b7          	lui	a5,0x1000d
100030f4:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100030f8:	01878713          	addi	a4,a5,24
100030fc:	fec42783          	lw	a5,-20(s0)
10003100:	c798                	sw	a4,8(a5)
10003102:	1000d7b7          	lui	a5,0x1000d
10003106:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
1000310a:	fdc42703          	lw	a4,-36(s0)
1000310e:	d798                	sw	a4,40(a5)
10003110:	fdc42783          	lw	a5,-36(s0)
10003114:	439c                	lw	a5,0(a5)
10003116:	00178713          	addi	a4,a5,1
1000311a:	fdc42783          	lw	a5,-36(s0)
1000311e:	c398                	sw	a4,0(a5)

10003120 <.LBE31>:

        /* If the task should block indefinitely then set the block time to a
         * value that will be recognised as an indefinite delay inside the
         * prvAddCurrentTaskToDelayedList() function. */
        if( xWaitIndefinitely != pdFALSE )
10003120:	fd442783          	lw	a5,-44(s0)
10003124:	c781                	beqz	a5,1000312c <.L234>
        {
            xTicksToWait = portMAX_DELAY;
10003126:	57fd                	li	a5,-1
10003128:	fcf42c23          	sw	a5,-40(s0)

1000312c <.L234>:
        }

        traceTASK_DELAY_UNTIL( ( xTickCount + xTicksToWait ) );
        prvAddCurrentTaskToDelayedList( xTicksToWait, xWaitIndefinitely );
1000312c:	fd442583          	lw	a1,-44(s0)
10003130:	fd842503          	lw	a0,-40(s0)
10003134:	2de5                	jal	1000382c <prvAddCurrentTaskToDelayedList>

        traceRETURN_vTaskPlaceOnEventListRestricted();
    }
10003136:	0001                	nop
10003138:	50b2                	lw	ra,44(sp)
1000313a:	5422                	lw	s0,40(sp)
1000313c:	6145                	addi	sp,sp,48
1000313e:	8082                	ret

10003140 <xTaskRemoveFromEventList>:

#endif /* configUSE_TIMERS */
/*-----------------------------------------------------------*/

BaseType_t xTaskRemoveFromEventList( const List_t * const pxEventList )
{
10003140:	7139                	addi	sp,sp,-64
10003142:	de06                	sw	ra,60(sp)
10003144:	dc22                	sw	s0,56(sp)
10003146:	0080                	addi	s0,sp,64
10003148:	fca42623          	sw	a0,-52(s0)
     * This function assumes that a check has already been made to ensure that
     * pxEventList is not empty. */
    /* MISRA Ref 11.5.3 [Void pointer assignment] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
    /* coverity[misra_c_2012_rule_11_5_violation] */
    pxUnblockedTCB = listGET_OWNER_OF_HEAD_ENTRY( pxEventList );
1000314c:	fcc42783          	lw	a5,-52(s0)
10003150:	47dc                	lw	a5,12(a5)
10003152:	47dc                	lw	a5,12(a5)
10003154:	fef42423          	sw	a5,-24(s0)

10003158 <.LBB32>:
    configASSERT( pxUnblockedTCB );
    listREMOVE_ITEM( &( pxUnblockedTCB->xEventListItem ) );
10003158:	fe842783          	lw	a5,-24(s0)
1000315c:	579c                	lw	a5,40(a5)
1000315e:	fef42223          	sw	a5,-28(s0)
10003162:	fe842783          	lw	a5,-24(s0)
10003166:	4fdc                	lw	a5,28(a5)
10003168:	fe842703          	lw	a4,-24(s0)
1000316c:	5318                	lw	a4,32(a4)
1000316e:	c798                	sw	a4,8(a5)
10003170:	fe842783          	lw	a5,-24(s0)
10003174:	539c                	lw	a5,32(a5)
10003176:	fe842703          	lw	a4,-24(s0)
1000317a:	4f58                	lw	a4,28(a4)
1000317c:	c3d8                	sw	a4,4(a5)
1000317e:	fe442783          	lw	a5,-28(s0)
10003182:	43d8                	lw	a4,4(a5)
10003184:	fe842783          	lw	a5,-24(s0)
10003188:	07e1                	addi	a5,a5,24
1000318a:	00f71863          	bne	a4,a5,1000319a <.L236>
1000318e:	fe842783          	lw	a5,-24(s0)
10003192:	5398                	lw	a4,32(a5)
10003194:	fe442783          	lw	a5,-28(s0)
10003198:	c3d8                	sw	a4,4(a5)

1000319a <.L236>:
1000319a:	fe842783          	lw	a5,-24(s0)
1000319e:	0207a423          	sw	zero,40(a5)
100031a2:	fe442783          	lw	a5,-28(s0)
100031a6:	439c                	lw	a5,0(a5)
100031a8:	fff78713          	addi	a4,a5,-1
100031ac:	fe442783          	lw	a5,-28(s0)
100031b0:	c398                	sw	a4,0(a5)

100031b2 <.LBE32>:

    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100031b2:	1000d7b7          	lui	a5,0x1000d
100031b6:	16c7a783          	lw	a5,364(a5) # 1000d16c <uxSchedulerSuspended>
100031ba:	12079263          	bnez	a5,100032de <.L237>

100031be <.LBB33>:
    {
        listREMOVE_ITEM( &( pxUnblockedTCB->xStateListItem ) );
100031be:	fe842783          	lw	a5,-24(s0)
100031c2:	4bdc                	lw	a5,20(a5)
100031c4:	fcf42e23          	sw	a5,-36(s0)
100031c8:	fe842783          	lw	a5,-24(s0)
100031cc:	479c                	lw	a5,8(a5)
100031ce:	fe842703          	lw	a4,-24(s0)
100031d2:	4758                	lw	a4,12(a4)
100031d4:	c798                	sw	a4,8(a5)
100031d6:	fe842783          	lw	a5,-24(s0)
100031da:	47dc                	lw	a5,12(a5)
100031dc:	fe842703          	lw	a4,-24(s0)
100031e0:	4718                	lw	a4,8(a4)
100031e2:	c3d8                	sw	a4,4(a5)
100031e4:	fdc42783          	lw	a5,-36(s0)
100031e8:	43d8                	lw	a4,4(a5)
100031ea:	fe842783          	lw	a5,-24(s0)
100031ee:	0791                	addi	a5,a5,4
100031f0:	00f71863          	bne	a4,a5,10003200 <.L238>
100031f4:	fe842783          	lw	a5,-24(s0)
100031f8:	47d8                	lw	a4,12(a5)
100031fa:	fdc42783          	lw	a5,-36(s0)
100031fe:	c3d8                	sw	a4,4(a5)

10003200 <.L238>:
10003200:	fe842783          	lw	a5,-24(s0)
10003204:	0007aa23          	sw	zero,20(a5)
10003208:	fdc42783          	lw	a5,-36(s0)
1000320c:	439c                	lw	a5,0(a5)
1000320e:	fff78713          	addi	a4,a5,-1
10003212:	fdc42783          	lw	a5,-36(s0)
10003216:	c398                	sw	a4,0(a5)

10003218 <.LBE33>:
        prvAddTaskToReadyList( pxUnblockedTCB );
10003218:	fe842783          	lw	a5,-24(s0)
1000321c:	57dc                	lw	a5,44(a5)
1000321e:	4705                	li	a4,1
10003220:	00f71733          	sll	a4,a4,a5
10003224:	1000d7b7          	lui	a5,0x1000d
10003228:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
1000322c:	8f5d                	or	a4,a4,a5
1000322e:	1000d7b7          	lui	a5,0x1000d
10003232:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

10003236 <.LBB34>:
10003236:	fe842783          	lw	a5,-24(s0)
1000323a:	57d8                	lw	a4,44(a5)
1000323c:	1000d7b7          	lui	a5,0x1000d
10003240:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10003244:	87ba                	mv	a5,a4
10003246:	078a                	slli	a5,a5,0x2
10003248:	97ba                	add	a5,a5,a4
1000324a:	078a                	slli	a5,a5,0x2
1000324c:	97b6                	add	a5,a5,a3
1000324e:	43dc                	lw	a5,4(a5)
10003250:	fcf42c23          	sw	a5,-40(s0)
10003254:	fe842783          	lw	a5,-24(s0)
10003258:	fd842703          	lw	a4,-40(s0)
1000325c:	c798                	sw	a4,8(a5)
1000325e:	fd842783          	lw	a5,-40(s0)
10003262:	4798                	lw	a4,8(a5)
10003264:	fe842783          	lw	a5,-24(s0)
10003268:	c7d8                	sw	a4,12(a5)
1000326a:	fd842783          	lw	a5,-40(s0)
1000326e:	479c                	lw	a5,8(a5)
10003270:	fe842703          	lw	a4,-24(s0)
10003274:	0711                	addi	a4,a4,4
10003276:	c3d8                	sw	a4,4(a5)
10003278:	fe842783          	lw	a5,-24(s0)
1000327c:	00478713          	addi	a4,a5,4
10003280:	fd842783          	lw	a5,-40(s0)
10003284:	c798                	sw	a4,8(a5)
10003286:	fe842783          	lw	a5,-24(s0)
1000328a:	57d8                	lw	a4,44(a5)
1000328c:	87ba                	mv	a5,a4
1000328e:	078a                	slli	a5,a5,0x2
10003290:	97ba                	add	a5,a5,a4
10003292:	078a                	slli	a5,a5,0x2
10003294:	1000d737          	lui	a4,0x1000d
10003298:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
1000329c:	973e                	add	a4,a4,a5
1000329e:	fe842783          	lw	a5,-24(s0)
100032a2:	cbd8                	sw	a4,20(a5)
100032a4:	fe842783          	lw	a5,-24(s0)
100032a8:	57d8                	lw	a4,44(a5)
100032aa:	1000d7b7          	lui	a5,0x1000d
100032ae:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
100032b2:	87ba                	mv	a5,a4
100032b4:	078a                	slli	a5,a5,0x2
100032b6:	97ba                	add	a5,a5,a4
100032b8:	078a                	slli	a5,a5,0x2
100032ba:	97b6                	add	a5,a5,a3
100032bc:	439c                	lw	a5,0(a5)
100032be:	fe842703          	lw	a4,-24(s0)
100032c2:	5758                	lw	a4,44(a4)
100032c4:	00178693          	addi	a3,a5,1
100032c8:	1000d7b7          	lui	a5,0x1000d
100032cc:	04878613          	addi	a2,a5,72 # 1000d048 <pxReadyTasksLists>
100032d0:	87ba                	mv	a5,a4
100032d2:	078a                	slli	a5,a5,0x2
100032d4:	97ba                	add	a5,a5,a4
100032d6:	078a                	slli	a5,a5,0x2
100032d8:	97b2                	add	a5,a5,a2
100032da:	c394                	sw	a3,0(a5)

100032dc <.LBE34>:
100032dc:	a0a5                	j	10003344 <.L239>

100032de <.L237>:
    }
    else
    {
        /* The delayed and ready lists cannot be accessed, so hold this task
         * pending until the scheduler is resumed. */
        listINSERT_END( &( xPendingReadyList ), &( pxUnblockedTCB->xEventListItem ) );
100032de:	1000d7b7          	lui	a5,0x1000d
100032e2:	10478793          	addi	a5,a5,260 # 1000d104 <xPendingReadyList>
100032e6:	43dc                	lw	a5,4(a5)
100032e8:	fef42023          	sw	a5,-32(s0)
100032ec:	fe842783          	lw	a5,-24(s0)
100032f0:	fe042703          	lw	a4,-32(s0)
100032f4:	cfd8                	sw	a4,28(a5)
100032f6:	fe042783          	lw	a5,-32(s0)
100032fa:	4798                	lw	a4,8(a5)
100032fc:	fe842783          	lw	a5,-24(s0)
10003300:	d398                	sw	a4,32(a5)
10003302:	fe042783          	lw	a5,-32(s0)
10003306:	479c                	lw	a5,8(a5)
10003308:	fe842703          	lw	a4,-24(s0)
1000330c:	0761                	addi	a4,a4,24
1000330e:	c3d8                	sw	a4,4(a5)
10003310:	fe842783          	lw	a5,-24(s0)
10003314:	01878713          	addi	a4,a5,24
10003318:	fe042783          	lw	a5,-32(s0)
1000331c:	c798                	sw	a4,8(a5)
1000331e:	fe842783          	lw	a5,-24(s0)
10003322:	1000d737          	lui	a4,0x1000d
10003326:	10470713          	addi	a4,a4,260 # 1000d104 <xPendingReadyList>
1000332a:	d798                	sw	a4,40(a5)
1000332c:	1000d7b7          	lui	a5,0x1000d
10003330:	10478793          	addi	a5,a5,260 # 1000d104 <xPendingReadyList>
10003334:	439c                	lw	a5,0(a5)
10003336:	00178713          	addi	a4,a5,1
1000333a:	1000d7b7          	lui	a5,0x1000d
1000333e:	10478793          	addi	a5,a5,260 # 1000d104 <xPendingReadyList>
10003342:	c398                	sw	a4,0(a5)

10003344 <.L239>:
    }

    #if ( configNUMBER_OF_CORES == 1 )
    {
        if( pxUnblockedTCB->uxPriority > pxCurrentTCB->uxPriority )
10003344:	fe842783          	lw	a5,-24(s0)
10003348:	57d8                	lw	a4,44(a5)
1000334a:	1000d7b7          	lui	a5,0x1000d
1000334e:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003352:	57dc                	lw	a5,44(a5)
10003354:	00e7fb63          	bgeu	a5,a4,1000336a <.L240>
        {
            /* Return true if the task removed from the event list has a higher
             * priority than the calling task.  This allows the calling task to know if
             * it should force a context switch now. */
            xReturn = pdTRUE;
10003358:	4785                	li	a5,1
1000335a:	fef42623          	sw	a5,-20(s0)

            /* Mark that a yield is pending in case the user is not using the
             * "xHigherPriorityTaskWoken" parameter to an ISR safe FreeRTOS function. */
            xYieldPendings[ 0 ] = pdTRUE;
1000335e:	1000d7b7          	lui	a5,0x1000d
10003362:	4705                	li	a4,1
10003364:	14e7ac23          	sw	a4,344(a5) # 1000d158 <xYieldPendings>
10003368:	a019                	j	1000336e <.L241>

1000336a <.L240>:
        }
        else
        {
            xReturn = pdFALSE;
1000336a:	fe042623          	sw	zero,-20(s0)

1000336e <.L241>:
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_xTaskRemoveFromEventList( xReturn );
    return xReturn;
1000336e:	fec42783          	lw	a5,-20(s0)
}
10003372:	853e                	mv	a0,a5
10003374:	50f2                	lw	ra,60(sp)
10003376:	5462                	lw	s0,56(sp)
10003378:	6121                	addi	sp,sp,64
1000337a:	8082                	ret

1000337c <vTaskInternalSetTimeOutState>:
    traceRETURN_vTaskSetTimeOutState();
}
/*-----------------------------------------------------------*/

void vTaskInternalSetTimeOutState( TimeOut_t * const pxTimeOut )
{
1000337c:	1101                	addi	sp,sp,-32
1000337e:	ce06                	sw	ra,28(sp)
10003380:	cc22                	sw	s0,24(sp)
10003382:	1000                	addi	s0,sp,32
10003384:	fea42623          	sw	a0,-20(s0)
    traceENTER_vTaskInternalSetTimeOutState( pxTimeOut );

    /* For internal use only as it does not use a critical section. */
    pxTimeOut->xOverflowCount = xNumOfOverflows;
10003388:	1000d7b7          	lui	a5,0x1000d
1000338c:	15c7a703          	lw	a4,348(a5) # 1000d15c <xNumOfOverflows>
10003390:	fec42783          	lw	a5,-20(s0)
10003394:	c398                	sw	a4,0(a5)
    pxTimeOut->xTimeOnEntering = xTickCount;
10003396:	1000d7b7          	lui	a5,0x1000d
1000339a:	1487a703          	lw	a4,328(a5) # 1000d148 <xTickCount>
1000339e:	fec42783          	lw	a5,-20(s0)
100033a2:	c3d8                	sw	a4,4(a5)

    traceRETURN_vTaskInternalSetTimeOutState();
}
100033a4:	0001                	nop
100033a6:	40f2                	lw	ra,28(sp)
100033a8:	4462                	lw	s0,24(sp)
100033aa:	6105                	addi	sp,sp,32
100033ac:	8082                	ret

100033ae <xTaskCheckForTimeOut>:
/*-----------------------------------------------------------*/

BaseType_t xTaskCheckForTimeOut( TimeOut_t * const pxTimeOut,
                                 TickType_t * const pxTicksToWait )
{
100033ae:	7179                	addi	sp,sp,-48
100033b0:	d606                	sw	ra,44(sp)
100033b2:	d422                	sw	s0,40(sp)
100033b4:	1800                	addi	s0,sp,48
100033b6:	fca42e23          	sw	a0,-36(s0)
100033ba:	fcb42c23          	sw	a1,-40(s0)
    traceENTER_xTaskCheckForTimeOut( pxTimeOut, pxTicksToWait );

    configASSERT( pxTimeOut );
    configASSERT( pxTicksToWait );

    taskENTER_CRITICAL();
100033be:	30047073          	csrci	mstatus,8
100033c2:	1000d7b7          	lui	a5,0x1000d
100033c6:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100033ca:	00178713          	addi	a4,a5,1
100033ce:	1000d7b7          	lui	a5,0x1000d
100033d2:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>

100033d6 <.LBB39>:
    {
        /* Minor optimisation.  The tick count cannot change in this block. */
        const TickType_t xConstTickCount = xTickCount;
100033d6:	1000d7b7          	lui	a5,0x1000d
100033da:	1487a783          	lw	a5,328(a5) # 1000d148 <xTickCount>
100033de:	fef42423          	sw	a5,-24(s0)
        const TickType_t xElapsedTime = xConstTickCount - pxTimeOut->xTimeOnEntering;
100033e2:	fdc42783          	lw	a5,-36(s0)
100033e6:	43dc                	lw	a5,4(a5)
100033e8:	fe842703          	lw	a4,-24(s0)
100033ec:	40f707b3          	sub	a5,a4,a5
100033f0:	fef42223          	sw	a5,-28(s0)

        #if ( INCLUDE_xTaskAbortDelay == 1 )
            if( pxCurrentTCB->ucDelayAborted != ( uint8_t ) pdFALSE )
100033f4:	1000d7b7          	lui	a5,0x1000d
100033f8:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100033fc:	0597c783          	lbu	a5,89(a5)
10003400:	cb99                	beqz	a5,10003416 <.L253>
            {
                /* The delay was aborted, which is not the same as a time out,
                 * but has the same result. */
                pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10003402:	1000d7b7          	lui	a5,0x1000d
10003406:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
1000340a:	04078ca3          	sb	zero,89(a5)
                xReturn = pdTRUE;
1000340e:	4785                	li	a5,1
10003410:	fef42623          	sw	a5,-20(s0)
10003414:	a8bd                	j	10003492 <.L254>

10003416 <.L253>:
            }
            else
        #endif

        #if ( INCLUDE_vTaskSuspend == 1 )
            if( *pxTicksToWait == portMAX_DELAY )
10003416:	fd842783          	lw	a5,-40(s0)
1000341a:	4398                	lw	a4,0(a5)
1000341c:	57fd                	li	a5,-1
1000341e:	00f71563          	bne	a4,a5,10003428 <.L255>
            {
                /* If INCLUDE_vTaskSuspend is set to 1 and the block time
                 * specified is the maximum block time then the task should block
                 * indefinitely, and therefore never time out. */
                xReturn = pdFALSE;
10003422:	fe042623          	sw	zero,-20(s0)
10003426:	a0b5                	j	10003492 <.L254>

10003428 <.L255>:
            }
            else
        #endif

        if( ( xNumOfOverflows != pxTimeOut->xOverflowCount ) && ( xConstTickCount >= pxTimeOut->xTimeOnEntering ) )
10003428:	fdc42783          	lw	a5,-36(s0)
1000342c:	4398                	lw	a4,0(a5)
1000342e:	1000d7b7          	lui	a5,0x1000d
10003432:	15c7a783          	lw	a5,348(a5) # 1000d15c <xNumOfOverflows>
10003436:	02f70163          	beq	a4,a5,10003458 <.L256>
1000343a:	fdc42783          	lw	a5,-36(s0)
1000343e:	43dc                	lw	a5,4(a5)
10003440:	fe842703          	lw	a4,-24(s0)
10003444:	00f76a63          	bltu	a4,a5,10003458 <.L256>
            /* The tick count is greater than the time at which
             * vTaskSetTimeout() was called, but has also overflowed since
             * vTaskSetTimeOut() was called.  It must have wrapped all the way
             * around and gone past again. This passed since vTaskSetTimeout()
             * was called. */
            xReturn = pdTRUE;
10003448:	4785                	li	a5,1
1000344a:	fef42623          	sw	a5,-20(s0)
            *pxTicksToWait = ( TickType_t ) 0;
1000344e:	fd842783          	lw	a5,-40(s0)
10003452:	0007a023          	sw	zero,0(a5)
10003456:	a835                	j	10003492 <.L254>

10003458 <.L256>:
        }
        else if( xElapsedTime < *pxTicksToWait )
10003458:	fd842783          	lw	a5,-40(s0)
1000345c:	439c                	lw	a5,0(a5)
1000345e:	fe442703          	lw	a4,-28(s0)
10003462:	02f77163          	bgeu	a4,a5,10003484 <.L257>
        {
            /* Not a genuine timeout. Adjust parameters for time remaining. */
            *pxTicksToWait -= xElapsedTime;
10003466:	fd842783          	lw	a5,-40(s0)
1000346a:	4398                	lw	a4,0(a5)
1000346c:	fe442783          	lw	a5,-28(s0)
10003470:	8f1d                	sub	a4,a4,a5
10003472:	fd842783          	lw	a5,-40(s0)
10003476:	c398                	sw	a4,0(a5)
            vTaskInternalSetTimeOutState( pxTimeOut );
10003478:	fdc42503          	lw	a0,-36(s0)
1000347c:	3701                	jal	1000337c <vTaskInternalSetTimeOutState>
            xReturn = pdFALSE;
1000347e:	fe042623          	sw	zero,-20(s0)
10003482:	a801                	j	10003492 <.L254>

10003484 <.L257>:
        }
        else
        {
            *pxTicksToWait = ( TickType_t ) 0;
10003484:	fd842783          	lw	a5,-40(s0)
10003488:	0007a023          	sw	zero,0(a5)
            xReturn = pdTRUE;
1000348c:	4785                	li	a5,1
1000348e:	fef42623          	sw	a5,-20(s0)

10003492 <.L254>:
        }
    }
    taskEXIT_CRITICAL();
10003492:	1000d7b7          	lui	a5,0x1000d
10003496:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000349a:	fff78713          	addi	a4,a5,-1
1000349e:	1000d7b7          	lui	a5,0x1000d
100034a2:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
100034a6:	1000d7b7          	lui	a5,0x1000d
100034aa:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100034ae:	e399                	bnez	a5,100034b4 <.L258>
100034b0:	30046073          	csrsi	mstatus,8

100034b4 <.L258>:

    traceRETURN_xTaskCheckForTimeOut( xReturn );

    return xReturn;
100034b4:	fec42783          	lw	a5,-20(s0)
}
100034b8:	853e                	mv	a0,a5
100034ba:	50b2                	lw	ra,44(sp)
100034bc:	5422                	lw	s0,40(sp)
100034be:	6145                	addi	sp,sp,48
100034c0:	8082                	ret

100034c2 <vTaskMissedYield>:
/*-----------------------------------------------------------*/

void vTaskMissedYield( void )
{
100034c2:	1141                	addi	sp,sp,-16
100034c4:	c606                	sw	ra,12(sp)
100034c6:	c422                	sw	s0,8(sp)
100034c8:	0800                	addi	s0,sp,16
    traceENTER_vTaskMissedYield();

    /* Must be called from within a critical section. */
    xYieldPendings[ portGET_CORE_ID() ] = pdTRUE;
100034ca:	1000d7b7          	lui	a5,0x1000d
100034ce:	4705                	li	a4,1
100034d0:	14e7ac23          	sw	a4,344(a5) # 1000d158 <xYieldPendings>

    traceRETURN_vTaskMissedYield();
}
100034d4:	0001                	nop
100034d6:	40b2                	lw	ra,12(sp)
100034d8:	4422                	lw	s0,8(sp)
100034da:	0141                	addi	sp,sp,16
100034dc:	8082                	ret

100034de <prvIdleTask>:
 * void prvIdleTask( void *pvParameters );
 *
 */

static portTASK_FUNCTION( prvIdleTask, pvParameters )
{
100034de:	1101                	addi	sp,sp,-32
100034e0:	ce06                	sw	ra,28(sp)
100034e2:	cc22                	sw	s0,24(sp)
100034e4:	1000                	addi	s0,sp,32
100034e6:	fea42623          	sw	a0,-20(s0)

100034ea <.L269>:

    for( ; configCONTROL_INFINITE_LOOP(); )
    {
        /* See if any tasks have deleted themselves - if so then the idle task
         * is responsible for freeing the deleted task's TCB and stack. */
        prvCheckTasksWaitingTermination();
100034ea:	2065                	jal	10003592 <prvCheckTasksWaitingTermination>
100034ec:	bffd                	j	100034ea <.L269>

100034ee <prvInitialiseTaskLists>:

#endif /* portUSING_MPU_WRAPPERS */
/*-----------------------------------------------------------*/

static void prvInitialiseTaskLists( void )
{
100034ee:	1101                	addi	sp,sp,-32
100034f0:	ce06                	sw	ra,28(sp)
100034f2:	cc22                	sw	s0,24(sp)
100034f4:	1000                	addi	s0,sp,32
    UBaseType_t uxPriority;

    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
100034f6:	fe042623          	sw	zero,-20(s0)
100034fa:	a025                	j	10003522 <.L271>

100034fc <.L272>:
    {
        vListInitialise( &( pxReadyTasksLists[ uxPriority ] ) );
100034fc:	fec42703          	lw	a4,-20(s0)
10003500:	87ba                	mv	a5,a4
10003502:	078a                	slli	a5,a5,0x2
10003504:	97ba                	add	a5,a5,a4
10003506:	078a                	slli	a5,a5,0x2
10003508:	1000d737          	lui	a4,0x1000d
1000350c:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
10003510:	97ba                	add	a5,a5,a4
10003512:	853e                	mv	a0,a5
10003514:	161000ef          	jal	10003e74 <vListInitialise>
    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
10003518:	fec42783          	lw	a5,-20(s0)
1000351c:	0785                	addi	a5,a5,1
1000351e:	fef42623          	sw	a5,-20(s0)

10003522 <.L271>:
10003522:	fec42703          	lw	a4,-20(s0)
10003526:	4799                	li	a5,6
10003528:	fce7fae3          	bgeu	a5,a4,100034fc <.L272>
    }

    vListInitialise( &xDelayedTaskList1 );
1000352c:	1000d7b7          	lui	a5,0x1000d
10003530:	0d478513          	addi	a0,a5,212 # 1000d0d4 <xDelayedTaskList1>
10003534:	141000ef          	jal	10003e74 <vListInitialise>
    vListInitialise( &xDelayedTaskList2 );
10003538:	1000d7b7          	lui	a5,0x1000d
1000353c:	0e878513          	addi	a0,a5,232 # 1000d0e8 <xDelayedTaskList2>
10003540:	135000ef          	jal	10003e74 <vListInitialise>
    vListInitialise( &xPendingReadyList );
10003544:	1000d7b7          	lui	a5,0x1000d
10003548:	10478513          	addi	a0,a5,260 # 1000d104 <xPendingReadyList>
1000354c:	129000ef          	jal	10003e74 <vListInitialise>

    #if ( INCLUDE_vTaskDelete == 1 )
    {
        vListInitialise( &xTasksWaitingTermination );
10003550:	1000d7b7          	lui	a5,0x1000d
10003554:	11878513          	addi	a0,a5,280 # 1000d118 <xTasksWaitingTermination>
10003558:	11d000ef          	jal	10003e74 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskDelete */

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        vListInitialise( &xSuspendedTaskList );
1000355c:	1000d7b7          	lui	a5,0x1000d
10003560:	13078513          	addi	a0,a5,304 # 1000d130 <xSuspendedTaskList>
10003564:	111000ef          	jal	10003e74 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskSuspend */

    /* Start with pxDelayedTaskList using list1 and the pxOverflowDelayedTaskList
     * using list2. */
    pxDelayedTaskList = &xDelayedTaskList1;
10003568:	1000d7b7          	lui	a5,0x1000d
1000356c:	1000d737          	lui	a4,0x1000d
10003570:	0d470713          	addi	a4,a4,212 # 1000d0d4 <xDelayedTaskList1>
10003574:	0ee7ae23          	sw	a4,252(a5) # 1000d0fc <pxDelayedTaskList>
    pxOverflowDelayedTaskList = &xDelayedTaskList2;
10003578:	1000d7b7          	lui	a5,0x1000d
1000357c:	1000d737          	lui	a4,0x1000d
10003580:	0e870713          	addi	a4,a4,232 # 1000d0e8 <xDelayedTaskList2>
10003584:	10e7a023          	sw	a4,256(a5) # 1000d100 <pxOverflowDelayedTaskList>
}
10003588:	0001                	nop
1000358a:	40f2                	lw	ra,28(sp)
1000358c:	4462                	lw	s0,24(sp)
1000358e:	6105                	addi	sp,sp,32
10003590:	8082                	ret

10003592 <prvCheckTasksWaitingTermination>:
/*-----------------------------------------------------------*/

static void prvCheckTasksWaitingTermination( void )
{
10003592:	1101                	addi	sp,sp,-32
10003594:	ce06                	sw	ra,28(sp)
10003596:	cc22                	sw	s0,24(sp)
10003598:	1000                	addi	s0,sp,32

1000359a <.LBB40>:
    {
        TCB_t * pxTCB;

        /* uxDeletedTasksWaitingCleanUp is used to prevent taskENTER_CRITICAL()
         * being called too often in the idle task. */
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
1000359a:	a059                	j	10003620 <.L274>

1000359c <.L276>:
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                taskENTER_CRITICAL();
1000359c:	30047073          	csrci	mstatus,8
100035a0:	1000d7b7          	lui	a5,0x1000d
100035a4:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100035a8:	00178713          	addi	a4,a5,1
100035ac:	1000d7b7          	lui	a5,0x1000d
100035b0:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
                {
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xTasksWaitingTermination ) );
100035b4:	1000d7b7          	lui	a5,0x1000d
100035b8:	11878793          	addi	a5,a5,280 # 1000d118 <xTasksWaitingTermination>
100035bc:	47dc                	lw	a5,12(a5)
100035be:	47dc                	lw	a5,12(a5)
100035c0:	fef42623          	sw	a5,-20(s0)
                        ( void ) uxListRemove( &( pxTCB->xStateListItem ) );
100035c4:	fec42783          	lw	a5,-20(s0)
100035c8:	0791                	addi	a5,a5,4
100035ca:	853e                	mv	a0,a5
100035cc:	227000ef          	jal	10003ff2 <uxListRemove>
                        --uxCurrentNumberOfTasks;
100035d0:	1000d7b7          	lui	a5,0x1000d
100035d4:	1447a783          	lw	a5,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
100035d8:	fff78713          	addi	a4,a5,-1
100035dc:	1000d7b7          	lui	a5,0x1000d
100035e0:	14e7a223          	sw	a4,324(a5) # 1000d144 <uxCurrentNumberOfTasks>
                        --uxDeletedTasksWaitingCleanUp;
100035e4:	1000d7b7          	lui	a5,0x1000d
100035e8:	12c7a783          	lw	a5,300(a5) # 1000d12c <uxDeletedTasksWaitingCleanUp>
100035ec:	fff78713          	addi	a4,a5,-1
100035f0:	1000d7b7          	lui	a5,0x1000d
100035f4:	12e7a623          	sw	a4,300(a5) # 1000d12c <uxDeletedTasksWaitingCleanUp>
                    }
                }
                taskEXIT_CRITICAL();
100035f8:	1000d7b7          	lui	a5,0x1000d
100035fc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10003600:	fff78713          	addi	a4,a5,-1
10003604:	1000d7b7          	lui	a5,0x1000d
10003608:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
1000360c:	1000d7b7          	lui	a5,0x1000d
10003610:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10003614:	e399                	bnez	a5,1000361a <.L275>
10003616:	30046073          	csrsi	mstatus,8

1000361a <.L275>:

                prvDeleteTCB( pxTCB );
1000361a:	fec42503          	lw	a0,-20(s0)
1000361e:	2821                	jal	10003636 <prvDeleteTCB>

10003620 <.L274>:
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003620:	1000d7b7          	lui	a5,0x1000d
10003624:	12c7a783          	lw	a5,300(a5) # 1000d12c <uxDeletedTasksWaitingCleanUp>
10003628:	fbb5                	bnez	a5,1000359c <.L276>

1000362a <.LBE40>:
            }
            #endif /* #if( configNUMBER_OF_CORES == 1 ) */
        }
    }
    #endif /* INCLUDE_vTaskDelete */
}
1000362a:	0001                	nop
1000362c:	0001                	nop
1000362e:	40f2                	lw	ra,28(sp)
10003630:	4462                	lw	s0,24(sp)
10003632:	6105                	addi	sp,sp,32
10003634:	8082                	ret

10003636 <prvDeleteTCB>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    static void prvDeleteTCB( TCB_t * pxTCB )
    {
10003636:	1101                	addi	sp,sp,-32
10003638:	ce06                	sw	ra,28(sp)
1000363a:	cc22                	sw	s0,24(sp)
1000363c:	1000                	addi	s0,sp,32
1000363e:	fea42623          	sw	a0,-20(s0)

        #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) && ( portUSING_MPU_WRAPPERS == 0 ) )
        {
            /* The task can only have been allocated dynamically - free both
             * the stack and TCB. */
            vPortFreeStack( pxTCB->pxStack );
10003642:	fec42783          	lw	a5,-20(s0)
10003646:	5b9c                	lw	a5,48(a5)
10003648:	853e                	mv	a0,a5
1000364a:	2b89                	jal	10003b9c <vPortFree>
            vPortFree( pxTCB );
1000364c:	fec42503          	lw	a0,-20(s0)
10003650:	23b1                	jal	10003b9c <vPortFree>
                configASSERT( pxTCB->ucStaticallyAllocated == tskSTATICALLY_ALLOCATED_STACK_AND_TCB );
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
    }
10003652:	0001                	nop
10003654:	40f2                	lw	ra,28(sp)
10003656:	4462                	lw	s0,24(sp)
10003658:	6105                	addi	sp,sp,32
1000365a:	8082                	ret

1000365c <prvResetNextTaskUnblockTime>:

#endif /* INCLUDE_vTaskDelete */
/*-----------------------------------------------------------*/

static void prvResetNextTaskUnblockTime( void )
{
1000365c:	1141                	addi	sp,sp,-16
1000365e:	c606                	sw	ra,12(sp)
10003660:	c422                	sw	s0,8(sp)
10003662:	0800                	addi	s0,sp,16
    if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10003664:	1000d7b7          	lui	a5,0x1000d
10003668:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
1000366c:	439c                	lw	a5,0(a5)
1000366e:	e799                	bnez	a5,1000367c <.L304>
    {
        /* The new current delayed list is empty.  Set xNextTaskUnblockTime to
         * the maximum possible value so it is  extremely unlikely that the
         * if( xTickCount >= xNextTaskUnblockTime ) test will pass until
         * there is an item in the delayed list. */
        xNextTaskUnblockTime = portMAX_DELAY;
10003670:	1000d7b7          	lui	a5,0x1000d
10003674:	577d                	li	a4,-1
10003676:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>
         * the item at the head of the delayed list.  This is the time at
         * which the task at the head of the delayed list should be removed
         * from the Blocked state. */
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
    }
}
1000367a:	a819                	j	10003690 <.L306>

1000367c <.L304>:
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
1000367c:	1000d7b7          	lui	a5,0x1000d
10003680:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
10003684:	47dc                	lw	a5,12(a5)
10003686:	4398                	lw	a4,0(a5)
10003688:	1000d7b7          	lui	a5,0x1000d
1000368c:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>

10003690 <.L306>:
}
10003690:	0001                	nop
10003692:	40b2                	lw	ra,12(sp)
10003694:	4422                	lw	s0,8(sp)
10003696:	0141                	addi	sp,sp,16
10003698:	8082                	ret

1000369a <xTaskGetCurrentTaskHandle>:

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_RECURSIVE_MUTEXES == 1 ) ) || ( configNUMBER_OF_CORES > 1 )

    #if ( configNUMBER_OF_CORES == 1 )
        TaskHandle_t xTaskGetCurrentTaskHandle( void )
        {
1000369a:	1101                	addi	sp,sp,-32
1000369c:	ce06                	sw	ra,28(sp)
1000369e:	cc22                	sw	s0,24(sp)
100036a0:	1000                	addi	s0,sp,32
            traceENTER_xTaskGetCurrentTaskHandle();

            /* A critical section is not required as this is not called from
             * an interrupt and the current TCB will always be the same for any
             * individual execution thread. */
            xReturn = pxCurrentTCB;
100036a2:	1000d7b7          	lui	a5,0x1000d
100036a6:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100036aa:	fef42623          	sw	a5,-20(s0)

            traceRETURN_xTaskGetCurrentTaskHandle( xReturn );

            return xReturn;
100036ae:	fec42783          	lw	a5,-20(s0)
        }
100036b2:	853e                	mv	a0,a5
100036b4:	40f2                	lw	ra,28(sp)
100036b6:	4462                	lw	s0,24(sp)
100036b8:	6105                	addi	sp,sp,32
100036ba:	8082                	ret

100036bc <xTaskPriorityDisinherit>:
/*-----------------------------------------------------------*/

#if ( configUSE_MUTEXES == 1 )

    BaseType_t xTaskPriorityDisinherit( TaskHandle_t const pxMutexHolder )
    {
100036bc:	7179                	addi	sp,sp,-48
100036be:	d606                	sw	ra,44(sp)
100036c0:	d422                	sw	s0,40(sp)
100036c2:	1800                	addi	s0,sp,48
100036c4:	fca42e23          	sw	a0,-36(s0)
        TCB_t * const pxTCB = pxMutexHolder;
100036c8:	fdc42783          	lw	a5,-36(s0)
100036cc:	fef42423          	sw	a5,-24(s0)
        BaseType_t xReturn = pdFALSE;
100036d0:	fe042623          	sw	zero,-20(s0)

        traceENTER_xTaskPriorityDisinherit( pxMutexHolder );

        if( pxMutexHolder != NULL )
100036d4:	fdc42783          	lw	a5,-36(s0)
100036d8:	14078363          	beqz	a5,1000381e <.L326>
             * If the mutex is held by a task then it cannot be given from an
             * interrupt, and if a mutex is given by the holding task then it must
             * be the running state task. */
            configASSERT( pxTCB == pxCurrentTCB );
            configASSERT( pxTCB->uxMutexesHeld );
            ( pxTCB->uxMutexesHeld )--;
100036dc:	fe842783          	lw	a5,-24(s0)
100036e0:	4bbc                	lw	a5,80(a5)
100036e2:	fff78713          	addi	a4,a5,-1
100036e6:	fe842783          	lw	a5,-24(s0)
100036ea:	cbb8                	sw	a4,80(a5)

            /* Has the holder of the mutex inherited the priority of another
             * task? */
            if( pxTCB->uxPriority != pxTCB->uxBasePriority )
100036ec:	fe842783          	lw	a5,-24(s0)
100036f0:	57d8                	lw	a4,44(a5)
100036f2:	fe842783          	lw	a5,-24(s0)
100036f6:	47fc                	lw	a5,76(a5)
100036f8:	12f70363          	beq	a4,a5,1000381e <.L326>
            {
                /* Only disinherit if no other mutexes are held. */
                if( pxTCB->uxMutexesHeld == ( UBaseType_t ) 0 )
100036fc:	fe842783          	lw	a5,-24(s0)
10003700:	4bbc                	lw	a5,80(a5)
10003702:	10079e63          	bnez	a5,1000381e <.L326>
                    /* A task can only have an inherited priority if it holds
                     * the mutex.  If the mutex is held by a task then it cannot be
                     * given from an interrupt, and if a mutex is given by the
                     * holding task then it must be the running state task.  Remove
                     * the holding task from the ready list. */
                    if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10003706:	fe842783          	lw	a5,-24(s0)
1000370a:	0791                	addi	a5,a5,4
1000370c:	853e                	mv	a0,a5
1000370e:	0e5000ef          	jal	10003ff2 <uxListRemove>
10003712:	87aa                	mv	a5,a0
10003714:	e395                	bnez	a5,10003738 <.L327>
                    {
                        portRESET_READY_PRIORITY( pxTCB->uxPriority, uxTopReadyPriority );
10003716:	fe842783          	lw	a5,-24(s0)
1000371a:	57dc                	lw	a5,44(a5)
1000371c:	4705                	li	a4,1
1000371e:	00f717b3          	sll	a5,a4,a5
10003722:	fff7c713          	not	a4,a5
10003726:	1000d7b7          	lui	a5,0x1000d
1000372a:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
1000372e:	8f7d                	and	a4,a4,a5
10003730:	1000d7b7          	lui	a5,0x1000d
10003734:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

10003738 <.L327>:
                    }

                    /* Disinherit the priority before adding the task into the
                     * new  ready list. */
                    traceTASK_PRIORITY_DISINHERIT( pxTCB, pxTCB->uxBasePriority );
                    pxTCB->uxPriority = pxTCB->uxBasePriority;
10003738:	fe842783          	lw	a5,-24(s0)
1000373c:	47f8                	lw	a4,76(a5)
1000373e:	fe842783          	lw	a5,-24(s0)
10003742:	d7d8                	sw	a4,44(a5)

                    /* Reset the event list item value.  It cannot be in use for
                     * any other purpose if this task is running, and it must be
                     * running to give back the mutex. */
                    listSET_LIST_ITEM_VALUE( &( pxTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) pxTCB->uxPriority );
10003744:	fe842783          	lw	a5,-24(s0)
10003748:	57dc                	lw	a5,44(a5)
1000374a:	471d                	li	a4,7
1000374c:	8f1d                	sub	a4,a4,a5
1000374e:	fe842783          	lw	a5,-24(s0)
10003752:	cf98                	sw	a4,24(a5)
                    prvAddTaskToReadyList( pxTCB );
10003754:	fe842783          	lw	a5,-24(s0)
10003758:	57dc                	lw	a5,44(a5)
1000375a:	4705                	li	a4,1
1000375c:	00f71733          	sll	a4,a4,a5
10003760:	1000d7b7          	lui	a5,0x1000d
10003764:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
10003768:	8f5d                	or	a4,a4,a5
1000376a:	1000d7b7          	lui	a5,0x1000d
1000376e:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

10003772 <.LBB43>:
10003772:	fe842783          	lw	a5,-24(s0)
10003776:	57d8                	lw	a4,44(a5)
10003778:	1000d7b7          	lui	a5,0x1000d
1000377c:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
10003780:	87ba                	mv	a5,a4
10003782:	078a                	slli	a5,a5,0x2
10003784:	97ba                	add	a5,a5,a4
10003786:	078a                	slli	a5,a5,0x2
10003788:	97b6                	add	a5,a5,a3
1000378a:	43dc                	lw	a5,4(a5)
1000378c:	fef42223          	sw	a5,-28(s0)
10003790:	fe842783          	lw	a5,-24(s0)
10003794:	fe442703          	lw	a4,-28(s0)
10003798:	c798                	sw	a4,8(a5)
1000379a:	fe442783          	lw	a5,-28(s0)
1000379e:	4798                	lw	a4,8(a5)
100037a0:	fe842783          	lw	a5,-24(s0)
100037a4:	c7d8                	sw	a4,12(a5)
100037a6:	fe442783          	lw	a5,-28(s0)
100037aa:	479c                	lw	a5,8(a5)
100037ac:	fe842703          	lw	a4,-24(s0)
100037b0:	0711                	addi	a4,a4,4
100037b2:	c3d8                	sw	a4,4(a5)
100037b4:	fe842783          	lw	a5,-24(s0)
100037b8:	00478713          	addi	a4,a5,4
100037bc:	fe442783          	lw	a5,-28(s0)
100037c0:	c798                	sw	a4,8(a5)
100037c2:	fe842783          	lw	a5,-24(s0)
100037c6:	57d8                	lw	a4,44(a5)
100037c8:	87ba                	mv	a5,a4
100037ca:	078a                	slli	a5,a5,0x2
100037cc:	97ba                	add	a5,a5,a4
100037ce:	078a                	slli	a5,a5,0x2
100037d0:	1000d737          	lui	a4,0x1000d
100037d4:	04870713          	addi	a4,a4,72 # 1000d048 <pxReadyTasksLists>
100037d8:	973e                	add	a4,a4,a5
100037da:	fe842783          	lw	a5,-24(s0)
100037de:	cbd8                	sw	a4,20(a5)
100037e0:	fe842783          	lw	a5,-24(s0)
100037e4:	57d8                	lw	a4,44(a5)
100037e6:	1000d7b7          	lui	a5,0x1000d
100037ea:	04878693          	addi	a3,a5,72 # 1000d048 <pxReadyTasksLists>
100037ee:	87ba                	mv	a5,a4
100037f0:	078a                	slli	a5,a5,0x2
100037f2:	97ba                	add	a5,a5,a4
100037f4:	078a                	slli	a5,a5,0x2
100037f6:	97b6                	add	a5,a5,a3
100037f8:	439c                	lw	a5,0(a5)
100037fa:	fe842703          	lw	a4,-24(s0)
100037fe:	5758                	lw	a4,44(a4)
10003800:	00178693          	addi	a3,a5,1
10003804:	1000d7b7          	lui	a5,0x1000d
10003808:	04878613          	addi	a2,a5,72 # 1000d048 <pxReadyTasksLists>
1000380c:	87ba                	mv	a5,a4
1000380e:	078a                	slli	a5,a5,0x2
10003810:	97ba                	add	a5,a5,a4
10003812:	078a                	slli	a5,a5,0x2
10003814:	97b2                	add	a5,a5,a2
10003816:	c394                	sw	a3,0(a5)

10003818 <.LBE43>:
                     * in an order different to that in which they were taken.
                     * If a context switch did not occur when the first mutex was
                     * returned, even if a task was waiting on it, then a context
                     * switch should occur when the last mutex is returned whether
                     * a task is waiting on it or not. */
                    xReturn = pdTRUE;
10003818:	4785                	li	a5,1
1000381a:	fef42623          	sw	a5,-20(s0)

1000381e <.L326>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xTaskPriorityDisinherit( xReturn );

        return xReturn;
1000381e:	fec42783          	lw	a5,-20(s0)
    }
10003822:	853e                	mv	a0,a5
10003824:	50b2                	lw	ra,44(sp)
10003826:	5422                	lw	s0,40(sp)
10003828:	6145                	addi	sp,sp,48
1000382a:	8082                	ret

1000382c <prvAddCurrentTaskToDelayedList>:
#endif /* if ( ( configGENERATE_RUN_TIME_STATS == 1 ) && ( INCLUDE_xTaskGetIdleTaskHandle == 1 ) ) */
/*-----------------------------------------------------------*/

static void prvAddCurrentTaskToDelayedList( TickType_t xTicksToWait,
                                            const BaseType_t xCanBlockIndefinitely )
{
1000382c:	7139                	addi	sp,sp,-64
1000382e:	de06                	sw	ra,60(sp)
10003830:	dc22                	sw	s0,56(sp)
10003832:	0080                	addi	s0,sp,64
10003834:	fca42623          	sw	a0,-52(s0)
10003838:	fcb42423          	sw	a1,-56(s0)
    TickType_t xTimeToWake;
    const TickType_t xConstTickCount = xTickCount;
1000383c:	1000d7b7          	lui	a5,0x1000d
10003840:	1487a783          	lw	a5,328(a5) # 1000d148 <xTickCount>
10003844:	fef42623          	sw	a5,-20(s0)
    List_t * const pxDelayedList = pxDelayedTaskList;
10003848:	1000d7b7          	lui	a5,0x1000d
1000384c:	0fc7a783          	lw	a5,252(a5) # 1000d0fc <pxDelayedTaskList>
10003850:	fef42423          	sw	a5,-24(s0)
    List_t * const pxOverflowDelayedList = pxOverflowDelayedTaskList;
10003854:	1000d7b7          	lui	a5,0x1000d
10003858:	1007a783          	lw	a5,256(a5) # 1000d100 <pxOverflowDelayedTaskList>
1000385c:	fef42223          	sw	a5,-28(s0)
    #if ( INCLUDE_xTaskAbortDelay == 1 )
    {
        /* About to enter a delayed list, so ensure the ucDelayAborted flag is
         * reset to pdFALSE so it can be detected as having been set to pdTRUE
         * when the task leaves the Blocked state. */
        pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10003860:	1000d7b7          	lui	a5,0x1000d
10003864:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003868:	04078ca3          	sb	zero,89(a5)
    }
    #endif

    /* Remove the task from the ready list before adding it to the blocked list
     * as the same list item is used for both lists. */
    if( uxListRemove( &( pxCurrentTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
1000386c:	1000d7b7          	lui	a5,0x1000d
10003870:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003874:	0791                	addi	a5,a5,4
10003876:	853e                	mv	a0,a5
10003878:	2fad                	jal	10003ff2 <uxListRemove>
1000387a:	87aa                	mv	a5,a0
1000387c:	e785                	bnez	a5,100038a4 <.L418>
    {
        /* The current task must be in a ready list, so there is no need to
         * check, and the port reset macro can be called directly. */
        portRESET_READY_PRIORITY( pxCurrentTCB->uxPriority, uxTopReadyPriority );
1000387e:	1000d7b7          	lui	a5,0x1000d
10003882:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003886:	57dc                	lw	a5,44(a5)
10003888:	4705                	li	a4,1
1000388a:	00f717b3          	sll	a5,a4,a5
1000388e:	fff7c713          	not	a4,a5
10003892:	1000d7b7          	lui	a5,0x1000d
10003896:	14c7a783          	lw	a5,332(a5) # 1000d14c <uxTopReadyPriority>
1000389a:	8f7d                	and	a4,a4,a5
1000389c:	1000d7b7          	lui	a5,0x1000d
100038a0:	14e7a623          	sw	a4,332(a5) # 1000d14c <uxTopReadyPriority>

100038a4 <.L418>:
        mtCOVERAGE_TEST_MARKER();
    }

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        if( ( xTicksToWait == portMAX_DELAY ) && ( xCanBlockIndefinitely != pdFALSE ) )
100038a4:	fcc42703          	lw	a4,-52(s0)
100038a8:	57fd                	li	a5,-1
100038aa:	08f71463          	bne	a4,a5,10003932 <.L419>
100038ae:	fc842783          	lw	a5,-56(s0)
100038b2:	c3c1                	beqz	a5,10003932 <.L419>

100038b4 <.LBB53>:
        {
            /* Add the task to the suspended task list instead of a delayed task
             * list to ensure it is not woken by a timing event.  It will block
             * indefinitely. */
            listINSERT_END( &xSuspendedTaskList, &( pxCurrentTCB->xStateListItem ) );
100038b4:	1000d7b7          	lui	a5,0x1000d
100038b8:	13078793          	addi	a5,a5,304 # 1000d130 <xSuspendedTaskList>
100038bc:	43dc                	lw	a5,4(a5)
100038be:	fef42023          	sw	a5,-32(s0)
100038c2:	1000d7b7          	lui	a5,0x1000d
100038c6:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100038ca:	fe042703          	lw	a4,-32(s0)
100038ce:	c798                	sw	a4,8(a5)
100038d0:	1000d7b7          	lui	a5,0x1000d
100038d4:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100038d8:	fe042703          	lw	a4,-32(s0)
100038dc:	4718                	lw	a4,8(a4)
100038de:	c7d8                	sw	a4,12(a5)
100038e0:	1000d7b7          	lui	a5,0x1000d
100038e4:	0447a703          	lw	a4,68(a5) # 1000d044 <pxCurrentTCB>
100038e8:	fe042783          	lw	a5,-32(s0)
100038ec:	479c                	lw	a5,8(a5)
100038ee:	0711                	addi	a4,a4,4
100038f0:	c3d8                	sw	a4,4(a5)
100038f2:	1000d7b7          	lui	a5,0x1000d
100038f6:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
100038fa:	00478713          	addi	a4,a5,4
100038fe:	fe042783          	lw	a5,-32(s0)
10003902:	c798                	sw	a4,8(a5)
10003904:	1000d7b7          	lui	a5,0x1000d
10003908:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
1000390c:	1000d737          	lui	a4,0x1000d
10003910:	13070713          	addi	a4,a4,304 # 1000d130 <xSuspendedTaskList>
10003914:	cbd8                	sw	a4,20(a5)
10003916:	1000d7b7          	lui	a5,0x1000d
1000391a:	13078793          	addi	a5,a5,304 # 1000d130 <xSuspendedTaskList>
1000391e:	439c                	lw	a5,0(a5)
10003920:	00178713          	addi	a4,a5,1
10003924:	1000d7b7          	lui	a5,0x1000d
10003928:	13078793          	addi	a5,a5,304 # 1000d130 <xSuspendedTaskList>
1000392c:	c398                	sw	a4,0(a5)

1000392e <.LBE53>:
1000392e:	0001                	nop

        /* Avoid compiler warning when INCLUDE_vTaskSuspend is not 1. */
        ( void ) xCanBlockIndefinitely;
    }
    #endif /* INCLUDE_vTaskSuspend */
}
10003930:	a0b5                	j	1000399c <.L422>

10003932 <.L419>:
            xTimeToWake = xConstTickCount + xTicksToWait;
10003932:	fec42703          	lw	a4,-20(s0)
10003936:	fcc42783          	lw	a5,-52(s0)
1000393a:	97ba                	add	a5,a5,a4
1000393c:	fcf42e23          	sw	a5,-36(s0)
            listSET_LIST_ITEM_VALUE( &( pxCurrentTCB->xStateListItem ), xTimeToWake );
10003940:	1000d7b7          	lui	a5,0x1000d
10003944:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003948:	fdc42703          	lw	a4,-36(s0)
1000394c:	c3d8                	sw	a4,4(a5)
            if( xTimeToWake < xConstTickCount )
1000394e:	fdc42703          	lw	a4,-36(s0)
10003952:	fec42783          	lw	a5,-20(s0)
10003956:	00f77c63          	bgeu	a4,a5,1000396e <.L421>
                vListInsert( pxOverflowDelayedList, &( pxCurrentTCB->xStateListItem ) );
1000395a:	1000d7b7          	lui	a5,0x1000d
1000395e:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003962:	0791                	addi	a5,a5,4
10003964:	85be                	mv	a1,a5
10003966:	fe442503          	lw	a0,-28(s0)
1000396a:	23cd                	jal	10003f4c <vListInsert>
}
1000396c:	a805                	j	1000399c <.L422>

1000396e <.L421>:
                vListInsert( pxDelayedList, &( pxCurrentTCB->xStateListItem ) );
1000396e:	1000d7b7          	lui	a5,0x1000d
10003972:	0447a783          	lw	a5,68(a5) # 1000d044 <pxCurrentTCB>
10003976:	0791                	addi	a5,a5,4
10003978:	85be                	mv	a1,a5
1000397a:	fe842503          	lw	a0,-24(s0)
1000397e:	23f9                	jal	10003f4c <vListInsert>
                if( xTimeToWake < xNextTaskUnblockTime )
10003980:	1000d7b7          	lui	a5,0x1000d
10003984:	1647a783          	lw	a5,356(a5) # 1000d164 <xNextTaskUnblockTime>
10003988:	fdc42703          	lw	a4,-36(s0)
1000398c:	00f77863          	bgeu	a4,a5,1000399c <.L422>
                    xNextTaskUnblockTime = xTimeToWake;
10003990:	1000d7b7          	lui	a5,0x1000d
10003994:	fdc42703          	lw	a4,-36(s0)
10003998:	16e7a223          	sw	a4,356(a5) # 1000d164 <xNextTaskUnblockTime>

1000399c <.L422>:
}
1000399c:	0001                	nop
1000399e:	50f2                	lw	ra,60(sp)
100039a0:	5462                	lw	s0,56(sp)
100039a2:	6121                	addi	sp,sp,64
100039a4:	8082                	ret

100039a6 <pvPortMalloc>:
PRIVILEGED_DATA static size_t xNumberOfSuccessfulFrees = ( size_t ) 0U;

/*-----------------------------------------------------------*/

void * pvPortMalloc( size_t xWantedSize )
{
100039a6:	7139                	addi	sp,sp,-64
100039a8:	de06                	sw	ra,60(sp)
100039aa:	dc22                	sw	s0,56(sp)
100039ac:	0080                	addi	s0,sp,64
100039ae:	fca42623          	sw	a0,-52(s0)
    BlockLink_t * pxBlock;
    BlockLink_t * pxPreviousBlock;
    BlockLink_t * pxNewBlockLink;
    void * pvReturn = NULL;
100039b2:	fe042223          	sw	zero,-28(s0)
    size_t xAdditionalRequiredSize;
    size_t xAllocatedBlockSize = 0;
100039b6:	fe042023          	sw	zero,-32(s0)

    if( xWantedSize > 0 )
100039ba:	fcc42783          	lw	a5,-52(s0)
100039be:	cfb9                	beqz	a5,10003a1c <.L2>
    {
        /* The wanted size must be increased so it can contain a BlockLink_t
         * structure in addition to the requested amount of bytes. */
        if( heapADD_WILL_OVERFLOW( xWantedSize, xHeapStructSize ) == 0 )
100039c0:	47c1                	li	a5,16
100039c2:	fff7c793          	not	a5,a5
100039c6:	fcc42703          	lw	a4,-52(s0)
100039ca:	04e7e763          	bltu	a5,a4,10003a18 <.L3>
        {
            xWantedSize += xHeapStructSize;
100039ce:	47c1                	li	a5,16
100039d0:	fcc42703          	lw	a4,-52(s0)
100039d4:	97ba                	add	a5,a5,a4
100039d6:	fcf42623          	sw	a5,-52(s0)

            /* Ensure that blocks are always aligned to the required number
             * of bytes. */
            if( ( xWantedSize & portBYTE_ALIGNMENT_MASK ) != 0x00 )
100039da:	fcc42783          	lw	a5,-52(s0)
100039de:	8bbd                	andi	a5,a5,15
100039e0:	cf95                	beqz	a5,10003a1c <.L2>
            {
                /* Byte alignment required. */
                xAdditionalRequiredSize = portBYTE_ALIGNMENT - ( xWantedSize & portBYTE_ALIGNMENT_MASK );
100039e2:	fcc42783          	lw	a5,-52(s0)
100039e6:	8bbd                	andi	a5,a5,15
100039e8:	4741                	li	a4,16
100039ea:	40f707b3          	sub	a5,a4,a5
100039ee:	fcf42e23          	sw	a5,-36(s0)

                if( heapADD_WILL_OVERFLOW( xWantedSize, xAdditionalRequiredSize ) == 0 )
100039f2:	fdc42783          	lw	a5,-36(s0)
100039f6:	fff7c793          	not	a5,a5
100039fa:	fcc42703          	lw	a4,-52(s0)
100039fe:	00e7ea63          	bltu	a5,a4,10003a12 <.L4>
                {
                    xWantedSize += xAdditionalRequiredSize;
10003a02:	fcc42703          	lw	a4,-52(s0)
10003a06:	fdc42783          	lw	a5,-36(s0)
10003a0a:	97ba                	add	a5,a5,a4
10003a0c:	fcf42623          	sw	a5,-52(s0)
10003a10:	a031                	j	10003a1c <.L2>

10003a12 <.L4>:
                }
                else
                {
                    xWantedSize = 0;
10003a12:	fc042623          	sw	zero,-52(s0)
10003a16:	a019                	j	10003a1c <.L2>

10003a18 <.L3>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        else
        {
            xWantedSize = 0;
10003a18:	fc042623          	sw	zero,-52(s0)

10003a1c <.L2>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    vTaskSuspendAll();
10003a1c:	f35fe0ef          	jal	10002950 <vTaskSuspendAll>
    {
        /* If this is the first call to malloc then the heap will require
         * initialisation to setup the list of free blocks. */
        if( pxEnd == NULL )
10003a20:	1001d7b7          	lui	a5,0x1001d
10003a24:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <pxEnd>
10003a28:	e391                	bnez	a5,10003a2c <.L5>
        {
            prvHeapInit();
10003a2a:	2439                	jal	10003c38 <prvHeapInit>

10003a2c <.L5>:

        /* Check the block size we are trying to allocate is not so large that the
         * top bit is set.  The top bit of the block size member of the BlockLink_t
         * structure is used to determine who owns the block - the application or
         * the kernel, so it must be free. */
        if( heapBLOCK_SIZE_IS_VALID( xWantedSize ) != 0 )
10003a2c:	fcc42783          	lw	a5,-52(s0)
10003a30:	1407c963          	bltz	a5,10003b82 <.L6>
        {
            if( ( xWantedSize > 0 ) && ( xWantedSize <= xFreeBytesRemaining ) )
10003a34:	fcc42783          	lw	a5,-52(s0)
10003a38:	14078563          	beqz	a5,10003b82 <.L6>
10003a3c:	1001d7b7          	lui	a5,0x1001d
10003a40:	d707a783          	lw	a5,-656(a5) # 1001cd70 <xFreeBytesRemaining>
10003a44:	fcc42703          	lw	a4,-52(s0)
10003a48:	12e7ed63          	bltu	a5,a4,10003b82 <.L6>
            {
                /* Traverse the list from the start (lowest address) block until
                 * one of adequate size is found. */
                pxPreviousBlock = &xStart;
10003a4c:	1001d7b7          	lui	a5,0x1001d
10003a50:	d6478793          	addi	a5,a5,-668 # 1001cd64 <xStart>
10003a54:	fef42423          	sw	a5,-24(s0)
                pxBlock = heapPROTECT_BLOCK_POINTER( xStart.pxNextFreeBlock );
10003a58:	1001d7b7          	lui	a5,0x1001d
10003a5c:	d6478793          	addi	a5,a5,-668 # 1001cd64 <xStart>
10003a60:	439c                	lw	a5,0(a5)
10003a62:	fef42623          	sw	a5,-20(s0)
                heapVALIDATE_BLOCK_POINTER( pxBlock );

                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10003a66:	a811                	j	10003a7a <.L7>

10003a68 <.L9>:
                {
                    pxPreviousBlock = pxBlock;
10003a68:	fec42783          	lw	a5,-20(s0)
10003a6c:	fef42423          	sw	a5,-24(s0)
                    pxBlock = heapPROTECT_BLOCK_POINTER( pxBlock->pxNextFreeBlock );
10003a70:	fec42783          	lw	a5,-20(s0)
10003a74:	439c                	lw	a5,0(a5)
10003a76:	fef42623          	sw	a5,-20(s0)

10003a7a <.L7>:
                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10003a7a:	fec42783          	lw	a5,-20(s0)
10003a7e:	43dc                	lw	a5,4(a5)
10003a80:	fcc42703          	lw	a4,-52(s0)
10003a84:	00e7f663          	bgeu	a5,a4,10003a90 <.L8>
10003a88:	fec42783          	lw	a5,-20(s0)
10003a8c:	439c                	lw	a5,0(a5)
10003a8e:	ffe9                	bnez	a5,10003a68 <.L9>

10003a90 <.L8>:
                    heapVALIDATE_BLOCK_POINTER( pxBlock );
                }

                /* If the end marker was reached then a block of adequate size
                 * was not found. */
                if( pxBlock != pxEnd )
10003a90:	1001d7b7          	lui	a5,0x1001d
10003a94:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <pxEnd>
10003a98:	fec42703          	lw	a4,-20(s0)
10003a9c:	0ef70363          	beq	a4,a5,10003b82 <.L6>
                {
                    /* Return the memory space pointed to - jumping over the
                     * BlockLink_t structure at its start. */
                    pvReturn = ( void * ) ( ( ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxPreviousBlock->pxNextFreeBlock ) ) + xHeapStructSize );
10003aa0:	fe842783          	lw	a5,-24(s0)
10003aa4:	4398                	lw	a4,0(a5)
10003aa6:	47c1                	li	a5,16
10003aa8:	97ba                	add	a5,a5,a4
10003aaa:	fef42223          	sw	a5,-28(s0)
                    heapVALIDATE_BLOCK_POINTER( pvReturn );

                    /* This block is being returned for use so must be taken out
                     * of the list of free blocks. */
                    pxPreviousBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
10003aae:	fec42783          	lw	a5,-20(s0)
10003ab2:	4398                	lw	a4,0(a5)
10003ab4:	fe842783          	lw	a5,-24(s0)
10003ab8:	c398                	sw	a4,0(a5)

                    /* If the block is larger than required it can be split into
                     * two. */
                    configASSERT( heapSUBTRACT_WILL_UNDERFLOW( pxBlock->xBlockSize, xWantedSize ) == 0 );

                    if( ( pxBlock->xBlockSize - xWantedSize ) > heapMINIMUM_BLOCK_SIZE )
10003aba:	fec42783          	lw	a5,-20(s0)
10003abe:	43d8                	lw	a4,4(a5)
10003ac0:	fcc42783          	lw	a5,-52(s0)
10003ac4:	8f1d                	sub	a4,a4,a5
10003ac6:	47c1                	li	a5,16
10003ac8:	0786                	slli	a5,a5,0x1
10003aca:	04e7f263          	bgeu	a5,a4,10003b0e <.L10>
                    {
                        /* This block is to be split into two.  Create a new
                         * block following the number of bytes requested. The void
                         * cast is used to prevent byte alignment warnings from the
                         * compiler. */
                        pxNewBlockLink = ( void * ) ( ( ( uint8_t * ) pxBlock ) + xWantedSize );
10003ace:	fec42703          	lw	a4,-20(s0)
10003ad2:	fcc42783          	lw	a5,-52(s0)
10003ad6:	97ba                	add	a5,a5,a4
10003ad8:	fcf42c23          	sw	a5,-40(s0)
                        configASSERT( ( ( ( size_t ) pxNewBlockLink ) & portBYTE_ALIGNMENT_MASK ) == 0 );

                        /* Calculate the sizes of two blocks split from the
                         * single block. */
                        pxNewBlockLink->xBlockSize = pxBlock->xBlockSize - xWantedSize;
10003adc:	fec42783          	lw	a5,-20(s0)
10003ae0:	43d8                	lw	a4,4(a5)
10003ae2:	fcc42783          	lw	a5,-52(s0)
10003ae6:	8f1d                	sub	a4,a4,a5
10003ae8:	fd842783          	lw	a5,-40(s0)
10003aec:	c3d8                	sw	a4,4(a5)
                        pxBlock->xBlockSize = xWantedSize;
10003aee:	fec42783          	lw	a5,-20(s0)
10003af2:	fcc42703          	lw	a4,-52(s0)
10003af6:	c3d8                	sw	a4,4(a5)

                        /* Insert the new block into the list of free blocks. */
                        pxNewBlockLink->pxNextFreeBlock = pxPreviousBlock->pxNextFreeBlock;
10003af8:	fe842783          	lw	a5,-24(s0)
10003afc:	4398                	lw	a4,0(a5)
10003afe:	fd842783          	lw	a5,-40(s0)
10003b02:	c398                	sw	a4,0(a5)
                        pxPreviousBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxNewBlockLink );
10003b04:	fe842783          	lw	a5,-24(s0)
10003b08:	fd842703          	lw	a4,-40(s0)
10003b0c:	c398                	sw	a4,0(a5)

10003b0e <.L10>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xFreeBytesRemaining -= pxBlock->xBlockSize;
10003b0e:	1001d7b7          	lui	a5,0x1001d
10003b12:	d707a703          	lw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>
10003b16:	fec42783          	lw	a5,-20(s0)
10003b1a:	43dc                	lw	a5,4(a5)
10003b1c:	8f1d                	sub	a4,a4,a5
10003b1e:	1001d7b7          	lui	a5,0x1001d
10003b22:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>

                    if( xFreeBytesRemaining < xMinimumEverFreeBytesRemaining )
10003b26:	1001d7b7          	lui	a5,0x1001d
10003b2a:	d707a703          	lw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>
10003b2e:	1001d7b7          	lui	a5,0x1001d
10003b32:	d747a783          	lw	a5,-652(a5) # 1001cd74 <xMinimumEverFreeBytesRemaining>
10003b36:	00f77a63          	bgeu	a4,a5,10003b4a <.L11>
                    {
                        xMinimumEverFreeBytesRemaining = xFreeBytesRemaining;
10003b3a:	1001d7b7          	lui	a5,0x1001d
10003b3e:	d707a703          	lw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>
10003b42:	1001d7b7          	lui	a5,0x1001d
10003b46:	d6e7aa23          	sw	a4,-652(a5) # 1001cd74 <xMinimumEverFreeBytesRemaining>

10003b4a <.L11>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xAllocatedBlockSize = pxBlock->xBlockSize;
10003b4a:	fec42783          	lw	a5,-20(s0)
10003b4e:	43dc                	lw	a5,4(a5)
10003b50:	fef42023          	sw	a5,-32(s0)

                    /* The block is being returned - it is allocated and owned
                     * by the application and has no "next" block. */
                    heapALLOCATE_BLOCK( pxBlock );
10003b54:	fec42783          	lw	a5,-20(s0)
10003b58:	43d8                	lw	a4,4(a5)
10003b5a:	800007b7          	lui	a5,0x80000
10003b5e:	8f5d                	or	a4,a4,a5
10003b60:	fec42783          	lw	a5,-20(s0)
10003b64:	c3d8                	sw	a4,4(a5)
                    pxBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10003b66:	fec42783          	lw	a5,-20(s0)
10003b6a:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ffc0000>
                    xNumberOfSuccessfulAllocations++;
10003b6e:	1001d7b7          	lui	a5,0x1001d
10003b72:	d787a783          	lw	a5,-648(a5) # 1001cd78 <xNumberOfSuccessfulAllocations>
10003b76:	00178713          	addi	a4,a5,1
10003b7a:	1001d7b7          	lui	a5,0x1001d
10003b7e:	d6e7ac23          	sw	a4,-648(a5) # 1001cd78 <xNumberOfSuccessfulAllocations>

10003b82 <.L6>:
        traceMALLOC( pvReturn, xAllocatedBlockSize );

        /* Prevent compiler warnings when trace macros are not used. */
        ( void ) xAllocatedBlockSize;
    }
    ( void ) xTaskResumeAll();
10003b82:	df5fe0ef          	jal	10002976 <xTaskResumeAll>

    #if ( configUSE_MALLOC_FAILED_HOOK == 1 )
    {
        if( pvReturn == NULL )
10003b86:	fe442783          	lw	a5,-28(s0)
10003b8a:	e391                	bnez	a5,10003b8e <.L12>
        {
            vApplicationMallocFailedHook();
10003b8c:	246d                	jal	10003e36 <vApplicationMallocFailedHook>

10003b8e <.L12>:
        }
    }
    #endif /* if ( configUSE_MALLOC_FAILED_HOOK == 1 ) */

    configASSERT( ( ( ( size_t ) pvReturn ) & ( size_t ) portBYTE_ALIGNMENT_MASK ) == 0 );
    return pvReturn;
10003b8e:	fe442783          	lw	a5,-28(s0)
}
10003b92:	853e                	mv	a0,a5
10003b94:	50f2                	lw	ra,60(sp)
10003b96:	5462                	lw	s0,56(sp)
10003b98:	6121                	addi	sp,sp,64
10003b9a:	8082                	ret

10003b9c <vPortFree>:
/*-----------------------------------------------------------*/

void vPortFree( void * pv )
{
10003b9c:	7179                	addi	sp,sp,-48
10003b9e:	d606                	sw	ra,44(sp)
10003ba0:	d422                	sw	s0,40(sp)
10003ba2:	1800                	addi	s0,sp,48
10003ba4:	fca42e23          	sw	a0,-36(s0)
    uint8_t * puc = ( uint8_t * ) pv;
10003ba8:	fdc42783          	lw	a5,-36(s0)
10003bac:	fef42623          	sw	a5,-20(s0)
    BlockLink_t * pxLink;

    if( pv != NULL )
10003bb0:	fdc42783          	lw	a5,-36(s0)
10003bb4:	cfad                	beqz	a5,10003c2e <.L16>
    {
        /* The memory being freed will have an BlockLink_t structure immediately
         * before it. */
        puc -= xHeapStructSize;
10003bb6:	47c1                	li	a5,16
10003bb8:	40f007b3          	neg	a5,a5
10003bbc:	fec42703          	lw	a4,-20(s0)
10003bc0:	97ba                	add	a5,a5,a4
10003bc2:	fef42623          	sw	a5,-20(s0)

        /* This casting is to keep the compiler from issuing warnings. */
        pxLink = ( void * ) puc;
10003bc6:	fec42783          	lw	a5,-20(s0)
10003bca:	fef42423          	sw	a5,-24(s0)

        heapVALIDATE_BLOCK_POINTER( pxLink );
        configASSERT( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 );
        configASSERT( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) );

        if( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 )
10003bce:	fe842783          	lw	a5,-24(s0)
10003bd2:	43dc                	lw	a5,4(a5)
10003bd4:	0407dd63          	bgez	a5,10003c2e <.L16>
        {
            if( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) )
10003bd8:	fe842783          	lw	a5,-24(s0)
10003bdc:	439c                	lw	a5,0(a5)
10003bde:	eba1                	bnez	a5,10003c2e <.L16>
            {
                /* The block is being returned to the heap - it is no longer
                 * allocated. */
                heapFREE_BLOCK( pxLink );
10003be0:	fe842783          	lw	a5,-24(s0)
10003be4:	43d8                	lw	a4,4(a5)
10003be6:	800007b7          	lui	a5,0x80000
10003bea:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6ffbffff>
10003bec:	8f7d                	and	a4,a4,a5
10003bee:	fe842783          	lw	a5,-24(s0)
10003bf2:	c3d8                	sw	a4,4(a5)
                        ( void ) memset( puc + xHeapStructSize, 0, pxLink->xBlockSize - xHeapStructSize );
                    }
                }
                #endif

                vTaskSuspendAll();
10003bf4:	d5dfe0ef          	jal	10002950 <vTaskSuspendAll>
                {
                    /* Add this block to the list of free blocks. */
                    xFreeBytesRemaining += pxLink->xBlockSize;
10003bf8:	fe842783          	lw	a5,-24(s0)
10003bfc:	43d8                	lw	a4,4(a5)
10003bfe:	1001d7b7          	lui	a5,0x1001d
10003c02:	d707a783          	lw	a5,-656(a5) # 1001cd70 <xFreeBytesRemaining>
10003c06:	973e                	add	a4,a4,a5
10003c08:	1001d7b7          	lui	a5,0x1001d
10003c0c:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>
                    traceFREE( pv, pxLink->xBlockSize );
                    prvInsertBlockIntoFreeList( ( ( BlockLink_t * ) pxLink ) );
10003c10:	fe842503          	lw	a0,-24(s0)
10003c14:	221d                	jal	10003d3a <prvInsertBlockIntoFreeList>
                    xNumberOfSuccessfulFrees++;
10003c16:	1001d7b7          	lui	a5,0x1001d
10003c1a:	d7c7a783          	lw	a5,-644(a5) # 1001cd7c <xNumberOfSuccessfulFrees>
10003c1e:	00178713          	addi	a4,a5,1
10003c22:	1001d7b7          	lui	a5,0x1001d
10003c26:	d6e7ae23          	sw	a4,-644(a5) # 1001cd7c <xNumberOfSuccessfulFrees>
                }
                ( void ) xTaskResumeAll();
10003c2a:	d4dfe0ef          	jal	10002976 <xTaskResumeAll>

10003c2e <.L16>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
}
10003c2e:	0001                	nop
10003c30:	50b2                	lw	ra,44(sp)
10003c32:	5422                	lw	s0,40(sp)
10003c34:	6145                	addi	sp,sp,48
10003c36:	8082                	ret

10003c38 <prvHeapInit>:
    return pv;
}
/*-----------------------------------------------------------*/

static void prvHeapInit( void ) /* PRIVILEGED_FUNCTION */
{
10003c38:	1101                	addi	sp,sp,-32
10003c3a:	ce06                	sw	ra,28(sp)
10003c3c:	cc22                	sw	s0,24(sp)
10003c3e:	1000                	addi	s0,sp,32
    BlockLink_t * pxFirstFreeBlock;
    portPOINTER_SIZE_TYPE uxStartAddress, uxEndAddress;
    size_t xTotalHeapSize = configTOTAL_HEAP_SIZE;
10003c40:	67c1                	lui	a5,0x10
10003c42:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Lline_table_start0+0x219>
10003c46:	fef42423          	sw	a5,-24(s0)

    /* Ensure the heap starts on a correctly aligned boundary. */
    uxStartAddress = ( portPOINTER_SIZE_TYPE ) ucHeap;
10003c4a:	1000d7b7          	lui	a5,0x1000d
10003c4e:	17078793          	addi	a5,a5,368 # 1000d170 <ucHeap>
10003c52:	fef42623          	sw	a5,-20(s0)

    if( ( uxStartAddress & portBYTE_ALIGNMENT_MASK ) != 0 )
10003c56:	fec42783          	lw	a5,-20(s0)
10003c5a:	8bbd                	andi	a5,a5,15
10003c5c:	c79d                	beqz	a5,10003c8a <.L29>
    {
        uxStartAddress += ( portBYTE_ALIGNMENT - 1 );
10003c5e:	fec42783          	lw	a5,-20(s0)
10003c62:	07bd                	addi	a5,a5,15
10003c64:	fef42623          	sw	a5,-20(s0)
        uxStartAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10003c68:	fec42783          	lw	a5,-20(s0)
10003c6c:	9bc1                	andi	a5,a5,-16
10003c6e:	fef42623          	sw	a5,-20(s0)
        xTotalHeapSize -= ( size_t ) ( uxStartAddress - ( portPOINTER_SIZE_TYPE ) ucHeap );
10003c72:	fe842703          	lw	a4,-24(s0)
10003c76:	fec42783          	lw	a5,-20(s0)
10003c7a:	8f1d                	sub	a4,a4,a5
10003c7c:	1000d7b7          	lui	a5,0x1000d
10003c80:	17078793          	addi	a5,a5,368 # 1000d170 <ucHeap>
10003c84:	97ba                	add	a5,a5,a4
10003c86:	fef42423          	sw	a5,-24(s0)

10003c8a <.L29>:
    }
    #endif

    /* xStart is used to hold a pointer to the first item in the list of free
     * blocks.  The void cast is used to prevent compiler warnings. */
    xStart.pxNextFreeBlock = ( void * ) heapPROTECT_BLOCK_POINTER( uxStartAddress );
10003c8a:	fec42703          	lw	a4,-20(s0)
10003c8e:	1001d7b7          	lui	a5,0x1001d
10003c92:	d6478793          	addi	a5,a5,-668 # 1001cd64 <xStart>
10003c96:	c398                	sw	a4,0(a5)
    xStart.xBlockSize = ( size_t ) 0;
10003c98:	1001d7b7          	lui	a5,0x1001d
10003c9c:	d6478793          	addi	a5,a5,-668 # 1001cd64 <xStart>
10003ca0:	0007a223          	sw	zero,4(a5)

    /* pxEnd is used to mark the end of the list of free blocks and is inserted
     * at the end of the heap space. */
    uxEndAddress = uxStartAddress + ( portPOINTER_SIZE_TYPE ) xTotalHeapSize;
10003ca4:	fec42703          	lw	a4,-20(s0)
10003ca8:	fe842783          	lw	a5,-24(s0)
10003cac:	97ba                	add	a5,a5,a4
10003cae:	fef42223          	sw	a5,-28(s0)
    uxEndAddress -= ( portPOINTER_SIZE_TYPE ) xHeapStructSize;
10003cb2:	47c1                	li	a5,16
10003cb4:	fe442703          	lw	a4,-28(s0)
10003cb8:	40f707b3          	sub	a5,a4,a5
10003cbc:	fef42223          	sw	a5,-28(s0)
    uxEndAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10003cc0:	fe442783          	lw	a5,-28(s0)
10003cc4:	9bc1                	andi	a5,a5,-16
10003cc6:	fef42223          	sw	a5,-28(s0)
    pxEnd = ( BlockLink_t * ) uxEndAddress;
10003cca:	fe442703          	lw	a4,-28(s0)
10003cce:	1001d7b7          	lui	a5,0x1001d
10003cd2:	d6e7a623          	sw	a4,-660(a5) # 1001cd6c <pxEnd>
    pxEnd->xBlockSize = 0;
10003cd6:	1001d7b7          	lui	a5,0x1001d
10003cda:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <pxEnd>
10003cde:	0007a223          	sw	zero,4(a5)
    pxEnd->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10003ce2:	1001d7b7          	lui	a5,0x1001d
10003ce6:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <pxEnd>
10003cea:	0007a023          	sw	zero,0(a5)

    /* To start with there is a single free block that is sized to take up the
     * entire heap space, minus the space taken by pxEnd. */
    pxFirstFreeBlock = ( BlockLink_t * ) uxStartAddress;
10003cee:	fec42783          	lw	a5,-20(s0)
10003cf2:	fef42023          	sw	a5,-32(s0)
    pxFirstFreeBlock->xBlockSize = ( size_t ) ( uxEndAddress - ( portPOINTER_SIZE_TYPE ) pxFirstFreeBlock );
10003cf6:	fe042783          	lw	a5,-32(s0)
10003cfa:	fe442703          	lw	a4,-28(s0)
10003cfe:	8f1d                	sub	a4,a4,a5
10003d00:	fe042783          	lw	a5,-32(s0)
10003d04:	c3d8                	sw	a4,4(a5)
    pxFirstFreeBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10003d06:	1001d7b7          	lui	a5,0x1001d
10003d0a:	d6c7a703          	lw	a4,-660(a5) # 1001cd6c <pxEnd>
10003d0e:	fe042783          	lw	a5,-32(s0)
10003d12:	c398                	sw	a4,0(a5)

    /* Only one block exists - and it covers the entire usable heap space. */
    xMinimumEverFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10003d14:	fe042783          	lw	a5,-32(s0)
10003d18:	43d8                	lw	a4,4(a5)
10003d1a:	1001d7b7          	lui	a5,0x1001d
10003d1e:	d6e7aa23          	sw	a4,-652(a5) # 1001cd74 <xMinimumEverFreeBytesRemaining>
    xFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10003d22:	fe042783          	lw	a5,-32(s0)
10003d26:	43d8                	lw	a4,4(a5)
10003d28:	1001d7b7          	lui	a5,0x1001d
10003d2c:	d6e7a823          	sw	a4,-656(a5) # 1001cd70 <xFreeBytesRemaining>
}
10003d30:	0001                	nop
10003d32:	40f2                	lw	ra,28(sp)
10003d34:	4462                	lw	s0,24(sp)
10003d36:	6105                	addi	sp,sp,32
10003d38:	8082                	ret

10003d3a <prvInsertBlockIntoFreeList>:
/*-----------------------------------------------------------*/

static void prvInsertBlockIntoFreeList( BlockLink_t * pxBlockToInsert ) /* PRIVILEGED_FUNCTION */
{
10003d3a:	7179                	addi	sp,sp,-48
10003d3c:	d606                	sw	ra,44(sp)
10003d3e:	d422                	sw	s0,40(sp)
10003d40:	1800                	addi	s0,sp,48
10003d42:	fca42e23          	sw	a0,-36(s0)
    BlockLink_t * pxIterator;
    uint8_t * puc;

    /* Iterate through the list until a block is found that has a higher address
     * than the block being inserted. */
    for( pxIterator = &xStart; heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) < pxBlockToInsert; pxIterator = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10003d46:	1001d7b7          	lui	a5,0x1001d
10003d4a:	d6478793          	addi	a5,a5,-668 # 1001cd64 <xStart>
10003d4e:	fef42623          	sw	a5,-20(s0)
10003d52:	a031                	j	10003d5e <.L31>

10003d54 <.L32>:
10003d54:	fec42783          	lw	a5,-20(s0)
10003d58:	439c                	lw	a5,0(a5)
10003d5a:	fef42623          	sw	a5,-20(s0)

10003d5e <.L31>:
10003d5e:	fec42783          	lw	a5,-20(s0)
10003d62:	439c                	lw	a5,0(a5)
10003d64:	fdc42703          	lw	a4,-36(s0)
10003d68:	fee7e6e3          	bltu	a5,a4,10003d54 <.L32>
        heapVALIDATE_BLOCK_POINTER( pxIterator );
    }

    /* Do the block being inserted, and the block it is being inserted after
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxIterator;
10003d6c:	fec42783          	lw	a5,-20(s0)
10003d70:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxIterator->xBlockSize ) == ( uint8_t * ) pxBlockToInsert )
10003d74:	fec42783          	lw	a5,-20(s0)
10003d78:	43dc                	lw	a5,4(a5)
10003d7a:	fe842703          	lw	a4,-24(s0)
10003d7e:	97ba                	add	a5,a5,a4
10003d80:	fdc42703          	lw	a4,-36(s0)
10003d84:	02f71063          	bne	a4,a5,10003da4 <.L33>
    {
        pxIterator->xBlockSize += pxBlockToInsert->xBlockSize;
10003d88:	fec42783          	lw	a5,-20(s0)
10003d8c:	43d8                	lw	a4,4(a5)
10003d8e:	fdc42783          	lw	a5,-36(s0)
10003d92:	43dc                	lw	a5,4(a5)
10003d94:	973e                	add	a4,a4,a5
10003d96:	fec42783          	lw	a5,-20(s0)
10003d9a:	c3d8                	sw	a4,4(a5)
        pxBlockToInsert = pxIterator;
10003d9c:	fec42783          	lw	a5,-20(s0)
10003da0:	fcf42e23          	sw	a5,-36(s0)

10003da4 <.L33>:
        mtCOVERAGE_TEST_MARKER();
    }

    /* Do the block being inserted, and the block it is being inserted before
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxBlockToInsert;
10003da4:	fdc42783          	lw	a5,-36(s0)
10003da8:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxBlockToInsert->xBlockSize ) == ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10003dac:	fdc42783          	lw	a5,-36(s0)
10003db0:	43dc                	lw	a5,4(a5)
10003db2:	fe842703          	lw	a4,-24(s0)
10003db6:	973e                	add	a4,a4,a5
10003db8:	fec42783          	lw	a5,-20(s0)
10003dbc:	439c                	lw	a5,0(a5)
10003dbe:	04f71663          	bne	a4,a5,10003e0a <.L34>
    {
        if( heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) != pxEnd )
10003dc2:	fec42783          	lw	a5,-20(s0)
10003dc6:	4398                	lw	a4,0(a5)
10003dc8:	1001d7b7          	lui	a5,0x1001d
10003dcc:	d6c7a783          	lw	a5,-660(a5) # 1001cd6c <pxEnd>
10003dd0:	02f70563          	beq	a4,a5,10003dfa <.L35>
        {
            /* Form one big block from the two blocks. */
            pxBlockToInsert->xBlockSize += heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->xBlockSize;
10003dd4:	fdc42783          	lw	a5,-36(s0)
10003dd8:	43d8                	lw	a4,4(a5)
10003dda:	fec42783          	lw	a5,-20(s0)
10003dde:	439c                	lw	a5,0(a5)
10003de0:	43dc                	lw	a5,4(a5)
10003de2:	973e                	add	a4,a4,a5
10003de4:	fdc42783          	lw	a5,-36(s0)
10003de8:	c3d8                	sw	a4,4(a5)
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->pxNextFreeBlock;
10003dea:	fec42783          	lw	a5,-20(s0)
10003dee:	439c                	lw	a5,0(a5)
10003df0:	4398                	lw	a4,0(a5)
10003df2:	fdc42783          	lw	a5,-36(s0)
10003df6:	c398                	sw	a4,0(a5)
10003df8:	a839                	j	10003e16 <.L36>

10003dfa <.L35>:
        }
        else
        {
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10003dfa:	1001d7b7          	lui	a5,0x1001d
10003dfe:	d6c7a703          	lw	a4,-660(a5) # 1001cd6c <pxEnd>
10003e02:	fdc42783          	lw	a5,-36(s0)
10003e06:	c398                	sw	a4,0(a5)
10003e08:	a039                	j	10003e16 <.L36>

10003e0a <.L34>:
        }
    }
    else
    {
        pxBlockToInsert->pxNextFreeBlock = pxIterator->pxNextFreeBlock;
10003e0a:	fec42783          	lw	a5,-20(s0)
10003e0e:	4398                	lw	a4,0(a5)
10003e10:	fdc42783          	lw	a5,-36(s0)
10003e14:	c398                	sw	a4,0(a5)

10003e16 <.L36>:

    /* If the block being inserted plugged a gap, so was merged with the block
     * before and the block after, then it's pxNextFreeBlock pointer will have
     * already been set, and should not be set here as that would make it point
     * to itself. */
    if( pxIterator != pxBlockToInsert )
10003e16:	fec42703          	lw	a4,-20(s0)
10003e1a:	fdc42783          	lw	a5,-36(s0)
10003e1e:	00f70763          	beq	a4,a5,10003e2c <.L38>
    {
        pxIterator->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxBlockToInsert );
10003e22:	fec42783          	lw	a5,-20(s0)
10003e26:	fdc42703          	lw	a4,-36(s0)
10003e2a:	c398                	sw	a4,0(a5)

10003e2c <.L38>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10003e2c:	0001                	nop
10003e2e:	50b2                	lw	ra,44(sp)
10003e30:	5422                	lw	s0,40(sp)
10003e32:	6145                	addi	sp,sp,48
10003e34:	8082                	ret

10003e36 <vApplicationMallocFailedHook>:
declared here, as a global, so it can be checked by a test that is implemented
in a different file. */
StackType_t uxTimerTaskStack[configTIMER_TASK_STACK_DEPTH];

void vApplicationMallocFailedHook(void)
{
10003e36:	1141                	addi	sp,sp,-16
10003e38:	c606                	sw	ra,12(sp)
10003e3a:	c422                	sw	s0,8(sp)
10003e3c:	0800                	addi	s0,sp,16
    API function can be used to query the size of free heap space that remains
    (although it does not provide information on how the remaining heap might be
    fragmented).  See http://www.freertos.org/a00111.html for more
    information. */
    configASSERT(1);
}
10003e3e:	0001                	nop
10003e40:	40b2                	lw	ra,12(sp)
10003e42:	4422                	lw	s0,8(sp)
10003e44:	0141                	addi	sp,sp,16
10003e46:	8082                	ret

10003e48 <vApplicationStackOverflowHook>:
    allocated by the kernel to any task that has since deleted itself. */
}
/*-----------------------------------------------------------*/

void vApplicationStackOverflowHook(TaskHandle_t pxTask, char *pcTaskName)
{
10003e48:	1101                	addi	sp,sp,-32
10003e4a:	ce06                	sw	ra,28(sp)
10003e4c:	cc22                	sw	s0,24(sp)
10003e4e:	1000                	addi	s0,sp,32
10003e50:	fea42623          	sw	a0,-20(s0)
10003e54:	feb42423          	sw	a1,-24(s0)
    configCHECK_FOR_STACK_OVERFLOW is defined to 1 or 2.  This hook
    function is called if a stack overflow is detected.  This function is
    provided as an example only as stack overflow checking does not function
    when running the FreeRTOS Windows port. */
    configASSERT(1);
}
10003e58:	0001                	nop
10003e5a:	40f2                	lw	ra,28(sp)
10003e5c:	4462                	lw	s0,24(sp)
10003e5e:	6105                	addi	sp,sp,32
10003e60:	8082                	ret

10003e62 <vApplicationTickHook>:
/*-----------------------------------------------------------*/

void vApplicationTickHook(void)
{
10003e62:	1141                	addi	sp,sp,-16
10003e64:	c606                	sw	ra,12(sp)
10003e66:	c422                	sw	s0,8(sp)
10003e68:	0800                	addi	s0,sp,16
    /* This function will be called by each tick interrupt if
    configUSE_TICK_HOOK is set to 1 in FreeRTOSConfig.h.  User code can be
    added here, but the tick hook is called from an interrupt context, so
    code must not attempt to block, and only the interrupt safe FreeRTOS API
    functions can be used (those that end in FromISR()). */
}
10003e6a:	0001                	nop
10003e6c:	40b2                	lw	ra,12(sp)
10003e6e:	4422                	lw	s0,8(sp)
10003e70:	0141                	addi	sp,sp,16
10003e72:	8082                	ret

10003e74 <vListInitialise>:
/*-----------------------------------------------------------
* PUBLIC LIST API documented in list.h
*----------------------------------------------------------*/

void vListInitialise( List_t * const pxList )
{
10003e74:	1101                	addi	sp,sp,-32
10003e76:	ce06                	sw	ra,28(sp)
10003e78:	cc22                	sw	s0,24(sp)
10003e7a:	1000                	addi	s0,sp,32
10003e7c:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialise( pxList );

    /* The list structure contains a list item which is used to mark the
     * end of the list.  To initialise the list the list end is inserted
     * as the only list entry. */
    pxList->pxIndex = ( ListItem_t * ) &( pxList->xListEnd );
10003e80:	fec42783          	lw	a5,-20(s0)
10003e84:	00878713          	addi	a4,a5,8
10003e88:	fec42783          	lw	a5,-20(s0)
10003e8c:	c3d8                	sw	a4,4(a5)

    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );

    /* The list end value is the highest possible value in the list to
     * ensure it remains at the end of the list. */
    pxList->xListEnd.xItemValue = portMAX_DELAY;
10003e8e:	fec42783          	lw	a5,-20(s0)
10003e92:	577d                	li	a4,-1
10003e94:	c798                	sw	a4,8(a5)

    /* The list end next and previous pointers point to itself so we know
     * when the list is empty. */
    pxList->xListEnd.pxNext = ( ListItem_t * ) &( pxList->xListEnd );
10003e96:	fec42783          	lw	a5,-20(s0)
10003e9a:	00878713          	addi	a4,a5,8
10003e9e:	fec42783          	lw	a5,-20(s0)
10003ea2:	c7d8                	sw	a4,12(a5)
    pxList->xListEnd.pxPrevious = ( ListItem_t * ) &( pxList->xListEnd );
10003ea4:	fec42783          	lw	a5,-20(s0)
10003ea8:	00878713          	addi	a4,a5,8
10003eac:	fec42783          	lw	a5,-20(s0)
10003eb0:	cb98                	sw	a4,16(a5)
        pxList->xListEnd.pxContainer = NULL;
        listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );
    }
    #endif

    pxList->uxNumberOfItems = ( UBaseType_t ) 0U;
10003eb2:	fec42783          	lw	a5,-20(s0)
10003eb6:	0007a023          	sw	zero,0(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_LIST_INTEGRITY_CHECK_1_VALUE( pxList );
    listSET_LIST_INTEGRITY_CHECK_2_VALUE( pxList );

    traceRETURN_vListInitialise();
}
10003eba:	0001                	nop
10003ebc:	40f2                	lw	ra,28(sp)
10003ebe:	4462                	lw	s0,24(sp)
10003ec0:	6105                	addi	sp,sp,32
10003ec2:	8082                	ret

10003ec4 <vListInitialiseItem>:
/*-----------------------------------------------------------*/

void vListInitialiseItem( ListItem_t * const pxItem )
{
10003ec4:	1101                	addi	sp,sp,-32
10003ec6:	ce06                	sw	ra,28(sp)
10003ec8:	cc22                	sw	s0,24(sp)
10003eca:	1000                	addi	s0,sp,32
10003ecc:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialiseItem( pxItem );

    /* Make sure the list item is not recorded as being on a list. */
    pxItem->pxContainer = NULL;
10003ed0:	fec42783          	lw	a5,-20(s0)
10003ed4:	0007a823          	sw	zero,16(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );
    listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );

    traceRETURN_vListInitialiseItem();
}
10003ed8:	0001                	nop
10003eda:	40f2                	lw	ra,28(sp)
10003edc:	4462                	lw	s0,24(sp)
10003ede:	6105                	addi	sp,sp,32
10003ee0:	8082                	ret

10003ee2 <vListInsertEnd>:
/*-----------------------------------------------------------*/

void vListInsertEnd( List_t * const pxList,
                     ListItem_t * const pxNewListItem )
{
10003ee2:	7179                	addi	sp,sp,-48
10003ee4:	d606                	sw	ra,44(sp)
10003ee6:	d422                	sw	s0,40(sp)
10003ee8:	1800                	addi	s0,sp,48
10003eea:	fca42e23          	sw	a0,-36(s0)
10003eee:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * const pxIndex = pxList->pxIndex;
10003ef2:	fdc42783          	lw	a5,-36(s0)
10003ef6:	43dc                	lw	a5,4(a5)
10003ef8:	fef42623          	sw	a5,-20(s0)
    listTEST_LIST_ITEM_INTEGRITY( pxNewListItem );

    /* Insert a new list item into pxList, but rather than sort the list,
     * makes the new list item the last item to be removed by a call to
     * listGET_OWNER_OF_NEXT_ENTRY(). */
    pxNewListItem->pxNext = pxIndex;
10003efc:	fd842783          	lw	a5,-40(s0)
10003f00:	fec42703          	lw	a4,-20(s0)
10003f04:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxPrevious = pxIndex->pxPrevious;
10003f06:	fec42783          	lw	a5,-20(s0)
10003f0a:	4798                	lw	a4,8(a5)
10003f0c:	fd842783          	lw	a5,-40(s0)
10003f10:	c798                	sw	a4,8(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    pxIndex->pxPrevious->pxNext = pxNewListItem;
10003f12:	fec42783          	lw	a5,-20(s0)
10003f16:	479c                	lw	a5,8(a5)
10003f18:	fd842703          	lw	a4,-40(s0)
10003f1c:	c3d8                	sw	a4,4(a5)
    pxIndex->pxPrevious = pxNewListItem;
10003f1e:	fec42783          	lw	a5,-20(s0)
10003f22:	fd842703          	lw	a4,-40(s0)
10003f26:	c798                	sw	a4,8(a5)

    /* Remember which list the item is in. */
    pxNewListItem->pxContainer = pxList;
10003f28:	fd842783          	lw	a5,-40(s0)
10003f2c:	fdc42703          	lw	a4,-36(s0)
10003f30:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003f32:	fdc42783          	lw	a5,-36(s0)
10003f36:	439c                	lw	a5,0(a5)
10003f38:	00178713          	addi	a4,a5,1
10003f3c:	fdc42783          	lw	a5,-36(s0)
10003f40:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsertEnd();
}
10003f42:	0001                	nop
10003f44:	50b2                	lw	ra,44(sp)
10003f46:	5422                	lw	s0,40(sp)
10003f48:	6145                	addi	sp,sp,48
10003f4a:	8082                	ret

10003f4c <vListInsert>:
/*-----------------------------------------------------------*/

void vListInsert( List_t * const pxList,
                  ListItem_t * const pxNewListItem )
{
10003f4c:	7179                	addi	sp,sp,-48
10003f4e:	d606                	sw	ra,44(sp)
10003f50:	d422                	sw	s0,40(sp)
10003f52:	1800                	addi	s0,sp,48
10003f54:	fca42e23          	sw	a0,-36(s0)
10003f58:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * pxIterator;
    const TickType_t xValueOfInsertion = pxNewListItem->xItemValue;
10003f5c:	fd842783          	lw	a5,-40(s0)
10003f60:	439c                	lw	a5,0(a5)
10003f62:	fef42423          	sw	a5,-24(s0)
     * new list item should be placed after it.  This ensures that TCBs which are
     * stored in ready lists (all of which have the same xItemValue value) get a
     * share of the CPU.  However, if the xItemValue is the same as the back marker
     * the iteration loop below will not end.  Therefore the value is checked
     * first, and the algorithm slightly modified if necessary. */
    if( xValueOfInsertion == portMAX_DELAY )
10003f66:	fe842703          	lw	a4,-24(s0)
10003f6a:	57fd                	li	a5,-1
10003f6c:	00f71863          	bne	a4,a5,10003f7c <.L5>
    {
        pxIterator = pxList->xListEnd.pxPrevious;
10003f70:	fdc42783          	lw	a5,-36(s0)
10003f74:	4b9c                	lw	a5,16(a5)
10003f76:	fef42623          	sw	a5,-20(s0)
10003f7a:	a025                	j	10003fa2 <.L6>

10003f7c <.L5>:
        *   5) If the FreeRTOS port supports interrupt nesting then ensure that
        *      the priority of the tick interrupt is at or below
        *      configMAX_SYSCALL_INTERRUPT_PRIORITY.
        **********************************************************************/

        for( pxIterator = ( ListItem_t * ) &( pxList->xListEnd ); pxIterator->pxNext->xItemValue <= xValueOfInsertion; pxIterator = pxIterator->pxNext )
10003f7c:	fdc42783          	lw	a5,-36(s0)
10003f80:	07a1                	addi	a5,a5,8
10003f82:	fef42623          	sw	a5,-20(s0)
10003f86:	a031                	j	10003f92 <.L7>

10003f88 <.L8>:
10003f88:	fec42783          	lw	a5,-20(s0)
10003f8c:	43dc                	lw	a5,4(a5)
10003f8e:	fef42623          	sw	a5,-20(s0)

10003f92 <.L7>:
10003f92:	fec42783          	lw	a5,-20(s0)
10003f96:	43dc                	lw	a5,4(a5)
10003f98:	439c                	lw	a5,0(a5)
10003f9a:	fe842703          	lw	a4,-24(s0)
10003f9e:	fef775e3          	bgeu	a4,a5,10003f88 <.L8>

10003fa2 <.L6>:
             * IF YOU FIND YOUR CODE STUCK HERE, SEE THE NOTE JUST ABOVE.
             */
        }
    }

    pxNewListItem->pxNext = pxIterator->pxNext;
10003fa2:	fec42783          	lw	a5,-20(s0)
10003fa6:	43d8                	lw	a4,4(a5)
10003fa8:	fd842783          	lw	a5,-40(s0)
10003fac:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxNext->pxPrevious = pxNewListItem;
10003fae:	fd842783          	lw	a5,-40(s0)
10003fb2:	43dc                	lw	a5,4(a5)
10003fb4:	fd842703          	lw	a4,-40(s0)
10003fb8:	c798                	sw	a4,8(a5)
    pxNewListItem->pxPrevious = pxIterator;
10003fba:	fd842783          	lw	a5,-40(s0)
10003fbe:	fec42703          	lw	a4,-20(s0)
10003fc2:	c798                	sw	a4,8(a5)
    pxIterator->pxNext = pxNewListItem;
10003fc4:	fec42783          	lw	a5,-20(s0)
10003fc8:	fd842703          	lw	a4,-40(s0)
10003fcc:	c3d8                	sw	a4,4(a5)

    /* Remember which list the item is in.  This allows fast removal of the
     * item later. */
    pxNewListItem->pxContainer = pxList;
10003fce:	fd842783          	lw	a5,-40(s0)
10003fd2:	fdc42703          	lw	a4,-36(s0)
10003fd6:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003fd8:	fdc42783          	lw	a5,-36(s0)
10003fdc:	439c                	lw	a5,0(a5)
10003fde:	00178713          	addi	a4,a5,1
10003fe2:	fdc42783          	lw	a5,-36(s0)
10003fe6:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsert();
}
10003fe8:	0001                	nop
10003fea:	50b2                	lw	ra,44(sp)
10003fec:	5422                	lw	s0,40(sp)
10003fee:	6145                	addi	sp,sp,48
10003ff0:	8082                	ret

10003ff2 <uxListRemove>:
/*-----------------------------------------------------------*/


UBaseType_t uxListRemove( ListItem_t * const pxItemToRemove )
{
10003ff2:	7179                	addi	sp,sp,-48
10003ff4:	d606                	sw	ra,44(sp)
10003ff6:	d422                	sw	s0,40(sp)
10003ff8:	1800                	addi	s0,sp,48
10003ffa:	fca42e23          	sw	a0,-36(s0)
    /* The list item knows which list it is in.  Obtain the list from the list
     * item. */
    List_t * const pxList = pxItemToRemove->pxContainer;
10003ffe:	fdc42783          	lw	a5,-36(s0)
10004002:	4b9c                	lw	a5,16(a5)
10004004:	fef42623          	sw	a5,-20(s0)

    traceENTER_uxListRemove( pxItemToRemove );

    pxItemToRemove->pxNext->pxPrevious = pxItemToRemove->pxPrevious;
10004008:	fdc42783          	lw	a5,-36(s0)
1000400c:	43dc                	lw	a5,4(a5)
1000400e:	fdc42703          	lw	a4,-36(s0)
10004012:	4718                	lw	a4,8(a4)
10004014:	c798                	sw	a4,8(a5)
    pxItemToRemove->pxPrevious->pxNext = pxItemToRemove->pxNext;
10004016:	fdc42783          	lw	a5,-36(s0)
1000401a:	479c                	lw	a5,8(a5)
1000401c:	fdc42703          	lw	a4,-36(s0)
10004020:	4358                	lw	a4,4(a4)
10004022:	c3d8                	sw	a4,4(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    /* Make sure the index is left pointing to a valid item. */
    if( pxList->pxIndex == pxItemToRemove )
10004024:	fec42783          	lw	a5,-20(s0)
10004028:	43dc                	lw	a5,4(a5)
1000402a:	fdc42703          	lw	a4,-36(s0)
1000402e:	00f71863          	bne	a4,a5,1000403e <.L10>
    {
        pxList->pxIndex = pxItemToRemove->pxPrevious;
10004032:	fdc42783          	lw	a5,-36(s0)
10004036:	4798                	lw	a4,8(a5)
10004038:	fec42783          	lw	a5,-20(s0)
1000403c:	c3d8                	sw	a4,4(a5)

1000403e <.L10>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxItemToRemove->pxContainer = NULL;
1000403e:	fdc42783          	lw	a5,-36(s0)
10004042:	0007a823          	sw	zero,16(a5)
    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems - 1U );
10004046:	fec42783          	lw	a5,-20(s0)
1000404a:	439c                	lw	a5,0(a5)
1000404c:	fff78713          	addi	a4,a5,-1
10004050:	fec42783          	lw	a5,-20(s0)
10004054:	c398                	sw	a4,0(a5)

    traceRETURN_uxListRemove( pxList->uxNumberOfItems );

    return pxList->uxNumberOfItems;
10004056:	fec42783          	lw	a5,-20(s0)
1000405a:	439c                	lw	a5,0(a5)
}
1000405c:	853e                	mv	a0,a5
1000405e:	50b2                	lw	ra,44(sp)
10004060:	5422                	lw	s0,40(sp)
10004062:	6145                	addi	sp,sp,48
10004064:	8082                	ret

10004066 <xTimerCreateTimerTask>:
                                       TimerCallbackFunction_t pxCallbackFunction,
                                       Timer_t * pxNewTimer ) PRIVILEGED_FUNCTION;
/*-----------------------------------------------------------*/

    BaseType_t xTimerCreateTimerTask( void )
    {
10004066:	1101                	addi	sp,sp,-32
10004068:	ce06                	sw	ra,28(sp)
1000406a:	cc22                	sw	s0,24(sp)
1000406c:	1000                	addi	s0,sp,32
        BaseType_t xReturn = pdFAIL;
1000406e:	fe042623          	sw	zero,-20(s0)

        /* This function is called when the scheduler is started if
         * configUSE_TIMERS is set to 1.  Check that the infrastructure used by the
         * timer service task has been created/initialised.  If timers have already
         * been created then the initialisation will already have been performed. */
        prvCheckForValidListAndQueue();
10004072:	2ba9                	jal	100045cc <prvCheckForValidListAndQueue>

        if( xTimerQueue != NULL )
10004074:	1001d7b7          	lui	a5,0x1001d
10004078:	db07a783          	lw	a5,-592(a5) # 1001cdb0 <xTimerQueue>
1000407c:	c78d                	beqz	a5,100040a6 <.L2>
                        xReturn = pdPASS;
                    }
                }
                #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
                {
                    xReturn = xTaskCreate( &prvTimerTask,
1000407e:	1001d7b7          	lui	a5,0x1001d
10004082:	db478793          	addi	a5,a5,-588 # 1001cdb4 <xTimerTaskHandle>
10004086:	4719                	li	a4,6
10004088:	4681                	li	a3,0
1000408a:	06e00613          	li	a2,110
1000408e:	1000b5b7          	lui	a1,0x1000b
10004092:	8bc58593          	addi	a1,a1,-1860 # 1000a8bc <.LC0>
10004096:	10004537          	lui	a0,0x10004
1000409a:	18450513          	addi	a0,a0,388 # 10004184 <prvTimerTask>
1000409e:	a42fe0ef          	jal	100022e0 <xTaskCreate>
100040a2:	fea42623          	sw	a0,-20(s0)

100040a6 <.L2>:

        configASSERT( xReturn );

        traceRETURN_xTimerCreateTimerTask( xReturn );

        return xReturn;
100040a6:	fec42783          	lw	a5,-20(s0)
    }
100040aa:	853e                	mv	a0,a5
100040ac:	40f2                	lw	ra,28(sp)
100040ae:	4462                	lw	s0,24(sp)
100040b0:	6105                	addi	sp,sp,32
100040b2:	8082                	ret

100040b4 <prvReloadTimer>:
/*-----------------------------------------------------------*/

    static void prvReloadTimer( Timer_t * const pxTimer,
                                TickType_t xExpiredTime,
                                const TickType_t xTimeNow )
    {
100040b4:	1101                	addi	sp,sp,-32
100040b6:	ce06                	sw	ra,28(sp)
100040b8:	cc22                	sw	s0,24(sp)
100040ba:	1000                	addi	s0,sp,32
100040bc:	fea42623          	sw	a0,-20(s0)
100040c0:	feb42423          	sw	a1,-24(s0)
100040c4:	fec42223          	sw	a2,-28(s0)
        /* Insert the timer into the appropriate list for the next expiry time.
         * If the next expiry time has already passed, advance the expiry time,
         * call the callback function, and try again. */
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
100040c8:	a839                	j	100040e6 <.L38>

100040ca <.L39>:
        {
            /* Advance the expiry time. */
            xExpiredTime += pxTimer->xTimerPeriodInTicks;
100040ca:	fec42783          	lw	a5,-20(s0)
100040ce:	4f9c                	lw	a5,24(a5)
100040d0:	fe842703          	lw	a4,-24(s0)
100040d4:	97ba                	add	a5,a5,a4
100040d6:	fef42423          	sw	a5,-24(s0)

            /* Call the timer callback. */
            traceTIMER_EXPIRED( pxTimer );
            pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100040da:	fec42783          	lw	a5,-20(s0)
100040de:	539c                	lw	a5,32(a5)
100040e0:	fec42503          	lw	a0,-20(s0)
100040e4:	9782                	jalr	a5

100040e6 <.L38>:
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
100040e6:	fec42783          	lw	a5,-20(s0)
100040ea:	4f98                	lw	a4,24(a5)
100040ec:	fe842783          	lw	a5,-24(s0)
100040f0:	97ba                	add	a5,a5,a4
100040f2:	fe842683          	lw	a3,-24(s0)
100040f6:	fe442603          	lw	a2,-28(s0)
100040fa:	85be                	mv	a1,a5
100040fc:	fec42503          	lw	a0,-20(s0)
10004100:	2ac5                	jal	100042f0 <prvInsertTimerInActiveList>
10004102:	87aa                	mv	a5,a0
10004104:	f3f9                	bnez	a5,100040ca <.L39>
        }
    }
10004106:	0001                	nop
10004108:	0001                	nop
1000410a:	40f2                	lw	ra,28(sp)
1000410c:	4462                	lw	s0,24(sp)
1000410e:	6105                	addi	sp,sp,32
10004110:	8082                	ret

10004112 <prvProcessExpiredTimer>:
/*-----------------------------------------------------------*/

    static void prvProcessExpiredTimer( const TickType_t xNextExpireTime,
                                        const TickType_t xTimeNow )
    {
10004112:	7179                	addi	sp,sp,-48
10004114:	d606                	sw	ra,44(sp)
10004116:	d422                	sw	s0,40(sp)
10004118:	1800                	addi	s0,sp,48
1000411a:	fca42e23          	sw	a0,-36(s0)
1000411e:	fcb42c23          	sw	a1,-40(s0)
        /* MISRA Ref 11.5.3 [Void pointer assignment] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
        /* coverity[misra_c_2012_rule_11_5_violation] */
        Timer_t * const pxTimer = ( Timer_t * ) listGET_OWNER_OF_HEAD_ENTRY( pxCurrentTimerList );
10004122:	1001d7b7          	lui	a5,0x1001d
10004126:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
1000412a:	47dc                	lw	a5,12(a5)
1000412c:	47dc                	lw	a5,12(a5)
1000412e:	fef42623          	sw	a5,-20(s0)

        /* Remove the timer from the list of active timers.  A check has already
         * been performed to ensure the list is not empty. */

        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10004132:	fec42783          	lw	a5,-20(s0)
10004136:	0791                	addi	a5,a5,4
10004138:	853e                	mv	a0,a5
1000413a:	3d65                	jal	10003ff2 <uxListRemove>

        /* If the timer is an auto-reload timer then calculate the next
         * expiry time and re-insert the timer in the list of active timers. */
        if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
1000413c:	fec42783          	lw	a5,-20(s0)
10004140:	0287c783          	lbu	a5,40(a5)
10004144:	8b91                	andi	a5,a5,4
10004146:	cb89                	beqz	a5,10004158 <.L41>
        {
            prvReloadTimer( pxTimer, xNextExpireTime, xTimeNow );
10004148:	fd842603          	lw	a2,-40(s0)
1000414c:	fdc42583          	lw	a1,-36(s0)
10004150:	fec42503          	lw	a0,-20(s0)
10004154:	3785                	jal	100040b4 <prvReloadTimer>
10004156:	a821                	j	1000416e <.L42>

10004158 <.L41>:
        }
        else
        {
            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004158:	fec42783          	lw	a5,-20(s0)
1000415c:	0287c783          	lbu	a5,40(a5)
10004160:	9bf9                	andi	a5,a5,-2
10004162:	0ff7f713          	zext.b	a4,a5
10004166:	fec42783          	lw	a5,-20(s0)
1000416a:	02e78423          	sb	a4,40(a5)

1000416e <.L42>:
        }

        /* Call the timer callback. */
        traceTIMER_EXPIRED( pxTimer );
        pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
1000416e:	fec42783          	lw	a5,-20(s0)
10004172:	539c                	lw	a5,32(a5)
10004174:	fec42503          	lw	a0,-20(s0)
10004178:	9782                	jalr	a5
    }
1000417a:	0001                	nop
1000417c:	50b2                	lw	ra,44(sp)
1000417e:	5422                	lw	s0,40(sp)
10004180:	6145                	addi	sp,sp,48
10004182:	8082                	ret

10004184 <prvTimerTask>:
/*-----------------------------------------------------------*/

    static portTASK_FUNCTION( prvTimerTask, pvParameters )
    {
10004184:	7179                	addi	sp,sp,-48
10004186:	d606                	sw	ra,44(sp)
10004188:	d422                	sw	s0,40(sp)
1000418a:	1800                	addi	s0,sp,48
1000418c:	fca42e23          	sw	a0,-36(s0)

10004190 <.L44>:

        for( ; configCONTROL_INFINITE_LOOP(); )
        {
            /* Query the timers list to see if it contains any timers, and if so,
             * obtain the time at which the next timer will expire. */
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
10004190:	fe840793          	addi	a5,s0,-24
10004194:	853e                	mv	a0,a5
10004196:	2865                	jal	1000424e <prvGetNextExpireTime>
10004198:	fea42623          	sw	a0,-20(s0)

            /* If a timer has expired, process it.  Otherwise, block this task
             * until either a timer does expire, or a command is received. */
            prvProcessTimerOrBlockTask( xNextExpireTime, xListWasEmpty );
1000419c:	fe842783          	lw	a5,-24(s0)
100041a0:	85be                	mv	a1,a5
100041a2:	fec42503          	lw	a0,-20(s0)
100041a6:	2021                	jal	100041ae <prvProcessTimerOrBlockTask>

            /* Empty the command queue. */
            prvProcessReceivedCommands();
100041a8:	2ae5                	jal	100043a0 <prvProcessReceivedCommands>
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100041aa:	0001                	nop
100041ac:	b7d5                	j	10004190 <.L44>

100041ae <prvProcessTimerOrBlockTask>:
    }
/*-----------------------------------------------------------*/

    static void prvProcessTimerOrBlockTask( const TickType_t xNextExpireTime,
                                            BaseType_t xListWasEmpty )
    {
100041ae:	7179                	addi	sp,sp,-48
100041b0:	d606                	sw	ra,44(sp)
100041b2:	d422                	sw	s0,40(sp)
100041b4:	1800                	addi	s0,sp,48
100041b6:	fca42e23          	sw	a0,-36(s0)
100041ba:	fcb42c23          	sw	a1,-40(s0)
        TickType_t xTimeNow;
        BaseType_t xTimerListsWereSwitched;

        vTaskSuspendAll();
100041be:	f92fe0ef          	jal	10002950 <vTaskSuspendAll>
            /* Obtain the time now to make an assessment as to whether the timer
             * has expired or not.  If obtaining the time causes the lists to switch
             * then don't process this timer as any timers that remained in the list
             * when the lists were switched will have been processed within the
             * prvSampleTimeNow() function. */
            xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
100041c2:	fe840793          	addi	a5,s0,-24
100041c6:	853e                	mv	a0,a5
100041c8:	28d9                	jal	1000429e <prvSampleTimeNow>
100041ca:	fea42623          	sw	a0,-20(s0)

            if( xTimerListsWereSwitched == pdFALSE )
100041ce:	fe842783          	lw	a5,-24(s0)
100041d2:	e7bd                	bnez	a5,10004240 <.L46>
            {
                /* The tick count has not overflowed, has the timer expired? */
                if( ( xListWasEmpty == pdFALSE ) && ( xNextExpireTime <= xTimeNow ) )
100041d4:	fd842783          	lw	a5,-40(s0)
100041d8:	ef99                	bnez	a5,100041f6 <.L47>
100041da:	fdc42703          	lw	a4,-36(s0)
100041de:	fec42783          	lw	a5,-20(s0)
100041e2:	00e7ea63          	bltu	a5,a4,100041f6 <.L47>
                {
                    ( void ) xTaskResumeAll();
100041e6:	f90fe0ef          	jal	10002976 <xTaskResumeAll>
                    prvProcessExpiredTimer( xNextExpireTime, xTimeNow );
100041ea:	fec42583          	lw	a1,-20(s0)
100041ee:	fdc42503          	lw	a0,-36(s0)
100041f2:	3705                	jal	10004112 <prvProcessExpiredTimer>
            else
            {
                ( void ) xTaskResumeAll();
            }
        }
    }
100041f4:	a881                	j	10004244 <.L53>

100041f6 <.L47>:
                    if( xListWasEmpty != pdFALSE )
100041f6:	fd842783          	lw	a5,-40(s0)
100041fa:	cf81                	beqz	a5,10004212 <.L49>
                        xListWasEmpty = listLIST_IS_EMPTY( pxOverflowTimerList );
100041fc:	1001d7b7          	lui	a5,0x1001d
10004200:	dac7a783          	lw	a5,-596(a5) # 1001cdac <pxOverflowTimerList>
10004204:	439c                	lw	a5,0(a5)
10004206:	e399                	bnez	a5,1000420c <.L50>
10004208:	4785                	li	a5,1
1000420a:	a011                	j	1000420e <.L51>

1000420c <.L50>:
1000420c:	4781                	li	a5,0

1000420e <.L51>:
1000420e:	fcf42c23          	sw	a5,-40(s0)

10004212 <.L49>:
                    vQueueWaitForMessageRestricted( xTimerQueue, ( xNextExpireTime - xTimeNow ), xListWasEmpty );
10004212:	1001d7b7          	lui	a5,0x1001d
10004216:	db07a683          	lw	a3,-592(a5) # 1001cdb0 <xTimerQueue>
1000421a:	fdc42703          	lw	a4,-36(s0)
1000421e:	fec42783          	lw	a5,-20(s0)
10004222:	40f707b3          	sub	a5,a4,a5
10004226:	fd842603          	lw	a2,-40(s0)
1000422a:	85be                	mv	a1,a5
1000422c:	8536                	mv	a0,a3
1000422e:	7eb000ef          	jal	10005218 <vQueueWaitForMessageRestricted>
                    if( xTaskResumeAll() == pdFALSE )
10004232:	f44fe0ef          	jal	10002976 <xTaskResumeAll>
10004236:	87aa                	mv	a5,a0
10004238:	e791                	bnez	a5,10004244 <.L53>
                        taskYIELD_WITHIN_API();
1000423a:	00000073          	ecall
    }
1000423e:	a019                	j	10004244 <.L53>

10004240 <.L46>:
                ( void ) xTaskResumeAll();
10004240:	f36fe0ef          	jal	10002976 <xTaskResumeAll>

10004244 <.L53>:
    }
10004244:	0001                	nop
10004246:	50b2                	lw	ra,44(sp)
10004248:	5422                	lw	s0,40(sp)
1000424a:	6145                	addi	sp,sp,48
1000424c:	8082                	ret

1000424e <prvGetNextExpireTime>:
/*-----------------------------------------------------------*/

    static TickType_t prvGetNextExpireTime( BaseType_t * const pxListWasEmpty )
    {
1000424e:	7179                	addi	sp,sp,-48
10004250:	d606                	sw	ra,44(sp)
10004252:	d422                	sw	s0,40(sp)
10004254:	1800                	addi	s0,sp,48
10004256:	fca42e23          	sw	a0,-36(s0)
         * the timer with the nearest expiry time will expire.  If there are no
         * active timers then just set the next expire time to 0.  That will cause
         * this task to unblock when the tick count overflows, at which point the
         * timer lists will be switched and the next expiry time can be
         * re-assessed.  */
        *pxListWasEmpty = listLIST_IS_EMPTY( pxCurrentTimerList );
1000425a:	1001d7b7          	lui	a5,0x1001d
1000425e:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
10004262:	439c                	lw	a5,0(a5)
10004264:	e399                	bnez	a5,1000426a <.L55>
10004266:	4785                	li	a5,1
10004268:	a011                	j	1000426c <.L56>

1000426a <.L55>:
1000426a:	4781                	li	a5,0

1000426c <.L56>:
1000426c:	fdc42703          	lw	a4,-36(s0)
10004270:	c31c                	sw	a5,0(a4)

        if( *pxListWasEmpty == pdFALSE )
10004272:	fdc42783          	lw	a5,-36(s0)
10004276:	439c                	lw	a5,0(a5)
10004278:	eb91                	bnez	a5,1000428c <.L57>
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
1000427a:	1001d7b7          	lui	a5,0x1001d
1000427e:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
10004282:	47dc                	lw	a5,12(a5)
10004284:	439c                	lw	a5,0(a5)
10004286:	fef42623          	sw	a5,-20(s0)
1000428a:	a019                	j	10004290 <.L58>

1000428c <.L57>:
        }
        else
        {
            /* Ensure the task unblocks when the tick count rolls over. */
            xNextExpireTime = ( TickType_t ) 0U;
1000428c:	fe042623          	sw	zero,-20(s0)

10004290 <.L58>:
        }

        return xNextExpireTime;
10004290:	fec42783          	lw	a5,-20(s0)
    }
10004294:	853e                	mv	a0,a5
10004296:	50b2                	lw	ra,44(sp)
10004298:	5422                	lw	s0,40(sp)
1000429a:	6145                	addi	sp,sp,48
1000429c:	8082                	ret

1000429e <prvSampleTimeNow>:
/*-----------------------------------------------------------*/

    static TickType_t prvSampleTimeNow( BaseType_t * const pxTimerListsWereSwitched )
    {
1000429e:	7179                	addi	sp,sp,-48
100042a0:	d606                	sw	ra,44(sp)
100042a2:	d422                	sw	s0,40(sp)
100042a4:	1800                	addi	s0,sp,48
100042a6:	fca42e23          	sw	a0,-36(s0)
        TickType_t xTimeNow;
        PRIVILEGED_DATA static TickType_t xLastTime = ( TickType_t ) 0U;

        xTimeNow = xTaskGetTickCount();
100042aa:	989fe0ef          	jal	10002c32 <xTaskGetTickCount>
100042ae:	fea42623          	sw	a0,-20(s0)

        if( xTimeNow < xLastTime )
100042b2:	1001d7b7          	lui	a5,0x1001d
100042b6:	db87a783          	lw	a5,-584(a5) # 1001cdb8 <xLastTime.0>
100042ba:	fec42703          	lw	a4,-20(s0)
100042be:	00f77863          	bgeu	a4,a5,100042ce <.L61>
        {
            prvSwitchTimerLists();
100042c2:	246d                	jal	1000456c <prvSwitchTimerLists>
            *pxTimerListsWereSwitched = pdTRUE;
100042c4:	fdc42783          	lw	a5,-36(s0)
100042c8:	4705                	li	a4,1
100042ca:	c398                	sw	a4,0(a5)
100042cc:	a029                	j	100042d6 <.L62>

100042ce <.L61>:
        }
        else
        {
            *pxTimerListsWereSwitched = pdFALSE;
100042ce:	fdc42783          	lw	a5,-36(s0)
100042d2:	0007a023          	sw	zero,0(a5)

100042d6 <.L62>:
        }

        xLastTime = xTimeNow;
100042d6:	1001d7b7          	lui	a5,0x1001d
100042da:	fec42703          	lw	a4,-20(s0)
100042de:	dae7ac23          	sw	a4,-584(a5) # 1001cdb8 <xLastTime.0>

        return xTimeNow;
100042e2:	fec42783          	lw	a5,-20(s0)
    }
100042e6:	853e                	mv	a0,a5
100042e8:	50b2                	lw	ra,44(sp)
100042ea:	5422                	lw	s0,40(sp)
100042ec:	6145                	addi	sp,sp,48
100042ee:	8082                	ret

100042f0 <prvInsertTimerInActiveList>:

    static BaseType_t prvInsertTimerInActiveList( Timer_t * const pxTimer,
                                                  const TickType_t xNextExpiryTime,
                                                  const TickType_t xTimeNow,
                                                  const TickType_t xCommandTime )
    {
100042f0:	7179                	addi	sp,sp,-48
100042f2:	d606                	sw	ra,44(sp)
100042f4:	d422                	sw	s0,40(sp)
100042f6:	1800                	addi	s0,sp,48
100042f8:	fca42e23          	sw	a0,-36(s0)
100042fc:	fcb42c23          	sw	a1,-40(s0)
10004300:	fcc42a23          	sw	a2,-44(s0)
10004304:	fcd42823          	sw	a3,-48(s0)
        BaseType_t xProcessTimerNow = pdFALSE;
10004308:	fe042623          	sw	zero,-20(s0)

        listSET_LIST_ITEM_VALUE( &( pxTimer->xTimerListItem ), xNextExpiryTime );
1000430c:	fdc42783          	lw	a5,-36(s0)
10004310:	fd842703          	lw	a4,-40(s0)
10004314:	c3d8                	sw	a4,4(a5)
        listSET_LIST_ITEM_OWNER( &( pxTimer->xTimerListItem ), pxTimer );
10004316:	fdc42783          	lw	a5,-36(s0)
1000431a:	fdc42703          	lw	a4,-36(s0)
1000431e:	cb98                	sw	a4,16(a5)

        if( xNextExpiryTime <= xTimeNow )
10004320:	fd842703          	lw	a4,-40(s0)
10004324:	fd442783          	lw	a5,-44(s0)
10004328:	02e7eb63          	bltu	a5,a4,1000435e <.L65>
        {
            /* Has the expiry time elapsed between the command to start/reset a
             * timer was issued, and the time the command was processed? */
            if( ( ( TickType_t ) ( xTimeNow - xCommandTime ) ) >= pxTimer->xTimerPeriodInTicks )
1000432c:	fd442703          	lw	a4,-44(s0)
10004330:	fd042783          	lw	a5,-48(s0)
10004334:	8f1d                	sub	a4,a4,a5
10004336:	fdc42783          	lw	a5,-36(s0)
1000433a:	4f9c                	lw	a5,24(a5)
1000433c:	00f76663          	bltu	a4,a5,10004348 <.L66>
            {
                /* The time between a command being issued and the command being
                 * processed actually exceeds the timers period.  */
                xProcessTimerNow = pdTRUE;
10004340:	4785                	li	a5,1
10004342:	fef42623          	sw	a5,-20(s0)
10004346:	a0b1                	j	10004392 <.L67>

10004348 <.L66>:
            }
            else
            {
                vListInsert( pxOverflowTimerList, &( pxTimer->xTimerListItem ) );
10004348:	1001d7b7          	lui	a5,0x1001d
1000434c:	dac7a703          	lw	a4,-596(a5) # 1001cdac <pxOverflowTimerList>
10004350:	fdc42783          	lw	a5,-36(s0)
10004354:	0791                	addi	a5,a5,4
10004356:	85be                	mv	a1,a5
10004358:	853a                	mv	a0,a4
1000435a:	3ecd                	jal	10003f4c <vListInsert>
1000435c:	a81d                	j	10004392 <.L67>

1000435e <.L65>:
            }
        }
        else
        {
            if( ( xTimeNow < xCommandTime ) && ( xNextExpiryTime >= xCommandTime ) )
1000435e:	fd442703          	lw	a4,-44(s0)
10004362:	fd042783          	lw	a5,-48(s0)
10004366:	00f77c63          	bgeu	a4,a5,1000437e <.L68>
1000436a:	fd842703          	lw	a4,-40(s0)
1000436e:	fd042783          	lw	a5,-48(s0)
10004372:	00f76663          	bltu	a4,a5,1000437e <.L68>
            {
                /* If, since the command was issued, the tick count has overflowed
                 * but the expiry time has not, then the timer must have already passed
                 * its expiry time and should be processed immediately. */
                xProcessTimerNow = pdTRUE;
10004376:	4785                	li	a5,1
10004378:	fef42623          	sw	a5,-20(s0)
1000437c:	a819                	j	10004392 <.L67>

1000437e <.L68>:
            }
            else
            {
                vListInsert( pxCurrentTimerList, &( pxTimer->xTimerListItem ) );
1000437e:	1001d7b7          	lui	a5,0x1001d
10004382:	da87a703          	lw	a4,-600(a5) # 1001cda8 <pxCurrentTimerList>
10004386:	fdc42783          	lw	a5,-36(s0)
1000438a:	0791                	addi	a5,a5,4
1000438c:	85be                	mv	a1,a5
1000438e:	853a                	mv	a0,a4
10004390:	3e75                	jal	10003f4c <vListInsert>

10004392 <.L67>:
            }
        }

        return xProcessTimerNow;
10004392:	fec42783          	lw	a5,-20(s0)
    }
10004396:	853e                	mv	a0,a5
10004398:	50b2                	lw	ra,44(sp)
1000439a:	5422                	lw	s0,40(sp)
1000439c:	6145                	addi	sp,sp,48
1000439e:	8082                	ret

100043a0 <prvProcessReceivedCommands>:
/*-----------------------------------------------------------*/

    static void prvProcessReceivedCommands( void )
    {
100043a0:	7179                	addi	sp,sp,-48
100043a2:	d606                	sw	ra,44(sp)
100043a4:	d422                	sw	s0,40(sp)
100043a6:	1800                	addi	s0,sp,48
        DaemonTaskMessage_t xMessage = { 0 };
100043a8:	fc042a23          	sw	zero,-44(s0)
100043ac:	fc042c23          	sw	zero,-40(s0)
100043b0:	fc042e23          	sw	zero,-36(s0)
100043b4:	fe042023          	sw	zero,-32(s0)
        Timer_t * pxTimer;
        BaseType_t xTimerListsWereSwitched;
        TickType_t xTimeNow;

        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
100043b8:	a279                	j	10004546 <.L71>

100043ba <.L87>:
        {
            #if ( INCLUDE_xTimerPendFunctionCall == 1 )
            {
                /* Negative commands are pended function calls rather than timer
                 * commands. */
                if( xMessage.xMessageID < ( BaseType_t ) 0 )
100043ba:	fd442783          	lw	a5,-44(s0)
100043be:	0207d363          	bgez	a5,100043e4 <.L72>

100043c2 <.LBB2>:
                {
                    const CallbackParameters_t * const pxCallback = &( xMessage.u.xCallbackParameters );
100043c2:	fd440793          	addi	a5,s0,-44
100043c6:	0791                	addi	a5,a5,4
100043c8:	fef42623          	sw	a5,-20(s0)
                    /* The timer uses the xCallbackParameters member to request a
                     * callback be executed.  Check the callback is not NULL. */
                    configASSERT( pxCallback );

                    /* Call the function. */
                    pxCallback->pxCallbackFunction( pxCallback->pvParameter1, pxCallback->ulParameter2 );
100043cc:	fec42783          	lw	a5,-20(s0)
100043d0:	439c                	lw	a5,0(a5)
100043d2:	fec42703          	lw	a4,-20(s0)
100043d6:	4354                	lw	a3,4(a4)
100043d8:	fec42703          	lw	a4,-20(s0)
100043dc:	4718                	lw	a4,8(a4)
100043de:	85ba                	mv	a1,a4
100043e0:	8536                	mv	a0,a3
100043e2:	9782                	jalr	a5

100043e4 <.L72>:
            }
            #endif /* INCLUDE_xTimerPendFunctionCall */

            /* Commands that are positive are timer commands rather than pended
             * function calls. */
            if( xMessage.xMessageID >= ( BaseType_t ) 0 )
100043e4:	fd442783          	lw	a5,-44(s0)
100043e8:	1407cf63          	bltz	a5,10004546 <.L71>
            {
                /* The messages uses the xTimerParameters member to work on a
                 * software timer. */
                pxTimer = xMessage.u.xTimerParameters.pxTimer;
100043ec:	fdc42783          	lw	a5,-36(s0)
100043f0:	fef42423          	sw	a5,-24(s0)

                if( pxTimer != NULL )
100043f4:	fe842783          	lw	a5,-24(s0)
100043f8:	14078763          	beqz	a5,10004546 <.L71>
                {
                    if( listIS_CONTAINED_WITHIN( NULL, &( pxTimer->xTimerListItem ) ) == pdFALSE )
100043fc:	fe842783          	lw	a5,-24(s0)
10004400:	4bdc                	lw	a5,20(a5)
10004402:	c791                	beqz	a5,1000440e <.L74>
                    {
                        /* The timer is in a list, remove it. */
                        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10004404:	fe842783          	lw	a5,-24(s0)
10004408:	0791                	addi	a5,a5,4
1000440a:	853e                	mv	a0,a5
1000440c:	36dd                	jal	10003ff2 <uxListRemove>

1000440e <.L74>:
                     *  it must be present in the function call.  prvSampleTimeNow() must be
                     *  called after the message is received from xTimerQueue so there is no
                     *  possibility of a higher priority task adding a message to the message
                     *  queue with a time that is ahead of the timer daemon task (because it
                     *  pre-empted the timer daemon task after the xTimeNow value was set). */
                    xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
1000440e:	fd040793          	addi	a5,s0,-48
10004412:	853e                	mv	a0,a5
10004414:	3569                	jal	1000429e <prvSampleTimeNow>
10004416:	fea42223          	sw	a0,-28(s0)

                    switch( xMessage.xMessageID )
1000441a:	fd442783          	lw	a5,-44(s0)
1000441e:	4725                	li	a4,9
10004420:	12f76063          	bltu	a4,a5,10004540 <.L88>
10004424:	00279713          	slli	a4,a5,0x2
10004428:	1000b7b7          	lui	a5,0x1000b
1000442c:	8cc78793          	addi	a5,a5,-1844 # 1000a8cc <.L77>
10004430:	97ba                	add	a5,a5,a4
10004432:	439c                	lw	a5,0(a5)
10004434:	8782                	jr	a5

10004436 <.L79>:
                        case tmrCOMMAND_START:
                        case tmrCOMMAND_START_FROM_ISR:
                        case tmrCOMMAND_RESET:
                        case tmrCOMMAND_RESET_FROM_ISR:
                            /* Start or restart a timer. */
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10004436:	fe842783          	lw	a5,-24(s0)
1000443a:	0287c783          	lbu	a5,40(a5)
1000443e:	0017e793          	ori	a5,a5,1
10004442:	0ff7f713          	zext.b	a4,a5
10004446:	fe842783          	lw	a5,-24(s0)
1000444a:	02e78423          	sb	a4,40(a5)

                            if( prvInsertTimerInActiveList( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow, xMessage.u.xTimerParameters.xMessageValue ) != pdFALSE )
1000444e:	fd842703          	lw	a4,-40(s0)
10004452:	fe842783          	lw	a5,-24(s0)
10004456:	4f9c                	lw	a5,24(a5)
10004458:	97ba                	add	a5,a5,a4
1000445a:	fd842703          	lw	a4,-40(s0)
1000445e:	86ba                	mv	a3,a4
10004460:	fe442603          	lw	a2,-28(s0)
10004464:	85be                	mv	a1,a5
10004466:	fe842503          	lw	a0,-24(s0)
1000446a:	3559                	jal	100042f0 <prvInsertTimerInActiveList>
1000446c:	87aa                	mv	a5,a0
1000446e:	cbf9                	beqz	a5,10004544 <.L89>
                            {
                                /* The timer expired before it was added to the active
                                 * timer list.  Process it now. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10004470:	fe842783          	lw	a5,-24(s0)
10004474:	0287c783          	lbu	a5,40(a5)
10004478:	8b91                	andi	a5,a5,4
1000447a:	cf91                	beqz	a5,10004496 <.L82>
                                {
                                    prvReloadTimer( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow );
1000447c:	fd842703          	lw	a4,-40(s0)
10004480:	fe842783          	lw	a5,-24(s0)
10004484:	4f9c                	lw	a5,24(a5)
10004486:	97ba                	add	a5,a5,a4
10004488:	fe442603          	lw	a2,-28(s0)
1000448c:	85be                	mv	a1,a5
1000448e:	fe842503          	lw	a0,-24(s0)
10004492:	310d                	jal	100040b4 <prvReloadTimer>
10004494:	a821                	j	100044ac <.L83>

10004496 <.L82>:
                                }
                                else
                                {
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004496:	fe842783          	lw	a5,-24(s0)
1000449a:	0287c783          	lbu	a5,40(a5)
1000449e:	9bf9                	andi	a5,a5,-2
100044a0:	0ff7f713          	zext.b	a4,a5
100044a4:	fe842783          	lw	a5,-24(s0)
100044a8:	02e78423          	sb	a4,40(a5)

100044ac <.L83>:
                                }

                                /* Call the timer callback. */
                                traceTIMER_EXPIRED( pxTimer );
                                pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100044ac:	fe842783          	lw	a5,-24(s0)
100044b0:	539c                	lw	a5,32(a5)
100044b2:	fe842503          	lw	a0,-24(s0)
100044b6:	9782                	jalr	a5
                            else
                            {
                                mtCOVERAGE_TEST_MARKER();
                            }

                            break;
100044b8:	a071                	j	10004544 <.L89>

100044ba <.L78>:

                        case tmrCOMMAND_STOP:
                        case tmrCOMMAND_STOP_FROM_ISR:
                            /* The timer has already been removed from the active list. */
                            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100044ba:	fe842783          	lw	a5,-24(s0)
100044be:	0287c783          	lbu	a5,40(a5)
100044c2:	9bf9                	andi	a5,a5,-2
100044c4:	0ff7f713          	zext.b	a4,a5
100044c8:	fe842783          	lw	a5,-24(s0)
100044cc:	02e78423          	sb	a4,40(a5)
                            break;
100044d0:	a89d                	j	10004546 <.L71>

100044d2 <.L76>:

                        case tmrCOMMAND_CHANGE_PERIOD:
                        case tmrCOMMAND_CHANGE_PERIOD_FROM_ISR:
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
100044d2:	fe842783          	lw	a5,-24(s0)
100044d6:	0287c783          	lbu	a5,40(a5)
100044da:	0017e793          	ori	a5,a5,1
100044de:	0ff7f713          	zext.b	a4,a5
100044e2:	fe842783          	lw	a5,-24(s0)
100044e6:	02e78423          	sb	a4,40(a5)
                            pxTimer->xTimerPeriodInTicks = xMessage.u.xTimerParameters.xMessageValue;
100044ea:	fd842703          	lw	a4,-40(s0)
100044ee:	fe842783          	lw	a5,-24(s0)
100044f2:	cf98                	sw	a4,24(a5)
                             * be longer or shorter than the old one.  The command time is
                             * therefore set to the current time, and as the period cannot
                             * be zero the next expiry time can only be in the future,
                             * meaning (unlike for the xTimerStart() case above) there is
                             * no fail case that needs to be handled here. */
                            ( void ) prvInsertTimerInActiveList( pxTimer, ( xTimeNow + pxTimer->xTimerPeriodInTicks ), xTimeNow, xTimeNow );
100044f4:	fe842783          	lw	a5,-24(s0)
100044f8:	4f98                	lw	a4,24(a5)
100044fa:	fe442783          	lw	a5,-28(s0)
100044fe:	97ba                	add	a5,a5,a4
10004500:	fe442683          	lw	a3,-28(s0)
10004504:	fe442603          	lw	a2,-28(s0)
10004508:	85be                	mv	a1,a5
1000450a:	fe842503          	lw	a0,-24(s0)
1000450e:	33cd                	jal	100042f0 <prvInsertTimerInActiveList>
                            break;
10004510:	a81d                	j	10004546 <.L71>

10004512 <.L80>:
                            #if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )
                            {
                                /* The timer has already been removed from the active list,
                                 * just free up the memory if the memory was dynamically
                                 * allocated. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_STATICALLY_ALLOCATED ) == ( uint8_t ) 0 )
10004512:	fe842783          	lw	a5,-24(s0)
10004516:	0287c783          	lbu	a5,40(a5)
1000451a:	8b89                	andi	a5,a5,2
1000451c:	e791                	bnez	a5,10004528 <.L85>
                                {
                                    vPortFree( pxTimer );
1000451e:	fe842503          	lw	a0,-24(s0)
10004522:	e7aff0ef          	jal	10003b9c <vPortFree>
                                 * no need to free the memory - just mark the timer as
                                 * "not active". */
                                pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
                            }
                            #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
                            break;
10004526:	a005                	j	10004546 <.L71>

10004528 <.L85>:
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10004528:	fe842783          	lw	a5,-24(s0)
1000452c:	0287c783          	lbu	a5,40(a5)
10004530:	9bf9                	andi	a5,a5,-2
10004532:	0ff7f713          	zext.b	a4,a5
10004536:	fe842783          	lw	a5,-24(s0)
1000453a:	02e78423          	sb	a4,40(a5)
                            break;
1000453e:	a021                	j	10004546 <.L71>

10004540 <.L88>:

                        default:
                            /* Don't expect to get here. */
                            break;
10004540:	0001                	nop
10004542:	a011                	j	10004546 <.L71>

10004544 <.L89>:
                            break;
10004544:	0001                	nop

10004546 <.L71>:
        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
10004546:	1001d7b7          	lui	a5,0x1001d
1000454a:	db07a783          	lw	a5,-592(a5) # 1001cdb0 <xTimerQueue>
1000454e:	fd440713          	addi	a4,s0,-44
10004552:	4601                	li	a2,0
10004554:	85ba                	mv	a1,a4
10004556:	853e                	mv	a0,a5
10004558:	2341                	jal	10004ad8 <xQueueReceive>
1000455a:	87aa                	mv	a5,a0
1000455c:	e4079fe3          	bnez	a5,100043ba <.L87>
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
    }
10004560:	0001                	nop
10004562:	0001                	nop
10004564:	50b2                	lw	ra,44(sp)
10004566:	5422                	lw	s0,40(sp)
10004568:	6145                	addi	sp,sp,48
1000456a:	8082                	ret

1000456c <prvSwitchTimerLists>:
/*-----------------------------------------------------------*/

    static void prvSwitchTimerLists( void )
    {
1000456c:	1101                	addi	sp,sp,-32
1000456e:	ce06                	sw	ra,28(sp)
10004570:	cc22                	sw	s0,24(sp)
10004572:	1000                	addi	s0,sp,32

        /* The tick count has overflowed.  The timer lists must be switched.
         * If there are any timers still referenced from the current timer list
         * then they must have expired and should be processed before the lists
         * are switched. */
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10004574:	a829                	j	1000458e <.L91>

10004576 <.L92>:
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10004576:	1001d7b7          	lui	a5,0x1001d
1000457a:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
1000457e:	47dc                	lw	a5,12(a5)
10004580:	439c                	lw	a5,0(a5)
10004582:	fef42423          	sw	a5,-24(s0)

            /* Process the expired timer.  For auto-reload timers, be careful to
             * process only expirations that occur on the current list.  Further
             * expirations must wait until after the lists are switched. */
            prvProcessExpiredTimer( xNextExpireTime, tmrMAX_TIME_BEFORE_OVERFLOW );
10004586:	55fd                	li	a1,-1
10004588:	fe842503          	lw	a0,-24(s0)
1000458c:	3659                	jal	10004112 <prvProcessExpiredTimer>

1000458e <.L91>:
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
1000458e:	1001d7b7          	lui	a5,0x1001d
10004592:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
10004596:	439c                	lw	a5,0(a5)
10004598:	fff9                	bnez	a5,10004576 <.L92>
        }

        pxTemp = pxCurrentTimerList;
1000459a:	1001d7b7          	lui	a5,0x1001d
1000459e:	da87a783          	lw	a5,-600(a5) # 1001cda8 <pxCurrentTimerList>
100045a2:	fef42623          	sw	a5,-20(s0)
        pxCurrentTimerList = pxOverflowTimerList;
100045a6:	1001d7b7          	lui	a5,0x1001d
100045aa:	dac7a703          	lw	a4,-596(a5) # 1001cdac <pxOverflowTimerList>
100045ae:	1001d7b7          	lui	a5,0x1001d
100045b2:	dae7a423          	sw	a4,-600(a5) # 1001cda8 <pxCurrentTimerList>
        pxOverflowTimerList = pxTemp;
100045b6:	1001d7b7          	lui	a5,0x1001d
100045ba:	fec42703          	lw	a4,-20(s0)
100045be:	dae7a623          	sw	a4,-596(a5) # 1001cdac <pxOverflowTimerList>
    }
100045c2:	0001                	nop
100045c4:	40f2                	lw	ra,28(sp)
100045c6:	4462                	lw	s0,24(sp)
100045c8:	6105                	addi	sp,sp,32
100045ca:	8082                	ret

100045cc <prvCheckForValidListAndQueue>:
/*-----------------------------------------------------------*/

    static void prvCheckForValidListAndQueue( void )
    {
100045cc:	1141                	addi	sp,sp,-16
100045ce:	c606                	sw	ra,12(sp)
100045d0:	c422                	sw	s0,8(sp)
100045d2:	0800                	addi	s0,sp,16
        /* Check that the list from which active timers are referenced, and the
         * queue used to communicate with the timer service, have been
         * initialised. */
        taskENTER_CRITICAL();
100045d4:	30047073          	csrci	mstatus,8
100045d8:	1000d7b7          	lui	a5,0x1000d
100045dc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100045e0:	00178713          	addi	a4,a5,1
100045e4:	1000d7b7          	lui	a5,0x1000d
100045e8:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
        {
            if( xTimerQueue == NULL )
100045ec:	1001d7b7          	lui	a5,0x1001d
100045f0:	db07a783          	lw	a5,-592(a5) # 1001cdb0 <xTimerQueue>
100045f4:	e7a5                	bnez	a5,1000465c <.L94>
            {
                vListInitialise( &xActiveTimerList1 );
100045f6:	1001d7b7          	lui	a5,0x1001d
100045fa:	d8078513          	addi	a0,a5,-640 # 1001cd80 <xActiveTimerList1>
100045fe:	389d                	jal	10003e74 <vListInitialise>
                vListInitialise( &xActiveTimerList2 );
10004600:	1001d7b7          	lui	a5,0x1001d
10004604:	d9478513          	addi	a0,a5,-620 # 1001cd94 <xActiveTimerList2>
10004608:	30b5                	jal	10003e74 <vListInitialise>
                pxCurrentTimerList = &xActiveTimerList1;
1000460a:	1001d7b7          	lui	a5,0x1001d
1000460e:	1001d737          	lui	a4,0x1001d
10004612:	d8070713          	addi	a4,a4,-640 # 1001cd80 <xActiveTimerList1>
10004616:	dae7a423          	sw	a4,-600(a5) # 1001cda8 <pxCurrentTimerList>
                pxOverflowTimerList = &xActiveTimerList2;
1000461a:	1001d7b7          	lui	a5,0x1001d
1000461e:	1001d737          	lui	a4,0x1001d
10004622:	d9470713          	addi	a4,a4,-620 # 1001cd94 <xActiveTimerList2>
10004626:	dae7a623          	sw	a4,-596(a5) # 1001cdac <pxOverflowTimerList>

                    xTimerQueue = xQueueCreateStatic( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ), &( ucStaticTimerQueueStorage[ 0 ] ), &xStaticTimerQueue );
                }
                #else
                {
                    xTimerQueue = xQueueCreate( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ) );
1000462a:	4601                	li	a2,0
1000462c:	45c1                	li	a1,16
1000462e:	4519                	li	a0,6
10004630:	2a59                	jal	100047c6 <xQueueGenericCreate>
10004632:	872a                	mv	a4,a0
10004634:	1001d7b7          	lui	a5,0x1001d
10004638:	dae7a823          	sw	a4,-592(a5) # 1001cdb0 <xTimerQueue>
                }
                #endif /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */

                #if ( configQUEUE_REGISTRY_SIZE > 0 )
                {
                    if( xTimerQueue != NULL )
1000463c:	1001d7b7          	lui	a5,0x1001d
10004640:	db07a783          	lw	a5,-592(a5) # 1001cdb0 <xTimerQueue>
10004644:	cf81                	beqz	a5,1000465c <.L94>
                    {
                        vQueueAddToRegistry( xTimerQueue, "TmrQ" );
10004646:	1001d7b7          	lui	a5,0x1001d
1000464a:	db07a703          	lw	a4,-592(a5) # 1001cdb0 <xTimerQueue>
1000464e:	1000b7b7          	lui	a5,0x1000b
10004652:	8c478593          	addi	a1,a5,-1852 # 1000a8c4 <.LC1>
10004656:	853a                	mv	a0,a4
10004658:	291000ef          	jal	100050e8 <vQueueAddToRegistry>

1000465c <.L94>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
1000465c:	1000d7b7          	lui	a5,0x1000d
10004660:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004664:	fff78713          	addi	a4,a5,-1
10004668:	1000d7b7          	lui	a5,0x1000d
1000466c:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004670:	1000d7b7          	lui	a5,0x1000d
10004674:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004678:	e399                	bnez	a5,1000467e <.L96>
1000467a:	30046073          	csrsi	mstatus,8

1000467e <.L96>:
    }
1000467e:	0001                	nop
10004680:	40b2                	lw	ra,12(sp)
10004682:	4422                	lw	s0,8(sp)
10004684:	0141                	addi	sp,sp,16
10004686:	8082                	ret

10004688 <xQueueGenericReset>:
    } while( 0 )
/*-----------------------------------------------------------*/

BaseType_t xQueueGenericReset( QueueHandle_t xQueue,
                               BaseType_t xNewQueue )
{
10004688:	7179                	addi	sp,sp,-48
1000468a:	d606                	sw	ra,44(sp)
1000468c:	d422                	sw	s0,40(sp)
1000468e:	1800                	addi	s0,sp,48
10004690:	fca42e23          	sw	a0,-36(s0)
10004694:	fcb42c23          	sw	a1,-40(s0)
    BaseType_t xReturn = pdPASS;
10004698:	4785                	li	a5,1
1000469a:	fef42623          	sw	a5,-20(s0)
    Queue_t * const pxQueue = xQueue;
1000469e:	fdc42783          	lw	a5,-36(s0)
100046a2:	fef42423          	sw	a5,-24(s0)

    traceENTER_xQueueGenericReset( xQueue, xNewQueue );

    configASSERT( pxQueue );

    if( ( pxQueue != NULL ) &&
100046a6:	fe842783          	lw	a5,-24(s0)
100046aa:	10078563          	beqz	a5,100047b4 <.L2>
        ( pxQueue->uxLength >= 1U ) &&
100046ae:	fe842783          	lw	a5,-24(s0)
100046b2:	5fdc                	lw	a5,60(a5)
    if( ( pxQueue != NULL ) &&
100046b4:	10078063          	beqz	a5,100047b4 <.L2>
        /* Check for multiplication overflow. */
        ( ( SIZE_MAX / pxQueue->uxLength ) >= pxQueue->uxItemSize ) )
100046b8:	fe842783          	lw	a5,-24(s0)
100046bc:	43b8                	lw	a4,64(a5)
100046be:	fe842783          	lw	a5,-24(s0)
100046c2:	5fdc                	lw	a5,60(a5)
100046c4:	4681                	li	a3,0
100046c6:	02f737b3          	mulhu	a5,a4,a5
100046ca:	c391                	beqz	a5,100046ce <.L3>
100046cc:	4685                	li	a3,1

100046ce <.L3>:
100046ce:	87b6                	mv	a5,a3
        ( pxQueue->uxLength >= 1U ) &&
100046d0:	e3f5                	bnez	a5,100047b4 <.L2>
    {
        taskENTER_CRITICAL();
100046d2:	30047073          	csrci	mstatus,8
100046d6:	1000d7b7          	lui	a5,0x1000d
100046da:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100046de:	00178713          	addi	a4,a5,1
100046e2:	1000d7b7          	lui	a5,0x1000d
100046e6:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
        {
            pxQueue->u.xQueue.pcTail = pxQueue->pcHead + ( pxQueue->uxLength * pxQueue->uxItemSize );
100046ea:	fe842783          	lw	a5,-24(s0)
100046ee:	4398                	lw	a4,0(a5)
100046f0:	fe842783          	lw	a5,-24(s0)
100046f4:	5fd4                	lw	a3,60(a5)
100046f6:	fe842783          	lw	a5,-24(s0)
100046fa:	43bc                	lw	a5,64(a5)
100046fc:	02f687b3          	mul	a5,a3,a5
10004700:	973e                	add	a4,a4,a5
10004702:	fe842783          	lw	a5,-24(s0)
10004706:	c798                	sw	a4,8(a5)
            pxQueue->uxMessagesWaiting = ( UBaseType_t ) 0U;
10004708:	fe842783          	lw	a5,-24(s0)
1000470c:	0207ac23          	sw	zero,56(a5)
            pxQueue->pcWriteTo = pxQueue->pcHead;
10004710:	fe842783          	lw	a5,-24(s0)
10004714:	4398                	lw	a4,0(a5)
10004716:	fe842783          	lw	a5,-24(s0)
1000471a:	c3d8                	sw	a4,4(a5)
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead + ( ( pxQueue->uxLength - 1U ) * pxQueue->uxItemSize );
1000471c:	fe842783          	lw	a5,-24(s0)
10004720:	4398                	lw	a4,0(a5)
10004722:	fe842783          	lw	a5,-24(s0)
10004726:	5fdc                	lw	a5,60(a5)
10004728:	fff78693          	addi	a3,a5,-1
1000472c:	fe842783          	lw	a5,-24(s0)
10004730:	43bc                	lw	a5,64(a5)
10004732:	02f687b3          	mul	a5,a3,a5
10004736:	973e                	add	a4,a4,a5
10004738:	fe842783          	lw	a5,-24(s0)
1000473c:	c7d8                	sw	a4,12(a5)
            pxQueue->cRxLock = queueUNLOCKED;
1000473e:	fe842783          	lw	a5,-24(s0)
10004742:	577d                	li	a4,-1
10004744:	04e78223          	sb	a4,68(a5)
            pxQueue->cTxLock = queueUNLOCKED;
10004748:	fe842783          	lw	a5,-24(s0)
1000474c:	577d                	li	a4,-1
1000474e:	04e782a3          	sb	a4,69(a5)

            if( xNewQueue == pdFALSE )
10004752:	fd842783          	lw	a5,-40(s0)
10004756:	e385                	bnez	a5,10004776 <.L5>
                /* If there are tasks blocked waiting to read from the queue, then
                 * the tasks will remain blocked as after this function exits the queue
                 * will still be empty.  If there are tasks blocked waiting to write to
                 * the queue, then one should be unblocked as after this function exits
                 * it will be possible to write to it. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004758:	fe842783          	lw	a5,-24(s0)
1000475c:	4b9c                	lw	a5,16(a5)
1000475e:	cb8d                	beqz	a5,10004790 <.L6>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004760:	fe842783          	lw	a5,-24(s0)
10004764:	07c1                	addi	a5,a5,16
10004766:	853e                	mv	a0,a5
10004768:	9d9fe0ef          	jal	10003140 <xTaskRemoveFromEventList>
1000476c:	87aa                	mv	a5,a0
1000476e:	c38d                	beqz	a5,10004790 <.L6>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004770:	00000073          	ecall
10004774:	a831                	j	10004790 <.L6>

10004776 <.L5>:
                }
            }
            else
            {
                /* Ensure the event queues start in the correct state. */
                vListInitialise( &( pxQueue->xTasksWaitingToSend ) );
10004776:	fe842783          	lw	a5,-24(s0)
1000477a:	07c1                	addi	a5,a5,16
1000477c:	853e                	mv	a0,a5
1000477e:	ef6ff0ef          	jal	10003e74 <vListInitialise>
                vListInitialise( &( pxQueue->xTasksWaitingToReceive ) );
10004782:	fe842783          	lw	a5,-24(s0)
10004786:	02478793          	addi	a5,a5,36
1000478a:	853e                	mv	a0,a5
1000478c:	ee8ff0ef          	jal	10003e74 <vListInitialise>

10004790 <.L6>:
            }
        }
        taskEXIT_CRITICAL();
10004790:	1000d7b7          	lui	a5,0x1000d
10004794:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004798:	fff78713          	addi	a4,a5,-1
1000479c:	1000d7b7          	lui	a5,0x1000d
100047a0:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
100047a4:	1000d7b7          	lui	a5,0x1000d
100047a8:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100047ac:	e791                	bnez	a5,100047b8 <.L8>
100047ae:	30046073          	csrsi	mstatus,8
100047b2:	a019                	j	100047b8 <.L8>

100047b4 <.L2>:
    }
    else
    {
        xReturn = pdFAIL;
100047b4:	fe042623          	sw	zero,-20(s0)

100047b8 <.L8>:

    /* A value is returned for calling semantic consistency with previous
     * versions. */
    traceRETURN_xQueueGenericReset( xReturn );

    return xReturn;
100047b8:	fec42783          	lw	a5,-20(s0)
}
100047bc:	853e                	mv	a0,a5
100047be:	50b2                	lw	ra,44(sp)
100047c0:	5422                	lw	s0,40(sp)
100047c2:	6145                	addi	sp,sp,48
100047c4:	8082                	ret

100047c6 <xQueueGenericCreate>:
#if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )

    QueueHandle_t xQueueGenericCreate( const UBaseType_t uxQueueLength,
                                       const UBaseType_t uxItemSize,
                                       const uint8_t ucQueueType )
    {
100047c6:	7179                	addi	sp,sp,-48
100047c8:	d606                	sw	ra,44(sp)
100047ca:	d422                	sw	s0,40(sp)
100047cc:	1800                	addi	s0,sp,48
100047ce:	fca42e23          	sw	a0,-36(s0)
100047d2:	fcb42c23          	sw	a1,-40(s0)
100047d6:	87b2                	mv	a5,a2
100047d8:	fcf40ba3          	sb	a5,-41(s0)
        Queue_t * pxNewQueue = NULL;
100047dc:	fe042623          	sw	zero,-20(s0)
        size_t xQueueSizeInBytes;
        uint8_t * pucQueueStorage;

        traceENTER_xQueueGenericCreate( uxQueueLength, uxItemSize, ucQueueType );

        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
100047e0:	fdc42783          	lw	a5,-36(s0)
100047e4:	c3c1                	beqz	a5,10004864 <.L11>
            /* Check for multiplication overflow. */
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
100047e6:	4681                	li	a3,0
100047e8:	fd842703          	lw	a4,-40(s0)
100047ec:	fdc42783          	lw	a5,-36(s0)
100047f0:	02f737b3          	mulhu	a5,a4,a5
100047f4:	c391                	beqz	a5,100047f8 <.L12>
100047f6:	4685                	li	a3,1

100047f8 <.L12>:
100047f8:	87b6                	mv	a5,a3
        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
100047fa:	e7ad                	bnez	a5,10004864 <.L11>
            /* Check for addition overflow. */
            /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
            /* coverity[misra_c_2012_rule_14_3_violation] */
            ( ( SIZE_MAX - sizeof( Queue_t ) ) >= ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize ) ) )
100047fc:	fdc42703          	lw	a4,-36(s0)
10004800:	fd842783          	lw	a5,-40(s0)
10004804:	02f70733          	mul	a4,a4,a5
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
10004808:	faf00793          	li	a5,-81
1000480c:	04e7ec63          	bltu	a5,a4,10004864 <.L11>
        {
            /* Allocate enough space to hold the maximum number of items that
             * can be in the queue at any time.  It is valid for uxItemSize to be
             * zero in the case the queue is used as a semaphore. */
            xQueueSizeInBytes = ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize );
10004810:	fdc42703          	lw	a4,-36(s0)
10004814:	fd842783          	lw	a5,-40(s0)
10004818:	02f707b3          	mul	a5,a4,a5
1000481c:	fef42423          	sw	a5,-24(s0)

            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxNewQueue = ( Queue_t * ) pvPortMalloc( sizeof( Queue_t ) + xQueueSizeInBytes );
10004820:	fe842783          	lw	a5,-24(s0)
10004824:	05078793          	addi	a5,a5,80
10004828:	853e                	mv	a0,a5
1000482a:	97cff0ef          	jal	100039a6 <pvPortMalloc>
1000482e:	fea42623          	sw	a0,-20(s0)

            if( pxNewQueue != NULL )
10004832:	fec42783          	lw	a5,-20(s0)
10004836:	c79d                	beqz	a5,10004864 <.L11>
            {
                /* Jump past the queue structure to find the location of the queue
                 * storage area. */
                pucQueueStorage = ( uint8_t * ) pxNewQueue;
10004838:	fec42783          	lw	a5,-20(s0)
1000483c:	fef42223          	sw	a5,-28(s0)
                pucQueueStorage += sizeof( Queue_t );
10004840:	fe442783          	lw	a5,-28(s0)
10004844:	05078793          	addi	a5,a5,80
10004848:	fef42223          	sw	a5,-28(s0)
                     * deleted. */
                    pxNewQueue->ucStaticallyAllocated = pdFALSE;
                }
                #endif /* configSUPPORT_STATIC_ALLOCATION */

                prvInitialiseNewQueue( uxQueueLength, uxItemSize, pucQueueStorage, ucQueueType, pxNewQueue );
1000484c:	fd744783          	lbu	a5,-41(s0)
10004850:	fec42703          	lw	a4,-20(s0)
10004854:	86be                	mv	a3,a5
10004856:	fe442603          	lw	a2,-28(s0)
1000485a:	fd842583          	lw	a1,-40(s0)
1000485e:	fdc42503          	lw	a0,-36(s0)
10004862:	2801                	jal	10004872 <prvInitialiseNewQueue>

10004864 <.L11>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xQueueGenericCreate( pxNewQueue );

        return pxNewQueue;
10004864:	fec42783          	lw	a5,-20(s0)
    }
10004868:	853e                	mv	a0,a5
1000486a:	50b2                	lw	ra,44(sp)
1000486c:	5422                	lw	s0,40(sp)
1000486e:	6145                	addi	sp,sp,48
10004870:	8082                	ret

10004872 <prvInitialiseNewQueue>:
static void prvInitialiseNewQueue( const UBaseType_t uxQueueLength,
                                   const UBaseType_t uxItemSize,
                                   uint8_t * pucQueueStorage,
                                   const uint8_t ucQueueType,
                                   Queue_t * pxNewQueue )
{
10004872:	7179                	addi	sp,sp,-48
10004874:	d606                	sw	ra,44(sp)
10004876:	d422                	sw	s0,40(sp)
10004878:	1800                	addi	s0,sp,48
1000487a:	fea42623          	sw	a0,-20(s0)
1000487e:	feb42423          	sw	a1,-24(s0)
10004882:	fec42223          	sw	a2,-28(s0)
10004886:	87b6                	mv	a5,a3
10004888:	fce42e23          	sw	a4,-36(s0)
1000488c:	fef401a3          	sb	a5,-29(s0)
    /* Remove compiler warnings about unused parameters should
     * configUSE_TRACE_FACILITY not be set to 1. */
    ( void ) ucQueueType;

    if( uxItemSize == ( UBaseType_t ) 0 )
10004890:	fe842783          	lw	a5,-24(s0)
10004894:	e799                	bnez	a5,100048a2 <.L16>
    {
        /* No RAM was allocated for the queue storage area, but PC head cannot
         * be set to NULL because NULL is used as a key to say the queue is used as
         * a mutex.  Therefore just set pcHead to point to the queue as a benign
         * value that is known to be within the memory map. */
        pxNewQueue->pcHead = ( int8_t * ) pxNewQueue;
10004896:	fdc42783          	lw	a5,-36(s0)
1000489a:	fdc42703          	lw	a4,-36(s0)
1000489e:	c398                	sw	a4,0(a5)
100048a0:	a031                	j	100048ac <.L17>

100048a2 <.L16>:
    }
    else
    {
        /* Set the head to the start of the queue storage area. */
        pxNewQueue->pcHead = ( int8_t * ) pucQueueStorage;
100048a2:	fdc42783          	lw	a5,-36(s0)
100048a6:	fe442703          	lw	a4,-28(s0)
100048aa:	c398                	sw	a4,0(a5)

100048ac <.L17>:
    }

    /* Initialise the queue members as described where the queue type is
     * defined. */
    pxNewQueue->uxLength = uxQueueLength;
100048ac:	fdc42783          	lw	a5,-36(s0)
100048b0:	fec42703          	lw	a4,-20(s0)
100048b4:	dfd8                	sw	a4,60(a5)
    pxNewQueue->uxItemSize = uxItemSize;
100048b6:	fdc42783          	lw	a5,-36(s0)
100048ba:	fe842703          	lw	a4,-24(s0)
100048be:	c3b8                	sw	a4,64(a5)
    ( void ) xQueueGenericReset( pxNewQueue, pdTRUE );
100048c0:	4585                	li	a1,1
100048c2:	fdc42503          	lw	a0,-36(s0)
100048c6:	33c9                	jal	10004688 <xQueueGenericReset>

    #if ( configUSE_TRACE_FACILITY == 1 )
    {
        pxNewQueue->ucQueueType = ucQueueType;
100048c8:	fdc42783          	lw	a5,-36(s0)
100048cc:	fe344703          	lbu	a4,-29(s0)
100048d0:	04e78623          	sb	a4,76(a5)
        pxNewQueue->pxQueueSetContainer = NULL;
    }
    #endif /* configUSE_QUEUE_SETS */

    traceQUEUE_CREATE( pxNewQueue );
}
100048d4:	0001                	nop
100048d6:	50b2                	lw	ra,44(sp)
100048d8:	5422                	lw	s0,40(sp)
100048da:	6145                	addi	sp,sp,48
100048dc:	8082                	ret

100048de <xQueueGenericSend>:

BaseType_t xQueueGenericSend( QueueHandle_t xQueue,
                              const void * const pvItemToQueue,
                              TickType_t xTicksToWait,
                              const BaseType_t xCopyPosition )
{
100048de:	7139                	addi	sp,sp,-64
100048e0:	de06                	sw	ra,60(sp)
100048e2:	dc22                	sw	s0,56(sp)
100048e4:	0080                	addi	s0,sp,64
100048e6:	fca42623          	sw	a0,-52(s0)
100048ea:	fcb42423          	sw	a1,-56(s0)
100048ee:	fcc42223          	sw	a2,-60(s0)
100048f2:	fcd42023          	sw	a3,-64(s0)
    BaseType_t xEntryTimeSet = pdFALSE, xYieldRequired;
100048f6:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
100048fa:	fcc42783          	lw	a5,-52(s0)
100048fe:	fef42423          	sw	a5,-24(s0)

10004902 <.L61>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
10004902:	30047073          	csrci	mstatus,8
10004906:	1000d7b7          	lui	a5,0x1000d
1000490a:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000490e:	00178713          	addi	a4,a5,1
10004912:	1000d7b7          	lui	a5,0x1000d
10004916:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
        {
            /* Is there room on the queue now?  The running task must be the
             * highest priority task wanting to access the queue.  If the head item
             * in the queue is to be overwritten then it does not matter if the
             * queue is full. */
            if( ( pxQueue->uxMessagesWaiting < pxQueue->uxLength ) || ( xCopyPosition == queueOVERWRITE ) )
1000491a:	fe842783          	lw	a5,-24(s0)
1000491e:	5f98                	lw	a4,56(a5)
10004920:	fe842783          	lw	a5,-24(s0)
10004924:	5fdc                	lw	a5,60(a5)
10004926:	00f76763          	bltu	a4,a5,10004934 <.L45>
1000492a:	fc042703          	lw	a4,-64(s0)
1000492e:	4789                	li	a5,2
10004930:	06f71363          	bne	a4,a5,10004996 <.L46>

10004934 <.L45>:
                        }
                    }
                }
                #else /* configUSE_QUEUE_SETS */
                {
                    xYieldRequired = prvCopyDataToQueue( pxQueue, pvItemToQueue, xCopyPosition );
10004934:	fc042603          	lw	a2,-64(s0)
10004938:	fc842583          	lw	a1,-56(s0)
1000493c:	fe842503          	lw	a0,-24(s0)
10004940:	2911                	jal	10004d54 <prvCopyDataToQueue>
10004942:	fea42223          	sw	a0,-28(s0)

                    /* If there was a task waiting for data to arrive on the
                     * queue then unblock it now. */
                    if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
10004946:	fe842783          	lw	a5,-24(s0)
1000494a:	53dc                	lw	a5,36(a5)
1000494c:	cf89                	beqz	a5,10004966 <.L47>
                    {
                        if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
1000494e:	fe842783          	lw	a5,-24(s0)
10004952:	02478793          	addi	a5,a5,36
10004956:	853e                	mv	a0,a5
10004958:	fe8fe0ef          	jal	10003140 <xTaskRemoveFromEventList>
1000495c:	87aa                	mv	a5,a0
1000495e:	cb89                	beqz	a5,10004970 <.L48>
                        {
                            /* The unblocked task has a priority higher than
                             * our own so yield immediately.  Yes it is ok to do
                             * this from within the critical section - the kernel
                             * takes care of that. */
                            queueYIELD_IF_USING_PREEMPTION();
10004960:	00000073          	ecall
10004964:	a031                	j	10004970 <.L48>

10004966 <.L47>:
                        else
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }
                    else if( xYieldRequired != pdFALSE )
10004966:	fe442783          	lw	a5,-28(s0)
1000496a:	c399                	beqz	a5,10004970 <.L48>
                    {
                        /* This path is a special case that will only get
                         * executed if the task was holding multiple mutexes and
                         * the mutexes were given back in an order that is
                         * different to that in which they were taken. */
                        queueYIELD_IF_USING_PREEMPTION();
1000496c:	00000073          	ecall

10004970 <.L48>:
                        mtCOVERAGE_TEST_MARKER();
                    }
                }
                #endif /* configUSE_QUEUE_SETS */

                taskEXIT_CRITICAL();
10004970:	1000d7b7          	lui	a5,0x1000d
10004974:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004978:	fff78713          	addi	a4,a5,-1
1000497c:	1000d7b7          	lui	a5,0x1000d
10004980:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004984:	1000d7b7          	lui	a5,0x1000d
10004988:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000498c:	e399                	bnez	a5,10004992 <.L49>
1000498e:	30046073          	csrsi	mstatus,8

10004992 <.L49>:

                traceRETURN_xQueueGenericSend( pdPASS );

                return pdPASS;
10004992:	4785                	li	a5,1
10004994:	aa2d                	j	10004ace <.L62>

10004996 <.L46>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
10004996:	fc442783          	lw	a5,-60(s0)
1000499a:	e785                	bnez	a5,100049c2 <.L51>
                {
                    /* The queue was full and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
1000499c:	1000d7b7          	lui	a5,0x1000d
100049a0:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100049a4:	fff78713          	addi	a4,a5,-1
100049a8:	1000d7b7          	lui	a5,0x1000d
100049ac:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
100049b0:	1000d7b7          	lui	a5,0x1000d
100049b4:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100049b8:	e399                	bnez	a5,100049be <.L52>
100049ba:	30046073          	csrsi	mstatus,8

100049be <.L52>:
                    /* Return to the original privilege level before exiting
                     * the function. */
                    traceQUEUE_SEND_FAILED( pxQueue );
                    traceRETURN_xQueueGenericSend( errQUEUE_FULL );

                    return errQUEUE_FULL;
100049be:	4781                	li	a5,0
100049c0:	a239                	j	10004ace <.L62>

100049c2 <.L51>:
                }
                else if( xEntryTimeSet == pdFALSE )
100049c2:	fec42783          	lw	a5,-20(s0)
100049c6:	eb89                	bnez	a5,100049d8 <.L53>
                {
                    /* The queue was full and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
100049c8:	fdc40793          	addi	a5,s0,-36
100049cc:	853e                	mv	a0,a5
100049ce:	9affe0ef          	jal	1000337c <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
100049d2:	4785                	li	a5,1
100049d4:	fef42623          	sw	a5,-20(s0)

100049d8 <.L53>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
100049d8:	1000d7b7          	lui	a5,0x1000d
100049dc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100049e0:	fff78713          	addi	a4,a5,-1
100049e4:	1000d7b7          	lui	a5,0x1000d
100049e8:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
100049ec:	1000d7b7          	lui	a5,0x1000d
100049f0:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100049f4:	e399                	bnez	a5,100049fa <.L54>
100049f6:	30046073          	csrsi	mstatus,8

100049fa <.L54>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
100049fa:	f57fd0ef          	jal	10002950 <vTaskSuspendAll>
        prvLockQueue( pxQueue );
100049fe:	30047073          	csrci	mstatus,8
10004a02:	1000d7b7          	lui	a5,0x1000d
10004a06:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004a0a:	00178713          	addi	a4,a5,1
10004a0e:	1000d7b7          	lui	a5,0x1000d
10004a12:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004a16:	fe842783          	lw	a5,-24(s0)
10004a1a:	0447c783          	lbu	a5,68(a5)
10004a1e:	01879713          	slli	a4,a5,0x18
10004a22:	8761                	srai	a4,a4,0x18
10004a24:	57fd                	li	a5,-1
10004a26:	00f71663          	bne	a4,a5,10004a32 <.L55>
10004a2a:	fe842783          	lw	a5,-24(s0)
10004a2e:	04078223          	sb	zero,68(a5)

10004a32 <.L55>:
10004a32:	fe842783          	lw	a5,-24(s0)
10004a36:	0457c783          	lbu	a5,69(a5)
10004a3a:	01879713          	slli	a4,a5,0x18
10004a3e:	8761                	srai	a4,a4,0x18
10004a40:	57fd                	li	a5,-1
10004a42:	00f71663          	bne	a4,a5,10004a4e <.L56>
10004a46:	fe842783          	lw	a5,-24(s0)
10004a4a:	040782a3          	sb	zero,69(a5)

10004a4e <.L56>:
10004a4e:	1000d7b7          	lui	a5,0x1000d
10004a52:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004a56:	fff78713          	addi	a4,a5,-1
10004a5a:	1000d7b7          	lui	a5,0x1000d
10004a5e:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004a62:	1000d7b7          	lui	a5,0x1000d
10004a66:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004a6a:	e399                	bnez	a5,10004a70 <.L57>
10004a6c:	30046073          	csrsi	mstatus,8

10004a70 <.L57>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10004a70:	fc440713          	addi	a4,s0,-60
10004a74:	fdc40793          	addi	a5,s0,-36
10004a78:	85ba                	mv	a1,a4
10004a7a:	853e                	mv	a0,a5
10004a7c:	933fe0ef          	jal	100033ae <xTaskCheckForTimeOut>
10004a80:	87aa                	mv	a5,a0
10004a82:	e3a1                	bnez	a5,10004ac2 <.L58>
        {
            if( prvIsQueueFull( pxQueue ) != pdFALSE )
10004a84:	fe842503          	lw	a0,-24(s0)
10004a88:	2bc5                	jal	10005078 <prvIsQueueFull>
10004a8a:	87aa                	mv	a5,a0
10004a8c:	c78d                	beqz	a5,10004ab6 <.L59>
            {
                traceBLOCKING_ON_QUEUE_SEND( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToSend ), xTicksToWait );
10004a8e:	fe842783          	lw	a5,-24(s0)
10004a92:	07c1                	addi	a5,a5,16
10004a94:	fc442703          	lw	a4,-60(s0)
10004a98:	85ba                	mv	a1,a4
10004a9a:	853e                	mv	a0,a5
10004a9c:	dd0fe0ef          	jal	1000306c <vTaskPlaceOnEventList>
                /* Unlocking the queue means queue events can effect the
                 * event list. It is possible that interrupts occurring now
                 * remove this task from the event list again - but as the
                 * scheduler is suspended the task will go onto the pending
                 * ready list instead of the actual ready list. */
                prvUnlockQueue( pxQueue );
10004aa0:	fe842503          	lw	a0,-24(s0)
10004aa4:	2191                	jal	10004ee8 <prvUnlockQueue>
                /* Resuming the scheduler will move tasks from the pending
                 * ready list into the ready list - so it is feasible that this
                 * task is already in the ready list before it yields - in which
                 * case the yield will not cause a context switch unless there
                 * is also a higher priority task in the pending ready list. */
                if( xTaskResumeAll() == pdFALSE )
10004aa6:	ed1fd0ef          	jal	10002976 <xTaskResumeAll>
10004aaa:	87aa                	mv	a5,a0
10004aac:	e4079be3          	bnez	a5,10004902 <.L61>
                {
                    taskYIELD_WITHIN_API();
10004ab0:	00000073          	ecall
10004ab4:	b5b9                	j	10004902 <.L61>

10004ab6 <.L59>:
                }
            }
            else
            {
                /* Try again. */
                prvUnlockQueue( pxQueue );
10004ab6:	fe842503          	lw	a0,-24(s0)
10004aba:	213d                	jal	10004ee8 <prvUnlockQueue>
                ( void ) xTaskResumeAll();
10004abc:	ebbfd0ef          	jal	10002976 <xTaskResumeAll>
10004ac0:	b589                	j	10004902 <.L61>

10004ac2 <.L58>:
            }
        }
        else
        {
            /* The timeout has expired. */
            prvUnlockQueue( pxQueue );
10004ac2:	fe842503          	lw	a0,-24(s0)
10004ac6:	210d                	jal	10004ee8 <prvUnlockQueue>
            ( void ) xTaskResumeAll();
10004ac8:	eaffd0ef          	jal	10002976 <xTaskResumeAll>

            traceQUEUE_SEND_FAILED( pxQueue );
            traceRETURN_xQueueGenericSend( errQUEUE_FULL );

            return errQUEUE_FULL;
10004acc:	4781                	li	a5,0

10004ace <.L62>:
        }
    }
}
10004ace:	853e                	mv	a0,a5
10004ad0:	50f2                	lw	ra,60(sp)
10004ad2:	5462                	lw	s0,56(sp)
10004ad4:	6121                	addi	sp,sp,64
10004ad6:	8082                	ret

10004ad8 <xQueueReceive>:
/*-----------------------------------------------------------*/

BaseType_t xQueueReceive( QueueHandle_t xQueue,
                          void * const pvBuffer,
                          TickType_t xTicksToWait )
{
10004ad8:	7139                	addi	sp,sp,-64
10004ada:	de06                	sw	ra,60(sp)
10004adc:	dc22                	sw	s0,56(sp)
10004ade:	0080                	addi	s0,sp,64
10004ae0:	fca42623          	sw	a0,-52(s0)
10004ae4:	fcb42423          	sw	a1,-56(s0)
10004ae8:	fcc42223          	sw	a2,-60(s0)
    BaseType_t xEntryTimeSet = pdFALSE;
10004aec:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
10004af0:	fcc42783          	lw	a5,-52(s0)
10004af4:	fef42423          	sw	a5,-24(s0)

10004af8 <.L91>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
10004af8:	30047073          	csrci	mstatus,8
10004afc:	1000d7b7          	lui	a5,0x1000d
10004b00:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004b04:	00178713          	addi	a4,a5,1
10004b08:	1000d7b7          	lui	a5,0x1000d
10004b0c:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>

10004b10 <.LBB7>:
        {
            const UBaseType_t uxMessagesWaiting = pxQueue->uxMessagesWaiting;
10004b10:	fe842783          	lw	a5,-24(s0)
10004b14:	5f9c                	lw	a5,56(a5)
10004b16:	fef42223          	sw	a5,-28(s0)

            /* Is there data in the queue now?  To be running the calling task
             * must be the highest priority task wanting to access the queue. */
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
10004b1a:	fe442783          	lw	a5,-28(s0)
10004b1e:	cfb1                	beqz	a5,10004b7a <.L77>
            {
                /* Data available, remove one item. */
                prvCopyDataFromQueue( pxQueue, pvBuffer );
10004b20:	fc842583          	lw	a1,-56(s0)
10004b24:	fe842503          	lw	a0,-24(s0)
10004b28:	2e99                	jal	10004e7e <prvCopyDataFromQueue>
                traceQUEUE_RECEIVE( pxQueue );
                pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting - ( UBaseType_t ) 1 );
10004b2a:	fe442783          	lw	a5,-28(s0)
10004b2e:	fff78713          	addi	a4,a5,-1
10004b32:	fe842783          	lw	a5,-24(s0)
10004b36:	df98                	sw	a4,56(a5)

                /* There is now space in the queue, were any tasks waiting to
                 * post to the queue?  If so, unblock the highest priority waiting
                 * task. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004b38:	fe842783          	lw	a5,-24(s0)
10004b3c:	4b9c                	lw	a5,16(a5)
10004b3e:	cb99                	beqz	a5,10004b54 <.L78>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004b40:	fe842783          	lw	a5,-24(s0)
10004b44:	07c1                	addi	a5,a5,16
10004b46:	853e                	mv	a0,a5
10004b48:	df8fe0ef          	jal	10003140 <xTaskRemoveFromEventList>
10004b4c:	87aa                	mv	a5,a0
10004b4e:	c399                	beqz	a5,10004b54 <.L78>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004b50:	00000073          	ecall

10004b54 <.L78>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                taskEXIT_CRITICAL();
10004b54:	1000d7b7          	lui	a5,0x1000d
10004b58:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004b5c:	fff78713          	addi	a4,a5,-1
10004b60:	1000d7b7          	lui	a5,0x1000d
10004b64:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004b68:	1000d7b7          	lui	a5,0x1000d
10004b6c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004b70:	e399                	bnez	a5,10004b76 <.L79>
10004b72:	30046073          	csrsi	mstatus,8

10004b76 <.L79>:

                traceRETURN_xQueueReceive( pdPASS );

                return pdPASS;
10004b76:	4785                	li	a5,1
10004b78:	a2a1                	j	10004cc0 <.L92>

10004b7a <.L77>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
10004b7a:	fc442783          	lw	a5,-60(s0)
10004b7e:	e785                	bnez	a5,10004ba6 <.L81>
                {
                    /* The queue was empty and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
10004b80:	1000d7b7          	lui	a5,0x1000d
10004b84:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004b88:	fff78713          	addi	a4,a5,-1
10004b8c:	1000d7b7          	lui	a5,0x1000d
10004b90:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004b94:	1000d7b7          	lui	a5,0x1000d
10004b98:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004b9c:	e399                	bnez	a5,10004ba2 <.L82>
10004b9e:	30046073          	csrsi	mstatus,8

10004ba2 <.L82>:

                    traceQUEUE_RECEIVE_FAILED( pxQueue );
                    traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                    return errQUEUE_EMPTY;
10004ba2:	4781                	li	a5,0
10004ba4:	aa31                	j	10004cc0 <.L92>

10004ba6 <.L81>:
                }
                else if( xEntryTimeSet == pdFALSE )
10004ba6:	fec42783          	lw	a5,-20(s0)
10004baa:	eb89                	bnez	a5,10004bbc <.L83>
                {
                    /* The queue was empty and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
10004bac:	fdc40793          	addi	a5,s0,-36
10004bb0:	853e                	mv	a0,a5
10004bb2:	fcafe0ef          	jal	1000337c <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
10004bb6:	4785                	li	a5,1
10004bb8:	fef42623          	sw	a5,-20(s0)

10004bbc <.L83>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
10004bbc:	1000d7b7          	lui	a5,0x1000d
10004bc0:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004bc4:	fff78713          	addi	a4,a5,-1
10004bc8:	1000d7b7          	lui	a5,0x1000d
10004bcc:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004bd0:	1000d7b7          	lui	a5,0x1000d
10004bd4:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004bd8:	e399                	bnez	a5,10004bde <.L84>
10004bda:	30046073          	csrsi	mstatus,8

10004bde <.L84>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
10004bde:	d73fd0ef          	jal	10002950 <vTaskSuspendAll>
        prvLockQueue( pxQueue );
10004be2:	30047073          	csrci	mstatus,8
10004be6:	1000d7b7          	lui	a5,0x1000d
10004bea:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004bee:	00178713          	addi	a4,a5,1
10004bf2:	1000d7b7          	lui	a5,0x1000d
10004bf6:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004bfa:	fe842783          	lw	a5,-24(s0)
10004bfe:	0447c783          	lbu	a5,68(a5)
10004c02:	01879713          	slli	a4,a5,0x18
10004c06:	8761                	srai	a4,a4,0x18
10004c08:	57fd                	li	a5,-1
10004c0a:	00f71663          	bne	a4,a5,10004c16 <.L85>
10004c0e:	fe842783          	lw	a5,-24(s0)
10004c12:	04078223          	sb	zero,68(a5)

10004c16 <.L85>:
10004c16:	fe842783          	lw	a5,-24(s0)
10004c1a:	0457c783          	lbu	a5,69(a5)
10004c1e:	01879713          	slli	a4,a5,0x18
10004c22:	8761                	srai	a4,a4,0x18
10004c24:	57fd                	li	a5,-1
10004c26:	00f71663          	bne	a4,a5,10004c32 <.L86>
10004c2a:	fe842783          	lw	a5,-24(s0)
10004c2e:	040782a3          	sb	zero,69(a5)

10004c32 <.L86>:
10004c32:	1000d7b7          	lui	a5,0x1000d
10004c36:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004c3a:	fff78713          	addi	a4,a5,-1
10004c3e:	1000d7b7          	lui	a5,0x1000d
10004c42:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004c46:	1000d7b7          	lui	a5,0x1000d
10004c4a:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004c4e:	e399                	bnez	a5,10004c54 <.L87>
10004c50:	30046073          	csrsi	mstatus,8

10004c54 <.L87>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10004c54:	fc440713          	addi	a4,s0,-60
10004c58:	fdc40793          	addi	a5,s0,-36
10004c5c:	85ba                	mv	a1,a4
10004c5e:	853e                	mv	a0,a5
10004c60:	f4efe0ef          	jal	100033ae <xTaskCheckForTimeOut>
10004c64:	87aa                	mv	a5,a0
10004c66:	e3a9                	bnez	a5,10004ca8 <.L88>
        {
            /* The timeout has not expired.  If the queue is still empty place
             * the task on the list of tasks waiting to receive from the queue. */
            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10004c68:	fe842503          	lw	a0,-24(s0)
10004c6c:	2655                	jal	10005010 <prvIsQueueEmpty>
10004c6e:	87aa                	mv	a5,a0
10004c70:	c795                	beqz	a5,10004c9c <.L89>
            {
                traceBLOCKING_ON_QUEUE_RECEIVE( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait );
10004c72:	fe842783          	lw	a5,-24(s0)
10004c76:	02478793          	addi	a5,a5,36
10004c7a:	fc442703          	lw	a4,-60(s0)
10004c7e:	85ba                	mv	a1,a4
10004c80:	853e                	mv	a0,a5
10004c82:	beafe0ef          	jal	1000306c <vTaskPlaceOnEventList>
                prvUnlockQueue( pxQueue );
10004c86:	fe842503          	lw	a0,-24(s0)
10004c8a:	2cb9                	jal	10004ee8 <prvUnlockQueue>

                if( xTaskResumeAll() == pdFALSE )
10004c8c:	cebfd0ef          	jal	10002976 <xTaskResumeAll>
10004c90:	87aa                	mv	a5,a0
10004c92:	e60793e3          	bnez	a5,10004af8 <.L91>
                {
                    taskYIELD_WITHIN_API();
10004c96:	00000073          	ecall
10004c9a:	bdb9                	j	10004af8 <.L91>

10004c9c <.L89>:
            }
            else
            {
                /* The queue contains data again.  Loop back to try and read the
                 * data. */
                prvUnlockQueue( pxQueue );
10004c9c:	fe842503          	lw	a0,-24(s0)
10004ca0:	24a1                	jal	10004ee8 <prvUnlockQueue>
                ( void ) xTaskResumeAll();
10004ca2:	cd5fd0ef          	jal	10002976 <xTaskResumeAll>
10004ca6:	bd89                	j	10004af8 <.L91>

10004ca8 <.L88>:
        }
        else
        {
            /* Timed out.  If there is no data in the queue exit, otherwise loop
             * back and attempt to read the data. */
            prvUnlockQueue( pxQueue );
10004ca8:	fe842503          	lw	a0,-24(s0)
10004cac:	2c35                	jal	10004ee8 <prvUnlockQueue>
            ( void ) xTaskResumeAll();
10004cae:	cc9fd0ef          	jal	10002976 <xTaskResumeAll>

            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10004cb2:	fe842503          	lw	a0,-24(s0)
10004cb6:	2ea9                	jal	10005010 <prvIsQueueEmpty>
10004cb8:	87aa                	mv	a5,a0
10004cba:	e2078fe3          	beqz	a5,10004af8 <.L91>
            {
                traceQUEUE_RECEIVE_FAILED( pxQueue );
                traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                return errQUEUE_EMPTY;
10004cbe:	4781                	li	a5,0

10004cc0 <.L92>:
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
    }
}
10004cc0:	853e                	mv	a0,a5
10004cc2:	50f2                	lw	ra,60(sp)
10004cc4:	5462                	lw	s0,56(sp)
10004cc6:	6121                	addi	sp,sp,64
10004cc8:	8082                	ret

10004cca <uxQueueMessagesWaiting>:
    return xReturn;
}
/*-----------------------------------------------------------*/

UBaseType_t uxQueueMessagesWaiting( const QueueHandle_t xQueue )
{
10004cca:	7179                	addi	sp,sp,-48
10004ccc:	d606                	sw	ra,44(sp)
10004cce:	d422                	sw	s0,40(sp)
10004cd0:	1800                	addi	s0,sp,48
10004cd2:	fca42e23          	sw	a0,-36(s0)

    traceENTER_uxQueueMessagesWaiting( xQueue );

    configASSERT( xQueue );

    portBASE_TYPE_ENTER_CRITICAL();
10004cd6:	30047073          	csrci	mstatus,8
10004cda:	1000d7b7          	lui	a5,0x1000d
10004cde:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004ce2:	00178713          	addi	a4,a5,1
10004ce6:	1000d7b7          	lui	a5,0x1000d
10004cea:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
    {
        uxReturn = ( ( Queue_t * ) xQueue )->uxMessagesWaiting;
10004cee:	fdc42783          	lw	a5,-36(s0)
10004cf2:	5f9c                	lw	a5,56(a5)
10004cf4:	fef42623          	sw	a5,-20(s0)
    }
    portBASE_TYPE_EXIT_CRITICAL();
10004cf8:	1000d7b7          	lui	a5,0x1000d
10004cfc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004d00:	fff78713          	addi	a4,a5,-1
10004d04:	1000d7b7          	lui	a5,0x1000d
10004d08:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004d0c:	1000d7b7          	lui	a5,0x1000d
10004d10:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004d14:	e399                	bnez	a5,10004d1a <.L141>
10004d16:	30046073          	csrsi	mstatus,8

10004d1a <.L141>:

    traceRETURN_uxQueueMessagesWaiting( uxReturn );

    return uxReturn;
10004d1a:	fec42783          	lw	a5,-20(s0)
}
10004d1e:	853e                	mv	a0,a5
10004d20:	50b2                	lw	ra,44(sp)
10004d22:	5422                	lw	s0,40(sp)
10004d24:	6145                	addi	sp,sp,48
10004d26:	8082                	ret

10004d28 <vQueueDelete>:
    return uxReturn;
}
/*-----------------------------------------------------------*/

void vQueueDelete( QueueHandle_t xQueue )
{
10004d28:	7179                	addi	sp,sp,-48
10004d2a:	d606                	sw	ra,44(sp)
10004d2c:	d422                	sw	s0,40(sp)
10004d2e:	1800                	addi	s0,sp,48
10004d30:	fca42e23          	sw	a0,-36(s0)
    Queue_t * const pxQueue = xQueue;
10004d34:	fdc42783          	lw	a5,-36(s0)
10004d38:	fef42623          	sw	a5,-20(s0)
    configASSERT( pxQueue );
    traceQUEUE_DELETE( pxQueue );

    #if ( configQUEUE_REGISTRY_SIZE > 0 )
    {
        vQueueUnregisterQueue( pxQueue );
10004d3c:	fec42503          	lw	a0,-20(s0)
10004d40:	218d                	jal	100051a2 <vQueueUnregisterQueue>

    #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) )
    {
        /* The queue can only have been allocated dynamically - free it
         * again. */
        vPortFree( pxQueue );
10004d42:	fec42503          	lw	a0,-20(s0)
10004d46:	e57fe0ef          	jal	10003b9c <vPortFree>
        ( void ) pxQueue;
    }
    #endif /* configSUPPORT_DYNAMIC_ALLOCATION */

    traceRETURN_vQueueDelete();
}
10004d4a:	0001                	nop
10004d4c:	50b2                	lw	ra,44(sp)
10004d4e:	5422                	lw	s0,40(sp)
10004d50:	6145                	addi	sp,sp,48
10004d52:	8082                	ret

10004d54 <prvCopyDataToQueue>:
/*-----------------------------------------------------------*/

static BaseType_t prvCopyDataToQueue( Queue_t * const pxQueue,
                                      const void * pvItemToQueue,
                                      const BaseType_t xPosition )
{
10004d54:	7179                	addi	sp,sp,-48
10004d56:	d606                	sw	ra,44(sp)
10004d58:	d422                	sw	s0,40(sp)
10004d5a:	1800                	addi	s0,sp,48
10004d5c:	fca42e23          	sw	a0,-36(s0)
10004d60:	fcb42c23          	sw	a1,-40(s0)
10004d64:	fcc42a23          	sw	a2,-44(s0)
    BaseType_t xReturn = pdFALSE;
10004d68:	fe042623          	sw	zero,-20(s0)
    UBaseType_t uxMessagesWaiting;

    /* This function is called from a critical section. */

    uxMessagesWaiting = pxQueue->uxMessagesWaiting;
10004d6c:	fdc42783          	lw	a5,-36(s0)
10004d70:	5f9c                	lw	a5,56(a5)
10004d72:	fef42423          	sw	a5,-24(s0)

    if( pxQueue->uxItemSize == ( UBaseType_t ) 0 )
10004d76:	fdc42783          	lw	a5,-36(s0)
10004d7a:	43bc                	lw	a5,64(a5)
10004d7c:	e395                	bnez	a5,10004da0 <.L163>
    {
        #if ( configUSE_MUTEXES == 1 )
        {
            if( pxQueue->uxQueueType == queueQUEUE_IS_MUTEX )
10004d7e:	fdc42783          	lw	a5,-36(s0)
10004d82:	439c                	lw	a5,0(a5)
10004d84:	eff9                	bnez	a5,10004e62 <.L164>
            {
                /* The mutex is no longer being held. */
                xReturn = xTaskPriorityDisinherit( pxQueue->u.xSemaphore.xMutexHolder );
10004d86:	fdc42783          	lw	a5,-36(s0)
10004d8a:	479c                	lw	a5,8(a5)
10004d8c:	853e                	mv	a0,a5
10004d8e:	92ffe0ef          	jal	100036bc <xTaskPriorityDisinherit>
10004d92:	fea42623          	sw	a0,-20(s0)
                pxQueue->u.xSemaphore.xMutexHolder = NULL;
10004d96:	fdc42783          	lw	a5,-36(s0)
10004d9a:	0007a423          	sw	zero,8(a5)
10004d9e:	a0d1                	j	10004e62 <.L164>

10004da0 <.L163>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configUSE_MUTEXES */
    }
    else if( xPosition == queueSEND_TO_BACK )
10004da0:	fd442783          	lw	a5,-44(s0)
10004da4:	e7b1                	bnez	a5,10004df0 <.L165>
    {
        ( void ) memcpy( ( void * ) pxQueue->pcWriteTo, pvItemToQueue, ( size_t ) pxQueue->uxItemSize );
10004da6:	fdc42783          	lw	a5,-36(s0)
10004daa:	43d8                	lw	a4,4(a5)
10004dac:	fdc42783          	lw	a5,-36(s0)
10004db0:	43bc                	lw	a5,64(a5)
10004db2:	863e                	mv	a2,a5
10004db4:	fd842583          	lw	a1,-40(s0)
10004db8:	853a                	mv	a0,a4
10004dba:	1b3040ef          	jal	1000976c <memcpy>
        pxQueue->pcWriteTo += pxQueue->uxItemSize;
10004dbe:	fdc42783          	lw	a5,-36(s0)
10004dc2:	43d8                	lw	a4,4(a5)
10004dc4:	fdc42783          	lw	a5,-36(s0)
10004dc8:	43bc                	lw	a5,64(a5)
10004dca:	973e                	add	a4,a4,a5
10004dcc:	fdc42783          	lw	a5,-36(s0)
10004dd0:	c3d8                	sw	a4,4(a5)

        if( pxQueue->pcWriteTo >= pxQueue->u.xQueue.pcTail )
10004dd2:	fdc42783          	lw	a5,-36(s0)
10004dd6:	43d8                	lw	a4,4(a5)
10004dd8:	fdc42783          	lw	a5,-36(s0)
10004ddc:	479c                	lw	a5,8(a5)
10004dde:	08f76263          	bltu	a4,a5,10004e62 <.L164>
        {
            pxQueue->pcWriteTo = pxQueue->pcHead;
10004de2:	fdc42783          	lw	a5,-36(s0)
10004de6:	4398                	lw	a4,0(a5)
10004de8:	fdc42783          	lw	a5,-36(s0)
10004dec:	c3d8                	sw	a4,4(a5)
10004dee:	a895                	j	10004e62 <.L164>

10004df0 <.L165>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    else
    {
        ( void ) memcpy( ( void * ) pxQueue->u.xQueue.pcReadFrom, pvItemToQueue, ( size_t ) pxQueue->uxItemSize );
10004df0:	fdc42783          	lw	a5,-36(s0)
10004df4:	47d8                	lw	a4,12(a5)
10004df6:	fdc42783          	lw	a5,-36(s0)
10004dfa:	43bc                	lw	a5,64(a5)
10004dfc:	863e                	mv	a2,a5
10004dfe:	fd842583          	lw	a1,-40(s0)
10004e02:	853a                	mv	a0,a4
10004e04:	169040ef          	jal	1000976c <memcpy>
        pxQueue->u.xQueue.pcReadFrom -= pxQueue->uxItemSize;
10004e08:	fdc42783          	lw	a5,-36(s0)
10004e0c:	47d8                	lw	a4,12(a5)
10004e0e:	fdc42783          	lw	a5,-36(s0)
10004e12:	43bc                	lw	a5,64(a5)
10004e14:	40f007b3          	neg	a5,a5
10004e18:	973e                	add	a4,a4,a5
10004e1a:	fdc42783          	lw	a5,-36(s0)
10004e1e:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom < pxQueue->pcHead )
10004e20:	fdc42783          	lw	a5,-36(s0)
10004e24:	47d8                	lw	a4,12(a5)
10004e26:	fdc42783          	lw	a5,-36(s0)
10004e2a:	439c                	lw	a5,0(a5)
10004e2c:	00f77e63          	bgeu	a4,a5,10004e48 <.L166>
        {
            pxQueue->u.xQueue.pcReadFrom = ( pxQueue->u.xQueue.pcTail - pxQueue->uxItemSize );
10004e30:	fdc42783          	lw	a5,-36(s0)
10004e34:	4798                	lw	a4,8(a5)
10004e36:	fdc42783          	lw	a5,-36(s0)
10004e3a:	43bc                	lw	a5,64(a5)
10004e3c:	40f007b3          	neg	a5,a5
10004e40:	973e                	add	a4,a4,a5
10004e42:	fdc42783          	lw	a5,-36(s0)
10004e46:	c7d8                	sw	a4,12(a5)

10004e48 <.L166>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        if( xPosition == queueOVERWRITE )
10004e48:	fd442703          	lw	a4,-44(s0)
10004e4c:	4789                	li	a5,2
10004e4e:	00f71a63          	bne	a4,a5,10004e62 <.L164>
        {
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
10004e52:	fe842783          	lw	a5,-24(s0)
10004e56:	c791                	beqz	a5,10004e62 <.L164>
            {
                /* An item is not being added but overwritten, so subtract
                 * one from the recorded number of items in the queue so when
                 * one is added again below the number of recorded items remains
                 * correct. */
                --uxMessagesWaiting;
10004e58:	fe842783          	lw	a5,-24(s0)
10004e5c:	17fd                	addi	a5,a5,-1
10004e5e:	fef42423          	sw	a5,-24(s0)

10004e62 <.L164>:
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }

    pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting + ( UBaseType_t ) 1 );
10004e62:	fe842783          	lw	a5,-24(s0)
10004e66:	00178713          	addi	a4,a5,1
10004e6a:	fdc42783          	lw	a5,-36(s0)
10004e6e:	df98                	sw	a4,56(a5)

    return xReturn;
10004e70:	fec42783          	lw	a5,-20(s0)
}
10004e74:	853e                	mv	a0,a5
10004e76:	50b2                	lw	ra,44(sp)
10004e78:	5422                	lw	s0,40(sp)
10004e7a:	6145                	addi	sp,sp,48
10004e7c:	8082                	ret

10004e7e <prvCopyDataFromQueue>:
/*-----------------------------------------------------------*/

static void prvCopyDataFromQueue( Queue_t * const pxQueue,
                                  void * const pvBuffer )
{
10004e7e:	1101                	addi	sp,sp,-32
10004e80:	ce06                	sw	ra,28(sp)
10004e82:	cc22                	sw	s0,24(sp)
10004e84:	1000                	addi	s0,sp,32
10004e86:	fea42623          	sw	a0,-20(s0)
10004e8a:	feb42423          	sw	a1,-24(s0)
    if( pxQueue->uxItemSize != ( UBaseType_t ) 0 )
10004e8e:	fec42783          	lw	a5,-20(s0)
10004e92:	43bc                	lw	a5,64(a5)
10004e94:	c7a9                	beqz	a5,10004ede <.L171>
    {
        pxQueue->u.xQueue.pcReadFrom += pxQueue->uxItemSize;
10004e96:	fec42783          	lw	a5,-20(s0)
10004e9a:	47d8                	lw	a4,12(a5)
10004e9c:	fec42783          	lw	a5,-20(s0)
10004ea0:	43bc                	lw	a5,64(a5)
10004ea2:	973e                	add	a4,a4,a5
10004ea4:	fec42783          	lw	a5,-20(s0)
10004ea8:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom >= pxQueue->u.xQueue.pcTail )
10004eaa:	fec42783          	lw	a5,-20(s0)
10004eae:	47d8                	lw	a4,12(a5)
10004eb0:	fec42783          	lw	a5,-20(s0)
10004eb4:	479c                	lw	a5,8(a5)
10004eb6:	00f76863          	bltu	a4,a5,10004ec6 <.L170>
        {
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead;
10004eba:	fec42783          	lw	a5,-20(s0)
10004ebe:	4398                	lw	a4,0(a5)
10004ec0:	fec42783          	lw	a5,-20(s0)
10004ec4:	c7d8                	sw	a4,12(a5)

10004ec6 <.L170>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        ( void ) memcpy( ( void * ) pvBuffer, ( void * ) pxQueue->u.xQueue.pcReadFrom, ( size_t ) pxQueue->uxItemSize );
10004ec6:	fec42783          	lw	a5,-20(s0)
10004eca:	47d8                	lw	a4,12(a5)
10004ecc:	fec42783          	lw	a5,-20(s0)
10004ed0:	43bc                	lw	a5,64(a5)
10004ed2:	863e                	mv	a2,a5
10004ed4:	85ba                	mv	a1,a4
10004ed6:	fe842503          	lw	a0,-24(s0)
10004eda:	093040ef          	jal	1000976c <memcpy>

10004ede <.L171>:
    }
}
10004ede:	0001                	nop
10004ee0:	40f2                	lw	ra,28(sp)
10004ee2:	4462                	lw	s0,24(sp)
10004ee4:	6105                	addi	sp,sp,32
10004ee6:	8082                	ret

10004ee8 <prvUnlockQueue>:
/*-----------------------------------------------------------*/

static void prvUnlockQueue( Queue_t * const pxQueue )
{
10004ee8:	7179                	addi	sp,sp,-48
10004eea:	d606                	sw	ra,44(sp)
10004eec:	d422                	sw	s0,40(sp)
10004eee:	1800                	addi	s0,sp,48
10004ef0:	fca42e23          	sw	a0,-36(s0)

    /* The lock counts contains the number of extra data items placed or
     * removed from the queue while the queue was locked.  When a queue is
     * locked items can be added or removed, but the event lists cannot be
     * updated. */
    taskENTER_CRITICAL();
10004ef4:	30047073          	csrci	mstatus,8
10004ef8:	1000d7b7          	lui	a5,0x1000d
10004efc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004f00:	00178713          	addi	a4,a5,1
10004f04:	1000d7b7          	lui	a5,0x1000d
10004f08:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>

10004f0c <.LBB14>:
    {
        int8_t cTxLock = pxQueue->cTxLock;
10004f0c:	fdc42783          	lw	a5,-36(s0)
10004f10:	0457c783          	lbu	a5,69(a5)
10004f14:	fef407a3          	sb	a5,-17(s0)

        /* See if data was added to the queue while it was locked. */
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004f18:	a03d                	j	10004f46 <.L173>

10004f1a <.L177>:
            }
            #else /* configUSE_QUEUE_SETS */
            {
                /* Tasks that are removed from the event list will get added to
                 * the pending ready list as the scheduler is still suspended. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
10004f1a:	fdc42783          	lw	a5,-36(s0)
10004f1e:	53dc                	lw	a5,36(a5)
10004f20:	cb85                	beqz	a5,10004f50 <.L185>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
10004f22:	fdc42783          	lw	a5,-36(s0)
10004f26:	02478793          	addi	a5,a5,36
10004f2a:	853e                	mv	a0,a5
10004f2c:	a14fe0ef          	jal	10003140 <xTaskRemoveFromEventList>
10004f30:	87aa                	mv	a5,a0
10004f32:	c399                	beqz	a5,10004f38 <.L175>
                    {
                        /* The task waiting has a higher priority so record that
                         * a context switch is required. */
                        vTaskMissedYield();
10004f34:	d8efe0ef          	jal	100034c2 <vTaskMissedYield>

10004f38 <.L175>:
                    break;
                }
            }
            #endif /* configUSE_QUEUE_SETS */

            --cTxLock;
10004f38:	fef44783          	lbu	a5,-17(s0)
10004f3c:	17fd                	addi	a5,a5,-1
10004f3e:	0ff7f793          	zext.b	a5,a5
10004f42:	fef407a3          	sb	a5,-17(s0)

10004f46 <.L173>:
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004f46:	fef40783          	lb	a5,-17(s0)
10004f4a:	fcf048e3          	bgtz	a5,10004f1a <.L177>
10004f4e:	a011                	j	10004f52 <.L176>

10004f50 <.L185>:
                    break;
10004f50:	0001                	nop

10004f52 <.L176>:
        }

        pxQueue->cTxLock = queueUNLOCKED;
10004f52:	fdc42783          	lw	a5,-36(s0)
10004f56:	577d                	li	a4,-1
10004f58:	04e782a3          	sb	a4,69(a5)

10004f5c <.LBE14>:
    }
    taskEXIT_CRITICAL();
10004f5c:	1000d7b7          	lui	a5,0x1000d
10004f60:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004f64:	fff78713          	addi	a4,a5,-1
10004f68:	1000d7b7          	lui	a5,0x1000d
10004f6c:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004f70:	1000d7b7          	lui	a5,0x1000d
10004f74:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004f78:	e399                	bnez	a5,10004f7e <.L178>
10004f7a:	30046073          	csrsi	mstatus,8

10004f7e <.L178>:

    /* Do the same for the Rx lock. */
    taskENTER_CRITICAL();
10004f7e:	30047073          	csrci	mstatus,8
10004f82:	1000d7b7          	lui	a5,0x1000d
10004f86:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004f8a:	00178713          	addi	a4,a5,1
10004f8e:	1000d7b7          	lui	a5,0x1000d
10004f92:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>

10004f96 <.LBB15>:
    {
        int8_t cRxLock = pxQueue->cRxLock;
10004f96:	fdc42783          	lw	a5,-36(s0)
10004f9a:	0447c783          	lbu	a5,68(a5)
10004f9e:	fef40723          	sb	a5,-18(s0)

        while( cRxLock > queueLOCKED_UNMODIFIED )
10004fa2:	a035                	j	10004fce <.L179>

10004fa4 <.L183>:
        {
            if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004fa4:	fdc42783          	lw	a5,-36(s0)
10004fa8:	4b9c                	lw	a5,16(a5)
10004faa:	c79d                	beqz	a5,10004fd8 <.L186>
            {
                if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004fac:	fdc42783          	lw	a5,-36(s0)
10004fb0:	07c1                	addi	a5,a5,16
10004fb2:	853e                	mv	a0,a5
10004fb4:	98cfe0ef          	jal	10003140 <xTaskRemoveFromEventList>
10004fb8:	87aa                	mv	a5,a0
10004fba:	c399                	beqz	a5,10004fc0 <.L181>
                {
                    vTaskMissedYield();
10004fbc:	d06fe0ef          	jal	100034c2 <vTaskMissedYield>

10004fc0 <.L181>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                --cRxLock;
10004fc0:	fee44783          	lbu	a5,-18(s0)
10004fc4:	17fd                	addi	a5,a5,-1
10004fc6:	0ff7f793          	zext.b	a5,a5
10004fca:	fef40723          	sb	a5,-18(s0)

10004fce <.L179>:
        while( cRxLock > queueLOCKED_UNMODIFIED )
10004fce:	fee40783          	lb	a5,-18(s0)
10004fd2:	fcf049e3          	bgtz	a5,10004fa4 <.L183>
10004fd6:	a011                	j	10004fda <.L182>

10004fd8 <.L186>:
            }
            else
            {
                break;
10004fd8:	0001                	nop

10004fda <.L182>:
            }
        }

        pxQueue->cRxLock = queueUNLOCKED;
10004fda:	fdc42783          	lw	a5,-36(s0)
10004fde:	577d                	li	a4,-1
10004fe0:	04e78223          	sb	a4,68(a5)

10004fe4 <.LBE15>:
    }
    taskEXIT_CRITICAL();
10004fe4:	1000d7b7          	lui	a5,0x1000d
10004fe8:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10004fec:	fff78713          	addi	a4,a5,-1
10004ff0:	1000d7b7          	lui	a5,0x1000d
10004ff4:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10004ff8:	1000d7b7          	lui	a5,0x1000d
10004ffc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005000:	e399                	bnez	a5,10005006 <.L187>
10005002:	30046073          	csrsi	mstatus,8

10005006 <.L187>:
}
10005006:	0001                	nop
10005008:	50b2                	lw	ra,44(sp)
1000500a:	5422                	lw	s0,40(sp)
1000500c:	6145                	addi	sp,sp,48
1000500e:	8082                	ret

10005010 <prvIsQueueEmpty>:
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueEmpty( const Queue_t * pxQueue )
{
10005010:	7179                	addi	sp,sp,-48
10005012:	d606                	sw	ra,44(sp)
10005014:	d422                	sw	s0,40(sp)
10005016:	1800                	addi	s0,sp,48
10005018:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
1000501c:	30047073          	csrci	mstatus,8
10005020:	1000d7b7          	lui	a5,0x1000d
10005024:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005028:	00178713          	addi	a4,a5,1
1000502c:	1000d7b7          	lui	a5,0x1000d
10005030:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0 )
10005034:	fdc42783          	lw	a5,-36(s0)
10005038:	5f9c                	lw	a5,56(a5)
1000503a:	e789                	bnez	a5,10005044 <.L189>
        {
            xReturn = pdTRUE;
1000503c:	4785                	li	a5,1
1000503e:	fef42623          	sw	a5,-20(s0)
10005042:	a019                	j	10005048 <.L190>

10005044 <.L189>:
        }
        else
        {
            xReturn = pdFALSE;
10005044:	fe042623          	sw	zero,-20(s0)

10005048 <.L190>:
        }
    }
    taskEXIT_CRITICAL();
10005048:	1000d7b7          	lui	a5,0x1000d
1000504c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005050:	fff78713          	addi	a4,a5,-1
10005054:	1000d7b7          	lui	a5,0x1000d
10005058:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
1000505c:	1000d7b7          	lui	a5,0x1000d
10005060:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005064:	e399                	bnez	a5,1000506a <.L191>
10005066:	30046073          	csrsi	mstatus,8

1000506a <.L191>:

    return xReturn;
1000506a:	fec42783          	lw	a5,-20(s0)
}
1000506e:	853e                	mv	a0,a5
10005070:	50b2                	lw	ra,44(sp)
10005072:	5422                	lw	s0,40(sp)
10005074:	6145                	addi	sp,sp,48
10005076:	8082                	ret

10005078 <prvIsQueueFull>:
    return xReturn;
}
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueFull( const Queue_t * pxQueue )
{
10005078:	7179                	addi	sp,sp,-48
1000507a:	d606                	sw	ra,44(sp)
1000507c:	d422                	sw	s0,40(sp)
1000507e:	1800                	addi	s0,sp,48
10005080:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
10005084:	30047073          	csrci	mstatus,8
10005088:	1000d7b7          	lui	a5,0x1000d
1000508c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005090:	00178713          	addi	a4,a5,1
10005094:	1000d7b7          	lui	a5,0x1000d
10005098:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == pxQueue->uxLength )
1000509c:	fdc42783          	lw	a5,-36(s0)
100050a0:	5f98                	lw	a4,56(a5)
100050a2:	fdc42783          	lw	a5,-36(s0)
100050a6:	5fdc                	lw	a5,60(a5)
100050a8:	00f71663          	bne	a4,a5,100050b4 <.L198>
        {
            xReturn = pdTRUE;
100050ac:	4785                	li	a5,1
100050ae:	fef42623          	sw	a5,-20(s0)
100050b2:	a019                	j	100050b8 <.L199>

100050b4 <.L198>:
        }
        else
        {
            xReturn = pdFALSE;
100050b4:	fe042623          	sw	zero,-20(s0)

100050b8 <.L199>:
        }
    }
    taskEXIT_CRITICAL();
100050b8:	1000d7b7          	lui	a5,0x1000d
100050bc:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100050c0:	fff78713          	addi	a4,a5,-1
100050c4:	1000d7b7          	lui	a5,0x1000d
100050c8:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
100050cc:	1000d7b7          	lui	a5,0x1000d
100050d0:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100050d4:	e399                	bnez	a5,100050da <.L200>
100050d6:	30046073          	csrsi	mstatus,8

100050da <.L200>:

    return xReturn;
100050da:	fec42783          	lw	a5,-20(s0)
}
100050de:	853e                	mv	a0,a5
100050e0:	50b2                	lw	ra,44(sp)
100050e2:	5422                	lw	s0,40(sp)
100050e4:	6145                	addi	sp,sp,48
100050e6:	8082                	ret

100050e8 <vQueueAddToRegistry>:

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueAddToRegistry( QueueHandle_t xQueue,
                              const char * pcQueueName )
    {
100050e8:	7179                	addi	sp,sp,-48
100050ea:	d606                	sw	ra,44(sp)
100050ec:	d422                	sw	s0,40(sp)
100050ee:	1800                	addi	s0,sp,48
100050f0:	fca42e23          	sw	a0,-36(s0)
100050f4:	fcb42c23          	sw	a1,-40(s0)
        UBaseType_t ux;
        QueueRegistryItem_t * pxEntryToWrite = NULL;
100050f8:	fe042423          	sw	zero,-24(s0)

        traceENTER_vQueueAddToRegistry( xQueue, pcQueueName );

        configASSERT( xQueue );

        if( pcQueueName != NULL )
100050fc:	fd842783          	lw	a5,-40(s0)
10005100:	cfbd                	beqz	a5,1000517e <.L207>
        {
            /* See if there is an empty space in the registry.  A NULL name denotes
             * a free slot. */
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10005102:	fe042623          	sw	zero,-20(s0)
10005106:	a0bd                	j	10005174 <.L208>

10005108 <.L211>:
            {
                /* Replace an existing entry if the queue is already in the registry. */
                if( xQueue == xQueueRegistry[ ux ].xHandle )
10005108:	1001d7b7          	lui	a5,0x1001d
1000510c:	dbc78713          	addi	a4,a5,-580 # 1001cdbc <xQueueRegistry>
10005110:	fec42783          	lw	a5,-20(s0)
10005114:	078e                	slli	a5,a5,0x3
10005116:	97ba                	add	a5,a5,a4
10005118:	43dc                	lw	a5,4(a5)
1000511a:	fdc42703          	lw	a4,-36(s0)
1000511e:	00f71e63          	bne	a4,a5,1000513a <.L209>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10005122:	fec42783          	lw	a5,-20(s0)
10005126:	00379713          	slli	a4,a5,0x3
1000512a:	1001d7b7          	lui	a5,0x1001d
1000512e:	dbc78793          	addi	a5,a5,-580 # 1001cdbc <xQueueRegistry>
10005132:	97ba                	add	a5,a5,a4
10005134:	fef42423          	sw	a5,-24(s0)
                    break;
10005138:	a099                	j	1000517e <.L207>

1000513a <.L209>:
                }
                /* Otherwise, store in the next empty location */
                else if( ( pxEntryToWrite == NULL ) && ( xQueueRegistry[ ux ].pcQueueName == NULL ) )
1000513a:	fe842783          	lw	a5,-24(s0)
1000513e:	e795                	bnez	a5,1000516a <.L210>
10005140:	1001d7b7          	lui	a5,0x1001d
10005144:	dbc78713          	addi	a4,a5,-580 # 1001cdbc <xQueueRegistry>
10005148:	fec42783          	lw	a5,-20(s0)
1000514c:	078e                	slli	a5,a5,0x3
1000514e:	97ba                	add	a5,a5,a4
10005150:	439c                	lw	a5,0(a5)
10005152:	ef81                	bnez	a5,1000516a <.L210>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10005154:	fec42783          	lw	a5,-20(s0)
10005158:	00379713          	slli	a4,a5,0x3
1000515c:	1001d7b7          	lui	a5,0x1001d
10005160:	dbc78793          	addi	a5,a5,-580 # 1001cdbc <xQueueRegistry>
10005164:	97ba                	add	a5,a5,a4
10005166:	fef42423          	sw	a5,-24(s0)

1000516a <.L210>:
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
1000516a:	fec42783          	lw	a5,-20(s0)
1000516e:	0785                	addi	a5,a5,1
10005170:	fef42623          	sw	a5,-20(s0)

10005174 <.L208>:
10005174:	fec42703          	lw	a4,-20(s0)
10005178:	479d                	li	a5,7
1000517a:	f8e7f7e3          	bgeu	a5,a4,10005108 <.L211>

1000517e <.L207>:
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }

        if( pxEntryToWrite != NULL )
1000517e:	fe842783          	lw	a5,-24(s0)
10005182:	cb99                	beqz	a5,10005198 <.L213>
        {
            /* Store the information on this queue. */
            pxEntryToWrite->pcQueueName = pcQueueName;
10005184:	fe842783          	lw	a5,-24(s0)
10005188:	fd842703          	lw	a4,-40(s0)
1000518c:	c398                	sw	a4,0(a5)
            pxEntryToWrite->xHandle = xQueue;
1000518e:	fe842783          	lw	a5,-24(s0)
10005192:	fdc42703          	lw	a4,-36(s0)
10005196:	c3d8                	sw	a4,4(a5)

10005198 <.L213>:

            traceQUEUE_REGISTRY_ADD( xQueue, pcQueueName );
        }

        traceRETURN_vQueueAddToRegistry();
    }
10005198:	0001                	nop
1000519a:	50b2                	lw	ra,44(sp)
1000519c:	5422                	lw	s0,40(sp)
1000519e:	6145                	addi	sp,sp,48
100051a0:	8082                	ret

100051a2 <vQueueUnregisterQueue>:
/*-----------------------------------------------------------*/

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueUnregisterQueue( QueueHandle_t xQueue )
    {
100051a2:	7179                	addi	sp,sp,-48
100051a4:	d606                	sw	ra,44(sp)
100051a6:	d422                	sw	s0,40(sp)
100051a8:	1800                	addi	s0,sp,48
100051aa:	fca42e23          	sw	a0,-36(s0)

        configASSERT( xQueue );

        /* See if the handle of the queue being unregistered in actually in the
         * registry. */
        for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
100051ae:	fe042623          	sw	zero,-20(s0)
100051b2:	a881                	j	10005202 <.L221>

100051b4 <.L224>:
        {
            if( xQueueRegistry[ ux ].xHandle == xQueue )
100051b4:	1001d7b7          	lui	a5,0x1001d
100051b8:	dbc78713          	addi	a4,a5,-580 # 1001cdbc <xQueueRegistry>
100051bc:	fec42783          	lw	a5,-20(s0)
100051c0:	078e                	slli	a5,a5,0x3
100051c2:	97ba                	add	a5,a5,a4
100051c4:	43dc                	lw	a5,4(a5)
100051c6:	fdc42703          	lw	a4,-36(s0)
100051ca:	02f71763          	bne	a4,a5,100051f8 <.L222>
            {
                /* Set the name to NULL to show that this slot if free again. */
                xQueueRegistry[ ux ].pcQueueName = NULL;
100051ce:	1001d7b7          	lui	a5,0x1001d
100051d2:	dbc78713          	addi	a4,a5,-580 # 1001cdbc <xQueueRegistry>
100051d6:	fec42783          	lw	a5,-20(s0)
100051da:	078e                	slli	a5,a5,0x3
100051dc:	97ba                	add	a5,a5,a4
100051de:	0007a023          	sw	zero,0(a5)

                /* Set the handle to NULL to ensure the same queue handle cannot
                 * appear in the registry twice if it is added, removed, then
                 * added again. */
                xQueueRegistry[ ux ].xHandle = ( QueueHandle_t ) 0;
100051e2:	1001d7b7          	lui	a5,0x1001d
100051e6:	dbc78713          	addi	a4,a5,-580 # 1001cdbc <xQueueRegistry>
100051ea:	fec42783          	lw	a5,-20(s0)
100051ee:	078e                	slli	a5,a5,0x3
100051f0:	97ba                	add	a5,a5,a4
100051f2:	0007a223          	sw	zero,4(a5)
                break;
100051f6:	a821                	j	1000520e <.L223>

100051f8 <.L222>:
        for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
100051f8:	fec42783          	lw	a5,-20(s0)
100051fc:	0785                	addi	a5,a5,1
100051fe:	fef42623          	sw	a5,-20(s0)

10005202 <.L221>:
10005202:	fec42703          	lw	a4,-20(s0)
10005206:	479d                	li	a5,7
10005208:	fae7f6e3          	bgeu	a5,a4,100051b4 <.L224>
                mtCOVERAGE_TEST_MARKER();
            }
        }

        traceRETURN_vQueueUnregisterQueue();
    }
1000520c:	0001                	nop

1000520e <.L223>:
1000520e:	0001                	nop
10005210:	50b2                	lw	ra,44(sp)
10005212:	5422                	lw	s0,40(sp)
10005214:	6145                	addi	sp,sp,48
10005216:	8082                	ret

10005218 <vQueueWaitForMessageRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vQueueWaitForMessageRestricted( QueueHandle_t xQueue,
                                         TickType_t xTicksToWait,
                                         const BaseType_t xWaitIndefinitely )
    {
10005218:	7179                	addi	sp,sp,-48
1000521a:	d606                	sw	ra,44(sp)
1000521c:	d422                	sw	s0,40(sp)
1000521e:	1800                	addi	s0,sp,48
10005220:	fca42e23          	sw	a0,-36(s0)
10005224:	fcb42c23          	sw	a1,-40(s0)
10005228:	fcc42a23          	sw	a2,-44(s0)
        Queue_t * const pxQueue = xQueue;
1000522c:	fdc42783          	lw	a5,-36(s0)
10005230:	fef42623          	sw	a5,-20(s0)
         *  will not actually cause the task to block, just place it on a blocked
         *  list.  It will not block until the scheduler is unlocked - at which
         *  time a yield will be performed.  If an item is added to the queue while
         *  the queue is locked, and the calling task blocks on the queue, then the
         *  calling task will be immediately unblocked when the queue is unlocked. */
        prvLockQueue( pxQueue );
10005234:	30047073          	csrci	mstatus,8
10005238:	1000d7b7          	lui	a5,0x1000d
1000523c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
10005240:	00178713          	addi	a4,a5,1
10005244:	1000d7b7          	lui	a5,0x1000d
10005248:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
1000524c:	fec42783          	lw	a5,-20(s0)
10005250:	0447c783          	lbu	a5,68(a5)
10005254:	01879713          	slli	a4,a5,0x18
10005258:	8761                	srai	a4,a4,0x18
1000525a:	57fd                	li	a5,-1
1000525c:	00f71663          	bne	a4,a5,10005268 <.L226>
10005260:	fec42783          	lw	a5,-20(s0)
10005264:	04078223          	sb	zero,68(a5)

10005268 <.L226>:
10005268:	fec42783          	lw	a5,-20(s0)
1000526c:	0457c783          	lbu	a5,69(a5)
10005270:	01879713          	slli	a4,a5,0x18
10005274:	8761                	srai	a4,a4,0x18
10005276:	57fd                	li	a5,-1
10005278:	00f71663          	bne	a4,a5,10005284 <.L227>
1000527c:	fec42783          	lw	a5,-20(s0)
10005280:	040782a3          	sb	zero,69(a5)

10005284 <.L227>:
10005284:	1000d7b7          	lui	a5,0x1000d
10005288:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
1000528c:	fff78713          	addi	a4,a5,-1
10005290:	1000d7b7          	lui	a5,0x1000d
10005294:	02e7a223          	sw	a4,36(a5) # 1000d024 <xCriticalNesting>
10005298:	1000d7b7          	lui	a5,0x1000d
1000529c:	0247a783          	lw	a5,36(a5) # 1000d024 <xCriticalNesting>
100052a0:	e399                	bnez	a5,100052a6 <.L228>
100052a2:	30046073          	csrsi	mstatus,8

100052a6 <.L228>:

        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0U )
100052a6:	fec42783          	lw	a5,-20(s0)
100052aa:	5f9c                	lw	a5,56(a5)
100052ac:	ef81                	bnez	a5,100052c4 <.L229>
        {
            /* There is nothing in the queue, block for the specified period. */
            vTaskPlaceOnEventListRestricted( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait, xWaitIndefinitely );
100052ae:	fec42783          	lw	a5,-20(s0)
100052b2:	02478793          	addi	a5,a5,36
100052b6:	fd442603          	lw	a2,-44(s0)
100052ba:	fd842583          	lw	a1,-40(s0)
100052be:	853e                	mv	a0,a5
100052c0:	de3fd0ef          	jal	100030a2 <vTaskPlaceOnEventListRestricted>

100052c4 <.L229>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        prvUnlockQueue( pxQueue );
100052c4:	fec42503          	lw	a0,-20(s0)
100052c8:	3105                	jal	10004ee8 <prvUnlockQueue>

        traceRETURN_vQueueWaitForMessageRestricted();
    }
100052ca:	0001                	nop
100052cc:	50b2                	lw	ra,44(sp)
100052ce:	5422                	lw	s0,40(sp)
100052d0:	6145                	addi	sp,sp,48
100052d2:	8082                	ret

100052d4 <vPortSetupTimerInterrupt>:
/*-----------------------------------------------------------*/

#if ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 )

    void vPortSetupTimerInterrupt( void )
    {
100052d4:	7139                	addi	sp,sp,-64
100052d6:	de06                	sw	ra,60(sp)
100052d8:	dc22                	sw	s0,56(sp)
100052da:	da4a                	sw	s2,52(sp)
100052dc:	d84e                	sw	s3,48(sp)
100052de:	d652                	sw	s4,44(sp)
100052e0:	d456                	sw	s5,40(sp)
100052e2:	0080                	addi	s0,sp,64
        uint32_t ulCurrentTimeHigh, ulCurrentTimeLow;
        volatile uint32_t * const pulTimeHigh = ( volatile uint32_t * const ) ( ( configMTIME_BASE_ADDRESS ) + 4UL ); /* 8-byte type so high 32-bit word is 4 bytes up. */
100052e4:	800017b7          	lui	a5,0x80001
100052e8:	0791                	addi	a5,a5,4 # 80001004 <__sstack+0x6ffc1004>
100052ea:	fcf42e23          	sw	a5,-36(s0)
        volatile uint32_t * const pulTimeLow = ( volatile uint32_t * const ) ( configMTIME_BASE_ADDRESS );
100052ee:	800017b7          	lui	a5,0x80001
100052f2:	fcf42c23          	sw	a5,-40(s0)
        volatile uint32_t ulHartId;

        __asm volatile ( "csrr %0, mhartid" : "=r" ( ulHartId ) );
100052f6:	f14027f3          	csrr	a5,mhartid
100052fa:	fcf42623          	sw	a5,-52(s0)

        pullMachineTimerCompareRegister = ( volatile uint64_t * ) ( ullMachineTimerCompareRegisterBase + ( ulHartId * sizeof( uint64_t ) ) );
100052fe:	fcc42783          	lw	a5,-52(s0)
10005302:	078e                	slli	a5,a5,0x3
10005304:	883e                	mv	a6,a5
10005306:	4881                	li	a7,0
10005308:	80001f37          	lui	t5,0x80001
1000530c:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ffc1008>
1000530e:	4f81                	li	t6,0
10005310:	01e80733          	add	a4,a6,t5
10005314:	82ba                	mv	t0,a4
10005316:	0102b2b3          	sltu	t0,t0,a6
1000531a:	01f887b3          	add	a5,a7,t6
1000531e:	00f28833          	add	a6,t0,a5
10005322:	87c2                	mv	a5,a6
10005324:	87ba                	mv	a5,a4
10005326:	873e                	mv	a4,a5
10005328:	1001f7b7          	lui	a5,0x1001f
1000532c:	e0e7a423          	sw	a4,-504(a5) # 1001ee08 <pullMachineTimerCompareRegister>

10005330 <.L2>:

        do
        {
            ulCurrentTimeHigh = *pulTimeHigh;
10005330:	fdc42783          	lw	a5,-36(s0)
10005334:	439c                	lw	a5,0(a5)
10005336:	fcf42a23          	sw	a5,-44(s0)
            ulCurrentTimeLow = *pulTimeLow;
1000533a:	fd842783          	lw	a5,-40(s0)
1000533e:	439c                	lw	a5,0(a5)
10005340:	fcf42823          	sw	a5,-48(s0)
        } while( ulCurrentTimeHigh != *pulTimeHigh );
10005344:	fdc42783          	lw	a5,-36(s0)
10005348:	439c                	lw	a5,0(a5)
1000534a:	fd442703          	lw	a4,-44(s0)
1000534e:	fef711e3          	bne	a4,a5,10005330 <.L2>

        ullNextTime = ( uint64_t ) ulCurrentTimeHigh;
10005352:	fd442783          	lw	a5,-44(s0)
10005356:	8a3e                	mv	s4,a5
10005358:	4a81                	li	s5,0
1000535a:	1001f7b7          	lui	a5,0x1001f
1000535e:	e147a023          	sw	s4,-512(a5) # 1001ee00 <ullNextTime>
10005362:	e157a223          	sw	s5,-508(a5)
        ullNextTime <<= 32ULL; /* High 4-byte word is 32-bits up. */
10005366:	1001f7b7          	lui	a5,0x1001f
1000536a:	e007a703          	lw	a4,-512(a5) # 1001ee00 <ullNextTime>
1000536e:	e047a783          	lw	a5,-508(a5)
10005372:	00071993          	slli	s3,a4,0x0
10005376:	4901                	li	s2,0
10005378:	1001f7b7          	lui	a5,0x1001f
1000537c:	e127a023          	sw	s2,-512(a5) # 1001ee00 <ullNextTime>
10005380:	e137a223          	sw	s3,-508(a5)
        ullNextTime |= ( uint64_t ) ulCurrentTimeLow;
10005384:	fd042783          	lw	a5,-48(s0)
10005388:	833e                	mv	t1,a5
1000538a:	4381                	li	t2,0
1000538c:	1001f7b7          	lui	a5,0x1001f
10005390:	e007a703          	lw	a4,-512(a5) # 1001ee00 <ullNextTime>
10005394:	e047a783          	lw	a5,-508(a5)
10005398:	00e36e33          	or	t3,t1,a4
1000539c:	00f3eeb3          	or	t4,t2,a5
100053a0:	1001f7b7          	lui	a5,0x1001f
100053a4:	e1c7a023          	sw	t3,-512(a5) # 1001ee00 <ullNextTime>
100053a8:	e1d7a223          	sw	t4,-508(a5)
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
100053ac:	6789                	lui	a5,0x2
100053ae:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x7>
100053b2:	853e                	mv	a0,a5
100053b4:	4581                	li	a1,0
100053b6:	1001f7b7          	lui	a5,0x1001f
100053ba:	e007a803          	lw	a6,-512(a5) # 1001ee00 <ullNextTime>
100053be:	e047a883          	lw	a7,-508(a5)
100053c2:	01050733          	add	a4,a0,a6
100053c6:	833a                	mv	t1,a4
100053c8:	00a33333          	sltu	t1,t1,a0
100053cc:	011587b3          	add	a5,a1,a7
100053d0:	00f305b3          	add	a1,t1,a5
100053d4:	87ae                	mv	a5,a1
100053d6:	1001f5b7          	lui	a1,0x1001f
100053da:	e0e5a023          	sw	a4,-512(a1) # 1001ee00 <ullNextTime>
100053de:	e0f5a223          	sw	a5,-508(a1)
        *pullMachineTimerCompareRegister = ullNextTime;
100053e2:	1001f7b7          	lui	a5,0x1001f
100053e6:	e087a583          	lw	a1,-504(a5) # 1001ee08 <pullMachineTimerCompareRegister>
100053ea:	1001f7b7          	lui	a5,0x1001f
100053ee:	e007a703          	lw	a4,-512(a5) # 1001ee00 <ullNextTime>
100053f2:	e047a783          	lw	a5,-508(a5)
100053f6:	c198                	sw	a4,0(a1)
100053f8:	c1dc                	sw	a5,4(a1)

        /* Prepare the time to use after the next tick interrupt. */
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
100053fa:	6789                	lui	a5,0x2
100053fc:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x7>
10005400:	863e                	mv	a2,a5
10005402:	4681                	li	a3,0
10005404:	1001f7b7          	lui	a5,0x1001f
10005408:	e007a503          	lw	a0,-512(a5) # 1001ee00 <ullNextTime>
1000540c:	e047a583          	lw	a1,-508(a5)
10005410:	00a60733          	add	a4,a2,a0
10005414:	883a                	mv	a6,a4
10005416:	00c83833          	sltu	a6,a6,a2
1000541a:	00b687b3          	add	a5,a3,a1
1000541e:	00f806b3          	add	a3,a6,a5
10005422:	87b6                	mv	a5,a3
10005424:	1001f6b7          	lui	a3,0x1001f
10005428:	e0e6a023          	sw	a4,-512(a3) # 1001ee00 <ullNextTime>
1000542c:	e0f6a223          	sw	a5,-508(a3)
    }
10005430:	0001                	nop
10005432:	50f2                	lw	ra,60(sp)
10005434:	5462                	lw	s0,56(sp)
10005436:	5952                	lw	s2,52(sp)
10005438:	59c2                	lw	s3,48(sp)
1000543a:	5a32                	lw	s4,44(sp)
1000543c:	5aa2                	lw	s5,40(sp)
1000543e:	6121                	addi	sp,sp,64
10005440:	8082                	ret

10005442 <xPortStartScheduler>:

#endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIME_BASE_ADDRESS != 0 ) */
/*-----------------------------------------------------------*/

BaseType_t xPortStartScheduler( void )
{
10005442:	1141                	addi	sp,sp,-16
10005444:	c606                	sw	ra,12(sp)
10005446:	c422                	sw	s0,8(sp)
10005448:	0800                	addi	s0,sp,16
    #endif /* configASSERT_DEFINED */

    /* If there is a CLINT then it is ok to use the default implementation
     * in this file, otherwise vPortSetupTimerInterrupt() must be implemented to
     * configure whichever clock is to be used to generate the tick interrupt. */
    vPortSetupTimerInterrupt();
1000544a:	3569                	jal	100052d4 <vPortSetupTimerInterrupt>
    #if ( ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) )
    {
        /* Enable mtime and external interrupts.  1<<7 for timer interrupt,
         * 1<<11 for external interrupt.  _RB_ What happens here when mtime is
         * not present as with pulpino? */
        __asm volatile ( "csrs mie, %0" ::"r" ( 0x880 ) );
1000544c:	6785                	lui	a5,0x1
1000544e:	88078793          	addi	a5,a5,-1920 # 880 <.LLRL0+0x21e>
10005452:	3047a073          	csrs	mie,a5
    }
    #endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) */

    xPortStartFirstTask();
10005456:	a77fc0ef          	jal	10001ecc <xPortStartFirstTask>

    /* Should not get here as after calling xPortStartFirstTask() only tasks
     * should be executing. */
    return pdFAIL;
1000545a:	4781                	li	a5,0
}
1000545c:	853e                	mv	a0,a5
1000545e:	40b2                	lw	ra,12(sp)
10005460:	4422                	lw	s0,8(sp)
10005462:	0141                	addi	sp,sp,16
10005464:	8082                	ret

10005466 <freertos_rs_vTaskStartScheduler>:
// Just for testing
void freertos_rs_invoke_configASSERT() {
	configASSERT(0);
}

void freertos_rs_vTaskStartScheduler() {
10005466:	1141                	addi	sp,sp,-16
10005468:	c606                	sw	ra,12(sp)
1000546a:	c422                	sw	s0,8(sp)
1000546c:	0800                	addi	s0,sp,16
	vTaskStartScheduler();
1000546e:	c82fd0ef          	jal	100028f0 <vTaskStartScheduler>
}
10005472:	0001                	nop
10005474:	40b2                	lw	ra,12(sp)
10005476:	4422                	lw	s0,8(sp)
10005478:	0141                	addi	sp,sp,16
1000547a:	8082                	ret

1000547c <freertos_rs_pvPortMalloc>:

BaseType_t freertos_rt_xTaskGetSchedulerState(void) {
	return xTaskGetSchedulerState();
}

void *freertos_rs_pvPortMalloc(size_t xWantedSize) {
1000547c:	1101                	addi	sp,sp,-32
1000547e:	ce06                	sw	ra,28(sp)
10005480:	cc22                	sw	s0,24(sp)
10005482:	1000                	addi	s0,sp,32
10005484:	fea42623          	sw	a0,-20(s0)
	return pvPortMalloc(xWantedSize);
10005488:	fec42503          	lw	a0,-20(s0)
1000548c:	d1afe0ef          	jal	100039a6 <pvPortMalloc>
10005490:	87aa                	mv	a5,a0
}
10005492:	853e                	mv	a0,a5
10005494:	40f2                	lw	ra,28(sp)
10005496:	4462                	lw	s0,24(sp)
10005498:	6105                	addi	sp,sp,32
1000549a:	8082                	ret

1000549c <freertos_rs_vPortFree>:

void freertos_rs_vPortFree(void *pv) {
1000549c:	1101                	addi	sp,sp,-32
1000549e:	ce06                	sw	ra,28(sp)
100054a0:	cc22                	sw	s0,24(sp)
100054a2:	1000                	addi	s0,sp,32
100054a4:	fea42623          	sw	a0,-20(s0)
	vPortFree(pv);
100054a8:	fec42503          	lw	a0,-20(s0)
100054ac:	ef0fe0ef          	jal	10003b9c <vPortFree>
}
100054b0:	0001                	nop
100054b2:	40f2                	lw	ra,28(sp)
100054b4:	4462                	lw	s0,24(sp)
100054b6:	6105                	addi	sp,sp,32
100054b8:	8082                	ret

100054ba <freertos_rs_vTaskDelay>:
	vTaskDelayUntil(pxPreviousWakeTime, xTimeIncrement);
}
#endif

#if (INCLUDE_vTaskDelay == 1)
void freertos_rs_vTaskDelay(TickType_t xTicksToDelay) {
100054ba:	1101                	addi	sp,sp,-32
100054bc:	ce06                	sw	ra,28(sp)
100054be:	cc22                	sw	s0,24(sp)
100054c0:	1000                	addi	s0,sp,32
100054c2:	fea42623          	sw	a0,-20(s0)
	vTaskDelay(xTicksToDelay);
100054c6:	fec42503          	lw	a0,-20(s0)
100054ca:	b0afd0ef          	jal	100027d4 <vTaskDelay>
}
100054ce:	0001                	nop
100054d0:	40f2                	lw	ra,28(sp)
100054d2:	4462                	lw	s0,24(sp)
100054d4:	6105                	addi	sp,sp,32
100054d6:	8082                	ret

100054d8 <freertos_rs_get_portTICK_PERIOD_MS>:
unsigned long freertos_rs_get_configCPU_CLOCK_HZ() {
  return configCPU_CLOCK_HZ;
}
#endif

TickType_t freertos_rs_get_portTICK_PERIOD_MS() {
100054d8:	1141                	addi	sp,sp,-16
100054da:	c606                	sw	ra,12(sp)
100054dc:	c422                	sw	s0,8(sp)
100054de:	0800                	addi	s0,sp,16
	return portTICK_PERIOD_MS;
100054e0:	06400793          	li	a5,100
}
100054e4:	853e                	mv	a0,a5
100054e6:	40b2                	lw	ra,12(sp)
100054e8:	4422                	lw	s0,8(sp)
100054ea:	0141                	addi	sp,sp,16
100054ec:	8082                	ret

100054ee <freertos_rs_spawn_task>:

	return 1;
}


UBaseType_t freertos_rs_spawn_task(TaskFunction_t entry_point, void* pvParameters, const char * const name, uint8_t name_len, uint16_t stack_size, UBaseType_t priority, TaskHandle_t* task_handle) {
100054ee:	715d                	addi	sp,sp,-80
100054f0:	c686                	sw	ra,76(sp)
100054f2:	c4a2                	sw	s0,72(sp)
100054f4:	0880                	addi	s0,sp,80
100054f6:	fca42623          	sw	a0,-52(s0)
100054fa:	fcb42423          	sw	a1,-56(s0)
100054fe:	fcc42223          	sw	a2,-60(s0)
10005502:	faf42e23          	sw	a5,-68(s0)
10005506:	fb042c23          	sw	a6,-72(s0)
1000550a:	87b6                	mv	a5,a3
1000550c:	fcf401a3          	sb	a5,-61(s0)
10005510:	87ba                	mv	a5,a4
10005512:	fcf41023          	sh	a5,-64(s0)
	char c_name[configMAX_TASK_NAME_LEN] = {0};
10005516:	fc042c23          	sw	zero,-40(s0)
1000551a:	fc042e23          	sw	zero,-36(s0)
1000551e:	fe042023          	sw	zero,-32(s0)
10005522:	fe042223          	sw	zero,-28(s0)

10005526 <.LBB2>:
	for (int i = 0; i < name_len; i++) {
10005526:	fe042623          	sw	zero,-20(s0)
1000552a:	a805                	j	1000555a <.L68>

1000552c <.L71>:
		c_name[i] = name[i];
1000552c:	fec42783          	lw	a5,-20(s0)
10005530:	fc442703          	lw	a4,-60(s0)
10005534:	97ba                	add	a5,a5,a4
10005536:	0007c703          	lbu	a4,0(a5)
1000553a:	fec42783          	lw	a5,-20(s0)
1000553e:	17c1                	addi	a5,a5,-16
10005540:	97a2                	add	a5,a5,s0
10005542:	fee78423          	sb	a4,-24(a5)

		if (i == configMAX_TASK_NAME_LEN - 1) {
10005546:	fec42703          	lw	a4,-20(s0)
1000554a:	47bd                	li	a5,15
1000554c:	00f70e63          	beq	a4,a5,10005568 <.L75>
	for (int i = 0; i < name_len; i++) {
10005550:	fec42783          	lw	a5,-20(s0)
10005554:	0785                	addi	a5,a5,1
10005556:	fef42623          	sw	a5,-20(s0)

1000555a <.L68>:
1000555a:	fc344783          	lbu	a5,-61(s0)
1000555e:	fec42703          	lw	a4,-20(s0)
10005562:	fcf745e3          	blt	a4,a5,1000552c <.L71>
10005566:	a011                	j	1000556a <.L70>

10005568 <.L75>:
			break;
10005568:	0001                	nop

1000556a <.L70>:
		}
	}

	BaseType_t ret = xTaskCreate(entry_point, c_name, stack_size, pvParameters, priority, task_handle);
1000556a:	fc045603          	lhu	a2,-64(s0)
1000556e:	fd840593          	addi	a1,s0,-40
10005572:	fb842783          	lw	a5,-72(s0)
10005576:	fbc42703          	lw	a4,-68(s0)
1000557a:	fc842683          	lw	a3,-56(s0)
1000557e:	fcc42503          	lw	a0,-52(s0)
10005582:	d5ffc0ef          	jal	100022e0 <xTaskCreate>
10005586:	fea42423          	sw	a0,-24(s0)

	if (ret != pdPASS) {
1000558a:	fe842703          	lw	a4,-24(s0)
1000558e:	4785                	li	a5,1
10005590:	00f70463          	beq	a4,a5,10005598 <.L72>
		return 1;
10005594:	4785                	li	a5,1
10005596:	a011                	j	1000559a <.L74>

10005598 <.L72>:
	}

	configASSERT(task_handle);

	return 0;
10005598:	4781                	li	a5,0

1000559a <.L74>:
}
1000559a:	853e                	mv	a0,a5
1000559c:	40b6                	lw	ra,76(sp)
1000559e:	4426                	lw	s0,72(sp)
100055a0:	6161                	addi	sp,sp,80
100055a2:	8082                	ret

100055a4 <freertos_rs_delete_task>:

#if (INCLUDE_vTaskDelete == 1)
void freertos_rs_delete_task(TaskHandle_t task) {
100055a4:	1101                	addi	sp,sp,-32
100055a6:	ce06                	sw	ra,28(sp)
100055a8:	cc22                	sw	s0,24(sp)
100055aa:	1000                	addi	s0,sp,32
100055ac:	fea42623          	sw	a0,-20(s0)
	vTaskDelete(task);
100055b0:	fec42503          	lw	a0,-20(s0)
100055b4:	89cfd0ef          	jal	10002650 <vTaskDelete>
}
100055b8:	0001                	nop
100055ba:	40f2                	lw	ra,28(sp)
100055bc:	4462                	lw	s0,24(sp)
100055be:	6105                	addi	sp,sp,32
100055c0:	8082                	ret

100055c2 <freertos_rs_queue_create>:
	return 0;
#endif
}


QueueHandle_t freertos_rs_queue_create(UBaseType_t queue_length, UBaseType_t item_size) {
100055c2:	1101                	addi	sp,sp,-32
100055c4:	ce06                	sw	ra,28(sp)
100055c6:	cc22                	sw	s0,24(sp)
100055c8:	1000                	addi	s0,sp,32
100055ca:	fea42623          	sw	a0,-20(s0)
100055ce:	feb42423          	sw	a1,-24(s0)
	return xQueueCreate(queue_length, item_size);
100055d2:	4601                	li	a2,0
100055d4:	fe842583          	lw	a1,-24(s0)
100055d8:	fec42503          	lw	a0,-20(s0)
100055dc:	9eaff0ef          	jal	100047c6 <xQueueGenericCreate>
100055e0:	87aa                	mv	a5,a0
}
100055e2:	853e                	mv	a0,a5
100055e4:	40f2                	lw	ra,28(sp)
100055e6:	4462                	lw	s0,24(sp)
100055e8:	6105                	addi	sp,sp,32
100055ea:	8082                	ret

100055ec <freertos_rs_queue_delete>:

void freertos_rs_queue_delete(QueueHandle_t queue) {
100055ec:	1101                	addi	sp,sp,-32
100055ee:	ce06                	sw	ra,28(sp)
100055f0:	cc22                	sw	s0,24(sp)
100055f2:	1000                	addi	s0,sp,32
100055f4:	fea42623          	sw	a0,-20(s0)
	vQueueDelete(queue);
100055f8:	fec42503          	lw	a0,-20(s0)
100055fc:	f2cff0ef          	jal	10004d28 <vQueueDelete>
}
10005600:	0001                	nop
10005602:	40f2                	lw	ra,28(sp)
10005604:	4462                	lw	s0,24(sp)
10005606:	6105                	addi	sp,sp,32
10005608:	8082                	ret

1000560a <freertos_rs_queue_send>:

UBaseType_t freertos_rs_queue_send(QueueHandle_t queue, void* item, TickType_t max_wait) {
1000560a:	1101                	addi	sp,sp,-32
1000560c:	ce06                	sw	ra,28(sp)
1000560e:	cc22                	sw	s0,24(sp)
10005610:	1000                	addi	s0,sp,32
10005612:	fea42623          	sw	a0,-20(s0)
10005616:	feb42423          	sw	a1,-24(s0)
1000561a:	fec42223          	sw	a2,-28(s0)
	if (xQueueSend(queue, item, max_wait ) != pdTRUE)
1000561e:	4681                	li	a3,0
10005620:	fe442603          	lw	a2,-28(s0)
10005624:	fe842583          	lw	a1,-24(s0)
10005628:	fec42503          	lw	a0,-20(s0)
1000562c:	ab2ff0ef          	jal	100048de <xQueueGenericSend>
10005630:	872a                	mv	a4,a0
10005632:	4785                	li	a5,1
10005634:	00f70463          	beq	a4,a5,1000563c <.L84>
	{
		return 1;
10005638:	4785                	li	a5,1
1000563a:	a011                	j	1000563e <.L85>

1000563c <.L84>:
	}

	return 0;
1000563c:	4781                	li	a5,0

1000563e <.L85>:
}
1000563e:	853e                	mv	a0,a5
10005640:	40f2                	lw	ra,28(sp)
10005642:	4462                	lw	s0,24(sp)
10005644:	6105                	addi	sp,sp,32
10005646:	8082                	ret

10005648 <freertos_rs_queue_receive>:
		return 0;
	}
	return 1;
}

UBaseType_t freertos_rs_queue_receive(QueueHandle_t queue, void* item, TickType_t max_wait) {
10005648:	1101                	addi	sp,sp,-32
1000564a:	ce06                	sw	ra,28(sp)
1000564c:	cc22                	sw	s0,24(sp)
1000564e:	1000                	addi	s0,sp,32
10005650:	fea42623          	sw	a0,-20(s0)
10005654:	feb42423          	sw	a1,-24(s0)
10005658:	fec42223          	sw	a2,-28(s0)
	if ( xQueueReceive( queue, item, max_wait ) != pdTRUE )
1000565c:	fe442603          	lw	a2,-28(s0)
10005660:	fe842583          	lw	a1,-24(s0)
10005664:	fec42503          	lw	a0,-20(s0)
10005668:	c70ff0ef          	jal	10004ad8 <xQueueReceive>
1000566c:	872a                	mv	a4,a0
1000566e:	4785                	li	a5,1
10005670:	00f70463          	beq	a4,a5,10005678 <.L90>
	{
		return 1;
10005674:	4785                	li	a5,1
10005676:	a011                	j	1000567a <.L91>

10005678 <.L90>:
	}

	return 0;
10005678:	4781                	li	a5,0

1000567a <.L91>:
}
1000567a:	853e                	mv	a0,a5
1000567c:	40f2                	lw	ra,28(sp)
1000567e:	4462                	lw	s0,24(sp)
10005680:	6105                	addi	sp,sp,32
10005682:	8082                	ret

10005684 <freertos_rs_queue_messages_waiting>:

UBaseType_t freertos_rs_queue_messages_waiting(QueueHandle_t queue) {
10005684:	1101                	addi	sp,sp,-32
10005686:	ce06                	sw	ra,28(sp)
10005688:	cc22                	sw	s0,24(sp)
1000568a:	1000                	addi	s0,sp,32
1000568c:	fea42623          	sw	a0,-20(s0)
	return uxQueueMessagesWaiting( queue );
10005690:	fec42503          	lw	a0,-20(s0)
10005694:	e36ff0ef          	jal	10004cca <uxQueueMessagesWaiting>
10005698:	87aa                	mv	a5,a0
}
1000569a:	853e                	mv	a0,a5
1000569c:	40f2                	lw	ra,28(sp)
1000569e:	4462                	lw	s0,24(sp)
100056a0:	6105                	addi	sp,sp,32
100056a2:	8082                	ret

100056a4 <freertos_rs_max_wait>:

void freertos_rs_isr_yield(BaseType_t xHigherPriorityTaskWoken) {
	portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

TickType_t freertos_rs_max_wait() {
100056a4:	1141                	addi	sp,sp,-16
100056a6:	c606                	sw	ra,12(sp)
100056a8:	c422                	sw	s0,8(sp)
100056aa:	0800                	addi	s0,sp,16
	return portMAX_DELAY;
100056ac:	57fd                	li	a5,-1
}
100056ae:	853e                	mv	a0,a5
100056b0:	40b2                	lw	ra,12(sp)
100056b2:	4422                	lw	s0,8(sp)
100056b4:	0141                	addi	sp,sp,16
100056b6:	8082                	ret

100056b8 <freertos_rs_get_current_task>:
	}
	return 0;
}

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_MUTEXES == 1 ) )
TaskHandle_t freertos_rs_get_current_task() {
100056b8:	1141                	addi	sp,sp,-16
100056ba:	c606                	sw	ra,12(sp)
100056bc:	c422                	sw	s0,8(sp)
100056be:	0800                	addi	s0,sp,16
	return xTaskGetCurrentTaskHandle();
100056c0:	fdbfd0ef          	jal	1000369a <xTaskGetCurrentTaskHandle>
100056c4:	87aa                	mv	a5,a0
}
100056c6:	853e                	mv	a0,a5
100056c8:	40b2                	lw	ra,12(sp)
100056ca:	4422                	lw	s0,8(sp)
100056cc:	0141                	addi	sp,sp,16
100056ce:	8082                	ret

100056d0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
100056d0:	1101                	addi	sp,sp,-32
100056d2:	ce06                	sw	ra,28(sp)
100056d4:	c42e                	sw	a1,8(sp)
100056d6:	c62a                	sw	a0,12(sp)
100056d8:	ca2a                	sw	a0,20(sp)
100056da:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
100056dc:	0145c503          	lbu	a0,20(a1)
100056e0:	8941                	andi	a0,a0,16
100056e2:	e909                	bnez	a0,100056f4 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
100056e4:	a009                	j	100056e6 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
100056e6:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
100056e8:	01454503          	lbu	a0,20(a0)
100056ec:	02057513          	andi	a0,a0,32
100056f0:	c919                	beqz	a0,10005706 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
100056f2:	a01d                	j	10005718 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
100056f4:	45a2                	lw	a1,8(sp)
100056f6:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
100056f8:	00004097          	auipc	ra,0x4
100056fc:	b2c080e7          	jalr	-1236(ra) # 10009224 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10005700:	00a109a3          	sb	a0,19(sp)
10005704:	a025                	j	1000572c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005706:	45a2                	lw	a1,8(sp)
10005708:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
1000570a:	00004097          	auipc	ra,0x4
1000570e:	be6080e7          	jalr	-1050(ra) # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005712:	00a109a3          	sb	a0,19(sp)
10005716:	a811                	j	1000572a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005718:	45a2                	lw	a1,8(sp)
1000571a:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
1000571c:	00004097          	auipc	ra,0x4
10005720:	b6e080e7          	jalr	-1170(ra) # 1000928a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10005724:	00a109a3          	sb	a0,19(sp)
10005728:	a009                	j	1000572a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
1000572a:	a009                	j	1000572c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
1000572c:	01314503          	lbu	a0,19(sp)
10005730:	40f2                	lw	ra,28(sp)
10005732:	6105                	addi	sp,sp,32
10005734:	8082                	ret

10005736 <core::slice::<impl [T]>::get>:
    /// assert_eq!(None, v.get(0..4));
    /// ```
    #[stable(feature = "rust1", since = "1.0.0")]
    #[inline]
    #[must_use]
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
10005736:	1101                	addi	sp,sp,-32
10005738:	ce06                	sw	ra,28(sp)
1000573a:	c632                	sw	a2,12(sp)
1000573c:	862e                	mv	a2,a1
1000573e:	85aa                	mv	a1,a0
10005740:	4532                	lw	a0,12(sp)
10005742:	c82e                	sw	a1,16(sp)
10005744:	ca32                	sw	a2,20(sp)
10005746:	cc2a                	sw	a0,24(sp)
    where
        I: SliceIndex<Self>,
    {
        index.get(self)
10005748:	00000097          	auipc	ra,0x0
1000574c:	3bc080e7          	jalr	956(ra) # 10005b04 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10005750:	40f2                	lw	ra,28(sp)
10005752:	6105                	addi	sp,sp,32
10005754:	8082                	ret

10005756 <core::slice::<impl [T]>::get>:
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
10005756:	1101                	addi	sp,sp,-32
10005758:	ce06                	sw	ra,28(sp)
1000575a:	c632                	sw	a2,12(sp)
1000575c:	862e                	mv	a2,a1
1000575e:	85aa                	mv	a1,a0
10005760:	4532                	lw	a0,12(sp)
10005762:	c82e                	sw	a1,16(sp)
10005764:	ca32                	sw	a2,20(sp)
10005766:	cc2a                	sw	a0,24(sp)
        index.get(self)
10005768:	00000097          	auipc	ra,0x0
1000576c:	372080e7          	jalr	882(ra) # 10005ada <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10005770:	40f2                	lw	ra,28(sp)
10005772:	6105                	addi	sp,sp,32
10005774:	8082                	ret

10005776 <riscv::bits::bf_extract>:

/// Extract a value from a bitfield
///
/// Extracts `width` bits from bit offset `bit` and returns it shifted to bit 0.s
#[inline]
pub fn bf_extract(orig: usize, bit: usize, width: usize) -> usize {
10005776:	1101                	addi	sp,sp,-32
10005778:	c232                	sw	a2,4(sp)
1000577a:	c42e                	sw	a1,8(sp)
1000577c:	c62a                	sw	a0,12(sp)
1000577e:	c82a                	sw	a0,16(sp)
10005780:	ca2e                	sw	a1,20(sp)
10005782:	cc32                	sw	a2,24(sp)
10005784:	457d                	li	a0,31
    let mask = (1 << width) - 1;
10005786:	00c56c63          	bltu	a0,a2,1000579e <riscv::bits::bf_extract+0x28>
1000578a:	a009                	j	1000578c <riscv::bits::bf_extract+0x16>
1000578c:	4592                	lw	a1,4(sp)
1000578e:	4505                	li	a0,1
10005790:	00b51533          	sll	a0,a0,a1
10005794:	fff50593          	addi	a1,a0,-1
10005798:	c02e                	sw	a1,0(sp)
1000579a:	c115                	beqz	a0,100057be <riscv::bits::bf_extract+0x48>
1000579c:	a809                	j	100057ae <riscv::bits::bf_extract+0x38>
1000579e:	1000b537          	lui	a0,0x1000b
100057a2:	9a450513          	addi	a0,a0,-1628 # 1000a9a4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.3>
100057a6:	00004097          	auipc	ra,0x4
100057aa:	a12080e7          	jalr	-1518(ra) # 100091b8 <core::panicking::panic_const::panic_const_shl_overflow>
100057ae:	4522                	lw	a0,8(sp)
100057b0:	4582                	lw	a1,0(sp)
100057b2:	ce2e                	sw	a1,28(sp)
100057b4:	02000593          	li	a1,32
    (orig >> bit) & mask
100057b8:	00b56b63          	bltu	a0,a1,100057ce <riscv::bits::bf_extract+0x58>
100057bc:	a00d                	j	100057de <riscv::bits::bf_extract+0x68>
    let mask = (1 << width) - 1;
100057be:	1000b537          	lui	a0,0x1000b
100057c2:	9a450513          	addi	a0,a0,-1628 # 1000a9a4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.3>
100057c6:	00004097          	auipc	ra,0x4
100057ca:	986080e7          	jalr	-1658(ra) # 1000914c <core::panicking::panic_const::panic_const_sub_overflow>
100057ce:	4582                	lw	a1,0(sp)
100057d0:	4532                	lw	a0,12(sp)
100057d2:	4622                	lw	a2,8(sp)
    (orig >> bit) & mask
100057d4:	00c55533          	srl	a0,a0,a2
100057d8:	8d6d                	and	a0,a0,a1
}
100057da:	6105                	addi	sp,sp,32
100057dc:	8082                	ret
    (orig >> bit) & mask
100057de:	1000b537          	lui	a0,0x1000b
100057e2:	9b450513          	addi	a0,a0,-1612 # 1000a9b4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.4>
100057e6:	00004097          	auipc	ra,0x4
100057ea:	99c080e7          	jalr	-1636(ra) # 10009182 <core::panicking::panic_const::panic_const_shr_overflow>

100057ee <riscv::register::mcause::read>:

        /// Reads the CSR.
        ///
        /// **WARNING**: panics on non-`riscv` targets.
        #[inline]
        pub fn read() -> $register {
100057ee:	7139                	addi	sp,sp,-64
                    core::arch::asm!(concat!("csrrs {0}, ", stringify!($csr_number), ", x0"), out(reg) r);
100057f0:	34202573          	csrr	a0,mcause
100057f4:	de2a                	sw	a0,60(sp)
                    Ok(r)
100057f6:	5572                	lw	a0,60(sp)
100057f8:	ca2a                	sw	a0,20(sp)
100057fa:	4599                	li	a1,6
100057fc:	c82e                	sw	a1,16(sp)
        match self {
100057fe:	4542                	lw	a0,16(sp)
10005800:	04b50063          	beq	a0,a1,10005840 <riscv::register::mcause::read+0x52>
10005804:	a009                	j	10005806 <riscv::register::mcause::read+0x18>
            Err(e) => unwrap_failed("called `Result::unwrap()` on an `Err` value", &e),
10005806:	5502                	lw	a0,32(sp)
10005808:	da2a                	sw	a0,52(sp)
1000580a:	4572                	lw	a0,28(sp)
1000580c:	d82a                	sw	a0,48(sp)
1000580e:	4562                	lw	a0,24(sp)
10005810:	d62a                	sw	a0,44(sp)
10005812:	4552                	lw	a0,20(sp)
10005814:	d42a                	sw	a0,40(sp)
10005816:	4542                	lw	a0,16(sp)
10005818:	d22a                	sw	a0,36(sp)
1000581a:	1000b537          	lui	a0,0x1000b
1000581e:	91c50513          	addi	a0,a0,-1764 # 1000a91c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.1>
10005822:	1000b6b7          	lui	a3,0x1000b
10005826:	90c68693          	addi	a3,a3,-1780 # 1000a90c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.0>
1000582a:	1000b737          	lui	a4,0x1000b
1000582e:	a2c70713          	addi	a4,a4,-1492 # 1000aa2c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.6>
10005832:	02b00593          	li	a1,43
10005836:	1050                	addi	a2,sp,36
10005838:	00002097          	auipc	ra,0x2
1000583c:	0a0080e7          	jalr	160(ra) # 100078d8 <core::result::unwrap_failed>
            Ok(t) => t,
10005840:	4552                	lw	a0,20(sp)
10005842:	dc2a                	sw	a0,56(sp)
            $register {
10005844:	c62a                	sw	a0,12(sp)
                bits: unsafe { _read() },
            }
        }
10005846:	4532                	lw	a0,12(sp)
10005848:	6121                	addi	sp,sp,64
1000584a:	8082                	ret

1000584c <riscv::register::mcause::Mcause::is_interrupt>:
        const _: () = assert!($bit < usize::BITS);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> bool {
1000584c:	1141                	addi	sp,sp,-16
1000584e:	c606                	sw	ra,12(sp)
10005850:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit, 1) != 0
10005852:	4108                	lw	a0,0(a0)
10005854:	45fd                	li	a1,31
10005856:	4605                	li	a2,1
10005858:	00000097          	auipc	ra,0x0
1000585c:	f1e080e7          	jalr	-226(ra) # 10005776 <riscv::bits::bf_extract>
10005860:	00a03533          	snez	a0,a0
            }
10005864:	40b2                	lw	ra,12(sp)
10005866:	0141                	addi	sp,sp,16
10005868:	8082                	ret

1000586a <riscv::register::mcause::Mcause::code>:
        const _: () = assert!($bit_start < $bit_end);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> usize {
1000586a:	1141                	addi	sp,sp,-16
1000586c:	c606                	sw	ra,12(sp)
1000586e:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
10005870:	4108                	lw	a0,0(a0)
10005872:	c02a                	sw	a0,0(sp)
10005874:	457d                	li	a0,31
10005876:	c22a                	sw	a0,4(sp)
10005878:	4501                	li	a0,0
1000587a:	ed01                	bnez	a0,10005892 <riscv::register::mcause::Mcause::code+0x28>
1000587c:	a009                	j	1000587e <riscv::register::mcause::Mcause::code+0x14>
1000587e:	4612                	lw	a2,4(sp)
10005880:	4502                	lw	a0,0(sp)
10005882:	4581                	li	a1,0
10005884:	00000097          	auipc	ra,0x0
10005888:	ef2080e7          	jalr	-270(ra) # 10005776 <riscv::bits::bf_extract>
            }
1000588c:	40b2                	lw	ra,12(sp)
1000588e:	0141                	addi	sp,sp,16
10005890:	8082                	ret
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
10005892:	1000b537          	lui	a0,0x1000b
10005896:	a3c50513          	addi	a0,a0,-1476 # 1000aa3c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.7>
1000589a:	00004097          	auipc	ra,0x4
1000589e:	87c080e7          	jalr	-1924(ra) # 10009116 <core::panicking::panic_const::panic_const_add_overflow>

100058a2 <riscv::register::mcause::Mcause::cause>:
    /// # Note
    ///
    /// This method returns a **raw trap cause**, which means that values are represented as `usize`.
    /// To get a target-specific trap cause, use [`Trap::try_into`] with your target-specific M-Mode trap cause types.
    #[inline]
    pub fn cause(&self) -> Trap<usize, usize> {
100058a2:	1101                	addi	sp,sp,-32
100058a4:	ce06                	sw	ra,28(sp)
100058a6:	c62a                	sw	a0,12(sp)
100058a8:	cc2a                	sw	a0,24(sp)
        if self.is_interrupt() {
100058aa:	00000097          	auipc	ra,0x0
100058ae:	fa2080e7          	jalr	-94(ra) # 1000584c <riscv::register::mcause::Mcause::is_interrupt>
100058b2:	e919                	bnez	a0,100058c8 <riscv::register::mcause::Mcause::cause+0x26>
100058b4:	a009                	j	100058b6 <riscv::register::mcause::Mcause::cause+0x14>
100058b6:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
        } else {
            Trap::Exception(self.code())
100058b8:	00000097          	auipc	ra,0x0
100058bc:	fb2080e7          	jalr	-78(ra) # 1000586a <riscv::register::mcause::Mcause::code>
100058c0:	ca2a                	sw	a0,20(sp)
100058c2:	4505                	li	a0,1
100058c4:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
100058c6:	a811                	j	100058da <riscv::register::mcause::Mcause::cause+0x38>
100058c8:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
100058ca:	00000097          	auipc	ra,0x0
100058ce:	fa0080e7          	jalr	-96(ra) # 1000586a <riscv::register::mcause::Mcause::code>
100058d2:	ca2a                	sw	a0,20(sp)
100058d4:	4501                	li	a0,0
100058d6:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
100058d8:	a009                	j	100058da <riscv::register::mcause::Mcause::cause+0x38>
        }
    }
100058da:	4542                	lw	a0,16(sp)
100058dc:	45d2                	lw	a1,20(sp)
100058de:	40f2                	lw	ra,28(sp)
100058e0:	6105                	addi	sp,sp,32
100058e2:	8082                	ret

100058e4 <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:

/// Convenience alias for the [Result](core::result::Result) type for the library.
pub type Result<T> = core::result::Result<T, Error>;

/// Represents error variants for the library.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100058e4:	7159                	addi	sp,sp,-112
100058e6:	d686                	sw	ra,108(sp)
100058e8:	d42e                	sw	a1,40(sp)
100058ea:	d62a                	sw	a0,44(sp)
100058ec:	c6aa                	sw	a0,76(sp)
100058ee:	c8ae                	sw	a1,80(sp)
100058f0:	4108                	lw	a0,0(a0)
100058f2:	d82a                	sw	a0,48(sp)
100058f4:	5542                	lw	a0,48(sp)
100058f6:	050a                	slli	a0,a0,0x2
100058f8:	1000b5b7          	lui	a1,0x1000b
100058fc:	8f458593          	addi	a1,a1,-1804 # 1000a8f4 <.LJTI12_0>
10005900:	952e                	add	a0,a0,a1
10005902:	4108                	lw	a0,0(a0)
10005904:	8502                	jr	a0
10005906:	0000                	unimp
10005908:	5522                	lw	a0,40(sp)
1000590a:	55b2                	lw	a1,44(sp)
pub enum Error {
    /// Attempted out-of-bounds access.
    IndexOutOfBounds {
        index: usize,
1000590c:	00458793          	addi	a5,a1,4
10005910:	cabe                	sw	a5,84(sp)
        min: usize,
10005912:	00858693          	addi	a3,a1,8
10005916:	ccb6                	sw	a3,88(sp)
        max: usize,
10005918:	05b1                	addi	a1,a1,12
1000591a:	dc2e                	sw	a1,56(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
1000591c:	1000b5b7          	lui	a1,0x1000b
10005920:	a6c58593          	addi	a1,a1,-1428 # 1000aa6c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
10005924:	860a                	mv	a2,sp
10005926:	ce0c                	sw	a1,24(a2)
10005928:	182c                	addi	a1,sp,56
1000592a:	ca4c                	sw	a1,20(a2)
1000592c:	458d                	li	a1,3
1000592e:	ca0c                	sw	a1,16(a2)
10005930:	1000b737          	lui	a4,0x1000b
10005934:	a6770713          	addi	a4,a4,-1433 # 1000aa67 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.12>
10005938:	c658                	sw	a4,12(a2)
1000593a:	1000b837          	lui	a6,0x1000b
1000593e:	a5480813          	addi	a6,a6,-1452 # 1000aa54 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
10005942:	01062423          	sw	a6,8(a2)
10005946:	c254                	sw	a3,4(a2)
10005948:	c20c                	sw	a1,0(a2)
1000594a:	1000a5b7          	lui	a1,0x1000a
1000594e:	33458593          	addi	a1,a1,820 # 1000a334 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x50>
10005952:	1000b6b7          	lui	a3,0x1000b
10005956:	a4c68693          	addi	a3,a3,-1460 # 1000aa4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.9>
1000595a:	1000b8b7          	lui	a7,0x1000b
1000595e:	a6488893          	addi	a7,a7,-1436 # 1000aa64 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.11>
10005962:	4641                	li	a2,16
10005964:	4715                	li	a4,5
10005966:	00003097          	auipc	ra,0x3
1000596a:	a9c080e7          	jalr	-1380(ra) # 10008402 <core::fmt::Formatter::debug_struct_field3_finish>
1000596e:	02a10ba3          	sb	a0,55(sp)
10005972:	aab9                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005974:	5522                	lw	a0,40(sp)
10005976:	55b2                	lw	a1,44(sp)
    },
    /// Invalid field value.
    InvalidFieldValue {
        field: &'static str,
10005978:	00c58793          	addi	a5,a1,12
1000597c:	cebe                	sw	a5,92(sp)
        value: usize,
1000597e:	00458613          	addi	a2,a1,4
10005982:	d0b2                	sw	a2,96(sp)
        bitmask: usize,
10005984:	05a1                	addi	a1,a1,8
10005986:	de2e                	sw	a1,60(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005988:	1000b6b7          	lui	a3,0x1000b
1000598c:	a6c68693          	addi	a3,a3,-1428 # 1000aa6c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
10005990:	858a                	mv	a1,sp
10005992:	cd94                	sw	a3,24(a1)
10005994:	1874                	addi	a3,sp,60
10005996:	c9d4                	sw	a3,20(a1)
10005998:	469d                	li	a3,7
1000599a:	c994                	sw	a3,16(a1)
1000599c:	1000b6b7          	lui	a3,0x1000b
100059a0:	aa968693          	addi	a3,a3,-1367 # 1000aaa9 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.18>
100059a4:	c5d4                	sw	a3,12(a1)
100059a6:	1000b6b7          	lui	a3,0x1000b
100059aa:	a5468693          	addi	a3,a3,-1452 # 1000aa54 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
100059ae:	c594                	sw	a3,8(a1)
100059b0:	c1d0                	sw	a2,4(a1)
100059b2:	4715                	li	a4,5
100059b4:	c198                	sw	a4,0(a1)
100059b6:	1000b5b7          	lui	a1,0x1000b
100059ba:	a7c58593          	addi	a1,a1,-1412 # 1000aa7c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.14>
100059be:	1000b6b7          	lui	a3,0x1000b
100059c2:	a8d68693          	addi	a3,a3,-1395 # 1000aa8d <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.15>
100059c6:	1000b837          	lui	a6,0x1000b
100059ca:	a9480813          	addi	a6,a6,-1388 # 1000aa94 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.16>
100059ce:	1000b8b7          	lui	a7,0x1000b
100059d2:	aa488893          	addi	a7,a7,-1372 # 1000aaa4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
100059d6:	4645                	li	a2,17
100059d8:	00003097          	auipc	ra,0x3
100059dc:	a2a080e7          	jalr	-1494(ra) # 10008402 <core::fmt::Formatter::debug_struct_field3_finish>
100059e0:	02a10ba3          	sb	a0,55(sp)
100059e4:	a0f5                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100059e6:	5522                	lw	a0,40(sp)
100059e8:	55b2                	lw	a1,44(sp)
    },
    /// Invalid value of a register field that does not match any known variants.
    InvalidFieldVariant { field: &'static str, value: usize },
100059ea:	00858793          	addi	a5,a1,8
100059ee:	d2be                	sw	a5,100(sp)
100059f0:	0591                	addi	a1,a1,4
100059f2:	c0ae                	sw	a1,64(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100059f4:	1000b637          	lui	a2,0x1000b
100059f8:	a6c60613          	addi	a2,a2,-1428 # 1000aa6c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
100059fc:	858a                	mv	a1,sp
100059fe:	c590                	sw	a2,8(a1)
10005a00:	0090                	addi	a2,sp,64
10005a02:	c1d0                	sw	a2,4(a1)
10005a04:	4715                	li	a4,5
10005a06:	c198                	sw	a4,0(a1)
10005a08:	1000b5b7          	lui	a1,0x1000b
10005a0c:	ab058593          	addi	a1,a1,-1360 # 1000aab0 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.19>
10005a10:	1000b6b7          	lui	a3,0x1000b
10005a14:	a8d68693          	addi	a3,a3,-1395 # 1000aa8d <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.15>
10005a18:	1000b837          	lui	a6,0x1000b
10005a1c:	a9480813          	addi	a6,a6,-1388 # 1000aa94 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.16>
10005a20:	1000b8b7          	lui	a7,0x1000b
10005a24:	aa488893          	addi	a7,a7,-1372 # 1000aaa4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
10005a28:	464d                	li	a2,19
10005a2a:	00003097          	auipc	ra,0x3
10005a2e:	90c080e7          	jalr	-1780(ra) # 10008336 <core::fmt::Formatter::debug_struct_field2_finish>
10005a32:	02a10ba3          	sb	a0,55(sp)
10005a36:	a869                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005a38:	5522                	lw	a0,40(sp)
10005a3a:	55b2                	lw	a1,44(sp)
    /// Invalid value.
    InvalidValue { value: usize, bitmask: usize },
10005a3c:	00458793          	addi	a5,a1,4
10005a40:	d4be                	sw	a5,104(sp)
10005a42:	05a1                	addi	a1,a1,8
10005a44:	c2ae                	sw	a1,68(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005a46:	1000b5b7          	lui	a1,0x1000b
10005a4a:	a6c58593          	addi	a1,a1,-1428 # 1000aa6c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
10005a4e:	860a                	mv	a2,sp
10005a50:	c60c                	sw	a1,8(a2)
10005a52:	00cc                	addi	a1,sp,68
10005a54:	c24c                	sw	a1,4(a2)
10005a56:	459d                	li	a1,7
10005a58:	c20c                	sw	a1,0(a2)
10005a5a:	1000b5b7          	lui	a1,0x1000b
10005a5e:	ac358593          	addi	a1,a1,-1341 # 1000aac3 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.20>
10005a62:	1000b6b7          	lui	a3,0x1000b
10005a66:	aa468693          	addi	a3,a3,-1372 # 1000aaa4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
10005a6a:	1000b837          	lui	a6,0x1000b
10005a6e:	a5480813          	addi	a6,a6,-1452 # 1000aa54 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
10005a72:	1000b8b7          	lui	a7,0x1000b
10005a76:	aa988893          	addi	a7,a7,-1367 # 1000aaa9 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.18>
10005a7a:	4631                	li	a2,12
10005a7c:	4715                	li	a4,5
10005a7e:	00003097          	auipc	ra,0x3
10005a82:	8b8080e7          	jalr	-1864(ra) # 10008336 <core::fmt::Formatter::debug_struct_field2_finish>
10005a86:	02a10ba3          	sb	a0,55(sp)
10005a8a:	a099                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005a8c:	5522                	lw	a0,40(sp)
10005a8e:	55b2                	lw	a1,44(sp)
    /// Invalid value that does not match any known variants.
    InvalidVariant(usize),
10005a90:	0591                	addi	a1,a1,4
10005a92:	c4ae                	sw	a1,72(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005a94:	1000b5b7          	lui	a1,0x1000b
10005a98:	acf58593          	addi	a1,a1,-1329 # 1000aacf <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.21>
10005a9c:	1000b737          	lui	a4,0x1000b
10005aa0:	a6c70713          	addi	a4,a4,-1428 # 1000aa6c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
10005aa4:	4639                	li	a2,14
10005aa6:	00b4                	addi	a3,sp,72
10005aa8:	00003097          	auipc	ra,0x3
10005aac:	a5a080e7          	jalr	-1446(ra) # 10008502 <core::fmt::Formatter::debug_tuple_field1_finish>
10005ab0:	02a10ba3          	sb	a0,55(sp)
10005ab4:	a831                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005ab6:	5522                	lw	a0,40(sp)
10005ab8:	1000b5b7          	lui	a1,0x1000b
10005abc:	add58593          	addi	a1,a1,-1315 # 1000aadd <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.22>
10005ac0:	4635                	li	a2,13
10005ac2:	00003097          	auipc	ra,0x3
10005ac6:	85e080e7          	jalr	-1954(ra) # 10008320 <core::fmt::Formatter::write_str>
10005aca:	02a10ba3          	sb	a0,55(sp)
10005ace:	a009                	j	10005ad0 <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005ad0:	03714503          	lbu	a0,55(sp)
10005ad4:	50b6                	lw	ra,108(sp)
10005ad6:	6165                	addi	sp,sp,112
10005ad8:	8082                	ret

10005ada <<usize as core::slice::index::SliceIndex<[T]>>::get>:
#[stable(feature = "slice_get_slice_impls", since = "1.15.0")]
unsafe impl<T> SliceIndex<[T]> for usize {
    type Output = T;

    #[inline]
    fn get(self, slice: &[T]) -> Option<&T> {
10005ada:	1101                	addi	sp,sp,-32
10005adc:	c42e                	sw	a1,8(sp)
10005ade:	c62a                	sw	a0,12(sp)
10005ae0:	ca2a                	sw	a0,20(sp)
10005ae2:	cc2e                	sw	a1,24(sp)
10005ae4:	ce32                	sw	a2,28(sp)
        // SAFETY: `self` is checked to be in bounds.
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005ae6:	00c56663          	bltu	a0,a2,10005af2 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005aea:	a009                	j	10005aec <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10005aec:	4501                	li	a0,0
10005aee:	c82a                	sw	a0,16(sp)
10005af0:	a039                	j	10005afe <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10005af2:	4522                	lw	a0,8(sp)
10005af4:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10005af6:	058a                	slli	a1,a1,0x2
10005af8:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005afa:	c82a                	sw	a0,16(sp)
10005afc:	a009                	j	10005afe <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10005afe:	4542                	lw	a0,16(sp)
10005b00:	6105                	addi	sp,sp,32
10005b02:	8082                	ret

10005b04 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
    fn get(self, slice: &[T]) -> Option<&T> {
10005b04:	1101                	addi	sp,sp,-32
10005b06:	c42e                	sw	a1,8(sp)
10005b08:	c62a                	sw	a0,12(sp)
10005b0a:	ca2a                	sw	a0,20(sp)
10005b0c:	cc2e                	sw	a1,24(sp)
10005b0e:	ce32                	sw	a2,28(sp)
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005b10:	00c56663          	bltu	a0,a2,10005b1c <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005b14:	a009                	j	10005b16 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10005b16:	4501                	li	a0,0
10005b18:	c82a                	sw	a0,16(sp)
10005b1a:	a039                	j	10005b28 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10005b1c:	4522                	lw	a0,8(sp)
10005b1e:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10005b20:	058a                	slli	a1,a1,0x2
10005b22:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005b24:	c82a                	sw	a0,16(sp)
10005b26:	a009                	j	10005b28 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10005b28:	4542                	lw	a0,16(sp)
10005b2a:	6105                	addi	sp,sp,32
10005b2c:	8082                	ret

10005b2e <_dispatch_exception>:
///
/// This function must be called only from the [`crate::start_trap_rust`] function.
/// Do **NOT** call this function directly.
#[inline]
#[no_mangle]
pub unsafe extern "C" fn _dispatch_exception(trap_frame: &TrapFrame, code: usize) {
10005b2e:	1101                	addi	sp,sp,-32
10005b30:	ce06                	sw	ra,28(sp)
10005b32:	862e                	mv	a2,a1
10005b34:	c42a                	sw	a0,8(sp)
10005b36:	c82a                	sw	a0,16(sp)
10005b38:	ca32                	sw	a2,20(sp)
    extern "C" {
        fn ExceptionHandler(trap_frame: &TrapFrame);
    }
    match __EXCEPTIONS.get(code) {
10005b3a:	1000b537          	lui	a0,0x1000b
10005b3e:	aec50513          	addi	a0,a0,-1300 # 1000aaec <__EXCEPTIONS>
10005b42:	45c1                	li	a1,16
10005b44:	00000097          	auipc	ra,0x0
10005b48:	c12080e7          	jalr	-1006(ra) # 10005756 <core::slice::<impl [T]>::get>
10005b4c:	c62a                	sw	a0,12(sp)
10005b4e:	4532                	lw	a0,12(sp)
10005b50:	c511                	beqz	a0,10005b5c <_dispatch_exception+0x2e>
10005b52:	a009                	j	10005b54 <_dispatch_exception+0x26>
10005b54:	4532                	lw	a0,12(sp)
10005b56:	4108                	lw	a0,0(a0)
10005b58:	e901                	bnez	a0,10005b68 <_dispatch_exception+0x3a>
10005b5a:	a009                	j	10005b5c <_dispatch_exception+0x2e>
10005b5c:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
        _ => ExceptionHandler(trap_frame),
10005b5e:	ffffa097          	auipc	ra,0xffffa
10005b62:	62a080e7          	jalr	1578(ra) # 10000188 <ExceptionHandler>
10005b66:	a039                	j	10005b74 <_dispatch_exception+0x46>
10005b68:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
10005b6a:	45b2                	lw	a1,12(sp)
10005b6c:	cc2e                	sw	a1,24(sp)
10005b6e:	418c                	lw	a1,0(a1)
10005b70:	9582                	jalr	a1
10005b72:	a009                	j	10005b74 <_dispatch_exception+0x46>
    }
}
10005b74:	40f2                	lw	ra,28(sp)
10005b76:	6105                	addi	sp,sp,32
10005b78:	8082                	ret

10005b7a <_dispatch_core_interrupt>:
//! to adapt for the target needs (and is responsible for any alignment constraint). In this case,
//! you may need to opt out this module. To do so, activate the `no-interrupts` feature of the
//! `riscv-rt` crate.

// In vectored mode, we also must provide a vector table
#[riscv::pac_enum(unsafe CoreInterruptNumber)]
10005b7a:	1141                	addi	sp,sp,-16
10005b7c:	c606                	sw	ra,12(sp)
10005b7e:	862a                	mv	a2,a0
10005b80:	c232                	sw	a2,4(sp)
10005b82:	1000b537          	lui	a0,0x1000b
10005b86:	b2c50513          	addi	a0,a0,-1236 # 1000ab2c <__CORE_INTERRUPTS>
10005b8a:	45b1                	li	a1,12
10005b8c:	00000097          	auipc	ra,0x0
10005b90:	baa080e7          	jalr	-1110(ra) # 10005736 <core::slice::<impl [T]>::get>
10005b94:	c02a                	sw	a0,0(sp)
10005b96:	4502                	lw	a0,0(sp)
10005b98:	c511                	beqz	a0,10005ba4 <_dispatch_core_interrupt+0x2a>
10005b9a:	a009                	j	10005b9c <_dispatch_core_interrupt+0x22>
10005b9c:	4502                	lw	a0,0(sp)
10005b9e:	4108                	lw	a0,0(a0)
10005ba0:	e519                	bnez	a0,10005bae <_dispatch_core_interrupt+0x34>
10005ba2:	a009                	j	10005ba4 <_dispatch_core_interrupt+0x2a>
10005ba4:	ffffa097          	auipc	ra,0xffffa
10005ba8:	5e8080e7          	jalr	1512(ra) # 1000018c <MachineExternal>
10005bac:	a031                	j	10005bb8 <_dispatch_core_interrupt+0x3e>
10005bae:	4502                	lw	a0,0(sp)
10005bb0:	c42a                	sw	a0,8(sp)
10005bb2:	4108                	lw	a0,0(a0)
10005bb4:	9502                	jalr	a0
10005bb6:	a009                	j	10005bb8 <_dispatch_core_interrupt+0x3e>
10005bb8:	40b2                	lw	ra,12(sp)
10005bba:	0141                	addi	sp,sp,16
10005bbc:	8082                	ret

10005bbe <<&T as core::fmt::Debug>::fmt>:
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
10005bbe:	1141                	addi	sp,sp,-16
10005bc0:	c606                	sw	ra,12(sp)
10005bc2:	862e                	mv	a2,a1
10005bc4:	85aa                	mv	a1,a0
10005bc6:	c22e                	sw	a1,4(sp)
10005bc8:	c432                	sw	a2,8(sp)
10005bca:	4188                	lw	a0,0(a1)
10005bcc:	41cc                	lw	a1,4(a1)
10005bce:	00003097          	auipc	ra,0x3
10005bd2:	a82080e7          	jalr	-1406(ra) # 10008650 <<str as core::fmt::Debug>::fmt>
10005bd6:	40b2                	lw	ra,12(sp)
10005bd8:	0141                	addi	sp,sp,16
10005bda:	8082                	ret

10005bdc <<&T as core::fmt::Debug>::fmt>:
10005bdc:	1141                	addi	sp,sp,-16
10005bde:	c606                	sw	ra,12(sp)
10005be0:	c22a                	sw	a0,4(sp)
10005be2:	c42e                	sw	a1,8(sp)
10005be4:	4108                	lw	a0,0(a0)
10005be6:	00000097          	auipc	ra,0x0
10005bea:	00e080e7          	jalr	14(ra) # 10005bf4 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
10005bee:	40b2                	lw	ra,12(sp)
10005bf0:	0141                	addi	sp,sp,16
10005bf2:	8082                	ret

10005bf4 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10005bf4:	1101                	addi	sp,sp,-32
10005bf6:	ce06                	sw	ra,28(sp)
10005bf8:	c42e                	sw	a1,8(sp)
10005bfa:	c62a                	sw	a0,12(sp)
10005bfc:	ca2a                	sw	a0,20(sp)
10005bfe:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10005c00:	0145c503          	lbu	a0,20(a1)
10005c04:	8941                	andi	a0,a0,16
10005c06:	e909                	bnez	a0,10005c18 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10005c08:	a009                	j	10005c0a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
10005c0a:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
10005c0c:	01454503          	lbu	a0,20(a0)
10005c10:	02057513          	andi	a0,a0,32
10005c14:	c919                	beqz	a0,10005c2a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10005c16:	a01d                	j	10005c3c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10005c18:	45a2                	lw	a1,8(sp)
10005c1a:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10005c1c:	00003097          	auipc	ra,0x3
10005c20:	608080e7          	jalr	1544(ra) # 10009224 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10005c24:	00a109a3          	sb	a0,19(sp)
10005c28:	a025                	j	10005c50 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005c2a:	45a2                	lw	a1,8(sp)
10005c2c:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
10005c2e:	00003097          	auipc	ra,0x3
10005c32:	6c2080e7          	jalr	1730(ra) # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005c36:	00a109a3          	sb	a0,19(sp)
10005c3a:	a811                	j	10005c4e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005c3c:	45a2                	lw	a1,8(sp)
10005c3e:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10005c40:	00003097          	auipc	ra,0x3
10005c44:	64a080e7          	jalr	1610(ra) # 1000928a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10005c48:	00a109a3          	sb	a0,19(sp)
10005c4c:	a009                	j	10005c4e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10005c4e:	a009                	j	10005c50 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
10005c50:	01314503          	lbu	a0,19(sp)
10005c54:	40f2                	lw	ra,28(sp)
10005c56:	6105                	addi	sp,sp,32
10005c58:	8082                	ret

10005c5a <core::fmt::Arguments::new_const>:
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005c5a:	1141                	addi	sp,sp,-16
10005c5c:	c42e                	sw	a1,8(sp)
10005c5e:	85aa                	mv	a1,a0
10005c60:	4522                	lw	a0,8(sp)
10005c62:	c62a                	sw	a0,12(sp)
        Arguments { pieces, fmt: None, args: &[] }
10005c64:	c188                	sw	a0,0(a1)
10005c66:	4505                	li	a0,1
10005c68:	c1c8                	sw	a0,4(a1)
10005c6a:	1000a537          	lui	a0,0x1000a
10005c6e:	b4c52603          	lw	a2,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10005c72:	b4c50513          	addi	a0,a0,-1204
10005c76:	4148                	lw	a0,4(a0)
10005c78:	c990                	sw	a2,16(a1)
10005c7a:	c9c8                	sw	a0,20(a1)
10005c7c:	4511                	li	a0,4
10005c7e:	c588                	sw	a0,8(a1)
10005c80:	4501                	li	a0,0
10005c82:	c5c8                	sw	a0,12(a1)
    }
10005c84:	0141                	addi	sp,sp,16
10005c86:	8082                	ret

10005c88 <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005c88:	7139                	addi	sp,sp,-64
10005c8a:	c42e                	sw	a1,8(sp)
10005c8c:	c62a                	sw	a0,12(sp)
10005c8e:	86b2                	mv	a3,a2
10005c90:	c836                	sw	a3,16(sp)
10005c92:	d62a                	sw	a0,44(sp)
10005c94:	d82e                	sw	a1,48(sp)
10005c96:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005c9a:	1000b537          	lui	a0,0x1000b
10005c9e:	b8850513          	addi	a0,a0,-1144 # 1000ab88 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.1>
10005ca2:	dc2a                	sw	a0,56(sp)
10005ca4:	0015d513          	srli	a0,a1,0x1
10005ca8:	55555637          	lui	a2,0x55555
10005cac:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10005cb0:	8d71                	and	a0,a0,a2
10005cb2:	8d89                	sub	a1,a1,a0
10005cb4:	33333537          	lui	a0,0x33333
10005cb8:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10005cbc:	00c5f533          	and	a0,a1,a2
10005cc0:	8189                	srli	a1,a1,0x2
10005cc2:	8df1                	and	a1,a1,a2
10005cc4:	952e                	add	a0,a0,a1
10005cc6:	00455593          	srli	a1,a0,0x4
10005cca:	952e                	add	a0,a0,a1
10005ccc:	0f0f15b7          	lui	a1,0xf0f1
10005cd0:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10005cd4:	8d6d                	and	a0,a0,a1
10005cd6:	010105b7          	lui	a1,0x1010
10005cda:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10005cde:	02b50533          	mul	a0,a0,a1
10005ce2:	8161                	srli	a0,a0,0x18
10005ce4:	de2a                	sw	a0,60(sp)
10005ce6:	5572                	lw	a0,60(sp)
10005ce8:	4585                	li	a1,1
        if !align.is_power_of_two() {
10005cea:	00b51b63          	bne	a0,a1,10005d00 <core::ptr::read_volatile::precondition_check+0x78>
10005cee:	a009                	j	10005cf0 <core::ptr::read_volatile::precondition_check+0x68>
10005cf0:	4532                	lw	a0,12(sp)
10005cf2:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005cf4:	862a                	mv	a2,a0
10005cf6:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10005cf8:	15fd                	addi	a1,a1,-1
10005cfa:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10005cfc:	cd1d                	beqz	a0,10005d3a <core::ptr::read_volatile::precondition_check+0xb2>
10005cfe:	a091                	j	10005d42 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10005d00:	1000b537          	lui	a0,0x1000b
10005d04:	b8850513          	addi	a0,a0,-1144 # 1000ab88 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.1>
10005d08:	ca2a                	sw	a0,20(sp)
10005d0a:	4505                	li	a0,1
10005d0c:	cc2a                	sw	a0,24(sp)
10005d0e:	1000a537          	lui	a0,0x1000a
10005d12:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10005d16:	b4c50513          	addi	a0,a0,-1204
10005d1a:	4148                	lw	a0,4(a0)
10005d1c:	d22e                	sw	a1,36(sp)
10005d1e:	d42a                	sw	a0,40(sp)
10005d20:	4511                	li	a0,4
10005d22:	ce2a                	sw	a0,28(sp)
10005d24:	4501                	li	a0,0
10005d26:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10005d28:	1000b5b7          	lui	a1,0x1000b
10005d2c:	cec58593          	addi	a1,a1,-788 # 1000acec <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.5>
10005d30:	0848                	addi	a0,sp,20
10005d32:	00002097          	auipc	ra,0x2
10005d36:	a0e080e7          	jalr	-1522(ra) # 10007740 <core::panicking::panic_fmt>
10005d3a:	4542                	lw	a0,16(sp)
10005d3c:	8905                	andi	a0,a0,1
10005d3e:	e511                	bnez	a0,10005d4a <core::ptr::read_volatile::precondition_check+0xc2>
10005d40:	a011                	j	10005d44 <core::ptr::read_volatile::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10005d42:	a029                	j	10005d4c <core::ptr::read_volatile::precondition_check+0xc4>
10005d44:	4512                	lw	a0,4(sp)
10005d46:	ed09                	bnez	a0,10005d60 <core::ptr::read_volatile::precondition_check+0xd8>
10005d48:	a011                	j	10005d4c <core::ptr::read_volatile::precondition_check+0xc4>
10005d4a:	a819                	j	10005d60 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005d4c:	1000b537          	lui	a0,0x1000b
10005d50:	b9050513          	addi	a0,a0,-1136 # 1000ab90 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.2>
10005d54:	0e300593          	li	a1,227
10005d58:	00002097          	auipc	ra,0x2
10005d5c:	a94080e7          	jalr	-1388(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10005d60:	6121                	addi	sp,sp,64
10005d62:	8082                	ret

10005d64 <core::alloc::layout::Layout::repeat_packed>:
    /// aligned.
    ///
    /// On arithmetic overflow, returns `LayoutError`.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[inline]
    pub const fn repeat_packed(&self, n: usize) -> Result<Self, LayoutError> {
10005d64:	7139                	addi	sp,sp,-64
10005d66:	862e                	mv	a2,a1
10005d68:	c42a                	sw	a0,8(sp)
10005d6a:	d22a                	sw	a0,36(sp)
10005d6c:	d432                	sw	a2,40(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005d6e:	4148                	lw	a0,4(a0)
10005d70:	d62a                	sw	a0,44(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005d72:	02c505b3          	mul	a1,a0,a2
10005d76:	c62e                	sw	a1,12(sp)
10005d78:	02c53533          	mulhu	a0,a0,a2
10005d7c:	00a03633          	snez	a2,a0
10005d80:	02c109a3          	sb	a2,51(sp)
            (a as Self, b)
10005d84:	da2e                	sw	a1,52(sp)
10005d86:	e50d                	bnez	a0,10005db0 <core::alloc::layout::Layout::repeat_packed+0x4c>
10005d88:	a009                	j	10005d8a <core::alloc::layout::Layout::repeat_packed+0x26>
10005d8a:	4522                	lw	a0,8(sp)
10005d8c:	45b2                	lw	a1,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005d8e:	ce2e                	sw	a1,28(sp)
10005d90:	4585                	li	a1,1
10005d92:	cc2e                	sw	a1,24(sp)
10005d94:	45f2                	lw	a1,28(sp)
10005d96:	c02e                	sw	a1,0(sp)
10005d98:	dc2e                	sw	a1,56(sp)
            // The safe constructor is called here to enforce the isize size limit.
            Layout::from_size_alignment(size, self.align)
10005d9a:	4108                	lw	a0,0(a0)
10005d9c:	c22a                	sw	a0,4(sp)
10005d9e:	de2a                	sw	a0,60(sp)
10005da0:	d02a                	sw	a0,32(sp)
10005da2:	5602                	lw	a2,32(sp)
10005da4:	80000537          	lui	a0,0x80000
        unsafe { unchecked_sub(isize::MAX as usize + 1, align.as_usize()) }
10005da8:	8d11                	sub	a0,a0,a2
        if size > Self::max_size_for_align(align) {
10005daa:	02b56263          	bltu	a0,a1,10005dce <core::alloc::layout::Layout::repeat_packed+0x6a>
10005dae:	a819                	j	10005dc4 <core::alloc::layout::Layout::repeat_packed+0x60>
        } else {
            Err(LayoutError)
10005db0:	1000a537          	lui	a0,0x1000a
10005db4:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10005db8:	b4c50513          	addi	a0,a0,-1204
10005dbc:	4148                	lw	a0,4(a0)
10005dbe:	c82e                	sw	a1,16(sp)
10005dc0:	ca2a                	sw	a0,20(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005dc2:	a00d                	j	10005de4 <core::alloc::layout::Layout::repeat_packed+0x80>
10005dc4:	4502                	lw	a0,0(sp)
10005dc6:	4592                	lw	a1,4(sp)
        Ok(Layout { size, align })
10005dc8:	c82e                	sw	a1,16(sp)
10005dca:	ca2a                	sw	a0,20(sp)
    }
10005dcc:	a819                	j	10005de2 <core::alloc::layout::Layout::repeat_packed+0x7e>
            return Err(LayoutError);
10005dce:	1000a537          	lui	a0,0x1000a
10005dd2:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10005dd6:	b4c50513          	addi	a0,a0,-1204
10005dda:	4148                	lw	a0,4(a0)
10005ddc:	c82e                	sw	a1,16(sp)
10005dde:	ca2a                	sw	a0,20(sp)
    }
10005de0:	a009                	j	10005de2 <core::alloc::layout::Layout::repeat_packed+0x7e>
        if let Some(size) = self.size.checked_mul(n) {
10005de2:	a009                	j	10005de4 <core::alloc::layout::Layout::repeat_packed+0x80>
        }
    }
10005de4:	4542                	lw	a0,16(sp)
10005de6:	45d2                	lw	a1,20(sp)
10005de8:	6121                	addi	sp,sp,64
10005dea:	8082                	ret

10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005dec:	1141                	addi	sp,sp,-16
10005dee:	c606                	sw	ra,12(sp)
10005df0:	c22a                	sw	a0,4(sp)
10005df2:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10005df4:	00003097          	auipc	ra,0x3
10005df8:	2f8080e7          	jalr	760(ra) # 100090ec <core::alloc::layout::Layout::is_size_align_valid>
10005dfc:	ed01                	bnez	a0,10005e14 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10005dfe:	a009                	j	10005e00 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005e00:	1000b537          	lui	a0,0x1000b
10005e04:	cfc50513          	addi	a0,a0,-772 # 1000acfc <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.12>
10005e08:	11900593          	li	a1,281
10005e0c:	00002097          	auipc	ra,0x2
10005e10:	9e0080e7          	jalr	-1568(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10005e14:	40b2                	lw	ra,12(sp)
10005e16:	0141                	addi	sp,sp,16
10005e18:	8082                	ret

10005e1a <core::alloc::layout::Layout::size>:
    pub const fn size(&self) -> usize {
10005e1a:	1141                	addi	sp,sp,-16
10005e1c:	c62a                	sw	a0,12(sp)
        self.size
10005e1e:	4148                	lw	a0,4(a0)
    }
10005e20:	0141                	addi	sp,sp,16
10005e22:	8082                	ret

10005e24 <core::alloc::layout::Layout::repeat>:
    pub const fn repeat(&self, n: usize) -> Result<(Self, usize), LayoutError> {
10005e24:	711d                	addi	sp,sp,-96
10005e26:	ce86                	sw	ra,92(sp)
10005e28:	c432                	sw	a2,8(sp)
10005e2a:	c62a                	sw	a0,12(sp)
10005e2c:	de2e                	sw	a1,60(sp)
10005e2e:	c0b2                	sw	a2,64(sp)
        let new_size = self.size_rounded_up_to_custom_align(self.align);
10005e30:	4188                	lw	a0,0(a1)
10005e32:	c2aa                	sw	a0,68(sp)
10005e34:	da2a                	sw	a0,52(sp)
10005e36:	56d2                	lw	a3,52(sp)
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10005e38:	41c8                	lw	a0,4(a1)
            let align_m1 = unchecked_sub(align.as_usize(), 1);
10005e3a:	9536                	add	a0,a0,a3
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10005e3c:	157d                	addi	a0,a0,-1
10005e3e:	4601                	li	a2,0
10005e40:	8e15                	sub	a2,a2,a3
10005e42:	8d71                	and	a0,a0,a2
10005e44:	c82a                	sw	a0,16(sp)
10005e46:	c4aa                	sw	a0,72(sp)
        self.align.as_usize()
10005e48:	4188                	lw	a0,0(a1)
10005e4a:	dc2a                	sw	a0,56(sp)
10005e4c:	5562                	lw	a0,56(sp)
10005e4e:	ca2a                	sw	a0,20(sp)
10005e50:	c6aa                	sw	a0,76(sp)
            if ::core::ub_checks::$kind() {
10005e52:	a009                	j	10005e54 <core::alloc::layout::Layout::repeat+0x30>
10005e54:	45d2                	lw	a1,20(sp)
10005e56:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10005e58:	00000097          	auipc	ra,0x0
10005e5c:	f94080e7          	jalr	-108(ra) # 10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005e60:	a009                	j	10005e62 <core::alloc::layout::Layout::repeat+0x3e>
10005e62:	45a2                	lw	a1,8(sp)
10005e64:	4552                	lw	a0,20(sp)
10005e66:	4642                	lw	a2,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005e68:	ce32                	sw	a2,28(sp)
10005e6a:	cc2a                	sw	a0,24(sp)
10005e6c:	0828                	addi	a0,sp,24
        if let Ok(repeated) = padded.repeat_packed(n) {
10005e6e:	00000097          	auipc	ra,0x0
10005e72:	ef6080e7          	jalr	-266(ra) # 10005d64 <core::alloc::layout::Layout::repeat_packed>
10005e76:	d02a                	sw	a0,32(sp)
10005e78:	d22e                	sw	a1,36(sp)
10005e7a:	5502                	lw	a0,32(sp)
10005e7c:	c505                	beqz	a0,10005ea4 <core::alloc::layout::Layout::repeat+0x80>
10005e7e:	a009                	j	10005e80 <core::alloc::layout::Layout::repeat+0x5c>
10005e80:	45b2                	lw	a1,12(sp)
10005e82:	4542                	lw	a0,16(sp)
10005e84:	5682                	lw	a3,32(sp)
10005e86:	5612                	lw	a2,36(sp)
10005e88:	c8b6                	sw	a3,80(sp)
10005e8a:	cab2                	sw	a2,84(sp)
10005e8c:	0838                	addi	a4,sp,24
            Ok((repeated, padded.size()))
10005e8e:	ccba                	sw	a4,88(sp)
10005e90:	d436                	sw	a3,40(sp)
10005e92:	d632                	sw	a2,44(sp)
10005e94:	d82a                	sw	a0,48(sp)
10005e96:	5542                	lw	a0,48(sp)
10005e98:	c588                	sw	a0,8(a1)
10005e9a:	5532                	lw	a0,44(sp)
10005e9c:	c1c8                	sw	a0,4(a1)
10005e9e:	5522                	lw	a0,40(sp)
10005ea0:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005ea2:	a029                	j	10005eac <core::alloc::layout::Layout::repeat+0x88>
10005ea4:	45b2                	lw	a1,12(sp)
10005ea6:	4501                	li	a0,0
            Err(LayoutError)
10005ea8:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005eaa:	a009                	j	10005eac <core::alloc::layout::Layout::repeat+0x88>
    }
10005eac:	40f6                	lw	ra,92(sp)
10005eae:	6125                	addi	sp,sp,96
10005eb0:	8082                	ret

10005eb2 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10005eb2:	7139                	addi	sp,sp,-64
10005eb4:	ce2a                	sw	a0,28(sp)
10005eb6:	d02e                	sw	a1,32(sp)
10005eb8:	d232                	sw	a2,36(sp)
10005eba:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005ebc:	872a                	mv	a4,a0
10005ebe:	c23a                	sw	a4,4(sp)
10005ec0:	d62a                	sw	a0,44(sp)
10005ec2:	852e                	mv	a0,a1
10005ec4:	c42a                	sw	a0,8(sp)
10005ec6:	d82e                	sw	a1,48(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10005ec8:	02d605b3          	mul	a1,a2,a3
10005ecc:	c62e                	sw	a1,12(sp)
10005ece:	02d63533          	mulhu	a0,a2,a3
10005ed2:	00a03633          	snez	a2,a0
10005ed6:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
10005eda:	dc2e                	sw	a1,56(sp)
    if b {
10005edc:	ed11                	bnez	a0,10005ef8 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10005ede:	a009                	j	10005ee0 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10005ee0:	4512                	lw	a0,4(sp)
10005ee2:	45a2                	lw	a1,8(sp)
10005ee4:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005ee6:	ca32                	sw	a2,20(sp)
10005ee8:	4605                	li	a2,1
10005eea:	c832                	sw	a2,16(sp)
            let Some(size) = size.checked_mul(count) else {
10005eec:	4652                	lw	a2,20(sp)
10005eee:	c032                	sw	a2,0(sp)
10005ef0:	de32                	sw	a2,60(sp)
                if self < other {
10005ef2:	02b56263          	bltu	a0,a1,10005f16 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
10005ef6:	a819                	j	10005f0c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
10005ef8:	1000b537          	lui	a0,0x1000b
10005efc:	e1550513          	addi	a0,a0,-491 # 1000ae15 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.19>
10005f00:	03d00593          	li	a1,61
10005f04:	00002097          	auipc	ra,0x2
10005f08:	8e8080e7          	jalr	-1816(ra) # 100077ec <core::panicking::panic_nounwind>
10005f0c:	4512                	lw	a0,4(sp)
10005f0e:	45a2                	lw	a1,8(sp)
                    self - other
10005f10:	8d0d                	sub	a0,a0,a1
10005f12:	cc2a                	sw	a0,24(sp)
                if self < other {
10005f14:	a031                	j	10005f20 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005f16:	4522                	lw	a0,8(sp)
10005f18:	4592                	lw	a1,4(sp)
                    other - self
10005f1a:	8d0d                	sub	a0,a0,a1
10005f1c:	cc2a                	sw	a0,24(sp)
                if self < other {
10005f1e:	a009                	j	10005f20 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005f20:	4582                	lw	a1,0(sp)
            diff >= size
10005f22:	4562                	lw	a0,24(sp)
10005f24:	00b53533          	sltu	a0,a0,a1
10005f28:	00154513          	xori	a0,a0,1
        }
10005f2c:	6121                	addi	sp,sp,64
10005f2e:	8082                	ret

10005f30 <<T as core::convert::Into<U>>::into>:
    ///
    /// That is, this conversion is whatever the implementation of
    /// <code>[From]&lt;T&gt; for U</code> chooses to do.
    #[inline]
    #[track_caller]
    fn into(self) -> U {
10005f30:	1141                	addi	sp,sp,-16
10005f32:	c606                	sw	ra,12(sp)
10005f34:	c22e                	sw	a1,4(sp)
10005f36:	c432                	sw	a2,8(sp)
        U::from(self)
10005f38:	00001097          	auipc	ra,0x1
10005f3c:	c90080e7          	jalr	-880(ra) # 10006bc8 <<alloc::string::String as core::convert::From<&str>>::from>
    }
10005f40:	40b2                	lw	ra,12(sp)
10005f42:	0141                	addi	sp,sp,16
10005f44:	8082                	ret

10005f46 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
    }

    #[cfg(not(no_global_oom_handling))]
    impl<T: Copy> ConvertVec for T {
        #[inline]
        fn to_vec<A: Allocator>(s: &[Self], alloc: A) -> Vec<Self, A> {
10005f46:	7139                	addi	sp,sp,-64
10005f48:	de06                	sw	ra,60(sp)
10005f4a:	c032                	sw	a2,0(sp)
10005f4c:	c42e                	sw	a1,8(sp)
10005f4e:	862a                	mv	a2,a0
10005f50:	4502                	lw	a0,0(sp)
10005f52:	c232                	sw	a2,4(sp)
10005f54:	ce2e                	sw	a1,28(sp)
10005f56:	d02a                	sw	a0,32(sp)
            let mut v = Vec::with_capacity_in(s.len(), alloc);
10005f58:	d42a                	sw	a0,40(sp)
            inner: RawVecInner::with_capacity_in(capacity, alloc, T::LAYOUT),
10005f5a:	1000b6b7          	lui	a3,0x1000b
10005f5e:	ec468693          	addi	a3,a3,-316 # 1000aec4 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.21>
10005f62:	4605                	li	a2,1
10005f64:	85b2                	mv	a1,a2
10005f66:	00000097          	auipc	ra,0x0
10005f6a:	49a080e7          	jalr	1178(ra) # 10006400 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
10005f6e:	862a                	mv	a2,a0
10005f70:	852e                	mv	a0,a1
10005f72:	45a2                	lw	a1,8(sp)
        Vec { buf: RawVec::with_capacity_in(capacity, alloc), len: 0 }
10005f74:	c832                	sw	a2,16(sp)
10005f76:	ca2a                	sw	a0,20(sp)
10005f78:	4501                	li	a0,0
10005f7a:	cc2a                	sw	a0,24(sp)
    #[rustc_never_returns_null_ptr]
    #[rustc_as_ptr]
    #[inline(always)]
    #[must_use]
    pub const fn as_ptr(&self) -> *const T {
        self as *const [T] as *const T
10005f7c:	d62e                	sw	a1,44(sp)
10005f7e:	0808                	addi	a0,sp,16
            // SAFETY:
            // allocated above with the capacity of `s`, and initialize to `s.len()` in
            // ptr::copy_to_non_overlapping below.
            unsafe {
                s.as_ptr().copy_to_nonoverlapping(v.as_mut_ptr(), s.len());
10005f80:	d82a                	sw	a0,48(sp)
        self.ptr.cast().as_non_null_ptr()
10005f82:	4552                	lw	a0,20(sp)
10005f84:	c62a                	sw	a0,12(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005f86:	da2a                	sw	a0,52(sp)
            if ::core::ub_checks::$kind() {
10005f88:	a009                	j	10005f8a <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
10005f8a:	4702                	lw	a4,0(sp)
10005f8c:	45b2                	lw	a1,12(sp)
10005f8e:	4522                	lw	a0,8(sp)
10005f90:	4685                	li	a3,1
                precondition_check($($arg,)*);
10005f92:	8636                	mv	a2,a3
10005f94:	00000097          	auipc	ra,0x0
10005f98:	7c6080e7          	jalr	1990(ra) # 1000675a <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
10005f9c:	a009                	j	10005f9e <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
10005f9e:	4602                	lw	a2,0(sp)
10005fa0:	45a2                	lw	a1,8(sp)
10005fa2:	4532                	lw	a0,12(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10005fa4:	00003097          	auipc	ra,0x3
10005fa8:	7c8080e7          	jalr	1992(ra) # 1000976c <memcpy>
10005fac:	4592                	lw	a1,4(sp)
10005fae:	4502                	lw	a0,0(sp)
10005fb0:	0810                	addi	a2,sp,16
                v.set_len(s.len());
10005fb2:	dc32                	sw	a2,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub unsafe fn set_len(&mut self, new_len: usize) {
        debug_assert!(new_len <= self.capacity());

        self.len = new_len;
10005fb4:	cc2a                	sw	a0,24(sp)
            }
            v
10005fb6:	4562                	lw	a0,24(sp)
10005fb8:	c588                	sw	a0,8(a1)
10005fba:	4552                	lw	a0,20(sp)
10005fbc:	c1c8                	sw	a0,4(a1)
10005fbe:	4542                	lw	a0,16(sp)
10005fc0:	c188                	sw	a0,0(a1)
        }
10005fc2:	50f2                	lw	ra,60(sp)
10005fc4:	6121                	addi	sp,sp,64
10005fc6:	8082                	ret

10005fc8 <alloc::alloc::alloc_zeroed>:
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10005fc8:	1101                	addi	sp,sp,-32
10005fca:	ce06                	sw	ra,28(sp)
10005fcc:	c02a                	sw	a0,0(sp)
10005fce:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10005fd0:	1000d537          	lui	a0,0x1000d
10005fd4:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10005fd8:	c62a                	sw	a0,12(sp)
10005fda:	a009                	j	10005fdc <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10005fdc:	1000d537          	lui	a0,0x1000d
10005fe0:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10005fe4:	4585                	li	a1,1
10005fe6:	4601                	li	a2,0
10005fe8:	00000097          	auipc	ra,0x0
10005fec:	ca0080e7          	jalr	-864(ra) # 10005c88 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10005ff0:	a009                	j	10005ff2 <alloc::alloc::alloc_zeroed+0x2a>
        intrinsics::volatile_load(src)
10005ff2:	1000d537          	lui	a0,0x1000d
10005ff6:	04154503          	lbu	a0,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
10005ffa:	00a109a3          	sb	a0,19(sp)
10005ffe:	858a                	mv	a1,sp
        __rust_alloc_zeroed(layout.size(), layout.align())
10006000:	ca2e                	sw	a1,20(sp)
        self.size
10006002:	4512                	lw	a0,4(sp)
10006004:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10006006:	4582                	lw	a1,0(sp)
10006008:	c42e                	sw	a1,8(sp)
1000600a:	45a2                	lw	a1,8(sp)
1000600c:	ffffc097          	auipc	ra,0xffffc
10006010:	af6080e7          	jalr	-1290(ra) # 10001b02 <__rust_alloc_zeroed>
}
10006014:	40f2                	lw	ra,28(sp)
10006016:	6105                	addi	sp,sp,32
10006018:	8082                	ret

1000601a <alloc::alloc::exchange_malloc>:
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
1000601a:	7179                	addi	sp,sp,-48
1000601c:	d606                	sw	ra,44(sp)
1000601e:	c02e                	sw	a1,0(sp)
10006020:	c22a                	sw	a0,4(sp)
10006022:	c82a                	sw	a0,16(sp)
10006024:	ca2e                	sw	a1,20(sp)
10006026:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10006028:	cc2a                	sw	a0,24(sp)
1000602a:	a009                	j	1000602c <alloc::alloc::exchange_malloc+0x12>
1000602c:	4582                	lw	a1,0(sp)
1000602e:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10006030:	00000097          	auipc	ra,0x0
10006034:	dbc080e7          	jalr	-580(ra) # 10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006038:	a009                	j	1000603a <alloc::alloc::exchange_malloc+0x20>
1000603a:	4612                	lw	a2,4(sp)
1000603c:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
1000603e:	ce2e                	sw	a1,28(sp)
10006040:	d032                	sw	a2,32(sp)
10006042:	4505                	li	a0,1
10006044:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10006046:	00000097          	auipc	ra,0x0
1000604a:	07e080e7          	jalr	126(ra) # 100060c4 <alloc::alloc::Global::alloc_impl>
1000604e:	c42a                	sw	a0,8(sp)
10006050:	c62e                	sw	a1,12(sp)
    match Global.allocate(layout) {
10006052:	4522                	lw	a0,8(sp)
10006054:	c909                	beqz	a0,10006066 <alloc::alloc::exchange_malloc+0x4c>
10006056:	a009                	j	10006058 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10006058:	4522                	lw	a0,8(sp)
1000605a:	45b2                	lw	a1,12(sp)
1000605c:	d22a                	sw	a0,36(sp)
1000605e:	d42e                	sw	a1,40(sp)
}
10006060:	50b2                	lw	ra,44(sp)
10006062:	6145                	addi	sp,sp,48
10006064:	8082                	ret
10006066:	4592                	lw	a1,4(sp)
10006068:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
1000606a:	00001097          	auipc	ra,0x1
1000606e:	e8c080e7          	jalr	-372(ra) # 10006ef6 <alloc::alloc::handle_alloc_error>

10006072 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10006072:	1101                	addi	sp,sp,-32
10006074:	ce06                	sw	ra,28(sp)
10006076:	c02a                	sw	a0,0(sp)
10006078:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
1000607a:	1000d537          	lui	a0,0x1000d
1000607e:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
10006082:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10006084:	a009                	j	10006086 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10006086:	1000d537          	lui	a0,0x1000d
1000608a:	04150513          	addi	a0,a0,65 # 1000d041 <__rust_no_alloc_shim_is_unstable>
1000608e:	4585                	li	a1,1
10006090:	4601                	li	a2,0
10006092:	00000097          	auipc	ra,0x0
10006096:	bf6080e7          	jalr	-1034(ra) # 10005c88 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
1000609a:	a009                	j	1000609c <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
1000609c:	1000d537          	lui	a0,0x1000d
100060a0:	04154503          	lbu	a0,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
100060a4:	00a109a3          	sb	a0,19(sp)
100060a8:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
100060aa:	ca2e                	sw	a1,20(sp)
        self.size
100060ac:	4512                	lw	a0,4(sp)
100060ae:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
100060b0:	4582                	lw	a1,0(sp)
100060b2:	c42e                	sw	a1,8(sp)
100060b4:	45a2                	lw	a1,8(sp)
100060b6:	ffffc097          	auipc	ra,0xffffc
100060ba:	9a2080e7          	jalr	-1630(ra) # 10001a58 <__rust_alloc>
}
100060be:	40f2                	lw	ra,28(sp)
100060c0:	6105                	addi	sp,sp,32
100060c2:	8082                	ret

100060c4 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
100060c4:	7175                	addi	sp,sp,-144
100060c6:	c706                	sw	ra,140(sp)
100060c8:	8736                	mv	a4,a3
100060ca:	ca3a                	sw	a4,20(sp)
100060cc:	ce2e                	sw	a1,28(sp)
100060ce:	d032                	sw	a2,32(sp)
100060d0:	de2a                	sw	a0,60(sp)
100060d2:	04d10123          	sb	a3,66(sp)
100060d6:	4501                	li	a0,0
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
100060d8:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
100060da:	c4aa                	sw	a0,72(sp)
100060dc:	0868                	addi	a0,sp,28
        match layout.size() {
100060de:	caaa                	sw	a0,84(sp)
        self.size
100060e0:	5502                	lw	a0,32(sp)
100060e2:	cc2a                	sw	a0,24(sp)
100060e4:	ccaa                	sw	a0,88(sp)
100060e6:	ed11                	bnez	a0,10006102 <alloc::alloc::Global::alloc_impl+0x3e>
100060e8:	a009                	j	100060ea <alloc::alloc::Global::alloc_impl+0x26>
100060ea:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
100060ec:	ceaa                	sw	a0,92(sp)
        NonNull::without_provenance(self.align.as_nonzero())
100060ee:	4572                	lw	a0,28(sp)
100060f0:	c62a                	sw	a0,12(sp)
100060f2:	85aa                	mv	a1,a0
100060f4:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
100060f6:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100060f8:	d2aa                	sw	a0,100(sp)
    aggregate_raw_ptr(data_pointer, metadata)
100060fa:	d4aa                	sw	a0,104(sp)
100060fc:	4501                	li	a0,0
100060fe:	d6aa                	sw	a0,108(sp)
10006100:	a029                	j	1000610a <alloc::alloc::Global::alloc_impl+0x46>
10006102:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10006104:	8905                	andi	a0,a0,1
10006106:	e915                	bnez	a0,1000613a <alloc::alloc::Global::alloc_impl+0x76>
10006108:	a00d                	j	1000612a <alloc::alloc::Global::alloc_impl+0x66>
1000610a:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
1000610c:	00001097          	auipc	ra,0x1
10006110:	996080e7          	jalr	-1642(ra) # 10006aa2 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10006114:	a009                	j	10006116 <alloc::alloc::Global::alloc_impl+0x52>
10006116:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10006118:	d22a                	sw	a0,36(sp)
1000611a:	4501                	li	a0,0
1000611c:	d42a                	sw	a0,40(sp)
1000611e:	a009                	j	10006120 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10006120:	5512                	lw	a0,36(sp)
10006122:	55a2                	lw	a1,40(sp)
10006124:	40ba                	lw	ra,140(sp)
10006126:	6149                	addi	sp,sp,144
10006128:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
1000612a:	4572                	lw	a0,28(sp)
1000612c:	5582                	lw	a1,32(sp)
1000612e:	00000097          	auipc	ra,0x0
10006132:	f44080e7          	jalr	-188(ra) # 10006072 <alloc::alloc::alloc>
10006136:	d62a                	sw	a0,44(sp)
10006138:	a809                	j	1000614a <alloc::alloc::Global::alloc_impl+0x86>
1000613a:	4572                	lw	a0,28(sp)
1000613c:	5582                	lw	a1,32(sp)
1000613e:	00000097          	auipc	ra,0x0
10006142:	e8a080e7          	jalr	-374(ra) # 10005fc8 <alloc::alloc::alloc_zeroed>
10006146:	d62a                	sw	a0,44(sp)
10006148:	a009                	j	1000614a <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
1000614a:	5532                	lw	a0,44(sp)
1000614c:	c42a                	sw	a0,8(sp)
1000614e:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10006150:	ed19                	bnez	a0,1000616e <alloc::alloc::Global::alloc_impl+0xaa>
10006152:	a009                	j	10006154 <alloc::alloc::Global::alloc_impl+0x90>
10006154:	4501                	li	a0,0
            None
10006156:	dc2a                	sw	a0,56(sp)
            None => Err(err),
10006158:	da2a                	sw	a0,52(sp)
            Err(e) => Err(From::from(e)),
1000615a:	1000a537          	lui	a0,0x1000a
1000615e:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10006162:	b4c50513          	addi	a0,a0,-1204
10006166:	4148                	lw	a0,4(a0)
10006168:	d22e                	sw	a1,36(sp)
1000616a:	d42a                	sw	a0,40(sp)
    }
1000616c:	bf55                	j	10006120 <alloc::alloc::Global::alloc_impl+0x5c>
1000616e:	a009                	j	10006170 <alloc::alloc::Global::alloc_impl+0xac>
10006170:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10006172:	00001097          	auipc	ra,0x1
10006176:	930080e7          	jalr	-1744(ra) # 10006aa2 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
1000617a:	a009                	j	1000617c <alloc::alloc::Global::alloc_impl+0xb8>
1000617c:	4562                	lw	a0,24(sp)
1000617e:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10006180:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10006182:	55e2                	lw	a1,56(sp)
10006184:	daae                	sw	a1,116(sp)
10006186:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10006188:	55d2                	lw	a1,52(sp)
1000618a:	dcae                	sw	a1,120(sp)
1000618c:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
1000618e:	55c2                	lw	a1,48(sp)
10006190:	c22e                	sw	a1,4(sp)
10006192:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10006194:	c12e                	sw	a1,128(sp)
10006196:	c32e                	sw	a1,132(sp)
10006198:	c52a                	sw	a0,136(sp)
1000619a:	a009                	j	1000619c <alloc::alloc::Global::alloc_impl+0xd8>
1000619c:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
1000619e:	00001097          	auipc	ra,0x1
100061a2:	904080e7          	jalr	-1788(ra) # 10006aa2 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100061a6:	a009                	j	100061a8 <alloc::alloc::Global::alloc_impl+0xe4>
100061a8:	4562                	lw	a0,24(sp)
100061aa:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
100061ac:	d22e                	sw	a1,36(sp)
100061ae:	d42a                	sw	a0,40(sp)
            },
100061b0:	bf85                	j	10006120 <alloc::alloc::Global::alloc_impl+0x5c>

100061b2 <alloc::raw_vec::RawVecInner<A>::deallocate>:
    /// This function deallocates the owned allocation, but does not update `ptr` or `cap` to
    /// prevent double-free or use-after-free. Essentially, do not do anything with the caller
    /// after this function returns.
    /// Ideally this function would take `self` by move, but it cannot because it exists to be
    /// called from a `Drop` impl.
    unsafe fn deallocate(&mut self, elem_layout: Layout) {
100061b2:	7179                	addi	sp,sp,-48
100061b4:	d606                	sw	ra,44(sp)
100061b6:	86b2                	mv	a3,a2
100061b8:	862e                	mv	a2,a1
100061ba:	85aa                	mv	a1,a0
100061bc:	c22e                	sw	a1,4(sp)
100061be:	ca2e                	sw	a1,20(sp)
100061c0:	cc32                	sw	a2,24(sp)
100061c2:	ce36                	sw	a3,28(sp)
100061c4:	0028                	addi	a0,sp,8
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
100061c6:	00000097          	auipc	ra,0x0
100061ca:	02e080e7          	jalr	46(ra) # 100061f4 <alloc::raw_vec::RawVecInner<A>::current_memory>
100061ce:	4532                	lw	a0,12(sp)
100061d0:	cd19                	beqz	a0,100061ee <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
100061d2:	a009                	j	100061d4 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
100061d4:	4512                	lw	a0,4(sp)
100061d6:	45a2                	lw	a1,8(sp)
100061d8:	d02e                	sw	a1,32(sp)
100061da:	4632                	lw	a2,12(sp)
100061dc:	46c2                	lw	a3,16(sp)
100061de:	d232                	sw	a2,36(sp)
100061e0:	d436                	sw	a3,40(sp)
            unsafe {
                self.alloc.deallocate(ptr, layout);
100061e2:	0521                	addi	a0,a0,8
100061e4:	00000097          	auipc	ra,0x0
100061e8:	2b4080e7          	jalr	692(ra) # 10006498 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
100061ec:	a009                	j	100061ee <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
            }
        }
    }
100061ee:	50b2                	lw	ra,44(sp)
100061f0:	6145                	addi	sp,sp,48
100061f2:	8082                	ret

100061f4 <alloc::raw_vec::RawVecInner<A>::current_memory>:
    fn current_memory(&self, elem_layout: Layout) -> Option<(NonNull<u8>, Layout)> {
100061f4:	7159                	addi	sp,sp,-112
100061f6:	d686                	sw	ra,108(sp)
100061f8:	c82e                	sw	a1,16(sp)
100061fa:	ca2a                	sw	a0,20(sp)
100061fc:	ce32                	sw	a2,28(sp)
100061fe:	d036                	sw	a3,32(sp)
10006200:	de2e                	sw	a1,60(sp)
10006202:	0868                	addi	a0,sp,28
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10006204:	c0aa                	sw	a0,64(sp)
        self.size
10006206:	5502                	lw	a0,32(sp)
10006208:	cc2a                	sw	a0,24(sp)
1000620a:	c2aa                	sw	a0,68(sp)
1000620c:	e511                	bnez	a0,10006218 <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
1000620e:	a009                	j	10006210 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006210:	45d2                	lw	a1,20(sp)
10006212:	4501                	li	a0,0
            None
10006214:	c1c8                	sw	a0,4(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10006216:	a839                	j	10006234 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
10006218:	4542                	lw	a0,16(sp)
1000621a:	4108                	lw	a0,0(a0)
1000621c:	c4aa                	sw	a0,72(sp)
1000621e:	e119                	bnez	a0,10006224 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10006220:	a009                	j	10006222 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10006222:	b7fd                	j	10006210 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006224:	4542                	lw	a0,16(sp)
10006226:	086c                	addi	a1,sp,28
                let alloc_size = elem_layout.size().unchecked_mul(self.cap.as_inner());
10006228:	c6ae                	sw	a1,76(sp)
1000622a:	4108                	lw	a0,0(a0)
1000622c:	c62a                	sw	a0,12(sp)
1000622e:	c8aa                	sw	a0,80(sp)

            #[inline]
            pub const fn as_inner(self) -> $int {
                // SAFETY: This is a transparent wrapper, so unwrapping it is sound
                // (Not using `.0` due to MCP#807.)
                unsafe { crate::mem::transmute(self) }
10006230:	caaa                	sw	a0,84(sp)
10006232:	a021                	j	1000623a <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
    }
10006234:	50b6                	lw	ra,108(sp)
10006236:	6165                	addi	sp,sp,112
10006238:	8082                	ret
1000623a:	4562                	lw	a0,24(sp)
1000623c:	45b2                	lw	a1,12(sp)
                precondition_check($($arg,)*);
1000623e:	00000097          	auipc	ra,0x0
10006242:	7a6080e7          	jalr	1958(ra) # 100069e4 <core::num::<impl usize>::unchecked_mul::precondition_check>
10006246:	45b2                	lw	a1,12(sp)
10006248:	4562                	lw	a0,24(sp)
                intrinsics::unchecked_mul(self, rhs)
1000624a:	02b50533          	mul	a0,a0,a1
1000624e:	d22a                	sw	a0,36(sp)
                let layout = Layout::from_size_align_unchecked(alloc_size, elem_layout.align());
10006250:	5512                	lw	a0,36(sp)
10006252:	ccaa                	sw	a0,88(sp)
10006254:	0868                	addi	a0,sp,28
10006256:	ceaa                	sw	a0,92(sp)
        self.align.as_usize()
10006258:	4572                	lw	a0,28(sp)
1000625a:	dc2a                	sw	a0,56(sp)
1000625c:	5562                	lw	a0,56(sp)
1000625e:	d42a                	sw	a0,40(sp)
            if ::core::ub_checks::$kind() {
10006260:	a009                	j	10006262 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
                precondition_check($($arg,)*);
10006262:	5512                	lw	a0,36(sp)
10006264:	55a2                	lw	a1,40(sp)
10006266:	00000097          	auipc	ra,0x0
1000626a:	b86080e7          	jalr	-1146(ra) # 10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000626e:	a009                	j	10006270 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
10006270:	45d2                	lw	a1,20(sp)
10006272:	46c2                	lw	a3,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10006274:	5622                	lw	a2,40(sp)
10006276:	5512                	lw	a0,36(sp)
10006278:	d0b2                	sw	a2,96(sp)
1000627a:	d2aa                	sw	a0,100(sp)
                Some((self.ptr.into(), layout))
1000627c:	42d4                	lw	a3,4(a3)
1000627e:	d4b6                	sw	a3,104(sp)
10006280:	d636                	sw	a3,44(sp)
10006282:	d832                	sw	a2,48(sp)
10006284:	da2a                	sw	a0,52(sp)
10006286:	5552                	lw	a0,52(sp)
10006288:	c588                	sw	a0,8(a1)
1000628a:	5542                	lw	a0,48(sp)
1000628c:	c1c8                	sw	a0,4(a1)
1000628e:	5532                	lw	a0,44(sp)
10006290:	c188                	sw	a0,0(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10006292:	b74d                	j	10006234 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

10006294 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
    fn try_allocate_in(
10006294:	7115                	addi	sp,sp,-224
10006296:	cf86                	sw	ra,220(sp)
10006298:	87b2                	mv	a5,a2
1000629a:	862e                	mv	a2,a1
1000629c:	c632                	sw	a2,12(sp)
1000629e:	c82a                	sw	a0,16(sp)
100062a0:	1000a537          	lui	a0,0x1000a
100062a4:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
100062a8:	b4c50513          	addi	a0,a0,-1204
100062ac:	4148                	lw	a0,4(a0)
100062ae:	00f10b23          	sb	a5,22(sp)
100062b2:	cc36                	sw	a3,24(sp)
100062b4:	ce3a                	sw	a4,28(sp)
100062b6:	d6b2                	sw	a2,108(sp)
    fn into(self) -> U {
100062b8:	dcae                	sw	a1,120(sp)
100062ba:	deaa                	sw	a0,124(sp)
    reason = "Uncertain how much info should be exposed",
    issue = "48043"
)]
impl From<TryReserveErrorKind> for TryReserveError {
    #[inline]
    fn from(kind: TryReserveErrorKind) -> Self {
100062bc:	c12e                	sw	a1,128(sp)
100062be:	c32a                	sw	a0,132(sp)
100062c0:	c52e                	sw	a1,136(sp)
100062c2:	c72a                	sw	a0,140(sp)
100062c4:	c92e                	sw	a1,144(sp)
100062c6:	cb2a                	sw	a0,148(sp)
        let layout = match layout_array(capacity, elem_layout) {
100062c8:	45e2                	lw	a1,24(sp)
100062ca:	4572                	lw	a0,28(sp)
100062cc:	da2e                	sw	a1,52(sp)
100062ce:	dc2a                	sw	a0,56(sp)
100062d0:	08e8                	addi	a0,sp,92
100062d2:	184c                	addi	a1,sp,52
    }
}

#[inline]
fn layout_array(cap: usize, elem_layout: Layout) -> Result<Layout, TryReserveError> {
    elem_layout.repeat(cap).map(|(layout, _pad)| layout).map_err(|_| CapacityOverflow.into())
100062d4:	00000097          	auipc	ra,0x0
100062d8:	b50080e7          	jalr	-1200(ra) # 10005e24 <core::alloc::layout::Layout::repeat>
        match self {
100062dc:	4576                	lw	a0,92(sp)
100062de:	cd1d                	beqz	a0,1000631c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
100062e0:	a009                	j	100062e2 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
            Ok(t) => Ok(op(t)),
100062e2:	45f6                	lw	a1,92(sp)
100062e4:	5506                	lw	a0,96(sp)
100062e6:	cd2e                	sw	a1,152(sp)
100062e8:	cf2a                	sw	a0,156(sp)
100062ea:	5616                	lw	a2,100(sp)
100062ec:	d132                	sw	a2,160(sp)
100062ee:	caae                	sw	a1,84(sp)
100062f0:	ccaa                	sw	a0,88(sp)
            Ok(t) => Ok(t),
100062f2:	45d6                	lw	a1,84(sp)
100062f4:	4566                	lw	a0,88(sp)
100062f6:	d32e                	sw	a1,164(sp)
100062f8:	d52a                	sw	a0,168(sp)
100062fa:	d62e                	sw	a1,44(sp)
100062fc:	d82a                	sw	a0,48(sp)
100062fe:	4501                	li	a0,0
10006300:	d42a                	sw	a0,40(sp)
            Ok(layout) => layout,
10006302:	55b2                	lw	a1,44(sp)
10006304:	c22e                	sw	a1,4(sp)
10006306:	5542                	lw	a0,48(sp)
10006308:	c42a                	sw	a0,8(sp)
1000630a:	d72e                	sw	a1,172(sp)
1000630c:	d92a                	sw	a0,176(sp)
1000630e:	d02e                	sw	a1,32(sp)
10006310:	d22a                	sw	a0,36(sp)
10006312:	100c                	addi	a1,sp,32
        if layout.size() == 0 {
10006314:	db2e                	sw	a1,180(sp)
        self.size
10006316:	dd2a                	sw	a0,184(sp)
10006318:	c505                	beqz	a0,10006340 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
1000631a:	a83d                	j	10006358 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
1000631c:	45c2                	lw	a1,16(sp)
            Err(e) => Err(e),
1000631e:	1000a637          	lui	a2,0x1000a
10006322:	b4c62703          	lw	a4,-1204(a2) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10006326:	b4c60513          	addi	a0,a2,-1204
1000632a:	4154                	lw	a3,4(a0)
1000632c:	caba                	sw	a4,84(sp)
1000632e:	ccb6                	sw	a3,88(sp)
            Err(_) => return Err(CapacityOverflow.into()),
10006330:	b4c62603          	lw	a2,-1204(a2)
10006334:	4148                	lw	a0,4(a0)
10006336:	c1d0                	sw	a2,4(a1)
10006338:	c588                	sw	a0,8(a1)
1000633a:	4505                	li	a0,1
1000633c:	c188                	sw	a0,0(a1)
    }
1000633e:	a0c1                	j	100063fe <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10006340:	45c2                	lw	a1,16(sp)
10006342:	0828                	addi	a0,sp,24
            return Ok(Self::new_in(alloc, elem_layout.align()));
10006344:	df2a                	sw	a0,188(sp)
        self.align.as_usize()
10006346:	4562                	lw	a0,24(sp)
10006348:	d4aa                	sw	a0,104(sp)
1000634a:	5626                	lw	a2,104(sp)
1000634c:	c1b2                	sw	a2,192(sp)
1000634e:	4501                	li	a0,0
10006350:	c1c8                	sw	a0,4(a1)
10006352:	c590                	sw	a2,8(a1)
10006354:	c188                	sw	a0,0(a1)
    }
10006356:	a039                	j	10006364 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10006358:	4522                	lw	a0,8(sp)
1000635a:	100c                	addi	a1,sp,32
        if let Err(err) = alloc_guard(layout.size()) {
1000635c:	c3ae                	sw	a1,196(sp)
    if usize::BITS < 64 && alloc_size > isize::MAX as usize {
1000635e:	00054b63          	bltz	a0,10006374 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
10006362:	a021                	j	1000636a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
    }
10006364:	40fe                	lw	ra,220(sp)
10006366:	612d                	addi	sp,sp,224
10006368:	8082                	ret
        let result = match init {
1000636a:	01614503          	lbu	a0,22(sp)
1000636e:	8905                	andi	a0,a0,1
10006370:	c50d                	beqz	a0,1000639a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
10006372:	a83d                	j	100063b0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
10006374:	45c2                	lw	a1,16(sp)
        Err(CapacityOverflow.into())
10006376:	1000a537          	lui	a0,0x1000a
1000637a:	b4c52603          	lw	a2,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
1000637e:	b4c50513          	addi	a0,a0,-1204
10006382:	4148                	lw	a0,4(a0)
10006384:	de32                	sw	a2,60(sp)
10006386:	c0aa                	sw	a0,64(sp)
        if let Err(err) = alloc_guard(layout.size()) {
10006388:	5672                	lw	a2,60(sp)
1000638a:	4506                	lw	a0,64(sp)
1000638c:	cbb2                	sw	a2,212(sp)
1000638e:	cdaa                	sw	a0,216(sp)
            return Err(err);
10006390:	c1d0                	sw	a2,4(a1)
10006392:	c588                	sw	a0,8(a1)
10006394:	4505                	li	a0,1
10006396:	c188                	sw	a0,0(a1)
10006398:	a095                	j	100063fc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
1000639a:	4622                	lw	a2,8(sp)
1000639c:	4592                	lw	a1,4(sp)
1000639e:	01710513          	addi	a0,sp,23
            AllocInit::Uninitialized => alloc.allocate(layout),
100063a2:	00000097          	auipc	ra,0x0
100063a6:	154080e7          	jalr	340(ra) # 100064f6 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
100063aa:	c2aa                	sw	a0,68(sp)
100063ac:	c4ae                	sw	a1,72(sp)
100063ae:	a821                	j	100063c6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
100063b0:	4622                	lw	a2,8(sp)
100063b2:	4592                	lw	a1,4(sp)
100063b4:	01710513          	addi	a0,sp,23
            AllocInit::Zeroed => alloc.allocate_zeroed(layout),
100063b8:	00000097          	auipc	ra,0x0
100063bc:	124080e7          	jalr	292(ra) # 100064dc <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
100063c0:	c2aa                	sw	a0,68(sp)
100063c2:	c4ae                	sw	a1,72(sp)
100063c4:	a009                	j	100063c6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
        let ptr = match result {
100063c6:	4516                	lw	a0,68(sp)
100063c8:	cd11                	beqz	a0,100063e4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
100063ca:	a009                	j	100063cc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
100063cc:	45c2                	lw	a1,16(sp)
100063ce:	4632                	lw	a2,12(sp)
            Ok(ptr) => ptr,
100063d0:	4516                	lw	a0,68(sp)
100063d2:	46a6                	lw	a3,72(sp)
100063d4:	c5aa                	sw	a0,200(sp)
100063d6:	c7b6                	sw	a3,204(sp)
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
100063d8:	c9aa                	sw	a0,208(sp)
        Ok(Self {
100063da:	c1d0                	sw	a2,4(a1)
100063dc:	c588                	sw	a0,8(a1)
100063de:	4501                	li	a0,0
100063e0:	c188                	sw	a0,0(a1)
    }
100063e2:	b749                	j	10006364 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
100063e4:	45c2                	lw	a1,16(sp)
100063e6:	4522                	lw	a0,8(sp)
100063e8:	4612                	lw	a2,4(sp)
            Err(_) => return Err(AllocError { layout, non_exhaustive: () }.into()),
100063ea:	c6b2                	sw	a2,76(sp)
100063ec:	c8aa                	sw	a0,80(sp)
        Self { kind }
100063ee:	4636                	lw	a2,76(sp)
100063f0:	4546                	lw	a0,80(sp)
100063f2:	c1d0                	sw	a2,4(a1)
100063f4:	c588                	sw	a0,8(a1)
100063f6:	4505                	li	a0,1
100063f8:	c188                	sw	a0,0(a1)
100063fa:	a009                	j	100063fc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
    }
100063fc:	a009                	j	100063fe <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
100063fe:	b79d                	j	10006364 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

10006400 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
    fn with_capacity_in(capacity: usize, alloc: A, elem_layout: Layout) -> Self {
10006400:	7159                	addi	sp,sp,-112
10006402:	d686                	sw	ra,108(sp)
10006404:	c436                	sw	a3,8(sp)
10006406:	8732                	mv	a4,a2
10006408:	c63a                	sw	a4,12(sp)
1000640a:	86ae                	mv	a3,a1
1000640c:	c836                	sw	a3,16(sp)
1000640e:	85aa                	mv	a1,a0
10006410:	ca2e                	sw	a1,20(sp)
10006412:	dc2e                	sw	a1,56(sp)
10006414:	c0b6                	sw	a3,64(sp)
10006416:	c2ba                	sw	a4,68(sp)
10006418:	4601                	li	a2,0
    fn needs_to_grow(&self, len: usize, additional: usize, elem_layout: Layout) -> bool {
1000641a:	c4b2                	sw	a2,72(sp)
        pub const fn wrapping_sub(self, rhs: Self) -> Self {
1000641c:	c6b2                	sw	a2,76(sp)
1000641e:	0828                	addi	a0,sp,24
        match Self::try_allocate_in(capacity, AllocInit::Uninitialized, alloc, elem_layout) {
10006420:	00000097          	auipc	ra,0x0
10006424:	e74080e7          	jalr	-396(ra) # 10006294 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
10006428:	4562                	lw	a0,24(sp)
1000642a:	e10d                	bnez	a0,1000644c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
1000642c:	a009                	j	1000642e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
1000642e:	4532                	lw	a0,12(sp)
10006430:	45c2                	lw	a1,16(sp)
            Ok(this) => {
10006432:	46f2                	lw	a3,28(sp)
10006434:	5602                	lw	a2,32(sp)
10006436:	d236                	sw	a3,36(sp)
10006438:	d432                	sw	a2,40(sp)
1000643a:	1050                	addi	a2,sp,36
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
1000643c:	c8b2                	sw	a2,80(sp)
1000643e:	d62e                	sw	a1,44(sp)
10006440:	d82a                	sw	a0,48(sp)
10006442:	106c                	addi	a1,sp,44
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10006444:	caae                	sw	a1,84(sp)
        self.size
10006446:	ccaa                	sw	a0,88(sp)
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
10006448:	c919                	beqz	a0,1000645e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
1000644a:	a829                	j	10006464 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
1000644c:	4622                	lw	a2,8(sp)
            Err(err) => handle_error(err),
1000644e:	4572                	lw	a0,28(sp)
10006450:	5582                	lw	a1,32(sp)
10006452:	d2aa                	sw	a0,100(sp)
10006454:	d4ae                	sw	a1,104(sp)
10006456:	00001097          	auipc	ra,0x1
1000645a:	a84080e7          	jalr	-1404(ra) # 10006eda <alloc::raw_vec::handle_error>
1000645e:	557d                	li	a0,-1
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
10006460:	da2a                	sw	a0,52(sp)
10006462:	a029                	j	1000646c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
10006464:	5512                	lw	a0,36(sp)
10006466:	ceaa                	sw	a0,92(sp)
10006468:	da2a                	sw	a0,52(sp)
1000646a:	a009                	j	1000646c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
1000646c:	45d2                	lw	a1,20(sp)
            intrinsics::wrapping_sub(self, rhs)
1000646e:	5552                	lw	a0,52(sp)
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10006470:	00b53533          	sltu	a0,a0,a1
10006474:	00154513          	xori	a0,a0,1
10006478:	c22a                	sw	a0,4(sp)
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
1000647a:	06a101a3          	sb	a0,99(sp)
            if ::core::ub_checks::$kind() {
1000647e:	a009                	j	10006480 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
10006480:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10006482:	8905                	andi	a0,a0,1
10006484:	00000097          	auipc	ra,0x0
10006488:	63e080e7          	jalr	1598(ra) # 10006ac2 <core::hint::assert_unchecked::precondition_check>
1000648c:	a009                	j	1000648e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
                this
1000648e:	5512                	lw	a0,36(sp)
10006490:	55a2                	lw	a1,40(sp)
    }
10006492:	50b6                	lw	ra,108(sp)
10006494:	6165                	addi	sp,sp,112
10006496:	8082                	ret

10006498 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
10006498:	7139                	addi	sp,sp,-64
1000649a:	de06                	sw	ra,60(sp)
1000649c:	c42e                	sw	a1,8(sp)
1000649e:	c832                	sw	a2,16(sp)
100064a0:	ca36                	sw	a3,20(sp)
100064a2:	d22a                	sw	a0,36(sp)
100064a4:	d42e                	sw	a1,40(sp)
100064a6:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
100064a8:	d62a                	sw	a0,44(sp)
100064aa:	4552                	lw	a0,20(sp)
100064ac:	c62a                	sw	a0,12(sp)
100064ae:	e509                	bnez	a0,100064b8 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
100064b0:	a009                	j	100064b2 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
100064b2:	50f2                	lw	ra,60(sp)
100064b4:	6121                	addi	sp,sp,64
100064b6:	8082                	ret
100064b8:	45b2                	lw	a1,12(sp)
100064ba:	4522                	lw	a0,8(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100064bc:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
100064be:	46c2                	lw	a3,16(sp)
100064c0:	4652                	lw	a2,20(sp)
100064c2:	cc36                	sw	a3,24(sp)
100064c4:	ce32                	sw	a2,28(sp)
100064c6:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
100064c8:	da32                	sw	a2,52(sp)
100064ca:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
100064cc:	4642                	lw	a2,16(sp)
100064ce:	d032                	sw	a2,32(sp)
100064d0:	5602                	lw	a2,32(sp)
100064d2:	ffffb097          	auipc	ra,0xffffb
100064d6:	5b2080e7          	jalr	1458(ra) # 10001a84 <__rust_dealloc>
        if layout.size() != 0 {
100064da:	bfe1                	j	100064b2 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

100064dc <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
100064dc:	1141                	addi	sp,sp,-16
100064de:	c606                	sw	ra,12(sp)
100064e0:	c02a                	sw	a0,0(sp)
100064e2:	c22e                	sw	a1,4(sp)
100064e4:	c432                	sw	a2,8(sp)
100064e6:	4685                	li	a3,1
        self.alloc_impl(layout, true)
100064e8:	00000097          	auipc	ra,0x0
100064ec:	bdc080e7          	jalr	-1060(ra) # 100060c4 <alloc::alloc::Global::alloc_impl>
    }
100064f0:	40b2                	lw	ra,12(sp)
100064f2:	0141                	addi	sp,sp,16
100064f4:	8082                	ret

100064f6 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
100064f6:	1141                	addi	sp,sp,-16
100064f8:	c606                	sw	ra,12(sp)
100064fa:	c02a                	sw	a0,0(sp)
100064fc:	c22e                	sw	a1,4(sp)
100064fe:	c432                	sw	a2,8(sp)
10006500:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10006502:	00000097          	auipc	ra,0x0
10006506:	bc2080e7          	jalr	-1086(ra) # 100060c4 <alloc::alloc::Global::alloc_impl>
    }
1000650a:	40b2                	lw	ra,12(sp)
1000650c:	0141                	addi	sp,sp,16
1000650e:	8082                	ret

10006510 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
    }
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T, A: Allocator> Drop for Vec<T, A> {
    fn drop(&mut self) {
10006510:	1101                	addi	sp,sp,-32
10006512:	ca2a                	sw	a0,20(sp)
        self.ptr.cast().as_non_null_ptr()
10006514:	414c                	lw	a1,4(a0)
10006516:	cc2e                	sw	a1,24(sp)
        unsafe {
            // use drop for [T]
            // use a raw slice to refer to the elements of the vector as weakest necessary type;
            // could avoid questions of validity in certain cases
            ptr::drop_in_place(ptr::slice_from_raw_parts_mut(self.as_mut_ptr(), self.len))
10006518:	4508                	lw	a0,8(a0)
1000651a:	c62a                	sw	a0,12(sp)
1000651c:	ce2a                	sw	a0,28(sp)
1000651e:	4501                	li	a0,0
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10006520:	c82a                	sw	a0,16(sp)
10006522:	a009                	j	10006524 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
10006524:	45b2                	lw	a1,12(sp)
10006526:	4542                	lw	a0,16(sp)
10006528:	00b50763          	beq	a0,a1,10006536 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
1000652c:	a009                	j	1000652e <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
1000652e:	4542                	lw	a0,16(sp)
10006530:	0505                	addi	a0,a0,1
10006532:	c82a                	sw	a0,16(sp)
10006534:	bfc5                	j	10006524 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
        }
        // RawVec handles deallocation
    }
10006536:	6105                	addi	sp,sp,32
10006538:	8082                	ret

1000653a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
1000653a:	1141                	addi	sp,sp,-16
1000653c:	c606                	sw	ra,12(sp)
1000653e:	c42a                	sw	a0,8(sp)
10006540:	4605                	li	a2,1
        unsafe { self.inner.deallocate(T::LAYOUT) }
10006542:	85b2                	mv	a1,a2
10006544:	00000097          	auipc	ra,0x0
10006548:	c6e080e7          	jalr	-914(ra) # 100061b2 <alloc::raw_vec::RawVecInner<A>::deallocate>
    }
1000654c:	40b2                	lw	ra,12(sp)
1000654e:	0141                	addi	sp,sp,16
10006550:	8082                	ret

10006552 <freertos_rust::task::TaskPriority::to_freertos>:
    fn to_freertos(&self) -> FreeRtosUBaseType {
10006552:	1141                	addi	sp,sp,-16
10006554:	c62a                	sw	a0,12(sp)
        self.0 as FreeRtosUBaseType
10006556:	00054503          	lbu	a0,0(a0)
    }
1000655a:	0141                	addi	sp,sp,16
1000655c:	8082                	ret

1000655e <freertos_rust::task::TaskBuilder::name>:
    pub fn name(&mut self, name: &str) -> &mut Self {
1000655e:	1101                	addi	sp,sp,-32
10006560:	ce06                	sw	ra,28(sp)
10006562:	c02a                	sw	a0,0(sp)
10006564:	c82a                	sw	a0,16(sp)
10006566:	ca2e                	sw	a1,20(sp)
10006568:	cc32                	sw	a2,24(sp)
        self.task_name = name.into();
1000656a:	1000b6b7          	lui	a3,0x1000b
1000656e:	f3868693          	addi	a3,a3,-200 # 1000af38 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.38>
10006572:	0048                	addi	a0,sp,4
10006574:	00000097          	auipc	ra,0x0
10006578:	9bc080e7          	jalr	-1604(ra) # 10005f30 <<T as core::convert::Into<U>>::into>
1000657c:	4502                	lw	a0,0(sp)
1000657e:	00000097          	auipc	ra,0x0
10006582:	4dc080e7          	jalr	1244(ra) # 10006a5a <core::ptr::drop_in_place<alloc::string::String>>
10006586:	4502                	lw	a0,0(sp)
10006588:	45b2                	lw	a1,12(sp)
1000658a:	c50c                	sw	a1,8(a0)
1000658c:	45a2                	lw	a1,8(sp)
1000658e:	c14c                	sw	a1,4(a0)
10006590:	4592                	lw	a1,4(sp)
10006592:	c10c                	sw	a1,0(a0)
    }
10006594:	40f2                	lw	ra,28(sp)
10006596:	6105                	addi	sp,sp,32
10006598:	8082                	ret

1000659a <freertos_rust::task::Task::new>:
    pub fn new() -> TaskBuilder {
1000659a:	1101                	addi	sp,sp,-32
1000659c:	ce06                	sw	ra,28(sp)
1000659e:	c62a                	sw	a0,12(sp)
            task_name: "rust_task".into(),
100065a0:	1000b5b7          	lui	a1,0x1000b
100065a4:	f4858593          	addi	a1,a1,-184 # 1000af48 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.39>
100065a8:	1000b6b7          	lui	a3,0x1000b
100065ac:	f5468693          	addi	a3,a3,-172 # 1000af54 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.40>
100065b0:	0808                	addi	a0,sp,16
100065b2:	4625                	li	a2,9
100065b4:	00000097          	auipc	ra,0x0
100065b8:	97c080e7          	jalr	-1668(ra) # 10005f30 <<T as core::convert::Into<U>>::into>
100065bc:	45b2                	lw	a1,12(sp)
        TaskBuilder {
100065be:	4562                	lw	a0,24(sp)
100065c0:	c588                	sw	a0,8(a1)
100065c2:	4552                	lw	a0,20(sp)
100065c4:	c1c8                	sw	a0,4(a1)
100065c6:	4542                	lw	a0,16(sp)
100065c8:	c188                	sw	a0,0(a1)
100065ca:	40000513          	li	a0,1024
100065ce:	00a59623          	sh	a0,12(a1)
100065d2:	4505                	li	a0,1
100065d4:	00a58723          	sb	a0,14(a1)
    }
100065d8:	40f2                	lw	ra,28(sp)
100065da:	6105                	addi	sp,sp,32
100065dc:	8082                	ret

100065de <freertos_rust::task::Task::spawn_inner>:
    unsafe fn spawn_inner<'a>(
100065de:	7119                	addi	sp,sp,-128
100065e0:	de86                	sw	ra,124(sp)
100065e2:	cc3e                	sw	a5,24(sp)
100065e4:	ce3a                	sw	a4,28(sp)
100065e6:	ca36                	sw	a3,20(sp)
100065e8:	c632                	sw	a2,12(sp)
100065ea:	c42e                	sw	a1,8(sp)
100065ec:	c22a                	sw	a0,4(sp)
100065ee:	030103a3          	sb	a6,39(sp)
100065f2:	da2e                	sw	a1,52(sp)
100065f4:	dc32                	sw	a2,56(sp)
100065f6:	de36                	sw	a3,60(sp)
100065f8:	c0ba                	sw	a4,64(sp)
100065fa:	04f11323          	sh	a5,70(sp)
100065fe:	daae                	sw	a1,116(sp)
10006600:	dcb2                	sw	a2,120(sp)
10006602:	4521                	li	a0,8
10006604:	4591                	li	a1,4
        return box_new(x);
10006606:	00000097          	auipc	ra,0x0
1000660a:	a14080e7          	jalr	-1516(ra) # 1000601a <alloc::alloc::exchange_malloc>
1000660e:	45a2                	lw	a1,8(sp)
10006610:	4632                	lw	a2,12(sp)
10006612:	4772                	lw	a4,28(sp)
10006614:	46d2                	lw	a3,20(sp)
10006616:	c10c                	sw	a1,0(a0)
10006618:	c150                	sw	a2,4(a0)
        let f = Box::new(f);
1000661a:	d42a                	sw	a0,40(sp)
        let param_ptr = &*f as *const _ as *mut _;
1000661c:	5522                	lw	a0,40(sp)
1000661e:	c82a                	sw	a0,16(sp)
10006620:	c4aa                	sw	a0,72(sp)
10006622:	d2b6                	sw	a3,100(sp)
10006624:	d4ba                	sw	a4,104(sp)
            let name = name.as_bytes();
10006626:	c6b6                	sw	a3,76(sp)
10006628:	c8ba                	sw	a4,80(sp)
            let name_len = name.len();
1000662a:	caba                	sw	a4,84(sp)
1000662c:	4501                	li	a0,0
            let mut task_handle = core::ptr::null();
1000662e:	d62a                	sw	a0,44(sp)
10006630:	d6b6                	sw	a3,108(sp)
10006632:	d8ba                	sw	a4,112(sp)
10006634:	02710513          	addi	a0,sp,39
                priority.to_freertos(),
10006638:	00000097          	auipc	ra,0x0
1000663c:	f1a080e7          	jalr	-230(ra) # 10006552 <freertos_rust::task::TaskPriority::to_freertos>
10006640:	45c2                	lw	a1,16(sp)
10006642:	4652                	lw	a2,20(sp)
10006644:	4762                	lw	a4,24(sp)
10006646:	87aa                	mv	a5,a0
10006648:	4572                	lw	a0,28(sp)
            let ret = freertos_rs_spawn_task(
1000664a:	0ff57693          	zext.b	a3,a0
1000664e:	10006537          	lui	a0,0x10006
10006652:	6b650513          	addi	a0,a0,1718 # 100066b6 <freertos_rust::task::Task::spawn_inner::thread_start>
10006656:	02c10813          	addi	a6,sp,44
1000665a:	fffff097          	auipc	ra,0xfffff
1000665e:	e94080e7          	jalr	-364(ra) # 100054ee <freertos_rs_spawn_task>
10006662:	ccaa                	sw	a0,88(sp)
            (ret == 0, task_handle)
10006664:	00153613          	seqz	a2,a0
10006668:	55b2                	lw	a1,44(sp)
1000666a:	d02e                	sw	a1,32(sp)
        let (success, task_handle) = {
1000666c:	04c10fa3          	sb	a2,95(sp)
10006670:	d0ae                	sw	a1,96(sp)
        if success {
10006672:	c11d                	beqz	a0,10006698 <freertos_rust::task::Task::spawn_inner+0xba>
10006674:	a009                	j	10006676 <freertos_rust::task::Task::spawn_inner+0x98>
10006676:	4592                	lw	a1,4(sp)
10006678:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
1000667a:	02a109a3          	sb	a0,51(sp)
1000667e:	03314503          	lbu	a0,51(sp)
10006682:	00a580a3          	sb	a0,1(a1)
10006686:	4505                	li	a0,1
10006688:	00a58023          	sb	a0,0(a1)
1000668c:	1028                	addi	a0,sp,40
    }
1000668e:	00000097          	auipc	ra,0x0
10006692:	3aa080e7          	jalr	938(ra) # 10006a38 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>
10006696:	a829                	j	100066b0 <freertos_rust::task::Task::spawn_inner+0xd2>
            mem::forget(f);
10006698:	5522                	lw	a0,40(sp)
1000669a:	00000097          	auipc	ra,0x0
1000669e:	342080e7          	jalr	834(ra) # 100069dc <core::mem::forget>
100066a2:	5502                	lw	a0,32(sp)
100066a4:	4592                	lw	a1,4(sp)
        Ok(Task { task_handle })
100066a6:	c1c8                	sw	a0,4(a1)
100066a8:	4501                	li	a0,0
100066aa:	00a58023          	sb	a0,0(a1)
    }
100066ae:	a009                	j	100066b0 <freertos_rust::task::Task::spawn_inner+0xd2>
100066b0:	50f6                	lw	ra,124(sp)
100066b2:	6109                	addi	sp,sp,128
100066b4:	8082                	ret

100066b6 <freertos_rust::task::Task::spawn_inner::thread_start>:
        extern "C" fn thread_start(main: *mut c_void) -> *mut c_void {
100066b6:	1101                	addi	sp,sp,-32
100066b8:	ce06                	sw	ra,28(sp)
100066ba:	ca2a                	sw	a0,20(sp)
                    let b = Box::from_raw(main as *mut Box<dyn FnOnce(Task)>);
100066bc:	00000097          	auipc	ra,0x0
100066c0:	428080e7          	jalr	1064(ra) # 10006ae4 <alloc::boxed::Box<T>::from_raw>
100066c4:	c62a                	sw	a0,12(sp)
100066c6:	cc2a                	sw	a0,24(sp)
                        task_handle: freertos_rs_get_current_task(),
100066c8:	fffff097          	auipc	ra,0xfffff
100066cc:	ff0080e7          	jalr	-16(ra) # 100056b8 <freertos_rs_get_current_task>
100066d0:	85aa                	mv	a1,a0
100066d2:	4532                	lw	a0,12(sp)
                    b(Task {
100066d4:	00000097          	auipc	ra,0x0
100066d8:	520080e7          	jalr	1312(ra) # 10006bf4 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
100066dc:	4501                	li	a0,0
100066de:	c82a                	sw	a0,16(sp)
                freertos_rs_delete_task(0 as *const _);
100066e0:	fffff097          	auipc	ra,0xfffff
100066e4:	ec4080e7          	jalr	-316(ra) # 100055a4 <freertos_rs_delete_task>
100066e8:	4542                	lw	a0,16(sp)
        }
100066ea:	40f2                	lw	ra,28(sp)
100066ec:	6105                	addi	sp,sp,32
100066ee:	8082                	ret

100066f0 <freertos_rust::task::FreeRtosUtils::start_scheduler>:
            freertos_rs_invoke_configASSERT();
        }
    }
    pub fn start_scheduler() -> ! {
        unsafe {
            freertos_rs_vTaskStartScheduler();
100066f0:	fffff097          	auipc	ra,0xfffff
100066f4:	d76080e7          	jalr	-650(ra) # 10005466 <freertos_rs_vTaskStartScheduler>

100066f8 <<freertos_rust::units::FreeRtosTimeUnitsShimmed as freertos_rust::units::FreeRtosTimeUnits>::get_tick_period_ms>:
    fn get_tick_period_ms() -> u32 {
100066f8:	1141                	addi	sp,sp,-16
100066fa:	c606                	sw	ra,12(sp)
        unsafe { freertos_rs_get_portTICK_PERIOD_MS() }
100066fc:	fffff097          	auipc	ra,0xfffff
10006700:	ddc080e7          	jalr	-548(ra) # 100054d8 <freertos_rs_get_portTICK_PERIOD_MS>
    }
10006704:	40b2                	lw	ra,12(sp)
10006706:	0141                	addi	sp,sp,16
10006708:	8082                	ret

1000670a <freertos_rust::units::DurationImpl<T>::ms>:
    pub fn ms(milliseconds: u32) -> Self {
1000670a:	1141                	addi	sp,sp,-16
1000670c:	c606                	sw	ra,12(sp)
1000670e:	c02a                	sw	a0,0(sp)
10006710:	c42a                	sw	a0,8(sp)
        Self::ticks(milliseconds / T::get_tick_period_ms())
10006712:	00000097          	auipc	ra,0x0
10006716:	fe6080e7          	jalr	-26(ra) # 100066f8 <<freertos_rust::units::FreeRtosTimeUnitsShimmed as freertos_rust::units::FreeRtosTimeUnits>::get_tick_period_ms>
1000671a:	85aa                	mv	a1,a0
1000671c:	c22e                	sw	a1,4(sp)
1000671e:	cd09                	beqz	a0,10006738 <freertos_rust::units::DurationImpl<T>::ms+0x2e>
10006720:	a009                	j	10006722 <freertos_rust::units::DurationImpl<T>::ms+0x18>
10006722:	4502                	lw	a0,0(sp)
10006724:	4592                	lw	a1,4(sp)
10006726:	02b55533          	divu	a0,a0,a1
1000672a:	00000097          	auipc	ra,0x0
1000672e:	01e080e7          	jalr	30(ra) # 10006748 <freertos_rust::units::DurationImpl<T>::ticks>
    }
10006732:	40b2                	lw	ra,12(sp)
10006734:	0141                	addi	sp,sp,16
10006736:	8082                	ret
        Self::ticks(milliseconds / T::get_tick_period_ms())
10006738:	1000b537          	lui	a0,0x1000b
1000673c:	fc850513          	addi	a0,a0,-56 # 1000afc8 <.Lanon.7cbe00fed61cecf7762f29784ec3a17d.77>
10006740:	00003097          	auipc	ra,0x3
10006744:	aae080e7          	jalr	-1362(ra) # 100091ee <core::panicking::panic_const::panic_const_div_by_zero>

10006748 <freertos_rust::units::DurationImpl<T>::ticks>:
    pub fn ticks(ticks: u32) -> Self {
10006748:	1141                	addi	sp,sp,-16
1000674a:	c62a                	sw	a0,12(sp)
    }
1000674c:	0141                	addi	sp,sp,16
1000674e:	8082                	ret

10006750 <<freertos_rust::units::DurationImpl<T> as freertos_rust::units::DurationTicks>::to_ticks>:

impl<T> DurationTicks for DurationImpl<T>
where
    T: FreeRtosTimeUnits + Copy,
{
    fn to_ticks(&self) -> FreeRtosTickType {
10006750:	1141                	addi	sp,sp,-16
10006752:	c62a                	sw	a0,12(sp)
        self.ticks
10006754:	4108                	lw	a0,0(a0)
    }
10006756:	0141                	addi	sp,sp,16
10006758:	8082                	ret

1000675a <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000675a:	7135                	addi	sp,sp,-160
1000675c:	cf06                	sw	ra,156(sp)
1000675e:	ca3a                	sw	a4,20(sp)
10006760:	cc36                	sw	a3,24(sp)
10006762:	ce32                	sw	a2,28(sp)
10006764:	d02e                	sw	a1,32(sp)
10006766:	d22a                	sw	a0,36(sp)
10006768:	daaa                	sw	a0,116(sp)
1000676a:	dcae                	sw	a1,120(sp)
1000676c:	deb2                	sw	a2,124(sp)
1000676e:	c136                	sw	a3,128(sp)
10006770:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10006772:	1000b537          	lui	a0,0x1000b
10006776:	00450513          	addi	a0,a0,4 # 1000b004 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.7>
1000677a:	c52a                	sw	a0,136(sp)
1000677c:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
1000677e:	e32d                	bnez	a4,100067e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10006780:	a009                	j	10006782 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10006782:	4562                	lw	a0,24(sp)
10006784:	4585                	li	a1,1
10006786:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000678a:	d62a                	sw	a0,44(sp)
1000678c:	02b14603          	lbu	a2,43(sp)
10006790:	02c109a3          	sb	a2,51(sp)
            return intrinsics::ctpop(self);
10006794:	00155613          	srli	a2,a0,0x1
10006798:	555556b7          	lui	a3,0x55555
1000679c:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45515555>
100067a0:	8e75                	and	a2,a2,a3
100067a2:	40c50633          	sub	a2,a0,a2
100067a6:	33333537          	lui	a0,0x33333
100067aa:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x232f3333>
100067ae:	00d67533          	and	a0,a2,a3
100067b2:	8209                	srli	a2,a2,0x2
100067b4:	8e75                	and	a2,a2,a3
100067b6:	9532                	add	a0,a0,a2
100067b8:	00455613          	srli	a2,a0,0x4
100067bc:	9532                	add	a0,a0,a2
100067be:	0f0f1637          	lui	a2,0xf0f1
100067c2:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
100067c6:	8d71                	and	a0,a0,a2
100067c8:	01010637          	lui	a2,0x1010
100067cc:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc69cb>
100067d0:	02c50533          	mul	a0,a0,a2
100067d4:	8161                	srli	a0,a0,0x18
100067d6:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
100067d8:	4566                	lw	a0,88(sp)
100067da:	06b50563          	beq	a0,a1,10006844 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
100067de:	a8bd                	j	1000685c <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100067e0:	4562                	lw	a0,24(sp)
100067e2:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
100067e4:	0015b593          	seqz	a1,a1
100067e8:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
100067ec:	d62a                	sw	a0,44(sp)
100067ee:	02b14583          	lbu	a1,43(sp)
100067f2:	02b109a3          	sb	a1,51(sp)
100067f6:	00155593          	srli	a1,a0,0x1
100067fa:	55555637          	lui	a2,0x55555
100067fe:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10006802:	8df1                	and	a1,a1,a2
10006804:	40b505b3          	sub	a1,a0,a1
10006808:	33333537          	lui	a0,0x33333
1000680c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10006810:	00c5f533          	and	a0,a1,a2
10006814:	8189                	srli	a1,a1,0x2
10006816:	8df1                	and	a1,a1,a2
10006818:	952e                	add	a0,a0,a1
1000681a:	00455593          	srli	a1,a0,0x4
1000681e:	952e                	add	a0,a0,a1
10006820:	0f0f15b7          	lui	a1,0xf0f1
10006824:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10006828:	8d6d                	and	a0,a0,a1
1000682a:	010105b7          	lui	a1,0x1010
1000682e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10006832:	02b50533          	mul	a0,a0,a1
10006836:	8161                	srli	a0,a0,0x18
10006838:	ccaa                	sw	a0,88(sp)
1000683a:	4566                	lw	a0,88(sp)
1000683c:	4585                	li	a1,1
1000683e:	04b50f63          	beq	a0,a1,1000689c <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
10006842:	a829                	j	1000685c <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10006844:	4562                	lw	a0,24(sp)
10006846:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10006848:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
1000684a:	157d                	addi	a0,a0,-1
1000684c:	caaa                	sw	a0,84(sp)
1000684e:	4546                	lw	a0,80(sp)
10006850:	45d6                	lw	a1,84(sp)
10006852:	8d6d                	and	a0,a0,a1
10006854:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10006856:	4536                	lw	a0,76(sp)
10006858:	cd1d                	beqz	a0,10006896 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
1000685a:	a83d                	j	10006898 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
1000685c:	1000b537          	lui	a0,0x1000b
10006860:	00450513          	addi	a0,a0,4 # 1000b004 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.7>
10006864:	da2a                	sw	a0,52(sp)
10006866:	4505                	li	a0,1
10006868:	dc2a                	sw	a0,56(sp)
1000686a:	1000a537          	lui	a0,0x1000a
1000686e:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10006872:	b4c50513          	addi	a0,a0,-1204
10006876:	4148                	lw	a0,4(a0)
10006878:	c2ae                	sw	a1,68(sp)
1000687a:	c4aa                	sw	a0,72(sp)
1000687c:	4511                	li	a0,4
1000687e:	de2a                	sw	a0,60(sp)
10006880:	4501                	li	a0,0
10006882:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10006884:	1000b5b7          	lui	a1,0x1000b
10006888:	08458593          	addi	a1,a1,132 # 1000b084 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.10>
1000688c:	1848                	addi	a0,sp,52
1000688e:	00001097          	auipc	ra,0x1
10006892:	eb2080e7          	jalr	-334(ra) # 10007740 <core::panicking::panic_fmt>
10006896:	a011                	j	1000689a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10006898:	a035                	j	100068c4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
1000689a:	a035                	j	100068c6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000689c:	4562                	lw	a0,24(sp)
1000689e:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100068a0:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100068a2:	157d                	addi	a0,a0,-1
100068a4:	caaa                	sw	a0,84(sp)
100068a6:	4546                	lw	a0,80(sp)
100068a8:	45d6                	lw	a1,84(sp)
100068aa:	8d6d                	and	a0,a0,a1
100068ac:	c6aa                	sw	a0,76(sp)
100068ae:	4536                	lw	a0,76(sp)
100068b0:	f565                	bnez	a0,10006898 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
100068b2:	a009                	j	100068b4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
100068b4:	03314503          	lbu	a0,51(sp)
100068b8:	8905                	andi	a0,a0,1
100068ba:	f165                	bnez	a0,1000689a <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
100068bc:	a009                	j	100068be <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
100068be:	4546                	lw	a0,80(sp)
100068c0:	e119                	bnez	a0,100068c6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
100068c2:	a009                	j	100068c4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
100068c4:	a0ed                	j	100069ae <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100068c6:	4562                	lw	a0,24(sp)
100068c8:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
100068ca:	c92e                	sw	a1,144(sp)
100068cc:	02b14583          	lbu	a1,43(sp)
100068d0:	c82e                	sw	a1,16(sp)
100068d2:	08b10ba3          	sb	a1,151(sp)
100068d6:	00155593          	srli	a1,a0,0x1
100068da:	55555637          	lui	a2,0x55555
100068de:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
100068e2:	8df1                	and	a1,a1,a2
100068e4:	40b505b3          	sub	a1,a0,a1
100068e8:	33333537          	lui	a0,0x33333
100068ec:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
100068f0:	00c5f533          	and	a0,a1,a2
100068f4:	8189                	srli	a1,a1,0x2
100068f6:	8df1                	and	a1,a1,a2
100068f8:	952e                	add	a0,a0,a1
100068fa:	00455593          	srli	a1,a0,0x4
100068fe:	952e                	add	a0,a0,a1
10006900:	0f0f15b7          	lui	a1,0xf0f1
10006904:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
10006908:	8d6d                	and	a0,a0,a1
1000690a:	010105b7          	lui	a1,0x1010
1000690e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10006912:	02b50533          	mul	a0,a0,a1
10006916:	8161                	srli	a0,a0,0x18
10006918:	cd2a                	sw	a0,152(sp)
1000691a:	456a                	lw	a0,152(sp)
1000691c:	4585                	li	a1,1
        if !align.is_power_of_two() {
1000691e:	00b51a63          	bne	a0,a1,10006932 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10006922:	a009                	j	10006924 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10006924:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10006926:	85aa                	mv	a1,a0
10006928:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
1000692a:	45d6                	lw	a1,84(sp)
1000692c:	8d6d                	and	a0,a0,a1
1000692e:	cd1d                	beqz	a0,1000696c <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10006930:	a091                	j	10006974 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10006932:	1000b537          	lui	a0,0x1000b
10006936:	00450513          	addi	a0,a0,4 # 1000b004 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.7>
1000693a:	ceaa                	sw	a0,92(sp)
1000693c:	4505                	li	a0,1
1000693e:	d0aa                	sw	a0,96(sp)
10006940:	1000a537          	lui	a0,0x1000a
10006944:	b4c52583          	lw	a1,-1204(a0) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
10006948:	b4c50513          	addi	a0,a0,-1204
1000694c:	4148                	lw	a0,4(a0)
1000694e:	d6ae                	sw	a1,108(sp)
10006950:	d8aa                	sw	a0,112(sp)
10006952:	4511                	li	a0,4
10006954:	d2aa                	sw	a0,100(sp)
10006956:	4501                	li	a0,0
10006958:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000695a:	1000b5b7          	lui	a1,0x1000b
1000695e:	08458593          	addi	a1,a1,132 # 1000b084 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.10>
10006962:	08e8                	addi	a0,sp,92
10006964:	00001097          	auipc	ra,0x1
10006968:	ddc080e7          	jalr	-548(ra) # 10007740 <core::panicking::panic_fmt>
1000696c:	4542                	lw	a0,16(sp)
1000696e:	8905                	andi	a0,a0,1
10006970:	e511                	bnez	a0,1000697c <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10006972:	a011                	j	10006976 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10006974:	a029                	j	1000697e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10006976:	4532                	lw	a0,12(sp)
10006978:	e501                	bnez	a0,10006980 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
1000697a:	a011                	j	1000697e <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
1000697c:	a011                	j	10006980 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
1000697e:	a805                	j	100069ae <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10006980:	46d2                	lw	a3,20(sp)
10006982:	4672                	lw	a2,28(sp)
10006984:	5582                	lw	a1,32(sp)
10006986:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10006988:	fffff097          	auipc	ra,0xfffff
1000698c:	52a080e7          	jalr	1322(ra) # 10005eb2 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10006990:	ed01                	bnez	a0,100069a8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10006992:	a009                	j	10006994 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006994:	1000b537          	lui	a0,0x1000b
10006998:	09450513          	addi	a0,a0,148 # 1000b094 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.11>
1000699c:	11b00593          	li	a1,283
100069a0:	00001097          	auipc	ra,0x1
100069a4:	e4c080e7          	jalr	-436(ra) # 100077ec <core::panicking::panic_nounwind>
            }
100069a8:	40fa                	lw	ra,156(sp)
100069aa:	610d                	addi	sp,sp,160
100069ac:	8082                	ret
100069ae:	b7dd                	j	10006994 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

100069b0 <core::fmt::Arguments::new_v1>:
    pub const fn new_v1<const P: usize, const A: usize>(
100069b0:	1141                	addi	sp,sp,-16
100069b2:	c22e                	sw	a1,4(sp)
100069b4:	85aa                	mv	a1,a0
100069b6:	4512                	lw	a0,4(sp)
100069b8:	c42a                	sw	a0,8(sp)
100069ba:	c632                	sw	a2,12(sp)
        Arguments { pieces, fmt: None, args }
100069bc:	c188                	sw	a0,0(a1)
100069be:	4505                	li	a0,1
100069c0:	c1c8                	sw	a0,4(a1)
100069c2:	1000a6b7          	lui	a3,0x1000a
100069c6:	b4c6a703          	lw	a4,-1204(a3) # 10009b4c <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xec>
100069ca:	b4c68693          	addi	a3,a3,-1204
100069ce:	42d4                	lw	a3,4(a3)
100069d0:	c998                	sw	a4,16(a1)
100069d2:	c9d4                	sw	a3,20(a1)
100069d4:	c590                	sw	a2,8(a1)
100069d6:	c5c8                	sw	a0,12(a1)
    }
100069d8:	0141                	addi	sp,sp,16
100069da:	8082                	ret

100069dc <core::mem::forget>:
pub const fn forget<T>(t: T) {
100069dc:	1141                	addi	sp,sp,-16
100069de:	c62a                	sw	a0,12(sp)
}
100069e0:	0141                	addi	sp,sp,16
100069e2:	8082                	ret

100069e4 <core::num::<impl usize>::unchecked_mul::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100069e4:	1141                	addi	sp,sp,-16
100069e6:	c42a                	sw	a0,8(sp)
100069e8:	c62e                	sw	a1,12(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
100069ea:	02b53533          	mulhu	a0,a0,a1
                ) => !lhs.overflowing_mul(rhs).1,
100069ee:	e501                	bnez	a0,100069f6 <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
100069f0:	a009                	j	100069f2 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
            }
100069f2:	0141                	addi	sp,sp,16
100069f4:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100069f6:	1000b537          	lui	a0,0x1000b
100069fa:	1af50513          	addi	a0,a0,431 # 1000b1af <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.13>
100069fe:	0ba00593          	li	a1,186
10006a02:	00001097          	auipc	ra,0x1
10006a06:	dea080e7          	jalr	-534(ra) # 100077ec <core::panicking::panic_nounwind>

10006a0a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>:
10006a0a:	1101                	addi	sp,sp,-32
10006a0c:	ce06                	sw	ra,28(sp)
10006a0e:	c62a                	sw	a0,12(sp)
10006a10:	cc2a                	sw	a0,24(sp)
10006a12:	410c                	lw	a1,0(a0)
10006a14:	c82e                	sw	a1,16(sp)
10006a16:	4148                	lw	a0,4(a0)
10006a18:	4108                	lw	a0,0(a0)
10006a1a:	ca2a                	sw	a0,20(sp)
10006a1c:	c511                	beqz	a0,10006a28 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
10006a1e:	a009                	j	10006a20 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x16>
10006a20:	45d2                	lw	a1,20(sp)
10006a22:	4542                	lw	a0,16(sp)
10006a24:	9582                	jalr	a1
10006a26:	a009                	j	10006a28 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
10006a28:	4532                	lw	a0,12(sp)
10006a2a:	00000097          	auipc	ra,0x0
10006a2e:	138080e7          	jalr	312(ra) # 10006b62 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10006a32:	40f2                	lw	ra,28(sp)
10006a34:	6105                	addi	sp,sp,32
10006a36:	8082                	ret

10006a38 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>:
10006a38:	1141                	addi	sp,sp,-16
10006a3a:	c606                	sw	ra,12(sp)
10006a3c:	c22a                	sw	a0,4(sp)
10006a3e:	c42a                	sw	a0,8(sp)
10006a40:	4108                	lw	a0,0(a0)
10006a42:	00000097          	auipc	ra,0x0
10006a46:	fc8080e7          	jalr	-56(ra) # 10006a0a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>
10006a4a:	4512                	lw	a0,4(sp)
10006a4c:	00000097          	auipc	ra,0x0
10006a50:	0b6080e7          	jalr	182(ra) # 10006b02 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10006a54:	40b2                	lw	ra,12(sp)
10006a56:	0141                	addi	sp,sp,16
10006a58:	8082                	ret

10006a5a <core::ptr::drop_in_place<alloc::string::String>>:
10006a5a:	1141                	addi	sp,sp,-16
10006a5c:	c606                	sw	ra,12(sp)
10006a5e:	c42a                	sw	a0,8(sp)
10006a60:	00000097          	auipc	ra,0x0
10006a64:	00e080e7          	jalr	14(ra) # 10006a6e <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
10006a68:	40b2                	lw	ra,12(sp)
10006a6a:	0141                	addi	sp,sp,16
10006a6c:	8082                	ret

10006a6e <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
10006a6e:	1141                	addi	sp,sp,-16
10006a70:	c606                	sw	ra,12(sp)
10006a72:	c22a                	sw	a0,4(sp)
10006a74:	c42a                	sw	a0,8(sp)
10006a76:	00000097          	auipc	ra,0x0
10006a7a:	a9a080e7          	jalr	-1382(ra) # 10006510 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
10006a7e:	4512                	lw	a0,4(sp)
10006a80:	00000097          	auipc	ra,0x0
10006a84:	00e080e7          	jalr	14(ra) # 10006a8e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
10006a88:	40b2                	lw	ra,12(sp)
10006a8a:	0141                	addi	sp,sp,16
10006a8c:	8082                	ret

10006a8e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
10006a8e:	1141                	addi	sp,sp,-16
10006a90:	c606                	sw	ra,12(sp)
10006a92:	c42a                	sw	a0,8(sp)
10006a94:	00000097          	auipc	ra,0x0
10006a98:	aa6080e7          	jalr	-1370(ra) # 1000653a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
10006a9c:	40b2                	lw	ra,12(sp)
10006a9e:	0141                	addi	sp,sp,16
10006aa0:	8082                	ret

10006aa2 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006aa2:	1141                	addi	sp,sp,-16
10006aa4:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10006aa6:	ed01                	bnez	a0,10006abe <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10006aa8:	a009                	j	10006aaa <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006aaa:	1000b537          	lui	a0,0x1000b
10006aae:	26950513          	addi	a0,a0,617 # 1000b269 <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.14>
10006ab2:	0d200593          	li	a1,210
10006ab6:	00001097          	auipc	ra,0x1
10006aba:	d36080e7          	jalr	-714(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10006abe:	0141                	addi	sp,sp,16
10006ac0:	8082                	ret

10006ac2 <core::hint::assert_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006ac2:	1141                	addi	sp,sp,-16
10006ac4:	00a107a3          	sb	a0,15(sp)
            (cond: bool = cond) => cond,
10006ac8:	ed01                	bnez	a0,10006ae0 <core::hint::assert_unchecked::precondition_check+0x1e>
10006aca:	a009                	j	10006acc <core::hint::assert_unchecked::precondition_check+0xa>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006acc:	1000b537          	lui	a0,0x1000b
10006ad0:	33b50513          	addi	a0,a0,827 # 1000b33b <.Lanon.485d751c54b5e5d985ec22ebf0f44b6c.17>
10006ad4:	0dd00593          	li	a1,221
10006ad8:	00001097          	auipc	ra,0x1
10006adc:	d14080e7          	jalr	-748(ra) # 100077ec <core::panicking::panic_nounwind>
            }
10006ae0:	0141                	addi	sp,sp,16
10006ae2:	8082                	ret

10006ae4 <alloc::boxed::Box<T>::from_raw>:
    pub unsafe fn from_raw(raw: *mut T) -> Self {
10006ae4:	1141                	addi	sp,sp,-16
10006ae6:	c606                	sw	ra,12(sp)
10006ae8:	c02a                	sw	a0,0(sp)
10006aea:	c22a                	sw	a0,4(sp)
            if ::core::ub_checks::$kind() {
10006aec:	a009                	j	10006aee <alloc::boxed::Box<T>::from_raw+0xa>
10006aee:	4502                	lw	a0,0(sp)
                precondition_check($($arg,)*);
10006af0:	00000097          	auipc	ra,0x0
10006af4:	fb2080e7          	jalr	-78(ra) # 10006aa2 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10006af8:	a009                	j	10006afa <alloc::boxed::Box<T>::from_raw+0x16>
10006afa:	4502                	lw	a0,0(sp)
    }
10006afc:	40b2                	lw	ra,12(sp)
10006afe:	0141                	addi	sp,sp,16
10006b00:	8082                	ret

10006b02 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T: ?Sized, A: Allocator> Drop for Box<T, A> {
    #[inline]
    fn drop(&mut self) {
10006b02:	7139                	addi	sp,sp,-64
10006b04:	de06                	sw	ra,60(sp)
10006b06:	c02a                	sw	a0,0(sp)
10006b08:	cc2a                	sw	a0,24(sp)
        // the T in the Box is dropped by the compiler before the destructor is run

        let ptr = self.0;
10006b0a:	4108                	lw	a0,0(a0)
10006b0c:	c22a                	sw	a0,4(sp)
10006b0e:	ce2a                	sw	a0,28(sp)

        unsafe {
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006b10:	d02a                	sw	a0,32(sp)
10006b12:	4521                	li	a0,8
    unsafe { intrinsics::size_of_val(val) }
10006b14:	d22a                	sw	a0,36(sp)
10006b16:	5512                	lw	a0,36(sp)
10006b18:	c42a                	sw	a0,8(sp)
10006b1a:	d42a                	sw	a0,40(sp)
10006b1c:	4511                	li	a0,4
    unsafe { intrinsics::min_align_of_val(val) }
10006b1e:	d62a                	sw	a0,44(sp)
10006b20:	5532                	lw	a0,44(sp)
10006b22:	c62a                	sw	a0,12(sp)
10006b24:	d82a                	sw	a0,48(sp)
10006b26:	a009                	j	10006b28 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
10006b28:	45b2                	lw	a1,12(sp)
10006b2a:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10006b2c:	fffff097          	auipc	ra,0xfffff
10006b30:	2c0080e7          	jalr	704(ra) # 10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006b34:	a009                	j	10006b36 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
10006b36:	4522                	lw	a0,8(sp)
10006b38:	45b2                	lw	a1,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10006b3a:	ca2a                	sw	a0,20(sp)
10006b3c:	c82e                	sw	a1,16(sp)
10006b3e:	080c                	addi	a1,sp,16
            if layout.size() != 0 {
10006b40:	da2e                	sw	a1,52(sp)
10006b42:	e509                	bnez	a0,10006b4c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
10006b44:	a009                	j	10006b46 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
                self.1.deallocate(From::from(ptr.cast()), layout);
            }
        }
    }
10006b46:	50f2                	lw	ra,60(sp)
10006b48:	6121                	addi	sp,sp,64
10006b4a:	8082                	ret
10006b4c:	4592                	lw	a1,4(sp)
10006b4e:	4502                	lw	a0,0(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10006b50:	0511                	addi	a0,a0,4
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
10006b52:	dc2e                	sw	a1,56(sp)
10006b54:	4642                	lw	a2,16(sp)
10006b56:	46d2                	lw	a3,20(sp)
10006b58:	00000097          	auipc	ra,0x0
10006b5c:	940080e7          	jalr	-1728(ra) # 10006498 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10006b60:	b7dd                	j	10006b46 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

10006b62 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
10006b62:	715d                	addi	sp,sp,-80
10006b64:	c686                	sw	ra,76(sp)
10006b66:	c42a                	sw	a0,8(sp)
10006b68:	d02a                	sw	a0,32(sp)
        let ptr = self.0;
10006b6a:	410c                	lw	a1,0(a0)
10006b6c:	c62e                	sw	a1,12(sp)
10006b6e:	4148                	lw	a0,4(a0)
10006b70:	d22e                	sw	a1,36(sp)
10006b72:	d42a                	sw	a0,40(sp)
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006b74:	d62e                	sw	a1,44(sp)
10006b76:	d82a                	sw	a0,48(sp)
    unsafe { intrinsics::size_of_val(val) }
10006b78:	414c                	lw	a1,4(a0)
10006b7a:	da2e                	sw	a1,52(sp)
10006b7c:	55d2                	lw	a1,52(sp)
10006b7e:	c82e                	sw	a1,16(sp)
10006b80:	dc2e                	sw	a1,56(sp)
    unsafe { intrinsics::min_align_of_val(val) }
10006b82:	4508                	lw	a0,8(a0)
10006b84:	de2a                	sw	a0,60(sp)
10006b86:	5572                	lw	a0,60(sp)
10006b88:	ca2a                	sw	a0,20(sp)
10006b8a:	c0aa                	sw	a0,64(sp)
            if ::core::ub_checks::$kind() {
10006b8c:	a009                	j	10006b8e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
10006b8e:	45d2                	lw	a1,20(sp)
10006b90:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10006b92:	fffff097          	auipc	ra,0xfffff
10006b96:	25a080e7          	jalr	602(ra) # 10005dec <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006b9a:	a009                	j	10006b9c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
10006b9c:	4542                	lw	a0,16(sp)
10006b9e:	45d2                	lw	a1,20(sp)
10006ba0:	ce2a                	sw	a0,28(sp)
10006ba2:	cc2e                	sw	a1,24(sp)
10006ba4:	082c                	addi	a1,sp,24
            if layout.size() != 0 {
10006ba6:	c2ae                	sw	a1,68(sp)
10006ba8:	e509                	bnez	a0,10006bb2 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
10006baa:	a009                	j	10006bac <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
    }
10006bac:	40b6                	lw	ra,76(sp)
10006bae:	6161                	addi	sp,sp,80
10006bb0:	8082                	ret
10006bb2:	45b2                	lw	a1,12(sp)
10006bb4:	4522                	lw	a0,8(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10006bb6:	0521                	addi	a0,a0,8
10006bb8:	c4ae                	sw	a1,72(sp)
10006bba:	4662                	lw	a2,24(sp)
10006bbc:	46f2                	lw	a3,28(sp)
10006bbe:	00000097          	auipc	ra,0x0
10006bc2:	8da080e7          	jalr	-1830(ra) # 10006498 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10006bc6:	b7dd                	j	10006bac <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

10006bc8 <<alloc::string::String as core::convert::From<&str>>::from>:
impl From<&str> for String {
    /// Converts a `&str` into a [`String`].
    ///
    /// The result is allocated on the heap.
    #[inline]
    fn from(s: &str) -> String {
10006bc8:	7179                	addi	sp,sp,-48
10006bca:	d606                	sw	ra,44(sp)
10006bcc:	c42a                	sw	a0,8(sp)
10006bce:	cc2e                	sw	a1,24(sp)
10006bd0:	ce32                	sw	a2,28(sp)
        unsafe { mem::transmute(self) }
10006bd2:	d22e                	sw	a1,36(sp)
10006bd4:	d432                	sw	a2,40(sp)
10006bd6:	0068                	addi	a0,sp,12
        T::to_vec(s, alloc)
10006bd8:	fffff097          	auipc	ra,0xfffff
10006bdc:	36e080e7          	jalr	878(ra) # 10005f46 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10006be0:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10006be2:	4552                	lw	a0,20(sp)
10006be4:	c588                	sw	a0,8(a1)
10006be6:	4542                	lw	a0,16(sp)
10006be8:	c1c8                	sw	a0,4(a1)
10006bea:	4532                	lw	a0,12(sp)
10006bec:	c188                	sw	a0,0(a1)
        s.to_owned()
    }
10006bee:	50b2                	lw	ra,44(sp)
10006bf0:	6145                	addi	sp,sp,48
10006bf2:	8082                	ret

10006bf4 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:

#[stable(feature = "boxed_closure_impls", since = "1.35.0")]
impl<Args: Tuple, F: FnOnce<Args> + ?Sized, A: Allocator> FnOnce<Args> for Box<F, A> {
    type Output = <F as FnOnce<Args>>::Output;

    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006bf4:	1141                	addi	sp,sp,-16
10006bf6:	c606                	sw	ra,12(sp)
10006bf8:	c02e                	sw	a1,0(sp)
10006bfa:	c42a                	sw	a0,8(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006bfc:	c22a                	sw	a0,4(sp)
10006bfe:	4592                	lw	a1,4(sp)
10006c00:	4188                	lw	a0,0(a1)
10006c02:	41cc                	lw	a1,4(a1)
10006c04:	4602                	lw	a2,0(sp)
10006c06:	00000097          	auipc	ra,0x0
10006c0a:	018080e7          	jalr	24(ra) # 10006c1e <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10006c0e:	0048                	addi	a0,sp,4
10006c10:	00000097          	auipc	ra,0x0
10006c14:	ef2080e7          	jalr	-270(ra) # 10006b02 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006c18:	40b2                	lw	ra,12(sp)
10006c1a:	0141                	addi	sp,sp,16
10006c1c:	8082                	ret

10006c1e <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
10006c1e:	1101                	addi	sp,sp,-32
10006c20:	ce06                	sw	ra,28(sp)
10006c22:	c432                	sw	a2,8(sp)
10006c24:	ca2a                	sw	a0,20(sp)
10006c26:	cc2e                	sw	a1,24(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006c28:	c62a                	sw	a0,12(sp)
10006c2a:	c82e                	sw	a1,16(sp)
10006c2c:	4532                	lw	a0,12(sp)
10006c2e:	45c2                	lw	a1,16(sp)
10006c30:	45d0                	lw	a2,12(a1)
10006c32:	45a2                	lw	a1,8(sp)
10006c34:	9602                	jalr	a2
10006c36:	0068                	addi	a0,sp,12
10006c38:	00000097          	auipc	ra,0x0
10006c3c:	f2a080e7          	jalr	-214(ra) # 10006b62 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006c40:	40f2                	lw	ra,28(sp)
10006c42:	6105                	addi	sp,sp,32
10006c44:	8082                	ret

10006c46 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
*/

pub struct FreeRtosAllocator;

unsafe impl GlobalAlloc for FreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
10006c46:	1101                	addi	sp,sp,-32
10006c48:	ce06                	sw	ra,28(sp)
10006c4a:	c62e                	sw	a1,12(sp)
10006c4c:	c832                	sw	a2,16(sp)
10006c4e:	ca2a                	sw	a0,20(sp)
10006c50:	0068                	addi	a0,sp,12
        let res = freertos_rs_pvPortMalloc(layout.size() as u32);
10006c52:	fffff097          	auipc	ra,0xfffff
10006c56:	1c8080e7          	jalr	456(ra) # 10005e1a <core::alloc::layout::Layout::size>
10006c5a:	fffff097          	auipc	ra,0xfffff
10006c5e:	822080e7          	jalr	-2014(ra) # 1000547c <freertos_rs_pvPortMalloc>
10006c62:	cc2a                	sw	a0,24(sp)
        return res as *mut u8;
    }
10006c64:	40f2                	lw	ra,28(sp)
10006c66:	6105                	addi	sp,sp,32
10006c68:	8082                	ret

10006c6a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
10006c6a:	1101                	addi	sp,sp,-32
10006c6c:	ce06                	sw	ra,28(sp)
10006c6e:	c42e                	sw	a1,8(sp)
10006c70:	85aa                	mv	a1,a0
10006c72:	4522                	lw	a0,8(sp)
10006c74:	c62e                	sw	a1,12(sp)
10006c76:	c82a                	sw	a0,16(sp)
10006c78:	ca32                	sw	a2,20(sp)
10006c7a:	cc36                	sw	a3,24(sp)
        freertos_rs_vPortFree(ptr as FreeRtosVoidPtr)
10006c7c:	fffff097          	auipc	ra,0xfffff
10006c80:	820080e7          	jalr	-2016(ra) # 1000549c <freertos_rs_vPortFree>
    }
10006c84:	40f2                	lw	ra,28(sp)
10006c86:	6105                	addi	sp,sp,32
10006c88:	8082                	ret

10006c8a <core::fmt::Write::write_fmt>:
10006c8a:	1141                	addi	sp,sp,-16
10006c8c:	c606                	sw	ra,12(sp)
10006c8e:	c422                	sw	s0,8(sp)
10006c90:	0800                	addi	s0,sp,16
10006c92:	862e                	mv	a2,a1
10006c94:	1000b5b7          	lui	a1,0x1000b
10006c98:	42058593          	addi	a1,a1,1056 # 1000b420 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10006c9c:	40b2                	lw	ra,12(sp)
10006c9e:	4422                	lw	s0,8(sp)
10006ca0:	0141                	addi	sp,sp,16
10006ca2:	00001317          	auipc	t1,0x1
10006ca6:	0be30067          	jr	190(t1) # 10007d60 <core::fmt::write>

10006caa <core::ptr::drop_in_place<alloc::string::String>>:
10006caa:	1141                	addi	sp,sp,-16
10006cac:	c606                	sw	ra,12(sp)
10006cae:	c422                	sw	s0,8(sp)
10006cb0:	0800                	addi	s0,sp,16
10006cb2:	410c                	lw	a1,0(a0)
10006cb4:	c991                	beqz	a1,10006cc8 <core::ptr::drop_in_place<alloc::string::String>+0x1e>
10006cb6:	4148                	lw	a0,4(a0)
10006cb8:	4605                	li	a2,1
10006cba:	40b2                	lw	ra,12(sp)
10006cbc:	4422                	lw	s0,8(sp)
10006cbe:	0141                	addi	sp,sp,16
10006cc0:	ffffb317          	auipc	t1,0xffffb
10006cc4:	dc430067          	jr	-572(t1) # 10001a84 <__rust_dealloc>
10006cc8:	40b2                	lw	ra,12(sp)
10006cca:	4422                	lw	s0,8(sp)
10006ccc:	0141                	addi	sp,sp,16
10006cce:	8082                	ret

10006cd0 <<core::fmt::Error as core::fmt::Debug>::fmt>:
10006cd0:	1141                	addi	sp,sp,-16
10006cd2:	c606                	sw	ra,12(sp)
10006cd4:	c422                	sw	s0,8(sp)
10006cd6:	0800                	addi	s0,sp,16
10006cd8:	1000b6b7          	lui	a3,0x1000b
10006cdc:	41868693          	addi	a3,a3,1048 # 1000b418 <.Lanon.b44582d197ea574d8712d3415ff70331.1>
10006ce0:	4615                	li	a2,5
10006ce2:	852e                	mv	a0,a1
10006ce4:	85b6                	mv	a1,a3
10006ce6:	40b2                	lw	ra,12(sp)
10006ce8:	4422                	lw	s0,8(sp)
10006cea:	0141                	addi	sp,sp,16
10006cec:	00001317          	auipc	t1,0x1
10006cf0:	63430067          	jr	1588(t1) # 10008320 <core::fmt::Formatter::write_str>

10006cf4 <alloc::raw_vec::capacity_overflow>:
10006cf4:	1101                	addi	sp,sp,-32
10006cf6:	ce06                	sw	ra,28(sp)
10006cf8:	cc22                	sw	s0,24(sp)
10006cfa:	1000                	addi	s0,sp,32
10006cfc:	85aa                	mv	a1,a0
10006cfe:	1000b537          	lui	a0,0x1000b
10006d02:	44c50513          	addi	a0,a0,1100 # 1000b44c <.Lanon.b44582d197ea574d8712d3415ff70331.8>
10006d06:	4605                	li	a2,1
10006d08:	fe042823          	sw	zero,-16(s0)
10006d0c:	4691                	li	a3,4
10006d0e:	fea42023          	sw	a0,-32(s0)
10006d12:	fec42223          	sw	a2,-28(s0)
10006d16:	fed42423          	sw	a3,-24(s0)
10006d1a:	fe042623          	sw	zero,-20(s0)
10006d1e:	fe040513          	addi	a0,s0,-32
10006d22:	00001097          	auipc	ra,0x1
10006d26:	a1e080e7          	jalr	-1506(ra) # 10007740 <core::panicking::panic_fmt>

10006d2a <alloc::raw_vec::RawVec<T,A>::grow_one>:
10006d2a:	7179                	addi	sp,sp,-48
10006d2c:	d606                	sw	ra,44(sp)
10006d2e:	d422                	sw	s0,40(sp)
10006d30:	d226                	sw	s1,36(sp)
10006d32:	d04a                	sw	s2,32(sp)
10006d34:	ce4e                	sw	s3,28(sp)
10006d36:	1800                	addi	s0,sp,48
10006d38:	89aa                	mv	s3,a0
10006d3a:	4108                	lw	a0,0(a0)
10006d3c:	00151493          	slli	s1,a0,0x1
10006d40:	4621                	li	a2,8
10006d42:	892e                	mv	s2,a1
10006d44:	00966363          	bltu	a2,s1,10006d4a <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
10006d48:	44a1                	li	s1,8
10006d4a:	0404c663          	bltz	s1,10006d96 <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
10006d4e:	c901                	beqz	a0,10006d5e <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
10006d50:	0049a583          	lw	a1,4(s3)
10006d54:	feb42023          	sw	a1,-32(s0)
10006d58:	fea42423          	sw	a0,-24(s0)
10006d5c:	4505                	li	a0,1
10006d5e:	fea42223          	sw	a0,-28(s0)
10006d62:	fd440513          	addi	a0,s0,-44
10006d66:	4585                	li	a1,1
10006d68:	fe040693          	addi	a3,s0,-32
10006d6c:	8626                	mv	a2,s1
10006d6e:	00000097          	auipc	ra,0x0
10006d72:	0ee080e7          	jalr	238(ra) # 10006e5c <alloc::raw_vec::finish_grow>
10006d76:	fd442503          	lw	a0,-44(s0)
10006d7a:	e505                	bnez	a0,10006da2 <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
10006d7c:	fd842503          	lw	a0,-40(s0)
10006d80:	0099a023          	sw	s1,0(s3)
10006d84:	00a9a223          	sw	a0,4(s3)
10006d88:	50b2                	lw	ra,44(sp)
10006d8a:	5422                	lw	s0,40(sp)
10006d8c:	5492                	lw	s1,36(sp)
10006d8e:	5902                	lw	s2,32(sp)
10006d90:	49f2                	lw	s3,28(sp)
10006d92:	6145                	addi	sp,sp,48
10006d94:	8082                	ret
10006d96:	4501                	li	a0,0
10006d98:	864a                	mv	a2,s2
10006d9a:	00000097          	auipc	ra,0x0
10006d9e:	140080e7          	jalr	320(ra) # 10006eda <alloc::raw_vec::handle_error>
10006da2:	fd842503          	lw	a0,-40(s0)
10006da6:	fdc42583          	lw	a1,-36(s0)
10006daa:	864a                	mv	a2,s2
10006dac:	00000097          	auipc	ra,0x0
10006db0:	12e080e7          	jalr	302(ra) # 10006eda <alloc::raw_vec::handle_error>

10006db4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
10006db4:	7179                	addi	sp,sp,-48
10006db6:	d606                	sw	ra,44(sp)
10006db8:	d422                	sw	s0,40(sp)
10006dba:	d226                	sw	s1,36(sp)
10006dbc:	d04a                	sw	s2,32(sp)
10006dbe:	1800                	addi	s0,sp,48
10006dc0:	00c584b3          	add	s1,a1,a2
10006dc4:	06b4e763          	bltu	s1,a1,10006e32 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10006dc8:	892a                	mv	s2,a0
10006dca:	4108                	lw	a0,0(a0)
10006dcc:	00151593          	slli	a1,a0,0x1
10006dd0:	0495fa63          	bgeu	a1,s1,10006e24 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
10006dd4:	45a1                	li	a1,8
10006dd6:	0495fb63          	bgeu	a1,s1,10006e2c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
10006dda:	0404cc63          	bltz	s1,10006e32 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10006dde:	c901                	beqz	a0,10006dee <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
10006de0:	00492583          	lw	a1,4(s2)
10006de4:	feb42223          	sw	a1,-28(s0)
10006de8:	fea42623          	sw	a0,-20(s0)
10006dec:	4505                	li	a0,1
10006dee:	fea42423          	sw	a0,-24(s0)
10006df2:	fd840513          	addi	a0,s0,-40
10006df6:	4585                	li	a1,1
10006df8:	fe440693          	addi	a3,s0,-28
10006dfc:	8626                	mv	a2,s1
10006dfe:	00000097          	auipc	ra,0x0
10006e02:	05e080e7          	jalr	94(ra) # 10006e5c <alloc::raw_vec::finish_grow>
10006e06:	fd842503          	lw	a0,-40(s0)
10006e0a:	ed0d                	bnez	a0,10006e44 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
10006e0c:	fdc42503          	lw	a0,-36(s0)
10006e10:	00992023          	sw	s1,0(s2)
10006e14:	00a92223          	sw	a0,4(s2)
10006e18:	50b2                	lw	ra,44(sp)
10006e1a:	5422                	lw	s0,40(sp)
10006e1c:	5492                	lw	s1,36(sp)
10006e1e:	5902                	lw	s2,32(sp)
10006e20:	6145                	addi	sp,sp,48
10006e22:	8082                	ret
10006e24:	84ae                	mv	s1,a1
10006e26:	45a1                	li	a1,8
10006e28:	fa95e9e3          	bltu	a1,s1,10006dda <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
10006e2c:	44a1                	li	s1,8
10006e2e:	fa04d8e3          	bgez	s1,10006dde <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
10006e32:	4501                	li	a0,0
10006e34:	1000b637          	lui	a2,0x1000b
10006e38:	47060613          	addi	a2,a2,1136 # 1000b470 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10006e3c:	00000097          	auipc	ra,0x0
10006e40:	09e080e7          	jalr	158(ra) # 10006eda <alloc::raw_vec::handle_error>
10006e44:	fdc42503          	lw	a0,-36(s0)
10006e48:	fe042583          	lw	a1,-32(s0)
10006e4c:	1000b637          	lui	a2,0x1000b
10006e50:	47060613          	addi	a2,a2,1136 # 1000b470 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10006e54:	00000097          	auipc	ra,0x0
10006e58:	086080e7          	jalr	134(ra) # 10006eda <alloc::raw_vec::handle_error>

10006e5c <alloc::raw_vec::finish_grow>:
10006e5c:	1101                	addi	sp,sp,-32
10006e5e:	ce06                	sw	ra,28(sp)
10006e60:	cc22                	sw	s0,24(sp)
10006e62:	ca26                	sw	s1,20(sp)
10006e64:	c84a                	sw	s2,16(sp)
10006e66:	c64e                	sw	s3,12(sp)
10006e68:	1000                	addi	s0,sp,32
10006e6a:	892a                	mv	s2,a0
10006e6c:	04064763          	bltz	a2,10006eba <alloc::raw_vec::finish_grow+0x5e>
10006e70:	84b2                	mv	s1,a2
10006e72:	89ae                	mv	s3,a1
10006e74:	42c8                	lw	a0,4(a3)
10006e76:	c10d                	beqz	a0,10006e98 <alloc::raw_vec::finish_grow+0x3c>
10006e78:	468c                	lw	a1,8(a3)
10006e7a:	cd99                	beqz	a1,10006e98 <alloc::raw_vec::finish_grow+0x3c>
10006e7c:	4288                	lw	a0,0(a3)
10006e7e:	864e                	mv	a2,s3
10006e80:	86a6                	mv	a3,s1
10006e82:	ffffb097          	auipc	ra,0xffffb
10006e86:	c3e080e7          	jalr	-962(ra) # 10001ac0 <__rust_realloc>
10006e8a:	c11d                	beqz	a0,10006eb0 <alloc::raw_vec::finish_grow+0x54>
10006e8c:	4581                	li	a1,0
10006e8e:	00a92223          	sw	a0,4(s2)
10006e92:	00992423          	sw	s1,8(s2)
10006e96:	a02d                	j	10006ec0 <alloc::raw_vec::finish_grow+0x64>
10006e98:	cc8d                	beqz	s1,10006ed2 <alloc::raw_vec::finish_grow+0x76>
10006e9a:	1000d537          	lui	a0,0x1000d
10006e9e:	04154003          	lbu	zero,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
10006ea2:	8526                	mv	a0,s1
10006ea4:	85ce                	mv	a1,s3
10006ea6:	ffffb097          	auipc	ra,0xffffb
10006eaa:	bb2080e7          	jalr	-1102(ra) # 10001a58 <__rust_alloc>
10006eae:	fd79                	bnez	a0,10006e8c <alloc::raw_vec::finish_grow+0x30>
10006eb0:	01392223          	sw	s3,4(s2)
10006eb4:	00992423          	sw	s1,8(s2)
10006eb8:	a019                	j	10006ebe <alloc::raw_vec::finish_grow+0x62>
10006eba:	00092223          	sw	zero,4(s2)
10006ebe:	4585                	li	a1,1
10006ec0:	00b92023          	sw	a1,0(s2)
10006ec4:	40f2                	lw	ra,28(sp)
10006ec6:	4462                	lw	s0,24(sp)
10006ec8:	44d2                	lw	s1,20(sp)
10006eca:	4942                	lw	s2,16(sp)
10006ecc:	49b2                	lw	s3,12(sp)
10006ece:	6105                	addi	sp,sp,32
10006ed0:	8082                	ret
10006ed2:	854e                	mv	a0,s3
10006ed4:	fa099ce3          	bnez	s3,10006e8c <alloc::raw_vec::finish_grow+0x30>
10006ed8:	bfe1                	j	10006eb0 <alloc::raw_vec::finish_grow+0x54>

10006eda <alloc::raw_vec::handle_error>:
10006eda:	1141                	addi	sp,sp,-16
10006edc:	c606                	sw	ra,12(sp)
10006ede:	c422                	sw	s0,8(sp)
10006ee0:	0800                	addi	s0,sp,16
10006ee2:	e511                	bnez	a0,10006eee <alloc::raw_vec::handle_error+0x14>
10006ee4:	8532                	mv	a0,a2
10006ee6:	00000097          	auipc	ra,0x0
10006eea:	e0e080e7          	jalr	-498(ra) # 10006cf4 <alloc::raw_vec::capacity_overflow>
10006eee:	00000097          	auipc	ra,0x0
10006ef2:	008080e7          	jalr	8(ra) # 10006ef6 <alloc::alloc::handle_alloc_error>

10006ef6 <alloc::alloc::handle_alloc_error>:
10006ef6:	1141                	addi	sp,sp,-16
10006ef8:	c606                	sw	ra,12(sp)
10006efa:	c422                	sw	s0,8(sp)
10006efc:	0800                	addi	s0,sp,16
10006efe:	862a                	mv	a2,a0
10006f00:	852e                	mv	a0,a1
10006f02:	85b2                	mv	a1,a2
10006f04:	ffffb097          	auipc	ra,0xffffb
10006f08:	f78080e7          	jalr	-136(ra) # 10001e7c <__rust_alloc_error_handler>

10006f0c <__rdl_oom>:
10006f0c:	7179                	addi	sp,sp,-48
10006f0e:	d606                	sw	ra,44(sp)
10006f10:	d422                	sw	s0,40(sp)
10006f12:	1800                	addi	s0,sp,48
10006f14:	1000d5b7          	lui	a1,0x1000d
10006f18:	0405c583          	lbu	a1,64(a1) # 1000d040 <__rust_alloc_error_handler_should_panic>
10006f1c:	fca42a23          	sw	a0,-44(s0)
10006f20:	fd440513          	addi	a0,s0,-44
10006f24:	e5b1                	bnez	a1,10006f70 <__rdl_oom+0x64>
10006f26:	100095b7          	lui	a1,0x10009
10006f2a:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006f2e:	1000b637          	lui	a2,0x1000b
10006f32:	4bc60613          	addi	a2,a2,1212 # 1000b4bc <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006f36:	4689                	li	a3,2
10006f38:	fe042423          	sw	zero,-24(s0)
10006f3c:	ff040713          	addi	a4,s0,-16
10006f40:	fea42823          	sw	a0,-16(s0)
10006f44:	feb42a23          	sw	a1,-12(s0)
10006f48:	4505                	li	a0,1
10006f4a:	fcc42c23          	sw	a2,-40(s0)
10006f4e:	fcd42e23          	sw	a3,-36(s0)
10006f52:	fee42023          	sw	a4,-32(s0)
10006f56:	fea42223          	sw	a0,-28(s0)
10006f5a:	1000b637          	lui	a2,0x1000b
10006f5e:	4cc60613          	addi	a2,a2,1228 # 1000b4cc <.Lanon.b44582d197ea574d8712d3415ff70331.18>
10006f62:	fd840513          	addi	a0,s0,-40
10006f66:	4581                	li	a1,0
10006f68:	00000097          	auipc	ra,0x0
10006f6c:	7fa080e7          	jalr	2042(ra) # 10007762 <core::panicking::panic_nounwind_fmt>
10006f70:	100095b7          	lui	a1,0x10009
10006f74:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006f78:	1000b637          	lui	a2,0x1000b
10006f7c:	4bc60613          	addi	a2,a2,1212 # 1000b4bc <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10006f80:	4689                	li	a3,2
10006f82:	fe042423          	sw	zero,-24(s0)
10006f86:	ff040713          	addi	a4,s0,-16
10006f8a:	fea42823          	sw	a0,-16(s0)
10006f8e:	feb42a23          	sw	a1,-12(s0)
10006f92:	4505                	li	a0,1
10006f94:	fcc42c23          	sw	a2,-40(s0)
10006f98:	fcd42e23          	sw	a3,-36(s0)
10006f9c:	fee42023          	sw	a4,-32(s0)
10006fa0:	fea42223          	sw	a0,-28(s0)
10006fa4:	1000b5b7          	lui	a1,0x1000b
10006fa8:	4dc58593          	addi	a1,a1,1244 # 1000b4dc <.Lanon.b44582d197ea574d8712d3415ff70331.19>
10006fac:	fd840513          	addi	a0,s0,-40
10006fb0:	00000097          	auipc	ra,0x0
10006fb4:	790080e7          	jalr	1936(ra) # 10007740 <core::panicking::panic_fmt>

10006fb8 <alloc::fmt::format::format_inner>:
10006fb8:	7179                	addi	sp,sp,-48
10006fba:	d606                	sw	ra,44(sp)
10006fbc:	d422                	sw	s0,40(sp)
10006fbe:	d226                	sw	s1,36(sp)
10006fc0:	d04a                	sw	s2,32(sp)
10006fc2:	ce4e                	sw	s3,28(sp)
10006fc4:	cc52                	sw	s4,24(sp)
10006fc6:	1800                	addi	s0,sp,48
10006fc8:	89ae                	mv	s3,a1
10006fca:	41cc                	lw	a1,4(a1)
10006fcc:	892a                	mv	s2,a0
10006fce:	c585                	beqz	a1,10006ff6 <alloc::fmt::format::format_inner+0x3e>
10006fd0:	4481                	li	s1,0
10006fd2:	0009a503          	lw	a0,0(s3)
10006fd6:	00450613          	addi	a2,a0,4
10006fda:	4214                	lw	a3,0(a2)
10006fdc:	15fd                	addi	a1,a1,-1
10006fde:	94b6                	add	s1,s1,a3
10006fe0:	0621                	addi	a2,a2,8
10006fe2:	fde5                	bnez	a1,10006fda <alloc::fmt::format::format_inner+0x22>
10006fe4:	00c9a583          	lw	a1,12(s3)
10006fe8:	c195                	beqz	a1,1000700c <alloc::fmt::format::format_inner+0x54>
10006fea:	45bd                	li	a1,15
10006fec:	0095e963          	bltu	a1,s1,10006ffe <alloc::fmt::format::format_inner+0x46>
10006ff0:	4148                	lw	a0,4(a0)
10006ff2:	cd0d                	beqz	a0,1000702c <alloc::fmt::format::format_inner+0x74>
10006ff4:	a029                	j	10006ffe <alloc::fmt::format::format_inner+0x46>
10006ff6:	00c9a503          	lw	a0,12(s3)
10006ffa:	c90d                	beqz	a0,1000702c <alloc::fmt::format::format_inner+0x74>
10006ffc:	4481                	li	s1,0
10006ffe:	00902533          	sgtz	a0,s1
10007002:	40a00533          	neg	a0,a0
10007006:	8d65                	and	a0,a0,s1
10007008:	00151493          	slli	s1,a0,0x1
1000700c:	0804cc63          	bltz	s1,100070a4 <alloc::fmt::format::format_inner+0xec>
10007010:	cc99                	beqz	s1,1000702e <alloc::fmt::format::format_inner+0x76>
10007012:	1000d537          	lui	a0,0x1000d
10007016:	04154003          	lbu	zero,65(a0) # 1000d041 <__rust_no_alloc_shim_is_unstable>
1000701a:	4585                	li	a1,1
1000701c:	4a05                	li	s4,1
1000701e:	8526                	mv	a0,s1
10007020:	ffffb097          	auipc	ra,0xffffb
10007024:	a38080e7          	jalr	-1480(ra) # 10001a58 <__rust_alloc>
10007028:	e501                	bnez	a0,10007030 <alloc::fmt::format::format_inner+0x78>
1000702a:	a8b5                	j	100070a6 <alloc::fmt::format::format_inner+0xee>
1000702c:	4481                	li	s1,0
1000702e:	4505                	li	a0,1
10007030:	fc942c23          	sw	s1,-40(s0)
10007034:	fca42e23          	sw	a0,-36(s0)
10007038:	fe042023          	sw	zero,-32(s0)
1000703c:	1000b5b7          	lui	a1,0x1000b
10007040:	42058593          	addi	a1,a1,1056 # 1000b420 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10007044:	fd840513          	addi	a0,s0,-40
10007048:	864e                	mv	a2,s3
1000704a:	00001097          	auipc	ra,0x1
1000704e:	d16080e7          	jalr	-746(ra) # 10007d60 <core::fmt::write>
10007052:	e50d                	bnez	a0,1000707c <alloc::fmt::format::format_inner+0xc4>
10007054:	fd842503          	lw	a0,-40(s0)
10007058:	fdc42583          	lw	a1,-36(s0)
1000705c:	fe042603          	lw	a2,-32(s0)
10007060:	00a92023          	sw	a0,0(s2)
10007064:	00b92223          	sw	a1,4(s2)
10007068:	00c92423          	sw	a2,8(s2)
1000706c:	50b2                	lw	ra,44(sp)
1000706e:	5422                	lw	s0,40(sp)
10007070:	5492                	lw	s1,36(sp)
10007072:	5902                	lw	s2,32(sp)
10007074:	49f2                	lw	s3,28(sp)
10007076:	4a62                	lw	s4,24(sp)
10007078:	6145                	addi	sp,sp,48
1000707a:	8082                	ret
1000707c:	1000b537          	lui	a0,0x1000b
10007080:	52850513          	addi	a0,a0,1320 # 1000b528 <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10007084:	1000b6b7          	lui	a3,0x1000b
10007088:	51868693          	addi	a3,a3,1304 # 1000b518 <.Lanon.b44582d197ea574d8712d3415ff70331.40>
1000708c:	1000b737          	lui	a4,0x1000b
10007090:	59870713          	addi	a4,a4,1432 # 1000b598 <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10007094:	05600593          	li	a1,86
10007098:	fe740613          	addi	a2,s0,-25
1000709c:	00001097          	auipc	ra,0x1
100070a0:	83c080e7          	jalr	-1988(ra) # 100078d8 <core::result::unwrap_failed>
100070a4:	4a01                	li	s4,0
100070a6:	1000b637          	lui	a2,0x1000b
100070aa:	50860613          	addi	a2,a2,1288 # 1000b508 <.Lanon.b44582d197ea574d8712d3415ff70331.25>
100070ae:	8552                	mv	a0,s4
100070b0:	85a6                	mv	a1,s1
100070b2:	00000097          	auipc	ra,0x0
100070b6:	e28080e7          	jalr	-472(ra) # 10006eda <alloc::raw_vec::handle_error>

100070ba <<alloc::string::String as core::fmt::Write>::write_str>:
100070ba:	1101                	addi	sp,sp,-32
100070bc:	ce06                	sw	ra,28(sp)
100070be:	cc22                	sw	s0,24(sp)
100070c0:	ca26                	sw	s1,20(sp)
100070c2:	c84a                	sw	s2,16(sp)
100070c4:	c64e                	sw	s3,12(sp)
100070c6:	c452                	sw	s4,8(sp)
100070c8:	1000                	addi	s0,sp,32
100070ca:	8932                	mv	s2,a2
100070cc:	84aa                	mv	s1,a0
100070ce:	4108                	lw	a0,0(a0)
100070d0:	0084a983          	lw	s3,8(s1)
100070d4:	41350533          	sub	a0,a0,s3
100070d8:	02c56563          	bltu	a0,a2,10007102 <<alloc::string::String as core::fmt::Write>::write_str+0x48>
100070dc:	40c8                	lw	a0,4(s1)
100070de:	954e                	add	a0,a0,s3
100070e0:	864a                	mv	a2,s2
100070e2:	00002097          	auipc	ra,0x2
100070e6:	68a080e7          	jalr	1674(ra) # 1000976c <memcpy>
100070ea:	994e                	add	s2,s2,s3
100070ec:	0124a423          	sw	s2,8(s1)
100070f0:	4501                	li	a0,0
100070f2:	40f2                	lw	ra,28(sp)
100070f4:	4462                	lw	s0,24(sp)
100070f6:	44d2                	lw	s1,20(sp)
100070f8:	4942                	lw	s2,16(sp)
100070fa:	49b2                	lw	s3,12(sp)
100070fc:	4a22                	lw	s4,8(sp)
100070fe:	6105                	addi	sp,sp,32
10007100:	8082                	ret
10007102:	8526                	mv	a0,s1
10007104:	8a2e                	mv	s4,a1
10007106:	85ce                	mv	a1,s3
10007108:	864a                	mv	a2,s2
1000710a:	00000097          	auipc	ra,0x0
1000710e:	caa080e7          	jalr	-854(ra) # 10006db4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10007112:	85d2                	mv	a1,s4
10007114:	0084a983          	lw	s3,8(s1)
10007118:	b7d1                	j	100070dc <<alloc::string::String as core::fmt::Write>::write_str+0x22>

1000711a <<alloc::string::String as core::fmt::Write>::write_char>:
1000711a:	1101                	addi	sp,sp,-32
1000711c:	ce06                	sw	ra,28(sp)
1000711e:	cc22                	sw	s0,24(sp)
10007120:	ca26                	sw	s1,20(sp)
10007122:	c84a                	sw	s2,16(sp)
10007124:	c64e                	sw	s3,12(sp)
10007126:	1000                	addi	s0,sp,32
10007128:	08000613          	li	a2,128
1000712c:	89aa                	mv	s3,a0
1000712e:	02c5fb63          	bgeu	a1,a2,10007164 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
10007132:	0009a503          	lw	a0,0(s3)
10007136:	0089a483          	lw	s1,8(s3)
1000713a:	00a49e63          	bne	s1,a0,10007156 <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
1000713e:	1000b637          	lui	a2,0x1000b
10007142:	5a860613          	addi	a2,a2,1448 # 1000b5a8 <.Lanon.b44582d197ea574d8712d3415ff70331.55>
10007146:	854e                	mv	a0,s3
10007148:	892e                	mv	s2,a1
1000714a:	85b2                	mv	a1,a2
1000714c:	00000097          	auipc	ra,0x0
10007150:	bde080e7          	jalr	-1058(ra) # 10006d2a <alloc::raw_vec::RawVec<T,A>::grow_one>
10007154:	85ca                	mv	a1,s2
10007156:	0049a503          	lw	a0,4(s3)
1000715a:	9526                	add	a0,a0,s1
1000715c:	0485                	addi	s1,s1,1
1000715e:	00b50023          	sb	a1,0(a0)
10007162:	a05d                	j	10007208 <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10007164:	00b5d513          	srli	a0,a1,0xb
10007168:	fe042423          	sw	zero,-24(s0)
1000716c:	e919                	bnez	a0,10007182 <<alloc::string::String as core::fmt::Write>::write_char+0x68>
1000716e:	fe940513          	addi	a0,s0,-23
10007172:	0065d613          	srli	a2,a1,0x6
10007176:	0c066613          	ori	a2,a2,192
1000717a:	fec40423          	sb	a2,-24(s0)
1000717e:	4909                	li	s2,2
10007180:	a8a1                	j	100071d8 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10007182:	0105d513          	srli	a0,a1,0x10
10007186:	e115                	bnez	a0,100071aa <<alloc::string::String as core::fmt::Write>::write_char+0x90>
10007188:	fea40513          	addi	a0,s0,-22
1000718c:	00c5d613          	srli	a2,a1,0xc
10007190:	01459693          	slli	a3,a1,0x14
10007194:	0e066613          	ori	a2,a2,224
10007198:	82e9                	srli	a3,a3,0x1a
1000719a:	08068693          	addi	a3,a3,128
1000719e:	fec40423          	sb	a2,-24(s0)
100071a2:	fed404a3          	sb	a3,-23(s0)
100071a6:	490d                	li	s2,3
100071a8:	a805                	j	100071d8 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
100071aa:	feb40513          	addi	a0,s0,-21
100071ae:	0125d613          	srli	a2,a1,0x12
100071b2:	00e59693          	slli	a3,a1,0xe
100071b6:	01459713          	slli	a4,a1,0x14
100071ba:	0f066613          	ori	a2,a2,240
100071be:	82e9                	srli	a3,a3,0x1a
100071c0:	8369                	srli	a4,a4,0x1a
100071c2:	08068693          	addi	a3,a3,128
100071c6:	08070713          	addi	a4,a4,128
100071ca:	fec40423          	sb	a2,-24(s0)
100071ce:	fed404a3          	sb	a3,-23(s0)
100071d2:	fee40523          	sb	a4,-22(s0)
100071d6:	4911                	li	s2,4
100071d8:	0009a603          	lw	a2,0(s3)
100071dc:	0089a483          	lw	s1,8(s3)
100071e0:	03f5f593          	andi	a1,a1,63
100071e4:	08058593          	addi	a1,a1,128
100071e8:	8e05                	sub	a2,a2,s1
100071ea:	00b50023          	sb	a1,0(a0)
100071ee:	03266763          	bltu	a2,s2,1000721c <<alloc::string::String as core::fmt::Write>::write_char+0x102>
100071f2:	0049a503          	lw	a0,4(s3)
100071f6:	9526                	add	a0,a0,s1
100071f8:	fe840593          	addi	a1,s0,-24
100071fc:	864a                	mv	a2,s2
100071fe:	00002097          	auipc	ra,0x2
10007202:	56e080e7          	jalr	1390(ra) # 1000976c <memcpy>
10007206:	94ca                	add	s1,s1,s2
10007208:	0099a423          	sw	s1,8(s3)
1000720c:	4501                	li	a0,0
1000720e:	40f2                	lw	ra,28(sp)
10007210:	4462                	lw	s0,24(sp)
10007212:	44d2                	lw	s1,20(sp)
10007214:	4942                	lw	s2,16(sp)
10007216:	49b2                	lw	s3,12(sp)
10007218:	6105                	addi	sp,sp,32
1000721a:	8082                	ret
1000721c:	854e                	mv	a0,s3
1000721e:	85a6                	mv	a1,s1
10007220:	864a                	mv	a2,s2
10007222:	00000097          	auipc	ra,0x0
10007226:	b92080e7          	jalr	-1134(ra) # 10006db4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
1000722a:	0089a483          	lw	s1,8(s3)
1000722e:	b7d1                	j	100071f2 <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

10007230 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
10007230:	7135                	addi	sp,sp,-160
10007232:	cf06                	sw	ra,156(sp)
10007234:	cd22                	sw	s0,152(sp)
10007236:	cb26                	sw	s1,148(sp)
10007238:	c94a                	sw	s2,144(sp)
1000723a:	c74e                	sw	s3,140(sp)
1000723c:	1100                	addi	s0,sp,160
1000723e:	89ae                	mv	s3,a1
10007240:	49cc                	lw	a1,20(a1)
10007242:	0105f613          	andi	a2,a1,16
10007246:	892a                	mv	s2,a0
10007248:	ee19                	bnez	a2,10007266 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
1000724a:	0205f513          	andi	a0,a1,32
1000724e:	e921                	bnez	a0,1000729e <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
10007250:	00092503          	lw	a0,0(s2)
10007254:	4585                	li	a1,1
10007256:	4485                	li	s1,1
10007258:	864e                	mv	a2,s3
1000725a:	00002097          	auipc	ra,0x2
1000725e:	0e0080e7          	jalr	224(ra) # 1000933a <core::fmt::num::imp::<impl u32>::_fmt>
10007262:	c959                	beqz	a0,100072f8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
10007264:	a28d                	j	100073c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10007266:	4781                	li	a5,0
10007268:	00092503          	lw	a0,0(s2)
1000726c:	feb40593          	addi	a1,s0,-21
10007270:	4629                	li	a2,10
10007272:	a809                	j	10007284 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10007274:	05768693          	addi	a3,a3,87
10007278:	8111                	srli	a0,a0,0x4
1000727a:	00d58023          	sb	a3,0(a1)
1000727e:	0785                	addi	a5,a5,1
10007280:	15fd                	addi	a1,a1,-1
10007282:	c929                	beqz	a0,100072d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10007284:	00f57693          	andi	a3,a0,15
10007288:	fec6f6e3          	bgeu	a3,a2,10007274 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
1000728c:	03068693          	addi	a3,a3,48
10007290:	8111                	srli	a0,a0,0x4
10007292:	00d58023          	sb	a3,0(a1)
10007296:	0785                	addi	a5,a5,1
10007298:	15fd                	addi	a1,a1,-1
1000729a:	f56d                	bnez	a0,10007284 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
1000729c:	a825                	j	100072d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
1000729e:	4781                	li	a5,0
100072a0:	00092503          	lw	a0,0(s2)
100072a4:	feb40593          	addi	a1,s0,-21
100072a8:	4629                	li	a2,10
100072aa:	a809                	j	100072bc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100072ac:	03768693          	addi	a3,a3,55
100072b0:	8111                	srli	a0,a0,0x4
100072b2:	00d58023          	sb	a3,0(a1)
100072b6:	0785                	addi	a5,a5,1
100072b8:	15fd                	addi	a1,a1,-1
100072ba:	cd09                	beqz	a0,100072d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
100072bc:	00f57693          	andi	a3,a0,15
100072c0:	fec6f6e3          	bgeu	a3,a2,100072ac <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
100072c4:	03068693          	addi	a3,a3,48
100072c8:	8111                	srli	a0,a0,0x4
100072ca:	00d58023          	sb	a3,0(a1)
100072ce:	0785                	addi	a5,a5,1
100072d0:	15fd                	addi	a1,a1,-1
100072d2:	f56d                	bnez	a0,100072bc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100072d4:	f6c40513          	addi	a0,s0,-148
100072d8:	8d1d                	sub	a0,a0,a5
100072da:	08050713          	addi	a4,a0,128
100072de:	1000b637          	lui	a2,0x1000b
100072e2:	7f560613          	addi	a2,a2,2037 # 1000b7f5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100072e6:	4585                	li	a1,1
100072e8:	4689                	li	a3,2
100072ea:	4485                	li	s1,1
100072ec:	854e                	mv	a0,s3
100072ee:	00001097          	auipc	ra,0x1
100072f2:	c24080e7          	jalr	-988(ra) # 10007f12 <core::fmt::Formatter::pad_integral>
100072f6:	e961                	bnez	a0,100073c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100072f8:	0209a583          	lw	a1,32(s3)
100072fc:	01c9a503          	lw	a0,28(s3)
10007300:	45d4                	lw	a3,12(a1)
10007302:	1000b5b7          	lui	a1,0x1000b
10007306:	72158593          	addi	a1,a1,1825 # 1000b721 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
1000730a:	4609                	li	a2,2
1000730c:	9682                	jalr	a3
1000730e:	c119                	beqz	a0,10007314 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
10007310:	4485                	li	s1,1
10007312:	a855                	j	100073c6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10007314:	0149a503          	lw	a0,20(s3)
10007318:	01057593          	andi	a1,a0,16
1000731c:	ed89                	bnez	a1,10007336 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
1000731e:	02057513          	andi	a0,a0,32
10007322:	e531                	bnez	a0,1000736e <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
10007324:	00492503          	lw	a0,4(s2)
10007328:	4585                	li	a1,1
1000732a:	864e                	mv	a2,s3
1000732c:	00002097          	auipc	ra,0x2
10007330:	00e080e7          	jalr	14(ra) # 1000933a <core::fmt::num::imp::<impl u32>::_fmt>
10007334:	a841                	j	100073c4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
10007336:	4781                	li	a5,0
10007338:	00492503          	lw	a0,4(s2)
1000733c:	feb40593          	addi	a1,s0,-21
10007340:	4629                	li	a2,10
10007342:	a809                	j	10007354 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10007344:	05768693          	addi	a3,a3,87
10007348:	8111                	srli	a0,a0,0x4
1000734a:	00d58023          	sb	a3,0(a1)
1000734e:	0785                	addi	a5,a5,1
10007350:	15fd                	addi	a1,a1,-1
10007352:	c929                	beqz	a0,100073a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10007354:	00f57693          	andi	a3,a0,15
10007358:	fec6f6e3          	bgeu	a3,a2,10007344 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
1000735c:	03068693          	addi	a3,a3,48
10007360:	8111                	srli	a0,a0,0x4
10007362:	00d58023          	sb	a3,0(a1)
10007366:	0785                	addi	a5,a5,1
10007368:	15fd                	addi	a1,a1,-1
1000736a:	f56d                	bnez	a0,10007354 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
1000736c:	a825                	j	100073a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000736e:	4781                	li	a5,0
10007370:	00492503          	lw	a0,4(s2)
10007374:	feb40593          	addi	a1,s0,-21
10007378:	4629                	li	a2,10
1000737a:	a809                	j	1000738c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
1000737c:	03768693          	addi	a3,a3,55
10007380:	8111                	srli	a0,a0,0x4
10007382:	00d58023          	sb	a3,0(a1)
10007386:	0785                	addi	a5,a5,1
10007388:	15fd                	addi	a1,a1,-1
1000738a:	cd09                	beqz	a0,100073a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
1000738c:	00f57693          	andi	a3,a0,15
10007390:	fec6f6e3          	bgeu	a3,a2,1000737c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
10007394:	03068693          	addi	a3,a3,48
10007398:	8111                	srli	a0,a0,0x4
1000739a:	00d58023          	sb	a3,0(a1)
1000739e:	0785                	addi	a5,a5,1
100073a0:	15fd                	addi	a1,a1,-1
100073a2:	f56d                	bnez	a0,1000738c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
100073a4:	f6c40513          	addi	a0,s0,-148
100073a8:	8d1d                	sub	a0,a0,a5
100073aa:	08050713          	addi	a4,a0,128
100073ae:	1000b637          	lui	a2,0x1000b
100073b2:	7f560613          	addi	a2,a2,2037 # 1000b7f5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100073b6:	4585                	li	a1,1
100073b8:	4689                	li	a3,2
100073ba:	854e                	mv	a0,s3
100073bc:	00001097          	auipc	ra,0x1
100073c0:	b56080e7          	jalr	-1194(ra) # 10007f12 <core::fmt::Formatter::pad_integral>
100073c4:	84aa                	mv	s1,a0
100073c6:	8526                	mv	a0,s1
100073c8:	40fa                	lw	ra,156(sp)
100073ca:	446a                	lw	s0,152(sp)
100073cc:	44da                	lw	s1,148(sp)
100073ce:	494a                	lw	s2,144(sp)
100073d0:	49ba                	lw	s3,140(sp)
100073d2:	610d                	addi	sp,sp,160
100073d4:	8082                	ret

100073d6 <core::char::methods::<impl char>::escape_debug_ext>:
100073d6:	7179                	addi	sp,sp,-48
100073d8:	d606                	sw	ra,44(sp)
100073da:	d422                	sw	s0,40(sp)
100073dc:	d226                	sw	s1,36(sp)
100073de:	d04a                	sw	s2,32(sp)
100073e0:	1800                	addi	s0,sp,48
100073e2:	02700693          	li	a3,39
100073e6:	02b6e163          	bltu	a3,a1,10007408 <core::char::methods::<impl char>::escape_debug_ext+0x32>
100073ea:	00259693          	slli	a3,a1,0x2
100073ee:	1000b737          	lui	a4,0x1000b
100073f2:	5d870713          	addi	a4,a4,1496 # 1000b5d8 <.LJTI68_0>
100073f6:	96ba                	add	a3,a3,a4
100073f8:	4294                	lw	a3,0(a3)
100073fa:	8682                	jr	a3
100073fc:	658d                	lui	a1,0x3
100073fe:	20000613          	li	a2,512
10007402:	05c58593          	addi	a1,a1,92 # 305c <.Ldebug_abbrev0+0x217>
10007406:	acfd                	j	10007704 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10007408:	05c00693          	li	a3,92
1000740c:	00d59863          	bne	a1,a3,1000741c <core::char::methods::<impl char>::escape_debug_ext+0x46>
10007410:	6599                	lui	a1,0x6
10007412:	20000613          	li	a2,512
10007416:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0x810>
1000741a:	a4ed                	j	10007704 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000741c:	8a05                	andi	a2,a2,1
1000741e:	18060463          	beqz	a2,100075a6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10007422:	2ff00613          	li	a2,767
10007426:	18b67063          	bgeu	a2,a1,100075a6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
1000742a:	892a                	mv	s2,a0
1000742c:	852e                	mv	a0,a1
1000742e:	84ae                	mv	s1,a1
10007430:	00002097          	auipc	ra,0x2
10007434:	170080e7          	jalr	368(ra) # 100095a0 <core::unicode::unicode_data::grapheme_extend::lookup_slow>
10007438:	85a6                	mv	a1,s1
1000743a:	862a                	mv	a2,a0
1000743c:	854a                	mv	a0,s2
1000743e:	16060463          	beqz	a2,100075a6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10007442:	0015d313          	srli	t1,a1,0x1
10007446:	555552b7          	lui	t0,0x55555
1000744a:	333338b7          	lui	a7,0x33333
1000744e:	0f0f1837          	lui	a6,0xf0f1
10007452:	0145d393          	srli	t2,a1,0x14
10007456:	1000a937          	lui	s2,0x1000a
1000745a:	36490913          	addi	s2,s2,868 # 1000a364 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x80>
1000745e:	00c59e13          	slli	t3,a1,0xc
10007462:	01059e93          	slli	t4,a1,0x10
10007466:	01459f13          	slli	t5,a1,0x14
1000746a:	01859f93          	slli	t6,a1,0x18
1000746e:	0065e633          	or	a2,a1,t1
10007472:	89bd                	andi	a1,a1,15
10007474:	93ca                	add	t2,t2,s2
10007476:	01ce5713          	srli	a4,t3,0x1c
1000747a:	01ced793          	srli	a5,t4,0x1c
1000747e:	01cf5493          	srli	s1,t5,0x1c
10007482:	01cfd693          	srli	a3,t6,0x1c
10007486:	95ca                	add	a1,a1,s2
10007488:	974a                	add	a4,a4,s2
1000748a:	97ca                	add	a5,a5,s2
1000748c:	94ca                	add	s1,s1,s2
1000748e:	9936                	add	s2,s2,a3
10007490:	00265693          	srli	a3,a2,0x2
10007494:	8e55                	or	a2,a2,a3
10007496:	00465693          	srli	a3,a2,0x4
1000749a:	8e55                	or	a2,a2,a3
1000749c:	00865693          	srli	a3,a2,0x8
100074a0:	8e55                	or	a2,a2,a3
100074a2:	01010337          	lui	t1,0x1010
100074a6:	0003c683          	lbu	a3,0(t2)
100074aa:	00074703          	lbu	a4,0(a4)
100074ae:	0007c783          	lbu	a5,0(a5)
100074b2:	0004c483          	lbu	s1,0(s1)
100074b6:	fc041c23          	sh	zero,-40(s0)
100074ba:	fc040d23          	sb	zero,-38(s0)
100074be:	fcd40da3          	sb	a3,-37(s0)
100074c2:	fce40e23          	sb	a4,-36(s0)
100074c6:	07d00393          	li	t2,125
100074ca:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45515555>
100074ce:	00094683          	lbu	a3,0(s2)
100074d2:	0005c583          	lbu	a1,0(a1)
100074d6:	fcf40ea3          	sb	a5,-35(s0)
100074da:	fc940f23          	sb	s1,-34(s0)
100074de:	fcd40fa3          	sb	a3,-33(s0)
100074e2:	fe7400a3          	sb	t2,-31(s0)
100074e6:	01065693          	srli	a3,a2,0x10
100074ea:	8e55                	or	a2,a2,a3
100074ec:	fff64613          	not	a2,a2
100074f0:	00165693          	srli	a3,a2,0x1
100074f4:	8ef9                	and	a3,a3,a4
100074f6:	fd840713          	addi	a4,s0,-40
100074fa:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x232f3333>
100074fe:	9a79                	andi	a2,a2,-2
10007500:	8e15                	sub	a2,a2,a3
10007502:	00f676b3          	and	a3,a2,a5
10007506:	8209                	srli	a2,a2,0x2
10007508:	8e7d                	and	a2,a2,a5
1000750a:	05c00893          	li	a7,92
1000750e:	9636                	add	a2,a2,a3
10007510:	00465693          	srli	a3,a2,0x4
10007514:	9636                	add	a2,a2,a3
10007516:	07500693          	li	a3,117
1000751a:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
1000751e:	8e65                	and	a2,a2,s1
10007520:	07b00493          	li	s1,123
10007524:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10007528:	02f60633          	mul	a2,a2,a5
1000752c:	8269                	srli	a2,a2,0x1a
1000752e:	ffe60793          	addi	a5,a2,-2
10007532:	963a                	add	a2,a2,a4
10007534:	973e                	add	a4,a4,a5
10007536:	01170023          	sb	a7,0(a4)
1000753a:	fed60fa3          	sb	a3,-1(a2)
1000753e:	00960023          	sb	s1,0(a2)
10007542:	feb40023          	sb	a1,-32(s0)
10007546:	fd842583          	lw	a1,-40(s0)
1000754a:	fdc42603          	lw	a2,-36(s0)
1000754e:	fe041683          	lh	a3,-32(s0)
10007552:	4729                	li	a4,10
10007554:	c10c                	sw	a1,0(a0)
10007556:	c150                	sw	a2,4(a0)
10007558:	00d51423          	sh	a3,8(a0)
1000755c:	00f50523          	sb	a5,10(a0)
10007560:	00e505a3          	sb	a4,11(a0)
10007564:	50b2                	lw	ra,44(sp)
10007566:	5422                	lw	s0,40(sp)
10007568:	5492                	lw	s1,36(sp)
1000756a:	5902                	lw	s2,32(sp)
1000756c:	6145                	addi	sp,sp,48
1000756e:	8082                	ret
10007570:	659d                	lui	a1,0x7
10007572:	20000613          	li	a2,512
10007576:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x1a10>
1000757a:	a269                	j	10007704 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000757c:	10067613          	andi	a2,a2,256
10007580:	c21d                	beqz	a2,100075a6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10007582:	6589                	lui	a1,0x2
10007584:	20000613          	li	a2,512
10007588:	75c58593          	addi	a1,a1,1884 # 275c <.Ldebug_abbrev0+0x53>
1000758c:	aaa5                	j	10007704 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000758e:	659d                	lui	a1,0x7
10007590:	a2b5                	j	100076fc <core::char::methods::<impl char>::escape_debug_ext+0x326>
10007592:	659d                	lui	a1,0x7
10007594:	20000613          	li	a2,512
10007598:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x2010>
1000759c:	a2a5                	j	10007704 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000759e:	0622                	slli	a2,a2,0x8
100075a0:	8261                	srli	a2,a2,0x18
100075a2:	14061c63          	bnez	a2,100076fa <core::char::methods::<impl char>::escape_debug_ext+0x324>
100075a6:	892a                	mv	s2,a0
100075a8:	84ae                	mv	s1,a1
100075aa:	852e                	mv	a0,a1
100075ac:	00002097          	auipc	ra,0x2
100075b0:	9f2080e7          	jalr	-1550(ra) # 10008f9e <core::unicode::printable::is_printable>
100075b4:	cd09                	beqz	a0,100075ce <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
100075b6:	08000513          	li	a0,128
100075ba:	00a90023          	sb	a0,0(s2)
100075be:	00992223          	sw	s1,4(s2)
100075c2:	50b2                	lw	ra,44(sp)
100075c4:	5422                	lw	s0,40(sp)
100075c6:	5492                	lw	s1,36(sp)
100075c8:	5902                	lw	s2,32(sp)
100075ca:	6145                	addi	sp,sp,48
100075cc:	8082                	ret
100075ce:	86a6                	mv	a3,s1
100075d0:	0014d313          	srli	t1,s1,0x1
100075d4:	555552b7          	lui	t0,0x55555
100075d8:	333338b7          	lui	a7,0x33333
100075dc:	0f0f1837          	lui	a6,0xf0f1
100075e0:	0144d393          	srli	t2,s1,0x14
100075e4:	1000a7b7          	lui	a5,0x1000a
100075e8:	36478793          	addi	a5,a5,868 # 1000a364 <.Lanon.6c7426022301892b10c480570ca65a27.3+0x80>
100075ec:	00c49513          	slli	a0,s1,0xc
100075f0:	01049593          	slli	a1,s1,0x10
100075f4:	01449613          	slli	a2,s1,0x14
100075f8:	01849713          	slli	a4,s1,0x18
100075fc:	0064e4b3          	or	s1,s1,t1
10007600:	8abd                	andi	a3,a3,15
10007602:	93be                	add	t2,t2,a5
10007604:	8171                	srli	a0,a0,0x1c
10007606:	81f1                	srli	a1,a1,0x1c
10007608:	8271                	srli	a2,a2,0x1c
1000760a:	8371                	srli	a4,a4,0x1c
1000760c:	96be                	add	a3,a3,a5
1000760e:	953e                	add	a0,a0,a5
10007610:	95be                	add	a1,a1,a5
10007612:	963e                	add	a2,a2,a5
10007614:	973e                	add	a4,a4,a5
10007616:	0024d793          	srli	a5,s1,0x2
1000761a:	8cdd                	or	s1,s1,a5
1000761c:	0044d793          	srli	a5,s1,0x4
10007620:	8cdd                	or	s1,s1,a5
10007622:	0084d793          	srli	a5,s1,0x8
10007626:	8fc5                	or	a5,a5,s1
10007628:	01010337          	lui	t1,0x1010
1000762c:	0003c483          	lbu	s1,0(t2)
10007630:	00054503          	lbu	a0,0(a0)
10007634:	0005c583          	lbu	a1,0(a1)
10007638:	00064603          	lbu	a2,0(a2)
1000763c:	fe041223          	sh	zero,-28(s0)
10007640:	fe040323          	sb	zero,-26(s0)
10007644:	fe9403a3          	sb	s1,-25(s0)
10007648:	fea40423          	sb	a0,-24(s0)
1000764c:	07d00513          	li	a0,125
10007650:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45515555>
10007654:	00074703          	lbu	a4,0(a4)
10007658:	0006c683          	lbu	a3,0(a3)
1000765c:	feb404a3          	sb	a1,-23(s0)
10007660:	fec40523          	sb	a2,-22(s0)
10007664:	fee405a3          	sb	a4,-21(s0)
10007668:	fea406a3          	sb	a0,-19(s0)
1000766c:	0107d513          	srli	a0,a5,0x10
10007670:	8d5d                	or	a0,a0,a5
10007672:	fff54513          	not	a0,a0
10007676:	00155593          	srli	a1,a0,0x1
1000767a:	8de5                	and	a1,a1,s1
1000767c:	fe440613          	addi	a2,s0,-28
10007680:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x232f3333>
10007684:	9979                	andi	a0,a0,-2
10007686:	8d0d                	sub	a0,a0,a1
10007688:	00e575b3          	and	a1,a0,a4
1000768c:	8109                	srli	a0,a0,0x2
1000768e:	8d79                	and	a0,a0,a4
10007690:	05c00713          	li	a4,92
10007694:	952e                	add	a0,a0,a1
10007696:	00455593          	srli	a1,a0,0x4
1000769a:	952e                	add	a0,a0,a1
1000769c:	07500593          	li	a1,117
100076a0:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a77d9>
100076a4:	8d7d                	and	a0,a0,a5
100076a6:	07b00793          	li	a5,123
100076aa:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
100076ae:	02950533          	mul	a0,a0,s1
100076b2:	8169                	srli	a0,a0,0x1a
100076b4:	ffe50493          	addi	s1,a0,-2
100076b8:	9532                	add	a0,a0,a2
100076ba:	9626                	add	a2,a2,s1
100076bc:	00e60023          	sb	a4,0(a2)
100076c0:	feb50fa3          	sb	a1,-1(a0)
100076c4:	00f50023          	sb	a5,0(a0)
100076c8:	fed40623          	sb	a3,-20(s0)
100076cc:	fe442503          	lw	a0,-28(s0)
100076d0:	fe842583          	lw	a1,-24(s0)
100076d4:	fec41603          	lh	a2,-20(s0)
100076d8:	46a9                	li	a3,10
100076da:	00a92023          	sw	a0,0(s2)
100076de:	00b92223          	sw	a1,4(s2)
100076e2:	00c91423          	sh	a2,8(s2)
100076e6:	00990523          	sb	s1,10(s2)
100076ea:	00d905a3          	sb	a3,11(s2)
100076ee:	50b2                	lw	ra,44(sp)
100076f0:	5422                	lw	s0,40(sp)
100076f2:	5492                	lw	s1,36(sp)
100076f4:	5902                	lw	s2,32(sp)
100076f6:	6145                	addi	sp,sp,48
100076f8:	8082                	ret
100076fa:	6589                	lui	a1,0x2
100076fc:	20000613          	li	a2,512
10007700:	25c58593          	addi	a1,a1,604 # 225c <.Lline_table_start0+0x36c>
10007704:	c10c                	sw	a1,0(a0)
10007706:	00051223          	sh	zero,4(a0)
1000770a:	00051323          	sh	zero,6(a0)
1000770e:	00051423          	sh	zero,8(a0)
10007712:	00c51523          	sh	a2,10(a0)
10007716:	50b2                	lw	ra,44(sp)
10007718:	5422                	lw	s0,40(sp)
1000771a:	5492                	lw	s1,36(sp)
1000771c:	5902                	lw	s2,32(sp)
1000771e:	6145                	addi	sp,sp,48
10007720:	8082                	ret

10007722 <core::option::unwrap_failed>:
10007722:	1141                	addi	sp,sp,-16
10007724:	c606                	sw	ra,12(sp)
10007726:	c422                	sw	s0,8(sp)
10007728:	0800                	addi	s0,sp,16
1000772a:	862a                	mv	a2,a0
1000772c:	1000b537          	lui	a0,0x1000b
10007730:	72350513          	addi	a0,a0,1827 # 1000b723 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
10007734:	02b00593          	li	a1,43
10007738:	00000097          	auipc	ra,0x0
1000773c:	07a080e7          	jalr	122(ra) # 100077b2 <core::panicking::panic>

10007740 <core::panicking::panic_fmt>:
10007740:	1101                	addi	sp,sp,-32
10007742:	ce06                	sw	ra,28(sp)
10007744:	cc22                	sw	s0,24(sp)
10007746:	1000                	addi	s0,sp,32
10007748:	4605                	li	a2,1
1000774a:	fea42623          	sw	a0,-20(s0)
1000774e:	feb42823          	sw	a1,-16(s0)
10007752:	fec41a23          	sh	a2,-12(s0)
10007756:	fec40513          	addi	a0,s0,-20
1000775a:	ffffa097          	auipc	ra,0xffffa
1000775e:	0d8080e7          	jalr	216(ra) # 10001832 <rust_begin_unwind>

10007762 <core::panicking::panic_nounwind_fmt>:
10007762:	7179                	addi	sp,sp,-48
10007764:	d606                	sw	ra,44(sp)
10007766:	d422                	sw	s0,40(sp)
10007768:	1800                	addi	s0,sp,48
1000776a:	01052803          	lw	a6,16(a0)
1000776e:	01452883          	lw	a7,20(a0)
10007772:	411c                	lw	a5,0(a0)
10007774:	4154                	lw	a3,4(a0)
10007776:	4518                	lw	a4,8(a0)
10007778:	4548                	lw	a0,12(a0)
1000777a:	ff042223          	sw	a6,-28(s0)
1000777e:	ff142423          	sw	a7,-24(s0)
10007782:	fd440813          	addi	a6,s0,-44
10007786:	fcf42a23          	sw	a5,-44(s0)
1000778a:	fcd42c23          	sw	a3,-40(s0)
1000778e:	fce42e23          	sw	a4,-36(s0)
10007792:	fea42023          	sw	a0,-32(s0)
10007796:	ff042623          	sw	a6,-20(s0)
1000779a:	fec42823          	sw	a2,-16(s0)
1000779e:	fe040a23          	sb	zero,-12(s0)
100077a2:	feb40aa3          	sb	a1,-11(s0)
100077a6:	fec40513          	addi	a0,s0,-20
100077aa:	ffffa097          	auipc	ra,0xffffa
100077ae:	088080e7          	jalr	136(ra) # 10001832 <rust_begin_unwind>

100077b2 <core::panicking::panic>:
100077b2:	7179                	addi	sp,sp,-48
100077b4:	d606                	sw	ra,44(sp)
100077b6:	d422                	sw	s0,40(sp)
100077b8:	1800                	addi	s0,sp,48
100077ba:	fea42823          	sw	a0,-16(s0)
100077be:	feb42a23          	sw	a1,-12(s0)
100077c2:	ff040513          	addi	a0,s0,-16
100077c6:	4585                	li	a1,1
100077c8:	fe042423          	sw	zero,-24(s0)
100077cc:	4691                	li	a3,4
100077ce:	fca42c23          	sw	a0,-40(s0)
100077d2:	fcb42e23          	sw	a1,-36(s0)
100077d6:	fed42023          	sw	a3,-32(s0)
100077da:	fe042223          	sw	zero,-28(s0)
100077de:	fd840513          	addi	a0,s0,-40
100077e2:	85b2                	mv	a1,a2
100077e4:	00000097          	auipc	ra,0x0
100077e8:	f5c080e7          	jalr	-164(ra) # 10007740 <core::panicking::panic_fmt>

100077ec <core::panicking::panic_nounwind>:
100077ec:	7179                	addi	sp,sp,-48
100077ee:	d606                	sw	ra,44(sp)
100077f0:	d422                	sw	s0,40(sp)
100077f2:	1800                	addi	s0,sp,48
100077f4:	fea42823          	sw	a0,-16(s0)
100077f8:	feb42a23          	sw	a1,-12(s0)
100077fc:	ff040513          	addi	a0,s0,-16
10007800:	4585                	li	a1,1
10007802:	fe042423          	sw	zero,-24(s0)
10007806:	4611                	li	a2,4
10007808:	fca42c23          	sw	a0,-40(s0)
1000780c:	fcb42e23          	sw	a1,-36(s0)
10007810:	fec42023          	sw	a2,-32(s0)
10007814:	fe042223          	sw	zero,-28(s0)
10007818:	1000b637          	lui	a2,0x1000b
1000781c:	76c60613          	addi	a2,a2,1900 # 1000b76c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
10007820:	fd840513          	addi	a0,s0,-40
10007824:	4581                	li	a1,0
10007826:	00000097          	auipc	ra,0x0
1000782a:	f3c080e7          	jalr	-196(ra) # 10007762 <core::panicking::panic_nounwind_fmt>

1000782e <core::panicking::panic_explicit>:
1000782e:	7179                	addi	sp,sp,-48
10007830:	d606                	sw	ra,44(sp)
10007832:	d422                	sw	s0,40(sp)
10007834:	1800                	addi	s0,sp,48
10007836:	85aa                	mv	a1,a0
10007838:	1000b537          	lui	a0,0x1000b
1000783c:	78c50513          	addi	a0,a0,1932 # 1000b78c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.230>
10007840:	10009637          	lui	a2,0x10009
10007844:	4c260613          	addi	a2,a2,1218 # 100094c2 <<&T as core::fmt::Display>::fmt>
10007848:	1000a6b7          	lui	a3,0x1000a
1000784c:	b4468693          	addi	a3,a3,-1212 # 10009b44 <.Lanon.90d482922c46e39667f03cc0cc0499d8.2+0xe4>
10007850:	4705                	li	a4,1
10007852:	fe042423          	sw	zero,-24(s0)
10007856:	fea42823          	sw	a0,-16(s0)
1000785a:	fec42a23          	sw	a2,-12(s0)
1000785e:	ff040513          	addi	a0,s0,-16
10007862:	fcd42c23          	sw	a3,-40(s0)
10007866:	fce42e23          	sw	a4,-36(s0)
1000786a:	fea42023          	sw	a0,-32(s0)
1000786e:	fee42223          	sw	a4,-28(s0)
10007872:	fd840513          	addi	a0,s0,-40
10007876:	00000097          	auipc	ra,0x0
1000787a:	eca080e7          	jalr	-310(ra) # 10007740 <core::panicking::panic_fmt>

1000787e <core::panicking::panic_bounds_check>:
1000787e:	7139                	addi	sp,sp,-64
10007880:	de06                	sw	ra,60(sp)
10007882:	dc22                	sw	s0,56(sp)
10007884:	0080                	addi	s0,sp,64
10007886:	fca42423          	sw	a0,-56(s0)
1000788a:	fcb42623          	sw	a1,-52(s0)
1000788e:	fcc40513          	addi	a0,s0,-52
10007892:	100095b7          	lui	a1,0x10009
10007896:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000789a:	fc840693          	addi	a3,s0,-56
1000789e:	1000b737          	lui	a4,0x1000b
100078a2:	7a870713          	addi	a4,a4,1960 # 1000b7a8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
100078a6:	4789                	li	a5,2
100078a8:	fe042023          	sw	zero,-32(s0)
100078ac:	fea42423          	sw	a0,-24(s0)
100078b0:	feb42623          	sw	a1,-20(s0)
100078b4:	fed42823          	sw	a3,-16(s0)
100078b8:	f8040693          	addi	a3,s0,-128
100078bc:	daec                	sw	a1,116(a3)
100078be:	fe840513          	addi	a0,s0,-24
100078c2:	cab8                	sw	a4,80(a3)
100078c4:	cafc                	sw	a5,84(a3)
100078c6:	cea8                	sw	a0,88(a3)
100078c8:	cefc                	sw	a5,92(a3)
100078ca:	fd040513          	addi	a0,s0,-48
100078ce:	85b2                	mv	a1,a2
100078d0:	00000097          	auipc	ra,0x0
100078d4:	e70080e7          	jalr	-400(ra) # 10007740 <core::panicking::panic_fmt>

100078d8 <core::result::unwrap_failed>:
100078d8:	7139                	addi	sp,sp,-64
100078da:	de06                	sw	ra,60(sp)
100078dc:	dc22                	sw	s0,56(sp)
100078de:	0080                	addi	s0,sp,64
100078e0:	fca42023          	sw	a0,-64(s0)
100078e4:	fcb42223          	sw	a1,-60(s0)
100078e8:	fcc42423          	sw	a2,-56(s0)
100078ec:	fcd42623          	sw	a3,-52(s0)
100078f0:	fc040813          	addi	a6,s0,-64
100078f4:	100098b7          	lui	a7,0x10009
100078f8:	4c288893          	addi	a7,a7,1218 # 100094c2 <<&T as core::fmt::Display>::fmt>
100078fc:	fc840613          	addi	a2,s0,-56
10007900:	100096b7          	lui	a3,0x10009
10007904:	4ac68693          	addi	a3,a3,1196 # 100094ac <<&T as core::fmt::Debug>::fmt>
10007908:	1000b7b7          	lui	a5,0x1000b
1000790c:	7bc78793          	addi	a5,a5,1980 # 1000b7bc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
10007910:	4509                	li	a0,2
10007912:	fe042023          	sw	zero,-32(s0)
10007916:	fe840593          	addi	a1,s0,-24
1000791a:	ff042423          	sw	a6,-24(s0)
1000791e:	ff142623          	sw	a7,-20(s0)
10007922:	fec42823          	sw	a2,-16(s0)
10007926:	fed42a23          	sw	a3,-12(s0)
1000792a:	fcf42823          	sw	a5,-48(s0)
1000792e:	fca42a23          	sw	a0,-44(s0)
10007932:	fcb42c23          	sw	a1,-40(s0)
10007936:	fca42e23          	sw	a0,-36(s0)
1000793a:	fd040513          	addi	a0,s0,-48
1000793e:	85ba                	mv	a1,a4
10007940:	00000097          	auipc	ra,0x0
10007944:	e00080e7          	jalr	-512(ra) # 10007740 <core::panicking::panic_fmt>

10007948 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
10007948:	715d                	addi	sp,sp,-80
1000794a:	c686                	sw	ra,76(sp)
1000794c:	c4a2                	sw	s0,72(sp)
1000794e:	c2a6                	sw	s1,68(sp)
10007950:	c0ca                	sw	s2,64(sp)
10007952:	de4e                	sw	s3,60(sp)
10007954:	dc52                	sw	s4,56(sp)
10007956:	da56                	sw	s5,52(sp)
10007958:	d85a                	sw	s6,48(sp)
1000795a:	d65e                	sw	s7,44(sp)
1000795c:	d462                	sw	s8,40(sp)
1000795e:	d266                	sw	s9,36(sp)
10007960:	d06a                	sw	s10,32(sp)
10007962:	ce6e                	sw	s11,28(sp)
10007964:	0880                	addi	s0,sp,80
10007966:	8c32                	mv	s8,a2
10007968:	892e                	mv	s2,a1
1000796a:	4981                	li	s3,0
1000796c:	4b01                	li	s6,0
1000796e:	4b81                	li	s7,0
10007970:	0a0a15b7          	lui	a1,0xa0a1
10007974:	01010637          	lui	a2,0x1010
10007978:	4114                	lw	a3,0(a0)
1000797a:	fcd42223          	sw	a3,-60(s0)
1000797e:	4154                	lw	a3,4(a0)
10007980:	fcd42023          	sw	a3,-64(s0)
10007984:	4508                	lw	a0,8(a0)
10007986:	fca42423          	sw	a0,-56(s0)
1000798a:	fff90513          	addi	a0,s2,-1
1000798e:	faa42c23          	sw	a0,-72(s0)
10007992:	41800533          	neg	a0,s8
10007996:	faa42e23          	sw	a0,-68(s0)
1000799a:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa0572d4>
1000799e:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc69ca>
100079a2:	4d29                	li	s10,10
100079a4:	80808537          	lui	a0,0x80808
100079a8:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x707c8080>
100079ac:	a815                	j	100079e0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
100079ae:	fb842503          	lw	a0,-72(s0)
100079b2:	9556                	add	a0,a0,s5
100079b4:	00054503          	lbu	a0,0(a0)
100079b8:	1559                	addi	a0,a0,-10
100079ba:	00153513          	seqz	a0,a0
100079be:	fc842583          	lw	a1,-56(s0)
100079c2:	00a58023          	sb	a0,0(a1)
100079c6:	fc042503          	lw	a0,-64(s0)
100079ca:	4554                	lw	a3,12(a0)
100079cc:	413a8633          	sub	a2,s5,s3
100079d0:	013905b3          	add	a1,s2,s3
100079d4:	fc442503          	lw	a0,-60(s0)
100079d8:	9682                	jalr	a3
100079da:	89a6                	mv	s3,s1
100079dc:	12051863          	bnez	a0,10007b0c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
100079e0:	001bf513          	andi	a0,s7,1
100079e4:	12051263          	bnez	a0,10007b08 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
100079e8:	016c7763          	bgeu	s8,s6,100079f6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
100079ec:	0f3c1663          	bne	s8,s3,10007ad8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
100079f0:	aa21                	j	10007b08 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
100079f2:	ff6c6de3          	bltu	s8,s6,100079ec <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
100079f6:	416c0833          	sub	a6,s8,s6
100079fa:	01690533          	add	a0,s2,s6
100079fe:	459d                	li	a1,7
10007a00:	0305e263          	bltu	a1,a6,10007a24 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
10007a04:	0d6c0763          	beq	s8,s6,10007ad2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007a08:	4581                	li	a1,0
10007a0a:	fbc42603          	lw	a2,-68(s0)
10007a0e:	965a                	add	a2,a2,s6
10007a10:	86aa                	mv	a3,a0
10007a12:	0006c703          	lbu	a4,0(a3)
10007a16:	09a70863          	beq	a4,s10,10007aa6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10007a1a:	15fd                	addi	a1,a1,-1
10007a1c:	0685                	addi	a3,a3,1
10007a1e:	feb61ae3          	bne	a2,a1,10007a12 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
10007a22:	a845                	j	10007ad2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007a24:	00350713          	addi	a4,a0,3
10007a28:	9b71                	andi	a4,a4,-4
10007a2a:	40a70633          	sub	a2,a4,a0
10007a2e:	c205                	beqz	a2,10007a4e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
10007a30:	4681                	li	a3,0
10007a32:	00d505b3          	add	a1,a0,a3
10007a36:	0005c583          	lbu	a1,0(a1)
10007a3a:	07a58863          	beq	a1,s10,10007aaa <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
10007a3e:	0685                	addi	a3,a3,1
10007a40:	fed619e3          	bne	a2,a3,10007a32 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
10007a44:	ff880693          	addi	a3,a6,-8
10007a48:	00c6f563          	bgeu	a3,a2,10007a52 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
10007a4c:	a81d                	j	10007a82 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10007a4e:	ff880693          	addi	a3,a6,-8
10007a52:	4591                	li	a1,4
10007a54:	972e                	add	a4,a4,a1
10007a56:	ffc72783          	lw	a5,-4(a4)
10007a5a:	4304                	lw	s1,0(a4)
10007a5c:	0147c5b3          	xor	a1,a5,s4
10007a60:	0144c4b3          	xor	s1,s1,s4
10007a64:	40bc85b3          	sub	a1,s9,a1
10007a68:	8ddd                	or	a1,a1,a5
10007a6a:	409c87b3          	sub	a5,s9,s1
10007a6e:	8fc5                	or	a5,a5,s1
10007a70:	8dfd                	and	a1,a1,a5
10007a72:	01b5f5b3          	and	a1,a1,s11
10007a76:	01b59663          	bne	a1,s11,10007a82 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10007a7a:	0621                	addi	a2,a2,8
10007a7c:	0721                	addi	a4,a4,8
10007a7e:	fcc6fce3          	bgeu	a3,a2,10007a56 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
10007a82:	04c80863          	beq	a6,a2,10007ad2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007a86:	00c506b3          	add	a3,a0,a2
10007a8a:	40c005b3          	neg	a1,a2
10007a8e:	fbc42603          	lw	a2,-68(s0)
10007a92:	965a                	add	a2,a2,s6
10007a94:	0006c703          	lbu	a4,0(a3)
10007a98:	01a70763          	beq	a4,s10,10007aa6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10007a9c:	15fd                	addi	a1,a1,-1
10007a9e:	0685                	addi	a3,a3,1
10007aa0:	feb61ae3          	bne	a2,a1,10007a94 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
10007aa4:	a03d                	j	10007ad2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007aa6:	40b006b3          	neg	a3,a1
10007aaa:	016685b3          	add	a1,a3,s6
10007aae:	00158b13          	addi	s6,a1,1
10007ab2:	f585f0e3          	bgeu	a1,s8,100079f2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007ab6:	9536                	add	a0,a0,a3
10007ab8:	00054503          	lbu	a0,0(a0)
10007abc:	f3a51be3          	bne	a0,s10,100079f2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007ac0:	4b81                	li	s7,0
10007ac2:	84da                	mv	s1,s6
10007ac4:	8ada                	mv	s5,s6
10007ac6:	fc842503          	lw	a0,-56(s0)
10007aca:	00054503          	lbu	a0,0(a0)
10007ace:	c90d                	beqz	a0,10007b00 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10007ad0:	a821                	j	10007ae8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10007ad2:	8b62                	mv	s6,s8
10007ad4:	033c0a63          	beq	s8,s3,10007b08 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10007ad8:	4b85                	li	s7,1
10007ada:	84ce                	mv	s1,s3
10007adc:	8ae2                	mv	s5,s8
10007ade:	fc842503          	lw	a0,-56(s0)
10007ae2:	00054503          	lbu	a0,0(a0)
10007ae6:	cd09                	beqz	a0,10007b00 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10007ae8:	fc042503          	lw	a0,-64(s0)
10007aec:	4554                	lw	a3,12(a0)
10007aee:	4611                	li	a2,4
10007af0:	fc442503          	lw	a0,-60(s0)
10007af4:	1000a5b7          	lui	a1,0x1000a
10007af8:	d4858593          	addi	a1,a1,-696 # 10009d48 <.Lanon.79b279551ed7c39f9806ea85466c934e.4+0x1c>
10007afc:	9682                	jalr	a3
10007afe:	e519                	bnez	a0,10007b0c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10007b00:	eb3a97e3          	bne	s5,s3,100079ae <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
10007b04:	4501                	li	a0,0
10007b06:	bd65                	j	100079be <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
10007b08:	4501                	li	a0,0
10007b0a:	a011                	j	10007b0e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
10007b0c:	4505                	li	a0,1
10007b0e:	40b6                	lw	ra,76(sp)
10007b10:	4426                	lw	s0,72(sp)
10007b12:	4496                	lw	s1,68(sp)
10007b14:	4906                	lw	s2,64(sp)
10007b16:	59f2                	lw	s3,60(sp)
10007b18:	5a62                	lw	s4,56(sp)
10007b1a:	5ad2                	lw	s5,52(sp)
10007b1c:	5b42                	lw	s6,48(sp)
10007b1e:	5bb2                	lw	s7,44(sp)
10007b20:	5c22                	lw	s8,40(sp)
10007b22:	5c92                	lw	s9,36(sp)
10007b24:	5d02                	lw	s10,32(sp)
10007b26:	4df2                	lw	s11,28(sp)
10007b28:	6161                	addi	sp,sp,80
10007b2a:	8082                	ret

10007b2c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
10007b2c:	1101                	addi	sp,sp,-32
10007b2e:	ce06                	sw	ra,28(sp)
10007b30:	cc22                	sw	s0,24(sp)
10007b32:	ca26                	sw	s1,20(sp)
10007b34:	c84a                	sw	s2,16(sp)
10007b36:	c64e                	sw	s3,12(sp)
10007b38:	c452                	sw	s4,8(sp)
10007b3a:	1000                	addi	s0,sp,32
10007b3c:	4504                	lw	s1,8(a0)
10007b3e:	0004c603          	lbu	a2,0(s1)
10007b42:	00052903          	lw	s2,0(a0)
10007b46:	00452983          	lw	s3,4(a0)
10007b4a:	c61d                	beqz	a2,10007b78 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10007b4c:	00c9a703          	lw	a4,12(s3)
10007b50:	1000a6b7          	lui	a3,0x1000a
10007b54:	d4868693          	addi	a3,a3,-696 # 10009d48 <.Lanon.79b279551ed7c39f9806ea85466c934e.4+0x1c>
10007b58:	4611                	li	a2,4
10007b5a:	854a                	mv	a0,s2
10007b5c:	8a2e                	mv	s4,a1
10007b5e:	85b6                	mv	a1,a3
10007b60:	9702                	jalr	a4
10007b62:	85d2                	mv	a1,s4
10007b64:	c911                	beqz	a0,10007b78 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10007b66:	4505                	li	a0,1
10007b68:	40f2                	lw	ra,28(sp)
10007b6a:	4462                	lw	s0,24(sp)
10007b6c:	44d2                	lw	s1,20(sp)
10007b6e:	4942                	lw	s2,16(sp)
10007b70:	49b2                	lw	s3,12(sp)
10007b72:	4a22                	lw	s4,8(sp)
10007b74:	6105                	addi	sp,sp,32
10007b76:	8082                	ret
10007b78:	ff658513          	addi	a0,a1,-10
10007b7c:	00153513          	seqz	a0,a0
10007b80:	00a48023          	sb	a0,0(s1)
10007b84:	0109a783          	lw	a5,16(s3)
10007b88:	854a                	mv	a0,s2
10007b8a:	40f2                	lw	ra,28(sp)
10007b8c:	4462                	lw	s0,24(sp)
10007b8e:	44d2                	lw	s1,20(sp)
10007b90:	4942                	lw	s2,16(sp)
10007b92:	49b2                	lw	s3,12(sp)
10007b94:	4a22                	lw	s4,8(sp)
10007b96:	6105                	addi	sp,sp,32
10007b98:	8782                	jr	a5

10007b9a <core::fmt::builders::DebugStruct::field>:
10007b9a:	711d                	addi	sp,sp,-96
10007b9c:	ce86                	sw	ra,92(sp)
10007b9e:	cca2                	sw	s0,88(sp)
10007ba0:	caa6                	sw	s1,84(sp)
10007ba2:	c8ca                	sw	s2,80(sp)
10007ba4:	c6ce                	sw	s3,76(sp)
10007ba6:	c4d2                	sw	s4,72(sp)
10007ba8:	c2d6                	sw	s5,68(sp)
10007baa:	c0da                	sw	s6,64(sp)
10007bac:	de5e                	sw	s7,60(sp)
10007bae:	dc62                	sw	s8,56(sp)
10007bb0:	1080                	addi	s0,sp,96
10007bb2:	8aaa                	mv	s5,a0
10007bb4:	00454503          	lbu	a0,4(a0)
10007bb8:	4b05                	li	s6,1
10007bba:	4485                	li	s1,1
10007bbc:	c115                	beqz	a0,10007be0 <core::fmt::builders::DebugStruct::field+0x46>
10007bbe:	009a8223          	sb	s1,4(s5)
10007bc2:	016a82a3          	sb	s6,5(s5)
10007bc6:	8556                	mv	a0,s5
10007bc8:	40f6                	lw	ra,92(sp)
10007bca:	4466                	lw	s0,88(sp)
10007bcc:	44d6                	lw	s1,84(sp)
10007bce:	4946                	lw	s2,80(sp)
10007bd0:	49b6                	lw	s3,76(sp)
10007bd2:	4a26                	lw	s4,72(sp)
10007bd4:	4a96                	lw	s5,68(sp)
10007bd6:	4b06                	lw	s6,64(sp)
10007bd8:	5bf2                	lw	s7,60(sp)
10007bda:	5c62                	lw	s8,56(sp)
10007bdc:	6125                	addi	sp,sp,96
10007bde:	8082                	ret
10007be0:	89ba                	mv	s3,a4
10007be2:	8936                	mv	s2,a3
10007be4:	000aaa03          	lw	s4,0(s5)
10007be8:	005ac683          	lbu	a3,5(s5)
10007bec:	014a4503          	lbu	a0,20(s4)
10007bf0:	8911                	andi	a0,a0,4
10007bf2:	e909                	bnez	a0,10007c04 <core::fmt::builders::DebugStruct::field+0x6a>
10007bf4:	8bae                	mv	s7,a1
10007bf6:	8c32                	mv	s8,a2
10007bf8:	e6ed                	bnez	a3,10007ce2 <core::fmt::builders::DebugStruct::field+0x148>
10007bfa:	1000b5b7          	lui	a1,0x1000b
10007bfe:	7e458593          	addi	a1,a1,2020 # 1000b7e4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
10007c02:	a0e5                	j	10007cea <core::fmt::builders::DebugStruct::field+0x150>
10007c04:	e29d                	bnez	a3,10007c2a <core::fmt::builders::DebugStruct::field+0x90>
10007c06:	020a2683          	lw	a3,32(s4)
10007c0a:	01ca2503          	lw	a0,28(s4)
10007c0e:	46d8                	lw	a4,12(a3)
10007c10:	1000b6b7          	lui	a3,0x1000b
10007c14:	7e968693          	addi	a3,a3,2025 # 1000b7e9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
10007c18:	8bb2                	mv	s7,a2
10007c1a:	460d                	li	a2,3
10007c1c:	84ae                	mv	s1,a1
10007c1e:	85b6                	mv	a1,a3
10007c20:	9702                	jalr	a4
10007c22:	85a6                	mv	a1,s1
10007c24:	865e                	mv	a2,s7
10007c26:	4485                	li	s1,1
10007c28:	f959                	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007c2a:	000a2503          	lw	a0,0(s4)
10007c2e:	01ca2683          	lw	a3,28(s4)
10007c32:	faa42a23          	sw	a0,-76(s0)
10007c36:	004a2503          	lw	a0,4(s4)
10007c3a:	020a2703          	lw	a4,32(s4)
10007c3e:	faa42c23          	sw	a0,-72(s0)
10007c42:	008a2503          	lw	a0,8(s4)
10007c46:	faa42e23          	sw	a0,-68(s0)
10007c4a:	00ca2503          	lw	a0,12(s4)
10007c4e:	fca42023          	sw	a0,-64(s0)
10007c52:	010a2503          	lw	a0,16(s4)
10007c56:	fca42223          	sw	a0,-60(s0)
10007c5a:	014a2503          	lw	a0,20(s4)
10007c5e:	4485                	li	s1,1
10007c60:	fb340793          	addi	a5,s0,-77
10007c64:	fca42423          	sw	a0,-56(s0)
10007c68:	fa440813          	addi	a6,s0,-92
10007c6c:	018a2503          	lw	a0,24(s4)
10007c70:	fad42223          	sw	a3,-92(s0)
10007c74:	fae42423          	sw	a4,-88(s0)
10007c78:	faf42623          	sw	a5,-84(s0)
10007c7c:	1000b6b7          	lui	a3,0x1000b
10007c80:	7cc68693          	addi	a3,a3,1996 # 1000b7cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007c84:	fa9409a3          	sb	s1,-77(s0)
10007c88:	fca42623          	sw	a0,-52(s0)
10007c8c:	fd042823          	sw	a6,-48(s0)
10007c90:	fcd42a23          	sw	a3,-44(s0)
10007c94:	fa440513          	addi	a0,s0,-92
10007c98:	00000097          	auipc	ra,0x0
10007c9c:	cb0080e7          	jalr	-848(ra) # 10007948 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007ca0:	fd19                	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007ca2:	1000b5b7          	lui	a1,0x1000b
10007ca6:	7b858593          	addi	a1,a1,1976 # 1000b7b8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10007caa:	fa440513          	addi	a0,s0,-92
10007cae:	4609                	li	a2,2
10007cb0:	00000097          	auipc	ra,0x0
10007cb4:	c98080e7          	jalr	-872(ra) # 10007948 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007cb8:	f119                	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007cba:	00c9a603          	lw	a2,12(s3)
10007cbe:	fb440593          	addi	a1,s0,-76
10007cc2:	854a                	mv	a0,s2
10007cc4:	9602                	jalr	a2
10007cc6:	ee051ce3          	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007cca:	fd442583          	lw	a1,-44(s0)
10007cce:	fd042503          	lw	a0,-48(s0)
10007cd2:	45d4                	lw	a3,12(a1)
10007cd4:	1000b5b7          	lui	a1,0x1000b
10007cd8:	7ec58593          	addi	a1,a1,2028 # 1000b7ec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10007cdc:	4609                	li	a2,2
10007cde:	9682                	jalr	a3
10007ce0:	a8b1                	j	10007d3c <core::fmt::builders::DebugStruct::field+0x1a2>
10007ce2:	1000b5b7          	lui	a1,0x1000b
10007ce6:	7e758593          	addi	a1,a1,2023 # 1000b7e7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
10007cea:	020a2603          	lw	a2,32(s4)
10007cee:	01ca2503          	lw	a0,28(s4)
10007cf2:	4658                	lw	a4,12(a2)
10007cf4:	0036c613          	xori	a2,a3,3
10007cf8:	9702                	jalr	a4
10007cfa:	4485                	li	s1,1
10007cfc:	ec0511e3          	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007d00:	8662                	mv	a2,s8
10007d02:	85de                	mv	a1,s7
10007d04:	020a2683          	lw	a3,32(s4)
10007d08:	01ca2503          	lw	a0,28(s4)
10007d0c:	46d4                	lw	a3,12(a3)
10007d0e:	9682                	jalr	a3
10007d10:	4485                	li	s1,1
10007d12:	ea0516e3          	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007d16:	020a2583          	lw	a1,32(s4)
10007d1a:	01ca2503          	lw	a0,28(s4)
10007d1e:	45d4                	lw	a3,12(a1)
10007d20:	1000b5b7          	lui	a1,0x1000b
10007d24:	7b858593          	addi	a1,a1,1976 # 1000b7b8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10007d28:	4609                	li	a2,2
10007d2a:	9682                	jalr	a3
10007d2c:	4485                	li	s1,1
10007d2e:	e80518e3          	bnez	a0,10007bbe <core::fmt::builders::DebugStruct::field+0x24>
10007d32:	00c9a603          	lw	a2,12(s3)
10007d36:	854a                	mv	a0,s2
10007d38:	85d2                	mv	a1,s4
10007d3a:	9602                	jalr	a2
10007d3c:	84aa                	mv	s1,a0
10007d3e:	b541                	j	10007bbe <core::fmt::builders::DebugStruct::field+0x24>

10007d40 <core::fmt::Write::write_fmt>:
10007d40:	1141                	addi	sp,sp,-16
10007d42:	c606                	sw	ra,12(sp)
10007d44:	c422                	sw	s0,8(sp)
10007d46:	0800                	addi	s0,sp,16
10007d48:	862e                	mv	a2,a1
10007d4a:	1000b5b7          	lui	a1,0x1000b
10007d4e:	7cc58593          	addi	a1,a1,1996 # 1000b7cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007d52:	40b2                	lw	ra,12(sp)
10007d54:	4422                	lw	s0,8(sp)
10007d56:	0141                	addi	sp,sp,16
10007d58:	00000317          	auipc	t1,0x0
10007d5c:	00830067          	jr	8(t1) # 10007d60 <core::fmt::write>

10007d60 <core::fmt::write>:
10007d60:	715d                	addi	sp,sp,-80
10007d62:	c686                	sw	ra,76(sp)
10007d64:	c4a2                	sw	s0,72(sp)
10007d66:	c2a6                	sw	s1,68(sp)
10007d68:	c0ca                	sw	s2,64(sp)
10007d6a:	de4e                	sw	s3,60(sp)
10007d6c:	dc52                	sw	s4,56(sp)
10007d6e:	da56                	sw	s5,52(sp)
10007d70:	d85a                	sw	s6,48(sp)
10007d72:	d65e                	sw	s7,44(sp)
10007d74:	d462                	sw	s8,40(sp)
10007d76:	0880                	addi	s0,sp,80
10007d78:	89b2                	mv	s3,a2
10007d7a:	02000613          	li	a2,32
10007d7e:	0109a483          	lw	s1,16(s3)
10007d82:	fa042a23          	sw	zero,-76(s0)
10007d86:	fa042e23          	sw	zero,-68(s0)
10007d8a:	fcc42223          	sw	a2,-60(s0)
10007d8e:	fc042423          	sw	zero,-56(s0)
10007d92:	460d                	li	a2,3
10007d94:	fcc40623          	sb	a2,-52(s0)
10007d98:	fca42823          	sw	a0,-48(s0)
10007d9c:	fcb42a23          	sw	a1,-44(s0)
10007da0:	c8f9                	beqz	s1,10007e76 <core::fmt::write+0x116>
10007da2:	0149aa83          	lw	s5,20(s3)
10007da6:	120a8363          	beqz	s5,10007ecc <core::fmt::write+0x16c>
10007daa:	0009ab83          	lw	s7,0(s3)
10007dae:	0089aa03          	lw	s4,8(s3)
10007db2:	fffa8513          	addi	a0,s5,-1
10007db6:	0a96                	slli	s5,s5,0x5
10007db8:	04c1                	addi	s1,s1,16
10007dba:	4b09                	li	s6,2
10007dbc:	0516                	slli	a0,a0,0x5
10007dbe:	8115                	srli	a0,a0,0x5
10007dc0:	00150913          	addi	s2,a0,1
10007dc4:	0b91                	addi	s7,s7,4
10007dc6:	4c05                	li	s8,1
10007dc8:	000ba603          	lw	a2,0(s7)
10007dcc:	ca19                	beqz	a2,10007de2 <core::fmt::write+0x82>
10007dce:	fd442683          	lw	a3,-44(s0)
10007dd2:	fd042503          	lw	a0,-48(s0)
10007dd6:	ffcba583          	lw	a1,-4(s7)
10007dda:	46d4                	lw	a3,12(a3)
10007ddc:	9682                	jalr	a3
10007dde:	10051b63          	bnez	a0,10007ef4 <core::fmt::write+0x194>
10007de2:	00c4c603          	lbu	a2,12(s1)
10007de6:	4094                	lw	a3,0(s1)
10007de8:	4498                	lw	a4,8(s1)
10007dea:	ff84a583          	lw	a1,-8(s1)
10007dee:	ffc4a503          	lw	a0,-4(s1)
10007df2:	fcd42223          	sw	a3,-60(s0)
10007df6:	fce42423          	sw	a4,-56(s0)
10007dfa:	fcc40623          	sb	a2,-52(s0)
10007dfe:	c18d                	beqz	a1,10007e20 <core::fmt::write+0xc0>
10007e00:	01859663          	bne	a1,s8,10007e0c <core::fmt::write+0xac>
10007e04:	050e                	slli	a0,a0,0x3
10007e06:	9552                	add	a0,a0,s4
10007e08:	410c                	lw	a1,0(a0)
10007e0a:	c991                	beqz	a1,10007e1e <core::fmt::write+0xbe>
10007e0c:	ff04a603          	lw	a2,-16(s1)
10007e10:	fa042a23          	sw	zero,-76(s0)
10007e14:	faa42c23          	sw	a0,-72(s0)
10007e18:	01661d63          	bne	a2,s6,10007e32 <core::fmt::write+0xd2>
10007e1c:	a025                	j	10007e44 <core::fmt::write+0xe4>
10007e1e:	4148                	lw	a0,4(a0)
10007e20:	4585                	li	a1,1
10007e22:	ff04a603          	lw	a2,-16(s1)
10007e26:	fab42a23          	sw	a1,-76(s0)
10007e2a:	faa42c23          	sw	a0,-72(s0)
10007e2e:	01660b63          	beq	a2,s6,10007e44 <core::fmt::write+0xe4>
10007e32:	ff44a583          	lw	a1,-12(s1)
10007e36:	01861a63          	bne	a2,s8,10007e4a <core::fmt::write+0xea>
10007e3a:	00359513          	slli	a0,a1,0x3
10007e3e:	9552                	add	a0,a0,s4
10007e40:	410c                	lw	a1,0(a0)
10007e42:	c199                	beqz	a1,10007e48 <core::fmt::write+0xe8>
10007e44:	4601                	li	a2,0
10007e46:	a019                	j	10007e4c <core::fmt::write+0xec>
10007e48:	414c                	lw	a1,4(a0)
10007e4a:	4605                	li	a2,1
10007e4c:	40c8                	lw	a0,4(s1)
10007e4e:	050e                	slli	a0,a0,0x3
10007e50:	00aa06b3          	add	a3,s4,a0
10007e54:	4288                	lw	a0,0(a3)
10007e56:	42d4                	lw	a3,4(a3)
10007e58:	fac42e23          	sw	a2,-68(s0)
10007e5c:	fcb42023          	sw	a1,-64(s0)
10007e60:	fb440593          	addi	a1,s0,-76
10007e64:	9682                	jalr	a3
10007e66:	e559                	bnez	a0,10007ef4 <core::fmt::write+0x194>
10007e68:	0ba1                	addi	s7,s7,8
10007e6a:	1a81                	addi	s5,s5,-32
10007e6c:	02048493          	addi	s1,s1,32
10007e70:	f40a9ce3          	bnez	s5,10007dc8 <core::fmt::write+0x68>
10007e74:	a0b9                	j	10007ec2 <core::fmt::write+0x162>
10007e76:	00c9a503          	lw	a0,12(s3)
10007e7a:	c929                	beqz	a0,10007ecc <core::fmt::write+0x16c>
10007e7c:	0009aa83          	lw	s5,0(s3)
10007e80:	0089a483          	lw	s1,8(s3)
10007e84:	00351a13          	slli	s4,a0,0x3
10007e88:	157d                	addi	a0,a0,-1
10007e8a:	050e                	slli	a0,a0,0x3
10007e8c:	810d                	srli	a0,a0,0x3
10007e8e:	00150913          	addi	s2,a0,1
10007e92:	9a26                	add	s4,s4,s1
10007e94:	0a91                	addi	s5,s5,4
10007e96:	000aa603          	lw	a2,0(s5)
10007e9a:	ca11                	beqz	a2,10007eae <core::fmt::write+0x14e>
10007e9c:	fd442683          	lw	a3,-44(s0)
10007ea0:	fd042503          	lw	a0,-48(s0)
10007ea4:	ffcaa583          	lw	a1,-4(s5)
10007ea8:	46d4                	lw	a3,12(a3)
10007eaa:	9682                	jalr	a3
10007eac:	e521                	bnez	a0,10007ef4 <core::fmt::write+0x194>
10007eae:	4088                	lw	a0,0(s1)
10007eb0:	40d0                	lw	a2,4(s1)
10007eb2:	fb440593          	addi	a1,s0,-76
10007eb6:	9602                	jalr	a2
10007eb8:	ed15                	bnez	a0,10007ef4 <core::fmt::write+0x194>
10007eba:	04a1                	addi	s1,s1,8
10007ebc:	0aa1                	addi	s5,s5,8
10007ebe:	fd449ce3          	bne	s1,s4,10007e96 <core::fmt::write+0x136>
10007ec2:	0049a503          	lw	a0,4(s3)
10007ec6:	00a96863          	bltu	s2,a0,10007ed6 <core::fmt::write+0x176>
10007eca:	a03d                	j	10007ef8 <core::fmt::write+0x198>
10007ecc:	4901                	li	s2,0
10007ece:	0049a503          	lw	a0,4(s3)
10007ed2:	02a07363          	bgeu	zero,a0,10007ef8 <core::fmt::write+0x198>
10007ed6:	0009a583          	lw	a1,0(s3)
10007eda:	090e                	slli	s2,s2,0x3
10007edc:	fd042503          	lw	a0,-48(s0)
10007ee0:	fd442683          	lw	a3,-44(s0)
10007ee4:	992e                	add	s2,s2,a1
10007ee6:	00092583          	lw	a1,0(s2)
10007eea:	00492603          	lw	a2,4(s2)
10007eee:	46d4                	lw	a3,12(a3)
10007ef0:	9682                	jalr	a3
10007ef2:	c119                	beqz	a0,10007ef8 <core::fmt::write+0x198>
10007ef4:	4505                	li	a0,1
10007ef6:	a011                	j	10007efa <core::fmt::write+0x19a>
10007ef8:	4501                	li	a0,0
10007efa:	40b6                	lw	ra,76(sp)
10007efc:	4426                	lw	s0,72(sp)
10007efe:	4496                	lw	s1,68(sp)
10007f00:	4906                	lw	s2,64(sp)
10007f02:	59f2                	lw	s3,60(sp)
10007f04:	5a62                	lw	s4,56(sp)
10007f06:	5ad2                	lw	s5,52(sp)
10007f08:	5b42                	lw	s6,48(sp)
10007f0a:	5bb2                	lw	s7,44(sp)
10007f0c:	5c22                	lw	s8,40(sp)
10007f0e:	6161                	addi	sp,sp,80
10007f10:	8082                	ret

10007f12 <core::fmt::Formatter::pad_integral>:
10007f12:	7139                	addi	sp,sp,-64
10007f14:	de06                	sw	ra,60(sp)
10007f16:	dc22                	sw	s0,56(sp)
10007f18:	da26                	sw	s1,52(sp)
10007f1a:	d84a                	sw	s2,48(sp)
10007f1c:	d64e                	sw	s3,44(sp)
10007f1e:	d452                	sw	s4,40(sp)
10007f20:	d256                	sw	s5,36(sp)
10007f22:	d05a                	sw	s6,32(sp)
10007f24:	ce5e                	sw	s7,28(sp)
10007f26:	cc62                	sw	s8,24(sp)
10007f28:	ca66                	sw	s9,20(sp)
10007f2a:	c86a                	sw	s10,16(sp)
10007f2c:	c66e                	sw	s11,12(sp)
10007f2e:	0080                	addi	s0,sp,64
10007f30:	89be                	mv	s3,a5
10007f32:	893a                	mv	s2,a4
10007f34:	8a36                	mv	s4,a3
10007f36:	8b32                	mv	s6,a2
10007f38:	c5a9                	beqz	a1,10007f82 <core::fmt::Formatter::pad_integral+0x70>
10007f3a:	4944                	lw	s1,20(a0)
10007f3c:	0014fc13          	andi	s8,s1,1
10007f40:	00110ab7          	lui	s5,0x110
10007f44:	000c0463          	beqz	s8,10007f4c <core::fmt::Formatter::pad_integral+0x3a>
10007f48:	02b00a93          	li	s5,43
10007f4c:	9c4e                	add	s8,s8,s3
10007f4e:	0044f593          	andi	a1,s1,4
10007f52:	c1a1                	beqz	a1,10007f92 <core::fmt::Formatter::pad_integral+0x80>
10007f54:	45c1                	li	a1,16
10007f56:	04ba7263          	bgeu	s4,a1,10007f9a <core::fmt::Formatter::pad_integral+0x88>
10007f5a:	4581                	li	a1,0
10007f5c:	000a0f63          	beqz	s4,10007f7a <core::fmt::Formatter::pad_integral+0x68>
10007f60:	014b0633          	add	a2,s6,s4
10007f64:	86da                	mv	a3,s6
10007f66:	00068703          	lb	a4,0(a3)
10007f6a:	0685                	addi	a3,a3,1
10007f6c:	fc072713          	slti	a4,a4,-64
10007f70:	00174713          	xori	a4,a4,1
10007f74:	95ba                	add	a1,a1,a4
10007f76:	fec698e3          	bne	a3,a2,10007f66 <core::fmt::Formatter::pad_integral+0x54>
10007f7a:	9c2e                	add	s8,s8,a1
10007f7c:	410c                	lw	a1,0(a0)
10007f7e:	e99d                	bnez	a1,10007fb4 <core::fmt::Formatter::pad_integral+0xa2>
10007f80:	a8b9                	j	10007fde <core::fmt::Formatter::pad_integral+0xcc>
10007f82:	4944                	lw	s1,20(a0)
10007f84:	00198c13          	addi	s8,s3,1
10007f88:	02d00a93          	li	s5,45
10007f8c:	0044f593          	andi	a1,s1,4
10007f90:	f1f1                	bnez	a1,10007f54 <core::fmt::Formatter::pad_integral+0x42>
10007f92:	4b01                	li	s6,0
10007f94:	410c                	lw	a1,0(a0)
10007f96:	c5a1                	beqz	a1,10007fde <core::fmt::Formatter::pad_integral+0xcc>
10007f98:	a831                	j	10007fb4 <core::fmt::Formatter::pad_integral+0xa2>
10007f9a:	8baa                	mv	s7,a0
10007f9c:	855a                	mv	a0,s6
10007f9e:	85d2                	mv	a1,s4
10007fa0:	00001097          	auipc	ra,0x1
10007fa4:	a4a080e7          	jalr	-1462(ra) # 100089ea <core::str::count::do_count_chars>
10007fa8:	85aa                	mv	a1,a0
10007faa:	855e                	mv	a0,s7
10007fac:	9c2e                	add	s8,s8,a1
10007fae:	000ba583          	lw	a1,0(s7)
10007fb2:	c595                	beqz	a1,10007fde <core::fmt::Formatter::pad_integral+0xcc>
10007fb4:	00452c83          	lw	s9,4(a0)
10007fb8:	039c7363          	bgeu	s8,s9,10007fde <core::fmt::Formatter::pad_integral+0xcc>
10007fbc:	88a1                	andi	s1,s1,8
10007fbe:	e0c1                	bnez	s1,1000803e <core::fmt::Formatter::pad_integral+0x12c>
10007fc0:	01854583          	lbu	a1,24(a0)
10007fc4:	460d                	li	a2,3
10007fc6:	00c59363          	bne	a1,a2,10007fcc <core::fmt::Formatter::pad_integral+0xba>
10007fca:	4585                	li	a1,1
10007fcc:	418c8cb3          	sub	s9,s9,s8
10007fd0:	c5e1                	beqz	a1,10008098 <core::fmt::Formatter::pad_integral+0x186>
10007fd2:	4605                	li	a2,1
10007fd4:	0ac59d63          	bne	a1,a2,1000808e <core::fmt::Formatter::pad_integral+0x17c>
10007fd8:	85e6                	mv	a1,s9
10007fda:	4c81                	li	s9,0
10007fdc:	a875                	j	10008098 <core::fmt::Formatter::pad_integral+0x186>
10007fde:	01c52b83          	lw	s7,28(a0)
10007fe2:	5104                	lw	s1,32(a0)
10007fe4:	855e                	mv	a0,s7
10007fe6:	85a6                	mv	a1,s1
10007fe8:	8656                	mv	a2,s5
10007fea:	86da                	mv	a3,s6
10007fec:	8752                	mv	a4,s4
10007fee:	00000097          	auipc	ra,0x0
10007ff2:	144080e7          	jalr	324(ra) # 10008132 <core::fmt::Formatter::pad_integral::write_prefix>
10007ff6:	c10d                	beqz	a0,10008018 <core::fmt::Formatter::pad_integral+0x106>
10007ff8:	4505                	li	a0,1
10007ffa:	50f2                	lw	ra,60(sp)
10007ffc:	5462                	lw	s0,56(sp)
10007ffe:	54d2                	lw	s1,52(sp)
10008000:	5942                	lw	s2,48(sp)
10008002:	59b2                	lw	s3,44(sp)
10008004:	5a22                	lw	s4,40(sp)
10008006:	5a92                	lw	s5,36(sp)
10008008:	5b02                	lw	s6,32(sp)
1000800a:	4bf2                	lw	s7,28(sp)
1000800c:	4c62                	lw	s8,24(sp)
1000800e:	4cd2                	lw	s9,20(sp)
10008010:	4d42                	lw	s10,16(sp)
10008012:	4db2                	lw	s11,12(sp)
10008014:	6121                	addi	sp,sp,64
10008016:	8082                	ret
10008018:	44dc                	lw	a5,12(s1)
1000801a:	855e                	mv	a0,s7
1000801c:	85ca                	mv	a1,s2
1000801e:	864e                	mv	a2,s3
10008020:	50f2                	lw	ra,60(sp)
10008022:	5462                	lw	s0,56(sp)
10008024:	54d2                	lw	s1,52(sp)
10008026:	5942                	lw	s2,48(sp)
10008028:	59b2                	lw	s3,44(sp)
1000802a:	5a22                	lw	s4,40(sp)
1000802c:	5a92                	lw	s5,36(sp)
1000802e:	5b02                	lw	s6,32(sp)
10008030:	4bf2                	lw	s7,28(sp)
10008032:	4c62                	lw	s8,24(sp)
10008034:	4cd2                	lw	s9,20(sp)
10008036:	4d42                	lw	s10,16(sp)
10008038:	4db2                	lw	s11,12(sp)
1000803a:	6121                	addi	sp,sp,64
1000803c:	8782                	jr	a5
1000803e:	03000593          	li	a1,48
10008042:	4904                	lw	s1,16(a0)
10008044:	01854603          	lbu	a2,24(a0)
10008048:	fcc42423          	sw	a2,-56(s0)
1000804c:	01c52b83          	lw	s7,28(a0)
10008050:	02052d03          	lw	s10,32(a0)
10008054:	4605                	li	a2,1
10008056:	c90c                	sw	a1,16(a0)
10008058:	8daa                	mv	s11,a0
1000805a:	00c50c23          	sb	a2,24(a0)
1000805e:	855e                	mv	a0,s7
10008060:	85ea                	mv	a1,s10
10008062:	8656                	mv	a2,s5
10008064:	86da                	mv	a3,s6
10008066:	8752                	mv	a4,s4
10008068:	00000097          	auipc	ra,0x0
1000806c:	0ca080e7          	jalr	202(ra) # 10008132 <core::fmt::Formatter::pad_integral::write_prefix>
10008070:	f541                	bnez	a0,10007ff8 <core::fmt::Formatter::pad_integral+0xe6>
10008072:	8a26                	mv	s4,s1
10008074:	418c84b3          	sub	s1,s9,s8
10008078:	0485                	addi	s1,s1,1
1000807a:	14fd                	addi	s1,s1,-1
1000807c:	c4d1                	beqz	s1,10008108 <core::fmt::Formatter::pad_integral+0x1f6>
1000807e:	010d2603          	lw	a2,16(s10)
10008082:	03000593          	li	a1,48
10008086:	855e                	mv	a0,s7
10008088:	9602                	jalr	a2
1000808a:	d965                	beqz	a0,1000807a <core::fmt::Formatter::pad_integral+0x168>
1000808c:	b7b5                	j	10007ff8 <core::fmt::Formatter::pad_integral+0xe6>
1000808e:	001cd593          	srli	a1,s9,0x1
10008092:	0c85                	addi	s9,s9,1
10008094:	001cdc93          	srli	s9,s9,0x1
10008098:	01052b83          	lw	s7,16(a0)
1000809c:	01c52c03          	lw	s8,28(a0)
100080a0:	02052d03          	lw	s10,32(a0)
100080a4:	00158493          	addi	s1,a1,1
100080a8:	14fd                	addi	s1,s1,-1
100080aa:	c881                	beqz	s1,100080ba <core::fmt::Formatter::pad_integral+0x1a8>
100080ac:	010d2603          	lw	a2,16(s10)
100080b0:	8562                	mv	a0,s8
100080b2:	85de                	mv	a1,s7
100080b4:	9602                	jalr	a2
100080b6:	d96d                	beqz	a0,100080a8 <core::fmt::Formatter::pad_integral+0x196>
100080b8:	b781                	j	10007ff8 <core::fmt::Formatter::pad_integral+0xe6>
100080ba:	8562                	mv	a0,s8
100080bc:	85ea                	mv	a1,s10
100080be:	8656                	mv	a2,s5
100080c0:	86da                	mv	a3,s6
100080c2:	8752                	mv	a4,s4
100080c4:	00000097          	auipc	ra,0x0
100080c8:	06e080e7          	jalr	110(ra) # 10008132 <core::fmt::Formatter::pad_integral::write_prefix>
100080cc:	85aa                	mv	a1,a0
100080ce:	4505                	li	a0,1
100080d0:	f58d                	bnez	a1,10007ffa <core::fmt::Formatter::pad_integral+0xe8>
100080d2:	00cd2683          	lw	a3,12(s10)
100080d6:	8562                	mv	a0,s8
100080d8:	85ca                	mv	a1,s2
100080da:	864e                	mv	a2,s3
100080dc:	9682                	jalr	a3
100080de:	85aa                	mv	a1,a0
100080e0:	4505                	li	a0,1
100080e2:	fd81                	bnez	a1,10007ffa <core::fmt::Formatter::pad_integral+0xe8>
100080e4:	41900933          	neg	s2,s9
100080e8:	59fd                	li	s3,-1
100080ea:	54fd                	li	s1,-1
100080ec:	00990533          	add	a0,s2,s1
100080f0:	03350e63          	beq	a0,s3,1000812c <core::fmt::Formatter::pad_integral+0x21a>
100080f4:	010d2603          	lw	a2,16(s10)
100080f8:	8562                	mv	a0,s8
100080fa:	85de                	mv	a1,s7
100080fc:	9602                	jalr	a2
100080fe:	0485                	addi	s1,s1,1
10008100:	d575                	beqz	a0,100080ec <core::fmt::Formatter::pad_integral+0x1da>
10008102:	0194b533          	sltu	a0,s1,s9
10008106:	bdd5                	j	10007ffa <core::fmt::Formatter::pad_integral+0xe8>
10008108:	00cd2683          	lw	a3,12(s10)
1000810c:	855e                	mv	a0,s7
1000810e:	85ca                	mv	a1,s2
10008110:	864e                	mv	a2,s3
10008112:	9682                	jalr	a3
10008114:	85aa                	mv	a1,a0
10008116:	4505                	li	a0,1
10008118:	ee0591e3          	bnez	a1,10007ffa <core::fmt::Formatter::pad_integral+0xe8>
1000811c:	4501                	li	a0,0
1000811e:	014da823          	sw	s4,16(s11)
10008122:	fc842583          	lw	a1,-56(s0)
10008126:	00bd8c23          	sb	a1,24(s11)
1000812a:	bdc1                	j	10007ffa <core::fmt::Formatter::pad_integral+0xe8>
1000812c:	019cb533          	sltu	a0,s9,s9
10008130:	b5e9                	j	10007ffa <core::fmt::Formatter::pad_integral+0xe8>

10008132 <core::fmt::Formatter::pad_integral::write_prefix>:
10008132:	1101                	addi	sp,sp,-32
10008134:	ce06                	sw	ra,28(sp)
10008136:	cc22                	sw	s0,24(sp)
10008138:	ca26                	sw	s1,20(sp)
1000813a:	c84a                	sw	s2,16(sp)
1000813c:	c64e                	sw	s3,12(sp)
1000813e:	c452                	sw	s4,8(sp)
10008140:	1000                	addi	s0,sp,32
10008142:	893a                	mv	s2,a4
10008144:	8a36                	mv	s4,a3
10008146:	89ae                	mv	s3,a1
10008148:	001105b7          	lui	a1,0x110
1000814c:	00b60c63          	beq	a2,a1,10008164 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10008150:	0109a683          	lw	a3,16(s3)
10008154:	84aa                	mv	s1,a0
10008156:	85b2                	mv	a1,a2
10008158:	9682                	jalr	a3
1000815a:	85aa                	mv	a1,a0
1000815c:	8526                	mv	a0,s1
1000815e:	c199                	beqz	a1,10008164 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10008160:	4505                	li	a0,1
10008162:	a005                	j	10008182 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
10008164:	000a0e63          	beqz	s4,10008180 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
10008168:	00c9a783          	lw	a5,12(s3)
1000816c:	85d2                	mv	a1,s4
1000816e:	864a                	mv	a2,s2
10008170:	40f2                	lw	ra,28(sp)
10008172:	4462                	lw	s0,24(sp)
10008174:	44d2                	lw	s1,20(sp)
10008176:	4942                	lw	s2,16(sp)
10008178:	49b2                	lw	s3,12(sp)
1000817a:	4a22                	lw	s4,8(sp)
1000817c:	6105                	addi	sp,sp,32
1000817e:	8782                	jr	a5
10008180:	4501                	li	a0,0
10008182:	40f2                	lw	ra,28(sp)
10008184:	4462                	lw	s0,24(sp)
10008186:	44d2                	lw	s1,20(sp)
10008188:	4942                	lw	s2,16(sp)
1000818a:	49b2                	lw	s3,12(sp)
1000818c:	4a22                	lw	s4,8(sp)
1000818e:	6105                	addi	sp,sp,32
10008190:	8082                	ret

10008192 <core::fmt::Formatter::pad>:
10008192:	7179                	addi	sp,sp,-48
10008194:	d606                	sw	ra,44(sp)
10008196:	d422                	sw	s0,40(sp)
10008198:	d226                	sw	s1,36(sp)
1000819a:	d04a                	sw	s2,32(sp)
1000819c:	ce4e                	sw	s3,28(sp)
1000819e:	cc52                	sw	s4,24(sp)
100081a0:	ca56                	sw	s5,20(sp)
100081a2:	c85a                	sw	s6,16(sp)
100081a4:	c65e                	sw	s7,12(sp)
100081a6:	1800                	addi	s0,sp,48
100081a8:	8bb2                	mv	s7,a2
100081aa:	00052983          	lw	s3,0(a0)
100081ae:	4510                	lw	a2,8(a0)
100081b0:	00c9e6b3          	or	a3,s3,a2
100081b4:	892e                	mv	s2,a1
100081b6:	cae1                	beqz	a3,10008286 <core::fmt::Formatter::pad+0xf4>
100081b8:	8a05                	andi	a2,a2,1
100081ba:	ca39                	beqz	a2,10008210 <core::fmt::Formatter::pad+0x7e>
100081bc:	454c                	lw	a1,12(a0)
100081be:	c9d9                	beqz	a1,10008254 <core::fmt::Formatter::pad+0xc2>
100081c0:	017906b3          	add	a3,s2,s7
100081c4:	0e000893          	li	a7,224
100081c8:	0f000813          	li	a6,240
100081cc:	862e                	mv	a2,a1
100081ce:	87ca                	mv	a5,s2
100081d0:	4b81                	li	s7,0
100081d2:	a811                	j	100081e6 <core::fmt::Formatter::pad+0x54>
100081d4:	00178713          	addi	a4,a5,1
100081d8:	417787b3          	sub	a5,a5,s7
100081dc:	167d                	addi	a2,a2,-1
100081de:	40f70bb3          	sub	s7,a4,a5
100081e2:	87ba                	mv	a5,a4
100081e4:	ca35                	beqz	a2,10008258 <core::fmt::Formatter::pad+0xc6>
100081e6:	06d78963          	beq	a5,a3,10008258 <core::fmt::Formatter::pad+0xc6>
100081ea:	00078703          	lb	a4,0(a5)
100081ee:	fe0753e3          	bgez	a4,100081d4 <core::fmt::Formatter::pad+0x42>
100081f2:	0ff77713          	zext.b	a4,a4
100081f6:	01176763          	bltu	a4,a7,10008204 <core::fmt::Formatter::pad+0x72>
100081fa:	01076863          	bltu	a4,a6,1000820a <core::fmt::Formatter::pad+0x78>
100081fe:	00478713          	addi	a4,a5,4
10008202:	bfd9                	j	100081d8 <core::fmt::Formatter::pad+0x46>
10008204:	00278713          	addi	a4,a5,2
10008208:	bfc1                	j	100081d8 <core::fmt::Formatter::pad+0x46>
1000820a:	00378713          	addi	a4,a5,3
1000820e:	b7e9                	j	100081d8 <core::fmt::Formatter::pad+0x46>
10008210:	45c1                	li	a1,16
10008212:	02bbf563          	bgeu	s7,a1,1000823c <core::fmt::Formatter::pad+0xaa>
10008216:	4581                	li	a1,0
10008218:	000b8f63          	beqz	s7,10008236 <core::fmt::Formatter::pad+0xa4>
1000821c:	01790633          	add	a2,s2,s7
10008220:	86ca                	mv	a3,s2
10008222:	00068703          	lb	a4,0(a3)
10008226:	0685                	addi	a3,a3,1
10008228:	fc072713          	slti	a4,a4,-64
1000822c:	00174713          	xori	a4,a4,1
10008230:	95ba                	add	a1,a1,a4
10008232:	fec698e3          	bne	a3,a2,10008222 <core::fmt::Formatter::pad+0x90>
10008236:	02099463          	bnez	s3,1000825e <core::fmt::Formatter::pad+0xcc>
1000823a:	a0b1                	j	10008286 <core::fmt::Formatter::pad+0xf4>
1000823c:	84aa                	mv	s1,a0
1000823e:	854a                	mv	a0,s2
10008240:	85de                	mv	a1,s7
10008242:	00000097          	auipc	ra,0x0
10008246:	7a8080e7          	jalr	1960(ra) # 100089ea <core::str::count::do_count_chars>
1000824a:	85aa                	mv	a1,a0
1000824c:	8526                	mv	a0,s1
1000824e:	00099863          	bnez	s3,1000825e <core::fmt::Formatter::pad+0xcc>
10008252:	a815                	j	10008286 <core::fmt::Formatter::pad+0xf4>
10008254:	4b81                	li	s7,0
10008256:	4601                	li	a2,0
10008258:	8d91                	sub	a1,a1,a2
1000825a:	02098663          	beqz	s3,10008286 <core::fmt::Formatter::pad+0xf4>
1000825e:	4154                	lw	a3,4(a0)
10008260:	02d5f363          	bgeu	a1,a3,10008286 <core::fmt::Formatter::pad+0xf4>
10008264:	01854603          	lbu	a2,24(a0)
10008268:	ffd60713          	addi	a4,a2,-3
1000826c:	00173713          	seqz	a4,a4
10008270:	177d                	addi	a4,a4,-1
10008272:	8e79                	and	a2,a2,a4
10008274:	40b68ab3          	sub	s5,a3,a1
10008278:	ce05                	beqz	a2,100082b0 <core::fmt::Formatter::pad+0x11e>
1000827a:	4585                	li	a1,1
1000827c:	02b61563          	bne	a2,a1,100082a6 <core::fmt::Formatter::pad+0x114>
10008280:	8656                	mv	a2,s5
10008282:	4a81                	li	s5,0
10008284:	a035                	j	100082b0 <core::fmt::Formatter::pad+0x11e>
10008286:	510c                	lw	a1,32(a0)
10008288:	4d48                	lw	a0,28(a0)
1000828a:	45dc                	lw	a5,12(a1)
1000828c:	85ca                	mv	a1,s2
1000828e:	865e                	mv	a2,s7
10008290:	50b2                	lw	ra,44(sp)
10008292:	5422                	lw	s0,40(sp)
10008294:	5492                	lw	s1,36(sp)
10008296:	5902                	lw	s2,32(sp)
10008298:	49f2                	lw	s3,28(sp)
1000829a:	4a62                	lw	s4,24(sp)
1000829c:	4ad2                	lw	s5,20(sp)
1000829e:	4b42                	lw	s6,16(sp)
100082a0:	4bb2                	lw	s7,12(sp)
100082a2:	6145                	addi	sp,sp,48
100082a4:	8782                	jr	a5
100082a6:	001ad613          	srli	a2,s5,0x1
100082aa:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc68cb>
100082ac:	001ada93          	srli	s5,s5,0x1
100082b0:	01052983          	lw	s3,16(a0)
100082b4:	01c52a03          	lw	s4,28(a0)
100082b8:	02052b03          	lw	s6,32(a0)
100082bc:	00160493          	addi	s1,a2,1
100082c0:	14fd                	addi	s1,s1,-1
100082c2:	c881                	beqz	s1,100082d2 <core::fmt::Formatter::pad+0x140>
100082c4:	010b2603          	lw	a2,16(s6)
100082c8:	8552                	mv	a0,s4
100082ca:	85ce                	mv	a1,s3
100082cc:	9602                	jalr	a2
100082ce:	d96d                	beqz	a0,100082c0 <core::fmt::Formatter::pad+0x12e>
100082d0:	a801                	j	100082e0 <core::fmt::Formatter::pad+0x14e>
100082d2:	00cb2683          	lw	a3,12(s6)
100082d6:	8552                	mv	a0,s4
100082d8:	85ca                	mv	a1,s2
100082da:	865e                	mv	a2,s7
100082dc:	9682                	jalr	a3
100082de:	c119                	beqz	a0,100082e4 <core::fmt::Formatter::pad+0x152>
100082e0:	4505                	li	a0,1
100082e2:	a025                	j	1000830a <core::fmt::Formatter::pad+0x178>
100082e4:	41500933          	neg	s2,s5
100082e8:	5bfd                	li	s7,-1
100082ea:	54fd                	li	s1,-1
100082ec:	00990533          	add	a0,s2,s1
100082f0:	01750a63          	beq	a0,s7,10008304 <core::fmt::Formatter::pad+0x172>
100082f4:	010b2603          	lw	a2,16(s6)
100082f8:	8552                	mv	a0,s4
100082fa:	85ce                	mv	a1,s3
100082fc:	9602                	jalr	a2
100082fe:	0485                	addi	s1,s1,1
10008300:	d575                	beqz	a0,100082ec <core::fmt::Formatter::pad+0x15a>
10008302:	a011                	j	10008306 <core::fmt::Formatter::pad+0x174>
10008304:	84d6                	mv	s1,s5
10008306:	0154b533          	sltu	a0,s1,s5
1000830a:	50b2                	lw	ra,44(sp)
1000830c:	5422                	lw	s0,40(sp)
1000830e:	5492                	lw	s1,36(sp)
10008310:	5902                	lw	s2,32(sp)
10008312:	49f2                	lw	s3,28(sp)
10008314:	4a62                	lw	s4,24(sp)
10008316:	4ad2                	lw	s5,20(sp)
10008318:	4b42                	lw	s6,16(sp)
1000831a:	4bb2                	lw	s7,12(sp)
1000831c:	6145                	addi	sp,sp,48
1000831e:	8082                	ret

10008320 <core::fmt::Formatter::write_str>:
10008320:	1141                	addi	sp,sp,-16
10008322:	c606                	sw	ra,12(sp)
10008324:	c422                	sw	s0,8(sp)
10008326:	0800                	addi	s0,sp,16
10008328:	5114                	lw	a3,32(a0)
1000832a:	4d48                	lw	a0,28(a0)
1000832c:	46dc                	lw	a5,12(a3)
1000832e:	40b2                	lw	ra,12(sp)
10008330:	4422                	lw	s0,8(sp)
10008332:	0141                	addi	sp,sp,16
10008334:	8782                	jr	a5

10008336 <core::fmt::Formatter::debug_struct_field2_finish>:
10008336:	7139                	addi	sp,sp,-64
10008338:	de06                	sw	ra,60(sp)
1000833a:	dc22                	sw	s0,56(sp)
1000833c:	da26                	sw	s1,52(sp)
1000833e:	d84a                	sw	s2,48(sp)
10008340:	d64e                	sw	s3,44(sp)
10008342:	d452                	sw	s4,40(sp)
10008344:	d256                	sw	s5,36(sp)
10008346:	d05a                	sw	s6,32(sp)
10008348:	ce5e                	sw	s7,28(sp)
1000834a:	cc62                	sw	s8,24(sp)
1000834c:	ca66                	sw	s9,20(sp)
1000834e:	0080                	addi	s0,sp,64
10008350:	8946                	mv	s2,a7
10008352:	89c2                	mv	s3,a6
10008354:	8a3e                	mv	s4,a5
10008356:	8aba                	mv	s5,a4
10008358:	8b36                	mv	s6,a3
1000835a:	84aa                	mv	s1,a0
1000835c:	4d48                	lw	a0,28(a0)
1000835e:	5094                	lw	a3,32(s1)
10008360:	00042b83          	lw	s7,0(s0)
10008364:	00442c03          	lw	s8,4(s0)
10008368:	00842c83          	lw	s9,8(s0)
1000836c:	46d4                	lw	a3,12(a3)
1000836e:	9682                	jalr	a3
10008370:	fc942623          	sw	s1,-52(s0)
10008374:	fca40823          	sb	a0,-48(s0)
10008378:	fc0408a3          	sb	zero,-47(s0)
1000837c:	fcc40513          	addi	a0,s0,-52
10008380:	85da                	mv	a1,s6
10008382:	8656                	mv	a2,s5
10008384:	86d2                	mv	a3,s4
10008386:	874e                	mv	a4,s3
10008388:	00000097          	auipc	ra,0x0
1000838c:	812080e7          	jalr	-2030(ra) # 10007b9a <core::fmt::builders::DebugStruct::field>
10008390:	fcc40513          	addi	a0,s0,-52
10008394:	85ca                	mv	a1,s2
10008396:	865e                	mv	a2,s7
10008398:	86e2                	mv	a3,s8
1000839a:	8766                	mv	a4,s9
1000839c:	fffff097          	auipc	ra,0xfffff
100083a0:	7fe080e7          	jalr	2046(ra) # 10007b9a <core::fmt::builders::DebugStruct::field>
100083a4:	fd044583          	lbu	a1,-48(s0)
100083a8:	fd144603          	lbu	a2,-47(s0)
100083ac:	00b66533          	or	a0,a2,a1
100083b0:	ca1d                	beqz	a2,100083e6 <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100083b2:	8985                	andi	a1,a1,1
100083b4:	e98d                	bnez	a1,100083e6 <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100083b6:	fcc42503          	lw	a0,-52(s0)
100083ba:	01454583          	lbu	a1,20(a0)
100083be:	8991                	andi	a1,a1,4
100083c0:	e991                	bnez	a1,100083d4 <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
100083c2:	510c                	lw	a1,32(a0)
100083c4:	4d48                	lw	a0,28(a0)
100083c6:	45d4                	lw	a3,12(a1)
100083c8:	1000b5b7          	lui	a1,0x1000b
100083cc:	7ef58593          	addi	a1,a1,2031 # 1000b7ef <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100083d0:	4609                	li	a2,2
100083d2:	a809                	j	100083e4 <core::fmt::Formatter::debug_struct_field2_finish+0xae>
100083d4:	510c                	lw	a1,32(a0)
100083d6:	4d48                	lw	a0,28(a0)
100083d8:	45d4                	lw	a3,12(a1)
100083da:	1000b5b7          	lui	a1,0x1000b
100083de:	7ee58593          	addi	a1,a1,2030 # 1000b7ee <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100083e2:	4605                	li	a2,1
100083e4:	9682                	jalr	a3
100083e6:	8905                	andi	a0,a0,1
100083e8:	50f2                	lw	ra,60(sp)
100083ea:	5462                	lw	s0,56(sp)
100083ec:	54d2                	lw	s1,52(sp)
100083ee:	5942                	lw	s2,48(sp)
100083f0:	59b2                	lw	s3,44(sp)
100083f2:	5a22                	lw	s4,40(sp)
100083f4:	5a92                	lw	s5,36(sp)
100083f6:	5b02                	lw	s6,32(sp)
100083f8:	4bf2                	lw	s7,28(sp)
100083fa:	4c62                	lw	s8,24(sp)
100083fc:	4cd2                	lw	s9,20(sp)
100083fe:	6121                	addi	sp,sp,64
10008400:	8082                	ret

10008402 <core::fmt::Formatter::debug_struct_field3_finish>:
10008402:	715d                	addi	sp,sp,-80
10008404:	c686                	sw	ra,76(sp)
10008406:	c4a2                	sw	s0,72(sp)
10008408:	c2a6                	sw	s1,68(sp)
1000840a:	c0ca                	sw	s2,64(sp)
1000840c:	de4e                	sw	s3,60(sp)
1000840e:	dc52                	sw	s4,56(sp)
10008410:	da56                	sw	s5,52(sp)
10008412:	d85a                	sw	s6,48(sp)
10008414:	d65e                	sw	s7,44(sp)
10008416:	d462                	sw	s8,40(sp)
10008418:	d266                	sw	s9,36(sp)
1000841a:	d06a                	sw	s10,32(sp)
1000841c:	ce6e                	sw	s11,28(sp)
1000841e:	0880                	addi	s0,sp,80
10008420:	fd142023          	sw	a7,-64(s0)
10008424:	89c2                	mv	s3,a6
10008426:	8a3e                	mv	s4,a5
10008428:	8aba                	mv	s5,a4
1000842a:	8b36                	mv	s6,a3
1000842c:	84aa                	mv	s1,a0
1000842e:	4448                	lw	a0,12(s0)
10008430:	faa42e23          	sw	a0,-68(s0)
10008434:	01042c03          	lw	s8,16(s0)
10008438:	01442c83          	lw	s9,20(s0)
1000843c:	01842d03          	lw	s10,24(s0)
10008440:	4cc8                	lw	a0,28(s1)
10008442:	5094                	lw	a3,32(s1)
10008444:	00042d83          	lw	s11,0(s0)
10008448:	00442903          	lw	s2,4(s0)
1000844c:	00842b83          	lw	s7,8(s0)
10008450:	46d4                	lw	a3,12(a3)
10008452:	9682                	jalr	a3
10008454:	fc942223          	sw	s1,-60(s0)
10008458:	fca40423          	sb	a0,-56(s0)
1000845c:	fc0404a3          	sb	zero,-55(s0)
10008460:	fc440513          	addi	a0,s0,-60
10008464:	85da                	mv	a1,s6
10008466:	8656                	mv	a2,s5
10008468:	86d2                	mv	a3,s4
1000846a:	874e                	mv	a4,s3
1000846c:	fffff097          	auipc	ra,0xfffff
10008470:	72e080e7          	jalr	1838(ra) # 10007b9a <core::fmt::builders::DebugStruct::field>
10008474:	fc440513          	addi	a0,s0,-60
10008478:	fc042583          	lw	a1,-64(s0)
1000847c:	866e                	mv	a2,s11
1000847e:	86ca                	mv	a3,s2
10008480:	875e                	mv	a4,s7
10008482:	fffff097          	auipc	ra,0xfffff
10008486:	718080e7          	jalr	1816(ra) # 10007b9a <core::fmt::builders::DebugStruct::field>
1000848a:	fc440513          	addi	a0,s0,-60
1000848e:	fbc42583          	lw	a1,-68(s0)
10008492:	8662                	mv	a2,s8
10008494:	86e6                	mv	a3,s9
10008496:	876a                	mv	a4,s10
10008498:	fffff097          	auipc	ra,0xfffff
1000849c:	702080e7          	jalr	1794(ra) # 10007b9a <core::fmt::builders::DebugStruct::field>
100084a0:	fc844583          	lbu	a1,-56(s0)
100084a4:	fc944603          	lbu	a2,-55(s0)
100084a8:	00b66533          	or	a0,a2,a1
100084ac:	ca1d                	beqz	a2,100084e2 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100084ae:	8985                	andi	a1,a1,1
100084b0:	e98d                	bnez	a1,100084e2 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100084b2:	fc442503          	lw	a0,-60(s0)
100084b6:	01454583          	lbu	a1,20(a0)
100084ba:	8991                	andi	a1,a1,4
100084bc:	e991                	bnez	a1,100084d0 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
100084be:	510c                	lw	a1,32(a0)
100084c0:	4d48                	lw	a0,28(a0)
100084c2:	45d4                	lw	a3,12(a1)
100084c4:	1000b5b7          	lui	a1,0x1000b
100084c8:	7ef58593          	addi	a1,a1,2031 # 1000b7ef <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100084cc:	4609                	li	a2,2
100084ce:	a809                	j	100084e0 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
100084d0:	510c                	lw	a1,32(a0)
100084d2:	4d48                	lw	a0,28(a0)
100084d4:	45d4                	lw	a3,12(a1)
100084d6:	1000b5b7          	lui	a1,0x1000b
100084da:	7ee58593          	addi	a1,a1,2030 # 1000b7ee <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100084de:	4605                	li	a2,1
100084e0:	9682                	jalr	a3
100084e2:	8905                	andi	a0,a0,1
100084e4:	40b6                	lw	ra,76(sp)
100084e6:	4426                	lw	s0,72(sp)
100084e8:	4496                	lw	s1,68(sp)
100084ea:	4906                	lw	s2,64(sp)
100084ec:	59f2                	lw	s3,60(sp)
100084ee:	5a62                	lw	s4,56(sp)
100084f0:	5ad2                	lw	s5,52(sp)
100084f2:	5b42                	lw	s6,48(sp)
100084f4:	5bb2                	lw	s7,44(sp)
100084f6:	5c22                	lw	s8,40(sp)
100084f8:	5c92                	lw	s9,36(sp)
100084fa:	5d02                	lw	s10,32(sp)
100084fc:	4df2                	lw	s11,28(sp)
100084fe:	6161                	addi	sp,sp,80
10008500:	8082                	ret

10008502 <core::fmt::Formatter::debug_tuple_field1_finish>:
10008502:	711d                	addi	sp,sp,-96
10008504:	ce86                	sw	ra,92(sp)
10008506:	cca2                	sw	s0,88(sp)
10008508:	caa6                	sw	s1,84(sp)
1000850a:	c8ca                	sw	s2,80(sp)
1000850c:	c6ce                	sw	s3,76(sp)
1000850e:	c4d2                	sw	s4,72(sp)
10008510:	c2d6                	sw	s5,68(sp)
10008512:	c0da                	sw	s6,64(sp)
10008514:	de5e                	sw	s7,60(sp)
10008516:	dc62                	sw	s8,56(sp)
10008518:	1080                	addi	s0,sp,96
1000851a:	8aba                	mv	s5,a4
1000851c:	8a36                	mv	s4,a3
1000851e:	8932                	mv	s2,a2
10008520:	8b2a                	mv	s6,a0
10008522:	02052b83          	lw	s7,32(a0)
10008526:	01c52c03          	lw	s8,28(a0)
1000852a:	00cba483          	lw	s1,12(s7)
1000852e:	8562                	mv	a0,s8
10008530:	9482                	jalr	s1
10008532:	4985                	li	s3,1
10008534:	cd11                	beqz	a0,10008550 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
10008536:	854e                	mv	a0,s3
10008538:	40f6                	lw	ra,92(sp)
1000853a:	4466                	lw	s0,88(sp)
1000853c:	44d6                	lw	s1,84(sp)
1000853e:	4946                	lw	s2,80(sp)
10008540:	49b6                	lw	s3,76(sp)
10008542:	4a26                	lw	s4,72(sp)
10008544:	4a96                	lw	s5,68(sp)
10008546:	4b06                	lw	s6,64(sp)
10008548:	5bf2                	lw	s7,60(sp)
1000854a:	5c62                	lw	s8,56(sp)
1000854c:	6125                	addi	sp,sp,96
1000854e:	8082                	ret
10008550:	014b4503          	lbu	a0,20(s6)
10008554:	8911                	andi	a0,a0,4
10008556:	e10d                	bnez	a0,10008578 <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
10008558:	1000b5b7          	lui	a1,0x1000b
1000855c:	7f158593          	addi	a1,a1,2033 # 1000b7f1 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
10008560:	4605                	li	a2,1
10008562:	4985                	li	s3,1
10008564:	8562                	mv	a0,s8
10008566:	9482                	jalr	s1
10008568:	f579                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000856a:	00caa603          	lw	a2,12(s5)
1000856e:	8552                	mv	a0,s4
10008570:	85da                	mv	a1,s6
10008572:	9602                	jalr	a2
10008574:	f169                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10008576:	a869                	j	10008610 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
10008578:	1000b5b7          	lui	a1,0x1000b
1000857c:	7f258593          	addi	a1,a1,2034 # 1000b7f2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
10008580:	4609                	li	a2,2
10008582:	8562                	mv	a0,s8
10008584:	9482                	jalr	s1
10008586:	f945                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10008588:	4985                	li	s3,1
1000858a:	fb340813          	addi	a6,s0,-77
1000858e:	000b2583          	lw	a1,0(s6)
10008592:	004b2603          	lw	a2,4(s6)
10008596:	008b2683          	lw	a3,8(s6)
1000859a:	00cb2703          	lw	a4,12(s6)
1000859e:	010b2783          	lw	a5,16(s6)
100085a2:	014b2483          	lw	s1,20(s6)
100085a6:	018b2503          	lw	a0,24(s6)
100085aa:	fb842223          	sw	s8,-92(s0)
100085ae:	fb742423          	sw	s7,-88(s0)
100085b2:	fb042623          	sw	a6,-84(s0)
100085b6:	fa440813          	addi	a6,s0,-92
100085ba:	fab42a23          	sw	a1,-76(s0)
100085be:	fac42c23          	sw	a2,-72(s0)
100085c2:	fad42e23          	sw	a3,-68(s0)
100085c6:	fce42023          	sw	a4,-64(s0)
100085ca:	1000b5b7          	lui	a1,0x1000b
100085ce:	7cc58593          	addi	a1,a1,1996 # 1000b7cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
100085d2:	00caa603          	lw	a2,12(s5)
100085d6:	fb3409a3          	sb	s3,-77(s0)
100085da:	fcf42223          	sw	a5,-60(s0)
100085de:	fc942423          	sw	s1,-56(s0)
100085e2:	fca42623          	sw	a0,-52(s0)
100085e6:	fd042823          	sw	a6,-48(s0)
100085ea:	fcb42a23          	sw	a1,-44(s0)
100085ee:	fb440593          	addi	a1,s0,-76
100085f2:	8552                	mv	a0,s4
100085f4:	9602                	jalr	a2
100085f6:	f121                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100085f8:	fd442583          	lw	a1,-44(s0)
100085fc:	fd042503          	lw	a0,-48(s0)
10008600:	45d4                	lw	a3,12(a1)
10008602:	1000b5b7          	lui	a1,0x1000b
10008606:	7ec58593          	addi	a1,a1,2028 # 1000b7ec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
1000860a:	4609                	li	a2,2
1000860c:	9682                	jalr	a3
1000860e:	f505                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10008610:	02091363          	bnez	s2,10008636 <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10008614:	014b4503          	lbu	a0,20(s6)
10008618:	8911                	andi	a0,a0,4
1000861a:	ed11                	bnez	a0,10008636 <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
1000861c:	020b2583          	lw	a1,32(s6)
10008620:	01cb2503          	lw	a0,28(s6)
10008624:	45d4                	lw	a3,12(a1)
10008626:	1000b5b7          	lui	a1,0x1000b
1000862a:	7f458593          	addi	a1,a1,2036 # 1000b7f4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
1000862e:	4605                	li	a2,1
10008630:	4985                	li	s3,1
10008632:	9682                	jalr	a3
10008634:	f109                	bnez	a0,10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10008636:	020b2583          	lw	a1,32(s6)
1000863a:	01cb2503          	lw	a0,28(s6)
1000863e:	45d4                	lw	a3,12(a1)
10008640:	1000b5b7          	lui	a1,0x1000b
10008644:	72058593          	addi	a1,a1,1824 # 1000b720 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
10008648:	4605                	li	a2,1
1000864a:	9682                	jalr	a3
1000864c:	89aa                	mv	s3,a0
1000864e:	b5e5                	j	10008536 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

10008650 <<str as core::fmt::Debug>::fmt>:
10008650:	711d                	addi	sp,sp,-96
10008652:	ce86                	sw	ra,92(sp)
10008654:	cca2                	sw	s0,88(sp)
10008656:	caa6                	sw	s1,84(sp)
10008658:	c8ca                	sw	s2,80(sp)
1000865a:	c6ce                	sw	s3,76(sp)
1000865c:	c4d2                	sw	s4,72(sp)
1000865e:	c2d6                	sw	s5,68(sp)
10008660:	c0da                	sw	s6,64(sp)
10008662:	de5e                	sw	s7,60(sp)
10008664:	dc62                	sw	s8,56(sp)
10008666:	da66                	sw	s9,52(sp)
10008668:	d86a                	sw	s10,48(sp)
1000866a:	d66e                	sw	s11,44(sp)
1000866c:	1080                	addi	s0,sp,96
1000866e:	8aae                	mv	s5,a1
10008670:	5204                	lw	s1,32(a2)
10008672:	01c62a03          	lw	s4,28(a2)
10008676:	0104ac83          	lw	s9,16(s1)
1000867a:	8c2a                	mv	s8,a0
1000867c:	02200593          	li	a1,34
10008680:	8552                	mv	a0,s4
10008682:	9c82                	jalr	s9
10008684:	4905                	li	s2,1
10008686:	24051f63          	bnez	a0,100088e4 <<str as core::fmt::Debug>::fmt+0x294>
1000868a:	200a8d63          	beqz	s5,100088a4 <<str as core::fmt::Debug>::fmt+0x254>
1000868e:	fa942823          	sw	s1,-80(s0)
10008692:	4b81                	li	s7,0
10008694:	4981                	li	s3,0
10008696:	41500533          	neg	a0,s5
1000869a:	faa42423          	sw	a0,-88(s0)
1000869e:	fa100d93          	li	s11,-95
100086a2:	6541                	lui	a0,0x10
100086a4:	02200b13          	li	s6,34
100086a8:	0505                	addi	a0,a0,1 # 10001 <.Lline_table_start0+0x626>
100086aa:	faa42c23          	sw	a0,-72(s0)
100086ae:	05c00913          	li	s2,92
100086b2:	fb842a23          	sw	s8,-76(s0)
100086b6:	86d6                	mv	a3,s5
100086b8:	a819                	j	100086ce <<str as core::fmt::Debug>::fmt+0x7e>
100086ba:	4505                	li	a0,1
100086bc:	954e                	add	a0,a0,s3
100086be:	fbc42583          	lw	a1,-68(s0)
100086c2:	418586b3          	sub	a3,a1,s8
100086c6:	01a509b3          	add	s3,a0,s10
100086ca:	22068d63          	beqz	a3,10008904 <<str as core::fmt::Debug>::fmt+0x2b4>
100086ce:	4d01                	li	s10,0
100086d0:	00dc07b3          	add	a5,s8,a3
100086d4:	40d005b3          	neg	a1,a3
100086d8:	01ac0533          	add	a0,s8,s10
100086dc:	00054603          	lbu	a2,0(a0)
100086e0:	f8160713          	addi	a4,a2,-127
100086e4:	01b76b63          	bltu	a4,s11,100086fa <<str as core::fmt::Debug>::fmt+0xaa>
100086e8:	01660963          	beq	a2,s6,100086fa <<str as core::fmt::Debug>::fmt+0xaa>
100086ec:	01260763          	beq	a2,s2,100086fa <<str as core::fmt::Debug>::fmt+0xaa>
100086f0:	0d05                	addi	s10,s10,1
100086f2:	01a58533          	add	a0,a1,s10
100086f6:	f16d                	bnez	a0,100086d8 <<str as core::fmt::Debug>::fmt+0x88>
100086f8:	a249                	j	1000887a <<str as core::fmt::Debug>::fmt+0x22a>
100086fa:	faf42e23          	sw	a5,-68(s0)
100086fe:	00050583          	lb	a1,0(a0)
10008702:	00150c13          	addi	s8,a0,1
10008706:	0ff5f493          	zext.b	s1,a1
1000870a:	0405df63          	bgez	a1,10008768 <<str as core::fmt::Debug>::fmt+0x118>
1000870e:	000c4603          	lbu	a2,0(s8)
10008712:	01f4f593          	andi	a1,s1,31
10008716:	00250c13          	addi	s8,a0,2
1000871a:	03f67693          	andi	a3,a2,63
1000871e:	0e000613          	li	a2,224
10008722:	02c4eb63          	bltu	s1,a2,10008758 <<str as core::fmt::Debug>::fmt+0x108>
10008726:	000c4703          	lbu	a4,0(s8)
1000872a:	00350613          	addi	a2,a0,3
1000872e:	069a                	slli	a3,a3,0x6
10008730:	03f77713          	andi	a4,a4,63
10008734:	8ed9                	or	a3,a3,a4
10008736:	0f000713          	li	a4,240
1000873a:	02e4e363          	bltu	s1,a4,10008760 <<str as core::fmt::Debug>::fmt+0x110>
1000873e:	00450c13          	addi	s8,a0,4
10008742:	00064503          	lbu	a0,0(a2)
10008746:	05f6                	slli	a1,a1,0x1d
10008748:	81ad                	srli	a1,a1,0xb
1000874a:	069a                	slli	a3,a3,0x6
1000874c:	03f57513          	andi	a0,a0,63
10008750:	8d4d                	or	a0,a0,a1
10008752:	00a6e4b3          	or	s1,a3,a0
10008756:	a809                	j	10008768 <<str as core::fmt::Debug>::fmt+0x118>
10008758:	059a                	slli	a1,a1,0x6
1000875a:	00d5e4b3          	or	s1,a1,a3
1000875e:	a029                	j	10008768 <<str as core::fmt::Debug>::fmt+0x118>
10008760:	05b2                	slli	a1,a1,0xc
10008762:	00b6e4b3          	or	s1,a3,a1
10008766:	8c32                	mv	s8,a2
10008768:	fc040513          	addi	a0,s0,-64
1000876c:	85a6                	mv	a1,s1
1000876e:	fb842603          	lw	a2,-72(s0)
10008772:	fffff097          	auipc	ra,0xfffff
10008776:	c64080e7          	jalr	-924(ra) # 100073d6 <core::char::methods::<impl char>::escape_debug_ext>
1000877a:	fc044503          	lbu	a0,-64(s0)
1000877e:	08000593          	li	a1,128
10008782:	0cb50e63          	beq	a0,a1,1000885e <<str as core::fmt::Debug>::fmt+0x20e>
10008786:	fca44503          	lbu	a0,-54(s0)
1000878a:	fcb44583          	lbu	a1,-53(s0)
1000878e:	8d89                	sub	a1,a1,a0
10008790:	0ff5f513          	zext.b	a0,a1
10008794:	4585                	li	a1,1
10008796:	0cb50463          	beq	a0,a1,1000885e <<str as core::fmt::Debug>::fmt+0x20e>
1000879a:	fb942623          	sw	s9,-84(s0)
1000879e:	01a986b3          	add	a3,s3,s10
100087a2:	1976e463          	bltu	a3,s7,1000892a <<str as core::fmt::Debug>::fmt+0x2da>
100087a6:	fb442583          	lw	a1,-76(s0)
100087aa:	95de                	add	a1,a1,s7
100087ac:	000b8d63          	beqz	s7,100087c6 <<str as core::fmt::Debug>::fmt+0x176>
100087b0:	015bf963          	bgeu	s7,s5,100087c2 <<str as core::fmt::Debug>::fmt+0x172>
100087b4:	00058503          	lb	a0,0(a1)
100087b8:	fbf00613          	li	a2,-65
100087bc:	00a64563          	blt	a2,a0,100087c6 <<str as core::fmt::Debug>::fmt+0x176>
100087c0:	a2ad                	j	1000892a <<str as core::fmt::Debug>::fmt+0x2da>
100087c2:	175b9463          	bne	s7,s5,1000892a <<str as core::fmt::Debug>::fmt+0x2da>
100087c6:	c29d                	beqz	a3,100087ec <<str as core::fmt::Debug>::fmt+0x19c>
100087c8:	0156fd63          	bgeu	a3,s5,100087e2 <<str as core::fmt::Debug>::fmt+0x192>
100087cc:	fb442503          	lw	a0,-76(s0)
100087d0:	954e                	add	a0,a0,s3
100087d2:	956a                	add	a0,a0,s10
100087d4:	00050503          	lb	a0,0(a0)
100087d8:	fbf00613          	li	a2,-65
100087dc:	00a64863          	blt	a2,a0,100087ec <<str as core::fmt::Debug>::fmt+0x19c>
100087e0:	a2a9                	j	1000892a <<str as core::fmt::Debug>::fmt+0x2da>
100087e2:	fa842503          	lw	a0,-88(s0)
100087e6:	9536                	add	a0,a0,a3
100087e8:	14051163          	bnez	a0,1000892a <<str as core::fmt::Debug>::fmt+0x2da>
100087ec:	fb042503          	lw	a0,-80(s0)
100087f0:	00c52c83          	lw	s9,12(a0)
100087f4:	41798633          	sub	a2,s3,s7
100087f8:	966a                	add	a2,a2,s10
100087fa:	8552                	mv	a0,s4
100087fc:	9c82                	jalr	s9
100087fe:	12051463          	bnez	a0,10008926 <<str as core::fmt::Debug>::fmt+0x2d6>
10008802:	fc044503          	lbu	a0,-64(s0)
10008806:	08000593          	li	a1,128
1000880a:	00b51a63          	bne	a0,a1,1000881e <<str as core::fmt::Debug>::fmt+0x1ce>
1000880e:	fc442583          	lw	a1,-60(s0)
10008812:	8552                	mv	a0,s4
10008814:	fac42603          	lw	a2,-84(s0)
10008818:	9602                	jalr	a2
1000881a:	cd09                	beqz	a0,10008834 <<str as core::fmt::Debug>::fmt+0x1e4>
1000881c:	a229                	j	10008926 <<str as core::fmt::Debug>::fmt+0x2d6>
1000881e:	fca44583          	lbu	a1,-54(s0)
10008822:	fcb44603          	lbu	a2,-53(s0)
10008826:	8e0d                	sub	a2,a2,a1
10008828:	fc040513          	addi	a0,s0,-64
1000882c:	95aa                	add	a1,a1,a0
1000882e:	8552                	mv	a0,s4
10008830:	9c82                	jalr	s9
10008832:	e975                	bnez	a0,10008926 <<str as core::fmt::Debug>::fmt+0x2d6>
10008834:	08000513          	li	a0,128
10008838:	00a4f463          	bgeu	s1,a0,10008840 <<str as core::fmt::Debug>::fmt+0x1f0>
1000883c:	4b85                	li	s7,1
1000883e:	a819                	j	10008854 <<str as core::fmt::Debug>::fmt+0x204>
10008840:	00b4d513          	srli	a0,s1,0xb
10008844:	e119                	bnez	a0,1000884a <<str as core::fmt::Debug>::fmt+0x1fa>
10008846:	4b89                	li	s7,2
10008848:	a031                	j	10008854 <<str as core::fmt::Debug>::fmt+0x204>
1000884a:	0104d513          	srli	a0,s1,0x10
1000884e:	00a03bb3          	snez	s7,a0
10008852:	0b8d                	addi	s7,s7,3
10008854:	01a98533          	add	a0,s3,s10
10008858:	9baa                	add	s7,s7,a0
1000885a:	fac42c83          	lw	s9,-84(s0)
1000885e:	08000513          	li	a0,128
10008862:	e4a4ece3          	bltu	s1,a0,100086ba <<str as core::fmt::Debug>::fmt+0x6a>
10008866:	00b4d513          	srli	a0,s1,0xb
1000886a:	e119                	bnez	a0,10008870 <<str as core::fmt::Debug>::fmt+0x220>
1000886c:	4509                	li	a0,2
1000886e:	b5b9                	j	100086bc <<str as core::fmt::Debug>::fmt+0x6c>
10008870:	80c1                	srli	s1,s1,0x10
10008872:	00903533          	snez	a0,s1
10008876:	050d                	addi	a0,a0,3
10008878:	b591                	j	100086bc <<str as core::fmt::Debug>::fmt+0x6c>
1000887a:	96ce                	add	a3,a3,s3
1000887c:	fb442c03          	lw	s8,-76(s0)
10008880:	0976e863          	bltu	a3,s7,10008910 <<str as core::fmt::Debug>::fmt+0x2c0>
10008884:	4905                	li	s2,1
10008886:	fb042483          	lw	s1,-80(s0)
1000888a:	020b8263          	beqz	s7,100088ae <<str as core::fmt::Debug>::fmt+0x25e>
1000888e:	015bfe63          	bgeu	s7,s5,100088aa <<str as core::fmt::Debug>::fmt+0x25a>
10008892:	017c0533          	add	a0,s8,s7
10008896:	00050503          	lb	a0,0(a0)
1000889a:	fbf00593          	li	a1,-65
1000889e:	00a5c863          	blt	a1,a0,100088ae <<str as core::fmt::Debug>::fmt+0x25e>
100088a2:	a0bd                	j	10008910 <<str as core::fmt::Debug>::fmt+0x2c0>
100088a4:	4681                	li	a3,0
100088a6:	4b81                	li	s7,0
100088a8:	a00d                	j	100088ca <<str as core::fmt::Debug>::fmt+0x27a>
100088aa:	075b9363          	bne	s7,s5,10008910 <<str as core::fmt::Debug>::fmt+0x2c0>
100088ae:	ce91                	beqz	a3,100088ca <<str as core::fmt::Debug>::fmt+0x27a>
100088b0:	0156fb63          	bgeu	a3,s5,100088c6 <<str as core::fmt::Debug>::fmt+0x276>
100088b4:	00dc0533          	add	a0,s8,a3
100088b8:	00050503          	lb	a0,0(a0)
100088bc:	fbf00593          	li	a1,-65
100088c0:	00a5c563          	blt	a1,a0,100088ca <<str as core::fmt::Debug>::fmt+0x27a>
100088c4:	a0b1                	j	10008910 <<str as core::fmt::Debug>::fmt+0x2c0>
100088c6:	05569563          	bne	a3,s5,10008910 <<str as core::fmt::Debug>::fmt+0x2c0>
100088ca:	44d8                	lw	a4,12(s1)
100088cc:	41768633          	sub	a2,a3,s7
100088d0:	017c05b3          	add	a1,s8,s7
100088d4:	8552                	mv	a0,s4
100088d6:	9702                	jalr	a4
100088d8:	e511                	bnez	a0,100088e4 <<str as core::fmt::Debug>::fmt+0x294>
100088da:	02200593          	li	a1,34
100088de:	8552                	mv	a0,s4
100088e0:	9c82                	jalr	s9
100088e2:	892a                	mv	s2,a0
100088e4:	854a                	mv	a0,s2
100088e6:	40f6                	lw	ra,92(sp)
100088e8:	4466                	lw	s0,88(sp)
100088ea:	44d6                	lw	s1,84(sp)
100088ec:	4946                	lw	s2,80(sp)
100088ee:	49b6                	lw	s3,76(sp)
100088f0:	4a26                	lw	s4,72(sp)
100088f2:	4a96                	lw	s5,68(sp)
100088f4:	4b06                	lw	s6,64(sp)
100088f6:	5bf2                	lw	s7,60(sp)
100088f8:	5c62                	lw	s8,56(sp)
100088fa:	5cd2                	lw	s9,52(sp)
100088fc:	5d42                	lw	s10,48(sp)
100088fe:	5db2                	lw	s11,44(sp)
10008900:	6125                	addi	sp,sp,96
10008902:	8082                	ret
10008904:	01a506b3          	add	a3,a0,s10
10008908:	fb442c03          	lw	s8,-76(s0)
1000890c:	f776fce3          	bgeu	a3,s7,10008884 <<str as core::fmt::Debug>::fmt+0x234>
10008910:	1000c737          	lui	a4,0x1000c
10008914:	8ec70713          	addi	a4,a4,-1812 # 1000b8ec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
10008918:	8562                	mv	a0,s8
1000891a:	85d6                	mv	a1,s5
1000891c:	865e                	mv	a2,s7
1000891e:	00000097          	auipc	ra,0x0
10008922:	260080e7          	jalr	608(ra) # 10008b7e <core::str::slice_error_fail>
10008926:	4905                	li	s2,1
10008928:	bf75                	j	100088e4 <<str as core::fmt::Debug>::fmt+0x294>
1000892a:	1000c737          	lui	a4,0x1000c
1000892e:	8dc70713          	addi	a4,a4,-1828 # 1000b8dc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
10008932:	fb442503          	lw	a0,-76(s0)
10008936:	85d6                	mv	a1,s5
10008938:	865e                	mv	a2,s7
1000893a:	00000097          	auipc	ra,0x0
1000893e:	244080e7          	jalr	580(ra) # 10008b7e <core::str::slice_error_fail>

10008942 <<char as core::fmt::Debug>::fmt>:
10008942:	7179                	addi	sp,sp,-48
10008944:	d606                	sw	ra,44(sp)
10008946:	d422                	sw	s0,40(sp)
10008948:	d226                	sw	s1,36(sp)
1000894a:	d04a                	sw	s2,32(sp)
1000894c:	ce4e                	sw	s3,28(sp)
1000894e:	cc52                	sw	s4,24(sp)
10008950:	1800                	addi	s0,sp,48
10008952:	0205aa03          	lw	s4,32(a1)
10008956:	01c5a903          	lw	s2,28(a1)
1000895a:	010a2983          	lw	s3,16(s4)
1000895e:	84aa                	mv	s1,a0
10008960:	02700593          	li	a1,39
10008964:	854a                	mv	a0,s2
10008966:	9982                	jalr	s3
10008968:	c119                	beqz	a0,1000896e <<char as core::fmt::Debug>::fmt+0x2c>
1000896a:	4505                	li	a0,1
1000896c:	a0b9                	j	100089ba <<char as core::fmt::Debug>::fmt+0x78>
1000896e:	408c                	lw	a1,0(s1)
10008970:	fdc40513          	addi	a0,s0,-36
10008974:	10100613          	li	a2,257
10008978:	fdc40493          	addi	s1,s0,-36
1000897c:	fffff097          	auipc	ra,0xfffff
10008980:	a5a080e7          	jalr	-1446(ra) # 100073d6 <core::char::methods::<impl char>::escape_debug_ext>
10008984:	fdc44503          	lbu	a0,-36(s0)
10008988:	08000593          	li	a1,128
1000898c:	00b51863          	bne	a0,a1,1000899c <<char as core::fmt::Debug>::fmt+0x5a>
10008990:	fe042583          	lw	a1,-32(s0)
10008994:	854a                	mv	a0,s2
10008996:	9982                	jalr	s3
10008998:	f969                	bnez	a0,1000896a <<char as core::fmt::Debug>::fmt+0x28>
1000899a:	a821                	j	100089b2 <<char as core::fmt::Debug>::fmt+0x70>
1000899c:	fe644583          	lbu	a1,-26(s0)
100089a0:	fe744603          	lbu	a2,-25(s0)
100089a4:	00ca2683          	lw	a3,12(s4)
100089a8:	8e0d                	sub	a2,a2,a1
100089aa:	95a6                	add	a1,a1,s1
100089ac:	854a                	mv	a0,s2
100089ae:	9682                	jalr	a3
100089b0:	fd4d                	bnez	a0,1000896a <<char as core::fmt::Debug>::fmt+0x28>
100089b2:	02700593          	li	a1,39
100089b6:	854a                	mv	a0,s2
100089b8:	9982                	jalr	s3
100089ba:	50b2                	lw	ra,44(sp)
100089bc:	5422                	lw	s0,40(sp)
100089be:	5492                	lw	s1,36(sp)
100089c0:	5902                	lw	s2,32(sp)
100089c2:	49f2                	lw	s3,28(sp)
100089c4:	4a62                	lw	s4,24(sp)
100089c6:	6145                	addi	sp,sp,48
100089c8:	8082                	ret

100089ca <core::slice::index::slice_end_index_len_fail>:
100089ca:	1141                	addi	sp,sp,-16
100089cc:	c606                	sw	ra,12(sp)
100089ce:	c422                	sw	s0,8(sp)
100089d0:	0800                	addi	s0,sp,16
100089d2:	00001097          	auipc	ra,0x1
100089d6:	b0e080e7          	jalr	-1266(ra) # 100094e0 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

100089da <core::slice::index::slice_index_order_fail>:
100089da:	1141                	addi	sp,sp,-16
100089dc:	c606                	sw	ra,12(sp)
100089de:	c422                	sw	s0,8(sp)
100089e0:	0800                	addi	s0,sp,16
100089e2:	00001097          	auipc	ra,0x1
100089e6:	b5e080e7          	jalr	-1186(ra) # 10009540 <core::slice::index::slice_index_order_fail::do_panic::runtime>

100089ea <core::str::count::do_count_chars>:
100089ea:	1141                	addi	sp,sp,-16
100089ec:	c606                	sw	ra,12(sp)
100089ee:	c422                	sw	s0,8(sp)
100089f0:	c226                	sw	s1,4(sp)
100089f2:	0800                	addi	s0,sp,16
100089f4:	862a                	mv	a2,a0
100089f6:	050d                	addi	a0,a0,3
100089f8:	9971                	andi	a0,a0,-4
100089fa:	40c507b3          	sub	a5,a0,a2
100089fe:	02f5f463          	bgeu	a1,a5,10008a26 <core::str::count::do_count_chars+0x3c>
10008a02:	4501                	li	a0,0
10008a04:	cd81                	beqz	a1,10008a1c <core::str::count::do_count_chars+0x32>
10008a06:	95b2                	add	a1,a1,a2
10008a08:	00060683          	lb	a3,0(a2)
10008a0c:	0605                	addi	a2,a2,1
10008a0e:	fc06a693          	slti	a3,a3,-64
10008a12:	0016c693          	xori	a3,a3,1
10008a16:	9536                	add	a0,a0,a3
10008a18:	feb618e3          	bne	a2,a1,10008a08 <core::str::count::do_count_chars+0x1e>
10008a1c:	40b2                	lw	ra,12(sp)
10008a1e:	4422                	lw	s0,8(sp)
10008a20:	4492                	lw	s1,4(sp)
10008a22:	0141                	addi	sp,sp,16
10008a24:	8082                	ret
10008a26:	40f586b3          	sub	a3,a1,a5
10008a2a:	0026d293          	srli	t0,a3,0x2
10008a2e:	fc028ae3          	beqz	t0,10008a02 <core::str::count::do_count_chars+0x18>
10008a32:	97b2                	add	a5,a5,a2
10008a34:	0036f593          	andi	a1,a3,3
10008a38:	00c51463          	bne	a0,a2,10008a40 <core::str::count::do_count_chars+0x56>
10008a3c:	4501                	li	a0,0
10008a3e:	a821                	j	10008a56 <core::str::count::do_count_chars+0x6c>
10008a40:	4501                	li	a0,0
10008a42:	00060703          	lb	a4,0(a2)
10008a46:	0605                	addi	a2,a2,1
10008a48:	fc072713          	slti	a4,a4,-64
10008a4c:	00174713          	xori	a4,a4,1
10008a50:	953a                	add	a0,a0,a4
10008a52:	fef618e3          	bne	a2,a5,10008a42 <core::str::count::do_count_chars+0x58>
10008a56:	4601                	li	a2,0
10008a58:	cd89                	beqz	a1,10008a72 <core::str::count::do_count_chars+0x88>
10008a5a:	9af1                	andi	a3,a3,-4
10008a5c:	96be                	add	a3,a3,a5
10008a5e:	00068703          	lb	a4,0(a3)
10008a62:	15fd                	addi	a1,a1,-1
10008a64:	fc072713          	slti	a4,a4,-64
10008a68:	00174713          	xori	a4,a4,1
10008a6c:	963a                	add	a2,a2,a4
10008a6e:	0685                	addi	a3,a3,1
10008a70:	f5fd                	bnez	a1,10008a5e <core::str::count::do_count_chars+0x74>
10008a72:	010105b7          	lui	a1,0x1010
10008a76:	00ff06b7          	lui	a3,0xff0
10008a7a:	9532                	add	a0,a0,a2
10008a7c:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc69cb>
10008a80:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa69c9>
10008a84:	4811                	li	a6,4
10008a86:	a025                	j	10008aae <core::str::count::do_count_chars+0xc4>
10008a88:	005387b3          	add	a5,t2,t0
10008a8c:	406e02b3          	sub	t0,t3,t1
10008a90:	00337593          	andi	a1,t1,3
10008a94:	011ff633          	and	a2,t6,a7
10008a98:	008fd693          	srli	a3,t6,0x8
10008a9c:	0116f6b3          	and	a3,a3,a7
10008aa0:	9636                	add	a2,a2,a3
10008aa2:	01061693          	slli	a3,a2,0x10
10008aa6:	9636                	add	a2,a2,a3
10008aa8:	8241                	srli	a2,a2,0x10
10008aaa:	9532                	add	a0,a0,a2
10008aac:	edb5                	bnez	a1,10008b28 <core::str::count::do_count_chars+0x13e>
10008aae:	f60287e3          	beqz	t0,10008a1c <core::str::count::do_count_chars+0x32>
10008ab2:	8e16                	mv	t3,t0
10008ab4:	83be                	mv	t2,a5
10008ab6:	0c000593          	li	a1,192
10008aba:	8316                	mv	t1,t0
10008abc:	00b2e463          	bltu	t0,a1,10008ac4 <core::str::count::do_count_chars+0xda>
10008ac0:	0c000313          	li	t1,192
10008ac4:	00231293          	slli	t0,t1,0x2
10008ac8:	4f81                	li	t6,0
10008aca:	fb0e6fe3          	bltu	t3,a6,10008a88 <core::str::count::do_count_chars+0x9e>
10008ace:	3f02f593          	andi	a1,t0,1008
10008ad2:	00b38eb3          	add	t4,t2,a1
10008ad6:	879e                	mv	a5,t2
10008ad8:	4394                	lw	a3,0(a5)
10008ada:	43cc                	lw	a1,4(a5)
10008adc:	4790                	lw	a2,8(a5)
10008ade:	47d8                	lw	a4,12(a5)
10008ae0:	fff6c493          	not	s1,a3
10008ae4:	8299                	srli	a3,a3,0x6
10008ae6:	809d                	srli	s1,s1,0x7
10008ae8:	8ec5                	or	a3,a3,s1
10008aea:	fff5c493          	not	s1,a1
10008aee:	8199                	srli	a1,a1,0x6
10008af0:	809d                	srli	s1,s1,0x7
10008af2:	8dc5                	or	a1,a1,s1
10008af4:	fff64493          	not	s1,a2
10008af8:	8219                	srli	a2,a2,0x6
10008afa:	809d                	srli	s1,s1,0x7
10008afc:	8e45                	or	a2,a2,s1
10008afe:	fff74493          	not	s1,a4
10008b02:	8319                	srli	a4,a4,0x6
10008b04:	809d                	srli	s1,s1,0x7
10008b06:	8f45                	or	a4,a4,s1
10008b08:	01e6f6b3          	and	a3,a3,t5
10008b0c:	96fe                	add	a3,a3,t6
10008b0e:	01e5f5b3          	and	a1,a1,t5
10008b12:	01e67633          	and	a2,a2,t5
10008b16:	01e77fb3          	and	t6,a4,t5
10008b1a:	95b2                	add	a1,a1,a2
10008b1c:	95b6                	add	a1,a1,a3
10008b1e:	07c1                	addi	a5,a5,16
10008b20:	9fae                	add	t6,t6,a1
10008b22:	fbd79be3          	bne	a5,t4,10008ad8 <core::str::count::do_count_chars+0xee>
10008b26:	b78d                	j	10008a88 <core::str::count::do_count_chars+0x9e>
10008b28:	4581                	li	a1,0
10008b2a:	0fc37613          	andi	a2,t1,252
10008b2e:	060a                	slli	a2,a2,0x2
10008b30:	93b2                	add	t2,t2,a2
10008b32:	0c0e3613          	sltiu	a2,t3,192
10008b36:	40c00633          	neg	a2,a2
10008b3a:	00ce7633          	and	a2,t3,a2
10008b3e:	8a0d                	andi	a2,a2,3
10008b40:	00261693          	slli	a3,a2,0x2
10008b44:	0003a603          	lw	a2,0(t2)
10008b48:	0391                	addi	t2,t2,4
10008b4a:	fff64713          	not	a4,a2
10008b4e:	8219                	srli	a2,a2,0x6
10008b50:	831d                	srli	a4,a4,0x7
10008b52:	8e59                	or	a2,a2,a4
10008b54:	01e67633          	and	a2,a2,t5
10008b58:	16f1                	addi	a3,a3,-4
10008b5a:	95b2                	add	a1,a1,a2
10008b5c:	f6e5                	bnez	a3,10008b44 <core::str::count::do_count_chars+0x15a>
10008b5e:	0115f633          	and	a2,a1,a7
10008b62:	81a1                	srli	a1,a1,0x8
10008b64:	0115f5b3          	and	a1,a1,a7
10008b68:	95b2                	add	a1,a1,a2
10008b6a:	01059613          	slli	a2,a1,0x10
10008b6e:	95b2                	add	a1,a1,a2
10008b70:	81c1                	srli	a1,a1,0x10
10008b72:	952e                	add	a0,a0,a1
10008b74:	40b2                	lw	ra,12(sp)
10008b76:	4422                	lw	s0,8(sp)
10008b78:	4492                	lw	s1,4(sp)
10008b7a:	0141                	addi	sp,sp,16
10008b7c:	8082                	ret

10008b7e <core::str::slice_error_fail>:
10008b7e:	1141                	addi	sp,sp,-16
10008b80:	c606                	sw	ra,12(sp)
10008b82:	c422                	sw	s0,8(sp)
10008b84:	0800                	addi	s0,sp,16
10008b86:	00000097          	auipc	ra,0x0
10008b8a:	008080e7          	jalr	8(ra) # 10008b8e <core::str::slice_error_fail_rt>

10008b8e <core::str::slice_error_fail_rt>:
10008b8e:	7159                	addi	sp,sp,-112
10008b90:	d686                	sw	ra,108(sp)
10008b92:	d4a2                	sw	s0,104(sp)
10008b94:	1880                	addi	s0,sp,112
10008b96:	f8c42823          	sw	a2,-112(s0)
10008b9a:	10100793          	li	a5,257
10008b9e:	f8d42a23          	sw	a3,-108(s0)
10008ba2:	02f5e163          	bltu	a1,a5,10008bc4 <core::str::slice_error_fail_rt+0x36>
10008ba6:	10050783          	lb	a5,256(a0)
10008baa:	fbf00813          	li	a6,-65
10008bae:	02f85763          	bge	a6,a5,10008bdc <core::str::slice_error_fail_rt+0x4e>
10008bb2:	10000293          	li	t0,256
10008bb6:	005507b3          	add	a5,a0,t0
10008bba:	00078783          	lb	a5,0(a5)
10008bbe:	02f85b63          	bge	a6,a5,10008bf4 <core::str::slice_error_fail_rt+0x66>
10008bc2:	a8a9                	j	10008c1c <core::str::slice_error_fail_rt+0x8e>
10008bc4:	4885                	li	a7,1
10008bc6:	f8a42c23          	sw	a0,-104(s0)
10008bca:	f8b42e23          	sw	a1,-100(s0)
10008bce:	fb142023          	sw	a7,-96(s0)
10008bd2:	fa042223          	sw	zero,-92(s0)
10008bd6:	06c5f263          	bgeu	a1,a2,10008c3a <core::str::slice_error_fail_rt+0xac>
10008bda:	a8e1                	j	10008cb2 <core::str::slice_error_fail_rt+0x124>
10008bdc:	0ff50783          	lb	a5,255(a0)
10008be0:	02f85063          	bge	a6,a5,10008c00 <core::str::slice_error_fail_rt+0x72>
10008be4:	0ff00293          	li	t0,255
10008be8:	005507b3          	add	a5,a0,t0
10008bec:	00078783          	lb	a5,0(a5)
10008bf0:	02f84663          	blt	a6,a5,10008c1c <core::str::slice_error_fail_rt+0x8e>
10008bf4:	4601                	li	a2,0
10008bf6:	8696                	mv	a3,t0
10008bf8:	00000097          	auipc	ra,0x0
10008bfc:	f86080e7          	jalr	-122(ra) # 10008b7e <core::str::slice_error_fail>
10008c00:	0fe50783          	lb	a5,254(a0)
10008c04:	fc07a793          	slti	a5,a5,-64
10008c08:	0017c793          	xori	a5,a5,1
10008c0c:	0fd78293          	addi	t0,a5,253
10008c10:	005507b3          	add	a5,a0,t0
10008c14:	00078783          	lb	a5,0(a5)
10008c18:	fcf85ee3          	bge	a6,a5,10008bf4 <core::str::slice_error_fail_rt+0x66>
10008c1c:	4815                	li	a6,5
10008c1e:	1000c8b7          	lui	a7,0x1000c
10008c22:	91788893          	addi	a7,a7,-1769 # 1000b917 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
10008c26:	f8a42c23          	sw	a0,-104(s0)
10008c2a:	f8542e23          	sw	t0,-100(s0)
10008c2e:	fb142023          	sw	a7,-96(s0)
10008c32:	fb042223          	sw	a6,-92(s0)
10008c36:	06c5ee63          	bltu	a1,a2,10008cb2 <core::str::slice_error_fail_rt+0x124>
10008c3a:	06d5ec63          	bltu	a1,a3,10008cb2 <core::str::slice_error_fail_rt+0x124>
10008c3e:	0ec6f163          	bgeu	a3,a2,10008d20 <core::str::slice_error_fail_rt+0x192>
10008c42:	f9040513          	addi	a0,s0,-112
10008c46:	100095b7          	lui	a1,0x10009
10008c4a:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008c4e:	f9440613          	addi	a2,s0,-108
10008c52:	f9840813          	addi	a6,s0,-104
10008c56:	100097b7          	lui	a5,0x10009
10008c5a:	4c278793          	addi	a5,a5,1218 # 100094c2 <<&T as core::fmt::Display>::fmt>
10008c5e:	fa040693          	addi	a3,s0,-96
10008c62:	1000c8b7          	lui	a7,0x1000c
10008c66:	92c88893          	addi	a7,a7,-1748 # 1000b92c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
10008c6a:	fca42823          	sw	a0,-48(s0)
10008c6e:	fcb42a23          	sw	a1,-44(s0)
10008c72:	fcc42c23          	sw	a2,-40(s0)
10008c76:	fcb42e23          	sw	a1,-36(s0)
10008c7a:	4511                	li	a0,4
10008c7c:	fc042423          	sw	zero,-56(s0)
10008c80:	ff042023          	sw	a6,-32(s0)
10008c84:	fef42223          	sw	a5,-28(s0)
10008c88:	fed42423          	sw	a3,-24(s0)
10008c8c:	fef42623          	sw	a5,-20(s0)
10008c90:	fd040593          	addi	a1,s0,-48
10008c94:	fb142c23          	sw	a7,-72(s0)
10008c98:	faa42e23          	sw	a0,-68(s0)
10008c9c:	fcb42023          	sw	a1,-64(s0)
10008ca0:	fca42223          	sw	a0,-60(s0)
10008ca4:	fb840513          	addi	a0,s0,-72
10008ca8:	85ba                	mv	a1,a4
10008caa:	fffff097          	auipc	ra,0xfffff
10008cae:	a96080e7          	jalr	-1386(ra) # 10007740 <core::panicking::panic_fmt>
10008cb2:	00c5e363          	bltu	a1,a2,10008cb8 <core::str::slice_error_fail_rt+0x12a>
10008cb6:	8636                	mv	a2,a3
10008cb8:	fac42823          	sw	a2,-80(s0)
10008cbc:	fb040813          	addi	a6,s0,-80
10008cc0:	100098b7          	lui	a7,0x10009
10008cc4:	2f088893          	addi	a7,a7,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008cc8:	f9840613          	addi	a2,s0,-104
10008ccc:	100096b7          	lui	a3,0x10009
10008cd0:	4c268693          	addi	a3,a3,1218 # 100094c2 <<&T as core::fmt::Display>::fmt>
10008cd4:	fa040793          	addi	a5,s0,-96
10008cd8:	1000c537          	lui	a0,0x1000c
10008cdc:	9c450513          	addi	a0,a0,-1596 # 1000b9c4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
10008ce0:	458d                	li	a1,3
10008ce2:	fc042423          	sw	zero,-56(s0)
10008ce6:	fd042823          	sw	a6,-48(s0)
10008cea:	fd142a23          	sw	a7,-44(s0)
10008cee:	fcc42c23          	sw	a2,-40(s0)
10008cf2:	fcd42e23          	sw	a3,-36(s0)
10008cf6:	fef42023          	sw	a5,-32(s0)
10008cfa:	fed42223          	sw	a3,-28(s0)
10008cfe:	fd040613          	addi	a2,s0,-48
10008d02:	faa42c23          	sw	a0,-72(s0)
10008d06:	fab42e23          	sw	a1,-68(s0)
10008d0a:	fcc42023          	sw	a2,-64(s0)
10008d0e:	fcb42223          	sw	a1,-60(s0)
10008d12:	fb840513          	addi	a0,s0,-72
10008d16:	85ba                	mv	a1,a4
10008d18:	fffff097          	auipc	ra,0xfffff
10008d1c:	a28080e7          	jalr	-1496(ra) # 10007740 <core::panicking::panic_fmt>
10008d20:	ce19                	beqz	a2,10008d3e <core::str::slice_error_fail_rt+0x1b0>
10008d22:	00b67e63          	bgeu	a2,a1,10008d3e <core::str::slice_error_fail_rt+0x1b0>
10008d26:	962a                	add	a2,a2,a0
10008d28:	00060683          	lb	a3,0(a2)
10008d2c:	fbf00793          	li	a5,-65
10008d30:	f9440613          	addi	a2,s0,-108
10008d34:	00d7c463          	blt	a5,a3,10008d3c <core::str::slice_error_fail_rt+0x1ae>
10008d38:	f9040613          	addi	a2,s0,-112
10008d3c:	4214                	lw	a3,0(a2)
10008d3e:	fad42423          	sw	a3,-88(s0)
10008d42:	862e                	mv	a2,a1
10008d44:	02b6fa63          	bgeu	a3,a1,10008d78 <core::str::slice_error_fail_rt+0x1ea>
10008d48:	ffd68613          	addi	a2,a3,-3
10008d4c:	00c6b7b3          	sltu	a5,a3,a2
10008d50:	17fd                	addi	a5,a5,-1
10008d52:	00c7f833          	and	a6,a5,a2
10008d56:	00168793          	addi	a5,a3,1
10008d5a:	1507ea63          	bltu	a5,a6,10008eae <core::str::slice_error_fail_rt+0x320>
10008d5e:	41078633          	sub	a2,a5,a6
10008d62:	96aa                	add	a3,a3,a0
10008d64:	fc000893          	li	a7,-64
10008d68:	c619                	beqz	a2,10008d76 <core::str::slice_error_fail_rt+0x1e8>
10008d6a:	00068783          	lb	a5,0(a3)
10008d6e:	167d                	addi	a2,a2,-1
10008d70:	16fd                	addi	a3,a3,-1
10008d72:	ff17cbe3          	blt	a5,a7,10008d68 <core::str::slice_error_fail_rt+0x1da>
10008d76:	9642                	add	a2,a2,a6
10008d78:	00c506b3          	add	a3,a0,a2
10008d7c:	ea01                	bnez	a2,10008d8c <core::str::slice_error_fail_rt+0x1fe>
10008d7e:	02b61063          	bne	a2,a1,10008d9e <core::str::slice_error_fail_rt+0x210>
10008d82:	853a                	mv	a0,a4
10008d84:	fffff097          	auipc	ra,0xfffff
10008d88:	99e080e7          	jalr	-1634(ra) # 10007722 <core::option::unwrap_failed>
10008d8c:	02b67363          	bgeu	a2,a1,10008db2 <core::str::slice_error_fail_rt+0x224>
10008d90:	00068803          	lb	a6,0(a3)
10008d94:	fbf00793          	li	a5,-65
10008d98:	ff07c3e3          	blt	a5,a6,10008d7e <core::str::slice_error_fail_rt+0x1f0>
10008d9c:	a829                	j	10008db6 <core::str::slice_error_fail_rt+0x228>
10008d9e:	00068583          	lb	a1,0(a3)
10008da2:	0ff5f513          	zext.b	a0,a1
10008da6:	0005cd63          	bltz	a1,10008dc0 <core::str::slice_error_fail_rt+0x232>
10008daa:	faa42623          	sw	a0,-84(s0)
10008dae:	4505                	li	a0,1
10008db0:	a061                	j	10008e38 <core::str::slice_error_fail_rt+0x2aa>
10008db2:	fcb606e3          	beq	a2,a1,10008d7e <core::str::slice_error_fail_rt+0x1f0>
10008db6:	86ae                	mv	a3,a1
10008db8:	00000097          	auipc	ra,0x0
10008dbc:	dc6080e7          	jalr	-570(ra) # 10008b7e <core::str::slice_error_fail>
10008dc0:	0016c783          	lbu	a5,1(a3)
10008dc4:	01f57593          	andi	a1,a0,31
10008dc8:	0df00813          	li	a6,223
10008dcc:	03f7f793          	andi	a5,a5,63
10008dd0:	02a87c63          	bgeu	a6,a0,10008e08 <core::str::slice_error_fail_rt+0x27a>
10008dd4:	0026c803          	lbu	a6,2(a3)
10008dd8:	00679893          	slli	a7,a5,0x6
10008ddc:	03f87793          	andi	a5,a6,63
10008de0:	0f000813          	li	a6,240
10008de4:	00f8e7b3          	or	a5,a7,a5
10008de8:	03056463          	bltu	a0,a6,10008e10 <core::str::slice_error_fail_rt+0x282>
10008dec:	0036c503          	lbu	a0,3(a3)
10008df0:	05f6                	slli	a1,a1,0x1d
10008df2:	079a                	slli	a5,a5,0x6
10008df4:	81ad                	srli	a1,a1,0xb
10008df6:	03f57513          	andi	a0,a0,63
10008dfa:	8d5d                	or	a0,a0,a5
10008dfc:	8d4d                	or	a0,a0,a1
10008dfe:	001105b7          	lui	a1,0x110
10008e02:	f8b500e3          	beq	a0,a1,10008d82 <core::str::slice_error_fail_rt+0x1f4>
10008e06:	a801                	j	10008e16 <core::str::slice_error_fail_rt+0x288>
10008e08:	00659513          	slli	a0,a1,0x6
10008e0c:	8d5d                	or	a0,a0,a5
10008e0e:	a021                	j	10008e16 <core::str::slice_error_fail_rt+0x288>
10008e10:	00c59513          	slli	a0,a1,0xc
10008e14:	8d5d                	or	a0,a0,a5
10008e16:	08000593          	li	a1,128
10008e1a:	faa42623          	sw	a0,-84(s0)
10008e1e:	00b57463          	bgeu	a0,a1,10008e26 <core::str::slice_error_fail_rt+0x298>
10008e22:	4505                	li	a0,1
10008e24:	a811                	j	10008e38 <core::str::slice_error_fail_rt+0x2aa>
10008e26:	00b55593          	srli	a1,a0,0xb
10008e2a:	e199                	bnez	a1,10008e30 <core::str::slice_error_fail_rt+0x2a2>
10008e2c:	4509                	li	a0,2
10008e2e:	a029                	j	10008e38 <core::str::slice_error_fail_rt+0x2aa>
10008e30:	8141                	srli	a0,a0,0x10
10008e32:	00a03533          	snez	a0,a0
10008e36:	050d                	addi	a0,a0,3
10008e38:	9532                	add	a0,a0,a2
10008e3a:	fa840813          	addi	a6,s0,-88
10008e3e:	100093b7          	lui	t2,0x10009
10008e42:	2f038393          	addi	t2,t2,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008e46:	fac40e13          	addi	t3,s0,-84
10008e4a:	100095b7          	lui	a1,0x10009
10008e4e:	94258593          	addi	a1,a1,-1726 # 10008942 <<char as core::fmt::Debug>::fmt>
10008e52:	fb040893          	addi	a7,s0,-80
10008e56:	100072b7          	lui	t0,0x10007
10008e5a:	23028293          	addi	t0,t0,560 # 10007230 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
10008e5e:	f9840313          	addi	t1,s0,-104
10008e62:	100096b7          	lui	a3,0x10009
10008e66:	4c268693          	addi	a3,a3,1218 # 100094c2 <<&T as core::fmt::Display>::fmt>
10008e6a:	fa040793          	addi	a5,s0,-96
10008e6e:	fac42823          	sw	a2,-80(s0)
10008e72:	faa42a23          	sw	a0,-76(s0)
10008e76:	1000c537          	lui	a0,0x1000c
10008e7a:	98450513          	addi	a0,a0,-1660 # 1000b984 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
10008e7e:	fd042823          	sw	a6,-48(s0)
10008e82:	fc742a23          	sw	t2,-44(s0)
10008e86:	fdc42c23          	sw	t3,-40(s0)
10008e8a:	fcb42e23          	sw	a1,-36(s0)
10008e8e:	4595                	li	a1,5
10008e90:	fc042423          	sw	zero,-56(s0)
10008e94:	ff142023          	sw	a7,-32(s0)
10008e98:	fe542223          	sw	t0,-28(s0)
10008e9c:	fe642423          	sw	t1,-24(s0)
10008ea0:	fed42623          	sw	a3,-20(s0)
10008ea4:	fef42823          	sw	a5,-16(s0)
10008ea8:	fed42a23          	sw	a3,-12(s0)
10008eac:	bd89                	j	10008cfe <core::str::slice_error_fail_rt+0x170>
10008eae:	1000c637          	lui	a2,0x1000c
10008eb2:	9dc60613          	addi	a2,a2,-1572 # 1000b9dc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
10008eb6:	8542                	mv	a0,a6
10008eb8:	85be                	mv	a1,a5
10008eba:	00000097          	auipc	ra,0x0
10008ebe:	b20080e7          	jalr	-1248(ra) # 100089da <core::slice::index::slice_index_order_fail>

10008ec2 <core::unicode::printable::check>:
10008ec2:	1141                	addi	sp,sp,-16
10008ec4:	c606                	sw	ra,12(sp)
10008ec6:	c422                	sw	s0,8(sp)
10008ec8:	0800                	addi	s0,sp,16
10008eca:	4281                	li	t0,0
10008ecc:	00855313          	srli	t1,a0,0x8
10008ed0:	0606                	slli	a2,a2,0x1
10008ed2:	00c583b3          	add	t2,a1,a2
10008ed6:	0ff57e13          	zext.b	t3,a0
10008eda:	0005ce83          	lbu	t4,0(a1)
10008ede:	0015c603          	lbu	a2,1(a1)
10008ee2:	0589                	addi	a1,a1,2
10008ee4:	00c288b3          	add	a7,t0,a2
10008ee8:	006e9f63          	bne	t4,t1,10008f06 <core::unicode::printable::check+0x44>
10008eec:	0658ed63          	bltu	a7,t0,10008f66 <core::unicode::printable::check+0xa4>
10008ef0:	09176563          	bltu	a4,a7,10008f7a <core::unicode::printable::check+0xb8>
10008ef4:	92b6                	add	t0,t0,a3
10008ef6:	ca11                	beqz	a2,10008f0a <core::unicode::printable::check+0x48>
10008ef8:	0002ce83          	lbu	t4,0(t0)
10008efc:	0285                	addi	t0,t0,1
10008efe:	167d                	addi	a2,a2,-1
10008f00:	ffce9be3          	bne	t4,t3,10008ef6 <core::unicode::printable::check+0x34>
10008f04:	a899                	j	10008f5a <core::unicode::printable::check+0x98>
10008f06:	01d36563          	bltu	t1,t4,10008f10 <core::unicode::printable::check+0x4e>
10008f0a:	82c6                	mv	t0,a7
10008f0c:	fc7597e3          	bne	a1,t2,10008eda <core::unicode::printable::check+0x18>
10008f10:	983e                	add	a6,a6,a5
10008f12:	4585                	li	a1,1
10008f14:	00078703          	lb	a4,0(a5)
10008f18:	00178693          	addi	a3,a5,1
10008f1c:	0ff77613          	zext.b	a2,a4
10008f20:	00074763          	bltz	a4,10008f2e <core::unicode::printable::check+0x6c>
10008f24:	87b6                	mv	a5,a3
10008f26:	8d11                	sub	a0,a0,a2
10008f28:	00055f63          	bgez	a0,10008f46 <core::unicode::printable::check+0x84>
10008f2c:	a00d                	j	10008f4e <core::unicode::printable::check+0x8c>
10008f2e:	07068063          	beq	a3,a6,10008f8e <core::unicode::printable::check+0xcc>
10008f32:	0017c683          	lbu	a3,1(a5)
10008f36:	0789                	addi	a5,a5,2
10008f38:	07f67613          	andi	a2,a2,127
10008f3c:	0622                	slli	a2,a2,0x8
10008f3e:	8e55                	or	a2,a2,a3
10008f40:	8d11                	sub	a0,a0,a2
10008f42:	00054663          	bltz	a0,10008f4e <core::unicode::printable::check+0x8c>
10008f46:	0015c593          	xori	a1,a1,1
10008f4a:	fd0795e3          	bne	a5,a6,10008f14 <core::unicode::printable::check+0x52>
10008f4e:	0015f513          	andi	a0,a1,1
10008f52:	40b2                	lw	ra,12(sp)
10008f54:	4422                	lw	s0,8(sp)
10008f56:	0141                	addi	sp,sp,16
10008f58:	8082                	ret
10008f5a:	00107513          	andi	a0,zero,1
10008f5e:	40b2                	lw	ra,12(sp)
10008f60:	4422                	lw	s0,8(sp)
10008f62:	0141                	addi	sp,sp,16
10008f64:	8082                	ret
10008f66:	1000c637          	lui	a2,0x1000c
10008f6a:	a2460613          	addi	a2,a2,-1500 # 1000ba24 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008f6e:	8516                	mv	a0,t0
10008f70:	85c6                	mv	a1,a7
10008f72:	00000097          	auipc	ra,0x0
10008f76:	a68080e7          	jalr	-1432(ra) # 100089da <core::slice::index::slice_index_order_fail>
10008f7a:	1000c637          	lui	a2,0x1000c
10008f7e:	a2460613          	addi	a2,a2,-1500 # 1000ba24 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008f82:	8546                	mv	a0,a7
10008f84:	85ba                	mv	a1,a4
10008f86:	00000097          	auipc	ra,0x0
10008f8a:	a44080e7          	jalr	-1468(ra) # 100089ca <core::slice::index::slice_end_index_len_fail>
10008f8e:	1000c537          	lui	a0,0x1000c
10008f92:	a1450513          	addi	a0,a0,-1516 # 1000ba14 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
10008f96:	ffffe097          	auipc	ra,0xffffe
10008f9a:	78c080e7          	jalr	1932(ra) # 10007722 <core::option::unwrap_failed>

10008f9e <core::unicode::printable::is_printable>:
10008f9e:	02000593          	li	a1,32
10008fa2:	00b57463          	bgeu	a0,a1,10008faa <core::unicode::printable::is_printable+0xc>
10008fa6:	4501                	li	a0,0
10008fa8:	8082                	ret
10008faa:	07f00593          	li	a1,127
10008fae:	00b57463          	bgeu	a0,a1,10008fb6 <core::unicode::printable::is_printable+0x18>
10008fb2:	4505                	li	a0,1
10008fb4:	8082                	ret
10008fb6:	01055593          	srli	a1,a0,0x10
10008fba:	e98d                	bnez	a1,10008fec <core::unicode::printable::is_printable+0x4e>
10008fbc:	0542                	slli	a0,a0,0x10
10008fbe:	1000c5b7          	lui	a1,0x1000c
10008fc2:	d4258593          	addi	a1,a1,-702 # 1000bd42 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
10008fc6:	1000c6b7          	lui	a3,0x1000c
10008fca:	d9268693          	addi	a3,a3,-622 # 1000bd92 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
10008fce:	1000c7b7          	lui	a5,0x1000c
10008fd2:	eb478793          	addi	a5,a5,-332 # 1000beb4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
10008fd6:	02800613          	li	a2,40
10008fda:	12200713          	li	a4,290
10008fde:	8141                	srli	a0,a0,0x10
10008fe0:	12900813          	li	a6,297
10008fe4:	00000317          	auipc	t1,0x0
10008fe8:	ede30067          	jr	-290(t1) # 10008ec2 <core::unicode::printable::check>
10008fec:	01155593          	srli	a1,a0,0x11
10008ff0:	e98d                	bnez	a1,10009022 <core::unicode::printable::is_printable+0x84>
10008ff2:	0542                	slli	a0,a0,0x10
10008ff4:	1000c5b7          	lui	a1,0x1000c
10008ff8:	a3458593          	addi	a1,a1,-1484 # 1000ba34 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
10008ffc:	1000c6b7          	lui	a3,0x1000c
10009000:	a8c68693          	addi	a3,a3,-1396 # 1000ba8c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
10009004:	1000c7b7          	lui	a5,0x1000c
10009008:	b5c78793          	addi	a5,a5,-1188 # 1000bb5c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
1000900c:	02c00613          	li	a2,44
10009010:	0d000713          	li	a4,208
10009014:	8141                	srli	a0,a0,0x10
10009016:	1e600813          	li	a6,486
1000901a:	00000317          	auipc	t1,0x0
1000901e:	ea830067          	jr	-344(t1) # 10008ec2 <core::unicode::printable::check>
10009022:	1141                	addi	sp,sp,-16
10009024:	c606                	sw	ra,12(sp)
10009026:	c422                	sw	s0,8(sp)
10009028:	c226                	sw	s1,4(sp)
1000902a:	0800                	addi	s0,sp,16
1000902c:	00200837          	lui	a6,0x200
10009030:	0002a8b7          	lui	a7,0x2a
10009034:	fffd52b7          	lui	t0,0xfffd5
10009038:	fffd3337          	lui	t1,0xfffd3
1000903c:	fffd1f37          	lui	t5,0xfffd1
10009040:	fffd03b7          	lui	t2,0xfffd0
10009044:	fffcfe37          	lui	t3,0xfffcf
10009048:	fff20eb7          	lui	t4,0xfff20
1000904c:	000e0fb7          	lui	t6,0xe0
10009050:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b68aa>
10009052:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xb49d>
10009056:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xeff948c0>
1000905a:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xeff93150>
1000905e:	010577b3          	and	a5,a0,a6
10009062:	00b7c8b3          	xor	a7,a5,a1
10009066:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xeff91410>
1000906a:	800f0713          	addi	a4,t5,-2048
1000906e:	93aa                	add	t2,t2,a0
10009070:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xeff8ecb0>
10009074:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefedff00>
10009078:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x96aba>
1000907c:	94aa                	add	s1,s1,a0
1000907e:	0879                	addi	a6,a6,30
10009080:	92aa                	add	t0,t0,a0
10009082:	97aa                	add	a5,a5,a0
10009084:	972a                	add	a4,a4,a0
10009086:	95aa                	add	a1,a1,a0
10009088:	96aa                	add	a3,a3,a0
1000908a:	00c53333          	sltu	t1,a0,a2
1000908e:	01057533          	and	a0,a0,a6
10009092:	767d                	lui	a2,0xfffff
10009094:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xeffbf65e>
10009098:	00c73633          	sltu	a2,a4,a2
1000909c:	fff52737          	lui	a4,0xfff52
100090a0:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xeff122b0>
100090a4:	00e6b6b3          	sltu	a3,a3,a4
100090a8:	0002c737          	lui	a4,0x2c
100090ac:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xc5db>
100090b0:	8d39                	xor	a0,a0,a4
100090b2:	ff22b713          	sltiu	a4,t0,-14
100090b6:	ff17b793          	sltiu	a5,a5,-15
100090ba:	8f7d                	and	a4,a4,a5
100090bc:	ffb5b593          	sltiu	a1,a1,-5
100090c0:	8df5                	and	a1,a1,a3
100090c2:	ffa4b693          	sltiu	a3,s1,-6
100090c6:	011037b3          	snez	a5,a7
100090ca:	8efd                	and	a3,a3,a5
100090cc:	8e79                	and	a2,a2,a4
100090ce:	00a03533          	snez	a0,a0
100090d2:	8d75                	and	a0,a0,a3
100090d4:	a1e3b693          	sltiu	a3,t2,-1506
100090d8:	8e75                	and	a2,a2,a3
100090da:	8d71                	and	a0,a0,a2
100090dc:	0065f5b3          	and	a1,a1,t1
100090e0:	8d6d                	and	a0,a0,a1
100090e2:	40b2                	lw	ra,12(sp)
100090e4:	4422                	lw	s0,8(sp)
100090e6:	4492                	lw	s1,4(sp)
100090e8:	0141                	addi	sp,sp,16
100090ea:	8082                	ret

100090ec <core::alloc::layout::Layout::is_size_align_valid>:
100090ec:	1141                	addi	sp,sp,-16
100090ee:	c606                	sw	ra,12(sp)
100090f0:	c422                	sw	s0,8(sp)
100090f2:	0800                	addi	s0,sp,16
100090f4:	fff58613          	addi	a2,a1,-1
100090f8:	800006b7          	lui	a3,0x80000
100090fc:	8e8d                	sub	a3,a3,a1
100090fe:	8db1                	xor	a1,a1,a2
10009100:	00b635b3          	sltu	a1,a2,a1
10009104:	00a6b533          	sltu	a0,a3,a0
10009108:	00154513          	xori	a0,a0,1
1000910c:	8d6d                	and	a0,a0,a1
1000910e:	40b2                	lw	ra,12(sp)
10009110:	4422                	lw	s0,8(sp)
10009112:	0141                	addi	sp,sp,16
10009114:	8082                	ret

10009116 <core::panicking::panic_const::panic_const_add_overflow>:
10009116:	1101                	addi	sp,sp,-32
10009118:	ce06                	sw	ra,28(sp)
1000911a:	cc22                	sw	s0,24(sp)
1000911c:	1000                	addi	s0,sp,32
1000911e:	85aa                	mv	a1,a0
10009120:	1000b537          	lui	a0,0x1000b
10009124:	69450513          	addi	a0,a0,1684 # 1000b694 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.125>
10009128:	4605                	li	a2,1
1000912a:	fe042823          	sw	zero,-16(s0)
1000912e:	4691                	li	a3,4
10009130:	fea42023          	sw	a0,-32(s0)
10009134:	fec42223          	sw	a2,-28(s0)
10009138:	fed42423          	sw	a3,-24(s0)
1000913c:	fe042623          	sw	zero,-20(s0)
10009140:	fe040513          	addi	a0,s0,-32
10009144:	ffffe097          	auipc	ra,0xffffe
10009148:	5fc080e7          	jalr	1532(ra) # 10007740 <core::panicking::panic_fmt>

1000914c <core::panicking::panic_const::panic_const_sub_overflow>:
1000914c:	1101                	addi	sp,sp,-32
1000914e:	ce06                	sw	ra,28(sp)
10009150:	cc22                	sw	s0,24(sp)
10009152:	1000                	addi	s0,sp,32
10009154:	85aa                	mv	a1,a0
10009156:	1000b537          	lui	a0,0x1000b
1000915a:	6c050513          	addi	a0,a0,1728 # 1000b6c0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.127>
1000915e:	4605                	li	a2,1
10009160:	fe042823          	sw	zero,-16(s0)
10009164:	4691                	li	a3,4
10009166:	fea42023          	sw	a0,-32(s0)
1000916a:	fec42223          	sw	a2,-28(s0)
1000916e:	fed42423          	sw	a3,-24(s0)
10009172:	fe042623          	sw	zero,-20(s0)
10009176:	fe040513          	addi	a0,s0,-32
1000917a:	ffffe097          	auipc	ra,0xffffe
1000917e:	5c6080e7          	jalr	1478(ra) # 10007740 <core::panicking::panic_fmt>

10009182 <core::panicking::panic_const::panic_const_shr_overflow>:
10009182:	1101                	addi	sp,sp,-32
10009184:	ce06                	sw	ra,28(sp)
10009186:	cc22                	sw	s0,24(sp)
10009188:	1000                	addi	s0,sp,32
1000918a:	85aa                	mv	a1,a0
1000918c:	1000b537          	lui	a0,0x1000b
10009190:	6ec50513          	addi	a0,a0,1772 # 1000b6ec <.Lanon.1b4e28b1059549e46edceb9a00cf0822.137>
10009194:	4605                	li	a2,1
10009196:	fe042823          	sw	zero,-16(s0)
1000919a:	4691                	li	a3,4
1000919c:	fea42023          	sw	a0,-32(s0)
100091a0:	fec42223          	sw	a2,-28(s0)
100091a4:	fed42423          	sw	a3,-24(s0)
100091a8:	fe042623          	sw	zero,-20(s0)
100091ac:	fe040513          	addi	a0,s0,-32
100091b0:	ffffe097          	auipc	ra,0xffffe
100091b4:	590080e7          	jalr	1424(ra) # 10007740 <core::panicking::panic_fmt>

100091b8 <core::panicking::panic_const::panic_const_shl_overflow>:
100091b8:	1101                	addi	sp,sp,-32
100091ba:	ce06                	sw	ra,28(sp)
100091bc:	cc22                	sw	s0,24(sp)
100091be:	1000                	addi	s0,sp,32
100091c0:	85aa                	mv	a1,a0
100091c2:	1000b537          	lui	a0,0x1000b
100091c6:	71850513          	addi	a0,a0,1816 # 1000b718 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.139>
100091ca:	4605                	li	a2,1
100091cc:	fe042823          	sw	zero,-16(s0)
100091d0:	4691                	li	a3,4
100091d2:	fea42023          	sw	a0,-32(s0)
100091d6:	fec42223          	sw	a2,-28(s0)
100091da:	fed42423          	sw	a3,-24(s0)
100091de:	fe042623          	sw	zero,-20(s0)
100091e2:	fe040513          	addi	a0,s0,-32
100091e6:	ffffe097          	auipc	ra,0xffffe
100091ea:	55a080e7          	jalr	1370(ra) # 10007740 <core::panicking::panic_fmt>

100091ee <core::panicking::panic_const::panic_const_div_by_zero>:
100091ee:	1101                	addi	sp,sp,-32
100091f0:	ce06                	sw	ra,28(sp)
100091f2:	cc22                	sw	s0,24(sp)
100091f4:	1000                	addi	s0,sp,32
100091f6:	85aa                	mv	a1,a0
100091f8:	1000c537          	lui	a0,0x1000c
100091fc:	04450513          	addi	a0,a0,68 # 1000c044 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
10009200:	4605                	li	a2,1
10009202:	fe042823          	sw	zero,-16(s0)
10009206:	4691                	li	a3,4
10009208:	fea42023          	sw	a0,-32(s0)
1000920c:	fec42223          	sw	a2,-28(s0)
10009210:	fed42423          	sw	a3,-24(s0)
10009214:	fe042623          	sw	zero,-20(s0)
10009218:	fe040513          	addi	a0,s0,-32
1000921c:	ffffe097          	auipc	ra,0xffffe
10009220:	524080e7          	jalr	1316(ra) # 10007740 <core::panicking::panic_fmt>

10009224 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
10009224:	7175                	addi	sp,sp,-144
10009226:	c706                	sw	ra,140(sp)
10009228:	c522                	sw	s0,136(sp)
1000922a:	0900                	addi	s0,sp,144
1000922c:	882e                	mv	a6,a1
1000922e:	4781                	li	a5,0
10009230:	4108                	lw	a0,0(a0)
10009232:	ff740593          	addi	a1,s0,-9
10009236:	4629                	li	a2,10
10009238:	a809                	j	1000924a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
1000923a:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ffc0057>
1000923e:	8111                	srli	a0,a0,0x4
10009240:	00d58023          	sb	a3,0(a1)
10009244:	0785                	addi	a5,a5,1
10009246:	15fd                	addi	a1,a1,-1
10009248:	cd09                	beqz	a0,10009262 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
1000924a:	00f57693          	andi	a3,a0,15
1000924e:	fec6f6e3          	bgeu	a3,a2,1000923a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
10009252:	03068693          	addi	a3,a3,48
10009256:	8111                	srli	a0,a0,0x4
10009258:	00d58023          	sb	a3,0(a1)
1000925c:	0785                	addi	a5,a5,1
1000925e:	15fd                	addi	a1,a1,-1
10009260:	f56d                	bnez	a0,1000924a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10009262:	f7840513          	addi	a0,s0,-136
10009266:	8d1d                	sub	a0,a0,a5
10009268:	08050713          	addi	a4,a0,128
1000926c:	1000b637          	lui	a2,0x1000b
10009270:	7f560613          	addi	a2,a2,2037 # 1000b7f5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10009274:	4585                	li	a1,1
10009276:	4689                	li	a3,2
10009278:	8542                	mv	a0,a6
1000927a:	fffff097          	auipc	ra,0xfffff
1000927e:	c98080e7          	jalr	-872(ra) # 10007f12 <core::fmt::Formatter::pad_integral>
10009282:	40ba                	lw	ra,140(sp)
10009284:	442a                	lw	s0,136(sp)
10009286:	6149                	addi	sp,sp,144
10009288:	8082                	ret

1000928a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
1000928a:	7175                	addi	sp,sp,-144
1000928c:	c706                	sw	ra,140(sp)
1000928e:	c522                	sw	s0,136(sp)
10009290:	0900                	addi	s0,sp,144
10009292:	882e                	mv	a6,a1
10009294:	4781                	li	a5,0
10009296:	4108                	lw	a0,0(a0)
10009298:	ff740593          	addi	a1,s0,-9
1000929c:	4629                	li	a2,10
1000929e:	a809                	j	100092b0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
100092a0:	03768693          	addi	a3,a3,55
100092a4:	8111                	srli	a0,a0,0x4
100092a6:	00d58023          	sb	a3,0(a1)
100092aa:	0785                	addi	a5,a5,1
100092ac:	15fd                	addi	a1,a1,-1
100092ae:	cd09                	beqz	a0,100092c8 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
100092b0:	00f57693          	andi	a3,a0,15
100092b4:	fec6f6e3          	bgeu	a3,a2,100092a0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
100092b8:	03068693          	addi	a3,a3,48
100092bc:	8111                	srli	a0,a0,0x4
100092be:	00d58023          	sb	a3,0(a1)
100092c2:	0785                	addi	a5,a5,1
100092c4:	15fd                	addi	a1,a1,-1
100092c6:	f56d                	bnez	a0,100092b0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
100092c8:	f7840513          	addi	a0,s0,-136
100092cc:	8d1d                	sub	a0,a0,a5
100092ce:	08050713          	addi	a4,a0,128
100092d2:	1000b637          	lui	a2,0x1000b
100092d6:	7f560613          	addi	a2,a2,2037 # 1000b7f5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100092da:	4585                	li	a1,1
100092dc:	4689                	li	a3,2
100092de:	8542                	mv	a0,a6
100092e0:	fffff097          	auipc	ra,0xfffff
100092e4:	c32080e7          	jalr	-974(ra) # 10007f12 <core::fmt::Formatter::pad_integral>
100092e8:	40ba                	lw	ra,140(sp)
100092ea:	442a                	lw	s0,136(sp)
100092ec:	6149                	addi	sp,sp,144
100092ee:	8082                	ret

100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
100092f0:	1141                	addi	sp,sp,-16
100092f2:	c606                	sw	ra,12(sp)
100092f4:	c422                	sw	s0,8(sp)
100092f6:	0800                	addi	s0,sp,16
100092f8:	4108                	lw	a0,0(a0)
100092fa:	862e                	mv	a2,a1
100092fc:	4585                	li	a1,1
100092fe:	40b2                	lw	ra,12(sp)
10009300:	4422                	lw	s0,8(sp)
10009302:	0141                	addi	sp,sp,16
10009304:	00000317          	auipc	t1,0x0
10009308:	03630067          	jr	54(t1) # 1000933a <core::fmt::num::imp::<impl u32>::_fmt>

1000930c <core::fmt::num::imp::<impl core::fmt::Display for i32>::fmt>:
1000930c:	1141                	addi	sp,sp,-16
1000930e:	c606                	sw	ra,12(sp)
10009310:	c422                	sw	s0,8(sp)
10009312:	0800                	addi	s0,sp,16
10009314:	4108                	lw	a0,0(a0)
10009316:	41f55613          	srai	a2,a0,0x1f
1000931a:	fff54693          	not	a3,a0
1000931e:	8d31                	xor	a0,a0,a2
10009320:	8d11                	sub	a0,a0,a2
10009322:	01f6d613          	srli	a2,a3,0x1f
10009326:	86ae                	mv	a3,a1
10009328:	85b2                	mv	a1,a2
1000932a:	8636                	mv	a2,a3
1000932c:	40b2                	lw	ra,12(sp)
1000932e:	4422                	lw	s0,8(sp)
10009330:	0141                	addi	sp,sp,16
10009332:	00000317          	auipc	t1,0x0
10009336:	00830067          	jr	8(t1) # 1000933a <core::fmt::num::imp::<impl u32>::_fmt>

1000933a <core::fmt::num::imp::<impl u32>::_fmt>:
1000933a:	7139                	addi	sp,sp,-64
1000933c:	de06                	sw	ra,60(sp)
1000933e:	dc22                	sw	s0,56(sp)
10009340:	da26                	sw	s1,52(sp)
10009342:	d84a                	sw	s2,48(sp)
10009344:	d64e                	sw	s3,44(sp)
10009346:	d452                	sw	s4,40(sp)
10009348:	d256                	sw	s5,36(sp)
1000934a:	d05a                	sw	s6,32(sp)
1000934c:	ce5e                	sw	s7,28(sp)
1000934e:	cc62                	sw	s8,24(sp)
10009350:	ca66                	sw	s9,20(sp)
10009352:	0080                	addi	s0,sp,64
10009354:	8832                	mv	a6,a2
10009356:	3e800613          	li	a2,1000
1000935a:	1000beb7          	lui	t4,0x1000b
1000935e:	7f7e8e93          	addi	t4,t4,2039 # 1000b7f7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10009362:	0ac56763          	bltu	a0,a2,10009410 <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
10009366:	4781                	li	a5,0
10009368:	fd040893          	addi	a7,s0,-48
1000936c:	fd340293          	addi	t0,s0,-45
10009370:	fd240313          	addi	t1,s0,-46
10009374:	fd140393          	addi	t2,s0,-47
10009378:	d1b71637          	lui	a2,0xd1b71
1000937c:	6689                	lui	a3,0x2
1000937e:	6705                	lui	a4,0x1
10009380:	06400e13          	li	t3,100
10009384:	009894b7          	lui	s1,0x989
10009388:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1b31759>
1000938c:	71068f93          	addi	t6,a3,1808 # 2710 <.Ldebug_abbrev0+0x7>
10009390:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x8d>
10009394:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x93ff49>
10009398:	8baa                	mv	s7,a0
1000939a:	8cde                	mv	s9,s7
1000939c:	03ebb6b3          	mulhu	a3,s7,t5
100093a0:	00f88a33          	add	s4,a7,a5
100093a4:	00f38ab3          	add	s5,t2,a5
100093a8:	00f30b33          	add	s6,t1,a5
100093ac:	00f28c33          	add	s8,t0,a5
100093b0:	00d6db93          	srli	s7,a3,0xd
100093b4:	03fb86b3          	mul	a3,s7,t6
100093b8:	40dc84b3          	sub	s1,s9,a3
100093bc:	01049693          	slli	a3,s1,0x10
100093c0:	82c9                	srli	a3,a3,0x12
100093c2:	032686b3          	mul	a3,a3,s2
100093c6:	0106d613          	srli	a2,a3,0x10
100093ca:	82c5                	srli	a3,a3,0x11
100093cc:	03c686b3          	mul	a3,a3,t3
100093d0:	7fe67613          	andi	a2,a2,2046
100093d4:	8c95                	sub	s1,s1,a3
100093d6:	9676                	add	a2,a2,t4
100093d8:	04c6                	slli	s1,s1,0x11
100093da:	80c1                	srli	s1,s1,0x10
100093dc:	94f6                	add	s1,s1,t4
100093de:	00064683          	lbu	a3,0(a2)
100093e2:	00164603          	lbu	a2,1(a2)
100093e6:	0004c703          	lbu	a4,0(s1)
100093ea:	0014c483          	lbu	s1,1(s1)
100093ee:	00da0023          	sb	a3,0(s4)
100093f2:	00ca8023          	sb	a2,0(s5)
100093f6:	00eb0023          	sb	a4,0(s6)
100093fa:	009c0023          	sb	s1,0(s8)
100093fe:	17f1                	addi	a5,a5,-4
10009400:	f999ede3          	bltu	s3,s9,1000939a <core::fmt::num::imp::<impl u32>::_fmt+0x60>
10009404:	00a78693          	addi	a3,a5,10
10009408:	4625                	li	a2,9
1000940a:	01766863          	bltu	a2,s7,1000941a <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
1000940e:	a0b9                	j	1000945c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
10009410:	46a9                	li	a3,10
10009412:	8baa                	mv	s7,a0
10009414:	4625                	li	a2,9
10009416:	04a67363          	bgeu	a2,a0,1000945c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
1000941a:	010b9613          	slli	a2,s7,0x10
1000941e:	6705                	lui	a4,0x1
10009420:	06400893          	li	a7,100
10009424:	fca40293          	addi	t0,s0,-54
10009428:	8249                	srli	a2,a2,0x12
1000942a:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x8d>
1000942e:	00d284b3          	add	s1,t0,a3
10009432:	02e60633          	mul	a2,a2,a4
10009436:	8245                	srli	a2,a2,0x11
10009438:	03160733          	mul	a4,a2,a7
1000943c:	40eb8733          	sub	a4,s7,a4
10009440:	0746                	slli	a4,a4,0x11
10009442:	8341                	srli	a4,a4,0x10
10009444:	9776                	add	a4,a4,t4
10009446:	00074783          	lbu	a5,0(a4)
1000944a:	00174703          	lbu	a4,1(a4)
1000944e:	16f9                	addi	a3,a3,-2
10009450:	92b6                	add	t0,t0,a3
10009452:	00f28023          	sb	a5,0(t0)
10009456:	fee48fa3          	sb	a4,-1(s1)
1000945a:	8bb2                	mv	s7,a2
1000945c:	c119                	beqz	a0,10009462 <core::fmt::num::imp::<impl u32>::_fmt+0x128>
1000945e:	000b8e63          	beqz	s7,1000947a <core::fmt::num::imp::<impl u32>::_fmt+0x140>
10009462:	0b86                	slli	s7,s7,0x1
10009464:	01ebf513          	andi	a0,s7,30
10009468:	9576                	add	a0,a0,t4
1000946a:	00154503          	lbu	a0,1(a0)
1000946e:	16fd                	addi	a3,a3,-1
10009470:	fca40613          	addi	a2,s0,-54
10009474:	9636                	add	a2,a2,a3
10009476:	00a60023          	sb	a0,0(a2)
1000947a:	47a9                	li	a5,10
1000947c:	fca40713          	addi	a4,s0,-54
10009480:	8f95                	sub	a5,a5,a3
10009482:	9736                	add	a4,a4,a3
10009484:	4605                	li	a2,1
10009486:	8542                	mv	a0,a6
10009488:	4681                	li	a3,0
1000948a:	fffff097          	auipc	ra,0xfffff
1000948e:	a88080e7          	jalr	-1400(ra) # 10007f12 <core::fmt::Formatter::pad_integral>
10009492:	50f2                	lw	ra,60(sp)
10009494:	5462                	lw	s0,56(sp)
10009496:	54d2                	lw	s1,52(sp)
10009498:	5942                	lw	s2,48(sp)
1000949a:	59b2                	lw	s3,44(sp)
1000949c:	5a22                	lw	s4,40(sp)
1000949e:	5a92                	lw	s5,36(sp)
100094a0:	5b02                	lw	s6,32(sp)
100094a2:	4bf2                	lw	s7,28(sp)
100094a4:	4c62                	lw	s8,24(sp)
100094a6:	4cd2                	lw	s9,20(sp)
100094a8:	6121                	addi	sp,sp,64
100094aa:	8082                	ret

100094ac <<&T as core::fmt::Debug>::fmt>:
100094ac:	1141                	addi	sp,sp,-16
100094ae:	c606                	sw	ra,12(sp)
100094b0:	c422                	sw	s0,8(sp)
100094b2:	0800                	addi	s0,sp,16
100094b4:	4150                	lw	a2,4(a0)
100094b6:	4108                	lw	a0,0(a0)
100094b8:	465c                	lw	a5,12(a2)
100094ba:	40b2                	lw	ra,12(sp)
100094bc:	4422                	lw	s0,8(sp)
100094be:	0141                	addi	sp,sp,16
100094c0:	8782                	jr	a5

100094c2 <<&T as core::fmt::Display>::fmt>:
100094c2:	1141                	addi	sp,sp,-16
100094c4:	c606                	sw	ra,12(sp)
100094c6:	c422                	sw	s0,8(sp)
100094c8:	0800                	addi	s0,sp,16
100094ca:	4114                	lw	a3,0(a0)
100094cc:	4150                	lw	a2,4(a0)
100094ce:	852e                	mv	a0,a1
100094d0:	85b6                	mv	a1,a3
100094d2:	40b2                	lw	ra,12(sp)
100094d4:	4422                	lw	s0,8(sp)
100094d6:	0141                	addi	sp,sp,16
100094d8:	fffff317          	auipc	t1,0xfffff
100094dc:	cba30067          	jr	-838(t1) # 10008192 <core::fmt::Formatter::pad>

100094e0 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
100094e0:	7139                	addi	sp,sp,-64
100094e2:	de06                	sw	ra,60(sp)
100094e4:	dc22                	sw	s0,56(sp)
100094e6:	0080                	addi	s0,sp,64
100094e8:	fca42423          	sw	a0,-56(s0)
100094ec:	fcb42623          	sw	a1,-52(s0)
100094f0:	fc840513          	addi	a0,s0,-56
100094f4:	100095b7          	lui	a1,0x10009
100094f8:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100094fc:	fcc40693          	addi	a3,s0,-52
10009500:	1000c737          	lui	a4,0x1000c
10009504:	07070713          	addi	a4,a4,112 # 1000c070 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
10009508:	4789                	li	a5,2
1000950a:	fe042023          	sw	zero,-32(s0)
1000950e:	fea42423          	sw	a0,-24(s0)
10009512:	feb42623          	sw	a1,-20(s0)
10009516:	fed42823          	sw	a3,-16(s0)
1000951a:	feb42a23          	sw	a1,-12(s0)
1000951e:	fe840513          	addi	a0,s0,-24
10009522:	fce42823          	sw	a4,-48(s0)
10009526:	fcf42a23          	sw	a5,-44(s0)
1000952a:	fca42c23          	sw	a0,-40(s0)
1000952e:	fcf42e23          	sw	a5,-36(s0)
10009532:	fd040513          	addi	a0,s0,-48
10009536:	85b2                	mv	a1,a2
10009538:	ffffe097          	auipc	ra,0xffffe
1000953c:	208080e7          	jalr	520(ra) # 10007740 <core::panicking::panic_fmt>

10009540 <core::slice::index::slice_index_order_fail::do_panic::runtime>:
10009540:	7139                	addi	sp,sp,-64
10009542:	de06                	sw	ra,60(sp)
10009544:	dc22                	sw	s0,56(sp)
10009546:	0080                	addi	s0,sp,64
10009548:	fca42423          	sw	a0,-56(s0)
1000954c:	fcb42623          	sw	a1,-52(s0)
10009550:	fc840513          	addi	a0,s0,-56
10009554:	100095b7          	lui	a1,0x10009
10009558:	2f058593          	addi	a1,a1,752 # 100092f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000955c:	fcc40693          	addi	a3,s0,-52
10009560:	1000c737          	lui	a4,0x1000c
10009564:	0a470713          	addi	a4,a4,164 # 1000c0a4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
10009568:	4789                	li	a5,2
1000956a:	fe042023          	sw	zero,-32(s0)
1000956e:	fea42423          	sw	a0,-24(s0)
10009572:	feb42623          	sw	a1,-20(s0)
10009576:	fed42823          	sw	a3,-16(s0)
1000957a:	feb42a23          	sw	a1,-12(s0)
1000957e:	fe840513          	addi	a0,s0,-24
10009582:	fce42823          	sw	a4,-48(s0)
10009586:	fcf42a23          	sw	a5,-44(s0)
1000958a:	fca42c23          	sw	a0,-40(s0)
1000958e:	fcf42e23          	sw	a5,-36(s0)
10009592:	fd040513          	addi	a0,s0,-48
10009596:	85b2                	mv	a1,a2
10009598:	ffffe097          	auipc	ra,0xffffe
1000959c:	1a8080e7          	jalr	424(ra) # 10007740 <core::panicking::panic_fmt>

100095a0 <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
100095a0:	1141                	addi	sp,sp,-16
100095a2:	c606                	sw	ra,12(sp)
100095a4:	c422                	sw	s0,8(sp)
100095a6:	0800                	addi	s0,sp,16
100095a8:	6649                	lui	a2,0x12
100095aa:	1000c5b7          	lui	a1,0x1000c
100095ae:	0b458593          	addi	a1,a1,180 # 1000c0b4 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
100095b2:	82f60613          	addi	a2,a2,-2001 # 1182f <.Ldebug_info0+0xf4e>
100095b6:	00c53633          	sltu	a2,a0,a2
100095ba:	167d                	addi	a2,a2,-1
100095bc:	8a45                	andi	a2,a2,17
100095be:	00261693          	slli	a3,a2,0x2
100095c2:	96ae                	add	a3,a3,a1
100095c4:	5294                	lw	a3,32(a3)
100095c6:	00b51713          	slli	a4,a0,0xb
100095ca:	06ae                	slli	a3,a3,0xb
100095cc:	00d736b3          	sltu	a3,a4,a3
100095d0:	0016c693          	xori	a3,a3,1
100095d4:	068e                	slli	a3,a3,0x3
100095d6:	8e55                	or	a2,a2,a3
100095d8:	00261693          	slli	a3,a2,0x2
100095dc:	96ae                	add	a3,a3,a1
100095de:	4a94                	lw	a3,16(a3)
100095e0:	06ae                	slli	a3,a3,0xb
100095e2:	00d736b3          	sltu	a3,a4,a3
100095e6:	0016c693          	xori	a3,a3,1
100095ea:	068a                	slli	a3,a3,0x2
100095ec:	8e55                	or	a2,a2,a3
100095ee:	00261693          	slli	a3,a2,0x2
100095f2:	96ae                	add	a3,a3,a1
100095f4:	4694                	lw	a3,8(a3)
100095f6:	06ae                	slli	a3,a3,0xb
100095f8:	00d736b3          	sltu	a3,a4,a3
100095fc:	0016c693          	xori	a3,a3,1
10009600:	0686                	slli	a3,a3,0x1
10009602:	8e55                	or	a2,a2,a3
10009604:	00261693          	slli	a3,a2,0x2
10009608:	96ae                	add	a3,a3,a1
1000960a:	42d4                	lw	a3,4(a3)
1000960c:	06ae                	slli	a3,a3,0xb
1000960e:	00d736b3          	sltu	a3,a4,a3
10009612:	0016c693          	xori	a3,a3,1
10009616:	9636                	add	a2,a2,a3
10009618:	00261693          	slli	a3,a2,0x2
1000961c:	96ae                	add	a3,a3,a1
1000961e:	42d4                	lw	a3,4(a3)
10009620:	06ae                	slli	a3,a3,0xb
10009622:	00d736b3          	sltu	a3,a4,a3
10009626:	0016c693          	xori	a3,a3,1
1000962a:	9636                	add	a2,a2,a3
1000962c:	00261693          	slli	a3,a2,0x2
10009630:	96ae                	add	a3,a3,a1
10009632:	4294                	lw	a3,0(a3)
10009634:	06ae                	slli	a3,a3,0xb
10009636:	00e6c7b3          	xor	a5,a3,a4
1000963a:	00e6b6b3          	sltu	a3,a3,a4
1000963e:	0017b713          	seqz	a4,a5
10009642:	9636                	add	a2,a2,a3
10009644:	00c706b3          	add	a3,a4,a2
10009648:	02100613          	li	a2,33
1000964c:	08d66b63          	bltu	a2,a3,100096e2 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
10009650:	00269713          	slli	a4,a3,0x2
10009654:	972e                	add	a4,a4,a1
10009656:	430c                	lw	a1,0(a4)
10009658:	0155d793          	srli	a5,a1,0x15
1000965c:	00c69563          	bne	a3,a2,10009666 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
10009660:	2ef00613          	li	a2,751
10009664:	a021                	j	1000966c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
10009666:	4350                	lw	a2,4(a4)
10009668:	8255                	srli	a2,a2,0x15
1000966a:	cab9                	beqz	a3,100096c0 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
1000966c:	ffc72683          	lw	a3,-4(a4)
10009670:	06ae                	slli	a3,a3,0xb
10009672:	00b6d593          	srli	a1,a3,0xb
10009676:	fff7c693          	not	a3,a5
1000967a:	96b2                	add	a3,a3,a2
1000967c:	ce85                	beqz	a3,100096b4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
1000967e:	2ef00713          	li	a4,751
10009682:	86be                	mv	a3,a5
10009684:	00f76463          	bltu	a4,a5,1000968c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
10009688:	2ef00693          	li	a3,751
1000968c:	4701                	li	a4,0
1000968e:	8d0d                	sub	a0,a0,a1
10009690:	167d                	addi	a2,a2,-1
10009692:	1000c837          	lui	a6,0x1000c
10009696:	13c80813          	addi	a6,a6,316 # 1000c13c <core::unicode::unicode_data::grapheme_extend::OFFSETS>
1000969a:	02f68963          	beq	a3,a5,100096cc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
1000969e:	00f805b3          	add	a1,a6,a5
100096a2:	0005c583          	lbu	a1,0(a1)
100096a6:	972e                	add	a4,a4,a1
100096a8:	00e56663          	bltu	a0,a4,100096b4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100096ac:	0785                	addi	a5,a5,1
100096ae:	fef616e3          	bne	a2,a5,1000969a <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
100096b2:	87b2                	mv	a5,a2
100096b4:	0017f513          	andi	a0,a5,1
100096b8:	40b2                	lw	ra,12(sp)
100096ba:	4422                	lw	s0,8(sp)
100096bc:	0141                	addi	sp,sp,16
100096be:	8082                	ret
100096c0:	4581                	li	a1,0
100096c2:	fff7c693          	not	a3,a5
100096c6:	96b2                	add	a3,a3,a2
100096c8:	fadd                	bnez	a3,1000967e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
100096ca:	b7ed                	j	100096b4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100096cc:	1000c637          	lui	a2,0x1000c
100096d0:	01860613          	addi	a2,a2,24 # 1000c018 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
100096d4:	2ef00593          	li	a1,751
100096d8:	8536                	mv	a0,a3
100096da:	ffffe097          	auipc	ra,0xffffe
100096de:	1a4080e7          	jalr	420(ra) # 1000787e <core::panicking::panic_bounds_check>
100096e2:	1000c637          	lui	a2,0x1000c
100096e6:	00860613          	addi	a2,a2,8 # 1000c008 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
100096ea:	02200593          	li	a1,34
100096ee:	8536                	mv	a0,a3
100096f0:	ffffe097          	auipc	ra,0xffffe
100096f4:	18e080e7          	jalr	398(ra) # 1000787e <core::panicking::panic_bounds_check>

100096f8 <__clzsi2>:
100096f8:	1141                	addi	sp,sp,-16
100096fa:	c606                	sw	ra,12(sp)
100096fc:	c422                	sw	s0,8(sp)
100096fe:	0800                	addi	s0,sp,16
10009700:	01055793          	srli	a5,a0,0x10
10009704:	00f035b3          	snez	a1,a5
10009708:	0592                	slli	a1,a1,0x4
1000970a:	00b555b3          	srl	a1,a0,a1
1000970e:	1005b513          	sltiu	a0,a1,256
10009712:	00154613          	xori	a2,a0,1
10009716:	157d                	addi	a0,a0,-1
10009718:	9961                	andi	a0,a0,-8
1000971a:	060e                	slli	a2,a2,0x3
1000971c:	00c5d633          	srl	a2,a1,a2
10009720:	01063593          	sltiu	a1,a2,16
10009724:	0015c693          	xori	a3,a1,1
10009728:	15fd                	addi	a1,a1,-1
1000972a:	99f1                	andi	a1,a1,-4
1000972c:	068a                	slli	a3,a3,0x2
1000972e:	00d656b3          	srl	a3,a2,a3
10009732:	0046b613          	sltiu	a2,a3,4
10009736:	00164713          	xori	a4,a2,1
1000973a:	167d                	addi	a2,a2,-1
1000973c:	9a79                	andi	a2,a2,-2
1000973e:	0706                	slli	a4,a4,0x1
10009740:	00e6d733          	srl	a4,a3,a4
10009744:	00273693          	sltiu	a3,a4,2
10009748:	0016c693          	xori	a3,a3,1
1000974c:	00d75733          	srl	a4,a4,a3
10009750:	e781                	bnez	a5,10009758 <__clzsi2+0x60>
10009752:	02000793          	li	a5,32
10009756:	a011                	j	1000975a <__clzsi2+0x62>
10009758:	47c1                	li	a5,16
1000975a:	953e                	add	a0,a0,a5
1000975c:	952e                	add	a0,a0,a1
1000975e:	9532                	add	a0,a0,a2
10009760:	8d15                	sub	a0,a0,a3
10009762:	8d19                	sub	a0,a0,a4
10009764:	40b2                	lw	ra,12(sp)
10009766:	4422                	lw	s0,8(sp)
10009768:	0141                	addi	sp,sp,16
1000976a:	8082                	ret

1000976c <memcpy>:
1000976c:	1141                	addi	sp,sp,-16
1000976e:	c606                	sw	ra,12(sp)
10009770:	c422                	sw	s0,8(sp)
10009772:	0800                	addi	s0,sp,16
10009774:	46c1                	li	a3,16
10009776:	06d66163          	bltu	a2,a3,100097d8 <memcpy+0x6c>
1000977a:	40a006b3          	neg	a3,a0
1000977e:	0036f813          	andi	a6,a3,3
10009782:	01050333          	add	t1,a0,a6
10009786:	00657d63          	bgeu	a0,t1,100097a0 <memcpy+0x34>
1000978a:	87c2                	mv	a5,a6
1000978c:	86aa                	mv	a3,a0
1000978e:	872e                	mv	a4,a1
10009790:	00074883          	lbu	a7,0(a4)
10009794:	17fd                	addi	a5,a5,-1
10009796:	01168023          	sb	a7,0(a3)
1000979a:	0685                	addi	a3,a3,1
1000979c:	0705                	addi	a4,a4,1
1000979e:	fbed                	bnez	a5,10009790 <memcpy+0x24>
100097a0:	95c2                	add	a1,a1,a6
100097a2:	410603b3          	sub	t2,a2,a6
100097a6:	ffc3f793          	andi	a5,t2,-4
100097aa:	0035f713          	andi	a4,a1,3
100097ae:	00f306b3          	add	a3,t1,a5
100097b2:	e721                	bnez	a4,100097fa <memcpy+0x8e>
100097b4:	00d37a63          	bgeu	t1,a3,100097c8 <memcpy+0x5c>
100097b8:	872e                	mv	a4,a1
100097ba:	4310                	lw	a2,0(a4)
100097bc:	00c32023          	sw	a2,0(t1)
100097c0:	0311                	addi	t1,t1,4
100097c2:	0711                	addi	a4,a4,4
100097c4:	fed36be3          	bltu	t1,a3,100097ba <memcpy+0x4e>
100097c8:	95be                	add	a1,a1,a5
100097ca:	0033f613          	andi	a2,t2,3
100097ce:	00c68733          	add	a4,a3,a2
100097d2:	00e6e863          	bltu	a3,a4,100097e2 <memcpy+0x76>
100097d6:	a831                	j	100097f2 <memcpy+0x86>
100097d8:	86aa                	mv	a3,a0
100097da:	00c50733          	add	a4,a0,a2
100097de:	00e57a63          	bgeu	a0,a4,100097f2 <memcpy+0x86>
100097e2:	0005c703          	lbu	a4,0(a1)
100097e6:	167d                	addi	a2,a2,-1
100097e8:	00e68023          	sb	a4,0(a3)
100097ec:	0685                	addi	a3,a3,1
100097ee:	0585                	addi	a1,a1,1
100097f0:	fa6d                	bnez	a2,100097e2 <memcpy+0x76>
100097f2:	40b2                	lw	ra,12(sp)
100097f4:	4422                	lw	s0,8(sp)
100097f6:	0141                	addi	sp,sp,16
100097f8:	8082                	ret
100097fa:	fcd377e3          	bgeu	t1,a3,100097c8 <memcpy+0x5c>
100097fe:	00359613          	slli	a2,a1,0x3
10009802:	ffc5f293          	andi	t0,a1,-4
10009806:	01867813          	andi	a6,a2,24
1000980a:	0002a703          	lw	a4,0(t0)
1000980e:	40c00633          	neg	a2,a2
10009812:	01867893          	andi	a7,a2,24
10009816:	0291                	addi	t0,t0,4
10009818:	0002a603          	lw	a2,0(t0)
1000981c:	01075e33          	srl	t3,a4,a6
10009820:	01161733          	sll	a4,a2,a7
10009824:	01c76733          	or	a4,a4,t3
10009828:	00e32023          	sw	a4,0(t1)
1000982c:	0311                	addi	t1,t1,4
1000982e:	0291                	addi	t0,t0,4
10009830:	8732                	mv	a4,a2
10009832:	fed363e3          	bltu	t1,a3,10009818 <memcpy+0xac>
10009836:	bf49                	j	100097c8 <memcpy+0x5c>

10009838 <memset>:
10009838:	1141                	addi	sp,sp,-16
1000983a:	c606                	sw	ra,12(sp)
1000983c:	c422                	sw	s0,8(sp)
1000983e:	0800                	addi	s0,sp,16
10009840:	46c1                	li	a3,16
10009842:	06d66263          	bltu	a2,a3,100098a6 <memset+0x6e>
10009846:	40a006b3          	neg	a3,a0
1000984a:	0036f813          	andi	a6,a3,3
1000984e:	01050733          	add	a4,a0,a6
10009852:	00e57963          	bgeu	a0,a4,10009864 <memset+0x2c>
10009856:	87c2                	mv	a5,a6
10009858:	86aa                	mv	a3,a0
1000985a:	00b68023          	sb	a1,0(a3)
1000985e:	17fd                	addi	a5,a5,-1
10009860:	0685                	addi	a3,a3,1
10009862:	ffe5                	bnez	a5,1000985a <memset+0x22>
10009864:	41060633          	sub	a2,a2,a6
10009868:	ffc67693          	andi	a3,a2,-4
1000986c:	96ba                	add	a3,a3,a4
1000986e:	00d77e63          	bgeu	a4,a3,1000988a <memset+0x52>
10009872:	0ff5f813          	zext.b	a6,a1
10009876:	010107b7          	lui	a5,0x1010
1000987a:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc69cb>
1000987e:	02f807b3          	mul	a5,a6,a5
10009882:	c31c                	sw	a5,0(a4)
10009884:	0711                	addi	a4,a4,4
10009886:	fed76ee3          	bltu	a4,a3,10009882 <memset+0x4a>
1000988a:	8a0d                	andi	a2,a2,3
1000988c:	00c68733          	add	a4,a3,a2
10009890:	00e6f763          	bgeu	a3,a4,1000989e <memset+0x66>
10009894:	00b68023          	sb	a1,0(a3)
10009898:	167d                	addi	a2,a2,-1
1000989a:	0685                	addi	a3,a3,1
1000989c:	fe65                	bnez	a2,10009894 <memset+0x5c>
1000989e:	40b2                	lw	ra,12(sp)
100098a0:	4422                	lw	s0,8(sp)
100098a2:	0141                	addi	sp,sp,16
100098a4:	8082                	ret
100098a6:	86aa                	mv	a3,a0
100098a8:	00c50733          	add	a4,a0,a2
100098ac:	fee564e3          	bltu	a0,a4,10009894 <memset+0x5c>
100098b0:	b7fd                	j	1000989e <memset+0x66>
	...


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
10000018:	41628293          	addi	t0,t0,1046 # 1000142a <_pre_init_trap>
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
10000094:	f9018193          	addi	gp,gp,-112 # 1000d020 <__global_pointer$>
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
100000fc:	72828293          	addi	t0,t0,1832 # 1000c820 <pullNextTime>

10000100 <.Lpcrel_hi4>:
10000100:	0000c517          	auipc	a0,0xc
10000104:	7c050513          	addi	a0,a0,1984 # 1000c8c0 <shift_test::checkpoint::ERROR>

10000108 <.Lpcrel_hi5>:
10000108:	0000c317          	auipc	t1,0xc
1000010c:	71830313          	addi	t1,t1,1816 # 1000c820 <pullNextTime>
10000110:	04a2f263          	bgeu	t0,a0,10000154 <_mp_hook+0xc>
10000114:	00032383          	lw	t2,0(t1)
10000118:	00430313          	addi	t1,t1,4
1000011c:	0072a023          	sw	t2,0(t0)
10000120:	00428293          	addi	t0,t0,4
10000124:	fea2e8e3          	bltu	t0,a0,10000114 <.Lpcrel_hi5+0xc>
10000128:	00001097          	auipc	ra,0x1
1000012c:	2ea080e7          	jalr	746(ra) # 10001412 <_setup_interrupts>
10000130:	00012503          	lw	a0,0(sp)
10000134:	00412583          	lw	a1,4(sp)
10000138:	00812603          	lw	a2,8(sp)
1000013c:	01010113          	addi	sp,sp,16
10000140:	5690006f          	j	10000ea8 <main>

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
10000174:	2b60106f          	j	1000142a <_pre_init_trap>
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
10000220:	07a080e7          	jalr	122(ra) # 10005296 <riscv::register::mcause::read>
10000224:	d02a                	sw	a0,32(sp)
10000226:	5502                	lw	a0,32(sp)
10000228:	cc2a                	sw	a0,24(sp)
1000022a:	0828                	addi	a0,sp,24
1000022c:	00005097          	auipc	ra,0x5
10000230:	100080e7          	jalr	256(ra) # 1000532c <riscv::register::mcause::Mcause::cause>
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
10000246:	f30080e7          	jalr	-208(ra) # 10005172 <_dispatch_core_interrupt>
1000024a:	a809                	j	1000025c <_start_trap_rust+0x48>
1000024c:	4532                	lw	a0,12(sp)
        #[cfg(feature = "v-trap")]
        xcause::Trap::Interrupt(_) => DefaultHandler(),
        xcause::Trap::Exception(code) => _dispatch_exception(&*trap_frame, code),
1000024e:	45d2                	lw	a1,20(sp)
10000250:	d42e                	sw	a1,40(sp)
10000252:	00005097          	auipc	ra,0x5
10000256:	ff8080e7          	jalr	-8(ra) # 1000524a <_dispatch_exception>
1000025a:	a009                	j	1000025c <_start_trap_rust+0x48>
    }
}
1000025c:	50b2                	lw	ra,44(sp)
1000025e:	6145                	addi	sp,sp,48
10000260:	8082                	ret

10000262 <abort>:
10000262:	0000006f          	j	10000262 <abort>

10000266 <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>:
    #[stable(feature = "rust1", since = "1.0.0")]
    impl<A: Tuple, F: ?Sized> FnMut<A> for &mut F
    where
        F: FnMut<A>,
    {
        extern "rust-call" fn call_mut(&mut self, args: A) -> F::Output {
10000266:	1141                	addi	sp,sp,-16
10000268:	c606                	sw	ra,12(sp)
1000026a:	c42e                	sw	a1,8(sp)
            (*self).call_mut(args)
1000026c:	418c                	lw	a1,0(a1)
1000026e:	00000097          	auipc	ra,0x0
10000272:	00e080e7          	jalr	14(ra) # 1000027c <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
        }
10000276:	40b2                	lw	ra,12(sp)
10000278:	0141                	addi	sp,sp,16
1000027a:	8082                	ret

1000027c <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>:
        let mut ind = MultiVar::new(0);

        while *ind < 15 {
            // println!(&format!("i: {}", *ind));

            let Ok(res) = checkpoint(2, || match fib_dupl(*ind) {
1000027c:	7179                	addi	sp,sp,-48
1000027e:	d606                	sw	ra,44(sp)
10000280:	c62a                	sw	a0,12(sp)
10000282:	d22e                	sw	a1,36(sp)
10000284:	4188                	lw	a0,0(a1)
10000286:	00002097          	auipc	ra,0x2
1000028a:	cec080e7          	jalr	-788(ra) # 10001f72 <<shift_test::vars::repeat_modification::MultiVar<T> as core::ops::deref::Deref>::deref>
1000028e:	4108                	lw	a0,0(a0)
10000290:	00001097          	auipc	ra,0x1
10000294:	2fe080e7          	jalr	766(ra) # 1000158e <shift_test::benchmarks::prot::fib::cfc::fib_dupl>
10000298:	c82a                	sw	a0,16(sp)
1000029a:	ca2e                	sw	a1,20(sp)
1000029c:	4542                	lw	a0,16(sp)
1000029e:	e909                	bnez	a0,100002b0 <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}+0x34>
100002a0:	a009                	j	100002a2 <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}+0x26>
100002a2:	45b2                	lw	a1,12(sp)
                Ok(f) => Ok(f),
100002a4:	4552                	lw	a0,20(sp)
100002a6:	d42a                	sw	a0,40(sp)
100002a8:	c1c8                	sw	a0,4(a1)
100002aa:	4515                	li	a0,5
100002ac:	c188                	sw	a0,0(a1)
100002ae:	a819                	j	100002c4 <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}+0x48>
100002b0:	45b2                	lw	a1,12(sp)
100002b2:	4511                	li	a0,4
                Err(_) => Err(checkpoint::Error::Retry),
100002b4:	cc2a                	sw	a0,24(sp)
100002b6:	5502                	lw	a0,32(sp)
100002b8:	c588                	sw	a0,8(a1)
100002ba:	4572                	lw	a0,28(sp)
100002bc:	c1c8                	sw	a0,4(a1)
100002be:	4562                	lw	a0,24(sp)
100002c0:	c188                	sw	a0,0(a1)
100002c2:	a009                	j	100002c4 <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}+0x48>
            }) else {
100002c4:	50b2                	lw	ra,44(sp)
100002c6:	6145                	addi	sp,sp,48
100002c8:	8082                	ret

100002ca <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>:
                exit_with_message("message");
            };

            sum.edit(|s| *s += res);
100002ca:	1141                	addi	sp,sp,-16
100002cc:	c42a                	sw	a0,8(sp)
100002ce:	c62e                	sw	a1,12(sp)
100002d0:	4108                	lw	a0,0(a0)
100002d2:	4110                	lw	a2,0(a0)
100002d4:	4188                	lw	a0,0(a1)
100002d6:	9532                	add	a0,a0,a2
100002d8:	c188                	sw	a0,0(a1)
100002da:	0141                	addi	sp,sp,16
100002dc:	8082                	ret

100002de <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>:
            ind.edit(|i| *i += 1);
100002de:	1141                	addi	sp,sp,-16
100002e0:	c42a                	sw	a0,8(sp)
100002e2:	c62e                	sw	a1,12(sp)
100002e4:	4188                	lw	a0,0(a1)
100002e6:	0505                	addi	a0,a0,1
100002e8:	c188                	sw	a0,0(a1)
100002ea:	0141                	addi	sp,sp,16
100002ec:	8082                	ret

100002ee <alloc::string::String::as_str>:
    #[inline]
    #[must_use]
    #[stable(feature = "string_as_str", since = "1.7.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "string_as_str")]
    #[rustc_const_unstable(feature = "const_vec_string_slice", issue = "129041")]
    pub const fn as_str(&self) -> &str {
100002ee:	7179                	addi	sp,sp,-48
100002f0:	d606                	sw	ra,44(sp)
100002f2:	ca2a                	sw	a0,20(sp)
        // SAFETY: String contents are stipulated to be valid UTF-8, invalid contents are an error
        // at construction.
        unsafe { str::from_utf8_unchecked(self.vec.as_slice()) }
100002f4:	cc2a                	sw	a0,24(sp)
        self.non_null::<T>().as_ptr()
    }

    #[inline]
    const fn non_null<T>(&self) -> NonNull<T> {
        self.ptr.cast().as_non_null_ptr()
100002f6:	414c                	lw	a1,4(a0)
100002f8:	c62e                	sw	a1,12(sp)
    #[rustc_as_ptr]
    #[inline]
    pub const fn as_ptr(&self) -> *const T {
        // We shadow the slice method of the same name to avoid going through
        // `deref`, which creates an intermediate reference.
        self.buf.ptr()
100002fa:	ce2e                	sw	a1,28(sp)
        unsafe { slice::from_raw_parts(self.as_ptr(), self.len) }
100002fc:	4508                	lw	a0,8(a0)
100002fe:	c82a                	sw	a0,16(sp)
10000300:	d02a                	sw	a0,32(sp)
                        "\n\nThis indicates a bug in the program. \
                        This Undefined Behavior check is optional, and cannot be relied on for safety."));
                }
            }

            if ::core::ub_checks::$kind() {
10000302:	a009                	j	10000304 <alloc::string::String::as_str+0x16>
10000304:	46c2                	lw	a3,16(sp)
10000306:	4532                	lw	a0,12(sp)
10000308:	4605                	li	a2,1
                precondition_check($($arg,)*);
1000030a:	85b2                	mv	a1,a2
1000030c:	00002097          	auipc	ra,0x2
10000310:	9ba080e7          	jalr	-1606(ra) # 10001cc6 <core::slice::raw::from_raw_parts::precondition_check>
            if ::core::ub_checks::$kind() {
10000314:	a009                	j	10000316 <alloc::string::String::as_str+0x28>
10000316:	45c2                	lw	a1,16(sp)
10000318:	4532                	lw	a0,12(sp)
#[inline]
pub const fn from_raw_parts<T: ?Sized>(
    data_pointer: *const impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *const T {
    aggregate_raw_ptr(data_pointer, metadata)
1000031a:	d22a                	sw	a0,36(sp)
1000031c:	d42e                	sw	a1,40(sp)
    }
1000031e:	50b2                	lw	ra,44(sp)
10000320:	6145                	addi	sp,sp,48
10000322:	8082                	ret

10000324 <<alloc::string::String as core::ops::deref::Deref>::deref>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ops::Deref for String {
    type Target = str;

    #[inline]
    fn deref(&self) -> &str {
10000324:	1141                	addi	sp,sp,-16
10000326:	c606                	sw	ra,12(sp)
10000328:	c42a                	sw	a0,8(sp)
        self.as_str()
1000032a:	00000097          	auipc	ra,0x0
1000032e:	fc4080e7          	jalr	-60(ra) # 100002ee <alloc::string::String::as_str>
    }
10000332:	40b2                	lw	ra,12(sp)
10000334:	0141                	addi	sp,sp,16
10000336:	8082                	ret

10000338 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ToOwned for str {
    type Owned = String;

    #[inline]
    fn to_owned(&self) -> String {
10000338:	7179                	addi	sp,sp,-48
1000033a:	d606                	sw	ra,44(sp)
1000033c:	c42a                	sw	a0,8(sp)
1000033e:	cc2e                	sw	a1,24(sp)
10000340:	ce32                	sw	a2,28(sp)
    #[must_use]
    #[inline(always)]
    #[allow(unused_attributes)]
    pub const fn as_bytes(&self) -> &[u8] {
        // SAFETY: const sound because we transmute two types with the same layout
        unsafe { mem::transmute(self) }
10000342:	d22e                	sw	a1,36(sp)
10000344:	d432                	sw	a2,40(sp)
10000346:	0068                	addi	a0,sp,12

    #[cfg(not(no_global_oom_handling))]
    #[allow(missing_docs)]
    #[inline]
    pub fn to_vec<T: ConvertVec, A: Allocator>(s: &[T], alloc: A) -> Vec<T, A> {
        T::to_vec(s, alloc)
10000348:	00006097          	auipc	ra,0x6
1000034c:	01a080e7          	jalr	26(ra) # 10006362 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10000350:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10000352:	4552                	lw	a0,20(sp)
10000354:	c588                	sw	a0,8(a1)
10000356:	4542                	lw	a0,16(sp)
10000358:	c1c8                	sw	a0,4(a1)
1000035a:	4532                	lw	a0,12(sp)
1000035c:	c188                	sw	a0,0(a1)
        unsafe { String::from_utf8_unchecked(self.as_bytes().to_owned()) }
    }
1000035e:	50b2                	lw	ra,44(sp)
10000360:	6145                	addi	sp,sp,48
10000362:	8082                	ret

10000364 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000364:	1141                	addi	sp,sp,-16
10000366:	c62a                	sw	a0,12(sp)
        // SAFETY: the caller must guarantee that `ptr` is non-null.
        unsafe {
            assert_unsafe_precondition!(
                check_language_ub,
                "NonNull::new_unchecked requires that the pointer is non-null",
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10000368:	ed01                	bnez	a0,10000380 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
1000036a:	a009                	j	1000036c <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000036c:	10009537          	lui	a0,0x10009
10000370:	6b450513          	addi	a0,a0,1716 # 100096b4 <.Lanon.96f795b1096739e0d4e58d971976fb11.0>
10000374:	0d200593          	li	a1,210
10000378:	00007097          	auipc	ra,0x7
1000037c:	e10080e7          	jalr	-496(ra) # 10007188 <core::panicking::panic_nounwind>
            }
10000380:	0141                	addi	sp,sp,16
10000382:	8082                	ret

10000384 <core::alloc::global::GlobalAlloc::alloc_zeroed>:
    /// allocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn alloc_zeroed(&self, layout: Layout) -> *mut u8 {
10000384:	7179                	addi	sp,sp,-48
10000386:	d606                	sw	ra,44(sp)
10000388:	c82e                	sw	a1,16(sp)
1000038a:	ca32                	sw	a2,20(sp)
1000038c:	cc2a                	sw	a0,24(sp)
1000038e:	4581                	li	a1,0
#[rustc_allowed_through_unstable_modules = "import this function via `std::mem` instead"]
#[rustc_const_stable(feature = "const_ptr_write", since = "1.83.0")]
#[inline(always)]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
#[rustc_diagnostic_item = "ptr_write_bytes"]
pub const unsafe fn write_bytes<T>(dst: *mut T, val: u8, count: usize) {
10000390:	00b10fa3          	sb	a1,31(sp)
10000394:	080c                	addi	a1,sp,16
        let size = layout.size();
10000396:	d02e                	sw	a1,32(sp)
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use]
    #[inline]
    pub const fn size(&self) -> usize {
        self.size
10000398:	45d2                	lw	a1,20(sp)
1000039a:	c42e                	sw	a1,8(sp)
1000039c:	d22e                	sw	a1,36(sp)
        // SAFETY: the safety contract for `alloc` must be upheld by the caller.
        let ptr = unsafe { self.alloc(layout) };
1000039e:	45c2                	lw	a1,16(sp)
100003a0:	4652                	lw	a2,20(sp)
100003a2:	00006097          	auipc	ra,0x6
100003a6:	1a4080e7          	jalr	420(ra) # 10006546 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100003aa:	85aa                	mv	a1,a0
100003ac:	c62e                	sw	a1,12(sp)
100003ae:	d42a                	sw	a0,40(sp)
        if !ptr.is_null() {
100003b0:	e119                	bnez	a0,100003b6 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
100003b2:	a009                	j	100003b4 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
100003b4:	a011                	j	100003b8 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
            if ::core::ub_checks::$kind() {
100003b6:	a029                	j	100003c0 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
100003b8:	4532                	lw	a0,12(sp)
            // SAFETY: as allocation succeeded, the region from `ptr`
            // of size `size` is guaranteed to be valid for writes.
            unsafe { ptr::write_bytes(ptr, 0, size) };
        }
        ptr
    }
100003ba:	50b2                	lw	ra,44(sp)
100003bc:	6145                	addi	sp,sp,48
100003be:	8082                	ret
100003c0:	4532                	lw	a0,12(sp)
100003c2:	45a2                	lw	a1,8(sp)
            check_language_ub,
            "ptr::write_bytes requires that the destination pointer is aligned and non-null",
            (
                addr: *const () = dst as *const (),
                align: usize = align_of::<T>(),
                zero_size: bool = T::IS_ZST || count == 0,
100003c4:	0015b613          	seqz	a2,a1
100003c8:	4585                	li	a1,1
                precondition_check($($arg,)*);
100003ca:	00001097          	auipc	ra,0x1
100003ce:	d16080e7          	jalr	-746(ra) # 100010e0 <core::intrinsics::write_bytes::precondition_check>
            if ::core::ub_checks::$kind() {
100003d2:	a009                	j	100003d4 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
100003d4:	4622                	lw	a2,8(sp)
100003d6:	4532                	lw	a0,12(sp)
100003d8:	4581                	li	a1,0
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
        );
        write_bytes(dst, val, count)
100003da:	00009097          	auipc	ra,0x9
100003de:	e94080e7          	jalr	-364(ra) # 1000926e <memset>
        if !ptr.is_null() {
100003e2:	bfd9                	j	100003b8 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

100003e4 <core::alloc::global::GlobalAlloc::realloc>:
    /// reallocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
100003e4:	711d                	addi	sp,sp,-96
100003e6:	ce86                	sw	ra,92(sp)
100003e8:	c23a                	sw	a4,4(sp)
100003ea:	c42e                	sw	a1,8(sp)
100003ec:	c62a                	sw	a0,12(sp)
100003ee:	ca32                	sw	a2,20(sp)
100003f0:	cc36                	sw	a3,24(sp)
100003f2:	d62a                	sw	a0,44(sp)
100003f4:	d82e                	sw	a1,48(sp)
100003f6:	da3a                	sw	a4,52(sp)
100003f8:	0848                	addi	a0,sp,20
        // SAFETY: the caller must ensure that the `new_size` does not overflow.
        // `layout.align()` comes from a `Layout` and is thus guaranteed to be valid.
        let new_layout = unsafe { Layout::from_size_align_unchecked(new_size, layout.align()) };
100003fa:	dc2a                	sw	a0,56(sp)
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use = "this returns the minimum alignment, \
                  without modifying the layout"]
    #[inline]
    pub const fn align(&self) -> usize {
        self.align.as_usize()
100003fc:	4552                	lw	a0,20(sp)

    /// Returns the alignment as a [`usize`].
    #[unstable(feature = "ptr_alignment_type", issue = "102070")]
    #[inline]
    pub const fn as_usize(self) -> usize {
        self.0 as usize
100003fe:	d42a                	sw	a0,40(sp)
10000400:	5522                	lw	a0,40(sp)
10000402:	c82a                	sw	a0,16(sp)
10000404:	de2a                	sw	a0,60(sp)
10000406:	a009                	j	10000408 <core::alloc::global::GlobalAlloc::realloc+0x24>
10000408:	45c2                	lw	a1,16(sp)
1000040a:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
1000040c:	00002097          	auipc	ra,0x2
10000410:	aa2080e7          	jalr	-1374(ra) # 10001eae <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000414:	a009                	j	10000416 <core::alloc::global::GlobalAlloc::realloc+0x32>
10000416:	4612                	lw	a2,4(sp)
10000418:	45c2                	lw	a1,16(sp)
1000041a:	4532                	lw	a0,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
1000041c:	c0ae                	sw	a1,64(sp)
1000041e:	c2b2                	sw	a2,68(sp)
        // SAFETY: the caller must ensure that `new_layout` is greater than zero.
        let new_ptr = unsafe { self.alloc(new_layout) };
10000420:	00006097          	auipc	ra,0x6
10000424:	126080e7          	jalr	294(ra) # 10006546 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000428:	85aa                	mv	a1,a0
1000042a:	c02e                	sw	a1,0(sp)
1000042c:	c4aa                	sw	a0,72(sp)
        if !new_ptr.is_null() {
1000042e:	e119                	bnez	a0,10000434 <core::alloc::global::GlobalAlloc::realloc+0x50>
10000430:	a009                	j	10000432 <core::alloc::global::GlobalAlloc::realloc+0x4e>
10000432:	a00d                	j	10000454 <core::alloc::global::GlobalAlloc::realloc+0x70>
10000434:	4512                	lw	a0,4(sp)
10000436:	45a2                	lw	a1,8(sp)
            // SAFETY: the previously allocated block cannot overlap the newly allocated block.
            // The safety contract for `dealloc` must be upheld by the caller.
            unsafe {
                ptr::copy_nonoverlapping(ptr, new_ptr, cmp::min(layout.size(), new_size));
10000438:	c6ae                	sw	a1,76(sp)
1000043a:	084c                	addi	a1,sp,20
1000043c:	c8ae                	sw	a1,80(sp)
        self.size
1000043e:	45e2                	lw	a1,24(sp)
10000440:	d02e                	sw	a1,32(sp)
10000442:	d22a                	sw	a0,36(sp)
10000444:	104c                	addi	a1,sp,36
    #[rustc_diagnostic_item = "cmp_ord_min"]
    fn min(self, other: Self) -> Self
    where
        Self: Sized,
    {
        if other < self { other } else { self }
10000446:	caae                	sw	a1,84(sp)
10000448:	100c                	addi	a1,sp,32
1000044a:	ccae                	sw	a1,88(sp)
                #[inline]
                fn partial_cmp(&self, other: &$t) -> Option<Ordering> {
                    Some(crate::intrinsics::three_way_compare(*self, *other))
                }
                #[inline(always)]
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
1000044c:	5582                	lw	a1,32(sp)
        if other < self { other } else { self }
1000044e:	00b56a63          	bltu	a0,a1,10000462 <core::alloc::global::GlobalAlloc::realloc+0x7e>
10000452:	a029                	j	1000045c <core::alloc::global::GlobalAlloc::realloc+0x78>
10000454:	4502                	lw	a0,0(sp)
                self.dealloc(ptr, layout);
            }
        }
        new_ptr
    }
10000456:	40f6                	lw	ra,92(sp)
10000458:	6125                	addi	sp,sp,96
1000045a:	8082                	ret
1000045c:	5502                	lw	a0,32(sp)
1000045e:	ce2a                	sw	a0,28(sp)
    }
10000460:	a021                	j	10000468 <core::alloc::global::GlobalAlloc::realloc+0x84>
10000462:	4512                	lw	a0,4(sp)
        if other < self { other } else { self }
10000464:	ce2a                	sw	a0,28(sp)
    }
10000466:	a009                	j	10000468 <core::alloc::global::GlobalAlloc::realloc+0x84>
            if ::core::ub_checks::$kind() {
10000468:	a009                	j	1000046a <core::alloc::global::GlobalAlloc::realloc+0x86>
1000046a:	4582                	lw	a1,0(sp)
1000046c:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
1000046e:	4772                	lw	a4,28(sp)
10000470:	4685                	li	a3,1
10000472:	8636                	mv	a2,a3
10000474:	00001097          	auipc	ra,0x1
10000478:	d48080e7          	jalr	-696(ra) # 100011bc <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
1000047c:	a009                	j	1000047e <core::alloc::global::GlobalAlloc::realloc+0x9a>
1000047e:	45a2                	lw	a1,8(sp)
10000480:	4502                	lw	a0,0(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10000482:	4672                	lw	a2,28(sp)
10000484:	00009097          	auipc	ra,0x9
10000488:	d1e080e7          	jalr	-738(ra) # 100091a2 <memcpy>
1000048c:	45a2                	lw	a1,8(sp)
1000048e:	4532                	lw	a0,12(sp)
                self.dealloc(ptr, layout);
10000490:	4652                	lw	a2,20(sp)
10000492:	46e2                	lw	a3,24(sp)
10000494:	00006097          	auipc	ra,0x6
10000498:	0d6080e7          	jalr	214(ra) # 1000656a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
1000049c:	bf65                	j	10000454 <core::alloc::global::GlobalAlloc::realloc+0x70>

1000049e <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>:
        extern "rust-call" fn call_mut(&mut self, args: A) -> F::Output {
1000049e:	1141                	addi	sp,sp,-16
100004a0:	c606                	sw	ra,12(sp)
100004a2:	c42e                	sw	a1,8(sp)
            (*self).call_mut(args)
100004a4:	418c                	lw	a1,0(a1)
100004a6:	00000097          	auipc	ra,0x0
100004aa:	4b6080e7          	jalr	1206(ra) # 1000095c <shift_test::benchmarks::freertos::benchmarks::{{closure}}::{{closure}}>
        }
100004ae:	40b2                	lw	ra,12(sp)
100004b0:	0141                	addi	sp,sp,16
100004b2:	8082                	ret

100004b4 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>:
        checkpoint::cfc::checkpoint,
        utils::exit::{exit, exit_with_message},
    };

    // checkpoint(2, || {
    Task::new().name("Protected tests").start(|_| {
100004b4:	7141                	addi	sp,sp,-496
100004b6:	1e112623          	sw	ra,492(sp)
100004ba:	cb2a                	sw	a0,148(sp)
100004bc:	10009537          	lui	a0,0x10009
100004c0:	78650513          	addi	a0,a0,1926 # 10009786 <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0>
100004c4:	d22a                	sw	a0,36(sp)
100004c6:	1ca12a23          	sw	a0,468(sp)
100004ca:	45d5                	li	a1,21
100004cc:	1cb12c23          	sw	a1,472(sp)
100004d0:	1ea12223          	sw	a0,484(sp)
100004d4:	1eb12423          	sw	a1,488(sp)
}

#[inline(always)]
pub fn _println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
100004d8:	00001097          	auipc	ra,0x1
100004dc:	a22080e7          	jalr	-1502(ra) # 10000efa <core::str::<impl str>::len>
100004e0:	85aa                	mv	a1,a0
100004e2:	5512                	lw	a0,36(sp)
100004e4:	00002097          	auipc	ra,0x2
100004e8:	e5c080e7          	jalr	-420(ra) # 10002340 <puts>
100004ec:	10009537          	lui	a0,0x10009
100004f0:	7e350513          	addi	a0,a0,2019 # 100097e3 <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.13>
100004f4:	1ca12e23          	sw	a0,476(sp)
100004f8:	4585                	li	a1,1
100004fa:	d42e                	sw	a1,40(sp)
100004fc:	1eb12023          	sw	a1,480(sp)
        puts("\n".as_ptr(), 1);
10000500:	00002097          	auipc	ra,0x2
10000504:	e40080e7          	jalr	-448(ra) # 10002340 <puts>
        println!("== Protected tests ==");

        #[cfg(feature = "fib")]
        {
            let start = utils::time::cycles();
10000508:	00001097          	auipc	ra,0x1
1000050c:	ff4080e7          	jalr	-12(ra) # 100014fc <shift_test::utils::time::cycles>
10000510:	862a                	mv	a2,a0
10000512:	5522                	lw	a0,40(sp)
10000514:	d632                	sw	a2,44(sp)
10000516:	862e                	mv	a2,a1
10000518:	55b2                	lw	a1,44(sp)
1000051a:	86b2                	mv	a3,a2
1000051c:	d836                	sw	a3,48(sp)
1000051e:	86ae                	mv	a3,a1
10000520:	da36                	sw	a3,52(sp)
10000522:	cf32                	sw	a2,156(sp)
10000524:	cd2e                	sw	a1,152(sp)
10000526:	16a12c23          	sw	a0,376(sp)
1000052a:	4501                	li	a0,0
1000052c:	dc2a                	sw	a0,56(sp)
    pub fn checkpoint<F, T>(max_retries: u32, mut func: F) -> Result<T, Error>
    where
        F: FnMut() -> Result<T, Error>,
    {
        // Saving checkpoint on stack/heap allows for nesting of checkpoints
        let last_checkpoint = unsafe {
1000052e:	16a10ba3          	sb	a0,375(sp)
            freertos_rs_enter_critical();
10000532:	00005097          	auipc	ra,0x5
10000536:	be2080e7          	jalr	-1054(ra) # 10005114 <freertos_rs_enter_critical>

            CHECKPOINT.clone()
1000053a:	1000d5b7          	lui	a1,0x1000d
1000053e:	82c58593          	addi	a1,a1,-2004 # 1000c82c <CHECKPOINT>
10000542:	1128                	addi	a0,sp,168
10000544:	00001097          	auipc	ra,0x1
10000548:	b50080e7          	jalr	-1200(ra) # 10001094 <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>
1000054c:	5562                	lw	a0,56(sp)
        };
        let mut retries = 0;
1000054e:	12a12823          	sw	a0,304(sp)

        let result = loop {
10000552:	a009                	j	10000554 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0xa0>
            // println!(&format!("ret: {}", retries));

            if retries == max_retries + 1 {
10000554:	13012503          	lw	a0,304(sp)
10000558:	4589                	li	a1,2
1000055a:	1ab50863          	beq	a0,a1,1000070a <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x256>
1000055e:	a009                	j	10000560 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0xac>
10000560:	0a710513          	addi	a0,sp,167
10000564:	16a12e23          	sw	a0,380(sp)
10000568:	4501                	li	a0,0
            ERROR = None;
1000056a:	18a12023          	sw	a0,384(sp)
1000056e:	18012503          	lw	a0,384(sp)
10000572:	18412603          	lw	a2,388(sp)
10000576:	1000d5b7          	lui	a1,0x1000d
1000057a:	8ca5a023          	sw	a0,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
1000057e:	8c058513          	addi	a0,a1,-1856
10000582:	c150                	sw	a2,4(a0)
            asm!(
10000584:	1000d2b7          	lui	t0,0x1000d
10000588:	82c28293          	addi	t0,t0,-2004 # 1000c82c <CHECKPOINT>
1000058c:	0012a223          	sw	ra,4(t0)
10000590:	0022a423          	sw	sp,8(t0)
10000594:	0032a623          	sw	gp,12(t0)
10000598:	0042a823          	sw	tp,16(t0)
1000059c:	0052aa23          	sw	t0,20(t0)
100005a0:	0062ac23          	sw	t1,24(t0)
100005a4:	0072ae23          	sw	t2,28(t0)
100005a8:	0282a023          	sw	s0,32(t0)
100005ac:	0292a223          	sw	s1,36(t0)
100005b0:	02a2a423          	sw	a0,40(t0)
100005b4:	02b2a623          	sw	a1,44(t0)
100005b8:	02c2a823          	sw	a2,48(t0)
100005bc:	02d2aa23          	sw	a3,52(t0)
100005c0:	02e2ac23          	sw	a4,56(t0)
100005c4:	02f2ae23          	sw	a5,60(t0)
100005c8:	0502a023          	sw	a6,64(t0)
100005cc:	0512a223          	sw	a7,68(t0)
100005d0:	0522a423          	sw	s2,72(t0)
100005d4:	0532a623          	sw	s3,76(t0)
100005d8:	0542a823          	sw	s4,80(t0)
100005dc:	0552aa23          	sw	s5,84(t0)
100005e0:	0562ac23          	sw	s6,88(t0)
100005e4:	0572ae23          	sw	s7,92(t0)
100005e8:	0782a023          	sw	s8,96(t0)
100005ec:	0792a223          	sw	s9,100(t0)
100005f0:	07a2a423          	sw	s10,104(t0)
100005f4:	07b2a623          	sw	s11,108(t0)
100005f8:	07c2a823          	sw	t3,112(t0)
100005fc:	07d2aa23          	sw	t4,116(t0)
10000600:	07e2ac23          	sw	t5,120(t0)
10000604:	07f2ae23          	sw	t6,124(t0)
10000608:	00001097          	auipc	ra,0x1
1000060c:	a5e080e7          	jalr	-1442(ra) # 10001066 <set_checkpoint>
10000610:	1000d2b7          	lui	t0,0x1000d
10000614:	82c28293          	addi	t0,t0,-2004 # 1000c82c <CHECKPOINT>
10000618:	0042a083          	lw	ra,4(t0)
1000061c:	0082a103          	lw	sp,8(t0)
10000620:	00c2a183          	lw	gp,12(t0)
10000624:	0102a203          	lw	tp,16(t0)
10000628:	0142a283          	lw	t0,20(t0)
1000062c:	0182a303          	lw	t1,24(t0)
10000630:	01c2a383          	lw	t2,28(t0)
10000634:	0202a403          	lw	s0,32(t0)
10000638:	0242a483          	lw	s1,36(t0)
1000063c:	0282a503          	lw	a0,40(t0)
10000640:	02c2a583          	lw	a1,44(t0)
10000644:	0302a603          	lw	a2,48(t0)
10000648:	0342a683          	lw	a3,52(t0)
1000064c:	0382a703          	lw	a4,56(t0)
10000650:	03c2a783          	lw	a5,60(t0)
10000654:	0402a803          	lw	a6,64(t0)
10000658:	0442a883          	lw	a7,68(t0)
1000065c:	0482a903          	lw	s2,72(t0)
10000660:	04c2a983          	lw	s3,76(t0)
10000664:	0502aa03          	lw	s4,80(t0)
10000668:	0542aa83          	lw	s5,84(t0)
1000066c:	0582ab03          	lw	s6,88(t0)
10000670:	05c2ab83          	lw	s7,92(t0)
10000674:	0602ac03          	lw	s8,96(t0)
10000678:	0642ac83          	lw	s9,100(t0)
1000067c:	0682ad03          	lw	s10,104(t0)
10000680:	06c2ad83          	lw	s11,108(t0)
10000684:	0702ae03          	lw	t3,112(t0)
10000688:	0742ae83          	lw	t4,116(t0)
1000068c:	0782af03          	lw	t5,120(t0)
10000690:	07c2af83          	lw	t6,124(t0)
        if let Some(msg) = unsafe { ERROR } {
10000694:	8c05a583          	lw	a1,-1856(a1)
10000698:	4148                	lw	a0,4(a0)
1000069a:	18b12423          	sw	a1,392(sp)
1000069e:	18a12623          	sw	a0,396(sp)
100006a2:	18812503          	lw	a0,392(sp)
100006a6:	cd15                	beqz	a0,100006e2 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x22e>
100006a8:	a009                	j	100006aa <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x1f6>
100006aa:	18812583          	lw	a1,392(sp)
100006ae:	18c12503          	lw	a0,396(sp)
100006b2:	18b12e23          	sw	a1,412(sp)
100006b6:	1aa12023          	sw	a0,416(sp)
            Err(Error::Message(msg))
100006ba:	18b12a23          	sw	a1,404(sp)
100006be:	18a12c23          	sw	a0,408(sp)
100006c2:	4501                	li	a0,0
100006c4:	18a12823          	sw	a0,400(sp)
100006c8:	19812503          	lw	a0,408(sp)
100006cc:	14a12e23          	sw	a0,348(sp)
100006d0:	19412503          	lw	a0,404(sp)
100006d4:	14a12c23          	sw	a0,344(sp)
100006d8:	19012503          	lw	a0,400(sp)
100006dc:	14a12a23          	sw	a0,340(sp)
        if let Some(msg) = unsafe { ERROR } {
100006e0:	a821                	j	100006f8 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x244>
                freertos_rs_exit_critical();
100006e2:	00005097          	auipc	ra,0x5
100006e6:	a5c080e7          	jalr	-1444(ra) # 1000513e <freertos_rs_exit_critical>
100006ea:	0ac8                	addi	a0,sp,340
100006ec:	1aec                	addi	a1,sp,380
            func()
100006ee:	00000097          	auipc	ra,0x0
100006f2:	db0080e7          	jalr	-592(ra) # 1000049e <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>
100006f6:	a009                	j	100006f8 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x244>
100006f8:	4505                	li	a0,1
                    freertos_rs_exit_critical();
                }
                return Err(Error::MaxRetriesReached(retries - 1));
            }

            match wrapper(&mut func) {
100006fa:	16a10ba3          	sb	a0,375(sp)
100006fe:	15412503          	lw	a0,340(sp)
10000702:	4595                	li	a1,5
10000704:	06b50263          	beq	a0,a1,10000768 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x2b4>
10000708:	a0e1                	j	100007d0 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x31c>
1000070a:	4501                	li	a0,0
                    ERROR = None;
1000070c:	14a12023          	sw	a0,320(sp)
10000710:	14012603          	lw	a2,320(sp)
10000714:	14412503          	lw	a0,324(sp)
10000718:	1000d5b7          	lui	a1,0x1000d
1000071c:	8cc5a023          	sw	a2,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
10000720:	8c058593          	addi	a1,a1,-1856
10000724:	c1c8                	sw	a0,4(a1)
                    CHECKPOINT = last_checkpoint;
10000726:	1000d537          	lui	a0,0x1000d
1000072a:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000072e:	112c                	addi	a1,sp,168
10000730:	08800613          	li	a2,136
10000734:	00009097          	auipc	ra,0x9
10000738:	a6e080e7          	jalr	-1426(ra) # 100091a2 <memcpy>
                    freertos_rs_exit_critical();
1000073c:	00005097          	auipc	ra,0x5
10000740:	a02080e7          	jalr	-1534(ra) # 1000513e <freertos_rs_exit_critical>
                return Err(Error::MaxRetriesReached(retries - 1));
10000744:	13012503          	lw	a0,304(sp)
10000748:	157d                	addi	a0,a0,-1
1000074a:	14a12623          	sw	a0,332(sp)
1000074e:	4505                	li	a0,1
10000750:	14a12423          	sw	a0,328(sp)
10000754:	15012503          	lw	a0,336(sp)
10000758:	c2aa                	sw	a0,68(sp)
1000075a:	14c12503          	lw	a0,332(sp)
1000075e:	c0aa                	sw	a0,64(sp)
10000760:	14812503          	lw	a0,328(sp)
10000764:	de2a                	sw	a0,60(sp)
10000766:	a855                	j	1000081a <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x366>
10000768:	4501                	li	a0,0
1000076a:	d02a                	sw	a0,32(sp)
                // If Ok is returned we are not in critical region anymore
                Ok(res) => break Ok(res),
1000076c:	16a10ba3          	sb	a0,375(sp)
10000770:	4595                	li	a1,5
10000772:	12b12a23          	sw	a1,308(sp)

                    return Err(Error::Abort);
                }

                _ => retries += 1,
            };
10000776:	16a10ba3          	sb	a0,375(sp)
        };

        unsafe {
            freertos_rs_enter_critical();
1000077a:	00005097          	auipc	ra,0x5
1000077e:	99a080e7          	jalr	-1638(ra) # 10005114 <freertos_rs_enter_critical>
10000782:	5502                	lw	a0,32(sp)

            ERROR = None;
10000784:	16a12623          	sw	a0,364(sp)
10000788:	16c12603          	lw	a2,364(sp)
1000078c:	17012503          	lw	a0,368(sp)
10000790:	1000d5b7          	lui	a1,0x1000d
10000794:	8cc5a023          	sw	a2,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
10000798:	8c058593          	addi	a1,a1,-1856
1000079c:	c1c8                	sw	a0,4(a1)
            CHECKPOINT = last_checkpoint;
1000079e:	1000d537          	lui	a0,0x1000d
100007a2:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
100007a6:	112c                	addi	a1,sp,168
100007a8:	08800613          	li	a2,136
100007ac:	00009097          	auipc	ra,0x9
100007b0:	9f6080e7          	jalr	-1546(ra) # 100091a2 <memcpy>

            freertos_rs_exit_critical();
100007b4:	00005097          	auipc	ra,0x5
100007b8:	98a080e7          	jalr	-1654(ra) # 1000513e <freertos_rs_exit_critical>
        }

        result
100007bc:	13c12503          	lw	a0,316(sp)
100007c0:	c2aa                	sw	a0,68(sp)
100007c2:	13812503          	lw	a0,312(sp)
100007c6:	c0aa                	sw	a0,64(sp)
100007c8:	13412503          	lw	a0,308(sp)
100007cc:	de2a                	sw	a0,60(sp)
    }
100007ce:	a08d                	j	10000830 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x37c>
            match wrapper(&mut func) {
100007d0:	15412503          	lw	a0,340(sp)
100007d4:	458d                	li	a1,3
100007d6:	02b51763          	bne	a0,a1,10000804 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x350>
100007da:	a009                	j	100007dc <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x328>
                    unsafe { freertos_rs_exit_critical() }
100007dc:	00005097          	auipc	ra,0x5
100007e0:	962080e7          	jalr	-1694(ra) # 1000513e <freertos_rs_exit_critical>
100007e4:	450d                	li	a0,3
                    return Err(Error::Abort);
100007e6:	16a12023          	sw	a0,352(sp)
100007ea:	16812503          	lw	a0,360(sp)
100007ee:	c2aa                	sw	a0,68(sp)
100007f0:	16412503          	lw	a0,356(sp)
100007f4:	c0aa                	sw	a0,64(sp)
100007f6:	16012503          	lw	a0,352(sp)
100007fa:	de2a                	sw	a0,60(sp)
100007fc:	4501                	li	a0,0
            };
100007fe:	16a10ba3          	sb	a0,375(sp)
10000802:	a821                	j	1000081a <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x366>
                _ => retries += 1,
10000804:	13012503          	lw	a0,304(sp)
10000808:	0505                	addi	a0,a0,1
1000080a:	12a12823          	sw	a0,304(sp)
            };
1000080e:	15412503          	lw	a0,340(sp)
10000812:	4595                	li	a1,5
10000814:	00b50463          	beq	a0,a1,1000081c <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x368>
10000818:	a039                	j	10000826 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x372>
    }
1000081a:	a819                	j	10000830 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x37c>
            };
1000081c:	17714503          	lbu	a0,375(sp)
10000820:	8905                	andi	a0,a0,1
10000822:	e511                	bnez	a0,1000082e <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x37a>
10000824:	a009                	j	10000826 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x372>
10000826:	4501                	li	a0,0
10000828:	16a10ba3          	sb	a0,375(sp)
        let result = loop {
1000082c:	b325                	j	10000554 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0xa0>
            };
1000082e:	bfe5                	j	10000826 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x372>
10000830:	1868                	addi	a0,sp,60

            if checkpoint(1, || {
10000832:	00000097          	auipc	ra,0x0
10000836:	728080e7          	jalr	1832(ra) # 10000f5a <core::result::Result<T,E>::is_err>
1000083a:	10051863          	bnez	a0,1000094a <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x496>
1000083e:	a009                	j	10000840 <shift_test::benchmarks::freertos::benchmarks::{{closure}}+0x38c>
            .is_err()
            {
                exit_with_message("Fib test failed to execute.")
            }

            let diff = utils::time::cycles() - start;
10000840:	00001097          	auipc	ra,0x1
10000844:	cbc080e7          	jalr	-836(ra) # 100014fc <shift_test::utils::time::cycles>
10000848:	5742                	lw	a4,48(sp)
1000084a:	5652                	lw	a2,52(sp)
1000084c:	c22a                	sw	a0,4(sp)
1000084e:	852e                	mv	a0,a1
10000850:	4592                	lw	a1,4(sp)
10000852:	00c5b6b3          	sltu	a3,a1,a2
10000856:	8d19                	sub	a0,a0,a4
10000858:	8d15                	sub	a0,a0,a3
1000085a:	8d91                	sub	a1,a1,a2
1000085c:	c4ae                	sw	a1,72(sp)
1000085e:	c6aa                	sw	a0,76(sp)
10000860:	0128                	addi	a0,sp,136
10000862:	00ac                	addi	a1,sp,72
            println!(&format!("Cycles: {}", diff));
10000864:	00000097          	auipc	ra,0x0
10000868:	2a8080e7          	jalr	680(ra) # 10000b0c <core::fmt::rt::Argument::new_display>
1000086c:	453a                	lw	a0,140(sp)
1000086e:	c32a                	sw	a0,132(sp)
10000870:	452a                	lw	a0,136(sp)
10000872:	c12a                	sw	a0,128(sp)
10000874:	100095b7          	lui	a1,0x10009
10000878:	7b458593          	addi	a1,a1,1972 # 100097b4 <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.2>
1000087c:	10a8                	addi	a0,sp,104
1000087e:	c42a                	sw	a0,8(sp)
10000880:	0110                	addi	a2,sp,128
10000882:	00006097          	auipc	ra,0x6
10000886:	9ac080e7          	jalr	-1620(ra) # 1000622e <core::fmt::Arguments::new_v1>
1000088a:	45a2                	lw	a1,8(sp)
1000088c:	08e8                	addi	a0,sp,92
1000088e:	00000097          	auipc	ra,0x0
10000892:	1c6080e7          	jalr	454(ra) # 10000a54 <alloc::fmt::format>
///   ```
#[unstable(feature = "hint_must_use", issue = "94745")]
#[must_use] // <-- :)
#[inline(always)]
pub const fn must_use<T>(value: T) -> T {
    value
10000896:	5516                	lw	a0,100(sp)
10000898:	ccaa                	sw	a0,88(sp)
1000089a:	5506                	lw	a0,96(sp)
1000089c:	caaa                	sw	a0,84(sp)
1000089e:	4576                	lw	a0,92(sp)
100008a0:	c8aa                	sw	a0,80(sp)
100008a2:	0888                	addi	a0,sp,80
100008a4:	c82a                	sw	a0,16(sp)
100008a6:	00000097          	auipc	ra,0x0
100008aa:	a7e080e7          	jalr	-1410(ra) # 10000324 <<alloc::string::String as core::ops::deref::Deref>::deref>
100008ae:	c62a                	sw	a0,12(sp)
100008b0:	1aa12e23          	sw	a0,444(sp)
100008b4:	1cb12023          	sw	a1,448(sp)
100008b8:	1ca12623          	sw	a0,460(sp)
100008bc:	1cb12823          	sw	a1,464(sp)
        puts(string.as_ptr(), string.len());
100008c0:	00000097          	auipc	ra,0x0
100008c4:	63a080e7          	jalr	1594(ra) # 10000efa <core::str::<impl str>::len>
100008c8:	85aa                	mv	a1,a0
100008ca:	4532                	lw	a0,12(sp)
100008cc:	00002097          	auipc	ra,0x2
100008d0:	a74080e7          	jalr	-1420(ra) # 10002340 <puts>
100008d4:	10009537          	lui	a0,0x10009
100008d8:	7e350513          	addi	a0,a0,2019 # 100097e3 <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.13>
100008dc:	ce2a                	sw	a0,28(sp)
100008de:	1ca12223          	sw	a0,452(sp)
100008e2:	4585                	li	a1,1
100008e4:	cc2e                	sw	a1,24(sp)
100008e6:	1cb12423          	sw	a1,456(sp)
        puts("\n".as_ptr(), 1);
100008ea:	00002097          	auipc	ra,0x2
100008ee:	a56080e7          	jalr	-1450(ra) # 10002340 <puts>
100008f2:	4542                	lw	a0,16(sp)
    ($last:expr) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_println};

            _println($last);
100008f4:	00006097          	auipc	ra,0x6
100008f8:	9e4080e7          	jalr	-1564(ra) # 100062d8 <core::ptr::drop_in_place<alloc::string::String>>
100008fc:	10009537          	lui	a0,0x10009
10000900:	7bc50513          	addi	a0,a0,1980 # 100097bc <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.3>
10000904:	ca2a                	sw	a0,20(sp)
10000906:	1aa12223          	sw	a0,420(sp)
1000090a:	45b1                	li	a1,12
1000090c:	1ab12423          	sw	a1,424(sp)
10000910:	1aa12a23          	sw	a0,436(sp)
10000914:	1ab12c23          	sw	a1,440(sp)
        puts(string.as_ptr(), string.len());
10000918:	00000097          	auipc	ra,0x0
1000091c:	5e2080e7          	jalr	1506(ra) # 10000efa <core::str::<impl str>::len>
10000920:	85aa                	mv	a1,a0
10000922:	4552                	lw	a0,20(sp)
10000924:	00002097          	auipc	ra,0x2
10000928:	a1c080e7          	jalr	-1508(ra) # 10002340 <puts>
1000092c:	45e2                	lw	a1,24(sp)
1000092e:	4572                	lw	a0,28(sp)
10000930:	1aa12623          	sw	a0,428(sp)
10000934:	1ab12823          	sw	a1,432(sp)
        puts("\n".as_ptr(), 1);
10000938:	00002097          	auipc	ra,0x2
1000093c:	a08080e7          	jalr	-1528(ra) # 10002340 <puts>
10000940:	4501                	li	a0,0
            let diff = utils::time::cycles() - start;
            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
10000942:	00000097          	auipc	ra,0x0
10000946:	1ec080e7          	jalr	492(ra) # 10000b2e <shift_test::utils::exit::exit>
                exit_with_message("Fib test failed to execute.")
1000094a:	10009537          	lui	a0,0x10009
1000094e:	7c850513          	addi	a0,a0,1992 # 100097c8 <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.4>
10000952:	45ed                	li	a1,27
10000954:	00000097          	auipc	ra,0x0
10000958:	1f8080e7          	jalr	504(ra) # 10000b4c <shift_test::utils::exit::exit_with_message>

1000095c <shift_test::benchmarks::freertos::benchmarks::{{closure}}::{{closure}}>:
            if checkpoint(1, || {
1000095c:	1141                	addi	sp,sp,-16
1000095e:	c606                	sw	ra,12(sp)
10000960:	c22a                	sw	a0,4(sp)
10000962:	c42e                	sw	a1,8(sp)
                fib::cfc::test();
10000964:	00001097          	auipc	ra,0x1
10000968:	cc8080e7          	jalr	-824(ra) # 1000162c <shift_test::benchmarks::prot::fib::cfc::test>
1000096c:	4592                	lw	a1,4(sp)
1000096e:	4515                	li	a0,5
                Ok(())
10000970:	c188                	sw	a0,0(a1)
            })
10000972:	40b2                	lw	ra,12(sp)
10000974:	0141                	addi	sp,sp,16
10000976:	8082                	ret

10000978 <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000978:	7139                	addi	sp,sp,-64
1000097a:	c42e                	sw	a1,8(sp)
1000097c:	c62a                	sw	a0,12(sp)
1000097e:	86b2                	mv	a3,a2
10000980:	c836                	sw	a3,16(sp)
10000982:	d62a                	sw	a0,44(sp)
10000984:	d82e                	sw	a1,48(sp)
10000986:	02c10ba3          	sb	a2,55(sp)
/// Used by the format_args!() macro to create a fmt::Arguments object.
#[doc(hidden)]
#[unstable(feature = "fmt_internals", issue = "none")]
impl<'a> Arguments<'a> {
    #[inline]
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
1000098a:	1000a537          	lui	a0,0x1000a
1000098e:	81050513          	addi	a0,a0,-2032 # 10009810 <.Lanon.a10bc8fafc4df024d83f6db906dfcdae.1>
10000992:	dc2a                	sw	a0,56(sp)
        #[doc(alias = "popcnt")]
        #[must_use = "this returns the result of the operation, \
                      without modifying the original"]
        #[inline(always)]
        pub const fn count_ones(self) -> u32 {
            return intrinsics::ctpop(self);
10000994:	0015d513          	srli	a0,a1,0x1
10000998:	55555637          	lui	a2,0x55555
1000099c:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
100009a0:	8d71                	and	a0,a0,a2
100009a2:	8d89                	sub	a1,a1,a0
100009a4:	33333537          	lui	a0,0x33333
100009a8:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100009ac:	00c5f533          	and	a0,a1,a2
100009b0:	8189                	srli	a1,a1,0x2
100009b2:	8df1                	and	a1,a1,a2
100009b4:	952e                	add	a0,a0,a1
100009b6:	00455593          	srli	a1,a0,0x4
100009ba:	952e                	add	a0,a0,a1
100009bc:	0f0f15b7          	lui	a1,0xf0f1
100009c0:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
100009c4:	8d6d                	and	a0,a0,a1
100009c6:	010105b7          	lui	a1,0x1010
100009ca:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
100009ce:	02b50533          	mul	a0,a0,a1
100009d2:	8161                	srli	a0,a0,0x18
100009d4:	de2a                	sw	a0,60(sp)
100009d6:	5572                	lw	a0,60(sp)
100009d8:	4585                	li	a1,1
    /// ```
    #[must_use]
    #[inline]
    #[unstable(feature = "pointer_is_aligned_to", issue = "96284")]
    pub fn is_aligned_to(self, align: usize) -> bool {
        if !align.is_power_of_two() {
100009da:	00b51b63          	bne	a0,a1,100009f0 <core::ptr::read_volatile::precondition_check+0x78>
100009de:	a009                	j	100009e0 <core::ptr::read_volatile::precondition_check+0x68>
100009e0:	4532                	lw	a0,12(sp)
100009e2:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100009e4:	862a                	mv	a2,a0
100009e6:	c232                	sw	a2,4(sp)
            panic!("is_aligned_to: align is not a power-of-two");
        }

        self.addr() & (align - 1) == 0
100009e8:	15fd                	addi	a1,a1,-1
100009ea:	8d6d                	and	a0,a0,a1
    const_eval_select!(
        @capture { ptr: *const (), align: usize, is_zst: bool } -> bool:
        if const {
            is_zst || !ptr.is_null()
        } else {
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100009ec:	cd1d                	beqz	a0,10000a2a <core::ptr::read_volatile::precondition_check+0xb2>
100009ee:	a091                	j	10000a32 <core::ptr::read_volatile::precondition_check+0xba>
        const { assert!(N <= 1) };
        Arguments { pieces, fmt: None, args: &[] }
100009f0:	1000a537          	lui	a0,0x1000a
100009f4:	81050513          	addi	a0,a0,-2032 # 10009810 <.Lanon.a10bc8fafc4df024d83f6db906dfcdae.1>
100009f8:	ca2a                	sw	a0,20(sp)
100009fa:	4505                	li	a0,1
100009fc:	cc2a                	sw	a0,24(sp)
100009fe:	10009537          	lui	a0,0x10009
10000a02:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10000a06:	79c50513          	addi	a0,a0,1948
10000a0a:	4148                	lw	a0,4(a0)
10000a0c:	d22e                	sw	a1,36(sp)
10000a0e:	d42a                	sw	a0,40(sp)
10000a10:	4511                	li	a0,4
10000a12:	ce2a                	sw	a0,28(sp)
10000a14:	4501                	li	a0,0
10000a16:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10000a18:	1000a5b7          	lui	a1,0x1000a
10000a1c:	97458593          	addi	a1,a1,-1676 # 10009974 <.Lanon.a10bc8fafc4df024d83f6db906dfcdae.5>
10000a20:	0848                	addi	a0,sp,20
10000a22:	00006097          	auipc	ra,0x6
10000a26:	6ba080e7          	jalr	1722(ra) # 100070dc <core::panicking::panic_fmt>
10000a2a:	4542                	lw	a0,16(sp)
10000a2c:	8905                	andi	a0,a0,1
10000a2e:	e511                	bnez	a0,10000a3a <core::ptr::read_volatile::precondition_check+0xc2>
10000a30:	a011                	j	10000a34 <core::ptr::read_volatile::precondition_check+0xbc>
            "ptr::read_volatile requires that the pointer argument is aligned and non-null",
            (
                addr: *const () = src as *const (),
                align: usize = align_of::<T>(),
                is_zst: bool = T::IS_ZST,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10000a32:	a029                	j	10000a3c <core::ptr::read_volatile::precondition_check+0xc4>
10000a34:	4512                	lw	a0,4(sp)
10000a36:	ed09                	bnez	a0,10000a50 <core::ptr::read_volatile::precondition_check+0xd8>
10000a38:	a011                	j	10000a3c <core::ptr::read_volatile::precondition_check+0xc4>
10000a3a:	a819                	j	10000a50 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000a3c:	1000a537          	lui	a0,0x1000a
10000a40:	81850513          	addi	a0,a0,-2024 # 10009818 <.Lanon.a10bc8fafc4df024d83f6db906dfcdae.2>
10000a44:	0e300593          	li	a1,227
10000a48:	00006097          	auipc	ra,0x6
10000a4c:	740080e7          	jalr	1856(ra) # 10007188 <core::panicking::panic_nounwind>
            }
10000a50:	6121                	addi	sp,sp,64
10000a52:	8082                	ret

10000a54 <alloc::fmt::format>:
/// [`format!`]: crate::format
#[cfg(not(no_global_oom_handling))]
#[must_use]
#[stable(feature = "rust1", since = "1.0.0")]
#[inline]
pub fn format(args: Arguments<'_>) -> string::String {
10000a54:	711d                	addi	sp,sp,-96
10000a56:	ce86                	sw	ra,92(sp)
10000a58:	c42e                	sw	a1,8(sp)
10000a5a:	c62a                	sw	a0,12(sp)
            .write_fmt(args)
            .expect("a formatting trait implementation returned an error when the underlying stream did not");
        output
    }

    args.as_str().map_or_else(|| format_inner(args), crate::borrow::ToOwned::to_owned)
10000a5c:	c4ae                	sw	a1,72(sp)
    #[stable(feature = "fmt_as_str", since = "1.52.0")]
    #[rustc_const_stable(feature = "const_arguments_as_str", since = "1.84.0")]
    #[must_use]
    #[inline]
    pub const fn as_str(&self) -> Option<&'static str> {
        match (self.pieces, self.args) {
10000a5e:	4188                	lw	a0,0(a1)
10000a60:	c82a                	sw	a0,16(sp)
10000a62:	41c8                	lw	a0,4(a1)
10000a64:	ca2a                	sw	a0,20(sp)
10000a66:	45cc                	lw	a1,12(a1)
10000a68:	cc2e                	sw	a1,24(sp)
            ([], []) => Some(""),
10000a6a:	e509                	bnez	a0,10000a74 <alloc::fmt::format+0x20>
10000a6c:	a009                	j	10000a6e <alloc::fmt::format+0x1a>
10000a6e:	4562                	lw	a0,24(sp)
10000a70:	c519                	beqz	a0,10000a7e <alloc::fmt::format+0x2a>
10000a72:	a839                	j	10000a90 <alloc::fmt::format+0x3c>
10000a74:	4552                	lw	a0,20(sp)
10000a76:	4585                	li	a1,1
            ([s], []) => Some(s),
10000a78:	06b50963          	beq	a0,a1,10000aea <alloc::fmt::format+0x96>
10000a7c:	a811                	j	10000a90 <alloc::fmt::format+0x3c>
10000a7e:	4522                	lw	a0,8(sp)
10000a80:	4585                	li	a1,1
            ([], []) => Some(""),
10000a82:	ce2e                	sw	a1,28(sp)
10000a84:	4581                	li	a1,0
10000a86:	d02e                	sw	a1,32(sp)
10000a88:	d22a                	sw	a0,36(sp)
10000a8a:	5512                	lw	a0,36(sp)
10000a8c:	c0aa                	sw	a0,64(sp)
    pub fn map_or_else<U, D, F>(self, default: D, f: F) -> U
    where
        D: FnOnce() -> U,
        F: FnOnce(T) -> U,
    {
        match self {
10000a8e:	a0a1                	j	10000ad6 <alloc::fmt::format+0x82>
10000a90:	4532                	lw	a0,12(sp)
10000a92:	45a2                	lw	a1,8(sp)
            _ => None,
10000a94:	10009637          	lui	a2,0x10009
10000a98:	79c62683          	lw	a3,1948(a2) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10000a9c:	79c60613          	addi	a2,a2,1948
10000aa0:	4250                	lw	a2,4(a2)
10000aa2:	ce36                	sw	a3,28(sp)
10000aa4:	d032                	sw	a2,32(sp)
10000aa6:	d22e                	sw	a1,36(sp)
10000aa8:	5592                	lw	a1,36(sp)
10000aaa:	c0ae                	sw	a1,64(sp)
            Some(t) => f(t),
            None => default(),
10000aac:	5592                	lw	a1,36(sp)
10000aae:	ccae                	sw	a1,88(sp)
10000ab0:	5592                	lw	a1,36(sp)
10000ab2:	49d0                	lw	a2,20(a1)
10000ab4:	de32                	sw	a2,60(sp)
10000ab6:	4990                	lw	a2,16(a1)
10000ab8:	dc32                	sw	a2,56(sp)
10000aba:	45d0                	lw	a2,12(a1)
10000abc:	da32                	sw	a2,52(sp)
10000abe:	4590                	lw	a2,8(a1)
10000ac0:	d832                	sw	a2,48(sp)
10000ac2:	41d0                	lw	a2,4(a1)
10000ac4:	d632                	sw	a2,44(sp)
10000ac6:	418c                	lw	a1,0(a1)
10000ac8:	d42e                	sw	a1,40(sp)
10000aca:	102c                	addi	a1,sp,40
10000acc:	00006097          	auipc	ra,0x6
10000ad0:	e88080e7          	jalr	-376(ra) # 10006954 <alloc::fmt::format::format_inner>
        }
    }
10000ad4:	a80d                	j	10000b06 <alloc::fmt::format+0xb2>
10000ad6:	4532                	lw	a0,12(sp)
            Some(t) => f(t),
10000ad8:	45f2                	lw	a1,28(sp)
10000ada:	5602                	lw	a2,32(sp)
10000adc:	c8ae                	sw	a1,80(sp)
10000ade:	cab2                	sw	a2,84(sp)
10000ae0:	00001097          	auipc	ra,0x1
10000ae4:	9ee080e7          	jalr	-1554(ra) # 100014ce <core::ops::function::FnOnce::call_once>
    }
10000ae8:	a839                	j	10000b06 <alloc::fmt::format+0xb2>
10000aea:	4562                	lw	a0,24(sp)
            ([s], []) => Some(s),
10000aec:	f155                	bnez	a0,10000a90 <alloc::fmt::format+0x3c>
10000aee:	a009                	j	10000af0 <alloc::fmt::format+0x9c>
10000af0:	4522                	lw	a0,8(sp)
10000af2:	45c2                	lw	a1,16(sp)
10000af4:	c6ae                	sw	a1,76(sp)
10000af6:	4190                	lw	a2,0(a1)
10000af8:	41cc                	lw	a1,4(a1)
10000afa:	ce32                	sw	a2,28(sp)
10000afc:	d02e                	sw	a1,32(sp)
10000afe:	d22a                	sw	a0,36(sp)
10000b00:	5512                	lw	a0,36(sp)
10000b02:	c0aa                	sw	a0,64(sp)
        match self {
10000b04:	bfc9                	j	10000ad6 <alloc::fmt::format+0x82>
}
10000b06:	40f6                	lw	ra,92(sp)
10000b08:	6125                	addi	sp,sp,96
10000b0a:	8082                	ret

10000b0c <core::fmt::rt::Argument::new_display>:
            },
        }
    }

    #[inline]
    pub fn new_display<T: Display>(x: &T) -> Argument<'_> {
10000b0c:	1141                	addi	sp,sp,-16
10000b0e:	c02e                	sw	a1,0(sp)
10000b10:	85aa                	mv	a1,a0
10000b12:	4502                	lw	a0,0(sp)
10000b14:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
10000b16:	c22a                	sw	a0,4(sp)
10000b18:	10009537          	lui	a0,0x10009
10000b1c:	d2850513          	addi	a0,a0,-728 # 10008d28 <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>
10000b20:	c42a                	sw	a0,8(sp)
        Argument {
10000b22:	4522                	lw	a0,8(sp)
10000b24:	c1c8                	sw	a0,4(a1)
10000b26:	4512                	lw	a0,4(sp)
10000b28:	c188                	sw	a0,0(a1)
        Self::new(x, Display::fmt)
    }
10000b2a:	0141                	addi	sp,sp,16
10000b2c:	8082                	ret

10000b2e <shift_test::utils::exit::exit>:

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) -> ! {
10000b2e:	1141                	addi	sp,sp,-16
10000b30:	c606                	sw	ra,12(sp)
10000b32:	c22a                	sw	a0,4(sp)
10000b34:	c42a                	sw	a0,8(sp)
    unsafe {
        // This should prevent any interrupts
        freertos_rs_enter_critical();
10000b36:	00004097          	auipc	ra,0x4
10000b3a:	5de080e7          	jalr	1502(ra) # 10005114 <freertos_rs_enter_critical>
10000b3e:	4512                	lw	a0,4(sp)
        _exit(status);
10000b40:	00002097          	auipc	ra,0x2
10000b44:	8c0080e7          	jalr	-1856(ra) # 10002400 <_exit>
10000b48:	a009                	j	10000b4a <shift_test::utils::exit::exit+0x1c>

        #[allow(clippy::empty_loop)]
        loop {}
10000b4a:	a001                	j	10000b4a <shift_test::utils::exit::exit+0x1c>

10000b4c <shift_test::utils::exit::exit_with_message>:
        unreachable_unchecked();
    }
}

pub fn exit_with_message(message: &str) -> ! {
10000b4c:	7179                	addi	sp,sp,-48
10000b4e:	d606                	sw	ra,44(sp)
10000b50:	c22a                	sw	a0,4(sp)
10000b52:	c62a                	sw	a0,12(sp)
10000b54:	c82e                	sw	a1,16(sp)
10000b56:	ca2a                	sw	a0,20(sp)
10000b58:	cc2e                	sw	a1,24(sp)
10000b5a:	d22a                	sw	a0,36(sp)
10000b5c:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
10000b5e:	00000097          	auipc	ra,0x0
10000b62:	39c080e7          	jalr	924(ra) # 10000efa <core::str::<impl str>::len>
10000b66:	85aa                	mv	a1,a0
10000b68:	4512                	lw	a0,4(sp)
10000b6a:	00001097          	auipc	ra,0x1
10000b6e:	7d6080e7          	jalr	2006(ra) # 10002340 <puts>
10000b72:	1000a537          	lui	a0,0x1000a
10000b76:	98450513          	addi	a0,a0,-1660 # 10009984 <.Lanon.db0fb61db39635eabd3cd259abbea463.0>
10000b7a:	ce2a                	sw	a0,28(sp)
10000b7c:	4585                	li	a1,1
10000b7e:	c42e                	sw	a1,8(sp)
10000b80:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
10000b82:	00001097          	auipc	ra,0x1
10000b86:	7be080e7          	jalr	1982(ra) # 10002340 <puts>
10000b8a:	4522                	lw	a0,8(sp)
    unsafe {
        println!(message);
        exit(1);
10000b8c:	00000097          	auipc	ra,0x0
10000b90:	fa2080e7          	jalr	-94(ra) # 10000b2e <shift_test::utils::exit::exit>

10000b94 <alloc::alloc::alloc_zeroed>:
/// ```
#[stable(feature = "global_alloc", since = "1.28.0")]
#[must_use = "losing the pointer will leak memory"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10000b94:	1101                	addi	sp,sp,-32
10000b96:	ce06                	sw	ra,28(sp)
10000b98:	c02a                	sw	a0,0(sp)
10000b9a:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000b9c:	1000d537          	lui	a0,0x1000d
10000ba0:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000ba4:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000ba6:	a009                	j	10000ba8 <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10000ba8:	1000d537          	lui	a0,0x1000d
10000bac:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000bb0:	4585                	li	a1,1
10000bb2:	4601                	li	a2,0
10000bb4:	00000097          	auipc	ra,0x0
10000bb8:	dc4080e7          	jalr	-572(ra) # 10000978 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000bbc:	a009                	j	10000bbe <alloc::alloc::alloc_zeroed+0x2a>
        );
        intrinsics::volatile_load(src)
10000bbe:	1000d537          	lui	a0,0x1000d
10000bc2:	8c954503          	lbu	a0,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000bc6:	00a109a3          	sb	a0,19(sp)
10000bca:	858a                	mv	a1,sp
    unsafe {
        // Make sure we don't accidentally allow omitting the allocator shim in
        // stable code until it is actually stabilized.
        core::ptr::read_volatile(&__rust_no_alloc_shim_is_unstable);

        __rust_alloc_zeroed(layout.size(), layout.align())
10000bcc:	ca2e                	sw	a1,20(sp)
10000bce:	4512                	lw	a0,4(sp)
10000bd0:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000bd2:	4582                	lw	a1,0(sp)
10000bd4:	c42e                	sw	a1,8(sp)
10000bd6:	45a2                	lw	a1,8(sp)
10000bd8:	00000097          	auipc	ra,0x0
10000bdc:	2a4080e7          	jalr	676(ra) # 10000e7c <__rust_alloc_zeroed>
    }
}
10000be0:	40f2                	lw	ra,28(sp)
10000be2:	6105                	addi	sp,sp,32
10000be4:	8082                	ret

10000be6 <alloc::alloc::exchange_malloc>:
/// The allocator for `Box`.
#[cfg(all(not(no_global_oom_handling), not(test)))]
#[lang = "exchange_malloc"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10000be6:	7179                	addi	sp,sp,-48
10000be8:	d606                	sw	ra,44(sp)
10000bea:	c02e                	sw	a1,0(sp)
10000bec:	c22a                	sw	a0,4(sp)
10000bee:	c82a                	sw	a0,16(sp)
10000bf0:	ca2e                	sw	a1,20(sp)
10000bf2:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10000bf4:	cc2a                	sw	a0,24(sp)
10000bf6:	a009                	j	10000bf8 <alloc::alloc::exchange_malloc+0x12>
10000bf8:	4582                	lw	a1,0(sp)
10000bfa:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000bfc:	00001097          	auipc	ra,0x1
10000c00:	2b2080e7          	jalr	690(ra) # 10001eae <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000c04:	a009                	j	10000c06 <alloc::alloc::exchange_malloc+0x20>
10000c06:	4612                	lw	a2,4(sp)
10000c08:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10000c0a:	ce2e                	sw	a1,28(sp)
10000c0c:	d032                	sw	a2,32(sp)
10000c0e:	4505                	li	a0,1
10000c10:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10000c12:	00000097          	auipc	ra,0x0
10000c16:	07e080e7          	jalr	126(ra) # 10000c90 <alloc::alloc::Global::alloc_impl>
10000c1a:	c42a                	sw	a0,8(sp)
10000c1c:	c62e                	sw	a1,12(sp)
    let layout = unsafe { Layout::from_size_align_unchecked(size, align) };
    match Global.allocate(layout) {
10000c1e:	4522                	lw	a0,8(sp)
10000c20:	c909                	beqz	a0,10000c32 <alloc::alloc::exchange_malloc+0x4c>
10000c22:	a009                	j	10000c24 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10000c24:	4522                	lw	a0,8(sp)
10000c26:	45b2                	lw	a1,12(sp)
10000c28:	d22a                	sw	a0,36(sp)
10000c2a:	d42e                	sw	a1,40(sp)
        Err(_) => handle_alloc_error(layout),
    }
}
10000c2c:	50b2                	lw	ra,44(sp)
10000c2e:	6145                	addi	sp,sp,48
10000c30:	8082                	ret
10000c32:	4592                	lw	a1,4(sp)
10000c34:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10000c36:	00006097          	auipc	ra,0x6
10000c3a:	c5c080e7          	jalr	-932(ra) # 10006892 <alloc::alloc::handle_alloc_error>

10000c3e <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10000c3e:	1101                	addi	sp,sp,-32
10000c40:	ce06                	sw	ra,28(sp)
10000c42:	c02a                	sw	a0,0(sp)
10000c44:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000c46:	1000d537          	lui	a0,0x1000d
10000c4a:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000c4e:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000c50:	a009                	j	10000c52 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10000c52:	1000d537          	lui	a0,0x1000d
10000c56:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000c5a:	4585                	li	a1,1
10000c5c:	4601                	li	a2,0
10000c5e:	00000097          	auipc	ra,0x0
10000c62:	d1a080e7          	jalr	-742(ra) # 10000978 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000c66:	a009                	j	10000c68 <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10000c68:	1000d537          	lui	a0,0x1000d
10000c6c:	8c954503          	lbu	a0,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10000c70:	00a109a3          	sb	a0,19(sp)
10000c74:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10000c76:	ca2e                	sw	a1,20(sp)
        self.size
10000c78:	4512                	lw	a0,4(sp)
10000c7a:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000c7c:	4582                	lw	a1,0(sp)
10000c7e:	c42e                	sw	a1,8(sp)
10000c80:	45a2                	lw	a1,8(sp)
10000c82:	00000097          	auipc	ra,0x0
10000c86:	150080e7          	jalr	336(ra) # 10000dd2 <__rust_alloc>
}
10000c8a:	40f2                	lw	ra,28(sp)
10000c8c:	6105                	addi	sp,sp,32
10000c8e:	8082                	ret

10000c90 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10000c90:	7175                	addi	sp,sp,-144
10000c92:	c706                	sw	ra,140(sp)
10000c94:	8736                	mv	a4,a3
10000c96:	ca3a                	sw	a4,20(sp)
10000c98:	ce2e                	sw	a1,28(sp)
10000c9a:	d032                	sw	a2,32(sp)
10000c9c:	de2a                	sw	a0,60(sp)
10000c9e:	04d10123          	sb	a3,66(sp)
10000ca2:	4501                	li	a0,0
    /// but `let slice = NonNull::from(&x[..]);` would be a better way to write code like this.)
    #[stable(feature = "nonnull_slice_from_raw_parts", since = "1.70.0")]
    #[rustc_const_stable(feature = "const_slice_from_raw_parts_mut", since = "1.83.0")]
    #[must_use]
    #[inline]
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10000ca4:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10000ca6:	c4aa                	sw	a0,72(sp)
10000ca8:	0868                	addi	a0,sp,28
        match layout.size() {
10000caa:	caaa                	sw	a0,84(sp)
        self.size
10000cac:	5502                	lw	a0,32(sp)
10000cae:	cc2a                	sw	a0,24(sp)
10000cb0:	ccaa                	sw	a0,88(sp)
10000cb2:	ed11                	bnez	a0,10000cce <alloc::alloc::Global::alloc_impl+0x3e>
10000cb4:	a009                	j	10000cb6 <alloc::alloc::Global::alloc_impl+0x26>
10000cb6:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000cb8:	ceaa                	sw	a0,92(sp)
    /// some other means.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[must_use]
    #[inline]
    pub const fn dangling(&self) -> NonNull<u8> {
        NonNull::without_provenance(self.align.as_nonzero())
10000cba:	4572                	lw	a0,28(sp)
10000cbc:	c62a                	sw	a0,12(sp)
10000cbe:	85aa                	mv	a1,a0
10000cc0:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10000cc2:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000cc4:	d2aa                	sw	a0,100(sp)
#[inline]
pub const fn from_raw_parts_mut<T: ?Sized>(
    data_pointer: *mut impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *mut T {
    aggregate_raw_ptr(data_pointer, metadata)
10000cc6:	d4aa                	sw	a0,104(sp)
10000cc8:	4501                	li	a0,0
10000cca:	d6aa                	sw	a0,108(sp)
10000ccc:	a029                	j	10000cd6 <alloc::alloc::Global::alloc_impl+0x46>
10000cce:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000cd0:	8905                	andi	a0,a0,1
10000cd2:	e915                	bnez	a0,10000d06 <alloc::alloc::Global::alloc_impl+0x76>
10000cd4:	a00d                	j	10000cf6 <alloc::alloc::Global::alloc_impl+0x66>
10000cd6:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10000cd8:	fffff097          	auipc	ra,0xfffff
10000cdc:	68c080e7          	jalr	1676(ra) # 10000364 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000ce0:	a009                	j	10000ce2 <alloc::alloc::Global::alloc_impl+0x52>
10000ce2:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000ce4:	d22a                	sw	a0,36(sp)
10000ce6:	4501                	li	a0,0
10000ce8:	d42a                	sw	a0,40(sp)
10000cea:	a009                	j	10000cec <alloc::alloc::Global::alloc_impl+0x5c>
    }
10000cec:	5512                	lw	a0,36(sp)
10000cee:	55a2                	lw	a1,40(sp)
10000cf0:	40ba                	lw	ra,140(sp)
10000cf2:	6149                	addi	sp,sp,144
10000cf4:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000cf6:	4572                	lw	a0,28(sp)
10000cf8:	5582                	lw	a1,32(sp)
10000cfa:	00000097          	auipc	ra,0x0
10000cfe:	f44080e7          	jalr	-188(ra) # 10000c3e <alloc::alloc::alloc>
10000d02:	d62a                	sw	a0,44(sp)
10000d04:	a809                	j	10000d16 <alloc::alloc::Global::alloc_impl+0x86>
10000d06:	4572                	lw	a0,28(sp)
10000d08:	5582                	lw	a1,32(sp)
10000d0a:	00000097          	auipc	ra,0x0
10000d0e:	e8a080e7          	jalr	-374(ra) # 10000b94 <alloc::alloc::alloc_zeroed>
10000d12:	d62a                	sw	a0,44(sp)
10000d14:	a009                	j	10000d16 <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000d16:	5532                	lw	a0,44(sp)
10000d18:	c42a                	sw	a0,8(sp)
10000d1a:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10000d1c:	ed19                	bnez	a0,10000d3a <alloc::alloc::Global::alloc_impl+0xaa>
10000d1e:	a009                	j	10000d20 <alloc::alloc::Global::alloc_impl+0x90>
10000d20:	4501                	li	a0,0
            None
10000d22:	dc2a                	sw	a0,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub fn ok_or<E>(self, err: E) -> Result<T, E> {
        match self {
            Some(v) => Ok(v),
            None => Err(err),
10000d24:	da2a                	sw	a0,52(sp)
impl<T, E, F: From<E>> ops::FromResidual<Result<convert::Infallible, E>> for Result<T, F> {
    #[inline]
    #[track_caller]
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
        match residual {
            Err(e) => Err(From::from(e)),
10000d26:	10009537          	lui	a0,0x10009
10000d2a:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10000d2e:	79c50513          	addi	a0,a0,1948
10000d32:	4148                	lw	a0,4(a0)
10000d34:	d22e                	sw	a1,36(sp)
10000d36:	d42a                	sw	a0,40(sp)
    }
10000d38:	bf55                	j	10000cec <alloc::alloc::Global::alloc_impl+0x5c>
10000d3a:	a009                	j	10000d3c <alloc::alloc::Global::alloc_impl+0xac>
10000d3c:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000d3e:	fffff097          	auipc	ra,0xfffff
10000d42:	626080e7          	jalr	1574(ra) # 10000364 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000d46:	a009                	j	10000d48 <alloc::alloc::Global::alloc_impl+0xb8>
10000d48:	4562                	lw	a0,24(sp)
10000d4a:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10000d4c:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10000d4e:	55e2                	lw	a1,56(sp)
10000d50:	daae                	sw	a1,116(sp)
10000d52:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10000d54:	55d2                	lw	a1,52(sp)
10000d56:	dcae                	sw	a1,120(sp)
10000d58:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000d5a:	55c2                	lw	a1,48(sp)
10000d5c:	c22e                	sw	a1,4(sp)
10000d5e:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000d60:	c12e                	sw	a1,128(sp)
10000d62:	c32e                	sw	a1,132(sp)
10000d64:	c52a                	sw	a0,136(sp)
10000d66:	a009                	j	10000d68 <alloc::alloc::Global::alloc_impl+0xd8>
10000d68:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000d6a:	fffff097          	auipc	ra,0xfffff
10000d6e:	5fa080e7          	jalr	1530(ra) # 10000364 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000d72:	a009                	j	10000d74 <alloc::alloc::Global::alloc_impl+0xe4>
10000d74:	4562                	lw	a0,24(sp)
10000d76:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10000d78:	d22e                	sw	a1,36(sp)
10000d7a:	d42a                	sw	a0,40(sp)
            },
10000d7c:	bf85                	j	10000cec <alloc::alloc::Global::alloc_impl+0x5c>

10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>:
                fn eq(&self, other: &$t) -> bool { (*self) == (*other) }
10000d7e:	1141                	addi	sp,sp,-16
10000d80:	c42a                	sw	a0,8(sp)
10000d82:	c62e                	sw	a1,12(sp)
10000d84:	4108                	lw	a0,0(a0)
10000d86:	418c                	lw	a1,0(a1)
10000d88:	8d2d                	xor	a0,a0,a1
10000d8a:	00153513          	seqz	a0,a0
10000d8e:	0141                	addi	sp,sp,16
10000d90:	8082                	ret

10000d92 <<u32 as core::iter::range::Step>::forward_unchecked>:
}

macro_rules! step_unsigned_methods {
    () => {
        #[inline]
        unsafe fn forward_unchecked(start: Self, n: usize) -> Self {
10000d92:	1101                	addi	sp,sp,-32
10000d94:	ce06                	sw	ra,28(sp)
10000d96:	c42e                	sw	a1,8(sp)
10000d98:	c62a                	sw	a0,12(sp)
10000d9a:	c82a                	sw	a0,16(sp)
10000d9c:	ca2e                	sw	a1,20(sp)
            // SAFETY: the caller has to guarantee that `start + n` doesn't overflow.
            unsafe { start.unchecked_add(n as Self) }
10000d9e:	cc2e                	sw	a1,24(sp)
10000da0:	a009                	j	10000da2 <<u32 as core::iter::range::Step>::forward_unchecked+0x10>
10000da2:	45a2                	lw	a1,8(sp)
10000da4:	4532                	lw	a0,12(sp)
                precondition_check($($arg,)*);
10000da6:	00001097          	auipc	ra,0x1
10000daa:	048080e7          	jalr	72(ra) # 10001dee <core::num::<impl u32>::unchecked_add::precondition_check>
10000dae:	a009                	j	10000db0 <<u32 as core::iter::range::Step>::forward_unchecked+0x1e>
10000db0:	4532                	lw	a0,12(sp)
10000db2:	45a2                	lw	a1,8(sp)
                ) => !lhs.overflowing_add(rhs).1,
            );

            // SAFETY: this is guaranteed to be safe by the caller.
            unsafe {
                intrinsics::unchecked_add(self, rhs)
10000db4:	952e                	add	a0,a0,a1
        }
10000db6:	40f2                	lw	ra,28(sp)
10000db8:	6105                	addi	sp,sp,32
10000dba:	8082                	ret

10000dbc <rust_begin_unwind>:
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
10000dbc:	1141                	addi	sp,sp,-16
10000dbe:	c62a                	sw	a0,12(sp)
    unsafe { return_to_checkpoint("panic") }
10000dc0:	1000a537          	lui	a0,0x1000a
10000dc4:	98650513          	addi	a0,a0,-1658 # 10009986 <.Lanon.316445ad640185183fda10fe3239fa4d.1>
10000dc8:	4595                	li	a1,5
10000dca:	00000097          	auipc	ra,0x0
10000dce:	1c8080e7          	jalr	456(ra) # 10000f92 <shift_test::checkpoint::return_to_checkpoint>

10000dd2 <__rust_alloc>:
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
10000dd2:	1141                	addi	sp,sp,-16
10000dd4:	c606                	sw	ra,12(sp)
10000dd6:	c22a                	sw	a0,4(sp)
10000dd8:	c42e                	sw	a1,8(sp)
10000dda:	00001097          	auipc	ra,0x1
10000dde:	0ae080e7          	jalr	174(ra) # 10001e88 <core::alloc::layout::Layout::from_size_align_unchecked>
10000de2:	c02a                	sw	a0,0(sp)
10000de4:	862e                	mv	a2,a1
10000de6:	4582                	lw	a1,0(sp)
10000de8:	1000a537          	lui	a0,0x1000a
10000dec:	98b50513          	addi	a0,a0,-1653 # 1000998b <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000df0:	00005097          	auipc	ra,0x5
10000df4:	756080e7          	jalr	1878(ra) # 10006546 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000df8:	40b2                	lw	ra,12(sp)
10000dfa:	0141                	addi	sp,sp,16
10000dfc:	8082                	ret

10000dfe <__rust_dealloc>:
10000dfe:	1101                	addi	sp,sp,-32
10000e00:	ce06                	sw	ra,28(sp)
10000e02:	c232                	sw	a2,4(sp)
10000e04:	862e                	mv	a2,a1
10000e06:	4592                	lw	a1,4(sp)
10000e08:	c432                	sw	a2,8(sp)
10000e0a:	862a                	mv	a2,a0
10000e0c:	4522                	lw	a0,8(sp)
10000e0e:	c632                	sw	a2,12(sp)
10000e10:	c832                	sw	a2,16(sp)
10000e12:	ca2a                	sw	a0,20(sp)
10000e14:	cc2e                	sw	a1,24(sp)
10000e16:	00001097          	auipc	ra,0x1
10000e1a:	072080e7          	jalr	114(ra) # 10001e88 <core::alloc::layout::Layout::from_size_align_unchecked>
10000e1e:	862a                	mv	a2,a0
10000e20:	86ae                	mv	a3,a1
10000e22:	45b2                	lw	a1,12(sp)
10000e24:	1000a537          	lui	a0,0x1000a
10000e28:	98b50513          	addi	a0,a0,-1653 # 1000998b <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000e2c:	00005097          	auipc	ra,0x5
10000e30:	73e080e7          	jalr	1854(ra) # 1000656a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000e34:	40f2                	lw	ra,28(sp)
10000e36:	6105                	addi	sp,sp,32
10000e38:	8082                	ret

10000e3a <__rust_realloc>:
10000e3a:	7179                	addi	sp,sp,-48
10000e3c:	d606                	sw	ra,44(sp)
10000e3e:	ca36                	sw	a3,20(sp)
10000e40:	c632                	sw	a2,12(sp)
10000e42:	862e                	mv	a2,a1
10000e44:	45b2                	lw	a1,12(sp)
10000e46:	c832                	sw	a2,16(sp)
10000e48:	862a                	mv	a2,a0
10000e4a:	4542                	lw	a0,16(sp)
10000e4c:	cc32                	sw	a2,24(sp)
10000e4e:	ce32                	sw	a2,28(sp)
10000e50:	d02a                	sw	a0,32(sp)
10000e52:	d22e                	sw	a1,36(sp)
10000e54:	d436                	sw	a3,40(sp)
10000e56:	00001097          	auipc	ra,0x1
10000e5a:	032080e7          	jalr	50(ra) # 10001e88 <core::alloc::layout::Layout::from_size_align_unchecked>
10000e5e:	4752                	lw	a4,20(sp)
10000e60:	862a                	mv	a2,a0
10000e62:	86ae                	mv	a3,a1
10000e64:	45e2                	lw	a1,24(sp)
10000e66:	1000a537          	lui	a0,0x1000a
10000e6a:	98b50513          	addi	a0,a0,-1653 # 1000998b <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000e6e:	fffff097          	auipc	ra,0xfffff
10000e72:	576080e7          	jalr	1398(ra) # 100003e4 <core::alloc::global::GlobalAlloc::realloc>
10000e76:	50b2                	lw	ra,44(sp)
10000e78:	6145                	addi	sp,sp,48
10000e7a:	8082                	ret

10000e7c <__rust_alloc_zeroed>:
10000e7c:	1141                	addi	sp,sp,-16
10000e7e:	c606                	sw	ra,12(sp)
10000e80:	c22a                	sw	a0,4(sp)
10000e82:	c42e                	sw	a1,8(sp)
10000e84:	00001097          	auipc	ra,0x1
10000e88:	004080e7          	jalr	4(ra) # 10001e88 <core::alloc::layout::Layout::from_size_align_unchecked>
10000e8c:	c02a                	sw	a0,0(sp)
10000e8e:	862e                	mv	a2,a1
10000e90:	4582                	lw	a1,0(sp)
10000e92:	1000a537          	lui	a0,0x1000a
10000e96:	98b50513          	addi	a0,a0,-1653 # 1000998b <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000e9a:	fffff097          	auipc	ra,0xfffff
10000e9e:	4ea080e7          	jalr	1258(ra) # 10000384 <core::alloc::global::GlobalAlloc::alloc_zeroed>
10000ea2:	40b2                	lw	ra,12(sp)
10000ea4:	0141                	addi	sp,sp,16
10000ea6:	8082                	ret

10000ea8 <main>:

#[entry]
10000ea8:	1101                	addi	sp,sp,-32
10000eaa:	ce06                	sw	ra,28(sp)
fn main() -> ! {
    // We do not need to protect this section
    // as the startup is exempt form fault-insertion
    freertos::benchmarks();
10000eac:	00000097          	auipc	ra,0x0
10000eb0:	05e080e7          	jalr	94(ra) # 10000f0a <shift_test::benchmarks::freertos::benchmarks>
10000eb4:	1000a537          	lui	a0,0x1000a
10000eb8:	98b50513          	addi	a0,a0,-1653 # 1000998b <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000ebc:	c02a                	sw	a0,0(sp)
10000ebe:	c22a                	sw	a0,4(sp)
10000ec0:	45d5                	li	a1,21
10000ec2:	c42e                	sw	a1,8(sp)
10000ec4:	ca2a                	sw	a0,20(sp)
10000ec6:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
10000ec8:	00000097          	auipc	ra,0x0
10000ecc:	032080e7          	jalr	50(ra) # 10000efa <core::str::<impl str>::len>
10000ed0:	85aa                	mv	a1,a0
10000ed2:	4502                	lw	a0,0(sp)
10000ed4:	00001097          	auipc	ra,0x1
10000ed8:	46c080e7          	jalr	1132(ra) # 10002340 <puts>
10000edc:	1000a537          	lui	a0,0x1000a
10000ee0:	98550513          	addi	a0,a0,-1659 # 10009985 <.Lanon.316445ad640185183fda10fe3239fa4d.0>
10000ee4:	c62a                	sw	a0,12(sp)
10000ee6:	4585                	li	a1,1
10000ee8:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10000eea:	00001097          	auipc	ra,0x1
10000eee:	456080e7          	jalr	1110(ra) # 10002340 <puts>

    println!("Starting scheduler...");

    // Fault-insertion starts after the scheduler begins
    // execution of the first task
    FreeRtosUtils::start_scheduler();
10000ef2:	00005097          	auipc	ra,0x5
10000ef6:	0de080e7          	jalr	222(ra) # 10005fd0 <freertos_rust::task::FreeRtosUtils::start_scheduler>

10000efa <core::str::<impl str>::len>:
    pub const fn len(&self) -> usize {
10000efa:	1141                	addi	sp,sp,-16
10000efc:	c22e                	sw	a1,4(sp)
10000efe:	85aa                	mv	a1,a0
10000f00:	4512                	lw	a0,4(sp)
10000f02:	c42e                	sw	a1,8(sp)
10000f04:	c62a                	sw	a0,12(sp)
    }
10000f06:	0141                	addi	sp,sp,16
10000f08:	8082                	ret

10000f0a <shift_test::benchmarks::freertos::benchmarks>:
pub fn benchmarks() {
10000f0a:	1101                	addi	sp,sp,-32
10000f0c:	ce06                	sw	ra,28(sp)
10000f0e:	0068                	addi	a0,sp,12
10000f10:	c02a                	sw	a0,0(sp)
    Task::new().name("Protected tests").start(|_| {
10000f12:	00005097          	auipc	ra,0x5
10000f16:	f68080e7          	jalr	-152(ra) # 10005e7a <freertos_rust::task::Task::new>
10000f1a:	4502                	lw	a0,0(sp)
10000f1c:	1000a5b7          	lui	a1,0x1000a
10000f20:	9a058593          	addi	a1,a1,-1632 # 100099a0 <.Lanon.d83b1fb10ec631d926bcf544a4a8c5c1.0>
10000f24:	463d                	li	a2,15
10000f26:	00005097          	auipc	ra,0x5
10000f2a:	f18080e7          	jalr	-232(ra) # 10005e3e <freertos_rust::task::TaskBuilder::name>
10000f2e:	85aa                	mv	a1,a0
10000f30:	0048                	addi	a0,sp,4
10000f32:	00000097          	auipc	ra,0x0
10000f36:	5dc080e7          	jalr	1500(ra) # 1000150e <freertos_rust::task::TaskBuilder::start>
10000f3a:	4502                	lw	a0,0(sp)
    });
10000f3c:	00000097          	auipc	ra,0x0
10000f40:	5ac080e7          	jalr	1452(ra) # 100014e8 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>

    //     Ok(())
    // })
    // .expect("Tests failed to start");
}
10000f44:	40f2                	lw	ra,28(sp)
10000f46:	6105                	addi	sp,sp,32
10000f48:	8082                	ret

10000f4a <<core::result::Result<T,F> as core::ops::try_trait::FromResidual<core::result::Result<core::convert::Infallible,E>>>::from_residual>:
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
10000f4a:	1141                	addi	sp,sp,-16
10000f4c:	4505                	li	a0,1
            Err(e) => Err(From::from(e)),
10000f4e:	00a106a3          	sb	a0,13(sp)
        }
    }
10000f52:	00d14503          	lbu	a0,13(sp)
10000f56:	0141                	addi	sp,sp,16
10000f58:	8082                	ret

10000f5a <core::result::Result<T,E>::is_err>:
    pub const fn is_err(&self) -> bool {
10000f5a:	1141                	addi	sp,sp,-16
10000f5c:	c62a                	sw	a0,12(sp)
        matches!(*self, Ok(_))
10000f5e:	4108                	lw	a0,0(a0)
10000f60:	156d                	addi	a0,a0,-5
10000f62:	00a03533          	snez	a0,a0
    }
10000f66:	0141                	addi	sp,sp,16
10000f68:	8082                	ret

10000f6a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch>:
    fn branch(self) -> ControlFlow<Self::Residual, Self::Output> {
10000f6a:	1141                	addi	sp,sp,-16
10000f6c:	00a105a3          	sb	a0,11(sp)
        match self {
10000f70:	00b14503          	lbu	a0,11(sp)
10000f74:	8905                	andi	a0,a0,1
10000f76:	e511                	bnez	a0,10000f82 <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch+0x18>
10000f78:	a009                	j	10000f7a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch+0x10>
10000f7a:	4501                	li	a0,0
            Ok(v) => ControlFlow::Continue(v),
10000f7c:	00a10623          	sb	a0,12(sp)
10000f80:	a029                	j	10000f8a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch+0x20>
10000f82:	4505                	li	a0,1
            Err(e) => ControlFlow::Break(Err(e)),
10000f84:	00a10623          	sb	a0,12(sp)
10000f88:	a009                	j	10000f8a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch+0x20>
    }
10000f8a:	00c14503          	lbu	a0,12(sp)
10000f8e:	0141                	addi	sp,sp,16
10000f90:	8082                	ret

10000f92 <shift_test::checkpoint::return_to_checkpoint>:
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
10000f92:	715d                	addi	sp,sp,-80
10000f94:	c686                	sw	ra,76(sp)
10000f96:	c82e                	sw	a1,16(sp)
10000f98:	c62a                	sw	a0,12(sp)
10000f9a:	ce2a                	sw	a0,28(sp)
10000f9c:	d02e                	sw	a1,32(sp)
10000f9e:	1000a537          	lui	a0,0x1000a
10000fa2:	9af50513          	addi	a0,a0,-1617 # 100099af <.Lanon.a8f4a3ee2a3320a3b56fffd531325234.0>
10000fa6:	c42a                	sw	a0,8(sp)
10000fa8:	de2a                	sw	a0,60(sp)
10000faa:	45d9                	li	a1,22
10000fac:	c0ae                	sw	a1,64(sp)
10000fae:	c2aa                	sw	a0,68(sp)
10000fb0:	c4ae                	sw	a1,72(sp)
        puts(string.as_ptr(), string.len());
10000fb2:	00000097          	auipc	ra,0x0
10000fb6:	f48080e7          	jalr	-184(ra) # 10000efa <core::str::<impl str>::len>
10000fba:	85aa                	mv	a1,a0
10000fbc:	4522                	lw	a0,8(sp)
10000fbe:	00001097          	auipc	ra,0x1
10000fc2:	382080e7          	jalr	898(ra) # 10002340 <puts>
10000fc6:	45c2                	lw	a1,16(sp)
10000fc8:	4532                	lw	a0,12(sp)
10000fca:	d22a                	sw	a0,36(sp)
10000fcc:	d42e                	sw	a1,40(sp)
10000fce:	da2a                	sw	a0,52(sp)
10000fd0:	dc2e                	sw	a1,56(sp)
        puts(string.as_ptr(), string.len());
10000fd2:	00000097          	auipc	ra,0x0
10000fd6:	f28080e7          	jalr	-216(ra) # 10000efa <core::str::<impl str>::len>
10000fda:	85aa                	mv	a1,a0
10000fdc:	4532                	lw	a0,12(sp)
10000fde:	00001097          	auipc	ra,0x1
10000fe2:	362080e7          	jalr	866(ra) # 10002340 <puts>
10000fe6:	1000a537          	lui	a0,0x1000a
10000fea:	a0c50513          	addi	a0,a0,-1524 # 10009a0c <.Lanon.a8f4a3ee2a3320a3b56fffd531325234.5>
10000fee:	d62a                	sw	a0,44(sp)
10000ff0:	4585                	li	a1,1
10000ff2:	d82e                	sw	a1,48(sp)
        puts("\n".as_ptr(), 1);
10000ff4:	00001097          	auipc	ra,0x1
10000ff8:	34c080e7          	jalr	844(ra) # 10002340 <puts>
        freertos_rs_enter_critical();
10000ffc:	00004097          	auipc	ra,0x4
10001000:	118080e7          	jalr	280(ra) # 10005114 <freertos_rs_enter_critical>
10001004:	4532                	lw	a0,12(sp)
10001006:	45c2                	lw	a1,16(sp)
        ERROR = Some(error);
10001008:	ca2a                	sw	a0,20(sp)
1000100a:	cc2e                	sw	a1,24(sp)
1000100c:	1000d537          	lui	a0,0x1000d
10001010:	8c050513          	addi	a0,a0,-1856 # 1000c8c0 <shift_test::checkpoint::ERROR>
10001014:	c10d                	beqz	a0,10001036 <shift_test::checkpoint::return_to_checkpoint+0xa4>
10001016:	a009                	j	10001018 <shift_test::checkpoint::return_to_checkpoint+0x86>
10001018:	4652                	lw	a2,20(sp)
1000101a:	4562                	lw	a0,24(sp)
1000101c:	1000d5b7          	lui	a1,0x1000d
10001020:	8cc5a023          	sw	a2,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
10001024:	8c058593          	addi	a1,a1,-1856
10001028:	c1c8                	sw	a0,4(a1)
            addr = in(reg) CHECKPOINT.ret_addr,
1000102a:	1000d537          	lui	a0,0x1000d
1000102e:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
10001032:	e911                	bnez	a0,10001046 <shift_test::checkpoint::return_to_checkpoint+0xb4>
10001034:	a00d                	j	10001056 <shift_test::checkpoint::return_to_checkpoint+0xc4>
        ERROR = Some(error);
10001036:	1000a537          	lui	a0,0x1000a
1000103a:	9dc50513          	addi	a0,a0,-1572 # 100099dc <.Lanon.a8f4a3ee2a3320a3b56fffd531325234.2>
1000103e:	00006097          	auipc	ra,0x6
10001042:	1e6080e7          	jalr	486(ra) # 10007224 <core::panicking::panic_null_pointer_dereference>
            addr = in(reg) CHECKPOINT.ret_addr,
10001046:	1000d537          	lui	a0,0x1000d
1000104a:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000104e:	08452503          	lw	a0,132(a0)
        asm!(
10001052:	8502                	jr	a0
10001054:	0000                	unimp
            addr = in(reg) CHECKPOINT.ret_addr,
10001056:	1000a537          	lui	a0,0x1000a
1000105a:	9ec50513          	addi	a0,a0,-1556 # 100099ec <.Lanon.a8f4a3ee2a3320a3b56fffd531325234.3>
1000105e:	00006097          	auipc	ra,0x6
10001062:	1c6080e7          	jalr	454(ra) # 10007224 <core::panicking::panic_null_pointer_dereference>

10001066 <set_checkpoint>:
            in(reg) &(CHECKPOINT.ret_addr),
10001066:	1000d537          	lui	a0,0x1000d
1000106a:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000106e:	c919                	beqz	a0,10001084 <set_checkpoint+0x1e>
10001070:	a009                	j	10001072 <set_checkpoint+0xc>
        asm!(
10001072:	1000d537          	lui	a0,0x1000d
10001076:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000107a:	08450513          	addi	a0,a0,132
1000107e:	00152023          	sw	ra,0(a0)
}
10001082:	8082                	ret
            in(reg) &(CHECKPOINT.ret_addr),
10001084:	1000a537          	lui	a0,0x1000a
10001088:	9fc50513          	addi	a0,a0,-1540 # 100099fc <.Lanon.a8f4a3ee2a3320a3b56fffd531325234.4>
1000108c:	00006097          	auipc	ra,0x6
10001090:	198080e7          	jalr	408(ra) # 10007224 <core::panicking::panic_null_pointer_dereference>

10001094 <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>:
#[derive(Clone, PartialEq, Default)]
10001094:	7135                	addi	sp,sp,-160
10001096:	cf06                	sw	ra,156(sp)
10001098:	c02e                	sw	a1,0(sp)
1000109a:	c82a                	sw	a0,16(sp)
1000109c:	cd2e                	sw	a1,152(sp)
1000109e:	0828                	addi	a0,sp,24
100010a0:	c22a                	sw	a0,4(sp)
100010a2:	08000613          	li	a2,128
100010a6:	c432                	sw	a2,8(sp)
    registers: [u32; 32],
100010a8:	00008097          	auipc	ra,0x8
100010ac:	0fa080e7          	jalr	250(ra) # 100091a2 <memcpy>
100010b0:	4682                	lw	a3,0(sp)
100010b2:	4592                	lw	a1,4(sp)
100010b4:	4622                	lw	a2,8(sp)
100010b6:	4542                	lw	a0,16(sp)
    pub retries: u32,
100010b8:	0806a703          	lw	a4,128(a3)
100010bc:	c63a                	sw	a4,12(sp)
    pub ret_addr: u32,
100010be:	0846a683          	lw	a3,132(a3)
100010c2:	ca36                	sw	a3,20(sp)
#[derive(Clone, PartialEq, Default)]
100010c4:	00008097          	auipc	ra,0x8
100010c8:	0de080e7          	jalr	222(ra) # 100091a2 <memcpy>
100010cc:	4632                	lw	a2,12(sp)
100010ce:	45c2                	lw	a1,16(sp)
100010d0:	4552                	lw	a0,20(sp)
100010d2:	08c5a023          	sw	a2,128(a1)
100010d6:	08a5a223          	sw	a0,132(a1)
100010da:	40fa                	lw	ra,156(sp)
100010dc:	610d                	addi	sp,sp,160
100010de:	8082                	ret

100010e0 <core::intrinsics::write_bytes::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100010e0:	7139                	addi	sp,sp,-64
100010e2:	c42e                	sw	a1,8(sp)
100010e4:	c62a                	sw	a0,12(sp)
100010e6:	86b2                	mv	a3,a2
100010e8:	c836                	sw	a3,16(sp)
100010ea:	d62a                	sw	a0,44(sp)
100010ec:	d82e                	sw	a1,48(sp)
100010ee:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100010f2:	1000a537          	lui	a0,0x1000a
100010f6:	a3850513          	addi	a0,a0,-1480 # 10009a38 <.Lanon.214393b1c73ac54232bb3e33f53a8550.1>
100010fa:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
100010fc:	0015d513          	srli	a0,a1,0x1
10001100:	55555637          	lui	a2,0x55555
10001104:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001108:	8d71                	and	a0,a0,a2
1000110a:	8d89                	sub	a1,a1,a0
1000110c:	33333537          	lui	a0,0x33333
10001110:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001114:	00c5f533          	and	a0,a1,a2
10001118:	8189                	srli	a1,a1,0x2
1000111a:	8df1                	and	a1,a1,a2
1000111c:	952e                	add	a0,a0,a1
1000111e:	00455593          	srli	a1,a0,0x4
10001122:	952e                	add	a0,a0,a1
10001124:	0f0f15b7          	lui	a1,0xf0f1
10001128:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
1000112c:	8d6d                	and	a0,a0,a1
1000112e:	010105b7          	lui	a1,0x1010
10001132:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10001136:	02b50533          	mul	a0,a0,a1
1000113a:	8161                	srli	a0,a0,0x18
1000113c:	de2a                	sw	a0,60(sp)
1000113e:	5572                	lw	a0,60(sp)
10001140:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001142:	00b51b63          	bne	a0,a1,10001158 <core::intrinsics::write_bytes::precondition_check+0x78>
10001146:	a009                	j	10001148 <core::intrinsics::write_bytes::precondition_check+0x68>
10001148:	4532                	lw	a0,12(sp)
1000114a:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000114c:	862a                	mv	a2,a0
1000114e:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10001150:	15fd                	addi	a1,a1,-1
10001152:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001154:	cd1d                	beqz	a0,10001192 <core::intrinsics::write_bytes::precondition_check+0xb2>
10001156:	a091                	j	1000119a <core::intrinsics::write_bytes::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10001158:	1000a537          	lui	a0,0x1000a
1000115c:	a3850513          	addi	a0,a0,-1480 # 10009a38 <.Lanon.214393b1c73ac54232bb3e33f53a8550.1>
10001160:	ca2a                	sw	a0,20(sp)
10001162:	4505                	li	a0,1
10001164:	cc2a                	sw	a0,24(sp)
10001166:	10009537          	lui	a0,0x10009
1000116a:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
1000116e:	79c50513          	addi	a0,a0,1948
10001172:	4148                	lw	a0,4(a0)
10001174:	d22e                	sw	a1,36(sp)
10001176:	d42a                	sw	a0,40(sp)
10001178:	4511                	li	a0,4
1000117a:	ce2a                	sw	a0,28(sp)
1000117c:	4501                	li	a0,0
1000117e:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001180:	1000a5b7          	lui	a1,0x1000a
10001184:	b9c58593          	addi	a1,a1,-1124 # 10009b9c <.Lanon.214393b1c73ac54232bb3e33f53a8550.5>
10001188:	0848                	addi	a0,sp,20
1000118a:	00006097          	auipc	ra,0x6
1000118e:	f52080e7          	jalr	-174(ra) # 100070dc <core::panicking::panic_fmt>
10001192:	4542                	lw	a0,16(sp)
10001194:	8905                	andi	a0,a0,1
10001196:	e511                	bnez	a0,100011a2 <core::intrinsics::write_bytes::precondition_check+0xc2>
10001198:	a011                	j	1000119c <core::intrinsics::write_bytes::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
1000119a:	a029                	j	100011a4 <core::intrinsics::write_bytes::precondition_check+0xc4>
1000119c:	4512                	lw	a0,4(sp)
1000119e:	ed09                	bnez	a0,100011b8 <core::intrinsics::write_bytes::precondition_check+0xd8>
100011a0:	a011                	j	100011a4 <core::intrinsics::write_bytes::precondition_check+0xc4>
100011a2:	a819                	j	100011b8 <core::intrinsics::write_bytes::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100011a4:	1000a537          	lui	a0,0x1000a
100011a8:	a4050513          	addi	a0,a0,-1472 # 10009a40 <.Lanon.214393b1c73ac54232bb3e33f53a8550.2>
100011ac:	0e400593          	li	a1,228
100011b0:	00006097          	auipc	ra,0x6
100011b4:	fd8080e7          	jalr	-40(ra) # 10007188 <core::panicking::panic_nounwind>
            }
100011b8:	6121                	addi	sp,sp,64
100011ba:	8082                	ret

100011bc <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100011bc:	7135                	addi	sp,sp,-160
100011be:	cf06                	sw	ra,156(sp)
100011c0:	ca3a                	sw	a4,20(sp)
100011c2:	cc36                	sw	a3,24(sp)
100011c4:	ce32                	sw	a2,28(sp)
100011c6:	d02e                	sw	a1,32(sp)
100011c8:	d22a                	sw	a0,36(sp)
100011ca:	daaa                	sw	a0,116(sp)
100011cc:	dcae                	sw	a1,120(sp)
100011ce:	deb2                	sw	a2,124(sp)
100011d0:	c136                	sw	a3,128(sp)
100011d2:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100011d4:	1000a537          	lui	a0,0x1000a
100011d8:	a3850513          	addi	a0,a0,-1480 # 10009a38 <.Lanon.214393b1c73ac54232bb3e33f53a8550.1>
100011dc:	c52a                	sw	a0,136(sp)
100011de:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
100011e0:	e32d                	bnez	a4,10001242 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
100011e2:	a009                	j	100011e4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
100011e4:	4562                	lw	a0,24(sp)
100011e6:	4585                	li	a1,1
100011e8:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
100011ec:	d62a                	sw	a0,44(sp)
100011ee:	02b14603          	lbu	a2,43(sp)
100011f2:	02c109a3          	sb	a2,51(sp)
100011f6:	00155613          	srli	a2,a0,0x1
100011fa:	555556b7          	lui	a3,0x55555
100011fe:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10001202:	8e75                	and	a2,a2,a3
10001204:	40c50633          	sub	a2,a0,a2
10001208:	33333537          	lui	a0,0x33333
1000120c:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
10001210:	00d67533          	and	a0,a2,a3
10001214:	8209                	srli	a2,a2,0x2
10001216:	8e75                	and	a2,a2,a3
10001218:	9532                	add	a0,a0,a2
1000121a:	00455613          	srli	a2,a0,0x4
1000121e:	9532                	add	a0,a0,a2
10001220:	0f0f1637          	lui	a2,0xf0f1
10001224:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10001228:	8d71                	and	a0,a0,a2
1000122a:	01010637          	lui	a2,0x1010
1000122e:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10001232:	02c50533          	mul	a0,a0,a2
10001236:	8161                	srli	a0,a0,0x18
10001238:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
1000123a:	4566                	lw	a0,88(sp)
1000123c:	06b50563          	beq	a0,a1,100012a6 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10001240:	a8bd                	j	100012be <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10001242:	4562                	lw	a0,24(sp)
10001244:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10001246:	0015b593          	seqz	a1,a1
1000124a:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000124e:	d62a                	sw	a0,44(sp)
10001250:	02b14583          	lbu	a1,43(sp)
10001254:	02b109a3          	sb	a1,51(sp)
10001258:	00155593          	srli	a1,a0,0x1
1000125c:	55555637          	lui	a2,0x55555
10001260:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001264:	8df1                	and	a1,a1,a2
10001266:	40b505b3          	sub	a1,a0,a1
1000126a:	33333537          	lui	a0,0x33333
1000126e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001272:	00c5f533          	and	a0,a1,a2
10001276:	8189                	srli	a1,a1,0x2
10001278:	8df1                	and	a1,a1,a2
1000127a:	952e                	add	a0,a0,a1
1000127c:	00455593          	srli	a1,a0,0x4
10001280:	952e                	add	a0,a0,a1
10001282:	0f0f15b7          	lui	a1,0xf0f1
10001286:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
1000128a:	8d6d                	and	a0,a0,a1
1000128c:	010105b7          	lui	a1,0x1010
10001290:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10001294:	02b50533          	mul	a0,a0,a1
10001298:	8161                	srli	a0,a0,0x18
1000129a:	ccaa                	sw	a0,88(sp)
1000129c:	4566                	lw	a0,88(sp)
1000129e:	4585                	li	a1,1
100012a0:	04b50f63          	beq	a0,a1,100012fe <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100012a4:	a829                	j	100012be <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100012a6:	4562                	lw	a0,24(sp)
100012a8:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100012aa:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100012ac:	157d                	addi	a0,a0,-1
100012ae:	caaa                	sw	a0,84(sp)
100012b0:	4546                	lw	a0,80(sp)
100012b2:	45d6                	lw	a1,84(sp)
100012b4:	8d6d                	and	a0,a0,a1
100012b6:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100012b8:	4536                	lw	a0,76(sp)
100012ba:	cd1d                	beqz	a0,100012f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
100012bc:	a83d                	j	100012fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
100012be:	1000a537          	lui	a0,0x1000a
100012c2:	a3850513          	addi	a0,a0,-1480 # 10009a38 <.Lanon.214393b1c73ac54232bb3e33f53a8550.1>
100012c6:	da2a                	sw	a0,52(sp)
100012c8:	4505                	li	a0,1
100012ca:	dc2a                	sw	a0,56(sp)
100012cc:	10009537          	lui	a0,0x10009
100012d0:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
100012d4:	79c50513          	addi	a0,a0,1948
100012d8:	4148                	lw	a0,4(a0)
100012da:	c2ae                	sw	a1,68(sp)
100012dc:	c4aa                	sw	a0,72(sp)
100012de:	4511                	li	a0,4
100012e0:	de2a                	sw	a0,60(sp)
100012e2:	4501                	li	a0,0
100012e4:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100012e6:	1000a5b7          	lui	a1,0x1000a
100012ea:	b9c58593          	addi	a1,a1,-1124 # 10009b9c <.Lanon.214393b1c73ac54232bb3e33f53a8550.5>
100012ee:	1848                	addi	a0,sp,52
100012f0:	00006097          	auipc	ra,0x6
100012f4:	dec080e7          	jalr	-532(ra) # 100070dc <core::panicking::panic_fmt>
100012f8:	a011                	j	100012fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
100012fa:	a035                	j	10001326 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
100012fc:	a035                	j	10001328 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
100012fe:	4562                	lw	a0,24(sp)
10001300:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001302:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10001304:	157d                	addi	a0,a0,-1
10001306:	caaa                	sw	a0,84(sp)
10001308:	4546                	lw	a0,80(sp)
1000130a:	45d6                	lw	a1,84(sp)
1000130c:	8d6d                	and	a0,a0,a1
1000130e:	c6aa                	sw	a0,76(sp)
10001310:	4536                	lw	a0,76(sp)
10001312:	f565                	bnez	a0,100012fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10001314:	a009                	j	10001316 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10001316:	03314503          	lbu	a0,51(sp)
1000131a:	8905                	andi	a0,a0,1
1000131c:	f165                	bnez	a0,100012fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000131e:	a009                	j	10001320 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10001320:	4546                	lw	a0,80(sp)
10001322:	e119                	bnez	a0,10001328 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10001324:	a009                	j	10001326 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10001326:	a0ed                	j	10001410 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10001328:	4562                	lw	a0,24(sp)
1000132a:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
1000132c:	c92e                	sw	a1,144(sp)
1000132e:	02b14583          	lbu	a1,43(sp)
10001332:	c82e                	sw	a1,16(sp)
10001334:	08b10ba3          	sb	a1,151(sp)
10001338:	00155593          	srli	a1,a0,0x1
1000133c:	55555637          	lui	a2,0x55555
10001340:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10001344:	8df1                	and	a1,a1,a2
10001346:	40b505b3          	sub	a1,a0,a1
1000134a:	33333537          	lui	a0,0x33333
1000134e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001352:	00c5f533          	and	a0,a1,a2
10001356:	8189                	srli	a1,a1,0x2
10001358:	8df1                	and	a1,a1,a2
1000135a:	952e                	add	a0,a0,a1
1000135c:	00455593          	srli	a1,a0,0x4
10001360:	952e                	add	a0,a0,a1
10001362:	0f0f15b7          	lui	a1,0xf0f1
10001366:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
1000136a:	8d6d                	and	a0,a0,a1
1000136c:	010105b7          	lui	a1,0x1010
10001370:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10001374:	02b50533          	mul	a0,a0,a1
10001378:	8161                	srli	a0,a0,0x18
1000137a:	cd2a                	sw	a0,152(sp)
1000137c:	456a                	lw	a0,152(sp)
1000137e:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001380:	00b51a63          	bne	a0,a1,10001394 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10001384:	a009                	j	10001386 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10001386:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001388:	85aa                	mv	a1,a0
1000138a:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
1000138c:	45d6                	lw	a1,84(sp)
1000138e:	8d6d                	and	a0,a0,a1
10001390:	cd1d                	beqz	a0,100013ce <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10001392:	a091                	j	100013d6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10001394:	1000a537          	lui	a0,0x1000a
10001398:	a3850513          	addi	a0,a0,-1480 # 10009a38 <.Lanon.214393b1c73ac54232bb3e33f53a8550.1>
1000139c:	ceaa                	sw	a0,92(sp)
1000139e:	4505                	li	a0,1
100013a0:	d0aa                	sw	a0,96(sp)
100013a2:	10009537          	lui	a0,0x10009
100013a6:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
100013aa:	79c50513          	addi	a0,a0,1948
100013ae:	4148                	lw	a0,4(a0)
100013b0:	d6ae                	sw	a1,108(sp)
100013b2:	d8aa                	sw	a0,112(sp)
100013b4:	4511                	li	a0,4
100013b6:	d2aa                	sw	a0,100(sp)
100013b8:	4501                	li	a0,0
100013ba:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100013bc:	1000a5b7          	lui	a1,0x1000a
100013c0:	b9c58593          	addi	a1,a1,-1124 # 10009b9c <.Lanon.214393b1c73ac54232bb3e33f53a8550.5>
100013c4:	08e8                	addi	a0,sp,92
100013c6:	00006097          	auipc	ra,0x6
100013ca:	d16080e7          	jalr	-746(ra) # 100070dc <core::panicking::panic_fmt>
100013ce:	4542                	lw	a0,16(sp)
100013d0:	8905                	andi	a0,a0,1
100013d2:	e511                	bnez	a0,100013de <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
100013d4:	a011                	j	100013d8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
100013d6:	a029                	j	100013e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100013d8:	4532                	lw	a0,12(sp)
100013da:	e501                	bnez	a0,100013e2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100013dc:	a011                	j	100013e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100013de:	a011                	j	100013e2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100013e0:	a805                	j	10001410 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100013e2:	46d2                	lw	a3,20(sp)
100013e4:	4672                	lw	a2,28(sp)
100013e6:	5582                	lw	a1,32(sp)
100013e8:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
100013ea:	00001097          	auipc	ra,0x1
100013ee:	85e080e7          	jalr	-1954(ra) # 10001c48 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
100013f2:	ed01                	bnez	a0,1000140a <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
100013f4:	a009                	j	100013f6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100013f6:	1000a537          	lui	a0,0x1000a
100013fa:	bac50513          	addi	a0,a0,-1108 # 10009bac <.Lanon.214393b1c73ac54232bb3e33f53a8550.6>
100013fe:	11b00593          	li	a1,283
10001402:	00006097          	auipc	ra,0x6
10001406:	d86080e7          	jalr	-634(ra) # 10007188 <core::panicking::panic_nounwind>
            }
1000140a:	40fa                	lw	ra,156(sp)
1000140c:	610d                	addi	sp,sp,160
1000140e:	8082                	ret
10001410:	b7dd                	j	100013f6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10001412 <_setup_interrupts>:
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
10001412:	00001517          	auipc	a0,0x1
10001416:	e8e50513          	addi	a0,a0,-370 # 100022a0 <vector_table>
1000141a:	00156513          	ori	a0,a0,1
1000141e:	30551073          	csrw	mtvec,a0
    }
}
10001422:	8082                	ret

10001424 <freertos_risc_v_application_exception_handler>:

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn freertos_exception_handler() -> ! {
    unsafe {
        asm!("j _start_trap", options(noreturn));
10001424:	d5dfe06f          	j	10000180 <_start_trap>
	...

1000142a <_pre_init_trap>:

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn));
1000142a:	100000b7          	lui	ra,0x10000
1000142e:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

10001434 <pre_exception_handler>:
}

#[unsafe(export_name = "pre_exception_handler")]
pub unsafe extern "Rust" fn pre_exception_handler() -> ! {
    unsafe {
        asm!(
10001434:	34202573          	csrr	a0,mcause
10001438:	341025f3          	csrr	a1,mepc
1000143c:	42ad                	li	t0,11
1000143e:	00550463          	beq	a0,t0,10001446 <pre_exception_handler+0x12>
10001442:	0200006f          	j	10001462 <non_ecall_exception>
10001446:	3ff0006f          	j	10002044 <freertos_risc_v_exception_handler>
	...

1000144c <restart_program>:
fn exception_during_exception() -> ! {
    exit_with_message("Exception happened while handling another exception")
}

#[unsafe(no_mangle)]
fn restart_program() -> ! {
1000144c:	1141                	addi	sp,sp,-16
1000144e:	c606                	sw	ra,12(sp)
    unsafe {
        vPortHeapResetState();
10001450:	00001097          	auipc	ra,0x1
10001454:	462080e7          	jalr	1122(ra) # 100028b2 <vPortHeapResetState>
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
10001458:	100000b7          	lui	ra,0x10000
1000145c:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

10001462 <non_ecall_exception>:
        {
            exit(1);
        }

        // Crash before first checkpoint was set, restart or end program
        if unsafe { CHECKPOINT.ret_addr } == 0 {
10001462:	1000d537          	lui	a0,0x1000d
10001466:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000146a:	c911                	beqz	a0,1000147e <non_ecall_exception+0x1c>
1000146c:	a009                	j	1000146e <non_ecall_exception+0xc>
1000146e:	1000d537          	lui	a0,0x1000d
10001472:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
10001476:	08452503          	lw	a0,132(a0)
1000147a:	c911                	beqz	a0,1000148e <non_ecall_exception+0x2c>
1000147c:	a831                	j	10001498 <non_ecall_exception+0x36>
1000147e:	1000a537          	lui	a0,0x1000a
10001482:	ce050513          	addi	a0,a0,-800 # 10009ce0 <.Lanon.ab0865193b4dda73e93152ccebf92108.2>
10001486:	00006097          	auipc	ra,0x6
1000148a:	d9e080e7          	jalr	-610(ra) # 10007224 <core::panicking::panic_null_pointer_dereference>
            asm!("call restart_program", options(noreturn))
1000148e:	00000097          	auipc	ra,0x0
10001492:	fbe080e7          	jalr	-66(ra) # 1000144c <restart_program>
10001496:	0000                	unimp
        };

        // Restore SP before returning to checkpoint
        asm!(
10001498:	1000d2b7          	lui	t0,0x1000d
1000149c:	82c28293          	addi	t0,t0,-2004 # 1000c82c <CHECKPOINT>
100014a0:	0082a103          	lw	sp,8(t0)
            "addi  t0, t0, %lo(CHECKPOINT)",
            "lw x2,   8(t0)",
        );
    }
    // a0 and a1 are set to mcause and mepc respectively
    unsafe { return_to_checkpoint("exception") }
100014a4:	1000a537          	lui	a0,0x1000a
100014a8:	cf050513          	addi	a0,a0,-784 # 10009cf0 <.Lanon.ab0865193b4dda73e93152ccebf92108.3>
100014ac:	45a5                	li	a1,9
100014ae:	00000097          	auipc	ra,0x0
100014b2:	ae4080e7          	jalr	-1308(ra) # 10000f92 <shift_test::checkpoint::return_to_checkpoint>

100014b6 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output;
100014b6:	1141                	addi	sp,sp,-16
100014b8:	c606                	sw	ra,12(sp)
100014ba:	c22e                	sw	a1,4(sp)
100014bc:	c42a                	sw	a0,8(sp)
100014be:	4512                	lw	a0,4(sp)
100014c0:	fffff097          	auipc	ra,0xfffff
100014c4:	ff4080e7          	jalr	-12(ra) # 100004b4 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>
100014c8:	40b2                	lw	ra,12(sp)
100014ca:	0141                	addi	sp,sp,16
100014cc:	8082                	ret

100014ce <core::ops::function::FnOnce::call_once>:
100014ce:	1141                	addi	sp,sp,-16
100014d0:	c606                	sw	ra,12(sp)
100014d2:	c02e                	sw	a1,0(sp)
100014d4:	c232                	sw	a2,4(sp)
100014d6:	4582                	lw	a1,0(sp)
100014d8:	4612                	lw	a2,4(sp)
100014da:	fffff097          	auipc	ra,0xfffff
100014de:	e5e080e7          	jalr	-418(ra) # 10000338 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
100014e2:	40b2                	lw	ra,12(sp)
100014e4:	0141                	addi	sp,sp,16
100014e6:	8082                	ret

100014e8 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
100014e8:	1141                	addi	sp,sp,-16
100014ea:	c606                	sw	ra,12(sp)
100014ec:	c42a                	sw	a0,8(sp)
100014ee:	00005097          	auipc	ra,0x5
100014f2:	dea080e7          	jalr	-534(ra) # 100062d8 <core::ptr::drop_in_place<alloc::string::String>>
100014f6:	40b2                	lw	ra,12(sp)
100014f8:	0141                	addi	sp,sp,16
100014fa:	8082                	ret

100014fc <shift_test::utils::time::cycles>:
unsafe extern "C" {
    fn get_cycles() -> u64;
}

pub fn cycles() -> u64 {
100014fc:	1141                	addi	sp,sp,-16
100014fe:	c606                	sw	ra,12(sp)
    unsafe { get_cycles() }
10001500:	00001097          	auipc	ra,0x1
10001504:	e92080e7          	jalr	-366(ra) # 10002392 <get_cycles>
}
10001508:	40b2                	lw	ra,12(sp)
1000150a:	0141                	addi	sp,sp,16
1000150c:	8082                	ret

1000150e <freertos_rust::task::TaskBuilder::start>:
        self.task_priority = priority;
        self
    }

    /// Start a new task that can't return a value.
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
1000150e:	1101                	addi	sp,sp,-32
10001510:	ce06                	sw	ra,28(sp)
10001512:	c42e                	sw	a1,8(sp)
10001514:	85aa                	mv	a1,a0
10001516:	4522                	lw	a0,8(sp)
10001518:	c62e                	sw	a1,12(sp)
1000151a:	ca2a                	sw	a0,20(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        Task::spawn(
            &self.task_name,
1000151c:	fffff097          	auipc	ra,0xfffff
10001520:	e08080e7          	jalr	-504(ra) # 10000324 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001524:	4722                	lw	a4,8(sp)
10001526:	862a                	mv	a2,a0
10001528:	4532                	lw	a0,12(sp)
1000152a:	c832                	sw	a2,16(sp)
1000152c:	862e                	mv	a2,a1
1000152e:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
10001530:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
10001534:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
10001538:	00000097          	auipc	ra,0x0
1000153c:	00e080e7          	jalr	14(ra) # 10001546 <freertos_rust::task::Task::spawn>
            func,
        )
    }
10001540:	40f2                	lw	ra,28(sp)
10001542:	6105                	addi	sp,sp,32
10001544:	8082                	ret

10001546 <freertos_rust::task::Task::spawn>:
        }

        Ok(Task { task_handle })
    }

    fn spawn<F>(
10001546:	7179                	addi	sp,sp,-48
10001548:	d606                	sw	ra,44(sp)
1000154a:	cc3a                	sw	a4,24(sp)
1000154c:	ca36                	sw	a3,20(sp)
1000154e:	c832                	sw	a2,16(sp)
10001550:	c62e                	sw	a1,12(sp)
10001552:	ce2a                	sw	a0,28(sp)
10001554:	d02e                	sw	a1,32(sp)
10001556:	d232                	sw	a2,36(sp)
10001558:	02d11423          	sh	a3,40(sp)
1000155c:	02e10523          	sb	a4,42(sp)
10001560:	4501                	li	a0,0
10001562:	4585                	li	a1,1
    #[stable(feature = "rust1", since = "1.0.0")]
    #[must_use]
    #[rustc_diagnostic_item = "box_new"]
    #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
    pub fn new(x: T) -> Self {
        return box_new(x);
10001564:	fffff097          	auipc	ra,0xfffff
10001568:	682080e7          	jalr	1666(ra) # 10000be6 <alloc::alloc::exchange_malloc>
1000156c:	46b2                	lw	a3,12(sp)
1000156e:	4742                	lw	a4,16(sp)
10001570:	47d2                	lw	a5,20(sp)
10001572:	4862                	lw	a6,24(sp)
10001574:	85aa                	mv	a1,a0
10001576:	4572                	lw	a0,28(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        unsafe {
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
10001578:	1000a637          	lui	a2,0x1000a
1000157c:	cfc60613          	addi	a2,a2,-772 # 10009cfc <.Lanon.db038e39b13a6c91a92e20c8a3c8f620.0>
10001580:	00005097          	auipc	ra,0x5
10001584:	93e080e7          	jalr	-1730(ra) # 10005ebe <freertos_rust::task::Task::spawn_inner>
        }
    }
10001588:	50b2                	lw	ra,44(sp)
1000158a:	6145                	addi	sp,sp,48
1000158c:	8082                	ret

1000158e <shift_test::benchmarks::prot::fib::cfc::fib_dupl>:
    pub fn fib_dupl(n: u32) -> Result<u32, ()> {
1000158e:	7139                	addi	sp,sp,-64
10001590:	de06                	sw	ra,60(sp)
10001592:	85aa                	mv	a1,a0
10001594:	dc2e                	sw	a1,56(sp)
10001596:	4501                	li	a0,0
        let mut a1 = 0;
10001598:	c82a                	sw	a0,16(sp)
        let mut a2 = 0;
1000159a:	ca2a                	sw	a0,20(sp)
1000159c:	4605                	li	a2,1
        let mut b1 = 1;
1000159e:	cc32                	sw	a2,24(sp)
        let mut b2 = 1;
100015a0:	ce32                	sw	a2,28(sp)
        let mut tmp1 = 0;
100015a2:	d02a                	sw	a0,32(sp)
        let mut tmp2 = 0;
100015a4:	d22a                	sw	a0,36(sp)
        for _ in 0..n {
100015a6:	00001097          	auipc	ra,0x1
100015aa:	888080e7          	jalr	-1912(ra) # 10001e2e <<I as core::iter::traits::collect::IntoIterator>::into_iter>
100015ae:	d42a                	sw	a0,40(sp)
100015b0:	d62e                	sw	a1,44(sp)
100015b2:	a009                	j	100015b4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x26>
100015b4:	1028                	addi	a0,sp,40
100015b6:	00001097          	auipc	ra,0x1
100015ba:	864080e7          	jalr	-1948(ra) # 10001e1a <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
100015be:	d82a                	sw	a0,48(sp)
100015c0:	da2e                	sw	a1,52(sp)
100015c2:	5542                	lw	a0,48(sp)
100015c4:	e519                	bnez	a0,100015d2 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x44>
100015c6:	a009                	j	100015c8 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x3a>
        Ok(a1)
100015c8:	4542                	lw	a0,16(sp)
100015ca:	c62a                	sw	a0,12(sp)
100015cc:	4501                	li	a0,0
100015ce:	c42a                	sw	a0,8(sp)
    }
100015d0:	a811                	j	100015e4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x56>
            tmp1 = a1;
100015d2:	4542                	lw	a0,16(sp)
100015d4:	d02a                	sw	a0,32(sp)
            tmp2 = a1;
100015d6:	4542                	lw	a0,16(sp)
100015d8:	d22a                	sw	a0,36(sp)
            if tmp1 != tmp2 {
100015da:	5502                	lw	a0,32(sp)
100015dc:	5592                	lw	a1,36(sp)
100015de:	02b51163          	bne	a0,a1,10001600 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x72>
100015e2:	a031                	j	100015ee <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x60>
    }
100015e4:	4522                	lw	a0,8(sp)
100015e6:	45b2                	lw	a1,12(sp)
100015e8:	50f2                	lw	ra,60(sp)
100015ea:	6121                	addi	sp,sp,64
100015ec:	8082                	ret
            a1 = b1;
100015ee:	4562                	lw	a0,24(sp)
100015f0:	c82a                	sw	a0,16(sp)
            a2 = b1;
100015f2:	4562                	lw	a0,24(sp)
100015f4:	ca2a                	sw	a0,20(sp)
            if a1 != b2 {
100015f6:	4542                	lw	a0,16(sp)
100015f8:	45f2                	lw	a1,28(sp)
100015fa:	02b51363          	bne	a0,a1,10001620 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x92>
100015fe:	a021                	j	10001606 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x78>
10001600:	4505                	li	a0,1
                return Err(());
10001602:	c42a                	sw	a0,8(sp)
10001604:	b7c5                	j	100015e4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x56>
            b1 += tmp1;
10001606:	5582                	lw	a1,32(sp)
10001608:	4562                	lw	a0,24(sp)
1000160a:	952e                	add	a0,a0,a1
1000160c:	cc2a                	sw	a0,24(sp)
            b2 += tmp1;
1000160e:	5582                	lw	a1,32(sp)
10001610:	4572                	lw	a0,28(sp)
10001612:	952e                	add	a0,a0,a1
10001614:	ce2a                	sw	a0,28(sp)
            if b1 != b2 {
10001616:	4562                	lw	a0,24(sp)
10001618:	45f2                	lw	a1,28(sp)
1000161a:	00b51663          	bne	a0,a1,10001626 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x98>
1000161e:	bf59                	j	100015b4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x26>
10001620:	4505                	li	a0,1
                return Err(());
10001622:	c42a                	sw	a0,8(sp)
10001624:	b7c1                	j	100015e4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x56>
10001626:	4505                	li	a0,1
                return Err(());
10001628:	c42a                	sw	a0,8(sp)
1000162a:	bf6d                	j	100015e4 <shift_test::benchmarks::prot::fib::cfc::fib_dupl+0x56>

1000162c <shift_test::benchmarks::prot::fib::cfc::test>:
    pub fn test() {
1000162c:	df010113          	addi	sp,sp,-528
10001630:	20112623          	sw	ra,524(sp)
10001634:	1000a537          	lui	a0,0x1000a
10001638:	d3c50513          	addi	a0,a0,-708 # 10009d3c <.Lanon.db038e39b13a6c91a92e20c8a3c8f620.0+0x40>
1000163c:	d82a                	sw	a0,48(sp)
1000163e:	16a12c23          	sw	a0,376(sp)
10001642:	45c1                	li	a1,16
10001644:	16b12e23          	sw	a1,380(sp)
10001648:	18a12423          	sw	a0,392(sp)
1000164c:	18b12623          	sw	a1,396(sp)
        puts(string.as_ptr(), string.len());
10001650:	00000097          	auipc	ra,0x0
10001654:	8aa080e7          	jalr	-1878(ra) # 10000efa <core::str::<impl str>::len>
10001658:	85aa                	mv	a1,a0
1000165a:	5542                	lw	a0,48(sp)
1000165c:	00001097          	auipc	ra,0x1
10001660:	ce4080e7          	jalr	-796(ra) # 10002340 <puts>
10001664:	1000a537          	lui	a0,0x1000a
10001668:	d7550513          	addi	a0,a0,-651 # 10009d75 <.Lanon.2236b58b2703756a7e47df1884040e30.11>
1000166c:	18a12023          	sw	a0,384(sp)
10001670:	4585                	li	a1,1
10001672:	18b12223          	sw	a1,388(sp)
        puts("\n".as_ptr(), 1);
10001676:	00001097          	auipc	ra,0x1
1000167a:	cca080e7          	jalr	-822(ra) # 10002340 <puts>
1000167e:	4501                	li	a0,0
10001680:	1aa12823          	sw	a0,432(sp)
10001684:	1b0c                	addi	a1,sp,432
10001686:	1cb12623          	sw	a1,460(sp)
            $(
                #[stable(feature = "rust1", since = "1.0.0")]
                impl Clone for $t {
                    #[inline(always)]
                    fn clone(&self) -> Self {
                        *self
1000168a:	1b012603          	lw	a2,432(sp)
}

impl<T: Clone + PartialEq> MultiVar<T> {
    #[inline(always)]
    pub fn new(var: T) -> Self {
        let copy1 = var.clone();
1000168e:	1cc12023          	sw	a2,448(sp)
10001692:	1cb12423          	sw	a1,456(sp)
10001696:	1b012583          	lw	a1,432(sp)
        let copy2 = var.clone();
1000169a:	1cb12223          	sw	a1,452(sp)
        Self {
            vars: [var, copy1, copy2],
1000169e:	1b012683          	lw	a3,432(sp)
100016a2:	1ad12a23          	sw	a3,436(sp)
100016a6:	1ac12c23          	sw	a2,440(sp)
100016aa:	1ab12e23          	sw	a1,444(sp)
        Self {
100016ae:	1bc12583          	lw	a1,444(sp)
100016b2:	de2e                	sw	a1,60(sp)
100016b4:	1b812583          	lw	a1,440(sp)
100016b8:	dc2e                	sw	a1,56(sp)
100016ba:	1b412583          	lw	a1,436(sp)
100016be:	da2e                	sw	a1,52(sp)
100016c0:	18a12823          	sw	a0,400(sp)
100016c4:	0b08                	addi	a0,sp,400
100016c6:	1aa12623          	sw	a0,428(sp)
100016ca:	19012583          	lw	a1,400(sp)
        let copy1 = var.clone();
100016ce:	1ab12023          	sw	a1,416(sp)
100016d2:	1aa12423          	sw	a0,424(sp)
100016d6:	19012503          	lw	a0,400(sp)
        let copy2 = var.clone();
100016da:	1aa12223          	sw	a0,420(sp)
            vars: [var, copy1, copy2],
100016de:	19012603          	lw	a2,400(sp)
100016e2:	18c12a23          	sw	a2,404(sp)
100016e6:	18b12c23          	sw	a1,408(sp)
100016ea:	18a12e23          	sw	a0,412(sp)
        Self {
100016ee:	19c12503          	lw	a0,412(sp)
100016f2:	c4aa                	sw	a0,72(sp)
100016f4:	19812503          	lw	a0,408(sp)
100016f8:	c2aa                	sw	a0,68(sp)
100016fa:	19412503          	lw	a0,404(sp)
100016fe:	c0aa                	sw	a0,64(sp)
        let mut ind = MultiVar::new(0);
10001700:	a009                	j	10001702 <shift_test::benchmarks::prot::fib::cfc::test+0xd6>
10001702:	0088                	addi	a0,sp,64
        while *ind < 15 {
10001704:	00001097          	auipc	ra,0x1
10001708:	86e080e7          	jalr	-1938(ra) # 10001f72 <<shift_test::vars::repeat_modification::MultiVar<T> as core::ops::deref::Deref>::deref>
1000170c:	4108                	lw	a0,0(a0)
1000170e:	45bd                	li	a1,15
10001710:	00b56e63          	bltu	a0,a1,1000172c <shift_test::benchmarks::prot::fib::cfc::test+0x100>
10001714:	a009                	j	10001716 <shift_test::benchmarks::prot::fib::cfc::test+0xea>
10001716:	1848                	addi	a0,sp,52
        }

        bench_assert_eq!(*sum, 986);
10001718:	00001097          	auipc	ra,0x1
1000171c:	85a080e7          	jalr	-1958(ra) # 10001f72 <<shift_test::vars::repeat_modification::MultiVar<T> as core::ops::deref::Deref>::deref>
10001720:	4108                	lw	a0,0(a0)
10001722:	3da00593          	li	a1,986
#[macro_export]
macro_rules! bench_assert_eq {
    ($left:expr, $right:expr) => {
        if $left != $right {
10001726:	30b50863          	beq	a0,a1,10001a36 <shift_test::benchmarks::prot::fib::cfc::test+0x40a>
1000172a:	a685                	j	10001a8a <shift_test::benchmarks::prot::fib::cfc::test+0x45e>
1000172c:	0088                	addi	a0,sp,64
1000172e:	ceaa                	sw	a0,92(sp)
10001730:	4509                	li	a0,2
10001732:	12a12823          	sw	a0,304(sp)
10001736:	4501                	li	a0,0
10001738:	d62a                	sw	a0,44(sp)
        let last_checkpoint = unsafe {
1000173a:	12a107a3          	sb	a0,303(sp)
            freertos_rs_enter_critical();
1000173e:	00004097          	auipc	ra,0x4
10001742:	9d6080e7          	jalr	-1578(ra) # 10005114 <freertos_rs_enter_critical>
            CHECKPOINT.clone()
10001746:	1000d5b7          	lui	a1,0x1000d
1000174a:	82c58593          	addi	a1,a1,-2004 # 1000c82c <CHECKPOINT>
1000174e:	1088                	addi	a0,sp,96
10001750:	00000097          	auipc	ra,0x0
10001754:	944080e7          	jalr	-1724(ra) # 10001094 <<shift_test::checkpoint::Checkpoint as core::clone::Clone>::clone>
10001758:	5532                	lw	a0,44(sp)
        let mut retries = 0;
1000175a:	d5aa                	sw	a0,232(sp)
        let result = loop {
1000175c:	a009                	j	1000175e <shift_test::benchmarks::prot::fib::cfc::test+0x132>
            if retries == max_retries + 1 {
1000175e:	552e                	lw	a0,232(sp)
10001760:	458d                	li	a1,3
10001762:	1ab50763          	beq	a0,a1,10001910 <shift_test::benchmarks::prot::fib::cfc::test+0x2e4>
10001766:	a009                	j	10001768 <shift_test::benchmarks::prot::fib::cfc::test+0x13c>
10001768:	08e8                	addi	a0,sp,92
1000176a:	12a12c23          	sw	a0,312(sp)
1000176e:	4501                	li	a0,0
            ERROR = None;
10001770:	12a12e23          	sw	a0,316(sp)
10001774:	13c12503          	lw	a0,316(sp)
10001778:	14012603          	lw	a2,320(sp)
1000177c:	1000d5b7          	lui	a1,0x1000d
10001780:	8ca5a023          	sw	a0,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
10001784:	8c058513          	addi	a0,a1,-1856
10001788:	c150                	sw	a2,4(a0)
            asm!(
1000178a:	1000d2b7          	lui	t0,0x1000d
1000178e:	82c28293          	addi	t0,t0,-2004 # 1000c82c <CHECKPOINT>
10001792:	0012a223          	sw	ra,4(t0)
10001796:	0022a423          	sw	sp,8(t0)
1000179a:	0032a623          	sw	gp,12(t0)
1000179e:	0042a823          	sw	tp,16(t0)
100017a2:	0052aa23          	sw	t0,20(t0)
100017a6:	0062ac23          	sw	t1,24(t0)
100017aa:	0072ae23          	sw	t2,28(t0)
100017ae:	0282a023          	sw	s0,32(t0)
100017b2:	0292a223          	sw	s1,36(t0)
100017b6:	02a2a423          	sw	a0,40(t0)
100017ba:	02b2a623          	sw	a1,44(t0)
100017be:	02c2a823          	sw	a2,48(t0)
100017c2:	02d2aa23          	sw	a3,52(t0)
100017c6:	02e2ac23          	sw	a4,56(t0)
100017ca:	02f2ae23          	sw	a5,60(t0)
100017ce:	0502a023          	sw	a6,64(t0)
100017d2:	0512a223          	sw	a7,68(t0)
100017d6:	0522a423          	sw	s2,72(t0)
100017da:	0532a623          	sw	s3,76(t0)
100017de:	0542a823          	sw	s4,80(t0)
100017e2:	0552aa23          	sw	s5,84(t0)
100017e6:	0562ac23          	sw	s6,88(t0)
100017ea:	0572ae23          	sw	s7,92(t0)
100017ee:	0782a023          	sw	s8,96(t0)
100017f2:	0792a223          	sw	s9,100(t0)
100017f6:	07a2a423          	sw	s10,104(t0)
100017fa:	07b2a623          	sw	s11,108(t0)
100017fe:	07c2a823          	sw	t3,112(t0)
10001802:	07d2aa23          	sw	t4,116(t0)
10001806:	07e2ac23          	sw	t5,120(t0)
1000180a:	07f2ae23          	sw	t6,124(t0)
1000180e:	00000097          	auipc	ra,0x0
10001812:	858080e7          	jalr	-1960(ra) # 10001066 <set_checkpoint>
10001816:	1000d2b7          	lui	t0,0x1000d
1000181a:	82c28293          	addi	t0,t0,-2004 # 1000c82c <CHECKPOINT>
1000181e:	0042a083          	lw	ra,4(t0)
10001822:	0082a103          	lw	sp,8(t0)
10001826:	00c2a183          	lw	gp,12(t0)
1000182a:	0102a203          	lw	tp,16(t0)
1000182e:	0142a283          	lw	t0,20(t0)
10001832:	0182a303          	lw	t1,24(t0)
10001836:	01c2a383          	lw	t2,28(t0)
1000183a:	0202a403          	lw	s0,32(t0)
1000183e:	0242a483          	lw	s1,36(t0)
10001842:	0282a503          	lw	a0,40(t0)
10001846:	02c2a583          	lw	a1,44(t0)
1000184a:	0302a603          	lw	a2,48(t0)
1000184e:	0342a683          	lw	a3,52(t0)
10001852:	0382a703          	lw	a4,56(t0)
10001856:	03c2a783          	lw	a5,60(t0)
1000185a:	0402a803          	lw	a6,64(t0)
1000185e:	0442a883          	lw	a7,68(t0)
10001862:	0482a903          	lw	s2,72(t0)
10001866:	04c2a983          	lw	s3,76(t0)
1000186a:	0502aa03          	lw	s4,80(t0)
1000186e:	0542aa83          	lw	s5,84(t0)
10001872:	0582ab03          	lw	s6,88(t0)
10001876:	05c2ab83          	lw	s7,92(t0)
1000187a:	0602ac03          	lw	s8,96(t0)
1000187e:	0642ac83          	lw	s9,100(t0)
10001882:	0682ad03          	lw	s10,104(t0)
10001886:	06c2ad83          	lw	s11,108(t0)
1000188a:	0702ae03          	lw	t3,112(t0)
1000188e:	0742ae83          	lw	t4,116(t0)
10001892:	0782af03          	lw	t5,120(t0)
10001896:	07c2af83          	lw	t6,124(t0)
        if let Some(msg) = unsafe { ERROR } {
1000189a:	8c05a583          	lw	a1,-1856(a1)
1000189e:	4148                	lw	a0,4(a0)
100018a0:	14b12223          	sw	a1,324(sp)
100018a4:	14a12423          	sw	a0,328(sp)
100018a8:	14412503          	lw	a0,324(sp)
100018ac:	cd15                	beqz	a0,100018e8 <shift_test::benchmarks::prot::fib::cfc::test+0x2bc>
100018ae:	a009                	j	100018b0 <shift_test::benchmarks::prot::fib::cfc::test+0x284>
100018b0:	14412583          	lw	a1,324(sp)
100018b4:	14812503          	lw	a0,328(sp)
100018b8:	14b12c23          	sw	a1,344(sp)
100018bc:	14a12e23          	sw	a0,348(sp)
            Err(Error::Message(msg))
100018c0:	14b12823          	sw	a1,336(sp)
100018c4:	14a12a23          	sw	a0,340(sp)
100018c8:	4501                	li	a0,0
100018ca:	14a12623          	sw	a0,332(sp)
100018ce:	15412503          	lw	a0,340(sp)
100018d2:	10a12a23          	sw	a0,276(sp)
100018d6:	15012503          	lw	a0,336(sp)
100018da:	10a12823          	sw	a0,272(sp)
100018de:	14c12503          	lw	a0,332(sp)
100018e2:	10a12623          	sw	a0,268(sp)
        if let Some(msg) = unsafe { ERROR } {
100018e6:	a821                	j	100018fe <shift_test::benchmarks::prot::fib::cfc::test+0x2d2>
                freertos_rs_exit_critical();
100018e8:	00004097          	auipc	ra,0x4
100018ec:	856080e7          	jalr	-1962(ra) # 1000513e <freertos_rs_exit_critical>
100018f0:	0268                	addi	a0,sp,268
100018f2:	1a2c                	addi	a1,sp,312
            func()
100018f4:	fffff097          	auipc	ra,0xfffff
100018f8:	972080e7          	jalr	-1678(ra) # 10000266 <core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut>
100018fc:	a009                	j	100018fe <shift_test::benchmarks::prot::fib::cfc::test+0x2d2>
100018fe:	4505                	li	a0,1
            match wrapper(&mut func) {
10001900:	12a107a3          	sb	a0,303(sp)
10001904:	10c12503          	lw	a0,268(sp)
10001908:	4595                	li	a1,5
1000190a:	04b50e63          	beq	a0,a1,10001966 <shift_test::benchmarks::prot::fib::cfc::test+0x33a>
1000190e:	a0c9                	j	100019d0 <shift_test::benchmarks::prot::fib::cfc::test+0x3a4>
10001910:	4501                	li	a0,0
                    ERROR = None;
10001912:	ddaa                	sw	a0,248(sp)
10001914:	566e                	lw	a2,248(sp)
10001916:	557e                	lw	a0,252(sp)
10001918:	1000d5b7          	lui	a1,0x1000d
1000191c:	8cc5a023          	sw	a2,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
10001920:	8c058593          	addi	a1,a1,-1856
10001924:	c1c8                	sw	a0,4(a1)
                    CHECKPOINT = last_checkpoint;
10001926:	1000d537          	lui	a0,0x1000d
1000192a:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
1000192e:	108c                	addi	a1,sp,96
10001930:	08800613          	li	a2,136
10001934:	00008097          	auipc	ra,0x8
10001938:	86e080e7          	jalr	-1938(ra) # 100091a2 <memcpy>
                    freertos_rs_exit_critical();
1000193c:	00004097          	auipc	ra,0x4
10001940:	802080e7          	jalr	-2046(ra) # 1000513e <freertos_rs_exit_critical>
                return Err(Error::MaxRetriesReached(retries - 1));
10001944:	552e                	lw	a0,232(sp)
10001946:	157d                	addi	a0,a0,-1
10001948:	10a12223          	sw	a0,260(sp)
1000194c:	4505                	li	a0,1
1000194e:	10a12023          	sw	a0,256(sp)
10001952:	10812503          	lw	a0,264(sp)
10001956:	ccaa                	sw	a0,88(sp)
10001958:	10412503          	lw	a0,260(sp)
1000195c:	caaa                	sw	a0,84(sp)
1000195e:	10012503          	lw	a0,256(sp)
10001962:	c8aa                	sw	a0,80(sp)
10001964:	a84d                	j	10001a16 <shift_test::benchmarks::prot::fib::cfc::test+0x3ea>
10001966:	4501                	li	a0,0
10001968:	d42a                	sw	a0,40(sp)
                Ok(res) => break Ok(res),
1000196a:	12a107a3          	sb	a0,303(sp)
1000196e:	11012583          	lw	a1,272(sp)
10001972:	12b12a23          	sw	a1,308(sp)
10001976:	d9ae                	sw	a1,240(sp)
10001978:	4595                	li	a1,5
1000197a:	d7ae                	sw	a1,236(sp)
            };
1000197c:	12a107a3          	sb	a0,303(sp)
            freertos_rs_enter_critical();
10001980:	00003097          	auipc	ra,0x3
10001984:	794080e7          	jalr	1940(ra) # 10005114 <freertos_rs_enter_critical>
10001988:	5522                	lw	a0,40(sp)
            ERROR = None;
1000198a:	12a12223          	sw	a0,292(sp)
1000198e:	12412603          	lw	a2,292(sp)
10001992:	12812503          	lw	a0,296(sp)
10001996:	1000d5b7          	lui	a1,0x1000d
1000199a:	8cc5a023          	sw	a2,-1856(a1) # 1000c8c0 <shift_test::checkpoint::ERROR>
1000199e:	8c058593          	addi	a1,a1,-1856
100019a2:	c1c8                	sw	a0,4(a1)
            CHECKPOINT = last_checkpoint;
100019a4:	1000d537          	lui	a0,0x1000d
100019a8:	82c50513          	addi	a0,a0,-2004 # 1000c82c <CHECKPOINT>
100019ac:	108c                	addi	a1,sp,96
100019ae:	08800613          	li	a2,136
100019b2:	00007097          	auipc	ra,0x7
100019b6:	7f0080e7          	jalr	2032(ra) # 100091a2 <memcpy>
            freertos_rs_exit_critical();
100019ba:	00003097          	auipc	ra,0x3
100019be:	784080e7          	jalr	1924(ra) # 1000513e <freertos_rs_exit_critical>
        result
100019c2:	555e                	lw	a0,244(sp)
100019c4:	ccaa                	sw	a0,88(sp)
100019c6:	554e                	lw	a0,240(sp)
100019c8:	caaa                	sw	a0,84(sp)
100019ca:	553e                	lw	a0,236(sp)
100019cc:	c8aa                	sw	a0,80(sp)
    }
100019ce:	a8b9                	j	10001a2c <shift_test::benchmarks::prot::fib::cfc::test+0x400>
            match wrapper(&mut func) {
100019d0:	10c12503          	lw	a0,268(sp)
100019d4:	458d                	li	a1,3
100019d6:	02b51763          	bne	a0,a1,10001a04 <shift_test::benchmarks::prot::fib::cfc::test+0x3d8>
100019da:	a009                	j	100019dc <shift_test::benchmarks::prot::fib::cfc::test+0x3b0>
                    unsafe { freertos_rs_exit_critical() }
100019dc:	00003097          	auipc	ra,0x3
100019e0:	762080e7          	jalr	1890(ra) # 1000513e <freertos_rs_exit_critical>
100019e4:	450d                	li	a0,3
                    return Err(Error::Abort);
100019e6:	10a12c23          	sw	a0,280(sp)
100019ea:	12012503          	lw	a0,288(sp)
100019ee:	ccaa                	sw	a0,88(sp)
100019f0:	11c12503          	lw	a0,284(sp)
100019f4:	caaa                	sw	a0,84(sp)
100019f6:	11812503          	lw	a0,280(sp)
100019fa:	c8aa                	sw	a0,80(sp)
100019fc:	4501                	li	a0,0
            };
100019fe:	12a107a3          	sb	a0,303(sp)
10001a02:	a811                	j	10001a16 <shift_test::benchmarks::prot::fib::cfc::test+0x3ea>
                _ => retries += 1,
10001a04:	552e                	lw	a0,232(sp)
10001a06:	0505                	addi	a0,a0,1
10001a08:	d5aa                	sw	a0,232(sp)
            };
10001a0a:	10c12503          	lw	a0,268(sp)
10001a0e:	4595                	li	a1,5
10001a10:	00b50463          	beq	a0,a1,10001a18 <shift_test::benchmarks::prot::fib::cfc::test+0x3ec>
10001a14:	a039                	j	10001a22 <shift_test::benchmarks::prot::fib::cfc::test+0x3f6>
    }
10001a16:	a819                	j	10001a2c <shift_test::benchmarks::prot::fib::cfc::test+0x400>
            };
10001a18:	12f14503          	lbu	a0,303(sp)
10001a1c:	8905                	andi	a0,a0,1
10001a1e:	e511                	bnez	a0,10001a2a <shift_test::benchmarks::prot::fib::cfc::test+0x3fe>
10001a20:	a009                	j	10001a22 <shift_test::benchmarks::prot::fib::cfc::test+0x3f6>
10001a22:	4501                	li	a0,0
10001a24:	12a107a3          	sb	a0,303(sp)
        let result = loop {
10001a28:	bb1d                	j	1000175e <shift_test::benchmarks::prot::fib::cfc::test+0x132>
            };
10001a2a:	bfe5                	j	10001a22 <shift_test::benchmarks::prot::fib::cfc::test+0x3f6>
            let Ok(res) = checkpoint(2, || match fib_dupl(*ind) {
10001a2c:	4546                	lw	a0,80(sp)
10001a2e:	4595                	li	a1,5
10001a30:	06b50263          	beq	a0,a1,10001a94 <shift_test::benchmarks::prot::fib::cfc::test+0x468>
10001a34:	a409                	j	10001c36 <shift_test::benchmarks::prot::fib::cfc::test+0x60a>
10001a36:	1000a537          	lui	a0,0x1000a
10001a3a:	d5c50513          	addi	a0,a0,-676 # 10009d5c <.Lanon.2236b58b2703756a7e47df1884040e30.1>
10001a3e:	d22a                	sw	a0,36(sp)
10001a40:	16a12023          	sw	a0,352(sp)
10001a44:	45c9                	li	a1,18
10001a46:	16b12223          	sw	a1,356(sp)
10001a4a:	16a12823          	sw	a0,368(sp)
10001a4e:	16b12a23          	sw	a1,372(sp)
        puts(string.as_ptr(), string.len());
10001a52:	fffff097          	auipc	ra,0xfffff
10001a56:	4a8080e7          	jalr	1192(ra) # 10000efa <core::str::<impl str>::len>
10001a5a:	85aa                	mv	a1,a0
10001a5c:	5512                	lw	a0,36(sp)
10001a5e:	00001097          	auipc	ra,0x1
10001a62:	8e2080e7          	jalr	-1822(ra) # 10002340 <puts>
10001a66:	1000a537          	lui	a0,0x1000a
10001a6a:	d7550513          	addi	a0,a0,-651 # 10009d75 <.Lanon.2236b58b2703756a7e47df1884040e30.11>
10001a6e:	16a12423          	sw	a0,360(sp)
10001a72:	4585                	li	a1,1
10001a74:	16b12623          	sw	a1,364(sp)
        puts("\n".as_ptr(), 1);
10001a78:	00001097          	auipc	ra,0x1
10001a7c:	8c8080e7          	jalr	-1848(ra) # 10002340 <puts>

        println!("TEST: Fib - PASSED");
    }
10001a80:	20c12083          	lw	ra,524(sp)
10001a84:	21010113          	addi	sp,sp,528
10001a88:	8082                	ret
10001a8a:	4509                	li	a0,2
            exit(2)
10001a8c:	fffff097          	auipc	ra,0xfffff
10001a90:	0a2080e7          	jalr	162(ra) # 10000b2e <shift_test::utils::exit::exit>
            let Ok(res) = checkpoint(2, || match fib_dupl(*ind) {
10001a94:	4556                	lw	a0,84(sp)
10001a96:	c6aa                	sw	a0,76(sp)
10001a98:	00e8                	addi	a0,sp,76
10001a9a:	1ea12623          	sw	a0,492(sp)
10001a9e:	184c                	addi	a1,sp,52
10001aa0:	ce2e                	sw	a1,28(sp)
10001aa2:	1eb12a23          	sw	a1,500(sp)
10001aa6:	13e8                	addi	a0,sp,492
10001aa8:	cc2a                	sw	a0,24(sp)
    #[inline(always)]
    pub fn edit<F>(&mut self, func: F) -> Result<(), Error>
    where
        F: Fn(&mut T),
    {
        func(&mut self.vars[0]);
10001aaa:	fffff097          	auipc	ra,0xfffff
10001aae:	820080e7          	jalr	-2016(ra) # 100002ca <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001ab2:	4562                	lw	a0,24(sp)
        func(&mut self.vars[1]);
10001ab4:	182c                	addi	a1,sp,56
10001ab6:	d02e                	sw	a1,32(sp)
10001ab8:	fffff097          	auipc	ra,0xfffff
10001abc:	812080e7          	jalr	-2030(ra) # 100002ca <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001ac0:	4562                	lw	a0,24(sp)
        func(&mut self.vars[2]);
10001ac2:	186c                	addi	a1,sp,60
10001ac4:	fffff097          	auipc	ra,0xfffff
10001ac8:	806080e7          	jalr	-2042(ra) # 100002ca <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001acc:	4572                	lw	a0,28(sp)
10001ace:	5582                	lw	a1,32(sp)
10001ad0:	1ea12e23          	sw	a0,508(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001ad4:	fffff097          	auipc	ra,0xfffff
10001ad8:	2aa080e7          	jalr	682(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001adc:	e911                	bnez	a0,10001af0 <shift_test::benchmarks::prot::fib::cfc::test+0x4c4>
10001ade:	a009                	j	10001ae0 <shift_test::benchmarks::prot::fib::cfc::test+0x4b4>
10001ae0:	186c                	addi	a1,sp,60
10001ae2:	1848                	addi	a0,sp,52
10001ae4:	fffff097          	auipc	ra,0xfffff
10001ae8:	29a080e7          	jalr	666(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001aec:	cd01                	beqz	a0,10001b04 <shift_test::benchmarks::prot::fib::cfc::test+0x4d8>
10001aee:	a009                	j	10001af0 <shift_test::benchmarks::prot::fib::cfc::test+0x4c4>
10001af0:	1848                	addi	a0,sp,52
10001af2:	20a12223          	sw	a0,516(sp)
10001af6:	55d2                	lw	a1,52(sp)
            self.vars[1] = self.vars[0].clone();
10001af8:	dc2e                	sw	a1,56(sp)
10001afa:	20a12023          	sw	a0,512(sp)
10001afe:	5552                	lw	a0,52(sp)
            self.vars[2] = self.vars[0].clone();
10001b00:	de2a                	sw	a0,60(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001b02:	a01d                	j	10001b28 <shift_test::benchmarks::prot::fib::cfc::test+0x4fc>
        } else if self.vars[1] == self.vars[2] {
10001b04:	1828                	addi	a0,sp,56
10001b06:	186c                	addi	a1,sp,60
10001b08:	fffff097          	auipc	ra,0xfffff
10001b0c:	276080e7          	jalr	630(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001b10:	e511                	bnez	a0,10001b1c <shift_test::benchmarks::prot::fib::cfc::test+0x4f0>
10001b12:	a009                	j	10001b14 <shift_test::benchmarks::prot::fib::cfc::test+0x4e8>
10001b14:	4505                	li	a0,1
            return Err(Error::EditFailed);
10001b16:	1ea10da3          	sb	a0,507(sp)
    }
10001b1a:	a819                	j	10001b30 <shift_test::benchmarks::prot::fib::cfc::test+0x504>
            self.vars[0] = self.vars[1].clone();
10001b1c:	1828                	addi	a0,sp,56
10001b1e:	20a12423          	sw	a0,520(sp)
10001b22:	5562                	lw	a0,56(sp)
10001b24:	da2a                	sw	a0,52(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001b26:	a009                	j	10001b28 <shift_test::benchmarks::prot::fib::cfc::test+0x4fc>
10001b28:	4501                	li	a0,0
        Ok(())
10001b2a:	1ea10da3          	sb	a0,507(sp)
    }
10001b2e:	a009                	j	10001b30 <shift_test::benchmarks::prot::fib::cfc::test+0x504>
10001b30:	1fb14503          	lbu	a0,507(sp)

        self.check()?;
10001b34:	fffff097          	auipc	ra,0xfffff
10001b38:	436080e7          	jalr	1078(ra) # 10000f6a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch>
10001b3c:	1ea109a3          	sb	a0,499(sp)
10001b40:	1f314503          	lbu	a0,499(sp)
10001b44:	8905                	andi	a0,a0,1
10001b46:	e511                	bnez	a0,10001b52 <shift_test::benchmarks::prot::fib::cfc::test+0x526>
10001b48:	a009                	j	10001b4a <shift_test::benchmarks::prot::fib::cfc::test+0x51e>
10001b4a:	4501                	li	a0,0

        Ok(())
10001b4c:	1ea10923          	sb	a0,498(sp)
    }
10001b50:	a821                	j	10001b68 <shift_test::benchmarks::prot::fib::cfc::test+0x53c>
        self.check()?;
10001b52:	1000a537          	lui	a0,0x1000a
10001b56:	d9850513          	addi	a0,a0,-616 # 10009d98 <.Lanon.2236b58b2703756a7e47df1884040e30.13>
10001b5a:	fffff097          	auipc	ra,0xfffff
10001b5e:	3f0080e7          	jalr	1008(ra) # 10000f4a <<core::result::Result<T,F> as core::ops::try_trait::FromResidual<core::result::Result<core::convert::Infallible,E>>>::from_residual>
10001b62:	1ea10923          	sb	a0,498(sp)
    }
10001b66:	a009                	j	10001b68 <shift_test::benchmarks::prot::fib::cfc::test+0x53c>
10001b68:	008c                	addi	a1,sp,64
10001b6a:	c82e                	sw	a1,16(sp)
10001b6c:	1cb12a23          	sw	a1,468(sp)
10001b70:	1d110513          	addi	a0,sp,465
10001b74:	c62a                	sw	a0,12(sp)
        func(&mut self.vars[0]);
10001b76:	ffffe097          	auipc	ra,0xffffe
10001b7a:	768080e7          	jalr	1896(ra) # 100002de <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001b7e:	4532                	lw	a0,12(sp)
        func(&mut self.vars[1]);
10001b80:	00cc                	addi	a1,sp,68
10001b82:	ca2e                	sw	a1,20(sp)
10001b84:	ffffe097          	auipc	ra,0xffffe
10001b88:	75a080e7          	jalr	1882(ra) # 100002de <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001b8c:	4532                	lw	a0,12(sp)
        func(&mut self.vars[2]);
10001b8e:	00ac                	addi	a1,sp,72
10001b90:	ffffe097          	auipc	ra,0xffffe
10001b94:	74e080e7          	jalr	1870(ra) # 100002de <shift_test::benchmarks::prot::fib::cfc::test::{{closure}}>
10001b98:	4542                	lw	a0,16(sp)
10001b9a:	45d2                	lw	a1,20(sp)
10001b9c:	1ca12e23          	sw	a0,476(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001ba0:	fffff097          	auipc	ra,0xfffff
10001ba4:	1de080e7          	jalr	478(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001ba8:	e911                	bnez	a0,10001bbc <shift_test::benchmarks::prot::fib::cfc::test+0x590>
10001baa:	a009                	j	10001bac <shift_test::benchmarks::prot::fib::cfc::test+0x580>
10001bac:	00ac                	addi	a1,sp,72
10001bae:	0088                	addi	a0,sp,64
10001bb0:	fffff097          	auipc	ra,0xfffff
10001bb4:	1ce080e7          	jalr	462(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001bb8:	cd01                	beqz	a0,10001bd0 <shift_test::benchmarks::prot::fib::cfc::test+0x5a4>
10001bba:	a009                	j	10001bbc <shift_test::benchmarks::prot::fib::cfc::test+0x590>
10001bbc:	0088                	addi	a0,sp,64
10001bbe:	1ea12223          	sw	a0,484(sp)
10001bc2:	4586                	lw	a1,64(sp)
            self.vars[1] = self.vars[0].clone();
10001bc4:	c2ae                	sw	a1,68(sp)
10001bc6:	1ea12023          	sw	a0,480(sp)
10001bca:	4506                	lw	a0,64(sp)
            self.vars[2] = self.vars[0].clone();
10001bcc:	c4aa                	sw	a0,72(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001bce:	a01d                	j	10001bf4 <shift_test::benchmarks::prot::fib::cfc::test+0x5c8>
        } else if self.vars[1] == self.vars[2] {
10001bd0:	00c8                	addi	a0,sp,68
10001bd2:	00ac                	addi	a1,sp,72
10001bd4:	fffff097          	auipc	ra,0xfffff
10001bd8:	1aa080e7          	jalr	426(ra) # 10000d7e <core::cmp::impls::<impl core::cmp::PartialEq for u32>::eq>
10001bdc:	e511                	bnez	a0,10001be8 <shift_test::benchmarks::prot::fib::cfc::test+0x5bc>
10001bde:	a009                	j	10001be0 <shift_test::benchmarks::prot::fib::cfc::test+0x5b4>
10001be0:	4505                	li	a0,1
            return Err(Error::EditFailed);
10001be2:	1ca10da3          	sb	a0,475(sp)
    }
10001be6:	a819                	j	10001bfc <shift_test::benchmarks::prot::fib::cfc::test+0x5d0>
            self.vars[0] = self.vars[1].clone();
10001be8:	00c8                	addi	a0,sp,68
10001bea:	1ea12423          	sw	a0,488(sp)
10001bee:	4516                	lw	a0,68(sp)
10001bf0:	c0aa                	sw	a0,64(sp)
        if self.vars[0] == self.vars[1] || self.vars[0] == self.vars[2] {
10001bf2:	a009                	j	10001bf4 <shift_test::benchmarks::prot::fib::cfc::test+0x5c8>
10001bf4:	4501                	li	a0,0
        Ok(())
10001bf6:	1ca10da3          	sb	a0,475(sp)
    }
10001bfa:	a009                	j	10001bfc <shift_test::benchmarks::prot::fib::cfc::test+0x5d0>
10001bfc:	1db14503          	lbu	a0,475(sp)
        self.check()?;
10001c00:	fffff097          	auipc	ra,0xfffff
10001c04:	36a080e7          	jalr	874(ra) # 10000f6a <<core::result::Result<T,E> as core::ops::try_trait::Try>::branch>
10001c08:	1ca109a3          	sb	a0,467(sp)
10001c0c:	1d314503          	lbu	a0,467(sp)
10001c10:	8905                	andi	a0,a0,1
10001c12:	e511                	bnez	a0,10001c1e <shift_test::benchmarks::prot::fib::cfc::test+0x5f2>
10001c14:	a009                	j	10001c16 <shift_test::benchmarks::prot::fib::cfc::test+0x5ea>
10001c16:	4501                	li	a0,0
        Ok(())
10001c18:	1ca10923          	sb	a0,466(sp)
    }
10001c1c:	a821                	j	10001c34 <shift_test::benchmarks::prot::fib::cfc::test+0x608>
        self.check()?;
10001c1e:	1000a537          	lui	a0,0x1000a
10001c22:	d9850513          	addi	a0,a0,-616 # 10009d98 <.Lanon.2236b58b2703756a7e47df1884040e30.13>
10001c26:	fffff097          	auipc	ra,0xfffff
10001c2a:	324080e7          	jalr	804(ra) # 10000f4a <<core::result::Result<T,F> as core::ops::try_trait::FromResidual<core::result::Result<core::convert::Infallible,E>>>::from_residual>
10001c2e:	1ca10923          	sb	a0,466(sp)
    }
10001c32:	a009                	j	10001c34 <shift_test::benchmarks::prot::fib::cfc::test+0x608>
            ind.edit(|i| *i += 1);
10001c34:	b4f9                	j	10001702 <shift_test::benchmarks::prot::fib::cfc::test+0xd6>
                exit_with_message("message");
10001c36:	1000a537          	lui	a0,0x1000a
10001c3a:	d6e50513          	addi	a0,a0,-658 # 10009d6e <.Lanon.2236b58b2703756a7e47df1884040e30.2>
10001c3e:	459d                	li	a1,7
10001c40:	fffff097          	auipc	ra,0xfffff
10001c44:	f0c080e7          	jalr	-244(ra) # 10000b4c <shift_test::utils::exit::exit_with_message>

10001c48 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10001c48:	7139                	addi	sp,sp,-64
10001c4a:	ce2a                	sw	a0,28(sp)
10001c4c:	d02e                	sw	a1,32(sp)
10001c4e:	d232                	sw	a2,36(sp)
10001c50:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001c52:	872a                	mv	a4,a0
10001c54:	c23a                	sw	a4,4(sp)
10001c56:	d62a                	sw	a0,44(sp)
10001c58:	852e                	mv	a0,a1
10001c5a:	c42a                	sw	a0,8(sp)
10001c5c:	d82e                	sw	a1,48(sp)
        #[rustc_const_stable(feature = "const_wrapping_math", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                          without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_mul(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10001c5e:	02d605b3          	mul	a1,a2,a3
10001c62:	c62e                	sw	a1,12(sp)
10001c64:	02d63533          	mulhu	a0,a2,a3
10001c68:	00a03633          	snez	a2,a0
10001c6c:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
10001c70:	dc2e                	sw	a1,56(sp)
    if b {
10001c72:	ed11                	bnez	a0,10001c8e <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10001c74:	a009                	j	10001c76 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10001c76:	4512                	lw	a0,4(sp)
10001c78:	45a2                	lw	a1,8(sp)
10001c7a:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10001c7c:	ca32                	sw	a2,20(sp)
10001c7e:	4605                	li	a2,1
10001c80:	c832                	sw	a2,16(sp)
        if const {
            true
        } else {
            let src_usize = src.addr();
            let dst_usize = dst.addr();
            let Some(size) = size.checked_mul(count) else {
10001c82:	4652                	lw	a2,20(sp)
10001c84:	c032                	sw	a2,0(sp)
10001c86:	de32                	sw	a2,60(sp)
                if self < other {
10001c88:	02b56263          	bltu	a0,a1,10001cac <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
10001c8c:	a819                	j	10001ca2 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
10001c8e:	1000a537          	lui	a0,0x1000a
10001c92:	da850513          	addi	a0,a0,-600 # 10009da8 <.Lanon.742da8e8ea08a7fdb50ad01b6f5accf2.0>
10001c96:	03d00593          	li	a1,61
10001c9a:	00005097          	auipc	ra,0x5
10001c9e:	4ee080e7          	jalr	1262(ra) # 10007188 <core::panicking::panic_nounwind>
10001ca2:	4512                	lw	a0,4(sp)
10001ca4:	45a2                	lw	a1,8(sp)
                    self - other
10001ca6:	8d0d                	sub	a0,a0,a1
10001ca8:	cc2a                	sw	a0,24(sp)
                if self < other {
10001caa:	a031                	j	10001cb6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10001cac:	4522                	lw	a0,8(sp)
10001cae:	4592                	lw	a1,4(sp)
                    other - self
10001cb0:	8d0d                	sub	a0,a0,a1
10001cb2:	cc2a                	sw	a0,24(sp)
                if self < other {
10001cb4:	a009                	j	10001cb6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10001cb6:	4582                	lw	a1,0(sp)
                )
            };
            let diff = src_usize.abs_diff(dst_usize);
            // If the absolute distance between the ptrs is at least as big as the size of the buffer,
            // they do not overlap.
            diff >= size
10001cb8:	4562                	lw	a0,24(sp)
10001cba:	00b53533          	sltu	a0,a0,a1
10001cbe:	00154513          	xori	a0,a0,1
        }
10001cc2:	6121                	addi	sp,sp,64
10001cc4:	8082                	ret

10001cc6 <core::slice::raw::from_raw_parts::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001cc6:	711d                	addi	sp,sp,-96
10001cc8:	ca36                	sw	a3,20(sp)
10001cca:	cc32                	sw	a2,24(sp)
10001ccc:	ce2e                	sw	a1,28(sp)
10001cce:	d02a                	sw	a0,32(sp)
10001cd0:	c0aa                	sw	a0,64(sp)
10001cd2:	c2ae                	sw	a1,68(sp)
10001cd4:	c4b2                	sw	a2,72(sp)
10001cd6:	c6b6                	sw	a3,76(sp)
10001cd8:	4581                	li	a1,0
    is_zst: bool,
10001cda:	04b10923          	sb	a1,82(sp)
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10001cde:	04b109a3          	sb	a1,83(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10001ce2:	1000a5b7          	lui	a1,0x1000a
10001ce6:	e1058593          	addi	a1,a1,-496 # 10009e10 <.Lanon.af9c621f90d03158e1f2c6772be154da.1>
10001cea:	caae                	sw	a1,84(sp)
                data: *mut () = data as *mut (),
                size: usize = size_of::<T>(),
                align: usize = align_of::<T>(),
                len: usize = len,
            ) =>
            ub_checks::maybe_is_aligned_and_not_null(data, align, false)
10001cec:	ccaa                	sw	a0,88(sp)
            return intrinsics::ctpop(self);
10001cee:	00165513          	srli	a0,a2,0x1
10001cf2:	555555b7          	lui	a1,0x55555
10001cf6:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45455555>
10001cfa:	8d6d                	and	a0,a0,a1
10001cfc:	40a605b3          	sub	a1,a2,a0
10001d00:	33333537          	lui	a0,0x33333
10001d04:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10001d08:	00c5f533          	and	a0,a1,a2
10001d0c:	8189                	srli	a1,a1,0x2
10001d0e:	8df1                	and	a1,a1,a2
10001d10:	952e                	add	a0,a0,a1
10001d12:	00455593          	srli	a1,a0,0x4
10001d16:	952e                	add	a0,a0,a1
10001d18:	0f0f15b7          	lui	a1,0xf0f1
10001d1c:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10001d20:	8d6d                	and	a0,a0,a1
10001d22:	010105b7          	lui	a1,0x1010
10001d26:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10001d2a:	02b50533          	mul	a0,a0,a1
10001d2e:	8161                	srli	a0,a0,0x18
10001d30:	ceaa                	sw	a0,92(sp)
10001d32:	4576                	lw	a0,92(sp)
10001d34:	4585                	li	a1,1
        if !align.is_power_of_two() {
10001d36:	00b51b63          	bne	a0,a1,10001d4c <core::slice::raw::from_raw_parts::precondition_check+0x86>
10001d3a:	a009                	j	10001d3c <core::slice::raw::from_raw_parts::precondition_check+0x76>
10001d3c:	5502                	lw	a0,32(sp)
10001d3e:	45e2                	lw	a1,24(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001d40:	862a                	mv	a2,a0
10001d42:	c832                	sw	a2,16(sp)
        self.addr() & (align - 1) == 0
10001d44:	15fd                	addi	a1,a1,-1
10001d46:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001d48:	cd1d                	beqz	a0,10001d86 <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10001d4a:	a089                	j	10001d8c <core::slice::raw::from_raw_parts::precondition_check+0xc6>
        Arguments { pieces, fmt: None, args: &[] }
10001d4c:	1000a537          	lui	a0,0x1000a
10001d50:	e1050513          	addi	a0,a0,-496 # 10009e10 <.Lanon.af9c621f90d03158e1f2c6772be154da.1>
10001d54:	d22a                	sw	a0,36(sp)
10001d56:	4505                	li	a0,1
10001d58:	d42a                	sw	a0,40(sp)
10001d5a:	10009537          	lui	a0,0x10009
10001d5e:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10001d62:	79c50513          	addi	a0,a0,1948
10001d66:	4148                	lw	a0,4(a0)
10001d68:	da2e                	sw	a1,52(sp)
10001d6a:	dc2a                	sw	a0,56(sp)
10001d6c:	4511                	li	a0,4
10001d6e:	d62a                	sw	a0,44(sp)
10001d70:	4501                	li	a0,0
10001d72:	d82a                	sw	a0,48(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10001d74:	1000a5b7          	lui	a1,0x1000a
10001d78:	02c58593          	addi	a1,a1,44 # 1000a02c <.Lanon.af9c621f90d03158e1f2c6772be154da.7>
10001d7c:	1048                	addi	a0,sp,36
10001d7e:	00005097          	auipc	ra,0x5
10001d82:	35e080e7          	jalr	862(ra) # 100070dc <core::panicking::panic_fmt>
10001d86:	4542                	lw	a0,16(sp)
10001d88:	e501                	bnez	a0,10001d90 <core::slice::raw::from_raw_parts::precondition_check+0xca>
10001d8a:	a011                	j	10001d8e <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001d8c:	a009                	j	10001d8e <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001d8e:	a0b1                	j	10001dda <core::slice::raw::from_raw_parts::precondition_check+0x114>
10001d90:	4572                	lw	a0,28(sp)
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
10001d92:	00153593          	seqz	a1,a0
10001d96:	c62e                	sw	a1,12(sp)
10001d98:	e509                	bnez	a0,10001da2 <core::slice::raw::from_raw_parts::precondition_check+0xdc>
10001d9a:	a009                	j	10001d9c <core::slice::raw::from_raw_parts::precondition_check+0xd6>
10001d9c:	557d                	li	a0,-1
10001d9e:	de2a                	sw	a0,60(sp)
10001da0:	a029                	j	10001daa <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10001da2:	4532                	lw	a0,12(sp)
10001da4:	8905                	andi	a0,a0,1
10001da6:	ed19                	bnez	a0,10001dc4 <core::slice::raw::from_raw_parts::precondition_check+0xfe>
10001da8:	a031                	j	10001db4 <core::slice::raw::from_raw_parts::precondition_check+0xee>
10001daa:	45d2                	lw	a1,20(sp)
    len <= max_len
10001dac:	5572                	lw	a0,60(sp)
                && ub_checks::is_valid_allocation_size(size, len)
10001dae:	02b57463          	bgeu	a0,a1,10001dd6 <core::slice::raw::from_raw_parts::precondition_check+0x110>
10001db2:	a00d                	j	10001dd4 <core::slice::raw::from_raw_parts::precondition_check+0x10e>
10001db4:	45f2                	lw	a1,28(sp)
10001db6:	80000537          	lui	a0,0x80000
10001dba:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6fefffff>
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
10001dbc:	02b55533          	divu	a0,a0,a1
10001dc0:	de2a                	sw	a0,60(sp)
10001dc2:	b7e5                	j	10001daa <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10001dc4:	1000a537          	lui	a0,0x1000a
10001dc8:	e8c50513          	addi	a0,a0,-372 # 10009e8c <.Lanon.af9c621f90d03158e1f2c6772be154da.3>
10001dcc:	00007097          	auipc	ra,0x7
10001dd0:	ccc080e7          	jalr	-820(ra) # 10008a98 <core::panicking::panic_const::panic_const_div_by_zero>
10001dd4:	a019                	j	10001dda <core::slice::raw::from_raw_parts::precondition_check+0x114>
            }
10001dd6:	6125                	addi	sp,sp,96
10001dd8:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001dda:	1000a537          	lui	a0,0x1000a
10001dde:	e9c50513          	addi	a0,a0,-356 # 10009e9c <.Lanon.af9c621f90d03158e1f2c6772be154da.4>
10001de2:	11700593          	li	a1,279
10001de6:	00005097          	auipc	ra,0x5
10001dea:	3a2080e7          	jalr	930(ra) # 10007188 <core::panicking::panic_nounwind>

10001dee <core::num::<impl u32>::unchecked_add::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001dee:	1141                	addi	sp,sp,-16
10001df0:	c22e                	sw	a1,4(sp)
10001df2:	85aa                	mv	a1,a0
10001df4:	4512                	lw	a0,4(sp)
10001df6:	c42e                	sw	a1,8(sp)
10001df8:	c62a                	sw	a0,12(sp)
            let (a, b) = intrinsics::add_with_overflow(self as $ActualT, rhs as $ActualT);
10001dfa:	952e                	add	a0,a0,a1
                ) => !lhs.overflowing_add(rhs).1,
10001dfc:	00b56563          	bltu	a0,a1,10001e06 <core::num::<impl u32>::unchecked_add::precondition_check+0x18>
10001e00:	a009                	j	10001e02 <core::num::<impl u32>::unchecked_add::precondition_check+0x14>
            }
10001e02:	0141                	addi	sp,sp,16
10001e04:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001e06:	1000a537          	lui	a0,0x1000a
10001e0a:	03c50513          	addi	a0,a0,60 # 1000a03c <.Lanon.ce319a54761f56a7f84055a3dddcc3e8.0>
10001e0e:	0b800593          	li	a1,184
10001e12:	00005097          	auipc	ra,0x5
10001e16:	376080e7          	jalr	886(ra) # 10007188 <core::panicking::panic_nounwind>

10001e1a <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
#[stable(feature = "rust1", since = "1.0.0")]
impl<A: Step> Iterator for ops::Range<A> {
    type Item = A;

    #[inline]
    fn next(&mut self) -> Option<A> {
10001e1a:	1141                	addi	sp,sp,-16
10001e1c:	c606                	sw	ra,12(sp)
10001e1e:	c42a                	sw	a0,8(sp)
        self.spec_next()
10001e20:	00000097          	auipc	ra,0x0
10001e24:	018080e7          	jalr	24(ra) # 10001e38 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
    }
10001e28:	40b2                	lw	ra,12(sp)
10001e2a:	0141                	addi	sp,sp,16
10001e2c:	8082                	ret

10001e2e <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
impl<I: Iterator> IntoIterator for I {
    type Item = I::Item;
    type IntoIter = I;

    #[inline]
    fn into_iter(self) -> I {
10001e2e:	1141                	addi	sp,sp,-16
10001e30:	c42a                	sw	a0,8(sp)
10001e32:	c62e                	sw	a1,12(sp)
        self
    }
10001e34:	0141                	addi	sp,sp,16
10001e36:	8082                	ret

10001e38 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
    fn spec_next(&mut self) -> Option<T> {
10001e38:	7179                	addi	sp,sp,-48
10001e3a:	d606                	sw	ra,44(sp)
10001e3c:	85aa                	mv	a1,a0
10001e3e:	c82e                	sw	a1,16(sp)
10001e40:	ce2e                	sw	a1,28(sp)
        if self.start < self.end {
10001e42:	00458513          	addi	a0,a1,4
10001e46:	d22e                	sw	a1,36(sp)
10001e48:	d42a                	sw	a0,40(sp)
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10001e4a:	4188                	lw	a0,0(a1)
10001e4c:	41cc                	lw	a1,4(a1)
10001e4e:	00b56663          	bltu	a0,a1,10001e5a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x22>
10001e52:	a009                	j	10001e54 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x1c>
10001e54:	4501                	li	a0,0
            None
10001e56:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10001e58:	a01d                	j	10001e7e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
10001e5a:	4542                	lw	a0,16(sp)
            let old = self.start;
10001e5c:	4108                	lw	a0,0(a0)
10001e5e:	c42a                	sw	a0,8(sp)
10001e60:	d02a                	sw	a0,32(sp)
10001e62:	4585                	li	a1,1
10001e64:	c62e                	sw	a1,12(sp)
            self.start = unsafe { Step::forward_unchecked(old, 1) };
10001e66:	fffff097          	auipc	ra,0xfffff
10001e6a:	f2c080e7          	jalr	-212(ra) # 10000d92 <<u32 as core::iter::range::Step>::forward_unchecked>
10001e6e:	46c2                	lw	a3,16(sp)
10001e70:	45a2                	lw	a1,8(sp)
10001e72:	862a                	mv	a2,a0
10001e74:	4532                	lw	a0,12(sp)
10001e76:	c290                	sw	a2,0(a3)
            Some(old)
10001e78:	cc2e                	sw	a1,24(sp)
10001e7a:	ca2a                	sw	a0,20(sp)
        if self.start < self.end {
10001e7c:	a009                	j	10001e7e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
    }
10001e7e:	4552                	lw	a0,20(sp)
10001e80:	45e2                	lw	a1,24(sp)
10001e82:	50b2                	lw	ra,44(sp)
10001e84:	6145                	addi	sp,sp,48
10001e86:	8082                	ret

10001e88 <core::alloc::layout::Layout::from_size_align_unchecked>:
    pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Self {
10001e88:	1101                	addi	sp,sp,-32
10001e8a:	ce06                	sw	ra,28(sp)
10001e8c:	c62e                	sw	a1,12(sp)
10001e8e:	c82a                	sw	a0,16(sp)
10001e90:	ca2a                	sw	a0,20(sp)
10001e92:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
10001e94:	a009                	j	10001e96 <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
10001e96:	45b2                	lw	a1,12(sp)
10001e98:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10001e9a:	00000097          	auipc	ra,0x0
10001e9e:	014080e7          	jalr	20(ra) # 10001eae <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10001ea2:	a009                	j	10001ea4 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
10001ea4:	45c2                	lw	a1,16(sp)
10001ea6:	4532                	lw	a0,12(sp)
    }
10001ea8:	40f2                	lw	ra,28(sp)
10001eaa:	6105                	addi	sp,sp,32
10001eac:	8082                	ret

10001eae <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10001eae:	1141                	addi	sp,sp,-16
10001eb0:	c606                	sw	ra,12(sp)
10001eb2:	c22a                	sw	a0,4(sp)
10001eb4:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10001eb6:	00007097          	auipc	ra,0x7
10001eba:	bb8080e7          	jalr	-1096(ra) # 10008a6e <core::alloc::layout::Layout::is_size_align_valid>
10001ebe:	ed01                	bnez	a0,10001ed6 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10001ec0:	a009                	j	10001ec2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001ec2:	1000a537          	lui	a0,0x1000a
10001ec6:	0f450513          	addi	a0,a0,244 # 1000a0f4 <.Lanon.dc31e4e2ec2373820a2c4d0101a757e1.0>
10001eca:	11900593          	li	a1,281
10001ece:	00005097          	auipc	ra,0x5
10001ed2:	2ba080e7          	jalr	698(ra) # 10007188 <core::panicking::panic_nounwind>
            }
10001ed6:	40b2                	lw	ra,12(sp)
10001ed8:	0141                	addi	sp,sp,16
10001eda:	8082                	ret

10001edc <vApplicationMallocFailedHook>:
use freertos_rust::{FreeRtosCharPtr, FreeRtosTaskHandle};

use crate::println;

#[unsafe(no_mangle)]
fn vApplicationMallocFailedHook() {
10001edc:	1101                	addi	sp,sp,-32
10001ede:	ce06                	sw	ra,28(sp)
10001ee0:	1000a537          	lui	a0,0x1000a
10001ee4:	20d50513          	addi	a0,a0,525 # 1000a20d <.Lanon.7c36272dd584fc217ec871c511a976a1.0>
10001ee8:	c02a                	sw	a0,0(sp)
10001eea:	c22a                	sw	a0,4(sp)
10001eec:	45b5                	li	a1,13
10001eee:	c42e                	sw	a1,8(sp)
10001ef0:	ca2a                	sw	a0,20(sp)
10001ef2:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
10001ef4:	fffff097          	auipc	ra,0xfffff
10001ef8:	006080e7          	jalr	6(ra) # 10000efa <core::str::<impl str>::len>
10001efc:	85aa                	mv	a1,a0
10001efe:	4502                	lw	a0,0(sp)
10001f00:	00000097          	auipc	ra,0x0
10001f04:	440080e7          	jalr	1088(ra) # 10002340 <puts>
10001f08:	1000a537          	lui	a0,0x1000a
10001f0c:	22850513          	addi	a0,a0,552 # 1000a228 <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
10001f10:	c62a                	sw	a0,12(sp)
10001f12:	4585                	li	a1,1
10001f14:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10001f16:	00000097          	auipc	ra,0x0
10001f1a:	42a080e7          	jalr	1066(ra) # 10002340 <puts>
    println!("Malloc failed");
}
10001f1e:	40f2                	lw	ra,28(sp)
10001f20:	6105                	addi	sp,sp,32
10001f22:	8082                	ret

10001f24 <vApplicationStackOverflowHook>:

#[unsafe(no_mangle)]
fn vApplicationStackOverflowHook(_pxTask: FreeRtosTaskHandle, pcTaskName: FreeRtosCharPtr) {
10001f24:	7179                	addi	sp,sp,-48
10001f26:	d606                	sw	ra,44(sp)
10001f28:	c62a                	sw	a0,12(sp)
10001f2a:	c82e                	sw	a1,16(sp)
10001f2c:	1000a537          	lui	a0,0x1000a
10001f30:	21a50513          	addi	a0,a0,538 # 1000a21a <.Lanon.7c36272dd584fc217ec871c511a976a1.1>
10001f34:	c42a                	sw	a0,8(sp)
10001f36:	ca2a                	sw	a0,20(sp)
10001f38:	45b9                	li	a1,14
10001f3a:	cc2e                	sw	a1,24(sp)
10001f3c:	d22a                	sw	a0,36(sp)
10001f3e:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
10001f40:	fffff097          	auipc	ra,0xfffff
10001f44:	fba080e7          	jalr	-70(ra) # 10000efa <core::str::<impl str>::len>
10001f48:	85aa                	mv	a1,a0
10001f4a:	4522                	lw	a0,8(sp)
10001f4c:	00000097          	auipc	ra,0x0
10001f50:	3f4080e7          	jalr	1012(ra) # 10002340 <puts>
10001f54:	1000a537          	lui	a0,0x1000a
10001f58:	22850513          	addi	a0,a0,552 # 1000a228 <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
10001f5c:	ce2a                	sw	a0,28(sp)
10001f5e:	4585                	li	a1,1
10001f60:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
10001f62:	00000097          	auipc	ra,0x0
10001f66:	3de080e7          	jalr	990(ra) # 10002340 <puts>
    // println(&format!("Stack overflow: {:?}", pcTaskName));
    println!("Stack overflow");
}
10001f6a:	50b2                	lw	ra,44(sp)
10001f6c:	6145                	addi	sp,sp,48
10001f6e:	8082                	ret

10001f70 <vApplicationTickHook>:

#[unsafe(no_mangle)]
fn vApplicationIdleHook() {}

#[unsafe(no_mangle)]
fn vApplicationTickHook() {}
10001f70:	8082                	ret

10001f72 <<shift_test::vars::repeat_modification::MultiVar<T> as core::ops::deref::Deref>::deref>:
}

impl<T> Deref for MultiVar<T> {
    type Target = T;

    fn deref(&self) -> &Self::Target {
10001f72:	1141                	addi	sp,sp,-16
10001f74:	c62a                	sw	a0,12(sp)
        &self.vars[0]
    }
10001f76:	0141                	addi	sp,sp,16
10001f78:	8082                	ret

10001f7a <__rust_alloc_error_handler>:
10001f7a:	00005317          	auipc	t1,0x5
10001f7e:	92e30067          	jr	-1746(t1) # 100068a8 <__rdl_oom>

10001f82 <pxPortInitialiseStack>:
 * [chip specific registers go here]
 * mstatus
 * pxCode
 */
pxPortInitialiseStack:
    addi a0, a0, -portWORD_SIZE         /* Space for critical nesting count. */
10001f82:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Critical nesting count starts at 0 for every task. */
10001f84:	00052023          	sw	zero,0(a0)

#ifdef __riscv_32e
    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x10-x15. */
#else
    addi a0, a0, -(22 * portWORD_SIZE)  /* Space for registers x10-x31. */
10001f88:	fa850513          	addi	a0,a0,-88
#endif
    store_x a2, 0(a0)                   /* Task parameters (pvParameters parameter) goes into register x10/a0 on the stack. */
10001f8c:	c110                	sw	a2,0(a0)

    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x5-x9 + taskReturnAddress (register x1). */
10001f8e:	1521                	addi	a0,a0,-24
    load_x t0, xTaskReturnAddress
10001f90:	0001e297          	auipc	t0,0x1e
10001f94:	70c2a283          	lw	t0,1804(t0) # 1002069c <xTaskReturnAddress>
    store_x t0, 0(a0)                   /* Return address onto the stack. */
10001f98:	00552023          	sw	t0,0(a0)

    addi t0, x0, portasmADDITIONAL_CONTEXT_SIZE /* The number of chip specific additional registers. */
10001f9c:	4281                	li	t0,0

10001f9e <chip_specific_stack_frame>:
chip_specific_stack_frame:              /* First add any chip specific registers to the stack frame being created. */
    beq t0, x0, 1f                      /* No more chip specific registers to save. */
10001f9e:	00028763          	beqz	t0,10001fac <.L1^B1>
    addi a0, a0, -portWORD_SIZE         /* Make space for chip specific register. */
10001fa2:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Give the chip specific register an initial value of zero. */
10001fa4:	00052023          	sw	zero,0(a0)
    addi t0, t0, -1                     /* Decrement the count of chip specific registers remaining. */
10001fa8:	12fd                	addi	t0,t0,-1
    j chip_specific_stack_frame         /* Until no more chip specific registers. */
10001faa:	bfd5                	j	10001f9e <chip_specific_stack_frame>

10001fac <.L1^B1>:
1:
    csrr t0, mstatus                    /* Obtain current mstatus value. */
10001fac:	300022f3          	csrr	t0,mstatus
    andi t0, t0, ~0x8                   /* Ensure interrupts are disabled when the stack is restored within an ISR.  Required when a task is created after the scheduler has been started, otherwise interrupts would be disabled anyway. */
10001fb0:	ff72f293          	andi	t0,t0,-9
    addi t1, x0, 0x188                  /* Generate the value 0x1880, which are the MPIE=1 and MPP=M_Mode in mstatus. */
10001fb4:	18800313          	li	t1,392
    slli t1, t1, 4
10001fb8:	0312                	slli	t1,t1,0x4
    or t0, t0, t1                       /* Set MPIE and MPP bits in mstatus value. */
10001fba:	0062e2b3          	or	t0,t0,t1
    and t0, t0, t1
    li t1, MSTATUS_VS_CLEAN
    or t0, t0, t1
#endif

    addi a0, a0, -portWORD_SIZE
10001fbe:	1571                	addi	a0,a0,-4
    store_x t0, 0(a0)                   /* mstatus onto the stack. */
10001fc0:	00552023          	sw	t0,0(a0)

    addi a0, a0, -portWORD_SIZE
10001fc4:	1571                	addi	a0,a0,-4
    store_x a1, 0(a0)                   /* mret value (pxCode parameter) onto the stack. */
10001fc6:	c10c                	sw	a1,0(a0)
    ret
10001fc8:	8082                	ret

10001fca <xPortStartFirstTask>:
/*-----------------------------------------------------------*/

xPortStartFirstTask:
    load_x  sp, pxCurrentTCB            /* Load pxCurrentTCB. */
10001fca:	0001a117          	auipc	sp,0x1a
10001fce:	51e12103          	lw	sp,1310(sp) # 1001c4e8 <pxCurrentTCB>
    load_x  sp, 0( sp )                 /* Read sp from first TCB member. */
10001fd2:	4102                	lw	sp,0(sp)

    load_x  x1, 0( sp ) /* Note for starting the scheduler the exception return address is used as the function return address. */
10001fd4:	4082                	lw	ra,0(sp)

    load_x  x5, 1 * portWORD_SIZE( sp ) /* Initial mstatus into x5 (t0). */
10001fd6:	4292                	lw	t0,4(sp)
    addi    x5, x5, 0x08                /* Set MIE bit so the first task starts with interrupts enabled - required as returns with ret not eret. */
10001fd8:	02a1                	addi	t0,t0,8
    csrw    mstatus, x5                 /* Interrupts enabled from here! */
10001fda:	30029073          	csrw	mstatus,t0

    portasmRESTORE_ADDITIONAL_REGISTERS /* Defined in freertos_risc_v_chip_specific_extensions.h to restore any registers unique to the RISC-V implementation. */

    load_x  x7,  5  * portWORD_SIZE( sp )   /* t2 */
10001fde:	43d2                	lw	t2,20(sp)
    load_x  x8,  6  * portWORD_SIZE( sp )   /* s0/fp */
10001fe0:	4462                	lw	s0,24(sp)
    load_x  x9,  7  * portWORD_SIZE( sp )   /* s1 */
10001fe2:	44f2                	lw	s1,28(sp)
    load_x  x10, 8  * portWORD_SIZE( sp )   /* a0 */
10001fe4:	5502                	lw	a0,32(sp)
    load_x  x11, 9  * portWORD_SIZE( sp )   /* a1 */
10001fe6:	5592                	lw	a1,36(sp)
    load_x  x12, 10 * portWORD_SIZE( sp )   /* a2 */
10001fe8:	5622                	lw	a2,40(sp)
    load_x  x13, 11 * portWORD_SIZE( sp )   /* a3 */
10001fea:	56b2                	lw	a3,44(sp)
    load_x  x14, 12 * portWORD_SIZE( sp )   /* a4 */
10001fec:	5742                	lw	a4,48(sp)
    load_x  x15, 13 * portWORD_SIZE( sp )   /* a5 */
10001fee:	57d2                	lw	a5,52(sp)
#ifndef __riscv_32e
    load_x  x16, 14 * portWORD_SIZE( sp )   /* a6 */
10001ff0:	5862                	lw	a6,56(sp)
    load_x  x17, 15 * portWORD_SIZE( sp )   /* a7 */
10001ff2:	58f2                	lw	a7,60(sp)
    load_x  x18, 16 * portWORD_SIZE( sp )   /* s2 */
10001ff4:	4906                	lw	s2,64(sp)
    load_x  x19, 17 * portWORD_SIZE( sp )   /* s3 */
10001ff6:	4996                	lw	s3,68(sp)
    load_x  x20, 18 * portWORD_SIZE( sp )   /* s4 */
10001ff8:	4a26                	lw	s4,72(sp)
    load_x  x21, 19 * portWORD_SIZE( sp )   /* s5 */
10001ffa:	4ab6                	lw	s5,76(sp)
    load_x  x22, 20 * portWORD_SIZE( sp )   /* s6 */
10001ffc:	4b46                	lw	s6,80(sp)
    load_x  x23, 21 * portWORD_SIZE( sp )   /* s7 */
10001ffe:	4bd6                	lw	s7,84(sp)
    load_x  x24, 22 * portWORD_SIZE( sp )   /* s8 */
10002000:	4c66                	lw	s8,88(sp)
    load_x  x25, 23 * portWORD_SIZE( sp )   /* s9 */
10002002:	4cf6                	lw	s9,92(sp)
    load_x  x26, 24 * portWORD_SIZE( sp )   /* s10 */
10002004:	5d06                	lw	s10,96(sp)
    load_x  x27, 25 * portWORD_SIZE( sp )   /* s11 */
10002006:	5d96                	lw	s11,100(sp)
    load_x  x28, 26 * portWORD_SIZE( sp )   /* t3 */
10002008:	5e26                	lw	t3,104(sp)
    load_x  x29, 27 * portWORD_SIZE( sp )   /* t4 */
1000200a:	5eb6                	lw	t4,108(sp)
    load_x  x30, 28 * portWORD_SIZE( sp )   /* t5 */
1000200c:	5f46                	lw	t5,112(sp)
    load_x  x31, 29 * portWORD_SIZE( sp )   /* t6 */
1000200e:	5fd6                	lw	t6,116(sp)
#endif

    load_x  x5, portCRITICAL_NESTING_OFFSET * portWORD_SIZE( sp )    /* Obtain xCriticalNesting value for this task from task's stack. */
10002010:	52e6                	lw	t0,120(sp)
    load_x  x6, pxCriticalNesting           /* Load the address of xCriticalNesting into x6. */
10002012:	0000b317          	auipc	t1,0xb
10002016:	81632303          	lw	t1,-2026(t1) # 1000c828 <pxCriticalNesting>
    store_x x5, 0( x6 )                     /* Restore the critical nesting value for this task. */
1000201a:	00532023          	sw	t0,0(t1)

    load_x  x5, 3 * portWORD_SIZE( sp )     /* Initial x5 (t0) value. */
1000201e:	42b2                	lw	t0,12(sp)
    load_x  x6, 4 * portWORD_SIZE( sp )     /* Initial x6 (t1) value. */
10002020:	4342                	lw	t1,16(sp)

    addi    sp, sp, portCONTEXT_SIZE
10002022:	07c10113          	addi	sp,sp,124
    ret
10002026:	8082                	ret
/*-----------------------------------------------------------*/

freertos_risc_v_application_exception_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10002028:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
1000202c:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
10002030:	300023f3          	csrr	t2,mstatus
    j .
10002034:	a001                	j	10002034 <xPortStartFirstTask+0x6a>

10002036 <freertos_risc_v_application_interrupt_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_interrupt_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10002036:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
1000203a:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
1000203e:	300023f3          	csrr	t2,mstatus
    j .
10002042:	a001                	j	10002042 <freertos_risc_v_application_interrupt_handler+0xc>

10002044 <freertos_risc_v_exception_handler>:
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_exception_handler
freertos_risc_v_exception_handler:
    portcontextSAVE_EXCEPTION_CONTEXT
10002044:	f8410113          	addi	sp,sp,-124
10002048:	c406                	sw	ra,8(sp)
1000204a:	c616                	sw	t0,12(sp)
1000204c:	c81a                	sw	t1,16(sp)
1000204e:	ca1e                	sw	t2,20(sp)
10002050:	cc22                	sw	s0,24(sp)
10002052:	ce26                	sw	s1,28(sp)
10002054:	d02a                	sw	a0,32(sp)
10002056:	d22e                	sw	a1,36(sp)
10002058:	d432                	sw	a2,40(sp)
1000205a:	d636                	sw	a3,44(sp)
1000205c:	d83a                	sw	a4,48(sp)
1000205e:	da3e                	sw	a5,52(sp)
10002060:	dc42                	sw	a6,56(sp)
10002062:	de46                	sw	a7,60(sp)
10002064:	c0ca                	sw	s2,64(sp)
10002066:	c2ce                	sw	s3,68(sp)
10002068:	c4d2                	sw	s4,72(sp)
1000206a:	c6d6                	sw	s5,76(sp)
1000206c:	c8da                	sw	s6,80(sp)
1000206e:	cade                	sw	s7,84(sp)
10002070:	cce2                	sw	s8,88(sp)
10002072:	cee6                	sw	s9,92(sp)
10002074:	d0ea                	sw	s10,96(sp)
10002076:	d2ee                	sw	s11,100(sp)
10002078:	d4f2                	sw	t3,104(sp)
1000207a:	d6f6                	sw	t4,108(sp)
1000207c:	d8fa                	sw	t5,112(sp)
1000207e:	dafe                	sw	t6,116(sp)
10002080:	0000a297          	auipc	t0,0xa
10002084:	7a42a283          	lw	t0,1956(t0) # 1000c824 <xCriticalNesting>
10002088:	dc96                	sw	t0,120(sp)
1000208a:	300022f3          	csrr	t0,mstatus
1000208e:	c216                	sw	t0,4(sp)
10002090:	0001a297          	auipc	t0,0x1a
10002094:	4582a283          	lw	t0,1112(t0) # 1001c4e8 <pxCurrentTCB>
10002098:	0022a023          	sw	sp,0(t0)
1000209c:	34202573          	csrr	a0,mcause
100020a0:	341025f3          	csrr	a1,mepc
100020a4:	0591                	addi	a1,a1,4
100020a6:	c02e                	sw	a1,0(sp)
100020a8:	00007117          	auipc	sp,0x7
100020ac:	60412103          	lw	sp,1540(sp) # 100096ac <xISRStackTop>
    /* a0 now contains mcause. */
    li t0, 11                           /* 11 == environment call. */
100020b0:	42ad                	li	t0,11
    bne a0, t0, other_exception         /* Not an M environment call, so some other exception. */
100020b2:	06551763          	bne	a0,t0,10002120 <other_exception>
    call vTaskSwitchContext
100020b6:	4ec010ef          	jal	100035a2 <vTaskSwitchContext>
    portcontextRESTORE_CONTEXT
100020ba:	0001a317          	auipc	t1,0x1a
100020be:	42e32303          	lw	t1,1070(t1) # 1001c4e8 <pxCurrentTCB>
100020c2:	00032103          	lw	sp,0(t1)
100020c6:	4282                	lw	t0,0(sp)
100020c8:	34129073          	csrw	mepc,t0
100020cc:	4292                	lw	t0,4(sp)
100020ce:	30029073          	csrw	mstatus,t0
100020d2:	52e6                	lw	t0,120(sp)
100020d4:	0000a317          	auipc	t1,0xa
100020d8:	75432303          	lw	t1,1876(t1) # 1000c828 <pxCriticalNesting>
100020dc:	00532023          	sw	t0,0(t1)
100020e0:	40a2                	lw	ra,8(sp)
100020e2:	42b2                	lw	t0,12(sp)
100020e4:	4342                	lw	t1,16(sp)
100020e6:	43d2                	lw	t2,20(sp)
100020e8:	4462                	lw	s0,24(sp)
100020ea:	44f2                	lw	s1,28(sp)
100020ec:	5502                	lw	a0,32(sp)
100020ee:	5592                	lw	a1,36(sp)
100020f0:	5622                	lw	a2,40(sp)
100020f2:	56b2                	lw	a3,44(sp)
100020f4:	5742                	lw	a4,48(sp)
100020f6:	57d2                	lw	a5,52(sp)
100020f8:	5862                	lw	a6,56(sp)
100020fa:	58f2                	lw	a7,60(sp)
100020fc:	4906                	lw	s2,64(sp)
100020fe:	4996                	lw	s3,68(sp)
10002100:	4a26                	lw	s4,72(sp)
10002102:	4ab6                	lw	s5,76(sp)
10002104:	4b46                	lw	s6,80(sp)
10002106:	4bd6                	lw	s7,84(sp)
10002108:	4c66                	lw	s8,88(sp)
1000210a:	4cf6                	lw	s9,92(sp)
1000210c:	5d06                	lw	s10,96(sp)
1000210e:	5d96                	lw	s11,100(sp)
10002110:	5e26                	lw	t3,104(sp)
10002112:	5eb6                	lw	t4,108(sp)
10002114:	5f46                	lw	t5,112(sp)
10002116:	5fd6                	lw	t6,116(sp)
10002118:	07c10113          	addi	sp,sp,124
1000211c:	30200073          	mret

10002120 <other_exception>:

other_exception:
    call freertos_risc_v_application_exception_handler
10002120:	b04ff0ef          	jal	10001424 <freertos_risc_v_application_exception_handler>
    portcontextRESTORE_CONTEXT
10002124:	0001a317          	auipc	t1,0x1a
10002128:	3c432303          	lw	t1,964(t1) # 1001c4e8 <pxCurrentTCB>
1000212c:	00032103          	lw	sp,0(t1)
10002130:	4282                	lw	t0,0(sp)
10002132:	34129073          	csrw	mepc,t0
10002136:	4292                	lw	t0,4(sp)
10002138:	30029073          	csrw	mstatus,t0
1000213c:	52e6                	lw	t0,120(sp)
1000213e:	0000a317          	auipc	t1,0xa
10002142:	6ea32303          	lw	t1,1770(t1) # 1000c828 <pxCriticalNesting>
10002146:	00532023          	sw	t0,0(t1)
1000214a:	40a2                	lw	ra,8(sp)
1000214c:	42b2                	lw	t0,12(sp)
1000214e:	4342                	lw	t1,16(sp)
10002150:	43d2                	lw	t2,20(sp)
10002152:	4462                	lw	s0,24(sp)
10002154:	44f2                	lw	s1,28(sp)
10002156:	5502                	lw	a0,32(sp)
10002158:	5592                	lw	a1,36(sp)
1000215a:	5622                	lw	a2,40(sp)
1000215c:	56b2                	lw	a3,44(sp)
1000215e:	5742                	lw	a4,48(sp)
10002160:	57d2                	lw	a5,52(sp)
10002162:	5862                	lw	a6,56(sp)
10002164:	58f2                	lw	a7,60(sp)
10002166:	4906                	lw	s2,64(sp)
10002168:	4996                	lw	s3,68(sp)
1000216a:	4a26                	lw	s4,72(sp)
1000216c:	4ab6                	lw	s5,76(sp)
1000216e:	4b46                	lw	s6,80(sp)
10002170:	4bd6                	lw	s7,84(sp)
10002172:	4c66                	lw	s8,88(sp)
10002174:	4cf6                	lw	s9,92(sp)
10002176:	5d06                	lw	s10,96(sp)
10002178:	5d96                	lw	s11,100(sp)
1000217a:	5e26                	lw	t3,104(sp)
1000217c:	5eb6                	lw	t4,108(sp)
1000217e:	5f46                	lw	t5,112(sp)
10002180:	5fd6                	lw	t6,116(sp)
10002182:	07c10113          	addi	sp,sp,124
10002186:	30200073          	mret

1000218a <freertos_risc_v_mtimer_interrupt_handler>:
    portcontextRESTORE_CONTEXT
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_mtimer_interrupt_handler
freertos_risc_v_mtimer_interrupt_handler:
    portcontextSAVE_INTERRUPT_CONTEXT
1000218a:	f8410113          	addi	sp,sp,-124
1000218e:	c406                	sw	ra,8(sp)
10002190:	c616                	sw	t0,12(sp)
10002192:	c81a                	sw	t1,16(sp)
10002194:	ca1e                	sw	t2,20(sp)
10002196:	cc22                	sw	s0,24(sp)
10002198:	ce26                	sw	s1,28(sp)
1000219a:	d02a                	sw	a0,32(sp)
1000219c:	d22e                	sw	a1,36(sp)
1000219e:	d432                	sw	a2,40(sp)
100021a0:	d636                	sw	a3,44(sp)
100021a2:	d83a                	sw	a4,48(sp)
100021a4:	da3e                	sw	a5,52(sp)
100021a6:	dc42                	sw	a6,56(sp)
100021a8:	de46                	sw	a7,60(sp)
100021aa:	c0ca                	sw	s2,64(sp)
100021ac:	c2ce                	sw	s3,68(sp)
100021ae:	c4d2                	sw	s4,72(sp)
100021b0:	c6d6                	sw	s5,76(sp)
100021b2:	c8da                	sw	s6,80(sp)
100021b4:	cade                	sw	s7,84(sp)
100021b6:	cce2                	sw	s8,88(sp)
100021b8:	cee6                	sw	s9,92(sp)
100021ba:	d0ea                	sw	s10,96(sp)
100021bc:	d2ee                	sw	s11,100(sp)
100021be:	d4f2                	sw	t3,104(sp)
100021c0:	d6f6                	sw	t4,108(sp)
100021c2:	d8fa                	sw	t5,112(sp)
100021c4:	dafe                	sw	t6,116(sp)
100021c6:	0000a297          	auipc	t0,0xa
100021ca:	65e2a283          	lw	t0,1630(t0) # 1000c824 <xCriticalNesting>
100021ce:	dc96                	sw	t0,120(sp)
100021d0:	300022f3          	csrr	t0,mstatus
100021d4:	c216                	sw	t0,4(sp)
100021d6:	0001a297          	auipc	t0,0x1a
100021da:	3122a283          	lw	t0,786(t0) # 1001c4e8 <pxCurrentTCB>
100021de:	0022a023          	sw	sp,0(t0)
100021e2:	34202573          	csrr	a0,mcause
100021e6:	341025f3          	csrr	a1,mepc
100021ea:	c02e                	sw	a1,0(sp)
100021ec:	00007117          	auipc	sp,0x7
100021f0:	4c012103          	lw	sp,1216(sp) # 100096ac <xISRStackTop>
    portUPDATE_MTIMER_COMPARE_REGISTER
100021f4:	0001e517          	auipc	a0,0x1e
100021f8:	4a452503          	lw	a0,1188(a0) # 10020698 <pullMachineTimerCompareRegister>
100021fc:	0000a597          	auipc	a1,0xa
10002200:	6245a583          	lw	a1,1572(a1) # 1000c820 <pullNextTime>
10002204:	577d                	li	a4,-1
10002206:	4190                	lw	a2,0(a1)
10002208:	41d4                	lw	a3,4(a1)
1000220a:	c118                	sw	a4,0(a0)
1000220c:	c154                	sw	a3,4(a0)
1000220e:	c110                	sw	a2,0(a0)
10002210:	00007297          	auipc	t0,0x7
10002214:	4a02a283          	lw	t0,1184(t0) # 100096b0 <uxTimerIncrementsForOneTick>
10002218:	00c28733          	add	a4,t0,a2
1000221c:	00c73333          	sltu	t1,a4,a2
10002220:	006683b3          	add	t2,a3,t1
10002224:	c198                	sw	a4,0(a1)
10002226:	0075a223          	sw	t2,4(a1)
    call xTaskIncrementTick
1000222a:	098010ef          	jal	100032c2 <xTaskIncrementTick>
    beqz a0, exit_without_context_switch    /* Don't switch context if incrementing tick didn't unblock a task. */
1000222e:	c119                	beqz	a0,10002234 <exit_without_context_switch>
    call vTaskSwitchContext
10002230:	372010ef          	jal	100035a2 <vTaskSwitchContext>

10002234 <exit_without_context_switch>:
exit_without_context_switch:
    portcontextRESTORE_CONTEXT
10002234:	0001a317          	auipc	t1,0x1a
10002238:	2b432303          	lw	t1,692(t1) # 1001c4e8 <pxCurrentTCB>
1000223c:	00032103          	lw	sp,0(t1)
10002240:	4282                	lw	t0,0(sp)
10002242:	34129073          	csrw	mepc,t0
10002246:	4292                	lw	t0,4(sp)
10002248:	30029073          	csrw	mstatus,t0
1000224c:	52e6                	lw	t0,120(sp)
1000224e:	0000a317          	auipc	t1,0xa
10002252:	5da32303          	lw	t1,1498(t1) # 1000c828 <pxCriticalNesting>
10002256:	00532023          	sw	t0,0(t1)
1000225a:	40a2                	lw	ra,8(sp)
1000225c:	42b2                	lw	t0,12(sp)
1000225e:	4342                	lw	t1,16(sp)
10002260:	43d2                	lw	t2,20(sp)
10002262:	4462                	lw	s0,24(sp)
10002264:	44f2                	lw	s1,28(sp)
10002266:	5502                	lw	a0,32(sp)
10002268:	5592                	lw	a1,36(sp)
1000226a:	5622                	lw	a2,40(sp)
1000226c:	56b2                	lw	a3,44(sp)
1000226e:	5742                	lw	a4,48(sp)
10002270:	57d2                	lw	a5,52(sp)
10002272:	5862                	lw	a6,56(sp)
10002274:	58f2                	lw	a7,60(sp)
10002276:	4906                	lw	s2,64(sp)
10002278:	4996                	lw	s3,68(sp)
1000227a:	4a26                	lw	s4,72(sp)
1000227c:	4ab6                	lw	s5,76(sp)
1000227e:	4b46                	lw	s6,80(sp)
10002280:	4bd6                	lw	s7,84(sp)
10002282:	4c66                	lw	s8,88(sp)
10002284:	4cf6                	lw	s9,92(sp)
10002286:	5d06                	lw	s10,96(sp)
10002288:	5d96                	lw	s11,100(sp)
1000228a:	5e26                	lw	t3,104(sp)
1000228c:	5eb6                	lw	t4,108(sp)
1000228e:	5f46                	lw	t5,112(sp)
10002290:	5fd6                	lw	t6,116(sp)
10002292:	07c10113          	addi	sp,sp,124
10002296:	30200073          	mret
1000229a:	0000                	unimp
1000229c:	0000                	unimp
	...

100022a0 <vector_table>:
.extern freertos_risc_v_mtimer_interrupt_handler
.section .text, "ax"
.option norvc
.align 4
vector_table:
	j pre_exception_handler //User software interrupt / Exception entry handler
100022a0:	994ff06f          	j	10001434 <pre_exception_handler>
	j _start_trap   //Supervisor software interrupt
100022a4:	eddfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100022a8:	ed9fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine software interrupt
100022ac:	ed5fd06f          	j	10000180 <_start_trap>
	j _start_trap   //User timer interrupt
100022b0:	ed1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor timer interrupt
100022b4:	ecdfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100022b8:	ec9fd06f          	j	10000180 <_start_trap>
	j freertos_risc_v_mtimer_interrupt_handler   //Machine timer interrupt
100022bc:	ecfff06f          	j	1000218a <freertos_risc_v_mtimer_interrupt_handler>
	j _start_trap   //User external interrupt
100022c0:	ec1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor external interrupt
100022c4:	ebdfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100022c8:	eb9fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine external interrupt
100022cc:	eb5fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100022d0:	eb1fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100022d4:	eadfd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100022d8:	ea9fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100022dc:	ea5fd06f          	j	10000180 <_start_trap>
	j _start_trap   //Uncorrectable error in the register file - early indication
100022e0:	ea1fd06f          	j	10000180 <_start_trap>
    j _fcer_irq_handler //Fetch correctable error
100022e4:	0180006f          	j	100022fc <_fcer_irq_handler>
    j _lcer_irq_handler //Load correctable error
100022e8:	02c0006f          	j	10002314 <_lcer_irq_handler>
    j _start_trap   //NMI - Fetch uncorrectable error
100022ec:	e95fd06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Load uncorrectable error
100022f0:	e91fd06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Register-file uncorrectable error during execution
100022f4:	e8dfd06f          	j	10000180 <_start_trap>

100022f8 <_exc_handler>:

_exc_handler:
    tail abort
100022f8:	f6bfd06f          	j	10000262 <abort>

100022fc <_fcer_irq_handler>:

_fcer_irq_handler:
    csrw mscratch, a0   //save context of a0
100022fc:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10002300:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
10002304:	fc002573          	csrr	a0,0xfc0
    /* It is not detectable whether the error is on lower or upper 16-bits of unaligned RVI
       For the sake of simplicity, we always correct also the following aligned address */
    lw a1, 0x4(a0)      //load value with correctable error - the error is corrected during loading
10002308:	00452583          	lw	a1,4(a0)
    sw a1, 0x4(a0)      //store corrected value
1000230c:	00b52223          	sw	a1,4(a0)
    j _cer_irq_finish   //finish the correction
10002310:	0100006f          	j	10002320 <_cer_irq_finish>

10002314 <_lcer_irq_handler>:

_lcer_irq_handler:
    csrw mscratch, a0   //save context of a0
10002314:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10002318:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
1000231c:	fc002573          	csrr	a0,0xfc0

10002320 <_cer_irq_finish>:
_cer_irq_finish:
    lw a1, 0x0(a0)      //load value with correctable error - the error is corrected during loading
10002320:	00052583          	lw	a1,0(a0)
    sw a1, 0x0(a0)      //store corrected value
10002324:	00b52023          	sw	a1,0(a0)
    /* Since the maddrerr CSR holds the address value for both, fetch and load, it is required to clear 
       both interrupt sources. The maddrerr is not rewritten if one of the interrupt is already pending. */
    li a0, 3            
10002328:	00300513          	li	a0,3
	slli a0, a0, 13
1000232c:	00d51513          	slli	a0,a0,0xd
    csrc mip, a0        //clear interrupts
10002330:	34453073          	csrc	mip,a0
    csrr a0, mscratch   //restore context of a0
10002334:	34002573          	csrr	a0,mscratch
    csrr a1, mcause     //restore context of a1
10002338:	342025f3          	csrr	a1,mcause
    mret                //return to execute the corrected instruction 
1000233c:	30200073          	mret

10002340 <puts>:
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

ssize_t puts(char *char_ptr, size_t len)
{
10002340:	7179                	addi	sp,sp,-48
10002342:	d606                	sw	ra,44(sp)
10002344:	d422                	sw	s0,40(sp)
10002346:	1800                	addi	s0,sp,48
10002348:	fca42e23          	sw	a0,-36(s0)
1000234c:	fcb42c23          	sw	a1,-40(s0)
    const char *end_ptr = char_ptr + len;
10002350:	fdc42703          	lw	a4,-36(s0)
10002354:	fd842783          	lw	a5,-40(s0)
10002358:	97ba                	add	a5,a5,a4
1000235a:	fef42623          	sw	a5,-20(s0)
    while (char_ptr != end_ptr)
1000235e:	a829                	j	10002378 <.L2>

10002360 <.L3>:
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
10002360:	fdc42783          	lw	a5,-36(s0)
10002364:	0007c703          	lbu	a4,0(a5)
10002368:	800007b7          	lui	a5,0x80000
1000236c:	c398                	sw	a4,0(a5)
        char_ptr++;
1000236e:	fdc42783          	lw	a5,-36(s0)
10002372:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ff00001>
10002374:	fcf42e23          	sw	a5,-36(s0)

10002378 <.L2>:
    while (char_ptr != end_ptr)
10002378:	fdc42703          	lw	a4,-36(s0)
1000237c:	fec42783          	lw	a5,-20(s0)
10002380:	fef710e3          	bne	a4,a5,10002360 <.L3>
    }
    return len;
10002384:	fd842783          	lw	a5,-40(s0)
}
10002388:	853e                	mv	a0,a5
1000238a:	50b2                	lw	ra,44(sp)
1000238c:	5422                	lw	s0,40(sp)
1000238e:	6145                	addi	sp,sp,48
10002390:	8082                	ret

10002392 <get_cycles>:
    *_t = (uint64_t)tmp1 << 32 | (uint64_t)tmp2;

uint64_t cycles;

uint64_t get_cycles()
{
10002392:	1101                	addi	sp,sp,-32
10002394:	ce06                	sw	ra,28(sp)
10002396:	cc22                	sw	s0,24(sp)
10002398:	1000                	addi	s0,sp,32

1000239a <.L6>:
    GETMYTIME(&cycles);
1000239a:	b8002ef3          	csrr	t4,mcycleh
1000239e:	b0002e73          	csrr	t3,mcycle
100023a2:	b8002373          	csrr	t1,mcycleh
100023a6:	ffd42623          	sw	t4,-20(s0)
100023aa:	ffc42423          	sw	t3,-24(s0)
100023ae:	fe642223          	sw	t1,-28(s0)
100023b2:	fec42e03          	lw	t3,-20(s0)
100023b6:	fe442303          	lw	t1,-28(s0)
100023ba:	fe6e10e3          	bne	t3,t1,1000239a <.L6>
100023be:	fec42303          	lw	t1,-20(s0)
100023c2:	881a                	mv	a6,t1
100023c4:	4881                	li	a7,0
100023c6:	00081793          	slli	a5,a6,0x0
100023ca:	4701                	li	a4,0
100023cc:	fe842803          	lw	a6,-24(s0)
100023d0:	8642                	mv	a2,a6
100023d2:	4681                	li	a3,0
100023d4:	00c76533          	or	a0,a4,a2
100023d8:	00d7e5b3          	or	a1,a5,a3
100023dc:	1000d7b7          	lui	a5,0x1000d
100023e0:	8ca7a823          	sw	a0,-1840(a5) # 1000c8d0 <cycles>
100023e4:	8cb7aa23          	sw	a1,-1836(a5)
    return cycles;
100023e8:	1000d7b7          	lui	a5,0x1000d
100023ec:	8d07a703          	lw	a4,-1840(a5) # 1000c8d0 <cycles>
100023f0:	8d47a783          	lw	a5,-1836(a5)
}
100023f4:	853a                	mv	a0,a4
100023f6:	85be                	mv	a1,a5
100023f8:	40f2                	lw	ra,28(sp)
100023fa:	4462                	lw	s0,24(sp)
100023fc:	6105                	addi	sp,sp,32
100023fe:	8082                	ret

10002400 <_exit>:

void _exit(int exit_status)
{
10002400:	1101                	addi	sp,sp,-32
10002402:	ce06                	sw	ra,28(sp)
10002404:	cc22                	sw	s0,24(sp)
10002406:	1000                	addi	s0,sp,32
10002408:	fea42623          	sw	a0,-20(s0)
    *(volatile int *)EXIT_REG = exit_status;
1000240c:	800007b7          	lui	a5,0x80000
10002410:	0791                	addi	a5,a5,4 # 80000004 <__sstack+0x6ff00004>
10002412:	fec42703          	lw	a4,-20(s0)
10002416:	c398                	sw	a4,0(a5)
}
10002418:	0001                	nop
1000241a:	40f2                	lw	ra,28(sp)
1000241c:	4462                	lw	s0,24(sp)
1000241e:	6105                	addi	sp,sp,32
10002420:	8082                	ret

10002422 <pvPortMalloc>:
PRIVILEGED_DATA static size_t xNumberOfSuccessfulFrees = ( size_t ) 0U;

/*-----------------------------------------------------------*/

void * pvPortMalloc( size_t xWantedSize )
{
10002422:	7139                	addi	sp,sp,-64
10002424:	de06                	sw	ra,60(sp)
10002426:	dc22                	sw	s0,56(sp)
10002428:	0080                	addi	s0,sp,64
1000242a:	fca42623          	sw	a0,-52(s0)
    BlockLink_t * pxBlock;
    BlockLink_t * pxPreviousBlock;
    BlockLink_t * pxNewBlockLink;
    void * pvReturn = NULL;
1000242e:	fe042223          	sw	zero,-28(s0)
    size_t xAdditionalRequiredSize;
    size_t xAllocatedBlockSize = 0;
10002432:	fe042023          	sw	zero,-32(s0)

    if( xWantedSize > 0 )
10002436:	fcc42783          	lw	a5,-52(s0)
1000243a:	cfb9                	beqz	a5,10002498 <.L2>
    {
        /* The wanted size must be increased so it can contain a BlockLink_t
         * structure in addition to the requested amount of bytes. */
        if( heapADD_WILL_OVERFLOW( xWantedSize, xHeapStructSize ) == 0 )
1000243c:	47c1                	li	a5,16
1000243e:	fff7c793          	not	a5,a5
10002442:	fcc42703          	lw	a4,-52(s0)
10002446:	04e7e763          	bltu	a5,a4,10002494 <.L3>
        {
            xWantedSize += xHeapStructSize;
1000244a:	47c1                	li	a5,16
1000244c:	fcc42703          	lw	a4,-52(s0)
10002450:	97ba                	add	a5,a5,a4
10002452:	fcf42623          	sw	a5,-52(s0)

            /* Ensure that blocks are always aligned to the required number
             * of bytes. */
            if( ( xWantedSize & portBYTE_ALIGNMENT_MASK ) != 0x00 )
10002456:	fcc42783          	lw	a5,-52(s0)
1000245a:	8bbd                	andi	a5,a5,15
1000245c:	cf95                	beqz	a5,10002498 <.L2>
            {
                /* Byte alignment required. */
                xAdditionalRequiredSize = portBYTE_ALIGNMENT - ( xWantedSize & portBYTE_ALIGNMENT_MASK );
1000245e:	fcc42783          	lw	a5,-52(s0)
10002462:	8bbd                	andi	a5,a5,15
10002464:	4741                	li	a4,16
10002466:	40f707b3          	sub	a5,a4,a5
1000246a:	fcf42e23          	sw	a5,-36(s0)

                if( heapADD_WILL_OVERFLOW( xWantedSize, xAdditionalRequiredSize ) == 0 )
1000246e:	fdc42783          	lw	a5,-36(s0)
10002472:	fff7c793          	not	a5,a5
10002476:	fcc42703          	lw	a4,-52(s0)
1000247a:	00e7ea63          	bltu	a5,a4,1000248e <.L4>
                {
                    xWantedSize += xAdditionalRequiredSize;
1000247e:	fcc42703          	lw	a4,-52(s0)
10002482:	fdc42783          	lw	a5,-36(s0)
10002486:	97ba                	add	a5,a5,a4
10002488:	fcf42623          	sw	a5,-52(s0)
1000248c:	a031                	j	10002498 <.L2>

1000248e <.L4>:
                }
                else
                {
                    xWantedSize = 0;
1000248e:	fc042623          	sw	zero,-52(s0)
10002492:	a019                	j	10002498 <.L2>

10002494 <.L3>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        else
        {
            xWantedSize = 0;
10002494:	fc042623          	sw	zero,-52(s0)

10002498 <.L2>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    vTaskSuspendAll();
10002498:	327000ef          	jal	10002fbe <vTaskSuspendAll>
    {
        /* If this is the first call to malloc then the heap will require
         * initialisation to setup the list of free blocks. */
        if( pxEnd == NULL )
1000249c:	1001c7b7          	lui	a5,0x1001c
100024a0:	4d47a783          	lw	a5,1236(a5) # 1001c4d4 <pxEnd>
100024a4:	e391                	bnez	a5,100024a8 <.L5>
        {
            prvHeapInit();
100024a6:	2439                	jal	100026b4 <prvHeapInit>

100024a8 <.L5>:

        /* Check the block size we are trying to allocate is not so large that the
         * top bit is set.  The top bit of the block size member of the BlockLink_t
         * structure is used to determine who owns the block - the application or
         * the kernel, so it must be free. */
        if( heapBLOCK_SIZE_IS_VALID( xWantedSize ) != 0 )
100024a8:	fcc42783          	lw	a5,-52(s0)
100024ac:	1407c963          	bltz	a5,100025fe <.L6>
        {
            if( ( xWantedSize > 0 ) && ( xWantedSize <= xFreeBytesRemaining ) )
100024b0:	fcc42783          	lw	a5,-52(s0)
100024b4:	14078563          	beqz	a5,100025fe <.L6>
100024b8:	1001c7b7          	lui	a5,0x1001c
100024bc:	4d87a783          	lw	a5,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
100024c0:	fcc42703          	lw	a4,-52(s0)
100024c4:	12e7ed63          	bltu	a5,a4,100025fe <.L6>
            {
                /* Traverse the list from the start (lowest address) block until
                 * one of adequate size is found. */
                pxPreviousBlock = &xStart;
100024c8:	1001c7b7          	lui	a5,0x1001c
100024cc:	4cc78793          	addi	a5,a5,1228 # 1001c4cc <xStart>
100024d0:	fef42423          	sw	a5,-24(s0)
                pxBlock = heapPROTECT_BLOCK_POINTER( xStart.pxNextFreeBlock );
100024d4:	1001c7b7          	lui	a5,0x1001c
100024d8:	4cc78793          	addi	a5,a5,1228 # 1001c4cc <xStart>
100024dc:	439c                	lw	a5,0(a5)
100024de:	fef42623          	sw	a5,-20(s0)
                heapVALIDATE_BLOCK_POINTER( pxBlock );

                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
100024e2:	a811                	j	100024f6 <.L7>

100024e4 <.L9>:
                {
                    pxPreviousBlock = pxBlock;
100024e4:	fec42783          	lw	a5,-20(s0)
100024e8:	fef42423          	sw	a5,-24(s0)
                    pxBlock = heapPROTECT_BLOCK_POINTER( pxBlock->pxNextFreeBlock );
100024ec:	fec42783          	lw	a5,-20(s0)
100024f0:	439c                	lw	a5,0(a5)
100024f2:	fef42623          	sw	a5,-20(s0)

100024f6 <.L7>:
                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
100024f6:	fec42783          	lw	a5,-20(s0)
100024fa:	43dc                	lw	a5,4(a5)
100024fc:	fcc42703          	lw	a4,-52(s0)
10002500:	00e7f663          	bgeu	a5,a4,1000250c <.L8>
10002504:	fec42783          	lw	a5,-20(s0)
10002508:	439c                	lw	a5,0(a5)
1000250a:	ffe9                	bnez	a5,100024e4 <.L9>

1000250c <.L8>:
                    heapVALIDATE_BLOCK_POINTER( pxBlock );
                }

                /* If the end marker was reached then a block of adequate size
                 * was not found. */
                if( pxBlock != pxEnd )
1000250c:	1001c7b7          	lui	a5,0x1001c
10002510:	4d47a783          	lw	a5,1236(a5) # 1001c4d4 <pxEnd>
10002514:	fec42703          	lw	a4,-20(s0)
10002518:	0ef70363          	beq	a4,a5,100025fe <.L6>
                {
                    /* Return the memory space pointed to - jumping over the
                     * BlockLink_t structure at its start. */
                    pvReturn = ( void * ) ( ( ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxPreviousBlock->pxNextFreeBlock ) ) + xHeapStructSize );
1000251c:	fe842783          	lw	a5,-24(s0)
10002520:	4398                	lw	a4,0(a5)
10002522:	47c1                	li	a5,16
10002524:	97ba                	add	a5,a5,a4
10002526:	fef42223          	sw	a5,-28(s0)
                    heapVALIDATE_BLOCK_POINTER( pvReturn );

                    /* This block is being returned for use so must be taken out
                     * of the list of free blocks. */
                    pxPreviousBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
1000252a:	fec42783          	lw	a5,-20(s0)
1000252e:	4398                	lw	a4,0(a5)
10002530:	fe842783          	lw	a5,-24(s0)
10002534:	c398                	sw	a4,0(a5)

                    /* If the block is larger than required it can be split into
                     * two. */
                    configASSERT( heapSUBTRACT_WILL_UNDERFLOW( pxBlock->xBlockSize, xWantedSize ) == 0 );

                    if( ( pxBlock->xBlockSize - xWantedSize ) > heapMINIMUM_BLOCK_SIZE )
10002536:	fec42783          	lw	a5,-20(s0)
1000253a:	43d8                	lw	a4,4(a5)
1000253c:	fcc42783          	lw	a5,-52(s0)
10002540:	8f1d                	sub	a4,a4,a5
10002542:	47c1                	li	a5,16
10002544:	0786                	slli	a5,a5,0x1
10002546:	04e7f263          	bgeu	a5,a4,1000258a <.L10>
                    {
                        /* This block is to be split into two.  Create a new
                         * block following the number of bytes requested. The void
                         * cast is used to prevent byte alignment warnings from the
                         * compiler. */
                        pxNewBlockLink = ( void * ) ( ( ( uint8_t * ) pxBlock ) + xWantedSize );
1000254a:	fec42703          	lw	a4,-20(s0)
1000254e:	fcc42783          	lw	a5,-52(s0)
10002552:	97ba                	add	a5,a5,a4
10002554:	fcf42c23          	sw	a5,-40(s0)
                        configASSERT( ( ( ( size_t ) pxNewBlockLink ) & portBYTE_ALIGNMENT_MASK ) == 0 );

                        /* Calculate the sizes of two blocks split from the
                         * single block. */
                        pxNewBlockLink->xBlockSize = pxBlock->xBlockSize - xWantedSize;
10002558:	fec42783          	lw	a5,-20(s0)
1000255c:	43d8                	lw	a4,4(a5)
1000255e:	fcc42783          	lw	a5,-52(s0)
10002562:	8f1d                	sub	a4,a4,a5
10002564:	fd842783          	lw	a5,-40(s0)
10002568:	c3d8                	sw	a4,4(a5)
                        pxBlock->xBlockSize = xWantedSize;
1000256a:	fec42783          	lw	a5,-20(s0)
1000256e:	fcc42703          	lw	a4,-52(s0)
10002572:	c3d8                	sw	a4,4(a5)

                        /* Insert the new block into the list of free blocks. */
                        pxNewBlockLink->pxNextFreeBlock = pxPreviousBlock->pxNextFreeBlock;
10002574:	fe842783          	lw	a5,-24(s0)
10002578:	4398                	lw	a4,0(a5)
1000257a:	fd842783          	lw	a5,-40(s0)
1000257e:	c398                	sw	a4,0(a5)
                        pxPreviousBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxNewBlockLink );
10002580:	fe842783          	lw	a5,-24(s0)
10002584:	fd842703          	lw	a4,-40(s0)
10002588:	c398                	sw	a4,0(a5)

1000258a <.L10>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xFreeBytesRemaining -= pxBlock->xBlockSize;
1000258a:	1001c7b7          	lui	a5,0x1001c
1000258e:	4d87a703          	lw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
10002592:	fec42783          	lw	a5,-20(s0)
10002596:	43dc                	lw	a5,4(a5)
10002598:	8f1d                	sub	a4,a4,a5
1000259a:	1001c7b7          	lui	a5,0x1001c
1000259e:	4ce7ac23          	sw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>

                    if( xFreeBytesRemaining < xMinimumEverFreeBytesRemaining )
100025a2:	1001c7b7          	lui	a5,0x1001c
100025a6:	4d87a703          	lw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
100025aa:	1001c7b7          	lui	a5,0x1001c
100025ae:	4dc7a783          	lw	a5,1244(a5) # 1001c4dc <xMinimumEverFreeBytesRemaining>
100025b2:	00f77a63          	bgeu	a4,a5,100025c6 <.L11>
                    {
                        xMinimumEverFreeBytesRemaining = xFreeBytesRemaining;
100025b6:	1001c7b7          	lui	a5,0x1001c
100025ba:	4d87a703          	lw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
100025be:	1001c7b7          	lui	a5,0x1001c
100025c2:	4ce7ae23          	sw	a4,1244(a5) # 1001c4dc <xMinimumEverFreeBytesRemaining>

100025c6 <.L11>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xAllocatedBlockSize = pxBlock->xBlockSize;
100025c6:	fec42783          	lw	a5,-20(s0)
100025ca:	43dc                	lw	a5,4(a5)
100025cc:	fef42023          	sw	a5,-32(s0)

                    /* The block is being returned - it is allocated and owned
                     * by the application and has no "next" block. */
                    heapALLOCATE_BLOCK( pxBlock );
100025d0:	fec42783          	lw	a5,-20(s0)
100025d4:	43d8                	lw	a4,4(a5)
100025d6:	800007b7          	lui	a5,0x80000
100025da:	8f5d                	or	a4,a4,a5
100025dc:	fec42783          	lw	a5,-20(s0)
100025e0:	c3d8                	sw	a4,4(a5)
                    pxBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
100025e2:	fec42783          	lw	a5,-20(s0)
100025e6:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ff00000>
                    xNumberOfSuccessfulAllocations++;
100025ea:	1001c7b7          	lui	a5,0x1001c
100025ee:	4e07a783          	lw	a5,1248(a5) # 1001c4e0 <xNumberOfSuccessfulAllocations>
100025f2:	00178713          	addi	a4,a5,1
100025f6:	1001c7b7          	lui	a5,0x1001c
100025fa:	4ee7a023          	sw	a4,1248(a5) # 1001c4e0 <xNumberOfSuccessfulAllocations>

100025fe <.L6>:
        traceMALLOC( pvReturn, xAllocatedBlockSize );

        /* Prevent compiler warnings when trace macros are not used. */
        ( void ) xAllocatedBlockSize;
    }
    ( void ) xTaskResumeAll();
100025fe:	1e7000ef          	jal	10002fe4 <xTaskResumeAll>

    #if ( configUSE_MALLOC_FAILED_HOOK == 1 )
    {
        if( pvReturn == NULL )
10002602:	fe442783          	lw	a5,-28(s0)
10002606:	e391                	bnez	a5,1000260a <.L12>
        {
            vApplicationMallocFailedHook();
10002608:	38d1                	jal	10001edc <vApplicationMallocFailedHook>

1000260a <.L12>:
        }
    }
    #endif /* if ( configUSE_MALLOC_FAILED_HOOK == 1 ) */

    configASSERT( ( ( ( size_t ) pvReturn ) & ( size_t ) portBYTE_ALIGNMENT_MASK ) == 0 );
    return pvReturn;
1000260a:	fe442783          	lw	a5,-28(s0)
}
1000260e:	853e                	mv	a0,a5
10002610:	50f2                	lw	ra,60(sp)
10002612:	5462                	lw	s0,56(sp)
10002614:	6121                	addi	sp,sp,64
10002616:	8082                	ret

10002618 <vPortFree>:
/*-----------------------------------------------------------*/

void vPortFree( void * pv )
{
10002618:	7179                	addi	sp,sp,-48
1000261a:	d606                	sw	ra,44(sp)
1000261c:	d422                	sw	s0,40(sp)
1000261e:	1800                	addi	s0,sp,48
10002620:	fca42e23          	sw	a0,-36(s0)
    uint8_t * puc = ( uint8_t * ) pv;
10002624:	fdc42783          	lw	a5,-36(s0)
10002628:	fef42623          	sw	a5,-20(s0)
    BlockLink_t * pxLink;

    if( pv != NULL )
1000262c:	fdc42783          	lw	a5,-36(s0)
10002630:	cfad                	beqz	a5,100026aa <.L16>
    {
        /* The memory being freed will have an BlockLink_t structure immediately
         * before it. */
        puc -= xHeapStructSize;
10002632:	47c1                	li	a5,16
10002634:	40f007b3          	neg	a5,a5
10002638:	fec42703          	lw	a4,-20(s0)
1000263c:	97ba                	add	a5,a5,a4
1000263e:	fef42623          	sw	a5,-20(s0)

        /* This casting is to keep the compiler from issuing warnings. */
        pxLink = ( void * ) puc;
10002642:	fec42783          	lw	a5,-20(s0)
10002646:	fef42423          	sw	a5,-24(s0)

        heapVALIDATE_BLOCK_POINTER( pxLink );
        configASSERT( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 );
        configASSERT( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) );

        if( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 )
1000264a:	fe842783          	lw	a5,-24(s0)
1000264e:	43dc                	lw	a5,4(a5)
10002650:	0407dd63          	bgez	a5,100026aa <.L16>
        {
            if( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) )
10002654:	fe842783          	lw	a5,-24(s0)
10002658:	439c                	lw	a5,0(a5)
1000265a:	eba1                	bnez	a5,100026aa <.L16>
            {
                /* The block is being returned to the heap - it is no longer
                 * allocated. */
                heapFREE_BLOCK( pxLink );
1000265c:	fe842783          	lw	a5,-24(s0)
10002660:	43d8                	lw	a4,4(a5)
10002662:	800007b7          	lui	a5,0x80000
10002666:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6fefffff>
10002668:	8f7d                	and	a4,a4,a5
1000266a:	fe842783          	lw	a5,-24(s0)
1000266e:	c3d8                	sw	a4,4(a5)
                        ( void ) memset( puc + xHeapStructSize, 0, pxLink->xBlockSize - xHeapStructSize );
                    }
                }
                #endif

                vTaskSuspendAll();
10002670:	14f000ef          	jal	10002fbe <vTaskSuspendAll>
                {
                    /* Add this block to the list of free blocks. */
                    xFreeBytesRemaining += pxLink->xBlockSize;
10002674:	fe842783          	lw	a5,-24(s0)
10002678:	43d8                	lw	a4,4(a5)
1000267a:	1001c7b7          	lui	a5,0x1001c
1000267e:	4d87a783          	lw	a5,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
10002682:	973e                	add	a4,a4,a5
10002684:	1001c7b7          	lui	a5,0x1001c
10002688:	4ce7ac23          	sw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
                    traceFREE( pv, pxLink->xBlockSize );
                    prvInsertBlockIntoFreeList( ( ( BlockLink_t * ) pxLink ) );
1000268c:	fe842503          	lw	a0,-24(s0)
10002690:	221d                	jal	100027b6 <prvInsertBlockIntoFreeList>
                    xNumberOfSuccessfulFrees++;
10002692:	1001c7b7          	lui	a5,0x1001c
10002696:	4e47a783          	lw	a5,1252(a5) # 1001c4e4 <xNumberOfSuccessfulFrees>
1000269a:	00178713          	addi	a4,a5,1
1000269e:	1001c7b7          	lui	a5,0x1001c
100026a2:	4ee7a223          	sw	a4,1252(a5) # 1001c4e4 <xNumberOfSuccessfulFrees>
                }
                ( void ) xTaskResumeAll();
100026a6:	13f000ef          	jal	10002fe4 <xTaskResumeAll>

100026aa <.L16>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
}
100026aa:	0001                	nop
100026ac:	50b2                	lw	ra,44(sp)
100026ae:	5422                	lw	s0,40(sp)
100026b0:	6145                	addi	sp,sp,48
100026b2:	8082                	ret

100026b4 <prvHeapInit>:
    return pv;
}
/*-----------------------------------------------------------*/

static void prvHeapInit( void ) /* PRIVILEGED_FUNCTION */
{
100026b4:	1101                	addi	sp,sp,-32
100026b6:	ce06                	sw	ra,28(sp)
100026b8:	cc22                	sw	s0,24(sp)
100026ba:	1000                	addi	s0,sp,32
    BlockLink_t * pxFirstFreeBlock;
    portPOINTER_SIZE_TYPE uxStartAddress, uxEndAddress;
    size_t xTotalHeapSize = configTOTAL_HEAP_SIZE;
100026bc:	67c1                	lui	a5,0x10
100026be:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Ldebug_info0+0x11ba>
100026c2:	fef42423          	sw	a5,-24(s0)

    /* Ensure the heap starts on a correctly aligned boundary. */
    uxStartAddress = ( portPOINTER_SIZE_TYPE ) ucHeap;
100026c6:	1000d7b7          	lui	a5,0x1000d
100026ca:	8d878793          	addi	a5,a5,-1832 # 1000c8d8 <ucHeap>
100026ce:	fef42623          	sw	a5,-20(s0)

    if( ( uxStartAddress & portBYTE_ALIGNMENT_MASK ) != 0 )
100026d2:	fec42783          	lw	a5,-20(s0)
100026d6:	8bbd                	andi	a5,a5,15
100026d8:	c79d                	beqz	a5,10002706 <.L29>
    {
        uxStartAddress += ( portBYTE_ALIGNMENT - 1 );
100026da:	fec42783          	lw	a5,-20(s0)
100026de:	07bd                	addi	a5,a5,15
100026e0:	fef42623          	sw	a5,-20(s0)
        uxStartAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
100026e4:	fec42783          	lw	a5,-20(s0)
100026e8:	9bc1                	andi	a5,a5,-16
100026ea:	fef42623          	sw	a5,-20(s0)
        xTotalHeapSize -= ( size_t ) ( uxStartAddress - ( portPOINTER_SIZE_TYPE ) ucHeap );
100026ee:	fe842703          	lw	a4,-24(s0)
100026f2:	fec42783          	lw	a5,-20(s0)
100026f6:	8f1d                	sub	a4,a4,a5
100026f8:	1000d7b7          	lui	a5,0x1000d
100026fc:	8d878793          	addi	a5,a5,-1832 # 1000c8d8 <ucHeap>
10002700:	97ba                	add	a5,a5,a4
10002702:	fef42423          	sw	a5,-24(s0)

10002706 <.L29>:
    }
    #endif

    /* xStart is used to hold a pointer to the first item in the list of free
     * blocks.  The void cast is used to prevent compiler warnings. */
    xStart.pxNextFreeBlock = ( void * ) heapPROTECT_BLOCK_POINTER( uxStartAddress );
10002706:	fec42703          	lw	a4,-20(s0)
1000270a:	1001c7b7          	lui	a5,0x1001c
1000270e:	4cc78793          	addi	a5,a5,1228 # 1001c4cc <xStart>
10002712:	c398                	sw	a4,0(a5)
    xStart.xBlockSize = ( size_t ) 0;
10002714:	1001c7b7          	lui	a5,0x1001c
10002718:	4cc78793          	addi	a5,a5,1228 # 1001c4cc <xStart>
1000271c:	0007a223          	sw	zero,4(a5)

    /* pxEnd is used to mark the end of the list of free blocks and is inserted
     * at the end of the heap space. */
    uxEndAddress = uxStartAddress + ( portPOINTER_SIZE_TYPE ) xTotalHeapSize;
10002720:	fec42703          	lw	a4,-20(s0)
10002724:	fe842783          	lw	a5,-24(s0)
10002728:	97ba                	add	a5,a5,a4
1000272a:	fef42223          	sw	a5,-28(s0)
    uxEndAddress -= ( portPOINTER_SIZE_TYPE ) xHeapStructSize;
1000272e:	47c1                	li	a5,16
10002730:	fe442703          	lw	a4,-28(s0)
10002734:	40f707b3          	sub	a5,a4,a5
10002738:	fef42223          	sw	a5,-28(s0)
    uxEndAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
1000273c:	fe442783          	lw	a5,-28(s0)
10002740:	9bc1                	andi	a5,a5,-16
10002742:	fef42223          	sw	a5,-28(s0)
    pxEnd = ( BlockLink_t * ) uxEndAddress;
10002746:	fe442703          	lw	a4,-28(s0)
1000274a:	1001c7b7          	lui	a5,0x1001c
1000274e:	4ce7aa23          	sw	a4,1236(a5) # 1001c4d4 <pxEnd>
    pxEnd->xBlockSize = 0;
10002752:	1001c7b7          	lui	a5,0x1001c
10002756:	4d47a783          	lw	a5,1236(a5) # 1001c4d4 <pxEnd>
1000275a:	0007a223          	sw	zero,4(a5)
    pxEnd->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
1000275e:	1001c7b7          	lui	a5,0x1001c
10002762:	4d47a783          	lw	a5,1236(a5) # 1001c4d4 <pxEnd>
10002766:	0007a023          	sw	zero,0(a5)

    /* To start with there is a single free block that is sized to take up the
     * entire heap space, minus the space taken by pxEnd. */
    pxFirstFreeBlock = ( BlockLink_t * ) uxStartAddress;
1000276a:	fec42783          	lw	a5,-20(s0)
1000276e:	fef42023          	sw	a5,-32(s0)
    pxFirstFreeBlock->xBlockSize = ( size_t ) ( uxEndAddress - ( portPOINTER_SIZE_TYPE ) pxFirstFreeBlock );
10002772:	fe042783          	lw	a5,-32(s0)
10002776:	fe442703          	lw	a4,-28(s0)
1000277a:	8f1d                	sub	a4,a4,a5
1000277c:	fe042783          	lw	a5,-32(s0)
10002780:	c3d8                	sw	a4,4(a5)
    pxFirstFreeBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002782:	1001c7b7          	lui	a5,0x1001c
10002786:	4d47a703          	lw	a4,1236(a5) # 1001c4d4 <pxEnd>
1000278a:	fe042783          	lw	a5,-32(s0)
1000278e:	c398                	sw	a4,0(a5)

    /* Only one block exists - and it covers the entire usable heap space. */
    xMinimumEverFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10002790:	fe042783          	lw	a5,-32(s0)
10002794:	43d8                	lw	a4,4(a5)
10002796:	1001c7b7          	lui	a5,0x1001c
1000279a:	4ce7ae23          	sw	a4,1244(a5) # 1001c4dc <xMinimumEverFreeBytesRemaining>
    xFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
1000279e:	fe042783          	lw	a5,-32(s0)
100027a2:	43d8                	lw	a4,4(a5)
100027a4:	1001c7b7          	lui	a5,0x1001c
100027a8:	4ce7ac23          	sw	a4,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
}
100027ac:	0001                	nop
100027ae:	40f2                	lw	ra,28(sp)
100027b0:	4462                	lw	s0,24(sp)
100027b2:	6105                	addi	sp,sp,32
100027b4:	8082                	ret

100027b6 <prvInsertBlockIntoFreeList>:
/*-----------------------------------------------------------*/

static void prvInsertBlockIntoFreeList( BlockLink_t * pxBlockToInsert ) /* PRIVILEGED_FUNCTION */
{
100027b6:	7179                	addi	sp,sp,-48
100027b8:	d606                	sw	ra,44(sp)
100027ba:	d422                	sw	s0,40(sp)
100027bc:	1800                	addi	s0,sp,48
100027be:	fca42e23          	sw	a0,-36(s0)
    BlockLink_t * pxIterator;
    uint8_t * puc;

    /* Iterate through the list until a block is found that has a higher address
     * than the block being inserted. */
    for( pxIterator = &xStart; heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) < pxBlockToInsert; pxIterator = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
100027c2:	1001c7b7          	lui	a5,0x1001c
100027c6:	4cc78793          	addi	a5,a5,1228 # 1001c4cc <xStart>
100027ca:	fef42623          	sw	a5,-20(s0)
100027ce:	a031                	j	100027da <.L31>

100027d0 <.L32>:
100027d0:	fec42783          	lw	a5,-20(s0)
100027d4:	439c                	lw	a5,0(a5)
100027d6:	fef42623          	sw	a5,-20(s0)

100027da <.L31>:
100027da:	fec42783          	lw	a5,-20(s0)
100027de:	439c                	lw	a5,0(a5)
100027e0:	fdc42703          	lw	a4,-36(s0)
100027e4:	fee7e6e3          	bltu	a5,a4,100027d0 <.L32>
        heapVALIDATE_BLOCK_POINTER( pxIterator );
    }

    /* Do the block being inserted, and the block it is being inserted after
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxIterator;
100027e8:	fec42783          	lw	a5,-20(s0)
100027ec:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxIterator->xBlockSize ) == ( uint8_t * ) pxBlockToInsert )
100027f0:	fec42783          	lw	a5,-20(s0)
100027f4:	43dc                	lw	a5,4(a5)
100027f6:	fe842703          	lw	a4,-24(s0)
100027fa:	97ba                	add	a5,a5,a4
100027fc:	fdc42703          	lw	a4,-36(s0)
10002800:	02f71063          	bne	a4,a5,10002820 <.L33>
    {
        pxIterator->xBlockSize += pxBlockToInsert->xBlockSize;
10002804:	fec42783          	lw	a5,-20(s0)
10002808:	43d8                	lw	a4,4(a5)
1000280a:	fdc42783          	lw	a5,-36(s0)
1000280e:	43dc                	lw	a5,4(a5)
10002810:	973e                	add	a4,a4,a5
10002812:	fec42783          	lw	a5,-20(s0)
10002816:	c3d8                	sw	a4,4(a5)
        pxBlockToInsert = pxIterator;
10002818:	fec42783          	lw	a5,-20(s0)
1000281c:	fcf42e23          	sw	a5,-36(s0)

10002820 <.L33>:
        mtCOVERAGE_TEST_MARKER();
    }

    /* Do the block being inserted, and the block it is being inserted before
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxBlockToInsert;
10002820:	fdc42783          	lw	a5,-36(s0)
10002824:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxBlockToInsert->xBlockSize ) == ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10002828:	fdc42783          	lw	a5,-36(s0)
1000282c:	43dc                	lw	a5,4(a5)
1000282e:	fe842703          	lw	a4,-24(s0)
10002832:	973e                	add	a4,a4,a5
10002834:	fec42783          	lw	a5,-20(s0)
10002838:	439c                	lw	a5,0(a5)
1000283a:	04f71663          	bne	a4,a5,10002886 <.L34>
    {
        if( heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) != pxEnd )
1000283e:	fec42783          	lw	a5,-20(s0)
10002842:	4398                	lw	a4,0(a5)
10002844:	1001c7b7          	lui	a5,0x1001c
10002848:	4d47a783          	lw	a5,1236(a5) # 1001c4d4 <pxEnd>
1000284c:	02f70563          	beq	a4,a5,10002876 <.L35>
        {
            /* Form one big block from the two blocks. */
            pxBlockToInsert->xBlockSize += heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->xBlockSize;
10002850:	fdc42783          	lw	a5,-36(s0)
10002854:	43d8                	lw	a4,4(a5)
10002856:	fec42783          	lw	a5,-20(s0)
1000285a:	439c                	lw	a5,0(a5)
1000285c:	43dc                	lw	a5,4(a5)
1000285e:	973e                	add	a4,a4,a5
10002860:	fdc42783          	lw	a5,-36(s0)
10002864:	c3d8                	sw	a4,4(a5)
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->pxNextFreeBlock;
10002866:	fec42783          	lw	a5,-20(s0)
1000286a:	439c                	lw	a5,0(a5)
1000286c:	4398                	lw	a4,0(a5)
1000286e:	fdc42783          	lw	a5,-36(s0)
10002872:	c398                	sw	a4,0(a5)
10002874:	a839                	j	10002892 <.L36>

10002876 <.L35>:
        }
        else
        {
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10002876:	1001c7b7          	lui	a5,0x1001c
1000287a:	4d47a703          	lw	a4,1236(a5) # 1001c4d4 <pxEnd>
1000287e:	fdc42783          	lw	a5,-36(s0)
10002882:	c398                	sw	a4,0(a5)
10002884:	a039                	j	10002892 <.L36>

10002886 <.L34>:
        }
    }
    else
    {
        pxBlockToInsert->pxNextFreeBlock = pxIterator->pxNextFreeBlock;
10002886:	fec42783          	lw	a5,-20(s0)
1000288a:	4398                	lw	a4,0(a5)
1000288c:	fdc42783          	lw	a5,-36(s0)
10002890:	c398                	sw	a4,0(a5)

10002892 <.L36>:

    /* If the block being inserted plugged a gap, so was merged with the block
     * before and the block after, then it's pxNextFreeBlock pointer will have
     * already been set, and should not be set here as that would make it point
     * to itself. */
    if( pxIterator != pxBlockToInsert )
10002892:	fec42703          	lw	a4,-20(s0)
10002896:	fdc42783          	lw	a5,-36(s0)
1000289a:	00f70763          	beq	a4,a5,100028a8 <.L38>
    {
        pxIterator->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxBlockToInsert );
1000289e:	fec42783          	lw	a5,-20(s0)
100028a2:	fdc42703          	lw	a4,-36(s0)
100028a6:	c398                	sw	a4,0(a5)

100028a8 <.L38>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
100028a8:	0001                	nop
100028aa:	50b2                	lw	ra,44(sp)
100028ac:	5422                	lw	s0,40(sp)
100028ae:	6145                	addi	sp,sp,48
100028b0:	8082                	ret

100028b2 <vPortHeapResetState>:
 * Reset the state in this file. This state is normally initialized at start up.
 * This function must be called by the application before restarting the
 * scheduler.
 */
void vPortHeapResetState( void )
{
100028b2:	1141                	addi	sp,sp,-16
100028b4:	c606                	sw	ra,12(sp)
100028b6:	c422                	sw	s0,8(sp)
100028b8:	0800                	addi	s0,sp,16
    pxEnd = NULL;
100028ba:	1001c7b7          	lui	a5,0x1001c
100028be:	4c07aa23          	sw	zero,1236(a5) # 1001c4d4 <pxEnd>

    xFreeBytesRemaining = ( size_t ) 0U;
100028c2:	1001c7b7          	lui	a5,0x1001c
100028c6:	4c07ac23          	sw	zero,1240(a5) # 1001c4d8 <xFreeBytesRemaining>
    xMinimumEverFreeBytesRemaining = ( size_t ) 0U;
100028ca:	1001c7b7          	lui	a5,0x1001c
100028ce:	4c07ae23          	sw	zero,1244(a5) # 1001c4dc <xMinimumEverFreeBytesRemaining>
    xNumberOfSuccessfulAllocations = ( size_t ) 0U;
100028d2:	1001c7b7          	lui	a5,0x1001c
100028d6:	4e07a023          	sw	zero,1248(a5) # 1001c4e0 <xNumberOfSuccessfulAllocations>
    xNumberOfSuccessfulFrees = ( size_t ) 0U;
100028da:	1001c7b7          	lui	a5,0x1001c
100028de:	4e07a223          	sw	zero,1252(a5) # 1001c4e4 <xNumberOfSuccessfulFrees>
}
100028e2:	0001                	nop
100028e4:	40b2                	lw	ra,12(sp)
100028e6:	4422                	lw	s0,8(sp)
100028e8:	0141                	addi	sp,sp,16
100028ea:	8082                	ret

100028ec <prvCreateTask>:
                                  const char * const pcName,
                                  const configSTACK_DEPTH_TYPE uxStackDepth,
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask )
    {
100028ec:	7139                	addi	sp,sp,-64
100028ee:	de06                	sw	ra,60(sp)
100028f0:	dc22                	sw	s0,56(sp)
100028f2:	0080                	addi	s0,sp,64
100028f4:	fca42e23          	sw	a0,-36(s0)
100028f8:	fcb42c23          	sw	a1,-40(s0)
100028fc:	fcc42a23          	sw	a2,-44(s0)
10002900:	fcd42823          	sw	a3,-48(s0)
10002904:	fce42623          	sw	a4,-52(s0)
10002908:	fcf42423          	sw	a5,-56(s0)

1000290c <.LBB2>:

            /* Allocate space for the stack used by the task being created. */
            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxStack = pvPortMallocStack( ( ( ( size_t ) uxStackDepth ) * sizeof( StackType_t ) ) );
1000290c:	fd442783          	lw	a5,-44(s0)
10002910:	078a                	slli	a5,a5,0x2
10002912:	853e                	mv	a0,a5
10002914:	3639                	jal	10002422 <pvPortMalloc>
10002916:	fea42423          	sw	a0,-24(s0)

            if( pxStack != NULL )
1000291a:	fe842783          	lw	a5,-24(s0)
1000291e:	cb95                	beqz	a5,10002952 <.L2>
            {
                /* Allocate space for the TCB. */
                /* MISRA Ref 11.5.1 [Malloc memory assignment] */
                /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                /* coverity[misra_c_2012_rule_11_5_violation] */
                pxNewTCB = ( TCB_t * ) pvPortMalloc( sizeof( TCB_t ) );
10002920:	05c00513          	li	a0,92
10002924:	3cfd                	jal	10002422 <pvPortMalloc>
10002926:	fea42623          	sw	a0,-20(s0)

                if( pxNewTCB != NULL )
1000292a:	fec42783          	lw	a5,-20(s0)
1000292e:	cf91                	beqz	a5,1000294a <.L3>
                {
                    ( void ) memset( ( void * ) pxNewTCB, 0x00, sizeof( TCB_t ) );
10002930:	05c00613          	li	a2,92
10002934:	4581                	li	a1,0
10002936:	fec42503          	lw	a0,-20(s0)
1000293a:	135060ef          	jal	1000926e <memset>

                    /* Store the stack location in the TCB. */
                    pxNewTCB->pxStack = pxStack;
1000293e:	fec42783          	lw	a5,-20(s0)
10002942:	fe842703          	lw	a4,-24(s0)
10002946:	db98                	sw	a4,48(a5)
10002948:	a039                	j	10002956 <.L4>

1000294a <.L3>:
                }
                else
                {
                    /* The stack cannot be used as the TCB was not created.  Free
                     * it again. */
                    vPortFreeStack( pxStack );
1000294a:	fe842503          	lw	a0,-24(s0)
1000294e:	31e9                	jal	10002618 <vPortFree>
10002950:	a019                	j	10002956 <.L4>

10002952 <.L2>:
                }
            }
            else
            {
                pxNewTCB = NULL;
10002952:	fe042623          	sw	zero,-20(s0)

10002956 <.L4>:
            }
        }
        #endif /* portSTACK_GROWTH */

        if( pxNewTCB != NULL )
10002956:	fec42783          	lw	a5,-20(s0)
1000295a:	c38d                	beqz	a5,1000297c <.L5>
                 * task was created dynamically in case it is later deleted. */
                pxNewTCB->ucStaticallyAllocated = tskDYNAMICALLY_ALLOCATED_STACK_AND_TCB;
            }
            #endif /* tskSTATIC_AND_DYNAMIC_ALLOCATION_POSSIBLE */

            prvInitialiseNewTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask, pxNewTCB, NULL );
1000295c:	4881                	li	a7,0
1000295e:	fec42803          	lw	a6,-20(s0)
10002962:	fc842783          	lw	a5,-56(s0)
10002966:	fcc42703          	lw	a4,-52(s0)
1000296a:	fd042683          	lw	a3,-48(s0)
1000296e:	fd442603          	lw	a2,-44(s0)
10002972:	fd842583          	lw	a1,-40(s0)
10002976:	fdc42503          	lw	a0,-36(s0)
1000297a:	289d                	jal	100029f0 <prvInitialiseNewTask>

1000297c <.L5>:
        }

        return pxNewTCB;
1000297c:	fec42783          	lw	a5,-20(s0)
    }
10002980:	853e                	mv	a0,a5
10002982:	50f2                	lw	ra,60(sp)
10002984:	5462                	lw	s0,56(sp)
10002986:	6121                	addi	sp,sp,64
10002988:	8082                	ret

1000298a <xTaskCreate>:
                            const char * const pcName,
                            const configSTACK_DEPTH_TYPE uxStackDepth,
                            void * const pvParameters,
                            UBaseType_t uxPriority,
                            TaskHandle_t * const pxCreatedTask )
    {
1000298a:	7139                	addi	sp,sp,-64
1000298c:	de06                	sw	ra,60(sp)
1000298e:	dc22                	sw	s0,56(sp)
10002990:	0080                	addi	s0,sp,64
10002992:	fca42e23          	sw	a0,-36(s0)
10002996:	fcb42c23          	sw	a1,-40(s0)
1000299a:	fcc42a23          	sw	a2,-44(s0)
1000299e:	fcd42823          	sw	a3,-48(s0)
100029a2:	fce42623          	sw	a4,-52(s0)
100029a6:	fcf42423          	sw	a5,-56(s0)
        TCB_t * pxNewTCB;
        BaseType_t xReturn;

        traceENTER_xTaskCreate( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );

        pxNewTCB = prvCreateTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );
100029aa:	fc842783          	lw	a5,-56(s0)
100029ae:	fcc42703          	lw	a4,-52(s0)
100029b2:	fd042683          	lw	a3,-48(s0)
100029b6:	fd442603          	lw	a2,-44(s0)
100029ba:	fd842583          	lw	a1,-40(s0)
100029be:	fdc42503          	lw	a0,-36(s0)
100029c2:	372d                	jal	100028ec <prvCreateTask>
100029c4:	fea42423          	sw	a0,-24(s0)

        if( pxNewTCB != NULL )
100029c8:	fe842783          	lw	a5,-24(s0)
100029cc:	cb81                	beqz	a5,100029dc <.L8>
                /* Set the task's affinity before scheduling it. */
                pxNewTCB->uxCoreAffinityMask = configTASK_DEFAULT_CORE_AFFINITY;
            }
            #endif

            prvAddNewTaskToReadyList( pxNewTCB );
100029ce:	fe842503          	lw	a0,-24(s0)
100029d2:	22ad                	jal	10002b3c <prvAddNewTaskToReadyList>
            xReturn = pdPASS;
100029d4:	4785                	li	a5,1
100029d6:	fef42623          	sw	a5,-20(s0)
100029da:	a021                	j	100029e2 <.L9>

100029dc <.L8>:
        }
        else
        {
            xReturn = errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
100029dc:	57fd                	li	a5,-1
100029de:	fef42623          	sw	a5,-20(s0)

100029e2 <.L9>:
        }

        traceRETURN_xTaskCreate( xReturn );

        return xReturn;
100029e2:	fec42783          	lw	a5,-20(s0)
    }
100029e6:	853e                	mv	a0,a5
100029e8:	50f2                	lw	ra,60(sp)
100029ea:	5462                	lw	s0,56(sp)
100029ec:	6121                	addi	sp,sp,64
100029ee:	8082                	ret

100029f0 <prvInitialiseNewTask>:
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask,
                                  TCB_t * pxNewTCB,
                                  const MemoryRegion_t * const xRegions )
{
100029f0:	7139                	addi	sp,sp,-64
100029f2:	de06                	sw	ra,60(sp)
100029f4:	dc22                	sw	s0,56(sp)
100029f6:	0080                	addi	s0,sp,64
100029f8:	fca42e23          	sw	a0,-36(s0)
100029fc:	fcb42c23          	sw	a1,-40(s0)
10002a00:	fcc42a23          	sw	a2,-44(s0)
10002a04:	fcd42823          	sw	a3,-48(s0)
10002a08:	fce42623          	sw	a4,-52(s0)
10002a0c:	fcf42423          	sw	a5,-56(s0)
10002a10:	fd042223          	sw	a6,-60(s0)
10002a14:	fd142023          	sw	a7,-64(s0)

    /* Avoid dependency on memset() if it is not required. */
    #if ( tskSET_NEW_STACKS_TO_KNOWN_VALUE == 1 )
    {
        /* Fill the stack with a known value to assist debugging. */
        ( void ) memset( pxNewTCB->pxStack, ( int ) tskSTACK_FILL_BYTE, ( size_t ) uxStackDepth * sizeof( StackType_t ) );
10002a18:	fc442783          	lw	a5,-60(s0)
10002a1c:	5b98                	lw	a4,48(a5)
10002a1e:	fd442783          	lw	a5,-44(s0)
10002a22:	078a                	slli	a5,a5,0x2
10002a24:	863e                	mv	a2,a5
10002a26:	0a500593          	li	a1,165
10002a2a:	853a                	mv	a0,a4
10002a2c:	043060ef          	jal	1000926e <memset>
     * grows from high memory to low (as per the 80x86) or vice versa.
     * portSTACK_GROWTH is used to make the result positive or negative as required
     * by the port. */
    #if ( portSTACK_GROWTH < 0 )
    {
        pxTopOfStack = &( pxNewTCB->pxStack[ uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 ] );
10002a30:	fc442783          	lw	a5,-60(s0)
10002a34:	5b98                	lw	a4,48(a5)
10002a36:	fd442683          	lw	a3,-44(s0)
10002a3a:	400007b7          	lui	a5,0x40000
10002a3e:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2fefffff>
10002a40:	97b6                	add	a5,a5,a3
10002a42:	078a                	slli	a5,a5,0x2
10002a44:	97ba                	add	a5,a5,a4
10002a46:	fef42423          	sw	a5,-24(s0)
        pxTopOfStack = ( StackType_t * ) ( ( ( portPOINTER_SIZE_TYPE ) pxTopOfStack ) & ( ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK ) ) );
10002a4a:	fe842783          	lw	a5,-24(s0)
10002a4e:	9bc1                	andi	a5,a5,-16
10002a50:	fef42423          	sw	a5,-24(s0)
        pxNewTCB->pxEndOfStack = pxNewTCB->pxStack + ( uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 );
    }
    #endif /* portSTACK_GROWTH */

    /* Store the task name in the TCB. */
    if( pcName != NULL )
10002a54:	fd842783          	lw	a5,-40(s0)
10002a58:	cbb1                	beqz	a5,10002aac <.L12>
    {
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
10002a5a:	fe042623          	sw	zero,-20(s0)
10002a5e:	a825                	j	10002a96 <.L13>

10002a60 <.L16>:
        {
            pxNewTCB->pcTaskName[ x ] = pcName[ x ];
10002a60:	fd842703          	lw	a4,-40(s0)
10002a64:	fec42783          	lw	a5,-20(s0)
10002a68:	97ba                	add	a5,a5,a4
10002a6a:	0007c703          	lbu	a4,0(a5)
10002a6e:	fc442683          	lw	a3,-60(s0)
10002a72:	fec42783          	lw	a5,-20(s0)
10002a76:	97b6                	add	a5,a5,a3
10002a78:	02e78a23          	sb	a4,52(a5)

            /* Don't copy all configMAX_TASK_NAME_LEN if the string is shorter than
             * configMAX_TASK_NAME_LEN characters just in case the memory after the
             * string is not accessible (extremely unlikely). */
            if( pcName[ x ] == ( char ) 0x00 )
10002a7c:	fd842703          	lw	a4,-40(s0)
10002a80:	fec42783          	lw	a5,-20(s0)
10002a84:	97ba                	add	a5,a5,a4
10002a86:	0007c783          	lbu	a5,0(a5)
10002a8a:	cf81                	beqz	a5,10002aa2 <.L19>
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
10002a8c:	fec42783          	lw	a5,-20(s0)
10002a90:	0785                	addi	a5,a5,1
10002a92:	fef42623          	sw	a5,-20(s0)

10002a96 <.L13>:
10002a96:	fec42703          	lw	a4,-20(s0)
10002a9a:	47bd                	li	a5,15
10002a9c:	fce7f2e3          	bgeu	a5,a4,10002a60 <.L16>
10002aa0:	a011                	j	10002aa4 <.L15>

10002aa2 <.L19>:
            {
                break;
10002aa2:	0001                	nop

10002aa4 <.L15>:
            }
        }

        /* Ensure the name string is terminated in the case that the string length
         * was greater or equal to configMAX_TASK_NAME_LEN. */
        pxNewTCB->pcTaskName[ configMAX_TASK_NAME_LEN - 1U ] = '\0';
10002aa4:	fc442783          	lw	a5,-60(s0)
10002aa8:	040781a3          	sb	zero,67(a5)

10002aac <.L12>:
    }

    /* This is used as an array index so must ensure it's not too large. */
    configASSERT( uxPriority < configMAX_PRIORITIES );

    if( uxPriority >= ( UBaseType_t ) configMAX_PRIORITIES )
10002aac:	fcc42703          	lw	a4,-52(s0)
10002ab0:	4799                	li	a5,6
10002ab2:	00e7f563          	bgeu	a5,a4,10002abc <.L17>
    {
        uxPriority = ( UBaseType_t ) configMAX_PRIORITIES - ( UBaseType_t ) 1U;
10002ab6:	4799                	li	a5,6
10002ab8:	fcf42623          	sw	a5,-52(s0)

10002abc <.L17>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxNewTCB->uxPriority = uxPriority;
10002abc:	fc442783          	lw	a5,-60(s0)
10002ac0:	fcc42703          	lw	a4,-52(s0)
10002ac4:	d7d8                	sw	a4,44(a5)
    #if ( configUSE_MUTEXES == 1 )
    {
        pxNewTCB->uxBasePriority = uxPriority;
10002ac6:	fc442783          	lw	a5,-60(s0)
10002aca:	fcc42703          	lw	a4,-52(s0)
10002ace:	c7f8                	sw	a4,76(a5)
    }
    #endif /* configUSE_MUTEXES */

    vListInitialiseItem( &( pxNewTCB->xStateListItem ) );
10002ad0:	fc442783          	lw	a5,-60(s0)
10002ad4:	0791                	addi	a5,a5,4
10002ad6:	853e                	mv	a0,a5
10002ad8:	412010ef          	jal	10003eea <vListInitialiseItem>
    vListInitialiseItem( &( pxNewTCB->xEventListItem ) );
10002adc:	fc442783          	lw	a5,-60(s0)
10002ae0:	07e1                	addi	a5,a5,24
10002ae2:	853e                	mv	a0,a5
10002ae4:	406010ef          	jal	10003eea <vListInitialiseItem>

    /* Set the pxNewTCB as a link back from the ListItem_t.  This is so we can get
     * back to  the containing TCB from a generic item in a list. */
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xStateListItem ), pxNewTCB );
10002ae8:	fc442783          	lw	a5,-60(s0)
10002aec:	fc442703          	lw	a4,-60(s0)
10002af0:	cb98                	sw	a4,16(a5)

    /* Event lists are always in priority order. */
    listSET_LIST_ITEM_VALUE( &( pxNewTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) uxPriority );
10002af2:	471d                	li	a4,7
10002af4:	fcc42783          	lw	a5,-52(s0)
10002af8:	8f1d                	sub	a4,a4,a5
10002afa:	fc442783          	lw	a5,-60(s0)
10002afe:	cf98                	sw	a4,24(a5)
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xEventListItem ), pxNewTCB );
10002b00:	fc442783          	lw	a5,-60(s0)
10002b04:	fc442703          	lw	a4,-60(s0)
10002b08:	d3d8                	sw	a4,36(a5)
            }
            #endif /* portSTACK_GROWTH */
        }
        #else /* portHAS_STACK_OVERFLOW_CHECKING */
        {
            pxNewTCB->pxTopOfStack = pxPortInitialiseStack( pxTopOfStack, pxTaskCode, pvParameters );
10002b0a:	fd042603          	lw	a2,-48(s0)
10002b0e:	fdc42583          	lw	a1,-36(s0)
10002b12:	fe842503          	lw	a0,-24(s0)
10002b16:	c6cff0ef          	jal	10001f82 <pxPortInitialiseStack>
10002b1a:	872a                	mv	a4,a0
10002b1c:	fc442783          	lw	a5,-60(s0)
10002b20:	c398                	sw	a4,0(a5)
            pxNewTCB->uxTaskAttributes |= taskATTRIBUTE_IS_IDLE;
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES > 1 ) */

    if( pxCreatedTask != NULL )
10002b22:	fc842783          	lw	a5,-56(s0)
10002b26:	c791                	beqz	a5,10002b32 <.L20>
    {
        /* Pass the handle out in an anonymous way.  The handle can be used to
         * change the created task's priority, delete the created task, etc.*/
        *pxCreatedTask = ( TaskHandle_t ) pxNewTCB;
10002b28:	fc842783          	lw	a5,-56(s0)
10002b2c:	fc442703          	lw	a4,-60(s0)
10002b30:	c398                	sw	a4,0(a5)

10002b32 <.L20>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10002b32:	0001                	nop
10002b34:	50f2                	lw	ra,60(sp)
10002b36:	5462                	lw	s0,56(sp)
10002b38:	6121                	addi	sp,sp,64
10002b3a:	8082                	ret

10002b3c <prvAddNewTaskToReadyList>:
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )

    static void prvAddNewTaskToReadyList( TCB_t * pxNewTCB )
    {
10002b3c:	7179                	addi	sp,sp,-48
10002b3e:	d606                	sw	ra,44(sp)
10002b40:	d422                	sw	s0,40(sp)
10002b42:	1800                	addi	s0,sp,48
10002b44:	fca42e23          	sw	a0,-36(s0)
        /* Ensure interrupts don't access the task lists while the lists are being
         * updated. */
        taskENTER_CRITICAL();
10002b48:	30047073          	csrci	mstatus,8
10002b4c:	1000d7b7          	lui	a5,0x1000d
10002b50:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002b54:	00178713          	addi	a4,a5,1
10002b58:	1000d7b7          	lui	a5,0x1000d
10002b5c:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
        {
            uxCurrentNumberOfTasks = ( UBaseType_t ) ( uxCurrentNumberOfTasks + 1U );
10002b60:	1001c7b7          	lui	a5,0x1001c
10002b64:	5e87a783          	lw	a5,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
10002b68:	00178713          	addi	a4,a5,1
10002b6c:	1001c7b7          	lui	a5,0x1001c
10002b70:	5ee7a423          	sw	a4,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>

            if( pxCurrentTCB == NULL )
10002b74:	1001c7b7          	lui	a5,0x1001c
10002b78:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002b7c:	e38d                	bnez	a5,10002b9e <.L22>
            {
                /* There are no other tasks, or all the other tasks are in
                 * the suspended state - make this the current task. */
                pxCurrentTCB = pxNewTCB;
10002b7e:	1001c7b7          	lui	a5,0x1001c
10002b82:	fdc42703          	lw	a4,-36(s0)
10002b86:	4ee7a423          	sw	a4,1256(a5) # 1001c4e8 <pxCurrentTCB>

                if( uxCurrentNumberOfTasks == ( UBaseType_t ) 1 )
10002b8a:	1001c7b7          	lui	a5,0x1001c
10002b8e:	5e87a703          	lw	a4,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
10002b92:	4785                	li	a5,1
10002b94:	02f71a63          	bne	a4,a5,10002bc8 <.L23>
                {
                    /* This is the first task to be created so do the preliminary
                     * initialisation required.  We will not recover if this call
                     * fails, but we will report the failure. */
                    prvInitialiseTaskLists();
10002b98:	7c5000ef          	jal	10003b5c <prvInitialiseTaskLists>
10002b9c:	a035                	j	10002bc8 <.L23>

10002b9e <.L22>:
            else
            {
                /* If the scheduler is not already running, make this task the
                 * current task if it is the highest priority task to be created
                 * so far. */
                if( xSchedulerRunning == pdFALSE )
10002b9e:	1001c7b7          	lui	a5,0x1001c
10002ba2:	5f47a783          	lw	a5,1524(a5) # 1001c5f4 <xSchedulerRunning>
10002ba6:	e38d                	bnez	a5,10002bc8 <.L23>
                {
                    if( pxCurrentTCB->uxPriority <= pxNewTCB->uxPriority )
10002ba8:	1001c7b7          	lui	a5,0x1001c
10002bac:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002bb0:	57d8                	lw	a4,44(a5)
10002bb2:	fdc42783          	lw	a5,-36(s0)
10002bb6:	57dc                	lw	a5,44(a5)
10002bb8:	00e7e863          	bltu	a5,a4,10002bc8 <.L23>
                    {
                        pxCurrentTCB = pxNewTCB;
10002bbc:	1001c7b7          	lui	a5,0x1001c
10002bc0:	fdc42703          	lw	a4,-36(s0)
10002bc4:	4ee7a423          	sw	a4,1256(a5) # 1001c4e8 <pxCurrentTCB>

10002bc8 <.L23>:
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }

            uxTaskNumber++;
10002bc8:	1001c7b7          	lui	a5,0x1001c
10002bcc:	6047a783          	lw	a5,1540(a5) # 1001c604 <uxTaskNumber>
10002bd0:	00178713          	addi	a4,a5,1
10002bd4:	1001c7b7          	lui	a5,0x1001c
10002bd8:	60e7a223          	sw	a4,1540(a5) # 1001c604 <uxTaskNumber>

            #if ( configUSE_TRACE_FACILITY == 1 )
            {
                /* Add a counter into the TCB for tracing only. */
                pxNewTCB->uxTCBNumber = uxTaskNumber;
10002bdc:	1001c7b7          	lui	a5,0x1001c
10002be0:	6047a703          	lw	a4,1540(a5) # 1001c604 <uxTaskNumber>
10002be4:	fdc42783          	lw	a5,-36(s0)
10002be8:	c3f8                	sw	a4,68(a5)
            }
            #endif /* configUSE_TRACE_FACILITY */
            traceTASK_CREATE( pxNewTCB );

            prvAddTaskToReadyList( pxNewTCB );
10002bea:	fdc42783          	lw	a5,-36(s0)
10002bee:	57dc                	lw	a5,44(a5)
10002bf0:	4705                	li	a4,1
10002bf2:	00f71733          	sll	a4,a4,a5
10002bf6:	1001c7b7          	lui	a5,0x1001c
10002bfa:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10002bfe:	8f5d                	or	a4,a4,a5
10002c00:	1001c7b7          	lui	a5,0x1001c
10002c04:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

10002c08 <.LBB3>:
10002c08:	fdc42783          	lw	a5,-36(s0)
10002c0c:	57d8                	lw	a4,44(a5)
10002c0e:	1001c7b7          	lui	a5,0x1001c
10002c12:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
10002c16:	87ba                	mv	a5,a4
10002c18:	078a                	slli	a5,a5,0x2
10002c1a:	97ba                	add	a5,a5,a4
10002c1c:	078a                	slli	a5,a5,0x2
10002c1e:	97b6                	add	a5,a5,a3
10002c20:	43dc                	lw	a5,4(a5)
10002c22:	fef42623          	sw	a5,-20(s0)
10002c26:	fdc42783          	lw	a5,-36(s0)
10002c2a:	fec42703          	lw	a4,-20(s0)
10002c2e:	c798                	sw	a4,8(a5)
10002c30:	fec42783          	lw	a5,-20(s0)
10002c34:	4798                	lw	a4,8(a5)
10002c36:	fdc42783          	lw	a5,-36(s0)
10002c3a:	c7d8                	sw	a4,12(a5)
10002c3c:	fec42783          	lw	a5,-20(s0)
10002c40:	479c                	lw	a5,8(a5)
10002c42:	fdc42703          	lw	a4,-36(s0)
10002c46:	0711                	addi	a4,a4,4
10002c48:	c3d8                	sw	a4,4(a5)
10002c4a:	fdc42783          	lw	a5,-36(s0)
10002c4e:	00478713          	addi	a4,a5,4
10002c52:	fec42783          	lw	a5,-20(s0)
10002c56:	c798                	sw	a4,8(a5)
10002c58:	fdc42783          	lw	a5,-36(s0)
10002c5c:	57d8                	lw	a4,44(a5)
10002c5e:	87ba                	mv	a5,a4
10002c60:	078a                	slli	a5,a5,0x2
10002c62:	97ba                	add	a5,a5,a4
10002c64:	078a                	slli	a5,a5,0x2
10002c66:	1001c737          	lui	a4,0x1001c
10002c6a:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
10002c6e:	973e                	add	a4,a4,a5
10002c70:	fdc42783          	lw	a5,-36(s0)
10002c74:	cbd8                	sw	a4,20(a5)
10002c76:	fdc42783          	lw	a5,-36(s0)
10002c7a:	57d8                	lw	a4,44(a5)
10002c7c:	1001c7b7          	lui	a5,0x1001c
10002c80:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
10002c84:	87ba                	mv	a5,a4
10002c86:	078a                	slli	a5,a5,0x2
10002c88:	97ba                	add	a5,a5,a4
10002c8a:	078a                	slli	a5,a5,0x2
10002c8c:	97b6                	add	a5,a5,a3
10002c8e:	439c                	lw	a5,0(a5)
10002c90:	fdc42703          	lw	a4,-36(s0)
10002c94:	5758                	lw	a4,44(a4)
10002c96:	00178693          	addi	a3,a5,1
10002c9a:	1001c7b7          	lui	a5,0x1001c
10002c9e:	4ec78613          	addi	a2,a5,1260 # 1001c4ec <pxReadyTasksLists>
10002ca2:	87ba                	mv	a5,a4
10002ca4:	078a                	slli	a5,a5,0x2
10002ca6:	97ba                	add	a5,a5,a4
10002ca8:	078a                	slli	a5,a5,0x2
10002caa:	97b2                	add	a5,a5,a2
10002cac:	c394                	sw	a3,0(a5)

10002cae <.LBE3>:

            portSETUP_TCB( pxNewTCB );
        }
        taskEXIT_CRITICAL();
10002cae:	1000d7b7          	lui	a5,0x1000d
10002cb2:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002cb6:	fff78713          	addi	a4,a5,-1
10002cba:	1000d7b7          	lui	a5,0x1000d
10002cbe:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10002cc2:	1000d7b7          	lui	a5,0x1000d
10002cc6:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002cca:	e399                	bnez	a5,10002cd0 <.L24>
10002ccc:	30046073          	csrsi	mstatus,8

10002cd0 <.L24>:

        if( xSchedulerRunning != pdFALSE )
10002cd0:	1001c7b7          	lui	a5,0x1001c
10002cd4:	5f47a783          	lw	a5,1524(a5) # 1001c5f4 <xSchedulerRunning>
10002cd8:	cf89                	beqz	a5,10002cf2 <.L26>
        {
            /* If the created task is of a higher priority than the current task
             * then it should run now. */
            taskYIELD_ANY_CORE_IF_USING_PREEMPTION( pxNewTCB );
10002cda:	1001c7b7          	lui	a5,0x1001c
10002cde:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002ce2:	57d8                	lw	a4,44(a5)
10002ce4:	fdc42783          	lw	a5,-36(s0)
10002ce8:	57dc                	lw	a5,44(a5)
10002cea:	00f77463          	bgeu	a4,a5,10002cf2 <.L26>
10002cee:	00000073          	ecall

10002cf2 <.L26>:
        }
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
10002cf2:	0001                	nop
10002cf4:	50b2                	lw	ra,44(sp)
10002cf6:	5422                	lw	s0,40(sp)
10002cf8:	6145                	addi	sp,sp,48
10002cfa:	8082                	ret

10002cfc <vTaskDelete>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    void vTaskDelete( TaskHandle_t xTaskToDelete )
    {
10002cfc:	7179                	addi	sp,sp,-48
10002cfe:	d606                	sw	ra,44(sp)
10002d00:	d422                	sw	s0,40(sp)
10002d02:	1800                	addi	s0,sp,48
10002d04:	fca42e23          	sw	a0,-36(s0)
        TCB_t * pxTCB;
        BaseType_t xDeleteTCBInIdleTask = pdFALSE;
10002d08:	fe042623          	sw	zero,-20(s0)
        BaseType_t xTaskIsRunningOrYielding;

        traceENTER_vTaskDelete( xTaskToDelete );

        taskENTER_CRITICAL();
10002d0c:	30047073          	csrci	mstatus,8
10002d10:	1000d7b7          	lui	a5,0x1000d
10002d14:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002d18:	00178713          	addi	a4,a5,1
10002d1c:	1000d7b7          	lui	a5,0x1000d
10002d20:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
        {
            /* If null is passed in here then it is the calling task that is
             * being deleted. */
            pxTCB = prvGetTCBFromHandle( xTaskToDelete );
10002d24:	fdc42783          	lw	a5,-36(s0)
10002d28:	e791                	bnez	a5,10002d34 <.L28>
10002d2a:	1001c7b7          	lui	a5,0x1001c
10002d2e:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002d32:	a019                	j	10002d38 <.L29>

10002d34 <.L28>:
10002d34:	fdc42783          	lw	a5,-36(s0)

10002d38 <.L29>:
10002d38:	fef42423          	sw	a5,-24(s0)
            configASSERT( pxTCB != NULL );

            /* Remove task from the ready/delayed list. */
            if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10002d3c:	fe842783          	lw	a5,-24(s0)
10002d40:	0791                	addi	a5,a5,4
10002d42:	853e                	mv	a0,a5
10002d44:	2d4010ef          	jal	10004018 <uxListRemove>
10002d48:	87aa                	mv	a5,a0
10002d4a:	e3a1                	bnez	a5,10002d8a <.L30>
            {
                taskRESET_READY_PRIORITY( pxTCB->uxPriority );
10002d4c:	fe842783          	lw	a5,-24(s0)
10002d50:	57d8                	lw	a4,44(a5)
10002d52:	1001c7b7          	lui	a5,0x1001c
10002d56:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
10002d5a:	87ba                	mv	a5,a4
10002d5c:	078a                	slli	a5,a5,0x2
10002d5e:	97ba                	add	a5,a5,a4
10002d60:	078a                	slli	a5,a5,0x2
10002d62:	97b6                	add	a5,a5,a3
10002d64:	439c                	lw	a5,0(a5)
10002d66:	e395                	bnez	a5,10002d8a <.L30>
10002d68:	fe842783          	lw	a5,-24(s0)
10002d6c:	57dc                	lw	a5,44(a5)
10002d6e:	4705                	li	a4,1
10002d70:	00f717b3          	sll	a5,a4,a5
10002d74:	fff7c713          	not	a4,a5
10002d78:	1001c7b7          	lui	a5,0x1001c
10002d7c:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10002d80:	8f7d                	and	a4,a4,a5
10002d82:	1001c7b7          	lui	a5,0x1001c
10002d86:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

10002d8a <.L30>:
            {
                mtCOVERAGE_TEST_MARKER();
            }

            /* Is the task waiting on an event also? */
            if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10002d8a:	fe842783          	lw	a5,-24(s0)
10002d8e:	579c                	lw	a5,40(a5)
10002d90:	c799                	beqz	a5,10002d9e <.L31>
            {
                ( void ) uxListRemove( &( pxTCB->xEventListItem ) );
10002d92:	fe842783          	lw	a5,-24(s0)
10002d96:	07e1                	addi	a5,a5,24
10002d98:	853e                	mv	a0,a5
10002d9a:	27e010ef          	jal	10004018 <uxListRemove>

10002d9e <.L31>:

            /* Increment the uxTaskNumber also so kernel aware debuggers can
             * detect that the task lists need re-generating.  This is done before
             * portPRE_TASK_DELETE_HOOK() as in the Windows port that macro will
             * not return. */
            uxTaskNumber++;
10002d9e:	1001c7b7          	lui	a5,0x1001c
10002da2:	6047a783          	lw	a5,1540(a5) # 1001c604 <uxTaskNumber>
10002da6:	00178713          	addi	a4,a5,1
10002daa:	1001c7b7          	lui	a5,0x1001c
10002dae:	60e7a223          	sw	a4,1540(a5) # 1001c604 <uxTaskNumber>

            /* Use temp variable as distinct sequence points for reading volatile
             * variables prior to a logical operator to ensure compliance with
             * MISRA C 2012 Rule 13.5. */
            xTaskIsRunningOrYielding = taskTASK_IS_RUNNING_OR_SCHEDULED_TO_YIELD( pxTCB );
10002db2:	1001c7b7          	lui	a5,0x1001c
10002db6:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002dba:	fe842703          	lw	a4,-24(s0)
10002dbe:	00f71463          	bne	a4,a5,10002dc6 <.L32>
10002dc2:	4785                	li	a5,1
10002dc4:	a011                	j	10002dc8 <.L33>

10002dc6 <.L32>:
10002dc6:	4781                	li	a5,0

10002dc8 <.L33>:
10002dc8:	fef42223          	sw	a5,-28(s0)

            /* If the task is running (or yielding), we must add it to the
             * termination list so that an idle task can delete it when it is
             * no longer running. */
            if( ( xSchedulerRunning != pdFALSE ) && ( xTaskIsRunningOrYielding != pdFALSE ) )
10002dcc:	1001c7b7          	lui	a5,0x1001c
10002dd0:	5f47a783          	lw	a5,1524(a5) # 1001c5f4 <xSchedulerRunning>
10002dd4:	cf85                	beqz	a5,10002e0c <.L34>
10002dd6:	fe442783          	lw	a5,-28(s0)
10002dda:	cb8d                	beqz	a5,10002e0c <.L34>
                 * deleted. This cannot complete when the task is still running
                 * on a core, as a context switch to another task is required.
                 * Place the task in the termination list. The idle task will check
                 * the termination list and free up any memory allocated by the
                 * scheduler for the TCB and stack of the deleted task. */
                vListInsertEnd( &xTasksWaitingTermination, &( pxTCB->xStateListItem ) );
10002ddc:	fe842783          	lw	a5,-24(s0)
10002de0:	0791                	addi	a5,a5,4
10002de2:	85be                	mv	a1,a5
10002de4:	1001c7b7          	lui	a5,0x1001c
10002de8:	5bc78513          	addi	a0,a5,1468 # 1001c5bc <xTasksWaitingTermination>
10002dec:	11c010ef          	jal	10003f08 <vListInsertEnd>

                /* Increment the ucTasksDeleted variable so the idle task knows
                 * there is a task that has been deleted and that it should therefore
                 * check the xTasksWaitingTermination list. */
                ++uxDeletedTasksWaitingCleanUp;
10002df0:	1001c7b7          	lui	a5,0x1001c
10002df4:	5d07a783          	lw	a5,1488(a5) # 1001c5d0 <uxDeletedTasksWaitingCleanUp>
10002df8:	00178713          	addi	a4,a5,1
10002dfc:	1001c7b7          	lui	a5,0x1001c
10002e00:	5ce7a823          	sw	a4,1488(a5) # 1001c5d0 <uxDeletedTasksWaitingCleanUp>
                /* Call the delete hook before portPRE_TASK_DELETE_HOOK() as
                 * portPRE_TASK_DELETE_HOOK() does not return in the Win32 port. */
                traceTASK_DELETE( pxTCB );

                /* Delete the task TCB in idle task. */
                xDeleteTCBInIdleTask = pdTRUE;
10002e04:	4785                	li	a5,1
10002e06:	fef42623          	sw	a5,-20(s0)
10002e0a:	a829                	j	10002e24 <.L35>

10002e0c <.L34>:
                }
                #endif /* #if ( configNUMBER_OF_CORES > 1 ) */
            }
            else
            {
                --uxCurrentNumberOfTasks;
10002e0c:	1001c7b7          	lui	a5,0x1001c
10002e10:	5e87a783          	lw	a5,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
10002e14:	fff78713          	addi	a4,a5,-1
10002e18:	1001c7b7          	lui	a5,0x1001c
10002e1c:	5ee7a423          	sw	a4,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
                traceTASK_DELETE( pxTCB );

                /* Reset the next expected unblock time in case it referred to
                 * the task that has just been deleted. */
                prvResetNextTaskUnblockTime();
10002e20:	6a1000ef          	jal	10003cc0 <prvResetNextTaskUnblockTime>

10002e24 <.L35>:
            }
        }
        taskEXIT_CRITICAL();
10002e24:	1000d7b7          	lui	a5,0x1000d
10002e28:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002e2c:	fff78713          	addi	a4,a5,-1
10002e30:	1000d7b7          	lui	a5,0x1000d
10002e34:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10002e38:	1000d7b7          	lui	a5,0x1000d
10002e3c:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10002e40:	e399                	bnez	a5,10002e46 <.L36>
10002e42:	30046073          	csrsi	mstatus,8

10002e46 <.L36>:

        /* If the task is not deleting itself, call prvDeleteTCB from outside of
         * critical section. If a task deletes itself, prvDeleteTCB is called
         * from prvCheckTasksWaitingTermination which is called from Idle task. */
        if( xDeleteTCBInIdleTask != pdTRUE )
10002e46:	fec42703          	lw	a4,-20(s0)
10002e4a:	4785                	li	a5,1
10002e4c:	00f70663          	beq	a4,a5,10002e58 <.L37>
        {
            prvDeleteTCB( pxTCB );
10002e50:	fe842503          	lw	a0,-24(s0)
10002e54:	643000ef          	jal	10003c96 <prvDeleteTCB>

10002e58 <.L37>:

        /* Force a reschedule if it is the currently running task that has just
         * been deleted. */
        #if ( configNUMBER_OF_CORES == 1 )
        {
            if( xSchedulerRunning != pdFALSE )
10002e58:	1001c7b7          	lui	a5,0x1001c
10002e5c:	5f47a783          	lw	a5,1524(a5) # 1001c5f4 <xSchedulerRunning>
10002e60:	cb99                	beqz	a5,10002e76 <.L39>
            {
                if( pxTCB == pxCurrentTCB )
10002e62:	1001c7b7          	lui	a5,0x1001c
10002e66:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10002e6a:	fe842703          	lw	a4,-24(s0)
10002e6e:	00f71463          	bne	a4,a5,10002e76 <.L39>
                {
                    configASSERT( uxSchedulerSuspended == 0 );
                    taskYIELD_WITHIN_API();
10002e72:	00000073          	ecall

10002e76 <.L39>:
            }
        }
        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

        traceRETURN_vTaskDelete();
    }
10002e76:	0001                	nop
10002e78:	50b2                	lw	ra,44(sp)
10002e7a:	5422                	lw	s0,40(sp)
10002e7c:	6145                	addi	sp,sp,48
10002e7e:	8082                	ret

10002e80 <prvCreateIdleTasks>:

#endif /* ( ( INCLUDE_xTaskResumeFromISR == 1 ) && ( INCLUDE_vTaskSuspend == 1 ) ) */
/*-----------------------------------------------------------*/

static BaseType_t prvCreateIdleTasks( void )
{
10002e80:	7179                	addi	sp,sp,-48
10002e82:	d606                	sw	ra,44(sp)
10002e84:	d422                	sw	s0,40(sp)
10002e86:	1800                	addi	s0,sp,48
    BaseType_t xReturn = pdPASS;
10002e88:	4785                	li	a5,1
10002e8a:	fef42623          	sw	a5,-20(s0)
    BaseType_t xCoreID;
    char cIdleName[ configMAX_TASK_NAME_LEN ] = { 0 };
10002e8e:	fc042823          	sw	zero,-48(s0)
10002e92:	fc042a23          	sw	zero,-44(s0)
10002e96:	fc042c23          	sw	zero,-40(s0)
10002e9a:	fc042e23          	sw	zero,-36(s0)
    TaskFunction_t pxIdleTaskFunction = NULL;
10002e9e:	fe042023          	sw	zero,-32(s0)
    UBaseType_t xIdleTaskNameIndex;

    /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
    /* coverity[misra_c_2012_rule_14_3_violation] */
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002ea2:	fe042223          	sw	zero,-28(s0)
10002ea6:	a825                	j	10002ede <.L130>

10002ea8 <.L133>:
    {
        /* MISRA Ref 18.1.1 [Configuration dependent bounds checking] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-181. */
        /* coverity[misra_c_2012_rule_18_1_violation] */
        cIdleName[ xIdleTaskNameIndex ] = configIDLE_TASK_NAME[ xIdleTaskNameIndex ];
10002ea8:	1000a7b7          	lui	a5,0x1000a
10002eac:	22c78713          	addi	a4,a5,556 # 1000a22c <.LC0>
10002eb0:	fe442783          	lw	a5,-28(s0)
10002eb4:	97ba                	add	a5,a5,a4
10002eb6:	0007c703          	lbu	a4,0(a5)
10002eba:	fe442783          	lw	a5,-28(s0)
10002ebe:	17c1                	addi	a5,a5,-16
10002ec0:	97a2                	add	a5,a5,s0
10002ec2:	fee78023          	sb	a4,-32(a5)

        if( cIdleName[ xIdleTaskNameIndex ] == ( char ) 0x00 )
10002ec6:	fe442783          	lw	a5,-28(s0)
10002eca:	17c1                	addi	a5,a5,-16
10002ecc:	97a2                	add	a5,a5,s0
10002ece:	fe07c783          	lbu	a5,-32(a5)
10002ed2:	cf81                	beqz	a5,10002eea <.L139>
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
10002ed4:	fe442783          	lw	a5,-28(s0)
10002ed8:	0785                	addi	a5,a5,1
10002eda:	fef42223          	sw	a5,-28(s0)

10002ede <.L130>:
10002ede:	fe442703          	lw	a4,-28(s0)
10002ee2:	47b9                	li	a5,14
10002ee4:	fce7f2e3          	bgeu	a5,a4,10002ea8 <.L133>
10002ee8:	a011                	j	10002eec <.L132>

10002eea <.L139>:
        {
            break;
10002eea:	0001                	nop

10002eec <.L132>:
            mtCOVERAGE_TEST_MARKER();
        }
    }

    /* Ensure null termination. */
    cIdleName[ xIdleTaskNameIndex ] = '\0';
10002eec:	fe442783          	lw	a5,-28(s0)
10002ef0:	17c1                	addi	a5,a5,-16
10002ef2:	97a2                	add	a5,a5,s0
10002ef4:	fe078023          	sb	zero,-32(a5)

    /* Add each idle task at the lowest priority. */
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002ef8:	fe042423          	sw	zero,-24(s0)
10002efc:	a0a1                	j	10002f44 <.L134>

10002efe <.L137>:
    {
        #if ( configNUMBER_OF_CORES == 1 )
        {
            pxIdleTaskFunction = &prvIdleTask;
10002efe:	100047b7          	lui	a5,0x10004
10002f02:	b4c78793          	addi	a5,a5,-1204 # 10003b4c <prvIdleTask>
10002f06:	fef42023          	sw	a5,-32(s0)
            }
        }
        #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
        {
            /* The Idle task is being created using dynamically allocated RAM. */
            xReturn = xTaskCreate( pxIdleTaskFunction,
10002f0a:	fe842783          	lw	a5,-24(s0)
10002f0e:	00279713          	slli	a4,a5,0x2
10002f12:	1001c7b7          	lui	a5,0x1001c
10002f16:	60c78793          	addi	a5,a5,1548 # 1001c60c <xIdleTaskHandles>
10002f1a:	97ba                	add	a5,a5,a4
10002f1c:	fd040593          	addi	a1,s0,-48
10002f20:	4701                	li	a4,0
10002f22:	4681                	li	a3,0
10002f24:	6605                	lui	a2,0x1
10002f26:	fe042503          	lw	a0,-32(s0)
10002f2a:	3485                	jal	1000298a <xTaskCreate>
10002f2c:	fea42623          	sw	a0,-20(s0)
                                   &xIdleTaskHandles[ xCoreID ] );
        }
        #endif /* configSUPPORT_STATIC_ALLOCATION */

        /* Break the loop if any of the idle task is failed to be created. */
        if( xReturn != pdPASS )
10002f30:	fec42703          	lw	a4,-20(s0)
10002f34:	4785                	li	a5,1
10002f36:	00f71c63          	bne	a4,a5,10002f4e <.L140>
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002f3a:	fe842783          	lw	a5,-24(s0)
10002f3e:	0785                	addi	a5,a5,1
10002f40:	fef42423          	sw	a5,-24(s0)

10002f44 <.L134>:
10002f44:	fe842783          	lw	a5,-24(s0)
10002f48:	faf05be3          	blez	a5,10002efe <.L137>
10002f4c:	a011                	j	10002f50 <.L136>

10002f4e <.L140>:
        {
            break;
10002f4e:	0001                	nop

10002f50 <.L136>:
            }
            #endif
        }
    }

    return xReturn;
10002f50:	fec42783          	lw	a5,-20(s0)
}
10002f54:	853e                	mv	a0,a5
10002f56:	50b2                	lw	ra,44(sp)
10002f58:	5422                	lw	s0,40(sp)
10002f5a:	6145                	addi	sp,sp,48
10002f5c:	8082                	ret

10002f5e <vTaskStartScheduler>:

/*-----------------------------------------------------------*/

void vTaskStartScheduler( void )
{
10002f5e:	1101                	addi	sp,sp,-32
10002f60:	ce06                	sw	ra,28(sp)
10002f62:	cc22                	sw	s0,24(sp)
10002f64:	1000                	addi	s0,sp,32
         * the number of bits as confNUMBER_OF_CORES. */
        configASSERT( ( sizeof( UBaseType_t ) * taskBITS_PER_BYTE ) >= configNUMBER_OF_CORES );
    }
    #endif /* #if ( configUSE_CORE_AFFINITY == 1 ) && ( configNUMBER_OF_CORES > 1 ) */

    xReturn = prvCreateIdleTasks();
10002f66:	3f29                	jal	10002e80 <prvCreateIdleTasks>
10002f68:	fea42623          	sw	a0,-20(s0)

    #if ( configUSE_TIMERS == 1 )
    {
        if( xReturn == pdPASS )
10002f6c:	fec42703          	lw	a4,-20(s0)
10002f70:	4785                	li	a5,1
10002f72:	00f71663          	bne	a4,a5,10002f7e <.L142>
        {
            xReturn = xTimerCreateTimerTask();
10002f76:	116010ef          	jal	1000408c <xTimerCreateTimerTask>
10002f7a:	fea42623          	sw	a0,-20(s0)

10002f7e <.L142>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    #endif /* configUSE_TIMERS */

    if( xReturn == pdPASS )
10002f7e:	fec42703          	lw	a4,-20(s0)
10002f82:	4785                	li	a5,1
10002f84:	02f71463          	bne	a4,a5,10002fac <.L143>
        /* Interrupts are turned off here, to ensure a tick does not occur
         * before or during the call to xPortStartScheduler().  The stacks of
         * the created tasks contain a status word with interrupts switched on
         * so interrupts will automatically get re-enabled when the first task
         * starts to run. */
        portDISABLE_INTERRUPTS();
10002f88:	30047073          	csrci	mstatus,8
             * block specific to the task that will run first. */
            configSET_TLS_BLOCK( pxCurrentTCB->xTLSBlock );
        }
        #endif

        xNextTaskUnblockTime = portMAX_DELAY;
10002f8c:	1001c7b7          	lui	a5,0x1001c
10002f90:	577d                	li	a4,-1
10002f92:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>
        xSchedulerRunning = pdTRUE;
10002f96:	1001c7b7          	lui	a5,0x1001c
10002f9a:	4705                	li	a4,1
10002f9c:	5ee7aa23          	sw	a4,1524(a5) # 1001c5f4 <xSchedulerRunning>
        xTickCount = ( TickType_t ) configINITIAL_TICK_COUNT;
10002fa0:	1001c7b7          	lui	a5,0x1001c
10002fa4:	5e07a623          	sw	zero,1516(a5) # 1001c5ec <xTickCount>
        /* Setting up the timer tick is hardware specific and thus in the
         * portable interface. */

        /* The return value for xPortStartScheduler is not required
         * hence using a void datatype. */
        ( void ) xPortStartScheduler();
10002fa8:	008020ef          	jal	10004fb0 <xPortStartScheduler>

10002fac <.L143>:
     * meaning xIdleTaskHandles are not used anywhere else. */
    ( void ) xIdleTaskHandles;

    /* OpenOCD makes use of uxTopUsedPriority for thread debugging. Prevent uxTopUsedPriority
     * from getting optimized out as it is no longer used by the kernel. */
    ( void ) uxTopUsedPriority;
10002fac:	100097b7          	lui	a5,0x10009
10002fb0:	6a87a783          	lw	a5,1704(a5) # 100096a8 <__etext>

    traceRETURN_vTaskStartScheduler();
}
10002fb4:	0001                	nop
10002fb6:	40f2                	lw	ra,28(sp)
10002fb8:	4462                	lw	s0,24(sp)
10002fba:	6105                	addi	sp,sp,32
10002fbc:	8082                	ret

10002fbe <vTaskSuspendAll>:
    traceRETURN_vTaskEndScheduler();
}
/*----------------------------------------------------------*/

void vTaskSuspendAll( void )
{
10002fbe:	1141                	addi	sp,sp,-16
10002fc0:	c606                	sw	ra,12(sp)
10002fc2:	c422                	sw	s0,8(sp)
10002fc4:	0800                	addi	s0,sp,16
         * do not otherwise exhibit real time behaviour. */
        portSOFTWARE_BARRIER();

        /* The scheduler is suspended if uxSchedulerSuspended is non-zero.  An increment
         * is used to allow calls to vTaskSuspendAll() to nest. */
        uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended + 1U );
10002fc6:	1001c7b7          	lui	a5,0x1001c
10002fca:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
10002fce:	00178713          	addi	a4,a5,1
10002fd2:	1001c7b7          	lui	a5,0x1001c
10002fd6:	60e7a823          	sw	a4,1552(a5) # 1001c610 <uxSchedulerSuspended>
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_vTaskSuspendAll();
}
10002fda:	0001                	nop
10002fdc:	40b2                	lw	ra,12(sp)
10002fde:	4422                	lw	s0,8(sp)
10002fe0:	0141                	addi	sp,sp,16
10002fe2:	8082                	ret

10002fe4 <xTaskResumeAll>:

#endif /* configUSE_TICKLESS_IDLE */
/*----------------------------------------------------------*/

BaseType_t xTaskResumeAll( void )
{
10002fe4:	7179                	addi	sp,sp,-48
10002fe6:	d606                	sw	ra,44(sp)
10002fe8:	d422                	sw	s0,40(sp)
10002fea:	1800                	addi	s0,sp,48
    TCB_t * pxTCB = NULL;
10002fec:	fe042623          	sw	zero,-20(s0)
    BaseType_t xAlreadyYielded = pdFALSE;
10002ff0:	fe042423          	sw	zero,-24(s0)
        /* It is possible that an ISR caused a task to be removed from an event
         * list while the scheduler was suspended.  If this was the case then the
         * removed task will have been added to the xPendingReadyList.  Once the
         * scheduler has been resumed it is safe to move all the pending ready
         * tasks from this list into their appropriate ready list. */
        taskENTER_CRITICAL();
10002ff4:	30047073          	csrci	mstatus,8
10002ff8:	1000d7b7          	lui	a5,0x1000d
10002ffc:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003000:	00178713          	addi	a4,a5,1
10003004:	1000d7b7          	lui	a5,0x1000d
10003008:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>

1000300c <.LBB15>:
        {
            const BaseType_t xCoreID = ( BaseType_t ) portGET_CORE_ID();
1000300c:	fe042023          	sw	zero,-32(s0)

            /* If uxSchedulerSuspended is zero then this function does not match a
             * previous call to vTaskSuspendAll(). */
            configASSERT( uxSchedulerSuspended != 0U );

            uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended - 1U );
10003010:	1001c7b7          	lui	a5,0x1001c
10003014:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
10003018:	fff78713          	addi	a4,a5,-1
1000301c:	1001c7b7          	lui	a5,0x1001c
10003020:	60e7a823          	sw	a4,1552(a5) # 1001c610 <uxSchedulerSuspended>
            portRELEASE_TASK_LOCK( xCoreID );

            if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10003024:	1001c7b7          	lui	a5,0x1001c
10003028:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
1000302c:	24079263          	bnez	a5,10003270 <.L149>
            {
                if( uxCurrentNumberOfTasks > ( UBaseType_t ) 0U )
10003030:	1001c7b7          	lui	a5,0x1001c
10003034:	5e87a783          	lw	a5,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
10003038:	22078c63          	beqz	a5,10003270 <.L149>
                {
                    /* Move any readied tasks from the pending list into the
                     * appropriate ready list. */
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
1000303c:	aa4d                	j	100031ee <.L150>

1000303e <.L154>:
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xPendingReadyList ) );
1000303e:	1001c7b7          	lui	a5,0x1001c
10003042:	5a878793          	addi	a5,a5,1448 # 1001c5a8 <xPendingReadyList>
10003046:	47dc                	lw	a5,12(a5)
10003048:	47dc                	lw	a5,12(a5)
1000304a:	fef42623          	sw	a5,-20(s0)

1000304e <.LBB16>:
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
1000304e:	fec42783          	lw	a5,-20(s0)
10003052:	579c                	lw	a5,40(a5)
10003054:	fcf42e23          	sw	a5,-36(s0)
10003058:	fec42783          	lw	a5,-20(s0)
1000305c:	4fdc                	lw	a5,28(a5)
1000305e:	fec42703          	lw	a4,-20(s0)
10003062:	5318                	lw	a4,32(a4)
10003064:	c798                	sw	a4,8(a5)
10003066:	fec42783          	lw	a5,-20(s0)
1000306a:	539c                	lw	a5,32(a5)
1000306c:	fec42703          	lw	a4,-20(s0)
10003070:	4f58                	lw	a4,28(a4)
10003072:	c3d8                	sw	a4,4(a5)
10003074:	fdc42783          	lw	a5,-36(s0)
10003078:	43d8                	lw	a4,4(a5)
1000307a:	fec42783          	lw	a5,-20(s0)
1000307e:	07e1                	addi	a5,a5,24
10003080:	00f71863          	bne	a4,a5,10003090 <.L151>
10003084:	fec42783          	lw	a5,-20(s0)
10003088:	5398                	lw	a4,32(a5)
1000308a:	fdc42783          	lw	a5,-36(s0)
1000308e:	c3d8                	sw	a4,4(a5)

10003090 <.L151>:
10003090:	fec42783          	lw	a5,-20(s0)
10003094:	0207a423          	sw	zero,40(a5)
10003098:	fdc42783          	lw	a5,-36(s0)
1000309c:	439c                	lw	a5,0(a5)
1000309e:	fff78713          	addi	a4,a5,-1
100030a2:	fdc42783          	lw	a5,-36(s0)
100030a6:	c398                	sw	a4,0(a5)

100030a8 <.LBB17>:
                        portMEMORY_BARRIER();
                        listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
100030a8:	fec42783          	lw	a5,-20(s0)
100030ac:	4bdc                	lw	a5,20(a5)
100030ae:	fcf42c23          	sw	a5,-40(s0)
100030b2:	fec42783          	lw	a5,-20(s0)
100030b6:	479c                	lw	a5,8(a5)
100030b8:	fec42703          	lw	a4,-20(s0)
100030bc:	4758                	lw	a4,12(a4)
100030be:	c798                	sw	a4,8(a5)
100030c0:	fec42783          	lw	a5,-20(s0)
100030c4:	47dc                	lw	a5,12(a5)
100030c6:	fec42703          	lw	a4,-20(s0)
100030ca:	4718                	lw	a4,8(a4)
100030cc:	c3d8                	sw	a4,4(a5)
100030ce:	fd842783          	lw	a5,-40(s0)
100030d2:	43d8                	lw	a4,4(a5)
100030d4:	fec42783          	lw	a5,-20(s0)
100030d8:	0791                	addi	a5,a5,4
100030da:	00f71863          	bne	a4,a5,100030ea <.L152>
100030de:	fec42783          	lw	a5,-20(s0)
100030e2:	47d8                	lw	a4,12(a5)
100030e4:	fd842783          	lw	a5,-40(s0)
100030e8:	c3d8                	sw	a4,4(a5)

100030ea <.L152>:
100030ea:	fec42783          	lw	a5,-20(s0)
100030ee:	0007aa23          	sw	zero,20(a5)
100030f2:	fd842783          	lw	a5,-40(s0)
100030f6:	439c                	lw	a5,0(a5)
100030f8:	fff78713          	addi	a4,a5,-1
100030fc:	fd842783          	lw	a5,-40(s0)
10003100:	c398                	sw	a4,0(a5)

10003102 <.LBE17>:
                        prvAddTaskToReadyList( pxTCB );
10003102:	fec42783          	lw	a5,-20(s0)
10003106:	57dc                	lw	a5,44(a5)
10003108:	4705                	li	a4,1
1000310a:	00f71733          	sll	a4,a4,a5
1000310e:	1001c7b7          	lui	a5,0x1001c
10003112:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10003116:	8f5d                	or	a4,a4,a5
10003118:	1001c7b7          	lui	a5,0x1001c
1000311c:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

10003120 <.LBB18>:
10003120:	fec42783          	lw	a5,-20(s0)
10003124:	57d8                	lw	a4,44(a5)
10003126:	1001c7b7          	lui	a5,0x1001c
1000312a:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
1000312e:	87ba                	mv	a5,a4
10003130:	078a                	slli	a5,a5,0x2
10003132:	97ba                	add	a5,a5,a4
10003134:	078a                	slli	a5,a5,0x2
10003136:	97b6                	add	a5,a5,a3
10003138:	43dc                	lw	a5,4(a5)
1000313a:	fcf42a23          	sw	a5,-44(s0)
1000313e:	fec42783          	lw	a5,-20(s0)
10003142:	fd442703          	lw	a4,-44(s0)
10003146:	c798                	sw	a4,8(a5)
10003148:	fd442783          	lw	a5,-44(s0)
1000314c:	4798                	lw	a4,8(a5)
1000314e:	fec42783          	lw	a5,-20(s0)
10003152:	c7d8                	sw	a4,12(a5)
10003154:	fd442783          	lw	a5,-44(s0)
10003158:	479c                	lw	a5,8(a5)
1000315a:	fec42703          	lw	a4,-20(s0)
1000315e:	0711                	addi	a4,a4,4
10003160:	c3d8                	sw	a4,4(a5)
10003162:	fec42783          	lw	a5,-20(s0)
10003166:	00478713          	addi	a4,a5,4
1000316a:	fd442783          	lw	a5,-44(s0)
1000316e:	c798                	sw	a4,8(a5)
10003170:	fec42783          	lw	a5,-20(s0)
10003174:	57d8                	lw	a4,44(a5)
10003176:	87ba                	mv	a5,a4
10003178:	078a                	slli	a5,a5,0x2
1000317a:	97ba                	add	a5,a5,a4
1000317c:	078a                	slli	a5,a5,0x2
1000317e:	1001c737          	lui	a4,0x1001c
10003182:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
10003186:	973e                	add	a4,a4,a5
10003188:	fec42783          	lw	a5,-20(s0)
1000318c:	cbd8                	sw	a4,20(a5)
1000318e:	fec42783          	lw	a5,-20(s0)
10003192:	57d8                	lw	a4,44(a5)
10003194:	1001c7b7          	lui	a5,0x1001c
10003198:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
1000319c:	87ba                	mv	a5,a4
1000319e:	078a                	slli	a5,a5,0x2
100031a0:	97ba                	add	a5,a5,a4
100031a2:	078a                	slli	a5,a5,0x2
100031a4:	97b6                	add	a5,a5,a3
100031a6:	439c                	lw	a5,0(a5)
100031a8:	fec42703          	lw	a4,-20(s0)
100031ac:	5758                	lw	a4,44(a4)
100031ae:	00178693          	addi	a3,a5,1
100031b2:	1001c7b7          	lui	a5,0x1001c
100031b6:	4ec78613          	addi	a2,a5,1260 # 1001c4ec <pxReadyTasksLists>
100031ba:	87ba                	mv	a5,a4
100031bc:	078a                	slli	a5,a5,0x2
100031be:	97ba                	add	a5,a5,a4
100031c0:	078a                	slli	a5,a5,0x2
100031c2:	97b2                	add	a5,a5,a2
100031c4:	c394                	sw	a3,0(a5)

100031c6 <.LBE18>:

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            /* If the moved task has a priority higher than the current
                             * task then a yield must be performed. */
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
100031c6:	fec42783          	lw	a5,-20(s0)
100031ca:	57d8                	lw	a4,44(a5)
100031cc:	1001c7b7          	lui	a5,0x1001c
100031d0:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100031d4:	57dc                	lw	a5,44(a5)
100031d6:	00e7fc63          	bgeu	a5,a4,100031ee <.L150>
                            {
                                xYieldPendings[ xCoreID ] = pdTRUE;
100031da:	1001c7b7          	lui	a5,0x1001c
100031de:	fe042703          	lw	a4,-32(s0)
100031e2:	070a                	slli	a4,a4,0x2
100031e4:	5fc78793          	addi	a5,a5,1532 # 1001c5fc <xYieldPendings>
100031e8:	97ba                	add	a5,a5,a4
100031ea:	4705                	li	a4,1
100031ec:	c398                	sw	a4,0(a5)

100031ee <.L150>:
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
100031ee:	1001c7b7          	lui	a5,0x1001c
100031f2:	5a878793          	addi	a5,a5,1448 # 1001c5a8 <xPendingReadyList>
100031f6:	439c                	lw	a5,0(a5)
100031f8:	e40793e3          	bnez	a5,1000303e <.L154>
                             * which sets xYieldPendings for the current core to pdTRUE. */
                        }
                        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */
                    }

                    if( pxTCB != NULL )
100031fc:	fec42783          	lw	a5,-20(s0)
10003200:	c399                	beqz	a5,10003206 <.L155>
                         * which may have prevented the next unblock time from being
                         * re-calculated, in which case re-calculate it now.  Mainly
                         * important for low power tickless implementations, where
                         * this can prevent an unnecessary exit from low power
                         * state. */
                        prvResetNextTaskUnblockTime();
10003202:	2bf000ef          	jal	10003cc0 <prvResetNextTaskUnblockTime>

10003206 <.L155>:
                     * It should be safe to call xTaskIncrementTick here from any core
                     * since we are in a critical section and xTaskIncrementTick itself
                     * protects itself within a critical section. Suspending the scheduler
                     * from any core causes xTaskIncrementTick to increment uxPendedCounts. */
                    {
                        TickType_t xPendedCounts = xPendedTicks; /* Non-volatile copy. */
10003206:	1001c7b7          	lui	a5,0x1001c
1000320a:	5f87a783          	lw	a5,1528(a5) # 1001c5f8 <xPendedTicks>
1000320e:	fef42223          	sw	a5,-28(s0)

                        if( xPendedCounts > ( TickType_t ) 0U )
10003212:	fe442783          	lw	a5,-28(s0)
10003216:	cb95                	beqz	a5,1000324a <.L156>

10003218 <.L158>:
                        {
                            do
                            {
                                if( xTaskIncrementTick() != pdFALSE )
10003218:	206d                	jal	100032c2 <xTaskIncrementTick>
1000321a:	87aa                	mv	a5,a0
1000321c:	cb99                	beqz	a5,10003232 <.L157>
                                {
                                    /* Other cores are interrupted from
                                     * within xTaskIncrementTick(). */
                                    xYieldPendings[ xCoreID ] = pdTRUE;
1000321e:	1001c7b7          	lui	a5,0x1001c
10003222:	fe042703          	lw	a4,-32(s0)
10003226:	070a                	slli	a4,a4,0x2
10003228:	5fc78793          	addi	a5,a5,1532 # 1001c5fc <xYieldPendings>
1000322c:	97ba                	add	a5,a5,a4
1000322e:	4705                	li	a4,1
10003230:	c398                	sw	a4,0(a5)

10003232 <.L157>:
                                else
                                {
                                    mtCOVERAGE_TEST_MARKER();
                                }

                                --xPendedCounts;
10003232:	fe442783          	lw	a5,-28(s0)
10003236:	17fd                	addi	a5,a5,-1
10003238:	fef42223          	sw	a5,-28(s0)
                            } while( xPendedCounts > ( TickType_t ) 0U );
1000323c:	fe442783          	lw	a5,-28(s0)
10003240:	ffe1                	bnez	a5,10003218 <.L158>

                            xPendedTicks = 0;
10003242:	1001c7b7          	lui	a5,0x1001c
10003246:	5e07ac23          	sw	zero,1528(a5) # 1001c5f8 <xPendedTicks>

1000324a <.L156>:
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }

                    if( xYieldPendings[ xCoreID ] != pdFALSE )
1000324a:	1001c7b7          	lui	a5,0x1001c
1000324e:	fe042703          	lw	a4,-32(s0)
10003252:	070a                	slli	a4,a4,0x2
10003254:	5fc78793          	addi	a5,a5,1532 # 1001c5fc <xYieldPendings>
10003258:	97ba                	add	a5,a5,a4
1000325a:	439c                	lw	a5,0(a5)
1000325c:	cb91                	beqz	a5,10003270 <.L149>
                    {
                        #if ( configUSE_PREEMPTION != 0 )
                        {
                            xAlreadyYielded = pdTRUE;
1000325e:	4785                	li	a5,1
10003260:	fef42423          	sw	a5,-24(s0)
                        }
                        #endif /* #if ( configUSE_PREEMPTION != 0 ) */

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            taskYIELD_TASK_CORE_IF_USING_PREEMPTION( pxCurrentTCB );
10003264:	1001c7b7          	lui	a5,0x1001c
10003268:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
1000326c:	00000073          	ecall

10003270 <.L149>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10003270:	1000d7b7          	lui	a5,0x1000d
10003274:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003278:	fff78713          	addi	a4,a5,-1
1000327c:	1000d7b7          	lui	a5,0x1000d
10003280:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10003284:	1000d7b7          	lui	a5,0x1000d
10003288:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
1000328c:	e399                	bnez	a5,10003292 <.L159>
1000328e:	30046073          	csrsi	mstatus,8

10003292 <.L159>:
    }

    traceRETURN_xTaskResumeAll( xAlreadyYielded );

    return xAlreadyYielded;
10003292:	fe842783          	lw	a5,-24(s0)
}
10003296:	853e                	mv	a0,a5
10003298:	50b2                	lw	ra,44(sp)
1000329a:	5422                	lw	s0,40(sp)
1000329c:	6145                	addi	sp,sp,48
1000329e:	8082                	ret

100032a0 <xTaskGetTickCount>:
/*-----------------------------------------------------------*/

TickType_t xTaskGetTickCount( void )
{
100032a0:	1101                	addi	sp,sp,-32
100032a2:	ce06                	sw	ra,28(sp)
100032a4:	cc22                	sw	s0,24(sp)
100032a6:	1000                	addi	s0,sp,32
    traceENTER_xTaskGetTickCount();

    /* Critical section required if running on a 16 bit processor. */
    portTICK_TYPE_ENTER_CRITICAL();
    {
        xTicks = xTickCount;
100032a8:	1001c7b7          	lui	a5,0x1001c
100032ac:	5ec7a783          	lw	a5,1516(a5) # 1001c5ec <xTickCount>
100032b0:	fef42623          	sw	a5,-20(s0)
    }
    portTICK_TYPE_EXIT_CRITICAL();

    traceRETURN_xTaskGetTickCount( xTicks );

    return xTicks;
100032b4:	fec42783          	lw	a5,-20(s0)
}
100032b8:	853e                	mv	a0,a5
100032ba:	40f2                	lw	ra,28(sp)
100032bc:	4462                	lw	s0,24(sp)
100032be:	6105                	addi	sp,sp,32
100032c0:	8082                	ret

100032c2 <xTaskIncrementTick>:

#endif /* INCLUDE_xTaskAbortDelay */
/*----------------------------------------------------------*/

BaseType_t xTaskIncrementTick( void )
{
100032c2:	7179                	addi	sp,sp,-48
100032c4:	d606                	sw	ra,44(sp)
100032c6:	d422                	sw	s0,40(sp)
100032c8:	1800                	addi	s0,sp,48
    TCB_t * pxTCB;
    TickType_t xItemValue;
    BaseType_t xSwitchRequired = pdFALSE;
100032ca:	fe042623          	sw	zero,-20(s0)

    /* Tick increment should occur on every kernel timer event. Core 0 has the
     * responsibility to increment the tick, or increment the pended ticks if the
     * scheduler is suspended.  If pended ticks is greater than zero, the core that
     * calls xTaskResumeAll has the responsibility to increment the tick. */
    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100032ce:	1001c7b7          	lui	a5,0x1001c
100032d2:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
100032d6:	2a079363          	bnez	a5,1000357c <.L210>

100032da <.LBB21>:
    {
        /* Minor optimisation.  The tick count cannot change in this
         * block. */
        const TickType_t xConstTickCount = xTickCount + ( TickType_t ) 1;
100032da:	1001c7b7          	lui	a5,0x1001c
100032de:	5ec7a783          	lw	a5,1516(a5) # 1001c5ec <xTickCount>
100032e2:	0785                	addi	a5,a5,1
100032e4:	fef42423          	sw	a5,-24(s0)

        /* Increment the RTOS tick, switching the delayed and overflowed
         * delayed lists if it wraps to 0. */
        xTickCount = xConstTickCount;
100032e8:	1001c7b7          	lui	a5,0x1001c
100032ec:	fe842703          	lw	a4,-24(s0)
100032f0:	5ee7a623          	sw	a4,1516(a5) # 1001c5ec <xTickCount>

        if( xConstTickCount == ( TickType_t ) 0U )
100032f4:	fe842783          	lw	a5,-24(s0)
100032f8:	e3a9                	bnez	a5,1000333a <.L211>

100032fa <.LBB22>:
        {
            taskSWITCH_DELAYED_LISTS();
100032fa:	1001c7b7          	lui	a5,0x1001c
100032fe:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003302:	fef42223          	sw	a5,-28(s0)
10003306:	1001c7b7          	lui	a5,0x1001c
1000330a:	5a47a703          	lw	a4,1444(a5) # 1001c5a4 <pxOverflowDelayedTaskList>
1000330e:	1001c7b7          	lui	a5,0x1001c
10003312:	5ae7a023          	sw	a4,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003316:	1001c7b7          	lui	a5,0x1001c
1000331a:	fe442703          	lw	a4,-28(s0)
1000331e:	5ae7a223          	sw	a4,1444(a5) # 1001c5a4 <pxOverflowDelayedTaskList>
10003322:	1001c7b7          	lui	a5,0x1001c
10003326:	6007a783          	lw	a5,1536(a5) # 1001c600 <xNumOfOverflows>
1000332a:	00178713          	addi	a4,a5,1
1000332e:	1001c7b7          	lui	a5,0x1001c
10003332:	60e7a023          	sw	a4,1536(a5) # 1001c600 <xNumOfOverflows>
10003336:	18b000ef          	jal	10003cc0 <prvResetNextTaskUnblockTime>

1000333a <.L211>:

        /* See if this tick has made a timeout expire.  Tasks are stored in
         * the  queue in the order of their wake time - meaning once one task
         * has been found whose block time has not expired there is no need to
         * look any further down the list. */
        if( xConstTickCount >= xNextTaskUnblockTime )
1000333a:	1001c7b7          	lui	a5,0x1001c
1000333e:	6087a783          	lw	a5,1544(a5) # 1001c608 <xNextTaskUnblockTime>
10003342:	fe842703          	lw	a4,-24(s0)
10003346:	1ef76663          	bltu	a4,a5,10003532 <.L212>

1000334a <.L219>:
        {
            for( ; ; )
            {
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
1000334a:	1001c7b7          	lui	a5,0x1001c
1000334e:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003352:	439c                	lw	a5,0(a5)
10003354:	e799                	bnez	a5,10003362 <.L213>
                    /* The delayed list is empty.  Set xNextTaskUnblockTime
                     * to the maximum possible value so it is extremely
                     * unlikely that the
                     * if( xTickCount >= xNextTaskUnblockTime ) test will pass
                     * next time through. */
                    xNextTaskUnblockTime = portMAX_DELAY;
10003356:	1001c7b7          	lui	a5,0x1001c
1000335a:	577d                	li	a4,-1
1000335c:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>
                    break;
10003360:	aac9                	j	10003532 <.L212>

10003362 <.L213>:
                     * at which the task at the head of the delayed list must
                     * be removed from the Blocked state. */
                    /* MISRA Ref 11.5.3 [Void pointer assignment] */
                    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                    /* coverity[misra_c_2012_rule_11_5_violation] */
                    pxTCB = listGET_OWNER_OF_HEAD_ENTRY( pxDelayedTaskList );
10003362:	1001c7b7          	lui	a5,0x1001c
10003366:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
1000336a:	47dc                	lw	a5,12(a5)
1000336c:	47dc                	lw	a5,12(a5)
1000336e:	fef42023          	sw	a5,-32(s0)
                    xItemValue = listGET_LIST_ITEM_VALUE( &( pxTCB->xStateListItem ) );
10003372:	fe042783          	lw	a5,-32(s0)
10003376:	43dc                	lw	a5,4(a5)
10003378:	fcf42e23          	sw	a5,-36(s0)

                    if( xConstTickCount < xItemValue )
1000337c:	fe842703          	lw	a4,-24(s0)
10003380:	fdc42783          	lw	a5,-36(s0)
10003384:	00f77963          	bgeu	a4,a5,10003396 <.L214>
                        /* It is not time to unblock this item yet, but the
                         * item value is the time at which the task at the head
                         * of the blocked list must be removed from the Blocked
                         * state -  so record the item value in
                         * xNextTaskUnblockTime. */
                        xNextTaskUnblockTime = xItemValue;
10003388:	1001c7b7          	lui	a5,0x1001c
1000338c:	fdc42703          	lw	a4,-36(s0)
10003390:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>
                        break;
10003394:	aa79                	j	10003532 <.L212>

10003396 <.L214>:
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* It is time to remove the item from the Blocked state. */
                    listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10003396:	fe042783          	lw	a5,-32(s0)
1000339a:	4bdc                	lw	a5,20(a5)
1000339c:	fcf42c23          	sw	a5,-40(s0)
100033a0:	fe042783          	lw	a5,-32(s0)
100033a4:	479c                	lw	a5,8(a5)
100033a6:	fe042703          	lw	a4,-32(s0)
100033aa:	4758                	lw	a4,12(a4)
100033ac:	c798                	sw	a4,8(a5)
100033ae:	fe042783          	lw	a5,-32(s0)
100033b2:	47dc                	lw	a5,12(a5)
100033b4:	fe042703          	lw	a4,-32(s0)
100033b8:	4718                	lw	a4,8(a4)
100033ba:	c3d8                	sw	a4,4(a5)
100033bc:	fd842783          	lw	a5,-40(s0)
100033c0:	43d8                	lw	a4,4(a5)
100033c2:	fe042783          	lw	a5,-32(s0)
100033c6:	0791                	addi	a5,a5,4
100033c8:	00f71863          	bne	a4,a5,100033d8 <.L215>
100033cc:	fe042783          	lw	a5,-32(s0)
100033d0:	47d8                	lw	a4,12(a5)
100033d2:	fd842783          	lw	a5,-40(s0)
100033d6:	c3d8                	sw	a4,4(a5)

100033d8 <.L215>:
100033d8:	fe042783          	lw	a5,-32(s0)
100033dc:	0007aa23          	sw	zero,20(a5)
100033e0:	fd842783          	lw	a5,-40(s0)
100033e4:	439c                	lw	a5,0(a5)
100033e6:	fff78713          	addi	a4,a5,-1
100033ea:	fd842783          	lw	a5,-40(s0)
100033ee:	c398                	sw	a4,0(a5)

100033f0 <.LBE23>:

                    /* Is the task waiting on an event also?  If so remove
                     * it from the event list. */
                    if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
100033f0:	fe042783          	lw	a5,-32(s0)
100033f4:	579c                	lw	a5,40(a5)
100033f6:	cfb1                	beqz	a5,10003452 <.L216>

100033f8 <.LBB24>:
                    {
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
100033f8:	fe042783          	lw	a5,-32(s0)
100033fc:	579c                	lw	a5,40(a5)
100033fe:	fcf42a23          	sw	a5,-44(s0)
10003402:	fe042783          	lw	a5,-32(s0)
10003406:	4fdc                	lw	a5,28(a5)
10003408:	fe042703          	lw	a4,-32(s0)
1000340c:	5318                	lw	a4,32(a4)
1000340e:	c798                	sw	a4,8(a5)
10003410:	fe042783          	lw	a5,-32(s0)
10003414:	539c                	lw	a5,32(a5)
10003416:	fe042703          	lw	a4,-32(s0)
1000341a:	4f58                	lw	a4,28(a4)
1000341c:	c3d8                	sw	a4,4(a5)
1000341e:	fd442783          	lw	a5,-44(s0)
10003422:	43d8                	lw	a4,4(a5)
10003424:	fe042783          	lw	a5,-32(s0)
10003428:	07e1                	addi	a5,a5,24
1000342a:	00f71863          	bne	a4,a5,1000343a <.L217>
1000342e:	fe042783          	lw	a5,-32(s0)
10003432:	5398                	lw	a4,32(a5)
10003434:	fd442783          	lw	a5,-44(s0)
10003438:	c3d8                	sw	a4,4(a5)

1000343a <.L217>:
1000343a:	fe042783          	lw	a5,-32(s0)
1000343e:	0207a423          	sw	zero,40(a5)
10003442:	fd442783          	lw	a5,-44(s0)
10003446:	439c                	lw	a5,0(a5)
10003448:	fff78713          	addi	a4,a5,-1
1000344c:	fd442783          	lw	a5,-44(s0)
10003450:	c398                	sw	a4,0(a5)

10003452 <.L216>:
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* Place the unblocked task into the appropriate ready
                     * list. */
                    prvAddTaskToReadyList( pxTCB );
10003452:	fe042783          	lw	a5,-32(s0)
10003456:	57dc                	lw	a5,44(a5)
10003458:	4705                	li	a4,1
1000345a:	00f71733          	sll	a4,a4,a5
1000345e:	1001c7b7          	lui	a5,0x1001c
10003462:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10003466:	8f5d                	or	a4,a4,a5
10003468:	1001c7b7          	lui	a5,0x1001c
1000346c:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

10003470 <.LBB25>:
10003470:	fe042783          	lw	a5,-32(s0)
10003474:	57d8                	lw	a4,44(a5)
10003476:	1001c7b7          	lui	a5,0x1001c
1000347a:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
1000347e:	87ba                	mv	a5,a4
10003480:	078a                	slli	a5,a5,0x2
10003482:	97ba                	add	a5,a5,a4
10003484:	078a                	slli	a5,a5,0x2
10003486:	97b6                	add	a5,a5,a3
10003488:	43dc                	lw	a5,4(a5)
1000348a:	fcf42823          	sw	a5,-48(s0)
1000348e:	fe042783          	lw	a5,-32(s0)
10003492:	fd042703          	lw	a4,-48(s0)
10003496:	c798                	sw	a4,8(a5)
10003498:	fd042783          	lw	a5,-48(s0)
1000349c:	4798                	lw	a4,8(a5)
1000349e:	fe042783          	lw	a5,-32(s0)
100034a2:	c7d8                	sw	a4,12(a5)
100034a4:	fd042783          	lw	a5,-48(s0)
100034a8:	479c                	lw	a5,8(a5)
100034aa:	fe042703          	lw	a4,-32(s0)
100034ae:	0711                	addi	a4,a4,4
100034b0:	c3d8                	sw	a4,4(a5)
100034b2:	fe042783          	lw	a5,-32(s0)
100034b6:	00478713          	addi	a4,a5,4
100034ba:	fd042783          	lw	a5,-48(s0)
100034be:	c798                	sw	a4,8(a5)
100034c0:	fe042783          	lw	a5,-32(s0)
100034c4:	57d8                	lw	a4,44(a5)
100034c6:	87ba                	mv	a5,a4
100034c8:	078a                	slli	a5,a5,0x2
100034ca:	97ba                	add	a5,a5,a4
100034cc:	078a                	slli	a5,a5,0x2
100034ce:	1001c737          	lui	a4,0x1001c
100034d2:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
100034d6:	973e                	add	a4,a4,a5
100034d8:	fe042783          	lw	a5,-32(s0)
100034dc:	cbd8                	sw	a4,20(a5)
100034de:	fe042783          	lw	a5,-32(s0)
100034e2:	57d8                	lw	a4,44(a5)
100034e4:	1001c7b7          	lui	a5,0x1001c
100034e8:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
100034ec:	87ba                	mv	a5,a4
100034ee:	078a                	slli	a5,a5,0x2
100034f0:	97ba                	add	a5,a5,a4
100034f2:	078a                	slli	a5,a5,0x2
100034f4:	97b6                	add	a5,a5,a3
100034f6:	439c                	lw	a5,0(a5)
100034f8:	fe042703          	lw	a4,-32(s0)
100034fc:	5758                	lw	a4,44(a4)
100034fe:	00178693          	addi	a3,a5,1
10003502:	1001c7b7          	lui	a5,0x1001c
10003506:	4ec78613          	addi	a2,a5,1260 # 1001c4ec <pxReadyTasksLists>
1000350a:	87ba                	mv	a5,a4
1000350c:	078a                	slli	a5,a5,0x2
1000350e:	97ba                	add	a5,a5,a4
10003510:	078a                	slli	a5,a5,0x2
10003512:	97b2                	add	a5,a5,a2
10003514:	c394                	sw	a3,0(a5)

10003516 <.LBE25>:
                             * task.
                             * The case of equal priority tasks sharing
                             * processing time (which happens when both
                             * preemption and time slicing are on) is
                             * handled below.*/
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
10003516:	fe042783          	lw	a5,-32(s0)
1000351a:	57d8                	lw	a4,44(a5)
1000351c:	1001c7b7          	lui	a5,0x1001c
10003520:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003524:	57dc                	lw	a5,44(a5)
10003526:	e2e7f2e3          	bgeu	a5,a4,1000334a <.L219>
                            {
                                xSwitchRequired = pdTRUE;
1000352a:	4785                	li	a5,1
1000352c:	fef42623          	sw	a5,-20(s0)
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10003530:	bd29                	j	1000334a <.L219>

10003532 <.L212>:
         * writer has not explicitly turned time slicing off. */
        #if ( ( configUSE_PREEMPTION == 1 ) && ( configUSE_TIME_SLICING == 1 ) )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                if( listCURRENT_LIST_LENGTH( &( pxReadyTasksLists[ pxCurrentTCB->uxPriority ] ) ) > 1U )
10003532:	1001c7b7          	lui	a5,0x1001c
10003536:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
1000353a:	57d8                	lw	a4,44(a5)
1000353c:	1001c7b7          	lui	a5,0x1001c
10003540:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
10003544:	87ba                	mv	a5,a4
10003546:	078a                	slli	a5,a5,0x2
10003548:	97ba                	add	a5,a5,a4
1000354a:	078a                	slli	a5,a5,0x2
1000354c:	97b6                	add	a5,a5,a3
1000354e:	4398                	lw	a4,0(a5)
10003550:	4785                	li	a5,1
10003552:	00e7f563          	bgeu	a5,a4,1000355c <.L220>
                {
                    xSwitchRequired = pdTRUE;
10003556:	4785                	li	a5,1
10003558:	fef42623          	sw	a5,-20(s0)

1000355c <.L220>:

        #if ( configUSE_TICK_HOOK == 1 )
        {
            /* Guard against the tick hook being called when the pended tick
             * count is being unwound (when the scheduler is being unlocked). */
            if( xPendedTicks == ( TickType_t ) 0 )
1000355c:	1001c7b7          	lui	a5,0x1001c
10003560:	5f87a783          	lw	a5,1528(a5) # 1001c5f8 <xPendedTicks>
10003564:	e399                	bnez	a5,1000356a <.L221>
            {
                vApplicationTickHook();
10003566:	a0bfe0ef          	jal	10001f70 <vApplicationTickHook>

1000356a <.L221>:
        #if ( configUSE_PREEMPTION == 1 )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                /* For single core the core ID is always 0. */
                if( xYieldPendings[ 0 ] != pdFALSE )
1000356a:	1001c7b7          	lui	a5,0x1001c
1000356e:	5fc7a783          	lw	a5,1532(a5) # 1001c5fc <xYieldPendings>
10003572:	c38d                	beqz	a5,10003594 <.L222>
                {
                    xSwitchRequired = pdTRUE;
10003574:	4785                	li	a5,1
10003576:	fef42623          	sw	a5,-20(s0)
1000357a:	a829                	j	10003594 <.L222>

1000357c <.L210>:
        }
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    else
    {
        xPendedTicks += 1U;
1000357c:	1001c7b7          	lui	a5,0x1001c
10003580:	5f87a783          	lw	a5,1528(a5) # 1001c5f8 <xPendedTicks>
10003584:	00178713          	addi	a4,a5,1
10003588:	1001c7b7          	lui	a5,0x1001c
1000358c:	5ee7ac23          	sw	a4,1528(a5) # 1001c5f8 <xPendedTicks>

        /* The tick hook gets called at regular intervals, even if the
         * scheduler is locked. */
        #if ( configUSE_TICK_HOOK == 1 )
        {
            vApplicationTickHook();
10003590:	9e1fe0ef          	jal	10001f70 <vApplicationTickHook>

10003594 <.L222>:
        #endif
    }

    traceRETURN_xTaskIncrementTick( xSwitchRequired );

    return xSwitchRequired;
10003594:	fec42783          	lw	a5,-20(s0)
}
10003598:	853e                	mv	a0,a5
1000359a:	50b2                	lw	ra,44(sp)
1000359c:	5422                	lw	s0,40(sp)
1000359e:	6145                	addi	sp,sp,48
100035a0:	8082                	ret

100035a2 <vTaskSwitchContext>:
#endif /* configUSE_APPLICATION_TASK_TAG */
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )
    void vTaskSwitchContext( void )
    {
100035a2:	7179                	addi	sp,sp,-48
100035a4:	d606                	sw	ra,44(sp)
100035a6:	d422                	sw	s0,40(sp)
100035a8:	1800                	addi	s0,sp,48
        traceENTER_vTaskSwitchContext();

        if( uxSchedulerSuspended != ( UBaseType_t ) 0U )
100035aa:	1001c7b7          	lui	a5,0x1001c
100035ae:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
100035b2:	c799                	beqz	a5,100035c0 <.L225>
        {
            /* The scheduler is currently suspended - do not allow a context
             * switch. */
            xYieldPendings[ 0 ] = pdTRUE;
100035b4:	1001c7b7          	lui	a5,0x1001c
100035b8:	4705                	li	a4,1
100035ba:	5ee7ae23          	sw	a4,1532(a5) # 1001c5fc <xYieldPendings>
            }
            #endif
        }

        traceRETURN_vTaskSwitchContext();
    }
100035be:	aa09                	j	100036d0 <.L230>

100035c0 <.L225>:
            xYieldPendings[ 0 ] = pdFALSE;
100035c0:	1001c7b7          	lui	a5,0x1001c
100035c4:	5e07ae23          	sw	zero,1532(a5) # 1001c5fc <xYieldPendings>

100035c8 <.LBB26>:
            taskCHECK_FOR_STACK_OVERFLOW();
100035c8:	1001c7b7          	lui	a5,0x1001c
100035cc:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100035d0:	5b9c                	lw	a5,48(a5)
100035d2:	fef42623          	sw	a5,-20(s0)
100035d6:	a5a5a7b7          	lui	a5,0xa5a5a
100035da:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__sstack+0x9595a5a5>
100035de:	fef42423          	sw	a5,-24(s0)
100035e2:	1001c7b7          	lui	a5,0x1001c
100035e6:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100035ea:	4398                	lw	a4,0(a5)
100035ec:	1001c7b7          	lui	a5,0x1001c
100035f0:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100035f4:	5b9c                	lw	a5,48(a5)
100035f6:	04e7f163          	bgeu	a5,a4,10003638 <.L227>
100035fa:	fec42783          	lw	a5,-20(s0)
100035fe:	439c                	lw	a5,0(a5)
10003600:	fe842703          	lw	a4,-24(s0)
10003604:	02f71a63          	bne	a4,a5,10003638 <.L227>
10003608:	fec42783          	lw	a5,-20(s0)
1000360c:	0791                	addi	a5,a5,4
1000360e:	439c                	lw	a5,0(a5)
10003610:	fe842703          	lw	a4,-24(s0)
10003614:	02f71263          	bne	a4,a5,10003638 <.L227>
10003618:	fec42783          	lw	a5,-20(s0)
1000361c:	07a1                	addi	a5,a5,8
1000361e:	439c                	lw	a5,0(a5)
10003620:	fe842703          	lw	a4,-24(s0)
10003624:	00f71a63          	bne	a4,a5,10003638 <.L227>
10003628:	fec42783          	lw	a5,-20(s0)
1000362c:	07b1                	addi	a5,a5,12
1000362e:	439c                	lw	a5,0(a5)
10003630:	fe842703          	lw	a4,-24(s0)
10003634:	02f70363          	beq	a4,a5,1000365a <.L228>

10003638 <.L227>:
10003638:	1001c7b7          	lui	a5,0x1001c
1000363c:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003640:	03478793          	addi	a5,a5,52
10003644:	fef42223          	sw	a5,-28(s0)
10003648:	1001c7b7          	lui	a5,0x1001c
1000364c:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003650:	fe442583          	lw	a1,-28(s0)
10003654:	853e                	mv	a0,a5
10003656:	8cffe0ef          	jal	10001f24 <vApplicationStackOverflowHook>

1000365a <.L228>:
            taskSELECT_HIGHEST_PRIORITY_TASK();
1000365a:	1001c7b7          	lui	a5,0x1001c
1000365e:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10003662:	853e                	mv	a0,a5
10003664:	2cb050ef          	jal	1000912e <__clzsi2>
10003668:	87aa                	mv	a5,a0
1000366a:	873e                	mv	a4,a5
1000366c:	47fd                	li	a5,31
1000366e:	8f99                	sub	a5,a5,a4
10003670:	fef42023          	sw	a5,-32(s0)

10003674 <.LBB29>:
10003674:	fe042703          	lw	a4,-32(s0)
10003678:	87ba                	mv	a5,a4
1000367a:	078a                	slli	a5,a5,0x2
1000367c:	97ba                	add	a5,a5,a4
1000367e:	078a                	slli	a5,a5,0x2
10003680:	1001c737          	lui	a4,0x1001c
10003684:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
10003688:	97ba                	add	a5,a5,a4
1000368a:	fcf42e23          	sw	a5,-36(s0)
1000368e:	fdc42783          	lw	a5,-36(s0)
10003692:	43dc                	lw	a5,4(a5)
10003694:	43d8                	lw	a4,4(a5)
10003696:	fdc42783          	lw	a5,-36(s0)
1000369a:	c3d8                	sw	a4,4(a5)
1000369c:	fdc42783          	lw	a5,-36(s0)
100036a0:	43d8                	lw	a4,4(a5)
100036a2:	fdc42783          	lw	a5,-36(s0)
100036a6:	07a1                	addi	a5,a5,8
100036a8:	00f71863          	bne	a4,a5,100036b8 <.L229>
100036ac:	fdc42783          	lw	a5,-36(s0)
100036b0:	47d8                	lw	a4,12(a5)
100036b2:	fdc42783          	lw	a5,-36(s0)
100036b6:	c3d8                	sw	a4,4(a5)

100036b8 <.L229>:
100036b8:	fdc42783          	lw	a5,-36(s0)
100036bc:	43dc                	lw	a5,4(a5)
100036be:	47d8                	lw	a4,12(a5)
100036c0:	1001c7b7          	lui	a5,0x1001c
100036c4:	4ee7a423          	sw	a4,1256(a5) # 1001c4e8 <pxCurrentTCB>

100036c8 <.LBE28>:
            portTASK_SWITCH_HOOK( pxCurrentTCB );
100036c8:	1001c7b7          	lui	a5,0x1001c
100036cc:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>

100036d0 <.L230>:
    }
100036d0:	0001                	nop
100036d2:	50b2                	lw	ra,44(sp)
100036d4:	5422                	lw	s0,40(sp)
100036d6:	6145                	addi	sp,sp,48
100036d8:	8082                	ret

100036da <vTaskPlaceOnEventList>:
#endif /* if ( configNUMBER_OF_CORES > 1 ) */
/*-----------------------------------------------------------*/

void vTaskPlaceOnEventList( List_t * const pxEventList,
                            const TickType_t xTicksToWait )
{
100036da:	1101                	addi	sp,sp,-32
100036dc:	ce06                	sw	ra,28(sp)
100036de:	cc22                	sw	s0,24(sp)
100036e0:	1000                	addi	s0,sp,32
100036e2:	fea42623          	sw	a0,-20(s0)
100036e6:	feb42423          	sw	a1,-24(s0)
     *      xItemValue = ( configMAX_PRIORITIES - uxPriority )
     * Therefore, the event list is sorted in descending priority order.
     *
     * The queue that contains the event list is locked, preventing
     * simultaneous access from interrupts. */
    vListInsert( pxEventList, &( pxCurrentTCB->xEventListItem ) );
100036ea:	1001c7b7          	lui	a5,0x1001c
100036ee:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100036f2:	07e1                	addi	a5,a5,24
100036f4:	85be                	mv	a1,a5
100036f6:	fec42503          	lw	a0,-20(s0)
100036fa:	079000ef          	jal	10003f72 <vListInsert>

    prvAddCurrentTaskToDelayedList( xTicksToWait, pdTRUE );
100036fe:	4585                	li	a1,1
10003700:	fe842503          	lw	a0,-24(s0)
10003704:	2d31                	jal	10003d20 <prvAddCurrentTaskToDelayedList>

    traceRETURN_vTaskPlaceOnEventList();
}
10003706:	0001                	nop
10003708:	40f2                	lw	ra,28(sp)
1000370a:	4462                	lw	s0,24(sp)
1000370c:	6105                	addi	sp,sp,32
1000370e:	8082                	ret

10003710 <vTaskPlaceOnEventListRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vTaskPlaceOnEventListRestricted( List_t * const pxEventList,
                                          TickType_t xTicksToWait,
                                          const BaseType_t xWaitIndefinitely )
    {
10003710:	7179                	addi	sp,sp,-48
10003712:	d606                	sw	ra,44(sp)
10003714:	d422                	sw	s0,40(sp)
10003716:	1800                	addi	s0,sp,48
10003718:	fca42e23          	sw	a0,-36(s0)
1000371c:	fcb42c23          	sw	a1,-40(s0)
10003720:	fcc42a23          	sw	a2,-44(s0)

10003724 <.LBB31>:

        /* Place the event list item of the TCB in the appropriate event list.
         * In this case it is assume that this is the only task that is going to
         * be waiting on this event list, so the faster vListInsertEnd() function
         * can be used in place of vListInsert. */
        listINSERT_END( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10003724:	fdc42783          	lw	a5,-36(s0)
10003728:	43dc                	lw	a5,4(a5)
1000372a:	fef42623          	sw	a5,-20(s0)
1000372e:	1001c7b7          	lui	a5,0x1001c
10003732:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003736:	fec42703          	lw	a4,-20(s0)
1000373a:	cfd8                	sw	a4,28(a5)
1000373c:	1001c7b7          	lui	a5,0x1001c
10003740:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003744:	fec42703          	lw	a4,-20(s0)
10003748:	4718                	lw	a4,8(a4)
1000374a:	d398                	sw	a4,32(a5)
1000374c:	1001c7b7          	lui	a5,0x1001c
10003750:	4e87a703          	lw	a4,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003754:	fec42783          	lw	a5,-20(s0)
10003758:	479c                	lw	a5,8(a5)
1000375a:	0761                	addi	a4,a4,24
1000375c:	c3d8                	sw	a4,4(a5)
1000375e:	1001c7b7          	lui	a5,0x1001c
10003762:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003766:	01878713          	addi	a4,a5,24
1000376a:	fec42783          	lw	a5,-20(s0)
1000376e:	c798                	sw	a4,8(a5)
10003770:	1001c7b7          	lui	a5,0x1001c
10003774:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003778:	fdc42703          	lw	a4,-36(s0)
1000377c:	d798                	sw	a4,40(a5)
1000377e:	fdc42783          	lw	a5,-36(s0)
10003782:	439c                	lw	a5,0(a5)
10003784:	00178713          	addi	a4,a5,1
10003788:	fdc42783          	lw	a5,-36(s0)
1000378c:	c398                	sw	a4,0(a5)

1000378e <.LBE31>:

        /* If the task should block indefinitely then set the block time to a
         * value that will be recognised as an indefinite delay inside the
         * prvAddCurrentTaskToDelayedList() function. */
        if( xWaitIndefinitely != pdFALSE )
1000378e:	fd442783          	lw	a5,-44(s0)
10003792:	c781                	beqz	a5,1000379a <.L234>
        {
            xTicksToWait = portMAX_DELAY;
10003794:	57fd                	li	a5,-1
10003796:	fcf42c23          	sw	a5,-40(s0)

1000379a <.L234>:
        }

        traceTASK_DELAY_UNTIL( ( xTickCount + xTicksToWait ) );
        prvAddCurrentTaskToDelayedList( xTicksToWait, xWaitIndefinitely );
1000379a:	fd442583          	lw	a1,-44(s0)
1000379e:	fd842503          	lw	a0,-40(s0)
100037a2:	2bbd                	jal	10003d20 <prvAddCurrentTaskToDelayedList>

        traceRETURN_vTaskPlaceOnEventListRestricted();
    }
100037a4:	0001                	nop
100037a6:	50b2                	lw	ra,44(sp)
100037a8:	5422                	lw	s0,40(sp)
100037aa:	6145                	addi	sp,sp,48
100037ac:	8082                	ret

100037ae <xTaskRemoveFromEventList>:

#endif /* configUSE_TIMERS */
/*-----------------------------------------------------------*/

BaseType_t xTaskRemoveFromEventList( const List_t * const pxEventList )
{
100037ae:	7139                	addi	sp,sp,-64
100037b0:	de06                	sw	ra,60(sp)
100037b2:	dc22                	sw	s0,56(sp)
100037b4:	0080                	addi	s0,sp,64
100037b6:	fca42623          	sw	a0,-52(s0)
     * This function assumes that a check has already been made to ensure that
     * pxEventList is not empty. */
    /* MISRA Ref 11.5.3 [Void pointer assignment] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
    /* coverity[misra_c_2012_rule_11_5_violation] */
    pxUnblockedTCB = listGET_OWNER_OF_HEAD_ENTRY( pxEventList );
100037ba:	fcc42783          	lw	a5,-52(s0)
100037be:	47dc                	lw	a5,12(a5)
100037c0:	47dc                	lw	a5,12(a5)
100037c2:	fef42423          	sw	a5,-24(s0)

100037c6 <.LBB32>:
    configASSERT( pxUnblockedTCB );
    listREMOVE_ITEM( &( pxUnblockedTCB->xEventListItem ) );
100037c6:	fe842783          	lw	a5,-24(s0)
100037ca:	579c                	lw	a5,40(a5)
100037cc:	fef42223          	sw	a5,-28(s0)
100037d0:	fe842783          	lw	a5,-24(s0)
100037d4:	4fdc                	lw	a5,28(a5)
100037d6:	fe842703          	lw	a4,-24(s0)
100037da:	5318                	lw	a4,32(a4)
100037dc:	c798                	sw	a4,8(a5)
100037de:	fe842783          	lw	a5,-24(s0)
100037e2:	539c                	lw	a5,32(a5)
100037e4:	fe842703          	lw	a4,-24(s0)
100037e8:	4f58                	lw	a4,28(a4)
100037ea:	c3d8                	sw	a4,4(a5)
100037ec:	fe442783          	lw	a5,-28(s0)
100037f0:	43d8                	lw	a4,4(a5)
100037f2:	fe842783          	lw	a5,-24(s0)
100037f6:	07e1                	addi	a5,a5,24
100037f8:	00f71863          	bne	a4,a5,10003808 <.L236>
100037fc:	fe842783          	lw	a5,-24(s0)
10003800:	5398                	lw	a4,32(a5)
10003802:	fe442783          	lw	a5,-28(s0)
10003806:	c3d8                	sw	a4,4(a5)

10003808 <.L236>:
10003808:	fe842783          	lw	a5,-24(s0)
1000380c:	0207a423          	sw	zero,40(a5)
10003810:	fe442783          	lw	a5,-28(s0)
10003814:	439c                	lw	a5,0(a5)
10003816:	fff78713          	addi	a4,a5,-1
1000381a:	fe442783          	lw	a5,-28(s0)
1000381e:	c398                	sw	a4,0(a5)

10003820 <.LBE32>:

    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10003820:	1001c7b7          	lui	a5,0x1001c
10003824:	6107a783          	lw	a5,1552(a5) # 1001c610 <uxSchedulerSuspended>
10003828:	12079263          	bnez	a5,1000394c <.L237>

1000382c <.LBB33>:
    {
        listREMOVE_ITEM( &( pxUnblockedTCB->xStateListItem ) );
1000382c:	fe842783          	lw	a5,-24(s0)
10003830:	4bdc                	lw	a5,20(a5)
10003832:	fcf42e23          	sw	a5,-36(s0)
10003836:	fe842783          	lw	a5,-24(s0)
1000383a:	479c                	lw	a5,8(a5)
1000383c:	fe842703          	lw	a4,-24(s0)
10003840:	4758                	lw	a4,12(a4)
10003842:	c798                	sw	a4,8(a5)
10003844:	fe842783          	lw	a5,-24(s0)
10003848:	47dc                	lw	a5,12(a5)
1000384a:	fe842703          	lw	a4,-24(s0)
1000384e:	4718                	lw	a4,8(a4)
10003850:	c3d8                	sw	a4,4(a5)
10003852:	fdc42783          	lw	a5,-36(s0)
10003856:	43d8                	lw	a4,4(a5)
10003858:	fe842783          	lw	a5,-24(s0)
1000385c:	0791                	addi	a5,a5,4
1000385e:	00f71863          	bne	a4,a5,1000386e <.L238>
10003862:	fe842783          	lw	a5,-24(s0)
10003866:	47d8                	lw	a4,12(a5)
10003868:	fdc42783          	lw	a5,-36(s0)
1000386c:	c3d8                	sw	a4,4(a5)

1000386e <.L238>:
1000386e:	fe842783          	lw	a5,-24(s0)
10003872:	0007aa23          	sw	zero,20(a5)
10003876:	fdc42783          	lw	a5,-36(s0)
1000387a:	439c                	lw	a5,0(a5)
1000387c:	fff78713          	addi	a4,a5,-1
10003880:	fdc42783          	lw	a5,-36(s0)
10003884:	c398                	sw	a4,0(a5)

10003886 <.LBE33>:
        prvAddTaskToReadyList( pxUnblockedTCB );
10003886:	fe842783          	lw	a5,-24(s0)
1000388a:	57dc                	lw	a5,44(a5)
1000388c:	4705                	li	a4,1
1000388e:	00f71733          	sll	a4,a4,a5
10003892:	1001c7b7          	lui	a5,0x1001c
10003896:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
1000389a:	8f5d                	or	a4,a4,a5
1000389c:	1001c7b7          	lui	a5,0x1001c
100038a0:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

100038a4 <.LBB34>:
100038a4:	fe842783          	lw	a5,-24(s0)
100038a8:	57d8                	lw	a4,44(a5)
100038aa:	1001c7b7          	lui	a5,0x1001c
100038ae:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
100038b2:	87ba                	mv	a5,a4
100038b4:	078a                	slli	a5,a5,0x2
100038b6:	97ba                	add	a5,a5,a4
100038b8:	078a                	slli	a5,a5,0x2
100038ba:	97b6                	add	a5,a5,a3
100038bc:	43dc                	lw	a5,4(a5)
100038be:	fcf42c23          	sw	a5,-40(s0)
100038c2:	fe842783          	lw	a5,-24(s0)
100038c6:	fd842703          	lw	a4,-40(s0)
100038ca:	c798                	sw	a4,8(a5)
100038cc:	fd842783          	lw	a5,-40(s0)
100038d0:	4798                	lw	a4,8(a5)
100038d2:	fe842783          	lw	a5,-24(s0)
100038d6:	c7d8                	sw	a4,12(a5)
100038d8:	fd842783          	lw	a5,-40(s0)
100038dc:	479c                	lw	a5,8(a5)
100038de:	fe842703          	lw	a4,-24(s0)
100038e2:	0711                	addi	a4,a4,4
100038e4:	c3d8                	sw	a4,4(a5)
100038e6:	fe842783          	lw	a5,-24(s0)
100038ea:	00478713          	addi	a4,a5,4
100038ee:	fd842783          	lw	a5,-40(s0)
100038f2:	c798                	sw	a4,8(a5)
100038f4:	fe842783          	lw	a5,-24(s0)
100038f8:	57d8                	lw	a4,44(a5)
100038fa:	87ba                	mv	a5,a4
100038fc:	078a                	slli	a5,a5,0x2
100038fe:	97ba                	add	a5,a5,a4
10003900:	078a                	slli	a5,a5,0x2
10003902:	1001c737          	lui	a4,0x1001c
10003906:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
1000390a:	973e                	add	a4,a4,a5
1000390c:	fe842783          	lw	a5,-24(s0)
10003910:	cbd8                	sw	a4,20(a5)
10003912:	fe842783          	lw	a5,-24(s0)
10003916:	57d8                	lw	a4,44(a5)
10003918:	1001c7b7          	lui	a5,0x1001c
1000391c:	4ec78693          	addi	a3,a5,1260 # 1001c4ec <pxReadyTasksLists>
10003920:	87ba                	mv	a5,a4
10003922:	078a                	slli	a5,a5,0x2
10003924:	97ba                	add	a5,a5,a4
10003926:	078a                	slli	a5,a5,0x2
10003928:	97b6                	add	a5,a5,a3
1000392a:	439c                	lw	a5,0(a5)
1000392c:	fe842703          	lw	a4,-24(s0)
10003930:	5758                	lw	a4,44(a4)
10003932:	00178693          	addi	a3,a5,1
10003936:	1001c7b7          	lui	a5,0x1001c
1000393a:	4ec78613          	addi	a2,a5,1260 # 1001c4ec <pxReadyTasksLists>
1000393e:	87ba                	mv	a5,a4
10003940:	078a                	slli	a5,a5,0x2
10003942:	97ba                	add	a5,a5,a4
10003944:	078a                	slli	a5,a5,0x2
10003946:	97b2                	add	a5,a5,a2
10003948:	c394                	sw	a3,0(a5)

1000394a <.LBE34>:
1000394a:	a0a5                	j	100039b2 <.L239>

1000394c <.L237>:
    }
    else
    {
        /* The delayed and ready lists cannot be accessed, so hold this task
         * pending until the scheduler is resumed. */
        listINSERT_END( &( xPendingReadyList ), &( pxUnblockedTCB->xEventListItem ) );
1000394c:	1001c7b7          	lui	a5,0x1001c
10003950:	5a878793          	addi	a5,a5,1448 # 1001c5a8 <xPendingReadyList>
10003954:	43dc                	lw	a5,4(a5)
10003956:	fef42023          	sw	a5,-32(s0)
1000395a:	fe842783          	lw	a5,-24(s0)
1000395e:	fe042703          	lw	a4,-32(s0)
10003962:	cfd8                	sw	a4,28(a5)
10003964:	fe042783          	lw	a5,-32(s0)
10003968:	4798                	lw	a4,8(a5)
1000396a:	fe842783          	lw	a5,-24(s0)
1000396e:	d398                	sw	a4,32(a5)
10003970:	fe042783          	lw	a5,-32(s0)
10003974:	479c                	lw	a5,8(a5)
10003976:	fe842703          	lw	a4,-24(s0)
1000397a:	0761                	addi	a4,a4,24
1000397c:	c3d8                	sw	a4,4(a5)
1000397e:	fe842783          	lw	a5,-24(s0)
10003982:	01878713          	addi	a4,a5,24
10003986:	fe042783          	lw	a5,-32(s0)
1000398a:	c798                	sw	a4,8(a5)
1000398c:	fe842783          	lw	a5,-24(s0)
10003990:	1001c737          	lui	a4,0x1001c
10003994:	5a870713          	addi	a4,a4,1448 # 1001c5a8 <xPendingReadyList>
10003998:	d798                	sw	a4,40(a5)
1000399a:	1001c7b7          	lui	a5,0x1001c
1000399e:	5a878793          	addi	a5,a5,1448 # 1001c5a8 <xPendingReadyList>
100039a2:	439c                	lw	a5,0(a5)
100039a4:	00178713          	addi	a4,a5,1
100039a8:	1001c7b7          	lui	a5,0x1001c
100039ac:	5a878793          	addi	a5,a5,1448 # 1001c5a8 <xPendingReadyList>
100039b0:	c398                	sw	a4,0(a5)

100039b2 <.L239>:
    }

    #if ( configNUMBER_OF_CORES == 1 )
    {
        if( pxUnblockedTCB->uxPriority > pxCurrentTCB->uxPriority )
100039b2:	fe842783          	lw	a5,-24(s0)
100039b6:	57d8                	lw	a4,44(a5)
100039b8:	1001c7b7          	lui	a5,0x1001c
100039bc:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
100039c0:	57dc                	lw	a5,44(a5)
100039c2:	00e7fb63          	bgeu	a5,a4,100039d8 <.L240>
        {
            /* Return true if the task removed from the event list has a higher
             * priority than the calling task.  This allows the calling task to know if
             * it should force a context switch now. */
            xReturn = pdTRUE;
100039c6:	4785                	li	a5,1
100039c8:	fef42623          	sw	a5,-20(s0)

            /* Mark that a yield is pending in case the user is not using the
             * "xHigherPriorityTaskWoken" parameter to an ISR safe FreeRTOS function. */
            xYieldPendings[ 0 ] = pdTRUE;
100039cc:	1001c7b7          	lui	a5,0x1001c
100039d0:	4705                	li	a4,1
100039d2:	5ee7ae23          	sw	a4,1532(a5) # 1001c5fc <xYieldPendings>
100039d6:	a019                	j	100039dc <.L241>

100039d8 <.L240>:
        }
        else
        {
            xReturn = pdFALSE;
100039d8:	fe042623          	sw	zero,-20(s0)

100039dc <.L241>:
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_xTaskRemoveFromEventList( xReturn );
    return xReturn;
100039dc:	fec42783          	lw	a5,-20(s0)
}
100039e0:	853e                	mv	a0,a5
100039e2:	50f2                	lw	ra,60(sp)
100039e4:	5462                	lw	s0,56(sp)
100039e6:	6121                	addi	sp,sp,64
100039e8:	8082                	ret

100039ea <vTaskInternalSetTimeOutState>:
    traceRETURN_vTaskSetTimeOutState();
}
/*-----------------------------------------------------------*/

void vTaskInternalSetTimeOutState( TimeOut_t * const pxTimeOut )
{
100039ea:	1101                	addi	sp,sp,-32
100039ec:	ce06                	sw	ra,28(sp)
100039ee:	cc22                	sw	s0,24(sp)
100039f0:	1000                	addi	s0,sp,32
100039f2:	fea42623          	sw	a0,-20(s0)
    traceENTER_vTaskInternalSetTimeOutState( pxTimeOut );

    /* For internal use only as it does not use a critical section. */
    pxTimeOut->xOverflowCount = xNumOfOverflows;
100039f6:	1001c7b7          	lui	a5,0x1001c
100039fa:	6007a703          	lw	a4,1536(a5) # 1001c600 <xNumOfOverflows>
100039fe:	fec42783          	lw	a5,-20(s0)
10003a02:	c398                	sw	a4,0(a5)
    pxTimeOut->xTimeOnEntering = xTickCount;
10003a04:	1001c7b7          	lui	a5,0x1001c
10003a08:	5ec7a703          	lw	a4,1516(a5) # 1001c5ec <xTickCount>
10003a0c:	fec42783          	lw	a5,-20(s0)
10003a10:	c3d8                	sw	a4,4(a5)

    traceRETURN_vTaskInternalSetTimeOutState();
}
10003a12:	0001                	nop
10003a14:	40f2                	lw	ra,28(sp)
10003a16:	4462                	lw	s0,24(sp)
10003a18:	6105                	addi	sp,sp,32
10003a1a:	8082                	ret

10003a1c <xTaskCheckForTimeOut>:
/*-----------------------------------------------------------*/

BaseType_t xTaskCheckForTimeOut( TimeOut_t * const pxTimeOut,
                                 TickType_t * const pxTicksToWait )
{
10003a1c:	7179                	addi	sp,sp,-48
10003a1e:	d606                	sw	ra,44(sp)
10003a20:	d422                	sw	s0,40(sp)
10003a22:	1800                	addi	s0,sp,48
10003a24:	fca42e23          	sw	a0,-36(s0)
10003a28:	fcb42c23          	sw	a1,-40(s0)
    traceENTER_xTaskCheckForTimeOut( pxTimeOut, pxTicksToWait );

    configASSERT( pxTimeOut );
    configASSERT( pxTicksToWait );

    taskENTER_CRITICAL();
10003a2c:	30047073          	csrci	mstatus,8
10003a30:	1000d7b7          	lui	a5,0x1000d
10003a34:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003a38:	00178713          	addi	a4,a5,1
10003a3c:	1000d7b7          	lui	a5,0x1000d
10003a40:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>

10003a44 <.LBB39>:
    {
        /* Minor optimisation.  The tick count cannot change in this block. */
        const TickType_t xConstTickCount = xTickCount;
10003a44:	1001c7b7          	lui	a5,0x1001c
10003a48:	5ec7a783          	lw	a5,1516(a5) # 1001c5ec <xTickCount>
10003a4c:	fef42423          	sw	a5,-24(s0)
        const TickType_t xElapsedTime = xConstTickCount - pxTimeOut->xTimeOnEntering;
10003a50:	fdc42783          	lw	a5,-36(s0)
10003a54:	43dc                	lw	a5,4(a5)
10003a56:	fe842703          	lw	a4,-24(s0)
10003a5a:	40f707b3          	sub	a5,a4,a5
10003a5e:	fef42223          	sw	a5,-28(s0)

        #if ( INCLUDE_xTaskAbortDelay == 1 )
            if( pxCurrentTCB->ucDelayAborted != ( uint8_t ) pdFALSE )
10003a62:	1001c7b7          	lui	a5,0x1001c
10003a66:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003a6a:	0597c783          	lbu	a5,89(a5)
10003a6e:	cb99                	beqz	a5,10003a84 <.L253>
            {
                /* The delay was aborted, which is not the same as a time out,
                 * but has the same result. */
                pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10003a70:	1001c7b7          	lui	a5,0x1001c
10003a74:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003a78:	04078ca3          	sb	zero,89(a5)
                xReturn = pdTRUE;
10003a7c:	4785                	li	a5,1
10003a7e:	fef42623          	sw	a5,-20(s0)
10003a82:	a8bd                	j	10003b00 <.L254>

10003a84 <.L253>:
            }
            else
        #endif

        #if ( INCLUDE_vTaskSuspend == 1 )
            if( *pxTicksToWait == portMAX_DELAY )
10003a84:	fd842783          	lw	a5,-40(s0)
10003a88:	4398                	lw	a4,0(a5)
10003a8a:	57fd                	li	a5,-1
10003a8c:	00f71563          	bne	a4,a5,10003a96 <.L255>
            {
                /* If INCLUDE_vTaskSuspend is set to 1 and the block time
                 * specified is the maximum block time then the task should block
                 * indefinitely, and therefore never time out. */
                xReturn = pdFALSE;
10003a90:	fe042623          	sw	zero,-20(s0)
10003a94:	a0b5                	j	10003b00 <.L254>

10003a96 <.L255>:
            }
            else
        #endif

        if( ( xNumOfOverflows != pxTimeOut->xOverflowCount ) && ( xConstTickCount >= pxTimeOut->xTimeOnEntering ) )
10003a96:	fdc42783          	lw	a5,-36(s0)
10003a9a:	4398                	lw	a4,0(a5)
10003a9c:	1001c7b7          	lui	a5,0x1001c
10003aa0:	6007a783          	lw	a5,1536(a5) # 1001c600 <xNumOfOverflows>
10003aa4:	02f70163          	beq	a4,a5,10003ac6 <.L256>
10003aa8:	fdc42783          	lw	a5,-36(s0)
10003aac:	43dc                	lw	a5,4(a5)
10003aae:	fe842703          	lw	a4,-24(s0)
10003ab2:	00f76a63          	bltu	a4,a5,10003ac6 <.L256>
            /* The tick count is greater than the time at which
             * vTaskSetTimeout() was called, but has also overflowed since
             * vTaskSetTimeOut() was called.  It must have wrapped all the way
             * around and gone past again. This passed since vTaskSetTimeout()
             * was called. */
            xReturn = pdTRUE;
10003ab6:	4785                	li	a5,1
10003ab8:	fef42623          	sw	a5,-20(s0)
            *pxTicksToWait = ( TickType_t ) 0;
10003abc:	fd842783          	lw	a5,-40(s0)
10003ac0:	0007a023          	sw	zero,0(a5)
10003ac4:	a835                	j	10003b00 <.L254>

10003ac6 <.L256>:
        }
        else if( xElapsedTime < *pxTicksToWait )
10003ac6:	fd842783          	lw	a5,-40(s0)
10003aca:	439c                	lw	a5,0(a5)
10003acc:	fe442703          	lw	a4,-28(s0)
10003ad0:	02f77163          	bgeu	a4,a5,10003af2 <.L257>
        {
            /* Not a genuine timeout. Adjust parameters for time remaining. */
            *pxTicksToWait -= xElapsedTime;
10003ad4:	fd842783          	lw	a5,-40(s0)
10003ad8:	4398                	lw	a4,0(a5)
10003ada:	fe442783          	lw	a5,-28(s0)
10003ade:	8f1d                	sub	a4,a4,a5
10003ae0:	fd842783          	lw	a5,-40(s0)
10003ae4:	c398                	sw	a4,0(a5)
            vTaskInternalSetTimeOutState( pxTimeOut );
10003ae6:	fdc42503          	lw	a0,-36(s0)
10003aea:	3701                	jal	100039ea <vTaskInternalSetTimeOutState>
            xReturn = pdFALSE;
10003aec:	fe042623          	sw	zero,-20(s0)
10003af0:	a801                	j	10003b00 <.L254>

10003af2 <.L257>:
        }
        else
        {
            *pxTicksToWait = ( TickType_t ) 0;
10003af2:	fd842783          	lw	a5,-40(s0)
10003af6:	0007a023          	sw	zero,0(a5)
            xReturn = pdTRUE;
10003afa:	4785                	li	a5,1
10003afc:	fef42623          	sw	a5,-20(s0)

10003b00 <.L254>:
        }
    }
    taskEXIT_CRITICAL();
10003b00:	1000d7b7          	lui	a5,0x1000d
10003b04:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003b08:	fff78713          	addi	a4,a5,-1
10003b0c:	1000d7b7          	lui	a5,0x1000d
10003b10:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10003b14:	1000d7b7          	lui	a5,0x1000d
10003b18:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003b1c:	e399                	bnez	a5,10003b22 <.L258>
10003b1e:	30046073          	csrsi	mstatus,8

10003b22 <.L258>:

    traceRETURN_xTaskCheckForTimeOut( xReturn );

    return xReturn;
10003b22:	fec42783          	lw	a5,-20(s0)
}
10003b26:	853e                	mv	a0,a5
10003b28:	50b2                	lw	ra,44(sp)
10003b2a:	5422                	lw	s0,40(sp)
10003b2c:	6145                	addi	sp,sp,48
10003b2e:	8082                	ret

10003b30 <vTaskMissedYield>:
/*-----------------------------------------------------------*/

void vTaskMissedYield( void )
{
10003b30:	1141                	addi	sp,sp,-16
10003b32:	c606                	sw	ra,12(sp)
10003b34:	c422                	sw	s0,8(sp)
10003b36:	0800                	addi	s0,sp,16
    traceENTER_vTaskMissedYield();

    /* Must be called from within a critical section. */
    xYieldPendings[ portGET_CORE_ID() ] = pdTRUE;
10003b38:	1001c7b7          	lui	a5,0x1001c
10003b3c:	4705                	li	a4,1
10003b3e:	5ee7ae23          	sw	a4,1532(a5) # 1001c5fc <xYieldPendings>

    traceRETURN_vTaskMissedYield();
}
10003b42:	0001                	nop
10003b44:	40b2                	lw	ra,12(sp)
10003b46:	4422                	lw	s0,8(sp)
10003b48:	0141                	addi	sp,sp,16
10003b4a:	8082                	ret

10003b4c <prvIdleTask>:
 * void prvIdleTask( void *pvParameters );
 *
 */

static portTASK_FUNCTION( prvIdleTask, pvParameters )
{
10003b4c:	1101                	addi	sp,sp,-32
10003b4e:	ce06                	sw	ra,28(sp)
10003b50:	cc22                	sw	s0,24(sp)
10003b52:	1000                	addi	s0,sp,32
10003b54:	fea42623          	sw	a0,-20(s0)

10003b58 <.L269>:

    for( ; configCONTROL_INFINITE_LOOP(); )
    {
        /* See if any tasks have deleted themselves - if so then the idle task
         * is responsible for freeing the deleted task's TCB and stack. */
        prvCheckTasksWaitingTermination();
10003b58:	2871                	jal	10003bf4 <prvCheckTasksWaitingTermination>
10003b5a:	bffd                	j	10003b58 <.L269>

10003b5c <prvInitialiseTaskLists>:

#endif /* portUSING_MPU_WRAPPERS */
/*-----------------------------------------------------------*/

static void prvInitialiseTaskLists( void )
{
10003b5c:	1101                	addi	sp,sp,-32
10003b5e:	ce06                	sw	ra,28(sp)
10003b60:	cc22                	sw	s0,24(sp)
10003b62:	1000                	addi	s0,sp,32
    UBaseType_t uxPriority;

    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
10003b64:	fe042623          	sw	zero,-20(s0)
10003b68:	a01d                	j	10003b8e <.L271>

10003b6a <.L272>:
    {
        vListInitialise( &( pxReadyTasksLists[ uxPriority ] ) );
10003b6a:	fec42703          	lw	a4,-20(s0)
10003b6e:	87ba                	mv	a5,a4
10003b70:	078a                	slli	a5,a5,0x2
10003b72:	97ba                	add	a5,a5,a4
10003b74:	078a                	slli	a5,a5,0x2
10003b76:	1001c737          	lui	a4,0x1001c
10003b7a:	4ec70713          	addi	a4,a4,1260 # 1001c4ec <pxReadyTasksLists>
10003b7e:	97ba                	add	a5,a5,a4
10003b80:	853e                	mv	a0,a5
10003b82:	2e21                	jal	10003e9a <vListInitialise>
    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
10003b84:	fec42783          	lw	a5,-20(s0)
10003b88:	0785                	addi	a5,a5,1
10003b8a:	fef42623          	sw	a5,-20(s0)

10003b8e <.L271>:
10003b8e:	fec42703          	lw	a4,-20(s0)
10003b92:	4799                	li	a5,6
10003b94:	fce7fbe3          	bgeu	a5,a4,10003b6a <.L272>
    }

    vListInitialise( &xDelayedTaskList1 );
10003b98:	1001c7b7          	lui	a5,0x1001c
10003b9c:	57878513          	addi	a0,a5,1400 # 1001c578 <xDelayedTaskList1>
10003ba0:	2ced                	jal	10003e9a <vListInitialise>
    vListInitialise( &xDelayedTaskList2 );
10003ba2:	1001c7b7          	lui	a5,0x1001c
10003ba6:	58c78513          	addi	a0,a5,1420 # 1001c58c <xDelayedTaskList2>
10003baa:	2cc5                	jal	10003e9a <vListInitialise>
    vListInitialise( &xPendingReadyList );
10003bac:	1001c7b7          	lui	a5,0x1001c
10003bb0:	5a878513          	addi	a0,a5,1448 # 1001c5a8 <xPendingReadyList>
10003bb4:	24dd                	jal	10003e9a <vListInitialise>

    #if ( INCLUDE_vTaskDelete == 1 )
    {
        vListInitialise( &xTasksWaitingTermination );
10003bb6:	1001c7b7          	lui	a5,0x1001c
10003bba:	5bc78513          	addi	a0,a5,1468 # 1001c5bc <xTasksWaitingTermination>
10003bbe:	2cf1                	jal	10003e9a <vListInitialise>
    }
    #endif /* INCLUDE_vTaskDelete */

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        vListInitialise( &xSuspendedTaskList );
10003bc0:	1001c7b7          	lui	a5,0x1001c
10003bc4:	5d478513          	addi	a0,a5,1492 # 1001c5d4 <xSuspendedTaskList>
10003bc8:	2cc9                	jal	10003e9a <vListInitialise>
    }
    #endif /* INCLUDE_vTaskSuspend */

    /* Start with pxDelayedTaskList using list1 and the pxOverflowDelayedTaskList
     * using list2. */
    pxDelayedTaskList = &xDelayedTaskList1;
10003bca:	1001c7b7          	lui	a5,0x1001c
10003bce:	1001c737          	lui	a4,0x1001c
10003bd2:	57870713          	addi	a4,a4,1400 # 1001c578 <xDelayedTaskList1>
10003bd6:	5ae7a023          	sw	a4,1440(a5) # 1001c5a0 <pxDelayedTaskList>
    pxOverflowDelayedTaskList = &xDelayedTaskList2;
10003bda:	1001c7b7          	lui	a5,0x1001c
10003bde:	1001c737          	lui	a4,0x1001c
10003be2:	58c70713          	addi	a4,a4,1420 # 1001c58c <xDelayedTaskList2>
10003be6:	5ae7a223          	sw	a4,1444(a5) # 1001c5a4 <pxOverflowDelayedTaskList>
}
10003bea:	0001                	nop
10003bec:	40f2                	lw	ra,28(sp)
10003bee:	4462                	lw	s0,24(sp)
10003bf0:	6105                	addi	sp,sp,32
10003bf2:	8082                	ret

10003bf4 <prvCheckTasksWaitingTermination>:
/*-----------------------------------------------------------*/

static void prvCheckTasksWaitingTermination( void )
{
10003bf4:	1101                	addi	sp,sp,-32
10003bf6:	ce06                	sw	ra,28(sp)
10003bf8:	cc22                	sw	s0,24(sp)
10003bfa:	1000                	addi	s0,sp,32

10003bfc <.LBB40>:
    {
        TCB_t * pxTCB;

        /* uxDeletedTasksWaitingCleanUp is used to prevent taskENTER_CRITICAL()
         * being called too often in the idle task. */
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003bfc:	a051                	j	10003c80 <.L274>

10003bfe <.L276>:
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                taskENTER_CRITICAL();
10003bfe:	30047073          	csrci	mstatus,8
10003c02:	1000d7b7          	lui	a5,0x1000d
10003c06:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003c0a:	00178713          	addi	a4,a5,1
10003c0e:	1000d7b7          	lui	a5,0x1000d
10003c12:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
                {
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xTasksWaitingTermination ) );
10003c16:	1001c7b7          	lui	a5,0x1001c
10003c1a:	5bc78793          	addi	a5,a5,1468 # 1001c5bc <xTasksWaitingTermination>
10003c1e:	47dc                	lw	a5,12(a5)
10003c20:	47dc                	lw	a5,12(a5)
10003c22:	fef42623          	sw	a5,-20(s0)
                        ( void ) uxListRemove( &( pxTCB->xStateListItem ) );
10003c26:	fec42783          	lw	a5,-20(s0)
10003c2a:	0791                	addi	a5,a5,4
10003c2c:	853e                	mv	a0,a5
10003c2e:	26ed                	jal	10004018 <uxListRemove>
                        --uxCurrentNumberOfTasks;
10003c30:	1001c7b7          	lui	a5,0x1001c
10003c34:	5e87a783          	lw	a5,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
10003c38:	fff78713          	addi	a4,a5,-1
10003c3c:	1001c7b7          	lui	a5,0x1001c
10003c40:	5ee7a423          	sw	a4,1512(a5) # 1001c5e8 <uxCurrentNumberOfTasks>
                        --uxDeletedTasksWaitingCleanUp;
10003c44:	1001c7b7          	lui	a5,0x1001c
10003c48:	5d07a783          	lw	a5,1488(a5) # 1001c5d0 <uxDeletedTasksWaitingCleanUp>
10003c4c:	fff78713          	addi	a4,a5,-1
10003c50:	1001c7b7          	lui	a5,0x1001c
10003c54:	5ce7a823          	sw	a4,1488(a5) # 1001c5d0 <uxDeletedTasksWaitingCleanUp>
                    }
                }
                taskEXIT_CRITICAL();
10003c58:	1000d7b7          	lui	a5,0x1000d
10003c5c:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003c60:	fff78713          	addi	a4,a5,-1
10003c64:	1000d7b7          	lui	a5,0x1000d
10003c68:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10003c6c:	1000d7b7          	lui	a5,0x1000d
10003c70:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10003c74:	e399                	bnez	a5,10003c7a <.L275>
10003c76:	30046073          	csrsi	mstatus,8

10003c7a <.L275>:

                prvDeleteTCB( pxTCB );
10003c7a:	fec42503          	lw	a0,-20(s0)
10003c7e:	2821                	jal	10003c96 <prvDeleteTCB>

10003c80 <.L274>:
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003c80:	1001c7b7          	lui	a5,0x1001c
10003c84:	5d07a783          	lw	a5,1488(a5) # 1001c5d0 <uxDeletedTasksWaitingCleanUp>
10003c88:	fbbd                	bnez	a5,10003bfe <.L276>

10003c8a <.LBE40>:
            }
            #endif /* #if( configNUMBER_OF_CORES == 1 ) */
        }
    }
    #endif /* INCLUDE_vTaskDelete */
}
10003c8a:	0001                	nop
10003c8c:	0001                	nop
10003c8e:	40f2                	lw	ra,28(sp)
10003c90:	4462                	lw	s0,24(sp)
10003c92:	6105                	addi	sp,sp,32
10003c94:	8082                	ret

10003c96 <prvDeleteTCB>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    static void prvDeleteTCB( TCB_t * pxTCB )
    {
10003c96:	1101                	addi	sp,sp,-32
10003c98:	ce06                	sw	ra,28(sp)
10003c9a:	cc22                	sw	s0,24(sp)
10003c9c:	1000                	addi	s0,sp,32
10003c9e:	fea42623          	sw	a0,-20(s0)

        #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) && ( portUSING_MPU_WRAPPERS == 0 ) )
        {
            /* The task can only have been allocated dynamically - free both
             * the stack and TCB. */
            vPortFreeStack( pxTCB->pxStack );
10003ca2:	fec42783          	lw	a5,-20(s0)
10003ca6:	5b9c                	lw	a5,48(a5)
10003ca8:	853e                	mv	a0,a5
10003caa:	96ffe0ef          	jal	10002618 <vPortFree>
            vPortFree( pxTCB );
10003cae:	fec42503          	lw	a0,-20(s0)
10003cb2:	967fe0ef          	jal	10002618 <vPortFree>
                configASSERT( pxTCB->ucStaticallyAllocated == tskSTATICALLY_ALLOCATED_STACK_AND_TCB );
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
    }
10003cb6:	0001                	nop
10003cb8:	40f2                	lw	ra,28(sp)
10003cba:	4462                	lw	s0,24(sp)
10003cbc:	6105                	addi	sp,sp,32
10003cbe:	8082                	ret

10003cc0 <prvResetNextTaskUnblockTime>:

#endif /* INCLUDE_vTaskDelete */
/*-----------------------------------------------------------*/

static void prvResetNextTaskUnblockTime( void )
{
10003cc0:	1141                	addi	sp,sp,-16
10003cc2:	c606                	sw	ra,12(sp)
10003cc4:	c422                	sw	s0,8(sp)
10003cc6:	0800                	addi	s0,sp,16
    if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10003cc8:	1001c7b7          	lui	a5,0x1001c
10003ccc:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003cd0:	439c                	lw	a5,0(a5)
10003cd2:	e799                	bnez	a5,10003ce0 <.L304>
    {
        /* The new current delayed list is empty.  Set xNextTaskUnblockTime to
         * the maximum possible value so it is  extremely unlikely that the
         * if( xTickCount >= xNextTaskUnblockTime ) test will pass until
         * there is an item in the delayed list. */
        xNextTaskUnblockTime = portMAX_DELAY;
10003cd4:	1001c7b7          	lui	a5,0x1001c
10003cd8:	577d                	li	a4,-1
10003cda:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>
         * the item at the head of the delayed list.  This is the time at
         * which the task at the head of the delayed list should be removed
         * from the Blocked state. */
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
    }
}
10003cde:	a819                	j	10003cf4 <.L306>

10003ce0 <.L304>:
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
10003ce0:	1001c7b7          	lui	a5,0x1001c
10003ce4:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003ce8:	47dc                	lw	a5,12(a5)
10003cea:	4398                	lw	a4,0(a5)
10003cec:	1001c7b7          	lui	a5,0x1001c
10003cf0:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>

10003cf4 <.L306>:
}
10003cf4:	0001                	nop
10003cf6:	40b2                	lw	ra,12(sp)
10003cf8:	4422                	lw	s0,8(sp)
10003cfa:	0141                	addi	sp,sp,16
10003cfc:	8082                	ret

10003cfe <xTaskGetCurrentTaskHandle>:

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_RECURSIVE_MUTEXES == 1 ) ) || ( configNUMBER_OF_CORES > 1 )

    #if ( configNUMBER_OF_CORES == 1 )
        TaskHandle_t xTaskGetCurrentTaskHandle( void )
        {
10003cfe:	1101                	addi	sp,sp,-32
10003d00:	ce06                	sw	ra,28(sp)
10003d02:	cc22                	sw	s0,24(sp)
10003d04:	1000                	addi	s0,sp,32
            traceENTER_xTaskGetCurrentTaskHandle();

            /* A critical section is not required as this is not called from
             * an interrupt and the current TCB will always be the same for any
             * individual execution thread. */
            xReturn = pxCurrentTCB;
10003d06:	1001c7b7          	lui	a5,0x1001c
10003d0a:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003d0e:	fef42623          	sw	a5,-20(s0)

            traceRETURN_xTaskGetCurrentTaskHandle( xReturn );

            return xReturn;
10003d12:	fec42783          	lw	a5,-20(s0)
        }
10003d16:	853e                	mv	a0,a5
10003d18:	40f2                	lw	ra,28(sp)
10003d1a:	4462                	lw	s0,24(sp)
10003d1c:	6105                	addi	sp,sp,32
10003d1e:	8082                	ret

10003d20 <prvAddCurrentTaskToDelayedList>:
#endif /* if ( ( configGENERATE_RUN_TIME_STATS == 1 ) && ( INCLUDE_xTaskGetIdleTaskHandle == 1 ) ) */
/*-----------------------------------------------------------*/

static void prvAddCurrentTaskToDelayedList( TickType_t xTicksToWait,
                                            const BaseType_t xCanBlockIndefinitely )
{
10003d20:	7139                	addi	sp,sp,-64
10003d22:	de06                	sw	ra,60(sp)
10003d24:	dc22                	sw	s0,56(sp)
10003d26:	0080                	addi	s0,sp,64
10003d28:	fca42623          	sw	a0,-52(s0)
10003d2c:	fcb42423          	sw	a1,-56(s0)
    TickType_t xTimeToWake;
    const TickType_t xConstTickCount = xTickCount;
10003d30:	1001c7b7          	lui	a5,0x1001c
10003d34:	5ec7a783          	lw	a5,1516(a5) # 1001c5ec <xTickCount>
10003d38:	fef42623          	sw	a5,-20(s0)
    List_t * const pxDelayedList = pxDelayedTaskList;
10003d3c:	1001c7b7          	lui	a5,0x1001c
10003d40:	5a07a783          	lw	a5,1440(a5) # 1001c5a0 <pxDelayedTaskList>
10003d44:	fef42423          	sw	a5,-24(s0)
    List_t * const pxOverflowDelayedList = pxOverflowDelayedTaskList;
10003d48:	1001c7b7          	lui	a5,0x1001c
10003d4c:	5a47a783          	lw	a5,1444(a5) # 1001c5a4 <pxOverflowDelayedTaskList>
10003d50:	fef42223          	sw	a5,-28(s0)
    #if ( INCLUDE_xTaskAbortDelay == 1 )
    {
        /* About to enter a delayed list, so ensure the ucDelayAborted flag is
         * reset to pdFALSE so it can be detected as having been set to pdTRUE
         * when the task leaves the Blocked state. */
        pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10003d54:	1001c7b7          	lui	a5,0x1001c
10003d58:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003d5c:	04078ca3          	sb	zero,89(a5)
    }
    #endif

    /* Remove the task from the ready list before adding it to the blocked list
     * as the same list item is used for both lists. */
    if( uxListRemove( &( pxCurrentTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10003d60:	1001c7b7          	lui	a5,0x1001c
10003d64:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003d68:	0791                	addi	a5,a5,4
10003d6a:	853e                	mv	a0,a5
10003d6c:	2475                	jal	10004018 <uxListRemove>
10003d6e:	87aa                	mv	a5,a0
10003d70:	e785                	bnez	a5,10003d98 <.L418>
    {
        /* The current task must be in a ready list, so there is no need to
         * check, and the port reset macro can be called directly. */
        portRESET_READY_PRIORITY( pxCurrentTCB->uxPriority, uxTopReadyPriority );
10003d72:	1001c7b7          	lui	a5,0x1001c
10003d76:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003d7a:	57dc                	lw	a5,44(a5)
10003d7c:	4705                	li	a4,1
10003d7e:	00f717b3          	sll	a5,a4,a5
10003d82:	fff7c713          	not	a4,a5
10003d86:	1001c7b7          	lui	a5,0x1001c
10003d8a:	5f07a783          	lw	a5,1520(a5) # 1001c5f0 <uxTopReadyPriority>
10003d8e:	8f7d                	and	a4,a4,a5
10003d90:	1001c7b7          	lui	a5,0x1001c
10003d94:	5ee7a823          	sw	a4,1520(a5) # 1001c5f0 <uxTopReadyPriority>

10003d98 <.L418>:
        mtCOVERAGE_TEST_MARKER();
    }

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        if( ( xTicksToWait == portMAX_DELAY ) && ( xCanBlockIndefinitely != pdFALSE ) )
10003d98:	fcc42703          	lw	a4,-52(s0)
10003d9c:	57fd                	li	a5,-1
10003d9e:	08f71463          	bne	a4,a5,10003e26 <.L419>
10003da2:	fc842783          	lw	a5,-56(s0)
10003da6:	c3c1                	beqz	a5,10003e26 <.L419>

10003da8 <.LBB53>:
        {
            /* Add the task to the suspended task list instead of a delayed task
             * list to ensure it is not woken by a timing event.  It will block
             * indefinitely. */
            listINSERT_END( &xSuspendedTaskList, &( pxCurrentTCB->xStateListItem ) );
10003da8:	1001c7b7          	lui	a5,0x1001c
10003dac:	5d478793          	addi	a5,a5,1492 # 1001c5d4 <xSuspendedTaskList>
10003db0:	43dc                	lw	a5,4(a5)
10003db2:	fef42023          	sw	a5,-32(s0)
10003db6:	1001c7b7          	lui	a5,0x1001c
10003dba:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003dbe:	fe042703          	lw	a4,-32(s0)
10003dc2:	c798                	sw	a4,8(a5)
10003dc4:	1001c7b7          	lui	a5,0x1001c
10003dc8:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003dcc:	fe042703          	lw	a4,-32(s0)
10003dd0:	4718                	lw	a4,8(a4)
10003dd2:	c7d8                	sw	a4,12(a5)
10003dd4:	1001c7b7          	lui	a5,0x1001c
10003dd8:	4e87a703          	lw	a4,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003ddc:	fe042783          	lw	a5,-32(s0)
10003de0:	479c                	lw	a5,8(a5)
10003de2:	0711                	addi	a4,a4,4
10003de4:	c3d8                	sw	a4,4(a5)
10003de6:	1001c7b7          	lui	a5,0x1001c
10003dea:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003dee:	00478713          	addi	a4,a5,4
10003df2:	fe042783          	lw	a5,-32(s0)
10003df6:	c798                	sw	a4,8(a5)
10003df8:	1001c7b7          	lui	a5,0x1001c
10003dfc:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003e00:	1001c737          	lui	a4,0x1001c
10003e04:	5d470713          	addi	a4,a4,1492 # 1001c5d4 <xSuspendedTaskList>
10003e08:	cbd8                	sw	a4,20(a5)
10003e0a:	1001c7b7          	lui	a5,0x1001c
10003e0e:	5d478793          	addi	a5,a5,1492 # 1001c5d4 <xSuspendedTaskList>
10003e12:	439c                	lw	a5,0(a5)
10003e14:	00178713          	addi	a4,a5,1
10003e18:	1001c7b7          	lui	a5,0x1001c
10003e1c:	5d478793          	addi	a5,a5,1492 # 1001c5d4 <xSuspendedTaskList>
10003e20:	c398                	sw	a4,0(a5)

10003e22 <.LBE53>:
10003e22:	0001                	nop

        /* Avoid compiler warning when INCLUDE_vTaskSuspend is not 1. */
        ( void ) xCanBlockIndefinitely;
    }
    #endif /* INCLUDE_vTaskSuspend */
}
10003e24:	a0b5                	j	10003e90 <.L422>

10003e26 <.L419>:
            xTimeToWake = xConstTickCount + xTicksToWait;
10003e26:	fec42703          	lw	a4,-20(s0)
10003e2a:	fcc42783          	lw	a5,-52(s0)
10003e2e:	97ba                	add	a5,a5,a4
10003e30:	fcf42e23          	sw	a5,-36(s0)
            listSET_LIST_ITEM_VALUE( &( pxCurrentTCB->xStateListItem ), xTimeToWake );
10003e34:	1001c7b7          	lui	a5,0x1001c
10003e38:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003e3c:	fdc42703          	lw	a4,-36(s0)
10003e40:	c3d8                	sw	a4,4(a5)
            if( xTimeToWake < xConstTickCount )
10003e42:	fdc42703          	lw	a4,-36(s0)
10003e46:	fec42783          	lw	a5,-20(s0)
10003e4a:	00f77c63          	bgeu	a4,a5,10003e62 <.L421>
                vListInsert( pxOverflowDelayedList, &( pxCurrentTCB->xStateListItem ) );
10003e4e:	1001c7b7          	lui	a5,0x1001c
10003e52:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003e56:	0791                	addi	a5,a5,4
10003e58:	85be                	mv	a1,a5
10003e5a:	fe442503          	lw	a0,-28(s0)
10003e5e:	2a11                	jal	10003f72 <vListInsert>
}
10003e60:	a805                	j	10003e90 <.L422>

10003e62 <.L421>:
                vListInsert( pxDelayedList, &( pxCurrentTCB->xStateListItem ) );
10003e62:	1001c7b7          	lui	a5,0x1001c
10003e66:	4e87a783          	lw	a5,1256(a5) # 1001c4e8 <pxCurrentTCB>
10003e6a:	0791                	addi	a5,a5,4
10003e6c:	85be                	mv	a1,a5
10003e6e:	fe842503          	lw	a0,-24(s0)
10003e72:	2201                	jal	10003f72 <vListInsert>
                if( xTimeToWake < xNextTaskUnblockTime )
10003e74:	1001c7b7          	lui	a5,0x1001c
10003e78:	6087a783          	lw	a5,1544(a5) # 1001c608 <xNextTaskUnblockTime>
10003e7c:	fdc42703          	lw	a4,-36(s0)
10003e80:	00f77863          	bgeu	a4,a5,10003e90 <.L422>
                    xNextTaskUnblockTime = xTimeToWake;
10003e84:	1001c7b7          	lui	a5,0x1001c
10003e88:	fdc42703          	lw	a4,-36(s0)
10003e8c:	60e7a423          	sw	a4,1544(a5) # 1001c608 <xNextTaskUnblockTime>

10003e90 <.L422>:
}
10003e90:	0001                	nop
10003e92:	50f2                	lw	ra,60(sp)
10003e94:	5462                	lw	s0,56(sp)
10003e96:	6121                	addi	sp,sp,64
10003e98:	8082                	ret

10003e9a <vListInitialise>:
/*-----------------------------------------------------------
* PUBLIC LIST API documented in list.h
*----------------------------------------------------------*/

void vListInitialise( List_t * const pxList )
{
10003e9a:	1101                	addi	sp,sp,-32
10003e9c:	ce06                	sw	ra,28(sp)
10003e9e:	cc22                	sw	s0,24(sp)
10003ea0:	1000                	addi	s0,sp,32
10003ea2:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialise( pxList );

    /* The list structure contains a list item which is used to mark the
     * end of the list.  To initialise the list the list end is inserted
     * as the only list entry. */
    pxList->pxIndex = ( ListItem_t * ) &( pxList->xListEnd );
10003ea6:	fec42783          	lw	a5,-20(s0)
10003eaa:	00878713          	addi	a4,a5,8
10003eae:	fec42783          	lw	a5,-20(s0)
10003eb2:	c3d8                	sw	a4,4(a5)

    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );

    /* The list end value is the highest possible value in the list to
     * ensure it remains at the end of the list. */
    pxList->xListEnd.xItemValue = portMAX_DELAY;
10003eb4:	fec42783          	lw	a5,-20(s0)
10003eb8:	577d                	li	a4,-1
10003eba:	c798                	sw	a4,8(a5)

    /* The list end next and previous pointers point to itself so we know
     * when the list is empty. */
    pxList->xListEnd.pxNext = ( ListItem_t * ) &( pxList->xListEnd );
10003ebc:	fec42783          	lw	a5,-20(s0)
10003ec0:	00878713          	addi	a4,a5,8
10003ec4:	fec42783          	lw	a5,-20(s0)
10003ec8:	c7d8                	sw	a4,12(a5)
    pxList->xListEnd.pxPrevious = ( ListItem_t * ) &( pxList->xListEnd );
10003eca:	fec42783          	lw	a5,-20(s0)
10003ece:	00878713          	addi	a4,a5,8
10003ed2:	fec42783          	lw	a5,-20(s0)
10003ed6:	cb98                	sw	a4,16(a5)
        pxList->xListEnd.pxContainer = NULL;
        listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );
    }
    #endif

    pxList->uxNumberOfItems = ( UBaseType_t ) 0U;
10003ed8:	fec42783          	lw	a5,-20(s0)
10003edc:	0007a023          	sw	zero,0(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_LIST_INTEGRITY_CHECK_1_VALUE( pxList );
    listSET_LIST_INTEGRITY_CHECK_2_VALUE( pxList );

    traceRETURN_vListInitialise();
}
10003ee0:	0001                	nop
10003ee2:	40f2                	lw	ra,28(sp)
10003ee4:	4462                	lw	s0,24(sp)
10003ee6:	6105                	addi	sp,sp,32
10003ee8:	8082                	ret

10003eea <vListInitialiseItem>:
/*-----------------------------------------------------------*/

void vListInitialiseItem( ListItem_t * const pxItem )
{
10003eea:	1101                	addi	sp,sp,-32
10003eec:	ce06                	sw	ra,28(sp)
10003eee:	cc22                	sw	s0,24(sp)
10003ef0:	1000                	addi	s0,sp,32
10003ef2:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialiseItem( pxItem );

    /* Make sure the list item is not recorded as being on a list. */
    pxItem->pxContainer = NULL;
10003ef6:	fec42783          	lw	a5,-20(s0)
10003efa:	0007a823          	sw	zero,16(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );
    listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );

    traceRETURN_vListInitialiseItem();
}
10003efe:	0001                	nop
10003f00:	40f2                	lw	ra,28(sp)
10003f02:	4462                	lw	s0,24(sp)
10003f04:	6105                	addi	sp,sp,32
10003f06:	8082                	ret

10003f08 <vListInsertEnd>:
/*-----------------------------------------------------------*/

void vListInsertEnd( List_t * const pxList,
                     ListItem_t * const pxNewListItem )
{
10003f08:	7179                	addi	sp,sp,-48
10003f0a:	d606                	sw	ra,44(sp)
10003f0c:	d422                	sw	s0,40(sp)
10003f0e:	1800                	addi	s0,sp,48
10003f10:	fca42e23          	sw	a0,-36(s0)
10003f14:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * const pxIndex = pxList->pxIndex;
10003f18:	fdc42783          	lw	a5,-36(s0)
10003f1c:	43dc                	lw	a5,4(a5)
10003f1e:	fef42623          	sw	a5,-20(s0)
    listTEST_LIST_ITEM_INTEGRITY( pxNewListItem );

    /* Insert a new list item into pxList, but rather than sort the list,
     * makes the new list item the last item to be removed by a call to
     * listGET_OWNER_OF_NEXT_ENTRY(). */
    pxNewListItem->pxNext = pxIndex;
10003f22:	fd842783          	lw	a5,-40(s0)
10003f26:	fec42703          	lw	a4,-20(s0)
10003f2a:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxPrevious = pxIndex->pxPrevious;
10003f2c:	fec42783          	lw	a5,-20(s0)
10003f30:	4798                	lw	a4,8(a5)
10003f32:	fd842783          	lw	a5,-40(s0)
10003f36:	c798                	sw	a4,8(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    pxIndex->pxPrevious->pxNext = pxNewListItem;
10003f38:	fec42783          	lw	a5,-20(s0)
10003f3c:	479c                	lw	a5,8(a5)
10003f3e:	fd842703          	lw	a4,-40(s0)
10003f42:	c3d8                	sw	a4,4(a5)
    pxIndex->pxPrevious = pxNewListItem;
10003f44:	fec42783          	lw	a5,-20(s0)
10003f48:	fd842703          	lw	a4,-40(s0)
10003f4c:	c798                	sw	a4,8(a5)

    /* Remember which list the item is in. */
    pxNewListItem->pxContainer = pxList;
10003f4e:	fd842783          	lw	a5,-40(s0)
10003f52:	fdc42703          	lw	a4,-36(s0)
10003f56:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003f58:	fdc42783          	lw	a5,-36(s0)
10003f5c:	439c                	lw	a5,0(a5)
10003f5e:	00178713          	addi	a4,a5,1
10003f62:	fdc42783          	lw	a5,-36(s0)
10003f66:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsertEnd();
}
10003f68:	0001                	nop
10003f6a:	50b2                	lw	ra,44(sp)
10003f6c:	5422                	lw	s0,40(sp)
10003f6e:	6145                	addi	sp,sp,48
10003f70:	8082                	ret

10003f72 <vListInsert>:
/*-----------------------------------------------------------*/

void vListInsert( List_t * const pxList,
                  ListItem_t * const pxNewListItem )
{
10003f72:	7179                	addi	sp,sp,-48
10003f74:	d606                	sw	ra,44(sp)
10003f76:	d422                	sw	s0,40(sp)
10003f78:	1800                	addi	s0,sp,48
10003f7a:	fca42e23          	sw	a0,-36(s0)
10003f7e:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * pxIterator;
    const TickType_t xValueOfInsertion = pxNewListItem->xItemValue;
10003f82:	fd842783          	lw	a5,-40(s0)
10003f86:	439c                	lw	a5,0(a5)
10003f88:	fef42423          	sw	a5,-24(s0)
     * new list item should be placed after it.  This ensures that TCBs which are
     * stored in ready lists (all of which have the same xItemValue value) get a
     * share of the CPU.  However, if the xItemValue is the same as the back marker
     * the iteration loop below will not end.  Therefore the value is checked
     * first, and the algorithm slightly modified if necessary. */
    if( xValueOfInsertion == portMAX_DELAY )
10003f8c:	fe842703          	lw	a4,-24(s0)
10003f90:	57fd                	li	a5,-1
10003f92:	00f71863          	bne	a4,a5,10003fa2 <.L5>
    {
        pxIterator = pxList->xListEnd.pxPrevious;
10003f96:	fdc42783          	lw	a5,-36(s0)
10003f9a:	4b9c                	lw	a5,16(a5)
10003f9c:	fef42623          	sw	a5,-20(s0)
10003fa0:	a025                	j	10003fc8 <.L6>

10003fa2 <.L5>:
        *   5) If the FreeRTOS port supports interrupt nesting then ensure that
        *      the priority of the tick interrupt is at or below
        *      configMAX_SYSCALL_INTERRUPT_PRIORITY.
        **********************************************************************/

        for( pxIterator = ( ListItem_t * ) &( pxList->xListEnd ); pxIterator->pxNext->xItemValue <= xValueOfInsertion; pxIterator = pxIterator->pxNext )
10003fa2:	fdc42783          	lw	a5,-36(s0)
10003fa6:	07a1                	addi	a5,a5,8
10003fa8:	fef42623          	sw	a5,-20(s0)
10003fac:	a031                	j	10003fb8 <.L7>

10003fae <.L8>:
10003fae:	fec42783          	lw	a5,-20(s0)
10003fb2:	43dc                	lw	a5,4(a5)
10003fb4:	fef42623          	sw	a5,-20(s0)

10003fb8 <.L7>:
10003fb8:	fec42783          	lw	a5,-20(s0)
10003fbc:	43dc                	lw	a5,4(a5)
10003fbe:	439c                	lw	a5,0(a5)
10003fc0:	fe842703          	lw	a4,-24(s0)
10003fc4:	fef775e3          	bgeu	a4,a5,10003fae <.L8>

10003fc8 <.L6>:
             * IF YOU FIND YOUR CODE STUCK HERE, SEE THE NOTE JUST ABOVE.
             */
        }
    }

    pxNewListItem->pxNext = pxIterator->pxNext;
10003fc8:	fec42783          	lw	a5,-20(s0)
10003fcc:	43d8                	lw	a4,4(a5)
10003fce:	fd842783          	lw	a5,-40(s0)
10003fd2:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxNext->pxPrevious = pxNewListItem;
10003fd4:	fd842783          	lw	a5,-40(s0)
10003fd8:	43dc                	lw	a5,4(a5)
10003fda:	fd842703          	lw	a4,-40(s0)
10003fde:	c798                	sw	a4,8(a5)
    pxNewListItem->pxPrevious = pxIterator;
10003fe0:	fd842783          	lw	a5,-40(s0)
10003fe4:	fec42703          	lw	a4,-20(s0)
10003fe8:	c798                	sw	a4,8(a5)
    pxIterator->pxNext = pxNewListItem;
10003fea:	fec42783          	lw	a5,-20(s0)
10003fee:	fd842703          	lw	a4,-40(s0)
10003ff2:	c3d8                	sw	a4,4(a5)

    /* Remember which list the item is in.  This allows fast removal of the
     * item later. */
    pxNewListItem->pxContainer = pxList;
10003ff4:	fd842783          	lw	a5,-40(s0)
10003ff8:	fdc42703          	lw	a4,-36(s0)
10003ffc:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003ffe:	fdc42783          	lw	a5,-36(s0)
10004002:	439c                	lw	a5,0(a5)
10004004:	00178713          	addi	a4,a5,1
10004008:	fdc42783          	lw	a5,-36(s0)
1000400c:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsert();
}
1000400e:	0001                	nop
10004010:	50b2                	lw	ra,44(sp)
10004012:	5422                	lw	s0,40(sp)
10004014:	6145                	addi	sp,sp,48
10004016:	8082                	ret

10004018 <uxListRemove>:
/*-----------------------------------------------------------*/


UBaseType_t uxListRemove( ListItem_t * const pxItemToRemove )
{
10004018:	7179                	addi	sp,sp,-48
1000401a:	d606                	sw	ra,44(sp)
1000401c:	d422                	sw	s0,40(sp)
1000401e:	1800                	addi	s0,sp,48
10004020:	fca42e23          	sw	a0,-36(s0)
    /* The list item knows which list it is in.  Obtain the list from the list
     * item. */
    List_t * const pxList = pxItemToRemove->pxContainer;
10004024:	fdc42783          	lw	a5,-36(s0)
10004028:	4b9c                	lw	a5,16(a5)
1000402a:	fef42623          	sw	a5,-20(s0)

    traceENTER_uxListRemove( pxItemToRemove );

    pxItemToRemove->pxNext->pxPrevious = pxItemToRemove->pxPrevious;
1000402e:	fdc42783          	lw	a5,-36(s0)
10004032:	43dc                	lw	a5,4(a5)
10004034:	fdc42703          	lw	a4,-36(s0)
10004038:	4718                	lw	a4,8(a4)
1000403a:	c798                	sw	a4,8(a5)
    pxItemToRemove->pxPrevious->pxNext = pxItemToRemove->pxNext;
1000403c:	fdc42783          	lw	a5,-36(s0)
10004040:	479c                	lw	a5,8(a5)
10004042:	fdc42703          	lw	a4,-36(s0)
10004046:	4358                	lw	a4,4(a4)
10004048:	c3d8                	sw	a4,4(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    /* Make sure the index is left pointing to a valid item. */
    if( pxList->pxIndex == pxItemToRemove )
1000404a:	fec42783          	lw	a5,-20(s0)
1000404e:	43dc                	lw	a5,4(a5)
10004050:	fdc42703          	lw	a4,-36(s0)
10004054:	00f71863          	bne	a4,a5,10004064 <.L10>
    {
        pxList->pxIndex = pxItemToRemove->pxPrevious;
10004058:	fdc42783          	lw	a5,-36(s0)
1000405c:	4798                	lw	a4,8(a5)
1000405e:	fec42783          	lw	a5,-20(s0)
10004062:	c3d8                	sw	a4,4(a5)

10004064 <.L10>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxItemToRemove->pxContainer = NULL;
10004064:	fdc42783          	lw	a5,-36(s0)
10004068:	0007a823          	sw	zero,16(a5)
    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems - 1U );
1000406c:	fec42783          	lw	a5,-20(s0)
10004070:	439c                	lw	a5,0(a5)
10004072:	fff78713          	addi	a4,a5,-1
10004076:	fec42783          	lw	a5,-20(s0)
1000407a:	c398                	sw	a4,0(a5)

    traceRETURN_uxListRemove( pxList->uxNumberOfItems );

    return pxList->uxNumberOfItems;
1000407c:	fec42783          	lw	a5,-20(s0)
10004080:	439c                	lw	a5,0(a5)
}
10004082:	853e                	mv	a0,a5
10004084:	50b2                	lw	ra,44(sp)
10004086:	5422                	lw	s0,40(sp)
10004088:	6145                	addi	sp,sp,48
1000408a:	8082                	ret

1000408c <xTimerCreateTimerTask>:
                                       TimerCallbackFunction_t pxCallbackFunction,
                                       Timer_t * pxNewTimer ) PRIVILEGED_FUNCTION;
/*-----------------------------------------------------------*/

    BaseType_t xTimerCreateTimerTask( void )
    {
1000408c:	1101                	addi	sp,sp,-32
1000408e:	ce06                	sw	ra,28(sp)
10004090:	cc22                	sw	s0,24(sp)
10004092:	1000                	addi	s0,sp,32
        BaseType_t xReturn = pdFAIL;
10004094:	fe042623          	sw	zero,-20(s0)

        /* This function is called when the scheduler is started if
         * configUSE_TIMERS is set to 1.  Check that the infrastructure used by the
         * timer service task has been created/initialised.  If timers have already
         * been created then the initialisation will already have been performed. */
        prvCheckForValidListAndQueue();
10004098:	2ba9                	jal	100045f2 <prvCheckForValidListAndQueue>

        if( xTimerQueue != NULL )
1000409a:	1001c7b7          	lui	a5,0x1001c
1000409e:	6447a783          	lw	a5,1604(a5) # 1001c644 <xTimerQueue>
100040a2:	c78d                	beqz	a5,100040cc <.L2>
                        xReturn = pdPASS;
                    }
                }
                #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
                {
                    xReturn = xTaskCreate( &prvTimerTask,
100040a4:	1001c7b7          	lui	a5,0x1001c
100040a8:	64878793          	addi	a5,a5,1608 # 1001c648 <xTimerTaskHandle>
100040ac:	4719                	li	a4,6
100040ae:	4681                	li	a3,0
100040b0:	06e00613          	li	a2,110
100040b4:	1000a5b7          	lui	a1,0x1000a
100040b8:	23458593          	addi	a1,a1,564 # 1000a234 <.LC0>
100040bc:	10004537          	lui	a0,0x10004
100040c0:	1aa50513          	addi	a0,a0,426 # 100041aa <prvTimerTask>
100040c4:	8c7fe0ef          	jal	1000298a <xTaskCreate>
100040c8:	fea42623          	sw	a0,-20(s0)

100040cc <.L2>:

        configASSERT( xReturn );

        traceRETURN_xTimerCreateTimerTask( xReturn );

        return xReturn;
100040cc:	fec42783          	lw	a5,-20(s0)
    }
100040d0:	853e                	mv	a0,a5
100040d2:	40f2                	lw	ra,28(sp)
100040d4:	4462                	lw	s0,24(sp)
100040d6:	6105                	addi	sp,sp,32
100040d8:	8082                	ret

100040da <prvReloadTimer>:
/*-----------------------------------------------------------*/

    static void prvReloadTimer( Timer_t * const pxTimer,
                                TickType_t xExpiredTime,
                                const TickType_t xTimeNow )
    {
100040da:	1101                	addi	sp,sp,-32
100040dc:	ce06                	sw	ra,28(sp)
100040de:	cc22                	sw	s0,24(sp)
100040e0:	1000                	addi	s0,sp,32
100040e2:	fea42623          	sw	a0,-20(s0)
100040e6:	feb42423          	sw	a1,-24(s0)
100040ea:	fec42223          	sw	a2,-28(s0)
        /* Insert the timer into the appropriate list for the next expiry time.
         * If the next expiry time has already passed, advance the expiry time,
         * call the callback function, and try again. */
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
100040ee:	a839                	j	1000410c <.L38>

100040f0 <.L39>:
        {
            /* Advance the expiry time. */
            xExpiredTime += pxTimer->xTimerPeriodInTicks;
100040f0:	fec42783          	lw	a5,-20(s0)
100040f4:	4f9c                	lw	a5,24(a5)
100040f6:	fe842703          	lw	a4,-24(s0)
100040fa:	97ba                	add	a5,a5,a4
100040fc:	fef42423          	sw	a5,-24(s0)

            /* Call the timer callback. */
            traceTIMER_EXPIRED( pxTimer );
            pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10004100:	fec42783          	lw	a5,-20(s0)
10004104:	539c                	lw	a5,32(a5)
10004106:	fec42503          	lw	a0,-20(s0)
1000410a:	9782                	jalr	a5

1000410c <.L38>:
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
1000410c:	fec42783          	lw	a5,-20(s0)
10004110:	4f98                	lw	a4,24(a5)
10004112:	fe842783          	lw	a5,-24(s0)
10004116:	97ba                	add	a5,a5,a4
10004118:	fe842683          	lw	a3,-24(s0)
1000411c:	fe442603          	lw	a2,-28(s0)
10004120:	85be                	mv	a1,a5
10004122:	fec42503          	lw	a0,-20(s0)
10004126:	2ac5                	jal	10004316 <prvInsertTimerInActiveList>
10004128:	87aa                	mv	a5,a0
1000412a:	f3f9                	bnez	a5,100040f0 <.L39>
        }
    }
1000412c:	0001                	nop
1000412e:	0001                	nop
10004130:	40f2                	lw	ra,28(sp)
10004132:	4462                	lw	s0,24(sp)
10004134:	6105                	addi	sp,sp,32
10004136:	8082                	ret

10004138 <prvProcessExpiredTimer>:
/*-----------------------------------------------------------*/

    static void prvProcessExpiredTimer( const TickType_t xNextExpireTime,
                                        const TickType_t xTimeNow )
    {
10004138:	7179                	addi	sp,sp,-48
1000413a:	d606                	sw	ra,44(sp)
1000413c:	d422                	sw	s0,40(sp)
1000413e:	1800                	addi	s0,sp,48
10004140:	fca42e23          	sw	a0,-36(s0)
10004144:	fcb42c23          	sw	a1,-40(s0)
        /* MISRA Ref 11.5.3 [Void pointer assignment] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
        /* coverity[misra_c_2012_rule_11_5_violation] */
        Timer_t * const pxTimer = ( Timer_t * ) listGET_OWNER_OF_HEAD_ENTRY( pxCurrentTimerList );
10004148:	1001c7b7          	lui	a5,0x1001c
1000414c:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
10004150:	47dc                	lw	a5,12(a5)
10004152:	47dc                	lw	a5,12(a5)
10004154:	fef42623          	sw	a5,-20(s0)

        /* Remove the timer from the list of active timers.  A check has already
         * been performed to ensure the list is not empty. */

        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10004158:	fec42783          	lw	a5,-20(s0)
1000415c:	0791                	addi	a5,a5,4
1000415e:	853e                	mv	a0,a5
10004160:	3d65                	jal	10004018 <uxListRemove>

        /* If the timer is an auto-reload timer then calculate the next
         * expiry time and re-insert the timer in the list of active timers. */
        if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10004162:	fec42783          	lw	a5,-20(s0)
10004166:	0287c783          	lbu	a5,40(a5)
1000416a:	8b91                	andi	a5,a5,4
1000416c:	cb89                	beqz	a5,1000417e <.L41>
        {
            prvReloadTimer( pxTimer, xNextExpireTime, xTimeNow );
1000416e:	fd842603          	lw	a2,-40(s0)
10004172:	fdc42583          	lw	a1,-36(s0)
10004176:	fec42503          	lw	a0,-20(s0)
1000417a:	3785                	jal	100040da <prvReloadTimer>
1000417c:	a821                	j	10004194 <.L42>

1000417e <.L41>:
        }
        else
        {
            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
1000417e:	fec42783          	lw	a5,-20(s0)
10004182:	0287c783          	lbu	a5,40(a5)
10004186:	9bf9                	andi	a5,a5,-2
10004188:	0ff7f713          	zext.b	a4,a5
1000418c:	fec42783          	lw	a5,-20(s0)
10004190:	02e78423          	sb	a4,40(a5)

10004194 <.L42>:
        }

        /* Call the timer callback. */
        traceTIMER_EXPIRED( pxTimer );
        pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
10004194:	fec42783          	lw	a5,-20(s0)
10004198:	539c                	lw	a5,32(a5)
1000419a:	fec42503          	lw	a0,-20(s0)
1000419e:	9782                	jalr	a5
    }
100041a0:	0001                	nop
100041a2:	50b2                	lw	ra,44(sp)
100041a4:	5422                	lw	s0,40(sp)
100041a6:	6145                	addi	sp,sp,48
100041a8:	8082                	ret

100041aa <prvTimerTask>:
/*-----------------------------------------------------------*/

    static portTASK_FUNCTION( prvTimerTask, pvParameters )
    {
100041aa:	7179                	addi	sp,sp,-48
100041ac:	d606                	sw	ra,44(sp)
100041ae:	d422                	sw	s0,40(sp)
100041b0:	1800                	addi	s0,sp,48
100041b2:	fca42e23          	sw	a0,-36(s0)

100041b6 <.L44>:

        for( ; configCONTROL_INFINITE_LOOP(); )
        {
            /* Query the timers list to see if it contains any timers, and if so,
             * obtain the time at which the next timer will expire. */
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100041b6:	fe840793          	addi	a5,s0,-24
100041ba:	853e                	mv	a0,a5
100041bc:	2865                	jal	10004274 <prvGetNextExpireTime>
100041be:	fea42623          	sw	a0,-20(s0)

            /* If a timer has expired, process it.  Otherwise, block this task
             * until either a timer does expire, or a command is received. */
            prvProcessTimerOrBlockTask( xNextExpireTime, xListWasEmpty );
100041c2:	fe842783          	lw	a5,-24(s0)
100041c6:	85be                	mv	a1,a5
100041c8:	fec42503          	lw	a0,-20(s0)
100041cc:	2021                	jal	100041d4 <prvProcessTimerOrBlockTask>

            /* Empty the command queue. */
            prvProcessReceivedCommands();
100041ce:	2ae5                	jal	100043c6 <prvProcessReceivedCommands>
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100041d0:	0001                	nop
100041d2:	b7d5                	j	100041b6 <.L44>

100041d4 <prvProcessTimerOrBlockTask>:
    }
/*-----------------------------------------------------------*/

    static void prvProcessTimerOrBlockTask( const TickType_t xNextExpireTime,
                                            BaseType_t xListWasEmpty )
    {
100041d4:	7179                	addi	sp,sp,-48
100041d6:	d606                	sw	ra,44(sp)
100041d8:	d422                	sw	s0,40(sp)
100041da:	1800                	addi	s0,sp,48
100041dc:	fca42e23          	sw	a0,-36(s0)
100041e0:	fcb42c23          	sw	a1,-40(s0)
        TickType_t xTimeNow;
        BaseType_t xTimerListsWereSwitched;

        vTaskSuspendAll();
100041e4:	ddbfe0ef          	jal	10002fbe <vTaskSuspendAll>
            /* Obtain the time now to make an assessment as to whether the timer
             * has expired or not.  If obtaining the time causes the lists to switch
             * then don't process this timer as any timers that remained in the list
             * when the lists were switched will have been processed within the
             * prvSampleTimeNow() function. */
            xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
100041e8:	fe840793          	addi	a5,s0,-24
100041ec:	853e                	mv	a0,a5
100041ee:	28d9                	jal	100042c4 <prvSampleTimeNow>
100041f0:	fea42623          	sw	a0,-20(s0)

            if( xTimerListsWereSwitched == pdFALSE )
100041f4:	fe842783          	lw	a5,-24(s0)
100041f8:	e7bd                	bnez	a5,10004266 <.L46>
            {
                /* The tick count has not overflowed, has the timer expired? */
                if( ( xListWasEmpty == pdFALSE ) && ( xNextExpireTime <= xTimeNow ) )
100041fa:	fd842783          	lw	a5,-40(s0)
100041fe:	ef99                	bnez	a5,1000421c <.L47>
10004200:	fdc42703          	lw	a4,-36(s0)
10004204:	fec42783          	lw	a5,-20(s0)
10004208:	00e7ea63          	bltu	a5,a4,1000421c <.L47>
                {
                    ( void ) xTaskResumeAll();
1000420c:	dd9fe0ef          	jal	10002fe4 <xTaskResumeAll>
                    prvProcessExpiredTimer( xNextExpireTime, xTimeNow );
10004210:	fec42583          	lw	a1,-20(s0)
10004214:	fdc42503          	lw	a0,-36(s0)
10004218:	3705                	jal	10004138 <prvProcessExpiredTimer>
            else
            {
                ( void ) xTaskResumeAll();
            }
        }
    }
1000421a:	a881                	j	1000426a <.L53>

1000421c <.L47>:
                    if( xListWasEmpty != pdFALSE )
1000421c:	fd842783          	lw	a5,-40(s0)
10004220:	cf81                	beqz	a5,10004238 <.L49>
                        xListWasEmpty = listLIST_IS_EMPTY( pxOverflowTimerList );
10004222:	1001c7b7          	lui	a5,0x1001c
10004226:	6407a783          	lw	a5,1600(a5) # 1001c640 <pxOverflowTimerList>
1000422a:	439c                	lw	a5,0(a5)
1000422c:	e399                	bnez	a5,10004232 <.L50>
1000422e:	4785                	li	a5,1
10004230:	a011                	j	10004234 <.L51>

10004232 <.L50>:
10004232:	4781                	li	a5,0

10004234 <.L51>:
10004234:	fcf42c23          	sw	a5,-40(s0)

10004238 <.L49>:
                    vQueueWaitForMessageRestricted( xTimerQueue, ( xNextExpireTime - xTimeNow ), xListWasEmpty );
10004238:	1001c7b7          	lui	a5,0x1001c
1000423c:	6447a683          	lw	a3,1604(a5) # 1001c644 <xTimerQueue>
10004240:	fdc42703          	lw	a4,-36(s0)
10004244:	fec42783          	lw	a5,-20(s0)
10004248:	40f707b3          	sub	a5,a4,a5
1000424c:	fd842603          	lw	a2,-40(s0)
10004250:	85be                	mv	a1,a5
10004252:	8536                	mv	a0,a3
10004254:	355000ef          	jal	10004da8 <vQueueWaitForMessageRestricted>
                    if( xTaskResumeAll() == pdFALSE )
10004258:	d8dfe0ef          	jal	10002fe4 <xTaskResumeAll>
1000425c:	87aa                	mv	a5,a0
1000425e:	e791                	bnez	a5,1000426a <.L53>
                        taskYIELD_WITHIN_API();
10004260:	00000073          	ecall
    }
10004264:	a019                	j	1000426a <.L53>

10004266 <.L46>:
                ( void ) xTaskResumeAll();
10004266:	d7ffe0ef          	jal	10002fe4 <xTaskResumeAll>

1000426a <.L53>:
    }
1000426a:	0001                	nop
1000426c:	50b2                	lw	ra,44(sp)
1000426e:	5422                	lw	s0,40(sp)
10004270:	6145                	addi	sp,sp,48
10004272:	8082                	ret

10004274 <prvGetNextExpireTime>:
/*-----------------------------------------------------------*/

    static TickType_t prvGetNextExpireTime( BaseType_t * const pxListWasEmpty )
    {
10004274:	7179                	addi	sp,sp,-48
10004276:	d606                	sw	ra,44(sp)
10004278:	d422                	sw	s0,40(sp)
1000427a:	1800                	addi	s0,sp,48
1000427c:	fca42e23          	sw	a0,-36(s0)
         * the timer with the nearest expiry time will expire.  If there are no
         * active timers then just set the next expire time to 0.  That will cause
         * this task to unblock when the tick count overflows, at which point the
         * timer lists will be switched and the next expiry time can be
         * re-assessed.  */
        *pxListWasEmpty = listLIST_IS_EMPTY( pxCurrentTimerList );
10004280:	1001c7b7          	lui	a5,0x1001c
10004284:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
10004288:	439c                	lw	a5,0(a5)
1000428a:	e399                	bnez	a5,10004290 <.L55>
1000428c:	4785                	li	a5,1
1000428e:	a011                	j	10004292 <.L56>

10004290 <.L55>:
10004290:	4781                	li	a5,0

10004292 <.L56>:
10004292:	fdc42703          	lw	a4,-36(s0)
10004296:	c31c                	sw	a5,0(a4)

        if( *pxListWasEmpty == pdFALSE )
10004298:	fdc42783          	lw	a5,-36(s0)
1000429c:	439c                	lw	a5,0(a5)
1000429e:	eb91                	bnez	a5,100042b2 <.L57>
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
100042a0:	1001c7b7          	lui	a5,0x1001c
100042a4:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
100042a8:	47dc                	lw	a5,12(a5)
100042aa:	439c                	lw	a5,0(a5)
100042ac:	fef42623          	sw	a5,-20(s0)
100042b0:	a019                	j	100042b6 <.L58>

100042b2 <.L57>:
        }
        else
        {
            /* Ensure the task unblocks when the tick count rolls over. */
            xNextExpireTime = ( TickType_t ) 0U;
100042b2:	fe042623          	sw	zero,-20(s0)

100042b6 <.L58>:
        }

        return xNextExpireTime;
100042b6:	fec42783          	lw	a5,-20(s0)
    }
100042ba:	853e                	mv	a0,a5
100042bc:	50b2                	lw	ra,44(sp)
100042be:	5422                	lw	s0,40(sp)
100042c0:	6145                	addi	sp,sp,48
100042c2:	8082                	ret

100042c4 <prvSampleTimeNow>:
/*-----------------------------------------------------------*/

    static TickType_t prvSampleTimeNow( BaseType_t * const pxTimerListsWereSwitched )
    {
100042c4:	7179                	addi	sp,sp,-48
100042c6:	d606                	sw	ra,44(sp)
100042c8:	d422                	sw	s0,40(sp)
100042ca:	1800                	addi	s0,sp,48
100042cc:	fca42e23          	sw	a0,-36(s0)
        TickType_t xTimeNow;
        PRIVILEGED_DATA static TickType_t xLastTime = ( TickType_t ) 0U;

        xTimeNow = xTaskGetTickCount();
100042d0:	fd1fe0ef          	jal	100032a0 <xTaskGetTickCount>
100042d4:	fea42623          	sw	a0,-20(s0)

        if( xTimeNow < xLastTime )
100042d8:	1001c7b7          	lui	a5,0x1001c
100042dc:	64c7a783          	lw	a5,1612(a5) # 1001c64c <xLastTime.0>
100042e0:	fec42703          	lw	a4,-20(s0)
100042e4:	00f77863          	bgeu	a4,a5,100042f4 <.L61>
        {
            prvSwitchTimerLists();
100042e8:	246d                	jal	10004592 <prvSwitchTimerLists>
            *pxTimerListsWereSwitched = pdTRUE;
100042ea:	fdc42783          	lw	a5,-36(s0)
100042ee:	4705                	li	a4,1
100042f0:	c398                	sw	a4,0(a5)
100042f2:	a029                	j	100042fc <.L62>

100042f4 <.L61>:
        }
        else
        {
            *pxTimerListsWereSwitched = pdFALSE;
100042f4:	fdc42783          	lw	a5,-36(s0)
100042f8:	0007a023          	sw	zero,0(a5)

100042fc <.L62>:
        }

        xLastTime = xTimeNow;
100042fc:	1001c7b7          	lui	a5,0x1001c
10004300:	fec42703          	lw	a4,-20(s0)
10004304:	64e7a623          	sw	a4,1612(a5) # 1001c64c <xLastTime.0>

        return xTimeNow;
10004308:	fec42783          	lw	a5,-20(s0)
    }
1000430c:	853e                	mv	a0,a5
1000430e:	50b2                	lw	ra,44(sp)
10004310:	5422                	lw	s0,40(sp)
10004312:	6145                	addi	sp,sp,48
10004314:	8082                	ret

10004316 <prvInsertTimerInActiveList>:

    static BaseType_t prvInsertTimerInActiveList( Timer_t * const pxTimer,
                                                  const TickType_t xNextExpiryTime,
                                                  const TickType_t xTimeNow,
                                                  const TickType_t xCommandTime )
    {
10004316:	7179                	addi	sp,sp,-48
10004318:	d606                	sw	ra,44(sp)
1000431a:	d422                	sw	s0,40(sp)
1000431c:	1800                	addi	s0,sp,48
1000431e:	fca42e23          	sw	a0,-36(s0)
10004322:	fcb42c23          	sw	a1,-40(s0)
10004326:	fcc42a23          	sw	a2,-44(s0)
1000432a:	fcd42823          	sw	a3,-48(s0)
        BaseType_t xProcessTimerNow = pdFALSE;
1000432e:	fe042623          	sw	zero,-20(s0)

        listSET_LIST_ITEM_VALUE( &( pxTimer->xTimerListItem ), xNextExpiryTime );
10004332:	fdc42783          	lw	a5,-36(s0)
10004336:	fd842703          	lw	a4,-40(s0)
1000433a:	c3d8                	sw	a4,4(a5)
        listSET_LIST_ITEM_OWNER( &( pxTimer->xTimerListItem ), pxTimer );
1000433c:	fdc42783          	lw	a5,-36(s0)
10004340:	fdc42703          	lw	a4,-36(s0)
10004344:	cb98                	sw	a4,16(a5)

        if( xNextExpiryTime <= xTimeNow )
10004346:	fd842703          	lw	a4,-40(s0)
1000434a:	fd442783          	lw	a5,-44(s0)
1000434e:	02e7eb63          	bltu	a5,a4,10004384 <.L65>
        {
            /* Has the expiry time elapsed between the command to start/reset a
             * timer was issued, and the time the command was processed? */
            if( ( ( TickType_t ) ( xTimeNow - xCommandTime ) ) >= pxTimer->xTimerPeriodInTicks )
10004352:	fd442703          	lw	a4,-44(s0)
10004356:	fd042783          	lw	a5,-48(s0)
1000435a:	8f1d                	sub	a4,a4,a5
1000435c:	fdc42783          	lw	a5,-36(s0)
10004360:	4f9c                	lw	a5,24(a5)
10004362:	00f76663          	bltu	a4,a5,1000436e <.L66>
            {
                /* The time between a command being issued and the command being
                 * processed actually exceeds the timers period.  */
                xProcessTimerNow = pdTRUE;
10004366:	4785                	li	a5,1
10004368:	fef42623          	sw	a5,-20(s0)
1000436c:	a0b1                	j	100043b8 <.L67>

1000436e <.L66>:
            }
            else
            {
                vListInsert( pxOverflowTimerList, &( pxTimer->xTimerListItem ) );
1000436e:	1001c7b7          	lui	a5,0x1001c
10004372:	6407a703          	lw	a4,1600(a5) # 1001c640 <pxOverflowTimerList>
10004376:	fdc42783          	lw	a5,-36(s0)
1000437a:	0791                	addi	a5,a5,4
1000437c:	85be                	mv	a1,a5
1000437e:	853a                	mv	a0,a4
10004380:	3ecd                	jal	10003f72 <vListInsert>
10004382:	a81d                	j	100043b8 <.L67>

10004384 <.L65>:
            }
        }
        else
        {
            if( ( xTimeNow < xCommandTime ) && ( xNextExpiryTime >= xCommandTime ) )
10004384:	fd442703          	lw	a4,-44(s0)
10004388:	fd042783          	lw	a5,-48(s0)
1000438c:	00f77c63          	bgeu	a4,a5,100043a4 <.L68>
10004390:	fd842703          	lw	a4,-40(s0)
10004394:	fd042783          	lw	a5,-48(s0)
10004398:	00f76663          	bltu	a4,a5,100043a4 <.L68>
            {
                /* If, since the command was issued, the tick count has overflowed
                 * but the expiry time has not, then the timer must have already passed
                 * its expiry time and should be processed immediately. */
                xProcessTimerNow = pdTRUE;
1000439c:	4785                	li	a5,1
1000439e:	fef42623          	sw	a5,-20(s0)
100043a2:	a819                	j	100043b8 <.L67>

100043a4 <.L68>:
            }
            else
            {
                vListInsert( pxCurrentTimerList, &( pxTimer->xTimerListItem ) );
100043a4:	1001c7b7          	lui	a5,0x1001c
100043a8:	63c7a703          	lw	a4,1596(a5) # 1001c63c <pxCurrentTimerList>
100043ac:	fdc42783          	lw	a5,-36(s0)
100043b0:	0791                	addi	a5,a5,4
100043b2:	85be                	mv	a1,a5
100043b4:	853a                	mv	a0,a4
100043b6:	3e75                	jal	10003f72 <vListInsert>

100043b8 <.L67>:
            }
        }

        return xProcessTimerNow;
100043b8:	fec42783          	lw	a5,-20(s0)
    }
100043bc:	853e                	mv	a0,a5
100043be:	50b2                	lw	ra,44(sp)
100043c0:	5422                	lw	s0,40(sp)
100043c2:	6145                	addi	sp,sp,48
100043c4:	8082                	ret

100043c6 <prvProcessReceivedCommands>:
/*-----------------------------------------------------------*/

    static void prvProcessReceivedCommands( void )
    {
100043c6:	7179                	addi	sp,sp,-48
100043c8:	d606                	sw	ra,44(sp)
100043ca:	d422                	sw	s0,40(sp)
100043cc:	1800                	addi	s0,sp,48
        DaemonTaskMessage_t xMessage = { 0 };
100043ce:	fc042a23          	sw	zero,-44(s0)
100043d2:	fc042c23          	sw	zero,-40(s0)
100043d6:	fc042e23          	sw	zero,-36(s0)
100043da:	fe042023          	sw	zero,-32(s0)
        Timer_t * pxTimer;
        BaseType_t xTimerListsWereSwitched;
        TickType_t xTimeNow;

        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
100043de:	a279                	j	1000456c <.L71>

100043e0 <.L87>:
        {
            #if ( INCLUDE_xTimerPendFunctionCall == 1 )
            {
                /* Negative commands are pended function calls rather than timer
                 * commands. */
                if( xMessage.xMessageID < ( BaseType_t ) 0 )
100043e0:	fd442783          	lw	a5,-44(s0)
100043e4:	0207d363          	bgez	a5,1000440a <.L72>

100043e8 <.LBB2>:
                {
                    const CallbackParameters_t * const pxCallback = &( xMessage.u.xCallbackParameters );
100043e8:	fd440793          	addi	a5,s0,-44
100043ec:	0791                	addi	a5,a5,4
100043ee:	fef42623          	sw	a5,-20(s0)
                    /* The timer uses the xCallbackParameters member to request a
                     * callback be executed.  Check the callback is not NULL. */
                    configASSERT( pxCallback );

                    /* Call the function. */
                    pxCallback->pxCallbackFunction( pxCallback->pvParameter1, pxCallback->ulParameter2 );
100043f2:	fec42783          	lw	a5,-20(s0)
100043f6:	439c                	lw	a5,0(a5)
100043f8:	fec42703          	lw	a4,-20(s0)
100043fc:	4354                	lw	a3,4(a4)
100043fe:	fec42703          	lw	a4,-20(s0)
10004402:	4718                	lw	a4,8(a4)
10004404:	85ba                	mv	a1,a4
10004406:	8536                	mv	a0,a3
10004408:	9782                	jalr	a5

1000440a <.L72>:
            }
            #endif /* INCLUDE_xTimerPendFunctionCall */

            /* Commands that are positive are timer commands rather than pended
             * function calls. */
            if( xMessage.xMessageID >= ( BaseType_t ) 0 )
1000440a:	fd442783          	lw	a5,-44(s0)
1000440e:	1407cf63          	bltz	a5,1000456c <.L71>
            {
                /* The messages uses the xTimerParameters member to work on a
                 * software timer. */
                pxTimer = xMessage.u.xTimerParameters.pxTimer;
10004412:	fdc42783          	lw	a5,-36(s0)
10004416:	fef42423          	sw	a5,-24(s0)

                if( pxTimer != NULL )
1000441a:	fe842783          	lw	a5,-24(s0)
1000441e:	14078763          	beqz	a5,1000456c <.L71>
                {
                    if( listIS_CONTAINED_WITHIN( NULL, &( pxTimer->xTimerListItem ) ) == pdFALSE )
10004422:	fe842783          	lw	a5,-24(s0)
10004426:	4bdc                	lw	a5,20(a5)
10004428:	c791                	beqz	a5,10004434 <.L74>
                    {
                        /* The timer is in a list, remove it. */
                        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
1000442a:	fe842783          	lw	a5,-24(s0)
1000442e:	0791                	addi	a5,a5,4
10004430:	853e                	mv	a0,a5
10004432:	36dd                	jal	10004018 <uxListRemove>

10004434 <.L74>:
                     *  it must be present in the function call.  prvSampleTimeNow() must be
                     *  called after the message is received from xTimerQueue so there is no
                     *  possibility of a higher priority task adding a message to the message
                     *  queue with a time that is ahead of the timer daemon task (because it
                     *  pre-empted the timer daemon task after the xTimeNow value was set). */
                    xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
10004434:	fd040793          	addi	a5,s0,-48
10004438:	853e                	mv	a0,a5
1000443a:	3569                	jal	100042c4 <prvSampleTimeNow>
1000443c:	fea42223          	sw	a0,-28(s0)

                    switch( xMessage.xMessageID )
10004440:	fd442783          	lw	a5,-44(s0)
10004444:	4725                	li	a4,9
10004446:	12f76063          	bltu	a4,a5,10004566 <.L88>
1000444a:	00279713          	slli	a4,a5,0x2
1000444e:	1000a7b7          	lui	a5,0x1000a
10004452:	24478793          	addi	a5,a5,580 # 1000a244 <.L77>
10004456:	97ba                	add	a5,a5,a4
10004458:	439c                	lw	a5,0(a5)
1000445a:	8782                	jr	a5

1000445c <.L79>:
                        case tmrCOMMAND_START:
                        case tmrCOMMAND_START_FROM_ISR:
                        case tmrCOMMAND_RESET:
                        case tmrCOMMAND_RESET_FROM_ISR:
                            /* Start or restart a timer. */
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
1000445c:	fe842783          	lw	a5,-24(s0)
10004460:	0287c783          	lbu	a5,40(a5)
10004464:	0017e793          	ori	a5,a5,1
10004468:	0ff7f713          	zext.b	a4,a5
1000446c:	fe842783          	lw	a5,-24(s0)
10004470:	02e78423          	sb	a4,40(a5)

                            if( prvInsertTimerInActiveList( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow, xMessage.u.xTimerParameters.xMessageValue ) != pdFALSE )
10004474:	fd842703          	lw	a4,-40(s0)
10004478:	fe842783          	lw	a5,-24(s0)
1000447c:	4f9c                	lw	a5,24(a5)
1000447e:	97ba                	add	a5,a5,a4
10004480:	fd842703          	lw	a4,-40(s0)
10004484:	86ba                	mv	a3,a4
10004486:	fe442603          	lw	a2,-28(s0)
1000448a:	85be                	mv	a1,a5
1000448c:	fe842503          	lw	a0,-24(s0)
10004490:	3559                	jal	10004316 <prvInsertTimerInActiveList>
10004492:	87aa                	mv	a5,a0
10004494:	cbf9                	beqz	a5,1000456a <.L89>
                            {
                                /* The timer expired before it was added to the active
                                 * timer list.  Process it now. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
10004496:	fe842783          	lw	a5,-24(s0)
1000449a:	0287c783          	lbu	a5,40(a5)
1000449e:	8b91                	andi	a5,a5,4
100044a0:	cf91                	beqz	a5,100044bc <.L82>
                                {
                                    prvReloadTimer( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow );
100044a2:	fd842703          	lw	a4,-40(s0)
100044a6:	fe842783          	lw	a5,-24(s0)
100044aa:	4f9c                	lw	a5,24(a5)
100044ac:	97ba                	add	a5,a5,a4
100044ae:	fe442603          	lw	a2,-28(s0)
100044b2:	85be                	mv	a1,a5
100044b4:	fe842503          	lw	a0,-24(s0)
100044b8:	310d                	jal	100040da <prvReloadTimer>
100044ba:	a821                	j	100044d2 <.L83>

100044bc <.L82>:
                                }
                                else
                                {
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100044bc:	fe842783          	lw	a5,-24(s0)
100044c0:	0287c783          	lbu	a5,40(a5)
100044c4:	9bf9                	andi	a5,a5,-2
100044c6:	0ff7f713          	zext.b	a4,a5
100044ca:	fe842783          	lw	a5,-24(s0)
100044ce:	02e78423          	sb	a4,40(a5)

100044d2 <.L83>:
                                }

                                /* Call the timer callback. */
                                traceTIMER_EXPIRED( pxTimer );
                                pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100044d2:	fe842783          	lw	a5,-24(s0)
100044d6:	539c                	lw	a5,32(a5)
100044d8:	fe842503          	lw	a0,-24(s0)
100044dc:	9782                	jalr	a5
                            else
                            {
                                mtCOVERAGE_TEST_MARKER();
                            }

                            break;
100044de:	a071                	j	1000456a <.L89>

100044e0 <.L78>:

                        case tmrCOMMAND_STOP:
                        case tmrCOMMAND_STOP_FROM_ISR:
                            /* The timer has already been removed from the active list. */
                            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100044e0:	fe842783          	lw	a5,-24(s0)
100044e4:	0287c783          	lbu	a5,40(a5)
100044e8:	9bf9                	andi	a5,a5,-2
100044ea:	0ff7f713          	zext.b	a4,a5
100044ee:	fe842783          	lw	a5,-24(s0)
100044f2:	02e78423          	sb	a4,40(a5)
                            break;
100044f6:	a89d                	j	1000456c <.L71>

100044f8 <.L76>:

                        case tmrCOMMAND_CHANGE_PERIOD:
                        case tmrCOMMAND_CHANGE_PERIOD_FROM_ISR:
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
100044f8:	fe842783          	lw	a5,-24(s0)
100044fc:	0287c783          	lbu	a5,40(a5)
10004500:	0017e793          	ori	a5,a5,1
10004504:	0ff7f713          	zext.b	a4,a5
10004508:	fe842783          	lw	a5,-24(s0)
1000450c:	02e78423          	sb	a4,40(a5)
                            pxTimer->xTimerPeriodInTicks = xMessage.u.xTimerParameters.xMessageValue;
10004510:	fd842703          	lw	a4,-40(s0)
10004514:	fe842783          	lw	a5,-24(s0)
10004518:	cf98                	sw	a4,24(a5)
                             * be longer or shorter than the old one.  The command time is
                             * therefore set to the current time, and as the period cannot
                             * be zero the next expiry time can only be in the future,
                             * meaning (unlike for the xTimerStart() case above) there is
                             * no fail case that needs to be handled here. */
                            ( void ) prvInsertTimerInActiveList( pxTimer, ( xTimeNow + pxTimer->xTimerPeriodInTicks ), xTimeNow, xTimeNow );
1000451a:	fe842783          	lw	a5,-24(s0)
1000451e:	4f98                	lw	a4,24(a5)
10004520:	fe442783          	lw	a5,-28(s0)
10004524:	97ba                	add	a5,a5,a4
10004526:	fe442683          	lw	a3,-28(s0)
1000452a:	fe442603          	lw	a2,-28(s0)
1000452e:	85be                	mv	a1,a5
10004530:	fe842503          	lw	a0,-24(s0)
10004534:	33cd                	jal	10004316 <prvInsertTimerInActiveList>
                            break;
10004536:	a81d                	j	1000456c <.L71>

10004538 <.L80>:
                            #if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )
                            {
                                /* The timer has already been removed from the active list,
                                 * just free up the memory if the memory was dynamically
                                 * allocated. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_STATICALLY_ALLOCATED ) == ( uint8_t ) 0 )
10004538:	fe842783          	lw	a5,-24(s0)
1000453c:	0287c783          	lbu	a5,40(a5)
10004540:	8b89                	andi	a5,a5,2
10004542:	e791                	bnez	a5,1000454e <.L85>
                                {
                                    vPortFree( pxTimer );
10004544:	fe842503          	lw	a0,-24(s0)
10004548:	8d0fe0ef          	jal	10002618 <vPortFree>
                                 * no need to free the memory - just mark the timer as
                                 * "not active". */
                                pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
                            }
                            #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
                            break;
1000454c:	a005                	j	1000456c <.L71>

1000454e <.L85>:
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
1000454e:	fe842783          	lw	a5,-24(s0)
10004552:	0287c783          	lbu	a5,40(a5)
10004556:	9bf9                	andi	a5,a5,-2
10004558:	0ff7f713          	zext.b	a4,a5
1000455c:	fe842783          	lw	a5,-24(s0)
10004560:	02e78423          	sb	a4,40(a5)
                            break;
10004564:	a021                	j	1000456c <.L71>

10004566 <.L88>:

                        default:
                            /* Don't expect to get here. */
                            break;
10004566:	0001                	nop
10004568:	a011                	j	1000456c <.L71>

1000456a <.L89>:
                            break;
1000456a:	0001                	nop

1000456c <.L71>:
        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
1000456c:	1001c7b7          	lui	a5,0x1001c
10004570:	6447a783          	lw	a5,1604(a5) # 1001c644 <xTimerQueue>
10004574:	fd440713          	addi	a4,s0,-44
10004578:	4601                	li	a2,0
1000457a:	85ba                	mv	a1,a4
1000457c:	853e                	mv	a0,a5
1000457e:	2651                	jal	10004902 <xQueueReceive>
10004580:	87aa                	mv	a5,a0
10004582:	e4079fe3          	bnez	a5,100043e0 <.L87>
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
    }
10004586:	0001                	nop
10004588:	0001                	nop
1000458a:	50b2                	lw	ra,44(sp)
1000458c:	5422                	lw	s0,40(sp)
1000458e:	6145                	addi	sp,sp,48
10004590:	8082                	ret

10004592 <prvSwitchTimerLists>:
/*-----------------------------------------------------------*/

    static void prvSwitchTimerLists( void )
    {
10004592:	1101                	addi	sp,sp,-32
10004594:	ce06                	sw	ra,28(sp)
10004596:	cc22                	sw	s0,24(sp)
10004598:	1000                	addi	s0,sp,32

        /* The tick count has overflowed.  The timer lists must be switched.
         * If there are any timers still referenced from the current timer list
         * then they must have expired and should be processed before the lists
         * are switched. */
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
1000459a:	a829                	j	100045b4 <.L91>

1000459c <.L92>:
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
1000459c:	1001c7b7          	lui	a5,0x1001c
100045a0:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
100045a4:	47dc                	lw	a5,12(a5)
100045a6:	439c                	lw	a5,0(a5)
100045a8:	fef42423          	sw	a5,-24(s0)

            /* Process the expired timer.  For auto-reload timers, be careful to
             * process only expirations that occur on the current list.  Further
             * expirations must wait until after the lists are switched. */
            prvProcessExpiredTimer( xNextExpireTime, tmrMAX_TIME_BEFORE_OVERFLOW );
100045ac:	55fd                	li	a1,-1
100045ae:	fe842503          	lw	a0,-24(s0)
100045b2:	3659                	jal	10004138 <prvProcessExpiredTimer>

100045b4 <.L91>:
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
100045b4:	1001c7b7          	lui	a5,0x1001c
100045b8:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
100045bc:	439c                	lw	a5,0(a5)
100045be:	fff9                	bnez	a5,1000459c <.L92>
        }

        pxTemp = pxCurrentTimerList;
100045c0:	1001c7b7          	lui	a5,0x1001c
100045c4:	63c7a783          	lw	a5,1596(a5) # 1001c63c <pxCurrentTimerList>
100045c8:	fef42623          	sw	a5,-20(s0)
        pxCurrentTimerList = pxOverflowTimerList;
100045cc:	1001c7b7          	lui	a5,0x1001c
100045d0:	6407a703          	lw	a4,1600(a5) # 1001c640 <pxOverflowTimerList>
100045d4:	1001c7b7          	lui	a5,0x1001c
100045d8:	62e7ae23          	sw	a4,1596(a5) # 1001c63c <pxCurrentTimerList>
        pxOverflowTimerList = pxTemp;
100045dc:	1001c7b7          	lui	a5,0x1001c
100045e0:	fec42703          	lw	a4,-20(s0)
100045e4:	64e7a023          	sw	a4,1600(a5) # 1001c640 <pxOverflowTimerList>
    }
100045e8:	0001                	nop
100045ea:	40f2                	lw	ra,28(sp)
100045ec:	4462                	lw	s0,24(sp)
100045ee:	6105                	addi	sp,sp,32
100045f0:	8082                	ret

100045f2 <prvCheckForValidListAndQueue>:
/*-----------------------------------------------------------*/

    static void prvCheckForValidListAndQueue( void )
    {
100045f2:	1141                	addi	sp,sp,-16
100045f4:	c606                	sw	ra,12(sp)
100045f6:	c422                	sw	s0,8(sp)
100045f8:	0800                	addi	s0,sp,16
        /* Check that the list from which active timers are referenced, and the
         * queue used to communicate with the timer service, have been
         * initialised. */
        taskENTER_CRITICAL();
100045fa:	30047073          	csrci	mstatus,8
100045fe:	1000d7b7          	lui	a5,0x1000d
10004602:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004606:	00178713          	addi	a4,a5,1
1000460a:	1000d7b7          	lui	a5,0x1000d
1000460e:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
        {
            if( xTimerQueue == NULL )
10004612:	1001c7b7          	lui	a5,0x1001c
10004616:	6447a783          	lw	a5,1604(a5) # 1001c644 <xTimerQueue>
1000461a:	e3bd                	bnez	a5,10004680 <.L94>
            {
                vListInitialise( &xActiveTimerList1 );
1000461c:	1001c7b7          	lui	a5,0x1001c
10004620:	61478513          	addi	a0,a5,1556 # 1001c614 <xActiveTimerList1>
10004624:	389d                	jal	10003e9a <vListInitialise>
                vListInitialise( &xActiveTimerList2 );
10004626:	1001c7b7          	lui	a5,0x1001c
1000462a:	62878513          	addi	a0,a5,1576 # 1001c628 <xActiveTimerList2>
1000462e:	30b5                	jal	10003e9a <vListInitialise>
                pxCurrentTimerList = &xActiveTimerList1;
10004630:	1001c7b7          	lui	a5,0x1001c
10004634:	1001c737          	lui	a4,0x1001c
10004638:	61470713          	addi	a4,a4,1556 # 1001c614 <xActiveTimerList1>
1000463c:	62e7ae23          	sw	a4,1596(a5) # 1001c63c <pxCurrentTimerList>
                pxOverflowTimerList = &xActiveTimerList2;
10004640:	1001c7b7          	lui	a5,0x1001c
10004644:	1001c737          	lui	a4,0x1001c
10004648:	62870713          	addi	a4,a4,1576 # 1001c628 <xActiveTimerList2>
1000464c:	64e7a023          	sw	a4,1600(a5) # 1001c640 <pxOverflowTimerList>

                    xTimerQueue = xQueueCreateStatic( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ), &( ucStaticTimerQueueStorage[ 0 ] ), &xStaticTimerQueue );
                }
                #else
                {
                    xTimerQueue = xQueueCreate( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ) );
10004650:	4601                	li	a2,0
10004652:	45c1                	li	a1,16
10004654:	4519                	li	a0,6
10004656:	2a51                	jal	100047ea <xQueueGenericCreate>
10004658:	872a                	mv	a4,a0
1000465a:	1001c7b7          	lui	a5,0x1001c
1000465e:	64e7a223          	sw	a4,1604(a5) # 1001c644 <xTimerQueue>
                }
                #endif /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */

                #if ( configQUEUE_REGISTRY_SIZE > 0 )
                {
                    if( xTimerQueue != NULL )
10004662:	1001c7b7          	lui	a5,0x1001c
10004666:	6447a783          	lw	a5,1604(a5) # 1001c644 <xTimerQueue>
1000466a:	cb99                	beqz	a5,10004680 <.L94>
                    {
                        vQueueAddToRegistry( xTimerQueue, "TmrQ" );
1000466c:	1001c7b7          	lui	a5,0x1001c
10004670:	6447a703          	lw	a4,1604(a5) # 1001c644 <xTimerQueue>
10004674:	1000a7b7          	lui	a5,0x1000a
10004678:	23c78593          	addi	a1,a5,572 # 1000a23c <.LC1>
1000467c:	853a                	mv	a0,a4
1000467e:	2d85                	jal	10004cee <vQueueAddToRegistry>

10004680 <.L94>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10004680:	1000d7b7          	lui	a5,0x1000d
10004684:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004688:	fff78713          	addi	a4,a5,-1
1000468c:	1000d7b7          	lui	a5,0x1000d
10004690:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004694:	1000d7b7          	lui	a5,0x1000d
10004698:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
1000469c:	e399                	bnez	a5,100046a2 <.L96>
1000469e:	30046073          	csrsi	mstatus,8

100046a2 <.L96>:
    }
100046a2:	0001                	nop
100046a4:	40b2                	lw	ra,12(sp)
100046a6:	4422                	lw	s0,8(sp)
100046a8:	0141                	addi	sp,sp,16
100046aa:	8082                	ret

100046ac <xQueueGenericReset>:
    } while( 0 )
/*-----------------------------------------------------------*/

BaseType_t xQueueGenericReset( QueueHandle_t xQueue,
                               BaseType_t xNewQueue )
{
100046ac:	7179                	addi	sp,sp,-48
100046ae:	d606                	sw	ra,44(sp)
100046b0:	d422                	sw	s0,40(sp)
100046b2:	1800                	addi	s0,sp,48
100046b4:	fca42e23          	sw	a0,-36(s0)
100046b8:	fcb42c23          	sw	a1,-40(s0)
    BaseType_t xReturn = pdPASS;
100046bc:	4785                	li	a5,1
100046be:	fef42623          	sw	a5,-20(s0)
    Queue_t * const pxQueue = xQueue;
100046c2:	fdc42783          	lw	a5,-36(s0)
100046c6:	fef42423          	sw	a5,-24(s0)

    traceENTER_xQueueGenericReset( xQueue, xNewQueue );

    configASSERT( pxQueue );

    if( ( pxQueue != NULL ) &&
100046ca:	fe842783          	lw	a5,-24(s0)
100046ce:	10078563          	beqz	a5,100047d8 <.L2>
        ( pxQueue->uxLength >= 1U ) &&
100046d2:	fe842783          	lw	a5,-24(s0)
100046d6:	5fdc                	lw	a5,60(a5)
    if( ( pxQueue != NULL ) &&
100046d8:	10078063          	beqz	a5,100047d8 <.L2>
        /* Check for multiplication overflow. */
        ( ( SIZE_MAX / pxQueue->uxLength ) >= pxQueue->uxItemSize ) )
100046dc:	fe842783          	lw	a5,-24(s0)
100046e0:	43b8                	lw	a4,64(a5)
100046e2:	fe842783          	lw	a5,-24(s0)
100046e6:	5fdc                	lw	a5,60(a5)
100046e8:	4681                	li	a3,0
100046ea:	02f737b3          	mulhu	a5,a4,a5
100046ee:	c391                	beqz	a5,100046f2 <.L3>
100046f0:	4685                	li	a3,1

100046f2 <.L3>:
100046f2:	87b6                	mv	a5,a3
        ( pxQueue->uxLength >= 1U ) &&
100046f4:	e3f5                	bnez	a5,100047d8 <.L2>
    {
        taskENTER_CRITICAL();
100046f6:	30047073          	csrci	mstatus,8
100046fa:	1000d7b7          	lui	a5,0x1000d
100046fe:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004702:	00178713          	addi	a4,a5,1
10004706:	1000d7b7          	lui	a5,0x1000d
1000470a:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
        {
            pxQueue->u.xQueue.pcTail = pxQueue->pcHead + ( pxQueue->uxLength * pxQueue->uxItemSize );
1000470e:	fe842783          	lw	a5,-24(s0)
10004712:	4398                	lw	a4,0(a5)
10004714:	fe842783          	lw	a5,-24(s0)
10004718:	5fd4                	lw	a3,60(a5)
1000471a:	fe842783          	lw	a5,-24(s0)
1000471e:	43bc                	lw	a5,64(a5)
10004720:	02f687b3          	mul	a5,a3,a5
10004724:	973e                	add	a4,a4,a5
10004726:	fe842783          	lw	a5,-24(s0)
1000472a:	c798                	sw	a4,8(a5)
            pxQueue->uxMessagesWaiting = ( UBaseType_t ) 0U;
1000472c:	fe842783          	lw	a5,-24(s0)
10004730:	0207ac23          	sw	zero,56(a5)
            pxQueue->pcWriteTo = pxQueue->pcHead;
10004734:	fe842783          	lw	a5,-24(s0)
10004738:	4398                	lw	a4,0(a5)
1000473a:	fe842783          	lw	a5,-24(s0)
1000473e:	c3d8                	sw	a4,4(a5)
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead + ( ( pxQueue->uxLength - 1U ) * pxQueue->uxItemSize );
10004740:	fe842783          	lw	a5,-24(s0)
10004744:	4398                	lw	a4,0(a5)
10004746:	fe842783          	lw	a5,-24(s0)
1000474a:	5fdc                	lw	a5,60(a5)
1000474c:	fff78693          	addi	a3,a5,-1
10004750:	fe842783          	lw	a5,-24(s0)
10004754:	43bc                	lw	a5,64(a5)
10004756:	02f687b3          	mul	a5,a3,a5
1000475a:	973e                	add	a4,a4,a5
1000475c:	fe842783          	lw	a5,-24(s0)
10004760:	c7d8                	sw	a4,12(a5)
            pxQueue->cRxLock = queueUNLOCKED;
10004762:	fe842783          	lw	a5,-24(s0)
10004766:	577d                	li	a4,-1
10004768:	04e78223          	sb	a4,68(a5)
            pxQueue->cTxLock = queueUNLOCKED;
1000476c:	fe842783          	lw	a5,-24(s0)
10004770:	577d                	li	a4,-1
10004772:	04e782a3          	sb	a4,69(a5)

            if( xNewQueue == pdFALSE )
10004776:	fd842783          	lw	a5,-40(s0)
1000477a:	e385                	bnez	a5,1000479a <.L5>
                /* If there are tasks blocked waiting to read from the queue, then
                 * the tasks will remain blocked as after this function exits the queue
                 * will still be empty.  If there are tasks blocked waiting to write to
                 * the queue, then one should be unblocked as after this function exits
                 * it will be possible to write to it. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
1000477c:	fe842783          	lw	a5,-24(s0)
10004780:	4b9c                	lw	a5,16(a5)
10004782:	cb8d                	beqz	a5,100047b4 <.L6>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004784:	fe842783          	lw	a5,-24(s0)
10004788:	07c1                	addi	a5,a5,16
1000478a:	853e                	mv	a0,a5
1000478c:	822ff0ef          	jal	100037ae <xTaskRemoveFromEventList>
10004790:	87aa                	mv	a5,a0
10004792:	c38d                	beqz	a5,100047b4 <.L6>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10004794:	00000073          	ecall
10004798:	a831                	j	100047b4 <.L6>

1000479a <.L5>:
                }
            }
            else
            {
                /* Ensure the event queues start in the correct state. */
                vListInitialise( &( pxQueue->xTasksWaitingToSend ) );
1000479a:	fe842783          	lw	a5,-24(s0)
1000479e:	07c1                	addi	a5,a5,16
100047a0:	853e                	mv	a0,a5
100047a2:	ef8ff0ef          	jal	10003e9a <vListInitialise>
                vListInitialise( &( pxQueue->xTasksWaitingToReceive ) );
100047a6:	fe842783          	lw	a5,-24(s0)
100047aa:	02478793          	addi	a5,a5,36
100047ae:	853e                	mv	a0,a5
100047b0:	eeaff0ef          	jal	10003e9a <vListInitialise>

100047b4 <.L6>:
            }
        }
        taskEXIT_CRITICAL();
100047b4:	1000d7b7          	lui	a5,0x1000d
100047b8:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
100047bc:	fff78713          	addi	a4,a5,-1
100047c0:	1000d7b7          	lui	a5,0x1000d
100047c4:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
100047c8:	1000d7b7          	lui	a5,0x1000d
100047cc:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
100047d0:	e791                	bnez	a5,100047dc <.L8>
100047d2:	30046073          	csrsi	mstatus,8
100047d6:	a019                	j	100047dc <.L8>

100047d8 <.L2>:
    }
    else
    {
        xReturn = pdFAIL;
100047d8:	fe042623          	sw	zero,-20(s0)

100047dc <.L8>:

    /* A value is returned for calling semantic consistency with previous
     * versions. */
    traceRETURN_xQueueGenericReset( xReturn );

    return xReturn;
100047dc:	fec42783          	lw	a5,-20(s0)
}
100047e0:	853e                	mv	a0,a5
100047e2:	50b2                	lw	ra,44(sp)
100047e4:	5422                	lw	s0,40(sp)
100047e6:	6145                	addi	sp,sp,48
100047e8:	8082                	ret

100047ea <xQueueGenericCreate>:
#if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )

    QueueHandle_t xQueueGenericCreate( const UBaseType_t uxQueueLength,
                                       const UBaseType_t uxItemSize,
                                       const uint8_t ucQueueType )
    {
100047ea:	7179                	addi	sp,sp,-48
100047ec:	d606                	sw	ra,44(sp)
100047ee:	d422                	sw	s0,40(sp)
100047f0:	1800                	addi	s0,sp,48
100047f2:	fca42e23          	sw	a0,-36(s0)
100047f6:	fcb42c23          	sw	a1,-40(s0)
100047fa:	87b2                	mv	a5,a2
100047fc:	fcf40ba3          	sb	a5,-41(s0)
        Queue_t * pxNewQueue = NULL;
10004800:	fe042623          	sw	zero,-20(s0)
        size_t xQueueSizeInBytes;
        uint8_t * pucQueueStorage;

        traceENTER_xQueueGenericCreate( uxQueueLength, uxItemSize, ucQueueType );

        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
10004804:	fdc42783          	lw	a5,-36(s0)
10004808:	c3c1                	beqz	a5,10004888 <.L11>
            /* Check for multiplication overflow. */
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
1000480a:	4681                	li	a3,0
1000480c:	fd842703          	lw	a4,-40(s0)
10004810:	fdc42783          	lw	a5,-36(s0)
10004814:	02f737b3          	mulhu	a5,a4,a5
10004818:	c391                	beqz	a5,1000481c <.L12>
1000481a:	4685                	li	a3,1

1000481c <.L12>:
1000481c:	87b6                	mv	a5,a3
        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
1000481e:	e7ad                	bnez	a5,10004888 <.L11>
            /* Check for addition overflow. */
            /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
            /* coverity[misra_c_2012_rule_14_3_violation] */
            ( ( SIZE_MAX - sizeof( Queue_t ) ) >= ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize ) ) )
10004820:	fdc42703          	lw	a4,-36(s0)
10004824:	fd842783          	lw	a5,-40(s0)
10004828:	02f70733          	mul	a4,a4,a5
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
1000482c:	faf00793          	li	a5,-81
10004830:	04e7ec63          	bltu	a5,a4,10004888 <.L11>
        {
            /* Allocate enough space to hold the maximum number of items that
             * can be in the queue at any time.  It is valid for uxItemSize to be
             * zero in the case the queue is used as a semaphore. */
            xQueueSizeInBytes = ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize );
10004834:	fdc42703          	lw	a4,-36(s0)
10004838:	fd842783          	lw	a5,-40(s0)
1000483c:	02f707b3          	mul	a5,a4,a5
10004840:	fef42423          	sw	a5,-24(s0)

            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxNewQueue = ( Queue_t * ) pvPortMalloc( sizeof( Queue_t ) + xQueueSizeInBytes );
10004844:	fe842783          	lw	a5,-24(s0)
10004848:	05078793          	addi	a5,a5,80
1000484c:	853e                	mv	a0,a5
1000484e:	bd5fd0ef          	jal	10002422 <pvPortMalloc>
10004852:	fea42623          	sw	a0,-20(s0)

            if( pxNewQueue != NULL )
10004856:	fec42783          	lw	a5,-20(s0)
1000485a:	c79d                	beqz	a5,10004888 <.L11>
            {
                /* Jump past the queue structure to find the location of the queue
                 * storage area. */
                pucQueueStorage = ( uint8_t * ) pxNewQueue;
1000485c:	fec42783          	lw	a5,-20(s0)
10004860:	fef42223          	sw	a5,-28(s0)
                pucQueueStorage += sizeof( Queue_t );
10004864:	fe442783          	lw	a5,-28(s0)
10004868:	05078793          	addi	a5,a5,80
1000486c:	fef42223          	sw	a5,-28(s0)
                     * deleted. */
                    pxNewQueue->ucStaticallyAllocated = pdFALSE;
                }
                #endif /* configSUPPORT_STATIC_ALLOCATION */

                prvInitialiseNewQueue( uxQueueLength, uxItemSize, pucQueueStorage, ucQueueType, pxNewQueue );
10004870:	fd744783          	lbu	a5,-41(s0)
10004874:	fec42703          	lw	a4,-20(s0)
10004878:	86be                	mv	a3,a5
1000487a:	fe442603          	lw	a2,-28(s0)
1000487e:	fd842583          	lw	a1,-40(s0)
10004882:	fdc42503          	lw	a0,-36(s0)
10004886:	2801                	jal	10004896 <prvInitialiseNewQueue>

10004888 <.L11>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xQueueGenericCreate( pxNewQueue );

        return pxNewQueue;
10004888:	fec42783          	lw	a5,-20(s0)
    }
1000488c:	853e                	mv	a0,a5
1000488e:	50b2                	lw	ra,44(sp)
10004890:	5422                	lw	s0,40(sp)
10004892:	6145                	addi	sp,sp,48
10004894:	8082                	ret

10004896 <prvInitialiseNewQueue>:
static void prvInitialiseNewQueue( const UBaseType_t uxQueueLength,
                                   const UBaseType_t uxItemSize,
                                   uint8_t * pucQueueStorage,
                                   const uint8_t ucQueueType,
                                   Queue_t * pxNewQueue )
{
10004896:	7179                	addi	sp,sp,-48
10004898:	d606                	sw	ra,44(sp)
1000489a:	d422                	sw	s0,40(sp)
1000489c:	1800                	addi	s0,sp,48
1000489e:	fea42623          	sw	a0,-20(s0)
100048a2:	feb42423          	sw	a1,-24(s0)
100048a6:	fec42223          	sw	a2,-28(s0)
100048aa:	87b6                	mv	a5,a3
100048ac:	fce42e23          	sw	a4,-36(s0)
100048b0:	fef401a3          	sb	a5,-29(s0)
    /* Remove compiler warnings about unused parameters should
     * configUSE_TRACE_FACILITY not be set to 1. */
    ( void ) ucQueueType;

    if( uxItemSize == ( UBaseType_t ) 0 )
100048b4:	fe842783          	lw	a5,-24(s0)
100048b8:	e799                	bnez	a5,100048c6 <.L16>
    {
        /* No RAM was allocated for the queue storage area, but PC head cannot
         * be set to NULL because NULL is used as a key to say the queue is used as
         * a mutex.  Therefore just set pcHead to point to the queue as a benign
         * value that is known to be within the memory map. */
        pxNewQueue->pcHead = ( int8_t * ) pxNewQueue;
100048ba:	fdc42783          	lw	a5,-36(s0)
100048be:	fdc42703          	lw	a4,-36(s0)
100048c2:	c398                	sw	a4,0(a5)
100048c4:	a031                	j	100048d0 <.L17>

100048c6 <.L16>:
    }
    else
    {
        /* Set the head to the start of the queue storage area. */
        pxNewQueue->pcHead = ( int8_t * ) pucQueueStorage;
100048c6:	fdc42783          	lw	a5,-36(s0)
100048ca:	fe442703          	lw	a4,-28(s0)
100048ce:	c398                	sw	a4,0(a5)

100048d0 <.L17>:
    }

    /* Initialise the queue members as described where the queue type is
     * defined. */
    pxNewQueue->uxLength = uxQueueLength;
100048d0:	fdc42783          	lw	a5,-36(s0)
100048d4:	fec42703          	lw	a4,-20(s0)
100048d8:	dfd8                	sw	a4,60(a5)
    pxNewQueue->uxItemSize = uxItemSize;
100048da:	fdc42783          	lw	a5,-36(s0)
100048de:	fe842703          	lw	a4,-24(s0)
100048e2:	c3b8                	sw	a4,64(a5)
    ( void ) xQueueGenericReset( pxNewQueue, pdTRUE );
100048e4:	4585                	li	a1,1
100048e6:	fdc42503          	lw	a0,-36(s0)
100048ea:	33c9                	jal	100046ac <xQueueGenericReset>

    #if ( configUSE_TRACE_FACILITY == 1 )
    {
        pxNewQueue->ucQueueType = ucQueueType;
100048ec:	fdc42783          	lw	a5,-36(s0)
100048f0:	fe344703          	lbu	a4,-29(s0)
100048f4:	04e78623          	sb	a4,76(a5)
        pxNewQueue->pxQueueSetContainer = NULL;
    }
    #endif /* configUSE_QUEUE_SETS */

    traceQUEUE_CREATE( pxNewQueue );
}
100048f8:	0001                	nop
100048fa:	50b2                	lw	ra,44(sp)
100048fc:	5422                	lw	s0,40(sp)
100048fe:	6145                	addi	sp,sp,48
10004900:	8082                	ret

10004902 <xQueueReceive>:
/*-----------------------------------------------------------*/

BaseType_t xQueueReceive( QueueHandle_t xQueue,
                          void * const pvBuffer,
                          TickType_t xTicksToWait )
{
10004902:	7139                	addi	sp,sp,-64
10004904:	de06                	sw	ra,60(sp)
10004906:	dc22                	sw	s0,56(sp)
10004908:	0080                	addi	s0,sp,64
1000490a:	fca42623          	sw	a0,-52(s0)
1000490e:	fcb42423          	sw	a1,-56(s0)
10004912:	fcc42223          	sw	a2,-60(s0)
    BaseType_t xEntryTimeSet = pdFALSE;
10004916:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
1000491a:	fcc42783          	lw	a5,-52(s0)
1000491e:	fef42423          	sw	a5,-24(s0)

10004922 <.L91>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
10004922:	30047073          	csrci	mstatus,8
10004926:	1000d7b7          	lui	a5,0x1000d
1000492a:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
1000492e:	00178713          	addi	a4,a5,1
10004932:	1000d7b7          	lui	a5,0x1000d
10004936:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>

1000493a <.LBB7>:
        {
            const UBaseType_t uxMessagesWaiting = pxQueue->uxMessagesWaiting;
1000493a:	fe842783          	lw	a5,-24(s0)
1000493e:	5f9c                	lw	a5,56(a5)
10004940:	fef42223          	sw	a5,-28(s0)

            /* Is there data in the queue now?  To be running the calling task
             * must be the highest priority task wanting to access the queue. */
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
10004944:	fe442783          	lw	a5,-28(s0)
10004948:	cfb1                	beqz	a5,100049a4 <.L77>
            {
                /* Data available, remove one item. */
                prvCopyDataFromQueue( pxQueue, pvBuffer );
1000494a:	fc842583          	lw	a1,-56(s0)
1000494e:	fe842503          	lw	a0,-24(s0)
10004952:	224d                	jal	10004af4 <prvCopyDataFromQueue>
                traceQUEUE_RECEIVE( pxQueue );
                pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting - ( UBaseType_t ) 1 );
10004954:	fe442783          	lw	a5,-28(s0)
10004958:	fff78713          	addi	a4,a5,-1
1000495c:	fe842783          	lw	a5,-24(s0)
10004960:	df98                	sw	a4,56(a5)

                /* There is now space in the queue, were any tasks waiting to
                 * post to the queue?  If so, unblock the highest priority waiting
                 * task. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004962:	fe842783          	lw	a5,-24(s0)
10004966:	4b9c                	lw	a5,16(a5)
10004968:	cb99                	beqz	a5,1000497e <.L78>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
1000496a:	fe842783          	lw	a5,-24(s0)
1000496e:	07c1                	addi	a5,a5,16
10004970:	853e                	mv	a0,a5
10004972:	e3dfe0ef          	jal	100037ae <xTaskRemoveFromEventList>
10004976:	87aa                	mv	a5,a0
10004978:	c399                	beqz	a5,1000497e <.L78>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
1000497a:	00000073          	ecall

1000497e <.L78>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                taskEXIT_CRITICAL();
1000497e:	1000d7b7          	lui	a5,0x1000d
10004982:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004986:	fff78713          	addi	a4,a5,-1
1000498a:	1000d7b7          	lui	a5,0x1000d
1000498e:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004992:	1000d7b7          	lui	a5,0x1000d
10004996:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
1000499a:	e399                	bnez	a5,100049a0 <.L79>
1000499c:	30046073          	csrsi	mstatus,8

100049a0 <.L79>:

                traceRETURN_xQueueReceive( pdPASS );

                return pdPASS;
100049a0:	4785                	li	a5,1
100049a2:	a2a1                	j	10004aea <.L92>

100049a4 <.L77>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
100049a4:	fc442783          	lw	a5,-60(s0)
100049a8:	e785                	bnez	a5,100049d0 <.L81>
                {
                    /* The queue was empty and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
100049aa:	1000d7b7          	lui	a5,0x1000d
100049ae:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
100049b2:	fff78713          	addi	a4,a5,-1
100049b6:	1000d7b7          	lui	a5,0x1000d
100049ba:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
100049be:	1000d7b7          	lui	a5,0x1000d
100049c2:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
100049c6:	e399                	bnez	a5,100049cc <.L82>
100049c8:	30046073          	csrsi	mstatus,8

100049cc <.L82>:

                    traceQUEUE_RECEIVE_FAILED( pxQueue );
                    traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                    return errQUEUE_EMPTY;
100049cc:	4781                	li	a5,0
100049ce:	aa31                	j	10004aea <.L92>

100049d0 <.L81>:
                }
                else if( xEntryTimeSet == pdFALSE )
100049d0:	fec42783          	lw	a5,-20(s0)
100049d4:	eb89                	bnez	a5,100049e6 <.L83>
                {
                    /* The queue was empty and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
100049d6:	fdc40793          	addi	a5,s0,-36
100049da:	853e                	mv	a0,a5
100049dc:	80eff0ef          	jal	100039ea <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
100049e0:	4785                	li	a5,1
100049e2:	fef42623          	sw	a5,-20(s0)

100049e6 <.L83>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
100049e6:	1000d7b7          	lui	a5,0x1000d
100049ea:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
100049ee:	fff78713          	addi	a4,a5,-1
100049f2:	1000d7b7          	lui	a5,0x1000d
100049f6:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
100049fa:	1000d7b7          	lui	a5,0x1000d
100049fe:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004a02:	e399                	bnez	a5,10004a08 <.L84>
10004a04:	30046073          	csrsi	mstatus,8

10004a08 <.L84>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
10004a08:	db6fe0ef          	jal	10002fbe <vTaskSuspendAll>
        prvLockQueue( pxQueue );
10004a0c:	30047073          	csrci	mstatus,8
10004a10:	1000d7b7          	lui	a5,0x1000d
10004a14:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004a18:	00178713          	addi	a4,a5,1
10004a1c:	1000d7b7          	lui	a5,0x1000d
10004a20:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004a24:	fe842783          	lw	a5,-24(s0)
10004a28:	0447c783          	lbu	a5,68(a5)
10004a2c:	01879713          	slli	a4,a5,0x18
10004a30:	8761                	srai	a4,a4,0x18
10004a32:	57fd                	li	a5,-1
10004a34:	00f71663          	bne	a4,a5,10004a40 <.L85>
10004a38:	fe842783          	lw	a5,-24(s0)
10004a3c:	04078223          	sb	zero,68(a5)

10004a40 <.L85>:
10004a40:	fe842783          	lw	a5,-24(s0)
10004a44:	0457c783          	lbu	a5,69(a5)
10004a48:	01879713          	slli	a4,a5,0x18
10004a4c:	8761                	srai	a4,a4,0x18
10004a4e:	57fd                	li	a5,-1
10004a50:	00f71663          	bne	a4,a5,10004a5c <.L86>
10004a54:	fe842783          	lw	a5,-24(s0)
10004a58:	040782a3          	sb	zero,69(a5)

10004a5c <.L86>:
10004a5c:	1000d7b7          	lui	a5,0x1000d
10004a60:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004a64:	fff78713          	addi	a4,a5,-1
10004a68:	1000d7b7          	lui	a5,0x1000d
10004a6c:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004a70:	1000d7b7          	lui	a5,0x1000d
10004a74:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004a78:	e399                	bnez	a5,10004a7e <.L87>
10004a7a:	30046073          	csrsi	mstatus,8

10004a7e <.L87>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10004a7e:	fc440713          	addi	a4,s0,-60
10004a82:	fdc40793          	addi	a5,s0,-36
10004a86:	85ba                	mv	a1,a4
10004a88:	853e                	mv	a0,a5
10004a8a:	f93fe0ef          	jal	10003a1c <xTaskCheckForTimeOut>
10004a8e:	87aa                	mv	a5,a0
10004a90:	e3a9                	bnez	a5,10004ad2 <.L88>
        {
            /* The timeout has not expired.  If the queue is still empty place
             * the task on the list of tasks waiting to receive from the queue. */
            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10004a92:	fe842503          	lw	a0,-24(s0)
10004a96:	2ac5                	jal	10004c86 <prvIsQueueEmpty>
10004a98:	87aa                	mv	a5,a0
10004a9a:	c795                	beqz	a5,10004ac6 <.L89>
            {
                traceBLOCKING_ON_QUEUE_RECEIVE( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait );
10004a9c:	fe842783          	lw	a5,-24(s0)
10004aa0:	02478793          	addi	a5,a5,36
10004aa4:	fc442703          	lw	a4,-60(s0)
10004aa8:	85ba                	mv	a1,a4
10004aaa:	853e                	mv	a0,a5
10004aac:	c2ffe0ef          	jal	100036da <vTaskPlaceOnEventList>
                prvUnlockQueue( pxQueue );
10004ab0:	fe842503          	lw	a0,-24(s0)
10004ab4:	206d                	jal	10004b5e <prvUnlockQueue>

                if( xTaskResumeAll() == pdFALSE )
10004ab6:	d2efe0ef          	jal	10002fe4 <xTaskResumeAll>
10004aba:	87aa                	mv	a5,a0
10004abc:	e60793e3          	bnez	a5,10004922 <.L91>
                {
                    taskYIELD_WITHIN_API();
10004ac0:	00000073          	ecall
10004ac4:	bdb9                	j	10004922 <.L91>

10004ac6 <.L89>:
            }
            else
            {
                /* The queue contains data again.  Loop back to try and read the
                 * data. */
                prvUnlockQueue( pxQueue );
10004ac6:	fe842503          	lw	a0,-24(s0)
10004aca:	2851                	jal	10004b5e <prvUnlockQueue>
                ( void ) xTaskResumeAll();
10004acc:	d18fe0ef          	jal	10002fe4 <xTaskResumeAll>
10004ad0:	bd89                	j	10004922 <.L91>

10004ad2 <.L88>:
        }
        else
        {
            /* Timed out.  If there is no data in the queue exit, otherwise loop
             * back and attempt to read the data. */
            prvUnlockQueue( pxQueue );
10004ad2:	fe842503          	lw	a0,-24(s0)
10004ad6:	2061                	jal	10004b5e <prvUnlockQueue>
            ( void ) xTaskResumeAll();
10004ad8:	d0cfe0ef          	jal	10002fe4 <xTaskResumeAll>

            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10004adc:	fe842503          	lw	a0,-24(s0)
10004ae0:	225d                	jal	10004c86 <prvIsQueueEmpty>
10004ae2:	87aa                	mv	a5,a0
10004ae4:	e2078fe3          	beqz	a5,10004922 <.L91>
            {
                traceQUEUE_RECEIVE_FAILED( pxQueue );
                traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                return errQUEUE_EMPTY;
10004ae8:	4781                	li	a5,0

10004aea <.L92>:
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
    }
}
10004aea:	853e                	mv	a0,a5
10004aec:	50f2                	lw	ra,60(sp)
10004aee:	5462                	lw	s0,56(sp)
10004af0:	6121                	addi	sp,sp,64
10004af2:	8082                	ret

10004af4 <prvCopyDataFromQueue>:
}
/*-----------------------------------------------------------*/

static void prvCopyDataFromQueue( Queue_t * const pxQueue,
                                  void * const pvBuffer )
{
10004af4:	1101                	addi	sp,sp,-32
10004af6:	ce06                	sw	ra,28(sp)
10004af8:	cc22                	sw	s0,24(sp)
10004afa:	1000                	addi	s0,sp,32
10004afc:	fea42623          	sw	a0,-20(s0)
10004b00:	feb42423          	sw	a1,-24(s0)
    if( pxQueue->uxItemSize != ( UBaseType_t ) 0 )
10004b04:	fec42783          	lw	a5,-20(s0)
10004b08:	43bc                	lw	a5,64(a5)
10004b0a:	c7a9                	beqz	a5,10004b54 <.L171>
    {
        pxQueue->u.xQueue.pcReadFrom += pxQueue->uxItemSize;
10004b0c:	fec42783          	lw	a5,-20(s0)
10004b10:	47d8                	lw	a4,12(a5)
10004b12:	fec42783          	lw	a5,-20(s0)
10004b16:	43bc                	lw	a5,64(a5)
10004b18:	973e                	add	a4,a4,a5
10004b1a:	fec42783          	lw	a5,-20(s0)
10004b1e:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom >= pxQueue->u.xQueue.pcTail )
10004b20:	fec42783          	lw	a5,-20(s0)
10004b24:	47d8                	lw	a4,12(a5)
10004b26:	fec42783          	lw	a5,-20(s0)
10004b2a:	479c                	lw	a5,8(a5)
10004b2c:	00f76863          	bltu	a4,a5,10004b3c <.L170>
        {
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead;
10004b30:	fec42783          	lw	a5,-20(s0)
10004b34:	4398                	lw	a4,0(a5)
10004b36:	fec42783          	lw	a5,-20(s0)
10004b3a:	c7d8                	sw	a4,12(a5)

10004b3c <.L170>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        ( void ) memcpy( ( void * ) pvBuffer, ( void * ) pxQueue->u.xQueue.pcReadFrom, ( size_t ) pxQueue->uxItemSize );
10004b3c:	fec42783          	lw	a5,-20(s0)
10004b40:	47d8                	lw	a4,12(a5)
10004b42:	fec42783          	lw	a5,-20(s0)
10004b46:	43bc                	lw	a5,64(a5)
10004b48:	863e                	mv	a2,a5
10004b4a:	85ba                	mv	a1,a4
10004b4c:	fe842503          	lw	a0,-24(s0)
10004b50:	652040ef          	jal	100091a2 <memcpy>

10004b54 <.L171>:
    }
}
10004b54:	0001                	nop
10004b56:	40f2                	lw	ra,28(sp)
10004b58:	4462                	lw	s0,24(sp)
10004b5a:	6105                	addi	sp,sp,32
10004b5c:	8082                	ret

10004b5e <prvUnlockQueue>:
/*-----------------------------------------------------------*/

static void prvUnlockQueue( Queue_t * const pxQueue )
{
10004b5e:	7179                	addi	sp,sp,-48
10004b60:	d606                	sw	ra,44(sp)
10004b62:	d422                	sw	s0,40(sp)
10004b64:	1800                	addi	s0,sp,48
10004b66:	fca42e23          	sw	a0,-36(s0)

    /* The lock counts contains the number of extra data items placed or
     * removed from the queue while the queue was locked.  When a queue is
     * locked items can be added or removed, but the event lists cannot be
     * updated. */
    taskENTER_CRITICAL();
10004b6a:	30047073          	csrci	mstatus,8
10004b6e:	1000d7b7          	lui	a5,0x1000d
10004b72:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004b76:	00178713          	addi	a4,a5,1
10004b7a:	1000d7b7          	lui	a5,0x1000d
10004b7e:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>

10004b82 <.LBB14>:
    {
        int8_t cTxLock = pxQueue->cTxLock;
10004b82:	fdc42783          	lw	a5,-36(s0)
10004b86:	0457c783          	lbu	a5,69(a5)
10004b8a:	fef407a3          	sb	a5,-17(s0)

        /* See if data was added to the queue while it was locked. */
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004b8e:	a03d                	j	10004bbc <.L173>

10004b90 <.L177>:
            }
            #else /* configUSE_QUEUE_SETS */
            {
                /* Tasks that are removed from the event list will get added to
                 * the pending ready list as the scheduler is still suspended. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
10004b90:	fdc42783          	lw	a5,-36(s0)
10004b94:	53dc                	lw	a5,36(a5)
10004b96:	cb85                	beqz	a5,10004bc6 <.L185>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
10004b98:	fdc42783          	lw	a5,-36(s0)
10004b9c:	02478793          	addi	a5,a5,36
10004ba0:	853e                	mv	a0,a5
10004ba2:	c0dfe0ef          	jal	100037ae <xTaskRemoveFromEventList>
10004ba6:	87aa                	mv	a5,a0
10004ba8:	c399                	beqz	a5,10004bae <.L175>
                    {
                        /* The task waiting has a higher priority so record that
                         * a context switch is required. */
                        vTaskMissedYield();
10004baa:	f87fe0ef          	jal	10003b30 <vTaskMissedYield>

10004bae <.L175>:
                    break;
                }
            }
            #endif /* configUSE_QUEUE_SETS */

            --cTxLock;
10004bae:	fef44783          	lbu	a5,-17(s0)
10004bb2:	17fd                	addi	a5,a5,-1
10004bb4:	0ff7f793          	zext.b	a5,a5
10004bb8:	fef407a3          	sb	a5,-17(s0)

10004bbc <.L173>:
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004bbc:	fef40783          	lb	a5,-17(s0)
10004bc0:	fcf048e3          	bgtz	a5,10004b90 <.L177>
10004bc4:	a011                	j	10004bc8 <.L176>

10004bc6 <.L185>:
                    break;
10004bc6:	0001                	nop

10004bc8 <.L176>:
        }

        pxQueue->cTxLock = queueUNLOCKED;
10004bc8:	fdc42783          	lw	a5,-36(s0)
10004bcc:	577d                	li	a4,-1
10004bce:	04e782a3          	sb	a4,69(a5)

10004bd2 <.LBE14>:
    }
    taskEXIT_CRITICAL();
10004bd2:	1000d7b7          	lui	a5,0x1000d
10004bd6:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004bda:	fff78713          	addi	a4,a5,-1
10004bde:	1000d7b7          	lui	a5,0x1000d
10004be2:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004be6:	1000d7b7          	lui	a5,0x1000d
10004bea:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004bee:	e399                	bnez	a5,10004bf4 <.L178>
10004bf0:	30046073          	csrsi	mstatus,8

10004bf4 <.L178>:

    /* Do the same for the Rx lock. */
    taskENTER_CRITICAL();
10004bf4:	30047073          	csrci	mstatus,8
10004bf8:	1000d7b7          	lui	a5,0x1000d
10004bfc:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004c00:	00178713          	addi	a4,a5,1
10004c04:	1000d7b7          	lui	a5,0x1000d
10004c08:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>

10004c0c <.LBB15>:
    {
        int8_t cRxLock = pxQueue->cRxLock;
10004c0c:	fdc42783          	lw	a5,-36(s0)
10004c10:	0447c783          	lbu	a5,68(a5)
10004c14:	fef40723          	sb	a5,-18(s0)

        while( cRxLock > queueLOCKED_UNMODIFIED )
10004c18:	a035                	j	10004c44 <.L179>

10004c1a <.L183>:
        {
            if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004c1a:	fdc42783          	lw	a5,-36(s0)
10004c1e:	4b9c                	lw	a5,16(a5)
10004c20:	c79d                	beqz	a5,10004c4e <.L186>
            {
                if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10004c22:	fdc42783          	lw	a5,-36(s0)
10004c26:	07c1                	addi	a5,a5,16
10004c28:	853e                	mv	a0,a5
10004c2a:	b85fe0ef          	jal	100037ae <xTaskRemoveFromEventList>
10004c2e:	87aa                	mv	a5,a0
10004c30:	c399                	beqz	a5,10004c36 <.L181>
                {
                    vTaskMissedYield();
10004c32:	efffe0ef          	jal	10003b30 <vTaskMissedYield>

10004c36 <.L181>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                --cRxLock;
10004c36:	fee44783          	lbu	a5,-18(s0)
10004c3a:	17fd                	addi	a5,a5,-1
10004c3c:	0ff7f793          	zext.b	a5,a5
10004c40:	fef40723          	sb	a5,-18(s0)

10004c44 <.L179>:
        while( cRxLock > queueLOCKED_UNMODIFIED )
10004c44:	fee40783          	lb	a5,-18(s0)
10004c48:	fcf049e3          	bgtz	a5,10004c1a <.L183>
10004c4c:	a011                	j	10004c50 <.L182>

10004c4e <.L186>:
            }
            else
            {
                break;
10004c4e:	0001                	nop

10004c50 <.L182>:
            }
        }

        pxQueue->cRxLock = queueUNLOCKED;
10004c50:	fdc42783          	lw	a5,-36(s0)
10004c54:	577d                	li	a4,-1
10004c56:	04e78223          	sb	a4,68(a5)

10004c5a <.LBE15>:
    }
    taskEXIT_CRITICAL();
10004c5a:	1000d7b7          	lui	a5,0x1000d
10004c5e:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004c62:	fff78713          	addi	a4,a5,-1
10004c66:	1000d7b7          	lui	a5,0x1000d
10004c6a:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004c6e:	1000d7b7          	lui	a5,0x1000d
10004c72:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004c76:	e399                	bnez	a5,10004c7c <.L187>
10004c78:	30046073          	csrsi	mstatus,8

10004c7c <.L187>:
}
10004c7c:	0001                	nop
10004c7e:	50b2                	lw	ra,44(sp)
10004c80:	5422                	lw	s0,40(sp)
10004c82:	6145                	addi	sp,sp,48
10004c84:	8082                	ret

10004c86 <prvIsQueueEmpty>:
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueEmpty( const Queue_t * pxQueue )
{
10004c86:	7179                	addi	sp,sp,-48
10004c88:	d606                	sw	ra,44(sp)
10004c8a:	d422                	sw	s0,40(sp)
10004c8c:	1800                	addi	s0,sp,48
10004c8e:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
10004c92:	30047073          	csrci	mstatus,8
10004c96:	1000d7b7          	lui	a5,0x1000d
10004c9a:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004c9e:	00178713          	addi	a4,a5,1
10004ca2:	1000d7b7          	lui	a5,0x1000d
10004ca6:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0 )
10004caa:	fdc42783          	lw	a5,-36(s0)
10004cae:	5f9c                	lw	a5,56(a5)
10004cb0:	e789                	bnez	a5,10004cba <.L189>
        {
            xReturn = pdTRUE;
10004cb2:	4785                	li	a5,1
10004cb4:	fef42623          	sw	a5,-20(s0)
10004cb8:	a019                	j	10004cbe <.L190>

10004cba <.L189>:
        }
        else
        {
            xReturn = pdFALSE;
10004cba:	fe042623          	sw	zero,-20(s0)

10004cbe <.L190>:
        }
    }
    taskEXIT_CRITICAL();
10004cbe:	1000d7b7          	lui	a5,0x1000d
10004cc2:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004cc6:	fff78713          	addi	a4,a5,-1
10004cca:	1000d7b7          	lui	a5,0x1000d
10004cce:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004cd2:	1000d7b7          	lui	a5,0x1000d
10004cd6:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004cda:	e399                	bnez	a5,10004ce0 <.L191>
10004cdc:	30046073          	csrsi	mstatus,8

10004ce0 <.L191>:

    return xReturn;
10004ce0:	fec42783          	lw	a5,-20(s0)
}
10004ce4:	853e                	mv	a0,a5
10004ce6:	50b2                	lw	ra,44(sp)
10004ce8:	5422                	lw	s0,40(sp)
10004cea:	6145                	addi	sp,sp,48
10004cec:	8082                	ret

10004cee <vQueueAddToRegistry>:

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueAddToRegistry( QueueHandle_t xQueue,
                              const char * pcQueueName )
    {
10004cee:	7179                	addi	sp,sp,-48
10004cf0:	d606                	sw	ra,44(sp)
10004cf2:	d422                	sw	s0,40(sp)
10004cf4:	1800                	addi	s0,sp,48
10004cf6:	fca42e23          	sw	a0,-36(s0)
10004cfa:	fcb42c23          	sw	a1,-40(s0)
        UBaseType_t ux;
        QueueRegistryItem_t * pxEntryToWrite = NULL;
10004cfe:	fe042423          	sw	zero,-24(s0)

        traceENTER_vQueueAddToRegistry( xQueue, pcQueueName );

        configASSERT( xQueue );

        if( pcQueueName != NULL )
10004d02:	fd842783          	lw	a5,-40(s0)
10004d06:	cfbd                	beqz	a5,10004d84 <.L207>
        {
            /* See if there is an empty space in the registry.  A NULL name denotes
             * a free slot. */
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10004d08:	fe042623          	sw	zero,-20(s0)
10004d0c:	a0bd                	j	10004d7a <.L208>

10004d0e <.L211>:
            {
                /* Replace an existing entry if the queue is already in the registry. */
                if( xQueue == xQueueRegistry[ ux ].xHandle )
10004d0e:	1001c7b7          	lui	a5,0x1001c
10004d12:	65078713          	addi	a4,a5,1616 # 1001c650 <xQueueRegistry>
10004d16:	fec42783          	lw	a5,-20(s0)
10004d1a:	078e                	slli	a5,a5,0x3
10004d1c:	97ba                	add	a5,a5,a4
10004d1e:	43dc                	lw	a5,4(a5)
10004d20:	fdc42703          	lw	a4,-36(s0)
10004d24:	00f71e63          	bne	a4,a5,10004d40 <.L209>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10004d28:	fec42783          	lw	a5,-20(s0)
10004d2c:	00379713          	slli	a4,a5,0x3
10004d30:	1001c7b7          	lui	a5,0x1001c
10004d34:	65078793          	addi	a5,a5,1616 # 1001c650 <xQueueRegistry>
10004d38:	97ba                	add	a5,a5,a4
10004d3a:	fef42423          	sw	a5,-24(s0)
                    break;
10004d3e:	a099                	j	10004d84 <.L207>

10004d40 <.L209>:
                }
                /* Otherwise, store in the next empty location */
                else if( ( pxEntryToWrite == NULL ) && ( xQueueRegistry[ ux ].pcQueueName == NULL ) )
10004d40:	fe842783          	lw	a5,-24(s0)
10004d44:	e795                	bnez	a5,10004d70 <.L210>
10004d46:	1001c7b7          	lui	a5,0x1001c
10004d4a:	65078713          	addi	a4,a5,1616 # 1001c650 <xQueueRegistry>
10004d4e:	fec42783          	lw	a5,-20(s0)
10004d52:	078e                	slli	a5,a5,0x3
10004d54:	97ba                	add	a5,a5,a4
10004d56:	439c                	lw	a5,0(a5)
10004d58:	ef81                	bnez	a5,10004d70 <.L210>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10004d5a:	fec42783          	lw	a5,-20(s0)
10004d5e:	00379713          	slli	a4,a5,0x3
10004d62:	1001c7b7          	lui	a5,0x1001c
10004d66:	65078793          	addi	a5,a5,1616 # 1001c650 <xQueueRegistry>
10004d6a:	97ba                	add	a5,a5,a4
10004d6c:	fef42423          	sw	a5,-24(s0)

10004d70 <.L210>:
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10004d70:	fec42783          	lw	a5,-20(s0)
10004d74:	0785                	addi	a5,a5,1
10004d76:	fef42623          	sw	a5,-20(s0)

10004d7a <.L208>:
10004d7a:	fec42703          	lw	a4,-20(s0)
10004d7e:	479d                	li	a5,7
10004d80:	f8e7f7e3          	bgeu	a5,a4,10004d0e <.L211>

10004d84 <.L207>:
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }

        if( pxEntryToWrite != NULL )
10004d84:	fe842783          	lw	a5,-24(s0)
10004d88:	cb99                	beqz	a5,10004d9e <.L213>
        {
            /* Store the information on this queue. */
            pxEntryToWrite->pcQueueName = pcQueueName;
10004d8a:	fe842783          	lw	a5,-24(s0)
10004d8e:	fd842703          	lw	a4,-40(s0)
10004d92:	c398                	sw	a4,0(a5)
            pxEntryToWrite->xHandle = xQueue;
10004d94:	fe842783          	lw	a5,-24(s0)
10004d98:	fdc42703          	lw	a4,-36(s0)
10004d9c:	c3d8                	sw	a4,4(a5)

10004d9e <.L213>:

            traceQUEUE_REGISTRY_ADD( xQueue, pcQueueName );
        }

        traceRETURN_vQueueAddToRegistry();
    }
10004d9e:	0001                	nop
10004da0:	50b2                	lw	ra,44(sp)
10004da2:	5422                	lw	s0,40(sp)
10004da4:	6145                	addi	sp,sp,48
10004da6:	8082                	ret

10004da8 <vQueueWaitForMessageRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vQueueWaitForMessageRestricted( QueueHandle_t xQueue,
                                         TickType_t xTicksToWait,
                                         const BaseType_t xWaitIndefinitely )
    {
10004da8:	7179                	addi	sp,sp,-48
10004daa:	d606                	sw	ra,44(sp)
10004dac:	d422                	sw	s0,40(sp)
10004dae:	1800                	addi	s0,sp,48
10004db0:	fca42e23          	sw	a0,-36(s0)
10004db4:	fcb42c23          	sw	a1,-40(s0)
10004db8:	fcc42a23          	sw	a2,-44(s0)
        Queue_t * const pxQueue = xQueue;
10004dbc:	fdc42783          	lw	a5,-36(s0)
10004dc0:	fef42623          	sw	a5,-20(s0)
         *  will not actually cause the task to block, just place it on a blocked
         *  list.  It will not block until the scheduler is unlocked - at which
         *  time a yield will be performed.  If an item is added to the queue while
         *  the queue is locked, and the calling task blocks on the queue, then the
         *  calling task will be immediately unblocked when the queue is unlocked. */
        prvLockQueue( pxQueue );
10004dc4:	30047073          	csrci	mstatus,8
10004dc8:	1000d7b7          	lui	a5,0x1000d
10004dcc:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004dd0:	00178713          	addi	a4,a5,1
10004dd4:	1000d7b7          	lui	a5,0x1000d
10004dd8:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004ddc:	fec42783          	lw	a5,-20(s0)
10004de0:	0447c783          	lbu	a5,68(a5)
10004de4:	01879713          	slli	a4,a5,0x18
10004de8:	8761                	srai	a4,a4,0x18
10004dea:	57fd                	li	a5,-1
10004dec:	00f71663          	bne	a4,a5,10004df8 <.L226>
10004df0:	fec42783          	lw	a5,-20(s0)
10004df4:	04078223          	sb	zero,68(a5)

10004df8 <.L226>:
10004df8:	fec42783          	lw	a5,-20(s0)
10004dfc:	0457c783          	lbu	a5,69(a5)
10004e00:	01879713          	slli	a4,a5,0x18
10004e04:	8761                	srai	a4,a4,0x18
10004e06:	57fd                	li	a5,-1
10004e08:	00f71663          	bne	a4,a5,10004e14 <.L227>
10004e0c:	fec42783          	lw	a5,-20(s0)
10004e10:	040782a3          	sb	zero,69(a5)

10004e14 <.L227>:
10004e14:	1000d7b7          	lui	a5,0x1000d
10004e18:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004e1c:	fff78713          	addi	a4,a5,-1
10004e20:	1000d7b7          	lui	a5,0x1000d
10004e24:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
10004e28:	1000d7b7          	lui	a5,0x1000d
10004e2c:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10004e30:	e399                	bnez	a5,10004e36 <.L228>
10004e32:	30046073          	csrsi	mstatus,8

10004e36 <.L228>:

        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0U )
10004e36:	fec42783          	lw	a5,-20(s0)
10004e3a:	5f9c                	lw	a5,56(a5)
10004e3c:	ef81                	bnez	a5,10004e54 <.L229>
        {
            /* There is nothing in the queue, block for the specified period. */
            vTaskPlaceOnEventListRestricted( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait, xWaitIndefinitely );
10004e3e:	fec42783          	lw	a5,-20(s0)
10004e42:	02478793          	addi	a5,a5,36
10004e46:	fd442603          	lw	a2,-44(s0)
10004e4a:	fd842583          	lw	a1,-40(s0)
10004e4e:	853e                	mv	a0,a5
10004e50:	8c1fe0ef          	jal	10003710 <vTaskPlaceOnEventListRestricted>

10004e54 <.L229>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        prvUnlockQueue( pxQueue );
10004e54:	fec42503          	lw	a0,-20(s0)
10004e58:	3319                	jal	10004b5e <prvUnlockQueue>

        traceRETURN_vQueueWaitForMessageRestricted();
    }
10004e5a:	0001                	nop
10004e5c:	50b2                	lw	ra,44(sp)
10004e5e:	5422                	lw	s0,40(sp)
10004e60:	6145                	addi	sp,sp,48
10004e62:	8082                	ret

10004e64 <vPortSetupTimerInterrupt>:
/*-----------------------------------------------------------*/

#if ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 )

    void vPortSetupTimerInterrupt( void )
    {
10004e64:	7179                	addi	sp,sp,-48
10004e66:	d606                	sw	ra,44(sp)
10004e68:	d422                	sw	s0,40(sp)
10004e6a:	1800                	addi	s0,sp,48
        uint32_t ulCurrentTimeHigh, ulCurrentTimeLow;
        volatile uint32_t * const pulTimeHigh = ( volatile uint32_t * const ) ( ( configMTIME_BASE_ADDRESS ) + 4UL ); /* 8-byte type so high 32-bit word is 4 bytes up. */
10004e6c:	80001f37          	lui	t5,0x80001
10004e70:	0f11                	addi	t5,t5,4 # 80001004 <__sstack+0x6ff01004>
10004e72:	ffe42623          	sw	t5,-20(s0)
        volatile uint32_t * const pulTimeLow = ( volatile uint32_t * const ) ( configMTIME_BASE_ADDRESS );
10004e76:	80001f37          	lui	t5,0x80001
10004e7a:	ffe42423          	sw	t5,-24(s0)
        volatile uint32_t ulHartId;

        __asm volatile ( "csrr %0, mhartid" : "=r" ( ulHartId ) );
10004e7e:	f1402f73          	csrr	t5,mhartid
10004e82:	fde42e23          	sw	t5,-36(s0)

        pullMachineTimerCompareRegister = ( volatile uint64_t * ) ( ullMachineTimerCompareRegisterBase + ( ulHartId * sizeof( uint64_t ) ) );
10004e86:	fdc42f03          	lw	t5,-36(s0)
10004e8a:	003f1f93          	slli	t6,t5,0x3
10004e8e:	80001f37          	lui	t5,0x80001
10004e92:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ff01008>
10004e94:	9f7e                	add	t5,t5,t6
10004e96:	8ffa                	mv	t6,t5
10004e98:	10020f37          	lui	t5,0x10020
10004e9c:	69ff2c23          	sw	t6,1688(t5) # 10020698 <pullMachineTimerCompareRegister>

10004ea0 <.L2>:

        do
        {
            ulCurrentTimeHigh = *pulTimeHigh;
10004ea0:	fec42f03          	lw	t5,-20(s0)
10004ea4:	000f2f03          	lw	t5,0(t5)
10004ea8:	ffe42223          	sw	t5,-28(s0)
            ulCurrentTimeLow = *pulTimeLow;
10004eac:	fe842f03          	lw	t5,-24(s0)
10004eb0:	000f2f03          	lw	t5,0(t5)
10004eb4:	ffe42023          	sw	t5,-32(s0)
        } while( ulCurrentTimeHigh != *pulTimeHigh );
10004eb8:	fec42f03          	lw	t5,-20(s0)
10004ebc:	000f2f03          	lw	t5,0(t5)
10004ec0:	fe442f83          	lw	t6,-28(s0)
10004ec4:	fdef9ee3          	bne	t6,t5,10004ea0 <.L2>

        ullNextTime = ( uint64_t ) ulCurrentTimeHigh;
10004ec8:	fe442f03          	lw	t5,-28(s0)
10004ecc:	8e7a                	mv	t3,t5
10004ece:	4e81                	li	t4,0
10004ed0:	10020f37          	lui	t5,0x10020
10004ed4:	69cf2823          	sw	t3,1680(t5) # 10020690 <ullNextTime>
10004ed8:	69df2a23          	sw	t4,1684(t5)
        ullNextTime <<= 32ULL; /* High 4-byte word is 32-bits up. */
10004edc:	10020e37          	lui	t3,0x10020
10004ee0:	694e2e83          	lw	t4,1684(t3) # 10020694 <ullNextTime+0x4>
10004ee4:	690e2e03          	lw	t3,1680(t3)
10004ee8:	000e1393          	slli	t2,t3,0x0
10004eec:	4301                	li	t1,0
10004eee:	10020e37          	lui	t3,0x10020
10004ef2:	686e2823          	sw	t1,1680(t3) # 10020690 <ullNextTime>
10004ef6:	687e2a23          	sw	t2,1684(t3)
        ullNextTime |= ( uint64_t ) ulCurrentTimeLow;
10004efa:	fe042303          	lw	t1,-32(s0)
10004efe:	871a                	mv	a4,t1
10004f00:	4781                	li	a5,0
10004f02:	10020337          	lui	t1,0x10020
10004f06:	69432383          	lw	t2,1684(t1) # 10020694 <ullNextTime+0x4>
10004f0a:	69032303          	lw	t1,1680(t1)
10004f0e:	00676833          	or	a6,a4,t1
10004f12:	0077e8b3          	or	a7,a5,t2
10004f16:	100207b7          	lui	a5,0x10020
10004f1a:	6907a823          	sw	a6,1680(a5) # 10020690 <ullNextTime>
10004f1e:	6917aa23          	sw	a7,1684(a5)
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10004f22:	6789                	lui	a5,0x2
10004f24:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x18b>
10004f28:	853e                	mv	a0,a5
10004f2a:	4581                	li	a1,0
10004f2c:	100207b7          	lui	a5,0x10020
10004f30:	6907a803          	lw	a6,1680(a5) # 10020690 <ullNextTime>
10004f34:	6947a883          	lw	a7,1684(a5)
10004f38:	01050733          	add	a4,a0,a6
10004f3c:	833a                	mv	t1,a4
10004f3e:	00a33333          	sltu	t1,t1,a0
10004f42:	011587b3          	add	a5,a1,a7
10004f46:	00f305b3          	add	a1,t1,a5
10004f4a:	87ae                	mv	a5,a1
10004f4c:	100205b7          	lui	a1,0x10020
10004f50:	68e5a823          	sw	a4,1680(a1) # 10020690 <ullNextTime>
10004f54:	68f5aa23          	sw	a5,1684(a1)
        *pullMachineTimerCompareRegister = ullNextTime;
10004f58:	100207b7          	lui	a5,0x10020
10004f5c:	6987a583          	lw	a1,1688(a5) # 10020698 <pullMachineTimerCompareRegister>
10004f60:	100207b7          	lui	a5,0x10020
10004f64:	6907a703          	lw	a4,1680(a5) # 10020690 <ullNextTime>
10004f68:	6947a783          	lw	a5,1684(a5)
10004f6c:	c198                	sw	a4,0(a1)
10004f6e:	c1dc                	sw	a5,4(a1)

        /* Prepare the time to use after the next tick interrupt. */
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10004f70:	6789                	lui	a5,0x2
10004f72:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x18b>
10004f76:	863e                	mv	a2,a5
10004f78:	4681                	li	a3,0
10004f7a:	100207b7          	lui	a5,0x10020
10004f7e:	6907a503          	lw	a0,1680(a5) # 10020690 <ullNextTime>
10004f82:	6947a583          	lw	a1,1684(a5)
10004f86:	00a60733          	add	a4,a2,a0
10004f8a:	883a                	mv	a6,a4
10004f8c:	00c83833          	sltu	a6,a6,a2
10004f90:	00b687b3          	add	a5,a3,a1
10004f94:	00f806b3          	add	a3,a6,a5
10004f98:	87b6                	mv	a5,a3
10004f9a:	100206b7          	lui	a3,0x10020
10004f9e:	68e6a823          	sw	a4,1680(a3) # 10020690 <ullNextTime>
10004fa2:	68f6aa23          	sw	a5,1684(a3)
    }
10004fa6:	0001                	nop
10004fa8:	50b2                	lw	ra,44(sp)
10004faa:	5422                	lw	s0,40(sp)
10004fac:	6145                	addi	sp,sp,48
10004fae:	8082                	ret

10004fb0 <xPortStartScheduler>:

#endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIME_BASE_ADDRESS != 0 ) */
/*-----------------------------------------------------------*/

BaseType_t xPortStartScheduler( void )
{
10004fb0:	1141                	addi	sp,sp,-16
10004fb2:	c606                	sw	ra,12(sp)
10004fb4:	c422                	sw	s0,8(sp)
10004fb6:	0800                	addi	s0,sp,16
    #endif /* configASSERT_DEFINED */

    /* If there is a CLINT then it is ok to use the default implementation
     * in this file, otherwise vPortSetupTimerInterrupt() must be implemented to
     * configure whichever clock is to be used to generate the tick interrupt. */
    vPortSetupTimerInterrupt();
10004fb8:	3575                	jal	10004e64 <vPortSetupTimerInterrupt>
    #if ( ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) )
    {
        /* Enable mtime and external interrupts.  1<<7 for timer interrupt,
         * 1<<11 for external interrupt.  _RB_ What happens here when mtime is
         * not present as with pulpino? */
        __asm volatile ( "csrs mie, %0" ::"r" ( 0x880 ) );
10004fba:	6785                	lui	a5,0x1
10004fbc:	88078793          	addi	a5,a5,-1920 # 880 <.Lline_table_start0+0xcf>
10004fc0:	3047a073          	csrs	mie,a5
    }
    #endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) */

    xPortStartFirstTask();
10004fc4:	806fd0ef          	jal	10001fca <xPortStartFirstTask>

    /* Should not get here as after calling xPortStartFirstTask() only tasks
     * should be executing. */
    return pdFAIL;
10004fc8:	4781                	li	a5,0
}
10004fca:	853e                	mv	a0,a5
10004fcc:	40b2                	lw	ra,12(sp)
10004fce:	4422                	lw	s0,8(sp)
10004fd0:	0141                	addi	sp,sp,16
10004fd2:	8082                	ret

10004fd4 <freertos_rs_vTaskStartScheduler>:
// Just for testing
void freertos_rs_invoke_configASSERT() {
	configASSERT(0);
}

void freertos_rs_vTaskStartScheduler() {
10004fd4:	1141                	addi	sp,sp,-16
10004fd6:	c606                	sw	ra,12(sp)
10004fd8:	c422                	sw	s0,8(sp)
10004fda:	0800                	addi	s0,sp,16
	vTaskStartScheduler();
10004fdc:	f83fd0ef          	jal	10002f5e <vTaskStartScheduler>
}
10004fe0:	0001                	nop
10004fe2:	40b2                	lw	ra,12(sp)
10004fe4:	4422                	lw	s0,8(sp)
10004fe6:	0141                	addi	sp,sp,16
10004fe8:	8082                	ret

10004fea <freertos_rs_pvPortMalloc>:

BaseType_t freertos_rt_xTaskGetSchedulerState(void) {
	return xTaskGetSchedulerState();
}

void *freertos_rs_pvPortMalloc(size_t xWantedSize) {
10004fea:	1101                	addi	sp,sp,-32
10004fec:	ce06                	sw	ra,28(sp)
10004fee:	cc22                	sw	s0,24(sp)
10004ff0:	1000                	addi	s0,sp,32
10004ff2:	fea42623          	sw	a0,-20(s0)
	return pvPortMalloc(xWantedSize);
10004ff6:	fec42503          	lw	a0,-20(s0)
10004ffa:	c28fd0ef          	jal	10002422 <pvPortMalloc>
10004ffe:	87aa                	mv	a5,a0
}
10005000:	853e                	mv	a0,a5
10005002:	40f2                	lw	ra,28(sp)
10005004:	4462                	lw	s0,24(sp)
10005006:	6105                	addi	sp,sp,32
10005008:	8082                	ret

1000500a <freertos_rs_vPortFree>:

void freertos_rs_vPortFree(void *pv) {
1000500a:	1101                	addi	sp,sp,-32
1000500c:	ce06                	sw	ra,28(sp)
1000500e:	cc22                	sw	s0,24(sp)
10005010:	1000                	addi	s0,sp,32
10005012:	fea42623          	sw	a0,-20(s0)
	vPortFree(pv);
10005016:	fec42503          	lw	a0,-20(s0)
1000501a:	dfefd0ef          	jal	10002618 <vPortFree>
}
1000501e:	0001                	nop
10005020:	40f2                	lw	ra,28(sp)
10005022:	4462                	lw	s0,24(sp)
10005024:	6105                	addi	sp,sp,32
10005026:	8082                	ret

10005028 <freertos_rs_spawn_task>:

	return 1;
}


UBaseType_t freertos_rs_spawn_task(TaskFunction_t entry_point, void* pvParameters, const char * const name, uint8_t name_len, uint16_t stack_size, UBaseType_t priority, TaskHandle_t* task_handle) {
10005028:	715d                	addi	sp,sp,-80
1000502a:	c686                	sw	ra,76(sp)
1000502c:	c4a2                	sw	s0,72(sp)
1000502e:	0880                	addi	s0,sp,80
10005030:	fca42623          	sw	a0,-52(s0)
10005034:	fcb42423          	sw	a1,-56(s0)
10005038:	fcc42223          	sw	a2,-60(s0)
1000503c:	faf42e23          	sw	a5,-68(s0)
10005040:	fb042c23          	sw	a6,-72(s0)
10005044:	87b6                	mv	a5,a3
10005046:	fcf401a3          	sb	a5,-61(s0)
1000504a:	87ba                	mv	a5,a4
1000504c:	fcf41023          	sh	a5,-64(s0)
	char c_name[configMAX_TASK_NAME_LEN] = {0};
10005050:	fc042c23          	sw	zero,-40(s0)
10005054:	fc042e23          	sw	zero,-36(s0)
10005058:	fe042023          	sw	zero,-32(s0)
1000505c:	fe042223          	sw	zero,-28(s0)

10005060 <.LBB2>:
	for (int i = 0; i < name_len; i++) {
10005060:	fe042623          	sw	zero,-20(s0)
10005064:	a805                	j	10005094 <.L68>

10005066 <.L71>:
		c_name[i] = name[i];
10005066:	fec42783          	lw	a5,-20(s0)
1000506a:	fc442703          	lw	a4,-60(s0)
1000506e:	97ba                	add	a5,a5,a4
10005070:	0007c703          	lbu	a4,0(a5)
10005074:	fec42783          	lw	a5,-20(s0)
10005078:	17c1                	addi	a5,a5,-16
1000507a:	97a2                	add	a5,a5,s0
1000507c:	fee78423          	sb	a4,-24(a5)

		if (i == configMAX_TASK_NAME_LEN - 1) {
10005080:	fec42703          	lw	a4,-20(s0)
10005084:	47bd                	li	a5,15
10005086:	00f70e63          	beq	a4,a5,100050a2 <.L75>
	for (int i = 0; i < name_len; i++) {
1000508a:	fec42783          	lw	a5,-20(s0)
1000508e:	0785                	addi	a5,a5,1
10005090:	fef42623          	sw	a5,-20(s0)

10005094 <.L68>:
10005094:	fc344783          	lbu	a5,-61(s0)
10005098:	fec42703          	lw	a4,-20(s0)
1000509c:	fcf745e3          	blt	a4,a5,10005066 <.L71>
100050a0:	a011                	j	100050a4 <.L70>

100050a2 <.L75>:
			break;
100050a2:	0001                	nop

100050a4 <.L70>:
		}
	}

	BaseType_t ret = xTaskCreate(entry_point, c_name, stack_size, pvParameters, priority, task_handle);
100050a4:	fc045603          	lhu	a2,-64(s0)
100050a8:	fd840593          	addi	a1,s0,-40
100050ac:	fb842783          	lw	a5,-72(s0)
100050b0:	fbc42703          	lw	a4,-68(s0)
100050b4:	fc842683          	lw	a3,-56(s0)
100050b8:	fcc42503          	lw	a0,-52(s0)
100050bc:	8cffd0ef          	jal	1000298a <xTaskCreate>
100050c0:	fea42423          	sw	a0,-24(s0)

	if (ret != pdPASS) {
100050c4:	fe842703          	lw	a4,-24(s0)
100050c8:	4785                	li	a5,1
100050ca:	00f70463          	beq	a4,a5,100050d2 <.L72>
		return 1;
100050ce:	4785                	li	a5,1
100050d0:	a011                	j	100050d4 <.L74>

100050d2 <.L72>:
	}

	configASSERT(task_handle);

	return 0;
100050d2:	4781                	li	a5,0

100050d4 <.L74>:
}
100050d4:	853e                	mv	a0,a5
100050d6:	40b6                	lw	ra,76(sp)
100050d8:	4426                	lw	s0,72(sp)
100050da:	6161                	addi	sp,sp,80
100050dc:	8082                	ret

100050de <freertos_rs_delete_task>:

#if (INCLUDE_vTaskDelete == 1)
void freertos_rs_delete_task(TaskHandle_t task) {
100050de:	1101                	addi	sp,sp,-32
100050e0:	ce06                	sw	ra,28(sp)
100050e2:	cc22                	sw	s0,24(sp)
100050e4:	1000                	addi	s0,sp,32
100050e6:	fea42623          	sw	a0,-20(s0)
	vTaskDelete(task);
100050ea:	fec42503          	lw	a0,-20(s0)
100050ee:	c0ffd0ef          	jal	10002cfc <vTaskDelete>
}
100050f2:	0001                	nop
100050f4:	40f2                	lw	ra,28(sp)
100050f6:	4462                	lw	s0,24(sp)
100050f8:	6105                	addi	sp,sp,32
100050fa:	8082                	ret

100050fc <freertos_rs_get_current_task>:
	}
	return 0;
}

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_MUTEXES == 1 ) )
TaskHandle_t freertos_rs_get_current_task() {
100050fc:	1141                	addi	sp,sp,-16
100050fe:	c606                	sw	ra,12(sp)
10005100:	c422                	sw	s0,8(sp)
10005102:	0800                	addi	s0,sp,16
	return xTaskGetCurrentTaskHandle();
10005104:	bfbfe0ef          	jal	10003cfe <xTaskGetCurrentTaskHandle>
10005108:	87aa                	mv	a5,a0
}
1000510a:	853e                	mv	a0,a5
1000510c:	40b2                	lw	ra,12(sp)
1000510e:	4422                	lw	s0,8(sp)
10005110:	0141                	addi	sp,sp,16
10005112:	8082                	ret

10005114 <freertos_rs_enter_critical>:
	return pvTimerGetTimerID(timer);
}

#endif

void freertos_rs_enter_critical() {
10005114:	1141                	addi	sp,sp,-16
10005116:	c606                	sw	ra,12(sp)
10005118:	c422                	sw	s0,8(sp)
1000511a:	0800                	addi	s0,sp,16
	taskENTER_CRITICAL();
1000511c:	30047073          	csrci	mstatus,8
10005120:	1000d7b7          	lui	a5,0x1000d
10005124:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10005128:	00178713          	addi	a4,a5,1
1000512c:	1000d7b7          	lui	a5,0x1000d
10005130:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
}
10005134:	0001                	nop
10005136:	40b2                	lw	ra,12(sp)
10005138:	4422                	lw	s0,8(sp)
1000513a:	0141                	addi	sp,sp,16
1000513c:	8082                	ret

1000513e <freertos_rs_exit_critical>:

void freertos_rs_exit_critical() {
1000513e:	1141                	addi	sp,sp,-16
10005140:	c606                	sw	ra,12(sp)
10005142:	c422                	sw	s0,8(sp)
10005144:	0800                	addi	s0,sp,16
	taskEXIT_CRITICAL();
10005146:	1000d7b7          	lui	a5,0x1000d
1000514a:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
1000514e:	fff78713          	addi	a4,a5,-1
10005152:	1000d7b7          	lui	a5,0x1000d
10005156:	82e7a223          	sw	a4,-2012(a5) # 1000c824 <xCriticalNesting>
1000515a:	1000d7b7          	lui	a5,0x1000d
1000515e:	8247a783          	lw	a5,-2012(a5) # 1000c824 <xCriticalNesting>
10005162:	e399                	bnez	a5,10005168 <.L158>
10005164:	30046073          	csrsi	mstatus,8

10005168 <.L158>:
}
10005168:	0001                	nop
1000516a:	40b2                	lw	ra,12(sp)
1000516c:	4422                	lw	s0,8(sp)
1000516e:	0141                	addi	sp,sp,16
10005170:	8082                	ret

10005172 <_dispatch_core_interrupt>:
//! to adapt for the target needs (and is responsible for any alignment constraint). In this case,
//! you may need to opt out this module. To do so, activate the `no-interrupts` feature of the
//! `riscv-rt` crate.

// In vectored mode, we also must provide a vector table
#[riscv::pac_enum(unsafe CoreInterruptNumber)]
10005172:	1141                	addi	sp,sp,-16
10005174:	c606                	sw	ra,12(sp)
10005176:	862a                	mv	a2,a0
10005178:	c232                	sw	a2,4(sp)
1000517a:	1000a537          	lui	a0,0x1000a
1000517e:	26c50513          	addi	a0,a0,620 # 1000a26c <__CORE_INTERRUPTS>
10005182:	45b1                	li	a1,12
10005184:	00000097          	auipc	ra,0x0
10005188:	032080e7          	jalr	50(ra) # 100051b6 <core::slice::<impl [T]>::get>
1000518c:	c02a                	sw	a0,0(sp)
1000518e:	4502                	lw	a0,0(sp)
10005190:	c511                	beqz	a0,1000519c <_dispatch_core_interrupt+0x2a>
10005192:	a009                	j	10005194 <_dispatch_core_interrupt+0x22>
10005194:	4502                	lw	a0,0(sp)
10005196:	4108                	lw	a0,0(a0)
10005198:	e519                	bnez	a0,100051a6 <_dispatch_core_interrupt+0x34>
1000519a:	a009                	j	1000519c <_dispatch_core_interrupt+0x2a>
1000519c:	ffffb097          	auipc	ra,0xffffb
100051a0:	fd4080e7          	jalr	-44(ra) # 10000170 <MachineExternal>
100051a4:	a031                	j	100051b0 <_dispatch_core_interrupt+0x3e>
100051a6:	4502                	lw	a0,0(sp)
100051a8:	c42a                	sw	a0,8(sp)
100051aa:	4108                	lw	a0,0(a0)
100051ac:	9502                	jalr	a0
100051ae:	a009                	j	100051b0 <_dispatch_core_interrupt+0x3e>
100051b0:	40b2                	lw	ra,12(sp)
100051b2:	0141                	addi	sp,sp,16
100051b4:	8082                	ret

100051b6 <core::slice::<impl [T]>::get>:
    /// assert_eq!(None, v.get(0..4));
    /// ```
    #[stable(feature = "rust1", since = "1.0.0")]
    #[inline]
    #[must_use]
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
100051b6:	1101                	addi	sp,sp,-32
100051b8:	ce06                	sw	ra,28(sp)
100051ba:	c632                	sw	a2,12(sp)
100051bc:	862e                	mv	a2,a1
100051be:	85aa                	mv	a1,a0
100051c0:	4532                	lw	a0,12(sp)
100051c2:	c82e                	sw	a1,16(sp)
100051c4:	ca32                	sw	a2,20(sp)
100051c6:	cc2a                	sw	a0,24(sp)
    where
        I: SliceIndex<Self>,
    {
        index.get(self)
100051c8:	00000097          	auipc	ra,0x0
100051cc:	058080e7          	jalr	88(ra) # 10005220 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
100051d0:	40f2                	lw	ra,28(sp)
100051d2:	6105                	addi	sp,sp,32
100051d4:	8082                	ret

100051d6 <core::slice::<impl [T]>::get>:
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
100051d6:	1101                	addi	sp,sp,-32
100051d8:	ce06                	sw	ra,28(sp)
100051da:	c632                	sw	a2,12(sp)
100051dc:	862e                	mv	a2,a1
100051de:	85aa                	mv	a1,a0
100051e0:	4532                	lw	a0,12(sp)
100051e2:	c82e                	sw	a1,16(sp)
100051e4:	ca32                	sw	a2,20(sp)
100051e6:	cc2a                	sw	a0,24(sp)
        index.get(self)
100051e8:	00000097          	auipc	ra,0x0
100051ec:	00e080e7          	jalr	14(ra) # 100051f6 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
100051f0:	40f2                	lw	ra,28(sp)
100051f2:	6105                	addi	sp,sp,32
100051f4:	8082                	ret

100051f6 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
#[stable(feature = "slice_get_slice_impls", since = "1.15.0")]
unsafe impl<T> SliceIndex<[T]> for usize {
    type Output = T;

    #[inline]
    fn get(self, slice: &[T]) -> Option<&T> {
100051f6:	1101                	addi	sp,sp,-32
100051f8:	c42e                	sw	a1,8(sp)
100051fa:	c62a                	sw	a0,12(sp)
100051fc:	ca2a                	sw	a0,20(sp)
100051fe:	cc2e                	sw	a1,24(sp)
10005200:	ce32                	sw	a2,28(sp)
        // SAFETY: `self` is checked to be in bounds.
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005202:	00c56663          	bltu	a0,a2,1000520e <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005206:	a009                	j	10005208 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10005208:	4501                	li	a0,0
1000520a:	c82a                	sw	a0,16(sp)
1000520c:	a039                	j	1000521a <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
1000520e:	4522                	lw	a0,8(sp)
10005210:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
10005212:	058a                	slli	a1,a1,0x2
10005214:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005216:	c82a                	sw	a0,16(sp)
10005218:	a009                	j	1000521a <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
1000521a:	4542                	lw	a0,16(sp)
1000521c:	6105                	addi	sp,sp,32
1000521e:	8082                	ret

10005220 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
    fn get(self, slice: &[T]) -> Option<&T> {
10005220:	1101                	addi	sp,sp,-32
10005222:	c42e                	sw	a1,8(sp)
10005224:	c62a                	sw	a0,12(sp)
10005226:	ca2a                	sw	a0,20(sp)
10005228:	cc2e                	sw	a1,24(sp)
1000522a:	ce32                	sw	a2,28(sp)
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
1000522c:	00c56663          	bltu	a0,a2,10005238 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
10005230:	a009                	j	10005232 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
10005232:	4501                	li	a0,0
10005234:	c82a                	sw	a0,16(sp)
10005236:	a039                	j	10005244 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10005238:	4522                	lw	a0,8(sp)
1000523a:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
1000523c:	058a                	slli	a1,a1,0x2
1000523e:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
10005240:	c82a                	sw	a0,16(sp)
10005242:	a009                	j	10005244 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
10005244:	4542                	lw	a0,16(sp)
10005246:	6105                	addi	sp,sp,32
10005248:	8082                	ret

1000524a <_dispatch_exception>:
///
/// This function must be called only from the [`crate::start_trap_rust`] function.
/// Do **NOT** call this function directly.
#[inline]
#[no_mangle]
pub unsafe extern "C" fn _dispatch_exception(trap_frame: &TrapFrame, code: usize) {
1000524a:	1101                	addi	sp,sp,-32
1000524c:	ce06                	sw	ra,28(sp)
1000524e:	862e                	mv	a2,a1
10005250:	c42a                	sw	a0,8(sp)
10005252:	c82a                	sw	a0,16(sp)
10005254:	ca32                	sw	a2,20(sp)
    extern "C" {
        fn ExceptionHandler(trap_frame: &TrapFrame);
    }
    match __EXCEPTIONS.get(code) {
10005256:	1000a537          	lui	a0,0x1000a
1000525a:	29c50513          	addi	a0,a0,668 # 1000a29c <__EXCEPTIONS>
1000525e:	45c1                	li	a1,16
10005260:	00000097          	auipc	ra,0x0
10005264:	f76080e7          	jalr	-138(ra) # 100051d6 <core::slice::<impl [T]>::get>
10005268:	c62a                	sw	a0,12(sp)
1000526a:	4532                	lw	a0,12(sp)
1000526c:	c511                	beqz	a0,10005278 <_dispatch_exception+0x2e>
1000526e:	a009                	j	10005270 <_dispatch_exception+0x26>
10005270:	4532                	lw	a0,12(sp)
10005272:	4108                	lw	a0,0(a0)
10005274:	e901                	bnez	a0,10005284 <_dispatch_exception+0x3a>
10005276:	a009                	j	10005278 <_dispatch_exception+0x2e>
10005278:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
        _ => ExceptionHandler(trap_frame),
1000527a:	ffffb097          	auipc	ra,0xffffb
1000527e:	ef2080e7          	jalr	-270(ra) # 1000016c <Breakpoint>
10005282:	a039                	j	10005290 <_dispatch_exception+0x46>
10005284:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
10005286:	45b2                	lw	a1,12(sp)
10005288:	cc2e                	sw	a1,24(sp)
1000528a:	418c                	lw	a1,0(a1)
1000528c:	9582                	jalr	a1
1000528e:	a009                	j	10005290 <_dispatch_exception+0x46>
    }
}
10005290:	40f2                	lw	ra,28(sp)
10005292:	6105                	addi	sp,sp,32
10005294:	8082                	ret

10005296 <riscv::register::mcause::read>:

        /// Reads the CSR.
        ///
        /// **WARNING**: panics on non-`riscv` targets.
        #[inline]
        pub fn read() -> $register {
10005296:	7139                	addi	sp,sp,-64
                    core::arch::asm!(concat!("csrrs {0}, ", stringify!($csr_number), ", x0"), out(reg) r);
10005298:	34202573          	csrr	a0,mcause
1000529c:	de2a                	sw	a0,60(sp)
                    Ok(r)
1000529e:	5572                	lw	a0,60(sp)
100052a0:	ca2a                	sw	a0,20(sp)
100052a2:	4599                	li	a1,6
100052a4:	c82e                	sw	a1,16(sp)
        match self {
100052a6:	4542                	lw	a0,16(sp)
100052a8:	04b50063          	beq	a0,a1,100052e8 <riscv::register::mcause::read+0x52>
100052ac:	a009                	j	100052ae <riscv::register::mcause::read+0x18>
            Err(e) => unwrap_failed("called `Result::unwrap()` on an `Err` value", &e),
100052ae:	5502                	lw	a0,32(sp)
100052b0:	da2a                	sw	a0,52(sp)
100052b2:	4572                	lw	a0,28(sp)
100052b4:	d82a                	sw	a0,48(sp)
100052b6:	4562                	lw	a0,24(sp)
100052b8:	d62a                	sw	a0,44(sp)
100052ba:	4552                	lw	a0,20(sp)
100052bc:	d42a                	sw	a0,40(sp)
100052be:	4542                	lw	a0,16(sp)
100052c0:	d22a                	sw	a0,36(sp)
100052c2:	1000a537          	lui	a0,0x1000a
100052c6:	2ec50513          	addi	a0,a0,748 # 1000a2ec <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.1>
100052ca:	1000a6b7          	lui	a3,0x1000a
100052ce:	2dc68693          	addi	a3,a3,732 # 1000a2dc <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.0>
100052d2:	1000a737          	lui	a4,0x1000a
100052d6:	36070713          	addi	a4,a4,864 # 1000a360 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.3>
100052da:	02b00593          	li	a1,43
100052de:	1050                	addi	a2,sp,36
100052e0:	00002097          	auipc	ra,0x2
100052e4:	f7a080e7          	jalr	-134(ra) # 1000725a <core::result::unwrap_failed>
            Ok(t) => t,
100052e8:	4552                	lw	a0,20(sp)
100052ea:	dc2a                	sw	a0,56(sp)
            $register {
100052ec:	c62a                	sw	a0,12(sp)
                bits: unsafe { _read() },
            }
        }
100052ee:	4532                	lw	a0,12(sp)
100052f0:	6121                	addi	sp,sp,64
100052f2:	8082                	ret

100052f4 <riscv::register::mcause::Mcause::is_interrupt>:
        const _: () = assert!($bit < usize::BITS);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> bool {
100052f4:	1141                	addi	sp,sp,-16
100052f6:	c606                	sw	ra,12(sp)
100052f8:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit, 1) != 0
100052fa:	4108                	lw	a0,0(a0)
100052fc:	45fd                	li	a1,31
100052fe:	4605                	li	a2,1
10005300:	00000097          	auipc	ra,0x0
10005304:	06e080e7          	jalr	110(ra) # 1000536e <riscv::bits::bf_extract>
10005308:	00a03533          	snez	a0,a0
            }
1000530c:	40b2                	lw	ra,12(sp)
1000530e:	0141                	addi	sp,sp,16
10005310:	8082                	ret

10005312 <riscv::register::mcause::Mcause::code>:
        const _: () = assert!($bit_start < $bit_end);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> usize {
10005312:	1141                	addi	sp,sp,-16
10005314:	c606                	sw	ra,12(sp)
10005316:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
10005318:	4108                	lw	a0,0(a0)
1000531a:	4581                	li	a1,0
1000531c:	467d                	li	a2,31
1000531e:	00000097          	auipc	ra,0x0
10005322:	050080e7          	jalr	80(ra) # 1000536e <riscv::bits::bf_extract>
            }
10005326:	40b2                	lw	ra,12(sp)
10005328:	0141                	addi	sp,sp,16
1000532a:	8082                	ret

1000532c <riscv::register::mcause::Mcause::cause>:
    /// # Note
    ///
    /// This method returns a **raw trap cause**, which means that values are represented as `usize`.
    /// To get a target-specific trap cause, use [`Trap::try_into`] with your target-specific M-Mode trap cause types.
    #[inline]
    pub fn cause(&self) -> Trap<usize, usize> {
1000532c:	1101                	addi	sp,sp,-32
1000532e:	ce06                	sw	ra,28(sp)
10005330:	c62a                	sw	a0,12(sp)
10005332:	cc2a                	sw	a0,24(sp)
        if self.is_interrupt() {
10005334:	00000097          	auipc	ra,0x0
10005338:	fc0080e7          	jalr	-64(ra) # 100052f4 <riscv::register::mcause::Mcause::is_interrupt>
1000533c:	e919                	bnez	a0,10005352 <riscv::register::mcause::Mcause::cause+0x26>
1000533e:	a009                	j	10005340 <riscv::register::mcause::Mcause::cause+0x14>
10005340:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
        } else {
            Trap::Exception(self.code())
10005342:	00000097          	auipc	ra,0x0
10005346:	fd0080e7          	jalr	-48(ra) # 10005312 <riscv::register::mcause::Mcause::code>
1000534a:	ca2a                	sw	a0,20(sp)
1000534c:	4505                	li	a0,1
1000534e:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10005350:	a811                	j	10005364 <riscv::register::mcause::Mcause::cause+0x38>
10005352:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
10005354:	00000097          	auipc	ra,0x0
10005358:	fbe080e7          	jalr	-66(ra) # 10005312 <riscv::register::mcause::Mcause::code>
1000535c:	ca2a                	sw	a0,20(sp)
1000535e:	4501                	li	a0,0
10005360:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10005362:	a009                	j	10005364 <riscv::register::mcause::Mcause::cause+0x38>
        }
    }
10005364:	4542                	lw	a0,16(sp)
10005366:	45d2                	lw	a1,20(sp)
10005368:	40f2                	lw	ra,28(sp)
1000536a:	6105                	addi	sp,sp,32
1000536c:	8082                	ret

1000536e <riscv::bits::bf_extract>:

/// Extract a value from a bitfield
///
/// Extracts `width` bits from bit offset `bit` and returns it shifted to bit 0.s
#[inline]
pub fn bf_extract(orig: usize, bit: usize, width: usize) -> usize {
1000536e:	1141                	addi	sp,sp,-16
10005370:	86b2                	mv	a3,a2
10005372:	862e                	mv	a2,a1
10005374:	c02a                	sw	a0,0(sp)
10005376:	c232                	sw	a2,4(sp)
10005378:	c436                	sw	a3,8(sp)
1000537a:	4585                	li	a1,1
    let mask = (1 << width) - 1;
1000537c:	00d595b3          	sll	a1,a1,a3
10005380:	15fd                	addi	a1,a1,-1
10005382:	c62e                	sw	a1,12(sp)
    (orig >> bit) & mask
10005384:	00c55533          	srl	a0,a0,a2
10005388:	8d6d                	and	a0,a0,a1
}
1000538a:	0141                	addi	sp,sp,16
1000538c:	8082                	ret

1000538e <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:

/// Convenience alias for the [Result](core::result::Result) type for the library.
pub type Result<T> = core::result::Result<T, Error>;

/// Represents error variants for the library.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
1000538e:	7159                	addi	sp,sp,-112
10005390:	d686                	sw	ra,108(sp)
10005392:	d42e                	sw	a1,40(sp)
10005394:	d62a                	sw	a0,44(sp)
10005396:	c6aa                	sw	a0,76(sp)
10005398:	c8ae                	sw	a1,80(sp)
1000539a:	4108                	lw	a0,0(a0)
1000539c:	d82a                	sw	a0,48(sp)
1000539e:	5542                	lw	a0,48(sp)
100053a0:	050a                	slli	a0,a0,0x2
100053a2:	1000a5b7          	lui	a1,0x1000a
100053a6:	37058593          	addi	a1,a1,880 # 1000a370 <.LJTI0_0>
100053aa:	952e                	add	a0,a0,a1
100053ac:	4108                	lw	a0,0(a0)
100053ae:	8502                	jr	a0
100053b0:	0000                	unimp
100053b2:	5522                	lw	a0,40(sp)
100053b4:	55b2                	lw	a1,44(sp)
pub enum Error {
    /// Attempted out-of-bounds access.
    IndexOutOfBounds {
        index: usize,
100053b6:	00458793          	addi	a5,a1,4
100053ba:	cabe                	sw	a5,84(sp)
        min: usize,
100053bc:	00858693          	addi	a3,a1,8
100053c0:	ccb6                	sw	a3,88(sp)
        max: usize,
100053c2:	05b1                	addi	a1,a1,12
100053c4:	dc2e                	sw	a1,56(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100053c6:	1000a5b7          	lui	a1,0x1000a
100053ca:	3a858593          	addi	a1,a1,936 # 1000a3a8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100053ce:	860a                	mv	a2,sp
100053d0:	ce0c                	sw	a1,24(a2)
100053d2:	182c                	addi	a1,sp,56
100053d4:	ca4c                	sw	a1,20(a2)
100053d6:	458d                	li	a1,3
100053d8:	ca0c                	sw	a1,16(a2)
100053da:	1000a737          	lui	a4,0x1000a
100053de:	3a370713          	addi	a4,a4,931 # 1000a3a3 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.4>
100053e2:	c658                	sw	a4,12(a2)
100053e4:	1000a837          	lui	a6,0x1000a
100053e8:	39080813          	addi	a6,a6,912 # 1000a390 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
100053ec:	01062423          	sw	a6,8(a2) # 1008 <.Lline_table_start0+0x430>
100053f0:	c254                	sw	a3,4(a2)
100053f2:	c20c                	sw	a1,0(a2)
100053f4:	1000a5b7          	lui	a1,0x1000a
100053f8:	d2c58593          	addi	a1,a1,-724 # 10009d2c <.Lanon.db038e39b13a6c91a92e20c8a3c8f620.0+0x30>
100053fc:	1000a6b7          	lui	a3,0x1000a
10005400:	38868693          	addi	a3,a3,904 # 1000a388 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.1>
10005404:	1000a8b7          	lui	a7,0x1000a
10005408:	3a088893          	addi	a7,a7,928 # 1000a3a0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.3>
1000540c:	4641                	li	a2,16
1000540e:	4715                	li	a4,5
10005410:	00003097          	auipc	ra,0x3
10005414:	974080e7          	jalr	-1676(ra) # 10007d84 <core::fmt::Formatter::debug_struct_field3_finish>
10005418:	02a10ba3          	sb	a0,55(sp)
1000541c:	aab9                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
1000541e:	5522                	lw	a0,40(sp)
10005420:	55b2                	lw	a1,44(sp)
    },
    /// Invalid field value.
    InvalidFieldValue {
        field: &'static str,
10005422:	00c58793          	addi	a5,a1,12
10005426:	cebe                	sw	a5,92(sp)
        value: usize,
10005428:	00458613          	addi	a2,a1,4
1000542c:	d0b2                	sw	a2,96(sp)
        bitmask: usize,
1000542e:	05a1                	addi	a1,a1,8
10005430:	de2e                	sw	a1,60(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10005432:	1000a6b7          	lui	a3,0x1000a
10005436:	3a868693          	addi	a3,a3,936 # 1000a3a8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
1000543a:	858a                	mv	a1,sp
1000543c:	cd94                	sw	a3,24(a1)
1000543e:	1874                	addi	a3,sp,60
10005440:	c9d4                	sw	a3,20(a1)
10005442:	469d                	li	a3,7
10005444:	c994                	sw	a3,16(a1)
10005446:	1000a6b7          	lui	a3,0x1000a
1000544a:	3e568693          	addi	a3,a3,997 # 1000a3e5 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
1000544e:	c5d4                	sw	a3,12(a1)
10005450:	1000a6b7          	lui	a3,0x1000a
10005454:	39068693          	addi	a3,a3,912 # 1000a390 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
10005458:	c594                	sw	a3,8(a1)
1000545a:	c1d0                	sw	a2,4(a1)
1000545c:	4715                	li	a4,5
1000545e:	c198                	sw	a4,0(a1)
10005460:	1000a5b7          	lui	a1,0x1000a
10005464:	3b858593          	addi	a1,a1,952 # 1000a3b8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.6>
10005468:	1000a6b7          	lui	a3,0x1000a
1000546c:	3c968693          	addi	a3,a3,969 # 1000a3c9 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10005470:	1000a837          	lui	a6,0x1000a
10005474:	3d080813          	addi	a6,a6,976 # 1000a3d0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
10005478:	1000a8b7          	lui	a7,0x1000a
1000547c:	3e088893          	addi	a7,a7,992 # 1000a3e0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005480:	4645                	li	a2,17
10005482:	00003097          	auipc	ra,0x3
10005486:	902080e7          	jalr	-1790(ra) # 10007d84 <core::fmt::Formatter::debug_struct_field3_finish>
1000548a:	02a10ba3          	sb	a0,55(sp)
1000548e:	a0f5                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005490:	5522                	lw	a0,40(sp)
10005492:	55b2                	lw	a1,44(sp)
    },
    /// Invalid value of a register field that does not match any known variants.
    InvalidFieldVariant { field: &'static str, value: usize },
10005494:	00858793          	addi	a5,a1,8
10005498:	d2be                	sw	a5,100(sp)
1000549a:	0591                	addi	a1,a1,4
1000549c:	c0ae                	sw	a1,64(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
1000549e:	1000a637          	lui	a2,0x1000a
100054a2:	3a860613          	addi	a2,a2,936 # 1000a3a8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100054a6:	858a                	mv	a1,sp
100054a8:	c590                	sw	a2,8(a1)
100054aa:	0090                	addi	a2,sp,64
100054ac:	c1d0                	sw	a2,4(a1)
100054ae:	4715                	li	a4,5
100054b0:	c198                	sw	a4,0(a1)
100054b2:	1000a5b7          	lui	a1,0x1000a
100054b6:	3ec58593          	addi	a1,a1,1004 # 1000a3ec <.Lanon.9f9c64543fd514a847959e619e9ac5e2.11>
100054ba:	1000a6b7          	lui	a3,0x1000a
100054be:	3c968693          	addi	a3,a3,969 # 1000a3c9 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
100054c2:	1000a837          	lui	a6,0x1000a
100054c6:	3d080813          	addi	a6,a6,976 # 1000a3d0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
100054ca:	1000a8b7          	lui	a7,0x1000a
100054ce:	3e088893          	addi	a7,a7,992 # 1000a3e0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
100054d2:	464d                	li	a2,19
100054d4:	00002097          	auipc	ra,0x2
100054d8:	7e4080e7          	jalr	2020(ra) # 10007cb8 <core::fmt::Formatter::debug_struct_field2_finish>
100054dc:	02a10ba3          	sb	a0,55(sp)
100054e0:	a869                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100054e2:	5522                	lw	a0,40(sp)
100054e4:	55b2                	lw	a1,44(sp)
    /// Invalid value.
    InvalidValue { value: usize, bitmask: usize },
100054e6:	00458793          	addi	a5,a1,4
100054ea:	d4be                	sw	a5,104(sp)
100054ec:	05a1                	addi	a1,a1,8
100054ee:	c2ae                	sw	a1,68(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100054f0:	1000a5b7          	lui	a1,0x1000a
100054f4:	3a858593          	addi	a1,a1,936 # 1000a3a8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100054f8:	860a                	mv	a2,sp
100054fa:	c60c                	sw	a1,8(a2)
100054fc:	00cc                	addi	a1,sp,68
100054fe:	c24c                	sw	a1,4(a2)
10005500:	459d                	li	a1,7
10005502:	c20c                	sw	a1,0(a2)
10005504:	1000a5b7          	lui	a1,0x1000a
10005508:	3ff58593          	addi	a1,a1,1023 # 1000a3ff <.Lanon.9f9c64543fd514a847959e619e9ac5e2.12>
1000550c:	1000a6b7          	lui	a3,0x1000a
10005510:	3e068693          	addi	a3,a3,992 # 1000a3e0 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10005514:	1000a837          	lui	a6,0x1000a
10005518:	39080813          	addi	a6,a6,912 # 1000a390 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
1000551c:	1000a8b7          	lui	a7,0x1000a
10005520:	3e588893          	addi	a7,a7,997 # 1000a3e5 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10005524:	4631                	li	a2,12
10005526:	4715                	li	a4,5
10005528:	00002097          	auipc	ra,0x2
1000552c:	790080e7          	jalr	1936(ra) # 10007cb8 <core::fmt::Formatter::debug_struct_field2_finish>
10005530:	02a10ba3          	sb	a0,55(sp)
10005534:	a099                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005536:	5522                	lw	a0,40(sp)
10005538:	55b2                	lw	a1,44(sp)
    /// Invalid value that does not match any known variants.
    InvalidVariant(usize),
1000553a:	0591                	addi	a1,a1,4
1000553c:	c4ae                	sw	a1,72(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
1000553e:	1000a5b7          	lui	a1,0x1000a
10005542:	40b58593          	addi	a1,a1,1035 # 1000a40b <.Lanon.9f9c64543fd514a847959e619e9ac5e2.13>
10005546:	1000a737          	lui	a4,0x1000a
1000554a:	3a870713          	addi	a4,a4,936 # 1000a3a8 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
1000554e:	4639                	li	a2,14
10005550:	00b4                	addi	a3,sp,72
10005552:	00003097          	auipc	ra,0x3
10005556:	932080e7          	jalr	-1742(ra) # 10007e84 <core::fmt::Formatter::debug_tuple_field1_finish>
1000555a:	02a10ba3          	sb	a0,55(sp)
1000555e:	a831                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005560:	5522                	lw	a0,40(sp)
10005562:	1000a5b7          	lui	a1,0x1000a
10005566:	41958593          	addi	a1,a1,1049 # 1000a419 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.14>
1000556a:	4635                	li	a2,13
1000556c:	00002097          	auipc	ra,0x2
10005570:	736080e7          	jalr	1846(ra) # 10007ca2 <core::fmt::Formatter::write_str>
10005574:	02a10ba3          	sb	a0,55(sp)
10005578:	a009                	j	1000557a <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
1000557a:	03714503          	lbu	a0,55(sp)
1000557e:	50b6                	lw	ra,108(sp)
10005580:	6165                	addi	sp,sp,112
10005582:	8082                	ret

10005584 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
    ($($T:ident)*) => {
        $(
            #[stable(feature = "rust1", since = "1.0.0")]
            impl fmt::Debug for $T {
                #[inline]
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10005584:	1101                	addi	sp,sp,-32
10005586:	ce06                	sw	ra,28(sp)
10005588:	c42e                	sw	a1,8(sp)
1000558a:	c62a                	sw	a0,12(sp)
1000558c:	ca2a                	sw	a0,20(sp)
1000558e:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10005590:	0145c503          	lbu	a0,20(a1)
10005594:	8941                	andi	a0,a0,16
10005596:	e909                	bnez	a0,100055a8 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10005598:	a009                	j	1000559a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
1000559a:	4522                	lw	a0,8(sp)
                        fmt::LowerHex::fmt(self, f)
                    } else if f.debug_upper_hex() {
1000559c:	01454503          	lbu	a0,20(a0)
100055a0:	02057513          	andi	a0,a0,32
100055a4:	c919                	beqz	a0,100055ba <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
100055a6:	a01d                	j	100055cc <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
100055a8:	45a2                	lw	a1,8(sp)
100055aa:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
100055ac:	00003097          	auipc	ra,0x3
100055b0:	522080e7          	jalr	1314(ra) # 10008ace <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
100055b4:	00a109a3          	sb	a0,19(sp)
100055b8:	a025                	j	100055e0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
100055ba:	45a2                	lw	a1,8(sp)
100055bc:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
                    } else {
                        fmt::Display::fmt(self, f)
100055be:	00003097          	auipc	ra,0x3
100055c2:	5dc080e7          	jalr	1500(ra) # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100055c6:	00a109a3          	sb	a0,19(sp)
100055ca:	a811                	j	100055de <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
100055cc:	45a2                	lw	a1,8(sp)
100055ce:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
100055d0:	00003097          	auipc	ra,0x3
100055d4:	564080e7          	jalr	1380(ra) # 10008b34 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
100055d8:	00a109a3          	sb	a0,19(sp)
100055dc:	a009                	j	100055de <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
100055de:	a009                	j	100055e0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                    }
                }
100055e0:	01314503          	lbu	a0,19(sp)
100055e4:	40f2                	lw	ra,28(sp)
100055e6:	6105                	addi	sp,sp,32
100055e8:	8082                	ret

100055ea <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100055ea:	7139                	addi	sp,sp,-64
100055ec:	c42e                	sw	a1,8(sp)
100055ee:	c62a                	sw	a0,12(sp)
100055f0:	86b2                	mv	a3,a2
100055f2:	c836                	sw	a3,16(sp)
100055f4:	d62a                	sw	a0,44(sp)
100055f6:	d82e                	sw	a1,48(sp)
100055f8:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100055fc:	1000a537          	lui	a0,0x1000a
10005600:	45050513          	addi	a0,a0,1104 # 1000a450 <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10005604:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
10005606:	0015d513          	srli	a0,a1,0x1
1000560a:	55555637          	lui	a2,0x55555
1000560e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005612:	8d71                	and	a0,a0,a2
10005614:	8d89                	sub	a1,a1,a0
10005616:	33333537          	lui	a0,0x33333
1000561a:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000561e:	00c5f533          	and	a0,a1,a2
10005622:	8189                	srli	a1,a1,0x2
10005624:	8df1                	and	a1,a1,a2
10005626:	952e                	add	a0,a0,a1
10005628:	00455593          	srli	a1,a0,0x4
1000562c:	952e                	add	a0,a0,a1
1000562e:	0f0f15b7          	lui	a1,0xf0f1
10005632:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10005636:	8d6d                	and	a0,a0,a1
10005638:	010105b7          	lui	a1,0x1010
1000563c:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10005640:	02b50533          	mul	a0,a0,a1
10005644:	8161                	srli	a0,a0,0x18
10005646:	de2a                	sw	a0,60(sp)
10005648:	5572                	lw	a0,60(sp)
1000564a:	4585                	li	a1,1
        if !align.is_power_of_two() {
1000564c:	00b51b63          	bne	a0,a1,10005662 <core::ptr::read_volatile::precondition_check+0x78>
10005650:	a009                	j	10005652 <core::ptr::read_volatile::precondition_check+0x68>
10005652:	4532                	lw	a0,12(sp)
10005654:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005656:	862a                	mv	a2,a0
10005658:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
1000565a:	15fd                	addi	a1,a1,-1
1000565c:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
1000565e:	cd1d                	beqz	a0,1000569c <core::ptr::read_volatile::precondition_check+0xb2>
10005660:	a091                	j	100056a4 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10005662:	1000a537          	lui	a0,0x1000a
10005666:	45050513          	addi	a0,a0,1104 # 1000a450 <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
1000566a:	ca2a                	sw	a0,20(sp)
1000566c:	4505                	li	a0,1
1000566e:	cc2a                	sw	a0,24(sp)
10005670:	10009537          	lui	a0,0x10009
10005674:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005678:	79c50513          	addi	a0,a0,1948
1000567c:	4148                	lw	a0,4(a0)
1000567e:	d22e                	sw	a1,36(sp)
10005680:	d42a                	sw	a0,40(sp)
10005682:	4511                	li	a0,4
10005684:	ce2a                	sw	a0,28(sp)
10005686:	4501                	li	a0,0
10005688:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000568a:	1000a5b7          	lui	a1,0x1000a
1000568e:	5b458593          	addi	a1,a1,1460 # 1000a5b4 <.Lanon.020bddc9f1e9bf5e26381305f2840689.5>
10005692:	0848                	addi	a0,sp,20
10005694:	00002097          	auipc	ra,0x2
10005698:	a48080e7          	jalr	-1464(ra) # 100070dc <core::panicking::panic_fmt>
1000569c:	4542                	lw	a0,16(sp)
1000569e:	8905                	andi	a0,a0,1
100056a0:	e511                	bnez	a0,100056ac <core::ptr::read_volatile::precondition_check+0xc2>
100056a2:	a011                	j	100056a6 <core::ptr::read_volatile::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
100056a4:	a029                	j	100056ae <core::ptr::read_volatile::precondition_check+0xc4>
100056a6:	4512                	lw	a0,4(sp)
100056a8:	ed09                	bnez	a0,100056c2 <core::ptr::read_volatile::precondition_check+0xd8>
100056aa:	a011                	j	100056ae <core::ptr::read_volatile::precondition_check+0xc4>
100056ac:	a819                	j	100056c2 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100056ae:	1000a537          	lui	a0,0x1000a
100056b2:	45850513          	addi	a0,a0,1112 # 1000a458 <.Lanon.020bddc9f1e9bf5e26381305f2840689.2>
100056b6:	0e300593          	li	a1,227
100056ba:	00002097          	auipc	ra,0x2
100056be:	ace080e7          	jalr	-1330(ra) # 10007188 <core::panicking::panic_nounwind>
            }
100056c2:	6121                	addi	sp,sp,64
100056c4:	8082                	ret

100056c6 <core::alloc::layout::Layout::repeat_packed>:
    /// aligned.
    ///
    /// On arithmetic overflow, returns `LayoutError`.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[inline]
    pub const fn repeat_packed(&self, n: usize) -> Result<Self, LayoutError> {
100056c6:	7139                	addi	sp,sp,-64
100056c8:	862e                	mv	a2,a1
100056ca:	c42a                	sw	a0,8(sp)
100056cc:	d22a                	sw	a0,36(sp)
100056ce:	d432                	sw	a2,40(sp)
        if let Some(size) = self.size.checked_mul(n) {
100056d0:	4148                	lw	a0,4(a0)
100056d2:	d62a                	sw	a0,44(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
100056d4:	02c505b3          	mul	a1,a0,a2
100056d8:	c62e                	sw	a1,12(sp)
100056da:	02c53533          	mulhu	a0,a0,a2
100056de:	00a03633          	snez	a2,a0
100056e2:	02c109a3          	sb	a2,51(sp)
            (a as Self, b)
100056e6:	da2e                	sw	a1,52(sp)
    if b {
100056e8:	e50d                	bnez	a0,10005712 <core::alloc::layout::Layout::repeat_packed+0x4c>
100056ea:	a009                	j	100056ec <core::alloc::layout::Layout::repeat_packed+0x26>
100056ec:	4522                	lw	a0,8(sp)
100056ee:	45b2                	lw	a1,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
100056f0:	ce2e                	sw	a1,28(sp)
100056f2:	4585                	li	a1,1
100056f4:	cc2e                	sw	a1,24(sp)
100056f6:	45f2                	lw	a1,28(sp)
100056f8:	c02e                	sw	a1,0(sp)
100056fa:	dc2e                	sw	a1,56(sp)
            // The safe constructor is called here to enforce the isize size limit.
            Layout::from_size_alignment(size, self.align)
100056fc:	4108                	lw	a0,0(a0)
100056fe:	c22a                	sw	a0,4(sp)
10005700:	de2a                	sw	a0,60(sp)
10005702:	d02a                	sw	a0,32(sp)
10005704:	5602                	lw	a2,32(sp)
10005706:	80000537          	lui	a0,0x80000
        unsafe { unchecked_sub(isize::MAX as usize + 1, align.as_usize()) }
1000570a:	8d11                	sub	a0,a0,a2
        if size > Self::max_size_for_align(align) {
1000570c:	02b56263          	bltu	a0,a1,10005730 <core::alloc::layout::Layout::repeat_packed+0x6a>
10005710:	a819                	j	10005726 <core::alloc::layout::Layout::repeat_packed+0x60>
        } else {
            Err(LayoutError)
10005712:	10009537          	lui	a0,0x10009
10005716:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
1000571a:	79c50513          	addi	a0,a0,1948
1000571e:	4148                	lw	a0,4(a0)
10005720:	c82e                	sw	a1,16(sp)
10005722:	ca2a                	sw	a0,20(sp)
        if let Some(size) = self.size.checked_mul(n) {
10005724:	a00d                	j	10005746 <core::alloc::layout::Layout::repeat_packed+0x80>
10005726:	4502                	lw	a0,0(sp)
10005728:	4592                	lw	a1,4(sp)
        Ok(Layout { size, align })
1000572a:	c82e                	sw	a1,16(sp)
1000572c:	ca2a                	sw	a0,20(sp)
    }
1000572e:	a819                	j	10005744 <core::alloc::layout::Layout::repeat_packed+0x7e>
            return Err(LayoutError);
10005730:	10009537          	lui	a0,0x10009
10005734:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005738:	79c50513          	addi	a0,a0,1948
1000573c:	4148                	lw	a0,4(a0)
1000573e:	c82e                	sw	a1,16(sp)
10005740:	ca2a                	sw	a0,20(sp)
    }
10005742:	a009                	j	10005744 <core::alloc::layout::Layout::repeat_packed+0x7e>
        if let Some(size) = self.size.checked_mul(n) {
10005744:	a009                	j	10005746 <core::alloc::layout::Layout::repeat_packed+0x80>
        }
    }
10005746:	4542                	lw	a0,16(sp)
10005748:	45d2                	lw	a1,20(sp)
1000574a:	6121                	addi	sp,sp,64
1000574c:	8082                	ret

1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000574e:	1141                	addi	sp,sp,-16
10005750:	c606                	sw	ra,12(sp)
10005752:	c22a                	sw	a0,4(sp)
10005754:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10005756:	00003097          	auipc	ra,0x3
1000575a:	318080e7          	jalr	792(ra) # 10008a6e <core::alloc::layout::Layout::is_size_align_valid>
1000575e:	ed01                	bnez	a0,10005776 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10005760:	a009                	j	10005762 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005762:	1000a537          	lui	a0,0x1000a
10005766:	5c450513          	addi	a0,a0,1476 # 1000a5c4 <.Lanon.020bddc9f1e9bf5e26381305f2840689.12>
1000576a:	11900593          	li	a1,281
1000576e:	00002097          	auipc	ra,0x2
10005772:	a1a080e7          	jalr	-1510(ra) # 10007188 <core::panicking::panic_nounwind>
            }
10005776:	40b2                	lw	ra,12(sp)
10005778:	0141                	addi	sp,sp,16
1000577a:	8082                	ret

1000577c <core::alloc::layout::Layout::size>:
    pub const fn size(&self) -> usize {
1000577c:	1141                	addi	sp,sp,-16
1000577e:	c62a                	sw	a0,12(sp)
        self.size
10005780:	4148                	lw	a0,4(a0)
    }
10005782:	0141                	addi	sp,sp,16
10005784:	8082                	ret

10005786 <core::alloc::layout::Layout::repeat>:
    pub const fn repeat(&self, n: usize) -> Result<(Self, usize), LayoutError> {
10005786:	711d                	addi	sp,sp,-96
10005788:	ce86                	sw	ra,92(sp)
1000578a:	c432                	sw	a2,8(sp)
1000578c:	c62a                	sw	a0,12(sp)
1000578e:	de2e                	sw	a1,60(sp)
10005790:	c0b2                	sw	a2,64(sp)
        let new_size = self.size_rounded_up_to_custom_align(self.align);
10005792:	4188                	lw	a0,0(a1)
10005794:	c2aa                	sw	a0,68(sp)
10005796:	da2a                	sw	a0,52(sp)
10005798:	56d2                	lw	a3,52(sp)
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
1000579a:	41c8                	lw	a0,4(a1)
            let align_m1 = unchecked_sub(align.as_usize(), 1);
1000579c:	9536                	add	a0,a0,a3
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
1000579e:	157d                	addi	a0,a0,-1
100057a0:	4601                	li	a2,0
100057a2:	8e15                	sub	a2,a2,a3
100057a4:	8d71                	and	a0,a0,a2
100057a6:	c82a                	sw	a0,16(sp)
100057a8:	c4aa                	sw	a0,72(sp)
        self.align.as_usize()
100057aa:	4188                	lw	a0,0(a1)
100057ac:	dc2a                	sw	a0,56(sp)
100057ae:	5562                	lw	a0,56(sp)
100057b0:	ca2a                	sw	a0,20(sp)
100057b2:	c6aa                	sw	a0,76(sp)
            if ::core::ub_checks::$kind() {
100057b4:	a009                	j	100057b6 <core::alloc::layout::Layout::repeat+0x30>
100057b6:	45d2                	lw	a1,20(sp)
100057b8:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
100057ba:	00000097          	auipc	ra,0x0
100057be:	f94080e7          	jalr	-108(ra) # 1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100057c2:	a009                	j	100057c4 <core::alloc::layout::Layout::repeat+0x3e>
100057c4:	45a2                	lw	a1,8(sp)
100057c6:	4552                	lw	a0,20(sp)
100057c8:	4642                	lw	a2,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100057ca:	ce32                	sw	a2,28(sp)
100057cc:	cc2a                	sw	a0,24(sp)
100057ce:	0828                	addi	a0,sp,24
        if let Ok(repeated) = padded.repeat_packed(n) {
100057d0:	00000097          	auipc	ra,0x0
100057d4:	ef6080e7          	jalr	-266(ra) # 100056c6 <core::alloc::layout::Layout::repeat_packed>
100057d8:	d02a                	sw	a0,32(sp)
100057da:	d22e                	sw	a1,36(sp)
100057dc:	5502                	lw	a0,32(sp)
100057de:	c505                	beqz	a0,10005806 <core::alloc::layout::Layout::repeat+0x80>
100057e0:	a009                	j	100057e2 <core::alloc::layout::Layout::repeat+0x5c>
100057e2:	45b2                	lw	a1,12(sp)
100057e4:	4542                	lw	a0,16(sp)
100057e6:	5682                	lw	a3,32(sp)
100057e8:	5612                	lw	a2,36(sp)
100057ea:	c8b6                	sw	a3,80(sp)
100057ec:	cab2                	sw	a2,84(sp)
100057ee:	0838                	addi	a4,sp,24
            Ok((repeated, padded.size()))
100057f0:	ccba                	sw	a4,88(sp)
100057f2:	d436                	sw	a3,40(sp)
100057f4:	d632                	sw	a2,44(sp)
100057f6:	d82a                	sw	a0,48(sp)
100057f8:	5542                	lw	a0,48(sp)
100057fa:	c588                	sw	a0,8(a1)
100057fc:	5532                	lw	a0,44(sp)
100057fe:	c1c8                	sw	a0,4(a1)
10005800:	5522                	lw	a0,40(sp)
10005802:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10005804:	a029                	j	1000580e <core::alloc::layout::Layout::repeat+0x88>
10005806:	45b2                	lw	a1,12(sp)
10005808:	4501                	li	a0,0
            Err(LayoutError)
1000580a:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
1000580c:	a009                	j	1000580e <core::alloc::layout::Layout::repeat+0x88>
    }
1000580e:	40f6                	lw	ra,92(sp)
10005810:	6125                	addi	sp,sp,96
10005812:	8082                	ret

10005814 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10005814:	7139                	addi	sp,sp,-64
10005816:	ce2a                	sw	a0,28(sp)
10005818:	d02e                	sw	a1,32(sp)
1000581a:	d232                	sw	a2,36(sp)
1000581c:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000581e:	872a                	mv	a4,a0
10005820:	c23a                	sw	a4,4(sp)
10005822:	d62a                	sw	a0,44(sp)
10005824:	852e                	mv	a0,a1
10005826:	c42a                	sw	a0,8(sp)
10005828:	d82e                	sw	a1,48(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000582a:	02d605b3          	mul	a1,a2,a3
1000582e:	c62e                	sw	a1,12(sp)
10005830:	02d63533          	mulhu	a0,a2,a3
10005834:	00a03633          	snez	a2,a0
10005838:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
1000583c:	dc2e                	sw	a1,56(sp)
    if b {
1000583e:	ed11                	bnez	a0,1000585a <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10005840:	a009                	j	10005842 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10005842:	4512                	lw	a0,4(sp)
10005844:	45a2                	lw	a1,8(sp)
10005846:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10005848:	ca32                	sw	a2,20(sp)
1000584a:	4605                	li	a2,1
1000584c:	c832                	sw	a2,16(sp)
            let Some(size) = size.checked_mul(count) else {
1000584e:	4652                	lw	a2,20(sp)
10005850:	c032                	sw	a2,0(sp)
10005852:	de32                	sw	a2,60(sp)
                if self < other {
10005854:	02b56263          	bltu	a0,a1,10005878 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
10005858:	a819                	j	1000586e <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
1000585a:	1000a537          	lui	a0,0x1000a
1000585e:	6dd50513          	addi	a0,a0,1757 # 1000a6dd <.Lanon.020bddc9f1e9bf5e26381305f2840689.15>
10005862:	03d00593          	li	a1,61
10005866:	00002097          	auipc	ra,0x2
1000586a:	922080e7          	jalr	-1758(ra) # 10007188 <core::panicking::panic_nounwind>
1000586e:	4512                	lw	a0,4(sp)
10005870:	45a2                	lw	a1,8(sp)
                    self - other
10005872:	8d0d                	sub	a0,a0,a1
10005874:	cc2a                	sw	a0,24(sp)
                if self < other {
10005876:	a031                	j	10005882 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005878:	4522                	lw	a0,8(sp)
1000587a:	4592                	lw	a1,4(sp)
                    other - self
1000587c:	8d0d                	sub	a0,a0,a1
1000587e:	cc2a                	sw	a0,24(sp)
                if self < other {
10005880:	a009                	j	10005882 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10005882:	4582                	lw	a1,0(sp)
            diff >= size
10005884:	4562                	lw	a0,24(sp)
10005886:	00b53533          	sltu	a0,a0,a1
1000588a:	00154513          	xori	a0,a0,1
        }
1000588e:	6121                	addi	sp,sp,64
10005890:	8082                	ret

10005892 <<T as core::convert::Into<U>>::into>:
    ///
    /// That is, this conversion is whatever the implementation of
    /// <code>[From]&lt;T&gt; for U</code> chooses to do.
    #[inline]
    #[track_caller]
    fn into(self) -> U {
10005892:	1141                	addi	sp,sp,-16
10005894:	c606                	sw	ra,12(sp)
10005896:	c22e                	sw	a1,4(sp)
10005898:	c432                	sw	a2,8(sp)
        U::from(self)
1000589a:	00001097          	auipc	ra,0x1
1000589e:	c2e080e7          	jalr	-978(ra) # 100064c8 <<alloc::string::String as core::convert::From<&str>>::from>
    }
100058a2:	40b2                	lw	ra,12(sp)
100058a4:	0141                	addi	sp,sp,16
100058a6:	8082                	ret

100058a8 <alloc::alloc::alloc_zeroed>:
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
100058a8:	1101                	addi	sp,sp,-32
100058aa:	ce06                	sw	ra,28(sp)
100058ac:	c02a                	sw	a0,0(sp)
100058ae:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
100058b0:	1000d537          	lui	a0,0x1000d
100058b4:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
100058b8:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
100058ba:	a009                	j	100058bc <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
100058bc:	1000d537          	lui	a0,0x1000d
100058c0:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
100058c4:	4585                	li	a1,1
100058c6:	4601                	li	a2,0
100058c8:	00000097          	auipc	ra,0x0
100058cc:	d22080e7          	jalr	-734(ra) # 100055ea <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
100058d0:	a009                	j	100058d2 <alloc::alloc::alloc_zeroed+0x2a>
        intrinsics::volatile_load(src)
100058d2:	1000d537          	lui	a0,0x1000d
100058d6:	8c954503          	lbu	a0,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
100058da:	00a109a3          	sb	a0,19(sp)
100058de:	858a                	mv	a1,sp
        __rust_alloc_zeroed(layout.size(), layout.align())
100058e0:	ca2e                	sw	a1,20(sp)
        self.size
100058e2:	4512                	lw	a0,4(sp)
100058e4:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
100058e6:	4582                	lw	a1,0(sp)
100058e8:	c42e                	sw	a1,8(sp)
100058ea:	45a2                	lw	a1,8(sp)
100058ec:	ffffb097          	auipc	ra,0xffffb
100058f0:	590080e7          	jalr	1424(ra) # 10000e7c <__rust_alloc_zeroed>
}
100058f4:	40f2                	lw	ra,28(sp)
100058f6:	6105                	addi	sp,sp,32
100058f8:	8082                	ret

100058fa <alloc::alloc::exchange_malloc>:
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
100058fa:	7179                	addi	sp,sp,-48
100058fc:	d606                	sw	ra,44(sp)
100058fe:	c02e                	sw	a1,0(sp)
10005900:	c22a                	sw	a0,4(sp)
10005902:	c82a                	sw	a0,16(sp)
10005904:	ca2e                	sw	a1,20(sp)
10005906:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005908:	cc2a                	sw	a0,24(sp)
1000590a:	a009                	j	1000590c <alloc::alloc::exchange_malloc+0x12>
1000590c:	4582                	lw	a1,0(sp)
1000590e:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005910:	00000097          	auipc	ra,0x0
10005914:	e3e080e7          	jalr	-450(ra) # 1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005918:	a009                	j	1000591a <alloc::alloc::exchange_malloc+0x20>
1000591a:	4612                	lw	a2,4(sp)
1000591c:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
1000591e:	ce2e                	sw	a1,28(sp)
10005920:	d032                	sw	a2,32(sp)
10005922:	4505                	li	a0,1
10005924:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10005926:	00000097          	auipc	ra,0x0
1000592a:	07e080e7          	jalr	126(ra) # 100059a4 <alloc::alloc::Global::alloc_impl>
1000592e:	c42a                	sw	a0,8(sp)
10005930:	c62e                	sw	a1,12(sp)
    match Global.allocate(layout) {
10005932:	4522                	lw	a0,8(sp)
10005934:	c909                	beqz	a0,10005946 <alloc::alloc::exchange_malloc+0x4c>
10005936:	a009                	j	10005938 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10005938:	4522                	lw	a0,8(sp)
1000593a:	45b2                	lw	a1,12(sp)
1000593c:	d22a                	sw	a0,36(sp)
1000593e:	d42e                	sw	a1,40(sp)
}
10005940:	50b2                	lw	ra,44(sp)
10005942:	6145                	addi	sp,sp,48
10005944:	8082                	ret
10005946:	4592                	lw	a1,4(sp)
10005948:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
1000594a:	00001097          	auipc	ra,0x1
1000594e:	f48080e7          	jalr	-184(ra) # 10006892 <alloc::alloc::handle_alloc_error>

10005952 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10005952:	1101                	addi	sp,sp,-32
10005954:	ce06                	sw	ra,28(sp)
10005956:	c02a                	sw	a0,0(sp)
10005958:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
1000595a:	1000d537          	lui	a0,0x1000d
1000595e:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10005962:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10005964:	a009                	j	10005966 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10005966:	1000d537          	lui	a0,0x1000d
1000596a:	8c950513          	addi	a0,a0,-1847 # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
1000596e:	4585                	li	a1,1
10005970:	4601                	li	a2,0
10005972:	00000097          	auipc	ra,0x0
10005976:	c78080e7          	jalr	-904(ra) # 100055ea <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
1000597a:	a009                	j	1000597c <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
1000597c:	1000d537          	lui	a0,0x1000d
10005980:	8c954503          	lbu	a0,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
10005984:	00a109a3          	sb	a0,19(sp)
10005988:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
1000598a:	ca2e                	sw	a1,20(sp)
        self.size
1000598c:	4512                	lw	a0,4(sp)
1000598e:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10005990:	4582                	lw	a1,0(sp)
10005992:	c42e                	sw	a1,8(sp)
10005994:	45a2                	lw	a1,8(sp)
10005996:	ffffb097          	auipc	ra,0xffffb
1000599a:	43c080e7          	jalr	1084(ra) # 10000dd2 <__rust_alloc>
}
1000599e:	40f2                	lw	ra,28(sp)
100059a0:	6105                	addi	sp,sp,32
100059a2:	8082                	ret

100059a4 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
100059a4:	7175                	addi	sp,sp,-144
100059a6:	c706                	sw	ra,140(sp)
100059a8:	8736                	mv	a4,a3
100059aa:	ca3a                	sw	a4,20(sp)
100059ac:	ce2e                	sw	a1,28(sp)
100059ae:	d032                	sw	a2,32(sp)
100059b0:	de2a                	sw	a0,60(sp)
100059b2:	04d10123          	sb	a3,66(sp)
100059b6:	4501                	li	a0,0
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
100059b8:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
100059ba:	c4aa                	sw	a0,72(sp)
100059bc:	0868                	addi	a0,sp,28
        match layout.size() {
100059be:	caaa                	sw	a0,84(sp)
        self.size
100059c0:	5502                	lw	a0,32(sp)
100059c2:	cc2a                	sw	a0,24(sp)
100059c4:	ccaa                	sw	a0,88(sp)
100059c6:	ed11                	bnez	a0,100059e2 <alloc::alloc::Global::alloc_impl+0x3e>
100059c8:	a009                	j	100059ca <alloc::alloc::Global::alloc_impl+0x26>
100059ca:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
100059cc:	ceaa                	sw	a0,92(sp)
        NonNull::without_provenance(self.align.as_nonzero())
100059ce:	4572                	lw	a0,28(sp)
100059d0:	c62a                	sw	a0,12(sp)
100059d2:	85aa                	mv	a1,a0
100059d4:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
100059d6:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100059d8:	d2aa                	sw	a0,100(sp)
100059da:	d4aa                	sw	a0,104(sp)
100059dc:	4501                	li	a0,0
100059de:	d6aa                	sw	a0,108(sp)
100059e0:	a029                	j	100059ea <alloc::alloc::Global::alloc_impl+0x46>
100059e2:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
100059e4:	8905                	andi	a0,a0,1
100059e6:	e915                	bnez	a0,10005a1a <alloc::alloc::Global::alloc_impl+0x76>
100059e8:	a00d                	j	10005a0a <alloc::alloc::Global::alloc_impl+0x66>
100059ea:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
100059ec:	00001097          	auipc	ra,0x1
100059f0:	934080e7          	jalr	-1740(ra) # 10006320 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100059f4:	a009                	j	100059f6 <alloc::alloc::Global::alloc_impl+0x52>
100059f6:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
100059f8:	d22a                	sw	a0,36(sp)
100059fa:	4501                	li	a0,0
100059fc:	d42a                	sw	a0,40(sp)
100059fe:	a009                	j	10005a00 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10005a00:	5512                	lw	a0,36(sp)
10005a02:	55a2                	lw	a1,40(sp)
10005a04:	40ba                	lw	ra,140(sp)
10005a06:	6149                	addi	sp,sp,144
10005a08:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10005a0a:	4572                	lw	a0,28(sp)
10005a0c:	5582                	lw	a1,32(sp)
10005a0e:	00000097          	auipc	ra,0x0
10005a12:	f44080e7          	jalr	-188(ra) # 10005952 <alloc::alloc::alloc>
10005a16:	d62a                	sw	a0,44(sp)
10005a18:	a809                	j	10005a2a <alloc::alloc::Global::alloc_impl+0x86>
10005a1a:	4572                	lw	a0,28(sp)
10005a1c:	5582                	lw	a1,32(sp)
10005a1e:	00000097          	auipc	ra,0x0
10005a22:	e8a080e7          	jalr	-374(ra) # 100058a8 <alloc::alloc::alloc_zeroed>
10005a26:	d62a                	sw	a0,44(sp)
10005a28:	a009                	j	10005a2a <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10005a2a:	5532                	lw	a0,44(sp)
10005a2c:	c42a                	sw	a0,8(sp)
10005a2e:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10005a30:	ed19                	bnez	a0,10005a4e <alloc::alloc::Global::alloc_impl+0xaa>
10005a32:	a009                	j	10005a34 <alloc::alloc::Global::alloc_impl+0x90>
10005a34:	4501                	li	a0,0
            None
10005a36:	dc2a                	sw	a0,56(sp)
            None => Err(err),
10005a38:	da2a                	sw	a0,52(sp)
            Err(e) => Err(From::from(e)),
10005a3a:	10009537          	lui	a0,0x10009
10005a3e:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005a42:	79c50513          	addi	a0,a0,1948
10005a46:	4148                	lw	a0,4(a0)
10005a48:	d22e                	sw	a1,36(sp)
10005a4a:	d42a                	sw	a0,40(sp)
    }
10005a4c:	bf55                	j	10005a00 <alloc::alloc::Global::alloc_impl+0x5c>
10005a4e:	a009                	j	10005a50 <alloc::alloc::Global::alloc_impl+0xac>
10005a50:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10005a52:	00001097          	auipc	ra,0x1
10005a56:	8ce080e7          	jalr	-1842(ra) # 10006320 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10005a5a:	a009                	j	10005a5c <alloc::alloc::Global::alloc_impl+0xb8>
10005a5c:	4562                	lw	a0,24(sp)
10005a5e:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10005a60:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10005a62:	55e2                	lw	a1,56(sp)
10005a64:	daae                	sw	a1,116(sp)
10005a66:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10005a68:	55d2                	lw	a1,52(sp)
10005a6a:	dcae                	sw	a1,120(sp)
10005a6c:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10005a6e:	55c2                	lw	a1,48(sp)
10005a70:	c22e                	sw	a1,4(sp)
10005a72:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005a74:	c12e                	sw	a1,128(sp)
10005a76:	c32e                	sw	a1,132(sp)
10005a78:	c52a                	sw	a0,136(sp)
10005a7a:	a009                	j	10005a7c <alloc::alloc::Global::alloc_impl+0xd8>
10005a7c:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005a7e:	00001097          	auipc	ra,0x1
10005a82:	8a2080e7          	jalr	-1886(ra) # 10006320 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10005a86:	a009                	j	10005a88 <alloc::alloc::Global::alloc_impl+0xe4>
10005a88:	4562                	lw	a0,24(sp)
10005a8a:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10005a8c:	d22e                	sw	a1,36(sp)
10005a8e:	d42a                	sw	a0,40(sp)
            },
10005a90:	bf85                	j	10005a00 <alloc::alloc::Global::alloc_impl+0x5c>

10005a92 <alloc::raw_vec::RawVecInner<A>::deallocate>:
    /// This function deallocates the owned allocation, but does not update `ptr` or `cap` to
    /// prevent double-free or use-after-free. Essentially, do not do anything with the caller
    /// after this function returns.
    /// Ideally this function would take `self` by move, but it cannot because it exists to be
    /// called from a `Drop` impl.
    unsafe fn deallocate(&mut self, elem_layout: Layout) {
10005a92:	7179                	addi	sp,sp,-48
10005a94:	d606                	sw	ra,44(sp)
10005a96:	86b2                	mv	a3,a2
10005a98:	862e                	mv	a2,a1
10005a9a:	85aa                	mv	a1,a0
10005a9c:	c22e                	sw	a1,4(sp)
10005a9e:	ca2e                	sw	a1,20(sp)
10005aa0:	cc32                	sw	a2,24(sp)
10005aa2:	ce36                	sw	a3,28(sp)
10005aa4:	0028                	addi	a0,sp,8
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
10005aa6:	00000097          	auipc	ra,0x0
10005aaa:	02e080e7          	jalr	46(ra) # 10005ad4 <alloc::raw_vec::RawVecInner<A>::current_memory>
10005aae:	4532                	lw	a0,12(sp)
10005ab0:	cd19                	beqz	a0,10005ace <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
10005ab2:	a009                	j	10005ab4 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
10005ab4:	4512                	lw	a0,4(sp)
10005ab6:	45a2                	lw	a1,8(sp)
10005ab8:	d02e                	sw	a1,32(sp)
10005aba:	4632                	lw	a2,12(sp)
10005abc:	46c2                	lw	a3,16(sp)
10005abe:	d232                	sw	a2,36(sp)
10005ac0:	d436                	sw	a3,40(sp)
            unsafe {
                self.alloc.deallocate(ptr, layout);
10005ac2:	0521                	addi	a0,a0,8
10005ac4:	00000097          	auipc	ra,0x0
10005ac8:	2b4080e7          	jalr	692(ra) # 10005d78 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
10005acc:	a009                	j	10005ace <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
            }
        }
    }
10005ace:	50b2                	lw	ra,44(sp)
10005ad0:	6145                	addi	sp,sp,48
10005ad2:	8082                	ret

10005ad4 <alloc::raw_vec::RawVecInner<A>::current_memory>:
    fn current_memory(&self, elem_layout: Layout) -> Option<(NonNull<u8>, Layout)> {
10005ad4:	7159                	addi	sp,sp,-112
10005ad6:	d686                	sw	ra,108(sp)
10005ad8:	c82e                	sw	a1,16(sp)
10005ada:	ca2a                	sw	a0,20(sp)
10005adc:	ce32                	sw	a2,28(sp)
10005ade:	d036                	sw	a3,32(sp)
10005ae0:	de2e                	sw	a1,60(sp)
10005ae2:	0868                	addi	a0,sp,28
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10005ae4:	c0aa                	sw	a0,64(sp)
        self.size
10005ae6:	5502                	lw	a0,32(sp)
10005ae8:	cc2a                	sw	a0,24(sp)
10005aea:	c2aa                	sw	a0,68(sp)
10005aec:	e511                	bnez	a0,10005af8 <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
10005aee:	a009                	j	10005af0 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10005af0:	45d2                	lw	a1,20(sp)
10005af2:	4501                	li	a0,0
            None
10005af4:	c1c8                	sw	a0,4(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10005af6:	a839                	j	10005b14 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
10005af8:	4542                	lw	a0,16(sp)
10005afa:	4108                	lw	a0,0(a0)
10005afc:	c4aa                	sw	a0,72(sp)
10005afe:	e119                	bnez	a0,10005b04 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10005b00:	a009                	j	10005b02 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10005b02:	b7fd                	j	10005af0 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10005b04:	4542                	lw	a0,16(sp)
10005b06:	086c                	addi	a1,sp,28
                let alloc_size = elem_layout.size().unchecked_mul(self.cap.as_inner());
10005b08:	c6ae                	sw	a1,76(sp)
10005b0a:	4108                	lw	a0,0(a0)
10005b0c:	c62a                	sw	a0,12(sp)
10005b0e:	c8aa                	sw	a0,80(sp)

            #[inline]
            pub const fn as_inner(self) -> $int {
                // SAFETY: This is a transparent wrapper, so unwrapping it is sound
                // (Not using `.0` due to MCP#807.)
                unsafe { crate::mem::transmute(self) }
10005b10:	caaa                	sw	a0,84(sp)
10005b12:	a021                	j	10005b1a <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
    }
10005b14:	50b6                	lw	ra,108(sp)
10005b16:	6165                	addi	sp,sp,112
10005b18:	8082                	ret
10005b1a:	4562                	lw	a0,24(sp)
10005b1c:	45b2                	lw	a1,12(sp)
                precondition_check($($arg,)*);
10005b1e:	00000097          	auipc	ra,0x0
10005b22:	744080e7          	jalr	1860(ra) # 10006262 <core::num::<impl usize>::unchecked_mul::precondition_check>
10005b26:	45b2                	lw	a1,12(sp)
10005b28:	4562                	lw	a0,24(sp)
                intrinsics::unchecked_mul(self, rhs)
10005b2a:	02b50533          	mul	a0,a0,a1
10005b2e:	d22a                	sw	a0,36(sp)
                let layout = Layout::from_size_align_unchecked(alloc_size, elem_layout.align());
10005b30:	5512                	lw	a0,36(sp)
10005b32:	ccaa                	sw	a0,88(sp)
10005b34:	0868                	addi	a0,sp,28
10005b36:	ceaa                	sw	a0,92(sp)
        self.align.as_usize()
10005b38:	4572                	lw	a0,28(sp)
10005b3a:	dc2a                	sw	a0,56(sp)
10005b3c:	5562                	lw	a0,56(sp)
10005b3e:	d42a                	sw	a0,40(sp)
            if ::core::ub_checks::$kind() {
10005b40:	a009                	j	10005b42 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
                precondition_check($($arg,)*);
10005b42:	5512                	lw	a0,36(sp)
10005b44:	55a2                	lw	a1,40(sp)
10005b46:	00000097          	auipc	ra,0x0
10005b4a:	c08080e7          	jalr	-1016(ra) # 1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005b4e:	a009                	j	10005b50 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
10005b50:	45d2                	lw	a1,20(sp)
10005b52:	46c2                	lw	a3,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005b54:	5622                	lw	a2,40(sp)
10005b56:	5512                	lw	a0,36(sp)
10005b58:	d0b2                	sw	a2,96(sp)
10005b5a:	d2aa                	sw	a0,100(sp)
                Some((self.ptr.into(), layout))
10005b5c:	42d4                	lw	a3,4(a3)
10005b5e:	d4b6                	sw	a3,104(sp)
10005b60:	d636                	sw	a3,44(sp)
10005b62:	d832                	sw	a2,48(sp)
10005b64:	da2a                	sw	a0,52(sp)
10005b66:	5552                	lw	a0,52(sp)
10005b68:	c588                	sw	a0,8(a1)
10005b6a:	5542                	lw	a0,48(sp)
10005b6c:	c1c8                	sw	a0,4(a1)
10005b6e:	5532                	lw	a0,44(sp)
10005b70:	c188                	sw	a0,0(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10005b72:	b74d                	j	10005b14 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

10005b74 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
    fn try_allocate_in(
10005b74:	7115                	addi	sp,sp,-224
10005b76:	cf86                	sw	ra,220(sp)
10005b78:	87b2                	mv	a5,a2
10005b7a:	862e                	mv	a2,a1
10005b7c:	c632                	sw	a2,12(sp)
10005b7e:	c82a                	sw	a0,16(sp)
10005b80:	10009537          	lui	a0,0x10009
10005b84:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005b88:	79c50513          	addi	a0,a0,1948
10005b8c:	4148                	lw	a0,4(a0)
10005b8e:	00f10b23          	sb	a5,22(sp)
10005b92:	cc36                	sw	a3,24(sp)
10005b94:	ce3a                	sw	a4,28(sp)
10005b96:	d6b2                	sw	a2,108(sp)
    fn into(self) -> U {
10005b98:	dcae                	sw	a1,120(sp)
10005b9a:	deaa                	sw	a0,124(sp)
    reason = "Uncertain how much info should be exposed",
    issue = "48043"
)]
impl From<TryReserveErrorKind> for TryReserveError {
    #[inline]
    fn from(kind: TryReserveErrorKind) -> Self {
10005b9c:	c12e                	sw	a1,128(sp)
10005b9e:	c32a                	sw	a0,132(sp)
10005ba0:	c52e                	sw	a1,136(sp)
10005ba2:	c72a                	sw	a0,140(sp)
10005ba4:	c92e                	sw	a1,144(sp)
10005ba6:	cb2a                	sw	a0,148(sp)
        let layout = match layout_array(capacity, elem_layout) {
10005ba8:	45e2                	lw	a1,24(sp)
10005baa:	4572                	lw	a0,28(sp)
10005bac:	da2e                	sw	a1,52(sp)
10005bae:	dc2a                	sw	a0,56(sp)
10005bb0:	08e8                	addi	a0,sp,92
10005bb2:	184c                	addi	a1,sp,52
    }
}

#[inline]
fn layout_array(cap: usize, elem_layout: Layout) -> Result<Layout, TryReserveError> {
    elem_layout.repeat(cap).map(|(layout, _pad)| layout).map_err(|_| CapacityOverflow.into())
10005bb4:	00000097          	auipc	ra,0x0
10005bb8:	bd2080e7          	jalr	-1070(ra) # 10005786 <core::alloc::layout::Layout::repeat>
        match self {
10005bbc:	4576                	lw	a0,92(sp)
10005bbe:	cd1d                	beqz	a0,10005bfc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
10005bc0:	a009                	j	10005bc2 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
            Ok(t) => Ok(op(t)),
10005bc2:	45f6                	lw	a1,92(sp)
10005bc4:	5506                	lw	a0,96(sp)
10005bc6:	cd2e                	sw	a1,152(sp)
10005bc8:	cf2a                	sw	a0,156(sp)
10005bca:	5616                	lw	a2,100(sp)
10005bcc:	d132                	sw	a2,160(sp)
10005bce:	caae                	sw	a1,84(sp)
10005bd0:	ccaa                	sw	a0,88(sp)
            Ok(t) => Ok(t),
10005bd2:	45d6                	lw	a1,84(sp)
10005bd4:	4566                	lw	a0,88(sp)
10005bd6:	d32e                	sw	a1,164(sp)
10005bd8:	d52a                	sw	a0,168(sp)
10005bda:	d62e                	sw	a1,44(sp)
10005bdc:	d82a                	sw	a0,48(sp)
10005bde:	4501                	li	a0,0
10005be0:	d42a                	sw	a0,40(sp)
            Ok(layout) => layout,
10005be2:	55b2                	lw	a1,44(sp)
10005be4:	c22e                	sw	a1,4(sp)
10005be6:	5542                	lw	a0,48(sp)
10005be8:	c42a                	sw	a0,8(sp)
10005bea:	d72e                	sw	a1,172(sp)
10005bec:	d92a                	sw	a0,176(sp)
10005bee:	d02e                	sw	a1,32(sp)
10005bf0:	d22a                	sw	a0,36(sp)
10005bf2:	100c                	addi	a1,sp,32
        if layout.size() == 0 {
10005bf4:	db2e                	sw	a1,180(sp)
        self.size
10005bf6:	dd2a                	sw	a0,184(sp)
10005bf8:	c505                	beqz	a0,10005c20 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
10005bfa:	a83d                	j	10005c38 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
10005bfc:	45c2                	lw	a1,16(sp)
            Err(e) => Err(e),
10005bfe:	10009637          	lui	a2,0x10009
10005c02:	79c62703          	lw	a4,1948(a2) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005c06:	79c60513          	addi	a0,a2,1948
10005c0a:	4154                	lw	a3,4(a0)
10005c0c:	caba                	sw	a4,84(sp)
10005c0e:	ccb6                	sw	a3,88(sp)
            Err(_) => return Err(CapacityOverflow.into()),
10005c10:	79c62603          	lw	a2,1948(a2)
10005c14:	4148                	lw	a0,4(a0)
10005c16:	c1d0                	sw	a2,4(a1)
10005c18:	c588                	sw	a0,8(a1)
10005c1a:	4505                	li	a0,1
10005c1c:	c188                	sw	a0,0(a1)
    }
10005c1e:	a0c1                	j	10005cde <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10005c20:	45c2                	lw	a1,16(sp)
10005c22:	0828                	addi	a0,sp,24
            return Ok(Self::new_in(alloc, elem_layout.align()));
10005c24:	df2a                	sw	a0,188(sp)
        self.align.as_usize()
10005c26:	4562                	lw	a0,24(sp)
10005c28:	d4aa                	sw	a0,104(sp)
10005c2a:	5626                	lw	a2,104(sp)
10005c2c:	c1b2                	sw	a2,192(sp)
10005c2e:	4501                	li	a0,0
10005c30:	c1c8                	sw	a0,4(a1)
10005c32:	c590                	sw	a2,8(a1)
10005c34:	c188                	sw	a0,0(a1)
    }
10005c36:	a039                	j	10005c44 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10005c38:	4522                	lw	a0,8(sp)
10005c3a:	100c                	addi	a1,sp,32
        if let Err(err) = alloc_guard(layout.size()) {
10005c3c:	c3ae                	sw	a1,196(sp)
    if usize::BITS < 64 && alloc_size > isize::MAX as usize {
10005c3e:	00054b63          	bltz	a0,10005c54 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
10005c42:	a021                	j	10005c4a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
    }
10005c44:	40fe                	lw	ra,220(sp)
10005c46:	612d                	addi	sp,sp,224
10005c48:	8082                	ret
        let result = match init {
10005c4a:	01614503          	lbu	a0,22(sp)
10005c4e:	8905                	andi	a0,a0,1
10005c50:	c50d                	beqz	a0,10005c7a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
10005c52:	a83d                	j	10005c90 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
10005c54:	45c2                	lw	a1,16(sp)
        Err(CapacityOverflow.into())
10005c56:	10009537          	lui	a0,0x10009
10005c5a:	79c52603          	lw	a2,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10005c5e:	79c50513          	addi	a0,a0,1948
10005c62:	4148                	lw	a0,4(a0)
10005c64:	de32                	sw	a2,60(sp)
10005c66:	c0aa                	sw	a0,64(sp)
        if let Err(err) = alloc_guard(layout.size()) {
10005c68:	5672                	lw	a2,60(sp)
10005c6a:	4506                	lw	a0,64(sp)
10005c6c:	cbb2                	sw	a2,212(sp)
10005c6e:	cdaa                	sw	a0,216(sp)
            return Err(err);
10005c70:	c1d0                	sw	a2,4(a1)
10005c72:	c588                	sw	a0,8(a1)
10005c74:	4505                	li	a0,1
10005c76:	c188                	sw	a0,0(a1)
10005c78:	a095                	j	10005cdc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
10005c7a:	4622                	lw	a2,8(sp)
10005c7c:	4592                	lw	a1,4(sp)
10005c7e:	01710513          	addi	a0,sp,23
            AllocInit::Uninitialized => alloc.allocate(layout),
10005c82:	00000097          	auipc	ra,0x0
10005c86:	154080e7          	jalr	340(ra) # 10005dd6 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
10005c8a:	c2aa                	sw	a0,68(sp)
10005c8c:	c4ae                	sw	a1,72(sp)
10005c8e:	a821                	j	10005ca6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
10005c90:	4622                	lw	a2,8(sp)
10005c92:	4592                	lw	a1,4(sp)
10005c94:	01710513          	addi	a0,sp,23
            AllocInit::Zeroed => alloc.allocate_zeroed(layout),
10005c98:	00000097          	auipc	ra,0x0
10005c9c:	124080e7          	jalr	292(ra) # 10005dbc <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
10005ca0:	c2aa                	sw	a0,68(sp)
10005ca2:	c4ae                	sw	a1,72(sp)
10005ca4:	a009                	j	10005ca6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
        let ptr = match result {
10005ca6:	4516                	lw	a0,68(sp)
10005ca8:	cd11                	beqz	a0,10005cc4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
10005caa:	a009                	j	10005cac <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
10005cac:	45c2                	lw	a1,16(sp)
10005cae:	4632                	lw	a2,12(sp)
            Ok(ptr) => ptr,
10005cb0:	4516                	lw	a0,68(sp)
10005cb2:	46a6                	lw	a3,72(sp)
10005cb4:	c5aa                	sw	a0,200(sp)
10005cb6:	c7b6                	sw	a3,204(sp)
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
10005cb8:	c9aa                	sw	a0,208(sp)
        Ok(Self {
10005cba:	c1d0                	sw	a2,4(a1)
10005cbc:	c588                	sw	a0,8(a1)
10005cbe:	4501                	li	a0,0
10005cc0:	c188                	sw	a0,0(a1)
    }
10005cc2:	b749                	j	10005c44 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10005cc4:	45c2                	lw	a1,16(sp)
10005cc6:	4522                	lw	a0,8(sp)
10005cc8:	4612                	lw	a2,4(sp)
            Err(_) => return Err(AllocError { layout, non_exhaustive: () }.into()),
10005cca:	c6b2                	sw	a2,76(sp)
10005ccc:	c8aa                	sw	a0,80(sp)
        Self { kind }
10005cce:	4636                	lw	a2,76(sp)
10005cd0:	4546                	lw	a0,80(sp)
10005cd2:	c1d0                	sw	a2,4(a1)
10005cd4:	c588                	sw	a0,8(a1)
10005cd6:	4505                	li	a0,1
10005cd8:	c188                	sw	a0,0(a1)
10005cda:	a009                	j	10005cdc <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
    }
10005cdc:	a009                	j	10005cde <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10005cde:	b79d                	j	10005c44 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

10005ce0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
    fn with_capacity_in(capacity: usize, alloc: A, elem_layout: Layout) -> Self {
10005ce0:	7159                	addi	sp,sp,-112
10005ce2:	d686                	sw	ra,108(sp)
10005ce4:	c436                	sw	a3,8(sp)
10005ce6:	8732                	mv	a4,a2
10005ce8:	c63a                	sw	a4,12(sp)
10005cea:	86ae                	mv	a3,a1
10005cec:	c836                	sw	a3,16(sp)
10005cee:	85aa                	mv	a1,a0
10005cf0:	ca2e                	sw	a1,20(sp)
10005cf2:	dc2e                	sw	a1,56(sp)
10005cf4:	c0b6                	sw	a3,64(sp)
10005cf6:	c2ba                	sw	a4,68(sp)
10005cf8:	4601                	li	a2,0
    fn needs_to_grow(&self, len: usize, additional: usize, elem_layout: Layout) -> bool {
10005cfa:	c4b2                	sw	a2,72(sp)
        pub const fn wrapping_sub(self, rhs: Self) -> Self {
10005cfc:	c6b2                	sw	a2,76(sp)
10005cfe:	0828                	addi	a0,sp,24
        match Self::try_allocate_in(capacity, AllocInit::Uninitialized, alloc, elem_layout) {
10005d00:	00000097          	auipc	ra,0x0
10005d04:	e74080e7          	jalr	-396(ra) # 10005b74 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
10005d08:	4562                	lw	a0,24(sp)
10005d0a:	e10d                	bnez	a0,10005d2c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
10005d0c:	a009                	j	10005d0e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
10005d0e:	4532                	lw	a0,12(sp)
10005d10:	45c2                	lw	a1,16(sp)
            Ok(this) => {
10005d12:	46f2                	lw	a3,28(sp)
10005d14:	5602                	lw	a2,32(sp)
10005d16:	d236                	sw	a3,36(sp)
10005d18:	d432                	sw	a2,40(sp)
10005d1a:	1050                	addi	a2,sp,36
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
10005d1c:	c8b2                	sw	a2,80(sp)
10005d1e:	d62e                	sw	a1,44(sp)
10005d20:	d82a                	sw	a0,48(sp)
10005d22:	106c                	addi	a1,sp,44
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10005d24:	caae                	sw	a1,84(sp)
        self.size
10005d26:	ccaa                	sw	a0,88(sp)
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
10005d28:	c919                	beqz	a0,10005d3e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
10005d2a:	a829                	j	10005d44 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
10005d2c:	4622                	lw	a2,8(sp)
            Err(err) => handle_error(err),
10005d2e:	4572                	lw	a0,28(sp)
10005d30:	5582                	lw	a1,32(sp)
10005d32:	d2aa                	sw	a0,100(sp)
10005d34:	d4ae                	sw	a1,104(sp)
10005d36:	00001097          	auipc	ra,0x1
10005d3a:	b40080e7          	jalr	-1216(ra) # 10006876 <alloc::raw_vec::handle_error>
10005d3e:	557d                	li	a0,-1
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
10005d40:	da2a                	sw	a0,52(sp)
10005d42:	a029                	j	10005d4c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
10005d44:	5512                	lw	a0,36(sp)
10005d46:	ceaa                	sw	a0,92(sp)
10005d48:	da2a                	sw	a0,52(sp)
10005d4a:	a009                	j	10005d4c <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
10005d4c:	45d2                	lw	a1,20(sp)
            intrinsics::wrapping_sub(self, rhs)
10005d4e:	5552                	lw	a0,52(sp)
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10005d50:	00b53533          	sltu	a0,a0,a1
10005d54:	00154513          	xori	a0,a0,1
10005d58:	c22a                	sw	a0,4(sp)
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
10005d5a:	06a101a3          	sb	a0,99(sp)
            if ::core::ub_checks::$kind() {
10005d5e:	a009                	j	10005d60 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
10005d60:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005d62:	8905                	andi	a0,a0,1
10005d64:	00000097          	auipc	ra,0x0
10005d68:	5dc080e7          	jalr	1500(ra) # 10006340 <core::hint::assert_unchecked::precondition_check>
10005d6c:	a009                	j	10005d6e <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
                this
10005d6e:	5512                	lw	a0,36(sp)
10005d70:	55a2                	lw	a1,40(sp)
    }
10005d72:	50b6                	lw	ra,108(sp)
10005d74:	6165                	addi	sp,sp,112
10005d76:	8082                	ret

10005d78 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
10005d78:	7139                	addi	sp,sp,-64
10005d7a:	de06                	sw	ra,60(sp)
10005d7c:	c42e                	sw	a1,8(sp)
10005d7e:	c832                	sw	a2,16(sp)
10005d80:	ca36                	sw	a3,20(sp)
10005d82:	d22a                	sw	a0,36(sp)
10005d84:	d42e                	sw	a1,40(sp)
10005d86:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
10005d88:	d62a                	sw	a0,44(sp)
10005d8a:	4552                	lw	a0,20(sp)
10005d8c:	c62a                	sw	a0,12(sp)
10005d8e:	e509                	bnez	a0,10005d98 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
10005d90:	a009                	j	10005d92 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
10005d92:	50f2                	lw	ra,60(sp)
10005d94:	6121                	addi	sp,sp,64
10005d96:	8082                	ret
10005d98:	45b2                	lw	a1,12(sp)
10005d9a:	4522                	lw	a0,8(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005d9c:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
10005d9e:	46c2                	lw	a3,16(sp)
10005da0:	4652                	lw	a2,20(sp)
10005da2:	cc36                	sw	a3,24(sp)
10005da4:	ce32                	sw	a2,28(sp)
10005da6:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
10005da8:	da32                	sw	a2,52(sp)
10005daa:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
10005dac:	4642                	lw	a2,16(sp)
10005dae:	d032                	sw	a2,32(sp)
10005db0:	5602                	lw	a2,32(sp)
10005db2:	ffffb097          	auipc	ra,0xffffb
10005db6:	04c080e7          	jalr	76(ra) # 10000dfe <__rust_dealloc>
        if layout.size() != 0 {
10005dba:	bfe1                	j	10005d92 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

10005dbc <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005dbc:	1141                	addi	sp,sp,-16
10005dbe:	c606                	sw	ra,12(sp)
10005dc0:	c02a                	sw	a0,0(sp)
10005dc2:	c22e                	sw	a1,4(sp)
10005dc4:	c432                	sw	a2,8(sp)
10005dc6:	4685                	li	a3,1
        self.alloc_impl(layout, true)
10005dc8:	00000097          	auipc	ra,0x0
10005dcc:	bdc080e7          	jalr	-1060(ra) # 100059a4 <alloc::alloc::Global::alloc_impl>
    }
10005dd0:	40b2                	lw	ra,12(sp)
10005dd2:	0141                	addi	sp,sp,16
10005dd4:	8082                	ret

10005dd6 <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005dd6:	1141                	addi	sp,sp,-16
10005dd8:	c606                	sw	ra,12(sp)
10005dda:	c02a                	sw	a0,0(sp)
10005ddc:	c22e                	sw	a1,4(sp)
10005dde:	c432                	sw	a2,8(sp)
10005de0:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10005de2:	00000097          	auipc	ra,0x0
10005de6:	bc2080e7          	jalr	-1086(ra) # 100059a4 <alloc::alloc::Global::alloc_impl>
    }
10005dea:	40b2                	lw	ra,12(sp)
10005dec:	0141                	addi	sp,sp,16
10005dee:	8082                	ret

10005df0 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
    }
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T, A: Allocator> Drop for Vec<T, A> {
    fn drop(&mut self) {
10005df0:	1101                	addi	sp,sp,-32
10005df2:	ca2a                	sw	a0,20(sp)
        self.ptr.cast().as_non_null_ptr()
10005df4:	414c                	lw	a1,4(a0)
10005df6:	cc2e                	sw	a1,24(sp)
        unsafe {
            // use drop for [T]
            // use a raw slice to refer to the elements of the vector as weakest necessary type;
            // could avoid questions of validity in certain cases
            ptr::drop_in_place(ptr::slice_from_raw_parts_mut(self.as_mut_ptr(), self.len))
10005df8:	4508                	lw	a0,8(a0)
10005dfa:	c62a                	sw	a0,12(sp)
10005dfc:	ce2a                	sw	a0,28(sp)
10005dfe:	4501                	li	a0,0
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10005e00:	c82a                	sw	a0,16(sp)
10005e02:	a009                	j	10005e04 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
10005e04:	45b2                	lw	a1,12(sp)
10005e06:	4542                	lw	a0,16(sp)
10005e08:	00b50763          	beq	a0,a1,10005e16 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
10005e0c:	a009                	j	10005e0e <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
10005e0e:	4542                	lw	a0,16(sp)
10005e10:	0505                	addi	a0,a0,1
10005e12:	c82a                	sw	a0,16(sp)
10005e14:	bfc5                	j	10005e04 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
        }
        // RawVec handles deallocation
    }
10005e16:	6105                	addi	sp,sp,32
10005e18:	8082                	ret

10005e1a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
10005e1a:	1141                	addi	sp,sp,-16
10005e1c:	c606                	sw	ra,12(sp)
10005e1e:	c42a                	sw	a0,8(sp)
10005e20:	4605                	li	a2,1
        unsafe { self.inner.deallocate(T::LAYOUT) }
10005e22:	85b2                	mv	a1,a2
10005e24:	00000097          	auipc	ra,0x0
10005e28:	c6e080e7          	jalr	-914(ra) # 10005a92 <alloc::raw_vec::RawVecInner<A>::deallocate>
    }
10005e2c:	40b2                	lw	ra,12(sp)
10005e2e:	0141                	addi	sp,sp,16
10005e30:	8082                	ret

10005e32 <freertos_rust::task::TaskPriority::to_freertos>:
    fn to_freertos(&self) -> FreeRtosUBaseType {
10005e32:	1141                	addi	sp,sp,-16
10005e34:	c62a                	sw	a0,12(sp)
        self.0 as FreeRtosUBaseType
10005e36:	00054503          	lbu	a0,0(a0)
    }
10005e3a:	0141                	addi	sp,sp,16
10005e3c:	8082                	ret

10005e3e <freertos_rust::task::TaskBuilder::name>:
    pub fn name(&mut self, name: &str) -> &mut Self {
10005e3e:	1101                	addi	sp,sp,-32
10005e40:	ce06                	sw	ra,28(sp)
10005e42:	c02a                	sw	a0,0(sp)
10005e44:	c82a                	sw	a0,16(sp)
10005e46:	ca2e                	sw	a1,20(sp)
10005e48:	cc32                	sw	a2,24(sp)
        self.task_name = name.into();
10005e4a:	1000a6b7          	lui	a3,0x1000a
10005e4e:	77c68693          	addi	a3,a3,1916 # 1000a77c <.Lanon.020bddc9f1e9bf5e26381305f2840689.30>
10005e52:	0048                	addi	a0,sp,4
10005e54:	00000097          	auipc	ra,0x0
10005e58:	a3e080e7          	jalr	-1474(ra) # 10005892 <<T as core::convert::Into<U>>::into>
10005e5c:	4502                	lw	a0,0(sp)
10005e5e:	00000097          	auipc	ra,0x0
10005e62:	47a080e7          	jalr	1146(ra) # 100062d8 <core::ptr::drop_in_place<alloc::string::String>>
10005e66:	4502                	lw	a0,0(sp)
10005e68:	45b2                	lw	a1,12(sp)
10005e6a:	c50c                	sw	a1,8(a0)
10005e6c:	45a2                	lw	a1,8(sp)
10005e6e:	c14c                	sw	a1,4(a0)
10005e70:	4592                	lw	a1,4(sp)
10005e72:	c10c                	sw	a1,0(a0)
    }
10005e74:	40f2                	lw	ra,28(sp)
10005e76:	6105                	addi	sp,sp,32
10005e78:	8082                	ret

10005e7a <freertos_rust::task::Task::new>:
    pub fn new() -> TaskBuilder {
10005e7a:	1101                	addi	sp,sp,-32
10005e7c:	ce06                	sw	ra,28(sp)
10005e7e:	c62a                	sw	a0,12(sp)
            task_name: "rust_task".into(),
10005e80:	1000a5b7          	lui	a1,0x1000a
10005e84:	78c58593          	addi	a1,a1,1932 # 1000a78c <.Lanon.020bddc9f1e9bf5e26381305f2840689.31>
10005e88:	1000a6b7          	lui	a3,0x1000a
10005e8c:	79868693          	addi	a3,a3,1944 # 1000a798 <.Lanon.020bddc9f1e9bf5e26381305f2840689.32>
10005e90:	0808                	addi	a0,sp,16
10005e92:	4625                	li	a2,9
10005e94:	00000097          	auipc	ra,0x0
10005e98:	9fe080e7          	jalr	-1538(ra) # 10005892 <<T as core::convert::Into<U>>::into>
10005e9c:	45b2                	lw	a1,12(sp)
        TaskBuilder {
10005e9e:	4562                	lw	a0,24(sp)
10005ea0:	c588                	sw	a0,8(a1)
10005ea2:	4552                	lw	a0,20(sp)
10005ea4:	c1c8                	sw	a0,4(a1)
10005ea6:	4542                	lw	a0,16(sp)
10005ea8:	c188                	sw	a0,0(a1)
10005eaa:	40000513          	li	a0,1024
10005eae:	00a59623          	sh	a0,12(a1)
10005eb2:	4505                	li	a0,1
10005eb4:	00a58723          	sb	a0,14(a1)
    }
10005eb8:	40f2                	lw	ra,28(sp)
10005eba:	6105                	addi	sp,sp,32
10005ebc:	8082                	ret

10005ebe <freertos_rust::task::Task::spawn_inner>:
    unsafe fn spawn_inner<'a>(
10005ebe:	7119                	addi	sp,sp,-128
10005ec0:	de86                	sw	ra,124(sp)
10005ec2:	cc3e                	sw	a5,24(sp)
10005ec4:	ce3a                	sw	a4,28(sp)
10005ec6:	ca36                	sw	a3,20(sp)
10005ec8:	c632                	sw	a2,12(sp)
10005eca:	c42e                	sw	a1,8(sp)
10005ecc:	c22a                	sw	a0,4(sp)
10005ece:	030103a3          	sb	a6,39(sp)
10005ed2:	da2e                	sw	a1,52(sp)
10005ed4:	dc32                	sw	a2,56(sp)
10005ed6:	de36                	sw	a3,60(sp)
10005ed8:	c0ba                	sw	a4,64(sp)
10005eda:	04f11323          	sh	a5,70(sp)
10005ede:	daae                	sw	a1,116(sp)
10005ee0:	dcb2                	sw	a2,120(sp)
10005ee2:	4521                	li	a0,8
10005ee4:	4591                	li	a1,4
10005ee6:	00000097          	auipc	ra,0x0
10005eea:	a14080e7          	jalr	-1516(ra) # 100058fa <alloc::alloc::exchange_malloc>
10005eee:	45a2                	lw	a1,8(sp)
10005ef0:	4632                	lw	a2,12(sp)
10005ef2:	4772                	lw	a4,28(sp)
10005ef4:	46d2                	lw	a3,20(sp)
10005ef6:	c10c                	sw	a1,0(a0)
10005ef8:	c150                	sw	a2,4(a0)
        let f = Box::new(f);
10005efa:	d42a                	sw	a0,40(sp)
        let param_ptr = &*f as *const _ as *mut _;
10005efc:	5522                	lw	a0,40(sp)
10005efe:	c82a                	sw	a0,16(sp)
10005f00:	c4aa                	sw	a0,72(sp)
10005f02:	d2b6                	sw	a3,100(sp)
10005f04:	d4ba                	sw	a4,104(sp)
            let name = name.as_bytes();
10005f06:	c6b6                	sw	a3,76(sp)
10005f08:	c8ba                	sw	a4,80(sp)
            let name_len = name.len();
10005f0a:	caba                	sw	a4,84(sp)
10005f0c:	4501                	li	a0,0
            let mut task_handle = core::ptr::null();
10005f0e:	d62a                	sw	a0,44(sp)
10005f10:	d6b6                	sw	a3,108(sp)
10005f12:	d8ba                	sw	a4,112(sp)
10005f14:	02710513          	addi	a0,sp,39
                priority.to_freertos(),
10005f18:	00000097          	auipc	ra,0x0
10005f1c:	f1a080e7          	jalr	-230(ra) # 10005e32 <freertos_rust::task::TaskPriority::to_freertos>
10005f20:	45c2                	lw	a1,16(sp)
10005f22:	4652                	lw	a2,20(sp)
10005f24:	4762                	lw	a4,24(sp)
10005f26:	87aa                	mv	a5,a0
10005f28:	4572                	lw	a0,28(sp)
            let ret = freertos_rs_spawn_task(
10005f2a:	0ff57693          	zext.b	a3,a0
10005f2e:	10006537          	lui	a0,0x10006
10005f32:	f9650513          	addi	a0,a0,-106 # 10005f96 <freertos_rust::task::Task::spawn_inner::thread_start>
10005f36:	02c10813          	addi	a6,sp,44
10005f3a:	fffff097          	auipc	ra,0xfffff
10005f3e:	0ee080e7          	jalr	238(ra) # 10005028 <freertos_rs_spawn_task>
10005f42:	ccaa                	sw	a0,88(sp)
            (ret == 0, task_handle)
10005f44:	00153613          	seqz	a2,a0
10005f48:	55b2                	lw	a1,44(sp)
10005f4a:	d02e                	sw	a1,32(sp)
        let (success, task_handle) = {
10005f4c:	04c10fa3          	sb	a2,95(sp)
10005f50:	d0ae                	sw	a1,96(sp)
        if success {
10005f52:	c11d                	beqz	a0,10005f78 <freertos_rust::task::Task::spawn_inner+0xba>
10005f54:	a009                	j	10005f56 <freertos_rust::task::Task::spawn_inner+0x98>
10005f56:	4592                	lw	a1,4(sp)
10005f58:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
10005f5a:	02a109a3          	sb	a0,51(sp)
10005f5e:	03314503          	lbu	a0,51(sp)
10005f62:	00a580a3          	sb	a0,1(a1)
10005f66:	4505                	li	a0,1
10005f68:	00a58023          	sb	a0,0(a1)
10005f6c:	1028                	addi	a0,sp,40
    }
10005f6e:	00000097          	auipc	ra,0x0
10005f72:	348080e7          	jalr	840(ra) # 100062b6 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>
10005f76:	a829                	j	10005f90 <freertos_rust::task::Task::spawn_inner+0xd2>
            mem::forget(f);
10005f78:	5522                	lw	a0,40(sp)
10005f7a:	00000097          	auipc	ra,0x0
10005f7e:	2e0080e7          	jalr	736(ra) # 1000625a <core::mem::forget>
10005f82:	5502                	lw	a0,32(sp)
10005f84:	4592                	lw	a1,4(sp)
        Ok(Task { task_handle })
10005f86:	c1c8                	sw	a0,4(a1)
10005f88:	4501                	li	a0,0
10005f8a:	00a58023          	sb	a0,0(a1)
    }
10005f8e:	a009                	j	10005f90 <freertos_rust::task::Task::spawn_inner+0xd2>
10005f90:	50f6                	lw	ra,124(sp)
10005f92:	6109                	addi	sp,sp,128
10005f94:	8082                	ret

10005f96 <freertos_rust::task::Task::spawn_inner::thread_start>:
        extern "C" fn thread_start(main: *mut c_void) -> *mut c_void {
10005f96:	1101                	addi	sp,sp,-32
10005f98:	ce06                	sw	ra,28(sp)
10005f9a:	ca2a                	sw	a0,20(sp)
                    let b = Box::from_raw(main as *mut Box<dyn FnOnce(Task)>);
10005f9c:	00000097          	auipc	ra,0x0
10005fa0:	448080e7          	jalr	1096(ra) # 100063e4 <alloc::boxed::Box<T>::from_raw>
10005fa4:	c62a                	sw	a0,12(sp)
10005fa6:	cc2a                	sw	a0,24(sp)
                        task_handle: freertos_rs_get_current_task(),
10005fa8:	fffff097          	auipc	ra,0xfffff
10005fac:	154080e7          	jalr	340(ra) # 100050fc <freertos_rs_get_current_task>
10005fb0:	85aa                	mv	a1,a0
10005fb2:	4532                	lw	a0,12(sp)
                    b(Task {
10005fb4:	00000097          	auipc	ra,0x0
10005fb8:	540080e7          	jalr	1344(ra) # 100064f4 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10005fbc:	4501                	li	a0,0
10005fbe:	c82a                	sw	a0,16(sp)
                freertos_rs_delete_task(0 as *const _);
10005fc0:	fffff097          	auipc	ra,0xfffff
10005fc4:	11e080e7          	jalr	286(ra) # 100050de <freertos_rs_delete_task>
10005fc8:	4542                	lw	a0,16(sp)
        }
10005fca:	40f2                	lw	ra,28(sp)
10005fcc:	6105                	addi	sp,sp,32
10005fce:	8082                	ret

10005fd0 <freertos_rust::task::FreeRtosUtils::start_scheduler>:
            freertos_rs_invoke_configASSERT();
        }
    }
    pub fn start_scheduler() -> ! {
        unsafe {
            freertos_rs_vTaskStartScheduler();
10005fd0:	fffff097          	auipc	ra,0xfffff
10005fd4:	004080e7          	jalr	4(ra) # 10004fd4 <freertos_rs_vTaskStartScheduler>

10005fd8 <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005fd8:	7135                	addi	sp,sp,-160
10005fda:	cf06                	sw	ra,156(sp)
10005fdc:	ca3a                	sw	a4,20(sp)
10005fde:	cc36                	sw	a3,24(sp)
10005fe0:	ce32                	sw	a2,28(sp)
10005fe2:	d02e                	sw	a1,32(sp)
10005fe4:	d22a                	sw	a0,36(sp)
10005fe6:	daaa                	sw	a0,116(sp)
10005fe8:	dcae                	sw	a1,120(sp)
10005fea:	deb2                	sw	a2,124(sp)
10005fec:	c136                	sw	a3,128(sp)
10005fee:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10005ff0:	1000a537          	lui	a0,0x1000a
10005ff4:	7d450513          	addi	a0,a0,2004 # 1000a7d4 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
10005ff8:	c52a                	sw	a0,136(sp)
10005ffa:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10005ffc:	e32d                	bnez	a4,1000605e <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10005ffe:	a009                	j	10006000 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10006000:	4562                	lw	a0,24(sp)
10006002:	4585                	li	a1,1
10006004:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10006008:	d62a                	sw	a0,44(sp)
1000600a:	02b14603          	lbu	a2,43(sp)
1000600e:	02c109a3          	sb	a2,51(sp)
            return intrinsics::ctpop(self);
10006012:	00155613          	srli	a2,a0,0x1
10006016:	555556b7          	lui	a3,0x55555
1000601a:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
1000601e:	8e75                	and	a2,a2,a3
10006020:	40c50633          	sub	a2,a0,a2
10006024:	33333537          	lui	a0,0x33333
10006028:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
1000602c:	00d67533          	and	a0,a2,a3
10006030:	8209                	srli	a2,a2,0x2
10006032:	8e75                	and	a2,a2,a3
10006034:	9532                	add	a0,a0,a2
10006036:	00455613          	srli	a2,a0,0x4
1000603a:	9532                	add	a0,a0,a2
1000603c:	0f0f1637          	lui	a2,0xf0f1
10006040:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10006044:	8d71                	and	a0,a0,a2
10006046:	01010637          	lui	a2,0x1010
1000604a:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
1000604e:	02c50533          	mul	a0,a0,a2
10006052:	8161                	srli	a0,a0,0x18
10006054:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10006056:	4566                	lw	a0,88(sp)
10006058:	06b50563          	beq	a0,a1,100060c2 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
1000605c:	a8bd                	j	100060da <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
1000605e:	4562                	lw	a0,24(sp)
10006060:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10006062:	0015b593          	seqz	a1,a1
10006066:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000606a:	d62a                	sw	a0,44(sp)
1000606c:	02b14583          	lbu	a1,43(sp)
10006070:	02b109a3          	sb	a1,51(sp)
10006074:	00155593          	srli	a1,a0,0x1
10006078:	55555637          	lui	a2,0x55555
1000607c:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10006080:	8df1                	and	a1,a1,a2
10006082:	40b505b3          	sub	a1,a0,a1
10006086:	33333537          	lui	a0,0x33333
1000608a:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000608e:	00c5f533          	and	a0,a1,a2
10006092:	8189                	srli	a1,a1,0x2
10006094:	8df1                	and	a1,a1,a2
10006096:	952e                	add	a0,a0,a1
10006098:	00455593          	srli	a1,a0,0x4
1000609c:	952e                	add	a0,a0,a1
1000609e:	0f0f15b7          	lui	a1,0xf0f1
100060a2:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
100060a6:	8d6d                	and	a0,a0,a1
100060a8:	010105b7          	lui	a1,0x1010
100060ac:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
100060b0:	02b50533          	mul	a0,a0,a1
100060b4:	8161                	srli	a0,a0,0x18
100060b6:	ccaa                	sw	a0,88(sp)
100060b8:	4566                	lw	a0,88(sp)
100060ba:	4585                	li	a1,1
100060bc:	04b50f63          	beq	a0,a1,1000611a <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100060c0:	a829                	j	100060da <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100060c2:	4562                	lw	a0,24(sp)
100060c4:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100060c6:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100060c8:	157d                	addi	a0,a0,-1
100060ca:	caaa                	sw	a0,84(sp)
100060cc:	4546                	lw	a0,80(sp)
100060ce:	45d6                	lw	a1,84(sp)
100060d0:	8d6d                	and	a0,a0,a1
100060d2:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100060d4:	4536                	lw	a0,76(sp)
100060d6:	cd1d                	beqz	a0,10006114 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
100060d8:	a83d                	j	10006116 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
100060da:	1000a537          	lui	a0,0x1000a
100060de:	7d450513          	addi	a0,a0,2004 # 1000a7d4 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
100060e2:	da2a                	sw	a0,52(sp)
100060e4:	4505                	li	a0,1
100060e6:	dc2a                	sw	a0,56(sp)
100060e8:	10009537          	lui	a0,0x10009
100060ec:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
100060f0:	79c50513          	addi	a0,a0,1948
100060f4:	4148                	lw	a0,4(a0)
100060f6:	c2ae                	sw	a1,68(sp)
100060f8:	c4aa                	sw	a0,72(sp)
100060fa:	4511                	li	a0,4
100060fc:	de2a                	sw	a0,60(sp)
100060fe:	4501                	li	a0,0
10006100:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10006102:	1000b5b7          	lui	a1,0x1000b
10006106:	85458593          	addi	a1,a1,-1964 # 1000a854 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
1000610a:	1848                	addi	a0,sp,52
1000610c:	00001097          	auipc	ra,0x1
10006110:	fd0080e7          	jalr	-48(ra) # 100070dc <core::panicking::panic_fmt>
10006114:	a011                	j	10006118 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10006116:	a035                	j	10006142 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10006118:	a035                	j	10006144 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000611a:	4562                	lw	a0,24(sp)
1000611c:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000611e:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
10006120:	157d                	addi	a0,a0,-1
10006122:	caaa                	sw	a0,84(sp)
10006124:	4546                	lw	a0,80(sp)
10006126:	45d6                	lw	a1,84(sp)
10006128:	8d6d                	and	a0,a0,a1
1000612a:	c6aa                	sw	a0,76(sp)
1000612c:	4536                	lw	a0,76(sp)
1000612e:	f565                	bnez	a0,10006116 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10006130:	a009                	j	10006132 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10006132:	03314503          	lbu	a0,51(sp)
10006136:	8905                	andi	a0,a0,1
10006138:	f165                	bnez	a0,10006118 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000613a:	a009                	j	1000613c <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
1000613c:	4546                	lw	a0,80(sp)
1000613e:	e119                	bnez	a0,10006144 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10006140:	a009                	j	10006142 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10006142:	a0ed                	j	1000622c <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10006144:	4562                	lw	a0,24(sp)
10006146:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
10006148:	c92e                	sw	a1,144(sp)
1000614a:	02b14583          	lbu	a1,43(sp)
1000614e:	c82e                	sw	a1,16(sp)
10006150:	08b10ba3          	sb	a1,151(sp)
10006154:	00155593          	srli	a1,a0,0x1
10006158:	55555637          	lui	a2,0x55555
1000615c:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10006160:	8df1                	and	a1,a1,a2
10006162:	40b505b3          	sub	a1,a0,a1
10006166:	33333537          	lui	a0,0x33333
1000616a:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000616e:	00c5f533          	and	a0,a1,a2
10006172:	8189                	srli	a1,a1,0x2
10006174:	8df1                	and	a1,a1,a2
10006176:	952e                	add	a0,a0,a1
10006178:	00455593          	srli	a1,a0,0x4
1000617c:	952e                	add	a0,a0,a1
1000617e:	0f0f15b7          	lui	a1,0xf0f1
10006182:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10006186:	8d6d                	and	a0,a0,a1
10006188:	010105b7          	lui	a1,0x1010
1000618c:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10006190:	02b50533          	mul	a0,a0,a1
10006194:	8161                	srli	a0,a0,0x18
10006196:	cd2a                	sw	a0,152(sp)
10006198:	456a                	lw	a0,152(sp)
1000619a:	4585                	li	a1,1
        if !align.is_power_of_two() {
1000619c:	00b51a63          	bne	a0,a1,100061b0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100061a0:	a009                	j	100061a2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100061a2:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100061a4:	85aa                	mv	a1,a0
100061a6:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
100061a8:	45d6                	lw	a1,84(sp)
100061aa:	8d6d                	and	a0,a0,a1
100061ac:	cd1d                	beqz	a0,100061ea <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
100061ae:	a091                	j	100061f2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
100061b0:	1000a537          	lui	a0,0x1000a
100061b4:	7d450513          	addi	a0,a0,2004 # 1000a7d4 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
100061b8:	ceaa                	sw	a0,92(sp)
100061ba:	4505                	li	a0,1
100061bc:	d0aa                	sw	a0,96(sp)
100061be:	10009537          	lui	a0,0x10009
100061c2:	79c52583          	lw	a1,1948(a0) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
100061c6:	79c50513          	addi	a0,a0,1948
100061ca:	4148                	lw	a0,4(a0)
100061cc:	d6ae                	sw	a1,108(sp)
100061ce:	d8aa                	sw	a0,112(sp)
100061d0:	4511                	li	a0,4
100061d2:	d2aa                	sw	a0,100(sp)
100061d4:	4501                	li	a0,0
100061d6:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100061d8:	1000b5b7          	lui	a1,0x1000b
100061dc:	85458593          	addi	a1,a1,-1964 # 1000a854 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
100061e0:	08e8                	addi	a0,sp,92
100061e2:	00001097          	auipc	ra,0x1
100061e6:	efa080e7          	jalr	-262(ra) # 100070dc <core::panicking::panic_fmt>
100061ea:	4542                	lw	a0,16(sp)
100061ec:	8905                	andi	a0,a0,1
100061ee:	e511                	bnez	a0,100061fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
100061f0:	a011                	j	100061f4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
100061f2:	a029                	j	100061fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100061f4:	4532                	lw	a0,12(sp)
100061f6:	e501                	bnez	a0,100061fe <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100061f8:	a011                	j	100061fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100061fa:	a011                	j	100061fe <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100061fc:	a805                	j	1000622c <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100061fe:	46d2                	lw	a3,20(sp)
10006200:	4672                	lw	a2,28(sp)
10006202:	5582                	lw	a1,32(sp)
10006204:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10006206:	fffff097          	auipc	ra,0xfffff
1000620a:	60e080e7          	jalr	1550(ra) # 10005814 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
1000620e:	ed01                	bnez	a0,10006226 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10006210:	a009                	j	10006212 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006212:	1000b537          	lui	a0,0x1000b
10006216:	86450513          	addi	a0,a0,-1948 # 1000a864 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.11>
1000621a:	11b00593          	li	a1,283
1000621e:	00001097          	auipc	ra,0x1
10006222:	f6a080e7          	jalr	-150(ra) # 10007188 <core::panicking::panic_nounwind>
            }
10006226:	40fa                	lw	ra,156(sp)
10006228:	610d                	addi	sp,sp,160
1000622a:	8082                	ret
1000622c:	b7dd                	j	10006212 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

1000622e <core::fmt::Arguments::new_v1>:
    pub const fn new_v1<const P: usize, const A: usize>(
1000622e:	1141                	addi	sp,sp,-16
10006230:	c22e                	sw	a1,4(sp)
10006232:	85aa                	mv	a1,a0
10006234:	4512                	lw	a0,4(sp)
10006236:	c42a                	sw	a0,8(sp)
10006238:	c632                	sw	a2,12(sp)
        Arguments { pieces, fmt: None, args }
1000623a:	c188                	sw	a0,0(a1)
1000623c:	4505                	li	a0,1
1000623e:	c1c8                	sw	a0,4(a1)
10006240:	100096b7          	lui	a3,0x10009
10006244:	79c6a703          	lw	a4,1948(a3) # 1000979c <.Lanon.0acfe9cc3772b410de3b2b032a62e97e.0+0x16>
10006248:	79c68693          	addi	a3,a3,1948
1000624c:	42d4                	lw	a3,4(a3)
1000624e:	c998                	sw	a4,16(a1)
10006250:	c9d4                	sw	a3,20(a1)
10006252:	c590                	sw	a2,8(a1)
10006254:	c5c8                	sw	a0,12(a1)
    }
10006256:	0141                	addi	sp,sp,16
10006258:	8082                	ret

1000625a <core::mem::forget>:
/// [ub]: ../../reference/behavior-considered-undefined.html
#[inline]
#[rustc_const_stable(feature = "const_forget", since = "1.46.0")]
#[stable(feature = "rust1", since = "1.0.0")]
#[cfg_attr(not(test), rustc_diagnostic_item = "mem_forget")]
pub const fn forget<T>(t: T) {
1000625a:	1141                	addi	sp,sp,-16
1000625c:	c62a                	sw	a0,12(sp)
    let _ = ManuallyDrop::new(t);
}
1000625e:	0141                	addi	sp,sp,16
10006260:	8082                	ret

10006262 <core::num::<impl usize>::unchecked_mul::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006262:	1141                	addi	sp,sp,-16
10006264:	c42a                	sw	a0,8(sp)
10006266:	c62e                	sw	a1,12(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10006268:	02b53533          	mulhu	a0,a0,a1
                ) => !lhs.overflowing_mul(rhs).1,
1000626c:	e501                	bnez	a0,10006274 <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
1000626e:	a009                	j	10006270 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
            }
10006270:	0141                	addi	sp,sp,16
10006272:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006274:	1000b537          	lui	a0,0x1000b
10006278:	97f50513          	addi	a0,a0,-1665 # 1000a97f <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.13>
1000627c:	0ba00593          	li	a1,186
10006280:	00001097          	auipc	ra,0x1
10006284:	f08080e7          	jalr	-248(ra) # 10007188 <core::panicking::panic_nounwind>

10006288 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>:
10006288:	1101                	addi	sp,sp,-32
1000628a:	ce06                	sw	ra,28(sp)
1000628c:	c62a                	sw	a0,12(sp)
1000628e:	cc2a                	sw	a0,24(sp)
10006290:	410c                	lw	a1,0(a0)
10006292:	c82e                	sw	a1,16(sp)
10006294:	4148                	lw	a0,4(a0)
10006296:	4108                	lw	a0,0(a0)
10006298:	ca2a                	sw	a0,20(sp)
1000629a:	c511                	beqz	a0,100062a6 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
1000629c:	a009                	j	1000629e <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x16>
1000629e:	45d2                	lw	a1,20(sp)
100062a0:	4542                	lw	a0,16(sp)
100062a2:	9582                	jalr	a1
100062a4:	a009                	j	100062a6 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
100062a6:	4532                	lw	a0,12(sp)
100062a8:	00000097          	auipc	ra,0x0
100062ac:	15a080e7          	jalr	346(ra) # 10006402 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
100062b0:	40f2                	lw	ra,28(sp)
100062b2:	6105                	addi	sp,sp,32
100062b4:	8082                	ret

100062b6 <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>:
100062b6:	1141                	addi	sp,sp,-16
100062b8:	c606                	sw	ra,12(sp)
100062ba:	c22a                	sw	a0,4(sp)
100062bc:	c42a                	sw	a0,8(sp)
100062be:	4108                	lw	a0,0(a0)
100062c0:	00000097          	auipc	ra,0x0
100062c4:	fc8080e7          	jalr	-56(ra) # 10006288 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>
100062c8:	4512                	lw	a0,4(sp)
100062ca:	00000097          	auipc	ra,0x0
100062ce:	19e080e7          	jalr	414(ra) # 10006468 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
100062d2:	40b2                	lw	ra,12(sp)
100062d4:	0141                	addi	sp,sp,16
100062d6:	8082                	ret

100062d8 <core::ptr::drop_in_place<alloc::string::String>>:
100062d8:	1141                	addi	sp,sp,-16
100062da:	c606                	sw	ra,12(sp)
100062dc:	c42a                	sw	a0,8(sp)
100062de:	00000097          	auipc	ra,0x0
100062e2:	00e080e7          	jalr	14(ra) # 100062ec <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
100062e6:	40b2                	lw	ra,12(sp)
100062e8:	0141                	addi	sp,sp,16
100062ea:	8082                	ret

100062ec <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
100062ec:	1141                	addi	sp,sp,-16
100062ee:	c606                	sw	ra,12(sp)
100062f0:	c22a                	sw	a0,4(sp)
100062f2:	c42a                	sw	a0,8(sp)
100062f4:	00000097          	auipc	ra,0x0
100062f8:	afc080e7          	jalr	-1284(ra) # 10005df0 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
100062fc:	4512                	lw	a0,4(sp)
100062fe:	00000097          	auipc	ra,0x0
10006302:	00e080e7          	jalr	14(ra) # 1000630c <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
10006306:	40b2                	lw	ra,12(sp)
10006308:	0141                	addi	sp,sp,16
1000630a:	8082                	ret

1000630c <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
1000630c:	1141                	addi	sp,sp,-16
1000630e:	c606                	sw	ra,12(sp)
10006310:	c42a                	sw	a0,8(sp)
10006312:	00000097          	auipc	ra,0x0
10006316:	b08080e7          	jalr	-1272(ra) # 10005e1a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
1000631a:	40b2                	lw	ra,12(sp)
1000631c:	0141                	addi	sp,sp,16
1000631e:	8082                	ret

10006320 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006320:	1141                	addi	sp,sp,-16
10006322:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
10006324:	ed01                	bnez	a0,1000633c <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10006326:	a009                	j	10006328 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10006328:	1000b537          	lui	a0,0x1000b
1000632c:	a3950513          	addi	a0,a0,-1479 # 1000aa39 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.14>
10006330:	0d200593          	li	a1,210
10006334:	00001097          	auipc	ra,0x1
10006338:	e54080e7          	jalr	-428(ra) # 10007188 <core::panicking::panic_nounwind>
            }
1000633c:	0141                	addi	sp,sp,16
1000633e:	8082                	ret

10006340 <core::hint::assert_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10006340:	1141                	addi	sp,sp,-16
10006342:	00a107a3          	sb	a0,15(sp)
            (cond: bool = cond) => cond,
10006346:	ed01                	bnez	a0,1000635e <core::hint::assert_unchecked::precondition_check+0x1e>
10006348:	a009                	j	1000634a <core::hint::assert_unchecked::precondition_check+0xa>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000634a:	1000b537          	lui	a0,0x1000b
1000634e:	b0b50513          	addi	a0,a0,-1269 # 1000ab0b <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.17>
10006352:	0dd00593          	li	a1,221
10006356:	00001097          	auipc	ra,0x1
1000635a:	e32080e7          	jalr	-462(ra) # 10007188 <core::panicking::panic_nounwind>
            }
1000635e:	0141                	addi	sp,sp,16
10006360:	8082                	ret

10006362 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
    }

    #[cfg(not(no_global_oom_handling))]
    impl<T: Copy> ConvertVec for T {
        #[inline]
        fn to_vec<A: Allocator>(s: &[Self], alloc: A) -> Vec<Self, A> {
10006362:	7139                	addi	sp,sp,-64
10006364:	de06                	sw	ra,60(sp)
10006366:	c032                	sw	a2,0(sp)
10006368:	c42e                	sw	a1,8(sp)
1000636a:	862a                	mv	a2,a0
1000636c:	4502                	lw	a0,0(sp)
1000636e:	c232                	sw	a2,4(sp)
10006370:	ce2e                	sw	a1,28(sp)
10006372:	d02a                	sw	a0,32(sp)
            let mut v = Vec::with_capacity_in(s.len(), alloc);
10006374:	d42a                	sw	a0,40(sp)
            inner: RawVecInner::with_capacity_in(capacity, alloc, T::LAYOUT),
10006376:	1000b6b7          	lui	a3,0x1000b
1000637a:	c5868693          	addi	a3,a3,-936 # 1000ac58 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.26>
1000637e:	4605                	li	a2,1
10006380:	85b2                	mv	a1,a2
10006382:	00000097          	auipc	ra,0x0
10006386:	95e080e7          	jalr	-1698(ra) # 10005ce0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
1000638a:	862a                	mv	a2,a0
1000638c:	852e                	mv	a0,a1
1000638e:	45a2                	lw	a1,8(sp)
        Vec { buf: RawVec::with_capacity_in(capacity, alloc), len: 0 }
10006390:	c832                	sw	a2,16(sp)
10006392:	ca2a                	sw	a0,20(sp)
10006394:	4501                	li	a0,0
10006396:	cc2a                	sw	a0,24(sp)
    #[rustc_never_returns_null_ptr]
    #[rustc_as_ptr]
    #[inline(always)]
    #[must_use]
    pub const fn as_ptr(&self) -> *const T {
        self as *const [T] as *const T
10006398:	d62e                	sw	a1,44(sp)
1000639a:	0808                	addi	a0,sp,16
            // SAFETY:
            // allocated above with the capacity of `s`, and initialize to `s.len()` in
            // ptr::copy_to_non_overlapping below.
            unsafe {
                s.as_ptr().copy_to_nonoverlapping(v.as_mut_ptr(), s.len());
1000639c:	d82a                	sw	a0,48(sp)
        self.ptr.cast().as_non_null_ptr()
1000639e:	4552                	lw	a0,20(sp)
100063a0:	c62a                	sw	a0,12(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
100063a2:	da2a                	sw	a0,52(sp)
            if ::core::ub_checks::$kind() {
100063a4:	a009                	j	100063a6 <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
100063a6:	4702                	lw	a4,0(sp)
100063a8:	45b2                	lw	a1,12(sp)
100063aa:	4522                	lw	a0,8(sp)
100063ac:	4685                	li	a3,1
                precondition_check($($arg,)*);
100063ae:	8636                	mv	a2,a3
100063b0:	00000097          	auipc	ra,0x0
100063b4:	c28080e7          	jalr	-984(ra) # 10005fd8 <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
100063b8:	a009                	j	100063ba <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
100063ba:	4602                	lw	a2,0(sp)
100063bc:	45a2                	lw	a1,8(sp)
100063be:	4532                	lw	a0,12(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
100063c0:	00003097          	auipc	ra,0x3
100063c4:	de2080e7          	jalr	-542(ra) # 100091a2 <memcpy>
100063c8:	4592                	lw	a1,4(sp)
100063ca:	4502                	lw	a0,0(sp)
100063cc:	0810                	addi	a2,sp,16
                v.set_len(s.len());
100063ce:	dc32                	sw	a2,56(sp)
        self.len = new_len;
100063d0:	cc2a                	sw	a0,24(sp)
            }
            v
100063d2:	4562                	lw	a0,24(sp)
100063d4:	c588                	sw	a0,8(a1)
100063d6:	4552                	lw	a0,20(sp)
100063d8:	c1c8                	sw	a0,4(a1)
100063da:	4542                	lw	a0,16(sp)
100063dc:	c188                	sw	a0,0(a1)
        }
100063de:	50f2                	lw	ra,60(sp)
100063e0:	6121                	addi	sp,sp,64
100063e2:	8082                	ret

100063e4 <alloc::boxed::Box<T>::from_raw>:
    ///
    /// [memory layout]: self#memory-layout
    #[stable(feature = "box_raw", since = "1.4.0")]
    #[inline]
    #[must_use = "call `drop(Box::from_raw(ptr))` if you intend to drop the `Box`"]
    pub unsafe fn from_raw(raw: *mut T) -> Self {
100063e4:	1141                	addi	sp,sp,-16
100063e6:	c606                	sw	ra,12(sp)
100063e8:	c02a                	sw	a0,0(sp)
100063ea:	c22a                	sw	a0,4(sp)
100063ec:	a009                	j	100063ee <alloc::boxed::Box<T>::from_raw+0xa>
100063ee:	4502                	lw	a0,0(sp)
                precondition_check($($arg,)*);
100063f0:	00000097          	auipc	ra,0x0
100063f4:	f30080e7          	jalr	-208(ra) # 10006320 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100063f8:	a009                	j	100063fa <alloc::boxed::Box<T>::from_raw+0x16>
100063fa:	4502                	lw	a0,0(sp)
        unsafe { Self::from_raw_in(raw, Global) }
    }
100063fc:	40b2                	lw	ra,12(sp)
100063fe:	0141                	addi	sp,sp,16
10006400:	8082                	ret

10006402 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T: ?Sized, A: Allocator> Drop for Box<T, A> {
    #[inline]
    fn drop(&mut self) {
10006402:	715d                	addi	sp,sp,-80
10006404:	c686                	sw	ra,76(sp)
10006406:	c42a                	sw	a0,8(sp)
10006408:	d02a                	sw	a0,32(sp)
        // the T in the Box is dropped by the compiler before the destructor is run

        let ptr = self.0;
1000640a:	410c                	lw	a1,0(a0)
1000640c:	c62e                	sw	a1,12(sp)
1000640e:	4148                	lw	a0,4(a0)
10006410:	d22e                	sw	a1,36(sp)
10006412:	d42a                	sw	a0,40(sp)

        unsafe {
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006414:	d62e                	sw	a1,44(sp)
10006416:	d82a                	sw	a0,48(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn size_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::size_of_val(val) }
10006418:	414c                	lw	a1,4(a0)
1000641a:	da2e                	sw	a1,52(sp)
1000641c:	55d2                	lw	a1,52(sp)
1000641e:	c82e                	sw	a1,16(sp)
10006420:	dc2e                	sw	a1,56(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn align_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::min_align_of_val(val) }
10006422:	4508                	lw	a0,8(a0)
10006424:	de2a                	sw	a0,60(sp)
10006426:	5572                	lw	a0,60(sp)
10006428:	ca2a                	sw	a0,20(sp)
1000642a:	c0aa                	sw	a0,64(sp)
1000642c:	a009                	j	1000642e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
1000642e:	45d2                	lw	a1,20(sp)
10006430:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10006432:	fffff097          	auipc	ra,0xfffff
10006436:	31c080e7          	jalr	796(ra) # 1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000643a:	a009                	j	1000643c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
1000643c:	4542                	lw	a0,16(sp)
1000643e:	45d2                	lw	a1,20(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10006440:	ce2a                	sw	a0,28(sp)
10006442:	cc2e                	sw	a1,24(sp)
10006444:	082c                	addi	a1,sp,24
            if layout.size() != 0 {
10006446:	c2ae                	sw	a1,68(sp)
10006448:	e509                	bnez	a0,10006452 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
1000644a:	a009                	j	1000644c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
                self.1.deallocate(From::from(ptr.cast()), layout);
            }
        }
    }
1000644c:	40b6                	lw	ra,76(sp)
1000644e:	6161                	addi	sp,sp,80
10006450:	8082                	ret
10006452:	45b2                	lw	a1,12(sp)
10006454:	4522                	lw	a0,8(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
10006456:	0521                	addi	a0,a0,8
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
10006458:	c4ae                	sw	a1,72(sp)
1000645a:	4662                	lw	a2,24(sp)
1000645c:	46f2                	lw	a3,28(sp)
1000645e:	00000097          	auipc	ra,0x0
10006462:	91a080e7          	jalr	-1766(ra) # 10005d78 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
10006466:	b7dd                	j	1000644c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

10006468 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
10006468:	7139                	addi	sp,sp,-64
1000646a:	de06                	sw	ra,60(sp)
1000646c:	c02a                	sw	a0,0(sp)
1000646e:	cc2a                	sw	a0,24(sp)
        let ptr = self.0;
10006470:	4108                	lw	a0,0(a0)
10006472:	c22a                	sw	a0,4(sp)
10006474:	ce2a                	sw	a0,28(sp)
            let layout = Layout::for_value_raw(ptr.as_ptr());
10006476:	d02a                	sw	a0,32(sp)
10006478:	4521                	li	a0,8
    unsafe { intrinsics::size_of_val(val) }
1000647a:	d22a                	sw	a0,36(sp)
1000647c:	5512                	lw	a0,36(sp)
1000647e:	c42a                	sw	a0,8(sp)
10006480:	d42a                	sw	a0,40(sp)
10006482:	4511                	li	a0,4
    unsafe { intrinsics::min_align_of_val(val) }
10006484:	d62a                	sw	a0,44(sp)
10006486:	5532                	lw	a0,44(sp)
10006488:	c62a                	sw	a0,12(sp)
1000648a:	d82a                	sw	a0,48(sp)
            if ::core::ub_checks::$kind() {
1000648c:	a009                	j	1000648e <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
1000648e:	45b2                	lw	a1,12(sp)
10006490:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10006492:	fffff097          	auipc	ra,0xfffff
10006496:	2bc080e7          	jalr	700(ra) # 1000574e <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000649a:	a009                	j	1000649c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
1000649c:	4522                	lw	a0,8(sp)
1000649e:	45b2                	lw	a1,12(sp)
100064a0:	ca2a                	sw	a0,20(sp)
100064a2:	c82e                	sw	a1,16(sp)
100064a4:	080c                	addi	a1,sp,16
            if layout.size() != 0 {
100064a6:	da2e                	sw	a1,52(sp)
100064a8:	e509                	bnez	a0,100064b2 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
100064aa:	a009                	j	100064ac <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
    }
100064ac:	50f2                	lw	ra,60(sp)
100064ae:	6121                	addi	sp,sp,64
100064b0:	8082                	ret
100064b2:	4592                	lw	a1,4(sp)
100064b4:	4502                	lw	a0,0(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
100064b6:	0511                	addi	a0,a0,4
100064b8:	dc2e                	sw	a1,56(sp)
100064ba:	4642                	lw	a2,16(sp)
100064bc:	46d2                	lw	a3,20(sp)
100064be:	00000097          	auipc	ra,0x0
100064c2:	8ba080e7          	jalr	-1862(ra) # 10005d78 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
100064c6:	b7dd                	j	100064ac <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

100064c8 <<alloc::string::String as core::convert::From<&str>>::from>:
impl From<&str> for String {
    /// Converts a `&str` into a [`String`].
    ///
    /// The result is allocated on the heap.
    #[inline]
    fn from(s: &str) -> String {
100064c8:	7179                	addi	sp,sp,-48
100064ca:	d606                	sw	ra,44(sp)
100064cc:	c42a                	sw	a0,8(sp)
100064ce:	cc2e                	sw	a1,24(sp)
100064d0:	ce32                	sw	a2,28(sp)
        unsafe { mem::transmute(self) }
100064d2:	d22e                	sw	a1,36(sp)
100064d4:	d432                	sw	a2,40(sp)
100064d6:	0068                	addi	a0,sp,12
        T::to_vec(s, alloc)
100064d8:	00000097          	auipc	ra,0x0
100064dc:	e8a080e7          	jalr	-374(ra) # 10006362 <<T as alloc::slice::hack::ConvertVec>::to_vec>
100064e0:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
100064e2:	4552                	lw	a0,20(sp)
100064e4:	c588                	sw	a0,8(a1)
100064e6:	4542                	lw	a0,16(sp)
100064e8:	c1c8                	sw	a0,4(a1)
100064ea:	4532                	lw	a0,12(sp)
100064ec:	c188                	sw	a0,0(a1)
        s.to_owned()
    }
100064ee:	50b2                	lw	ra,44(sp)
100064f0:	6145                	addi	sp,sp,48
100064f2:	8082                	ret

100064f4 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:

#[stable(feature = "boxed_closure_impls", since = "1.35.0")]
impl<Args: Tuple, F: FnOnce<Args> + ?Sized, A: Allocator> FnOnce<Args> for Box<F, A> {
    type Output = <F as FnOnce<Args>>::Output;

    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
100064f4:	1141                	addi	sp,sp,-16
100064f6:	c606                	sw	ra,12(sp)
100064f8:	c02e                	sw	a1,0(sp)
100064fa:	c42a                	sw	a0,8(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
100064fc:	c22a                	sw	a0,4(sp)
100064fe:	4592                	lw	a1,4(sp)
10006500:	4188                	lw	a0,0(a1)
10006502:	41cc                	lw	a1,4(a1)
10006504:	4602                	lw	a2,0(sp)
10006506:	00000097          	auipc	ra,0x0
1000650a:	018080e7          	jalr	24(ra) # 1000651e <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
1000650e:	0048                	addi	a0,sp,4
10006510:	00000097          	auipc	ra,0x0
10006514:	f58080e7          	jalr	-168(ra) # 10006468 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006518:	40b2                	lw	ra,12(sp)
1000651a:	0141                	addi	sp,sp,16
1000651c:	8082                	ret

1000651e <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
1000651e:	1101                	addi	sp,sp,-32
10006520:	ce06                	sw	ra,28(sp)
10006522:	c432                	sw	a2,8(sp)
10006524:	ca2a                	sw	a0,20(sp)
10006526:	cc2e                	sw	a1,24(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
10006528:	c62a                	sw	a0,12(sp)
1000652a:	c82e                	sw	a1,16(sp)
1000652c:	4532                	lw	a0,12(sp)
1000652e:	45c2                	lw	a1,16(sp)
10006530:	45d0                	lw	a2,12(a1)
10006532:	45a2                	lw	a1,8(sp)
10006534:	9602                	jalr	a2
10006536:	0068                	addi	a0,sp,12
10006538:	00000097          	auipc	ra,0x0
1000653c:	eca080e7          	jalr	-310(ra) # 10006402 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
10006540:	40f2                	lw	ra,28(sp)
10006542:	6105                	addi	sp,sp,32
10006544:	8082                	ret

10006546 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
*/

pub struct FreeRtosAllocator;

unsafe impl GlobalAlloc for FreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
10006546:	1101                	addi	sp,sp,-32
10006548:	ce06                	sw	ra,28(sp)
1000654a:	c62e                	sw	a1,12(sp)
1000654c:	c832                	sw	a2,16(sp)
1000654e:	ca2a                	sw	a0,20(sp)
10006550:	0068                	addi	a0,sp,12
        let res = freertos_rs_pvPortMalloc(layout.size() as u32);
10006552:	fffff097          	auipc	ra,0xfffff
10006556:	22a080e7          	jalr	554(ra) # 1000577c <core::alloc::layout::Layout::size>
1000655a:	fffff097          	auipc	ra,0xfffff
1000655e:	a90080e7          	jalr	-1392(ra) # 10004fea <freertos_rs_pvPortMalloc>
10006562:	cc2a                	sw	a0,24(sp)
        return res as *mut u8;
    }
10006564:	40f2                	lw	ra,28(sp)
10006566:	6105                	addi	sp,sp,32
10006568:	8082                	ret

1000656a <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
1000656a:	1101                	addi	sp,sp,-32
1000656c:	ce06                	sw	ra,28(sp)
1000656e:	c42e                	sw	a1,8(sp)
10006570:	85aa                	mv	a1,a0
10006572:	4522                	lw	a0,8(sp)
10006574:	c62e                	sw	a1,12(sp)
10006576:	c82a                	sw	a0,16(sp)
10006578:	ca32                	sw	a2,20(sp)
1000657a:	cc36                	sw	a3,24(sp)
        freertos_rs_vPortFree(ptr as FreeRtosVoidPtr)
1000657c:	fffff097          	auipc	ra,0xfffff
10006580:	a8e080e7          	jalr	-1394(ra) # 1000500a <freertos_rs_vPortFree>
    }
10006584:	40f2                	lw	ra,28(sp)
10006586:	6105                	addi	sp,sp,32
10006588:	8082                	ret

1000658a <<&T as core::fmt::Debug>::fmt>:
macro_rules! fmt_refs {
    ($($tr:ident),*) => {
        $(
        #[stable(feature = "rust1", since = "1.0.0")]
        impl<T: ?Sized + $tr> $tr for &T {
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
1000658a:	1141                	addi	sp,sp,-16
1000658c:	c606                	sw	ra,12(sp)
1000658e:	862e                	mv	a2,a1
10006590:	85aa                	mv	a1,a0
10006592:	c22e                	sw	a1,4(sp)
10006594:	c432                	sw	a2,8(sp)
10006596:	4188                	lw	a0,0(a1)
10006598:	41cc                	lw	a1,4(a1)
1000659a:	00002097          	auipc	ra,0x2
1000659e:	a38080e7          	jalr	-1480(ra) # 10007fd2 <<str as core::fmt::Debug>::fmt>
100065a2:	40b2                	lw	ra,12(sp)
100065a4:	0141                	addi	sp,sp,16
100065a6:	8082                	ret

100065a8 <<&T as core::fmt::Debug>::fmt>:
100065a8:	1141                	addi	sp,sp,-16
100065aa:	c606                	sw	ra,12(sp)
100065ac:	c22a                	sw	a0,4(sp)
100065ae:	c42e                	sw	a1,8(sp)
100065b0:	4108                	lw	a0,0(a0)
100065b2:	00000097          	auipc	ra,0x0
100065b6:	00e080e7          	jalr	14(ra) # 100065c0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
100065ba:	40b2                	lw	ra,12(sp)
100065bc:	0141                	addi	sp,sp,16
100065be:	8082                	ret

100065c0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
100065c0:	1101                	addi	sp,sp,-32
100065c2:	ce06                	sw	ra,28(sp)
100065c4:	c42e                	sw	a1,8(sp)
100065c6:	c62a                	sw	a0,12(sp)
100065c8:	ca2a                	sw	a0,20(sp)
100065ca:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
100065cc:	0145c503          	lbu	a0,20(a1)
100065d0:	8941                	andi	a0,a0,16
100065d2:	e909                	bnez	a0,100065e4 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
100065d4:	a009                	j	100065d6 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
100065d6:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
100065d8:	01454503          	lbu	a0,20(a0)
100065dc:	02057513          	andi	a0,a0,32
100065e0:	c919                	beqz	a0,100065f6 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
100065e2:	a01d                	j	10006608 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
100065e4:	45a2                	lw	a1,8(sp)
100065e6:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
100065e8:	00002097          	auipc	ra,0x2
100065ec:	4e6080e7          	jalr	1254(ra) # 10008ace <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
100065f0:	00a109a3          	sb	a0,19(sp)
100065f4:	a025                	j	1000661c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
100065f6:	45a2                	lw	a1,8(sp)
100065f8:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
100065fa:	00002097          	auipc	ra,0x2
100065fe:	5a0080e7          	jalr	1440(ra) # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006602:	00a109a3          	sb	a0,19(sp)
10006606:	a811                	j	1000661a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10006608:	45a2                	lw	a1,8(sp)
1000660a:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
1000660c:	00002097          	auipc	ra,0x2
10006610:	528080e7          	jalr	1320(ra) # 10008b34 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10006614:	00a109a3          	sb	a0,19(sp)
10006618:	a009                	j	1000661a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
1000661a:	a009                	j	1000661c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
1000661c:	01314503          	lbu	a0,19(sp)
10006620:	40f2                	lw	ra,28(sp)
10006622:	6105                	addi	sp,sp,32
10006624:	8082                	ret

10006626 <core::fmt::Write::write_fmt>:
10006626:	1141                	addi	sp,sp,-16
10006628:	c606                	sw	ra,12(sp)
1000662a:	c422                	sw	s0,8(sp)
1000662c:	0800                	addi	s0,sp,16
1000662e:	862e                	mv	a2,a1
10006630:	1000b5b7          	lui	a1,0x1000b
10006634:	c7058593          	addi	a1,a1,-912 # 1000ac70 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10006638:	40b2                	lw	ra,12(sp)
1000663a:	4422                	lw	s0,8(sp)
1000663c:	0141                	addi	sp,sp,16
1000663e:	00001317          	auipc	t1,0x1
10006642:	0a430067          	jr	164(t1) # 100076e2 <core::fmt::write>

10006646 <core::ptr::drop_in_place<alloc::string::String>>:
10006646:	1141                	addi	sp,sp,-16
10006648:	c606                	sw	ra,12(sp)
1000664a:	c422                	sw	s0,8(sp)
1000664c:	0800                	addi	s0,sp,16
1000664e:	410c                	lw	a1,0(a0)
10006650:	c991                	beqz	a1,10006664 <core::ptr::drop_in_place<alloc::string::String>+0x1e>
10006652:	4148                	lw	a0,4(a0)
10006654:	4605                	li	a2,1
10006656:	40b2                	lw	ra,12(sp)
10006658:	4422                	lw	s0,8(sp)
1000665a:	0141                	addi	sp,sp,16
1000665c:	ffffa317          	auipc	t1,0xffffa
10006660:	7a230067          	jr	1954(t1) # 10000dfe <__rust_dealloc>
10006664:	40b2                	lw	ra,12(sp)
10006666:	4422                	lw	s0,8(sp)
10006668:	0141                	addi	sp,sp,16
1000666a:	8082                	ret

1000666c <<core::fmt::Error as core::fmt::Debug>::fmt>:
1000666c:	1141                	addi	sp,sp,-16
1000666e:	c606                	sw	ra,12(sp)
10006670:	c422                	sw	s0,8(sp)
10006672:	0800                	addi	s0,sp,16
10006674:	1000b6b7          	lui	a3,0x1000b
10006678:	c6868693          	addi	a3,a3,-920 # 1000ac68 <.Lanon.b44582d197ea574d8712d3415ff70331.1>
1000667c:	4615                	li	a2,5
1000667e:	852e                	mv	a0,a1
10006680:	85b6                	mv	a1,a3
10006682:	40b2                	lw	ra,12(sp)
10006684:	4422                	lw	s0,8(sp)
10006686:	0141                	addi	sp,sp,16
10006688:	00001317          	auipc	t1,0x1
1000668c:	61a30067          	jr	1562(t1) # 10007ca2 <core::fmt::Formatter::write_str>

10006690 <alloc::raw_vec::capacity_overflow>:
10006690:	1101                	addi	sp,sp,-32
10006692:	ce06                	sw	ra,28(sp)
10006694:	cc22                	sw	s0,24(sp)
10006696:	1000                	addi	s0,sp,32
10006698:	85aa                	mv	a1,a0
1000669a:	1000b537          	lui	a0,0x1000b
1000669e:	c9c50513          	addi	a0,a0,-868 # 1000ac9c <.Lanon.b44582d197ea574d8712d3415ff70331.8>
100066a2:	4605                	li	a2,1
100066a4:	fe042823          	sw	zero,-16(s0)
100066a8:	4691                	li	a3,4
100066aa:	fea42023          	sw	a0,-32(s0)
100066ae:	fec42223          	sw	a2,-28(s0)
100066b2:	fed42423          	sw	a3,-24(s0)
100066b6:	fe042623          	sw	zero,-20(s0)
100066ba:	fe040513          	addi	a0,s0,-32
100066be:	00001097          	auipc	ra,0x1
100066c2:	a1e080e7          	jalr	-1506(ra) # 100070dc <core::panicking::panic_fmt>

100066c6 <alloc::raw_vec::RawVec<T,A>::grow_one>:
100066c6:	7179                	addi	sp,sp,-48
100066c8:	d606                	sw	ra,44(sp)
100066ca:	d422                	sw	s0,40(sp)
100066cc:	d226                	sw	s1,36(sp)
100066ce:	d04a                	sw	s2,32(sp)
100066d0:	ce4e                	sw	s3,28(sp)
100066d2:	1800                	addi	s0,sp,48
100066d4:	89aa                	mv	s3,a0
100066d6:	4108                	lw	a0,0(a0)
100066d8:	00151493          	slli	s1,a0,0x1
100066dc:	4621                	li	a2,8
100066de:	892e                	mv	s2,a1
100066e0:	00966363          	bltu	a2,s1,100066e6 <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
100066e4:	44a1                	li	s1,8
100066e6:	0404c663          	bltz	s1,10006732 <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
100066ea:	c901                	beqz	a0,100066fa <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
100066ec:	0049a583          	lw	a1,4(s3)
100066f0:	feb42023          	sw	a1,-32(s0)
100066f4:	fea42423          	sw	a0,-24(s0)
100066f8:	4505                	li	a0,1
100066fa:	fea42223          	sw	a0,-28(s0)
100066fe:	fd440513          	addi	a0,s0,-44
10006702:	4585                	li	a1,1
10006704:	fe040693          	addi	a3,s0,-32
10006708:	8626                	mv	a2,s1
1000670a:	00000097          	auipc	ra,0x0
1000670e:	0ee080e7          	jalr	238(ra) # 100067f8 <alloc::raw_vec::finish_grow>
10006712:	fd442503          	lw	a0,-44(s0)
10006716:	e505                	bnez	a0,1000673e <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
10006718:	fd842503          	lw	a0,-40(s0)
1000671c:	0099a023          	sw	s1,0(s3)
10006720:	00a9a223          	sw	a0,4(s3)
10006724:	50b2                	lw	ra,44(sp)
10006726:	5422                	lw	s0,40(sp)
10006728:	5492                	lw	s1,36(sp)
1000672a:	5902                	lw	s2,32(sp)
1000672c:	49f2                	lw	s3,28(sp)
1000672e:	6145                	addi	sp,sp,48
10006730:	8082                	ret
10006732:	4501                	li	a0,0
10006734:	864a                	mv	a2,s2
10006736:	00000097          	auipc	ra,0x0
1000673a:	140080e7          	jalr	320(ra) # 10006876 <alloc::raw_vec::handle_error>
1000673e:	fd842503          	lw	a0,-40(s0)
10006742:	fdc42583          	lw	a1,-36(s0)
10006746:	864a                	mv	a2,s2
10006748:	00000097          	auipc	ra,0x0
1000674c:	12e080e7          	jalr	302(ra) # 10006876 <alloc::raw_vec::handle_error>

10006750 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
10006750:	7179                	addi	sp,sp,-48
10006752:	d606                	sw	ra,44(sp)
10006754:	d422                	sw	s0,40(sp)
10006756:	d226                	sw	s1,36(sp)
10006758:	d04a                	sw	s2,32(sp)
1000675a:	1800                	addi	s0,sp,48
1000675c:	00c584b3          	add	s1,a1,a2
10006760:	06b4e763          	bltu	s1,a1,100067ce <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10006764:	892a                	mv	s2,a0
10006766:	4108                	lw	a0,0(a0)
10006768:	00151593          	slli	a1,a0,0x1
1000676c:	0495fa63          	bgeu	a1,s1,100067c0 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
10006770:	45a1                	li	a1,8
10006772:	0495fb63          	bgeu	a1,s1,100067c8 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
10006776:	0404cc63          	bltz	s1,100067ce <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
1000677a:	c901                	beqz	a0,1000678a <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
1000677c:	00492583          	lw	a1,4(s2)
10006780:	feb42223          	sw	a1,-28(s0)
10006784:	fea42623          	sw	a0,-20(s0)
10006788:	4505                	li	a0,1
1000678a:	fea42423          	sw	a0,-24(s0)
1000678e:	fd840513          	addi	a0,s0,-40
10006792:	4585                	li	a1,1
10006794:	fe440693          	addi	a3,s0,-28
10006798:	8626                	mv	a2,s1
1000679a:	00000097          	auipc	ra,0x0
1000679e:	05e080e7          	jalr	94(ra) # 100067f8 <alloc::raw_vec::finish_grow>
100067a2:	fd842503          	lw	a0,-40(s0)
100067a6:	ed0d                	bnez	a0,100067e0 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
100067a8:	fdc42503          	lw	a0,-36(s0)
100067ac:	00992023          	sw	s1,0(s2)
100067b0:	00a92223          	sw	a0,4(s2)
100067b4:	50b2                	lw	ra,44(sp)
100067b6:	5422                	lw	s0,40(sp)
100067b8:	5492                	lw	s1,36(sp)
100067ba:	5902                	lw	s2,32(sp)
100067bc:	6145                	addi	sp,sp,48
100067be:	8082                	ret
100067c0:	84ae                	mv	s1,a1
100067c2:	45a1                	li	a1,8
100067c4:	fa95e9e3          	bltu	a1,s1,10006776 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
100067c8:	44a1                	li	s1,8
100067ca:	fa04d8e3          	bgez	s1,1000677a <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
100067ce:	4501                	li	a0,0
100067d0:	1000b637          	lui	a2,0x1000b
100067d4:	cc060613          	addi	a2,a2,-832 # 1000acc0 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
100067d8:	00000097          	auipc	ra,0x0
100067dc:	09e080e7          	jalr	158(ra) # 10006876 <alloc::raw_vec::handle_error>
100067e0:	fdc42503          	lw	a0,-36(s0)
100067e4:	fe042583          	lw	a1,-32(s0)
100067e8:	1000b637          	lui	a2,0x1000b
100067ec:	cc060613          	addi	a2,a2,-832 # 1000acc0 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
100067f0:	00000097          	auipc	ra,0x0
100067f4:	086080e7          	jalr	134(ra) # 10006876 <alloc::raw_vec::handle_error>

100067f8 <alloc::raw_vec::finish_grow>:
100067f8:	1101                	addi	sp,sp,-32
100067fa:	ce06                	sw	ra,28(sp)
100067fc:	cc22                	sw	s0,24(sp)
100067fe:	ca26                	sw	s1,20(sp)
10006800:	c84a                	sw	s2,16(sp)
10006802:	c64e                	sw	s3,12(sp)
10006804:	1000                	addi	s0,sp,32
10006806:	892a                	mv	s2,a0
10006808:	04064763          	bltz	a2,10006856 <alloc::raw_vec::finish_grow+0x5e>
1000680c:	84b2                	mv	s1,a2
1000680e:	89ae                	mv	s3,a1
10006810:	42c8                	lw	a0,4(a3)
10006812:	c10d                	beqz	a0,10006834 <alloc::raw_vec::finish_grow+0x3c>
10006814:	468c                	lw	a1,8(a3)
10006816:	cd99                	beqz	a1,10006834 <alloc::raw_vec::finish_grow+0x3c>
10006818:	4288                	lw	a0,0(a3)
1000681a:	864e                	mv	a2,s3
1000681c:	86a6                	mv	a3,s1
1000681e:	ffffa097          	auipc	ra,0xffffa
10006822:	61c080e7          	jalr	1564(ra) # 10000e3a <__rust_realloc>
10006826:	c11d                	beqz	a0,1000684c <alloc::raw_vec::finish_grow+0x54>
10006828:	4581                	li	a1,0
1000682a:	00a92223          	sw	a0,4(s2)
1000682e:	00992423          	sw	s1,8(s2)
10006832:	a02d                	j	1000685c <alloc::raw_vec::finish_grow+0x64>
10006834:	cc8d                	beqz	s1,1000686e <alloc::raw_vec::finish_grow+0x76>
10006836:	1000d537          	lui	a0,0x1000d
1000683a:	8c954003          	lbu	zero,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
1000683e:	8526                	mv	a0,s1
10006840:	85ce                	mv	a1,s3
10006842:	ffffa097          	auipc	ra,0xffffa
10006846:	590080e7          	jalr	1424(ra) # 10000dd2 <__rust_alloc>
1000684a:	fd79                	bnez	a0,10006828 <alloc::raw_vec::finish_grow+0x30>
1000684c:	01392223          	sw	s3,4(s2)
10006850:	00992423          	sw	s1,8(s2)
10006854:	a019                	j	1000685a <alloc::raw_vec::finish_grow+0x62>
10006856:	00092223          	sw	zero,4(s2)
1000685a:	4585                	li	a1,1
1000685c:	00b92023          	sw	a1,0(s2)
10006860:	40f2                	lw	ra,28(sp)
10006862:	4462                	lw	s0,24(sp)
10006864:	44d2                	lw	s1,20(sp)
10006866:	4942                	lw	s2,16(sp)
10006868:	49b2                	lw	s3,12(sp)
1000686a:	6105                	addi	sp,sp,32
1000686c:	8082                	ret
1000686e:	854e                	mv	a0,s3
10006870:	fa099ce3          	bnez	s3,10006828 <alloc::raw_vec::finish_grow+0x30>
10006874:	bfe1                	j	1000684c <alloc::raw_vec::finish_grow+0x54>

10006876 <alloc::raw_vec::handle_error>:
10006876:	1141                	addi	sp,sp,-16
10006878:	c606                	sw	ra,12(sp)
1000687a:	c422                	sw	s0,8(sp)
1000687c:	0800                	addi	s0,sp,16
1000687e:	e511                	bnez	a0,1000688a <alloc::raw_vec::handle_error+0x14>
10006880:	8532                	mv	a0,a2
10006882:	00000097          	auipc	ra,0x0
10006886:	e0e080e7          	jalr	-498(ra) # 10006690 <alloc::raw_vec::capacity_overflow>
1000688a:	00000097          	auipc	ra,0x0
1000688e:	008080e7          	jalr	8(ra) # 10006892 <alloc::alloc::handle_alloc_error>

10006892 <alloc::alloc::handle_alloc_error>:
10006892:	1141                	addi	sp,sp,-16
10006894:	c606                	sw	ra,12(sp)
10006896:	c422                	sw	s0,8(sp)
10006898:	0800                	addi	s0,sp,16
1000689a:	862a                	mv	a2,a0
1000689c:	852e                	mv	a0,a1
1000689e:	85b2                	mv	a1,a2
100068a0:	ffffb097          	auipc	ra,0xffffb
100068a4:	6da080e7          	jalr	1754(ra) # 10001f7a <__rust_alloc_error_handler>

100068a8 <__rdl_oom>:
100068a8:	7179                	addi	sp,sp,-48
100068aa:	d606                	sw	ra,44(sp)
100068ac:	d422                	sw	s0,40(sp)
100068ae:	1800                	addi	s0,sp,48
100068b0:	1000d5b7          	lui	a1,0x1000d
100068b4:	8c85c583          	lbu	a1,-1848(a1) # 1000c8c8 <__rust_alloc_error_handler_should_panic>
100068b8:	fca42a23          	sw	a0,-44(s0)
100068bc:	fd440513          	addi	a0,s0,-44
100068c0:	e5b1                	bnez	a1,1000690c <__rdl_oom+0x64>
100068c2:	100095b7          	lui	a1,0x10009
100068c6:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100068ca:	1000b637          	lui	a2,0x1000b
100068ce:	d0c60613          	addi	a2,a2,-756 # 1000ad0c <.Lanon.b44582d197ea574d8712d3415ff70331.17>
100068d2:	4689                	li	a3,2
100068d4:	fe042423          	sw	zero,-24(s0)
100068d8:	ff040713          	addi	a4,s0,-16
100068dc:	fea42823          	sw	a0,-16(s0)
100068e0:	feb42a23          	sw	a1,-12(s0)
100068e4:	4505                	li	a0,1
100068e6:	fcc42c23          	sw	a2,-40(s0)
100068ea:	fcd42e23          	sw	a3,-36(s0)
100068ee:	fee42023          	sw	a4,-32(s0)
100068f2:	fea42223          	sw	a0,-28(s0)
100068f6:	1000b637          	lui	a2,0x1000b
100068fa:	d1c60613          	addi	a2,a2,-740 # 1000ad1c <.Lanon.b44582d197ea574d8712d3415ff70331.18>
100068fe:	fd840513          	addi	a0,s0,-40
10006902:	4581                	li	a1,0
10006904:	00000097          	auipc	ra,0x0
10006908:	7fa080e7          	jalr	2042(ra) # 100070fe <core::panicking::panic_nounwind_fmt>
1000690c:	100095b7          	lui	a1,0x10009
10006910:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10006914:	1000b637          	lui	a2,0x1000b
10006918:	d0c60613          	addi	a2,a2,-756 # 1000ad0c <.Lanon.b44582d197ea574d8712d3415ff70331.17>
1000691c:	4689                	li	a3,2
1000691e:	fe042423          	sw	zero,-24(s0)
10006922:	ff040713          	addi	a4,s0,-16
10006926:	fea42823          	sw	a0,-16(s0)
1000692a:	feb42a23          	sw	a1,-12(s0)
1000692e:	4505                	li	a0,1
10006930:	fcc42c23          	sw	a2,-40(s0)
10006934:	fcd42e23          	sw	a3,-36(s0)
10006938:	fee42023          	sw	a4,-32(s0)
1000693c:	fea42223          	sw	a0,-28(s0)
10006940:	1000b5b7          	lui	a1,0x1000b
10006944:	d2c58593          	addi	a1,a1,-724 # 1000ad2c <.Lanon.b44582d197ea574d8712d3415ff70331.19>
10006948:	fd840513          	addi	a0,s0,-40
1000694c:	00000097          	auipc	ra,0x0
10006950:	790080e7          	jalr	1936(ra) # 100070dc <core::panicking::panic_fmt>

10006954 <alloc::fmt::format::format_inner>:
10006954:	7179                	addi	sp,sp,-48
10006956:	d606                	sw	ra,44(sp)
10006958:	d422                	sw	s0,40(sp)
1000695a:	d226                	sw	s1,36(sp)
1000695c:	d04a                	sw	s2,32(sp)
1000695e:	ce4e                	sw	s3,28(sp)
10006960:	cc52                	sw	s4,24(sp)
10006962:	1800                	addi	s0,sp,48
10006964:	89ae                	mv	s3,a1
10006966:	41cc                	lw	a1,4(a1)
10006968:	892a                	mv	s2,a0
1000696a:	c585                	beqz	a1,10006992 <alloc::fmt::format::format_inner+0x3e>
1000696c:	4481                	li	s1,0
1000696e:	0009a503          	lw	a0,0(s3)
10006972:	00450613          	addi	a2,a0,4
10006976:	4214                	lw	a3,0(a2)
10006978:	15fd                	addi	a1,a1,-1
1000697a:	94b6                	add	s1,s1,a3
1000697c:	0621                	addi	a2,a2,8
1000697e:	fde5                	bnez	a1,10006976 <alloc::fmt::format::format_inner+0x22>
10006980:	00c9a583          	lw	a1,12(s3)
10006984:	c195                	beqz	a1,100069a8 <alloc::fmt::format::format_inner+0x54>
10006986:	45bd                	li	a1,15
10006988:	0095e963          	bltu	a1,s1,1000699a <alloc::fmt::format::format_inner+0x46>
1000698c:	4148                	lw	a0,4(a0)
1000698e:	cd0d                	beqz	a0,100069c8 <alloc::fmt::format::format_inner+0x74>
10006990:	a029                	j	1000699a <alloc::fmt::format::format_inner+0x46>
10006992:	00c9a503          	lw	a0,12(s3)
10006996:	c90d                	beqz	a0,100069c8 <alloc::fmt::format::format_inner+0x74>
10006998:	4481                	li	s1,0
1000699a:	00902533          	sgtz	a0,s1
1000699e:	40a00533          	neg	a0,a0
100069a2:	8d65                	and	a0,a0,s1
100069a4:	00151493          	slli	s1,a0,0x1
100069a8:	0804cc63          	bltz	s1,10006a40 <alloc::fmt::format::format_inner+0xec>
100069ac:	cc99                	beqz	s1,100069ca <alloc::fmt::format::format_inner+0x76>
100069ae:	1000d537          	lui	a0,0x1000d
100069b2:	8c954003          	lbu	zero,-1847(a0) # 1000c8c9 <__rust_no_alloc_shim_is_unstable>
100069b6:	4585                	li	a1,1
100069b8:	4a05                	li	s4,1
100069ba:	8526                	mv	a0,s1
100069bc:	ffffa097          	auipc	ra,0xffffa
100069c0:	416080e7          	jalr	1046(ra) # 10000dd2 <__rust_alloc>
100069c4:	e501                	bnez	a0,100069cc <alloc::fmt::format::format_inner+0x78>
100069c6:	a8b5                	j	10006a42 <alloc::fmt::format::format_inner+0xee>
100069c8:	4481                	li	s1,0
100069ca:	4505                	li	a0,1
100069cc:	fc942c23          	sw	s1,-40(s0)
100069d0:	fca42e23          	sw	a0,-36(s0)
100069d4:	fe042023          	sw	zero,-32(s0)
100069d8:	1000b5b7          	lui	a1,0x1000b
100069dc:	c7058593          	addi	a1,a1,-912 # 1000ac70 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
100069e0:	fd840513          	addi	a0,s0,-40
100069e4:	864e                	mv	a2,s3
100069e6:	00001097          	auipc	ra,0x1
100069ea:	cfc080e7          	jalr	-772(ra) # 100076e2 <core::fmt::write>
100069ee:	e50d                	bnez	a0,10006a18 <alloc::fmt::format::format_inner+0xc4>
100069f0:	fd842503          	lw	a0,-40(s0)
100069f4:	fdc42583          	lw	a1,-36(s0)
100069f8:	fe042603          	lw	a2,-32(s0)
100069fc:	00a92023          	sw	a0,0(s2)
10006a00:	00b92223          	sw	a1,4(s2)
10006a04:	00c92423          	sw	a2,8(s2)
10006a08:	50b2                	lw	ra,44(sp)
10006a0a:	5422                	lw	s0,40(sp)
10006a0c:	5492                	lw	s1,36(sp)
10006a0e:	5902                	lw	s2,32(sp)
10006a10:	49f2                	lw	s3,28(sp)
10006a12:	4a62                	lw	s4,24(sp)
10006a14:	6145                	addi	sp,sp,48
10006a16:	8082                	ret
10006a18:	1000b537          	lui	a0,0x1000b
10006a1c:	d7850513          	addi	a0,a0,-648 # 1000ad78 <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10006a20:	1000b6b7          	lui	a3,0x1000b
10006a24:	d6868693          	addi	a3,a3,-664 # 1000ad68 <.Lanon.b44582d197ea574d8712d3415ff70331.40>
10006a28:	1000b737          	lui	a4,0x1000b
10006a2c:	de870713          	addi	a4,a4,-536 # 1000ade8 <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10006a30:	05600593          	li	a1,86
10006a34:	fe740613          	addi	a2,s0,-25
10006a38:	00001097          	auipc	ra,0x1
10006a3c:	822080e7          	jalr	-2014(ra) # 1000725a <core::result::unwrap_failed>
10006a40:	4a01                	li	s4,0
10006a42:	1000b637          	lui	a2,0x1000b
10006a46:	d5860613          	addi	a2,a2,-680 # 1000ad58 <.Lanon.b44582d197ea574d8712d3415ff70331.25>
10006a4a:	8552                	mv	a0,s4
10006a4c:	85a6                	mv	a1,s1
10006a4e:	00000097          	auipc	ra,0x0
10006a52:	e28080e7          	jalr	-472(ra) # 10006876 <alloc::raw_vec::handle_error>

10006a56 <<alloc::string::String as core::fmt::Write>::write_str>:
10006a56:	1101                	addi	sp,sp,-32
10006a58:	ce06                	sw	ra,28(sp)
10006a5a:	cc22                	sw	s0,24(sp)
10006a5c:	ca26                	sw	s1,20(sp)
10006a5e:	c84a                	sw	s2,16(sp)
10006a60:	c64e                	sw	s3,12(sp)
10006a62:	c452                	sw	s4,8(sp)
10006a64:	1000                	addi	s0,sp,32
10006a66:	8932                	mv	s2,a2
10006a68:	84aa                	mv	s1,a0
10006a6a:	4108                	lw	a0,0(a0)
10006a6c:	0084a983          	lw	s3,8(s1)
10006a70:	41350533          	sub	a0,a0,s3
10006a74:	02c56563          	bltu	a0,a2,10006a9e <<alloc::string::String as core::fmt::Write>::write_str+0x48>
10006a78:	40c8                	lw	a0,4(s1)
10006a7a:	954e                	add	a0,a0,s3
10006a7c:	864a                	mv	a2,s2
10006a7e:	00002097          	auipc	ra,0x2
10006a82:	724080e7          	jalr	1828(ra) # 100091a2 <memcpy>
10006a86:	994e                	add	s2,s2,s3
10006a88:	0124a423          	sw	s2,8(s1)
10006a8c:	4501                	li	a0,0
10006a8e:	40f2                	lw	ra,28(sp)
10006a90:	4462                	lw	s0,24(sp)
10006a92:	44d2                	lw	s1,20(sp)
10006a94:	4942                	lw	s2,16(sp)
10006a96:	49b2                	lw	s3,12(sp)
10006a98:	4a22                	lw	s4,8(sp)
10006a9a:	6105                	addi	sp,sp,32
10006a9c:	8082                	ret
10006a9e:	8526                	mv	a0,s1
10006aa0:	8a2e                	mv	s4,a1
10006aa2:	85ce                	mv	a1,s3
10006aa4:	864a                	mv	a2,s2
10006aa6:	00000097          	auipc	ra,0x0
10006aaa:	caa080e7          	jalr	-854(ra) # 10006750 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10006aae:	85d2                	mv	a1,s4
10006ab0:	0084a983          	lw	s3,8(s1)
10006ab4:	b7d1                	j	10006a78 <<alloc::string::String as core::fmt::Write>::write_str+0x22>

10006ab6 <<alloc::string::String as core::fmt::Write>::write_char>:
10006ab6:	1101                	addi	sp,sp,-32
10006ab8:	ce06                	sw	ra,28(sp)
10006aba:	cc22                	sw	s0,24(sp)
10006abc:	ca26                	sw	s1,20(sp)
10006abe:	c84a                	sw	s2,16(sp)
10006ac0:	c64e                	sw	s3,12(sp)
10006ac2:	1000                	addi	s0,sp,32
10006ac4:	08000613          	li	a2,128
10006ac8:	89aa                	mv	s3,a0
10006aca:	02c5fb63          	bgeu	a1,a2,10006b00 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
10006ace:	0009a503          	lw	a0,0(s3)
10006ad2:	0089a483          	lw	s1,8(s3)
10006ad6:	00a49e63          	bne	s1,a0,10006af2 <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
10006ada:	1000b637          	lui	a2,0x1000b
10006ade:	df860613          	addi	a2,a2,-520 # 1000adf8 <.Lanon.b44582d197ea574d8712d3415ff70331.55>
10006ae2:	854e                	mv	a0,s3
10006ae4:	892e                	mv	s2,a1
10006ae6:	85b2                	mv	a1,a2
10006ae8:	00000097          	auipc	ra,0x0
10006aec:	bde080e7          	jalr	-1058(ra) # 100066c6 <alloc::raw_vec::RawVec<T,A>::grow_one>
10006af0:	85ca                	mv	a1,s2
10006af2:	0049a503          	lw	a0,4(s3)
10006af6:	9526                	add	a0,a0,s1
10006af8:	0485                	addi	s1,s1,1
10006afa:	00b50023          	sb	a1,0(a0)
10006afe:	a05d                	j	10006ba4 <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10006b00:	00b5d513          	srli	a0,a1,0xb
10006b04:	fe042423          	sw	zero,-24(s0)
10006b08:	e919                	bnez	a0,10006b1e <<alloc::string::String as core::fmt::Write>::write_char+0x68>
10006b0a:	fe940513          	addi	a0,s0,-23
10006b0e:	0065d613          	srli	a2,a1,0x6
10006b12:	0c066613          	ori	a2,a2,192
10006b16:	fec40423          	sb	a2,-24(s0)
10006b1a:	4909                	li	s2,2
10006b1c:	a8a1                	j	10006b74 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10006b1e:	0105d513          	srli	a0,a1,0x10
10006b22:	e115                	bnez	a0,10006b46 <<alloc::string::String as core::fmt::Write>::write_char+0x90>
10006b24:	fea40513          	addi	a0,s0,-22
10006b28:	00c5d613          	srli	a2,a1,0xc
10006b2c:	01459693          	slli	a3,a1,0x14
10006b30:	0e066613          	ori	a2,a2,224
10006b34:	82e9                	srli	a3,a3,0x1a
10006b36:	08068693          	addi	a3,a3,128
10006b3a:	fec40423          	sb	a2,-24(s0)
10006b3e:	fed404a3          	sb	a3,-23(s0)
10006b42:	490d                	li	s2,3
10006b44:	a805                	j	10006b74 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10006b46:	feb40513          	addi	a0,s0,-21
10006b4a:	0125d613          	srli	a2,a1,0x12
10006b4e:	00e59693          	slli	a3,a1,0xe
10006b52:	01459713          	slli	a4,a1,0x14
10006b56:	0f066613          	ori	a2,a2,240
10006b5a:	82e9                	srli	a3,a3,0x1a
10006b5c:	8369                	srli	a4,a4,0x1a
10006b5e:	08068693          	addi	a3,a3,128
10006b62:	08070713          	addi	a4,a4,128
10006b66:	fec40423          	sb	a2,-24(s0)
10006b6a:	fed404a3          	sb	a3,-23(s0)
10006b6e:	fee40523          	sb	a4,-22(s0)
10006b72:	4911                	li	s2,4
10006b74:	0009a603          	lw	a2,0(s3)
10006b78:	0089a483          	lw	s1,8(s3)
10006b7c:	03f5f593          	andi	a1,a1,63
10006b80:	08058593          	addi	a1,a1,128
10006b84:	8e05                	sub	a2,a2,s1
10006b86:	00b50023          	sb	a1,0(a0)
10006b8a:	03266763          	bltu	a2,s2,10006bb8 <<alloc::string::String as core::fmt::Write>::write_char+0x102>
10006b8e:	0049a503          	lw	a0,4(s3)
10006b92:	9526                	add	a0,a0,s1
10006b94:	fe840593          	addi	a1,s0,-24
10006b98:	864a                	mv	a2,s2
10006b9a:	00002097          	auipc	ra,0x2
10006b9e:	608080e7          	jalr	1544(ra) # 100091a2 <memcpy>
10006ba2:	94ca                	add	s1,s1,s2
10006ba4:	0099a423          	sw	s1,8(s3)
10006ba8:	4501                	li	a0,0
10006baa:	40f2                	lw	ra,28(sp)
10006bac:	4462                	lw	s0,24(sp)
10006bae:	44d2                	lw	s1,20(sp)
10006bb0:	4942                	lw	s2,16(sp)
10006bb2:	49b2                	lw	s3,12(sp)
10006bb4:	6105                	addi	sp,sp,32
10006bb6:	8082                	ret
10006bb8:	854e                	mv	a0,s3
10006bba:	85a6                	mv	a1,s1
10006bbc:	864a                	mv	a2,s2
10006bbe:	00000097          	auipc	ra,0x0
10006bc2:	b92080e7          	jalr	-1134(ra) # 10006750 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10006bc6:	0089a483          	lw	s1,8(s3)
10006bca:	b7d1                	j	10006b8e <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

10006bcc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
10006bcc:	7135                	addi	sp,sp,-160
10006bce:	cf06                	sw	ra,156(sp)
10006bd0:	cd22                	sw	s0,152(sp)
10006bd2:	cb26                	sw	s1,148(sp)
10006bd4:	c94a                	sw	s2,144(sp)
10006bd6:	c74e                	sw	s3,140(sp)
10006bd8:	1100                	addi	s0,sp,160
10006bda:	89ae                	mv	s3,a1
10006bdc:	49cc                	lw	a1,20(a1)
10006bde:	0105f613          	andi	a2,a1,16
10006be2:	892a                	mv	s2,a0
10006be4:	ee19                	bnez	a2,10006c02 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
10006be6:	0205f513          	andi	a0,a1,32
10006bea:	e921                	bnez	a0,10006c3a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
10006bec:	00092503          	lw	a0,0(s2)
10006bf0:	4585                	li	a1,1
10006bf2:	4485                	li	s1,1
10006bf4:	864e                	mv	a2,s3
10006bf6:	00002097          	auipc	ra,0x2
10006bfa:	fc0080e7          	jalr	-64(ra) # 10008bb6 <core::fmt::num::imp::<impl u32>::_fmt>
10006bfe:	c959                	beqz	a0,10006c94 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
10006c00:	a28d                	j	10006d62 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006c02:	4781                	li	a5,0
10006c04:	00092503          	lw	a0,0(s2)
10006c08:	feb40593          	addi	a1,s0,-21
10006c0c:	4629                	li	a2,10
10006c0e:	a809                	j	10006c20 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10006c10:	05768693          	addi	a3,a3,87
10006c14:	8111                	srli	a0,a0,0x4
10006c16:	00d58023          	sb	a3,0(a1)
10006c1a:	0785                	addi	a5,a5,1
10006c1c:	15fd                	addi	a1,a1,-1
10006c1e:	c929                	beqz	a0,10006c70 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10006c20:	00f57693          	andi	a3,a0,15
10006c24:	fec6f6e3          	bgeu	a3,a2,10006c10 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
10006c28:	03068693          	addi	a3,a3,48
10006c2c:	8111                	srli	a0,a0,0x4
10006c2e:	00d58023          	sb	a3,0(a1)
10006c32:	0785                	addi	a5,a5,1
10006c34:	15fd                	addi	a1,a1,-1
10006c36:	f56d                	bnez	a0,10006c20 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10006c38:	a825                	j	10006c70 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10006c3a:	4781                	li	a5,0
10006c3c:	00092503          	lw	a0,0(s2)
10006c40:	feb40593          	addi	a1,s0,-21
10006c44:	4629                	li	a2,10
10006c46:	a809                	j	10006c58 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
10006c48:	03768693          	addi	a3,a3,55
10006c4c:	8111                	srli	a0,a0,0x4
10006c4e:	00d58023          	sb	a3,0(a1)
10006c52:	0785                	addi	a5,a5,1
10006c54:	15fd                	addi	a1,a1,-1
10006c56:	cd09                	beqz	a0,10006c70 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10006c58:	00f57693          	andi	a3,a0,15
10006c5c:	fec6f6e3          	bgeu	a3,a2,10006c48 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
10006c60:	03068693          	addi	a3,a3,48
10006c64:	8111                	srli	a0,a0,0x4
10006c66:	00d58023          	sb	a3,0(a1)
10006c6a:	0785                	addi	a5,a5,1
10006c6c:	15fd                	addi	a1,a1,-1
10006c6e:	f56d                	bnez	a0,10006c58 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
10006c70:	f6c40513          	addi	a0,s0,-148
10006c74:	8d1d                	sub	a0,a0,a5
10006c76:	08050713          	addi	a4,a0,128
10006c7a:	1000b637          	lui	a2,0x1000b
10006c7e:	fb960613          	addi	a2,a2,-71 # 1000afb9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10006c82:	4585                	li	a1,1
10006c84:	4689                	li	a3,2
10006c86:	4485                	li	s1,1
10006c88:	854e                	mv	a0,s3
10006c8a:	00001097          	auipc	ra,0x1
10006c8e:	c0a080e7          	jalr	-1014(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10006c92:	e961                	bnez	a0,10006d62 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006c94:	0209a583          	lw	a1,32(s3)
10006c98:	01c9a503          	lw	a0,28(s3)
10006c9c:	45d4                	lw	a3,12(a1)
10006c9e:	1000b5b7          	lui	a1,0x1000b
10006ca2:	ec958593          	addi	a1,a1,-311 # 1000aec9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
10006ca6:	4609                	li	a2,2
10006ca8:	9682                	jalr	a3
10006caa:	c119                	beqz	a0,10006cb0 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
10006cac:	4485                	li	s1,1
10006cae:	a855                	j	10006d62 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006cb0:	0149a503          	lw	a0,20(s3)
10006cb4:	01057593          	andi	a1,a0,16
10006cb8:	ed89                	bnez	a1,10006cd2 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
10006cba:	02057513          	andi	a0,a0,32
10006cbe:	e531                	bnez	a0,10006d0a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
10006cc0:	00492503          	lw	a0,4(s2)
10006cc4:	4585                	li	a1,1
10006cc6:	864e                	mv	a2,s3
10006cc8:	00002097          	auipc	ra,0x2
10006ccc:	eee080e7          	jalr	-274(ra) # 10008bb6 <core::fmt::num::imp::<impl u32>::_fmt>
10006cd0:	a841                	j	10006d60 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
10006cd2:	4781                	li	a5,0
10006cd4:	00492503          	lw	a0,4(s2)
10006cd8:	feb40593          	addi	a1,s0,-21
10006cdc:	4629                	li	a2,10
10006cde:	a809                	j	10006cf0 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10006ce0:	05768693          	addi	a3,a3,87
10006ce4:	8111                	srli	a0,a0,0x4
10006ce6:	00d58023          	sb	a3,0(a1)
10006cea:	0785                	addi	a5,a5,1
10006cec:	15fd                	addi	a1,a1,-1
10006cee:	c929                	beqz	a0,10006d40 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10006cf0:	00f57693          	andi	a3,a0,15
10006cf4:	fec6f6e3          	bgeu	a3,a2,10006ce0 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
10006cf8:	03068693          	addi	a3,a3,48
10006cfc:	8111                	srli	a0,a0,0x4
10006cfe:	00d58023          	sb	a3,0(a1)
10006d02:	0785                	addi	a5,a5,1
10006d04:	15fd                	addi	a1,a1,-1
10006d06:	f56d                	bnez	a0,10006cf0 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10006d08:	a825                	j	10006d40 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10006d0a:	4781                	li	a5,0
10006d0c:	00492503          	lw	a0,4(s2)
10006d10:	feb40593          	addi	a1,s0,-21
10006d14:	4629                	li	a2,10
10006d16:	a809                	j	10006d28 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
10006d18:	03768693          	addi	a3,a3,55
10006d1c:	8111                	srli	a0,a0,0x4
10006d1e:	00d58023          	sb	a3,0(a1)
10006d22:	0785                	addi	a5,a5,1
10006d24:	15fd                	addi	a1,a1,-1
10006d26:	cd09                	beqz	a0,10006d40 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10006d28:	00f57693          	andi	a3,a0,15
10006d2c:	fec6f6e3          	bgeu	a3,a2,10006d18 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
10006d30:	03068693          	addi	a3,a3,48
10006d34:	8111                	srli	a0,a0,0x4
10006d36:	00d58023          	sb	a3,0(a1)
10006d3a:	0785                	addi	a5,a5,1
10006d3c:	15fd                	addi	a1,a1,-1
10006d3e:	f56d                	bnez	a0,10006d28 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
10006d40:	f6c40513          	addi	a0,s0,-148
10006d44:	8d1d                	sub	a0,a0,a5
10006d46:	08050713          	addi	a4,a0,128
10006d4a:	1000b637          	lui	a2,0x1000b
10006d4e:	fb960613          	addi	a2,a2,-71 # 1000afb9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10006d52:	4585                	li	a1,1
10006d54:	4689                	li	a3,2
10006d56:	854e                	mv	a0,s3
10006d58:	00001097          	auipc	ra,0x1
10006d5c:	b3c080e7          	jalr	-1220(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10006d60:	84aa                	mv	s1,a0
10006d62:	8526                	mv	a0,s1
10006d64:	40fa                	lw	ra,156(sp)
10006d66:	446a                	lw	s0,152(sp)
10006d68:	44da                	lw	s1,148(sp)
10006d6a:	494a                	lw	s2,144(sp)
10006d6c:	49ba                	lw	s3,140(sp)
10006d6e:	610d                	addi	sp,sp,160
10006d70:	8082                	ret

10006d72 <core::char::methods::<impl char>::escape_debug_ext>:
10006d72:	7179                	addi	sp,sp,-48
10006d74:	d606                	sw	ra,44(sp)
10006d76:	d422                	sw	s0,40(sp)
10006d78:	d226                	sw	s1,36(sp)
10006d7a:	d04a                	sw	s2,32(sp)
10006d7c:	1800                	addi	s0,sp,48
10006d7e:	02700693          	li	a3,39
10006d82:	02b6e163          	bltu	a3,a1,10006da4 <core::char::methods::<impl char>::escape_debug_ext+0x32>
10006d86:	00259693          	slli	a3,a1,0x2
10006d8a:	1000b737          	lui	a4,0x1000b
10006d8e:	e2870713          	addi	a4,a4,-472 # 1000ae28 <.LJTI68_0>
10006d92:	96ba                	add	a3,a3,a4
10006d94:	4294                	lw	a3,0(a3)
10006d96:	8682                	jr	a3
10006d98:	658d                	lui	a1,0x3
10006d9a:	20000613          	li	a2,512
10006d9e:	05c58593          	addi	a1,a1,92 # 305c <.Lline_table_start0+0x15d>
10006da2:	acfd                	j	100070a0 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006da4:	05c00693          	li	a3,92
10006da8:	00d59863          	bne	a1,a3,10006db8 <core::char::methods::<impl char>::escape_debug_ext+0x46>
10006dac:	6599                	lui	a1,0x6
10006dae:	20000613          	li	a2,512
10006db2:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0xa78>
10006db6:	a4ed                	j	100070a0 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006db8:	8a05                	andi	a2,a2,1
10006dba:	18060463          	beqz	a2,10006f42 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006dbe:	2ff00613          	li	a2,767
10006dc2:	18b67063          	bgeu	a2,a1,10006f42 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006dc6:	892a                	mv	s2,a0
10006dc8:	852e                	mv	a0,a1
10006dca:	84ae                	mv	s1,a1
10006dcc:	00002097          	auipc	ra,0x2
10006dd0:	20a080e7          	jalr	522(ra) # 10008fd6 <core::unicode::unicode_data::grapheme_extend::lookup_slow>
10006dd4:	85a6                	mv	a1,s1
10006dd6:	862a                	mv	a2,a0
10006dd8:	854a                	mv	a0,s2
10006dda:	16060463          	beqz	a2,10006f42 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006dde:	0015d313          	srli	t1,a1,0x1
10006de2:	555552b7          	lui	t0,0x55555
10006de6:	333338b7          	lui	a7,0x33333
10006dea:	0f0f1837          	lui	a6,0xf0f1
10006dee:	0145d393          	srli	t2,a1,0x14
10006df2:	1000a937          	lui	s2,0x1000a
10006df6:	d4c90913          	addi	s2,s2,-692 # 10009d4c <.Lanon.db038e39b13a6c91a92e20c8a3c8f620.0+0x50>
10006dfa:	00c59e13          	slli	t3,a1,0xc
10006dfe:	01059e93          	slli	t4,a1,0x10
10006e02:	01459f13          	slli	t5,a1,0x14
10006e06:	01859f93          	slli	t6,a1,0x18
10006e0a:	0065e633          	or	a2,a1,t1
10006e0e:	89bd                	andi	a1,a1,15
10006e10:	93ca                	add	t2,t2,s2
10006e12:	01ce5713          	srli	a4,t3,0x1c
10006e16:	01ced793          	srli	a5,t4,0x1c
10006e1a:	01cf5493          	srli	s1,t5,0x1c
10006e1e:	01cfd693          	srli	a3,t6,0x1c
10006e22:	95ca                	add	a1,a1,s2
10006e24:	974a                	add	a4,a4,s2
10006e26:	97ca                	add	a5,a5,s2
10006e28:	94ca                	add	s1,s1,s2
10006e2a:	9936                	add	s2,s2,a3
10006e2c:	00265693          	srli	a3,a2,0x2
10006e30:	8e55                	or	a2,a2,a3
10006e32:	00465693          	srli	a3,a2,0x4
10006e36:	8e55                	or	a2,a2,a3
10006e38:	00865693          	srli	a3,a2,0x8
10006e3c:	8e55                	or	a2,a2,a3
10006e3e:	01010337          	lui	t1,0x1010
10006e42:	0003c683          	lbu	a3,0(t2)
10006e46:	00074703          	lbu	a4,0(a4)
10006e4a:	0007c783          	lbu	a5,0(a5)
10006e4e:	0004c483          	lbu	s1,0(s1)
10006e52:	fc041c23          	sh	zero,-40(s0)
10006e56:	fc040d23          	sb	zero,-38(s0)
10006e5a:	fcd40da3          	sb	a3,-37(s0)
10006e5e:	fce40e23          	sb	a4,-36(s0)
10006e62:	07d00393          	li	t2,125
10006e66:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45455555>
10006e6a:	00094683          	lbu	a3,0(s2)
10006e6e:	0005c583          	lbu	a1,0(a1)
10006e72:	fcf40ea3          	sb	a5,-35(s0)
10006e76:	fc940f23          	sb	s1,-34(s0)
10006e7a:	fcd40fa3          	sb	a3,-33(s0)
10006e7e:	fe7400a3          	sb	t2,-31(s0)
10006e82:	01065693          	srli	a3,a2,0x10
10006e86:	8e55                	or	a2,a2,a3
10006e88:	fff64613          	not	a2,a2
10006e8c:	00165693          	srli	a3,a2,0x1
10006e90:	8ef9                	and	a3,a3,a4
10006e92:	fd840713          	addi	a4,s0,-40
10006e96:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x23233333>
10006e9a:	9a79                	andi	a2,a2,-2
10006e9c:	8e15                	sub	a2,a2,a3
10006e9e:	00f676b3          	and	a3,a2,a5
10006ea2:	8209                	srli	a2,a2,0x2
10006ea4:	8e7d                	and	a2,a2,a5
10006ea6:	05c00893          	li	a7,92
10006eaa:	9636                	add	a2,a2,a3
10006eac:	00465693          	srli	a3,a2,0x4
10006eb0:	9636                	add	a2,a2,a3
10006eb2:	07500693          	li	a3,117
10006eb6:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10006eba:	8e65                	and	a2,a2,s1
10006ebc:	07b00493          	li	s1,123
10006ec0:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10006ec4:	02f60633          	mul	a2,a2,a5
10006ec8:	8269                	srli	a2,a2,0x1a
10006eca:	ffe60793          	addi	a5,a2,-2
10006ece:	963a                	add	a2,a2,a4
10006ed0:	973e                	add	a4,a4,a5
10006ed2:	01170023          	sb	a7,0(a4)
10006ed6:	fed60fa3          	sb	a3,-1(a2)
10006eda:	00960023          	sb	s1,0(a2)
10006ede:	feb40023          	sb	a1,-32(s0)
10006ee2:	fd842583          	lw	a1,-40(s0)
10006ee6:	fdc42603          	lw	a2,-36(s0)
10006eea:	fe041683          	lh	a3,-32(s0)
10006eee:	4729                	li	a4,10
10006ef0:	c10c                	sw	a1,0(a0)
10006ef2:	c150                	sw	a2,4(a0)
10006ef4:	00d51423          	sh	a3,8(a0)
10006ef8:	00f50523          	sb	a5,10(a0)
10006efc:	00e505a3          	sb	a4,11(a0)
10006f00:	50b2                	lw	ra,44(sp)
10006f02:	5422                	lw	s0,40(sp)
10006f04:	5492                	lw	s1,36(sp)
10006f06:	5902                	lw	s2,32(sp)
10006f08:	6145                	addi	sp,sp,48
10006f0a:	8082                	ret
10006f0c:	659d                	lui	a1,0x7
10006f0e:	20000613          	li	a2,512
10006f12:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x1c78>
10006f16:	a269                	j	100070a0 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006f18:	10067613          	andi	a2,a2,256
10006f1c:	c21d                	beqz	a2,10006f42 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006f1e:	6589                	lui	a1,0x2
10006f20:	20000613          	li	a2,512
10006f24:	75c58593          	addi	a1,a1,1884 # 275c <.Ldebug_abbrev0+0x1d7>
10006f28:	aaa5                	j	100070a0 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006f2a:	659d                	lui	a1,0x7
10006f2c:	a2b5                	j	10007098 <core::char::methods::<impl char>::escape_debug_ext+0x326>
10006f2e:	659d                	lui	a1,0x7
10006f30:	20000613          	li	a2,512
10006f34:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x2278>
10006f38:	a2a5                	j	100070a0 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006f3a:	0622                	slli	a2,a2,0x8
10006f3c:	8261                	srli	a2,a2,0x18
10006f3e:	14061c63          	bnez	a2,10007096 <core::char::methods::<impl char>::escape_debug_ext+0x324>
10006f42:	892a                	mv	s2,a0
10006f44:	84ae                	mv	s1,a1
10006f46:	852e                	mv	a0,a1
10006f48:	00002097          	auipc	ra,0x2
10006f4c:	9d8080e7          	jalr	-1576(ra) # 10008920 <core::unicode::printable::is_printable>
10006f50:	cd09                	beqz	a0,10006f6a <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
10006f52:	08000513          	li	a0,128
10006f56:	00a90023          	sb	a0,0(s2)
10006f5a:	00992223          	sw	s1,4(s2)
10006f5e:	50b2                	lw	ra,44(sp)
10006f60:	5422                	lw	s0,40(sp)
10006f62:	5492                	lw	s1,36(sp)
10006f64:	5902                	lw	s2,32(sp)
10006f66:	6145                	addi	sp,sp,48
10006f68:	8082                	ret
10006f6a:	86a6                	mv	a3,s1
10006f6c:	0014d313          	srli	t1,s1,0x1
10006f70:	555552b7          	lui	t0,0x55555
10006f74:	333338b7          	lui	a7,0x33333
10006f78:	0f0f1837          	lui	a6,0xf0f1
10006f7c:	0144d393          	srli	t2,s1,0x14
10006f80:	1000a7b7          	lui	a5,0x1000a
10006f84:	d4c78793          	addi	a5,a5,-692 # 10009d4c <.Lanon.db038e39b13a6c91a92e20c8a3c8f620.0+0x50>
10006f88:	00c49513          	slli	a0,s1,0xc
10006f8c:	01049593          	slli	a1,s1,0x10
10006f90:	01449613          	slli	a2,s1,0x14
10006f94:	01849713          	slli	a4,s1,0x18
10006f98:	0064e4b3          	or	s1,s1,t1
10006f9c:	8abd                	andi	a3,a3,15
10006f9e:	93be                	add	t2,t2,a5
10006fa0:	8171                	srli	a0,a0,0x1c
10006fa2:	81f1                	srli	a1,a1,0x1c
10006fa4:	8271                	srli	a2,a2,0x1c
10006fa6:	8371                	srli	a4,a4,0x1c
10006fa8:	96be                	add	a3,a3,a5
10006faa:	953e                	add	a0,a0,a5
10006fac:	95be                	add	a1,a1,a5
10006fae:	963e                	add	a2,a2,a5
10006fb0:	973e                	add	a4,a4,a5
10006fb2:	0024d793          	srli	a5,s1,0x2
10006fb6:	8cdd                	or	s1,s1,a5
10006fb8:	0044d793          	srli	a5,s1,0x4
10006fbc:	8cdd                	or	s1,s1,a5
10006fbe:	0084d793          	srli	a5,s1,0x8
10006fc2:	8fc5                	or	a5,a5,s1
10006fc4:	01010337          	lui	t1,0x1010
10006fc8:	0003c483          	lbu	s1,0(t2)
10006fcc:	00054503          	lbu	a0,0(a0)
10006fd0:	0005c583          	lbu	a1,0(a1)
10006fd4:	00064603          	lbu	a2,0(a2)
10006fd8:	fe041223          	sh	zero,-28(s0)
10006fdc:	fe040323          	sb	zero,-26(s0)
10006fe0:	fe9403a3          	sb	s1,-25(s0)
10006fe4:	fea40423          	sb	a0,-24(s0)
10006fe8:	07d00513          	li	a0,125
10006fec:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45455555>
10006ff0:	00074703          	lbu	a4,0(a4)
10006ff4:	0006c683          	lbu	a3,0(a3)
10006ff8:	feb404a3          	sb	a1,-23(s0)
10006ffc:	fec40523          	sb	a2,-22(s0)
10007000:	fee405a3          	sb	a4,-21(s0)
10007004:	fea406a3          	sb	a0,-19(s0)
10007008:	0107d513          	srli	a0,a5,0x10
1000700c:	8d5d                	or	a0,a0,a5
1000700e:	fff54513          	not	a0,a0
10007012:	00155593          	srli	a1,a0,0x1
10007016:	8de5                	and	a1,a1,s1
10007018:	fe440613          	addi	a2,s0,-28
1000701c:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x23233333>
10007020:	9979                	andi	a0,a0,-2
10007022:	8d0d                	sub	a0,a0,a1
10007024:	00e575b3          	and	a1,a0,a4
10007028:	8109                	srli	a0,a0,0x2
1000702a:	8d79                	and	a0,a0,a4
1000702c:	05c00713          	li	a4,92
10007030:	952e                	add	a0,a0,a1
10007032:	00455593          	srli	a1,a0,0x4
10007036:	952e                	add	a0,a0,a1
10007038:	07500593          	li	a1,117
1000703c:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a9a5c>
10007040:	8d7d                	and	a0,a0,a5
10007042:	07b00793          	li	a5,123
10007046:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
1000704a:	02950533          	mul	a0,a0,s1
1000704e:	8169                	srli	a0,a0,0x1a
10007050:	ffe50493          	addi	s1,a0,-2
10007054:	9532                	add	a0,a0,a2
10007056:	9626                	add	a2,a2,s1
10007058:	00e60023          	sb	a4,0(a2)
1000705c:	feb50fa3          	sb	a1,-1(a0)
10007060:	00f50023          	sb	a5,0(a0)
10007064:	fed40623          	sb	a3,-20(s0)
10007068:	fe442503          	lw	a0,-28(s0)
1000706c:	fe842583          	lw	a1,-24(s0)
10007070:	fec41603          	lh	a2,-20(s0)
10007074:	46a9                	li	a3,10
10007076:	00a92023          	sw	a0,0(s2)
1000707a:	00b92223          	sw	a1,4(s2)
1000707e:	00c91423          	sh	a2,8(s2)
10007082:	00990523          	sb	s1,10(s2)
10007086:	00d905a3          	sb	a3,11(s2)
1000708a:	50b2                	lw	ra,44(sp)
1000708c:	5422                	lw	s0,40(sp)
1000708e:	5492                	lw	s1,36(sp)
10007090:	5902                	lw	s2,32(sp)
10007092:	6145                	addi	sp,sp,48
10007094:	8082                	ret
10007096:	6589                	lui	a1,0x2
10007098:	20000613          	li	a2,512
1000709c:	25c58593          	addi	a1,a1,604 # 225c <.Lline_table_start0+0x1f>
100070a0:	c10c                	sw	a1,0(a0)
100070a2:	00051223          	sh	zero,4(a0)
100070a6:	00051323          	sh	zero,6(a0)
100070aa:	00051423          	sh	zero,8(a0)
100070ae:	00c51523          	sh	a2,10(a0)
100070b2:	50b2                	lw	ra,44(sp)
100070b4:	5422                	lw	s0,40(sp)
100070b6:	5492                	lw	s1,36(sp)
100070b8:	5902                	lw	s2,32(sp)
100070ba:	6145                	addi	sp,sp,48
100070bc:	8082                	ret

100070be <core::option::unwrap_failed>:
100070be:	1141                	addi	sp,sp,-16
100070c0:	c606                	sw	ra,12(sp)
100070c2:	c422                	sw	s0,8(sp)
100070c4:	0800                	addi	s0,sp,16
100070c6:	862a                	mv	a2,a0
100070c8:	1000b537          	lui	a0,0x1000b
100070cc:	ed350513          	addi	a0,a0,-301 # 1000aed3 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
100070d0:	02b00593          	li	a1,43
100070d4:	00000097          	auipc	ra,0x0
100070d8:	07a080e7          	jalr	122(ra) # 1000714e <core::panicking::panic>

100070dc <core::panicking::panic_fmt>:
100070dc:	1101                	addi	sp,sp,-32
100070de:	ce06                	sw	ra,28(sp)
100070e0:	cc22                	sw	s0,24(sp)
100070e2:	1000                	addi	s0,sp,32
100070e4:	4605                	li	a2,1
100070e6:	fea42623          	sw	a0,-20(s0)
100070ea:	feb42823          	sw	a1,-16(s0)
100070ee:	fec41a23          	sh	a2,-12(s0)
100070f2:	fec40513          	addi	a0,s0,-20
100070f6:	ffffa097          	auipc	ra,0xffffa
100070fa:	cc6080e7          	jalr	-826(ra) # 10000dbc <rust_begin_unwind>

100070fe <core::panicking::panic_nounwind_fmt>:
100070fe:	7179                	addi	sp,sp,-48
10007100:	d606                	sw	ra,44(sp)
10007102:	d422                	sw	s0,40(sp)
10007104:	1800                	addi	s0,sp,48
10007106:	01052803          	lw	a6,16(a0)
1000710a:	01452883          	lw	a7,20(a0)
1000710e:	411c                	lw	a5,0(a0)
10007110:	4154                	lw	a3,4(a0)
10007112:	4518                	lw	a4,8(a0)
10007114:	4548                	lw	a0,12(a0)
10007116:	ff042223          	sw	a6,-28(s0)
1000711a:	ff142423          	sw	a7,-24(s0)
1000711e:	fd440813          	addi	a6,s0,-44
10007122:	fcf42a23          	sw	a5,-44(s0)
10007126:	fcd42c23          	sw	a3,-40(s0)
1000712a:	fce42e23          	sw	a4,-36(s0)
1000712e:	fea42023          	sw	a0,-32(s0)
10007132:	ff042623          	sw	a6,-20(s0)
10007136:	fec42823          	sw	a2,-16(s0)
1000713a:	fe040a23          	sb	zero,-12(s0)
1000713e:	feb40aa3          	sb	a1,-11(s0)
10007142:	fec40513          	addi	a0,s0,-20
10007146:	ffffa097          	auipc	ra,0xffffa
1000714a:	c76080e7          	jalr	-906(ra) # 10000dbc <rust_begin_unwind>

1000714e <core::panicking::panic>:
1000714e:	7179                	addi	sp,sp,-48
10007150:	d606                	sw	ra,44(sp)
10007152:	d422                	sw	s0,40(sp)
10007154:	1800                	addi	s0,sp,48
10007156:	fea42823          	sw	a0,-16(s0)
1000715a:	feb42a23          	sw	a1,-12(s0)
1000715e:	ff040513          	addi	a0,s0,-16
10007162:	4585                	li	a1,1
10007164:	fe042423          	sw	zero,-24(s0)
10007168:	4691                	li	a3,4
1000716a:	fca42c23          	sw	a0,-40(s0)
1000716e:	fcb42e23          	sw	a1,-36(s0)
10007172:	fed42023          	sw	a3,-32(s0)
10007176:	fe042223          	sw	zero,-28(s0)
1000717a:	fd840513          	addi	a0,s0,-40
1000717e:	85b2                	mv	a1,a2
10007180:	00000097          	auipc	ra,0x0
10007184:	f5c080e7          	jalr	-164(ra) # 100070dc <core::panicking::panic_fmt>

10007188 <core::panicking::panic_nounwind>:
10007188:	7179                	addi	sp,sp,-48
1000718a:	d606                	sw	ra,44(sp)
1000718c:	d422                	sw	s0,40(sp)
1000718e:	1800                	addi	s0,sp,48
10007190:	fea42823          	sw	a0,-16(s0)
10007194:	feb42a23          	sw	a1,-12(s0)
10007198:	ff040513          	addi	a0,s0,-16
1000719c:	4585                	li	a1,1
1000719e:	fe042423          	sw	zero,-24(s0)
100071a2:	4611                	li	a2,4
100071a4:	fca42c23          	sw	a0,-40(s0)
100071a8:	fcb42e23          	sw	a1,-36(s0)
100071ac:	fec42023          	sw	a2,-32(s0)
100071b0:	fe042223          	sw	zero,-28(s0)
100071b4:	1000b637          	lui	a2,0x1000b
100071b8:	f1c60613          	addi	a2,a2,-228 # 1000af1c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
100071bc:	fd840513          	addi	a0,s0,-40
100071c0:	4581                	li	a1,0
100071c2:	00000097          	auipc	ra,0x0
100071c6:	f3c080e7          	jalr	-196(ra) # 100070fe <core::panicking::panic_nounwind_fmt>

100071ca <core::panicking::panic_bounds_check>:
100071ca:	7139                	addi	sp,sp,-64
100071cc:	de06                	sw	ra,60(sp)
100071ce:	dc22                	sw	s0,56(sp)
100071d0:	0080                	addi	s0,sp,64
100071d2:	fca42423          	sw	a0,-56(s0)
100071d6:	fcb42623          	sw	a1,-52(s0)
100071da:	fcc40513          	addi	a0,s0,-52
100071de:	100095b7          	lui	a1,0x10009
100071e2:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100071e6:	fc840693          	addi	a3,s0,-56
100071ea:	1000b737          	lui	a4,0x1000b
100071ee:	f4070713          	addi	a4,a4,-192 # 1000af40 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
100071f2:	4789                	li	a5,2
100071f4:	fe042023          	sw	zero,-32(s0)
100071f8:	fea42423          	sw	a0,-24(s0)
100071fc:	feb42623          	sw	a1,-20(s0)
10007200:	fed42823          	sw	a3,-16(s0)
10007204:	f8040693          	addi	a3,s0,-128
10007208:	daec                	sw	a1,116(a3)
1000720a:	fe840513          	addi	a0,s0,-24
1000720e:	cab8                	sw	a4,80(a3)
10007210:	cafc                	sw	a5,84(a3)
10007212:	cea8                	sw	a0,88(a3)
10007214:	cefc                	sw	a5,92(a3)
10007216:	fd040513          	addi	a0,s0,-48
1000721a:	85b2                	mv	a1,a2
1000721c:	00000097          	auipc	ra,0x0
10007220:	ec0080e7          	jalr	-320(ra) # 100070dc <core::panicking::panic_fmt>

10007224 <core::panicking::panic_null_pointer_dereference>:
10007224:	1101                	addi	sp,sp,-32
10007226:	ce06                	sw	ra,28(sp)
10007228:	cc22                	sw	s0,24(sp)
1000722a:	1000                	addi	s0,sp,32
1000722c:	862a                	mv	a2,a0
1000722e:	1000b537          	lui	a0,0x1000b
10007232:	f7450513          	addi	a0,a0,-140 # 1000af74 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.238>
10007236:	4585                	li	a1,1
10007238:	fe042823          	sw	zero,-16(s0)
1000723c:	4691                	li	a3,4
1000723e:	f8040713          	addi	a4,s0,-128
10007242:	d328                	sw	a0,96(a4)
10007244:	d36c                	sw	a1,100(a4)
10007246:	d734                	sw	a3,104(a4)
10007248:	fe042623          	sw	zero,-20(s0)
1000724c:	fe040513          	addi	a0,s0,-32
10007250:	4581                	li	a1,0
10007252:	00000097          	auipc	ra,0x0
10007256:	eac080e7          	jalr	-340(ra) # 100070fe <core::panicking::panic_nounwind_fmt>

1000725a <core::result::unwrap_failed>:
1000725a:	7139                	addi	sp,sp,-64
1000725c:	de06                	sw	ra,60(sp)
1000725e:	dc22                	sw	s0,56(sp)
10007260:	0080                	addi	s0,sp,64
10007262:	fca42023          	sw	a0,-64(s0)
10007266:	fcb42223          	sw	a1,-60(s0)
1000726a:	fcc42423          	sw	a2,-56(s0)
1000726e:	fcd42623          	sw	a3,-52(s0)
10007272:	fc040813          	addi	a6,s0,-64
10007276:	100098b7          	lui	a7,0x10009
1000727a:	ef888893          	addi	a7,a7,-264 # 10008ef8 <<&T as core::fmt::Display>::fmt>
1000727e:	fc840613          	addi	a2,s0,-56
10007282:	100096b7          	lui	a3,0x10009
10007286:	ee268693          	addi	a3,a3,-286 # 10008ee2 <<&T as core::fmt::Debug>::fmt>
1000728a:	1000b7b7          	lui	a5,0x1000b
1000728e:	f8078793          	addi	a5,a5,-128 # 1000af80 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
10007292:	4509                	li	a0,2
10007294:	fe042023          	sw	zero,-32(s0)
10007298:	fe840593          	addi	a1,s0,-24
1000729c:	ff042423          	sw	a6,-24(s0)
100072a0:	ff142623          	sw	a7,-20(s0)
100072a4:	fec42823          	sw	a2,-16(s0)
100072a8:	fed42a23          	sw	a3,-12(s0)
100072ac:	fcf42823          	sw	a5,-48(s0)
100072b0:	fca42a23          	sw	a0,-44(s0)
100072b4:	fcb42c23          	sw	a1,-40(s0)
100072b8:	fca42e23          	sw	a0,-36(s0)
100072bc:	fd040513          	addi	a0,s0,-48
100072c0:	85ba                	mv	a1,a4
100072c2:	00000097          	auipc	ra,0x0
100072c6:	e1a080e7          	jalr	-486(ra) # 100070dc <core::panicking::panic_fmt>

100072ca <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
100072ca:	715d                	addi	sp,sp,-80
100072cc:	c686                	sw	ra,76(sp)
100072ce:	c4a2                	sw	s0,72(sp)
100072d0:	c2a6                	sw	s1,68(sp)
100072d2:	c0ca                	sw	s2,64(sp)
100072d4:	de4e                	sw	s3,60(sp)
100072d6:	dc52                	sw	s4,56(sp)
100072d8:	da56                	sw	s5,52(sp)
100072da:	d85a                	sw	s6,48(sp)
100072dc:	d65e                	sw	s7,44(sp)
100072de:	d462                	sw	s8,40(sp)
100072e0:	d266                	sw	s9,36(sp)
100072e2:	d06a                	sw	s10,32(sp)
100072e4:	ce6e                	sw	s11,28(sp)
100072e6:	0880                	addi	s0,sp,80
100072e8:	8c32                	mv	s8,a2
100072ea:	892e                	mv	s2,a1
100072ec:	4981                	li	s3,0
100072ee:	4b01                	li	s6,0
100072f0:	4b81                	li	s7,0
100072f2:	0a0a15b7          	lui	a1,0xa0a1
100072f6:	01010637          	lui	a2,0x1010
100072fa:	4114                	lw	a3,0(a0)
100072fc:	fcd42223          	sw	a3,-60(s0)
10007300:	4154                	lw	a3,4(a0)
10007302:	fcd42023          	sw	a3,-64(s0)
10007306:	4508                	lw	a0,8(a0)
10007308:	fca42423          	sw	a0,-56(s0)
1000730c:	fff90513          	addi	a0,s2,-1
10007310:	faa42c23          	sw	a0,-72(s0)
10007314:	41800533          	neg	a0,s8
10007318:	faa42e23          	sw	a0,-68(s0)
1000731c:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa059557>
10007320:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc8c4d>
10007324:	4d29                	li	s10,10
10007326:	80808537          	lui	a0,0x80808
1000732a:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x70708080>
1000732e:	a815                	j	10007362 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
10007330:	fb842503          	lw	a0,-72(s0)
10007334:	9556                	add	a0,a0,s5
10007336:	00054503          	lbu	a0,0(a0)
1000733a:	1559                	addi	a0,a0,-10
1000733c:	00153513          	seqz	a0,a0
10007340:	fc842583          	lw	a1,-56(s0)
10007344:	00a58023          	sb	a0,0(a1)
10007348:	fc042503          	lw	a0,-64(s0)
1000734c:	4554                	lw	a3,12(a0)
1000734e:	413a8633          	sub	a2,s5,s3
10007352:	013905b3          	add	a1,s2,s3
10007356:	fc442503          	lw	a0,-60(s0)
1000735a:	9682                	jalr	a3
1000735c:	89a6                	mv	s3,s1
1000735e:	12051863          	bnez	a0,1000748e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10007362:	001bf513          	andi	a0,s7,1
10007366:	12051263          	bnez	a0,1000748a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
1000736a:	016c7763          	bgeu	s8,s6,10007378 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
1000736e:	0f3c1663          	bne	s8,s3,1000745a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
10007372:	aa21                	j	1000748a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10007374:	ff6c6de3          	bltu	s8,s6,1000736e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
10007378:	416c0833          	sub	a6,s8,s6
1000737c:	01690533          	add	a0,s2,s6
10007380:	459d                	li	a1,7
10007382:	0305e263          	bltu	a1,a6,100073a6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
10007386:	0d6c0763          	beq	s8,s6,10007454 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
1000738a:	4581                	li	a1,0
1000738c:	fbc42603          	lw	a2,-68(s0)
10007390:	965a                	add	a2,a2,s6
10007392:	86aa                	mv	a3,a0
10007394:	0006c703          	lbu	a4,0(a3)
10007398:	09a70863          	beq	a4,s10,10007428 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
1000739c:	15fd                	addi	a1,a1,-1
1000739e:	0685                	addi	a3,a3,1
100073a0:	feb61ae3          	bne	a2,a1,10007394 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
100073a4:	a845                	j	10007454 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
100073a6:	00350713          	addi	a4,a0,3
100073aa:	9b71                	andi	a4,a4,-4
100073ac:	40a70633          	sub	a2,a4,a0
100073b0:	c205                	beqz	a2,100073d0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
100073b2:	4681                	li	a3,0
100073b4:	00d505b3          	add	a1,a0,a3
100073b8:	0005c583          	lbu	a1,0(a1)
100073bc:	07a58863          	beq	a1,s10,1000742c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
100073c0:	0685                	addi	a3,a3,1
100073c2:	fed619e3          	bne	a2,a3,100073b4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
100073c6:	ff880693          	addi	a3,a6,-8
100073ca:	00c6f563          	bgeu	a3,a2,100073d4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
100073ce:	a81d                	j	10007404 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
100073d0:	ff880693          	addi	a3,a6,-8
100073d4:	4591                	li	a1,4
100073d6:	972e                	add	a4,a4,a1
100073d8:	ffc72783          	lw	a5,-4(a4)
100073dc:	4304                	lw	s1,0(a4)
100073de:	0147c5b3          	xor	a1,a5,s4
100073e2:	0144c4b3          	xor	s1,s1,s4
100073e6:	40bc85b3          	sub	a1,s9,a1
100073ea:	8ddd                	or	a1,a1,a5
100073ec:	409c87b3          	sub	a5,s9,s1
100073f0:	8fc5                	or	a5,a5,s1
100073f2:	8dfd                	and	a1,a1,a5
100073f4:	01b5f5b3          	and	a1,a1,s11
100073f8:	01b59663          	bne	a1,s11,10007404 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
100073fc:	0621                	addi	a2,a2,8
100073fe:	0721                	addi	a4,a4,8
10007400:	fcc6fce3          	bgeu	a3,a2,100073d8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
10007404:	04c80863          	beq	a6,a2,10007454 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007408:	00c506b3          	add	a3,a0,a2
1000740c:	40c005b3          	neg	a1,a2
10007410:	fbc42603          	lw	a2,-68(s0)
10007414:	965a                	add	a2,a2,s6
10007416:	0006c703          	lbu	a4,0(a3)
1000741a:	01a70763          	beq	a4,s10,10007428 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
1000741e:	15fd                	addi	a1,a1,-1
10007420:	0685                	addi	a3,a3,1
10007422:	feb61ae3          	bne	a2,a1,10007416 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
10007426:	a03d                	j	10007454 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10007428:	40b006b3          	neg	a3,a1
1000742c:	016685b3          	add	a1,a3,s6
10007430:	00158b13          	addi	s6,a1,1
10007434:	f585f0e3          	bgeu	a1,s8,10007374 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007438:	9536                	add	a0,a0,a3
1000743a:	00054503          	lbu	a0,0(a0)
1000743e:	f3a51be3          	bne	a0,s10,10007374 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10007442:	4b81                	li	s7,0
10007444:	84da                	mv	s1,s6
10007446:	8ada                	mv	s5,s6
10007448:	fc842503          	lw	a0,-56(s0)
1000744c:	00054503          	lbu	a0,0(a0)
10007450:	c90d                	beqz	a0,10007482 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10007452:	a821                	j	1000746a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10007454:	8b62                	mv	s6,s8
10007456:	033c0a63          	beq	s8,s3,1000748a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
1000745a:	4b85                	li	s7,1
1000745c:	84ce                	mv	s1,s3
1000745e:	8ae2                	mv	s5,s8
10007460:	fc842503          	lw	a0,-56(s0)
10007464:	00054503          	lbu	a0,0(a0)
10007468:	cd09                	beqz	a0,10007482 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
1000746a:	fc042503          	lw	a0,-64(s0)
1000746e:	4554                	lw	a3,12(a0)
10007470:	4611                	li	a2,4
10007472:	fc442503          	lw	a0,-60(s0)
10007476:	1000b5b7          	lui	a1,0x1000b
1000747a:	ecf58593          	addi	a1,a1,-305 # 1000aecf <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
1000747e:	9682                	jalr	a3
10007480:	e519                	bnez	a0,1000748e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10007482:	eb3a97e3          	bne	s5,s3,10007330 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
10007486:	4501                	li	a0,0
10007488:	bd65                	j	10007340 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
1000748a:	4501                	li	a0,0
1000748c:	a011                	j	10007490 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
1000748e:	4505                	li	a0,1
10007490:	40b6                	lw	ra,76(sp)
10007492:	4426                	lw	s0,72(sp)
10007494:	4496                	lw	s1,68(sp)
10007496:	4906                	lw	s2,64(sp)
10007498:	59f2                	lw	s3,60(sp)
1000749a:	5a62                	lw	s4,56(sp)
1000749c:	5ad2                	lw	s5,52(sp)
1000749e:	5b42                	lw	s6,48(sp)
100074a0:	5bb2                	lw	s7,44(sp)
100074a2:	5c22                	lw	s8,40(sp)
100074a4:	5c92                	lw	s9,36(sp)
100074a6:	5d02                	lw	s10,32(sp)
100074a8:	4df2                	lw	s11,28(sp)
100074aa:	6161                	addi	sp,sp,80
100074ac:	8082                	ret

100074ae <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
100074ae:	1101                	addi	sp,sp,-32
100074b0:	ce06                	sw	ra,28(sp)
100074b2:	cc22                	sw	s0,24(sp)
100074b4:	ca26                	sw	s1,20(sp)
100074b6:	c84a                	sw	s2,16(sp)
100074b8:	c64e                	sw	s3,12(sp)
100074ba:	c452                	sw	s4,8(sp)
100074bc:	1000                	addi	s0,sp,32
100074be:	4504                	lw	s1,8(a0)
100074c0:	0004c603          	lbu	a2,0(s1)
100074c4:	00052903          	lw	s2,0(a0)
100074c8:	00452983          	lw	s3,4(a0)
100074cc:	c61d                	beqz	a2,100074fa <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
100074ce:	00c9a703          	lw	a4,12(s3)
100074d2:	1000b6b7          	lui	a3,0x1000b
100074d6:	ecf68693          	addi	a3,a3,-305 # 1000aecf <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
100074da:	4611                	li	a2,4
100074dc:	854a                	mv	a0,s2
100074de:	8a2e                	mv	s4,a1
100074e0:	85b6                	mv	a1,a3
100074e2:	9702                	jalr	a4
100074e4:	85d2                	mv	a1,s4
100074e6:	c911                	beqz	a0,100074fa <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
100074e8:	4505                	li	a0,1
100074ea:	40f2                	lw	ra,28(sp)
100074ec:	4462                	lw	s0,24(sp)
100074ee:	44d2                	lw	s1,20(sp)
100074f0:	4942                	lw	s2,16(sp)
100074f2:	49b2                	lw	s3,12(sp)
100074f4:	4a22                	lw	s4,8(sp)
100074f6:	6105                	addi	sp,sp,32
100074f8:	8082                	ret
100074fa:	ff658513          	addi	a0,a1,-10
100074fe:	00153513          	seqz	a0,a0
10007502:	00a48023          	sb	a0,0(s1)
10007506:	0109a783          	lw	a5,16(s3)
1000750a:	854a                	mv	a0,s2
1000750c:	40f2                	lw	ra,28(sp)
1000750e:	4462                	lw	s0,24(sp)
10007510:	44d2                	lw	s1,20(sp)
10007512:	4942                	lw	s2,16(sp)
10007514:	49b2                	lw	s3,12(sp)
10007516:	4a22                	lw	s4,8(sp)
10007518:	6105                	addi	sp,sp,32
1000751a:	8782                	jr	a5

1000751c <core::fmt::builders::DebugStruct::field>:
1000751c:	711d                	addi	sp,sp,-96
1000751e:	ce86                	sw	ra,92(sp)
10007520:	cca2                	sw	s0,88(sp)
10007522:	caa6                	sw	s1,84(sp)
10007524:	c8ca                	sw	s2,80(sp)
10007526:	c6ce                	sw	s3,76(sp)
10007528:	c4d2                	sw	s4,72(sp)
1000752a:	c2d6                	sw	s5,68(sp)
1000752c:	c0da                	sw	s6,64(sp)
1000752e:	de5e                	sw	s7,60(sp)
10007530:	dc62                	sw	s8,56(sp)
10007532:	1080                	addi	s0,sp,96
10007534:	8aaa                	mv	s5,a0
10007536:	00454503          	lbu	a0,4(a0)
1000753a:	4b05                	li	s6,1
1000753c:	4485                	li	s1,1
1000753e:	c115                	beqz	a0,10007562 <core::fmt::builders::DebugStruct::field+0x46>
10007540:	009a8223          	sb	s1,4(s5)
10007544:	016a82a3          	sb	s6,5(s5)
10007548:	8556                	mv	a0,s5
1000754a:	40f6                	lw	ra,92(sp)
1000754c:	4466                	lw	s0,88(sp)
1000754e:	44d6                	lw	s1,84(sp)
10007550:	4946                	lw	s2,80(sp)
10007552:	49b6                	lw	s3,76(sp)
10007554:	4a26                	lw	s4,72(sp)
10007556:	4a96                	lw	s5,68(sp)
10007558:	4b06                	lw	s6,64(sp)
1000755a:	5bf2                	lw	s7,60(sp)
1000755c:	5c62                	lw	s8,56(sp)
1000755e:	6125                	addi	sp,sp,96
10007560:	8082                	ret
10007562:	89ba                	mv	s3,a4
10007564:	8936                	mv	s2,a3
10007566:	000aaa03          	lw	s4,0(s5)
1000756a:	005ac683          	lbu	a3,5(s5)
1000756e:	014a4503          	lbu	a0,20(s4)
10007572:	8911                	andi	a0,a0,4
10007574:	e909                	bnez	a0,10007586 <core::fmt::builders::DebugStruct::field+0x6a>
10007576:	8bae                	mv	s7,a1
10007578:	8c32                	mv	s8,a2
1000757a:	e6ed                	bnez	a3,10007664 <core::fmt::builders::DebugStruct::field+0x148>
1000757c:	1000b5b7          	lui	a1,0x1000b
10007580:	fa858593          	addi	a1,a1,-88 # 1000afa8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
10007584:	a0e5                	j	1000766c <core::fmt::builders::DebugStruct::field+0x150>
10007586:	e29d                	bnez	a3,100075ac <core::fmt::builders::DebugStruct::field+0x90>
10007588:	020a2683          	lw	a3,32(s4)
1000758c:	01ca2503          	lw	a0,28(s4)
10007590:	46d8                	lw	a4,12(a3)
10007592:	1000b6b7          	lui	a3,0x1000b
10007596:	fad68693          	addi	a3,a3,-83 # 1000afad <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
1000759a:	8bb2                	mv	s7,a2
1000759c:	460d                	li	a2,3
1000759e:	84ae                	mv	s1,a1
100075a0:	85b6                	mv	a1,a3
100075a2:	9702                	jalr	a4
100075a4:	85a6                	mv	a1,s1
100075a6:	865e                	mv	a2,s7
100075a8:	4485                	li	s1,1
100075aa:	f959                	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
100075ac:	000a2503          	lw	a0,0(s4)
100075b0:	01ca2683          	lw	a3,28(s4)
100075b4:	faa42a23          	sw	a0,-76(s0)
100075b8:	004a2503          	lw	a0,4(s4)
100075bc:	020a2703          	lw	a4,32(s4)
100075c0:	faa42c23          	sw	a0,-72(s0)
100075c4:	008a2503          	lw	a0,8(s4)
100075c8:	faa42e23          	sw	a0,-68(s0)
100075cc:	00ca2503          	lw	a0,12(s4)
100075d0:	fca42023          	sw	a0,-64(s0)
100075d4:	010a2503          	lw	a0,16(s4)
100075d8:	fca42223          	sw	a0,-60(s0)
100075dc:	014a2503          	lw	a0,20(s4)
100075e0:	4485                	li	s1,1
100075e2:	fb340793          	addi	a5,s0,-77
100075e6:	fca42423          	sw	a0,-56(s0)
100075ea:	fa440813          	addi	a6,s0,-92
100075ee:	018a2503          	lw	a0,24(s4)
100075f2:	fad42223          	sw	a3,-92(s0)
100075f6:	fae42423          	sw	a4,-88(s0)
100075fa:	faf42623          	sw	a5,-84(s0)
100075fe:	1000b6b7          	lui	a3,0x1000b
10007602:	f9068693          	addi	a3,a3,-112 # 1000af90 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007606:	fa9409a3          	sb	s1,-77(s0)
1000760a:	fca42623          	sw	a0,-52(s0)
1000760e:	fd042823          	sw	a6,-48(s0)
10007612:	fcd42a23          	sw	a3,-44(s0)
10007616:	fa440513          	addi	a0,s0,-92
1000761a:	00000097          	auipc	ra,0x0
1000761e:	cb0080e7          	jalr	-848(ra) # 100072ca <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10007622:	fd19                	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
10007624:	1000b5b7          	lui	a1,0x1000b
10007628:	f7c58593          	addi	a1,a1,-132 # 1000af7c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
1000762c:	fa440513          	addi	a0,s0,-92
10007630:	4609                	li	a2,2
10007632:	00000097          	auipc	ra,0x0
10007636:	c98080e7          	jalr	-872(ra) # 100072ca <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
1000763a:	f119                	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
1000763c:	00c9a603          	lw	a2,12(s3)
10007640:	fb440593          	addi	a1,s0,-76
10007644:	854a                	mv	a0,s2
10007646:	9602                	jalr	a2
10007648:	ee051ce3          	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
1000764c:	fd442583          	lw	a1,-44(s0)
10007650:	fd042503          	lw	a0,-48(s0)
10007654:	45d4                	lw	a3,12(a1)
10007656:	1000b5b7          	lui	a1,0x1000b
1000765a:	fb058593          	addi	a1,a1,-80 # 1000afb0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
1000765e:	4609                	li	a2,2
10007660:	9682                	jalr	a3
10007662:	a8b1                	j	100076be <core::fmt::builders::DebugStruct::field+0x1a2>
10007664:	1000b5b7          	lui	a1,0x1000b
10007668:	fab58593          	addi	a1,a1,-85 # 1000afab <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
1000766c:	020a2603          	lw	a2,32(s4)
10007670:	01ca2503          	lw	a0,28(s4)
10007674:	4658                	lw	a4,12(a2)
10007676:	0036c613          	xori	a2,a3,3
1000767a:	9702                	jalr	a4
1000767c:	4485                	li	s1,1
1000767e:	ec0511e3          	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
10007682:	8662                	mv	a2,s8
10007684:	85de                	mv	a1,s7
10007686:	020a2683          	lw	a3,32(s4)
1000768a:	01ca2503          	lw	a0,28(s4)
1000768e:	46d4                	lw	a3,12(a3)
10007690:	9682                	jalr	a3
10007692:	4485                	li	s1,1
10007694:	ea0516e3          	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
10007698:	020a2583          	lw	a1,32(s4)
1000769c:	01ca2503          	lw	a0,28(s4)
100076a0:	45d4                	lw	a3,12(a1)
100076a2:	1000b5b7          	lui	a1,0x1000b
100076a6:	f7c58593          	addi	a1,a1,-132 # 1000af7c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
100076aa:	4609                	li	a2,2
100076ac:	9682                	jalr	a3
100076ae:	4485                	li	s1,1
100076b0:	e80518e3          	bnez	a0,10007540 <core::fmt::builders::DebugStruct::field+0x24>
100076b4:	00c9a603          	lw	a2,12(s3)
100076b8:	854a                	mv	a0,s2
100076ba:	85d2                	mv	a1,s4
100076bc:	9602                	jalr	a2
100076be:	84aa                	mv	s1,a0
100076c0:	b541                	j	10007540 <core::fmt::builders::DebugStruct::field+0x24>

100076c2 <core::fmt::Write::write_fmt>:
100076c2:	1141                	addi	sp,sp,-16
100076c4:	c606                	sw	ra,12(sp)
100076c6:	c422                	sw	s0,8(sp)
100076c8:	0800                	addi	s0,sp,16
100076ca:	862e                	mv	a2,a1
100076cc:	1000b5b7          	lui	a1,0x1000b
100076d0:	f9058593          	addi	a1,a1,-112 # 1000af90 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
100076d4:	40b2                	lw	ra,12(sp)
100076d6:	4422                	lw	s0,8(sp)
100076d8:	0141                	addi	sp,sp,16
100076da:	00000317          	auipc	t1,0x0
100076de:	00830067          	jr	8(t1) # 100076e2 <core::fmt::write>

100076e2 <core::fmt::write>:
100076e2:	715d                	addi	sp,sp,-80
100076e4:	c686                	sw	ra,76(sp)
100076e6:	c4a2                	sw	s0,72(sp)
100076e8:	c2a6                	sw	s1,68(sp)
100076ea:	c0ca                	sw	s2,64(sp)
100076ec:	de4e                	sw	s3,60(sp)
100076ee:	dc52                	sw	s4,56(sp)
100076f0:	da56                	sw	s5,52(sp)
100076f2:	d85a                	sw	s6,48(sp)
100076f4:	d65e                	sw	s7,44(sp)
100076f6:	d462                	sw	s8,40(sp)
100076f8:	0880                	addi	s0,sp,80
100076fa:	89b2                	mv	s3,a2
100076fc:	02000613          	li	a2,32
10007700:	0109a483          	lw	s1,16(s3)
10007704:	fa042a23          	sw	zero,-76(s0)
10007708:	fa042e23          	sw	zero,-68(s0)
1000770c:	fcc42223          	sw	a2,-60(s0)
10007710:	fc042423          	sw	zero,-56(s0)
10007714:	460d                	li	a2,3
10007716:	fcc40623          	sb	a2,-52(s0)
1000771a:	fca42823          	sw	a0,-48(s0)
1000771e:	fcb42a23          	sw	a1,-44(s0)
10007722:	c8f9                	beqz	s1,100077f8 <core::fmt::write+0x116>
10007724:	0149aa83          	lw	s5,20(s3)
10007728:	120a8363          	beqz	s5,1000784e <core::fmt::write+0x16c>
1000772c:	0009ab83          	lw	s7,0(s3)
10007730:	0089aa03          	lw	s4,8(s3)
10007734:	fffa8513          	addi	a0,s5,-1
10007738:	0a96                	slli	s5,s5,0x5
1000773a:	04c1                	addi	s1,s1,16
1000773c:	4b09                	li	s6,2
1000773e:	0516                	slli	a0,a0,0x5
10007740:	8115                	srli	a0,a0,0x5
10007742:	00150913          	addi	s2,a0,1
10007746:	0b91                	addi	s7,s7,4
10007748:	4c05                	li	s8,1
1000774a:	000ba603          	lw	a2,0(s7)
1000774e:	ca19                	beqz	a2,10007764 <core::fmt::write+0x82>
10007750:	fd442683          	lw	a3,-44(s0)
10007754:	fd042503          	lw	a0,-48(s0)
10007758:	ffcba583          	lw	a1,-4(s7)
1000775c:	46d4                	lw	a3,12(a3)
1000775e:	9682                	jalr	a3
10007760:	10051b63          	bnez	a0,10007876 <core::fmt::write+0x194>
10007764:	00c4c603          	lbu	a2,12(s1)
10007768:	4094                	lw	a3,0(s1)
1000776a:	4498                	lw	a4,8(s1)
1000776c:	ff84a583          	lw	a1,-8(s1)
10007770:	ffc4a503          	lw	a0,-4(s1)
10007774:	fcd42223          	sw	a3,-60(s0)
10007778:	fce42423          	sw	a4,-56(s0)
1000777c:	fcc40623          	sb	a2,-52(s0)
10007780:	c18d                	beqz	a1,100077a2 <core::fmt::write+0xc0>
10007782:	01859663          	bne	a1,s8,1000778e <core::fmt::write+0xac>
10007786:	050e                	slli	a0,a0,0x3
10007788:	9552                	add	a0,a0,s4
1000778a:	410c                	lw	a1,0(a0)
1000778c:	c991                	beqz	a1,100077a0 <core::fmt::write+0xbe>
1000778e:	ff04a603          	lw	a2,-16(s1)
10007792:	fa042a23          	sw	zero,-76(s0)
10007796:	faa42c23          	sw	a0,-72(s0)
1000779a:	01661d63          	bne	a2,s6,100077b4 <core::fmt::write+0xd2>
1000779e:	a025                	j	100077c6 <core::fmt::write+0xe4>
100077a0:	4148                	lw	a0,4(a0)
100077a2:	4585                	li	a1,1
100077a4:	ff04a603          	lw	a2,-16(s1)
100077a8:	fab42a23          	sw	a1,-76(s0)
100077ac:	faa42c23          	sw	a0,-72(s0)
100077b0:	01660b63          	beq	a2,s6,100077c6 <core::fmt::write+0xe4>
100077b4:	ff44a583          	lw	a1,-12(s1)
100077b8:	01861a63          	bne	a2,s8,100077cc <core::fmt::write+0xea>
100077bc:	00359513          	slli	a0,a1,0x3
100077c0:	9552                	add	a0,a0,s4
100077c2:	410c                	lw	a1,0(a0)
100077c4:	c199                	beqz	a1,100077ca <core::fmt::write+0xe8>
100077c6:	4601                	li	a2,0
100077c8:	a019                	j	100077ce <core::fmt::write+0xec>
100077ca:	414c                	lw	a1,4(a0)
100077cc:	4605                	li	a2,1
100077ce:	40c8                	lw	a0,4(s1)
100077d0:	050e                	slli	a0,a0,0x3
100077d2:	00aa06b3          	add	a3,s4,a0
100077d6:	4288                	lw	a0,0(a3)
100077d8:	42d4                	lw	a3,4(a3)
100077da:	fac42e23          	sw	a2,-68(s0)
100077de:	fcb42023          	sw	a1,-64(s0)
100077e2:	fb440593          	addi	a1,s0,-76
100077e6:	9682                	jalr	a3
100077e8:	e559                	bnez	a0,10007876 <core::fmt::write+0x194>
100077ea:	0ba1                	addi	s7,s7,8
100077ec:	1a81                	addi	s5,s5,-32
100077ee:	02048493          	addi	s1,s1,32
100077f2:	f40a9ce3          	bnez	s5,1000774a <core::fmt::write+0x68>
100077f6:	a0b9                	j	10007844 <core::fmt::write+0x162>
100077f8:	00c9a503          	lw	a0,12(s3)
100077fc:	c929                	beqz	a0,1000784e <core::fmt::write+0x16c>
100077fe:	0009aa83          	lw	s5,0(s3)
10007802:	0089a483          	lw	s1,8(s3)
10007806:	00351a13          	slli	s4,a0,0x3
1000780a:	157d                	addi	a0,a0,-1
1000780c:	050e                	slli	a0,a0,0x3
1000780e:	810d                	srli	a0,a0,0x3
10007810:	00150913          	addi	s2,a0,1
10007814:	9a26                	add	s4,s4,s1
10007816:	0a91                	addi	s5,s5,4
10007818:	000aa603          	lw	a2,0(s5)
1000781c:	ca11                	beqz	a2,10007830 <core::fmt::write+0x14e>
1000781e:	fd442683          	lw	a3,-44(s0)
10007822:	fd042503          	lw	a0,-48(s0)
10007826:	ffcaa583          	lw	a1,-4(s5)
1000782a:	46d4                	lw	a3,12(a3)
1000782c:	9682                	jalr	a3
1000782e:	e521                	bnez	a0,10007876 <core::fmt::write+0x194>
10007830:	4088                	lw	a0,0(s1)
10007832:	40d0                	lw	a2,4(s1)
10007834:	fb440593          	addi	a1,s0,-76
10007838:	9602                	jalr	a2
1000783a:	ed15                	bnez	a0,10007876 <core::fmt::write+0x194>
1000783c:	04a1                	addi	s1,s1,8
1000783e:	0aa1                	addi	s5,s5,8
10007840:	fd449ce3          	bne	s1,s4,10007818 <core::fmt::write+0x136>
10007844:	0049a503          	lw	a0,4(s3)
10007848:	00a96863          	bltu	s2,a0,10007858 <core::fmt::write+0x176>
1000784c:	a03d                	j	1000787a <core::fmt::write+0x198>
1000784e:	4901                	li	s2,0
10007850:	0049a503          	lw	a0,4(s3)
10007854:	02a07363          	bgeu	zero,a0,1000787a <core::fmt::write+0x198>
10007858:	0009a583          	lw	a1,0(s3)
1000785c:	090e                	slli	s2,s2,0x3
1000785e:	fd042503          	lw	a0,-48(s0)
10007862:	fd442683          	lw	a3,-44(s0)
10007866:	992e                	add	s2,s2,a1
10007868:	00092583          	lw	a1,0(s2)
1000786c:	00492603          	lw	a2,4(s2)
10007870:	46d4                	lw	a3,12(a3)
10007872:	9682                	jalr	a3
10007874:	c119                	beqz	a0,1000787a <core::fmt::write+0x198>
10007876:	4505                	li	a0,1
10007878:	a011                	j	1000787c <core::fmt::write+0x19a>
1000787a:	4501                	li	a0,0
1000787c:	40b6                	lw	ra,76(sp)
1000787e:	4426                	lw	s0,72(sp)
10007880:	4496                	lw	s1,68(sp)
10007882:	4906                	lw	s2,64(sp)
10007884:	59f2                	lw	s3,60(sp)
10007886:	5a62                	lw	s4,56(sp)
10007888:	5ad2                	lw	s5,52(sp)
1000788a:	5b42                	lw	s6,48(sp)
1000788c:	5bb2                	lw	s7,44(sp)
1000788e:	5c22                	lw	s8,40(sp)
10007890:	6161                	addi	sp,sp,80
10007892:	8082                	ret

10007894 <core::fmt::Formatter::pad_integral>:
10007894:	7139                	addi	sp,sp,-64
10007896:	de06                	sw	ra,60(sp)
10007898:	dc22                	sw	s0,56(sp)
1000789a:	da26                	sw	s1,52(sp)
1000789c:	d84a                	sw	s2,48(sp)
1000789e:	d64e                	sw	s3,44(sp)
100078a0:	d452                	sw	s4,40(sp)
100078a2:	d256                	sw	s5,36(sp)
100078a4:	d05a                	sw	s6,32(sp)
100078a6:	ce5e                	sw	s7,28(sp)
100078a8:	cc62                	sw	s8,24(sp)
100078aa:	ca66                	sw	s9,20(sp)
100078ac:	c86a                	sw	s10,16(sp)
100078ae:	c66e                	sw	s11,12(sp)
100078b0:	0080                	addi	s0,sp,64
100078b2:	89be                	mv	s3,a5
100078b4:	893a                	mv	s2,a4
100078b6:	8a36                	mv	s4,a3
100078b8:	8b32                	mv	s6,a2
100078ba:	c5a9                	beqz	a1,10007904 <core::fmt::Formatter::pad_integral+0x70>
100078bc:	4944                	lw	s1,20(a0)
100078be:	0014fc13          	andi	s8,s1,1
100078c2:	00110ab7          	lui	s5,0x110
100078c6:	000c0463          	beqz	s8,100078ce <core::fmt::Formatter::pad_integral+0x3a>
100078ca:	02b00a93          	li	s5,43
100078ce:	9c4e                	add	s8,s8,s3
100078d0:	0044f593          	andi	a1,s1,4
100078d4:	c1a1                	beqz	a1,10007914 <core::fmt::Formatter::pad_integral+0x80>
100078d6:	45c1                	li	a1,16
100078d8:	04ba7263          	bgeu	s4,a1,1000791c <core::fmt::Formatter::pad_integral+0x88>
100078dc:	4581                	li	a1,0
100078de:	000a0f63          	beqz	s4,100078fc <core::fmt::Formatter::pad_integral+0x68>
100078e2:	014b0633          	add	a2,s6,s4
100078e6:	86da                	mv	a3,s6
100078e8:	00068703          	lb	a4,0(a3)
100078ec:	0685                	addi	a3,a3,1
100078ee:	fc072713          	slti	a4,a4,-64
100078f2:	00174713          	xori	a4,a4,1
100078f6:	95ba                	add	a1,a1,a4
100078f8:	fec698e3          	bne	a3,a2,100078e8 <core::fmt::Formatter::pad_integral+0x54>
100078fc:	9c2e                	add	s8,s8,a1
100078fe:	410c                	lw	a1,0(a0)
10007900:	e99d                	bnez	a1,10007936 <core::fmt::Formatter::pad_integral+0xa2>
10007902:	a8b9                	j	10007960 <core::fmt::Formatter::pad_integral+0xcc>
10007904:	4944                	lw	s1,20(a0)
10007906:	00198c13          	addi	s8,s3,1
1000790a:	02d00a93          	li	s5,45
1000790e:	0044f593          	andi	a1,s1,4
10007912:	f1f1                	bnez	a1,100078d6 <core::fmt::Formatter::pad_integral+0x42>
10007914:	4b01                	li	s6,0
10007916:	410c                	lw	a1,0(a0)
10007918:	c5a1                	beqz	a1,10007960 <core::fmt::Formatter::pad_integral+0xcc>
1000791a:	a831                	j	10007936 <core::fmt::Formatter::pad_integral+0xa2>
1000791c:	8baa                	mv	s7,a0
1000791e:	855a                	mv	a0,s6
10007920:	85d2                	mv	a1,s4
10007922:	00001097          	auipc	ra,0x1
10007926:	a4a080e7          	jalr	-1462(ra) # 1000836c <core::str::count::do_count_chars>
1000792a:	85aa                	mv	a1,a0
1000792c:	855e                	mv	a0,s7
1000792e:	9c2e                	add	s8,s8,a1
10007930:	000ba583          	lw	a1,0(s7)
10007934:	c595                	beqz	a1,10007960 <core::fmt::Formatter::pad_integral+0xcc>
10007936:	00452c83          	lw	s9,4(a0)
1000793a:	039c7363          	bgeu	s8,s9,10007960 <core::fmt::Formatter::pad_integral+0xcc>
1000793e:	88a1                	andi	s1,s1,8
10007940:	e0c1                	bnez	s1,100079c0 <core::fmt::Formatter::pad_integral+0x12c>
10007942:	01854583          	lbu	a1,24(a0)
10007946:	460d                	li	a2,3
10007948:	00c59363          	bne	a1,a2,1000794e <core::fmt::Formatter::pad_integral+0xba>
1000794c:	4585                	li	a1,1
1000794e:	418c8cb3          	sub	s9,s9,s8
10007952:	c5e1                	beqz	a1,10007a1a <core::fmt::Formatter::pad_integral+0x186>
10007954:	4605                	li	a2,1
10007956:	0ac59d63          	bne	a1,a2,10007a10 <core::fmt::Formatter::pad_integral+0x17c>
1000795a:	85e6                	mv	a1,s9
1000795c:	4c81                	li	s9,0
1000795e:	a875                	j	10007a1a <core::fmt::Formatter::pad_integral+0x186>
10007960:	01c52b83          	lw	s7,28(a0)
10007964:	5104                	lw	s1,32(a0)
10007966:	855e                	mv	a0,s7
10007968:	85a6                	mv	a1,s1
1000796a:	8656                	mv	a2,s5
1000796c:	86da                	mv	a3,s6
1000796e:	8752                	mv	a4,s4
10007970:	00000097          	auipc	ra,0x0
10007974:	144080e7          	jalr	324(ra) # 10007ab4 <core::fmt::Formatter::pad_integral::write_prefix>
10007978:	c10d                	beqz	a0,1000799a <core::fmt::Formatter::pad_integral+0x106>
1000797a:	4505                	li	a0,1
1000797c:	50f2                	lw	ra,60(sp)
1000797e:	5462                	lw	s0,56(sp)
10007980:	54d2                	lw	s1,52(sp)
10007982:	5942                	lw	s2,48(sp)
10007984:	59b2                	lw	s3,44(sp)
10007986:	5a22                	lw	s4,40(sp)
10007988:	5a92                	lw	s5,36(sp)
1000798a:	5b02                	lw	s6,32(sp)
1000798c:	4bf2                	lw	s7,28(sp)
1000798e:	4c62                	lw	s8,24(sp)
10007990:	4cd2                	lw	s9,20(sp)
10007992:	4d42                	lw	s10,16(sp)
10007994:	4db2                	lw	s11,12(sp)
10007996:	6121                	addi	sp,sp,64
10007998:	8082                	ret
1000799a:	44dc                	lw	a5,12(s1)
1000799c:	855e                	mv	a0,s7
1000799e:	85ca                	mv	a1,s2
100079a0:	864e                	mv	a2,s3
100079a2:	50f2                	lw	ra,60(sp)
100079a4:	5462                	lw	s0,56(sp)
100079a6:	54d2                	lw	s1,52(sp)
100079a8:	5942                	lw	s2,48(sp)
100079aa:	59b2                	lw	s3,44(sp)
100079ac:	5a22                	lw	s4,40(sp)
100079ae:	5a92                	lw	s5,36(sp)
100079b0:	5b02                	lw	s6,32(sp)
100079b2:	4bf2                	lw	s7,28(sp)
100079b4:	4c62                	lw	s8,24(sp)
100079b6:	4cd2                	lw	s9,20(sp)
100079b8:	4d42                	lw	s10,16(sp)
100079ba:	4db2                	lw	s11,12(sp)
100079bc:	6121                	addi	sp,sp,64
100079be:	8782                	jr	a5
100079c0:	03000593          	li	a1,48
100079c4:	4904                	lw	s1,16(a0)
100079c6:	01854603          	lbu	a2,24(a0)
100079ca:	fcc42423          	sw	a2,-56(s0)
100079ce:	01c52b83          	lw	s7,28(a0)
100079d2:	02052d03          	lw	s10,32(a0)
100079d6:	4605                	li	a2,1
100079d8:	c90c                	sw	a1,16(a0)
100079da:	8daa                	mv	s11,a0
100079dc:	00c50c23          	sb	a2,24(a0)
100079e0:	855e                	mv	a0,s7
100079e2:	85ea                	mv	a1,s10
100079e4:	8656                	mv	a2,s5
100079e6:	86da                	mv	a3,s6
100079e8:	8752                	mv	a4,s4
100079ea:	00000097          	auipc	ra,0x0
100079ee:	0ca080e7          	jalr	202(ra) # 10007ab4 <core::fmt::Formatter::pad_integral::write_prefix>
100079f2:	f541                	bnez	a0,1000797a <core::fmt::Formatter::pad_integral+0xe6>
100079f4:	8a26                	mv	s4,s1
100079f6:	418c84b3          	sub	s1,s9,s8
100079fa:	0485                	addi	s1,s1,1
100079fc:	14fd                	addi	s1,s1,-1
100079fe:	c4d1                	beqz	s1,10007a8a <core::fmt::Formatter::pad_integral+0x1f6>
10007a00:	010d2603          	lw	a2,16(s10)
10007a04:	03000593          	li	a1,48
10007a08:	855e                	mv	a0,s7
10007a0a:	9602                	jalr	a2
10007a0c:	d965                	beqz	a0,100079fc <core::fmt::Formatter::pad_integral+0x168>
10007a0e:	b7b5                	j	1000797a <core::fmt::Formatter::pad_integral+0xe6>
10007a10:	001cd593          	srli	a1,s9,0x1
10007a14:	0c85                	addi	s9,s9,1
10007a16:	001cdc93          	srli	s9,s9,0x1
10007a1a:	01052b83          	lw	s7,16(a0)
10007a1e:	01c52c03          	lw	s8,28(a0)
10007a22:	02052d03          	lw	s10,32(a0)
10007a26:	00158493          	addi	s1,a1,1
10007a2a:	14fd                	addi	s1,s1,-1
10007a2c:	c881                	beqz	s1,10007a3c <core::fmt::Formatter::pad_integral+0x1a8>
10007a2e:	010d2603          	lw	a2,16(s10)
10007a32:	8562                	mv	a0,s8
10007a34:	85de                	mv	a1,s7
10007a36:	9602                	jalr	a2
10007a38:	d96d                	beqz	a0,10007a2a <core::fmt::Formatter::pad_integral+0x196>
10007a3a:	b781                	j	1000797a <core::fmt::Formatter::pad_integral+0xe6>
10007a3c:	8562                	mv	a0,s8
10007a3e:	85ea                	mv	a1,s10
10007a40:	8656                	mv	a2,s5
10007a42:	86da                	mv	a3,s6
10007a44:	8752                	mv	a4,s4
10007a46:	00000097          	auipc	ra,0x0
10007a4a:	06e080e7          	jalr	110(ra) # 10007ab4 <core::fmt::Formatter::pad_integral::write_prefix>
10007a4e:	85aa                	mv	a1,a0
10007a50:	4505                	li	a0,1
10007a52:	f58d                	bnez	a1,1000797c <core::fmt::Formatter::pad_integral+0xe8>
10007a54:	00cd2683          	lw	a3,12(s10)
10007a58:	8562                	mv	a0,s8
10007a5a:	85ca                	mv	a1,s2
10007a5c:	864e                	mv	a2,s3
10007a5e:	9682                	jalr	a3
10007a60:	85aa                	mv	a1,a0
10007a62:	4505                	li	a0,1
10007a64:	fd81                	bnez	a1,1000797c <core::fmt::Formatter::pad_integral+0xe8>
10007a66:	41900933          	neg	s2,s9
10007a6a:	59fd                	li	s3,-1
10007a6c:	54fd                	li	s1,-1
10007a6e:	00990533          	add	a0,s2,s1
10007a72:	03350e63          	beq	a0,s3,10007aae <core::fmt::Formatter::pad_integral+0x21a>
10007a76:	010d2603          	lw	a2,16(s10)
10007a7a:	8562                	mv	a0,s8
10007a7c:	85de                	mv	a1,s7
10007a7e:	9602                	jalr	a2
10007a80:	0485                	addi	s1,s1,1
10007a82:	d575                	beqz	a0,10007a6e <core::fmt::Formatter::pad_integral+0x1da>
10007a84:	0194b533          	sltu	a0,s1,s9
10007a88:	bdd5                	j	1000797c <core::fmt::Formatter::pad_integral+0xe8>
10007a8a:	00cd2683          	lw	a3,12(s10)
10007a8e:	855e                	mv	a0,s7
10007a90:	85ca                	mv	a1,s2
10007a92:	864e                	mv	a2,s3
10007a94:	9682                	jalr	a3
10007a96:	85aa                	mv	a1,a0
10007a98:	4505                	li	a0,1
10007a9a:	ee0591e3          	bnez	a1,1000797c <core::fmt::Formatter::pad_integral+0xe8>
10007a9e:	4501                	li	a0,0
10007aa0:	014da823          	sw	s4,16(s11)
10007aa4:	fc842583          	lw	a1,-56(s0)
10007aa8:	00bd8c23          	sb	a1,24(s11)
10007aac:	bdc1                	j	1000797c <core::fmt::Formatter::pad_integral+0xe8>
10007aae:	019cb533          	sltu	a0,s9,s9
10007ab2:	b5e9                	j	1000797c <core::fmt::Formatter::pad_integral+0xe8>

10007ab4 <core::fmt::Formatter::pad_integral::write_prefix>:
10007ab4:	1101                	addi	sp,sp,-32
10007ab6:	ce06                	sw	ra,28(sp)
10007ab8:	cc22                	sw	s0,24(sp)
10007aba:	ca26                	sw	s1,20(sp)
10007abc:	c84a                	sw	s2,16(sp)
10007abe:	c64e                	sw	s3,12(sp)
10007ac0:	c452                	sw	s4,8(sp)
10007ac2:	1000                	addi	s0,sp,32
10007ac4:	893a                	mv	s2,a4
10007ac6:	8a36                	mv	s4,a3
10007ac8:	89ae                	mv	s3,a1
10007aca:	001105b7          	lui	a1,0x110
10007ace:	00b60c63          	beq	a2,a1,10007ae6 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10007ad2:	0109a683          	lw	a3,16(s3)
10007ad6:	84aa                	mv	s1,a0
10007ad8:	85b2                	mv	a1,a2
10007ada:	9682                	jalr	a3
10007adc:	85aa                	mv	a1,a0
10007ade:	8526                	mv	a0,s1
10007ae0:	c199                	beqz	a1,10007ae6 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10007ae2:	4505                	li	a0,1
10007ae4:	a005                	j	10007b04 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
10007ae6:	000a0e63          	beqz	s4,10007b02 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
10007aea:	00c9a783          	lw	a5,12(s3)
10007aee:	85d2                	mv	a1,s4
10007af0:	864a                	mv	a2,s2
10007af2:	40f2                	lw	ra,28(sp)
10007af4:	4462                	lw	s0,24(sp)
10007af6:	44d2                	lw	s1,20(sp)
10007af8:	4942                	lw	s2,16(sp)
10007afa:	49b2                	lw	s3,12(sp)
10007afc:	4a22                	lw	s4,8(sp)
10007afe:	6105                	addi	sp,sp,32
10007b00:	8782                	jr	a5
10007b02:	4501                	li	a0,0
10007b04:	40f2                	lw	ra,28(sp)
10007b06:	4462                	lw	s0,24(sp)
10007b08:	44d2                	lw	s1,20(sp)
10007b0a:	4942                	lw	s2,16(sp)
10007b0c:	49b2                	lw	s3,12(sp)
10007b0e:	4a22                	lw	s4,8(sp)
10007b10:	6105                	addi	sp,sp,32
10007b12:	8082                	ret

10007b14 <core::fmt::Formatter::pad>:
10007b14:	7179                	addi	sp,sp,-48
10007b16:	d606                	sw	ra,44(sp)
10007b18:	d422                	sw	s0,40(sp)
10007b1a:	d226                	sw	s1,36(sp)
10007b1c:	d04a                	sw	s2,32(sp)
10007b1e:	ce4e                	sw	s3,28(sp)
10007b20:	cc52                	sw	s4,24(sp)
10007b22:	ca56                	sw	s5,20(sp)
10007b24:	c85a                	sw	s6,16(sp)
10007b26:	c65e                	sw	s7,12(sp)
10007b28:	1800                	addi	s0,sp,48
10007b2a:	8bb2                	mv	s7,a2
10007b2c:	00052983          	lw	s3,0(a0)
10007b30:	4510                	lw	a2,8(a0)
10007b32:	00c9e6b3          	or	a3,s3,a2
10007b36:	892e                	mv	s2,a1
10007b38:	cae1                	beqz	a3,10007c08 <core::fmt::Formatter::pad+0xf4>
10007b3a:	8a05                	andi	a2,a2,1
10007b3c:	ca39                	beqz	a2,10007b92 <core::fmt::Formatter::pad+0x7e>
10007b3e:	454c                	lw	a1,12(a0)
10007b40:	c9d9                	beqz	a1,10007bd6 <core::fmt::Formatter::pad+0xc2>
10007b42:	017906b3          	add	a3,s2,s7
10007b46:	0e000893          	li	a7,224
10007b4a:	0f000813          	li	a6,240
10007b4e:	862e                	mv	a2,a1
10007b50:	87ca                	mv	a5,s2
10007b52:	4b81                	li	s7,0
10007b54:	a811                	j	10007b68 <core::fmt::Formatter::pad+0x54>
10007b56:	00178713          	addi	a4,a5,1
10007b5a:	417787b3          	sub	a5,a5,s7
10007b5e:	167d                	addi	a2,a2,-1
10007b60:	40f70bb3          	sub	s7,a4,a5
10007b64:	87ba                	mv	a5,a4
10007b66:	ca35                	beqz	a2,10007bda <core::fmt::Formatter::pad+0xc6>
10007b68:	06d78963          	beq	a5,a3,10007bda <core::fmt::Formatter::pad+0xc6>
10007b6c:	00078703          	lb	a4,0(a5)
10007b70:	fe0753e3          	bgez	a4,10007b56 <core::fmt::Formatter::pad+0x42>
10007b74:	0ff77713          	zext.b	a4,a4
10007b78:	01176763          	bltu	a4,a7,10007b86 <core::fmt::Formatter::pad+0x72>
10007b7c:	01076863          	bltu	a4,a6,10007b8c <core::fmt::Formatter::pad+0x78>
10007b80:	00478713          	addi	a4,a5,4
10007b84:	bfd9                	j	10007b5a <core::fmt::Formatter::pad+0x46>
10007b86:	00278713          	addi	a4,a5,2
10007b8a:	bfc1                	j	10007b5a <core::fmt::Formatter::pad+0x46>
10007b8c:	00378713          	addi	a4,a5,3
10007b90:	b7e9                	j	10007b5a <core::fmt::Formatter::pad+0x46>
10007b92:	45c1                	li	a1,16
10007b94:	02bbf563          	bgeu	s7,a1,10007bbe <core::fmt::Formatter::pad+0xaa>
10007b98:	4581                	li	a1,0
10007b9a:	000b8f63          	beqz	s7,10007bb8 <core::fmt::Formatter::pad+0xa4>
10007b9e:	01790633          	add	a2,s2,s7
10007ba2:	86ca                	mv	a3,s2
10007ba4:	00068703          	lb	a4,0(a3)
10007ba8:	0685                	addi	a3,a3,1
10007baa:	fc072713          	slti	a4,a4,-64
10007bae:	00174713          	xori	a4,a4,1
10007bb2:	95ba                	add	a1,a1,a4
10007bb4:	fec698e3          	bne	a3,a2,10007ba4 <core::fmt::Formatter::pad+0x90>
10007bb8:	02099463          	bnez	s3,10007be0 <core::fmt::Formatter::pad+0xcc>
10007bbc:	a0b1                	j	10007c08 <core::fmt::Formatter::pad+0xf4>
10007bbe:	84aa                	mv	s1,a0
10007bc0:	854a                	mv	a0,s2
10007bc2:	85de                	mv	a1,s7
10007bc4:	00000097          	auipc	ra,0x0
10007bc8:	7a8080e7          	jalr	1960(ra) # 1000836c <core::str::count::do_count_chars>
10007bcc:	85aa                	mv	a1,a0
10007bce:	8526                	mv	a0,s1
10007bd0:	00099863          	bnez	s3,10007be0 <core::fmt::Formatter::pad+0xcc>
10007bd4:	a815                	j	10007c08 <core::fmt::Formatter::pad+0xf4>
10007bd6:	4b81                	li	s7,0
10007bd8:	4601                	li	a2,0
10007bda:	8d91                	sub	a1,a1,a2
10007bdc:	02098663          	beqz	s3,10007c08 <core::fmt::Formatter::pad+0xf4>
10007be0:	4154                	lw	a3,4(a0)
10007be2:	02d5f363          	bgeu	a1,a3,10007c08 <core::fmt::Formatter::pad+0xf4>
10007be6:	01854603          	lbu	a2,24(a0)
10007bea:	ffd60713          	addi	a4,a2,-3
10007bee:	00173713          	seqz	a4,a4
10007bf2:	177d                	addi	a4,a4,-1
10007bf4:	8e79                	and	a2,a2,a4
10007bf6:	40b68ab3          	sub	s5,a3,a1
10007bfa:	ce05                	beqz	a2,10007c32 <core::fmt::Formatter::pad+0x11e>
10007bfc:	4585                	li	a1,1
10007bfe:	02b61563          	bne	a2,a1,10007c28 <core::fmt::Formatter::pad+0x114>
10007c02:	8656                	mv	a2,s5
10007c04:	4a81                	li	s5,0
10007c06:	a035                	j	10007c32 <core::fmt::Formatter::pad+0x11e>
10007c08:	510c                	lw	a1,32(a0)
10007c0a:	4d48                	lw	a0,28(a0)
10007c0c:	45dc                	lw	a5,12(a1)
10007c0e:	85ca                	mv	a1,s2
10007c10:	865e                	mv	a2,s7
10007c12:	50b2                	lw	ra,44(sp)
10007c14:	5422                	lw	s0,40(sp)
10007c16:	5492                	lw	s1,36(sp)
10007c18:	5902                	lw	s2,32(sp)
10007c1a:	49f2                	lw	s3,28(sp)
10007c1c:	4a62                	lw	s4,24(sp)
10007c1e:	4ad2                	lw	s5,20(sp)
10007c20:	4b42                	lw	s6,16(sp)
10007c22:	4bb2                	lw	s7,12(sp)
10007c24:	6145                	addi	sp,sp,48
10007c26:	8782                	jr	a5
10007c28:	001ad613          	srli	a2,s5,0x1
10007c2c:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc8b4e>
10007c2e:	001ada93          	srli	s5,s5,0x1
10007c32:	01052983          	lw	s3,16(a0)
10007c36:	01c52a03          	lw	s4,28(a0)
10007c3a:	02052b03          	lw	s6,32(a0)
10007c3e:	00160493          	addi	s1,a2,1
10007c42:	14fd                	addi	s1,s1,-1
10007c44:	c881                	beqz	s1,10007c54 <core::fmt::Formatter::pad+0x140>
10007c46:	010b2603          	lw	a2,16(s6)
10007c4a:	8552                	mv	a0,s4
10007c4c:	85ce                	mv	a1,s3
10007c4e:	9602                	jalr	a2
10007c50:	d96d                	beqz	a0,10007c42 <core::fmt::Formatter::pad+0x12e>
10007c52:	a801                	j	10007c62 <core::fmt::Formatter::pad+0x14e>
10007c54:	00cb2683          	lw	a3,12(s6)
10007c58:	8552                	mv	a0,s4
10007c5a:	85ca                	mv	a1,s2
10007c5c:	865e                	mv	a2,s7
10007c5e:	9682                	jalr	a3
10007c60:	c119                	beqz	a0,10007c66 <core::fmt::Formatter::pad+0x152>
10007c62:	4505                	li	a0,1
10007c64:	a025                	j	10007c8c <core::fmt::Formatter::pad+0x178>
10007c66:	41500933          	neg	s2,s5
10007c6a:	5bfd                	li	s7,-1
10007c6c:	54fd                	li	s1,-1
10007c6e:	00990533          	add	a0,s2,s1
10007c72:	01750a63          	beq	a0,s7,10007c86 <core::fmt::Formatter::pad+0x172>
10007c76:	010b2603          	lw	a2,16(s6)
10007c7a:	8552                	mv	a0,s4
10007c7c:	85ce                	mv	a1,s3
10007c7e:	9602                	jalr	a2
10007c80:	0485                	addi	s1,s1,1
10007c82:	d575                	beqz	a0,10007c6e <core::fmt::Formatter::pad+0x15a>
10007c84:	a011                	j	10007c88 <core::fmt::Formatter::pad+0x174>
10007c86:	84d6                	mv	s1,s5
10007c88:	0154b533          	sltu	a0,s1,s5
10007c8c:	50b2                	lw	ra,44(sp)
10007c8e:	5422                	lw	s0,40(sp)
10007c90:	5492                	lw	s1,36(sp)
10007c92:	5902                	lw	s2,32(sp)
10007c94:	49f2                	lw	s3,28(sp)
10007c96:	4a62                	lw	s4,24(sp)
10007c98:	4ad2                	lw	s5,20(sp)
10007c9a:	4b42                	lw	s6,16(sp)
10007c9c:	4bb2                	lw	s7,12(sp)
10007c9e:	6145                	addi	sp,sp,48
10007ca0:	8082                	ret

10007ca2 <core::fmt::Formatter::write_str>:
10007ca2:	1141                	addi	sp,sp,-16
10007ca4:	c606                	sw	ra,12(sp)
10007ca6:	c422                	sw	s0,8(sp)
10007ca8:	0800                	addi	s0,sp,16
10007caa:	5114                	lw	a3,32(a0)
10007cac:	4d48                	lw	a0,28(a0)
10007cae:	46dc                	lw	a5,12(a3)
10007cb0:	40b2                	lw	ra,12(sp)
10007cb2:	4422                	lw	s0,8(sp)
10007cb4:	0141                	addi	sp,sp,16
10007cb6:	8782                	jr	a5

10007cb8 <core::fmt::Formatter::debug_struct_field2_finish>:
10007cb8:	7139                	addi	sp,sp,-64
10007cba:	de06                	sw	ra,60(sp)
10007cbc:	dc22                	sw	s0,56(sp)
10007cbe:	da26                	sw	s1,52(sp)
10007cc0:	d84a                	sw	s2,48(sp)
10007cc2:	d64e                	sw	s3,44(sp)
10007cc4:	d452                	sw	s4,40(sp)
10007cc6:	d256                	sw	s5,36(sp)
10007cc8:	d05a                	sw	s6,32(sp)
10007cca:	ce5e                	sw	s7,28(sp)
10007ccc:	cc62                	sw	s8,24(sp)
10007cce:	ca66                	sw	s9,20(sp)
10007cd0:	0080                	addi	s0,sp,64
10007cd2:	8946                	mv	s2,a7
10007cd4:	89c2                	mv	s3,a6
10007cd6:	8a3e                	mv	s4,a5
10007cd8:	8aba                	mv	s5,a4
10007cda:	8b36                	mv	s6,a3
10007cdc:	84aa                	mv	s1,a0
10007cde:	4d48                	lw	a0,28(a0)
10007ce0:	5094                	lw	a3,32(s1)
10007ce2:	00042b83          	lw	s7,0(s0)
10007ce6:	00442c03          	lw	s8,4(s0)
10007cea:	00842c83          	lw	s9,8(s0)
10007cee:	46d4                	lw	a3,12(a3)
10007cf0:	9682                	jalr	a3
10007cf2:	fc942623          	sw	s1,-52(s0)
10007cf6:	fca40823          	sb	a0,-48(s0)
10007cfa:	fc0408a3          	sb	zero,-47(s0)
10007cfe:	fcc40513          	addi	a0,s0,-52
10007d02:	85da                	mv	a1,s6
10007d04:	8656                	mv	a2,s5
10007d06:	86d2                	mv	a3,s4
10007d08:	874e                	mv	a4,s3
10007d0a:	00000097          	auipc	ra,0x0
10007d0e:	812080e7          	jalr	-2030(ra) # 1000751c <core::fmt::builders::DebugStruct::field>
10007d12:	fcc40513          	addi	a0,s0,-52
10007d16:	85ca                	mv	a1,s2
10007d18:	865e                	mv	a2,s7
10007d1a:	86e2                	mv	a3,s8
10007d1c:	8766                	mv	a4,s9
10007d1e:	fffff097          	auipc	ra,0xfffff
10007d22:	7fe080e7          	jalr	2046(ra) # 1000751c <core::fmt::builders::DebugStruct::field>
10007d26:	fd044583          	lbu	a1,-48(s0)
10007d2a:	fd144603          	lbu	a2,-47(s0)
10007d2e:	00b66533          	or	a0,a2,a1
10007d32:	ca1d                	beqz	a2,10007d68 <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
10007d34:	8985                	andi	a1,a1,1
10007d36:	e98d                	bnez	a1,10007d68 <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
10007d38:	fcc42503          	lw	a0,-52(s0)
10007d3c:	01454583          	lbu	a1,20(a0)
10007d40:	8991                	andi	a1,a1,4
10007d42:	e991                	bnez	a1,10007d56 <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
10007d44:	510c                	lw	a1,32(a0)
10007d46:	4d48                	lw	a0,28(a0)
10007d48:	45d4                	lw	a3,12(a1)
10007d4a:	1000b5b7          	lui	a1,0x1000b
10007d4e:	fb358593          	addi	a1,a1,-77 # 1000afb3 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10007d52:	4609                	li	a2,2
10007d54:	a809                	j	10007d66 <core::fmt::Formatter::debug_struct_field2_finish+0xae>
10007d56:	510c                	lw	a1,32(a0)
10007d58:	4d48                	lw	a0,28(a0)
10007d5a:	45d4                	lw	a3,12(a1)
10007d5c:	1000b5b7          	lui	a1,0x1000b
10007d60:	fb258593          	addi	a1,a1,-78 # 1000afb2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10007d64:	4605                	li	a2,1
10007d66:	9682                	jalr	a3
10007d68:	8905                	andi	a0,a0,1
10007d6a:	50f2                	lw	ra,60(sp)
10007d6c:	5462                	lw	s0,56(sp)
10007d6e:	54d2                	lw	s1,52(sp)
10007d70:	5942                	lw	s2,48(sp)
10007d72:	59b2                	lw	s3,44(sp)
10007d74:	5a22                	lw	s4,40(sp)
10007d76:	5a92                	lw	s5,36(sp)
10007d78:	5b02                	lw	s6,32(sp)
10007d7a:	4bf2                	lw	s7,28(sp)
10007d7c:	4c62                	lw	s8,24(sp)
10007d7e:	4cd2                	lw	s9,20(sp)
10007d80:	6121                	addi	sp,sp,64
10007d82:	8082                	ret

10007d84 <core::fmt::Formatter::debug_struct_field3_finish>:
10007d84:	715d                	addi	sp,sp,-80
10007d86:	c686                	sw	ra,76(sp)
10007d88:	c4a2                	sw	s0,72(sp)
10007d8a:	c2a6                	sw	s1,68(sp)
10007d8c:	c0ca                	sw	s2,64(sp)
10007d8e:	de4e                	sw	s3,60(sp)
10007d90:	dc52                	sw	s4,56(sp)
10007d92:	da56                	sw	s5,52(sp)
10007d94:	d85a                	sw	s6,48(sp)
10007d96:	d65e                	sw	s7,44(sp)
10007d98:	d462                	sw	s8,40(sp)
10007d9a:	d266                	sw	s9,36(sp)
10007d9c:	d06a                	sw	s10,32(sp)
10007d9e:	ce6e                	sw	s11,28(sp)
10007da0:	0880                	addi	s0,sp,80
10007da2:	fd142023          	sw	a7,-64(s0)
10007da6:	89c2                	mv	s3,a6
10007da8:	8a3e                	mv	s4,a5
10007daa:	8aba                	mv	s5,a4
10007dac:	8b36                	mv	s6,a3
10007dae:	84aa                	mv	s1,a0
10007db0:	4448                	lw	a0,12(s0)
10007db2:	faa42e23          	sw	a0,-68(s0)
10007db6:	01042c03          	lw	s8,16(s0)
10007dba:	01442c83          	lw	s9,20(s0)
10007dbe:	01842d03          	lw	s10,24(s0)
10007dc2:	4cc8                	lw	a0,28(s1)
10007dc4:	5094                	lw	a3,32(s1)
10007dc6:	00042d83          	lw	s11,0(s0)
10007dca:	00442903          	lw	s2,4(s0)
10007dce:	00842b83          	lw	s7,8(s0)
10007dd2:	46d4                	lw	a3,12(a3)
10007dd4:	9682                	jalr	a3
10007dd6:	fc942223          	sw	s1,-60(s0)
10007dda:	fca40423          	sb	a0,-56(s0)
10007dde:	fc0404a3          	sb	zero,-55(s0)
10007de2:	fc440513          	addi	a0,s0,-60
10007de6:	85da                	mv	a1,s6
10007de8:	8656                	mv	a2,s5
10007dea:	86d2                	mv	a3,s4
10007dec:	874e                	mv	a4,s3
10007dee:	fffff097          	auipc	ra,0xfffff
10007df2:	72e080e7          	jalr	1838(ra) # 1000751c <core::fmt::builders::DebugStruct::field>
10007df6:	fc440513          	addi	a0,s0,-60
10007dfa:	fc042583          	lw	a1,-64(s0)
10007dfe:	866e                	mv	a2,s11
10007e00:	86ca                	mv	a3,s2
10007e02:	875e                	mv	a4,s7
10007e04:	fffff097          	auipc	ra,0xfffff
10007e08:	718080e7          	jalr	1816(ra) # 1000751c <core::fmt::builders::DebugStruct::field>
10007e0c:	fc440513          	addi	a0,s0,-60
10007e10:	fbc42583          	lw	a1,-68(s0)
10007e14:	8662                	mv	a2,s8
10007e16:	86e6                	mv	a3,s9
10007e18:	876a                	mv	a4,s10
10007e1a:	fffff097          	auipc	ra,0xfffff
10007e1e:	702080e7          	jalr	1794(ra) # 1000751c <core::fmt::builders::DebugStruct::field>
10007e22:	fc844583          	lbu	a1,-56(s0)
10007e26:	fc944603          	lbu	a2,-55(s0)
10007e2a:	00b66533          	or	a0,a2,a1
10007e2e:	ca1d                	beqz	a2,10007e64 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10007e30:	8985                	andi	a1,a1,1
10007e32:	e98d                	bnez	a1,10007e64 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
10007e34:	fc442503          	lw	a0,-60(s0)
10007e38:	01454583          	lbu	a1,20(a0)
10007e3c:	8991                	andi	a1,a1,4
10007e3e:	e991                	bnez	a1,10007e52 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
10007e40:	510c                	lw	a1,32(a0)
10007e42:	4d48                	lw	a0,28(a0)
10007e44:	45d4                	lw	a3,12(a1)
10007e46:	1000b5b7          	lui	a1,0x1000b
10007e4a:	fb358593          	addi	a1,a1,-77 # 1000afb3 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10007e4e:	4609                	li	a2,2
10007e50:	a809                	j	10007e62 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
10007e52:	510c                	lw	a1,32(a0)
10007e54:	4d48                	lw	a0,28(a0)
10007e56:	45d4                	lw	a3,12(a1)
10007e58:	1000b5b7          	lui	a1,0x1000b
10007e5c:	fb258593          	addi	a1,a1,-78 # 1000afb2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10007e60:	4605                	li	a2,1
10007e62:	9682                	jalr	a3
10007e64:	8905                	andi	a0,a0,1
10007e66:	40b6                	lw	ra,76(sp)
10007e68:	4426                	lw	s0,72(sp)
10007e6a:	4496                	lw	s1,68(sp)
10007e6c:	4906                	lw	s2,64(sp)
10007e6e:	59f2                	lw	s3,60(sp)
10007e70:	5a62                	lw	s4,56(sp)
10007e72:	5ad2                	lw	s5,52(sp)
10007e74:	5b42                	lw	s6,48(sp)
10007e76:	5bb2                	lw	s7,44(sp)
10007e78:	5c22                	lw	s8,40(sp)
10007e7a:	5c92                	lw	s9,36(sp)
10007e7c:	5d02                	lw	s10,32(sp)
10007e7e:	4df2                	lw	s11,28(sp)
10007e80:	6161                	addi	sp,sp,80
10007e82:	8082                	ret

10007e84 <core::fmt::Formatter::debug_tuple_field1_finish>:
10007e84:	711d                	addi	sp,sp,-96
10007e86:	ce86                	sw	ra,92(sp)
10007e88:	cca2                	sw	s0,88(sp)
10007e8a:	caa6                	sw	s1,84(sp)
10007e8c:	c8ca                	sw	s2,80(sp)
10007e8e:	c6ce                	sw	s3,76(sp)
10007e90:	c4d2                	sw	s4,72(sp)
10007e92:	c2d6                	sw	s5,68(sp)
10007e94:	c0da                	sw	s6,64(sp)
10007e96:	de5e                	sw	s7,60(sp)
10007e98:	dc62                	sw	s8,56(sp)
10007e9a:	1080                	addi	s0,sp,96
10007e9c:	8aba                	mv	s5,a4
10007e9e:	8a36                	mv	s4,a3
10007ea0:	8932                	mv	s2,a2
10007ea2:	8b2a                	mv	s6,a0
10007ea4:	02052b83          	lw	s7,32(a0)
10007ea8:	01c52c03          	lw	s8,28(a0)
10007eac:	00cba483          	lw	s1,12(s7)
10007eb0:	8562                	mv	a0,s8
10007eb2:	9482                	jalr	s1
10007eb4:	4985                	li	s3,1
10007eb6:	cd11                	beqz	a0,10007ed2 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
10007eb8:	854e                	mv	a0,s3
10007eba:	40f6                	lw	ra,92(sp)
10007ebc:	4466                	lw	s0,88(sp)
10007ebe:	44d6                	lw	s1,84(sp)
10007ec0:	4946                	lw	s2,80(sp)
10007ec2:	49b6                	lw	s3,76(sp)
10007ec4:	4a26                	lw	s4,72(sp)
10007ec6:	4a96                	lw	s5,68(sp)
10007ec8:	4b06                	lw	s6,64(sp)
10007eca:	5bf2                	lw	s7,60(sp)
10007ecc:	5c62                	lw	s8,56(sp)
10007ece:	6125                	addi	sp,sp,96
10007ed0:	8082                	ret
10007ed2:	014b4503          	lbu	a0,20(s6)
10007ed6:	8911                	andi	a0,a0,4
10007ed8:	e10d                	bnez	a0,10007efa <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
10007eda:	1000b5b7          	lui	a1,0x1000b
10007ede:	fb558593          	addi	a1,a1,-75 # 1000afb5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
10007ee2:	4605                	li	a2,1
10007ee4:	4985                	li	s3,1
10007ee6:	8562                	mv	a0,s8
10007ee8:	9482                	jalr	s1
10007eea:	f579                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007eec:	00caa603          	lw	a2,12(s5)
10007ef0:	8552                	mv	a0,s4
10007ef2:	85da                	mv	a1,s6
10007ef4:	9602                	jalr	a2
10007ef6:	f169                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007ef8:	a869                	j	10007f92 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
10007efa:	1000b5b7          	lui	a1,0x1000b
10007efe:	fb658593          	addi	a1,a1,-74 # 1000afb6 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
10007f02:	4609                	li	a2,2
10007f04:	8562                	mv	a0,s8
10007f06:	9482                	jalr	s1
10007f08:	f945                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007f0a:	4985                	li	s3,1
10007f0c:	fb340813          	addi	a6,s0,-77
10007f10:	000b2583          	lw	a1,0(s6)
10007f14:	004b2603          	lw	a2,4(s6)
10007f18:	008b2683          	lw	a3,8(s6)
10007f1c:	00cb2703          	lw	a4,12(s6)
10007f20:	010b2783          	lw	a5,16(s6)
10007f24:	014b2483          	lw	s1,20(s6)
10007f28:	018b2503          	lw	a0,24(s6)
10007f2c:	fb842223          	sw	s8,-92(s0)
10007f30:	fb742423          	sw	s7,-88(s0)
10007f34:	fb042623          	sw	a6,-84(s0)
10007f38:	fa440813          	addi	a6,s0,-92
10007f3c:	fab42a23          	sw	a1,-76(s0)
10007f40:	fac42c23          	sw	a2,-72(s0)
10007f44:	fad42e23          	sw	a3,-68(s0)
10007f48:	fce42023          	sw	a4,-64(s0)
10007f4c:	1000b5b7          	lui	a1,0x1000b
10007f50:	f9058593          	addi	a1,a1,-112 # 1000af90 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007f54:	00caa603          	lw	a2,12(s5)
10007f58:	fb3409a3          	sb	s3,-77(s0)
10007f5c:	fcf42223          	sw	a5,-60(s0)
10007f60:	fc942423          	sw	s1,-56(s0)
10007f64:	fca42623          	sw	a0,-52(s0)
10007f68:	fd042823          	sw	a6,-48(s0)
10007f6c:	fcb42a23          	sw	a1,-44(s0)
10007f70:	fb440593          	addi	a1,s0,-76
10007f74:	8552                	mv	a0,s4
10007f76:	9602                	jalr	a2
10007f78:	f121                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007f7a:	fd442583          	lw	a1,-44(s0)
10007f7e:	fd042503          	lw	a0,-48(s0)
10007f82:	45d4                	lw	a3,12(a1)
10007f84:	1000b5b7          	lui	a1,0x1000b
10007f88:	fb058593          	addi	a1,a1,-80 # 1000afb0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10007f8c:	4609                	li	a2,2
10007f8e:	9682                	jalr	a3
10007f90:	f505                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007f92:	02091363          	bnez	s2,10007fb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10007f96:	014b4503          	lbu	a0,20(s6)
10007f9a:	8911                	andi	a0,a0,4
10007f9c:	ed11                	bnez	a0,10007fb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10007f9e:	020b2583          	lw	a1,32(s6)
10007fa2:	01cb2503          	lw	a0,28(s6)
10007fa6:	45d4                	lw	a3,12(a1)
10007fa8:	1000b5b7          	lui	a1,0x1000b
10007fac:	fb858593          	addi	a1,a1,-72 # 1000afb8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
10007fb0:	4605                	li	a2,1
10007fb2:	4985                	li	s3,1
10007fb4:	9682                	jalr	a3
10007fb6:	f109                	bnez	a0,10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007fb8:	020b2583          	lw	a1,32(s6)
10007fbc:	01cb2503          	lw	a0,28(s6)
10007fc0:	45d4                	lw	a3,12(a1)
10007fc2:	1000b5b7          	lui	a1,0x1000b
10007fc6:	ec858593          	addi	a1,a1,-312 # 1000aec8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
10007fca:	4605                	li	a2,1
10007fcc:	9682                	jalr	a3
10007fce:	89aa                	mv	s3,a0
10007fd0:	b5e5                	j	10007eb8 <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

10007fd2 <<str as core::fmt::Debug>::fmt>:
10007fd2:	711d                	addi	sp,sp,-96
10007fd4:	ce86                	sw	ra,92(sp)
10007fd6:	cca2                	sw	s0,88(sp)
10007fd8:	caa6                	sw	s1,84(sp)
10007fda:	c8ca                	sw	s2,80(sp)
10007fdc:	c6ce                	sw	s3,76(sp)
10007fde:	c4d2                	sw	s4,72(sp)
10007fe0:	c2d6                	sw	s5,68(sp)
10007fe2:	c0da                	sw	s6,64(sp)
10007fe4:	de5e                	sw	s7,60(sp)
10007fe6:	dc62                	sw	s8,56(sp)
10007fe8:	da66                	sw	s9,52(sp)
10007fea:	d86a                	sw	s10,48(sp)
10007fec:	d66e                	sw	s11,44(sp)
10007fee:	1080                	addi	s0,sp,96
10007ff0:	8aae                	mv	s5,a1
10007ff2:	5204                	lw	s1,32(a2)
10007ff4:	01c62a03          	lw	s4,28(a2)
10007ff8:	0104ac83          	lw	s9,16(s1)
10007ffc:	8c2a                	mv	s8,a0
10007ffe:	02200593          	li	a1,34
10008002:	8552                	mv	a0,s4
10008004:	9c82                	jalr	s9
10008006:	4905                	li	s2,1
10008008:	24051f63          	bnez	a0,10008266 <<str as core::fmt::Debug>::fmt+0x294>
1000800c:	200a8d63          	beqz	s5,10008226 <<str as core::fmt::Debug>::fmt+0x254>
10008010:	fa942823          	sw	s1,-80(s0)
10008014:	4b81                	li	s7,0
10008016:	4981                	li	s3,0
10008018:	41500533          	neg	a0,s5
1000801c:	faa42423          	sw	a0,-88(s0)
10008020:	fa100d93          	li	s11,-95
10008024:	6541                	lui	a0,0x10
10008026:	02200b13          	li	s6,34
1000802a:	0505                	addi	a0,a0,1 # 10001 <.Ldebug_info0+0x15c7>
1000802c:	faa42c23          	sw	a0,-72(s0)
10008030:	05c00913          	li	s2,92
10008034:	fb842a23          	sw	s8,-76(s0)
10008038:	86d6                	mv	a3,s5
1000803a:	a819                	j	10008050 <<str as core::fmt::Debug>::fmt+0x7e>
1000803c:	4505                	li	a0,1
1000803e:	954e                	add	a0,a0,s3
10008040:	fbc42583          	lw	a1,-68(s0)
10008044:	418586b3          	sub	a3,a1,s8
10008048:	01a509b3          	add	s3,a0,s10
1000804c:	22068d63          	beqz	a3,10008286 <<str as core::fmt::Debug>::fmt+0x2b4>
10008050:	4d01                	li	s10,0
10008052:	00dc07b3          	add	a5,s8,a3
10008056:	40d005b3          	neg	a1,a3
1000805a:	01ac0533          	add	a0,s8,s10
1000805e:	00054603          	lbu	a2,0(a0)
10008062:	f8160713          	addi	a4,a2,-127
10008066:	01b76b63          	bltu	a4,s11,1000807c <<str as core::fmt::Debug>::fmt+0xaa>
1000806a:	01660963          	beq	a2,s6,1000807c <<str as core::fmt::Debug>::fmt+0xaa>
1000806e:	01260763          	beq	a2,s2,1000807c <<str as core::fmt::Debug>::fmt+0xaa>
10008072:	0d05                	addi	s10,s10,1
10008074:	01a58533          	add	a0,a1,s10
10008078:	f16d                	bnez	a0,1000805a <<str as core::fmt::Debug>::fmt+0x88>
1000807a:	a249                	j	100081fc <<str as core::fmt::Debug>::fmt+0x22a>
1000807c:	faf42e23          	sw	a5,-68(s0)
10008080:	00050583          	lb	a1,0(a0)
10008084:	00150c13          	addi	s8,a0,1
10008088:	0ff5f493          	zext.b	s1,a1
1000808c:	0405df63          	bgez	a1,100080ea <<str as core::fmt::Debug>::fmt+0x118>
10008090:	000c4603          	lbu	a2,0(s8)
10008094:	01f4f593          	andi	a1,s1,31
10008098:	00250c13          	addi	s8,a0,2
1000809c:	03f67693          	andi	a3,a2,63
100080a0:	0e000613          	li	a2,224
100080a4:	02c4eb63          	bltu	s1,a2,100080da <<str as core::fmt::Debug>::fmt+0x108>
100080a8:	000c4703          	lbu	a4,0(s8)
100080ac:	00350613          	addi	a2,a0,3
100080b0:	069a                	slli	a3,a3,0x6
100080b2:	03f77713          	andi	a4,a4,63
100080b6:	8ed9                	or	a3,a3,a4
100080b8:	0f000713          	li	a4,240
100080bc:	02e4e363          	bltu	s1,a4,100080e2 <<str as core::fmt::Debug>::fmt+0x110>
100080c0:	00450c13          	addi	s8,a0,4
100080c4:	00064503          	lbu	a0,0(a2)
100080c8:	05f6                	slli	a1,a1,0x1d
100080ca:	81ad                	srli	a1,a1,0xb
100080cc:	069a                	slli	a3,a3,0x6
100080ce:	03f57513          	andi	a0,a0,63
100080d2:	8d4d                	or	a0,a0,a1
100080d4:	00a6e4b3          	or	s1,a3,a0
100080d8:	a809                	j	100080ea <<str as core::fmt::Debug>::fmt+0x118>
100080da:	059a                	slli	a1,a1,0x6
100080dc:	00d5e4b3          	or	s1,a1,a3
100080e0:	a029                	j	100080ea <<str as core::fmt::Debug>::fmt+0x118>
100080e2:	05b2                	slli	a1,a1,0xc
100080e4:	00b6e4b3          	or	s1,a3,a1
100080e8:	8c32                	mv	s8,a2
100080ea:	fc040513          	addi	a0,s0,-64
100080ee:	85a6                	mv	a1,s1
100080f0:	fb842603          	lw	a2,-72(s0)
100080f4:	fffff097          	auipc	ra,0xfffff
100080f8:	c7e080e7          	jalr	-898(ra) # 10006d72 <core::char::methods::<impl char>::escape_debug_ext>
100080fc:	fc044503          	lbu	a0,-64(s0)
10008100:	08000593          	li	a1,128
10008104:	0cb50e63          	beq	a0,a1,100081e0 <<str as core::fmt::Debug>::fmt+0x20e>
10008108:	fca44503          	lbu	a0,-54(s0)
1000810c:	fcb44583          	lbu	a1,-53(s0)
10008110:	8d89                	sub	a1,a1,a0
10008112:	0ff5f513          	zext.b	a0,a1
10008116:	4585                	li	a1,1
10008118:	0cb50463          	beq	a0,a1,100081e0 <<str as core::fmt::Debug>::fmt+0x20e>
1000811c:	fb942623          	sw	s9,-84(s0)
10008120:	01a986b3          	add	a3,s3,s10
10008124:	1976e463          	bltu	a3,s7,100082ac <<str as core::fmt::Debug>::fmt+0x2da>
10008128:	fb442583          	lw	a1,-76(s0)
1000812c:	95de                	add	a1,a1,s7
1000812e:	000b8d63          	beqz	s7,10008148 <<str as core::fmt::Debug>::fmt+0x176>
10008132:	015bf963          	bgeu	s7,s5,10008144 <<str as core::fmt::Debug>::fmt+0x172>
10008136:	00058503          	lb	a0,0(a1)
1000813a:	fbf00613          	li	a2,-65
1000813e:	00a64563          	blt	a2,a0,10008148 <<str as core::fmt::Debug>::fmt+0x176>
10008142:	a2ad                	j	100082ac <<str as core::fmt::Debug>::fmt+0x2da>
10008144:	175b9463          	bne	s7,s5,100082ac <<str as core::fmt::Debug>::fmt+0x2da>
10008148:	c29d                	beqz	a3,1000816e <<str as core::fmt::Debug>::fmt+0x19c>
1000814a:	0156fd63          	bgeu	a3,s5,10008164 <<str as core::fmt::Debug>::fmt+0x192>
1000814e:	fb442503          	lw	a0,-76(s0)
10008152:	954e                	add	a0,a0,s3
10008154:	956a                	add	a0,a0,s10
10008156:	00050503          	lb	a0,0(a0)
1000815a:	fbf00613          	li	a2,-65
1000815e:	00a64863          	blt	a2,a0,1000816e <<str as core::fmt::Debug>::fmt+0x19c>
10008162:	a2a9                	j	100082ac <<str as core::fmt::Debug>::fmt+0x2da>
10008164:	fa842503          	lw	a0,-88(s0)
10008168:	9536                	add	a0,a0,a3
1000816a:	14051163          	bnez	a0,100082ac <<str as core::fmt::Debug>::fmt+0x2da>
1000816e:	fb042503          	lw	a0,-80(s0)
10008172:	00c52c83          	lw	s9,12(a0)
10008176:	41798633          	sub	a2,s3,s7
1000817a:	966a                	add	a2,a2,s10
1000817c:	8552                	mv	a0,s4
1000817e:	9c82                	jalr	s9
10008180:	12051463          	bnez	a0,100082a8 <<str as core::fmt::Debug>::fmt+0x2d6>
10008184:	fc044503          	lbu	a0,-64(s0)
10008188:	08000593          	li	a1,128
1000818c:	00b51a63          	bne	a0,a1,100081a0 <<str as core::fmt::Debug>::fmt+0x1ce>
10008190:	fc442583          	lw	a1,-60(s0)
10008194:	8552                	mv	a0,s4
10008196:	fac42603          	lw	a2,-84(s0)
1000819a:	9602                	jalr	a2
1000819c:	cd09                	beqz	a0,100081b6 <<str as core::fmt::Debug>::fmt+0x1e4>
1000819e:	a229                	j	100082a8 <<str as core::fmt::Debug>::fmt+0x2d6>
100081a0:	fca44583          	lbu	a1,-54(s0)
100081a4:	fcb44603          	lbu	a2,-53(s0)
100081a8:	8e0d                	sub	a2,a2,a1
100081aa:	fc040513          	addi	a0,s0,-64
100081ae:	95aa                	add	a1,a1,a0
100081b0:	8552                	mv	a0,s4
100081b2:	9c82                	jalr	s9
100081b4:	e975                	bnez	a0,100082a8 <<str as core::fmt::Debug>::fmt+0x2d6>
100081b6:	08000513          	li	a0,128
100081ba:	00a4f463          	bgeu	s1,a0,100081c2 <<str as core::fmt::Debug>::fmt+0x1f0>
100081be:	4b85                	li	s7,1
100081c0:	a819                	j	100081d6 <<str as core::fmt::Debug>::fmt+0x204>
100081c2:	00b4d513          	srli	a0,s1,0xb
100081c6:	e119                	bnez	a0,100081cc <<str as core::fmt::Debug>::fmt+0x1fa>
100081c8:	4b89                	li	s7,2
100081ca:	a031                	j	100081d6 <<str as core::fmt::Debug>::fmt+0x204>
100081cc:	0104d513          	srli	a0,s1,0x10
100081d0:	00a03bb3          	snez	s7,a0
100081d4:	0b8d                	addi	s7,s7,3
100081d6:	01a98533          	add	a0,s3,s10
100081da:	9baa                	add	s7,s7,a0
100081dc:	fac42c83          	lw	s9,-84(s0)
100081e0:	08000513          	li	a0,128
100081e4:	e4a4ece3          	bltu	s1,a0,1000803c <<str as core::fmt::Debug>::fmt+0x6a>
100081e8:	00b4d513          	srli	a0,s1,0xb
100081ec:	e119                	bnez	a0,100081f2 <<str as core::fmt::Debug>::fmt+0x220>
100081ee:	4509                	li	a0,2
100081f0:	b5b9                	j	1000803e <<str as core::fmt::Debug>::fmt+0x6c>
100081f2:	80c1                	srli	s1,s1,0x10
100081f4:	00903533          	snez	a0,s1
100081f8:	050d                	addi	a0,a0,3
100081fa:	b591                	j	1000803e <<str as core::fmt::Debug>::fmt+0x6c>
100081fc:	96ce                	add	a3,a3,s3
100081fe:	fb442c03          	lw	s8,-76(s0)
10008202:	0976e863          	bltu	a3,s7,10008292 <<str as core::fmt::Debug>::fmt+0x2c0>
10008206:	4905                	li	s2,1
10008208:	fb042483          	lw	s1,-80(s0)
1000820c:	020b8263          	beqz	s7,10008230 <<str as core::fmt::Debug>::fmt+0x25e>
10008210:	015bfe63          	bgeu	s7,s5,1000822c <<str as core::fmt::Debug>::fmt+0x25a>
10008214:	017c0533          	add	a0,s8,s7
10008218:	00050503          	lb	a0,0(a0)
1000821c:	fbf00593          	li	a1,-65
10008220:	00a5c863          	blt	a1,a0,10008230 <<str as core::fmt::Debug>::fmt+0x25e>
10008224:	a0bd                	j	10008292 <<str as core::fmt::Debug>::fmt+0x2c0>
10008226:	4681                	li	a3,0
10008228:	4b81                	li	s7,0
1000822a:	a00d                	j	1000824c <<str as core::fmt::Debug>::fmt+0x27a>
1000822c:	075b9363          	bne	s7,s5,10008292 <<str as core::fmt::Debug>::fmt+0x2c0>
10008230:	ce91                	beqz	a3,1000824c <<str as core::fmt::Debug>::fmt+0x27a>
10008232:	0156fb63          	bgeu	a3,s5,10008248 <<str as core::fmt::Debug>::fmt+0x276>
10008236:	00dc0533          	add	a0,s8,a3
1000823a:	00050503          	lb	a0,0(a0)
1000823e:	fbf00593          	li	a1,-65
10008242:	00a5c563          	blt	a1,a0,1000824c <<str as core::fmt::Debug>::fmt+0x27a>
10008246:	a0b1                	j	10008292 <<str as core::fmt::Debug>::fmt+0x2c0>
10008248:	05569563          	bne	a3,s5,10008292 <<str as core::fmt::Debug>::fmt+0x2c0>
1000824c:	44d8                	lw	a4,12(s1)
1000824e:	41768633          	sub	a2,a3,s7
10008252:	017c05b3          	add	a1,s8,s7
10008256:	8552                	mv	a0,s4
10008258:	9702                	jalr	a4
1000825a:	e511                	bnez	a0,10008266 <<str as core::fmt::Debug>::fmt+0x294>
1000825c:	02200593          	li	a1,34
10008260:	8552                	mv	a0,s4
10008262:	9c82                	jalr	s9
10008264:	892a                	mv	s2,a0
10008266:	854a                	mv	a0,s2
10008268:	40f6                	lw	ra,92(sp)
1000826a:	4466                	lw	s0,88(sp)
1000826c:	44d6                	lw	s1,84(sp)
1000826e:	4946                	lw	s2,80(sp)
10008270:	49b6                	lw	s3,76(sp)
10008272:	4a26                	lw	s4,72(sp)
10008274:	4a96                	lw	s5,68(sp)
10008276:	4b06                	lw	s6,64(sp)
10008278:	5bf2                	lw	s7,60(sp)
1000827a:	5c62                	lw	s8,56(sp)
1000827c:	5cd2                	lw	s9,52(sp)
1000827e:	5d42                	lw	s10,48(sp)
10008280:	5db2                	lw	s11,44(sp)
10008282:	6125                	addi	sp,sp,96
10008284:	8082                	ret
10008286:	01a506b3          	add	a3,a0,s10
1000828a:	fb442c03          	lw	s8,-76(s0)
1000828e:	f776fce3          	bgeu	a3,s7,10008206 <<str as core::fmt::Debug>::fmt+0x234>
10008292:	1000b737          	lui	a4,0x1000b
10008296:	0b070713          	addi	a4,a4,176 # 1000b0b0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
1000829a:	8562                	mv	a0,s8
1000829c:	85d6                	mv	a1,s5
1000829e:	865e                	mv	a2,s7
100082a0:	00000097          	auipc	ra,0x0
100082a4:	260080e7          	jalr	608(ra) # 10008500 <core::str::slice_error_fail>
100082a8:	4905                	li	s2,1
100082aa:	bf75                	j	10008266 <<str as core::fmt::Debug>::fmt+0x294>
100082ac:	1000b737          	lui	a4,0x1000b
100082b0:	0a070713          	addi	a4,a4,160 # 1000b0a0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
100082b4:	fb442503          	lw	a0,-76(s0)
100082b8:	85d6                	mv	a1,s5
100082ba:	865e                	mv	a2,s7
100082bc:	00000097          	auipc	ra,0x0
100082c0:	244080e7          	jalr	580(ra) # 10008500 <core::str::slice_error_fail>

100082c4 <<char as core::fmt::Debug>::fmt>:
100082c4:	7179                	addi	sp,sp,-48
100082c6:	d606                	sw	ra,44(sp)
100082c8:	d422                	sw	s0,40(sp)
100082ca:	d226                	sw	s1,36(sp)
100082cc:	d04a                	sw	s2,32(sp)
100082ce:	ce4e                	sw	s3,28(sp)
100082d0:	cc52                	sw	s4,24(sp)
100082d2:	1800                	addi	s0,sp,48
100082d4:	0205aa03          	lw	s4,32(a1)
100082d8:	01c5a903          	lw	s2,28(a1)
100082dc:	010a2983          	lw	s3,16(s4)
100082e0:	84aa                	mv	s1,a0
100082e2:	02700593          	li	a1,39
100082e6:	854a                	mv	a0,s2
100082e8:	9982                	jalr	s3
100082ea:	c119                	beqz	a0,100082f0 <<char as core::fmt::Debug>::fmt+0x2c>
100082ec:	4505                	li	a0,1
100082ee:	a0b9                	j	1000833c <<char as core::fmt::Debug>::fmt+0x78>
100082f0:	408c                	lw	a1,0(s1)
100082f2:	fdc40513          	addi	a0,s0,-36
100082f6:	10100613          	li	a2,257
100082fa:	fdc40493          	addi	s1,s0,-36
100082fe:	fffff097          	auipc	ra,0xfffff
10008302:	a74080e7          	jalr	-1420(ra) # 10006d72 <core::char::methods::<impl char>::escape_debug_ext>
10008306:	fdc44503          	lbu	a0,-36(s0)
1000830a:	08000593          	li	a1,128
1000830e:	00b51863          	bne	a0,a1,1000831e <<char as core::fmt::Debug>::fmt+0x5a>
10008312:	fe042583          	lw	a1,-32(s0)
10008316:	854a                	mv	a0,s2
10008318:	9982                	jalr	s3
1000831a:	f969                	bnez	a0,100082ec <<char as core::fmt::Debug>::fmt+0x28>
1000831c:	a821                	j	10008334 <<char as core::fmt::Debug>::fmt+0x70>
1000831e:	fe644583          	lbu	a1,-26(s0)
10008322:	fe744603          	lbu	a2,-25(s0)
10008326:	00ca2683          	lw	a3,12(s4)
1000832a:	8e0d                	sub	a2,a2,a1
1000832c:	95a6                	add	a1,a1,s1
1000832e:	854a                	mv	a0,s2
10008330:	9682                	jalr	a3
10008332:	fd4d                	bnez	a0,100082ec <<char as core::fmt::Debug>::fmt+0x28>
10008334:	02700593          	li	a1,39
10008338:	854a                	mv	a0,s2
1000833a:	9982                	jalr	s3
1000833c:	50b2                	lw	ra,44(sp)
1000833e:	5422                	lw	s0,40(sp)
10008340:	5492                	lw	s1,36(sp)
10008342:	5902                	lw	s2,32(sp)
10008344:	49f2                	lw	s3,28(sp)
10008346:	4a62                	lw	s4,24(sp)
10008348:	6145                	addi	sp,sp,48
1000834a:	8082                	ret

1000834c <core::slice::index::slice_end_index_len_fail>:
1000834c:	1141                	addi	sp,sp,-16
1000834e:	c606                	sw	ra,12(sp)
10008350:	c422                	sw	s0,8(sp)
10008352:	0800                	addi	s0,sp,16
10008354:	00001097          	auipc	ra,0x1
10008358:	bc2080e7          	jalr	-1086(ra) # 10008f16 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

1000835c <core::slice::index::slice_index_order_fail>:
1000835c:	1141                	addi	sp,sp,-16
1000835e:	c606                	sw	ra,12(sp)
10008360:	c422                	sw	s0,8(sp)
10008362:	0800                	addi	s0,sp,16
10008364:	00001097          	auipc	ra,0x1
10008368:	c12080e7          	jalr	-1006(ra) # 10008f76 <core::slice::index::slice_index_order_fail::do_panic::runtime>

1000836c <core::str::count::do_count_chars>:
1000836c:	1141                	addi	sp,sp,-16
1000836e:	c606                	sw	ra,12(sp)
10008370:	c422                	sw	s0,8(sp)
10008372:	c226                	sw	s1,4(sp)
10008374:	0800                	addi	s0,sp,16
10008376:	862a                	mv	a2,a0
10008378:	050d                	addi	a0,a0,3
1000837a:	9971                	andi	a0,a0,-4
1000837c:	40c507b3          	sub	a5,a0,a2
10008380:	02f5f463          	bgeu	a1,a5,100083a8 <core::str::count::do_count_chars+0x3c>
10008384:	4501                	li	a0,0
10008386:	cd81                	beqz	a1,1000839e <core::str::count::do_count_chars+0x32>
10008388:	95b2                	add	a1,a1,a2
1000838a:	00060683          	lb	a3,0(a2)
1000838e:	0605                	addi	a2,a2,1
10008390:	fc06a693          	slti	a3,a3,-64
10008394:	0016c693          	xori	a3,a3,1
10008398:	9536                	add	a0,a0,a3
1000839a:	feb618e3          	bne	a2,a1,1000838a <core::str::count::do_count_chars+0x1e>
1000839e:	40b2                	lw	ra,12(sp)
100083a0:	4422                	lw	s0,8(sp)
100083a2:	4492                	lw	s1,4(sp)
100083a4:	0141                	addi	sp,sp,16
100083a6:	8082                	ret
100083a8:	40f586b3          	sub	a3,a1,a5
100083ac:	0026d293          	srli	t0,a3,0x2
100083b0:	fc028ae3          	beqz	t0,10008384 <core::str::count::do_count_chars+0x18>
100083b4:	97b2                	add	a5,a5,a2
100083b6:	0036f593          	andi	a1,a3,3
100083ba:	00c51463          	bne	a0,a2,100083c2 <core::str::count::do_count_chars+0x56>
100083be:	4501                	li	a0,0
100083c0:	a821                	j	100083d8 <core::str::count::do_count_chars+0x6c>
100083c2:	4501                	li	a0,0
100083c4:	00060703          	lb	a4,0(a2)
100083c8:	0605                	addi	a2,a2,1
100083ca:	fc072713          	slti	a4,a4,-64
100083ce:	00174713          	xori	a4,a4,1
100083d2:	953a                	add	a0,a0,a4
100083d4:	fef618e3          	bne	a2,a5,100083c4 <core::str::count::do_count_chars+0x58>
100083d8:	4601                	li	a2,0
100083da:	cd89                	beqz	a1,100083f4 <core::str::count::do_count_chars+0x88>
100083dc:	9af1                	andi	a3,a3,-4
100083de:	96be                	add	a3,a3,a5
100083e0:	00068703          	lb	a4,0(a3)
100083e4:	15fd                	addi	a1,a1,-1
100083e6:	fc072713          	slti	a4,a4,-64
100083ea:	00174713          	xori	a4,a4,1
100083ee:	963a                	add	a2,a2,a4
100083f0:	0685                	addi	a3,a3,1
100083f2:	f5fd                	bnez	a1,100083e0 <core::str::count::do_count_chars+0x74>
100083f4:	010105b7          	lui	a1,0x1010
100083f8:	00ff06b7          	lui	a3,0xff0
100083fc:	9532                	add	a0,a0,a2
100083fe:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
10008402:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa8c4c>
10008406:	4811                	li	a6,4
10008408:	a025                	j	10008430 <core::str::count::do_count_chars+0xc4>
1000840a:	005387b3          	add	a5,t2,t0
1000840e:	406e02b3          	sub	t0,t3,t1
10008412:	00337593          	andi	a1,t1,3
10008416:	011ff633          	and	a2,t6,a7
1000841a:	008fd693          	srli	a3,t6,0x8
1000841e:	0116f6b3          	and	a3,a3,a7
10008422:	9636                	add	a2,a2,a3
10008424:	01061693          	slli	a3,a2,0x10
10008428:	9636                	add	a2,a2,a3
1000842a:	8241                	srli	a2,a2,0x10
1000842c:	9532                	add	a0,a0,a2
1000842e:	edb5                	bnez	a1,100084aa <core::str::count::do_count_chars+0x13e>
10008430:	f60287e3          	beqz	t0,1000839e <core::str::count::do_count_chars+0x32>
10008434:	8e16                	mv	t3,t0
10008436:	83be                	mv	t2,a5
10008438:	0c000593          	li	a1,192
1000843c:	8316                	mv	t1,t0
1000843e:	00b2e463          	bltu	t0,a1,10008446 <core::str::count::do_count_chars+0xda>
10008442:	0c000313          	li	t1,192
10008446:	00231293          	slli	t0,t1,0x2
1000844a:	4f81                	li	t6,0
1000844c:	fb0e6fe3          	bltu	t3,a6,1000840a <core::str::count::do_count_chars+0x9e>
10008450:	3f02f593          	andi	a1,t0,1008
10008454:	00b38eb3          	add	t4,t2,a1
10008458:	879e                	mv	a5,t2
1000845a:	4394                	lw	a3,0(a5)
1000845c:	43cc                	lw	a1,4(a5)
1000845e:	4790                	lw	a2,8(a5)
10008460:	47d8                	lw	a4,12(a5)
10008462:	fff6c493          	not	s1,a3
10008466:	8299                	srli	a3,a3,0x6
10008468:	809d                	srli	s1,s1,0x7
1000846a:	8ec5                	or	a3,a3,s1
1000846c:	fff5c493          	not	s1,a1
10008470:	8199                	srli	a1,a1,0x6
10008472:	809d                	srli	s1,s1,0x7
10008474:	8dc5                	or	a1,a1,s1
10008476:	fff64493          	not	s1,a2
1000847a:	8219                	srli	a2,a2,0x6
1000847c:	809d                	srli	s1,s1,0x7
1000847e:	8e45                	or	a2,a2,s1
10008480:	fff74493          	not	s1,a4
10008484:	8319                	srli	a4,a4,0x6
10008486:	809d                	srli	s1,s1,0x7
10008488:	8f45                	or	a4,a4,s1
1000848a:	01e6f6b3          	and	a3,a3,t5
1000848e:	96fe                	add	a3,a3,t6
10008490:	01e5f5b3          	and	a1,a1,t5
10008494:	01e67633          	and	a2,a2,t5
10008498:	01e77fb3          	and	t6,a4,t5
1000849c:	95b2                	add	a1,a1,a2
1000849e:	95b6                	add	a1,a1,a3
100084a0:	07c1                	addi	a5,a5,16
100084a2:	9fae                	add	t6,t6,a1
100084a4:	fbd79be3          	bne	a5,t4,1000845a <core::str::count::do_count_chars+0xee>
100084a8:	b78d                	j	1000840a <core::str::count::do_count_chars+0x9e>
100084aa:	4581                	li	a1,0
100084ac:	0fc37613          	andi	a2,t1,252
100084b0:	060a                	slli	a2,a2,0x2
100084b2:	93b2                	add	t2,t2,a2
100084b4:	0c0e3613          	sltiu	a2,t3,192
100084b8:	40c00633          	neg	a2,a2
100084bc:	00ce7633          	and	a2,t3,a2
100084c0:	8a0d                	andi	a2,a2,3
100084c2:	00261693          	slli	a3,a2,0x2
100084c6:	0003a603          	lw	a2,0(t2)
100084ca:	0391                	addi	t2,t2,4
100084cc:	fff64713          	not	a4,a2
100084d0:	8219                	srli	a2,a2,0x6
100084d2:	831d                	srli	a4,a4,0x7
100084d4:	8e59                	or	a2,a2,a4
100084d6:	01e67633          	and	a2,a2,t5
100084da:	16f1                	addi	a3,a3,-4
100084dc:	95b2                	add	a1,a1,a2
100084de:	f6e5                	bnez	a3,100084c6 <core::str::count::do_count_chars+0x15a>
100084e0:	0115f633          	and	a2,a1,a7
100084e4:	81a1                	srli	a1,a1,0x8
100084e6:	0115f5b3          	and	a1,a1,a7
100084ea:	95b2                	add	a1,a1,a2
100084ec:	01059613          	slli	a2,a1,0x10
100084f0:	95b2                	add	a1,a1,a2
100084f2:	81c1                	srli	a1,a1,0x10
100084f4:	952e                	add	a0,a0,a1
100084f6:	40b2                	lw	ra,12(sp)
100084f8:	4422                	lw	s0,8(sp)
100084fa:	4492                	lw	s1,4(sp)
100084fc:	0141                	addi	sp,sp,16
100084fe:	8082                	ret

10008500 <core::str::slice_error_fail>:
10008500:	1141                	addi	sp,sp,-16
10008502:	c606                	sw	ra,12(sp)
10008504:	c422                	sw	s0,8(sp)
10008506:	0800                	addi	s0,sp,16
10008508:	00000097          	auipc	ra,0x0
1000850c:	008080e7          	jalr	8(ra) # 10008510 <core::str::slice_error_fail_rt>

10008510 <core::str::slice_error_fail_rt>:
10008510:	7159                	addi	sp,sp,-112
10008512:	d686                	sw	ra,108(sp)
10008514:	d4a2                	sw	s0,104(sp)
10008516:	1880                	addi	s0,sp,112
10008518:	f8c42823          	sw	a2,-112(s0)
1000851c:	10100793          	li	a5,257
10008520:	f8d42a23          	sw	a3,-108(s0)
10008524:	02f5e163          	bltu	a1,a5,10008546 <core::str::slice_error_fail_rt+0x36>
10008528:	10050783          	lb	a5,256(a0)
1000852c:	fbf00813          	li	a6,-65
10008530:	02f85763          	bge	a6,a5,1000855e <core::str::slice_error_fail_rt+0x4e>
10008534:	10000293          	li	t0,256
10008538:	005507b3          	add	a5,a0,t0
1000853c:	00078783          	lb	a5,0(a5)
10008540:	02f85b63          	bge	a6,a5,10008576 <core::str::slice_error_fail_rt+0x66>
10008544:	a8a9                	j	1000859e <core::str::slice_error_fail_rt+0x8e>
10008546:	4885                	li	a7,1
10008548:	f8a42c23          	sw	a0,-104(s0)
1000854c:	f8b42e23          	sw	a1,-100(s0)
10008550:	fb142023          	sw	a7,-96(s0)
10008554:	fa042223          	sw	zero,-92(s0)
10008558:	06c5f263          	bgeu	a1,a2,100085bc <core::str::slice_error_fail_rt+0xac>
1000855c:	a8e1                	j	10008634 <core::str::slice_error_fail_rt+0x124>
1000855e:	0ff50783          	lb	a5,255(a0)
10008562:	02f85063          	bge	a6,a5,10008582 <core::str::slice_error_fail_rt+0x72>
10008566:	0ff00293          	li	t0,255
1000856a:	005507b3          	add	a5,a0,t0
1000856e:	00078783          	lb	a5,0(a5)
10008572:	02f84663          	blt	a6,a5,1000859e <core::str::slice_error_fail_rt+0x8e>
10008576:	4601                	li	a2,0
10008578:	8696                	mv	a3,t0
1000857a:	00000097          	auipc	ra,0x0
1000857e:	f86080e7          	jalr	-122(ra) # 10008500 <core::str::slice_error_fail>
10008582:	0fe50783          	lb	a5,254(a0)
10008586:	fc07a793          	slti	a5,a5,-64
1000858a:	0017c793          	xori	a5,a5,1
1000858e:	0fd78293          	addi	t0,a5,253
10008592:	005507b3          	add	a5,a0,t0
10008596:	00078783          	lb	a5,0(a5)
1000859a:	fcf85ee3          	bge	a6,a5,10008576 <core::str::slice_error_fail_rt+0x66>
1000859e:	4815                	li	a6,5
100085a0:	1000b8b7          	lui	a7,0x1000b
100085a4:	0db88893          	addi	a7,a7,219 # 1000b0db <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
100085a8:	f8a42c23          	sw	a0,-104(s0)
100085ac:	f8542e23          	sw	t0,-100(s0)
100085b0:	fb142023          	sw	a7,-96(s0)
100085b4:	fb042223          	sw	a6,-92(s0)
100085b8:	06c5ee63          	bltu	a1,a2,10008634 <core::str::slice_error_fail_rt+0x124>
100085bc:	06d5ec63          	bltu	a1,a3,10008634 <core::str::slice_error_fail_rt+0x124>
100085c0:	0ec6f163          	bgeu	a3,a2,100086a2 <core::str::slice_error_fail_rt+0x192>
100085c4:	f9040513          	addi	a0,s0,-112
100085c8:	100095b7          	lui	a1,0x10009
100085cc:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100085d0:	f9440613          	addi	a2,s0,-108
100085d4:	f9840813          	addi	a6,s0,-104
100085d8:	100097b7          	lui	a5,0x10009
100085dc:	ef878793          	addi	a5,a5,-264 # 10008ef8 <<&T as core::fmt::Display>::fmt>
100085e0:	fa040693          	addi	a3,s0,-96
100085e4:	1000b8b7          	lui	a7,0x1000b
100085e8:	0f088893          	addi	a7,a7,240 # 1000b0f0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
100085ec:	fca42823          	sw	a0,-48(s0)
100085f0:	fcb42a23          	sw	a1,-44(s0)
100085f4:	fcc42c23          	sw	a2,-40(s0)
100085f8:	fcb42e23          	sw	a1,-36(s0)
100085fc:	4511                	li	a0,4
100085fe:	fc042423          	sw	zero,-56(s0)
10008602:	ff042023          	sw	a6,-32(s0)
10008606:	fef42223          	sw	a5,-28(s0)
1000860a:	fed42423          	sw	a3,-24(s0)
1000860e:	fef42623          	sw	a5,-20(s0)
10008612:	fd040593          	addi	a1,s0,-48
10008616:	fb142c23          	sw	a7,-72(s0)
1000861a:	faa42e23          	sw	a0,-68(s0)
1000861e:	fcb42023          	sw	a1,-64(s0)
10008622:	fca42223          	sw	a0,-60(s0)
10008626:	fb840513          	addi	a0,s0,-72
1000862a:	85ba                	mv	a1,a4
1000862c:	fffff097          	auipc	ra,0xfffff
10008630:	ab0080e7          	jalr	-1360(ra) # 100070dc <core::panicking::panic_fmt>
10008634:	00c5e363          	bltu	a1,a2,1000863a <core::str::slice_error_fail_rt+0x12a>
10008638:	8636                	mv	a2,a3
1000863a:	fac42823          	sw	a2,-80(s0)
1000863e:	fb040813          	addi	a6,s0,-80
10008642:	100098b7          	lui	a7,0x10009
10008646:	b9a88893          	addi	a7,a7,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000864a:	f9840613          	addi	a2,s0,-104
1000864e:	100096b7          	lui	a3,0x10009
10008652:	ef868693          	addi	a3,a3,-264 # 10008ef8 <<&T as core::fmt::Display>::fmt>
10008656:	fa040793          	addi	a5,s0,-96
1000865a:	1000b537          	lui	a0,0x1000b
1000865e:	18850513          	addi	a0,a0,392 # 1000b188 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
10008662:	458d                	li	a1,3
10008664:	fc042423          	sw	zero,-56(s0)
10008668:	fd042823          	sw	a6,-48(s0)
1000866c:	fd142a23          	sw	a7,-44(s0)
10008670:	fcc42c23          	sw	a2,-40(s0)
10008674:	fcd42e23          	sw	a3,-36(s0)
10008678:	fef42023          	sw	a5,-32(s0)
1000867c:	fed42223          	sw	a3,-28(s0)
10008680:	fd040613          	addi	a2,s0,-48
10008684:	faa42c23          	sw	a0,-72(s0)
10008688:	fab42e23          	sw	a1,-68(s0)
1000868c:	fcc42023          	sw	a2,-64(s0)
10008690:	fcb42223          	sw	a1,-60(s0)
10008694:	fb840513          	addi	a0,s0,-72
10008698:	85ba                	mv	a1,a4
1000869a:	fffff097          	auipc	ra,0xfffff
1000869e:	a42080e7          	jalr	-1470(ra) # 100070dc <core::panicking::panic_fmt>
100086a2:	ce19                	beqz	a2,100086c0 <core::str::slice_error_fail_rt+0x1b0>
100086a4:	00b67e63          	bgeu	a2,a1,100086c0 <core::str::slice_error_fail_rt+0x1b0>
100086a8:	962a                	add	a2,a2,a0
100086aa:	00060683          	lb	a3,0(a2)
100086ae:	fbf00793          	li	a5,-65
100086b2:	f9440613          	addi	a2,s0,-108
100086b6:	00d7c463          	blt	a5,a3,100086be <core::str::slice_error_fail_rt+0x1ae>
100086ba:	f9040613          	addi	a2,s0,-112
100086be:	4214                	lw	a3,0(a2)
100086c0:	fad42423          	sw	a3,-88(s0)
100086c4:	862e                	mv	a2,a1
100086c6:	02b6fa63          	bgeu	a3,a1,100086fa <core::str::slice_error_fail_rt+0x1ea>
100086ca:	ffd68613          	addi	a2,a3,-3
100086ce:	00c6b7b3          	sltu	a5,a3,a2
100086d2:	17fd                	addi	a5,a5,-1
100086d4:	00c7f833          	and	a6,a5,a2
100086d8:	00168793          	addi	a5,a3,1
100086dc:	1507ea63          	bltu	a5,a6,10008830 <core::str::slice_error_fail_rt+0x320>
100086e0:	41078633          	sub	a2,a5,a6
100086e4:	96aa                	add	a3,a3,a0
100086e6:	fc000893          	li	a7,-64
100086ea:	c619                	beqz	a2,100086f8 <core::str::slice_error_fail_rt+0x1e8>
100086ec:	00068783          	lb	a5,0(a3)
100086f0:	167d                	addi	a2,a2,-1
100086f2:	16fd                	addi	a3,a3,-1
100086f4:	ff17cbe3          	blt	a5,a7,100086ea <core::str::slice_error_fail_rt+0x1da>
100086f8:	9642                	add	a2,a2,a6
100086fa:	00c506b3          	add	a3,a0,a2
100086fe:	ea01                	bnez	a2,1000870e <core::str::slice_error_fail_rt+0x1fe>
10008700:	02b61063          	bne	a2,a1,10008720 <core::str::slice_error_fail_rt+0x210>
10008704:	853a                	mv	a0,a4
10008706:	fffff097          	auipc	ra,0xfffff
1000870a:	9b8080e7          	jalr	-1608(ra) # 100070be <core::option::unwrap_failed>
1000870e:	02b67363          	bgeu	a2,a1,10008734 <core::str::slice_error_fail_rt+0x224>
10008712:	00068803          	lb	a6,0(a3)
10008716:	fbf00793          	li	a5,-65
1000871a:	ff07c3e3          	blt	a5,a6,10008700 <core::str::slice_error_fail_rt+0x1f0>
1000871e:	a829                	j	10008738 <core::str::slice_error_fail_rt+0x228>
10008720:	00068583          	lb	a1,0(a3)
10008724:	0ff5f513          	zext.b	a0,a1
10008728:	0005cd63          	bltz	a1,10008742 <core::str::slice_error_fail_rt+0x232>
1000872c:	faa42623          	sw	a0,-84(s0)
10008730:	4505                	li	a0,1
10008732:	a061                	j	100087ba <core::str::slice_error_fail_rt+0x2aa>
10008734:	fcb606e3          	beq	a2,a1,10008700 <core::str::slice_error_fail_rt+0x1f0>
10008738:	86ae                	mv	a3,a1
1000873a:	00000097          	auipc	ra,0x0
1000873e:	dc6080e7          	jalr	-570(ra) # 10008500 <core::str::slice_error_fail>
10008742:	0016c783          	lbu	a5,1(a3)
10008746:	01f57593          	andi	a1,a0,31
1000874a:	0df00813          	li	a6,223
1000874e:	03f7f793          	andi	a5,a5,63
10008752:	02a87c63          	bgeu	a6,a0,1000878a <core::str::slice_error_fail_rt+0x27a>
10008756:	0026c803          	lbu	a6,2(a3)
1000875a:	00679893          	slli	a7,a5,0x6
1000875e:	03f87793          	andi	a5,a6,63
10008762:	0f000813          	li	a6,240
10008766:	00f8e7b3          	or	a5,a7,a5
1000876a:	03056463          	bltu	a0,a6,10008792 <core::str::slice_error_fail_rt+0x282>
1000876e:	0036c503          	lbu	a0,3(a3)
10008772:	05f6                	slli	a1,a1,0x1d
10008774:	079a                	slli	a5,a5,0x6
10008776:	81ad                	srli	a1,a1,0xb
10008778:	03f57513          	andi	a0,a0,63
1000877c:	8d5d                	or	a0,a0,a5
1000877e:	8d4d                	or	a0,a0,a1
10008780:	001105b7          	lui	a1,0x110
10008784:	f8b500e3          	beq	a0,a1,10008704 <core::str::slice_error_fail_rt+0x1f4>
10008788:	a801                	j	10008798 <core::str::slice_error_fail_rt+0x288>
1000878a:	00659513          	slli	a0,a1,0x6
1000878e:	8d5d                	or	a0,a0,a5
10008790:	a021                	j	10008798 <core::str::slice_error_fail_rt+0x288>
10008792:	00c59513          	slli	a0,a1,0xc
10008796:	8d5d                	or	a0,a0,a5
10008798:	08000593          	li	a1,128
1000879c:	faa42623          	sw	a0,-84(s0)
100087a0:	00b57463          	bgeu	a0,a1,100087a8 <core::str::slice_error_fail_rt+0x298>
100087a4:	4505                	li	a0,1
100087a6:	a811                	j	100087ba <core::str::slice_error_fail_rt+0x2aa>
100087a8:	00b55593          	srli	a1,a0,0xb
100087ac:	e199                	bnez	a1,100087b2 <core::str::slice_error_fail_rt+0x2a2>
100087ae:	4509                	li	a0,2
100087b0:	a029                	j	100087ba <core::str::slice_error_fail_rt+0x2aa>
100087b2:	8141                	srli	a0,a0,0x10
100087b4:	00a03533          	snez	a0,a0
100087b8:	050d                	addi	a0,a0,3
100087ba:	9532                	add	a0,a0,a2
100087bc:	fa840813          	addi	a6,s0,-88
100087c0:	100093b7          	lui	t2,0x10009
100087c4:	b9a38393          	addi	t2,t2,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100087c8:	fac40e13          	addi	t3,s0,-84
100087cc:	100085b7          	lui	a1,0x10008
100087d0:	2c458593          	addi	a1,a1,708 # 100082c4 <<char as core::fmt::Debug>::fmt>
100087d4:	fb040893          	addi	a7,s0,-80
100087d8:	100072b7          	lui	t0,0x10007
100087dc:	bcc28293          	addi	t0,t0,-1076 # 10006bcc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
100087e0:	f9840313          	addi	t1,s0,-104
100087e4:	100096b7          	lui	a3,0x10009
100087e8:	ef868693          	addi	a3,a3,-264 # 10008ef8 <<&T as core::fmt::Display>::fmt>
100087ec:	fa040793          	addi	a5,s0,-96
100087f0:	fac42823          	sw	a2,-80(s0)
100087f4:	faa42a23          	sw	a0,-76(s0)
100087f8:	1000b537          	lui	a0,0x1000b
100087fc:	14850513          	addi	a0,a0,328 # 1000b148 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
10008800:	fd042823          	sw	a6,-48(s0)
10008804:	fc742a23          	sw	t2,-44(s0)
10008808:	fdc42c23          	sw	t3,-40(s0)
1000880c:	fcb42e23          	sw	a1,-36(s0)
10008810:	4595                	li	a1,5
10008812:	fc042423          	sw	zero,-56(s0)
10008816:	ff142023          	sw	a7,-32(s0)
1000881a:	fe542223          	sw	t0,-28(s0)
1000881e:	fe642423          	sw	t1,-24(s0)
10008822:	fed42623          	sw	a3,-20(s0)
10008826:	fef42823          	sw	a5,-16(s0)
1000882a:	fed42a23          	sw	a3,-12(s0)
1000882e:	bd89                	j	10008680 <core::str::slice_error_fail_rt+0x170>
10008830:	1000b637          	lui	a2,0x1000b
10008834:	1a060613          	addi	a2,a2,416 # 1000b1a0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
10008838:	8542                	mv	a0,a6
1000883a:	85be                	mv	a1,a5
1000883c:	00000097          	auipc	ra,0x0
10008840:	b20080e7          	jalr	-1248(ra) # 1000835c <core::slice::index::slice_index_order_fail>

10008844 <core::unicode::printable::check>:
10008844:	1141                	addi	sp,sp,-16
10008846:	c606                	sw	ra,12(sp)
10008848:	c422                	sw	s0,8(sp)
1000884a:	0800                	addi	s0,sp,16
1000884c:	4281                	li	t0,0
1000884e:	00855313          	srli	t1,a0,0x8
10008852:	0606                	slli	a2,a2,0x1
10008854:	00c583b3          	add	t2,a1,a2
10008858:	0ff57e13          	zext.b	t3,a0
1000885c:	0005ce83          	lbu	t4,0(a1)
10008860:	0015c603          	lbu	a2,1(a1)
10008864:	0589                	addi	a1,a1,2
10008866:	00c288b3          	add	a7,t0,a2
1000886a:	006e9f63          	bne	t4,t1,10008888 <core::unicode::printable::check+0x44>
1000886e:	0658ed63          	bltu	a7,t0,100088e8 <core::unicode::printable::check+0xa4>
10008872:	09176563          	bltu	a4,a7,100088fc <core::unicode::printable::check+0xb8>
10008876:	92b6                	add	t0,t0,a3
10008878:	ca11                	beqz	a2,1000888c <core::unicode::printable::check+0x48>
1000887a:	0002ce83          	lbu	t4,0(t0)
1000887e:	0285                	addi	t0,t0,1
10008880:	167d                	addi	a2,a2,-1
10008882:	ffce9be3          	bne	t4,t3,10008878 <core::unicode::printable::check+0x34>
10008886:	a899                	j	100088dc <core::unicode::printable::check+0x98>
10008888:	01d36563          	bltu	t1,t4,10008892 <core::unicode::printable::check+0x4e>
1000888c:	82c6                	mv	t0,a7
1000888e:	fc7597e3          	bne	a1,t2,1000885c <core::unicode::printable::check+0x18>
10008892:	983e                	add	a6,a6,a5
10008894:	4585                	li	a1,1
10008896:	00078703          	lb	a4,0(a5)
1000889a:	00178693          	addi	a3,a5,1
1000889e:	0ff77613          	zext.b	a2,a4
100088a2:	00074763          	bltz	a4,100088b0 <core::unicode::printable::check+0x6c>
100088a6:	87b6                	mv	a5,a3
100088a8:	8d11                	sub	a0,a0,a2
100088aa:	00055f63          	bgez	a0,100088c8 <core::unicode::printable::check+0x84>
100088ae:	a00d                	j	100088d0 <core::unicode::printable::check+0x8c>
100088b0:	07068063          	beq	a3,a6,10008910 <core::unicode::printable::check+0xcc>
100088b4:	0017c683          	lbu	a3,1(a5)
100088b8:	0789                	addi	a5,a5,2
100088ba:	07f67613          	andi	a2,a2,127
100088be:	0622                	slli	a2,a2,0x8
100088c0:	8e55                	or	a2,a2,a3
100088c2:	8d11                	sub	a0,a0,a2
100088c4:	00054663          	bltz	a0,100088d0 <core::unicode::printable::check+0x8c>
100088c8:	0015c593          	xori	a1,a1,1
100088cc:	fd0795e3          	bne	a5,a6,10008896 <core::unicode::printable::check+0x52>
100088d0:	0015f513          	andi	a0,a1,1
100088d4:	40b2                	lw	ra,12(sp)
100088d6:	4422                	lw	s0,8(sp)
100088d8:	0141                	addi	sp,sp,16
100088da:	8082                	ret
100088dc:	00107513          	andi	a0,zero,1
100088e0:	40b2                	lw	ra,12(sp)
100088e2:	4422                	lw	s0,8(sp)
100088e4:	0141                	addi	sp,sp,16
100088e6:	8082                	ret
100088e8:	1000b637          	lui	a2,0x1000b
100088ec:	1e860613          	addi	a2,a2,488 # 1000b1e8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
100088f0:	8516                	mv	a0,t0
100088f2:	85c6                	mv	a1,a7
100088f4:	00000097          	auipc	ra,0x0
100088f8:	a68080e7          	jalr	-1432(ra) # 1000835c <core::slice::index::slice_index_order_fail>
100088fc:	1000b637          	lui	a2,0x1000b
10008900:	1e860613          	addi	a2,a2,488 # 1000b1e8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10008904:	8546                	mv	a0,a7
10008906:	85ba                	mv	a1,a4
10008908:	00000097          	auipc	ra,0x0
1000890c:	a44080e7          	jalr	-1468(ra) # 1000834c <core::slice::index::slice_end_index_len_fail>
10008910:	1000b537          	lui	a0,0x1000b
10008914:	1d850513          	addi	a0,a0,472 # 1000b1d8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
10008918:	ffffe097          	auipc	ra,0xffffe
1000891c:	7a6080e7          	jalr	1958(ra) # 100070be <core::option::unwrap_failed>

10008920 <core::unicode::printable::is_printable>:
10008920:	02000593          	li	a1,32
10008924:	00b57463          	bgeu	a0,a1,1000892c <core::unicode::printable::is_printable+0xc>
10008928:	4501                	li	a0,0
1000892a:	8082                	ret
1000892c:	07f00593          	li	a1,127
10008930:	00b57463          	bgeu	a0,a1,10008938 <core::unicode::printable::is_printable+0x18>
10008934:	4505                	li	a0,1
10008936:	8082                	ret
10008938:	01055593          	srli	a1,a0,0x10
1000893c:	e98d                	bnez	a1,1000896e <core::unicode::printable::is_printable+0x4e>
1000893e:	0542                	slli	a0,a0,0x10
10008940:	1000b5b7          	lui	a1,0x1000b
10008944:	50658593          	addi	a1,a1,1286 # 1000b506 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
10008948:	1000b6b7          	lui	a3,0x1000b
1000894c:	55668693          	addi	a3,a3,1366 # 1000b556 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
10008950:	1000b7b7          	lui	a5,0x1000b
10008954:	67878793          	addi	a5,a5,1656 # 1000b678 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
10008958:	02800613          	li	a2,40
1000895c:	12200713          	li	a4,290
10008960:	8141                	srli	a0,a0,0x10
10008962:	12900813          	li	a6,297
10008966:	00000317          	auipc	t1,0x0
1000896a:	ede30067          	jr	-290(t1) # 10008844 <core::unicode::printable::check>
1000896e:	01155593          	srli	a1,a0,0x11
10008972:	e98d                	bnez	a1,100089a4 <core::unicode::printable::is_printable+0x84>
10008974:	0542                	slli	a0,a0,0x10
10008976:	1000b5b7          	lui	a1,0x1000b
1000897a:	1f858593          	addi	a1,a1,504 # 1000b1f8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
1000897e:	1000b6b7          	lui	a3,0x1000b
10008982:	25068693          	addi	a3,a3,592 # 1000b250 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
10008986:	1000b7b7          	lui	a5,0x1000b
1000898a:	32078793          	addi	a5,a5,800 # 1000b320 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
1000898e:	02c00613          	li	a2,44
10008992:	0d000713          	li	a4,208
10008996:	8141                	srli	a0,a0,0x10
10008998:	1e600813          	li	a6,486
1000899c:	00000317          	auipc	t1,0x0
100089a0:	ea830067          	jr	-344(t1) # 10008844 <core::unicode::printable::check>
100089a4:	1141                	addi	sp,sp,-16
100089a6:	c606                	sw	ra,12(sp)
100089a8:	c422                	sw	s0,8(sp)
100089aa:	c226                	sw	s1,4(sp)
100089ac:	0800                	addi	s0,sp,16
100089ae:	00200837          	lui	a6,0x200
100089b2:	0002a8b7          	lui	a7,0x2a
100089b6:	fffd52b7          	lui	t0,0xfffd5
100089ba:	fffd3337          	lui	t1,0xfffd3
100089be:	fffd1f37          	lui	t5,0xfffd1
100089c2:	fffd03b7          	lui	t2,0xfffd0
100089c6:	fffcfe37          	lui	t3,0xfffcf
100089ca:	fff20eb7          	lui	t4,0xfff20
100089ce:	000e0fb7          	lui	t6,0xe0
100089d2:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b8b2d>
100089d4:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xd720>
100089d8:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xefed48c0>
100089dc:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xefed3150>
100089e0:	010577b3          	and	a5,a0,a6
100089e4:	00b7c8b3          	xor	a7,a5,a1
100089e8:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xefed1410>
100089ec:	800f0713          	addi	a4,t5,-2048
100089f0:	93aa                	add	t2,t2,a0
100089f2:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xefececb0>
100089f6:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefe1ff00>
100089fa:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x98d3d>
100089fe:	94aa                	add	s1,s1,a0
10008a00:	0879                	addi	a6,a6,30
10008a02:	92aa                	add	t0,t0,a0
10008a04:	97aa                	add	a5,a5,a0
10008a06:	972a                	add	a4,a4,a0
10008a08:	95aa                	add	a1,a1,a0
10008a0a:	96aa                	add	a3,a3,a0
10008a0c:	00c53333          	sltu	t1,a0,a2
10008a10:	01057533          	and	a0,a0,a6
10008a14:	767d                	lui	a2,0xfffff
10008a16:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xefeff65e>
10008a1a:	00c73633          	sltu	a2,a4,a2
10008a1e:	fff52737          	lui	a4,0xfff52
10008a22:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xefe522b0>
10008a26:	00e6b6b3          	sltu	a3,a3,a4
10008a2a:	0002c737          	lui	a4,0x2c
10008a2e:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xe85e>
10008a32:	8d39                	xor	a0,a0,a4
10008a34:	ff22b713          	sltiu	a4,t0,-14
10008a38:	ff17b793          	sltiu	a5,a5,-15
10008a3c:	8f7d                	and	a4,a4,a5
10008a3e:	ffb5b593          	sltiu	a1,a1,-5
10008a42:	8df5                	and	a1,a1,a3
10008a44:	ffa4b693          	sltiu	a3,s1,-6
10008a48:	011037b3          	snez	a5,a7
10008a4c:	8efd                	and	a3,a3,a5
10008a4e:	8e79                	and	a2,a2,a4
10008a50:	00a03533          	snez	a0,a0
10008a54:	8d75                	and	a0,a0,a3
10008a56:	a1e3b693          	sltiu	a3,t2,-1506
10008a5a:	8e75                	and	a2,a2,a3
10008a5c:	8d71                	and	a0,a0,a2
10008a5e:	0065f5b3          	and	a1,a1,t1
10008a62:	8d6d                	and	a0,a0,a1
10008a64:	40b2                	lw	ra,12(sp)
10008a66:	4422                	lw	s0,8(sp)
10008a68:	4492                	lw	s1,4(sp)
10008a6a:	0141                	addi	sp,sp,16
10008a6c:	8082                	ret

10008a6e <core::alloc::layout::Layout::is_size_align_valid>:
10008a6e:	1141                	addi	sp,sp,-16
10008a70:	c606                	sw	ra,12(sp)
10008a72:	c422                	sw	s0,8(sp)
10008a74:	0800                	addi	s0,sp,16
10008a76:	fff58613          	addi	a2,a1,-1
10008a7a:	800006b7          	lui	a3,0x80000
10008a7e:	8e8d                	sub	a3,a3,a1
10008a80:	8db1                	xor	a1,a1,a2
10008a82:	00b635b3          	sltu	a1,a2,a1
10008a86:	00a6b533          	sltu	a0,a3,a0
10008a8a:	00154513          	xori	a0,a0,1
10008a8e:	8d6d                	and	a0,a0,a1
10008a90:	40b2                	lw	ra,12(sp)
10008a92:	4422                	lw	s0,8(sp)
10008a94:	0141                	addi	sp,sp,16
10008a96:	8082                	ret

10008a98 <core::panicking::panic_const::panic_const_div_by_zero>:
10008a98:	1101                	addi	sp,sp,-32
10008a9a:	ce06                	sw	ra,28(sp)
10008a9c:	cc22                	sw	s0,24(sp)
10008a9e:	1000                	addi	s0,sp,32
10008aa0:	85aa                	mv	a1,a0
10008aa2:	1000c537          	lui	a0,0x1000c
10008aa6:	80850513          	addi	a0,a0,-2040 # 1000b808 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
10008aaa:	4605                	li	a2,1
10008aac:	fe042823          	sw	zero,-16(s0)
10008ab0:	4691                	li	a3,4
10008ab2:	fea42023          	sw	a0,-32(s0)
10008ab6:	fec42223          	sw	a2,-28(s0)
10008aba:	fed42423          	sw	a3,-24(s0)
10008abe:	fe042623          	sw	zero,-20(s0)
10008ac2:	fe040513          	addi	a0,s0,-32
10008ac6:	ffffe097          	auipc	ra,0xffffe
10008aca:	616080e7          	jalr	1558(ra) # 100070dc <core::panicking::panic_fmt>

10008ace <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
10008ace:	7175                	addi	sp,sp,-144
10008ad0:	c706                	sw	ra,140(sp)
10008ad2:	c522                	sw	s0,136(sp)
10008ad4:	0900                	addi	s0,sp,144
10008ad6:	882e                	mv	a6,a1
10008ad8:	4781                	li	a5,0
10008ada:	4108                	lw	a0,0(a0)
10008adc:	ff740593          	addi	a1,s0,-9
10008ae0:	4629                	li	a2,10
10008ae2:	a809                	j	10008af4 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10008ae4:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ff00057>
10008ae8:	8111                	srli	a0,a0,0x4
10008aea:	00d58023          	sb	a3,0(a1)
10008aee:	0785                	addi	a5,a5,1
10008af0:	15fd                	addi	a1,a1,-1
10008af2:	cd09                	beqz	a0,10008b0c <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
10008af4:	00f57693          	andi	a3,a0,15
10008af8:	fec6f6e3          	bgeu	a3,a2,10008ae4 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
10008afc:	03068693          	addi	a3,a3,48
10008b00:	8111                	srli	a0,a0,0x4
10008b02:	00d58023          	sb	a3,0(a1)
10008b06:	0785                	addi	a5,a5,1
10008b08:	15fd                	addi	a1,a1,-1
10008b0a:	f56d                	bnez	a0,10008af4 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10008b0c:	f7840513          	addi	a0,s0,-136
10008b10:	8d1d                	sub	a0,a0,a5
10008b12:	08050713          	addi	a4,a0,128
10008b16:	1000b637          	lui	a2,0x1000b
10008b1a:	fb960613          	addi	a2,a2,-71 # 1000afb9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10008b1e:	4585                	li	a1,1
10008b20:	4689                	li	a3,2
10008b22:	8542                	mv	a0,a6
10008b24:	fffff097          	auipc	ra,0xfffff
10008b28:	d70080e7          	jalr	-656(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10008b2c:	40ba                	lw	ra,140(sp)
10008b2e:	442a                	lw	s0,136(sp)
10008b30:	6149                	addi	sp,sp,144
10008b32:	8082                	ret

10008b34 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
10008b34:	7175                	addi	sp,sp,-144
10008b36:	c706                	sw	ra,140(sp)
10008b38:	c522                	sw	s0,136(sp)
10008b3a:	0900                	addi	s0,sp,144
10008b3c:	882e                	mv	a6,a1
10008b3e:	4781                	li	a5,0
10008b40:	4108                	lw	a0,0(a0)
10008b42:	ff740593          	addi	a1,s0,-9
10008b46:	4629                	li	a2,10
10008b48:	a809                	j	10008b5a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
10008b4a:	03768693          	addi	a3,a3,55
10008b4e:	8111                	srli	a0,a0,0x4
10008b50:	00d58023          	sb	a3,0(a1)
10008b54:	0785                	addi	a5,a5,1
10008b56:	15fd                	addi	a1,a1,-1
10008b58:	cd09                	beqz	a0,10008b72 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
10008b5a:	00f57693          	andi	a3,a0,15
10008b5e:	fec6f6e3          	bgeu	a3,a2,10008b4a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
10008b62:	03068693          	addi	a3,a3,48
10008b66:	8111                	srli	a0,a0,0x4
10008b68:	00d58023          	sb	a3,0(a1)
10008b6c:	0785                	addi	a5,a5,1
10008b6e:	15fd                	addi	a1,a1,-1
10008b70:	f56d                	bnez	a0,10008b5a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
10008b72:	f7840513          	addi	a0,s0,-136
10008b76:	8d1d                	sub	a0,a0,a5
10008b78:	08050713          	addi	a4,a0,128
10008b7c:	1000b637          	lui	a2,0x1000b
10008b80:	fb960613          	addi	a2,a2,-71 # 1000afb9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10008b84:	4585                	li	a1,1
10008b86:	4689                	li	a3,2
10008b88:	8542                	mv	a0,a6
10008b8a:	fffff097          	auipc	ra,0xfffff
10008b8e:	d0a080e7          	jalr	-758(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10008b92:	40ba                	lw	ra,140(sp)
10008b94:	442a                	lw	s0,136(sp)
10008b96:	6149                	addi	sp,sp,144
10008b98:	8082                	ret

10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
10008b9a:	1141                	addi	sp,sp,-16
10008b9c:	c606                	sw	ra,12(sp)
10008b9e:	c422                	sw	s0,8(sp)
10008ba0:	0800                	addi	s0,sp,16
10008ba2:	4108                	lw	a0,0(a0)
10008ba4:	862e                	mv	a2,a1
10008ba6:	4585                	li	a1,1
10008ba8:	40b2                	lw	ra,12(sp)
10008baa:	4422                	lw	s0,8(sp)
10008bac:	0141                	addi	sp,sp,16
10008bae:	00000317          	auipc	t1,0x0
10008bb2:	00830067          	jr	8(t1) # 10008bb6 <core::fmt::num::imp::<impl u32>::_fmt>

10008bb6 <core::fmt::num::imp::<impl u32>::_fmt>:
10008bb6:	7139                	addi	sp,sp,-64
10008bb8:	de06                	sw	ra,60(sp)
10008bba:	dc22                	sw	s0,56(sp)
10008bbc:	da26                	sw	s1,52(sp)
10008bbe:	d84a                	sw	s2,48(sp)
10008bc0:	d64e                	sw	s3,44(sp)
10008bc2:	d452                	sw	s4,40(sp)
10008bc4:	d256                	sw	s5,36(sp)
10008bc6:	d05a                	sw	s6,32(sp)
10008bc8:	ce5e                	sw	s7,28(sp)
10008bca:	cc62                	sw	s8,24(sp)
10008bcc:	ca66                	sw	s9,20(sp)
10008bce:	0080                	addi	s0,sp,64
10008bd0:	8832                	mv	a6,a2
10008bd2:	3e800613          	li	a2,1000
10008bd6:	1000beb7          	lui	t4,0x1000b
10008bda:	fbbe8e93          	addi	t4,t4,-69 # 1000afbb <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10008bde:	0ac56763          	bltu	a0,a2,10008c8c <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
10008be2:	4781                	li	a5,0
10008be4:	fd040893          	addi	a7,s0,-48
10008be8:	fd340293          	addi	t0,s0,-45
10008bec:	fd240313          	addi	t1,s0,-46
10008bf0:	fd140393          	addi	t2,s0,-47
10008bf4:	d1b71637          	lui	a2,0xd1b71
10008bf8:	6689                	lui	a3,0x2
10008bfa:	6705                	lui	a4,0x1
10008bfc:	06400e13          	li	t3,100
10008c00:	009894b7          	lui	s1,0x989
10008c04:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1a71759>
10008c08:	71068f93          	addi	t6,a3,1808 # 2710 <.Ldebug_abbrev0+0x18b>
10008c0c:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x101>
10008c10:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x9421cc>
10008c14:	8baa                	mv	s7,a0
10008c16:	8cde                	mv	s9,s7
10008c18:	03ebb6b3          	mulhu	a3,s7,t5
10008c1c:	00f88a33          	add	s4,a7,a5
10008c20:	00f38ab3          	add	s5,t2,a5
10008c24:	00f30b33          	add	s6,t1,a5
10008c28:	00f28c33          	add	s8,t0,a5
10008c2c:	00d6db93          	srli	s7,a3,0xd
10008c30:	03fb86b3          	mul	a3,s7,t6
10008c34:	40dc84b3          	sub	s1,s9,a3
10008c38:	01049693          	slli	a3,s1,0x10
10008c3c:	82c9                	srli	a3,a3,0x12
10008c3e:	032686b3          	mul	a3,a3,s2
10008c42:	0106d613          	srli	a2,a3,0x10
10008c46:	82c5                	srli	a3,a3,0x11
10008c48:	03c686b3          	mul	a3,a3,t3
10008c4c:	7fe67613          	andi	a2,a2,2046
10008c50:	8c95                	sub	s1,s1,a3
10008c52:	9676                	add	a2,a2,t4
10008c54:	04c6                	slli	s1,s1,0x11
10008c56:	80c1                	srli	s1,s1,0x10
10008c58:	94f6                	add	s1,s1,t4
10008c5a:	00064683          	lbu	a3,0(a2)
10008c5e:	00164603          	lbu	a2,1(a2)
10008c62:	0004c703          	lbu	a4,0(s1)
10008c66:	0014c483          	lbu	s1,1(s1)
10008c6a:	00da0023          	sb	a3,0(s4)
10008c6e:	00ca8023          	sb	a2,0(s5)
10008c72:	00eb0023          	sb	a4,0(s6)
10008c76:	009c0023          	sb	s1,0(s8)
10008c7a:	17f1                	addi	a5,a5,-4
10008c7c:	f999ede3          	bltu	s3,s9,10008c16 <core::fmt::num::imp::<impl u32>::_fmt+0x60>
10008c80:	00a78693          	addi	a3,a5,10
10008c84:	4625                	li	a2,9
10008c86:	01766863          	bltu	a2,s7,10008c96 <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
10008c8a:	a0b9                	j	10008cd8 <core::fmt::num::imp::<impl u32>::_fmt+0x122>
10008c8c:	46a9                	li	a3,10
10008c8e:	8baa                	mv	s7,a0
10008c90:	4625                	li	a2,9
10008c92:	04a67363          	bgeu	a2,a0,10008cd8 <core::fmt::num::imp::<impl u32>::_fmt+0x122>
10008c96:	010b9613          	slli	a2,s7,0x10
10008c9a:	6705                	lui	a4,0x1
10008c9c:	06400893          	li	a7,100
10008ca0:	fca40293          	addi	t0,s0,-54
10008ca4:	8249                	srli	a2,a2,0x12
10008ca6:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x101>
10008caa:	00d284b3          	add	s1,t0,a3
10008cae:	02e60633          	mul	a2,a2,a4
10008cb2:	8245                	srli	a2,a2,0x11
10008cb4:	03160733          	mul	a4,a2,a7
10008cb8:	40eb8733          	sub	a4,s7,a4
10008cbc:	0746                	slli	a4,a4,0x11
10008cbe:	8341                	srli	a4,a4,0x10
10008cc0:	9776                	add	a4,a4,t4
10008cc2:	00074783          	lbu	a5,0(a4)
10008cc6:	00174703          	lbu	a4,1(a4)
10008cca:	16f9                	addi	a3,a3,-2
10008ccc:	92b6                	add	t0,t0,a3
10008cce:	00f28023          	sb	a5,0(t0)
10008cd2:	fee48fa3          	sb	a4,-1(s1)
10008cd6:	8bb2                	mv	s7,a2
10008cd8:	c119                	beqz	a0,10008cde <core::fmt::num::imp::<impl u32>::_fmt+0x128>
10008cda:	000b8e63          	beqz	s7,10008cf6 <core::fmt::num::imp::<impl u32>::_fmt+0x140>
10008cde:	0b86                	slli	s7,s7,0x1
10008ce0:	01ebf513          	andi	a0,s7,30
10008ce4:	9576                	add	a0,a0,t4
10008ce6:	00154503          	lbu	a0,1(a0)
10008cea:	16fd                	addi	a3,a3,-1
10008cec:	fca40613          	addi	a2,s0,-54
10008cf0:	9636                	add	a2,a2,a3
10008cf2:	00a60023          	sb	a0,0(a2)
10008cf6:	47a9                	li	a5,10
10008cf8:	fca40713          	addi	a4,s0,-54
10008cfc:	8f95                	sub	a5,a5,a3
10008cfe:	9736                	add	a4,a4,a3
10008d00:	4605                	li	a2,1
10008d02:	8542                	mv	a0,a6
10008d04:	4681                	li	a3,0
10008d06:	fffff097          	auipc	ra,0xfffff
10008d0a:	b8e080e7          	jalr	-1138(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10008d0e:	50f2                	lw	ra,60(sp)
10008d10:	5462                	lw	s0,56(sp)
10008d12:	54d2                	lw	s1,52(sp)
10008d14:	5942                	lw	s2,48(sp)
10008d16:	59b2                	lw	s3,44(sp)
10008d18:	5a22                	lw	s4,40(sp)
10008d1a:	5a92                	lw	s5,36(sp)
10008d1c:	5b02                	lw	s6,32(sp)
10008d1e:	4bf2                	lw	s7,28(sp)
10008d20:	4c62                	lw	s8,24(sp)
10008d22:	4cd2                	lw	s9,20(sp)
10008d24:	6121                	addi	sp,sp,64
10008d26:	8082                	ret

10008d28 <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>:
10008d28:	1141                	addi	sp,sp,-16
10008d2a:	c606                	sw	ra,12(sp)
10008d2c:	c422                	sw	s0,8(sp)
10008d2e:	0800                	addi	s0,sp,16
10008d30:	4114                	lw	a3,0(a0)
10008d32:	4158                	lw	a4,4(a0)
10008d34:	4605                	li	a2,1
10008d36:	87ae                	mv	a5,a1
10008d38:	8536                	mv	a0,a3
10008d3a:	85ba                	mv	a1,a4
10008d3c:	86be                	mv	a3,a5
10008d3e:	40b2                	lw	ra,12(sp)
10008d40:	4422                	lw	s0,8(sp)
10008d42:	0141                	addi	sp,sp,16
10008d44:	00000317          	auipc	t1,0x0
10008d48:	00830067          	jr	8(t1) # 10008d4c <core::fmt::num::imp::<impl u64>::_fmt>

10008d4c <core::fmt::num::imp::<impl u64>::_fmt>:
10008d4c:	711d                	addi	sp,sp,-96
10008d4e:	ce86                	sw	ra,92(sp)
10008d50:	cca2                	sw	s0,88(sp)
10008d52:	caa6                	sw	s1,84(sp)
10008d54:	c8ca                	sw	s2,80(sp)
10008d56:	c6ce                	sw	s3,76(sp)
10008d58:	c4d2                	sw	s4,72(sp)
10008d5a:	c2d6                	sw	s5,68(sp)
10008d5c:	c0da                	sw	s6,64(sp)
10008d5e:	de5e                	sw	s7,60(sp)
10008d60:	dc62                	sw	s8,56(sp)
10008d62:	da66                	sw	s9,52(sp)
10008d64:	d86a                	sw	s10,48(sp)
10008d66:	d66e                	sw	s11,44(sp)
10008d68:	1080                	addi	s0,sp,96
10008d6a:	fad42a23          	sw	a3,-76(s0)
10008d6e:	fac42823          	sw	a2,-80(s0)
10008d72:	8aaa                	mv	s5,a0
10008d74:	3e853513          	sltiu	a0,a0,1000
10008d78:	0015b613          	seqz	a2,a1
10008d7c:	8d71                	and	a0,a0,a2
10008d7e:	1000bc37          	lui	s8,0x1000b
10008d82:	fbbc0c13          	addi	s8,s8,-69 # 1000afbb <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10008d86:	fab42623          	sw	a1,-84(s0)
10008d8a:	14051363          	bnez	a0,10008ed0 <core::fmt::num::imp::<impl u64>::_fmt+0x184>
10008d8e:	4cd1                	li	s9,20
10008d90:	fcb40d13          	addi	s10,s0,-53
10008d94:	6509                	lui	a0,0x2
10008d96:	6685                	lui	a3,0x1
10008d98:	06400d93          	li	s11,100
10008d9c:	00989637          	lui	a2,0x989
10008da0:	71050b13          	addi	s6,a0,1808 # 2710 <.Ldebug_abbrev0+0x18b>
10008da4:	47b68913          	addi	s2,a3,1147 # 147b <.Lline_table_start0+0x101>
10008da8:	67f60993          	addi	s3,a2,1663 # 98967f <.Lline_table_start0+0x9421cc>
10008dac:	84d6                	mv	s1,s5
10008dae:	8bae                	mv	s7,a1
10008db0:	ffcc8a13          	addi	s4,s9,-4
10008db4:	8526                	mv	a0,s1
10008db6:	85de                	mv	a1,s7
10008db8:	865a                	mv	a2,s6
10008dba:	4681                	li	a3,0
10008dbc:	00001097          	auipc	ra,0x1
10008dc0:	8c0080e7          	jalr	-1856(ra) # 1000967c <__udivdi3>
10008dc4:	03650633          	mul	a2,a0,s6
10008dc8:	9cea                	add	s9,s9,s10
10008dca:	0099b6b3          	sltu	a3,s3,s1
10008dce:	01703733          	snez	a4,s7
10008dd2:	8c91                	sub	s1,s1,a2
10008dd4:	8ed9                	or	a3,a3,a4
10008dd6:	01049613          	slli	a2,s1,0x10
10008dda:	8249                	srli	a2,a2,0x12
10008ddc:	03260633          	mul	a2,a2,s2
10008de0:	01065713          	srli	a4,a2,0x10
10008de4:	8245                	srli	a2,a2,0x11
10008de6:	03b60633          	mul	a2,a2,s11
10008dea:	7fe77713          	andi	a4,a4,2046
10008dee:	8c91                	sub	s1,s1,a2
10008df0:	9762                	add	a4,a4,s8
10008df2:	04c6                	slli	s1,s1,0x11
10008df4:	80c1                	srli	s1,s1,0x10
10008df6:	94e2                	add	s1,s1,s8
10008df8:	00074603          	lbu	a2,0(a4)
10008dfc:	00174703          	lbu	a4,1(a4)
10008e00:	0004c783          	lbu	a5,0(s1)
10008e04:	0014c483          	lbu	s1,1(s1)
10008e08:	fecc84a3          	sb	a2,-23(s9)
10008e0c:	feec8523          	sb	a4,-22(s9)
10008e10:	fefc85a3          	sb	a5,-21(s9)
10008e14:	fe9c8623          	sb	s1,-20(s9)
10008e18:	84aa                	mv	s1,a0
10008e1a:	8bae                	mv	s7,a1
10008e1c:	8cd2                	mv	s9,s4
10008e1e:	fac9                	bnez	a3,10008db0 <core::fmt::num::imp::<impl u64>::_fmt+0x64>
10008e20:	00a53613          	sltiu	a2,a0,10
10008e24:	0015b693          	seqz	a3,a1
10008e28:	8e75                	and	a2,a2,a3
10008e2a:	e231                	bnez	a2,10008e6e <core::fmt::num::imp::<impl u64>::_fmt+0x122>
10008e2c:	4581                	li	a1,0
10008e2e:	01051613          	slli	a2,a0,0x10
10008e32:	6685                	lui	a3,0x1
10008e34:	06400713          	li	a4,100
10008e38:	fb840793          	addi	a5,s0,-72
10008e3c:	8249                	srli	a2,a2,0x12
10008e3e:	47b68693          	addi	a3,a3,1147 # 147b <.Lline_table_start0+0x101>
10008e42:	02d60633          	mul	a2,a2,a3
10008e46:	014786b3          	add	a3,a5,s4
10008e4a:	8245                	srli	a2,a2,0x11
10008e4c:	02e60733          	mul	a4,a2,a4
10008e50:	8d19                	sub	a0,a0,a4
10008e52:	0546                	slli	a0,a0,0x11
10008e54:	8141                	srli	a0,a0,0x10
10008e56:	9562                	add	a0,a0,s8
10008e58:	00054703          	lbu	a4,0(a0)
10008e5c:	00154503          	lbu	a0,1(a0)
10008e60:	1a79                	addi	s4,s4,-2
10008e62:	97d2                	add	a5,a5,s4
10008e64:	00e78023          	sb	a4,0(a5)
10008e68:	fea68fa3          	sb	a0,-1(a3)
10008e6c:	8532                	mv	a0,a2
10008e6e:	fac42603          	lw	a2,-84(s0)
10008e72:	00cae633          	or	a2,s5,a2
10008e76:	c219                	beqz	a2,10008e7c <core::fmt::num::imp::<impl u64>::_fmt+0x130>
10008e78:	8dc9                	or	a1,a1,a0
10008e7a:	cd81                	beqz	a1,10008e92 <core::fmt::num::imp::<impl u64>::_fmt+0x146>
10008e7c:	0506                	slli	a0,a0,0x1
10008e7e:	8979                	andi	a0,a0,30
10008e80:	9562                	add	a0,a0,s8
10008e82:	00154503          	lbu	a0,1(a0)
10008e86:	1a7d                	addi	s4,s4,-1
10008e88:	fb840593          	addi	a1,s0,-72
10008e8c:	95d2                	add	a1,a1,s4
10008e8e:	00a58023          	sb	a0,0(a1)
10008e92:	4551                	li	a0,20
10008e94:	fb840713          	addi	a4,s0,-72
10008e98:	414507b3          	sub	a5,a0,s4
10008e9c:	9752                	add	a4,a4,s4
10008e9e:	4605                	li	a2,1
10008ea0:	fb442503          	lw	a0,-76(s0)
10008ea4:	fb042583          	lw	a1,-80(s0)
10008ea8:	4681                	li	a3,0
10008eaa:	fffff097          	auipc	ra,0xfffff
10008eae:	9ea080e7          	jalr	-1558(ra) # 10007894 <core::fmt::Formatter::pad_integral>
10008eb2:	40f6                	lw	ra,92(sp)
10008eb4:	4466                	lw	s0,88(sp)
10008eb6:	44d6                	lw	s1,84(sp)
10008eb8:	4946                	lw	s2,80(sp)
10008eba:	49b6                	lw	s3,76(sp)
10008ebc:	4a26                	lw	s4,72(sp)
10008ebe:	4a96                	lw	s5,68(sp)
10008ec0:	4b06                	lw	s6,64(sp)
10008ec2:	5bf2                	lw	s7,60(sp)
10008ec4:	5c62                	lw	s8,56(sp)
10008ec6:	5cd2                	lw	s9,52(sp)
10008ec8:	5d42                	lw	s10,48(sp)
10008eca:	5db2                	lw	s11,44(sp)
10008ecc:	6125                	addi	sp,sp,96
10008ece:	8082                	ret
10008ed0:	4a51                	li	s4,20
10008ed2:	8556                	mv	a0,s5
10008ed4:	00aab613          	sltiu	a2,s5,10
10008ed8:	0015b693          	seqz	a3,a1
10008edc:	8e75                	and	a2,a2,a3
10008ede:	d639                	beqz	a2,10008e2c <core::fmt::num::imp::<impl u64>::_fmt+0xe0>
10008ee0:	b779                	j	10008e6e <core::fmt::num::imp::<impl u64>::_fmt+0x122>

10008ee2 <<&T as core::fmt::Debug>::fmt>:
10008ee2:	1141                	addi	sp,sp,-16
10008ee4:	c606                	sw	ra,12(sp)
10008ee6:	c422                	sw	s0,8(sp)
10008ee8:	0800                	addi	s0,sp,16
10008eea:	4150                	lw	a2,4(a0)
10008eec:	4108                	lw	a0,0(a0)
10008eee:	465c                	lw	a5,12(a2)
10008ef0:	40b2                	lw	ra,12(sp)
10008ef2:	4422                	lw	s0,8(sp)
10008ef4:	0141                	addi	sp,sp,16
10008ef6:	8782                	jr	a5

10008ef8 <<&T as core::fmt::Display>::fmt>:
10008ef8:	1141                	addi	sp,sp,-16
10008efa:	c606                	sw	ra,12(sp)
10008efc:	c422                	sw	s0,8(sp)
10008efe:	0800                	addi	s0,sp,16
10008f00:	4114                	lw	a3,0(a0)
10008f02:	4150                	lw	a2,4(a0)
10008f04:	852e                	mv	a0,a1
10008f06:	85b6                	mv	a1,a3
10008f08:	40b2                	lw	ra,12(sp)
10008f0a:	4422                	lw	s0,8(sp)
10008f0c:	0141                	addi	sp,sp,16
10008f0e:	fffff317          	auipc	t1,0xfffff
10008f12:	c0630067          	jr	-1018(t1) # 10007b14 <core::fmt::Formatter::pad>

10008f16 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
10008f16:	7139                	addi	sp,sp,-64
10008f18:	de06                	sw	ra,60(sp)
10008f1a:	dc22                	sw	s0,56(sp)
10008f1c:	0080                	addi	s0,sp,64
10008f1e:	fca42423          	sw	a0,-56(s0)
10008f22:	fcb42623          	sw	a1,-52(s0)
10008f26:	fc840513          	addi	a0,s0,-56
10008f2a:	100095b7          	lui	a1,0x10009
10008f2e:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008f32:	fcc40693          	addi	a3,s0,-52
10008f36:	1000c737          	lui	a4,0x1000c
10008f3a:	83470713          	addi	a4,a4,-1996 # 1000b834 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
10008f3e:	4789                	li	a5,2
10008f40:	fe042023          	sw	zero,-32(s0)
10008f44:	fea42423          	sw	a0,-24(s0)
10008f48:	feb42623          	sw	a1,-20(s0)
10008f4c:	fed42823          	sw	a3,-16(s0)
10008f50:	feb42a23          	sw	a1,-12(s0)
10008f54:	fe840513          	addi	a0,s0,-24
10008f58:	fce42823          	sw	a4,-48(s0)
10008f5c:	fcf42a23          	sw	a5,-44(s0)
10008f60:	fca42c23          	sw	a0,-40(s0)
10008f64:	fcf42e23          	sw	a5,-36(s0)
10008f68:	fd040513          	addi	a0,s0,-48
10008f6c:	85b2                	mv	a1,a2
10008f6e:	ffffe097          	auipc	ra,0xffffe
10008f72:	16e080e7          	jalr	366(ra) # 100070dc <core::panicking::panic_fmt>

10008f76 <core::slice::index::slice_index_order_fail::do_panic::runtime>:
10008f76:	7139                	addi	sp,sp,-64
10008f78:	de06                	sw	ra,60(sp)
10008f7a:	dc22                	sw	s0,56(sp)
10008f7c:	0080                	addi	s0,sp,64
10008f7e:	fca42423          	sw	a0,-56(s0)
10008f82:	fcb42623          	sw	a1,-52(s0)
10008f86:	fc840513          	addi	a0,s0,-56
10008f8a:	100095b7          	lui	a1,0x10009
10008f8e:	b9a58593          	addi	a1,a1,-1126 # 10008b9a <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008f92:	fcc40693          	addi	a3,s0,-52
10008f96:	1000c737          	lui	a4,0x1000c
10008f9a:	86870713          	addi	a4,a4,-1944 # 1000b868 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
10008f9e:	4789                	li	a5,2
10008fa0:	fe042023          	sw	zero,-32(s0)
10008fa4:	fea42423          	sw	a0,-24(s0)
10008fa8:	feb42623          	sw	a1,-20(s0)
10008fac:	fed42823          	sw	a3,-16(s0)
10008fb0:	feb42a23          	sw	a1,-12(s0)
10008fb4:	fe840513          	addi	a0,s0,-24
10008fb8:	fce42823          	sw	a4,-48(s0)
10008fbc:	fcf42a23          	sw	a5,-44(s0)
10008fc0:	fca42c23          	sw	a0,-40(s0)
10008fc4:	fcf42e23          	sw	a5,-36(s0)
10008fc8:	fd040513          	addi	a0,s0,-48
10008fcc:	85b2                	mv	a1,a2
10008fce:	ffffe097          	auipc	ra,0xffffe
10008fd2:	10e080e7          	jalr	270(ra) # 100070dc <core::panicking::panic_fmt>

10008fd6 <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
10008fd6:	1141                	addi	sp,sp,-16
10008fd8:	c606                	sw	ra,12(sp)
10008fda:	c422                	sw	s0,8(sp)
10008fdc:	0800                	addi	s0,sp,16
10008fde:	6649                	lui	a2,0x12
10008fe0:	1000c5b7          	lui	a1,0x1000c
10008fe4:	87858593          	addi	a1,a1,-1928 # 1000b878 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
10008fe8:	82f60613          	addi	a2,a2,-2001 # 1182f <.Lline_table_start0+0xc71>
10008fec:	00c53633          	sltu	a2,a0,a2
10008ff0:	167d                	addi	a2,a2,-1
10008ff2:	8a45                	andi	a2,a2,17
10008ff4:	00261693          	slli	a3,a2,0x2
10008ff8:	96ae                	add	a3,a3,a1
10008ffa:	5294                	lw	a3,32(a3)
10008ffc:	00b51713          	slli	a4,a0,0xb
10009000:	06ae                	slli	a3,a3,0xb
10009002:	00d736b3          	sltu	a3,a4,a3
10009006:	0016c693          	xori	a3,a3,1
1000900a:	068e                	slli	a3,a3,0x3
1000900c:	8e55                	or	a2,a2,a3
1000900e:	00261693          	slli	a3,a2,0x2
10009012:	96ae                	add	a3,a3,a1
10009014:	4a94                	lw	a3,16(a3)
10009016:	06ae                	slli	a3,a3,0xb
10009018:	00d736b3          	sltu	a3,a4,a3
1000901c:	0016c693          	xori	a3,a3,1
10009020:	068a                	slli	a3,a3,0x2
10009022:	8e55                	or	a2,a2,a3
10009024:	00261693          	slli	a3,a2,0x2
10009028:	96ae                	add	a3,a3,a1
1000902a:	4694                	lw	a3,8(a3)
1000902c:	06ae                	slli	a3,a3,0xb
1000902e:	00d736b3          	sltu	a3,a4,a3
10009032:	0016c693          	xori	a3,a3,1
10009036:	0686                	slli	a3,a3,0x1
10009038:	8e55                	or	a2,a2,a3
1000903a:	00261693          	slli	a3,a2,0x2
1000903e:	96ae                	add	a3,a3,a1
10009040:	42d4                	lw	a3,4(a3)
10009042:	06ae                	slli	a3,a3,0xb
10009044:	00d736b3          	sltu	a3,a4,a3
10009048:	0016c693          	xori	a3,a3,1
1000904c:	9636                	add	a2,a2,a3
1000904e:	00261693          	slli	a3,a2,0x2
10009052:	96ae                	add	a3,a3,a1
10009054:	42d4                	lw	a3,4(a3)
10009056:	06ae                	slli	a3,a3,0xb
10009058:	00d736b3          	sltu	a3,a4,a3
1000905c:	0016c693          	xori	a3,a3,1
10009060:	9636                	add	a2,a2,a3
10009062:	00261693          	slli	a3,a2,0x2
10009066:	96ae                	add	a3,a3,a1
10009068:	4294                	lw	a3,0(a3)
1000906a:	06ae                	slli	a3,a3,0xb
1000906c:	00e6c7b3          	xor	a5,a3,a4
10009070:	00e6b6b3          	sltu	a3,a3,a4
10009074:	0017b713          	seqz	a4,a5
10009078:	9636                	add	a2,a2,a3
1000907a:	00c706b3          	add	a3,a4,a2
1000907e:	02100613          	li	a2,33
10009082:	08d66b63          	bltu	a2,a3,10009118 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
10009086:	00269713          	slli	a4,a3,0x2
1000908a:	972e                	add	a4,a4,a1
1000908c:	430c                	lw	a1,0(a4)
1000908e:	0155d793          	srli	a5,a1,0x15
10009092:	00c69563          	bne	a3,a2,1000909c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
10009096:	2ef00613          	li	a2,751
1000909a:	a021                	j	100090a2 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
1000909c:	4350                	lw	a2,4(a4)
1000909e:	8255                	srli	a2,a2,0x15
100090a0:	cab9                	beqz	a3,100090f6 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
100090a2:	ffc72683          	lw	a3,-4(a4)
100090a6:	06ae                	slli	a3,a3,0xb
100090a8:	00b6d593          	srli	a1,a3,0xb
100090ac:	fff7c693          	not	a3,a5
100090b0:	96b2                	add	a3,a3,a2
100090b2:	ce85                	beqz	a3,100090ea <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100090b4:	2ef00713          	li	a4,751
100090b8:	86be                	mv	a3,a5
100090ba:	00f76463          	bltu	a4,a5,100090c2 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
100090be:	2ef00693          	li	a3,751
100090c2:	4701                	li	a4,0
100090c4:	8d0d                	sub	a0,a0,a1
100090c6:	167d                	addi	a2,a2,-1
100090c8:	1000c837          	lui	a6,0x1000c
100090cc:	90080813          	addi	a6,a6,-1792 # 1000b900 <core::unicode::unicode_data::grapheme_extend::OFFSETS>
100090d0:	02f68963          	beq	a3,a5,10009102 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
100090d4:	00f805b3          	add	a1,a6,a5
100090d8:	0005c583          	lbu	a1,0(a1)
100090dc:	972e                	add	a4,a4,a1
100090de:	00e56663          	bltu	a0,a4,100090ea <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100090e2:	0785                	addi	a5,a5,1
100090e4:	fef616e3          	bne	a2,a5,100090d0 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
100090e8:	87b2                	mv	a5,a2
100090ea:	0017f513          	andi	a0,a5,1
100090ee:	40b2                	lw	ra,12(sp)
100090f0:	4422                	lw	s0,8(sp)
100090f2:	0141                	addi	sp,sp,16
100090f4:	8082                	ret
100090f6:	4581                	li	a1,0
100090f8:	fff7c693          	not	a3,a5
100090fc:	96b2                	add	a3,a3,a2
100090fe:	fadd                	bnez	a3,100090b4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
10009100:	b7ed                	j	100090ea <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10009102:	1000b637          	lui	a2,0x1000b
10009106:	7dc60613          	addi	a2,a2,2012 # 1000b7dc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
1000910a:	2ef00593          	li	a1,751
1000910e:	8536                	mv	a0,a3
10009110:	ffffe097          	auipc	ra,0xffffe
10009114:	0ba080e7          	jalr	186(ra) # 100071ca <core::panicking::panic_bounds_check>
10009118:	1000b637          	lui	a2,0x1000b
1000911c:	7cc60613          	addi	a2,a2,1996 # 1000b7cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
10009120:	02200593          	li	a1,34
10009124:	8536                	mv	a0,a3
10009126:	ffffe097          	auipc	ra,0xffffe
1000912a:	0a4080e7          	jalr	164(ra) # 100071ca <core::panicking::panic_bounds_check>

1000912e <__clzsi2>:
1000912e:	1141                	addi	sp,sp,-16
10009130:	c606                	sw	ra,12(sp)
10009132:	c422                	sw	s0,8(sp)
10009134:	0800                	addi	s0,sp,16
10009136:	01055793          	srli	a5,a0,0x10
1000913a:	00f035b3          	snez	a1,a5
1000913e:	0592                	slli	a1,a1,0x4
10009140:	00b555b3          	srl	a1,a0,a1
10009144:	1005b513          	sltiu	a0,a1,256
10009148:	00154613          	xori	a2,a0,1
1000914c:	157d                	addi	a0,a0,-1
1000914e:	9961                	andi	a0,a0,-8
10009150:	060e                	slli	a2,a2,0x3
10009152:	00c5d633          	srl	a2,a1,a2
10009156:	01063593          	sltiu	a1,a2,16
1000915a:	0015c693          	xori	a3,a1,1
1000915e:	15fd                	addi	a1,a1,-1
10009160:	99f1                	andi	a1,a1,-4
10009162:	068a                	slli	a3,a3,0x2
10009164:	00d656b3          	srl	a3,a2,a3
10009168:	0046b613          	sltiu	a2,a3,4
1000916c:	00164713          	xori	a4,a2,1
10009170:	167d                	addi	a2,a2,-1
10009172:	9a79                	andi	a2,a2,-2
10009174:	0706                	slli	a4,a4,0x1
10009176:	00e6d733          	srl	a4,a3,a4
1000917a:	00273693          	sltiu	a3,a4,2
1000917e:	0016c693          	xori	a3,a3,1
10009182:	00d75733          	srl	a4,a4,a3
10009186:	e781                	bnez	a5,1000918e <__clzsi2+0x60>
10009188:	02000793          	li	a5,32
1000918c:	a011                	j	10009190 <__clzsi2+0x62>
1000918e:	47c1                	li	a5,16
10009190:	953e                	add	a0,a0,a5
10009192:	952e                	add	a0,a0,a1
10009194:	9532                	add	a0,a0,a2
10009196:	8d15                	sub	a0,a0,a3
10009198:	8d19                	sub	a0,a0,a4
1000919a:	40b2                	lw	ra,12(sp)
1000919c:	4422                	lw	s0,8(sp)
1000919e:	0141                	addi	sp,sp,16
100091a0:	8082                	ret

100091a2 <memcpy>:
100091a2:	1141                	addi	sp,sp,-16
100091a4:	c606                	sw	ra,12(sp)
100091a6:	c422                	sw	s0,8(sp)
100091a8:	0800                	addi	s0,sp,16
100091aa:	46c1                	li	a3,16
100091ac:	06d66163          	bltu	a2,a3,1000920e <memcpy+0x6c>
100091b0:	40a006b3          	neg	a3,a0
100091b4:	0036f813          	andi	a6,a3,3
100091b8:	01050333          	add	t1,a0,a6
100091bc:	00657d63          	bgeu	a0,t1,100091d6 <memcpy+0x34>
100091c0:	87c2                	mv	a5,a6
100091c2:	86aa                	mv	a3,a0
100091c4:	872e                	mv	a4,a1
100091c6:	00074883          	lbu	a7,0(a4)
100091ca:	17fd                	addi	a5,a5,-1
100091cc:	01168023          	sb	a7,0(a3)
100091d0:	0685                	addi	a3,a3,1
100091d2:	0705                	addi	a4,a4,1
100091d4:	fbed                	bnez	a5,100091c6 <memcpy+0x24>
100091d6:	95c2                	add	a1,a1,a6
100091d8:	410603b3          	sub	t2,a2,a6
100091dc:	ffc3f793          	andi	a5,t2,-4
100091e0:	0035f713          	andi	a4,a1,3
100091e4:	00f306b3          	add	a3,t1,a5
100091e8:	e721                	bnez	a4,10009230 <memcpy+0x8e>
100091ea:	00d37a63          	bgeu	t1,a3,100091fe <memcpy+0x5c>
100091ee:	872e                	mv	a4,a1
100091f0:	4310                	lw	a2,0(a4)
100091f2:	00c32023          	sw	a2,0(t1)
100091f6:	0311                	addi	t1,t1,4
100091f8:	0711                	addi	a4,a4,4
100091fa:	fed36be3          	bltu	t1,a3,100091f0 <memcpy+0x4e>
100091fe:	95be                	add	a1,a1,a5
10009200:	0033f613          	andi	a2,t2,3
10009204:	00c68733          	add	a4,a3,a2
10009208:	00e6e863          	bltu	a3,a4,10009218 <memcpy+0x76>
1000920c:	a831                	j	10009228 <memcpy+0x86>
1000920e:	86aa                	mv	a3,a0
10009210:	00c50733          	add	a4,a0,a2
10009214:	00e57a63          	bgeu	a0,a4,10009228 <memcpy+0x86>
10009218:	0005c703          	lbu	a4,0(a1)
1000921c:	167d                	addi	a2,a2,-1
1000921e:	00e68023          	sb	a4,0(a3)
10009222:	0685                	addi	a3,a3,1
10009224:	0585                	addi	a1,a1,1
10009226:	fa6d                	bnez	a2,10009218 <memcpy+0x76>
10009228:	40b2                	lw	ra,12(sp)
1000922a:	4422                	lw	s0,8(sp)
1000922c:	0141                	addi	sp,sp,16
1000922e:	8082                	ret
10009230:	fcd377e3          	bgeu	t1,a3,100091fe <memcpy+0x5c>
10009234:	00359613          	slli	a2,a1,0x3
10009238:	ffc5f293          	andi	t0,a1,-4
1000923c:	01867813          	andi	a6,a2,24
10009240:	0002a703          	lw	a4,0(t0)
10009244:	40c00633          	neg	a2,a2
10009248:	01867893          	andi	a7,a2,24
1000924c:	0291                	addi	t0,t0,4
1000924e:	0002a603          	lw	a2,0(t0)
10009252:	01075e33          	srl	t3,a4,a6
10009256:	01161733          	sll	a4,a2,a7
1000925a:	01c76733          	or	a4,a4,t3
1000925e:	00e32023          	sw	a4,0(t1)
10009262:	0311                	addi	t1,t1,4
10009264:	0291                	addi	t0,t0,4
10009266:	8732                	mv	a4,a2
10009268:	fed363e3          	bltu	t1,a3,1000924e <memcpy+0xac>
1000926c:	bf49                	j	100091fe <memcpy+0x5c>

1000926e <memset>:
1000926e:	1141                	addi	sp,sp,-16
10009270:	c606                	sw	ra,12(sp)
10009272:	c422                	sw	s0,8(sp)
10009274:	0800                	addi	s0,sp,16
10009276:	46c1                	li	a3,16
10009278:	06d66263          	bltu	a2,a3,100092dc <memset+0x6e>
1000927c:	40a006b3          	neg	a3,a0
10009280:	0036f813          	andi	a6,a3,3
10009284:	01050733          	add	a4,a0,a6
10009288:	00e57963          	bgeu	a0,a4,1000929a <memset+0x2c>
1000928c:	87c2                	mv	a5,a6
1000928e:	86aa                	mv	a3,a0
10009290:	00b68023          	sb	a1,0(a3)
10009294:	17fd                	addi	a5,a5,-1
10009296:	0685                	addi	a3,a3,1
10009298:	ffe5                	bnez	a5,10009290 <memset+0x22>
1000929a:	41060633          	sub	a2,a2,a6
1000929e:	ffc67693          	andi	a3,a2,-4
100092a2:	96ba                	add	a3,a3,a4
100092a4:	00d77e63          	bgeu	a4,a3,100092c0 <memset+0x52>
100092a8:	0ff5f813          	zext.b	a6,a1
100092ac:	010107b7          	lui	a5,0x1010
100092b0:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc8c4e>
100092b4:	02f807b3          	mul	a5,a6,a5
100092b8:	c31c                	sw	a5,0(a4)
100092ba:	0711                	addi	a4,a4,4
100092bc:	fed76ee3          	bltu	a4,a3,100092b8 <memset+0x4a>
100092c0:	8a0d                	andi	a2,a2,3
100092c2:	00c68733          	add	a4,a3,a2
100092c6:	00e6f763          	bgeu	a3,a4,100092d4 <memset+0x66>
100092ca:	00b68023          	sb	a1,0(a3)
100092ce:	167d                	addi	a2,a2,-1
100092d0:	0685                	addi	a3,a3,1
100092d2:	fe65                	bnez	a2,100092ca <memset+0x5c>
100092d4:	40b2                	lw	ra,12(sp)
100092d6:	4422                	lw	s0,8(sp)
100092d8:	0141                	addi	sp,sp,16
100092da:	8082                	ret
100092dc:	86aa                	mv	a3,a0
100092de:	00c50733          	add	a4,a0,a2
100092e2:	fee564e3          	bltu	a0,a4,100092ca <memset+0x5c>
100092e6:	b7fd                	j	100092d4 <memset+0x66>

100092e8 <compiler_builtins::int::specialized_div_rem::u64_div_rem>:
100092e8:	1141                	addi	sp,sp,-16
100092ea:	c606                	sw	ra,12(sp)
100092ec:	c422                	sw	s0,8(sp)
100092ee:	0800                	addi	s0,sp,16
100092f0:	ced9                	beqz	a3,1000938e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
100092f2:	ef51                	bnez	a4,1000938e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
100092f4:	18060863          	beqz	a2,10009484 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x19c>
100092f8:	18d67e63          	bgeu	a2,a3,10009494 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ac>
100092fc:	0106d893          	srli	a7,a3,0x10
10009300:	00c8b7b3          	sltu	a5,a7,a2
10009304:	0017c813          	xori	a6,a5,1
10009308:	8336                	mv	t1,a3
1000930a:	1ec8fb63          	bgeu	a7,a2,10009500 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x218>
1000930e:	0812                	slli	a6,a6,0x4
10009310:	00835293          	srli	t0,t1,0x8
10009314:	00c2b7b3          	sltu	a5,t0,a2
10009318:	0017c893          	xori	a7,a5,1
1000931c:	1ec2fc63          	bgeu	t0,a2,10009514 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x22c>
10009320:	00389793          	slli	a5,a7,0x3
10009324:	00435893          	srli	a7,t1,0x4
10009328:	0107e833          	or	a6,a5,a6
1000932c:	00c8b7b3          	sltu	a5,a7,a2
10009330:	0017c293          	xori	t0,a5,1
10009334:	1ec8fd63          	bgeu	a7,a2,1000952e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x246>
10009338:	028a                	slli	t0,t0,0x2
1000933a:	00235893          	srli	a7,t1,0x2
1000933e:	00586833          	or	a6,a6,t0
10009342:	00c8b7b3          	sltu	a5,a7,a2
10009346:	0017c293          	xori	t0,a5,1
1000934a:	00c8e363          	bltu	a7,a2,10009350 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
1000934e:	8346                	mv	t1,a7
10009350:	0286                	slli	t0,t0,0x1
10009352:	00135793          	srli	a5,t1,0x1
10009356:	00c7b7b3          	sltu	a5,a5,a2
1000935a:	0017c793          	xori	a5,a5,1
1000935e:	00f2e7b3          	or	a5,t0,a5
10009362:	00f86833          	or	a6,a6,a5
10009366:	1e081163          	bnez	a6,10009548 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x260>
1000936a:	487d                	li	a6,31
1000936c:	fe080313          	addi	t1,a6,-32
10009370:	010698b3          	sll	a7,a3,a6
10009374:	1e035463          	bgez	t1,1000955c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x274>
10009378:	010712b3          	sll	t0,a4,a6
1000937c:	fff84793          	not	a5,a6
10009380:	0016d713          	srli	a4,a3,0x1
10009384:	00f75733          	srl	a4,a4,a5
10009388:	00e2e3b3          	or	t2,t0,a4
1000938c:	aac9                	j	1000955e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x276>
1000938e:	00e60763          	beq	a2,a4,1000939c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xb4>
10009392:	00e637b3          	sltu	a5,a2,a4
10009396:	4281                	li	t0,0
10009398:	c791                	beqz	a5,100093a4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xbc>
1000939a:	a0c5                	j	1000947a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
1000939c:	00d5b7b3          	sltu	a5,a1,a3
100093a0:	4281                	li	t0,0
100093a2:	efe1                	bnez	a5,1000947a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
100093a4:	ca79                	beqz	a2,1000947a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
100093a6:	01065893          	srli	a7,a2,0x10
100093aa:	00e8b7b3          	sltu	a5,a7,a4
100093ae:	0017c813          	xori	a6,a5,1
100093b2:	8332                	mv	t1,a2
100093b4:	10e8f163          	bgeu	a7,a4,100094b6 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ce>
100093b8:	0812                	slli	a6,a6,0x4
100093ba:	00835293          	srli	t0,t1,0x8
100093be:	00e2b7b3          	sltu	a5,t0,a4
100093c2:	0017c893          	xori	a7,a5,1
100093c6:	10e2f263          	bgeu	t0,a4,100094ca <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1e2>
100093ca:	00389793          	slli	a5,a7,0x3
100093ce:	00435893          	srli	a7,t1,0x4
100093d2:	0107e833          	or	a6,a5,a6
100093d6:	00e8b7b3          	sltu	a5,a7,a4
100093da:	0017c293          	xori	t0,a5,1
100093de:	10e8f363          	bgeu	a7,a4,100094e4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1fc>
100093e2:	00229793          	slli	a5,t0,0x2
100093e6:	00235293          	srli	t0,t1,0x2
100093ea:	00f86833          	or	a6,a6,a5
100093ee:	00e2b7b3          	sltu	a5,t0,a4
100093f2:	0017c893          	xori	a7,a5,1
100093f6:	00e2e363          	bltu	t0,a4,100093fc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
100093fa:	8316                	mv	t1,t0
100093fc:	4281                	li	t0,0
100093fe:	0886                	slli	a7,a7,0x1
10009400:	00135793          	srli	a5,t1,0x1
10009404:	00e7b7b3          	sltu	a5,a5,a4
10009408:	0017c793          	xori	a5,a5,1
1000940c:	00f8e8b3          	or	a7,a7,a5
10009410:	0016d313          	srli	t1,a3,0x1
10009414:	011868b3          	or	a7,a6,a7
10009418:	01f8c793          	xori	a5,a7,31
1000941c:	00f35833          	srl	a6,t1,a5
10009420:	011717b3          	sll	a5,a4,a7
10009424:	0107e333          	or	t1,a5,a6
10009428:	4785                	li	a5,1
1000942a:	01179833          	sll	a6,a5,a7
1000942e:	011693b3          	sll	t2,a3,a7
10009432:	a819                	j	10009448 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x160>
10009434:	0013d893          	srli	a7,t2,0x1
10009438:	01f31793          	slli	a5,t1,0x1f
1000943c:	00135313          	srli	t1,t1,0x1
10009440:	00f8e3b3          	or	t2,a7,a5
10009444:	00185813          	srli	a6,a6,0x1
10009448:	0075b8b3          	sltu	a7,a1,t2
1000944c:	406607b3          	sub	a5,a2,t1
10009450:	411788b3          	sub	a7,a5,a7
10009454:	fe08c0e3          	bltz	a7,10009434 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
10009458:	407585b3          	sub	a1,a1,t2
1000945c:	00e88863          	beq	a7,a4,1000946c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x184>
10009460:	00e8b633          	sltu	a2,a7,a4
10009464:	005862b3          	or	t0,a6,t0
10009468:	c619                	beqz	a2,10009476 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x18e>
1000946a:	a819                	j	10009480 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
1000946c:	00d5b633          	sltu	a2,a1,a3
10009470:	005862b3          	or	t0,a6,t0
10009474:	e611                	bnez	a2,10009480 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10009476:	8646                	mv	a2,a7
10009478:	bf75                	j	10009434 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
1000947a:	8816                	mv	a6,t0
1000947c:	88b2                	mv	a7,a2
1000947e:	aa15                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009480:	4801                	li	a6,0
10009482:	aa05                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009484:	4801                	li	a6,0
10009486:	4881                	li	a7,0
10009488:	02d5d2b3          	divu	t0,a1,a3
1000948c:	02d28633          	mul	a2,t0,a3
10009490:	8d91                	sub	a1,a1,a2
10009492:	a205                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009494:	12d61a63          	bne	a2,a3,100095c8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2e0>
10009498:	4881                	li	a7,0
1000949a:	02c5d6b3          	divu	a3,a1,a2
1000949e:	02c68633          	mul	a2,a3,a2
100094a2:	00d03833          	snez	a6,a3
100094a6:	16fd                	addi	a3,a3,-1
100094a8:	8d91                	sub	a1,a1,a2
100094aa:	00168293          	addi	t0,a3,1
100094ae:	0012b613          	seqz	a2,t0
100094b2:	9832                	add	a6,a6,a2
100094b4:	a8fd                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
100094b6:	8346                	mv	t1,a7
100094b8:	0812                	slli	a6,a6,0x4
100094ba:	0088d293          	srli	t0,a7,0x8
100094be:	00e2b7b3          	sltu	a5,t0,a4
100094c2:	0017c893          	xori	a7,a5,1
100094c6:	f0e2e2e3          	bltu	t0,a4,100093ca <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xe2>
100094ca:	8316                	mv	t1,t0
100094cc:	00389793          	slli	a5,a7,0x3
100094d0:	0042d893          	srli	a7,t0,0x4
100094d4:	0107e833          	or	a6,a5,a6
100094d8:	00e8b7b3          	sltu	a5,a7,a4
100094dc:	0017c293          	xori	t0,a5,1
100094e0:	f0e8e1e3          	bltu	a7,a4,100093e2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xfa>
100094e4:	8346                	mv	t1,a7
100094e6:	00229793          	slli	a5,t0,0x2
100094ea:	0028d293          	srli	t0,a7,0x2
100094ee:	00f86833          	or	a6,a6,a5
100094f2:	00e2b7b3          	sltu	a5,t0,a4
100094f6:	0017c893          	xori	a7,a5,1
100094fa:	f0e2f0e3          	bgeu	t0,a4,100093fa <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x112>
100094fe:	bdfd                	j	100093fc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
10009500:	8346                	mv	t1,a7
10009502:	0812                	slli	a6,a6,0x4
10009504:	0088d293          	srli	t0,a7,0x8
10009508:	00c2b7b3          	sltu	a5,t0,a2
1000950c:	0017c893          	xori	a7,a5,1
10009510:	e0c2e8e3          	bltu	t0,a2,10009320 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x38>
10009514:	8316                	mv	t1,t0
10009516:	00389793          	slli	a5,a7,0x3
1000951a:	0042d893          	srli	a7,t0,0x4
1000951e:	0107e833          	or	a6,a5,a6
10009522:	00c8b7b3          	sltu	a5,a7,a2
10009526:	0017c293          	xori	t0,a5,1
1000952a:	e0c8e7e3          	bltu	a7,a2,10009338 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x50>
1000952e:	8346                	mv	t1,a7
10009530:	028a                	slli	t0,t0,0x2
10009532:	0028d893          	srli	a7,a7,0x2
10009536:	00586833          	or	a6,a6,t0
1000953a:	00c8b7b3          	sltu	a5,a7,a2
1000953e:	0017c293          	xori	t0,a5,1
10009542:	e0c8f6e3          	bgeu	a7,a2,1000934e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x66>
10009546:	b529                	j	10009350 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
10009548:	02000793          	li	a5,32
1000954c:	41078833          	sub	a6,a5,a6
10009550:	fe080313          	addi	t1,a6,-32
10009554:	010698b3          	sll	a7,a3,a6
10009558:	e20340e3          	bltz	t1,10009378 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x90>
1000955c:	83c6                	mv	t2,a7
1000955e:	4281                	li	t0,0
10009560:	41f35713          	srai	a4,t1,0x1f
10009564:	011778b3          	and	a7,a4,a7
10009568:	4785                	li	a5,1
1000956a:	01079833          	sll	a6,a5,a6
1000956e:	a819                	j	10009584 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x29c>
10009570:	0018d713          	srli	a4,a7,0x1
10009574:	01f39793          	slli	a5,t2,0x1f
10009578:	0013d393          	srli	t2,t2,0x1
1000957c:	00f768b3          	or	a7,a4,a5
10009580:	00185813          	srli	a6,a6,0x1
10009584:	0115b733          	sltu	a4,a1,a7
10009588:	407607b3          	sub	a5,a2,t2
1000958c:	8f99                	sub	a5,a5,a4
1000958e:	fe07c1e3          	bltz	a5,10009570 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
10009592:	411585b3          	sub	a1,a1,a7
10009596:	005862b3          	or	t0,a6,t0
1000959a:	c399                	beqz	a5,100095a0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2b8>
1000959c:	863e                	mv	a2,a5
1000959e:	bfc9                	j	10009570 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
100095a0:	4801                	li	a6,0
100095a2:	4881                	li	a7,0
100095a4:	02d5d633          	divu	a2,a1,a3
100095a8:	02d606b3          	mul	a3,a2,a3
100095ac:	8d95                	sub	a1,a1,a3
100095ae:	005662b3          	or	t0,a2,t0
100095b2:	00552023          	sw	t0,0(a0)
100095b6:	01052223          	sw	a6,4(a0)
100095ba:	c50c                	sw	a1,8(a0)
100095bc:	01152623          	sw	a7,12(a0)
100095c0:	40b2                	lw	ra,12(sp)
100095c2:	4422                	lw	s0,8(sp)
100095c4:	0141                	addi	sp,sp,16
100095c6:	8082                	ret
100095c8:	0106d293          	srli	t0,a3,0x10
100095cc:	02d65833          	divu	a6,a2,a3
100095d0:	02d807b3          	mul	a5,a6,a3
100095d4:	40f608b3          	sub	a7,a2,a5
100095d8:	02029e63          	bnez	t0,10009614 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x32c>
100095dc:	0105d613          	srli	a2,a1,0x10
100095e0:	08c2                	slli	a7,a7,0x10
100095e2:	05c2                	slli	a1,a1,0x10
100095e4:	00c8e733          	or	a4,a7,a2
100095e8:	81c1                	srli	a1,a1,0x10
100095ea:	02d75733          	divu	a4,a4,a3
100095ee:	02d707b3          	mul	a5,a4,a3
100095f2:	8e1d                	sub	a2,a2,a5
100095f4:	01071793          	slli	a5,a4,0x10
100095f8:	8341                	srli	a4,a4,0x10
100095fa:	01076833          	or	a6,a4,a6
100095fe:	0642                	slli	a2,a2,0x10
10009600:	8dd1                	or	a1,a1,a2
10009602:	02d5d633          	divu	a2,a1,a3
10009606:	02d606b3          	mul	a3,a2,a3
1000960a:	8d95                	sub	a1,a1,a3
1000960c:	00c7e2b3          	or	t0,a5,a2
10009610:	4881                	li	a7,0
10009612:	b745                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009614:	00e88563          	beq	a7,a4,1000961e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x336>
10009618:	00e8b633          	sltu	a2,a7,a4
1000961c:	a019                	j	10009622 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x33a>
1000961e:	00d5b633          	sltu	a2,a1,a3
10009622:	c219                	beqz	a2,10009628 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x340>
10009624:	4281                	li	t0,0
10009626:	b771                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10009628:	4301                	li	t1,0
1000962a:	0016d613          	srli	a2,a3,0x1
1000962e:	077e                	slli	a4,a4,0x1f
10009630:	01f69393          	slli	t2,a3,0x1f
10009634:	8f51                	or	a4,a4,a2
10009636:	800002b7          	lui	t0,0x80000
1000963a:	a811                	j	1000964e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x366>
1000963c:	0013d613          	srli	a2,t2,0x1
10009640:	01f71793          	slli	a5,a4,0x1f
10009644:	8305                	srli	a4,a4,0x1
10009646:	00f663b3          	or	t2,a2,a5
1000964a:	0012d293          	srli	t0,t0,0x1
1000964e:	0075b7b3          	sltu	a5,a1,t2
10009652:	40e88633          	sub	a2,a7,a4
10009656:	8e1d                	sub	a2,a2,a5
10009658:	fe0642e3          	bltz	a2,1000963c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
1000965c:	407585b3          	sub	a1,a1,t2
10009660:	0062e333          	or	t1,t0,t1
10009664:	c219                	beqz	a2,1000966a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x382>
10009666:	88b2                	mv	a7,a2
10009668:	bfd1                	j	1000963c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
1000966a:	4881                	li	a7,0
1000966c:	02d5d633          	divu	a2,a1,a3
10009670:	02d606b3          	mul	a3,a2,a3
10009674:	8d95                	sub	a1,a1,a3
10009676:	006662b3          	or	t0,a2,t1
1000967a:	bf25                	j	100095b2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>

1000967c <__udivdi3>:
1000967c:	1101                	addi	sp,sp,-32
1000967e:	ce06                	sw	ra,28(sp)
10009680:	cc22                	sw	s0,24(sp)
10009682:	1000                	addi	s0,sp,32
10009684:	8736                	mv	a4,a3
10009686:	86b2                	mv	a3,a2
10009688:	862e                	mv	a2,a1
1000968a:	85aa                	mv	a1,a0
1000968c:	fe840513          	addi	a0,s0,-24
10009690:	00000097          	auipc	ra,0x0
10009694:	c58080e7          	jalr	-936(ra) # 100092e8 <compiler_builtins::int::specialized_div_rem::u64_div_rem>
10009698:	fe842503          	lw	a0,-24(s0)
1000969c:	fec42583          	lw	a1,-20(s0)
100096a0:	40f2                	lw	ra,28(sp)
100096a2:	4462                	lw	s0,24(sp)
100096a4:	6105                	addi	sp,sp,32
100096a6:	8082                	ret

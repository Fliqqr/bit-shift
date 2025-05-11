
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
10000018:	c4428293          	addi	t0,t0,-956 # 10000c58 <_pre_init_trap>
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
10000090:	0000c197          	auipc	gp,0xc
10000094:	3b018193          	addi	gp,gp,944 # 1000c440 <__global_pointer$>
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
100000fc:	b4828293          	addi	t0,t0,-1208 # 1000bc40 <pullNextTime>

10000100 <.Lpcrel_hi4>:
10000100:	0000c517          	auipc	a0,0xc
10000104:	be050513          	addi	a0,a0,-1056 # 1000bce0 <shift_test::checkpoint::ERROR>

10000108 <.Lpcrel_hi5>:
10000108:	0000c317          	auipc	t1,0xc
1000010c:	b3830313          	addi	t1,t1,-1224 # 1000bc40 <pullNextTime>
10000110:	04a2f263          	bgeu	t0,a0,10000154 <_mp_hook+0xc>
10000114:	00032383          	lw	t2,0(t1)
10000118:	00430313          	addi	t1,t1,4
1000011c:	0072a023          	sw	t2,0(t0)
10000120:	00428293          	addi	t0,t0,4
10000124:	fea2e8e3          	bltu	t0,a0,10000114 <.Lpcrel_hi5+0xc>
10000128:	00001097          	auipc	ra,0x1
1000012c:	b18080e7          	jalr	-1256(ra) # 10000c40 <_setup_interrupts>
10000130:	00012503          	lw	a0,0(sp)
10000134:	00412583          	lw	a1,4(sp)
10000138:	00812603          	lw	a2,8(sp)
1000013c:	01010113          	addi	sp,sp,16
10000140:	4540006f          	j	10000594 <main>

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
10000174:	2e50006f          	j	10000c58 <_pre_init_trap>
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
1000021c:	00004097          	auipc	ra,0x4
10000220:	52e080e7          	jalr	1326(ra) # 1000474a <riscv::register::mcause::read>
10000224:	d02a                	sw	a0,32(sp)
10000226:	5502                	lw	a0,32(sp)
10000228:	cc2a                	sw	a0,24(sp)
1000022a:	0828                	addi	a0,sp,24
1000022c:	00004097          	auipc	ra,0x4
10000230:	5b4080e7          	jalr	1460(ra) # 100047e0 <riscv::register::mcause::Mcause::cause>
10000234:	c82a                	sw	a0,16(sp)
10000236:	ca2e                	sw	a1,20(sp)
10000238:	4542                	lw	a0,16(sp)
1000023a:	e909                	bnez	a0,1000024c <_start_trap_rust+0x38>
1000023c:	a009                	j	1000023e <_start_trap_rust+0x2a>
        #[cfg(not(feature = "v-trap"))]
        xcause::Trap::Interrupt(code) => _dispatch_core_interrupt(code),
1000023e:	4552                	lw	a0,20(sp)
10000240:	d22a                	sw	a0,36(sp)
10000242:	00004097          	auipc	ra,0x4
10000246:	3e4080e7          	jalr	996(ra) # 10004626 <_dispatch_core_interrupt>
1000024a:	a809                	j	1000025c <_start_trap_rust+0x48>
1000024c:	4532                	lw	a0,12(sp)
        #[cfg(feature = "v-trap")]
        xcause::Trap::Interrupt(_) => DefaultHandler(),
        xcause::Trap::Exception(code) => _dispatch_exception(&*trap_frame, code),
1000024e:	45d2                	lw	a1,20(sp)
10000250:	d42e                	sw	a1,40(sp)
10000252:	00004097          	auipc	ra,0x4
10000256:	4ac080e7          	jalr	1196(ra) # 100046fe <_dispatch_exception>
1000025a:	a009                	j	1000025c <_start_trap_rust+0x48>
    }
}
1000025c:	50b2                	lw	ra,44(sp)
1000025e:	6145                	addi	sp,sp,48
10000260:	8082                	ret

10000262 <abort>:
10000262:	0000006f          	j	10000262 <abort>

10000266 <alloc::string::String::as_str>:
    #[inline]
    #[must_use]
    #[stable(feature = "string_as_str", since = "1.7.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "string_as_str")]
    #[rustc_const_unstable(feature = "const_vec_string_slice", issue = "129041")]
    pub const fn as_str(&self) -> &str {
10000266:	7179                	addi	sp,sp,-48
10000268:	d606                	sw	ra,44(sp)
1000026a:	ca2a                	sw	a0,20(sp)
        // SAFETY: String contents are stipulated to be valid UTF-8, invalid contents are an error
        // at construction.
        unsafe { str::from_utf8_unchecked(self.vec.as_slice()) }
1000026c:	cc2a                	sw	a0,24(sp)
        self.non_null::<T>().as_ptr()
    }

    #[inline]
    const fn non_null<T>(&self) -> NonNull<T> {
        self.ptr.cast().as_non_null_ptr()
1000026e:	414c                	lw	a1,4(a0)
10000270:	c62e                	sw	a1,12(sp)
    #[rustc_as_ptr]
    #[inline]
    pub const fn as_ptr(&self) -> *const T {
        // We shadow the slice method of the same name to avoid going through
        // `deref`, which creates an intermediate reference.
        self.buf.ptr()
10000272:	ce2e                	sw	a1,28(sp)
        unsafe { slice::from_raw_parts(self.as_ptr(), self.len) }
10000274:	4508                	lw	a0,8(a0)
10000276:	c82a                	sw	a0,16(sp)
10000278:	d02a                	sw	a0,32(sp)
                        "\n\nThis indicates a bug in the program. \
                        This Undefined Behavior check is optional, and cannot be relied on for safety."));
                }
            }

            if ::core::ub_checks::$kind() {
1000027a:	a009                	j	1000027c <alloc::string::String::as_str+0x16>
1000027c:	46c2                	lw	a3,16(sp)
1000027e:	4532                	lw	a0,12(sp)
10000280:	4605                	li	a2,1
                precondition_check($($arg,)*);
10000282:	85b2                	mv	a1,a2
10000284:	00001097          	auipc	ra,0x1
10000288:	f2a080e7          	jalr	-214(ra) # 100011ae <core::slice::raw::from_raw_parts::precondition_check>
            if ::core::ub_checks::$kind() {
1000028c:	a009                	j	1000028e <alloc::string::String::as_str+0x28>
1000028e:	45c2                	lw	a1,16(sp)
10000290:	4532                	lw	a0,12(sp)
#[inline]
pub const fn from_raw_parts<T: ?Sized>(
    data_pointer: *const impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *const T {
    aggregate_raw_ptr(data_pointer, metadata)
10000292:	d22a                	sw	a0,36(sp)
10000294:	d42e                	sw	a1,40(sp)
    }
10000296:	50b2                	lw	ra,44(sp)
10000298:	6145                	addi	sp,sp,48
1000029a:	8082                	ret

1000029c <<alloc::string::String as core::ops::deref::Deref>::deref>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ops::Deref for String {
    type Target = str;

    #[inline]
    fn deref(&self) -> &str {
1000029c:	1141                	addi	sp,sp,-16
1000029e:	c606                	sw	ra,12(sp)
100002a0:	c42a                	sw	a0,8(sp)
        self.as_str()
100002a2:	00000097          	auipc	ra,0x0
100002a6:	fc4080e7          	jalr	-60(ra) # 10000266 <alloc::string::String::as_str>
    }
100002aa:	40b2                	lw	ra,12(sp)
100002ac:	0141                	addi	sp,sp,16
100002ae:	8082                	ret

100002b0 <freertos_rust::task::TaskBuilder::start>:
        self.task_priority = priority;
        self
    }

    /// Start a new task that can't return a value.
    pub fn start<F>(&self, func: F) -> Result<Task, FreeRtosError>
100002b0:	1101                	addi	sp,sp,-32
100002b2:	ce06                	sw	ra,28(sp)
100002b4:	c42e                	sw	a1,8(sp)
100002b6:	85aa                	mv	a1,a0
100002b8:	4522                	lw	a0,8(sp)
100002ba:	c62e                	sw	a1,12(sp)
100002bc:	ca2a                	sw	a0,20(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        Task::spawn(
            &self.task_name,
100002be:	00000097          	auipc	ra,0x0
100002c2:	fde080e7          	jalr	-34(ra) # 1000029c <<alloc::string::String as core::ops::deref::Deref>::deref>
100002c6:	4722                	lw	a4,8(sp)
100002c8:	862a                	mv	a2,a0
100002ca:	4532                	lw	a0,12(sp)
100002cc:	c832                	sw	a2,16(sp)
100002ce:	862e                	mv	a2,a1
100002d0:	45c2                	lw	a1,16(sp)
            self.task_stack_size,
100002d2:	00c75683          	lhu	a3,12(a4)
            self.task_priority,
100002d6:	00e74703          	lbu	a4,14(a4)
        Task::spawn(
100002da:	00000097          	auipc	ra,0x0
100002de:	00e080e7          	jalr	14(ra) # 100002e8 <freertos_rust::task::Task::spawn>
            func,
        )
    }
100002e2:	40f2                	lw	ra,28(sp)
100002e4:	6105                	addi	sp,sp,32
100002e6:	8082                	ret

100002e8 <freertos_rust::task::Task::spawn>:
        }

        Ok(Task { task_handle })
    }

    fn spawn<F>(
100002e8:	7179                	addi	sp,sp,-48
100002ea:	d606                	sw	ra,44(sp)
100002ec:	cc3a                	sw	a4,24(sp)
100002ee:	ca36                	sw	a3,20(sp)
100002f0:	c832                	sw	a2,16(sp)
100002f2:	c62e                	sw	a1,12(sp)
100002f4:	ce2a                	sw	a0,28(sp)
100002f6:	d02e                	sw	a1,32(sp)
100002f8:	d232                	sw	a2,36(sp)
100002fa:	02d11423          	sh	a3,40(sp)
100002fe:	02e10523          	sb	a4,42(sp)
10000302:	4501                	li	a0,0
10000304:	4585                	li	a1,1
    #[stable(feature = "rust1", since = "1.0.0")]
    #[must_use]
    #[rustc_diagnostic_item = "box_new"]
    #[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
    pub fn new(x: T) -> Self {
        return box_new(x);
10000306:	00001097          	auipc	ra,0x1
1000030a:	b32080e7          	jalr	-1230(ra) # 10000e38 <alloc::alloc::exchange_malloc>
1000030e:	46b2                	lw	a3,12(sp)
10000310:	4742                	lw	a4,16(sp)
10000312:	47d2                	lw	a5,20(sp)
10000314:	4862                	lw	a6,24(sp)
10000316:	85aa                	mv	a1,a0
10000318:	4572                	lw	a0,28(sp)
    where
        F: FnOnce(Task) -> (),
        F: Send + 'static,
    {
        unsafe {
            return Task::spawn_inner(Box::new(f), name, stack_size, priority);
1000031a:	10009637          	lui	a2,0x10009
1000031e:	b6860613          	addi	a2,a2,-1176 # 10008b68 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0>
10000322:	00005097          	auipc	ra,0x5
10000326:	050080e7          	jalr	80(ra) # 10005372 <freertos_rust::task::Task::spawn_inner>
        }
    }
1000032a:	50b2                	lw	ra,44(sp)
1000032c:	6145                	addi	sp,sp,48
1000032e:	8082                	ret

10000330 <alloc::fmt::format>:
/// [`format!`]: crate::format
#[cfg(not(no_global_oom_handling))]
#[must_use]
#[stable(feature = "rust1", since = "1.0.0")]
#[inline]
pub fn format(args: Arguments<'_>) -> string::String {
10000330:	711d                	addi	sp,sp,-96
10000332:	ce86                	sw	ra,92(sp)
10000334:	c42e                	sw	a1,8(sp)
10000336:	c62a                	sw	a0,12(sp)
            .write_fmt(args)
            .expect("a formatting trait implementation returned an error when the underlying stream did not");
        output
    }

    args.as_str().map_or_else(|| format_inner(args), crate::borrow::ToOwned::to_owned)
10000338:	c4ae                	sw	a1,72(sp)
    #[stable(feature = "fmt_as_str", since = "1.52.0")]
    #[rustc_const_stable(feature = "const_arguments_as_str", since = "1.84.0")]
    #[must_use]
    #[inline]
    pub const fn as_str(&self) -> Option<&'static str> {
        match (self.pieces, self.args) {
1000033a:	4188                	lw	a0,0(a1)
1000033c:	c82a                	sw	a0,16(sp)
1000033e:	41c8                	lw	a0,4(a1)
10000340:	ca2a                	sw	a0,20(sp)
10000342:	45cc                	lw	a1,12(a1)
10000344:	cc2e                	sw	a1,24(sp)
            ([], []) => Some(""),
10000346:	e509                	bnez	a0,10000350 <alloc::fmt::format+0x20>
10000348:	a009                	j	1000034a <alloc::fmt::format+0x1a>
1000034a:	4562                	lw	a0,24(sp)
1000034c:	c519                	beqz	a0,1000035a <alloc::fmt::format+0x2a>
1000034e:	a839                	j	1000036c <alloc::fmt::format+0x3c>
10000350:	4552                	lw	a0,20(sp)
10000352:	4585                	li	a1,1
            ([s], []) => Some(s),
10000354:	06b50963          	beq	a0,a1,100003c6 <alloc::fmt::format+0x96>
10000358:	a811                	j	1000036c <alloc::fmt::format+0x3c>
1000035a:	4522                	lw	a0,8(sp)
1000035c:	4585                	li	a1,1
            ([], []) => Some(""),
1000035e:	ce2e                	sw	a1,28(sp)
10000360:	4581                	li	a1,0
10000362:	d02e                	sw	a1,32(sp)
10000364:	d22a                	sw	a0,36(sp)
10000366:	5512                	lw	a0,36(sp)
10000368:	c0aa                	sw	a0,64(sp)
    pub fn map_or_else<U, D, F>(self, default: D, f: F) -> U
    where
        D: FnOnce() -> U,
        F: FnOnce(T) -> U,
    {
        match self {
1000036a:	a0a1                	j	100003b2 <alloc::fmt::format+0x82>
1000036c:	4532                	lw	a0,12(sp)
1000036e:	45a2                	lw	a1,8(sp)
            _ => None,
10000370:	10009637          	lui	a2,0x10009
10000374:	b7862683          	lw	a3,-1160(a2) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10000378:	b7860613          	addi	a2,a2,-1160
1000037c:	4250                	lw	a2,4(a2)
1000037e:	ce36                	sw	a3,28(sp)
10000380:	d032                	sw	a2,32(sp)
10000382:	d22e                	sw	a1,36(sp)
10000384:	5592                	lw	a1,36(sp)
10000386:	c0ae                	sw	a1,64(sp)
            Some(t) => f(t),
            None => default(),
10000388:	5592                	lw	a1,36(sp)
1000038a:	ccae                	sw	a1,88(sp)
1000038c:	5592                	lw	a1,36(sp)
1000038e:	49d0                	lw	a2,20(a1)
10000390:	de32                	sw	a2,60(sp)
10000392:	4990                	lw	a2,16(a1)
10000394:	dc32                	sw	a2,56(sp)
10000396:	45d0                	lw	a2,12(a1)
10000398:	da32                	sw	a2,52(sp)
1000039a:	4590                	lw	a2,8(a1)
1000039c:	d832                	sw	a2,48(sp)
1000039e:	41d0                	lw	a2,4(a1)
100003a0:	d632                	sw	a2,44(sp)
100003a2:	418c                	lw	a1,0(a1)
100003a4:	d42e                	sw	a1,40(sp)
100003a6:	102c                	addi	a1,sp,40
100003a8:	00006097          	auipc	ra,0x6
100003ac:	a60080e7          	jalr	-1440(ra) # 10005e08 <alloc::fmt::format::format_inner>
        }
    }
100003b0:	a80d                	j	100003e2 <alloc::fmt::format+0xb2>
100003b2:	4532                	lw	a0,12(sp)
            Some(t) => f(t),
100003b4:	45f2                	lw	a1,28(sp)
100003b6:	5602                	lw	a2,32(sp)
100003b8:	c8ae                	sw	a1,80(sp)
100003ba:	cab2                	sw	a2,84(sp)
100003bc:	00001097          	auipc	ra,0x1
100003c0:	856080e7          	jalr	-1962(ra) # 10000c12 <core::ops::function::FnOnce::call_once>
    }
100003c4:	a839                	j	100003e2 <alloc::fmt::format+0xb2>
100003c6:	4562                	lw	a0,24(sp)
            ([s], []) => Some(s),
100003c8:	f155                	bnez	a0,1000036c <alloc::fmt::format+0x3c>
100003ca:	a009                	j	100003cc <alloc::fmt::format+0x9c>
100003cc:	4522                	lw	a0,8(sp)
100003ce:	45c2                	lw	a1,16(sp)
100003d0:	c6ae                	sw	a1,76(sp)
100003d2:	4190                	lw	a2,0(a1)
100003d4:	41cc                	lw	a1,4(a1)
100003d6:	ce32                	sw	a2,28(sp)
100003d8:	d02e                	sw	a1,32(sp)
100003da:	d22a                	sw	a0,36(sp)
100003dc:	5512                	lw	a0,36(sp)
100003de:	c0aa                	sw	a0,64(sp)
        match self {
100003e0:	bfc9                	j	100003b2 <alloc::fmt::format+0x82>
}
100003e2:	40f6                	lw	ra,92(sp)
100003e4:	6125                	addi	sp,sp,96
100003e6:	8082                	ret

100003e8 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
#[stable(feature = "rust1", since = "1.0.0")]
impl<A: Step> Iterator for ops::Range<A> {
    type Item = A;

    #[inline]
    fn next(&mut self) -> Option<A> {
100003e8:	1141                	addi	sp,sp,-16
100003ea:	c606                	sw	ra,12(sp)
100003ec:	c42a                	sw	a0,8(sp)
        self.spec_next()
100003ee:	00000097          	auipc	ra,0x0
100003f2:	01c080e7          	jalr	28(ra) # 1000040a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
    }
100003f6:	40b2                	lw	ra,12(sp)
100003f8:	0141                	addi	sp,sp,16
100003fa:	8082                	ret

100003fc <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
impl<I: Iterator> IntoIterator for I {
    type Item = I::Item;
    type IntoIter = I;

    #[inline]
    fn into_iter(self) -> I {
100003fc:	1141                	addi	sp,sp,-16
100003fe:	00a10723          	sb	a0,14(sp)
10000402:	00b107a3          	sb	a1,15(sp)
        self
    }
10000406:	0141                	addi	sp,sp,16
10000408:	8082                	ret

1000040a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
    fn spec_next(&mut self) -> Option<T> {
1000040a:	7179                	addi	sp,sp,-48
1000040c:	d606                	sw	ra,44(sp)
1000040e:	85aa                	mv	a1,a0
10000410:	ca2e                	sw	a1,20(sp)
10000412:	ce2e                	sw	a1,28(sp)
        if self.start < self.end {
10000414:	00158513          	addi	a0,a1,1
10000418:	d22e                	sw	a1,36(sp)
1000041a:	d42a                	sw	a0,40(sp)
                #[inline]
                fn partial_cmp(&self, other: &$t) -> Option<Ordering> {
                    Some(crate::intrinsics::three_way_compare(*self, *other))
                }
                #[inline(always)]
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
1000041c:	0005c503          	lbu	a0,0(a1)
10000420:	0015c583          	lbu	a1,1(a1)
10000424:	00b56763          	bltu	a0,a1,10000432 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x28>
10000428:	a009                	j	1000042a <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x20>
1000042a:	4501                	li	a0,0
            None
1000042c:	00a10d23          	sb	a0,26(sp)
        if self.start < self.end {
10000430:	a805                	j	10000460 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x56>
10000432:	4552                	lw	a0,20(sp)
            let old = self.start;
10000434:	00054503          	lbu	a0,0(a0)
10000438:	c62a                	sw	a0,12(sp)
1000043a:	02a101a3          	sb	a0,35(sp)
1000043e:	4585                	li	a1,1
10000440:	c82e                	sw	a1,16(sp)
            self.start = unsafe { Step::forward_unchecked(old, 1) };
10000442:	00000097          	auipc	ra,0x0
10000446:	02c080e7          	jalr	44(ra) # 1000046e <<u8 as core::iter::range::Step>::forward_unchecked>
1000044a:	46d2                	lw	a3,20(sp)
1000044c:	45b2                	lw	a1,12(sp)
1000044e:	862a                	mv	a2,a0
10000450:	4542                	lw	a0,16(sp)
10000452:	00c68023          	sb	a2,0(a3)
            Some(old)
10000456:	00b10da3          	sb	a1,27(sp)
1000045a:	00a10d23          	sb	a0,26(sp)
        if self.start < self.end {
1000045e:	a009                	j	10000460 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x56>
    }
10000460:	01a14503          	lbu	a0,26(sp)
10000464:	01b14583          	lbu	a1,27(sp)
10000468:	50b2                	lw	ra,44(sp)
1000046a:	6145                	addi	sp,sp,48
1000046c:	8082                	ret

1000046e <<u8 as core::iter::range::Step>::forward_unchecked>:
        unsafe fn forward_unchecked(start: Self, n: usize) -> Self {
1000046e:	1101                	addi	sp,sp,-32
10000470:	ce06                	sw	ra,28(sp)
10000472:	862a                	mv	a2,a0
10000474:	c432                	sw	a2,8(sp)
10000476:	00a109a3          	sb	a0,19(sp)
1000047a:	ca2e                	sw	a1,20(sp)
            unsafe { start.unchecked_add(n as Self) }
1000047c:	852e                	mv	a0,a1
1000047e:	c62a                	sw	a0,12(sp)
10000480:	00b10da3          	sb	a1,27(sp)
10000484:	a009                	j	10000486 <<u8 as core::iter::range::Step>::forward_unchecked+0x18>
10000486:	45b2                	lw	a1,12(sp)
10000488:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
1000048a:	0ff57513          	zext.b	a0,a0
1000048e:	0ff5f593          	zext.b	a1,a1
10000492:	00000097          	auipc	ra,0x0
10000496:	620080e7          	jalr	1568(ra) # 10000ab2 <core::num::<impl u8>::unchecked_add::precondition_check>
1000049a:	a009                	j	1000049c <<u8 as core::iter::range::Step>::forward_unchecked+0x2e>
1000049c:	4522                	lw	a0,8(sp)
1000049e:	45b2                	lw	a1,12(sp)
                ) => !lhs.overflowing_add(rhs).1,
            );

            // SAFETY: this is guaranteed to be safe by the caller.
            unsafe {
                intrinsics::unchecked_add(self, rhs)
100004a0:	952e                	add	a0,a0,a1
        }
100004a2:	40f2                	lw	ra,28(sp)
100004a4:	6105                	addi	sp,sp,32
100004a6:	8082                	ret

100004a8 <rust_begin_unwind>:
};
use vars::{copy_commit::CopyCommit, safe_mutable::SafeMut};
use version_dispatch::VersionDispatch;

#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
100004a8:	1141                	addi	sp,sp,-16
100004aa:	c62a                	sw	a0,12(sp)
    unsafe { return_to_checkpoint("panic") }
100004ac:	10009537          	lui	a0,0x10009
100004b0:	b9150513          	addi	a0,a0,-1135 # 10008b91 <.Lanon.316445ad640185183fda10fe3239fa4d.1>
100004b4:	4595                	li	a1,5
100004b6:	00001097          	auipc	ra,0x1
100004ba:	84a080e7          	jalr	-1974(ra) # 10000d00 <shift_test::checkpoint::return_to_checkpoint>

100004be <__rust_alloc>:
}

#[global_allocator]
static GLOBAL: FreeRtosAllocator = FreeRtosAllocator;
100004be:	1141                	addi	sp,sp,-16
100004c0:	c606                	sw	ra,12(sp)
100004c2:	c22a                	sw	a0,4(sp)
100004c4:	c42e                	sw	a1,8(sp)
100004c6:	00001097          	auipc	ra,0x1
100004ca:	e10080e7          	jalr	-496(ra) # 100012d6 <core::alloc::layout::Layout::from_size_align_unchecked>
100004ce:	c02a                	sw	a0,0(sp)
100004d0:	862e                	mv	a2,a1
100004d2:	4582                	lw	a1,0(sp)
100004d4:	10009537          	lui	a0,0x10009
100004d8:	b9650513          	addi	a0,a0,-1130 # 10008b96 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
100004dc:	00005097          	auipc	ra,0x5
100004e0:	51e080e7          	jalr	1310(ra) # 100059fa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100004e4:	40b2                	lw	ra,12(sp)
100004e6:	0141                	addi	sp,sp,16
100004e8:	8082                	ret

100004ea <__rust_dealloc>:
100004ea:	1101                	addi	sp,sp,-32
100004ec:	ce06                	sw	ra,28(sp)
100004ee:	c232                	sw	a2,4(sp)
100004f0:	862e                	mv	a2,a1
100004f2:	4592                	lw	a1,4(sp)
100004f4:	c432                	sw	a2,8(sp)
100004f6:	862a                	mv	a2,a0
100004f8:	4522                	lw	a0,8(sp)
100004fa:	c632                	sw	a2,12(sp)
100004fc:	c832                	sw	a2,16(sp)
100004fe:	ca2a                	sw	a0,20(sp)
10000500:	cc2e                	sw	a1,24(sp)
10000502:	00001097          	auipc	ra,0x1
10000506:	dd4080e7          	jalr	-556(ra) # 100012d6 <core::alloc::layout::Layout::from_size_align_unchecked>
1000050a:	862a                	mv	a2,a0
1000050c:	86ae                	mv	a3,a1
1000050e:	45b2                	lw	a1,12(sp)
10000510:	10009537          	lui	a0,0x10009
10000514:	b9650513          	addi	a0,a0,-1130 # 10008b96 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000518:	00005097          	auipc	ra,0x5
1000051c:	506080e7          	jalr	1286(ra) # 10005a1e <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000520:	40f2                	lw	ra,28(sp)
10000522:	6105                	addi	sp,sp,32
10000524:	8082                	ret

10000526 <__rust_realloc>:
10000526:	7179                	addi	sp,sp,-48
10000528:	d606                	sw	ra,44(sp)
1000052a:	ca36                	sw	a3,20(sp)
1000052c:	c632                	sw	a2,12(sp)
1000052e:	862e                	mv	a2,a1
10000530:	45b2                	lw	a1,12(sp)
10000532:	c832                	sw	a2,16(sp)
10000534:	862a                	mv	a2,a0
10000536:	4542                	lw	a0,16(sp)
10000538:	cc32                	sw	a2,24(sp)
1000053a:	ce32                	sw	a2,28(sp)
1000053c:	d02a                	sw	a0,32(sp)
1000053e:	d22e                	sw	a1,36(sp)
10000540:	d436                	sw	a3,40(sp)
10000542:	00001097          	auipc	ra,0x1
10000546:	d94080e7          	jalr	-620(ra) # 100012d6 <core::alloc::layout::Layout::from_size_align_unchecked>
1000054a:	4752                	lw	a4,20(sp)
1000054c:	862a                	mv	a2,a0
1000054e:	86ae                	mv	a3,a1
10000550:	45e2                	lw	a1,24(sp)
10000552:	10009537          	lui	a0,0x10009
10000556:	b9650513          	addi	a0,a0,-1130 # 10008b96 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
1000055a:	00000097          	auipc	ra,0x0
1000055e:	5e6080e7          	jalr	1510(ra) # 10000b40 <core::alloc::global::GlobalAlloc::realloc>
10000562:	50b2                	lw	ra,44(sp)
10000564:	6145                	addi	sp,sp,48
10000566:	8082                	ret

10000568 <__rust_alloc_zeroed>:
10000568:	1141                	addi	sp,sp,-16
1000056a:	c606                	sw	ra,12(sp)
1000056c:	c22a                	sw	a0,4(sp)
1000056e:	c42e                	sw	a1,8(sp)
10000570:	00001097          	auipc	ra,0x1
10000574:	d66080e7          	jalr	-666(ra) # 100012d6 <core::alloc::layout::Layout::from_size_align_unchecked>
10000578:	c02a                	sw	a0,0(sp)
1000057a:	862e                	mv	a2,a1
1000057c:	4582                	lw	a1,0(sp)
1000057e:	10009537          	lui	a0,0x10009
10000582:	b9650513          	addi	a0,a0,-1130 # 10008b96 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
10000586:	00000097          	auipc	ra,0x0
1000058a:	55a080e7          	jalr	1370(ra) # 10000ae0 <core::alloc::global::GlobalAlloc::alloc_zeroed>
1000058e:	40b2                	lw	ra,12(sp)
10000590:	0141                	addi	sp,sp,16
10000592:	8082                	ret

10000594 <main>:

#[entry]
10000594:	1101                	addi	sp,sp,-32
10000596:	ce06                	sw	ra,28(sp)
fn main() -> ! {
    // We do not need to protect this section
    // as the startup is exempt form fault-insertion
    freertos::benchmarks();
10000598:	00000097          	auipc	ra,0x0
1000059c:	04e080e7          	jalr	78(ra) # 100005e6 <shift_test::benchmarks::freertos::benchmarks>
100005a0:	10009537          	lui	a0,0x10009
100005a4:	b9650513          	addi	a0,a0,-1130 # 10008b96 <.Lanon.316445ad640185183fda10fe3239fa4d.2>
100005a8:	c02a                	sw	a0,0(sp)
100005aa:	c22a                	sw	a0,4(sp)
100005ac:	45d5                	li	a1,21
100005ae:	c42e                	sw	a1,8(sp)
100005b0:	ca2a                	sw	a0,20(sp)
100005b2:	cc2e                	sw	a1,24(sp)
}

#[inline(always)]
pub fn _println(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
100005b4:	00000097          	auipc	ra,0x0
100005b8:	6d0080e7          	jalr	1744(ra) # 10000c84 <core::str::<impl str>::len>
100005bc:	85aa                	mv	a1,a0
100005be:	4502                	lw	a0,0(sp)
100005c0:	00001097          	auipc	ra,0x1
100005c4:	2a0080e7          	jalr	672(ra) # 10001860 <puts>
100005c8:	10009537          	lui	a0,0x10009
100005cc:	b9050513          	addi	a0,a0,-1136 # 10008b90 <.Lanon.316445ad640185183fda10fe3239fa4d.0>
100005d0:	c62a                	sw	a0,12(sp)
100005d2:	4585                	li	a1,1
100005d4:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
100005d6:	00001097          	auipc	ra,0x1
100005da:	28a080e7          	jalr	650(ra) # 10001860 <puts>

    println!("Starting scheduler...");

    // Fault-insertion starts after the scheduler begins
    // execution of the first task
    FreeRtosUtils::start_scheduler();
100005de:	00005097          	auipc	ra,0x5
100005e2:	ea6080e7          	jalr	-346(ra) # 10005484 <freertos_rust::task::FreeRtosUtils::start_scheduler>

100005e6 <shift_test::benchmarks::freertos::benchmarks>:
use noprot::*;
#[cfg(not(feature = "no_prot"))]
use prot::*;

#[cfg(feature = "no_prot")]
pub fn benchmarks() {
100005e6:	1101                	addi	sp,sp,-32
100005e8:	ce06                	sw	ra,28(sp)
100005ea:	0068                	addi	a0,sp,12
100005ec:	c02a                	sw	a0,0(sp)
    use crate::{benchmarks, utils::exit::exit};

    Task::new().name("Baseline tests").start(|_| {
100005ee:	00005097          	auipc	ra,0x5
100005f2:	d40080e7          	jalr	-704(ra) # 1000532e <freertos_rust::task::Task::new>
100005f6:	4502                	lw	a0,0(sp)
100005f8:	100095b7          	lui	a1,0x10009
100005fc:	bab58593          	addi	a1,a1,-1109 # 10008bab <.Lanon.4e48a7050a80d71ce8e9b268fb2d95ec.0>
10000600:	4639                	li	a2,14
10000602:	00005097          	auipc	ra,0x5
10000606:	cf0080e7          	jalr	-784(ra) # 100052f2 <freertos_rust::task::TaskBuilder::name>
1000060a:	85aa                	mv	a1,a0
1000060c:	0048                	addi	a0,sp,4
1000060e:	00000097          	auipc	ra,0x0
10000612:	ca2080e7          	jalr	-862(ra) # 100002b0 <freertos_rust::task::TaskBuilder::start>
10000616:	4502                	lw	a0,0(sp)
            println!(&format!("Cycles: {}", diff));
        }

        println!("All tests OK");
        exit(0);
    });
10000618:	00000097          	auipc	ra,0x0
1000061c:	614080e7          	jalr	1556(ra) # 10000c2c <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>
}
10000620:	40f2                	lw	ra,28(sp)
10000622:	6105                	addi	sp,sp,32
10000624:	8082                	ret

10000626 <core::intrinsics::write_bytes::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000626:	7139                	addi	sp,sp,-64
10000628:	c42e                	sw	a1,8(sp)
1000062a:	c62a                	sw	a0,12(sp)
1000062c:	86b2                	mv	a3,a2
1000062e:	c836                	sw	a3,16(sp)
10000630:	d62a                	sw	a0,44(sp)
10000632:	d82e                	sw	a1,48(sp)
10000634:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10000638:	10009537          	lui	a0,0x10009
1000063c:	be450513          	addi	a0,a0,-1052 # 10008be4 <.Lanon.90ae839c391b55941c3c9eebb6519abf.1>
10000640:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
10000642:	0015d513          	srli	a0,a1,0x1
10000646:	55555637          	lui	a2,0x55555
1000064a:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
1000064e:	8d71                	and	a0,a0,a2
10000650:	8d89                	sub	a1,a1,a0
10000652:	33333537          	lui	a0,0x33333
10000656:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
1000065a:	00c5f533          	and	a0,a1,a2
1000065e:	8189                	srli	a1,a1,0x2
10000660:	8df1                	and	a1,a1,a2
10000662:	952e                	add	a0,a0,a1
10000664:	00455593          	srli	a1,a0,0x4
10000668:	952e                	add	a0,a0,a1
1000066a:	0f0f15b7          	lui	a1,0xf0f1
1000066e:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
10000672:	8d6d                	and	a0,a0,a1
10000674:	010105b7          	lui	a1,0x1010
10000678:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
1000067c:	02b50533          	mul	a0,a0,a1
10000680:	8161                	srli	a0,a0,0x18
10000682:	de2a                	sw	a0,60(sp)
10000684:	5572                	lw	a0,60(sp)
10000686:	4585                	li	a1,1
    /// ```
    #[must_use]
    #[inline]
    #[unstable(feature = "pointer_is_aligned_to", issue = "96284")]
    pub fn is_aligned_to(self, align: usize) -> bool {
        if !align.is_power_of_two() {
10000688:	00b51b63          	bne	a0,a1,1000069e <core::intrinsics::write_bytes::precondition_check+0x78>
1000068c:	a009                	j	1000068e <core::intrinsics::write_bytes::precondition_check+0x68>
1000068e:	4532                	lw	a0,12(sp)
10000690:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10000692:	862a                	mv	a2,a0
10000694:	c232                	sw	a2,4(sp)
            panic!("is_aligned_to: align is not a power-of-two");
        }

        self.addr() & (align - 1) == 0
10000696:	15fd                	addi	a1,a1,-1
10000698:	8d6d                	and	a0,a0,a1
    const_eval_select!(
        @capture { ptr: *const (), align: usize, is_zst: bool } -> bool:
        if const {
            is_zst || !ptr.is_null()
        } else {
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
1000069a:	cd1d                	beqz	a0,100006d8 <core::intrinsics::write_bytes::precondition_check+0xb2>
1000069c:	a091                	j	100006e0 <core::intrinsics::write_bytes::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
1000069e:	10009537          	lui	a0,0x10009
100006a2:	be450513          	addi	a0,a0,-1052 # 10008be4 <.Lanon.90ae839c391b55941c3c9eebb6519abf.1>
100006a6:	ca2a                	sw	a0,20(sp)
100006a8:	4505                	li	a0,1
100006aa:	cc2a                	sw	a0,24(sp)
100006ac:	10009537          	lui	a0,0x10009
100006b0:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
100006b4:	b7850513          	addi	a0,a0,-1160
100006b8:	4148                	lw	a0,4(a0)
100006ba:	d22e                	sw	a1,36(sp)
100006bc:	d42a                	sw	a0,40(sp)
100006be:	4511                	li	a0,4
100006c0:	ce2a                	sw	a0,28(sp)
100006c2:	4501                	li	a0,0
100006c4:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100006c6:	100095b7          	lui	a1,0x10009
100006ca:	d4858593          	addi	a1,a1,-696 # 10008d48 <.Lanon.90ae839c391b55941c3c9eebb6519abf.5>
100006ce:	0848                	addi	a0,sp,20
100006d0:	00006097          	auipc	ra,0x6
100006d4:	ec0080e7          	jalr	-320(ra) # 10006590 <core::panicking::panic_fmt>
100006d8:	4542                	lw	a0,16(sp)
100006da:	8905                	andi	a0,a0,1
100006dc:	e511                	bnez	a0,100006e8 <core::intrinsics::write_bytes::precondition_check+0xc2>
100006de:	a011                	j	100006e2 <core::intrinsics::write_bytes::precondition_check+0xbc>
            "ptr::write_bytes requires that the destination pointer is aligned and non-null",
            (
                addr: *const () = dst as *const (),
                align: usize = align_of::<T>(),
                zero_size: bool = T::IS_ZST || count == 0,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, zero_size)
100006e0:	a029                	j	100006ea <core::intrinsics::write_bytes::precondition_check+0xc4>
100006e2:	4512                	lw	a0,4(sp)
100006e4:	ed09                	bnez	a0,100006fe <core::intrinsics::write_bytes::precondition_check+0xd8>
100006e6:	a011                	j	100006ea <core::intrinsics::write_bytes::precondition_check+0xc4>
100006e8:	a819                	j	100006fe <core::intrinsics::write_bytes::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100006ea:	10009537          	lui	a0,0x10009
100006ee:	bec50513          	addi	a0,a0,-1044 # 10008bec <.Lanon.90ae839c391b55941c3c9eebb6519abf.2>
100006f2:	0e400593          	li	a1,228
100006f6:	00006097          	auipc	ra,0x6
100006fa:	f46080e7          	jalr	-186(ra) # 1000663c <core::panicking::panic_nounwind>
            }
100006fe:	6121                	addi	sp,sp,64
10000700:	8082                	ret

10000702 <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000702:	7135                	addi	sp,sp,-160
10000704:	cf06                	sw	ra,156(sp)
10000706:	ca3a                	sw	a4,20(sp)
10000708:	cc36                	sw	a3,24(sp)
1000070a:	ce32                	sw	a2,28(sp)
1000070c:	d02e                	sw	a1,32(sp)
1000070e:	d22a                	sw	a0,36(sp)
10000710:	daaa                	sw	a0,116(sp)
10000712:	dcae                	sw	a1,120(sp)
10000714:	deb2                	sw	a2,124(sp)
10000716:	c136                	sw	a3,128(sp)
10000718:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
1000071a:	10009537          	lui	a0,0x10009
1000071e:	be450513          	addi	a0,a0,-1052 # 10008be4 <.Lanon.90ae839c391b55941c3c9eebb6519abf.1>
10000722:	c52a                	sw	a0,136(sp)
10000724:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
10000726:	e32d                	bnez	a4,10000788 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
10000728:	a009                	j	1000072a <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
1000072a:	4562                	lw	a0,24(sp)
1000072c:	4585                	li	a1,1
1000072e:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10000732:	d62a                	sw	a0,44(sp)
10000734:	02b14603          	lbu	a2,43(sp)
10000738:	02c109a3          	sb	a2,51(sp)
1000073c:	00155613          	srli	a2,a0,0x1
10000740:	555556b7          	lui	a3,0x55555
10000744:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
10000748:	8e75                	and	a2,a2,a3
1000074a:	40c50633          	sub	a2,a0,a2
1000074e:	33333537          	lui	a0,0x33333
10000752:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
10000756:	00d67533          	and	a0,a2,a3
1000075a:	8209                	srli	a2,a2,0x2
1000075c:	8e75                	and	a2,a2,a3
1000075e:	9532                	add	a0,a0,a2
10000760:	00455613          	srli	a2,a0,0x4
10000764:	9532                	add	a0,a0,a2
10000766:	0f0f1637          	lui	a2,0xf0f1
1000076a:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
1000076e:	8d71                	and	a0,a0,a2
10000770:	01010637          	lui	a2,0x1010
10000774:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10000778:	02c50533          	mul	a0,a0,a2
1000077c:	8161                	srli	a0,a0,0x18
1000077e:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
10000780:	4566                	lw	a0,88(sp)
10000782:	06b50563          	beq	a0,a1,100007ec <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10000786:	a8bd                	j	10000804 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10000788:	4562                	lw	a0,24(sp)
1000078a:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
1000078c:	0015b593          	seqz	a1,a1
10000790:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
10000794:	d62a                	sw	a0,44(sp)
10000796:	02b14583          	lbu	a1,43(sp)
1000079a:	02b109a3          	sb	a1,51(sp)
1000079e:	00155593          	srli	a1,a0,0x1
100007a2:	55555637          	lui	a2,0x55555
100007a6:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
100007aa:	8df1                	and	a1,a1,a2
100007ac:	40b505b3          	sub	a1,a0,a1
100007b0:	33333537          	lui	a0,0x33333
100007b4:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100007b8:	00c5f533          	and	a0,a1,a2
100007bc:	8189                	srli	a1,a1,0x2
100007be:	8df1                	and	a1,a1,a2
100007c0:	952e                	add	a0,a0,a1
100007c2:	00455593          	srli	a1,a0,0x4
100007c6:	952e                	add	a0,a0,a1
100007c8:	0f0f15b7          	lui	a1,0xf0f1
100007cc:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
100007d0:	8d6d                	and	a0,a0,a1
100007d2:	010105b7          	lui	a1,0x1010
100007d6:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
100007da:	02b50533          	mul	a0,a0,a1
100007de:	8161                	srli	a0,a0,0x18
100007e0:	ccaa                	sw	a0,88(sp)
100007e2:	4566                	lw	a0,88(sp)
100007e4:	4585                	li	a1,1
100007e6:	04b50f63          	beq	a0,a1,10000844 <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100007ea:	a829                	j	10000804 <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100007ec:	4562                	lw	a0,24(sp)
100007ee:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100007f0:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100007f2:	157d                	addi	a0,a0,-1
100007f4:	caaa                	sw	a0,84(sp)
100007f6:	4546                	lw	a0,80(sp)
100007f8:	45d6                	lw	a1,84(sp)
100007fa:	8d6d                	and	a0,a0,a1
100007fc:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
100007fe:	4536                	lw	a0,76(sp)
10000800:	cd1d                	beqz	a0,1000083e <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
10000802:	a83d                	j	10000840 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
10000804:	10009537          	lui	a0,0x10009
10000808:	be450513          	addi	a0,a0,-1052 # 10008be4 <.Lanon.90ae839c391b55941c3c9eebb6519abf.1>
1000080c:	da2a                	sw	a0,52(sp)
1000080e:	4505                	li	a0,1
10000810:	dc2a                	sw	a0,56(sp)
10000812:	10009537          	lui	a0,0x10009
10000816:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
1000081a:	b7850513          	addi	a0,a0,-1160
1000081e:	4148                	lw	a0,4(a0)
10000820:	c2ae                	sw	a1,68(sp)
10000822:	c4aa                	sw	a0,72(sp)
10000824:	4511                	li	a0,4
10000826:	de2a                	sw	a0,60(sp)
10000828:	4501                	li	a0,0
1000082a:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000082c:	100095b7          	lui	a1,0x10009
10000830:	d4858593          	addi	a1,a1,-696 # 10008d48 <.Lanon.90ae839c391b55941c3c9eebb6519abf.5>
10000834:	1848                	addi	a0,sp,52
10000836:	00006097          	auipc	ra,0x6
1000083a:	d5a080e7          	jalr	-678(ra) # 10006590 <core::panicking::panic_fmt>
1000083e:	a011                	j	10000842 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10000840:	a035                	j	1000086c <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10000842:	a035                	j	1000086e <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10000844:	4562                	lw	a0,24(sp)
10000846:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10000848:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
1000084a:	157d                	addi	a0,a0,-1
1000084c:	caaa                	sw	a0,84(sp)
1000084e:	4546                	lw	a0,80(sp)
10000850:	45d6                	lw	a1,84(sp)
10000852:	8d6d                	and	a0,a0,a1
10000854:	c6aa                	sw	a0,76(sp)
10000856:	4536                	lw	a0,76(sp)
10000858:	f565                	bnez	a0,10000840 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
1000085a:	a009                	j	1000085c <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
1000085c:	03314503          	lbu	a0,51(sp)
10000860:	8905                	andi	a0,a0,1
10000862:	f165                	bnez	a0,10000842 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10000864:	a009                	j	10000866 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
10000866:	4546                	lw	a0,80(sp)
10000868:	e119                	bnez	a0,1000086e <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000086a:	a009                	j	1000086c <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
1000086c:	a0ed                	j	10000956 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
1000086e:	4562                	lw	a0,24(sp)
10000870:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
10000872:	c92e                	sw	a1,144(sp)
10000874:	02b14583          	lbu	a1,43(sp)
10000878:	c82e                	sw	a1,16(sp)
1000087a:	08b10ba3          	sb	a1,151(sp)
1000087e:	00155593          	srli	a1,a0,0x1
10000882:	55555637          	lui	a2,0x55555
10000886:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
1000088a:	8df1                	and	a1,a1,a2
1000088c:	40b505b3          	sub	a1,a0,a1
10000890:	33333537          	lui	a0,0x33333
10000894:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10000898:	00c5f533          	and	a0,a1,a2
1000089c:	8189                	srli	a1,a1,0x2
1000089e:	8df1                	and	a1,a1,a2
100008a0:	952e                	add	a0,a0,a1
100008a2:	00455593          	srli	a1,a0,0x4
100008a6:	952e                	add	a0,a0,a1
100008a8:	0f0f15b7          	lui	a1,0xf0f1
100008ac:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
100008b0:	8d6d                	and	a0,a0,a1
100008b2:	010105b7          	lui	a1,0x1010
100008b6:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
100008ba:	02b50533          	mul	a0,a0,a1
100008be:	8161                	srli	a0,a0,0x18
100008c0:	cd2a                	sw	a0,152(sp)
100008c2:	456a                	lw	a0,152(sp)
100008c4:	4585                	li	a1,1
        if !align.is_power_of_two() {
100008c6:	00b51a63          	bne	a0,a1,100008da <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100008ca:	a009                	j	100008cc <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100008cc:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100008ce:	85aa                	mv	a1,a0
100008d0:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
100008d2:	45d6                	lw	a1,84(sp)
100008d4:	8d6d                	and	a0,a0,a1
100008d6:	cd1d                	beqz	a0,10000914 <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
100008d8:	a091                	j	1000091c <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
100008da:	10009537          	lui	a0,0x10009
100008de:	be450513          	addi	a0,a0,-1052 # 10008be4 <.Lanon.90ae839c391b55941c3c9eebb6519abf.1>
100008e2:	ceaa                	sw	a0,92(sp)
100008e4:	4505                	li	a0,1
100008e6:	d0aa                	sw	a0,96(sp)
100008e8:	10009537          	lui	a0,0x10009
100008ec:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
100008f0:	b7850513          	addi	a0,a0,-1160
100008f4:	4148                	lw	a0,4(a0)
100008f6:	d6ae                	sw	a1,108(sp)
100008f8:	d8aa                	sw	a0,112(sp)
100008fa:	4511                	li	a0,4
100008fc:	d2aa                	sw	a0,100(sp)
100008fe:	4501                	li	a0,0
10000900:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10000902:	100095b7          	lui	a1,0x10009
10000906:	d4858593          	addi	a1,a1,-696 # 10008d48 <.Lanon.90ae839c391b55941c3c9eebb6519abf.5>
1000090a:	08e8                	addi	a0,sp,92
1000090c:	00006097          	auipc	ra,0x6
10000910:	c84080e7          	jalr	-892(ra) # 10006590 <core::panicking::panic_fmt>
10000914:	4542                	lw	a0,16(sp)
10000916:	8905                	andi	a0,a0,1
10000918:	e511                	bnez	a0,10000924 <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
1000091a:	a011                	j	1000091e <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
1000091c:	a029                	j	10000926 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
1000091e:	4532                	lw	a0,12(sp)
10000920:	e501                	bnez	a0,10000928 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10000922:	a011                	j	10000926 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10000924:	a011                	j	10000928 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10000926:	a805                	j	10000956 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10000928:	46d2                	lw	a3,20(sp)
1000092a:	4672                	lw	a2,28(sp)
1000092c:	5582                	lw	a1,32(sp)
1000092e:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
10000930:	00000097          	auipc	ra,0x0
10000934:	028080e7          	jalr	40(ra) # 10000958 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
10000938:	ed01                	bnez	a0,10000950 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
1000093a:	a009                	j	1000093c <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
1000093c:	10009537          	lui	a0,0x10009
10000940:	d5850513          	addi	a0,a0,-680 # 10008d58 <.Lanon.90ae839c391b55941c3c9eebb6519abf.6>
10000944:	11b00593          	li	a1,283
10000948:	00006097          	auipc	ra,0x6
1000094c:	cf4080e7          	jalr	-780(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10000950:	40fa                	lw	ra,156(sp)
10000952:	610d                	addi	sp,sp,160
10000954:	8082                	ret
10000956:	b7dd                	j	1000093c <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10000958 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10000958:	7139                	addi	sp,sp,-64
1000095a:	ce2a                	sw	a0,28(sp)
1000095c:	d02e                	sw	a1,32(sp)
1000095e:	d232                	sw	a2,36(sp)
10000960:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10000962:	872a                	mv	a4,a0
10000964:	c23a                	sw	a4,4(sp)
10000966:	d62a                	sw	a0,44(sp)
10000968:	852e                	mv	a0,a1
1000096a:	c42a                	sw	a0,8(sp)
1000096c:	d82e                	sw	a1,48(sp)
        #[rustc_const_stable(feature = "const_wrapping_math", since = "1.32.0")]
        #[must_use = "this returns the result of the operation, \
                          without modifying the original"]
        #[inline(always)]
        pub const fn overflowing_mul(self, rhs: Self) -> (Self, bool) {
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000096e:	02d605b3          	mul	a1,a2,a3
10000972:	c62e                	sw	a1,12(sp)
10000974:	02d63533          	mulhu	a0,a2,a3
10000978:	00a03633          	snez	a2,a0
1000097c:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
10000980:	dc2e                	sw	a1,56(sp)
    if b {
10000982:	ed11                	bnez	a0,1000099e <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10000984:	a009                	j	10000986 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10000986:	4512                	lw	a0,4(sp)
10000988:	45a2                	lw	a1,8(sp)
1000098a:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
1000098c:	ca32                	sw	a2,20(sp)
1000098e:	4605                	li	a2,1
10000990:	c832                	sw	a2,16(sp)
        if const {
            true
        } else {
            let src_usize = src.addr();
            let dst_usize = dst.addr();
            let Some(size) = size.checked_mul(count) else {
10000992:	4652                	lw	a2,20(sp)
10000994:	c032                	sw	a2,0(sp)
10000996:	de32                	sw	a2,60(sp)
                if self < other {
10000998:	02b56263          	bltu	a0,a1,100009bc <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
1000099c:	a819                	j	100009b2 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
1000099e:	10009537          	lui	a0,0x10009
100009a2:	e7350513          	addi	a0,a0,-397 # 10008e73 <.Lanon.11f2c22ec241917b0421a0e7e722ad9e.0>
100009a6:	03d00593          	li	a1,61
100009aa:	00006097          	auipc	ra,0x6
100009ae:	c92080e7          	jalr	-878(ra) # 1000663c <core::panicking::panic_nounwind>
100009b2:	4512                	lw	a0,4(sp)
100009b4:	45a2                	lw	a1,8(sp)
                    self - other
100009b6:	8d0d                	sub	a0,a0,a1
100009b8:	cc2a                	sw	a0,24(sp)
                if self < other {
100009ba:	a031                	j	100009c6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100009bc:	4522                	lw	a0,8(sp)
100009be:	4592                	lw	a1,4(sp)
                    other - self
100009c0:	8d0d                	sub	a0,a0,a1
100009c2:	cc2a                	sw	a0,24(sp)
                if self < other {
100009c4:	a009                	j	100009c6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100009c6:	4582                	lw	a1,0(sp)
                )
            };
            let diff = src_usize.abs_diff(dst_usize);
            // If the absolute distance between the ptrs is at least as big as the size of the buffer,
            // they do not overlap.
            diff >= size
100009c8:	4562                	lw	a0,24(sp)
100009ca:	00b53533          	sltu	a0,a0,a1
100009ce:	00154513          	xori	a0,a0,1
        }
100009d2:	6121                	addi	sp,sp,64
100009d4:	8082                	ret

100009d6 <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100009d6:	7139                	addi	sp,sp,-64
100009d8:	c42e                	sw	a1,8(sp)
100009da:	c62a                	sw	a0,12(sp)
100009dc:	86b2                	mv	a3,a2
100009de:	c836                	sw	a3,16(sp)
100009e0:	d62a                	sw	a0,44(sp)
100009e2:	d82e                	sw	a1,48(sp)
100009e4:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100009e8:	10009537          	lui	a0,0x10009
100009ec:	edc50513          	addi	a0,a0,-292 # 10008edc <.Lanon.7987896176bdb53f22492a8ad8af12e6.1>
100009f0:	dc2a                	sw	a0,56(sp)
            return intrinsics::ctpop(self);
100009f2:	0015d513          	srli	a0,a1,0x1
100009f6:	55555637          	lui	a2,0x55555
100009fa:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
100009fe:	8d71                	and	a0,a0,a2
10000a00:	8d89                	sub	a1,a1,a0
10000a02:	33333537          	lui	a0,0x33333
10000a06:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10000a0a:	00c5f533          	and	a0,a1,a2
10000a0e:	8189                	srli	a1,a1,0x2
10000a10:	8df1                	and	a1,a1,a2
10000a12:	952e                	add	a0,a0,a1
10000a14:	00455593          	srli	a1,a0,0x4
10000a18:	952e                	add	a0,a0,a1
10000a1a:	0f0f15b7          	lui	a1,0xf0f1
10000a1e:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
10000a22:	8d6d                	and	a0,a0,a1
10000a24:	010105b7          	lui	a1,0x1010
10000a28:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10000a2c:	02b50533          	mul	a0,a0,a1
10000a30:	8161                	srli	a0,a0,0x18
10000a32:	de2a                	sw	a0,60(sp)
10000a34:	5572                	lw	a0,60(sp)
10000a36:	4585                	li	a1,1
        if !align.is_power_of_two() {
10000a38:	00b51b63          	bne	a0,a1,10000a4e <core::ptr::read_volatile::precondition_check+0x78>
10000a3c:	a009                	j	10000a3e <core::ptr::read_volatile::precondition_check+0x68>
10000a3e:	4532                	lw	a0,12(sp)
10000a40:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10000a42:	862a                	mv	a2,a0
10000a44:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10000a46:	15fd                	addi	a1,a1,-1
10000a48:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10000a4a:	cd1d                	beqz	a0,10000a88 <core::ptr::read_volatile::precondition_check+0xb2>
10000a4c:	a091                	j	10000a90 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10000a4e:	10009537          	lui	a0,0x10009
10000a52:	edc50513          	addi	a0,a0,-292 # 10008edc <.Lanon.7987896176bdb53f22492a8ad8af12e6.1>
10000a56:	ca2a                	sw	a0,20(sp)
10000a58:	4505                	li	a0,1
10000a5a:	cc2a                	sw	a0,24(sp)
10000a5c:	10009537          	lui	a0,0x10009
10000a60:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10000a64:	b7850513          	addi	a0,a0,-1160
10000a68:	4148                	lw	a0,4(a0)
10000a6a:	d22e                	sw	a1,36(sp)
10000a6c:	d42a                	sw	a0,40(sp)
10000a6e:	4511                	li	a0,4
10000a70:	ce2a                	sw	a0,28(sp)
10000a72:	4501                	li	a0,0
10000a74:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10000a76:	100095b7          	lui	a1,0x10009
10000a7a:	04058593          	addi	a1,a1,64 # 10009040 <.Lanon.7987896176bdb53f22492a8ad8af12e6.5>
10000a7e:	0848                	addi	a0,sp,20
10000a80:	00006097          	auipc	ra,0x6
10000a84:	b10080e7          	jalr	-1264(ra) # 10006590 <core::panicking::panic_fmt>
10000a88:	4542                	lw	a0,16(sp)
10000a8a:	8905                	andi	a0,a0,1
10000a8c:	e511                	bnez	a0,10000a98 <core::ptr::read_volatile::precondition_check+0xc2>
10000a8e:	a011                	j	10000a92 <core::ptr::read_volatile::precondition_check+0xbc>
            "ptr::read_volatile requires that the pointer argument is aligned and non-null",
            (
                addr: *const () = src as *const (),
                align: usize = align_of::<T>(),
                is_zst: bool = T::IS_ZST,
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10000a90:	a029                	j	10000a9a <core::ptr::read_volatile::precondition_check+0xc4>
10000a92:	4512                	lw	a0,4(sp)
10000a94:	ed09                	bnez	a0,10000aae <core::ptr::read_volatile::precondition_check+0xd8>
10000a96:	a011                	j	10000a9a <core::ptr::read_volatile::precondition_check+0xc4>
10000a98:	a819                	j	10000aae <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000a9a:	10009537          	lui	a0,0x10009
10000a9e:	ee450513          	addi	a0,a0,-284 # 10008ee4 <.Lanon.7987896176bdb53f22492a8ad8af12e6.2>
10000aa2:	0e300593          	li	a1,227
10000aa6:	00006097          	auipc	ra,0x6
10000aaa:	b96080e7          	jalr	-1130(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10000aae:	6121                	addi	sp,sp,64
10000ab0:	8082                	ret

10000ab2 <core::num::<impl u8>::unchecked_add::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10000ab2:	1141                	addi	sp,sp,-16
10000ab4:	00a10723          	sb	a0,14(sp)
10000ab8:	00b107a3          	sb	a1,15(sp)
            let (a, b) = intrinsics::add_with_overflow(self as $ActualT, rhs as $ActualT);
10000abc:	95aa                	add	a1,a1,a0
10000abe:	0ff5f513          	zext.b	a0,a1
                ) => !lhs.overflowing_add(rhs).1,
10000ac2:	00b51563          	bne	a0,a1,10000acc <core::num::<impl u8>::unchecked_add::precondition_check+0x1a>
10000ac6:	a009                	j	10000ac8 <core::num::<impl u8>::unchecked_add::precondition_check+0x16>
            }
10000ac8:	0141                	addi	sp,sp,16
10000aca:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10000acc:	10009537          	lui	a0,0x10009
10000ad0:	05050513          	addi	a0,a0,80 # 10009050 <.Lanon.8259e625bcac416e17ab01e72729e100.0>
10000ad4:	0b700593          	li	a1,183
10000ad8:	00006097          	auipc	ra,0x6
10000adc:	b64080e7          	jalr	-1180(ra) # 1000663c <core::panicking::panic_nounwind>

10000ae0 <core::alloc::global::GlobalAlloc::alloc_zeroed>:
    /// allocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn alloc_zeroed(&self, layout: Layout) -> *mut u8 {
10000ae0:	7179                	addi	sp,sp,-48
10000ae2:	d606                	sw	ra,44(sp)
10000ae4:	c82e                	sw	a1,16(sp)
10000ae6:	ca32                	sw	a2,20(sp)
10000ae8:	cc2a                	sw	a0,24(sp)
10000aea:	4581                	li	a1,0
pub const unsafe fn write_bytes<T>(dst: *mut T, val: u8, count: usize) {
10000aec:	00b10fa3          	sb	a1,31(sp)
10000af0:	080c                	addi	a1,sp,16
        let size = layout.size();
10000af2:	d02e                	sw	a1,32(sp)
    #[stable(feature = "alloc_layout", since = "1.28.0")]
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use]
    #[inline]
    pub const fn size(&self) -> usize {
        self.size
10000af4:	45d2                	lw	a1,20(sp)
10000af6:	c42e                	sw	a1,8(sp)
10000af8:	d22e                	sw	a1,36(sp)
        // SAFETY: the safety contract for `alloc` must be upheld by the caller.
        let ptr = unsafe { self.alloc(layout) };
10000afa:	45c2                	lw	a1,16(sp)
10000afc:	4652                	lw	a2,20(sp)
10000afe:	00005097          	auipc	ra,0x5
10000b02:	efc080e7          	jalr	-260(ra) # 100059fa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000b06:	85aa                	mv	a1,a0
10000b08:	c62e                	sw	a1,12(sp)
10000b0a:	d42a                	sw	a0,40(sp)
        if !ptr.is_null() {
10000b0c:	e119                	bnez	a0,10000b12 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
10000b0e:	a009                	j	10000b10 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
10000b10:	a011                	j	10000b14 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
            if ::core::ub_checks::$kind() {
10000b12:	a029                	j	10000b1c <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
10000b14:	4532                	lw	a0,12(sp)
            // SAFETY: as allocation succeeded, the region from `ptr`
            // of size `size` is guaranteed to be valid for writes.
            unsafe { ptr::write_bytes(ptr, 0, size) };
        }
        ptr
    }
10000b16:	50b2                	lw	ra,44(sp)
10000b18:	6145                	addi	sp,sp,48
10000b1a:	8082                	ret
10000b1c:	4532                	lw	a0,12(sp)
10000b1e:	45a2                	lw	a1,8(sp)
                zero_size: bool = T::IS_ZST || count == 0,
10000b20:	0015b613          	seqz	a2,a1
10000b24:	4585                	li	a1,1
                precondition_check($($arg,)*);
10000b26:	00000097          	auipc	ra,0x0
10000b2a:	b00080e7          	jalr	-1280(ra) # 10000626 <core::intrinsics::write_bytes::precondition_check>
            if ::core::ub_checks::$kind() {
10000b2e:	a009                	j	10000b30 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
10000b30:	4622                	lw	a2,8(sp)
10000b32:	4532                	lw	a0,12(sp)
10000b34:	4581                	li	a1,0
        );
        write_bytes(dst, val, count)
10000b36:	00008097          	auipc	ra,0x8
10000b3a:	bec080e7          	jalr	-1044(ra) # 10008722 <memset>
        if !ptr.is_null() {
10000b3e:	bfd9                	j	10000b14 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

10000b40 <core::alloc::global::GlobalAlloc::realloc>:
    /// reallocation error are encouraged to call the [`handle_alloc_error`] function,
    /// rather than directly invoking `panic!` or similar.
    ///
    /// [`handle_alloc_error`]: ../../alloc/alloc/fn.handle_alloc_error.html
    #[stable(feature = "global_alloc", since = "1.28.0")]
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
10000b40:	711d                	addi	sp,sp,-96
10000b42:	ce86                	sw	ra,92(sp)
10000b44:	c23a                	sw	a4,4(sp)
10000b46:	c42e                	sw	a1,8(sp)
10000b48:	c62a                	sw	a0,12(sp)
10000b4a:	ca32                	sw	a2,20(sp)
10000b4c:	cc36                	sw	a3,24(sp)
10000b4e:	d62a                	sw	a0,44(sp)
10000b50:	d82e                	sw	a1,48(sp)
10000b52:	da3a                	sw	a4,52(sp)
10000b54:	0848                	addi	a0,sp,20
        // SAFETY: the caller must ensure that the `new_size` does not overflow.
        // `layout.align()` comes from a `Layout` and is thus guaranteed to be valid.
        let new_layout = unsafe { Layout::from_size_align_unchecked(new_size, layout.align()) };
10000b56:	dc2a                	sw	a0,56(sp)
    #[rustc_const_stable(feature = "const_alloc_layout_size_align", since = "1.50.0")]
    #[must_use = "this returns the minimum alignment, \
                  without modifying the layout"]
    #[inline]
    pub const fn align(&self) -> usize {
        self.align.as_usize()
10000b58:	4552                	lw	a0,20(sp)

    /// Returns the alignment as a [`usize`].
    #[unstable(feature = "ptr_alignment_type", issue = "102070")]
    #[inline]
    pub const fn as_usize(self) -> usize {
        self.0 as usize
10000b5a:	d42a                	sw	a0,40(sp)
10000b5c:	5522                	lw	a0,40(sp)
10000b5e:	c82a                	sw	a0,16(sp)
10000b60:	de2a                	sw	a0,60(sp)
10000b62:	a009                	j	10000b64 <core::alloc::global::GlobalAlloc::realloc+0x24>
10000b64:	45c2                	lw	a1,16(sp)
10000b66:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000b68:	00000097          	auipc	ra,0x0
10000b6c:	794080e7          	jalr	1940(ra) # 100012fc <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000b70:	a009                	j	10000b72 <core::alloc::global::GlobalAlloc::realloc+0x32>
10000b72:	4612                	lw	a2,4(sp)
10000b74:	45c2                	lw	a1,16(sp)
10000b76:	4532                	lw	a0,12(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10000b78:	c0ae                	sw	a1,64(sp)
10000b7a:	c2b2                	sw	a2,68(sp)
        // SAFETY: the caller must ensure that `new_layout` is greater than zero.
        let new_ptr = unsafe { self.alloc(new_layout) };
10000b7c:	00005097          	auipc	ra,0x5
10000b80:	e7e080e7          	jalr	-386(ra) # 100059fa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
10000b84:	85aa                	mv	a1,a0
10000b86:	c02e                	sw	a1,0(sp)
10000b88:	c4aa                	sw	a0,72(sp)
        if !new_ptr.is_null() {
10000b8a:	e119                	bnez	a0,10000b90 <core::alloc::global::GlobalAlloc::realloc+0x50>
10000b8c:	a009                	j	10000b8e <core::alloc::global::GlobalAlloc::realloc+0x4e>
10000b8e:	a00d                	j	10000bb0 <core::alloc::global::GlobalAlloc::realloc+0x70>
10000b90:	4512                	lw	a0,4(sp)
10000b92:	45a2                	lw	a1,8(sp)
            // SAFETY: the previously allocated block cannot overlap the newly allocated block.
            // The safety contract for `dealloc` must be upheld by the caller.
            unsafe {
                ptr::copy_nonoverlapping(ptr, new_ptr, cmp::min(layout.size(), new_size));
10000b94:	c6ae                	sw	a1,76(sp)
10000b96:	084c                	addi	a1,sp,20
10000b98:	c8ae                	sw	a1,80(sp)
        self.size
10000b9a:	45e2                	lw	a1,24(sp)
10000b9c:	d02e                	sw	a1,32(sp)
10000b9e:	d22a                	sw	a0,36(sp)
10000ba0:	104c                	addi	a1,sp,36
        if other < self { other } else { self }
10000ba2:	caae                	sw	a1,84(sp)
10000ba4:	100c                	addi	a1,sp,32
10000ba6:	ccae                	sw	a1,88(sp)
                fn lt(&self, other: &$t) -> bool { (*self) < (*other) }
10000ba8:	5582                	lw	a1,32(sp)
        if other < self { other } else { self }
10000baa:	00b56a63          	bltu	a0,a1,10000bbe <core::alloc::global::GlobalAlloc::realloc+0x7e>
10000bae:	a029                	j	10000bb8 <core::alloc::global::GlobalAlloc::realloc+0x78>
10000bb0:	4502                	lw	a0,0(sp)
                self.dealloc(ptr, layout);
            }
        }
        new_ptr
    }
10000bb2:	40f6                	lw	ra,92(sp)
10000bb4:	6125                	addi	sp,sp,96
10000bb6:	8082                	ret
10000bb8:	5502                	lw	a0,32(sp)
10000bba:	ce2a                	sw	a0,28(sp)
    }
10000bbc:	a021                	j	10000bc4 <core::alloc::global::GlobalAlloc::realloc+0x84>
10000bbe:	4512                	lw	a0,4(sp)
        if other < self { other } else { self }
10000bc0:	ce2a                	sw	a0,28(sp)
    }
10000bc2:	a009                	j	10000bc4 <core::alloc::global::GlobalAlloc::realloc+0x84>
            if ::core::ub_checks::$kind() {
10000bc4:	a009                	j	10000bc6 <core::alloc::global::GlobalAlloc::realloc+0x86>
10000bc6:	4582                	lw	a1,0(sp)
10000bc8:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000bca:	4772                	lw	a4,28(sp)
10000bcc:	4685                	li	a3,1
10000bce:	8636                	mv	a2,a3
10000bd0:	00000097          	auipc	ra,0x0
10000bd4:	b32080e7          	jalr	-1230(ra) # 10000702 <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
10000bd8:	a009                	j	10000bda <core::alloc::global::GlobalAlloc::realloc+0x9a>
10000bda:	45a2                	lw	a1,8(sp)
10000bdc:	4502                	lw	a0,0(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10000bde:	4672                	lw	a2,28(sp)
10000be0:	00008097          	auipc	ra,0x8
10000be4:	a76080e7          	jalr	-1418(ra) # 10008656 <memcpy>
10000be8:	45a2                	lw	a1,8(sp)
10000bea:	4532                	lw	a0,12(sp)
                self.dealloc(ptr, layout);
10000bec:	4652                	lw	a2,20(sp)
10000bee:	46e2                	lw	a3,24(sp)
10000bf0:	00005097          	auipc	ra,0x5
10000bf4:	e2e080e7          	jalr	-466(ra) # 10005a1e <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000bf8:	bf65                	j	10000bb0 <core::alloc::global::GlobalAlloc::realloc+0x70>

10000bfa <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
    #[stable(feature = "fn_once_output", since = "1.12.0")]
    type Output;

    /// Performs the call operation.
    #[unstable(feature = "fn_traits", issue = "29625")]
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output;
10000bfa:	1141                	addi	sp,sp,-16
10000bfc:	c606                	sw	ra,12(sp)
10000bfe:	c22e                	sw	a1,4(sp)
10000c00:	c42a                	sw	a0,8(sp)
10000c02:	4512                	lw	a0,4(sp)
10000c04:	00000097          	auipc	ra,0x0
10000c08:	3cc080e7          	jalr	972(ra) # 10000fd0 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>
10000c0c:	40b2                	lw	ra,12(sp)
10000c0e:	0141                	addi	sp,sp,16
10000c10:	8082                	ret

10000c12 <core::ops::function::FnOnce::call_once>:
10000c12:	1141                	addi	sp,sp,-16
10000c14:	c606                	sw	ra,12(sp)
10000c16:	c02e                	sw	a1,0(sp)
10000c18:	c232                	sw	a2,4(sp)
10000c1a:	4582                	lw	a1,0(sp)
10000c1c:	4612                	lw	a2,4(sp)
10000c1e:	00000097          	auipc	ra,0x0
10000c22:	076080e7          	jalr	118(ra) # 10000c94 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
10000c26:	40b2                	lw	ra,12(sp)
10000c28:	0141                	addi	sp,sp,16
10000c2a:	8082                	ret

10000c2c <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
10000c2c:	1141                	addi	sp,sp,-16
10000c2e:	c606                	sw	ra,12(sp)
10000c30:	c42a                	sw	a0,8(sp)
10000c32:	00005097          	auipc	ra,0x5
10000c36:	b5a080e7          	jalr	-1190(ra) # 1000578c <core::ptr::drop_in_place<alloc::string::String>>
10000c3a:	40b2                	lw	ra,12(sp)
10000c3c:	0141                	addi	sp,sp,16
10000c3e:	8082                	ret

10000c40 <_setup_interrupts>:
}

#[unsafe(export_name = "_setup_interrupts")]
pub unsafe extern "Rust" fn _setup_interrupts() {
    unsafe {
        asm!("la a0, vector_table", "ori a0, a0, 0x1", "csrw mtvec, a0");
10000c40:	00001517          	auipc	a0,0x1
10000c44:	b8050513          	addi	a0,a0,-1152 # 100017c0 <vector_table>
10000c48:	00156513          	ori	a0,a0,1
10000c4c:	30551073          	csrw	mtvec,a0
    }
}
10000c50:	8082                	ret

10000c52 <freertos_risc_v_application_exception_handler>:

#[unsafe(export_name = "freertos_risc_v_application_exception_handler")]
pub unsafe extern "Rust" fn freertos_exception_handler() -> ! {
    unsafe {
        asm!("j _start_trap", options(noreturn));
10000c52:	d2eff06f          	j	10000180 <_start_trap>
	...

10000c58 <_pre_init_trap>:

// This might not end up working as intended
#[unsafe(export_name = "_pre_init_trap")]
pub unsafe extern "Rust" fn pre_init_trap() -> ! {
    unsafe {
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn));
10000c58:	100000b7          	lui	ra,0x10000
10000c5c:	00808067          	jr	8(ra) # 10000008 <_abs_start>
	...

10000c62 <pre_exception_handler>:
}

#[unsafe(export_name = "pre_exception_handler")]
pub unsafe extern "Rust" fn pre_exception_handler() -> ! {
    unsafe {
        asm!(
10000c62:	34202573          	csrr	a0,mcause
10000c66:	341025f3          	csrr	a1,mepc
10000c6a:	42ad                	li	t0,11
10000c6c:	00550463          	beq	a0,t0,10000c74 <pre_exception_handler+0x12>
10000c70:	00a0006f          	j	10000c7a <non_ecall_exception>
10000c74:	0ef0006f          	j	10001562 <freertos_risc_v_exception_handler>
	...

10000c7a <non_ecall_exception>:
        asm!("lui ra,0x10000", "jr 8(ra)", options(noreturn))
    }
}

#[unsafe(export_name = "non_ecall_exception")]
pub unsafe extern "Rust" fn non_ecall_exception() -> ! {
10000c7a:	4505                	li	a0,1
    unsafe {
        #[cfg(feature = "no_prot")]
        {
            exit(1);
10000c7c:	00000097          	auipc	ra,0x0
10000c80:	066080e7          	jalr	102(ra) # 10000ce2 <shift_test::utils::exit::exit>

10000c84 <core::str::<impl str>::len>:
    #[stable(feature = "rust1", since = "1.0.0")]
    #[rustc_const_stable(feature = "const_str_len", since = "1.39.0")]
    #[cfg_attr(not(test), rustc_diagnostic_item = "str_len")]
    #[must_use]
    #[inline]
    pub const fn len(&self) -> usize {
10000c84:	1141                	addi	sp,sp,-16
10000c86:	c22e                	sw	a1,4(sp)
10000c88:	85aa                	mv	a1,a0
10000c8a:	4512                	lw	a0,4(sp)
10000c8c:	c42e                	sw	a1,8(sp)
10000c8e:	c62a                	sw	a0,12(sp)
        self.as_bytes().len()
    }
10000c90:	0141                	addi	sp,sp,16
10000c92:	8082                	ret

10000c94 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
#[stable(feature = "rust1", since = "1.0.0")]
impl ToOwned for str {
    type Owned = String;

    #[inline]
    fn to_owned(&self) -> String {
10000c94:	7179                	addi	sp,sp,-48
10000c96:	d606                	sw	ra,44(sp)
10000c98:	c42a                	sw	a0,8(sp)
10000c9a:	cc2e                	sw	a1,24(sp)
10000c9c:	ce32                	sw	a2,28(sp)
    #[must_use]
    #[inline(always)]
    #[allow(unused_attributes)]
    pub const fn as_bytes(&self) -> &[u8] {
        // SAFETY: const sound because we transmute two types with the same layout
        unsafe { mem::transmute(self) }
10000c9e:	d22e                	sw	a1,36(sp)
10000ca0:	d432                	sw	a2,40(sp)
10000ca2:	0068                	addi	a0,sp,12

    #[cfg(not(no_global_oom_handling))]
    #[allow(missing_docs)]
    #[inline]
    pub fn to_vec<T: ConvertVec, A: Allocator>(s: &[T], alloc: A) -> Vec<T, A> {
        T::to_vec(s, alloc)
10000ca4:	00005097          	auipc	ra,0x5
10000ca8:	b72080e7          	jalr	-1166(ra) # 10005816 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10000cac:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10000cae:	4552                	lw	a0,20(sp)
10000cb0:	c588                	sw	a0,8(a1)
10000cb2:	4542                	lw	a0,16(sp)
10000cb4:	c1c8                	sw	a0,4(a1)
10000cb6:	4532                	lw	a0,12(sp)
10000cb8:	c188                	sw	a0,0(a1)
        unsafe { String::from_utf8_unchecked(self.as_bytes().to_owned()) }
    }
10000cba:	50b2                	lw	ra,44(sp)
10000cbc:	6145                	addi	sp,sp,48
10000cbe:	8082                	ret

10000cc0 <core::fmt::rt::Argument::new_display>:
            },
        }
    }

    #[inline]
    pub fn new_display<T: Display>(x: &T) -> Argument<'_> {
10000cc0:	1141                	addi	sp,sp,-16
10000cc2:	c02e                	sw	a1,0(sp)
10000cc4:	85aa                	mv	a1,a0
10000cc6:	4502                	lw	a0,0(sp)
10000cc8:	c62a                	sw	a0,12(sp)
            ty: ArgumentType::Placeholder {
10000cca:	c22a                	sw	a0,4(sp)
10000ccc:	10008537          	lui	a0,0x10008
10000cd0:	1dc50513          	addi	a0,a0,476 # 100081dc <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>
10000cd4:	c42a                	sw	a0,8(sp)
        Argument {
10000cd6:	4522                	lw	a0,8(sp)
10000cd8:	c1c8                	sw	a0,4(a1)
10000cda:	4512                	lw	a0,4(sp)
10000cdc:	c188                	sw	a0,0(a1)
        Self::new(x, Display::fmt)
    }
10000cde:	0141                	addi	sp,sp,16
10000ce0:	8082                	ret

10000ce2 <shift_test::utils::exit::exit>:

unsafe extern "C" {
    fn _exit(status: c_int);
}

pub fn exit(status: i32) -> ! {
10000ce2:	1141                	addi	sp,sp,-16
10000ce4:	c606                	sw	ra,12(sp)
10000ce6:	c22a                	sw	a0,4(sp)
10000ce8:	c42a                	sw	a0,8(sp)
    unsafe {
        // This should prevent any interrupts
        freertos_rs_enter_critical();
10000cea:	00004097          	auipc	ra,0x4
10000cee:	912080e7          	jalr	-1774(ra) # 100045fc <freertos_rs_enter_critical>
10000cf2:	4512                	lw	a0,4(sp)
        _exit(status);
10000cf4:	00001097          	auipc	ra,0x1
10000cf8:	c2c080e7          	jalr	-980(ra) # 10001920 <_exit>
10000cfc:	a009                	j	10000cfe <shift_test::utils::exit::exit+0x1c>

        #[allow(clippy::empty_loop)]
        loop {}
10000cfe:	a001                	j	10000cfe <shift_test::utils::exit::exit+0x1c>

10000d00 <shift_test::checkpoint::return_to_checkpoint>:
    pub ret_addr: u32,
}

/// Restart execution from the last checkpoint
/// This function can be called from exception handler, therefore no CFCSS protection
pub unsafe fn return_to_checkpoint(error: &'static str) -> ! {
10000d00:	715d                	addi	sp,sp,-80
10000d02:	c686                	sw	ra,76(sp)
10000d04:	c82e                	sw	a1,16(sp)
10000d06:	c62a                	sw	a0,12(sp)
10000d08:	ce2a                	sw	a0,28(sp)
10000d0a:	d02e                	sw	a1,32(sp)
10000d0c:	10009537          	lui	a0,0x10009
10000d10:	10750513          	addi	a0,a0,263 # 10009107 <.Lanon.bc1388bfb7f416f0b07f73abae32c01b.0>
10000d14:	c42a                	sw	a0,8(sp)
10000d16:	de2a                	sw	a0,60(sp)
10000d18:	45d9                	li	a1,22
10000d1a:	c0ae                	sw	a1,64(sp)
10000d1c:	c2aa                	sw	a0,68(sp)
10000d1e:	c4ae                	sw	a1,72(sp)
}

#[inline(always)]
pub fn _print(string: &str) {
    unsafe {
        puts(string.as_ptr(), string.len());
10000d20:	00000097          	auipc	ra,0x0
10000d24:	f64080e7          	jalr	-156(ra) # 10000c84 <core::str::<impl str>::len>
10000d28:	85aa                	mv	a1,a0
10000d2a:	4522                	lw	a0,8(sp)
10000d2c:	00001097          	auipc	ra,0x1
10000d30:	b34080e7          	jalr	-1228(ra) # 10001860 <puts>
10000d34:	45c2                	lw	a1,16(sp)
10000d36:	4532                	lw	a0,12(sp)
10000d38:	d22a                	sw	a0,36(sp)
10000d3a:	d42e                	sw	a1,40(sp)
10000d3c:	da2a                	sw	a0,52(sp)
10000d3e:	dc2e                	sw	a1,56(sp)
        puts(string.as_ptr(), string.len());
10000d40:	00000097          	auipc	ra,0x0
10000d44:	f44080e7          	jalr	-188(ra) # 10000c84 <core::str::<impl str>::len>
10000d48:	85aa                	mv	a1,a0
10000d4a:	4532                	lw	a0,12(sp)
10000d4c:	00001097          	auipc	ra,0x1
10000d50:	b14080e7          	jalr	-1260(ra) # 10001860 <puts>
10000d54:	10009537          	lui	a0,0x10009
10000d58:	15450513          	addi	a0,a0,340 # 10009154 <.Lanon.bc1388bfb7f416f0b07f73abae32c01b.5>
10000d5c:	d62a                	sw	a0,44(sp)
10000d5e:	4585                	li	a1,1
10000d60:	d82e                	sw	a1,48(sp)
        puts("\n".as_ptr(), 1);
10000d62:	00001097          	auipc	ra,0x1
10000d66:	afe080e7          	jalr	-1282(ra) # 10001860 <puts>
    println!("Return to checkpoint: ", error);
    unsafe {
        freertos_rs_enter_critical();
10000d6a:	00004097          	auipc	ra,0x4
10000d6e:	892080e7          	jalr	-1902(ra) # 100045fc <freertos_rs_enter_critical>
10000d72:	4532                	lw	a0,12(sp)
10000d74:	45c2                	lw	a1,16(sp)

        ERROR = Some(error);
10000d76:	ca2a                	sw	a0,20(sp)
10000d78:	cc2e                	sw	a1,24(sp)
10000d7a:	1000c537          	lui	a0,0x1000c
10000d7e:	ce050513          	addi	a0,a0,-800 # 1000bce0 <shift_test::checkpoint::ERROR>
10000d82:	c10d                	beqz	a0,10000da4 <shift_test::checkpoint::return_to_checkpoint+0xa4>
10000d84:	a009                	j	10000d86 <shift_test::checkpoint::return_to_checkpoint+0x86>
10000d86:	4652                	lw	a2,20(sp)
10000d88:	4562                	lw	a0,24(sp)
10000d8a:	1000c5b7          	lui	a1,0x1000c
10000d8e:	cec5a023          	sw	a2,-800(a1) # 1000bce0 <shift_test::checkpoint::ERROR>
10000d92:	ce058593          	addi	a1,a1,-800
10000d96:	c1c8                	sw	a0,4(a1)

        asm!(
            "jr {addr}",
            addr = in(reg) CHECKPOINT.ret_addr,
10000d98:	1000c537          	lui	a0,0x1000c
10000d9c:	c4c50513          	addi	a0,a0,-948 # 1000bc4c <CHECKPOINT>
10000da0:	e911                	bnez	a0,10000db4 <shift_test::checkpoint::return_to_checkpoint+0xb4>
10000da2:	a00d                	j	10000dc4 <shift_test::checkpoint::return_to_checkpoint+0xc4>
        ERROR = Some(error);
10000da4:	10009537          	lui	a0,0x10009
10000da8:	13450513          	addi	a0,a0,308 # 10009134 <.Lanon.bc1388bfb7f416f0b07f73abae32c01b.2>
10000dac:	00006097          	auipc	ra,0x6
10000db0:	92c080e7          	jalr	-1748(ra) # 100066d8 <core::panicking::panic_null_pointer_dereference>
            addr = in(reg) CHECKPOINT.ret_addr,
10000db4:	1000c537          	lui	a0,0x1000c
10000db8:	c4c50513          	addi	a0,a0,-948 # 1000bc4c <CHECKPOINT>
10000dbc:	08452503          	lw	a0,132(a0)
        asm!(
10000dc0:	8502                	jr	a0
10000dc2:	0000                	unimp
            addr = in(reg) CHECKPOINT.ret_addr,
10000dc4:	10009537          	lui	a0,0x10009
10000dc8:	14450513          	addi	a0,a0,324 # 10009144 <.Lanon.bc1388bfb7f416f0b07f73abae32c01b.3>
10000dcc:	00006097          	auipc	ra,0x6
10000dd0:	90c080e7          	jalr	-1780(ra) # 100066d8 <core::panicking::panic_null_pointer_dereference>

10000dd4 <shift_test::utils::time::cycles>:
unsafe extern "C" {
    fn get_cycles() -> u64;
}

pub fn cycles() -> u64 {
10000dd4:	1141                	addi	sp,sp,-16
10000dd6:	c606                	sw	ra,12(sp)
    unsafe { get_cycles() }
10000dd8:	00001097          	auipc	ra,0x1
10000ddc:	ada080e7          	jalr	-1318(ra) # 100018b2 <get_cycles>
}
10000de0:	40b2                	lw	ra,12(sp)
10000de2:	0141                	addi	sp,sp,16
10000de4:	8082                	ret

10000de6 <alloc::alloc::alloc_zeroed>:
/// ```
#[stable(feature = "global_alloc", since = "1.28.0")]
#[must_use = "losing the pointer will leak memory"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10000de6:	1101                	addi	sp,sp,-32
10000de8:	ce06                	sw	ra,28(sp)
10000dea:	c02a                	sw	a0,0(sp)
10000dec:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000dee:	1000c537          	lui	a0,0x1000c
10000df2:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000df6:	c62a                	sw	a0,12(sp)
10000df8:	a009                	j	10000dfa <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10000dfa:	1000c537          	lui	a0,0x1000c
10000dfe:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000e02:	4585                	li	a1,1
10000e04:	4601                	li	a2,0
10000e06:	00000097          	auipc	ra,0x0
10000e0a:	bd0080e7          	jalr	-1072(ra) # 100009d6 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000e0e:	a009                	j	10000e10 <alloc::alloc::alloc_zeroed+0x2a>
        );
        intrinsics::volatile_load(src)
10000e10:	1000c537          	lui	a0,0x1000c
10000e14:	ce954503          	lbu	a0,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000e18:	00a109a3          	sb	a0,19(sp)
10000e1c:	858a                	mv	a1,sp
    unsafe {
        // Make sure we don't accidentally allow omitting the allocator shim in
        // stable code until it is actually stabilized.
        core::ptr::read_volatile(&__rust_no_alloc_shim_is_unstable);

        __rust_alloc_zeroed(layout.size(), layout.align())
10000e1e:	ca2e                	sw	a1,20(sp)
10000e20:	4512                	lw	a0,4(sp)
10000e22:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000e24:	4582                	lw	a1,0(sp)
10000e26:	c42e                	sw	a1,8(sp)
10000e28:	45a2                	lw	a1,8(sp)
10000e2a:	fffff097          	auipc	ra,0xfffff
10000e2e:	73e080e7          	jalr	1854(ra) # 10000568 <__rust_alloc_zeroed>
    }
}
10000e32:	40f2                	lw	ra,28(sp)
10000e34:	6105                	addi	sp,sp,32
10000e36:	8082                	ret

10000e38 <alloc::alloc::exchange_malloc>:
/// The allocator for `Box`.
#[cfg(all(not(no_global_oom_handling), not(test)))]
#[lang = "exchange_malloc"]
#[inline]
#[cfg_attr(miri, track_caller)] // even without panics, this helps for Miri backtraces
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10000e38:	7179                	addi	sp,sp,-48
10000e3a:	d606                	sw	ra,44(sp)
10000e3c:	c02e                	sw	a1,0(sp)
10000e3e:	c22a                	sw	a0,4(sp)
10000e40:	c82a                	sw	a0,16(sp)
10000e42:	ca2e                	sw	a1,20(sp)
10000e44:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10000e46:	cc2a                	sw	a0,24(sp)
10000e48:	a009                	j	10000e4a <alloc::alloc::exchange_malloc+0x12>
10000e4a:	4582                	lw	a1,0(sp)
10000e4c:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000e4e:	00000097          	auipc	ra,0x0
10000e52:	4ae080e7          	jalr	1198(ra) # 100012fc <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000e56:	a009                	j	10000e58 <alloc::alloc::exchange_malloc+0x20>
10000e58:	4612                	lw	a2,4(sp)
10000e5a:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10000e5c:	ce2e                	sw	a1,28(sp)
10000e5e:	d032                	sw	a2,32(sp)
10000e60:	4505                	li	a0,1
10000e62:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10000e64:	00000097          	auipc	ra,0x0
10000e68:	07e080e7          	jalr	126(ra) # 10000ee2 <alloc::alloc::Global::alloc_impl>
10000e6c:	c42a                	sw	a0,8(sp)
10000e6e:	c62e                	sw	a1,12(sp)
    let layout = unsafe { Layout::from_size_align_unchecked(size, align) };
    match Global.allocate(layout) {
10000e70:	4522                	lw	a0,8(sp)
10000e72:	c909                	beqz	a0,10000e84 <alloc::alloc::exchange_malloc+0x4c>
10000e74:	a009                	j	10000e76 <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10000e76:	4522                	lw	a0,8(sp)
10000e78:	45b2                	lw	a1,12(sp)
10000e7a:	d22a                	sw	a0,36(sp)
10000e7c:	d42e                	sw	a1,40(sp)
        Err(_) => handle_alloc_error(layout),
    }
}
10000e7e:	50b2                	lw	ra,44(sp)
10000e80:	6145                	addi	sp,sp,48
10000e82:	8082                	ret
10000e84:	4592                	lw	a1,4(sp)
10000e86:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10000e88:	00005097          	auipc	ra,0x5
10000e8c:	ebe080e7          	jalr	-322(ra) # 10005d46 <alloc::alloc::handle_alloc_error>

10000e90 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10000e90:	1101                	addi	sp,sp,-32
10000e92:	ce06                	sw	ra,28(sp)
10000e94:	c02a                	sw	a0,0(sp)
10000e96:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10000e98:	1000c537          	lui	a0,0x1000c
10000e9c:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000ea0:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10000ea2:	a009                	j	10000ea4 <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10000ea4:	1000c537          	lui	a0,0x1000c
10000ea8:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000eac:	4585                	li	a1,1
10000eae:	4601                	li	a2,0
10000eb0:	00000097          	auipc	ra,0x0
10000eb4:	b26080e7          	jalr	-1242(ra) # 100009d6 <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10000eb8:	a009                	j	10000eba <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10000eba:	1000c537          	lui	a0,0x1000c
10000ebe:	ce954503          	lbu	a0,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10000ec2:	00a109a3          	sb	a0,19(sp)
10000ec6:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10000ec8:	ca2e                	sw	a1,20(sp)
        self.size
10000eca:	4512                	lw	a0,4(sp)
10000ecc:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10000ece:	4582                	lw	a1,0(sp)
10000ed0:	c42e                	sw	a1,8(sp)
10000ed2:	45a2                	lw	a1,8(sp)
10000ed4:	fffff097          	auipc	ra,0xfffff
10000ed8:	5ea080e7          	jalr	1514(ra) # 100004be <__rust_alloc>
}
10000edc:	40f2                	lw	ra,28(sp)
10000ede:	6105                	addi	sp,sp,32
10000ee0:	8082                	ret

10000ee2 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10000ee2:	7175                	addi	sp,sp,-144
10000ee4:	c706                	sw	ra,140(sp)
10000ee6:	8736                	mv	a4,a3
10000ee8:	ca3a                	sw	a4,20(sp)
10000eea:	ce2e                	sw	a1,28(sp)
10000eec:	d032                	sw	a2,32(sp)
10000eee:	de2a                	sw	a0,60(sp)
10000ef0:	04d10123          	sb	a3,66(sp)
10000ef4:	4501                	li	a0,0
    /// but `let slice = NonNull::from(&x[..]);` would be a better way to write code like this.)
    #[stable(feature = "nonnull_slice_from_raw_parts", since = "1.70.0")]
    #[rustc_const_stable(feature = "const_slice_from_raw_parts_mut", since = "1.83.0")]
    #[must_use]
    #[inline]
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10000ef6:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10000ef8:	c4aa                	sw	a0,72(sp)
10000efa:	0868                	addi	a0,sp,28
        match layout.size() {
10000efc:	caaa                	sw	a0,84(sp)
        self.size
10000efe:	5502                	lw	a0,32(sp)
10000f00:	cc2a                	sw	a0,24(sp)
10000f02:	ccaa                	sw	a0,88(sp)
10000f04:	ed11                	bnez	a0,10000f20 <alloc::alloc::Global::alloc_impl+0x3e>
10000f06:	a009                	j	10000f08 <alloc::alloc::Global::alloc_impl+0x26>
10000f08:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000f0a:	ceaa                	sw	a0,92(sp)
    /// some other means.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[must_use]
    #[inline]
    pub const fn dangling(&self) -> NonNull<u8> {
        NonNull::without_provenance(self.align.as_nonzero())
10000f0c:	4572                	lw	a0,28(sp)
10000f0e:	c62a                	sw	a0,12(sp)
10000f10:	85aa                	mv	a1,a0
10000f12:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10000f14:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000f16:	d2aa                	sw	a0,100(sp)
#[inline]
pub const fn from_raw_parts_mut<T: ?Sized>(
    data_pointer: *mut impl Thin,
    metadata: <T as Pointee>::Metadata,
) -> *mut T {
    aggregate_raw_ptr(data_pointer, metadata)
10000f18:	d4aa                	sw	a0,104(sp)
10000f1a:	4501                	li	a0,0
10000f1c:	d6aa                	sw	a0,108(sp)
10000f1e:	a029                	j	10000f28 <alloc::alloc::Global::alloc_impl+0x46>
10000f20:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000f22:	8905                	andi	a0,a0,1
10000f24:	e915                	bnez	a0,10000f58 <alloc::alloc::Global::alloc_impl+0x76>
10000f26:	a00d                	j	10000f48 <alloc::alloc::Global::alloc_impl+0x66>
10000f28:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10000f2a:	00000097          	auipc	ra,0x0
10000f2e:	400080e7          	jalr	1024(ra) # 1000132a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000f32:	a009                	j	10000f34 <alloc::alloc::Global::alloc_impl+0x52>
10000f34:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10000f36:	d22a                	sw	a0,36(sp)
10000f38:	4501                	li	a0,0
10000f3a:	d42a                	sw	a0,40(sp)
10000f3c:	a009                	j	10000f3e <alloc::alloc::Global::alloc_impl+0x5c>
    }
10000f3e:	5512                	lw	a0,36(sp)
10000f40:	55a2                	lw	a1,40(sp)
10000f42:	40ba                	lw	ra,140(sp)
10000f44:	6149                	addi	sp,sp,144
10000f46:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10000f48:	4572                	lw	a0,28(sp)
10000f4a:	5582                	lw	a1,32(sp)
10000f4c:	00000097          	auipc	ra,0x0
10000f50:	f44080e7          	jalr	-188(ra) # 10000e90 <alloc::alloc::alloc>
10000f54:	d62a                	sw	a0,44(sp)
10000f56:	a809                	j	10000f68 <alloc::alloc::Global::alloc_impl+0x86>
10000f58:	4572                	lw	a0,28(sp)
10000f5a:	5582                	lw	a1,32(sp)
10000f5c:	00000097          	auipc	ra,0x0
10000f60:	e8a080e7          	jalr	-374(ra) # 10000de6 <alloc::alloc::alloc_zeroed>
10000f64:	d62a                	sw	a0,44(sp)
10000f66:	a009                	j	10000f68 <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000f68:	5532                	lw	a0,44(sp)
10000f6a:	c42a                	sw	a0,8(sp)
10000f6c:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10000f6e:	ed19                	bnez	a0,10000f8c <alloc::alloc::Global::alloc_impl+0xaa>
10000f70:	a009                	j	10000f72 <alloc::alloc::Global::alloc_impl+0x90>
10000f72:	4501                	li	a0,0
            None
10000f74:	dc2a                	sw	a0,56(sp)
    #[inline]
    #[stable(feature = "rust1", since = "1.0.0")]
    pub fn ok_or<E>(self, err: E) -> Result<T, E> {
        match self {
            Some(v) => Ok(v),
            None => Err(err),
10000f76:	da2a                	sw	a0,52(sp)
impl<T, E, F: From<E>> ops::FromResidual<Result<convert::Infallible, E>> for Result<T, F> {
    #[inline]
    #[track_caller]
    fn from_residual(residual: Result<convert::Infallible, E>) -> Self {
        match residual {
            Err(e) => Err(From::from(e)),
10000f78:	10009537          	lui	a0,0x10009
10000f7c:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10000f80:	b7850513          	addi	a0,a0,-1160
10000f84:	4148                	lw	a0,4(a0)
10000f86:	d22e                	sw	a1,36(sp)
10000f88:	d42a                	sw	a0,40(sp)
    }
10000f8a:	bf55                	j	10000f3e <alloc::alloc::Global::alloc_impl+0x5c>
10000f8c:	a009                	j	10000f8e <alloc::alloc::Global::alloc_impl+0xac>
10000f8e:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10000f90:	00000097          	auipc	ra,0x0
10000f94:	39a080e7          	jalr	922(ra) # 1000132a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000f98:	a009                	j	10000f9a <alloc::alloc::Global::alloc_impl+0xb8>
10000f9a:	4562                	lw	a0,24(sp)
10000f9c:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10000f9e:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10000fa0:	55e2                	lw	a1,56(sp)
10000fa2:	daae                	sw	a1,116(sp)
10000fa4:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10000fa6:	55d2                	lw	a1,52(sp)
10000fa8:	dcae                	sw	a1,120(sp)
10000faa:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10000fac:	55c2                	lw	a1,48(sp)
10000fae:	c22e                	sw	a1,4(sp)
10000fb0:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10000fb2:	c12e                	sw	a1,128(sp)
10000fb4:	c32e                	sw	a1,132(sp)
10000fb6:	c52a                	sw	a0,136(sp)
10000fb8:	a009                	j	10000fba <alloc::alloc::Global::alloc_impl+0xd8>
10000fba:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10000fbc:	00000097          	auipc	ra,0x0
10000fc0:	36e080e7          	jalr	878(ra) # 1000132a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10000fc4:	a009                	j	10000fc6 <alloc::alloc::Global::alloc_impl+0xe4>
10000fc6:	4562                	lw	a0,24(sp)
10000fc8:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10000fca:	d22e                	sw	a1,36(sp)
10000fcc:	d42a                	sw	a0,40(sp)
            },
10000fce:	bf85                	j	10000f3e <alloc::alloc::Global::alloc_impl+0x5c>

10000fd0 <shift_test::benchmarks::freertos::benchmarks::{{closure}}>:
    Task::new().name("Baseline tests").start(|_| {
10000fd0:	7155                	addi	sp,sp,-208
10000fd2:	c786                	sw	ra,204(sp)
10000fd4:	daaa                	sw	a0,116(sp)
10000fd6:	10009537          	lui	a0,0x10009
10000fda:	15550513          	addi	a0,a0,341 # 10009155 <.Lanon.09773ff706f7516c26af1bfca721b9d5.0>
10000fde:	c02a                	sw	a0,0(sp)
10000fe0:	db2a                	sw	a0,180(sp)
10000fe2:	45d1                	li	a1,20
10000fe4:	dd2e                	sw	a1,184(sp)
10000fe6:	c3aa                	sw	a0,196(sp)
10000fe8:	c5ae                	sw	a1,200(sp)
        puts(string.as_ptr(), string.len());
10000fea:	00000097          	auipc	ra,0x0
10000fee:	c9a080e7          	jalr	-870(ra) # 10000c84 <core::str::<impl str>::len>
10000ff2:	85aa                	mv	a1,a0
10000ff4:	4502                	lw	a0,0(sp)
10000ff6:	00001097          	auipc	ra,0x1
10000ffa:	86a080e7          	jalr	-1942(ra) # 10001860 <puts>
10000ffe:	10009537          	lui	a0,0x10009
10001002:	18050513          	addi	a0,a0,384 # 10009180 <.Lanon.09773ff706f7516c26af1bfca721b9d5.4>
10001006:	d22a                	sw	a0,36(sp)
10001008:	df2a                	sw	a0,188(sp)
1000100a:	4585                	li	a1,1
1000100c:	d02e                	sw	a1,32(sp)
1000100e:	c1ae                	sw	a1,192(sp)
        puts("\n".as_ptr(), 1);
10001010:	00001097          	auipc	ra,0x1
10001014:	850080e7          	jalr	-1968(ra) # 10001860 <puts>
            let start = utils::time::cycles();
10001018:	00000097          	auipc	ra,0x0
1000101c:	dbc080e7          	jalr	-580(ra) # 10000dd4 <shift_test::utils::time::cycles>
10001020:	c42a                	sw	a0,8(sp)
10001022:	c22e                	sw	a1,4(sp)
10001024:	deae                	sw	a1,124(sp)
10001026:	dcaa                	sw	a0,120(sp)
            fib::test();
10001028:	00000097          	auipc	ra,0x0
1000102c:	382080e7          	jalr	898(ra) # 100013aa <shift_test::benchmarks::noprot::fib::test>
            let diff = utils::time::cycles() - start;
10001030:	00000097          	auipc	ra,0x0
10001034:	da4080e7          	jalr	-604(ra) # 10000dd4 <shift_test::utils::time::cycles>
10001038:	4712                	lw	a4,4(sp)
1000103a:	4622                	lw	a2,8(sp)
1000103c:	c62a                	sw	a0,12(sp)
1000103e:	852e                	mv	a0,a1
10001040:	45b2                	lw	a1,12(sp)
10001042:	00c5b6b3          	sltu	a3,a1,a2
10001046:	8d19                	sub	a0,a0,a4
10001048:	8d15                	sub	a0,a0,a3
1000104a:	8d91                	sub	a1,a1,a2
1000104c:	d42e                	sw	a1,40(sp)
1000104e:	d62a                	sw	a0,44(sp)
10001050:	10a8                	addi	a0,sp,104
10001052:	102c                	addi	a1,sp,40
            println!(&format!("Cycles: {}", diff));
10001054:	00000097          	auipc	ra,0x0
10001058:	c6c080e7          	jalr	-916(ra) # 10000cc0 <core::fmt::rt::Argument::new_display>
1000105c:	5536                	lw	a0,108(sp)
1000105e:	d2aa                	sw	a0,100(sp)
10001060:	5526                	lw	a0,104(sp)
10001062:	d0aa                	sw	a0,96(sp)
10001064:	100095b7          	lui	a1,0x10009
10001068:	16c58593          	addi	a1,a1,364 # 1000916c <.Lanon.09773ff706f7516c26af1bfca721b9d5.2>
1000106c:	00a8                	addi	a0,sp,72
1000106e:	c82a                	sw	a0,16(sp)
10001070:	1090                	addi	a2,sp,96
10001072:	00004097          	auipc	ra,0x4
10001076:	670080e7          	jalr	1648(ra) # 100056e2 <core::fmt::Arguments::new_v1>
1000107a:	45c2                	lw	a1,16(sp)
1000107c:	1868                	addi	a0,sp,60
1000107e:	fffff097          	auipc	ra,0xfffff
10001082:	2b2080e7          	jalr	690(ra) # 10000330 <alloc::fmt::format>
///   ```
#[unstable(feature = "hint_must_use", issue = "94745")]
#[must_use] // <-- :)
#[inline(always)]
pub const fn must_use<T>(value: T) -> T {
    value
10001086:	4516                	lw	a0,68(sp)
10001088:	dc2a                	sw	a0,56(sp)
1000108a:	4506                	lw	a0,64(sp)
1000108c:	da2a                	sw	a0,52(sp)
1000108e:	5572                	lw	a0,60(sp)
10001090:	d82a                	sw	a0,48(sp)
10001092:	1808                	addi	a0,sp,48
10001094:	cc2a                	sw	a0,24(sp)
10001096:	fffff097          	auipc	ra,0xfffff
1000109a:	206080e7          	jalr	518(ra) # 1000029c <<alloc::string::String as core::ops::deref::Deref>::deref>
1000109e:	ca2a                	sw	a0,20(sp)
100010a0:	cf2a                	sw	a0,156(sp)
100010a2:	d12e                	sw	a1,160(sp)
100010a4:	d72a                	sw	a0,172(sp)
100010a6:	d92e                	sw	a1,176(sp)
        puts(string.as_ptr(), string.len());
100010a8:	00000097          	auipc	ra,0x0
100010ac:	bdc080e7          	jalr	-1060(ra) # 10000c84 <core::str::<impl str>::len>
100010b0:	85aa                	mv	a1,a0
100010b2:	4552                	lw	a0,20(sp)
100010b4:	00000097          	auipc	ra,0x0
100010b8:	7ac080e7          	jalr	1964(ra) # 10001860 <puts>
100010bc:	5582                	lw	a1,32(sp)
100010be:	5512                	lw	a0,36(sp)
100010c0:	d32a                	sw	a0,164(sp)
100010c2:	d52e                	sw	a1,168(sp)
        puts("\n".as_ptr(), 1);
100010c4:	00000097          	auipc	ra,0x0
100010c8:	79c080e7          	jalr	1948(ra) # 10001860 <puts>
100010cc:	4562                	lw	a0,24(sp)
    ($last:expr) => {
        #[cfg(feature = "dbg_prints")]
        {
            use $crate::utils::{print::_println};

            _println($last);
100010ce:	00004097          	auipc	ra,0x4
100010d2:	6be080e7          	jalr	1726(ra) # 1000578c <core::ptr::drop_in_place<alloc::string::String>>
100010d6:	10009537          	lui	a0,0x10009
100010da:	17450513          	addi	a0,a0,372 # 10009174 <.Lanon.09773ff706f7516c26af1bfca721b9d5.3>
100010de:	ce2a                	sw	a0,28(sp)
100010e0:	c32a                	sw	a0,132(sp)
100010e2:	45b1                	li	a1,12
100010e4:	c52e                	sw	a1,136(sp)
100010e6:	cb2a                	sw	a0,148(sp)
100010e8:	cd2e                	sw	a1,152(sp)
        puts(string.as_ptr(), string.len());
100010ea:	00000097          	auipc	ra,0x0
100010ee:	b9a080e7          	jalr	-1126(ra) # 10000c84 <core::str::<impl str>::len>
100010f2:	85aa                	mv	a1,a0
100010f4:	4572                	lw	a0,28(sp)
100010f6:	00000097          	auipc	ra,0x0
100010fa:	76a080e7          	jalr	1898(ra) # 10001860 <puts>
100010fe:	5582                	lw	a1,32(sp)
10001100:	5512                	lw	a0,36(sp)
10001102:	c72a                	sw	a0,140(sp)
10001104:	c92e                	sw	a1,144(sp)
        puts("\n".as_ptr(), 1);
10001106:	00000097          	auipc	ra,0x0
1000110a:	75a080e7          	jalr	1882(ra) # 10001860 <puts>
1000110e:	4501                	li	a0,0
        exit(0);
10001110:	00000097          	auipc	ra,0x0
10001114:	bd2080e7          	jalr	-1070(ra) # 10000ce2 <shift_test::utils::exit::exit>

10001118 <vApplicationMallocFailedHook>:
use freertos_rust::{FreeRtosCharPtr, FreeRtosTaskHandle};

use crate::println;

#[unsafe(no_mangle)]
fn vApplicationMallocFailedHook() {
10001118:	1101                	addi	sp,sp,-32
1000111a:	ce06                	sw	ra,28(sp)
1000111c:	10009537          	lui	a0,0x10009
10001120:	18150513          	addi	a0,a0,385 # 10009181 <.Lanon.7c36272dd584fc217ec871c511a976a1.0>
10001124:	c02a                	sw	a0,0(sp)
10001126:	c22a                	sw	a0,4(sp)
10001128:	45b5                	li	a1,13
1000112a:	c42e                	sw	a1,8(sp)
1000112c:	ca2a                	sw	a0,20(sp)
1000112e:	cc2e                	sw	a1,24(sp)
        puts(string.as_ptr(), string.len());
10001130:	00000097          	auipc	ra,0x0
10001134:	b54080e7          	jalr	-1196(ra) # 10000c84 <core::str::<impl str>::len>
10001138:	85aa                	mv	a1,a0
1000113a:	4502                	lw	a0,0(sp)
1000113c:	00000097          	auipc	ra,0x0
10001140:	724080e7          	jalr	1828(ra) # 10001860 <puts>
10001144:	10009537          	lui	a0,0x10009
10001148:	19c50513          	addi	a0,a0,412 # 1000919c <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
1000114c:	c62a                	sw	a0,12(sp)
1000114e:	4585                	li	a1,1
10001150:	c82e                	sw	a1,16(sp)
        puts("\n".as_ptr(), 1);
10001152:	00000097          	auipc	ra,0x0
10001156:	70e080e7          	jalr	1806(ra) # 10001860 <puts>
    println!("Malloc failed");
}
1000115a:	40f2                	lw	ra,28(sp)
1000115c:	6105                	addi	sp,sp,32
1000115e:	8082                	ret

10001160 <vApplicationStackOverflowHook>:

#[unsafe(no_mangle)]
fn vApplicationStackOverflowHook(_pxTask: FreeRtosTaskHandle, pcTaskName: FreeRtosCharPtr) {
10001160:	7179                	addi	sp,sp,-48
10001162:	d606                	sw	ra,44(sp)
10001164:	c62a                	sw	a0,12(sp)
10001166:	c82e                	sw	a1,16(sp)
10001168:	10009537          	lui	a0,0x10009
1000116c:	18e50513          	addi	a0,a0,398 # 1000918e <.Lanon.7c36272dd584fc217ec871c511a976a1.1>
10001170:	c42a                	sw	a0,8(sp)
10001172:	ca2a                	sw	a0,20(sp)
10001174:	45b9                	li	a1,14
10001176:	cc2e                	sw	a1,24(sp)
10001178:	d22a                	sw	a0,36(sp)
1000117a:	d42e                	sw	a1,40(sp)
        puts(string.as_ptr(), string.len());
1000117c:	00000097          	auipc	ra,0x0
10001180:	b08080e7          	jalr	-1272(ra) # 10000c84 <core::str::<impl str>::len>
10001184:	85aa                	mv	a1,a0
10001186:	4522                	lw	a0,8(sp)
10001188:	00000097          	auipc	ra,0x0
1000118c:	6d8080e7          	jalr	1752(ra) # 10001860 <puts>
10001190:	10009537          	lui	a0,0x10009
10001194:	19c50513          	addi	a0,a0,412 # 1000919c <.Lanon.7c36272dd584fc217ec871c511a976a1.2>
10001198:	ce2a                	sw	a0,28(sp)
1000119a:	4585                	li	a1,1
1000119c:	d02e                	sw	a1,32(sp)
        puts("\n".as_ptr(), 1);
1000119e:	00000097          	auipc	ra,0x0
100011a2:	6c2080e7          	jalr	1730(ra) # 10001860 <puts>
    // println(&format!("Stack overflow: {:?}", pcTaskName));
    println!("Stack overflow");
}
100011a6:	50b2                	lw	ra,44(sp)
100011a8:	6145                	addi	sp,sp,48
100011aa:	8082                	ret

100011ac <vApplicationTickHook>:

#[unsafe(no_mangle)]
fn vApplicationIdleHook() {}

#[unsafe(no_mangle)]
fn vApplicationTickHook() {}
100011ac:	8082                	ret

100011ae <core::slice::raw::from_raw_parts::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100011ae:	711d                	addi	sp,sp,-96
100011b0:	ca36                	sw	a3,20(sp)
100011b2:	cc32                	sw	a2,24(sp)
100011b4:	ce2e                	sw	a1,28(sp)
100011b6:	d02a                	sw	a0,32(sp)
100011b8:	c0aa                	sw	a0,64(sp)
100011ba:	c2ae                	sw	a1,68(sp)
100011bc:	c4b2                	sw	a2,72(sp)
100011be:	c6b6                	sw	a3,76(sp)
100011c0:	4581                	li	a1,0
    is_zst: bool,
100011c2:	04b10923          	sb	a1,82(sp)
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
100011c6:	04b109a3          	sb	a1,83(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100011ca:	100095b7          	lui	a1,0x10009
100011ce:	1c858593          	addi	a1,a1,456 # 100091c8 <.Lanon.8be6501eefe614fc460f5a28a9d3b32c.1>
100011d2:	caae                	sw	a1,84(sp)
                data: *mut () = data as *mut (),
                size: usize = size_of::<T>(),
                align: usize = align_of::<T>(),
                len: usize = len,
            ) =>
            ub_checks::maybe_is_aligned_and_not_null(data, align, false)
100011d4:	ccaa                	sw	a0,88(sp)
            return intrinsics::ctpop(self);
100011d6:	00165513          	srli	a0,a2,0x1
100011da:	555555b7          	lui	a1,0x55555
100011de:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45455555>
100011e2:	8d6d                	and	a0,a0,a1
100011e4:	40a605b3          	sub	a1,a2,a0
100011e8:	33333537          	lui	a0,0x33333
100011ec:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
100011f0:	00c5f533          	and	a0,a1,a2
100011f4:	8189                	srli	a1,a1,0x2
100011f6:	8df1                	and	a1,a1,a2
100011f8:	952e                	add	a0,a0,a1
100011fa:	00455593          	srli	a1,a0,0x4
100011fe:	952e                	add	a0,a0,a1
10001200:	0f0f15b7          	lui	a1,0xf0f1
10001204:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
10001208:	8d6d                	and	a0,a0,a1
1000120a:	010105b7          	lui	a1,0x1010
1000120e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10001212:	02b50533          	mul	a0,a0,a1
10001216:	8161                	srli	a0,a0,0x18
10001218:	ceaa                	sw	a0,92(sp)
1000121a:	4576                	lw	a0,92(sp)
1000121c:	4585                	li	a1,1
        if !align.is_power_of_two() {
1000121e:	00b51b63          	bne	a0,a1,10001234 <core::slice::raw::from_raw_parts::precondition_check+0x86>
10001222:	a009                	j	10001224 <core::slice::raw::from_raw_parts::precondition_check+0x76>
10001224:	5502                	lw	a0,32(sp)
10001226:	45e2                	lw	a1,24(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10001228:	862a                	mv	a2,a0
1000122a:	c832                	sw	a2,16(sp)
        self.addr() & (align - 1) == 0
1000122c:	15fd                	addi	a1,a1,-1
1000122e:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10001230:	cd1d                	beqz	a0,1000126e <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10001232:	a089                	j	10001274 <core::slice::raw::from_raw_parts::precondition_check+0xc6>
        Arguments { pieces, fmt: None, args: &[] }
10001234:	10009537          	lui	a0,0x10009
10001238:	1c850513          	addi	a0,a0,456 # 100091c8 <.Lanon.8be6501eefe614fc460f5a28a9d3b32c.1>
1000123c:	d22a                	sw	a0,36(sp)
1000123e:	4505                	li	a0,1
10001240:	d42a                	sw	a0,40(sp)
10001242:	10009537          	lui	a0,0x10009
10001246:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
1000124a:	b7850513          	addi	a0,a0,-1160
1000124e:	4148                	lw	a0,4(a0)
10001250:	da2e                	sw	a1,52(sp)
10001252:	dc2a                	sw	a0,56(sp)
10001254:	4511                	li	a0,4
10001256:	d62a                	sw	a0,44(sp)
10001258:	4501                	li	a0,0
1000125a:	d82a                	sw	a0,48(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000125c:	100095b7          	lui	a1,0x10009
10001260:	3e458593          	addi	a1,a1,996 # 100093e4 <.Lanon.8be6501eefe614fc460f5a28a9d3b32c.7>
10001264:	1048                	addi	a0,sp,36
10001266:	00005097          	auipc	ra,0x5
1000126a:	32a080e7          	jalr	810(ra) # 10006590 <core::panicking::panic_fmt>
1000126e:	4542                	lw	a0,16(sp)
10001270:	e501                	bnez	a0,10001278 <core::slice::raw::from_raw_parts::precondition_check+0xca>
10001272:	a011                	j	10001276 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001274:	a009                	j	10001276 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10001276:	a0b1                	j	100012c2 <core::slice::raw::from_raw_parts::precondition_check+0x114>
10001278:	4572                	lw	a0,28(sp)
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
1000127a:	00153593          	seqz	a1,a0
1000127e:	c62e                	sw	a1,12(sp)
10001280:	e509                	bnez	a0,1000128a <core::slice::raw::from_raw_parts::precondition_check+0xdc>
10001282:	a009                	j	10001284 <core::slice::raw::from_raw_parts::precondition_check+0xd6>
10001284:	557d                	li	a0,-1
10001286:	de2a                	sw	a0,60(sp)
10001288:	a029                	j	10001292 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
1000128a:	4532                	lw	a0,12(sp)
1000128c:	8905                	andi	a0,a0,1
1000128e:	ed19                	bnez	a0,100012ac <core::slice::raw::from_raw_parts::precondition_check+0xfe>
10001290:	a031                	j	1000129c <core::slice::raw::from_raw_parts::precondition_check+0xee>
10001292:	45d2                	lw	a1,20(sp)
    len <= max_len
10001294:	5572                	lw	a0,60(sp)
                && ub_checks::is_valid_allocation_size(size, len)
10001296:	02b57463          	bgeu	a0,a1,100012be <core::slice::raw::from_raw_parts::precondition_check+0x110>
1000129a:	a00d                	j	100012bc <core::slice::raw::from_raw_parts::precondition_check+0x10e>
1000129c:	45f2                	lw	a1,28(sp)
1000129e:	80000537          	lui	a0,0x80000
100012a2:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6fefffff>
    let max_len = if size == 0 { usize::MAX } else { isize::MAX as usize / size };
100012a4:	02b55533          	divu	a0,a0,a1
100012a8:	de2a                	sw	a0,60(sp)
100012aa:	b7e5                	j	10001292 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
100012ac:	10009537          	lui	a0,0x10009
100012b0:	24450513          	addi	a0,a0,580 # 10009244 <.Lanon.8be6501eefe614fc460f5a28a9d3b32c.3>
100012b4:	00007097          	auipc	ra,0x7
100012b8:	c98080e7          	jalr	-872(ra) # 10007f4c <core::panicking::panic_const::panic_const_div_by_zero>
100012bc:	a019                	j	100012c2 <core::slice::raw::from_raw_parts::precondition_check+0x114>
            }
100012be:	6125                	addi	sp,sp,96
100012c0:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100012c2:	10009537          	lui	a0,0x10009
100012c6:	25450513          	addi	a0,a0,596 # 10009254 <.Lanon.8be6501eefe614fc460f5a28a9d3b32c.4>
100012ca:	11700593          	li	a1,279
100012ce:	00005097          	auipc	ra,0x5
100012d2:	36e080e7          	jalr	878(ra) # 1000663c <core::panicking::panic_nounwind>

100012d6 <core::alloc::layout::Layout::from_size_align_unchecked>:
    pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Self {
100012d6:	1101                	addi	sp,sp,-32
100012d8:	ce06                	sw	ra,28(sp)
100012da:	c62e                	sw	a1,12(sp)
100012dc:	c82a                	sw	a0,16(sp)
100012de:	ca2a                	sw	a0,20(sp)
100012e0:	cc2e                	sw	a1,24(sp)
            if ::core::ub_checks::$kind() {
100012e2:	a009                	j	100012e4 <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
100012e4:	45b2                	lw	a1,12(sp)
100012e6:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
100012e8:	00000097          	auipc	ra,0x0
100012ec:	014080e7          	jalr	20(ra) # 100012fc <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100012f0:	a009                	j	100012f2 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
100012f2:	45c2                	lw	a1,16(sp)
100012f4:	4532                	lw	a0,12(sp)
    }
100012f6:	40f2                	lw	ra,28(sp)
100012f8:	6105                	addi	sp,sp,32
100012fa:	8082                	ret

100012fc <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100012fc:	1141                	addi	sp,sp,-16
100012fe:	c606                	sw	ra,12(sp)
10001300:	c22a                	sw	a0,4(sp)
10001302:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10001304:	00007097          	auipc	ra,0x7
10001308:	c1e080e7          	jalr	-994(ra) # 10007f22 <core::alloc::layout::Layout::is_size_align_valid>
1000130c:	ed01                	bnez	a0,10001324 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
1000130e:	a009                	j	10001310 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001310:	10009537          	lui	a0,0x10009
10001314:	3f450513          	addi	a0,a0,1012 # 100093f4 <.Lanon.56fcf428892b77b4cf4a2058cb2f5643.0>
10001318:	11900593          	li	a1,281
1000131c:	00005097          	auipc	ra,0x5
10001320:	320080e7          	jalr	800(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10001324:	40b2                	lw	ra,12(sp)
10001326:	0141                	addi	sp,sp,16
10001328:	8082                	ret

1000132a <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000132a:	1141                	addi	sp,sp,-16
1000132c:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
1000132e:	ed01                	bnez	a0,10001346 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10001330:	a009                	j	10001332 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10001332:	10009537          	lui	a0,0x10009
10001336:	50d50513          	addi	a0,a0,1293 # 1000950d <.Lanon.aee39c53767739ce01843dea43672a64.0>
1000133a:	0d200593          	li	a1,210
1000133e:	00005097          	auipc	ra,0x5
10001342:	2fe080e7          	jalr	766(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10001346:	0141                	addi	sp,sp,16
10001348:	8082                	ret

1000134a <shift_test::benchmarks::noprot::fib::fib>:
    println,
    utils::{exit::exit, reg::corrupt_ra},
    vars::{repeat_modification::MultiVar, safe_mutable::SafeMut},
};

pub fn fib(n: u8) -> u32 {
1000134a:	1101                	addi	sp,sp,-32
1000134c:	ce06                	sw	ra,28(sp)
1000134e:	85aa                	mv	a1,a0
10001350:	00b10da3          	sb	a1,27(sp)
10001354:	4501                	li	a0,0
    let mut a1 = 0;
10001356:	c42a                	sw	a0,8(sp)
10001358:	4605                	li	a2,1
    let mut b1 = 1;
1000135a:	c632                	sw	a2,12(sp)
    let mut tmp1 = 0;
1000135c:	c82a                	sw	a0,16(sp)

    for _ in 0..n {
1000135e:	fffff097          	auipc	ra,0xfffff
10001362:	09e080e7          	jalr	158(ra) # 100003fc <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10001366:	00a10ba3          	sb	a0,23(sp)
1000136a:	00b10c23          	sb	a1,24(sp)
1000136e:	a009                	j	10001370 <shift_test::benchmarks::noprot::fib::fib+0x26>
10001370:	01710513          	addi	a0,sp,23
10001374:	fffff097          	auipc	ra,0xfffff
10001378:	074080e7          	jalr	116(ra) # 100003e8 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
1000137c:	8905                	andi	a0,a0,1
1000137e:	00a10ca3          	sb	a0,25(sp)
10001382:	00b10d23          	sb	a1,26(sp)
10001386:	01914503          	lbu	a0,25(sp)
1000138a:	8905                	andi	a0,a0,1
1000138c:	e511                	bnez	a0,10001398 <shift_test::benchmarks::noprot::fib::fib+0x4e>
1000138e:	a009                	j	10001390 <shift_test::benchmarks::noprot::fib::fib+0x46>

        a1 = b1;

        b1 += tmp1;
    }
    a1
10001390:	4522                	lw	a0,8(sp)
}
10001392:	40f2                	lw	ra,28(sp)
10001394:	6105                	addi	sp,sp,32
10001396:	8082                	ret
        tmp1 = a1;
10001398:	4522                	lw	a0,8(sp)
1000139a:	c82a                	sw	a0,16(sp)
        a1 = b1;
1000139c:	4532                	lw	a0,12(sp)
1000139e:	c42a                	sw	a0,8(sp)
        b1 += tmp1;
100013a0:	45c2                	lw	a1,16(sp)
100013a2:	4532                	lw	a0,12(sp)
100013a4:	952e                	add	a0,a0,a1
100013a6:	c62a                	sw	a0,12(sp)
    for _ in 0..n {
100013a8:	b7e1                	j	10001370 <shift_test::benchmarks::noprot::fib::fib+0x26>

100013aa <shift_test::benchmarks::noprot::fib::test>:

pub fn test() {
100013aa:	715d                	addi	sp,sp,-80
100013ac:	c686                	sw	ra,76(sp)
100013ae:	10009537          	lui	a0,0x10009
100013b2:	5df50513          	addi	a0,a0,1503 # 100095df <.Lanon.c6beed7258d27f12c5d4572d8f0046c7.0>
100013b6:	c62a                	sw	a0,12(sp)
100013b8:	da2a                	sw	a0,52(sp)
100013ba:	45cd                	li	a1,19
100013bc:	dc2e                	sw	a1,56(sp)
100013be:	c2aa                	sw	a0,68(sp)
100013c0:	c4ae                	sw	a1,72(sp)
        puts(string.as_ptr(), string.len());
100013c2:	00000097          	auipc	ra,0x0
100013c6:	8c2080e7          	jalr	-1854(ra) # 10000c84 <core::str::<impl str>::len>
100013ca:	85aa                	mv	a1,a0
100013cc:	4532                	lw	a0,12(sp)
100013ce:	00000097          	auipc	ra,0x0
100013d2:	492080e7          	jalr	1170(ra) # 10001860 <puts>
100013d6:	10009537          	lui	a0,0x10009
100013da:	60450513          	addi	a0,a0,1540 # 10009604 <.Lanon.c6beed7258d27f12c5d4572d8f0046c7.2>
100013de:	de2a                	sw	a0,60(sp)
100013e0:	4585                	li	a1,1
100013e2:	c0ae                	sw	a1,64(sp)
        puts("\n".as_ptr(), 1);
100013e4:	00000097          	auipc	ra,0x0
100013e8:	47c080e7          	jalr	1148(ra) # 10001860 <puts>
100013ec:	4501                	li	a0,0
    println!("TEST: Fib (no prot)");

    let mut sum = 0;
100013ee:	c82a                	sw	a0,16(sp)
100013f0:	45bd                	li	a1,15

    for i in 0..15 {
100013f2:	fffff097          	auipc	ra,0xfffff
100013f6:	00a080e7          	jalr	10(ra) # 100003fc <<I as core::iter::traits::collect::IntoIterator>::into_iter>
100013fa:	00a10ba3          	sb	a0,23(sp)
100013fe:	00b10c23          	sb	a1,24(sp)
10001402:	a009                	j	10001404 <shift_test::benchmarks::noprot::fib::test+0x5a>
10001404:	01710513          	addi	a0,sp,23
10001408:	fffff097          	auipc	ra,0xfffff
1000140c:	fe0080e7          	jalr	-32(ra) # 100003e8 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10001410:	8905                	andi	a0,a0,1
10001412:	00a10ca3          	sb	a0,25(sp)
10001416:	00b10d23          	sb	a1,26(sp)
1000141a:	01914503          	lbu	a0,25(sp)
1000141e:	8905                	andi	a0,a0,1
10001420:	e901                	bnez	a0,10001430 <shift_test::benchmarks::noprot::fib::test+0x86>
10001422:	a009                	j	10001424 <shift_test::benchmarks::noprot::fib::test+0x7a>
        sum += fib(i);
    }

    bench_assert_eq!(sum, 986);
10001424:	4542                	lw	a0,16(sp)
10001426:	3da00593          	li	a1,986
#[macro_export]
macro_rules! bench_assert_eq {
    ($left:expr, $right:expr) => {
        if $left != $right {
1000142a:	02b50063          	beq	a0,a1,1000144a <shift_test::benchmarks::noprot::fib::test+0xa0>
1000142e:	a085                	j	1000148e <shift_test::benchmarks::noprot::fib::test+0xe4>
    for i in 0..15 {
10001430:	01a14503          	lbu	a0,26(sp)
10001434:	00a10da3          	sb	a0,27(sp)
        sum += fib(i);
10001438:	00000097          	auipc	ra,0x0
1000143c:	f12080e7          	jalr	-238(ra) # 1000134a <shift_test::benchmarks::noprot::fib::fib>
10001440:	85aa                	mv	a1,a0
10001442:	4542                	lw	a0,16(sp)
10001444:	952e                	add	a0,a0,a1
10001446:	c82a                	sw	a0,16(sp)
    for i in 0..15 {
10001448:	bf75                	j	10001404 <shift_test::benchmarks::noprot::fib::test+0x5a>
1000144a:	10009537          	lui	a0,0x10009
1000144e:	5f250513          	addi	a0,a0,1522 # 100095f2 <.Lanon.c6beed7258d27f12c5d4572d8f0046c7.1>
10001452:	c42a                	sw	a0,8(sp)
10001454:	ce2a                	sw	a0,28(sp)
10001456:	45c9                	li	a1,18
10001458:	d02e                	sw	a1,32(sp)
1000145a:	d62a                	sw	a0,44(sp)
1000145c:	d82e                	sw	a1,48(sp)
        puts(string.as_ptr(), string.len());
1000145e:	00000097          	auipc	ra,0x0
10001462:	826080e7          	jalr	-2010(ra) # 10000c84 <core::str::<impl str>::len>
10001466:	85aa                	mv	a1,a0
10001468:	4522                	lw	a0,8(sp)
1000146a:	00000097          	auipc	ra,0x0
1000146e:	3f6080e7          	jalr	1014(ra) # 10001860 <puts>
10001472:	10009537          	lui	a0,0x10009
10001476:	60450513          	addi	a0,a0,1540 # 10009604 <.Lanon.c6beed7258d27f12c5d4572d8f0046c7.2>
1000147a:	d22a                	sw	a0,36(sp)
1000147c:	4585                	li	a1,1
1000147e:	d42e                	sw	a1,40(sp)
        puts("\n".as_ptr(), 1);
10001480:	00000097          	auipc	ra,0x0
10001484:	3e0080e7          	jalr	992(ra) # 10001860 <puts>

    println!("TEST: Fib - PASSED");
}
10001488:	40b6                	lw	ra,76(sp)
1000148a:	6161                	addi	sp,sp,80
1000148c:	8082                	ret
1000148e:	4509                	li	a0,2
            exit(2)
10001490:	00000097          	auipc	ra,0x0
10001494:	852080e7          	jalr	-1966(ra) # 10000ce2 <shift_test::utils::exit::exit>

10001498 <__rust_alloc_error_handler>:
10001498:	00005317          	auipc	t1,0x5
1000149c:	8c430067          	jr	-1852(t1) # 10005d5c <__rdl_oom>

100014a0 <pxPortInitialiseStack>:
 * [chip specific registers go here]
 * mstatus
 * pxCode
 */
pxPortInitialiseStack:
    addi a0, a0, -portWORD_SIZE         /* Space for critical nesting count. */
100014a0:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Critical nesting count starts at 0 for every task. */
100014a2:	00052023          	sw	zero,0(a0)

#ifdef __riscv_32e
    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x10-x15. */
#else
    addi a0, a0, -(22 * portWORD_SIZE)  /* Space for registers x10-x31. */
100014a6:	fa850513          	addi	a0,a0,-88
#endif
    store_x a2, 0(a0)                   /* Task parameters (pvParameters parameter) goes into register x10/a0 on the stack. */
100014aa:	c110                	sw	a2,0(a0)

    addi a0, a0, -(6 * portWORD_SIZE)   /* Space for registers x5-x9 + taskReturnAddress (register x1). */
100014ac:	1521                	addi	a0,a0,-24
    load_x t0, xTaskReturnAddress
100014ae:	0001e297          	auipc	t0,0x1e
100014b2:	60e2a283          	lw	t0,1550(t0) # 1001fabc <xTaskReturnAddress>
    store_x t0, 0(a0)                   /* Return address onto the stack. */
100014b6:	00552023          	sw	t0,0(a0)

    addi t0, x0, portasmADDITIONAL_CONTEXT_SIZE /* The number of chip specific additional registers. */
100014ba:	4281                	li	t0,0

100014bc <chip_specific_stack_frame>:
chip_specific_stack_frame:              /* First add any chip specific registers to the stack frame being created. */
    beq t0, x0, 1f                      /* No more chip specific registers to save. */
100014bc:	00028763          	beqz	t0,100014ca <.L1^B1>
    addi a0, a0, -portWORD_SIZE         /* Make space for chip specific register. */
100014c0:	1571                	addi	a0,a0,-4
    store_x x0, 0(a0)                   /* Give the chip specific register an initial value of zero. */
100014c2:	00052023          	sw	zero,0(a0)
    addi t0, t0, -1                     /* Decrement the count of chip specific registers remaining. */
100014c6:	12fd                	addi	t0,t0,-1
    j chip_specific_stack_frame         /* Until no more chip specific registers. */
100014c8:	bfd5                	j	100014bc <chip_specific_stack_frame>

100014ca <.L1^B1>:
1:
    csrr t0, mstatus                    /* Obtain current mstatus value. */
100014ca:	300022f3          	csrr	t0,mstatus
    andi t0, t0, ~0x8                   /* Ensure interrupts are disabled when the stack is restored within an ISR.  Required when a task is created after the scheduler has been started, otherwise interrupts would be disabled anyway. */
100014ce:	ff72f293          	andi	t0,t0,-9
    addi t1, x0, 0x188                  /* Generate the value 0x1880, which are the MPIE=1 and MPP=M_Mode in mstatus. */
100014d2:	18800313          	li	t1,392
    slli t1, t1, 4
100014d6:	0312                	slli	t1,t1,0x4
    or t0, t0, t1                       /* Set MPIE and MPP bits in mstatus value. */
100014d8:	0062e2b3          	or	t0,t0,t1
    and t0, t0, t1
    li t1, MSTATUS_VS_CLEAN
    or t0, t0, t1
#endif

    addi a0, a0, -portWORD_SIZE
100014dc:	1571                	addi	a0,a0,-4
    store_x t0, 0(a0)                   /* mstatus onto the stack. */
100014de:	00552023          	sw	t0,0(a0)

    addi a0, a0, -portWORD_SIZE
100014e2:	1571                	addi	a0,a0,-4
    store_x a1, 0(a0)                   /* mret value (pxCode parameter) onto the stack. */
100014e4:	c10c                	sw	a1,0(a0)
    ret
100014e6:	8082                	ret

100014e8 <xPortStartFirstTask>:
/*-----------------------------------------------------------*/

xPortStartFirstTask:
    load_x  sp, pxCurrentTCB            /* Load pxCurrentTCB. */
100014e8:	0001a117          	auipc	sp,0x1a
100014ec:	42012103          	lw	sp,1056(sp) # 1001b908 <pxCurrentTCB>
    load_x  sp, 0( sp )                 /* Read sp from first TCB member. */
100014f0:	4102                	lw	sp,0(sp)

    load_x  x1, 0( sp ) /* Note for starting the scheduler the exception return address is used as the function return address. */
100014f2:	4082                	lw	ra,0(sp)

    load_x  x5, 1 * portWORD_SIZE( sp ) /* Initial mstatus into x5 (t0). */
100014f4:	4292                	lw	t0,4(sp)
    addi    x5, x5, 0x08                /* Set MIE bit so the first task starts with interrupts enabled - required as returns with ret not eret. */
100014f6:	02a1                	addi	t0,t0,8
    csrw    mstatus, x5                 /* Interrupts enabled from here! */
100014f8:	30029073          	csrw	mstatus,t0

    portasmRESTORE_ADDITIONAL_REGISTERS /* Defined in freertos_risc_v_chip_specific_extensions.h to restore any registers unique to the RISC-V implementation. */

    load_x  x7,  5  * portWORD_SIZE( sp )   /* t2 */
100014fc:	43d2                	lw	t2,20(sp)
    load_x  x8,  6  * portWORD_SIZE( sp )   /* s0/fp */
100014fe:	4462                	lw	s0,24(sp)
    load_x  x9,  7  * portWORD_SIZE( sp )   /* s1 */
10001500:	44f2                	lw	s1,28(sp)
    load_x  x10, 8  * portWORD_SIZE( sp )   /* a0 */
10001502:	5502                	lw	a0,32(sp)
    load_x  x11, 9  * portWORD_SIZE( sp )   /* a1 */
10001504:	5592                	lw	a1,36(sp)
    load_x  x12, 10 * portWORD_SIZE( sp )   /* a2 */
10001506:	5622                	lw	a2,40(sp)
    load_x  x13, 11 * portWORD_SIZE( sp )   /* a3 */
10001508:	56b2                	lw	a3,44(sp)
    load_x  x14, 12 * portWORD_SIZE( sp )   /* a4 */
1000150a:	5742                	lw	a4,48(sp)
    load_x  x15, 13 * portWORD_SIZE( sp )   /* a5 */
1000150c:	57d2                	lw	a5,52(sp)
#ifndef __riscv_32e
    load_x  x16, 14 * portWORD_SIZE( sp )   /* a6 */
1000150e:	5862                	lw	a6,56(sp)
    load_x  x17, 15 * portWORD_SIZE( sp )   /* a7 */
10001510:	58f2                	lw	a7,60(sp)
    load_x  x18, 16 * portWORD_SIZE( sp )   /* s2 */
10001512:	4906                	lw	s2,64(sp)
    load_x  x19, 17 * portWORD_SIZE( sp )   /* s3 */
10001514:	4996                	lw	s3,68(sp)
    load_x  x20, 18 * portWORD_SIZE( sp )   /* s4 */
10001516:	4a26                	lw	s4,72(sp)
    load_x  x21, 19 * portWORD_SIZE( sp )   /* s5 */
10001518:	4ab6                	lw	s5,76(sp)
    load_x  x22, 20 * portWORD_SIZE( sp )   /* s6 */
1000151a:	4b46                	lw	s6,80(sp)
    load_x  x23, 21 * portWORD_SIZE( sp )   /* s7 */
1000151c:	4bd6                	lw	s7,84(sp)
    load_x  x24, 22 * portWORD_SIZE( sp )   /* s8 */
1000151e:	4c66                	lw	s8,88(sp)
    load_x  x25, 23 * portWORD_SIZE( sp )   /* s9 */
10001520:	4cf6                	lw	s9,92(sp)
    load_x  x26, 24 * portWORD_SIZE( sp )   /* s10 */
10001522:	5d06                	lw	s10,96(sp)
    load_x  x27, 25 * portWORD_SIZE( sp )   /* s11 */
10001524:	5d96                	lw	s11,100(sp)
    load_x  x28, 26 * portWORD_SIZE( sp )   /* t3 */
10001526:	5e26                	lw	t3,104(sp)
    load_x  x29, 27 * portWORD_SIZE( sp )   /* t4 */
10001528:	5eb6                	lw	t4,108(sp)
    load_x  x30, 28 * portWORD_SIZE( sp )   /* t5 */
1000152a:	5f46                	lw	t5,112(sp)
    load_x  x31, 29 * portWORD_SIZE( sp )   /* t6 */
1000152c:	5fd6                	lw	t6,116(sp)
#endif

    load_x  x5, portCRITICAL_NESTING_OFFSET * portWORD_SIZE( sp )    /* Obtain xCriticalNesting value for this task from task's stack. */
1000152e:	52e6                	lw	t0,120(sp)
    load_x  x6, pxCriticalNesting           /* Load the address of xCriticalNesting into x6. */
10001530:	0000a317          	auipc	t1,0xa
10001534:	71832303          	lw	t1,1816(t1) # 1000bc48 <pxCriticalNesting>
    store_x x5, 0( x6 )                     /* Restore the critical nesting value for this task. */
10001538:	00532023          	sw	t0,0(t1)

    load_x  x5, 3 * portWORD_SIZE( sp )     /* Initial x5 (t0) value. */
1000153c:	42b2                	lw	t0,12(sp)
    load_x  x6, 4 * portWORD_SIZE( sp )     /* Initial x6 (t1) value. */
1000153e:	4342                	lw	t1,16(sp)

    addi    sp, sp, portCONTEXT_SIZE
10001540:	07c10113          	addi	sp,sp,124
    ret
10001544:	8082                	ret
/*-----------------------------------------------------------*/

freertos_risc_v_application_exception_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001546:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
1000154a:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
1000154e:	300023f3          	csrr	t2,mstatus
    j .
10001552:	a001                	j	10001552 <xPortStartFirstTask+0x6a>

10001554 <freertos_risc_v_application_interrupt_handler>:
/*-----------------------------------------------------------*/

freertos_risc_v_application_interrupt_handler:
    csrr t0, mcause     /* For viewing in the debugger only. */
10001554:	342022f3          	csrr	t0,mcause
    csrr t1, mepc       /* For viewing in the debugger only */
10001558:	34102373          	csrr	t1,mepc
    csrr t2, mstatus    /* For viewing in the debugger only */
1000155c:	300023f3          	csrr	t2,mstatus
    j .
10001560:	a001                	j	10001560 <freertos_risc_v_application_interrupt_handler+0xc>

10001562 <freertos_risc_v_exception_handler>:
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_exception_handler
freertos_risc_v_exception_handler:
    portcontextSAVE_EXCEPTION_CONTEXT
10001562:	f8410113          	addi	sp,sp,-124
10001566:	c406                	sw	ra,8(sp)
10001568:	c616                	sw	t0,12(sp)
1000156a:	c81a                	sw	t1,16(sp)
1000156c:	ca1e                	sw	t2,20(sp)
1000156e:	cc22                	sw	s0,24(sp)
10001570:	ce26                	sw	s1,28(sp)
10001572:	d02a                	sw	a0,32(sp)
10001574:	d22e                	sw	a1,36(sp)
10001576:	d432                	sw	a2,40(sp)
10001578:	d636                	sw	a3,44(sp)
1000157a:	d83a                	sw	a4,48(sp)
1000157c:	da3e                	sw	a5,52(sp)
1000157e:	dc42                	sw	a6,56(sp)
10001580:	de46                	sw	a7,60(sp)
10001582:	c0ca                	sw	s2,64(sp)
10001584:	c2ce                	sw	s3,68(sp)
10001586:	c4d2                	sw	s4,72(sp)
10001588:	c6d6                	sw	s5,76(sp)
1000158a:	c8da                	sw	s6,80(sp)
1000158c:	cade                	sw	s7,84(sp)
1000158e:	cce2                	sw	s8,88(sp)
10001590:	cee6                	sw	s9,92(sp)
10001592:	d0ea                	sw	s10,96(sp)
10001594:	d2ee                	sw	s11,100(sp)
10001596:	d4f2                	sw	t3,104(sp)
10001598:	d6f6                	sw	t4,108(sp)
1000159a:	d8fa                	sw	t5,112(sp)
1000159c:	dafe                	sw	t6,116(sp)
1000159e:	0000a297          	auipc	t0,0xa
100015a2:	6a62a283          	lw	t0,1702(t0) # 1000bc44 <xCriticalNesting>
100015a6:	dc96                	sw	t0,120(sp)
100015a8:	300022f3          	csrr	t0,mstatus
100015ac:	c216                	sw	t0,4(sp)
100015ae:	0001a297          	auipc	t0,0x1a
100015b2:	35a2a283          	lw	t0,858(t0) # 1001b908 <pxCurrentTCB>
100015b6:	0022a023          	sw	sp,0(t0)
100015ba:	34202573          	csrr	a0,mcause
100015be:	341025f3          	csrr	a1,mepc
100015c2:	0591                	addi	a1,a1,4
100015c4:	c02e                	sw	a1,0(sp)
100015c6:	00007117          	auipc	sp,0x7
100015ca:	59a12103          	lw	sp,1434(sp) # 10008b60 <xISRStackTop>
    /* a0 now contains mcause. */
    li t0, 11                           /* 11 == environment call. */
100015ce:	42ad                	li	t0,11
    bne a0, t0, other_exception         /* Not an M environment call, so some other exception. */
100015d0:	06551763          	bne	a0,t0,1000163e <other_exception>
    call vTaskSwitchContext
100015d4:	4b6010ef          	jal	10002a8a <vTaskSwitchContext>
    portcontextRESTORE_CONTEXT
100015d8:	0001a317          	auipc	t1,0x1a
100015dc:	33032303          	lw	t1,816(t1) # 1001b908 <pxCurrentTCB>
100015e0:	00032103          	lw	sp,0(t1)
100015e4:	4282                	lw	t0,0(sp)
100015e6:	34129073          	csrw	mepc,t0
100015ea:	4292                	lw	t0,4(sp)
100015ec:	30029073          	csrw	mstatus,t0
100015f0:	52e6                	lw	t0,120(sp)
100015f2:	0000a317          	auipc	t1,0xa
100015f6:	65632303          	lw	t1,1622(t1) # 1000bc48 <pxCriticalNesting>
100015fa:	00532023          	sw	t0,0(t1)
100015fe:	40a2                	lw	ra,8(sp)
10001600:	42b2                	lw	t0,12(sp)
10001602:	4342                	lw	t1,16(sp)
10001604:	43d2                	lw	t2,20(sp)
10001606:	4462                	lw	s0,24(sp)
10001608:	44f2                	lw	s1,28(sp)
1000160a:	5502                	lw	a0,32(sp)
1000160c:	5592                	lw	a1,36(sp)
1000160e:	5622                	lw	a2,40(sp)
10001610:	56b2                	lw	a3,44(sp)
10001612:	5742                	lw	a4,48(sp)
10001614:	57d2                	lw	a5,52(sp)
10001616:	5862                	lw	a6,56(sp)
10001618:	58f2                	lw	a7,60(sp)
1000161a:	4906                	lw	s2,64(sp)
1000161c:	4996                	lw	s3,68(sp)
1000161e:	4a26                	lw	s4,72(sp)
10001620:	4ab6                	lw	s5,76(sp)
10001622:	4b46                	lw	s6,80(sp)
10001624:	4bd6                	lw	s7,84(sp)
10001626:	4c66                	lw	s8,88(sp)
10001628:	4cf6                	lw	s9,92(sp)
1000162a:	5d06                	lw	s10,96(sp)
1000162c:	5d96                	lw	s11,100(sp)
1000162e:	5e26                	lw	t3,104(sp)
10001630:	5eb6                	lw	t4,108(sp)
10001632:	5f46                	lw	t5,112(sp)
10001634:	5fd6                	lw	t6,116(sp)
10001636:	07c10113          	addi	sp,sp,124
1000163a:	30200073          	mret

1000163e <other_exception>:

other_exception:
    call freertos_risc_v_application_exception_handler
1000163e:	e14ff0ef          	jal	10000c52 <freertos_risc_v_application_exception_handler>
    portcontextRESTORE_CONTEXT
10001642:	0001a317          	auipc	t1,0x1a
10001646:	2c632303          	lw	t1,710(t1) # 1001b908 <pxCurrentTCB>
1000164a:	00032103          	lw	sp,0(t1)
1000164e:	4282                	lw	t0,0(sp)
10001650:	34129073          	csrw	mepc,t0
10001654:	4292                	lw	t0,4(sp)
10001656:	30029073          	csrw	mstatus,t0
1000165a:	52e6                	lw	t0,120(sp)
1000165c:	0000a317          	auipc	t1,0xa
10001660:	5ec32303          	lw	t1,1516(t1) # 1000bc48 <pxCriticalNesting>
10001664:	00532023          	sw	t0,0(t1)
10001668:	40a2                	lw	ra,8(sp)
1000166a:	42b2                	lw	t0,12(sp)
1000166c:	4342                	lw	t1,16(sp)
1000166e:	43d2                	lw	t2,20(sp)
10001670:	4462                	lw	s0,24(sp)
10001672:	44f2                	lw	s1,28(sp)
10001674:	5502                	lw	a0,32(sp)
10001676:	5592                	lw	a1,36(sp)
10001678:	5622                	lw	a2,40(sp)
1000167a:	56b2                	lw	a3,44(sp)
1000167c:	5742                	lw	a4,48(sp)
1000167e:	57d2                	lw	a5,52(sp)
10001680:	5862                	lw	a6,56(sp)
10001682:	58f2                	lw	a7,60(sp)
10001684:	4906                	lw	s2,64(sp)
10001686:	4996                	lw	s3,68(sp)
10001688:	4a26                	lw	s4,72(sp)
1000168a:	4ab6                	lw	s5,76(sp)
1000168c:	4b46                	lw	s6,80(sp)
1000168e:	4bd6                	lw	s7,84(sp)
10001690:	4c66                	lw	s8,88(sp)
10001692:	4cf6                	lw	s9,92(sp)
10001694:	5d06                	lw	s10,96(sp)
10001696:	5d96                	lw	s11,100(sp)
10001698:	5e26                	lw	t3,104(sp)
1000169a:	5eb6                	lw	t4,108(sp)
1000169c:	5f46                	lw	t5,112(sp)
1000169e:	5fd6                	lw	t6,116(sp)
100016a0:	07c10113          	addi	sp,sp,124
100016a4:	30200073          	mret

100016a8 <freertos_risc_v_mtimer_interrupt_handler>:
    portcontextRESTORE_CONTEXT
/*-----------------------------------------------------------*/

.section .text.freertos_risc_v_mtimer_interrupt_handler
freertos_risc_v_mtimer_interrupt_handler:
    portcontextSAVE_INTERRUPT_CONTEXT
100016a8:	f8410113          	addi	sp,sp,-124
100016ac:	c406                	sw	ra,8(sp)
100016ae:	c616                	sw	t0,12(sp)
100016b0:	c81a                	sw	t1,16(sp)
100016b2:	ca1e                	sw	t2,20(sp)
100016b4:	cc22                	sw	s0,24(sp)
100016b6:	ce26                	sw	s1,28(sp)
100016b8:	d02a                	sw	a0,32(sp)
100016ba:	d22e                	sw	a1,36(sp)
100016bc:	d432                	sw	a2,40(sp)
100016be:	d636                	sw	a3,44(sp)
100016c0:	d83a                	sw	a4,48(sp)
100016c2:	da3e                	sw	a5,52(sp)
100016c4:	dc42                	sw	a6,56(sp)
100016c6:	de46                	sw	a7,60(sp)
100016c8:	c0ca                	sw	s2,64(sp)
100016ca:	c2ce                	sw	s3,68(sp)
100016cc:	c4d2                	sw	s4,72(sp)
100016ce:	c6d6                	sw	s5,76(sp)
100016d0:	c8da                	sw	s6,80(sp)
100016d2:	cade                	sw	s7,84(sp)
100016d4:	cce2                	sw	s8,88(sp)
100016d6:	cee6                	sw	s9,92(sp)
100016d8:	d0ea                	sw	s10,96(sp)
100016da:	d2ee                	sw	s11,100(sp)
100016dc:	d4f2                	sw	t3,104(sp)
100016de:	d6f6                	sw	t4,108(sp)
100016e0:	d8fa                	sw	t5,112(sp)
100016e2:	dafe                	sw	t6,116(sp)
100016e4:	0000a297          	auipc	t0,0xa
100016e8:	5602a283          	lw	t0,1376(t0) # 1000bc44 <xCriticalNesting>
100016ec:	dc96                	sw	t0,120(sp)
100016ee:	300022f3          	csrr	t0,mstatus
100016f2:	c216                	sw	t0,4(sp)
100016f4:	0001a297          	auipc	t0,0x1a
100016f8:	2142a283          	lw	t0,532(t0) # 1001b908 <pxCurrentTCB>
100016fc:	0022a023          	sw	sp,0(t0)
10001700:	34202573          	csrr	a0,mcause
10001704:	341025f3          	csrr	a1,mepc
10001708:	c02e                	sw	a1,0(sp)
1000170a:	00007117          	auipc	sp,0x7
1000170e:	45612103          	lw	sp,1110(sp) # 10008b60 <xISRStackTop>
    portUPDATE_MTIMER_COMPARE_REGISTER
10001712:	0001e517          	auipc	a0,0x1e
10001716:	3a652503          	lw	a0,934(a0) # 1001fab8 <pullMachineTimerCompareRegister>
1000171a:	0000a597          	auipc	a1,0xa
1000171e:	5265a583          	lw	a1,1318(a1) # 1000bc40 <pullNextTime>
10001722:	577d                	li	a4,-1
10001724:	4190                	lw	a2,0(a1)
10001726:	41d4                	lw	a3,4(a1)
10001728:	c118                	sw	a4,0(a0)
1000172a:	c154                	sw	a3,4(a0)
1000172c:	c110                	sw	a2,0(a0)
1000172e:	00007297          	auipc	t0,0x7
10001732:	4362a283          	lw	t0,1078(t0) # 10008b64 <uxTimerIncrementsForOneTick>
10001736:	00c28733          	add	a4,t0,a2
1000173a:	00c73333          	sltu	t1,a4,a2
1000173e:	006683b3          	add	t2,a3,t1
10001742:	c198                	sw	a4,0(a1)
10001744:	0075a223          	sw	t2,4(a1)
    call xTaskIncrementTick
10001748:	062010ef          	jal	100027aa <xTaskIncrementTick>
    beqz a0, exit_without_context_switch    /* Don't switch context if incrementing tick didn't unblock a task. */
1000174c:	c119                	beqz	a0,10001752 <exit_without_context_switch>
    call vTaskSwitchContext
1000174e:	33c010ef          	jal	10002a8a <vTaskSwitchContext>

10001752 <exit_without_context_switch>:
exit_without_context_switch:
    portcontextRESTORE_CONTEXT
10001752:	0001a317          	auipc	t1,0x1a
10001756:	1b632303          	lw	t1,438(t1) # 1001b908 <pxCurrentTCB>
1000175a:	00032103          	lw	sp,0(t1)
1000175e:	4282                	lw	t0,0(sp)
10001760:	34129073          	csrw	mepc,t0
10001764:	4292                	lw	t0,4(sp)
10001766:	30029073          	csrw	mstatus,t0
1000176a:	52e6                	lw	t0,120(sp)
1000176c:	0000a317          	auipc	t1,0xa
10001770:	4dc32303          	lw	t1,1244(t1) # 1000bc48 <pxCriticalNesting>
10001774:	00532023          	sw	t0,0(t1)
10001778:	40a2                	lw	ra,8(sp)
1000177a:	42b2                	lw	t0,12(sp)
1000177c:	4342                	lw	t1,16(sp)
1000177e:	43d2                	lw	t2,20(sp)
10001780:	4462                	lw	s0,24(sp)
10001782:	44f2                	lw	s1,28(sp)
10001784:	5502                	lw	a0,32(sp)
10001786:	5592                	lw	a1,36(sp)
10001788:	5622                	lw	a2,40(sp)
1000178a:	56b2                	lw	a3,44(sp)
1000178c:	5742                	lw	a4,48(sp)
1000178e:	57d2                	lw	a5,52(sp)
10001790:	5862                	lw	a6,56(sp)
10001792:	58f2                	lw	a7,60(sp)
10001794:	4906                	lw	s2,64(sp)
10001796:	4996                	lw	s3,68(sp)
10001798:	4a26                	lw	s4,72(sp)
1000179a:	4ab6                	lw	s5,76(sp)
1000179c:	4b46                	lw	s6,80(sp)
1000179e:	4bd6                	lw	s7,84(sp)
100017a0:	4c66                	lw	s8,88(sp)
100017a2:	4cf6                	lw	s9,92(sp)
100017a4:	5d06                	lw	s10,96(sp)
100017a6:	5d96                	lw	s11,100(sp)
100017a8:	5e26                	lw	t3,104(sp)
100017aa:	5eb6                	lw	t4,108(sp)
100017ac:	5f46                	lw	t5,112(sp)
100017ae:	5fd6                	lw	t6,116(sp)
100017b0:	07c10113          	addi	sp,sp,124
100017b4:	30200073          	mret
	...

100017c0 <vector_table>:
.extern freertos_risc_v_mtimer_interrupt_handler
.section .text, "ax"
.option norvc
.align 4
vector_table:
	j pre_exception_handler //User software interrupt / Exception entry handler
100017c0:	ca2ff06f          	j	10000c62 <pre_exception_handler>
	j _start_trap   //Supervisor software interrupt
100017c4:	9bdfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100017c8:	9b9fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine software interrupt
100017cc:	9b5fe06f          	j	10000180 <_start_trap>
	j _start_trap   //User timer interrupt
100017d0:	9b1fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor timer interrupt
100017d4:	9adfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100017d8:	9a9fe06f          	j	10000180 <_start_trap>
	j freertos_risc_v_mtimer_interrupt_handler   //Machine timer interrupt
100017dc:	ecdff06f          	j	100016a8 <freertos_risc_v_mtimer_interrupt_handler>
	j _start_trap   //User external interrupt
100017e0:	9a1fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Supervisor external interrupt
100017e4:	99dfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future use
100017e8:	999fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Machine external interrupt
100017ec:	995fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100017f0:	991fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100017f4:	98dfe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100017f8:	989fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Reserved for future standard use
100017fc:	985fe06f          	j	10000180 <_start_trap>
	j _start_trap   //Uncorrectable error in the register file - early indication
10001800:	981fe06f          	j	10000180 <_start_trap>
    j _fcer_irq_handler //Fetch correctable error
10001804:	0180006f          	j	1000181c <_fcer_irq_handler>
    j _lcer_irq_handler //Load correctable error
10001808:	02c0006f          	j	10001834 <_lcer_irq_handler>
    j _start_trap   //NMI - Fetch uncorrectable error
1000180c:	975fe06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Load uncorrectable error
10001810:	971fe06f          	j	10000180 <_start_trap>
    j _start_trap   //NMI - Register-file uncorrectable error during execution
10001814:	96dfe06f          	j	10000180 <_start_trap>

10001818 <_exc_handler>:

_exc_handler:
    tail abort
10001818:	a4bfe06f          	j	10000262 <abort>

1000181c <_fcer_irq_handler>:

_fcer_irq_handler:
    csrw mscratch, a0   //save context of a0
1000181c:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10001820:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
10001824:	fc002573          	csrr	a0,0xfc0
    /* It is not detectable whether the error is on lower or upper 16-bits of unaligned RVI
       For the sake of simplicity, we always correct also the following aligned address */
    lw a1, 0x4(a0)      //load value with correctable error - the error is corrected during loading
10001828:	00452583          	lw	a1,4(a0)
    sw a1, 0x4(a0)      //store corrected value
1000182c:	00b52223          	sw	a1,4(a0)
    j _cer_irq_finish   //finish the correction
10001830:	0100006f          	j	10001840 <_cer_irq_finish>

10001834 <_lcer_irq_handler>:

_lcer_irq_handler:
    csrw mscratch, a0   //save context of a0
10001834:	34051073          	csrw	mscratch,a0
    csrw mcause, a1     //save context of a1 - mcause value is not required
10001838:	34259073          	csrw	mcause,a1
    csrr a0,0xfc0       //read address at which the correctable error resides
1000183c:	fc002573          	csrr	a0,0xfc0

10001840 <_cer_irq_finish>:
_cer_irq_finish:
    lw a1, 0x0(a0)      //load value with correctable error - the error is corrected during loading
10001840:	00052583          	lw	a1,0(a0)
    sw a1, 0x0(a0)      //store corrected value
10001844:	00b52023          	sw	a1,0(a0)
    /* Since the maddrerr CSR holds the address value for both, fetch and load, it is required to clear 
       both interrupt sources. The maddrerr is not rewritten if one of the interrupt is already pending. */
    li a0, 3            
10001848:	00300513          	li	a0,3
	slli a0, a0, 13
1000184c:	00d51513          	slli	a0,a0,0xd
    csrc mip, a0        //clear interrupts
10001850:	34453073          	csrc	mip,a0
    csrr a0, mscratch   //restore context of a0
10001854:	34002573          	csrr	a0,mscratch
    csrr a1, mcause     //restore context of a1
10001858:	342025f3          	csrr	a1,mcause
    mret                //return to execute the corrected instruction 
1000185c:	30200073          	mret

10001860 <puts>:
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

ssize_t puts(char *char_ptr, size_t len)
{
10001860:	7179                	addi	sp,sp,-48
10001862:	d606                	sw	ra,44(sp)
10001864:	d422                	sw	s0,40(sp)
10001866:	1800                	addi	s0,sp,48
10001868:	fca42e23          	sw	a0,-36(s0)
1000186c:	fcb42c23          	sw	a1,-40(s0)
    const char *end_ptr = char_ptr + len;
10001870:	fdc42703          	lw	a4,-36(s0)
10001874:	fd842783          	lw	a5,-40(s0)
10001878:	97ba                	add	a5,a5,a4
1000187a:	fef42623          	sw	a5,-20(s0)
    while (char_ptr != end_ptr)
1000187e:	a829                	j	10001898 <.L2>

10001880 <.L3>:
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
10001880:	fdc42783          	lw	a5,-36(s0)
10001884:	0007c703          	lbu	a4,0(a5)
10001888:	800007b7          	lui	a5,0x80000
1000188c:	c398                	sw	a4,0(a5)
        char_ptr++;
1000188e:	fdc42783          	lw	a5,-36(s0)
10001892:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ff00001>
10001894:	fcf42e23          	sw	a5,-36(s0)

10001898 <.L2>:
    while (char_ptr != end_ptr)
10001898:	fdc42703          	lw	a4,-36(s0)
1000189c:	fec42783          	lw	a5,-20(s0)
100018a0:	fef710e3          	bne	a4,a5,10001880 <.L3>
    }
    return len;
100018a4:	fd842783          	lw	a5,-40(s0)
}
100018a8:	853e                	mv	a0,a5
100018aa:	50b2                	lw	ra,44(sp)
100018ac:	5422                	lw	s0,40(sp)
100018ae:	6145                	addi	sp,sp,48
100018b0:	8082                	ret

100018b2 <get_cycles>:
    *_t = (uint64_t)tmp1 << 32 | (uint64_t)tmp2;

uint64_t cycles;

uint64_t get_cycles()
{
100018b2:	1101                	addi	sp,sp,-32
100018b4:	ce06                	sw	ra,28(sp)
100018b6:	cc22                	sw	s0,24(sp)
100018b8:	1000                	addi	s0,sp,32

100018ba <.L6>:
    GETMYTIME(&cycles);
100018ba:	b8002ef3          	csrr	t4,mcycleh
100018be:	b0002e73          	csrr	t3,mcycle
100018c2:	b8002373          	csrr	t1,mcycleh
100018c6:	ffd42623          	sw	t4,-20(s0)
100018ca:	ffc42423          	sw	t3,-24(s0)
100018ce:	fe642223          	sw	t1,-28(s0)
100018d2:	fec42e03          	lw	t3,-20(s0)
100018d6:	fe442303          	lw	t1,-28(s0)
100018da:	fe6e10e3          	bne	t3,t1,100018ba <.L6>
100018de:	fec42303          	lw	t1,-20(s0)
100018e2:	881a                	mv	a6,t1
100018e4:	4881                	li	a7,0
100018e6:	00081793          	slli	a5,a6,0x0
100018ea:	4701                	li	a4,0
100018ec:	fe842803          	lw	a6,-24(s0)
100018f0:	8642                	mv	a2,a6
100018f2:	4681                	li	a3,0
100018f4:	00c76533          	or	a0,a4,a2
100018f8:	00d7e5b3          	or	a1,a5,a3
100018fc:	1000c7b7          	lui	a5,0x1000c
10001900:	cea7a823          	sw	a0,-784(a5) # 1000bcf0 <cycles>
10001904:	ceb7aa23          	sw	a1,-780(a5)
    return cycles;
10001908:	1000c7b7          	lui	a5,0x1000c
1000190c:	cf07a703          	lw	a4,-784(a5) # 1000bcf0 <cycles>
10001910:	cf47a783          	lw	a5,-780(a5)
}
10001914:	853a                	mv	a0,a4
10001916:	85be                	mv	a1,a5
10001918:	40f2                	lw	ra,28(sp)
1000191a:	4462                	lw	s0,24(sp)
1000191c:	6105                	addi	sp,sp,32
1000191e:	8082                	ret

10001920 <_exit>:

void _exit(int exit_status)
{
10001920:	1101                	addi	sp,sp,-32
10001922:	ce06                	sw	ra,28(sp)
10001924:	cc22                	sw	s0,24(sp)
10001926:	1000                	addi	s0,sp,32
10001928:	fea42623          	sw	a0,-20(s0)
    *(volatile int *)EXIT_REG = exit_status;
1000192c:	800007b7          	lui	a5,0x80000
10001930:	0791                	addi	a5,a5,4 # 80000004 <__sstack+0x6ff00004>
10001932:	fec42703          	lw	a4,-20(s0)
10001936:	c398                	sw	a4,0(a5)
}
10001938:	0001                	nop
1000193a:	40f2                	lw	ra,28(sp)
1000193c:	4462                	lw	s0,24(sp)
1000193e:	6105                	addi	sp,sp,32
10001940:	8082                	ret

10001942 <pvPortMalloc>:
PRIVILEGED_DATA static size_t xNumberOfSuccessfulFrees = ( size_t ) 0U;

/*-----------------------------------------------------------*/

void * pvPortMalloc( size_t xWantedSize )
{
10001942:	7139                	addi	sp,sp,-64
10001944:	de06                	sw	ra,60(sp)
10001946:	dc22                	sw	s0,56(sp)
10001948:	0080                	addi	s0,sp,64
1000194a:	fca42623          	sw	a0,-52(s0)
    BlockLink_t * pxBlock;
    BlockLink_t * pxPreviousBlock;
    BlockLink_t * pxNewBlockLink;
    void * pvReturn = NULL;
1000194e:	fe042223          	sw	zero,-28(s0)
    size_t xAdditionalRequiredSize;
    size_t xAllocatedBlockSize = 0;
10001952:	fe042023          	sw	zero,-32(s0)

    if( xWantedSize > 0 )
10001956:	fcc42783          	lw	a5,-52(s0)
1000195a:	cfb9                	beqz	a5,100019b8 <.L2>
    {
        /* The wanted size must be increased so it can contain a BlockLink_t
         * structure in addition to the requested amount of bytes. */
        if( heapADD_WILL_OVERFLOW( xWantedSize, xHeapStructSize ) == 0 )
1000195c:	47c1                	li	a5,16
1000195e:	fff7c793          	not	a5,a5
10001962:	fcc42703          	lw	a4,-52(s0)
10001966:	04e7e763          	bltu	a5,a4,100019b4 <.L3>
        {
            xWantedSize += xHeapStructSize;
1000196a:	47c1                	li	a5,16
1000196c:	fcc42703          	lw	a4,-52(s0)
10001970:	97ba                	add	a5,a5,a4
10001972:	fcf42623          	sw	a5,-52(s0)

            /* Ensure that blocks are always aligned to the required number
             * of bytes. */
            if( ( xWantedSize & portBYTE_ALIGNMENT_MASK ) != 0x00 )
10001976:	fcc42783          	lw	a5,-52(s0)
1000197a:	8bbd                	andi	a5,a5,15
1000197c:	cf95                	beqz	a5,100019b8 <.L2>
            {
                /* Byte alignment required. */
                xAdditionalRequiredSize = portBYTE_ALIGNMENT - ( xWantedSize & portBYTE_ALIGNMENT_MASK );
1000197e:	fcc42783          	lw	a5,-52(s0)
10001982:	8bbd                	andi	a5,a5,15
10001984:	4741                	li	a4,16
10001986:	40f707b3          	sub	a5,a4,a5
1000198a:	fcf42e23          	sw	a5,-36(s0)

                if( heapADD_WILL_OVERFLOW( xWantedSize, xAdditionalRequiredSize ) == 0 )
1000198e:	fdc42783          	lw	a5,-36(s0)
10001992:	fff7c793          	not	a5,a5
10001996:	fcc42703          	lw	a4,-52(s0)
1000199a:	00e7ea63          	bltu	a5,a4,100019ae <.L4>
                {
                    xWantedSize += xAdditionalRequiredSize;
1000199e:	fcc42703          	lw	a4,-52(s0)
100019a2:	fdc42783          	lw	a5,-36(s0)
100019a6:	97ba                	add	a5,a5,a4
100019a8:	fcf42623          	sw	a5,-52(s0)
100019ac:	a031                	j	100019b8 <.L2>

100019ae <.L4>:
                }
                else
                {
                    xWantedSize = 0;
100019ae:	fc042623          	sw	zero,-52(s0)
100019b2:	a019                	j	100019b8 <.L2>

100019b4 <.L3>:
                mtCOVERAGE_TEST_MARKER();
            }
        }
        else
        {
            xWantedSize = 0;
100019b4:	fc042623          	sw	zero,-52(s0)

100019b8 <.L2>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    vTaskSuspendAll();
100019b8:	2ef000ef          	jal	100024a6 <vTaskSuspendAll>
    {
        /* If this is the first call to malloc then the heap will require
         * initialisation to setup the list of free blocks. */
        if( pxEnd == NULL )
100019bc:	1001c7b7          	lui	a5,0x1001c
100019c0:	8f47a783          	lw	a5,-1804(a5) # 1001b8f4 <pxEnd>
100019c4:	e391                	bnez	a5,100019c8 <.L5>
        {
            prvHeapInit();
100019c6:	2c01                	jal	10001bd6 <prvHeapInit>

100019c8 <.L5>:

        /* Check the block size we are trying to allocate is not so large that the
         * top bit is set.  The top bit of the block size member of the BlockLink_t
         * structure is used to determine who owns the block - the application or
         * the kernel, so it must be free. */
        if( heapBLOCK_SIZE_IS_VALID( xWantedSize ) != 0 )
100019c8:	fcc42783          	lw	a5,-52(s0)
100019cc:	1407c963          	bltz	a5,10001b1e <.L6>
        {
            if( ( xWantedSize > 0 ) && ( xWantedSize <= xFreeBytesRemaining ) )
100019d0:	fcc42783          	lw	a5,-52(s0)
100019d4:	14078563          	beqz	a5,10001b1e <.L6>
100019d8:	1001c7b7          	lui	a5,0x1001c
100019dc:	8f87a783          	lw	a5,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
100019e0:	fcc42703          	lw	a4,-52(s0)
100019e4:	12e7ed63          	bltu	a5,a4,10001b1e <.L6>
            {
                /* Traverse the list from the start (lowest address) block until
                 * one of adequate size is found. */
                pxPreviousBlock = &xStart;
100019e8:	1001c7b7          	lui	a5,0x1001c
100019ec:	8ec78793          	addi	a5,a5,-1812 # 1001b8ec <xStart>
100019f0:	fef42423          	sw	a5,-24(s0)
                pxBlock = heapPROTECT_BLOCK_POINTER( xStart.pxNextFreeBlock );
100019f4:	1001c7b7          	lui	a5,0x1001c
100019f8:	8ec78793          	addi	a5,a5,-1812 # 1001b8ec <xStart>
100019fc:	439c                	lw	a5,0(a5)
100019fe:	fef42623          	sw	a5,-20(s0)
                heapVALIDATE_BLOCK_POINTER( pxBlock );

                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10001a02:	a811                	j	10001a16 <.L7>

10001a04 <.L9>:
                {
                    pxPreviousBlock = pxBlock;
10001a04:	fec42783          	lw	a5,-20(s0)
10001a08:	fef42423          	sw	a5,-24(s0)
                    pxBlock = heapPROTECT_BLOCK_POINTER( pxBlock->pxNextFreeBlock );
10001a0c:	fec42783          	lw	a5,-20(s0)
10001a10:	439c                	lw	a5,0(a5)
10001a12:	fef42623          	sw	a5,-20(s0)

10001a16 <.L7>:
                while( ( pxBlock->xBlockSize < xWantedSize ) && ( pxBlock->pxNextFreeBlock != heapPROTECT_BLOCK_POINTER( NULL ) ) )
10001a16:	fec42783          	lw	a5,-20(s0)
10001a1a:	43dc                	lw	a5,4(a5)
10001a1c:	fcc42703          	lw	a4,-52(s0)
10001a20:	00e7f663          	bgeu	a5,a4,10001a2c <.L8>
10001a24:	fec42783          	lw	a5,-20(s0)
10001a28:	439c                	lw	a5,0(a5)
10001a2a:	ffe9                	bnez	a5,10001a04 <.L9>

10001a2c <.L8>:
                    heapVALIDATE_BLOCK_POINTER( pxBlock );
                }

                /* If the end marker was reached then a block of adequate size
                 * was not found. */
                if( pxBlock != pxEnd )
10001a2c:	1001c7b7          	lui	a5,0x1001c
10001a30:	8f47a783          	lw	a5,-1804(a5) # 1001b8f4 <pxEnd>
10001a34:	fec42703          	lw	a4,-20(s0)
10001a38:	0ef70363          	beq	a4,a5,10001b1e <.L6>
                {
                    /* Return the memory space pointed to - jumping over the
                     * BlockLink_t structure at its start. */
                    pvReturn = ( void * ) ( ( ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxPreviousBlock->pxNextFreeBlock ) ) + xHeapStructSize );
10001a3c:	fe842783          	lw	a5,-24(s0)
10001a40:	4398                	lw	a4,0(a5)
10001a42:	47c1                	li	a5,16
10001a44:	97ba                	add	a5,a5,a4
10001a46:	fef42223          	sw	a5,-28(s0)
                    heapVALIDATE_BLOCK_POINTER( pvReturn );

                    /* This block is being returned for use so must be taken out
                     * of the list of free blocks. */
                    pxPreviousBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
10001a4a:	fec42783          	lw	a5,-20(s0)
10001a4e:	4398                	lw	a4,0(a5)
10001a50:	fe842783          	lw	a5,-24(s0)
10001a54:	c398                	sw	a4,0(a5)

                    /* If the block is larger than required it can be split into
                     * two. */
                    configASSERT( heapSUBTRACT_WILL_UNDERFLOW( pxBlock->xBlockSize, xWantedSize ) == 0 );

                    if( ( pxBlock->xBlockSize - xWantedSize ) > heapMINIMUM_BLOCK_SIZE )
10001a56:	fec42783          	lw	a5,-20(s0)
10001a5a:	43d8                	lw	a4,4(a5)
10001a5c:	fcc42783          	lw	a5,-52(s0)
10001a60:	8f1d                	sub	a4,a4,a5
10001a62:	47c1                	li	a5,16
10001a64:	0786                	slli	a5,a5,0x1
10001a66:	04e7f263          	bgeu	a5,a4,10001aaa <.L10>
                    {
                        /* This block is to be split into two.  Create a new
                         * block following the number of bytes requested. The void
                         * cast is used to prevent byte alignment warnings from the
                         * compiler. */
                        pxNewBlockLink = ( void * ) ( ( ( uint8_t * ) pxBlock ) + xWantedSize );
10001a6a:	fec42703          	lw	a4,-20(s0)
10001a6e:	fcc42783          	lw	a5,-52(s0)
10001a72:	97ba                	add	a5,a5,a4
10001a74:	fcf42c23          	sw	a5,-40(s0)
                        configASSERT( ( ( ( size_t ) pxNewBlockLink ) & portBYTE_ALIGNMENT_MASK ) == 0 );

                        /* Calculate the sizes of two blocks split from the
                         * single block. */
                        pxNewBlockLink->xBlockSize = pxBlock->xBlockSize - xWantedSize;
10001a78:	fec42783          	lw	a5,-20(s0)
10001a7c:	43d8                	lw	a4,4(a5)
10001a7e:	fcc42783          	lw	a5,-52(s0)
10001a82:	8f1d                	sub	a4,a4,a5
10001a84:	fd842783          	lw	a5,-40(s0)
10001a88:	c3d8                	sw	a4,4(a5)
                        pxBlock->xBlockSize = xWantedSize;
10001a8a:	fec42783          	lw	a5,-20(s0)
10001a8e:	fcc42703          	lw	a4,-52(s0)
10001a92:	c3d8                	sw	a4,4(a5)

                        /* Insert the new block into the list of free blocks. */
                        pxNewBlockLink->pxNextFreeBlock = pxPreviousBlock->pxNextFreeBlock;
10001a94:	fe842783          	lw	a5,-24(s0)
10001a98:	4398                	lw	a4,0(a5)
10001a9a:	fd842783          	lw	a5,-40(s0)
10001a9e:	c398                	sw	a4,0(a5)
                        pxPreviousBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxNewBlockLink );
10001aa0:	fe842783          	lw	a5,-24(s0)
10001aa4:	fd842703          	lw	a4,-40(s0)
10001aa8:	c398                	sw	a4,0(a5)

10001aaa <.L10>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xFreeBytesRemaining -= pxBlock->xBlockSize;
10001aaa:	1001c7b7          	lui	a5,0x1001c
10001aae:	8f87a703          	lw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
10001ab2:	fec42783          	lw	a5,-20(s0)
10001ab6:	43dc                	lw	a5,4(a5)
10001ab8:	8f1d                	sub	a4,a4,a5
10001aba:	1001c7b7          	lui	a5,0x1001c
10001abe:	8ee7ac23          	sw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>

                    if( xFreeBytesRemaining < xMinimumEverFreeBytesRemaining )
10001ac2:	1001c7b7          	lui	a5,0x1001c
10001ac6:	8f87a703          	lw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
10001aca:	1001c7b7          	lui	a5,0x1001c
10001ace:	8fc7a783          	lw	a5,-1796(a5) # 1001b8fc <xMinimumEverFreeBytesRemaining>
10001ad2:	00f77a63          	bgeu	a4,a5,10001ae6 <.L11>
                    {
                        xMinimumEverFreeBytesRemaining = xFreeBytesRemaining;
10001ad6:	1001c7b7          	lui	a5,0x1001c
10001ada:	8f87a703          	lw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
10001ade:	1001c7b7          	lui	a5,0x1001c
10001ae2:	8ee7ae23          	sw	a4,-1796(a5) # 1001b8fc <xMinimumEverFreeBytesRemaining>

10001ae6 <.L11>:
                    else
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    xAllocatedBlockSize = pxBlock->xBlockSize;
10001ae6:	fec42783          	lw	a5,-20(s0)
10001aea:	43dc                	lw	a5,4(a5)
10001aec:	fef42023          	sw	a5,-32(s0)

                    /* The block is being returned - it is allocated and owned
                     * by the application and has no "next" block. */
                    heapALLOCATE_BLOCK( pxBlock );
10001af0:	fec42783          	lw	a5,-20(s0)
10001af4:	43d8                	lw	a4,4(a5)
10001af6:	800007b7          	lui	a5,0x80000
10001afa:	8f5d                	or	a4,a4,a5
10001afc:	fec42783          	lw	a5,-20(s0)
10001b00:	c3d8                	sw	a4,4(a5)
                    pxBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10001b02:	fec42783          	lw	a5,-20(s0)
10001b06:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ff00000>
                    xNumberOfSuccessfulAllocations++;
10001b0a:	1001c7b7          	lui	a5,0x1001c
10001b0e:	9007a783          	lw	a5,-1792(a5) # 1001b900 <xNumberOfSuccessfulAllocations>
10001b12:	00178713          	addi	a4,a5,1
10001b16:	1001c7b7          	lui	a5,0x1001c
10001b1a:	90e7a023          	sw	a4,-1792(a5) # 1001b900 <xNumberOfSuccessfulAllocations>

10001b1e <.L6>:
        traceMALLOC( pvReturn, xAllocatedBlockSize );

        /* Prevent compiler warnings when trace macros are not used. */
        ( void ) xAllocatedBlockSize;
    }
    ( void ) xTaskResumeAll();
10001b1e:	1af000ef          	jal	100024cc <xTaskResumeAll>

    #if ( configUSE_MALLOC_FAILED_HOOK == 1 )
    {
        if( pvReturn == NULL )
10001b22:	fe442783          	lw	a5,-28(s0)
10001b26:	e399                	bnez	a5,10001b2c <.L12>
        {
            vApplicationMallocFailedHook();
10001b28:	df0ff0ef          	jal	10001118 <vApplicationMallocFailedHook>

10001b2c <.L12>:
        }
    }
    #endif /* if ( configUSE_MALLOC_FAILED_HOOK == 1 ) */

    configASSERT( ( ( ( size_t ) pvReturn ) & ( size_t ) portBYTE_ALIGNMENT_MASK ) == 0 );
    return pvReturn;
10001b2c:	fe442783          	lw	a5,-28(s0)
}
10001b30:	853e                	mv	a0,a5
10001b32:	50f2                	lw	ra,60(sp)
10001b34:	5462                	lw	s0,56(sp)
10001b36:	6121                	addi	sp,sp,64
10001b38:	8082                	ret

10001b3a <vPortFree>:
/*-----------------------------------------------------------*/

void vPortFree( void * pv )
{
10001b3a:	7179                	addi	sp,sp,-48
10001b3c:	d606                	sw	ra,44(sp)
10001b3e:	d422                	sw	s0,40(sp)
10001b40:	1800                	addi	s0,sp,48
10001b42:	fca42e23          	sw	a0,-36(s0)
    uint8_t * puc = ( uint8_t * ) pv;
10001b46:	fdc42783          	lw	a5,-36(s0)
10001b4a:	fef42623          	sw	a5,-20(s0)
    BlockLink_t * pxLink;

    if( pv != NULL )
10001b4e:	fdc42783          	lw	a5,-36(s0)
10001b52:	cfad                	beqz	a5,10001bcc <.L16>
    {
        /* The memory being freed will have an BlockLink_t structure immediately
         * before it. */
        puc -= xHeapStructSize;
10001b54:	47c1                	li	a5,16
10001b56:	40f007b3          	neg	a5,a5
10001b5a:	fec42703          	lw	a4,-20(s0)
10001b5e:	97ba                	add	a5,a5,a4
10001b60:	fef42623          	sw	a5,-20(s0)

        /* This casting is to keep the compiler from issuing warnings. */
        pxLink = ( void * ) puc;
10001b64:	fec42783          	lw	a5,-20(s0)
10001b68:	fef42423          	sw	a5,-24(s0)

        heapVALIDATE_BLOCK_POINTER( pxLink );
        configASSERT( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 );
        configASSERT( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) );

        if( heapBLOCK_IS_ALLOCATED( pxLink ) != 0 )
10001b6c:	fe842783          	lw	a5,-24(s0)
10001b70:	43dc                	lw	a5,4(a5)
10001b72:	0407dd63          	bgez	a5,10001bcc <.L16>
        {
            if( pxLink->pxNextFreeBlock == heapPROTECT_BLOCK_POINTER( NULL ) )
10001b76:	fe842783          	lw	a5,-24(s0)
10001b7a:	439c                	lw	a5,0(a5)
10001b7c:	eba1                	bnez	a5,10001bcc <.L16>
            {
                /* The block is being returned to the heap - it is no longer
                 * allocated. */
                heapFREE_BLOCK( pxLink );
10001b7e:	fe842783          	lw	a5,-24(s0)
10001b82:	43d8                	lw	a4,4(a5)
10001b84:	800007b7          	lui	a5,0x80000
10001b88:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6fefffff>
10001b8a:	8f7d                	and	a4,a4,a5
10001b8c:	fe842783          	lw	a5,-24(s0)
10001b90:	c3d8                	sw	a4,4(a5)
                        ( void ) memset( puc + xHeapStructSize, 0, pxLink->xBlockSize - xHeapStructSize );
                    }
                }
                #endif

                vTaskSuspendAll();
10001b92:	115000ef          	jal	100024a6 <vTaskSuspendAll>
                {
                    /* Add this block to the list of free blocks. */
                    xFreeBytesRemaining += pxLink->xBlockSize;
10001b96:	fe842783          	lw	a5,-24(s0)
10001b9a:	43d8                	lw	a4,4(a5)
10001b9c:	1001c7b7          	lui	a5,0x1001c
10001ba0:	8f87a783          	lw	a5,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
10001ba4:	973e                	add	a4,a4,a5
10001ba6:	1001c7b7          	lui	a5,0x1001c
10001baa:	8ee7ac23          	sw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
                    traceFREE( pv, pxLink->xBlockSize );
                    prvInsertBlockIntoFreeList( ( ( BlockLink_t * ) pxLink ) );
10001bae:	fe842503          	lw	a0,-24(s0)
10001bb2:	221d                	jal	10001cd8 <prvInsertBlockIntoFreeList>
                    xNumberOfSuccessfulFrees++;
10001bb4:	1001c7b7          	lui	a5,0x1001c
10001bb8:	9047a783          	lw	a5,-1788(a5) # 1001b904 <xNumberOfSuccessfulFrees>
10001bbc:	00178713          	addi	a4,a5,1
10001bc0:	1001c7b7          	lui	a5,0x1001c
10001bc4:	90e7a223          	sw	a4,-1788(a5) # 1001b904 <xNumberOfSuccessfulFrees>
                }
                ( void ) xTaskResumeAll();
10001bc8:	105000ef          	jal	100024cc <xTaskResumeAll>

10001bcc <.L16>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
}
10001bcc:	0001                	nop
10001bce:	50b2                	lw	ra,44(sp)
10001bd0:	5422                	lw	s0,40(sp)
10001bd2:	6145                	addi	sp,sp,48
10001bd4:	8082                	ret

10001bd6 <prvHeapInit>:
    return pv;
}
/*-----------------------------------------------------------*/

static void prvHeapInit( void ) /* PRIVILEGED_FUNCTION */
{
10001bd6:	1101                	addi	sp,sp,-32
10001bd8:	ce06                	sw	ra,28(sp)
10001bda:	cc22                	sw	s0,24(sp)
10001bdc:	1000                	addi	s0,sp,32
    BlockLink_t * pxFirstFreeBlock;
    portPOINTER_SIZE_TYPE uxStartAddress, uxEndAddress;
    size_t xTotalHeapSize = configTOTAL_HEAP_SIZE;
10001bde:	67c1                	lui	a5,0x10
10001be0:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Ldebug_info0+0x27f9>
10001be4:	fef42423          	sw	a5,-24(s0)

    /* Ensure the heap starts on a correctly aligned boundary. */
    uxStartAddress = ( portPOINTER_SIZE_TYPE ) ucHeap;
10001be8:	1000c7b7          	lui	a5,0x1000c
10001bec:	cf878793          	addi	a5,a5,-776 # 1000bcf8 <ucHeap>
10001bf0:	fef42623          	sw	a5,-20(s0)

    if( ( uxStartAddress & portBYTE_ALIGNMENT_MASK ) != 0 )
10001bf4:	fec42783          	lw	a5,-20(s0)
10001bf8:	8bbd                	andi	a5,a5,15
10001bfa:	c79d                	beqz	a5,10001c28 <.L29>
    {
        uxStartAddress += ( portBYTE_ALIGNMENT - 1 );
10001bfc:	fec42783          	lw	a5,-20(s0)
10001c00:	07bd                	addi	a5,a5,15
10001c02:	fef42623          	sw	a5,-20(s0)
        uxStartAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10001c06:	fec42783          	lw	a5,-20(s0)
10001c0a:	9bc1                	andi	a5,a5,-16
10001c0c:	fef42623          	sw	a5,-20(s0)
        xTotalHeapSize -= ( size_t ) ( uxStartAddress - ( portPOINTER_SIZE_TYPE ) ucHeap );
10001c10:	fe842703          	lw	a4,-24(s0)
10001c14:	fec42783          	lw	a5,-20(s0)
10001c18:	8f1d                	sub	a4,a4,a5
10001c1a:	1000c7b7          	lui	a5,0x1000c
10001c1e:	cf878793          	addi	a5,a5,-776 # 1000bcf8 <ucHeap>
10001c22:	97ba                	add	a5,a5,a4
10001c24:	fef42423          	sw	a5,-24(s0)

10001c28 <.L29>:
    }
    #endif

    /* xStart is used to hold a pointer to the first item in the list of free
     * blocks.  The void cast is used to prevent compiler warnings. */
    xStart.pxNextFreeBlock = ( void * ) heapPROTECT_BLOCK_POINTER( uxStartAddress );
10001c28:	fec42703          	lw	a4,-20(s0)
10001c2c:	1001c7b7          	lui	a5,0x1001c
10001c30:	8ec78793          	addi	a5,a5,-1812 # 1001b8ec <xStart>
10001c34:	c398                	sw	a4,0(a5)
    xStart.xBlockSize = ( size_t ) 0;
10001c36:	1001c7b7          	lui	a5,0x1001c
10001c3a:	8ec78793          	addi	a5,a5,-1812 # 1001b8ec <xStart>
10001c3e:	0007a223          	sw	zero,4(a5)

    /* pxEnd is used to mark the end of the list of free blocks and is inserted
     * at the end of the heap space. */
    uxEndAddress = uxStartAddress + ( portPOINTER_SIZE_TYPE ) xTotalHeapSize;
10001c42:	fec42703          	lw	a4,-20(s0)
10001c46:	fe842783          	lw	a5,-24(s0)
10001c4a:	97ba                	add	a5,a5,a4
10001c4c:	fef42223          	sw	a5,-28(s0)
    uxEndAddress -= ( portPOINTER_SIZE_TYPE ) xHeapStructSize;
10001c50:	47c1                	li	a5,16
10001c52:	fe442703          	lw	a4,-28(s0)
10001c56:	40f707b3          	sub	a5,a4,a5
10001c5a:	fef42223          	sw	a5,-28(s0)
    uxEndAddress &= ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK );
10001c5e:	fe442783          	lw	a5,-28(s0)
10001c62:	9bc1                	andi	a5,a5,-16
10001c64:	fef42223          	sw	a5,-28(s0)
    pxEnd = ( BlockLink_t * ) uxEndAddress;
10001c68:	fe442703          	lw	a4,-28(s0)
10001c6c:	1001c7b7          	lui	a5,0x1001c
10001c70:	8ee7aa23          	sw	a4,-1804(a5) # 1001b8f4 <pxEnd>
    pxEnd->xBlockSize = 0;
10001c74:	1001c7b7          	lui	a5,0x1001c
10001c78:	8f47a783          	lw	a5,-1804(a5) # 1001b8f4 <pxEnd>
10001c7c:	0007a223          	sw	zero,4(a5)
    pxEnd->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( NULL );
10001c80:	1001c7b7          	lui	a5,0x1001c
10001c84:	8f47a783          	lw	a5,-1804(a5) # 1001b8f4 <pxEnd>
10001c88:	0007a023          	sw	zero,0(a5)

    /* To start with there is a single free block that is sized to take up the
     * entire heap space, minus the space taken by pxEnd. */
    pxFirstFreeBlock = ( BlockLink_t * ) uxStartAddress;
10001c8c:	fec42783          	lw	a5,-20(s0)
10001c90:	fef42023          	sw	a5,-32(s0)
    pxFirstFreeBlock->xBlockSize = ( size_t ) ( uxEndAddress - ( portPOINTER_SIZE_TYPE ) pxFirstFreeBlock );
10001c94:	fe042783          	lw	a5,-32(s0)
10001c98:	fe442703          	lw	a4,-28(s0)
10001c9c:	8f1d                	sub	a4,a4,a5
10001c9e:	fe042783          	lw	a5,-32(s0)
10001ca2:	c3d8                	sw	a4,4(a5)
    pxFirstFreeBlock->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10001ca4:	1001c7b7          	lui	a5,0x1001c
10001ca8:	8f47a703          	lw	a4,-1804(a5) # 1001b8f4 <pxEnd>
10001cac:	fe042783          	lw	a5,-32(s0)
10001cb0:	c398                	sw	a4,0(a5)

    /* Only one block exists - and it covers the entire usable heap space. */
    xMinimumEverFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10001cb2:	fe042783          	lw	a5,-32(s0)
10001cb6:	43d8                	lw	a4,4(a5)
10001cb8:	1001c7b7          	lui	a5,0x1001c
10001cbc:	8ee7ae23          	sw	a4,-1796(a5) # 1001b8fc <xMinimumEverFreeBytesRemaining>
    xFreeBytesRemaining = pxFirstFreeBlock->xBlockSize;
10001cc0:	fe042783          	lw	a5,-32(s0)
10001cc4:	43d8                	lw	a4,4(a5)
10001cc6:	1001c7b7          	lui	a5,0x1001c
10001cca:	8ee7ac23          	sw	a4,-1800(a5) # 1001b8f8 <xFreeBytesRemaining>
}
10001cce:	0001                	nop
10001cd0:	40f2                	lw	ra,28(sp)
10001cd2:	4462                	lw	s0,24(sp)
10001cd4:	6105                	addi	sp,sp,32
10001cd6:	8082                	ret

10001cd8 <prvInsertBlockIntoFreeList>:
/*-----------------------------------------------------------*/

static void prvInsertBlockIntoFreeList( BlockLink_t * pxBlockToInsert ) /* PRIVILEGED_FUNCTION */
{
10001cd8:	7179                	addi	sp,sp,-48
10001cda:	d606                	sw	ra,44(sp)
10001cdc:	d422                	sw	s0,40(sp)
10001cde:	1800                	addi	s0,sp,48
10001ce0:	fca42e23          	sw	a0,-36(s0)
    BlockLink_t * pxIterator;
    uint8_t * puc;

    /* Iterate through the list until a block is found that has a higher address
     * than the block being inserted. */
    for( pxIterator = &xStart; heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) < pxBlockToInsert; pxIterator = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10001ce4:	1001c7b7          	lui	a5,0x1001c
10001ce8:	8ec78793          	addi	a5,a5,-1812 # 1001b8ec <xStart>
10001cec:	fef42623          	sw	a5,-20(s0)
10001cf0:	a031                	j	10001cfc <.L31>

10001cf2 <.L32>:
10001cf2:	fec42783          	lw	a5,-20(s0)
10001cf6:	439c                	lw	a5,0(a5)
10001cf8:	fef42623          	sw	a5,-20(s0)

10001cfc <.L31>:
10001cfc:	fec42783          	lw	a5,-20(s0)
10001d00:	439c                	lw	a5,0(a5)
10001d02:	fdc42703          	lw	a4,-36(s0)
10001d06:	fee7e6e3          	bltu	a5,a4,10001cf2 <.L32>
        heapVALIDATE_BLOCK_POINTER( pxIterator );
    }

    /* Do the block being inserted, and the block it is being inserted after
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxIterator;
10001d0a:	fec42783          	lw	a5,-20(s0)
10001d0e:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxIterator->xBlockSize ) == ( uint8_t * ) pxBlockToInsert )
10001d12:	fec42783          	lw	a5,-20(s0)
10001d16:	43dc                	lw	a5,4(a5)
10001d18:	fe842703          	lw	a4,-24(s0)
10001d1c:	97ba                	add	a5,a5,a4
10001d1e:	fdc42703          	lw	a4,-36(s0)
10001d22:	02f71063          	bne	a4,a5,10001d42 <.L33>
    {
        pxIterator->xBlockSize += pxBlockToInsert->xBlockSize;
10001d26:	fec42783          	lw	a5,-20(s0)
10001d2a:	43d8                	lw	a4,4(a5)
10001d2c:	fdc42783          	lw	a5,-36(s0)
10001d30:	43dc                	lw	a5,4(a5)
10001d32:	973e                	add	a4,a4,a5
10001d34:	fec42783          	lw	a5,-20(s0)
10001d38:	c3d8                	sw	a4,4(a5)
        pxBlockToInsert = pxIterator;
10001d3a:	fec42783          	lw	a5,-20(s0)
10001d3e:	fcf42e23          	sw	a5,-36(s0)

10001d42 <.L33>:
        mtCOVERAGE_TEST_MARKER();
    }

    /* Do the block being inserted, and the block it is being inserted before
     * make a contiguous block of memory? */
    puc = ( uint8_t * ) pxBlockToInsert;
10001d42:	fdc42783          	lw	a5,-36(s0)
10001d46:	fef42423          	sw	a5,-24(s0)

    if( ( puc + pxBlockToInsert->xBlockSize ) == ( uint8_t * ) heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) )
10001d4a:	fdc42783          	lw	a5,-36(s0)
10001d4e:	43dc                	lw	a5,4(a5)
10001d50:	fe842703          	lw	a4,-24(s0)
10001d54:	973e                	add	a4,a4,a5
10001d56:	fec42783          	lw	a5,-20(s0)
10001d5a:	439c                	lw	a5,0(a5)
10001d5c:	04f71663          	bne	a4,a5,10001da8 <.L34>
    {
        if( heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock ) != pxEnd )
10001d60:	fec42783          	lw	a5,-20(s0)
10001d64:	4398                	lw	a4,0(a5)
10001d66:	1001c7b7          	lui	a5,0x1001c
10001d6a:	8f47a783          	lw	a5,-1804(a5) # 1001b8f4 <pxEnd>
10001d6e:	02f70563          	beq	a4,a5,10001d98 <.L35>
        {
            /* Form one big block from the two blocks. */
            pxBlockToInsert->xBlockSize += heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->xBlockSize;
10001d72:	fdc42783          	lw	a5,-36(s0)
10001d76:	43d8                	lw	a4,4(a5)
10001d78:	fec42783          	lw	a5,-20(s0)
10001d7c:	439c                	lw	a5,0(a5)
10001d7e:	43dc                	lw	a5,4(a5)
10001d80:	973e                	add	a4,a4,a5
10001d82:	fdc42783          	lw	a5,-36(s0)
10001d86:	c3d8                	sw	a4,4(a5)
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxIterator->pxNextFreeBlock )->pxNextFreeBlock;
10001d88:	fec42783          	lw	a5,-20(s0)
10001d8c:	439c                	lw	a5,0(a5)
10001d8e:	4398                	lw	a4,0(a5)
10001d90:	fdc42783          	lw	a5,-36(s0)
10001d94:	c398                	sw	a4,0(a5)
10001d96:	a839                	j	10001db4 <.L36>

10001d98 <.L35>:
        }
        else
        {
            pxBlockToInsert->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxEnd );
10001d98:	1001c7b7          	lui	a5,0x1001c
10001d9c:	8f47a703          	lw	a4,-1804(a5) # 1001b8f4 <pxEnd>
10001da0:	fdc42783          	lw	a5,-36(s0)
10001da4:	c398                	sw	a4,0(a5)
10001da6:	a039                	j	10001db4 <.L36>

10001da8 <.L34>:
        }
    }
    else
    {
        pxBlockToInsert->pxNextFreeBlock = pxIterator->pxNextFreeBlock;
10001da8:	fec42783          	lw	a5,-20(s0)
10001dac:	4398                	lw	a4,0(a5)
10001dae:	fdc42783          	lw	a5,-36(s0)
10001db2:	c398                	sw	a4,0(a5)

10001db4 <.L36>:

    /* If the block being inserted plugged a gap, so was merged with the block
     * before and the block after, then it's pxNextFreeBlock pointer will have
     * already been set, and should not be set here as that would make it point
     * to itself. */
    if( pxIterator != pxBlockToInsert )
10001db4:	fec42703          	lw	a4,-20(s0)
10001db8:	fdc42783          	lw	a5,-36(s0)
10001dbc:	00f70763          	beq	a4,a5,10001dca <.L38>
    {
        pxIterator->pxNextFreeBlock = heapPROTECT_BLOCK_POINTER( pxBlockToInsert );
10001dc0:	fec42783          	lw	a5,-20(s0)
10001dc4:	fdc42703          	lw	a4,-36(s0)
10001dc8:	c398                	sw	a4,0(a5)

10001dca <.L38>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
10001dca:	0001                	nop
10001dcc:	50b2                	lw	ra,44(sp)
10001dce:	5422                	lw	s0,40(sp)
10001dd0:	6145                	addi	sp,sp,48
10001dd2:	8082                	ret

10001dd4 <prvCreateTask>:
                                  const char * const pcName,
                                  const configSTACK_DEPTH_TYPE uxStackDepth,
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask )
    {
10001dd4:	7139                	addi	sp,sp,-64
10001dd6:	de06                	sw	ra,60(sp)
10001dd8:	dc22                	sw	s0,56(sp)
10001dda:	0080                	addi	s0,sp,64
10001ddc:	fca42e23          	sw	a0,-36(s0)
10001de0:	fcb42c23          	sw	a1,-40(s0)
10001de4:	fcc42a23          	sw	a2,-44(s0)
10001de8:	fcd42823          	sw	a3,-48(s0)
10001dec:	fce42623          	sw	a4,-52(s0)
10001df0:	fcf42423          	sw	a5,-56(s0)

10001df4 <.LBB2>:

            /* Allocate space for the stack used by the task being created. */
            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxStack = pvPortMallocStack( ( ( ( size_t ) uxStackDepth ) * sizeof( StackType_t ) ) );
10001df4:	fd442783          	lw	a5,-44(s0)
10001df8:	078a                	slli	a5,a5,0x2
10001dfa:	853e                	mv	a0,a5
10001dfc:	3699                	jal	10001942 <pvPortMalloc>
10001dfe:	fea42423          	sw	a0,-24(s0)

            if( pxStack != NULL )
10001e02:	fe842783          	lw	a5,-24(s0)
10001e06:	cb95                	beqz	a5,10001e3a <.L2>
            {
                /* Allocate space for the TCB. */
                /* MISRA Ref 11.5.1 [Malloc memory assignment] */
                /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                /* coverity[misra_c_2012_rule_11_5_violation] */
                pxNewTCB = ( TCB_t * ) pvPortMalloc( sizeof( TCB_t ) );
10001e08:	05c00513          	li	a0,92
10001e0c:	3e1d                	jal	10001942 <pvPortMalloc>
10001e0e:	fea42623          	sw	a0,-20(s0)

                if( pxNewTCB != NULL )
10001e12:	fec42783          	lw	a5,-20(s0)
10001e16:	cf91                	beqz	a5,10001e32 <.L3>
                {
                    ( void ) memset( ( void * ) pxNewTCB, 0x00, sizeof( TCB_t ) );
10001e18:	05c00613          	li	a2,92
10001e1c:	4581                	li	a1,0
10001e1e:	fec42503          	lw	a0,-20(s0)
10001e22:	101060ef          	jal	10008722 <memset>

                    /* Store the stack location in the TCB. */
                    pxNewTCB->pxStack = pxStack;
10001e26:	fec42783          	lw	a5,-20(s0)
10001e2a:	fe842703          	lw	a4,-24(s0)
10001e2e:	db98                	sw	a4,48(a5)
10001e30:	a039                	j	10001e3e <.L4>

10001e32 <.L3>:
                }
                else
                {
                    /* The stack cannot be used as the TCB was not created.  Free
                     * it again. */
                    vPortFreeStack( pxStack );
10001e32:	fe842503          	lw	a0,-24(s0)
10001e36:	3311                	jal	10001b3a <vPortFree>
10001e38:	a019                	j	10001e3e <.L4>

10001e3a <.L2>:
                }
            }
            else
            {
                pxNewTCB = NULL;
10001e3a:	fe042623          	sw	zero,-20(s0)

10001e3e <.L4>:
            }
        }
        #endif /* portSTACK_GROWTH */

        if( pxNewTCB != NULL )
10001e3e:	fec42783          	lw	a5,-20(s0)
10001e42:	c38d                	beqz	a5,10001e64 <.L5>
                 * task was created dynamically in case it is later deleted. */
                pxNewTCB->ucStaticallyAllocated = tskDYNAMICALLY_ALLOCATED_STACK_AND_TCB;
            }
            #endif /* tskSTATIC_AND_DYNAMIC_ALLOCATION_POSSIBLE */

            prvInitialiseNewTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask, pxNewTCB, NULL );
10001e44:	4881                	li	a7,0
10001e46:	fec42803          	lw	a6,-20(s0)
10001e4a:	fc842783          	lw	a5,-56(s0)
10001e4e:	fcc42703          	lw	a4,-52(s0)
10001e52:	fd042683          	lw	a3,-48(s0)
10001e56:	fd442603          	lw	a2,-44(s0)
10001e5a:	fd842583          	lw	a1,-40(s0)
10001e5e:	fdc42503          	lw	a0,-36(s0)
10001e62:	289d                	jal	10001ed8 <prvInitialiseNewTask>

10001e64 <.L5>:
        }

        return pxNewTCB;
10001e64:	fec42783          	lw	a5,-20(s0)
    }
10001e68:	853e                	mv	a0,a5
10001e6a:	50f2                	lw	ra,60(sp)
10001e6c:	5462                	lw	s0,56(sp)
10001e6e:	6121                	addi	sp,sp,64
10001e70:	8082                	ret

10001e72 <xTaskCreate>:
                            const char * const pcName,
                            const configSTACK_DEPTH_TYPE uxStackDepth,
                            void * const pvParameters,
                            UBaseType_t uxPriority,
                            TaskHandle_t * const pxCreatedTask )
    {
10001e72:	7139                	addi	sp,sp,-64
10001e74:	de06                	sw	ra,60(sp)
10001e76:	dc22                	sw	s0,56(sp)
10001e78:	0080                	addi	s0,sp,64
10001e7a:	fca42e23          	sw	a0,-36(s0)
10001e7e:	fcb42c23          	sw	a1,-40(s0)
10001e82:	fcc42a23          	sw	a2,-44(s0)
10001e86:	fcd42823          	sw	a3,-48(s0)
10001e8a:	fce42623          	sw	a4,-52(s0)
10001e8e:	fcf42423          	sw	a5,-56(s0)
        TCB_t * pxNewTCB;
        BaseType_t xReturn;

        traceENTER_xTaskCreate( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );

        pxNewTCB = prvCreateTask( pxTaskCode, pcName, uxStackDepth, pvParameters, uxPriority, pxCreatedTask );
10001e92:	fc842783          	lw	a5,-56(s0)
10001e96:	fcc42703          	lw	a4,-52(s0)
10001e9a:	fd042683          	lw	a3,-48(s0)
10001e9e:	fd442603          	lw	a2,-44(s0)
10001ea2:	fd842583          	lw	a1,-40(s0)
10001ea6:	fdc42503          	lw	a0,-36(s0)
10001eaa:	372d                	jal	10001dd4 <prvCreateTask>
10001eac:	fea42423          	sw	a0,-24(s0)

        if( pxNewTCB != NULL )
10001eb0:	fe842783          	lw	a5,-24(s0)
10001eb4:	cb81                	beqz	a5,10001ec4 <.L8>
                /* Set the task's affinity before scheduling it. */
                pxNewTCB->uxCoreAffinityMask = configTASK_DEFAULT_CORE_AFFINITY;
            }
            #endif

            prvAddNewTaskToReadyList( pxNewTCB );
10001eb6:	fe842503          	lw	a0,-24(s0)
10001eba:	22ad                	jal	10002024 <prvAddNewTaskToReadyList>
            xReturn = pdPASS;
10001ebc:	4785                	li	a5,1
10001ebe:	fef42623          	sw	a5,-20(s0)
10001ec2:	a021                	j	10001eca <.L9>

10001ec4 <.L8>:
        }
        else
        {
            xReturn = errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
10001ec4:	57fd                	li	a5,-1
10001ec6:	fef42623          	sw	a5,-20(s0)

10001eca <.L9>:
        }

        traceRETURN_xTaskCreate( xReturn );

        return xReturn;
10001eca:	fec42783          	lw	a5,-20(s0)
    }
10001ece:	853e                	mv	a0,a5
10001ed0:	50f2                	lw	ra,60(sp)
10001ed2:	5462                	lw	s0,56(sp)
10001ed4:	6121                	addi	sp,sp,64
10001ed6:	8082                	ret

10001ed8 <prvInitialiseNewTask>:
                                  void * const pvParameters,
                                  UBaseType_t uxPriority,
                                  TaskHandle_t * const pxCreatedTask,
                                  TCB_t * pxNewTCB,
                                  const MemoryRegion_t * const xRegions )
{
10001ed8:	7139                	addi	sp,sp,-64
10001eda:	de06                	sw	ra,60(sp)
10001edc:	dc22                	sw	s0,56(sp)
10001ede:	0080                	addi	s0,sp,64
10001ee0:	fca42e23          	sw	a0,-36(s0)
10001ee4:	fcb42c23          	sw	a1,-40(s0)
10001ee8:	fcc42a23          	sw	a2,-44(s0)
10001eec:	fcd42823          	sw	a3,-48(s0)
10001ef0:	fce42623          	sw	a4,-52(s0)
10001ef4:	fcf42423          	sw	a5,-56(s0)
10001ef8:	fd042223          	sw	a6,-60(s0)
10001efc:	fd142023          	sw	a7,-64(s0)

    /* Avoid dependency on memset() if it is not required. */
    #if ( tskSET_NEW_STACKS_TO_KNOWN_VALUE == 1 )
    {
        /* Fill the stack with a known value to assist debugging. */
        ( void ) memset( pxNewTCB->pxStack, ( int ) tskSTACK_FILL_BYTE, ( size_t ) uxStackDepth * sizeof( StackType_t ) );
10001f00:	fc442783          	lw	a5,-60(s0)
10001f04:	5b98                	lw	a4,48(a5)
10001f06:	fd442783          	lw	a5,-44(s0)
10001f0a:	078a                	slli	a5,a5,0x2
10001f0c:	863e                	mv	a2,a5
10001f0e:	0a500593          	li	a1,165
10001f12:	853a                	mv	a0,a4
10001f14:	00f060ef          	jal	10008722 <memset>
     * grows from high memory to low (as per the 80x86) or vice versa.
     * portSTACK_GROWTH is used to make the result positive or negative as required
     * by the port. */
    #if ( portSTACK_GROWTH < 0 )
    {
        pxTopOfStack = &( pxNewTCB->pxStack[ uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 ] );
10001f18:	fc442783          	lw	a5,-60(s0)
10001f1c:	5b98                	lw	a4,48(a5)
10001f1e:	fd442683          	lw	a3,-44(s0)
10001f22:	400007b7          	lui	a5,0x40000
10001f26:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2fefffff>
10001f28:	97b6                	add	a5,a5,a3
10001f2a:	078a                	slli	a5,a5,0x2
10001f2c:	97ba                	add	a5,a5,a4
10001f2e:	fef42423          	sw	a5,-24(s0)
        pxTopOfStack = ( StackType_t * ) ( ( ( portPOINTER_SIZE_TYPE ) pxTopOfStack ) & ( ~( ( portPOINTER_SIZE_TYPE ) portBYTE_ALIGNMENT_MASK ) ) );
10001f32:	fe842783          	lw	a5,-24(s0)
10001f36:	9bc1                	andi	a5,a5,-16
10001f38:	fef42423          	sw	a5,-24(s0)
        pxNewTCB->pxEndOfStack = pxNewTCB->pxStack + ( uxStackDepth - ( configSTACK_DEPTH_TYPE ) 1 );
    }
    #endif /* portSTACK_GROWTH */

    /* Store the task name in the TCB. */
    if( pcName != NULL )
10001f3c:	fd842783          	lw	a5,-40(s0)
10001f40:	cbb1                	beqz	a5,10001f94 <.L12>
    {
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
10001f42:	fe042623          	sw	zero,-20(s0)
10001f46:	a825                	j	10001f7e <.L13>

10001f48 <.L16>:
        {
            pxNewTCB->pcTaskName[ x ] = pcName[ x ];
10001f48:	fd842703          	lw	a4,-40(s0)
10001f4c:	fec42783          	lw	a5,-20(s0)
10001f50:	97ba                	add	a5,a5,a4
10001f52:	0007c703          	lbu	a4,0(a5)
10001f56:	fc442683          	lw	a3,-60(s0)
10001f5a:	fec42783          	lw	a5,-20(s0)
10001f5e:	97b6                	add	a5,a5,a3
10001f60:	02e78a23          	sb	a4,52(a5)

            /* Don't copy all configMAX_TASK_NAME_LEN if the string is shorter than
             * configMAX_TASK_NAME_LEN characters just in case the memory after the
             * string is not accessible (extremely unlikely). */
            if( pcName[ x ] == ( char ) 0x00 )
10001f64:	fd842703          	lw	a4,-40(s0)
10001f68:	fec42783          	lw	a5,-20(s0)
10001f6c:	97ba                	add	a5,a5,a4
10001f6e:	0007c783          	lbu	a5,0(a5)
10001f72:	cf81                	beqz	a5,10001f8a <.L19>
        for( x = ( UBaseType_t ) 0; x < ( UBaseType_t ) configMAX_TASK_NAME_LEN; x++ )
10001f74:	fec42783          	lw	a5,-20(s0)
10001f78:	0785                	addi	a5,a5,1
10001f7a:	fef42623          	sw	a5,-20(s0)

10001f7e <.L13>:
10001f7e:	fec42703          	lw	a4,-20(s0)
10001f82:	47bd                	li	a5,15
10001f84:	fce7f2e3          	bgeu	a5,a4,10001f48 <.L16>
10001f88:	a011                	j	10001f8c <.L15>

10001f8a <.L19>:
            {
                break;
10001f8a:	0001                	nop

10001f8c <.L15>:
            }
        }

        /* Ensure the name string is terminated in the case that the string length
         * was greater or equal to configMAX_TASK_NAME_LEN. */
        pxNewTCB->pcTaskName[ configMAX_TASK_NAME_LEN - 1U ] = '\0';
10001f8c:	fc442783          	lw	a5,-60(s0)
10001f90:	040781a3          	sb	zero,67(a5)

10001f94 <.L12>:
    }

    /* This is used as an array index so must ensure it's not too large. */
    configASSERT( uxPriority < configMAX_PRIORITIES );

    if( uxPriority >= ( UBaseType_t ) configMAX_PRIORITIES )
10001f94:	fcc42703          	lw	a4,-52(s0)
10001f98:	4799                	li	a5,6
10001f9a:	00e7f563          	bgeu	a5,a4,10001fa4 <.L17>
    {
        uxPriority = ( UBaseType_t ) configMAX_PRIORITIES - ( UBaseType_t ) 1U;
10001f9e:	4799                	li	a5,6
10001fa0:	fcf42623          	sw	a5,-52(s0)

10001fa4 <.L17>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxNewTCB->uxPriority = uxPriority;
10001fa4:	fc442783          	lw	a5,-60(s0)
10001fa8:	fcc42703          	lw	a4,-52(s0)
10001fac:	d7d8                	sw	a4,44(a5)
    #if ( configUSE_MUTEXES == 1 )
    {
        pxNewTCB->uxBasePriority = uxPriority;
10001fae:	fc442783          	lw	a5,-60(s0)
10001fb2:	fcc42703          	lw	a4,-52(s0)
10001fb6:	c7f8                	sw	a4,76(a5)
    }
    #endif /* configUSE_MUTEXES */

    vListInitialiseItem( &( pxNewTCB->xStateListItem ) );
10001fb8:	fc442783          	lw	a5,-60(s0)
10001fbc:	0791                	addi	a5,a5,4
10001fbe:	853e                	mv	a0,a5
10001fc0:	412010ef          	jal	100033d2 <vListInitialiseItem>
    vListInitialiseItem( &( pxNewTCB->xEventListItem ) );
10001fc4:	fc442783          	lw	a5,-60(s0)
10001fc8:	07e1                	addi	a5,a5,24
10001fca:	853e                	mv	a0,a5
10001fcc:	406010ef          	jal	100033d2 <vListInitialiseItem>

    /* Set the pxNewTCB as a link back from the ListItem_t.  This is so we can get
     * back to  the containing TCB from a generic item in a list. */
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xStateListItem ), pxNewTCB );
10001fd0:	fc442783          	lw	a5,-60(s0)
10001fd4:	fc442703          	lw	a4,-60(s0)
10001fd8:	cb98                	sw	a4,16(a5)

    /* Event lists are always in priority order. */
    listSET_LIST_ITEM_VALUE( &( pxNewTCB->xEventListItem ), ( TickType_t ) configMAX_PRIORITIES - ( TickType_t ) uxPriority );
10001fda:	471d                	li	a4,7
10001fdc:	fcc42783          	lw	a5,-52(s0)
10001fe0:	8f1d                	sub	a4,a4,a5
10001fe2:	fc442783          	lw	a5,-60(s0)
10001fe6:	cf98                	sw	a4,24(a5)
    listSET_LIST_ITEM_OWNER( &( pxNewTCB->xEventListItem ), pxNewTCB );
10001fe8:	fc442783          	lw	a5,-60(s0)
10001fec:	fc442703          	lw	a4,-60(s0)
10001ff0:	d3d8                	sw	a4,36(a5)
            }
            #endif /* portSTACK_GROWTH */
        }
        #else /* portHAS_STACK_OVERFLOW_CHECKING */
        {
            pxNewTCB->pxTopOfStack = pxPortInitialiseStack( pxTopOfStack, pxTaskCode, pvParameters );
10001ff2:	fd042603          	lw	a2,-48(s0)
10001ff6:	fdc42583          	lw	a1,-36(s0)
10001ffa:	fe842503          	lw	a0,-24(s0)
10001ffe:	ca2ff0ef          	jal	100014a0 <pxPortInitialiseStack>
10002002:	872a                	mv	a4,a0
10002004:	fc442783          	lw	a5,-60(s0)
10002008:	c398                	sw	a4,0(a5)
            pxNewTCB->uxTaskAttributes |= taskATTRIBUTE_IS_IDLE;
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES > 1 ) */

    if( pxCreatedTask != NULL )
1000200a:	fc842783          	lw	a5,-56(s0)
1000200e:	c791                	beqz	a5,1000201a <.L20>
    {
        /* Pass the handle out in an anonymous way.  The handle can be used to
         * change the created task's priority, delete the created task, etc.*/
        *pxCreatedTask = ( TaskHandle_t ) pxNewTCB;
10002010:	fc842783          	lw	a5,-56(s0)
10002014:	fc442703          	lw	a4,-60(s0)
10002018:	c398                	sw	a4,0(a5)

1000201a <.L20>:
    }
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }
}
1000201a:	0001                	nop
1000201c:	50f2                	lw	ra,60(sp)
1000201e:	5462                	lw	s0,56(sp)
10002020:	6121                	addi	sp,sp,64
10002022:	8082                	ret

10002024 <prvAddNewTaskToReadyList>:
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )

    static void prvAddNewTaskToReadyList( TCB_t * pxNewTCB )
    {
10002024:	7179                	addi	sp,sp,-48
10002026:	d606                	sw	ra,44(sp)
10002028:	d422                	sw	s0,40(sp)
1000202a:	1800                	addi	s0,sp,48
1000202c:	fca42e23          	sw	a0,-36(s0)
        /* Ensure interrupts don't access the task lists while the lists are being
         * updated. */
        taskENTER_CRITICAL();
10002030:	30047073          	csrci	mstatus,8
10002034:	1000c7b7          	lui	a5,0x1000c
10002038:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000203c:	00178713          	addi	a4,a5,1
10002040:	1000c7b7          	lui	a5,0x1000c
10002044:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
        {
            uxCurrentNumberOfTasks = ( UBaseType_t ) ( uxCurrentNumberOfTasks + 1U );
10002048:	1001c7b7          	lui	a5,0x1001c
1000204c:	a087a783          	lw	a5,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
10002050:	00178713          	addi	a4,a5,1
10002054:	1001c7b7          	lui	a5,0x1001c
10002058:	a0e7a423          	sw	a4,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>

            if( pxCurrentTCB == NULL )
1000205c:	1001c7b7          	lui	a5,0x1001c
10002060:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002064:	e38d                	bnez	a5,10002086 <.L22>
            {
                /* There are no other tasks, or all the other tasks are in
                 * the suspended state - make this the current task. */
                pxCurrentTCB = pxNewTCB;
10002066:	1001c7b7          	lui	a5,0x1001c
1000206a:	fdc42703          	lw	a4,-36(s0)
1000206e:	90e7a423          	sw	a4,-1784(a5) # 1001b908 <pxCurrentTCB>

                if( uxCurrentNumberOfTasks == ( UBaseType_t ) 1 )
10002072:	1001c7b7          	lui	a5,0x1001c
10002076:	a087a703          	lw	a4,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
1000207a:	4785                	li	a5,1
1000207c:	02f71a63          	bne	a4,a5,100020b0 <.L23>
                {
                    /* This is the first task to be created so do the preliminary
                     * initialisation required.  We will not recover if this call
                     * fails, but we will report the failure. */
                    prvInitialiseTaskLists();
10002080:	7c5000ef          	jal	10003044 <prvInitialiseTaskLists>
10002084:	a035                	j	100020b0 <.L23>

10002086 <.L22>:
            else
            {
                /* If the scheduler is not already running, make this task the
                 * current task if it is the highest priority task to be created
                 * so far. */
                if( xSchedulerRunning == pdFALSE )
10002086:	1001c7b7          	lui	a5,0x1001c
1000208a:	a147a783          	lw	a5,-1516(a5) # 1001ba14 <xSchedulerRunning>
1000208e:	e38d                	bnez	a5,100020b0 <.L23>
                {
                    if( pxCurrentTCB->uxPriority <= pxNewTCB->uxPriority )
10002090:	1001c7b7          	lui	a5,0x1001c
10002094:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002098:	57d8                	lw	a4,44(a5)
1000209a:	fdc42783          	lw	a5,-36(s0)
1000209e:	57dc                	lw	a5,44(a5)
100020a0:	00e7e863          	bltu	a5,a4,100020b0 <.L23>
                    {
                        pxCurrentTCB = pxNewTCB;
100020a4:	1001c7b7          	lui	a5,0x1001c
100020a8:	fdc42703          	lw	a4,-36(s0)
100020ac:	90e7a423          	sw	a4,-1784(a5) # 1001b908 <pxCurrentTCB>

100020b0 <.L23>:
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }

            uxTaskNumber++;
100020b0:	1001c7b7          	lui	a5,0x1001c
100020b4:	a247a783          	lw	a5,-1500(a5) # 1001ba24 <uxTaskNumber>
100020b8:	00178713          	addi	a4,a5,1
100020bc:	1001c7b7          	lui	a5,0x1001c
100020c0:	a2e7a223          	sw	a4,-1500(a5) # 1001ba24 <uxTaskNumber>

            #if ( configUSE_TRACE_FACILITY == 1 )
            {
                /* Add a counter into the TCB for tracing only. */
                pxNewTCB->uxTCBNumber = uxTaskNumber;
100020c4:	1001c7b7          	lui	a5,0x1001c
100020c8:	a247a703          	lw	a4,-1500(a5) # 1001ba24 <uxTaskNumber>
100020cc:	fdc42783          	lw	a5,-36(s0)
100020d0:	c3f8                	sw	a4,68(a5)
            }
            #endif /* configUSE_TRACE_FACILITY */
            traceTASK_CREATE( pxNewTCB );

            prvAddTaskToReadyList( pxNewTCB );
100020d2:	fdc42783          	lw	a5,-36(s0)
100020d6:	57dc                	lw	a5,44(a5)
100020d8:	4705                	li	a4,1
100020da:	00f71733          	sll	a4,a4,a5
100020de:	1001c7b7          	lui	a5,0x1001c
100020e2:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
100020e6:	8f5d                	or	a4,a4,a5
100020e8:	1001c7b7          	lui	a5,0x1001c
100020ec:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

100020f0 <.LBB3>:
100020f0:	fdc42783          	lw	a5,-36(s0)
100020f4:	57d8                	lw	a4,44(a5)
100020f6:	1001c7b7          	lui	a5,0x1001c
100020fa:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
100020fe:	87ba                	mv	a5,a4
10002100:	078a                	slli	a5,a5,0x2
10002102:	97ba                	add	a5,a5,a4
10002104:	078a                	slli	a5,a5,0x2
10002106:	97b6                	add	a5,a5,a3
10002108:	43dc                	lw	a5,4(a5)
1000210a:	fef42623          	sw	a5,-20(s0)
1000210e:	fdc42783          	lw	a5,-36(s0)
10002112:	fec42703          	lw	a4,-20(s0)
10002116:	c798                	sw	a4,8(a5)
10002118:	fec42783          	lw	a5,-20(s0)
1000211c:	4798                	lw	a4,8(a5)
1000211e:	fdc42783          	lw	a5,-36(s0)
10002122:	c7d8                	sw	a4,12(a5)
10002124:	fec42783          	lw	a5,-20(s0)
10002128:	479c                	lw	a5,8(a5)
1000212a:	fdc42703          	lw	a4,-36(s0)
1000212e:	0711                	addi	a4,a4,4
10002130:	c3d8                	sw	a4,4(a5)
10002132:	fdc42783          	lw	a5,-36(s0)
10002136:	00478713          	addi	a4,a5,4
1000213a:	fec42783          	lw	a5,-20(s0)
1000213e:	c798                	sw	a4,8(a5)
10002140:	fdc42783          	lw	a5,-36(s0)
10002144:	57d8                	lw	a4,44(a5)
10002146:	87ba                	mv	a5,a4
10002148:	078a                	slli	a5,a5,0x2
1000214a:	97ba                	add	a5,a5,a4
1000214c:	078a                	slli	a5,a5,0x2
1000214e:	1001c737          	lui	a4,0x1001c
10002152:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
10002156:	973e                	add	a4,a4,a5
10002158:	fdc42783          	lw	a5,-36(s0)
1000215c:	cbd8                	sw	a4,20(a5)
1000215e:	fdc42783          	lw	a5,-36(s0)
10002162:	57d8                	lw	a4,44(a5)
10002164:	1001c7b7          	lui	a5,0x1001c
10002168:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
1000216c:	87ba                	mv	a5,a4
1000216e:	078a                	slli	a5,a5,0x2
10002170:	97ba                	add	a5,a5,a4
10002172:	078a                	slli	a5,a5,0x2
10002174:	97b6                	add	a5,a5,a3
10002176:	439c                	lw	a5,0(a5)
10002178:	fdc42703          	lw	a4,-36(s0)
1000217c:	5758                	lw	a4,44(a4)
1000217e:	00178693          	addi	a3,a5,1
10002182:	1001c7b7          	lui	a5,0x1001c
10002186:	90c78613          	addi	a2,a5,-1780 # 1001b90c <pxReadyTasksLists>
1000218a:	87ba                	mv	a5,a4
1000218c:	078a                	slli	a5,a5,0x2
1000218e:	97ba                	add	a5,a5,a4
10002190:	078a                	slli	a5,a5,0x2
10002192:	97b2                	add	a5,a5,a2
10002194:	c394                	sw	a3,0(a5)

10002196 <.LBE3>:

            portSETUP_TCB( pxNewTCB );
        }
        taskEXIT_CRITICAL();
10002196:	1000c7b7          	lui	a5,0x1000c
1000219a:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000219e:	fff78713          	addi	a4,a5,-1
100021a2:	1000c7b7          	lui	a5,0x1000c
100021a6:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
100021aa:	1000c7b7          	lui	a5,0x1000c
100021ae:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100021b2:	e399                	bnez	a5,100021b8 <.L24>
100021b4:	30046073          	csrsi	mstatus,8

100021b8 <.L24>:

        if( xSchedulerRunning != pdFALSE )
100021b8:	1001c7b7          	lui	a5,0x1001c
100021bc:	a147a783          	lw	a5,-1516(a5) # 1001ba14 <xSchedulerRunning>
100021c0:	cf89                	beqz	a5,100021da <.L26>
        {
            /* If the created task is of a higher priority than the current task
             * then it should run now. */
            taskYIELD_ANY_CORE_IF_USING_PREEMPTION( pxNewTCB );
100021c2:	1001c7b7          	lui	a5,0x1001c
100021c6:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100021ca:	57d8                	lw	a4,44(a5)
100021cc:	fdc42783          	lw	a5,-36(s0)
100021d0:	57dc                	lw	a5,44(a5)
100021d2:	00f77463          	bgeu	a4,a5,100021da <.L26>
100021d6:	00000073          	ecall

100021da <.L26>:
        }
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }
    }
100021da:	0001                	nop
100021dc:	50b2                	lw	ra,44(sp)
100021de:	5422                	lw	s0,40(sp)
100021e0:	6145                	addi	sp,sp,48
100021e2:	8082                	ret

100021e4 <vTaskDelete>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    void vTaskDelete( TaskHandle_t xTaskToDelete )
    {
100021e4:	7179                	addi	sp,sp,-48
100021e6:	d606                	sw	ra,44(sp)
100021e8:	d422                	sw	s0,40(sp)
100021ea:	1800                	addi	s0,sp,48
100021ec:	fca42e23          	sw	a0,-36(s0)
        TCB_t * pxTCB;
        BaseType_t xDeleteTCBInIdleTask = pdFALSE;
100021f0:	fe042623          	sw	zero,-20(s0)
        BaseType_t xTaskIsRunningOrYielding;

        traceENTER_vTaskDelete( xTaskToDelete );

        taskENTER_CRITICAL();
100021f4:	30047073          	csrci	mstatus,8
100021f8:	1000c7b7          	lui	a5,0x1000c
100021fc:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002200:	00178713          	addi	a4,a5,1
10002204:	1000c7b7          	lui	a5,0x1000c
10002208:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
        {
            /* If null is passed in here then it is the calling task that is
             * being deleted. */
            pxTCB = prvGetTCBFromHandle( xTaskToDelete );
1000220c:	fdc42783          	lw	a5,-36(s0)
10002210:	e791                	bnez	a5,1000221c <.L28>
10002212:	1001c7b7          	lui	a5,0x1001c
10002216:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
1000221a:	a019                	j	10002220 <.L29>

1000221c <.L28>:
1000221c:	fdc42783          	lw	a5,-36(s0)

10002220 <.L29>:
10002220:	fef42423          	sw	a5,-24(s0)
            configASSERT( pxTCB != NULL );

            /* Remove task from the ready/delayed list. */
            if( uxListRemove( &( pxTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10002224:	fe842783          	lw	a5,-24(s0)
10002228:	0791                	addi	a5,a5,4
1000222a:	853e                	mv	a0,a5
1000222c:	2d4010ef          	jal	10003500 <uxListRemove>
10002230:	87aa                	mv	a5,a0
10002232:	e3a1                	bnez	a5,10002272 <.L30>
            {
                taskRESET_READY_PRIORITY( pxTCB->uxPriority );
10002234:	fe842783          	lw	a5,-24(s0)
10002238:	57d8                	lw	a4,44(a5)
1000223a:	1001c7b7          	lui	a5,0x1001c
1000223e:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002242:	87ba                	mv	a5,a4
10002244:	078a                	slli	a5,a5,0x2
10002246:	97ba                	add	a5,a5,a4
10002248:	078a                	slli	a5,a5,0x2
1000224a:	97b6                	add	a5,a5,a3
1000224c:	439c                	lw	a5,0(a5)
1000224e:	e395                	bnez	a5,10002272 <.L30>
10002250:	fe842783          	lw	a5,-24(s0)
10002254:	57dc                	lw	a5,44(a5)
10002256:	4705                	li	a4,1
10002258:	00f717b3          	sll	a5,a4,a5
1000225c:	fff7c713          	not	a4,a5
10002260:	1001c7b7          	lui	a5,0x1001c
10002264:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
10002268:	8f7d                	and	a4,a4,a5
1000226a:	1001c7b7          	lui	a5,0x1001c
1000226e:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

10002272 <.L30>:
            {
                mtCOVERAGE_TEST_MARKER();
            }

            /* Is the task waiting on an event also? */
            if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
10002272:	fe842783          	lw	a5,-24(s0)
10002276:	579c                	lw	a5,40(a5)
10002278:	c799                	beqz	a5,10002286 <.L31>
            {
                ( void ) uxListRemove( &( pxTCB->xEventListItem ) );
1000227a:	fe842783          	lw	a5,-24(s0)
1000227e:	07e1                	addi	a5,a5,24
10002280:	853e                	mv	a0,a5
10002282:	27e010ef          	jal	10003500 <uxListRemove>

10002286 <.L31>:

            /* Increment the uxTaskNumber also so kernel aware debuggers can
             * detect that the task lists need re-generating.  This is done before
             * portPRE_TASK_DELETE_HOOK() as in the Windows port that macro will
             * not return. */
            uxTaskNumber++;
10002286:	1001c7b7          	lui	a5,0x1001c
1000228a:	a247a783          	lw	a5,-1500(a5) # 1001ba24 <uxTaskNumber>
1000228e:	00178713          	addi	a4,a5,1
10002292:	1001c7b7          	lui	a5,0x1001c
10002296:	a2e7a223          	sw	a4,-1500(a5) # 1001ba24 <uxTaskNumber>

            /* Use temp variable as distinct sequence points for reading volatile
             * variables prior to a logical operator to ensure compliance with
             * MISRA C 2012 Rule 13.5. */
            xTaskIsRunningOrYielding = taskTASK_IS_RUNNING_OR_SCHEDULED_TO_YIELD( pxTCB );
1000229a:	1001c7b7          	lui	a5,0x1001c
1000229e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100022a2:	fe842703          	lw	a4,-24(s0)
100022a6:	00f71463          	bne	a4,a5,100022ae <.L32>
100022aa:	4785                	li	a5,1
100022ac:	a011                	j	100022b0 <.L33>

100022ae <.L32>:
100022ae:	4781                	li	a5,0

100022b0 <.L33>:
100022b0:	fef42223          	sw	a5,-28(s0)

            /* If the task is running (or yielding), we must add it to the
             * termination list so that an idle task can delete it when it is
             * no longer running. */
            if( ( xSchedulerRunning != pdFALSE ) && ( xTaskIsRunningOrYielding != pdFALSE ) )
100022b4:	1001c7b7          	lui	a5,0x1001c
100022b8:	a147a783          	lw	a5,-1516(a5) # 1001ba14 <xSchedulerRunning>
100022bc:	cf85                	beqz	a5,100022f4 <.L34>
100022be:	fe442783          	lw	a5,-28(s0)
100022c2:	cb8d                	beqz	a5,100022f4 <.L34>
                 * deleted. This cannot complete when the task is still running
                 * on a core, as a context switch to another task is required.
                 * Place the task in the termination list. The idle task will check
                 * the termination list and free up any memory allocated by the
                 * scheduler for the TCB and stack of the deleted task. */
                vListInsertEnd( &xTasksWaitingTermination, &( pxTCB->xStateListItem ) );
100022c4:	fe842783          	lw	a5,-24(s0)
100022c8:	0791                	addi	a5,a5,4
100022ca:	85be                	mv	a1,a5
100022cc:	1001c7b7          	lui	a5,0x1001c
100022d0:	9dc78513          	addi	a0,a5,-1572 # 1001b9dc <xTasksWaitingTermination>
100022d4:	11c010ef          	jal	100033f0 <vListInsertEnd>

                /* Increment the ucTasksDeleted variable so the idle task knows
                 * there is a task that has been deleted and that it should therefore
                 * check the xTasksWaitingTermination list. */
                ++uxDeletedTasksWaitingCleanUp;
100022d8:	1001c7b7          	lui	a5,0x1001c
100022dc:	9f07a783          	lw	a5,-1552(a5) # 1001b9f0 <uxDeletedTasksWaitingCleanUp>
100022e0:	00178713          	addi	a4,a5,1
100022e4:	1001c7b7          	lui	a5,0x1001c
100022e8:	9ee7a823          	sw	a4,-1552(a5) # 1001b9f0 <uxDeletedTasksWaitingCleanUp>
                /* Call the delete hook before portPRE_TASK_DELETE_HOOK() as
                 * portPRE_TASK_DELETE_HOOK() does not return in the Win32 port. */
                traceTASK_DELETE( pxTCB );

                /* Delete the task TCB in idle task. */
                xDeleteTCBInIdleTask = pdTRUE;
100022ec:	4785                	li	a5,1
100022ee:	fef42623          	sw	a5,-20(s0)
100022f2:	a829                	j	1000230c <.L35>

100022f4 <.L34>:
                }
                #endif /* #if ( configNUMBER_OF_CORES > 1 ) */
            }
            else
            {
                --uxCurrentNumberOfTasks;
100022f4:	1001c7b7          	lui	a5,0x1001c
100022f8:	a087a783          	lw	a5,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
100022fc:	fff78713          	addi	a4,a5,-1
10002300:	1001c7b7          	lui	a5,0x1001c
10002304:	a0e7a423          	sw	a4,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
                traceTASK_DELETE( pxTCB );

                /* Reset the next expected unblock time in case it referred to
                 * the task that has just been deleted. */
                prvResetNextTaskUnblockTime();
10002308:	6a1000ef          	jal	100031a8 <prvResetNextTaskUnblockTime>

1000230c <.L35>:
            }
        }
        taskEXIT_CRITICAL();
1000230c:	1000c7b7          	lui	a5,0x1000c
10002310:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002314:	fff78713          	addi	a4,a5,-1
10002318:	1000c7b7          	lui	a5,0x1000c
1000231c:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10002320:	1000c7b7          	lui	a5,0x1000c
10002324:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002328:	e399                	bnez	a5,1000232e <.L36>
1000232a:	30046073          	csrsi	mstatus,8

1000232e <.L36>:

        /* If the task is not deleting itself, call prvDeleteTCB from outside of
         * critical section. If a task deletes itself, prvDeleteTCB is called
         * from prvCheckTasksWaitingTermination which is called from Idle task. */
        if( xDeleteTCBInIdleTask != pdTRUE )
1000232e:	fec42703          	lw	a4,-20(s0)
10002332:	4785                	li	a5,1
10002334:	00f70663          	beq	a4,a5,10002340 <.L37>
        {
            prvDeleteTCB( pxTCB );
10002338:	fe842503          	lw	a0,-24(s0)
1000233c:	643000ef          	jal	1000317e <prvDeleteTCB>

10002340 <.L37>:

        /* Force a reschedule if it is the currently running task that has just
         * been deleted. */
        #if ( configNUMBER_OF_CORES == 1 )
        {
            if( xSchedulerRunning != pdFALSE )
10002340:	1001c7b7          	lui	a5,0x1001c
10002344:	a147a783          	lw	a5,-1516(a5) # 1001ba14 <xSchedulerRunning>
10002348:	cb99                	beqz	a5,1000235e <.L39>
            {
                if( pxTCB == pxCurrentTCB )
1000234a:	1001c7b7          	lui	a5,0x1001c
1000234e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002352:	fe842703          	lw	a4,-24(s0)
10002356:	00f71463          	bne	a4,a5,1000235e <.L39>
                {
                    configASSERT( uxSchedulerSuspended == 0 );
                    taskYIELD_WITHIN_API();
1000235a:	00000073          	ecall

1000235e <.L39>:
            }
        }
        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

        traceRETURN_vTaskDelete();
    }
1000235e:	0001                	nop
10002360:	50b2                	lw	ra,44(sp)
10002362:	5422                	lw	s0,40(sp)
10002364:	6145                	addi	sp,sp,48
10002366:	8082                	ret

10002368 <prvCreateIdleTasks>:

#endif /* ( ( INCLUDE_xTaskResumeFromISR == 1 ) && ( INCLUDE_vTaskSuspend == 1 ) ) */
/*-----------------------------------------------------------*/

static BaseType_t prvCreateIdleTasks( void )
{
10002368:	7179                	addi	sp,sp,-48
1000236a:	d606                	sw	ra,44(sp)
1000236c:	d422                	sw	s0,40(sp)
1000236e:	1800                	addi	s0,sp,48
    BaseType_t xReturn = pdPASS;
10002370:	4785                	li	a5,1
10002372:	fef42623          	sw	a5,-20(s0)
    BaseType_t xCoreID;
    char cIdleName[ configMAX_TASK_NAME_LEN ] = { 0 };
10002376:	fc042823          	sw	zero,-48(s0)
1000237a:	fc042a23          	sw	zero,-44(s0)
1000237e:	fc042c23          	sw	zero,-40(s0)
10002382:	fc042e23          	sw	zero,-36(s0)
    TaskFunction_t pxIdleTaskFunction = NULL;
10002386:	fe042023          	sw	zero,-32(s0)
    UBaseType_t xIdleTaskNameIndex;

    /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
    /* coverity[misra_c_2012_rule_14_3_violation] */
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
1000238a:	fe042223          	sw	zero,-28(s0)
1000238e:	a825                	j	100023c6 <.L130>

10002390 <.L133>:
    {
        /* MISRA Ref 18.1.1 [Configuration dependent bounds checking] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-181. */
        /* coverity[misra_c_2012_rule_18_1_violation] */
        cIdleName[ xIdleTaskNameIndex ] = configIDLE_TASK_NAME[ xIdleTaskNameIndex ];
10002390:	100097b7          	lui	a5,0x10009
10002394:	60878713          	addi	a4,a5,1544 # 10009608 <.LC0>
10002398:	fe442783          	lw	a5,-28(s0)
1000239c:	97ba                	add	a5,a5,a4
1000239e:	0007c703          	lbu	a4,0(a5)
100023a2:	fe442783          	lw	a5,-28(s0)
100023a6:	17c1                	addi	a5,a5,-16
100023a8:	97a2                	add	a5,a5,s0
100023aa:	fee78023          	sb	a4,-32(a5)

        if( cIdleName[ xIdleTaskNameIndex ] == ( char ) 0x00 )
100023ae:	fe442783          	lw	a5,-28(s0)
100023b2:	17c1                	addi	a5,a5,-16
100023b4:	97a2                	add	a5,a5,s0
100023b6:	fe07c783          	lbu	a5,-32(a5)
100023ba:	cf81                	beqz	a5,100023d2 <.L139>
    for( xIdleTaskNameIndex = 0U; xIdleTaskNameIndex < ( configMAX_TASK_NAME_LEN - taskRESERVED_TASK_NAME_LENGTH ); xIdleTaskNameIndex++ )
100023bc:	fe442783          	lw	a5,-28(s0)
100023c0:	0785                	addi	a5,a5,1
100023c2:	fef42223          	sw	a5,-28(s0)

100023c6 <.L130>:
100023c6:	fe442703          	lw	a4,-28(s0)
100023ca:	47b9                	li	a5,14
100023cc:	fce7f2e3          	bgeu	a5,a4,10002390 <.L133>
100023d0:	a011                	j	100023d4 <.L132>

100023d2 <.L139>:
        {
            break;
100023d2:	0001                	nop

100023d4 <.L132>:
            mtCOVERAGE_TEST_MARKER();
        }
    }

    /* Ensure null termination. */
    cIdleName[ xIdleTaskNameIndex ] = '\0';
100023d4:	fe442783          	lw	a5,-28(s0)
100023d8:	17c1                	addi	a5,a5,-16
100023da:	97a2                	add	a5,a5,s0
100023dc:	fe078023          	sb	zero,-32(a5)

    /* Add each idle task at the lowest priority. */
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
100023e0:	fe042423          	sw	zero,-24(s0)
100023e4:	a0a1                	j	1000242c <.L134>

100023e6 <.L137>:
    {
        #if ( configNUMBER_OF_CORES == 1 )
        {
            pxIdleTaskFunction = &prvIdleTask;
100023e6:	100037b7          	lui	a5,0x10003
100023ea:	03478793          	addi	a5,a5,52 # 10003034 <prvIdleTask>
100023ee:	fef42023          	sw	a5,-32(s0)
            }
        }
        #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
        {
            /* The Idle task is being created using dynamically allocated RAM. */
            xReturn = xTaskCreate( pxIdleTaskFunction,
100023f2:	fe842783          	lw	a5,-24(s0)
100023f6:	00279713          	slli	a4,a5,0x2
100023fa:	1001c7b7          	lui	a5,0x1001c
100023fe:	a2c78793          	addi	a5,a5,-1492 # 1001ba2c <xIdleTaskHandles>
10002402:	97ba                	add	a5,a5,a4
10002404:	fd040593          	addi	a1,s0,-48
10002408:	4701                	li	a4,0
1000240a:	4681                	li	a3,0
1000240c:	6605                	lui	a2,0x1
1000240e:	fe042503          	lw	a0,-32(s0)
10002412:	3485                	jal	10001e72 <xTaskCreate>
10002414:	fea42623          	sw	a0,-20(s0)
                                   &xIdleTaskHandles[ xCoreID ] );
        }
        #endif /* configSUPPORT_STATIC_ALLOCATION */

        /* Break the loop if any of the idle task is failed to be created. */
        if( xReturn != pdPASS )
10002418:	fec42703          	lw	a4,-20(s0)
1000241c:	4785                	li	a5,1
1000241e:	00f71c63          	bne	a4,a5,10002436 <.L140>
    for( xCoreID = ( BaseType_t ) 0; xCoreID < ( BaseType_t ) configNUMBER_OF_CORES; xCoreID++ )
10002422:	fe842783          	lw	a5,-24(s0)
10002426:	0785                	addi	a5,a5,1
10002428:	fef42423          	sw	a5,-24(s0)

1000242c <.L134>:
1000242c:	fe842783          	lw	a5,-24(s0)
10002430:	faf05be3          	blez	a5,100023e6 <.L137>
10002434:	a011                	j	10002438 <.L136>

10002436 <.L140>:
        {
            break;
10002436:	0001                	nop

10002438 <.L136>:
            }
            #endif
        }
    }

    return xReturn;
10002438:	fec42783          	lw	a5,-20(s0)
}
1000243c:	853e                	mv	a0,a5
1000243e:	50b2                	lw	ra,44(sp)
10002440:	5422                	lw	s0,40(sp)
10002442:	6145                	addi	sp,sp,48
10002444:	8082                	ret

10002446 <vTaskStartScheduler>:

/*-----------------------------------------------------------*/

void vTaskStartScheduler( void )
{
10002446:	1101                	addi	sp,sp,-32
10002448:	ce06                	sw	ra,28(sp)
1000244a:	cc22                	sw	s0,24(sp)
1000244c:	1000                	addi	s0,sp,32
         * the number of bits as confNUMBER_OF_CORES. */
        configASSERT( ( sizeof( UBaseType_t ) * taskBITS_PER_BYTE ) >= configNUMBER_OF_CORES );
    }
    #endif /* #if ( configUSE_CORE_AFFINITY == 1 ) && ( configNUMBER_OF_CORES > 1 ) */

    xReturn = prvCreateIdleTasks();
1000244e:	3f29                	jal	10002368 <prvCreateIdleTasks>
10002450:	fea42623          	sw	a0,-20(s0)

    #if ( configUSE_TIMERS == 1 )
    {
        if( xReturn == pdPASS )
10002454:	fec42703          	lw	a4,-20(s0)
10002458:	4785                	li	a5,1
1000245a:	00f71663          	bne	a4,a5,10002466 <.L142>
        {
            xReturn = xTimerCreateTimerTask();
1000245e:	116010ef          	jal	10003574 <xTimerCreateTimerTask>
10002462:	fea42623          	sw	a0,-20(s0)

10002466 <.L142>:
            mtCOVERAGE_TEST_MARKER();
        }
    }
    #endif /* configUSE_TIMERS */

    if( xReturn == pdPASS )
10002466:	fec42703          	lw	a4,-20(s0)
1000246a:	4785                	li	a5,1
1000246c:	02f71463          	bne	a4,a5,10002494 <.L143>
        /* Interrupts are turned off here, to ensure a tick does not occur
         * before or during the call to xPortStartScheduler().  The stacks of
         * the created tasks contain a status word with interrupts switched on
         * so interrupts will automatically get re-enabled when the first task
         * starts to run. */
        portDISABLE_INTERRUPTS();
10002470:	30047073          	csrci	mstatus,8
             * block specific to the task that will run first. */
            configSET_TLS_BLOCK( pxCurrentTCB->xTLSBlock );
        }
        #endif

        xNextTaskUnblockTime = portMAX_DELAY;
10002474:	1001c7b7          	lui	a5,0x1001c
10002478:	577d                	li	a4,-1
1000247a:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
        xSchedulerRunning = pdTRUE;
1000247e:	1001c7b7          	lui	a5,0x1001c
10002482:	4705                	li	a4,1
10002484:	a0e7aa23          	sw	a4,-1516(a5) # 1001ba14 <xSchedulerRunning>
        xTickCount = ( TickType_t ) configINITIAL_TICK_COUNT;
10002488:	1001c7b7          	lui	a5,0x1001c
1000248c:	a007a623          	sw	zero,-1524(a5) # 1001ba0c <xTickCount>
        /* Setting up the timer tick is hardware specific and thus in the
         * portable interface. */

        /* The return value for xPortStartScheduler is not required
         * hence using a void datatype. */
        ( void ) xPortStartScheduler();
10002490:	008020ef          	jal	10004498 <xPortStartScheduler>

10002494 <.L143>:
     * meaning xIdleTaskHandles are not used anywhere else. */
    ( void ) xIdleTaskHandles;

    /* OpenOCD makes use of uxTopUsedPriority for thread debugging. Prevent uxTopUsedPriority
     * from getting optimized out as it is no longer used by the kernel. */
    ( void ) uxTopUsedPriority;
10002494:	100097b7          	lui	a5,0x10009
10002498:	b5c7a783          	lw	a5,-1188(a5) # 10008b5c <__etext>

    traceRETURN_vTaskStartScheduler();
}
1000249c:	0001                	nop
1000249e:	40f2                	lw	ra,28(sp)
100024a0:	4462                	lw	s0,24(sp)
100024a2:	6105                	addi	sp,sp,32
100024a4:	8082                	ret

100024a6 <vTaskSuspendAll>:
    traceRETURN_vTaskEndScheduler();
}
/*----------------------------------------------------------*/

void vTaskSuspendAll( void )
{
100024a6:	1141                	addi	sp,sp,-16
100024a8:	c606                	sw	ra,12(sp)
100024aa:	c422                	sw	s0,8(sp)
100024ac:	0800                	addi	s0,sp,16
         * do not otherwise exhibit real time behaviour. */
        portSOFTWARE_BARRIER();

        /* The scheduler is suspended if uxSchedulerSuspended is non-zero.  An increment
         * is used to allow calls to vTaskSuspendAll() to nest. */
        uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended + 1U );
100024ae:	1001c7b7          	lui	a5,0x1001c
100024b2:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
100024b6:	00178713          	addi	a4,a5,1
100024ba:	1001c7b7          	lui	a5,0x1001c
100024be:	a2e7a823          	sw	a4,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
        }
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_vTaskSuspendAll();
}
100024c2:	0001                	nop
100024c4:	40b2                	lw	ra,12(sp)
100024c6:	4422                	lw	s0,8(sp)
100024c8:	0141                	addi	sp,sp,16
100024ca:	8082                	ret

100024cc <xTaskResumeAll>:

#endif /* configUSE_TICKLESS_IDLE */
/*----------------------------------------------------------*/

BaseType_t xTaskResumeAll( void )
{
100024cc:	7179                	addi	sp,sp,-48
100024ce:	d606                	sw	ra,44(sp)
100024d0:	d422                	sw	s0,40(sp)
100024d2:	1800                	addi	s0,sp,48
    TCB_t * pxTCB = NULL;
100024d4:	fe042623          	sw	zero,-20(s0)
    BaseType_t xAlreadyYielded = pdFALSE;
100024d8:	fe042423          	sw	zero,-24(s0)
        /* It is possible that an ISR caused a task to be removed from an event
         * list while the scheduler was suspended.  If this was the case then the
         * removed task will have been added to the xPendingReadyList.  Once the
         * scheduler has been resumed it is safe to move all the pending ready
         * tasks from this list into their appropriate ready list. */
        taskENTER_CRITICAL();
100024dc:	30047073          	csrci	mstatus,8
100024e0:	1000c7b7          	lui	a5,0x1000c
100024e4:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100024e8:	00178713          	addi	a4,a5,1
100024ec:	1000c7b7          	lui	a5,0x1000c
100024f0:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>

100024f4 <.LBB15>:
        {
            const BaseType_t xCoreID = ( BaseType_t ) portGET_CORE_ID();
100024f4:	fe042023          	sw	zero,-32(s0)

            /* If uxSchedulerSuspended is zero then this function does not match a
             * previous call to vTaskSuspendAll(). */
            configASSERT( uxSchedulerSuspended != 0U );

            uxSchedulerSuspended = ( UBaseType_t ) ( uxSchedulerSuspended - 1U );
100024f8:	1001c7b7          	lui	a5,0x1001c
100024fc:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
10002500:	fff78713          	addi	a4,a5,-1
10002504:	1001c7b7          	lui	a5,0x1001c
10002508:	a2e7a823          	sw	a4,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
            portRELEASE_TASK_LOCK( xCoreID );

            if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
1000250c:	1001c7b7          	lui	a5,0x1001c
10002510:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
10002514:	24079263          	bnez	a5,10002758 <.L149>
            {
                if( uxCurrentNumberOfTasks > ( UBaseType_t ) 0U )
10002518:	1001c7b7          	lui	a5,0x1001c
1000251c:	a087a783          	lw	a5,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
10002520:	22078c63          	beqz	a5,10002758 <.L149>
                {
                    /* Move any readied tasks from the pending list into the
                     * appropriate ready list. */
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
10002524:	aa4d                	j	100026d6 <.L150>

10002526 <.L154>:
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xPendingReadyList ) );
10002526:	1001c7b7          	lui	a5,0x1001c
1000252a:	9c878793          	addi	a5,a5,-1592 # 1001b9c8 <xPendingReadyList>
1000252e:	47dc                	lw	a5,12(a5)
10002530:	47dc                	lw	a5,12(a5)
10002532:	fef42623          	sw	a5,-20(s0)

10002536 <.LBB16>:
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
10002536:	fec42783          	lw	a5,-20(s0)
1000253a:	579c                	lw	a5,40(a5)
1000253c:	fcf42e23          	sw	a5,-36(s0)
10002540:	fec42783          	lw	a5,-20(s0)
10002544:	4fdc                	lw	a5,28(a5)
10002546:	fec42703          	lw	a4,-20(s0)
1000254a:	5318                	lw	a4,32(a4)
1000254c:	c798                	sw	a4,8(a5)
1000254e:	fec42783          	lw	a5,-20(s0)
10002552:	539c                	lw	a5,32(a5)
10002554:	fec42703          	lw	a4,-20(s0)
10002558:	4f58                	lw	a4,28(a4)
1000255a:	c3d8                	sw	a4,4(a5)
1000255c:	fdc42783          	lw	a5,-36(s0)
10002560:	43d8                	lw	a4,4(a5)
10002562:	fec42783          	lw	a5,-20(s0)
10002566:	07e1                	addi	a5,a5,24
10002568:	00f71863          	bne	a4,a5,10002578 <.L151>
1000256c:	fec42783          	lw	a5,-20(s0)
10002570:	5398                	lw	a4,32(a5)
10002572:	fdc42783          	lw	a5,-36(s0)
10002576:	c3d8                	sw	a4,4(a5)

10002578 <.L151>:
10002578:	fec42783          	lw	a5,-20(s0)
1000257c:	0207a423          	sw	zero,40(a5)
10002580:	fdc42783          	lw	a5,-36(s0)
10002584:	439c                	lw	a5,0(a5)
10002586:	fff78713          	addi	a4,a5,-1
1000258a:	fdc42783          	lw	a5,-36(s0)
1000258e:	c398                	sw	a4,0(a5)

10002590 <.LBB17>:
                        portMEMORY_BARRIER();
                        listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
10002590:	fec42783          	lw	a5,-20(s0)
10002594:	4bdc                	lw	a5,20(a5)
10002596:	fcf42c23          	sw	a5,-40(s0)
1000259a:	fec42783          	lw	a5,-20(s0)
1000259e:	479c                	lw	a5,8(a5)
100025a0:	fec42703          	lw	a4,-20(s0)
100025a4:	4758                	lw	a4,12(a4)
100025a6:	c798                	sw	a4,8(a5)
100025a8:	fec42783          	lw	a5,-20(s0)
100025ac:	47dc                	lw	a5,12(a5)
100025ae:	fec42703          	lw	a4,-20(s0)
100025b2:	4718                	lw	a4,8(a4)
100025b4:	c3d8                	sw	a4,4(a5)
100025b6:	fd842783          	lw	a5,-40(s0)
100025ba:	43d8                	lw	a4,4(a5)
100025bc:	fec42783          	lw	a5,-20(s0)
100025c0:	0791                	addi	a5,a5,4
100025c2:	00f71863          	bne	a4,a5,100025d2 <.L152>
100025c6:	fec42783          	lw	a5,-20(s0)
100025ca:	47d8                	lw	a4,12(a5)
100025cc:	fd842783          	lw	a5,-40(s0)
100025d0:	c3d8                	sw	a4,4(a5)

100025d2 <.L152>:
100025d2:	fec42783          	lw	a5,-20(s0)
100025d6:	0007aa23          	sw	zero,20(a5)
100025da:	fd842783          	lw	a5,-40(s0)
100025de:	439c                	lw	a5,0(a5)
100025e0:	fff78713          	addi	a4,a5,-1
100025e4:	fd842783          	lw	a5,-40(s0)
100025e8:	c398                	sw	a4,0(a5)

100025ea <.LBE17>:
                        prvAddTaskToReadyList( pxTCB );
100025ea:	fec42783          	lw	a5,-20(s0)
100025ee:	57dc                	lw	a5,44(a5)
100025f0:	4705                	li	a4,1
100025f2:	00f71733          	sll	a4,a4,a5
100025f6:	1001c7b7          	lui	a5,0x1001c
100025fa:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
100025fe:	8f5d                	or	a4,a4,a5
10002600:	1001c7b7          	lui	a5,0x1001c
10002604:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

10002608 <.LBB18>:
10002608:	fec42783          	lw	a5,-20(s0)
1000260c:	57d8                	lw	a4,44(a5)
1000260e:	1001c7b7          	lui	a5,0x1001c
10002612:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002616:	87ba                	mv	a5,a4
10002618:	078a                	slli	a5,a5,0x2
1000261a:	97ba                	add	a5,a5,a4
1000261c:	078a                	slli	a5,a5,0x2
1000261e:	97b6                	add	a5,a5,a3
10002620:	43dc                	lw	a5,4(a5)
10002622:	fcf42a23          	sw	a5,-44(s0)
10002626:	fec42783          	lw	a5,-20(s0)
1000262a:	fd442703          	lw	a4,-44(s0)
1000262e:	c798                	sw	a4,8(a5)
10002630:	fd442783          	lw	a5,-44(s0)
10002634:	4798                	lw	a4,8(a5)
10002636:	fec42783          	lw	a5,-20(s0)
1000263a:	c7d8                	sw	a4,12(a5)
1000263c:	fd442783          	lw	a5,-44(s0)
10002640:	479c                	lw	a5,8(a5)
10002642:	fec42703          	lw	a4,-20(s0)
10002646:	0711                	addi	a4,a4,4
10002648:	c3d8                	sw	a4,4(a5)
1000264a:	fec42783          	lw	a5,-20(s0)
1000264e:	00478713          	addi	a4,a5,4
10002652:	fd442783          	lw	a5,-44(s0)
10002656:	c798                	sw	a4,8(a5)
10002658:	fec42783          	lw	a5,-20(s0)
1000265c:	57d8                	lw	a4,44(a5)
1000265e:	87ba                	mv	a5,a4
10002660:	078a                	slli	a5,a5,0x2
10002662:	97ba                	add	a5,a5,a4
10002664:	078a                	slli	a5,a5,0x2
10002666:	1001c737          	lui	a4,0x1001c
1000266a:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
1000266e:	973e                	add	a4,a4,a5
10002670:	fec42783          	lw	a5,-20(s0)
10002674:	cbd8                	sw	a4,20(a5)
10002676:	fec42783          	lw	a5,-20(s0)
1000267a:	57d8                	lw	a4,44(a5)
1000267c:	1001c7b7          	lui	a5,0x1001c
10002680:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002684:	87ba                	mv	a5,a4
10002686:	078a                	slli	a5,a5,0x2
10002688:	97ba                	add	a5,a5,a4
1000268a:	078a                	slli	a5,a5,0x2
1000268c:	97b6                	add	a5,a5,a3
1000268e:	439c                	lw	a5,0(a5)
10002690:	fec42703          	lw	a4,-20(s0)
10002694:	5758                	lw	a4,44(a4)
10002696:	00178693          	addi	a3,a5,1
1000269a:	1001c7b7          	lui	a5,0x1001c
1000269e:	90c78613          	addi	a2,a5,-1780 # 1001b90c <pxReadyTasksLists>
100026a2:	87ba                	mv	a5,a4
100026a4:	078a                	slli	a5,a5,0x2
100026a6:	97ba                	add	a5,a5,a4
100026a8:	078a                	slli	a5,a5,0x2
100026aa:	97b2                	add	a5,a5,a2
100026ac:	c394                	sw	a3,0(a5)

100026ae <.LBE18>:

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            /* If the moved task has a priority higher than the current
                             * task then a yield must be performed. */
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
100026ae:	fec42783          	lw	a5,-20(s0)
100026b2:	57d8                	lw	a4,44(a5)
100026b4:	1001c7b7          	lui	a5,0x1001c
100026b8:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100026bc:	57dc                	lw	a5,44(a5)
100026be:	00e7fc63          	bgeu	a5,a4,100026d6 <.L150>
                            {
                                xYieldPendings[ xCoreID ] = pdTRUE;
100026c2:	1001c7b7          	lui	a5,0x1001c
100026c6:	fe042703          	lw	a4,-32(s0)
100026ca:	070a                	slli	a4,a4,0x2
100026cc:	a1c78793          	addi	a5,a5,-1508 # 1001ba1c <xYieldPendings>
100026d0:	97ba                	add	a5,a5,a4
100026d2:	4705                	li	a4,1
100026d4:	c398                	sw	a4,0(a5)

100026d6 <.L150>:
                    while( listLIST_IS_EMPTY( &xPendingReadyList ) == pdFALSE )
100026d6:	1001c7b7          	lui	a5,0x1001c
100026da:	9c878793          	addi	a5,a5,-1592 # 1001b9c8 <xPendingReadyList>
100026de:	439c                	lw	a5,0(a5)
100026e0:	e40793e3          	bnez	a5,10002526 <.L154>
                             * which sets xYieldPendings for the current core to pdTRUE. */
                        }
                        #endif /* #if ( configNUMBER_OF_CORES == 1 ) */
                    }

                    if( pxTCB != NULL )
100026e4:	fec42783          	lw	a5,-20(s0)
100026e8:	c399                	beqz	a5,100026ee <.L155>
                         * which may have prevented the next unblock time from being
                         * re-calculated, in which case re-calculate it now.  Mainly
                         * important for low power tickless implementations, where
                         * this can prevent an unnecessary exit from low power
                         * state. */
                        prvResetNextTaskUnblockTime();
100026ea:	2bf000ef          	jal	100031a8 <prvResetNextTaskUnblockTime>

100026ee <.L155>:
                     * It should be safe to call xTaskIncrementTick here from any core
                     * since we are in a critical section and xTaskIncrementTick itself
                     * protects itself within a critical section. Suspending the scheduler
                     * from any core causes xTaskIncrementTick to increment uxPendedCounts. */
                    {
                        TickType_t xPendedCounts = xPendedTicks; /* Non-volatile copy. */
100026ee:	1001c7b7          	lui	a5,0x1001c
100026f2:	a187a783          	lw	a5,-1512(a5) # 1001ba18 <xPendedTicks>
100026f6:	fef42223          	sw	a5,-28(s0)

                        if( xPendedCounts > ( TickType_t ) 0U )
100026fa:	fe442783          	lw	a5,-28(s0)
100026fe:	cb95                	beqz	a5,10002732 <.L156>

10002700 <.L158>:
                        {
                            do
                            {
                                if( xTaskIncrementTick() != pdFALSE )
10002700:	206d                	jal	100027aa <xTaskIncrementTick>
10002702:	87aa                	mv	a5,a0
10002704:	cb99                	beqz	a5,1000271a <.L157>
                                {
                                    /* Other cores are interrupted from
                                     * within xTaskIncrementTick(). */
                                    xYieldPendings[ xCoreID ] = pdTRUE;
10002706:	1001c7b7          	lui	a5,0x1001c
1000270a:	fe042703          	lw	a4,-32(s0)
1000270e:	070a                	slli	a4,a4,0x2
10002710:	a1c78793          	addi	a5,a5,-1508 # 1001ba1c <xYieldPendings>
10002714:	97ba                	add	a5,a5,a4
10002716:	4705                	li	a4,1
10002718:	c398                	sw	a4,0(a5)

1000271a <.L157>:
                                else
                                {
                                    mtCOVERAGE_TEST_MARKER();
                                }

                                --xPendedCounts;
1000271a:	fe442783          	lw	a5,-28(s0)
1000271e:	17fd                	addi	a5,a5,-1
10002720:	fef42223          	sw	a5,-28(s0)
                            } while( xPendedCounts > ( TickType_t ) 0U );
10002724:	fe442783          	lw	a5,-28(s0)
10002728:	ffe1                	bnez	a5,10002700 <.L158>

                            xPendedTicks = 0;
1000272a:	1001c7b7          	lui	a5,0x1001c
1000272e:	a007ac23          	sw	zero,-1512(a5) # 1001ba18 <xPendedTicks>

10002732 <.L156>:
                        {
                            mtCOVERAGE_TEST_MARKER();
                        }
                    }

                    if( xYieldPendings[ xCoreID ] != pdFALSE )
10002732:	1001c7b7          	lui	a5,0x1001c
10002736:	fe042703          	lw	a4,-32(s0)
1000273a:	070a                	slli	a4,a4,0x2
1000273c:	a1c78793          	addi	a5,a5,-1508 # 1001ba1c <xYieldPendings>
10002740:	97ba                	add	a5,a5,a4
10002742:	439c                	lw	a5,0(a5)
10002744:	cb91                	beqz	a5,10002758 <.L149>
                    {
                        #if ( configUSE_PREEMPTION != 0 )
                        {
                            xAlreadyYielded = pdTRUE;
10002746:	4785                	li	a5,1
10002748:	fef42423          	sw	a5,-24(s0)
                        }
                        #endif /* #if ( configUSE_PREEMPTION != 0 ) */

                        #if ( configNUMBER_OF_CORES == 1 )
                        {
                            taskYIELD_TASK_CORE_IF_USING_PREEMPTION( pxCurrentTCB );
1000274c:	1001c7b7          	lui	a5,0x1001c
10002750:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002754:	00000073          	ecall

10002758 <.L149>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10002758:	1000c7b7          	lui	a5,0x1000c
1000275c:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002760:	fff78713          	addi	a4,a5,-1
10002764:	1000c7b7          	lui	a5,0x1000c
10002768:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
1000276c:	1000c7b7          	lui	a5,0x1000c
10002770:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002774:	e399                	bnez	a5,1000277a <.L159>
10002776:	30046073          	csrsi	mstatus,8

1000277a <.L159>:
    }

    traceRETURN_xTaskResumeAll( xAlreadyYielded );

    return xAlreadyYielded;
1000277a:	fe842783          	lw	a5,-24(s0)
}
1000277e:	853e                	mv	a0,a5
10002780:	50b2                	lw	ra,44(sp)
10002782:	5422                	lw	s0,40(sp)
10002784:	6145                	addi	sp,sp,48
10002786:	8082                	ret

10002788 <xTaskGetTickCount>:
/*-----------------------------------------------------------*/

TickType_t xTaskGetTickCount( void )
{
10002788:	1101                	addi	sp,sp,-32
1000278a:	ce06                	sw	ra,28(sp)
1000278c:	cc22                	sw	s0,24(sp)
1000278e:	1000                	addi	s0,sp,32
    traceENTER_xTaskGetTickCount();

    /* Critical section required if running on a 16 bit processor. */
    portTICK_TYPE_ENTER_CRITICAL();
    {
        xTicks = xTickCount;
10002790:	1001c7b7          	lui	a5,0x1001c
10002794:	a0c7a783          	lw	a5,-1524(a5) # 1001ba0c <xTickCount>
10002798:	fef42623          	sw	a5,-20(s0)
    }
    portTICK_TYPE_EXIT_CRITICAL();

    traceRETURN_xTaskGetTickCount( xTicks );

    return xTicks;
1000279c:	fec42783          	lw	a5,-20(s0)
}
100027a0:	853e                	mv	a0,a5
100027a2:	40f2                	lw	ra,28(sp)
100027a4:	4462                	lw	s0,24(sp)
100027a6:	6105                	addi	sp,sp,32
100027a8:	8082                	ret

100027aa <xTaskIncrementTick>:

#endif /* INCLUDE_xTaskAbortDelay */
/*----------------------------------------------------------*/

BaseType_t xTaskIncrementTick( void )
{
100027aa:	7179                	addi	sp,sp,-48
100027ac:	d606                	sw	ra,44(sp)
100027ae:	d422                	sw	s0,40(sp)
100027b0:	1800                	addi	s0,sp,48
    TCB_t * pxTCB;
    TickType_t xItemValue;
    BaseType_t xSwitchRequired = pdFALSE;
100027b2:	fe042623          	sw	zero,-20(s0)

    /* Tick increment should occur on every kernel timer event. Core 0 has the
     * responsibility to increment the tick, or increment the pended ticks if the
     * scheduler is suspended.  If pended ticks is greater than zero, the core that
     * calls xTaskResumeAll has the responsibility to increment the tick. */
    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
100027b6:	1001c7b7          	lui	a5,0x1001c
100027ba:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
100027be:	2a079363          	bnez	a5,10002a64 <.L210>

100027c2 <.LBB21>:
    {
        /* Minor optimisation.  The tick count cannot change in this
         * block. */
        const TickType_t xConstTickCount = xTickCount + ( TickType_t ) 1;
100027c2:	1001c7b7          	lui	a5,0x1001c
100027c6:	a0c7a783          	lw	a5,-1524(a5) # 1001ba0c <xTickCount>
100027ca:	0785                	addi	a5,a5,1
100027cc:	fef42423          	sw	a5,-24(s0)

        /* Increment the RTOS tick, switching the delayed and overflowed
         * delayed lists if it wraps to 0. */
        xTickCount = xConstTickCount;
100027d0:	1001c7b7          	lui	a5,0x1001c
100027d4:	fe842703          	lw	a4,-24(s0)
100027d8:	a0e7a623          	sw	a4,-1524(a5) # 1001ba0c <xTickCount>

        if( xConstTickCount == ( TickType_t ) 0U )
100027dc:	fe842783          	lw	a5,-24(s0)
100027e0:	e3a9                	bnez	a5,10002822 <.L211>

100027e2 <.LBB22>:
        {
            taskSWITCH_DELAYED_LISTS();
100027e2:	1001c7b7          	lui	a5,0x1001c
100027e6:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
100027ea:	fef42223          	sw	a5,-28(s0)
100027ee:	1001c7b7          	lui	a5,0x1001c
100027f2:	9c47a703          	lw	a4,-1596(a5) # 1001b9c4 <pxOverflowDelayedTaskList>
100027f6:	1001c7b7          	lui	a5,0x1001c
100027fa:	9ce7a023          	sw	a4,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
100027fe:	1001c7b7          	lui	a5,0x1001c
10002802:	fe442703          	lw	a4,-28(s0)
10002806:	9ce7a223          	sw	a4,-1596(a5) # 1001b9c4 <pxOverflowDelayedTaskList>
1000280a:	1001c7b7          	lui	a5,0x1001c
1000280e:	a207a783          	lw	a5,-1504(a5) # 1001ba20 <xNumOfOverflows>
10002812:	00178713          	addi	a4,a5,1
10002816:	1001c7b7          	lui	a5,0x1001c
1000281a:	a2e7a023          	sw	a4,-1504(a5) # 1001ba20 <xNumOfOverflows>
1000281e:	18b000ef          	jal	100031a8 <prvResetNextTaskUnblockTime>

10002822 <.L211>:

        /* See if this tick has made a timeout expire.  Tasks are stored in
         * the  queue in the order of their wake time - meaning once one task
         * has been found whose block time has not expired there is no need to
         * look any further down the list. */
        if( xConstTickCount >= xNextTaskUnblockTime )
10002822:	1001c7b7          	lui	a5,0x1001c
10002826:	a287a783          	lw	a5,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
1000282a:	fe842703          	lw	a4,-24(s0)
1000282e:	1ef76663          	bltu	a4,a5,10002a1a <.L212>

10002832 <.L219>:
        {
            for( ; ; )
            {
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10002832:	1001c7b7          	lui	a5,0x1001c
10002836:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
1000283a:	439c                	lw	a5,0(a5)
1000283c:	e799                	bnez	a5,1000284a <.L213>
                    /* The delayed list is empty.  Set xNextTaskUnblockTime
                     * to the maximum possible value so it is extremely
                     * unlikely that the
                     * if( xTickCount >= xNextTaskUnblockTime ) test will pass
                     * next time through. */
                    xNextTaskUnblockTime = portMAX_DELAY;
1000283e:	1001c7b7          	lui	a5,0x1001c
10002842:	577d                	li	a4,-1
10002844:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
                    break;
10002848:	aac9                	j	10002a1a <.L212>

1000284a <.L213>:
                     * at which the task at the head of the delayed list must
                     * be removed from the Blocked state. */
                    /* MISRA Ref 11.5.3 [Void pointer assignment] */
                    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                    /* coverity[misra_c_2012_rule_11_5_violation] */
                    pxTCB = listGET_OWNER_OF_HEAD_ENTRY( pxDelayedTaskList );
1000284a:	1001c7b7          	lui	a5,0x1001c
1000284e:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
10002852:	47dc                	lw	a5,12(a5)
10002854:	47dc                	lw	a5,12(a5)
10002856:	fef42023          	sw	a5,-32(s0)
                    xItemValue = listGET_LIST_ITEM_VALUE( &( pxTCB->xStateListItem ) );
1000285a:	fe042783          	lw	a5,-32(s0)
1000285e:	43dc                	lw	a5,4(a5)
10002860:	fcf42e23          	sw	a5,-36(s0)

                    if( xConstTickCount < xItemValue )
10002864:	fe842703          	lw	a4,-24(s0)
10002868:	fdc42783          	lw	a5,-36(s0)
1000286c:	00f77963          	bgeu	a4,a5,1000287e <.L214>
                        /* It is not time to unblock this item yet, but the
                         * item value is the time at which the task at the head
                         * of the blocked list must be removed from the Blocked
                         * state -  so record the item value in
                         * xNextTaskUnblockTime. */
                        xNextTaskUnblockTime = xItemValue;
10002870:	1001c7b7          	lui	a5,0x1001c
10002874:	fdc42703          	lw	a4,-36(s0)
10002878:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
                        break;
1000287c:	aa79                	j	10002a1a <.L212>

1000287e <.L214>:
                    {
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* It is time to remove the item from the Blocked state. */
                    listREMOVE_ITEM( &( pxTCB->xStateListItem ) );
1000287e:	fe042783          	lw	a5,-32(s0)
10002882:	4bdc                	lw	a5,20(a5)
10002884:	fcf42c23          	sw	a5,-40(s0)
10002888:	fe042783          	lw	a5,-32(s0)
1000288c:	479c                	lw	a5,8(a5)
1000288e:	fe042703          	lw	a4,-32(s0)
10002892:	4758                	lw	a4,12(a4)
10002894:	c798                	sw	a4,8(a5)
10002896:	fe042783          	lw	a5,-32(s0)
1000289a:	47dc                	lw	a5,12(a5)
1000289c:	fe042703          	lw	a4,-32(s0)
100028a0:	4718                	lw	a4,8(a4)
100028a2:	c3d8                	sw	a4,4(a5)
100028a4:	fd842783          	lw	a5,-40(s0)
100028a8:	43d8                	lw	a4,4(a5)
100028aa:	fe042783          	lw	a5,-32(s0)
100028ae:	0791                	addi	a5,a5,4
100028b0:	00f71863          	bne	a4,a5,100028c0 <.L215>
100028b4:	fe042783          	lw	a5,-32(s0)
100028b8:	47d8                	lw	a4,12(a5)
100028ba:	fd842783          	lw	a5,-40(s0)
100028be:	c3d8                	sw	a4,4(a5)

100028c0 <.L215>:
100028c0:	fe042783          	lw	a5,-32(s0)
100028c4:	0007aa23          	sw	zero,20(a5)
100028c8:	fd842783          	lw	a5,-40(s0)
100028cc:	439c                	lw	a5,0(a5)
100028ce:	fff78713          	addi	a4,a5,-1
100028d2:	fd842783          	lw	a5,-40(s0)
100028d6:	c398                	sw	a4,0(a5)

100028d8 <.LBE23>:

                    /* Is the task waiting on an event also?  If so remove
                     * it from the event list. */
                    if( listLIST_ITEM_CONTAINER( &( pxTCB->xEventListItem ) ) != NULL )
100028d8:	fe042783          	lw	a5,-32(s0)
100028dc:	579c                	lw	a5,40(a5)
100028de:	cfb1                	beqz	a5,1000293a <.L216>

100028e0 <.LBB24>:
                    {
                        listREMOVE_ITEM( &( pxTCB->xEventListItem ) );
100028e0:	fe042783          	lw	a5,-32(s0)
100028e4:	579c                	lw	a5,40(a5)
100028e6:	fcf42a23          	sw	a5,-44(s0)
100028ea:	fe042783          	lw	a5,-32(s0)
100028ee:	4fdc                	lw	a5,28(a5)
100028f0:	fe042703          	lw	a4,-32(s0)
100028f4:	5318                	lw	a4,32(a4)
100028f6:	c798                	sw	a4,8(a5)
100028f8:	fe042783          	lw	a5,-32(s0)
100028fc:	539c                	lw	a5,32(a5)
100028fe:	fe042703          	lw	a4,-32(s0)
10002902:	4f58                	lw	a4,28(a4)
10002904:	c3d8                	sw	a4,4(a5)
10002906:	fd442783          	lw	a5,-44(s0)
1000290a:	43d8                	lw	a4,4(a5)
1000290c:	fe042783          	lw	a5,-32(s0)
10002910:	07e1                	addi	a5,a5,24
10002912:	00f71863          	bne	a4,a5,10002922 <.L217>
10002916:	fe042783          	lw	a5,-32(s0)
1000291a:	5398                	lw	a4,32(a5)
1000291c:	fd442783          	lw	a5,-44(s0)
10002920:	c3d8                	sw	a4,4(a5)

10002922 <.L217>:
10002922:	fe042783          	lw	a5,-32(s0)
10002926:	0207a423          	sw	zero,40(a5)
1000292a:	fd442783          	lw	a5,-44(s0)
1000292e:	439c                	lw	a5,0(a5)
10002930:	fff78713          	addi	a4,a5,-1
10002934:	fd442783          	lw	a5,-44(s0)
10002938:	c398                	sw	a4,0(a5)

1000293a <.L216>:
                        mtCOVERAGE_TEST_MARKER();
                    }

                    /* Place the unblocked task into the appropriate ready
                     * list. */
                    prvAddTaskToReadyList( pxTCB );
1000293a:	fe042783          	lw	a5,-32(s0)
1000293e:	57dc                	lw	a5,44(a5)
10002940:	4705                	li	a4,1
10002942:	00f71733          	sll	a4,a4,a5
10002946:	1001c7b7          	lui	a5,0x1001c
1000294a:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
1000294e:	8f5d                	or	a4,a4,a5
10002950:	1001c7b7          	lui	a5,0x1001c
10002954:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

10002958 <.LBB25>:
10002958:	fe042783          	lw	a5,-32(s0)
1000295c:	57d8                	lw	a4,44(a5)
1000295e:	1001c7b7          	lui	a5,0x1001c
10002962:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002966:	87ba                	mv	a5,a4
10002968:	078a                	slli	a5,a5,0x2
1000296a:	97ba                	add	a5,a5,a4
1000296c:	078a                	slli	a5,a5,0x2
1000296e:	97b6                	add	a5,a5,a3
10002970:	43dc                	lw	a5,4(a5)
10002972:	fcf42823          	sw	a5,-48(s0)
10002976:	fe042783          	lw	a5,-32(s0)
1000297a:	fd042703          	lw	a4,-48(s0)
1000297e:	c798                	sw	a4,8(a5)
10002980:	fd042783          	lw	a5,-48(s0)
10002984:	4798                	lw	a4,8(a5)
10002986:	fe042783          	lw	a5,-32(s0)
1000298a:	c7d8                	sw	a4,12(a5)
1000298c:	fd042783          	lw	a5,-48(s0)
10002990:	479c                	lw	a5,8(a5)
10002992:	fe042703          	lw	a4,-32(s0)
10002996:	0711                	addi	a4,a4,4
10002998:	c3d8                	sw	a4,4(a5)
1000299a:	fe042783          	lw	a5,-32(s0)
1000299e:	00478713          	addi	a4,a5,4
100029a2:	fd042783          	lw	a5,-48(s0)
100029a6:	c798                	sw	a4,8(a5)
100029a8:	fe042783          	lw	a5,-32(s0)
100029ac:	57d8                	lw	a4,44(a5)
100029ae:	87ba                	mv	a5,a4
100029b0:	078a                	slli	a5,a5,0x2
100029b2:	97ba                	add	a5,a5,a4
100029b4:	078a                	slli	a5,a5,0x2
100029b6:	1001c737          	lui	a4,0x1001c
100029ba:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
100029be:	973e                	add	a4,a4,a5
100029c0:	fe042783          	lw	a5,-32(s0)
100029c4:	cbd8                	sw	a4,20(a5)
100029c6:	fe042783          	lw	a5,-32(s0)
100029ca:	57d8                	lw	a4,44(a5)
100029cc:	1001c7b7          	lui	a5,0x1001c
100029d0:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
100029d4:	87ba                	mv	a5,a4
100029d6:	078a                	slli	a5,a5,0x2
100029d8:	97ba                	add	a5,a5,a4
100029da:	078a                	slli	a5,a5,0x2
100029dc:	97b6                	add	a5,a5,a3
100029de:	439c                	lw	a5,0(a5)
100029e0:	fe042703          	lw	a4,-32(s0)
100029e4:	5758                	lw	a4,44(a4)
100029e6:	00178693          	addi	a3,a5,1
100029ea:	1001c7b7          	lui	a5,0x1001c
100029ee:	90c78613          	addi	a2,a5,-1780 # 1001b90c <pxReadyTasksLists>
100029f2:	87ba                	mv	a5,a4
100029f4:	078a                	slli	a5,a5,0x2
100029f6:	97ba                	add	a5,a5,a4
100029f8:	078a                	slli	a5,a5,0x2
100029fa:	97b2                	add	a5,a5,a2
100029fc:	c394                	sw	a3,0(a5)

100029fe <.LBE25>:
                             * task.
                             * The case of equal priority tasks sharing
                             * processing time (which happens when both
                             * preemption and time slicing are on) is
                             * handled below.*/
                            if( pxTCB->uxPriority > pxCurrentTCB->uxPriority )
100029fe:	fe042783          	lw	a5,-32(s0)
10002a02:	57d8                	lw	a4,44(a5)
10002a04:	1001c7b7          	lui	a5,0x1001c
10002a08:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002a0c:	57dc                	lw	a5,44(a5)
10002a0e:	e2e7f2e3          	bgeu	a5,a4,10002832 <.L219>
                            {
                                xSwitchRequired = pdTRUE;
10002a12:	4785                	li	a5,1
10002a14:	fef42623          	sw	a5,-20(s0)
                if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
10002a18:	bd29                	j	10002832 <.L219>

10002a1a <.L212>:
         * writer has not explicitly turned time slicing off. */
        #if ( ( configUSE_PREEMPTION == 1 ) && ( configUSE_TIME_SLICING == 1 ) )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                if( listCURRENT_LIST_LENGTH( &( pxReadyTasksLists[ pxCurrentTCB->uxPriority ] ) ) > 1U )
10002a1a:	1001c7b7          	lui	a5,0x1001c
10002a1e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002a22:	57d8                	lw	a4,44(a5)
10002a24:	1001c7b7          	lui	a5,0x1001c
10002a28:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002a2c:	87ba                	mv	a5,a4
10002a2e:	078a                	slli	a5,a5,0x2
10002a30:	97ba                	add	a5,a5,a4
10002a32:	078a                	slli	a5,a5,0x2
10002a34:	97b6                	add	a5,a5,a3
10002a36:	4398                	lw	a4,0(a5)
10002a38:	4785                	li	a5,1
10002a3a:	00e7f563          	bgeu	a5,a4,10002a44 <.L220>
                {
                    xSwitchRequired = pdTRUE;
10002a3e:	4785                	li	a5,1
10002a40:	fef42623          	sw	a5,-20(s0)

10002a44 <.L220>:

        #if ( configUSE_TICK_HOOK == 1 )
        {
            /* Guard against the tick hook being called when the pended tick
             * count is being unwound (when the scheduler is being unlocked). */
            if( xPendedTicks == ( TickType_t ) 0 )
10002a44:	1001c7b7          	lui	a5,0x1001c
10002a48:	a187a783          	lw	a5,-1512(a5) # 1001ba18 <xPendedTicks>
10002a4c:	e399                	bnez	a5,10002a52 <.L221>
            {
                vApplicationTickHook();
10002a4e:	f5efe0ef          	jal	100011ac <vApplicationTickHook>

10002a52 <.L221>:
        #if ( configUSE_PREEMPTION == 1 )
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                /* For single core the core ID is always 0. */
                if( xYieldPendings[ 0 ] != pdFALSE )
10002a52:	1001c7b7          	lui	a5,0x1001c
10002a56:	a1c7a783          	lw	a5,-1508(a5) # 1001ba1c <xYieldPendings>
10002a5a:	c38d                	beqz	a5,10002a7c <.L222>
                {
                    xSwitchRequired = pdTRUE;
10002a5c:	4785                	li	a5,1
10002a5e:	fef42623          	sw	a5,-20(s0)
10002a62:	a829                	j	10002a7c <.L222>

10002a64 <.L210>:
        }
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    else
    {
        xPendedTicks += 1U;
10002a64:	1001c7b7          	lui	a5,0x1001c
10002a68:	a187a783          	lw	a5,-1512(a5) # 1001ba18 <xPendedTicks>
10002a6c:	00178713          	addi	a4,a5,1
10002a70:	1001c7b7          	lui	a5,0x1001c
10002a74:	a0e7ac23          	sw	a4,-1512(a5) # 1001ba18 <xPendedTicks>

        /* The tick hook gets called at regular intervals, even if the
         * scheduler is locked. */
        #if ( configUSE_TICK_HOOK == 1 )
        {
            vApplicationTickHook();
10002a78:	f34fe0ef          	jal	100011ac <vApplicationTickHook>

10002a7c <.L222>:
        #endif
    }

    traceRETURN_xTaskIncrementTick( xSwitchRequired );

    return xSwitchRequired;
10002a7c:	fec42783          	lw	a5,-20(s0)
}
10002a80:	853e                	mv	a0,a5
10002a82:	50b2                	lw	ra,44(sp)
10002a84:	5422                	lw	s0,40(sp)
10002a86:	6145                	addi	sp,sp,48
10002a88:	8082                	ret

10002a8a <vTaskSwitchContext>:
#endif /* configUSE_APPLICATION_TASK_TAG */
/*-----------------------------------------------------------*/

#if ( configNUMBER_OF_CORES == 1 )
    void vTaskSwitchContext( void )
    {
10002a8a:	7179                	addi	sp,sp,-48
10002a8c:	d606                	sw	ra,44(sp)
10002a8e:	d422                	sw	s0,40(sp)
10002a90:	1800                	addi	s0,sp,48
        traceENTER_vTaskSwitchContext();

        if( uxSchedulerSuspended != ( UBaseType_t ) 0U )
10002a92:	1001c7b7          	lui	a5,0x1001c
10002a96:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
10002a9a:	c799                	beqz	a5,10002aa8 <.L225>
        {
            /* The scheduler is currently suspended - do not allow a context
             * switch. */
            xYieldPendings[ 0 ] = pdTRUE;
10002a9c:	1001c7b7          	lui	a5,0x1001c
10002aa0:	4705                	li	a4,1
10002aa2:	a0e7ae23          	sw	a4,-1508(a5) # 1001ba1c <xYieldPendings>
            }
            #endif
        }

        traceRETURN_vTaskSwitchContext();
    }
10002aa6:	aa09                	j	10002bb8 <.L230>

10002aa8 <.L225>:
            xYieldPendings[ 0 ] = pdFALSE;
10002aa8:	1001c7b7          	lui	a5,0x1001c
10002aac:	a007ae23          	sw	zero,-1508(a5) # 1001ba1c <xYieldPendings>

10002ab0 <.LBB26>:
            taskCHECK_FOR_STACK_OVERFLOW();
10002ab0:	1001c7b7          	lui	a5,0x1001c
10002ab4:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002ab8:	5b9c                	lw	a5,48(a5)
10002aba:	fef42623          	sw	a5,-20(s0)
10002abe:	a5a5a7b7          	lui	a5,0xa5a5a
10002ac2:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__sstack+0x9595a5a5>
10002ac6:	fef42423          	sw	a5,-24(s0)
10002aca:	1001c7b7          	lui	a5,0x1001c
10002ace:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002ad2:	4398                	lw	a4,0(a5)
10002ad4:	1001c7b7          	lui	a5,0x1001c
10002ad8:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002adc:	5b9c                	lw	a5,48(a5)
10002ade:	04e7f163          	bgeu	a5,a4,10002b20 <.L227>
10002ae2:	fec42783          	lw	a5,-20(s0)
10002ae6:	439c                	lw	a5,0(a5)
10002ae8:	fe842703          	lw	a4,-24(s0)
10002aec:	02f71a63          	bne	a4,a5,10002b20 <.L227>
10002af0:	fec42783          	lw	a5,-20(s0)
10002af4:	0791                	addi	a5,a5,4
10002af6:	439c                	lw	a5,0(a5)
10002af8:	fe842703          	lw	a4,-24(s0)
10002afc:	02f71263          	bne	a4,a5,10002b20 <.L227>
10002b00:	fec42783          	lw	a5,-20(s0)
10002b04:	07a1                	addi	a5,a5,8
10002b06:	439c                	lw	a5,0(a5)
10002b08:	fe842703          	lw	a4,-24(s0)
10002b0c:	00f71a63          	bne	a4,a5,10002b20 <.L227>
10002b10:	fec42783          	lw	a5,-20(s0)
10002b14:	07b1                	addi	a5,a5,12
10002b16:	439c                	lw	a5,0(a5)
10002b18:	fe842703          	lw	a4,-24(s0)
10002b1c:	02f70363          	beq	a4,a5,10002b42 <.L228>

10002b20 <.L227>:
10002b20:	1001c7b7          	lui	a5,0x1001c
10002b24:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002b28:	03478793          	addi	a5,a5,52
10002b2c:	fef42223          	sw	a5,-28(s0)
10002b30:	1001c7b7          	lui	a5,0x1001c
10002b34:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002b38:	fe442583          	lw	a1,-28(s0)
10002b3c:	853e                	mv	a0,a5
10002b3e:	e22fe0ef          	jal	10001160 <vApplicationStackOverflowHook>

10002b42 <.L228>:
            taskSELECT_HIGHEST_PRIORITY_TASK();
10002b42:	1001c7b7          	lui	a5,0x1001c
10002b46:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
10002b4a:	853e                	mv	a0,a5
10002b4c:	297050ef          	jal	100085e2 <__clzsi2>
10002b50:	87aa                	mv	a5,a0
10002b52:	873e                	mv	a4,a5
10002b54:	47fd                	li	a5,31
10002b56:	8f99                	sub	a5,a5,a4
10002b58:	fef42023          	sw	a5,-32(s0)

10002b5c <.LBB29>:
10002b5c:	fe042703          	lw	a4,-32(s0)
10002b60:	87ba                	mv	a5,a4
10002b62:	078a                	slli	a5,a5,0x2
10002b64:	97ba                	add	a5,a5,a4
10002b66:	078a                	slli	a5,a5,0x2
10002b68:	1001c737          	lui	a4,0x1001c
10002b6c:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
10002b70:	97ba                	add	a5,a5,a4
10002b72:	fcf42e23          	sw	a5,-36(s0)
10002b76:	fdc42783          	lw	a5,-36(s0)
10002b7a:	43dc                	lw	a5,4(a5)
10002b7c:	43d8                	lw	a4,4(a5)
10002b7e:	fdc42783          	lw	a5,-36(s0)
10002b82:	c3d8                	sw	a4,4(a5)
10002b84:	fdc42783          	lw	a5,-36(s0)
10002b88:	43d8                	lw	a4,4(a5)
10002b8a:	fdc42783          	lw	a5,-36(s0)
10002b8e:	07a1                	addi	a5,a5,8
10002b90:	00f71863          	bne	a4,a5,10002ba0 <.L229>
10002b94:	fdc42783          	lw	a5,-36(s0)
10002b98:	47d8                	lw	a4,12(a5)
10002b9a:	fdc42783          	lw	a5,-36(s0)
10002b9e:	c3d8                	sw	a4,4(a5)

10002ba0 <.L229>:
10002ba0:	fdc42783          	lw	a5,-36(s0)
10002ba4:	43dc                	lw	a5,4(a5)
10002ba6:	47d8                	lw	a4,12(a5)
10002ba8:	1001c7b7          	lui	a5,0x1001c
10002bac:	90e7a423          	sw	a4,-1784(a5) # 1001b908 <pxCurrentTCB>

10002bb0 <.LBE28>:
            portTASK_SWITCH_HOOK( pxCurrentTCB );
10002bb0:	1001c7b7          	lui	a5,0x1001c
10002bb4:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>

10002bb8 <.L230>:
    }
10002bb8:	0001                	nop
10002bba:	50b2                	lw	ra,44(sp)
10002bbc:	5422                	lw	s0,40(sp)
10002bbe:	6145                	addi	sp,sp,48
10002bc0:	8082                	ret

10002bc2 <vTaskPlaceOnEventList>:
#endif /* if ( configNUMBER_OF_CORES > 1 ) */
/*-----------------------------------------------------------*/

void vTaskPlaceOnEventList( List_t * const pxEventList,
                            const TickType_t xTicksToWait )
{
10002bc2:	1101                	addi	sp,sp,-32
10002bc4:	ce06                	sw	ra,28(sp)
10002bc6:	cc22                	sw	s0,24(sp)
10002bc8:	1000                	addi	s0,sp,32
10002bca:	fea42623          	sw	a0,-20(s0)
10002bce:	feb42423          	sw	a1,-24(s0)
     *      xItemValue = ( configMAX_PRIORITIES - uxPriority )
     * Therefore, the event list is sorted in descending priority order.
     *
     * The queue that contains the event list is locked, preventing
     * simultaneous access from interrupts. */
    vListInsert( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10002bd2:	1001c7b7          	lui	a5,0x1001c
10002bd6:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002bda:	07e1                	addi	a5,a5,24
10002bdc:	85be                	mv	a1,a5
10002bde:	fec42503          	lw	a0,-20(s0)
10002be2:	079000ef          	jal	1000345a <vListInsert>

    prvAddCurrentTaskToDelayedList( xTicksToWait, pdTRUE );
10002be6:	4585                	li	a1,1
10002be8:	fe842503          	lw	a0,-24(s0)
10002bec:	2d31                	jal	10003208 <prvAddCurrentTaskToDelayedList>

    traceRETURN_vTaskPlaceOnEventList();
}
10002bee:	0001                	nop
10002bf0:	40f2                	lw	ra,28(sp)
10002bf2:	4462                	lw	s0,24(sp)
10002bf4:	6105                	addi	sp,sp,32
10002bf6:	8082                	ret

10002bf8 <vTaskPlaceOnEventListRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vTaskPlaceOnEventListRestricted( List_t * const pxEventList,
                                          TickType_t xTicksToWait,
                                          const BaseType_t xWaitIndefinitely )
    {
10002bf8:	7179                	addi	sp,sp,-48
10002bfa:	d606                	sw	ra,44(sp)
10002bfc:	d422                	sw	s0,40(sp)
10002bfe:	1800                	addi	s0,sp,48
10002c00:	fca42e23          	sw	a0,-36(s0)
10002c04:	fcb42c23          	sw	a1,-40(s0)
10002c08:	fcc42a23          	sw	a2,-44(s0)

10002c0c <.LBB31>:

        /* Place the event list item of the TCB in the appropriate event list.
         * In this case it is assume that this is the only task that is going to
         * be waiting on this event list, so the faster vListInsertEnd() function
         * can be used in place of vListInsert. */
        listINSERT_END( pxEventList, &( pxCurrentTCB->xEventListItem ) );
10002c0c:	fdc42783          	lw	a5,-36(s0)
10002c10:	43dc                	lw	a5,4(a5)
10002c12:	fef42623          	sw	a5,-20(s0)
10002c16:	1001c7b7          	lui	a5,0x1001c
10002c1a:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002c1e:	fec42703          	lw	a4,-20(s0)
10002c22:	cfd8                	sw	a4,28(a5)
10002c24:	1001c7b7          	lui	a5,0x1001c
10002c28:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002c2c:	fec42703          	lw	a4,-20(s0)
10002c30:	4718                	lw	a4,8(a4)
10002c32:	d398                	sw	a4,32(a5)
10002c34:	1001c7b7          	lui	a5,0x1001c
10002c38:	9087a703          	lw	a4,-1784(a5) # 1001b908 <pxCurrentTCB>
10002c3c:	fec42783          	lw	a5,-20(s0)
10002c40:	479c                	lw	a5,8(a5)
10002c42:	0761                	addi	a4,a4,24
10002c44:	c3d8                	sw	a4,4(a5)
10002c46:	1001c7b7          	lui	a5,0x1001c
10002c4a:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002c4e:	01878713          	addi	a4,a5,24
10002c52:	fec42783          	lw	a5,-20(s0)
10002c56:	c798                	sw	a4,8(a5)
10002c58:	1001c7b7          	lui	a5,0x1001c
10002c5c:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002c60:	fdc42703          	lw	a4,-36(s0)
10002c64:	d798                	sw	a4,40(a5)
10002c66:	fdc42783          	lw	a5,-36(s0)
10002c6a:	439c                	lw	a5,0(a5)
10002c6c:	00178713          	addi	a4,a5,1
10002c70:	fdc42783          	lw	a5,-36(s0)
10002c74:	c398                	sw	a4,0(a5)

10002c76 <.LBE31>:

        /* If the task should block indefinitely then set the block time to a
         * value that will be recognised as an indefinite delay inside the
         * prvAddCurrentTaskToDelayedList() function. */
        if( xWaitIndefinitely != pdFALSE )
10002c76:	fd442783          	lw	a5,-44(s0)
10002c7a:	c781                	beqz	a5,10002c82 <.L234>
        {
            xTicksToWait = portMAX_DELAY;
10002c7c:	57fd                	li	a5,-1
10002c7e:	fcf42c23          	sw	a5,-40(s0)

10002c82 <.L234>:
        }

        traceTASK_DELAY_UNTIL( ( xTickCount + xTicksToWait ) );
        prvAddCurrentTaskToDelayedList( xTicksToWait, xWaitIndefinitely );
10002c82:	fd442583          	lw	a1,-44(s0)
10002c86:	fd842503          	lw	a0,-40(s0)
10002c8a:	2bbd                	jal	10003208 <prvAddCurrentTaskToDelayedList>

        traceRETURN_vTaskPlaceOnEventListRestricted();
    }
10002c8c:	0001                	nop
10002c8e:	50b2                	lw	ra,44(sp)
10002c90:	5422                	lw	s0,40(sp)
10002c92:	6145                	addi	sp,sp,48
10002c94:	8082                	ret

10002c96 <xTaskRemoveFromEventList>:

#endif /* configUSE_TIMERS */
/*-----------------------------------------------------------*/

BaseType_t xTaskRemoveFromEventList( const List_t * const pxEventList )
{
10002c96:	7139                	addi	sp,sp,-64
10002c98:	de06                	sw	ra,60(sp)
10002c9a:	dc22                	sw	s0,56(sp)
10002c9c:	0080                	addi	s0,sp,64
10002c9e:	fca42623          	sw	a0,-52(s0)
     * This function assumes that a check has already been made to ensure that
     * pxEventList is not empty. */
    /* MISRA Ref 11.5.3 [Void pointer assignment] */
    /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
    /* coverity[misra_c_2012_rule_11_5_violation] */
    pxUnblockedTCB = listGET_OWNER_OF_HEAD_ENTRY( pxEventList );
10002ca2:	fcc42783          	lw	a5,-52(s0)
10002ca6:	47dc                	lw	a5,12(a5)
10002ca8:	47dc                	lw	a5,12(a5)
10002caa:	fef42423          	sw	a5,-24(s0)

10002cae <.LBB32>:
    configASSERT( pxUnblockedTCB );
    listREMOVE_ITEM( &( pxUnblockedTCB->xEventListItem ) );
10002cae:	fe842783          	lw	a5,-24(s0)
10002cb2:	579c                	lw	a5,40(a5)
10002cb4:	fef42223          	sw	a5,-28(s0)
10002cb8:	fe842783          	lw	a5,-24(s0)
10002cbc:	4fdc                	lw	a5,28(a5)
10002cbe:	fe842703          	lw	a4,-24(s0)
10002cc2:	5318                	lw	a4,32(a4)
10002cc4:	c798                	sw	a4,8(a5)
10002cc6:	fe842783          	lw	a5,-24(s0)
10002cca:	539c                	lw	a5,32(a5)
10002ccc:	fe842703          	lw	a4,-24(s0)
10002cd0:	4f58                	lw	a4,28(a4)
10002cd2:	c3d8                	sw	a4,4(a5)
10002cd4:	fe442783          	lw	a5,-28(s0)
10002cd8:	43d8                	lw	a4,4(a5)
10002cda:	fe842783          	lw	a5,-24(s0)
10002cde:	07e1                	addi	a5,a5,24
10002ce0:	00f71863          	bne	a4,a5,10002cf0 <.L236>
10002ce4:	fe842783          	lw	a5,-24(s0)
10002ce8:	5398                	lw	a4,32(a5)
10002cea:	fe442783          	lw	a5,-28(s0)
10002cee:	c3d8                	sw	a4,4(a5)

10002cf0 <.L236>:
10002cf0:	fe842783          	lw	a5,-24(s0)
10002cf4:	0207a423          	sw	zero,40(a5)
10002cf8:	fe442783          	lw	a5,-28(s0)
10002cfc:	439c                	lw	a5,0(a5)
10002cfe:	fff78713          	addi	a4,a5,-1
10002d02:	fe442783          	lw	a5,-28(s0)
10002d06:	c398                	sw	a4,0(a5)

10002d08 <.LBE32>:

    if( uxSchedulerSuspended == ( UBaseType_t ) 0U )
10002d08:	1001c7b7          	lui	a5,0x1001c
10002d0c:	a307a783          	lw	a5,-1488(a5) # 1001ba30 <uxSchedulerSuspended>
10002d10:	12079263          	bnez	a5,10002e34 <.L237>

10002d14 <.LBB33>:
    {
        listREMOVE_ITEM( &( pxUnblockedTCB->xStateListItem ) );
10002d14:	fe842783          	lw	a5,-24(s0)
10002d18:	4bdc                	lw	a5,20(a5)
10002d1a:	fcf42e23          	sw	a5,-36(s0)
10002d1e:	fe842783          	lw	a5,-24(s0)
10002d22:	479c                	lw	a5,8(a5)
10002d24:	fe842703          	lw	a4,-24(s0)
10002d28:	4758                	lw	a4,12(a4)
10002d2a:	c798                	sw	a4,8(a5)
10002d2c:	fe842783          	lw	a5,-24(s0)
10002d30:	47dc                	lw	a5,12(a5)
10002d32:	fe842703          	lw	a4,-24(s0)
10002d36:	4718                	lw	a4,8(a4)
10002d38:	c3d8                	sw	a4,4(a5)
10002d3a:	fdc42783          	lw	a5,-36(s0)
10002d3e:	43d8                	lw	a4,4(a5)
10002d40:	fe842783          	lw	a5,-24(s0)
10002d44:	0791                	addi	a5,a5,4
10002d46:	00f71863          	bne	a4,a5,10002d56 <.L238>
10002d4a:	fe842783          	lw	a5,-24(s0)
10002d4e:	47d8                	lw	a4,12(a5)
10002d50:	fdc42783          	lw	a5,-36(s0)
10002d54:	c3d8                	sw	a4,4(a5)

10002d56 <.L238>:
10002d56:	fe842783          	lw	a5,-24(s0)
10002d5a:	0007aa23          	sw	zero,20(a5)
10002d5e:	fdc42783          	lw	a5,-36(s0)
10002d62:	439c                	lw	a5,0(a5)
10002d64:	fff78713          	addi	a4,a5,-1
10002d68:	fdc42783          	lw	a5,-36(s0)
10002d6c:	c398                	sw	a4,0(a5)

10002d6e <.LBE33>:
        prvAddTaskToReadyList( pxUnblockedTCB );
10002d6e:	fe842783          	lw	a5,-24(s0)
10002d72:	57dc                	lw	a5,44(a5)
10002d74:	4705                	li	a4,1
10002d76:	00f71733          	sll	a4,a4,a5
10002d7a:	1001c7b7          	lui	a5,0x1001c
10002d7e:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
10002d82:	8f5d                	or	a4,a4,a5
10002d84:	1001c7b7          	lui	a5,0x1001c
10002d88:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

10002d8c <.LBB34>:
10002d8c:	fe842783          	lw	a5,-24(s0)
10002d90:	57d8                	lw	a4,44(a5)
10002d92:	1001c7b7          	lui	a5,0x1001c
10002d96:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002d9a:	87ba                	mv	a5,a4
10002d9c:	078a                	slli	a5,a5,0x2
10002d9e:	97ba                	add	a5,a5,a4
10002da0:	078a                	slli	a5,a5,0x2
10002da2:	97b6                	add	a5,a5,a3
10002da4:	43dc                	lw	a5,4(a5)
10002da6:	fcf42c23          	sw	a5,-40(s0)
10002daa:	fe842783          	lw	a5,-24(s0)
10002dae:	fd842703          	lw	a4,-40(s0)
10002db2:	c798                	sw	a4,8(a5)
10002db4:	fd842783          	lw	a5,-40(s0)
10002db8:	4798                	lw	a4,8(a5)
10002dba:	fe842783          	lw	a5,-24(s0)
10002dbe:	c7d8                	sw	a4,12(a5)
10002dc0:	fd842783          	lw	a5,-40(s0)
10002dc4:	479c                	lw	a5,8(a5)
10002dc6:	fe842703          	lw	a4,-24(s0)
10002dca:	0711                	addi	a4,a4,4
10002dcc:	c3d8                	sw	a4,4(a5)
10002dce:	fe842783          	lw	a5,-24(s0)
10002dd2:	00478713          	addi	a4,a5,4
10002dd6:	fd842783          	lw	a5,-40(s0)
10002dda:	c798                	sw	a4,8(a5)
10002ddc:	fe842783          	lw	a5,-24(s0)
10002de0:	57d8                	lw	a4,44(a5)
10002de2:	87ba                	mv	a5,a4
10002de4:	078a                	slli	a5,a5,0x2
10002de6:	97ba                	add	a5,a5,a4
10002de8:	078a                	slli	a5,a5,0x2
10002dea:	1001c737          	lui	a4,0x1001c
10002dee:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
10002df2:	973e                	add	a4,a4,a5
10002df4:	fe842783          	lw	a5,-24(s0)
10002df8:	cbd8                	sw	a4,20(a5)
10002dfa:	fe842783          	lw	a5,-24(s0)
10002dfe:	57d8                	lw	a4,44(a5)
10002e00:	1001c7b7          	lui	a5,0x1001c
10002e04:	90c78693          	addi	a3,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002e08:	87ba                	mv	a5,a4
10002e0a:	078a                	slli	a5,a5,0x2
10002e0c:	97ba                	add	a5,a5,a4
10002e0e:	078a                	slli	a5,a5,0x2
10002e10:	97b6                	add	a5,a5,a3
10002e12:	439c                	lw	a5,0(a5)
10002e14:	fe842703          	lw	a4,-24(s0)
10002e18:	5758                	lw	a4,44(a4)
10002e1a:	00178693          	addi	a3,a5,1
10002e1e:	1001c7b7          	lui	a5,0x1001c
10002e22:	90c78613          	addi	a2,a5,-1780 # 1001b90c <pxReadyTasksLists>
10002e26:	87ba                	mv	a5,a4
10002e28:	078a                	slli	a5,a5,0x2
10002e2a:	97ba                	add	a5,a5,a4
10002e2c:	078a                	slli	a5,a5,0x2
10002e2e:	97b2                	add	a5,a5,a2
10002e30:	c394                	sw	a3,0(a5)

10002e32 <.LBE34>:
10002e32:	a0a5                	j	10002e9a <.L239>

10002e34 <.L237>:
    }
    else
    {
        /* The delayed and ready lists cannot be accessed, so hold this task
         * pending until the scheduler is resumed. */
        listINSERT_END( &( xPendingReadyList ), &( pxUnblockedTCB->xEventListItem ) );
10002e34:	1001c7b7          	lui	a5,0x1001c
10002e38:	9c878793          	addi	a5,a5,-1592 # 1001b9c8 <xPendingReadyList>
10002e3c:	43dc                	lw	a5,4(a5)
10002e3e:	fef42023          	sw	a5,-32(s0)
10002e42:	fe842783          	lw	a5,-24(s0)
10002e46:	fe042703          	lw	a4,-32(s0)
10002e4a:	cfd8                	sw	a4,28(a5)
10002e4c:	fe042783          	lw	a5,-32(s0)
10002e50:	4798                	lw	a4,8(a5)
10002e52:	fe842783          	lw	a5,-24(s0)
10002e56:	d398                	sw	a4,32(a5)
10002e58:	fe042783          	lw	a5,-32(s0)
10002e5c:	479c                	lw	a5,8(a5)
10002e5e:	fe842703          	lw	a4,-24(s0)
10002e62:	0761                	addi	a4,a4,24
10002e64:	c3d8                	sw	a4,4(a5)
10002e66:	fe842783          	lw	a5,-24(s0)
10002e6a:	01878713          	addi	a4,a5,24
10002e6e:	fe042783          	lw	a5,-32(s0)
10002e72:	c798                	sw	a4,8(a5)
10002e74:	fe842783          	lw	a5,-24(s0)
10002e78:	1001c737          	lui	a4,0x1001c
10002e7c:	9c870713          	addi	a4,a4,-1592 # 1001b9c8 <xPendingReadyList>
10002e80:	d798                	sw	a4,40(a5)
10002e82:	1001c7b7          	lui	a5,0x1001c
10002e86:	9c878793          	addi	a5,a5,-1592 # 1001b9c8 <xPendingReadyList>
10002e8a:	439c                	lw	a5,0(a5)
10002e8c:	00178713          	addi	a4,a5,1
10002e90:	1001c7b7          	lui	a5,0x1001c
10002e94:	9c878793          	addi	a5,a5,-1592 # 1001b9c8 <xPendingReadyList>
10002e98:	c398                	sw	a4,0(a5)

10002e9a <.L239>:
    }

    #if ( configNUMBER_OF_CORES == 1 )
    {
        if( pxUnblockedTCB->uxPriority > pxCurrentTCB->uxPriority )
10002e9a:	fe842783          	lw	a5,-24(s0)
10002e9e:	57d8                	lw	a4,44(a5)
10002ea0:	1001c7b7          	lui	a5,0x1001c
10002ea4:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002ea8:	57dc                	lw	a5,44(a5)
10002eaa:	00e7fb63          	bgeu	a5,a4,10002ec0 <.L240>
        {
            /* Return true if the task removed from the event list has a higher
             * priority than the calling task.  This allows the calling task to know if
             * it should force a context switch now. */
            xReturn = pdTRUE;
10002eae:	4785                	li	a5,1
10002eb0:	fef42623          	sw	a5,-20(s0)

            /* Mark that a yield is pending in case the user is not using the
             * "xHigherPriorityTaskWoken" parameter to an ISR safe FreeRTOS function. */
            xYieldPendings[ 0 ] = pdTRUE;
10002eb4:	1001c7b7          	lui	a5,0x1001c
10002eb8:	4705                	li	a4,1
10002eba:	a0e7ae23          	sw	a4,-1508(a5) # 1001ba1c <xYieldPendings>
10002ebe:	a019                	j	10002ec4 <.L241>

10002ec0 <.L240>:
        }
        else
        {
            xReturn = pdFALSE;
10002ec0:	fe042623          	sw	zero,-20(s0)

10002ec4 <.L241>:
        #endif /* #if ( configUSE_PREEMPTION == 1 ) */
    }
    #endif /* #if ( configNUMBER_OF_CORES == 1 ) */

    traceRETURN_xTaskRemoveFromEventList( xReturn );
    return xReturn;
10002ec4:	fec42783          	lw	a5,-20(s0)
}
10002ec8:	853e                	mv	a0,a5
10002eca:	50f2                	lw	ra,60(sp)
10002ecc:	5462                	lw	s0,56(sp)
10002ece:	6121                	addi	sp,sp,64
10002ed0:	8082                	ret

10002ed2 <vTaskInternalSetTimeOutState>:
    traceRETURN_vTaskSetTimeOutState();
}
/*-----------------------------------------------------------*/

void vTaskInternalSetTimeOutState( TimeOut_t * const pxTimeOut )
{
10002ed2:	1101                	addi	sp,sp,-32
10002ed4:	ce06                	sw	ra,28(sp)
10002ed6:	cc22                	sw	s0,24(sp)
10002ed8:	1000                	addi	s0,sp,32
10002eda:	fea42623          	sw	a0,-20(s0)
    traceENTER_vTaskInternalSetTimeOutState( pxTimeOut );

    /* For internal use only as it does not use a critical section. */
    pxTimeOut->xOverflowCount = xNumOfOverflows;
10002ede:	1001c7b7          	lui	a5,0x1001c
10002ee2:	a207a703          	lw	a4,-1504(a5) # 1001ba20 <xNumOfOverflows>
10002ee6:	fec42783          	lw	a5,-20(s0)
10002eea:	c398                	sw	a4,0(a5)
    pxTimeOut->xTimeOnEntering = xTickCount;
10002eec:	1001c7b7          	lui	a5,0x1001c
10002ef0:	a0c7a703          	lw	a4,-1524(a5) # 1001ba0c <xTickCount>
10002ef4:	fec42783          	lw	a5,-20(s0)
10002ef8:	c3d8                	sw	a4,4(a5)

    traceRETURN_vTaskInternalSetTimeOutState();
}
10002efa:	0001                	nop
10002efc:	40f2                	lw	ra,28(sp)
10002efe:	4462                	lw	s0,24(sp)
10002f00:	6105                	addi	sp,sp,32
10002f02:	8082                	ret

10002f04 <xTaskCheckForTimeOut>:
/*-----------------------------------------------------------*/

BaseType_t xTaskCheckForTimeOut( TimeOut_t * const pxTimeOut,
                                 TickType_t * const pxTicksToWait )
{
10002f04:	7179                	addi	sp,sp,-48
10002f06:	d606                	sw	ra,44(sp)
10002f08:	d422                	sw	s0,40(sp)
10002f0a:	1800                	addi	s0,sp,48
10002f0c:	fca42e23          	sw	a0,-36(s0)
10002f10:	fcb42c23          	sw	a1,-40(s0)
    traceENTER_xTaskCheckForTimeOut( pxTimeOut, pxTicksToWait );

    configASSERT( pxTimeOut );
    configASSERT( pxTicksToWait );

    taskENTER_CRITICAL();
10002f14:	30047073          	csrci	mstatus,8
10002f18:	1000c7b7          	lui	a5,0x1000c
10002f1c:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002f20:	00178713          	addi	a4,a5,1
10002f24:	1000c7b7          	lui	a5,0x1000c
10002f28:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>

10002f2c <.LBB39>:
    {
        /* Minor optimisation.  The tick count cannot change in this block. */
        const TickType_t xConstTickCount = xTickCount;
10002f2c:	1001c7b7          	lui	a5,0x1001c
10002f30:	a0c7a783          	lw	a5,-1524(a5) # 1001ba0c <xTickCount>
10002f34:	fef42423          	sw	a5,-24(s0)
        const TickType_t xElapsedTime = xConstTickCount - pxTimeOut->xTimeOnEntering;
10002f38:	fdc42783          	lw	a5,-36(s0)
10002f3c:	43dc                	lw	a5,4(a5)
10002f3e:	fe842703          	lw	a4,-24(s0)
10002f42:	40f707b3          	sub	a5,a4,a5
10002f46:	fef42223          	sw	a5,-28(s0)

        #if ( INCLUDE_xTaskAbortDelay == 1 )
            if( pxCurrentTCB->ucDelayAborted != ( uint8_t ) pdFALSE )
10002f4a:	1001c7b7          	lui	a5,0x1001c
10002f4e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002f52:	0597c783          	lbu	a5,89(a5)
10002f56:	cb99                	beqz	a5,10002f6c <.L253>
            {
                /* The delay was aborted, which is not the same as a time out,
                 * but has the same result. */
                pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
10002f58:	1001c7b7          	lui	a5,0x1001c
10002f5c:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10002f60:	04078ca3          	sb	zero,89(a5)
                xReturn = pdTRUE;
10002f64:	4785                	li	a5,1
10002f66:	fef42623          	sw	a5,-20(s0)
10002f6a:	a8bd                	j	10002fe8 <.L254>

10002f6c <.L253>:
            }
            else
        #endif

        #if ( INCLUDE_vTaskSuspend == 1 )
            if( *pxTicksToWait == portMAX_DELAY )
10002f6c:	fd842783          	lw	a5,-40(s0)
10002f70:	4398                	lw	a4,0(a5)
10002f72:	57fd                	li	a5,-1
10002f74:	00f71563          	bne	a4,a5,10002f7e <.L255>
            {
                /* If INCLUDE_vTaskSuspend is set to 1 and the block time
                 * specified is the maximum block time then the task should block
                 * indefinitely, and therefore never time out. */
                xReturn = pdFALSE;
10002f78:	fe042623          	sw	zero,-20(s0)
10002f7c:	a0b5                	j	10002fe8 <.L254>

10002f7e <.L255>:
            }
            else
        #endif

        if( ( xNumOfOverflows != pxTimeOut->xOverflowCount ) && ( xConstTickCount >= pxTimeOut->xTimeOnEntering ) )
10002f7e:	fdc42783          	lw	a5,-36(s0)
10002f82:	4398                	lw	a4,0(a5)
10002f84:	1001c7b7          	lui	a5,0x1001c
10002f88:	a207a783          	lw	a5,-1504(a5) # 1001ba20 <xNumOfOverflows>
10002f8c:	02f70163          	beq	a4,a5,10002fae <.L256>
10002f90:	fdc42783          	lw	a5,-36(s0)
10002f94:	43dc                	lw	a5,4(a5)
10002f96:	fe842703          	lw	a4,-24(s0)
10002f9a:	00f76a63          	bltu	a4,a5,10002fae <.L256>
            /* The tick count is greater than the time at which
             * vTaskSetTimeout() was called, but has also overflowed since
             * vTaskSetTimeOut() was called.  It must have wrapped all the way
             * around and gone past again. This passed since vTaskSetTimeout()
             * was called. */
            xReturn = pdTRUE;
10002f9e:	4785                	li	a5,1
10002fa0:	fef42623          	sw	a5,-20(s0)
            *pxTicksToWait = ( TickType_t ) 0;
10002fa4:	fd842783          	lw	a5,-40(s0)
10002fa8:	0007a023          	sw	zero,0(a5)
10002fac:	a835                	j	10002fe8 <.L254>

10002fae <.L256>:
        }
        else if( xElapsedTime < *pxTicksToWait )
10002fae:	fd842783          	lw	a5,-40(s0)
10002fb2:	439c                	lw	a5,0(a5)
10002fb4:	fe442703          	lw	a4,-28(s0)
10002fb8:	02f77163          	bgeu	a4,a5,10002fda <.L257>
        {
            /* Not a genuine timeout. Adjust parameters for time remaining. */
            *pxTicksToWait -= xElapsedTime;
10002fbc:	fd842783          	lw	a5,-40(s0)
10002fc0:	4398                	lw	a4,0(a5)
10002fc2:	fe442783          	lw	a5,-28(s0)
10002fc6:	8f1d                	sub	a4,a4,a5
10002fc8:	fd842783          	lw	a5,-40(s0)
10002fcc:	c398                	sw	a4,0(a5)
            vTaskInternalSetTimeOutState( pxTimeOut );
10002fce:	fdc42503          	lw	a0,-36(s0)
10002fd2:	3701                	jal	10002ed2 <vTaskInternalSetTimeOutState>
            xReturn = pdFALSE;
10002fd4:	fe042623          	sw	zero,-20(s0)
10002fd8:	a801                	j	10002fe8 <.L254>

10002fda <.L257>:
        }
        else
        {
            *pxTicksToWait = ( TickType_t ) 0;
10002fda:	fd842783          	lw	a5,-40(s0)
10002fde:	0007a023          	sw	zero,0(a5)
            xReturn = pdTRUE;
10002fe2:	4785                	li	a5,1
10002fe4:	fef42623          	sw	a5,-20(s0)

10002fe8 <.L254>:
        }
    }
    taskEXIT_CRITICAL();
10002fe8:	1000c7b7          	lui	a5,0x1000c
10002fec:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10002ff0:	fff78713          	addi	a4,a5,-1
10002ff4:	1000c7b7          	lui	a5,0x1000c
10002ff8:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10002ffc:	1000c7b7          	lui	a5,0x1000c
10003000:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003004:	e399                	bnez	a5,1000300a <.L258>
10003006:	30046073          	csrsi	mstatus,8

1000300a <.L258>:

    traceRETURN_xTaskCheckForTimeOut( xReturn );

    return xReturn;
1000300a:	fec42783          	lw	a5,-20(s0)
}
1000300e:	853e                	mv	a0,a5
10003010:	50b2                	lw	ra,44(sp)
10003012:	5422                	lw	s0,40(sp)
10003014:	6145                	addi	sp,sp,48
10003016:	8082                	ret

10003018 <vTaskMissedYield>:
/*-----------------------------------------------------------*/

void vTaskMissedYield( void )
{
10003018:	1141                	addi	sp,sp,-16
1000301a:	c606                	sw	ra,12(sp)
1000301c:	c422                	sw	s0,8(sp)
1000301e:	0800                	addi	s0,sp,16
    traceENTER_vTaskMissedYield();

    /* Must be called from within a critical section. */
    xYieldPendings[ portGET_CORE_ID() ] = pdTRUE;
10003020:	1001c7b7          	lui	a5,0x1001c
10003024:	4705                	li	a4,1
10003026:	a0e7ae23          	sw	a4,-1508(a5) # 1001ba1c <xYieldPendings>

    traceRETURN_vTaskMissedYield();
}
1000302a:	0001                	nop
1000302c:	40b2                	lw	ra,12(sp)
1000302e:	4422                	lw	s0,8(sp)
10003030:	0141                	addi	sp,sp,16
10003032:	8082                	ret

10003034 <prvIdleTask>:
 * void prvIdleTask( void *pvParameters );
 *
 */

static portTASK_FUNCTION( prvIdleTask, pvParameters )
{
10003034:	1101                	addi	sp,sp,-32
10003036:	ce06                	sw	ra,28(sp)
10003038:	cc22                	sw	s0,24(sp)
1000303a:	1000                	addi	s0,sp,32
1000303c:	fea42623          	sw	a0,-20(s0)

10003040 <.L269>:

    for( ; configCONTROL_INFINITE_LOOP(); )
    {
        /* See if any tasks have deleted themselves - if so then the idle task
         * is responsible for freeing the deleted task's TCB and stack. */
        prvCheckTasksWaitingTermination();
10003040:	2871                	jal	100030dc <prvCheckTasksWaitingTermination>
10003042:	bffd                	j	10003040 <.L269>

10003044 <prvInitialiseTaskLists>:

#endif /* portUSING_MPU_WRAPPERS */
/*-----------------------------------------------------------*/

static void prvInitialiseTaskLists( void )
{
10003044:	1101                	addi	sp,sp,-32
10003046:	ce06                	sw	ra,28(sp)
10003048:	cc22                	sw	s0,24(sp)
1000304a:	1000                	addi	s0,sp,32
    UBaseType_t uxPriority;

    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
1000304c:	fe042623          	sw	zero,-20(s0)
10003050:	a01d                	j	10003076 <.L271>

10003052 <.L272>:
    {
        vListInitialise( &( pxReadyTasksLists[ uxPriority ] ) );
10003052:	fec42703          	lw	a4,-20(s0)
10003056:	87ba                	mv	a5,a4
10003058:	078a                	slli	a5,a5,0x2
1000305a:	97ba                	add	a5,a5,a4
1000305c:	078a                	slli	a5,a5,0x2
1000305e:	1001c737          	lui	a4,0x1001c
10003062:	90c70713          	addi	a4,a4,-1780 # 1001b90c <pxReadyTasksLists>
10003066:	97ba                	add	a5,a5,a4
10003068:	853e                	mv	a0,a5
1000306a:	2e21                	jal	10003382 <vListInitialise>
    for( uxPriority = ( UBaseType_t ) 0U; uxPriority < ( UBaseType_t ) configMAX_PRIORITIES; uxPriority++ )
1000306c:	fec42783          	lw	a5,-20(s0)
10003070:	0785                	addi	a5,a5,1
10003072:	fef42623          	sw	a5,-20(s0)

10003076 <.L271>:
10003076:	fec42703          	lw	a4,-20(s0)
1000307a:	4799                	li	a5,6
1000307c:	fce7fbe3          	bgeu	a5,a4,10003052 <.L272>
    }

    vListInitialise( &xDelayedTaskList1 );
10003080:	1001c7b7          	lui	a5,0x1001c
10003084:	99878513          	addi	a0,a5,-1640 # 1001b998 <xDelayedTaskList1>
10003088:	2ced                	jal	10003382 <vListInitialise>
    vListInitialise( &xDelayedTaskList2 );
1000308a:	1001c7b7          	lui	a5,0x1001c
1000308e:	9ac78513          	addi	a0,a5,-1620 # 1001b9ac <xDelayedTaskList2>
10003092:	2cc5                	jal	10003382 <vListInitialise>
    vListInitialise( &xPendingReadyList );
10003094:	1001c7b7          	lui	a5,0x1001c
10003098:	9c878513          	addi	a0,a5,-1592 # 1001b9c8 <xPendingReadyList>
1000309c:	24dd                	jal	10003382 <vListInitialise>

    #if ( INCLUDE_vTaskDelete == 1 )
    {
        vListInitialise( &xTasksWaitingTermination );
1000309e:	1001c7b7          	lui	a5,0x1001c
100030a2:	9dc78513          	addi	a0,a5,-1572 # 1001b9dc <xTasksWaitingTermination>
100030a6:	2cf1                	jal	10003382 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskDelete */

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        vListInitialise( &xSuspendedTaskList );
100030a8:	1001c7b7          	lui	a5,0x1001c
100030ac:	9f478513          	addi	a0,a5,-1548 # 1001b9f4 <xSuspendedTaskList>
100030b0:	2cc9                	jal	10003382 <vListInitialise>
    }
    #endif /* INCLUDE_vTaskSuspend */

    /* Start with pxDelayedTaskList using list1 and the pxOverflowDelayedTaskList
     * using list2. */
    pxDelayedTaskList = &xDelayedTaskList1;
100030b2:	1001c7b7          	lui	a5,0x1001c
100030b6:	1001c737          	lui	a4,0x1001c
100030ba:	99870713          	addi	a4,a4,-1640 # 1001b998 <xDelayedTaskList1>
100030be:	9ce7a023          	sw	a4,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
    pxOverflowDelayedTaskList = &xDelayedTaskList2;
100030c2:	1001c7b7          	lui	a5,0x1001c
100030c6:	1001c737          	lui	a4,0x1001c
100030ca:	9ac70713          	addi	a4,a4,-1620 # 1001b9ac <xDelayedTaskList2>
100030ce:	9ce7a223          	sw	a4,-1596(a5) # 1001b9c4 <pxOverflowDelayedTaskList>
}
100030d2:	0001                	nop
100030d4:	40f2                	lw	ra,28(sp)
100030d6:	4462                	lw	s0,24(sp)
100030d8:	6105                	addi	sp,sp,32
100030da:	8082                	ret

100030dc <prvCheckTasksWaitingTermination>:
/*-----------------------------------------------------------*/

static void prvCheckTasksWaitingTermination( void )
{
100030dc:	1101                	addi	sp,sp,-32
100030de:	ce06                	sw	ra,28(sp)
100030e0:	cc22                	sw	s0,24(sp)
100030e2:	1000                	addi	s0,sp,32

100030e4 <.LBB40>:
    {
        TCB_t * pxTCB;

        /* uxDeletedTasksWaitingCleanUp is used to prevent taskENTER_CRITICAL()
         * being called too often in the idle task. */
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
100030e4:	a051                	j	10003168 <.L274>

100030e6 <.L276>:
        {
            #if ( configNUMBER_OF_CORES == 1 )
            {
                taskENTER_CRITICAL();
100030e6:	30047073          	csrci	mstatus,8
100030ea:	1000c7b7          	lui	a5,0x1000c
100030ee:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100030f2:	00178713          	addi	a4,a5,1
100030f6:	1000c7b7          	lui	a5,0x1000c
100030fa:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
                {
                    {
                        /* MISRA Ref 11.5.3 [Void pointer assignment] */
                        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
                        /* coverity[misra_c_2012_rule_11_5_violation] */
                        pxTCB = listGET_OWNER_OF_HEAD_ENTRY( ( &xTasksWaitingTermination ) );
100030fe:	1001c7b7          	lui	a5,0x1001c
10003102:	9dc78793          	addi	a5,a5,-1572 # 1001b9dc <xTasksWaitingTermination>
10003106:	47dc                	lw	a5,12(a5)
10003108:	47dc                	lw	a5,12(a5)
1000310a:	fef42623          	sw	a5,-20(s0)
                        ( void ) uxListRemove( &( pxTCB->xStateListItem ) );
1000310e:	fec42783          	lw	a5,-20(s0)
10003112:	0791                	addi	a5,a5,4
10003114:	853e                	mv	a0,a5
10003116:	26ed                	jal	10003500 <uxListRemove>
                        --uxCurrentNumberOfTasks;
10003118:	1001c7b7          	lui	a5,0x1001c
1000311c:	a087a783          	lw	a5,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
10003120:	fff78713          	addi	a4,a5,-1
10003124:	1001c7b7          	lui	a5,0x1001c
10003128:	a0e7a423          	sw	a4,-1528(a5) # 1001ba08 <uxCurrentNumberOfTasks>
                        --uxDeletedTasksWaitingCleanUp;
1000312c:	1001c7b7          	lui	a5,0x1001c
10003130:	9f07a783          	lw	a5,-1552(a5) # 1001b9f0 <uxDeletedTasksWaitingCleanUp>
10003134:	fff78713          	addi	a4,a5,-1
10003138:	1001c7b7          	lui	a5,0x1001c
1000313c:	9ee7a823          	sw	a4,-1552(a5) # 1001b9f0 <uxDeletedTasksWaitingCleanUp>
                    }
                }
                taskEXIT_CRITICAL();
10003140:	1000c7b7          	lui	a5,0x1000c
10003144:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003148:	fff78713          	addi	a4,a5,-1
1000314c:	1000c7b7          	lui	a5,0x1000c
10003150:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003154:	1000c7b7          	lui	a5,0x1000c
10003158:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000315c:	e399                	bnez	a5,10003162 <.L275>
1000315e:	30046073          	csrsi	mstatus,8

10003162 <.L275>:

                prvDeleteTCB( pxTCB );
10003162:	fec42503          	lw	a0,-20(s0)
10003166:	2821                	jal	1000317e <prvDeleteTCB>

10003168 <.L274>:
        while( uxDeletedTasksWaitingCleanUp > ( UBaseType_t ) 0U )
10003168:	1001c7b7          	lui	a5,0x1001c
1000316c:	9f07a783          	lw	a5,-1552(a5) # 1001b9f0 <uxDeletedTasksWaitingCleanUp>
10003170:	fbbd                	bnez	a5,100030e6 <.L276>

10003172 <.LBE40>:
            }
            #endif /* #if( configNUMBER_OF_CORES == 1 ) */
        }
    }
    #endif /* INCLUDE_vTaskDelete */
}
10003172:	0001                	nop
10003174:	0001                	nop
10003176:	40f2                	lw	ra,28(sp)
10003178:	4462                	lw	s0,24(sp)
1000317a:	6105                	addi	sp,sp,32
1000317c:	8082                	ret

1000317e <prvDeleteTCB>:
/*-----------------------------------------------------------*/

#if ( INCLUDE_vTaskDelete == 1 )

    static void prvDeleteTCB( TCB_t * pxTCB )
    {
1000317e:	1101                	addi	sp,sp,-32
10003180:	ce06                	sw	ra,28(sp)
10003182:	cc22                	sw	s0,24(sp)
10003184:	1000                	addi	s0,sp,32
10003186:	fea42623          	sw	a0,-20(s0)

        #if ( ( configSUPPORT_DYNAMIC_ALLOCATION == 1 ) && ( configSUPPORT_STATIC_ALLOCATION == 0 ) && ( portUSING_MPU_WRAPPERS == 0 ) )
        {
            /* The task can only have been allocated dynamically - free both
             * the stack and TCB. */
            vPortFreeStack( pxTCB->pxStack );
1000318a:	fec42783          	lw	a5,-20(s0)
1000318e:	5b9c                	lw	a5,48(a5)
10003190:	853e                	mv	a0,a5
10003192:	9a9fe0ef          	jal	10001b3a <vPortFree>
            vPortFree( pxTCB );
10003196:	fec42503          	lw	a0,-20(s0)
1000319a:	9a1fe0ef          	jal	10001b3a <vPortFree>
                configASSERT( pxTCB->ucStaticallyAllocated == tskSTATICALLY_ALLOCATED_STACK_AND_TCB );
                mtCOVERAGE_TEST_MARKER();
            }
        }
        #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
    }
1000319e:	0001                	nop
100031a0:	40f2                	lw	ra,28(sp)
100031a2:	4462                	lw	s0,24(sp)
100031a4:	6105                	addi	sp,sp,32
100031a6:	8082                	ret

100031a8 <prvResetNextTaskUnblockTime>:

#endif /* INCLUDE_vTaskDelete */
/*-----------------------------------------------------------*/

static void prvResetNextTaskUnblockTime( void )
{
100031a8:	1141                	addi	sp,sp,-16
100031aa:	c606                	sw	ra,12(sp)
100031ac:	c422                	sw	s0,8(sp)
100031ae:	0800                	addi	s0,sp,16
    if( listLIST_IS_EMPTY( pxDelayedTaskList ) != pdFALSE )
100031b0:	1001c7b7          	lui	a5,0x1001c
100031b4:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
100031b8:	439c                	lw	a5,0(a5)
100031ba:	e799                	bnez	a5,100031c8 <.L304>
    {
        /* The new current delayed list is empty.  Set xNextTaskUnblockTime to
         * the maximum possible value so it is  extremely unlikely that the
         * if( xTickCount >= xNextTaskUnblockTime ) test will pass until
         * there is an item in the delayed list. */
        xNextTaskUnblockTime = portMAX_DELAY;
100031bc:	1001c7b7          	lui	a5,0x1001c
100031c0:	577d                	li	a4,-1
100031c2:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
         * the item at the head of the delayed list.  This is the time at
         * which the task at the head of the delayed list should be removed
         * from the Blocked state. */
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
    }
}
100031c6:	a819                	j	100031dc <.L306>

100031c8 <.L304>:
        xNextTaskUnblockTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxDelayedTaskList );
100031c8:	1001c7b7          	lui	a5,0x1001c
100031cc:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
100031d0:	47dc                	lw	a5,12(a5)
100031d2:	4398                	lw	a4,0(a5)
100031d4:	1001c7b7          	lui	a5,0x1001c
100031d8:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>

100031dc <.L306>:
}
100031dc:	0001                	nop
100031de:	40b2                	lw	ra,12(sp)
100031e0:	4422                	lw	s0,8(sp)
100031e2:	0141                	addi	sp,sp,16
100031e4:	8082                	ret

100031e6 <xTaskGetCurrentTaskHandle>:

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_RECURSIVE_MUTEXES == 1 ) ) || ( configNUMBER_OF_CORES > 1 )

    #if ( configNUMBER_OF_CORES == 1 )
        TaskHandle_t xTaskGetCurrentTaskHandle( void )
        {
100031e6:	1101                	addi	sp,sp,-32
100031e8:	ce06                	sw	ra,28(sp)
100031ea:	cc22                	sw	s0,24(sp)
100031ec:	1000                	addi	s0,sp,32
            traceENTER_xTaskGetCurrentTaskHandle();

            /* A critical section is not required as this is not called from
             * an interrupt and the current TCB will always be the same for any
             * individual execution thread. */
            xReturn = pxCurrentTCB;
100031ee:	1001c7b7          	lui	a5,0x1001c
100031f2:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100031f6:	fef42623          	sw	a5,-20(s0)

            traceRETURN_xTaskGetCurrentTaskHandle( xReturn );

            return xReturn;
100031fa:	fec42783          	lw	a5,-20(s0)
        }
100031fe:	853e                	mv	a0,a5
10003200:	40f2                	lw	ra,28(sp)
10003202:	4462                	lw	s0,24(sp)
10003204:	6105                	addi	sp,sp,32
10003206:	8082                	ret

10003208 <prvAddCurrentTaskToDelayedList>:
#endif /* if ( ( configGENERATE_RUN_TIME_STATS == 1 ) && ( INCLUDE_xTaskGetIdleTaskHandle == 1 ) ) */
/*-----------------------------------------------------------*/

static void prvAddCurrentTaskToDelayedList( TickType_t xTicksToWait,
                                            const BaseType_t xCanBlockIndefinitely )
{
10003208:	7139                	addi	sp,sp,-64
1000320a:	de06                	sw	ra,60(sp)
1000320c:	dc22                	sw	s0,56(sp)
1000320e:	0080                	addi	s0,sp,64
10003210:	fca42623          	sw	a0,-52(s0)
10003214:	fcb42423          	sw	a1,-56(s0)
    TickType_t xTimeToWake;
    const TickType_t xConstTickCount = xTickCount;
10003218:	1001c7b7          	lui	a5,0x1001c
1000321c:	a0c7a783          	lw	a5,-1524(a5) # 1001ba0c <xTickCount>
10003220:	fef42623          	sw	a5,-20(s0)
    List_t * const pxDelayedList = pxDelayedTaskList;
10003224:	1001c7b7          	lui	a5,0x1001c
10003228:	9c07a783          	lw	a5,-1600(a5) # 1001b9c0 <pxDelayedTaskList>
1000322c:	fef42423          	sw	a5,-24(s0)
    List_t * const pxOverflowDelayedList = pxOverflowDelayedTaskList;
10003230:	1001c7b7          	lui	a5,0x1001c
10003234:	9c47a783          	lw	a5,-1596(a5) # 1001b9c4 <pxOverflowDelayedTaskList>
10003238:	fef42223          	sw	a5,-28(s0)
    #if ( INCLUDE_xTaskAbortDelay == 1 )
    {
        /* About to enter a delayed list, so ensure the ucDelayAborted flag is
         * reset to pdFALSE so it can be detected as having been set to pdTRUE
         * when the task leaves the Blocked state. */
        pxCurrentTCB->ucDelayAborted = ( uint8_t ) pdFALSE;
1000323c:	1001c7b7          	lui	a5,0x1001c
10003240:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10003244:	04078ca3          	sb	zero,89(a5)
    }
    #endif

    /* Remove the task from the ready list before adding it to the blocked list
     * as the same list item is used for both lists. */
    if( uxListRemove( &( pxCurrentTCB->xStateListItem ) ) == ( UBaseType_t ) 0 )
10003248:	1001c7b7          	lui	a5,0x1001c
1000324c:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10003250:	0791                	addi	a5,a5,4
10003252:	853e                	mv	a0,a5
10003254:	2475                	jal	10003500 <uxListRemove>
10003256:	87aa                	mv	a5,a0
10003258:	e785                	bnez	a5,10003280 <.L418>
    {
        /* The current task must be in a ready list, so there is no need to
         * check, and the port reset macro can be called directly. */
        portRESET_READY_PRIORITY( pxCurrentTCB->uxPriority, uxTopReadyPriority );
1000325a:	1001c7b7          	lui	a5,0x1001c
1000325e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10003262:	57dc                	lw	a5,44(a5)
10003264:	4705                	li	a4,1
10003266:	00f717b3          	sll	a5,a4,a5
1000326a:	fff7c713          	not	a4,a5
1000326e:	1001c7b7          	lui	a5,0x1001c
10003272:	a107a783          	lw	a5,-1520(a5) # 1001ba10 <uxTopReadyPriority>
10003276:	8f7d                	and	a4,a4,a5
10003278:	1001c7b7          	lui	a5,0x1001c
1000327c:	a0e7a823          	sw	a4,-1520(a5) # 1001ba10 <uxTopReadyPriority>

10003280 <.L418>:
        mtCOVERAGE_TEST_MARKER();
    }

    #if ( INCLUDE_vTaskSuspend == 1 )
    {
        if( ( xTicksToWait == portMAX_DELAY ) && ( xCanBlockIndefinitely != pdFALSE ) )
10003280:	fcc42703          	lw	a4,-52(s0)
10003284:	57fd                	li	a5,-1
10003286:	08f71463          	bne	a4,a5,1000330e <.L419>
1000328a:	fc842783          	lw	a5,-56(s0)
1000328e:	c3c1                	beqz	a5,1000330e <.L419>

10003290 <.LBB53>:
        {
            /* Add the task to the suspended task list instead of a delayed task
             * list to ensure it is not woken by a timing event.  It will block
             * indefinitely. */
            listINSERT_END( &xSuspendedTaskList, &( pxCurrentTCB->xStateListItem ) );
10003290:	1001c7b7          	lui	a5,0x1001c
10003294:	9f478793          	addi	a5,a5,-1548 # 1001b9f4 <xSuspendedTaskList>
10003298:	43dc                	lw	a5,4(a5)
1000329a:	fef42023          	sw	a5,-32(s0)
1000329e:	1001c7b7          	lui	a5,0x1001c
100032a2:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100032a6:	fe042703          	lw	a4,-32(s0)
100032aa:	c798                	sw	a4,8(a5)
100032ac:	1001c7b7          	lui	a5,0x1001c
100032b0:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100032b4:	fe042703          	lw	a4,-32(s0)
100032b8:	4718                	lw	a4,8(a4)
100032ba:	c7d8                	sw	a4,12(a5)
100032bc:	1001c7b7          	lui	a5,0x1001c
100032c0:	9087a703          	lw	a4,-1784(a5) # 1001b908 <pxCurrentTCB>
100032c4:	fe042783          	lw	a5,-32(s0)
100032c8:	479c                	lw	a5,8(a5)
100032ca:	0711                	addi	a4,a4,4
100032cc:	c3d8                	sw	a4,4(a5)
100032ce:	1001c7b7          	lui	a5,0x1001c
100032d2:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100032d6:	00478713          	addi	a4,a5,4
100032da:	fe042783          	lw	a5,-32(s0)
100032de:	c798                	sw	a4,8(a5)
100032e0:	1001c7b7          	lui	a5,0x1001c
100032e4:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
100032e8:	1001c737          	lui	a4,0x1001c
100032ec:	9f470713          	addi	a4,a4,-1548 # 1001b9f4 <xSuspendedTaskList>
100032f0:	cbd8                	sw	a4,20(a5)
100032f2:	1001c7b7          	lui	a5,0x1001c
100032f6:	9f478793          	addi	a5,a5,-1548 # 1001b9f4 <xSuspendedTaskList>
100032fa:	439c                	lw	a5,0(a5)
100032fc:	00178713          	addi	a4,a5,1
10003300:	1001c7b7          	lui	a5,0x1001c
10003304:	9f478793          	addi	a5,a5,-1548 # 1001b9f4 <xSuspendedTaskList>
10003308:	c398                	sw	a4,0(a5)

1000330a <.LBE53>:
1000330a:	0001                	nop

        /* Avoid compiler warning when INCLUDE_vTaskSuspend is not 1. */
        ( void ) xCanBlockIndefinitely;
    }
    #endif /* INCLUDE_vTaskSuspend */
}
1000330c:	a0b5                	j	10003378 <.L422>

1000330e <.L419>:
            xTimeToWake = xConstTickCount + xTicksToWait;
1000330e:	fec42703          	lw	a4,-20(s0)
10003312:	fcc42783          	lw	a5,-52(s0)
10003316:	97ba                	add	a5,a5,a4
10003318:	fcf42e23          	sw	a5,-36(s0)
            listSET_LIST_ITEM_VALUE( &( pxCurrentTCB->xStateListItem ), xTimeToWake );
1000331c:	1001c7b7          	lui	a5,0x1001c
10003320:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10003324:	fdc42703          	lw	a4,-36(s0)
10003328:	c3d8                	sw	a4,4(a5)
            if( xTimeToWake < xConstTickCount )
1000332a:	fdc42703          	lw	a4,-36(s0)
1000332e:	fec42783          	lw	a5,-20(s0)
10003332:	00f77c63          	bgeu	a4,a5,1000334a <.L421>
                vListInsert( pxOverflowDelayedList, &( pxCurrentTCB->xStateListItem ) );
10003336:	1001c7b7          	lui	a5,0x1001c
1000333a:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
1000333e:	0791                	addi	a5,a5,4
10003340:	85be                	mv	a1,a5
10003342:	fe442503          	lw	a0,-28(s0)
10003346:	2a11                	jal	1000345a <vListInsert>
}
10003348:	a805                	j	10003378 <.L422>

1000334a <.L421>:
                vListInsert( pxDelayedList, &( pxCurrentTCB->xStateListItem ) );
1000334a:	1001c7b7          	lui	a5,0x1001c
1000334e:	9087a783          	lw	a5,-1784(a5) # 1001b908 <pxCurrentTCB>
10003352:	0791                	addi	a5,a5,4
10003354:	85be                	mv	a1,a5
10003356:	fe842503          	lw	a0,-24(s0)
1000335a:	2201                	jal	1000345a <vListInsert>
                if( xTimeToWake < xNextTaskUnblockTime )
1000335c:	1001c7b7          	lui	a5,0x1001c
10003360:	a287a783          	lw	a5,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>
10003364:	fdc42703          	lw	a4,-36(s0)
10003368:	00f77863          	bgeu	a4,a5,10003378 <.L422>
                    xNextTaskUnblockTime = xTimeToWake;
1000336c:	1001c7b7          	lui	a5,0x1001c
10003370:	fdc42703          	lw	a4,-36(s0)
10003374:	a2e7a423          	sw	a4,-1496(a5) # 1001ba28 <xNextTaskUnblockTime>

10003378 <.L422>:
}
10003378:	0001                	nop
1000337a:	50f2                	lw	ra,60(sp)
1000337c:	5462                	lw	s0,56(sp)
1000337e:	6121                	addi	sp,sp,64
10003380:	8082                	ret

10003382 <vListInitialise>:
/*-----------------------------------------------------------
* PUBLIC LIST API documented in list.h
*----------------------------------------------------------*/

void vListInitialise( List_t * const pxList )
{
10003382:	1101                	addi	sp,sp,-32
10003384:	ce06                	sw	ra,28(sp)
10003386:	cc22                	sw	s0,24(sp)
10003388:	1000                	addi	s0,sp,32
1000338a:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialise( pxList );

    /* The list structure contains a list item which is used to mark the
     * end of the list.  To initialise the list the list end is inserted
     * as the only list entry. */
    pxList->pxIndex = ( ListItem_t * ) &( pxList->xListEnd );
1000338e:	fec42783          	lw	a5,-20(s0)
10003392:	00878713          	addi	a4,a5,8
10003396:	fec42783          	lw	a5,-20(s0)
1000339a:	c3d8                	sw	a4,4(a5)

    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );

    /* The list end value is the highest possible value in the list to
     * ensure it remains at the end of the list. */
    pxList->xListEnd.xItemValue = portMAX_DELAY;
1000339c:	fec42783          	lw	a5,-20(s0)
100033a0:	577d                	li	a4,-1
100033a2:	c798                	sw	a4,8(a5)

    /* The list end next and previous pointers point to itself so we know
     * when the list is empty. */
    pxList->xListEnd.pxNext = ( ListItem_t * ) &( pxList->xListEnd );
100033a4:	fec42783          	lw	a5,-20(s0)
100033a8:	00878713          	addi	a4,a5,8
100033ac:	fec42783          	lw	a5,-20(s0)
100033b0:	c7d8                	sw	a4,12(a5)
    pxList->xListEnd.pxPrevious = ( ListItem_t * ) &( pxList->xListEnd );
100033b2:	fec42783          	lw	a5,-20(s0)
100033b6:	00878713          	addi	a4,a5,8
100033ba:	fec42783          	lw	a5,-20(s0)
100033be:	cb98                	sw	a4,16(a5)
        pxList->xListEnd.pxContainer = NULL;
        listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( &( pxList->xListEnd ) );
    }
    #endif

    pxList->uxNumberOfItems = ( UBaseType_t ) 0U;
100033c0:	fec42783          	lw	a5,-20(s0)
100033c4:	0007a023          	sw	zero,0(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_LIST_INTEGRITY_CHECK_1_VALUE( pxList );
    listSET_LIST_INTEGRITY_CHECK_2_VALUE( pxList );

    traceRETURN_vListInitialise();
}
100033c8:	0001                	nop
100033ca:	40f2                	lw	ra,28(sp)
100033cc:	4462                	lw	s0,24(sp)
100033ce:	6105                	addi	sp,sp,32
100033d0:	8082                	ret

100033d2 <vListInitialiseItem>:
/*-----------------------------------------------------------*/

void vListInitialiseItem( ListItem_t * const pxItem )
{
100033d2:	1101                	addi	sp,sp,-32
100033d4:	ce06                	sw	ra,28(sp)
100033d6:	cc22                	sw	s0,24(sp)
100033d8:	1000                	addi	s0,sp,32
100033da:	fea42623          	sw	a0,-20(s0)
    traceENTER_vListInitialiseItem( pxItem );

    /* Make sure the list item is not recorded as being on a list. */
    pxItem->pxContainer = NULL;
100033de:	fec42783          	lw	a5,-20(s0)
100033e2:	0007a823          	sw	zero,16(a5)
     * configUSE_LIST_DATA_INTEGRITY_CHECK_BYTES is set to 1. */
    listSET_FIRST_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );
    listSET_SECOND_LIST_ITEM_INTEGRITY_CHECK_VALUE( pxItem );

    traceRETURN_vListInitialiseItem();
}
100033e6:	0001                	nop
100033e8:	40f2                	lw	ra,28(sp)
100033ea:	4462                	lw	s0,24(sp)
100033ec:	6105                	addi	sp,sp,32
100033ee:	8082                	ret

100033f0 <vListInsertEnd>:
/*-----------------------------------------------------------*/

void vListInsertEnd( List_t * const pxList,
                     ListItem_t * const pxNewListItem )
{
100033f0:	7179                	addi	sp,sp,-48
100033f2:	d606                	sw	ra,44(sp)
100033f4:	d422                	sw	s0,40(sp)
100033f6:	1800                	addi	s0,sp,48
100033f8:	fca42e23          	sw	a0,-36(s0)
100033fc:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * const pxIndex = pxList->pxIndex;
10003400:	fdc42783          	lw	a5,-36(s0)
10003404:	43dc                	lw	a5,4(a5)
10003406:	fef42623          	sw	a5,-20(s0)
    listTEST_LIST_ITEM_INTEGRITY( pxNewListItem );

    /* Insert a new list item into pxList, but rather than sort the list,
     * makes the new list item the last item to be removed by a call to
     * listGET_OWNER_OF_NEXT_ENTRY(). */
    pxNewListItem->pxNext = pxIndex;
1000340a:	fd842783          	lw	a5,-40(s0)
1000340e:	fec42703          	lw	a4,-20(s0)
10003412:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxPrevious = pxIndex->pxPrevious;
10003414:	fec42783          	lw	a5,-20(s0)
10003418:	4798                	lw	a4,8(a5)
1000341a:	fd842783          	lw	a5,-40(s0)
1000341e:	c798                	sw	a4,8(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    pxIndex->pxPrevious->pxNext = pxNewListItem;
10003420:	fec42783          	lw	a5,-20(s0)
10003424:	479c                	lw	a5,8(a5)
10003426:	fd842703          	lw	a4,-40(s0)
1000342a:	c3d8                	sw	a4,4(a5)
    pxIndex->pxPrevious = pxNewListItem;
1000342c:	fec42783          	lw	a5,-20(s0)
10003430:	fd842703          	lw	a4,-40(s0)
10003434:	c798                	sw	a4,8(a5)

    /* Remember which list the item is in. */
    pxNewListItem->pxContainer = pxList;
10003436:	fd842783          	lw	a5,-40(s0)
1000343a:	fdc42703          	lw	a4,-36(s0)
1000343e:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
10003440:	fdc42783          	lw	a5,-36(s0)
10003444:	439c                	lw	a5,0(a5)
10003446:	00178713          	addi	a4,a5,1
1000344a:	fdc42783          	lw	a5,-36(s0)
1000344e:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsertEnd();
}
10003450:	0001                	nop
10003452:	50b2                	lw	ra,44(sp)
10003454:	5422                	lw	s0,40(sp)
10003456:	6145                	addi	sp,sp,48
10003458:	8082                	ret

1000345a <vListInsert>:
/*-----------------------------------------------------------*/

void vListInsert( List_t * const pxList,
                  ListItem_t * const pxNewListItem )
{
1000345a:	7179                	addi	sp,sp,-48
1000345c:	d606                	sw	ra,44(sp)
1000345e:	d422                	sw	s0,40(sp)
10003460:	1800                	addi	s0,sp,48
10003462:	fca42e23          	sw	a0,-36(s0)
10003466:	fcb42c23          	sw	a1,-40(s0)
    ListItem_t * pxIterator;
    const TickType_t xValueOfInsertion = pxNewListItem->xItemValue;
1000346a:	fd842783          	lw	a5,-40(s0)
1000346e:	439c                	lw	a5,0(a5)
10003470:	fef42423          	sw	a5,-24(s0)
     * new list item should be placed after it.  This ensures that TCBs which are
     * stored in ready lists (all of which have the same xItemValue value) get a
     * share of the CPU.  However, if the xItemValue is the same as the back marker
     * the iteration loop below will not end.  Therefore the value is checked
     * first, and the algorithm slightly modified if necessary. */
    if( xValueOfInsertion == portMAX_DELAY )
10003474:	fe842703          	lw	a4,-24(s0)
10003478:	57fd                	li	a5,-1
1000347a:	00f71863          	bne	a4,a5,1000348a <.L5>
    {
        pxIterator = pxList->xListEnd.pxPrevious;
1000347e:	fdc42783          	lw	a5,-36(s0)
10003482:	4b9c                	lw	a5,16(a5)
10003484:	fef42623          	sw	a5,-20(s0)
10003488:	a025                	j	100034b0 <.L6>

1000348a <.L5>:
        *   5) If the FreeRTOS port supports interrupt nesting then ensure that
        *      the priority of the tick interrupt is at or below
        *      configMAX_SYSCALL_INTERRUPT_PRIORITY.
        **********************************************************************/

        for( pxIterator = ( ListItem_t * ) &( pxList->xListEnd ); pxIterator->pxNext->xItemValue <= xValueOfInsertion; pxIterator = pxIterator->pxNext )
1000348a:	fdc42783          	lw	a5,-36(s0)
1000348e:	07a1                	addi	a5,a5,8
10003490:	fef42623          	sw	a5,-20(s0)
10003494:	a031                	j	100034a0 <.L7>

10003496 <.L8>:
10003496:	fec42783          	lw	a5,-20(s0)
1000349a:	43dc                	lw	a5,4(a5)
1000349c:	fef42623          	sw	a5,-20(s0)

100034a0 <.L7>:
100034a0:	fec42783          	lw	a5,-20(s0)
100034a4:	43dc                	lw	a5,4(a5)
100034a6:	439c                	lw	a5,0(a5)
100034a8:	fe842703          	lw	a4,-24(s0)
100034ac:	fef775e3          	bgeu	a4,a5,10003496 <.L8>

100034b0 <.L6>:
             * IF YOU FIND YOUR CODE STUCK HERE, SEE THE NOTE JUST ABOVE.
             */
        }
    }

    pxNewListItem->pxNext = pxIterator->pxNext;
100034b0:	fec42783          	lw	a5,-20(s0)
100034b4:	43d8                	lw	a4,4(a5)
100034b6:	fd842783          	lw	a5,-40(s0)
100034ba:	c3d8                	sw	a4,4(a5)
    pxNewListItem->pxNext->pxPrevious = pxNewListItem;
100034bc:	fd842783          	lw	a5,-40(s0)
100034c0:	43dc                	lw	a5,4(a5)
100034c2:	fd842703          	lw	a4,-40(s0)
100034c6:	c798                	sw	a4,8(a5)
    pxNewListItem->pxPrevious = pxIterator;
100034c8:	fd842783          	lw	a5,-40(s0)
100034cc:	fec42703          	lw	a4,-20(s0)
100034d0:	c798                	sw	a4,8(a5)
    pxIterator->pxNext = pxNewListItem;
100034d2:	fec42783          	lw	a5,-20(s0)
100034d6:	fd842703          	lw	a4,-40(s0)
100034da:	c3d8                	sw	a4,4(a5)

    /* Remember which list the item is in.  This allows fast removal of the
     * item later. */
    pxNewListItem->pxContainer = pxList;
100034dc:	fd842783          	lw	a5,-40(s0)
100034e0:	fdc42703          	lw	a4,-36(s0)
100034e4:	cb98                	sw	a4,16(a5)

    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems + 1U );
100034e6:	fdc42783          	lw	a5,-36(s0)
100034ea:	439c                	lw	a5,0(a5)
100034ec:	00178713          	addi	a4,a5,1
100034f0:	fdc42783          	lw	a5,-36(s0)
100034f4:	c398                	sw	a4,0(a5)

    traceRETURN_vListInsert();
}
100034f6:	0001                	nop
100034f8:	50b2                	lw	ra,44(sp)
100034fa:	5422                	lw	s0,40(sp)
100034fc:	6145                	addi	sp,sp,48
100034fe:	8082                	ret

10003500 <uxListRemove>:
/*-----------------------------------------------------------*/


UBaseType_t uxListRemove( ListItem_t * const pxItemToRemove )
{
10003500:	7179                	addi	sp,sp,-48
10003502:	d606                	sw	ra,44(sp)
10003504:	d422                	sw	s0,40(sp)
10003506:	1800                	addi	s0,sp,48
10003508:	fca42e23          	sw	a0,-36(s0)
    /* The list item knows which list it is in.  Obtain the list from the list
     * item. */
    List_t * const pxList = pxItemToRemove->pxContainer;
1000350c:	fdc42783          	lw	a5,-36(s0)
10003510:	4b9c                	lw	a5,16(a5)
10003512:	fef42623          	sw	a5,-20(s0)

    traceENTER_uxListRemove( pxItemToRemove );

    pxItemToRemove->pxNext->pxPrevious = pxItemToRemove->pxPrevious;
10003516:	fdc42783          	lw	a5,-36(s0)
1000351a:	43dc                	lw	a5,4(a5)
1000351c:	fdc42703          	lw	a4,-36(s0)
10003520:	4718                	lw	a4,8(a4)
10003522:	c798                	sw	a4,8(a5)
    pxItemToRemove->pxPrevious->pxNext = pxItemToRemove->pxNext;
10003524:	fdc42783          	lw	a5,-36(s0)
10003528:	479c                	lw	a5,8(a5)
1000352a:	fdc42703          	lw	a4,-36(s0)
1000352e:	4358                	lw	a4,4(a4)
10003530:	c3d8                	sw	a4,4(a5)

    /* Only used during decision coverage testing. */
    mtCOVERAGE_TEST_DELAY();

    /* Make sure the index is left pointing to a valid item. */
    if( pxList->pxIndex == pxItemToRemove )
10003532:	fec42783          	lw	a5,-20(s0)
10003536:	43dc                	lw	a5,4(a5)
10003538:	fdc42703          	lw	a4,-36(s0)
1000353c:	00f71863          	bne	a4,a5,1000354c <.L10>
    {
        pxList->pxIndex = pxItemToRemove->pxPrevious;
10003540:	fdc42783          	lw	a5,-36(s0)
10003544:	4798                	lw	a4,8(a5)
10003546:	fec42783          	lw	a5,-20(s0)
1000354a:	c3d8                	sw	a4,4(a5)

1000354c <.L10>:
    else
    {
        mtCOVERAGE_TEST_MARKER();
    }

    pxItemToRemove->pxContainer = NULL;
1000354c:	fdc42783          	lw	a5,-36(s0)
10003550:	0007a823          	sw	zero,16(a5)
    ( pxList->uxNumberOfItems ) = ( UBaseType_t ) ( pxList->uxNumberOfItems - 1U );
10003554:	fec42783          	lw	a5,-20(s0)
10003558:	439c                	lw	a5,0(a5)
1000355a:	fff78713          	addi	a4,a5,-1
1000355e:	fec42783          	lw	a5,-20(s0)
10003562:	c398                	sw	a4,0(a5)

    traceRETURN_uxListRemove( pxList->uxNumberOfItems );

    return pxList->uxNumberOfItems;
10003564:	fec42783          	lw	a5,-20(s0)
10003568:	439c                	lw	a5,0(a5)
}
1000356a:	853e                	mv	a0,a5
1000356c:	50b2                	lw	ra,44(sp)
1000356e:	5422                	lw	s0,40(sp)
10003570:	6145                	addi	sp,sp,48
10003572:	8082                	ret

10003574 <xTimerCreateTimerTask>:
                                       TimerCallbackFunction_t pxCallbackFunction,
                                       Timer_t * pxNewTimer ) PRIVILEGED_FUNCTION;
/*-----------------------------------------------------------*/

    BaseType_t xTimerCreateTimerTask( void )
    {
10003574:	1101                	addi	sp,sp,-32
10003576:	ce06                	sw	ra,28(sp)
10003578:	cc22                	sw	s0,24(sp)
1000357a:	1000                	addi	s0,sp,32
        BaseType_t xReturn = pdFAIL;
1000357c:	fe042623          	sw	zero,-20(s0)

        /* This function is called when the scheduler is started if
         * configUSE_TIMERS is set to 1.  Check that the infrastructure used by the
         * timer service task has been created/initialised.  If timers have already
         * been created then the initialisation will already have been performed. */
        prvCheckForValidListAndQueue();
10003580:	2ba9                	jal	10003ada <prvCheckForValidListAndQueue>

        if( xTimerQueue != NULL )
10003582:	1001c7b7          	lui	a5,0x1001c
10003586:	a647a783          	lw	a5,-1436(a5) # 1001ba64 <xTimerQueue>
1000358a:	c78d                	beqz	a5,100035b4 <.L2>
                        xReturn = pdPASS;
                    }
                }
                #else /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */
                {
                    xReturn = xTaskCreate( &prvTimerTask,
1000358c:	1001c7b7          	lui	a5,0x1001c
10003590:	a6878793          	addi	a5,a5,-1432 # 1001ba68 <xTimerTaskHandle>
10003594:	4719                	li	a4,6
10003596:	4681                	li	a3,0
10003598:	06e00613          	li	a2,110
1000359c:	100095b7          	lui	a1,0x10009
100035a0:	61058593          	addi	a1,a1,1552 # 10009610 <.LC0>
100035a4:	10003537          	lui	a0,0x10003
100035a8:	69250513          	addi	a0,a0,1682 # 10003692 <prvTimerTask>
100035ac:	8c7fe0ef          	jal	10001e72 <xTaskCreate>
100035b0:	fea42623          	sw	a0,-20(s0)

100035b4 <.L2>:

        configASSERT( xReturn );

        traceRETURN_xTimerCreateTimerTask( xReturn );

        return xReturn;
100035b4:	fec42783          	lw	a5,-20(s0)
    }
100035b8:	853e                	mv	a0,a5
100035ba:	40f2                	lw	ra,28(sp)
100035bc:	4462                	lw	s0,24(sp)
100035be:	6105                	addi	sp,sp,32
100035c0:	8082                	ret

100035c2 <prvReloadTimer>:
/*-----------------------------------------------------------*/

    static void prvReloadTimer( Timer_t * const pxTimer,
                                TickType_t xExpiredTime,
                                const TickType_t xTimeNow )
    {
100035c2:	1101                	addi	sp,sp,-32
100035c4:	ce06                	sw	ra,28(sp)
100035c6:	cc22                	sw	s0,24(sp)
100035c8:	1000                	addi	s0,sp,32
100035ca:	fea42623          	sw	a0,-20(s0)
100035ce:	feb42423          	sw	a1,-24(s0)
100035d2:	fec42223          	sw	a2,-28(s0)
        /* Insert the timer into the appropriate list for the next expiry time.
         * If the next expiry time has already passed, advance the expiry time,
         * call the callback function, and try again. */
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
100035d6:	a839                	j	100035f4 <.L38>

100035d8 <.L39>:
        {
            /* Advance the expiry time. */
            xExpiredTime += pxTimer->xTimerPeriodInTicks;
100035d8:	fec42783          	lw	a5,-20(s0)
100035dc:	4f9c                	lw	a5,24(a5)
100035de:	fe842703          	lw	a4,-24(s0)
100035e2:	97ba                	add	a5,a5,a4
100035e4:	fef42423          	sw	a5,-24(s0)

            /* Call the timer callback. */
            traceTIMER_EXPIRED( pxTimer );
            pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100035e8:	fec42783          	lw	a5,-20(s0)
100035ec:	539c                	lw	a5,32(a5)
100035ee:	fec42503          	lw	a0,-20(s0)
100035f2:	9782                	jalr	a5

100035f4 <.L38>:
        while( prvInsertTimerInActiveList( pxTimer, ( xExpiredTime + pxTimer->xTimerPeriodInTicks ), xTimeNow, xExpiredTime ) != pdFALSE )
100035f4:	fec42783          	lw	a5,-20(s0)
100035f8:	4f98                	lw	a4,24(a5)
100035fa:	fe842783          	lw	a5,-24(s0)
100035fe:	97ba                	add	a5,a5,a4
10003600:	fe842683          	lw	a3,-24(s0)
10003604:	fe442603          	lw	a2,-28(s0)
10003608:	85be                	mv	a1,a5
1000360a:	fec42503          	lw	a0,-20(s0)
1000360e:	2ac5                	jal	100037fe <prvInsertTimerInActiveList>
10003610:	87aa                	mv	a5,a0
10003612:	f3f9                	bnez	a5,100035d8 <.L39>
        }
    }
10003614:	0001                	nop
10003616:	0001                	nop
10003618:	40f2                	lw	ra,28(sp)
1000361a:	4462                	lw	s0,24(sp)
1000361c:	6105                	addi	sp,sp,32
1000361e:	8082                	ret

10003620 <prvProcessExpiredTimer>:
/*-----------------------------------------------------------*/

    static void prvProcessExpiredTimer( const TickType_t xNextExpireTime,
                                        const TickType_t xTimeNow )
    {
10003620:	7179                	addi	sp,sp,-48
10003622:	d606                	sw	ra,44(sp)
10003624:	d422                	sw	s0,40(sp)
10003626:	1800                	addi	s0,sp,48
10003628:	fca42e23          	sw	a0,-36(s0)
1000362c:	fcb42c23          	sw	a1,-40(s0)
        /* MISRA Ref 11.5.3 [Void pointer assignment] */
        /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
        /* coverity[misra_c_2012_rule_11_5_violation] */
        Timer_t * const pxTimer = ( Timer_t * ) listGET_OWNER_OF_HEAD_ENTRY( pxCurrentTimerList );
10003630:	1001c7b7          	lui	a5,0x1001c
10003634:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003638:	47dc                	lw	a5,12(a5)
1000363a:	47dc                	lw	a5,12(a5)
1000363c:	fef42623          	sw	a5,-20(s0)

        /* Remove the timer from the list of active timers.  A check has already
         * been performed to ensure the list is not empty. */

        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10003640:	fec42783          	lw	a5,-20(s0)
10003644:	0791                	addi	a5,a5,4
10003646:	853e                	mv	a0,a5
10003648:	3d65                	jal	10003500 <uxListRemove>

        /* If the timer is an auto-reload timer then calculate the next
         * expiry time and re-insert the timer in the list of active timers. */
        if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
1000364a:	fec42783          	lw	a5,-20(s0)
1000364e:	0287c783          	lbu	a5,40(a5)
10003652:	8b91                	andi	a5,a5,4
10003654:	cb89                	beqz	a5,10003666 <.L41>
        {
            prvReloadTimer( pxTimer, xNextExpireTime, xTimeNow );
10003656:	fd842603          	lw	a2,-40(s0)
1000365a:	fdc42583          	lw	a1,-36(s0)
1000365e:	fec42503          	lw	a0,-20(s0)
10003662:	3785                	jal	100035c2 <prvReloadTimer>
10003664:	a821                	j	1000367c <.L42>

10003666 <.L41>:
        }
        else
        {
            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10003666:	fec42783          	lw	a5,-20(s0)
1000366a:	0287c783          	lbu	a5,40(a5)
1000366e:	9bf9                	andi	a5,a5,-2
10003670:	0ff7f713          	zext.b	a4,a5
10003674:	fec42783          	lw	a5,-20(s0)
10003678:	02e78423          	sb	a4,40(a5)

1000367c <.L42>:
        }

        /* Call the timer callback. */
        traceTIMER_EXPIRED( pxTimer );
        pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
1000367c:	fec42783          	lw	a5,-20(s0)
10003680:	539c                	lw	a5,32(a5)
10003682:	fec42503          	lw	a0,-20(s0)
10003686:	9782                	jalr	a5
    }
10003688:	0001                	nop
1000368a:	50b2                	lw	ra,44(sp)
1000368c:	5422                	lw	s0,40(sp)
1000368e:	6145                	addi	sp,sp,48
10003690:	8082                	ret

10003692 <prvTimerTask>:
/*-----------------------------------------------------------*/

    static portTASK_FUNCTION( prvTimerTask, pvParameters )
    {
10003692:	7179                	addi	sp,sp,-48
10003694:	d606                	sw	ra,44(sp)
10003696:	d422                	sw	s0,40(sp)
10003698:	1800                	addi	s0,sp,48
1000369a:	fca42e23          	sw	a0,-36(s0)

1000369e <.L44>:

        for( ; configCONTROL_INFINITE_LOOP(); )
        {
            /* Query the timers list to see if it contains any timers, and if so,
             * obtain the time at which the next timer will expire. */
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
1000369e:	fe840793          	addi	a5,s0,-24
100036a2:	853e                	mv	a0,a5
100036a4:	2865                	jal	1000375c <prvGetNextExpireTime>
100036a6:	fea42623          	sw	a0,-20(s0)

            /* If a timer has expired, process it.  Otherwise, block this task
             * until either a timer does expire, or a command is received. */
            prvProcessTimerOrBlockTask( xNextExpireTime, xListWasEmpty );
100036aa:	fe842783          	lw	a5,-24(s0)
100036ae:	85be                	mv	a1,a5
100036b0:	fec42503          	lw	a0,-20(s0)
100036b4:	2021                	jal	100036bc <prvProcessTimerOrBlockTask>

            /* Empty the command queue. */
            prvProcessReceivedCommands();
100036b6:	2ae5                	jal	100038ae <prvProcessReceivedCommands>
            xNextExpireTime = prvGetNextExpireTime( &xListWasEmpty );
100036b8:	0001                	nop
100036ba:	b7d5                	j	1000369e <.L44>

100036bc <prvProcessTimerOrBlockTask>:
    }
/*-----------------------------------------------------------*/

    static void prvProcessTimerOrBlockTask( const TickType_t xNextExpireTime,
                                            BaseType_t xListWasEmpty )
    {
100036bc:	7179                	addi	sp,sp,-48
100036be:	d606                	sw	ra,44(sp)
100036c0:	d422                	sw	s0,40(sp)
100036c2:	1800                	addi	s0,sp,48
100036c4:	fca42e23          	sw	a0,-36(s0)
100036c8:	fcb42c23          	sw	a1,-40(s0)
        TickType_t xTimeNow;
        BaseType_t xTimerListsWereSwitched;

        vTaskSuspendAll();
100036cc:	ddbfe0ef          	jal	100024a6 <vTaskSuspendAll>
            /* Obtain the time now to make an assessment as to whether the timer
             * has expired or not.  If obtaining the time causes the lists to switch
             * then don't process this timer as any timers that remained in the list
             * when the lists were switched will have been processed within the
             * prvSampleTimeNow() function. */
            xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
100036d0:	fe840793          	addi	a5,s0,-24
100036d4:	853e                	mv	a0,a5
100036d6:	28d9                	jal	100037ac <prvSampleTimeNow>
100036d8:	fea42623          	sw	a0,-20(s0)

            if( xTimerListsWereSwitched == pdFALSE )
100036dc:	fe842783          	lw	a5,-24(s0)
100036e0:	e7bd                	bnez	a5,1000374e <.L46>
            {
                /* The tick count has not overflowed, has the timer expired? */
                if( ( xListWasEmpty == pdFALSE ) && ( xNextExpireTime <= xTimeNow ) )
100036e2:	fd842783          	lw	a5,-40(s0)
100036e6:	ef99                	bnez	a5,10003704 <.L47>
100036e8:	fdc42703          	lw	a4,-36(s0)
100036ec:	fec42783          	lw	a5,-20(s0)
100036f0:	00e7ea63          	bltu	a5,a4,10003704 <.L47>
                {
                    ( void ) xTaskResumeAll();
100036f4:	dd9fe0ef          	jal	100024cc <xTaskResumeAll>
                    prvProcessExpiredTimer( xNextExpireTime, xTimeNow );
100036f8:	fec42583          	lw	a1,-20(s0)
100036fc:	fdc42503          	lw	a0,-36(s0)
10003700:	3705                	jal	10003620 <prvProcessExpiredTimer>
            else
            {
                ( void ) xTaskResumeAll();
            }
        }
    }
10003702:	a881                	j	10003752 <.L53>

10003704 <.L47>:
                    if( xListWasEmpty != pdFALSE )
10003704:	fd842783          	lw	a5,-40(s0)
10003708:	cf81                	beqz	a5,10003720 <.L49>
                        xListWasEmpty = listLIST_IS_EMPTY( pxOverflowTimerList );
1000370a:	1001c7b7          	lui	a5,0x1001c
1000370e:	a607a783          	lw	a5,-1440(a5) # 1001ba60 <pxOverflowTimerList>
10003712:	439c                	lw	a5,0(a5)
10003714:	e399                	bnez	a5,1000371a <.L50>
10003716:	4785                	li	a5,1
10003718:	a011                	j	1000371c <.L51>

1000371a <.L50>:
1000371a:	4781                	li	a5,0

1000371c <.L51>:
1000371c:	fcf42c23          	sw	a5,-40(s0)

10003720 <.L49>:
                    vQueueWaitForMessageRestricted( xTimerQueue, ( xNextExpireTime - xTimeNow ), xListWasEmpty );
10003720:	1001c7b7          	lui	a5,0x1001c
10003724:	a647a683          	lw	a3,-1436(a5) # 1001ba64 <xTimerQueue>
10003728:	fdc42703          	lw	a4,-36(s0)
1000372c:	fec42783          	lw	a5,-20(s0)
10003730:	40f707b3          	sub	a5,a4,a5
10003734:	fd842603          	lw	a2,-40(s0)
10003738:	85be                	mv	a1,a5
1000373a:	8536                	mv	a0,a3
1000373c:	355000ef          	jal	10004290 <vQueueWaitForMessageRestricted>
                    if( xTaskResumeAll() == pdFALSE )
10003740:	d8dfe0ef          	jal	100024cc <xTaskResumeAll>
10003744:	87aa                	mv	a5,a0
10003746:	e791                	bnez	a5,10003752 <.L53>
                        taskYIELD_WITHIN_API();
10003748:	00000073          	ecall
    }
1000374c:	a019                	j	10003752 <.L53>

1000374e <.L46>:
                ( void ) xTaskResumeAll();
1000374e:	d7ffe0ef          	jal	100024cc <xTaskResumeAll>

10003752 <.L53>:
    }
10003752:	0001                	nop
10003754:	50b2                	lw	ra,44(sp)
10003756:	5422                	lw	s0,40(sp)
10003758:	6145                	addi	sp,sp,48
1000375a:	8082                	ret

1000375c <prvGetNextExpireTime>:
/*-----------------------------------------------------------*/

    static TickType_t prvGetNextExpireTime( BaseType_t * const pxListWasEmpty )
    {
1000375c:	7179                	addi	sp,sp,-48
1000375e:	d606                	sw	ra,44(sp)
10003760:	d422                	sw	s0,40(sp)
10003762:	1800                	addi	s0,sp,48
10003764:	fca42e23          	sw	a0,-36(s0)
         * the timer with the nearest expiry time will expire.  If there are no
         * active timers then just set the next expire time to 0.  That will cause
         * this task to unblock when the tick count overflows, at which point the
         * timer lists will be switched and the next expiry time can be
         * re-assessed.  */
        *pxListWasEmpty = listLIST_IS_EMPTY( pxCurrentTimerList );
10003768:	1001c7b7          	lui	a5,0x1001c
1000376c:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003770:	439c                	lw	a5,0(a5)
10003772:	e399                	bnez	a5,10003778 <.L55>
10003774:	4785                	li	a5,1
10003776:	a011                	j	1000377a <.L56>

10003778 <.L55>:
10003778:	4781                	li	a5,0

1000377a <.L56>:
1000377a:	fdc42703          	lw	a4,-36(s0)
1000377e:	c31c                	sw	a5,0(a4)

        if( *pxListWasEmpty == pdFALSE )
10003780:	fdc42783          	lw	a5,-36(s0)
10003784:	439c                	lw	a5,0(a5)
10003786:	eb91                	bnez	a5,1000379a <.L57>
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10003788:	1001c7b7          	lui	a5,0x1001c
1000378c:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003790:	47dc                	lw	a5,12(a5)
10003792:	439c                	lw	a5,0(a5)
10003794:	fef42623          	sw	a5,-20(s0)
10003798:	a019                	j	1000379e <.L58>

1000379a <.L57>:
        }
        else
        {
            /* Ensure the task unblocks when the tick count rolls over. */
            xNextExpireTime = ( TickType_t ) 0U;
1000379a:	fe042623          	sw	zero,-20(s0)

1000379e <.L58>:
        }

        return xNextExpireTime;
1000379e:	fec42783          	lw	a5,-20(s0)
    }
100037a2:	853e                	mv	a0,a5
100037a4:	50b2                	lw	ra,44(sp)
100037a6:	5422                	lw	s0,40(sp)
100037a8:	6145                	addi	sp,sp,48
100037aa:	8082                	ret

100037ac <prvSampleTimeNow>:
/*-----------------------------------------------------------*/

    static TickType_t prvSampleTimeNow( BaseType_t * const pxTimerListsWereSwitched )
    {
100037ac:	7179                	addi	sp,sp,-48
100037ae:	d606                	sw	ra,44(sp)
100037b0:	d422                	sw	s0,40(sp)
100037b2:	1800                	addi	s0,sp,48
100037b4:	fca42e23          	sw	a0,-36(s0)
        TickType_t xTimeNow;
        PRIVILEGED_DATA static TickType_t xLastTime = ( TickType_t ) 0U;

        xTimeNow = xTaskGetTickCount();
100037b8:	fd1fe0ef          	jal	10002788 <xTaskGetTickCount>
100037bc:	fea42623          	sw	a0,-20(s0)

        if( xTimeNow < xLastTime )
100037c0:	1001c7b7          	lui	a5,0x1001c
100037c4:	a6c7a783          	lw	a5,-1428(a5) # 1001ba6c <xLastTime.0>
100037c8:	fec42703          	lw	a4,-20(s0)
100037cc:	00f77863          	bgeu	a4,a5,100037dc <.L61>
        {
            prvSwitchTimerLists();
100037d0:	246d                	jal	10003a7a <prvSwitchTimerLists>
            *pxTimerListsWereSwitched = pdTRUE;
100037d2:	fdc42783          	lw	a5,-36(s0)
100037d6:	4705                	li	a4,1
100037d8:	c398                	sw	a4,0(a5)
100037da:	a029                	j	100037e4 <.L62>

100037dc <.L61>:
        }
        else
        {
            *pxTimerListsWereSwitched = pdFALSE;
100037dc:	fdc42783          	lw	a5,-36(s0)
100037e0:	0007a023          	sw	zero,0(a5)

100037e4 <.L62>:
        }

        xLastTime = xTimeNow;
100037e4:	1001c7b7          	lui	a5,0x1001c
100037e8:	fec42703          	lw	a4,-20(s0)
100037ec:	a6e7a623          	sw	a4,-1428(a5) # 1001ba6c <xLastTime.0>

        return xTimeNow;
100037f0:	fec42783          	lw	a5,-20(s0)
    }
100037f4:	853e                	mv	a0,a5
100037f6:	50b2                	lw	ra,44(sp)
100037f8:	5422                	lw	s0,40(sp)
100037fa:	6145                	addi	sp,sp,48
100037fc:	8082                	ret

100037fe <prvInsertTimerInActiveList>:

    static BaseType_t prvInsertTimerInActiveList( Timer_t * const pxTimer,
                                                  const TickType_t xNextExpiryTime,
                                                  const TickType_t xTimeNow,
                                                  const TickType_t xCommandTime )
    {
100037fe:	7179                	addi	sp,sp,-48
10003800:	d606                	sw	ra,44(sp)
10003802:	d422                	sw	s0,40(sp)
10003804:	1800                	addi	s0,sp,48
10003806:	fca42e23          	sw	a0,-36(s0)
1000380a:	fcb42c23          	sw	a1,-40(s0)
1000380e:	fcc42a23          	sw	a2,-44(s0)
10003812:	fcd42823          	sw	a3,-48(s0)
        BaseType_t xProcessTimerNow = pdFALSE;
10003816:	fe042623          	sw	zero,-20(s0)

        listSET_LIST_ITEM_VALUE( &( pxTimer->xTimerListItem ), xNextExpiryTime );
1000381a:	fdc42783          	lw	a5,-36(s0)
1000381e:	fd842703          	lw	a4,-40(s0)
10003822:	c3d8                	sw	a4,4(a5)
        listSET_LIST_ITEM_OWNER( &( pxTimer->xTimerListItem ), pxTimer );
10003824:	fdc42783          	lw	a5,-36(s0)
10003828:	fdc42703          	lw	a4,-36(s0)
1000382c:	cb98                	sw	a4,16(a5)

        if( xNextExpiryTime <= xTimeNow )
1000382e:	fd842703          	lw	a4,-40(s0)
10003832:	fd442783          	lw	a5,-44(s0)
10003836:	02e7eb63          	bltu	a5,a4,1000386c <.L65>
        {
            /* Has the expiry time elapsed between the command to start/reset a
             * timer was issued, and the time the command was processed? */
            if( ( ( TickType_t ) ( xTimeNow - xCommandTime ) ) >= pxTimer->xTimerPeriodInTicks )
1000383a:	fd442703          	lw	a4,-44(s0)
1000383e:	fd042783          	lw	a5,-48(s0)
10003842:	8f1d                	sub	a4,a4,a5
10003844:	fdc42783          	lw	a5,-36(s0)
10003848:	4f9c                	lw	a5,24(a5)
1000384a:	00f76663          	bltu	a4,a5,10003856 <.L66>
            {
                /* The time between a command being issued and the command being
                 * processed actually exceeds the timers period.  */
                xProcessTimerNow = pdTRUE;
1000384e:	4785                	li	a5,1
10003850:	fef42623          	sw	a5,-20(s0)
10003854:	a0b1                	j	100038a0 <.L67>

10003856 <.L66>:
            }
            else
            {
                vListInsert( pxOverflowTimerList, &( pxTimer->xTimerListItem ) );
10003856:	1001c7b7          	lui	a5,0x1001c
1000385a:	a607a703          	lw	a4,-1440(a5) # 1001ba60 <pxOverflowTimerList>
1000385e:	fdc42783          	lw	a5,-36(s0)
10003862:	0791                	addi	a5,a5,4
10003864:	85be                	mv	a1,a5
10003866:	853a                	mv	a0,a4
10003868:	3ecd                	jal	1000345a <vListInsert>
1000386a:	a81d                	j	100038a0 <.L67>

1000386c <.L65>:
            }
        }
        else
        {
            if( ( xTimeNow < xCommandTime ) && ( xNextExpiryTime >= xCommandTime ) )
1000386c:	fd442703          	lw	a4,-44(s0)
10003870:	fd042783          	lw	a5,-48(s0)
10003874:	00f77c63          	bgeu	a4,a5,1000388c <.L68>
10003878:	fd842703          	lw	a4,-40(s0)
1000387c:	fd042783          	lw	a5,-48(s0)
10003880:	00f76663          	bltu	a4,a5,1000388c <.L68>
            {
                /* If, since the command was issued, the tick count has overflowed
                 * but the expiry time has not, then the timer must have already passed
                 * its expiry time and should be processed immediately. */
                xProcessTimerNow = pdTRUE;
10003884:	4785                	li	a5,1
10003886:	fef42623          	sw	a5,-20(s0)
1000388a:	a819                	j	100038a0 <.L67>

1000388c <.L68>:
            }
            else
            {
                vListInsert( pxCurrentTimerList, &( pxTimer->xTimerListItem ) );
1000388c:	1001c7b7          	lui	a5,0x1001c
10003890:	a5c7a703          	lw	a4,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003894:	fdc42783          	lw	a5,-36(s0)
10003898:	0791                	addi	a5,a5,4
1000389a:	85be                	mv	a1,a5
1000389c:	853a                	mv	a0,a4
1000389e:	3e75                	jal	1000345a <vListInsert>

100038a0 <.L67>:
            }
        }

        return xProcessTimerNow;
100038a0:	fec42783          	lw	a5,-20(s0)
    }
100038a4:	853e                	mv	a0,a5
100038a6:	50b2                	lw	ra,44(sp)
100038a8:	5422                	lw	s0,40(sp)
100038aa:	6145                	addi	sp,sp,48
100038ac:	8082                	ret

100038ae <prvProcessReceivedCommands>:
/*-----------------------------------------------------------*/

    static void prvProcessReceivedCommands( void )
    {
100038ae:	7179                	addi	sp,sp,-48
100038b0:	d606                	sw	ra,44(sp)
100038b2:	d422                	sw	s0,40(sp)
100038b4:	1800                	addi	s0,sp,48
        DaemonTaskMessage_t xMessage = { 0 };
100038b6:	fc042a23          	sw	zero,-44(s0)
100038ba:	fc042c23          	sw	zero,-40(s0)
100038be:	fc042e23          	sw	zero,-36(s0)
100038c2:	fe042023          	sw	zero,-32(s0)
        Timer_t * pxTimer;
        BaseType_t xTimerListsWereSwitched;
        TickType_t xTimeNow;

        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
100038c6:	a279                	j	10003a54 <.L71>

100038c8 <.L87>:
        {
            #if ( INCLUDE_xTimerPendFunctionCall == 1 )
            {
                /* Negative commands are pended function calls rather than timer
                 * commands. */
                if( xMessage.xMessageID < ( BaseType_t ) 0 )
100038c8:	fd442783          	lw	a5,-44(s0)
100038cc:	0207d363          	bgez	a5,100038f2 <.L72>

100038d0 <.LBB2>:
                {
                    const CallbackParameters_t * const pxCallback = &( xMessage.u.xCallbackParameters );
100038d0:	fd440793          	addi	a5,s0,-44
100038d4:	0791                	addi	a5,a5,4
100038d6:	fef42623          	sw	a5,-20(s0)
                    /* The timer uses the xCallbackParameters member to request a
                     * callback be executed.  Check the callback is not NULL. */
                    configASSERT( pxCallback );

                    /* Call the function. */
                    pxCallback->pxCallbackFunction( pxCallback->pvParameter1, pxCallback->ulParameter2 );
100038da:	fec42783          	lw	a5,-20(s0)
100038de:	439c                	lw	a5,0(a5)
100038e0:	fec42703          	lw	a4,-20(s0)
100038e4:	4354                	lw	a3,4(a4)
100038e6:	fec42703          	lw	a4,-20(s0)
100038ea:	4718                	lw	a4,8(a4)
100038ec:	85ba                	mv	a1,a4
100038ee:	8536                	mv	a0,a3
100038f0:	9782                	jalr	a5

100038f2 <.L72>:
            }
            #endif /* INCLUDE_xTimerPendFunctionCall */

            /* Commands that are positive are timer commands rather than pended
             * function calls. */
            if( xMessage.xMessageID >= ( BaseType_t ) 0 )
100038f2:	fd442783          	lw	a5,-44(s0)
100038f6:	1407cf63          	bltz	a5,10003a54 <.L71>
            {
                /* The messages uses the xTimerParameters member to work on a
                 * software timer. */
                pxTimer = xMessage.u.xTimerParameters.pxTimer;
100038fa:	fdc42783          	lw	a5,-36(s0)
100038fe:	fef42423          	sw	a5,-24(s0)

                if( pxTimer != NULL )
10003902:	fe842783          	lw	a5,-24(s0)
10003906:	14078763          	beqz	a5,10003a54 <.L71>
                {
                    if( listIS_CONTAINED_WITHIN( NULL, &( pxTimer->xTimerListItem ) ) == pdFALSE )
1000390a:	fe842783          	lw	a5,-24(s0)
1000390e:	4bdc                	lw	a5,20(a5)
10003910:	c791                	beqz	a5,1000391c <.L74>
                    {
                        /* The timer is in a list, remove it. */
                        ( void ) uxListRemove( &( pxTimer->xTimerListItem ) );
10003912:	fe842783          	lw	a5,-24(s0)
10003916:	0791                	addi	a5,a5,4
10003918:	853e                	mv	a0,a5
1000391a:	36dd                	jal	10003500 <uxListRemove>

1000391c <.L74>:
                     *  it must be present in the function call.  prvSampleTimeNow() must be
                     *  called after the message is received from xTimerQueue so there is no
                     *  possibility of a higher priority task adding a message to the message
                     *  queue with a time that is ahead of the timer daemon task (because it
                     *  pre-empted the timer daemon task after the xTimeNow value was set). */
                    xTimeNow = prvSampleTimeNow( &xTimerListsWereSwitched );
1000391c:	fd040793          	addi	a5,s0,-48
10003920:	853e                	mv	a0,a5
10003922:	3569                	jal	100037ac <prvSampleTimeNow>
10003924:	fea42223          	sw	a0,-28(s0)

                    switch( xMessage.xMessageID )
10003928:	fd442783          	lw	a5,-44(s0)
1000392c:	4725                	li	a4,9
1000392e:	12f76063          	bltu	a4,a5,10003a4e <.L88>
10003932:	00279713          	slli	a4,a5,0x2
10003936:	100097b7          	lui	a5,0x10009
1000393a:	62078793          	addi	a5,a5,1568 # 10009620 <.L77>
1000393e:	97ba                	add	a5,a5,a4
10003940:	439c                	lw	a5,0(a5)
10003942:	8782                	jr	a5

10003944 <.L79>:
                        case tmrCOMMAND_START:
                        case tmrCOMMAND_START_FROM_ISR:
                        case tmrCOMMAND_RESET:
                        case tmrCOMMAND_RESET_FROM_ISR:
                            /* Start or restart a timer. */
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
10003944:	fe842783          	lw	a5,-24(s0)
10003948:	0287c783          	lbu	a5,40(a5)
1000394c:	0017e793          	ori	a5,a5,1
10003950:	0ff7f713          	zext.b	a4,a5
10003954:	fe842783          	lw	a5,-24(s0)
10003958:	02e78423          	sb	a4,40(a5)

                            if( prvInsertTimerInActiveList( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow, xMessage.u.xTimerParameters.xMessageValue ) != pdFALSE )
1000395c:	fd842703          	lw	a4,-40(s0)
10003960:	fe842783          	lw	a5,-24(s0)
10003964:	4f9c                	lw	a5,24(a5)
10003966:	97ba                	add	a5,a5,a4
10003968:	fd842703          	lw	a4,-40(s0)
1000396c:	86ba                	mv	a3,a4
1000396e:	fe442603          	lw	a2,-28(s0)
10003972:	85be                	mv	a1,a5
10003974:	fe842503          	lw	a0,-24(s0)
10003978:	3559                	jal	100037fe <prvInsertTimerInActiveList>
1000397a:	87aa                	mv	a5,a0
1000397c:	cbf9                	beqz	a5,10003a52 <.L89>
                            {
                                /* The timer expired before it was added to the active
                                 * timer list.  Process it now. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_AUTORELOAD ) != 0U )
1000397e:	fe842783          	lw	a5,-24(s0)
10003982:	0287c783          	lbu	a5,40(a5)
10003986:	8b91                	andi	a5,a5,4
10003988:	cf91                	beqz	a5,100039a4 <.L82>
                                {
                                    prvReloadTimer( pxTimer, xMessage.u.xTimerParameters.xMessageValue + pxTimer->xTimerPeriodInTicks, xTimeNow );
1000398a:	fd842703          	lw	a4,-40(s0)
1000398e:	fe842783          	lw	a5,-24(s0)
10003992:	4f9c                	lw	a5,24(a5)
10003994:	97ba                	add	a5,a5,a4
10003996:	fe442603          	lw	a2,-28(s0)
1000399a:	85be                	mv	a1,a5
1000399c:	fe842503          	lw	a0,-24(s0)
100039a0:	310d                	jal	100035c2 <prvReloadTimer>
100039a2:	a821                	j	100039ba <.L83>

100039a4 <.L82>:
                                }
                                else
                                {
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100039a4:	fe842783          	lw	a5,-24(s0)
100039a8:	0287c783          	lbu	a5,40(a5)
100039ac:	9bf9                	andi	a5,a5,-2
100039ae:	0ff7f713          	zext.b	a4,a5
100039b2:	fe842783          	lw	a5,-24(s0)
100039b6:	02e78423          	sb	a4,40(a5)

100039ba <.L83>:
                                }

                                /* Call the timer callback. */
                                traceTIMER_EXPIRED( pxTimer );
                                pxTimer->pxCallbackFunction( ( TimerHandle_t ) pxTimer );
100039ba:	fe842783          	lw	a5,-24(s0)
100039be:	539c                	lw	a5,32(a5)
100039c0:	fe842503          	lw	a0,-24(s0)
100039c4:	9782                	jalr	a5
                            else
                            {
                                mtCOVERAGE_TEST_MARKER();
                            }

                            break;
100039c6:	a071                	j	10003a52 <.L89>

100039c8 <.L78>:

                        case tmrCOMMAND_STOP:
                        case tmrCOMMAND_STOP_FROM_ISR:
                            /* The timer has already been removed from the active list. */
                            pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
100039c8:	fe842783          	lw	a5,-24(s0)
100039cc:	0287c783          	lbu	a5,40(a5)
100039d0:	9bf9                	andi	a5,a5,-2
100039d2:	0ff7f713          	zext.b	a4,a5
100039d6:	fe842783          	lw	a5,-24(s0)
100039da:	02e78423          	sb	a4,40(a5)
                            break;
100039de:	a89d                	j	10003a54 <.L71>

100039e0 <.L76>:

                        case tmrCOMMAND_CHANGE_PERIOD:
                        case tmrCOMMAND_CHANGE_PERIOD_FROM_ISR:
                            pxTimer->ucStatus |= ( uint8_t ) tmrSTATUS_IS_ACTIVE;
100039e0:	fe842783          	lw	a5,-24(s0)
100039e4:	0287c783          	lbu	a5,40(a5)
100039e8:	0017e793          	ori	a5,a5,1
100039ec:	0ff7f713          	zext.b	a4,a5
100039f0:	fe842783          	lw	a5,-24(s0)
100039f4:	02e78423          	sb	a4,40(a5)
                            pxTimer->xTimerPeriodInTicks = xMessage.u.xTimerParameters.xMessageValue;
100039f8:	fd842703          	lw	a4,-40(s0)
100039fc:	fe842783          	lw	a5,-24(s0)
10003a00:	cf98                	sw	a4,24(a5)
                             * be longer or shorter than the old one.  The command time is
                             * therefore set to the current time, and as the period cannot
                             * be zero the next expiry time can only be in the future,
                             * meaning (unlike for the xTimerStart() case above) there is
                             * no fail case that needs to be handled here. */
                            ( void ) prvInsertTimerInActiveList( pxTimer, ( xTimeNow + pxTimer->xTimerPeriodInTicks ), xTimeNow, xTimeNow );
10003a02:	fe842783          	lw	a5,-24(s0)
10003a06:	4f98                	lw	a4,24(a5)
10003a08:	fe442783          	lw	a5,-28(s0)
10003a0c:	97ba                	add	a5,a5,a4
10003a0e:	fe442683          	lw	a3,-28(s0)
10003a12:	fe442603          	lw	a2,-28(s0)
10003a16:	85be                	mv	a1,a5
10003a18:	fe842503          	lw	a0,-24(s0)
10003a1c:	33cd                	jal	100037fe <prvInsertTimerInActiveList>
                            break;
10003a1e:	a81d                	j	10003a54 <.L71>

10003a20 <.L80>:
                            #if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )
                            {
                                /* The timer has already been removed from the active list,
                                 * just free up the memory if the memory was dynamically
                                 * allocated. */
                                if( ( pxTimer->ucStatus & tmrSTATUS_IS_STATICALLY_ALLOCATED ) == ( uint8_t ) 0 )
10003a20:	fe842783          	lw	a5,-24(s0)
10003a24:	0287c783          	lbu	a5,40(a5)
10003a28:	8b89                	andi	a5,a5,2
10003a2a:	e791                	bnez	a5,10003a36 <.L85>
                                {
                                    vPortFree( pxTimer );
10003a2c:	fe842503          	lw	a0,-24(s0)
10003a30:	90afe0ef          	jal	10001b3a <vPortFree>
                                 * no need to free the memory - just mark the timer as
                                 * "not active". */
                                pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
                            }
                            #endif /* configSUPPORT_DYNAMIC_ALLOCATION */
                            break;
10003a34:	a005                	j	10003a54 <.L71>

10003a36 <.L85>:
                                    pxTimer->ucStatus &= ( ( uint8_t ) ~tmrSTATUS_IS_ACTIVE );
10003a36:	fe842783          	lw	a5,-24(s0)
10003a3a:	0287c783          	lbu	a5,40(a5)
10003a3e:	9bf9                	andi	a5,a5,-2
10003a40:	0ff7f713          	zext.b	a4,a5
10003a44:	fe842783          	lw	a5,-24(s0)
10003a48:	02e78423          	sb	a4,40(a5)
                            break;
10003a4c:	a021                	j	10003a54 <.L71>

10003a4e <.L88>:

                        default:
                            /* Don't expect to get here. */
                            break;
10003a4e:	0001                	nop
10003a50:	a011                	j	10003a54 <.L71>

10003a52 <.L89>:
                            break;
10003a52:	0001                	nop

10003a54 <.L71>:
        while( xQueueReceive( xTimerQueue, &xMessage, tmrNO_DELAY ) != pdFAIL )
10003a54:	1001c7b7          	lui	a5,0x1001c
10003a58:	a647a783          	lw	a5,-1436(a5) # 1001ba64 <xTimerQueue>
10003a5c:	fd440713          	addi	a4,s0,-44
10003a60:	4601                	li	a2,0
10003a62:	85ba                	mv	a1,a4
10003a64:	853e                	mv	a0,a5
10003a66:	2651                	jal	10003dea <xQueueReceive>
10003a68:	87aa                	mv	a5,a0
10003a6a:	e4079fe3          	bnez	a5,100038c8 <.L87>
                {
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
    }
10003a6e:	0001                	nop
10003a70:	0001                	nop
10003a72:	50b2                	lw	ra,44(sp)
10003a74:	5422                	lw	s0,40(sp)
10003a76:	6145                	addi	sp,sp,48
10003a78:	8082                	ret

10003a7a <prvSwitchTimerLists>:
/*-----------------------------------------------------------*/

    static void prvSwitchTimerLists( void )
    {
10003a7a:	1101                	addi	sp,sp,-32
10003a7c:	ce06                	sw	ra,28(sp)
10003a7e:	cc22                	sw	s0,24(sp)
10003a80:	1000                	addi	s0,sp,32

        /* The tick count has overflowed.  The timer lists must be switched.
         * If there are any timers still referenced from the current timer list
         * then they must have expired and should be processed before the lists
         * are switched. */
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10003a82:	a829                	j	10003a9c <.L91>

10003a84 <.L92>:
        {
            xNextExpireTime = listGET_ITEM_VALUE_OF_HEAD_ENTRY( pxCurrentTimerList );
10003a84:	1001c7b7          	lui	a5,0x1001c
10003a88:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003a8c:	47dc                	lw	a5,12(a5)
10003a8e:	439c                	lw	a5,0(a5)
10003a90:	fef42423          	sw	a5,-24(s0)

            /* Process the expired timer.  For auto-reload timers, be careful to
             * process only expirations that occur on the current list.  Further
             * expirations must wait until after the lists are switched. */
            prvProcessExpiredTimer( xNextExpireTime, tmrMAX_TIME_BEFORE_OVERFLOW );
10003a94:	55fd                	li	a1,-1
10003a96:	fe842503          	lw	a0,-24(s0)
10003a9a:	3659                	jal	10003620 <prvProcessExpiredTimer>

10003a9c <.L91>:
        while( listLIST_IS_EMPTY( pxCurrentTimerList ) == pdFALSE )
10003a9c:	1001c7b7          	lui	a5,0x1001c
10003aa0:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003aa4:	439c                	lw	a5,0(a5)
10003aa6:	fff9                	bnez	a5,10003a84 <.L92>
        }

        pxTemp = pxCurrentTimerList;
10003aa8:	1001c7b7          	lui	a5,0x1001c
10003aac:	a5c7a783          	lw	a5,-1444(a5) # 1001ba5c <pxCurrentTimerList>
10003ab0:	fef42623          	sw	a5,-20(s0)
        pxCurrentTimerList = pxOverflowTimerList;
10003ab4:	1001c7b7          	lui	a5,0x1001c
10003ab8:	a607a703          	lw	a4,-1440(a5) # 1001ba60 <pxOverflowTimerList>
10003abc:	1001c7b7          	lui	a5,0x1001c
10003ac0:	a4e7ae23          	sw	a4,-1444(a5) # 1001ba5c <pxCurrentTimerList>
        pxOverflowTimerList = pxTemp;
10003ac4:	1001c7b7          	lui	a5,0x1001c
10003ac8:	fec42703          	lw	a4,-20(s0)
10003acc:	a6e7a023          	sw	a4,-1440(a5) # 1001ba60 <pxOverflowTimerList>
    }
10003ad0:	0001                	nop
10003ad2:	40f2                	lw	ra,28(sp)
10003ad4:	4462                	lw	s0,24(sp)
10003ad6:	6105                	addi	sp,sp,32
10003ad8:	8082                	ret

10003ada <prvCheckForValidListAndQueue>:
/*-----------------------------------------------------------*/

    static void prvCheckForValidListAndQueue( void )
    {
10003ada:	1141                	addi	sp,sp,-16
10003adc:	c606                	sw	ra,12(sp)
10003ade:	c422                	sw	s0,8(sp)
10003ae0:	0800                	addi	s0,sp,16
        /* Check that the list from which active timers are referenced, and the
         * queue used to communicate with the timer service, have been
         * initialised. */
        taskENTER_CRITICAL();
10003ae2:	30047073          	csrci	mstatus,8
10003ae6:	1000c7b7          	lui	a5,0x1000c
10003aea:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003aee:	00178713          	addi	a4,a5,1
10003af2:	1000c7b7          	lui	a5,0x1000c
10003af6:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
        {
            if( xTimerQueue == NULL )
10003afa:	1001c7b7          	lui	a5,0x1001c
10003afe:	a647a783          	lw	a5,-1436(a5) # 1001ba64 <xTimerQueue>
10003b02:	e3bd                	bnez	a5,10003b68 <.L94>
            {
                vListInitialise( &xActiveTimerList1 );
10003b04:	1001c7b7          	lui	a5,0x1001c
10003b08:	a3478513          	addi	a0,a5,-1484 # 1001ba34 <xActiveTimerList1>
10003b0c:	389d                	jal	10003382 <vListInitialise>
                vListInitialise( &xActiveTimerList2 );
10003b0e:	1001c7b7          	lui	a5,0x1001c
10003b12:	a4878513          	addi	a0,a5,-1464 # 1001ba48 <xActiveTimerList2>
10003b16:	30b5                	jal	10003382 <vListInitialise>
                pxCurrentTimerList = &xActiveTimerList1;
10003b18:	1001c7b7          	lui	a5,0x1001c
10003b1c:	1001c737          	lui	a4,0x1001c
10003b20:	a3470713          	addi	a4,a4,-1484 # 1001ba34 <xActiveTimerList1>
10003b24:	a4e7ae23          	sw	a4,-1444(a5) # 1001ba5c <pxCurrentTimerList>
                pxOverflowTimerList = &xActiveTimerList2;
10003b28:	1001c7b7          	lui	a5,0x1001c
10003b2c:	1001c737          	lui	a4,0x1001c
10003b30:	a4870713          	addi	a4,a4,-1464 # 1001ba48 <xActiveTimerList2>
10003b34:	a6e7a023          	sw	a4,-1440(a5) # 1001ba60 <pxOverflowTimerList>

                    xTimerQueue = xQueueCreateStatic( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ), &( ucStaticTimerQueueStorage[ 0 ] ), &xStaticTimerQueue );
                }
                #else
                {
                    xTimerQueue = xQueueCreate( ( UBaseType_t ) configTIMER_QUEUE_LENGTH, ( UBaseType_t ) sizeof( DaemonTaskMessage_t ) );
10003b38:	4601                	li	a2,0
10003b3a:	45c1                	li	a1,16
10003b3c:	4519                	li	a0,6
10003b3e:	2a51                	jal	10003cd2 <xQueueGenericCreate>
10003b40:	872a                	mv	a4,a0
10003b42:	1001c7b7          	lui	a5,0x1001c
10003b46:	a6e7a223          	sw	a4,-1436(a5) # 1001ba64 <xTimerQueue>
                }
                #endif /* if ( configSUPPORT_STATIC_ALLOCATION == 1 ) */

                #if ( configQUEUE_REGISTRY_SIZE > 0 )
                {
                    if( xTimerQueue != NULL )
10003b4a:	1001c7b7          	lui	a5,0x1001c
10003b4e:	a647a783          	lw	a5,-1436(a5) # 1001ba64 <xTimerQueue>
10003b52:	cb99                	beqz	a5,10003b68 <.L94>
                    {
                        vQueueAddToRegistry( xTimerQueue, "TmrQ" );
10003b54:	1001c7b7          	lui	a5,0x1001c
10003b58:	a647a703          	lw	a4,-1436(a5) # 1001ba64 <xTimerQueue>
10003b5c:	100097b7          	lui	a5,0x10009
10003b60:	61878593          	addi	a1,a5,1560 # 10009618 <.LC1>
10003b64:	853a                	mv	a0,a4
10003b66:	2d85                	jal	100041d6 <vQueueAddToRegistry>

10003b68 <.L94>:
            else
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
        taskEXIT_CRITICAL();
10003b68:	1000c7b7          	lui	a5,0x1000c
10003b6c:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003b70:	fff78713          	addi	a4,a5,-1
10003b74:	1000c7b7          	lui	a5,0x1000c
10003b78:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003b7c:	1000c7b7          	lui	a5,0x1000c
10003b80:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003b84:	e399                	bnez	a5,10003b8a <.L96>
10003b86:	30046073          	csrsi	mstatus,8

10003b8a <.L96>:
    }
10003b8a:	0001                	nop
10003b8c:	40b2                	lw	ra,12(sp)
10003b8e:	4422                	lw	s0,8(sp)
10003b90:	0141                	addi	sp,sp,16
10003b92:	8082                	ret

10003b94 <xQueueGenericReset>:
    } while( 0 )
/*-----------------------------------------------------------*/

BaseType_t xQueueGenericReset( QueueHandle_t xQueue,
                               BaseType_t xNewQueue )
{
10003b94:	7179                	addi	sp,sp,-48
10003b96:	d606                	sw	ra,44(sp)
10003b98:	d422                	sw	s0,40(sp)
10003b9a:	1800                	addi	s0,sp,48
10003b9c:	fca42e23          	sw	a0,-36(s0)
10003ba0:	fcb42c23          	sw	a1,-40(s0)
    BaseType_t xReturn = pdPASS;
10003ba4:	4785                	li	a5,1
10003ba6:	fef42623          	sw	a5,-20(s0)
    Queue_t * const pxQueue = xQueue;
10003baa:	fdc42783          	lw	a5,-36(s0)
10003bae:	fef42423          	sw	a5,-24(s0)

    traceENTER_xQueueGenericReset( xQueue, xNewQueue );

    configASSERT( pxQueue );

    if( ( pxQueue != NULL ) &&
10003bb2:	fe842783          	lw	a5,-24(s0)
10003bb6:	10078563          	beqz	a5,10003cc0 <.L2>
        ( pxQueue->uxLength >= 1U ) &&
10003bba:	fe842783          	lw	a5,-24(s0)
10003bbe:	5fdc                	lw	a5,60(a5)
    if( ( pxQueue != NULL ) &&
10003bc0:	10078063          	beqz	a5,10003cc0 <.L2>
        /* Check for multiplication overflow. */
        ( ( SIZE_MAX / pxQueue->uxLength ) >= pxQueue->uxItemSize ) )
10003bc4:	fe842783          	lw	a5,-24(s0)
10003bc8:	43b8                	lw	a4,64(a5)
10003bca:	fe842783          	lw	a5,-24(s0)
10003bce:	5fdc                	lw	a5,60(a5)
10003bd0:	4681                	li	a3,0
10003bd2:	02f737b3          	mulhu	a5,a4,a5
10003bd6:	c391                	beqz	a5,10003bda <.L3>
10003bd8:	4685                	li	a3,1

10003bda <.L3>:
10003bda:	87b6                	mv	a5,a3
        ( pxQueue->uxLength >= 1U ) &&
10003bdc:	e3f5                	bnez	a5,10003cc0 <.L2>
    {
        taskENTER_CRITICAL();
10003bde:	30047073          	csrci	mstatus,8
10003be2:	1000c7b7          	lui	a5,0x1000c
10003be6:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003bea:	00178713          	addi	a4,a5,1
10003bee:	1000c7b7          	lui	a5,0x1000c
10003bf2:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
        {
            pxQueue->u.xQueue.pcTail = pxQueue->pcHead + ( pxQueue->uxLength * pxQueue->uxItemSize );
10003bf6:	fe842783          	lw	a5,-24(s0)
10003bfa:	4398                	lw	a4,0(a5)
10003bfc:	fe842783          	lw	a5,-24(s0)
10003c00:	5fd4                	lw	a3,60(a5)
10003c02:	fe842783          	lw	a5,-24(s0)
10003c06:	43bc                	lw	a5,64(a5)
10003c08:	02f687b3          	mul	a5,a3,a5
10003c0c:	973e                	add	a4,a4,a5
10003c0e:	fe842783          	lw	a5,-24(s0)
10003c12:	c798                	sw	a4,8(a5)
            pxQueue->uxMessagesWaiting = ( UBaseType_t ) 0U;
10003c14:	fe842783          	lw	a5,-24(s0)
10003c18:	0207ac23          	sw	zero,56(a5)
            pxQueue->pcWriteTo = pxQueue->pcHead;
10003c1c:	fe842783          	lw	a5,-24(s0)
10003c20:	4398                	lw	a4,0(a5)
10003c22:	fe842783          	lw	a5,-24(s0)
10003c26:	c3d8                	sw	a4,4(a5)
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead + ( ( pxQueue->uxLength - 1U ) * pxQueue->uxItemSize );
10003c28:	fe842783          	lw	a5,-24(s0)
10003c2c:	4398                	lw	a4,0(a5)
10003c2e:	fe842783          	lw	a5,-24(s0)
10003c32:	5fdc                	lw	a5,60(a5)
10003c34:	fff78693          	addi	a3,a5,-1
10003c38:	fe842783          	lw	a5,-24(s0)
10003c3c:	43bc                	lw	a5,64(a5)
10003c3e:	02f687b3          	mul	a5,a3,a5
10003c42:	973e                	add	a4,a4,a5
10003c44:	fe842783          	lw	a5,-24(s0)
10003c48:	c7d8                	sw	a4,12(a5)
            pxQueue->cRxLock = queueUNLOCKED;
10003c4a:	fe842783          	lw	a5,-24(s0)
10003c4e:	577d                	li	a4,-1
10003c50:	04e78223          	sb	a4,68(a5)
            pxQueue->cTxLock = queueUNLOCKED;
10003c54:	fe842783          	lw	a5,-24(s0)
10003c58:	577d                	li	a4,-1
10003c5a:	04e782a3          	sb	a4,69(a5)

            if( xNewQueue == pdFALSE )
10003c5e:	fd842783          	lw	a5,-40(s0)
10003c62:	e385                	bnez	a5,10003c82 <.L5>
                /* If there are tasks blocked waiting to read from the queue, then
                 * the tasks will remain blocked as after this function exits the queue
                 * will still be empty.  If there are tasks blocked waiting to write to
                 * the queue, then one should be unblocked as after this function exits
                 * it will be possible to write to it. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10003c64:	fe842783          	lw	a5,-24(s0)
10003c68:	4b9c                	lw	a5,16(a5)
10003c6a:	cb8d                	beqz	a5,10003c9c <.L6>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10003c6c:	fe842783          	lw	a5,-24(s0)
10003c70:	07c1                	addi	a5,a5,16
10003c72:	853e                	mv	a0,a5
10003c74:	822ff0ef          	jal	10002c96 <xTaskRemoveFromEventList>
10003c78:	87aa                	mv	a5,a0
10003c7a:	c38d                	beqz	a5,10003c9c <.L6>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10003c7c:	00000073          	ecall
10003c80:	a831                	j	10003c9c <.L6>

10003c82 <.L5>:
                }
            }
            else
            {
                /* Ensure the event queues start in the correct state. */
                vListInitialise( &( pxQueue->xTasksWaitingToSend ) );
10003c82:	fe842783          	lw	a5,-24(s0)
10003c86:	07c1                	addi	a5,a5,16
10003c88:	853e                	mv	a0,a5
10003c8a:	ef8ff0ef          	jal	10003382 <vListInitialise>
                vListInitialise( &( pxQueue->xTasksWaitingToReceive ) );
10003c8e:	fe842783          	lw	a5,-24(s0)
10003c92:	02478793          	addi	a5,a5,36
10003c96:	853e                	mv	a0,a5
10003c98:	eeaff0ef          	jal	10003382 <vListInitialise>

10003c9c <.L6>:
            }
        }
        taskEXIT_CRITICAL();
10003c9c:	1000c7b7          	lui	a5,0x1000c
10003ca0:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003ca4:	fff78713          	addi	a4,a5,-1
10003ca8:	1000c7b7          	lui	a5,0x1000c
10003cac:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003cb0:	1000c7b7          	lui	a5,0x1000c
10003cb4:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003cb8:	e791                	bnez	a5,10003cc4 <.L8>
10003cba:	30046073          	csrsi	mstatus,8
10003cbe:	a019                	j	10003cc4 <.L8>

10003cc0 <.L2>:
    }
    else
    {
        xReturn = pdFAIL;
10003cc0:	fe042623          	sw	zero,-20(s0)

10003cc4 <.L8>:

    /* A value is returned for calling semantic consistency with previous
     * versions. */
    traceRETURN_xQueueGenericReset( xReturn );

    return xReturn;
10003cc4:	fec42783          	lw	a5,-20(s0)
}
10003cc8:	853e                	mv	a0,a5
10003cca:	50b2                	lw	ra,44(sp)
10003ccc:	5422                	lw	s0,40(sp)
10003cce:	6145                	addi	sp,sp,48
10003cd0:	8082                	ret

10003cd2 <xQueueGenericCreate>:
#if ( configSUPPORT_DYNAMIC_ALLOCATION == 1 )

    QueueHandle_t xQueueGenericCreate( const UBaseType_t uxQueueLength,
                                       const UBaseType_t uxItemSize,
                                       const uint8_t ucQueueType )
    {
10003cd2:	7179                	addi	sp,sp,-48
10003cd4:	d606                	sw	ra,44(sp)
10003cd6:	d422                	sw	s0,40(sp)
10003cd8:	1800                	addi	s0,sp,48
10003cda:	fca42e23          	sw	a0,-36(s0)
10003cde:	fcb42c23          	sw	a1,-40(s0)
10003ce2:	87b2                	mv	a5,a2
10003ce4:	fcf40ba3          	sb	a5,-41(s0)
        Queue_t * pxNewQueue = NULL;
10003ce8:	fe042623          	sw	zero,-20(s0)
        size_t xQueueSizeInBytes;
        uint8_t * pucQueueStorage;

        traceENTER_xQueueGenericCreate( uxQueueLength, uxItemSize, ucQueueType );

        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
10003cec:	fdc42783          	lw	a5,-36(s0)
10003cf0:	c3c1                	beqz	a5,10003d70 <.L11>
            /* Check for multiplication overflow. */
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
10003cf2:	4681                	li	a3,0
10003cf4:	fd842703          	lw	a4,-40(s0)
10003cf8:	fdc42783          	lw	a5,-36(s0)
10003cfc:	02f737b3          	mulhu	a5,a4,a5
10003d00:	c391                	beqz	a5,10003d04 <.L12>
10003d02:	4685                	li	a3,1

10003d04 <.L12>:
10003d04:	87b6                	mv	a5,a3
        if( ( uxQueueLength > ( UBaseType_t ) 0 ) &&
10003d06:	e7ad                	bnez	a5,10003d70 <.L11>
            /* Check for addition overflow. */
            /* MISRA Ref 14.3.1 [Configuration dependent invariant] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-143. */
            /* coverity[misra_c_2012_rule_14_3_violation] */
            ( ( SIZE_MAX - sizeof( Queue_t ) ) >= ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize ) ) )
10003d08:	fdc42703          	lw	a4,-36(s0)
10003d0c:	fd842783          	lw	a5,-40(s0)
10003d10:	02f70733          	mul	a4,a4,a5
            ( ( SIZE_MAX / uxQueueLength ) >= uxItemSize ) &&
10003d14:	faf00793          	li	a5,-81
10003d18:	04e7ec63          	bltu	a5,a4,10003d70 <.L11>
        {
            /* Allocate enough space to hold the maximum number of items that
             * can be in the queue at any time.  It is valid for uxItemSize to be
             * zero in the case the queue is used as a semaphore. */
            xQueueSizeInBytes = ( size_t ) ( ( size_t ) uxQueueLength * ( size_t ) uxItemSize );
10003d1c:	fdc42703          	lw	a4,-36(s0)
10003d20:	fd842783          	lw	a5,-40(s0)
10003d24:	02f707b3          	mul	a5,a4,a5
10003d28:	fef42423          	sw	a5,-24(s0)

            /* MISRA Ref 11.5.1 [Malloc memory assignment] */
            /* More details at: https://github.com/FreeRTOS/FreeRTOS-Kernel/blob/main/MISRA.md#rule-115 */
            /* coverity[misra_c_2012_rule_11_5_violation] */
            pxNewQueue = ( Queue_t * ) pvPortMalloc( sizeof( Queue_t ) + xQueueSizeInBytes );
10003d2c:	fe842783          	lw	a5,-24(s0)
10003d30:	05078793          	addi	a5,a5,80
10003d34:	853e                	mv	a0,a5
10003d36:	c0dfd0ef          	jal	10001942 <pvPortMalloc>
10003d3a:	fea42623          	sw	a0,-20(s0)

            if( pxNewQueue != NULL )
10003d3e:	fec42783          	lw	a5,-20(s0)
10003d42:	c79d                	beqz	a5,10003d70 <.L11>
            {
                /* Jump past the queue structure to find the location of the queue
                 * storage area. */
                pucQueueStorage = ( uint8_t * ) pxNewQueue;
10003d44:	fec42783          	lw	a5,-20(s0)
10003d48:	fef42223          	sw	a5,-28(s0)
                pucQueueStorage += sizeof( Queue_t );
10003d4c:	fe442783          	lw	a5,-28(s0)
10003d50:	05078793          	addi	a5,a5,80
10003d54:	fef42223          	sw	a5,-28(s0)
                     * deleted. */
                    pxNewQueue->ucStaticallyAllocated = pdFALSE;
                }
                #endif /* configSUPPORT_STATIC_ALLOCATION */

                prvInitialiseNewQueue( uxQueueLength, uxItemSize, pucQueueStorage, ucQueueType, pxNewQueue );
10003d58:	fd744783          	lbu	a5,-41(s0)
10003d5c:	fec42703          	lw	a4,-20(s0)
10003d60:	86be                	mv	a3,a5
10003d62:	fe442603          	lw	a2,-28(s0)
10003d66:	fd842583          	lw	a1,-40(s0)
10003d6a:	fdc42503          	lw	a0,-36(s0)
10003d6e:	2801                	jal	10003d7e <prvInitialiseNewQueue>

10003d70 <.L11>:
            mtCOVERAGE_TEST_MARKER();
        }

        traceRETURN_xQueueGenericCreate( pxNewQueue );

        return pxNewQueue;
10003d70:	fec42783          	lw	a5,-20(s0)
    }
10003d74:	853e                	mv	a0,a5
10003d76:	50b2                	lw	ra,44(sp)
10003d78:	5422                	lw	s0,40(sp)
10003d7a:	6145                	addi	sp,sp,48
10003d7c:	8082                	ret

10003d7e <prvInitialiseNewQueue>:
static void prvInitialiseNewQueue( const UBaseType_t uxQueueLength,
                                   const UBaseType_t uxItemSize,
                                   uint8_t * pucQueueStorage,
                                   const uint8_t ucQueueType,
                                   Queue_t * pxNewQueue )
{
10003d7e:	7179                	addi	sp,sp,-48
10003d80:	d606                	sw	ra,44(sp)
10003d82:	d422                	sw	s0,40(sp)
10003d84:	1800                	addi	s0,sp,48
10003d86:	fea42623          	sw	a0,-20(s0)
10003d8a:	feb42423          	sw	a1,-24(s0)
10003d8e:	fec42223          	sw	a2,-28(s0)
10003d92:	87b6                	mv	a5,a3
10003d94:	fce42e23          	sw	a4,-36(s0)
10003d98:	fef401a3          	sb	a5,-29(s0)
    /* Remove compiler warnings about unused parameters should
     * configUSE_TRACE_FACILITY not be set to 1. */
    ( void ) ucQueueType;

    if( uxItemSize == ( UBaseType_t ) 0 )
10003d9c:	fe842783          	lw	a5,-24(s0)
10003da0:	e799                	bnez	a5,10003dae <.L16>
    {
        /* No RAM was allocated for the queue storage area, but PC head cannot
         * be set to NULL because NULL is used as a key to say the queue is used as
         * a mutex.  Therefore just set pcHead to point to the queue as a benign
         * value that is known to be within the memory map. */
        pxNewQueue->pcHead = ( int8_t * ) pxNewQueue;
10003da2:	fdc42783          	lw	a5,-36(s0)
10003da6:	fdc42703          	lw	a4,-36(s0)
10003daa:	c398                	sw	a4,0(a5)
10003dac:	a031                	j	10003db8 <.L17>

10003dae <.L16>:
    }
    else
    {
        /* Set the head to the start of the queue storage area. */
        pxNewQueue->pcHead = ( int8_t * ) pucQueueStorage;
10003dae:	fdc42783          	lw	a5,-36(s0)
10003db2:	fe442703          	lw	a4,-28(s0)
10003db6:	c398                	sw	a4,0(a5)

10003db8 <.L17>:
    }

    /* Initialise the queue members as described where the queue type is
     * defined. */
    pxNewQueue->uxLength = uxQueueLength;
10003db8:	fdc42783          	lw	a5,-36(s0)
10003dbc:	fec42703          	lw	a4,-20(s0)
10003dc0:	dfd8                	sw	a4,60(a5)
    pxNewQueue->uxItemSize = uxItemSize;
10003dc2:	fdc42783          	lw	a5,-36(s0)
10003dc6:	fe842703          	lw	a4,-24(s0)
10003dca:	c3b8                	sw	a4,64(a5)
    ( void ) xQueueGenericReset( pxNewQueue, pdTRUE );
10003dcc:	4585                	li	a1,1
10003dce:	fdc42503          	lw	a0,-36(s0)
10003dd2:	33c9                	jal	10003b94 <xQueueGenericReset>

    #if ( configUSE_TRACE_FACILITY == 1 )
    {
        pxNewQueue->ucQueueType = ucQueueType;
10003dd4:	fdc42783          	lw	a5,-36(s0)
10003dd8:	fe344703          	lbu	a4,-29(s0)
10003ddc:	04e78623          	sb	a4,76(a5)
        pxNewQueue->pxQueueSetContainer = NULL;
    }
    #endif /* configUSE_QUEUE_SETS */

    traceQUEUE_CREATE( pxNewQueue );
}
10003de0:	0001                	nop
10003de2:	50b2                	lw	ra,44(sp)
10003de4:	5422                	lw	s0,40(sp)
10003de6:	6145                	addi	sp,sp,48
10003de8:	8082                	ret

10003dea <xQueueReceive>:
/*-----------------------------------------------------------*/

BaseType_t xQueueReceive( QueueHandle_t xQueue,
                          void * const pvBuffer,
                          TickType_t xTicksToWait )
{
10003dea:	7139                	addi	sp,sp,-64
10003dec:	de06                	sw	ra,60(sp)
10003dee:	dc22                	sw	s0,56(sp)
10003df0:	0080                	addi	s0,sp,64
10003df2:	fca42623          	sw	a0,-52(s0)
10003df6:	fcb42423          	sw	a1,-56(s0)
10003dfa:	fcc42223          	sw	a2,-60(s0)
    BaseType_t xEntryTimeSet = pdFALSE;
10003dfe:	fe042623          	sw	zero,-20(s0)
    TimeOut_t xTimeOut;
    Queue_t * const pxQueue = xQueue;
10003e02:	fcc42783          	lw	a5,-52(s0)
10003e06:	fef42423          	sw	a5,-24(s0)

10003e0a <.L91>:
    }
    #endif

    for( ; ; )
    {
        taskENTER_CRITICAL();
10003e0a:	30047073          	csrci	mstatus,8
10003e0e:	1000c7b7          	lui	a5,0x1000c
10003e12:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003e16:	00178713          	addi	a4,a5,1
10003e1a:	1000c7b7          	lui	a5,0x1000c
10003e1e:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>

10003e22 <.LBB7>:
        {
            const UBaseType_t uxMessagesWaiting = pxQueue->uxMessagesWaiting;
10003e22:	fe842783          	lw	a5,-24(s0)
10003e26:	5f9c                	lw	a5,56(a5)
10003e28:	fef42223          	sw	a5,-28(s0)

            /* Is there data in the queue now?  To be running the calling task
             * must be the highest priority task wanting to access the queue. */
            if( uxMessagesWaiting > ( UBaseType_t ) 0 )
10003e2c:	fe442783          	lw	a5,-28(s0)
10003e30:	cfb1                	beqz	a5,10003e8c <.L77>
            {
                /* Data available, remove one item. */
                prvCopyDataFromQueue( pxQueue, pvBuffer );
10003e32:	fc842583          	lw	a1,-56(s0)
10003e36:	fe842503          	lw	a0,-24(s0)
10003e3a:	224d                	jal	10003fdc <prvCopyDataFromQueue>
                traceQUEUE_RECEIVE( pxQueue );
                pxQueue->uxMessagesWaiting = ( UBaseType_t ) ( uxMessagesWaiting - ( UBaseType_t ) 1 );
10003e3c:	fe442783          	lw	a5,-28(s0)
10003e40:	fff78713          	addi	a4,a5,-1
10003e44:	fe842783          	lw	a5,-24(s0)
10003e48:	df98                	sw	a4,56(a5)

                /* There is now space in the queue, were any tasks waiting to
                 * post to the queue?  If so, unblock the highest priority waiting
                 * task. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10003e4a:	fe842783          	lw	a5,-24(s0)
10003e4e:	4b9c                	lw	a5,16(a5)
10003e50:	cb99                	beqz	a5,10003e66 <.L78>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
10003e52:	fe842783          	lw	a5,-24(s0)
10003e56:	07c1                	addi	a5,a5,16
10003e58:	853e                	mv	a0,a5
10003e5a:	e3dfe0ef          	jal	10002c96 <xTaskRemoveFromEventList>
10003e5e:	87aa                	mv	a5,a0
10003e60:	c399                	beqz	a5,10003e66 <.L78>
                    {
                        queueYIELD_IF_USING_PREEMPTION();
10003e62:	00000073          	ecall

10003e66 <.L78>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                taskEXIT_CRITICAL();
10003e66:	1000c7b7          	lui	a5,0x1000c
10003e6a:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003e6e:	fff78713          	addi	a4,a5,-1
10003e72:	1000c7b7          	lui	a5,0x1000c
10003e76:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003e7a:	1000c7b7          	lui	a5,0x1000c
10003e7e:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003e82:	e399                	bnez	a5,10003e88 <.L79>
10003e84:	30046073          	csrsi	mstatus,8

10003e88 <.L79>:

                traceRETURN_xQueueReceive( pdPASS );

                return pdPASS;
10003e88:	4785                	li	a5,1
10003e8a:	a2a1                	j	10003fd2 <.L92>

10003e8c <.L77>:
            }
            else
            {
                if( xTicksToWait == ( TickType_t ) 0 )
10003e8c:	fc442783          	lw	a5,-60(s0)
10003e90:	e785                	bnez	a5,10003eb8 <.L81>
                {
                    /* The queue was empty and no block time is specified (or
                     * the block time has expired) so leave now. */
                    taskEXIT_CRITICAL();
10003e92:	1000c7b7          	lui	a5,0x1000c
10003e96:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003e9a:	fff78713          	addi	a4,a5,-1
10003e9e:	1000c7b7          	lui	a5,0x1000c
10003ea2:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003ea6:	1000c7b7          	lui	a5,0x1000c
10003eaa:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003eae:	e399                	bnez	a5,10003eb4 <.L82>
10003eb0:	30046073          	csrsi	mstatus,8

10003eb4 <.L82>:

                    traceQUEUE_RECEIVE_FAILED( pxQueue );
                    traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                    return errQUEUE_EMPTY;
10003eb4:	4781                	li	a5,0
10003eb6:	aa31                	j	10003fd2 <.L92>

10003eb8 <.L81>:
                }
                else if( xEntryTimeSet == pdFALSE )
10003eb8:	fec42783          	lw	a5,-20(s0)
10003ebc:	eb89                	bnez	a5,10003ece <.L83>
                {
                    /* The queue was empty and a block time was specified so
                     * configure the timeout structure. */
                    vTaskInternalSetTimeOutState( &xTimeOut );
10003ebe:	fdc40793          	addi	a5,s0,-36
10003ec2:	853e                	mv	a0,a5
10003ec4:	80eff0ef          	jal	10002ed2 <vTaskInternalSetTimeOutState>
                    xEntryTimeSet = pdTRUE;
10003ec8:	4785                	li	a5,1
10003eca:	fef42623          	sw	a5,-20(s0)

10003ece <.L83>:
                    /* Entry time was already set. */
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }
        taskEXIT_CRITICAL();
10003ece:	1000c7b7          	lui	a5,0x1000c
10003ed2:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003ed6:	fff78713          	addi	a4,a5,-1
10003eda:	1000c7b7          	lui	a5,0x1000c
10003ede:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003ee2:	1000c7b7          	lui	a5,0x1000c
10003ee6:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003eea:	e399                	bnez	a5,10003ef0 <.L84>
10003eec:	30046073          	csrsi	mstatus,8

10003ef0 <.L84>:

        /* Interrupts and other tasks can send to and receive from the queue
         * now the critical section has been exited. */

        vTaskSuspendAll();
10003ef0:	db6fe0ef          	jal	100024a6 <vTaskSuspendAll>
        prvLockQueue( pxQueue );
10003ef4:	30047073          	csrci	mstatus,8
10003ef8:	1000c7b7          	lui	a5,0x1000c
10003efc:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003f00:	00178713          	addi	a4,a5,1
10003f04:	1000c7b7          	lui	a5,0x1000c
10003f08:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003f0c:	fe842783          	lw	a5,-24(s0)
10003f10:	0447c783          	lbu	a5,68(a5)
10003f14:	01879713          	slli	a4,a5,0x18
10003f18:	8761                	srai	a4,a4,0x18
10003f1a:	57fd                	li	a5,-1
10003f1c:	00f71663          	bne	a4,a5,10003f28 <.L85>
10003f20:	fe842783          	lw	a5,-24(s0)
10003f24:	04078223          	sb	zero,68(a5)

10003f28 <.L85>:
10003f28:	fe842783          	lw	a5,-24(s0)
10003f2c:	0457c783          	lbu	a5,69(a5)
10003f30:	01879713          	slli	a4,a5,0x18
10003f34:	8761                	srai	a4,a4,0x18
10003f36:	57fd                	li	a5,-1
10003f38:	00f71663          	bne	a4,a5,10003f44 <.L86>
10003f3c:	fe842783          	lw	a5,-24(s0)
10003f40:	040782a3          	sb	zero,69(a5)

10003f44 <.L86>:
10003f44:	1000c7b7          	lui	a5,0x1000c
10003f48:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003f4c:	fff78713          	addi	a4,a5,-1
10003f50:	1000c7b7          	lui	a5,0x1000c
10003f54:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10003f58:	1000c7b7          	lui	a5,0x1000c
10003f5c:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10003f60:	e399                	bnez	a5,10003f66 <.L87>
10003f62:	30046073          	csrsi	mstatus,8

10003f66 <.L87>:

        /* Update the timeout state to see if it has expired yet. */
        if( xTaskCheckForTimeOut( &xTimeOut, &xTicksToWait ) == pdFALSE )
10003f66:	fc440713          	addi	a4,s0,-60
10003f6a:	fdc40793          	addi	a5,s0,-36
10003f6e:	85ba                	mv	a1,a4
10003f70:	853e                	mv	a0,a5
10003f72:	f93fe0ef          	jal	10002f04 <xTaskCheckForTimeOut>
10003f76:	87aa                	mv	a5,a0
10003f78:	e3a9                	bnez	a5,10003fba <.L88>
        {
            /* The timeout has not expired.  If the queue is still empty place
             * the task on the list of tasks waiting to receive from the queue. */
            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10003f7a:	fe842503          	lw	a0,-24(s0)
10003f7e:	2ac5                	jal	1000416e <prvIsQueueEmpty>
10003f80:	87aa                	mv	a5,a0
10003f82:	c795                	beqz	a5,10003fae <.L89>
            {
                traceBLOCKING_ON_QUEUE_RECEIVE( pxQueue );
                vTaskPlaceOnEventList( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait );
10003f84:	fe842783          	lw	a5,-24(s0)
10003f88:	02478793          	addi	a5,a5,36
10003f8c:	fc442703          	lw	a4,-60(s0)
10003f90:	85ba                	mv	a1,a4
10003f92:	853e                	mv	a0,a5
10003f94:	c2ffe0ef          	jal	10002bc2 <vTaskPlaceOnEventList>
                prvUnlockQueue( pxQueue );
10003f98:	fe842503          	lw	a0,-24(s0)
10003f9c:	206d                	jal	10004046 <prvUnlockQueue>

                if( xTaskResumeAll() == pdFALSE )
10003f9e:	d2efe0ef          	jal	100024cc <xTaskResumeAll>
10003fa2:	87aa                	mv	a5,a0
10003fa4:	e60793e3          	bnez	a5,10003e0a <.L91>
                {
                    taskYIELD_WITHIN_API();
10003fa8:	00000073          	ecall
10003fac:	bdb9                	j	10003e0a <.L91>

10003fae <.L89>:
            }
            else
            {
                /* The queue contains data again.  Loop back to try and read the
                 * data. */
                prvUnlockQueue( pxQueue );
10003fae:	fe842503          	lw	a0,-24(s0)
10003fb2:	2851                	jal	10004046 <prvUnlockQueue>
                ( void ) xTaskResumeAll();
10003fb4:	d18fe0ef          	jal	100024cc <xTaskResumeAll>
10003fb8:	bd89                	j	10003e0a <.L91>

10003fba <.L88>:
        }
        else
        {
            /* Timed out.  If there is no data in the queue exit, otherwise loop
             * back and attempt to read the data. */
            prvUnlockQueue( pxQueue );
10003fba:	fe842503          	lw	a0,-24(s0)
10003fbe:	2061                	jal	10004046 <prvUnlockQueue>
            ( void ) xTaskResumeAll();
10003fc0:	d0cfe0ef          	jal	100024cc <xTaskResumeAll>

            if( prvIsQueueEmpty( pxQueue ) != pdFALSE )
10003fc4:	fe842503          	lw	a0,-24(s0)
10003fc8:	225d                	jal	1000416e <prvIsQueueEmpty>
10003fca:	87aa                	mv	a5,a0
10003fcc:	e2078fe3          	beqz	a5,10003e0a <.L91>
            {
                traceQUEUE_RECEIVE_FAILED( pxQueue );
                traceRETURN_xQueueReceive( errQUEUE_EMPTY );

                return errQUEUE_EMPTY;
10003fd0:	4781                	li	a5,0

10003fd2 <.L92>:
            {
                mtCOVERAGE_TEST_MARKER();
            }
        }
    }
}
10003fd2:	853e                	mv	a0,a5
10003fd4:	50f2                	lw	ra,60(sp)
10003fd6:	5462                	lw	s0,56(sp)
10003fd8:	6121                	addi	sp,sp,64
10003fda:	8082                	ret

10003fdc <prvCopyDataFromQueue>:
}
/*-----------------------------------------------------------*/

static void prvCopyDataFromQueue( Queue_t * const pxQueue,
                                  void * const pvBuffer )
{
10003fdc:	1101                	addi	sp,sp,-32
10003fde:	ce06                	sw	ra,28(sp)
10003fe0:	cc22                	sw	s0,24(sp)
10003fe2:	1000                	addi	s0,sp,32
10003fe4:	fea42623          	sw	a0,-20(s0)
10003fe8:	feb42423          	sw	a1,-24(s0)
    if( pxQueue->uxItemSize != ( UBaseType_t ) 0 )
10003fec:	fec42783          	lw	a5,-20(s0)
10003ff0:	43bc                	lw	a5,64(a5)
10003ff2:	c7a9                	beqz	a5,1000403c <.L171>
    {
        pxQueue->u.xQueue.pcReadFrom += pxQueue->uxItemSize;
10003ff4:	fec42783          	lw	a5,-20(s0)
10003ff8:	47d8                	lw	a4,12(a5)
10003ffa:	fec42783          	lw	a5,-20(s0)
10003ffe:	43bc                	lw	a5,64(a5)
10004000:	973e                	add	a4,a4,a5
10004002:	fec42783          	lw	a5,-20(s0)
10004006:	c7d8                	sw	a4,12(a5)

        if( pxQueue->u.xQueue.pcReadFrom >= pxQueue->u.xQueue.pcTail )
10004008:	fec42783          	lw	a5,-20(s0)
1000400c:	47d8                	lw	a4,12(a5)
1000400e:	fec42783          	lw	a5,-20(s0)
10004012:	479c                	lw	a5,8(a5)
10004014:	00f76863          	bltu	a4,a5,10004024 <.L170>
        {
            pxQueue->u.xQueue.pcReadFrom = pxQueue->pcHead;
10004018:	fec42783          	lw	a5,-20(s0)
1000401c:	4398                	lw	a4,0(a5)
1000401e:	fec42783          	lw	a5,-20(s0)
10004022:	c7d8                	sw	a4,12(a5)

10004024 <.L170>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        ( void ) memcpy( ( void * ) pvBuffer, ( void * ) pxQueue->u.xQueue.pcReadFrom, ( size_t ) pxQueue->uxItemSize );
10004024:	fec42783          	lw	a5,-20(s0)
10004028:	47d8                	lw	a4,12(a5)
1000402a:	fec42783          	lw	a5,-20(s0)
1000402e:	43bc                	lw	a5,64(a5)
10004030:	863e                	mv	a2,a5
10004032:	85ba                	mv	a1,a4
10004034:	fe842503          	lw	a0,-24(s0)
10004038:	61e040ef          	jal	10008656 <memcpy>

1000403c <.L171>:
    }
}
1000403c:	0001                	nop
1000403e:	40f2                	lw	ra,28(sp)
10004040:	4462                	lw	s0,24(sp)
10004042:	6105                	addi	sp,sp,32
10004044:	8082                	ret

10004046 <prvUnlockQueue>:
/*-----------------------------------------------------------*/

static void prvUnlockQueue( Queue_t * const pxQueue )
{
10004046:	7179                	addi	sp,sp,-48
10004048:	d606                	sw	ra,44(sp)
1000404a:	d422                	sw	s0,40(sp)
1000404c:	1800                	addi	s0,sp,48
1000404e:	fca42e23          	sw	a0,-36(s0)

    /* The lock counts contains the number of extra data items placed or
     * removed from the queue while the queue was locked.  When a queue is
     * locked items can be added or removed, but the event lists cannot be
     * updated. */
    taskENTER_CRITICAL();
10004052:	30047073          	csrci	mstatus,8
10004056:	1000c7b7          	lui	a5,0x1000c
1000405a:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000405e:	00178713          	addi	a4,a5,1
10004062:	1000c7b7          	lui	a5,0x1000c
10004066:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>

1000406a <.LBB14>:
    {
        int8_t cTxLock = pxQueue->cTxLock;
1000406a:	fdc42783          	lw	a5,-36(s0)
1000406e:	0457c783          	lbu	a5,69(a5)
10004072:	fef407a3          	sb	a5,-17(s0)

        /* See if data was added to the queue while it was locked. */
        while( cTxLock > queueLOCKED_UNMODIFIED )
10004076:	a03d                	j	100040a4 <.L173>

10004078 <.L177>:
            }
            #else /* configUSE_QUEUE_SETS */
            {
                /* Tasks that are removed from the event list will get added to
                 * the pending ready list as the scheduler is still suspended. */
                if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToReceive ) ) == pdFALSE )
10004078:	fdc42783          	lw	a5,-36(s0)
1000407c:	53dc                	lw	a5,36(a5)
1000407e:	cb85                	beqz	a5,100040ae <.L185>
                {
                    if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToReceive ) ) != pdFALSE )
10004080:	fdc42783          	lw	a5,-36(s0)
10004084:	02478793          	addi	a5,a5,36
10004088:	853e                	mv	a0,a5
1000408a:	c0dfe0ef          	jal	10002c96 <xTaskRemoveFromEventList>
1000408e:	87aa                	mv	a5,a0
10004090:	c399                	beqz	a5,10004096 <.L175>
                    {
                        /* The task waiting has a higher priority so record that
                         * a context switch is required. */
                        vTaskMissedYield();
10004092:	f87fe0ef          	jal	10003018 <vTaskMissedYield>

10004096 <.L175>:
                    break;
                }
            }
            #endif /* configUSE_QUEUE_SETS */

            --cTxLock;
10004096:	fef44783          	lbu	a5,-17(s0)
1000409a:	17fd                	addi	a5,a5,-1
1000409c:	0ff7f793          	zext.b	a5,a5
100040a0:	fef407a3          	sb	a5,-17(s0)

100040a4 <.L173>:
        while( cTxLock > queueLOCKED_UNMODIFIED )
100040a4:	fef40783          	lb	a5,-17(s0)
100040a8:	fcf048e3          	bgtz	a5,10004078 <.L177>
100040ac:	a011                	j	100040b0 <.L176>

100040ae <.L185>:
                    break;
100040ae:	0001                	nop

100040b0 <.L176>:
        }

        pxQueue->cTxLock = queueUNLOCKED;
100040b0:	fdc42783          	lw	a5,-36(s0)
100040b4:	577d                	li	a4,-1
100040b6:	04e782a3          	sb	a4,69(a5)

100040ba <.LBE14>:
    }
    taskEXIT_CRITICAL();
100040ba:	1000c7b7          	lui	a5,0x1000c
100040be:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100040c2:	fff78713          	addi	a4,a5,-1
100040c6:	1000c7b7          	lui	a5,0x1000c
100040ca:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
100040ce:	1000c7b7          	lui	a5,0x1000c
100040d2:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100040d6:	e399                	bnez	a5,100040dc <.L178>
100040d8:	30046073          	csrsi	mstatus,8

100040dc <.L178>:

    /* Do the same for the Rx lock. */
    taskENTER_CRITICAL();
100040dc:	30047073          	csrci	mstatus,8
100040e0:	1000c7b7          	lui	a5,0x1000c
100040e4:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100040e8:	00178713          	addi	a4,a5,1
100040ec:	1000c7b7          	lui	a5,0x1000c
100040f0:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>

100040f4 <.LBB15>:
    {
        int8_t cRxLock = pxQueue->cRxLock;
100040f4:	fdc42783          	lw	a5,-36(s0)
100040f8:	0447c783          	lbu	a5,68(a5)
100040fc:	fef40723          	sb	a5,-18(s0)

        while( cRxLock > queueLOCKED_UNMODIFIED )
10004100:	a035                	j	1000412c <.L179>

10004102 <.L183>:
        {
            if( listLIST_IS_EMPTY( &( pxQueue->xTasksWaitingToSend ) ) == pdFALSE )
10004102:	fdc42783          	lw	a5,-36(s0)
10004106:	4b9c                	lw	a5,16(a5)
10004108:	c79d                	beqz	a5,10004136 <.L186>
            {
                if( xTaskRemoveFromEventList( &( pxQueue->xTasksWaitingToSend ) ) != pdFALSE )
1000410a:	fdc42783          	lw	a5,-36(s0)
1000410e:	07c1                	addi	a5,a5,16
10004110:	853e                	mv	a0,a5
10004112:	b85fe0ef          	jal	10002c96 <xTaskRemoveFromEventList>
10004116:	87aa                	mv	a5,a0
10004118:	c399                	beqz	a5,1000411e <.L181>
                {
                    vTaskMissedYield();
1000411a:	efffe0ef          	jal	10003018 <vTaskMissedYield>

1000411e <.L181>:
                else
                {
                    mtCOVERAGE_TEST_MARKER();
                }

                --cRxLock;
1000411e:	fee44783          	lbu	a5,-18(s0)
10004122:	17fd                	addi	a5,a5,-1
10004124:	0ff7f793          	zext.b	a5,a5
10004128:	fef40723          	sb	a5,-18(s0)

1000412c <.L179>:
        while( cRxLock > queueLOCKED_UNMODIFIED )
1000412c:	fee40783          	lb	a5,-18(s0)
10004130:	fcf049e3          	bgtz	a5,10004102 <.L183>
10004134:	a011                	j	10004138 <.L182>

10004136 <.L186>:
            }
            else
            {
                break;
10004136:	0001                	nop

10004138 <.L182>:
            }
        }

        pxQueue->cRxLock = queueUNLOCKED;
10004138:	fdc42783          	lw	a5,-36(s0)
1000413c:	577d                	li	a4,-1
1000413e:	04e78223          	sb	a4,68(a5)

10004142 <.LBE15>:
    }
    taskEXIT_CRITICAL();
10004142:	1000c7b7          	lui	a5,0x1000c
10004146:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000414a:	fff78713          	addi	a4,a5,-1
1000414e:	1000c7b7          	lui	a5,0x1000c
10004152:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10004156:	1000c7b7          	lui	a5,0x1000c
1000415a:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
1000415e:	e399                	bnez	a5,10004164 <.L187>
10004160:	30046073          	csrsi	mstatus,8

10004164 <.L187>:
}
10004164:	0001                	nop
10004166:	50b2                	lw	ra,44(sp)
10004168:	5422                	lw	s0,40(sp)
1000416a:	6145                	addi	sp,sp,48
1000416c:	8082                	ret

1000416e <prvIsQueueEmpty>:
/*-----------------------------------------------------------*/

static BaseType_t prvIsQueueEmpty( const Queue_t * pxQueue )
{
1000416e:	7179                	addi	sp,sp,-48
10004170:	d606                	sw	ra,44(sp)
10004172:	d422                	sw	s0,40(sp)
10004174:	1800                	addi	s0,sp,48
10004176:	fca42e23          	sw	a0,-36(s0)
    BaseType_t xReturn;

    taskENTER_CRITICAL();
1000417a:	30047073          	csrci	mstatus,8
1000417e:	1000c7b7          	lui	a5,0x1000c
10004182:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10004186:	00178713          	addi	a4,a5,1
1000418a:	1000c7b7          	lui	a5,0x1000c
1000418e:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
    {
        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0 )
10004192:	fdc42783          	lw	a5,-36(s0)
10004196:	5f9c                	lw	a5,56(a5)
10004198:	e789                	bnez	a5,100041a2 <.L189>
        {
            xReturn = pdTRUE;
1000419a:	4785                	li	a5,1
1000419c:	fef42623          	sw	a5,-20(s0)
100041a0:	a019                	j	100041a6 <.L190>

100041a2 <.L189>:
        }
        else
        {
            xReturn = pdFALSE;
100041a2:	fe042623          	sw	zero,-20(s0)

100041a6 <.L190>:
        }
    }
    taskEXIT_CRITICAL();
100041a6:	1000c7b7          	lui	a5,0x1000c
100041aa:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100041ae:	fff78713          	addi	a4,a5,-1
100041b2:	1000c7b7          	lui	a5,0x1000c
100041b6:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
100041ba:	1000c7b7          	lui	a5,0x1000c
100041be:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100041c2:	e399                	bnez	a5,100041c8 <.L191>
100041c4:	30046073          	csrsi	mstatus,8

100041c8 <.L191>:

    return xReturn;
100041c8:	fec42783          	lw	a5,-20(s0)
}
100041cc:	853e                	mv	a0,a5
100041ce:	50b2                	lw	ra,44(sp)
100041d0:	5422                	lw	s0,40(sp)
100041d2:	6145                	addi	sp,sp,48
100041d4:	8082                	ret

100041d6 <vQueueAddToRegistry>:

#if ( configQUEUE_REGISTRY_SIZE > 0 )

    void vQueueAddToRegistry( QueueHandle_t xQueue,
                              const char * pcQueueName )
    {
100041d6:	7179                	addi	sp,sp,-48
100041d8:	d606                	sw	ra,44(sp)
100041da:	d422                	sw	s0,40(sp)
100041dc:	1800                	addi	s0,sp,48
100041de:	fca42e23          	sw	a0,-36(s0)
100041e2:	fcb42c23          	sw	a1,-40(s0)
        UBaseType_t ux;
        QueueRegistryItem_t * pxEntryToWrite = NULL;
100041e6:	fe042423          	sw	zero,-24(s0)

        traceENTER_vQueueAddToRegistry( xQueue, pcQueueName );

        configASSERT( xQueue );

        if( pcQueueName != NULL )
100041ea:	fd842783          	lw	a5,-40(s0)
100041ee:	cfbd                	beqz	a5,1000426c <.L207>
        {
            /* See if there is an empty space in the registry.  A NULL name denotes
             * a free slot. */
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
100041f0:	fe042623          	sw	zero,-20(s0)
100041f4:	a0bd                	j	10004262 <.L208>

100041f6 <.L211>:
            {
                /* Replace an existing entry if the queue is already in the registry. */
                if( xQueue == xQueueRegistry[ ux ].xHandle )
100041f6:	1001c7b7          	lui	a5,0x1001c
100041fa:	a7078713          	addi	a4,a5,-1424 # 1001ba70 <xQueueRegistry>
100041fe:	fec42783          	lw	a5,-20(s0)
10004202:	078e                	slli	a5,a5,0x3
10004204:	97ba                	add	a5,a5,a4
10004206:	43dc                	lw	a5,4(a5)
10004208:	fdc42703          	lw	a4,-36(s0)
1000420c:	00f71e63          	bne	a4,a5,10004228 <.L209>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10004210:	fec42783          	lw	a5,-20(s0)
10004214:	00379713          	slli	a4,a5,0x3
10004218:	1001c7b7          	lui	a5,0x1001c
1000421c:	a7078793          	addi	a5,a5,-1424 # 1001ba70 <xQueueRegistry>
10004220:	97ba                	add	a5,a5,a4
10004222:	fef42423          	sw	a5,-24(s0)
                    break;
10004226:	a099                	j	1000426c <.L207>

10004228 <.L209>:
                }
                /* Otherwise, store in the next empty location */
                else if( ( pxEntryToWrite == NULL ) && ( xQueueRegistry[ ux ].pcQueueName == NULL ) )
10004228:	fe842783          	lw	a5,-24(s0)
1000422c:	e795                	bnez	a5,10004258 <.L210>
1000422e:	1001c7b7          	lui	a5,0x1001c
10004232:	a7078713          	addi	a4,a5,-1424 # 1001ba70 <xQueueRegistry>
10004236:	fec42783          	lw	a5,-20(s0)
1000423a:	078e                	slli	a5,a5,0x3
1000423c:	97ba                	add	a5,a5,a4
1000423e:	439c                	lw	a5,0(a5)
10004240:	ef81                	bnez	a5,10004258 <.L210>
                {
                    pxEntryToWrite = &( xQueueRegistry[ ux ] );
10004242:	fec42783          	lw	a5,-20(s0)
10004246:	00379713          	slli	a4,a5,0x3
1000424a:	1001c7b7          	lui	a5,0x1001c
1000424e:	a7078793          	addi	a5,a5,-1424 # 1001ba70 <xQueueRegistry>
10004252:	97ba                	add	a5,a5,a4
10004254:	fef42423          	sw	a5,-24(s0)

10004258 <.L210>:
            for( ux = ( UBaseType_t ) 0U; ux < ( UBaseType_t ) configQUEUE_REGISTRY_SIZE; ux++ )
10004258:	fec42783          	lw	a5,-20(s0)
1000425c:	0785                	addi	a5,a5,1
1000425e:	fef42623          	sw	a5,-20(s0)

10004262 <.L208>:
10004262:	fec42703          	lw	a4,-20(s0)
10004266:	479d                	li	a5,7
10004268:	f8e7f7e3          	bgeu	a5,a4,100041f6 <.L211>

1000426c <.L207>:
                    mtCOVERAGE_TEST_MARKER();
                }
            }
        }

        if( pxEntryToWrite != NULL )
1000426c:	fe842783          	lw	a5,-24(s0)
10004270:	cb99                	beqz	a5,10004286 <.L213>
        {
            /* Store the information on this queue. */
            pxEntryToWrite->pcQueueName = pcQueueName;
10004272:	fe842783          	lw	a5,-24(s0)
10004276:	fd842703          	lw	a4,-40(s0)
1000427a:	c398                	sw	a4,0(a5)
            pxEntryToWrite->xHandle = xQueue;
1000427c:	fe842783          	lw	a5,-24(s0)
10004280:	fdc42703          	lw	a4,-36(s0)
10004284:	c3d8                	sw	a4,4(a5)

10004286 <.L213>:

            traceQUEUE_REGISTRY_ADD( xQueue, pcQueueName );
        }

        traceRETURN_vQueueAddToRegistry();
    }
10004286:	0001                	nop
10004288:	50b2                	lw	ra,44(sp)
1000428a:	5422                	lw	s0,40(sp)
1000428c:	6145                	addi	sp,sp,48
1000428e:	8082                	ret

10004290 <vQueueWaitForMessageRestricted>:
#if ( configUSE_TIMERS == 1 )

    void vQueueWaitForMessageRestricted( QueueHandle_t xQueue,
                                         TickType_t xTicksToWait,
                                         const BaseType_t xWaitIndefinitely )
    {
10004290:	7179                	addi	sp,sp,-48
10004292:	d606                	sw	ra,44(sp)
10004294:	d422                	sw	s0,40(sp)
10004296:	1800                	addi	s0,sp,48
10004298:	fca42e23          	sw	a0,-36(s0)
1000429c:	fcb42c23          	sw	a1,-40(s0)
100042a0:	fcc42a23          	sw	a2,-44(s0)
        Queue_t * const pxQueue = xQueue;
100042a4:	fdc42783          	lw	a5,-36(s0)
100042a8:	fef42623          	sw	a5,-20(s0)
         *  will not actually cause the task to block, just place it on a blocked
         *  list.  It will not block until the scheduler is unlocked - at which
         *  time a yield will be performed.  If an item is added to the queue while
         *  the queue is locked, and the calling task blocks on the queue, then the
         *  calling task will be immediately unblocked when the queue is unlocked. */
        prvLockQueue( pxQueue );
100042ac:	30047073          	csrci	mstatus,8
100042b0:	1000c7b7          	lui	a5,0x1000c
100042b4:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
100042b8:	00178713          	addi	a4,a5,1
100042bc:	1000c7b7          	lui	a5,0x1000c
100042c0:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
100042c4:	fec42783          	lw	a5,-20(s0)
100042c8:	0447c783          	lbu	a5,68(a5)
100042cc:	01879713          	slli	a4,a5,0x18
100042d0:	8761                	srai	a4,a4,0x18
100042d2:	57fd                	li	a5,-1
100042d4:	00f71663          	bne	a4,a5,100042e0 <.L226>
100042d8:	fec42783          	lw	a5,-20(s0)
100042dc:	04078223          	sb	zero,68(a5)

100042e0 <.L226>:
100042e0:	fec42783          	lw	a5,-20(s0)
100042e4:	0457c783          	lbu	a5,69(a5)
100042e8:	01879713          	slli	a4,a5,0x18
100042ec:	8761                	srai	a4,a4,0x18
100042ee:	57fd                	li	a5,-1
100042f0:	00f71663          	bne	a4,a5,100042fc <.L227>
100042f4:	fec42783          	lw	a5,-20(s0)
100042f8:	040782a3          	sb	zero,69(a5)

100042fc <.L227>:
100042fc:	1000c7b7          	lui	a5,0x1000c
10004300:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10004304:	fff78713          	addi	a4,a5,-1
10004308:	1000c7b7          	lui	a5,0x1000c
1000430c:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
10004310:	1000c7b7          	lui	a5,0x1000c
10004314:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10004318:	e399                	bnez	a5,1000431e <.L228>
1000431a:	30046073          	csrsi	mstatus,8

1000431e <.L228>:

        if( pxQueue->uxMessagesWaiting == ( UBaseType_t ) 0U )
1000431e:	fec42783          	lw	a5,-20(s0)
10004322:	5f9c                	lw	a5,56(a5)
10004324:	ef81                	bnez	a5,1000433c <.L229>
        {
            /* There is nothing in the queue, block for the specified period. */
            vTaskPlaceOnEventListRestricted( &( pxQueue->xTasksWaitingToReceive ), xTicksToWait, xWaitIndefinitely );
10004326:	fec42783          	lw	a5,-20(s0)
1000432a:	02478793          	addi	a5,a5,36
1000432e:	fd442603          	lw	a2,-44(s0)
10004332:	fd842583          	lw	a1,-40(s0)
10004336:	853e                	mv	a0,a5
10004338:	8c1fe0ef          	jal	10002bf8 <vTaskPlaceOnEventListRestricted>

1000433c <.L229>:
        else
        {
            mtCOVERAGE_TEST_MARKER();
        }

        prvUnlockQueue( pxQueue );
1000433c:	fec42503          	lw	a0,-20(s0)
10004340:	3319                	jal	10004046 <prvUnlockQueue>

        traceRETURN_vQueueWaitForMessageRestricted();
    }
10004342:	0001                	nop
10004344:	50b2                	lw	ra,44(sp)
10004346:	5422                	lw	s0,40(sp)
10004348:	6145                	addi	sp,sp,48
1000434a:	8082                	ret

1000434c <vPortSetupTimerInterrupt>:
/*-----------------------------------------------------------*/

#if ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 )

    void vPortSetupTimerInterrupt( void )
    {
1000434c:	7179                	addi	sp,sp,-48
1000434e:	d606                	sw	ra,44(sp)
10004350:	d422                	sw	s0,40(sp)
10004352:	1800                	addi	s0,sp,48
        uint32_t ulCurrentTimeHigh, ulCurrentTimeLow;
        volatile uint32_t * const pulTimeHigh = ( volatile uint32_t * const ) ( ( configMTIME_BASE_ADDRESS ) + 4UL ); /* 8-byte type so high 32-bit word is 4 bytes up. */
10004354:	80001f37          	lui	t5,0x80001
10004358:	0f11                	addi	t5,t5,4 # 80001004 <__sstack+0x6ff01004>
1000435a:	ffe42623          	sw	t5,-20(s0)
        volatile uint32_t * const pulTimeLow = ( volatile uint32_t * const ) ( configMTIME_BASE_ADDRESS );
1000435e:	80001f37          	lui	t5,0x80001
10004362:	ffe42423          	sw	t5,-24(s0)
        volatile uint32_t ulHartId;

        __asm volatile ( "csrr %0, mhartid" : "=r" ( ulHartId ) );
10004366:	f1402f73          	csrr	t5,mhartid
1000436a:	fde42e23          	sw	t5,-36(s0)

        pullMachineTimerCompareRegister = ( volatile uint64_t * ) ( ullMachineTimerCompareRegisterBase + ( ulHartId * sizeof( uint64_t ) ) );
1000436e:	fdc42f03          	lw	t5,-36(s0)
10004372:	003f1f93          	slli	t6,t5,0x3
10004376:	80001f37          	lui	t5,0x80001
1000437a:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ff01008>
1000437c:	9f7e                	add	t5,t5,t6
1000437e:	8ffa                	mv	t6,t5
10004380:	10020f37          	lui	t5,0x10020
10004384:	abff2c23          	sw	t6,-1352(t5) # 1001fab8 <pullMachineTimerCompareRegister>

10004388 <.L2>:

        do
        {
            ulCurrentTimeHigh = *pulTimeHigh;
10004388:	fec42f03          	lw	t5,-20(s0)
1000438c:	000f2f03          	lw	t5,0(t5)
10004390:	ffe42223          	sw	t5,-28(s0)
            ulCurrentTimeLow = *pulTimeLow;
10004394:	fe842f03          	lw	t5,-24(s0)
10004398:	000f2f03          	lw	t5,0(t5)
1000439c:	ffe42023          	sw	t5,-32(s0)
        } while( ulCurrentTimeHigh != *pulTimeHigh );
100043a0:	fec42f03          	lw	t5,-20(s0)
100043a4:	000f2f03          	lw	t5,0(t5)
100043a8:	fe442f83          	lw	t6,-28(s0)
100043ac:	fdef9ee3          	bne	t6,t5,10004388 <.L2>

        ullNextTime = ( uint64_t ) ulCurrentTimeHigh;
100043b0:	fe442f03          	lw	t5,-28(s0)
100043b4:	8e7a                	mv	t3,t5
100043b6:	4e81                	li	t4,0
100043b8:	10020f37          	lui	t5,0x10020
100043bc:	abcf2823          	sw	t3,-1360(t5) # 1001fab0 <ullNextTime>
100043c0:	abdf2a23          	sw	t4,-1356(t5)
        ullNextTime <<= 32ULL; /* High 4-byte word is 32-bits up. */
100043c4:	10020e37          	lui	t3,0x10020
100043c8:	ab4e2e83          	lw	t4,-1356(t3) # 1001fab4 <ullNextTime+0x4>
100043cc:	ab0e2e03          	lw	t3,-1360(t3)
100043d0:	000e1393          	slli	t2,t3,0x0
100043d4:	4301                	li	t1,0
100043d6:	10020e37          	lui	t3,0x10020
100043da:	aa6e2823          	sw	t1,-1360(t3) # 1001fab0 <ullNextTime>
100043de:	aa7e2a23          	sw	t2,-1356(t3)
        ullNextTime |= ( uint64_t ) ulCurrentTimeLow;
100043e2:	fe042303          	lw	t1,-32(s0)
100043e6:	871a                	mv	a4,t1
100043e8:	4781                	li	a5,0
100043ea:	10020337          	lui	t1,0x10020
100043ee:	ab432383          	lw	t2,-1356(t1) # 1001fab4 <ullNextTime+0x4>
100043f2:	ab032303          	lw	t1,-1360(t1)
100043f6:	00676833          	or	a6,a4,t1
100043fa:	0077e8b3          	or	a7,a5,t2
100043fe:	100207b7          	lui	a5,0x10020
10004402:	ab07a823          	sw	a6,-1360(a5) # 1001fab0 <ullNextTime>
10004406:	ab17aa23          	sw	a7,-1356(a5)
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
1000440a:	6789                	lui	a5,0x2
1000440c:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x94>
10004410:	853e                	mv	a0,a5
10004412:	4581                	li	a1,0
10004414:	100207b7          	lui	a5,0x10020
10004418:	ab07a803          	lw	a6,-1360(a5) # 1001fab0 <ullNextTime>
1000441c:	ab47a883          	lw	a7,-1356(a5)
10004420:	01050733          	add	a4,a0,a6
10004424:	833a                	mv	t1,a4
10004426:	00a33333          	sltu	t1,t1,a0
1000442a:	011587b3          	add	a5,a1,a7
1000442e:	00f305b3          	add	a1,t1,a5
10004432:	87ae                	mv	a5,a1
10004434:	100205b7          	lui	a1,0x10020
10004438:	aae5a823          	sw	a4,-1360(a1) # 1001fab0 <ullNextTime>
1000443c:	aaf5aa23          	sw	a5,-1356(a1)
        *pullMachineTimerCompareRegister = ullNextTime;
10004440:	100207b7          	lui	a5,0x10020
10004444:	ab87a583          	lw	a1,-1352(a5) # 1001fab8 <pullMachineTimerCompareRegister>
10004448:	100207b7          	lui	a5,0x10020
1000444c:	ab07a703          	lw	a4,-1360(a5) # 1001fab0 <ullNextTime>
10004450:	ab47a783          	lw	a5,-1356(a5)
10004454:	c198                	sw	a4,0(a1)
10004456:	c1dc                	sw	a5,4(a1)

        /* Prepare the time to use after the next tick interrupt. */
        ullNextTime += ( uint64_t ) uxTimerIncrementsForOneTick;
10004458:	6789                	lui	a5,0x2
1000445a:	71078793          	addi	a5,a5,1808 # 2710 <.Ldebug_abbrev0+0x94>
1000445e:	863e                	mv	a2,a5
10004460:	4681                	li	a3,0
10004462:	100207b7          	lui	a5,0x10020
10004466:	ab07a503          	lw	a0,-1360(a5) # 1001fab0 <ullNextTime>
1000446a:	ab47a583          	lw	a1,-1356(a5)
1000446e:	00a60733          	add	a4,a2,a0
10004472:	883a                	mv	a6,a4
10004474:	00c83833          	sltu	a6,a6,a2
10004478:	00b687b3          	add	a5,a3,a1
1000447c:	00f806b3          	add	a3,a6,a5
10004480:	87b6                	mv	a5,a3
10004482:	100206b7          	lui	a3,0x10020
10004486:	aae6a823          	sw	a4,-1360(a3) # 1001fab0 <ullNextTime>
1000448a:	aaf6aa23          	sw	a5,-1356(a3)
    }
1000448e:	0001                	nop
10004490:	50b2                	lw	ra,44(sp)
10004492:	5422                	lw	s0,40(sp)
10004494:	6145                	addi	sp,sp,48
10004496:	8082                	ret

10004498 <xPortStartScheduler>:

#endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIME_BASE_ADDRESS != 0 ) */
/*-----------------------------------------------------------*/

BaseType_t xPortStartScheduler( void )
{
10004498:	1141                	addi	sp,sp,-16
1000449a:	c606                	sw	ra,12(sp)
1000449c:	c422                	sw	s0,8(sp)
1000449e:	0800                	addi	s0,sp,16
    #endif /* configASSERT_DEFINED */

    /* If there is a CLINT then it is ok to use the default implementation
     * in this file, otherwise vPortSetupTimerInterrupt() must be implemented to
     * configure whichever clock is to be used to generate the tick interrupt. */
    vPortSetupTimerInterrupt();
100044a0:	3575                	jal	1000434c <vPortSetupTimerInterrupt>
    #if ( ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) )
    {
        /* Enable mtime and external interrupts.  1<<7 for timer interrupt,
         * 1<<11 for external interrupt.  _RB_ What happens here when mtime is
         * not present as with pulpino? */
        __asm volatile ( "csrs mie, %0" ::"r" ( 0x880 ) );
100044a2:	6785                	lui	a5,0x1
100044a4:	88078793          	addi	a5,a5,-1920 # 880 <.Lline_table_start0+0x135>
100044a8:	3047a073          	csrs	mie,a5
    }
    #endif /* ( configMTIME_BASE_ADDRESS != 0 ) && ( configMTIMECMP_BASE_ADDRESS != 0 ) */

    xPortStartFirstTask();
100044ac:	83cfd0ef          	jal	100014e8 <xPortStartFirstTask>

    /* Should not get here as after calling xPortStartFirstTask() only tasks
     * should be executing. */
    return pdFAIL;
100044b0:	4781                	li	a5,0
}
100044b2:	853e                	mv	a0,a5
100044b4:	40b2                	lw	ra,12(sp)
100044b6:	4422                	lw	s0,8(sp)
100044b8:	0141                	addi	sp,sp,16
100044ba:	8082                	ret

100044bc <freertos_rs_vTaskStartScheduler>:
// Just for testing
void freertos_rs_invoke_configASSERT() {
	configASSERT(0);
}

void freertos_rs_vTaskStartScheduler() {
100044bc:	1141                	addi	sp,sp,-16
100044be:	c606                	sw	ra,12(sp)
100044c0:	c422                	sw	s0,8(sp)
100044c2:	0800                	addi	s0,sp,16
	vTaskStartScheduler();
100044c4:	f83fd0ef          	jal	10002446 <vTaskStartScheduler>
}
100044c8:	0001                	nop
100044ca:	40b2                	lw	ra,12(sp)
100044cc:	4422                	lw	s0,8(sp)
100044ce:	0141                	addi	sp,sp,16
100044d0:	8082                	ret

100044d2 <freertos_rs_pvPortMalloc>:

BaseType_t freertos_rt_xTaskGetSchedulerState(void) {
	return xTaskGetSchedulerState();
}

void *freertos_rs_pvPortMalloc(size_t xWantedSize) {
100044d2:	1101                	addi	sp,sp,-32
100044d4:	ce06                	sw	ra,28(sp)
100044d6:	cc22                	sw	s0,24(sp)
100044d8:	1000                	addi	s0,sp,32
100044da:	fea42623          	sw	a0,-20(s0)
	return pvPortMalloc(xWantedSize);
100044de:	fec42503          	lw	a0,-20(s0)
100044e2:	c60fd0ef          	jal	10001942 <pvPortMalloc>
100044e6:	87aa                	mv	a5,a0
}
100044e8:	853e                	mv	a0,a5
100044ea:	40f2                	lw	ra,28(sp)
100044ec:	4462                	lw	s0,24(sp)
100044ee:	6105                	addi	sp,sp,32
100044f0:	8082                	ret

100044f2 <freertos_rs_vPortFree>:

void freertos_rs_vPortFree(void *pv) {
100044f2:	1101                	addi	sp,sp,-32
100044f4:	ce06                	sw	ra,28(sp)
100044f6:	cc22                	sw	s0,24(sp)
100044f8:	1000                	addi	s0,sp,32
100044fa:	fea42623          	sw	a0,-20(s0)
	vPortFree(pv);
100044fe:	fec42503          	lw	a0,-20(s0)
10004502:	e38fd0ef          	jal	10001b3a <vPortFree>
}
10004506:	0001                	nop
10004508:	40f2                	lw	ra,28(sp)
1000450a:	4462                	lw	s0,24(sp)
1000450c:	6105                	addi	sp,sp,32
1000450e:	8082                	ret

10004510 <freertos_rs_spawn_task>:

	return 1;
}


UBaseType_t freertos_rs_spawn_task(TaskFunction_t entry_point, void* pvParameters, const char * const name, uint8_t name_len, uint16_t stack_size, UBaseType_t priority, TaskHandle_t* task_handle) {
10004510:	715d                	addi	sp,sp,-80
10004512:	c686                	sw	ra,76(sp)
10004514:	c4a2                	sw	s0,72(sp)
10004516:	0880                	addi	s0,sp,80
10004518:	fca42623          	sw	a0,-52(s0)
1000451c:	fcb42423          	sw	a1,-56(s0)
10004520:	fcc42223          	sw	a2,-60(s0)
10004524:	faf42e23          	sw	a5,-68(s0)
10004528:	fb042c23          	sw	a6,-72(s0)
1000452c:	87b6                	mv	a5,a3
1000452e:	fcf401a3          	sb	a5,-61(s0)
10004532:	87ba                	mv	a5,a4
10004534:	fcf41023          	sh	a5,-64(s0)
	char c_name[configMAX_TASK_NAME_LEN] = {0};
10004538:	fc042c23          	sw	zero,-40(s0)
1000453c:	fc042e23          	sw	zero,-36(s0)
10004540:	fe042023          	sw	zero,-32(s0)
10004544:	fe042223          	sw	zero,-28(s0)

10004548 <.LBB2>:
	for (int i = 0; i < name_len; i++) {
10004548:	fe042623          	sw	zero,-20(s0)
1000454c:	a805                	j	1000457c <.L68>

1000454e <.L71>:
		c_name[i] = name[i];
1000454e:	fec42783          	lw	a5,-20(s0)
10004552:	fc442703          	lw	a4,-60(s0)
10004556:	97ba                	add	a5,a5,a4
10004558:	0007c703          	lbu	a4,0(a5)
1000455c:	fec42783          	lw	a5,-20(s0)
10004560:	17c1                	addi	a5,a5,-16
10004562:	97a2                	add	a5,a5,s0
10004564:	fee78423          	sb	a4,-24(a5)

		if (i == configMAX_TASK_NAME_LEN - 1) {
10004568:	fec42703          	lw	a4,-20(s0)
1000456c:	47bd                	li	a5,15
1000456e:	00f70e63          	beq	a4,a5,1000458a <.L75>
	for (int i = 0; i < name_len; i++) {
10004572:	fec42783          	lw	a5,-20(s0)
10004576:	0785                	addi	a5,a5,1
10004578:	fef42623          	sw	a5,-20(s0)

1000457c <.L68>:
1000457c:	fc344783          	lbu	a5,-61(s0)
10004580:	fec42703          	lw	a4,-20(s0)
10004584:	fcf745e3          	blt	a4,a5,1000454e <.L71>
10004588:	a011                	j	1000458c <.L70>

1000458a <.L75>:
			break;
1000458a:	0001                	nop

1000458c <.L70>:
		}
	}

	BaseType_t ret = xTaskCreate(entry_point, c_name, stack_size, pvParameters, priority, task_handle);
1000458c:	fc045603          	lhu	a2,-64(s0)
10004590:	fd840593          	addi	a1,s0,-40
10004594:	fb842783          	lw	a5,-72(s0)
10004598:	fbc42703          	lw	a4,-68(s0)
1000459c:	fc842683          	lw	a3,-56(s0)
100045a0:	fcc42503          	lw	a0,-52(s0)
100045a4:	8cffd0ef          	jal	10001e72 <xTaskCreate>
100045a8:	fea42423          	sw	a0,-24(s0)

	if (ret != pdPASS) {
100045ac:	fe842703          	lw	a4,-24(s0)
100045b0:	4785                	li	a5,1
100045b2:	00f70463          	beq	a4,a5,100045ba <.L72>
		return 1;
100045b6:	4785                	li	a5,1
100045b8:	a011                	j	100045bc <.L74>

100045ba <.L72>:
	}

	configASSERT(task_handle);

	return 0;
100045ba:	4781                	li	a5,0

100045bc <.L74>:
}
100045bc:	853e                	mv	a0,a5
100045be:	40b6                	lw	ra,76(sp)
100045c0:	4426                	lw	s0,72(sp)
100045c2:	6161                	addi	sp,sp,80
100045c4:	8082                	ret

100045c6 <freertos_rs_delete_task>:

#if (INCLUDE_vTaskDelete == 1)
void freertos_rs_delete_task(TaskHandle_t task) {
100045c6:	1101                	addi	sp,sp,-32
100045c8:	ce06                	sw	ra,28(sp)
100045ca:	cc22                	sw	s0,24(sp)
100045cc:	1000                	addi	s0,sp,32
100045ce:	fea42623          	sw	a0,-20(s0)
	vTaskDelete(task);
100045d2:	fec42503          	lw	a0,-20(s0)
100045d6:	c0ffd0ef          	jal	100021e4 <vTaskDelete>
}
100045da:	0001                	nop
100045dc:	40f2                	lw	ra,28(sp)
100045de:	4462                	lw	s0,24(sp)
100045e0:	6105                	addi	sp,sp,32
100045e2:	8082                	ret

100045e4 <freertos_rs_get_current_task>:
	}
	return 0;
}

#if ( ( INCLUDE_xTaskGetCurrentTaskHandle == 1 ) || ( configUSE_MUTEXES == 1 ) )
TaskHandle_t freertos_rs_get_current_task() {
100045e4:	1141                	addi	sp,sp,-16
100045e6:	c606                	sw	ra,12(sp)
100045e8:	c422                	sw	s0,8(sp)
100045ea:	0800                	addi	s0,sp,16
	return xTaskGetCurrentTaskHandle();
100045ec:	bfbfe0ef          	jal	100031e6 <xTaskGetCurrentTaskHandle>
100045f0:	87aa                	mv	a5,a0
}
100045f2:	853e                	mv	a0,a5
100045f4:	40b2                	lw	ra,12(sp)
100045f6:	4422                	lw	s0,8(sp)
100045f8:	0141                	addi	sp,sp,16
100045fa:	8082                	ret

100045fc <freertos_rs_enter_critical>:
	return pvTimerGetTimerID(timer);
}

#endif

void freertos_rs_enter_critical() {
100045fc:	1141                	addi	sp,sp,-16
100045fe:	c606                	sw	ra,12(sp)
10004600:	c422                	sw	s0,8(sp)
10004602:	0800                	addi	s0,sp,16
	taskENTER_CRITICAL();
10004604:	30047073          	csrci	mstatus,8
10004608:	1000c7b7          	lui	a5,0x1000c
1000460c:	c447a783          	lw	a5,-956(a5) # 1000bc44 <xCriticalNesting>
10004610:	00178713          	addi	a4,a5,1
10004614:	1000c7b7          	lui	a5,0x1000c
10004618:	c4e7a223          	sw	a4,-956(a5) # 1000bc44 <xCriticalNesting>
}
1000461c:	0001                	nop
1000461e:	40b2                	lw	ra,12(sp)
10004620:	4422                	lw	s0,8(sp)
10004622:	0141                	addi	sp,sp,16
10004624:	8082                	ret

10004626 <_dispatch_core_interrupt>:
//! to adapt for the target needs (and is responsible for any alignment constraint). In this case,
//! you may need to opt out this module. To do so, activate the `no-interrupts` feature of the
//! `riscv-rt` crate.

// In vectored mode, we also must provide a vector table
#[riscv::pac_enum(unsafe CoreInterruptNumber)]
10004626:	1141                	addi	sp,sp,-16
10004628:	c606                	sw	ra,12(sp)
1000462a:	862a                	mv	a2,a0
1000462c:	c232                	sw	a2,4(sp)
1000462e:	10009537          	lui	a0,0x10009
10004632:	64850513          	addi	a0,a0,1608 # 10009648 <__CORE_INTERRUPTS>
10004636:	45b1                	li	a1,12
10004638:	00000097          	auipc	ra,0x0
1000463c:	032080e7          	jalr	50(ra) # 1000466a <core::slice::<impl [T]>::get>
10004640:	c02a                	sw	a0,0(sp)
10004642:	4502                	lw	a0,0(sp)
10004644:	c511                	beqz	a0,10004650 <_dispatch_core_interrupt+0x2a>
10004646:	a009                	j	10004648 <_dispatch_core_interrupt+0x22>
10004648:	4502                	lw	a0,0(sp)
1000464a:	4108                	lw	a0,0(a0)
1000464c:	e519                	bnez	a0,1000465a <_dispatch_core_interrupt+0x34>
1000464e:	a009                	j	10004650 <_dispatch_core_interrupt+0x2a>
10004650:	ffffc097          	auipc	ra,0xffffc
10004654:	b20080e7          	jalr	-1248(ra) # 10000170 <MachineExternal>
10004658:	a031                	j	10004664 <_dispatch_core_interrupt+0x3e>
1000465a:	4502                	lw	a0,0(sp)
1000465c:	c42a                	sw	a0,8(sp)
1000465e:	4108                	lw	a0,0(a0)
10004660:	9502                	jalr	a0
10004662:	a009                	j	10004664 <_dispatch_core_interrupt+0x3e>
10004664:	40b2                	lw	ra,12(sp)
10004666:	0141                	addi	sp,sp,16
10004668:	8082                	ret

1000466a <core::slice::<impl [T]>::get>:
    /// assert_eq!(None, v.get(0..4));
    /// ```
    #[stable(feature = "rust1", since = "1.0.0")]
    #[inline]
    #[must_use]
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
1000466a:	1101                	addi	sp,sp,-32
1000466c:	ce06                	sw	ra,28(sp)
1000466e:	c632                	sw	a2,12(sp)
10004670:	862e                	mv	a2,a1
10004672:	85aa                	mv	a1,a0
10004674:	4532                	lw	a0,12(sp)
10004676:	c82e                	sw	a1,16(sp)
10004678:	ca32                	sw	a2,20(sp)
1000467a:	cc2a                	sw	a0,24(sp)
    where
        I: SliceIndex<Self>,
    {
        index.get(self)
1000467c:	00000097          	auipc	ra,0x0
10004680:	058080e7          	jalr	88(ra) # 100046d4 <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
10004684:	40f2                	lw	ra,28(sp)
10004686:	6105                	addi	sp,sp,32
10004688:	8082                	ret

1000468a <core::slice::<impl [T]>::get>:
    pub fn get<I>(&self, index: I) -> Option<&I::Output>
1000468a:	1101                	addi	sp,sp,-32
1000468c:	ce06                	sw	ra,28(sp)
1000468e:	c632                	sw	a2,12(sp)
10004690:	862e                	mv	a2,a1
10004692:	85aa                	mv	a1,a0
10004694:	4532                	lw	a0,12(sp)
10004696:	c82e                	sw	a1,16(sp)
10004698:	ca32                	sw	a2,20(sp)
1000469a:	cc2a                	sw	a0,24(sp)
        index.get(self)
1000469c:	00000097          	auipc	ra,0x0
100046a0:	00e080e7          	jalr	14(ra) # 100046aa <<usize as core::slice::index::SliceIndex<[T]>>::get>
    }
100046a4:	40f2                	lw	ra,28(sp)
100046a6:	6105                	addi	sp,sp,32
100046a8:	8082                	ret

100046aa <<usize as core::slice::index::SliceIndex<[T]>>::get>:
#[stable(feature = "slice_get_slice_impls", since = "1.15.0")]
unsafe impl<T> SliceIndex<[T]> for usize {
    type Output = T;

    #[inline]
    fn get(self, slice: &[T]) -> Option<&T> {
100046aa:	1101                	addi	sp,sp,-32
100046ac:	c42e                	sw	a1,8(sp)
100046ae:	c62a                	sw	a0,12(sp)
100046b0:	ca2a                	sw	a0,20(sp)
100046b2:	cc2e                	sw	a1,24(sp)
100046b4:	ce32                	sw	a2,28(sp)
        // SAFETY: `self` is checked to be in bounds.
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
100046b6:	00c56663          	bltu	a0,a2,100046c2 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
100046ba:	a009                	j	100046bc <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
100046bc:	4501                	li	a0,0
100046be:	c82a                	sw	a0,16(sp)
100046c0:	a039                	j	100046ce <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
100046c2:	4522                	lw	a0,8(sp)
100046c4:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
100046c6:	058a                	slli	a1,a1,0x2
100046c8:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
100046ca:	c82a                	sw	a0,16(sp)
100046cc:	a009                	j	100046ce <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
100046ce:	4542                	lw	a0,16(sp)
100046d0:	6105                	addi	sp,sp,32
100046d2:	8082                	ret

100046d4 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
    fn get(self, slice: &[T]) -> Option<&T> {
100046d4:	1101                	addi	sp,sp,-32
100046d6:	c42e                	sw	a1,8(sp)
100046d8:	c62a                	sw	a0,12(sp)
100046da:	ca2a                	sw	a0,20(sp)
100046dc:	cc2e                	sw	a1,24(sp)
100046de:	ce32                	sw	a2,28(sp)
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
100046e0:	00c56663          	bltu	a0,a2,100046ec <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
100046e4:	a009                	j	100046e6 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
100046e6:	4501                	li	a0,0
100046e8:	c82a                	sw	a0,16(sp)
100046ea:	a039                	j	100046f8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
100046ec:	4522                	lw	a0,8(sp)
100046ee:	45b2                	lw	a1,12(sp)
    unsafe { crate::intrinsics::offset(ptr, index) }
100046f0:	058a                	slli	a1,a1,0x2
100046f2:	952e                	add	a0,a0,a1
        if self < slice.len() { unsafe { Some(&*get_noubcheck(slice, self)) } } else { None }
100046f4:	c82a                	sw	a0,16(sp)
100046f6:	a009                	j	100046f8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
    }
100046f8:	4542                	lw	a0,16(sp)
100046fa:	6105                	addi	sp,sp,32
100046fc:	8082                	ret

100046fe <_dispatch_exception>:
///
/// This function must be called only from the [`crate::start_trap_rust`] function.
/// Do **NOT** call this function directly.
#[inline]
#[no_mangle]
pub unsafe extern "C" fn _dispatch_exception(trap_frame: &TrapFrame, code: usize) {
100046fe:	1101                	addi	sp,sp,-32
10004700:	ce06                	sw	ra,28(sp)
10004702:	862e                	mv	a2,a1
10004704:	c42a                	sw	a0,8(sp)
10004706:	c82a                	sw	a0,16(sp)
10004708:	ca32                	sw	a2,20(sp)
    extern "C" {
        fn ExceptionHandler(trap_frame: &TrapFrame);
    }
    match __EXCEPTIONS.get(code) {
1000470a:	10009537          	lui	a0,0x10009
1000470e:	67850513          	addi	a0,a0,1656 # 10009678 <__EXCEPTIONS>
10004712:	45c1                	li	a1,16
10004714:	00000097          	auipc	ra,0x0
10004718:	f76080e7          	jalr	-138(ra) # 1000468a <core::slice::<impl [T]>::get>
1000471c:	c62a                	sw	a0,12(sp)
1000471e:	4532                	lw	a0,12(sp)
10004720:	c511                	beqz	a0,1000472c <_dispatch_exception+0x2e>
10004722:	a009                	j	10004724 <_dispatch_exception+0x26>
10004724:	4532                	lw	a0,12(sp)
10004726:	4108                	lw	a0,0(a0)
10004728:	e901                	bnez	a0,10004738 <_dispatch_exception+0x3a>
1000472a:	a009                	j	1000472c <_dispatch_exception+0x2e>
1000472c:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
        _ => ExceptionHandler(trap_frame),
1000472e:	ffffc097          	auipc	ra,0xffffc
10004732:	a3e080e7          	jalr	-1474(ra) # 1000016c <Breakpoint>
10004736:	a039                	j	10004744 <_dispatch_exception+0x46>
10004738:	4522                	lw	a0,8(sp)
        Some(Some(handler)) => handler(trap_frame),
1000473a:	45b2                	lw	a1,12(sp)
1000473c:	cc2e                	sw	a1,24(sp)
1000473e:	418c                	lw	a1,0(a1)
10004740:	9582                	jalr	a1
10004742:	a009                	j	10004744 <_dispatch_exception+0x46>
    }
}
10004744:	40f2                	lw	ra,28(sp)
10004746:	6105                	addi	sp,sp,32
10004748:	8082                	ret

1000474a <riscv::register::mcause::read>:

        /// Reads the CSR.
        ///
        /// **WARNING**: panics on non-`riscv` targets.
        #[inline]
        pub fn read() -> $register {
1000474a:	7139                	addi	sp,sp,-64
                    core::arch::asm!(concat!("csrrs {0}, ", stringify!($csr_number), ", x0"), out(reg) r);
1000474c:	34202573          	csrr	a0,mcause
10004750:	de2a                	sw	a0,60(sp)
                    Ok(r)
10004752:	5572                	lw	a0,60(sp)
10004754:	ca2a                	sw	a0,20(sp)
10004756:	4599                	li	a1,6
10004758:	c82e                	sw	a1,16(sp)
        match self {
1000475a:	4542                	lw	a0,16(sp)
1000475c:	04b50063          	beq	a0,a1,1000479c <riscv::register::mcause::read+0x52>
10004760:	a009                	j	10004762 <riscv::register::mcause::read+0x18>
            Err(e) => unwrap_failed("called `Result::unwrap()` on an `Err` value", &e),
10004762:	5502                	lw	a0,32(sp)
10004764:	da2a                	sw	a0,52(sp)
10004766:	4572                	lw	a0,28(sp)
10004768:	d82a                	sw	a0,48(sp)
1000476a:	4562                	lw	a0,24(sp)
1000476c:	d62a                	sw	a0,44(sp)
1000476e:	4552                	lw	a0,20(sp)
10004770:	d42a                	sw	a0,40(sp)
10004772:	4542                	lw	a0,16(sp)
10004774:	d22a                	sw	a0,36(sp)
10004776:	10009537          	lui	a0,0x10009
1000477a:	6c850513          	addi	a0,a0,1736 # 100096c8 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.1>
1000477e:	100096b7          	lui	a3,0x10009
10004782:	6b868693          	addi	a3,a3,1720 # 100096b8 <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.0>
10004786:	10009737          	lui	a4,0x10009
1000478a:	73c70713          	addi	a4,a4,1852 # 1000973c <.Lanon.33b3e8d1fb16c9762000c97b8a97ff74.3>
1000478e:	02b00593          	li	a1,43
10004792:	1050                	addi	a2,sp,36
10004794:	00002097          	auipc	ra,0x2
10004798:	f7a080e7          	jalr	-134(ra) # 1000670e <core::result::unwrap_failed>
            Ok(t) => t,
1000479c:	4552                	lw	a0,20(sp)
1000479e:	dc2a                	sw	a0,56(sp)
            $register {
100047a0:	c62a                	sw	a0,12(sp)
                bits: unsafe { _read() },
            }
        }
100047a2:	4532                	lw	a0,12(sp)
100047a4:	6121                	addi	sp,sp,64
100047a6:	8082                	ret

100047a8 <riscv::register::mcause::Mcause::is_interrupt>:
        const _: () = assert!($bit < usize::BITS);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> bool {
100047a8:	1141                	addi	sp,sp,-16
100047aa:	c606                	sw	ra,12(sp)
100047ac:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit, 1) != 0
100047ae:	4108                	lw	a0,0(a0)
100047b0:	45fd                	li	a1,31
100047b2:	4605                	li	a2,1
100047b4:	00000097          	auipc	ra,0x0
100047b8:	06e080e7          	jalr	110(ra) # 10004822 <riscv::bits::bf_extract>
100047bc:	00a03533          	snez	a0,a0
            }
100047c0:	40b2                	lw	ra,12(sp)
100047c2:	0141                	addi	sp,sp,16
100047c4:	8082                	ret

100047c6 <riscv::register::mcause::Mcause::code>:
        const _: () = assert!($bit_start < $bit_end);

        impl $ty {
            $(#[$field_doc])+
            #[inline]
            pub fn $field(&self) -> usize {
100047c6:	1141                	addi	sp,sp,-16
100047c8:	c606                	sw	ra,12(sp)
100047ca:	c42a                	sw	a0,8(sp)
                $crate::bits::bf_extract(self.bits, $bit_start, $bit_end - $bit_start + 1)
100047cc:	4108                	lw	a0,0(a0)
100047ce:	4581                	li	a1,0
100047d0:	467d                	li	a2,31
100047d2:	00000097          	auipc	ra,0x0
100047d6:	050080e7          	jalr	80(ra) # 10004822 <riscv::bits::bf_extract>
            }
100047da:	40b2                	lw	ra,12(sp)
100047dc:	0141                	addi	sp,sp,16
100047de:	8082                	ret

100047e0 <riscv::register::mcause::Mcause::cause>:
    /// # Note
    ///
    /// This method returns a **raw trap cause**, which means that values are represented as `usize`.
    /// To get a target-specific trap cause, use [`Trap::try_into`] with your target-specific M-Mode trap cause types.
    #[inline]
    pub fn cause(&self) -> Trap<usize, usize> {
100047e0:	1101                	addi	sp,sp,-32
100047e2:	ce06                	sw	ra,28(sp)
100047e4:	c62a                	sw	a0,12(sp)
100047e6:	cc2a                	sw	a0,24(sp)
        if self.is_interrupt() {
100047e8:	00000097          	auipc	ra,0x0
100047ec:	fc0080e7          	jalr	-64(ra) # 100047a8 <riscv::register::mcause::Mcause::is_interrupt>
100047f0:	e919                	bnez	a0,10004806 <riscv::register::mcause::Mcause::cause+0x26>
100047f2:	a009                	j	100047f4 <riscv::register::mcause::Mcause::cause+0x14>
100047f4:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
        } else {
            Trap::Exception(self.code())
100047f6:	00000097          	auipc	ra,0x0
100047fa:	fd0080e7          	jalr	-48(ra) # 100047c6 <riscv::register::mcause::Mcause::code>
100047fe:	ca2a                	sw	a0,20(sp)
10004800:	4505                	li	a0,1
10004802:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10004804:	a811                	j	10004818 <riscv::register::mcause::Mcause::cause+0x38>
10004806:	4532                	lw	a0,12(sp)
            Trap::Interrupt(self.code())
10004808:	00000097          	auipc	ra,0x0
1000480c:	fbe080e7          	jalr	-66(ra) # 100047c6 <riscv::register::mcause::Mcause::code>
10004810:	ca2a                	sw	a0,20(sp)
10004812:	4501                	li	a0,0
10004814:	c82a                	sw	a0,16(sp)
        if self.is_interrupt() {
10004816:	a009                	j	10004818 <riscv::register::mcause::Mcause::cause+0x38>
        }
    }
10004818:	4542                	lw	a0,16(sp)
1000481a:	45d2                	lw	a1,20(sp)
1000481c:	40f2                	lw	ra,28(sp)
1000481e:	6105                	addi	sp,sp,32
10004820:	8082                	ret

10004822 <riscv::bits::bf_extract>:

/// Extract a value from a bitfield
///
/// Extracts `width` bits from bit offset `bit` and returns it shifted to bit 0.s
#[inline]
pub fn bf_extract(orig: usize, bit: usize, width: usize) -> usize {
10004822:	1141                	addi	sp,sp,-16
10004824:	86b2                	mv	a3,a2
10004826:	862e                	mv	a2,a1
10004828:	c02a                	sw	a0,0(sp)
1000482a:	c232                	sw	a2,4(sp)
1000482c:	c436                	sw	a3,8(sp)
1000482e:	4585                	li	a1,1
    let mask = (1 << width) - 1;
10004830:	00d595b3          	sll	a1,a1,a3
10004834:	15fd                	addi	a1,a1,-1
10004836:	c62e                	sw	a1,12(sp)
    (orig >> bit) & mask
10004838:	00c55533          	srl	a0,a0,a2
1000483c:	8d6d                	and	a0,a0,a1
}
1000483e:	0141                	addi	sp,sp,16
10004840:	8082                	ret

10004842 <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:

/// Convenience alias for the [Result](core::result::Result) type for the library.
pub type Result<T> = core::result::Result<T, Error>;

/// Represents error variants for the library.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10004842:	7159                	addi	sp,sp,-112
10004844:	d686                	sw	ra,108(sp)
10004846:	d42e                	sw	a1,40(sp)
10004848:	d62a                	sw	a0,44(sp)
1000484a:	c6aa                	sw	a0,76(sp)
1000484c:	c8ae                	sw	a1,80(sp)
1000484e:	4108                	lw	a0,0(a0)
10004850:	d82a                	sw	a0,48(sp)
10004852:	5542                	lw	a0,48(sp)
10004854:	050a                	slli	a0,a0,0x2
10004856:	100095b7          	lui	a1,0x10009
1000485a:	74c58593          	addi	a1,a1,1868 # 1000974c <.LJTI0_0>
1000485e:	952e                	add	a0,a0,a1
10004860:	4108                	lw	a0,0(a0)
10004862:	8502                	jr	a0
10004864:	0000                	unimp
10004866:	5522                	lw	a0,40(sp)
10004868:	55b2                	lw	a1,44(sp)
pub enum Error {
    /// Attempted out-of-bounds access.
    IndexOutOfBounds {
        index: usize,
1000486a:	00458793          	addi	a5,a1,4
1000486e:	cabe                	sw	a5,84(sp)
        min: usize,
10004870:	00858693          	addi	a3,a1,8
10004874:	ccb6                	sw	a3,88(sp)
        max: usize,
10004876:	05b1                	addi	a1,a1,12
10004878:	dc2e                	sw	a1,56(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
1000487a:	100095b7          	lui	a1,0x10009
1000487e:	7c458593          	addi	a1,a1,1988 # 100097c4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10004882:	860a                	mv	a2,sp
10004884:	ce0c                	sw	a1,24(a2)
10004886:	182c                	addi	a1,sp,56
10004888:	ca4c                	sw	a1,20(a2)
1000488a:	458d                	li	a1,3
1000488c:	ca0c                	sw	a1,16(a2)
1000488e:	10009737          	lui	a4,0x10009
10004892:	7bf70713          	addi	a4,a4,1983 # 100097bf <.Lanon.9f9c64543fd514a847959e619e9ac5e2.4>
10004896:	c658                	sw	a4,12(a2)
10004898:	10009837          	lui	a6,0x10009
1000489c:	7ac80813          	addi	a6,a6,1964 # 100097ac <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
100048a0:	01062423          	sw	a6,8(a2) # 1008 <.Lline_table_start0+0x2d5>
100048a4:	c254                	sw	a3,4(a2)
100048a6:	c20c                	sw	a1,0(a2)
100048a8:	100095b7          	lui	a1,0x10009
100048ac:	78458593          	addi	a1,a1,1924 # 10009784 <.LJTI0_0+0x38>
100048b0:	100096b7          	lui	a3,0x10009
100048b4:	7a468693          	addi	a3,a3,1956 # 100097a4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.1>
100048b8:	100098b7          	lui	a7,0x10009
100048bc:	7bc88893          	addi	a7,a7,1980 # 100097bc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.3>
100048c0:	4641                	li	a2,16
100048c2:	4715                	li	a4,5
100048c4:	00003097          	auipc	ra,0x3
100048c8:	974080e7          	jalr	-1676(ra) # 10007238 <core::fmt::Formatter::debug_struct_field3_finish>
100048cc:	02a10ba3          	sb	a0,55(sp)
100048d0:	aab9                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100048d2:	5522                	lw	a0,40(sp)
100048d4:	55b2                	lw	a1,44(sp)
    },
    /// Invalid field value.
    InvalidFieldValue {
        field: &'static str,
100048d6:	00c58793          	addi	a5,a1,12
100048da:	cebe                	sw	a5,92(sp)
        value: usize,
100048dc:	00458613          	addi	a2,a1,4
100048e0:	d0b2                	sw	a2,96(sp)
        bitmask: usize,
100048e2:	05a1                	addi	a1,a1,8
100048e4:	de2e                	sw	a1,60(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100048e6:	100096b7          	lui	a3,0x10009
100048ea:	7c468693          	addi	a3,a3,1988 # 100097c4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100048ee:	858a                	mv	a1,sp
100048f0:	cd94                	sw	a3,24(a1)
100048f2:	1874                	addi	a3,sp,60
100048f4:	c9d4                	sw	a3,20(a1)
100048f6:	469d                	li	a3,7
100048f8:	c994                	sw	a3,16(a1)
100048fa:	1000a6b7          	lui	a3,0x1000a
100048fe:	80168693          	addi	a3,a3,-2047 # 10009801 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
10004902:	c5d4                	sw	a3,12(a1)
10004904:	100096b7          	lui	a3,0x10009
10004908:	7ac68693          	addi	a3,a3,1964 # 100097ac <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
1000490c:	c594                	sw	a3,8(a1)
1000490e:	c1d0                	sw	a2,4(a1)
10004910:	4715                	li	a4,5
10004912:	c198                	sw	a4,0(a1)
10004914:	100095b7          	lui	a1,0x10009
10004918:	7d458593          	addi	a1,a1,2004 # 100097d4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.6>
1000491c:	100096b7          	lui	a3,0x10009
10004920:	7e568693          	addi	a3,a3,2021 # 100097e5 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10004924:	10009837          	lui	a6,0x10009
10004928:	7ec80813          	addi	a6,a6,2028 # 100097ec <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
1000492c:	100098b7          	lui	a7,0x10009
10004930:	7fc88893          	addi	a7,a7,2044 # 100097fc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10004934:	4645                	li	a2,17
10004936:	00003097          	auipc	ra,0x3
1000493a:	902080e7          	jalr	-1790(ra) # 10007238 <core::fmt::Formatter::debug_struct_field3_finish>
1000493e:	02a10ba3          	sb	a0,55(sp)
10004942:	a0f5                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004944:	5522                	lw	a0,40(sp)
10004946:	55b2                	lw	a1,44(sp)
    },
    /// Invalid value of a register field that does not match any known variants.
    InvalidFieldVariant { field: &'static str, value: usize },
10004948:	00858793          	addi	a5,a1,8
1000494c:	d2be                	sw	a5,100(sp)
1000494e:	0591                	addi	a1,a1,4
10004950:	c0ae                	sw	a1,64(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
10004952:	10009637          	lui	a2,0x10009
10004956:	7c460613          	addi	a2,a2,1988 # 100097c4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
1000495a:	858a                	mv	a1,sp
1000495c:	c590                	sw	a2,8(a1)
1000495e:	0090                	addi	a2,sp,64
10004960:	c1d0                	sw	a2,4(a1)
10004962:	4715                	li	a4,5
10004964:	c198                	sw	a4,0(a1)
10004966:	1000a5b7          	lui	a1,0x1000a
1000496a:	80858593          	addi	a1,a1,-2040 # 10009808 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.11>
1000496e:	100096b7          	lui	a3,0x10009
10004972:	7e568693          	addi	a3,a3,2021 # 100097e5 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.7>
10004976:	10009837          	lui	a6,0x10009
1000497a:	7ec80813          	addi	a6,a6,2028 # 100097ec <.Lanon.9f9c64543fd514a847959e619e9ac5e2.8>
1000497e:	100098b7          	lui	a7,0x10009
10004982:	7fc88893          	addi	a7,a7,2044 # 100097fc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
10004986:	464d                	li	a2,19
10004988:	00002097          	auipc	ra,0x2
1000498c:	7e4080e7          	jalr	2020(ra) # 1000716c <core::fmt::Formatter::debug_struct_field2_finish>
10004990:	02a10ba3          	sb	a0,55(sp)
10004994:	a869                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004996:	5522                	lw	a0,40(sp)
10004998:	55b2                	lw	a1,44(sp)
    /// Invalid value.
    InvalidValue { value: usize, bitmask: usize },
1000499a:	00458793          	addi	a5,a1,4
1000499e:	d4be                	sw	a5,104(sp)
100049a0:	05a1                	addi	a1,a1,8
100049a2:	c2ae                	sw	a1,68(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100049a4:	100095b7          	lui	a1,0x10009
100049a8:	7c458593          	addi	a1,a1,1988 # 100097c4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
100049ac:	860a                	mv	a2,sp
100049ae:	c60c                	sw	a1,8(a2)
100049b0:	00cc                	addi	a1,sp,68
100049b2:	c24c                	sw	a1,4(a2)
100049b4:	459d                	li	a1,7
100049b6:	c20c                	sw	a1,0(a2)
100049b8:	1000a5b7          	lui	a1,0x1000a
100049bc:	81b58593          	addi	a1,a1,-2021 # 1000981b <.Lanon.9f9c64543fd514a847959e619e9ac5e2.12>
100049c0:	100096b7          	lui	a3,0x10009
100049c4:	7fc68693          	addi	a3,a3,2044 # 100097fc <.Lanon.9f9c64543fd514a847959e619e9ac5e2.9>
100049c8:	10009837          	lui	a6,0x10009
100049cc:	7ac80813          	addi	a6,a6,1964 # 100097ac <.Lanon.9f9c64543fd514a847959e619e9ac5e2.2>
100049d0:	1000a8b7          	lui	a7,0x1000a
100049d4:	80188893          	addi	a7,a7,-2047 # 10009801 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.10>
100049d8:	4631                	li	a2,12
100049da:	4715                	li	a4,5
100049dc:	00002097          	auipc	ra,0x2
100049e0:	790080e7          	jalr	1936(ra) # 1000716c <core::fmt::Formatter::debug_struct_field2_finish>
100049e4:	02a10ba3          	sb	a0,55(sp)
100049e8:	a099                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100049ea:	5522                	lw	a0,40(sp)
100049ec:	55b2                	lw	a1,44(sp)
    /// Invalid value that does not match any known variants.
    InvalidVariant(usize),
100049ee:	0591                	addi	a1,a1,4
100049f0:	c4ae                	sw	a1,72(sp)
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
100049f2:	1000a5b7          	lui	a1,0x1000a
100049f6:	82758593          	addi	a1,a1,-2009 # 10009827 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.13>
100049fa:	10009737          	lui	a4,0x10009
100049fe:	7c470713          	addi	a4,a4,1988 # 100097c4 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.5>
10004a02:	4639                	li	a2,14
10004a04:	00b4                	addi	a3,sp,72
10004a06:	00003097          	auipc	ra,0x3
10004a0a:	932080e7          	jalr	-1742(ra) # 10007338 <core::fmt::Formatter::debug_tuple_field1_finish>
10004a0e:	02a10ba3          	sb	a0,55(sp)
10004a12:	a831                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004a14:	5522                	lw	a0,40(sp)
10004a16:	1000a5b7          	lui	a1,0x1000a
10004a1a:	83558593          	addi	a1,a1,-1995 # 10009835 <.Lanon.9f9c64543fd514a847959e619e9ac5e2.14>
10004a1e:	4635                	li	a2,13
10004a20:	00002097          	auipc	ra,0x2
10004a24:	736080e7          	jalr	1846(ra) # 10007156 <core::fmt::Formatter::write_str>
10004a28:	02a10ba3          	sb	a0,55(sp)
10004a2c:	a009                	j	10004a2e <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10004a2e:	03714503          	lbu	a0,55(sp)
10004a32:	50b6                	lw	ra,108(sp)
10004a34:	6165                	addi	sp,sp,112
10004a36:	8082                	ret

10004a38 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
    ($($T:ident)*) => {
        $(
            #[stable(feature = "rust1", since = "1.0.0")]
            impl fmt::Debug for $T {
                #[inline]
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10004a38:	1101                	addi	sp,sp,-32
10004a3a:	ce06                	sw	ra,28(sp)
10004a3c:	c42e                	sw	a1,8(sp)
10004a3e:	c62a                	sw	a0,12(sp)
10004a40:	ca2a                	sw	a0,20(sp)
10004a42:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10004a44:	0145c503          	lbu	a0,20(a1)
10004a48:	8941                	andi	a0,a0,16
10004a4a:	e909                	bnez	a0,10004a5c <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10004a4c:	a009                	j	10004a4e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
10004a4e:	4522                	lw	a0,8(sp)
                        fmt::LowerHex::fmt(self, f)
                    } else if f.debug_upper_hex() {
10004a50:	01454503          	lbu	a0,20(a0)
10004a54:	02057513          	andi	a0,a0,32
10004a58:	c919                	beqz	a0,10004a6e <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10004a5a:	a01d                	j	10004a80 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10004a5c:	45a2                	lw	a1,8(sp)
10004a5e:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10004a60:	00003097          	auipc	ra,0x3
10004a64:	522080e7          	jalr	1314(ra) # 10007f82 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10004a68:	00a109a3          	sb	a0,19(sp)
10004a6c:	a025                	j	10004a94 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10004a6e:	45a2                	lw	a1,8(sp)
10004a70:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
                    } else {
                        fmt::Display::fmt(self, f)
10004a72:	00003097          	auipc	ra,0x3
10004a76:	5dc080e7          	jalr	1500(ra) # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10004a7a:	00a109a3          	sb	a0,19(sp)
10004a7e:	a811                	j	10004a92 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10004a80:	45a2                	lw	a1,8(sp)
10004a82:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10004a84:	00003097          	auipc	ra,0x3
10004a88:	564080e7          	jalr	1380(ra) # 10007fe8 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10004a8c:	00a109a3          	sb	a0,19(sp)
10004a90:	a009                	j	10004a92 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10004a92:	a009                	j	10004a94 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                    }
                }
10004a94:	01314503          	lbu	a0,19(sp)
10004a98:	40f2                	lw	ra,28(sp)
10004a9a:	6105                	addi	sp,sp,32
10004a9c:	8082                	ret

10004a9e <core::ptr::read_volatile::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10004a9e:	7139                	addi	sp,sp,-64
10004aa0:	c42e                	sw	a1,8(sp)
10004aa2:	c62a                	sw	a0,12(sp)
10004aa4:	86b2                	mv	a3,a2
10004aa6:	c836                	sw	a3,16(sp)
10004aa8:	d62a                	sw	a0,44(sp)
10004aaa:	d82e                	sw	a1,48(sp)
10004aac:	02c10ba3          	sb	a2,55(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
10004ab0:	1000a537          	lui	a0,0x1000a
10004ab4:	86c50513          	addi	a0,a0,-1940 # 1000986c <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10004ab8:	dc2a                	sw	a0,56(sp)
10004aba:	0015d513          	srli	a0,a1,0x1
10004abe:	55555637          	lui	a2,0x55555
10004ac2:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10004ac6:	8d71                	and	a0,a0,a2
10004ac8:	8d89                	sub	a1,a1,a0
10004aca:	33333537          	lui	a0,0x33333
10004ace:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10004ad2:	00c5f533          	and	a0,a1,a2
10004ad6:	8189                	srli	a1,a1,0x2
10004ad8:	8df1                	and	a1,a1,a2
10004ada:	952e                	add	a0,a0,a1
10004adc:	00455593          	srli	a1,a0,0x4
10004ae0:	952e                	add	a0,a0,a1
10004ae2:	0f0f15b7          	lui	a1,0xf0f1
10004ae6:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
10004aea:	8d6d                	and	a0,a0,a1
10004aec:	010105b7          	lui	a1,0x1010
10004af0:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10004af4:	02b50533          	mul	a0,a0,a1
10004af8:	8161                	srli	a0,a0,0x18
10004afa:	de2a                	sw	a0,60(sp)
10004afc:	5572                	lw	a0,60(sp)
10004afe:	4585                	li	a1,1
        if !align.is_power_of_two() {
10004b00:	00b51b63          	bne	a0,a1,10004b16 <core::ptr::read_volatile::precondition_check+0x78>
10004b04:	a009                	j	10004b06 <core::ptr::read_volatile::precondition_check+0x68>
10004b06:	4532                	lw	a0,12(sp)
10004b08:	45a2                	lw	a1,8(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10004b0a:	862a                	mv	a2,a0
10004b0c:	c232                	sw	a2,4(sp)
        self.addr() & (align - 1) == 0
10004b0e:	15fd                	addi	a1,a1,-1
10004b10:	8d6d                	and	a0,a0,a1
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10004b12:	cd1d                	beqz	a0,10004b50 <core::ptr::read_volatile::precondition_check+0xb2>
10004b14:	a091                	j	10004b58 <core::ptr::read_volatile::precondition_check+0xba>
        Arguments { pieces, fmt: None, args: &[] }
10004b16:	1000a537          	lui	a0,0x1000a
10004b1a:	86c50513          	addi	a0,a0,-1940 # 1000986c <.Lanon.020bddc9f1e9bf5e26381305f2840689.1>
10004b1e:	ca2a                	sw	a0,20(sp)
10004b20:	4505                	li	a0,1
10004b22:	cc2a                	sw	a0,24(sp)
10004b24:	10009537          	lui	a0,0x10009
10004b28:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10004b2c:	b7850513          	addi	a0,a0,-1160
10004b30:	4148                	lw	a0,4(a0)
10004b32:	d22e                	sw	a1,36(sp)
10004b34:	d42a                	sw	a0,40(sp)
10004b36:	4511                	li	a0,4
10004b38:	ce2a                	sw	a0,28(sp)
10004b3a:	4501                	li	a0,0
10004b3c:	d02a                	sw	a0,32(sp)
            panic!("is_aligned_to: align is not a power-of-two");
10004b3e:	1000a5b7          	lui	a1,0x1000a
10004b42:	9d058593          	addi	a1,a1,-1584 # 100099d0 <.Lanon.020bddc9f1e9bf5e26381305f2840689.5>
10004b46:	0848                	addi	a0,sp,20
10004b48:	00002097          	auipc	ra,0x2
10004b4c:	a48080e7          	jalr	-1464(ra) # 10006590 <core::panicking::panic_fmt>
10004b50:	4542                	lw	a0,16(sp)
10004b52:	8905                	andi	a0,a0,1
10004b54:	e511                	bnez	a0,10004b60 <core::ptr::read_volatile::precondition_check+0xc2>
10004b56:	a011                	j	10004b5a <core::ptr::read_volatile::precondition_check+0xbc>
            ) => ub_checks::maybe_is_aligned_and_not_null(addr, align, is_zst)
10004b58:	a029                	j	10004b62 <core::ptr::read_volatile::precondition_check+0xc4>
10004b5a:	4512                	lw	a0,4(sp)
10004b5c:	ed09                	bnez	a0,10004b76 <core::ptr::read_volatile::precondition_check+0xd8>
10004b5e:	a011                	j	10004b62 <core::ptr::read_volatile::precondition_check+0xc4>
10004b60:	a819                	j	10004b76 <core::ptr::read_volatile::precondition_check+0xd8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10004b62:	1000a537          	lui	a0,0x1000a
10004b66:	87450513          	addi	a0,a0,-1932 # 10009874 <.Lanon.020bddc9f1e9bf5e26381305f2840689.2>
10004b6a:	0e300593          	li	a1,227
10004b6e:	00002097          	auipc	ra,0x2
10004b72:	ace080e7          	jalr	-1330(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10004b76:	6121                	addi	sp,sp,64
10004b78:	8082                	ret

10004b7a <core::alloc::layout::Layout::repeat_packed>:
    /// aligned.
    ///
    /// On arithmetic overflow, returns `LayoutError`.
    #[unstable(feature = "alloc_layout_extra", issue = "55724")]
    #[inline]
    pub const fn repeat_packed(&self, n: usize) -> Result<Self, LayoutError> {
10004b7a:	7139                	addi	sp,sp,-64
10004b7c:	862e                	mv	a2,a1
10004b7e:	c42a                	sw	a0,8(sp)
10004b80:	d22a                	sw	a0,36(sp)
10004b82:	d432                	sw	a2,40(sp)
        if let Some(size) = self.size.checked_mul(n) {
10004b84:	4148                	lw	a0,4(a0)
10004b86:	d62a                	sw	a0,44(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10004b88:	02c505b3          	mul	a1,a0,a2
10004b8c:	c62e                	sw	a1,12(sp)
10004b8e:	02c53533          	mulhu	a0,a0,a2
10004b92:	00a03633          	snez	a2,a0
10004b96:	02c109a3          	sb	a2,51(sp)
            (a as Self, b)
10004b9a:	da2e                	sw	a1,52(sp)
    if b {
10004b9c:	e50d                	bnez	a0,10004bc6 <core::alloc::layout::Layout::repeat_packed+0x4c>
10004b9e:	a009                	j	10004ba0 <core::alloc::layout::Layout::repeat_packed+0x26>
10004ba0:	4522                	lw	a0,8(sp)
10004ba2:	45b2                	lw	a1,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10004ba4:	ce2e                	sw	a1,28(sp)
10004ba6:	4585                	li	a1,1
10004ba8:	cc2e                	sw	a1,24(sp)
10004baa:	45f2                	lw	a1,28(sp)
10004bac:	c02e                	sw	a1,0(sp)
10004bae:	dc2e                	sw	a1,56(sp)
            // The safe constructor is called here to enforce the isize size limit.
            Layout::from_size_alignment(size, self.align)
10004bb0:	4108                	lw	a0,0(a0)
10004bb2:	c22a                	sw	a0,4(sp)
10004bb4:	de2a                	sw	a0,60(sp)
10004bb6:	d02a                	sw	a0,32(sp)
10004bb8:	5602                	lw	a2,32(sp)
10004bba:	80000537          	lui	a0,0x80000
        unsafe { unchecked_sub(isize::MAX as usize + 1, align.as_usize()) }
10004bbe:	8d11                	sub	a0,a0,a2
        if size > Self::max_size_for_align(align) {
10004bc0:	02b56263          	bltu	a0,a1,10004be4 <core::alloc::layout::Layout::repeat_packed+0x6a>
10004bc4:	a819                	j	10004bda <core::alloc::layout::Layout::repeat_packed+0x60>
        } else {
            Err(LayoutError)
10004bc6:	10009537          	lui	a0,0x10009
10004bca:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10004bce:	b7850513          	addi	a0,a0,-1160
10004bd2:	4148                	lw	a0,4(a0)
10004bd4:	c82e                	sw	a1,16(sp)
10004bd6:	ca2a                	sw	a0,20(sp)
        if let Some(size) = self.size.checked_mul(n) {
10004bd8:	a00d                	j	10004bfa <core::alloc::layout::Layout::repeat_packed+0x80>
10004bda:	4502                	lw	a0,0(sp)
10004bdc:	4592                	lw	a1,4(sp)
        Ok(Layout { size, align })
10004bde:	c82e                	sw	a1,16(sp)
10004be0:	ca2a                	sw	a0,20(sp)
    }
10004be2:	a819                	j	10004bf8 <core::alloc::layout::Layout::repeat_packed+0x7e>
            return Err(LayoutError);
10004be4:	10009537          	lui	a0,0x10009
10004be8:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10004bec:	b7850513          	addi	a0,a0,-1160
10004bf0:	4148                	lw	a0,4(a0)
10004bf2:	c82e                	sw	a1,16(sp)
10004bf4:	ca2a                	sw	a0,20(sp)
    }
10004bf6:	a009                	j	10004bf8 <core::alloc::layout::Layout::repeat_packed+0x7e>
        if let Some(size) = self.size.checked_mul(n) {
10004bf8:	a009                	j	10004bfa <core::alloc::layout::Layout::repeat_packed+0x80>
        }
    }
10004bfa:	4542                	lw	a0,16(sp)
10004bfc:	45d2                	lw	a1,20(sp)
10004bfe:	6121                	addi	sp,sp,64
10004c00:	8082                	ret

10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10004c02:	1141                	addi	sp,sp,-16
10004c04:	c606                	sw	ra,12(sp)
10004c06:	c22a                	sw	a0,4(sp)
10004c08:	c42e                	sw	a1,8(sp)
            ) => Layout::is_size_align_valid(size, align)
10004c0a:	00003097          	auipc	ra,0x3
10004c0e:	318080e7          	jalr	792(ra) # 10007f22 <core::alloc::layout::Layout::is_size_align_valid>
10004c12:	ed01                	bnez	a0,10004c2a <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10004c14:	a009                	j	10004c16 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10004c16:	1000a537          	lui	a0,0x1000a
10004c1a:	9e050513          	addi	a0,a0,-1568 # 100099e0 <.Lanon.020bddc9f1e9bf5e26381305f2840689.12>
10004c1e:	11900593          	li	a1,281
10004c22:	00002097          	auipc	ra,0x2
10004c26:	a1a080e7          	jalr	-1510(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10004c2a:	40b2                	lw	ra,12(sp)
10004c2c:	0141                	addi	sp,sp,16
10004c2e:	8082                	ret

10004c30 <core::alloc::layout::Layout::size>:
    pub const fn size(&self) -> usize {
10004c30:	1141                	addi	sp,sp,-16
10004c32:	c62a                	sw	a0,12(sp)
        self.size
10004c34:	4148                	lw	a0,4(a0)
    }
10004c36:	0141                	addi	sp,sp,16
10004c38:	8082                	ret

10004c3a <core::alloc::layout::Layout::repeat>:
    pub const fn repeat(&self, n: usize) -> Result<(Self, usize), LayoutError> {
10004c3a:	711d                	addi	sp,sp,-96
10004c3c:	ce86                	sw	ra,92(sp)
10004c3e:	c432                	sw	a2,8(sp)
10004c40:	c62a                	sw	a0,12(sp)
10004c42:	de2e                	sw	a1,60(sp)
10004c44:	c0b2                	sw	a2,64(sp)
        let new_size = self.size_rounded_up_to_custom_align(self.align);
10004c46:	4188                	lw	a0,0(a1)
10004c48:	c2aa                	sw	a0,68(sp)
10004c4a:	da2a                	sw	a0,52(sp)
10004c4c:	56d2                	lw	a3,52(sp)
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10004c4e:	41c8                	lw	a0,4(a1)
            let align_m1 = unchecked_sub(align.as_usize(), 1);
10004c50:	9536                	add	a0,a0,a3
            let size_rounded_up = unchecked_add(self.size, align_m1) & !align_m1;
10004c52:	157d                	addi	a0,a0,-1
10004c54:	4601                	li	a2,0
10004c56:	8e15                	sub	a2,a2,a3
10004c58:	8d71                	and	a0,a0,a2
10004c5a:	c82a                	sw	a0,16(sp)
10004c5c:	c4aa                	sw	a0,72(sp)
        self.align.as_usize()
10004c5e:	4188                	lw	a0,0(a1)
10004c60:	dc2a                	sw	a0,56(sp)
10004c62:	5562                	lw	a0,56(sp)
10004c64:	ca2a                	sw	a0,20(sp)
10004c66:	c6aa                	sw	a0,76(sp)
            if ::core::ub_checks::$kind() {
10004c68:	a009                	j	10004c6a <core::alloc::layout::Layout::repeat+0x30>
10004c6a:	45d2                	lw	a1,20(sp)
10004c6c:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10004c6e:	00000097          	auipc	ra,0x0
10004c72:	f94080e7          	jalr	-108(ra) # 10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10004c76:	a009                	j	10004c78 <core::alloc::layout::Layout::repeat+0x3e>
10004c78:	45a2                	lw	a1,8(sp)
10004c7a:	4552                	lw	a0,20(sp)
10004c7c:	4642                	lw	a2,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10004c7e:	ce32                	sw	a2,28(sp)
10004c80:	cc2a                	sw	a0,24(sp)
10004c82:	0828                	addi	a0,sp,24
        if let Ok(repeated) = padded.repeat_packed(n) {
10004c84:	00000097          	auipc	ra,0x0
10004c88:	ef6080e7          	jalr	-266(ra) # 10004b7a <core::alloc::layout::Layout::repeat_packed>
10004c8c:	d02a                	sw	a0,32(sp)
10004c8e:	d22e                	sw	a1,36(sp)
10004c90:	5502                	lw	a0,32(sp)
10004c92:	c505                	beqz	a0,10004cba <core::alloc::layout::Layout::repeat+0x80>
10004c94:	a009                	j	10004c96 <core::alloc::layout::Layout::repeat+0x5c>
10004c96:	45b2                	lw	a1,12(sp)
10004c98:	4542                	lw	a0,16(sp)
10004c9a:	5682                	lw	a3,32(sp)
10004c9c:	5612                	lw	a2,36(sp)
10004c9e:	c8b6                	sw	a3,80(sp)
10004ca0:	cab2                	sw	a2,84(sp)
10004ca2:	0838                	addi	a4,sp,24
            Ok((repeated, padded.size()))
10004ca4:	ccba                	sw	a4,88(sp)
10004ca6:	d436                	sw	a3,40(sp)
10004ca8:	d632                	sw	a2,44(sp)
10004caa:	d82a                	sw	a0,48(sp)
10004cac:	5542                	lw	a0,48(sp)
10004cae:	c588                	sw	a0,8(a1)
10004cb0:	5532                	lw	a0,44(sp)
10004cb2:	c1c8                	sw	a0,4(a1)
10004cb4:	5522                	lw	a0,40(sp)
10004cb6:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10004cb8:	a029                	j	10004cc2 <core::alloc::layout::Layout::repeat+0x88>
10004cba:	45b2                	lw	a1,12(sp)
10004cbc:	4501                	li	a0,0
            Err(LayoutError)
10004cbe:	c188                	sw	a0,0(a1)
        if let Ok(repeated) = padded.repeat_packed(n) {
10004cc0:	a009                	j	10004cc2 <core::alloc::layout::Layout::repeat+0x88>
    }
10004cc2:	40f6                	lw	ra,92(sp)
10004cc4:	6125                	addi	sp,sp,96
10004cc6:	8082                	ret

10004cc8 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
        fn runtime$(<$($binders)*>)?($($arg: $ty),*) $( -> $ret )? {
10004cc8:	7139                	addi	sp,sp,-64
10004cca:	ce2a                	sw	a0,28(sp)
10004ccc:	d02e                	sw	a1,32(sp)
10004cce:	d232                	sw	a2,36(sp)
10004cd0:	d436                	sw	a3,40(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10004cd2:	872a                	mv	a4,a0
10004cd4:	c23a                	sw	a4,4(sp)
10004cd6:	d62a                	sw	a0,44(sp)
10004cd8:	852e                	mv	a0,a1
10004cda:	c42a                	sw	a0,8(sp)
10004cdc:	d82e                	sw	a1,48(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
10004cde:	02d605b3          	mul	a1,a2,a3
10004ce2:	c62e                	sw	a1,12(sp)
10004ce4:	02d63533          	mulhu	a0,a2,a3
10004ce8:	00a03633          	snez	a2,a0
10004cec:	02c10ba3          	sb	a2,55(sp)
            (a as Self, b)
10004cf0:	dc2e                	sw	a1,56(sp)
    if b {
10004cf2:	ed11                	bnez	a0,10004d0e <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
10004cf4:	a009                	j	10004cf6 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
10004cf6:	4512                	lw	a0,4(sp)
10004cf8:	45a2                	lw	a1,8(sp)
10004cfa:	4632                	lw	a2,12(sp)
            if intrinsics::unlikely(b) { None } else { Some(a) }
10004cfc:	ca32                	sw	a2,20(sp)
10004cfe:	4605                	li	a2,1
10004d00:	c832                	sw	a2,16(sp)
            let Some(size) = size.checked_mul(count) else {
10004d02:	4652                	lw	a2,20(sp)
10004d04:	c032                	sw	a2,0(sp)
10004d06:	de32                	sw	a2,60(sp)
                if self < other {
10004d08:	02b56263          	bltu	a0,a1,10004d2c <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
10004d0c:	a819                	j	10004d22 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
                crate::panicking::panic_nounwind(
10004d0e:	1000a537          	lui	a0,0x1000a
10004d12:	af950513          	addi	a0,a0,-1287 # 10009af9 <.Lanon.020bddc9f1e9bf5e26381305f2840689.15>
10004d16:	03d00593          	li	a1,61
10004d1a:	00002097          	auipc	ra,0x2
10004d1e:	922080e7          	jalr	-1758(ra) # 1000663c <core::panicking::panic_nounwind>
10004d22:	4512                	lw	a0,4(sp)
10004d24:	45a2                	lw	a1,8(sp)
                    self - other
10004d26:	8d0d                	sub	a0,a0,a1
10004d28:	cc2a                	sw	a0,24(sp)
                if self < other {
10004d2a:	a031                	j	10004d36 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10004d2c:	4522                	lw	a0,8(sp)
10004d2e:	4592                	lw	a1,4(sp)
                    other - self
10004d30:	8d0d                	sub	a0,a0,a1
10004d32:	cc2a                	sw	a0,24(sp)
                if self < other {
10004d34:	a009                	j	10004d36 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10004d36:	4582                	lw	a1,0(sp)
            diff >= size
10004d38:	4562                	lw	a0,24(sp)
10004d3a:	00b53533          	sltu	a0,a0,a1
10004d3e:	00154513          	xori	a0,a0,1
        }
10004d42:	6121                	addi	sp,sp,64
10004d44:	8082                	ret

10004d46 <<T as core::convert::Into<U>>::into>:
    ///
    /// That is, this conversion is whatever the implementation of
    /// <code>[From]&lt;T&gt; for U</code> chooses to do.
    #[inline]
    #[track_caller]
    fn into(self) -> U {
10004d46:	1141                	addi	sp,sp,-16
10004d48:	c606                	sw	ra,12(sp)
10004d4a:	c22e                	sw	a1,4(sp)
10004d4c:	c432                	sw	a2,8(sp)
        U::from(self)
10004d4e:	00001097          	auipc	ra,0x1
10004d52:	c2e080e7          	jalr	-978(ra) # 1000597c <<alloc::string::String as core::convert::From<&str>>::from>
    }
10004d56:	40b2                	lw	ra,12(sp)
10004d58:	0141                	addi	sp,sp,16
10004d5a:	8082                	ret

10004d5c <alloc::alloc::alloc_zeroed>:
pub unsafe fn alloc_zeroed(layout: Layout) -> *mut u8 {
10004d5c:	1101                	addi	sp,sp,-32
10004d5e:	ce06                	sw	ra,28(sp)
10004d60:	c02a                	sw	a0,0(sp)
10004d62:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10004d64:	1000c537          	lui	a0,0x1000c
10004d68:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004d6c:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10004d6e:	a009                	j	10004d70 <alloc::alloc::alloc_zeroed+0x14>
                precondition_check($($arg,)*);
10004d70:	1000c537          	lui	a0,0x1000c
10004d74:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004d78:	4585                	li	a1,1
10004d7a:	4601                	li	a2,0
10004d7c:	00000097          	auipc	ra,0x0
10004d80:	d22080e7          	jalr	-734(ra) # 10004a9e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10004d84:	a009                	j	10004d86 <alloc::alloc::alloc_zeroed+0x2a>
        intrinsics::volatile_load(src)
10004d86:	1000c537          	lui	a0,0x1000c
10004d8a:	ce954503          	lbu	a0,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004d8e:	00a109a3          	sb	a0,19(sp)
10004d92:	858a                	mv	a1,sp
        __rust_alloc_zeroed(layout.size(), layout.align())
10004d94:	ca2e                	sw	a1,20(sp)
        self.size
10004d96:	4512                	lw	a0,4(sp)
10004d98:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10004d9a:	4582                	lw	a1,0(sp)
10004d9c:	c42e                	sw	a1,8(sp)
10004d9e:	45a2                	lw	a1,8(sp)
10004da0:	ffffb097          	auipc	ra,0xffffb
10004da4:	7c8080e7          	jalr	1992(ra) # 10000568 <__rust_alloc_zeroed>
}
10004da8:	40f2                	lw	ra,28(sp)
10004daa:	6105                	addi	sp,sp,32
10004dac:	8082                	ret

10004dae <alloc::alloc::exchange_malloc>:
unsafe fn exchange_malloc(size: usize, align: usize) -> *mut u8 {
10004dae:	7179                	addi	sp,sp,-48
10004db0:	d606                	sw	ra,44(sp)
10004db2:	c02e                	sw	a1,0(sp)
10004db4:	c22a                	sw	a0,4(sp)
10004db6:	c82a                	sw	a0,16(sp)
10004db8:	ca2e                	sw	a1,20(sp)
10004dba:	4505                	li	a0,1
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10004dbc:	cc2a                	sw	a0,24(sp)
10004dbe:	a009                	j	10004dc0 <alloc::alloc::exchange_malloc+0x12>
10004dc0:	4582                	lw	a1,0(sp)
10004dc2:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10004dc4:	00000097          	auipc	ra,0x0
10004dc8:	e3e080e7          	jalr	-450(ra) # 10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10004dcc:	a009                	j	10004dce <alloc::alloc::exchange_malloc+0x20>
10004dce:	4612                	lw	a2,4(sp)
10004dd0:	4582                	lw	a1,0(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10004dd2:	ce2e                	sw	a1,28(sp)
10004dd4:	d032                	sw	a2,32(sp)
10004dd6:	4505                	li	a0,1
10004dd8:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10004dda:	00000097          	auipc	ra,0x0
10004dde:	07e080e7          	jalr	126(ra) # 10004e58 <alloc::alloc::Global::alloc_impl>
10004de2:	c42a                	sw	a0,8(sp)
10004de4:	c62e                	sw	a1,12(sp)
    match Global.allocate(layout) {
10004de6:	4522                	lw	a0,8(sp)
10004de8:	c909                	beqz	a0,10004dfa <alloc::alloc::exchange_malloc+0x4c>
10004dea:	a009                	j	10004dec <alloc::alloc::exchange_malloc+0x3e>
        Ok(ptr) => ptr.as_mut_ptr(),
10004dec:	4522                	lw	a0,8(sp)
10004dee:	45b2                	lw	a1,12(sp)
10004df0:	d22a                	sw	a0,36(sp)
10004df2:	d42e                	sw	a1,40(sp)
}
10004df4:	50b2                	lw	ra,44(sp)
10004df6:	6145                	addi	sp,sp,48
10004df8:	8082                	ret
10004dfa:	4592                	lw	a1,4(sp)
10004dfc:	4502                	lw	a0,0(sp)
        Err(_) => handle_alloc_error(layout),
10004dfe:	00001097          	auipc	ra,0x1
10004e02:	f48080e7          	jalr	-184(ra) # 10005d46 <alloc::alloc::handle_alloc_error>

10004e06 <alloc::alloc::alloc>:
pub unsafe fn alloc(layout: Layout) -> *mut u8 {
10004e06:	1101                	addi	sp,sp,-32
10004e08:	ce06                	sw	ra,28(sp)
10004e0a:	c02a                	sw	a0,0(sp)
10004e0c:	c22e                	sw	a1,4(sp)
pub unsafe fn read_volatile<T>(src: *const T) -> T {
10004e0e:	1000c537          	lui	a0,0x1000c
10004e12:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004e16:	c62a                	sw	a0,12(sp)
            if ::core::ub_checks::$kind() {
10004e18:	a009                	j	10004e1a <alloc::alloc::alloc+0x14>
                precondition_check($($arg,)*);
10004e1a:	1000c537          	lui	a0,0x1000c
10004e1e:	ce950513          	addi	a0,a0,-791 # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004e22:	4585                	li	a1,1
10004e24:	4601                	li	a2,0
10004e26:	00000097          	auipc	ra,0x0
10004e2a:	c78080e7          	jalr	-904(ra) # 10004a9e <core::ptr::read_volatile::precondition_check>
            if ::core::ub_checks::$kind() {
10004e2e:	a009                	j	10004e30 <alloc::alloc::alloc+0x2a>
        intrinsics::volatile_load(src)
10004e30:	1000c537          	lui	a0,0x1000c
10004e34:	ce954503          	lbu	a0,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10004e38:	00a109a3          	sb	a0,19(sp)
10004e3c:	858a                	mv	a1,sp
        __rust_alloc(layout.size(), layout.align())
10004e3e:	ca2e                	sw	a1,20(sp)
        self.size
10004e40:	4512                	lw	a0,4(sp)
10004e42:	cc2e                	sw	a1,24(sp)
        self.align.as_usize()
10004e44:	4582                	lw	a1,0(sp)
10004e46:	c42e                	sw	a1,8(sp)
10004e48:	45a2                	lw	a1,8(sp)
10004e4a:	ffffb097          	auipc	ra,0xffffb
10004e4e:	674080e7          	jalr	1652(ra) # 100004be <__rust_alloc>
}
10004e52:	40f2                	lw	ra,28(sp)
10004e54:	6105                	addi	sp,sp,32
10004e56:	8082                	ret

10004e58 <alloc::alloc::Global::alloc_impl>:
    fn alloc_impl(&self, layout: Layout, zeroed: bool) -> Result<NonNull<[u8]>, AllocError> {
10004e58:	7175                	addi	sp,sp,-144
10004e5a:	c706                	sw	ra,140(sp)
10004e5c:	8736                	mv	a4,a3
10004e5e:	ca3a                	sw	a4,20(sp)
10004e60:	ce2e                	sw	a1,28(sp)
10004e62:	d032                	sw	a2,32(sp)
10004e64:	de2a                	sw	a0,60(sp)
10004e66:	04d10123          	sb	a3,66(sp)
10004e6a:	4501                	li	a0,0
    pub const fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> Self {
10004e6c:	c2aa                	sw	a0,68(sp)
pub const fn slice_from_raw_parts_mut<T>(data: *mut T, len: usize) -> *mut [T] {
10004e6e:	c4aa                	sw	a0,72(sp)
10004e70:	0868                	addi	a0,sp,28
        match layout.size() {
10004e72:	caaa                	sw	a0,84(sp)
        self.size
10004e74:	5502                	lw	a0,32(sp)
10004e76:	cc2a                	sw	a0,24(sp)
10004e78:	ccaa                	sw	a0,88(sp)
10004e7a:	ed11                	bnez	a0,10004e96 <alloc::alloc::Global::alloc_impl+0x3e>
10004e7c:	a009                	j	10004e7e <alloc::alloc::Global::alloc_impl+0x26>
10004e7e:	0868                	addi	a0,sp,28
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10004e80:	ceaa                	sw	a0,92(sp)
        NonNull::without_provenance(self.align.as_nonzero())
10004e82:	4572                	lw	a0,28(sp)
10004e84:	c62a                	sw	a0,12(sp)
10004e86:	85aa                	mv	a1,a0
10004e88:	c82e                	sw	a1,16(sp)
        unsafe { NonNull { pointer } }
10004e8a:	d0aa                	sw	a0,96(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10004e8c:	d2aa                	sw	a0,100(sp)
10004e8e:	d4aa                	sw	a0,104(sp)
10004e90:	4501                	li	a0,0
10004e92:	d6aa                	sw	a0,108(sp)
10004e94:	a029                	j	10004e9e <alloc::alloc::Global::alloc_impl+0x46>
10004e96:	4552                	lw	a0,20(sp)
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10004e98:	8905                	andi	a0,a0,1
10004e9a:	e915                	bnez	a0,10004ece <alloc::alloc::Global::alloc_impl+0x76>
10004e9c:	a00d                	j	10004ebe <alloc::alloc::Global::alloc_impl+0x66>
10004e9e:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
10004ea0:	00001097          	auipc	ra,0x1
10004ea4:	934080e7          	jalr	-1740(ra) # 100057d4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10004ea8:	a009                	j	10004eaa <alloc::alloc::Global::alloc_impl+0x52>
10004eaa:	4532                	lw	a0,12(sp)
            0 => Ok(NonNull::slice_from_raw_parts(layout.dangling(), 0)),
10004eac:	d22a                	sw	a0,36(sp)
10004eae:	4501                	li	a0,0
10004eb0:	d42a                	sw	a0,40(sp)
10004eb2:	a009                	j	10004eb4 <alloc::alloc::Global::alloc_impl+0x5c>
    }
10004eb4:	5512                	lw	a0,36(sp)
10004eb6:	55a2                	lw	a1,40(sp)
10004eb8:	40ba                	lw	ra,140(sp)
10004eba:	6149                	addi	sp,sp,144
10004ebc:	8082                	ret
                let raw_ptr = if zeroed { alloc_zeroed(layout) } else { alloc(layout) };
10004ebe:	4572                	lw	a0,28(sp)
10004ec0:	5582                	lw	a1,32(sp)
10004ec2:	00000097          	auipc	ra,0x0
10004ec6:	f44080e7          	jalr	-188(ra) # 10004e06 <alloc::alloc::alloc>
10004eca:	d62a                	sw	a0,44(sp)
10004ecc:	a809                	j	10004ede <alloc::alloc::Global::alloc_impl+0x86>
10004ece:	4572                	lw	a0,28(sp)
10004ed0:	5582                	lw	a1,32(sp)
10004ed2:	00000097          	auipc	ra,0x0
10004ed6:	e8a080e7          	jalr	-374(ra) # 10004d5c <alloc::alloc::alloc_zeroed>
10004eda:	d62a                	sw	a0,44(sp)
10004edc:	a009                	j	10004ede <alloc::alloc::Global::alloc_impl+0x86>
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10004ede:	5532                	lw	a0,44(sp)
10004ee0:	c42a                	sw	a0,8(sp)
10004ee2:	d8aa                	sw	a0,112(sp)
        if !ptr.is_null() {
10004ee4:	ed19                	bnez	a0,10004f02 <alloc::alloc::Global::alloc_impl+0xaa>
10004ee6:	a009                	j	10004ee8 <alloc::alloc::Global::alloc_impl+0x90>
10004ee8:	4501                	li	a0,0
            None
10004eea:	dc2a                	sw	a0,56(sp)
            None => Err(err),
10004eec:	da2a                	sw	a0,52(sp)
            Err(e) => Err(From::from(e)),
10004eee:	10009537          	lui	a0,0x10009
10004ef2:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10004ef6:	b7850513          	addi	a0,a0,-1160
10004efa:	4148                	lw	a0,4(a0)
10004efc:	d22e                	sw	a1,36(sp)
10004efe:	d42a                	sw	a0,40(sp)
    }
10004f00:	bf55                	j	10004eb4 <alloc::alloc::Global::alloc_impl+0x5c>
10004f02:	a009                	j	10004f04 <alloc::alloc::Global::alloc_impl+0xac>
10004f04:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10004f06:	00001097          	auipc	ra,0x1
10004f0a:	8ce080e7          	jalr	-1842(ra) # 100057d4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10004f0e:	a009                	j	10004f10 <alloc::alloc::Global::alloc_impl+0xb8>
10004f10:	4562                	lw	a0,24(sp)
10004f12:	45a2                	lw	a1,8(sp)
            Some(unsafe { Self::new_unchecked(ptr) })
10004f14:	dc2e                	sw	a1,56(sp)
            Some(v) => Ok(v),
10004f16:	55e2                	lw	a1,56(sp)
10004f18:	daae                	sw	a1,116(sp)
10004f1a:	da2e                	sw	a1,52(sp)
            Ok(v) => ControlFlow::Continue(v),
10004f1c:	55d2                	lw	a1,52(sp)
10004f1e:	dcae                	sw	a1,120(sp)
10004f20:	d82e                	sw	a1,48(sp)
                let ptr = NonNull::new(raw_ptr).ok_or(AllocError)?;
10004f22:	55c2                	lw	a1,48(sp)
10004f24:	c22e                	sw	a1,4(sp)
10004f26:	deae                	sw	a1,124(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10004f28:	c12e                	sw	a1,128(sp)
10004f2a:	c32e                	sw	a1,132(sp)
10004f2c:	c52a                	sw	a0,136(sp)
10004f2e:	a009                	j	10004f30 <alloc::alloc::Global::alloc_impl+0xd8>
10004f30:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10004f32:	00001097          	auipc	ra,0x1
10004f36:	8a2080e7          	jalr	-1886(ra) # 100057d4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
10004f3a:	a009                	j	10004f3c <alloc::alloc::Global::alloc_impl+0xe4>
10004f3c:	4562                	lw	a0,24(sp)
10004f3e:	4592                	lw	a1,4(sp)
                Ok(NonNull::slice_from_raw_parts(ptr, size))
10004f40:	d22e                	sw	a1,36(sp)
10004f42:	d42a                	sw	a0,40(sp)
            },
10004f44:	bf85                	j	10004eb4 <alloc::alloc::Global::alloc_impl+0x5c>

10004f46 <alloc::raw_vec::RawVecInner<A>::deallocate>:
    /// This function deallocates the owned allocation, but does not update `ptr` or `cap` to
    /// prevent double-free or use-after-free. Essentially, do not do anything with the caller
    /// after this function returns.
    /// Ideally this function would take `self` by move, but it cannot because it exists to be
    /// called from a `Drop` impl.
    unsafe fn deallocate(&mut self, elem_layout: Layout) {
10004f46:	7179                	addi	sp,sp,-48
10004f48:	d606                	sw	ra,44(sp)
10004f4a:	86b2                	mv	a3,a2
10004f4c:	862e                	mv	a2,a1
10004f4e:	85aa                	mv	a1,a0
10004f50:	c22e                	sw	a1,4(sp)
10004f52:	ca2e                	sw	a1,20(sp)
10004f54:	cc32                	sw	a2,24(sp)
10004f56:	ce36                	sw	a3,28(sp)
10004f58:	0028                	addi	a0,sp,8
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
10004f5a:	00000097          	auipc	ra,0x0
10004f5e:	02e080e7          	jalr	46(ra) # 10004f88 <alloc::raw_vec::RawVecInner<A>::current_memory>
10004f62:	4532                	lw	a0,12(sp)
10004f64:	cd19                	beqz	a0,10004f82 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
10004f66:	a009                	j	10004f68 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
10004f68:	4512                	lw	a0,4(sp)
10004f6a:	45a2                	lw	a1,8(sp)
10004f6c:	d02e                	sw	a1,32(sp)
10004f6e:	4632                	lw	a2,12(sp)
10004f70:	46c2                	lw	a3,16(sp)
10004f72:	d232                	sw	a2,36(sp)
10004f74:	d436                	sw	a3,40(sp)
            unsafe {
                self.alloc.deallocate(ptr, layout);
10004f76:	0521                	addi	a0,a0,8
10004f78:	00000097          	auipc	ra,0x0
10004f7c:	2b4080e7          	jalr	692(ra) # 1000522c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
        if let Some((ptr, layout)) = self.current_memory(elem_layout) {
10004f80:	a009                	j	10004f82 <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
            }
        }
    }
10004f82:	50b2                	lw	ra,44(sp)
10004f84:	6145                	addi	sp,sp,48
10004f86:	8082                	ret

10004f88 <alloc::raw_vec::RawVecInner<A>::current_memory>:
    fn current_memory(&self, elem_layout: Layout) -> Option<(NonNull<u8>, Layout)> {
10004f88:	7159                	addi	sp,sp,-112
10004f8a:	d686                	sw	ra,108(sp)
10004f8c:	c82e                	sw	a1,16(sp)
10004f8e:	ca2a                	sw	a0,20(sp)
10004f90:	ce32                	sw	a2,28(sp)
10004f92:	d036                	sw	a3,32(sp)
10004f94:	de2e                	sw	a1,60(sp)
10004f96:	0868                	addi	a0,sp,28
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10004f98:	c0aa                	sw	a0,64(sp)
        self.size
10004f9a:	5502                	lw	a0,32(sp)
10004f9c:	cc2a                	sw	a0,24(sp)
10004f9e:	c2aa                	sw	a0,68(sp)
10004fa0:	e511                	bnez	a0,10004fac <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
10004fa2:	a009                	j	10004fa4 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10004fa4:	45d2                	lw	a1,20(sp)
10004fa6:	4501                	li	a0,0
            None
10004fa8:	c1c8                	sw	a0,4(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10004faa:	a839                	j	10004fc8 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
10004fac:	4542                	lw	a0,16(sp)
10004fae:	4108                	lw	a0,0(a0)
10004fb0:	c4aa                	sw	a0,72(sp)
10004fb2:	e119                	bnez	a0,10004fb8 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10004fb4:	a009                	j	10004fb6 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10004fb6:	b7fd                	j	10004fa4 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10004fb8:	4542                	lw	a0,16(sp)
10004fba:	086c                	addi	a1,sp,28
                let alloc_size = elem_layout.size().unchecked_mul(self.cap.as_inner());
10004fbc:	c6ae                	sw	a1,76(sp)
10004fbe:	4108                	lw	a0,0(a0)
10004fc0:	c62a                	sw	a0,12(sp)
10004fc2:	c8aa                	sw	a0,80(sp)

            #[inline]
            pub const fn as_inner(self) -> $int {
                // SAFETY: This is a transparent wrapper, so unwrapping it is sound
                // (Not using `.0` due to MCP#807.)
                unsafe { crate::mem::transmute(self) }
10004fc4:	caaa                	sw	a0,84(sp)
10004fc6:	a021                	j	10004fce <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
    }
10004fc8:	50b6                	lw	ra,108(sp)
10004fca:	6165                	addi	sp,sp,112
10004fcc:	8082                	ret
10004fce:	4562                	lw	a0,24(sp)
10004fd0:	45b2                	lw	a1,12(sp)
                precondition_check($($arg,)*);
10004fd2:	00000097          	auipc	ra,0x0
10004fd6:	744080e7          	jalr	1860(ra) # 10005716 <core::num::<impl usize>::unchecked_mul::precondition_check>
10004fda:	45b2                	lw	a1,12(sp)
10004fdc:	4562                	lw	a0,24(sp)
                intrinsics::unchecked_mul(self, rhs)
10004fde:	02b50533          	mul	a0,a0,a1
10004fe2:	d22a                	sw	a0,36(sp)
                let layout = Layout::from_size_align_unchecked(alloc_size, elem_layout.align());
10004fe4:	5512                	lw	a0,36(sp)
10004fe6:	ccaa                	sw	a0,88(sp)
10004fe8:	0868                	addi	a0,sp,28
10004fea:	ceaa                	sw	a0,92(sp)
        self.align.as_usize()
10004fec:	4572                	lw	a0,28(sp)
10004fee:	dc2a                	sw	a0,56(sp)
10004ff0:	5562                	lw	a0,56(sp)
10004ff2:	d42a                	sw	a0,40(sp)
            if ::core::ub_checks::$kind() {
10004ff4:	a009                	j	10004ff6 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
                precondition_check($($arg,)*);
10004ff6:	5512                	lw	a0,36(sp)
10004ff8:	55a2                	lw	a1,40(sp)
10004ffa:	00000097          	auipc	ra,0x0
10004ffe:	c08080e7          	jalr	-1016(ra) # 10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10005002:	a009                	j	10005004 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
10005004:	45d2                	lw	a1,20(sp)
10005006:	46c2                	lw	a3,16(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
10005008:	5622                	lw	a2,40(sp)
1000500a:	5512                	lw	a0,36(sp)
1000500c:	d0b2                	sw	a2,96(sp)
1000500e:	d2aa                	sw	a0,100(sp)
                Some((self.ptr.into(), layout))
10005010:	42d4                	lw	a3,4(a3)
10005012:	d4b6                	sw	a3,104(sp)
10005014:	d636                	sw	a3,44(sp)
10005016:	d832                	sw	a2,48(sp)
10005018:	da2a                	sw	a0,52(sp)
1000501a:	5552                	lw	a0,52(sp)
1000501c:	c588                	sw	a0,8(a1)
1000501e:	5542                	lw	a0,48(sp)
10005020:	c1c8                	sw	a0,4(a1)
10005022:	5532                	lw	a0,44(sp)
10005024:	c188                	sw	a0,0(a1)
        if elem_layout.size() == 0 || self.cap.as_inner() == 0 {
10005026:	b74d                	j	10004fc8 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

10005028 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
    fn try_allocate_in(
10005028:	7115                	addi	sp,sp,-224
1000502a:	cf86                	sw	ra,220(sp)
1000502c:	87b2                	mv	a5,a2
1000502e:	862e                	mv	a2,a1
10005030:	c632                	sw	a2,12(sp)
10005032:	c82a                	sw	a0,16(sp)
10005034:	10009537          	lui	a0,0x10009
10005038:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
1000503c:	b7850513          	addi	a0,a0,-1160
10005040:	4148                	lw	a0,4(a0)
10005042:	00f10b23          	sb	a5,22(sp)
10005046:	cc36                	sw	a3,24(sp)
10005048:	ce3a                	sw	a4,28(sp)
1000504a:	d6b2                	sw	a2,108(sp)
    fn into(self) -> U {
1000504c:	dcae                	sw	a1,120(sp)
1000504e:	deaa                	sw	a0,124(sp)
    reason = "Uncertain how much info should be exposed",
    issue = "48043"
)]
impl From<TryReserveErrorKind> for TryReserveError {
    #[inline]
    fn from(kind: TryReserveErrorKind) -> Self {
10005050:	c12e                	sw	a1,128(sp)
10005052:	c32a                	sw	a0,132(sp)
10005054:	c52e                	sw	a1,136(sp)
10005056:	c72a                	sw	a0,140(sp)
10005058:	c92e                	sw	a1,144(sp)
1000505a:	cb2a                	sw	a0,148(sp)
        let layout = match layout_array(capacity, elem_layout) {
1000505c:	45e2                	lw	a1,24(sp)
1000505e:	4572                	lw	a0,28(sp)
10005060:	da2e                	sw	a1,52(sp)
10005062:	dc2a                	sw	a0,56(sp)
10005064:	08e8                	addi	a0,sp,92
10005066:	184c                	addi	a1,sp,52
    }
}

#[inline]
fn layout_array(cap: usize, elem_layout: Layout) -> Result<Layout, TryReserveError> {
    elem_layout.repeat(cap).map(|(layout, _pad)| layout).map_err(|_| CapacityOverflow.into())
10005068:	00000097          	auipc	ra,0x0
1000506c:	bd2080e7          	jalr	-1070(ra) # 10004c3a <core::alloc::layout::Layout::repeat>
        match self {
10005070:	4576                	lw	a0,92(sp)
10005072:	cd1d                	beqz	a0,100050b0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
10005074:	a009                	j	10005076 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
            Ok(t) => Ok(op(t)),
10005076:	45f6                	lw	a1,92(sp)
10005078:	5506                	lw	a0,96(sp)
1000507a:	cd2e                	sw	a1,152(sp)
1000507c:	cf2a                	sw	a0,156(sp)
1000507e:	5616                	lw	a2,100(sp)
10005080:	d132                	sw	a2,160(sp)
10005082:	caae                	sw	a1,84(sp)
10005084:	ccaa                	sw	a0,88(sp)
            Ok(t) => Ok(t),
10005086:	45d6                	lw	a1,84(sp)
10005088:	4566                	lw	a0,88(sp)
1000508a:	d32e                	sw	a1,164(sp)
1000508c:	d52a                	sw	a0,168(sp)
1000508e:	d62e                	sw	a1,44(sp)
10005090:	d82a                	sw	a0,48(sp)
10005092:	4501                	li	a0,0
10005094:	d42a                	sw	a0,40(sp)
            Ok(layout) => layout,
10005096:	55b2                	lw	a1,44(sp)
10005098:	c22e                	sw	a1,4(sp)
1000509a:	5542                	lw	a0,48(sp)
1000509c:	c42a                	sw	a0,8(sp)
1000509e:	d72e                	sw	a1,172(sp)
100050a0:	d92a                	sw	a0,176(sp)
100050a2:	d02e                	sw	a1,32(sp)
100050a4:	d22a                	sw	a0,36(sp)
100050a6:	100c                	addi	a1,sp,32
        if layout.size() == 0 {
100050a8:	db2e                	sw	a1,180(sp)
        self.size
100050aa:	dd2a                	sw	a0,184(sp)
100050ac:	c505                	beqz	a0,100050d4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
100050ae:	a83d                	j	100050ec <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
100050b0:	45c2                	lw	a1,16(sp)
            Err(e) => Err(e),
100050b2:	10009637          	lui	a2,0x10009
100050b6:	b7862703          	lw	a4,-1160(a2) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
100050ba:	b7860513          	addi	a0,a2,-1160
100050be:	4154                	lw	a3,4(a0)
100050c0:	caba                	sw	a4,84(sp)
100050c2:	ccb6                	sw	a3,88(sp)
            Err(_) => return Err(CapacityOverflow.into()),
100050c4:	b7862603          	lw	a2,-1160(a2)
100050c8:	4148                	lw	a0,4(a0)
100050ca:	c1d0                	sw	a2,4(a1)
100050cc:	c588                	sw	a0,8(a1)
100050ce:	4505                	li	a0,1
100050d0:	c188                	sw	a0,0(a1)
    }
100050d2:	a0c1                	j	10005192 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
100050d4:	45c2                	lw	a1,16(sp)
100050d6:	0828                	addi	a0,sp,24
            return Ok(Self::new_in(alloc, elem_layout.align()));
100050d8:	df2a                	sw	a0,188(sp)
        self.align.as_usize()
100050da:	4562                	lw	a0,24(sp)
100050dc:	d4aa                	sw	a0,104(sp)
100050de:	5626                	lw	a2,104(sp)
100050e0:	c1b2                	sw	a2,192(sp)
100050e2:	4501                	li	a0,0
100050e4:	c1c8                	sw	a0,4(a1)
100050e6:	c590                	sw	a2,8(a1)
100050e8:	c188                	sw	a0,0(a1)
    }
100050ea:	a039                	j	100050f8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
100050ec:	4522                	lw	a0,8(sp)
100050ee:	100c                	addi	a1,sp,32
        if let Err(err) = alloc_guard(layout.size()) {
100050f0:	c3ae                	sw	a1,196(sp)
    if usize::BITS < 64 && alloc_size > isize::MAX as usize {
100050f2:	00054b63          	bltz	a0,10005108 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
100050f6:	a021                	j	100050fe <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
    }
100050f8:	40fe                	lw	ra,220(sp)
100050fa:	612d                	addi	sp,sp,224
100050fc:	8082                	ret
        let result = match init {
100050fe:	01614503          	lbu	a0,22(sp)
10005102:	8905                	andi	a0,a0,1
10005104:	c50d                	beqz	a0,1000512e <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
10005106:	a83d                	j	10005144 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
10005108:	45c2                	lw	a1,16(sp)
        Err(CapacityOverflow.into())
1000510a:	10009537          	lui	a0,0x10009
1000510e:	b7852603          	lw	a2,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
10005112:	b7850513          	addi	a0,a0,-1160
10005116:	4148                	lw	a0,4(a0)
10005118:	de32                	sw	a2,60(sp)
1000511a:	c0aa                	sw	a0,64(sp)
        if let Err(err) = alloc_guard(layout.size()) {
1000511c:	5672                	lw	a2,60(sp)
1000511e:	4506                	lw	a0,64(sp)
10005120:	cbb2                	sw	a2,212(sp)
10005122:	cdaa                	sw	a0,216(sp)
            return Err(err);
10005124:	c1d0                	sw	a2,4(a1)
10005126:	c588                	sw	a0,8(a1)
10005128:	4505                	li	a0,1
1000512a:	c188                	sw	a0,0(a1)
1000512c:	a095                	j	10005190 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
1000512e:	4622                	lw	a2,8(sp)
10005130:	4592                	lw	a1,4(sp)
10005132:	01710513          	addi	a0,sp,23
            AllocInit::Uninitialized => alloc.allocate(layout),
10005136:	00000097          	auipc	ra,0x0
1000513a:	154080e7          	jalr	340(ra) # 1000528a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
1000513e:	c2aa                	sw	a0,68(sp)
10005140:	c4ae                	sw	a1,72(sp)
10005142:	a821                	j	1000515a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
10005144:	4622                	lw	a2,8(sp)
10005146:	4592                	lw	a1,4(sp)
10005148:	01710513          	addi	a0,sp,23
            AllocInit::Zeroed => alloc.allocate_zeroed(layout),
1000514c:	00000097          	auipc	ra,0x0
10005150:	124080e7          	jalr	292(ra) # 10005270 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
10005154:	c2aa                	sw	a0,68(sp)
10005156:	c4ae                	sw	a1,72(sp)
10005158:	a009                	j	1000515a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
        let ptr = match result {
1000515a:	4516                	lw	a0,68(sp)
1000515c:	cd11                	beqz	a0,10005178 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
1000515e:	a009                	j	10005160 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
10005160:	45c2                	lw	a1,16(sp)
10005162:	4632                	lw	a2,12(sp)
            Ok(ptr) => ptr,
10005164:	4516                	lw	a0,68(sp)
10005166:	46a6                	lw	a3,72(sp)
10005168:	c5aa                	sw	a0,200(sp)
1000516a:	c7b6                	sw	a3,204(sp)
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
1000516c:	c9aa                	sw	a0,208(sp)
        Ok(Self {
1000516e:	c1d0                	sw	a2,4(a1)
10005170:	c588                	sw	a0,8(a1)
10005172:	4501                	li	a0,0
10005174:	c188                	sw	a0,0(a1)
    }
10005176:	b749                	j	100050f8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10005178:	45c2                	lw	a1,16(sp)
1000517a:	4522                	lw	a0,8(sp)
1000517c:	4612                	lw	a2,4(sp)
            Err(_) => return Err(AllocError { layout, non_exhaustive: () }.into()),
1000517e:	c6b2                	sw	a2,76(sp)
10005180:	c8aa                	sw	a0,80(sp)
        Self { kind }
10005182:	4636                	lw	a2,76(sp)
10005184:	4546                	lw	a0,80(sp)
10005186:	c1d0                	sw	a2,4(a1)
10005188:	c588                	sw	a0,8(a1)
1000518a:	4505                	li	a0,1
1000518c:	c188                	sw	a0,0(a1)
1000518e:	a009                	j	10005190 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
    }
10005190:	a009                	j	10005192 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
10005192:	b79d                	j	100050f8 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

10005194 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
    fn with_capacity_in(capacity: usize, alloc: A, elem_layout: Layout) -> Self {
10005194:	7159                	addi	sp,sp,-112
10005196:	d686                	sw	ra,108(sp)
10005198:	c436                	sw	a3,8(sp)
1000519a:	8732                	mv	a4,a2
1000519c:	c63a                	sw	a4,12(sp)
1000519e:	86ae                	mv	a3,a1
100051a0:	c836                	sw	a3,16(sp)
100051a2:	85aa                	mv	a1,a0
100051a4:	ca2e                	sw	a1,20(sp)
100051a6:	dc2e                	sw	a1,56(sp)
100051a8:	c0b6                	sw	a3,64(sp)
100051aa:	c2ba                	sw	a4,68(sp)
100051ac:	4601                	li	a2,0
    fn needs_to_grow(&self, len: usize, additional: usize, elem_layout: Layout) -> bool {
100051ae:	c4b2                	sw	a2,72(sp)
        pub const fn wrapping_sub(self, rhs: Self) -> Self {
100051b0:	c6b2                	sw	a2,76(sp)
100051b2:	0828                	addi	a0,sp,24
        match Self::try_allocate_in(capacity, AllocInit::Uninitialized, alloc, elem_layout) {
100051b4:	00000097          	auipc	ra,0x0
100051b8:	e74080e7          	jalr	-396(ra) # 10005028 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
100051bc:	4562                	lw	a0,24(sp)
100051be:	e10d                	bnez	a0,100051e0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
100051c0:	a009                	j	100051c2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
100051c2:	4532                	lw	a0,12(sp)
100051c4:	45c2                	lw	a1,16(sp)
            Ok(this) => {
100051c6:	46f2                	lw	a3,28(sp)
100051c8:	5602                	lw	a2,32(sp)
100051ca:	d236                	sw	a3,36(sp)
100051cc:	d432                	sw	a2,40(sp)
100051ce:	1050                	addi	a2,sp,36
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
100051d0:	c8b2                	sw	a2,80(sp)
100051d2:	d62e                	sw	a1,44(sp)
100051d4:	d82a                	sw	a0,48(sp)
100051d6:	106c                	addi	a1,sp,44
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
100051d8:	caae                	sw	a1,84(sp)
        self.size
100051da:	ccaa                	sw	a0,88(sp)
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
100051dc:	c919                	beqz	a0,100051f2 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
100051de:	a829                	j	100051f8 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
100051e0:	4622                	lw	a2,8(sp)
            Err(err) => handle_error(err),
100051e2:	4572                	lw	a0,28(sp)
100051e4:	5582                	lw	a1,32(sp)
100051e6:	d2aa                	sw	a0,100(sp)
100051e8:	d4ae                	sw	a1,104(sp)
100051ea:	00001097          	auipc	ra,0x1
100051ee:	b40080e7          	jalr	-1216(ra) # 10005d2a <alloc::raw_vec::handle_error>
100051f2:	557d                	li	a0,-1
        if elem_size == 0 { usize::MAX } else { self.cap.as_inner() }
100051f4:	da2a                	sw	a0,52(sp)
100051f6:	a029                	j	10005200 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
100051f8:	5512                	lw	a0,36(sp)
100051fa:	ceaa                	sw	a0,92(sp)
100051fc:	da2a                	sw	a0,52(sp)
100051fe:	a009                	j	10005200 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
10005200:	45d2                	lw	a1,20(sp)
            intrinsics::wrapping_sub(self, rhs)
10005202:	5552                	lw	a0,52(sp)
        additional > self.capacity(elem_layout.size()).wrapping_sub(len)
10005204:	00b53533          	sltu	a0,a0,a1
10005208:	00154513          	xori	a0,a0,1
1000520c:	c22a                	sw	a0,4(sp)
                    hint::assert_unchecked(!this.needs_to_grow(0, capacity, elem_layout));
1000520e:	06a101a3          	sb	a0,99(sp)
            if ::core::ub_checks::$kind() {
10005212:	a009                	j	10005214 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
10005214:	4512                	lw	a0,4(sp)
                precondition_check($($arg,)*);
10005216:	8905                	andi	a0,a0,1
10005218:	00000097          	auipc	ra,0x0
1000521c:	5dc080e7          	jalr	1500(ra) # 100057f4 <core::hint::assert_unchecked::precondition_check>
10005220:	a009                	j	10005222 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
                this
10005222:	5512                	lw	a0,36(sp)
10005224:	55a2                	lw	a1,40(sp)
    }
10005226:	50b6                	lw	ra,108(sp)
10005228:	6165                	addi	sp,sp,112
1000522a:	8082                	ret

1000522c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
    unsafe fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) {
1000522c:	7139                	addi	sp,sp,-64
1000522e:	de06                	sw	ra,60(sp)
10005230:	c42e                	sw	a1,8(sp)
10005232:	c832                	sw	a2,16(sp)
10005234:	ca36                	sw	a3,20(sp)
10005236:	d22a                	sw	a0,36(sp)
10005238:	d42e                	sw	a1,40(sp)
1000523a:	0808                	addi	a0,sp,16
        if layout.size() != 0 {
1000523c:	d62a                	sw	a0,44(sp)
1000523e:	4552                	lw	a0,20(sp)
10005240:	c62a                	sw	a0,12(sp)
10005242:	e509                	bnez	a0,1000524c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
10005244:	a009                	j	10005246 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
    }
10005246:	50f2                	lw	ra,60(sp)
10005248:	6121                	addi	sp,sp,64
1000524a:	8082                	ret
1000524c:	45b2                	lw	a1,12(sp)
1000524e:	4522                	lw	a0,8(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005250:	d82a                	sw	a0,48(sp)
            unsafe { dealloc(ptr.as_ptr(), layout) }
10005252:	46c2                	lw	a3,16(sp)
10005254:	4652                	lw	a2,20(sp)
10005256:	cc36                	sw	a3,24(sp)
10005258:	ce32                	sw	a2,28(sp)
1000525a:	0830                	addi	a2,sp,24
    unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
1000525c:	da32                	sw	a2,52(sp)
1000525e:	dc32                	sw	a2,56(sp)
        self.align.as_usize()
10005260:	4642                	lw	a2,16(sp)
10005262:	d032                	sw	a2,32(sp)
10005264:	5602                	lw	a2,32(sp)
10005266:	ffffb097          	auipc	ra,0xffffb
1000526a:	284080e7          	jalr	644(ra) # 100004ea <__rust_dealloc>
        if layout.size() != 0 {
1000526e:	bfe1                	j	10005246 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

10005270 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
    fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
10005270:	1141                	addi	sp,sp,-16
10005272:	c606                	sw	ra,12(sp)
10005274:	c02a                	sw	a0,0(sp)
10005276:	c22e                	sw	a1,4(sp)
10005278:	c432                	sw	a2,8(sp)
1000527a:	4685                	li	a3,1
        self.alloc_impl(layout, true)
1000527c:	00000097          	auipc	ra,0x0
10005280:	bdc080e7          	jalr	-1060(ra) # 10004e58 <alloc::alloc::Global::alloc_impl>
    }
10005284:	40b2                	lw	ra,12(sp)
10005286:	0141                	addi	sp,sp,16
10005288:	8082                	ret

1000528a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
    fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> {
1000528a:	1141                	addi	sp,sp,-16
1000528c:	c606                	sw	ra,12(sp)
1000528e:	c02a                	sw	a0,0(sp)
10005290:	c22e                	sw	a1,4(sp)
10005292:	c432                	sw	a2,8(sp)
10005294:	4681                	li	a3,0
        self.alloc_impl(layout, false)
10005296:	00000097          	auipc	ra,0x0
1000529a:	bc2080e7          	jalr	-1086(ra) # 10004e58 <alloc::alloc::Global::alloc_impl>
    }
1000529e:	40b2                	lw	ra,12(sp)
100052a0:	0141                	addi	sp,sp,16
100052a2:	8082                	ret

100052a4 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
    }
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T, A: Allocator> Drop for Vec<T, A> {
    fn drop(&mut self) {
100052a4:	1101                	addi	sp,sp,-32
100052a6:	ca2a                	sw	a0,20(sp)
        self.ptr.cast().as_non_null_ptr()
100052a8:	414c                	lw	a1,4(a0)
100052aa:	cc2e                	sw	a1,24(sp)
        unsafe {
            // use drop for [T]
            // use a raw slice to refer to the elements of the vector as weakest necessary type;
            // could avoid questions of validity in certain cases
            ptr::drop_in_place(ptr::slice_from_raw_parts_mut(self.as_mut_ptr(), self.len))
100052ac:	4508                	lw	a0,8(a0)
100052ae:	c62a                	sw	a0,12(sp)
100052b0:	ce2a                	sw	a0,28(sp)
100052b2:	4501                	li	a0,0
pub unsafe fn drop_in_place<T: ?Sized>(to_drop: *mut T) {
100052b4:	c82a                	sw	a0,16(sp)
100052b6:	a009                	j	100052b8 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
100052b8:	45b2                	lw	a1,12(sp)
100052ba:	4542                	lw	a0,16(sp)
100052bc:	00b50763          	beq	a0,a1,100052ca <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
100052c0:	a009                	j	100052c2 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
100052c2:	4542                	lw	a0,16(sp)
100052c4:	0505                	addi	a0,a0,1
100052c6:	c82a                	sw	a0,16(sp)
100052c8:	bfc5                	j	100052b8 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
        }
        // RawVec handles deallocation
    }
100052ca:	6105                	addi	sp,sp,32
100052cc:	8082                	ret

100052ce <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
100052ce:	1141                	addi	sp,sp,-16
100052d0:	c606                	sw	ra,12(sp)
100052d2:	c42a                	sw	a0,8(sp)
100052d4:	4605                	li	a2,1
        unsafe { self.inner.deallocate(T::LAYOUT) }
100052d6:	85b2                	mv	a1,a2
100052d8:	00000097          	auipc	ra,0x0
100052dc:	c6e080e7          	jalr	-914(ra) # 10004f46 <alloc::raw_vec::RawVecInner<A>::deallocate>
    }
100052e0:	40b2                	lw	ra,12(sp)
100052e2:	0141                	addi	sp,sp,16
100052e4:	8082                	ret

100052e6 <freertos_rust::task::TaskPriority::to_freertos>:
    fn to_freertos(&self) -> FreeRtosUBaseType {
100052e6:	1141                	addi	sp,sp,-16
100052e8:	c62a                	sw	a0,12(sp)
        self.0 as FreeRtosUBaseType
100052ea:	00054503          	lbu	a0,0(a0)
    }
100052ee:	0141                	addi	sp,sp,16
100052f0:	8082                	ret

100052f2 <freertos_rust::task::TaskBuilder::name>:
    pub fn name(&mut self, name: &str) -> &mut Self {
100052f2:	1101                	addi	sp,sp,-32
100052f4:	ce06                	sw	ra,28(sp)
100052f6:	c02a                	sw	a0,0(sp)
100052f8:	c82a                	sw	a0,16(sp)
100052fa:	ca2e                	sw	a1,20(sp)
100052fc:	cc32                	sw	a2,24(sp)
        self.task_name = name.into();
100052fe:	1000a6b7          	lui	a3,0x1000a
10005302:	b9868693          	addi	a3,a3,-1128 # 10009b98 <.Lanon.020bddc9f1e9bf5e26381305f2840689.30>
10005306:	0048                	addi	a0,sp,4
10005308:	00000097          	auipc	ra,0x0
1000530c:	a3e080e7          	jalr	-1474(ra) # 10004d46 <<T as core::convert::Into<U>>::into>
10005310:	4502                	lw	a0,0(sp)
10005312:	00000097          	auipc	ra,0x0
10005316:	47a080e7          	jalr	1146(ra) # 1000578c <core::ptr::drop_in_place<alloc::string::String>>
1000531a:	4502                	lw	a0,0(sp)
1000531c:	45b2                	lw	a1,12(sp)
1000531e:	c50c                	sw	a1,8(a0)
10005320:	45a2                	lw	a1,8(sp)
10005322:	c14c                	sw	a1,4(a0)
10005324:	4592                	lw	a1,4(sp)
10005326:	c10c                	sw	a1,0(a0)
    }
10005328:	40f2                	lw	ra,28(sp)
1000532a:	6105                	addi	sp,sp,32
1000532c:	8082                	ret

1000532e <freertos_rust::task::Task::new>:
    pub fn new() -> TaskBuilder {
1000532e:	1101                	addi	sp,sp,-32
10005330:	ce06                	sw	ra,28(sp)
10005332:	c62a                	sw	a0,12(sp)
            task_name: "rust_task".into(),
10005334:	1000a5b7          	lui	a1,0x1000a
10005338:	ba858593          	addi	a1,a1,-1112 # 10009ba8 <.Lanon.020bddc9f1e9bf5e26381305f2840689.31>
1000533c:	1000a6b7          	lui	a3,0x1000a
10005340:	bb468693          	addi	a3,a3,-1100 # 10009bb4 <.Lanon.020bddc9f1e9bf5e26381305f2840689.32>
10005344:	0808                	addi	a0,sp,16
10005346:	4625                	li	a2,9
10005348:	00000097          	auipc	ra,0x0
1000534c:	9fe080e7          	jalr	-1538(ra) # 10004d46 <<T as core::convert::Into<U>>::into>
10005350:	45b2                	lw	a1,12(sp)
        TaskBuilder {
10005352:	4562                	lw	a0,24(sp)
10005354:	c588                	sw	a0,8(a1)
10005356:	4552                	lw	a0,20(sp)
10005358:	c1c8                	sw	a0,4(a1)
1000535a:	4542                	lw	a0,16(sp)
1000535c:	c188                	sw	a0,0(a1)
1000535e:	40000513          	li	a0,1024
10005362:	00a59623          	sh	a0,12(a1)
10005366:	4505                	li	a0,1
10005368:	00a58723          	sb	a0,14(a1)
    }
1000536c:	40f2                	lw	ra,28(sp)
1000536e:	6105                	addi	sp,sp,32
10005370:	8082                	ret

10005372 <freertos_rust::task::Task::spawn_inner>:
    unsafe fn spawn_inner<'a>(
10005372:	7119                	addi	sp,sp,-128
10005374:	de86                	sw	ra,124(sp)
10005376:	cc3e                	sw	a5,24(sp)
10005378:	ce3a                	sw	a4,28(sp)
1000537a:	ca36                	sw	a3,20(sp)
1000537c:	c632                	sw	a2,12(sp)
1000537e:	c42e                	sw	a1,8(sp)
10005380:	c22a                	sw	a0,4(sp)
10005382:	030103a3          	sb	a6,39(sp)
10005386:	da2e                	sw	a1,52(sp)
10005388:	dc32                	sw	a2,56(sp)
1000538a:	de36                	sw	a3,60(sp)
1000538c:	c0ba                	sw	a4,64(sp)
1000538e:	04f11323          	sh	a5,70(sp)
10005392:	daae                	sw	a1,116(sp)
10005394:	dcb2                	sw	a2,120(sp)
10005396:	4521                	li	a0,8
10005398:	4591                	li	a1,4
1000539a:	00000097          	auipc	ra,0x0
1000539e:	a14080e7          	jalr	-1516(ra) # 10004dae <alloc::alloc::exchange_malloc>
100053a2:	45a2                	lw	a1,8(sp)
100053a4:	4632                	lw	a2,12(sp)
100053a6:	4772                	lw	a4,28(sp)
100053a8:	46d2                	lw	a3,20(sp)
100053aa:	c10c                	sw	a1,0(a0)
100053ac:	c150                	sw	a2,4(a0)
        let f = Box::new(f);
100053ae:	d42a                	sw	a0,40(sp)
        let param_ptr = &*f as *const _ as *mut _;
100053b0:	5522                	lw	a0,40(sp)
100053b2:	c82a                	sw	a0,16(sp)
100053b4:	c4aa                	sw	a0,72(sp)
100053b6:	d2b6                	sw	a3,100(sp)
100053b8:	d4ba                	sw	a4,104(sp)
            let name = name.as_bytes();
100053ba:	c6b6                	sw	a3,76(sp)
100053bc:	c8ba                	sw	a4,80(sp)
            let name_len = name.len();
100053be:	caba                	sw	a4,84(sp)
100053c0:	4501                	li	a0,0
            let mut task_handle = core::ptr::null();
100053c2:	d62a                	sw	a0,44(sp)
100053c4:	d6b6                	sw	a3,108(sp)
100053c6:	d8ba                	sw	a4,112(sp)
100053c8:	02710513          	addi	a0,sp,39
                priority.to_freertos(),
100053cc:	00000097          	auipc	ra,0x0
100053d0:	f1a080e7          	jalr	-230(ra) # 100052e6 <freertos_rust::task::TaskPriority::to_freertos>
100053d4:	45c2                	lw	a1,16(sp)
100053d6:	4652                	lw	a2,20(sp)
100053d8:	4762                	lw	a4,24(sp)
100053da:	87aa                	mv	a5,a0
100053dc:	4572                	lw	a0,28(sp)
            let ret = freertos_rs_spawn_task(
100053de:	0ff57693          	zext.b	a3,a0
100053e2:	10005537          	lui	a0,0x10005
100053e6:	44a50513          	addi	a0,a0,1098 # 1000544a <freertos_rust::task::Task::spawn_inner::thread_start>
100053ea:	02c10813          	addi	a6,sp,44
100053ee:	fffff097          	auipc	ra,0xfffff
100053f2:	122080e7          	jalr	290(ra) # 10004510 <freertos_rs_spawn_task>
100053f6:	ccaa                	sw	a0,88(sp)
            (ret == 0, task_handle)
100053f8:	00153613          	seqz	a2,a0
100053fc:	55b2                	lw	a1,44(sp)
100053fe:	d02e                	sw	a1,32(sp)
        let (success, task_handle) = {
10005400:	04c10fa3          	sb	a2,95(sp)
10005404:	d0ae                	sw	a1,96(sp)
        if success {
10005406:	c11d                	beqz	a0,1000542c <freertos_rust::task::Task::spawn_inner+0xba>
10005408:	a009                	j	1000540a <freertos_rust::task::Task::spawn_inner+0x98>
1000540a:	4592                	lw	a1,4(sp)
1000540c:	4501                	li	a0,0
            return Err(FreeRtosError::OutOfMemory);
1000540e:	02a109a3          	sb	a0,51(sp)
10005412:	03314503          	lbu	a0,51(sp)
10005416:	00a580a3          	sb	a0,1(a1)
1000541a:	4505                	li	a0,1
1000541c:	00a58023          	sb	a0,0(a1)
10005420:	1028                	addi	a0,sp,40
    }
10005422:	00000097          	auipc	ra,0x0
10005426:	348080e7          	jalr	840(ra) # 1000576a <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>
1000542a:	a829                	j	10005444 <freertos_rust::task::Task::spawn_inner+0xd2>
            mem::forget(f);
1000542c:	5522                	lw	a0,40(sp)
1000542e:	00000097          	auipc	ra,0x0
10005432:	2e0080e7          	jalr	736(ra) # 1000570e <core::mem::forget>
10005436:	5502                	lw	a0,32(sp)
10005438:	4592                	lw	a1,4(sp)
        Ok(Task { task_handle })
1000543a:	c1c8                	sw	a0,4(a1)
1000543c:	4501                	li	a0,0
1000543e:	00a58023          	sb	a0,0(a1)
    }
10005442:	a009                	j	10005444 <freertos_rust::task::Task::spawn_inner+0xd2>
10005444:	50f6                	lw	ra,124(sp)
10005446:	6109                	addi	sp,sp,128
10005448:	8082                	ret

1000544a <freertos_rust::task::Task::spawn_inner::thread_start>:
        extern "C" fn thread_start(main: *mut c_void) -> *mut c_void {
1000544a:	1101                	addi	sp,sp,-32
1000544c:	ce06                	sw	ra,28(sp)
1000544e:	ca2a                	sw	a0,20(sp)
                    let b = Box::from_raw(main as *mut Box<dyn FnOnce(Task)>);
10005450:	00000097          	auipc	ra,0x0
10005454:	448080e7          	jalr	1096(ra) # 10005898 <alloc::boxed::Box<T>::from_raw>
10005458:	c62a                	sw	a0,12(sp)
1000545a:	cc2a                	sw	a0,24(sp)
                        task_handle: freertos_rs_get_current_task(),
1000545c:	fffff097          	auipc	ra,0xfffff
10005460:	188080e7          	jalr	392(ra) # 100045e4 <freertos_rs_get_current_task>
10005464:	85aa                	mv	a1,a0
10005466:	4532                	lw	a0,12(sp)
                    b(Task {
10005468:	00000097          	auipc	ra,0x0
1000546c:	540080e7          	jalr	1344(ra) # 100059a8 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10005470:	4501                	li	a0,0
10005472:	c82a                	sw	a0,16(sp)
                freertos_rs_delete_task(0 as *const _);
10005474:	fffff097          	auipc	ra,0xfffff
10005478:	152080e7          	jalr	338(ra) # 100045c6 <freertos_rs_delete_task>
1000547c:	4542                	lw	a0,16(sp)
        }
1000547e:	40f2                	lw	ra,28(sp)
10005480:	6105                	addi	sp,sp,32
10005482:	8082                	ret

10005484 <freertos_rust::task::FreeRtosUtils::start_scheduler>:
            freertos_rs_invoke_configASSERT();
        }
    }
    pub fn start_scheduler() -> ! {
        unsafe {
            freertos_rs_vTaskStartScheduler();
10005484:	fffff097          	auipc	ra,0xfffff
10005488:	038080e7          	jalr	56(ra) # 100044bc <freertos_rs_vTaskStartScheduler>

1000548c <core::intrinsics::copy_nonoverlapping::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
1000548c:	7135                	addi	sp,sp,-160
1000548e:	cf06                	sw	ra,156(sp)
10005490:	ca3a                	sw	a4,20(sp)
10005492:	cc36                	sw	a3,24(sp)
10005494:	ce32                	sw	a2,28(sp)
10005496:	d02e                	sw	a1,32(sp)
10005498:	d22a                	sw	a0,36(sp)
1000549a:	daaa                	sw	a0,116(sp)
1000549c:	dcae                	sw	a1,120(sp)
1000549e:	deb2                	sw	a2,124(sp)
100054a0:	c136                	sw	a3,128(sp)
100054a2:	c33a                	sw	a4,132(sp)
    pub const fn new_const<const N: usize>(pieces: &'a [&'static str; N]) -> Self {
100054a4:	1000a537          	lui	a0,0x1000a
100054a8:	bf050513          	addi	a0,a0,-1040 # 10009bf0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
100054ac:	c52a                	sw	a0,136(sp)
100054ae:	c72a                	sw	a0,140(sp)
            let zero_size = count == 0 || size == 0;
100054b0:	e32d                	bnez	a4,10005512 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
100054b2:	a009                	j	100054b4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
100054b4:	4562                	lw	a0,24(sp)
100054b6:	4585                	li	a1,1
100054b8:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
100054bc:	d62a                	sw	a0,44(sp)
100054be:	02b14603          	lbu	a2,43(sp)
100054c2:	02c109a3          	sb	a2,51(sp)
            return intrinsics::ctpop(self);
100054c6:	00155613          	srli	a2,a0,0x1
100054ca:	555556b7          	lui	a3,0x55555
100054ce:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45455555>
100054d2:	8e75                	and	a2,a2,a3
100054d4:	40c50633          	sub	a2,a0,a2
100054d8:	33333537          	lui	a0,0x33333
100054dc:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x23233333>
100054e0:	00d67533          	and	a0,a2,a3
100054e4:	8209                	srli	a2,a2,0x2
100054e6:	8e75                	and	a2,a2,a3
100054e8:	9532                	add	a0,a0,a2
100054ea:	00455613          	srli	a2,a0,0x4
100054ee:	9532                	add	a0,a0,a2
100054f0:	0f0f1637          	lui	a2,0xf0f1
100054f4:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
100054f8:	8d71                	and	a0,a0,a2
100054fa:	01010637          	lui	a2,0x1010
100054fe:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10005502:	02c50533          	mul	a0,a0,a2
10005506:	8161                	srli	a0,a0,0x18
10005508:	ccaa                	sw	a0,88(sp)
        if !align.is_power_of_two() {
1000550a:	4566                	lw	a0,88(sp)
1000550c:	06b50563          	beq	a0,a1,10005576 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
10005510:	a8bd                	j	1000558e <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10005512:	4562                	lw	a0,24(sp)
10005514:	45f2                	lw	a1,28(sp)
            let zero_size = count == 0 || size == 0;
10005516:	0015b593          	seqz	a1,a1
1000551a:	02b105a3          	sb	a1,43(sp)
            ub_checks::maybe_is_aligned_and_not_null(src, align, zero_size)
1000551e:	d62a                	sw	a0,44(sp)
10005520:	02b14583          	lbu	a1,43(sp)
10005524:	02b109a3          	sb	a1,51(sp)
10005528:	00155593          	srli	a1,a0,0x1
1000552c:	55555637          	lui	a2,0x55555
10005530:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005534:	8df1                	and	a1,a1,a2
10005536:	40b505b3          	sub	a1,a0,a1
1000553a:	33333537          	lui	a0,0x33333
1000553e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005542:	00c5f533          	and	a0,a1,a2
10005546:	8189                	srli	a1,a1,0x2
10005548:	8df1                	and	a1,a1,a2
1000554a:	952e                	add	a0,a0,a1
1000554c:	00455593          	srli	a1,a0,0x4
10005550:	952e                	add	a0,a0,a1
10005552:	0f0f15b7          	lui	a1,0xf0f1
10005556:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
1000555a:	8d6d                	and	a0,a0,a1
1000555c:	010105b7          	lui	a1,0x1010
10005560:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10005564:	02b50533          	mul	a0,a0,a1
10005568:	8161                	srli	a0,a0,0x18
1000556a:	ccaa                	sw	a0,88(sp)
1000556c:	4566                	lw	a0,88(sp)
1000556e:	4585                	li	a1,1
10005570:	04b50f63          	beq	a0,a1,100055ce <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
10005574:	a829                	j	1000558e <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10005576:	4562                	lw	a0,24(sp)
10005578:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
1000557a:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
1000557c:	157d                	addi	a0,a0,-1
1000557e:	caaa                	sw	a0,84(sp)
10005580:	4546                	lw	a0,80(sp)
10005582:	45d6                	lw	a1,84(sp)
10005584:	8d6d                	and	a0,a0,a1
10005586:	c6aa                	sw	a0,76(sp)
            ptr.is_aligned_to(align) && (is_zst || !ptr.is_null())
10005588:	4536                	lw	a0,76(sp)
1000558a:	cd1d                	beqz	a0,100055c8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
1000558c:	a83d                	j	100055ca <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
        Arguments { pieces, fmt: None, args: &[] }
1000558e:	1000a537          	lui	a0,0x1000a
10005592:	bf050513          	addi	a0,a0,-1040 # 10009bf0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
10005596:	da2a                	sw	a0,52(sp)
10005598:	4505                	li	a0,1
1000559a:	dc2a                	sw	a0,56(sp)
1000559c:	10009537          	lui	a0,0x10009
100055a0:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
100055a4:	b7850513          	addi	a0,a0,-1160
100055a8:	4148                	lw	a0,4(a0)
100055aa:	c2ae                	sw	a1,68(sp)
100055ac:	c4aa                	sw	a0,72(sp)
100055ae:	4511                	li	a0,4
100055b0:	de2a                	sw	a0,60(sp)
100055b2:	4501                	li	a0,0
100055b4:	c0aa                	sw	a0,64(sp)
            panic!("is_aligned_to: align is not a power-of-two");
100055b6:	1000a5b7          	lui	a1,0x1000a
100055ba:	c7058593          	addi	a1,a1,-912 # 10009c70 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
100055be:	1848                	addi	a0,sp,52
100055c0:	00001097          	auipc	ra,0x1
100055c4:	fd0080e7          	jalr	-48(ra) # 10006590 <core::panicking::panic_fmt>
100055c8:	a011                	j	100055cc <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
100055ca:	a035                	j	100055f6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
100055cc:	a035                	j	100055f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
100055ce:	4562                	lw	a0,24(sp)
100055d0:	5592                	lw	a1,36(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
100055d2:	c8ae                	sw	a1,80(sp)
        self.addr() & (align - 1) == 0
100055d4:	157d                	addi	a0,a0,-1
100055d6:	caaa                	sw	a0,84(sp)
100055d8:	4546                	lw	a0,80(sp)
100055da:	45d6                	lw	a1,84(sp)
100055dc:	8d6d                	and	a0,a0,a1
100055de:	c6aa                	sw	a0,76(sp)
100055e0:	4536                	lw	a0,76(sp)
100055e2:	f565                	bnez	a0,100055ca <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
100055e4:	a009                	j	100055e6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
100055e6:	03314503          	lbu	a0,51(sp)
100055ea:	8905                	andi	a0,a0,1
100055ec:	f165                	bnez	a0,100055cc <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
100055ee:	a009                	j	100055f0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
                ptr.addr() == 0
100055f0:	4546                	lw	a0,80(sp)
100055f2:	e119                	bnez	a0,100055f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
100055f4:	a009                	j	100055f6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
100055f6:	a0ed                	j	100056e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100055f8:	4562                	lw	a0,24(sp)
100055fa:	5582                	lw	a1,32(sp)
                && ub_checks::maybe_is_aligned_and_not_null(dst, align, zero_size)
100055fc:	c92e                	sw	a1,144(sp)
100055fe:	02b14583          	lbu	a1,43(sp)
10005602:	c82e                	sw	a1,16(sp)
10005604:	08b10ba3          	sb	a1,151(sp)
10005608:	00155593          	srli	a1,a0,0x1
1000560c:	55555637          	lui	a2,0x55555
10005610:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45455555>
10005614:	8df1                	and	a1,a1,a2
10005616:	40b505b3          	sub	a1,a0,a1
1000561a:	33333537          	lui	a0,0x33333
1000561e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x23233333>
10005622:	00c5f533          	and	a0,a1,a2
10005626:	8189                	srli	a1,a1,0x2
10005628:	8df1                	and	a1,a1,a2
1000562a:	952e                	add	a0,a0,a1
1000562c:	00455593          	srli	a1,a0,0x4
10005630:	952e                	add	a0,a0,a1
10005632:	0f0f15b7          	lui	a1,0xf0f1
10005636:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
1000563a:	8d6d                	and	a0,a0,a1
1000563c:	010105b7          	lui	a1,0x1010
10005640:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10005644:	02b50533          	mul	a0,a0,a1
10005648:	8161                	srli	a0,a0,0x18
1000564a:	cd2a                	sw	a0,152(sp)
1000564c:	456a                	lw	a0,152(sp)
1000564e:	4585                	li	a1,1
        if !align.is_power_of_two() {
10005650:	00b51a63          	bne	a0,a1,10005664 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10005654:	a009                	j	10005656 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10005656:	5502                	lw	a0,32(sp)
        unsafe { mem::transmute(self.cast::<()>()) }
10005658:	85aa                	mv	a1,a0
1000565a:	c62e                	sw	a1,12(sp)
        self.addr() & (align - 1) == 0
1000565c:	45d6                	lw	a1,84(sp)
1000565e:	8d6d                	and	a0,a0,a1
10005660:	cd1d                	beqz	a0,1000569e <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10005662:	a091                	j	100056a6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10005664:	1000a537          	lui	a0,0x1000a
10005668:	bf050513          	addi	a0,a0,-1040 # 10009bf0 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.7>
1000566c:	ceaa                	sw	a0,92(sp)
1000566e:	4505                	li	a0,1
10005670:	d0aa                	sw	a0,96(sp)
10005672:	10009537          	lui	a0,0x10009
10005676:	b7852583          	lw	a1,-1160(a0) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
1000567a:	b7850513          	addi	a0,a0,-1160
1000567e:	4148                	lw	a0,4(a0)
10005680:	d6ae                	sw	a1,108(sp)
10005682:	d8aa                	sw	a0,112(sp)
10005684:	4511                	li	a0,4
10005686:	d2aa                	sw	a0,100(sp)
10005688:	4501                	li	a0,0
1000568a:	d4aa                	sw	a0,104(sp)
            panic!("is_aligned_to: align is not a power-of-two");
1000568c:	1000a5b7          	lui	a1,0x1000a
10005690:	c7058593          	addi	a1,a1,-912 # 10009c70 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.10>
10005694:	08e8                	addi	a0,sp,92
10005696:	00001097          	auipc	ra,0x1
1000569a:	efa080e7          	jalr	-262(ra) # 10006590 <core::panicking::panic_fmt>
1000569e:	4542                	lw	a0,16(sp)
100056a0:	8905                	andi	a0,a0,1
100056a2:	e511                	bnez	a0,100056ae <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
100056a4:	a011                	j	100056a8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
100056a6:	a029                	j	100056b0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100056a8:	4532                	lw	a0,12(sp)
100056aa:	e501                	bnez	a0,100056b2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100056ac:	a011                	j	100056b0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100056ae:	a011                	j	100056b2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100056b0:	a805                	j	100056e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100056b2:	46d2                	lw	a3,20(sp)
100056b4:	4672                	lw	a2,28(sp)
100056b6:	5582                	lw	a1,32(sp)
100056b8:	5512                	lw	a0,36(sp)
        const_eval_select(($($val,)*), compiletime, runtime)
100056ba:	fffff097          	auipc	ra,0xfffff
100056be:	60e080e7          	jalr	1550(ra) # 10004cc8 <core::ub_checks::maybe_is_nonoverlapping::runtime>
        ) => {
100056c2:	ed01                	bnez	a0,100056da <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
100056c4:	a009                	j	100056c6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100056c6:	1000a537          	lui	a0,0x1000a
100056ca:	c8050513          	addi	a0,a0,-896 # 10009c80 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.11>
100056ce:	11b00593          	li	a1,283
100056d2:	00001097          	auipc	ra,0x1
100056d6:	f6a080e7          	jalr	-150(ra) # 1000663c <core::panicking::panic_nounwind>
            }
100056da:	40fa                	lw	ra,156(sp)
100056dc:	610d                	addi	sp,sp,160
100056de:	8082                	ret
100056e0:	b7dd                	j	100056c6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

100056e2 <core::fmt::Arguments::new_v1>:
    pub const fn new_v1<const P: usize, const A: usize>(
100056e2:	1141                	addi	sp,sp,-16
100056e4:	c22e                	sw	a1,4(sp)
100056e6:	85aa                	mv	a1,a0
100056e8:	4512                	lw	a0,4(sp)
100056ea:	c42a                	sw	a0,8(sp)
100056ec:	c632                	sw	a2,12(sp)
        Arguments { pieces, fmt: None, args }
100056ee:	c188                	sw	a0,0(a1)
100056f0:	4505                	li	a0,1
100056f2:	c1c8                	sw	a0,4(a1)
100056f4:	100096b7          	lui	a3,0x10009
100056f8:	b786a703          	lw	a4,-1160(a3) # 10008b78 <.Lanon.4833f29bfdb99ae1397fbf7e4aa89aae.0+0x10>
100056fc:	b7868693          	addi	a3,a3,-1160
10005700:	42d4                	lw	a3,4(a3)
10005702:	c998                	sw	a4,16(a1)
10005704:	c9d4                	sw	a3,20(a1)
10005706:	c590                	sw	a2,8(a1)
10005708:	c5c8                	sw	a0,12(a1)
    }
1000570a:	0141                	addi	sp,sp,16
1000570c:	8082                	ret

1000570e <core::mem::forget>:
/// [ub]: ../../reference/behavior-considered-undefined.html
#[inline]
#[rustc_const_stable(feature = "const_forget", since = "1.46.0")]
#[stable(feature = "rust1", since = "1.0.0")]
#[cfg_attr(not(test), rustc_diagnostic_item = "mem_forget")]
pub const fn forget<T>(t: T) {
1000570e:	1141                	addi	sp,sp,-16
10005710:	c62a                	sw	a0,12(sp)
    let _ = ManuallyDrop::new(t);
}
10005712:	0141                	addi	sp,sp,16
10005714:	8082                	ret

10005716 <core::num::<impl usize>::unchecked_mul::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
10005716:	1141                	addi	sp,sp,-16
10005718:	c42a                	sw	a0,8(sp)
1000571a:	c62e                	sw	a1,12(sp)
            let (a, b) = intrinsics::mul_with_overflow(self as $ActualT, rhs as $ActualT);
1000571c:	02b53533          	mulhu	a0,a0,a1
                ) => !lhs.overflowing_mul(rhs).1,
10005720:	e501                	bnez	a0,10005728 <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
10005722:	a009                	j	10005724 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
            }
10005724:	0141                	addi	sp,sp,16
10005726:	8082                	ret
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
10005728:	1000a537          	lui	a0,0x1000a
1000572c:	d9b50513          	addi	a0,a0,-613 # 10009d9b <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.13>
10005730:	0ba00593          	li	a1,186
10005734:	00001097          	auipc	ra,0x1
10005738:	f08080e7          	jalr	-248(ra) # 1000663c <core::panicking::panic_nounwind>

1000573c <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>:
1000573c:	1101                	addi	sp,sp,-32
1000573e:	ce06                	sw	ra,28(sp)
10005740:	c62a                	sw	a0,12(sp)
10005742:	cc2a                	sw	a0,24(sp)
10005744:	410c                	lw	a1,0(a0)
10005746:	c82e                	sw	a1,16(sp)
10005748:	4148                	lw	a0,4(a0)
1000574a:	4108                	lw	a0,0(a0)
1000574c:	ca2a                	sw	a0,20(sp)
1000574e:	c511                	beqz	a0,1000575a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
10005750:	a009                	j	10005752 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x16>
10005752:	45d2                	lw	a1,20(sp)
10005754:	4542                	lw	a0,16(sp)
10005756:	9582                	jalr	a1
10005758:	a009                	j	1000575a <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>+0x1e>
1000575a:	4532                	lw	a0,12(sp)
1000575c:	00000097          	auipc	ra,0x0
10005760:	15a080e7          	jalr	346(ra) # 100058b6 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005764:	40f2                	lw	ra,28(sp)
10005766:	6105                	addi	sp,sp,32
10005768:	8082                	ret

1000576a <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>>:
1000576a:	1141                	addi	sp,sp,-16
1000576c:	c606                	sw	ra,12(sp)
1000576e:	c22a                	sw	a0,4(sp)
10005770:	c42a                	sw	a0,8(sp)
10005772:	4108                	lw	a0,0(a0)
10005774:	00000097          	auipc	ra,0x0
10005778:	fc8080e7          	jalr	-56(ra) # 1000573c <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<(freertos_rust::task::Task,)>+Output = ()>>>
1000577c:	4512                	lw	a0,4(sp)
1000577e:	00000097          	auipc	ra,0x0
10005782:	19e080e7          	jalr	414(ra) # 1000591c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005786:	40b2                	lw	ra,12(sp)
10005788:	0141                	addi	sp,sp,16
1000578a:	8082                	ret

1000578c <core::ptr::drop_in_place<alloc::string::String>>:
1000578c:	1141                	addi	sp,sp,-16
1000578e:	c606                	sw	ra,12(sp)
10005790:	c42a                	sw	a0,8(sp)
10005792:	00000097          	auipc	ra,0x0
10005796:	00e080e7          	jalr	14(ra) # 100057a0 <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
1000579a:	40b2                	lw	ra,12(sp)
1000579c:	0141                	addi	sp,sp,16
1000579e:	8082                	ret

100057a0 <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
100057a0:	1141                	addi	sp,sp,-16
100057a2:	c606                	sw	ra,12(sp)
100057a4:	c22a                	sw	a0,4(sp)
100057a6:	c42a                	sw	a0,8(sp)
100057a8:	00000097          	auipc	ra,0x0
100057ac:	afc080e7          	jalr	-1284(ra) # 100052a4 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
100057b0:	4512                	lw	a0,4(sp)
100057b2:	00000097          	auipc	ra,0x0
100057b6:	00e080e7          	jalr	14(ra) # 100057c0 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
100057ba:	40b2                	lw	ra,12(sp)
100057bc:	0141                	addi	sp,sp,16
100057be:	8082                	ret

100057c0 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
100057c0:	1141                	addi	sp,sp,-16
100057c2:	c606                	sw	ra,12(sp)
100057c4:	c42a                	sw	a0,8(sp)
100057c6:	00000097          	auipc	ra,0x0
100057ca:	b08080e7          	jalr	-1272(ra) # 100052ce <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
100057ce:	40b2                	lw	ra,12(sp)
100057d0:	0141                	addi	sp,sp,16
100057d2:	8082                	ret

100057d4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100057d4:	1141                	addi	sp,sp,-16
100057d6:	c62a                	sw	a0,12(sp)
                (ptr: *mut () = ptr as *mut ()) => !ptr.is_null()
100057d8:	ed01                	bnez	a0,100057f0 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
100057da:	a009                	j	100057dc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100057dc:	1000a537          	lui	a0,0x1000a
100057e0:	e5550513          	addi	a0,a0,-427 # 10009e55 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.14>
100057e4:	0d200593          	li	a1,210
100057e8:	00001097          	auipc	ra,0x1
100057ec:	e54080e7          	jalr	-428(ra) # 1000663c <core::panicking::panic_nounwind>
            }
100057f0:	0141                	addi	sp,sp,16
100057f2:	8082                	ret

100057f4 <core::hint::assert_unchecked::precondition_check>:
            const fn precondition_check($($name:$ty),*) {
100057f4:	1141                	addi	sp,sp,-16
100057f6:	00a107a3          	sb	a0,15(sp)
            (cond: bool = cond) => cond,
100057fa:	ed01                	bnez	a0,10005812 <core::hint::assert_unchecked::precondition_check+0x1e>
100057fc:	a009                	j	100057fe <core::hint::assert_unchecked::precondition_check+0xa>
                    ::core::panicking::panic_nounwind(concat!("unsafe precondition(s) violated: ", $message,
100057fe:	1000a537          	lui	a0,0x1000a
10005802:	f2750513          	addi	a0,a0,-217 # 10009f27 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.17>
10005806:	0dd00593          	li	a1,221
1000580a:	00001097          	auipc	ra,0x1
1000580e:	e32080e7          	jalr	-462(ra) # 1000663c <core::panicking::panic_nounwind>
            }
10005812:	0141                	addi	sp,sp,16
10005814:	8082                	ret

10005816 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
    }

    #[cfg(not(no_global_oom_handling))]
    impl<T: Copy> ConvertVec for T {
        #[inline]
        fn to_vec<A: Allocator>(s: &[Self], alloc: A) -> Vec<Self, A> {
10005816:	7139                	addi	sp,sp,-64
10005818:	de06                	sw	ra,60(sp)
1000581a:	c032                	sw	a2,0(sp)
1000581c:	c42e                	sw	a1,8(sp)
1000581e:	862a                	mv	a2,a0
10005820:	4502                	lw	a0,0(sp)
10005822:	c232                	sw	a2,4(sp)
10005824:	ce2e                	sw	a1,28(sp)
10005826:	d02a                	sw	a0,32(sp)
            let mut v = Vec::with_capacity_in(s.len(), alloc);
10005828:	d42a                	sw	a0,40(sp)
            inner: RawVecInner::with_capacity_in(capacity, alloc, T::LAYOUT),
1000582a:	1000a6b7          	lui	a3,0x1000a
1000582e:	07468693          	addi	a3,a3,116 # 1000a074 <.Lanon.8a28aae9ee0f959550033b3f9dfb4eab.26>
10005832:	4605                	li	a2,1
10005834:	85b2                	mv	a1,a2
10005836:	00000097          	auipc	ra,0x0
1000583a:	95e080e7          	jalr	-1698(ra) # 10005194 <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
1000583e:	862a                	mv	a2,a0
10005840:	852e                	mv	a0,a1
10005842:	45a2                	lw	a1,8(sp)
        Vec { buf: RawVec::with_capacity_in(capacity, alloc), len: 0 }
10005844:	c832                	sw	a2,16(sp)
10005846:	ca2a                	sw	a0,20(sp)
10005848:	4501                	li	a0,0
1000584a:	cc2a                	sw	a0,24(sp)
    #[rustc_never_returns_null_ptr]
    #[rustc_as_ptr]
    #[inline(always)]
    #[must_use]
    pub const fn as_ptr(&self) -> *const T {
        self as *const [T] as *const T
1000584c:	d62e                	sw	a1,44(sp)
1000584e:	0808                	addi	a0,sp,16
            // SAFETY:
            // allocated above with the capacity of `s`, and initialize to `s.len()` in
            // ptr::copy_to_non_overlapping below.
            unsafe {
                s.as_ptr().copy_to_nonoverlapping(v.as_mut_ptr(), s.len());
10005850:	d82a                	sw	a0,48(sp)
        self.ptr.cast().as_non_null_ptr()
10005852:	4552                	lw	a0,20(sp)
10005854:	c62a                	sw	a0,12(sp)
        unsafe { mem::transmute::<Self, *mut T>(self) }
10005856:	da2a                	sw	a0,52(sp)
            if ::core::ub_checks::$kind() {
10005858:	a009                	j	1000585a <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
1000585a:	4702                	lw	a4,0(sp)
1000585c:	45b2                	lw	a1,12(sp)
1000585e:	4522                	lw	a0,8(sp)
10005860:	4685                	li	a3,1
                precondition_check($($arg,)*);
10005862:	8636                	mv	a2,a3
10005864:	00000097          	auipc	ra,0x0
10005868:	c28080e7          	jalr	-984(ra) # 1000548c <core::intrinsics::copy_nonoverlapping::precondition_check>
            if ::core::ub_checks::$kind() {
1000586c:	a009                	j	1000586e <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
1000586e:	4602                	lw	a2,0(sp)
10005870:	45a2                	lw	a1,8(sp)
10005872:	4532                	lw	a0,12(sp)
    unsafe { copy_nonoverlapping(src, dst, count) }
10005874:	00003097          	auipc	ra,0x3
10005878:	de2080e7          	jalr	-542(ra) # 10008656 <memcpy>
1000587c:	4592                	lw	a1,4(sp)
1000587e:	4502                	lw	a0,0(sp)
10005880:	0810                	addi	a2,sp,16
                v.set_len(s.len());
10005882:	dc32                	sw	a2,56(sp)
        self.len = new_len;
10005884:	cc2a                	sw	a0,24(sp)
            }
            v
10005886:	4562                	lw	a0,24(sp)
10005888:	c588                	sw	a0,8(a1)
1000588a:	4552                	lw	a0,20(sp)
1000588c:	c1c8                	sw	a0,4(a1)
1000588e:	4542                	lw	a0,16(sp)
10005890:	c188                	sw	a0,0(a1)
        }
10005892:	50f2                	lw	ra,60(sp)
10005894:	6121                	addi	sp,sp,64
10005896:	8082                	ret

10005898 <alloc::boxed::Box<T>::from_raw>:
    ///
    /// [memory layout]: self#memory-layout
    #[stable(feature = "box_raw", since = "1.4.0")]
    #[inline]
    #[must_use = "call `drop(Box::from_raw(ptr))` if you intend to drop the `Box`"]
    pub unsafe fn from_raw(raw: *mut T) -> Self {
10005898:	1141                	addi	sp,sp,-16
1000589a:	c606                	sw	ra,12(sp)
1000589c:	c02a                	sw	a0,0(sp)
1000589e:	c22a                	sw	a0,4(sp)
100058a0:	a009                	j	100058a2 <alloc::boxed::Box<T>::from_raw+0xa>
100058a2:	4502                	lw	a0,0(sp)
                precondition_check($($arg,)*);
100058a4:	00000097          	auipc	ra,0x0
100058a8:	f30080e7          	jalr	-208(ra) # 100057d4 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
            if ::core::ub_checks::$kind() {
100058ac:	a009                	j	100058ae <alloc::boxed::Box<T>::from_raw+0x16>
100058ae:	4502                	lw	a0,0(sp)
        unsafe { Self::from_raw_in(raw, Global) }
    }
100058b0:	40b2                	lw	ra,12(sp)
100058b2:	0141                	addi	sp,sp,16
100058b4:	8082                	ret

100058b6 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
}

#[stable(feature = "rust1", since = "1.0.0")]
unsafe impl<#[may_dangle] T: ?Sized, A: Allocator> Drop for Box<T, A> {
    #[inline]
    fn drop(&mut self) {
100058b6:	715d                	addi	sp,sp,-80
100058b8:	c686                	sw	ra,76(sp)
100058ba:	c42a                	sw	a0,8(sp)
100058bc:	d02a                	sw	a0,32(sp)
        // the T in the Box is dropped by the compiler before the destructor is run

        let ptr = self.0;
100058be:	410c                	lw	a1,0(a0)
100058c0:	c62e                	sw	a1,12(sp)
100058c2:	4148                	lw	a0,4(a0)
100058c4:	d22e                	sw	a1,36(sp)
100058c6:	d42a                	sw	a0,40(sp)

        unsafe {
            let layout = Layout::for_value_raw(ptr.as_ptr());
100058c8:	d62e                	sw	a1,44(sp)
100058ca:	d82a                	sw	a0,48(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn size_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::size_of_val(val) }
100058cc:	414c                	lw	a1,4(a0)
100058ce:	da2e                	sw	a1,52(sp)
100058d0:	55d2                	lw	a1,52(sp)
100058d2:	c82e                	sw	a1,16(sp)
100058d4:	dc2e                	sw	a1,56(sp)
#[inline]
#[must_use]
#[unstable(feature = "layout_for_ptr", issue = "69835")]
pub const unsafe fn align_of_val_raw<T: ?Sized>(val: *const T) -> usize {
    // SAFETY: the caller must provide a valid raw pointer
    unsafe { intrinsics::min_align_of_val(val) }
100058d6:	4508                	lw	a0,8(a0)
100058d8:	de2a                	sw	a0,60(sp)
100058da:	5572                	lw	a0,60(sp)
100058dc:	ca2a                	sw	a0,20(sp)
100058de:	c0aa                	sw	a0,64(sp)
100058e0:	a009                	j	100058e2 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
100058e2:	45d2                	lw	a1,20(sp)
100058e4:	4542                	lw	a0,16(sp)
                precondition_check($($arg,)*);
100058e6:	fffff097          	auipc	ra,0xfffff
100058ea:	31c080e7          	jalr	796(ra) # 10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100058ee:	a009                	j	100058f0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
100058f0:	4542                	lw	a0,16(sp)
100058f2:	45d2                	lw	a1,20(sp)
        unsafe { Layout { size, align: mem::transmute(align) } }
100058f4:	ce2a                	sw	a0,28(sp)
100058f6:	cc2e                	sw	a1,24(sp)
100058f8:	082c                	addi	a1,sp,24
            if layout.size() != 0 {
100058fa:	c2ae                	sw	a1,68(sp)
100058fc:	e509                	bnez	a0,10005906 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
100058fe:	a009                	j	10005900 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
                self.1.deallocate(From::from(ptr.cast()), layout);
            }
        }
    }
10005900:	40b6                	lw	ra,76(sp)
10005902:	6161                	addi	sp,sp,80
10005904:	8082                	ret
10005906:	45b2                	lw	a1,12(sp)
10005908:	4522                	lw	a0,8(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
1000590a:	0521                	addi	a0,a0,8
        unsafe { NonNull { pointer: self.as_ptr() as *mut U } }
1000590c:	c4ae                	sw	a1,72(sp)
1000590e:	4662                	lw	a2,24(sp)
10005910:	46f2                	lw	a3,28(sp)
10005912:	00000097          	auipc	ra,0x0
10005916:	91a080e7          	jalr	-1766(ra) # 1000522c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
1000591a:	b7dd                	j	10005900 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

1000591c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
    fn drop(&mut self) {
1000591c:	7139                	addi	sp,sp,-64
1000591e:	de06                	sw	ra,60(sp)
10005920:	c02a                	sw	a0,0(sp)
10005922:	cc2a                	sw	a0,24(sp)
        let ptr = self.0;
10005924:	4108                	lw	a0,0(a0)
10005926:	c22a                	sw	a0,4(sp)
10005928:	ce2a                	sw	a0,28(sp)
            let layout = Layout::for_value_raw(ptr.as_ptr());
1000592a:	d02a                	sw	a0,32(sp)
1000592c:	4521                	li	a0,8
    unsafe { intrinsics::size_of_val(val) }
1000592e:	d22a                	sw	a0,36(sp)
10005930:	5512                	lw	a0,36(sp)
10005932:	c42a                	sw	a0,8(sp)
10005934:	d42a                	sw	a0,40(sp)
10005936:	4511                	li	a0,4
    unsafe { intrinsics::min_align_of_val(val) }
10005938:	d62a                	sw	a0,44(sp)
1000593a:	5532                	lw	a0,44(sp)
1000593c:	c62a                	sw	a0,12(sp)
1000593e:	d82a                	sw	a0,48(sp)
            if ::core::ub_checks::$kind() {
10005940:	a009                	j	10005942 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
10005942:	45b2                	lw	a1,12(sp)
10005944:	4522                	lw	a0,8(sp)
                precondition_check($($arg,)*);
10005946:	fffff097          	auipc	ra,0xfffff
1000594a:	2bc080e7          	jalr	700(ra) # 10004c02 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000594e:	a009                	j	10005950 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
10005950:	4522                	lw	a0,8(sp)
10005952:	45b2                	lw	a1,12(sp)
10005954:	ca2a                	sw	a0,20(sp)
10005956:	c82e                	sw	a1,16(sp)
10005958:	080c                	addi	a1,sp,16
            if layout.size() != 0 {
1000595a:	da2e                	sw	a1,52(sp)
1000595c:	e509                	bnez	a0,10005966 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
1000595e:	a009                	j	10005960 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
    }
10005960:	50f2                	lw	ra,60(sp)
10005962:	6121                	addi	sp,sp,64
10005964:	8082                	ret
10005966:	4592                	lw	a1,4(sp)
10005968:	4502                	lw	a0,0(sp)
                self.1.deallocate(From::from(ptr.cast()), layout);
1000596a:	0511                	addi	a0,a0,4
1000596c:	dc2e                	sw	a1,56(sp)
1000596e:	4642                	lw	a2,16(sp)
10005970:	46d2                	lw	a3,20(sp)
10005972:	00000097          	auipc	ra,0x0
10005976:	8ba080e7          	jalr	-1862(ra) # 1000522c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
            if layout.size() != 0 {
1000597a:	b7dd                	j	10005960 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

1000597c <<alloc::string::String as core::convert::From<&str>>::from>:
impl From<&str> for String {
    /// Converts a `&str` into a [`String`].
    ///
    /// The result is allocated on the heap.
    #[inline]
    fn from(s: &str) -> String {
1000597c:	7179                	addi	sp,sp,-48
1000597e:	d606                	sw	ra,44(sp)
10005980:	c42a                	sw	a0,8(sp)
10005982:	cc2e                	sw	a1,24(sp)
10005984:	ce32                	sw	a2,28(sp)
10005986:	d22e                	sw	a1,36(sp)
10005988:	d432                	sw	a2,40(sp)
1000598a:	0068                	addi	a0,sp,12
        T::to_vec(s, alloc)
1000598c:	00000097          	auipc	ra,0x0
10005990:	e8a080e7          	jalr	-374(ra) # 10005816 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10005994:	45a2                	lw	a1,8(sp)
        String { vec: bytes }
10005996:	4552                	lw	a0,20(sp)
10005998:	c588                	sw	a0,8(a1)
1000599a:	4542                	lw	a0,16(sp)
1000599c:	c1c8                	sw	a0,4(a1)
1000599e:	4532                	lw	a0,12(sp)
100059a0:	c188                	sw	a0,0(a1)
        s.to_owned()
    }
100059a2:	50b2                	lw	ra,44(sp)
100059a4:	6145                	addi	sp,sp,48
100059a6:	8082                	ret

100059a8 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:

#[stable(feature = "boxed_closure_impls", since = "1.35.0")]
impl<Args: Tuple, F: FnOnce<Args> + ?Sized, A: Allocator> FnOnce<Args> for Box<F, A> {
    type Output = <F as FnOnce<Args>>::Output;

    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
100059a8:	1141                	addi	sp,sp,-16
100059aa:	c606                	sw	ra,12(sp)
100059ac:	c02e                	sw	a1,0(sp)
100059ae:	c42a                	sw	a0,8(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
100059b0:	c22a                	sw	a0,4(sp)
100059b2:	4592                	lw	a1,4(sp)
100059b4:	4188                	lw	a0,0(a1)
100059b6:	41cc                	lw	a1,4(a1)
100059b8:	4602                	lw	a2,0(sp)
100059ba:	00000097          	auipc	ra,0x0
100059be:	018080e7          	jalr	24(ra) # 100059d2 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
100059c2:	0048                	addi	a0,sp,4
100059c4:	00000097          	auipc	ra,0x0
100059c8:	f58080e7          	jalr	-168(ra) # 1000591c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
100059cc:	40b2                	lw	ra,12(sp)
100059ce:	0141                	addi	sp,sp,16
100059d0:	8082                	ret

100059d2 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
    extern "rust-call" fn call_once(self, args: Args) -> Self::Output {
100059d2:	1101                	addi	sp,sp,-32
100059d4:	ce06                	sw	ra,28(sp)
100059d6:	c432                	sw	a2,8(sp)
100059d8:	ca2a                	sw	a0,20(sp)
100059da:	cc2e                	sw	a1,24(sp)
        <F as FnOnce<Args>>::call_once(*self, args)
100059dc:	c62a                	sw	a0,12(sp)
100059de:	c82e                	sw	a1,16(sp)
100059e0:	4532                	lw	a0,12(sp)
100059e2:	45c2                	lw	a1,16(sp)
100059e4:	45d0                	lw	a2,12(a1)
100059e6:	45a2                	lw	a1,8(sp)
100059e8:	9602                	jalr	a2
100059ea:	0068                	addi	a0,sp,12
100059ec:	00000097          	auipc	ra,0x0
100059f0:	eca080e7          	jalr	-310(ra) # 100058b6 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
    }
100059f4:	40f2                	lw	ra,28(sp)
100059f6:	6105                	addi	sp,sp,32
100059f8:	8082                	ret

100059fa <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
*/

pub struct FreeRtosAllocator;

unsafe impl GlobalAlloc for FreeRtosAllocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
100059fa:	1101                	addi	sp,sp,-32
100059fc:	ce06                	sw	ra,28(sp)
100059fe:	c62e                	sw	a1,12(sp)
10005a00:	c832                	sw	a2,16(sp)
10005a02:	ca2a                	sw	a0,20(sp)
10005a04:	0068                	addi	a0,sp,12
        let res = freertos_rs_pvPortMalloc(layout.size() as u32);
10005a06:	fffff097          	auipc	ra,0xfffff
10005a0a:	22a080e7          	jalr	554(ra) # 10004c30 <core::alloc::layout::Layout::size>
10005a0e:	fffff097          	auipc	ra,0xfffff
10005a12:	ac4080e7          	jalr	-1340(ra) # 100044d2 <freertos_rs_pvPortMalloc>
10005a16:	cc2a                	sw	a0,24(sp)
        return res as *mut u8;
    }
10005a18:	40f2                	lw	ra,28(sp)
10005a1a:	6105                	addi	sp,sp,32
10005a1c:	8082                	ret

10005a1e <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:

    unsafe fn dealloc(&self, ptr: *mut u8, _layout: Layout) {
10005a1e:	1101                	addi	sp,sp,-32
10005a20:	ce06                	sw	ra,28(sp)
10005a22:	c42e                	sw	a1,8(sp)
10005a24:	85aa                	mv	a1,a0
10005a26:	4522                	lw	a0,8(sp)
10005a28:	c62e                	sw	a1,12(sp)
10005a2a:	c82a                	sw	a0,16(sp)
10005a2c:	ca32                	sw	a2,20(sp)
10005a2e:	cc36                	sw	a3,24(sp)
        freertos_rs_vPortFree(ptr as FreeRtosVoidPtr)
10005a30:	fffff097          	auipc	ra,0xfffff
10005a34:	ac2080e7          	jalr	-1342(ra) # 100044f2 <freertos_rs_vPortFree>
    }
10005a38:	40f2                	lw	ra,28(sp)
10005a3a:	6105                	addi	sp,sp,32
10005a3c:	8082                	ret

10005a3e <<&T as core::fmt::Debug>::fmt>:
macro_rules! fmt_refs {
    ($($tr:ident),*) => {
        $(
        #[stable(feature = "rust1", since = "1.0.0")]
        impl<T: ?Sized + $tr> $tr for &T {
            fn fmt(&self, f: &mut Formatter<'_>) -> Result { $tr::fmt(&**self, f) }
10005a3e:	1141                	addi	sp,sp,-16
10005a40:	c606                	sw	ra,12(sp)
10005a42:	862e                	mv	a2,a1
10005a44:	85aa                	mv	a1,a0
10005a46:	c22e                	sw	a1,4(sp)
10005a48:	c432                	sw	a2,8(sp)
10005a4a:	4188                	lw	a0,0(a1)
10005a4c:	41cc                	lw	a1,4(a1)
10005a4e:	00002097          	auipc	ra,0x2
10005a52:	a38080e7          	jalr	-1480(ra) # 10007486 <<str as core::fmt::Debug>::fmt>
10005a56:	40b2                	lw	ra,12(sp)
10005a58:	0141                	addi	sp,sp,16
10005a5a:	8082                	ret

10005a5c <<&T as core::fmt::Debug>::fmt>:
10005a5c:	1141                	addi	sp,sp,-16
10005a5e:	c606                	sw	ra,12(sp)
10005a60:	c22a                	sw	a0,4(sp)
10005a62:	c42e                	sw	a1,8(sp)
10005a64:	4108                	lw	a0,0(a0)
10005a66:	00000097          	auipc	ra,0x0
10005a6a:	00e080e7          	jalr	14(ra) # 10005a74 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
10005a6e:	40b2                	lw	ra,12(sp)
10005a70:	0141                	addi	sp,sp,16
10005a72:	8082                	ret

10005a74 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
                fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
10005a74:	1101                	addi	sp,sp,-32
10005a76:	ce06                	sw	ra,28(sp)
10005a78:	c42e                	sw	a1,8(sp)
10005a7a:	c62a                	sw	a0,12(sp)
10005a7c:	ca2a                	sw	a0,20(sp)
10005a7e:	cc2e                	sw	a1,24(sp)
                    if f.debug_lower_hex() {
10005a80:	0145c503          	lbu	a0,20(a1)
10005a84:	8941                	andi	a0,a0,16
10005a86:	e909                	bnez	a0,10005a98 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
10005a88:	a009                	j	10005a8a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
10005a8a:	4522                	lw	a0,8(sp)
                    } else if f.debug_upper_hex() {
10005a8c:	01454503          	lbu	a0,20(a0)
10005a90:	02057513          	andi	a0,a0,32
10005a94:	c919                	beqz	a0,10005aaa <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
10005a96:	a01d                	j	10005abc <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
10005a98:	45a2                	lw	a1,8(sp)
10005a9a:	4532                	lw	a0,12(sp)
                        fmt::LowerHex::fmt(self, f)
10005a9c:	00002097          	auipc	ra,0x2
10005aa0:	4e6080e7          	jalr	1254(ra) # 10007f82 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10005aa4:	00a109a3          	sb	a0,19(sp)
10005aa8:	a025                	j	10005ad0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005aaa:	45a2                	lw	a1,8(sp)
10005aac:	4532                	lw	a0,12(sp)
                        fmt::Display::fmt(self, f)
10005aae:	00002097          	auipc	ra,0x2
10005ab2:	5a0080e7          	jalr	1440(ra) # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005ab6:	00a109a3          	sb	a0,19(sp)
10005aba:	a811                	j	10005ace <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005abc:	45a2                	lw	a1,8(sp)
10005abe:	4532                	lw	a0,12(sp)
                        fmt::UpperHex::fmt(self, f)
10005ac0:	00002097          	auipc	ra,0x2
10005ac4:	528080e7          	jalr	1320(ra) # 10007fe8 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10005ac8:	00a109a3          	sb	a0,19(sp)
10005acc:	a009                	j	10005ace <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
                    if f.debug_lower_hex() {
10005ace:	a009                	j	10005ad0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
                }
10005ad0:	01314503          	lbu	a0,19(sp)
10005ad4:	40f2                	lw	ra,28(sp)
10005ad6:	6105                	addi	sp,sp,32
10005ad8:	8082                	ret

10005ada <core::fmt::Write::write_fmt>:
10005ada:	1141                	addi	sp,sp,-16
10005adc:	c606                	sw	ra,12(sp)
10005ade:	c422                	sw	s0,8(sp)
10005ae0:	0800                	addi	s0,sp,16
10005ae2:	862e                	mv	a2,a1
10005ae4:	1000a5b7          	lui	a1,0x1000a
10005ae8:	08c58593          	addi	a1,a1,140 # 1000a08c <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10005aec:	40b2                	lw	ra,12(sp)
10005aee:	4422                	lw	s0,8(sp)
10005af0:	0141                	addi	sp,sp,16
10005af2:	00001317          	auipc	t1,0x1
10005af6:	0a430067          	jr	164(t1) # 10006b96 <core::fmt::write>

10005afa <core::ptr::drop_in_place<alloc::string::String>>:
10005afa:	1141                	addi	sp,sp,-16
10005afc:	c606                	sw	ra,12(sp)
10005afe:	c422                	sw	s0,8(sp)
10005b00:	0800                	addi	s0,sp,16
10005b02:	410c                	lw	a1,0(a0)
10005b04:	c991                	beqz	a1,10005b18 <core::ptr::drop_in_place<alloc::string::String>+0x1e>
10005b06:	4148                	lw	a0,4(a0)
10005b08:	4605                	li	a2,1
10005b0a:	40b2                	lw	ra,12(sp)
10005b0c:	4422                	lw	s0,8(sp)
10005b0e:	0141                	addi	sp,sp,16
10005b10:	ffffb317          	auipc	t1,0xffffb
10005b14:	9da30067          	jr	-1574(t1) # 100004ea <__rust_dealloc>
10005b18:	40b2                	lw	ra,12(sp)
10005b1a:	4422                	lw	s0,8(sp)
10005b1c:	0141                	addi	sp,sp,16
10005b1e:	8082                	ret

10005b20 <<core::fmt::Error as core::fmt::Debug>::fmt>:
10005b20:	1141                	addi	sp,sp,-16
10005b22:	c606                	sw	ra,12(sp)
10005b24:	c422                	sw	s0,8(sp)
10005b26:	0800                	addi	s0,sp,16
10005b28:	1000a6b7          	lui	a3,0x1000a
10005b2c:	08468693          	addi	a3,a3,132 # 1000a084 <.Lanon.b44582d197ea574d8712d3415ff70331.1>
10005b30:	4615                	li	a2,5
10005b32:	852e                	mv	a0,a1
10005b34:	85b6                	mv	a1,a3
10005b36:	40b2                	lw	ra,12(sp)
10005b38:	4422                	lw	s0,8(sp)
10005b3a:	0141                	addi	sp,sp,16
10005b3c:	00001317          	auipc	t1,0x1
10005b40:	61a30067          	jr	1562(t1) # 10007156 <core::fmt::Formatter::write_str>

10005b44 <alloc::raw_vec::capacity_overflow>:
10005b44:	1101                	addi	sp,sp,-32
10005b46:	ce06                	sw	ra,28(sp)
10005b48:	cc22                	sw	s0,24(sp)
10005b4a:	1000                	addi	s0,sp,32
10005b4c:	85aa                	mv	a1,a0
10005b4e:	1000a537          	lui	a0,0x1000a
10005b52:	0b850513          	addi	a0,a0,184 # 1000a0b8 <.Lanon.b44582d197ea574d8712d3415ff70331.8>
10005b56:	4605                	li	a2,1
10005b58:	fe042823          	sw	zero,-16(s0)
10005b5c:	4691                	li	a3,4
10005b5e:	fea42023          	sw	a0,-32(s0)
10005b62:	fec42223          	sw	a2,-28(s0)
10005b66:	fed42423          	sw	a3,-24(s0)
10005b6a:	fe042623          	sw	zero,-20(s0)
10005b6e:	fe040513          	addi	a0,s0,-32
10005b72:	00001097          	auipc	ra,0x1
10005b76:	a1e080e7          	jalr	-1506(ra) # 10006590 <core::panicking::panic_fmt>

10005b7a <alloc::raw_vec::RawVec<T,A>::grow_one>:
10005b7a:	7179                	addi	sp,sp,-48
10005b7c:	d606                	sw	ra,44(sp)
10005b7e:	d422                	sw	s0,40(sp)
10005b80:	d226                	sw	s1,36(sp)
10005b82:	d04a                	sw	s2,32(sp)
10005b84:	ce4e                	sw	s3,28(sp)
10005b86:	1800                	addi	s0,sp,48
10005b88:	89aa                	mv	s3,a0
10005b8a:	4108                	lw	a0,0(a0)
10005b8c:	00151493          	slli	s1,a0,0x1
10005b90:	4621                	li	a2,8
10005b92:	892e                	mv	s2,a1
10005b94:	00966363          	bltu	a2,s1,10005b9a <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
10005b98:	44a1                	li	s1,8
10005b9a:	0404c663          	bltz	s1,10005be6 <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
10005b9e:	c901                	beqz	a0,10005bae <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
10005ba0:	0049a583          	lw	a1,4(s3)
10005ba4:	feb42023          	sw	a1,-32(s0)
10005ba8:	fea42423          	sw	a0,-24(s0)
10005bac:	4505                	li	a0,1
10005bae:	fea42223          	sw	a0,-28(s0)
10005bb2:	fd440513          	addi	a0,s0,-44
10005bb6:	4585                	li	a1,1
10005bb8:	fe040693          	addi	a3,s0,-32
10005bbc:	8626                	mv	a2,s1
10005bbe:	00000097          	auipc	ra,0x0
10005bc2:	0ee080e7          	jalr	238(ra) # 10005cac <alloc::raw_vec::finish_grow>
10005bc6:	fd442503          	lw	a0,-44(s0)
10005bca:	e505                	bnez	a0,10005bf2 <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
10005bcc:	fd842503          	lw	a0,-40(s0)
10005bd0:	0099a023          	sw	s1,0(s3)
10005bd4:	00a9a223          	sw	a0,4(s3)
10005bd8:	50b2                	lw	ra,44(sp)
10005bda:	5422                	lw	s0,40(sp)
10005bdc:	5492                	lw	s1,36(sp)
10005bde:	5902                	lw	s2,32(sp)
10005be0:	49f2                	lw	s3,28(sp)
10005be2:	6145                	addi	sp,sp,48
10005be4:	8082                	ret
10005be6:	4501                	li	a0,0
10005be8:	864a                	mv	a2,s2
10005bea:	00000097          	auipc	ra,0x0
10005bee:	140080e7          	jalr	320(ra) # 10005d2a <alloc::raw_vec::handle_error>
10005bf2:	fd842503          	lw	a0,-40(s0)
10005bf6:	fdc42583          	lw	a1,-36(s0)
10005bfa:	864a                	mv	a2,s2
10005bfc:	00000097          	auipc	ra,0x0
10005c00:	12e080e7          	jalr	302(ra) # 10005d2a <alloc::raw_vec::handle_error>

10005c04 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
10005c04:	7179                	addi	sp,sp,-48
10005c06:	d606                	sw	ra,44(sp)
10005c08:	d422                	sw	s0,40(sp)
10005c0a:	d226                	sw	s1,36(sp)
10005c0c:	d04a                	sw	s2,32(sp)
10005c0e:	1800                	addi	s0,sp,48
10005c10:	00c584b3          	add	s1,a1,a2
10005c14:	06b4e763          	bltu	s1,a1,10005c82 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10005c18:	892a                	mv	s2,a0
10005c1a:	4108                	lw	a0,0(a0)
10005c1c:	00151593          	slli	a1,a0,0x1
10005c20:	0495fa63          	bgeu	a1,s1,10005c74 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
10005c24:	45a1                	li	a1,8
10005c26:	0495fb63          	bgeu	a1,s1,10005c7c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
10005c2a:	0404cc63          	bltz	s1,10005c82 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10005c2e:	c901                	beqz	a0,10005c3e <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
10005c30:	00492583          	lw	a1,4(s2)
10005c34:	feb42223          	sw	a1,-28(s0)
10005c38:	fea42623          	sw	a0,-20(s0)
10005c3c:	4505                	li	a0,1
10005c3e:	fea42423          	sw	a0,-24(s0)
10005c42:	fd840513          	addi	a0,s0,-40
10005c46:	4585                	li	a1,1
10005c48:	fe440693          	addi	a3,s0,-28
10005c4c:	8626                	mv	a2,s1
10005c4e:	00000097          	auipc	ra,0x0
10005c52:	05e080e7          	jalr	94(ra) # 10005cac <alloc::raw_vec::finish_grow>
10005c56:	fd842503          	lw	a0,-40(s0)
10005c5a:	ed0d                	bnez	a0,10005c94 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
10005c5c:	fdc42503          	lw	a0,-36(s0)
10005c60:	00992023          	sw	s1,0(s2)
10005c64:	00a92223          	sw	a0,4(s2)
10005c68:	50b2                	lw	ra,44(sp)
10005c6a:	5422                	lw	s0,40(sp)
10005c6c:	5492                	lw	s1,36(sp)
10005c6e:	5902                	lw	s2,32(sp)
10005c70:	6145                	addi	sp,sp,48
10005c72:	8082                	ret
10005c74:	84ae                	mv	s1,a1
10005c76:	45a1                	li	a1,8
10005c78:	fa95e9e3          	bltu	a1,s1,10005c2a <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
10005c7c:	44a1                	li	s1,8
10005c7e:	fa04d8e3          	bgez	s1,10005c2e <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
10005c82:	4501                	li	a0,0
10005c84:	1000a637          	lui	a2,0x1000a
10005c88:	0dc60613          	addi	a2,a2,220 # 1000a0dc <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10005c8c:	00000097          	auipc	ra,0x0
10005c90:	09e080e7          	jalr	158(ra) # 10005d2a <alloc::raw_vec::handle_error>
10005c94:	fdc42503          	lw	a0,-36(s0)
10005c98:	fe042583          	lw	a1,-32(s0)
10005c9c:	1000a637          	lui	a2,0x1000a
10005ca0:	0dc60613          	addi	a2,a2,220 # 1000a0dc <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10005ca4:	00000097          	auipc	ra,0x0
10005ca8:	086080e7          	jalr	134(ra) # 10005d2a <alloc::raw_vec::handle_error>

10005cac <alloc::raw_vec::finish_grow>:
10005cac:	1101                	addi	sp,sp,-32
10005cae:	ce06                	sw	ra,28(sp)
10005cb0:	cc22                	sw	s0,24(sp)
10005cb2:	ca26                	sw	s1,20(sp)
10005cb4:	c84a                	sw	s2,16(sp)
10005cb6:	c64e                	sw	s3,12(sp)
10005cb8:	1000                	addi	s0,sp,32
10005cba:	892a                	mv	s2,a0
10005cbc:	04064763          	bltz	a2,10005d0a <alloc::raw_vec::finish_grow+0x5e>
10005cc0:	84b2                	mv	s1,a2
10005cc2:	89ae                	mv	s3,a1
10005cc4:	42c8                	lw	a0,4(a3)
10005cc6:	c10d                	beqz	a0,10005ce8 <alloc::raw_vec::finish_grow+0x3c>
10005cc8:	468c                	lw	a1,8(a3)
10005cca:	cd99                	beqz	a1,10005ce8 <alloc::raw_vec::finish_grow+0x3c>
10005ccc:	4288                	lw	a0,0(a3)
10005cce:	864e                	mv	a2,s3
10005cd0:	86a6                	mv	a3,s1
10005cd2:	ffffb097          	auipc	ra,0xffffb
10005cd6:	854080e7          	jalr	-1964(ra) # 10000526 <__rust_realloc>
10005cda:	c11d                	beqz	a0,10005d00 <alloc::raw_vec::finish_grow+0x54>
10005cdc:	4581                	li	a1,0
10005cde:	00a92223          	sw	a0,4(s2)
10005ce2:	00992423          	sw	s1,8(s2)
10005ce6:	a02d                	j	10005d10 <alloc::raw_vec::finish_grow+0x64>
10005ce8:	cc8d                	beqz	s1,10005d22 <alloc::raw_vec::finish_grow+0x76>
10005cea:	1000c537          	lui	a0,0x1000c
10005cee:	ce954003          	lbu	zero,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10005cf2:	8526                	mv	a0,s1
10005cf4:	85ce                	mv	a1,s3
10005cf6:	ffffa097          	auipc	ra,0xffffa
10005cfa:	7c8080e7          	jalr	1992(ra) # 100004be <__rust_alloc>
10005cfe:	fd79                	bnez	a0,10005cdc <alloc::raw_vec::finish_grow+0x30>
10005d00:	01392223          	sw	s3,4(s2)
10005d04:	00992423          	sw	s1,8(s2)
10005d08:	a019                	j	10005d0e <alloc::raw_vec::finish_grow+0x62>
10005d0a:	00092223          	sw	zero,4(s2)
10005d0e:	4585                	li	a1,1
10005d10:	00b92023          	sw	a1,0(s2)
10005d14:	40f2                	lw	ra,28(sp)
10005d16:	4462                	lw	s0,24(sp)
10005d18:	44d2                	lw	s1,20(sp)
10005d1a:	4942                	lw	s2,16(sp)
10005d1c:	49b2                	lw	s3,12(sp)
10005d1e:	6105                	addi	sp,sp,32
10005d20:	8082                	ret
10005d22:	854e                	mv	a0,s3
10005d24:	fa099ce3          	bnez	s3,10005cdc <alloc::raw_vec::finish_grow+0x30>
10005d28:	bfe1                	j	10005d00 <alloc::raw_vec::finish_grow+0x54>

10005d2a <alloc::raw_vec::handle_error>:
10005d2a:	1141                	addi	sp,sp,-16
10005d2c:	c606                	sw	ra,12(sp)
10005d2e:	c422                	sw	s0,8(sp)
10005d30:	0800                	addi	s0,sp,16
10005d32:	e511                	bnez	a0,10005d3e <alloc::raw_vec::handle_error+0x14>
10005d34:	8532                	mv	a0,a2
10005d36:	00000097          	auipc	ra,0x0
10005d3a:	e0e080e7          	jalr	-498(ra) # 10005b44 <alloc::raw_vec::capacity_overflow>
10005d3e:	00000097          	auipc	ra,0x0
10005d42:	008080e7          	jalr	8(ra) # 10005d46 <alloc::alloc::handle_alloc_error>

10005d46 <alloc::alloc::handle_alloc_error>:
10005d46:	1141                	addi	sp,sp,-16
10005d48:	c606                	sw	ra,12(sp)
10005d4a:	c422                	sw	s0,8(sp)
10005d4c:	0800                	addi	s0,sp,16
10005d4e:	862a                	mv	a2,a0
10005d50:	852e                	mv	a0,a1
10005d52:	85b2                	mv	a1,a2
10005d54:	ffffb097          	auipc	ra,0xffffb
10005d58:	744080e7          	jalr	1860(ra) # 10001498 <__rust_alloc_error_handler>

10005d5c <__rdl_oom>:
10005d5c:	7179                	addi	sp,sp,-48
10005d5e:	d606                	sw	ra,44(sp)
10005d60:	d422                	sw	s0,40(sp)
10005d62:	1800                	addi	s0,sp,48
10005d64:	1000c5b7          	lui	a1,0x1000c
10005d68:	ce85c583          	lbu	a1,-792(a1) # 1000bce8 <__rust_alloc_error_handler_should_panic>
10005d6c:	fca42a23          	sw	a0,-44(s0)
10005d70:	fd440513          	addi	a0,s0,-44
10005d74:	e5b1                	bnez	a1,10005dc0 <__rdl_oom+0x64>
10005d76:	100085b7          	lui	a1,0x10008
10005d7a:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005d7e:	1000a637          	lui	a2,0x1000a
10005d82:	12860613          	addi	a2,a2,296 # 1000a128 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10005d86:	4689                	li	a3,2
10005d88:	fe042423          	sw	zero,-24(s0)
10005d8c:	ff040713          	addi	a4,s0,-16
10005d90:	fea42823          	sw	a0,-16(s0)
10005d94:	feb42a23          	sw	a1,-12(s0)
10005d98:	4505                	li	a0,1
10005d9a:	fcc42c23          	sw	a2,-40(s0)
10005d9e:	fcd42e23          	sw	a3,-36(s0)
10005da2:	fee42023          	sw	a4,-32(s0)
10005da6:	fea42223          	sw	a0,-28(s0)
10005daa:	1000a637          	lui	a2,0x1000a
10005dae:	13860613          	addi	a2,a2,312 # 1000a138 <.Lanon.b44582d197ea574d8712d3415ff70331.18>
10005db2:	fd840513          	addi	a0,s0,-40
10005db6:	4581                	li	a1,0
10005db8:	00000097          	auipc	ra,0x0
10005dbc:	7fa080e7          	jalr	2042(ra) # 100065b2 <core::panicking::panic_nounwind_fmt>
10005dc0:	100085b7          	lui	a1,0x10008
10005dc4:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005dc8:	1000a637          	lui	a2,0x1000a
10005dcc:	12860613          	addi	a2,a2,296 # 1000a128 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10005dd0:	4689                	li	a3,2
10005dd2:	fe042423          	sw	zero,-24(s0)
10005dd6:	ff040713          	addi	a4,s0,-16
10005dda:	fea42823          	sw	a0,-16(s0)
10005dde:	feb42a23          	sw	a1,-12(s0)
10005de2:	4505                	li	a0,1
10005de4:	fcc42c23          	sw	a2,-40(s0)
10005de8:	fcd42e23          	sw	a3,-36(s0)
10005dec:	fee42023          	sw	a4,-32(s0)
10005df0:	fea42223          	sw	a0,-28(s0)
10005df4:	1000a5b7          	lui	a1,0x1000a
10005df8:	14858593          	addi	a1,a1,328 # 1000a148 <.Lanon.b44582d197ea574d8712d3415ff70331.19>
10005dfc:	fd840513          	addi	a0,s0,-40
10005e00:	00000097          	auipc	ra,0x0
10005e04:	790080e7          	jalr	1936(ra) # 10006590 <core::panicking::panic_fmt>

10005e08 <alloc::fmt::format::format_inner>:
10005e08:	7179                	addi	sp,sp,-48
10005e0a:	d606                	sw	ra,44(sp)
10005e0c:	d422                	sw	s0,40(sp)
10005e0e:	d226                	sw	s1,36(sp)
10005e10:	d04a                	sw	s2,32(sp)
10005e12:	ce4e                	sw	s3,28(sp)
10005e14:	cc52                	sw	s4,24(sp)
10005e16:	1800                	addi	s0,sp,48
10005e18:	89ae                	mv	s3,a1
10005e1a:	41cc                	lw	a1,4(a1)
10005e1c:	892a                	mv	s2,a0
10005e1e:	c585                	beqz	a1,10005e46 <alloc::fmt::format::format_inner+0x3e>
10005e20:	4481                	li	s1,0
10005e22:	0009a503          	lw	a0,0(s3)
10005e26:	00450613          	addi	a2,a0,4
10005e2a:	4214                	lw	a3,0(a2)
10005e2c:	15fd                	addi	a1,a1,-1
10005e2e:	94b6                	add	s1,s1,a3
10005e30:	0621                	addi	a2,a2,8
10005e32:	fde5                	bnez	a1,10005e2a <alloc::fmt::format::format_inner+0x22>
10005e34:	00c9a583          	lw	a1,12(s3)
10005e38:	c195                	beqz	a1,10005e5c <alloc::fmt::format::format_inner+0x54>
10005e3a:	45bd                	li	a1,15
10005e3c:	0095e963          	bltu	a1,s1,10005e4e <alloc::fmt::format::format_inner+0x46>
10005e40:	4148                	lw	a0,4(a0)
10005e42:	cd0d                	beqz	a0,10005e7c <alloc::fmt::format::format_inner+0x74>
10005e44:	a029                	j	10005e4e <alloc::fmt::format::format_inner+0x46>
10005e46:	00c9a503          	lw	a0,12(s3)
10005e4a:	c90d                	beqz	a0,10005e7c <alloc::fmt::format::format_inner+0x74>
10005e4c:	4481                	li	s1,0
10005e4e:	00902533          	sgtz	a0,s1
10005e52:	40a00533          	neg	a0,a0
10005e56:	8d65                	and	a0,a0,s1
10005e58:	00151493          	slli	s1,a0,0x1
10005e5c:	0804cc63          	bltz	s1,10005ef4 <alloc::fmt::format::format_inner+0xec>
10005e60:	cc99                	beqz	s1,10005e7e <alloc::fmt::format::format_inner+0x76>
10005e62:	1000c537          	lui	a0,0x1000c
10005e66:	ce954003          	lbu	zero,-791(a0) # 1000bce9 <__rust_no_alloc_shim_is_unstable>
10005e6a:	4585                	li	a1,1
10005e6c:	4a05                	li	s4,1
10005e6e:	8526                	mv	a0,s1
10005e70:	ffffa097          	auipc	ra,0xffffa
10005e74:	64e080e7          	jalr	1614(ra) # 100004be <__rust_alloc>
10005e78:	e501                	bnez	a0,10005e80 <alloc::fmt::format::format_inner+0x78>
10005e7a:	a8b5                	j	10005ef6 <alloc::fmt::format::format_inner+0xee>
10005e7c:	4481                	li	s1,0
10005e7e:	4505                	li	a0,1
10005e80:	fc942c23          	sw	s1,-40(s0)
10005e84:	fca42e23          	sw	a0,-36(s0)
10005e88:	fe042023          	sw	zero,-32(s0)
10005e8c:	1000a5b7          	lui	a1,0x1000a
10005e90:	08c58593          	addi	a1,a1,140 # 1000a08c <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10005e94:	fd840513          	addi	a0,s0,-40
10005e98:	864e                	mv	a2,s3
10005e9a:	00001097          	auipc	ra,0x1
10005e9e:	cfc080e7          	jalr	-772(ra) # 10006b96 <core::fmt::write>
10005ea2:	e50d                	bnez	a0,10005ecc <alloc::fmt::format::format_inner+0xc4>
10005ea4:	fd842503          	lw	a0,-40(s0)
10005ea8:	fdc42583          	lw	a1,-36(s0)
10005eac:	fe042603          	lw	a2,-32(s0)
10005eb0:	00a92023          	sw	a0,0(s2)
10005eb4:	00b92223          	sw	a1,4(s2)
10005eb8:	00c92423          	sw	a2,8(s2)
10005ebc:	50b2                	lw	ra,44(sp)
10005ebe:	5422                	lw	s0,40(sp)
10005ec0:	5492                	lw	s1,36(sp)
10005ec2:	5902                	lw	s2,32(sp)
10005ec4:	49f2                	lw	s3,28(sp)
10005ec6:	4a62                	lw	s4,24(sp)
10005ec8:	6145                	addi	sp,sp,48
10005eca:	8082                	ret
10005ecc:	1000a537          	lui	a0,0x1000a
10005ed0:	19450513          	addi	a0,a0,404 # 1000a194 <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10005ed4:	1000a6b7          	lui	a3,0x1000a
10005ed8:	18468693          	addi	a3,a3,388 # 1000a184 <.Lanon.b44582d197ea574d8712d3415ff70331.40>
10005edc:	1000a737          	lui	a4,0x1000a
10005ee0:	20470713          	addi	a4,a4,516 # 1000a204 <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10005ee4:	05600593          	li	a1,86
10005ee8:	fe740613          	addi	a2,s0,-25
10005eec:	00001097          	auipc	ra,0x1
10005ef0:	822080e7          	jalr	-2014(ra) # 1000670e <core::result::unwrap_failed>
10005ef4:	4a01                	li	s4,0
10005ef6:	1000a637          	lui	a2,0x1000a
10005efa:	17460613          	addi	a2,a2,372 # 1000a174 <.Lanon.b44582d197ea574d8712d3415ff70331.25>
10005efe:	8552                	mv	a0,s4
10005f00:	85a6                	mv	a1,s1
10005f02:	00000097          	auipc	ra,0x0
10005f06:	e28080e7          	jalr	-472(ra) # 10005d2a <alloc::raw_vec::handle_error>

10005f0a <<alloc::string::String as core::fmt::Write>::write_str>:
10005f0a:	1101                	addi	sp,sp,-32
10005f0c:	ce06                	sw	ra,28(sp)
10005f0e:	cc22                	sw	s0,24(sp)
10005f10:	ca26                	sw	s1,20(sp)
10005f12:	c84a                	sw	s2,16(sp)
10005f14:	c64e                	sw	s3,12(sp)
10005f16:	c452                	sw	s4,8(sp)
10005f18:	1000                	addi	s0,sp,32
10005f1a:	8932                	mv	s2,a2
10005f1c:	84aa                	mv	s1,a0
10005f1e:	4108                	lw	a0,0(a0)
10005f20:	0084a983          	lw	s3,8(s1)
10005f24:	41350533          	sub	a0,a0,s3
10005f28:	02c56563          	bltu	a0,a2,10005f52 <<alloc::string::String as core::fmt::Write>::write_str+0x48>
10005f2c:	40c8                	lw	a0,4(s1)
10005f2e:	954e                	add	a0,a0,s3
10005f30:	864a                	mv	a2,s2
10005f32:	00002097          	auipc	ra,0x2
10005f36:	724080e7          	jalr	1828(ra) # 10008656 <memcpy>
10005f3a:	994e                	add	s2,s2,s3
10005f3c:	0124a423          	sw	s2,8(s1)
10005f40:	4501                	li	a0,0
10005f42:	40f2                	lw	ra,28(sp)
10005f44:	4462                	lw	s0,24(sp)
10005f46:	44d2                	lw	s1,20(sp)
10005f48:	4942                	lw	s2,16(sp)
10005f4a:	49b2                	lw	s3,12(sp)
10005f4c:	4a22                	lw	s4,8(sp)
10005f4e:	6105                	addi	sp,sp,32
10005f50:	8082                	ret
10005f52:	8526                	mv	a0,s1
10005f54:	8a2e                	mv	s4,a1
10005f56:	85ce                	mv	a1,s3
10005f58:	864a                	mv	a2,s2
10005f5a:	00000097          	auipc	ra,0x0
10005f5e:	caa080e7          	jalr	-854(ra) # 10005c04 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10005f62:	85d2                	mv	a1,s4
10005f64:	0084a983          	lw	s3,8(s1)
10005f68:	b7d1                	j	10005f2c <<alloc::string::String as core::fmt::Write>::write_str+0x22>

10005f6a <<alloc::string::String as core::fmt::Write>::write_char>:
10005f6a:	1101                	addi	sp,sp,-32
10005f6c:	ce06                	sw	ra,28(sp)
10005f6e:	cc22                	sw	s0,24(sp)
10005f70:	ca26                	sw	s1,20(sp)
10005f72:	c84a                	sw	s2,16(sp)
10005f74:	c64e                	sw	s3,12(sp)
10005f76:	1000                	addi	s0,sp,32
10005f78:	08000613          	li	a2,128
10005f7c:	89aa                	mv	s3,a0
10005f7e:	02c5fb63          	bgeu	a1,a2,10005fb4 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
10005f82:	0009a503          	lw	a0,0(s3)
10005f86:	0089a483          	lw	s1,8(s3)
10005f8a:	00a49e63          	bne	s1,a0,10005fa6 <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
10005f8e:	1000a637          	lui	a2,0x1000a
10005f92:	21460613          	addi	a2,a2,532 # 1000a214 <.Lanon.b44582d197ea574d8712d3415ff70331.55>
10005f96:	854e                	mv	a0,s3
10005f98:	892e                	mv	s2,a1
10005f9a:	85b2                	mv	a1,a2
10005f9c:	00000097          	auipc	ra,0x0
10005fa0:	bde080e7          	jalr	-1058(ra) # 10005b7a <alloc::raw_vec::RawVec<T,A>::grow_one>
10005fa4:	85ca                	mv	a1,s2
10005fa6:	0049a503          	lw	a0,4(s3)
10005faa:	9526                	add	a0,a0,s1
10005fac:	0485                	addi	s1,s1,1
10005fae:	00b50023          	sb	a1,0(a0)
10005fb2:	a05d                	j	10006058 <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10005fb4:	00b5d513          	srli	a0,a1,0xb
10005fb8:	fe042423          	sw	zero,-24(s0)
10005fbc:	e919                	bnez	a0,10005fd2 <<alloc::string::String as core::fmt::Write>::write_char+0x68>
10005fbe:	fe940513          	addi	a0,s0,-23
10005fc2:	0065d613          	srli	a2,a1,0x6
10005fc6:	0c066613          	ori	a2,a2,192
10005fca:	fec40423          	sb	a2,-24(s0)
10005fce:	4909                	li	s2,2
10005fd0:	a8a1                	j	10006028 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10005fd2:	0105d513          	srli	a0,a1,0x10
10005fd6:	e115                	bnez	a0,10005ffa <<alloc::string::String as core::fmt::Write>::write_char+0x90>
10005fd8:	fea40513          	addi	a0,s0,-22
10005fdc:	00c5d613          	srli	a2,a1,0xc
10005fe0:	01459693          	slli	a3,a1,0x14
10005fe4:	0e066613          	ori	a2,a2,224
10005fe8:	82e9                	srli	a3,a3,0x1a
10005fea:	08068693          	addi	a3,a3,128
10005fee:	fec40423          	sb	a2,-24(s0)
10005ff2:	fed404a3          	sb	a3,-23(s0)
10005ff6:	490d                	li	s2,3
10005ff8:	a805                	j	10006028 <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10005ffa:	feb40513          	addi	a0,s0,-21
10005ffe:	0125d613          	srli	a2,a1,0x12
10006002:	00e59693          	slli	a3,a1,0xe
10006006:	01459713          	slli	a4,a1,0x14
1000600a:	0f066613          	ori	a2,a2,240
1000600e:	82e9                	srli	a3,a3,0x1a
10006010:	8369                	srli	a4,a4,0x1a
10006012:	08068693          	addi	a3,a3,128
10006016:	08070713          	addi	a4,a4,128
1000601a:	fec40423          	sb	a2,-24(s0)
1000601e:	fed404a3          	sb	a3,-23(s0)
10006022:	fee40523          	sb	a4,-22(s0)
10006026:	4911                	li	s2,4
10006028:	0009a603          	lw	a2,0(s3)
1000602c:	0089a483          	lw	s1,8(s3)
10006030:	03f5f593          	andi	a1,a1,63
10006034:	08058593          	addi	a1,a1,128
10006038:	8e05                	sub	a2,a2,s1
1000603a:	00b50023          	sb	a1,0(a0)
1000603e:	03266763          	bltu	a2,s2,1000606c <<alloc::string::String as core::fmt::Write>::write_char+0x102>
10006042:	0049a503          	lw	a0,4(s3)
10006046:	9526                	add	a0,a0,s1
10006048:	fe840593          	addi	a1,s0,-24
1000604c:	864a                	mv	a2,s2
1000604e:	00002097          	auipc	ra,0x2
10006052:	608080e7          	jalr	1544(ra) # 10008656 <memcpy>
10006056:	94ca                	add	s1,s1,s2
10006058:	0099a423          	sw	s1,8(s3)
1000605c:	4501                	li	a0,0
1000605e:	40f2                	lw	ra,28(sp)
10006060:	4462                	lw	s0,24(sp)
10006062:	44d2                	lw	s1,20(sp)
10006064:	4942                	lw	s2,16(sp)
10006066:	49b2                	lw	s3,12(sp)
10006068:	6105                	addi	sp,sp,32
1000606a:	8082                	ret
1000606c:	854e                	mv	a0,s3
1000606e:	85a6                	mv	a1,s1
10006070:	864a                	mv	a2,s2
10006072:	00000097          	auipc	ra,0x0
10006076:	b92080e7          	jalr	-1134(ra) # 10005c04 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
1000607a:	0089a483          	lw	s1,8(s3)
1000607e:	b7d1                	j	10006042 <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

10006080 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
10006080:	7135                	addi	sp,sp,-160
10006082:	cf06                	sw	ra,156(sp)
10006084:	cd22                	sw	s0,152(sp)
10006086:	cb26                	sw	s1,148(sp)
10006088:	c94a                	sw	s2,144(sp)
1000608a:	c74e                	sw	s3,140(sp)
1000608c:	1100                	addi	s0,sp,160
1000608e:	89ae                	mv	s3,a1
10006090:	49cc                	lw	a1,20(a1)
10006092:	0105f613          	andi	a2,a1,16
10006096:	892a                	mv	s2,a0
10006098:	ee19                	bnez	a2,100060b6 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
1000609a:	0205f513          	andi	a0,a1,32
1000609e:	e921                	bnez	a0,100060ee <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
100060a0:	00092503          	lw	a0,0(s2)
100060a4:	4585                	li	a1,1
100060a6:	4485                	li	s1,1
100060a8:	864e                	mv	a2,s3
100060aa:	00002097          	auipc	ra,0x2
100060ae:	fc0080e7          	jalr	-64(ra) # 1000806a <core::fmt::num::imp::<impl u32>::_fmt>
100060b2:	c959                	beqz	a0,10006148 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
100060b4:	a28d                	j	10006216 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100060b6:	4781                	li	a5,0
100060b8:	00092503          	lw	a0,0(s2)
100060bc:	feb40593          	addi	a1,s0,-21
100060c0:	4629                	li	a2,10
100060c2:	a809                	j	100060d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
100060c4:	05768693          	addi	a3,a3,87
100060c8:	8111                	srli	a0,a0,0x4
100060ca:	00d58023          	sb	a3,0(a1)
100060ce:	0785                	addi	a5,a5,1
100060d0:	15fd                	addi	a1,a1,-1
100060d2:	c929                	beqz	a0,10006124 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
100060d4:	00f57693          	andi	a3,a0,15
100060d8:	fec6f6e3          	bgeu	a3,a2,100060c4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
100060dc:	03068693          	addi	a3,a3,48
100060e0:	8111                	srli	a0,a0,0x4
100060e2:	00d58023          	sb	a3,0(a1)
100060e6:	0785                	addi	a5,a5,1
100060e8:	15fd                	addi	a1,a1,-1
100060ea:	f56d                	bnez	a0,100060d4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
100060ec:	a825                	j	10006124 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
100060ee:	4781                	li	a5,0
100060f0:	00092503          	lw	a0,0(s2)
100060f4:	feb40593          	addi	a1,s0,-21
100060f8:	4629                	li	a2,10
100060fa:	a809                	j	1000610c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100060fc:	03768693          	addi	a3,a3,55
10006100:	8111                	srli	a0,a0,0x4
10006102:	00d58023          	sb	a3,0(a1)
10006106:	0785                	addi	a5,a5,1
10006108:	15fd                	addi	a1,a1,-1
1000610a:	cd09                	beqz	a0,10006124 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
1000610c:	00f57693          	andi	a3,a0,15
10006110:	fec6f6e3          	bgeu	a3,a2,100060fc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
10006114:	03068693          	addi	a3,a3,48
10006118:	8111                	srli	a0,a0,0x4
1000611a:	00d58023          	sb	a3,0(a1)
1000611e:	0785                	addi	a5,a5,1
10006120:	15fd                	addi	a1,a1,-1
10006122:	f56d                	bnez	a0,1000610c <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
10006124:	f6c40513          	addi	a0,s0,-148
10006128:	8d1d                	sub	a0,a0,a5
1000612a:	08050713          	addi	a4,a0,128
1000612e:	1000a637          	lui	a2,0x1000a
10006132:	3d560613          	addi	a2,a2,981 # 1000a3d5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10006136:	4585                	li	a1,1
10006138:	4689                	li	a3,2
1000613a:	4485                	li	s1,1
1000613c:	854e                	mv	a0,s3
1000613e:	00001097          	auipc	ra,0x1
10006142:	c0a080e7          	jalr	-1014(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
10006146:	e961                	bnez	a0,10006216 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006148:	0209a583          	lw	a1,32(s3)
1000614c:	01c9a503          	lw	a0,28(s3)
10006150:	45d4                	lw	a3,12(a1)
10006152:	1000a5b7          	lui	a1,0x1000a
10006156:	2e558593          	addi	a1,a1,741 # 1000a2e5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
1000615a:	4609                	li	a2,2
1000615c:	9682                	jalr	a3
1000615e:	c119                	beqz	a0,10006164 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
10006160:	4485                	li	s1,1
10006162:	a855                	j	10006216 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
10006164:	0149a503          	lw	a0,20(s3)
10006168:	01057593          	andi	a1,a0,16
1000616c:	ed89                	bnez	a1,10006186 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
1000616e:	02057513          	andi	a0,a0,32
10006172:	e531                	bnez	a0,100061be <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
10006174:	00492503          	lw	a0,4(s2)
10006178:	4585                	li	a1,1
1000617a:	864e                	mv	a2,s3
1000617c:	00002097          	auipc	ra,0x2
10006180:	eee080e7          	jalr	-274(ra) # 1000806a <core::fmt::num::imp::<impl u32>::_fmt>
10006184:	a841                	j	10006214 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
10006186:	4781                	li	a5,0
10006188:	00492503          	lw	a0,4(s2)
1000618c:	feb40593          	addi	a1,s0,-21
10006190:	4629                	li	a2,10
10006192:	a809                	j	100061a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10006194:	05768693          	addi	a3,a3,87
10006198:	8111                	srli	a0,a0,0x4
1000619a:	00d58023          	sb	a3,0(a1)
1000619e:	0785                	addi	a5,a5,1
100061a0:	15fd                	addi	a1,a1,-1
100061a2:	c929                	beqz	a0,100061f4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
100061a4:	00f57693          	andi	a3,a0,15
100061a8:	fec6f6e3          	bgeu	a3,a2,10006194 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
100061ac:	03068693          	addi	a3,a3,48
100061b0:	8111                	srli	a0,a0,0x4
100061b2:	00d58023          	sb	a3,0(a1)
100061b6:	0785                	addi	a5,a5,1
100061b8:	15fd                	addi	a1,a1,-1
100061ba:	f56d                	bnez	a0,100061a4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
100061bc:	a825                	j	100061f4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
100061be:	4781                	li	a5,0
100061c0:	00492503          	lw	a0,4(s2)
100061c4:	feb40593          	addi	a1,s0,-21
100061c8:	4629                	li	a2,10
100061ca:	a809                	j	100061dc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
100061cc:	03768693          	addi	a3,a3,55
100061d0:	8111                	srli	a0,a0,0x4
100061d2:	00d58023          	sb	a3,0(a1)
100061d6:	0785                	addi	a5,a5,1
100061d8:	15fd                	addi	a1,a1,-1
100061da:	cd09                	beqz	a0,100061f4 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
100061dc:	00f57693          	andi	a3,a0,15
100061e0:	fec6f6e3          	bgeu	a3,a2,100061cc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
100061e4:	03068693          	addi	a3,a3,48
100061e8:	8111                	srli	a0,a0,0x4
100061ea:	00d58023          	sb	a3,0(a1)
100061ee:	0785                	addi	a5,a5,1
100061f0:	15fd                	addi	a1,a1,-1
100061f2:	f56d                	bnez	a0,100061dc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
100061f4:	f6c40513          	addi	a0,s0,-148
100061f8:	8d1d                	sub	a0,a0,a5
100061fa:	08050713          	addi	a4,a0,128
100061fe:	1000a637          	lui	a2,0x1000a
10006202:	3d560613          	addi	a2,a2,981 # 1000a3d5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10006206:	4585                	li	a1,1
10006208:	4689                	li	a3,2
1000620a:	854e                	mv	a0,s3
1000620c:	00001097          	auipc	ra,0x1
10006210:	b3c080e7          	jalr	-1220(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
10006214:	84aa                	mv	s1,a0
10006216:	8526                	mv	a0,s1
10006218:	40fa                	lw	ra,156(sp)
1000621a:	446a                	lw	s0,152(sp)
1000621c:	44da                	lw	s1,148(sp)
1000621e:	494a                	lw	s2,144(sp)
10006220:	49ba                	lw	s3,140(sp)
10006222:	610d                	addi	sp,sp,160
10006224:	8082                	ret

10006226 <core::char::methods::<impl char>::escape_debug_ext>:
10006226:	7179                	addi	sp,sp,-48
10006228:	d606                	sw	ra,44(sp)
1000622a:	d422                	sw	s0,40(sp)
1000622c:	d226                	sw	s1,36(sp)
1000622e:	d04a                	sw	s2,32(sp)
10006230:	1800                	addi	s0,sp,48
10006232:	02700693          	li	a3,39
10006236:	02b6e163          	bltu	a3,a1,10006258 <core::char::methods::<impl char>::escape_debug_ext+0x32>
1000623a:	00259693          	slli	a3,a1,0x2
1000623e:	1000a737          	lui	a4,0x1000a
10006242:	24470713          	addi	a4,a4,580 # 1000a244 <.LJTI68_0>
10006246:	96ba                	add	a3,a3,a4
10006248:	4294                	lw	a3,0(a3)
1000624a:	8682                	jr	a3
1000624c:	658d                	lui	a1,0x3
1000624e:	20000613          	li	a2,512
10006252:	05c58593          	addi	a1,a1,92 # 305c <.Lline_table_start0+0x23d>
10006256:	acfd                	j	10006554 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10006258:	05c00693          	li	a3,92
1000625c:	00d59863          	bne	a1,a3,1000626c <core::char::methods::<impl char>::escape_debug_ext+0x46>
10006260:	6599                	lui	a1,0x6
10006262:	20000613          	li	a2,512
10006266:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0x1855>
1000626a:	a4ed                	j	10006554 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
1000626c:	8a05                	andi	a2,a2,1
1000626e:	18060463          	beqz	a2,100063f6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006272:	2ff00613          	li	a2,767
10006276:	18b67063          	bgeu	a2,a1,100063f6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
1000627a:	892a                	mv	s2,a0
1000627c:	852e                	mv	a0,a1
1000627e:	84ae                	mv	s1,a1
10006280:	00002097          	auipc	ra,0x2
10006284:	20a080e7          	jalr	522(ra) # 1000848a <core::unicode::unicode_data::grapheme_extend::lookup_slow>
10006288:	85a6                	mv	a1,s1
1000628a:	862a                	mv	a2,a0
1000628c:	854a                	mv	a0,s2
1000628e:	16060463          	beqz	a2,100063f6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10006292:	0015d313          	srli	t1,a1,0x1
10006296:	555552b7          	lui	t0,0x55555
1000629a:	333338b7          	lui	a7,0x33333
1000629e:	0f0f1837          	lui	a6,0xf0f1
100062a2:	0145d393          	srli	t2,a1,0x14
100062a6:	10009937          	lui	s2,0x10009
100062aa:	79490913          	addi	s2,s2,1940 # 10009794 <.LJTI0_0+0x48>
100062ae:	00c59e13          	slli	t3,a1,0xc
100062b2:	01059e93          	slli	t4,a1,0x10
100062b6:	01459f13          	slli	t5,a1,0x14
100062ba:	01859f93          	slli	t6,a1,0x18
100062be:	0065e633          	or	a2,a1,t1
100062c2:	89bd                	andi	a1,a1,15
100062c4:	93ca                	add	t2,t2,s2
100062c6:	01ce5713          	srli	a4,t3,0x1c
100062ca:	01ced793          	srli	a5,t4,0x1c
100062ce:	01cf5493          	srli	s1,t5,0x1c
100062d2:	01cfd693          	srli	a3,t6,0x1c
100062d6:	95ca                	add	a1,a1,s2
100062d8:	974a                	add	a4,a4,s2
100062da:	97ca                	add	a5,a5,s2
100062dc:	94ca                	add	s1,s1,s2
100062de:	9936                	add	s2,s2,a3
100062e0:	00265693          	srli	a3,a2,0x2
100062e4:	8e55                	or	a2,a2,a3
100062e6:	00465693          	srli	a3,a2,0x4
100062ea:	8e55                	or	a2,a2,a3
100062ec:	00865693          	srli	a3,a2,0x8
100062f0:	8e55                	or	a2,a2,a3
100062f2:	01010337          	lui	t1,0x1010
100062f6:	0003c683          	lbu	a3,0(t2)
100062fa:	00074703          	lbu	a4,0(a4)
100062fe:	0007c783          	lbu	a5,0(a5)
10006302:	0004c483          	lbu	s1,0(s1)
10006306:	fc041c23          	sh	zero,-40(s0)
1000630a:	fc040d23          	sb	zero,-38(s0)
1000630e:	fcd40da3          	sb	a3,-37(s0)
10006312:	fce40e23          	sb	a4,-36(s0)
10006316:	07d00393          	li	t2,125
1000631a:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45455555>
1000631e:	00094683          	lbu	a3,0(s2)
10006322:	0005c583          	lbu	a1,0(a1)
10006326:	fcf40ea3          	sb	a5,-35(s0)
1000632a:	fc940f23          	sb	s1,-34(s0)
1000632e:	fcd40fa3          	sb	a3,-33(s0)
10006332:	fe7400a3          	sb	t2,-31(s0)
10006336:	01065693          	srli	a3,a2,0x10
1000633a:	8e55                	or	a2,a2,a3
1000633c:	fff64613          	not	a2,a2
10006340:	00165693          	srli	a3,a2,0x1
10006344:	8ef9                	and	a3,a3,a4
10006346:	fd840713          	addi	a4,s0,-40
1000634a:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x23233333>
1000634e:	9a79                	andi	a2,a2,-2
10006350:	8e15                	sub	a2,a2,a3
10006352:	00f676b3          	and	a3,a2,a5
10006356:	8209                	srli	a2,a2,0x2
10006358:	8e7d                	and	a2,a2,a5
1000635a:	05c00893          	li	a7,92
1000635e:	9636                	add	a2,a2,a3
10006360:	00465693          	srli	a3,a2,0x4
10006364:	9636                	add	a2,a2,a3
10006366:	07500693          	li	a3,117
1000636a:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
1000636e:	8e65                	and	a2,a2,s1
10006370:	07b00493          	li	s1,123
10006374:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10006378:	02f60633          	mul	a2,a2,a5
1000637c:	8269                	srli	a2,a2,0x1a
1000637e:	ffe60793          	addi	a5,a2,-2
10006382:	963a                	add	a2,a2,a4
10006384:	973e                	add	a4,a4,a5
10006386:	01170023          	sb	a7,0(a4)
1000638a:	fed60fa3          	sb	a3,-1(a2)
1000638e:	00960023          	sb	s1,0(a2)
10006392:	feb40023          	sb	a1,-32(s0)
10006396:	fd842583          	lw	a1,-40(s0)
1000639a:	fdc42603          	lw	a2,-36(s0)
1000639e:	fe041683          	lh	a3,-32(s0)
100063a2:	4729                	li	a4,10
100063a4:	c10c                	sw	a1,0(a0)
100063a6:	c150                	sw	a2,4(a0)
100063a8:	00d51423          	sh	a3,8(a0)
100063ac:	00f50523          	sb	a5,10(a0)
100063b0:	00e505a3          	sb	a4,11(a0)
100063b4:	50b2                	lw	ra,44(sp)
100063b6:	5422                	lw	s0,40(sp)
100063b8:	5492                	lw	s1,36(sp)
100063ba:	5902                	lw	s2,32(sp)
100063bc:	6145                	addi	sp,sp,48
100063be:	8082                	ret
100063c0:	659d                	lui	a1,0x7
100063c2:	20000613          	li	a2,512
100063c6:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x2a55>
100063ca:	a269                	j	10006554 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100063cc:	10067613          	andi	a2,a2,256
100063d0:	c21d                	beqz	a2,100063f6 <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100063d2:	6589                	lui	a1,0x2
100063d4:	20000613          	li	a2,512
100063d8:	75c58593          	addi	a1,a1,1884 # 275c <.Ldebug_abbrev0+0xe0>
100063dc:	aaa5                	j	10006554 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100063de:	659d                	lui	a1,0x7
100063e0:	a2b5                	j	1000654c <core::char::methods::<impl char>::escape_debug_ext+0x326>
100063e2:	659d                	lui	a1,0x7
100063e4:	20000613          	li	a2,512
100063e8:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x136>
100063ec:	a2a5                	j	10006554 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100063ee:	0622                	slli	a2,a2,0x8
100063f0:	8261                	srli	a2,a2,0x18
100063f2:	14061c63          	bnez	a2,1000654a <core::char::methods::<impl char>::escape_debug_ext+0x324>
100063f6:	892a                	mv	s2,a0
100063f8:	84ae                	mv	s1,a1
100063fa:	852e                	mv	a0,a1
100063fc:	00002097          	auipc	ra,0x2
10006400:	9d8080e7          	jalr	-1576(ra) # 10007dd4 <core::unicode::printable::is_printable>
10006404:	cd09                	beqz	a0,1000641e <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
10006406:	08000513          	li	a0,128
1000640a:	00a90023          	sb	a0,0(s2)
1000640e:	00992223          	sw	s1,4(s2)
10006412:	50b2                	lw	ra,44(sp)
10006414:	5422                	lw	s0,40(sp)
10006416:	5492                	lw	s1,36(sp)
10006418:	5902                	lw	s2,32(sp)
1000641a:	6145                	addi	sp,sp,48
1000641c:	8082                	ret
1000641e:	86a6                	mv	a3,s1
10006420:	0014d313          	srli	t1,s1,0x1
10006424:	555552b7          	lui	t0,0x55555
10006428:	333338b7          	lui	a7,0x33333
1000642c:	0f0f1837          	lui	a6,0xf0f1
10006430:	0144d393          	srli	t2,s1,0x14
10006434:	100097b7          	lui	a5,0x10009
10006438:	79478793          	addi	a5,a5,1940 # 10009794 <.LJTI0_0+0x48>
1000643c:	00c49513          	slli	a0,s1,0xc
10006440:	01049593          	slli	a1,s1,0x10
10006444:	01449613          	slli	a2,s1,0x14
10006448:	01849713          	slli	a4,s1,0x18
1000644c:	0064e4b3          	or	s1,s1,t1
10006450:	8abd                	andi	a3,a3,15
10006452:	93be                	add	t2,t2,a5
10006454:	8171                	srli	a0,a0,0x1c
10006456:	81f1                	srli	a1,a1,0x1c
10006458:	8271                	srli	a2,a2,0x1c
1000645a:	8371                	srli	a4,a4,0x1c
1000645c:	96be                	add	a3,a3,a5
1000645e:	953e                	add	a0,a0,a5
10006460:	95be                	add	a1,a1,a5
10006462:	963e                	add	a2,a2,a5
10006464:	973e                	add	a4,a4,a5
10006466:	0024d793          	srli	a5,s1,0x2
1000646a:	8cdd                	or	s1,s1,a5
1000646c:	0044d793          	srli	a5,s1,0x4
10006470:	8cdd                	or	s1,s1,a5
10006472:	0084d793          	srli	a5,s1,0x8
10006476:	8fc5                	or	a5,a5,s1
10006478:	01010337          	lui	t1,0x1010
1000647c:	0003c483          	lbu	s1,0(t2)
10006480:	00054503          	lbu	a0,0(a0)
10006484:	0005c583          	lbu	a1,0(a1)
10006488:	00064603          	lbu	a2,0(a2)
1000648c:	fe041223          	sh	zero,-28(s0)
10006490:	fe040323          	sb	zero,-26(s0)
10006494:	fe9403a3          	sb	s1,-25(s0)
10006498:	fea40423          	sb	a0,-24(s0)
1000649c:	07d00513          	li	a0,125
100064a0:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45455555>
100064a4:	00074703          	lbu	a4,0(a4)
100064a8:	0006c683          	lbu	a3,0(a3)
100064ac:	feb404a3          	sb	a1,-23(s0)
100064b0:	fec40523          	sb	a2,-22(s0)
100064b4:	fee405a3          	sb	a4,-21(s0)
100064b8:	fea406a3          	sb	a0,-19(s0)
100064bc:	0107d513          	srli	a0,a5,0x10
100064c0:	8d5d                	or	a0,a0,a5
100064c2:	fff54513          	not	a0,a0
100064c6:	00155593          	srli	a1,a0,0x1
100064ca:	8de5                	and	a1,a1,s1
100064cc:	fe440613          	addi	a2,s0,-28
100064d0:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x23233333>
100064d4:	9979                	andi	a0,a0,-2
100064d6:	8d0d                	sub	a0,a0,a1
100064d8:	00e575b3          	and	a1,a0,a4
100064dc:	8109                	srli	a0,a0,0x2
100064de:	8d79                	and	a0,a0,a4
100064e0:	05c00713          	li	a4,92
100064e4:	952e                	add	a0,a0,a1
100064e6:	00455593          	srli	a1,a0,0x4
100064ea:	952e                	add	a0,a0,a1
100064ec:	07500593          	li	a1,117
100064f0:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0aa839>
100064f4:	8d7d                	and	a0,a0,a5
100064f6:	07b00793          	li	a5,123
100064fa:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
100064fe:	02950533          	mul	a0,a0,s1
10006502:	8169                	srli	a0,a0,0x1a
10006504:	ffe50493          	addi	s1,a0,-2
10006508:	9532                	add	a0,a0,a2
1000650a:	9626                	add	a2,a2,s1
1000650c:	00e60023          	sb	a4,0(a2)
10006510:	feb50fa3          	sb	a1,-1(a0)
10006514:	00f50023          	sb	a5,0(a0)
10006518:	fed40623          	sb	a3,-20(s0)
1000651c:	fe442503          	lw	a0,-28(s0)
10006520:	fe842583          	lw	a1,-24(s0)
10006524:	fec41603          	lh	a2,-20(s0)
10006528:	46a9                	li	a3,10
1000652a:	00a92023          	sw	a0,0(s2)
1000652e:	00b92223          	sw	a1,4(s2)
10006532:	00c91423          	sh	a2,8(s2)
10006536:	00990523          	sb	s1,10(s2)
1000653a:	00d905a3          	sb	a3,11(s2)
1000653e:	50b2                	lw	ra,44(sp)
10006540:	5422                	lw	s0,40(sp)
10006542:	5492                	lw	s1,36(sp)
10006544:	5902                	lw	s2,32(sp)
10006546:	6145                	addi	sp,sp,48
10006548:	8082                	ret
1000654a:	6589                	lui	a1,0x2
1000654c:	20000613          	li	a2,512
10006550:	25c58593          	addi	a1,a1,604 # 225c <.Ldebug_abbrev0+0x7>
10006554:	c10c                	sw	a1,0(a0)
10006556:	00051223          	sh	zero,4(a0)
1000655a:	00051323          	sh	zero,6(a0)
1000655e:	00051423          	sh	zero,8(a0)
10006562:	00c51523          	sh	a2,10(a0)
10006566:	50b2                	lw	ra,44(sp)
10006568:	5422                	lw	s0,40(sp)
1000656a:	5492                	lw	s1,36(sp)
1000656c:	5902                	lw	s2,32(sp)
1000656e:	6145                	addi	sp,sp,48
10006570:	8082                	ret

10006572 <core::option::unwrap_failed>:
10006572:	1141                	addi	sp,sp,-16
10006574:	c606                	sw	ra,12(sp)
10006576:	c422                	sw	s0,8(sp)
10006578:	0800                	addi	s0,sp,16
1000657a:	862a                	mv	a2,a0
1000657c:	1000a537          	lui	a0,0x1000a
10006580:	2ef50513          	addi	a0,a0,751 # 1000a2ef <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
10006584:	02b00593          	li	a1,43
10006588:	00000097          	auipc	ra,0x0
1000658c:	07a080e7          	jalr	122(ra) # 10006602 <core::panicking::panic>

10006590 <core::panicking::panic_fmt>:
10006590:	1101                	addi	sp,sp,-32
10006592:	ce06                	sw	ra,28(sp)
10006594:	cc22                	sw	s0,24(sp)
10006596:	1000                	addi	s0,sp,32
10006598:	4605                	li	a2,1
1000659a:	fea42623          	sw	a0,-20(s0)
1000659e:	feb42823          	sw	a1,-16(s0)
100065a2:	fec41a23          	sh	a2,-12(s0)
100065a6:	fec40513          	addi	a0,s0,-20
100065aa:	ffffa097          	auipc	ra,0xffffa
100065ae:	efe080e7          	jalr	-258(ra) # 100004a8 <rust_begin_unwind>

100065b2 <core::panicking::panic_nounwind_fmt>:
100065b2:	7179                	addi	sp,sp,-48
100065b4:	d606                	sw	ra,44(sp)
100065b6:	d422                	sw	s0,40(sp)
100065b8:	1800                	addi	s0,sp,48
100065ba:	01052803          	lw	a6,16(a0)
100065be:	01452883          	lw	a7,20(a0)
100065c2:	411c                	lw	a5,0(a0)
100065c4:	4154                	lw	a3,4(a0)
100065c6:	4518                	lw	a4,8(a0)
100065c8:	4548                	lw	a0,12(a0)
100065ca:	ff042223          	sw	a6,-28(s0)
100065ce:	ff142423          	sw	a7,-24(s0)
100065d2:	fd440813          	addi	a6,s0,-44
100065d6:	fcf42a23          	sw	a5,-44(s0)
100065da:	fcd42c23          	sw	a3,-40(s0)
100065de:	fce42e23          	sw	a4,-36(s0)
100065e2:	fea42023          	sw	a0,-32(s0)
100065e6:	ff042623          	sw	a6,-20(s0)
100065ea:	fec42823          	sw	a2,-16(s0)
100065ee:	fe040a23          	sb	zero,-12(s0)
100065f2:	feb40aa3          	sb	a1,-11(s0)
100065f6:	fec40513          	addi	a0,s0,-20
100065fa:	ffffa097          	auipc	ra,0xffffa
100065fe:	eae080e7          	jalr	-338(ra) # 100004a8 <rust_begin_unwind>

10006602 <core::panicking::panic>:
10006602:	7179                	addi	sp,sp,-48
10006604:	d606                	sw	ra,44(sp)
10006606:	d422                	sw	s0,40(sp)
10006608:	1800                	addi	s0,sp,48
1000660a:	fea42823          	sw	a0,-16(s0)
1000660e:	feb42a23          	sw	a1,-12(s0)
10006612:	ff040513          	addi	a0,s0,-16
10006616:	4585                	li	a1,1
10006618:	fe042423          	sw	zero,-24(s0)
1000661c:	4691                	li	a3,4
1000661e:	fca42c23          	sw	a0,-40(s0)
10006622:	fcb42e23          	sw	a1,-36(s0)
10006626:	fed42023          	sw	a3,-32(s0)
1000662a:	fe042223          	sw	zero,-28(s0)
1000662e:	fd840513          	addi	a0,s0,-40
10006632:	85b2                	mv	a1,a2
10006634:	00000097          	auipc	ra,0x0
10006638:	f5c080e7          	jalr	-164(ra) # 10006590 <core::panicking::panic_fmt>

1000663c <core::panicking::panic_nounwind>:
1000663c:	7179                	addi	sp,sp,-48
1000663e:	d606                	sw	ra,44(sp)
10006640:	d422                	sw	s0,40(sp)
10006642:	1800                	addi	s0,sp,48
10006644:	fea42823          	sw	a0,-16(s0)
10006648:	feb42a23          	sw	a1,-12(s0)
1000664c:	ff040513          	addi	a0,s0,-16
10006650:	4585                	li	a1,1
10006652:	fe042423          	sw	zero,-24(s0)
10006656:	4611                	li	a2,4
10006658:	fca42c23          	sw	a0,-40(s0)
1000665c:	fcb42e23          	sw	a1,-36(s0)
10006660:	fec42023          	sw	a2,-32(s0)
10006664:	fe042223          	sw	zero,-28(s0)
10006668:	1000a637          	lui	a2,0x1000a
1000666c:	33860613          	addi	a2,a2,824 # 1000a338 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
10006670:	fd840513          	addi	a0,s0,-40
10006674:	4581                	li	a1,0
10006676:	00000097          	auipc	ra,0x0
1000667a:	f3c080e7          	jalr	-196(ra) # 100065b2 <core::panicking::panic_nounwind_fmt>

1000667e <core::panicking::panic_bounds_check>:
1000667e:	7139                	addi	sp,sp,-64
10006680:	de06                	sw	ra,60(sp)
10006682:	dc22                	sw	s0,56(sp)
10006684:	0080                	addi	s0,sp,64
10006686:	fca42423          	sw	a0,-56(s0)
1000668a:	fcb42623          	sw	a1,-52(s0)
1000668e:	fcc40513          	addi	a0,s0,-52
10006692:	100085b7          	lui	a1,0x10008
10006696:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000669a:	fc840693          	addi	a3,s0,-56
1000669e:	1000a737          	lui	a4,0x1000a
100066a2:	35c70713          	addi	a4,a4,860 # 1000a35c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
100066a6:	4789                	li	a5,2
100066a8:	fe042023          	sw	zero,-32(s0)
100066ac:	fea42423          	sw	a0,-24(s0)
100066b0:	feb42623          	sw	a1,-20(s0)
100066b4:	fed42823          	sw	a3,-16(s0)
100066b8:	f8040693          	addi	a3,s0,-128
100066bc:	daec                	sw	a1,116(a3)
100066be:	fe840513          	addi	a0,s0,-24
100066c2:	cab8                	sw	a4,80(a3)
100066c4:	cafc                	sw	a5,84(a3)
100066c6:	cea8                	sw	a0,88(a3)
100066c8:	cefc                	sw	a5,92(a3)
100066ca:	fd040513          	addi	a0,s0,-48
100066ce:	85b2                	mv	a1,a2
100066d0:	00000097          	auipc	ra,0x0
100066d4:	ec0080e7          	jalr	-320(ra) # 10006590 <core::panicking::panic_fmt>

100066d8 <core::panicking::panic_null_pointer_dereference>:
100066d8:	1101                	addi	sp,sp,-32
100066da:	ce06                	sw	ra,28(sp)
100066dc:	cc22                	sw	s0,24(sp)
100066de:	1000                	addi	s0,sp,32
100066e0:	862a                	mv	a2,a0
100066e2:	1000a537          	lui	a0,0x1000a
100066e6:	39050513          	addi	a0,a0,912 # 1000a390 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.238>
100066ea:	4585                	li	a1,1
100066ec:	fe042823          	sw	zero,-16(s0)
100066f0:	4691                	li	a3,4
100066f2:	f8040713          	addi	a4,s0,-128
100066f6:	d328                	sw	a0,96(a4)
100066f8:	d36c                	sw	a1,100(a4)
100066fa:	d734                	sw	a3,104(a4)
100066fc:	fe042623          	sw	zero,-20(s0)
10006700:	fe040513          	addi	a0,s0,-32
10006704:	4581                	li	a1,0
10006706:	00000097          	auipc	ra,0x0
1000670a:	eac080e7          	jalr	-340(ra) # 100065b2 <core::panicking::panic_nounwind_fmt>

1000670e <core::result::unwrap_failed>:
1000670e:	7139                	addi	sp,sp,-64
10006710:	de06                	sw	ra,60(sp)
10006712:	dc22                	sw	s0,56(sp)
10006714:	0080                	addi	s0,sp,64
10006716:	fca42023          	sw	a0,-64(s0)
1000671a:	fcb42223          	sw	a1,-60(s0)
1000671e:	fcc42423          	sw	a2,-56(s0)
10006722:	fcd42623          	sw	a3,-52(s0)
10006726:	fc040813          	addi	a6,s0,-64
1000672a:	100088b7          	lui	a7,0x10008
1000672e:	3ac88893          	addi	a7,a7,940 # 100083ac <<&T as core::fmt::Display>::fmt>
10006732:	fc840613          	addi	a2,s0,-56
10006736:	100086b7          	lui	a3,0x10008
1000673a:	39668693          	addi	a3,a3,918 # 10008396 <<&T as core::fmt::Debug>::fmt>
1000673e:	1000a7b7          	lui	a5,0x1000a
10006742:	39c78793          	addi	a5,a5,924 # 1000a39c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
10006746:	4509                	li	a0,2
10006748:	fe042023          	sw	zero,-32(s0)
1000674c:	fe840593          	addi	a1,s0,-24
10006750:	ff042423          	sw	a6,-24(s0)
10006754:	ff142623          	sw	a7,-20(s0)
10006758:	fec42823          	sw	a2,-16(s0)
1000675c:	fed42a23          	sw	a3,-12(s0)
10006760:	fcf42823          	sw	a5,-48(s0)
10006764:	fca42a23          	sw	a0,-44(s0)
10006768:	fcb42c23          	sw	a1,-40(s0)
1000676c:	fca42e23          	sw	a0,-36(s0)
10006770:	fd040513          	addi	a0,s0,-48
10006774:	85ba                	mv	a1,a4
10006776:	00000097          	auipc	ra,0x0
1000677a:	e1a080e7          	jalr	-486(ra) # 10006590 <core::panicking::panic_fmt>

1000677e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
1000677e:	715d                	addi	sp,sp,-80
10006780:	c686                	sw	ra,76(sp)
10006782:	c4a2                	sw	s0,72(sp)
10006784:	c2a6                	sw	s1,68(sp)
10006786:	c0ca                	sw	s2,64(sp)
10006788:	de4e                	sw	s3,60(sp)
1000678a:	dc52                	sw	s4,56(sp)
1000678c:	da56                	sw	s5,52(sp)
1000678e:	d85a                	sw	s6,48(sp)
10006790:	d65e                	sw	s7,44(sp)
10006792:	d462                	sw	s8,40(sp)
10006794:	d266                	sw	s9,36(sp)
10006796:	d06a                	sw	s10,32(sp)
10006798:	ce6e                	sw	s11,28(sp)
1000679a:	0880                	addi	s0,sp,80
1000679c:	8c32                	mv	s8,a2
1000679e:	892e                	mv	s2,a1
100067a0:	4981                	li	s3,0
100067a2:	4b01                	li	s6,0
100067a4:	4b81                	li	s7,0
100067a6:	0a0a15b7          	lui	a1,0xa0a1
100067aa:	01010637          	lui	a2,0x1010
100067ae:	4114                	lw	a3,0(a0)
100067b0:	fcd42223          	sw	a3,-60(s0)
100067b4:	4154                	lw	a3,4(a0)
100067b6:	fcd42023          	sw	a3,-64(s0)
100067ba:	4508                	lw	a0,8(a0)
100067bc:	fca42423          	sw	a0,-56(s0)
100067c0:	fff90513          	addi	a0,s2,-1
100067c4:	faa42c23          	sw	a0,-72(s0)
100067c8:	41800533          	neg	a0,s8
100067cc:	faa42e23          	sw	a0,-68(s0)
100067d0:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa05a334>
100067d4:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc9a2a>
100067d8:	4d29                	li	s10,10
100067da:	80808537          	lui	a0,0x80808
100067de:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x70708080>
100067e2:	a815                	j	10006816 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
100067e4:	fb842503          	lw	a0,-72(s0)
100067e8:	9556                	add	a0,a0,s5
100067ea:	00054503          	lbu	a0,0(a0)
100067ee:	1559                	addi	a0,a0,-10
100067f0:	00153513          	seqz	a0,a0
100067f4:	fc842583          	lw	a1,-56(s0)
100067f8:	00a58023          	sb	a0,0(a1)
100067fc:	fc042503          	lw	a0,-64(s0)
10006800:	4554                	lw	a3,12(a0)
10006802:	413a8633          	sub	a2,s5,s3
10006806:	013905b3          	add	a1,s2,s3
1000680a:	fc442503          	lw	a0,-60(s0)
1000680e:	9682                	jalr	a3
10006810:	89a6                	mv	s3,s1
10006812:	12051863          	bnez	a0,10006942 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10006816:	001bf513          	andi	a0,s7,1
1000681a:	12051263          	bnez	a0,1000693e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
1000681e:	016c7763          	bgeu	s8,s6,1000682c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
10006822:	0f3c1663          	bne	s8,s3,1000690e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
10006826:	aa21                	j	1000693e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10006828:	ff6c6de3          	bltu	s8,s6,10006822 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
1000682c:	416c0833          	sub	a6,s8,s6
10006830:	01690533          	add	a0,s2,s6
10006834:	459d                	li	a1,7
10006836:	0305e263          	bltu	a1,a6,1000685a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
1000683a:	0d6c0763          	beq	s8,s6,10006908 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
1000683e:	4581                	li	a1,0
10006840:	fbc42603          	lw	a2,-68(s0)
10006844:	965a                	add	a2,a2,s6
10006846:	86aa                	mv	a3,a0
10006848:	0006c703          	lbu	a4,0(a3)
1000684c:	09a70863          	beq	a4,s10,100068dc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10006850:	15fd                	addi	a1,a1,-1
10006852:	0685                	addi	a3,a3,1
10006854:	feb61ae3          	bne	a2,a1,10006848 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
10006858:	a845                	j	10006908 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
1000685a:	00350713          	addi	a4,a0,3
1000685e:	9b71                	andi	a4,a4,-4
10006860:	40a70633          	sub	a2,a4,a0
10006864:	c205                	beqz	a2,10006884 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
10006866:	4681                	li	a3,0
10006868:	00d505b3          	add	a1,a0,a3
1000686c:	0005c583          	lbu	a1,0(a1)
10006870:	07a58863          	beq	a1,s10,100068e0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
10006874:	0685                	addi	a3,a3,1
10006876:	fed619e3          	bne	a2,a3,10006868 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
1000687a:	ff880693          	addi	a3,a6,-8
1000687e:	00c6f563          	bgeu	a3,a2,10006888 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
10006882:	a81d                	j	100068b8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10006884:	ff880693          	addi	a3,a6,-8
10006888:	4591                	li	a1,4
1000688a:	972e                	add	a4,a4,a1
1000688c:	ffc72783          	lw	a5,-4(a4)
10006890:	4304                	lw	s1,0(a4)
10006892:	0147c5b3          	xor	a1,a5,s4
10006896:	0144c4b3          	xor	s1,s1,s4
1000689a:	40bc85b3          	sub	a1,s9,a1
1000689e:	8ddd                	or	a1,a1,a5
100068a0:	409c87b3          	sub	a5,s9,s1
100068a4:	8fc5                	or	a5,a5,s1
100068a6:	8dfd                	and	a1,a1,a5
100068a8:	01b5f5b3          	and	a1,a1,s11
100068ac:	01b59663          	bne	a1,s11,100068b8 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
100068b0:	0621                	addi	a2,a2,8
100068b2:	0721                	addi	a4,a4,8
100068b4:	fcc6fce3          	bgeu	a3,a2,1000688c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
100068b8:	04c80863          	beq	a6,a2,10006908 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
100068bc:	00c506b3          	add	a3,a0,a2
100068c0:	40c005b3          	neg	a1,a2
100068c4:	fbc42603          	lw	a2,-68(s0)
100068c8:	965a                	add	a2,a2,s6
100068ca:	0006c703          	lbu	a4,0(a3)
100068ce:	01a70763          	beq	a4,s10,100068dc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
100068d2:	15fd                	addi	a1,a1,-1
100068d4:	0685                	addi	a3,a3,1
100068d6:	feb61ae3          	bne	a2,a1,100068ca <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
100068da:	a03d                	j	10006908 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
100068dc:	40b006b3          	neg	a3,a1
100068e0:	016685b3          	add	a1,a3,s6
100068e4:	00158b13          	addi	s6,a1,1
100068e8:	f585f0e3          	bgeu	a1,s8,10006828 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
100068ec:	9536                	add	a0,a0,a3
100068ee:	00054503          	lbu	a0,0(a0)
100068f2:	f3a51be3          	bne	a0,s10,10006828 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
100068f6:	4b81                	li	s7,0
100068f8:	84da                	mv	s1,s6
100068fa:	8ada                	mv	s5,s6
100068fc:	fc842503          	lw	a0,-56(s0)
10006900:	00054503          	lbu	a0,0(a0)
10006904:	c90d                	beqz	a0,10006936 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10006906:	a821                	j	1000691e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10006908:	8b62                	mv	s6,s8
1000690a:	033c0a63          	beq	s8,s3,1000693e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
1000690e:	4b85                	li	s7,1
10006910:	84ce                	mv	s1,s3
10006912:	8ae2                	mv	s5,s8
10006914:	fc842503          	lw	a0,-56(s0)
10006918:	00054503          	lbu	a0,0(a0)
1000691c:	cd09                	beqz	a0,10006936 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
1000691e:	fc042503          	lw	a0,-64(s0)
10006922:	4554                	lw	a3,12(a0)
10006924:	4611                	li	a2,4
10006926:	fc442503          	lw	a0,-60(s0)
1000692a:	1000a5b7          	lui	a1,0x1000a
1000692e:	2eb58593          	addi	a1,a1,747 # 1000a2eb <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
10006932:	9682                	jalr	a3
10006934:	e519                	bnez	a0,10006942 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10006936:	eb3a97e3          	bne	s5,s3,100067e4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
1000693a:	4501                	li	a0,0
1000693c:	bd65                	j	100067f4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
1000693e:	4501                	li	a0,0
10006940:	a011                	j	10006944 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
10006942:	4505                	li	a0,1
10006944:	40b6                	lw	ra,76(sp)
10006946:	4426                	lw	s0,72(sp)
10006948:	4496                	lw	s1,68(sp)
1000694a:	4906                	lw	s2,64(sp)
1000694c:	59f2                	lw	s3,60(sp)
1000694e:	5a62                	lw	s4,56(sp)
10006950:	5ad2                	lw	s5,52(sp)
10006952:	5b42                	lw	s6,48(sp)
10006954:	5bb2                	lw	s7,44(sp)
10006956:	5c22                	lw	s8,40(sp)
10006958:	5c92                	lw	s9,36(sp)
1000695a:	5d02                	lw	s10,32(sp)
1000695c:	4df2                	lw	s11,28(sp)
1000695e:	6161                	addi	sp,sp,80
10006960:	8082                	ret

10006962 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
10006962:	1101                	addi	sp,sp,-32
10006964:	ce06                	sw	ra,28(sp)
10006966:	cc22                	sw	s0,24(sp)
10006968:	ca26                	sw	s1,20(sp)
1000696a:	c84a                	sw	s2,16(sp)
1000696c:	c64e                	sw	s3,12(sp)
1000696e:	c452                	sw	s4,8(sp)
10006970:	1000                	addi	s0,sp,32
10006972:	4504                	lw	s1,8(a0)
10006974:	0004c603          	lbu	a2,0(s1)
10006978:	00052903          	lw	s2,0(a0)
1000697c:	00452983          	lw	s3,4(a0)
10006980:	c61d                	beqz	a2,100069ae <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10006982:	00c9a703          	lw	a4,12(s3)
10006986:	1000a6b7          	lui	a3,0x1000a
1000698a:	2eb68693          	addi	a3,a3,747 # 1000a2eb <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144+0x6>
1000698e:	4611                	li	a2,4
10006990:	854a                	mv	a0,s2
10006992:	8a2e                	mv	s4,a1
10006994:	85b6                	mv	a1,a3
10006996:	9702                	jalr	a4
10006998:	85d2                	mv	a1,s4
1000699a:	c911                	beqz	a0,100069ae <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
1000699c:	4505                	li	a0,1
1000699e:	40f2                	lw	ra,28(sp)
100069a0:	4462                	lw	s0,24(sp)
100069a2:	44d2                	lw	s1,20(sp)
100069a4:	4942                	lw	s2,16(sp)
100069a6:	49b2                	lw	s3,12(sp)
100069a8:	4a22                	lw	s4,8(sp)
100069aa:	6105                	addi	sp,sp,32
100069ac:	8082                	ret
100069ae:	ff658513          	addi	a0,a1,-10
100069b2:	00153513          	seqz	a0,a0
100069b6:	00a48023          	sb	a0,0(s1)
100069ba:	0109a783          	lw	a5,16(s3)
100069be:	854a                	mv	a0,s2
100069c0:	40f2                	lw	ra,28(sp)
100069c2:	4462                	lw	s0,24(sp)
100069c4:	44d2                	lw	s1,20(sp)
100069c6:	4942                	lw	s2,16(sp)
100069c8:	49b2                	lw	s3,12(sp)
100069ca:	4a22                	lw	s4,8(sp)
100069cc:	6105                	addi	sp,sp,32
100069ce:	8782                	jr	a5

100069d0 <core::fmt::builders::DebugStruct::field>:
100069d0:	711d                	addi	sp,sp,-96
100069d2:	ce86                	sw	ra,92(sp)
100069d4:	cca2                	sw	s0,88(sp)
100069d6:	caa6                	sw	s1,84(sp)
100069d8:	c8ca                	sw	s2,80(sp)
100069da:	c6ce                	sw	s3,76(sp)
100069dc:	c4d2                	sw	s4,72(sp)
100069de:	c2d6                	sw	s5,68(sp)
100069e0:	c0da                	sw	s6,64(sp)
100069e2:	de5e                	sw	s7,60(sp)
100069e4:	dc62                	sw	s8,56(sp)
100069e6:	1080                	addi	s0,sp,96
100069e8:	8aaa                	mv	s5,a0
100069ea:	00454503          	lbu	a0,4(a0)
100069ee:	4b05                	li	s6,1
100069f0:	4485                	li	s1,1
100069f2:	c115                	beqz	a0,10006a16 <core::fmt::builders::DebugStruct::field+0x46>
100069f4:	009a8223          	sb	s1,4(s5)
100069f8:	016a82a3          	sb	s6,5(s5)
100069fc:	8556                	mv	a0,s5
100069fe:	40f6                	lw	ra,92(sp)
10006a00:	4466                	lw	s0,88(sp)
10006a02:	44d6                	lw	s1,84(sp)
10006a04:	4946                	lw	s2,80(sp)
10006a06:	49b6                	lw	s3,76(sp)
10006a08:	4a26                	lw	s4,72(sp)
10006a0a:	4a96                	lw	s5,68(sp)
10006a0c:	4b06                	lw	s6,64(sp)
10006a0e:	5bf2                	lw	s7,60(sp)
10006a10:	5c62                	lw	s8,56(sp)
10006a12:	6125                	addi	sp,sp,96
10006a14:	8082                	ret
10006a16:	89ba                	mv	s3,a4
10006a18:	8936                	mv	s2,a3
10006a1a:	000aaa03          	lw	s4,0(s5)
10006a1e:	005ac683          	lbu	a3,5(s5)
10006a22:	014a4503          	lbu	a0,20(s4)
10006a26:	8911                	andi	a0,a0,4
10006a28:	e909                	bnez	a0,10006a3a <core::fmt::builders::DebugStruct::field+0x6a>
10006a2a:	8bae                	mv	s7,a1
10006a2c:	8c32                	mv	s8,a2
10006a2e:	e6ed                	bnez	a3,10006b18 <core::fmt::builders::DebugStruct::field+0x148>
10006a30:	1000a5b7          	lui	a1,0x1000a
10006a34:	3c458593          	addi	a1,a1,964 # 1000a3c4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
10006a38:	a0e5                	j	10006b20 <core::fmt::builders::DebugStruct::field+0x150>
10006a3a:	e29d                	bnez	a3,10006a60 <core::fmt::builders::DebugStruct::field+0x90>
10006a3c:	020a2683          	lw	a3,32(s4)
10006a40:	01ca2503          	lw	a0,28(s4)
10006a44:	46d8                	lw	a4,12(a3)
10006a46:	1000a6b7          	lui	a3,0x1000a
10006a4a:	3c968693          	addi	a3,a3,969 # 1000a3c9 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
10006a4e:	8bb2                	mv	s7,a2
10006a50:	460d                	li	a2,3
10006a52:	84ae                	mv	s1,a1
10006a54:	85b6                	mv	a1,a3
10006a56:	9702                	jalr	a4
10006a58:	85a6                	mv	a1,s1
10006a5a:	865e                	mv	a2,s7
10006a5c:	4485                	li	s1,1
10006a5e:	f959                	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006a60:	000a2503          	lw	a0,0(s4)
10006a64:	01ca2683          	lw	a3,28(s4)
10006a68:	faa42a23          	sw	a0,-76(s0)
10006a6c:	004a2503          	lw	a0,4(s4)
10006a70:	020a2703          	lw	a4,32(s4)
10006a74:	faa42c23          	sw	a0,-72(s0)
10006a78:	008a2503          	lw	a0,8(s4)
10006a7c:	faa42e23          	sw	a0,-68(s0)
10006a80:	00ca2503          	lw	a0,12(s4)
10006a84:	fca42023          	sw	a0,-64(s0)
10006a88:	010a2503          	lw	a0,16(s4)
10006a8c:	fca42223          	sw	a0,-60(s0)
10006a90:	014a2503          	lw	a0,20(s4)
10006a94:	4485                	li	s1,1
10006a96:	fb340793          	addi	a5,s0,-77
10006a9a:	fca42423          	sw	a0,-56(s0)
10006a9e:	fa440813          	addi	a6,s0,-92
10006aa2:	018a2503          	lw	a0,24(s4)
10006aa6:	fad42223          	sw	a3,-92(s0)
10006aaa:	fae42423          	sw	a4,-88(s0)
10006aae:	faf42623          	sw	a5,-84(s0)
10006ab2:	1000a6b7          	lui	a3,0x1000a
10006ab6:	3ac68693          	addi	a3,a3,940 # 1000a3ac <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10006aba:	fa9409a3          	sb	s1,-77(s0)
10006abe:	fca42623          	sw	a0,-52(s0)
10006ac2:	fd042823          	sw	a6,-48(s0)
10006ac6:	fcd42a23          	sw	a3,-44(s0)
10006aca:	fa440513          	addi	a0,s0,-92
10006ace:	00000097          	auipc	ra,0x0
10006ad2:	cb0080e7          	jalr	-848(ra) # 1000677e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10006ad6:	fd19                	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006ad8:	1000a5b7          	lui	a1,0x1000a
10006adc:	39858593          	addi	a1,a1,920 # 1000a398 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10006ae0:	fa440513          	addi	a0,s0,-92
10006ae4:	4609                	li	a2,2
10006ae6:	00000097          	auipc	ra,0x0
10006aea:	c98080e7          	jalr	-872(ra) # 1000677e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10006aee:	f119                	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006af0:	00c9a603          	lw	a2,12(s3)
10006af4:	fb440593          	addi	a1,s0,-76
10006af8:	854a                	mv	a0,s2
10006afa:	9602                	jalr	a2
10006afc:	ee051ce3          	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006b00:	fd442583          	lw	a1,-44(s0)
10006b04:	fd042503          	lw	a0,-48(s0)
10006b08:	45d4                	lw	a3,12(a1)
10006b0a:	1000a5b7          	lui	a1,0x1000a
10006b0e:	3cc58593          	addi	a1,a1,972 # 1000a3cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10006b12:	4609                	li	a2,2
10006b14:	9682                	jalr	a3
10006b16:	a8b1                	j	10006b72 <core::fmt::builders::DebugStruct::field+0x1a2>
10006b18:	1000a5b7          	lui	a1,0x1000a
10006b1c:	3c758593          	addi	a1,a1,967 # 1000a3c7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
10006b20:	020a2603          	lw	a2,32(s4)
10006b24:	01ca2503          	lw	a0,28(s4)
10006b28:	4658                	lw	a4,12(a2)
10006b2a:	0036c613          	xori	a2,a3,3
10006b2e:	9702                	jalr	a4
10006b30:	4485                	li	s1,1
10006b32:	ec0511e3          	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006b36:	8662                	mv	a2,s8
10006b38:	85de                	mv	a1,s7
10006b3a:	020a2683          	lw	a3,32(s4)
10006b3e:	01ca2503          	lw	a0,28(s4)
10006b42:	46d4                	lw	a3,12(a3)
10006b44:	9682                	jalr	a3
10006b46:	4485                	li	s1,1
10006b48:	ea0516e3          	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006b4c:	020a2583          	lw	a1,32(s4)
10006b50:	01ca2503          	lw	a0,28(s4)
10006b54:	45d4                	lw	a3,12(a1)
10006b56:	1000a5b7          	lui	a1,0x1000a
10006b5a:	39858593          	addi	a1,a1,920 # 1000a398 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10006b5e:	4609                	li	a2,2
10006b60:	9682                	jalr	a3
10006b62:	4485                	li	s1,1
10006b64:	e80518e3          	bnez	a0,100069f4 <core::fmt::builders::DebugStruct::field+0x24>
10006b68:	00c9a603          	lw	a2,12(s3)
10006b6c:	854a                	mv	a0,s2
10006b6e:	85d2                	mv	a1,s4
10006b70:	9602                	jalr	a2
10006b72:	84aa                	mv	s1,a0
10006b74:	b541                	j	100069f4 <core::fmt::builders::DebugStruct::field+0x24>

10006b76 <core::fmt::Write::write_fmt>:
10006b76:	1141                	addi	sp,sp,-16
10006b78:	c606                	sw	ra,12(sp)
10006b7a:	c422                	sw	s0,8(sp)
10006b7c:	0800                	addi	s0,sp,16
10006b7e:	862e                	mv	a2,a1
10006b80:	1000a5b7          	lui	a1,0x1000a
10006b84:	3ac58593          	addi	a1,a1,940 # 1000a3ac <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10006b88:	40b2                	lw	ra,12(sp)
10006b8a:	4422                	lw	s0,8(sp)
10006b8c:	0141                	addi	sp,sp,16
10006b8e:	00000317          	auipc	t1,0x0
10006b92:	00830067          	jr	8(t1) # 10006b96 <core::fmt::write>

10006b96 <core::fmt::write>:
10006b96:	715d                	addi	sp,sp,-80
10006b98:	c686                	sw	ra,76(sp)
10006b9a:	c4a2                	sw	s0,72(sp)
10006b9c:	c2a6                	sw	s1,68(sp)
10006b9e:	c0ca                	sw	s2,64(sp)
10006ba0:	de4e                	sw	s3,60(sp)
10006ba2:	dc52                	sw	s4,56(sp)
10006ba4:	da56                	sw	s5,52(sp)
10006ba6:	d85a                	sw	s6,48(sp)
10006ba8:	d65e                	sw	s7,44(sp)
10006baa:	d462                	sw	s8,40(sp)
10006bac:	0880                	addi	s0,sp,80
10006bae:	89b2                	mv	s3,a2
10006bb0:	02000613          	li	a2,32
10006bb4:	0109a483          	lw	s1,16(s3)
10006bb8:	fa042a23          	sw	zero,-76(s0)
10006bbc:	fa042e23          	sw	zero,-68(s0)
10006bc0:	fcc42223          	sw	a2,-60(s0)
10006bc4:	fc042423          	sw	zero,-56(s0)
10006bc8:	460d                	li	a2,3
10006bca:	fcc40623          	sb	a2,-52(s0)
10006bce:	fca42823          	sw	a0,-48(s0)
10006bd2:	fcb42a23          	sw	a1,-44(s0)
10006bd6:	c8f9                	beqz	s1,10006cac <core::fmt::write+0x116>
10006bd8:	0149aa83          	lw	s5,20(s3)
10006bdc:	120a8363          	beqz	s5,10006d02 <core::fmt::write+0x16c>
10006be0:	0009ab83          	lw	s7,0(s3)
10006be4:	0089aa03          	lw	s4,8(s3)
10006be8:	fffa8513          	addi	a0,s5,-1
10006bec:	0a96                	slli	s5,s5,0x5
10006bee:	04c1                	addi	s1,s1,16
10006bf0:	4b09                	li	s6,2
10006bf2:	0516                	slli	a0,a0,0x5
10006bf4:	8115                	srli	a0,a0,0x5
10006bf6:	00150913          	addi	s2,a0,1
10006bfa:	0b91                	addi	s7,s7,4
10006bfc:	4c05                	li	s8,1
10006bfe:	000ba603          	lw	a2,0(s7)
10006c02:	ca19                	beqz	a2,10006c18 <core::fmt::write+0x82>
10006c04:	fd442683          	lw	a3,-44(s0)
10006c08:	fd042503          	lw	a0,-48(s0)
10006c0c:	ffcba583          	lw	a1,-4(s7)
10006c10:	46d4                	lw	a3,12(a3)
10006c12:	9682                	jalr	a3
10006c14:	10051b63          	bnez	a0,10006d2a <core::fmt::write+0x194>
10006c18:	00c4c603          	lbu	a2,12(s1)
10006c1c:	4094                	lw	a3,0(s1)
10006c1e:	4498                	lw	a4,8(s1)
10006c20:	ff84a583          	lw	a1,-8(s1)
10006c24:	ffc4a503          	lw	a0,-4(s1)
10006c28:	fcd42223          	sw	a3,-60(s0)
10006c2c:	fce42423          	sw	a4,-56(s0)
10006c30:	fcc40623          	sb	a2,-52(s0)
10006c34:	c18d                	beqz	a1,10006c56 <core::fmt::write+0xc0>
10006c36:	01859663          	bne	a1,s8,10006c42 <core::fmt::write+0xac>
10006c3a:	050e                	slli	a0,a0,0x3
10006c3c:	9552                	add	a0,a0,s4
10006c3e:	410c                	lw	a1,0(a0)
10006c40:	c991                	beqz	a1,10006c54 <core::fmt::write+0xbe>
10006c42:	ff04a603          	lw	a2,-16(s1)
10006c46:	fa042a23          	sw	zero,-76(s0)
10006c4a:	faa42c23          	sw	a0,-72(s0)
10006c4e:	01661d63          	bne	a2,s6,10006c68 <core::fmt::write+0xd2>
10006c52:	a025                	j	10006c7a <core::fmt::write+0xe4>
10006c54:	4148                	lw	a0,4(a0)
10006c56:	4585                	li	a1,1
10006c58:	ff04a603          	lw	a2,-16(s1)
10006c5c:	fab42a23          	sw	a1,-76(s0)
10006c60:	faa42c23          	sw	a0,-72(s0)
10006c64:	01660b63          	beq	a2,s6,10006c7a <core::fmt::write+0xe4>
10006c68:	ff44a583          	lw	a1,-12(s1)
10006c6c:	01861a63          	bne	a2,s8,10006c80 <core::fmt::write+0xea>
10006c70:	00359513          	slli	a0,a1,0x3
10006c74:	9552                	add	a0,a0,s4
10006c76:	410c                	lw	a1,0(a0)
10006c78:	c199                	beqz	a1,10006c7e <core::fmt::write+0xe8>
10006c7a:	4601                	li	a2,0
10006c7c:	a019                	j	10006c82 <core::fmt::write+0xec>
10006c7e:	414c                	lw	a1,4(a0)
10006c80:	4605                	li	a2,1
10006c82:	40c8                	lw	a0,4(s1)
10006c84:	050e                	slli	a0,a0,0x3
10006c86:	00aa06b3          	add	a3,s4,a0
10006c8a:	4288                	lw	a0,0(a3)
10006c8c:	42d4                	lw	a3,4(a3)
10006c8e:	fac42e23          	sw	a2,-68(s0)
10006c92:	fcb42023          	sw	a1,-64(s0)
10006c96:	fb440593          	addi	a1,s0,-76
10006c9a:	9682                	jalr	a3
10006c9c:	e559                	bnez	a0,10006d2a <core::fmt::write+0x194>
10006c9e:	0ba1                	addi	s7,s7,8
10006ca0:	1a81                	addi	s5,s5,-32
10006ca2:	02048493          	addi	s1,s1,32
10006ca6:	f40a9ce3          	bnez	s5,10006bfe <core::fmt::write+0x68>
10006caa:	a0b9                	j	10006cf8 <core::fmt::write+0x162>
10006cac:	00c9a503          	lw	a0,12(s3)
10006cb0:	c929                	beqz	a0,10006d02 <core::fmt::write+0x16c>
10006cb2:	0009aa83          	lw	s5,0(s3)
10006cb6:	0089a483          	lw	s1,8(s3)
10006cba:	00351a13          	slli	s4,a0,0x3
10006cbe:	157d                	addi	a0,a0,-1
10006cc0:	050e                	slli	a0,a0,0x3
10006cc2:	810d                	srli	a0,a0,0x3
10006cc4:	00150913          	addi	s2,a0,1
10006cc8:	9a26                	add	s4,s4,s1
10006cca:	0a91                	addi	s5,s5,4
10006ccc:	000aa603          	lw	a2,0(s5)
10006cd0:	ca11                	beqz	a2,10006ce4 <core::fmt::write+0x14e>
10006cd2:	fd442683          	lw	a3,-44(s0)
10006cd6:	fd042503          	lw	a0,-48(s0)
10006cda:	ffcaa583          	lw	a1,-4(s5)
10006cde:	46d4                	lw	a3,12(a3)
10006ce0:	9682                	jalr	a3
10006ce2:	e521                	bnez	a0,10006d2a <core::fmt::write+0x194>
10006ce4:	4088                	lw	a0,0(s1)
10006ce6:	40d0                	lw	a2,4(s1)
10006ce8:	fb440593          	addi	a1,s0,-76
10006cec:	9602                	jalr	a2
10006cee:	ed15                	bnez	a0,10006d2a <core::fmt::write+0x194>
10006cf0:	04a1                	addi	s1,s1,8
10006cf2:	0aa1                	addi	s5,s5,8
10006cf4:	fd449ce3          	bne	s1,s4,10006ccc <core::fmt::write+0x136>
10006cf8:	0049a503          	lw	a0,4(s3)
10006cfc:	00a96863          	bltu	s2,a0,10006d0c <core::fmt::write+0x176>
10006d00:	a03d                	j	10006d2e <core::fmt::write+0x198>
10006d02:	4901                	li	s2,0
10006d04:	0049a503          	lw	a0,4(s3)
10006d08:	02a07363          	bgeu	zero,a0,10006d2e <core::fmt::write+0x198>
10006d0c:	0009a583          	lw	a1,0(s3)
10006d10:	090e                	slli	s2,s2,0x3
10006d12:	fd042503          	lw	a0,-48(s0)
10006d16:	fd442683          	lw	a3,-44(s0)
10006d1a:	992e                	add	s2,s2,a1
10006d1c:	00092583          	lw	a1,0(s2)
10006d20:	00492603          	lw	a2,4(s2)
10006d24:	46d4                	lw	a3,12(a3)
10006d26:	9682                	jalr	a3
10006d28:	c119                	beqz	a0,10006d2e <core::fmt::write+0x198>
10006d2a:	4505                	li	a0,1
10006d2c:	a011                	j	10006d30 <core::fmt::write+0x19a>
10006d2e:	4501                	li	a0,0
10006d30:	40b6                	lw	ra,76(sp)
10006d32:	4426                	lw	s0,72(sp)
10006d34:	4496                	lw	s1,68(sp)
10006d36:	4906                	lw	s2,64(sp)
10006d38:	59f2                	lw	s3,60(sp)
10006d3a:	5a62                	lw	s4,56(sp)
10006d3c:	5ad2                	lw	s5,52(sp)
10006d3e:	5b42                	lw	s6,48(sp)
10006d40:	5bb2                	lw	s7,44(sp)
10006d42:	5c22                	lw	s8,40(sp)
10006d44:	6161                	addi	sp,sp,80
10006d46:	8082                	ret

10006d48 <core::fmt::Formatter::pad_integral>:
10006d48:	7139                	addi	sp,sp,-64
10006d4a:	de06                	sw	ra,60(sp)
10006d4c:	dc22                	sw	s0,56(sp)
10006d4e:	da26                	sw	s1,52(sp)
10006d50:	d84a                	sw	s2,48(sp)
10006d52:	d64e                	sw	s3,44(sp)
10006d54:	d452                	sw	s4,40(sp)
10006d56:	d256                	sw	s5,36(sp)
10006d58:	d05a                	sw	s6,32(sp)
10006d5a:	ce5e                	sw	s7,28(sp)
10006d5c:	cc62                	sw	s8,24(sp)
10006d5e:	ca66                	sw	s9,20(sp)
10006d60:	c86a                	sw	s10,16(sp)
10006d62:	c66e                	sw	s11,12(sp)
10006d64:	0080                	addi	s0,sp,64
10006d66:	89be                	mv	s3,a5
10006d68:	893a                	mv	s2,a4
10006d6a:	8a36                	mv	s4,a3
10006d6c:	8b32                	mv	s6,a2
10006d6e:	c5a9                	beqz	a1,10006db8 <core::fmt::Formatter::pad_integral+0x70>
10006d70:	4944                	lw	s1,20(a0)
10006d72:	0014fc13          	andi	s8,s1,1
10006d76:	00110ab7          	lui	s5,0x110
10006d7a:	000c0463          	beqz	s8,10006d82 <core::fmt::Formatter::pad_integral+0x3a>
10006d7e:	02b00a93          	li	s5,43
10006d82:	9c4e                	add	s8,s8,s3
10006d84:	0044f593          	andi	a1,s1,4
10006d88:	c1a1                	beqz	a1,10006dc8 <core::fmt::Formatter::pad_integral+0x80>
10006d8a:	45c1                	li	a1,16
10006d8c:	04ba7263          	bgeu	s4,a1,10006dd0 <core::fmt::Formatter::pad_integral+0x88>
10006d90:	4581                	li	a1,0
10006d92:	000a0f63          	beqz	s4,10006db0 <core::fmt::Formatter::pad_integral+0x68>
10006d96:	014b0633          	add	a2,s6,s4
10006d9a:	86da                	mv	a3,s6
10006d9c:	00068703          	lb	a4,0(a3)
10006da0:	0685                	addi	a3,a3,1
10006da2:	fc072713          	slti	a4,a4,-64
10006da6:	00174713          	xori	a4,a4,1
10006daa:	95ba                	add	a1,a1,a4
10006dac:	fec698e3          	bne	a3,a2,10006d9c <core::fmt::Formatter::pad_integral+0x54>
10006db0:	9c2e                	add	s8,s8,a1
10006db2:	410c                	lw	a1,0(a0)
10006db4:	e99d                	bnez	a1,10006dea <core::fmt::Formatter::pad_integral+0xa2>
10006db6:	a8b9                	j	10006e14 <core::fmt::Formatter::pad_integral+0xcc>
10006db8:	4944                	lw	s1,20(a0)
10006dba:	00198c13          	addi	s8,s3,1
10006dbe:	02d00a93          	li	s5,45
10006dc2:	0044f593          	andi	a1,s1,4
10006dc6:	f1f1                	bnez	a1,10006d8a <core::fmt::Formatter::pad_integral+0x42>
10006dc8:	4b01                	li	s6,0
10006dca:	410c                	lw	a1,0(a0)
10006dcc:	c5a1                	beqz	a1,10006e14 <core::fmt::Formatter::pad_integral+0xcc>
10006dce:	a831                	j	10006dea <core::fmt::Formatter::pad_integral+0xa2>
10006dd0:	8baa                	mv	s7,a0
10006dd2:	855a                	mv	a0,s6
10006dd4:	85d2                	mv	a1,s4
10006dd6:	00001097          	auipc	ra,0x1
10006dda:	a4a080e7          	jalr	-1462(ra) # 10007820 <core::str::count::do_count_chars>
10006dde:	85aa                	mv	a1,a0
10006de0:	855e                	mv	a0,s7
10006de2:	9c2e                	add	s8,s8,a1
10006de4:	000ba583          	lw	a1,0(s7)
10006de8:	c595                	beqz	a1,10006e14 <core::fmt::Formatter::pad_integral+0xcc>
10006dea:	00452c83          	lw	s9,4(a0)
10006dee:	039c7363          	bgeu	s8,s9,10006e14 <core::fmt::Formatter::pad_integral+0xcc>
10006df2:	88a1                	andi	s1,s1,8
10006df4:	e0c1                	bnez	s1,10006e74 <core::fmt::Formatter::pad_integral+0x12c>
10006df6:	01854583          	lbu	a1,24(a0)
10006dfa:	460d                	li	a2,3
10006dfc:	00c59363          	bne	a1,a2,10006e02 <core::fmt::Formatter::pad_integral+0xba>
10006e00:	4585                	li	a1,1
10006e02:	418c8cb3          	sub	s9,s9,s8
10006e06:	c5e1                	beqz	a1,10006ece <core::fmt::Formatter::pad_integral+0x186>
10006e08:	4605                	li	a2,1
10006e0a:	0ac59d63          	bne	a1,a2,10006ec4 <core::fmt::Formatter::pad_integral+0x17c>
10006e0e:	85e6                	mv	a1,s9
10006e10:	4c81                	li	s9,0
10006e12:	a875                	j	10006ece <core::fmt::Formatter::pad_integral+0x186>
10006e14:	01c52b83          	lw	s7,28(a0)
10006e18:	5104                	lw	s1,32(a0)
10006e1a:	855e                	mv	a0,s7
10006e1c:	85a6                	mv	a1,s1
10006e1e:	8656                	mv	a2,s5
10006e20:	86da                	mv	a3,s6
10006e22:	8752                	mv	a4,s4
10006e24:	00000097          	auipc	ra,0x0
10006e28:	144080e7          	jalr	324(ra) # 10006f68 <core::fmt::Formatter::pad_integral::write_prefix>
10006e2c:	c10d                	beqz	a0,10006e4e <core::fmt::Formatter::pad_integral+0x106>
10006e2e:	4505                	li	a0,1
10006e30:	50f2                	lw	ra,60(sp)
10006e32:	5462                	lw	s0,56(sp)
10006e34:	54d2                	lw	s1,52(sp)
10006e36:	5942                	lw	s2,48(sp)
10006e38:	59b2                	lw	s3,44(sp)
10006e3a:	5a22                	lw	s4,40(sp)
10006e3c:	5a92                	lw	s5,36(sp)
10006e3e:	5b02                	lw	s6,32(sp)
10006e40:	4bf2                	lw	s7,28(sp)
10006e42:	4c62                	lw	s8,24(sp)
10006e44:	4cd2                	lw	s9,20(sp)
10006e46:	4d42                	lw	s10,16(sp)
10006e48:	4db2                	lw	s11,12(sp)
10006e4a:	6121                	addi	sp,sp,64
10006e4c:	8082                	ret
10006e4e:	44dc                	lw	a5,12(s1)
10006e50:	855e                	mv	a0,s7
10006e52:	85ca                	mv	a1,s2
10006e54:	864e                	mv	a2,s3
10006e56:	50f2                	lw	ra,60(sp)
10006e58:	5462                	lw	s0,56(sp)
10006e5a:	54d2                	lw	s1,52(sp)
10006e5c:	5942                	lw	s2,48(sp)
10006e5e:	59b2                	lw	s3,44(sp)
10006e60:	5a22                	lw	s4,40(sp)
10006e62:	5a92                	lw	s5,36(sp)
10006e64:	5b02                	lw	s6,32(sp)
10006e66:	4bf2                	lw	s7,28(sp)
10006e68:	4c62                	lw	s8,24(sp)
10006e6a:	4cd2                	lw	s9,20(sp)
10006e6c:	4d42                	lw	s10,16(sp)
10006e6e:	4db2                	lw	s11,12(sp)
10006e70:	6121                	addi	sp,sp,64
10006e72:	8782                	jr	a5
10006e74:	03000593          	li	a1,48
10006e78:	4904                	lw	s1,16(a0)
10006e7a:	01854603          	lbu	a2,24(a0)
10006e7e:	fcc42423          	sw	a2,-56(s0)
10006e82:	01c52b83          	lw	s7,28(a0)
10006e86:	02052d03          	lw	s10,32(a0)
10006e8a:	4605                	li	a2,1
10006e8c:	c90c                	sw	a1,16(a0)
10006e8e:	8daa                	mv	s11,a0
10006e90:	00c50c23          	sb	a2,24(a0)
10006e94:	855e                	mv	a0,s7
10006e96:	85ea                	mv	a1,s10
10006e98:	8656                	mv	a2,s5
10006e9a:	86da                	mv	a3,s6
10006e9c:	8752                	mv	a4,s4
10006e9e:	00000097          	auipc	ra,0x0
10006ea2:	0ca080e7          	jalr	202(ra) # 10006f68 <core::fmt::Formatter::pad_integral::write_prefix>
10006ea6:	f541                	bnez	a0,10006e2e <core::fmt::Formatter::pad_integral+0xe6>
10006ea8:	8a26                	mv	s4,s1
10006eaa:	418c84b3          	sub	s1,s9,s8
10006eae:	0485                	addi	s1,s1,1
10006eb0:	14fd                	addi	s1,s1,-1
10006eb2:	c4d1                	beqz	s1,10006f3e <core::fmt::Formatter::pad_integral+0x1f6>
10006eb4:	010d2603          	lw	a2,16(s10)
10006eb8:	03000593          	li	a1,48
10006ebc:	855e                	mv	a0,s7
10006ebe:	9602                	jalr	a2
10006ec0:	d965                	beqz	a0,10006eb0 <core::fmt::Formatter::pad_integral+0x168>
10006ec2:	b7b5                	j	10006e2e <core::fmt::Formatter::pad_integral+0xe6>
10006ec4:	001cd593          	srli	a1,s9,0x1
10006ec8:	0c85                	addi	s9,s9,1
10006eca:	001cdc93          	srli	s9,s9,0x1
10006ece:	01052b83          	lw	s7,16(a0)
10006ed2:	01c52c03          	lw	s8,28(a0)
10006ed6:	02052d03          	lw	s10,32(a0)
10006eda:	00158493          	addi	s1,a1,1
10006ede:	14fd                	addi	s1,s1,-1
10006ee0:	c881                	beqz	s1,10006ef0 <core::fmt::Formatter::pad_integral+0x1a8>
10006ee2:	010d2603          	lw	a2,16(s10)
10006ee6:	8562                	mv	a0,s8
10006ee8:	85de                	mv	a1,s7
10006eea:	9602                	jalr	a2
10006eec:	d96d                	beqz	a0,10006ede <core::fmt::Formatter::pad_integral+0x196>
10006eee:	b781                	j	10006e2e <core::fmt::Formatter::pad_integral+0xe6>
10006ef0:	8562                	mv	a0,s8
10006ef2:	85ea                	mv	a1,s10
10006ef4:	8656                	mv	a2,s5
10006ef6:	86da                	mv	a3,s6
10006ef8:	8752                	mv	a4,s4
10006efa:	00000097          	auipc	ra,0x0
10006efe:	06e080e7          	jalr	110(ra) # 10006f68 <core::fmt::Formatter::pad_integral::write_prefix>
10006f02:	85aa                	mv	a1,a0
10006f04:	4505                	li	a0,1
10006f06:	f58d                	bnez	a1,10006e30 <core::fmt::Formatter::pad_integral+0xe8>
10006f08:	00cd2683          	lw	a3,12(s10)
10006f0c:	8562                	mv	a0,s8
10006f0e:	85ca                	mv	a1,s2
10006f10:	864e                	mv	a2,s3
10006f12:	9682                	jalr	a3
10006f14:	85aa                	mv	a1,a0
10006f16:	4505                	li	a0,1
10006f18:	fd81                	bnez	a1,10006e30 <core::fmt::Formatter::pad_integral+0xe8>
10006f1a:	41900933          	neg	s2,s9
10006f1e:	59fd                	li	s3,-1
10006f20:	54fd                	li	s1,-1
10006f22:	00990533          	add	a0,s2,s1
10006f26:	03350e63          	beq	a0,s3,10006f62 <core::fmt::Formatter::pad_integral+0x21a>
10006f2a:	010d2603          	lw	a2,16(s10)
10006f2e:	8562                	mv	a0,s8
10006f30:	85de                	mv	a1,s7
10006f32:	9602                	jalr	a2
10006f34:	0485                	addi	s1,s1,1
10006f36:	d575                	beqz	a0,10006f22 <core::fmt::Formatter::pad_integral+0x1da>
10006f38:	0194b533          	sltu	a0,s1,s9
10006f3c:	bdd5                	j	10006e30 <core::fmt::Formatter::pad_integral+0xe8>
10006f3e:	00cd2683          	lw	a3,12(s10)
10006f42:	855e                	mv	a0,s7
10006f44:	85ca                	mv	a1,s2
10006f46:	864e                	mv	a2,s3
10006f48:	9682                	jalr	a3
10006f4a:	85aa                	mv	a1,a0
10006f4c:	4505                	li	a0,1
10006f4e:	ee0591e3          	bnez	a1,10006e30 <core::fmt::Formatter::pad_integral+0xe8>
10006f52:	4501                	li	a0,0
10006f54:	014da823          	sw	s4,16(s11)
10006f58:	fc842583          	lw	a1,-56(s0)
10006f5c:	00bd8c23          	sb	a1,24(s11)
10006f60:	bdc1                	j	10006e30 <core::fmt::Formatter::pad_integral+0xe8>
10006f62:	019cb533          	sltu	a0,s9,s9
10006f66:	b5e9                	j	10006e30 <core::fmt::Formatter::pad_integral+0xe8>

10006f68 <core::fmt::Formatter::pad_integral::write_prefix>:
10006f68:	1101                	addi	sp,sp,-32
10006f6a:	ce06                	sw	ra,28(sp)
10006f6c:	cc22                	sw	s0,24(sp)
10006f6e:	ca26                	sw	s1,20(sp)
10006f70:	c84a                	sw	s2,16(sp)
10006f72:	c64e                	sw	s3,12(sp)
10006f74:	c452                	sw	s4,8(sp)
10006f76:	1000                	addi	s0,sp,32
10006f78:	893a                	mv	s2,a4
10006f7a:	8a36                	mv	s4,a3
10006f7c:	89ae                	mv	s3,a1
10006f7e:	001105b7          	lui	a1,0x110
10006f82:	00b60c63          	beq	a2,a1,10006f9a <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10006f86:	0109a683          	lw	a3,16(s3)
10006f8a:	84aa                	mv	s1,a0
10006f8c:	85b2                	mv	a1,a2
10006f8e:	9682                	jalr	a3
10006f90:	85aa                	mv	a1,a0
10006f92:	8526                	mv	a0,s1
10006f94:	c199                	beqz	a1,10006f9a <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10006f96:	4505                	li	a0,1
10006f98:	a005                	j	10006fb8 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
10006f9a:	000a0e63          	beqz	s4,10006fb6 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
10006f9e:	00c9a783          	lw	a5,12(s3)
10006fa2:	85d2                	mv	a1,s4
10006fa4:	864a                	mv	a2,s2
10006fa6:	40f2                	lw	ra,28(sp)
10006fa8:	4462                	lw	s0,24(sp)
10006faa:	44d2                	lw	s1,20(sp)
10006fac:	4942                	lw	s2,16(sp)
10006fae:	49b2                	lw	s3,12(sp)
10006fb0:	4a22                	lw	s4,8(sp)
10006fb2:	6105                	addi	sp,sp,32
10006fb4:	8782                	jr	a5
10006fb6:	4501                	li	a0,0
10006fb8:	40f2                	lw	ra,28(sp)
10006fba:	4462                	lw	s0,24(sp)
10006fbc:	44d2                	lw	s1,20(sp)
10006fbe:	4942                	lw	s2,16(sp)
10006fc0:	49b2                	lw	s3,12(sp)
10006fc2:	4a22                	lw	s4,8(sp)
10006fc4:	6105                	addi	sp,sp,32
10006fc6:	8082                	ret

10006fc8 <core::fmt::Formatter::pad>:
10006fc8:	7179                	addi	sp,sp,-48
10006fca:	d606                	sw	ra,44(sp)
10006fcc:	d422                	sw	s0,40(sp)
10006fce:	d226                	sw	s1,36(sp)
10006fd0:	d04a                	sw	s2,32(sp)
10006fd2:	ce4e                	sw	s3,28(sp)
10006fd4:	cc52                	sw	s4,24(sp)
10006fd6:	ca56                	sw	s5,20(sp)
10006fd8:	c85a                	sw	s6,16(sp)
10006fda:	c65e                	sw	s7,12(sp)
10006fdc:	1800                	addi	s0,sp,48
10006fde:	8bb2                	mv	s7,a2
10006fe0:	00052983          	lw	s3,0(a0)
10006fe4:	4510                	lw	a2,8(a0)
10006fe6:	00c9e6b3          	or	a3,s3,a2
10006fea:	892e                	mv	s2,a1
10006fec:	cae1                	beqz	a3,100070bc <core::fmt::Formatter::pad+0xf4>
10006fee:	8a05                	andi	a2,a2,1
10006ff0:	ca39                	beqz	a2,10007046 <core::fmt::Formatter::pad+0x7e>
10006ff2:	454c                	lw	a1,12(a0)
10006ff4:	c9d9                	beqz	a1,1000708a <core::fmt::Formatter::pad+0xc2>
10006ff6:	017906b3          	add	a3,s2,s7
10006ffa:	0e000893          	li	a7,224
10006ffe:	0f000813          	li	a6,240
10007002:	862e                	mv	a2,a1
10007004:	87ca                	mv	a5,s2
10007006:	4b81                	li	s7,0
10007008:	a811                	j	1000701c <core::fmt::Formatter::pad+0x54>
1000700a:	00178713          	addi	a4,a5,1
1000700e:	417787b3          	sub	a5,a5,s7
10007012:	167d                	addi	a2,a2,-1
10007014:	40f70bb3          	sub	s7,a4,a5
10007018:	87ba                	mv	a5,a4
1000701a:	ca35                	beqz	a2,1000708e <core::fmt::Formatter::pad+0xc6>
1000701c:	06d78963          	beq	a5,a3,1000708e <core::fmt::Formatter::pad+0xc6>
10007020:	00078703          	lb	a4,0(a5)
10007024:	fe0753e3          	bgez	a4,1000700a <core::fmt::Formatter::pad+0x42>
10007028:	0ff77713          	zext.b	a4,a4
1000702c:	01176763          	bltu	a4,a7,1000703a <core::fmt::Formatter::pad+0x72>
10007030:	01076863          	bltu	a4,a6,10007040 <core::fmt::Formatter::pad+0x78>
10007034:	00478713          	addi	a4,a5,4
10007038:	bfd9                	j	1000700e <core::fmt::Formatter::pad+0x46>
1000703a:	00278713          	addi	a4,a5,2
1000703e:	bfc1                	j	1000700e <core::fmt::Formatter::pad+0x46>
10007040:	00378713          	addi	a4,a5,3
10007044:	b7e9                	j	1000700e <core::fmt::Formatter::pad+0x46>
10007046:	45c1                	li	a1,16
10007048:	02bbf563          	bgeu	s7,a1,10007072 <core::fmt::Formatter::pad+0xaa>
1000704c:	4581                	li	a1,0
1000704e:	000b8f63          	beqz	s7,1000706c <core::fmt::Formatter::pad+0xa4>
10007052:	01790633          	add	a2,s2,s7
10007056:	86ca                	mv	a3,s2
10007058:	00068703          	lb	a4,0(a3)
1000705c:	0685                	addi	a3,a3,1
1000705e:	fc072713          	slti	a4,a4,-64
10007062:	00174713          	xori	a4,a4,1
10007066:	95ba                	add	a1,a1,a4
10007068:	fec698e3          	bne	a3,a2,10007058 <core::fmt::Formatter::pad+0x90>
1000706c:	02099463          	bnez	s3,10007094 <core::fmt::Formatter::pad+0xcc>
10007070:	a0b1                	j	100070bc <core::fmt::Formatter::pad+0xf4>
10007072:	84aa                	mv	s1,a0
10007074:	854a                	mv	a0,s2
10007076:	85de                	mv	a1,s7
10007078:	00000097          	auipc	ra,0x0
1000707c:	7a8080e7          	jalr	1960(ra) # 10007820 <core::str::count::do_count_chars>
10007080:	85aa                	mv	a1,a0
10007082:	8526                	mv	a0,s1
10007084:	00099863          	bnez	s3,10007094 <core::fmt::Formatter::pad+0xcc>
10007088:	a815                	j	100070bc <core::fmt::Formatter::pad+0xf4>
1000708a:	4b81                	li	s7,0
1000708c:	4601                	li	a2,0
1000708e:	8d91                	sub	a1,a1,a2
10007090:	02098663          	beqz	s3,100070bc <core::fmt::Formatter::pad+0xf4>
10007094:	4154                	lw	a3,4(a0)
10007096:	02d5f363          	bgeu	a1,a3,100070bc <core::fmt::Formatter::pad+0xf4>
1000709a:	01854603          	lbu	a2,24(a0)
1000709e:	ffd60713          	addi	a4,a2,-3
100070a2:	00173713          	seqz	a4,a4
100070a6:	177d                	addi	a4,a4,-1
100070a8:	8e79                	and	a2,a2,a4
100070aa:	40b68ab3          	sub	s5,a3,a1
100070ae:	ce05                	beqz	a2,100070e6 <core::fmt::Formatter::pad+0x11e>
100070b0:	4585                	li	a1,1
100070b2:	02b61563          	bne	a2,a1,100070dc <core::fmt::Formatter::pad+0x114>
100070b6:	8656                	mv	a2,s5
100070b8:	4a81                	li	s5,0
100070ba:	a035                	j	100070e6 <core::fmt::Formatter::pad+0x11e>
100070bc:	510c                	lw	a1,32(a0)
100070be:	4d48                	lw	a0,28(a0)
100070c0:	45dc                	lw	a5,12(a1)
100070c2:	85ca                	mv	a1,s2
100070c4:	865e                	mv	a2,s7
100070c6:	50b2                	lw	ra,44(sp)
100070c8:	5422                	lw	s0,40(sp)
100070ca:	5492                	lw	s1,36(sp)
100070cc:	5902                	lw	s2,32(sp)
100070ce:	49f2                	lw	s3,28(sp)
100070d0:	4a62                	lw	s4,24(sp)
100070d2:	4ad2                	lw	s5,20(sp)
100070d4:	4b42                	lw	s6,16(sp)
100070d6:	4bb2                	lw	s7,12(sp)
100070d8:	6145                	addi	sp,sp,48
100070da:	8782                	jr	a5
100070dc:	001ad613          	srli	a2,s5,0x1
100070e0:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc992b>
100070e2:	001ada93          	srli	s5,s5,0x1
100070e6:	01052983          	lw	s3,16(a0)
100070ea:	01c52a03          	lw	s4,28(a0)
100070ee:	02052b03          	lw	s6,32(a0)
100070f2:	00160493          	addi	s1,a2,1
100070f6:	14fd                	addi	s1,s1,-1
100070f8:	c881                	beqz	s1,10007108 <core::fmt::Formatter::pad+0x140>
100070fa:	010b2603          	lw	a2,16(s6)
100070fe:	8552                	mv	a0,s4
10007100:	85ce                	mv	a1,s3
10007102:	9602                	jalr	a2
10007104:	d96d                	beqz	a0,100070f6 <core::fmt::Formatter::pad+0x12e>
10007106:	a801                	j	10007116 <core::fmt::Formatter::pad+0x14e>
10007108:	00cb2683          	lw	a3,12(s6)
1000710c:	8552                	mv	a0,s4
1000710e:	85ca                	mv	a1,s2
10007110:	865e                	mv	a2,s7
10007112:	9682                	jalr	a3
10007114:	c119                	beqz	a0,1000711a <core::fmt::Formatter::pad+0x152>
10007116:	4505                	li	a0,1
10007118:	a025                	j	10007140 <core::fmt::Formatter::pad+0x178>
1000711a:	41500933          	neg	s2,s5
1000711e:	5bfd                	li	s7,-1
10007120:	54fd                	li	s1,-1
10007122:	00990533          	add	a0,s2,s1
10007126:	01750a63          	beq	a0,s7,1000713a <core::fmt::Formatter::pad+0x172>
1000712a:	010b2603          	lw	a2,16(s6)
1000712e:	8552                	mv	a0,s4
10007130:	85ce                	mv	a1,s3
10007132:	9602                	jalr	a2
10007134:	0485                	addi	s1,s1,1
10007136:	d575                	beqz	a0,10007122 <core::fmt::Formatter::pad+0x15a>
10007138:	a011                	j	1000713c <core::fmt::Formatter::pad+0x174>
1000713a:	84d6                	mv	s1,s5
1000713c:	0154b533          	sltu	a0,s1,s5
10007140:	50b2                	lw	ra,44(sp)
10007142:	5422                	lw	s0,40(sp)
10007144:	5492                	lw	s1,36(sp)
10007146:	5902                	lw	s2,32(sp)
10007148:	49f2                	lw	s3,28(sp)
1000714a:	4a62                	lw	s4,24(sp)
1000714c:	4ad2                	lw	s5,20(sp)
1000714e:	4b42                	lw	s6,16(sp)
10007150:	4bb2                	lw	s7,12(sp)
10007152:	6145                	addi	sp,sp,48
10007154:	8082                	ret

10007156 <core::fmt::Formatter::write_str>:
10007156:	1141                	addi	sp,sp,-16
10007158:	c606                	sw	ra,12(sp)
1000715a:	c422                	sw	s0,8(sp)
1000715c:	0800                	addi	s0,sp,16
1000715e:	5114                	lw	a3,32(a0)
10007160:	4d48                	lw	a0,28(a0)
10007162:	46dc                	lw	a5,12(a3)
10007164:	40b2                	lw	ra,12(sp)
10007166:	4422                	lw	s0,8(sp)
10007168:	0141                	addi	sp,sp,16
1000716a:	8782                	jr	a5

1000716c <core::fmt::Formatter::debug_struct_field2_finish>:
1000716c:	7139                	addi	sp,sp,-64
1000716e:	de06                	sw	ra,60(sp)
10007170:	dc22                	sw	s0,56(sp)
10007172:	da26                	sw	s1,52(sp)
10007174:	d84a                	sw	s2,48(sp)
10007176:	d64e                	sw	s3,44(sp)
10007178:	d452                	sw	s4,40(sp)
1000717a:	d256                	sw	s5,36(sp)
1000717c:	d05a                	sw	s6,32(sp)
1000717e:	ce5e                	sw	s7,28(sp)
10007180:	cc62                	sw	s8,24(sp)
10007182:	ca66                	sw	s9,20(sp)
10007184:	0080                	addi	s0,sp,64
10007186:	8946                	mv	s2,a7
10007188:	89c2                	mv	s3,a6
1000718a:	8a3e                	mv	s4,a5
1000718c:	8aba                	mv	s5,a4
1000718e:	8b36                	mv	s6,a3
10007190:	84aa                	mv	s1,a0
10007192:	4d48                	lw	a0,28(a0)
10007194:	5094                	lw	a3,32(s1)
10007196:	00042b83          	lw	s7,0(s0)
1000719a:	00442c03          	lw	s8,4(s0)
1000719e:	00842c83          	lw	s9,8(s0)
100071a2:	46d4                	lw	a3,12(a3)
100071a4:	9682                	jalr	a3
100071a6:	fc942623          	sw	s1,-52(s0)
100071aa:	fca40823          	sb	a0,-48(s0)
100071ae:	fc0408a3          	sb	zero,-47(s0)
100071b2:	fcc40513          	addi	a0,s0,-52
100071b6:	85da                	mv	a1,s6
100071b8:	8656                	mv	a2,s5
100071ba:	86d2                	mv	a3,s4
100071bc:	874e                	mv	a4,s3
100071be:	00000097          	auipc	ra,0x0
100071c2:	812080e7          	jalr	-2030(ra) # 100069d0 <core::fmt::builders::DebugStruct::field>
100071c6:	fcc40513          	addi	a0,s0,-52
100071ca:	85ca                	mv	a1,s2
100071cc:	865e                	mv	a2,s7
100071ce:	86e2                	mv	a3,s8
100071d0:	8766                	mv	a4,s9
100071d2:	fffff097          	auipc	ra,0xfffff
100071d6:	7fe080e7          	jalr	2046(ra) # 100069d0 <core::fmt::builders::DebugStruct::field>
100071da:	fd044583          	lbu	a1,-48(s0)
100071de:	fd144603          	lbu	a2,-47(s0)
100071e2:	00b66533          	or	a0,a2,a1
100071e6:	ca1d                	beqz	a2,1000721c <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100071e8:	8985                	andi	a1,a1,1
100071ea:	e98d                	bnez	a1,1000721c <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100071ec:	fcc42503          	lw	a0,-52(s0)
100071f0:	01454583          	lbu	a1,20(a0)
100071f4:	8991                	andi	a1,a1,4
100071f6:	e991                	bnez	a1,1000720a <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
100071f8:	510c                	lw	a1,32(a0)
100071fa:	4d48                	lw	a0,28(a0)
100071fc:	45d4                	lw	a3,12(a1)
100071fe:	1000a5b7          	lui	a1,0x1000a
10007202:	3cf58593          	addi	a1,a1,975 # 1000a3cf <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10007206:	4609                	li	a2,2
10007208:	a809                	j	1000721a <core::fmt::Formatter::debug_struct_field2_finish+0xae>
1000720a:	510c                	lw	a1,32(a0)
1000720c:	4d48                	lw	a0,28(a0)
1000720e:	45d4                	lw	a3,12(a1)
10007210:	1000a5b7          	lui	a1,0x1000a
10007214:	3ce58593          	addi	a1,a1,974 # 1000a3ce <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10007218:	4605                	li	a2,1
1000721a:	9682                	jalr	a3
1000721c:	8905                	andi	a0,a0,1
1000721e:	50f2                	lw	ra,60(sp)
10007220:	5462                	lw	s0,56(sp)
10007222:	54d2                	lw	s1,52(sp)
10007224:	5942                	lw	s2,48(sp)
10007226:	59b2                	lw	s3,44(sp)
10007228:	5a22                	lw	s4,40(sp)
1000722a:	5a92                	lw	s5,36(sp)
1000722c:	5b02                	lw	s6,32(sp)
1000722e:	4bf2                	lw	s7,28(sp)
10007230:	4c62                	lw	s8,24(sp)
10007232:	4cd2                	lw	s9,20(sp)
10007234:	6121                	addi	sp,sp,64
10007236:	8082                	ret

10007238 <core::fmt::Formatter::debug_struct_field3_finish>:
10007238:	715d                	addi	sp,sp,-80
1000723a:	c686                	sw	ra,76(sp)
1000723c:	c4a2                	sw	s0,72(sp)
1000723e:	c2a6                	sw	s1,68(sp)
10007240:	c0ca                	sw	s2,64(sp)
10007242:	de4e                	sw	s3,60(sp)
10007244:	dc52                	sw	s4,56(sp)
10007246:	da56                	sw	s5,52(sp)
10007248:	d85a                	sw	s6,48(sp)
1000724a:	d65e                	sw	s7,44(sp)
1000724c:	d462                	sw	s8,40(sp)
1000724e:	d266                	sw	s9,36(sp)
10007250:	d06a                	sw	s10,32(sp)
10007252:	ce6e                	sw	s11,28(sp)
10007254:	0880                	addi	s0,sp,80
10007256:	fd142023          	sw	a7,-64(s0)
1000725a:	89c2                	mv	s3,a6
1000725c:	8a3e                	mv	s4,a5
1000725e:	8aba                	mv	s5,a4
10007260:	8b36                	mv	s6,a3
10007262:	84aa                	mv	s1,a0
10007264:	4448                	lw	a0,12(s0)
10007266:	faa42e23          	sw	a0,-68(s0)
1000726a:	01042c03          	lw	s8,16(s0)
1000726e:	01442c83          	lw	s9,20(s0)
10007272:	01842d03          	lw	s10,24(s0)
10007276:	4cc8                	lw	a0,28(s1)
10007278:	5094                	lw	a3,32(s1)
1000727a:	00042d83          	lw	s11,0(s0)
1000727e:	00442903          	lw	s2,4(s0)
10007282:	00842b83          	lw	s7,8(s0)
10007286:	46d4                	lw	a3,12(a3)
10007288:	9682                	jalr	a3
1000728a:	fc942223          	sw	s1,-60(s0)
1000728e:	fca40423          	sb	a0,-56(s0)
10007292:	fc0404a3          	sb	zero,-55(s0)
10007296:	fc440513          	addi	a0,s0,-60
1000729a:	85da                	mv	a1,s6
1000729c:	8656                	mv	a2,s5
1000729e:	86d2                	mv	a3,s4
100072a0:	874e                	mv	a4,s3
100072a2:	fffff097          	auipc	ra,0xfffff
100072a6:	72e080e7          	jalr	1838(ra) # 100069d0 <core::fmt::builders::DebugStruct::field>
100072aa:	fc440513          	addi	a0,s0,-60
100072ae:	fc042583          	lw	a1,-64(s0)
100072b2:	866e                	mv	a2,s11
100072b4:	86ca                	mv	a3,s2
100072b6:	875e                	mv	a4,s7
100072b8:	fffff097          	auipc	ra,0xfffff
100072bc:	718080e7          	jalr	1816(ra) # 100069d0 <core::fmt::builders::DebugStruct::field>
100072c0:	fc440513          	addi	a0,s0,-60
100072c4:	fbc42583          	lw	a1,-68(s0)
100072c8:	8662                	mv	a2,s8
100072ca:	86e6                	mv	a3,s9
100072cc:	876a                	mv	a4,s10
100072ce:	fffff097          	auipc	ra,0xfffff
100072d2:	702080e7          	jalr	1794(ra) # 100069d0 <core::fmt::builders::DebugStruct::field>
100072d6:	fc844583          	lbu	a1,-56(s0)
100072da:	fc944603          	lbu	a2,-55(s0)
100072de:	00b66533          	or	a0,a2,a1
100072e2:	ca1d                	beqz	a2,10007318 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100072e4:	8985                	andi	a1,a1,1
100072e6:	e98d                	bnez	a1,10007318 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100072e8:	fc442503          	lw	a0,-60(s0)
100072ec:	01454583          	lbu	a1,20(a0)
100072f0:	8991                	andi	a1,a1,4
100072f2:	e991                	bnez	a1,10007306 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
100072f4:	510c                	lw	a1,32(a0)
100072f6:	4d48                	lw	a0,28(a0)
100072f8:	45d4                	lw	a3,12(a1)
100072fa:	1000a5b7          	lui	a1,0x1000a
100072fe:	3cf58593          	addi	a1,a1,975 # 1000a3cf <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
10007302:	4609                	li	a2,2
10007304:	a809                	j	10007316 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
10007306:	510c                	lw	a1,32(a0)
10007308:	4d48                	lw	a0,28(a0)
1000730a:	45d4                	lw	a3,12(a1)
1000730c:	1000a5b7          	lui	a1,0x1000a
10007310:	3ce58593          	addi	a1,a1,974 # 1000a3ce <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
10007314:	4605                	li	a2,1
10007316:	9682                	jalr	a3
10007318:	8905                	andi	a0,a0,1
1000731a:	40b6                	lw	ra,76(sp)
1000731c:	4426                	lw	s0,72(sp)
1000731e:	4496                	lw	s1,68(sp)
10007320:	4906                	lw	s2,64(sp)
10007322:	59f2                	lw	s3,60(sp)
10007324:	5a62                	lw	s4,56(sp)
10007326:	5ad2                	lw	s5,52(sp)
10007328:	5b42                	lw	s6,48(sp)
1000732a:	5bb2                	lw	s7,44(sp)
1000732c:	5c22                	lw	s8,40(sp)
1000732e:	5c92                	lw	s9,36(sp)
10007330:	5d02                	lw	s10,32(sp)
10007332:	4df2                	lw	s11,28(sp)
10007334:	6161                	addi	sp,sp,80
10007336:	8082                	ret

10007338 <core::fmt::Formatter::debug_tuple_field1_finish>:
10007338:	711d                	addi	sp,sp,-96
1000733a:	ce86                	sw	ra,92(sp)
1000733c:	cca2                	sw	s0,88(sp)
1000733e:	caa6                	sw	s1,84(sp)
10007340:	c8ca                	sw	s2,80(sp)
10007342:	c6ce                	sw	s3,76(sp)
10007344:	c4d2                	sw	s4,72(sp)
10007346:	c2d6                	sw	s5,68(sp)
10007348:	c0da                	sw	s6,64(sp)
1000734a:	de5e                	sw	s7,60(sp)
1000734c:	dc62                	sw	s8,56(sp)
1000734e:	1080                	addi	s0,sp,96
10007350:	8aba                	mv	s5,a4
10007352:	8a36                	mv	s4,a3
10007354:	8932                	mv	s2,a2
10007356:	8b2a                	mv	s6,a0
10007358:	02052b83          	lw	s7,32(a0)
1000735c:	01c52c03          	lw	s8,28(a0)
10007360:	00cba483          	lw	s1,12(s7)
10007364:	8562                	mv	a0,s8
10007366:	9482                	jalr	s1
10007368:	4985                	li	s3,1
1000736a:	cd11                	beqz	a0,10007386 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
1000736c:	854e                	mv	a0,s3
1000736e:	40f6                	lw	ra,92(sp)
10007370:	4466                	lw	s0,88(sp)
10007372:	44d6                	lw	s1,84(sp)
10007374:	4946                	lw	s2,80(sp)
10007376:	49b6                	lw	s3,76(sp)
10007378:	4a26                	lw	s4,72(sp)
1000737a:	4a96                	lw	s5,68(sp)
1000737c:	4b06                	lw	s6,64(sp)
1000737e:	5bf2                	lw	s7,60(sp)
10007380:	5c62                	lw	s8,56(sp)
10007382:	6125                	addi	sp,sp,96
10007384:	8082                	ret
10007386:	014b4503          	lbu	a0,20(s6)
1000738a:	8911                	andi	a0,a0,4
1000738c:	e10d                	bnez	a0,100073ae <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
1000738e:	1000a5b7          	lui	a1,0x1000a
10007392:	3d158593          	addi	a1,a1,977 # 1000a3d1 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
10007396:	4605                	li	a2,1
10007398:	4985                	li	s3,1
1000739a:	8562                	mv	a0,s8
1000739c:	9482                	jalr	s1
1000739e:	f579                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100073a0:	00caa603          	lw	a2,12(s5)
100073a4:	8552                	mv	a0,s4
100073a6:	85da                	mv	a1,s6
100073a8:	9602                	jalr	a2
100073aa:	f169                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100073ac:	a869                	j	10007446 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
100073ae:	1000a5b7          	lui	a1,0x1000a
100073b2:	3d258593          	addi	a1,a1,978 # 1000a3d2 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
100073b6:	4609                	li	a2,2
100073b8:	8562                	mv	a0,s8
100073ba:	9482                	jalr	s1
100073bc:	f945                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100073be:	4985                	li	s3,1
100073c0:	fb340813          	addi	a6,s0,-77
100073c4:	000b2583          	lw	a1,0(s6)
100073c8:	004b2603          	lw	a2,4(s6)
100073cc:	008b2683          	lw	a3,8(s6)
100073d0:	00cb2703          	lw	a4,12(s6)
100073d4:	010b2783          	lw	a5,16(s6)
100073d8:	014b2483          	lw	s1,20(s6)
100073dc:	018b2503          	lw	a0,24(s6)
100073e0:	fb842223          	sw	s8,-92(s0)
100073e4:	fb742423          	sw	s7,-88(s0)
100073e8:	fb042623          	sw	a6,-84(s0)
100073ec:	fa440813          	addi	a6,s0,-92
100073f0:	fab42a23          	sw	a1,-76(s0)
100073f4:	fac42c23          	sw	a2,-72(s0)
100073f8:	fad42e23          	sw	a3,-68(s0)
100073fc:	fce42023          	sw	a4,-64(s0)
10007400:	1000a5b7          	lui	a1,0x1000a
10007404:	3ac58593          	addi	a1,a1,940 # 1000a3ac <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10007408:	00caa603          	lw	a2,12(s5)
1000740c:	fb3409a3          	sb	s3,-77(s0)
10007410:	fcf42223          	sw	a5,-60(s0)
10007414:	fc942423          	sw	s1,-56(s0)
10007418:	fca42623          	sw	a0,-52(s0)
1000741c:	fd042823          	sw	a6,-48(s0)
10007420:	fcb42a23          	sw	a1,-44(s0)
10007424:	fb440593          	addi	a1,s0,-76
10007428:	8552                	mv	a0,s4
1000742a:	9602                	jalr	a2
1000742c:	f121                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000742e:	fd442583          	lw	a1,-44(s0)
10007432:	fd042503          	lw	a0,-48(s0)
10007436:	45d4                	lw	a3,12(a1)
10007438:	1000a5b7          	lui	a1,0x1000a
1000743c:	3cc58593          	addi	a1,a1,972 # 1000a3cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10007440:	4609                	li	a2,2
10007442:	9682                	jalr	a3
10007444:	f505                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10007446:	02091363          	bnez	s2,1000746c <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
1000744a:	014b4503          	lbu	a0,20(s6)
1000744e:	8911                	andi	a0,a0,4
10007450:	ed11                	bnez	a0,1000746c <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10007452:	020b2583          	lw	a1,32(s6)
10007456:	01cb2503          	lw	a0,28(s6)
1000745a:	45d4                	lw	a3,12(a1)
1000745c:	1000a5b7          	lui	a1,0x1000a
10007460:	3d458593          	addi	a1,a1,980 # 1000a3d4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
10007464:	4605                	li	a2,1
10007466:	4985                	li	s3,1
10007468:	9682                	jalr	a3
1000746a:	f109                	bnez	a0,1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000746c:	020b2583          	lw	a1,32(s6)
10007470:	01cb2503          	lw	a0,28(s6)
10007474:	45d4                	lw	a3,12(a1)
10007476:	1000a5b7          	lui	a1,0x1000a
1000747a:	2e458593          	addi	a1,a1,740 # 1000a2e4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
1000747e:	4605                	li	a2,1
10007480:	9682                	jalr	a3
10007482:	89aa                	mv	s3,a0
10007484:	b5e5                	j	1000736c <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

10007486 <<str as core::fmt::Debug>::fmt>:
10007486:	711d                	addi	sp,sp,-96
10007488:	ce86                	sw	ra,92(sp)
1000748a:	cca2                	sw	s0,88(sp)
1000748c:	caa6                	sw	s1,84(sp)
1000748e:	c8ca                	sw	s2,80(sp)
10007490:	c6ce                	sw	s3,76(sp)
10007492:	c4d2                	sw	s4,72(sp)
10007494:	c2d6                	sw	s5,68(sp)
10007496:	c0da                	sw	s6,64(sp)
10007498:	de5e                	sw	s7,60(sp)
1000749a:	dc62                	sw	s8,56(sp)
1000749c:	da66                	sw	s9,52(sp)
1000749e:	d86a                	sw	s10,48(sp)
100074a0:	d66e                	sw	s11,44(sp)
100074a2:	1080                	addi	s0,sp,96
100074a4:	8aae                	mv	s5,a1
100074a6:	5204                	lw	s1,32(a2)
100074a8:	01c62a03          	lw	s4,28(a2)
100074ac:	0104ac83          	lw	s9,16(s1)
100074b0:	8c2a                	mv	s8,a0
100074b2:	02200593          	li	a1,34
100074b6:	8552                	mv	a0,s4
100074b8:	9c82                	jalr	s9
100074ba:	4905                	li	s2,1
100074bc:	24051f63          	bnez	a0,1000771a <<str as core::fmt::Debug>::fmt+0x294>
100074c0:	200a8d63          	beqz	s5,100076da <<str as core::fmt::Debug>::fmt+0x254>
100074c4:	fa942823          	sw	s1,-80(s0)
100074c8:	4b81                	li	s7,0
100074ca:	4981                	li	s3,0
100074cc:	41500533          	neg	a0,s5
100074d0:	faa42423          	sw	a0,-88(s0)
100074d4:	fa100d93          	li	s11,-95
100074d8:	6541                	lui	a0,0x10
100074da:	02200b13          	li	s6,34
100074de:	0505                	addi	a0,a0,1 # 10001 <.Lline_table_start0+0x220>
100074e0:	faa42c23          	sw	a0,-72(s0)
100074e4:	05c00913          	li	s2,92
100074e8:	fb842a23          	sw	s8,-76(s0)
100074ec:	86d6                	mv	a3,s5
100074ee:	a819                	j	10007504 <<str as core::fmt::Debug>::fmt+0x7e>
100074f0:	4505                	li	a0,1
100074f2:	954e                	add	a0,a0,s3
100074f4:	fbc42583          	lw	a1,-68(s0)
100074f8:	418586b3          	sub	a3,a1,s8
100074fc:	01a509b3          	add	s3,a0,s10
10007500:	22068d63          	beqz	a3,1000773a <<str as core::fmt::Debug>::fmt+0x2b4>
10007504:	4d01                	li	s10,0
10007506:	00dc07b3          	add	a5,s8,a3
1000750a:	40d005b3          	neg	a1,a3
1000750e:	01ac0533          	add	a0,s8,s10
10007512:	00054603          	lbu	a2,0(a0)
10007516:	f8160713          	addi	a4,a2,-127
1000751a:	01b76b63          	bltu	a4,s11,10007530 <<str as core::fmt::Debug>::fmt+0xaa>
1000751e:	01660963          	beq	a2,s6,10007530 <<str as core::fmt::Debug>::fmt+0xaa>
10007522:	01260763          	beq	a2,s2,10007530 <<str as core::fmt::Debug>::fmt+0xaa>
10007526:	0d05                	addi	s10,s10,1
10007528:	01a58533          	add	a0,a1,s10
1000752c:	f16d                	bnez	a0,1000750e <<str as core::fmt::Debug>::fmt+0x88>
1000752e:	a249                	j	100076b0 <<str as core::fmt::Debug>::fmt+0x22a>
10007530:	faf42e23          	sw	a5,-68(s0)
10007534:	00050583          	lb	a1,0(a0)
10007538:	00150c13          	addi	s8,a0,1
1000753c:	0ff5f493          	zext.b	s1,a1
10007540:	0405df63          	bgez	a1,1000759e <<str as core::fmt::Debug>::fmt+0x118>
10007544:	000c4603          	lbu	a2,0(s8)
10007548:	01f4f593          	andi	a1,s1,31
1000754c:	00250c13          	addi	s8,a0,2
10007550:	03f67693          	andi	a3,a2,63
10007554:	0e000613          	li	a2,224
10007558:	02c4eb63          	bltu	s1,a2,1000758e <<str as core::fmt::Debug>::fmt+0x108>
1000755c:	000c4703          	lbu	a4,0(s8)
10007560:	00350613          	addi	a2,a0,3
10007564:	069a                	slli	a3,a3,0x6
10007566:	03f77713          	andi	a4,a4,63
1000756a:	8ed9                	or	a3,a3,a4
1000756c:	0f000713          	li	a4,240
10007570:	02e4e363          	bltu	s1,a4,10007596 <<str as core::fmt::Debug>::fmt+0x110>
10007574:	00450c13          	addi	s8,a0,4
10007578:	00064503          	lbu	a0,0(a2)
1000757c:	05f6                	slli	a1,a1,0x1d
1000757e:	81ad                	srli	a1,a1,0xb
10007580:	069a                	slli	a3,a3,0x6
10007582:	03f57513          	andi	a0,a0,63
10007586:	8d4d                	or	a0,a0,a1
10007588:	00a6e4b3          	or	s1,a3,a0
1000758c:	a809                	j	1000759e <<str as core::fmt::Debug>::fmt+0x118>
1000758e:	059a                	slli	a1,a1,0x6
10007590:	00d5e4b3          	or	s1,a1,a3
10007594:	a029                	j	1000759e <<str as core::fmt::Debug>::fmt+0x118>
10007596:	05b2                	slli	a1,a1,0xc
10007598:	00b6e4b3          	or	s1,a3,a1
1000759c:	8c32                	mv	s8,a2
1000759e:	fc040513          	addi	a0,s0,-64
100075a2:	85a6                	mv	a1,s1
100075a4:	fb842603          	lw	a2,-72(s0)
100075a8:	fffff097          	auipc	ra,0xfffff
100075ac:	c7e080e7          	jalr	-898(ra) # 10006226 <core::char::methods::<impl char>::escape_debug_ext>
100075b0:	fc044503          	lbu	a0,-64(s0)
100075b4:	08000593          	li	a1,128
100075b8:	0cb50e63          	beq	a0,a1,10007694 <<str as core::fmt::Debug>::fmt+0x20e>
100075bc:	fca44503          	lbu	a0,-54(s0)
100075c0:	fcb44583          	lbu	a1,-53(s0)
100075c4:	8d89                	sub	a1,a1,a0
100075c6:	0ff5f513          	zext.b	a0,a1
100075ca:	4585                	li	a1,1
100075cc:	0cb50463          	beq	a0,a1,10007694 <<str as core::fmt::Debug>::fmt+0x20e>
100075d0:	fb942623          	sw	s9,-84(s0)
100075d4:	01a986b3          	add	a3,s3,s10
100075d8:	1976e463          	bltu	a3,s7,10007760 <<str as core::fmt::Debug>::fmt+0x2da>
100075dc:	fb442583          	lw	a1,-76(s0)
100075e0:	95de                	add	a1,a1,s7
100075e2:	000b8d63          	beqz	s7,100075fc <<str as core::fmt::Debug>::fmt+0x176>
100075e6:	015bf963          	bgeu	s7,s5,100075f8 <<str as core::fmt::Debug>::fmt+0x172>
100075ea:	00058503          	lb	a0,0(a1)
100075ee:	fbf00613          	li	a2,-65
100075f2:	00a64563          	blt	a2,a0,100075fc <<str as core::fmt::Debug>::fmt+0x176>
100075f6:	a2ad                	j	10007760 <<str as core::fmt::Debug>::fmt+0x2da>
100075f8:	175b9463          	bne	s7,s5,10007760 <<str as core::fmt::Debug>::fmt+0x2da>
100075fc:	c29d                	beqz	a3,10007622 <<str as core::fmt::Debug>::fmt+0x19c>
100075fe:	0156fd63          	bgeu	a3,s5,10007618 <<str as core::fmt::Debug>::fmt+0x192>
10007602:	fb442503          	lw	a0,-76(s0)
10007606:	954e                	add	a0,a0,s3
10007608:	956a                	add	a0,a0,s10
1000760a:	00050503          	lb	a0,0(a0)
1000760e:	fbf00613          	li	a2,-65
10007612:	00a64863          	blt	a2,a0,10007622 <<str as core::fmt::Debug>::fmt+0x19c>
10007616:	a2a9                	j	10007760 <<str as core::fmt::Debug>::fmt+0x2da>
10007618:	fa842503          	lw	a0,-88(s0)
1000761c:	9536                	add	a0,a0,a3
1000761e:	14051163          	bnez	a0,10007760 <<str as core::fmt::Debug>::fmt+0x2da>
10007622:	fb042503          	lw	a0,-80(s0)
10007626:	00c52c83          	lw	s9,12(a0)
1000762a:	41798633          	sub	a2,s3,s7
1000762e:	966a                	add	a2,a2,s10
10007630:	8552                	mv	a0,s4
10007632:	9c82                	jalr	s9
10007634:	12051463          	bnez	a0,1000775c <<str as core::fmt::Debug>::fmt+0x2d6>
10007638:	fc044503          	lbu	a0,-64(s0)
1000763c:	08000593          	li	a1,128
10007640:	00b51a63          	bne	a0,a1,10007654 <<str as core::fmt::Debug>::fmt+0x1ce>
10007644:	fc442583          	lw	a1,-60(s0)
10007648:	8552                	mv	a0,s4
1000764a:	fac42603          	lw	a2,-84(s0)
1000764e:	9602                	jalr	a2
10007650:	cd09                	beqz	a0,1000766a <<str as core::fmt::Debug>::fmt+0x1e4>
10007652:	a229                	j	1000775c <<str as core::fmt::Debug>::fmt+0x2d6>
10007654:	fca44583          	lbu	a1,-54(s0)
10007658:	fcb44603          	lbu	a2,-53(s0)
1000765c:	8e0d                	sub	a2,a2,a1
1000765e:	fc040513          	addi	a0,s0,-64
10007662:	95aa                	add	a1,a1,a0
10007664:	8552                	mv	a0,s4
10007666:	9c82                	jalr	s9
10007668:	e975                	bnez	a0,1000775c <<str as core::fmt::Debug>::fmt+0x2d6>
1000766a:	08000513          	li	a0,128
1000766e:	00a4f463          	bgeu	s1,a0,10007676 <<str as core::fmt::Debug>::fmt+0x1f0>
10007672:	4b85                	li	s7,1
10007674:	a819                	j	1000768a <<str as core::fmt::Debug>::fmt+0x204>
10007676:	00b4d513          	srli	a0,s1,0xb
1000767a:	e119                	bnez	a0,10007680 <<str as core::fmt::Debug>::fmt+0x1fa>
1000767c:	4b89                	li	s7,2
1000767e:	a031                	j	1000768a <<str as core::fmt::Debug>::fmt+0x204>
10007680:	0104d513          	srli	a0,s1,0x10
10007684:	00a03bb3          	snez	s7,a0
10007688:	0b8d                	addi	s7,s7,3
1000768a:	01a98533          	add	a0,s3,s10
1000768e:	9baa                	add	s7,s7,a0
10007690:	fac42c83          	lw	s9,-84(s0)
10007694:	08000513          	li	a0,128
10007698:	e4a4ece3          	bltu	s1,a0,100074f0 <<str as core::fmt::Debug>::fmt+0x6a>
1000769c:	00b4d513          	srli	a0,s1,0xb
100076a0:	e119                	bnez	a0,100076a6 <<str as core::fmt::Debug>::fmt+0x220>
100076a2:	4509                	li	a0,2
100076a4:	b5b9                	j	100074f2 <<str as core::fmt::Debug>::fmt+0x6c>
100076a6:	80c1                	srli	s1,s1,0x10
100076a8:	00903533          	snez	a0,s1
100076ac:	050d                	addi	a0,a0,3
100076ae:	b591                	j	100074f2 <<str as core::fmt::Debug>::fmt+0x6c>
100076b0:	96ce                	add	a3,a3,s3
100076b2:	fb442c03          	lw	s8,-76(s0)
100076b6:	0976e863          	bltu	a3,s7,10007746 <<str as core::fmt::Debug>::fmt+0x2c0>
100076ba:	4905                	li	s2,1
100076bc:	fb042483          	lw	s1,-80(s0)
100076c0:	020b8263          	beqz	s7,100076e4 <<str as core::fmt::Debug>::fmt+0x25e>
100076c4:	015bfe63          	bgeu	s7,s5,100076e0 <<str as core::fmt::Debug>::fmt+0x25a>
100076c8:	017c0533          	add	a0,s8,s7
100076cc:	00050503          	lb	a0,0(a0)
100076d0:	fbf00593          	li	a1,-65
100076d4:	00a5c863          	blt	a1,a0,100076e4 <<str as core::fmt::Debug>::fmt+0x25e>
100076d8:	a0bd                	j	10007746 <<str as core::fmt::Debug>::fmt+0x2c0>
100076da:	4681                	li	a3,0
100076dc:	4b81                	li	s7,0
100076de:	a00d                	j	10007700 <<str as core::fmt::Debug>::fmt+0x27a>
100076e0:	075b9363          	bne	s7,s5,10007746 <<str as core::fmt::Debug>::fmt+0x2c0>
100076e4:	ce91                	beqz	a3,10007700 <<str as core::fmt::Debug>::fmt+0x27a>
100076e6:	0156fb63          	bgeu	a3,s5,100076fc <<str as core::fmt::Debug>::fmt+0x276>
100076ea:	00dc0533          	add	a0,s8,a3
100076ee:	00050503          	lb	a0,0(a0)
100076f2:	fbf00593          	li	a1,-65
100076f6:	00a5c563          	blt	a1,a0,10007700 <<str as core::fmt::Debug>::fmt+0x27a>
100076fa:	a0b1                	j	10007746 <<str as core::fmt::Debug>::fmt+0x2c0>
100076fc:	05569563          	bne	a3,s5,10007746 <<str as core::fmt::Debug>::fmt+0x2c0>
10007700:	44d8                	lw	a4,12(s1)
10007702:	41768633          	sub	a2,a3,s7
10007706:	017c05b3          	add	a1,s8,s7
1000770a:	8552                	mv	a0,s4
1000770c:	9702                	jalr	a4
1000770e:	e511                	bnez	a0,1000771a <<str as core::fmt::Debug>::fmt+0x294>
10007710:	02200593          	li	a1,34
10007714:	8552                	mv	a0,s4
10007716:	9c82                	jalr	s9
10007718:	892a                	mv	s2,a0
1000771a:	854a                	mv	a0,s2
1000771c:	40f6                	lw	ra,92(sp)
1000771e:	4466                	lw	s0,88(sp)
10007720:	44d6                	lw	s1,84(sp)
10007722:	4946                	lw	s2,80(sp)
10007724:	49b6                	lw	s3,76(sp)
10007726:	4a26                	lw	s4,72(sp)
10007728:	4a96                	lw	s5,68(sp)
1000772a:	4b06                	lw	s6,64(sp)
1000772c:	5bf2                	lw	s7,60(sp)
1000772e:	5c62                	lw	s8,56(sp)
10007730:	5cd2                	lw	s9,52(sp)
10007732:	5d42                	lw	s10,48(sp)
10007734:	5db2                	lw	s11,44(sp)
10007736:	6125                	addi	sp,sp,96
10007738:	8082                	ret
1000773a:	01a506b3          	add	a3,a0,s10
1000773e:	fb442c03          	lw	s8,-76(s0)
10007742:	f776fce3          	bgeu	a3,s7,100076ba <<str as core::fmt::Debug>::fmt+0x234>
10007746:	1000a737          	lui	a4,0x1000a
1000774a:	4cc70713          	addi	a4,a4,1228 # 1000a4cc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
1000774e:	8562                	mv	a0,s8
10007750:	85d6                	mv	a1,s5
10007752:	865e                	mv	a2,s7
10007754:	00000097          	auipc	ra,0x0
10007758:	260080e7          	jalr	608(ra) # 100079b4 <core::str::slice_error_fail>
1000775c:	4905                	li	s2,1
1000775e:	bf75                	j	1000771a <<str as core::fmt::Debug>::fmt+0x294>
10007760:	1000a737          	lui	a4,0x1000a
10007764:	4bc70713          	addi	a4,a4,1212 # 1000a4bc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
10007768:	fb442503          	lw	a0,-76(s0)
1000776c:	85d6                	mv	a1,s5
1000776e:	865e                	mv	a2,s7
10007770:	00000097          	auipc	ra,0x0
10007774:	244080e7          	jalr	580(ra) # 100079b4 <core::str::slice_error_fail>

10007778 <<char as core::fmt::Debug>::fmt>:
10007778:	7179                	addi	sp,sp,-48
1000777a:	d606                	sw	ra,44(sp)
1000777c:	d422                	sw	s0,40(sp)
1000777e:	d226                	sw	s1,36(sp)
10007780:	d04a                	sw	s2,32(sp)
10007782:	ce4e                	sw	s3,28(sp)
10007784:	cc52                	sw	s4,24(sp)
10007786:	1800                	addi	s0,sp,48
10007788:	0205aa03          	lw	s4,32(a1)
1000778c:	01c5a903          	lw	s2,28(a1)
10007790:	010a2983          	lw	s3,16(s4)
10007794:	84aa                	mv	s1,a0
10007796:	02700593          	li	a1,39
1000779a:	854a                	mv	a0,s2
1000779c:	9982                	jalr	s3
1000779e:	c119                	beqz	a0,100077a4 <<char as core::fmt::Debug>::fmt+0x2c>
100077a0:	4505                	li	a0,1
100077a2:	a0b9                	j	100077f0 <<char as core::fmt::Debug>::fmt+0x78>
100077a4:	408c                	lw	a1,0(s1)
100077a6:	fdc40513          	addi	a0,s0,-36
100077aa:	10100613          	li	a2,257
100077ae:	fdc40493          	addi	s1,s0,-36
100077b2:	fffff097          	auipc	ra,0xfffff
100077b6:	a74080e7          	jalr	-1420(ra) # 10006226 <core::char::methods::<impl char>::escape_debug_ext>
100077ba:	fdc44503          	lbu	a0,-36(s0)
100077be:	08000593          	li	a1,128
100077c2:	00b51863          	bne	a0,a1,100077d2 <<char as core::fmt::Debug>::fmt+0x5a>
100077c6:	fe042583          	lw	a1,-32(s0)
100077ca:	854a                	mv	a0,s2
100077cc:	9982                	jalr	s3
100077ce:	f969                	bnez	a0,100077a0 <<char as core::fmt::Debug>::fmt+0x28>
100077d0:	a821                	j	100077e8 <<char as core::fmt::Debug>::fmt+0x70>
100077d2:	fe644583          	lbu	a1,-26(s0)
100077d6:	fe744603          	lbu	a2,-25(s0)
100077da:	00ca2683          	lw	a3,12(s4)
100077de:	8e0d                	sub	a2,a2,a1
100077e0:	95a6                	add	a1,a1,s1
100077e2:	854a                	mv	a0,s2
100077e4:	9682                	jalr	a3
100077e6:	fd4d                	bnez	a0,100077a0 <<char as core::fmt::Debug>::fmt+0x28>
100077e8:	02700593          	li	a1,39
100077ec:	854a                	mv	a0,s2
100077ee:	9982                	jalr	s3
100077f0:	50b2                	lw	ra,44(sp)
100077f2:	5422                	lw	s0,40(sp)
100077f4:	5492                	lw	s1,36(sp)
100077f6:	5902                	lw	s2,32(sp)
100077f8:	49f2                	lw	s3,28(sp)
100077fa:	4a62                	lw	s4,24(sp)
100077fc:	6145                	addi	sp,sp,48
100077fe:	8082                	ret

10007800 <core::slice::index::slice_end_index_len_fail>:
10007800:	1141                	addi	sp,sp,-16
10007802:	c606                	sw	ra,12(sp)
10007804:	c422                	sw	s0,8(sp)
10007806:	0800                	addi	s0,sp,16
10007808:	00001097          	auipc	ra,0x1
1000780c:	bc2080e7          	jalr	-1086(ra) # 100083ca <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

10007810 <core::slice::index::slice_index_order_fail>:
10007810:	1141                	addi	sp,sp,-16
10007812:	c606                	sw	ra,12(sp)
10007814:	c422                	sw	s0,8(sp)
10007816:	0800                	addi	s0,sp,16
10007818:	00001097          	auipc	ra,0x1
1000781c:	c12080e7          	jalr	-1006(ra) # 1000842a <core::slice::index::slice_index_order_fail::do_panic::runtime>

10007820 <core::str::count::do_count_chars>:
10007820:	1141                	addi	sp,sp,-16
10007822:	c606                	sw	ra,12(sp)
10007824:	c422                	sw	s0,8(sp)
10007826:	c226                	sw	s1,4(sp)
10007828:	0800                	addi	s0,sp,16
1000782a:	862a                	mv	a2,a0
1000782c:	050d                	addi	a0,a0,3
1000782e:	9971                	andi	a0,a0,-4
10007830:	40c507b3          	sub	a5,a0,a2
10007834:	02f5f463          	bgeu	a1,a5,1000785c <core::str::count::do_count_chars+0x3c>
10007838:	4501                	li	a0,0
1000783a:	cd81                	beqz	a1,10007852 <core::str::count::do_count_chars+0x32>
1000783c:	95b2                	add	a1,a1,a2
1000783e:	00060683          	lb	a3,0(a2)
10007842:	0605                	addi	a2,a2,1
10007844:	fc06a693          	slti	a3,a3,-64
10007848:	0016c693          	xori	a3,a3,1
1000784c:	9536                	add	a0,a0,a3
1000784e:	feb618e3          	bne	a2,a1,1000783e <core::str::count::do_count_chars+0x1e>
10007852:	40b2                	lw	ra,12(sp)
10007854:	4422                	lw	s0,8(sp)
10007856:	4492                	lw	s1,4(sp)
10007858:	0141                	addi	sp,sp,16
1000785a:	8082                	ret
1000785c:	40f586b3          	sub	a3,a1,a5
10007860:	0026d293          	srli	t0,a3,0x2
10007864:	fc028ae3          	beqz	t0,10007838 <core::str::count::do_count_chars+0x18>
10007868:	97b2                	add	a5,a5,a2
1000786a:	0036f593          	andi	a1,a3,3
1000786e:	00c51463          	bne	a0,a2,10007876 <core::str::count::do_count_chars+0x56>
10007872:	4501                	li	a0,0
10007874:	a821                	j	1000788c <core::str::count::do_count_chars+0x6c>
10007876:	4501                	li	a0,0
10007878:	00060703          	lb	a4,0(a2)
1000787c:	0605                	addi	a2,a2,1
1000787e:	fc072713          	slti	a4,a4,-64
10007882:	00174713          	xori	a4,a4,1
10007886:	953a                	add	a0,a0,a4
10007888:	fef618e3          	bne	a2,a5,10007878 <core::str::count::do_count_chars+0x58>
1000788c:	4601                	li	a2,0
1000788e:	cd89                	beqz	a1,100078a8 <core::str::count::do_count_chars+0x88>
10007890:	9af1                	andi	a3,a3,-4
10007892:	96be                	add	a3,a3,a5
10007894:	00068703          	lb	a4,0(a3)
10007898:	15fd                	addi	a1,a1,-1
1000789a:	fc072713          	slti	a4,a4,-64
1000789e:	00174713          	xori	a4,a4,1
100078a2:	963a                	add	a2,a2,a4
100078a4:	0685                	addi	a3,a3,1
100078a6:	f5fd                	bnez	a1,10007894 <core::str::count::do_count_chars+0x74>
100078a8:	010105b7          	lui	a1,0x1010
100078ac:	00ff06b7          	lui	a3,0xff0
100078b0:	9532                	add	a0,a0,a2
100078b2:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
100078b6:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa9a29>
100078ba:	4811                	li	a6,4
100078bc:	a025                	j	100078e4 <core::str::count::do_count_chars+0xc4>
100078be:	005387b3          	add	a5,t2,t0
100078c2:	406e02b3          	sub	t0,t3,t1
100078c6:	00337593          	andi	a1,t1,3
100078ca:	011ff633          	and	a2,t6,a7
100078ce:	008fd693          	srli	a3,t6,0x8
100078d2:	0116f6b3          	and	a3,a3,a7
100078d6:	9636                	add	a2,a2,a3
100078d8:	01061693          	slli	a3,a2,0x10
100078dc:	9636                	add	a2,a2,a3
100078de:	8241                	srli	a2,a2,0x10
100078e0:	9532                	add	a0,a0,a2
100078e2:	edb5                	bnez	a1,1000795e <core::str::count::do_count_chars+0x13e>
100078e4:	f60287e3          	beqz	t0,10007852 <core::str::count::do_count_chars+0x32>
100078e8:	8e16                	mv	t3,t0
100078ea:	83be                	mv	t2,a5
100078ec:	0c000593          	li	a1,192
100078f0:	8316                	mv	t1,t0
100078f2:	00b2e463          	bltu	t0,a1,100078fa <core::str::count::do_count_chars+0xda>
100078f6:	0c000313          	li	t1,192
100078fa:	00231293          	slli	t0,t1,0x2
100078fe:	4f81                	li	t6,0
10007900:	fb0e6fe3          	bltu	t3,a6,100078be <core::str::count::do_count_chars+0x9e>
10007904:	3f02f593          	andi	a1,t0,1008
10007908:	00b38eb3          	add	t4,t2,a1
1000790c:	879e                	mv	a5,t2
1000790e:	4394                	lw	a3,0(a5)
10007910:	43cc                	lw	a1,4(a5)
10007912:	4790                	lw	a2,8(a5)
10007914:	47d8                	lw	a4,12(a5)
10007916:	fff6c493          	not	s1,a3
1000791a:	8299                	srli	a3,a3,0x6
1000791c:	809d                	srli	s1,s1,0x7
1000791e:	8ec5                	or	a3,a3,s1
10007920:	fff5c493          	not	s1,a1
10007924:	8199                	srli	a1,a1,0x6
10007926:	809d                	srli	s1,s1,0x7
10007928:	8dc5                	or	a1,a1,s1
1000792a:	fff64493          	not	s1,a2
1000792e:	8219                	srli	a2,a2,0x6
10007930:	809d                	srli	s1,s1,0x7
10007932:	8e45                	or	a2,a2,s1
10007934:	fff74493          	not	s1,a4
10007938:	8319                	srli	a4,a4,0x6
1000793a:	809d                	srli	s1,s1,0x7
1000793c:	8f45                	or	a4,a4,s1
1000793e:	01e6f6b3          	and	a3,a3,t5
10007942:	96fe                	add	a3,a3,t6
10007944:	01e5f5b3          	and	a1,a1,t5
10007948:	01e67633          	and	a2,a2,t5
1000794c:	01e77fb3          	and	t6,a4,t5
10007950:	95b2                	add	a1,a1,a2
10007952:	95b6                	add	a1,a1,a3
10007954:	07c1                	addi	a5,a5,16
10007956:	9fae                	add	t6,t6,a1
10007958:	fbd79be3          	bne	a5,t4,1000790e <core::str::count::do_count_chars+0xee>
1000795c:	b78d                	j	100078be <core::str::count::do_count_chars+0x9e>
1000795e:	4581                	li	a1,0
10007960:	0fc37613          	andi	a2,t1,252
10007964:	060a                	slli	a2,a2,0x2
10007966:	93b2                	add	t2,t2,a2
10007968:	0c0e3613          	sltiu	a2,t3,192
1000796c:	40c00633          	neg	a2,a2
10007970:	00ce7633          	and	a2,t3,a2
10007974:	8a0d                	andi	a2,a2,3
10007976:	00261693          	slli	a3,a2,0x2
1000797a:	0003a603          	lw	a2,0(t2)
1000797e:	0391                	addi	t2,t2,4
10007980:	fff64713          	not	a4,a2
10007984:	8219                	srli	a2,a2,0x6
10007986:	831d                	srli	a4,a4,0x7
10007988:	8e59                	or	a2,a2,a4
1000798a:	01e67633          	and	a2,a2,t5
1000798e:	16f1                	addi	a3,a3,-4
10007990:	95b2                	add	a1,a1,a2
10007992:	f6e5                	bnez	a3,1000797a <core::str::count::do_count_chars+0x15a>
10007994:	0115f633          	and	a2,a1,a7
10007998:	81a1                	srli	a1,a1,0x8
1000799a:	0115f5b3          	and	a1,a1,a7
1000799e:	95b2                	add	a1,a1,a2
100079a0:	01059613          	slli	a2,a1,0x10
100079a4:	95b2                	add	a1,a1,a2
100079a6:	81c1                	srli	a1,a1,0x10
100079a8:	952e                	add	a0,a0,a1
100079aa:	40b2                	lw	ra,12(sp)
100079ac:	4422                	lw	s0,8(sp)
100079ae:	4492                	lw	s1,4(sp)
100079b0:	0141                	addi	sp,sp,16
100079b2:	8082                	ret

100079b4 <core::str::slice_error_fail>:
100079b4:	1141                	addi	sp,sp,-16
100079b6:	c606                	sw	ra,12(sp)
100079b8:	c422                	sw	s0,8(sp)
100079ba:	0800                	addi	s0,sp,16
100079bc:	00000097          	auipc	ra,0x0
100079c0:	008080e7          	jalr	8(ra) # 100079c4 <core::str::slice_error_fail_rt>

100079c4 <core::str::slice_error_fail_rt>:
100079c4:	7159                	addi	sp,sp,-112
100079c6:	d686                	sw	ra,108(sp)
100079c8:	d4a2                	sw	s0,104(sp)
100079ca:	1880                	addi	s0,sp,112
100079cc:	f8c42823          	sw	a2,-112(s0)
100079d0:	10100793          	li	a5,257
100079d4:	f8d42a23          	sw	a3,-108(s0)
100079d8:	02f5e163          	bltu	a1,a5,100079fa <core::str::slice_error_fail_rt+0x36>
100079dc:	10050783          	lb	a5,256(a0)
100079e0:	fbf00813          	li	a6,-65
100079e4:	02f85763          	bge	a6,a5,10007a12 <core::str::slice_error_fail_rt+0x4e>
100079e8:	10000293          	li	t0,256
100079ec:	005507b3          	add	a5,a0,t0
100079f0:	00078783          	lb	a5,0(a5)
100079f4:	02f85b63          	bge	a6,a5,10007a2a <core::str::slice_error_fail_rt+0x66>
100079f8:	a8a9                	j	10007a52 <core::str::slice_error_fail_rt+0x8e>
100079fa:	4885                	li	a7,1
100079fc:	f8a42c23          	sw	a0,-104(s0)
10007a00:	f8b42e23          	sw	a1,-100(s0)
10007a04:	fb142023          	sw	a7,-96(s0)
10007a08:	fa042223          	sw	zero,-92(s0)
10007a0c:	06c5f263          	bgeu	a1,a2,10007a70 <core::str::slice_error_fail_rt+0xac>
10007a10:	a8e1                	j	10007ae8 <core::str::slice_error_fail_rt+0x124>
10007a12:	0ff50783          	lb	a5,255(a0)
10007a16:	02f85063          	bge	a6,a5,10007a36 <core::str::slice_error_fail_rt+0x72>
10007a1a:	0ff00293          	li	t0,255
10007a1e:	005507b3          	add	a5,a0,t0
10007a22:	00078783          	lb	a5,0(a5)
10007a26:	02f84663          	blt	a6,a5,10007a52 <core::str::slice_error_fail_rt+0x8e>
10007a2a:	4601                	li	a2,0
10007a2c:	8696                	mv	a3,t0
10007a2e:	00000097          	auipc	ra,0x0
10007a32:	f86080e7          	jalr	-122(ra) # 100079b4 <core::str::slice_error_fail>
10007a36:	0fe50783          	lb	a5,254(a0)
10007a3a:	fc07a793          	slti	a5,a5,-64
10007a3e:	0017c793          	xori	a5,a5,1
10007a42:	0fd78293          	addi	t0,a5,253
10007a46:	005507b3          	add	a5,a0,t0
10007a4a:	00078783          	lb	a5,0(a5)
10007a4e:	fcf85ee3          	bge	a6,a5,10007a2a <core::str::slice_error_fail_rt+0x66>
10007a52:	4815                	li	a6,5
10007a54:	1000a8b7          	lui	a7,0x1000a
10007a58:	4f788893          	addi	a7,a7,1271 # 1000a4f7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
10007a5c:	f8a42c23          	sw	a0,-104(s0)
10007a60:	f8542e23          	sw	t0,-100(s0)
10007a64:	fb142023          	sw	a7,-96(s0)
10007a68:	fb042223          	sw	a6,-92(s0)
10007a6c:	06c5ee63          	bltu	a1,a2,10007ae8 <core::str::slice_error_fail_rt+0x124>
10007a70:	06d5ec63          	bltu	a1,a3,10007ae8 <core::str::slice_error_fail_rt+0x124>
10007a74:	0ec6f163          	bgeu	a3,a2,10007b56 <core::str::slice_error_fail_rt+0x192>
10007a78:	f9040513          	addi	a0,s0,-112
10007a7c:	100085b7          	lui	a1,0x10008
10007a80:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10007a84:	f9440613          	addi	a2,s0,-108
10007a88:	f9840813          	addi	a6,s0,-104
10007a8c:	100087b7          	lui	a5,0x10008
10007a90:	3ac78793          	addi	a5,a5,940 # 100083ac <<&T as core::fmt::Display>::fmt>
10007a94:	fa040693          	addi	a3,s0,-96
10007a98:	1000a8b7          	lui	a7,0x1000a
10007a9c:	50c88893          	addi	a7,a7,1292 # 1000a50c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
10007aa0:	fca42823          	sw	a0,-48(s0)
10007aa4:	fcb42a23          	sw	a1,-44(s0)
10007aa8:	fcc42c23          	sw	a2,-40(s0)
10007aac:	fcb42e23          	sw	a1,-36(s0)
10007ab0:	4511                	li	a0,4
10007ab2:	fc042423          	sw	zero,-56(s0)
10007ab6:	ff042023          	sw	a6,-32(s0)
10007aba:	fef42223          	sw	a5,-28(s0)
10007abe:	fed42423          	sw	a3,-24(s0)
10007ac2:	fef42623          	sw	a5,-20(s0)
10007ac6:	fd040593          	addi	a1,s0,-48
10007aca:	fb142c23          	sw	a7,-72(s0)
10007ace:	faa42e23          	sw	a0,-68(s0)
10007ad2:	fcb42023          	sw	a1,-64(s0)
10007ad6:	fca42223          	sw	a0,-60(s0)
10007ada:	fb840513          	addi	a0,s0,-72
10007ade:	85ba                	mv	a1,a4
10007ae0:	fffff097          	auipc	ra,0xfffff
10007ae4:	ab0080e7          	jalr	-1360(ra) # 10006590 <core::panicking::panic_fmt>
10007ae8:	00c5e363          	bltu	a1,a2,10007aee <core::str::slice_error_fail_rt+0x12a>
10007aec:	8636                	mv	a2,a3
10007aee:	fac42823          	sw	a2,-80(s0)
10007af2:	fb040813          	addi	a6,s0,-80
10007af6:	100088b7          	lui	a7,0x10008
10007afa:	04e88893          	addi	a7,a7,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10007afe:	f9840613          	addi	a2,s0,-104
10007b02:	100086b7          	lui	a3,0x10008
10007b06:	3ac68693          	addi	a3,a3,940 # 100083ac <<&T as core::fmt::Display>::fmt>
10007b0a:	fa040793          	addi	a5,s0,-96
10007b0e:	1000a537          	lui	a0,0x1000a
10007b12:	5a450513          	addi	a0,a0,1444 # 1000a5a4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
10007b16:	458d                	li	a1,3
10007b18:	fc042423          	sw	zero,-56(s0)
10007b1c:	fd042823          	sw	a6,-48(s0)
10007b20:	fd142a23          	sw	a7,-44(s0)
10007b24:	fcc42c23          	sw	a2,-40(s0)
10007b28:	fcd42e23          	sw	a3,-36(s0)
10007b2c:	fef42023          	sw	a5,-32(s0)
10007b30:	fed42223          	sw	a3,-28(s0)
10007b34:	fd040613          	addi	a2,s0,-48
10007b38:	faa42c23          	sw	a0,-72(s0)
10007b3c:	fab42e23          	sw	a1,-68(s0)
10007b40:	fcc42023          	sw	a2,-64(s0)
10007b44:	fcb42223          	sw	a1,-60(s0)
10007b48:	fb840513          	addi	a0,s0,-72
10007b4c:	85ba                	mv	a1,a4
10007b4e:	fffff097          	auipc	ra,0xfffff
10007b52:	a42080e7          	jalr	-1470(ra) # 10006590 <core::panicking::panic_fmt>
10007b56:	ce19                	beqz	a2,10007b74 <core::str::slice_error_fail_rt+0x1b0>
10007b58:	00b67e63          	bgeu	a2,a1,10007b74 <core::str::slice_error_fail_rt+0x1b0>
10007b5c:	962a                	add	a2,a2,a0
10007b5e:	00060683          	lb	a3,0(a2)
10007b62:	fbf00793          	li	a5,-65
10007b66:	f9440613          	addi	a2,s0,-108
10007b6a:	00d7c463          	blt	a5,a3,10007b72 <core::str::slice_error_fail_rt+0x1ae>
10007b6e:	f9040613          	addi	a2,s0,-112
10007b72:	4214                	lw	a3,0(a2)
10007b74:	fad42423          	sw	a3,-88(s0)
10007b78:	862e                	mv	a2,a1
10007b7a:	02b6fa63          	bgeu	a3,a1,10007bae <core::str::slice_error_fail_rt+0x1ea>
10007b7e:	ffd68613          	addi	a2,a3,-3
10007b82:	00c6b7b3          	sltu	a5,a3,a2
10007b86:	17fd                	addi	a5,a5,-1
10007b88:	00c7f833          	and	a6,a5,a2
10007b8c:	00168793          	addi	a5,a3,1
10007b90:	1507ea63          	bltu	a5,a6,10007ce4 <core::str::slice_error_fail_rt+0x320>
10007b94:	41078633          	sub	a2,a5,a6
10007b98:	96aa                	add	a3,a3,a0
10007b9a:	fc000893          	li	a7,-64
10007b9e:	c619                	beqz	a2,10007bac <core::str::slice_error_fail_rt+0x1e8>
10007ba0:	00068783          	lb	a5,0(a3)
10007ba4:	167d                	addi	a2,a2,-1
10007ba6:	16fd                	addi	a3,a3,-1
10007ba8:	ff17cbe3          	blt	a5,a7,10007b9e <core::str::slice_error_fail_rt+0x1da>
10007bac:	9642                	add	a2,a2,a6
10007bae:	00c506b3          	add	a3,a0,a2
10007bb2:	ea01                	bnez	a2,10007bc2 <core::str::slice_error_fail_rt+0x1fe>
10007bb4:	02b61063          	bne	a2,a1,10007bd4 <core::str::slice_error_fail_rt+0x210>
10007bb8:	853a                	mv	a0,a4
10007bba:	fffff097          	auipc	ra,0xfffff
10007bbe:	9b8080e7          	jalr	-1608(ra) # 10006572 <core::option::unwrap_failed>
10007bc2:	02b67363          	bgeu	a2,a1,10007be8 <core::str::slice_error_fail_rt+0x224>
10007bc6:	00068803          	lb	a6,0(a3)
10007bca:	fbf00793          	li	a5,-65
10007bce:	ff07c3e3          	blt	a5,a6,10007bb4 <core::str::slice_error_fail_rt+0x1f0>
10007bd2:	a829                	j	10007bec <core::str::slice_error_fail_rt+0x228>
10007bd4:	00068583          	lb	a1,0(a3)
10007bd8:	0ff5f513          	zext.b	a0,a1
10007bdc:	0005cd63          	bltz	a1,10007bf6 <core::str::slice_error_fail_rt+0x232>
10007be0:	faa42623          	sw	a0,-84(s0)
10007be4:	4505                	li	a0,1
10007be6:	a061                	j	10007c6e <core::str::slice_error_fail_rt+0x2aa>
10007be8:	fcb606e3          	beq	a2,a1,10007bb4 <core::str::slice_error_fail_rt+0x1f0>
10007bec:	86ae                	mv	a3,a1
10007bee:	00000097          	auipc	ra,0x0
10007bf2:	dc6080e7          	jalr	-570(ra) # 100079b4 <core::str::slice_error_fail>
10007bf6:	0016c783          	lbu	a5,1(a3)
10007bfa:	01f57593          	andi	a1,a0,31
10007bfe:	0df00813          	li	a6,223
10007c02:	03f7f793          	andi	a5,a5,63
10007c06:	02a87c63          	bgeu	a6,a0,10007c3e <core::str::slice_error_fail_rt+0x27a>
10007c0a:	0026c803          	lbu	a6,2(a3)
10007c0e:	00679893          	slli	a7,a5,0x6
10007c12:	03f87793          	andi	a5,a6,63
10007c16:	0f000813          	li	a6,240
10007c1a:	00f8e7b3          	or	a5,a7,a5
10007c1e:	03056463          	bltu	a0,a6,10007c46 <core::str::slice_error_fail_rt+0x282>
10007c22:	0036c503          	lbu	a0,3(a3)
10007c26:	05f6                	slli	a1,a1,0x1d
10007c28:	079a                	slli	a5,a5,0x6
10007c2a:	81ad                	srli	a1,a1,0xb
10007c2c:	03f57513          	andi	a0,a0,63
10007c30:	8d5d                	or	a0,a0,a5
10007c32:	8d4d                	or	a0,a0,a1
10007c34:	001105b7          	lui	a1,0x110
10007c38:	f8b500e3          	beq	a0,a1,10007bb8 <core::str::slice_error_fail_rt+0x1f4>
10007c3c:	a801                	j	10007c4c <core::str::slice_error_fail_rt+0x288>
10007c3e:	00659513          	slli	a0,a1,0x6
10007c42:	8d5d                	or	a0,a0,a5
10007c44:	a021                	j	10007c4c <core::str::slice_error_fail_rt+0x288>
10007c46:	00c59513          	slli	a0,a1,0xc
10007c4a:	8d5d                	or	a0,a0,a5
10007c4c:	08000593          	li	a1,128
10007c50:	faa42623          	sw	a0,-84(s0)
10007c54:	00b57463          	bgeu	a0,a1,10007c5c <core::str::slice_error_fail_rt+0x298>
10007c58:	4505                	li	a0,1
10007c5a:	a811                	j	10007c6e <core::str::slice_error_fail_rt+0x2aa>
10007c5c:	00b55593          	srli	a1,a0,0xb
10007c60:	e199                	bnez	a1,10007c66 <core::str::slice_error_fail_rt+0x2a2>
10007c62:	4509                	li	a0,2
10007c64:	a029                	j	10007c6e <core::str::slice_error_fail_rt+0x2aa>
10007c66:	8141                	srli	a0,a0,0x10
10007c68:	00a03533          	snez	a0,a0
10007c6c:	050d                	addi	a0,a0,3
10007c6e:	9532                	add	a0,a0,a2
10007c70:	fa840813          	addi	a6,s0,-88
10007c74:	100083b7          	lui	t2,0x10008
10007c78:	04e38393          	addi	t2,t2,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10007c7c:	fac40e13          	addi	t3,s0,-84
10007c80:	100075b7          	lui	a1,0x10007
10007c84:	77858593          	addi	a1,a1,1912 # 10007778 <<char as core::fmt::Debug>::fmt>
10007c88:	fb040893          	addi	a7,s0,-80
10007c8c:	100062b7          	lui	t0,0x10006
10007c90:	08028293          	addi	t0,t0,128 # 10006080 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
10007c94:	f9840313          	addi	t1,s0,-104
10007c98:	100086b7          	lui	a3,0x10008
10007c9c:	3ac68693          	addi	a3,a3,940 # 100083ac <<&T as core::fmt::Display>::fmt>
10007ca0:	fa040793          	addi	a5,s0,-96
10007ca4:	fac42823          	sw	a2,-80(s0)
10007ca8:	faa42a23          	sw	a0,-76(s0)
10007cac:	1000a537          	lui	a0,0x1000a
10007cb0:	56450513          	addi	a0,a0,1380 # 1000a564 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
10007cb4:	fd042823          	sw	a6,-48(s0)
10007cb8:	fc742a23          	sw	t2,-44(s0)
10007cbc:	fdc42c23          	sw	t3,-40(s0)
10007cc0:	fcb42e23          	sw	a1,-36(s0)
10007cc4:	4595                	li	a1,5
10007cc6:	fc042423          	sw	zero,-56(s0)
10007cca:	ff142023          	sw	a7,-32(s0)
10007cce:	fe542223          	sw	t0,-28(s0)
10007cd2:	fe642423          	sw	t1,-24(s0)
10007cd6:	fed42623          	sw	a3,-20(s0)
10007cda:	fef42823          	sw	a5,-16(s0)
10007cde:	fed42a23          	sw	a3,-12(s0)
10007ce2:	bd89                	j	10007b34 <core::str::slice_error_fail_rt+0x170>
10007ce4:	1000a637          	lui	a2,0x1000a
10007ce8:	5bc60613          	addi	a2,a2,1468 # 1000a5bc <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
10007cec:	8542                	mv	a0,a6
10007cee:	85be                	mv	a1,a5
10007cf0:	00000097          	auipc	ra,0x0
10007cf4:	b20080e7          	jalr	-1248(ra) # 10007810 <core::slice::index::slice_index_order_fail>

10007cf8 <core::unicode::printable::check>:
10007cf8:	1141                	addi	sp,sp,-16
10007cfa:	c606                	sw	ra,12(sp)
10007cfc:	c422                	sw	s0,8(sp)
10007cfe:	0800                	addi	s0,sp,16
10007d00:	4281                	li	t0,0
10007d02:	00855313          	srli	t1,a0,0x8
10007d06:	0606                	slli	a2,a2,0x1
10007d08:	00c583b3          	add	t2,a1,a2
10007d0c:	0ff57e13          	zext.b	t3,a0
10007d10:	0005ce83          	lbu	t4,0(a1)
10007d14:	0015c603          	lbu	a2,1(a1)
10007d18:	0589                	addi	a1,a1,2
10007d1a:	00c288b3          	add	a7,t0,a2
10007d1e:	006e9f63          	bne	t4,t1,10007d3c <core::unicode::printable::check+0x44>
10007d22:	0658ed63          	bltu	a7,t0,10007d9c <core::unicode::printable::check+0xa4>
10007d26:	09176563          	bltu	a4,a7,10007db0 <core::unicode::printable::check+0xb8>
10007d2a:	92b6                	add	t0,t0,a3
10007d2c:	ca11                	beqz	a2,10007d40 <core::unicode::printable::check+0x48>
10007d2e:	0002ce83          	lbu	t4,0(t0)
10007d32:	0285                	addi	t0,t0,1
10007d34:	167d                	addi	a2,a2,-1
10007d36:	ffce9be3          	bne	t4,t3,10007d2c <core::unicode::printable::check+0x34>
10007d3a:	a899                	j	10007d90 <core::unicode::printable::check+0x98>
10007d3c:	01d36563          	bltu	t1,t4,10007d46 <core::unicode::printable::check+0x4e>
10007d40:	82c6                	mv	t0,a7
10007d42:	fc7597e3          	bne	a1,t2,10007d10 <core::unicode::printable::check+0x18>
10007d46:	983e                	add	a6,a6,a5
10007d48:	4585                	li	a1,1
10007d4a:	00078703          	lb	a4,0(a5)
10007d4e:	00178693          	addi	a3,a5,1
10007d52:	0ff77613          	zext.b	a2,a4
10007d56:	00074763          	bltz	a4,10007d64 <core::unicode::printable::check+0x6c>
10007d5a:	87b6                	mv	a5,a3
10007d5c:	8d11                	sub	a0,a0,a2
10007d5e:	00055f63          	bgez	a0,10007d7c <core::unicode::printable::check+0x84>
10007d62:	a00d                	j	10007d84 <core::unicode::printable::check+0x8c>
10007d64:	07068063          	beq	a3,a6,10007dc4 <core::unicode::printable::check+0xcc>
10007d68:	0017c683          	lbu	a3,1(a5)
10007d6c:	0789                	addi	a5,a5,2
10007d6e:	07f67613          	andi	a2,a2,127
10007d72:	0622                	slli	a2,a2,0x8
10007d74:	8e55                	or	a2,a2,a3
10007d76:	8d11                	sub	a0,a0,a2
10007d78:	00054663          	bltz	a0,10007d84 <core::unicode::printable::check+0x8c>
10007d7c:	0015c593          	xori	a1,a1,1
10007d80:	fd0795e3          	bne	a5,a6,10007d4a <core::unicode::printable::check+0x52>
10007d84:	0015f513          	andi	a0,a1,1
10007d88:	40b2                	lw	ra,12(sp)
10007d8a:	4422                	lw	s0,8(sp)
10007d8c:	0141                	addi	sp,sp,16
10007d8e:	8082                	ret
10007d90:	00107513          	andi	a0,zero,1
10007d94:	40b2                	lw	ra,12(sp)
10007d96:	4422                	lw	s0,8(sp)
10007d98:	0141                	addi	sp,sp,16
10007d9a:	8082                	ret
10007d9c:	1000a637          	lui	a2,0x1000a
10007da0:	60460613          	addi	a2,a2,1540 # 1000a604 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10007da4:	8516                	mv	a0,t0
10007da6:	85c6                	mv	a1,a7
10007da8:	00000097          	auipc	ra,0x0
10007dac:	a68080e7          	jalr	-1432(ra) # 10007810 <core::slice::index::slice_index_order_fail>
10007db0:	1000a637          	lui	a2,0x1000a
10007db4:	60460613          	addi	a2,a2,1540 # 1000a604 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
10007db8:	8546                	mv	a0,a7
10007dba:	85ba                	mv	a1,a4
10007dbc:	00000097          	auipc	ra,0x0
10007dc0:	a44080e7          	jalr	-1468(ra) # 10007800 <core::slice::index::slice_end_index_len_fail>
10007dc4:	1000a537          	lui	a0,0x1000a
10007dc8:	5f450513          	addi	a0,a0,1524 # 1000a5f4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
10007dcc:	ffffe097          	auipc	ra,0xffffe
10007dd0:	7a6080e7          	jalr	1958(ra) # 10006572 <core::option::unwrap_failed>

10007dd4 <core::unicode::printable::is_printable>:
10007dd4:	02000593          	li	a1,32
10007dd8:	00b57463          	bgeu	a0,a1,10007de0 <core::unicode::printable::is_printable+0xc>
10007ddc:	4501                	li	a0,0
10007dde:	8082                	ret
10007de0:	07f00593          	li	a1,127
10007de4:	00b57463          	bgeu	a0,a1,10007dec <core::unicode::printable::is_printable+0x18>
10007de8:	4505                	li	a0,1
10007dea:	8082                	ret
10007dec:	01055593          	srli	a1,a0,0x10
10007df0:	e98d                	bnez	a1,10007e22 <core::unicode::printable::is_printable+0x4e>
10007df2:	0542                	slli	a0,a0,0x10
10007df4:	1000b5b7          	lui	a1,0x1000b
10007df8:	92258593          	addi	a1,a1,-1758 # 1000a922 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
10007dfc:	1000b6b7          	lui	a3,0x1000b
10007e00:	97268693          	addi	a3,a3,-1678 # 1000a972 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
10007e04:	1000b7b7          	lui	a5,0x1000b
10007e08:	a9478793          	addi	a5,a5,-1388 # 1000aa94 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
10007e0c:	02800613          	li	a2,40
10007e10:	12200713          	li	a4,290
10007e14:	8141                	srli	a0,a0,0x10
10007e16:	12900813          	li	a6,297
10007e1a:	00000317          	auipc	t1,0x0
10007e1e:	ede30067          	jr	-290(t1) # 10007cf8 <core::unicode::printable::check>
10007e22:	01155593          	srli	a1,a0,0x11
10007e26:	e98d                	bnez	a1,10007e58 <core::unicode::printable::is_printable+0x84>
10007e28:	0542                	slli	a0,a0,0x10
10007e2a:	1000a5b7          	lui	a1,0x1000a
10007e2e:	61458593          	addi	a1,a1,1556 # 1000a614 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
10007e32:	1000a6b7          	lui	a3,0x1000a
10007e36:	66c68693          	addi	a3,a3,1644 # 1000a66c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
10007e3a:	1000a7b7          	lui	a5,0x1000a
10007e3e:	73c78793          	addi	a5,a5,1852 # 1000a73c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
10007e42:	02c00613          	li	a2,44
10007e46:	0d000713          	li	a4,208
10007e4a:	8141                	srli	a0,a0,0x10
10007e4c:	1e600813          	li	a6,486
10007e50:	00000317          	auipc	t1,0x0
10007e54:	ea830067          	jr	-344(t1) # 10007cf8 <core::unicode::printable::check>
10007e58:	1141                	addi	sp,sp,-16
10007e5a:	c606                	sw	ra,12(sp)
10007e5c:	c422                	sw	s0,8(sp)
10007e5e:	c226                	sw	s1,4(sp)
10007e60:	0800                	addi	s0,sp,16
10007e62:	00200837          	lui	a6,0x200
10007e66:	0002a8b7          	lui	a7,0x2a
10007e6a:	fffd52b7          	lui	t0,0xfffd5
10007e6e:	fffd3337          	lui	t1,0xfffd3
10007e72:	fffd1f37          	lui	t5,0xfffd1
10007e76:	fffd03b7          	lui	t2,0xfffd0
10007e7a:	fffcfe37          	lui	t3,0xfffcf
10007e7e:	fff20eb7          	lui	t4,0xfff20
10007e82:	000e0fb7          	lui	t6,0xe0
10007e86:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b990a>
10007e88:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xe4fd>
10007e8c:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xefed48c0>
10007e90:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xefed3150>
10007e94:	010577b3          	and	a5,a0,a6
10007e98:	00b7c8b3          	xor	a7,a5,a1
10007e9c:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xefed1410>
10007ea0:	800f0713          	addi	a4,t5,-2048
10007ea4:	93aa                	add	t2,t2,a0
10007ea6:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xefececb0>
10007eaa:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefe1ff00>
10007eae:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x99b1a>
10007eb2:	94aa                	add	s1,s1,a0
10007eb4:	0879                	addi	a6,a6,30
10007eb6:	92aa                	add	t0,t0,a0
10007eb8:	97aa                	add	a5,a5,a0
10007eba:	972a                	add	a4,a4,a0
10007ebc:	95aa                	add	a1,a1,a0
10007ebe:	96aa                	add	a3,a3,a0
10007ec0:	00c53333          	sltu	t1,a0,a2
10007ec4:	01057533          	and	a0,a0,a6
10007ec8:	767d                	lui	a2,0xfffff
10007eca:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xefeff65e>
10007ece:	00c73633          	sltu	a2,a4,a2
10007ed2:	fff52737          	lui	a4,0xfff52
10007ed6:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xefe522b0>
10007eda:	00e6b6b3          	sltu	a3,a3,a4
10007ede:	0002c737          	lui	a4,0x2c
10007ee2:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xf63b>
10007ee6:	8d39                	xor	a0,a0,a4
10007ee8:	ff22b713          	sltiu	a4,t0,-14
10007eec:	ff17b793          	sltiu	a5,a5,-15
10007ef0:	8f7d                	and	a4,a4,a5
10007ef2:	ffb5b593          	sltiu	a1,a1,-5
10007ef6:	8df5                	and	a1,a1,a3
10007ef8:	ffa4b693          	sltiu	a3,s1,-6
10007efc:	011037b3          	snez	a5,a7
10007f00:	8efd                	and	a3,a3,a5
10007f02:	8e79                	and	a2,a2,a4
10007f04:	00a03533          	snez	a0,a0
10007f08:	8d75                	and	a0,a0,a3
10007f0a:	a1e3b693          	sltiu	a3,t2,-1506
10007f0e:	8e75                	and	a2,a2,a3
10007f10:	8d71                	and	a0,a0,a2
10007f12:	0065f5b3          	and	a1,a1,t1
10007f16:	8d6d                	and	a0,a0,a1
10007f18:	40b2                	lw	ra,12(sp)
10007f1a:	4422                	lw	s0,8(sp)
10007f1c:	4492                	lw	s1,4(sp)
10007f1e:	0141                	addi	sp,sp,16
10007f20:	8082                	ret

10007f22 <core::alloc::layout::Layout::is_size_align_valid>:
10007f22:	1141                	addi	sp,sp,-16
10007f24:	c606                	sw	ra,12(sp)
10007f26:	c422                	sw	s0,8(sp)
10007f28:	0800                	addi	s0,sp,16
10007f2a:	fff58613          	addi	a2,a1,-1
10007f2e:	800006b7          	lui	a3,0x80000
10007f32:	8e8d                	sub	a3,a3,a1
10007f34:	8db1                	xor	a1,a1,a2
10007f36:	00b635b3          	sltu	a1,a2,a1
10007f3a:	00a6b533          	sltu	a0,a3,a0
10007f3e:	00154513          	xori	a0,a0,1
10007f42:	8d6d                	and	a0,a0,a1
10007f44:	40b2                	lw	ra,12(sp)
10007f46:	4422                	lw	s0,8(sp)
10007f48:	0141                	addi	sp,sp,16
10007f4a:	8082                	ret

10007f4c <core::panicking::panic_const::panic_const_div_by_zero>:
10007f4c:	1101                	addi	sp,sp,-32
10007f4e:	ce06                	sw	ra,28(sp)
10007f50:	cc22                	sw	s0,24(sp)
10007f52:	1000                	addi	s0,sp,32
10007f54:	85aa                	mv	a1,a0
10007f56:	1000b537          	lui	a0,0x1000b
10007f5a:	c2450513          	addi	a0,a0,-988 # 1000ac24 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
10007f5e:	4605                	li	a2,1
10007f60:	fe042823          	sw	zero,-16(s0)
10007f64:	4691                	li	a3,4
10007f66:	fea42023          	sw	a0,-32(s0)
10007f6a:	fec42223          	sw	a2,-28(s0)
10007f6e:	fed42423          	sw	a3,-24(s0)
10007f72:	fe042623          	sw	zero,-20(s0)
10007f76:	fe040513          	addi	a0,s0,-32
10007f7a:	ffffe097          	auipc	ra,0xffffe
10007f7e:	616080e7          	jalr	1558(ra) # 10006590 <core::panicking::panic_fmt>

10007f82 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
10007f82:	7175                	addi	sp,sp,-144
10007f84:	c706                	sw	ra,140(sp)
10007f86:	c522                	sw	s0,136(sp)
10007f88:	0900                	addi	s0,sp,144
10007f8a:	882e                	mv	a6,a1
10007f8c:	4781                	li	a5,0
10007f8e:	4108                	lw	a0,0(a0)
10007f90:	ff740593          	addi	a1,s0,-9
10007f94:	4629                	li	a2,10
10007f96:	a809                	j	10007fa8 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10007f98:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ff00057>
10007f9c:	8111                	srli	a0,a0,0x4
10007f9e:	00d58023          	sb	a3,0(a1)
10007fa2:	0785                	addi	a5,a5,1
10007fa4:	15fd                	addi	a1,a1,-1
10007fa6:	cd09                	beqz	a0,10007fc0 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
10007fa8:	00f57693          	andi	a3,a0,15
10007fac:	fec6f6e3          	bgeu	a3,a2,10007f98 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
10007fb0:	03068693          	addi	a3,a3,48
10007fb4:	8111                	srli	a0,a0,0x4
10007fb6:	00d58023          	sb	a3,0(a1)
10007fba:	0785                	addi	a5,a5,1
10007fbc:	15fd                	addi	a1,a1,-1
10007fbe:	f56d                	bnez	a0,10007fa8 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
10007fc0:	f7840513          	addi	a0,s0,-136
10007fc4:	8d1d                	sub	a0,a0,a5
10007fc6:	08050713          	addi	a4,a0,128
10007fca:	1000a637          	lui	a2,0x1000a
10007fce:	3d560613          	addi	a2,a2,981 # 1000a3d5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10007fd2:	4585                	li	a1,1
10007fd4:	4689                	li	a3,2
10007fd6:	8542                	mv	a0,a6
10007fd8:	fffff097          	auipc	ra,0xfffff
10007fdc:	d70080e7          	jalr	-656(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
10007fe0:	40ba                	lw	ra,140(sp)
10007fe2:	442a                	lw	s0,136(sp)
10007fe4:	6149                	addi	sp,sp,144
10007fe6:	8082                	ret

10007fe8 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
10007fe8:	7175                	addi	sp,sp,-144
10007fea:	c706                	sw	ra,140(sp)
10007fec:	c522                	sw	s0,136(sp)
10007fee:	0900                	addi	s0,sp,144
10007ff0:	882e                	mv	a6,a1
10007ff2:	4781                	li	a5,0
10007ff4:	4108                	lw	a0,0(a0)
10007ff6:	ff740593          	addi	a1,s0,-9
10007ffa:	4629                	li	a2,10
10007ffc:	a809                	j	1000800e <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
10007ffe:	03768693          	addi	a3,a3,55
10008002:	8111                	srli	a0,a0,0x4
10008004:	00d58023          	sb	a3,0(a1)
10008008:	0785                	addi	a5,a5,1
1000800a:	15fd                	addi	a1,a1,-1
1000800c:	cd09                	beqz	a0,10008026 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
1000800e:	00f57693          	andi	a3,a0,15
10008012:	fec6f6e3          	bgeu	a3,a2,10007ffe <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
10008016:	03068693          	addi	a3,a3,48
1000801a:	8111                	srli	a0,a0,0x4
1000801c:	00d58023          	sb	a3,0(a1)
10008020:	0785                	addi	a5,a5,1
10008022:	15fd                	addi	a1,a1,-1
10008024:	f56d                	bnez	a0,1000800e <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
10008026:	f7840513          	addi	a0,s0,-136
1000802a:	8d1d                	sub	a0,a0,a5
1000802c:	08050713          	addi	a4,a0,128
10008030:	1000a637          	lui	a2,0x1000a
10008034:	3d560613          	addi	a2,a2,981 # 1000a3d5 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
10008038:	4585                	li	a1,1
1000803a:	4689                	li	a3,2
1000803c:	8542                	mv	a0,a6
1000803e:	fffff097          	auipc	ra,0xfffff
10008042:	d0a080e7          	jalr	-758(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
10008046:	40ba                	lw	ra,140(sp)
10008048:	442a                	lw	s0,136(sp)
1000804a:	6149                	addi	sp,sp,144
1000804c:	8082                	ret

1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
1000804e:	1141                	addi	sp,sp,-16
10008050:	c606                	sw	ra,12(sp)
10008052:	c422                	sw	s0,8(sp)
10008054:	0800                	addi	s0,sp,16
10008056:	4108                	lw	a0,0(a0)
10008058:	862e                	mv	a2,a1
1000805a:	4585                	li	a1,1
1000805c:	40b2                	lw	ra,12(sp)
1000805e:	4422                	lw	s0,8(sp)
10008060:	0141                	addi	sp,sp,16
10008062:	00000317          	auipc	t1,0x0
10008066:	00830067          	jr	8(t1) # 1000806a <core::fmt::num::imp::<impl u32>::_fmt>

1000806a <core::fmt::num::imp::<impl u32>::_fmt>:
1000806a:	7139                	addi	sp,sp,-64
1000806c:	de06                	sw	ra,60(sp)
1000806e:	dc22                	sw	s0,56(sp)
10008070:	da26                	sw	s1,52(sp)
10008072:	d84a                	sw	s2,48(sp)
10008074:	d64e                	sw	s3,44(sp)
10008076:	d452                	sw	s4,40(sp)
10008078:	d256                	sw	s5,36(sp)
1000807a:	d05a                	sw	s6,32(sp)
1000807c:	ce5e                	sw	s7,28(sp)
1000807e:	cc62                	sw	s8,24(sp)
10008080:	ca66                	sw	s9,20(sp)
10008082:	0080                	addi	s0,sp,64
10008084:	8832                	mv	a6,a2
10008086:	3e800613          	li	a2,1000
1000808a:	1000aeb7          	lui	t4,0x1000a
1000808e:	3d7e8e93          	addi	t4,t4,983 # 1000a3d7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
10008092:	0ac56763          	bltu	a0,a2,10008140 <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
10008096:	4781                	li	a5,0
10008098:	fd040893          	addi	a7,s0,-48
1000809c:	fd340293          	addi	t0,s0,-45
100080a0:	fd240313          	addi	t1,s0,-46
100080a4:	fd140393          	addi	t2,s0,-47
100080a8:	d1b71637          	lui	a2,0xd1b71
100080ac:	6689                	lui	a3,0x2
100080ae:	6705                	lui	a4,0x1
100080b0:	06400e13          	li	t3,100
100080b4:	009894b7          	lui	s1,0x989
100080b8:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1a71759>
100080bc:	71068f93          	addi	t6,a3,1808 # 2710 <.Ldebug_abbrev0+0x94>
100080c0:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x1a4>
100080c4:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x942fa9>
100080c8:	8baa                	mv	s7,a0
100080ca:	8cde                	mv	s9,s7
100080cc:	03ebb6b3          	mulhu	a3,s7,t5
100080d0:	00f88a33          	add	s4,a7,a5
100080d4:	00f38ab3          	add	s5,t2,a5
100080d8:	00f30b33          	add	s6,t1,a5
100080dc:	00f28c33          	add	s8,t0,a5
100080e0:	00d6db93          	srli	s7,a3,0xd
100080e4:	03fb86b3          	mul	a3,s7,t6
100080e8:	40dc84b3          	sub	s1,s9,a3
100080ec:	01049693          	slli	a3,s1,0x10
100080f0:	82c9                	srli	a3,a3,0x12
100080f2:	032686b3          	mul	a3,a3,s2
100080f6:	0106d613          	srli	a2,a3,0x10
100080fa:	82c5                	srli	a3,a3,0x11
100080fc:	03c686b3          	mul	a3,a3,t3
10008100:	7fe67613          	andi	a2,a2,2046
10008104:	8c95                	sub	s1,s1,a3
10008106:	9676                	add	a2,a2,t4
10008108:	04c6                	slli	s1,s1,0x11
1000810a:	80c1                	srli	s1,s1,0x10
1000810c:	94f6                	add	s1,s1,t4
1000810e:	00064683          	lbu	a3,0(a2)
10008112:	00164603          	lbu	a2,1(a2)
10008116:	0004c703          	lbu	a4,0(s1)
1000811a:	0014c483          	lbu	s1,1(s1)
1000811e:	00da0023          	sb	a3,0(s4)
10008122:	00ca8023          	sb	a2,0(s5)
10008126:	00eb0023          	sb	a4,0(s6)
1000812a:	009c0023          	sb	s1,0(s8)
1000812e:	17f1                	addi	a5,a5,-4
10008130:	f999ede3          	bltu	s3,s9,100080ca <core::fmt::num::imp::<impl u32>::_fmt+0x60>
10008134:	00a78693          	addi	a3,a5,10
10008138:	4625                	li	a2,9
1000813a:	01766863          	bltu	a2,s7,1000814a <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
1000813e:	a0b9                	j	1000818c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
10008140:	46a9                	li	a3,10
10008142:	8baa                	mv	s7,a0
10008144:	4625                	li	a2,9
10008146:	04a67363          	bgeu	a2,a0,1000818c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
1000814a:	010b9613          	slli	a2,s7,0x10
1000814e:	6705                	lui	a4,0x1
10008150:	06400893          	li	a7,100
10008154:	fca40293          	addi	t0,s0,-54
10008158:	8249                	srli	a2,a2,0x12
1000815a:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x1a4>
1000815e:	00d284b3          	add	s1,t0,a3
10008162:	02e60633          	mul	a2,a2,a4
10008166:	8245                	srli	a2,a2,0x11
10008168:	03160733          	mul	a4,a2,a7
1000816c:	40eb8733          	sub	a4,s7,a4
10008170:	0746                	slli	a4,a4,0x11
10008172:	8341                	srli	a4,a4,0x10
10008174:	9776                	add	a4,a4,t4
10008176:	00074783          	lbu	a5,0(a4)
1000817a:	00174703          	lbu	a4,1(a4)
1000817e:	16f9                	addi	a3,a3,-2
10008180:	92b6                	add	t0,t0,a3
10008182:	00f28023          	sb	a5,0(t0)
10008186:	fee48fa3          	sb	a4,-1(s1)
1000818a:	8bb2                	mv	s7,a2
1000818c:	c119                	beqz	a0,10008192 <core::fmt::num::imp::<impl u32>::_fmt+0x128>
1000818e:	000b8e63          	beqz	s7,100081aa <core::fmt::num::imp::<impl u32>::_fmt+0x140>
10008192:	0b86                	slli	s7,s7,0x1
10008194:	01ebf513          	andi	a0,s7,30
10008198:	9576                	add	a0,a0,t4
1000819a:	00154503          	lbu	a0,1(a0)
1000819e:	16fd                	addi	a3,a3,-1
100081a0:	fca40613          	addi	a2,s0,-54
100081a4:	9636                	add	a2,a2,a3
100081a6:	00a60023          	sb	a0,0(a2)
100081aa:	47a9                	li	a5,10
100081ac:	fca40713          	addi	a4,s0,-54
100081b0:	8f95                	sub	a5,a5,a3
100081b2:	9736                	add	a4,a4,a3
100081b4:	4605                	li	a2,1
100081b6:	8542                	mv	a0,a6
100081b8:	4681                	li	a3,0
100081ba:	fffff097          	auipc	ra,0xfffff
100081be:	b8e080e7          	jalr	-1138(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
100081c2:	50f2                	lw	ra,60(sp)
100081c4:	5462                	lw	s0,56(sp)
100081c6:	54d2                	lw	s1,52(sp)
100081c8:	5942                	lw	s2,48(sp)
100081ca:	59b2                	lw	s3,44(sp)
100081cc:	5a22                	lw	s4,40(sp)
100081ce:	5a92                	lw	s5,36(sp)
100081d0:	5b02                	lw	s6,32(sp)
100081d2:	4bf2                	lw	s7,28(sp)
100081d4:	4c62                	lw	s8,24(sp)
100081d6:	4cd2                	lw	s9,20(sp)
100081d8:	6121                	addi	sp,sp,64
100081da:	8082                	ret

100081dc <core::fmt::num::imp::<impl core::fmt::Display for u64>::fmt>:
100081dc:	1141                	addi	sp,sp,-16
100081de:	c606                	sw	ra,12(sp)
100081e0:	c422                	sw	s0,8(sp)
100081e2:	0800                	addi	s0,sp,16
100081e4:	4114                	lw	a3,0(a0)
100081e6:	4158                	lw	a4,4(a0)
100081e8:	4605                	li	a2,1
100081ea:	87ae                	mv	a5,a1
100081ec:	8536                	mv	a0,a3
100081ee:	85ba                	mv	a1,a4
100081f0:	86be                	mv	a3,a5
100081f2:	40b2                	lw	ra,12(sp)
100081f4:	4422                	lw	s0,8(sp)
100081f6:	0141                	addi	sp,sp,16
100081f8:	00000317          	auipc	t1,0x0
100081fc:	00830067          	jr	8(t1) # 10008200 <core::fmt::num::imp::<impl u64>::_fmt>

10008200 <core::fmt::num::imp::<impl u64>::_fmt>:
10008200:	711d                	addi	sp,sp,-96
10008202:	ce86                	sw	ra,92(sp)
10008204:	cca2                	sw	s0,88(sp)
10008206:	caa6                	sw	s1,84(sp)
10008208:	c8ca                	sw	s2,80(sp)
1000820a:	c6ce                	sw	s3,76(sp)
1000820c:	c4d2                	sw	s4,72(sp)
1000820e:	c2d6                	sw	s5,68(sp)
10008210:	c0da                	sw	s6,64(sp)
10008212:	de5e                	sw	s7,60(sp)
10008214:	dc62                	sw	s8,56(sp)
10008216:	da66                	sw	s9,52(sp)
10008218:	d86a                	sw	s10,48(sp)
1000821a:	d66e                	sw	s11,44(sp)
1000821c:	1080                	addi	s0,sp,96
1000821e:	fad42a23          	sw	a3,-76(s0)
10008222:	fac42823          	sw	a2,-80(s0)
10008226:	8aaa                	mv	s5,a0
10008228:	3e853513          	sltiu	a0,a0,1000
1000822c:	0015b613          	seqz	a2,a1
10008230:	8d71                	and	a0,a0,a2
10008232:	1000ac37          	lui	s8,0x1000a
10008236:	3d7c0c13          	addi	s8,s8,983 # 1000a3d7 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
1000823a:	fab42623          	sw	a1,-84(s0)
1000823e:	14051363          	bnez	a0,10008384 <core::fmt::num::imp::<impl u64>::_fmt+0x184>
10008242:	4cd1                	li	s9,20
10008244:	fcb40d13          	addi	s10,s0,-53
10008248:	6509                	lui	a0,0x2
1000824a:	6685                	lui	a3,0x1
1000824c:	06400d93          	li	s11,100
10008250:	00989637          	lui	a2,0x989
10008254:	71050b13          	addi	s6,a0,1808 # 2710 <.Ldebug_abbrev0+0x94>
10008258:	47b68913          	addi	s2,a3,1147 # 147b <.Lline_table_start0+0x1a4>
1000825c:	67f60993          	addi	s3,a2,1663 # 98967f <.Lline_table_start0+0x942fa9>
10008260:	84d6                	mv	s1,s5
10008262:	8bae                	mv	s7,a1
10008264:	ffcc8a13          	addi	s4,s9,-4
10008268:	8526                	mv	a0,s1
1000826a:	85de                	mv	a1,s7
1000826c:	865a                	mv	a2,s6
1000826e:	4681                	li	a3,0
10008270:	00001097          	auipc	ra,0x1
10008274:	8c0080e7          	jalr	-1856(ra) # 10008b30 <__udivdi3>
10008278:	03650633          	mul	a2,a0,s6
1000827c:	9cea                	add	s9,s9,s10
1000827e:	0099b6b3          	sltu	a3,s3,s1
10008282:	01703733          	snez	a4,s7
10008286:	8c91                	sub	s1,s1,a2
10008288:	8ed9                	or	a3,a3,a4
1000828a:	01049613          	slli	a2,s1,0x10
1000828e:	8249                	srli	a2,a2,0x12
10008290:	03260633          	mul	a2,a2,s2
10008294:	01065713          	srli	a4,a2,0x10
10008298:	8245                	srli	a2,a2,0x11
1000829a:	03b60633          	mul	a2,a2,s11
1000829e:	7fe77713          	andi	a4,a4,2046
100082a2:	8c91                	sub	s1,s1,a2
100082a4:	9762                	add	a4,a4,s8
100082a6:	04c6                	slli	s1,s1,0x11
100082a8:	80c1                	srli	s1,s1,0x10
100082aa:	94e2                	add	s1,s1,s8
100082ac:	00074603          	lbu	a2,0(a4)
100082b0:	00174703          	lbu	a4,1(a4)
100082b4:	0004c783          	lbu	a5,0(s1)
100082b8:	0014c483          	lbu	s1,1(s1)
100082bc:	fecc84a3          	sb	a2,-23(s9)
100082c0:	feec8523          	sb	a4,-22(s9)
100082c4:	fefc85a3          	sb	a5,-21(s9)
100082c8:	fe9c8623          	sb	s1,-20(s9)
100082cc:	84aa                	mv	s1,a0
100082ce:	8bae                	mv	s7,a1
100082d0:	8cd2                	mv	s9,s4
100082d2:	fac9                	bnez	a3,10008264 <core::fmt::num::imp::<impl u64>::_fmt+0x64>
100082d4:	00a53613          	sltiu	a2,a0,10
100082d8:	0015b693          	seqz	a3,a1
100082dc:	8e75                	and	a2,a2,a3
100082de:	e231                	bnez	a2,10008322 <core::fmt::num::imp::<impl u64>::_fmt+0x122>
100082e0:	4581                	li	a1,0
100082e2:	01051613          	slli	a2,a0,0x10
100082e6:	6685                	lui	a3,0x1
100082e8:	06400713          	li	a4,100
100082ec:	fb840793          	addi	a5,s0,-72
100082f0:	8249                	srli	a2,a2,0x12
100082f2:	47b68693          	addi	a3,a3,1147 # 147b <.Lline_table_start0+0x1a4>
100082f6:	02d60633          	mul	a2,a2,a3
100082fa:	014786b3          	add	a3,a5,s4
100082fe:	8245                	srli	a2,a2,0x11
10008300:	02e60733          	mul	a4,a2,a4
10008304:	8d19                	sub	a0,a0,a4
10008306:	0546                	slli	a0,a0,0x11
10008308:	8141                	srli	a0,a0,0x10
1000830a:	9562                	add	a0,a0,s8
1000830c:	00054703          	lbu	a4,0(a0)
10008310:	00154503          	lbu	a0,1(a0)
10008314:	1a79                	addi	s4,s4,-2
10008316:	97d2                	add	a5,a5,s4
10008318:	00e78023          	sb	a4,0(a5)
1000831c:	fea68fa3          	sb	a0,-1(a3)
10008320:	8532                	mv	a0,a2
10008322:	fac42603          	lw	a2,-84(s0)
10008326:	00cae633          	or	a2,s5,a2
1000832a:	c219                	beqz	a2,10008330 <core::fmt::num::imp::<impl u64>::_fmt+0x130>
1000832c:	8dc9                	or	a1,a1,a0
1000832e:	cd81                	beqz	a1,10008346 <core::fmt::num::imp::<impl u64>::_fmt+0x146>
10008330:	0506                	slli	a0,a0,0x1
10008332:	8979                	andi	a0,a0,30
10008334:	9562                	add	a0,a0,s8
10008336:	00154503          	lbu	a0,1(a0)
1000833a:	1a7d                	addi	s4,s4,-1
1000833c:	fb840593          	addi	a1,s0,-72
10008340:	95d2                	add	a1,a1,s4
10008342:	00a58023          	sb	a0,0(a1)
10008346:	4551                	li	a0,20
10008348:	fb840713          	addi	a4,s0,-72
1000834c:	414507b3          	sub	a5,a0,s4
10008350:	9752                	add	a4,a4,s4
10008352:	4605                	li	a2,1
10008354:	fb442503          	lw	a0,-76(s0)
10008358:	fb042583          	lw	a1,-80(s0)
1000835c:	4681                	li	a3,0
1000835e:	fffff097          	auipc	ra,0xfffff
10008362:	9ea080e7          	jalr	-1558(ra) # 10006d48 <core::fmt::Formatter::pad_integral>
10008366:	40f6                	lw	ra,92(sp)
10008368:	4466                	lw	s0,88(sp)
1000836a:	44d6                	lw	s1,84(sp)
1000836c:	4946                	lw	s2,80(sp)
1000836e:	49b6                	lw	s3,76(sp)
10008370:	4a26                	lw	s4,72(sp)
10008372:	4a96                	lw	s5,68(sp)
10008374:	4b06                	lw	s6,64(sp)
10008376:	5bf2                	lw	s7,60(sp)
10008378:	5c62                	lw	s8,56(sp)
1000837a:	5cd2                	lw	s9,52(sp)
1000837c:	5d42                	lw	s10,48(sp)
1000837e:	5db2                	lw	s11,44(sp)
10008380:	6125                	addi	sp,sp,96
10008382:	8082                	ret
10008384:	4a51                	li	s4,20
10008386:	8556                	mv	a0,s5
10008388:	00aab613          	sltiu	a2,s5,10
1000838c:	0015b693          	seqz	a3,a1
10008390:	8e75                	and	a2,a2,a3
10008392:	d639                	beqz	a2,100082e0 <core::fmt::num::imp::<impl u64>::_fmt+0xe0>
10008394:	b779                	j	10008322 <core::fmt::num::imp::<impl u64>::_fmt+0x122>

10008396 <<&T as core::fmt::Debug>::fmt>:
10008396:	1141                	addi	sp,sp,-16
10008398:	c606                	sw	ra,12(sp)
1000839a:	c422                	sw	s0,8(sp)
1000839c:	0800                	addi	s0,sp,16
1000839e:	4150                	lw	a2,4(a0)
100083a0:	4108                	lw	a0,0(a0)
100083a2:	465c                	lw	a5,12(a2)
100083a4:	40b2                	lw	ra,12(sp)
100083a6:	4422                	lw	s0,8(sp)
100083a8:	0141                	addi	sp,sp,16
100083aa:	8782                	jr	a5

100083ac <<&T as core::fmt::Display>::fmt>:
100083ac:	1141                	addi	sp,sp,-16
100083ae:	c606                	sw	ra,12(sp)
100083b0:	c422                	sw	s0,8(sp)
100083b2:	0800                	addi	s0,sp,16
100083b4:	4114                	lw	a3,0(a0)
100083b6:	4150                	lw	a2,4(a0)
100083b8:	852e                	mv	a0,a1
100083ba:	85b6                	mv	a1,a3
100083bc:	40b2                	lw	ra,12(sp)
100083be:	4422                	lw	s0,8(sp)
100083c0:	0141                	addi	sp,sp,16
100083c2:	fffff317          	auipc	t1,0xfffff
100083c6:	c0630067          	jr	-1018(t1) # 10006fc8 <core::fmt::Formatter::pad>

100083ca <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
100083ca:	7139                	addi	sp,sp,-64
100083cc:	de06                	sw	ra,60(sp)
100083ce:	dc22                	sw	s0,56(sp)
100083d0:	0080                	addi	s0,sp,64
100083d2:	fca42423          	sw	a0,-56(s0)
100083d6:	fcb42623          	sw	a1,-52(s0)
100083da:	fc840513          	addi	a0,s0,-56
100083de:	100085b7          	lui	a1,0x10008
100083e2:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100083e6:	fcc40693          	addi	a3,s0,-52
100083ea:	1000b737          	lui	a4,0x1000b
100083ee:	c5070713          	addi	a4,a4,-944 # 1000ac50 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
100083f2:	4789                	li	a5,2
100083f4:	fe042023          	sw	zero,-32(s0)
100083f8:	fea42423          	sw	a0,-24(s0)
100083fc:	feb42623          	sw	a1,-20(s0)
10008400:	fed42823          	sw	a3,-16(s0)
10008404:	feb42a23          	sw	a1,-12(s0)
10008408:	fe840513          	addi	a0,s0,-24
1000840c:	fce42823          	sw	a4,-48(s0)
10008410:	fcf42a23          	sw	a5,-44(s0)
10008414:	fca42c23          	sw	a0,-40(s0)
10008418:	fcf42e23          	sw	a5,-36(s0)
1000841c:	fd040513          	addi	a0,s0,-48
10008420:	85b2                	mv	a1,a2
10008422:	ffffe097          	auipc	ra,0xffffe
10008426:	16e080e7          	jalr	366(ra) # 10006590 <core::panicking::panic_fmt>

1000842a <core::slice::index::slice_index_order_fail::do_panic::runtime>:
1000842a:	7139                	addi	sp,sp,-64
1000842c:	de06                	sw	ra,60(sp)
1000842e:	dc22                	sw	s0,56(sp)
10008430:	0080                	addi	s0,sp,64
10008432:	fca42423          	sw	a0,-56(s0)
10008436:	fcb42623          	sw	a1,-52(s0)
1000843a:	fc840513          	addi	a0,s0,-56
1000843e:	100085b7          	lui	a1,0x10008
10008442:	04e58593          	addi	a1,a1,78 # 1000804e <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008446:	fcc40693          	addi	a3,s0,-52
1000844a:	1000b737          	lui	a4,0x1000b
1000844e:	c8470713          	addi	a4,a4,-892 # 1000ac84 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
10008452:	4789                	li	a5,2
10008454:	fe042023          	sw	zero,-32(s0)
10008458:	fea42423          	sw	a0,-24(s0)
1000845c:	feb42623          	sw	a1,-20(s0)
10008460:	fed42823          	sw	a3,-16(s0)
10008464:	feb42a23          	sw	a1,-12(s0)
10008468:	fe840513          	addi	a0,s0,-24
1000846c:	fce42823          	sw	a4,-48(s0)
10008470:	fcf42a23          	sw	a5,-44(s0)
10008474:	fca42c23          	sw	a0,-40(s0)
10008478:	fcf42e23          	sw	a5,-36(s0)
1000847c:	fd040513          	addi	a0,s0,-48
10008480:	85b2                	mv	a1,a2
10008482:	ffffe097          	auipc	ra,0xffffe
10008486:	10e080e7          	jalr	270(ra) # 10006590 <core::panicking::panic_fmt>

1000848a <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
1000848a:	1141                	addi	sp,sp,-16
1000848c:	c606                	sw	ra,12(sp)
1000848e:	c422                	sw	s0,8(sp)
10008490:	0800                	addi	s0,sp,16
10008492:	6649                	lui	a2,0x12
10008494:	1000b5b7          	lui	a1,0x1000b
10008498:	c9458593          	addi	a1,a1,-876 # 1000ac94 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
1000849c:	82f60613          	addi	a2,a2,-2001 # 1182f <.Lline_table_start0+0x1a4e>
100084a0:	00c53633          	sltu	a2,a0,a2
100084a4:	167d                	addi	a2,a2,-1
100084a6:	8a45                	andi	a2,a2,17
100084a8:	00261693          	slli	a3,a2,0x2
100084ac:	96ae                	add	a3,a3,a1
100084ae:	5294                	lw	a3,32(a3)
100084b0:	00b51713          	slli	a4,a0,0xb
100084b4:	06ae                	slli	a3,a3,0xb
100084b6:	00d736b3          	sltu	a3,a4,a3
100084ba:	0016c693          	xori	a3,a3,1
100084be:	068e                	slli	a3,a3,0x3
100084c0:	8e55                	or	a2,a2,a3
100084c2:	00261693          	slli	a3,a2,0x2
100084c6:	96ae                	add	a3,a3,a1
100084c8:	4a94                	lw	a3,16(a3)
100084ca:	06ae                	slli	a3,a3,0xb
100084cc:	00d736b3          	sltu	a3,a4,a3
100084d0:	0016c693          	xori	a3,a3,1
100084d4:	068a                	slli	a3,a3,0x2
100084d6:	8e55                	or	a2,a2,a3
100084d8:	00261693          	slli	a3,a2,0x2
100084dc:	96ae                	add	a3,a3,a1
100084de:	4694                	lw	a3,8(a3)
100084e0:	06ae                	slli	a3,a3,0xb
100084e2:	00d736b3          	sltu	a3,a4,a3
100084e6:	0016c693          	xori	a3,a3,1
100084ea:	0686                	slli	a3,a3,0x1
100084ec:	8e55                	or	a2,a2,a3
100084ee:	00261693          	slli	a3,a2,0x2
100084f2:	96ae                	add	a3,a3,a1
100084f4:	42d4                	lw	a3,4(a3)
100084f6:	06ae                	slli	a3,a3,0xb
100084f8:	00d736b3          	sltu	a3,a4,a3
100084fc:	0016c693          	xori	a3,a3,1
10008500:	9636                	add	a2,a2,a3
10008502:	00261693          	slli	a3,a2,0x2
10008506:	96ae                	add	a3,a3,a1
10008508:	42d4                	lw	a3,4(a3)
1000850a:	06ae                	slli	a3,a3,0xb
1000850c:	00d736b3          	sltu	a3,a4,a3
10008510:	0016c693          	xori	a3,a3,1
10008514:	9636                	add	a2,a2,a3
10008516:	00261693          	slli	a3,a2,0x2
1000851a:	96ae                	add	a3,a3,a1
1000851c:	4294                	lw	a3,0(a3)
1000851e:	06ae                	slli	a3,a3,0xb
10008520:	00e6c7b3          	xor	a5,a3,a4
10008524:	00e6b6b3          	sltu	a3,a3,a4
10008528:	0017b713          	seqz	a4,a5
1000852c:	9636                	add	a2,a2,a3
1000852e:	00c706b3          	add	a3,a4,a2
10008532:	02100613          	li	a2,33
10008536:	08d66b63          	bltu	a2,a3,100085cc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
1000853a:	00269713          	slli	a4,a3,0x2
1000853e:	972e                	add	a4,a4,a1
10008540:	430c                	lw	a1,0(a4)
10008542:	0155d793          	srli	a5,a1,0x15
10008546:	00c69563          	bne	a3,a2,10008550 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
1000854a:	2ef00613          	li	a2,751
1000854e:	a021                	j	10008556 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
10008550:	4350                	lw	a2,4(a4)
10008552:	8255                	srli	a2,a2,0x15
10008554:	cab9                	beqz	a3,100085aa <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
10008556:	ffc72683          	lw	a3,-4(a4)
1000855a:	06ae                	slli	a3,a3,0xb
1000855c:	00b6d593          	srli	a1,a3,0xb
10008560:	fff7c693          	not	a3,a5
10008564:	96b2                	add	a3,a3,a2
10008566:	ce85                	beqz	a3,1000859e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10008568:	2ef00713          	li	a4,751
1000856c:	86be                	mv	a3,a5
1000856e:	00f76463          	bltu	a4,a5,10008576 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
10008572:	2ef00693          	li	a3,751
10008576:	4701                	li	a4,0
10008578:	8d0d                	sub	a0,a0,a1
1000857a:	167d                	addi	a2,a2,-1
1000857c:	1000b837          	lui	a6,0x1000b
10008580:	d1c80813          	addi	a6,a6,-740 # 1000ad1c <core::unicode::unicode_data::grapheme_extend::OFFSETS>
10008584:	02f68963          	beq	a3,a5,100085b6 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
10008588:	00f805b3          	add	a1,a6,a5
1000858c:	0005c583          	lbu	a1,0(a1)
10008590:	972e                	add	a4,a4,a1
10008592:	00e56663          	bltu	a0,a4,1000859e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
10008596:	0785                	addi	a5,a5,1
10008598:	fef616e3          	bne	a2,a5,10008584 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
1000859c:	87b2                	mv	a5,a2
1000859e:	0017f513          	andi	a0,a5,1
100085a2:	40b2                	lw	ra,12(sp)
100085a4:	4422                	lw	s0,8(sp)
100085a6:	0141                	addi	sp,sp,16
100085a8:	8082                	ret
100085aa:	4581                	li	a1,0
100085ac:	fff7c693          	not	a3,a5
100085b0:	96b2                	add	a3,a3,a2
100085b2:	fadd                	bnez	a3,10008568 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
100085b4:	b7ed                	j	1000859e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
100085b6:	1000b637          	lui	a2,0x1000b
100085ba:	bf860613          	addi	a2,a2,-1032 # 1000abf8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
100085be:	2ef00593          	li	a1,751
100085c2:	8536                	mv	a0,a3
100085c4:	ffffe097          	auipc	ra,0xffffe
100085c8:	0ba080e7          	jalr	186(ra) # 1000667e <core::panicking::panic_bounds_check>
100085cc:	1000b637          	lui	a2,0x1000b
100085d0:	be860613          	addi	a2,a2,-1048 # 1000abe8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
100085d4:	02200593          	li	a1,34
100085d8:	8536                	mv	a0,a3
100085da:	ffffe097          	auipc	ra,0xffffe
100085de:	0a4080e7          	jalr	164(ra) # 1000667e <core::panicking::panic_bounds_check>

100085e2 <__clzsi2>:
100085e2:	1141                	addi	sp,sp,-16
100085e4:	c606                	sw	ra,12(sp)
100085e6:	c422                	sw	s0,8(sp)
100085e8:	0800                	addi	s0,sp,16
100085ea:	01055793          	srli	a5,a0,0x10
100085ee:	00f035b3          	snez	a1,a5
100085f2:	0592                	slli	a1,a1,0x4
100085f4:	00b555b3          	srl	a1,a0,a1
100085f8:	1005b513          	sltiu	a0,a1,256
100085fc:	00154613          	xori	a2,a0,1
10008600:	157d                	addi	a0,a0,-1
10008602:	9961                	andi	a0,a0,-8
10008604:	060e                	slli	a2,a2,0x3
10008606:	00c5d633          	srl	a2,a1,a2
1000860a:	01063593          	sltiu	a1,a2,16
1000860e:	0015c693          	xori	a3,a1,1
10008612:	15fd                	addi	a1,a1,-1
10008614:	99f1                	andi	a1,a1,-4
10008616:	068a                	slli	a3,a3,0x2
10008618:	00d656b3          	srl	a3,a2,a3
1000861c:	0046b613          	sltiu	a2,a3,4
10008620:	00164713          	xori	a4,a2,1
10008624:	167d                	addi	a2,a2,-1
10008626:	9a79                	andi	a2,a2,-2
10008628:	0706                	slli	a4,a4,0x1
1000862a:	00e6d733          	srl	a4,a3,a4
1000862e:	00273693          	sltiu	a3,a4,2
10008632:	0016c693          	xori	a3,a3,1
10008636:	00d75733          	srl	a4,a4,a3
1000863a:	e781                	bnez	a5,10008642 <__clzsi2+0x60>
1000863c:	02000793          	li	a5,32
10008640:	a011                	j	10008644 <__clzsi2+0x62>
10008642:	47c1                	li	a5,16
10008644:	953e                	add	a0,a0,a5
10008646:	952e                	add	a0,a0,a1
10008648:	9532                	add	a0,a0,a2
1000864a:	8d15                	sub	a0,a0,a3
1000864c:	8d19                	sub	a0,a0,a4
1000864e:	40b2                	lw	ra,12(sp)
10008650:	4422                	lw	s0,8(sp)
10008652:	0141                	addi	sp,sp,16
10008654:	8082                	ret

10008656 <memcpy>:
10008656:	1141                	addi	sp,sp,-16
10008658:	c606                	sw	ra,12(sp)
1000865a:	c422                	sw	s0,8(sp)
1000865c:	0800                	addi	s0,sp,16
1000865e:	46c1                	li	a3,16
10008660:	06d66163          	bltu	a2,a3,100086c2 <memcpy+0x6c>
10008664:	40a006b3          	neg	a3,a0
10008668:	0036f813          	andi	a6,a3,3
1000866c:	01050333          	add	t1,a0,a6
10008670:	00657d63          	bgeu	a0,t1,1000868a <memcpy+0x34>
10008674:	87c2                	mv	a5,a6
10008676:	86aa                	mv	a3,a0
10008678:	872e                	mv	a4,a1
1000867a:	00074883          	lbu	a7,0(a4)
1000867e:	17fd                	addi	a5,a5,-1
10008680:	01168023          	sb	a7,0(a3)
10008684:	0685                	addi	a3,a3,1
10008686:	0705                	addi	a4,a4,1
10008688:	fbed                	bnez	a5,1000867a <memcpy+0x24>
1000868a:	95c2                	add	a1,a1,a6
1000868c:	410603b3          	sub	t2,a2,a6
10008690:	ffc3f793          	andi	a5,t2,-4
10008694:	0035f713          	andi	a4,a1,3
10008698:	00f306b3          	add	a3,t1,a5
1000869c:	e721                	bnez	a4,100086e4 <memcpy+0x8e>
1000869e:	00d37a63          	bgeu	t1,a3,100086b2 <memcpy+0x5c>
100086a2:	872e                	mv	a4,a1
100086a4:	4310                	lw	a2,0(a4)
100086a6:	00c32023          	sw	a2,0(t1)
100086aa:	0311                	addi	t1,t1,4
100086ac:	0711                	addi	a4,a4,4
100086ae:	fed36be3          	bltu	t1,a3,100086a4 <memcpy+0x4e>
100086b2:	95be                	add	a1,a1,a5
100086b4:	0033f613          	andi	a2,t2,3
100086b8:	00c68733          	add	a4,a3,a2
100086bc:	00e6e863          	bltu	a3,a4,100086cc <memcpy+0x76>
100086c0:	a831                	j	100086dc <memcpy+0x86>
100086c2:	86aa                	mv	a3,a0
100086c4:	00c50733          	add	a4,a0,a2
100086c8:	00e57a63          	bgeu	a0,a4,100086dc <memcpy+0x86>
100086cc:	0005c703          	lbu	a4,0(a1)
100086d0:	167d                	addi	a2,a2,-1
100086d2:	00e68023          	sb	a4,0(a3)
100086d6:	0685                	addi	a3,a3,1
100086d8:	0585                	addi	a1,a1,1
100086da:	fa6d                	bnez	a2,100086cc <memcpy+0x76>
100086dc:	40b2                	lw	ra,12(sp)
100086de:	4422                	lw	s0,8(sp)
100086e0:	0141                	addi	sp,sp,16
100086e2:	8082                	ret
100086e4:	fcd377e3          	bgeu	t1,a3,100086b2 <memcpy+0x5c>
100086e8:	00359613          	slli	a2,a1,0x3
100086ec:	ffc5f293          	andi	t0,a1,-4
100086f0:	01867813          	andi	a6,a2,24
100086f4:	0002a703          	lw	a4,0(t0)
100086f8:	40c00633          	neg	a2,a2
100086fc:	01867893          	andi	a7,a2,24
10008700:	0291                	addi	t0,t0,4
10008702:	0002a603          	lw	a2,0(t0)
10008706:	01075e33          	srl	t3,a4,a6
1000870a:	01161733          	sll	a4,a2,a7
1000870e:	01c76733          	or	a4,a4,t3
10008712:	00e32023          	sw	a4,0(t1)
10008716:	0311                	addi	t1,t1,4
10008718:	0291                	addi	t0,t0,4
1000871a:	8732                	mv	a4,a2
1000871c:	fed363e3          	bltu	t1,a3,10008702 <memcpy+0xac>
10008720:	bf49                	j	100086b2 <memcpy+0x5c>

10008722 <memset>:
10008722:	1141                	addi	sp,sp,-16
10008724:	c606                	sw	ra,12(sp)
10008726:	c422                	sw	s0,8(sp)
10008728:	0800                	addi	s0,sp,16
1000872a:	46c1                	li	a3,16
1000872c:	06d66263          	bltu	a2,a3,10008790 <memset+0x6e>
10008730:	40a006b3          	neg	a3,a0
10008734:	0036f813          	andi	a6,a3,3
10008738:	01050733          	add	a4,a0,a6
1000873c:	00e57963          	bgeu	a0,a4,1000874e <memset+0x2c>
10008740:	87c2                	mv	a5,a6
10008742:	86aa                	mv	a3,a0
10008744:	00b68023          	sb	a1,0(a3)
10008748:	17fd                	addi	a5,a5,-1
1000874a:	0685                	addi	a3,a3,1
1000874c:	ffe5                	bnez	a5,10008744 <memset+0x22>
1000874e:	41060633          	sub	a2,a2,a6
10008752:	ffc67693          	andi	a3,a2,-4
10008756:	96ba                	add	a3,a3,a4
10008758:	00d77e63          	bgeu	a4,a3,10008774 <memset+0x52>
1000875c:	0ff5f813          	zext.b	a6,a1
10008760:	010107b7          	lui	a5,0x1010
10008764:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc9a2b>
10008768:	02f807b3          	mul	a5,a6,a5
1000876c:	c31c                	sw	a5,0(a4)
1000876e:	0711                	addi	a4,a4,4
10008770:	fed76ee3          	bltu	a4,a3,1000876c <memset+0x4a>
10008774:	8a0d                	andi	a2,a2,3
10008776:	00c68733          	add	a4,a3,a2
1000877a:	00e6f763          	bgeu	a3,a4,10008788 <memset+0x66>
1000877e:	00b68023          	sb	a1,0(a3)
10008782:	167d                	addi	a2,a2,-1
10008784:	0685                	addi	a3,a3,1
10008786:	fe65                	bnez	a2,1000877e <memset+0x5c>
10008788:	40b2                	lw	ra,12(sp)
1000878a:	4422                	lw	s0,8(sp)
1000878c:	0141                	addi	sp,sp,16
1000878e:	8082                	ret
10008790:	86aa                	mv	a3,a0
10008792:	00c50733          	add	a4,a0,a2
10008796:	fee564e3          	bltu	a0,a4,1000877e <memset+0x5c>
1000879a:	b7fd                	j	10008788 <memset+0x66>

1000879c <compiler_builtins::int::specialized_div_rem::u64_div_rem>:
1000879c:	1141                	addi	sp,sp,-16
1000879e:	c606                	sw	ra,12(sp)
100087a0:	c422                	sw	s0,8(sp)
100087a2:	0800                	addi	s0,sp,16
100087a4:	ced9                	beqz	a3,10008842 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
100087a6:	ef51                	bnez	a4,10008842 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xa6>
100087a8:	18060863          	beqz	a2,10008938 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x19c>
100087ac:	18d67e63          	bgeu	a2,a3,10008948 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ac>
100087b0:	0106d893          	srli	a7,a3,0x10
100087b4:	00c8b7b3          	sltu	a5,a7,a2
100087b8:	0017c813          	xori	a6,a5,1
100087bc:	8336                	mv	t1,a3
100087be:	1ec8fb63          	bgeu	a7,a2,100089b4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x218>
100087c2:	0812                	slli	a6,a6,0x4
100087c4:	00835293          	srli	t0,t1,0x8
100087c8:	00c2b7b3          	sltu	a5,t0,a2
100087cc:	0017c893          	xori	a7,a5,1
100087d0:	1ec2fc63          	bgeu	t0,a2,100089c8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x22c>
100087d4:	00389793          	slli	a5,a7,0x3
100087d8:	00435893          	srli	a7,t1,0x4
100087dc:	0107e833          	or	a6,a5,a6
100087e0:	00c8b7b3          	sltu	a5,a7,a2
100087e4:	0017c293          	xori	t0,a5,1
100087e8:	1ec8fd63          	bgeu	a7,a2,100089e2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x246>
100087ec:	028a                	slli	t0,t0,0x2
100087ee:	00235893          	srli	a7,t1,0x2
100087f2:	00586833          	or	a6,a6,t0
100087f6:	00c8b7b3          	sltu	a5,a7,a2
100087fa:	0017c293          	xori	t0,a5,1
100087fe:	00c8e363          	bltu	a7,a2,10008804 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
10008802:	8346                	mv	t1,a7
10008804:	0286                	slli	t0,t0,0x1
10008806:	00135793          	srli	a5,t1,0x1
1000880a:	00c7b7b3          	sltu	a5,a5,a2
1000880e:	0017c793          	xori	a5,a5,1
10008812:	00f2e7b3          	or	a5,t0,a5
10008816:	00f86833          	or	a6,a6,a5
1000881a:	1e081163          	bnez	a6,100089fc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x260>
1000881e:	487d                	li	a6,31
10008820:	fe080313          	addi	t1,a6,-32
10008824:	010698b3          	sll	a7,a3,a6
10008828:	1e035463          	bgez	t1,10008a10 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x274>
1000882c:	010712b3          	sll	t0,a4,a6
10008830:	fff84793          	not	a5,a6
10008834:	0016d713          	srli	a4,a3,0x1
10008838:	00f75733          	srl	a4,a4,a5
1000883c:	00e2e3b3          	or	t2,t0,a4
10008840:	aac9                	j	10008a12 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x276>
10008842:	00e60763          	beq	a2,a4,10008850 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xb4>
10008846:	00e637b3          	sltu	a5,a2,a4
1000884a:	4281                	li	t0,0
1000884c:	c791                	beqz	a5,10008858 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xbc>
1000884e:	a0c5                	j	1000892e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
10008850:	00d5b7b3          	sltu	a5,a1,a3
10008854:	4281                	li	t0,0
10008856:	efe1                	bnez	a5,1000892e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
10008858:	ca79                	beqz	a2,1000892e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x192>
1000885a:	01065893          	srli	a7,a2,0x10
1000885e:	00e8b7b3          	sltu	a5,a7,a4
10008862:	0017c813          	xori	a6,a5,1
10008866:	8332                	mv	t1,a2
10008868:	10e8f163          	bgeu	a7,a4,1000896a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1ce>
1000886c:	0812                	slli	a6,a6,0x4
1000886e:	00835293          	srli	t0,t1,0x8
10008872:	00e2b7b3          	sltu	a5,t0,a4
10008876:	0017c893          	xori	a7,a5,1
1000887a:	10e2f263          	bgeu	t0,a4,1000897e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1e2>
1000887e:	00389793          	slli	a5,a7,0x3
10008882:	00435893          	srli	a7,t1,0x4
10008886:	0107e833          	or	a6,a5,a6
1000888a:	00e8b7b3          	sltu	a5,a7,a4
1000888e:	0017c293          	xori	t0,a5,1
10008892:	10e8f363          	bgeu	a7,a4,10008998 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x1fc>
10008896:	00229793          	slli	a5,t0,0x2
1000889a:	00235293          	srli	t0,t1,0x2
1000889e:	00f86833          	or	a6,a6,a5
100088a2:	00e2b7b3          	sltu	a5,t0,a4
100088a6:	0017c893          	xori	a7,a5,1
100088aa:	00e2e363          	bltu	t0,a4,100088b0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
100088ae:	8316                	mv	t1,t0
100088b0:	4281                	li	t0,0
100088b2:	0886                	slli	a7,a7,0x1
100088b4:	00135793          	srli	a5,t1,0x1
100088b8:	00e7b7b3          	sltu	a5,a5,a4
100088bc:	0017c793          	xori	a5,a5,1
100088c0:	00f8e8b3          	or	a7,a7,a5
100088c4:	0016d313          	srli	t1,a3,0x1
100088c8:	011868b3          	or	a7,a6,a7
100088cc:	01f8c793          	xori	a5,a7,31
100088d0:	00f35833          	srl	a6,t1,a5
100088d4:	011717b3          	sll	a5,a4,a7
100088d8:	0107e333          	or	t1,a5,a6
100088dc:	4785                	li	a5,1
100088de:	01179833          	sll	a6,a5,a7
100088e2:	011693b3          	sll	t2,a3,a7
100088e6:	a819                	j	100088fc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x160>
100088e8:	0013d893          	srli	a7,t2,0x1
100088ec:	01f31793          	slli	a5,t1,0x1f
100088f0:	00135313          	srli	t1,t1,0x1
100088f4:	00f8e3b3          	or	t2,a7,a5
100088f8:	00185813          	srli	a6,a6,0x1
100088fc:	0075b8b3          	sltu	a7,a1,t2
10008900:	406607b3          	sub	a5,a2,t1
10008904:	411788b3          	sub	a7,a5,a7
10008908:	fe08c0e3          	bltz	a7,100088e8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
1000890c:	407585b3          	sub	a1,a1,t2
10008910:	00e88863          	beq	a7,a4,10008920 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x184>
10008914:	00e8b633          	sltu	a2,a7,a4
10008918:	005862b3          	or	t0,a6,t0
1000891c:	c619                	beqz	a2,1000892a <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x18e>
1000891e:	a819                	j	10008934 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
10008920:	00d5b633          	sltu	a2,a1,a3
10008924:	005862b3          	or	t0,a6,t0
10008928:	e611                	bnez	a2,10008934 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x198>
1000892a:	8646                	mv	a2,a7
1000892c:	bf75                	j	100088e8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x14c>
1000892e:	8816                	mv	a6,t0
10008930:	88b2                	mv	a7,a2
10008932:	aa15                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10008934:	4801                	li	a6,0
10008936:	aa05                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10008938:	4801                	li	a6,0
1000893a:	4881                	li	a7,0
1000893c:	02d5d2b3          	divu	t0,a1,a3
10008940:	02d28633          	mul	a2,t0,a3
10008944:	8d91                	sub	a1,a1,a2
10008946:	a205                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10008948:	12d61a63          	bne	a2,a3,10008a7c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2e0>
1000894c:	4881                	li	a7,0
1000894e:	02c5d6b3          	divu	a3,a1,a2
10008952:	02c68633          	mul	a2,a3,a2
10008956:	00d03833          	snez	a6,a3
1000895a:	16fd                	addi	a3,a3,-1
1000895c:	8d91                	sub	a1,a1,a2
1000895e:	00168293          	addi	t0,a3,1
10008962:	0012b613          	seqz	a2,t0
10008966:	9832                	add	a6,a6,a2
10008968:	a8fd                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
1000896a:	8346                	mv	t1,a7
1000896c:	0812                	slli	a6,a6,0x4
1000896e:	0088d293          	srli	t0,a7,0x8
10008972:	00e2b7b3          	sltu	a5,t0,a4
10008976:	0017c893          	xori	a7,a5,1
1000897a:	f0e2e2e3          	bltu	t0,a4,1000887e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xe2>
1000897e:	8316                	mv	t1,t0
10008980:	00389793          	slli	a5,a7,0x3
10008984:	0042d893          	srli	a7,t0,0x4
10008988:	0107e833          	or	a6,a5,a6
1000898c:	00e8b7b3          	sltu	a5,a7,a4
10008990:	0017c293          	xori	t0,a5,1
10008994:	f0e8e1e3          	bltu	a7,a4,10008896 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0xfa>
10008998:	8346                	mv	t1,a7
1000899a:	00229793          	slli	a5,t0,0x2
1000899e:	0028d293          	srli	t0,a7,0x2
100089a2:	00f86833          	or	a6,a6,a5
100089a6:	00e2b7b3          	sltu	a5,t0,a4
100089aa:	0017c893          	xori	a7,a5,1
100089ae:	f0e2f0e3          	bgeu	t0,a4,100088ae <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x112>
100089b2:	bdfd                	j	100088b0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x114>
100089b4:	8346                	mv	t1,a7
100089b6:	0812                	slli	a6,a6,0x4
100089b8:	0088d293          	srli	t0,a7,0x8
100089bc:	00c2b7b3          	sltu	a5,t0,a2
100089c0:	0017c893          	xori	a7,a5,1
100089c4:	e0c2e8e3          	bltu	t0,a2,100087d4 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x38>
100089c8:	8316                	mv	t1,t0
100089ca:	00389793          	slli	a5,a7,0x3
100089ce:	0042d893          	srli	a7,t0,0x4
100089d2:	0107e833          	or	a6,a5,a6
100089d6:	00c8b7b3          	sltu	a5,a7,a2
100089da:	0017c293          	xori	t0,a5,1
100089de:	e0c8e7e3          	bltu	a7,a2,100087ec <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x50>
100089e2:	8346                	mv	t1,a7
100089e4:	028a                	slli	t0,t0,0x2
100089e6:	0028d893          	srli	a7,a7,0x2
100089ea:	00586833          	or	a6,a6,t0
100089ee:	00c8b7b3          	sltu	a5,a7,a2
100089f2:	0017c293          	xori	t0,a5,1
100089f6:	e0c8f6e3          	bgeu	a7,a2,10008802 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x66>
100089fa:	b529                	j	10008804 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x68>
100089fc:	02000793          	li	a5,32
10008a00:	41078833          	sub	a6,a5,a6
10008a04:	fe080313          	addi	t1,a6,-32
10008a08:	010698b3          	sll	a7,a3,a6
10008a0c:	e20340e3          	bltz	t1,1000882c <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x90>
10008a10:	83c6                	mv	t2,a7
10008a12:	4281                	li	t0,0
10008a14:	41f35713          	srai	a4,t1,0x1f
10008a18:	011778b3          	and	a7,a4,a7
10008a1c:	4785                	li	a5,1
10008a1e:	01079833          	sll	a6,a5,a6
10008a22:	a819                	j	10008a38 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x29c>
10008a24:	0018d713          	srli	a4,a7,0x1
10008a28:	01f39793          	slli	a5,t2,0x1f
10008a2c:	0013d393          	srli	t2,t2,0x1
10008a30:	00f768b3          	or	a7,a4,a5
10008a34:	00185813          	srli	a6,a6,0x1
10008a38:	0115b733          	sltu	a4,a1,a7
10008a3c:	407607b3          	sub	a5,a2,t2
10008a40:	8f99                	sub	a5,a5,a4
10008a42:	fe07c1e3          	bltz	a5,10008a24 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
10008a46:	411585b3          	sub	a1,a1,a7
10008a4a:	005862b3          	or	t0,a6,t0
10008a4e:	c399                	beqz	a5,10008a54 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2b8>
10008a50:	863e                	mv	a2,a5
10008a52:	bfc9                	j	10008a24 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x288>
10008a54:	4801                	li	a6,0
10008a56:	4881                	li	a7,0
10008a58:	02d5d633          	divu	a2,a1,a3
10008a5c:	02d606b3          	mul	a3,a2,a3
10008a60:	8d95                	sub	a1,a1,a3
10008a62:	005662b3          	or	t0,a2,t0
10008a66:	00552023          	sw	t0,0(a0)
10008a6a:	01052223          	sw	a6,4(a0)
10008a6e:	c50c                	sw	a1,8(a0)
10008a70:	01152623          	sw	a7,12(a0)
10008a74:	40b2                	lw	ra,12(sp)
10008a76:	4422                	lw	s0,8(sp)
10008a78:	0141                	addi	sp,sp,16
10008a7a:	8082                	ret
10008a7c:	0106d293          	srli	t0,a3,0x10
10008a80:	02d65833          	divu	a6,a2,a3
10008a84:	02d807b3          	mul	a5,a6,a3
10008a88:	40f608b3          	sub	a7,a2,a5
10008a8c:	02029e63          	bnez	t0,10008ac8 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x32c>
10008a90:	0105d613          	srli	a2,a1,0x10
10008a94:	08c2                	slli	a7,a7,0x10
10008a96:	05c2                	slli	a1,a1,0x10
10008a98:	00c8e733          	or	a4,a7,a2
10008a9c:	81c1                	srli	a1,a1,0x10
10008a9e:	02d75733          	divu	a4,a4,a3
10008aa2:	02d707b3          	mul	a5,a4,a3
10008aa6:	8e1d                	sub	a2,a2,a5
10008aa8:	01071793          	slli	a5,a4,0x10
10008aac:	8341                	srli	a4,a4,0x10
10008aae:	01076833          	or	a6,a4,a6
10008ab2:	0642                	slli	a2,a2,0x10
10008ab4:	8dd1                	or	a1,a1,a2
10008ab6:	02d5d633          	divu	a2,a1,a3
10008aba:	02d606b3          	mul	a3,a2,a3
10008abe:	8d95                	sub	a1,a1,a3
10008ac0:	00c7e2b3          	or	t0,a5,a2
10008ac4:	4881                	li	a7,0
10008ac6:	b745                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10008ac8:	00e88563          	beq	a7,a4,10008ad2 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x336>
10008acc:	00e8b633          	sltu	a2,a7,a4
10008ad0:	a019                	j	10008ad6 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x33a>
10008ad2:	00d5b633          	sltu	a2,a1,a3
10008ad6:	c219                	beqz	a2,10008adc <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x340>
10008ad8:	4281                	li	t0,0
10008ada:	b771                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>
10008adc:	4301                	li	t1,0
10008ade:	0016d613          	srli	a2,a3,0x1
10008ae2:	077e                	slli	a4,a4,0x1f
10008ae4:	01f69393          	slli	t2,a3,0x1f
10008ae8:	8f51                	or	a4,a4,a2
10008aea:	800002b7          	lui	t0,0x80000
10008aee:	a811                	j	10008b02 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x366>
10008af0:	0013d613          	srli	a2,t2,0x1
10008af4:	01f71793          	slli	a5,a4,0x1f
10008af8:	8305                	srli	a4,a4,0x1
10008afa:	00f663b3          	or	t2,a2,a5
10008afe:	0012d293          	srli	t0,t0,0x1
10008b02:	0075b7b3          	sltu	a5,a1,t2
10008b06:	40e88633          	sub	a2,a7,a4
10008b0a:	8e1d                	sub	a2,a2,a5
10008b0c:	fe0642e3          	bltz	a2,10008af0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
10008b10:	407585b3          	sub	a1,a1,t2
10008b14:	0062e333          	or	t1,t0,t1
10008b18:	c219                	beqz	a2,10008b1e <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x382>
10008b1a:	88b2                	mv	a7,a2
10008b1c:	bfd1                	j	10008af0 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x354>
10008b1e:	4881                	li	a7,0
10008b20:	02d5d633          	divu	a2,a1,a3
10008b24:	02d606b3          	mul	a3,a2,a3
10008b28:	8d95                	sub	a1,a1,a3
10008b2a:	006662b3          	or	t0,a2,t1
10008b2e:	bf25                	j	10008a66 <compiler_builtins::int::specialized_div_rem::u64_div_rem+0x2ca>

10008b30 <__udivdi3>:
10008b30:	1101                	addi	sp,sp,-32
10008b32:	ce06                	sw	ra,28(sp)
10008b34:	cc22                	sw	s0,24(sp)
10008b36:	1000                	addi	s0,sp,32
10008b38:	8736                	mv	a4,a3
10008b3a:	86b2                	mv	a3,a2
10008b3c:	862e                	mv	a2,a1
10008b3e:	85aa                	mv	a1,a0
10008b40:	fe840513          	addi	a0,s0,-24
10008b44:	00000097          	auipc	ra,0x0
10008b48:	c58080e7          	jalr	-936(ra) # 1000879c <compiler_builtins::int::specialized_div_rem::u64_div_rem>
10008b4c:	fe842503          	lw	a0,-24(s0)
10008b50:	fec42583          	lw	a1,-20(s0)
10008b54:	40f2                	lw	ra,28(sp)
10008b56:	4462                	lw	s0,24(sp)
10008b58:	6105                	addi	sp,sp,32
10008b5a:	8082                	ret

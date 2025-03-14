
./target/riscv32imac-unknown-none-elf/debug/shift-test:     file format elf32-littleriscv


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
1000008c:	0000f197          	auipc	gp,0xf
10000090:	77418193          	addi	gp,gp,1908 # 1000f800 <__global_pointer$>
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
100000f4:	0000f297          	auipc	t0,0xf
100000f8:	f0c28293          	addi	t0,t0,-244 # 1000f000 <xCriticalNesting>

100000fc <.Lpcrel_hi4>:
100000fc:	0000f517          	auipc	a0,0xf
10000100:	f2450513          	addi	a0,a0,-220 # 1000f020 <__rust_alloc_error_handler_should_panic>

10000104 <.Lpcrel_hi5>:
10000104:	0000f317          	auipc	t1,0xf
10000108:	efc30313          	addi	t1,t1,-260 # 1000f000 <xCriticalNesting>
1000010c:	00a2fc63          	bgeu	t0,a0,10000124 <.Lpcrel_hi6>
10000110:	00032383          	lw	t2,0(t1)
10000114:	00430313          	addi	t1,t1,4
10000118:	0072a023          	sw	t2,0(t0)
1000011c:	00428293          	addi	t0,t0,4
10000120:	fea2e8e3          	bltu	t0,a0,10000110 <.Lpcrel_hi5+0xc>

10000124 <.Lpcrel_hi6>:
10000124:	0000f297          	auipc	t0,0xf
10000128:	efc28293          	addi	t0,t0,-260 # 1000f020 <__rust_alloc_error_handler_should_panic>

1000012c <.Lpcrel_hi7>:
1000012c:	0001f397          	auipc	t2,0x1f
10000130:	cd438393          	addi	t2,t2,-812 # 1001ee00 <__ebss>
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
1000015c:	7820106f          	j	100018de <main>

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

10000188 <Breakpoint>:
10000188:	0000006f          	j	10000188 <Breakpoint>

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
10000234:	7179                	addi	sp,sp,-48
10000236:	d606                	sw	ra,44(sp)
10000238:	c62a                	sw	a0,12(sp)
1000023a:	ce2a                	sw	a0,28(sp)
1000023c:	00005097          	auipc	ra,0x5
10000240:	f8c080e7          	jalr	-116(ra) # 100051c8 <riscv::register::mcause::read>
10000244:	d02a                	sw	a0,32(sp)
10000246:	5502                	lw	a0,32(sp)
10000248:	cc2a                	sw	a0,24(sp)
1000024a:	0828                	addi	a0,sp,24
1000024c:	00005097          	auipc	ra,0x5
10000250:	030080e7          	jalr	48(ra) # 1000527c <riscv::register::mcause::Mcause::cause>
10000254:	c82a                	sw	a0,16(sp)
10000256:	ca2e                	sw	a1,20(sp)
10000258:	4542                	lw	a0,16(sp)
1000025a:	e909                	bnez	a0,1000026c <_start_trap_rust+0x38>
1000025c:	a009                	j	1000025e <_start_trap_rust+0x2a>
1000025e:	4552                	lw	a0,20(sp)
10000260:	d22a                	sw	a0,36(sp)
10000262:	00005097          	auipc	ra,0x5
10000266:	2f2080e7          	jalr	754(ra) # 10005554 <_dispatch_core_interrupt>
1000026a:	a809                	j	1000027c <_start_trap_rust+0x48>
1000026c:	4532                	lw	a0,12(sp)
1000026e:	45d2                	lw	a1,20(sp)
10000270:	d42e                	sw	a1,40(sp)
10000272:	00005097          	auipc	ra,0x5
10000276:	296080e7          	jalr	662(ra) # 10005508 <_dispatch_exception>
1000027a:	a009                	j	1000027c <_start_trap_rust+0x48>
1000027c:	50b2                	lw	ra,44(sp)
1000027e:	6145                	addi	sp,sp,48
10000280:	8082                	ret

10000282 <abort>:
10000282:	0000006f          	j	10000282 <abort>

10000286 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
10000286:	7139                	addi	sp,sp,-64
10000288:	ce2a                	sw	a0,28(sp)
1000028a:	d02e                	sw	a1,32(sp)
1000028c:	d232                	sw	a2,36(sp)
1000028e:	d436                	sw	a3,40(sp)
10000290:	872a                	mv	a4,a0
10000292:	c23a                	sw	a4,4(sp)
10000294:	d62a                	sw	a0,44(sp)
10000296:	852e                	mv	a0,a1
10000298:	c42a                	sw	a0,8(sp)
1000029a:	d82e                	sw	a1,48(sp)
1000029c:	02d605b3          	mul	a1,a2,a3
100002a0:	c62e                	sw	a1,12(sp)
100002a2:	02d63533          	mulhu	a0,a2,a3
100002a6:	00a03633          	snez	a2,a0
100002aa:	02c10ba3          	sb	a2,55(sp)
100002ae:	dc2e                	sw	a1,56(sp)
100002b0:	ed11                	bnez	a0,100002cc <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100002b2:	a009                	j	100002b4 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100002b4:	4512                	lw	a0,4(sp)
100002b6:	45a2                	lw	a1,8(sp)
100002b8:	4632                	lw	a2,12(sp)
100002ba:	ca32                	sw	a2,20(sp)
100002bc:	4605                	li	a2,1
100002be:	c832                	sw	a2,16(sp)
100002c0:	4652                	lw	a2,20(sp)
100002c2:	c032                	sw	a2,0(sp)
100002c4:	de32                	sw	a2,60(sp)
100002c6:	02b56263          	bltu	a0,a1,100002ea <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100002ca:	a819                	j	100002e0 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
100002cc:	1000b537          	lui	a0,0x1000b
100002d0:	d4450513          	addi	a0,a0,-700 # 1000ad44 <.Lanon.b39552b077f7364fae9ced32f847703e.0>
100002d4:	03d00593          	li	a1,61
100002d8:	00008097          	auipc	ra,0x8
100002dc:	63c080e7          	jalr	1596(ra) # 10008914 <core::panicking::panic_nounwind>
100002e0:	4512                	lw	a0,4(sp)
100002e2:	45a2                	lw	a1,8(sp)
100002e4:	8d0d                	sub	a0,a0,a1
100002e6:	cc2a                	sw	a0,24(sp)
100002e8:	a031                	j	100002f4 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100002ea:	4522                	lw	a0,8(sp)
100002ec:	4592                	lw	a1,4(sp)
100002ee:	8d0d                	sub	a0,a0,a1
100002f0:	cc2a                	sw	a0,24(sp)
100002f2:	a009                	j	100002f4 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
100002f4:	4582                	lw	a1,0(sp)
100002f6:	4562                	lw	a0,24(sp)
100002f8:	00b53533          	sltu	a0,a0,a1
100002fc:	00154513          	xori	a0,a0,1
10000300:	6121                	addi	sp,sp,64
10000302:	8082                	ret

10000304 <core::char::methods::encode_utf8_raw>:
10000304:	711d                	addi	sp,sp,-96
10000306:	ce86                	sw	ra,92(sp)
10000308:	c432                	sw	a2,8(sp)
1000030a:	c62e                	sw	a1,12(sp)
1000030c:	c82a                	sw	a0,16(sp)
1000030e:	cc2a                	sw	a0,24(sp)
10000310:	ce2e                	sw	a1,28(sp)
10000312:	d032                	sw	a2,32(sp)
10000314:	08000593          	li	a1,128
10000318:	00b56763          	bltu	a0,a1,10000326 <core::char::methods::encode_utf8_raw+0x22>
1000031c:	a009                	j	1000031e <core::char::methods::encode_utf8_raw+0x1a>
1000031e:	4542                	lw	a0,16(sp)
10000320:	812d                	srli	a0,a0,0xb
10000322:	cd01                	beqz	a0,1000033a <core::char::methods::encode_utf8_raw+0x36>
10000324:	a039                	j	10000332 <core::char::methods::encode_utf8_raw+0x2e>
10000326:	4522                	lw	a0,8(sp)
10000328:	4585                	li	a1,1
1000032a:	ca2e                	sw	a1,20(sp)
1000032c:	10051963          	bnez	a0,1000043e <core::char::methods::encode_utf8_raw+0x13a>
10000330:	a815                	j	10000364 <core::char::methods::encode_utf8_raw+0x60>
10000332:	4542                	lw	a0,16(sp)
10000334:	8141                	srli	a0,a0,0x10
10000336:	c105                	beqz	a0,10000356 <core::char::methods::encode_utf8_raw+0x52>
10000338:	a801                	j	10000348 <core::char::methods::encode_utf8_raw+0x44>
1000033a:	45a2                	lw	a1,8(sp)
1000033c:	4509                	li	a0,2
1000033e:	ca2a                	sw	a0,20(sp)
10000340:	4505                	li	a0,1
10000342:	0cb56a63          	bltu	a0,a1,10000416 <core::char::methods::encode_utf8_raw+0x112>
10000346:	a839                	j	10000364 <core::char::methods::encode_utf8_raw+0x60>
10000348:	45a2                	lw	a1,8(sp)
1000034a:	4511                	li	a0,4
1000034c:	ca2a                	sw	a0,20(sp)
1000034e:	450d                	li	a0,3
10000350:	02b56763          	bltu	a0,a1,1000037e <core::char::methods::encode_utf8_raw+0x7a>
10000354:	a801                	j	10000364 <core::char::methods::encode_utf8_raw+0x60>
10000356:	45a2                	lw	a1,8(sp)
10000358:	450d                	li	a0,3
1000035a:	ca2a                	sw	a0,20(sp)
1000035c:	4509                	li	a0,2
1000035e:	06b56e63          	bltu	a0,a1,100003da <core::char::methods::encode_utf8_raw+0xd6>
10000362:	a009                	j	10000364 <core::char::methods::encode_utf8_raw+0x60>
10000364:	4622                	lw	a2,8(sp)
10000366:	4542                	lw	a0,16(sp)
10000368:	45d2                	lw	a1,20(sp)
1000036a:	c4ae                	sw	a1,72(sp)
1000036c:	c6b2                	sw	a2,76(sp)
1000036e:	1000b6b7          	lui	a3,0x1000b
10000372:	df868693          	addi	a3,a3,-520 # 1000adf8 <.Lanon.0559f95ffb2c0c2f77288545886d7522.1>
10000376:	0000a097          	auipc	ra,0xa
1000037a:	1c6080e7          	jalr	454(ra) # 1000a53c <core::char::methods::encode_utf8_raw::do_panic::runtime>
1000037e:	45b2                	lw	a1,12(sp)
10000380:	4542                	lw	a0,16(sp)
10000382:	d22e                	sw	a1,36(sp)
10000384:	00158613          	addi	a2,a1,1
10000388:	d432                	sw	a2,40(sp)
1000038a:	00258613          	addi	a2,a1,2
1000038e:	d632                	sw	a2,44(sp)
10000390:	00358613          	addi	a2,a1,3
10000394:	d832                	sw	a2,48(sp)
10000396:	00b51613          	slli	a2,a0,0xb
1000039a:	8275                	srli	a2,a2,0x1d
1000039c:	0f060613          	addi	a2,a2,240
100003a0:	00c58023          	sb	a2,0(a1)
100003a4:	00e51613          	slli	a2,a0,0xe
100003a8:	8269                	srli	a2,a2,0x1a
100003aa:	08060613          	addi	a2,a2,128
100003ae:	00c580a3          	sb	a2,1(a1)
100003b2:	01451613          	slli	a2,a0,0x14
100003b6:	8269                	srli	a2,a2,0x1a
100003b8:	08060613          	addi	a2,a2,128
100003bc:	00c58123          	sb	a2,2(a1)
100003c0:	03f57513          	andi	a0,a0,63
100003c4:	08050513          	addi	a0,a0,128
100003c8:	00a581a3          	sb	a0,3(a1)
100003cc:	a009                	j	100003ce <core::char::methods::encode_utf8_raw+0xca>
100003ce:	4532                	lw	a0,12(sp)
100003d0:	caaa                	sw	a0,84(sp)
100003d2:	4552                	lw	a0,20(sp)
100003d4:	c22a                	sw	a0,4(sp)
100003d6:	ccaa                	sw	a0,88(sp)
100003d8:	a88d                	j	1000044a <core::char::methods::encode_utf8_raw+0x146>
100003da:	45b2                	lw	a1,12(sp)
100003dc:	4542                	lw	a0,16(sp)
100003de:	da2e                	sw	a1,52(sp)
100003e0:	00158613          	addi	a2,a1,1
100003e4:	dc32                	sw	a2,56(sp)
100003e6:	00258613          	addi	a2,a1,2
100003ea:	de32                	sw	a2,60(sp)
100003ec:	01051613          	slli	a2,a0,0x10
100003f0:	8271                	srli	a2,a2,0x1c
100003f2:	0e060613          	addi	a2,a2,224
100003f6:	00c58023          	sb	a2,0(a1)
100003fa:	01451613          	slli	a2,a0,0x14
100003fe:	8269                	srli	a2,a2,0x1a
10000400:	08060613          	addi	a2,a2,128
10000404:	00c580a3          	sb	a2,1(a1)
10000408:	03f57513          	andi	a0,a0,63
1000040c:	08050513          	addi	a0,a0,128
10000410:	00a58123          	sb	a0,2(a1)
10000414:	bf6d                	j	100003ce <core::char::methods::encode_utf8_raw+0xca>
10000416:	45b2                	lw	a1,12(sp)
10000418:	4542                	lw	a0,16(sp)
1000041a:	c0ae                	sw	a1,64(sp)
1000041c:	00158613          	addi	a2,a1,1
10000420:	c2b2                	sw	a2,68(sp)
10000422:	01551613          	slli	a2,a0,0x15
10000426:	826d                	srli	a2,a2,0x1b
10000428:	0c060613          	addi	a2,a2,192
1000042c:	00c58023          	sb	a2,0(a1)
10000430:	03f57513          	andi	a0,a0,63
10000434:	08050513          	addi	a0,a0,128
10000438:	00a580a3          	sb	a0,1(a1)
1000043c:	bf49                	j	100003ce <core::char::methods::encode_utf8_raw+0xca>
1000043e:	4542                	lw	a0,16(sp)
10000440:	45b2                	lw	a1,12(sp)
10000442:	c8ae                	sw	a1,80(sp)
10000444:	00a58023          	sb	a0,0(a1)
10000448:	b759                	j	100003ce <core::char::methods::encode_utf8_raw+0xca>
1000044a:	4692                	lw	a3,4(sp)
1000044c:	4532                	lw	a0,12(sp)
1000044e:	4605                	li	a2,1
10000450:	85b2                	mv	a1,a2
10000452:	00000097          	auipc	ra,0x0
10000456:	764080e7          	jalr	1892(ra) # 10000bb6 <core::slice::raw::from_raw_parts_mut::precondition_check>
1000045a:	a009                	j	1000045c <core::char::methods::encode_utf8_raw+0x158>
1000045c:	4592                	lw	a1,4(sp)
1000045e:	4532                	lw	a0,12(sp)
10000460:	40f6                	lw	ra,92(sp)
10000462:	6125                	addi	sp,sp,96
10000464:	8082                	ret

10000466 <<() as core::fmt::Debug>::fmt>:
10000466:	1141                	addi	sp,sp,-16
10000468:	c606                	sw	ra,12(sp)
1000046a:	c02e                	sw	a1,0(sp)
1000046c:	85aa                	mv	a1,a0
1000046e:	4502                	lw	a0,0(sp)
10000470:	c22e                	sw	a1,4(sp)
10000472:	c42a                	sw	a0,8(sp)
10000474:	1000b5b7          	lui	a1,0x1000b
10000478:	e0858593          	addi	a1,a1,-504 # 1000ae08 <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0>
1000047c:	4609                	li	a2,2
1000047e:	00009097          	auipc	ra,0x9
10000482:	f18080e7          	jalr	-232(ra) # 10009396 <core::fmt::Formatter::pad>
10000486:	40b2                	lw	ra,12(sp)
10000488:	0141                	addi	sp,sp,16
1000048a:	8082                	ret

1000048c <core::fmt::Arguments::as_str>:
1000048c:	1101                	addi	sp,sp,-32
1000048e:	85aa                	mv	a1,a0
10000490:	cc2e                	sw	a1,24(sp)
10000492:	4188                	lw	a0,0(a1)
10000494:	c22a                	sw	a0,4(sp)
10000496:	41c8                	lw	a0,4(a1)
10000498:	c42a                	sw	a0,8(sp)
1000049a:	45cc                	lw	a1,12(a1)
1000049c:	c62e                	sw	a1,12(sp)
1000049e:	e509                	bnez	a0,100004a8 <core::fmt::Arguments::as_str+0x1c>
100004a0:	a009                	j	100004a2 <core::fmt::Arguments::as_str+0x16>
100004a2:	4532                	lw	a0,12(sp)
100004a4:	c519                	beqz	a0,100004b2 <core::fmt::Arguments::as_str+0x26>
100004a6:	a819                	j	100004bc <core::fmt::Arguments::as_str+0x30>
100004a8:	4522                	lw	a0,8(sp)
100004aa:	4585                	li	a1,1
100004ac:	02b50663          	beq	a0,a1,100004d8 <core::fmt::Arguments::as_str+0x4c>
100004b0:	a031                	j	100004bc <core::fmt::Arguments::as_str+0x30>
100004b2:	4505                	li	a0,1
100004b4:	c82a                	sw	a0,16(sp)
100004b6:	4501                	li	a0,0
100004b8:	ca2a                	sw	a0,20(sp)
100004ba:	a819                	j	100004d0 <core::fmt::Arguments::as_str+0x44>
100004bc:	1000b537          	lui	a0,0x1000b
100004c0:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100004c4:	e1c50513          	addi	a0,a0,-484
100004c8:	4148                	lw	a0,4(a0)
100004ca:	c82e                	sw	a1,16(sp)
100004cc:	ca2a                	sw	a0,20(sp)
100004ce:	a009                	j	100004d0 <core::fmt::Arguments::as_str+0x44>
100004d0:	4542                	lw	a0,16(sp)
100004d2:	45d2                	lw	a1,20(sp)
100004d4:	6105                	addi	sp,sp,32
100004d6:	8082                	ret
100004d8:	4532                	lw	a0,12(sp)
100004da:	f16d                	bnez	a0,100004bc <core::fmt::Arguments::as_str+0x30>
100004dc:	a009                	j	100004de <core::fmt::Arguments::as_str+0x52>
100004de:	4512                	lw	a0,4(sp)
100004e0:	ce2a                	sw	a0,28(sp)
100004e2:	410c                	lw	a1,0(a0)
100004e4:	4148                	lw	a0,4(a0)
100004e6:	c82e                	sw	a1,16(sp)
100004e8:	ca2a                	sw	a0,20(sp)
100004ea:	b7dd                	j	100004d0 <core::fmt::Arguments::as_str+0x44>

100004ec <core::str::<impl str>::len>:
100004ec:	1141                	addi	sp,sp,-16
100004ee:	c22e                	sw	a1,4(sp)
100004f0:	85aa                	mv	a1,a0
100004f2:	4512                	lw	a0,4(sp)
100004f4:	c42e                	sw	a1,8(sp)
100004f6:	c62a                	sw	a0,12(sp)
100004f8:	0141                	addi	sp,sp,16
100004fa:	8082                	ret

100004fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
100004fc:	1141                	addi	sp,sp,-16
100004fe:	c62a                	sw	a0,12(sp)
10000500:	ed01                	bnez	a0,10000518 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10000502:	a009                	j	10000504 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
10000504:	1000b537          	lui	a0,0x1000b
10000508:	e2c50513          	addi	a0,a0,-468 # 1000ae2c <.Lanon.489d4f4b07fccf0829085fbc2f088111.0>
1000050c:	0d200593          	li	a1,210
10000510:	00008097          	auipc	ra,0x8
10000514:	404080e7          	jalr	1028(ra) # 10008914 <core::panicking::panic_nounwind>
10000518:	0141                	addi	sp,sp,16
1000051a:	8082                	ret

1000051c <core::alloc::layout::Layout::from_size_align_unchecked>:
1000051c:	1101                	addi	sp,sp,-32
1000051e:	ce06                	sw	ra,28(sp)
10000520:	c62e                	sw	a1,12(sp)
10000522:	c82a                	sw	a0,16(sp)
10000524:	ca2a                	sw	a0,20(sp)
10000526:	cc2e                	sw	a1,24(sp)
10000528:	a009                	j	1000052a <core::alloc::layout::Layout::from_size_align_unchecked+0xe>
1000052a:	45b2                	lw	a1,12(sp)
1000052c:	4542                	lw	a0,16(sp)
1000052e:	00000097          	auipc	ra,0x0
10000532:	014080e7          	jalr	20(ra) # 10000542 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000536:	a009                	j	10000538 <core::alloc::layout::Layout::from_size_align_unchecked+0x1c>
10000538:	45c2                	lw	a1,16(sp)
1000053a:	4532                	lw	a0,12(sp)
1000053c:	40f2                	lw	ra,28(sp)
1000053e:	6105                	addi	sp,sp,32
10000540:	8082                	ret

10000542 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
10000542:	1141                	addi	sp,sp,-16
10000544:	c606                	sw	ra,12(sp)
10000546:	c22a                	sw	a0,4(sp)
10000548:	c42e                	sw	a1,8(sp)
1000054a:	0000a097          	auipc	ra,0xa
1000054e:	fc8080e7          	jalr	-56(ra) # 1000a512 <core::alloc::layout::Layout::is_size_align_valid>
10000552:	ed01                	bnez	a0,1000056a <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
10000554:	a009                	j	10000556 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
10000556:	1000b537          	lui	a0,0x1000b
1000055a:	efe50513          	addi	a0,a0,-258 # 1000aefe <.Lanon.e8e3a6f11c0c7af443e484fcada6c156.0>
1000055e:	11900593          	li	a1,281
10000562:	00008097          	auipc	ra,0x8
10000566:	3b2080e7          	jalr	946(ra) # 10008914 <core::panicking::panic_nounwind>
1000056a:	40b2                	lw	ra,12(sp)
1000056c:	0141                	addi	sp,sp,16
1000056e:	8082                	ret

10000570 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>:
10000570:	1141                	addi	sp,sp,-16
10000572:	c606                	sw	ra,12(sp)
10000574:	c42a                	sw	a0,8(sp)
10000576:	00000097          	auipc	ra,0x0
1000057a:	018080e7          	jalr	24(ra) # 1000058e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>
1000057e:	40b2                	lw	ra,12(sp)
10000580:	0141                	addi	sp,sp,16
10000582:	8082                	ret

10000584 <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
10000584:	1141                	addi	sp,sp,-16
10000586:	c42a                	sw	a0,8(sp)
10000588:	c62e                	sw	a1,12(sp)
1000058a:	0141                	addi	sp,sp,16
1000058c:	8082                	ret

1000058e <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next>:
1000058e:	7179                	addi	sp,sp,-48
10000590:	d606                	sw	ra,44(sp)
10000592:	85aa                	mv	a1,a0
10000594:	c82e                	sw	a1,16(sp)
10000596:	ce2e                	sw	a1,28(sp)
10000598:	00458513          	addi	a0,a1,4
1000059c:	d22e                	sw	a1,36(sp)
1000059e:	d42a                	sw	a0,40(sp)
100005a0:	4188                	lw	a0,0(a1)
100005a2:	41cc                	lw	a1,4(a1)
100005a4:	00b54663          	blt	a0,a1,100005b0 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x22>
100005a8:	a009                	j	100005aa <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x1c>
100005aa:	4501                	li	a0,0
100005ac:	ca2a                	sw	a0,20(sp)
100005ae:	a01d                	j	100005d4 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
100005b0:	4542                	lw	a0,16(sp)
100005b2:	4108                	lw	a0,0(a0)
100005b4:	c42a                	sw	a0,8(sp)
100005b6:	d02a                	sw	a0,32(sp)
100005b8:	4585                	li	a1,1
100005ba:	c62e                	sw	a1,12(sp)
100005bc:	00001097          	auipc	ra,0x1
100005c0:	f5e080e7          	jalr	-162(ra) # 1000151a <<i32 as core::iter::range::Step>::forward_unchecked>
100005c4:	46c2                	lw	a3,16(sp)
100005c6:	45a2                	lw	a1,8(sp)
100005c8:	862a                	mv	a2,a0
100005ca:	4532                	lw	a0,12(sp)
100005cc:	c290                	sw	a2,0(a3)
100005ce:	cc2e                	sw	a1,24(sp)
100005d0:	ca2a                	sw	a0,20(sp)
100005d2:	a009                	j	100005d4 <<core::ops::range::Range<T> as core::iter::range::RangeIteratorImpl>::spec_next+0x46>
100005d4:	4552                	lw	a0,20(sp)
100005d6:	45e2                	lw	a1,24(sp)
100005d8:	50b2                	lw	ra,44(sp)
100005da:	6145                	addi	sp,sp,48
100005dc:	8082                	ret

100005de <core::intrinsics::write_bytes::precondition_check>:
100005de:	7139                	addi	sp,sp,-64
100005e0:	c42e                	sw	a1,8(sp)
100005e2:	c62a                	sw	a0,12(sp)
100005e4:	86b2                	mv	a3,a2
100005e6:	c836                	sw	a3,16(sp)
100005e8:	d62a                	sw	a0,44(sp)
100005ea:	d82e                	sw	a1,48(sp)
100005ec:	02c10ba3          	sb	a2,55(sp)
100005f0:	1000b537          	lui	a0,0x1000b
100005f4:	04450513          	addi	a0,a0,68 # 1000b044 <.Lanon.c01211e725c4b95fac88f439995185ce.1>
100005f8:	dc2a                	sw	a0,56(sp)
100005fa:	0015d513          	srli	a0,a1,0x1
100005fe:	55555637          	lui	a2,0x55555
10000602:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000606:	8d71                	and	a0,a0,a2
10000608:	8d89                	sub	a1,a1,a0
1000060a:	33333537          	lui	a0,0x33333
1000060e:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000612:	00c5f533          	and	a0,a1,a2
10000616:	8189                	srli	a1,a1,0x2
10000618:	8df1                	and	a1,a1,a2
1000061a:	952e                	add	a0,a0,a1
1000061c:	00455593          	srli	a1,a0,0x4
10000620:	952e                	add	a0,a0,a1
10000622:	0f0f15b7          	lui	a1,0xf0f1
10000626:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
1000062a:	8d6d                	and	a0,a0,a1
1000062c:	010105b7          	lui	a1,0x1010
10000630:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000634:	02b50533          	mul	a0,a0,a1
10000638:	8161                	srli	a0,a0,0x18
1000063a:	de2a                	sw	a0,60(sp)
1000063c:	5572                	lw	a0,60(sp)
1000063e:	4585                	li	a1,1
10000640:	00b51b63          	bne	a0,a1,10000656 <core::intrinsics::write_bytes::precondition_check+0x78>
10000644:	a009                	j	10000646 <core::intrinsics::write_bytes::precondition_check+0x68>
10000646:	4532                	lw	a0,12(sp)
10000648:	45a2                	lw	a1,8(sp)
1000064a:	862a                	mv	a2,a0
1000064c:	c232                	sw	a2,4(sp)
1000064e:	15fd                	addi	a1,a1,-1
10000650:	8d6d                	and	a0,a0,a1
10000652:	cd1d                	beqz	a0,10000690 <core::intrinsics::write_bytes::precondition_check+0xb2>
10000654:	a091                	j	10000698 <core::intrinsics::write_bytes::precondition_check+0xba>
10000656:	1000b537          	lui	a0,0x1000b
1000065a:	04450513          	addi	a0,a0,68 # 1000b044 <.Lanon.c01211e725c4b95fac88f439995185ce.1>
1000065e:	ca2a                	sw	a0,20(sp)
10000660:	4505                	li	a0,1
10000662:	cc2a                	sw	a0,24(sp)
10000664:	1000b537          	lui	a0,0x1000b
10000668:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
1000066c:	e1c50513          	addi	a0,a0,-484
10000670:	4148                	lw	a0,4(a0)
10000672:	d22e                	sw	a1,36(sp)
10000674:	d42a                	sw	a0,40(sp)
10000676:	4511                	li	a0,4
10000678:	ce2a                	sw	a0,28(sp)
1000067a:	4501                	li	a0,0
1000067c:	d02a                	sw	a0,32(sp)
1000067e:	1000b5b7          	lui	a1,0x1000b
10000682:	1a858593          	addi	a1,a1,424 # 1000b1a8 <.Lanon.c01211e725c4b95fac88f439995185ce.5>
10000686:	0848                	addi	a0,sp,20
10000688:	00008097          	auipc	ra,0x8
1000068c:	1e0080e7          	jalr	480(ra) # 10008868 <core::panicking::panic_fmt>
10000690:	4542                	lw	a0,16(sp)
10000692:	8905                	andi	a0,a0,1
10000694:	e511                	bnez	a0,100006a0 <core::intrinsics::write_bytes::precondition_check+0xc2>
10000696:	a011                	j	1000069a <core::intrinsics::write_bytes::precondition_check+0xbc>
10000698:	a029                	j	100006a2 <core::intrinsics::write_bytes::precondition_check+0xc4>
1000069a:	4512                	lw	a0,4(sp)
1000069c:	ed09                	bnez	a0,100006b6 <core::intrinsics::write_bytes::precondition_check+0xd8>
1000069e:	a011                	j	100006a2 <core::intrinsics::write_bytes::precondition_check+0xc4>
100006a0:	a819                	j	100006b6 <core::intrinsics::write_bytes::precondition_check+0xd8>
100006a2:	1000b537          	lui	a0,0x1000b
100006a6:	04c50513          	addi	a0,a0,76 # 1000b04c <.Lanon.c01211e725c4b95fac88f439995185ce.2>
100006aa:	0e400593          	li	a1,228
100006ae:	00008097          	auipc	ra,0x8
100006b2:	266080e7          	jalr	614(ra) # 10008914 <core::panicking::panic_nounwind>
100006b6:	6121                	addi	sp,sp,64
100006b8:	8082                	ret

100006ba <core::intrinsics::copy_nonoverlapping::precondition_check>:
100006ba:	7135                	addi	sp,sp,-160
100006bc:	cf06                	sw	ra,156(sp)
100006be:	ca3a                	sw	a4,20(sp)
100006c0:	cc36                	sw	a3,24(sp)
100006c2:	ce32                	sw	a2,28(sp)
100006c4:	d02e                	sw	a1,32(sp)
100006c6:	d22a                	sw	a0,36(sp)
100006c8:	daaa                	sw	a0,116(sp)
100006ca:	dcae                	sw	a1,120(sp)
100006cc:	deb2                	sw	a2,124(sp)
100006ce:	c136                	sw	a3,128(sp)
100006d0:	c33a                	sw	a4,132(sp)
100006d2:	1000b537          	lui	a0,0x1000b
100006d6:	04450513          	addi	a0,a0,68 # 1000b044 <.Lanon.c01211e725c4b95fac88f439995185ce.1>
100006da:	c52a                	sw	a0,136(sp)
100006dc:	c72a                	sw	a0,140(sp)
100006de:	e32d                	bnez	a4,10000740 <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
100006e0:	a009                	j	100006e2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
100006e2:	4562                	lw	a0,24(sp)
100006e4:	4585                	li	a1,1
100006e6:	02b105a3          	sb	a1,43(sp)
100006ea:	d62a                	sw	a0,44(sp)
100006ec:	02b14603          	lbu	a2,43(sp)
100006f0:	02c109a3          	sb	a2,51(sp)
100006f4:	00155613          	srli	a2,a0,0x1
100006f8:	555556b7          	lui	a3,0x55555
100006fc:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45515555>
10000700:	8e75                	and	a2,a2,a3
10000702:	40c50633          	sub	a2,a0,a2
10000706:	33333537          	lui	a0,0x33333
1000070a:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x232f3333>
1000070e:	00d67533          	and	a0,a2,a3
10000712:	8209                	srli	a2,a2,0x2
10000714:	8e75                	and	a2,a2,a3
10000716:	9532                	add	a0,a0,a2
10000718:	00455613          	srli	a2,a0,0x4
1000071c:	9532                	add	a0,a0,a2
1000071e:	0f0f1637          	lui	a2,0xf0f1
10000722:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10000726:	8d71                	and	a0,a0,a2
10000728:	01010637          	lui	a2,0x1010
1000072c:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000730:	02c50533          	mul	a0,a0,a2
10000734:	8161                	srli	a0,a0,0x18
10000736:	ccaa                	sw	a0,88(sp)
10000738:	4566                	lw	a0,88(sp)
1000073a:	06b50563          	beq	a0,a1,100007a4 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
1000073e:	a8bd                	j	100007bc <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
10000740:	4562                	lw	a0,24(sp)
10000742:	45f2                	lw	a1,28(sp)
10000744:	0015b593          	seqz	a1,a1
10000748:	02b105a3          	sb	a1,43(sp)
1000074c:	d62a                	sw	a0,44(sp)
1000074e:	02b14583          	lbu	a1,43(sp)
10000752:	02b109a3          	sb	a1,51(sp)
10000756:	00155593          	srli	a1,a0,0x1
1000075a:	55555637          	lui	a2,0x55555
1000075e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000762:	8df1                	and	a1,a1,a2
10000764:	40b505b3          	sub	a1,a0,a1
10000768:	33333537          	lui	a0,0x33333
1000076c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000770:	00c5f533          	and	a0,a1,a2
10000774:	8189                	srli	a1,a1,0x2
10000776:	8df1                	and	a1,a1,a2
10000778:	952e                	add	a0,a0,a1
1000077a:	00455593          	srli	a1,a0,0x4
1000077e:	952e                	add	a0,a0,a1
10000780:	0f0f15b7          	lui	a1,0xf0f1
10000784:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10000788:	8d6d                	and	a0,a0,a1
1000078a:	010105b7          	lui	a1,0x1010
1000078e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000792:	02b50533          	mul	a0,a0,a1
10000796:	8161                	srli	a0,a0,0x18
10000798:	ccaa                	sw	a0,88(sp)
1000079a:	4566                	lw	a0,88(sp)
1000079c:	4585                	li	a1,1
1000079e:	04b50f63          	beq	a0,a1,100007fc <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100007a2:	a829                	j	100007bc <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100007a4:	4562                	lw	a0,24(sp)
100007a6:	5592                	lw	a1,36(sp)
100007a8:	c8ae                	sw	a1,80(sp)
100007aa:	157d                	addi	a0,a0,-1
100007ac:	caaa                	sw	a0,84(sp)
100007ae:	4546                	lw	a0,80(sp)
100007b0:	45d6                	lw	a1,84(sp)
100007b2:	8d6d                	and	a0,a0,a1
100007b4:	c6aa                	sw	a0,76(sp)
100007b6:	4536                	lw	a0,76(sp)
100007b8:	cd1d                	beqz	a0,100007f6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
100007ba:	a83d                	j	100007f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
100007bc:	1000b537          	lui	a0,0x1000b
100007c0:	04450513          	addi	a0,a0,68 # 1000b044 <.Lanon.c01211e725c4b95fac88f439995185ce.1>
100007c4:	da2a                	sw	a0,52(sp)
100007c6:	4505                	li	a0,1
100007c8:	dc2a                	sw	a0,56(sp)
100007ca:	1000b537          	lui	a0,0x1000b
100007ce:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100007d2:	e1c50513          	addi	a0,a0,-484
100007d6:	4148                	lw	a0,4(a0)
100007d8:	c2ae                	sw	a1,68(sp)
100007da:	c4aa                	sw	a0,72(sp)
100007dc:	4511                	li	a0,4
100007de:	de2a                	sw	a0,60(sp)
100007e0:	4501                	li	a0,0
100007e2:	c0aa                	sw	a0,64(sp)
100007e4:	1000b5b7          	lui	a1,0x1000b
100007e8:	1a858593          	addi	a1,a1,424 # 1000b1a8 <.Lanon.c01211e725c4b95fac88f439995185ce.5>
100007ec:	1848                	addi	a0,sp,52
100007ee:	00008097          	auipc	ra,0x8
100007f2:	07a080e7          	jalr	122(ra) # 10008868 <core::panicking::panic_fmt>
100007f6:	a011                	j	100007fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
100007f8:	a035                	j	10000824 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
100007fa:	a035                	j	10000826 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
100007fc:	4562                	lw	a0,24(sp)
100007fe:	5592                	lw	a1,36(sp)
10000800:	c8ae                	sw	a1,80(sp)
10000802:	157d                	addi	a0,a0,-1
10000804:	caaa                	sw	a0,84(sp)
10000806:	4546                	lw	a0,80(sp)
10000808:	45d6                	lw	a1,84(sp)
1000080a:	8d6d                	and	a0,a0,a1
1000080c:	c6aa                	sw	a0,76(sp)
1000080e:	4536                	lw	a0,76(sp)
10000810:	f565                	bnez	a0,100007f8 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10000812:	a009                	j	10000814 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10000814:	03314503          	lbu	a0,51(sp)
10000818:	8905                	andi	a0,a0,1
1000081a:	f165                	bnez	a0,100007fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000081c:	a009                	j	1000081e <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
1000081e:	4546                	lw	a0,80(sp)
10000820:	e119                	bnez	a0,10000826 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10000822:	a009                	j	10000824 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10000824:	a0ed                	j	1000090e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10000826:	4562                	lw	a0,24(sp)
10000828:	5582                	lw	a1,32(sp)
1000082a:	c92e                	sw	a1,144(sp)
1000082c:	02b14583          	lbu	a1,43(sp)
10000830:	c82e                	sw	a1,16(sp)
10000832:	08b10ba3          	sb	a1,151(sp)
10000836:	00155593          	srli	a1,a0,0x1
1000083a:	55555637          	lui	a2,0x55555
1000083e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10000842:	8df1                	and	a1,a1,a2
10000844:	40b505b3          	sub	a1,a0,a1
10000848:	33333537          	lui	a0,0x33333
1000084c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000850:	00c5f533          	and	a0,a1,a2
10000854:	8189                	srli	a1,a1,0x2
10000856:	8df1                	and	a1,a1,a2
10000858:	952e                	add	a0,a0,a1
1000085a:	00455593          	srli	a1,a0,0x4
1000085e:	952e                	add	a0,a0,a1
10000860:	0f0f15b7          	lui	a1,0xf0f1
10000864:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10000868:	8d6d                	and	a0,a0,a1
1000086a:	010105b7          	lui	a1,0x1010
1000086e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000872:	02b50533          	mul	a0,a0,a1
10000876:	8161                	srli	a0,a0,0x18
10000878:	cd2a                	sw	a0,152(sp)
1000087a:	456a                	lw	a0,152(sp)
1000087c:	4585                	li	a1,1
1000087e:	00b51a63          	bne	a0,a1,10000892 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
10000882:	a009                	j	10000884 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
10000884:	5502                	lw	a0,32(sp)
10000886:	85aa                	mv	a1,a0
10000888:	c62e                	sw	a1,12(sp)
1000088a:	45d6                	lw	a1,84(sp)
1000088c:	8d6d                	and	a0,a0,a1
1000088e:	cd1d                	beqz	a0,100008cc <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
10000890:	a091                	j	100008d4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
10000892:	1000b537          	lui	a0,0x1000b
10000896:	04450513          	addi	a0,a0,68 # 1000b044 <.Lanon.c01211e725c4b95fac88f439995185ce.1>
1000089a:	ceaa                	sw	a0,92(sp)
1000089c:	4505                	li	a0,1
1000089e:	d0aa                	sw	a0,96(sp)
100008a0:	1000b537          	lui	a0,0x1000b
100008a4:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100008a8:	e1c50513          	addi	a0,a0,-484
100008ac:	4148                	lw	a0,4(a0)
100008ae:	d6ae                	sw	a1,108(sp)
100008b0:	d8aa                	sw	a0,112(sp)
100008b2:	4511                	li	a0,4
100008b4:	d2aa                	sw	a0,100(sp)
100008b6:	4501                	li	a0,0
100008b8:	d4aa                	sw	a0,104(sp)
100008ba:	1000b5b7          	lui	a1,0x1000b
100008be:	1a858593          	addi	a1,a1,424 # 1000b1a8 <.Lanon.c01211e725c4b95fac88f439995185ce.5>
100008c2:	08e8                	addi	a0,sp,92
100008c4:	00008097          	auipc	ra,0x8
100008c8:	fa4080e7          	jalr	-92(ra) # 10008868 <core::panicking::panic_fmt>
100008cc:	4542                	lw	a0,16(sp)
100008ce:	8905                	andi	a0,a0,1
100008d0:	e511                	bnez	a0,100008dc <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
100008d2:	a011                	j	100008d6 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
100008d4:	a029                	j	100008de <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100008d6:	4532                	lw	a0,12(sp)
100008d8:	e501                	bnez	a0,100008e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100008da:	a011                	j	100008de <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
100008dc:	a011                	j	100008e0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
100008de:	a805                	j	1000090e <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
100008e0:	46d2                	lw	a3,20(sp)
100008e2:	4672                	lw	a2,28(sp)
100008e4:	5582                	lw	a1,32(sp)
100008e6:	5512                	lw	a0,36(sp)
100008e8:	00000097          	auipc	ra,0x0
100008ec:	99e080e7          	jalr	-1634(ra) # 10000286 <core::ub_checks::maybe_is_nonoverlapping::runtime>
100008f0:	ed01                	bnez	a0,10000908 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
100008f2:	a009                	j	100008f4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
100008f4:	1000b537          	lui	a0,0x1000b
100008f8:	1b850513          	addi	a0,a0,440 # 1000b1b8 <.Lanon.c01211e725c4b95fac88f439995185ce.6>
100008fc:	11b00593          	li	a1,283
10000900:	00008097          	auipc	ra,0x8
10000904:	014080e7          	jalr	20(ra) # 10008914 <core::panicking::panic_nounwind>
10000908:	40fa                	lw	ra,156(sp)
1000090a:	610d                	addi	sp,sp,160
1000090c:	8082                	ret
1000090e:	b7dd                	j	100008f4 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10000910 <core::option::Option<T>::expect>:
10000910:	7179                	addi	sp,sp,-48
10000912:	c63a                	sw	a4,12(sp)
10000914:	c836                	sw	a3,16(sp)
10000916:	ca32                	sw	a2,20(sp)
10000918:	cc2a                	sw	a0,24(sp)
1000091a:	ce2e                	sw	a1,28(sp)
1000091c:	d032                	sw	a2,32(sp)
1000091e:	d236                	sw	a3,36(sp)
10000920:	4562                	lw	a0,24(sp)
10000922:	e909                	bnez	a0,10000934 <core::option::Option<T>::expect+0x24>
10000924:	a009                	j	10000926 <core::option::Option<T>::expect+0x16>
10000926:	4632                	lw	a2,12(sp)
10000928:	45c2                	lw	a1,16(sp)
1000092a:	4552                	lw	a0,20(sp)
1000092c:	00008097          	auipc	ra,0x8
10000930:	ee8080e7          	jalr	-280(ra) # 10008814 <core::option::expect_failed>
10000934:	4562                	lw	a0,24(sp)
10000936:	45f2                	lw	a1,28(sp)
10000938:	d42a                	sw	a0,40(sp)
1000093a:	d62e                	sw	a1,44(sp)
1000093c:	6145                	addi	sp,sp,48
1000093e:	8082                	ret

10000940 <core::hint::unreachable_unchecked::precondition_check>:
10000940:	1000b537          	lui	a0,0x1000b
10000944:	2d350513          	addi	a0,a0,723 # 1000b2d3 <.Lanon.f14865cd49929eb706682aeff9c948db.0>
10000948:	0c700593          	li	a1,199
1000094c:	00008097          	auipc	ra,0x8
10000950:	fc8080e7          	jalr	-56(ra) # 10008914 <core::panicking::panic_nounwind>

10000954 <core::alloc::global::GlobalAlloc::alloc_zeroed>:
10000954:	7179                	addi	sp,sp,-48
10000956:	d606                	sw	ra,44(sp)
10000958:	c82e                	sw	a1,16(sp)
1000095a:	ca32                	sw	a2,20(sp)
1000095c:	cc2a                	sw	a0,24(sp)
1000095e:	4581                	li	a1,0
10000960:	00b10fa3          	sb	a1,31(sp)
10000964:	080c                	addi	a1,sp,16
10000966:	d02e                	sw	a1,32(sp)
10000968:	45d2                	lw	a1,20(sp)
1000096a:	c42e                	sw	a1,8(sp)
1000096c:	d22e                	sw	a1,36(sp)
1000096e:	45c2                	lw	a1,16(sp)
10000970:	4652                	lw	a2,20(sp)
10000972:	00007097          	auipc	ra,0x7
10000976:	2ea080e7          	jalr	746(ra) # 10007c5c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
1000097a:	85aa                	mv	a1,a0
1000097c:	c62e                	sw	a1,12(sp)
1000097e:	d42a                	sw	a0,40(sp)
10000980:	e119                	bnez	a0,10000986 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x32>
10000982:	a009                	j	10000984 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x30>
10000984:	a011                	j	10000988 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>
10000986:	a029                	j	10000990 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x3c>
10000988:	4532                	lw	a0,12(sp)
1000098a:	50b2                	lw	ra,44(sp)
1000098c:	6145                	addi	sp,sp,48
1000098e:	8082                	ret
10000990:	4532                	lw	a0,12(sp)
10000992:	45a2                	lw	a1,8(sp)
10000994:	0015b613          	seqz	a2,a1
10000998:	4585                	li	a1,1
1000099a:	00000097          	auipc	ra,0x0
1000099e:	c44080e7          	jalr	-956(ra) # 100005de <core::intrinsics::write_bytes::precondition_check>
100009a2:	a009                	j	100009a4 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x50>
100009a4:	4622                	lw	a2,8(sp)
100009a6:	4532                	lw	a0,12(sp)
100009a8:	4581                	li	a1,0
100009aa:	0000a097          	auipc	ra,0xa
100009ae:	31a080e7          	jalr	794(ra) # 1000acc4 <memset>
100009b2:	bfd9                	j	10000988 <core::alloc::global::GlobalAlloc::alloc_zeroed+0x34>

100009b4 <core::alloc::global::GlobalAlloc::realloc>:
100009b4:	711d                	addi	sp,sp,-96
100009b6:	ce86                	sw	ra,92(sp)
100009b8:	c23a                	sw	a4,4(sp)
100009ba:	c42e                	sw	a1,8(sp)
100009bc:	c62a                	sw	a0,12(sp)
100009be:	ca32                	sw	a2,20(sp)
100009c0:	cc36                	sw	a3,24(sp)
100009c2:	d62a                	sw	a0,44(sp)
100009c4:	d82e                	sw	a1,48(sp)
100009c6:	da3a                	sw	a4,52(sp)
100009c8:	0848                	addi	a0,sp,20
100009ca:	dc2a                	sw	a0,56(sp)
100009cc:	4552                	lw	a0,20(sp)
100009ce:	d42a                	sw	a0,40(sp)
100009d0:	5522                	lw	a0,40(sp)
100009d2:	c82a                	sw	a0,16(sp)
100009d4:	de2a                	sw	a0,60(sp)
100009d6:	a009                	j	100009d8 <core::alloc::global::GlobalAlloc::realloc+0x24>
100009d8:	45c2                	lw	a1,16(sp)
100009da:	4512                	lw	a0,4(sp)
100009dc:	00000097          	auipc	ra,0x0
100009e0:	b66080e7          	jalr	-1178(ra) # 10000542 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100009e4:	a009                	j	100009e6 <core::alloc::global::GlobalAlloc::realloc+0x32>
100009e6:	4612                	lw	a2,4(sp)
100009e8:	45c2                	lw	a1,16(sp)
100009ea:	4532                	lw	a0,12(sp)
100009ec:	c0ae                	sw	a1,64(sp)
100009ee:	c2b2                	sw	a2,68(sp)
100009f0:	00007097          	auipc	ra,0x7
100009f4:	26c080e7          	jalr	620(ra) # 10007c5c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
100009f8:	85aa                	mv	a1,a0
100009fa:	c02e                	sw	a1,0(sp)
100009fc:	c4aa                	sw	a0,72(sp)
100009fe:	e119                	bnez	a0,10000a04 <core::alloc::global::GlobalAlloc::realloc+0x50>
10000a00:	a009                	j	10000a02 <core::alloc::global::GlobalAlloc::realloc+0x4e>
10000a02:	a00d                	j	10000a24 <core::alloc::global::GlobalAlloc::realloc+0x70>
10000a04:	4512                	lw	a0,4(sp)
10000a06:	45a2                	lw	a1,8(sp)
10000a08:	c6ae                	sw	a1,76(sp)
10000a0a:	084c                	addi	a1,sp,20
10000a0c:	c8ae                	sw	a1,80(sp)
10000a0e:	45e2                	lw	a1,24(sp)
10000a10:	d02e                	sw	a1,32(sp)
10000a12:	d22a                	sw	a0,36(sp)
10000a14:	104c                	addi	a1,sp,36
10000a16:	caae                	sw	a1,84(sp)
10000a18:	100c                	addi	a1,sp,32
10000a1a:	ccae                	sw	a1,88(sp)
10000a1c:	5582                	lw	a1,32(sp)
10000a1e:	00b56a63          	bltu	a0,a1,10000a32 <core::alloc::global::GlobalAlloc::realloc+0x7e>
10000a22:	a029                	j	10000a2c <core::alloc::global::GlobalAlloc::realloc+0x78>
10000a24:	4502                	lw	a0,0(sp)
10000a26:	40f6                	lw	ra,92(sp)
10000a28:	6125                	addi	sp,sp,96
10000a2a:	8082                	ret
10000a2c:	5502                	lw	a0,32(sp)
10000a2e:	ce2a                	sw	a0,28(sp)
10000a30:	a021                	j	10000a38 <core::alloc::global::GlobalAlloc::realloc+0x84>
10000a32:	4512                	lw	a0,4(sp)
10000a34:	ce2a                	sw	a0,28(sp)
10000a36:	a009                	j	10000a38 <core::alloc::global::GlobalAlloc::realloc+0x84>
10000a38:	a009                	j	10000a3a <core::alloc::global::GlobalAlloc::realloc+0x86>
10000a3a:	4582                	lw	a1,0(sp)
10000a3c:	4522                	lw	a0,8(sp)
10000a3e:	4772                	lw	a4,28(sp)
10000a40:	4685                	li	a3,1
10000a42:	8636                	mv	a2,a3
10000a44:	00000097          	auipc	ra,0x0
10000a48:	c76080e7          	jalr	-906(ra) # 100006ba <core::intrinsics::copy_nonoverlapping::precondition_check>
10000a4c:	a009                	j	10000a4e <core::alloc::global::GlobalAlloc::realloc+0x9a>
10000a4e:	45a2                	lw	a1,8(sp)
10000a50:	4502                	lw	a0,0(sp)
10000a52:	4672                	lw	a2,28(sp)
10000a54:	0000a097          	auipc	ra,0xa
10000a58:	1a4080e7          	jalr	420(ra) # 1000abf8 <memcpy>
10000a5c:	45a2                	lw	a1,8(sp)
10000a5e:	4532                	lw	a0,12(sp)
10000a60:	4652                	lw	a2,20(sp)
10000a62:	46e2                	lw	a3,24(sp)
10000a64:	00007097          	auipc	ra,0x7
10000a68:	21c080e7          	jalr	540(ra) # 10007c80 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
10000a6c:	bf65                	j	10000a24 <core::alloc::global::GlobalAlloc::realloc+0x70>

10000a6e <core::panic::panic_info::PanicMessage::as_str>:
10000a6e:	1141                	addi	sp,sp,-16
10000a70:	c606                	sw	ra,12(sp)
10000a72:	c42a                	sw	a0,8(sp)
10000a74:	4108                	lw	a0,0(a0)
10000a76:	00000097          	auipc	ra,0x0
10000a7a:	a16080e7          	jalr	-1514(ra) # 1000048c <core::fmt::Arguments::as_str>
10000a7e:	40b2                	lw	ra,12(sp)
10000a80:	0141                	addi	sp,sp,16
10000a82:	8082                	ret

10000a84 <core::panic::panic_info::PanicInfo::message>:
10000a84:	1141                	addi	sp,sp,-16
10000a86:	c62a                	sw	a0,12(sp)
10000a88:	4108                	lw	a0,0(a0)
10000a8a:	0141                	addi	sp,sp,16
10000a8c:	8082                	ret

10000a8e <core::slice::raw::from_raw_parts::precondition_check>:
10000a8e:	711d                	addi	sp,sp,-96
10000a90:	ca36                	sw	a3,20(sp)
10000a92:	cc32                	sw	a2,24(sp)
10000a94:	ce2e                	sw	a1,28(sp)
10000a96:	d02a                	sw	a0,32(sp)
10000a98:	c0aa                	sw	a0,64(sp)
10000a9a:	c2ae                	sw	a1,68(sp)
10000a9c:	c4b2                	sw	a2,72(sp)
10000a9e:	c6b6                	sw	a3,76(sp)
10000aa0:	4581                	li	a1,0
10000aa2:	04b10923          	sb	a1,82(sp)
10000aa6:	04b109a3          	sb	a1,83(sp)
10000aaa:	1000b5b7          	lui	a1,0x1000b
10000aae:	3c458593          	addi	a1,a1,964 # 1000b3c4 <.Lanon.e9670abd1be23b2135e4d31692848ecf.1>
10000ab2:	caae                	sw	a1,84(sp)
10000ab4:	ccaa                	sw	a0,88(sp)
10000ab6:	00165513          	srli	a0,a2,0x1
10000aba:	555555b7          	lui	a1,0x55555
10000abe:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45515555>
10000ac2:	8d6d                	and	a0,a0,a1
10000ac4:	40a605b3          	sub	a1,a2,a0
10000ac8:	33333537          	lui	a0,0x33333
10000acc:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000ad0:	00c5f533          	and	a0,a1,a2
10000ad4:	8189                	srli	a1,a1,0x2
10000ad6:	8df1                	and	a1,a1,a2
10000ad8:	952e                	add	a0,a0,a1
10000ada:	00455593          	srli	a1,a0,0x4
10000ade:	952e                	add	a0,a0,a1
10000ae0:	0f0f15b7          	lui	a1,0xf0f1
10000ae4:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10000ae8:	8d6d                	and	a0,a0,a1
10000aea:	010105b7          	lui	a1,0x1010
10000aee:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000af2:	02b50533          	mul	a0,a0,a1
10000af6:	8161                	srli	a0,a0,0x18
10000af8:	ceaa                	sw	a0,92(sp)
10000afa:	4576                	lw	a0,92(sp)
10000afc:	4585                	li	a1,1
10000afe:	00b51b63          	bne	a0,a1,10000b14 <core::slice::raw::from_raw_parts::precondition_check+0x86>
10000b02:	a009                	j	10000b04 <core::slice::raw::from_raw_parts::precondition_check+0x76>
10000b04:	5502                	lw	a0,32(sp)
10000b06:	45e2                	lw	a1,24(sp)
10000b08:	862a                	mv	a2,a0
10000b0a:	c832                	sw	a2,16(sp)
10000b0c:	15fd                	addi	a1,a1,-1
10000b0e:	8d6d                	and	a0,a0,a1
10000b10:	cd1d                	beqz	a0,10000b4e <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10000b12:	a089                	j	10000b54 <core::slice::raw::from_raw_parts::precondition_check+0xc6>
10000b14:	1000b537          	lui	a0,0x1000b
10000b18:	3c450513          	addi	a0,a0,964 # 1000b3c4 <.Lanon.e9670abd1be23b2135e4d31692848ecf.1>
10000b1c:	d22a                	sw	a0,36(sp)
10000b1e:	4505                	li	a0,1
10000b20:	d42a                	sw	a0,40(sp)
10000b22:	1000b537          	lui	a0,0x1000b
10000b26:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10000b2a:	e1c50513          	addi	a0,a0,-484
10000b2e:	4148                	lw	a0,4(a0)
10000b30:	da2e                	sw	a1,52(sp)
10000b32:	dc2a                	sw	a0,56(sp)
10000b34:	4511                	li	a0,4
10000b36:	d62a                	sw	a0,44(sp)
10000b38:	4501                	li	a0,0
10000b3a:	d82a                	sw	a0,48(sp)
10000b3c:	1000b5b7          	lui	a1,0x1000b
10000b40:	5e058593          	addi	a1,a1,1504 # 1000b5e0 <.Lanon.e9670abd1be23b2135e4d31692848ecf.7>
10000b44:	1048                	addi	a0,sp,36
10000b46:	00008097          	auipc	ra,0x8
10000b4a:	d22080e7          	jalr	-734(ra) # 10008868 <core::panicking::panic_fmt>
10000b4e:	4542                	lw	a0,16(sp)
10000b50:	e501                	bnez	a0,10000b58 <core::slice::raw::from_raw_parts::precondition_check+0xca>
10000b52:	a011                	j	10000b56 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10000b54:	a009                	j	10000b56 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10000b56:	a0b1                	j	10000ba2 <core::slice::raw::from_raw_parts::precondition_check+0x114>
10000b58:	4572                	lw	a0,28(sp)
10000b5a:	00153593          	seqz	a1,a0
10000b5e:	c62e                	sw	a1,12(sp)
10000b60:	e509                	bnez	a0,10000b6a <core::slice::raw::from_raw_parts::precondition_check+0xdc>
10000b62:	a009                	j	10000b64 <core::slice::raw::from_raw_parts::precondition_check+0xd6>
10000b64:	557d                	li	a0,-1
10000b66:	de2a                	sw	a0,60(sp)
10000b68:	a029                	j	10000b72 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10000b6a:	4532                	lw	a0,12(sp)
10000b6c:	8905                	andi	a0,a0,1
10000b6e:	ed19                	bnez	a0,10000b8c <core::slice::raw::from_raw_parts::precondition_check+0xfe>
10000b70:	a031                	j	10000b7c <core::slice::raw::from_raw_parts::precondition_check+0xee>
10000b72:	45d2                	lw	a1,20(sp)
10000b74:	5572                	lw	a0,60(sp)
10000b76:	02b57463          	bgeu	a0,a1,10000b9e <core::slice::raw::from_raw_parts::precondition_check+0x110>
10000b7a:	a00d                	j	10000b9c <core::slice::raw::from_raw_parts::precondition_check+0x10e>
10000b7c:	45f2                	lw	a1,28(sp)
10000b7e:	80000537          	lui	a0,0x80000
10000b82:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6ffbffff>
10000b84:	02b55533          	divu	a0,a0,a1
10000b88:	de2a                	sw	a0,60(sp)
10000b8a:	b7e5                	j	10000b72 <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10000b8c:	1000b537          	lui	a0,0x1000b
10000b90:	44050513          	addi	a0,a0,1088 # 1000b440 <.Lanon.e9670abd1be23b2135e4d31692848ecf.3>
10000b94:	0000a097          	auipc	ra,0xa
10000b98:	b5a080e7          	jalr	-1190(ra) # 1000a6ee <core::panicking::panic_const::panic_const_div_by_zero>
10000b9c:	a019                	j	10000ba2 <core::slice::raw::from_raw_parts::precondition_check+0x114>
10000b9e:	6125                	addi	sp,sp,96
10000ba0:	8082                	ret
10000ba2:	1000b537          	lui	a0,0x1000b
10000ba6:	45050513          	addi	a0,a0,1104 # 1000b450 <.Lanon.e9670abd1be23b2135e4d31692848ecf.4>
10000baa:	11700593          	li	a1,279
10000bae:	00008097          	auipc	ra,0x8
10000bb2:	d66080e7          	jalr	-666(ra) # 10008914 <core::panicking::panic_nounwind>

10000bb6 <core::slice::raw::from_raw_parts_mut::precondition_check>:
10000bb6:	711d                	addi	sp,sp,-96
10000bb8:	ca36                	sw	a3,20(sp)
10000bba:	cc32                	sw	a2,24(sp)
10000bbc:	ce2e                	sw	a1,28(sp)
10000bbe:	d02a                	sw	a0,32(sp)
10000bc0:	c0aa                	sw	a0,64(sp)
10000bc2:	c2ae                	sw	a1,68(sp)
10000bc4:	c4b2                	sw	a2,72(sp)
10000bc6:	c6b6                	sw	a3,76(sp)
10000bc8:	4581                	li	a1,0
10000bca:	04b10923          	sb	a1,82(sp)
10000bce:	04b109a3          	sb	a1,83(sp)
10000bd2:	1000b5b7          	lui	a1,0x1000b
10000bd6:	3c458593          	addi	a1,a1,964 # 1000b3c4 <.Lanon.e9670abd1be23b2135e4d31692848ecf.1>
10000bda:	caae                	sw	a1,84(sp)
10000bdc:	ccaa                	sw	a0,88(sp)
10000bde:	00165513          	srli	a0,a2,0x1
10000be2:	555555b7          	lui	a1,0x55555
10000be6:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45515555>
10000bea:	8d6d                	and	a0,a0,a1
10000bec:	40a605b3          	sub	a1,a2,a0
10000bf0:	33333537          	lui	a0,0x33333
10000bf4:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10000bf8:	00c5f533          	and	a0,a1,a2
10000bfc:	8189                	srli	a1,a1,0x2
10000bfe:	8df1                	and	a1,a1,a2
10000c00:	952e                	add	a0,a0,a1
10000c02:	00455593          	srli	a1,a0,0x4
10000c06:	952e                	add	a0,a0,a1
10000c08:	0f0f15b7          	lui	a1,0xf0f1
10000c0c:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10000c10:	8d6d                	and	a0,a0,a1
10000c12:	010105b7          	lui	a1,0x1010
10000c16:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10000c1a:	02b50533          	mul	a0,a0,a1
10000c1e:	8161                	srli	a0,a0,0x18
10000c20:	ceaa                	sw	a0,92(sp)
10000c22:	4576                	lw	a0,92(sp)
10000c24:	4585                	li	a1,1
10000c26:	00b51b63          	bne	a0,a1,10000c3c <core::slice::raw::from_raw_parts_mut::precondition_check+0x86>
10000c2a:	a009                	j	10000c2c <core::slice::raw::from_raw_parts_mut::precondition_check+0x76>
10000c2c:	5502                	lw	a0,32(sp)
10000c2e:	45e2                	lw	a1,24(sp)
10000c30:	862a                	mv	a2,a0
10000c32:	c832                	sw	a2,16(sp)
10000c34:	15fd                	addi	a1,a1,-1
10000c36:	8d6d                	and	a0,a0,a1
10000c38:	cd1d                	beqz	a0,10000c76 <core::slice::raw::from_raw_parts_mut::precondition_check+0xc0>
10000c3a:	a089                	j	10000c7c <core::slice::raw::from_raw_parts_mut::precondition_check+0xc6>
10000c3c:	1000b537          	lui	a0,0x1000b
10000c40:	3c450513          	addi	a0,a0,964 # 1000b3c4 <.Lanon.e9670abd1be23b2135e4d31692848ecf.1>
10000c44:	d22a                	sw	a0,36(sp)
10000c46:	4505                	li	a0,1
10000c48:	d42a                	sw	a0,40(sp)
10000c4a:	1000b537          	lui	a0,0x1000b
10000c4e:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10000c52:	e1c50513          	addi	a0,a0,-484
10000c56:	4148                	lw	a0,4(a0)
10000c58:	da2e                	sw	a1,52(sp)
10000c5a:	dc2a                	sw	a0,56(sp)
10000c5c:	4511                	li	a0,4
10000c5e:	d62a                	sw	a0,44(sp)
10000c60:	4501                	li	a0,0
10000c62:	d82a                	sw	a0,48(sp)
10000c64:	1000b5b7          	lui	a1,0x1000b
10000c68:	5e058593          	addi	a1,a1,1504 # 1000b5e0 <.Lanon.e9670abd1be23b2135e4d31692848ecf.7>
10000c6c:	1048                	addi	a0,sp,36
10000c6e:	00008097          	auipc	ra,0x8
10000c72:	bfa080e7          	jalr	-1030(ra) # 10008868 <core::panicking::panic_fmt>
10000c76:	4542                	lw	a0,16(sp)
10000c78:	e501                	bnez	a0,10000c80 <core::slice::raw::from_raw_parts_mut::precondition_check+0xca>
10000c7a:	a011                	j	10000c7e <core::slice::raw::from_raw_parts_mut::precondition_check+0xc8>
10000c7c:	a009                	j	10000c7e <core::slice::raw::from_raw_parts_mut::precondition_check+0xc8>
10000c7e:	a0b1                	j	10000cca <core::slice::raw::from_raw_parts_mut::precondition_check+0x114>
10000c80:	4572                	lw	a0,28(sp)
10000c82:	00153593          	seqz	a1,a0
10000c86:	c62e                	sw	a1,12(sp)
10000c88:	e509                	bnez	a0,10000c92 <core::slice::raw::from_raw_parts_mut::precondition_check+0xdc>
10000c8a:	a009                	j	10000c8c <core::slice::raw::from_raw_parts_mut::precondition_check+0xd6>
10000c8c:	557d                	li	a0,-1
10000c8e:	de2a                	sw	a0,60(sp)
10000c90:	a029                	j	10000c9a <core::slice::raw::from_raw_parts_mut::precondition_check+0xe4>
10000c92:	4532                	lw	a0,12(sp)
10000c94:	8905                	andi	a0,a0,1
10000c96:	ed19                	bnez	a0,10000cb4 <core::slice::raw::from_raw_parts_mut::precondition_check+0xfe>
10000c98:	a031                	j	10000ca4 <core::slice::raw::from_raw_parts_mut::precondition_check+0xee>
10000c9a:	45d2                	lw	a1,20(sp)
10000c9c:	5572                	lw	a0,60(sp)
10000c9e:	02b57463          	bgeu	a0,a1,10000cc6 <core::slice::raw::from_raw_parts_mut::precondition_check+0x110>
10000ca2:	a00d                	j	10000cc4 <core::slice::raw::from_raw_parts_mut::precondition_check+0x10e>
10000ca4:	45f2                	lw	a1,28(sp)
10000ca6:	80000537          	lui	a0,0x80000
10000caa:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6ffbffff>
10000cac:	02b55533          	divu	a0,a0,a1
10000cb0:	de2a                	sw	a0,60(sp)
10000cb2:	b7e5                	j	10000c9a <core::slice::raw::from_raw_parts_mut::precondition_check+0xe4>
10000cb4:	1000b537          	lui	a0,0x1000b
10000cb8:	44050513          	addi	a0,a0,1088 # 1000b440 <.Lanon.e9670abd1be23b2135e4d31692848ecf.3>
10000cbc:	0000a097          	auipc	ra,0xa
10000cc0:	a32080e7          	jalr	-1486(ra) # 1000a6ee <core::panicking::panic_const::panic_const_div_by_zero>
10000cc4:	a019                	j	10000cca <core::slice::raw::from_raw_parts_mut::precondition_check+0x114>
10000cc6:	6125                	addi	sp,sp,96
10000cc8:	8082                	ret
10000cca:	1000b537          	lui	a0,0x1000b
10000cce:	5f050513          	addi	a0,a0,1520 # 1000b5f0 <.Lanon.e9670abd1be23b2135e4d31692848ecf.8>
10000cd2:	11b00593          	li	a1,283
10000cd6:	00008097          	auipc	ra,0x8
10000cda:	c3e080e7          	jalr	-962(ra) # 10008914 <core::panicking::panic_nounwind>

10000cde <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next>:
10000cde:	711d                	addi	sp,sp,-96
10000ce0:	c42e                	sw	a1,8(sp)
10000ce2:	c62a                	sw	a0,12(sp)
10000ce4:	dc2e                	sw	a1,56(sp)
10000ce6:	4505                	li	a0,1
10000ce8:	de2a                	sw	a0,60(sp)
10000cea:	c0aa                	sw	a0,64(sp)
10000cec:	c2aa                	sw	a0,68(sp)
10000cee:	55fd                	li	a1,-1
10000cf0:	c4ae                	sw	a1,72(sp)
10000cf2:	c6aa                	sw	a0,76(sp)
10000cf4:	a009                	j	10000cf6 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x18>
10000cf6:	4522                	lw	a0,8(sp)
10000cf8:	00450593          	addi	a1,a0,4
10000cfc:	c8ae                	sw	a1,80(sp)
10000cfe:	454c                	lw	a1,12(a0)
10000d00:	ca2e                	sw	a1,20(sp)
10000d02:	084c                	addi	a1,sp,20
10000d04:	caae                	sw	a1,84(sp)
10000d06:	4148                	lw	a0,4(a0)
10000d08:	45d2                	lw	a1,20(sp)
10000d0a:	00b50b63          	beq	a0,a1,10000d20 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x42>
10000d0e:	a009                	j	10000d10 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x32>
10000d10:	4622                	lw	a2,8(sp)
10000d12:	4248                	lw	a0,4(a2)
10000d14:	ccaa                	sw	a0,88(sp)
10000d16:	02050593          	addi	a1,a0,32
10000d1a:	c24c                	sw	a1,4(a2)
10000d1c:	c82a                	sw	a0,16(sp)
10000d1e:	a031                	j	10000d2a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x4c>
10000d20:	45b2                	lw	a1,12(sp)
10000d22:	80000537          	lui	a0,0x80000
10000d26:	c188                	sw	a0,0(a1)
10000d28:	a881                	j	10000d78 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x9a>
10000d2a:	45b2                	lw	a1,12(sp)
10000d2c:	4542                	lw	a0,16(sp)
10000d2e:	c22a                	sw	a0,4(sp)
10000d30:	ceaa                	sw	a0,92(sp)
10000d32:	4d50                	lw	a2,28(a0)
10000d34:	da32                	sw	a2,52(sp)
10000d36:	4d10                	lw	a2,24(a0)
10000d38:	d832                	sw	a2,48(sp)
10000d3a:	4950                	lw	a2,20(a0)
10000d3c:	d632                	sw	a2,44(sp)
10000d3e:	4910                	lw	a2,16(a0)
10000d40:	d432                	sw	a2,40(sp)
10000d42:	4550                	lw	a2,12(a0)
10000d44:	d232                	sw	a2,36(sp)
10000d46:	4510                	lw	a2,8(a0)
10000d48:	d032                	sw	a2,32(sp)
10000d4a:	4150                	lw	a2,4(a0)
10000d4c:	ce32                	sw	a2,28(sp)
10000d4e:	4108                	lw	a0,0(a0)
10000d50:	cc2a                	sw	a0,24(sp)
10000d52:	5552                	lw	a0,52(sp)
10000d54:	cdc8                	sw	a0,28(a1)
10000d56:	5542                	lw	a0,48(sp)
10000d58:	cd88                	sw	a0,24(a1)
10000d5a:	5532                	lw	a0,44(sp)
10000d5c:	c9c8                	sw	a0,20(a1)
10000d5e:	5522                	lw	a0,40(sp)
10000d60:	c988                	sw	a0,16(a1)
10000d62:	5512                	lw	a0,36(sp)
10000d64:	c5c8                	sw	a0,12(a1)
10000d66:	5502                	lw	a0,32(sp)
10000d68:	c588                	sw	a0,8(a1)
10000d6a:	4572                	lw	a0,28(sp)
10000d6c:	c1c8                	sw	a0,4(a1)
10000d6e:	4562                	lw	a0,24(sp)
10000d70:	c188                	sw	a0,0(a1)
10000d72:	a009                	j	10000d74 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x96>
10000d74:	6125                	addi	sp,sp,96
10000d76:	8082                	ret
10000d78:	bff5                	j	10000d74 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next+0x96>

10000d7a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint>:
10000d7a:	1101                	addi	sp,sp,-32
10000d7c:	ce06                	sw	ra,28(sp)
10000d7e:	c22e                	sw	a1,4(sp)
10000d80:	c42a                	sw	a0,8(sp)
10000d82:	cc2e                	sw	a1,24(sp)
10000d84:	a009                	j	10000d86 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint+0xc>
10000d86:	4592                	lw	a1,4(sp)
10000d88:	45c8                	lw	a0,12(a1)
10000d8a:	41cc                	lw	a1,4(a1)
10000d8c:	00000097          	auipc	ra,0x0
10000d90:	106080e7          	jalr	262(ra) # 10000e92 <core::ptr::non_null::NonNull<T>::offset_from_unsigned>
10000d94:	c62a                	sw	a0,12(sp)
10000d96:	a009                	j	10000d98 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint+0x1e>
10000d98:	45a2                	lw	a1,8(sp)
10000d9a:	4532                	lw	a0,12(sp)
10000d9c:	ca2a                	sw	a0,20(sp)
10000d9e:	4605                	li	a2,1
10000da0:	c832                	sw	a2,16(sp)
10000da2:	c188                	sw	a0,0(a1)
10000da4:	4642                	lw	a2,16(sp)
10000da6:	4552                	lw	a0,20(sp)
10000da8:	c1d0                	sw	a2,4(a1)
10000daa:	c588                	sw	a0,8(a1)
10000dac:	40f2                	lw	ra,28(sp)
10000dae:	6105                	addi	sp,sp,32
10000db0:	8082                	ret

10000db2 <core::iter::traits::exact_size::ExactSizeIterator::len>:
10000db2:	711d                	addi	sp,sp,-96
10000db4:	ce86                	sw	ra,92(sp)
10000db6:	85aa                	mv	a1,a0
10000db8:	c0ae                	sw	a1,64(sp)
10000dba:	4501                	li	a0,0
10000dbc:	04a103a3          	sb	a0,71(sp)
10000dc0:	0808                	addi	a0,sp,16
10000dc2:	00000097          	auipc	ra,0x0
10000dc6:	fb8080e7          	jalr	-72(ra) # 10000d7a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint>
10000dca:	4542                	lw	a0,16(sp)
10000dcc:	c22a                	sw	a0,4(sp)
10000dce:	c4aa                	sw	a0,72(sp)
10000dd0:	4652                	lw	a2,20(sp)
10000dd2:	45e2                	lw	a1,24(sp)
10000dd4:	c432                	sw	a2,8(sp)
10000dd6:	c62e                	sw	a1,12(sp)
10000dd8:	002c                	addi	a1,sp,8
10000dda:	c6ae                	sw	a1,76(sp)
10000ddc:	d02a                	sw	a0,32(sp)
10000dde:	4505                	li	a0,1
10000de0:	ce2a                	sw	a0,28(sp)
10000de2:	0868                	addi	a0,sp,28
10000de4:	c8aa                	sw	a0,80(sp)
10000de6:	4522                	lw	a0,8(sp)
10000de8:	e901                	bnez	a0,10000df8 <core::iter::traits::exact_size::ExactSizeIterator::len+0x46>
10000dea:	a009                	j	10000dec <core::iter::traits::exact_size::ExactSizeIterator::len+0x3a>
10000dec:	4572                	lw	a0,28(sp)
10000dee:	00153513          	seqz	a0,a0
10000df2:	02a103a3          	sb	a0,39(sp)
10000df6:	a021                	j	10000dfe <core::iter::traits::exact_size::ExactSizeIterator::len+0x4c>
10000df8:	4572                	lw	a0,28(sp)
10000dfa:	c519                	beqz	a0,10000e08 <core::iter::traits::exact_size::ExactSizeIterator::len+0x56>
10000dfc:	a039                	j	10000e0a <core::iter::traits::exact_size::ExactSizeIterator::len+0x58>
10000dfe:	02714503          	lbu	a0,39(sp)
10000e02:	8905                	andi	a0,a0,1
10000e04:	ed05                	bnez	a0,10000e3c <core::iter::traits::exact_size::ExactSizeIterator::len+0x8a>
10000e06:	a831                	j	10000e22 <core::iter::traits::exact_size::ExactSizeIterator::len+0x70>
10000e08:	a829                	j	10000e22 <core::iter::traits::exact_size::ExactSizeIterator::len+0x70>
10000e0a:	0068                	addi	a0,sp,12
10000e0c:	caaa                	sw	a0,84(sp)
10000e0e:	1008                	addi	a0,sp,32
10000e10:	ccaa                	sw	a0,88(sp)
10000e12:	4532                	lw	a0,12(sp)
10000e14:	5582                	lw	a1,32(sp)
10000e16:	8d2d                	xor	a0,a0,a1
10000e18:	00153513          	seqz	a0,a0
10000e1c:	02a103a3          	sb	a0,39(sp)
10000e20:	bff9                	j	10000dfe <core::iter::traits::exact_size::ExactSizeIterator::len+0x4c>
10000e22:	4501                	li	a0,0
10000e24:	d42a                	sw	a0,40(sp)
10000e26:	1000b737          	lui	a4,0x1000b
10000e2a:	78c70713          	addi	a4,a4,1932 # 1000b78c <.Lanon.af308e74b4e7a0d74835f96bdbf61735.1>
10000e2e:	002c                	addi	a1,sp,8
10000e30:	0870                	addi	a2,sp,28
10000e32:	1034                	addi	a3,sp,40
10000e34:	00007097          	auipc	ra,0x7
10000e38:	f42080e7          	jalr	-190(ra) # 10007d76 <core::panicking::assert_failed>
10000e3c:	4512                	lw	a0,4(sp)
10000e3e:	40f6                	lw	ra,92(sp)
10000e40:	6125                	addi	sp,sp,96
10000e42:	8082                	ret

10000e44 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>:
10000e44:	7179                	addi	sp,sp,-48
10000e46:	d606                	sw	ra,44(sp)
10000e48:	c42a                	sw	a0,8(sp)
10000e4a:	cc2e                	sw	a1,24(sp)
10000e4c:	ce32                	sw	a2,28(sp)
10000e4e:	d22e                	sw	a1,36(sp)
10000e50:	d432                	sw	a2,40(sp)
10000e52:	0068                	addi	a0,sp,12
10000e54:	00006097          	auipc	ra,0x6
10000e58:	5de080e7          	jalr	1502(ra) # 10007432 <<T as alloc::slice::hack::ConvertVec>::to_vec>
10000e5c:	45a2                	lw	a1,8(sp)
10000e5e:	4552                	lw	a0,20(sp)
10000e60:	c588                	sw	a0,8(a1)
10000e62:	4542                	lw	a0,16(sp)
10000e64:	c1c8                	sw	a0,4(a1)
10000e66:	4532                	lw	a0,12(sp)
10000e68:	c188                	sw	a0,0(a1)
10000e6a:	50b2                	lw	ra,44(sp)
10000e6c:	6145                	addi	sp,sp,48
10000e6e:	8082                	ret

10000e70 <core::fmt::rt::Argument::new_display>:
10000e70:	1141                	addi	sp,sp,-16
10000e72:	c02e                	sw	a1,0(sp)
10000e74:	85aa                	mv	a1,a0
10000e76:	4502                	lw	a0,0(sp)
10000e78:	c62a                	sw	a0,12(sp)
10000e7a:	c22a                	sw	a0,4(sp)
10000e7c:	1000b537          	lui	a0,0x1000b
10000e80:	80c50513          	addi	a0,a0,-2036 # 1000a80c <core::fmt::num::imp::<impl core::fmt::Display for i32>::fmt>
10000e84:	c42a                	sw	a0,8(sp)
10000e86:	4522                	lw	a0,8(sp)
10000e88:	c1c8                	sw	a0,4(a1)
10000e8a:	4512                	lw	a0,4(sp)
10000e8c:	c188                	sw	a0,0(a1)
10000e8e:	0141                	addi	sp,sp,16
10000e90:	8082                	ret

10000e92 <core::ptr::non_null::NonNull<T>::offset_from_unsigned>:
10000e92:	7179                	addi	sp,sp,-48
10000e94:	d606                	sw	ra,44(sp)
10000e96:	c42e                	sw	a1,8(sp)
10000e98:	c62a                	sw	a0,12(sp)
10000e9a:	c82a                	sw	a0,16(sp)
10000e9c:	ca2e                	sw	a1,20(sp)
10000e9e:	cc2a                	sw	a0,24(sp)
10000ea0:	ce2e                	sw	a1,28(sp)
10000ea2:	d02a                	sw	a0,32(sp)
10000ea4:	a009                	j	10000ea6 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x14>
10000ea6:	45a2                	lw	a1,8(sp)
10000ea8:	4532                	lw	a0,12(sp)
10000eaa:	00001097          	auipc	ra,0x1
10000eae:	824080e7          	jalr	-2012(ra) # 100016ce <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check>
10000eb2:	a009                	j	10000eb4 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x22>
10000eb4:	02000513          	li	a0,32
10000eb8:	d22a                	sw	a0,36(sp)
10000eba:	a009                	j	10000ebc <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x2a>
10000ebc:	a009                	j	10000ebe <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x2c>
10000ebe:	4532                	lw	a0,12(sp)
10000ec0:	45a2                	lw	a1,8(sp)
10000ec2:	8d0d                	sub	a0,a0,a1
10000ec4:	8115                	srli	a0,a0,0x5
10000ec6:	d42a                	sw	a0,40(sp)
10000ec8:	5522                	lw	a0,40(sp)
10000eca:	50b2                	lw	ra,44(sp)
10000ecc:	6145                	addi	sp,sp,48
10000ece:	8082                	ret

10000ed0 <alloc::alloc::alloc_zeroed>:
10000ed0:	1101                	addi	sp,sp,-32
10000ed2:	ce06                	sw	ra,28(sp)
10000ed4:	c02a                	sw	a0,0(sp)
10000ed6:	c22e                	sw	a1,4(sp)
10000ed8:	1000f537          	lui	a0,0x1000f
10000edc:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000ee0:	c62a                	sw	a0,12(sp)
10000ee2:	a009                	j	10000ee4 <alloc::alloc::alloc_zeroed+0x14>
10000ee4:	1000f537          	lui	a0,0x1000f
10000ee8:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000eec:	4585                	li	a1,1
10000eee:	4601                	li	a2,0
10000ef0:	00000097          	auipc	ra,0x0
10000ef4:	24a080e7          	jalr	586(ra) # 1000113a <core::ptr::read_volatile::precondition_check>
10000ef8:	a009                	j	10000efa <alloc::alloc::alloc_zeroed+0x2a>
10000efa:	1000f537          	lui	a0,0x1000f
10000efe:	02154503          	lbu	a0,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000f02:	00a109a3          	sb	a0,19(sp)
10000f06:	858a                	mv	a1,sp
10000f08:	ca2e                	sw	a1,20(sp)
10000f0a:	4512                	lw	a0,4(sp)
10000f0c:	cc2e                	sw	a1,24(sp)
10000f0e:	4582                	lw	a1,0(sp)
10000f10:	c42e                	sw	a1,8(sp)
10000f12:	45a2                	lw	a1,8(sp)
10000f14:	00001097          	auipc	ra,0x1
10000f18:	99e080e7          	jalr	-1634(ra) # 100018b2 <__rust_alloc_zeroed>
10000f1c:	40f2                	lw	ra,28(sp)
10000f1e:	6105                	addi	sp,sp,32
10000f20:	8082                	ret

10000f22 <alloc::alloc::exchange_malloc>:
10000f22:	7179                	addi	sp,sp,-48
10000f24:	d606                	sw	ra,44(sp)
10000f26:	c02e                	sw	a1,0(sp)
10000f28:	c22a                	sw	a0,4(sp)
10000f2a:	c82a                	sw	a0,16(sp)
10000f2c:	ca2e                	sw	a1,20(sp)
10000f2e:	4505                	li	a0,1
10000f30:	cc2a                	sw	a0,24(sp)
10000f32:	a009                	j	10000f34 <alloc::alloc::exchange_malloc+0x12>
10000f34:	4582                	lw	a1,0(sp)
10000f36:	4512                	lw	a0,4(sp)
10000f38:	fffff097          	auipc	ra,0xfffff
10000f3c:	60a080e7          	jalr	1546(ra) # 10000542 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10000f40:	a009                	j	10000f42 <alloc::alloc::exchange_malloc+0x20>
10000f42:	4612                	lw	a2,4(sp)
10000f44:	4582                	lw	a1,0(sp)
10000f46:	ce2e                	sw	a1,28(sp)
10000f48:	d032                	sw	a2,32(sp)
10000f4a:	4505                	li	a0,1
10000f4c:	4681                	li	a3,0
10000f4e:	00000097          	auipc	ra,0x0
10000f52:	07e080e7          	jalr	126(ra) # 10000fcc <alloc::alloc::Global::alloc_impl>
10000f56:	c42a                	sw	a0,8(sp)
10000f58:	c62e                	sw	a1,12(sp)
10000f5a:	4522                	lw	a0,8(sp)
10000f5c:	c909                	beqz	a0,10000f6e <alloc::alloc::exchange_malloc+0x4c>
10000f5e:	a009                	j	10000f60 <alloc::alloc::exchange_malloc+0x3e>
10000f60:	4522                	lw	a0,8(sp)
10000f62:	45b2                	lw	a1,12(sp)
10000f64:	d22a                	sw	a0,36(sp)
10000f66:	d42e                	sw	a1,40(sp)
10000f68:	50b2                	lw	ra,44(sp)
10000f6a:	6145                	addi	sp,sp,48
10000f6c:	8082                	ret
10000f6e:	4592                	lw	a1,4(sp)
10000f70:	4502                	lw	a0,0(sp)
10000f72:	00007097          	auipc	ra,0x7
10000f76:	058080e7          	jalr	88(ra) # 10007fca <alloc::alloc::handle_alloc_error>

10000f7a <alloc::alloc::alloc>:
10000f7a:	1101                	addi	sp,sp,-32
10000f7c:	ce06                	sw	ra,28(sp)
10000f7e:	c02a                	sw	a0,0(sp)
10000f80:	c22e                	sw	a1,4(sp)
10000f82:	1000f537          	lui	a0,0x1000f
10000f86:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000f8a:	c62a                	sw	a0,12(sp)
10000f8c:	a009                	j	10000f8e <alloc::alloc::alloc+0x14>
10000f8e:	1000f537          	lui	a0,0x1000f
10000f92:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000f96:	4585                	li	a1,1
10000f98:	4601                	li	a2,0
10000f9a:	00000097          	auipc	ra,0x0
10000f9e:	1a0080e7          	jalr	416(ra) # 1000113a <core::ptr::read_volatile::precondition_check>
10000fa2:	a009                	j	10000fa4 <alloc::alloc::alloc+0x2a>
10000fa4:	1000f537          	lui	a0,0x1000f
10000fa8:	02154503          	lbu	a0,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
10000fac:	00a109a3          	sb	a0,19(sp)
10000fb0:	858a                	mv	a1,sp
10000fb2:	ca2e                	sw	a1,20(sp)
10000fb4:	4512                	lw	a0,4(sp)
10000fb6:	cc2e                	sw	a1,24(sp)
10000fb8:	4582                	lw	a1,0(sp)
10000fba:	c42e                	sw	a1,8(sp)
10000fbc:	45a2                	lw	a1,8(sp)
10000fbe:	00001097          	auipc	ra,0x1
10000fc2:	84a080e7          	jalr	-1974(ra) # 10001808 <__rust_alloc>
10000fc6:	40f2                	lw	ra,28(sp)
10000fc8:	6105                	addi	sp,sp,32
10000fca:	8082                	ret

10000fcc <alloc::alloc::Global::alloc_impl>:
10000fcc:	7175                	addi	sp,sp,-144
10000fce:	c706                	sw	ra,140(sp)
10000fd0:	8736                	mv	a4,a3
10000fd2:	ca3a                	sw	a4,20(sp)
10000fd4:	ce2e                	sw	a1,28(sp)
10000fd6:	d032                	sw	a2,32(sp)
10000fd8:	de2a                	sw	a0,60(sp)
10000fda:	04d10123          	sb	a3,66(sp)
10000fde:	4501                	li	a0,0
10000fe0:	c2aa                	sw	a0,68(sp)
10000fe2:	c4aa                	sw	a0,72(sp)
10000fe4:	0868                	addi	a0,sp,28
10000fe6:	caaa                	sw	a0,84(sp)
10000fe8:	5502                	lw	a0,32(sp)
10000fea:	cc2a                	sw	a0,24(sp)
10000fec:	ccaa                	sw	a0,88(sp)
10000fee:	ed11                	bnez	a0,1000100a <alloc::alloc::Global::alloc_impl+0x3e>
10000ff0:	a009                	j	10000ff2 <alloc::alloc::Global::alloc_impl+0x26>
10000ff2:	0868                	addi	a0,sp,28
10000ff4:	ceaa                	sw	a0,92(sp)
10000ff6:	4572                	lw	a0,28(sp)
10000ff8:	c62a                	sw	a0,12(sp)
10000ffa:	85aa                	mv	a1,a0
10000ffc:	c82e                	sw	a1,16(sp)
10000ffe:	d0aa                	sw	a0,96(sp)
10001000:	d2aa                	sw	a0,100(sp)
10001002:	d4aa                	sw	a0,104(sp)
10001004:	4501                	li	a0,0
10001006:	d6aa                	sw	a0,108(sp)
10001008:	a029                	j	10001012 <alloc::alloc::Global::alloc_impl+0x46>
1000100a:	4552                	lw	a0,20(sp)
1000100c:	8905                	andi	a0,a0,1
1000100e:	e915                	bnez	a0,10001042 <alloc::alloc::Global::alloc_impl+0x76>
10001010:	a00d                	j	10001032 <alloc::alloc::Global::alloc_impl+0x66>
10001012:	4542                	lw	a0,16(sp)
10001014:	fffff097          	auipc	ra,0xfffff
10001018:	4e8080e7          	jalr	1256(ra) # 100004fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
1000101c:	a009                	j	1000101e <alloc::alloc::Global::alloc_impl+0x52>
1000101e:	4532                	lw	a0,12(sp)
10001020:	d22a                	sw	a0,36(sp)
10001022:	4501                	li	a0,0
10001024:	d42a                	sw	a0,40(sp)
10001026:	a009                	j	10001028 <alloc::alloc::Global::alloc_impl+0x5c>
10001028:	5512                	lw	a0,36(sp)
1000102a:	55a2                	lw	a1,40(sp)
1000102c:	40ba                	lw	ra,140(sp)
1000102e:	6149                	addi	sp,sp,144
10001030:	8082                	ret
10001032:	4572                	lw	a0,28(sp)
10001034:	5582                	lw	a1,32(sp)
10001036:	00000097          	auipc	ra,0x0
1000103a:	f44080e7          	jalr	-188(ra) # 10000f7a <alloc::alloc::alloc>
1000103e:	d62a                	sw	a0,44(sp)
10001040:	a809                	j	10001052 <alloc::alloc::Global::alloc_impl+0x86>
10001042:	4572                	lw	a0,28(sp)
10001044:	5582                	lw	a1,32(sp)
10001046:	00000097          	auipc	ra,0x0
1000104a:	e8a080e7          	jalr	-374(ra) # 10000ed0 <alloc::alloc::alloc_zeroed>
1000104e:	d62a                	sw	a0,44(sp)
10001050:	a009                	j	10001052 <alloc::alloc::Global::alloc_impl+0x86>
10001052:	5532                	lw	a0,44(sp)
10001054:	c42a                	sw	a0,8(sp)
10001056:	d8aa                	sw	a0,112(sp)
10001058:	ed19                	bnez	a0,10001076 <alloc::alloc::Global::alloc_impl+0xaa>
1000105a:	a009                	j	1000105c <alloc::alloc::Global::alloc_impl+0x90>
1000105c:	4501                	li	a0,0
1000105e:	dc2a                	sw	a0,56(sp)
10001060:	da2a                	sw	a0,52(sp)
10001062:	1000b537          	lui	a0,0x1000b
10001066:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
1000106a:	e1c50513          	addi	a0,a0,-484
1000106e:	4148                	lw	a0,4(a0)
10001070:	d22e                	sw	a1,36(sp)
10001072:	d42a                	sw	a0,40(sp)
10001074:	bf55                	j	10001028 <alloc::alloc::Global::alloc_impl+0x5c>
10001076:	a009                	j	10001078 <alloc::alloc::Global::alloc_impl+0xac>
10001078:	4522                	lw	a0,8(sp)
1000107a:	fffff097          	auipc	ra,0xfffff
1000107e:	482080e7          	jalr	1154(ra) # 100004fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
10001082:	a009                	j	10001084 <alloc::alloc::Global::alloc_impl+0xb8>
10001084:	4562                	lw	a0,24(sp)
10001086:	45a2                	lw	a1,8(sp)
10001088:	dc2e                	sw	a1,56(sp)
1000108a:	55e2                	lw	a1,56(sp)
1000108c:	daae                	sw	a1,116(sp)
1000108e:	da2e                	sw	a1,52(sp)
10001090:	55d2                	lw	a1,52(sp)
10001092:	dcae                	sw	a1,120(sp)
10001094:	d82e                	sw	a1,48(sp)
10001096:	55c2                	lw	a1,48(sp)
10001098:	c22e                	sw	a1,4(sp)
1000109a:	deae                	sw	a1,124(sp)
1000109c:	c12e                	sw	a1,128(sp)
1000109e:	c32e                	sw	a1,132(sp)
100010a0:	c52a                	sw	a0,136(sp)
100010a2:	a009                	j	100010a4 <alloc::alloc::Global::alloc_impl+0xd8>
100010a4:	4512                	lw	a0,4(sp)
100010a6:	fffff097          	auipc	ra,0xfffff
100010aa:	456080e7          	jalr	1110(ra) # 100004fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
100010ae:	a009                	j	100010b0 <alloc::alloc::Global::alloc_impl+0xe4>
100010b0:	4562                	lw	a0,24(sp)
100010b2:	4592                	lw	a1,4(sp)
100010b4:	d22e                	sw	a1,36(sp)
100010b6:	d42a                	sw	a0,40(sp)
100010b8:	bf85                	j	10001028 <alloc::alloc::Global::alloc_impl+0x5c>

100010ba <freertos_rust::task::TaskBuilder::start>:
100010ba:	1101                	addi	sp,sp,-32
100010bc:	ce06                	sw	ra,28(sp)
100010be:	c42e                	sw	a1,8(sp)
100010c0:	85aa                	mv	a1,a0
100010c2:	4522                	lw	a0,8(sp)
100010c4:	c62e                	sw	a1,12(sp)
100010c6:	ca2a                	sw	a0,20(sp)
100010c8:	00000097          	auipc	ra,0x0
100010cc:	43e080e7          	jalr	1086(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
100010d0:	4722                	lw	a4,8(sp)
100010d2:	862a                	mv	a2,a0
100010d4:	4532                	lw	a0,12(sp)
100010d6:	c832                	sw	a2,16(sp)
100010d8:	862e                	mv	a2,a1
100010da:	45c2                	lw	a1,16(sp)
100010dc:	00c75683          	lhu	a3,12(a4)
100010e0:	00e74703          	lbu	a4,14(a4)
100010e4:	00000097          	auipc	ra,0x0
100010e8:	00e080e7          	jalr	14(ra) # 100010f2 <freertos_rust::task::Task::spawn>
100010ec:	40f2                	lw	ra,28(sp)
100010ee:	6105                	addi	sp,sp,32
100010f0:	8082                	ret

100010f2 <freertos_rust::task::Task::spawn>:
100010f2:	7179                	addi	sp,sp,-48
100010f4:	d606                	sw	ra,44(sp)
100010f6:	cc3a                	sw	a4,24(sp)
100010f8:	ca36                	sw	a3,20(sp)
100010fa:	c832                	sw	a2,16(sp)
100010fc:	c62e                	sw	a1,12(sp)
100010fe:	ce2a                	sw	a0,28(sp)
10001100:	d02e                	sw	a1,32(sp)
10001102:	d232                	sw	a2,36(sp)
10001104:	02d11423          	sh	a3,40(sp)
10001108:	02e10523          	sb	a4,42(sp)
1000110c:	4501                	li	a0,0
1000110e:	4585                	li	a1,1
10001110:	00000097          	auipc	ra,0x0
10001114:	e12080e7          	jalr	-494(ra) # 10000f22 <alloc::alloc::exchange_malloc>
10001118:	46b2                	lw	a3,12(sp)
1000111a:	4742                	lw	a4,16(sp)
1000111c:	47d2                	lw	a5,20(sp)
1000111e:	4862                	lw	a6,24(sp)
10001120:	85aa                	mv	a1,a0
10001122:	4572                	lw	a0,28(sp)
10001124:	1000b637          	lui	a2,0x1000b
10001128:	79c60613          	addi	a2,a2,1948 # 1000b79c <.Lanon.13a84132cb438d4e6d8a11f6b03852cd.0>
1000112c:	00006097          	auipc	ra,0x6
10001130:	ac2080e7          	jalr	-1342(ra) # 10006bee <freertos_rust::task::Task::spawn_inner>
10001134:	50b2                	lw	ra,44(sp)
10001136:	6145                	addi	sp,sp,48
10001138:	8082                	ret

1000113a <core::ptr::read_volatile::precondition_check>:
1000113a:	7139                	addi	sp,sp,-64
1000113c:	c42e                	sw	a1,8(sp)
1000113e:	c62a                	sw	a0,12(sp)
10001140:	86b2                	mv	a3,a2
10001142:	c836                	sw	a3,16(sp)
10001144:	d62a                	sw	a0,44(sp)
10001146:	d82e                	sw	a1,48(sp)
10001148:	02c10ba3          	sb	a2,55(sp)
1000114c:	1000b537          	lui	a0,0x1000b
10001150:	7d850513          	addi	a0,a0,2008 # 1000b7d8 <.Lanon.e147746fb6201bd1d4020555f18bfaa2.1>
10001154:	dc2a                	sw	a0,56(sp)
10001156:	0015d513          	srli	a0,a1,0x1
1000115a:	55555637          	lui	a2,0x55555
1000115e:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10001162:	8d71                	and	a0,a0,a2
10001164:	8d89                	sub	a1,a1,a0
10001166:	33333537          	lui	a0,0x33333
1000116a:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
1000116e:	00c5f533          	and	a0,a1,a2
10001172:	8189                	srli	a1,a1,0x2
10001174:	8df1                	and	a1,a1,a2
10001176:	952e                	add	a0,a0,a1
10001178:	00455593          	srli	a1,a0,0x4
1000117c:	952e                	add	a0,a0,a1
1000117e:	0f0f15b7          	lui	a1,0xf0f1
10001182:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10001186:	8d6d                	and	a0,a0,a1
10001188:	010105b7          	lui	a1,0x1010
1000118c:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10001190:	02b50533          	mul	a0,a0,a1
10001194:	8161                	srli	a0,a0,0x18
10001196:	de2a                	sw	a0,60(sp)
10001198:	5572                	lw	a0,60(sp)
1000119a:	4585                	li	a1,1
1000119c:	00b51b63          	bne	a0,a1,100011b2 <core::ptr::read_volatile::precondition_check+0x78>
100011a0:	a009                	j	100011a2 <core::ptr::read_volatile::precondition_check+0x68>
100011a2:	4532                	lw	a0,12(sp)
100011a4:	45a2                	lw	a1,8(sp)
100011a6:	862a                	mv	a2,a0
100011a8:	c232                	sw	a2,4(sp)
100011aa:	15fd                	addi	a1,a1,-1
100011ac:	8d6d                	and	a0,a0,a1
100011ae:	cd1d                	beqz	a0,100011ec <core::ptr::read_volatile::precondition_check+0xb2>
100011b0:	a091                	j	100011f4 <core::ptr::read_volatile::precondition_check+0xba>
100011b2:	1000b537          	lui	a0,0x1000b
100011b6:	7d850513          	addi	a0,a0,2008 # 1000b7d8 <.Lanon.e147746fb6201bd1d4020555f18bfaa2.1>
100011ba:	ca2a                	sw	a0,20(sp)
100011bc:	4505                	li	a0,1
100011be:	cc2a                	sw	a0,24(sp)
100011c0:	1000b537          	lui	a0,0x1000b
100011c4:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100011c8:	e1c50513          	addi	a0,a0,-484
100011cc:	4148                	lw	a0,4(a0)
100011ce:	d22e                	sw	a1,36(sp)
100011d0:	d42a                	sw	a0,40(sp)
100011d2:	4511                	li	a0,4
100011d4:	ce2a                	sw	a0,28(sp)
100011d6:	4501                	li	a0,0
100011d8:	d02a                	sw	a0,32(sp)
100011da:	1000c5b7          	lui	a1,0x1000c
100011de:	93c58593          	addi	a1,a1,-1732 # 1000b93c <.Lanon.e147746fb6201bd1d4020555f18bfaa2.5>
100011e2:	0848                	addi	a0,sp,20
100011e4:	00007097          	auipc	ra,0x7
100011e8:	684080e7          	jalr	1668(ra) # 10008868 <core::panicking::panic_fmt>
100011ec:	4542                	lw	a0,16(sp)
100011ee:	8905                	andi	a0,a0,1
100011f0:	e511                	bnez	a0,100011fc <core::ptr::read_volatile::precondition_check+0xc2>
100011f2:	a011                	j	100011f6 <core::ptr::read_volatile::precondition_check+0xbc>
100011f4:	a029                	j	100011fe <core::ptr::read_volatile::precondition_check+0xc4>
100011f6:	4512                	lw	a0,4(sp)
100011f8:	ed09                	bnez	a0,10001212 <core::ptr::read_volatile::precondition_check+0xd8>
100011fa:	a011                	j	100011fe <core::ptr::read_volatile::precondition_check+0xc4>
100011fc:	a819                	j	10001212 <core::ptr::read_volatile::precondition_check+0xd8>
100011fe:	1000b537          	lui	a0,0x1000b
10001202:	7e050513          	addi	a0,a0,2016 # 1000b7e0 <.Lanon.e147746fb6201bd1d4020555f18bfaa2.2>
10001206:	0e300593          	li	a1,227
1000120a:	00007097          	auipc	ra,0x7
1000120e:	70a080e7          	jalr	1802(ra) # 10008914 <core::panicking::panic_nounwind>
10001212:	6121                	addi	sp,sp,64
10001214:	8082                	ret

10001216 <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt>:
10001216:	1101                	addi	sp,sp,-32
10001218:	ce06                	sw	ra,28(sp)
1000121a:	c22e                	sw	a1,4(sp)
1000121c:	ca2a                	sw	a0,20(sp)
1000121e:	cc2e                	sw	a1,24(sp)
10001220:	00054503          	lbu	a0,0(a0)
10001224:	c42a                	sw	a0,8(sp)
10001226:	4522                	lw	a0,8(sp)
10001228:	050a                	slli	a0,a0,0x2
1000122a:	1000c5b7          	lui	a1,0x1000c
1000122e:	94c58593          	addi	a1,a1,-1716 # 1000b94c <.LJTI0_0>
10001232:	952e                	add	a0,a0,a1
10001234:	4108                	lw	a0,0(a0)
10001236:	8502                	jr	a0
10001238:	0000                	unimp
1000123a:	1000c537          	lui	a0,0x1000c
1000123e:	97450513          	addi	a0,a0,-1676 # 1000b974 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0>
10001242:	c62a                	sw	a0,12(sp)
10001244:	452d                	li	a0,11
10001246:	c82a                	sw	a0,16(sp)
10001248:	a849                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000124a:	1000c537          	lui	a0,0x1000c
1000124e:	9d050513          	addi	a0,a0,-1584 # 1000b9d0 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0+0x5c>
10001252:	c62a                	sw	a0,12(sp)
10001254:	4541                	li	a0,16
10001256:	c82a                	sw	a0,16(sp)
10001258:	a049                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000125a:	1000c537          	lui	a0,0x1000c
1000125e:	a0050513          	addi	a0,a0,-1536 # 1000ba00 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.2>
10001262:	c62a                	sw	a0,12(sp)
10001264:	454d                	li	a0,19
10001266:	c82a                	sw	a0,16(sp)
10001268:	a88d                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000126a:	1000c537          	lui	a0,0x1000c
1000126e:	a1350513          	addi	a0,a0,-1517 # 1000ba13 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.3>
10001272:	c62a                	sw	a0,12(sp)
10001274:	4531                	li	a0,12
10001276:	c82a                	sw	a0,16(sp)
10001278:	a08d                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000127a:	1000c537          	lui	a0,0x1000c
1000127e:	a1f50513          	addi	a0,a0,-1505 # 1000ba1f <.Lanon.046d06402e64a7bb462b504c0ac5bdde.4>
10001282:	c62a                	sw	a0,12(sp)
10001284:	451d                	li	a0,7
10001286:	c82a                	sw	a0,16(sp)
10001288:	a889                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000128a:	1000c537          	lui	a0,0x1000c
1000128e:	a2650513          	addi	a0,a0,-1498 # 1000ba26 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.5>
10001292:	c62a                	sw	a0,12(sp)
10001294:	4525                	li	a0,9
10001296:	c82a                	sw	a0,16(sp)
10001298:	a089                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
1000129a:	1000c537          	lui	a0,0x1000c
1000129e:	a2f50513          	addi	a0,a0,-1489 # 1000ba2f <.Lanon.046d06402e64a7bb462b504c0ac5bdde.6>
100012a2:	c62a                	sw	a0,12(sp)
100012a4:	4555                	li	a0,21
100012a6:	c82a                	sw	a0,16(sp)
100012a8:	a80d                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100012aa:	1000c537          	lui	a0,0x1000c
100012ae:	a4450513          	addi	a0,a0,-1468 # 1000ba44 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.7>
100012b2:	c62a                	sw	a0,12(sp)
100012b4:	4531                	li	a0,12
100012b6:	c82a                	sw	a0,16(sp)
100012b8:	a00d                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100012ba:	1000c537          	lui	a0,0x1000c
100012be:	9a050513          	addi	a0,a0,-1632 # 1000b9a0 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0+0x2c>
100012c2:	c62a                	sw	a0,12(sp)
100012c4:	4541                	li	a0,16
100012c6:	c82a                	sw	a0,16(sp)
100012c8:	a809                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100012ca:	1000c537          	lui	a0,0x1000c
100012ce:	a5050513          	addi	a0,a0,-1456 # 1000ba50 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.9>
100012d2:	c62a                	sw	a0,12(sp)
100012d4:	4551                	li	a0,20
100012d6:	c82a                	sw	a0,16(sp)
100012d8:	a009                	j	100012da <<freertos_rust::base::FreeRtosError as core::fmt::Debug>::fmt+0xc4>
100012da:	4512                	lw	a0,4(sp)
100012dc:	45b2                	lw	a1,12(sp)
100012de:	4642                	lw	a2,16(sp)
100012e0:	00008097          	auipc	ra,0x8
100012e4:	244080e7          	jalr	580(ra) # 10009524 <core::fmt::Formatter::write_str>
100012e8:	40f2                	lw	ra,28(sp)
100012ea:	6105                	addi	sp,sp,32
100012ec:	8082                	ret

100012ee <alloc::fmt::format>:
100012ee:	711d                	addi	sp,sp,-96
100012f0:	ce86                	sw	ra,92(sp)
100012f2:	c42e                	sw	a1,8(sp)
100012f4:	c62a                	sw	a0,12(sp)
100012f6:	c4ae                	sw	a1,72(sp)
100012f8:	4188                	lw	a0,0(a1)
100012fa:	c82a                	sw	a0,16(sp)
100012fc:	41c8                	lw	a0,4(a1)
100012fe:	ca2a                	sw	a0,20(sp)
10001300:	45cc                	lw	a1,12(a1)
10001302:	cc2e                	sw	a1,24(sp)
10001304:	e509                	bnez	a0,1000130e <alloc::fmt::format+0x20>
10001306:	a009                	j	10001308 <alloc::fmt::format+0x1a>
10001308:	4562                	lw	a0,24(sp)
1000130a:	c519                	beqz	a0,10001318 <alloc::fmt::format+0x2a>
1000130c:	a839                	j	1000132a <alloc::fmt::format+0x3c>
1000130e:	4552                	lw	a0,20(sp)
10001310:	4585                	li	a1,1
10001312:	06b50963          	beq	a0,a1,10001384 <alloc::fmt::format+0x96>
10001316:	a811                	j	1000132a <alloc::fmt::format+0x3c>
10001318:	4522                	lw	a0,8(sp)
1000131a:	4585                	li	a1,1
1000131c:	ce2e                	sw	a1,28(sp)
1000131e:	4581                	li	a1,0
10001320:	d02e                	sw	a1,32(sp)
10001322:	d22a                	sw	a0,36(sp)
10001324:	5512                	lw	a0,36(sp)
10001326:	c0aa                	sw	a0,64(sp)
10001328:	a0a1                	j	10001370 <alloc::fmt::format+0x82>
1000132a:	4532                	lw	a0,12(sp)
1000132c:	45a2                	lw	a1,8(sp)
1000132e:	1000b637          	lui	a2,0x1000b
10001332:	e1c62683          	lw	a3,-484(a2) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10001336:	e1c60613          	addi	a2,a2,-484
1000133a:	4250                	lw	a2,4(a2)
1000133c:	ce36                	sw	a3,28(sp)
1000133e:	d032                	sw	a2,32(sp)
10001340:	d22e                	sw	a1,36(sp)
10001342:	5592                	lw	a1,36(sp)
10001344:	c0ae                	sw	a1,64(sp)
10001346:	5592                	lw	a1,36(sp)
10001348:	ccae                	sw	a1,88(sp)
1000134a:	5592                	lw	a1,36(sp)
1000134c:	49d0                	lw	a2,20(a1)
1000134e:	de32                	sw	a2,60(sp)
10001350:	4990                	lw	a2,16(a1)
10001352:	dc32                	sw	a2,56(sp)
10001354:	45d0                	lw	a2,12(a1)
10001356:	da32                	sw	a2,52(sp)
10001358:	4590                	lw	a2,8(a1)
1000135a:	d832                	sw	a2,48(sp)
1000135c:	41d0                	lw	a2,4(a1)
1000135e:	d632                	sw	a2,44(sp)
10001360:	418c                	lw	a1,0(a1)
10001362:	d42e                	sw	a1,40(sp)
10001364:	102c                	addi	a1,sp,40
10001366:	00007097          	auipc	ra,0x7
1000136a:	d26080e7          	jalr	-730(ra) # 1000808c <alloc::fmt::format::format_inner>
1000136e:	a80d                	j	100013a0 <alloc::fmt::format+0xb2>
10001370:	4532                	lw	a0,12(sp)
10001372:	45f2                	lw	a1,28(sp)
10001374:	5602                	lw	a2,32(sp)
10001376:	c8ae                	sw	a1,80(sp)
10001378:	cab2                	sw	a2,84(sp)
1000137a:	00000097          	auipc	ra,0x0
1000137e:	25e080e7          	jalr	606(ra) # 100015d8 <core::ops::function::FnOnce::call_once>
10001382:	a839                	j	100013a0 <alloc::fmt::format+0xb2>
10001384:	4562                	lw	a0,24(sp)
10001386:	f155                	bnez	a0,1000132a <alloc::fmt::format+0x3c>
10001388:	a009                	j	1000138a <alloc::fmt::format+0x9c>
1000138a:	4522                	lw	a0,8(sp)
1000138c:	45c2                	lw	a1,16(sp)
1000138e:	c6ae                	sw	a1,76(sp)
10001390:	4190                	lw	a2,0(a1)
10001392:	41cc                	lw	a1,4(a1)
10001394:	ce32                	sw	a2,28(sp)
10001396:	d02e                	sw	a1,32(sp)
10001398:	d22a                	sw	a0,36(sp)
1000139a:	5512                	lw	a0,36(sp)
1000139c:	c0aa                	sw	a0,64(sp)
1000139e:	bfc9                	j	10001370 <alloc::fmt::format+0x82>
100013a0:	40f6                	lw	ra,92(sp)
100013a2:	6125                	addi	sp,sp,96
100013a4:	8082                	ret

100013a6 <alloc::string::String::new>:
100013a6:	1141                	addi	sp,sp,-16
100013a8:	85aa                	mv	a1,a0
100013aa:	4501                	li	a0,0
100013ac:	c22a                	sw	a0,4(sp)
100013ae:	4605                	li	a2,1
100013b0:	c432                	sw	a2,8(sp)
100013b2:	c62a                	sw	a0,12(sp)
100013b4:	4532                	lw	a0,12(sp)
100013b6:	c588                	sw	a0,8(a1)
100013b8:	4522                	lw	a0,8(sp)
100013ba:	c1c8                	sw	a0,4(a1)
100013bc:	4512                	lw	a0,4(sp)
100013be:	c188                	sw	a0,0(a1)
100013c0:	0141                	addi	sp,sp,16
100013c2:	8082                	ret

100013c4 <alloc::string::String::push>:
100013c4:	7175                	addi	sp,sp,-144
100013c6:	c706                	sw	ra,140(sp)
100013c8:	ca2e                	sw	a1,20(sp)
100013ca:	cc2a                	sw	a0,24(sp)
100013cc:	d02a                	sw	a0,32(sp)
100013ce:	d22e                	sw	a1,36(sp)
100013d0:	4505                	li	a0,1
100013d2:	d42a                	sw	a0,40(sp)
100013d4:	d62e                	sw	a1,44(sp)
100013d6:	08000513          	li	a0,128
100013da:	00a5e763          	bltu	a1,a0,100013e8 <alloc::string::String::push+0x24>
100013de:	a009                	j	100013e0 <alloc::string::String::push+0x1c>
100013e0:	4552                	lw	a0,20(sp)
100013e2:	812d                	srli	a0,a0,0xb
100013e4:	c51d                	beqz	a0,10001412 <alloc::string::String::push+0x4e>
100013e6:	a015                	j	1000140a <alloc::string::String::push+0x46>
100013e8:	45e2                	lw	a1,24(sp)
100013ea:	4552                	lw	a0,20(sp)
100013ec:	d6ae                	sw	a1,108(sp)
100013ee:	862a                	mv	a2,a0
100013f0:	c632                	sw	a2,12(sp)
100013f2:	06a109a3          	sb	a0,115(sp)
100013f6:	4588                	lw	a0,8(a1)
100013f8:	c82a                	sw	a0,16(sp)
100013fa:	daaa                	sw	a0,116(sp)
100013fc:	dcae                	sw	a1,120(sp)
100013fe:	deae                	sw	a1,124(sp)
10001400:	418c                	lw	a1,0(a1)
10001402:	c12e                	sw	a1,128(sp)
10001404:	06b50663          	beq	a0,a1,10001470 <alloc::string::String::push+0xac>
10001408:	a09d                	j	1000146e <alloc::string::String::push+0xaa>
1000140a:	4552                	lw	a0,20(sp)
1000140c:	8141                	srli	a0,a0,0x10
1000140e:	c501                	beqz	a0,10001416 <alloc::string::String::push+0x52>
10001410:	a011                	j	10001414 <alloc::string::String::push+0x50>
10001412:	a019                	j	10001418 <alloc::string::String::push+0x54>
10001414:	a011                	j	10001418 <alloc::string::String::push+0x54>
10001416:	a009                	j	10001418 <alloc::string::String::push+0x54>
10001418:	45e2                	lw	a1,24(sp)
1000141a:	4552                	lw	a0,20(sp)
1000141c:	d82e                	sw	a1,48(sp)
1000141e:	4581                	li	a1,0
10001420:	ce2e                	sw	a1,28(sp)
10001422:	086c                	addi	a1,sp,28
10001424:	da2e                	sw	a1,52(sp)
10001426:	4611                	li	a2,4
10001428:	dc32                	sw	a2,56(sp)
1000142a:	fffff097          	auipc	ra,0xfffff
1000142e:	eda080e7          	jalr	-294(ra) # 10000304 <core::char::methods::encode_utf8_raw>
10001432:	862a                	mv	a2,a0
10001434:	4562                	lw	a0,24(sp)
10001436:	c432                	sw	a2,8(sp)
10001438:	862e                	mv	a2,a1
1000143a:	45a2                	lw	a1,8(sp)
1000143c:	de2e                	sw	a1,60(sp)
1000143e:	c0b2                	sw	a2,64(sp)
10001440:	c2ae                	sw	a1,68(sp)
10001442:	c4b2                	sw	a2,72(sp)
10001444:	c6ae                	sw	a1,76(sp)
10001446:	c8b2                	sw	a2,80(sp)
10001448:	cab2                	sw	a2,84(sp)
1000144a:	ccae                	sw	a1,88(sp)
1000144c:	ceb2                	sw	a2,92(sp)
1000144e:	d0ae                	sw	a1,96(sp)
10001450:	d2ae                	sw	a1,100(sp)
10001452:	962e                	add	a2,a2,a1
10001454:	d4b2                	sw	a2,104(sp)
10001456:	1000c6b7          	lui	a3,0x1000c
1000145a:	ad868693          	addi	a3,a3,-1320 # 1000bad8 <.Lanon.e2fa3866cb1a6af0528c193eaa23eec8.1>
1000145e:	00004097          	auipc	ra,0x4
10001462:	23a080e7          	jalr	570(ra) # 10005698 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend>
10001466:	a009                	j	10001468 <alloc::string::String::push+0xa4>
10001468:	40ba                	lw	ra,140(sp)
1000146a:	6149                	addi	sp,sp,144
1000146c:	8082                	ret
1000146e:	a819                	j	10001484 <alloc::string::String::push+0xc0>
10001470:	4562                	lw	a0,24(sp)
10001472:	1000c5b7          	lui	a1,0x1000c
10001476:	ae858593          	addi	a1,a1,-1304 # 1000bae8 <.Lanon.e2fa3866cb1a6af0528c193eaa23eec8.2>
1000147a:	00007097          	auipc	ra,0x7
1000147e:	984080e7          	jalr	-1660(ra) # 10007dfe <alloc::raw_vec::RawVec<T,A>::grow_one>
10001482:	a009                	j	10001484 <alloc::string::String::push+0xc0>
10001484:	45e2                	lw	a1,24(sp)
10001486:	4542                	lw	a0,16(sp)
10001488:	4632                	lw	a2,12(sp)
1000148a:	41d4                	lw	a3,4(a1)
1000148c:	c336                	sw	a3,132(sp)
1000148e:	96aa                	add	a3,a3,a0
10001490:	c536                	sw	a3,136(sp)
10001492:	00c68023          	sb	a2,0(a3)
10001496:	0505                	addi	a0,a0,1
10001498:	c588                	sw	a0,8(a1)
1000149a:	b7f9                	j	10001468 <alloc::string::String::push+0xa4>

1000149c <alloc::string::String::as_str>:
1000149c:	7179                	addi	sp,sp,-48
1000149e:	d606                	sw	ra,44(sp)
100014a0:	ca2a                	sw	a0,20(sp)
100014a2:	cc2a                	sw	a0,24(sp)
100014a4:	414c                	lw	a1,4(a0)
100014a6:	c62e                	sw	a1,12(sp)
100014a8:	ce2e                	sw	a1,28(sp)
100014aa:	4508                	lw	a0,8(a0)
100014ac:	c82a                	sw	a0,16(sp)
100014ae:	d02a                	sw	a0,32(sp)
100014b0:	a009                	j	100014b2 <alloc::string::String::as_str+0x16>
100014b2:	46c2                	lw	a3,16(sp)
100014b4:	4532                	lw	a0,12(sp)
100014b6:	4605                	li	a2,1
100014b8:	85b2                	mv	a1,a2
100014ba:	fffff097          	auipc	ra,0xfffff
100014be:	5d4080e7          	jalr	1492(ra) # 10000a8e <core::slice::raw::from_raw_parts::precondition_check>
100014c2:	a009                	j	100014c4 <alloc::string::String::as_str+0x28>
100014c4:	45c2                	lw	a1,16(sp)
100014c6:	4532                	lw	a0,12(sp)
100014c8:	d22a                	sw	a0,36(sp)
100014ca:	d42e                	sw	a1,40(sp)
100014cc:	50b2                	lw	ra,44(sp)
100014ce:	6145                	addi	sp,sp,48
100014d0:	8082                	ret

100014d2 <alloc::string::String::push_str>:
100014d2:	7139                	addi	sp,sp,-64
100014d4:	de06                	sw	ra,60(sp)
100014d6:	c62a                	sw	a0,12(sp)
100014d8:	c82e                	sw	a1,16(sp)
100014da:	ca32                	sw	a2,20(sp)
100014dc:	cc2a                	sw	a0,24(sp)
100014de:	ce2e                	sw	a1,28(sp)
100014e0:	d032                	sw	a2,32(sp)
100014e2:	d232                	sw	a2,36(sp)
100014e4:	d42e                	sw	a1,40(sp)
100014e6:	d632                	sw	a2,44(sp)
100014e8:	d82e                	sw	a1,48(sp)
100014ea:	da2e                	sw	a1,52(sp)
100014ec:	962e                	add	a2,a2,a1
100014ee:	dc32                	sw	a2,56(sp)
100014f0:	1000c6b7          	lui	a3,0x1000c
100014f4:	af868693          	addi	a3,a3,-1288 # 1000baf8 <.Lanon.e2fa3866cb1a6af0528c193eaa23eec8.3>
100014f8:	00004097          	auipc	ra,0x4
100014fc:	1a0080e7          	jalr	416(ra) # 10005698 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend>
10001500:	50f2                	lw	ra,60(sp)
10001502:	6121                	addi	sp,sp,64
10001504:	8082                	ret

10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>:
10001506:	1141                	addi	sp,sp,-16
10001508:	c606                	sw	ra,12(sp)
1000150a:	c42a                	sw	a0,8(sp)
1000150c:	00000097          	auipc	ra,0x0
10001510:	f90080e7          	jalr	-112(ra) # 1000149c <alloc::string::String::as_str>
10001514:	40b2                	lw	ra,12(sp)
10001516:	0141                	addi	sp,sp,16
10001518:	8082                	ret

1000151a <<i32 as core::iter::range::Step>::forward_unchecked>:
1000151a:	7179                	addi	sp,sp,-48
1000151c:	d606                	sw	ra,44(sp)
1000151e:	ca2a                	sw	a0,20(sp)
10001520:	cc2e                	sw	a1,24(sp)
10001522:	ce2e                	sw	a1,28(sp)
10001524:	00b506b3          	add	a3,a0,a1
10001528:	c436                	sw	a3,8(sp)
1000152a:	00a6a633          	slt	a2,a3,a0
1000152e:	0005a593          	slti	a1,a1,0
10001532:	00c5c533          	xor	a0,a1,a2
10001536:	d036                	sw	a3,32(sp)
10001538:	02c103a3          	sb	a2,39(sp)
1000153c:	00b51c63          	bne	a0,a1,10001554 <<i32 as core::iter::range::Step>::forward_unchecked+0x3a>
10001540:	a009                	j	10001542 <<i32 as core::iter::range::Step>::forward_unchecked+0x28>
10001542:	4522                	lw	a0,8(sp)
10001544:	c82a                	sw	a0,16(sp)
10001546:	4505                	li	a0,1
10001548:	c62a                	sw	a0,12(sp)
1000154a:	4542                	lw	a0,16(sp)
1000154c:	d42a                	sw	a0,40(sp)
1000154e:	50b2                	lw	ra,44(sp)
10001550:	6145                	addi	sp,sp,48
10001552:	8082                	ret
10001554:	1000b537          	lui	a0,0x1000b
10001558:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
1000155c:	e1c50513          	addi	a0,a0,-484
10001560:	4148                	lw	a0,4(a0)
10001562:	c62e                	sw	a1,12(sp)
10001564:	c82a                	sw	a0,16(sp)
10001566:	fffff097          	auipc	ra,0xfffff
1000156a:	3da080e7          	jalr	986(ra) # 10000940 <core::hint::unreachable_unchecked::precondition_check>
	...

10001570 <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop>:
10001570:	7139                	addi	sp,sp,-64
10001572:	de06                	sw	ra,60(sp)
10001574:	85aa                	mv	a1,a0
10001576:	d02e                	sw	a1,32(sp)
10001578:	4188                	lw	a0,0(a1)
1000157a:	0541                	addi	a0,a0,16
1000157c:	d42a                	sw	a0,40(sp)
1000157e:	4188                	lw	a0,0(a1)
10001580:	4108                	lw	a0,0(a0)
10001582:	c62a                	sw	a0,12(sp)
10001584:	d62a                	sw	a0,44(sp)
10001586:	418c                	lw	a1,0(a1)
10001588:	458c                	lw	a1,8(a1)
1000158a:	c82e                	sw	a1,16(sp)
1000158c:	d82e                	sw	a1,48(sp)
1000158e:	da2a                	sw	a0,52(sp)
10001590:	a009                	j	10001592 <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop+0x22>
10001592:	4542                	lw	a0,16(sp)
10001594:	ce2a                	sw	a0,28(sp)
10001596:	a009                	j	10001598 <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop+0x28>
10001598:	4532                	lw	a0,12(sp)
1000159a:	45f2                	lw	a1,28(sp)
1000159c:	dc2e                	sw	a1,56(sp)
1000159e:	ca2e                	sw	a1,20(sp)
100015a0:	cc2a                	sw	a0,24(sp)
100015a2:	0848                	addi	a0,sp,20
100015a4:	00000097          	auipc	ra,0x0
100015a8:	08a080e7          	jalr	138(ra) # 1000162e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<freertos_rust::task::FreeRtosTaskStatus>>>
100015ac:	50f2                	lw	ra,60(sp)
100015ae:	6121                	addi	sp,sp,64
100015b0:	8082                	ret

100015b2 <core::ops::function::FnOnce::call_once{{vtable.shim}}>:
100015b2:	1141                	addi	sp,sp,-16
100015b4:	c606                	sw	ra,12(sp)
100015b6:	c42a                	sw	a0,8(sp)
100015b8:	00000097          	auipc	ra,0x0
100015bc:	00e080e7          	jalr	14(ra) # 100015c6 <core::ops::function::FnOnce::call_once>
100015c0:	40b2                	lw	ra,12(sp)
100015c2:	0141                	addi	sp,sp,16
100015c4:	8082                	ret

100015c6 <core::ops::function::FnOnce::call_once>:
100015c6:	1141                	addi	sp,sp,-16
100015c8:	c606                	sw	ra,12(sp)
100015ca:	00000097          	auipc	ra,0x0
100015ce:	222080e7          	jalr	546(ra) # 100017ec <shift_test::inside_task>
100015d2:	40b2                	lw	ra,12(sp)
100015d4:	0141                	addi	sp,sp,16
100015d6:	8082                	ret

100015d8 <core::ops::function::FnOnce::call_once>:
100015d8:	1141                	addi	sp,sp,-16
100015da:	c606                	sw	ra,12(sp)
100015dc:	c02e                	sw	a1,0(sp)
100015de:	c232                	sw	a2,4(sp)
100015e0:	4582                	lw	a1,0(sp)
100015e2:	4612                	lw	a2,4(sp)
100015e4:	00000097          	auipc	ra,0x0
100015e8:	860080e7          	jalr	-1952(ra) # 10000e44 <alloc::str::<impl alloc::borrow::ToOwned for str>::to_owned>
100015ec:	40b2                	lw	ra,12(sp)
100015ee:	0141                	addi	sp,sp,16
100015f0:	8082                	ret

100015f2 <core::ptr::drop_in_place<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<freertos_rust::task::FreeRtosTaskStatus,alloc::alloc::Global>>>:
100015f2:	1141                	addi	sp,sp,-16
100015f4:	c606                	sw	ra,12(sp)
100015f6:	c42a                	sw	a0,8(sp)
100015f8:	00000097          	auipc	ra,0x0
100015fc:	f78080e7          	jalr	-136(ra) # 10001570 <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop>
10001600:	40b2                	lw	ra,12(sp)
10001602:	0141                	addi	sp,sp,16
10001604:	8082                	ret

10001606 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>:
10001606:	1141                	addi	sp,sp,-16
10001608:	c606                	sw	ra,12(sp)
1000160a:	c42a                	sw	a0,8(sp)
1000160c:	00004097          	auipc	ra,0x4
10001610:	57a080e7          	jalr	1402(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001614:	40b2                	lw	ra,12(sp)
10001616:	0141                	addi	sp,sp,16
10001618:	8082                	ret

1000161a <core::ptr::drop_in_place<freertos_rust::task::FreeRtosTaskStatus>>:
1000161a:	1141                	addi	sp,sp,-16
1000161c:	c606                	sw	ra,12(sp)
1000161e:	c42a                	sw	a0,8(sp)
10001620:	00004097          	auipc	ra,0x4
10001624:	566080e7          	jalr	1382(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001628:	40b2                	lw	ra,12(sp)
1000162a:	0141                	addi	sp,sp,16
1000162c:	8082                	ret

1000162e <core::ptr::drop_in_place<alloc::raw_vec::RawVec<freertos_rust::task::FreeRtosTaskStatus>>>:
1000162e:	1141                	addi	sp,sp,-16
10001630:	c606                	sw	ra,12(sp)
10001632:	c42a                	sw	a0,8(sp)
10001634:	00000097          	auipc	ra,0x0
10001638:	022080e7          	jalr	34(ra) # 10001656 <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
1000163c:	40b2                	lw	ra,12(sp)
1000163e:	0141                	addi	sp,sp,16
10001640:	8082                	ret

10001642 <core::ptr::drop_in_place<alloc::vec::into_iter::IntoIter<freertos_rust::task::FreeRtosTaskStatus>>>:
10001642:	1141                	addi	sp,sp,-16
10001644:	c606                	sw	ra,12(sp)
10001646:	c42a                	sw	a0,8(sp)
10001648:	00000097          	auipc	ra,0x0
1000164c:	028080e7          	jalr	40(ra) # 10001670 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop>
10001650:	40b2                	lw	ra,12(sp)
10001652:	0141                	addi	sp,sp,16
10001654:	8082                	ret

10001656 <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
10001656:	1141                	addi	sp,sp,-16
10001658:	c606                	sw	ra,12(sp)
1000165a:	c42a                	sw	a0,8(sp)
1000165c:	4591                	li	a1,4
1000165e:	02000613          	li	a2,32
10001662:	00005097          	auipc	ra,0x5
10001666:	bc0080e7          	jalr	-1088(ra) # 10006222 <alloc::raw_vec::RawVecInner<A>::deallocate>
1000166a:	40b2                	lw	ra,12(sp)
1000166c:	0141                	addi	sp,sp,16
1000166e:	8082                	ret

10001670 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop>:
10001670:	7179                	addi	sp,sp,-48
10001672:	d606                	sw	ra,44(sp)
10001674:	cc2a                	sw	a0,24(sp)
10001676:	c62a                	sw	a0,12(sp)
10001678:	4532                	lw	a0,12(sp)
1000167a:	c82a                	sw	a0,16(sp)
1000167c:	414c                	lw	a1,4(a0)
1000167e:	c22e                	sw	a1,4(sp)
10001680:	ce2e                	sw	a1,28(sp)
10001682:	d02e                	sw	a1,32(sp)
10001684:	080c                	addi	a1,sp,16
10001686:	d22e                	sw	a1,36(sp)
10001688:	fffff097          	auipc	ra,0xfffff
1000168c:	72a080e7          	jalr	1834(ra) # 10000db2 <core::iter::traits::exact_size::ExactSizeIterator::len>
10001690:	85aa                	mv	a1,a0
10001692:	c42e                	sw	a1,8(sp)
10001694:	d42a                	sw	a0,40(sp)
10001696:	4501                	li	a0,0
10001698:	ca2a                	sw	a0,20(sp)
1000169a:	a009                	j	1000169c <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x2c>
1000169c:	45a2                	lw	a1,8(sp)
1000169e:	4552                	lw	a0,20(sp)
100016a0:	00b50f63          	beq	a0,a1,100016be <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x4e>
100016a4:	a009                	j	100016a6 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x36>
100016a6:	4512                	lw	a0,4(sp)
100016a8:	45d2                	lw	a1,20(sp)
100016aa:	00559613          	slli	a2,a1,0x5
100016ae:	9532                	add	a0,a0,a2
100016b0:	0585                	addi	a1,a1,1
100016b2:	ca2e                	sw	a1,20(sp)
100016b4:	00000097          	auipc	ra,0x0
100016b8:	f66080e7          	jalr	-154(ra) # 1000161a <core::ptr::drop_in_place<freertos_rust::task::FreeRtosTaskStatus>>
100016bc:	b7c5                	j	1000169c <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x2c>
100016be:	0068                	addi	a0,sp,12
100016c0:	00000097          	auipc	ra,0x0
100016c4:	f32080e7          	jalr	-206(ra) # 100015f2 <core::ptr::drop_in_place<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<freertos_rust::task::FreeRtosTaskStatus,alloc::alloc::Global>>>
100016c8:	50b2                	lw	ra,44(sp)
100016ca:	6145                	addi	sp,sp,48
100016cc:	8082                	ret

100016ce <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check>:
100016ce:	1141                	addi	sp,sp,-16
100016d0:	c42a                	sw	a0,8(sp)
100016d2:	c62e                	sw	a1,12(sp)
100016d4:	00b57d63          	bgeu	a0,a1,100016ee <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check+0x20>
100016d8:	a009                	j	100016da <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check+0xc>
100016da:	1000c537          	lui	a0,0x1000c
100016de:	b0850513          	addi	a0,a0,-1272 # 1000bb08 <.Lanon.1d2bd278075e7e2105747a0f2a4f2309.0>
100016e2:	0c900593          	li	a1,201
100016e6:	00007097          	auipc	ra,0x7
100016ea:	22e080e7          	jalr	558(ra) # 10008914 <core::panicking::panic_nounwind>
100016ee:	0141                	addi	sp,sp,16
100016f0:	8082                	ret

100016f2 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter>:
100016f2:	711d                	addi	sp,sp,-96
100016f4:	c02a                	sw	a0,0(sp)
100016f6:	4588                	lw	a0,8(a1)
100016f8:	c82a                	sw	a0,16(sp)
100016fa:	41c8                	lw	a0,4(a1)
100016fc:	c62a                	sw	a0,12(sp)
100016fe:	4188                	lw	a0,0(a1)
10001700:	c42a                	sw	a0,8(sp)
10001702:	080c                	addi	a1,sp,16
10001704:	0028                	addi	a0,sp,8
10001706:	d02a                	sw	a0,32(sp)
10001708:	d22a                	sw	a0,36(sp)
1000170a:	d42e                	sw	a1,40(sp)
1000170c:	d62a                	sw	a0,44(sp)
1000170e:	d82a                	sw	a0,48(sp)
10001710:	4532                	lw	a0,12(sp)
10001712:	c22a                	sw	a0,4(sp)
10001714:	da2a                	sw	a0,52(sp)
10001716:	dc2a                	sw	a0,56(sp)
10001718:	de2a                	sw	a0,60(sp)
1000171a:	a009                	j	1000171c <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x2a>
1000171c:	4512                	lw	a0,4(sp)
1000171e:	002c                	addi	a1,sp,8
10001720:	c0ae                	sw	a1,64(sp)
10001722:	c2ae                	sw	a1,68(sp)
10001724:	45c2                	lw	a1,16(sp)
10001726:	c4ae                	sw	a1,72(sp)
10001728:	0596                	slli	a1,a1,0x5
1000172a:	952e                	add	a0,a0,a1
1000172c:	ca2a                	sw	a0,20(sp)
1000172e:	a009                	j	10001730 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x3e>
10001730:	0028                	addi	a0,sp,8
10001732:	c6aa                	sw	a0,76(sp)
10001734:	c8aa                	sw	a0,80(sp)
10001736:	caaa                	sw	a0,84(sp)
10001738:	02000513          	li	a0,32
1000173c:	ccaa                	sw	a0,88(sp)
1000173e:	a009                	j	10001740 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x4e>
10001740:	4522                	lw	a0,8(sp)
10001742:	ceaa                	sw	a0,92(sp)
10001744:	cc2a                	sw	a0,24(sp)
10001746:	a009                	j	10001748 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x56>
10001748:	4582                	lw	a1,0(sp)
1000174a:	4612                	lw	a2,4(sp)
1000174c:	46e2                	lw	a3,24(sp)
1000174e:	4552                	lw	a0,20(sp)
10001750:	c190                	sw	a2,0(a1)
10001752:	c594                	sw	a3,8(a1)
10001754:	c1d0                	sw	a2,4(a1)
10001756:	c5c8                	sw	a0,12(a1)
10001758:	6125                	addi	sp,sp,96
1000175a:	8082                	ret

1000175c <rust_begin_unwind>:
1000175c:	1141                	addi	sp,sp,-16
1000175e:	c606                	sw	ra,12(sp)
10001760:	c42a                	sw	a0,8(sp)
10001762:	fffff097          	auipc	ra,0xfffff
10001766:	322080e7          	jalr	802(ra) # 10000a84 <core::panic::panic_info::PanicInfo::message>
1000176a:	c22a                	sw	a0,4(sp)
1000176c:	0048                	addi	a0,sp,4
1000176e:	fffff097          	auipc	ra,0xfffff
10001772:	300080e7          	jalr	768(ra) # 10000a6e <core::panic::panic_info::PanicMessage::as_str>
10001776:	1000c637          	lui	a2,0x1000c
1000177a:	c3460613          	addi	a2,a2,-972 # 1000bc34 <.Lanon.6bf547a059843e760c07f1afde431b3f.3>
1000177e:	1000c737          	lui	a4,0x1000c
10001782:	c6070713          	addi	a4,a4,-928 # 1000bc60 <.Lanon.6bf547a059843e760c07f1afde431b3f.5>
10001786:	46f9                	li	a3,30
10001788:	fffff097          	auipc	ra,0xfffff
1000178c:	188080e7          	jalr	392(ra) # 10000910 <core::option::Option<T>::expect>
10001790:	00000097          	auipc	ra,0x0
10001794:	01e080e7          	jalr	30(ra) # 100017ae <shift_test::println>
10001798:	a009                	j	1000179a <rust_begin_unwind+0x3e>
1000179a:	1000c537          	lui	a0,0x1000c
1000179e:	c7050513          	addi	a0,a0,-912 # 1000bc70 <.Lanon.6bf547a059843e760c07f1afde431b3f.6>
100017a2:	4595                	li	a1,5
100017a4:	00000097          	auipc	ra,0x0
100017a8:	00a080e7          	jalr	10(ra) # 100017ae <shift_test::println>
100017ac:	b7fd                	j	1000179a <rust_begin_unwind+0x3e>

100017ae <shift_test::println>:
100017ae:	1101                	addi	sp,sp,-32
100017b0:	ce06                	sw	ra,28(sp)
100017b2:	c02a                	sw	a0,0(sp)
100017b4:	c22a                	sw	a0,4(sp)
100017b6:	c42e                	sw	a1,8(sp)
100017b8:	ca2a                	sw	a0,20(sp)
100017ba:	cc2e                	sw	a1,24(sp)
100017bc:	fffff097          	auipc	ra,0xfffff
100017c0:	d30080e7          	jalr	-720(ra) # 100004ec <core::str::<impl str>::len>
100017c4:	85aa                	mv	a1,a0
100017c6:	4502                	lw	a0,0(sp)
100017c8:	00000097          	auipc	ra,0x0
100017cc:	586080e7          	jalr	1414(ra) # 10001d4e <puts>
100017d0:	1000c537          	lui	a0,0x1000c
100017d4:	c7550513          	addi	a0,a0,-907 # 1000bc75 <.Lanon.6bf547a059843e760c07f1afde431b3f.7>
100017d8:	c62a                	sw	a0,12(sp)
100017da:	4585                	li	a1,1
100017dc:	c82e                	sw	a1,16(sp)
100017de:	00000097          	auipc	ra,0x0
100017e2:	570080e7          	jalr	1392(ra) # 10001d4e <puts>
100017e6:	40f2                	lw	ra,28(sp)
100017e8:	6105                	addi	sp,sp,32
100017ea:	8082                	ret

100017ec <shift_test::inside_task>:
100017ec:	1141                	addi	sp,sp,-16
100017ee:	c606                	sw	ra,12(sp)
100017f0:	1000c537          	lui	a0,0x1000c
100017f4:	c7650513          	addi	a0,a0,-906 # 1000bc76 <.Lanon.6bf547a059843e760c07f1afde431b3f.8>
100017f8:	45ed                	li	a1,27
100017fa:	00000097          	auipc	ra,0x0
100017fe:	fb4080e7          	jalr	-76(ra) # 100017ae <shift_test::println>
10001802:	40b2                	lw	ra,12(sp)
10001804:	0141                	addi	sp,sp,16
10001806:	8082                	ret

10001808 <__rust_alloc>:
10001808:	1141                	addi	sp,sp,-16
1000180a:	c606                	sw	ra,12(sp)
1000180c:	c22a                	sw	a0,4(sp)
1000180e:	c42e                	sw	a1,8(sp)
10001810:	fffff097          	auipc	ra,0xfffff
10001814:	d0c080e7          	jalr	-756(ra) # 1000051c <core::alloc::layout::Layout::from_size_align_unchecked>
10001818:	c02a                	sw	a0,0(sp)
1000181a:	862e                	mv	a2,a1
1000181c:	4582                	lw	a1,0(sp)
1000181e:	1000c537          	lui	a0,0x1000c
10001822:	c9150513          	addi	a0,a0,-879 # 1000bc91 <.Lanon.6bf547a059843e760c07f1afde431b3f.9>
10001826:	00006097          	auipc	ra,0x6
1000182a:	436080e7          	jalr	1078(ra) # 10007c5c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>
1000182e:	40b2                	lw	ra,12(sp)
10001830:	0141                	addi	sp,sp,16
10001832:	8082                	ret

10001834 <__rust_dealloc>:
10001834:	1101                	addi	sp,sp,-32
10001836:	ce06                	sw	ra,28(sp)
10001838:	c232                	sw	a2,4(sp)
1000183a:	862e                	mv	a2,a1
1000183c:	4592                	lw	a1,4(sp)
1000183e:	c432                	sw	a2,8(sp)
10001840:	862a                	mv	a2,a0
10001842:	4522                	lw	a0,8(sp)
10001844:	c632                	sw	a2,12(sp)
10001846:	c832                	sw	a2,16(sp)
10001848:	ca2a                	sw	a0,20(sp)
1000184a:	cc2e                	sw	a1,24(sp)
1000184c:	fffff097          	auipc	ra,0xfffff
10001850:	cd0080e7          	jalr	-816(ra) # 1000051c <core::alloc::layout::Layout::from_size_align_unchecked>
10001854:	862a                	mv	a2,a0
10001856:	86ae                	mv	a3,a1
10001858:	45b2                	lw	a1,12(sp)
1000185a:	1000c537          	lui	a0,0x1000c
1000185e:	c9150513          	addi	a0,a0,-879 # 1000bc91 <.Lanon.6bf547a059843e760c07f1afde431b3f.9>
10001862:	00006097          	auipc	ra,0x6
10001866:	41e080e7          	jalr	1054(ra) # 10007c80 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>
1000186a:	40f2                	lw	ra,28(sp)
1000186c:	6105                	addi	sp,sp,32
1000186e:	8082                	ret

10001870 <__rust_realloc>:
10001870:	7179                	addi	sp,sp,-48
10001872:	d606                	sw	ra,44(sp)
10001874:	ca36                	sw	a3,20(sp)
10001876:	c632                	sw	a2,12(sp)
10001878:	862e                	mv	a2,a1
1000187a:	45b2                	lw	a1,12(sp)
1000187c:	c832                	sw	a2,16(sp)
1000187e:	862a                	mv	a2,a0
10001880:	4542                	lw	a0,16(sp)
10001882:	cc32                	sw	a2,24(sp)
10001884:	ce32                	sw	a2,28(sp)
10001886:	d02a                	sw	a0,32(sp)
10001888:	d22e                	sw	a1,36(sp)
1000188a:	d436                	sw	a3,40(sp)
1000188c:	fffff097          	auipc	ra,0xfffff
10001890:	c90080e7          	jalr	-880(ra) # 1000051c <core::alloc::layout::Layout::from_size_align_unchecked>
10001894:	4752                	lw	a4,20(sp)
10001896:	862a                	mv	a2,a0
10001898:	86ae                	mv	a3,a1
1000189a:	45e2                	lw	a1,24(sp)
1000189c:	1000c537          	lui	a0,0x1000c
100018a0:	c9150513          	addi	a0,a0,-879 # 1000bc91 <.Lanon.6bf547a059843e760c07f1afde431b3f.9>
100018a4:	fffff097          	auipc	ra,0xfffff
100018a8:	110080e7          	jalr	272(ra) # 100009b4 <core::alloc::global::GlobalAlloc::realloc>
100018ac:	50b2                	lw	ra,44(sp)
100018ae:	6145                	addi	sp,sp,48
100018b0:	8082                	ret

100018b2 <__rust_alloc_zeroed>:
100018b2:	1141                	addi	sp,sp,-16
100018b4:	c606                	sw	ra,12(sp)
100018b6:	c22a                	sw	a0,4(sp)
100018b8:	c42e                	sw	a1,8(sp)
100018ba:	fffff097          	auipc	ra,0xfffff
100018be:	c62080e7          	jalr	-926(ra) # 1000051c <core::alloc::layout::Layout::from_size_align_unchecked>
100018c2:	c02a                	sw	a0,0(sp)
100018c4:	862e                	mv	a2,a1
100018c6:	4582                	lw	a1,0(sp)
100018c8:	1000c537          	lui	a0,0x1000c
100018cc:	c9150513          	addi	a0,a0,-879 # 1000bc91 <.Lanon.6bf547a059843e760c07f1afde431b3f.9>
100018d0:	fffff097          	auipc	ra,0xfffff
100018d4:	084080e7          	jalr	132(ra) # 10000954 <core::alloc::global::GlobalAlloc::alloc_zeroed>
100018d8:	40b2                	lw	ra,12(sp)
100018da:	0141                	addi	sp,sp,16
100018dc:	8082                	ret

100018de <main>:
100018de:	7109                	addi	sp,sp,-384
100018e0:	16112e23          	sw	ra,380(sp)
100018e4:	1048                	addi	a0,sp,36
100018e6:	d02a                	sw	a0,32(sp)
100018e8:	00000097          	auipc	ra,0x0
100018ec:	abe080e7          	jalr	-1346(ra) # 100013a6 <alloc::string::String::new>
100018f0:	5502                	lw	a0,32(sp)
100018f2:	05300593          	li	a1,83
100018f6:	00000097          	auipc	ra,0x0
100018fa:	ace080e7          	jalr	-1330(ra) # 100013c4 <alloc::string::String::push>
100018fe:	5502                	lw	a0,32(sp)
10001900:	1000c5b7          	lui	a1,0x1000c
10001904:	c9158593          	addi	a1,a1,-879 # 1000bc91 <.Lanon.6bf547a059843e760c07f1afde431b3f.9>
10001908:	4619                	li	a2,6
1000190a:	00000097          	auipc	ra,0x0
1000190e:	bc8080e7          	jalr	-1080(ra) # 100014d2 <alloc::string::String::push_str>
10001912:	5502                	lw	a0,32(sp)
10001914:	00000097          	auipc	ra,0x0
10001918:	bf2080e7          	jalr	-1038(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
1000191c:	00000097          	auipc	ra,0x0
10001920:	e92080e7          	jalr	-366(ra) # 100017ae <shift_test::println>
10001924:	4501                	li	a0,0
10001926:	458d                	li	a1,3
10001928:	fffff097          	auipc	ra,0xfffff
1000192c:	c5c080e7          	jalr	-932(ra) # 10000584 <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10001930:	d82a                	sw	a0,48(sp)
10001932:	da2e                	sw	a1,52(sp)
10001934:	a009                	j	10001936 <main+0x58>
10001936:	1808                	addi	a0,sp,48
10001938:	fffff097          	auipc	ra,0xfffff
1000193c:	c38080e7          	jalr	-968(ra) # 10000570 <core::iter::range::<impl core::iter::traits::iterator::Iterator for core::ops::range::Range<A>>::next>
10001940:	dc2a                	sw	a0,56(sp)
10001942:	de2e                	sw	a1,60(sp)
10001944:	5562                	lw	a0,56(sp)
10001946:	16051163          	bnez	a0,10001aa8 <main+0x1ca>
1000194a:	a009                	j	1000194c <main+0x6e>
1000194c:	0908                	addi	a0,sp,144
1000194e:	ce2a                	sw	a0,28(sp)
10001950:	00005097          	auipc	ra,0x5
10001954:	25a080e7          	jalr	602(ra) # 10006baa <freertos_rust::task::Task::new>
10001958:	4572                	lw	a0,28(sp)
1000195a:	1000c5b7          	lui	a1,0x1000c
1000195e:	c9758593          	addi	a1,a1,-873 # 1000bc97 <.Lanon.6bf547a059843e760c07f1afde431b3f.10>
10001962:	4629                	li	a2,10
10001964:	00005097          	auipc	ra,0x5
10001968:	1fa080e7          	jalr	506(ra) # 10006b5e <freertos_rust::task::TaskBuilder::name>
1000196c:	4585                	li	a1,1
1000196e:	00005097          	auipc	ra,0x5
10001972:	22c080e7          	jalr	556(ra) # 10006b9a <freertos_rust::task::TaskBuilder::priority>
10001976:	85aa                	mv	a1,a0
10001978:	0128                	addi	a0,sp,136
1000197a:	fffff097          	auipc	ra,0xfffff
1000197e:	740080e7          	jalr	1856(ra) # 100010ba <freertos_rust::task::TaskBuilder::start>
10001982:	08814503          	lbu	a0,136(sp)
10001986:	8905                	andi	a0,a0,1
10001988:	c915                	beqz	a0,100019bc <main+0xde>
1000198a:	a009                	j	1000198c <main+0xae>
1000198c:	08914503          	lbu	a0,137(sp)
10001990:	16a10ba3          	sb	a0,375(sp)
10001994:	1000c537          	lui	a0,0x1000c
10001998:	bf850513          	addi	a0,a0,-1032 # 1000bbf8 <.Lanon.6bf547a059843e760c07f1afde431b3f.1>
1000199c:	1000c6b7          	lui	a3,0x1000c
100019a0:	c2468693          	addi	a3,a3,-988 # 1000bc24 <.Lanon.6bf547a059843e760c07f1afde431b3f.2>
100019a4:	1000c737          	lui	a4,0x1000c
100019a8:	ca470713          	addi	a4,a4,-860 # 1000bca4 <.Lanon.6bf547a059843e760c07f1afde431b3f.11>
100019ac:	02b00593          	li	a1,43
100019b0:	17710613          	addi	a2,sp,375
100019b4:	00007097          	auipc	ra,0x7
100019b8:	108080e7          	jalr	264(ra) # 10008abc <core::result::unwrap_failed>
100019bc:	453a                	lw	a0,140(sp)
100019be:	16a12c23          	sw	a0,376(sp)
100019c2:	c32a                	sw	a0,132(sp)
100019c4:	0908                	addi	a0,sp,144
100019c6:	00000097          	auipc	ra,0x0
100019ca:	c40080e7          	jalr	-960(ra) # 10001606 <core::ptr::drop_in_place<freertos_rust::task::TaskBuilder>>
100019ce:	00000097          	auipc	ra,0x0
100019d2:	576080e7          	jalr	1398(ra) # 10001f44 <freertos_rs_enter_critical>
100019d6:	1000c537          	lui	a0,0x1000c
100019da:	cb450513          	addi	a0,a0,-844 # 1000bcb4 <.Lanon.6bf547a059843e760c07f1afde431b3f.12>
100019de:	45d5                	li	a1,21
100019e0:	00000097          	auipc	ra,0x0
100019e4:	dce080e7          	jalr	-562(ra) # 100017ae <shift_test::println>
100019e8:	1168                	addi	a0,sp,172
100019ea:	014c                	addi	a1,sp,132
100019ec:	00005097          	auipc	ra,0x5
100019f0:	33c080e7          	jalr	828(ra) # 10006d28 <freertos_rust::task::Task::get_name>
100019f4:	553a                	lw	a0,172(sp)
100019f6:	800005b7          	lui	a1,0x80000
100019fa:	02b51763          	bne	a0,a1,10001a28 <main+0x14a>
100019fe:	a009                	j	10001a00 <main+0x122>
10001a00:	1000c537          	lui	a0,0x1000c
10001a04:	bf850513          	addi	a0,a0,-1032 # 1000bbf8 <.Lanon.6bf547a059843e760c07f1afde431b3f.1>
10001a08:	1000c6b7          	lui	a3,0x1000c
10001a0c:	be868693          	addi	a3,a3,-1048 # 1000bbe8 <.Lanon.6bf547a059843e760c07f1afde431b3f.0>
10001a10:	1000c737          	lui	a4,0x1000c
10001a14:	ccc70713          	addi	a4,a4,-820 # 1000bccc <.Lanon.6bf547a059843e760c07f1afde431b3f.13>
10001a18:	02b00593          	li	a1,43
10001a1c:	16e10613          	addi	a2,sp,366
10001a20:	00007097          	auipc	ra,0x7
10001a24:	09c080e7          	jalr	156(ra) # 10008abc <core::result::unwrap_failed>
10001a28:	555a                	lw	a0,180(sp)
10001a2a:	d52a                	sw	a0,168(sp)
10001a2c:	554a                	lw	a0,176(sp)
10001a2e:	d32a                	sw	a0,164(sp)
10001a30:	553a                	lw	a0,172(sp)
10001a32:	d12a                	sw	a0,160(sp)
10001a34:	1108                	addi	a0,sp,160
10001a36:	cc2a                	sw	a0,24(sp)
10001a38:	00000097          	auipc	ra,0x0
10001a3c:	ace080e7          	jalr	-1330(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001a40:	00000097          	auipc	ra,0x0
10001a44:	d6e080e7          	jalr	-658(ra) # 100017ae <shift_test::println>
10001a48:	4562                	lw	a0,24(sp)
10001a4a:	00004097          	auipc	ra,0x4
10001a4e:	13c080e7          	jalr	316(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001a52:	1000c537          	lui	a0,0x1000c
10001a56:	cdc50513          	addi	a0,a0,-804 # 1000bcdc <.Lanon.6bf547a059843e760c07f1afde431b3f.14>
10001a5a:	45ad                	li	a1,11
10001a5c:	00000097          	auipc	ra,0x0
10001a60:	d52080e7          	jalr	-686(ra) # 100017ae <shift_test::println>
10001a64:	00000097          	auipc	ra,0x0
10001a68:	50a080e7          	jalr	1290(ra) # 10001f6e <freertos_rs_exit_critical>
10001a6c:	4501                	li	a0,0
10001a6e:	c5aa                	sw	a0,200(sp)
10001a70:	45ae                	lw	a1,200(sp)
10001a72:	463e                	lw	a2,204(sp)
10001a74:	1928                	addi	a0,sp,184
10001a76:	00005097          	auipc	ra,0x5
10001a7a:	372080e7          	jalr	882(ra) # 10006de8 <freertos_rust::task::FreeRtosUtils::get_all_tasks>
10001a7e:	450e                	lw	a0,192(sp)
10001a80:	d5aa                	sw	a0,232(sp)
10001a82:	557a                	lw	a0,188(sp)
10001a84:	d3aa                	sw	a0,228(sp)
10001a86:	556a                	lw	a0,184(sp)
10001a88:	d1aa                	sw	a0,224(sp)
10001a8a:	0988                	addi	a0,sp,208
10001a8c:	118c                	addi	a1,sp,224
10001a8e:	00000097          	auipc	ra,0x0
10001a92:	c64080e7          	jalr	-924(ra) # 100016f2 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter>
10001a96:	457e                	lw	a0,220(sp)
10001a98:	ddaa                	sw	a0,248(sp)
10001a9a:	456e                	lw	a0,216(sp)
10001a9c:	dbaa                	sw	a0,244(sp)
10001a9e:	455e                	lw	a0,212(sp)
10001aa0:	d9aa                	sw	a0,240(sp)
10001aa2:	454e                	lw	a0,208(sp)
10001aa4:	d7aa                	sw	a0,236(sp)
10001aa6:	a8a5                	j	10001b1e <main+0x240>
10001aa8:	5572                	lw	a0,60(sp)
10001aaa:	c0aa                	sw	a0,64(sp)
10001aac:	18e8                	addi	a0,sp,124
10001aae:	008c                	addi	a1,sp,64
10001ab0:	fffff097          	auipc	ra,0xfffff
10001ab4:	3c0080e7          	jalr	960(ra) # 10000e70 <core::fmt::rt::Argument::new_display>
10001ab8:	450a                	lw	a0,128(sp)
10001aba:	dcaa                	sw	a0,120(sp)
10001abc:	5576                	lw	a0,124(sp)
10001abe:	daaa                	sw	a0,116(sp)
10001ac0:	1000c5b7          	lui	a1,0x1000c
10001ac4:	d5458593          	addi	a1,a1,-684 # 1000bd54 <.Lanon.6bf547a059843e760c07f1afde431b3f.25>
10001ac8:	08e8                	addi	a0,sp,92
10001aca:	c82a                	sw	a0,16(sp)
10001acc:	18d0                	addi	a2,sp,116
10001ace:	00005097          	auipc	ra,0x5
10001ad2:	51e080e7          	jalr	1310(ra) # 10006fec <core::fmt::Arguments::new_v1>
10001ad6:	45c2                	lw	a1,16(sp)
10001ad8:	0888                	addi	a0,sp,80
10001ada:	00000097          	auipc	ra,0x0
10001ade:	814080e7          	jalr	-2028(ra) # 100012ee <alloc::fmt::format>
10001ae2:	4566                	lw	a0,88(sp)
10001ae4:	c6aa                	sw	a0,76(sp)
10001ae6:	4556                	lw	a0,84(sp)
10001ae8:	c4aa                	sw	a0,72(sp)
10001aea:	4546                	lw	a0,80(sp)
10001aec:	c2aa                	sw	a0,68(sp)
10001aee:	00000097          	auipc	ra,0x0
10001af2:	456080e7          	jalr	1110(ra) # 10001f44 <freertos_rs_enter_critical>
10001af6:	00c8                	addi	a0,sp,68
10001af8:	ca2a                	sw	a0,20(sp)
10001afa:	00000097          	auipc	ra,0x0
10001afe:	a0c080e7          	jalr	-1524(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001b02:	00000097          	auipc	ra,0x0
10001b06:	cac080e7          	jalr	-852(ra) # 100017ae <shift_test::println>
10001b0a:	00000097          	auipc	ra,0x0
10001b0e:	464080e7          	jalr	1124(ra) # 10001f6e <freertos_rs_exit_critical>
10001b12:	4552                	lw	a0,20(sp)
10001b14:	00004097          	auipc	ra,0x4
10001b18:	072080e7          	jalr	114(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001b1c:	bd29                	j	10001936 <main+0x58>
10001b1e:	19e8                	addi	a0,sp,252
10001b20:	11ec                	addi	a1,sp,236
10001b22:	fffff097          	auipc	ra,0xfffff
10001b26:	1bc080e7          	jalr	444(ra) # 10000cde <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::next>
10001b2a:	557e                	lw	a0,252(sp)
10001b2c:	800005b7          	lui	a1,0x80000
10001b30:	10b51a63          	bne	a0,a1,10001c44 <main+0x366>
10001b34:	a009                	j	10001b36 <main+0x258>
10001b36:	11e8                	addi	a0,sp,236
10001b38:	00000097          	auipc	ra,0x0
10001b3c:	b0a080e7          	jalr	-1270(ra) # 10001642 <core::ptr::drop_in_place<alloc::vec::into_iter::IntoIter<freertos_rust::task::FreeRtosTaskStatus>>>
10001b40:	02e8                	addi	a0,sp,332
10001b42:	00005097          	auipc	ra,0x5
10001b46:	248080e7          	jalr	584(ra) # 10006d8a <freertos_rust::task::Task::current>
10001b4a:	14c14503          	lbu	a0,332(sp)
10001b4e:	8905                	andi	a0,a0,1
10001b50:	c915                	beqz	a0,10001b84 <main+0x2a6>
10001b52:	a009                	j	10001b54 <main+0x276>
10001b54:	14d14503          	lbu	a0,333(sp)
10001b58:	16a107a3          	sb	a0,367(sp)
10001b5c:	1000c537          	lui	a0,0x1000c
10001b60:	bf850513          	addi	a0,a0,-1032 # 1000bbf8 <.Lanon.6bf547a059843e760c07f1afde431b3f.1>
10001b64:	1000c6b7          	lui	a3,0x1000c
10001b68:	c2468693          	addi	a3,a3,-988 # 1000bc24 <.Lanon.6bf547a059843e760c07f1afde431b3f.2>
10001b6c:	1000c737          	lui	a4,0x1000c
10001b70:	ce870713          	addi	a4,a4,-792 # 1000bce8 <.Lanon.6bf547a059843e760c07f1afde431b3f.15>
10001b74:	02b00593          	li	a1,43
10001b78:	16f10613          	addi	a2,sp,367
10001b7c:	00007097          	auipc	ra,0x7
10001b80:	f40080e7          	jalr	-192(ra) # 10008abc <core::result::unwrap_failed>
10001b84:	15012503          	lw	a0,336(sp)
10001b88:	16a12823          	sw	a0,368(sp)
10001b8c:	14a12423          	sw	a0,328(sp)
10001b90:	00000097          	auipc	ra,0x0
10001b94:	3b4080e7          	jalr	948(ra) # 10001f44 <freertos_rs_enter_critical>
10001b98:	1000c537          	lui	a0,0x1000c
10001b9c:	cf850513          	addi	a0,a0,-776 # 1000bcf8 <.Lanon.6bf547a059843e760c07f1afde431b3f.16>
10001ba0:	45b9                	li	a1,14
10001ba2:	00000097          	auipc	ra,0x0
10001ba6:	c0c080e7          	jalr	-1012(ra) # 100017ae <shift_test::println>
10001baa:	1288                	addi	a0,sp,352
10001bac:	02ac                	addi	a1,sp,328
10001bae:	00005097          	auipc	ra,0x5
10001bb2:	17a080e7          	jalr	378(ra) # 10006d28 <freertos_rust::task::Task::get_name>
10001bb6:	16012503          	lw	a0,352(sp)
10001bba:	800005b7          	lui	a1,0x80000
10001bbe:	02b51763          	bne	a0,a1,10001bec <main+0x30e>
10001bc2:	a009                	j	10001bc4 <main+0x2e6>
10001bc4:	1000c537          	lui	a0,0x1000c
10001bc8:	bf850513          	addi	a0,a0,-1032 # 1000bbf8 <.Lanon.6bf547a059843e760c07f1afde431b3f.1>
10001bcc:	1000c6b7          	lui	a3,0x1000c
10001bd0:	be868693          	addi	a3,a3,-1048 # 1000bbe8 <.Lanon.6bf547a059843e760c07f1afde431b3f.0>
10001bd4:	1000c737          	lui	a4,0x1000c
10001bd8:	d0870713          	addi	a4,a4,-760 # 1000bd08 <.Lanon.6bf547a059843e760c07f1afde431b3f.17>
10001bdc:	02b00593          	li	a1,43
10001be0:	16d10613          	addi	a2,sp,365
10001be4:	00007097          	auipc	ra,0x7
10001be8:	ed8080e7          	jalr	-296(ra) # 10008abc <core::result::unwrap_failed>
10001bec:	16812503          	lw	a0,360(sp)
10001bf0:	14a12e23          	sw	a0,348(sp)
10001bf4:	16412503          	lw	a0,356(sp)
10001bf8:	14a12c23          	sw	a0,344(sp)
10001bfc:	16012503          	lw	a0,352(sp)
10001c00:	14a12a23          	sw	a0,340(sp)
10001c04:	0ac8                	addi	a0,sp,340
10001c06:	c62a                	sw	a0,12(sp)
10001c08:	00000097          	auipc	ra,0x0
10001c0c:	8fe080e7          	jalr	-1794(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001c10:	00000097          	auipc	ra,0x0
10001c14:	b9e080e7          	jalr	-1122(ra) # 100017ae <shift_test::println>
10001c18:	4532                	lw	a0,12(sp)
10001c1a:	00004097          	auipc	ra,0x4
10001c1e:	f6c080e7          	jalr	-148(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001c22:	1000c537          	lui	a0,0x1000c
10001c26:	d1850513          	addi	a0,a0,-744 # 1000bd18 <.Lanon.6bf547a059843e760c07f1afde431b3f.18>
10001c2a:	45c9                	li	a1,18
10001c2c:	00000097          	auipc	ra,0x0
10001c30:	b82080e7          	jalr	-1150(ra) # 100017ae <shift_test::println>
10001c34:	00000097          	auipc	ra,0x0
10001c38:	33a080e7          	jalr	826(ra) # 10001f6e <freertos_rs_exit_critical>
10001c3c:	00005097          	auipc	ra,0x5
10001c40:	192080e7          	jalr	402(ra) # 10006dce <freertos_rust::task::FreeRtosUtils::start_scheduler>
10001c44:	11812503          	lw	a0,280(sp)
10001c48:	12a12c23          	sw	a0,312(sp)
10001c4c:	11412503          	lw	a0,276(sp)
10001c50:	12a12a23          	sw	a0,308(sp)
10001c54:	11012503          	lw	a0,272(sp)
10001c58:	12a12823          	sw	a0,304(sp)
10001c5c:	10c12503          	lw	a0,268(sp)
10001c60:	12a12623          	sw	a0,300(sp)
10001c64:	10812503          	lw	a0,264(sp)
10001c68:	12a12423          	sw	a0,296(sp)
10001c6c:	10412503          	lw	a0,260(sp)
10001c70:	12a12223          	sw	a0,292(sp)
10001c74:	10012503          	lw	a0,256(sp)
10001c78:	12a12023          	sw	a0,288(sp)
10001c7c:	557e                	lw	a0,252(sp)
10001c7e:	10a12e23          	sw	a0,284(sp)
10001c82:	12412503          	lw	a0,292(sp)
10001c86:	14a12223          	sw	a0,324(sp)
10001c8a:	12012503          	lw	a0,288(sp)
10001c8e:	14a12023          	sw	a0,320(sp)
10001c92:	11c12503          	lw	a0,284(sp)
10001c96:	12a12e23          	sw	a0,316(sp)
10001c9a:	00000097          	auipc	ra,0x0
10001c9e:	2aa080e7          	jalr	682(ra) # 10001f44 <freertos_rs_enter_critical>
10001ca2:	1a68                	addi	a0,sp,316
10001ca4:	00000097          	auipc	ra,0x0
10001ca8:	862080e7          	jalr	-1950(ra) # 10001506 <<alloc::string::String as core::ops::deref::Deref>::deref>
10001cac:	00000097          	auipc	ra,0x0
10001cb0:	b02080e7          	jalr	-1278(ra) # 100017ae <shift_test::println>
10001cb4:	13614503          	lbu	a0,310(sp)
10001cb8:	c42a                	sw	a0,8(sp)
10001cba:	4522                	lw	a0,8(sp)
10001cbc:	050a                	slli	a0,a0,0x2
10001cbe:	1000c5b7          	lui	a1,0x1000c
10001cc2:	bd458593          	addi	a1,a1,-1068 # 1000bbd4 <.LJTI7_0>
10001cc6:	952e                	add	a0,a0,a1
10001cc8:	4108                	lw	a0,0(a0)
10001cca:	8502                	jr	a0
10001ccc:	0000                	unimp
10001cce:	1000c537          	lui	a0,0x1000c
10001cd2:	d2a50513          	addi	a0,a0,-726 # 1000bd2a <.Lanon.6bf547a059843e760c07f1afde431b3f.19>
10001cd6:	459d                	li	a1,7
10001cd8:	00000097          	auipc	ra,0x0
10001cdc:	ad6080e7          	jalr	-1322(ra) # 100017ae <shift_test::println>
10001ce0:	a889                	j	10001d32 <main+0x454>
10001ce2:	1000c537          	lui	a0,0x1000c
10001ce6:	d3150513          	addi	a0,a0,-719 # 1000bd31 <.Lanon.6bf547a059843e760c07f1afde431b3f.20>
10001cea:	4595                	li	a1,5
10001cec:	00000097          	auipc	ra,0x0
10001cf0:	ac2080e7          	jalr	-1342(ra) # 100017ae <shift_test::println>
10001cf4:	a83d                	j	10001d32 <main+0x454>
10001cf6:	1000c537          	lui	a0,0x1000c
10001cfa:	d3650513          	addi	a0,a0,-714 # 1000bd36 <.Lanon.6bf547a059843e760c07f1afde431b3f.21>
10001cfe:	459d                	li	a1,7
10001d00:	00000097          	auipc	ra,0x0
10001d04:	aae080e7          	jalr	-1362(ra) # 100017ae <shift_test::println>
10001d08:	a02d                	j	10001d32 <main+0x454>
10001d0a:	1000c537          	lui	a0,0x1000c
10001d0e:	d3d50513          	addi	a0,a0,-707 # 1000bd3d <.Lanon.6bf547a059843e760c07f1afde431b3f.22>
10001d12:	45a5                	li	a1,9
10001d14:	00000097          	auipc	ra,0x0
10001d18:	a9a080e7          	jalr	-1382(ra) # 100017ae <shift_test::println>
10001d1c:	a819                	j	10001d32 <main+0x454>
10001d1e:	1000c537          	lui	a0,0x1000c
10001d22:	d4650513          	addi	a0,a0,-698 # 1000bd46 <.Lanon.6bf547a059843e760c07f1afde431b3f.23>
10001d26:	459d                	li	a1,7
10001d28:	00000097          	auipc	ra,0x0
10001d2c:	a86080e7          	jalr	-1402(ra) # 100017ae <shift_test::println>
10001d30:	a009                	j	10001d32 <main+0x454>
10001d32:	00000097          	auipc	ra,0x0
10001d36:	23c080e7          	jalr	572(ra) # 10001f6e <freertos_rs_exit_critical>
10001d3a:	1a68                	addi	a0,sp,316
10001d3c:	00004097          	auipc	ra,0x4
10001d40:	e4a080e7          	jalr	-438(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10001d44:	bbe9                	j	10001b1e <main+0x240>

10001d46 <__rust_alloc_error_handler>:
10001d46:	00006317          	auipc	t1,0x6
10001d4a:	29a30067          	jr	666(t1) # 10007fe0 <__rdl_oom>

10001d4e <puts>:
10001d4e:	7179                	addi	sp,sp,-48
10001d50:	d606                	sw	ra,44(sp)
10001d52:	d422                	sw	s0,40(sp)
10001d54:	1800                	addi	s0,sp,48
10001d56:	fca42e23          	sw	a0,-36(s0)
10001d5a:	fcb42c23          	sw	a1,-40(s0)
10001d5e:	fdc42703          	lw	a4,-36(s0)
10001d62:	fd842783          	lw	a5,-40(s0)
10001d66:	97ba                	add	a5,a5,a4
10001d68:	fef42623          	sw	a5,-20(s0)
10001d6c:	a829                	j	10001d86 <.L2>

10001d6e <.L3>:
10001d6e:	fdc42783          	lw	a5,-36(s0)
10001d72:	0007c703          	lbu	a4,0(a5)
10001d76:	800007b7          	lui	a5,0x80000
10001d7a:	c398                	sw	a4,0(a5)
10001d7c:	fdc42783          	lw	a5,-36(s0)
10001d80:	0785                	addi	a5,a5,1 # 80000001 <__sstack+0x6ffc0001>
10001d82:	fcf42e23          	sw	a5,-36(s0)

10001d86 <.L2>:
10001d86:	fdc42703          	lw	a4,-36(s0)
10001d8a:	fec42783          	lw	a5,-20(s0)
10001d8e:	fef710e3          	bne	a4,a5,10001d6e <.L3>
10001d92:	fd842783          	lw	a5,-40(s0)
10001d96:	853e                	mv	a0,a5
10001d98:	50b2                	lw	ra,44(sp)
10001d9a:	5422                	lw	s0,40(sp)
10001d9c:	6145                	addi	sp,sp,48
10001d9e:	8082                	ret

10001da0 <freertos_rs_vTaskStartScheduler>:
10001da0:	1141                	addi	sp,sp,-16
10001da2:	c606                	sw	ra,12(sp)
10001da4:	c422                	sw	s0,8(sp)
10001da6:	0800                	addi	s0,sp,16
10001da8:	1cf000ef          	jal	10002776 <vTaskStartScheduler>
10001dac:	0001                	nop
10001dae:	40b2                	lw	ra,12(sp)
10001db0:	4422                	lw	s0,8(sp)
10001db2:	0141                	addi	sp,sp,16
10001db4:	8082                	ret

10001db6 <freertos_rs_pvPortMalloc>:
10001db6:	1101                	addi	sp,sp,-32
10001db8:	ce06                	sw	ra,28(sp)
10001dba:	cc22                	sw	s0,24(sp)
10001dbc:	1000                	addi	s0,sp,32
10001dbe:	fea42623          	sw	a0,-20(s0)
10001dc2:	fec42503          	lw	a0,-20(s0)
10001dc6:	403010ef          	jal	100039c8 <pvPortMalloc>
10001dca:	87aa                	mv	a5,a0
10001dcc:	853e                	mv	a0,a5
10001dce:	40f2                	lw	ra,28(sp)
10001dd0:	4462                	lw	s0,24(sp)
10001dd2:	6105                	addi	sp,sp,32
10001dd4:	8082                	ret

10001dd6 <freertos_rs_vPortFree>:
10001dd6:	1101                	addi	sp,sp,-32
10001dd8:	ce06                	sw	ra,28(sp)
10001dda:	cc22                	sw	s0,24(sp)
10001ddc:	1000                	addi	s0,sp,32
10001dde:	fea42623          	sw	a0,-20(s0)
10001de2:	fec42503          	lw	a0,-20(s0)
10001de6:	5d9010ef          	jal	10003bbe <vPortFree>
10001dea:	0001                	nop
10001dec:	40f2                	lw	ra,28(sp)
10001dee:	4462                	lw	s0,24(sp)
10001df0:	6105                	addi	sp,sp,32
10001df2:	8082                	ret

10001df4 <freertos_rs_get_system_state>:
10001df4:	1101                	addi	sp,sp,-32
10001df6:	ce06                	sw	ra,28(sp)
10001df8:	cc22                	sw	s0,24(sp)
10001dfa:	1000                	addi	s0,sp,32
10001dfc:	fea42623          	sw	a0,-20(s0)
10001e00:	feb42423          	sw	a1,-24(s0)
10001e04:	fec42223          	sw	a2,-28(s0)
10001e08:	fe442603          	lw	a2,-28(s0)
10001e0c:	fe842583          	lw	a1,-24(s0)
10001e10:	fec42503          	lw	a0,-20(s0)
10001e14:	517000ef          	jal	10002b2a <uxTaskGetSystemState>
10001e18:	87aa                	mv	a5,a0
10001e1a:	853e                	mv	a0,a5
10001e1c:	40f2                	lw	ra,28(sp)
10001e1e:	4462                	lw	s0,24(sp)
10001e20:	6105                	addi	sp,sp,32
10001e22:	8082                	ret

10001e24 <freertos_rs_get_number_of_tasks>:
10001e24:	1141                	addi	sp,sp,-16
10001e26:	c606                	sw	ra,12(sp)
10001e28:	c422                	sw	s0,8(sp)
10001e2a:	0800                	addi	s0,sp,16
10001e2c:	4af000ef          	jal	10002ada <uxTaskGetNumberOfTasks>
10001e30:	87aa                	mv	a5,a0
10001e32:	853e                	mv	a0,a5
10001e34:	40b2                	lw	ra,12(sp)
10001e36:	4422                	lw	s0,8(sp)
10001e38:	0141                	addi	sp,sp,16
10001e3a:	8082                	ret

10001e3c <freertos_rs_spawn_task>:
10001e3c:	715d                	addi	sp,sp,-80
10001e3e:	c686                	sw	ra,76(sp)
10001e40:	c4a2                	sw	s0,72(sp)
10001e42:	0880                	addi	s0,sp,80
10001e44:	fca42623          	sw	a0,-52(s0)
10001e48:	fcb42423          	sw	a1,-56(s0)
10001e4c:	fcc42223          	sw	a2,-60(s0)
10001e50:	faf42e23          	sw	a5,-68(s0)
10001e54:	fb042c23          	sw	a6,-72(s0)
10001e58:	87b6                	mv	a5,a3
10001e5a:	fcf401a3          	sb	a5,-61(s0)
10001e5e:	87ba                	mv	a5,a4
10001e60:	fcf41023          	sh	a5,-64(s0)
10001e64:	fc042c23          	sw	zero,-40(s0)
10001e68:	fc042e23          	sw	zero,-36(s0)
10001e6c:	fe042023          	sw	zero,-32(s0)
10001e70:	fe042223          	sw	zero,-28(s0)

10001e74 <.LBB2>:
10001e74:	fe042623          	sw	zero,-20(s0)
10001e78:	a805                	j	10001ea8 <.L64>

10001e7a <.L67>:
10001e7a:	fec42783          	lw	a5,-20(s0)
10001e7e:	fc442703          	lw	a4,-60(s0)
10001e82:	97ba                	add	a5,a5,a4
10001e84:	0007c703          	lbu	a4,0(a5)
10001e88:	fec42783          	lw	a5,-20(s0)
10001e8c:	17c1                	addi	a5,a5,-16
10001e8e:	97a2                	add	a5,a5,s0
10001e90:	fee78423          	sb	a4,-24(a5)
10001e94:	fec42703          	lw	a4,-20(s0)
10001e98:	47bd                	li	a5,15
10001e9a:	00f70e63          	beq	a4,a5,10001eb6 <.L71>
10001e9e:	fec42783          	lw	a5,-20(s0)
10001ea2:	0785                	addi	a5,a5,1
10001ea4:	fef42623          	sw	a5,-20(s0)

10001ea8 <.L64>:
10001ea8:	fc344783          	lbu	a5,-61(s0)
10001eac:	fec42703          	lw	a4,-20(s0)
10001eb0:	fcf745e3          	blt	a4,a5,10001e7a <.L67>
10001eb4:	a011                	j	10001eb8 <.L66>

10001eb6 <.L71>:
10001eb6:	0001                	nop

10001eb8 <.L66>:
10001eb8:	fc045603          	lhu	a2,-64(s0)
10001ebc:	fd840593          	addi	a1,s0,-40
10001ec0:	fb842783          	lw	a5,-72(s0)
10001ec4:	fbc42703          	lw	a4,-68(s0)
10001ec8:	fc842683          	lw	a3,-56(s0)
10001ecc:	fcc42503          	lw	a0,-52(s0)
10001ed0:	2a9d                	jal	10002046 <xTaskCreate>
10001ed2:	fea42423          	sw	a0,-24(s0)
10001ed6:	fe842703          	lw	a4,-24(s0)
10001eda:	4785                	li	a5,1
10001edc:	00f70463          	beq	a4,a5,10001ee4 <.L68>
10001ee0:	4785                	li	a5,1
10001ee2:	a011                	j	10001ee6 <.L70>

10001ee4 <.L68>:
10001ee4:	4781                	li	a5,0

10001ee6 <.L70>:
10001ee6:	853e                	mv	a0,a5
10001ee8:	40b6                	lw	ra,76(sp)
10001eea:	4426                	lw	s0,72(sp)
10001eec:	6161                	addi	sp,sp,80
10001eee:	8082                	ret

10001ef0 <freertos_rs_delete_task>:
10001ef0:	1101                	addi	sp,sp,-32
10001ef2:	ce06                	sw	ra,28(sp)
10001ef4:	cc22                	sw	s0,24(sp)
10001ef6:	1000                	addi	s0,sp,32
10001ef8:	fea42623          	sw	a0,-20(s0)
10001efc:	fec42503          	lw	a0,-20(s0)
10001f00:	2965                	jal	100023b8 <vTaskDelete>
10001f02:	0001                	nop
10001f04:	40f2                	lw	ra,28(sp)
10001f06:	4462                	lw	s0,24(sp)
10001f08:	6105                	addi	sp,sp,32
10001f0a:	8082                	ret

10001f0c <freertos_rs_task_get_name>:
10001f0c:	1101                	addi	sp,sp,-32
10001f0e:	ce06                	sw	ra,28(sp)
10001f10:	cc22                	sw	s0,24(sp)
10001f12:	1000                	addi	s0,sp,32
10001f14:	fea42623          	sw	a0,-20(s0)
10001f18:	fec42503          	lw	a0,-20(s0)
10001f1c:	3d9000ef          	jal	10002af4 <pcTaskGetName>
10001f20:	87aa                	mv	a5,a0
10001f22:	853e                	mv	a0,a5
10001f24:	40f2                	lw	ra,28(sp)
10001f26:	4462                	lw	s0,24(sp)
10001f28:	6105                	addi	sp,sp,32
10001f2a:	8082                	ret

10001f2c <freertos_rs_get_current_task>:
10001f2c:	1141                	addi	sp,sp,-16
10001f2e:	c606                	sw	ra,12(sp)
10001f30:	c422                	sw	s0,8(sp)
10001f32:	0800                	addi	s0,sp,16
10001f34:	0f3010ef          	jal	10003826 <xTaskGetCurrentTaskHandle>
10001f38:	87aa                	mv	a5,a0
10001f3a:	853e                	mv	a0,a5
10001f3c:	40b2                	lw	ra,12(sp)
10001f3e:	4422                	lw	s0,8(sp)
10001f40:	0141                	addi	sp,sp,16
10001f42:	8082                	ret

10001f44 <freertos_rs_enter_critical>:
10001f44:	1141                	addi	sp,sp,-16
10001f46:	c606                	sw	ra,12(sp)
10001f48:	c422                	sw	s0,8(sp)
10001f4a:	0800                	addi	s0,sp,16
10001f4c:	30047073          	csrci	mstatus,8
10001f50:	1000f7b7          	lui	a5,0x1000f
10001f54:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10001f58:	00178713          	addi	a4,a5,1
10001f5c:	1000f7b7          	lui	a5,0x1000f
10001f60:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10001f64:	0001                	nop
10001f66:	40b2                	lw	ra,12(sp)
10001f68:	4422                	lw	s0,8(sp)
10001f6a:	0141                	addi	sp,sp,16
10001f6c:	8082                	ret

10001f6e <freertos_rs_exit_critical>:
10001f6e:	1141                	addi	sp,sp,-16
10001f70:	c606                	sw	ra,12(sp)
10001f72:	c422                	sw	s0,8(sp)
10001f74:	0800                	addi	s0,sp,16
10001f76:	1000f7b7          	lui	a5,0x1000f
10001f7a:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10001f7e:	fff78713          	addi	a4,a5,-1
10001f82:	1000f7b7          	lui	a5,0x1000f
10001f86:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10001f8a:	1000f7b7          	lui	a5,0x1000f
10001f8e:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10001f92:	e399                	bnez	a5,10001f98 <.L139>
10001f94:	30046073          	csrsi	mstatus,8

10001f98 <.L139>:
10001f98:	0001                	nop
10001f9a:	40b2                	lw	ra,12(sp)
10001f9c:	4422                	lw	s0,8(sp)
10001f9e:	0141                	addi	sp,sp,16
10001fa0:	8082                	ret

10001fa2 <prvCreateTask>:
10001fa2:	7139                	addi	sp,sp,-64
10001fa4:	de06                	sw	ra,60(sp)
10001fa6:	dc22                	sw	s0,56(sp)
10001fa8:	0080                	addi	s0,sp,64
10001faa:	fca42e23          	sw	a0,-36(s0)
10001fae:	fcb42c23          	sw	a1,-40(s0)
10001fb2:	fcc42a23          	sw	a2,-44(s0)
10001fb6:	fcd42823          	sw	a3,-48(s0)
10001fba:	fce42623          	sw	a4,-52(s0)
10001fbe:	fcf42423          	sw	a5,-56(s0)

10001fc2 <.LBB2>:
10001fc2:	fd442783          	lw	a5,-44(s0)
10001fc6:	078a                	slli	a5,a5,0x2
10001fc8:	853e                	mv	a0,a5
10001fca:	1ff010ef          	jal	100039c8 <pvPortMalloc>
10001fce:	fea42423          	sw	a0,-24(s0)
10001fd2:	fe842783          	lw	a5,-24(s0)
10001fd6:	cf85                	beqz	a5,1000200e <.L2>
10001fd8:	06000513          	li	a0,96
10001fdc:	1ed010ef          	jal	100039c8 <pvPortMalloc>
10001fe0:	fea42623          	sw	a0,-20(s0)
10001fe4:	fec42783          	lw	a5,-20(s0)
10001fe8:	cf91                	beqz	a5,10002004 <.L3>
10001fea:	06000613          	li	a2,96
10001fee:	4581                	li	a1,0
10001ff0:	fec42503          	lw	a0,-20(s0)
10001ff4:	4d1080ef          	jal	1000acc4 <memset>
10001ff8:	fec42783          	lw	a5,-20(s0)
10001ffc:	fe842703          	lw	a4,-24(s0)
10002000:	db98                	sw	a4,48(a5)
10002002:	a801                	j	10002012 <.L4>

10002004 <.L3>:
10002004:	fe842503          	lw	a0,-24(s0)
10002008:	3b7010ef          	jal	10003bbe <vPortFree>
1000200c:	a019                	j	10002012 <.L4>

1000200e <.L2>:
1000200e:	fe042623          	sw	zero,-20(s0)

10002012 <.L4>:
10002012:	fec42783          	lw	a5,-20(s0)
10002016:	c38d                	beqz	a5,10002038 <.L5>
10002018:	4881                	li	a7,0
1000201a:	fec42803          	lw	a6,-20(s0)
1000201e:	fc842783          	lw	a5,-56(s0)
10002022:	fcc42703          	lw	a4,-52(s0)
10002026:	fd042683          	lw	a3,-48(s0)
1000202a:	fd442603          	lw	a2,-44(s0)
1000202e:	fd842583          	lw	a1,-40(s0)
10002032:	fdc42503          	lw	a0,-36(s0)
10002036:	289d                	jal	100020ac <prvInitialiseNewTask>

10002038 <.L5>:
10002038:	fec42783          	lw	a5,-20(s0)
1000203c:	853e                	mv	a0,a5
1000203e:	50f2                	lw	ra,60(sp)
10002040:	5462                	lw	s0,56(sp)
10002042:	6121                	addi	sp,sp,64
10002044:	8082                	ret

10002046 <xTaskCreate>:
10002046:	7139                	addi	sp,sp,-64
10002048:	de06                	sw	ra,60(sp)
1000204a:	dc22                	sw	s0,56(sp)
1000204c:	0080                	addi	s0,sp,64
1000204e:	fca42e23          	sw	a0,-36(s0)
10002052:	fcb42c23          	sw	a1,-40(s0)
10002056:	fcc42a23          	sw	a2,-44(s0)
1000205a:	fcd42823          	sw	a3,-48(s0)
1000205e:	fce42623          	sw	a4,-52(s0)
10002062:	fcf42423          	sw	a5,-56(s0)
10002066:	fc842783          	lw	a5,-56(s0)
1000206a:	fcc42703          	lw	a4,-52(s0)
1000206e:	fd042683          	lw	a3,-48(s0)
10002072:	fd442603          	lw	a2,-44(s0)
10002076:	fd842583          	lw	a1,-40(s0)
1000207a:	fdc42503          	lw	a0,-36(s0)
1000207e:	3715                	jal	10001fa2 <prvCreateTask>
10002080:	fea42423          	sw	a0,-24(s0)
10002084:	fe842783          	lw	a5,-24(s0)
10002088:	cb81                	beqz	a5,10002098 <.L8>
1000208a:	fe842503          	lw	a0,-24(s0)
1000208e:	22ad                	jal	100021f8 <prvAddNewTaskToReadyList>
10002090:	4785                	li	a5,1
10002092:	fef42623          	sw	a5,-20(s0)
10002096:	a021                	j	1000209e <.L9>

10002098 <.L8>:
10002098:	57fd                	li	a5,-1
1000209a:	fef42623          	sw	a5,-20(s0)

1000209e <.L9>:
1000209e:	fec42783          	lw	a5,-20(s0)
100020a2:	853e                	mv	a0,a5
100020a4:	50f2                	lw	ra,60(sp)
100020a6:	5462                	lw	s0,56(sp)
100020a8:	6121                	addi	sp,sp,64
100020aa:	8082                	ret

100020ac <prvInitialiseNewTask>:
100020ac:	7139                	addi	sp,sp,-64
100020ae:	de06                	sw	ra,60(sp)
100020b0:	dc22                	sw	s0,56(sp)
100020b2:	0080                	addi	s0,sp,64
100020b4:	fca42e23          	sw	a0,-36(s0)
100020b8:	fcb42c23          	sw	a1,-40(s0)
100020bc:	fcc42a23          	sw	a2,-44(s0)
100020c0:	fcd42823          	sw	a3,-48(s0)
100020c4:	fce42623          	sw	a4,-52(s0)
100020c8:	fcf42423          	sw	a5,-56(s0)
100020cc:	fd042223          	sw	a6,-60(s0)
100020d0:	fd142023          	sw	a7,-64(s0)
100020d4:	fc442783          	lw	a5,-60(s0)
100020d8:	5b98                	lw	a4,48(a5)
100020da:	fd442783          	lw	a5,-44(s0)
100020de:	078a                	slli	a5,a5,0x2
100020e0:	863e                	mv	a2,a5
100020e2:	0a500593          	li	a1,165
100020e6:	853a                	mv	a0,a4
100020e8:	3dd080ef          	jal	1000acc4 <memset>
100020ec:	fc442783          	lw	a5,-60(s0)
100020f0:	5b98                	lw	a4,48(a5)
100020f2:	fd442683          	lw	a3,-44(s0)
100020f6:	400007b7          	lui	a5,0x40000
100020fa:	17fd                	addi	a5,a5,-1 # 3fffffff <__sstack+0x2ffbffff>
100020fc:	97b6                	add	a5,a5,a3
100020fe:	078a                	slli	a5,a5,0x2
10002100:	97ba                	add	a5,a5,a4
10002102:	fef42423          	sw	a5,-24(s0)
10002106:	fe842783          	lw	a5,-24(s0)
1000210a:	9bc1                	andi	a5,a5,-16
1000210c:	fef42423          	sw	a5,-24(s0)
10002110:	fd842783          	lw	a5,-40(s0)
10002114:	cbb1                	beqz	a5,10002168 <.L12>
10002116:	fe042623          	sw	zero,-20(s0)
1000211a:	a825                	j	10002152 <.L13>

1000211c <.L16>:
1000211c:	fd842703          	lw	a4,-40(s0)
10002120:	fec42783          	lw	a5,-20(s0)
10002124:	97ba                	add	a5,a5,a4
10002126:	0007c703          	lbu	a4,0(a5)
1000212a:	fc442683          	lw	a3,-60(s0)
1000212e:	fec42783          	lw	a5,-20(s0)
10002132:	97b6                	add	a5,a5,a3
10002134:	02e78a23          	sb	a4,52(a5)
10002138:	fd842703          	lw	a4,-40(s0)
1000213c:	fec42783          	lw	a5,-20(s0)
10002140:	97ba                	add	a5,a5,a4
10002142:	0007c783          	lbu	a5,0(a5)
10002146:	cf81                	beqz	a5,1000215e <.L19>
10002148:	fec42783          	lw	a5,-20(s0)
1000214c:	0785                	addi	a5,a5,1
1000214e:	fef42623          	sw	a5,-20(s0)

10002152 <.L13>:
10002152:	fec42703          	lw	a4,-20(s0)
10002156:	47bd                	li	a5,15
10002158:	fce7f2e3          	bgeu	a5,a4,1000211c <.L16>
1000215c:	a011                	j	10002160 <.L15>

1000215e <.L19>:
1000215e:	0001                	nop

10002160 <.L15>:
10002160:	fc442783          	lw	a5,-60(s0)
10002164:	040781a3          	sb	zero,67(a5)

10002168 <.L12>:
10002168:	fcc42703          	lw	a4,-52(s0)
1000216c:	4799                	li	a5,6
1000216e:	00e7f563          	bgeu	a5,a4,10002178 <.L17>
10002172:	4799                	li	a5,6
10002174:	fcf42623          	sw	a5,-52(s0)

10002178 <.L17>:
10002178:	fc442783          	lw	a5,-60(s0)
1000217c:	fcc42703          	lw	a4,-52(s0)
10002180:	d7d8                	sw	a4,44(a5)
10002182:	fc442783          	lw	a5,-60(s0)
10002186:	fcc42703          	lw	a4,-52(s0)
1000218a:	c7f8                	sw	a4,76(a5)
1000218c:	fc442783          	lw	a5,-60(s0)
10002190:	0791                	addi	a5,a5,4
10002192:	853e                	mv	a0,a5
10002194:	79d010ef          	jal	10004130 <vListInitialiseItem>
10002198:	fc442783          	lw	a5,-60(s0)
1000219c:	07e1                	addi	a5,a5,24
1000219e:	853e                	mv	a0,a5
100021a0:	791010ef          	jal	10004130 <vListInitialiseItem>
100021a4:	fc442783          	lw	a5,-60(s0)
100021a8:	fc442703          	lw	a4,-60(s0)
100021ac:	cb98                	sw	a4,16(a5)
100021ae:	471d                	li	a4,7
100021b0:	fcc42783          	lw	a5,-52(s0)
100021b4:	8f1d                	sub	a4,a4,a5
100021b6:	fc442783          	lw	a5,-60(s0)
100021ba:	cf98                	sw	a4,24(a5)
100021bc:	fc442783          	lw	a5,-60(s0)
100021c0:	fc442703          	lw	a4,-60(s0)
100021c4:	d3d8                	sw	a4,36(a5)
100021c6:	fd042603          	lw	a2,-48(s0)
100021ca:	fdc42583          	lw	a1,-36(s0)
100021ce:	fe842503          	lw	a0,-24(s0)
100021d2:	64d010ef          	jal	1000401e <pxPortInitialiseStack>
100021d6:	872a                	mv	a4,a0
100021d8:	fc442783          	lw	a5,-60(s0)
100021dc:	c398                	sw	a4,0(a5)
100021de:	fc842783          	lw	a5,-56(s0)
100021e2:	c791                	beqz	a5,100021ee <.L20>
100021e4:	fc842783          	lw	a5,-56(s0)
100021e8:	fc442703          	lw	a4,-60(s0)
100021ec:	c398                	sw	a4,0(a5)

100021ee <.L20>:
100021ee:	0001                	nop
100021f0:	50f2                	lw	ra,60(sp)
100021f2:	5462                	lw	s0,56(sp)
100021f4:	6121                	addi	sp,sp,64
100021f6:	8082                	ret

100021f8 <prvAddNewTaskToReadyList>:
100021f8:	7179                	addi	sp,sp,-48
100021fa:	d606                	sw	ra,44(sp)
100021fc:	d422                	sw	s0,40(sp)
100021fe:	1800                	addi	s0,sp,48
10002200:	fca42e23          	sw	a0,-36(s0)
10002204:	30047073          	csrci	mstatus,8
10002208:	1000f7b7          	lui	a5,0x1000f
1000220c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002210:	00178713          	addi	a4,a5,1
10002214:	1000f7b7          	lui	a5,0x1000f
10002218:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
1000221c:	1000f7b7          	lui	a5,0x1000f
10002220:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
10002224:	00178713          	addi	a4,a5,1
10002228:	1000f7b7          	lui	a5,0x1000f
1000222c:	12e7a223          	sw	a4,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
10002230:	1000f7b7          	lui	a5,0x1000f
10002234:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002238:	e38d                	bnez	a5,1000225a <.L22>
1000223a:	1000f7b7          	lui	a5,0x1000f
1000223e:	fdc42703          	lw	a4,-36(s0)
10002242:	02e7a223          	sw	a4,36(a5) # 1000f024 <pxCurrentTCB>
10002246:	1000f7b7          	lui	a5,0x1000f
1000224a:	1247a703          	lw	a4,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
1000224e:	4785                	li	a5,1
10002250:	02f71a63          	bne	a4,a5,10002284 <.L23>
10002254:	1a6010ef          	jal	100033fa <prvInitialiseTaskLists>
10002258:	a035                	j	10002284 <.L23>

1000225a <.L22>:
1000225a:	1000f7b7          	lui	a5,0x1000f
1000225e:	1307a783          	lw	a5,304(a5) # 1000f130 <xSchedulerRunning>
10002262:	e38d                	bnez	a5,10002284 <.L23>
10002264:	1000f7b7          	lui	a5,0x1000f
10002268:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
1000226c:	57d8                	lw	a4,44(a5)
1000226e:	fdc42783          	lw	a5,-36(s0)
10002272:	57dc                	lw	a5,44(a5)
10002274:	00e7e863          	bltu	a5,a4,10002284 <.L23>
10002278:	1000f7b7          	lui	a5,0x1000f
1000227c:	fdc42703          	lw	a4,-36(s0)
10002280:	02e7a223          	sw	a4,36(a5) # 1000f024 <pxCurrentTCB>

10002284 <.L23>:
10002284:	1000f7b7          	lui	a5,0x1000f
10002288:	1407a783          	lw	a5,320(a5) # 1000f140 <uxTaskNumber>
1000228c:	00178713          	addi	a4,a5,1
10002290:	1000f7b7          	lui	a5,0x1000f
10002294:	14e7a023          	sw	a4,320(a5) # 1000f140 <uxTaskNumber>
10002298:	1000f7b7          	lui	a5,0x1000f
1000229c:	1407a703          	lw	a4,320(a5) # 1000f140 <uxTaskNumber>
100022a0:	fdc42783          	lw	a5,-36(s0)
100022a4:	c3f8                	sw	a4,68(a5)
100022a6:	fdc42783          	lw	a5,-36(s0)
100022aa:	57dc                	lw	a5,44(a5)
100022ac:	4705                	li	a4,1
100022ae:	00f71733          	sll	a4,a4,a5
100022b2:	1000f7b7          	lui	a5,0x1000f
100022b6:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
100022ba:	8f5d                	or	a4,a4,a5
100022bc:	1000f7b7          	lui	a5,0x1000f
100022c0:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

100022c4 <.LBB3>:
100022c4:	fdc42783          	lw	a5,-36(s0)
100022c8:	57d8                	lw	a4,44(a5)
100022ca:	1000f7b7          	lui	a5,0x1000f
100022ce:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
100022d2:	87ba                	mv	a5,a4
100022d4:	078a                	slli	a5,a5,0x2
100022d6:	97ba                	add	a5,a5,a4
100022d8:	078a                	slli	a5,a5,0x2
100022da:	97b6                	add	a5,a5,a3
100022dc:	43dc                	lw	a5,4(a5)
100022de:	fef42623          	sw	a5,-20(s0)
100022e2:	fdc42783          	lw	a5,-36(s0)
100022e6:	fec42703          	lw	a4,-20(s0)
100022ea:	c798                	sw	a4,8(a5)
100022ec:	fec42783          	lw	a5,-20(s0)
100022f0:	4798                	lw	a4,8(a5)
100022f2:	fdc42783          	lw	a5,-36(s0)
100022f6:	c7d8                	sw	a4,12(a5)
100022f8:	fec42783          	lw	a5,-20(s0)
100022fc:	479c                	lw	a5,8(a5)
100022fe:	fdc42703          	lw	a4,-36(s0)
10002302:	0711                	addi	a4,a4,4
10002304:	c3d8                	sw	a4,4(a5)
10002306:	fdc42783          	lw	a5,-36(s0)
1000230a:	00478713          	addi	a4,a5,4
1000230e:	fec42783          	lw	a5,-20(s0)
10002312:	c798                	sw	a4,8(a5)
10002314:	fdc42783          	lw	a5,-36(s0)
10002318:	57d8                	lw	a4,44(a5)
1000231a:	87ba                	mv	a5,a4
1000231c:	078a                	slli	a5,a5,0x2
1000231e:	97ba                	add	a5,a5,a4
10002320:	078a                	slli	a5,a5,0x2
10002322:	1000f737          	lui	a4,0x1000f
10002326:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
1000232a:	973e                	add	a4,a4,a5
1000232c:	fdc42783          	lw	a5,-36(s0)
10002330:	cbd8                	sw	a4,20(a5)
10002332:	fdc42783          	lw	a5,-36(s0)
10002336:	57d8                	lw	a4,44(a5)
10002338:	1000f7b7          	lui	a5,0x1000f
1000233c:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002340:	87ba                	mv	a5,a4
10002342:	078a                	slli	a5,a5,0x2
10002344:	97ba                	add	a5,a5,a4
10002346:	078a                	slli	a5,a5,0x2
10002348:	97b6                	add	a5,a5,a3
1000234a:	439c                	lw	a5,0(a5)
1000234c:	fdc42703          	lw	a4,-36(s0)
10002350:	5758                	lw	a4,44(a4)
10002352:	00178693          	addi	a3,a5,1
10002356:	1000f7b7          	lui	a5,0x1000f
1000235a:	02878613          	addi	a2,a5,40 # 1000f028 <pxReadyTasksLists>
1000235e:	87ba                	mv	a5,a4
10002360:	078a                	slli	a5,a5,0x2
10002362:	97ba                	add	a5,a5,a4
10002364:	078a                	slli	a5,a5,0x2
10002366:	97b2                	add	a5,a5,a2
10002368:	c394                	sw	a3,0(a5)

1000236a <.LBE3>:
1000236a:	1000f7b7          	lui	a5,0x1000f
1000236e:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002372:	fff78713          	addi	a4,a5,-1
10002376:	1000f7b7          	lui	a5,0x1000f
1000237a:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
1000237e:	1000f7b7          	lui	a5,0x1000f
10002382:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002386:	e399                	bnez	a5,1000238c <.L24>
10002388:	30046073          	csrsi	mstatus,8

1000238c <.L24>:
1000238c:	1000f7b7          	lui	a5,0x1000f
10002390:	1307a783          	lw	a5,304(a5) # 1000f130 <xSchedulerRunning>
10002394:	cf89                	beqz	a5,100023ae <.L26>
10002396:	1000f7b7          	lui	a5,0x1000f
1000239a:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
1000239e:	57d8                	lw	a4,44(a5)
100023a0:	fdc42783          	lw	a5,-36(s0)
100023a4:	57dc                	lw	a5,44(a5)
100023a6:	00f77463          	bgeu	a4,a5,100023ae <.L26>
100023aa:	00000073          	ecall

100023ae <.L26>:
100023ae:	0001                	nop
100023b0:	50b2                	lw	ra,44(sp)
100023b2:	5422                	lw	s0,40(sp)
100023b4:	6145                	addi	sp,sp,48
100023b6:	8082                	ret

100023b8 <vTaskDelete>:
100023b8:	7179                	addi	sp,sp,-48
100023ba:	d606                	sw	ra,44(sp)
100023bc:	d422                	sw	s0,40(sp)
100023be:	1800                	addi	s0,sp,48
100023c0:	fca42e23          	sw	a0,-36(s0)
100023c4:	fe042623          	sw	zero,-20(s0)
100023c8:	30047073          	csrci	mstatus,8
100023cc:	1000f7b7          	lui	a5,0x1000f
100023d0:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100023d4:	00178713          	addi	a4,a5,1
100023d8:	1000f7b7          	lui	a5,0x1000f
100023dc:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100023e0:	fdc42783          	lw	a5,-36(s0)
100023e4:	e791                	bnez	a5,100023f0 <.L28>
100023e6:	1000f7b7          	lui	a5,0x1000f
100023ea:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100023ee:	a019                	j	100023f4 <.L29>

100023f0 <.L28>:
100023f0:	fdc42783          	lw	a5,-36(s0)

100023f4 <.L29>:
100023f4:	fef42423          	sw	a5,-24(s0)
100023f8:	fe842783          	lw	a5,-24(s0)
100023fc:	0791                	addi	a5,a5,4
100023fe:	853e                	mv	a0,a5
10002400:	65f010ef          	jal	1000425e <uxListRemove>
10002404:	87aa                	mv	a5,a0
10002406:	e3a1                	bnez	a5,10002446 <.L30>
10002408:	fe842783          	lw	a5,-24(s0)
1000240c:	57d8                	lw	a4,44(a5)
1000240e:	1000f7b7          	lui	a5,0x1000f
10002412:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002416:	87ba                	mv	a5,a4
10002418:	078a                	slli	a5,a5,0x2
1000241a:	97ba                	add	a5,a5,a4
1000241c:	078a                	slli	a5,a5,0x2
1000241e:	97b6                	add	a5,a5,a3
10002420:	439c                	lw	a5,0(a5)
10002422:	e395                	bnez	a5,10002446 <.L30>
10002424:	fe842783          	lw	a5,-24(s0)
10002428:	57dc                	lw	a5,44(a5)
1000242a:	4705                	li	a4,1
1000242c:	00f717b3          	sll	a5,a4,a5
10002430:	fff7c713          	not	a4,a5
10002434:	1000f7b7          	lui	a5,0x1000f
10002438:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
1000243c:	8f7d                	and	a4,a4,a5
1000243e:	1000f7b7          	lui	a5,0x1000f
10002442:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

10002446 <.L30>:
10002446:	fe842783          	lw	a5,-24(s0)
1000244a:	579c                	lw	a5,40(a5)
1000244c:	c799                	beqz	a5,1000245a <.L31>
1000244e:	fe842783          	lw	a5,-24(s0)
10002452:	07e1                	addi	a5,a5,24
10002454:	853e                	mv	a0,a5
10002456:	609010ef          	jal	1000425e <uxListRemove>

1000245a <.L31>:
1000245a:	1000f7b7          	lui	a5,0x1000f
1000245e:	1407a783          	lw	a5,320(a5) # 1000f140 <uxTaskNumber>
10002462:	00178713          	addi	a4,a5,1
10002466:	1000f7b7          	lui	a5,0x1000f
1000246a:	14e7a023          	sw	a4,320(a5) # 1000f140 <uxTaskNumber>
1000246e:	1000f7b7          	lui	a5,0x1000f
10002472:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002476:	fe842703          	lw	a4,-24(s0)
1000247a:	00f71463          	bne	a4,a5,10002482 <.L32>
1000247e:	4785                	li	a5,1
10002480:	a011                	j	10002484 <.L33>

10002482 <.L32>:
10002482:	4781                	li	a5,0

10002484 <.L33>:
10002484:	fef42223          	sw	a5,-28(s0)
10002488:	1000f7b7          	lui	a5,0x1000f
1000248c:	1307a783          	lw	a5,304(a5) # 1000f130 <xSchedulerRunning>
10002490:	cf85                	beqz	a5,100024c8 <.L34>
10002492:	fe442783          	lw	a5,-28(s0)
10002496:	cb8d                	beqz	a5,100024c8 <.L34>
10002498:	fe842783          	lw	a5,-24(s0)
1000249c:	0791                	addi	a5,a5,4
1000249e:	85be                	mv	a1,a5
100024a0:	1000f7b7          	lui	a5,0x1000f
100024a4:	0f878513          	addi	a0,a5,248 # 1000f0f8 <xTasksWaitingTermination>
100024a8:	4a7010ef          	jal	1000414e <vListInsertEnd>
100024ac:	1000f7b7          	lui	a5,0x1000f
100024b0:	10c7a783          	lw	a5,268(a5) # 1000f10c <uxDeletedTasksWaitingCleanUp>
100024b4:	00178713          	addi	a4,a5,1
100024b8:	1000f7b7          	lui	a5,0x1000f
100024bc:	10e7a623          	sw	a4,268(a5) # 1000f10c <uxDeletedTasksWaitingCleanUp>
100024c0:	4785                	li	a5,1
100024c2:	fef42623          	sw	a5,-20(s0)
100024c6:	a829                	j	100024e0 <.L35>

100024c8 <.L34>:
100024c8:	1000f7b7          	lui	a5,0x1000f
100024cc:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
100024d0:	fff78713          	addi	a4,a5,-1
100024d4:	1000f7b7          	lui	a5,0x1000f
100024d8:	12e7a223          	sw	a4,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
100024dc:	30c010ef          	jal	100037e8 <prvResetNextTaskUnblockTime>

100024e0 <.L35>:
100024e0:	1000f7b7          	lui	a5,0x1000f
100024e4:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100024e8:	fff78713          	addi	a4,a5,-1
100024ec:	1000f7b7          	lui	a5,0x1000f
100024f0:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100024f4:	1000f7b7          	lui	a5,0x1000f
100024f8:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100024fc:	e399                	bnez	a5,10002502 <.L36>
100024fe:	30046073          	csrsi	mstatus,8

10002502 <.L36>:
10002502:	fec42703          	lw	a4,-20(s0)
10002506:	4785                	li	a5,1
10002508:	00f70663          	beq	a4,a5,10002514 <.L37>
1000250c:	fe842503          	lw	a0,-24(s0)
10002510:	2b2010ef          	jal	100037c2 <prvDeleteTCB>

10002514 <.L37>:
10002514:	1000f7b7          	lui	a5,0x1000f
10002518:	1307a783          	lw	a5,304(a5) # 1000f130 <xSchedulerRunning>
1000251c:	cb99                	beqz	a5,10002532 <.L39>
1000251e:	1000f7b7          	lui	a5,0x1000f
10002522:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002526:	fe842703          	lw	a4,-24(s0)
1000252a:	00f71463          	bne	a4,a5,10002532 <.L39>
1000252e:	00000073          	ecall

10002532 <.L39>:
10002532:	0001                	nop
10002534:	50b2                	lw	ra,44(sp)
10002536:	5422                	lw	s0,40(sp)
10002538:	6145                	addi	sp,sp,48
1000253a:	8082                	ret

1000253c <eTaskGetState>:
1000253c:	7139                	addi	sp,sp,-64
1000253e:	de06                	sw	ra,60(sp)
10002540:	dc22                	sw	s0,56(sp)
10002542:	0080                	addi	s0,sp,64
10002544:	fca42623          	sw	a0,-52(s0)
10002548:	fcc42783          	lw	a5,-52(s0)
1000254c:	fef42223          	sw	a5,-28(s0)
10002550:	1000f7b7          	lui	a5,0x1000f
10002554:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002558:	fe442703          	lw	a4,-28(s0)
1000255c:	00f71563          	bne	a4,a5,10002566 <.L52>
10002560:	fe042623          	sw	zero,-20(s0)
10002564:	a215                	j	10002688 <.L53>

10002566 <.L52>:
10002566:	30047073          	csrci	mstatus,8
1000256a:	1000f7b7          	lui	a5,0x1000f
1000256e:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002572:	00178713          	addi	a4,a5,1
10002576:	1000f7b7          	lui	a5,0x1000f
1000257a:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
1000257e:	fe442783          	lw	a5,-28(s0)
10002582:	4bdc                	lw	a5,20(a5)
10002584:	fef42023          	sw	a5,-32(s0)
10002588:	fe442783          	lw	a5,-28(s0)
1000258c:	579c                	lw	a5,40(a5)
1000258e:	fcf42e23          	sw	a5,-36(s0)
10002592:	1000f7b7          	lui	a5,0x1000f
10002596:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
1000259a:	fcf42c23          	sw	a5,-40(s0)
1000259e:	1000f7b7          	lui	a5,0x1000f
100025a2:	0e07a783          	lw	a5,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
100025a6:	fcf42a23          	sw	a5,-44(s0)
100025aa:	1000f7b7          	lui	a5,0x1000f
100025ae:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100025b2:	fff78713          	addi	a4,a5,-1
100025b6:	1000f7b7          	lui	a5,0x1000f
100025ba:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100025be:	1000f7b7          	lui	a5,0x1000f
100025c2:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100025c6:	e399                	bnez	a5,100025cc <.L54>
100025c8:	30046073          	csrsi	mstatus,8

100025cc <.L54>:
100025cc:	fdc42703          	lw	a4,-36(s0)
100025d0:	1000f7b7          	lui	a5,0x1000f
100025d4:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
100025d8:	00f71663          	bne	a4,a5,100025e4 <.L55>
100025dc:	4785                	li	a5,1
100025de:	fef42623          	sw	a5,-20(s0)
100025e2:	a05d                	j	10002688 <.L53>

100025e4 <.L55>:
100025e4:	fe042703          	lw	a4,-32(s0)
100025e8:	fd842783          	lw	a5,-40(s0)
100025ec:	00f70863          	beq	a4,a5,100025fc <.L56>
100025f0:	fe042703          	lw	a4,-32(s0)
100025f4:	fd442783          	lw	a5,-44(s0)
100025f8:	00f71663          	bne	a4,a5,10002604 <.L57>

100025fc <.L56>:
100025fc:	4789                	li	a5,2
100025fe:	fef42623          	sw	a5,-20(s0)
10002602:	a059                	j	10002688 <.L53>

10002604 <.L57>:
10002604:	fe042703          	lw	a4,-32(s0)
10002608:	1000f7b7          	lui	a5,0x1000f
1000260c:	11078793          	addi	a5,a5,272 # 1000f110 <xSuspendedTaskList>
10002610:	04f71a63          	bne	a4,a5,10002664 <.L58>
10002614:	fe442783          	lw	a5,-28(s0)
10002618:	579c                	lw	a5,40(a5)
1000261a:	e3a9                	bnez	a5,1000265c <.L59>

1000261c <.LBB5>:
1000261c:	478d                	li	a5,3
1000261e:	fef42623          	sw	a5,-20(s0)
10002622:	fe042423          	sw	zero,-24(s0)
10002626:	a035                	j	10002652 <.L60>

10002628 <.L63>:
10002628:	fe442703          	lw	a4,-28(s0)
1000262c:	fe842783          	lw	a5,-24(s0)
10002630:	97ba                	add	a5,a5,a4
10002632:	05c7c783          	lbu	a5,92(a5)
10002636:	0ff7f713          	zext.b	a4,a5
1000263a:	4785                	li	a5,1
1000263c:	00f71663          	bne	a4,a5,10002648 <.L61>
10002640:	4789                	li	a5,2
10002642:	fef42623          	sw	a5,-20(s0)
10002646:	a089                	j	10002688 <.L53>

10002648 <.L61>:
10002648:	fe842783          	lw	a5,-24(s0)
1000264c:	0785                	addi	a5,a5,1
1000264e:	fef42423          	sw	a5,-24(s0)

10002652 <.L60>:
10002652:	fe842783          	lw	a5,-24(s0)
10002656:	fcf059e3          	blez	a5,10002628 <.L63>
1000265a:	a03d                	j	10002688 <.L53>

1000265c <.L59>:
1000265c:	4789                	li	a5,2
1000265e:	fef42623          	sw	a5,-20(s0)
10002662:	a01d                	j	10002688 <.L53>

10002664 <.L58>:
10002664:	fe042703          	lw	a4,-32(s0)
10002668:	1000f7b7          	lui	a5,0x1000f
1000266c:	0f878793          	addi	a5,a5,248 # 1000f0f8 <xTasksWaitingTermination>
10002670:	00f70563          	beq	a4,a5,1000267a <.L64>
10002674:	fe042783          	lw	a5,-32(s0)
10002678:	e789                	bnez	a5,10002682 <.L65>

1000267a <.L64>:
1000267a:	4791                	li	a5,4
1000267c:	fef42623          	sw	a5,-20(s0)
10002680:	a021                	j	10002688 <.L53>

10002682 <.L65>:
10002682:	4785                	li	a5,1
10002684:	fef42623          	sw	a5,-20(s0)

10002688 <.L53>:
10002688:	fec42783          	lw	a5,-20(s0)
1000268c:	853e                	mv	a0,a5
1000268e:	50f2                	lw	ra,60(sp)
10002690:	5462                	lw	s0,56(sp)
10002692:	6121                	addi	sp,sp,64
10002694:	8082                	ret

10002696 <prvCreateIdleTasks>:
10002696:	7179                	addi	sp,sp,-48
10002698:	d606                	sw	ra,44(sp)
1000269a:	d422                	sw	s0,40(sp)
1000269c:	1800                	addi	s0,sp,48
1000269e:	4785                	li	a5,1
100026a0:	fef42623          	sw	a5,-20(s0)
100026a4:	fc042823          	sw	zero,-48(s0)
100026a8:	fc042a23          	sw	zero,-44(s0)
100026ac:	fc042c23          	sw	zero,-40(s0)
100026b0:	fc042e23          	sw	zero,-36(s0)
100026b4:	fe042023          	sw	zero,-32(s0)
100026b8:	fe042223          	sw	zero,-28(s0)
100026bc:	a825                	j	100026f4 <.L130>

100026be <.L133>:
100026be:	1000c7b7          	lui	a5,0x1000c
100026c2:	d5c78713          	addi	a4,a5,-676 # 1000bd5c <.LC0>
100026c6:	fe442783          	lw	a5,-28(s0)
100026ca:	97ba                	add	a5,a5,a4
100026cc:	0007c703          	lbu	a4,0(a5)
100026d0:	fe442783          	lw	a5,-28(s0)
100026d4:	17c1                	addi	a5,a5,-16
100026d6:	97a2                	add	a5,a5,s0
100026d8:	fee78023          	sb	a4,-32(a5)
100026dc:	fe442783          	lw	a5,-28(s0)
100026e0:	17c1                	addi	a5,a5,-16
100026e2:	97a2                	add	a5,a5,s0
100026e4:	fe07c783          	lbu	a5,-32(a5)
100026e8:	cf81                	beqz	a5,10002700 <.L139>
100026ea:	fe442783          	lw	a5,-28(s0)
100026ee:	0785                	addi	a5,a5,1
100026f0:	fef42223          	sw	a5,-28(s0)

100026f4 <.L130>:
100026f4:	fe442703          	lw	a4,-28(s0)
100026f8:	47b9                	li	a5,14
100026fa:	fce7f2e3          	bgeu	a5,a4,100026be <.L133>
100026fe:	a011                	j	10002702 <.L132>

10002700 <.L139>:
10002700:	0001                	nop

10002702 <.L132>:
10002702:	fe442783          	lw	a5,-28(s0)
10002706:	17c1                	addi	a5,a5,-16
10002708:	97a2                	add	a5,a5,s0
1000270a:	fe078023          	sb	zero,-32(a5)
1000270e:	fe042423          	sw	zero,-24(s0)
10002712:	a0a9                	j	1000275c <.L134>

10002714 <.L137>:
10002714:	100037b7          	lui	a5,0x10003
10002718:	3e478793          	addi	a5,a5,996 # 100033e4 <prvIdleTask>
1000271c:	fef42023          	sw	a5,-32(s0)
10002720:	fe842783          	lw	a5,-24(s0)
10002724:	00279713          	slli	a4,a5,0x2
10002728:	1000f7b7          	lui	a5,0x1000f
1000272c:	14878793          	addi	a5,a5,328 # 1000f148 <xIdleTaskHandles>
10002730:	97ba                	add	a5,a5,a4
10002732:	fd040593          	addi	a1,s0,-48
10002736:	4701                	li	a4,0
10002738:	4681                	li	a3,0
1000273a:	20000613          	li	a2,512
1000273e:	fe042503          	lw	a0,-32(s0)
10002742:	3211                	jal	10002046 <xTaskCreate>
10002744:	fea42623          	sw	a0,-20(s0)
10002748:	fec42703          	lw	a4,-20(s0)
1000274c:	4785                	li	a5,1
1000274e:	00f71c63          	bne	a4,a5,10002766 <.L140>
10002752:	fe842783          	lw	a5,-24(s0)
10002756:	0785                	addi	a5,a5,1
10002758:	fef42423          	sw	a5,-24(s0)

1000275c <.L134>:
1000275c:	fe842783          	lw	a5,-24(s0)
10002760:	faf05ae3          	blez	a5,10002714 <.L137>
10002764:	a011                	j	10002768 <.L136>

10002766 <.L140>:
10002766:	0001                	nop

10002768 <.L136>:
10002768:	fec42783          	lw	a5,-20(s0)
1000276c:	853e                	mv	a0,a5
1000276e:	50b2                	lw	ra,44(sp)
10002770:	5422                	lw	s0,40(sp)
10002772:	6145                	addi	sp,sp,48
10002774:	8082                	ret

10002776 <vTaskStartScheduler>:
10002776:	1101                	addi	sp,sp,-32
10002778:	ce06                	sw	ra,28(sp)
1000277a:	cc22                	sw	s0,24(sp)
1000277c:	1000                	addi	s0,sp,32
1000277e:	3f21                	jal	10002696 <prvCreateIdleTasks>
10002780:	fea42623          	sw	a0,-20(s0)
10002784:	fec42703          	lw	a4,-20(s0)
10002788:	4785                	li	a5,1
1000278a:	00f71663          	bne	a4,a5,10002796 <.L142>
1000278e:	345010ef          	jal	100042d2 <xTimerCreateTimerTask>
10002792:	fea42623          	sw	a0,-20(s0)

10002796 <.L142>:
10002796:	fec42703          	lw	a4,-20(s0)
1000279a:	4785                	li	a5,1
1000279c:	02f71463          	bne	a4,a5,100027c4 <.L143>
100027a0:	30047073          	csrci	mstatus,8
100027a4:	1000f7b7          	lui	a5,0x1000f
100027a8:	577d                	li	a4,-1
100027aa:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>
100027ae:	1000f7b7          	lui	a5,0x1000f
100027b2:	4705                	li	a4,1
100027b4:	12e7a823          	sw	a4,304(a5) # 1000f130 <xSchedulerRunning>
100027b8:	1000f7b7          	lui	a5,0x1000f
100027bc:	1207a423          	sw	zero,296(a5) # 1000f128 <xTickCount>
100027c0:	03d010ef          	jal	10003ffc <xPortStartScheduler>

100027c4 <.L143>:
100027c4:	1000b7b7          	lui	a5,0x1000b
100027c8:	d407a783          	lw	a5,-704(a5) # 1000ad40 <__etext>
100027cc:	0001                	nop
100027ce:	40f2                	lw	ra,28(sp)
100027d0:	4462                	lw	s0,24(sp)
100027d2:	6105                	addi	sp,sp,32
100027d4:	8082                	ret

100027d6 <vTaskSuspendAll>:
100027d6:	1141                	addi	sp,sp,-16
100027d8:	c606                	sw	ra,12(sp)
100027da:	c422                	sw	s0,8(sp)
100027dc:	0800                	addi	s0,sp,16
100027de:	1000f7b7          	lui	a5,0x1000f
100027e2:	14c7a783          	lw	a5,332(a5) # 1000f14c <uxSchedulerSuspended>
100027e6:	00178713          	addi	a4,a5,1
100027ea:	1000f7b7          	lui	a5,0x1000f
100027ee:	14e7a623          	sw	a4,332(a5) # 1000f14c <uxSchedulerSuspended>
100027f2:	0001                	nop
100027f4:	40b2                	lw	ra,12(sp)
100027f6:	4422                	lw	s0,8(sp)
100027f8:	0141                	addi	sp,sp,16
100027fa:	8082                	ret

100027fc <xTaskResumeAll>:
100027fc:	7179                	addi	sp,sp,-48
100027fe:	d606                	sw	ra,44(sp)
10002800:	d422                	sw	s0,40(sp)
10002802:	1800                	addi	s0,sp,48
10002804:	fe042623          	sw	zero,-20(s0)
10002808:	fe042423          	sw	zero,-24(s0)
1000280c:	30047073          	csrci	mstatus,8
10002810:	1000f7b7          	lui	a5,0x1000f
10002814:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002818:	00178713          	addi	a4,a5,1
1000281c:	1000f7b7          	lui	a5,0x1000f
10002820:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>

10002824 <.LBB15>:
10002824:	fe042023          	sw	zero,-32(s0)
10002828:	1000f7b7          	lui	a5,0x1000f
1000282c:	14c7a783          	lw	a5,332(a5) # 1000f14c <uxSchedulerSuspended>
10002830:	fff78713          	addi	a4,a5,-1
10002834:	1000f7b7          	lui	a5,0x1000f
10002838:	14e7a623          	sw	a4,332(a5) # 1000f14c <uxSchedulerSuspended>
1000283c:	1000f7b7          	lui	a5,0x1000f
10002840:	14c7a783          	lw	a5,332(a5) # 1000f14c <uxSchedulerSuspended>
10002844:	24079263          	bnez	a5,10002a88 <.L149>
10002848:	1000f7b7          	lui	a5,0x1000f
1000284c:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
10002850:	22078c63          	beqz	a5,10002a88 <.L149>
10002854:	aa4d                	j	10002a06 <.L150>

10002856 <.L154>:
10002856:	1000f7b7          	lui	a5,0x1000f
1000285a:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
1000285e:	47dc                	lw	a5,12(a5)
10002860:	47dc                	lw	a5,12(a5)
10002862:	fef42623          	sw	a5,-20(s0)

10002866 <.LBB16>:
10002866:	fec42783          	lw	a5,-20(s0)
1000286a:	579c                	lw	a5,40(a5)
1000286c:	fcf42e23          	sw	a5,-36(s0)
10002870:	fec42783          	lw	a5,-20(s0)
10002874:	4fdc                	lw	a5,28(a5)
10002876:	fec42703          	lw	a4,-20(s0)
1000287a:	5318                	lw	a4,32(a4)
1000287c:	c798                	sw	a4,8(a5)
1000287e:	fec42783          	lw	a5,-20(s0)
10002882:	539c                	lw	a5,32(a5)
10002884:	fec42703          	lw	a4,-20(s0)
10002888:	4f58                	lw	a4,28(a4)
1000288a:	c3d8                	sw	a4,4(a5)
1000288c:	fdc42783          	lw	a5,-36(s0)
10002890:	43d8                	lw	a4,4(a5)
10002892:	fec42783          	lw	a5,-20(s0)
10002896:	07e1                	addi	a5,a5,24
10002898:	00f71863          	bne	a4,a5,100028a8 <.L151>
1000289c:	fec42783          	lw	a5,-20(s0)
100028a0:	5398                	lw	a4,32(a5)
100028a2:	fdc42783          	lw	a5,-36(s0)
100028a6:	c3d8                	sw	a4,4(a5)

100028a8 <.L151>:
100028a8:	fec42783          	lw	a5,-20(s0)
100028ac:	0207a423          	sw	zero,40(a5)
100028b0:	fdc42783          	lw	a5,-36(s0)
100028b4:	439c                	lw	a5,0(a5)
100028b6:	fff78713          	addi	a4,a5,-1
100028ba:	fdc42783          	lw	a5,-36(s0)
100028be:	c398                	sw	a4,0(a5)

100028c0 <.LBB17>:
100028c0:	fec42783          	lw	a5,-20(s0)
100028c4:	4bdc                	lw	a5,20(a5)
100028c6:	fcf42c23          	sw	a5,-40(s0)
100028ca:	fec42783          	lw	a5,-20(s0)
100028ce:	479c                	lw	a5,8(a5)
100028d0:	fec42703          	lw	a4,-20(s0)
100028d4:	4758                	lw	a4,12(a4)
100028d6:	c798                	sw	a4,8(a5)
100028d8:	fec42783          	lw	a5,-20(s0)
100028dc:	47dc                	lw	a5,12(a5)
100028de:	fec42703          	lw	a4,-20(s0)
100028e2:	4718                	lw	a4,8(a4)
100028e4:	c3d8                	sw	a4,4(a5)
100028e6:	fd842783          	lw	a5,-40(s0)
100028ea:	43d8                	lw	a4,4(a5)
100028ec:	fec42783          	lw	a5,-20(s0)
100028f0:	0791                	addi	a5,a5,4
100028f2:	00f71863          	bne	a4,a5,10002902 <.L152>
100028f6:	fec42783          	lw	a5,-20(s0)
100028fa:	47d8                	lw	a4,12(a5)
100028fc:	fd842783          	lw	a5,-40(s0)
10002900:	c3d8                	sw	a4,4(a5)

10002902 <.L152>:
10002902:	fec42783          	lw	a5,-20(s0)
10002906:	0007aa23          	sw	zero,20(a5)
1000290a:	fd842783          	lw	a5,-40(s0)
1000290e:	439c                	lw	a5,0(a5)
10002910:	fff78713          	addi	a4,a5,-1
10002914:	fd842783          	lw	a5,-40(s0)
10002918:	c398                	sw	a4,0(a5)

1000291a <.LBE17>:
1000291a:	fec42783          	lw	a5,-20(s0)
1000291e:	57dc                	lw	a5,44(a5)
10002920:	4705                	li	a4,1
10002922:	00f71733          	sll	a4,a4,a5
10002926:	1000f7b7          	lui	a5,0x1000f
1000292a:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
1000292e:	8f5d                	or	a4,a4,a5
10002930:	1000f7b7          	lui	a5,0x1000f
10002934:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

10002938 <.LBB18>:
10002938:	fec42783          	lw	a5,-20(s0)
1000293c:	57d8                	lw	a4,44(a5)
1000293e:	1000f7b7          	lui	a5,0x1000f
10002942:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002946:	87ba                	mv	a5,a4
10002948:	078a                	slli	a5,a5,0x2
1000294a:	97ba                	add	a5,a5,a4
1000294c:	078a                	slli	a5,a5,0x2
1000294e:	97b6                	add	a5,a5,a3
10002950:	43dc                	lw	a5,4(a5)
10002952:	fcf42a23          	sw	a5,-44(s0)
10002956:	fec42783          	lw	a5,-20(s0)
1000295a:	fd442703          	lw	a4,-44(s0)
1000295e:	c798                	sw	a4,8(a5)
10002960:	fd442783          	lw	a5,-44(s0)
10002964:	4798                	lw	a4,8(a5)
10002966:	fec42783          	lw	a5,-20(s0)
1000296a:	c7d8                	sw	a4,12(a5)
1000296c:	fd442783          	lw	a5,-44(s0)
10002970:	479c                	lw	a5,8(a5)
10002972:	fec42703          	lw	a4,-20(s0)
10002976:	0711                	addi	a4,a4,4
10002978:	c3d8                	sw	a4,4(a5)
1000297a:	fec42783          	lw	a5,-20(s0)
1000297e:	00478713          	addi	a4,a5,4
10002982:	fd442783          	lw	a5,-44(s0)
10002986:	c798                	sw	a4,8(a5)
10002988:	fec42783          	lw	a5,-20(s0)
1000298c:	57d8                	lw	a4,44(a5)
1000298e:	87ba                	mv	a5,a4
10002990:	078a                	slli	a5,a5,0x2
10002992:	97ba                	add	a5,a5,a4
10002994:	078a                	slli	a5,a5,0x2
10002996:	1000f737          	lui	a4,0x1000f
1000299a:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
1000299e:	973e                	add	a4,a4,a5
100029a0:	fec42783          	lw	a5,-20(s0)
100029a4:	cbd8                	sw	a4,20(a5)
100029a6:	fec42783          	lw	a5,-20(s0)
100029aa:	57d8                	lw	a4,44(a5)
100029ac:	1000f7b7          	lui	a5,0x1000f
100029b0:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
100029b4:	87ba                	mv	a5,a4
100029b6:	078a                	slli	a5,a5,0x2
100029b8:	97ba                	add	a5,a5,a4
100029ba:	078a                	slli	a5,a5,0x2
100029bc:	97b6                	add	a5,a5,a3
100029be:	439c                	lw	a5,0(a5)
100029c0:	fec42703          	lw	a4,-20(s0)
100029c4:	5758                	lw	a4,44(a4)
100029c6:	00178693          	addi	a3,a5,1
100029ca:	1000f7b7          	lui	a5,0x1000f
100029ce:	02878613          	addi	a2,a5,40 # 1000f028 <pxReadyTasksLists>
100029d2:	87ba                	mv	a5,a4
100029d4:	078a                	slli	a5,a5,0x2
100029d6:	97ba                	add	a5,a5,a4
100029d8:	078a                	slli	a5,a5,0x2
100029da:	97b2                	add	a5,a5,a2
100029dc:	c394                	sw	a3,0(a5)

100029de <.LBE18>:
100029de:	fec42783          	lw	a5,-20(s0)
100029e2:	57d8                	lw	a4,44(a5)
100029e4:	1000f7b7          	lui	a5,0x1000f
100029e8:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100029ec:	57dc                	lw	a5,44(a5)
100029ee:	00e7fc63          	bgeu	a5,a4,10002a06 <.L150>
100029f2:	1000f7b7          	lui	a5,0x1000f
100029f6:	fe042703          	lw	a4,-32(s0)
100029fa:	070a                	slli	a4,a4,0x2
100029fc:	13878793          	addi	a5,a5,312 # 1000f138 <xYieldPendings>
10002a00:	97ba                	add	a5,a5,a4
10002a02:	4705                	li	a4,1
10002a04:	c398                	sw	a4,0(a5)

10002a06 <.L150>:
10002a06:	1000f7b7          	lui	a5,0x1000f
10002a0a:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
10002a0e:	439c                	lw	a5,0(a5)
10002a10:	e40793e3          	bnez	a5,10002856 <.L154>
10002a14:	fec42783          	lw	a5,-20(s0)
10002a18:	c399                	beqz	a5,10002a1e <.L155>
10002a1a:	5cf000ef          	jal	100037e8 <prvResetNextTaskUnblockTime>

10002a1e <.L155>:
10002a1e:	1000f7b7          	lui	a5,0x1000f
10002a22:	1347a783          	lw	a5,308(a5) # 1000f134 <xPendedTicks>
10002a26:	fef42223          	sw	a5,-28(s0)
10002a2a:	fe442783          	lw	a5,-28(s0)
10002a2e:	cb95                	beqz	a5,10002a62 <.L156>

10002a30 <.L158>:
10002a30:	2cb9                	jal	10002c8e <xTaskIncrementTick>
10002a32:	87aa                	mv	a5,a0
10002a34:	cb99                	beqz	a5,10002a4a <.L157>
10002a36:	1000f7b7          	lui	a5,0x1000f
10002a3a:	fe042703          	lw	a4,-32(s0)
10002a3e:	070a                	slli	a4,a4,0x2
10002a40:	13878793          	addi	a5,a5,312 # 1000f138 <xYieldPendings>
10002a44:	97ba                	add	a5,a5,a4
10002a46:	4705                	li	a4,1
10002a48:	c398                	sw	a4,0(a5)

10002a4a <.L157>:
10002a4a:	fe442783          	lw	a5,-28(s0)
10002a4e:	17fd                	addi	a5,a5,-1
10002a50:	fef42223          	sw	a5,-28(s0)
10002a54:	fe442783          	lw	a5,-28(s0)
10002a58:	ffe1                	bnez	a5,10002a30 <.L158>
10002a5a:	1000f7b7          	lui	a5,0x1000f
10002a5e:	1207aa23          	sw	zero,308(a5) # 1000f134 <xPendedTicks>

10002a62 <.L156>:
10002a62:	1000f7b7          	lui	a5,0x1000f
10002a66:	fe042703          	lw	a4,-32(s0)
10002a6a:	070a                	slli	a4,a4,0x2
10002a6c:	13878793          	addi	a5,a5,312 # 1000f138 <xYieldPendings>
10002a70:	97ba                	add	a5,a5,a4
10002a72:	439c                	lw	a5,0(a5)
10002a74:	cb91                	beqz	a5,10002a88 <.L149>
10002a76:	4785                	li	a5,1
10002a78:	fef42423          	sw	a5,-24(s0)
10002a7c:	1000f7b7          	lui	a5,0x1000f
10002a80:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002a84:	00000073          	ecall

10002a88 <.L149>:
10002a88:	1000f7b7          	lui	a5,0x1000f
10002a8c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002a90:	fff78713          	addi	a4,a5,-1
10002a94:	1000f7b7          	lui	a5,0x1000f
10002a98:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10002a9c:	1000f7b7          	lui	a5,0x1000f
10002aa0:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10002aa4:	e399                	bnez	a5,10002aaa <.L159>
10002aa6:	30046073          	csrsi	mstatus,8

10002aaa <.L159>:
10002aaa:	fe842783          	lw	a5,-24(s0)
10002aae:	853e                	mv	a0,a5
10002ab0:	50b2                	lw	ra,44(sp)
10002ab2:	5422                	lw	s0,40(sp)
10002ab4:	6145                	addi	sp,sp,48
10002ab6:	8082                	ret

10002ab8 <xTaskGetTickCount>:
10002ab8:	1101                	addi	sp,sp,-32
10002aba:	ce06                	sw	ra,28(sp)
10002abc:	cc22                	sw	s0,24(sp)
10002abe:	1000                	addi	s0,sp,32
10002ac0:	1000f7b7          	lui	a5,0x1000f
10002ac4:	1287a783          	lw	a5,296(a5) # 1000f128 <xTickCount>
10002ac8:	fef42623          	sw	a5,-20(s0)
10002acc:	fec42783          	lw	a5,-20(s0)
10002ad0:	853e                	mv	a0,a5
10002ad2:	40f2                	lw	ra,28(sp)
10002ad4:	4462                	lw	s0,24(sp)
10002ad6:	6105                	addi	sp,sp,32
10002ad8:	8082                	ret

10002ada <uxTaskGetNumberOfTasks>:
10002ada:	1141                	addi	sp,sp,-16
10002adc:	c606                	sw	ra,12(sp)
10002ade:	c422                	sw	s0,8(sp)
10002ae0:	0800                	addi	s0,sp,16
10002ae2:	1000f7b7          	lui	a5,0x1000f
10002ae6:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
10002aea:	853e                	mv	a0,a5
10002aec:	40b2                	lw	ra,12(sp)
10002aee:	4422                	lw	s0,8(sp)
10002af0:	0141                	addi	sp,sp,16
10002af2:	8082                	ret

10002af4 <pcTaskGetName>:
10002af4:	7179                	addi	sp,sp,-48
10002af6:	d606                	sw	ra,44(sp)
10002af8:	d422                	sw	s0,40(sp)
10002afa:	1800                	addi	s0,sp,48
10002afc:	fca42e23          	sw	a0,-36(s0)
10002b00:	fdc42783          	lw	a5,-36(s0)
10002b04:	e791                	bnez	a5,10002b10 <.L168>
10002b06:	1000f7b7          	lui	a5,0x1000f
10002b0a:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002b0e:	a019                	j	10002b14 <.L169>

10002b10 <.L168>:
10002b10:	fdc42783          	lw	a5,-36(s0)

10002b14 <.L169>:
10002b14:	fef42623          	sw	a5,-20(s0)
10002b18:	fec42783          	lw	a5,-20(s0)
10002b1c:	03478793          	addi	a5,a5,52
10002b20:	853e                	mv	a0,a5
10002b22:	50b2                	lw	ra,44(sp)
10002b24:	5422                	lw	s0,40(sp)
10002b26:	6145                	addi	sp,sp,48
10002b28:	8082                	ret

10002b2a <uxTaskGetSystemState>:
10002b2a:	7179                	addi	sp,sp,-48
10002b2c:	d606                	sw	ra,44(sp)
10002b2e:	d422                	sw	s0,40(sp)
10002b30:	1800                	addi	s0,sp,48
10002b32:	fca42e23          	sw	a0,-36(s0)
10002b36:	fcb42c23          	sw	a1,-40(s0)
10002b3a:	fcc42a23          	sw	a2,-44(s0)
10002b3e:	fe042623          	sw	zero,-20(s0)
10002b42:	479d                	li	a5,7
10002b44:	fef42423          	sw	a5,-24(s0)
10002b48:	3179                	jal	100027d6 <vTaskSuspendAll>
10002b4a:	1000f7b7          	lui	a5,0x1000f
10002b4e:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
10002b52:	fd842703          	lw	a4,-40(s0)
10002b56:	12f76463          	bltu	a4,a5,10002c7e <.L197>

10002b5a <.L198>:
10002b5a:	fe842783          	lw	a5,-24(s0)
10002b5e:	17fd                	addi	a5,a5,-1
10002b60:	fef42423          	sw	a5,-24(s0)
10002b64:	fec42703          	lw	a4,-20(s0)
10002b68:	87ba                	mv	a5,a4
10002b6a:	078e                	slli	a5,a5,0x3
10002b6c:	97ba                	add	a5,a5,a4
10002b6e:	078a                	slli	a5,a5,0x2
10002b70:	873e                	mv	a4,a5
10002b72:	fdc42783          	lw	a5,-36(s0)
10002b76:	00e786b3          	add	a3,a5,a4
10002b7a:	fe842703          	lw	a4,-24(s0)
10002b7e:	87ba                	mv	a5,a4
10002b80:	078a                	slli	a5,a5,0x2
10002b82:	97ba                	add	a5,a5,a4
10002b84:	078a                	slli	a5,a5,0x2
10002b86:	1000f737          	lui	a4,0x1000f
10002b8a:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
10002b8e:	97ba                	add	a5,a5,a4
10002b90:	4605                	li	a2,1
10002b92:	85be                	mv	a1,a5
10002b94:	8536                	mv	a0,a3
10002b96:	34b000ef          	jal	100036e0 <prvListTasksWithinSingleList>
10002b9a:	872a                	mv	a4,a0
10002b9c:	fec42783          	lw	a5,-20(s0)
10002ba0:	97ba                	add	a5,a5,a4
10002ba2:	fef42623          	sw	a5,-20(s0)
10002ba6:	fe842783          	lw	a5,-24(s0)
10002baa:	fbc5                	bnez	a5,10002b5a <.L198>
10002bac:	fec42703          	lw	a4,-20(s0)
10002bb0:	87ba                	mv	a5,a4
10002bb2:	078e                	slli	a5,a5,0x3
10002bb4:	97ba                	add	a5,a5,a4
10002bb6:	078a                	slli	a5,a5,0x2
10002bb8:	873e                	mv	a4,a5
10002bba:	fdc42783          	lw	a5,-36(s0)
10002bbe:	973e                	add	a4,a4,a5
10002bc0:	1000f7b7          	lui	a5,0x1000f
10002bc4:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
10002bc8:	4609                	li	a2,2
10002bca:	85be                	mv	a1,a5
10002bcc:	853a                	mv	a0,a4
10002bce:	313000ef          	jal	100036e0 <prvListTasksWithinSingleList>
10002bd2:	872a                	mv	a4,a0
10002bd4:	fec42783          	lw	a5,-20(s0)
10002bd8:	97ba                	add	a5,a5,a4
10002bda:	fef42623          	sw	a5,-20(s0)
10002bde:	fec42703          	lw	a4,-20(s0)
10002be2:	87ba                	mv	a5,a4
10002be4:	078e                	slli	a5,a5,0x3
10002be6:	97ba                	add	a5,a5,a4
10002be8:	078a                	slli	a5,a5,0x2
10002bea:	873e                	mv	a4,a5
10002bec:	fdc42783          	lw	a5,-36(s0)
10002bf0:	973e                	add	a4,a4,a5
10002bf2:	1000f7b7          	lui	a5,0x1000f
10002bf6:	0e07a783          	lw	a5,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
10002bfa:	4609                	li	a2,2
10002bfc:	85be                	mv	a1,a5
10002bfe:	853a                	mv	a0,a4
10002c00:	2e1000ef          	jal	100036e0 <prvListTasksWithinSingleList>
10002c04:	872a                	mv	a4,a0
10002c06:	fec42783          	lw	a5,-20(s0)
10002c0a:	97ba                	add	a5,a5,a4
10002c0c:	fef42623          	sw	a5,-20(s0)
10002c10:	fec42703          	lw	a4,-20(s0)
10002c14:	87ba                	mv	a5,a4
10002c16:	078e                	slli	a5,a5,0x3
10002c18:	97ba                	add	a5,a5,a4
10002c1a:	078a                	slli	a5,a5,0x2
10002c1c:	873e                	mv	a4,a5
10002c1e:	fdc42783          	lw	a5,-36(s0)
10002c22:	973e                	add	a4,a4,a5
10002c24:	4611                	li	a2,4
10002c26:	1000f7b7          	lui	a5,0x1000f
10002c2a:	0f878593          	addi	a1,a5,248 # 1000f0f8 <xTasksWaitingTermination>
10002c2e:	853a                	mv	a0,a4
10002c30:	2b1000ef          	jal	100036e0 <prvListTasksWithinSingleList>
10002c34:	872a                	mv	a4,a0
10002c36:	fec42783          	lw	a5,-20(s0)
10002c3a:	97ba                	add	a5,a5,a4
10002c3c:	fef42623          	sw	a5,-20(s0)
10002c40:	fec42703          	lw	a4,-20(s0)
10002c44:	87ba                	mv	a5,a4
10002c46:	078e                	slli	a5,a5,0x3
10002c48:	97ba                	add	a5,a5,a4
10002c4a:	078a                	slli	a5,a5,0x2
10002c4c:	873e                	mv	a4,a5
10002c4e:	fdc42783          	lw	a5,-36(s0)
10002c52:	973e                	add	a4,a4,a5
10002c54:	460d                	li	a2,3
10002c56:	1000f7b7          	lui	a5,0x1000f
10002c5a:	11078593          	addi	a1,a5,272 # 1000f110 <xSuspendedTaskList>
10002c5e:	853a                	mv	a0,a4
10002c60:	281000ef          	jal	100036e0 <prvListTasksWithinSingleList>
10002c64:	872a                	mv	a4,a0
10002c66:	fec42783          	lw	a5,-20(s0)
10002c6a:	97ba                	add	a5,a5,a4
10002c6c:	fef42623          	sw	a5,-20(s0)
10002c70:	fd442783          	lw	a5,-44(s0)
10002c74:	c789                	beqz	a5,10002c7e <.L197>
10002c76:	fd442783          	lw	a5,-44(s0)
10002c7a:	0007a023          	sw	zero,0(a5)

10002c7e <.L197>:
10002c7e:	3ebd                	jal	100027fc <xTaskResumeAll>
10002c80:	fec42783          	lw	a5,-20(s0)
10002c84:	853e                	mv	a0,a5
10002c86:	50b2                	lw	ra,44(sp)
10002c88:	5422                	lw	s0,40(sp)
10002c8a:	6145                	addi	sp,sp,48
10002c8c:	8082                	ret

10002c8e <xTaskIncrementTick>:
10002c8e:	7179                	addi	sp,sp,-48
10002c90:	d606                	sw	ra,44(sp)
10002c92:	d422                	sw	s0,40(sp)
10002c94:	1800                	addi	s0,sp,48
10002c96:	fe042623          	sw	zero,-20(s0)
10002c9a:	1000f7b7          	lui	a5,0x1000f
10002c9e:	14c7a783          	lw	a5,332(a5) # 1000f14c <uxSchedulerSuspended>
10002ca2:	2a079363          	bnez	a5,10002f48 <.L210>

10002ca6 <.LBB21>:
10002ca6:	1000f7b7          	lui	a5,0x1000f
10002caa:	1287a783          	lw	a5,296(a5) # 1000f128 <xTickCount>
10002cae:	0785                	addi	a5,a5,1
10002cb0:	fef42423          	sw	a5,-24(s0)
10002cb4:	1000f7b7          	lui	a5,0x1000f
10002cb8:	fe842703          	lw	a4,-24(s0)
10002cbc:	12e7a423          	sw	a4,296(a5) # 1000f128 <xTickCount>
10002cc0:	fe842783          	lw	a5,-24(s0)
10002cc4:	e3a9                	bnez	a5,10002d06 <.L211>

10002cc6 <.LBB22>:
10002cc6:	1000f7b7          	lui	a5,0x1000f
10002cca:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
10002cce:	fef42223          	sw	a5,-28(s0)
10002cd2:	1000f7b7          	lui	a5,0x1000f
10002cd6:	0e07a703          	lw	a4,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
10002cda:	1000f7b7          	lui	a5,0x1000f
10002cde:	0ce7ae23          	sw	a4,220(a5) # 1000f0dc <pxDelayedTaskList>
10002ce2:	1000f7b7          	lui	a5,0x1000f
10002ce6:	fe442703          	lw	a4,-28(s0)
10002cea:	0ee7a023          	sw	a4,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
10002cee:	1000f7b7          	lui	a5,0x1000f
10002cf2:	13c7a783          	lw	a5,316(a5) # 1000f13c <xNumOfOverflows>
10002cf6:	00178713          	addi	a4,a5,1
10002cfa:	1000f7b7          	lui	a5,0x1000f
10002cfe:	12e7ae23          	sw	a4,316(a5) # 1000f13c <xNumOfOverflows>
10002d02:	2e7000ef          	jal	100037e8 <prvResetNextTaskUnblockTime>

10002d06 <.L211>:
10002d06:	1000f7b7          	lui	a5,0x1000f
10002d0a:	1447a783          	lw	a5,324(a5) # 1000f144 <xNextTaskUnblockTime>
10002d0e:	fe842703          	lw	a4,-24(s0)
10002d12:	1ef76663          	bltu	a4,a5,10002efe <.L212>

10002d16 <.L219>:
10002d16:	1000f7b7          	lui	a5,0x1000f
10002d1a:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
10002d1e:	439c                	lw	a5,0(a5)
10002d20:	e799                	bnez	a5,10002d2e <.L213>
10002d22:	1000f7b7          	lui	a5,0x1000f
10002d26:	577d                	li	a4,-1
10002d28:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>
10002d2c:	aac9                	j	10002efe <.L212>

10002d2e <.L213>:
10002d2e:	1000f7b7          	lui	a5,0x1000f
10002d32:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
10002d36:	47dc                	lw	a5,12(a5)
10002d38:	47dc                	lw	a5,12(a5)
10002d3a:	fef42023          	sw	a5,-32(s0)
10002d3e:	fe042783          	lw	a5,-32(s0)
10002d42:	43dc                	lw	a5,4(a5)
10002d44:	fcf42e23          	sw	a5,-36(s0)
10002d48:	fe842703          	lw	a4,-24(s0)
10002d4c:	fdc42783          	lw	a5,-36(s0)
10002d50:	00f77963          	bgeu	a4,a5,10002d62 <.L214>
10002d54:	1000f7b7          	lui	a5,0x1000f
10002d58:	fdc42703          	lw	a4,-36(s0)
10002d5c:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>
10002d60:	aa79                	j	10002efe <.L212>

10002d62 <.L214>:
10002d62:	fe042783          	lw	a5,-32(s0)
10002d66:	4bdc                	lw	a5,20(a5)
10002d68:	fcf42c23          	sw	a5,-40(s0)
10002d6c:	fe042783          	lw	a5,-32(s0)
10002d70:	479c                	lw	a5,8(a5)
10002d72:	fe042703          	lw	a4,-32(s0)
10002d76:	4758                	lw	a4,12(a4)
10002d78:	c798                	sw	a4,8(a5)
10002d7a:	fe042783          	lw	a5,-32(s0)
10002d7e:	47dc                	lw	a5,12(a5)
10002d80:	fe042703          	lw	a4,-32(s0)
10002d84:	4718                	lw	a4,8(a4)
10002d86:	c3d8                	sw	a4,4(a5)
10002d88:	fd842783          	lw	a5,-40(s0)
10002d8c:	43d8                	lw	a4,4(a5)
10002d8e:	fe042783          	lw	a5,-32(s0)
10002d92:	0791                	addi	a5,a5,4
10002d94:	00f71863          	bne	a4,a5,10002da4 <.L215>
10002d98:	fe042783          	lw	a5,-32(s0)
10002d9c:	47d8                	lw	a4,12(a5)
10002d9e:	fd842783          	lw	a5,-40(s0)
10002da2:	c3d8                	sw	a4,4(a5)

10002da4 <.L215>:
10002da4:	fe042783          	lw	a5,-32(s0)
10002da8:	0007aa23          	sw	zero,20(a5)
10002dac:	fd842783          	lw	a5,-40(s0)
10002db0:	439c                	lw	a5,0(a5)
10002db2:	fff78713          	addi	a4,a5,-1
10002db6:	fd842783          	lw	a5,-40(s0)
10002dba:	c398                	sw	a4,0(a5)

10002dbc <.LBE23>:
10002dbc:	fe042783          	lw	a5,-32(s0)
10002dc0:	579c                	lw	a5,40(a5)
10002dc2:	cfb1                	beqz	a5,10002e1e <.L216>

10002dc4 <.LBB24>:
10002dc4:	fe042783          	lw	a5,-32(s0)
10002dc8:	579c                	lw	a5,40(a5)
10002dca:	fcf42a23          	sw	a5,-44(s0)
10002dce:	fe042783          	lw	a5,-32(s0)
10002dd2:	4fdc                	lw	a5,28(a5)
10002dd4:	fe042703          	lw	a4,-32(s0)
10002dd8:	5318                	lw	a4,32(a4)
10002dda:	c798                	sw	a4,8(a5)
10002ddc:	fe042783          	lw	a5,-32(s0)
10002de0:	539c                	lw	a5,32(a5)
10002de2:	fe042703          	lw	a4,-32(s0)
10002de6:	4f58                	lw	a4,28(a4)
10002de8:	c3d8                	sw	a4,4(a5)
10002dea:	fd442783          	lw	a5,-44(s0)
10002dee:	43d8                	lw	a4,4(a5)
10002df0:	fe042783          	lw	a5,-32(s0)
10002df4:	07e1                	addi	a5,a5,24
10002df6:	00f71863          	bne	a4,a5,10002e06 <.L217>
10002dfa:	fe042783          	lw	a5,-32(s0)
10002dfe:	5398                	lw	a4,32(a5)
10002e00:	fd442783          	lw	a5,-44(s0)
10002e04:	c3d8                	sw	a4,4(a5)

10002e06 <.L217>:
10002e06:	fe042783          	lw	a5,-32(s0)
10002e0a:	0207a423          	sw	zero,40(a5)
10002e0e:	fd442783          	lw	a5,-44(s0)
10002e12:	439c                	lw	a5,0(a5)
10002e14:	fff78713          	addi	a4,a5,-1
10002e18:	fd442783          	lw	a5,-44(s0)
10002e1c:	c398                	sw	a4,0(a5)

10002e1e <.L216>:
10002e1e:	fe042783          	lw	a5,-32(s0)
10002e22:	57dc                	lw	a5,44(a5)
10002e24:	4705                	li	a4,1
10002e26:	00f71733          	sll	a4,a4,a5
10002e2a:	1000f7b7          	lui	a5,0x1000f
10002e2e:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
10002e32:	8f5d                	or	a4,a4,a5
10002e34:	1000f7b7          	lui	a5,0x1000f
10002e38:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

10002e3c <.LBB25>:
10002e3c:	fe042783          	lw	a5,-32(s0)
10002e40:	57d8                	lw	a4,44(a5)
10002e42:	1000f7b7          	lui	a5,0x1000f
10002e46:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002e4a:	87ba                	mv	a5,a4
10002e4c:	078a                	slli	a5,a5,0x2
10002e4e:	97ba                	add	a5,a5,a4
10002e50:	078a                	slli	a5,a5,0x2
10002e52:	97b6                	add	a5,a5,a3
10002e54:	43dc                	lw	a5,4(a5)
10002e56:	fcf42823          	sw	a5,-48(s0)
10002e5a:	fe042783          	lw	a5,-32(s0)
10002e5e:	fd042703          	lw	a4,-48(s0)
10002e62:	c798                	sw	a4,8(a5)
10002e64:	fd042783          	lw	a5,-48(s0)
10002e68:	4798                	lw	a4,8(a5)
10002e6a:	fe042783          	lw	a5,-32(s0)
10002e6e:	c7d8                	sw	a4,12(a5)
10002e70:	fd042783          	lw	a5,-48(s0)
10002e74:	479c                	lw	a5,8(a5)
10002e76:	fe042703          	lw	a4,-32(s0)
10002e7a:	0711                	addi	a4,a4,4
10002e7c:	c3d8                	sw	a4,4(a5)
10002e7e:	fe042783          	lw	a5,-32(s0)
10002e82:	00478713          	addi	a4,a5,4
10002e86:	fd042783          	lw	a5,-48(s0)
10002e8a:	c798                	sw	a4,8(a5)
10002e8c:	fe042783          	lw	a5,-32(s0)
10002e90:	57d8                	lw	a4,44(a5)
10002e92:	87ba                	mv	a5,a4
10002e94:	078a                	slli	a5,a5,0x2
10002e96:	97ba                	add	a5,a5,a4
10002e98:	078a                	slli	a5,a5,0x2
10002e9a:	1000f737          	lui	a4,0x1000f
10002e9e:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
10002ea2:	973e                	add	a4,a4,a5
10002ea4:	fe042783          	lw	a5,-32(s0)
10002ea8:	cbd8                	sw	a4,20(a5)
10002eaa:	fe042783          	lw	a5,-32(s0)
10002eae:	57d8                	lw	a4,44(a5)
10002eb0:	1000f7b7          	lui	a5,0x1000f
10002eb4:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002eb8:	87ba                	mv	a5,a4
10002eba:	078a                	slli	a5,a5,0x2
10002ebc:	97ba                	add	a5,a5,a4
10002ebe:	078a                	slli	a5,a5,0x2
10002ec0:	97b6                	add	a5,a5,a3
10002ec2:	439c                	lw	a5,0(a5)
10002ec4:	fe042703          	lw	a4,-32(s0)
10002ec8:	5758                	lw	a4,44(a4)
10002eca:	00178693          	addi	a3,a5,1
10002ece:	1000f7b7          	lui	a5,0x1000f
10002ed2:	02878613          	addi	a2,a5,40 # 1000f028 <pxReadyTasksLists>
10002ed6:	87ba                	mv	a5,a4
10002ed8:	078a                	slli	a5,a5,0x2
10002eda:	97ba                	add	a5,a5,a4
10002edc:	078a                	slli	a5,a5,0x2
10002ede:	97b2                	add	a5,a5,a2
10002ee0:	c394                	sw	a3,0(a5)

10002ee2 <.LBE25>:
10002ee2:	fe042783          	lw	a5,-32(s0)
10002ee6:	57d8                	lw	a4,44(a5)
10002ee8:	1000f7b7          	lui	a5,0x1000f
10002eec:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002ef0:	57dc                	lw	a5,44(a5)
10002ef2:	e2e7f2e3          	bgeu	a5,a4,10002d16 <.L219>
10002ef6:	4785                	li	a5,1
10002ef8:	fef42623          	sw	a5,-20(s0)
10002efc:	bd29                	j	10002d16 <.L219>

10002efe <.L212>:
10002efe:	1000f7b7          	lui	a5,0x1000f
10002f02:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002f06:	57d8                	lw	a4,44(a5)
10002f08:	1000f7b7          	lui	a5,0x1000f
10002f0c:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
10002f10:	87ba                	mv	a5,a4
10002f12:	078a                	slli	a5,a5,0x2
10002f14:	97ba                	add	a5,a5,a4
10002f16:	078a                	slli	a5,a5,0x2
10002f18:	97b6                	add	a5,a5,a3
10002f1a:	4398                	lw	a4,0(a5)
10002f1c:	4785                	li	a5,1
10002f1e:	00e7f563          	bgeu	a5,a4,10002f28 <.L220>
10002f22:	4785                	li	a5,1
10002f24:	fef42623          	sw	a5,-20(s0)

10002f28 <.L220>:
10002f28:	1000f7b7          	lui	a5,0x1000f
10002f2c:	1347a783          	lw	a5,308(a5) # 1000f134 <xPendedTicks>
10002f30:	e399                	bnez	a5,10002f36 <.L221>
10002f32:	74b000ef          	jal	10003e7c <vApplicationTickHook>

10002f36 <.L221>:
10002f36:	1000f7b7          	lui	a5,0x1000f
10002f3a:	1387a783          	lw	a5,312(a5) # 1000f138 <xYieldPendings>
10002f3e:	c38d                	beqz	a5,10002f60 <.L222>
10002f40:	4785                	li	a5,1
10002f42:	fef42623          	sw	a5,-20(s0)
10002f46:	a829                	j	10002f60 <.L222>

10002f48 <.L210>:
10002f48:	1000f7b7          	lui	a5,0x1000f
10002f4c:	1347a783          	lw	a5,308(a5) # 1000f134 <xPendedTicks>
10002f50:	00178713          	addi	a4,a5,1
10002f54:	1000f7b7          	lui	a5,0x1000f
10002f58:	12e7aa23          	sw	a4,308(a5) # 1000f134 <xPendedTicks>
10002f5c:	721000ef          	jal	10003e7c <vApplicationTickHook>

10002f60 <.L222>:
10002f60:	fec42783          	lw	a5,-20(s0)
10002f64:	853e                	mv	a0,a5
10002f66:	50b2                	lw	ra,44(sp)
10002f68:	5422                	lw	s0,40(sp)
10002f6a:	6145                	addi	sp,sp,48
10002f6c:	8082                	ret

10002f6e <vTaskPlaceOnEventList>:
10002f6e:	1101                	addi	sp,sp,-32
10002f70:	ce06                	sw	ra,28(sp)
10002f72:	cc22                	sw	s0,24(sp)
10002f74:	1000                	addi	s0,sp,32
10002f76:	fea42623          	sw	a0,-20(s0)
10002f7a:	feb42423          	sw	a1,-24(s0)
10002f7e:	1000f7b7          	lui	a5,0x1000f
10002f82:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002f86:	07e1                	addi	a5,a5,24
10002f88:	85be                	mv	a1,a5
10002f8a:	fec42503          	lw	a0,-20(s0)
10002f8e:	22a010ef          	jal	100041b8 <vListInsert>
10002f92:	4585                	li	a1,1
10002f94:	fe842503          	lw	a0,-24(s0)
10002f98:	0b1000ef          	jal	10003848 <prvAddCurrentTaskToDelayedList>
10002f9c:	0001                	nop
10002f9e:	40f2                	lw	ra,28(sp)
10002fa0:	4462                	lw	s0,24(sp)
10002fa2:	6105                	addi	sp,sp,32
10002fa4:	8082                	ret

10002fa6 <vTaskPlaceOnEventListRestricted>:
10002fa6:	7179                	addi	sp,sp,-48
10002fa8:	d606                	sw	ra,44(sp)
10002faa:	d422                	sw	s0,40(sp)
10002fac:	1800                	addi	s0,sp,48
10002fae:	fca42e23          	sw	a0,-36(s0)
10002fb2:	fcb42c23          	sw	a1,-40(s0)
10002fb6:	fcc42a23          	sw	a2,-44(s0)

10002fba <.LBB31>:
10002fba:	fdc42783          	lw	a5,-36(s0)
10002fbe:	43dc                	lw	a5,4(a5)
10002fc0:	fef42623          	sw	a5,-20(s0)
10002fc4:	1000f7b7          	lui	a5,0x1000f
10002fc8:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002fcc:	fec42703          	lw	a4,-20(s0)
10002fd0:	cfd8                	sw	a4,28(a5)
10002fd2:	1000f7b7          	lui	a5,0x1000f
10002fd6:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002fda:	fec42703          	lw	a4,-20(s0)
10002fde:	4718                	lw	a4,8(a4)
10002fe0:	d398                	sw	a4,32(a5)
10002fe2:	1000f7b7          	lui	a5,0x1000f
10002fe6:	0247a703          	lw	a4,36(a5) # 1000f024 <pxCurrentTCB>
10002fea:	fec42783          	lw	a5,-20(s0)
10002fee:	479c                	lw	a5,8(a5)
10002ff0:	0761                	addi	a4,a4,24
10002ff2:	c3d8                	sw	a4,4(a5)
10002ff4:	1000f7b7          	lui	a5,0x1000f
10002ff8:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10002ffc:	01878713          	addi	a4,a5,24
10003000:	fec42783          	lw	a5,-20(s0)
10003004:	c798                	sw	a4,8(a5)
10003006:	1000f7b7          	lui	a5,0x1000f
1000300a:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
1000300e:	fdc42703          	lw	a4,-36(s0)
10003012:	d798                	sw	a4,40(a5)
10003014:	fdc42783          	lw	a5,-36(s0)
10003018:	439c                	lw	a5,0(a5)
1000301a:	00178713          	addi	a4,a5,1
1000301e:	fdc42783          	lw	a5,-36(s0)
10003022:	c398                	sw	a4,0(a5)

10003024 <.LBE31>:
10003024:	fd442783          	lw	a5,-44(s0)
10003028:	c781                	beqz	a5,10003030 <.L254>
1000302a:	57fd                	li	a5,-1
1000302c:	fcf42c23          	sw	a5,-40(s0)

10003030 <.L254>:
10003030:	fd442583          	lw	a1,-44(s0)
10003034:	fd842503          	lw	a0,-40(s0)
10003038:	011000ef          	jal	10003848 <prvAddCurrentTaskToDelayedList>
1000303c:	0001                	nop
1000303e:	50b2                	lw	ra,44(sp)
10003040:	5422                	lw	s0,40(sp)
10003042:	6145                	addi	sp,sp,48
10003044:	8082                	ret

10003046 <xTaskRemoveFromEventList>:
10003046:	7139                	addi	sp,sp,-64
10003048:	de06                	sw	ra,60(sp)
1000304a:	dc22                	sw	s0,56(sp)
1000304c:	0080                	addi	s0,sp,64
1000304e:	fca42623          	sw	a0,-52(s0)
10003052:	fcc42783          	lw	a5,-52(s0)
10003056:	47dc                	lw	a5,12(a5)
10003058:	47dc                	lw	a5,12(a5)
1000305a:	fef42423          	sw	a5,-24(s0)

1000305e <.LBB32>:
1000305e:	fe842783          	lw	a5,-24(s0)
10003062:	579c                	lw	a5,40(a5)
10003064:	fef42223          	sw	a5,-28(s0)
10003068:	fe842783          	lw	a5,-24(s0)
1000306c:	4fdc                	lw	a5,28(a5)
1000306e:	fe842703          	lw	a4,-24(s0)
10003072:	5318                	lw	a4,32(a4)
10003074:	c798                	sw	a4,8(a5)
10003076:	fe842783          	lw	a5,-24(s0)
1000307a:	539c                	lw	a5,32(a5)
1000307c:	fe842703          	lw	a4,-24(s0)
10003080:	4f58                	lw	a4,28(a4)
10003082:	c3d8                	sw	a4,4(a5)
10003084:	fe442783          	lw	a5,-28(s0)
10003088:	43d8                	lw	a4,4(a5)
1000308a:	fe842783          	lw	a5,-24(s0)
1000308e:	07e1                	addi	a5,a5,24
10003090:	00f71863          	bne	a4,a5,100030a0 <.L256>
10003094:	fe842783          	lw	a5,-24(s0)
10003098:	5398                	lw	a4,32(a5)
1000309a:	fe442783          	lw	a5,-28(s0)
1000309e:	c3d8                	sw	a4,4(a5)

100030a0 <.L256>:
100030a0:	fe842783          	lw	a5,-24(s0)
100030a4:	0207a423          	sw	zero,40(a5)
100030a8:	fe442783          	lw	a5,-28(s0)
100030ac:	439c                	lw	a5,0(a5)
100030ae:	fff78713          	addi	a4,a5,-1
100030b2:	fe442783          	lw	a5,-28(s0)
100030b6:	c398                	sw	a4,0(a5)

100030b8 <.LBE32>:
100030b8:	1000f7b7          	lui	a5,0x1000f
100030bc:	14c7a783          	lw	a5,332(a5) # 1000f14c <uxSchedulerSuspended>
100030c0:	12079263          	bnez	a5,100031e4 <.L257>

100030c4 <.LBB33>:
100030c4:	fe842783          	lw	a5,-24(s0)
100030c8:	4bdc                	lw	a5,20(a5)
100030ca:	fcf42e23          	sw	a5,-36(s0)
100030ce:	fe842783          	lw	a5,-24(s0)
100030d2:	479c                	lw	a5,8(a5)
100030d4:	fe842703          	lw	a4,-24(s0)
100030d8:	4758                	lw	a4,12(a4)
100030da:	c798                	sw	a4,8(a5)
100030dc:	fe842783          	lw	a5,-24(s0)
100030e0:	47dc                	lw	a5,12(a5)
100030e2:	fe842703          	lw	a4,-24(s0)
100030e6:	4718                	lw	a4,8(a4)
100030e8:	c3d8                	sw	a4,4(a5)
100030ea:	fdc42783          	lw	a5,-36(s0)
100030ee:	43d8                	lw	a4,4(a5)
100030f0:	fe842783          	lw	a5,-24(s0)
100030f4:	0791                	addi	a5,a5,4
100030f6:	00f71863          	bne	a4,a5,10003106 <.L258>
100030fa:	fe842783          	lw	a5,-24(s0)
100030fe:	47d8                	lw	a4,12(a5)
10003100:	fdc42783          	lw	a5,-36(s0)
10003104:	c3d8                	sw	a4,4(a5)

10003106 <.L258>:
10003106:	fe842783          	lw	a5,-24(s0)
1000310a:	0007aa23          	sw	zero,20(a5)
1000310e:	fdc42783          	lw	a5,-36(s0)
10003112:	439c                	lw	a5,0(a5)
10003114:	fff78713          	addi	a4,a5,-1
10003118:	fdc42783          	lw	a5,-36(s0)
1000311c:	c398                	sw	a4,0(a5)

1000311e <.LBE33>:
1000311e:	fe842783          	lw	a5,-24(s0)
10003122:	57dc                	lw	a5,44(a5)
10003124:	4705                	li	a4,1
10003126:	00f71733          	sll	a4,a4,a5
1000312a:	1000f7b7          	lui	a5,0x1000f
1000312e:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
10003132:	8f5d                	or	a4,a4,a5
10003134:	1000f7b7          	lui	a5,0x1000f
10003138:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

1000313c <.LBB34>:
1000313c:	fe842783          	lw	a5,-24(s0)
10003140:	57d8                	lw	a4,44(a5)
10003142:	1000f7b7          	lui	a5,0x1000f
10003146:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
1000314a:	87ba                	mv	a5,a4
1000314c:	078a                	slli	a5,a5,0x2
1000314e:	97ba                	add	a5,a5,a4
10003150:	078a                	slli	a5,a5,0x2
10003152:	97b6                	add	a5,a5,a3
10003154:	43dc                	lw	a5,4(a5)
10003156:	fcf42c23          	sw	a5,-40(s0)
1000315a:	fe842783          	lw	a5,-24(s0)
1000315e:	fd842703          	lw	a4,-40(s0)
10003162:	c798                	sw	a4,8(a5)
10003164:	fd842783          	lw	a5,-40(s0)
10003168:	4798                	lw	a4,8(a5)
1000316a:	fe842783          	lw	a5,-24(s0)
1000316e:	c7d8                	sw	a4,12(a5)
10003170:	fd842783          	lw	a5,-40(s0)
10003174:	479c                	lw	a5,8(a5)
10003176:	fe842703          	lw	a4,-24(s0)
1000317a:	0711                	addi	a4,a4,4
1000317c:	c3d8                	sw	a4,4(a5)
1000317e:	fe842783          	lw	a5,-24(s0)
10003182:	00478713          	addi	a4,a5,4
10003186:	fd842783          	lw	a5,-40(s0)
1000318a:	c798                	sw	a4,8(a5)
1000318c:	fe842783          	lw	a5,-24(s0)
10003190:	57d8                	lw	a4,44(a5)
10003192:	87ba                	mv	a5,a4
10003194:	078a                	slli	a5,a5,0x2
10003196:	97ba                	add	a5,a5,a4
10003198:	078a                	slli	a5,a5,0x2
1000319a:	1000f737          	lui	a4,0x1000f
1000319e:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
100031a2:	973e                	add	a4,a4,a5
100031a4:	fe842783          	lw	a5,-24(s0)
100031a8:	cbd8                	sw	a4,20(a5)
100031aa:	fe842783          	lw	a5,-24(s0)
100031ae:	57d8                	lw	a4,44(a5)
100031b0:	1000f7b7          	lui	a5,0x1000f
100031b4:	02878693          	addi	a3,a5,40 # 1000f028 <pxReadyTasksLists>
100031b8:	87ba                	mv	a5,a4
100031ba:	078a                	slli	a5,a5,0x2
100031bc:	97ba                	add	a5,a5,a4
100031be:	078a                	slli	a5,a5,0x2
100031c0:	97b6                	add	a5,a5,a3
100031c2:	439c                	lw	a5,0(a5)
100031c4:	fe842703          	lw	a4,-24(s0)
100031c8:	5758                	lw	a4,44(a4)
100031ca:	00178693          	addi	a3,a5,1
100031ce:	1000f7b7          	lui	a5,0x1000f
100031d2:	02878613          	addi	a2,a5,40 # 1000f028 <pxReadyTasksLists>
100031d6:	87ba                	mv	a5,a4
100031d8:	078a                	slli	a5,a5,0x2
100031da:	97ba                	add	a5,a5,a4
100031dc:	078a                	slli	a5,a5,0x2
100031de:	97b2                	add	a5,a5,a2
100031e0:	c394                	sw	a3,0(a5)

100031e2 <.LBE34>:
100031e2:	a0a5                	j	1000324a <.L259>

100031e4 <.L257>:
100031e4:	1000f7b7          	lui	a5,0x1000f
100031e8:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
100031ec:	43dc                	lw	a5,4(a5)
100031ee:	fef42023          	sw	a5,-32(s0)
100031f2:	fe842783          	lw	a5,-24(s0)
100031f6:	fe042703          	lw	a4,-32(s0)
100031fa:	cfd8                	sw	a4,28(a5)
100031fc:	fe042783          	lw	a5,-32(s0)
10003200:	4798                	lw	a4,8(a5)
10003202:	fe842783          	lw	a5,-24(s0)
10003206:	d398                	sw	a4,32(a5)
10003208:	fe042783          	lw	a5,-32(s0)
1000320c:	479c                	lw	a5,8(a5)
1000320e:	fe842703          	lw	a4,-24(s0)
10003212:	0761                	addi	a4,a4,24
10003214:	c3d8                	sw	a4,4(a5)
10003216:	fe842783          	lw	a5,-24(s0)
1000321a:	01878713          	addi	a4,a5,24
1000321e:	fe042783          	lw	a5,-32(s0)
10003222:	c798                	sw	a4,8(a5)
10003224:	fe842783          	lw	a5,-24(s0)
10003228:	1000f737          	lui	a4,0x1000f
1000322c:	0e470713          	addi	a4,a4,228 # 1000f0e4 <xPendingReadyList>
10003230:	d798                	sw	a4,40(a5)
10003232:	1000f7b7          	lui	a5,0x1000f
10003236:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
1000323a:	439c                	lw	a5,0(a5)
1000323c:	00178713          	addi	a4,a5,1
10003240:	1000f7b7          	lui	a5,0x1000f
10003244:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
10003248:	c398                	sw	a4,0(a5)

1000324a <.L259>:
1000324a:	fe842783          	lw	a5,-24(s0)
1000324e:	57d8                	lw	a4,44(a5)
10003250:	1000f7b7          	lui	a5,0x1000f
10003254:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003258:	57dc                	lw	a5,44(a5)
1000325a:	00e7fb63          	bgeu	a5,a4,10003270 <.L260>
1000325e:	4785                	li	a5,1
10003260:	fef42623          	sw	a5,-20(s0)
10003264:	1000f7b7          	lui	a5,0x1000f
10003268:	4705                	li	a4,1
1000326a:	12e7ac23          	sw	a4,312(a5) # 1000f138 <xYieldPendings>
1000326e:	a019                	j	10003274 <.L261>

10003270 <.L260>:
10003270:	fe042623          	sw	zero,-20(s0)

10003274 <.L261>:
10003274:	fec42783          	lw	a5,-20(s0)
10003278:	853e                	mv	a0,a5
1000327a:	50f2                	lw	ra,60(sp)
1000327c:	5462                	lw	s0,56(sp)
1000327e:	6121                	addi	sp,sp,64
10003280:	8082                	ret

10003282 <vTaskInternalSetTimeOutState>:
10003282:	1101                	addi	sp,sp,-32
10003284:	ce06                	sw	ra,28(sp)
10003286:	cc22                	sw	s0,24(sp)
10003288:	1000                	addi	s0,sp,32
1000328a:	fea42623          	sw	a0,-20(s0)
1000328e:	1000f7b7          	lui	a5,0x1000f
10003292:	13c7a703          	lw	a4,316(a5) # 1000f13c <xNumOfOverflows>
10003296:	fec42783          	lw	a5,-20(s0)
1000329a:	c398                	sw	a4,0(a5)
1000329c:	1000f7b7          	lui	a5,0x1000f
100032a0:	1287a703          	lw	a4,296(a5) # 1000f128 <xTickCount>
100032a4:	fec42783          	lw	a5,-20(s0)
100032a8:	c3d8                	sw	a4,4(a5)
100032aa:	0001                	nop
100032ac:	40f2                	lw	ra,28(sp)
100032ae:	4462                	lw	s0,24(sp)
100032b0:	6105                	addi	sp,sp,32
100032b2:	8082                	ret

100032b4 <xTaskCheckForTimeOut>:
100032b4:	7179                	addi	sp,sp,-48
100032b6:	d606                	sw	ra,44(sp)
100032b8:	d422                	sw	s0,40(sp)
100032ba:	1800                	addi	s0,sp,48
100032bc:	fca42e23          	sw	a0,-36(s0)
100032c0:	fcb42c23          	sw	a1,-40(s0)
100032c4:	30047073          	csrci	mstatus,8
100032c8:	1000f7b7          	lui	a5,0x1000f
100032cc:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100032d0:	00178713          	addi	a4,a5,1
100032d4:	1000f7b7          	lui	a5,0x1000f
100032d8:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>

100032dc <.LBB39>:
100032dc:	1000f7b7          	lui	a5,0x1000f
100032e0:	1287a783          	lw	a5,296(a5) # 1000f128 <xTickCount>
100032e4:	fef42423          	sw	a5,-24(s0)
100032e8:	fdc42783          	lw	a5,-36(s0)
100032ec:	43dc                	lw	a5,4(a5)
100032ee:	fe842703          	lw	a4,-24(s0)
100032f2:	40f707b3          	sub	a5,a4,a5
100032f6:	fef42223          	sw	a5,-28(s0)
100032fa:	1000f7b7          	lui	a5,0x1000f
100032fe:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003302:	05d7c783          	lbu	a5,93(a5)
10003306:	cb99                	beqz	a5,1000331c <.L273>
10003308:	1000f7b7          	lui	a5,0x1000f
1000330c:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003310:	04078ea3          	sb	zero,93(a5)
10003314:	4785                	li	a5,1
10003316:	fef42623          	sw	a5,-20(s0)
1000331a:	a8bd                	j	10003398 <.L274>

1000331c <.L273>:
1000331c:	fd842783          	lw	a5,-40(s0)
10003320:	4398                	lw	a4,0(a5)
10003322:	57fd                	li	a5,-1
10003324:	00f71563          	bne	a4,a5,1000332e <.L275>
10003328:	fe042623          	sw	zero,-20(s0)
1000332c:	a0b5                	j	10003398 <.L274>

1000332e <.L275>:
1000332e:	fdc42783          	lw	a5,-36(s0)
10003332:	4398                	lw	a4,0(a5)
10003334:	1000f7b7          	lui	a5,0x1000f
10003338:	13c7a783          	lw	a5,316(a5) # 1000f13c <xNumOfOverflows>
1000333c:	02f70163          	beq	a4,a5,1000335e <.L276>
10003340:	fdc42783          	lw	a5,-36(s0)
10003344:	43dc                	lw	a5,4(a5)
10003346:	fe842703          	lw	a4,-24(s0)
1000334a:	00f76a63          	bltu	a4,a5,1000335e <.L276>
1000334e:	4785                	li	a5,1
10003350:	fef42623          	sw	a5,-20(s0)
10003354:	fd842783          	lw	a5,-40(s0)
10003358:	0007a023          	sw	zero,0(a5)
1000335c:	a835                	j	10003398 <.L274>

1000335e <.L276>:
1000335e:	fd842783          	lw	a5,-40(s0)
10003362:	439c                	lw	a5,0(a5)
10003364:	fe442703          	lw	a4,-28(s0)
10003368:	02f77163          	bgeu	a4,a5,1000338a <.L277>
1000336c:	fd842783          	lw	a5,-40(s0)
10003370:	4398                	lw	a4,0(a5)
10003372:	fe442783          	lw	a5,-28(s0)
10003376:	8f1d                	sub	a4,a4,a5
10003378:	fd842783          	lw	a5,-40(s0)
1000337c:	c398                	sw	a4,0(a5)
1000337e:	fdc42503          	lw	a0,-36(s0)
10003382:	3701                	jal	10003282 <vTaskInternalSetTimeOutState>
10003384:	fe042623          	sw	zero,-20(s0)
10003388:	a801                	j	10003398 <.L274>

1000338a <.L277>:
1000338a:	fd842783          	lw	a5,-40(s0)
1000338e:	0007a023          	sw	zero,0(a5)
10003392:	4785                	li	a5,1
10003394:	fef42623          	sw	a5,-20(s0)

10003398 <.L274>:
10003398:	1000f7b7          	lui	a5,0x1000f
1000339c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100033a0:	fff78713          	addi	a4,a5,-1
100033a4:	1000f7b7          	lui	a5,0x1000f
100033a8:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100033ac:	1000f7b7          	lui	a5,0x1000f
100033b0:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100033b4:	e399                	bnez	a5,100033ba <.L278>
100033b6:	30046073          	csrsi	mstatus,8

100033ba <.L278>:
100033ba:	fec42783          	lw	a5,-20(s0)
100033be:	853e                	mv	a0,a5
100033c0:	50b2                	lw	ra,44(sp)
100033c2:	5422                	lw	s0,40(sp)
100033c4:	6145                	addi	sp,sp,48
100033c6:	8082                	ret

100033c8 <vTaskMissedYield>:
100033c8:	1141                	addi	sp,sp,-16
100033ca:	c606                	sw	ra,12(sp)
100033cc:	c422                	sw	s0,8(sp)
100033ce:	0800                	addi	s0,sp,16
100033d0:	1000f7b7          	lui	a5,0x1000f
100033d4:	4705                	li	a4,1
100033d6:	12e7ac23          	sw	a4,312(a5) # 1000f138 <xYieldPendings>
100033da:	0001                	nop
100033dc:	40b2                	lw	ra,12(sp)
100033de:	4422                	lw	s0,8(sp)
100033e0:	0141                	addi	sp,sp,16
100033e2:	8082                	ret

100033e4 <prvIdleTask>:
100033e4:	1101                	addi	sp,sp,-32
100033e6:	ce06                	sw	ra,28(sp)
100033e8:	cc22                	sw	s0,24(sp)
100033ea:	1000                	addi	s0,sp,32
100033ec:	fea42623          	sw	a0,-20(s0)

100033f0 <.L289>:
100033f0:	207d                	jal	1000349e <prvCheckTasksWaitingTermination>
100033f2:	279000ef          	jal	10003e6a <vApplicationIdleHook>
100033f6:	0001                	nop
100033f8:	bfe5                	j	100033f0 <.L289>

100033fa <prvInitialiseTaskLists>:
100033fa:	1101                	addi	sp,sp,-32
100033fc:	ce06                	sw	ra,28(sp)
100033fe:	cc22                	sw	s0,24(sp)
10003400:	1000                	addi	s0,sp,32
10003402:	fe042623          	sw	zero,-20(s0)
10003406:	a025                	j	1000342e <.L291>

10003408 <.L292>:
10003408:	fec42703          	lw	a4,-20(s0)
1000340c:	87ba                	mv	a5,a4
1000340e:	078a                	slli	a5,a5,0x2
10003410:	97ba                	add	a5,a5,a4
10003412:	078a                	slli	a5,a5,0x2
10003414:	1000f737          	lui	a4,0x1000f
10003418:	02870713          	addi	a4,a4,40 # 1000f028 <pxReadyTasksLists>
1000341c:	97ba                	add	a5,a5,a4
1000341e:	853e                	mv	a0,a5
10003420:	4c1000ef          	jal	100040e0 <vListInitialise>
10003424:	fec42783          	lw	a5,-20(s0)
10003428:	0785                	addi	a5,a5,1
1000342a:	fef42623          	sw	a5,-20(s0)

1000342e <.L291>:
1000342e:	fec42703          	lw	a4,-20(s0)
10003432:	4799                	li	a5,6
10003434:	fce7fae3          	bgeu	a5,a4,10003408 <.L292>
10003438:	1000f7b7          	lui	a5,0x1000f
1000343c:	0b478513          	addi	a0,a5,180 # 1000f0b4 <xDelayedTaskList1>
10003440:	4a1000ef          	jal	100040e0 <vListInitialise>
10003444:	1000f7b7          	lui	a5,0x1000f
10003448:	0c878513          	addi	a0,a5,200 # 1000f0c8 <xDelayedTaskList2>
1000344c:	495000ef          	jal	100040e0 <vListInitialise>
10003450:	1000f7b7          	lui	a5,0x1000f
10003454:	0e478513          	addi	a0,a5,228 # 1000f0e4 <xPendingReadyList>
10003458:	489000ef          	jal	100040e0 <vListInitialise>
1000345c:	1000f7b7          	lui	a5,0x1000f
10003460:	0f878513          	addi	a0,a5,248 # 1000f0f8 <xTasksWaitingTermination>
10003464:	47d000ef          	jal	100040e0 <vListInitialise>
10003468:	1000f7b7          	lui	a5,0x1000f
1000346c:	11078513          	addi	a0,a5,272 # 1000f110 <xSuspendedTaskList>
10003470:	471000ef          	jal	100040e0 <vListInitialise>
10003474:	1000f7b7          	lui	a5,0x1000f
10003478:	1000f737          	lui	a4,0x1000f
1000347c:	0b470713          	addi	a4,a4,180 # 1000f0b4 <xDelayedTaskList1>
10003480:	0ce7ae23          	sw	a4,220(a5) # 1000f0dc <pxDelayedTaskList>
10003484:	1000f7b7          	lui	a5,0x1000f
10003488:	1000f737          	lui	a4,0x1000f
1000348c:	0c870713          	addi	a4,a4,200 # 1000f0c8 <xDelayedTaskList2>
10003490:	0ee7a023          	sw	a4,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
10003494:	0001                	nop
10003496:	40f2                	lw	ra,28(sp)
10003498:	4462                	lw	s0,24(sp)
1000349a:	6105                	addi	sp,sp,32
1000349c:	8082                	ret

1000349e <prvCheckTasksWaitingTermination>:
1000349e:	1101                	addi	sp,sp,-32
100034a0:	ce06                	sw	ra,28(sp)
100034a2:	cc22                	sw	s0,24(sp)
100034a4:	1000                	addi	s0,sp,32

100034a6 <.LBB40>:
100034a6:	a059                	j	1000352c <.L294>

100034a8 <.L296>:
100034a8:	30047073          	csrci	mstatus,8
100034ac:	1000f7b7          	lui	a5,0x1000f
100034b0:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100034b4:	00178713          	addi	a4,a5,1
100034b8:	1000f7b7          	lui	a5,0x1000f
100034bc:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100034c0:	1000f7b7          	lui	a5,0x1000f
100034c4:	0f878793          	addi	a5,a5,248 # 1000f0f8 <xTasksWaitingTermination>
100034c8:	47dc                	lw	a5,12(a5)
100034ca:	47dc                	lw	a5,12(a5)
100034cc:	fef42623          	sw	a5,-20(s0)
100034d0:	fec42783          	lw	a5,-20(s0)
100034d4:	0791                	addi	a5,a5,4
100034d6:	853e                	mv	a0,a5
100034d8:	587000ef          	jal	1000425e <uxListRemove>
100034dc:	1000f7b7          	lui	a5,0x1000f
100034e0:	1247a783          	lw	a5,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
100034e4:	fff78713          	addi	a4,a5,-1
100034e8:	1000f7b7          	lui	a5,0x1000f
100034ec:	12e7a223          	sw	a4,292(a5) # 1000f124 <uxCurrentNumberOfTasks>
100034f0:	1000f7b7          	lui	a5,0x1000f
100034f4:	10c7a783          	lw	a5,268(a5) # 1000f10c <uxDeletedTasksWaitingCleanUp>
100034f8:	fff78713          	addi	a4,a5,-1
100034fc:	1000f7b7          	lui	a5,0x1000f
10003500:	10e7a623          	sw	a4,268(a5) # 1000f10c <uxDeletedTasksWaitingCleanUp>
10003504:	1000f7b7          	lui	a5,0x1000f
10003508:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
1000350c:	fff78713          	addi	a4,a5,-1
10003510:	1000f7b7          	lui	a5,0x1000f
10003514:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10003518:	1000f7b7          	lui	a5,0x1000f
1000351c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10003520:	e399                	bnez	a5,10003526 <.L295>
10003522:	30046073          	csrsi	mstatus,8

10003526 <.L295>:
10003526:	fec42503          	lw	a0,-20(s0)
1000352a:	2c61                	jal	100037c2 <prvDeleteTCB>

1000352c <.L294>:
1000352c:	1000f7b7          	lui	a5,0x1000f
10003530:	10c7a783          	lw	a5,268(a5) # 1000f10c <uxDeletedTasksWaitingCleanUp>
10003534:	fbb5                	bnez	a5,100034a8 <.L296>

10003536 <.LBE40>:
10003536:	0001                	nop
10003538:	0001                	nop
1000353a:	40f2                	lw	ra,28(sp)
1000353c:	4462                	lw	s0,24(sp)
1000353e:	6105                	addi	sp,sp,32
10003540:	8082                	ret

10003542 <vTaskGetInfo>:
10003542:	7179                	addi	sp,sp,-48
10003544:	d606                	sw	ra,44(sp)
10003546:	d422                	sw	s0,40(sp)
10003548:	1800                	addi	s0,sp,48
1000354a:	fca42e23          	sw	a0,-36(s0)
1000354e:	fcb42c23          	sw	a1,-40(s0)
10003552:	fcc42a23          	sw	a2,-44(s0)
10003556:	fcd42823          	sw	a3,-48(s0)
1000355a:	fdc42783          	lw	a5,-36(s0)
1000355e:	e791                	bnez	a5,1000356a <.L298>
10003560:	1000f7b7          	lui	a5,0x1000f
10003564:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003568:	a019                	j	1000356e <.L299>

1000356a <.L298>:
1000356a:	fdc42783          	lw	a5,-36(s0)

1000356e <.L299>:
1000356e:	fef42423          	sw	a5,-24(s0)
10003572:	fd842783          	lw	a5,-40(s0)
10003576:	fe842703          	lw	a4,-24(s0)
1000357a:	c398                	sw	a4,0(a5)
1000357c:	fe842783          	lw	a5,-24(s0)
10003580:	03478713          	addi	a4,a5,52
10003584:	fd842783          	lw	a5,-40(s0)
10003588:	c3d8                	sw	a4,4(a5)
1000358a:	fe842783          	lw	a5,-24(s0)
1000358e:	57d8                	lw	a4,44(a5)
10003590:	fd842783          	lw	a5,-40(s0)
10003594:	cb98                	sw	a4,16(a5)
10003596:	fe842783          	lw	a5,-24(s0)
1000359a:	5b98                	lw	a4,48(a5)
1000359c:	fd842783          	lw	a5,-40(s0)
100035a0:	cfd8                	sw	a4,28(a5)
100035a2:	fe842783          	lw	a5,-24(s0)
100035a6:	43f8                	lw	a4,68(a5)
100035a8:	fd842783          	lw	a5,-40(s0)
100035ac:	c798                	sw	a4,8(a5)
100035ae:	fe842783          	lw	a5,-24(s0)
100035b2:	47f8                	lw	a4,76(a5)
100035b4:	fd842783          	lw	a5,-40(s0)
100035b8:	cbd8                	sw	a4,20(a5)
100035ba:	fd842783          	lw	a5,-40(s0)
100035be:	0007ac23          	sw	zero,24(a5)
100035c2:	fd042703          	lw	a4,-48(s0)
100035c6:	4795                	li	a5,5
100035c8:	0cf70e63          	beq	a4,a5,100036a4 <.L300>
100035cc:	1000f7b7          	lui	a5,0x1000f
100035d0:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100035d4:	fe842703          	lw	a4,-24(s0)
100035d8:	00f71763          	bne	a4,a5,100035e6 <.L301>
100035dc:	fd842783          	lw	a5,-40(s0)
100035e0:	0007a623          	sw	zero,12(a5)
100035e4:	a8c1                	j	100036b4 <.L302>

100035e6 <.L301>:
100035e6:	fd842783          	lw	a5,-40(s0)
100035ea:	fd042703          	lw	a4,-48(s0)
100035ee:	c7d8                	sw	a4,12(a5)
100035f0:	fd042703          	lw	a4,-48(s0)
100035f4:	478d                	li	a5,3
100035f6:	04f71c63          	bne	a4,a5,1000364e <.L303>
100035fa:	9dcff0ef          	jal	100027d6 <vTaskSuspendAll>
100035fe:	fe842783          	lw	a5,-24(s0)
10003602:	579c                	lw	a5,40(a5)
10003604:	c791                	beqz	a5,10003610 <.L304>
10003606:	fd842783          	lw	a5,-40(s0)
1000360a:	4709                	li	a4,2
1000360c:	c7d8                	sw	a4,12(a5)
1000360e:	a835                	j	1000364a <.L305>

10003610 <.L304>:
10003610:	fe042623          	sw	zero,-20(s0)
10003614:	a03d                	j	10003642 <.L306>

10003616 <.L308>:
10003616:	fe842703          	lw	a4,-24(s0)
1000361a:	fec42783          	lw	a5,-20(s0)
1000361e:	97ba                	add	a5,a5,a4
10003620:	05c7c783          	lbu	a5,92(a5)
10003624:	0ff7f713          	zext.b	a4,a5
10003628:	4785                	li	a5,1
1000362a:	00f71763          	bne	a4,a5,10003638 <.L307>
1000362e:	fd842783          	lw	a5,-40(s0)
10003632:	4709                	li	a4,2
10003634:	c7d8                	sw	a4,12(a5)
10003636:	a811                	j	1000364a <.L305>

10003638 <.L307>:
10003638:	fec42783          	lw	a5,-20(s0)
1000363c:	0785                	addi	a5,a5,1
1000363e:	fef42623          	sw	a5,-20(s0)

10003642 <.L306>:
10003642:	fec42783          	lw	a5,-20(s0)
10003646:	fcf058e3          	blez	a5,10003616 <.L308>

1000364a <.L305>:
1000364a:	9b2ff0ef          	jal	100027fc <xTaskResumeAll>

1000364e <.L303>:
1000364e:	30047073          	csrci	mstatus,8
10003652:	1000f7b7          	lui	a5,0x1000f
10003656:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
1000365a:	00178713          	addi	a4,a5,1
1000365e:	1000f7b7          	lui	a5,0x1000f
10003662:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10003666:	fe842783          	lw	a5,-24(s0)
1000366a:	5798                	lw	a4,40(a5)
1000366c:	1000f7b7          	lui	a5,0x1000f
10003670:	0e478793          	addi	a5,a5,228 # 1000f0e4 <xPendingReadyList>
10003674:	00f71663          	bne	a4,a5,10003680 <.L309>
10003678:	fd842783          	lw	a5,-40(s0)
1000367c:	4705                	li	a4,1
1000367e:	c7d8                	sw	a4,12(a5)

10003680 <.L309>:
10003680:	1000f7b7          	lui	a5,0x1000f
10003684:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10003688:	fff78713          	addi	a4,a5,-1
1000368c:	1000f7b7          	lui	a5,0x1000f
10003690:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10003694:	1000f7b7          	lui	a5,0x1000f
10003698:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
1000369c:	ef81                	bnez	a5,100036b4 <.L302>
1000369e:	30046073          	csrsi	mstatus,8
100036a2:	a809                	j	100036b4 <.L302>

100036a4 <.L300>:
100036a4:	fe842503          	lw	a0,-24(s0)
100036a8:	e95fe0ef          	jal	1000253c <eTaskGetState>
100036ac:	872a                	mv	a4,a0
100036ae:	fd842783          	lw	a5,-40(s0)
100036b2:	c7d8                	sw	a4,12(a5)

100036b4 <.L302>:
100036b4:	fd442783          	lw	a5,-44(s0)
100036b8:	cb99                	beqz	a5,100036ce <.L310>
100036ba:	fe842783          	lw	a5,-24(s0)
100036be:	5b9c                	lw	a5,48(a5)
100036c0:	853e                	mv	a0,a5
100036c2:	284d                	jal	10003774 <prvTaskCheckFreeStackSpace>
100036c4:	872a                	mv	a4,a0
100036c6:	fd842783          	lw	a5,-40(s0)
100036ca:	d398                	sw	a4,32(a5)
100036cc:	a029                	j	100036d6 <.L312>

100036ce <.L310>:
100036ce:	fd842783          	lw	a5,-40(s0)
100036d2:	0207a023          	sw	zero,32(a5)

100036d6 <.L312>:
100036d6:	0001                	nop
100036d8:	50b2                	lw	ra,44(sp)
100036da:	5422                	lw	s0,40(sp)
100036dc:	6145                	addi	sp,sp,48
100036de:	8082                	ret

100036e0 <prvListTasksWithinSingleList>:
100036e0:	7179                	addi	sp,sp,-48
100036e2:	d606                	sw	ra,44(sp)
100036e4:	d422                	sw	s0,40(sp)
100036e6:	1800                	addi	s0,sp,48
100036e8:	fca42e23          	sw	a0,-36(s0)
100036ec:	fcb42c23          	sw	a1,-40(s0)
100036f0:	fcc42a23          	sw	a2,-44(s0)
100036f4:	fe042623          	sw	zero,-20(s0)
100036f8:	fd842783          	lw	a5,-40(s0)
100036fc:	07a1                	addi	a5,a5,8
100036fe:	fef42223          	sw	a5,-28(s0)
10003702:	fe042023          	sw	zero,-32(s0)
10003706:	fd842783          	lw	a5,-40(s0)
1000370a:	439c                	lw	a5,0(a5)
1000370c:	cfa9                	beqz	a5,10003766 <.L314>
1000370e:	fd842783          	lw	a5,-40(s0)
10003712:	47dc                	lw	a5,12(a5)
10003714:	fef42423          	sw	a5,-24(s0)
10003718:	a089                	j	1000375a <.L315>

1000371a <.L316>:
1000371a:	fe842783          	lw	a5,-24(s0)
1000371e:	47dc                	lw	a5,12(a5)
10003720:	fef42023          	sw	a5,-32(s0)
10003724:	fec42703          	lw	a4,-20(s0)
10003728:	87ba                	mv	a5,a4
1000372a:	078e                	slli	a5,a5,0x3
1000372c:	97ba                	add	a5,a5,a4
1000372e:	078a                	slli	a5,a5,0x2
10003730:	873e                	mv	a4,a5
10003732:	fdc42783          	lw	a5,-36(s0)
10003736:	97ba                	add	a5,a5,a4
10003738:	fd442683          	lw	a3,-44(s0)
1000373c:	4605                	li	a2,1
1000373e:	85be                	mv	a1,a5
10003740:	fe042503          	lw	a0,-32(s0)
10003744:	3bfd                	jal	10003542 <vTaskGetInfo>
10003746:	fec42783          	lw	a5,-20(s0)
1000374a:	0785                	addi	a5,a5,1
1000374c:	fef42623          	sw	a5,-20(s0)
10003750:	fe842783          	lw	a5,-24(s0)
10003754:	43dc                	lw	a5,4(a5)
10003756:	fef42423          	sw	a5,-24(s0)

1000375a <.L315>:
1000375a:	fe842703          	lw	a4,-24(s0)
1000375e:	fe442783          	lw	a5,-28(s0)
10003762:	faf71ce3          	bne	a4,a5,1000371a <.L316>

10003766 <.L314>:
10003766:	fec42783          	lw	a5,-20(s0)
1000376a:	853e                	mv	a0,a5
1000376c:	50b2                	lw	ra,44(sp)
1000376e:	5422                	lw	s0,40(sp)
10003770:	6145                	addi	sp,sp,48
10003772:	8082                	ret

10003774 <prvTaskCheckFreeStackSpace>:
10003774:	7179                	addi	sp,sp,-48
10003776:	d606                	sw	ra,44(sp)
10003778:	d422                	sw	s0,40(sp)
1000377a:	1800                	addi	s0,sp,48
1000377c:	fca42e23          	sw	a0,-36(s0)
10003780:	fe042623          	sw	zero,-20(s0)
10003784:	a819                	j	1000379a <.L319>

10003786 <.L320>:
10003786:	fdc42783          	lw	a5,-36(s0)
1000378a:	0785                	addi	a5,a5,1
1000378c:	fcf42e23          	sw	a5,-36(s0)
10003790:	fec42783          	lw	a5,-20(s0)
10003794:	0785                	addi	a5,a5,1
10003796:	fef42623          	sw	a5,-20(s0)

1000379a <.L319>:
1000379a:	fdc42783          	lw	a5,-36(s0)
1000379e:	0007c703          	lbu	a4,0(a5)
100037a2:	0a500793          	li	a5,165
100037a6:	fef700e3          	beq	a4,a5,10003786 <.L320>
100037aa:	fec42783          	lw	a5,-20(s0)
100037ae:	8389                	srli	a5,a5,0x2
100037b0:	fef42623          	sw	a5,-20(s0)
100037b4:	fec42783          	lw	a5,-20(s0)
100037b8:	853e                	mv	a0,a5
100037ba:	50b2                	lw	ra,44(sp)
100037bc:	5422                	lw	s0,40(sp)
100037be:	6145                	addi	sp,sp,48
100037c0:	8082                	ret

100037c2 <prvDeleteTCB>:
100037c2:	1101                	addi	sp,sp,-32
100037c4:	ce06                	sw	ra,28(sp)
100037c6:	cc22                	sw	s0,24(sp)
100037c8:	1000                	addi	s0,sp,32
100037ca:	fea42623          	sw	a0,-20(s0)
100037ce:	fec42783          	lw	a5,-20(s0)
100037d2:	5b9c                	lw	a5,48(a5)
100037d4:	853e                	mv	a0,a5
100037d6:	26e5                	jal	10003bbe <vPortFree>
100037d8:	fec42503          	lw	a0,-20(s0)
100037dc:	26cd                	jal	10003bbe <vPortFree>
100037de:	0001                	nop
100037e0:	40f2                	lw	ra,28(sp)
100037e2:	4462                	lw	s0,24(sp)
100037e4:	6105                	addi	sp,sp,32
100037e6:	8082                	ret

100037e8 <prvResetNextTaskUnblockTime>:
100037e8:	1141                	addi	sp,sp,-16
100037ea:	c606                	sw	ra,12(sp)
100037ec:	c422                	sw	s0,8(sp)
100037ee:	0800                	addi	s0,sp,16
100037f0:	1000f7b7          	lui	a5,0x1000f
100037f4:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
100037f8:	439c                	lw	a5,0(a5)
100037fa:	e799                	bnez	a5,10003808 <.L324>
100037fc:	1000f7b7          	lui	a5,0x1000f
10003800:	577d                	li	a4,-1
10003802:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>
10003806:	a819                	j	1000381c <.L326>

10003808 <.L324>:
10003808:	1000f7b7          	lui	a5,0x1000f
1000380c:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
10003810:	47dc                	lw	a5,12(a5)
10003812:	4398                	lw	a4,0(a5)
10003814:	1000f7b7          	lui	a5,0x1000f
10003818:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>

1000381c <.L326>:
1000381c:	0001                	nop
1000381e:	40b2                	lw	ra,12(sp)
10003820:	4422                	lw	s0,8(sp)
10003822:	0141                	addi	sp,sp,16
10003824:	8082                	ret

10003826 <xTaskGetCurrentTaskHandle>:
10003826:	1101                	addi	sp,sp,-32
10003828:	ce06                	sw	ra,28(sp)
1000382a:	cc22                	sw	s0,24(sp)
1000382c:	1000                	addi	s0,sp,32
1000382e:	1000f7b7          	lui	a5,0x1000f
10003832:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003836:	fef42623          	sw	a5,-20(s0)
1000383a:	fec42783          	lw	a5,-20(s0)
1000383e:	853e                	mv	a0,a5
10003840:	40f2                	lw	ra,28(sp)
10003842:	4462                	lw	s0,24(sp)
10003844:	6105                	addi	sp,sp,32
10003846:	8082                	ret

10003848 <prvAddCurrentTaskToDelayedList>:
10003848:	7139                	addi	sp,sp,-64
1000384a:	de06                	sw	ra,60(sp)
1000384c:	dc22                	sw	s0,56(sp)
1000384e:	0080                	addi	s0,sp,64
10003850:	fca42623          	sw	a0,-52(s0)
10003854:	fcb42423          	sw	a1,-56(s0)
10003858:	1000f7b7          	lui	a5,0x1000f
1000385c:	1287a783          	lw	a5,296(a5) # 1000f128 <xTickCount>
10003860:	fef42623          	sw	a5,-20(s0)
10003864:	1000f7b7          	lui	a5,0x1000f
10003868:	0dc7a783          	lw	a5,220(a5) # 1000f0dc <pxDelayedTaskList>
1000386c:	fef42423          	sw	a5,-24(s0)
10003870:	1000f7b7          	lui	a5,0x1000f
10003874:	0e07a783          	lw	a5,224(a5) # 1000f0e0 <pxOverflowDelayedTaskList>
10003878:	fef42223          	sw	a5,-28(s0)
1000387c:	1000f7b7          	lui	a5,0x1000f
10003880:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003884:	04078ea3          	sb	zero,93(a5)
10003888:	1000f7b7          	lui	a5,0x1000f
1000388c:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003890:	0791                	addi	a5,a5,4
10003892:	853e                	mv	a0,a5
10003894:	1cb000ef          	jal	1000425e <uxListRemove>
10003898:	87aa                	mv	a5,a0
1000389a:	e785                	bnez	a5,100038c2 <.L438>
1000389c:	1000f7b7          	lui	a5,0x1000f
100038a0:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100038a4:	57dc                	lw	a5,44(a5)
100038a6:	4705                	li	a4,1
100038a8:	00f717b3          	sll	a5,a4,a5
100038ac:	fff7c713          	not	a4,a5
100038b0:	1000f7b7          	lui	a5,0x1000f
100038b4:	12c7a783          	lw	a5,300(a5) # 1000f12c <uxTopReadyPriority>
100038b8:	8f7d                	and	a4,a4,a5
100038ba:	1000f7b7          	lui	a5,0x1000f
100038be:	12e7a623          	sw	a4,300(a5) # 1000f12c <uxTopReadyPriority>

100038c2 <.L438>:
100038c2:	fcc42703          	lw	a4,-52(s0)
100038c6:	57fd                	li	a5,-1
100038c8:	08f71463          	bne	a4,a5,10003950 <.L439>
100038cc:	fc842783          	lw	a5,-56(s0)
100038d0:	c3c1                	beqz	a5,10003950 <.L439>

100038d2 <.LBB53>:
100038d2:	1000f7b7          	lui	a5,0x1000f
100038d6:	11078793          	addi	a5,a5,272 # 1000f110 <xSuspendedTaskList>
100038da:	43dc                	lw	a5,4(a5)
100038dc:	fef42023          	sw	a5,-32(s0)
100038e0:	1000f7b7          	lui	a5,0x1000f
100038e4:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100038e8:	fe042703          	lw	a4,-32(s0)
100038ec:	c798                	sw	a4,8(a5)
100038ee:	1000f7b7          	lui	a5,0x1000f
100038f2:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
100038f6:	fe042703          	lw	a4,-32(s0)
100038fa:	4718                	lw	a4,8(a4)
100038fc:	c7d8                	sw	a4,12(a5)
100038fe:	1000f7b7          	lui	a5,0x1000f
10003902:	0247a703          	lw	a4,36(a5) # 1000f024 <pxCurrentTCB>
10003906:	fe042783          	lw	a5,-32(s0)
1000390a:	479c                	lw	a5,8(a5)
1000390c:	0711                	addi	a4,a4,4
1000390e:	c3d8                	sw	a4,4(a5)
10003910:	1000f7b7          	lui	a5,0x1000f
10003914:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003918:	00478713          	addi	a4,a5,4
1000391c:	fe042783          	lw	a5,-32(s0)
10003920:	c798                	sw	a4,8(a5)
10003922:	1000f7b7          	lui	a5,0x1000f
10003926:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
1000392a:	1000f737          	lui	a4,0x1000f
1000392e:	11070713          	addi	a4,a4,272 # 1000f110 <xSuspendedTaskList>
10003932:	cbd8                	sw	a4,20(a5)
10003934:	1000f7b7          	lui	a5,0x1000f
10003938:	11078793          	addi	a5,a5,272 # 1000f110 <xSuspendedTaskList>
1000393c:	439c                	lw	a5,0(a5)
1000393e:	00178713          	addi	a4,a5,1
10003942:	1000f7b7          	lui	a5,0x1000f
10003946:	11078793          	addi	a5,a5,272 # 1000f110 <xSuspendedTaskList>
1000394a:	c398                	sw	a4,0(a5)

1000394c <.LBE53>:
1000394c:	0001                	nop
1000394e:	a885                	j	100039be <.L442>

10003950 <.L439>:
10003950:	fec42703          	lw	a4,-20(s0)
10003954:	fcc42783          	lw	a5,-52(s0)
10003958:	97ba                	add	a5,a5,a4
1000395a:	fcf42e23          	sw	a5,-36(s0)
1000395e:	1000f7b7          	lui	a5,0x1000f
10003962:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003966:	fdc42703          	lw	a4,-36(s0)
1000396a:	c3d8                	sw	a4,4(a5)
1000396c:	fdc42703          	lw	a4,-36(s0)
10003970:	fec42783          	lw	a5,-20(s0)
10003974:	00f77d63          	bgeu	a4,a5,1000398e <.L441>
10003978:	1000f7b7          	lui	a5,0x1000f
1000397c:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003980:	0791                	addi	a5,a5,4
10003982:	85be                	mv	a1,a5
10003984:	fe442503          	lw	a0,-28(s0)
10003988:	031000ef          	jal	100041b8 <vListInsert>
1000398c:	a80d                	j	100039be <.L442>

1000398e <.L441>:
1000398e:	1000f7b7          	lui	a5,0x1000f
10003992:	0247a783          	lw	a5,36(a5) # 1000f024 <pxCurrentTCB>
10003996:	0791                	addi	a5,a5,4
10003998:	85be                	mv	a1,a5
1000399a:	fe842503          	lw	a0,-24(s0)
1000399e:	01b000ef          	jal	100041b8 <vListInsert>
100039a2:	1000f7b7          	lui	a5,0x1000f
100039a6:	1447a783          	lw	a5,324(a5) # 1000f144 <xNextTaskUnblockTime>
100039aa:	fdc42703          	lw	a4,-36(s0)
100039ae:	00f77863          	bgeu	a4,a5,100039be <.L442>
100039b2:	1000f7b7          	lui	a5,0x1000f
100039b6:	fdc42703          	lw	a4,-36(s0)
100039ba:	14e7a223          	sw	a4,324(a5) # 1000f144 <xNextTaskUnblockTime>

100039be <.L442>:
100039be:	0001                	nop
100039c0:	50f2                	lw	ra,60(sp)
100039c2:	5462                	lw	s0,56(sp)
100039c4:	6121                	addi	sp,sp,64
100039c6:	8082                	ret

100039c8 <pvPortMalloc>:
100039c8:	7139                	addi	sp,sp,-64
100039ca:	de06                	sw	ra,60(sp)
100039cc:	dc22                	sw	s0,56(sp)
100039ce:	0080                	addi	s0,sp,64
100039d0:	fca42623          	sw	a0,-52(s0)
100039d4:	fe042223          	sw	zero,-28(s0)
100039d8:	fe042023          	sw	zero,-32(s0)
100039dc:	fcc42783          	lw	a5,-52(s0)
100039e0:	cfb9                	beqz	a5,10003a3e <.L2>
100039e2:	47c1                	li	a5,16
100039e4:	fff7c793          	not	a5,a5
100039e8:	fcc42703          	lw	a4,-52(s0)
100039ec:	04e7e763          	bltu	a5,a4,10003a3a <.L3>
100039f0:	47c1                	li	a5,16
100039f2:	fcc42703          	lw	a4,-52(s0)
100039f6:	97ba                	add	a5,a5,a4
100039f8:	fcf42623          	sw	a5,-52(s0)
100039fc:	fcc42783          	lw	a5,-52(s0)
10003a00:	8bbd                	andi	a5,a5,15
10003a02:	cf95                	beqz	a5,10003a3e <.L2>
10003a04:	fcc42783          	lw	a5,-52(s0)
10003a08:	8bbd                	andi	a5,a5,15
10003a0a:	4741                	li	a4,16
10003a0c:	40f707b3          	sub	a5,a4,a5
10003a10:	fcf42e23          	sw	a5,-36(s0)
10003a14:	fdc42783          	lw	a5,-36(s0)
10003a18:	fff7c793          	not	a5,a5
10003a1c:	fcc42703          	lw	a4,-52(s0)
10003a20:	00e7ea63          	bltu	a5,a4,10003a34 <.L4>
10003a24:	fcc42703          	lw	a4,-52(s0)
10003a28:	fdc42783          	lw	a5,-36(s0)
10003a2c:	97ba                	add	a5,a5,a4
10003a2e:	fcf42623          	sw	a5,-52(s0)
10003a32:	a031                	j	10003a3e <.L2>

10003a34 <.L4>:
10003a34:	fc042623          	sw	zero,-52(s0)
10003a38:	a019                	j	10003a3e <.L2>

10003a3a <.L3>:
10003a3a:	fc042623          	sw	zero,-52(s0)

10003a3e <.L2>:
10003a3e:	d99fe0ef          	jal	100027d6 <vTaskSuspendAll>
10003a42:	1001f7b7          	lui	a5,0x1001f
10003a46:	d4c7a783          	lw	a5,-692(a5) # 1001ed4c <pxEnd>
10003a4a:	e391                	bnez	a5,10003a4e <.L5>
10003a4c:	2439                	jal	10003c5a <prvHeapInit>

10003a4e <.L5>:
10003a4e:	fcc42783          	lw	a5,-52(s0)
10003a52:	1407c963          	bltz	a5,10003ba4 <.L6>
10003a56:	fcc42783          	lw	a5,-52(s0)
10003a5a:	14078563          	beqz	a5,10003ba4 <.L6>
10003a5e:	1001f7b7          	lui	a5,0x1001f
10003a62:	d507a783          	lw	a5,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003a66:	fcc42703          	lw	a4,-52(s0)
10003a6a:	12e7ed63          	bltu	a5,a4,10003ba4 <.L6>
10003a6e:	1001f7b7          	lui	a5,0x1001f
10003a72:	d4478793          	addi	a5,a5,-700 # 1001ed44 <xStart>
10003a76:	fef42423          	sw	a5,-24(s0)
10003a7a:	1001f7b7          	lui	a5,0x1001f
10003a7e:	d4478793          	addi	a5,a5,-700 # 1001ed44 <xStart>
10003a82:	439c                	lw	a5,0(a5)
10003a84:	fef42623          	sw	a5,-20(s0)
10003a88:	a811                	j	10003a9c <.L7>

10003a8a <.L9>:
10003a8a:	fec42783          	lw	a5,-20(s0)
10003a8e:	fef42423          	sw	a5,-24(s0)
10003a92:	fec42783          	lw	a5,-20(s0)
10003a96:	439c                	lw	a5,0(a5)
10003a98:	fef42623          	sw	a5,-20(s0)

10003a9c <.L7>:
10003a9c:	fec42783          	lw	a5,-20(s0)
10003aa0:	43dc                	lw	a5,4(a5)
10003aa2:	fcc42703          	lw	a4,-52(s0)
10003aa6:	00e7f663          	bgeu	a5,a4,10003ab2 <.L8>
10003aaa:	fec42783          	lw	a5,-20(s0)
10003aae:	439c                	lw	a5,0(a5)
10003ab0:	ffe9                	bnez	a5,10003a8a <.L9>

10003ab2 <.L8>:
10003ab2:	1001f7b7          	lui	a5,0x1001f
10003ab6:	d4c7a783          	lw	a5,-692(a5) # 1001ed4c <pxEnd>
10003aba:	fec42703          	lw	a4,-20(s0)
10003abe:	0ef70363          	beq	a4,a5,10003ba4 <.L6>
10003ac2:	fe842783          	lw	a5,-24(s0)
10003ac6:	4398                	lw	a4,0(a5)
10003ac8:	47c1                	li	a5,16
10003aca:	97ba                	add	a5,a5,a4
10003acc:	fef42223          	sw	a5,-28(s0)
10003ad0:	fec42783          	lw	a5,-20(s0)
10003ad4:	4398                	lw	a4,0(a5)
10003ad6:	fe842783          	lw	a5,-24(s0)
10003ada:	c398                	sw	a4,0(a5)
10003adc:	fec42783          	lw	a5,-20(s0)
10003ae0:	43d8                	lw	a4,4(a5)
10003ae2:	fcc42783          	lw	a5,-52(s0)
10003ae6:	8f1d                	sub	a4,a4,a5
10003ae8:	47c1                	li	a5,16
10003aea:	0786                	slli	a5,a5,0x1
10003aec:	04e7f263          	bgeu	a5,a4,10003b30 <.L10>
10003af0:	fec42703          	lw	a4,-20(s0)
10003af4:	fcc42783          	lw	a5,-52(s0)
10003af8:	97ba                	add	a5,a5,a4
10003afa:	fcf42c23          	sw	a5,-40(s0)
10003afe:	fec42783          	lw	a5,-20(s0)
10003b02:	43d8                	lw	a4,4(a5)
10003b04:	fcc42783          	lw	a5,-52(s0)
10003b08:	8f1d                	sub	a4,a4,a5
10003b0a:	fd842783          	lw	a5,-40(s0)
10003b0e:	c3d8                	sw	a4,4(a5)
10003b10:	fec42783          	lw	a5,-20(s0)
10003b14:	fcc42703          	lw	a4,-52(s0)
10003b18:	c3d8                	sw	a4,4(a5)
10003b1a:	fe842783          	lw	a5,-24(s0)
10003b1e:	4398                	lw	a4,0(a5)
10003b20:	fd842783          	lw	a5,-40(s0)
10003b24:	c398                	sw	a4,0(a5)
10003b26:	fe842783          	lw	a5,-24(s0)
10003b2a:	fd842703          	lw	a4,-40(s0)
10003b2e:	c398                	sw	a4,0(a5)

10003b30 <.L10>:
10003b30:	1001f7b7          	lui	a5,0x1001f
10003b34:	d507a703          	lw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003b38:	fec42783          	lw	a5,-20(s0)
10003b3c:	43dc                	lw	a5,4(a5)
10003b3e:	8f1d                	sub	a4,a4,a5
10003b40:	1001f7b7          	lui	a5,0x1001f
10003b44:	d4e7a823          	sw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003b48:	1001f7b7          	lui	a5,0x1001f
10003b4c:	d507a703          	lw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003b50:	1001f7b7          	lui	a5,0x1001f
10003b54:	d547a783          	lw	a5,-684(a5) # 1001ed54 <xMinimumEverFreeBytesRemaining>
10003b58:	00f77a63          	bgeu	a4,a5,10003b6c <.L11>
10003b5c:	1001f7b7          	lui	a5,0x1001f
10003b60:	d507a703          	lw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003b64:	1001f7b7          	lui	a5,0x1001f
10003b68:	d4e7aa23          	sw	a4,-684(a5) # 1001ed54 <xMinimumEverFreeBytesRemaining>

10003b6c <.L11>:
10003b6c:	fec42783          	lw	a5,-20(s0)
10003b70:	43dc                	lw	a5,4(a5)
10003b72:	fef42023          	sw	a5,-32(s0)
10003b76:	fec42783          	lw	a5,-20(s0)
10003b7a:	43d8                	lw	a4,4(a5)
10003b7c:	800007b7          	lui	a5,0x80000
10003b80:	8f5d                	or	a4,a4,a5
10003b82:	fec42783          	lw	a5,-20(s0)
10003b86:	c3d8                	sw	a4,4(a5)
10003b88:	fec42783          	lw	a5,-20(s0)
10003b8c:	0007a023          	sw	zero,0(a5) # 80000000 <__sstack+0x6ffc0000>
10003b90:	1001f7b7          	lui	a5,0x1001f
10003b94:	d587a783          	lw	a5,-680(a5) # 1001ed58 <xNumberOfSuccessfulAllocations>
10003b98:	00178713          	addi	a4,a5,1
10003b9c:	1001f7b7          	lui	a5,0x1001f
10003ba0:	d4e7ac23          	sw	a4,-680(a5) # 1001ed58 <xNumberOfSuccessfulAllocations>

10003ba4 <.L6>:
10003ba4:	c59fe0ef          	jal	100027fc <xTaskResumeAll>
10003ba8:	fe442783          	lw	a5,-28(s0)
10003bac:	e391                	bnez	a5,10003bb0 <.L12>
10003bae:	246d                	jal	10003e58 <vApplicationMallocFailedHook>

10003bb0 <.L12>:
10003bb0:	fe442783          	lw	a5,-28(s0)
10003bb4:	853e                	mv	a0,a5
10003bb6:	50f2                	lw	ra,60(sp)
10003bb8:	5462                	lw	s0,56(sp)
10003bba:	6121                	addi	sp,sp,64
10003bbc:	8082                	ret

10003bbe <vPortFree>:
10003bbe:	7179                	addi	sp,sp,-48
10003bc0:	d606                	sw	ra,44(sp)
10003bc2:	d422                	sw	s0,40(sp)
10003bc4:	1800                	addi	s0,sp,48
10003bc6:	fca42e23          	sw	a0,-36(s0)
10003bca:	fdc42783          	lw	a5,-36(s0)
10003bce:	fef42623          	sw	a5,-20(s0)
10003bd2:	fdc42783          	lw	a5,-36(s0)
10003bd6:	cfad                	beqz	a5,10003c50 <.L16>
10003bd8:	47c1                	li	a5,16
10003bda:	40f007b3          	neg	a5,a5
10003bde:	fec42703          	lw	a4,-20(s0)
10003be2:	97ba                	add	a5,a5,a4
10003be4:	fef42623          	sw	a5,-20(s0)
10003be8:	fec42783          	lw	a5,-20(s0)
10003bec:	fef42423          	sw	a5,-24(s0)
10003bf0:	fe842783          	lw	a5,-24(s0)
10003bf4:	43dc                	lw	a5,4(a5)
10003bf6:	0407dd63          	bgez	a5,10003c50 <.L16>
10003bfa:	fe842783          	lw	a5,-24(s0)
10003bfe:	439c                	lw	a5,0(a5)
10003c00:	eba1                	bnez	a5,10003c50 <.L16>
10003c02:	fe842783          	lw	a5,-24(s0)
10003c06:	43d8                	lw	a4,4(a5)
10003c08:	800007b7          	lui	a5,0x80000
10003c0c:	17fd                	addi	a5,a5,-1 # 7fffffff <__sstack+0x6ffbffff>
10003c0e:	8f7d                	and	a4,a4,a5
10003c10:	fe842783          	lw	a5,-24(s0)
10003c14:	c3d8                	sw	a4,4(a5)
10003c16:	bc1fe0ef          	jal	100027d6 <vTaskSuspendAll>
10003c1a:	fe842783          	lw	a5,-24(s0)
10003c1e:	43d8                	lw	a4,4(a5)
10003c20:	1001f7b7          	lui	a5,0x1001f
10003c24:	d507a783          	lw	a5,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003c28:	973e                	add	a4,a4,a5
10003c2a:	1001f7b7          	lui	a5,0x1001f
10003c2e:	d4e7a823          	sw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003c32:	fe842503          	lw	a0,-24(s0)
10003c36:	221d                	jal	10003d5c <prvInsertBlockIntoFreeList>
10003c38:	1001f7b7          	lui	a5,0x1001f
10003c3c:	d5c7a783          	lw	a5,-676(a5) # 1001ed5c <xNumberOfSuccessfulFrees>
10003c40:	00178713          	addi	a4,a5,1
10003c44:	1001f7b7          	lui	a5,0x1001f
10003c48:	d4e7ae23          	sw	a4,-676(a5) # 1001ed5c <xNumberOfSuccessfulFrees>
10003c4c:	bb1fe0ef          	jal	100027fc <xTaskResumeAll>

10003c50 <.L16>:
10003c50:	0001                	nop
10003c52:	50b2                	lw	ra,44(sp)
10003c54:	5422                	lw	s0,40(sp)
10003c56:	6145                	addi	sp,sp,48
10003c58:	8082                	ret

10003c5a <prvHeapInit>:
10003c5a:	1101                	addi	sp,sp,-32
10003c5c:	ce06                	sw	ra,28(sp)
10003c5e:	cc22                	sw	s0,24(sp)
10003c60:	1000                	addi	s0,sp,32
10003c62:	67c1                	lui	a5,0x10
10003c64:	bf478793          	addi	a5,a5,-1036 # fbf4 <.Lline_table_start0+0x4cb>
10003c68:	fef42423          	sw	a5,-24(s0)
10003c6c:	1000f7b7          	lui	a5,0x1000f
10003c70:	15078793          	addi	a5,a5,336 # 1000f150 <ucHeap>
10003c74:	fef42623          	sw	a5,-20(s0)
10003c78:	fec42783          	lw	a5,-20(s0)
10003c7c:	8bbd                	andi	a5,a5,15
10003c7e:	c79d                	beqz	a5,10003cac <.L29>
10003c80:	fec42783          	lw	a5,-20(s0)
10003c84:	07bd                	addi	a5,a5,15
10003c86:	fef42623          	sw	a5,-20(s0)
10003c8a:	fec42783          	lw	a5,-20(s0)
10003c8e:	9bc1                	andi	a5,a5,-16
10003c90:	fef42623          	sw	a5,-20(s0)
10003c94:	fe842703          	lw	a4,-24(s0)
10003c98:	fec42783          	lw	a5,-20(s0)
10003c9c:	8f1d                	sub	a4,a4,a5
10003c9e:	1000f7b7          	lui	a5,0x1000f
10003ca2:	15078793          	addi	a5,a5,336 # 1000f150 <ucHeap>
10003ca6:	97ba                	add	a5,a5,a4
10003ca8:	fef42423          	sw	a5,-24(s0)

10003cac <.L29>:
10003cac:	fec42703          	lw	a4,-20(s0)
10003cb0:	1001f7b7          	lui	a5,0x1001f
10003cb4:	d4478793          	addi	a5,a5,-700 # 1001ed44 <xStart>
10003cb8:	c398                	sw	a4,0(a5)
10003cba:	1001f7b7          	lui	a5,0x1001f
10003cbe:	d4478793          	addi	a5,a5,-700 # 1001ed44 <xStart>
10003cc2:	0007a223          	sw	zero,4(a5)
10003cc6:	fec42703          	lw	a4,-20(s0)
10003cca:	fe842783          	lw	a5,-24(s0)
10003cce:	97ba                	add	a5,a5,a4
10003cd0:	fef42223          	sw	a5,-28(s0)
10003cd4:	47c1                	li	a5,16
10003cd6:	fe442703          	lw	a4,-28(s0)
10003cda:	40f707b3          	sub	a5,a4,a5
10003cde:	fef42223          	sw	a5,-28(s0)
10003ce2:	fe442783          	lw	a5,-28(s0)
10003ce6:	9bc1                	andi	a5,a5,-16
10003ce8:	fef42223          	sw	a5,-28(s0)
10003cec:	fe442703          	lw	a4,-28(s0)
10003cf0:	1001f7b7          	lui	a5,0x1001f
10003cf4:	d4e7a623          	sw	a4,-692(a5) # 1001ed4c <pxEnd>
10003cf8:	1001f7b7          	lui	a5,0x1001f
10003cfc:	d4c7a783          	lw	a5,-692(a5) # 1001ed4c <pxEnd>
10003d00:	0007a223          	sw	zero,4(a5)
10003d04:	1001f7b7          	lui	a5,0x1001f
10003d08:	d4c7a783          	lw	a5,-692(a5) # 1001ed4c <pxEnd>
10003d0c:	0007a023          	sw	zero,0(a5)
10003d10:	fec42783          	lw	a5,-20(s0)
10003d14:	fef42023          	sw	a5,-32(s0)
10003d18:	fe042783          	lw	a5,-32(s0)
10003d1c:	fe442703          	lw	a4,-28(s0)
10003d20:	8f1d                	sub	a4,a4,a5
10003d22:	fe042783          	lw	a5,-32(s0)
10003d26:	c3d8                	sw	a4,4(a5)
10003d28:	1001f7b7          	lui	a5,0x1001f
10003d2c:	d4c7a703          	lw	a4,-692(a5) # 1001ed4c <pxEnd>
10003d30:	fe042783          	lw	a5,-32(s0)
10003d34:	c398                	sw	a4,0(a5)
10003d36:	fe042783          	lw	a5,-32(s0)
10003d3a:	43d8                	lw	a4,4(a5)
10003d3c:	1001f7b7          	lui	a5,0x1001f
10003d40:	d4e7aa23          	sw	a4,-684(a5) # 1001ed54 <xMinimumEverFreeBytesRemaining>
10003d44:	fe042783          	lw	a5,-32(s0)
10003d48:	43d8                	lw	a4,4(a5)
10003d4a:	1001f7b7          	lui	a5,0x1001f
10003d4e:	d4e7a823          	sw	a4,-688(a5) # 1001ed50 <xFreeBytesRemaining>
10003d52:	0001                	nop
10003d54:	40f2                	lw	ra,28(sp)
10003d56:	4462                	lw	s0,24(sp)
10003d58:	6105                	addi	sp,sp,32
10003d5a:	8082                	ret

10003d5c <prvInsertBlockIntoFreeList>:
10003d5c:	7179                	addi	sp,sp,-48
10003d5e:	d606                	sw	ra,44(sp)
10003d60:	d422                	sw	s0,40(sp)
10003d62:	1800                	addi	s0,sp,48
10003d64:	fca42e23          	sw	a0,-36(s0)
10003d68:	1001f7b7          	lui	a5,0x1001f
10003d6c:	d4478793          	addi	a5,a5,-700 # 1001ed44 <xStart>
10003d70:	fef42623          	sw	a5,-20(s0)
10003d74:	a031                	j	10003d80 <.L31>

10003d76 <.L32>:
10003d76:	fec42783          	lw	a5,-20(s0)
10003d7a:	439c                	lw	a5,0(a5)
10003d7c:	fef42623          	sw	a5,-20(s0)

10003d80 <.L31>:
10003d80:	fec42783          	lw	a5,-20(s0)
10003d84:	439c                	lw	a5,0(a5)
10003d86:	fdc42703          	lw	a4,-36(s0)
10003d8a:	fee7e6e3          	bltu	a5,a4,10003d76 <.L32>
10003d8e:	fec42783          	lw	a5,-20(s0)
10003d92:	fef42423          	sw	a5,-24(s0)
10003d96:	fec42783          	lw	a5,-20(s0)
10003d9a:	43dc                	lw	a5,4(a5)
10003d9c:	fe842703          	lw	a4,-24(s0)
10003da0:	97ba                	add	a5,a5,a4
10003da2:	fdc42703          	lw	a4,-36(s0)
10003da6:	02f71063          	bne	a4,a5,10003dc6 <.L33>
10003daa:	fec42783          	lw	a5,-20(s0)
10003dae:	43d8                	lw	a4,4(a5)
10003db0:	fdc42783          	lw	a5,-36(s0)
10003db4:	43dc                	lw	a5,4(a5)
10003db6:	973e                	add	a4,a4,a5
10003db8:	fec42783          	lw	a5,-20(s0)
10003dbc:	c3d8                	sw	a4,4(a5)
10003dbe:	fec42783          	lw	a5,-20(s0)
10003dc2:	fcf42e23          	sw	a5,-36(s0)

10003dc6 <.L33>:
10003dc6:	fdc42783          	lw	a5,-36(s0)
10003dca:	fef42423          	sw	a5,-24(s0)
10003dce:	fdc42783          	lw	a5,-36(s0)
10003dd2:	43dc                	lw	a5,4(a5)
10003dd4:	fe842703          	lw	a4,-24(s0)
10003dd8:	973e                	add	a4,a4,a5
10003dda:	fec42783          	lw	a5,-20(s0)
10003dde:	439c                	lw	a5,0(a5)
10003de0:	04f71663          	bne	a4,a5,10003e2c <.L34>
10003de4:	fec42783          	lw	a5,-20(s0)
10003de8:	4398                	lw	a4,0(a5)
10003dea:	1001f7b7          	lui	a5,0x1001f
10003dee:	d4c7a783          	lw	a5,-692(a5) # 1001ed4c <pxEnd>
10003df2:	02f70563          	beq	a4,a5,10003e1c <.L35>
10003df6:	fdc42783          	lw	a5,-36(s0)
10003dfa:	43d8                	lw	a4,4(a5)
10003dfc:	fec42783          	lw	a5,-20(s0)
10003e00:	439c                	lw	a5,0(a5)
10003e02:	43dc                	lw	a5,4(a5)
10003e04:	973e                	add	a4,a4,a5
10003e06:	fdc42783          	lw	a5,-36(s0)
10003e0a:	c3d8                	sw	a4,4(a5)
10003e0c:	fec42783          	lw	a5,-20(s0)
10003e10:	439c                	lw	a5,0(a5)
10003e12:	4398                	lw	a4,0(a5)
10003e14:	fdc42783          	lw	a5,-36(s0)
10003e18:	c398                	sw	a4,0(a5)
10003e1a:	a839                	j	10003e38 <.L36>

10003e1c <.L35>:
10003e1c:	1001f7b7          	lui	a5,0x1001f
10003e20:	d4c7a703          	lw	a4,-692(a5) # 1001ed4c <pxEnd>
10003e24:	fdc42783          	lw	a5,-36(s0)
10003e28:	c398                	sw	a4,0(a5)
10003e2a:	a039                	j	10003e38 <.L36>

10003e2c <.L34>:
10003e2c:	fec42783          	lw	a5,-20(s0)
10003e30:	4398                	lw	a4,0(a5)
10003e32:	fdc42783          	lw	a5,-36(s0)
10003e36:	c398                	sw	a4,0(a5)

10003e38 <.L36>:
10003e38:	fec42703          	lw	a4,-20(s0)
10003e3c:	fdc42783          	lw	a5,-36(s0)
10003e40:	00f70763          	beq	a4,a5,10003e4e <.L38>
10003e44:	fec42783          	lw	a5,-20(s0)
10003e48:	fdc42703          	lw	a4,-36(s0)
10003e4c:	c398                	sw	a4,0(a5)

10003e4e <.L38>:
10003e4e:	0001                	nop
10003e50:	50b2                	lw	ra,44(sp)
10003e52:	5422                	lw	s0,40(sp)
10003e54:	6145                	addi	sp,sp,48
10003e56:	8082                	ret

10003e58 <vApplicationMallocFailedHook>:
10003e58:	1141                	addi	sp,sp,-16
10003e5a:	c606                	sw	ra,12(sp)
10003e5c:	c422                	sw	s0,8(sp)
10003e5e:	0800                	addi	s0,sp,16
10003e60:	0001                	nop
10003e62:	40b2                	lw	ra,12(sp)
10003e64:	4422                	lw	s0,8(sp)
10003e66:	0141                	addi	sp,sp,16
10003e68:	8082                	ret

10003e6a <vApplicationIdleHook>:
10003e6a:	1141                	addi	sp,sp,-16
10003e6c:	c606                	sw	ra,12(sp)
10003e6e:	c422                	sw	s0,8(sp)
10003e70:	0800                	addi	s0,sp,16
10003e72:	0001                	nop
10003e74:	40b2                	lw	ra,12(sp)
10003e76:	4422                	lw	s0,8(sp)
10003e78:	0141                	addi	sp,sp,16
10003e7a:	8082                	ret

10003e7c <vApplicationTickHook>:
10003e7c:	1141                	addi	sp,sp,-16
10003e7e:	c606                	sw	ra,12(sp)
10003e80:	c422                	sw	s0,8(sp)
10003e82:	0800                	addi	s0,sp,16
10003e84:	0001                	nop
10003e86:	40b2                	lw	ra,12(sp)
10003e88:	4422                	lw	s0,8(sp)
10003e8a:	0141                	addi	sp,sp,16
10003e8c:	8082                	ret

10003e8e <vPortSetupTimerInterrupt>:
10003e8e:	7139                	addi	sp,sp,-64
10003e90:	de06                	sw	ra,60(sp)
10003e92:	dc22                	sw	s0,56(sp)
10003e94:	da4a                	sw	s2,52(sp)
10003e96:	d84e                	sw	s3,48(sp)
10003e98:	d652                	sw	s4,44(sp)
10003e9a:	d456                	sw	s5,40(sp)
10003e9c:	0080                	addi	s0,sp,64
10003e9e:	800017b7          	lui	a5,0x80001
10003ea2:	0791                	addi	a5,a5,4 # 80001004 <__sstack+0x6ffc1004>
10003ea4:	fcf42e23          	sw	a5,-36(s0)
10003ea8:	800017b7          	lui	a5,0x80001
10003eac:	fcf42c23          	sw	a5,-40(s0)
10003eb0:	f14027f3          	csrr	a5,mhartid
10003eb4:	fcf42623          	sw	a5,-52(s0)
10003eb8:	fcc42783          	lw	a5,-52(s0)
10003ebc:	078e                	slli	a5,a5,0x3
10003ebe:	883e                	mv	a6,a5
10003ec0:	4881                	li	a7,0
10003ec2:	80001f37          	lui	t5,0x80001
10003ec6:	0f21                	addi	t5,t5,8 # 80001008 <__sstack+0x6ffc1008>
10003ec8:	4f81                	li	t6,0
10003eca:	01e80733          	add	a4,a6,t5
10003ece:	82ba                	mv	t0,a4
10003ed0:	0102b2b3          	sltu	t0,t0,a6
10003ed4:	01f887b3          	add	a5,a7,t6
10003ed8:	00f28833          	add	a6,t0,a5
10003edc:	87c2                	mv	a5,a6
10003ede:	87ba                	mv	a5,a4
10003ee0:	873e                	mv	a4,a5
10003ee2:	1001f7b7          	lui	a5,0x1001f
10003ee6:	d6e7a423          	sw	a4,-664(a5) # 1001ed68 <pullMachineTimerCompareRegister>

10003eea <.L2>:
10003eea:	fdc42783          	lw	a5,-36(s0)
10003eee:	439c                	lw	a5,0(a5)
10003ef0:	fcf42a23          	sw	a5,-44(s0)
10003ef4:	fd842783          	lw	a5,-40(s0)
10003ef8:	439c                	lw	a5,0(a5)
10003efa:	fcf42823          	sw	a5,-48(s0)
10003efe:	fdc42783          	lw	a5,-36(s0)
10003f02:	439c                	lw	a5,0(a5)
10003f04:	fd442703          	lw	a4,-44(s0)
10003f08:	fef711e3          	bne	a4,a5,10003eea <.L2>
10003f0c:	fd442783          	lw	a5,-44(s0)
10003f10:	8a3e                	mv	s4,a5
10003f12:	4a81                	li	s5,0
10003f14:	1001f7b7          	lui	a5,0x1001f
10003f18:	d747a023          	sw	s4,-672(a5) # 1001ed60 <ullNextTime>
10003f1c:	d757a223          	sw	s5,-668(a5)
10003f20:	1001f7b7          	lui	a5,0x1001f
10003f24:	d607a703          	lw	a4,-672(a5) # 1001ed60 <ullNextTime>
10003f28:	d647a783          	lw	a5,-668(a5)
10003f2c:	00071993          	slli	s3,a4,0x0
10003f30:	4901                	li	s2,0
10003f32:	1001f7b7          	lui	a5,0x1001f
10003f36:	d727a023          	sw	s2,-672(a5) # 1001ed60 <ullNextTime>
10003f3a:	d737a223          	sw	s3,-668(a5)
10003f3e:	fd042783          	lw	a5,-48(s0)
10003f42:	833e                	mv	t1,a5
10003f44:	4381                	li	t2,0
10003f46:	1001f7b7          	lui	a5,0x1001f
10003f4a:	d607a703          	lw	a4,-672(a5) # 1001ed60 <ullNextTime>
10003f4e:	d647a783          	lw	a5,-668(a5)
10003f52:	00e36e33          	or	t3,t1,a4
10003f56:	00f3eeb3          	or	t4,t2,a5
10003f5a:	1001f7b7          	lui	a5,0x1001f
10003f5e:	d7c7a023          	sw	t3,-672(a5) # 1001ed60 <ullNextTime>
10003f62:	d7d7a223          	sw	t4,-668(a5)
10003f66:	6789                	lui	a5,0x2
10003f68:	71078793          	addi	a5,a5,1808 # 2710 <.Lline_table_start0+0xc4>
10003f6c:	853e                	mv	a0,a5
10003f6e:	4581                	li	a1,0
10003f70:	1001f7b7          	lui	a5,0x1001f
10003f74:	d607a803          	lw	a6,-672(a5) # 1001ed60 <ullNextTime>
10003f78:	d647a883          	lw	a7,-668(a5)
10003f7c:	01050733          	add	a4,a0,a6
10003f80:	833a                	mv	t1,a4
10003f82:	00a33333          	sltu	t1,t1,a0
10003f86:	011587b3          	add	a5,a1,a7
10003f8a:	00f305b3          	add	a1,t1,a5
10003f8e:	87ae                	mv	a5,a1
10003f90:	1001f5b7          	lui	a1,0x1001f
10003f94:	d6e5a023          	sw	a4,-672(a1) # 1001ed60 <ullNextTime>
10003f98:	d6f5a223          	sw	a5,-668(a1)
10003f9c:	1001f7b7          	lui	a5,0x1001f
10003fa0:	d687a583          	lw	a1,-664(a5) # 1001ed68 <pullMachineTimerCompareRegister>
10003fa4:	1001f7b7          	lui	a5,0x1001f
10003fa8:	d607a703          	lw	a4,-672(a5) # 1001ed60 <ullNextTime>
10003fac:	d647a783          	lw	a5,-668(a5)
10003fb0:	c198                	sw	a4,0(a1)
10003fb2:	c1dc                	sw	a5,4(a1)
10003fb4:	6789                	lui	a5,0x2
10003fb6:	71078793          	addi	a5,a5,1808 # 2710 <.Lline_table_start0+0xc4>
10003fba:	863e                	mv	a2,a5
10003fbc:	4681                	li	a3,0
10003fbe:	1001f7b7          	lui	a5,0x1001f
10003fc2:	d607a503          	lw	a0,-672(a5) # 1001ed60 <ullNextTime>
10003fc6:	d647a583          	lw	a1,-668(a5)
10003fca:	00a60733          	add	a4,a2,a0
10003fce:	883a                	mv	a6,a4
10003fd0:	00c83833          	sltu	a6,a6,a2
10003fd4:	00b687b3          	add	a5,a3,a1
10003fd8:	00f806b3          	add	a3,a6,a5
10003fdc:	87b6                	mv	a5,a3
10003fde:	1001f6b7          	lui	a3,0x1001f
10003fe2:	d6e6a023          	sw	a4,-672(a3) # 1001ed60 <ullNextTime>
10003fe6:	d6f6a223          	sw	a5,-668(a3)
10003fea:	0001                	nop
10003fec:	50f2                	lw	ra,60(sp)
10003fee:	5462                	lw	s0,56(sp)
10003ff0:	5952                	lw	s2,52(sp)
10003ff2:	59c2                	lw	s3,48(sp)
10003ff4:	5a32                	lw	s4,44(sp)
10003ff6:	5aa2                	lw	s5,40(sp)
10003ff8:	6121                	addi	sp,sp,64
10003ffa:	8082                	ret

10003ffc <xPortStartScheduler>:
10003ffc:	1141                	addi	sp,sp,-16
10003ffe:	c606                	sw	ra,12(sp)
10004000:	c422                	sw	s0,8(sp)
10004002:	0800                	addi	s0,sp,16
10004004:	3569                	jal	10003e8e <vPortSetupTimerInterrupt>
10004006:	6785                	lui	a5,0x1
10004008:	88078793          	addi	a5,a5,-1920 # 880 <.Lline_table_start0+0x119>
1000400c:	3047a073          	csrs	mie,a5
10004010:	2899                	jal	10004066 <xPortStartFirstTask>
10004012:	4781                	li	a5,0
10004014:	853e                	mv	a0,a5
10004016:	40b2                	lw	ra,12(sp)
10004018:	4422                	lw	s0,8(sp)
1000401a:	0141                	addi	sp,sp,16
1000401c:	8082                	ret

1000401e <pxPortInitialiseStack>:
1000401e:	1571                	addi	a0,a0,-4
10004020:	00052023          	sw	zero,0(a0)
10004024:	fa850513          	addi	a0,a0,-88
10004028:	c110                	sw	a2,0(a0)
1000402a:	1521                	addi	a0,a0,-24
1000402c:	0001b297          	auipc	t0,0x1b
10004030:	d402a283          	lw	t0,-704(t0) # 1001ed6c <xTaskReturnAddress>
10004034:	00552023          	sw	t0,0(a0)
10004038:	4281                	li	t0,0

1000403a <chip_specific_stack_frame>:
1000403a:	00028763          	beqz	t0,10004048 <.L1^B1>
1000403e:	1571                	addi	a0,a0,-4
10004040:	00052023          	sw	zero,0(a0)
10004044:	12fd                	addi	t0,t0,-1
10004046:	bfd5                	j	1000403a <chip_specific_stack_frame>

10004048 <.L1^B1>:
10004048:	300022f3          	csrr	t0,mstatus
1000404c:	ff72f293          	andi	t0,t0,-9
10004050:	18800313          	li	t1,392
10004054:	0312                	slli	t1,t1,0x4
10004056:	0062e2b3          	or	t0,t0,t1
1000405a:	1571                	addi	a0,a0,-4
1000405c:	00552023          	sw	t0,0(a0)
10004060:	1571                	addi	a0,a0,-4
10004062:	c10c                	sw	a1,0(a0)
10004064:	8082                	ret

10004066 <xPortStartFirstTask>:
10004066:	0000b117          	auipc	sp,0xb
1000406a:	fbe12103          	lw	sp,-66(sp) # 1000f024 <pxCurrentTCB>
1000406e:	4102                	lw	sp,0(sp)
10004070:	4082                	lw	ra,0(sp)
10004072:	4292                	lw	t0,4(sp)
10004074:	02a1                	addi	t0,t0,8
10004076:	30029073          	csrw	mstatus,t0
1000407a:	43d2                	lw	t2,20(sp)
1000407c:	4462                	lw	s0,24(sp)
1000407e:	44f2                	lw	s1,28(sp)
10004080:	5502                	lw	a0,32(sp)
10004082:	5592                	lw	a1,36(sp)
10004084:	5622                	lw	a2,40(sp)
10004086:	56b2                	lw	a3,44(sp)
10004088:	5742                	lw	a4,48(sp)
1000408a:	57d2                	lw	a5,52(sp)
1000408c:	5862                	lw	a6,56(sp)
1000408e:	58f2                	lw	a7,60(sp)
10004090:	4906                	lw	s2,64(sp)
10004092:	4996                	lw	s3,68(sp)
10004094:	4a26                	lw	s4,72(sp)
10004096:	4ab6                	lw	s5,76(sp)
10004098:	4b46                	lw	s6,80(sp)
1000409a:	4bd6                	lw	s7,84(sp)
1000409c:	4c66                	lw	s8,88(sp)
1000409e:	4cf6                	lw	s9,92(sp)
100040a0:	5d06                	lw	s10,96(sp)
100040a2:	5d96                	lw	s11,100(sp)
100040a4:	5e26                	lw	t3,104(sp)
100040a6:	5eb6                	lw	t4,108(sp)
100040a8:	5f46                	lw	t5,112(sp)
100040aa:	5fd6                	lw	t6,116(sp)
100040ac:	52e6                	lw	t0,120(sp)
100040ae:	0000b317          	auipc	t1,0xb
100040b2:	f5632303          	lw	t1,-170(t1) # 1000f004 <pxCriticalNesting>
100040b6:	00532023          	sw	t0,0(t1)
100040ba:	42b2                	lw	t0,12(sp)
100040bc:	4342                	lw	t1,16(sp)
100040be:	07c10113          	addi	sp,sp,124
100040c2:	8082                	ret

100040c4 <freertos_risc_v_application_exception_handler>:
100040c4:	342022f3          	csrr	t0,mcause
100040c8:	34102373          	csrr	t1,mepc
100040cc:	300023f3          	csrr	t2,mstatus
100040d0:	a001                	j	100040d0 <freertos_risc_v_application_exception_handler+0xc>

100040d2 <freertos_risc_v_application_interrupt_handler>:
100040d2:	342022f3          	csrr	t0,mcause
100040d6:	34102373          	csrr	t1,mepc
100040da:	300023f3          	csrr	t2,mstatus
100040de:	a001                	j	100040de <freertos_risc_v_application_interrupt_handler+0xc>

100040e0 <vListInitialise>:
100040e0:	1101                	addi	sp,sp,-32
100040e2:	ce06                	sw	ra,28(sp)
100040e4:	cc22                	sw	s0,24(sp)
100040e6:	1000                	addi	s0,sp,32
100040e8:	fea42623          	sw	a0,-20(s0)
100040ec:	fec42783          	lw	a5,-20(s0)
100040f0:	00878713          	addi	a4,a5,8
100040f4:	fec42783          	lw	a5,-20(s0)
100040f8:	c3d8                	sw	a4,4(a5)
100040fa:	fec42783          	lw	a5,-20(s0)
100040fe:	577d                	li	a4,-1
10004100:	c798                	sw	a4,8(a5)
10004102:	fec42783          	lw	a5,-20(s0)
10004106:	00878713          	addi	a4,a5,8
1000410a:	fec42783          	lw	a5,-20(s0)
1000410e:	c7d8                	sw	a4,12(a5)
10004110:	fec42783          	lw	a5,-20(s0)
10004114:	00878713          	addi	a4,a5,8
10004118:	fec42783          	lw	a5,-20(s0)
1000411c:	cb98                	sw	a4,16(a5)
1000411e:	fec42783          	lw	a5,-20(s0)
10004122:	0007a023          	sw	zero,0(a5)
10004126:	0001                	nop
10004128:	40f2                	lw	ra,28(sp)
1000412a:	4462                	lw	s0,24(sp)
1000412c:	6105                	addi	sp,sp,32
1000412e:	8082                	ret

10004130 <vListInitialiseItem>:
10004130:	1101                	addi	sp,sp,-32
10004132:	ce06                	sw	ra,28(sp)
10004134:	cc22                	sw	s0,24(sp)
10004136:	1000                	addi	s0,sp,32
10004138:	fea42623          	sw	a0,-20(s0)
1000413c:	fec42783          	lw	a5,-20(s0)
10004140:	0007a823          	sw	zero,16(a5)
10004144:	0001                	nop
10004146:	40f2                	lw	ra,28(sp)
10004148:	4462                	lw	s0,24(sp)
1000414a:	6105                	addi	sp,sp,32
1000414c:	8082                	ret

1000414e <vListInsertEnd>:
1000414e:	7179                	addi	sp,sp,-48
10004150:	d606                	sw	ra,44(sp)
10004152:	d422                	sw	s0,40(sp)
10004154:	1800                	addi	s0,sp,48
10004156:	fca42e23          	sw	a0,-36(s0)
1000415a:	fcb42c23          	sw	a1,-40(s0)
1000415e:	fdc42783          	lw	a5,-36(s0)
10004162:	43dc                	lw	a5,4(a5)
10004164:	fef42623          	sw	a5,-20(s0)
10004168:	fd842783          	lw	a5,-40(s0)
1000416c:	fec42703          	lw	a4,-20(s0)
10004170:	c3d8                	sw	a4,4(a5)
10004172:	fec42783          	lw	a5,-20(s0)
10004176:	4798                	lw	a4,8(a5)
10004178:	fd842783          	lw	a5,-40(s0)
1000417c:	c798                	sw	a4,8(a5)
1000417e:	fec42783          	lw	a5,-20(s0)
10004182:	479c                	lw	a5,8(a5)
10004184:	fd842703          	lw	a4,-40(s0)
10004188:	c3d8                	sw	a4,4(a5)
1000418a:	fec42783          	lw	a5,-20(s0)
1000418e:	fd842703          	lw	a4,-40(s0)
10004192:	c798                	sw	a4,8(a5)
10004194:	fd842783          	lw	a5,-40(s0)
10004198:	fdc42703          	lw	a4,-36(s0)
1000419c:	cb98                	sw	a4,16(a5)
1000419e:	fdc42783          	lw	a5,-36(s0)
100041a2:	439c                	lw	a5,0(a5)
100041a4:	00178713          	addi	a4,a5,1
100041a8:	fdc42783          	lw	a5,-36(s0)
100041ac:	c398                	sw	a4,0(a5)
100041ae:	0001                	nop
100041b0:	50b2                	lw	ra,44(sp)
100041b2:	5422                	lw	s0,40(sp)
100041b4:	6145                	addi	sp,sp,48
100041b6:	8082                	ret

100041b8 <vListInsert>:
100041b8:	7179                	addi	sp,sp,-48
100041ba:	d606                	sw	ra,44(sp)
100041bc:	d422                	sw	s0,40(sp)
100041be:	1800                	addi	s0,sp,48
100041c0:	fca42e23          	sw	a0,-36(s0)
100041c4:	fcb42c23          	sw	a1,-40(s0)
100041c8:	fd842783          	lw	a5,-40(s0)
100041cc:	439c                	lw	a5,0(a5)
100041ce:	fef42423          	sw	a5,-24(s0)
100041d2:	fe842703          	lw	a4,-24(s0)
100041d6:	57fd                	li	a5,-1
100041d8:	00f71863          	bne	a4,a5,100041e8 <.L5>
100041dc:	fdc42783          	lw	a5,-36(s0)
100041e0:	4b9c                	lw	a5,16(a5)
100041e2:	fef42623          	sw	a5,-20(s0)
100041e6:	a025                	j	1000420e <.L6>

100041e8 <.L5>:
100041e8:	fdc42783          	lw	a5,-36(s0)
100041ec:	07a1                	addi	a5,a5,8
100041ee:	fef42623          	sw	a5,-20(s0)
100041f2:	a031                	j	100041fe <.L7>

100041f4 <.L8>:
100041f4:	fec42783          	lw	a5,-20(s0)
100041f8:	43dc                	lw	a5,4(a5)
100041fa:	fef42623          	sw	a5,-20(s0)

100041fe <.L7>:
100041fe:	fec42783          	lw	a5,-20(s0)
10004202:	43dc                	lw	a5,4(a5)
10004204:	439c                	lw	a5,0(a5)
10004206:	fe842703          	lw	a4,-24(s0)
1000420a:	fef775e3          	bgeu	a4,a5,100041f4 <.L8>

1000420e <.L6>:
1000420e:	fec42783          	lw	a5,-20(s0)
10004212:	43d8                	lw	a4,4(a5)
10004214:	fd842783          	lw	a5,-40(s0)
10004218:	c3d8                	sw	a4,4(a5)
1000421a:	fd842783          	lw	a5,-40(s0)
1000421e:	43dc                	lw	a5,4(a5)
10004220:	fd842703          	lw	a4,-40(s0)
10004224:	c798                	sw	a4,8(a5)
10004226:	fd842783          	lw	a5,-40(s0)
1000422a:	fec42703          	lw	a4,-20(s0)
1000422e:	c798                	sw	a4,8(a5)
10004230:	fec42783          	lw	a5,-20(s0)
10004234:	fd842703          	lw	a4,-40(s0)
10004238:	c3d8                	sw	a4,4(a5)
1000423a:	fd842783          	lw	a5,-40(s0)
1000423e:	fdc42703          	lw	a4,-36(s0)
10004242:	cb98                	sw	a4,16(a5)
10004244:	fdc42783          	lw	a5,-36(s0)
10004248:	439c                	lw	a5,0(a5)
1000424a:	00178713          	addi	a4,a5,1
1000424e:	fdc42783          	lw	a5,-36(s0)
10004252:	c398                	sw	a4,0(a5)
10004254:	0001                	nop
10004256:	50b2                	lw	ra,44(sp)
10004258:	5422                	lw	s0,40(sp)
1000425a:	6145                	addi	sp,sp,48
1000425c:	8082                	ret

1000425e <uxListRemove>:
1000425e:	7179                	addi	sp,sp,-48
10004260:	d606                	sw	ra,44(sp)
10004262:	d422                	sw	s0,40(sp)
10004264:	1800                	addi	s0,sp,48
10004266:	fca42e23          	sw	a0,-36(s0)
1000426a:	fdc42783          	lw	a5,-36(s0)
1000426e:	4b9c                	lw	a5,16(a5)
10004270:	fef42623          	sw	a5,-20(s0)
10004274:	fdc42783          	lw	a5,-36(s0)
10004278:	43dc                	lw	a5,4(a5)
1000427a:	fdc42703          	lw	a4,-36(s0)
1000427e:	4718                	lw	a4,8(a4)
10004280:	c798                	sw	a4,8(a5)
10004282:	fdc42783          	lw	a5,-36(s0)
10004286:	479c                	lw	a5,8(a5)
10004288:	fdc42703          	lw	a4,-36(s0)
1000428c:	4358                	lw	a4,4(a4)
1000428e:	c3d8                	sw	a4,4(a5)
10004290:	fec42783          	lw	a5,-20(s0)
10004294:	43dc                	lw	a5,4(a5)
10004296:	fdc42703          	lw	a4,-36(s0)
1000429a:	00f71863          	bne	a4,a5,100042aa <.L10>
1000429e:	fdc42783          	lw	a5,-36(s0)
100042a2:	4798                	lw	a4,8(a5)
100042a4:	fec42783          	lw	a5,-20(s0)
100042a8:	c3d8                	sw	a4,4(a5)

100042aa <.L10>:
100042aa:	fdc42783          	lw	a5,-36(s0)
100042ae:	0007a823          	sw	zero,16(a5)
100042b2:	fec42783          	lw	a5,-20(s0)
100042b6:	439c                	lw	a5,0(a5)
100042b8:	fff78713          	addi	a4,a5,-1
100042bc:	fec42783          	lw	a5,-20(s0)
100042c0:	c398                	sw	a4,0(a5)
100042c2:	fec42783          	lw	a5,-20(s0)
100042c6:	439c                	lw	a5,0(a5)
100042c8:	853e                	mv	a0,a5
100042ca:	50b2                	lw	ra,44(sp)
100042cc:	5422                	lw	s0,40(sp)
100042ce:	6145                	addi	sp,sp,48
100042d0:	8082                	ret

100042d2 <xTimerCreateTimerTask>:
100042d2:	1101                	addi	sp,sp,-32
100042d4:	ce06                	sw	ra,28(sp)
100042d6:	cc22                	sw	s0,24(sp)
100042d8:	1000                	addi	s0,sp,32
100042da:	fe042623          	sw	zero,-20(s0)
100042de:	2ba9                	jal	10004838 <prvCheckForValidListAndQueue>
100042e0:	1001f7b7          	lui	a5,0x1001f
100042e4:	da07a783          	lw	a5,-608(a5) # 1001eda0 <xTimerQueue>
100042e8:	c78d                	beqz	a5,10004312 <.L2>
100042ea:	1001f7b7          	lui	a5,0x1001f
100042ee:	da478793          	addi	a5,a5,-604 # 1001eda4 <xTimerTaskHandle>
100042f2:	4719                	li	a4,6
100042f4:	4681                	li	a3,0
100042f6:	06e00613          	li	a2,110
100042fa:	1000c5b7          	lui	a1,0x1000c
100042fe:	d6458593          	addi	a1,a1,-668 # 1000bd64 <.LC0>
10004302:	10004537          	lui	a0,0x10004
10004306:	3f050513          	addi	a0,a0,1008 # 100043f0 <prvTimerTask>
1000430a:	d3dfd0ef          	jal	10002046 <xTaskCreate>
1000430e:	fea42623          	sw	a0,-20(s0)

10004312 <.L2>:
10004312:	fec42783          	lw	a5,-20(s0)
10004316:	853e                	mv	a0,a5
10004318:	40f2                	lw	ra,28(sp)
1000431a:	4462                	lw	s0,24(sp)
1000431c:	6105                	addi	sp,sp,32
1000431e:	8082                	ret

10004320 <prvReloadTimer>:
10004320:	1101                	addi	sp,sp,-32
10004322:	ce06                	sw	ra,28(sp)
10004324:	cc22                	sw	s0,24(sp)
10004326:	1000                	addi	s0,sp,32
10004328:	fea42623          	sw	a0,-20(s0)
1000432c:	feb42423          	sw	a1,-24(s0)
10004330:	fec42223          	sw	a2,-28(s0)
10004334:	a839                	j	10004352 <.L38>

10004336 <.L39>:
10004336:	fec42783          	lw	a5,-20(s0)
1000433a:	4f9c                	lw	a5,24(a5)
1000433c:	fe842703          	lw	a4,-24(s0)
10004340:	97ba                	add	a5,a5,a4
10004342:	fef42423          	sw	a5,-24(s0)
10004346:	fec42783          	lw	a5,-20(s0)
1000434a:	539c                	lw	a5,32(a5)
1000434c:	fec42503          	lw	a0,-20(s0)
10004350:	9782                	jalr	a5

10004352 <.L38>:
10004352:	fec42783          	lw	a5,-20(s0)
10004356:	4f98                	lw	a4,24(a5)
10004358:	fe842783          	lw	a5,-24(s0)
1000435c:	97ba                	add	a5,a5,a4
1000435e:	fe842683          	lw	a3,-24(s0)
10004362:	fe442603          	lw	a2,-28(s0)
10004366:	85be                	mv	a1,a5
10004368:	fec42503          	lw	a0,-20(s0)
1000436c:	2ac5                	jal	1000455c <prvInsertTimerInActiveList>
1000436e:	87aa                	mv	a5,a0
10004370:	f3f9                	bnez	a5,10004336 <.L39>
10004372:	0001                	nop
10004374:	0001                	nop
10004376:	40f2                	lw	ra,28(sp)
10004378:	4462                	lw	s0,24(sp)
1000437a:	6105                	addi	sp,sp,32
1000437c:	8082                	ret

1000437e <prvProcessExpiredTimer>:
1000437e:	7179                	addi	sp,sp,-48
10004380:	d606                	sw	ra,44(sp)
10004382:	d422                	sw	s0,40(sp)
10004384:	1800                	addi	s0,sp,48
10004386:	fca42e23          	sw	a0,-36(s0)
1000438a:	fcb42c23          	sw	a1,-40(s0)
1000438e:	1001f7b7          	lui	a5,0x1001f
10004392:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
10004396:	47dc                	lw	a5,12(a5)
10004398:	47dc                	lw	a5,12(a5)
1000439a:	fef42623          	sw	a5,-20(s0)
1000439e:	fec42783          	lw	a5,-20(s0)
100043a2:	0791                	addi	a5,a5,4
100043a4:	853e                	mv	a0,a5
100043a6:	3d65                	jal	1000425e <uxListRemove>
100043a8:	fec42783          	lw	a5,-20(s0)
100043ac:	0287c783          	lbu	a5,40(a5)
100043b0:	8b91                	andi	a5,a5,4
100043b2:	cb89                	beqz	a5,100043c4 <.L41>
100043b4:	fd842603          	lw	a2,-40(s0)
100043b8:	fdc42583          	lw	a1,-36(s0)
100043bc:	fec42503          	lw	a0,-20(s0)
100043c0:	3785                	jal	10004320 <prvReloadTimer>
100043c2:	a821                	j	100043da <.L42>

100043c4 <.L41>:
100043c4:	fec42783          	lw	a5,-20(s0)
100043c8:	0287c783          	lbu	a5,40(a5)
100043cc:	9bf9                	andi	a5,a5,-2
100043ce:	0ff7f713          	zext.b	a4,a5
100043d2:	fec42783          	lw	a5,-20(s0)
100043d6:	02e78423          	sb	a4,40(a5)

100043da <.L42>:
100043da:	fec42783          	lw	a5,-20(s0)
100043de:	539c                	lw	a5,32(a5)
100043e0:	fec42503          	lw	a0,-20(s0)
100043e4:	9782                	jalr	a5
100043e6:	0001                	nop
100043e8:	50b2                	lw	ra,44(sp)
100043ea:	5422                	lw	s0,40(sp)
100043ec:	6145                	addi	sp,sp,48
100043ee:	8082                	ret

100043f0 <prvTimerTask>:
100043f0:	7179                	addi	sp,sp,-48
100043f2:	d606                	sw	ra,44(sp)
100043f4:	d422                	sw	s0,40(sp)
100043f6:	1800                	addi	s0,sp,48
100043f8:	fca42e23          	sw	a0,-36(s0)

100043fc <.L44>:
100043fc:	fe840793          	addi	a5,s0,-24
10004400:	853e                	mv	a0,a5
10004402:	2865                	jal	100044ba <prvGetNextExpireTime>
10004404:	fea42623          	sw	a0,-20(s0)
10004408:	fe842783          	lw	a5,-24(s0)
1000440c:	85be                	mv	a1,a5
1000440e:	fec42503          	lw	a0,-20(s0)
10004412:	2021                	jal	1000441a <prvProcessTimerOrBlockTask>
10004414:	2ae5                	jal	1000460c <prvProcessReceivedCommands>
10004416:	0001                	nop
10004418:	b7d5                	j	100043fc <.L44>

1000441a <prvProcessTimerOrBlockTask>:
1000441a:	7179                	addi	sp,sp,-48
1000441c:	d606                	sw	ra,44(sp)
1000441e:	d422                	sw	s0,40(sp)
10004420:	1800                	addi	s0,sp,48
10004422:	fca42e23          	sw	a0,-36(s0)
10004426:	fcb42c23          	sw	a1,-40(s0)
1000442a:	bacfe0ef          	jal	100027d6 <vTaskSuspendAll>
1000442e:	fe840793          	addi	a5,s0,-24
10004432:	853e                	mv	a0,a5
10004434:	28d9                	jal	1000450a <prvSampleTimeNow>
10004436:	fea42623          	sw	a0,-20(s0)
1000443a:	fe842783          	lw	a5,-24(s0)
1000443e:	e7bd                	bnez	a5,100044ac <.L46>
10004440:	fd842783          	lw	a5,-40(s0)
10004444:	ef99                	bnez	a5,10004462 <.L47>
10004446:	fdc42703          	lw	a4,-36(s0)
1000444a:	fec42783          	lw	a5,-20(s0)
1000444e:	00e7ea63          	bltu	a5,a4,10004462 <.L47>
10004452:	baafe0ef          	jal	100027fc <xTaskResumeAll>
10004456:	fec42583          	lw	a1,-20(s0)
1000445a:	fdc42503          	lw	a0,-36(s0)
1000445e:	3705                	jal	1000437e <prvProcessExpiredTimer>
10004460:	a881                	j	100044b0 <.L53>

10004462 <.L47>:
10004462:	fd842783          	lw	a5,-40(s0)
10004466:	cf81                	beqz	a5,1000447e <.L49>
10004468:	1001f7b7          	lui	a5,0x1001f
1000446c:	d9c7a783          	lw	a5,-612(a5) # 1001ed9c <pxOverflowTimerList>
10004470:	439c                	lw	a5,0(a5)
10004472:	e399                	bnez	a5,10004478 <.L50>
10004474:	4785                	li	a5,1
10004476:	a011                	j	1000447a <.L51>

10004478 <.L50>:
10004478:	4781                	li	a5,0

1000447a <.L51>:
1000447a:	fcf42c23          	sw	a5,-40(s0)

1000447e <.L49>:
1000447e:	1001f7b7          	lui	a5,0x1001f
10004482:	da07a683          	lw	a3,-608(a5) # 1001eda0 <xTimerQueue>
10004486:	fdc42703          	lw	a4,-36(s0)
1000448a:	fec42783          	lw	a5,-20(s0)
1000448e:	40f707b3          	sub	a5,a4,a5
10004492:	fd842603          	lw	a2,-40(s0)
10004496:	85be                	mv	a1,a5
10004498:	8536                	mv	a0,a3
1000449a:	355000ef          	jal	10004fee <vQueueWaitForMessageRestricted>
1000449e:	b5efe0ef          	jal	100027fc <xTaskResumeAll>
100044a2:	87aa                	mv	a5,a0
100044a4:	e791                	bnez	a5,100044b0 <.L53>
100044a6:	00000073          	ecall
100044aa:	a019                	j	100044b0 <.L53>

100044ac <.L46>:
100044ac:	b50fe0ef          	jal	100027fc <xTaskResumeAll>

100044b0 <.L53>:
100044b0:	0001                	nop
100044b2:	50b2                	lw	ra,44(sp)
100044b4:	5422                	lw	s0,40(sp)
100044b6:	6145                	addi	sp,sp,48
100044b8:	8082                	ret

100044ba <prvGetNextExpireTime>:
100044ba:	7179                	addi	sp,sp,-48
100044bc:	d606                	sw	ra,44(sp)
100044be:	d422                	sw	s0,40(sp)
100044c0:	1800                	addi	s0,sp,48
100044c2:	fca42e23          	sw	a0,-36(s0)
100044c6:	1001f7b7          	lui	a5,0x1001f
100044ca:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
100044ce:	439c                	lw	a5,0(a5)
100044d0:	e399                	bnez	a5,100044d6 <.L55>
100044d2:	4785                	li	a5,1
100044d4:	a011                	j	100044d8 <.L56>

100044d6 <.L55>:
100044d6:	4781                	li	a5,0

100044d8 <.L56>:
100044d8:	fdc42703          	lw	a4,-36(s0)
100044dc:	c31c                	sw	a5,0(a4)
100044de:	fdc42783          	lw	a5,-36(s0)
100044e2:	439c                	lw	a5,0(a5)
100044e4:	eb91                	bnez	a5,100044f8 <.L57>
100044e6:	1001f7b7          	lui	a5,0x1001f
100044ea:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
100044ee:	47dc                	lw	a5,12(a5)
100044f0:	439c                	lw	a5,0(a5)
100044f2:	fef42623          	sw	a5,-20(s0)
100044f6:	a019                	j	100044fc <.L58>

100044f8 <.L57>:
100044f8:	fe042623          	sw	zero,-20(s0)

100044fc <.L58>:
100044fc:	fec42783          	lw	a5,-20(s0)
10004500:	853e                	mv	a0,a5
10004502:	50b2                	lw	ra,44(sp)
10004504:	5422                	lw	s0,40(sp)
10004506:	6145                	addi	sp,sp,48
10004508:	8082                	ret

1000450a <prvSampleTimeNow>:
1000450a:	7179                	addi	sp,sp,-48
1000450c:	d606                	sw	ra,44(sp)
1000450e:	d422                	sw	s0,40(sp)
10004510:	1800                	addi	s0,sp,48
10004512:	fca42e23          	sw	a0,-36(s0)
10004516:	da2fe0ef          	jal	10002ab8 <xTaskGetTickCount>
1000451a:	fea42623          	sw	a0,-20(s0)
1000451e:	1001f7b7          	lui	a5,0x1001f
10004522:	da87a783          	lw	a5,-600(a5) # 1001eda8 <xLastTime.0>
10004526:	fec42703          	lw	a4,-20(s0)
1000452a:	00f77863          	bgeu	a4,a5,1000453a <.L61>
1000452e:	246d                	jal	100047d8 <prvSwitchTimerLists>
10004530:	fdc42783          	lw	a5,-36(s0)
10004534:	4705                	li	a4,1
10004536:	c398                	sw	a4,0(a5)
10004538:	a029                	j	10004542 <.L62>

1000453a <.L61>:
1000453a:	fdc42783          	lw	a5,-36(s0)
1000453e:	0007a023          	sw	zero,0(a5)

10004542 <.L62>:
10004542:	1001f7b7          	lui	a5,0x1001f
10004546:	fec42703          	lw	a4,-20(s0)
1000454a:	dae7a423          	sw	a4,-600(a5) # 1001eda8 <xLastTime.0>
1000454e:	fec42783          	lw	a5,-20(s0)
10004552:	853e                	mv	a0,a5
10004554:	50b2                	lw	ra,44(sp)
10004556:	5422                	lw	s0,40(sp)
10004558:	6145                	addi	sp,sp,48
1000455a:	8082                	ret

1000455c <prvInsertTimerInActiveList>:
1000455c:	7179                	addi	sp,sp,-48
1000455e:	d606                	sw	ra,44(sp)
10004560:	d422                	sw	s0,40(sp)
10004562:	1800                	addi	s0,sp,48
10004564:	fca42e23          	sw	a0,-36(s0)
10004568:	fcb42c23          	sw	a1,-40(s0)
1000456c:	fcc42a23          	sw	a2,-44(s0)
10004570:	fcd42823          	sw	a3,-48(s0)
10004574:	fe042623          	sw	zero,-20(s0)
10004578:	fdc42783          	lw	a5,-36(s0)
1000457c:	fd842703          	lw	a4,-40(s0)
10004580:	c3d8                	sw	a4,4(a5)
10004582:	fdc42783          	lw	a5,-36(s0)
10004586:	fdc42703          	lw	a4,-36(s0)
1000458a:	cb98                	sw	a4,16(a5)
1000458c:	fd842703          	lw	a4,-40(s0)
10004590:	fd442783          	lw	a5,-44(s0)
10004594:	02e7eb63          	bltu	a5,a4,100045ca <.L65>
10004598:	fd442703          	lw	a4,-44(s0)
1000459c:	fd042783          	lw	a5,-48(s0)
100045a0:	8f1d                	sub	a4,a4,a5
100045a2:	fdc42783          	lw	a5,-36(s0)
100045a6:	4f9c                	lw	a5,24(a5)
100045a8:	00f76663          	bltu	a4,a5,100045b4 <.L66>
100045ac:	4785                	li	a5,1
100045ae:	fef42623          	sw	a5,-20(s0)
100045b2:	a0b1                	j	100045fe <.L67>

100045b4 <.L66>:
100045b4:	1001f7b7          	lui	a5,0x1001f
100045b8:	d9c7a703          	lw	a4,-612(a5) # 1001ed9c <pxOverflowTimerList>
100045bc:	fdc42783          	lw	a5,-36(s0)
100045c0:	0791                	addi	a5,a5,4
100045c2:	85be                	mv	a1,a5
100045c4:	853a                	mv	a0,a4
100045c6:	3ecd                	jal	100041b8 <vListInsert>
100045c8:	a81d                	j	100045fe <.L67>

100045ca <.L65>:
100045ca:	fd442703          	lw	a4,-44(s0)
100045ce:	fd042783          	lw	a5,-48(s0)
100045d2:	00f77c63          	bgeu	a4,a5,100045ea <.L68>
100045d6:	fd842703          	lw	a4,-40(s0)
100045da:	fd042783          	lw	a5,-48(s0)
100045de:	00f76663          	bltu	a4,a5,100045ea <.L68>
100045e2:	4785                	li	a5,1
100045e4:	fef42623          	sw	a5,-20(s0)
100045e8:	a819                	j	100045fe <.L67>

100045ea <.L68>:
100045ea:	1001f7b7          	lui	a5,0x1001f
100045ee:	d987a703          	lw	a4,-616(a5) # 1001ed98 <pxCurrentTimerList>
100045f2:	fdc42783          	lw	a5,-36(s0)
100045f6:	0791                	addi	a5,a5,4
100045f8:	85be                	mv	a1,a5
100045fa:	853a                	mv	a0,a4
100045fc:	3e75                	jal	100041b8 <vListInsert>

100045fe <.L67>:
100045fe:	fec42783          	lw	a5,-20(s0)
10004602:	853e                	mv	a0,a5
10004604:	50b2                	lw	ra,44(sp)
10004606:	5422                	lw	s0,40(sp)
10004608:	6145                	addi	sp,sp,48
1000460a:	8082                	ret

1000460c <prvProcessReceivedCommands>:
1000460c:	7179                	addi	sp,sp,-48
1000460e:	d606                	sw	ra,44(sp)
10004610:	d422                	sw	s0,40(sp)
10004612:	1800                	addi	s0,sp,48
10004614:	fc042a23          	sw	zero,-44(s0)
10004618:	fc042c23          	sw	zero,-40(s0)
1000461c:	fc042e23          	sw	zero,-36(s0)
10004620:	fe042023          	sw	zero,-32(s0)
10004624:	a279                	j	100047b2 <.L71>

10004626 <.L87>:
10004626:	fd442783          	lw	a5,-44(s0)
1000462a:	0207d363          	bgez	a5,10004650 <.L72>

1000462e <.LBB2>:
1000462e:	fd440793          	addi	a5,s0,-44
10004632:	0791                	addi	a5,a5,4
10004634:	fef42623          	sw	a5,-20(s0)
10004638:	fec42783          	lw	a5,-20(s0)
1000463c:	439c                	lw	a5,0(a5)
1000463e:	fec42703          	lw	a4,-20(s0)
10004642:	4354                	lw	a3,4(a4)
10004644:	fec42703          	lw	a4,-20(s0)
10004648:	4718                	lw	a4,8(a4)
1000464a:	85ba                	mv	a1,a4
1000464c:	8536                	mv	a0,a3
1000464e:	9782                	jalr	a5

10004650 <.L72>:
10004650:	fd442783          	lw	a5,-44(s0)
10004654:	1407cf63          	bltz	a5,100047b2 <.L71>
10004658:	fdc42783          	lw	a5,-36(s0)
1000465c:	fef42423          	sw	a5,-24(s0)
10004660:	fe842783          	lw	a5,-24(s0)
10004664:	14078763          	beqz	a5,100047b2 <.L71>
10004668:	fe842783          	lw	a5,-24(s0)
1000466c:	4bdc                	lw	a5,20(a5)
1000466e:	c791                	beqz	a5,1000467a <.L74>
10004670:	fe842783          	lw	a5,-24(s0)
10004674:	0791                	addi	a5,a5,4
10004676:	853e                	mv	a0,a5
10004678:	36dd                	jal	1000425e <uxListRemove>

1000467a <.L74>:
1000467a:	fd040793          	addi	a5,s0,-48
1000467e:	853e                	mv	a0,a5
10004680:	3569                	jal	1000450a <prvSampleTimeNow>
10004682:	fea42223          	sw	a0,-28(s0)
10004686:	fd442783          	lw	a5,-44(s0)
1000468a:	4725                	li	a4,9
1000468c:	12f76063          	bltu	a4,a5,100047ac <.L88>
10004690:	00279713          	slli	a4,a5,0x2
10004694:	1000c7b7          	lui	a5,0x1000c
10004698:	d7478793          	addi	a5,a5,-652 # 1000bd74 <.L77>
1000469c:	97ba                	add	a5,a5,a4
1000469e:	439c                	lw	a5,0(a5)
100046a0:	8782                	jr	a5

100046a2 <.L79>:
100046a2:	fe842783          	lw	a5,-24(s0)
100046a6:	0287c783          	lbu	a5,40(a5)
100046aa:	0017e793          	ori	a5,a5,1
100046ae:	0ff7f713          	zext.b	a4,a5
100046b2:	fe842783          	lw	a5,-24(s0)
100046b6:	02e78423          	sb	a4,40(a5)
100046ba:	fd842703          	lw	a4,-40(s0)
100046be:	fe842783          	lw	a5,-24(s0)
100046c2:	4f9c                	lw	a5,24(a5)
100046c4:	97ba                	add	a5,a5,a4
100046c6:	fd842703          	lw	a4,-40(s0)
100046ca:	86ba                	mv	a3,a4
100046cc:	fe442603          	lw	a2,-28(s0)
100046d0:	85be                	mv	a1,a5
100046d2:	fe842503          	lw	a0,-24(s0)
100046d6:	3559                	jal	1000455c <prvInsertTimerInActiveList>
100046d8:	87aa                	mv	a5,a0
100046da:	cbf9                	beqz	a5,100047b0 <.L89>
100046dc:	fe842783          	lw	a5,-24(s0)
100046e0:	0287c783          	lbu	a5,40(a5)
100046e4:	8b91                	andi	a5,a5,4
100046e6:	cf91                	beqz	a5,10004702 <.L82>
100046e8:	fd842703          	lw	a4,-40(s0)
100046ec:	fe842783          	lw	a5,-24(s0)
100046f0:	4f9c                	lw	a5,24(a5)
100046f2:	97ba                	add	a5,a5,a4
100046f4:	fe442603          	lw	a2,-28(s0)
100046f8:	85be                	mv	a1,a5
100046fa:	fe842503          	lw	a0,-24(s0)
100046fe:	310d                	jal	10004320 <prvReloadTimer>
10004700:	a821                	j	10004718 <.L83>

10004702 <.L82>:
10004702:	fe842783          	lw	a5,-24(s0)
10004706:	0287c783          	lbu	a5,40(a5)
1000470a:	9bf9                	andi	a5,a5,-2
1000470c:	0ff7f713          	zext.b	a4,a5
10004710:	fe842783          	lw	a5,-24(s0)
10004714:	02e78423          	sb	a4,40(a5)

10004718 <.L83>:
10004718:	fe842783          	lw	a5,-24(s0)
1000471c:	539c                	lw	a5,32(a5)
1000471e:	fe842503          	lw	a0,-24(s0)
10004722:	9782                	jalr	a5
10004724:	a071                	j	100047b0 <.L89>

10004726 <.L78>:
10004726:	fe842783          	lw	a5,-24(s0)
1000472a:	0287c783          	lbu	a5,40(a5)
1000472e:	9bf9                	andi	a5,a5,-2
10004730:	0ff7f713          	zext.b	a4,a5
10004734:	fe842783          	lw	a5,-24(s0)
10004738:	02e78423          	sb	a4,40(a5)
1000473c:	a89d                	j	100047b2 <.L71>

1000473e <.L76>:
1000473e:	fe842783          	lw	a5,-24(s0)
10004742:	0287c783          	lbu	a5,40(a5)
10004746:	0017e793          	ori	a5,a5,1
1000474a:	0ff7f713          	zext.b	a4,a5
1000474e:	fe842783          	lw	a5,-24(s0)
10004752:	02e78423          	sb	a4,40(a5)
10004756:	fd842703          	lw	a4,-40(s0)
1000475a:	fe842783          	lw	a5,-24(s0)
1000475e:	cf98                	sw	a4,24(a5)
10004760:	fe842783          	lw	a5,-24(s0)
10004764:	4f98                	lw	a4,24(a5)
10004766:	fe442783          	lw	a5,-28(s0)
1000476a:	97ba                	add	a5,a5,a4
1000476c:	fe442683          	lw	a3,-28(s0)
10004770:	fe442603          	lw	a2,-28(s0)
10004774:	85be                	mv	a1,a5
10004776:	fe842503          	lw	a0,-24(s0)
1000477a:	33cd                	jal	1000455c <prvInsertTimerInActiveList>
1000477c:	a81d                	j	100047b2 <.L71>

1000477e <.L80>:
1000477e:	fe842783          	lw	a5,-24(s0)
10004782:	0287c783          	lbu	a5,40(a5)
10004786:	8b89                	andi	a5,a5,2
10004788:	e791                	bnez	a5,10004794 <.L85>
1000478a:	fe842503          	lw	a0,-24(s0)
1000478e:	c30ff0ef          	jal	10003bbe <vPortFree>
10004792:	a005                	j	100047b2 <.L71>

10004794 <.L85>:
10004794:	fe842783          	lw	a5,-24(s0)
10004798:	0287c783          	lbu	a5,40(a5)
1000479c:	9bf9                	andi	a5,a5,-2
1000479e:	0ff7f713          	zext.b	a4,a5
100047a2:	fe842783          	lw	a5,-24(s0)
100047a6:	02e78423          	sb	a4,40(a5)
100047aa:	a021                	j	100047b2 <.L71>

100047ac <.L88>:
100047ac:	0001                	nop
100047ae:	a011                	j	100047b2 <.L71>

100047b0 <.L89>:
100047b0:	0001                	nop

100047b2 <.L71>:
100047b2:	1001f7b7          	lui	a5,0x1001f
100047b6:	da07a783          	lw	a5,-608(a5) # 1001eda0 <xTimerQueue>
100047ba:	fd440713          	addi	a4,s0,-44
100047be:	4601                	li	a2,0
100047c0:	85ba                	mv	a1,a4
100047c2:	853e                	mv	a0,a5
100047c4:	2651                	jal	10004b48 <xQueueReceive>
100047c6:	87aa                	mv	a5,a0
100047c8:	e4079fe3          	bnez	a5,10004626 <.L87>
100047cc:	0001                	nop
100047ce:	0001                	nop
100047d0:	50b2                	lw	ra,44(sp)
100047d2:	5422                	lw	s0,40(sp)
100047d4:	6145                	addi	sp,sp,48
100047d6:	8082                	ret

100047d8 <prvSwitchTimerLists>:
100047d8:	1101                	addi	sp,sp,-32
100047da:	ce06                	sw	ra,28(sp)
100047dc:	cc22                	sw	s0,24(sp)
100047de:	1000                	addi	s0,sp,32
100047e0:	a829                	j	100047fa <.L91>

100047e2 <.L92>:
100047e2:	1001f7b7          	lui	a5,0x1001f
100047e6:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
100047ea:	47dc                	lw	a5,12(a5)
100047ec:	439c                	lw	a5,0(a5)
100047ee:	fef42423          	sw	a5,-24(s0)
100047f2:	55fd                	li	a1,-1
100047f4:	fe842503          	lw	a0,-24(s0)
100047f8:	3659                	jal	1000437e <prvProcessExpiredTimer>

100047fa <.L91>:
100047fa:	1001f7b7          	lui	a5,0x1001f
100047fe:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
10004802:	439c                	lw	a5,0(a5)
10004804:	fff9                	bnez	a5,100047e2 <.L92>
10004806:	1001f7b7          	lui	a5,0x1001f
1000480a:	d987a783          	lw	a5,-616(a5) # 1001ed98 <pxCurrentTimerList>
1000480e:	fef42623          	sw	a5,-20(s0)
10004812:	1001f7b7          	lui	a5,0x1001f
10004816:	d9c7a703          	lw	a4,-612(a5) # 1001ed9c <pxOverflowTimerList>
1000481a:	1001f7b7          	lui	a5,0x1001f
1000481e:	d8e7ac23          	sw	a4,-616(a5) # 1001ed98 <pxCurrentTimerList>
10004822:	1001f7b7          	lui	a5,0x1001f
10004826:	fec42703          	lw	a4,-20(s0)
1000482a:	d8e7ae23          	sw	a4,-612(a5) # 1001ed9c <pxOverflowTimerList>
1000482e:	0001                	nop
10004830:	40f2                	lw	ra,28(sp)
10004832:	4462                	lw	s0,24(sp)
10004834:	6105                	addi	sp,sp,32
10004836:	8082                	ret

10004838 <prvCheckForValidListAndQueue>:
10004838:	1141                	addi	sp,sp,-16
1000483a:	c606                	sw	ra,12(sp)
1000483c:	c422                	sw	s0,8(sp)
1000483e:	0800                	addi	s0,sp,16
10004840:	30047073          	csrci	mstatus,8
10004844:	1000f7b7          	lui	a5,0x1000f
10004848:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
1000484c:	00178713          	addi	a4,a5,1
10004850:	1000f7b7          	lui	a5,0x1000f
10004854:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004858:	1001f7b7          	lui	a5,0x1001f
1000485c:	da07a783          	lw	a5,-608(a5) # 1001eda0 <xTimerQueue>
10004860:	e3bd                	bnez	a5,100048c6 <.L94>
10004862:	1001f7b7          	lui	a5,0x1001f
10004866:	d7078513          	addi	a0,a5,-656 # 1001ed70 <xActiveTimerList1>
1000486a:	389d                	jal	100040e0 <vListInitialise>
1000486c:	1001f7b7          	lui	a5,0x1001f
10004870:	d8478513          	addi	a0,a5,-636 # 1001ed84 <xActiveTimerList2>
10004874:	30b5                	jal	100040e0 <vListInitialise>
10004876:	1001f7b7          	lui	a5,0x1001f
1000487a:	1001f737          	lui	a4,0x1001f
1000487e:	d7070713          	addi	a4,a4,-656 # 1001ed70 <xActiveTimerList1>
10004882:	d8e7ac23          	sw	a4,-616(a5) # 1001ed98 <pxCurrentTimerList>
10004886:	1001f7b7          	lui	a5,0x1001f
1000488a:	1001f737          	lui	a4,0x1001f
1000488e:	d8470713          	addi	a4,a4,-636 # 1001ed84 <xActiveTimerList2>
10004892:	d8e7ae23          	sw	a4,-612(a5) # 1001ed9c <pxOverflowTimerList>
10004896:	4601                	li	a2,0
10004898:	45c1                	li	a1,16
1000489a:	4519                	li	a0,6
1000489c:	2a51                	jal	10004a30 <xQueueGenericCreate>
1000489e:	872a                	mv	a4,a0
100048a0:	1001f7b7          	lui	a5,0x1001f
100048a4:	dae7a023          	sw	a4,-608(a5) # 1001eda0 <xTimerQueue>
100048a8:	1001f7b7          	lui	a5,0x1001f
100048ac:	da07a783          	lw	a5,-608(a5) # 1001eda0 <xTimerQueue>
100048b0:	cb99                	beqz	a5,100048c6 <.L94>
100048b2:	1001f7b7          	lui	a5,0x1001f
100048b6:	da07a703          	lw	a4,-608(a5) # 1001eda0 <xTimerQueue>
100048ba:	1000c7b7          	lui	a5,0x1000c
100048be:	d6c78593          	addi	a1,a5,-660 # 1000bd6c <.LC1>
100048c2:	853a                	mv	a0,a4
100048c4:	2d85                	jal	10004f34 <vQueueAddToRegistry>

100048c6 <.L94>:
100048c6:	1000f7b7          	lui	a5,0x1000f
100048ca:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100048ce:	fff78713          	addi	a4,a5,-1
100048d2:	1000f7b7          	lui	a5,0x1000f
100048d6:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
100048da:	1000f7b7          	lui	a5,0x1000f
100048de:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
100048e2:	e399                	bnez	a5,100048e8 <.L96>
100048e4:	30046073          	csrsi	mstatus,8

100048e8 <.L96>:
100048e8:	0001                	nop
100048ea:	40b2                	lw	ra,12(sp)
100048ec:	4422                	lw	s0,8(sp)
100048ee:	0141                	addi	sp,sp,16
100048f0:	8082                	ret

100048f2 <xQueueGenericReset>:
100048f2:	7179                	addi	sp,sp,-48
100048f4:	d606                	sw	ra,44(sp)
100048f6:	d422                	sw	s0,40(sp)
100048f8:	1800                	addi	s0,sp,48
100048fa:	fca42e23          	sw	a0,-36(s0)
100048fe:	fcb42c23          	sw	a1,-40(s0)
10004902:	4785                	li	a5,1
10004904:	fef42623          	sw	a5,-20(s0)
10004908:	fdc42783          	lw	a5,-36(s0)
1000490c:	fef42423          	sw	a5,-24(s0)
10004910:	fe842783          	lw	a5,-24(s0)
10004914:	10078563          	beqz	a5,10004a1e <.L2>
10004918:	fe842783          	lw	a5,-24(s0)
1000491c:	5fdc                	lw	a5,60(a5)
1000491e:	10078063          	beqz	a5,10004a1e <.L2>
10004922:	fe842783          	lw	a5,-24(s0)
10004926:	43b8                	lw	a4,64(a5)
10004928:	fe842783          	lw	a5,-24(s0)
1000492c:	5fdc                	lw	a5,60(a5)
1000492e:	4681                	li	a3,0
10004930:	02f737b3          	mulhu	a5,a4,a5
10004934:	c391                	beqz	a5,10004938 <.L3>
10004936:	4685                	li	a3,1

10004938 <.L3>:
10004938:	87b6                	mv	a5,a3
1000493a:	e3f5                	bnez	a5,10004a1e <.L2>
1000493c:	30047073          	csrci	mstatus,8
10004940:	1000f7b7          	lui	a5,0x1000f
10004944:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004948:	00178713          	addi	a4,a5,1
1000494c:	1000f7b7          	lui	a5,0x1000f
10004950:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004954:	fe842783          	lw	a5,-24(s0)
10004958:	4398                	lw	a4,0(a5)
1000495a:	fe842783          	lw	a5,-24(s0)
1000495e:	5fd4                	lw	a3,60(a5)
10004960:	fe842783          	lw	a5,-24(s0)
10004964:	43bc                	lw	a5,64(a5)
10004966:	02f687b3          	mul	a5,a3,a5
1000496a:	973e                	add	a4,a4,a5
1000496c:	fe842783          	lw	a5,-24(s0)
10004970:	c798                	sw	a4,8(a5)
10004972:	fe842783          	lw	a5,-24(s0)
10004976:	0207ac23          	sw	zero,56(a5)
1000497a:	fe842783          	lw	a5,-24(s0)
1000497e:	4398                	lw	a4,0(a5)
10004980:	fe842783          	lw	a5,-24(s0)
10004984:	c3d8                	sw	a4,4(a5)
10004986:	fe842783          	lw	a5,-24(s0)
1000498a:	4398                	lw	a4,0(a5)
1000498c:	fe842783          	lw	a5,-24(s0)
10004990:	5fdc                	lw	a5,60(a5)
10004992:	fff78693          	addi	a3,a5,-1
10004996:	fe842783          	lw	a5,-24(s0)
1000499a:	43bc                	lw	a5,64(a5)
1000499c:	02f687b3          	mul	a5,a3,a5
100049a0:	973e                	add	a4,a4,a5
100049a2:	fe842783          	lw	a5,-24(s0)
100049a6:	c7d8                	sw	a4,12(a5)
100049a8:	fe842783          	lw	a5,-24(s0)
100049ac:	577d                	li	a4,-1
100049ae:	04e78223          	sb	a4,68(a5)
100049b2:	fe842783          	lw	a5,-24(s0)
100049b6:	577d                	li	a4,-1
100049b8:	04e782a3          	sb	a4,69(a5)
100049bc:	fd842783          	lw	a5,-40(s0)
100049c0:	e385                	bnez	a5,100049e0 <.L5>
100049c2:	fe842783          	lw	a5,-24(s0)
100049c6:	4b9c                	lw	a5,16(a5)
100049c8:	cb8d                	beqz	a5,100049fa <.L6>
100049ca:	fe842783          	lw	a5,-24(s0)
100049ce:	07c1                	addi	a5,a5,16
100049d0:	853e                	mv	a0,a5
100049d2:	e74fe0ef          	jal	10003046 <xTaskRemoveFromEventList>
100049d6:	87aa                	mv	a5,a0
100049d8:	c38d                	beqz	a5,100049fa <.L6>
100049da:	00000073          	ecall
100049de:	a831                	j	100049fa <.L6>

100049e0 <.L5>:
100049e0:	fe842783          	lw	a5,-24(s0)
100049e4:	07c1                	addi	a5,a5,16
100049e6:	853e                	mv	a0,a5
100049e8:	ef8ff0ef          	jal	100040e0 <vListInitialise>
100049ec:	fe842783          	lw	a5,-24(s0)
100049f0:	02478793          	addi	a5,a5,36
100049f4:	853e                	mv	a0,a5
100049f6:	eeaff0ef          	jal	100040e0 <vListInitialise>

100049fa <.L6>:
100049fa:	1000f7b7          	lui	a5,0x1000f
100049fe:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004a02:	fff78713          	addi	a4,a5,-1
10004a06:	1000f7b7          	lui	a5,0x1000f
10004a0a:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004a0e:	1000f7b7          	lui	a5,0x1000f
10004a12:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004a16:	e791                	bnez	a5,10004a22 <.L8>
10004a18:	30046073          	csrsi	mstatus,8
10004a1c:	a019                	j	10004a22 <.L8>

10004a1e <.L2>:
10004a1e:	fe042623          	sw	zero,-20(s0)

10004a22 <.L8>:
10004a22:	fec42783          	lw	a5,-20(s0)
10004a26:	853e                	mv	a0,a5
10004a28:	50b2                	lw	ra,44(sp)
10004a2a:	5422                	lw	s0,40(sp)
10004a2c:	6145                	addi	sp,sp,48
10004a2e:	8082                	ret

10004a30 <xQueueGenericCreate>:
10004a30:	7179                	addi	sp,sp,-48
10004a32:	d606                	sw	ra,44(sp)
10004a34:	d422                	sw	s0,40(sp)
10004a36:	1800                	addi	s0,sp,48
10004a38:	fca42e23          	sw	a0,-36(s0)
10004a3c:	fcb42c23          	sw	a1,-40(s0)
10004a40:	87b2                	mv	a5,a2
10004a42:	fcf40ba3          	sb	a5,-41(s0)
10004a46:	fe042623          	sw	zero,-20(s0)
10004a4a:	fdc42783          	lw	a5,-36(s0)
10004a4e:	c3c1                	beqz	a5,10004ace <.L11>
10004a50:	4681                	li	a3,0
10004a52:	fd842703          	lw	a4,-40(s0)
10004a56:	fdc42783          	lw	a5,-36(s0)
10004a5a:	02f737b3          	mulhu	a5,a4,a5
10004a5e:	c391                	beqz	a5,10004a62 <.L12>
10004a60:	4685                	li	a3,1

10004a62 <.L12>:
10004a62:	87b6                	mv	a5,a3
10004a64:	e7ad                	bnez	a5,10004ace <.L11>
10004a66:	fdc42703          	lw	a4,-36(s0)
10004a6a:	fd842783          	lw	a5,-40(s0)
10004a6e:	02f70733          	mul	a4,a4,a5
10004a72:	faf00793          	li	a5,-81
10004a76:	04e7ec63          	bltu	a5,a4,10004ace <.L11>
10004a7a:	fdc42703          	lw	a4,-36(s0)
10004a7e:	fd842783          	lw	a5,-40(s0)
10004a82:	02f707b3          	mul	a5,a4,a5
10004a86:	fef42423          	sw	a5,-24(s0)
10004a8a:	fe842783          	lw	a5,-24(s0)
10004a8e:	05078793          	addi	a5,a5,80
10004a92:	853e                	mv	a0,a5
10004a94:	f35fe0ef          	jal	100039c8 <pvPortMalloc>
10004a98:	fea42623          	sw	a0,-20(s0)
10004a9c:	fec42783          	lw	a5,-20(s0)
10004aa0:	c79d                	beqz	a5,10004ace <.L11>
10004aa2:	fec42783          	lw	a5,-20(s0)
10004aa6:	fef42223          	sw	a5,-28(s0)
10004aaa:	fe442783          	lw	a5,-28(s0)
10004aae:	05078793          	addi	a5,a5,80
10004ab2:	fef42223          	sw	a5,-28(s0)
10004ab6:	fd744783          	lbu	a5,-41(s0)
10004aba:	fec42703          	lw	a4,-20(s0)
10004abe:	86be                	mv	a3,a5
10004ac0:	fe442603          	lw	a2,-28(s0)
10004ac4:	fd842583          	lw	a1,-40(s0)
10004ac8:	fdc42503          	lw	a0,-36(s0)
10004acc:	2801                	jal	10004adc <prvInitialiseNewQueue>

10004ace <.L11>:
10004ace:	fec42783          	lw	a5,-20(s0)
10004ad2:	853e                	mv	a0,a5
10004ad4:	50b2                	lw	ra,44(sp)
10004ad6:	5422                	lw	s0,40(sp)
10004ad8:	6145                	addi	sp,sp,48
10004ada:	8082                	ret

10004adc <prvInitialiseNewQueue>:
10004adc:	7179                	addi	sp,sp,-48
10004ade:	d606                	sw	ra,44(sp)
10004ae0:	d422                	sw	s0,40(sp)
10004ae2:	1800                	addi	s0,sp,48
10004ae4:	fea42623          	sw	a0,-20(s0)
10004ae8:	feb42423          	sw	a1,-24(s0)
10004aec:	fec42223          	sw	a2,-28(s0)
10004af0:	87b6                	mv	a5,a3
10004af2:	fce42e23          	sw	a4,-36(s0)
10004af6:	fef401a3          	sb	a5,-29(s0)
10004afa:	fe842783          	lw	a5,-24(s0)
10004afe:	e799                	bnez	a5,10004b0c <.L16>
10004b00:	fdc42783          	lw	a5,-36(s0)
10004b04:	fdc42703          	lw	a4,-36(s0)
10004b08:	c398                	sw	a4,0(a5)
10004b0a:	a031                	j	10004b16 <.L17>

10004b0c <.L16>:
10004b0c:	fdc42783          	lw	a5,-36(s0)
10004b10:	fe442703          	lw	a4,-28(s0)
10004b14:	c398                	sw	a4,0(a5)

10004b16 <.L17>:
10004b16:	fdc42783          	lw	a5,-36(s0)
10004b1a:	fec42703          	lw	a4,-20(s0)
10004b1e:	dfd8                	sw	a4,60(a5)
10004b20:	fdc42783          	lw	a5,-36(s0)
10004b24:	fe842703          	lw	a4,-24(s0)
10004b28:	c3b8                	sw	a4,64(a5)
10004b2a:	4585                	li	a1,1
10004b2c:	fdc42503          	lw	a0,-36(s0)
10004b30:	33c9                	jal	100048f2 <xQueueGenericReset>
10004b32:	fdc42783          	lw	a5,-36(s0)
10004b36:	fe344703          	lbu	a4,-29(s0)
10004b3a:	04e78623          	sb	a4,76(a5)
10004b3e:	0001                	nop
10004b40:	50b2                	lw	ra,44(sp)
10004b42:	5422                	lw	s0,40(sp)
10004b44:	6145                	addi	sp,sp,48
10004b46:	8082                	ret

10004b48 <xQueueReceive>:
10004b48:	7139                	addi	sp,sp,-64
10004b4a:	de06                	sw	ra,60(sp)
10004b4c:	dc22                	sw	s0,56(sp)
10004b4e:	0080                	addi	s0,sp,64
10004b50:	fca42623          	sw	a0,-52(s0)
10004b54:	fcb42423          	sw	a1,-56(s0)
10004b58:	fcc42223          	sw	a2,-60(s0)
10004b5c:	fe042623          	sw	zero,-20(s0)
10004b60:	fcc42783          	lw	a5,-52(s0)
10004b64:	fef42423          	sw	a5,-24(s0)

10004b68 <.L91>:
10004b68:	30047073          	csrci	mstatus,8
10004b6c:	1000f7b7          	lui	a5,0x1000f
10004b70:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004b74:	00178713          	addi	a4,a5,1
10004b78:	1000f7b7          	lui	a5,0x1000f
10004b7c:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>

10004b80 <.LBB7>:
10004b80:	fe842783          	lw	a5,-24(s0)
10004b84:	5f9c                	lw	a5,56(a5)
10004b86:	fef42223          	sw	a5,-28(s0)
10004b8a:	fe442783          	lw	a5,-28(s0)
10004b8e:	cfb1                	beqz	a5,10004bea <.L77>
10004b90:	fc842583          	lw	a1,-56(s0)
10004b94:	fe842503          	lw	a0,-24(s0)
10004b98:	224d                	jal	10004d3a <prvCopyDataFromQueue>
10004b9a:	fe442783          	lw	a5,-28(s0)
10004b9e:	fff78713          	addi	a4,a5,-1
10004ba2:	fe842783          	lw	a5,-24(s0)
10004ba6:	df98                	sw	a4,56(a5)
10004ba8:	fe842783          	lw	a5,-24(s0)
10004bac:	4b9c                	lw	a5,16(a5)
10004bae:	cb99                	beqz	a5,10004bc4 <.L78>
10004bb0:	fe842783          	lw	a5,-24(s0)
10004bb4:	07c1                	addi	a5,a5,16
10004bb6:	853e                	mv	a0,a5
10004bb8:	c8efe0ef          	jal	10003046 <xTaskRemoveFromEventList>
10004bbc:	87aa                	mv	a5,a0
10004bbe:	c399                	beqz	a5,10004bc4 <.L78>
10004bc0:	00000073          	ecall

10004bc4 <.L78>:
10004bc4:	1000f7b7          	lui	a5,0x1000f
10004bc8:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004bcc:	fff78713          	addi	a4,a5,-1
10004bd0:	1000f7b7          	lui	a5,0x1000f
10004bd4:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004bd8:	1000f7b7          	lui	a5,0x1000f
10004bdc:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004be0:	e399                	bnez	a5,10004be6 <.L79>
10004be2:	30046073          	csrsi	mstatus,8

10004be6 <.L79>:
10004be6:	4785                	li	a5,1
10004be8:	a2a1                	j	10004d30 <.L92>

10004bea <.L77>:
10004bea:	fc442783          	lw	a5,-60(s0)
10004bee:	e785                	bnez	a5,10004c16 <.L81>
10004bf0:	1000f7b7          	lui	a5,0x1000f
10004bf4:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004bf8:	fff78713          	addi	a4,a5,-1
10004bfc:	1000f7b7          	lui	a5,0x1000f
10004c00:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004c04:	1000f7b7          	lui	a5,0x1000f
10004c08:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004c0c:	e399                	bnez	a5,10004c12 <.L82>
10004c0e:	30046073          	csrsi	mstatus,8

10004c12 <.L82>:
10004c12:	4781                	li	a5,0
10004c14:	aa31                	j	10004d30 <.L92>

10004c16 <.L81>:
10004c16:	fec42783          	lw	a5,-20(s0)
10004c1a:	eb89                	bnez	a5,10004c2c <.L83>
10004c1c:	fdc40793          	addi	a5,s0,-36
10004c20:	853e                	mv	a0,a5
10004c22:	e60fe0ef          	jal	10003282 <vTaskInternalSetTimeOutState>
10004c26:	4785                	li	a5,1
10004c28:	fef42623          	sw	a5,-20(s0)

10004c2c <.L83>:
10004c2c:	1000f7b7          	lui	a5,0x1000f
10004c30:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004c34:	fff78713          	addi	a4,a5,-1
10004c38:	1000f7b7          	lui	a5,0x1000f
10004c3c:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004c40:	1000f7b7          	lui	a5,0x1000f
10004c44:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004c48:	e399                	bnez	a5,10004c4e <.L84>
10004c4a:	30046073          	csrsi	mstatus,8

10004c4e <.L84>:
10004c4e:	b89fd0ef          	jal	100027d6 <vTaskSuspendAll>
10004c52:	30047073          	csrci	mstatus,8
10004c56:	1000f7b7          	lui	a5,0x1000f
10004c5a:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004c5e:	00178713          	addi	a4,a5,1
10004c62:	1000f7b7          	lui	a5,0x1000f
10004c66:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004c6a:	fe842783          	lw	a5,-24(s0)
10004c6e:	0447c783          	lbu	a5,68(a5)
10004c72:	01879713          	slli	a4,a5,0x18
10004c76:	8761                	srai	a4,a4,0x18
10004c78:	57fd                	li	a5,-1
10004c7a:	00f71663          	bne	a4,a5,10004c86 <.L85>
10004c7e:	fe842783          	lw	a5,-24(s0)
10004c82:	04078223          	sb	zero,68(a5)

10004c86 <.L85>:
10004c86:	fe842783          	lw	a5,-24(s0)
10004c8a:	0457c783          	lbu	a5,69(a5)
10004c8e:	01879713          	slli	a4,a5,0x18
10004c92:	8761                	srai	a4,a4,0x18
10004c94:	57fd                	li	a5,-1
10004c96:	00f71663          	bne	a4,a5,10004ca2 <.L86>
10004c9a:	fe842783          	lw	a5,-24(s0)
10004c9e:	040782a3          	sb	zero,69(a5)

10004ca2 <.L86>:
10004ca2:	1000f7b7          	lui	a5,0x1000f
10004ca6:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004caa:	fff78713          	addi	a4,a5,-1
10004cae:	1000f7b7          	lui	a5,0x1000f
10004cb2:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004cb6:	1000f7b7          	lui	a5,0x1000f
10004cba:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004cbe:	e399                	bnez	a5,10004cc4 <.L87>
10004cc0:	30046073          	csrsi	mstatus,8

10004cc4 <.L87>:
10004cc4:	fc440713          	addi	a4,s0,-60
10004cc8:	fdc40793          	addi	a5,s0,-36
10004ccc:	85ba                	mv	a1,a4
10004cce:	853e                	mv	a0,a5
10004cd0:	de4fe0ef          	jal	100032b4 <xTaskCheckForTimeOut>
10004cd4:	87aa                	mv	a5,a0
10004cd6:	e3a9                	bnez	a5,10004d18 <.L88>
10004cd8:	fe842503          	lw	a0,-24(s0)
10004cdc:	2ac5                	jal	10004ecc <prvIsQueueEmpty>
10004cde:	87aa                	mv	a5,a0
10004ce0:	c795                	beqz	a5,10004d0c <.L89>
10004ce2:	fe842783          	lw	a5,-24(s0)
10004ce6:	02478793          	addi	a5,a5,36
10004cea:	fc442703          	lw	a4,-60(s0)
10004cee:	85ba                	mv	a1,a4
10004cf0:	853e                	mv	a0,a5
10004cf2:	a7cfe0ef          	jal	10002f6e <vTaskPlaceOnEventList>
10004cf6:	fe842503          	lw	a0,-24(s0)
10004cfa:	206d                	jal	10004da4 <prvUnlockQueue>
10004cfc:	b01fd0ef          	jal	100027fc <xTaskResumeAll>
10004d00:	87aa                	mv	a5,a0
10004d02:	e60793e3          	bnez	a5,10004b68 <.L91>
10004d06:	00000073          	ecall
10004d0a:	bdb9                	j	10004b68 <.L91>

10004d0c <.L89>:
10004d0c:	fe842503          	lw	a0,-24(s0)
10004d10:	2851                	jal	10004da4 <prvUnlockQueue>
10004d12:	aebfd0ef          	jal	100027fc <xTaskResumeAll>
10004d16:	bd89                	j	10004b68 <.L91>

10004d18 <.L88>:
10004d18:	fe842503          	lw	a0,-24(s0)
10004d1c:	2061                	jal	10004da4 <prvUnlockQueue>
10004d1e:	adffd0ef          	jal	100027fc <xTaskResumeAll>
10004d22:	fe842503          	lw	a0,-24(s0)
10004d26:	225d                	jal	10004ecc <prvIsQueueEmpty>
10004d28:	87aa                	mv	a5,a0
10004d2a:	e2078fe3          	beqz	a5,10004b68 <.L91>
10004d2e:	4781                	li	a5,0

10004d30 <.L92>:
10004d30:	853e                	mv	a0,a5
10004d32:	50f2                	lw	ra,60(sp)
10004d34:	5462                	lw	s0,56(sp)
10004d36:	6121                	addi	sp,sp,64
10004d38:	8082                	ret

10004d3a <prvCopyDataFromQueue>:
10004d3a:	1101                	addi	sp,sp,-32
10004d3c:	ce06                	sw	ra,28(sp)
10004d3e:	cc22                	sw	s0,24(sp)
10004d40:	1000                	addi	s0,sp,32
10004d42:	fea42623          	sw	a0,-20(s0)
10004d46:	feb42423          	sw	a1,-24(s0)
10004d4a:	fec42783          	lw	a5,-20(s0)
10004d4e:	43bc                	lw	a5,64(a5)
10004d50:	c7a9                	beqz	a5,10004d9a <.L171>
10004d52:	fec42783          	lw	a5,-20(s0)
10004d56:	47d8                	lw	a4,12(a5)
10004d58:	fec42783          	lw	a5,-20(s0)
10004d5c:	43bc                	lw	a5,64(a5)
10004d5e:	973e                	add	a4,a4,a5
10004d60:	fec42783          	lw	a5,-20(s0)
10004d64:	c7d8                	sw	a4,12(a5)
10004d66:	fec42783          	lw	a5,-20(s0)
10004d6a:	47d8                	lw	a4,12(a5)
10004d6c:	fec42783          	lw	a5,-20(s0)
10004d70:	479c                	lw	a5,8(a5)
10004d72:	00f76863          	bltu	a4,a5,10004d82 <.L170>
10004d76:	fec42783          	lw	a5,-20(s0)
10004d7a:	4398                	lw	a4,0(a5)
10004d7c:	fec42783          	lw	a5,-20(s0)
10004d80:	c7d8                	sw	a4,12(a5)

10004d82 <.L170>:
10004d82:	fec42783          	lw	a5,-20(s0)
10004d86:	47d8                	lw	a4,12(a5)
10004d88:	fec42783          	lw	a5,-20(s0)
10004d8c:	43bc                	lw	a5,64(a5)
10004d8e:	863e                	mv	a2,a5
10004d90:	85ba                	mv	a1,a4
10004d92:	fe842503          	lw	a0,-24(s0)
10004d96:	663050ef          	jal	1000abf8 <memcpy>

10004d9a <.L171>:
10004d9a:	0001                	nop
10004d9c:	40f2                	lw	ra,28(sp)
10004d9e:	4462                	lw	s0,24(sp)
10004da0:	6105                	addi	sp,sp,32
10004da2:	8082                	ret

10004da4 <prvUnlockQueue>:
10004da4:	7179                	addi	sp,sp,-48
10004da6:	d606                	sw	ra,44(sp)
10004da8:	d422                	sw	s0,40(sp)
10004daa:	1800                	addi	s0,sp,48
10004dac:	fca42e23          	sw	a0,-36(s0)
10004db0:	30047073          	csrci	mstatus,8
10004db4:	1000f7b7          	lui	a5,0x1000f
10004db8:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004dbc:	00178713          	addi	a4,a5,1
10004dc0:	1000f7b7          	lui	a5,0x1000f
10004dc4:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>

10004dc8 <.LBB14>:
10004dc8:	fdc42783          	lw	a5,-36(s0)
10004dcc:	0457c783          	lbu	a5,69(a5)
10004dd0:	fef407a3          	sb	a5,-17(s0)
10004dd4:	a03d                	j	10004e02 <.L173>

10004dd6 <.L177>:
10004dd6:	fdc42783          	lw	a5,-36(s0)
10004dda:	53dc                	lw	a5,36(a5)
10004ddc:	cb85                	beqz	a5,10004e0c <.L185>
10004dde:	fdc42783          	lw	a5,-36(s0)
10004de2:	02478793          	addi	a5,a5,36
10004de6:	853e                	mv	a0,a5
10004de8:	a5efe0ef          	jal	10003046 <xTaskRemoveFromEventList>
10004dec:	87aa                	mv	a5,a0
10004dee:	c399                	beqz	a5,10004df4 <.L175>
10004df0:	dd8fe0ef          	jal	100033c8 <vTaskMissedYield>

10004df4 <.L175>:
10004df4:	fef44783          	lbu	a5,-17(s0)
10004df8:	17fd                	addi	a5,a5,-1
10004dfa:	0ff7f793          	zext.b	a5,a5
10004dfe:	fef407a3          	sb	a5,-17(s0)

10004e02 <.L173>:
10004e02:	fef40783          	lb	a5,-17(s0)
10004e06:	fcf048e3          	bgtz	a5,10004dd6 <.L177>
10004e0a:	a011                	j	10004e0e <.L176>

10004e0c <.L185>:
10004e0c:	0001                	nop

10004e0e <.L176>:
10004e0e:	fdc42783          	lw	a5,-36(s0)
10004e12:	577d                	li	a4,-1
10004e14:	04e782a3          	sb	a4,69(a5)

10004e18 <.LBE14>:
10004e18:	1000f7b7          	lui	a5,0x1000f
10004e1c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004e20:	fff78713          	addi	a4,a5,-1
10004e24:	1000f7b7          	lui	a5,0x1000f
10004e28:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004e2c:	1000f7b7          	lui	a5,0x1000f
10004e30:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004e34:	e399                	bnez	a5,10004e3a <.L178>
10004e36:	30046073          	csrsi	mstatus,8

10004e3a <.L178>:
10004e3a:	30047073          	csrci	mstatus,8
10004e3e:	1000f7b7          	lui	a5,0x1000f
10004e42:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004e46:	00178713          	addi	a4,a5,1
10004e4a:	1000f7b7          	lui	a5,0x1000f
10004e4e:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>

10004e52 <.LBB15>:
10004e52:	fdc42783          	lw	a5,-36(s0)
10004e56:	0447c783          	lbu	a5,68(a5)
10004e5a:	fef40723          	sb	a5,-18(s0)
10004e5e:	a035                	j	10004e8a <.L179>

10004e60 <.L183>:
10004e60:	fdc42783          	lw	a5,-36(s0)
10004e64:	4b9c                	lw	a5,16(a5)
10004e66:	c79d                	beqz	a5,10004e94 <.L186>
10004e68:	fdc42783          	lw	a5,-36(s0)
10004e6c:	07c1                	addi	a5,a5,16
10004e6e:	853e                	mv	a0,a5
10004e70:	9d6fe0ef          	jal	10003046 <xTaskRemoveFromEventList>
10004e74:	87aa                	mv	a5,a0
10004e76:	c399                	beqz	a5,10004e7c <.L181>
10004e78:	d50fe0ef          	jal	100033c8 <vTaskMissedYield>

10004e7c <.L181>:
10004e7c:	fee44783          	lbu	a5,-18(s0)
10004e80:	17fd                	addi	a5,a5,-1
10004e82:	0ff7f793          	zext.b	a5,a5
10004e86:	fef40723          	sb	a5,-18(s0)

10004e8a <.L179>:
10004e8a:	fee40783          	lb	a5,-18(s0)
10004e8e:	fcf049e3          	bgtz	a5,10004e60 <.L183>
10004e92:	a011                	j	10004e96 <.L182>

10004e94 <.L186>:
10004e94:	0001                	nop

10004e96 <.L182>:
10004e96:	fdc42783          	lw	a5,-36(s0)
10004e9a:	577d                	li	a4,-1
10004e9c:	04e78223          	sb	a4,68(a5)

10004ea0 <.LBE15>:
10004ea0:	1000f7b7          	lui	a5,0x1000f
10004ea4:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004ea8:	fff78713          	addi	a4,a5,-1
10004eac:	1000f7b7          	lui	a5,0x1000f
10004eb0:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004eb4:	1000f7b7          	lui	a5,0x1000f
10004eb8:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004ebc:	e399                	bnez	a5,10004ec2 <.L187>
10004ebe:	30046073          	csrsi	mstatus,8

10004ec2 <.L187>:
10004ec2:	0001                	nop
10004ec4:	50b2                	lw	ra,44(sp)
10004ec6:	5422                	lw	s0,40(sp)
10004ec8:	6145                	addi	sp,sp,48
10004eca:	8082                	ret

10004ecc <prvIsQueueEmpty>:
10004ecc:	7179                	addi	sp,sp,-48
10004ece:	d606                	sw	ra,44(sp)
10004ed0:	d422                	sw	s0,40(sp)
10004ed2:	1800                	addi	s0,sp,48
10004ed4:	fca42e23          	sw	a0,-36(s0)
10004ed8:	30047073          	csrci	mstatus,8
10004edc:	1000f7b7          	lui	a5,0x1000f
10004ee0:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004ee4:	00178713          	addi	a4,a5,1
10004ee8:	1000f7b7          	lui	a5,0x1000f
10004eec:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004ef0:	fdc42783          	lw	a5,-36(s0)
10004ef4:	5f9c                	lw	a5,56(a5)
10004ef6:	e789                	bnez	a5,10004f00 <.L189>
10004ef8:	4785                	li	a5,1
10004efa:	fef42623          	sw	a5,-20(s0)
10004efe:	a019                	j	10004f04 <.L190>

10004f00 <.L189>:
10004f00:	fe042623          	sw	zero,-20(s0)

10004f04 <.L190>:
10004f04:	1000f7b7          	lui	a5,0x1000f
10004f08:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004f0c:	fff78713          	addi	a4,a5,-1
10004f10:	1000f7b7          	lui	a5,0x1000f
10004f14:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10004f18:	1000f7b7          	lui	a5,0x1000f
10004f1c:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10004f20:	e399                	bnez	a5,10004f26 <.L191>
10004f22:	30046073          	csrsi	mstatus,8

10004f26 <.L191>:
10004f26:	fec42783          	lw	a5,-20(s0)
10004f2a:	853e                	mv	a0,a5
10004f2c:	50b2                	lw	ra,44(sp)
10004f2e:	5422                	lw	s0,40(sp)
10004f30:	6145                	addi	sp,sp,48
10004f32:	8082                	ret

10004f34 <vQueueAddToRegistry>:
10004f34:	7179                	addi	sp,sp,-48
10004f36:	d606                	sw	ra,44(sp)
10004f38:	d422                	sw	s0,40(sp)
10004f3a:	1800                	addi	s0,sp,48
10004f3c:	fca42e23          	sw	a0,-36(s0)
10004f40:	fcb42c23          	sw	a1,-40(s0)
10004f44:	fe042423          	sw	zero,-24(s0)
10004f48:	fd842783          	lw	a5,-40(s0)
10004f4c:	cfbd                	beqz	a5,10004fca <.L229>
10004f4e:	fe042623          	sw	zero,-20(s0)
10004f52:	a0bd                	j	10004fc0 <.L230>

10004f54 <.L233>:
10004f54:	1001f7b7          	lui	a5,0x1001f
10004f58:	dac78713          	addi	a4,a5,-596 # 1001edac <xQueueRegistry>
10004f5c:	fec42783          	lw	a5,-20(s0)
10004f60:	078e                	slli	a5,a5,0x3
10004f62:	97ba                	add	a5,a5,a4
10004f64:	43dc                	lw	a5,4(a5)
10004f66:	fdc42703          	lw	a4,-36(s0)
10004f6a:	00f71e63          	bne	a4,a5,10004f86 <.L231>
10004f6e:	fec42783          	lw	a5,-20(s0)
10004f72:	00379713          	slli	a4,a5,0x3
10004f76:	1001f7b7          	lui	a5,0x1001f
10004f7a:	dac78793          	addi	a5,a5,-596 # 1001edac <xQueueRegistry>
10004f7e:	97ba                	add	a5,a5,a4
10004f80:	fef42423          	sw	a5,-24(s0)
10004f84:	a099                	j	10004fca <.L229>

10004f86 <.L231>:
10004f86:	fe842783          	lw	a5,-24(s0)
10004f8a:	e795                	bnez	a5,10004fb6 <.L232>
10004f8c:	1001f7b7          	lui	a5,0x1001f
10004f90:	dac78713          	addi	a4,a5,-596 # 1001edac <xQueueRegistry>
10004f94:	fec42783          	lw	a5,-20(s0)
10004f98:	078e                	slli	a5,a5,0x3
10004f9a:	97ba                	add	a5,a5,a4
10004f9c:	439c                	lw	a5,0(a5)
10004f9e:	ef81                	bnez	a5,10004fb6 <.L232>
10004fa0:	fec42783          	lw	a5,-20(s0)
10004fa4:	00379713          	slli	a4,a5,0x3
10004fa8:	1001f7b7          	lui	a5,0x1001f
10004fac:	dac78793          	addi	a5,a5,-596 # 1001edac <xQueueRegistry>
10004fb0:	97ba                	add	a5,a5,a4
10004fb2:	fef42423          	sw	a5,-24(s0)

10004fb6 <.L232>:
10004fb6:	fec42783          	lw	a5,-20(s0)
10004fba:	0785                	addi	a5,a5,1
10004fbc:	fef42623          	sw	a5,-20(s0)

10004fc0 <.L230>:
10004fc0:	fec42703          	lw	a4,-20(s0)
10004fc4:	479d                	li	a5,7
10004fc6:	f8e7f7e3          	bgeu	a5,a4,10004f54 <.L233>

10004fca <.L229>:
10004fca:	fe842783          	lw	a5,-24(s0)
10004fce:	cb99                	beqz	a5,10004fe4 <.L235>
10004fd0:	fe842783          	lw	a5,-24(s0)
10004fd4:	fd842703          	lw	a4,-40(s0)
10004fd8:	c398                	sw	a4,0(a5)
10004fda:	fe842783          	lw	a5,-24(s0)
10004fde:	fdc42703          	lw	a4,-36(s0)
10004fe2:	c3d8                	sw	a4,4(a5)

10004fe4 <.L235>:
10004fe4:	0001                	nop
10004fe6:	50b2                	lw	ra,44(sp)
10004fe8:	5422                	lw	s0,40(sp)
10004fea:	6145                	addi	sp,sp,48
10004fec:	8082                	ret

10004fee <vQueueWaitForMessageRestricted>:
10004fee:	7179                	addi	sp,sp,-48
10004ff0:	d606                	sw	ra,44(sp)
10004ff2:	d422                	sw	s0,40(sp)
10004ff4:	1800                	addi	s0,sp,48
10004ff6:	fca42e23          	sw	a0,-36(s0)
10004ffa:	fcb42c23          	sw	a1,-40(s0)
10004ffe:	fcc42a23          	sw	a2,-44(s0)
10005002:	fdc42783          	lw	a5,-36(s0)
10005006:	fef42623          	sw	a5,-20(s0)
1000500a:	30047073          	csrci	mstatus,8
1000500e:	1000f7b7          	lui	a5,0x1000f
10005012:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10005016:	00178713          	addi	a4,a5,1
1000501a:	1000f7b7          	lui	a5,0x1000f
1000501e:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
10005022:	fec42783          	lw	a5,-20(s0)
10005026:	0447c783          	lbu	a5,68(a5)
1000502a:	01879713          	slli	a4,a5,0x18
1000502e:	8761                	srai	a4,a4,0x18
10005030:	57fd                	li	a5,-1
10005032:	00f71663          	bne	a4,a5,1000503e <.L248>
10005036:	fec42783          	lw	a5,-20(s0)
1000503a:	04078223          	sb	zero,68(a5)

1000503e <.L248>:
1000503e:	fec42783          	lw	a5,-20(s0)
10005042:	0457c783          	lbu	a5,69(a5)
10005046:	01879713          	slli	a4,a5,0x18
1000504a:	8761                	srai	a4,a4,0x18
1000504c:	57fd                	li	a5,-1
1000504e:	00f71663          	bne	a4,a5,1000505a <.L249>
10005052:	fec42783          	lw	a5,-20(s0)
10005056:	040782a3          	sb	zero,69(a5)

1000505a <.L249>:
1000505a:	1000f7b7          	lui	a5,0x1000f
1000505e:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10005062:	fff78713          	addi	a4,a5,-1
10005066:	1000f7b7          	lui	a5,0x1000f
1000506a:	00e7a023          	sw	a4,0(a5) # 1000f000 <xCriticalNesting>
1000506e:	1000f7b7          	lui	a5,0x1000f
10005072:	0007a783          	lw	a5,0(a5) # 1000f000 <xCriticalNesting>
10005076:	e399                	bnez	a5,1000507c <.L250>
10005078:	30046073          	csrsi	mstatus,8

1000507c <.L250>:
1000507c:	fec42783          	lw	a5,-20(s0)
10005080:	5f9c                	lw	a5,56(a5)
10005082:	ef81                	bnez	a5,1000509a <.L251>
10005084:	fec42783          	lw	a5,-20(s0)
10005088:	02478793          	addi	a5,a5,36
1000508c:	fd442603          	lw	a2,-44(s0)
10005090:	fd842583          	lw	a1,-40(s0)
10005094:	853e                	mv	a0,a5
10005096:	f11fd0ef          	jal	10002fa6 <vTaskPlaceOnEventListRestricted>

1000509a <.L251>:
1000509a:	fec42503          	lw	a0,-20(s0)
1000509e:	3319                	jal	10004da4 <prvUnlockQueue>
100050a0:	0001                	nop
100050a2:	50b2                	lw	ra,44(sp)
100050a4:	5422                	lw	s0,40(sp)
100050a6:	6145                	addi	sp,sp,48
100050a8:	8082                	ret

100050aa <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
100050aa:	1101                	addi	sp,sp,-32
100050ac:	ce06                	sw	ra,28(sp)
100050ae:	c42e                	sw	a1,8(sp)
100050b0:	c62a                	sw	a0,12(sp)
100050b2:	ca2a                	sw	a0,20(sp)
100050b4:	cc2e                	sw	a1,24(sp)
100050b6:	0145c503          	lbu	a0,20(a1)
100050ba:	8941                	andi	a0,a0,16
100050bc:	e909                	bnez	a0,100050ce <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
100050be:	a009                	j	100050c0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
100050c0:	4522                	lw	a0,8(sp)
100050c2:	01454503          	lbu	a0,20(a0)
100050c6:	02057513          	andi	a0,a0,32
100050ca:	c919                	beqz	a0,100050e0 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
100050cc:	a01d                	j	100050f2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
100050ce:	45a2                	lw	a1,8(sp)
100050d0:	4532                	lw	a0,12(sp)
100050d2:	00005097          	auipc	ra,0x5
100050d6:	652080e7          	jalr	1618(ra) # 1000a724 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
100050da:	00a109a3          	sb	a0,19(sp)
100050de:	a025                	j	10005106 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
100050e0:	45a2                	lw	a1,8(sp)
100050e2:	4532                	lw	a0,12(sp)
100050e4:	00005097          	auipc	ra,0x5
100050e8:	70c080e7          	jalr	1804(ra) # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
100050ec:	00a109a3          	sb	a0,19(sp)
100050f0:	a811                	j	10005104 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
100050f2:	45a2                	lw	a1,8(sp)
100050f4:	4532                	lw	a0,12(sp)
100050f6:	00005097          	auipc	ra,0x5
100050fa:	694080e7          	jalr	1684(ra) # 1000a78a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
100050fe:	00a109a3          	sb	a0,19(sp)
10005102:	a009                	j	10005104 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005104:	a009                	j	10005106 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005106:	01314503          	lbu	a0,19(sp)
1000510a:	40f2                	lw	ra,28(sp)
1000510c:	6105                	addi	sp,sp,32
1000510e:	8082                	ret

10005110 <core::slice::<impl [T]>::get>:
10005110:	1101                	addi	sp,sp,-32
10005112:	ce06                	sw	ra,28(sp)
10005114:	c632                	sw	a2,12(sp)
10005116:	862e                	mv	a2,a1
10005118:	85aa                	mv	a1,a0
1000511a:	4532                	lw	a0,12(sp)
1000511c:	c82e                	sw	a1,16(sp)
1000511e:	ca32                	sw	a2,20(sp)
10005120:	cc2a                	sw	a0,24(sp)
10005122:	00000097          	auipc	ra,0x0
10005126:	3bc080e7          	jalr	956(ra) # 100054de <<usize as core::slice::index::SliceIndex<[T]>>::get>
1000512a:	40f2                	lw	ra,28(sp)
1000512c:	6105                	addi	sp,sp,32
1000512e:	8082                	ret

10005130 <core::slice::<impl [T]>::get>:
10005130:	1101                	addi	sp,sp,-32
10005132:	ce06                	sw	ra,28(sp)
10005134:	c632                	sw	a2,12(sp)
10005136:	862e                	mv	a2,a1
10005138:	85aa                	mv	a1,a0
1000513a:	4532                	lw	a0,12(sp)
1000513c:	c82e                	sw	a1,16(sp)
1000513e:	ca32                	sw	a2,20(sp)
10005140:	cc2a                	sw	a0,24(sp)
10005142:	00000097          	auipc	ra,0x0
10005146:	372080e7          	jalr	882(ra) # 100054b4 <<usize as core::slice::index::SliceIndex<[T]>>::get>
1000514a:	40f2                	lw	ra,28(sp)
1000514c:	6105                	addi	sp,sp,32
1000514e:	8082                	ret

10005150 <riscv::bits::bf_extract>:
10005150:	1101                	addi	sp,sp,-32
10005152:	c232                	sw	a2,4(sp)
10005154:	c42e                	sw	a1,8(sp)
10005156:	c62a                	sw	a0,12(sp)
10005158:	c82a                	sw	a0,16(sp)
1000515a:	ca2e                	sw	a1,20(sp)
1000515c:	cc32                	sw	a2,24(sp)
1000515e:	457d                	li	a0,31
10005160:	00c56c63          	bltu	a0,a2,10005178 <riscv::bits::bf_extract+0x28>
10005164:	a009                	j	10005166 <riscv::bits::bf_extract+0x16>
10005166:	4592                	lw	a1,4(sp)
10005168:	4505                	li	a0,1
1000516a:	00b51533          	sll	a0,a0,a1
1000516e:	fff50593          	addi	a1,a0,-1
10005172:	c02e                	sw	a1,0(sp)
10005174:	c115                	beqz	a0,10005198 <riscv::bits::bf_extract+0x48>
10005176:	a809                	j	10005188 <riscv::bits::bf_extract+0x38>
10005178:	1000c537          	lui	a0,0x1000c
1000517c:	e4c50513          	addi	a0,a0,-436 # 1000be4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.3>
10005180:	00005097          	auipc	ra,0x5
10005184:	538080e7          	jalr	1336(ra) # 1000a6b8 <core::panicking::panic_const::panic_const_shl_overflow>
10005188:	4522                	lw	a0,8(sp)
1000518a:	4582                	lw	a1,0(sp)
1000518c:	ce2e                	sw	a1,28(sp)
1000518e:	02000593          	li	a1,32
10005192:	00b56b63          	bltu	a0,a1,100051a8 <riscv::bits::bf_extract+0x58>
10005196:	a00d                	j	100051b8 <riscv::bits::bf_extract+0x68>
10005198:	1000c537          	lui	a0,0x1000c
1000519c:	e4c50513          	addi	a0,a0,-436 # 1000be4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.3>
100051a0:	00005097          	auipc	ra,0x5
100051a4:	4ac080e7          	jalr	1196(ra) # 1000a64c <core::panicking::panic_const::panic_const_sub_overflow>
100051a8:	4582                	lw	a1,0(sp)
100051aa:	4532                	lw	a0,12(sp)
100051ac:	4622                	lw	a2,8(sp)
100051ae:	00c55533          	srl	a0,a0,a2
100051b2:	8d6d                	and	a0,a0,a1
100051b4:	6105                	addi	sp,sp,32
100051b6:	8082                	ret
100051b8:	1000c537          	lui	a0,0x1000c
100051bc:	e5c50513          	addi	a0,a0,-420 # 1000be5c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.4>
100051c0:	00005097          	auipc	ra,0x5
100051c4:	4c2080e7          	jalr	1218(ra) # 1000a682 <core::panicking::panic_const::panic_const_shr_overflow>

100051c8 <riscv::register::mcause::read>:
100051c8:	7139                	addi	sp,sp,-64
100051ca:	34202573          	csrr	a0,mcause
100051ce:	de2a                	sw	a0,60(sp)
100051d0:	5572                	lw	a0,60(sp)
100051d2:	ca2a                	sw	a0,20(sp)
100051d4:	4599                	li	a1,6
100051d6:	c82e                	sw	a1,16(sp)
100051d8:	4542                	lw	a0,16(sp)
100051da:	04b50063          	beq	a0,a1,1000521a <riscv::register::mcause::read+0x52>
100051de:	a009                	j	100051e0 <riscv::register::mcause::read+0x18>
100051e0:	5502                	lw	a0,32(sp)
100051e2:	da2a                	sw	a0,52(sp)
100051e4:	4572                	lw	a0,28(sp)
100051e6:	d82a                	sw	a0,48(sp)
100051e8:	4562                	lw	a0,24(sp)
100051ea:	d62a                	sw	a0,44(sp)
100051ec:	4552                	lw	a0,20(sp)
100051ee:	d42a                	sw	a0,40(sp)
100051f0:	4542                	lw	a0,16(sp)
100051f2:	d22a                	sw	a0,36(sp)
100051f4:	1000c537          	lui	a0,0x1000c
100051f8:	dc450513          	addi	a0,a0,-572 # 1000bdc4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.1>
100051fc:	1000c6b7          	lui	a3,0x1000c
10005200:	db468693          	addi	a3,a3,-588 # 1000bdb4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.0>
10005204:	1000c737          	lui	a4,0x1000c
10005208:	ed470713          	addi	a4,a4,-300 # 1000bed4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.6>
1000520c:	02b00593          	li	a1,43
10005210:	1050                	addi	a2,sp,36
10005212:	00004097          	auipc	ra,0x4
10005216:	8aa080e7          	jalr	-1878(ra) # 10008abc <core::result::unwrap_failed>
1000521a:	4552                	lw	a0,20(sp)
1000521c:	dc2a                	sw	a0,56(sp)
1000521e:	c62a                	sw	a0,12(sp)
10005220:	4532                	lw	a0,12(sp)
10005222:	6121                	addi	sp,sp,64
10005224:	8082                	ret

10005226 <riscv::register::mcause::Mcause::is_interrupt>:
10005226:	1141                	addi	sp,sp,-16
10005228:	c606                	sw	ra,12(sp)
1000522a:	c42a                	sw	a0,8(sp)
1000522c:	4108                	lw	a0,0(a0)
1000522e:	45fd                	li	a1,31
10005230:	4605                	li	a2,1
10005232:	00000097          	auipc	ra,0x0
10005236:	f1e080e7          	jalr	-226(ra) # 10005150 <riscv::bits::bf_extract>
1000523a:	00a03533          	snez	a0,a0
1000523e:	40b2                	lw	ra,12(sp)
10005240:	0141                	addi	sp,sp,16
10005242:	8082                	ret

10005244 <riscv::register::mcause::Mcause::code>:
10005244:	1141                	addi	sp,sp,-16
10005246:	c606                	sw	ra,12(sp)
10005248:	c42a                	sw	a0,8(sp)
1000524a:	4108                	lw	a0,0(a0)
1000524c:	c02a                	sw	a0,0(sp)
1000524e:	457d                	li	a0,31
10005250:	c22a                	sw	a0,4(sp)
10005252:	4501                	li	a0,0
10005254:	ed01                	bnez	a0,1000526c <riscv::register::mcause::Mcause::code+0x28>
10005256:	a009                	j	10005258 <riscv::register::mcause::Mcause::code+0x14>
10005258:	4612                	lw	a2,4(sp)
1000525a:	4502                	lw	a0,0(sp)
1000525c:	4581                	li	a1,0
1000525e:	00000097          	auipc	ra,0x0
10005262:	ef2080e7          	jalr	-270(ra) # 10005150 <riscv::bits::bf_extract>
10005266:	40b2                	lw	ra,12(sp)
10005268:	0141                	addi	sp,sp,16
1000526a:	8082                	ret
1000526c:	1000c537          	lui	a0,0x1000c
10005270:	ee450513          	addi	a0,a0,-284 # 1000bee4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.7>
10005274:	00005097          	auipc	ra,0x5
10005278:	3a2080e7          	jalr	930(ra) # 1000a616 <core::panicking::panic_const::panic_const_add_overflow>

1000527c <riscv::register::mcause::Mcause::cause>:
1000527c:	1101                	addi	sp,sp,-32
1000527e:	ce06                	sw	ra,28(sp)
10005280:	c62a                	sw	a0,12(sp)
10005282:	cc2a                	sw	a0,24(sp)
10005284:	00000097          	auipc	ra,0x0
10005288:	fa2080e7          	jalr	-94(ra) # 10005226 <riscv::register::mcause::Mcause::is_interrupt>
1000528c:	e919                	bnez	a0,100052a2 <riscv::register::mcause::Mcause::cause+0x26>
1000528e:	a009                	j	10005290 <riscv::register::mcause::Mcause::cause+0x14>
10005290:	4532                	lw	a0,12(sp)
10005292:	00000097          	auipc	ra,0x0
10005296:	fb2080e7          	jalr	-78(ra) # 10005244 <riscv::register::mcause::Mcause::code>
1000529a:	ca2a                	sw	a0,20(sp)
1000529c:	4505                	li	a0,1
1000529e:	c82a                	sw	a0,16(sp)
100052a0:	a811                	j	100052b4 <riscv::register::mcause::Mcause::cause+0x38>
100052a2:	4532                	lw	a0,12(sp)
100052a4:	00000097          	auipc	ra,0x0
100052a8:	fa0080e7          	jalr	-96(ra) # 10005244 <riscv::register::mcause::Mcause::code>
100052ac:	ca2a                	sw	a0,20(sp)
100052ae:	4501                	li	a0,0
100052b0:	c82a                	sw	a0,16(sp)
100052b2:	a009                	j	100052b4 <riscv::register::mcause::Mcause::cause+0x38>
100052b4:	4542                	lw	a0,16(sp)
100052b6:	45d2                	lw	a1,20(sp)
100052b8:	40f2                	lw	ra,28(sp)
100052ba:	6105                	addi	sp,sp,32
100052bc:	8082                	ret

100052be <<riscv_pac::result::Error as core::fmt::Debug>::fmt>:
100052be:	7159                	addi	sp,sp,-112
100052c0:	d686                	sw	ra,108(sp)
100052c2:	d42e                	sw	a1,40(sp)
100052c4:	d62a                	sw	a0,44(sp)
100052c6:	c6aa                	sw	a0,76(sp)
100052c8:	c8ae                	sw	a1,80(sp)
100052ca:	4108                	lw	a0,0(a0)
100052cc:	d82a                	sw	a0,48(sp)
100052ce:	5542                	lw	a0,48(sp)
100052d0:	050a                	slli	a0,a0,0x2
100052d2:	1000c5b7          	lui	a1,0x1000c
100052d6:	d9c58593          	addi	a1,a1,-612 # 1000bd9c <.LJTI12_0>
100052da:	952e                	add	a0,a0,a1
100052dc:	4108                	lw	a0,0(a0)
100052de:	8502                	jr	a0
100052e0:	0000                	unimp
100052e2:	5522                	lw	a0,40(sp)
100052e4:	55b2                	lw	a1,44(sp)
100052e6:	00458793          	addi	a5,a1,4
100052ea:	cabe                	sw	a5,84(sp)
100052ec:	00858693          	addi	a3,a1,8
100052f0:	ccb6                	sw	a3,88(sp)
100052f2:	05b1                	addi	a1,a1,12
100052f4:	dc2e                	sw	a1,56(sp)
100052f6:	1000c5b7          	lui	a1,0x1000c
100052fa:	f1458593          	addi	a1,a1,-236 # 1000bf14 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
100052fe:	860a                	mv	a2,sp
10005300:	ce0c                	sw	a1,24(a2)
10005302:	182c                	addi	a1,sp,56
10005304:	ca4c                	sw	a1,20(a2)
10005306:	458d                	li	a1,3
10005308:	ca0c                	sw	a1,16(a2)
1000530a:	1000c737          	lui	a4,0x1000c
1000530e:	f0f70713          	addi	a4,a4,-241 # 1000bf0f <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.12>
10005312:	c658                	sw	a4,12(a2)
10005314:	1000c837          	lui	a6,0x1000c
10005318:	efc80813          	addi	a6,a6,-260 # 1000befc <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
1000531c:	01062423          	sw	a6,8(a2)
10005320:	c254                	sw	a3,4(a2)
10005322:	c20c                	sw	a1,0(a2)
10005324:	1000c5b7          	lui	a1,0x1000c
10005328:	9c058593          	addi	a1,a1,-1600 # 1000b9c0 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0+0x4c>
1000532c:	1000c6b7          	lui	a3,0x1000c
10005330:	ef468693          	addi	a3,a3,-268 # 1000bef4 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.9>
10005334:	1000c8b7          	lui	a7,0x1000c
10005338:	f0c88893          	addi	a7,a7,-244 # 1000bf0c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.11>
1000533c:	4641                	li	a2,16
1000533e:	4715                	li	a4,5
10005340:	00004097          	auipc	ra,0x4
10005344:	2c6080e7          	jalr	710(ra) # 10009606 <core::fmt::Formatter::debug_struct_field3_finish>
10005348:	02a10ba3          	sb	a0,55(sp)
1000534c:	aab9                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
1000534e:	5522                	lw	a0,40(sp)
10005350:	55b2                	lw	a1,44(sp)
10005352:	00c58793          	addi	a5,a1,12
10005356:	cebe                	sw	a5,92(sp)
10005358:	00458613          	addi	a2,a1,4
1000535c:	d0b2                	sw	a2,96(sp)
1000535e:	05a1                	addi	a1,a1,8
10005360:	de2e                	sw	a1,60(sp)
10005362:	1000c6b7          	lui	a3,0x1000c
10005366:	f1468693          	addi	a3,a3,-236 # 1000bf14 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
1000536a:	858a                	mv	a1,sp
1000536c:	cd94                	sw	a3,24(a1)
1000536e:	1874                	addi	a3,sp,60
10005370:	c9d4                	sw	a3,20(a1)
10005372:	469d                	li	a3,7
10005374:	c994                	sw	a3,16(a1)
10005376:	1000c6b7          	lui	a3,0x1000c
1000537a:	f5168693          	addi	a3,a3,-175 # 1000bf51 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.18>
1000537e:	c5d4                	sw	a3,12(a1)
10005380:	1000c6b7          	lui	a3,0x1000c
10005384:	efc68693          	addi	a3,a3,-260 # 1000befc <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
10005388:	c594                	sw	a3,8(a1)
1000538a:	c1d0                	sw	a2,4(a1)
1000538c:	4715                	li	a4,5
1000538e:	c198                	sw	a4,0(a1)
10005390:	1000c5b7          	lui	a1,0x1000c
10005394:	f2458593          	addi	a1,a1,-220 # 1000bf24 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.14>
10005398:	1000c6b7          	lui	a3,0x1000c
1000539c:	f3568693          	addi	a3,a3,-203 # 1000bf35 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.15>
100053a0:	1000c837          	lui	a6,0x1000c
100053a4:	f3c80813          	addi	a6,a6,-196 # 1000bf3c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.16>
100053a8:	1000c8b7          	lui	a7,0x1000c
100053ac:	f4c88893          	addi	a7,a7,-180 # 1000bf4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
100053b0:	4645                	li	a2,17
100053b2:	00004097          	auipc	ra,0x4
100053b6:	254080e7          	jalr	596(ra) # 10009606 <core::fmt::Formatter::debug_struct_field3_finish>
100053ba:	02a10ba3          	sb	a0,55(sp)
100053be:	a0f5                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100053c0:	5522                	lw	a0,40(sp)
100053c2:	55b2                	lw	a1,44(sp)
100053c4:	00858793          	addi	a5,a1,8
100053c8:	d2be                	sw	a5,100(sp)
100053ca:	0591                	addi	a1,a1,4
100053cc:	c0ae                	sw	a1,64(sp)
100053ce:	1000c637          	lui	a2,0x1000c
100053d2:	f1460613          	addi	a2,a2,-236 # 1000bf14 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
100053d6:	858a                	mv	a1,sp
100053d8:	c590                	sw	a2,8(a1)
100053da:	0090                	addi	a2,sp,64
100053dc:	c1d0                	sw	a2,4(a1)
100053de:	4715                	li	a4,5
100053e0:	c198                	sw	a4,0(a1)
100053e2:	1000c5b7          	lui	a1,0x1000c
100053e6:	f5858593          	addi	a1,a1,-168 # 1000bf58 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.19>
100053ea:	1000c6b7          	lui	a3,0x1000c
100053ee:	f3568693          	addi	a3,a3,-203 # 1000bf35 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.15>
100053f2:	1000c837          	lui	a6,0x1000c
100053f6:	f3c80813          	addi	a6,a6,-196 # 1000bf3c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.16>
100053fa:	1000c8b7          	lui	a7,0x1000c
100053fe:	f4c88893          	addi	a7,a7,-180 # 1000bf4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
10005402:	464d                	li	a2,19
10005404:	00004097          	auipc	ra,0x4
10005408:	136080e7          	jalr	310(ra) # 1000953a <core::fmt::Formatter::debug_struct_field2_finish>
1000540c:	02a10ba3          	sb	a0,55(sp)
10005410:	a869                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005412:	5522                	lw	a0,40(sp)
10005414:	55b2                	lw	a1,44(sp)
10005416:	00458793          	addi	a5,a1,4
1000541a:	d4be                	sw	a5,104(sp)
1000541c:	05a1                	addi	a1,a1,8
1000541e:	c2ae                	sw	a1,68(sp)
10005420:	1000c5b7          	lui	a1,0x1000c
10005424:	f1458593          	addi	a1,a1,-236 # 1000bf14 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
10005428:	860a                	mv	a2,sp
1000542a:	c60c                	sw	a1,8(a2)
1000542c:	00cc                	addi	a1,sp,68
1000542e:	c24c                	sw	a1,4(a2)
10005430:	459d                	li	a1,7
10005432:	c20c                	sw	a1,0(a2)
10005434:	1000c5b7          	lui	a1,0x1000c
10005438:	f6b58593          	addi	a1,a1,-149 # 1000bf6b <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.20>
1000543c:	1000c6b7          	lui	a3,0x1000c
10005440:	f4c68693          	addi	a3,a3,-180 # 1000bf4c <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.17>
10005444:	1000c837          	lui	a6,0x1000c
10005448:	efc80813          	addi	a6,a6,-260 # 1000befc <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.10>
1000544c:	1000c8b7          	lui	a7,0x1000c
10005450:	f5188893          	addi	a7,a7,-175 # 1000bf51 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.18>
10005454:	4631                	li	a2,12
10005456:	4715                	li	a4,5
10005458:	00004097          	auipc	ra,0x4
1000545c:	0e2080e7          	jalr	226(ra) # 1000953a <core::fmt::Formatter::debug_struct_field2_finish>
10005460:	02a10ba3          	sb	a0,55(sp)
10005464:	a099                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005466:	5522                	lw	a0,40(sp)
10005468:	55b2                	lw	a1,44(sp)
1000546a:	0591                	addi	a1,a1,4
1000546c:	c4ae                	sw	a1,72(sp)
1000546e:	1000c5b7          	lui	a1,0x1000c
10005472:	f7758593          	addi	a1,a1,-137 # 1000bf77 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.21>
10005476:	1000c737          	lui	a4,0x1000c
1000547a:	f1470713          	addi	a4,a4,-236 # 1000bf14 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.13>
1000547e:	4639                	li	a2,14
10005480:	00b4                	addi	a3,sp,72
10005482:	00004097          	auipc	ra,0x4
10005486:	284080e7          	jalr	644(ra) # 10009706 <core::fmt::Formatter::debug_tuple_field1_finish>
1000548a:	02a10ba3          	sb	a0,55(sp)
1000548e:	a831                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
10005490:	5522                	lw	a0,40(sp)
10005492:	1000c5b7          	lui	a1,0x1000c
10005496:	f8558593          	addi	a1,a1,-123 # 1000bf85 <.Lanon.4fdcb1e97b06321f19409e1c049b91e8.22>
1000549a:	4635                	li	a2,13
1000549c:	00004097          	auipc	ra,0x4
100054a0:	088080e7          	jalr	136(ra) # 10009524 <core::fmt::Formatter::write_str>
100054a4:	02a10ba3          	sb	a0,55(sp)
100054a8:	a009                	j	100054aa <<riscv_pac::result::Error as core::fmt::Debug>::fmt+0x1ec>
100054aa:	03714503          	lbu	a0,55(sp)
100054ae:	50b6                	lw	ra,108(sp)
100054b0:	6165                	addi	sp,sp,112
100054b2:	8082                	ret

100054b4 <<usize as core::slice::index::SliceIndex<[T]>>::get>:
100054b4:	1101                	addi	sp,sp,-32
100054b6:	c42e                	sw	a1,8(sp)
100054b8:	c62a                	sw	a0,12(sp)
100054ba:	ca2a                	sw	a0,20(sp)
100054bc:	cc2e                	sw	a1,24(sp)
100054be:	ce32                	sw	a2,28(sp)
100054c0:	00c56663          	bltu	a0,a2,100054cc <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
100054c4:	a009                	j	100054c6 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
100054c6:	4501                	li	a0,0
100054c8:	c82a                	sw	a0,16(sp)
100054ca:	a039                	j	100054d8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
100054cc:	4522                	lw	a0,8(sp)
100054ce:	45b2                	lw	a1,12(sp)
100054d0:	058a                	slli	a1,a1,0x2
100054d2:	952e                	add	a0,a0,a1
100054d4:	c82a                	sw	a0,16(sp)
100054d6:	a009                	j	100054d8 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
100054d8:	4542                	lw	a0,16(sp)
100054da:	6105                	addi	sp,sp,32
100054dc:	8082                	ret

100054de <<usize as core::slice::index::SliceIndex<[T]>>::get>:
100054de:	1101                	addi	sp,sp,-32
100054e0:	c42e                	sw	a1,8(sp)
100054e2:	c62a                	sw	a0,12(sp)
100054e4:	ca2a                	sw	a0,20(sp)
100054e6:	cc2e                	sw	a1,24(sp)
100054e8:	ce32                	sw	a2,28(sp)
100054ea:	00c56663          	bltu	a0,a2,100054f6 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x18>
100054ee:	a009                	j	100054f0 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x12>
100054f0:	4501                	li	a0,0
100054f2:	c82a                	sw	a0,16(sp)
100054f4:	a039                	j	10005502 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
100054f6:	4522                	lw	a0,8(sp)
100054f8:	45b2                	lw	a1,12(sp)
100054fa:	058a                	slli	a1,a1,0x2
100054fc:	952e                	add	a0,a0,a1
100054fe:	c82a                	sw	a0,16(sp)
10005500:	a009                	j	10005502 <<usize as core::slice::index::SliceIndex<[T]>>::get+0x24>
10005502:	4542                	lw	a0,16(sp)
10005504:	6105                	addi	sp,sp,32
10005506:	8082                	ret

10005508 <_dispatch_exception>:
10005508:	1101                	addi	sp,sp,-32
1000550a:	ce06                	sw	ra,28(sp)
1000550c:	862e                	mv	a2,a1
1000550e:	c42a                	sw	a0,8(sp)
10005510:	c82a                	sw	a0,16(sp)
10005512:	ca32                	sw	a2,20(sp)
10005514:	1000c537          	lui	a0,0x1000c
10005518:	f9450513          	addi	a0,a0,-108 # 1000bf94 <__EXCEPTIONS>
1000551c:	45c1                	li	a1,16
1000551e:	00000097          	auipc	ra,0x0
10005522:	c12080e7          	jalr	-1006(ra) # 10005130 <core::slice::<impl [T]>::get>
10005526:	c62a                	sw	a0,12(sp)
10005528:	4532                	lw	a0,12(sp)
1000552a:	c511                	beqz	a0,10005536 <_dispatch_exception+0x2e>
1000552c:	a009                	j	1000552e <_dispatch_exception+0x26>
1000552e:	4532                	lw	a0,12(sp)
10005530:	4108                	lw	a0,0(a0)
10005532:	e901                	bnez	a0,10005542 <_dispatch_exception+0x3a>
10005534:	a009                	j	10005536 <_dispatch_exception+0x2e>
10005536:	4522                	lw	a0,8(sp)
10005538:	ffffb097          	auipc	ra,0xffffb
1000553c:	c50080e7          	jalr	-944(ra) # 10000188 <Breakpoint>
10005540:	a039                	j	1000554e <_dispatch_exception+0x46>
10005542:	4522                	lw	a0,8(sp)
10005544:	45b2                	lw	a1,12(sp)
10005546:	cc2e                	sw	a1,24(sp)
10005548:	418c                	lw	a1,0(a1)
1000554a:	9582                	jalr	a1
1000554c:	a009                	j	1000554e <_dispatch_exception+0x46>
1000554e:	40f2                	lw	ra,28(sp)
10005550:	6105                	addi	sp,sp,32
10005552:	8082                	ret

10005554 <_dispatch_core_interrupt>:
10005554:	1141                	addi	sp,sp,-16
10005556:	c606                	sw	ra,12(sp)
10005558:	862a                	mv	a2,a0
1000555a:	c232                	sw	a2,4(sp)
1000555c:	1000c537          	lui	a0,0x1000c
10005560:	fd450513          	addi	a0,a0,-44 # 1000bfd4 <__CORE_INTERRUPTS>
10005564:	45b1                	li	a1,12
10005566:	00000097          	auipc	ra,0x0
1000556a:	baa080e7          	jalr	-1110(ra) # 10005110 <core::slice::<impl [T]>::get>
1000556e:	c02a                	sw	a0,0(sp)
10005570:	4502                	lw	a0,0(sp)
10005572:	c511                	beqz	a0,1000557e <_dispatch_core_interrupt+0x2a>
10005574:	a009                	j	10005576 <_dispatch_core_interrupt+0x22>
10005576:	4502                	lw	a0,0(sp)
10005578:	4108                	lw	a0,0(a0)
1000557a:	e519                	bnez	a0,10005588 <_dispatch_core_interrupt+0x34>
1000557c:	a009                	j	1000557e <_dispatch_core_interrupt+0x2a>
1000557e:	ffffb097          	auipc	ra,0xffffb
10005582:	c0e080e7          	jalr	-1010(ra) # 1000018c <MachineExternal>
10005586:	a031                	j	10005592 <_dispatch_core_interrupt+0x3e>
10005588:	4502                	lw	a0,0(sp)
1000558a:	c42a                	sw	a0,8(sp)
1000558c:	4108                	lw	a0,0(a0)
1000558e:	9502                	jalr	a0
10005590:	a009                	j	10005592 <_dispatch_core_interrupt+0x3e>
10005592:	40b2                	lw	ra,12(sp)
10005594:	0141                	addi	sp,sp,16
10005596:	8082                	ret

10005598 <<&T as core::fmt::Debug>::fmt>:
10005598:	1141                	addi	sp,sp,-16
1000559a:	c606                	sw	ra,12(sp)
1000559c:	862e                	mv	a2,a1
1000559e:	85aa                	mv	a1,a0
100055a0:	c22e                	sw	a1,4(sp)
100055a2:	c432                	sw	a2,8(sp)
100055a4:	4188                	lw	a0,0(a1)
100055a6:	41cc                	lw	a1,4(a1)
100055a8:	00004097          	auipc	ra,0x4
100055ac:	2ac080e7          	jalr	684(ra) # 10009854 <<str as core::fmt::Debug>::fmt>
100055b0:	40b2                	lw	ra,12(sp)
100055b2:	0141                	addi	sp,sp,16
100055b4:	8082                	ret

100055b6 <<&T as core::fmt::Debug>::fmt>:
100055b6:	1141                	addi	sp,sp,-16
100055b8:	c606                	sw	ra,12(sp)
100055ba:	c22a                	sw	a0,4(sp)
100055bc:	c42e                	sw	a1,8(sp)
100055be:	4108                	lw	a0,0(a0)
100055c0:	00000097          	auipc	ra,0x0
100055c4:	00e080e7          	jalr	14(ra) # 100055ce <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>
100055c8:	40b2                	lw	ra,12(sp)
100055ca:	0141                	addi	sp,sp,16
100055cc:	8082                	ret

100055ce <core::fmt::num::<impl core::fmt::Debug for usize>::fmt>:
100055ce:	1101                	addi	sp,sp,-32
100055d0:	ce06                	sw	ra,28(sp)
100055d2:	c42e                	sw	a1,8(sp)
100055d4:	c62a                	sw	a0,12(sp)
100055d6:	ca2a                	sw	a0,20(sp)
100055d8:	cc2e                	sw	a1,24(sp)
100055da:	0145c503          	lbu	a0,20(a1)
100055de:	8941                	andi	a0,a0,16
100055e0:	e909                	bnez	a0,100055f2 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x24>
100055e2:	a009                	j	100055e4 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x16>
100055e4:	4522                	lw	a0,8(sp)
100055e6:	01454503          	lbu	a0,20(a0)
100055ea:	02057513          	andi	a0,a0,32
100055ee:	c919                	beqz	a0,10005604 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x36>
100055f0:	a01d                	j	10005616 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x48>
100055f2:	45a2                	lw	a1,8(sp)
100055f4:	4532                	lw	a0,12(sp)
100055f6:	00005097          	auipc	ra,0x5
100055fa:	12e080e7          	jalr	302(ra) # 1000a724 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
100055fe:	00a109a3          	sb	a0,19(sp)
10005602:	a025                	j	1000562a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
10005604:	45a2                	lw	a1,8(sp)
10005606:	4532                	lw	a0,12(sp)
10005608:	00005097          	auipc	ra,0x5
1000560c:	1e8080e7          	jalr	488(ra) # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10005610:	00a109a3          	sb	a0,19(sp)
10005614:	a811                	j	10005628 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005616:	45a2                	lw	a1,8(sp)
10005618:	4532                	lw	a0,12(sp)
1000561a:	00005097          	auipc	ra,0x5
1000561e:	170080e7          	jalr	368(ra) # 1000a78a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
10005622:	00a109a3          	sb	a0,19(sp)
10005626:	a009                	j	10005628 <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5a>
10005628:	a009                	j	1000562a <core::fmt::num::<impl core::fmt::Debug for usize>::fmt+0x5c>
1000562a:	01314503          	lbu	a0,19(sp)
1000562e:	40f2                	lw	ra,28(sp)
10005630:	6105                	addi	sp,sp,32
10005632:	8082                	ret

10005634 <<core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::__iterator_get_unchecked>:
10005634:	711d                	addi	sp,sp,-96
10005636:	ce86                	sw	ra,92(sp)
10005638:	c42a                	sw	a0,8(sp)
1000563a:	c8ae                	sw	a1,80(sp)
1000563c:	cab2                	sw	a2,84(sp)
1000563e:	01058513          	addi	a0,a1,16
10005642:	c62a                	sw	a0,12(sp)
10005644:	ccae                	sw	a1,88(sp)
10005646:	1808                	addi	a0,sp,48
10005648:	00002097          	auipc	ra,0x2
1000564c:	4dc080e7          	jalr	1244(ra) # 10007b24 <<I as core::iter::adapters::zip::SpecTrustedRandomAccess>::try_get_unchecked>
10005650:	4522                	lw	a0,8(sp)
10005652:	45b2                	lw	a1,12(sp)
10005654:	4636                	lw	a2,76(sp)
10005656:	d632                	sw	a2,44(sp)
10005658:	4626                	lw	a2,72(sp)
1000565a:	d432                	sw	a2,40(sp)
1000565c:	4616                	lw	a2,68(sp)
1000565e:	d232                	sw	a2,36(sp)
10005660:	4606                	lw	a2,64(sp)
10005662:	d032                	sw	a2,32(sp)
10005664:	5672                	lw	a2,60(sp)
10005666:	ce32                	sw	a2,28(sp)
10005668:	5662                	lw	a2,56(sp)
1000566a:	cc32                	sw	a2,24(sp)
1000566c:	5652                	lw	a2,52(sp)
1000566e:	ca32                	sw	a2,20(sp)
10005670:	5642                	lw	a2,48(sp)
10005672:	c832                	sw	a2,16(sp)
10005674:	0810                	addi	a2,sp,16
10005676:	00002097          	auipc	ra,0x2
1000567a:	824080e7          	jalr	-2012(ra) # 10006e9a <freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}>
1000567e:	40f6                	lw	ra,92(sp)
10005680:	6125                	addi	sp,sp,96
10005682:	8082                	ret

10005684 <<core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::size_hint>:
10005684:	1141                	addi	sp,sp,-16
10005686:	c606                	sw	ra,12(sp)
10005688:	c42e                	sw	a1,8(sp)
1000568a:	00002097          	auipc	ra,0x2
1000568e:	8e0080e7          	jalr	-1824(ra) # 10006f6a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint>
10005692:	40b2                	lw	ra,12(sp)
10005694:	0141                	addi	sp,sp,16
10005696:	8082                	ret

10005698 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend>:
10005698:	7139                	addi	sp,sp,-64
1000569a:	de06                	sw	ra,60(sp)
1000569c:	c436                	sw	a3,8(sp)
1000569e:	c62a                	sw	a0,12(sp)
100056a0:	ca2e                	sw	a1,20(sp)
100056a2:	cc32                	sw	a2,24(sp)
100056a4:	d02a                	sw	a0,32(sp)
100056a6:	0848                	addi	a0,sp,20
100056a8:	d22a                	sw	a0,36(sp)
100056aa:	4552                	lw	a0,20(sp)
100056ac:	c82a                	sw	a0,16(sp)
100056ae:	d42a                	sw	a0,40(sp)
100056b0:	d62a                	sw	a0,44(sp)
100056b2:	a009                	j	100056b4 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend+0x1c>
100056b4:	45c2                	lw	a1,16(sp)
100056b6:	4562                	lw	a0,24(sp)
100056b8:	d82a                	sw	a0,48(sp)
100056ba:	00002097          	auipc	ra,0x2
100056be:	aa0080e7          	jalr	-1376(ra) # 1000715a <core::ptr::non_null::NonNull<T>::offset_from_unsigned>
100056c2:	ce2a                	sw	a0,28(sp)
100056c4:	a009                	j	100056c6 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend+0x2e>
100056c6:	a009                	j	100056c8 <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend+0x30>
100056c8:	4542                	lw	a0,16(sp)
100056ca:	46f2                	lw	a3,28(sp)
100056cc:	4605                	li	a2,1
100056ce:	85b2                	mv	a1,a2
100056d0:	00000097          	auipc	ra,0x0
100056d4:	608080e7          	jalr	1544(ra) # 10005cd8 <core::slice::raw::from_raw_parts::precondition_check>
100056d8:	a009                	j	100056da <<alloc::vec::Vec<T,A> as alloc::vec::spec_extend::SpecExtend<&T,core::slice::iter::Iter<T>>>::spec_extend+0x42>
100056da:	46a2                	lw	a3,8(sp)
100056dc:	45c2                	lw	a1,16(sp)
100056de:	4532                	lw	a0,12(sp)
100056e0:	4672                	lw	a2,28(sp)
100056e2:	da2e                	sw	a1,52(sp)
100056e4:	dc32                	sw	a2,56(sp)
100056e6:	00000097          	auipc	ra,0x0
100056ea:	7c8080e7          	jalr	1992(ra) # 10005eae <alloc::vec::Vec<T,A>::append_elements>
100056ee:	50f2                	lw	ra,60(sp)
100056f0:	6121                	addi	sp,sp,64
100056f2:	8082                	ret

100056f4 <<usize as core::iter::range::Step>::forward_unchecked>:
100056f4:	1101                	addi	sp,sp,-32
100056f6:	ce06                	sw	ra,28(sp)
100056f8:	c62e                	sw	a1,12(sp)
100056fa:	c82a                	sw	a0,16(sp)
100056fc:	ca2a                	sw	a0,20(sp)
100056fe:	cc2e                	sw	a1,24(sp)
10005700:	a009                	j	10005702 <<usize as core::iter::range::Step>::forward_unchecked+0xe>
10005702:	45b2                	lw	a1,12(sp)
10005704:	4542                	lw	a0,16(sp)
10005706:	00000097          	auipc	ra,0x0
1000570a:	348080e7          	jalr	840(ra) # 10005a4e <core::num::<impl usize>::unchecked_add::precondition_check>
1000570e:	a009                	j	10005710 <<usize as core::iter::range::Step>::forward_unchecked+0x1c>
10005710:	4542                	lw	a0,16(sp)
10005712:	45b2                	lw	a1,12(sp)
10005714:	952e                	add	a0,a0,a1
10005716:	40f2                	lw	ra,28(sp)
10005718:	6105                	addi	sp,sp,32
1000571a:	8082                	ret

1000571c <core::intrinsics::write_bytes::precondition_check>:
1000571c:	7139                	addi	sp,sp,-64
1000571e:	c42e                	sw	a1,8(sp)
10005720:	c62a                	sw	a0,12(sp)
10005722:	86b2                	mv	a3,a2
10005724:	c836                	sw	a3,16(sp)
10005726:	d62a                	sw	a0,44(sp)
10005728:	d82e                	sw	a1,48(sp)
1000572a:	02c10ba3          	sb	a2,55(sp)
1000572e:	1000c537          	lui	a0,0x1000c
10005732:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
10005736:	dc2a                	sw	a0,56(sp)
10005738:	0015d513          	srli	a0,a1,0x1
1000573c:	55555637          	lui	a2,0x55555
10005740:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10005744:	8d71                	and	a0,a0,a2
10005746:	8d89                	sub	a1,a1,a0
10005748:	33333537          	lui	a0,0x33333
1000574c:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10005750:	00c5f533          	and	a0,a1,a2
10005754:	8189                	srli	a1,a1,0x2
10005756:	8df1                	and	a1,a1,a2
10005758:	952e                	add	a0,a0,a1
1000575a:	00455593          	srli	a1,a0,0x4
1000575e:	952e                	add	a0,a0,a1
10005760:	0f0f15b7          	lui	a1,0xf0f1
10005764:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10005768:	8d6d                	and	a0,a0,a1
1000576a:	010105b7          	lui	a1,0x1010
1000576e:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10005772:	02b50533          	mul	a0,a0,a1
10005776:	8161                	srli	a0,a0,0x18
10005778:	de2a                	sw	a0,60(sp)
1000577a:	5572                	lw	a0,60(sp)
1000577c:	4585                	li	a1,1
1000577e:	00b51b63          	bne	a0,a1,10005794 <core::intrinsics::write_bytes::precondition_check+0x78>
10005782:	a009                	j	10005784 <core::intrinsics::write_bytes::precondition_check+0x68>
10005784:	4532                	lw	a0,12(sp)
10005786:	45a2                	lw	a1,8(sp)
10005788:	862a                	mv	a2,a0
1000578a:	c232                	sw	a2,4(sp)
1000578c:	15fd                	addi	a1,a1,-1
1000578e:	8d6d                	and	a0,a0,a1
10005790:	cd1d                	beqz	a0,100057ce <core::intrinsics::write_bytes::precondition_check+0xb2>
10005792:	a091                	j	100057d6 <core::intrinsics::write_bytes::precondition_check+0xba>
10005794:	1000c537          	lui	a0,0x1000c
10005798:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
1000579c:	ca2a                	sw	a0,20(sp)
1000579e:	4505                	li	a0,1
100057a0:	cc2a                	sw	a0,24(sp)
100057a2:	1000b537          	lui	a0,0x1000b
100057a6:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100057aa:	e1c50513          	addi	a0,a0,-484
100057ae:	4148                	lw	a0,4(a0)
100057b0:	d22e                	sw	a1,36(sp)
100057b2:	d42a                	sw	a0,40(sp)
100057b4:	4511                	li	a0,4
100057b6:	ce2a                	sw	a0,28(sp)
100057b8:	4501                	li	a0,0
100057ba:	d02a                	sw	a0,32(sp)
100057bc:	1000c5b7          	lui	a1,0x1000c
100057c0:	19458593          	addi	a1,a1,404 # 1000c194 <.Lanon.ef149362b001559357a31a3a3c49e7ca.10>
100057c4:	0848                	addi	a0,sp,20
100057c6:	00003097          	auipc	ra,0x3
100057ca:	0a2080e7          	jalr	162(ra) # 10008868 <core::panicking::panic_fmt>
100057ce:	4542                	lw	a0,16(sp)
100057d0:	8905                	andi	a0,a0,1
100057d2:	e511                	bnez	a0,100057de <core::intrinsics::write_bytes::precondition_check+0xc2>
100057d4:	a011                	j	100057d8 <core::intrinsics::write_bytes::precondition_check+0xbc>
100057d6:	a029                	j	100057e0 <core::intrinsics::write_bytes::precondition_check+0xc4>
100057d8:	4512                	lw	a0,4(sp)
100057da:	ed09                	bnez	a0,100057f4 <core::intrinsics::write_bytes::precondition_check+0xd8>
100057dc:	a011                	j	100057e0 <core::intrinsics::write_bytes::precondition_check+0xc4>
100057de:	a819                	j	100057f4 <core::intrinsics::write_bytes::precondition_check+0xd8>
100057e0:	1000c537          	lui	a0,0x1000c
100057e4:	03850513          	addi	a0,a0,56 # 1000c038 <.Lanon.ef149362b001559357a31a3a3c49e7ca.8>
100057e8:	0e400593          	li	a1,228
100057ec:	00003097          	auipc	ra,0x3
100057f0:	128080e7          	jalr	296(ra) # 10008914 <core::panicking::panic_nounwind>
100057f4:	6121                	addi	sp,sp,64
100057f6:	8082                	ret

100057f8 <core::intrinsics::copy_nonoverlapping::precondition_check>:
100057f8:	7135                	addi	sp,sp,-160
100057fa:	cf06                	sw	ra,156(sp)
100057fc:	ca3a                	sw	a4,20(sp)
100057fe:	cc36                	sw	a3,24(sp)
10005800:	ce32                	sw	a2,28(sp)
10005802:	d02e                	sw	a1,32(sp)
10005804:	d22a                	sw	a0,36(sp)
10005806:	daaa                	sw	a0,116(sp)
10005808:	dcae                	sw	a1,120(sp)
1000580a:	deb2                	sw	a2,124(sp)
1000580c:	c136                	sw	a3,128(sp)
1000580e:	c33a                	sw	a4,132(sp)
10005810:	1000c537          	lui	a0,0x1000c
10005814:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
10005818:	c52a                	sw	a0,136(sp)
1000581a:	c72a                	sw	a0,140(sp)
1000581c:	e32d                	bnez	a4,1000587e <core::intrinsics::copy_nonoverlapping::precondition_check+0x86>
1000581e:	a009                	j	10005820 <core::intrinsics::copy_nonoverlapping::precondition_check+0x28>
10005820:	4562                	lw	a0,24(sp)
10005822:	4585                	li	a1,1
10005824:	02b105a3          	sb	a1,43(sp)
10005828:	d62a                	sw	a0,44(sp)
1000582a:	02b14603          	lbu	a2,43(sp)
1000582e:	02c109a3          	sb	a2,51(sp)
10005832:	00155613          	srli	a2,a0,0x1
10005836:	555556b7          	lui	a3,0x55555
1000583a:	55568693          	addi	a3,a3,1365 # 55555555 <__sstack+0x45515555>
1000583e:	8e75                	and	a2,a2,a3
10005840:	40c50633          	sub	a2,a0,a2
10005844:	33333537          	lui	a0,0x33333
10005848:	33350693          	addi	a3,a0,819 # 33333333 <__sstack+0x232f3333>
1000584c:	00d67533          	and	a0,a2,a3
10005850:	8209                	srli	a2,a2,0x2
10005852:	8e75                	and	a2,a2,a3
10005854:	9532                	add	a0,a0,a2
10005856:	00455613          	srli	a2,a0,0x4
1000585a:	9532                	add	a0,a0,a2
1000585c:	0f0f1637          	lui	a2,0xf0f1
10005860:	f0f60613          	addi	a2,a2,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10005864:	8d71                	and	a0,a0,a2
10005866:	01010637          	lui	a2,0x1010
1000586a:	10160613          	addi	a2,a2,257 # 1010101 <.Lline_table_start0+0xfc7900>
1000586e:	02c50533          	mul	a0,a0,a2
10005872:	8161                	srli	a0,a0,0x18
10005874:	ccaa                	sw	a0,88(sp)
10005876:	4566                	lw	a0,88(sp)
10005878:	06b50563          	beq	a0,a1,100058e2 <core::intrinsics::copy_nonoverlapping::precondition_check+0xea>
1000587c:	a8bd                	j	100058fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
1000587e:	4562                	lw	a0,24(sp)
10005880:	45f2                	lw	a1,28(sp)
10005882:	0015b593          	seqz	a1,a1
10005886:	02b105a3          	sb	a1,43(sp)
1000588a:	d62a                	sw	a0,44(sp)
1000588c:	02b14583          	lbu	a1,43(sp)
10005890:	02b109a3          	sb	a1,51(sp)
10005894:	00155593          	srli	a1,a0,0x1
10005898:	55555637          	lui	a2,0x55555
1000589c:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
100058a0:	8df1                	and	a1,a1,a2
100058a2:	40b505b3          	sub	a1,a0,a1
100058a6:	33333537          	lui	a0,0x33333
100058aa:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
100058ae:	00c5f533          	and	a0,a1,a2
100058b2:	8189                	srli	a1,a1,0x2
100058b4:	8df1                	and	a1,a1,a2
100058b6:	952e                	add	a0,a0,a1
100058b8:	00455593          	srli	a1,a0,0x4
100058bc:	952e                	add	a0,a0,a1
100058be:	0f0f15b7          	lui	a1,0xf0f1
100058c2:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
100058c6:	8d6d                	and	a0,a0,a1
100058c8:	010105b7          	lui	a1,0x1010
100058cc:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
100058d0:	02b50533          	mul	a0,a0,a1
100058d4:	8161                	srli	a0,a0,0x18
100058d6:	ccaa                	sw	a0,88(sp)
100058d8:	4566                	lw	a0,88(sp)
100058da:	4585                	li	a1,1
100058dc:	04b50f63          	beq	a0,a1,1000593a <core::intrinsics::copy_nonoverlapping::precondition_check+0x142>
100058e0:	a829                	j	100058fa <core::intrinsics::copy_nonoverlapping::precondition_check+0x102>
100058e2:	4562                	lw	a0,24(sp)
100058e4:	5592                	lw	a1,36(sp)
100058e6:	c8ae                	sw	a1,80(sp)
100058e8:	157d                	addi	a0,a0,-1
100058ea:	caaa                	sw	a0,84(sp)
100058ec:	4546                	lw	a0,80(sp)
100058ee:	45d6                	lw	a1,84(sp)
100058f0:	8d6d                	and	a0,a0,a1
100058f2:	c6aa                	sw	a0,76(sp)
100058f4:	4536                	lw	a0,76(sp)
100058f6:	cd1d                	beqz	a0,10005934 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13c>
100058f8:	a83d                	j	10005936 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
100058fa:	1000c537          	lui	a0,0x1000c
100058fe:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
10005902:	da2a                	sw	a0,52(sp)
10005904:	4505                	li	a0,1
10005906:	dc2a                	sw	a0,56(sp)
10005908:	1000b537          	lui	a0,0x1000b
1000590c:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10005910:	e1c50513          	addi	a0,a0,-484
10005914:	4148                	lw	a0,4(a0)
10005916:	c2ae                	sw	a1,68(sp)
10005918:	c4aa                	sw	a0,72(sp)
1000591a:	4511                	li	a0,4
1000591c:	de2a                	sw	a0,60(sp)
1000591e:	4501                	li	a0,0
10005920:	c0aa                	sw	a0,64(sp)
10005922:	1000c5b7          	lui	a1,0x1000c
10005926:	19458593          	addi	a1,a1,404 # 1000c194 <.Lanon.ef149362b001559357a31a3a3c49e7ca.10>
1000592a:	1848                	addi	a0,sp,52
1000592c:	00003097          	auipc	ra,0x3
10005930:	f3c080e7          	jalr	-196(ra) # 10008868 <core::panicking::panic_fmt>
10005934:	a011                	j	10005938 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
10005936:	a035                	j	10005962 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10005938:	a035                	j	10005964 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
1000593a:	4562                	lw	a0,24(sp)
1000593c:	5592                	lw	a1,36(sp)
1000593e:	c8ae                	sw	a1,80(sp)
10005940:	157d                	addi	a0,a0,-1
10005942:	caaa                	sw	a0,84(sp)
10005944:	4546                	lw	a0,80(sp)
10005946:	45d6                	lw	a1,84(sp)
10005948:	8d6d                	and	a0,a0,a1
1000594a:	c6aa                	sw	a0,76(sp)
1000594c:	4536                	lw	a0,76(sp)
1000594e:	f565                	bnez	a0,10005936 <core::intrinsics::copy_nonoverlapping::precondition_check+0x13e>
10005950:	a009                	j	10005952 <core::intrinsics::copy_nonoverlapping::precondition_check+0x15a>
10005952:	03314503          	lbu	a0,51(sp)
10005956:	8905                	andi	a0,a0,1
10005958:	f165                	bnez	a0,10005938 <core::intrinsics::copy_nonoverlapping::precondition_check+0x140>
1000595a:	a009                	j	1000595c <core::intrinsics::copy_nonoverlapping::precondition_check+0x164>
1000595c:	4546                	lw	a0,80(sp)
1000595e:	e119                	bnez	a0,10005964 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16c>
10005960:	a009                	j	10005962 <core::intrinsics::copy_nonoverlapping::precondition_check+0x16a>
10005962:	a0ed                	j	10005a4c <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10005964:	4562                	lw	a0,24(sp)
10005966:	5582                	lw	a1,32(sp)
10005968:	c92e                	sw	a1,144(sp)
1000596a:	02b14583          	lbu	a1,43(sp)
1000596e:	c82e                	sw	a1,16(sp)
10005970:	08b10ba3          	sb	a1,151(sp)
10005974:	00155593          	srli	a1,a0,0x1
10005978:	55555637          	lui	a2,0x55555
1000597c:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10005980:	8df1                	and	a1,a1,a2
10005982:	40b505b3          	sub	a1,a0,a1
10005986:	33333537          	lui	a0,0x33333
1000598a:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
1000598e:	00c5f533          	and	a0,a1,a2
10005992:	8189                	srli	a1,a1,0x2
10005994:	8df1                	and	a1,a1,a2
10005996:	952e                	add	a0,a0,a1
10005998:	00455593          	srli	a1,a0,0x4
1000599c:	952e                	add	a0,a0,a1
1000599e:	0f0f15b7          	lui	a1,0xf0f1
100059a2:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
100059a6:	8d6d                	and	a0,a0,a1
100059a8:	010105b7          	lui	a1,0x1010
100059ac:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
100059b0:	02b50533          	mul	a0,a0,a1
100059b4:	8161                	srli	a0,a0,0x18
100059b6:	cd2a                	sw	a0,152(sp)
100059b8:	456a                	lw	a0,152(sp)
100059ba:	4585                	li	a1,1
100059bc:	00b51a63          	bne	a0,a1,100059d0 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1d8>
100059c0:	a009                	j	100059c2 <core::intrinsics::copy_nonoverlapping::precondition_check+0x1ca>
100059c2:	5502                	lw	a0,32(sp)
100059c4:	85aa                	mv	a1,a0
100059c6:	c62e                	sw	a1,12(sp)
100059c8:	45d6                	lw	a1,84(sp)
100059ca:	8d6d                	and	a0,a0,a1
100059cc:	cd1d                	beqz	a0,10005a0a <core::intrinsics::copy_nonoverlapping::precondition_check+0x212>
100059ce:	a091                	j	10005a12 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21a>
100059d0:	1000c537          	lui	a0,0x1000c
100059d4:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
100059d8:	ceaa                	sw	a0,92(sp)
100059da:	4505                	li	a0,1
100059dc:	d0aa                	sw	a0,96(sp)
100059de:	1000b537          	lui	a0,0x1000b
100059e2:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100059e6:	e1c50513          	addi	a0,a0,-484
100059ea:	4148                	lw	a0,4(a0)
100059ec:	d6ae                	sw	a1,108(sp)
100059ee:	d8aa                	sw	a0,112(sp)
100059f0:	4511                	li	a0,4
100059f2:	d2aa                	sw	a0,100(sp)
100059f4:	4501                	li	a0,0
100059f6:	d4aa                	sw	a0,104(sp)
100059f8:	1000c5b7          	lui	a1,0x1000c
100059fc:	19458593          	addi	a1,a1,404 # 1000c194 <.Lanon.ef149362b001559357a31a3a3c49e7ca.10>
10005a00:	08e8                	addi	a0,sp,92
10005a02:	00003097          	auipc	ra,0x3
10005a06:	e66080e7          	jalr	-410(ra) # 10008868 <core::panicking::panic_fmt>
10005a0a:	4542                	lw	a0,16(sp)
10005a0c:	8905                	andi	a0,a0,1
10005a0e:	e511                	bnez	a0,10005a1a <core::intrinsics::copy_nonoverlapping::precondition_check+0x222>
10005a10:	a011                	j	10005a14 <core::intrinsics::copy_nonoverlapping::precondition_check+0x21c>
10005a12:	a029                	j	10005a1c <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10005a14:	4532                	lw	a0,12(sp)
10005a16:	e501                	bnez	a0,10005a1e <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10005a18:	a011                	j	10005a1c <core::intrinsics::copy_nonoverlapping::precondition_check+0x224>
10005a1a:	a011                	j	10005a1e <core::intrinsics::copy_nonoverlapping::precondition_check+0x226>
10005a1c:	a805                	j	10005a4c <core::intrinsics::copy_nonoverlapping::precondition_check+0x254>
10005a1e:	46d2                	lw	a3,20(sp)
10005a20:	4672                	lw	a2,28(sp)
10005a22:	5582                	lw	a1,32(sp)
10005a24:	5512                	lw	a0,36(sp)
10005a26:	00002097          	auipc	ra,0x2
10005a2a:	98e080e7          	jalr	-1650(ra) # 100073b4 <core::ub_checks::maybe_is_nonoverlapping::runtime>
10005a2e:	ed01                	bnez	a0,10005a46 <core::intrinsics::copy_nonoverlapping::precondition_check+0x24e>
10005a30:	a009                	j	10005a32 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>
10005a32:	1000c537          	lui	a0,0x1000c
10005a36:	1a450513          	addi	a0,a0,420 # 1000c1a4 <.Lanon.ef149362b001559357a31a3a3c49e7ca.11>
10005a3a:	11b00593          	li	a1,283
10005a3e:	00003097          	auipc	ra,0x3
10005a42:	ed6080e7          	jalr	-298(ra) # 10008914 <core::panicking::panic_nounwind>
10005a46:	40fa                	lw	ra,156(sp)
10005a48:	610d                	addi	sp,sp,160
10005a4a:	8082                	ret
10005a4c:	b7dd                	j	10005a32 <core::intrinsics::copy_nonoverlapping::precondition_check+0x23a>

10005a4e <core::num::<impl usize>::unchecked_add::precondition_check>:
10005a4e:	1141                	addi	sp,sp,-16
10005a50:	c22e                	sw	a1,4(sp)
10005a52:	85aa                	mv	a1,a0
10005a54:	4512                	lw	a0,4(sp)
10005a56:	c42e                	sw	a1,8(sp)
10005a58:	c62a                	sw	a0,12(sp)
10005a5a:	952e                	add	a0,a0,a1
10005a5c:	00b56563          	bltu	a0,a1,10005a66 <core::num::<impl usize>::unchecked_add::precondition_check+0x18>
10005a60:	a009                	j	10005a62 <core::num::<impl usize>::unchecked_add::precondition_check+0x14>
10005a62:	0141                	addi	sp,sp,16
10005a64:	8082                	ret
10005a66:	1000c537          	lui	a0,0x1000c
10005a6a:	2bf50513          	addi	a0,a0,703 # 1000c2bf <.Lanon.ef149362b001559357a31a3a3c49e7ca.12>
10005a6e:	0ba00593          	li	a1,186
10005a72:	00003097          	auipc	ra,0x3
10005a76:	ea2080e7          	jalr	-350(ra) # 10008914 <core::panicking::panic_nounwind>

10005a7a <core::num::<impl usize>::unchecked_mul::precondition_check>:
10005a7a:	1141                	addi	sp,sp,-16
10005a7c:	c42a                	sw	a0,8(sp)
10005a7e:	c62e                	sw	a1,12(sp)
10005a80:	02b53533          	mulhu	a0,a0,a1
10005a84:	e501                	bnez	a0,10005a8c <core::num::<impl usize>::unchecked_mul::precondition_check+0x12>
10005a86:	a009                	j	10005a88 <core::num::<impl usize>::unchecked_mul::precondition_check+0xe>
10005a88:	0141                	addi	sp,sp,16
10005a8a:	8082                	ret
10005a8c:	1000c537          	lui	a0,0x1000c
10005a90:	37950513          	addi	a0,a0,889 # 1000c379 <.Lanon.ef149362b001559357a31a3a3c49e7ca.13>
10005a94:	0ba00593          	li	a1,186
10005a98:	00003097          	auipc	ra,0x3
10005a9c:	e7c080e7          	jalr	-388(ra) # 10008914 <core::panicking::panic_nounwind>

10005aa0 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>>:
10005aa0:	1141                	addi	sp,sp,-16
10005aa2:	c606                	sw	ra,12(sp)
10005aa4:	c22a                	sw	a0,4(sp)
10005aa6:	c42a                	sw	a0,8(sp)
10005aa8:	4108                	lw	a0,0(a0)
10005aaa:	800005b7          	lui	a1,0x80000
10005aae:	00b51a63          	bne	a0,a1,10005ac2 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>+0x22>
10005ab2:	a009                	j	10005ab4 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>+0x14>
10005ab4:	4512                	lw	a0,4(sp)
10005ab6:	0511                	addi	a0,a0,4
10005ab8:	00000097          	auipc	ra,0x0
10005abc:	0ce080e7          	jalr	206(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10005ac0:	a039                	j	10005ace <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>+0x2e>
10005ac2:	4512                	lw	a0,4(sp)
10005ac4:	00000097          	auipc	ra,0x0
10005ac8:	0f6080e7          	jalr	246(ra) # 10005bba <core::ptr::drop_in_place<alloc::string::FromUtf8Error>>
10005acc:	a009                	j	10005ace <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>+0x2e>
10005ace:	40b2                	lw	ra,12(sp)
10005ad0:	0141                	addi	sp,sp,16
10005ad2:	8082                	ret

10005ad4 <core::ptr::drop_in_place<alloc::vec::into_iter::IntoIter<freertos_rust::base::FreeRtosTaskStatusFfi>>>:
10005ad4:	1141                	addi	sp,sp,-16
10005ad6:	c606                	sw	ra,12(sp)
10005ad8:	c42a                	sw	a0,8(sp)
10005ada:	00002097          	auipc	ra,0x2
10005ade:	060080e7          	jalr	96(ra) # 10007b3a <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop>
10005ae2:	40b2                	lw	ra,12(sp)
10005ae4:	0141                	addi	sp,sp,16
10005ae6:	8082                	ret

10005ae8 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,freertos_rust::base::FreeRtosError>>>:
10005ae8:	1141                	addi	sp,sp,-16
10005aea:	c606                	sw	ra,12(sp)
10005aec:	c22a                	sw	a0,4(sp)
10005aee:	c42a                	sw	a0,8(sp)
10005af0:	4108                	lw	a0,0(a0)
10005af2:	800005b7          	lui	a1,0x80000
10005af6:	00b50963          	beq	a0,a1,10005b08 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,freertos_rust::base::FreeRtosError>>+0x20>
10005afa:	a009                	j	10005afc <core::ptr::drop_in_place<core::result::Result<alloc::string::String,freertos_rust::base::FreeRtosError>>+0x14>
10005afc:	4512                	lw	a0,4(sp)
10005afe:	00000097          	auipc	ra,0x0
10005b02:	088080e7          	jalr	136(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10005b06:	a009                	j	10005b08 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,freertos_rust::base::FreeRtosError>>+0x20>
10005b08:	40b2                	lw	ra,12(sp)
10005b0a:	0141                	addi	sp,sp,16
10005b0c:	8082                	ret

10005b0e <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>>:
10005b0e:	1101                	addi	sp,sp,-32
10005b10:	ce06                	sw	ra,28(sp)
10005b12:	c62a                	sw	a0,12(sp)
10005b14:	cc2a                	sw	a0,24(sp)
10005b16:	410c                	lw	a1,0(a0)
10005b18:	c82e                	sw	a1,16(sp)
10005b1a:	4148                	lw	a0,4(a0)
10005b1c:	4108                	lw	a0,0(a0)
10005b1e:	ca2a                	sw	a0,20(sp)
10005b20:	c511                	beqz	a0,10005b2c <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>+0x1e>
10005b22:	a009                	j	10005b24 <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>+0x16>
10005b24:	45d2                	lw	a1,20(sp)
10005b26:	4542                	lw	a0,16(sp)
10005b28:	9582                	jalr	a1
10005b2a:	a009                	j	10005b2c <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>+0x1e>
10005b2c:	4532                	lw	a0,12(sp)
10005b2e:	00001097          	auipc	ra,0x1
10005b32:	db2080e7          	jalr	-590(ra) # 100068e0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005b36:	40f2                	lw	ra,28(sp)
10005b38:	6105                	addi	sp,sp,32
10005b3a:	8082                	ret

10005b3c <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>>>:
10005b3c:	1141                	addi	sp,sp,-16
10005b3e:	c606                	sw	ra,12(sp)
10005b40:	c22a                	sw	a0,4(sp)
10005b42:	c42a                	sw	a0,8(sp)
10005b44:	4108                	lw	a0,0(a0)
10005b46:	00000097          	auipc	ra,0x0
10005b4a:	fc8080e7          	jalr	-56(ra) # 10005b0e <core::ptr::drop_in_place<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>>
10005b4e:	4512                	lw	a0,4(sp)
10005b50:	00001097          	auipc	ra,0x1
10005b54:	d30080e7          	jalr	-720(ra) # 10006880 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10005b58:	40b2                	lw	ra,12(sp)
10005b5a:	0141                	addi	sp,sp,16
10005b5c:	8082                	ret

10005b5e <core::ptr::drop_in_place<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<freertos_rust::base::FreeRtosTaskStatusFfi,alloc::alloc::Global>>>:
10005b5e:	1141                	addi	sp,sp,-16
10005b60:	c606                	sw	ra,12(sp)
10005b62:	c42a                	sw	a0,8(sp)
10005b64:	00001097          	auipc	ra,0x1
10005b68:	446080e7          	jalr	1094(ra) # 10006faa <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop>
10005b6c:	40b2                	lw	ra,12(sp)
10005b6e:	0141                	addi	sp,sp,16
10005b70:	8082                	ret

10005b72 <core::ptr::drop_in_place<core::iter::adapters::map::Map<alloc::vec::into_iter::IntoIter<freertos_rust::base::FreeRtosTaskStatusFfi>,freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}>>>:
10005b72:	1141                	addi	sp,sp,-16
10005b74:	c606                	sw	ra,12(sp)
10005b76:	c42a                	sw	a0,8(sp)
10005b78:	00000097          	auipc	ra,0x0
10005b7c:	f5c080e7          	jalr	-164(ra) # 10005ad4 <core::ptr::drop_in_place<alloc::vec::into_iter::IntoIter<freertos_rust::base::FreeRtosTaskStatusFfi>>>
10005b80:	40b2                	lw	ra,12(sp)
10005b82:	0141                	addi	sp,sp,16
10005b84:	8082                	ret

10005b86 <core::ptr::drop_in_place<alloc::string::String>>:
10005b86:	1141                	addi	sp,sp,-16
10005b88:	c606                	sw	ra,12(sp)
10005b8a:	c42a                	sw	a0,8(sp)
10005b8c:	00000097          	auipc	ra,0x0
10005b90:	00e080e7          	jalr	14(ra) # 10005b9a <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
10005b94:	40b2                	lw	ra,12(sp)
10005b96:	0141                	addi	sp,sp,16
10005b98:	8082                	ret

10005b9a <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>:
10005b9a:	1141                	addi	sp,sp,-16
10005b9c:	c606                	sw	ra,12(sp)
10005b9e:	c22a                	sw	a0,4(sp)
10005ba0:	c42a                	sw	a0,8(sp)
10005ba2:	00001097          	auipc	ra,0x1
10005ba6:	cb4080e7          	jalr	-844(ra) # 10006856 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>
10005baa:	4512                	lw	a0,4(sp)
10005bac:	00000097          	auipc	ra,0x0
10005bb0:	022080e7          	jalr	34(ra) # 10005bce <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>
10005bb4:	40b2                	lw	ra,12(sp)
10005bb6:	0141                	addi	sp,sp,16
10005bb8:	8082                	ret

10005bba <core::ptr::drop_in_place<alloc::string::FromUtf8Error>>:
10005bba:	1141                	addi	sp,sp,-16
10005bbc:	c606                	sw	ra,12(sp)
10005bbe:	c42a                	sw	a0,8(sp)
10005bc0:	00000097          	auipc	ra,0x0
10005bc4:	fda080e7          	jalr	-38(ra) # 10005b9a <core::ptr::drop_in_place<alloc::vec::Vec<u8>>>
10005bc8:	40b2                	lw	ra,12(sp)
10005bca:	0141                	addi	sp,sp,16
10005bcc:	8082                	ret

10005bce <core::ptr::drop_in_place<alloc::raw_vec::RawVec<u8>>>:
10005bce:	1141                	addi	sp,sp,-16
10005bd0:	c606                	sw	ra,12(sp)
10005bd2:	c42a                	sw	a0,8(sp)
10005bd4:	00001097          	auipc	ra,0x1
10005bd8:	d9e080e7          	jalr	-610(ra) # 10006972 <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
10005bdc:	40b2                	lw	ra,12(sp)
10005bde:	0141                	addi	sp,sp,16
10005be0:	8082                	ret

10005be2 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<freertos_rust::base::FreeRtosTaskStatusFfi>>>:
10005be2:	1141                	addi	sp,sp,-16
10005be4:	c606                	sw	ra,12(sp)
10005be6:	c42a                	sw	a0,8(sp)
10005be8:	00001097          	auipc	ra,0x1
10005bec:	da2080e7          	jalr	-606(ra) # 1000698a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>
10005bf0:	40b2                	lw	ra,12(sp)
10005bf2:	0141                	addi	sp,sp,16
10005bf4:	8082                	ret

10005bf6 <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check>:
10005bf6:	1141                	addi	sp,sp,-16
10005bf8:	c42a                	sw	a0,8(sp)
10005bfa:	c62e                	sw	a1,12(sp)
10005bfc:	00b57d63          	bgeu	a0,a1,10005c16 <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check+0x20>
10005c00:	a009                	j	10005c02 <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check+0xc>
10005c02:	1000c537          	lui	a0,0x1000c
10005c06:	43350513          	addi	a0,a0,1075 # 1000c433 <.Lanon.ef149362b001559357a31a3a3c49e7ca.14>
10005c0a:	0c900593          	li	a1,201
10005c0e:	00003097          	auipc	ra,0x3
10005c12:	d06080e7          	jalr	-762(ra) # 10008914 <core::panicking::panic_nounwind>
10005c16:	0141                	addi	sp,sp,16
10005c18:	8082                	ret

10005c1a <core::ptr::const_ptr::<impl *const T>::offset::precondition_check>:
10005c1a:	7179                	addi	sp,sp,-48
10005c1c:	c42a                	sw	a0,8(sp)
10005c1e:	c82a                	sw	a0,16(sp)
10005c20:	ca2e                	sw	a1,20(sp)
10005c22:	cc32                	sw	a2,24(sp)
10005c24:	ce32                	sw	a2,28(sp)
10005c26:	02c59533          	mulh	a0,a1,a2
10005c2a:	02c58633          	mul	a2,a1,a2
10005c2e:	c632                	sw	a2,12(sp)
10005c30:	41f65593          	srai	a1,a2,0x1f
10005c34:	00b546b3          	xor	a3,a0,a1
10005c38:	00d036b3          	snez	a3,a3
10005c3c:	02d101a3          	sb	a3,35(sp)
10005c40:	d232                	sw	a2,36(sp)
10005c42:	02b51363          	bne	a0,a1,10005c68 <core::ptr::const_ptr::<impl *const T>::offset::precondition_check+0x4e>
10005c46:	a009                	j	10005c48 <core::ptr::const_ptr::<impl *const T>::offset::precondition_check+0x2e>
10005c48:	45b2                	lw	a1,12(sp)
10005c4a:	4622                	lw	a2,8(sp)
10005c4c:	d432                	sw	a2,40(sp)
10005c4e:	00b60533          	add	a0,a2,a1
10005c52:	00c53533          	sltu	a0,a0,a2
10005c56:	0005a593          	slti	a1,a1,0
10005c5a:	00b54633          	xor	a2,a0,a1
10005c5e:	02c107a3          	sb	a2,47(sp)
10005c62:	00b50e63          	beq	a0,a1,10005c7e <core::ptr::const_ptr::<impl *const T>::offset::precondition_check+0x64>
10005c66:	a011                	j	10005c6a <core::ptr::const_ptr::<impl *const T>::offset::precondition_check+0x50>
10005c68:	a009                	j	10005c6a <core::ptr::const_ptr::<impl *const T>::offset::precondition_check+0x50>
10005c6a:	1000c537          	lui	a0,0x1000c
10005c6e:	4fc50513          	addi	a0,a0,1276 # 1000c4fc <.Lanon.ef149362b001559357a31a3a3c49e7ca.15>
10005c72:	0d200593          	li	a1,210
10005c76:	00003097          	auipc	ra,0x3
10005c7a:	c9e080e7          	jalr	-866(ra) # 10008914 <core::panicking::panic_nounwind>
10005c7e:	6145                	addi	sp,sp,48
10005c80:	8082                	ret

10005c82 <core::hint::assert_unchecked::precondition_check>:
10005c82:	1141                	addi	sp,sp,-16
10005c84:	00a107a3          	sb	a0,15(sp)
10005c88:	ed01                	bnez	a0,10005ca0 <core::hint::assert_unchecked::precondition_check+0x1e>
10005c8a:	a009                	j	10005c8c <core::hint::assert_unchecked::precondition_check+0xa>
10005c8c:	1000c537          	lui	a0,0x1000c
10005c90:	5ce50513          	addi	a0,a0,1486 # 1000c5ce <.Lanon.ef149362b001559357a31a3a3c49e7ca.18>
10005c94:	0dd00593          	li	a1,221
10005c98:	00003097          	auipc	ra,0x3
10005c9c:	c7c080e7          	jalr	-900(ra) # 10008914 <core::panicking::panic_nounwind>
10005ca0:	0141                	addi	sp,sp,16
10005ca2:	8082                	ret

10005ca4 <core::iter::traits::iterator::Iterator::collect>:
10005ca4:	1141                	addi	sp,sp,-16
10005ca6:	c606                	sw	ra,12(sp)
10005ca8:	1000c637          	lui	a2,0x1000c
10005cac:	72c60613          	addi	a2,a2,1836 # 1000c72c <.Lanon.ef149362b001559357a31a3a3c49e7ca.20>
10005cb0:	00001097          	auipc	ra,0x1
10005cb4:	e66080e7          	jalr	-410(ra) # 10006b16 <<alloc::vec::Vec<T> as core::iter::traits::collect::FromIterator<T>>::from_iter>
10005cb8:	40b2                	lw	ra,12(sp)
10005cba:	0141                	addi	sp,sp,16
10005cbc:	8082                	ret

10005cbe <core::iter::adapters::zip::TrustedRandomAccessNoCoerce::size>:
10005cbe:	1101                	addi	sp,sp,-32
10005cc0:	ce06                	sw	ra,28(sp)
10005cc2:	85aa                	mv	a1,a0
10005cc4:	cc2e                	sw	a1,24(sp)
10005cc6:	0068                	addi	a0,sp,12
10005cc8:	00000097          	auipc	ra,0x0
10005ccc:	9bc080e7          	jalr	-1604(ra) # 10005684 <<core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::size_hint>
10005cd0:	4532                	lw	a0,12(sp)
10005cd2:	40f2                	lw	ra,28(sp)
10005cd4:	6105                	addi	sp,sp,32
10005cd6:	8082                	ret

10005cd8 <core::slice::raw::from_raw_parts::precondition_check>:
10005cd8:	711d                	addi	sp,sp,-96
10005cda:	ca36                	sw	a3,20(sp)
10005cdc:	cc32                	sw	a2,24(sp)
10005cde:	ce2e                	sw	a1,28(sp)
10005ce0:	d02a                	sw	a0,32(sp)
10005ce2:	c0aa                	sw	a0,64(sp)
10005ce4:	c2ae                	sw	a1,68(sp)
10005ce6:	c4b2                	sw	a2,72(sp)
10005ce8:	c6b6                	sw	a3,76(sp)
10005cea:	4581                	li	a1,0
10005cec:	04b10923          	sb	a1,82(sp)
10005cf0:	04b109a3          	sb	a1,83(sp)
10005cf4:	1000c5b7          	lui	a1,0x1000c
10005cf8:	03058593          	addi	a1,a1,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
10005cfc:	caae                	sw	a1,84(sp)
10005cfe:	ccaa                	sw	a0,88(sp)
10005d00:	00165513          	srli	a0,a2,0x1
10005d04:	555555b7          	lui	a1,0x55555
10005d08:	55558593          	addi	a1,a1,1365 # 55555555 <__sstack+0x45515555>
10005d0c:	8d6d                	and	a0,a0,a1
10005d0e:	40a605b3          	sub	a1,a2,a0
10005d12:	33333537          	lui	a0,0x33333
10005d16:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10005d1a:	00c5f533          	and	a0,a1,a2
10005d1e:	8189                	srli	a1,a1,0x2
10005d20:	8df1                	and	a1,a1,a2
10005d22:	952e                	add	a0,a0,a1
10005d24:	00455593          	srli	a1,a0,0x4
10005d28:	952e                	add	a0,a0,a1
10005d2a:	0f0f15b7          	lui	a1,0xf0f1
10005d2e:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10005d32:	8d6d                	and	a0,a0,a1
10005d34:	010105b7          	lui	a1,0x1010
10005d38:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10005d3c:	02b50533          	mul	a0,a0,a1
10005d40:	8161                	srli	a0,a0,0x18
10005d42:	ceaa                	sw	a0,92(sp)
10005d44:	4576                	lw	a0,92(sp)
10005d46:	4585                	li	a1,1
10005d48:	00b51b63          	bne	a0,a1,10005d5e <core::slice::raw::from_raw_parts::precondition_check+0x86>
10005d4c:	a009                	j	10005d4e <core::slice::raw::from_raw_parts::precondition_check+0x76>
10005d4e:	5502                	lw	a0,32(sp)
10005d50:	45e2                	lw	a1,24(sp)
10005d52:	862a                	mv	a2,a0
10005d54:	c832                	sw	a2,16(sp)
10005d56:	15fd                	addi	a1,a1,-1
10005d58:	8d6d                	and	a0,a0,a1
10005d5a:	cd1d                	beqz	a0,10005d98 <core::slice::raw::from_raw_parts::precondition_check+0xc0>
10005d5c:	a089                	j	10005d9e <core::slice::raw::from_raw_parts::precondition_check+0xc6>
10005d5e:	1000c537          	lui	a0,0x1000c
10005d62:	03050513          	addi	a0,a0,48 # 1000c030 <.Lanon.ef149362b001559357a31a3a3c49e7ca.7>
10005d66:	d22a                	sw	a0,36(sp)
10005d68:	4505                	li	a0,1
10005d6a:	d42a                	sw	a0,40(sp)
10005d6c:	1000b537          	lui	a0,0x1000b
10005d70:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10005d74:	e1c50513          	addi	a0,a0,-484
10005d78:	4148                	lw	a0,4(a0)
10005d7a:	da2e                	sw	a1,52(sp)
10005d7c:	dc2a                	sw	a0,56(sp)
10005d7e:	4511                	li	a0,4
10005d80:	d62a                	sw	a0,44(sp)
10005d82:	4501                	li	a0,0
10005d84:	d82a                	sw	a0,48(sp)
10005d86:	1000c5b7          	lui	a1,0x1000c
10005d8a:	19458593          	addi	a1,a1,404 # 1000c194 <.Lanon.ef149362b001559357a31a3a3c49e7ca.10>
10005d8e:	1048                	addi	a0,sp,36
10005d90:	00003097          	auipc	ra,0x3
10005d94:	ad8080e7          	jalr	-1320(ra) # 10008868 <core::panicking::panic_fmt>
10005d98:	4542                	lw	a0,16(sp)
10005d9a:	e501                	bnez	a0,10005da2 <core::slice::raw::from_raw_parts::precondition_check+0xca>
10005d9c:	a011                	j	10005da0 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10005d9e:	a009                	j	10005da0 <core::slice::raw::from_raw_parts::precondition_check+0xc8>
10005da0:	a0b1                	j	10005dec <core::slice::raw::from_raw_parts::precondition_check+0x114>
10005da2:	4572                	lw	a0,28(sp)
10005da4:	00153593          	seqz	a1,a0
10005da8:	c62e                	sw	a1,12(sp)
10005daa:	e509                	bnez	a0,10005db4 <core::slice::raw::from_raw_parts::precondition_check+0xdc>
10005dac:	a009                	j	10005dae <core::slice::raw::from_raw_parts::precondition_check+0xd6>
10005dae:	557d                	li	a0,-1
10005db0:	de2a                	sw	a0,60(sp)
10005db2:	a029                	j	10005dbc <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10005db4:	4532                	lw	a0,12(sp)
10005db6:	8905                	andi	a0,a0,1
10005db8:	ed19                	bnez	a0,10005dd6 <core::slice::raw::from_raw_parts::precondition_check+0xfe>
10005dba:	a031                	j	10005dc6 <core::slice::raw::from_raw_parts::precondition_check+0xee>
10005dbc:	45d2                	lw	a1,20(sp)
10005dbe:	5572                	lw	a0,60(sp)
10005dc0:	02b57463          	bgeu	a0,a1,10005de8 <core::slice::raw::from_raw_parts::precondition_check+0x110>
10005dc4:	a00d                	j	10005de6 <core::slice::raw::from_raw_parts::precondition_check+0x10e>
10005dc6:	45f2                	lw	a1,28(sp)
10005dc8:	80000537          	lui	a0,0x80000
10005dcc:	157d                	addi	a0,a0,-1 # 7fffffff <__sstack+0x6ffbffff>
10005dce:	02b55533          	divu	a0,a0,a1
10005dd2:	de2a                	sw	a0,60(sp)
10005dd4:	b7e5                	j	10005dbc <core::slice::raw::from_raw_parts::precondition_check+0xe4>
10005dd6:	1000c537          	lui	a0,0x1000c
10005dda:	7b050513          	addi	a0,a0,1968 # 1000c7b0 <.Lanon.ef149362b001559357a31a3a3c49e7ca.22>
10005dde:	00005097          	auipc	ra,0x5
10005de2:	910080e7          	jalr	-1776(ra) # 1000a6ee <core::panicking::panic_const::panic_const_div_by_zero>
10005de6:	a019                	j	10005dec <core::slice::raw::from_raw_parts::precondition_check+0x114>
10005de8:	6125                	addi	sp,sp,96
10005dea:	8082                	ret
10005dec:	1000c537          	lui	a0,0x1000c
10005df0:	7c050513          	addi	a0,a0,1984 # 1000c7c0 <.Lanon.ef149362b001559357a31a3a3c49e7ca.23>
10005df4:	11700593          	li	a1,279
10005df8:	00003097          	auipc	ra,0x3
10005dfc:	b1c080e7          	jalr	-1252(ra) # 10008914 <core::panicking::panic_nounwind>

10005e00 <core::result::Result<T,E>::unwrap_or_else>:
10005e00:	1101                	addi	sp,sp,-32
10005e02:	ce06                	sw	ra,28(sp)
10005e04:	c22e                	sw	a1,4(sp)
10005e06:	c42a                	sw	a0,8(sp)
10005e08:	4188                	lw	a0,0(a1)
10005e0a:	800005b7          	lui	a1,0x80000
10005e0e:	02b50263          	beq	a0,a1,10005e32 <core::result::Result<T,E>::unwrap_or_else+0x32>
10005e12:	a009                	j	10005e14 <core::result::Result<T,E>::unwrap_or_else+0x14>
10005e14:	45a2                	lw	a1,8(sp)
10005e16:	4512                	lw	a0,4(sp)
10005e18:	4510                	lw	a2,8(a0)
10005e1a:	ca32                	sw	a2,20(sp)
10005e1c:	4150                	lw	a2,4(a0)
10005e1e:	c832                	sw	a2,16(sp)
10005e20:	4108                	lw	a0,0(a0)
10005e22:	c62a                	sw	a0,12(sp)
10005e24:	4552                	lw	a0,20(sp)
10005e26:	c588                	sw	a0,8(a1)
10005e28:	4542                	lw	a0,16(sp)
10005e2a:	c1c8                	sw	a0,4(a1)
10005e2c:	4532                	lw	a0,12(sp)
10005e2e:	c188                	sw	a0,0(a1)
10005e30:	a821                	j	10005e48 <core::result::Result<T,E>::unwrap_or_else+0x48>
10005e32:	4522                	lw	a0,8(sp)
10005e34:	4592                	lw	a1,4(sp)
10005e36:	0045c583          	lbu	a1,4(a1) # 80000004 <__sstack+0x6ffc0004>
10005e3a:	00b10da3          	sb	a1,27(sp)
10005e3e:	00001097          	auipc	ra,0x1
10005e42:	0d6080e7          	jalr	214(ra) # 10006f14 <freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}::{{closure}}>
10005e46:	a009                	j	10005e48 <core::result::Result<T,E>::unwrap_or_else+0x48>
10005e48:	40f2                	lw	ra,28(sp)
10005e4a:	6105                	addi	sp,sp,32
10005e4c:	8082                	ret

10005e4e <<T as core::convert::Into<U>>::into>:
10005e4e:	1141                	addi	sp,sp,-16
10005e50:	c606                	sw	ra,12(sp)
10005e52:	c22e                	sw	a1,4(sp)
10005e54:	c432                	sw	a2,8(sp)
10005e56:	00001097          	auipc	ra,0x1
10005e5a:	af0080e7          	jalr	-1296(ra) # 10006946 <<alloc::string::String as core::convert::From<&str>>::from>
10005e5e:	40b2                	lw	ra,12(sp)
10005e60:	0141                	addi	sp,sp,16
10005e62:	8082                	ret

10005e64 <alloc::vec::Vec<T>::with_capacity>:
10005e64:	1101                	addi	sp,sp,-32
10005e66:	ce06                	sw	ra,28(sp)
10005e68:	86b2                	mv	a3,a2
10005e6a:	c62e                	sw	a1,12(sp)
10005e6c:	85aa                	mv	a1,a0
10005e6e:	4532                	lw	a0,12(sp)
10005e70:	c82e                	sw	a1,16(sp)
10005e72:	ca2a                	sw	a0,20(sp)
10005e74:	4591                	li	a1,4
10005e76:	02000613          	li	a2,32
10005e7a:	00001097          	auipc	ra,0x1
10005e7e:	8e2080e7          	jalr	-1822(ra) # 1000675c <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
10005e82:	862a                	mv	a2,a0
10005e84:	852e                	mv	a0,a1
10005e86:	45c2                	lw	a1,16(sp)
10005e88:	c190                	sw	a2,0(a1)
10005e8a:	c1c8                	sw	a0,4(a1)
10005e8c:	4501                	li	a0,0
10005e8e:	c588                	sw	a0,8(a1)
10005e90:	40f2                	lw	ra,28(sp)
10005e92:	6105                	addi	sp,sp,32
10005e94:	8082                	ret

10005e96 <alloc::vec::Vec<T>::new>:
10005e96:	85aa                	mv	a1,a0
10005e98:	4501                	li	a0,0
10005e9a:	c188                	sw	a0,0(a1)
10005e9c:	4605                	li	a2,1
10005e9e:	c1d0                	sw	a2,4(a1)
10005ea0:	c588                	sw	a0,8(a1)
10005ea2:	8082                	ret

10005ea4 <alloc::vec::Vec<T,A>::as_mut_ptr>:
10005ea4:	1141                	addi	sp,sp,-16
10005ea6:	c62a                	sw	a0,12(sp)
10005ea8:	4148                	lw	a0,4(a0)
10005eaa:	0141                	addi	sp,sp,16
10005eac:	8082                	ret

10005eae <alloc::vec::Vec<T,A>::append_elements>:
10005eae:	7139                	addi	sp,sp,-64
10005eb0:	de06                	sw	ra,60(sp)
10005eb2:	c436                	sw	a3,8(sp)
10005eb4:	86b2                	mv	a3,a2
10005eb6:	4622                	lw	a2,8(sp)
10005eb8:	c636                	sw	a3,12(sp)
10005eba:	86ae                	mv	a3,a1
10005ebc:	45b2                	lw	a1,12(sp)
10005ebe:	c836                	sw	a3,16(sp)
10005ec0:	ca2a                	sw	a0,20(sp)
10005ec2:	ce2a                	sw	a0,28(sp)
10005ec4:	d036                	sw	a3,32(sp)
10005ec6:	d22e                	sw	a1,36(sp)
10005ec8:	d42e                	sw	a1,40(sp)
10005eca:	00000097          	auipc	ra,0x0
10005ece:	0b2080e7          	jalr	178(ra) # 10005f7c <alloc::vec::Vec<T,A>::reserve>
10005ed2:	4642                	lw	a2,16(sp)
10005ed4:	4552                	lw	a0,20(sp)
10005ed6:	450c                	lw	a1,8(a0)
10005ed8:	d62e                	sw	a1,44(sp)
10005eda:	d832                	sw	a2,48(sp)
10005edc:	4148                	lw	a0,4(a0)
10005ede:	da2a                	sw	a0,52(sp)
10005ee0:	952e                	add	a0,a0,a1
10005ee2:	cc2a                	sw	a0,24(sp)
10005ee4:	dc2a                	sw	a0,56(sp)
10005ee6:	a009                	j	10005ee8 <alloc::vec::Vec<T,A>::append_elements+0x3a>
10005ee8:	4732                	lw	a4,12(sp)
10005eea:	45e2                	lw	a1,24(sp)
10005eec:	4542                	lw	a0,16(sp)
10005eee:	4685                	li	a3,1
10005ef0:	8636                	mv	a2,a3
10005ef2:	00000097          	auipc	ra,0x0
10005ef6:	906080e7          	jalr	-1786(ra) # 100057f8 <core::intrinsics::copy_nonoverlapping::precondition_check>
10005efa:	a009                	j	10005efc <alloc::vec::Vec<T,A>::append_elements+0x4e>
10005efc:	4632                	lw	a2,12(sp)
10005efe:	45c2                	lw	a1,16(sp)
10005f00:	4562                	lw	a0,24(sp)
10005f02:	00005097          	auipc	ra,0x5
10005f06:	cf6080e7          	jalr	-778(ra) # 1000abf8 <memcpy>
10005f0a:	4632                	lw	a2,12(sp)
10005f0c:	45d2                	lw	a1,20(sp)
10005f0e:	4588                	lw	a0,8(a1)
10005f10:	9532                	add	a0,a0,a2
10005f12:	c588                	sw	a0,8(a1)
10005f14:	50f2                	lw	ra,60(sp)
10005f16:	6121                	addi	sp,sp,64
10005f18:	8082                	ret

10005f1a <alloc::vec::Vec<T,A>::push>:
10005f1a:	7139                	addi	sp,sp,-64
10005f1c:	de06                	sw	ra,60(sp)
10005f1e:	c232                	sw	a2,4(sp)
10005f20:	c42a                	sw	a0,8(sp)
10005f22:	862e                	mv	a2,a1
10005f24:	c632                	sw	a2,12(sp)
10005f26:	cc2a                	sw	a0,24(sp)
10005f28:	00b10fa3          	sb	a1,31(sp)
10005f2c:	450c                	lw	a1,8(a0)
10005f2e:	c82e                	sw	a1,16(sp)
10005f30:	d02e                	sw	a1,32(sp)
10005f32:	d22a                	sw	a0,36(sp)
10005f34:	d42a                	sw	a0,40(sp)
10005f36:	4505                	li	a0,1
10005f38:	d62a                	sw	a0,44(sp)
10005f3a:	a009                	j	10005f3c <alloc::vec::Vec<T,A>::push+0x22>
10005f3c:	4522                	lw	a0,8(sp)
10005f3e:	4108                	lw	a0,0(a0)
10005f40:	d82a                	sw	a0,48(sp)
10005f42:	ca2a                	sw	a0,20(sp)
10005f44:	a009                	j	10005f46 <alloc::vec::Vec<T,A>::push+0x2c>
10005f46:	4542                	lw	a0,16(sp)
10005f48:	45d2                	lw	a1,20(sp)
10005f4a:	00b50463          	beq	a0,a1,10005f52 <alloc::vec::Vec<T,A>::push+0x38>
10005f4e:	a009                	j	10005f50 <alloc::vec::Vec<T,A>::push+0x36>
10005f50:	a801                	j	10005f60 <alloc::vec::Vec<T,A>::push+0x46>
10005f52:	4592                	lw	a1,4(sp)
10005f54:	4522                	lw	a0,8(sp)
10005f56:	00002097          	auipc	ra,0x2
10005f5a:	ea8080e7          	jalr	-344(ra) # 10007dfe <alloc::raw_vec::RawVec<T,A>::grow_one>
10005f5e:	a009                	j	10005f60 <alloc::vec::Vec<T,A>::push+0x46>
10005f60:	45a2                	lw	a1,8(sp)
10005f62:	4542                	lw	a0,16(sp)
10005f64:	4632                	lw	a2,12(sp)
10005f66:	41d4                	lw	a3,4(a1)
10005f68:	da36                	sw	a3,52(sp)
10005f6a:	96aa                	add	a3,a3,a0
10005f6c:	dc36                	sw	a3,56(sp)
10005f6e:	00c68023          	sb	a2,0(a3)
10005f72:	0505                	addi	a0,a0,1
10005f74:	c588                	sw	a0,8(a1)
10005f76:	50f2                	lw	ra,60(sp)
10005f78:	6121                	addi	sp,sp,64
10005f7a:	8082                	ret

10005f7c <alloc::vec::Vec<T,A>::reserve>:
10005f7c:	715d                	addi	sp,sp,-80
10005f7e:	c686                	sw	ra,76(sp)
10005f80:	c62e                	sw	a1,12(sp)
10005f82:	c82a                	sw	a0,16(sp)
10005f84:	d22a                	sw	a0,36(sp)
10005f86:	d42e                	sw	a1,40(sp)
10005f88:	d62a                	sw	a0,44(sp)
10005f8a:	450c                	lw	a1,8(a0)
10005f8c:	ca2e                	sw	a1,20(sp)
10005f8e:	d82e                	sw	a1,48(sp)
10005f90:	da2a                	sw	a0,52(sp)
10005f92:	4505                	li	a0,1
10005f94:	dc2a                	sw	a0,56(sp)
10005f96:	de2a                	sw	a0,60(sp)
10005f98:	cc2a                	sw	a0,24(sp)
10005f9a:	ce2a                	sw	a0,28(sp)
10005f9c:	082c                	addi	a1,sp,24
10005f9e:	c0ae                	sw	a1,64(sp)
10005fa0:	c2aa                	sw	a0,68(sp)
10005fa2:	a009                	j	10005fa4 <alloc::vec::Vec<T,A>::reserve+0x28>
10005fa4:	4542                	lw	a0,16(sp)
10005fa6:	4108                	lw	a0,0(a0)
10005fa8:	c4aa                	sw	a0,72(sp)
10005faa:	d02a                	sw	a0,32(sp)
10005fac:	a009                	j	10005fae <alloc::vec::Vec<T,A>::reserve+0x32>
10005fae:	45b2                	lw	a1,12(sp)
10005fb0:	4652                	lw	a2,20(sp)
10005fb2:	5502                	lw	a0,32(sp)
10005fb4:	8d11                	sub	a0,a0,a2
10005fb6:	00b56463          	bltu	a0,a1,10005fbe <alloc::vec::Vec<T,A>::reserve+0x42>
10005fba:	a009                	j	10005fbc <alloc::vec::Vec<T,A>::reserve+0x40>
10005fbc:	a819                	j	10005fd2 <alloc::vec::Vec<T,A>::reserve+0x56>
10005fbe:	4632                	lw	a2,12(sp)
10005fc0:	45d2                	lw	a1,20(sp)
10005fc2:	4542                	lw	a0,16(sp)
10005fc4:	4705                	li	a4,1
10005fc6:	86ba                	mv	a3,a4
10005fc8:	00001097          	auipc	ra,0x1
10005fcc:	82c080e7          	jalr	-2004(ra) # 100067f4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
10005fd0:	a009                	j	10005fd2 <alloc::vec::Vec<T,A>::reserve+0x56>
10005fd2:	40b6                	lw	ra,76(sp)
10005fd4:	6161                	addi	sp,sp,80
10005fd6:	8082                	ret

10005fd8 <alloc::vec::Vec<T,A>::set_len>:
10005fd8:	1141                	addi	sp,sp,-16
10005fda:	c42a                	sw	a0,8(sp)
10005fdc:	c62e                	sw	a1,12(sp)
10005fde:	c50c                	sw	a1,8(a0)
10005fe0:	0141                	addi	sp,sp,16
10005fe2:	8082                	ret

10005fe4 <alloc::vec::in_place_collect::<impl alloc::vec::spec_from_iter::SpecFromIter<T,I> for alloc::vec::Vec<T>>::from_iter>:
10005fe4:	1141                	addi	sp,sp,-16
10005fe6:	c606                	sw	ra,12(sp)
10005fe8:	10006637          	lui	a2,0x10006
10005fec:	00060613          	mv	a2,a2
10005ff0:	c432                	sw	a2,8(sp)
10005ff2:	00000097          	auipc	ra,0x0
10005ff6:	00e080e7          	jalr	14(ra) # 10006000 <alloc::vec::in_place_collect::from_iter_in_place{{reify.shim}}>
10005ffa:	40b2                	lw	ra,12(sp)
10005ffc:	0141                	addi	sp,sp,16
10005ffe:	8082                	ret

10006000 <alloc::vec::in_place_collect::from_iter_in_place{{reify.shim}}>:
10006000:	1141                	addi	sp,sp,-16
10006002:	c606                	sw	ra,12(sp)
10006004:	1000d637          	lui	a2,0x1000d
10006008:	95860613          	addi	a2,a2,-1704 # 1000c958 <.Lanon.ef149362b001559357a31a3a3c49e7ca.28>
1000600c:	00001097          	auipc	ra,0x1
10006010:	4a8080e7          	jalr	1192(ra) # 100074b4 <alloc::vec::in_place_collect::from_iter_in_place>
10006014:	40b2                	lw	ra,12(sp)
10006016:	0141                	addi	sp,sp,16
10006018:	8082                	ret

1000601a <alloc::boxed::Box<T>::from_raw>:
1000601a:	1141                	addi	sp,sp,-16
1000601c:	c606                	sw	ra,12(sp)
1000601e:	c02a                	sw	a0,0(sp)
10006020:	c22a                	sw	a0,4(sp)
10006022:	a009                	j	10006024 <alloc::boxed::Box<T>::from_raw+0xa>
10006024:	4502                	lw	a0,0(sp)
10006026:	00001097          	auipc	ra,0x1
1000602a:	0d6080e7          	jalr	214(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
1000602e:	a009                	j	10006030 <alloc::boxed::Box<T>::from_raw+0x16>
10006030:	4502                	lw	a0,0(sp)
10006032:	40b2                	lw	ra,12(sp)
10006034:	0141                	addi	sp,sp,16
10006036:	8082                	ret

10006038 <alloc::string::String::from_utf8>:
10006038:	711d                	addi	sp,sp,-96
1000603a:	ce86                	sw	ra,92(sp)
1000603c:	c62e                	sw	a1,12(sp)
1000603e:	c82a                	sw	a0,16(sp)
10006040:	c8ae                	sw	a1,80(sp)
10006042:	41c8                	lw	a0,4(a1)
10006044:	ca2a                	sw	a0,20(sp)
10006046:	caaa                	sw	a0,84(sp)
10006048:	4588                	lw	a0,8(a1)
1000604a:	cc2a                	sw	a0,24(sp)
1000604c:	ccaa                	sw	a0,88(sp)
1000604e:	a009                	j	10006050 <alloc::string::String::from_utf8+0x18>
10006050:	46e2                	lw	a3,24(sp)
10006052:	4552                	lw	a0,20(sp)
10006054:	4605                	li	a2,1
10006056:	85b2                	mv	a1,a2
10006058:	00000097          	auipc	ra,0x0
1000605c:	c80080e7          	jalr	-896(ra) # 10005cd8 <core::slice::raw::from_raw_parts::precondition_check>
10006060:	a009                	j	10006062 <alloc::string::String::from_utf8+0x2a>
10006062:	4662                	lw	a2,24(sp)
10006064:	45d2                	lw	a1,20(sp)
10006066:	0868                	addi	a0,sp,28
10006068:	00004097          	auipc	ra,0x4
1000606c:	b86080e7          	jalr	-1146(ra) # 10009bee <core::str::converts::from_utf8>
10006070:	4572                	lw	a0,28(sp)
10006072:	e505                	bnez	a0,1000609a <alloc::string::String::from_utf8+0x62>
10006074:	a009                	j	10006076 <alloc::string::String::from_utf8+0x3e>
10006076:	45c2                	lw	a1,16(sp)
10006078:	4532                	lw	a0,12(sp)
1000607a:	4510                	lw	a2,8(a0)
1000607c:	d832                	sw	a2,48(sp)
1000607e:	4150                	lw	a2,4(a0)
10006080:	d632                	sw	a2,44(sp)
10006082:	4108                	lw	a0,0(a0)
10006084:	d42a                	sw	a0,40(sp)
10006086:	5542                	lw	a0,48(sp)
10006088:	c5c8                	sw	a0,12(a1)
1000608a:	5532                	lw	a0,44(sp)
1000608c:	c588                	sw	a0,8(a1)
1000608e:	5522                	lw	a0,40(sp)
10006090:	c1c8                	sw	a0,4(a1)
10006092:	80000537          	lui	a0,0x80000
10006096:	c188                	sw	a0,0(a1)
10006098:	a825                	j	100060d0 <alloc::string::String::from_utf8+0x98>
1000609a:	45c2                	lw	a1,16(sp)
1000609c:	4532                	lw	a0,12(sp)
1000609e:	5612                	lw	a2,36(sp)
100060a0:	dc32                	sw	a2,56(sp)
100060a2:	5602                	lw	a2,32(sp)
100060a4:	da32                	sw	a2,52(sp)
100060a6:	4510                	lw	a2,8(a0)
100060a8:	c2b2                	sw	a2,68(sp)
100060aa:	4150                	lw	a2,4(a0)
100060ac:	c0b2                	sw	a2,64(sp)
100060ae:	4108                	lw	a0,0(a0)
100060b0:	de2a                	sw	a0,60(sp)
100060b2:	5562                	lw	a0,56(sp)
100060b4:	c6aa                	sw	a0,76(sp)
100060b6:	5552                	lw	a0,52(sp)
100060b8:	c4aa                	sw	a0,72(sp)
100060ba:	4536                	lw	a0,76(sp)
100060bc:	c988                	sw	a0,16(a1)
100060be:	4526                	lw	a0,72(sp)
100060c0:	c5c8                	sw	a0,12(a1)
100060c2:	4516                	lw	a0,68(sp)
100060c4:	c588                	sw	a0,8(a1)
100060c6:	4506                	lw	a0,64(sp)
100060c8:	c1c8                	sw	a0,4(a1)
100060ca:	5572                	lw	a0,60(sp)
100060cc:	c188                	sw	a0,0(a1)
100060ce:	a009                	j	100060d0 <alloc::string::String::from_utf8+0x98>
100060d0:	40f6                	lw	ra,92(sp)
100060d2:	6125                	addi	sp,sp,96
100060d4:	8082                	ret

100060d6 <alloc::raw_vec::finish_grow>:
100060d6:	7131                	addi	sp,sp,-192
100060d8:	df06                	sw	ra,188(sp)
100060da:	c83a                	sw	a4,16(sp)
100060dc:	ca36                	sw	a3,20(sp)
100060de:	86ae                	mv	a3,a1
100060e0:	cc2a                	sw	a0,24(sp)
100060e2:	1000b537          	lui	a0,0x1000b
100060e6:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100060ea:	e1c50513          	addi	a0,a0,-484
100060ee:	4148                	lw	a0,4(a0)
100060f0:	ce36                	sw	a3,28(sp)
100060f2:	d032                	sw	a2,32(sp)
100060f4:	d6ba                	sw	a4,108(sp)
100060f6:	4601                	li	a2,0
100060f8:	06c109a3          	sb	a2,115(sp)
100060fc:	daae                	sw	a1,116(sp)
100060fe:	dcaa                	sw	a0,120(sp)
10006100:	deae                	sw	a1,124(sp)
10006102:	c12a                	sw	a0,128(sp)
10006104:	0868                	addi	a0,sp,28
10006106:	c52a                	sw	a0,136(sp)
10006108:	5502                	lw	a0,32(sp)
1000610a:	c72a                	sw	a0,140(sp)
1000610c:	02054063          	bltz	a0,1000612c <alloc::raw_vec::finish_grow+0x56>
10006110:	a009                	j	10006112 <alloc::raw_vec::finish_grow+0x3c>
10006112:	4552                	lw	a0,20(sp)
10006114:	1000b5b7          	lui	a1,0x1000b
10006118:	e0c5a603          	lw	a2,-500(a1) # 1000ae0c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x4>
1000611c:	e0c58593          	addi	a1,a1,-500
10006120:	41cc                	lw	a1,4(a1)
10006122:	d632                	sw	a2,44(sp)
10006124:	d82e                	sw	a1,48(sp)
10006126:	4148                	lw	a0,4(a0)
10006128:	e139                	bnez	a0,1000616e <alloc::raw_vec::finish_grow+0x98>
1000612a:	a89d                	j	100061a0 <alloc::raw_vec::finish_grow+0xca>
1000612c:	45e2                	lw	a1,24(sp)
1000612e:	1000b537          	lui	a0,0x1000b
10006132:	e1c52603          	lw	a2,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10006136:	e1c50513          	addi	a0,a0,-484
1000613a:	4148                	lw	a0,4(a0)
1000613c:	d632                	sw	a2,44(sp)
1000613e:	d82a                	sw	a0,48(sp)
10006140:	5632                	lw	a2,44(sp)
10006142:	5542                	lw	a0,48(sp)
10006144:	d732                	sw	a2,172(sp)
10006146:	d92a                	sw	a0,176(sp)
10006148:	cab2                	sw	a2,84(sp)
1000614a:	ccaa                	sw	a0,88(sp)
1000614c:	4656                	lw	a2,84(sp)
1000614e:	4566                	lw	a0,88(sp)
10006150:	d232                	sw	a2,36(sp)
10006152:	d42a                	sw	a0,40(sp)
10006154:	5612                	lw	a2,36(sp)
10006156:	5522                	lw	a0,40(sp)
10006158:	da32                	sw	a2,52(sp)
1000615a:	dc2a                	sw	a0,56(sp)
1000615c:	5652                	lw	a2,52(sp)
1000615e:	5562                	lw	a0,56(sp)
10006160:	db32                	sw	a2,180(sp)
10006162:	dd2a                	sw	a0,184(sp)
10006164:	c1d0                	sw	a2,4(a1)
10006166:	c588                	sw	a0,8(a1)
10006168:	4505                	li	a0,1
1000616a:	c188                	sw	a0,0(a1)
1000616c:	a845                	j	1000621c <alloc::raw_vec::finish_grow+0x146>
1000616e:	4552                	lw	a0,20(sp)
10006170:	410c                	lw	a1,0(a0)
10006172:	c42e                	sw	a1,8(sp)
10006174:	c92e                	sw	a1,144(sp)
10006176:	414c                	lw	a1,4(a0)
10006178:	4508                	lw	a0,8(a0)
1000617a:	c2ae                	sw	a1,68(sp)
1000617c:	c4aa                	sw	a0,72(sp)
1000617e:	00c8                	addi	a0,sp,68
10006180:	cb2a                	sw	a0,148(sp)
10006182:	4516                	lw	a0,68(sp)
10006184:	ceaa                	sw	a0,92(sp)
10006186:	4576                	lw	a0,92(sp)
10006188:	086c                	addi	a1,sp,28
1000618a:	cd2e                	sw	a1,152(sp)
1000618c:	45f2                	lw	a1,28(sp)
1000618e:	d0ae                	sw	a1,96(sp)
10006190:	5586                	lw	a1,96(sp)
10006192:	8d2d                	xor	a0,a0,a1
10006194:	00153513          	seqz	a0,a0
10006198:	c62a                	sw	a0,12(sp)
1000619a:	08a10fa3          	sb	a0,159(sp)
1000619e:	a819                	j	100061b4 <alloc::raw_vec::finish_grow+0xde>
100061a0:	4542                	lw	a0,16(sp)
100061a2:	45f2                	lw	a1,28(sp)
100061a4:	5602                	lw	a2,32(sp)
100061a6:	00002097          	auipc	ra,0x2
100061aa:	964080e7          	jalr	-1692(ra) # 10007b0a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
100061ae:	de2a                	sw	a0,60(sp)
100061b0:	c0ae                	sw	a1,64(sp)
100061b2:	a02d                	j	100061dc <alloc::raw_vec::finish_grow+0x106>
100061b4:	4532                	lw	a0,12(sp)
100061b6:	8905                	andi	a0,a0,1
100061b8:	00000097          	auipc	ra,0x0
100061bc:	aca080e7          	jalr	-1334(ra) # 10005c82 <core::hint::assert_unchecked::precondition_check>
100061c0:	a009                	j	100061c2 <alloc::raw_vec::finish_grow+0xec>
100061c2:	45a2                	lw	a1,8(sp)
100061c4:	4542                	lw	a0,16(sp)
100061c6:	4616                	lw	a2,68(sp)
100061c8:	46a6                	lw	a3,72(sp)
100061ca:	4772                	lw	a4,28(sp)
100061cc:	5782                	lw	a5,32(sp)
100061ce:	00002097          	auipc	ra,0x2
100061d2:	91c080e7          	jalr	-1764(ra) # 10007aea <<alloc::alloc::Global as core::alloc::Allocator>::grow>
100061d6:	de2a                	sw	a0,60(sp)
100061d8:	c0ae                	sw	a1,64(sp)
100061da:	a009                	j	100061dc <alloc::raw_vec::finish_grow+0x106>
100061dc:	55f2                	lw	a1,60(sp)
100061de:	4506                	lw	a0,64(sp)
100061e0:	c6ae                	sw	a1,76(sp)
100061e2:	c8aa                	sw	a0,80(sp)
100061e4:	0868                	addi	a0,sp,28
100061e6:	d12a                	sw	a0,160(sp)
100061e8:	4536                	lw	a0,76(sp)
100061ea:	cd01                	beqz	a0,10006202 <alloc::raw_vec::finish_grow+0x12c>
100061ec:	a009                	j	100061ee <alloc::raw_vec::finish_grow+0x118>
100061ee:	45e2                	lw	a1,24(sp)
100061f0:	4636                	lw	a2,76(sp)
100061f2:	4546                	lw	a0,80(sp)
100061f4:	d332                	sw	a2,164(sp)
100061f6:	d52a                	sw	a0,168(sp)
100061f8:	c1d0                	sw	a2,4(a1)
100061fa:	c588                	sw	a0,8(a1)
100061fc:	4501                	li	a0,0
100061fe:	c188                	sw	a0,0(a1)
10006200:	a829                	j	1000621a <alloc::raw_vec::finish_grow+0x144>
10006202:	45e2                	lw	a1,24(sp)
10006204:	4672                	lw	a2,28(sp)
10006206:	5502                	lw	a0,32(sp)
10006208:	d2b2                	sw	a2,100(sp)
1000620a:	d4aa                	sw	a0,104(sp)
1000620c:	5616                	lw	a2,100(sp)
1000620e:	5526                	lw	a0,104(sp)
10006210:	c1d0                	sw	a2,4(a1)
10006212:	c588                	sw	a0,8(a1)
10006214:	4505                	li	a0,1
10006216:	c188                	sw	a0,0(a1)
10006218:	a009                	j	1000621a <alloc::raw_vec::finish_grow+0x144>
1000621a:	a009                	j	1000621c <alloc::raw_vec::finish_grow+0x146>
1000621c:	50fa                	lw	ra,188(sp)
1000621e:	6129                	addi	sp,sp,192
10006220:	8082                	ret

10006222 <alloc::raw_vec::RawVecInner<A>::deallocate>:
10006222:	7179                	addi	sp,sp,-48
10006224:	d606                	sw	ra,44(sp)
10006226:	86b2                	mv	a3,a2
10006228:	862e                	mv	a2,a1
1000622a:	85aa                	mv	a1,a0
1000622c:	c22e                	sw	a1,4(sp)
1000622e:	ca2e                	sw	a1,20(sp)
10006230:	cc32                	sw	a2,24(sp)
10006232:	ce36                	sw	a3,28(sp)
10006234:	0028                	addi	a0,sp,8
10006236:	00000097          	auipc	ra,0x0
1000623a:	02e080e7          	jalr	46(ra) # 10006264 <alloc::raw_vec::RawVecInner<A>::current_memory>
1000623e:	4532                	lw	a0,12(sp)
10006240:	cd19                	beqz	a0,1000625e <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
10006242:	a009                	j	10006244 <alloc::raw_vec::RawVecInner<A>::deallocate+0x22>
10006244:	4512                	lw	a0,4(sp)
10006246:	45a2                	lw	a1,8(sp)
10006248:	d02e                	sw	a1,32(sp)
1000624a:	4632                	lw	a2,12(sp)
1000624c:	46c2                	lw	a3,16(sp)
1000624e:	d232                	sw	a2,36(sp)
10006250:	d436                	sw	a3,40(sp)
10006252:	0521                	addi	a0,a0,8
10006254:	00002097          	auipc	ra,0x2
10006258:	838080e7          	jalr	-1992(ra) # 10007a8c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
1000625c:	a009                	j	1000625e <alloc::raw_vec::RawVecInner<A>::deallocate+0x3c>
1000625e:	50b2                	lw	ra,44(sp)
10006260:	6145                	addi	sp,sp,48
10006262:	8082                	ret

10006264 <alloc::raw_vec::RawVecInner<A>::current_memory>:
10006264:	7159                	addi	sp,sp,-112
10006266:	d686                	sw	ra,108(sp)
10006268:	c82e                	sw	a1,16(sp)
1000626a:	ca2a                	sw	a0,20(sp)
1000626c:	ce32                	sw	a2,28(sp)
1000626e:	d036                	sw	a3,32(sp)
10006270:	de2e                	sw	a1,60(sp)
10006272:	0868                	addi	a0,sp,28
10006274:	c0aa                	sw	a0,64(sp)
10006276:	5502                	lw	a0,32(sp)
10006278:	cc2a                	sw	a0,24(sp)
1000627a:	c2aa                	sw	a0,68(sp)
1000627c:	e511                	bnez	a0,10006288 <alloc::raw_vec::RawVecInner<A>::current_memory+0x24>
1000627e:	a009                	j	10006280 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006280:	45d2                	lw	a1,20(sp)
10006282:	4501                	li	a0,0
10006284:	c1c8                	sw	a0,4(a1)
10006286:	a839                	j	100062a4 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>
10006288:	4542                	lw	a0,16(sp)
1000628a:	4108                	lw	a0,0(a0)
1000628c:	c4aa                	sw	a0,72(sp)
1000628e:	e119                	bnez	a0,10006294 <alloc::raw_vec::RawVecInner<A>::current_memory+0x30>
10006290:	a009                	j	10006292 <alloc::raw_vec::RawVecInner<A>::current_memory+0x2e>
10006292:	b7fd                	j	10006280 <alloc::raw_vec::RawVecInner<A>::current_memory+0x1c>
10006294:	4542                	lw	a0,16(sp)
10006296:	086c                	addi	a1,sp,28
10006298:	c6ae                	sw	a1,76(sp)
1000629a:	4108                	lw	a0,0(a0)
1000629c:	c62a                	sw	a0,12(sp)
1000629e:	c8aa                	sw	a0,80(sp)
100062a0:	caaa                	sw	a0,84(sp)
100062a2:	a021                	j	100062aa <alloc::raw_vec::RawVecInner<A>::current_memory+0x46>
100062a4:	50b6                	lw	ra,108(sp)
100062a6:	6165                	addi	sp,sp,112
100062a8:	8082                	ret
100062aa:	4562                	lw	a0,24(sp)
100062ac:	45b2                	lw	a1,12(sp)
100062ae:	fffff097          	auipc	ra,0xfffff
100062b2:	7cc080e7          	jalr	1996(ra) # 10005a7a <core::num::<impl usize>::unchecked_mul::precondition_check>
100062b6:	45b2                	lw	a1,12(sp)
100062b8:	4562                	lw	a0,24(sp)
100062ba:	02b50533          	mul	a0,a0,a1
100062be:	d22a                	sw	a0,36(sp)
100062c0:	5512                	lw	a0,36(sp)
100062c2:	ccaa                	sw	a0,88(sp)
100062c4:	0868                	addi	a0,sp,28
100062c6:	ceaa                	sw	a0,92(sp)
100062c8:	4572                	lw	a0,28(sp)
100062ca:	dc2a                	sw	a0,56(sp)
100062cc:	5562                	lw	a0,56(sp)
100062ce:	d42a                	sw	a0,40(sp)
100062d0:	a009                	j	100062d2 <alloc::raw_vec::RawVecInner<A>::current_memory+0x6e>
100062d2:	5512                	lw	a0,36(sp)
100062d4:	55a2                	lw	a1,40(sp)
100062d6:	00001097          	auipc	ra,0x1
100062da:	ff4080e7          	jalr	-12(ra) # 100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100062de:	a009                	j	100062e0 <alloc::raw_vec::RawVecInner<A>::current_memory+0x7c>
100062e0:	45d2                	lw	a1,20(sp)
100062e2:	46c2                	lw	a3,16(sp)
100062e4:	5622                	lw	a2,40(sp)
100062e6:	5512                	lw	a0,36(sp)
100062e8:	d0b2                	sw	a2,96(sp)
100062ea:	d2aa                	sw	a0,100(sp)
100062ec:	42d4                	lw	a3,4(a3)
100062ee:	d4b6                	sw	a3,104(sp)
100062f0:	d636                	sw	a3,44(sp)
100062f2:	d832                	sw	a2,48(sp)
100062f4:	da2a                	sw	a0,52(sp)
100062f6:	5552                	lw	a0,52(sp)
100062f8:	c588                	sw	a0,8(a1)
100062fa:	5542                	lw	a0,48(sp)
100062fc:	c1c8                	sw	a0,4(a1)
100062fe:	5532                	lw	a0,44(sp)
10006300:	c188                	sw	a0,0(a1)
10006302:	b74d                	j	100062a4 <alloc::raw_vec::RawVecInner<A>::current_memory+0x40>

10006304 <alloc::raw_vec::RawVecInner<A>::grow_amortized>:
10006304:	7161                	addi	sp,sp,-432
10006306:	1a112623          	sw	ra,428(sp)
1000630a:	87ba                	mv	a5,a4
1000630c:	8836                	mv	a6,a3
1000630e:	c832                	sw	a2,16(sp)
10006310:	86ae                	mv	a3,a1
10006312:	ca36                	sw	a3,20(sp)
10006314:	872a                	mv	a4,a0
10006316:	cc3a                	sw	a4,24(sp)
10006318:	1000b537          	lui	a0,0x1000b
1000631c:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10006320:	e1c50513          	addi	a0,a0,-484
10006324:	4148                	lw	a0,4(a0)
10006326:	d042                	sw	a6,32(sp)
10006328:	d23e                	sw	a5,36(sp)
1000632a:	d5ba                	sw	a4,232(sp)
1000632c:	d7b6                	sw	a3,236(sp)
1000632e:	d9b2                	sw	a2,240(sp)
10006330:	dbae                	sw	a1,244(sp)
10006332:	ddaa                	sw	a0,248(sp)
10006334:	dfae                	sw	a1,252(sp)
10006336:	10a12023          	sw	a0,256(sp)
1000633a:	10b12223          	sw	a1,260(sp)
1000633e:	10a12423          	sw	a0,264(sp)
10006342:	1008                	addi	a0,sp,32
10006344:	10a12823          	sw	a0,272(sp)
10006348:	5512                	lw	a0,36(sp)
1000634a:	ce2a                	sw	a0,28(sp)
1000634c:	10a12a23          	sw	a0,276(sp)
10006350:	ed01                	bnez	a0,10006368 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x64>
10006352:	a009                	j	10006354 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x50>
10006354:	1000b537          	lui	a0,0x1000b
10006358:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
1000635c:	e1c50513          	addi	a0,a0,-484
10006360:	4148                	lw	a0,4(a0)
10006362:	d42e                	sw	a1,40(sp)
10006364:	d62a                	sw	a0,44(sp)
10006366:	a819                	j	1000637c <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x78>
10006368:	45d2                	lw	a1,20(sp)
1000636a:	4542                	lw	a0,16(sp)
1000636c:	952e                	add	a0,a0,a1
1000636e:	00b53633          	sltu	a2,a0,a1
10006372:	10c10da3          	sb	a2,283(sp)
10006376:	06b56163          	bltu	a0,a1,100063d8 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0xd4>
1000637a:	a039                	j	10006388 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x84>
1000637c:	5522                	lw	a0,40(sp)
1000637e:	55b2                	lw	a1,44(sp)
10006380:	1ac12083          	lw	ra,428(sp)
10006384:	615d                	addi	sp,sp,432
10006386:	8082                	ret
10006388:	45e2                	lw	a1,24(sp)
1000638a:	4552                	lw	a0,20(sp)
1000638c:	4642                	lw	a2,16(sp)
1000638e:	9532                	add	a0,a0,a2
10006390:	c2aa                	sw	a0,68(sp)
10006392:	4505                	li	a0,1
10006394:	c0aa                	sw	a0,64(sp)
10006396:	4516                	lw	a0,68(sp)
10006398:	10a12e23          	sw	a0,284(sp)
1000639c:	de2a                	sw	a0,60(sp)
1000639e:	80000537          	lui	a0,0x80000
100063a2:	0505                	addi	a0,a0,1 # 80000001 <__sstack+0x6ffc0001>
100063a4:	dc2a                	sw	a0,56(sp)
100063a6:	5672                	lw	a2,60(sp)
100063a8:	12c12023          	sw	a2,288(sp)
100063ac:	da32                	sw	a2,52(sp)
100063ae:	d82a                	sw	a0,48(sp)
100063b0:	5552                	lw	a0,52(sp)
100063b2:	c62a                	sw	a0,12(sp)
100063b4:	12a12223          	sw	a0,292(sp)
100063b8:	418c                	lw	a1,0(a1)
100063ba:	12b12423          	sw	a1,296(sp)
100063be:	0586                	slli	a1,a1,0x1
100063c0:	caae                	sw	a1,84(sp)
100063c2:	ccaa                	sw	a0,88(sp)
100063c4:	08ac                	addi	a1,sp,88
100063c6:	12b12623          	sw	a1,300(sp)
100063ca:	08cc                	addi	a1,sp,84
100063cc:	12b12823          	sw	a1,304(sp)
100063d0:	45d6                	lw	a1,84(sp)
100063d2:	04b56d63          	bltu	a0,a1,1000642c <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x128>
100063d6:	a881                	j	10006426 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x122>
100063d8:	1000b5b7          	lui	a1,0x1000b
100063dc:	e1c5a683          	lw	a3,-484(a1) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100063e0:	e1c58513          	addi	a0,a1,-484
100063e4:	4150                	lw	a2,4(a0)
100063e6:	c0b6                	sw	a3,64(sp)
100063e8:	c2b2                	sw	a2,68(sp)
100063ea:	e1c5a583          	lw	a1,-484(a1)
100063ee:	4148                	lw	a0,4(a0)
100063f0:	dc2e                	sw	a1,56(sp)
100063f2:	de2a                	sw	a0,60(sp)
100063f4:	55e2                	lw	a1,56(sp)
100063f6:	5572                	lw	a0,60(sp)
100063f8:	18b12e23          	sw	a1,412(sp)
100063fc:	1aa12023          	sw	a0,416(sp)
10006400:	df2e                	sw	a1,188(sp)
10006402:	c1aa                	sw	a0,192(sp)
10006404:	55fa                	lw	a1,188(sp)
10006406:	450e                	lw	a0,192(sp)
10006408:	d82e                	sw	a1,48(sp)
1000640a:	da2a                	sw	a0,52(sp)
1000640c:	55c2                	lw	a1,48(sp)
1000640e:	5552                	lw	a0,52(sp)
10006410:	c4ae                	sw	a1,72(sp)
10006412:	c6aa                	sw	a0,76(sp)
10006414:	45a6                	lw	a1,72(sp)
10006416:	4536                	lw	a0,76(sp)
10006418:	1ab12223          	sw	a1,420(sp)
1000641c:	1aa12423          	sw	a0,424(sp)
10006420:	d42e                	sw	a1,40(sp)
10006422:	d62a                	sw	a0,44(sp)
10006424:	a2e9                	j	100065ee <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x2ea>
10006426:	4532                	lw	a0,12(sp)
10006428:	c8aa                	sw	a0,80(sp)
1000642a:	a021                	j	10006432 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x12e>
1000642c:	4556                	lw	a0,84(sp)
1000642e:	c8aa                	sw	a0,80(sp)
10006430:	a009                	j	10006432 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x12e>
10006432:	4572                	lw	a0,28(sp)
10006434:	100c                	addi	a1,sp,32
10006436:	12b12a23          	sw	a1,308(sp)
1000643a:	4585                	li	a1,1
1000643c:	00b51663          	bne	a0,a1,10006448 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x144>
10006440:	a009                	j	10006442 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x13e>
10006442:	4521                	li	a0,8
10006444:	d0aa                	sw	a0,96(sp)
10006446:	a039                	j	10006454 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x150>
10006448:	4572                	lw	a0,28(sp)
1000644a:	40100593          	li	a1,1025
1000644e:	02b56363          	bltu	a0,a1,10006474 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x170>
10006452:	a831                	j	1000646e <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x16a>
10006454:	4546                	lw	a0,80(sp)
10006456:	d2aa                	sw	a0,100(sp)
10006458:	10c8                	addi	a0,sp,100
1000645a:	12a12c23          	sw	a0,312(sp)
1000645e:	1088                	addi	a0,sp,96
10006460:	12a12e23          	sw	a0,316(sp)
10006464:	5586                	lw	a1,96(sp)
10006466:	5516                	lw	a0,100(sp)
10006468:	00b56d63          	bltu	a0,a1,10006482 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x17e>
1000646c:	a801                	j	1000647c <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x178>
1000646e:	4505                	li	a0,1
10006470:	d0aa                	sw	a0,96(sp)
10006472:	a021                	j	1000647a <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x176>
10006474:	4511                	li	a0,4
10006476:	d0aa                	sw	a0,96(sp)
10006478:	a009                	j	1000647a <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x176>
1000647a:	bfe9                	j	10006454 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x150>
1000647c:	5516                	lw	a0,100(sp)
1000647e:	ceaa                	sw	a0,92(sp)
10006480:	a021                	j	10006488 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x184>
10006482:	5506                	lw	a0,96(sp)
10006484:	ceaa                	sw	a0,92(sp)
10006486:	a009                	j	10006488 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x184>
10006488:	4676                	lw	a2,92(sp)
1000648a:	14c12023          	sw	a2,320(sp)
1000648e:	5582                	lw	a1,32(sp)
10006490:	5512                	lw	a0,36(sp)
10006492:	c12e                	sw	a1,128(sp)
10006494:	c32a                	sw	a0,132(sp)
10006496:	01e8                	addi	a0,sp,204
10006498:	010c                	addi	a1,sp,128
1000649a:	00001097          	auipc	ra,0x1
1000649e:	e68080e7          	jalr	-408(ra) # 10007302 <core::alloc::layout::Layout::repeat>
100064a2:	453e                	lw	a0,204(sp)
100064a4:	cd3d                	beqz	a0,10006522 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x21e>
100064a6:	a009                	j	100064a8 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x1a4>
100064a8:	45e2                	lw	a1,24(sp)
100064aa:	463e                	lw	a2,204(sp)
100064ac:	454e                	lw	a0,208(sp)
100064ae:	14c12223          	sw	a2,324(sp)
100064b2:	14a12423          	sw	a0,328(sp)
100064b6:	46de                	lw	a3,212(sp)
100064b8:	14d12623          	sw	a3,332(sp)
100064bc:	c3b2                	sw	a2,196(sp)
100064be:	c5aa                	sw	a0,200(sp)
100064c0:	461e                	lw	a2,196(sp)
100064c2:	452e                	lw	a0,200(sp)
100064c4:	14c12823          	sw	a2,336(sp)
100064c8:	14a12a23          	sw	a0,340(sp)
100064cc:	dcb2                	sw	a2,120(sp)
100064ce:	deaa                	sw	a0,124(sp)
100064d0:	4501                	li	a0,0
100064d2:	daaa                	sw	a0,116(sp)
100064d4:	56e6                	lw	a3,120(sp)
100064d6:	5676                	lw	a2,124(sp)
100064d8:	14d12c23          	sw	a3,344(sp)
100064dc:	14c12e23          	sw	a2,348(sp)
100064e0:	d6b6                	sw	a3,108(sp)
100064e2:	d8b2                	sw	a2,112(sp)
100064e4:	d4aa                	sw	a0,104(sp)
100064e6:	5636                	lw	a2,108(sp)
100064e8:	c032                	sw	a2,0(sp)
100064ea:	5546                	lw	a0,112(sp)
100064ec:	c22a                	sw	a0,4(sp)
100064ee:	16c12023          	sw	a2,352(sp)
100064f2:	16a12223          	sw	a0,356(sp)
100064f6:	5602                	lw	a2,32(sp)
100064f8:	5692                	lw	a3,36(sp)
100064fa:	1128                	addi	a0,sp,168
100064fc:	c42a                	sw	a0,8(sp)
100064fe:	00000097          	auipc	ra,0x0
10006502:	d66080e7          	jalr	-666(ra) # 10006264 <alloc::raw_vec::RawVecInner<A>::current_memory>
10006506:	4562                	lw	a0,24(sp)
10006508:	4582                	lw	a1,0(sp)
1000650a:	4612                	lw	a2,4(sp)
1000650c:	46a2                	lw	a3,8(sp)
1000650e:	00850713          	addi	a4,a0,8
10006512:	0968                	addi	a0,sp,156
10006514:	00000097          	auipc	ra,0x0
10006518:	bc2080e7          	jalr	-1086(ra) # 100060d6 <alloc::raw_vec::finish_grow>
1000651c:	457a                	lw	a0,156(sp)
1000651e:	cd21                	beqz	a0,10006576 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x272>
10006520:	a859                	j	100065b6 <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x2b2>
10006522:	1000b5b7          	lui	a1,0x1000b
10006526:	e1c5a683          	lw	a3,-484(a1) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
1000652a:	e1c58513          	addi	a0,a1,-484
1000652e:	4150                	lw	a2,4(a0)
10006530:	c3b6                	sw	a3,196(sp)
10006532:	c5b2                	sw	a2,200(sp)
10006534:	e1c5a583          	lw	a1,-484(a1)
10006538:	4148                	lw	a0,4(a0)
1000653a:	dcae                	sw	a1,120(sp)
1000653c:	deaa                	sw	a0,124(sp)
1000653e:	4505                	li	a0,1
10006540:	daaa                	sw	a0,116(sp)
10006542:	5666                	lw	a2,120(sp)
10006544:	55f6                	lw	a1,124(sp)
10006546:	18c12623          	sw	a2,396(sp)
1000654a:	18b12823          	sw	a1,400(sp)
1000654e:	cdb2                	sw	a2,216(sp)
10006550:	cfae                	sw	a1,220(sp)
10006552:	466e                	lw	a2,216(sp)
10006554:	45fe                	lw	a1,220(sp)
10006556:	d6b2                	sw	a2,108(sp)
10006558:	d8ae                	sw	a1,112(sp)
1000655a:	d4aa                	sw	a0,104(sp)
1000655c:	55b6                	lw	a1,108(sp)
1000655e:	5546                	lw	a0,112(sp)
10006560:	c52e                	sw	a1,136(sp)
10006562:	c72a                	sw	a0,140(sp)
10006564:	45aa                	lw	a1,136(sp)
10006566:	453a                	lw	a0,140(sp)
10006568:	18b12a23          	sw	a1,404(sp)
1000656c:	18a12c23          	sw	a0,408(sp)
10006570:	d42e                	sw	a1,40(sp)
10006572:	d62a                	sw	a0,44(sp)
10006574:	a8a5                	j	100065ec <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x2e8>
10006576:	45e2                	lw	a1,24(sp)
10006578:	560a                	lw	a2,160(sp)
1000657a:	551a                	lw	a0,164(sp)
1000657c:	16c12423          	sw	a2,360(sp)
10006580:	16a12623          	sw	a0,364(sp)
10006584:	cb32                	sw	a2,148(sp)
10006586:	cd2a                	sw	a0,152(sp)
10006588:	4501                	li	a0,0
1000658a:	c92a                	sw	a0,144(sp)
1000658c:	465a                	lw	a2,148(sp)
1000658e:	456a                	lw	a0,152(sp)
10006590:	16c12823          	sw	a2,368(sp)
10006594:	16a12a23          	sw	a0,372(sp)
10006598:	4576                	lw	a0,92(sp)
1000659a:	16a12c23          	sw	a0,376(sp)
1000659e:	c1d0                	sw	a2,4(a1)
100065a0:	c188                	sw	a0,0(a1)
100065a2:	1000b537          	lui	a0,0x1000b
100065a6:	e0c52583          	lw	a1,-500(a0) # 1000ae0c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x4>
100065aa:	e0c50513          	addi	a0,a0,-500
100065ae:	4148                	lw	a0,4(a0)
100065b0:	d42e                	sw	a1,40(sp)
100065b2:	d62a                	sw	a0,44(sp)
100065b4:	b3e1                	j	1000637c <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x78>
100065b6:	558a                	lw	a1,160(sp)
100065b8:	551a                	lw	a0,164(sp)
100065ba:	16b12e23          	sw	a1,380(sp)
100065be:	18a12023          	sw	a0,384(sp)
100065c2:	d1ae                	sw	a1,224(sp)
100065c4:	d3aa                	sw	a0,228(sp)
100065c6:	558e                	lw	a1,224(sp)
100065c8:	551e                	lw	a0,228(sp)
100065ca:	cb2e                	sw	a1,148(sp)
100065cc:	cd2a                	sw	a0,152(sp)
100065ce:	4505                	li	a0,1
100065d0:	c92a                	sw	a0,144(sp)
100065d2:	45da                	lw	a1,148(sp)
100065d4:	456a                	lw	a0,152(sp)
100065d6:	db2e                	sw	a1,180(sp)
100065d8:	dd2a                	sw	a0,184(sp)
100065da:	55da                	lw	a1,180(sp)
100065dc:	556a                	lw	a0,184(sp)
100065de:	18b12223          	sw	a1,388(sp)
100065e2:	18a12423          	sw	a0,392(sp)
100065e6:	d42e                	sw	a1,40(sp)
100065e8:	d62a                	sw	a0,44(sp)
100065ea:	a009                	j	100065ec <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x2e8>
100065ec:	a009                	j	100065ee <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x2ea>
100065ee:	b379                	j	1000637c <alloc::raw_vec::RawVecInner<A>::grow_amortized+0x78>

100065f0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>:
100065f0:	7115                	addi	sp,sp,-224
100065f2:	cf86                	sw	ra,220(sp)
100065f4:	87b2                	mv	a5,a2
100065f6:	862e                	mv	a2,a1
100065f8:	c632                	sw	a2,12(sp)
100065fa:	c82a                	sw	a0,16(sp)
100065fc:	1000b537          	lui	a0,0x1000b
10006600:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10006604:	e1c50513          	addi	a0,a0,-484
10006608:	4148                	lw	a0,4(a0)
1000660a:	00f10b23          	sb	a5,22(sp)
1000660e:	cc36                	sw	a3,24(sp)
10006610:	ce3a                	sw	a4,28(sp)
10006612:	d6b2                	sw	a2,108(sp)
10006614:	dcae                	sw	a1,120(sp)
10006616:	deaa                	sw	a0,124(sp)
10006618:	c12e                	sw	a1,128(sp)
1000661a:	c32a                	sw	a0,132(sp)
1000661c:	c52e                	sw	a1,136(sp)
1000661e:	c72a                	sw	a0,140(sp)
10006620:	c92e                	sw	a1,144(sp)
10006622:	cb2a                	sw	a0,148(sp)
10006624:	45e2                	lw	a1,24(sp)
10006626:	4572                	lw	a0,28(sp)
10006628:	da2e                	sw	a1,52(sp)
1000662a:	dc2a                	sw	a0,56(sp)
1000662c:	08e8                	addi	a0,sp,92
1000662e:	184c                	addi	a1,sp,52
10006630:	00001097          	auipc	ra,0x1
10006634:	cd2080e7          	jalr	-814(ra) # 10007302 <core::alloc::layout::Layout::repeat>
10006638:	4576                	lw	a0,92(sp)
1000663a:	cd1d                	beqz	a0,10006678 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x88>
1000663c:	a009                	j	1000663e <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x4e>
1000663e:	45f6                	lw	a1,92(sp)
10006640:	5506                	lw	a0,96(sp)
10006642:	cd2e                	sw	a1,152(sp)
10006644:	cf2a                	sw	a0,156(sp)
10006646:	5616                	lw	a2,100(sp)
10006648:	d132                	sw	a2,160(sp)
1000664a:	caae                	sw	a1,84(sp)
1000664c:	ccaa                	sw	a0,88(sp)
1000664e:	45d6                	lw	a1,84(sp)
10006650:	4566                	lw	a0,88(sp)
10006652:	d32e                	sw	a1,164(sp)
10006654:	d52a                	sw	a0,168(sp)
10006656:	d62e                	sw	a1,44(sp)
10006658:	d82a                	sw	a0,48(sp)
1000665a:	4501                	li	a0,0
1000665c:	d42a                	sw	a0,40(sp)
1000665e:	55b2                	lw	a1,44(sp)
10006660:	c22e                	sw	a1,4(sp)
10006662:	5542                	lw	a0,48(sp)
10006664:	c42a                	sw	a0,8(sp)
10006666:	d72e                	sw	a1,172(sp)
10006668:	d92a                	sw	a0,176(sp)
1000666a:	d02e                	sw	a1,32(sp)
1000666c:	d22a                	sw	a0,36(sp)
1000666e:	100c                	addi	a1,sp,32
10006670:	db2e                	sw	a1,180(sp)
10006672:	dd2a                	sw	a0,184(sp)
10006674:	c505                	beqz	a0,1000669c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xac>
10006676:	a83d                	j	100066b4 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xc4>
10006678:	45c2                	lw	a1,16(sp)
1000667a:	1000b637          	lui	a2,0x1000b
1000667e:	e1c62703          	lw	a4,-484(a2) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10006682:	e1c60513          	addi	a0,a2,-484
10006686:	4154                	lw	a3,4(a0)
10006688:	caba                	sw	a4,84(sp)
1000668a:	ccb6                	sw	a3,88(sp)
1000668c:	e1c62603          	lw	a2,-484(a2)
10006690:	4148                	lw	a0,4(a0)
10006692:	c1d0                	sw	a2,4(a1)
10006694:	c588                	sw	a0,8(a1)
10006696:	4505                	li	a0,1
10006698:	c188                	sw	a0,0(a1)
1000669a:	a0c1                	j	1000675a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
1000669c:	45c2                	lw	a1,16(sp)
1000669e:	0828                	addi	a0,sp,24
100066a0:	df2a                	sw	a0,188(sp)
100066a2:	4562                	lw	a0,24(sp)
100066a4:	d4aa                	sw	a0,104(sp)
100066a6:	5626                	lw	a2,104(sp)
100066a8:	c1b2                	sw	a2,192(sp)
100066aa:	4501                	li	a0,0
100066ac:	c1c8                	sw	a0,4(a1)
100066ae:	c590                	sw	a2,8(a1)
100066b0:	c188                	sw	a0,0(a1)
100066b2:	a039                	j	100066c0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
100066b4:	4522                	lw	a0,8(sp)
100066b6:	100c                	addi	a1,sp,32
100066b8:	c3ae                	sw	a1,196(sp)
100066ba:	00054b63          	bltz	a0,100066d0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xe0>
100066be:	a021                	j	100066c6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd6>
100066c0:	40fe                	lw	ra,220(sp)
100066c2:	612d                	addi	sp,sp,224
100066c4:	8082                	ret
100066c6:	01614503          	lbu	a0,22(sp)
100066ca:	8905                	andi	a0,a0,1
100066cc:	c50d                	beqz	a0,100066f6 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x106>
100066ce:	a83d                	j	1000670c <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x11c>
100066d0:	45c2                	lw	a1,16(sp)
100066d2:	1000b537          	lui	a0,0x1000b
100066d6:	e1c52603          	lw	a2,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100066da:	e1c50513          	addi	a0,a0,-484
100066de:	4148                	lw	a0,4(a0)
100066e0:	de32                	sw	a2,60(sp)
100066e2:	c0aa                	sw	a0,64(sp)
100066e4:	5672                	lw	a2,60(sp)
100066e6:	4506                	lw	a0,64(sp)
100066e8:	cbb2                	sw	a2,212(sp)
100066ea:	cdaa                	sw	a0,216(sp)
100066ec:	c1d0                	sw	a2,4(a1)
100066ee:	c588                	sw	a0,8(a1)
100066f0:	4505                	li	a0,1
100066f2:	c188                	sw	a0,0(a1)
100066f4:	a095                	j	10006758 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
100066f6:	4622                	lw	a2,8(sp)
100066f8:	4592                	lw	a1,4(sp)
100066fa:	01710513          	addi	a0,sp,23
100066fe:	00001097          	auipc	ra,0x1
10006702:	40c080e7          	jalr	1036(ra) # 10007b0a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>
10006706:	c2aa                	sw	a0,68(sp)
10006708:	c4ae                	sw	a1,72(sp)
1000670a:	a821                	j	10006722 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
1000670c:	4622                	lw	a2,8(sp)
1000670e:	4592                	lw	a1,4(sp)
10006710:	01710513          	addi	a0,sp,23
10006714:	00001097          	auipc	ra,0x1
10006718:	3bc080e7          	jalr	956(ra) # 10007ad0 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>
1000671c:	c2aa                	sw	a0,68(sp)
1000671e:	c4ae                	sw	a1,72(sp)
10006720:	a009                	j	10006722 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x132>
10006722:	4516                	lw	a0,68(sp)
10006724:	cd11                	beqz	a0,10006740 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x150>
10006726:	a009                	j	10006728 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x138>
10006728:	45c2                	lw	a1,16(sp)
1000672a:	4632                	lw	a2,12(sp)
1000672c:	4516                	lw	a0,68(sp)
1000672e:	46a6                	lw	a3,72(sp)
10006730:	c5aa                	sw	a0,200(sp)
10006732:	c7b6                	sw	a3,204(sp)
10006734:	c9aa                	sw	a0,208(sp)
10006736:	c1d0                	sw	a2,4(a1)
10006738:	c588                	sw	a0,8(a1)
1000673a:	4501                	li	a0,0
1000673c:	c188                	sw	a0,0(a1)
1000673e:	b749                	j	100066c0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>
10006740:	45c2                	lw	a1,16(sp)
10006742:	4522                	lw	a0,8(sp)
10006744:	4612                	lw	a2,4(sp)
10006746:	c6b2                	sw	a2,76(sp)
10006748:	c8aa                	sw	a0,80(sp)
1000674a:	4636                	lw	a2,76(sp)
1000674c:	4546                	lw	a0,80(sp)
1000674e:	c1d0                	sw	a2,4(a1)
10006750:	c588                	sw	a0,8(a1)
10006752:	4505                	li	a0,1
10006754:	c188                	sw	a0,0(a1)
10006756:	a009                	j	10006758 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x168>
10006758:	a009                	j	1000675a <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0x16a>
1000675a:	b79d                	j	100066c0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in+0xd0>

1000675c <alloc::raw_vec::RawVecInner<A>::with_capacity_in>:
1000675c:	7159                	addi	sp,sp,-112
1000675e:	d686                	sw	ra,108(sp)
10006760:	c436                	sw	a3,8(sp)
10006762:	8732                	mv	a4,a2
10006764:	c63a                	sw	a4,12(sp)
10006766:	86ae                	mv	a3,a1
10006768:	c836                	sw	a3,16(sp)
1000676a:	85aa                	mv	a1,a0
1000676c:	ca2e                	sw	a1,20(sp)
1000676e:	dc2e                	sw	a1,56(sp)
10006770:	c0b6                	sw	a3,64(sp)
10006772:	c2ba                	sw	a4,68(sp)
10006774:	4601                	li	a2,0
10006776:	c4b2                	sw	a2,72(sp)
10006778:	c6b2                	sw	a2,76(sp)
1000677a:	0828                	addi	a0,sp,24
1000677c:	00000097          	auipc	ra,0x0
10006780:	e74080e7          	jalr	-396(ra) # 100065f0 <alloc::raw_vec::RawVecInner<A>::try_allocate_in>
10006784:	4562                	lw	a0,24(sp)
10006786:	e10d                	bnez	a0,100067a8 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x4c>
10006788:	a009                	j	1000678a <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x2e>
1000678a:	4532                	lw	a0,12(sp)
1000678c:	45c2                	lw	a1,16(sp)
1000678e:	46f2                	lw	a3,28(sp)
10006790:	5602                	lw	a2,32(sp)
10006792:	d236                	sw	a3,36(sp)
10006794:	d432                	sw	a2,40(sp)
10006796:	1050                	addi	a2,sp,36
10006798:	c8b2                	sw	a2,80(sp)
1000679a:	d62e                	sw	a1,44(sp)
1000679c:	d82a                	sw	a0,48(sp)
1000679e:	106c                	addi	a1,sp,44
100067a0:	caae                	sw	a1,84(sp)
100067a2:	ccaa                	sw	a0,88(sp)
100067a4:	c919                	beqz	a0,100067ba <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x5e>
100067a6:	a829                	j	100067c0 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x64>
100067a8:	4622                	lw	a2,8(sp)
100067aa:	4572                	lw	a0,28(sp)
100067ac:	5582                	lw	a1,32(sp)
100067ae:	d2aa                	sw	a0,100(sp)
100067b0:	d4ae                	sw	a1,104(sp)
100067b2:	00001097          	auipc	ra,0x1
100067b6:	7fc080e7          	jalr	2044(ra) # 10007fae <alloc::raw_vec::handle_error>
100067ba:	557d                	li	a0,-1
100067bc:	da2a                	sw	a0,52(sp)
100067be:	a029                	j	100067c8 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
100067c0:	5512                	lw	a0,36(sp)
100067c2:	ceaa                	sw	a0,92(sp)
100067c4:	da2a                	sw	a0,52(sp)
100067c6:	a009                	j	100067c8 <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x6c>
100067c8:	45d2                	lw	a1,20(sp)
100067ca:	5552                	lw	a0,52(sp)
100067cc:	00b53533          	sltu	a0,a0,a1
100067d0:	00154513          	xori	a0,a0,1
100067d4:	c22a                	sw	a0,4(sp)
100067d6:	06a101a3          	sb	a0,99(sp)
100067da:	a009                	j	100067dc <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x80>
100067dc:	4512                	lw	a0,4(sp)
100067de:	8905                	andi	a0,a0,1
100067e0:	fffff097          	auipc	ra,0xfffff
100067e4:	4a2080e7          	jalr	1186(ra) # 10005c82 <core::hint::assert_unchecked::precondition_check>
100067e8:	a009                	j	100067ea <alloc::raw_vec::RawVecInner<A>::with_capacity_in+0x8e>
100067ea:	5512                	lw	a0,36(sp)
100067ec:	55a2                	lw	a1,40(sp)
100067ee:	50b6                	lw	ra,108(sp)
100067f0:	6165                	addi	sp,sp,112
100067f2:	8082                	ret

100067f4 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
100067f4:	7179                	addi	sp,sp,-48
100067f6:	d606                	sw	ra,44(sp)
100067f8:	c82a                	sw	a0,16(sp)
100067fa:	ca2e                	sw	a1,20(sp)
100067fc:	cc32                	sw	a2,24(sp)
100067fe:	ce36                	sw	a3,28(sp)
10006800:	d03a                	sw	a4,32(sp)
10006802:	00000097          	auipc	ra,0x0
10006806:	b02080e7          	jalr	-1278(ra) # 10006304 <alloc::raw_vec::RawVecInner<A>::grow_amortized>
1000680a:	c42a                	sw	a0,8(sp)
1000680c:	c62e                	sw	a1,12(sp)
1000680e:	4522                	lw	a0,8(sp)
10006810:	800005b7          	lui	a1,0x80000
10006814:	0585                	addi	a1,a1,1 # 80000001 <__sstack+0x6ffc0001>
10006816:	00b50f63          	beq	a0,a1,10006834 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x40>
1000681a:	a009                	j	1000681c <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x28>
1000681c:	4522                	lw	a0,8(sp)
1000681e:	45b2                	lw	a1,12(sp)
10006820:	d22a                	sw	a0,36(sp)
10006822:	d42e                	sw	a1,40(sp)
10006824:	1000d637          	lui	a2,0x1000d
10006828:	9dc60613          	addi	a2,a2,-1572 # 1000c9dc <.Lanon.ef149362b001559357a31a3a3c49e7ca.34>
1000682c:	00001097          	auipc	ra,0x1
10006830:	782080e7          	jalr	1922(ra) # 10007fae <alloc::raw_vec::handle_error>
10006834:	50b2                	lw	ra,44(sp)
10006836:	6145                	addi	sp,sp,48
10006838:	8082                	ret

1000683a <<I as core::iter::traits::collect::IntoIterator>::into_iter>:
1000683a:	1141                	addi	sp,sp,-16
1000683c:	c62e                	sw	a1,12(sp)
1000683e:	85aa                	mv	a1,a0
10006840:	4532                	lw	a0,12(sp)
10006842:	4550                	lw	a2,12(a0)
10006844:	c5d0                	sw	a2,12(a1)
10006846:	4510                	lw	a2,8(a0)
10006848:	c590                	sw	a2,8(a1)
1000684a:	4150                	lw	a2,4(a0)
1000684c:	c1d0                	sw	a2,4(a1)
1000684e:	4108                	lw	a0,0(a0)
10006850:	c188                	sw	a0,0(a1)
10006852:	0141                	addi	sp,sp,16
10006854:	8082                	ret

10006856 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop>:
10006856:	1101                	addi	sp,sp,-32
10006858:	ca2a                	sw	a0,20(sp)
1000685a:	414c                	lw	a1,4(a0)
1000685c:	cc2e                	sw	a1,24(sp)
1000685e:	4508                	lw	a0,8(a0)
10006860:	c62a                	sw	a0,12(sp)
10006862:	ce2a                	sw	a0,28(sp)
10006864:	4501                	li	a0,0
10006866:	c82a                	sw	a0,16(sp)
10006868:	a009                	j	1000686a <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
1000686a:	45b2                	lw	a1,12(sp)
1000686c:	4542                	lw	a0,16(sp)
1000686e:	00b50763          	beq	a0,a1,1000687c <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x26>
10006872:	a009                	j	10006874 <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x1e>
10006874:	4542                	lw	a0,16(sp)
10006876:	0505                	addi	a0,a0,1
10006878:	c82a                	sw	a0,16(sp)
1000687a:	bfc5                	j	1000686a <<alloc::vec::Vec<T,A> as core::ops::drop::Drop>::drop+0x14>
1000687c:	6105                	addi	sp,sp,32
1000687e:	8082                	ret

10006880 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
10006880:	7139                	addi	sp,sp,-64
10006882:	de06                	sw	ra,60(sp)
10006884:	c02a                	sw	a0,0(sp)
10006886:	cc2a                	sw	a0,24(sp)
10006888:	4108                	lw	a0,0(a0)
1000688a:	c22a                	sw	a0,4(sp)
1000688c:	ce2a                	sw	a0,28(sp)
1000688e:	d02a                	sw	a0,32(sp)
10006890:	4521                	li	a0,8
10006892:	d22a                	sw	a0,36(sp)
10006894:	5512                	lw	a0,36(sp)
10006896:	c42a                	sw	a0,8(sp)
10006898:	d42a                	sw	a0,40(sp)
1000689a:	4511                	li	a0,4
1000689c:	d62a                	sw	a0,44(sp)
1000689e:	5532                	lw	a0,44(sp)
100068a0:	c62a                	sw	a0,12(sp)
100068a2:	d82a                	sw	a0,48(sp)
100068a4:	a009                	j	100068a6 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x26>
100068a6:	45b2                	lw	a1,12(sp)
100068a8:	4522                	lw	a0,8(sp)
100068aa:	00001097          	auipc	ra,0x1
100068ae:	a20080e7          	jalr	-1504(ra) # 100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100068b2:	a009                	j	100068b4 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x34>
100068b4:	4522                	lw	a0,8(sp)
100068b6:	45b2                	lw	a1,12(sp)
100068b8:	ca2a                	sw	a0,20(sp)
100068ba:	c82e                	sw	a1,16(sp)
100068bc:	080c                	addi	a1,sp,16
100068be:	da2e                	sw	a1,52(sp)
100068c0:	e509                	bnez	a0,100068ca <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
100068c2:	a009                	j	100068c4 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>
100068c4:	50f2                	lw	ra,60(sp)
100068c6:	6121                	addi	sp,sp,64
100068c8:	8082                	ret
100068ca:	4592                	lw	a1,4(sp)
100068cc:	4502                	lw	a0,0(sp)
100068ce:	0511                	addi	a0,a0,4
100068d0:	dc2e                	sw	a1,56(sp)
100068d2:	4642                	lw	a2,16(sp)
100068d4:	46d2                	lw	a3,20(sp)
100068d6:	00001097          	auipc	ra,0x1
100068da:	1b6080e7          	jalr	438(ra) # 10007a8c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
100068de:	b7dd                	j	100068c4 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x44>

100068e0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>:
100068e0:	715d                	addi	sp,sp,-80
100068e2:	c686                	sw	ra,76(sp)
100068e4:	c42a                	sw	a0,8(sp)
100068e6:	d02a                	sw	a0,32(sp)
100068e8:	410c                	lw	a1,0(a0)
100068ea:	c62e                	sw	a1,12(sp)
100068ec:	4148                	lw	a0,4(a0)
100068ee:	d22e                	sw	a1,36(sp)
100068f0:	d42a                	sw	a0,40(sp)
100068f2:	d62e                	sw	a1,44(sp)
100068f4:	d82a                	sw	a0,48(sp)
100068f6:	414c                	lw	a1,4(a0)
100068f8:	da2e                	sw	a1,52(sp)
100068fa:	55d2                	lw	a1,52(sp)
100068fc:	c82e                	sw	a1,16(sp)
100068fe:	dc2e                	sw	a1,56(sp)
10006900:	4508                	lw	a0,8(a0)
10006902:	de2a                	sw	a0,60(sp)
10006904:	5572                	lw	a0,60(sp)
10006906:	ca2a                	sw	a0,20(sp)
10006908:	c0aa                	sw	a0,64(sp)
1000690a:	a009                	j	1000690c <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x2c>
1000690c:	45d2                	lw	a1,20(sp)
1000690e:	4542                	lw	a0,16(sp)
10006910:	00001097          	auipc	ra,0x1
10006914:	9ba080e7          	jalr	-1606(ra) # 100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
10006918:	a009                	j	1000691a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x3a>
1000691a:	4542                	lw	a0,16(sp)
1000691c:	45d2                	lw	a1,20(sp)
1000691e:	ce2a                	sw	a0,28(sp)
10006920:	cc2e                	sw	a1,24(sp)
10006922:	082c                	addi	a1,sp,24
10006924:	c2ae                	sw	a1,68(sp)
10006926:	e509                	bnez	a0,10006930 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x50>
10006928:	a009                	j	1000692a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>
1000692a:	40b6                	lw	ra,76(sp)
1000692c:	6161                	addi	sp,sp,80
1000692e:	8082                	ret
10006930:	45b2                	lw	a1,12(sp)
10006932:	4522                	lw	a0,8(sp)
10006934:	0521                	addi	a0,a0,8
10006936:	c4ae                	sw	a1,72(sp)
10006938:	4662                	lw	a2,24(sp)
1000693a:	46f2                	lw	a3,28(sp)
1000693c:	00001097          	auipc	ra,0x1
10006940:	150080e7          	jalr	336(ra) # 10007a8c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>
10006944:	b7dd                	j	1000692a <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop+0x4a>

10006946 <<alloc::string::String as core::convert::From<&str>>::from>:
10006946:	7179                	addi	sp,sp,-48
10006948:	d606                	sw	ra,44(sp)
1000694a:	c42a                	sw	a0,8(sp)
1000694c:	cc2e                	sw	a1,24(sp)
1000694e:	ce32                	sw	a2,28(sp)
10006950:	d22e                	sw	a1,36(sp)
10006952:	d432                	sw	a2,40(sp)
10006954:	0068                	addi	a0,sp,12
10006956:	00001097          	auipc	ra,0x1
1000695a:	adc080e7          	jalr	-1316(ra) # 10007432 <<T as alloc::slice::hack::ConvertVec>::to_vec>
1000695e:	45a2                	lw	a1,8(sp)
10006960:	4552                	lw	a0,20(sp)
10006962:	c588                	sw	a0,8(a1)
10006964:	4542                	lw	a0,16(sp)
10006966:	c1c8                	sw	a0,4(a1)
10006968:	4532                	lw	a0,12(sp)
1000696a:	c188                	sw	a0,0(a1)
1000696c:	50b2                	lw	ra,44(sp)
1000696e:	6145                	addi	sp,sp,48
10006970:	8082                	ret

10006972 <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
10006972:	1141                	addi	sp,sp,-16
10006974:	c606                	sw	ra,12(sp)
10006976:	c42a                	sw	a0,8(sp)
10006978:	4605                	li	a2,1
1000697a:	85b2                	mv	a1,a2
1000697c:	00000097          	auipc	ra,0x0
10006980:	8a6080e7          	jalr	-1882(ra) # 10006222 <alloc::raw_vec::RawVecInner<A>::deallocate>
10006984:	40b2                	lw	ra,12(sp)
10006986:	0141                	addi	sp,sp,16
10006988:	8082                	ret

1000698a <<alloc::raw_vec::RawVec<T,A> as core::ops::drop::Drop>::drop>:
1000698a:	1141                	addi	sp,sp,-16
1000698c:	c606                	sw	ra,12(sp)
1000698e:	c42a                	sw	a0,8(sp)
10006990:	4591                	li	a1,4
10006992:	02000613          	li	a2,32
10006996:	00000097          	auipc	ra,0x0
1000699a:	88c080e7          	jalr	-1908(ra) # 10006222 <alloc::raw_vec::RawVecInner<A>::deallocate>
1000699e:	40b2                	lw	ra,12(sp)
100069a0:	0141                	addi	sp,sp,16
100069a2:	8082                	ret

100069a4 <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place>:
100069a4:	7175                	addi	sp,sp,-144
100069a6:	c706                	sw	ra,140(sp)
100069a8:	ca2e                	sw	a1,20(sp)
100069aa:	c82a                	sw	a0,16(sp)
100069ac:	c8aa                	sw	a0,80(sp)
100069ae:	caae                	sw	a1,84(sp)
100069b0:	ccb2                	sw	a2,88(sp)
100069b2:	1000d5b7          	lui	a1,0x1000d
100069b6:	a1058593          	addi	a1,a1,-1520 # 1000ca10 <.Lanon.ef149362b001559357a31a3a3c49e7ca.36>
100069ba:	ceae                	sw	a1,92(sp)
100069bc:	4585                	li	a1,1
100069be:	d0ae                	sw	a1,96(sp)
100069c0:	fffff097          	auipc	ra,0xfffff
100069c4:	2fe080e7          	jalr	766(ra) # 10005cbe <core::iter::adapters::zip::TrustedRandomAccessNoCoerce::size>
100069c8:	45d2                	lw	a1,20(sp)
100069ca:	862a                	mv	a2,a0
100069cc:	cc32                	sw	a2,24(sp)
100069ce:	d2aa                	sw	a0,100(sp)
100069d0:	c6ae                	sw	a1,76(sp)
100069d2:	4581                	li	a1,0
100069d4:	d4ae                	sw	a1,104(sp)
100069d6:	d6aa                	sw	a0,108(sp)
100069d8:	ce2e                	sw	a1,28(sp)
100069da:	d02a                	sw	a0,32(sp)
100069dc:	a009                	j	100069de <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place+0x3a>
100069de:	0868                	addi	a0,sp,28
100069e0:	d8aa                	sw	a0,112(sp)
100069e2:	daaa                	sw	a0,116(sp)
100069e4:	1008                	addi	a0,sp,32
100069e6:	dcaa                	sw	a0,120(sp)
100069e8:	4572                	lw	a0,28(sp)
100069ea:	5582                	lw	a1,32(sp)
100069ec:	00b56963          	bltu	a0,a1,100069fe <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place+0x5a>
100069f0:	a009                	j	100069f2 <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place+0x4e>
100069f2:	4562                	lw	a0,24(sp)
100069f4:	45b6                	lw	a1,76(sp)
100069f6:	deae                	sw	a1,124(sp)
100069f8:	40ba                	lw	ra,140(sp)
100069fa:	6149                	addi	sp,sp,144
100069fc:	8082                	ret
100069fe:	4572                	lw	a0,28(sp)
10006a00:	c22a                	sw	a0,4(sp)
10006a02:	c12a                	sw	a0,128(sp)
10006a04:	4585                	li	a1,1
10006a06:	c42e                	sw	a1,8(sp)
10006a08:	fffff097          	auipc	ra,0xfffff
10006a0c:	cec080e7          	jalr	-788(ra) # 100056f4 <<usize as core::iter::range::Step>::forward_unchecked>
10006a10:	4692                	lw	a3,4(sp)
10006a12:	4622                	lw	a2,8(sp)
10006a14:	45c2                	lw	a1,16(sp)
10006a16:	872a                	mv	a4,a0
10006a18:	4552                	lw	a0,20(sp)
10006a1a:	ce3a                	sw	a4,28(sp)
10006a1c:	d436                	sw	a3,40(sp)
10006a1e:	d232                	sw	a2,36(sp)
10006a20:	5622                	lw	a2,40(sp)
10006a22:	c332                	sw	a2,132(sp)
10006a24:	00561693          	slli	a3,a2,0x5
10006a28:	9536                	add	a0,a0,a3
10006a2a:	c62a                	sw	a0,12(sp)
10006a2c:	c52a                	sw	a0,136(sp)
10006a2e:	1068                	addi	a0,sp,44
10006a30:	fffff097          	auipc	ra,0xfffff
10006a34:	c04080e7          	jalr	-1020(ra) # 10005634 <<core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::__iterator_get_unchecked>
10006a38:	4532                	lw	a0,12(sp)
10006a3a:	45a6                	lw	a1,72(sp)
10006a3c:	cd4c                	sw	a1,28(a0)
10006a3e:	4596                	lw	a1,68(sp)
10006a40:	cd0c                	sw	a1,24(a0)
10006a42:	4586                	lw	a1,64(sp)
10006a44:	c94c                	sw	a1,20(a0)
10006a46:	55f2                	lw	a1,60(sp)
10006a48:	c90c                	sw	a1,16(a0)
10006a4a:	55e2                	lw	a1,56(sp)
10006a4c:	c54c                	sw	a1,12(a0)
10006a4e:	55d2                	lw	a1,52(sp)
10006a50:	c50c                	sw	a1,8(a0)
10006a52:	55c2                	lw	a1,48(sp)
10006a54:	c14c                	sw	a1,4(a0)
10006a56:	55b2                	lw	a1,44(sp)
10006a58:	c10c                	sw	a1,0(a0)
10006a5a:	02050513          	addi	a0,a0,32
10006a5e:	c6aa                	sw	a0,76(sp)
10006a60:	bfbd                	j	100069de <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place+0x3a>

10006a62 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
10006a62:	1101                	addi	sp,sp,-32
10006a64:	ce06                	sw	ra,28(sp)
10006a66:	ca2a                	sw	a0,20(sp)
10006a68:	cc2e                	sw	a1,24(sp)
10006a6a:	c62a                	sw	a0,12(sp)
10006a6c:	c82e                	sw	a1,16(sp)
10006a6e:	4532                	lw	a0,12(sp)
10006a70:	45c2                	lw	a1,16(sp)
10006a72:	45cc                	lw	a1,12(a1)
10006a74:	9582                	jalr	a1
10006a76:	0068                	addi	a0,sp,12
10006a78:	00000097          	auipc	ra,0x0
10006a7c:	e68080e7          	jalr	-408(ra) # 100068e0 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10006a80:	40f2                	lw	ra,28(sp)
10006a82:	6105                	addi	sp,sp,32
10006a84:	8082                	ret

10006a86 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>:
10006a86:	1141                	addi	sp,sp,-16
10006a88:	c606                	sw	ra,12(sp)
10006a8a:	c42a                	sw	a0,8(sp)
10006a8c:	c22a                	sw	a0,4(sp)
10006a8e:	4592                	lw	a1,4(sp)
10006a90:	4188                	lw	a0,0(a1)
10006a92:	41cc                	lw	a1,4(a1)
10006a94:	00000097          	auipc	ra,0x0
10006a98:	fce080e7          	jalr	-50(ra) # 10006a62 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10006a9c:	0048                	addi	a0,sp,4
10006a9e:	00000097          	auipc	ra,0x0
10006aa2:	de2080e7          	jalr	-542(ra) # 10006880 <<alloc::boxed::Box<T,A> as core::ops::drop::Drop>::drop>
10006aa6:	40b2                	lw	ra,12(sp)
10006aa8:	0141                	addi	sp,sp,16
10006aaa:	8082                	ret

10006aac <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter>:
10006aac:	711d                	addi	sp,sp,-96
10006aae:	c02a                	sw	a0,0(sp)
10006ab0:	4588                	lw	a0,8(a1)
10006ab2:	c82a                	sw	a0,16(sp)
10006ab4:	41c8                	lw	a0,4(a1)
10006ab6:	c62a                	sw	a0,12(sp)
10006ab8:	4188                	lw	a0,0(a1)
10006aba:	c42a                	sw	a0,8(sp)
10006abc:	080c                	addi	a1,sp,16
10006abe:	0028                	addi	a0,sp,8
10006ac0:	d02a                	sw	a0,32(sp)
10006ac2:	d22a                	sw	a0,36(sp)
10006ac4:	d42e                	sw	a1,40(sp)
10006ac6:	d62a                	sw	a0,44(sp)
10006ac8:	d82a                	sw	a0,48(sp)
10006aca:	4532                	lw	a0,12(sp)
10006acc:	c22a                	sw	a0,4(sp)
10006ace:	da2a                	sw	a0,52(sp)
10006ad0:	dc2a                	sw	a0,56(sp)
10006ad2:	de2a                	sw	a0,60(sp)
10006ad4:	a009                	j	10006ad6 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x2a>
10006ad6:	4512                	lw	a0,4(sp)
10006ad8:	002c                	addi	a1,sp,8
10006ada:	c0ae                	sw	a1,64(sp)
10006adc:	c2ae                	sw	a1,68(sp)
10006ade:	45c2                	lw	a1,16(sp)
10006ae0:	c4ae                	sw	a1,72(sp)
10006ae2:	0596                	slli	a1,a1,0x5
10006ae4:	952e                	add	a0,a0,a1
10006ae6:	ca2a                	sw	a0,20(sp)
10006ae8:	a009                	j	10006aea <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x3e>
10006aea:	0028                	addi	a0,sp,8
10006aec:	c6aa                	sw	a0,76(sp)
10006aee:	c8aa                	sw	a0,80(sp)
10006af0:	caaa                	sw	a0,84(sp)
10006af2:	02000513          	li	a0,32
10006af6:	ccaa                	sw	a0,88(sp)
10006af8:	a009                	j	10006afa <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x4e>
10006afa:	4522                	lw	a0,8(sp)
10006afc:	ceaa                	sw	a0,92(sp)
10006afe:	cc2a                	sw	a0,24(sp)
10006b00:	a009                	j	10006b02 <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter+0x56>
10006b02:	4582                	lw	a1,0(sp)
10006b04:	4612                	lw	a2,4(sp)
10006b06:	46e2                	lw	a3,24(sp)
10006b08:	4552                	lw	a0,20(sp)
10006b0a:	c190                	sw	a2,0(a1)
10006b0c:	c594                	sw	a3,8(a1)
10006b0e:	c1d0                	sw	a2,4(a1)
10006b10:	c5c8                	sw	a0,12(a1)
10006b12:	6125                	addi	sp,sp,96
10006b14:	8082                	ret

10006b16 <<alloc::vec::Vec<T> as core::iter::traits::collect::FromIterator<T>>::from_iter>:
10006b16:	1101                	addi	sp,sp,-32
10006b18:	ce06                	sw	ra,28(sp)
10006b1a:	c432                	sw	a2,8(sp)
10006b1c:	c02a                	sw	a0,0(sp)
10006b1e:	0068                	addi	a0,sp,12
10006b20:	c22a                	sw	a0,4(sp)
10006b22:	00000097          	auipc	ra,0x0
10006b26:	d18080e7          	jalr	-744(ra) # 1000683a <<I as core::iter::traits::collect::IntoIterator>::into_iter>
10006b2a:	4502                	lw	a0,0(sp)
10006b2c:	4592                	lw	a1,4(sp)
10006b2e:	4622                	lw	a2,8(sp)
10006b30:	fffff097          	auipc	ra,0xfffff
10006b34:	4b4080e7          	jalr	1204(ra) # 10005fe4 <alloc::vec::in_place_collect::<impl alloc::vec::spec_from_iter::SpecFromIter<T,I> for alloc::vec::Vec<T>>::from_iter>
10006b38:	40f2                	lw	ra,28(sp)
10006b3a:	6105                	addi	sp,sp,32
10006b3c:	8082                	ret

10006b3e <<core::iter::adapters::map::Map<I,F> as core::iter::adapters::SourceIter>::as_inner>:
10006b3e:	1141                	addi	sp,sp,-16
10006b40:	c606                	sw	ra,12(sp)
10006b42:	c42a                	sw	a0,8(sp)
10006b44:	00001097          	auipc	ra,0x1
10006b48:	042080e7          	jalr	66(ra) # 10007b86 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::adapters::SourceIter>::as_inner>
10006b4c:	40b2                	lw	ra,12(sp)
10006b4e:	0141                	addi	sp,sp,16
10006b50:	8082                	ret

10006b52 <freertos_rust::task::TaskPriority::to_freertos>:
10006b52:	1141                	addi	sp,sp,-16
10006b54:	c62a                	sw	a0,12(sp)
10006b56:	00054503          	lbu	a0,0(a0)
10006b5a:	0141                	addi	sp,sp,16
10006b5c:	8082                	ret

10006b5e <freertos_rust::task::TaskBuilder::name>:
10006b5e:	1101                	addi	sp,sp,-32
10006b60:	ce06                	sw	ra,28(sp)
10006b62:	c02a                	sw	a0,0(sp)
10006b64:	c82a                	sw	a0,16(sp)
10006b66:	ca2e                	sw	a1,20(sp)
10006b68:	cc32                	sw	a2,24(sp)
10006b6a:	1000d6b7          	lui	a3,0x1000d
10006b6e:	a7c68693          	addi	a3,a3,-1412 # 1000ca7c <.Lanon.ef149362b001559357a31a3a3c49e7ca.44>
10006b72:	0048                	addi	a0,sp,4
10006b74:	fffff097          	auipc	ra,0xfffff
10006b78:	2da080e7          	jalr	730(ra) # 10005e4e <<T as core::convert::Into<U>>::into>
10006b7c:	4502                	lw	a0,0(sp)
10006b7e:	fffff097          	auipc	ra,0xfffff
10006b82:	008080e7          	jalr	8(ra) # 10005b86 <core::ptr::drop_in_place<alloc::string::String>>
10006b86:	4502                	lw	a0,0(sp)
10006b88:	45b2                	lw	a1,12(sp)
10006b8a:	c50c                	sw	a1,8(a0)
10006b8c:	45a2                	lw	a1,8(sp)
10006b8e:	c14c                	sw	a1,4(a0)
10006b90:	4592                	lw	a1,4(sp)
10006b92:	c10c                	sw	a1,0(a0)
10006b94:	40f2                	lw	ra,28(sp)
10006b96:	6105                	addi	sp,sp,32
10006b98:	8082                	ret

10006b9a <freertos_rust::task::TaskBuilder::priority>:
10006b9a:	1141                	addi	sp,sp,-16
10006b9c:	c42a                	sw	a0,8(sp)
10006b9e:	00b107a3          	sb	a1,15(sp)
10006ba2:	00b50723          	sb	a1,14(a0)
10006ba6:	0141                	addi	sp,sp,16
10006ba8:	8082                	ret

10006baa <freertos_rust::task::Task::new>:
10006baa:	1101                	addi	sp,sp,-32
10006bac:	ce06                	sw	ra,28(sp)
10006bae:	c62a                	sw	a0,12(sp)
10006bb0:	1000d5b7          	lui	a1,0x1000d
10006bb4:	a8c58593          	addi	a1,a1,-1396 # 1000ca8c <.Lanon.ef149362b001559357a31a3a3c49e7ca.45>
10006bb8:	1000d6b7          	lui	a3,0x1000d
10006bbc:	a9868693          	addi	a3,a3,-1384 # 1000ca98 <.Lanon.ef149362b001559357a31a3a3c49e7ca.46>
10006bc0:	0808                	addi	a0,sp,16
10006bc2:	4625                	li	a2,9
10006bc4:	fffff097          	auipc	ra,0xfffff
10006bc8:	28a080e7          	jalr	650(ra) # 10005e4e <<T as core::convert::Into<U>>::into>
10006bcc:	45b2                	lw	a1,12(sp)
10006bce:	4562                	lw	a0,24(sp)
10006bd0:	c588                	sw	a0,8(a1)
10006bd2:	4552                	lw	a0,20(sp)
10006bd4:	c1c8                	sw	a0,4(a1)
10006bd6:	4542                	lw	a0,16(sp)
10006bd8:	c188                	sw	a0,0(a1)
10006bda:	40000513          	li	a0,1024
10006bde:	00a59623          	sh	a0,12(a1)
10006be2:	4505                	li	a0,1
10006be4:	00a58723          	sb	a0,14(a1)
10006be8:	40f2                	lw	ra,28(sp)
10006bea:	6105                	addi	sp,sp,32
10006bec:	8082                	ret

10006bee <freertos_rust::task::Task::spawn_inner>:
10006bee:	7171                	addi	sp,sp,-176
10006bf0:	d706                	sw	ra,172(sp)
10006bf2:	d43e                	sw	a5,40(sp)
10006bf4:	d63a                	sw	a4,44(sp)
10006bf6:	d236                	sw	a3,36(sp)
10006bf8:	ca32                	sw	a2,20(sp)
10006bfa:	c82e                	sw	a1,16(sp)
10006bfc:	c62a                	sw	a0,12(sp)
10006bfe:	030109a3          	sb	a6,51(sp)
10006c02:	c2ae                	sw	a1,68(sp)
10006c04:	c4b2                	sw	a2,72(sp)
10006c06:	c6b6                	sw	a3,76(sp)
10006c08:	c8ba                	sw	a4,80(sp)
10006c0a:	04f11b23          	sh	a5,86(sp)
10006c0e:	d32e                	sw	a1,164(sp)
10006c10:	d532                	sw	a2,168(sp)
10006c12:	4521                	li	a0,8
10006c14:	4591                	li	a1,4
10006c16:	cc2e                	sw	a1,24(sp)
10006c18:	00001097          	auipc	ra,0x1
10006c1c:	a78080e7          	jalr	-1416(ra) # 10007690 <alloc::alloc::exchange_malloc>
10006c20:	47c2                	lw	a5,16(sp)
10006c22:	4652                	lw	a2,20(sp)
10006c24:	45e2                	lw	a1,24(sp)
10006c26:	5732                	lw	a4,44(sp)
10006c28:	5692                	lw	a3,36(sp)
10006c2a:	c11c                	sw	a5,0(a0)
10006c2c:	c150                	sw	a2,4(a0)
10006c2e:	da2a                	sw	a0,52(sp)
10006c30:	5552                	lw	a0,52(sp)
10006c32:	d02a                	sw	a0,32(sp)
10006c34:	ccaa                	sw	a0,88(sp)
10006c36:	cb36                	sw	a3,148(sp)
10006c38:	cd3a                	sw	a4,152(sp)
10006c3a:	ceb6                	sw	a3,92(sp)
10006c3c:	d0ba                	sw	a4,96(sp)
10006c3e:	d2ba                	sw	a4,100(sp)
10006c40:	4601                	li	a2,0
10006c42:	ce32                	sw	a2,28(sp)
10006c44:	06c10ba3          	sb	a2,119(sp)
10006c48:	4505                	li	a0,1
10006c4a:	dcaa                	sw	a0,120(sp)
10006c4c:	06c10fa3          	sb	a2,127(sp)
10006c50:	c12a                	sw	a0,128(sp)
10006c52:	1888                	addi	a0,sp,112
10006c54:	c32a                	sw	a0,132(sp)
10006c56:	c52a                	sw	a0,136(sp)
10006c58:	06c10b23          	sb	a2,118(sp)
10006c5c:	07614603          	lbu	a2,118(sp)
10006c60:	fffff097          	auipc	ra,0xfffff
10006c64:	abc080e7          	jalr	-1348(ra) # 1000571c <core::intrinsics::write_bytes::precondition_check>
10006c68:	4572                	lw	a0,28(sp)
10006c6a:	5732                	lw	a4,44(sp)
10006c6c:	5692                	lw	a3,36(sp)
10006c6e:	d8aa                	sw	a0,112(sp)
10006c70:	5546                	lw	a0,112(sp)
10006c72:	c72a                	sw	a0,140(sp)
10006c74:	c92a                	sw	a0,144(sp)
10006c76:	de2a                	sw	a0,60(sp)
10006c78:	cf36                	sw	a3,156(sp)
10006c7a:	d13a                	sw	a4,160(sp)
10006c7c:	03310513          	addi	a0,sp,51
10006c80:	00000097          	auipc	ra,0x0
10006c84:	ed2080e7          	jalr	-302(ra) # 10006b52 <freertos_rust::task::TaskPriority::to_freertos>
10006c88:	5582                	lw	a1,32(sp)
10006c8a:	5612                	lw	a2,36(sp)
10006c8c:	5722                	lw	a4,40(sp)
10006c8e:	87aa                	mv	a5,a0
10006c90:	5532                	lw	a0,44(sp)
10006c92:	0ff57693          	zext.b	a3,a0
10006c96:	10007537          	lui	a0,0x10007
10006c9a:	cfc50513          	addi	a0,a0,-772 # 10006cfc <freertos_rust::task::Task::spawn_inner::thread_start>
10006c9e:	03c10813          	addi	a6,sp,60
10006ca2:	ffffb097          	auipc	ra,0xffffb
10006ca6:	19a080e7          	jalr	410(ra) # 10001e3c <freertos_rs_spawn_task>
10006caa:	d4aa                	sw	a0,104(sp)
10006cac:	00153613          	seqz	a2,a0
10006cb0:	55f2                	lw	a1,60(sp)
10006cb2:	06c107a3          	sb	a2,111(sp)
10006cb6:	dc2e                	sw	a1,56(sp)
10006cb8:	c11d                	beqz	a0,10006cde <freertos_rust::task::Task::spawn_inner+0xf0>
10006cba:	a009                	j	10006cbc <freertos_rust::task::Task::spawn_inner+0xce>
10006cbc:	45b2                	lw	a1,12(sp)
10006cbe:	4501                	li	a0,0
10006cc0:	04a101a3          	sb	a0,67(sp)
10006cc4:	04314503          	lbu	a0,67(sp)
10006cc8:	00a580a3          	sb	a0,1(a1)
10006ccc:	4505                	li	a0,1
10006cce:	00a58023          	sb	a0,0(a1)
10006cd2:	1848                	addi	a0,sp,52
10006cd4:	fffff097          	auipc	ra,0xfffff
10006cd8:	e68080e7          	jalr	-408(ra) # 10005b3c <core::ptr::drop_in_place<alloc::boxed::Box<alloc::boxed::Box<dyn core::ops::function::FnOnce<()>+Output = ()>>>>
10006cdc:	a829                	j	10006cf6 <freertos_rust::task::Task::spawn_inner+0x108>
10006cde:	5552                	lw	a0,52(sp)
10006ce0:	00000097          	auipc	ra,0x0
10006ce4:	338080e7          	jalr	824(ra) # 10007018 <core::mem::forget>
10006ce8:	45b2                	lw	a1,12(sp)
10006cea:	5562                	lw	a0,56(sp)
10006cec:	c1c8                	sw	a0,4(a1)
10006cee:	4501                	li	a0,0
10006cf0:	00a58023          	sb	a0,0(a1)
10006cf4:	a009                	j	10006cf6 <freertos_rust::task::Task::spawn_inner+0x108>
10006cf6:	50ba                	lw	ra,172(sp)
10006cf8:	614d                	addi	sp,sp,176
10006cfa:	8082                	ret

10006cfc <freertos_rust::task::Task::spawn_inner::thread_start>:
10006cfc:	1141                	addi	sp,sp,-16
10006cfe:	c606                	sw	ra,12(sp)
10006d00:	c22a                	sw	a0,4(sp)
10006d02:	fffff097          	auipc	ra,0xfffff
10006d06:	318080e7          	jalr	792(ra) # 1000601a <alloc::boxed::Box<T>::from_raw>
10006d0a:	c42a                	sw	a0,8(sp)
10006d0c:	00000097          	auipc	ra,0x0
10006d10:	d7a080e7          	jalr	-646(ra) # 10006a86 <<alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once>
10006d14:	4501                	li	a0,0
10006d16:	c02a                	sw	a0,0(sp)
10006d18:	ffffb097          	auipc	ra,0xffffb
10006d1c:	1d8080e7          	jalr	472(ra) # 10001ef0 <freertos_rs_delete_task>
10006d20:	4502                	lw	a0,0(sp)
10006d22:	40b2                	lw	ra,12(sp)
10006d24:	0141                	addi	sp,sp,16
10006d26:	8082                	ret

10006d28 <freertos_rust::task::Task::get_name>:
10006d28:	7179                	addi	sp,sp,-48
10006d2a:	d606                	sw	ra,44(sp)
10006d2c:	c42a                	sw	a0,8(sp)
10006d2e:	d22e                	sw	a1,36(sp)
10006d30:	4188                	lw	a0,0(a1)
10006d32:	ffffb097          	auipc	ra,0xffffb
10006d36:	1da080e7          	jalr	474(ra) # 10001f0c <freertos_rs_task_get_name>
10006d3a:	85aa                	mv	a1,a0
10006d3c:	d42e                	sw	a1,40(sp)
10006d3e:	0068                	addi	a0,sp,12
10006d40:	00001097          	auipc	ra,0x1
10006d44:	e4e080e7          	jalr	-434(ra) # 10007b8e <freertos_rust::utils::str_from_c_string>
10006d48:	4532                	lw	a0,12(sp)
10006d4a:	800005b7          	lui	a1,0x80000
10006d4e:	02b50163          	beq	a0,a1,10006d70 <freertos_rust::task::Task::get_name+0x48>
10006d52:	a009                	j	10006d54 <freertos_rust::task::Task::get_name+0x2c>
10006d54:	45a2                	lw	a1,8(sp)
10006d56:	4552                	lw	a0,20(sp)
10006d58:	d02a                	sw	a0,32(sp)
10006d5a:	4542                	lw	a0,16(sp)
10006d5c:	ce2a                	sw	a0,28(sp)
10006d5e:	4532                	lw	a0,12(sp)
10006d60:	cc2a                	sw	a0,24(sp)
10006d62:	5502                	lw	a0,32(sp)
10006d64:	c588                	sw	a0,8(a1)
10006d66:	4572                	lw	a0,28(sp)
10006d68:	c1c8                	sw	a0,4(a1)
10006d6a:	4562                	lw	a0,24(sp)
10006d6c:	c188                	sw	a0,0(a1)
10006d6e:	a819                	j	10006d84 <freertos_rust::task::Task::get_name+0x5c>
10006d70:	45a2                	lw	a1,8(sp)
10006d72:	80000537          	lui	a0,0x80000
10006d76:	c188                	sw	a0,0(a1)
10006d78:	0068                	addi	a0,sp,12
10006d7a:	fffff097          	auipc	ra,0xfffff
10006d7e:	d6e080e7          	jalr	-658(ra) # 10005ae8 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,freertos_rust::base::FreeRtosError>>>
10006d82:	a009                	j	10006d84 <freertos_rust::task::Task::get_name+0x5c>
10006d84:	50b2                	lw	ra,44(sp)
10006d86:	6145                	addi	sp,sp,48
10006d88:	8082                	ret

10006d8a <freertos_rust::task::Task::current>:
10006d8a:	1101                	addi	sp,sp,-32
10006d8c:	ce06                	sw	ra,28(sp)
10006d8e:	c62a                	sw	a0,12(sp)
10006d90:	ffffb097          	auipc	ra,0xffffb
10006d94:	19c080e7          	jalr	412(ra) # 10001f2c <freertos_rs_get_current_task>
10006d98:	85aa                	mv	a1,a0
10006d9a:	c82e                	sw	a1,16(sp)
10006d9c:	cc2a                	sw	a0,24(sp)
10006d9e:	ed11                	bnez	a0,10006dba <freertos_rust::task::Task::current+0x30>
10006da0:	a009                	j	10006da2 <freertos_rust::task::Task::current+0x18>
10006da2:	45b2                	lw	a1,12(sp)
10006da4:	451d                	li	a0,7
10006da6:	00a10ba3          	sb	a0,23(sp)
10006daa:	01714503          	lbu	a0,23(sp)
10006dae:	00a580a3          	sb	a0,1(a1) # 80000001 <__sstack+0x6ffc0001>
10006db2:	4505                	li	a0,1
10006db4:	00a58023          	sb	a0,0(a1)
10006db8:	a801                	j	10006dc8 <freertos_rust::task::Task::current+0x3e>
10006dba:	45b2                	lw	a1,12(sp)
10006dbc:	4542                	lw	a0,16(sp)
10006dbe:	c1c8                	sw	a0,4(a1)
10006dc0:	4501                	li	a0,0
10006dc2:	00a58023          	sb	a0,0(a1)
10006dc6:	a009                	j	10006dc8 <freertos_rust::task::Task::current+0x3e>
10006dc8:	40f2                	lw	ra,28(sp)
10006dca:	6105                	addi	sp,sp,32
10006dcc:	8082                	ret

10006dce <freertos_rust::task::FreeRtosUtils::start_scheduler>:
10006dce:	ffffb097          	auipc	ra,0xffffb
10006dd2:	fd2080e7          	jalr	-46(ra) # 10001da0 <freertos_rs_vTaskStartScheduler>

10006dd6 <freertos_rust::task::FreeRtosUtils::get_number_of_tasks>:
10006dd6:	1141                	addi	sp,sp,-16
10006dd8:	c606                	sw	ra,12(sp)
10006dda:	ffffb097          	auipc	ra,0xffffb
10006dde:	04a080e7          	jalr	74(ra) # 10001e24 <freertos_rs_get_number_of_tasks>
10006de2:	40b2                	lw	ra,12(sp)
10006de4:	0141                	addi	sp,sp,16
10006de6:	8082                	ret

10006de8 <freertos_rust::task::FreeRtosUtils::get_all_tasks>:
10006de8:	7119                	addi	sp,sp,-128
10006dea:	de86                	sw	ra,124(sp)
10006dec:	c432                	sw	a2,8(sp)
10006dee:	c62e                	sw	a1,12(sp)
10006df0:	d02a                	sw	a0,32(sp)
10006df2:	d6ae                	sw	a1,108(sp)
10006df4:	d8b2                	sw	a2,112(sp)
10006df6:	00000097          	auipc	ra,0x0
10006dfa:	fe0080e7          	jalr	-32(ra) # 10006dd6 <freertos_rust::task::FreeRtosUtils::get_number_of_tasks>
10006dfe:	45a2                	lw	a1,8(sp)
10006e00:	862a                	mv	a2,a0
10006e02:	4532                	lw	a0,12(sp)
10006e04:	00000097          	auipc	ra,0x0
10006e08:	58c080e7          	jalr	1420(ra) # 10007390 <core::option::Option<T>::unwrap_or>
10006e0c:	85aa                	mv	a1,a0
10006e0e:	c82e                	sw	a1,16(sp)
10006e10:	daae                	sw	a1,116(sp)
10006e12:	1000d637          	lui	a2,0x1000d
10006e16:	aa860613          	addi	a2,a2,-1368 # 1000caa8 <.Lanon.ef149362b001559357a31a3a3c49e7ca.78>
10006e1a:	1048                	addi	a0,sp,36
10006e1c:	ca2a                	sw	a0,20(sp)
10006e1e:	fffff097          	auipc	ra,0xfffff
10006e22:	046080e7          	jalr	70(ra) # 10005e64 <alloc::vec::Vec<T>::with_capacity>
10006e26:	4552                	lw	a0,20(sp)
10006e28:	4581                	li	a1,0
10006e2a:	d82e                	sw	a1,48(sp)
10006e2c:	fffff097          	auipc	ra,0xfffff
10006e30:	078080e7          	jalr	120(ra) # 10005ea4 <alloc::vec::Vec<T,A>::as_mut_ptr>
10006e34:	45c2                	lw	a1,16(sp)
10006e36:	1810                	addi	a2,sp,48
10006e38:	ffffb097          	auipc	ra,0xffffb
10006e3c:	fbc080e7          	jalr	-68(ra) # 10001df4 <freertos_rs_get_system_state>
10006e40:	85aa                	mv	a1,a0
10006e42:	4552                	lw	a0,20(sp)
10006e44:	dcae                	sw	a1,120(sp)
10006e46:	fffff097          	auipc	ra,0xfffff
10006e4a:	192080e7          	jalr	402(ra) # 10005fd8 <alloc::vec::Vec<T,A>::set_len>
10006e4e:	5532                	lw	a0,44(sp)
10006e50:	d4aa                	sw	a0,104(sp)
10006e52:	5522                	lw	a0,40(sp)
10006e54:	d2aa                	sw	a0,100(sp)
10006e56:	5512                	lw	a0,36(sp)
10006e58:	d0aa                	sw	a0,96(sp)
10006e5a:	0888                	addi	a0,sp,80
10006e5c:	cc2a                	sw	a0,24(sp)
10006e5e:	108c                	addi	a1,sp,96
10006e60:	00000097          	auipc	ra,0x0
10006e64:	c4c080e7          	jalr	-948(ra) # 10006aac <<alloc::vec::Vec<T,A> as core::iter::traits::collect::IntoIterator>::into_iter>
10006e68:	45e2                	lw	a1,24(sp)
10006e6a:	0088                	addi	a0,sp,64
10006e6c:	ce2a                	sw	a0,28(sp)
10006e6e:	00000097          	auipc	ra,0x0
10006e72:	3b8080e7          	jalr	952(ra) # 10007226 <core::iter::traits::iterator::Iterator::map>
10006e76:	45f2                	lw	a1,28(sp)
10006e78:	1848                	addi	a0,sp,52
10006e7a:	fffff097          	auipc	ra,0xfffff
10006e7e:	e2a080e7          	jalr	-470(ra) # 10005ca4 <core::iter::traits::iterator::Iterator::collect>
10006e82:	5582                	lw	a1,32(sp)
10006e84:	5542                	lw	a0,48(sp)
10006e86:	5672                	lw	a2,60(sp)
10006e88:	c590                	sw	a2,8(a1)
10006e8a:	5662                	lw	a2,56(sp)
10006e8c:	c1d0                	sw	a2,4(a1)
10006e8e:	5652                	lw	a2,52(sp)
10006e90:	c190                	sw	a2,0(a1)
10006e92:	c5c8                	sw	a0,12(a1)
10006e94:	50f6                	lw	ra,124(sp)
10006e96:	6109                	addi	sp,sp,128
10006e98:	8082                	ret

10006e9a <freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}>:
10006e9a:	7179                	addi	sp,sp,-48
10006e9c:	d606                	sw	ra,44(sp)
10006e9e:	c232                	sw	a2,4(sp)
10006ea0:	c62a                	sw	a0,12(sp)
10006ea2:	d42e                	sw	a1,40(sp)
10006ea4:	4208                	lw	a0,0(a2)
10006ea6:	c42a                	sw	a0,8(sp)
10006ea8:	424c                	lw	a1,4(a2)
10006eaa:	0868                	addi	a0,sp,28
10006eac:	c02a                	sw	a0,0(sp)
10006eae:	00001097          	auipc	ra,0x1
10006eb2:	ce0080e7          	jalr	-800(ra) # 10007b8e <freertos_rust::utils::str_from_c_string>
10006eb6:	4582                	lw	a1,0(sp)
10006eb8:	1000d637          	lui	a2,0x1000d
10006ebc:	ab860613          	addi	a2,a2,-1352 # 1000cab8 <.Lanon.ef149362b001559357a31a3a3c49e7ca.79>
10006ec0:	0808                	addi	a0,sp,16
10006ec2:	fffff097          	auipc	ra,0xfffff
10006ec6:	f3e080e7          	jalr	-194(ra) # 10005e00 <core::result::Result<T,E>::unwrap_or_else>
10006eca:	4512                	lw	a0,4(sp)
10006ecc:	48a2                	lw	a7,8(sp)
10006ece:	45b2                	lw	a1,12(sp)
10006ed0:	00852803          	lw	a6,8(a0) # 80000008 <__sstack+0x6ffc0008>
10006ed4:	00c54783          	lbu	a5,12(a0)
10006ed8:	4918                	lw	a4,16(a0)
10006eda:	4954                	lw	a3,20(a0)
10006edc:	4d10                	lw	a2,24(a0)
10006ede:	01c51503          	lh	a0,28(a0)
10006ee2:	0115a623          	sw	a7,12(a1)
10006ee6:	48e2                	lw	a7,24(sp)
10006ee8:	0115a423          	sw	a7,8(a1)
10006eec:	48d2                	lw	a7,20(sp)
10006eee:	0115a223          	sw	a7,4(a1)
10006ef2:	48c2                	lw	a7,16(sp)
10006ef4:	0115a023          	sw	a7,0(a1)
10006ef8:	0105a823          	sw	a6,16(a1)
10006efc:	00f58d23          	sb	a5,26(a1)
10006f00:	00e58da3          	sb	a4,27(a1)
10006f04:	00d58e23          	sb	a3,28(a1)
10006f08:	c9d0                	sw	a2,20(a1)
10006f0a:	00a59c23          	sh	a0,24(a1)
10006f0e:	50b2                	lw	ra,44(sp)
10006f10:	6145                	addi	sp,sp,48
10006f12:	8082                	ret

10006f14 <freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}::{{closure}}>:
10006f14:	1141                	addi	sp,sp,-16
10006f16:	c606                	sw	ra,12(sp)
10006f18:	00b105a3          	sb	a1,11(sp)
10006f1c:	1000d5b7          	lui	a1,0x1000d
10006f20:	ac858593          	addi	a1,a1,-1336 # 1000cac8 <.Lanon.ef149362b001559357a31a3a3c49e7ca.80>
10006f24:	4605                	li	a2,1
10006f26:	00000097          	auipc	ra,0x0
10006f2a:	a20080e7          	jalr	-1504(ra) # 10006946 <<alloc::string::String as core::convert::From<&str>>::from>
10006f2e:	40b2                	lw	ra,12(sp)
10006f30:	0141                	addi	sp,sp,16
10006f32:	8082                	ret

10006f34 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::__iterator_get_unchecked>:
10006f34:	1141                	addi	sp,sp,-16
10006f36:	c22e                	sw	a1,4(sp)
10006f38:	85aa                	mv	a1,a0
10006f3a:	4512                	lw	a0,4(sp)
10006f3c:	c42a                	sw	a0,8(sp)
10006f3e:	c632                	sw	a2,12(sp)
10006f40:	4148                	lw	a0,4(a0)
10006f42:	0616                	slli	a2,a2,0x5
10006f44:	9532                	add	a0,a0,a2
10006f46:	4d50                	lw	a2,28(a0)
10006f48:	cdd0                	sw	a2,28(a1)
10006f4a:	4d10                	lw	a2,24(a0)
10006f4c:	cd90                	sw	a2,24(a1)
10006f4e:	4950                	lw	a2,20(a0)
10006f50:	c9d0                	sw	a2,20(a1)
10006f52:	4910                	lw	a2,16(a0)
10006f54:	c990                	sw	a2,16(a1)
10006f56:	4550                	lw	a2,12(a0)
10006f58:	c5d0                	sw	a2,12(a1)
10006f5a:	4510                	lw	a2,8(a0)
10006f5c:	c590                	sw	a2,8(a1)
10006f5e:	4150                	lw	a2,4(a0)
10006f60:	c1d0                	sw	a2,4(a1)
10006f62:	4108                	lw	a0,0(a0)
10006f64:	c188                	sw	a0,0(a1)
10006f66:	0141                	addi	sp,sp,16
10006f68:	8082                	ret

10006f6a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint>:
10006f6a:	1101                	addi	sp,sp,-32
10006f6c:	ce06                	sw	ra,28(sp)
10006f6e:	c22e                	sw	a1,4(sp)
10006f70:	c42a                	sw	a0,8(sp)
10006f72:	cc2e                	sw	a1,24(sp)
10006f74:	a009                	j	10006f76 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint+0xc>
10006f76:	4592                	lw	a1,4(sp)
10006f78:	45c8                	lw	a0,12(a1)
10006f7a:	41cc                	lw	a1,4(a1)
10006f7c:	00000097          	auipc	ra,0x0
10006f80:	1a0080e7          	jalr	416(ra) # 1000711c <core::ptr::non_null::NonNull<T>::offset_from_unsigned>
10006f84:	c62a                	sw	a0,12(sp)
10006f86:	a009                	j	10006f88 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint+0x1e>
10006f88:	45a2                	lw	a1,8(sp)
10006f8a:	4532                	lw	a0,12(sp)
10006f8c:	ca2a                	sw	a0,20(sp)
10006f8e:	4605                	li	a2,1
10006f90:	c832                	sw	a2,16(sp)
10006f92:	c188                	sw	a0,0(a1)
10006f94:	4642                	lw	a2,16(sp)
10006f96:	4552                	lw	a0,20(sp)
10006f98:	c1d0                	sw	a2,4(a1)
10006f9a:	c588                	sw	a0,8(a1)
10006f9c:	40f2                	lw	ra,28(sp)
10006f9e:	6105                	addi	sp,sp,32
10006fa0:	8082                	ret

10006fa2 <<alloc::vec::into_iter::IntoIter<T> as alloc::vec::in_place_collect::AsVecIntoIter>::as_into_iter>:
10006fa2:	1141                	addi	sp,sp,-16
10006fa4:	c62a                	sw	a0,12(sp)
10006fa6:	0141                	addi	sp,sp,16
10006fa8:	8082                	ret

10006faa <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop>:
10006faa:	7139                	addi	sp,sp,-64
10006fac:	de06                	sw	ra,60(sp)
10006fae:	85aa                	mv	a1,a0
10006fb0:	d02e                	sw	a1,32(sp)
10006fb2:	4188                	lw	a0,0(a1)
10006fb4:	0541                	addi	a0,a0,16
10006fb6:	d42a                	sw	a0,40(sp)
10006fb8:	4188                	lw	a0,0(a1)
10006fba:	4108                	lw	a0,0(a0)
10006fbc:	c62a                	sw	a0,12(sp)
10006fbe:	d62a                	sw	a0,44(sp)
10006fc0:	418c                	lw	a1,0(a1)
10006fc2:	458c                	lw	a1,8(a1)
10006fc4:	c82e                	sw	a1,16(sp)
10006fc6:	d82e                	sw	a1,48(sp)
10006fc8:	da2a                	sw	a0,52(sp)
10006fca:	a009                	j	10006fcc <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop+0x22>
10006fcc:	4542                	lw	a0,16(sp)
10006fce:	ce2a                	sw	a0,28(sp)
10006fd0:	a009                	j	10006fd2 <<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<T,A> as core::ops::drop::Drop>::drop+0x28>
10006fd2:	4532                	lw	a0,12(sp)
10006fd4:	45f2                	lw	a1,28(sp)
10006fd6:	dc2e                	sw	a1,56(sp)
10006fd8:	ca2e                	sw	a1,20(sp)
10006fda:	cc2a                	sw	a0,24(sp)
10006fdc:	0848                	addi	a0,sp,20
10006fde:	fffff097          	auipc	ra,0xfffff
10006fe2:	c04080e7          	jalr	-1020(ra) # 10005be2 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<freertos_rust::base::FreeRtosTaskStatusFfi>>>
10006fe6:	50f2                	lw	ra,60(sp)
10006fe8:	6121                	addi	sp,sp,64
10006fea:	8082                	ret

10006fec <core::fmt::Arguments::new_v1>:
10006fec:	1141                	addi	sp,sp,-16
10006fee:	c22e                	sw	a1,4(sp)
10006ff0:	85aa                	mv	a1,a0
10006ff2:	4512                	lw	a0,4(sp)
10006ff4:	c42a                	sw	a0,8(sp)
10006ff6:	c632                	sw	a2,12(sp)
10006ff8:	c188                	sw	a0,0(a1)
10006ffa:	4505                	li	a0,1
10006ffc:	c1c8                	sw	a0,4(a1)
10006ffe:	1000b6b7          	lui	a3,0x1000b
10007002:	e1c6a703          	lw	a4,-484(a3) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10007006:	e1c68693          	addi	a3,a3,-484
1000700a:	42d4                	lw	a3,4(a3)
1000700c:	c998                	sw	a4,16(a1)
1000700e:	c9d4                	sw	a3,20(a1)
10007010:	c590                	sw	a2,8(a1)
10007012:	c5c8                	sw	a0,12(a1)
10007014:	0141                	addi	sp,sp,16
10007016:	8082                	ret

10007018 <core::mem::forget>:
10007018:	1141                	addi	sp,sp,-16
1000701a:	c62a                	sw	a0,12(sp)
1000701c:	0141                	addi	sp,sp,16
1000701e:	8082                	ret

10007020 <core::ptr::read_volatile::precondition_check>:
10007020:	7139                	addi	sp,sp,-64
10007022:	c42e                	sw	a1,8(sp)
10007024:	c62a                	sw	a0,12(sp)
10007026:	86b2                	mv	a3,a2
10007028:	c836                	sw	a3,16(sp)
1000702a:	d62a                	sw	a0,44(sp)
1000702c:	d82e                	sw	a1,48(sp)
1000702e:	02c10ba3          	sb	a2,55(sp)
10007032:	1000d537          	lui	a0,0x1000d
10007036:	af450513          	addi	a0,a0,-1292 # 1000caf4 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.2>
1000703a:	dc2a                	sw	a0,56(sp)
1000703c:	0015d513          	srli	a0,a1,0x1
10007040:	55555637          	lui	a2,0x55555
10007044:	55560613          	addi	a2,a2,1365 # 55555555 <__sstack+0x45515555>
10007048:	8d71                	and	a0,a0,a2
1000704a:	8d89                	sub	a1,a1,a0
1000704c:	33333537          	lui	a0,0x33333
10007050:	33350613          	addi	a2,a0,819 # 33333333 <__sstack+0x232f3333>
10007054:	00c5f533          	and	a0,a1,a2
10007058:	8189                	srli	a1,a1,0x2
1000705a:	8df1                	and	a1,a1,a2
1000705c:	952e                	add	a0,a0,a1
1000705e:	00455593          	srli	a1,a0,0x4
10007062:	952e                	add	a0,a0,a1
10007064:	0f0f15b7          	lui	a1,0xf0f1
10007068:	f0f58593          	addi	a1,a1,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
1000706c:	8d6d                	and	a0,a0,a1
1000706e:	010105b7          	lui	a1,0x1010
10007072:	10158593          	addi	a1,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10007076:	02b50533          	mul	a0,a0,a1
1000707a:	8161                	srli	a0,a0,0x18
1000707c:	de2a                	sw	a0,60(sp)
1000707e:	5572                	lw	a0,60(sp)
10007080:	4585                	li	a1,1
10007082:	00b51b63          	bne	a0,a1,10007098 <core::ptr::read_volatile::precondition_check+0x78>
10007086:	a009                	j	10007088 <core::ptr::read_volatile::precondition_check+0x68>
10007088:	4532                	lw	a0,12(sp)
1000708a:	45a2                	lw	a1,8(sp)
1000708c:	862a                	mv	a2,a0
1000708e:	c232                	sw	a2,4(sp)
10007090:	15fd                	addi	a1,a1,-1
10007092:	8d6d                	and	a0,a0,a1
10007094:	cd1d                	beqz	a0,100070d2 <core::ptr::read_volatile::precondition_check+0xb2>
10007096:	a091                	j	100070da <core::ptr::read_volatile::precondition_check+0xba>
10007098:	1000d537          	lui	a0,0x1000d
1000709c:	af450513          	addi	a0,a0,-1292 # 1000caf4 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.2>
100070a0:	ca2a                	sw	a0,20(sp)
100070a2:	4505                	li	a0,1
100070a4:	cc2a                	sw	a0,24(sp)
100070a6:	1000b537          	lui	a0,0x1000b
100070aa:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100070ae:	e1c50513          	addi	a0,a0,-484
100070b2:	4148                	lw	a0,4(a0)
100070b4:	d22e                	sw	a1,36(sp)
100070b6:	d42a                	sw	a0,40(sp)
100070b8:	4511                	li	a0,4
100070ba:	ce2a                	sw	a0,28(sp)
100070bc:	4501                	li	a0,0
100070be:	d02a                	sw	a0,32(sp)
100070c0:	1000d5b7          	lui	a1,0x1000d
100070c4:	c5858593          	addi	a1,a1,-936 # 1000cc58 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.5>
100070c8:	0848                	addi	a0,sp,20
100070ca:	00001097          	auipc	ra,0x1
100070ce:	79e080e7          	jalr	1950(ra) # 10008868 <core::panicking::panic_fmt>
100070d2:	4542                	lw	a0,16(sp)
100070d4:	8905                	andi	a0,a0,1
100070d6:	e511                	bnez	a0,100070e2 <core::ptr::read_volatile::precondition_check+0xc2>
100070d8:	a011                	j	100070dc <core::ptr::read_volatile::precondition_check+0xbc>
100070da:	a029                	j	100070e4 <core::ptr::read_volatile::precondition_check+0xc4>
100070dc:	4512                	lw	a0,4(sp)
100070de:	ed09                	bnez	a0,100070f8 <core::ptr::read_volatile::precondition_check+0xd8>
100070e0:	a011                	j	100070e4 <core::ptr::read_volatile::precondition_check+0xc4>
100070e2:	a819                	j	100070f8 <core::ptr::read_volatile::precondition_check+0xd8>
100070e4:	1000d537          	lui	a0,0x1000d
100070e8:	afc50513          	addi	a0,a0,-1284 # 1000cafc <.Lanon.138ed4bdabe194216fa102fa0b83d9df.3>
100070ec:	0e300593          	li	a1,227
100070f0:	00002097          	auipc	ra,0x2
100070f4:	824080e7          	jalr	-2012(ra) # 10008914 <core::panicking::panic_nounwind>
100070f8:	6121                	addi	sp,sp,64
100070fa:	8082                	ret

100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>:
100070fc:	1141                	addi	sp,sp,-16
100070fe:	c62a                	sw	a0,12(sp)
10007100:	ed01                	bnez	a0,10007118 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x1c>
10007102:	a009                	j	10007104 <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check+0x8>
10007104:	1000d537          	lui	a0,0x1000d
10007108:	c6850513          	addi	a0,a0,-920 # 1000cc68 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.6>
1000710c:	0d200593          	li	a1,210
10007110:	00002097          	auipc	ra,0x2
10007114:	804080e7          	jalr	-2044(ra) # 10008914 <core::panicking::panic_nounwind>
10007118:	0141                	addi	sp,sp,16
1000711a:	8082                	ret

1000711c <core::ptr::non_null::NonNull<T>::offset_from_unsigned>:
1000711c:	7179                	addi	sp,sp,-48
1000711e:	d606                	sw	ra,44(sp)
10007120:	c42e                	sw	a1,8(sp)
10007122:	c62a                	sw	a0,12(sp)
10007124:	c82a                	sw	a0,16(sp)
10007126:	ca2e                	sw	a1,20(sp)
10007128:	cc2a                	sw	a0,24(sp)
1000712a:	ce2e                	sw	a1,28(sp)
1000712c:	d02a                	sw	a0,32(sp)
1000712e:	a009                	j	10007130 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x14>
10007130:	45a2                	lw	a1,8(sp)
10007132:	4532                	lw	a0,12(sp)
10007134:	fffff097          	auipc	ra,0xfffff
10007138:	ac2080e7          	jalr	-1342(ra) # 10005bf6 <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check>
1000713c:	a009                	j	1000713e <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x22>
1000713e:	02000513          	li	a0,32
10007142:	d22a                	sw	a0,36(sp)
10007144:	a009                	j	10007146 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x2a>
10007146:	a009                	j	10007148 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x2c>
10007148:	4532                	lw	a0,12(sp)
1000714a:	45a2                	lw	a1,8(sp)
1000714c:	8d0d                	sub	a0,a0,a1
1000714e:	8115                	srli	a0,a0,0x5
10007150:	d42a                	sw	a0,40(sp)
10007152:	5522                	lw	a0,40(sp)
10007154:	50b2                	lw	ra,44(sp)
10007156:	6145                	addi	sp,sp,48
10007158:	8082                	ret

1000715a <core::ptr::non_null::NonNull<T>::offset_from_unsigned>:
1000715a:	7179                	addi	sp,sp,-48
1000715c:	d606                	sw	ra,44(sp)
1000715e:	c42e                	sw	a1,8(sp)
10007160:	c62a                	sw	a0,12(sp)
10007162:	c82a                	sw	a0,16(sp)
10007164:	ca2e                	sw	a1,20(sp)
10007166:	cc2a                	sw	a0,24(sp)
10007168:	ce2e                	sw	a1,28(sp)
1000716a:	d02a                	sw	a0,32(sp)
1000716c:	a009                	j	1000716e <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x14>
1000716e:	45a2                	lw	a1,8(sp)
10007170:	4532                	lw	a0,12(sp)
10007172:	fffff097          	auipc	ra,0xfffff
10007176:	a84080e7          	jalr	-1404(ra) # 10005bf6 <core::ptr::const_ptr::<impl *const T>::offset_from_unsigned::precondition_check>
1000717a:	a009                	j	1000717c <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x22>
1000717c:	4505                	li	a0,1
1000717e:	d22a                	sw	a0,36(sp)
10007180:	a009                	j	10007182 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x28>
10007182:	a009                	j	10007184 <core::ptr::non_null::NonNull<T>::offset_from_unsigned+0x2a>
10007184:	4532                	lw	a0,12(sp)
10007186:	45a2                	lw	a1,8(sp)
10007188:	8d0d                	sub	a0,a0,a1
1000718a:	d42a                	sw	a0,40(sp)
1000718c:	5522                	lw	a0,40(sp)
1000718e:	50b2                	lw	ra,44(sp)
10007190:	6145                	addi	sp,sp,48
10007192:	8082                	ret

10007194 <core::iter::traits::exact_size::ExactSizeIterator::len>:
10007194:	711d                	addi	sp,sp,-96
10007196:	ce86                	sw	ra,92(sp)
10007198:	85aa                	mv	a1,a0
1000719a:	c0ae                	sw	a1,64(sp)
1000719c:	4501                	li	a0,0
1000719e:	04a103a3          	sb	a0,71(sp)
100071a2:	0808                	addi	a0,sp,16
100071a4:	00000097          	auipc	ra,0x0
100071a8:	dc6080e7          	jalr	-570(ra) # 10006f6a <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::size_hint>
100071ac:	4542                	lw	a0,16(sp)
100071ae:	c22a                	sw	a0,4(sp)
100071b0:	c4aa                	sw	a0,72(sp)
100071b2:	4652                	lw	a2,20(sp)
100071b4:	45e2                	lw	a1,24(sp)
100071b6:	c432                	sw	a2,8(sp)
100071b8:	c62e                	sw	a1,12(sp)
100071ba:	002c                	addi	a1,sp,8
100071bc:	c6ae                	sw	a1,76(sp)
100071be:	d02a                	sw	a0,32(sp)
100071c0:	4505                	li	a0,1
100071c2:	ce2a                	sw	a0,28(sp)
100071c4:	0868                	addi	a0,sp,28
100071c6:	c8aa                	sw	a0,80(sp)
100071c8:	4522                	lw	a0,8(sp)
100071ca:	e901                	bnez	a0,100071da <core::iter::traits::exact_size::ExactSizeIterator::len+0x46>
100071cc:	a009                	j	100071ce <core::iter::traits::exact_size::ExactSizeIterator::len+0x3a>
100071ce:	4572                	lw	a0,28(sp)
100071d0:	00153513          	seqz	a0,a0
100071d4:	02a103a3          	sb	a0,39(sp)
100071d8:	a021                	j	100071e0 <core::iter::traits::exact_size::ExactSizeIterator::len+0x4c>
100071da:	4572                	lw	a0,28(sp)
100071dc:	c519                	beqz	a0,100071ea <core::iter::traits::exact_size::ExactSizeIterator::len+0x56>
100071de:	a039                	j	100071ec <core::iter::traits::exact_size::ExactSizeIterator::len+0x58>
100071e0:	02714503          	lbu	a0,39(sp)
100071e4:	8905                	andi	a0,a0,1
100071e6:	ed05                	bnez	a0,1000721e <core::iter::traits::exact_size::ExactSizeIterator::len+0x8a>
100071e8:	a831                	j	10007204 <core::iter::traits::exact_size::ExactSizeIterator::len+0x70>
100071ea:	a829                	j	10007204 <core::iter::traits::exact_size::ExactSizeIterator::len+0x70>
100071ec:	0068                	addi	a0,sp,12
100071ee:	caaa                	sw	a0,84(sp)
100071f0:	1008                	addi	a0,sp,32
100071f2:	ccaa                	sw	a0,88(sp)
100071f4:	4532                	lw	a0,12(sp)
100071f6:	5582                	lw	a1,32(sp)
100071f8:	8d2d                	xor	a0,a0,a1
100071fa:	00153513          	seqz	a0,a0
100071fe:	02a103a3          	sb	a0,39(sp)
10007202:	bff9                	j	100071e0 <core::iter::traits::exact_size::ExactSizeIterator::len+0x4c>
10007204:	4501                	li	a0,0
10007206:	d42a                	sw	a0,40(sp)
10007208:	1000d737          	lui	a4,0x1000d
1000720c:	dbc70713          	addi	a4,a4,-580 # 1000cdbc <.Lanon.138ed4bdabe194216fa102fa0b83d9df.10>
10007210:	002c                	addi	a1,sp,8
10007212:	0870                	addi	a2,sp,28
10007214:	1034                	addi	a3,sp,40
10007216:	00001097          	auipc	ra,0x1
1000721a:	b60080e7          	jalr	-1184(ra) # 10007d76 <core::panicking::assert_failed>
1000721e:	4512                	lw	a0,4(sp)
10007220:	40f6                	lw	ra,92(sp)
10007222:	6125                	addi	sp,sp,96
10007224:	8082                	ret

10007226 <core::iter::traits::iterator::Iterator::map>:
10007226:	1141                	addi	sp,sp,-16
10007228:	c42e                	sw	a1,8(sp)
1000722a:	85aa                	mv	a1,a0
1000722c:	4522                	lw	a0,8(sp)
1000722e:	4550                	lw	a2,12(a0)
10007230:	c5d0                	sw	a2,12(a1)
10007232:	4510                	lw	a2,8(a0)
10007234:	c590                	sw	a2,8(a1)
10007236:	4150                	lw	a2,4(a0)
10007238:	c1d0                	sw	a2,4(a1)
1000723a:	4108                	lw	a0,0(a0)
1000723c:	c188                	sw	a0,0(a1)
1000723e:	0141                	addi	sp,sp,16
10007240:	8082                	ret

10007242 <core::alloc::layout::Layout::repeat_packed>:
10007242:	7139                	addi	sp,sp,-64
10007244:	862e                	mv	a2,a1
10007246:	c42a                	sw	a0,8(sp)
10007248:	d22a                	sw	a0,36(sp)
1000724a:	d432                	sw	a2,40(sp)
1000724c:	4148                	lw	a0,4(a0)
1000724e:	d62a                	sw	a0,44(sp)
10007250:	02c505b3          	mul	a1,a0,a2
10007254:	c62e                	sw	a1,12(sp)
10007256:	02c53533          	mulhu	a0,a0,a2
1000725a:	00a03633          	snez	a2,a0
1000725e:	02c109a3          	sb	a2,51(sp)
10007262:	da2e                	sw	a1,52(sp)
10007264:	e50d                	bnez	a0,1000728e <core::alloc::layout::Layout::repeat_packed+0x4c>
10007266:	a009                	j	10007268 <core::alloc::layout::Layout::repeat_packed+0x26>
10007268:	4522                	lw	a0,8(sp)
1000726a:	45b2                	lw	a1,12(sp)
1000726c:	ce2e                	sw	a1,28(sp)
1000726e:	4585                	li	a1,1
10007270:	cc2e                	sw	a1,24(sp)
10007272:	45f2                	lw	a1,28(sp)
10007274:	c02e                	sw	a1,0(sp)
10007276:	dc2e                	sw	a1,56(sp)
10007278:	4108                	lw	a0,0(a0)
1000727a:	c22a                	sw	a0,4(sp)
1000727c:	de2a                	sw	a0,60(sp)
1000727e:	d02a                	sw	a0,32(sp)
10007280:	5602                	lw	a2,32(sp)
10007282:	80000537          	lui	a0,0x80000
10007286:	8d11                	sub	a0,a0,a2
10007288:	02b56263          	bltu	a0,a1,100072ac <core::alloc::layout::Layout::repeat_packed+0x6a>
1000728c:	a819                	j	100072a2 <core::alloc::layout::Layout::repeat_packed+0x60>
1000728e:	1000b537          	lui	a0,0x1000b
10007292:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10007296:	e1c50513          	addi	a0,a0,-484
1000729a:	4148                	lw	a0,4(a0)
1000729c:	c82e                	sw	a1,16(sp)
1000729e:	ca2a                	sw	a0,20(sp)
100072a0:	a00d                	j	100072c2 <core::alloc::layout::Layout::repeat_packed+0x80>
100072a2:	4502                	lw	a0,0(sp)
100072a4:	4592                	lw	a1,4(sp)
100072a6:	c82e                	sw	a1,16(sp)
100072a8:	ca2a                	sw	a0,20(sp)
100072aa:	a819                	j	100072c0 <core::alloc::layout::Layout::repeat_packed+0x7e>
100072ac:	1000b537          	lui	a0,0x1000b
100072b0:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100072b4:	e1c50513          	addi	a0,a0,-484
100072b8:	4148                	lw	a0,4(a0)
100072ba:	c82e                	sw	a1,16(sp)
100072bc:	ca2a                	sw	a0,20(sp)
100072be:	a009                	j	100072c0 <core::alloc::layout::Layout::repeat_packed+0x7e>
100072c0:	a009                	j	100072c2 <core::alloc::layout::Layout::repeat_packed+0x80>
100072c2:	4542                	lw	a0,16(sp)
100072c4:	45d2                	lw	a1,20(sp)
100072c6:	6121                	addi	sp,sp,64
100072c8:	8082                	ret

100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>:
100072ca:	1141                	addi	sp,sp,-16
100072cc:	c606                	sw	ra,12(sp)
100072ce:	c22a                	sw	a0,4(sp)
100072d0:	c42e                	sw	a1,8(sp)
100072d2:	00003097          	auipc	ra,0x3
100072d6:	240080e7          	jalr	576(ra) # 1000a512 <core::alloc::layout::Layout::is_size_align_valid>
100072da:	ed01                	bnez	a0,100072f2 <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x28>
100072dc:	a009                	j	100072de <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check+0x14>
100072de:	1000d537          	lui	a0,0x1000d
100072e2:	dcc50513          	addi	a0,a0,-564 # 1000cdcc <.Lanon.138ed4bdabe194216fa102fa0b83d9df.11>
100072e6:	11900593          	li	a1,281
100072ea:	00001097          	auipc	ra,0x1
100072ee:	62a080e7          	jalr	1578(ra) # 10008914 <core::panicking::panic_nounwind>
100072f2:	40b2                	lw	ra,12(sp)
100072f4:	0141                	addi	sp,sp,16
100072f6:	8082                	ret

100072f8 <core::alloc::layout::Layout::size>:
100072f8:	1141                	addi	sp,sp,-16
100072fa:	c62a                	sw	a0,12(sp)
100072fc:	4148                	lw	a0,4(a0)
100072fe:	0141                	addi	sp,sp,16
10007300:	8082                	ret

10007302 <core::alloc::layout::Layout::repeat>:
10007302:	711d                	addi	sp,sp,-96
10007304:	ce86                	sw	ra,92(sp)
10007306:	c432                	sw	a2,8(sp)
10007308:	c62a                	sw	a0,12(sp)
1000730a:	de2e                	sw	a1,60(sp)
1000730c:	c0b2                	sw	a2,64(sp)
1000730e:	4188                	lw	a0,0(a1)
10007310:	c2aa                	sw	a0,68(sp)
10007312:	da2a                	sw	a0,52(sp)
10007314:	56d2                	lw	a3,52(sp)
10007316:	41c8                	lw	a0,4(a1)
10007318:	9536                	add	a0,a0,a3
1000731a:	157d                	addi	a0,a0,-1
1000731c:	4601                	li	a2,0
1000731e:	8e15                	sub	a2,a2,a3
10007320:	8d71                	and	a0,a0,a2
10007322:	c82a                	sw	a0,16(sp)
10007324:	c4aa                	sw	a0,72(sp)
10007326:	4188                	lw	a0,0(a1)
10007328:	dc2a                	sw	a0,56(sp)
1000732a:	5562                	lw	a0,56(sp)
1000732c:	ca2a                	sw	a0,20(sp)
1000732e:	c6aa                	sw	a0,76(sp)
10007330:	a009                	j	10007332 <core::alloc::layout::Layout::repeat+0x30>
10007332:	45d2                	lw	a1,20(sp)
10007334:	4542                	lw	a0,16(sp)
10007336:	00000097          	auipc	ra,0x0
1000733a:	f94080e7          	jalr	-108(ra) # 100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
1000733e:	a009                	j	10007340 <core::alloc::layout::Layout::repeat+0x3e>
10007340:	45a2                	lw	a1,8(sp)
10007342:	4552                	lw	a0,20(sp)
10007344:	4642                	lw	a2,16(sp)
10007346:	ce32                	sw	a2,28(sp)
10007348:	cc2a                	sw	a0,24(sp)
1000734a:	0828                	addi	a0,sp,24
1000734c:	00000097          	auipc	ra,0x0
10007350:	ef6080e7          	jalr	-266(ra) # 10007242 <core::alloc::layout::Layout::repeat_packed>
10007354:	d02a                	sw	a0,32(sp)
10007356:	d22e                	sw	a1,36(sp)
10007358:	5502                	lw	a0,32(sp)
1000735a:	c505                	beqz	a0,10007382 <core::alloc::layout::Layout::repeat+0x80>
1000735c:	a009                	j	1000735e <core::alloc::layout::Layout::repeat+0x5c>
1000735e:	45b2                	lw	a1,12(sp)
10007360:	4542                	lw	a0,16(sp)
10007362:	5682                	lw	a3,32(sp)
10007364:	5612                	lw	a2,36(sp)
10007366:	c8b6                	sw	a3,80(sp)
10007368:	cab2                	sw	a2,84(sp)
1000736a:	0838                	addi	a4,sp,24
1000736c:	ccba                	sw	a4,88(sp)
1000736e:	d436                	sw	a3,40(sp)
10007370:	d632                	sw	a2,44(sp)
10007372:	d82a                	sw	a0,48(sp)
10007374:	5542                	lw	a0,48(sp)
10007376:	c588                	sw	a0,8(a1)
10007378:	5532                	lw	a0,44(sp)
1000737a:	c1c8                	sw	a0,4(a1)
1000737c:	5522                	lw	a0,40(sp)
1000737e:	c188                	sw	a0,0(a1)
10007380:	a029                	j	1000738a <core::alloc::layout::Layout::repeat+0x88>
10007382:	45b2                	lw	a1,12(sp)
10007384:	4501                	li	a0,0
10007386:	c188                	sw	a0,0(a1)
10007388:	a009                	j	1000738a <core::alloc::layout::Layout::repeat+0x88>
1000738a:	40f6                	lw	ra,92(sp)
1000738c:	6125                	addi	sp,sp,96
1000738e:	8082                	ret

10007390 <core::option::Option<T>::unwrap_or>:
10007390:	1101                	addi	sp,sp,-32
10007392:	c432                	sw	a2,8(sp)
10007394:	c62a                	sw	a0,12(sp)
10007396:	c82e                	sw	a1,16(sp)
10007398:	cc32                	sw	a2,24(sp)
1000739a:	4532                	lw	a0,12(sp)
1000739c:	e509                	bnez	a0,100073a6 <core::option::Option<T>::unwrap_or+0x16>
1000739e:	a009                	j	100073a0 <core::option::Option<T>::unwrap_or+0x10>
100073a0:	4522                	lw	a0,8(sp)
100073a2:	ca2a                	sw	a0,20(sp)
100073a4:	a029                	j	100073ae <core::option::Option<T>::unwrap_or+0x1e>
100073a6:	4542                	lw	a0,16(sp)
100073a8:	ce2a                	sw	a0,28(sp)
100073aa:	ca2a                	sw	a0,20(sp)
100073ac:	a009                	j	100073ae <core::option::Option<T>::unwrap_or+0x1e>
100073ae:	4552                	lw	a0,20(sp)
100073b0:	6105                	addi	sp,sp,32
100073b2:	8082                	ret

100073b4 <core::ub_checks::maybe_is_nonoverlapping::runtime>:
100073b4:	7139                	addi	sp,sp,-64
100073b6:	ce2a                	sw	a0,28(sp)
100073b8:	d02e                	sw	a1,32(sp)
100073ba:	d232                	sw	a2,36(sp)
100073bc:	d436                	sw	a3,40(sp)
100073be:	872a                	mv	a4,a0
100073c0:	c23a                	sw	a4,4(sp)
100073c2:	d62a                	sw	a0,44(sp)
100073c4:	852e                	mv	a0,a1
100073c6:	c42a                	sw	a0,8(sp)
100073c8:	d82e                	sw	a1,48(sp)
100073ca:	02d605b3          	mul	a1,a2,a3
100073ce:	c62e                	sw	a1,12(sp)
100073d0:	02d63533          	mulhu	a0,a2,a3
100073d4:	00a03633          	snez	a2,a0
100073d8:	02c10ba3          	sb	a2,55(sp)
100073dc:	dc2e                	sw	a1,56(sp)
100073de:	ed11                	bnez	a0,100073fa <core::ub_checks::maybe_is_nonoverlapping::runtime+0x46>
100073e0:	a009                	j	100073e2 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x2e>
100073e2:	4512                	lw	a0,4(sp)
100073e4:	45a2                	lw	a1,8(sp)
100073e6:	4632                	lw	a2,12(sp)
100073e8:	ca32                	sw	a2,20(sp)
100073ea:	4605                	li	a2,1
100073ec:	c832                	sw	a2,16(sp)
100073ee:	4652                	lw	a2,20(sp)
100073f0:	c032                	sw	a2,0(sp)
100073f2:	de32                	sw	a2,60(sp)
100073f4:	02b56263          	bltu	a0,a1,10007418 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x64>
100073f8:	a819                	j	1000740e <core::ub_checks::maybe_is_nonoverlapping::runtime+0x5a>
100073fa:	1000d537          	lui	a0,0x1000d
100073fe:	ee550513          	addi	a0,a0,-283 # 1000cee5 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.12>
10007402:	03d00593          	li	a1,61
10007406:	00001097          	auipc	ra,0x1
1000740a:	50e080e7          	jalr	1294(ra) # 10008914 <core::panicking::panic_nounwind>
1000740e:	4512                	lw	a0,4(sp)
10007410:	45a2                	lw	a1,8(sp)
10007412:	8d0d                	sub	a0,a0,a1
10007414:	cc2a                	sw	a0,24(sp)
10007416:	a031                	j	10007422 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10007418:	4522                	lw	a0,8(sp)
1000741a:	4592                	lw	a1,4(sp)
1000741c:	8d0d                	sub	a0,a0,a1
1000741e:	cc2a                	sw	a0,24(sp)
10007420:	a009                	j	10007422 <core::ub_checks::maybe_is_nonoverlapping::runtime+0x6e>
10007422:	4582                	lw	a1,0(sp)
10007424:	4562                	lw	a0,24(sp)
10007426:	00b53533          	sltu	a0,a0,a1
1000742a:	00154513          	xori	a0,a0,1
1000742e:	6121                	addi	sp,sp,64
10007430:	8082                	ret

10007432 <<T as alloc::slice::hack::ConvertVec>::to_vec>:
10007432:	7139                	addi	sp,sp,-64
10007434:	de06                	sw	ra,60(sp)
10007436:	c032                	sw	a2,0(sp)
10007438:	c42e                	sw	a1,8(sp)
1000743a:	862a                	mv	a2,a0
1000743c:	4502                	lw	a0,0(sp)
1000743e:	c232                	sw	a2,4(sp)
10007440:	ce2e                	sw	a1,28(sp)
10007442:	d02a                	sw	a0,32(sp)
10007444:	d42a                	sw	a0,40(sp)
10007446:	1000d6b7          	lui	a3,0x1000d
1000744a:	f9468693          	addi	a3,a3,-108 # 1000cf94 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.14>
1000744e:	4605                	li	a2,1
10007450:	85b2                	mv	a1,a2
10007452:	fffff097          	auipc	ra,0xfffff
10007456:	30a080e7          	jalr	778(ra) # 1000675c <alloc::raw_vec::RawVecInner<A>::with_capacity_in>
1000745a:	862a                	mv	a2,a0
1000745c:	852e                	mv	a0,a1
1000745e:	45a2                	lw	a1,8(sp)
10007460:	c832                	sw	a2,16(sp)
10007462:	ca2a                	sw	a0,20(sp)
10007464:	4501                	li	a0,0
10007466:	cc2a                	sw	a0,24(sp)
10007468:	d62e                	sw	a1,44(sp)
1000746a:	0808                	addi	a0,sp,16
1000746c:	d82a                	sw	a0,48(sp)
1000746e:	4552                	lw	a0,20(sp)
10007470:	c62a                	sw	a0,12(sp)
10007472:	da2a                	sw	a0,52(sp)
10007474:	a009                	j	10007476 <<T as alloc::slice::hack::ConvertVec>::to_vec+0x44>
10007476:	4702                	lw	a4,0(sp)
10007478:	45b2                	lw	a1,12(sp)
1000747a:	4522                	lw	a0,8(sp)
1000747c:	4685                	li	a3,1
1000747e:	8636                	mv	a2,a3
10007480:	ffffe097          	auipc	ra,0xffffe
10007484:	378080e7          	jalr	888(ra) # 100057f8 <core::intrinsics::copy_nonoverlapping::precondition_check>
10007488:	a009                	j	1000748a <<T as alloc::slice::hack::ConvertVec>::to_vec+0x58>
1000748a:	4602                	lw	a2,0(sp)
1000748c:	45a2                	lw	a1,8(sp)
1000748e:	4532                	lw	a0,12(sp)
10007490:	00003097          	auipc	ra,0x3
10007494:	768080e7          	jalr	1896(ra) # 1000abf8 <memcpy>
10007498:	4592                	lw	a1,4(sp)
1000749a:	4502                	lw	a0,0(sp)
1000749c:	0810                	addi	a2,sp,16
1000749e:	dc32                	sw	a2,56(sp)
100074a0:	cc2a                	sw	a0,24(sp)
100074a2:	4562                	lw	a0,24(sp)
100074a4:	c588                	sw	a0,8(a1)
100074a6:	4552                	lw	a0,20(sp)
100074a8:	c1c8                	sw	a0,4(a1)
100074aa:	4542                	lw	a0,16(sp)
100074ac:	c188                	sw	a0,0(a1)
100074ae:	50f2                	lw	ra,60(sp)
100074b0:	6121                	addi	sp,sp,64
100074b2:	8082                	ret

100074b4 <alloc::vec::in_place_collect::from_iter_in_place>:
100074b4:	7175                	addi	sp,sp,-144
100074b6:	c706                	sw	ra,140(sp)
100074b8:	c82e                	sw	a1,16(sp)
100074ba:	85aa                	mv	a1,a0
100074bc:	4542                	lw	a0,16(sp)
100074be:	ca2e                	sw	a1,20(sp)
100074c0:	4581                	li	a1,0
100074c2:	02b10923          	sb	a1,50(sp)
100074c6:	4605                	li	a2,1
100074c8:	02c10a23          	sb	a2,52(sp)
100074cc:	02c10aa3          	sb	a2,53(sp)
100074d0:	02b10b23          	sb	a1,54(sp)
100074d4:	1000d5b7          	lui	a1,0x1000d
100074d8:	ff458593          	addi	a1,a1,-12 # 1000cff4 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.17>
100074dc:	dc2e                	sw	a1,56(sp)
100074de:	1000d5b7          	lui	a1,0x1000d
100074e2:	02058593          	addi	a1,a1,32 # 1000d020 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.19>
100074e6:	de2e                	sw	a1,60(sp)
100074e8:	fffff097          	auipc	ra,0xfffff
100074ec:	656080e7          	jalr	1622(ra) # 10006b3e <<core::iter::adapters::map::Map<I,F> as core::iter::adapters::SourceIter>::as_inner>
100074f0:	00000097          	auipc	ra,0x0
100074f4:	ab2080e7          	jalr	-1358(ra) # 10006fa2 <<alloc::vec::into_iter::IntoIter<T> as alloc::vec::in_place_collect::AsVecIntoIter>::as_into_iter>
100074f8:	c2aa                	sw	a0,68(sp)
100074fa:	410c                	lw	a1,0(a0)
100074fc:	c4ae                	sw	a1,72(sp)
100074fe:	414c                	lw	a1,4(a0)
10007500:	cc2e                	sw	a1,24(sp)
10007502:	450c                	lw	a1,8(a0)
10007504:	c6ae                	sw	a1,76(sp)
10007506:	410c                	lw	a1,0(a0)
10007508:	ce2e                	sw	a1,28(sp)
1000750a:	c8ae                	sw	a1,80(sp)
1000750c:	454c                	lw	a1,12(a0)
1000750e:	d02e                	sw	a1,32(sp)
10007510:	caae                	sw	a1,84(sp)
10007512:	4508                	lw	a0,8(a0)
10007514:	d22a                	sw	a0,36(sp)
10007516:	ccaa                	sw	a0,88(sp)
10007518:	02000513          	li	a0,32
1000751c:	ceaa                	sw	a0,92(sp)
1000751e:	a009                	j	10007520 <alloc::vec::in_place_collect::from_iter_in_place+0x6c>
10007520:	5512                	lw	a0,36(sp)
10007522:	02000593          	li	a1,32
10007526:	ffffe097          	auipc	ra,0xffffe
1000752a:	554080e7          	jalr	1364(ra) # 10005a7a <core::num::<impl usize>::unchecked_mul::precondition_check>
1000752e:	a009                	j	10007530 <alloc::vec::in_place_collect::from_iter_in_place+0x7c>
10007530:	46e2                	lw	a3,24(sp)
10007532:	4542                	lw	a0,16(sp)
10007534:	5602                	lw	a2,32(sp)
10007536:	45f2                	lw	a1,28(sp)
10007538:	5712                	lw	a4,36(sp)
1000753a:	0716                	slli	a4,a4,0x5
1000753c:	8315                	srli	a4,a4,0x5
1000753e:	c23a                	sw	a4,4(sp)
10007540:	d0ba                	sw	a4,96(sp)
10007542:	d436                	sw	a3,40(sp)
10007544:	d2ae                	sw	a1,100(sp)
10007546:	d4ae                	sw	a1,104(sp)
10007548:	fffff097          	auipc	ra,0xfffff
1000754c:	45c080e7          	jalr	1116(ra) # 100069a4 <<I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place>
10007550:	85aa                	mv	a1,a0
10007552:	4542                	lw	a0,16(sp)
10007554:	862e                	mv	a2,a1
10007556:	c432                	sw	a2,8(sp)
10007558:	d6ae                	sw	a1,108(sp)
1000755a:	fffff097          	auipc	ra,0xfffff
1000755e:	5e4080e7          	jalr	1508(ra) # 10006b3e <<core::iter::adapters::map::Map<I,F> as core::iter::adapters::SourceIter>::as_inner>
10007562:	00000097          	auipc	ra,0x0
10007566:	a40080e7          	jalr	-1472(ra) # 10006fa2 <<alloc::vec::into_iter::IntoIter<T> as alloc::vec::in_place_collect::AsVecIntoIter>::as_into_iter>
1000756a:	45e2                	lw	a1,24(sp)
1000756c:	862a                	mv	a2,a0
1000756e:	c632                	sw	a2,12(sp)
10007570:	d8aa                	sw	a0,112(sp)
10007572:	00450613          	addi	a2,a0,4
10007576:	dab2                	sw	a2,116(sp)
10007578:	1030                	addi	a2,sp,40
1000757a:	dcb2                	sw	a2,120(sp)
1000757c:	4148                	lw	a0,4(a0)
1000757e:	00b51463          	bne	a0,a1,10007586 <alloc::vec::in_place_collect::from_iter_in_place+0xd2>
10007582:	a009                	j	10007584 <alloc::vec::in_place_collect::from_iter_in_place+0xd0>
10007584:	a011                	j	10007588 <alloc::vec::in_place_collect::from_iter_in_place+0xd4>
10007586:	a009                	j	10007588 <alloc::vec::in_place_collect::from_iter_in_place+0xd4>
10007588:	4532                	lw	a0,12(sp)
1000758a:	45f2                	lw	a1,28(sp)
1000758c:	deae                	sw	a1,124(sp)
1000758e:	00000097          	auipc	ra,0x0
10007592:	03e080e7          	jalr	62(ra) # 100075cc <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining>
10007596:	a009                	j	10007598 <alloc::vec::in_place_collect::from_iter_in_place+0xe4>
10007598:	a009                	j	1000759a <alloc::vec::in_place_collect::from_iter_in_place+0xe6>
1000759a:	a009                	j	1000759c <alloc::vec::in_place_collect::from_iter_in_place+0xe8>
1000759c:	a009                	j	1000759e <alloc::vec::in_place_collect::from_iter_in_place+0xea>
1000759e:	4572                	lw	a0,28(sp)
100075a0:	c12a                	sw	a0,128(sp)
100075a2:	c32a                	sw	a0,132(sp)
100075a4:	a009                	j	100075a6 <alloc::vec::in_place_collect::from_iter_in_place+0xf2>
100075a6:	4512                	lw	a0,4(sp)
100075a8:	d62a                	sw	a0,44(sp)
100075aa:	a009                	j	100075ac <alloc::vec::in_place_collect::from_iter_in_place+0xf8>
100075ac:	4542                	lw	a0,16(sp)
100075ae:	45a2                	lw	a1,8(sp)
100075b0:	4652                	lw	a2,20(sp)
100075b2:	46f2                	lw	a3,28(sp)
100075b4:	5732                	lw	a4,44(sp)
100075b6:	c53a                	sw	a4,136(sp)
100075b8:	c218                	sw	a4,0(a2)
100075ba:	c254                	sw	a3,4(a2)
100075bc:	c60c                	sw	a1,8(a2)
100075be:	ffffe097          	auipc	ra,0xffffe
100075c2:	5b4080e7          	jalr	1460(ra) # 10005b72 <core::ptr::drop_in_place<core::iter::adapters::map::Map<alloc::vec::into_iter::IntoIter<freertos_rust::base::FreeRtosTaskStatusFfi>,freertos_rust::task::FreeRtosUtils::get_all_tasks::{{closure}}>>>
100075c6:	40ba                	lw	ra,140(sp)
100075c8:	6149                	addi	sp,sp,144
100075ca:	8082                	ret

100075cc <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining>:
100075cc:	715d                	addi	sp,sp,-80
100075ce:	c686                	sw	ra,76(sp)
100075d0:	c82a                	sw	a0,16(sp)
100075d2:	d42a                	sw	a0,40(sp)
100075d4:	cc2a                	sw	a0,24(sp)
100075d6:	414c                	lw	a1,4(a0)
100075d8:	c42e                	sw	a1,8(sp)
100075da:	d62e                	sw	a1,44(sp)
100075dc:	d82e                	sw	a1,48(sp)
100075de:	082c                	addi	a1,sp,24
100075e0:	da2e                	sw	a1,52(sp)
100075e2:	00000097          	auipc	ra,0x0
100075e6:	bb2080e7          	jalr	-1102(ra) # 10007194 <core::iter::traits::exact_size::ExactSizeIterator::len>
100075ea:	45a2                	lw	a1,8(sp)
100075ec:	4642                	lw	a2,16(sp)
100075ee:	86aa                	mv	a3,a0
100075f0:	c636                	sw	a3,12(sp)
100075f2:	dc2a                	sw	a0,56(sp)
100075f4:	de2e                	sw	a1,60(sp)
100075f6:	c0aa                	sw	a0,64(sp)
100075f8:	4501                	li	a0,0
100075fa:	ca2a                	sw	a0,20(sp)
100075fc:	c608                	sw	a0,8(a2)
100075fe:	ce2a                	sw	a0,28(sp)
10007600:	4511                	li	a0,4
10007602:	d02a                	sw	a0,32(sp)
10007604:	0868                	addi	a0,sp,28
10007606:	c2aa                	sw	a0,68(sp)
10007608:	5582                	lw	a1,32(sp)
1000760a:	c20c                	sw	a1,0(a2)
1000760c:	ffffe097          	auipc	ra,0xffffe
10007610:	5d6080e7          	jalr	1494(ra) # 10005be2 <core::ptr::drop_in_place<alloc::raw_vec::RawVec<freertos_rust::base::FreeRtosTaskStatusFfi>>>
10007614:	4642                	lw	a2,16(sp)
10007616:	4552                	lw	a0,20(sp)
10007618:	420c                	lw	a1,0(a2)
1000761a:	c24c                	sw	a1,4(a2)
1000761c:	420c                	lw	a1,0(a2)
1000761e:	c4ae                	sw	a1,72(sp)
10007620:	c64c                	sw	a1,12(a2)
10007622:	d22a                	sw	a0,36(sp)
10007624:	a009                	j	10007626 <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining+0x5a>
10007626:	45b2                	lw	a1,12(sp)
10007628:	5512                	lw	a0,36(sp)
1000762a:	00b50763          	beq	a0,a1,10007638 <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining+0x6c>
1000762e:	a009                	j	10007630 <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining+0x64>
10007630:	5512                	lw	a0,36(sp)
10007632:	0505                	addi	a0,a0,1
10007634:	d22a                	sw	a0,36(sp)
10007636:	bfc5                	j	10007626 <alloc::vec::into_iter::IntoIter<T,A>::forget_allocation_drop_remaining+0x5a>
10007638:	40b6                	lw	ra,76(sp)
1000763a:	6161                	addi	sp,sp,80
1000763c:	8082                	ret

1000763e <alloc::alloc::alloc_zeroed>:
1000763e:	1101                	addi	sp,sp,-32
10007640:	ce06                	sw	ra,28(sp)
10007642:	c02a                	sw	a0,0(sp)
10007644:	c22e                	sw	a1,4(sp)
10007646:	1000f537          	lui	a0,0x1000f
1000764a:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
1000764e:	c62a                	sw	a0,12(sp)
10007650:	a009                	j	10007652 <alloc::alloc::alloc_zeroed+0x14>
10007652:	1000f537          	lui	a0,0x1000f
10007656:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
1000765a:	4585                	li	a1,1
1000765c:	4601                	li	a2,0
1000765e:	00000097          	auipc	ra,0x0
10007662:	9c2080e7          	jalr	-1598(ra) # 10007020 <core::ptr::read_volatile::precondition_check>
10007666:	a009                	j	10007668 <alloc::alloc::alloc_zeroed+0x2a>
10007668:	1000f537          	lui	a0,0x1000f
1000766c:	02154503          	lbu	a0,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
10007670:	00a109a3          	sb	a0,19(sp)
10007674:	858a                	mv	a1,sp
10007676:	ca2e                	sw	a1,20(sp)
10007678:	4512                	lw	a0,4(sp)
1000767a:	cc2e                	sw	a1,24(sp)
1000767c:	4582                	lw	a1,0(sp)
1000767e:	c42e                	sw	a1,8(sp)
10007680:	45a2                	lw	a1,8(sp)
10007682:	ffffa097          	auipc	ra,0xffffa
10007686:	230080e7          	jalr	560(ra) # 100018b2 <__rust_alloc_zeroed>
1000768a:	40f2                	lw	ra,28(sp)
1000768c:	6105                	addi	sp,sp,32
1000768e:	8082                	ret

10007690 <alloc::alloc::exchange_malloc>:
10007690:	7179                	addi	sp,sp,-48
10007692:	d606                	sw	ra,44(sp)
10007694:	c02e                	sw	a1,0(sp)
10007696:	c22a                	sw	a0,4(sp)
10007698:	c82a                	sw	a0,16(sp)
1000769a:	ca2e                	sw	a1,20(sp)
1000769c:	4505                	li	a0,1
1000769e:	cc2a                	sw	a0,24(sp)
100076a0:	a009                	j	100076a2 <alloc::alloc::exchange_malloc+0x12>
100076a2:	4582                	lw	a1,0(sp)
100076a4:	4512                	lw	a0,4(sp)
100076a6:	00000097          	auipc	ra,0x0
100076aa:	c24080e7          	jalr	-988(ra) # 100072ca <core::alloc::layout::Layout::from_size_align_unchecked::precondition_check>
100076ae:	a009                	j	100076b0 <alloc::alloc::exchange_malloc+0x20>
100076b0:	4612                	lw	a2,4(sp)
100076b2:	4582                	lw	a1,0(sp)
100076b4:	ce2e                	sw	a1,28(sp)
100076b6:	d032                	sw	a2,32(sp)
100076b8:	4505                	li	a0,1
100076ba:	4681                	li	a3,0
100076bc:	00000097          	auipc	ra,0x0
100076c0:	07e080e7          	jalr	126(ra) # 1000773a <alloc::alloc::Global::alloc_impl>
100076c4:	c42a                	sw	a0,8(sp)
100076c6:	c62e                	sw	a1,12(sp)
100076c8:	4522                	lw	a0,8(sp)
100076ca:	c909                	beqz	a0,100076dc <alloc::alloc::exchange_malloc+0x4c>
100076cc:	a009                	j	100076ce <alloc::alloc::exchange_malloc+0x3e>
100076ce:	4522                	lw	a0,8(sp)
100076d0:	45b2                	lw	a1,12(sp)
100076d2:	d22a                	sw	a0,36(sp)
100076d4:	d42e                	sw	a1,40(sp)
100076d6:	50b2                	lw	ra,44(sp)
100076d8:	6145                	addi	sp,sp,48
100076da:	8082                	ret
100076dc:	4592                	lw	a1,4(sp)
100076de:	4502                	lw	a0,0(sp)
100076e0:	00001097          	auipc	ra,0x1
100076e4:	8ea080e7          	jalr	-1814(ra) # 10007fca <alloc::alloc::handle_alloc_error>

100076e8 <alloc::alloc::alloc>:
100076e8:	1101                	addi	sp,sp,-32
100076ea:	ce06                	sw	ra,28(sp)
100076ec:	c02a                	sw	a0,0(sp)
100076ee:	c22e                	sw	a1,4(sp)
100076f0:	1000f537          	lui	a0,0x1000f
100076f4:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
100076f8:	c62a                	sw	a0,12(sp)
100076fa:	a009                	j	100076fc <alloc::alloc::alloc+0x14>
100076fc:	1000f537          	lui	a0,0x1000f
10007700:	02150513          	addi	a0,a0,33 # 1000f021 <__rust_no_alloc_shim_is_unstable>
10007704:	4585                	li	a1,1
10007706:	4601                	li	a2,0
10007708:	00000097          	auipc	ra,0x0
1000770c:	918080e7          	jalr	-1768(ra) # 10007020 <core::ptr::read_volatile::precondition_check>
10007710:	a009                	j	10007712 <alloc::alloc::alloc+0x2a>
10007712:	1000f537          	lui	a0,0x1000f
10007716:	02154503          	lbu	a0,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
1000771a:	00a109a3          	sb	a0,19(sp)
1000771e:	858a                	mv	a1,sp
10007720:	ca2e                	sw	a1,20(sp)
10007722:	4512                	lw	a0,4(sp)
10007724:	cc2e                	sw	a1,24(sp)
10007726:	4582                	lw	a1,0(sp)
10007728:	c42e                	sw	a1,8(sp)
1000772a:	45a2                	lw	a1,8(sp)
1000772c:	ffffa097          	auipc	ra,0xffffa
10007730:	0dc080e7          	jalr	220(ra) # 10001808 <__rust_alloc>
10007734:	40f2                	lw	ra,28(sp)
10007736:	6105                	addi	sp,sp,32
10007738:	8082                	ret

1000773a <alloc::alloc::Global::alloc_impl>:
1000773a:	7175                	addi	sp,sp,-144
1000773c:	c706                	sw	ra,140(sp)
1000773e:	8736                	mv	a4,a3
10007740:	ca3a                	sw	a4,20(sp)
10007742:	ce2e                	sw	a1,28(sp)
10007744:	d032                	sw	a2,32(sp)
10007746:	de2a                	sw	a0,60(sp)
10007748:	04d10123          	sb	a3,66(sp)
1000774c:	4501                	li	a0,0
1000774e:	c2aa                	sw	a0,68(sp)
10007750:	c4aa                	sw	a0,72(sp)
10007752:	0868                	addi	a0,sp,28
10007754:	caaa                	sw	a0,84(sp)
10007756:	5502                	lw	a0,32(sp)
10007758:	cc2a                	sw	a0,24(sp)
1000775a:	ccaa                	sw	a0,88(sp)
1000775c:	ed11                	bnez	a0,10007778 <alloc::alloc::Global::alloc_impl+0x3e>
1000775e:	a009                	j	10007760 <alloc::alloc::Global::alloc_impl+0x26>
10007760:	0868                	addi	a0,sp,28
10007762:	ceaa                	sw	a0,92(sp)
10007764:	4572                	lw	a0,28(sp)
10007766:	c62a                	sw	a0,12(sp)
10007768:	85aa                	mv	a1,a0
1000776a:	c82e                	sw	a1,16(sp)
1000776c:	d0aa                	sw	a0,96(sp)
1000776e:	d2aa                	sw	a0,100(sp)
10007770:	d4aa                	sw	a0,104(sp)
10007772:	4501                	li	a0,0
10007774:	d6aa                	sw	a0,108(sp)
10007776:	a029                	j	10007780 <alloc::alloc::Global::alloc_impl+0x46>
10007778:	4552                	lw	a0,20(sp)
1000777a:	8905                	andi	a0,a0,1
1000777c:	e915                	bnez	a0,100077b0 <alloc::alloc::Global::alloc_impl+0x76>
1000777e:	a00d                	j	100077a0 <alloc::alloc::Global::alloc_impl+0x66>
10007780:	4542                	lw	a0,16(sp)
10007782:	00000097          	auipc	ra,0x0
10007786:	97a080e7          	jalr	-1670(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
1000778a:	a009                	j	1000778c <alloc::alloc::Global::alloc_impl+0x52>
1000778c:	4532                	lw	a0,12(sp)
1000778e:	d22a                	sw	a0,36(sp)
10007790:	4501                	li	a0,0
10007792:	d42a                	sw	a0,40(sp)
10007794:	a009                	j	10007796 <alloc::alloc::Global::alloc_impl+0x5c>
10007796:	5512                	lw	a0,36(sp)
10007798:	55a2                	lw	a1,40(sp)
1000779a:	40ba                	lw	ra,140(sp)
1000779c:	6149                	addi	sp,sp,144
1000779e:	8082                	ret
100077a0:	4572                	lw	a0,28(sp)
100077a2:	5582                	lw	a1,32(sp)
100077a4:	00000097          	auipc	ra,0x0
100077a8:	f44080e7          	jalr	-188(ra) # 100076e8 <alloc::alloc::alloc>
100077ac:	d62a                	sw	a0,44(sp)
100077ae:	a809                	j	100077c0 <alloc::alloc::Global::alloc_impl+0x86>
100077b0:	4572                	lw	a0,28(sp)
100077b2:	5582                	lw	a1,32(sp)
100077b4:	00000097          	auipc	ra,0x0
100077b8:	e8a080e7          	jalr	-374(ra) # 1000763e <alloc::alloc::alloc_zeroed>
100077bc:	d62a                	sw	a0,44(sp)
100077be:	a009                	j	100077c0 <alloc::alloc::Global::alloc_impl+0x86>
100077c0:	5532                	lw	a0,44(sp)
100077c2:	c42a                	sw	a0,8(sp)
100077c4:	d8aa                	sw	a0,112(sp)
100077c6:	ed19                	bnez	a0,100077e4 <alloc::alloc::Global::alloc_impl+0xaa>
100077c8:	a009                	j	100077ca <alloc::alloc::Global::alloc_impl+0x90>
100077ca:	4501                	li	a0,0
100077cc:	dc2a                	sw	a0,56(sp)
100077ce:	da2a                	sw	a0,52(sp)
100077d0:	1000b537          	lui	a0,0x1000b
100077d4:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
100077d8:	e1c50513          	addi	a0,a0,-484
100077dc:	4148                	lw	a0,4(a0)
100077de:	d22e                	sw	a1,36(sp)
100077e0:	d42a                	sw	a0,40(sp)
100077e2:	bf55                	j	10007796 <alloc::alloc::Global::alloc_impl+0x5c>
100077e4:	a009                	j	100077e6 <alloc::alloc::Global::alloc_impl+0xac>
100077e6:	4522                	lw	a0,8(sp)
100077e8:	00000097          	auipc	ra,0x0
100077ec:	914080e7          	jalr	-1772(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
100077f0:	a009                	j	100077f2 <alloc::alloc::Global::alloc_impl+0xb8>
100077f2:	4562                	lw	a0,24(sp)
100077f4:	45a2                	lw	a1,8(sp)
100077f6:	dc2e                	sw	a1,56(sp)
100077f8:	55e2                	lw	a1,56(sp)
100077fa:	daae                	sw	a1,116(sp)
100077fc:	da2e                	sw	a1,52(sp)
100077fe:	55d2                	lw	a1,52(sp)
10007800:	dcae                	sw	a1,120(sp)
10007802:	d82e                	sw	a1,48(sp)
10007804:	55c2                	lw	a1,48(sp)
10007806:	c22e                	sw	a1,4(sp)
10007808:	deae                	sw	a1,124(sp)
1000780a:	c12e                	sw	a1,128(sp)
1000780c:	c32e                	sw	a1,132(sp)
1000780e:	c52a                	sw	a0,136(sp)
10007810:	a009                	j	10007812 <alloc::alloc::Global::alloc_impl+0xd8>
10007812:	4512                	lw	a0,4(sp)
10007814:	00000097          	auipc	ra,0x0
10007818:	8e8080e7          	jalr	-1816(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
1000781c:	a009                	j	1000781e <alloc::alloc::Global::alloc_impl+0xe4>
1000781e:	4562                	lw	a0,24(sp)
10007820:	4592                	lw	a1,4(sp)
10007822:	d22e                	sw	a1,36(sp)
10007824:	d42a                	sw	a0,40(sp)
10007826:	bf85                	j	10007796 <alloc::alloc::Global::alloc_impl+0x5c>

10007828 <alloc::alloc::Global::grow_impl>:
10007828:	7169                	addi	sp,sp,-304
1000782a:	12112623          	sw	ra,300(sp)
1000782e:	d02e                	sw	a1,32(sp)
10007830:	d22a                	sw	a0,36(sp)
10007832:	88c2                	mv	a7,a6
10007834:	d446                	sw	a7,40(sp)
10007836:	d632                	sw	a2,44(sp)
10007838:	d836                	sw	a3,48(sp)
1000783a:	da3a                	sw	a4,52(sp)
1000783c:	dc3e                	sw	a5,56(sp)
1000783e:	c72a                	sw	a0,140(sp)
10007840:	c92e                	sw	a1,144(sp)
10007842:	09010aa3          	sb	a6,149(sp)
10007846:	1000d537          	lui	a0,0x1000d
1000784a:	07050513          	addi	a0,a0,112 # 1000d070 <.Lanon.138ed4bdabe194216fa102fa0b83d9df.21>
1000784e:	cd2a                	sw	a0,152(sp)
10007850:	4501                	li	a0,0
10007852:	0aa10123          	sb	a0,162(sp)
10007856:	0aa101a3          	sb	a0,163(sp)
1000785a:	1068                	addi	a0,sp,44
1000785c:	d52a                	sw	a0,168(sp)
1000785e:	5542                	lw	a0,48(sp)
10007860:	c2aa                	sw	a0,68(sp)
10007862:	4516                	lw	a0,68(sp)
10007864:	ed11                	bnez	a0,10007880 <alloc::alloc::Global::grow_impl+0x58>
10007866:	a009                	j	10007868 <alloc::alloc::Global::grow_impl+0x40>
10007868:	5512                	lw	a0,36(sp)
1000786a:	56a2                	lw	a3,40(sp)
1000786c:	55d2                	lw	a1,52(sp)
1000786e:	5662                	lw	a2,56(sp)
10007870:	8a85                	andi	a3,a3,1
10007872:	00000097          	auipc	ra,0x0
10007876:	ec8080e7          	jalr	-312(ra) # 1000773a <alloc::alloc::Global::alloc_impl>
1000787a:	de2a                	sw	a0,60(sp)
1000787c:	c0ae                	sw	a1,64(sp)
1000787e:	a00d                	j	100078a0 <alloc::alloc::Global::grow_impl+0x78>
10007880:	00c8                	addi	a0,sp,68
10007882:	d72a                	sw	a0,172(sp)
10007884:	1068                	addi	a0,sp,44
10007886:	d92a                	sw	a0,176(sp)
10007888:	5532                	lw	a0,44(sp)
1000788a:	dcaa                	sw	a0,120(sp)
1000788c:	5566                	lw	a0,120(sp)
1000788e:	ce2a                	sw	a0,28(sp)
10007890:	184c                	addi	a1,sp,52
10007892:	db2e                	sw	a1,180(sp)
10007894:	55d2                	lw	a1,52(sp)
10007896:	deae                	sw	a1,124(sp)
10007898:	55f6                	lw	a1,124(sp)
1000789a:	02b50763          	beq	a0,a1,100078c8 <alloc::alloc::Global::grow_impl+0xa0>
1000789e:	a039                	j	100078ac <alloc::alloc::Global::grow_impl+0x84>
100078a0:	5572                	lw	a0,60(sp)
100078a2:	4586                	lw	a1,64(sp)
100078a4:	12c12083          	lw	ra,300(sp)
100078a8:	6155                	addi	sp,sp,304
100078aa:	8082                	ret
100078ac:	5512                	lw	a0,36(sp)
100078ae:	56a2                	lw	a3,40(sp)
100078b0:	55d2                	lw	a1,52(sp)
100078b2:	5662                	lw	a2,56(sp)
100078b4:	8a85                	andi	a3,a3,1
100078b6:	00000097          	auipc	ra,0x0
100078ba:	e84080e7          	jalr	-380(ra) # 1000773a <alloc::alloc::Global::alloc_impl>
100078be:	d4aa                	sw	a0,104(sp)
100078c0:	d6ae                	sw	a1,108(sp)
100078c2:	5526                	lw	a0,104(sp)
100078c4:	e115                	bnez	a0,100078e8 <alloc::alloc::Global::grow_impl+0xc0>
100078c6:	a091                	j	1000790a <alloc::alloc::Global::grow_impl+0xe2>
100078c8:	1848                	addi	a0,sp,52
100078ca:	d1aa                	sw	a0,224(sp)
100078cc:	5562                	lw	a0,56(sp)
100078ce:	ca2a                	sw	a0,20(sp)
100078d0:	d3aa                	sw	a0,228(sp)
100078d2:	106c                	addi	a1,sp,44
100078d4:	d5ae                	sw	a1,232(sp)
100078d6:	4596                	lw	a1,68(sp)
100078d8:	00b53533          	sltu	a0,a0,a1
100078dc:	00154513          	xori	a0,a0,1
100078e0:	cc2a                	sw	a0,24(sp)
100078e2:	0ea107a3          	sb	a0,239(sp)
100078e6:	a851                	j	1000797a <alloc::alloc::Global::grow_impl+0x152>
100078e8:	5582                	lw	a1,32(sp)
100078ea:	5626                	lw	a2,104(sp)
100078ec:	5536                	lw	a0,108(sp)
100078ee:	dd32                	sw	a2,184(sp)
100078f0:	df2a                	sw	a0,188(sp)
100078f2:	d0b2                	sw	a2,96(sp)
100078f4:	d2aa                	sw	a0,100(sp)
100078f6:	5506                	lw	a0,96(sp)
100078f8:	c62a                	sw	a0,12(sp)
100078fa:	5616                	lw	a2,100(sp)
100078fc:	c832                	sw	a2,16(sp)
100078fe:	c1aa                	sw	a0,192(sp)
10007900:	c3b2                	sw	a2,196(sp)
10007902:	c5ae                	sw	a1,200(sp)
10007904:	c7ae                	sw	a1,204(sp)
10007906:	c9aa                	sw	a0,208(sp)
10007908:	a819                	j	1000791e <alloc::alloc::Global::grow_impl+0xf6>
1000790a:	1000b537          	lui	a0,0x1000b
1000790e:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10007912:	e1c50513          	addi	a0,a0,-484
10007916:	4148                	lw	a0,4(a0)
10007918:	de2e                	sw	a1,60(sp)
1000791a:	c0aa                	sw	a0,64(sp)
1000791c:	b751                	j	100078a0 <alloc::alloc::Global::grow_impl+0x78>
1000791e:	45b2                	lw	a1,12(sp)
10007920:	5502                	lw	a0,32(sp)
10007922:	4716                	lw	a4,68(sp)
10007924:	4685                	li	a3,1
10007926:	8636                	mv	a2,a3
10007928:	ffffe097          	auipc	ra,0xffffe
1000792c:	ed0080e7          	jalr	-304(ra) # 100057f8 <core::intrinsics::copy_nonoverlapping::precondition_check>
10007930:	a009                	j	10007932 <alloc::alloc::Global::grow_impl+0x10a>
10007932:	5582                	lw	a1,32(sp)
10007934:	4532                	lw	a0,12(sp)
10007936:	4616                	lw	a2,68(sp)
10007938:	00003097          	auipc	ra,0x3
1000793c:	2c0080e7          	jalr	704(ra) # 1000abf8 <memcpy>
10007940:	55b2                	lw	a1,44(sp)
10007942:	5542                	lw	a0,48(sp)
10007944:	d8ae                	sw	a1,112(sp)
10007946:	daaa                	sw	a0,116(sp)
10007948:	1888                	addi	a0,sp,112
1000794a:	cbaa                	sw	a0,212(sp)
1000794c:	4516                	lw	a0,68(sp)
1000794e:	e519                	bnez	a0,1000795c <alloc::alloc::Global::grow_impl+0x134>
10007950:	a009                	j	10007952 <alloc::alloc::Global::grow_impl+0x12a>
10007952:	4542                	lw	a0,16(sp)
10007954:	45b2                	lw	a1,12(sp)
10007956:	de2e                	sw	a1,60(sp)
10007958:	c0aa                	sw	a0,64(sp)
1000795a:	b799                	j	100078a0 <alloc::alloc::Global::grow_impl+0x78>
1000795c:	4672                	lw	a2,28(sp)
1000795e:	5502                	lw	a0,32(sp)
10007960:	56b2                	lw	a3,44(sp)
10007962:	55c2                	lw	a1,48(sp)
10007964:	c336                	sw	a3,132(sp)
10007966:	c52e                	sw	a1,136(sp)
10007968:	014c                	addi	a1,sp,132
1000796a:	cdae                	sw	a1,216(sp)
1000796c:	cfae                	sw	a1,220(sp)
1000796e:	4596                	lw	a1,68(sp)
10007970:	ffffa097          	auipc	ra,0xffffa
10007974:	ec4080e7          	jalr	-316(ra) # 10001834 <__rust_dealloc>
10007978:	bfe9                	j	10007952 <alloc::alloc::Global::grow_impl+0x12a>
1000797a:	4562                	lw	a0,24(sp)
1000797c:	8905                	andi	a0,a0,1
1000797e:	ffffe097          	auipc	ra,0xffffe
10007982:	304080e7          	jalr	772(ra) # 10005c82 <core::hint::assert_unchecked::precondition_check>
10007986:	5502                	lw	a0,32(sp)
10007988:	4672                	lw	a2,28(sp)
1000798a:	46d2                	lw	a3,20(sp)
1000798c:	d9aa                	sw	a0,240(sp)
1000798e:	dbaa                	sw	a0,244(sp)
10007990:	5732                	lw	a4,44(sp)
10007992:	55c2                	lw	a1,48(sp)
10007994:	c6ba                	sw	a4,76(sp)
10007996:	c8ae                	sw	a1,80(sp)
10007998:	ddb6                	sw	a3,248(sp)
1000799a:	00ec                	addi	a1,sp,76
1000799c:	dfae                	sw	a1,252(sp)
1000799e:	10b12023          	sw	a1,256(sp)
100079a2:	4596                	lw	a1,68(sp)
100079a4:	ffffa097          	auipc	ra,0xffffa
100079a8:	ecc080e7          	jalr	-308(ra) # 10001870 <__rust_realloc>
100079ac:	c4aa                	sw	a0,72(sp)
100079ae:	4526                	lw	a0,72(sp)
100079b0:	10a12223          	sw	a0,260(sp)
100079b4:	4526                	lw	a0,72(sp)
100079b6:	c12a                	sw	a0,128(sp)
100079b8:	4526                	lw	a0,72(sp)
100079ba:	e509                	bnez	a0,100079c4 <alloc::alloc::Global::grow_impl+0x19c>
100079bc:	a009                	j	100079be <alloc::alloc::Global::grow_impl+0x196>
100079be:	4501                	li	a0,0
100079c0:	ceaa                	sw	a0,92(sp)
100079c2:	a011                	j	100079c6 <alloc::alloc::Global::grow_impl+0x19e>
100079c4:	a021                	j	100079cc <alloc::alloc::Global::grow_impl+0x1a4>
100079c6:	4576                	lw	a0,92(sp)
100079c8:	c919                	beqz	a0,100079de <alloc::alloc::Global::grow_impl+0x1b6>
100079ca:	a829                	j	100079e4 <alloc::alloc::Global::grow_impl+0x1bc>
100079cc:	4526                	lw	a0,72(sp)
100079ce:	fffff097          	auipc	ra,0xfffff
100079d2:	72e080e7          	jalr	1838(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
100079d6:	a009                	j	100079d8 <alloc::alloc::Global::grow_impl+0x1b0>
100079d8:	450a                	lw	a0,128(sp)
100079da:	ceaa                	sw	a0,92(sp)
100079dc:	b7ed                	j	100079c6 <alloc::alloc::Global::grow_impl+0x19e>
100079de:	4501                	li	a0,0
100079e0:	ccaa                	sw	a0,88(sp)
100079e2:	a031                	j	100079ee <alloc::alloc::Global::grow_impl+0x1c6>
100079e4:	4576                	lw	a0,92(sp)
100079e6:	10a12423          	sw	a0,264(sp)
100079ea:	ccaa                	sw	a0,88(sp)
100079ec:	a009                	j	100079ee <alloc::alloc::Global::grow_impl+0x1c6>
100079ee:	4566                	lw	a0,88(sp)
100079f0:	cd11                	beqz	a0,10007a0c <alloc::alloc::Global::grow_impl+0x1e4>
100079f2:	a009                	j	100079f4 <alloc::alloc::Global::grow_impl+0x1cc>
100079f4:	5522                	lw	a0,40(sp)
100079f6:	45e6                	lw	a1,88(sp)
100079f8:	10b12623          	sw	a1,268(sp)
100079fc:	caae                	sw	a1,84(sp)
100079fe:	45d6                	lw	a1,84(sp)
10007a00:	c42e                	sw	a1,8(sp)
10007a02:	10b12823          	sw	a1,272(sp)
10007a06:	8905                	andi	a0,a0,1
10007a08:	e50d                	bnez	a0,10007a32 <alloc::alloc::Global::grow_impl+0x20a>
10007a0a:	a819                	j	10007a20 <alloc::alloc::Global::grow_impl+0x1f8>
10007a0c:	1000b537          	lui	a0,0x1000b
10007a10:	e1c52583          	lw	a1,-484(a0) # 1000ae1c <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0x14>
10007a14:	e1c50513          	addi	a0,a0,-484
10007a18:	4148                	lw	a0,4(a0)
10007a1a:	de2e                	sw	a1,60(sp)
10007a1c:	c0aa                	sw	a0,64(sp)
10007a1e:	b549                	j	100078a0 <alloc::alloc::Global::grow_impl+0x78>
10007a20:	4552                	lw	a0,20(sp)
10007a22:	45a2                	lw	a1,8(sp)
10007a24:	12b12023          	sw	a1,288(sp)
10007a28:	12b12223          	sw	a1,292(sp)
10007a2c:	12a12423          	sw	a0,296(sp)
10007a30:	a099                	j	10007a76 <alloc::alloc::Global::grow_impl+0x24e>
10007a32:	4552                	lw	a0,20(sp)
10007a34:	45a6                	lw	a1,72(sp)
10007a36:	10b12a23          	sw	a1,276(sp)
10007a3a:	45a6                	lw	a1,72(sp)
10007a3c:	4616                	lw	a2,68(sp)
10007a3e:	95b2                	add	a1,a1,a2
10007a40:	c02e                	sw	a1,0(sp)
10007a42:	10b12c23          	sw	a1,280(sp)
10007a46:	4596                	lw	a1,68(sp)
10007a48:	8d0d                	sub	a0,a0,a1
10007a4a:	c22a                	sw	a0,4(sp)
10007a4c:	10a12e23          	sw	a0,284(sp)
10007a50:	a009                	j	10007a52 <alloc::alloc::Global::grow_impl+0x22a>
10007a52:	4502                	lw	a0,0(sp)
10007a54:	4592                	lw	a1,4(sp)
10007a56:	0015b613          	seqz	a2,a1
10007a5a:	4585                	li	a1,1
10007a5c:	ffffe097          	auipc	ra,0xffffe
10007a60:	cc0080e7          	jalr	-832(ra) # 1000571c <core::intrinsics::write_bytes::precondition_check>
10007a64:	a009                	j	10007a66 <alloc::alloc::Global::grow_impl+0x23e>
10007a66:	4612                	lw	a2,4(sp)
10007a68:	4502                	lw	a0,0(sp)
10007a6a:	4581                	li	a1,0
10007a6c:	00003097          	auipc	ra,0x3
10007a70:	258080e7          	jalr	600(ra) # 1000acc4 <memset>
10007a74:	b775                	j	10007a20 <alloc::alloc::Global::grow_impl+0x1f8>
10007a76:	4522                	lw	a0,8(sp)
10007a78:	fffff097          	auipc	ra,0xfffff
10007a7c:	684080e7          	jalr	1668(ra) # 100070fc <core::ptr::non_null::NonNull<T>::new_unchecked::precondition_check>
10007a80:	a009                	j	10007a82 <alloc::alloc::Global::grow_impl+0x25a>
10007a82:	4552                	lw	a0,20(sp)
10007a84:	45a2                	lw	a1,8(sp)
10007a86:	de2e                	sw	a1,60(sp)
10007a88:	c0aa                	sw	a0,64(sp)
10007a8a:	bd19                	j	100078a0 <alloc::alloc::Global::grow_impl+0x78>

10007a8c <<alloc::alloc::Global as core::alloc::Allocator>::deallocate>:
10007a8c:	7139                	addi	sp,sp,-64
10007a8e:	de06                	sw	ra,60(sp)
10007a90:	c42e                	sw	a1,8(sp)
10007a92:	c832                	sw	a2,16(sp)
10007a94:	ca36                	sw	a3,20(sp)
10007a96:	d22a                	sw	a0,36(sp)
10007a98:	d42e                	sw	a1,40(sp)
10007a9a:	0808                	addi	a0,sp,16
10007a9c:	d62a                	sw	a0,44(sp)
10007a9e:	4552                	lw	a0,20(sp)
10007aa0:	c62a                	sw	a0,12(sp)
10007aa2:	e509                	bnez	a0,10007aac <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x20>
10007aa4:	a009                	j	10007aa6 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>
10007aa6:	50f2                	lw	ra,60(sp)
10007aa8:	6121                	addi	sp,sp,64
10007aaa:	8082                	ret
10007aac:	45b2                	lw	a1,12(sp)
10007aae:	4522                	lw	a0,8(sp)
10007ab0:	d82a                	sw	a0,48(sp)
10007ab2:	46c2                	lw	a3,16(sp)
10007ab4:	4652                	lw	a2,20(sp)
10007ab6:	cc36                	sw	a3,24(sp)
10007ab8:	ce32                	sw	a2,28(sp)
10007aba:	0830                	addi	a2,sp,24
10007abc:	da32                	sw	a2,52(sp)
10007abe:	dc32                	sw	a2,56(sp)
10007ac0:	4642                	lw	a2,16(sp)
10007ac2:	d032                	sw	a2,32(sp)
10007ac4:	5602                	lw	a2,32(sp)
10007ac6:	ffffa097          	auipc	ra,0xffffa
10007aca:	d6e080e7          	jalr	-658(ra) # 10001834 <__rust_dealloc>
10007ace:	bfe1                	j	10007aa6 <<alloc::alloc::Global as core::alloc::Allocator>::deallocate+0x1a>

10007ad0 <<alloc::alloc::Global as core::alloc::Allocator>::allocate_zeroed>:
10007ad0:	1141                	addi	sp,sp,-16
10007ad2:	c606                	sw	ra,12(sp)
10007ad4:	c02a                	sw	a0,0(sp)
10007ad6:	c22e                	sw	a1,4(sp)
10007ad8:	c432                	sw	a2,8(sp)
10007ada:	4685                	li	a3,1
10007adc:	00000097          	auipc	ra,0x0
10007ae0:	c5e080e7          	jalr	-930(ra) # 1000773a <alloc::alloc::Global::alloc_impl>
10007ae4:	40b2                	lw	ra,12(sp)
10007ae6:	0141                	addi	sp,sp,16
10007ae8:	8082                	ret

10007aea <<alloc::alloc::Global as core::alloc::Allocator>::grow>:
10007aea:	1101                	addi	sp,sp,-32
10007aec:	ce06                	sw	ra,28(sp)
10007aee:	c22a                	sw	a0,4(sp)
10007af0:	c42e                	sw	a1,8(sp)
10007af2:	c632                	sw	a2,12(sp)
10007af4:	c836                	sw	a3,16(sp)
10007af6:	ca3a                	sw	a4,20(sp)
10007af8:	cc3e                	sw	a5,24(sp)
10007afa:	4801                	li	a6,0
10007afc:	00000097          	auipc	ra,0x0
10007b00:	d2c080e7          	jalr	-724(ra) # 10007828 <alloc::alloc::Global::grow_impl>
10007b04:	40f2                	lw	ra,28(sp)
10007b06:	6105                	addi	sp,sp,32
10007b08:	8082                	ret

10007b0a <<alloc::alloc::Global as core::alloc::Allocator>::allocate>:
10007b0a:	1141                	addi	sp,sp,-16
10007b0c:	c606                	sw	ra,12(sp)
10007b0e:	c02a                	sw	a0,0(sp)
10007b10:	c22e                	sw	a1,4(sp)
10007b12:	c432                	sw	a2,8(sp)
10007b14:	4681                	li	a3,0
10007b16:	00000097          	auipc	ra,0x0
10007b1a:	c24080e7          	jalr	-988(ra) # 1000773a <alloc::alloc::Global::alloc_impl>
10007b1e:	40b2                	lw	ra,12(sp)
10007b20:	0141                	addi	sp,sp,16
10007b22:	8082                	ret

10007b24 <<I as core::iter::adapters::zip::SpecTrustedRandomAccess>::try_get_unchecked>:
10007b24:	1141                	addi	sp,sp,-16
10007b26:	c606                	sw	ra,12(sp)
10007b28:	c22e                	sw	a1,4(sp)
10007b2a:	c432                	sw	a2,8(sp)
10007b2c:	fffff097          	auipc	ra,0xfffff
10007b30:	408080e7          	jalr	1032(ra) # 10006f34 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::traits::iterator::Iterator>::__iterator_get_unchecked>
10007b34:	40b2                	lw	ra,12(sp)
10007b36:	0141                	addi	sp,sp,16
10007b38:	8082                	ret

10007b3a <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop>:
10007b3a:	7179                	addi	sp,sp,-48
10007b3c:	d606                	sw	ra,44(sp)
10007b3e:	cc2a                	sw	a0,24(sp)
10007b40:	c62a                	sw	a0,12(sp)
10007b42:	4532                	lw	a0,12(sp)
10007b44:	c82a                	sw	a0,16(sp)
10007b46:	414c                	lw	a1,4(a0)
10007b48:	ce2e                	sw	a1,28(sp)
10007b4a:	d02e                	sw	a1,32(sp)
10007b4c:	080c                	addi	a1,sp,16
10007b4e:	d22e                	sw	a1,36(sp)
10007b50:	fffff097          	auipc	ra,0xfffff
10007b54:	644080e7          	jalr	1604(ra) # 10007194 <core::iter::traits::exact_size::ExactSizeIterator::len>
10007b58:	85aa                	mv	a1,a0
10007b5a:	c42e                	sw	a1,8(sp)
10007b5c:	d42a                	sw	a0,40(sp)
10007b5e:	4501                	li	a0,0
10007b60:	ca2a                	sw	a0,20(sp)
10007b62:	a009                	j	10007b64 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x2a>
10007b64:	45a2                	lw	a1,8(sp)
10007b66:	4552                	lw	a0,20(sp)
10007b68:	00b50763          	beq	a0,a1,10007b76 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x3c>
10007b6c:	a009                	j	10007b6e <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x34>
10007b6e:	4552                	lw	a0,20(sp)
10007b70:	0505                	addi	a0,a0,1
10007b72:	ca2a                	sw	a0,20(sp)
10007b74:	bfc5                	j	10007b64 <<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop+0x2a>
10007b76:	0068                	addi	a0,sp,12
10007b78:	ffffe097          	auipc	ra,0xffffe
10007b7c:	fe6080e7          	jalr	-26(ra) # 10005b5e <core::ptr::drop_in_place<<alloc::vec::into_iter::IntoIter<T,A> as core::ops::drop::Drop>::drop::DropGuard<freertos_rust::base::FreeRtosTaskStatusFfi,alloc::alloc::Global>>>
10007b80:	50b2                	lw	ra,44(sp)
10007b82:	6145                	addi	sp,sp,48
10007b84:	8082                	ret

10007b86 <<alloc::vec::into_iter::IntoIter<T,A> as core::iter::adapters::SourceIter>::as_inner>:
10007b86:	1141                	addi	sp,sp,-16
10007b88:	c62a                	sw	a0,12(sp)
10007b8a:	0141                	addi	sp,sp,16
10007b8c:	8082                	ret

10007b8e <freertos_rust::utils::str_from_c_string>:
10007b8e:	711d                	addi	sp,sp,-96
10007b90:	ce86                	sw	ra,92(sp)
10007b92:	c62e                	sw	a1,12(sp)
10007b94:	c42a                	sw	a0,8(sp)
10007b96:	c8ae                	sw	a1,80(sp)
10007b98:	0808                	addi	a0,sp,16
10007b9a:	ffffe097          	auipc	ra,0xffffe
10007b9e:	2fc080e7          	jalr	764(ra) # 10005e96 <alloc::vec::Vec<T>::new>
10007ba2:	45b2                	lw	a1,12(sp)
10007ba4:	ce2e                	sw	a1,28(sp)
10007ba6:	a009                	j	10007ba8 <freertos_rust::utils::str_from_c_string+0x1a>
10007ba8:	4572                	lw	a0,28(sp)
10007baa:	00054503          	lbu	a0,0(a0)
10007bae:	e505                	bnez	a0,10007bd6 <freertos_rust::utils::str_from_c_string+0x48>
10007bb0:	a009                	j	10007bb2 <freertos_rust::utils::str_from_c_string+0x24>
10007bb2:	4562                	lw	a0,24(sp)
10007bb4:	de2a                	sw	a0,60(sp)
10007bb6:	4552                	lw	a0,20(sp)
10007bb8:	dc2a                	sw	a0,56(sp)
10007bba:	4542                	lw	a0,16(sp)
10007bbc:	da2a                	sw	a0,52(sp)
10007bbe:	1008                	addi	a0,sp,32
10007bc0:	184c                	addi	a1,sp,52
10007bc2:	ffffe097          	auipc	ra,0xffffe
10007bc6:	476080e7          	jalr	1142(ra) # 10006038 <alloc::string::String::from_utf8>
10007bca:	5502                	lw	a0,32(sp)
10007bcc:	800005b7          	lui	a1,0x80000
10007bd0:	02b50d63          	beq	a0,a1,10007c0a <freertos_rust::utils::str_from_c_string+0x7c>
10007bd4:	a889                	j	10007c26 <freertos_rust::utils::str_from_c_string+0x98>
10007bd6:	4572                	lw	a0,28(sp)
10007bd8:	00054583          	lbu	a1,0(a0)
10007bdc:	1000d637          	lui	a2,0x1000d
10007be0:	0dc60613          	addi	a2,a2,220 # 1000d0dc <.Lanon.138ed4bdabe194216fa102fa0b83d9df.27>
10007be4:	0808                	addi	a0,sp,16
10007be6:	ffffe097          	auipc	ra,0xffffe
10007bea:	334080e7          	jalr	820(ra) # 10005f1a <alloc::vec::Vec<T,A>::push>
10007bee:	4572                	lw	a0,28(sp)
10007bf0:	c22a                	sw	a0,4(sp)
10007bf2:	caaa                	sw	a0,84(sp)
10007bf4:	4605                	li	a2,1
10007bf6:	ccb2                	sw	a2,88(sp)
10007bf8:	85b2                	mv	a1,a2
10007bfa:	ffffe097          	auipc	ra,0xffffe
10007bfe:	020080e7          	jalr	32(ra) # 10005c1a <core::ptr::const_ptr::<impl *const T>::offset::precondition_check>
10007c02:	4512                	lw	a0,4(sp)
10007c04:	0505                	addi	a0,a0,1
10007c06:	ce2a                	sw	a0,28(sp)
10007c08:	b745                	j	10007ba8 <freertos_rust::utils::str_from_c_string+0x1a>
10007c0a:	45a2                	lw	a1,8(sp)
10007c0c:	5532                	lw	a0,44(sp)
10007c0e:	c4aa                	sw	a0,72(sp)
10007c10:	5522                	lw	a0,40(sp)
10007c12:	c2aa                	sw	a0,68(sp)
10007c14:	5512                	lw	a0,36(sp)
10007c16:	c0aa                	sw	a0,64(sp)
10007c18:	4526                	lw	a0,72(sp)
10007c1a:	c588                	sw	a0,8(a1)
10007c1c:	4516                	lw	a0,68(sp)
10007c1e:	c1c8                	sw	a0,4(a1)
10007c20:	4506                	lw	a0,64(sp)
10007c22:	c188                	sw	a0,0(a1)
10007c24:	a829                	j	10007c3e <freertos_rust::utils::str_from_c_string+0xb0>
10007c26:	45a2                	lw	a1,8(sp)
10007c28:	4519                	li	a0,6
10007c2a:	04a107a3          	sb	a0,79(sp)
10007c2e:	04f14503          	lbu	a0,79(sp)
10007c32:	00a58223          	sb	a0,4(a1) # 80000004 <__sstack+0x6ffc0004>
10007c36:	80000537          	lui	a0,0x80000
10007c3a:	c188                	sw	a0,0(a1)
10007c3c:	a009                	j	10007c3e <freertos_rust::utils::str_from_c_string+0xb0>
10007c3e:	5502                	lw	a0,32(sp)
10007c40:	800005b7          	lui	a1,0x80000
10007c44:	00b51663          	bne	a0,a1,10007c50 <freertos_rust::utils::str_from_c_string+0xc2>
10007c48:	a009                	j	10007c4a <freertos_rust::utils::str_from_c_string+0xbc>
10007c4a:	40f6                	lw	ra,92(sp)
10007c4c:	6125                	addi	sp,sp,96
10007c4e:	8082                	ret
10007c50:	1008                	addi	a0,sp,32
10007c52:	ffffe097          	auipc	ra,0xffffe
10007c56:	e4e080e7          	jalr	-434(ra) # 10005aa0 <core::ptr::drop_in_place<core::result::Result<alloc::string::String,alloc::string::FromUtf8Error>>>
10007c5a:	bfc5                	j	10007c4a <freertos_rust::utils::str_from_c_string+0xbc>

10007c5c <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::alloc>:
10007c5c:	1101                	addi	sp,sp,-32
10007c5e:	ce06                	sw	ra,28(sp)
10007c60:	c62e                	sw	a1,12(sp)
10007c62:	c832                	sw	a2,16(sp)
10007c64:	ca2a                	sw	a0,20(sp)
10007c66:	0068                	addi	a0,sp,12
10007c68:	fffff097          	auipc	ra,0xfffff
10007c6c:	690080e7          	jalr	1680(ra) # 100072f8 <core::alloc::layout::Layout::size>
10007c70:	ffffa097          	auipc	ra,0xffffa
10007c74:	146080e7          	jalr	326(ra) # 10001db6 <freertos_rs_pvPortMalloc>
10007c78:	cc2a                	sw	a0,24(sp)
10007c7a:	40f2                	lw	ra,28(sp)
10007c7c:	6105                	addi	sp,sp,32
10007c7e:	8082                	ret

10007c80 <<freertos_rust::allocator::FreeRtosAllocator as core::alloc::global::GlobalAlloc>::dealloc>:
10007c80:	1101                	addi	sp,sp,-32
10007c82:	ce06                	sw	ra,28(sp)
10007c84:	c42e                	sw	a1,8(sp)
10007c86:	85aa                	mv	a1,a0
10007c88:	4522                	lw	a0,8(sp)
10007c8a:	c62e                	sw	a1,12(sp)
10007c8c:	c82a                	sw	a0,16(sp)
10007c8e:	ca32                	sw	a2,20(sp)
10007c90:	cc36                	sw	a3,24(sp)
10007c92:	ffffa097          	auipc	ra,0xffffa
10007c96:	144080e7          	jalr	324(ra) # 10001dd6 <freertos_rs_vPortFree>
10007c9a:	40f2                	lw	ra,28(sp)
10007c9c:	6105                	addi	sp,sp,32
10007c9e:	8082                	ret

10007ca0 <<&T as core::fmt::Debug>::fmt>:
10007ca0:	1141                	addi	sp,sp,-16
10007ca2:	c606                	sw	ra,12(sp)
10007ca4:	c422                	sw	s0,8(sp)
10007ca6:	0800                	addi	s0,sp,16
10007ca8:	49d0                	lw	a2,20(a1)
10007caa:	4108                	lw	a0,0(a0)
10007cac:	01067693          	andi	a3,a2,16
10007cb0:	ea99                	bnez	a3,10007cc6 <<&T as core::fmt::Debug>::fmt+0x26>
10007cb2:	02067613          	andi	a2,a2,32
10007cb6:	ee19                	bnez	a2,10007cd4 <<&T as core::fmt::Debug>::fmt+0x34>
10007cb8:	40b2                	lw	ra,12(sp)
10007cba:	4422                	lw	s0,8(sp)
10007cbc:	0141                	addi	sp,sp,16
10007cbe:	00003317          	auipc	t1,0x3
10007cc2:	b3230067          	jr	-1230(t1) # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10007cc6:	40b2                	lw	ra,12(sp)
10007cc8:	4422                	lw	s0,8(sp)
10007cca:	0141                	addi	sp,sp,16
10007ccc:	00003317          	auipc	t1,0x3
10007cd0:	a5830067          	jr	-1448(t1) # 1000a724 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>
10007cd4:	40b2                	lw	ra,12(sp)
10007cd6:	4422                	lw	s0,8(sp)
10007cd8:	0141                	addi	sp,sp,16
10007cda:	00003317          	auipc	t1,0x3
10007cde:	ab030067          	jr	-1360(t1) # 1000a78a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>

10007ce2 <<&T as core::fmt::Debug>::fmt>:
10007ce2:	4110                	lw	a2,0(a0)
10007ce4:	4214                	lw	a3,0(a2)
10007ce6:	852e                	mv	a0,a1
10007ce8:	ca9d                	beqz	a3,10007d1e <<&T as core::fmt::Debug>::fmt+0x3c>
10007cea:	1141                	addi	sp,sp,-16
10007cec:	c606                	sw	ra,12(sp)
10007cee:	c422                	sw	s0,8(sp)
10007cf0:	0800                	addi	s0,sp,16
10007cf2:	0611                	addi	a2,a2,4
10007cf4:	fec42a23          	sw	a2,-12(s0)
10007cf8:	1000d5b7          	lui	a1,0x1000d
10007cfc:	10158593          	addi	a1,a1,257 # 1000d101 <.Lanon.b44582d197ea574d8712d3415ff70331.1+0x5>
10007d00:	1000d737          	lui	a4,0x1000d
10007d04:	11470713          	addi	a4,a4,276 # 1000d114 <.Lanon.b44582d197ea574d8712d3415ff70331.3>
10007d08:	4611                	li	a2,4
10007d0a:	ff440693          	addi	a3,s0,-12
10007d0e:	00002097          	auipc	ra,0x2
10007d12:	9f8080e7          	jalr	-1544(ra) # 10009706 <core::fmt::Formatter::debug_tuple_field1_finish>
10007d16:	40b2                	lw	ra,12(sp)
10007d18:	4422                	lw	s0,8(sp)
10007d1a:	0141                	addi	sp,sp,16
10007d1c:	8082                	ret
10007d1e:	1000d5b7          	lui	a1,0x1000d
10007d22:	10958593          	addi	a1,a1,265 # 1000d109 <.Lanon.b44582d197ea574d8712d3415ff70331.1+0xd>
10007d26:	4611                	li	a2,4
10007d28:	00001317          	auipc	t1,0x1
10007d2c:	7fc30067          	jr	2044(t1) # 10009524 <core::fmt::Formatter::write_str>

10007d30 <core::fmt::Write::write_fmt>:
10007d30:	1141                	addi	sp,sp,-16
10007d32:	c606                	sw	ra,12(sp)
10007d34:	c422                	sw	s0,8(sp)
10007d36:	0800                	addi	s0,sp,16
10007d38:	862e                	mv	a2,a1
10007d3a:	1000d5b7          	lui	a1,0x1000d
10007d3e:	12458593          	addi	a1,a1,292 # 1000d124 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10007d42:	40b2                	lw	ra,12(sp)
10007d44:	4422                	lw	s0,8(sp)
10007d46:	0141                	addi	sp,sp,16
10007d48:	00001317          	auipc	t1,0x1
10007d4c:	21c30067          	jr	540(t1) # 10008f64 <core::fmt::write>

10007d50 <core::ptr::drop_in_place<alloc::string::String>>:
10007d50:	1141                	addi	sp,sp,-16
10007d52:	c606                	sw	ra,12(sp)
10007d54:	c422                	sw	s0,8(sp)
10007d56:	0800                	addi	s0,sp,16
10007d58:	410c                	lw	a1,0(a0)
10007d5a:	c991                	beqz	a1,10007d6e <core::ptr::drop_in_place<alloc::string::String>+0x1e>
10007d5c:	4148                	lw	a0,4(a0)
10007d5e:	4605                	li	a2,1
10007d60:	40b2                	lw	ra,12(sp)
10007d62:	4422                	lw	s0,8(sp)
10007d64:	0141                	addi	sp,sp,16
10007d66:	ffffa317          	auipc	t1,0xffffa
10007d6a:	ace30067          	jr	-1330(t1) # 10001834 <__rust_dealloc>
10007d6e:	40b2                	lw	ra,12(sp)
10007d70:	4422                	lw	s0,8(sp)
10007d72:	0141                	addi	sp,sp,16
10007d74:	8082                	ret

10007d76 <core::panicking::assert_failed>:
10007d76:	1141                	addi	sp,sp,-16
10007d78:	c606                	sw	ra,12(sp)
10007d7a:	c422                	sw	s0,8(sp)
10007d7c:	0800                	addi	s0,sp,16
10007d7e:	883a                	mv	a6,a4
10007d80:	87b6                	mv	a5,a3
10007d82:	feb42823          	sw	a1,-16(s0)
10007d86:	fec42a23          	sw	a2,-12(s0)
10007d8a:	1000d637          	lui	a2,0x1000d
10007d8e:	0ec60613          	addi	a2,a2,236 # 1000d0ec <.Lanon.b44582d197ea574d8712d3415ff70331.0>
10007d92:	ff040593          	addi	a1,s0,-16
10007d96:	ff440693          	addi	a3,s0,-12
10007d9a:	8732                	mv	a4,a2
10007d9c:	00001097          	auipc	ra,0x1
10007da0:	c14080e7          	jalr	-1004(ra) # 100089b0 <core::panicking::assert_failed_inner>

10007da4 <<core::fmt::Error as core::fmt::Debug>::fmt>:
10007da4:	1141                	addi	sp,sp,-16
10007da6:	c606                	sw	ra,12(sp)
10007da8:	c422                	sw	s0,8(sp)
10007daa:	0800                	addi	s0,sp,16
10007dac:	1000d6b7          	lui	a3,0x1000d
10007db0:	0fc68693          	addi	a3,a3,252 # 1000d0fc <.Lanon.b44582d197ea574d8712d3415ff70331.1>
10007db4:	4615                	li	a2,5
10007db6:	852e                	mv	a0,a1
10007db8:	85b6                	mv	a1,a3
10007dba:	40b2                	lw	ra,12(sp)
10007dbc:	4422                	lw	s0,8(sp)
10007dbe:	0141                	addi	sp,sp,16
10007dc0:	00001317          	auipc	t1,0x1
10007dc4:	76430067          	jr	1892(t1) # 10009524 <core::fmt::Formatter::write_str>

10007dc8 <alloc::raw_vec::capacity_overflow>:
10007dc8:	1101                	addi	sp,sp,-32
10007dca:	ce06                	sw	ra,28(sp)
10007dcc:	cc22                	sw	s0,24(sp)
10007dce:	1000                	addi	s0,sp,32
10007dd0:	85aa                	mv	a1,a0
10007dd2:	1000d537          	lui	a0,0x1000d
10007dd6:	15050513          	addi	a0,a0,336 # 1000d150 <.Lanon.b44582d197ea574d8712d3415ff70331.8>
10007dda:	4605                	li	a2,1
10007ddc:	fe042823          	sw	zero,-16(s0)
10007de0:	4691                	li	a3,4
10007de2:	fea42023          	sw	a0,-32(s0)
10007de6:	fec42223          	sw	a2,-28(s0)
10007dea:	fed42423          	sw	a3,-24(s0)
10007dee:	fe042623          	sw	zero,-20(s0)
10007df2:	fe040513          	addi	a0,s0,-32
10007df6:	00001097          	auipc	ra,0x1
10007dfa:	a72080e7          	jalr	-1422(ra) # 10008868 <core::panicking::panic_fmt>

10007dfe <alloc::raw_vec::RawVec<T,A>::grow_one>:
10007dfe:	7179                	addi	sp,sp,-48
10007e00:	d606                	sw	ra,44(sp)
10007e02:	d422                	sw	s0,40(sp)
10007e04:	d226                	sw	s1,36(sp)
10007e06:	d04a                	sw	s2,32(sp)
10007e08:	ce4e                	sw	s3,28(sp)
10007e0a:	1800                	addi	s0,sp,48
10007e0c:	89aa                	mv	s3,a0
10007e0e:	4108                	lw	a0,0(a0)
10007e10:	00151493          	slli	s1,a0,0x1
10007e14:	4621                	li	a2,8
10007e16:	892e                	mv	s2,a1
10007e18:	00966363          	bltu	a2,s1,10007e1e <alloc::raw_vec::RawVec<T,A>::grow_one+0x20>
10007e1c:	44a1                	li	s1,8
10007e1e:	0404c663          	bltz	s1,10007e6a <alloc::raw_vec::RawVec<T,A>::grow_one+0x6c>
10007e22:	c901                	beqz	a0,10007e32 <alloc::raw_vec::RawVec<T,A>::grow_one+0x34>
10007e24:	0049a583          	lw	a1,4(s3)
10007e28:	feb42023          	sw	a1,-32(s0)
10007e2c:	fea42423          	sw	a0,-24(s0)
10007e30:	4505                	li	a0,1
10007e32:	fea42223          	sw	a0,-28(s0)
10007e36:	fd440513          	addi	a0,s0,-44
10007e3a:	4585                	li	a1,1
10007e3c:	fe040693          	addi	a3,s0,-32
10007e40:	8626                	mv	a2,s1
10007e42:	00000097          	auipc	ra,0x0
10007e46:	0ee080e7          	jalr	238(ra) # 10007f30 <alloc::raw_vec::finish_grow>
10007e4a:	fd442503          	lw	a0,-44(s0)
10007e4e:	e505                	bnez	a0,10007e76 <alloc::raw_vec::RawVec<T,A>::grow_one+0x78>
10007e50:	fd842503          	lw	a0,-40(s0)
10007e54:	0099a023          	sw	s1,0(s3)
10007e58:	00a9a223          	sw	a0,4(s3)
10007e5c:	50b2                	lw	ra,44(sp)
10007e5e:	5422                	lw	s0,40(sp)
10007e60:	5492                	lw	s1,36(sp)
10007e62:	5902                	lw	s2,32(sp)
10007e64:	49f2                	lw	s3,28(sp)
10007e66:	6145                	addi	sp,sp,48
10007e68:	8082                	ret
10007e6a:	4501                	li	a0,0
10007e6c:	864a                	mv	a2,s2
10007e6e:	00000097          	auipc	ra,0x0
10007e72:	140080e7          	jalr	320(ra) # 10007fae <alloc::raw_vec::handle_error>
10007e76:	fd842503          	lw	a0,-40(s0)
10007e7a:	fdc42583          	lw	a1,-36(s0)
10007e7e:	864a                	mv	a2,s2
10007e80:	00000097          	auipc	ra,0x0
10007e84:	12e080e7          	jalr	302(ra) # 10007fae <alloc::raw_vec::handle_error>

10007e88 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>:
10007e88:	7179                	addi	sp,sp,-48
10007e8a:	d606                	sw	ra,44(sp)
10007e8c:	d422                	sw	s0,40(sp)
10007e8e:	d226                	sw	s1,36(sp)
10007e90:	d04a                	sw	s2,32(sp)
10007e92:	1800                	addi	s0,sp,48
10007e94:	00c584b3          	add	s1,a1,a2
10007e98:	06b4e763          	bltu	s1,a1,10007f06 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10007e9c:	892a                	mv	s2,a0
10007e9e:	4108                	lw	a0,0(a0)
10007ea0:	00151593          	slli	a1,a0,0x1
10007ea4:	0495fa63          	bgeu	a1,s1,10007ef8 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x70>
10007ea8:	45a1                	li	a1,8
10007eaa:	0495fb63          	bgeu	a1,s1,10007f00 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x78>
10007eae:	0404cc63          	bltz	s1,10007f06 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x7e>
10007eb2:	c901                	beqz	a0,10007ec2 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x3a>
10007eb4:	00492583          	lw	a1,4(s2)
10007eb8:	feb42223          	sw	a1,-28(s0)
10007ebc:	fea42623          	sw	a0,-20(s0)
10007ec0:	4505                	li	a0,1
10007ec2:	fea42423          	sw	a0,-24(s0)
10007ec6:	fd840513          	addi	a0,s0,-40
10007eca:	4585                	li	a1,1
10007ecc:	fe440693          	addi	a3,s0,-28
10007ed0:	8626                	mv	a2,s1
10007ed2:	00000097          	auipc	ra,0x0
10007ed6:	05e080e7          	jalr	94(ra) # 10007f30 <alloc::raw_vec::finish_grow>
10007eda:	fd842503          	lw	a0,-40(s0)
10007ede:	ed0d                	bnez	a0,10007f18 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x90>
10007ee0:	fdc42503          	lw	a0,-36(s0)
10007ee4:	00992023          	sw	s1,0(s2)
10007ee8:	00a92223          	sw	a0,4(s2)
10007eec:	50b2                	lw	ra,44(sp)
10007eee:	5422                	lw	s0,40(sp)
10007ef0:	5492                	lw	s1,36(sp)
10007ef2:	5902                	lw	s2,32(sp)
10007ef4:	6145                	addi	sp,sp,48
10007ef6:	8082                	ret
10007ef8:	84ae                	mv	s1,a1
10007efa:	45a1                	li	a1,8
10007efc:	fa95e9e3          	bltu	a1,s1,10007eae <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x26>
10007f00:	44a1                	li	s1,8
10007f02:	fa04d8e3          	bgez	s1,10007eb2 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle+0x2a>
10007f06:	4501                	li	a0,0
10007f08:	1000d637          	lui	a2,0x1000d
10007f0c:	17460613          	addi	a2,a2,372 # 1000d174 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10007f10:	00000097          	auipc	ra,0x0
10007f14:	09e080e7          	jalr	158(ra) # 10007fae <alloc::raw_vec::handle_error>
10007f18:	fdc42503          	lw	a0,-36(s0)
10007f1c:	fe042583          	lw	a1,-32(s0)
10007f20:	1000d637          	lui	a2,0x1000d
10007f24:	17460613          	addi	a2,a2,372 # 1000d174 <.Lanon.b44582d197ea574d8712d3415ff70331.10>
10007f28:	00000097          	auipc	ra,0x0
10007f2c:	086080e7          	jalr	134(ra) # 10007fae <alloc::raw_vec::handle_error>

10007f30 <alloc::raw_vec::finish_grow>:
10007f30:	1101                	addi	sp,sp,-32
10007f32:	ce06                	sw	ra,28(sp)
10007f34:	cc22                	sw	s0,24(sp)
10007f36:	ca26                	sw	s1,20(sp)
10007f38:	c84a                	sw	s2,16(sp)
10007f3a:	c64e                	sw	s3,12(sp)
10007f3c:	1000                	addi	s0,sp,32
10007f3e:	892a                	mv	s2,a0
10007f40:	04064763          	bltz	a2,10007f8e <alloc::raw_vec::finish_grow+0x5e>
10007f44:	84b2                	mv	s1,a2
10007f46:	89ae                	mv	s3,a1
10007f48:	42c8                	lw	a0,4(a3)
10007f4a:	c10d                	beqz	a0,10007f6c <alloc::raw_vec::finish_grow+0x3c>
10007f4c:	468c                	lw	a1,8(a3)
10007f4e:	cd99                	beqz	a1,10007f6c <alloc::raw_vec::finish_grow+0x3c>
10007f50:	4288                	lw	a0,0(a3)
10007f52:	864e                	mv	a2,s3
10007f54:	86a6                	mv	a3,s1
10007f56:	ffffa097          	auipc	ra,0xffffa
10007f5a:	91a080e7          	jalr	-1766(ra) # 10001870 <__rust_realloc>
10007f5e:	c11d                	beqz	a0,10007f84 <alloc::raw_vec::finish_grow+0x54>
10007f60:	4581                	li	a1,0
10007f62:	00a92223          	sw	a0,4(s2)
10007f66:	00992423          	sw	s1,8(s2)
10007f6a:	a02d                	j	10007f94 <alloc::raw_vec::finish_grow+0x64>
10007f6c:	cc8d                	beqz	s1,10007fa6 <alloc::raw_vec::finish_grow+0x76>
10007f6e:	1000f537          	lui	a0,0x1000f
10007f72:	02154003          	lbu	zero,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
10007f76:	8526                	mv	a0,s1
10007f78:	85ce                	mv	a1,s3
10007f7a:	ffffa097          	auipc	ra,0xffffa
10007f7e:	88e080e7          	jalr	-1906(ra) # 10001808 <__rust_alloc>
10007f82:	fd79                	bnez	a0,10007f60 <alloc::raw_vec::finish_grow+0x30>
10007f84:	01392223          	sw	s3,4(s2)
10007f88:	00992423          	sw	s1,8(s2)
10007f8c:	a019                	j	10007f92 <alloc::raw_vec::finish_grow+0x62>
10007f8e:	00092223          	sw	zero,4(s2)
10007f92:	4585                	li	a1,1
10007f94:	00b92023          	sw	a1,0(s2)
10007f98:	40f2                	lw	ra,28(sp)
10007f9a:	4462                	lw	s0,24(sp)
10007f9c:	44d2                	lw	s1,20(sp)
10007f9e:	4942                	lw	s2,16(sp)
10007fa0:	49b2                	lw	s3,12(sp)
10007fa2:	6105                	addi	sp,sp,32
10007fa4:	8082                	ret
10007fa6:	854e                	mv	a0,s3
10007fa8:	fa099ce3          	bnez	s3,10007f60 <alloc::raw_vec::finish_grow+0x30>
10007fac:	bfe1                	j	10007f84 <alloc::raw_vec::finish_grow+0x54>

10007fae <alloc::raw_vec::handle_error>:
10007fae:	1141                	addi	sp,sp,-16
10007fb0:	c606                	sw	ra,12(sp)
10007fb2:	c422                	sw	s0,8(sp)
10007fb4:	0800                	addi	s0,sp,16
10007fb6:	e511                	bnez	a0,10007fc2 <alloc::raw_vec::handle_error+0x14>
10007fb8:	8532                	mv	a0,a2
10007fba:	00000097          	auipc	ra,0x0
10007fbe:	e0e080e7          	jalr	-498(ra) # 10007dc8 <alloc::raw_vec::capacity_overflow>
10007fc2:	00000097          	auipc	ra,0x0
10007fc6:	008080e7          	jalr	8(ra) # 10007fca <alloc::alloc::handle_alloc_error>

10007fca <alloc::alloc::handle_alloc_error>:
10007fca:	1141                	addi	sp,sp,-16
10007fcc:	c606                	sw	ra,12(sp)
10007fce:	c422                	sw	s0,8(sp)
10007fd0:	0800                	addi	s0,sp,16
10007fd2:	862a                	mv	a2,a0
10007fd4:	852e                	mv	a0,a1
10007fd6:	85b2                	mv	a1,a2
10007fd8:	ffffa097          	auipc	ra,0xffffa
10007fdc:	d6e080e7          	jalr	-658(ra) # 10001d46 <__rust_alloc_error_handler>

10007fe0 <__rdl_oom>:
10007fe0:	7179                	addi	sp,sp,-48
10007fe2:	d606                	sw	ra,44(sp)
10007fe4:	d422                	sw	s0,40(sp)
10007fe6:	1800                	addi	s0,sp,48
10007fe8:	1000f5b7          	lui	a1,0x1000f
10007fec:	0205c583          	lbu	a1,32(a1) # 1000f020 <__rust_alloc_error_handler_should_panic>
10007ff0:	fca42a23          	sw	a0,-44(s0)
10007ff4:	fd440513          	addi	a0,s0,-44
10007ff8:	e5b1                	bnez	a1,10008044 <__rdl_oom+0x64>
10007ffa:	1000a5b7          	lui	a1,0x1000a
10007ffe:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008002:	1000d637          	lui	a2,0x1000d
10008006:	1c060613          	addi	a2,a2,448 # 1000d1c0 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
1000800a:	4689                	li	a3,2
1000800c:	fe042423          	sw	zero,-24(s0)
10008010:	ff040713          	addi	a4,s0,-16
10008014:	fea42823          	sw	a0,-16(s0)
10008018:	feb42a23          	sw	a1,-12(s0)
1000801c:	4505                	li	a0,1
1000801e:	fcc42c23          	sw	a2,-40(s0)
10008022:	fcd42e23          	sw	a3,-36(s0)
10008026:	fee42023          	sw	a4,-32(s0)
1000802a:	fea42223          	sw	a0,-28(s0)
1000802e:	1000d637          	lui	a2,0x1000d
10008032:	1d060613          	addi	a2,a2,464 # 1000d1d0 <.Lanon.b44582d197ea574d8712d3415ff70331.18>
10008036:	fd840513          	addi	a0,s0,-40
1000803a:	4581                	li	a1,0
1000803c:	00001097          	auipc	ra,0x1
10008040:	84e080e7          	jalr	-1970(ra) # 1000888a <core::panicking::panic_nounwind_fmt>
10008044:	1000a5b7          	lui	a1,0x1000a
10008048:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000804c:	1000d637          	lui	a2,0x1000d
10008050:	1c060613          	addi	a2,a2,448 # 1000d1c0 <.Lanon.b44582d197ea574d8712d3415ff70331.17>
10008054:	4689                	li	a3,2
10008056:	fe042423          	sw	zero,-24(s0)
1000805a:	ff040713          	addi	a4,s0,-16
1000805e:	fea42823          	sw	a0,-16(s0)
10008062:	feb42a23          	sw	a1,-12(s0)
10008066:	4505                	li	a0,1
10008068:	fcc42c23          	sw	a2,-40(s0)
1000806c:	fcd42e23          	sw	a3,-36(s0)
10008070:	fee42023          	sw	a4,-32(s0)
10008074:	fea42223          	sw	a0,-28(s0)
10008078:	1000d5b7          	lui	a1,0x1000d
1000807c:	1e058593          	addi	a1,a1,480 # 1000d1e0 <.Lanon.b44582d197ea574d8712d3415ff70331.19>
10008080:	fd840513          	addi	a0,s0,-40
10008084:	00000097          	auipc	ra,0x0
10008088:	7e4080e7          	jalr	2020(ra) # 10008868 <core::panicking::panic_fmt>

1000808c <alloc::fmt::format::format_inner>:
1000808c:	7179                	addi	sp,sp,-48
1000808e:	d606                	sw	ra,44(sp)
10008090:	d422                	sw	s0,40(sp)
10008092:	d226                	sw	s1,36(sp)
10008094:	d04a                	sw	s2,32(sp)
10008096:	ce4e                	sw	s3,28(sp)
10008098:	cc52                	sw	s4,24(sp)
1000809a:	1800                	addi	s0,sp,48
1000809c:	89ae                	mv	s3,a1
1000809e:	41cc                	lw	a1,4(a1)
100080a0:	892a                	mv	s2,a0
100080a2:	c585                	beqz	a1,100080ca <alloc::fmt::format::format_inner+0x3e>
100080a4:	4481                	li	s1,0
100080a6:	0009a503          	lw	a0,0(s3)
100080aa:	00450613          	addi	a2,a0,4
100080ae:	4214                	lw	a3,0(a2)
100080b0:	15fd                	addi	a1,a1,-1
100080b2:	94b6                	add	s1,s1,a3
100080b4:	0621                	addi	a2,a2,8
100080b6:	fde5                	bnez	a1,100080ae <alloc::fmt::format::format_inner+0x22>
100080b8:	00c9a583          	lw	a1,12(s3)
100080bc:	c195                	beqz	a1,100080e0 <alloc::fmt::format::format_inner+0x54>
100080be:	45bd                	li	a1,15
100080c0:	0095e963          	bltu	a1,s1,100080d2 <alloc::fmt::format::format_inner+0x46>
100080c4:	4148                	lw	a0,4(a0)
100080c6:	cd0d                	beqz	a0,10008100 <alloc::fmt::format::format_inner+0x74>
100080c8:	a029                	j	100080d2 <alloc::fmt::format::format_inner+0x46>
100080ca:	00c9a503          	lw	a0,12(s3)
100080ce:	c90d                	beqz	a0,10008100 <alloc::fmt::format::format_inner+0x74>
100080d0:	4481                	li	s1,0
100080d2:	00902533          	sgtz	a0,s1
100080d6:	40a00533          	neg	a0,a0
100080da:	8d65                	and	a0,a0,s1
100080dc:	00151493          	slli	s1,a0,0x1
100080e0:	0804cc63          	bltz	s1,10008178 <alloc::fmt::format::format_inner+0xec>
100080e4:	cc99                	beqz	s1,10008102 <alloc::fmt::format::format_inner+0x76>
100080e6:	1000f537          	lui	a0,0x1000f
100080ea:	02154003          	lbu	zero,33(a0) # 1000f021 <__rust_no_alloc_shim_is_unstable>
100080ee:	4585                	li	a1,1
100080f0:	4a05                	li	s4,1
100080f2:	8526                	mv	a0,s1
100080f4:	ffff9097          	auipc	ra,0xffff9
100080f8:	714080e7          	jalr	1812(ra) # 10001808 <__rust_alloc>
100080fc:	e501                	bnez	a0,10008104 <alloc::fmt::format::format_inner+0x78>
100080fe:	a8b5                	j	1000817a <alloc::fmt::format::format_inner+0xee>
10008100:	4481                	li	s1,0
10008102:	4505                	li	a0,1
10008104:	fc942c23          	sw	s1,-40(s0)
10008108:	fca42e23          	sw	a0,-36(s0)
1000810c:	fe042023          	sw	zero,-32(s0)
10008110:	1000d5b7          	lui	a1,0x1000d
10008114:	12458593          	addi	a1,a1,292 # 1000d124 <.Lanon.b44582d197ea574d8712d3415ff70331.6>
10008118:	fd840513          	addi	a0,s0,-40
1000811c:	864e                	mv	a2,s3
1000811e:	00001097          	auipc	ra,0x1
10008122:	e46080e7          	jalr	-442(ra) # 10008f64 <core::fmt::write>
10008126:	e50d                	bnez	a0,10008150 <alloc::fmt::format::format_inner+0xc4>
10008128:	fd842503          	lw	a0,-40(s0)
1000812c:	fdc42583          	lw	a1,-36(s0)
10008130:	fe042603          	lw	a2,-32(s0)
10008134:	00a92023          	sw	a0,0(s2)
10008138:	00b92223          	sw	a1,4(s2)
1000813c:	00c92423          	sw	a2,8(s2)
10008140:	50b2                	lw	ra,44(sp)
10008142:	5422                	lw	s0,40(sp)
10008144:	5492                	lw	s1,36(sp)
10008146:	5902                	lw	s2,32(sp)
10008148:	49f2                	lw	s3,28(sp)
1000814a:	4a62                	lw	s4,24(sp)
1000814c:	6145                	addi	sp,sp,48
1000814e:	8082                	ret
10008150:	1000d537          	lui	a0,0x1000d
10008154:	22c50513          	addi	a0,a0,556 # 1000d22c <.Lanon.b44582d197ea574d8712d3415ff70331.41>
10008158:	1000d6b7          	lui	a3,0x1000d
1000815c:	21c68693          	addi	a3,a3,540 # 1000d21c <.Lanon.b44582d197ea574d8712d3415ff70331.40>
10008160:	1000d737          	lui	a4,0x1000d
10008164:	29c70713          	addi	a4,a4,668 # 1000d29c <.Lanon.b44582d197ea574d8712d3415ff70331.43>
10008168:	05600593          	li	a1,86
1000816c:	fe740613          	addi	a2,s0,-25
10008170:	00001097          	auipc	ra,0x1
10008174:	94c080e7          	jalr	-1716(ra) # 10008abc <core::result::unwrap_failed>
10008178:	4a01                	li	s4,0
1000817a:	1000d637          	lui	a2,0x1000d
1000817e:	20c60613          	addi	a2,a2,524 # 1000d20c <.Lanon.b44582d197ea574d8712d3415ff70331.25>
10008182:	8552                	mv	a0,s4
10008184:	85a6                	mv	a1,s1
10008186:	00000097          	auipc	ra,0x0
1000818a:	e28080e7          	jalr	-472(ra) # 10007fae <alloc::raw_vec::handle_error>

1000818e <<alloc::string::String as core::fmt::Write>::write_str>:
1000818e:	1101                	addi	sp,sp,-32
10008190:	ce06                	sw	ra,28(sp)
10008192:	cc22                	sw	s0,24(sp)
10008194:	ca26                	sw	s1,20(sp)
10008196:	c84a                	sw	s2,16(sp)
10008198:	c64e                	sw	s3,12(sp)
1000819a:	c452                	sw	s4,8(sp)
1000819c:	1000                	addi	s0,sp,32
1000819e:	8932                	mv	s2,a2
100081a0:	84aa                	mv	s1,a0
100081a2:	4108                	lw	a0,0(a0)
100081a4:	0084a983          	lw	s3,8(s1)
100081a8:	41350533          	sub	a0,a0,s3
100081ac:	02c56563          	bltu	a0,a2,100081d6 <<alloc::string::String as core::fmt::Write>::write_str+0x48>
100081b0:	40c8                	lw	a0,4(s1)
100081b2:	954e                	add	a0,a0,s3
100081b4:	864a                	mv	a2,s2
100081b6:	00003097          	auipc	ra,0x3
100081ba:	a42080e7          	jalr	-1470(ra) # 1000abf8 <memcpy>
100081be:	994e                	add	s2,s2,s3
100081c0:	0124a423          	sw	s2,8(s1)
100081c4:	4501                	li	a0,0
100081c6:	40f2                	lw	ra,28(sp)
100081c8:	4462                	lw	s0,24(sp)
100081ca:	44d2                	lw	s1,20(sp)
100081cc:	4942                	lw	s2,16(sp)
100081ce:	49b2                	lw	s3,12(sp)
100081d0:	4a22                	lw	s4,8(sp)
100081d2:	6105                	addi	sp,sp,32
100081d4:	8082                	ret
100081d6:	8526                	mv	a0,s1
100081d8:	8a2e                	mv	s4,a1
100081da:	85ce                	mv	a1,s3
100081dc:	864a                	mv	a2,s2
100081de:	00000097          	auipc	ra,0x0
100081e2:	caa080e7          	jalr	-854(ra) # 10007e88 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
100081e6:	85d2                	mv	a1,s4
100081e8:	0084a983          	lw	s3,8(s1)
100081ec:	b7d1                	j	100081b0 <<alloc::string::String as core::fmt::Write>::write_str+0x22>

100081ee <<alloc::string::String as core::fmt::Write>::write_char>:
100081ee:	1101                	addi	sp,sp,-32
100081f0:	ce06                	sw	ra,28(sp)
100081f2:	cc22                	sw	s0,24(sp)
100081f4:	ca26                	sw	s1,20(sp)
100081f6:	c84a                	sw	s2,16(sp)
100081f8:	c64e                	sw	s3,12(sp)
100081fa:	1000                	addi	s0,sp,32
100081fc:	08000613          	li	a2,128
10008200:	89aa                	mv	s3,a0
10008202:	02c5fb63          	bgeu	a1,a2,10008238 <<alloc::string::String as core::fmt::Write>::write_char+0x4a>
10008206:	0009a503          	lw	a0,0(s3)
1000820a:	0089a483          	lw	s1,8(s3)
1000820e:	00a49e63          	bne	s1,a0,1000822a <<alloc::string::String as core::fmt::Write>::write_char+0x3c>
10008212:	1000d637          	lui	a2,0x1000d
10008216:	2ac60613          	addi	a2,a2,684 # 1000d2ac <.Lanon.b44582d197ea574d8712d3415ff70331.55>
1000821a:	854e                	mv	a0,s3
1000821c:	892e                	mv	s2,a1
1000821e:	85b2                	mv	a1,a2
10008220:	00000097          	auipc	ra,0x0
10008224:	bde080e7          	jalr	-1058(ra) # 10007dfe <alloc::raw_vec::RawVec<T,A>::grow_one>
10008228:	85ca                	mv	a1,s2
1000822a:	0049a503          	lw	a0,4(s3)
1000822e:	9526                	add	a0,a0,s1
10008230:	0485                	addi	s1,s1,1
10008232:	00b50023          	sb	a1,0(a0)
10008236:	a05d                	j	100082dc <<alloc::string::String as core::fmt::Write>::write_char+0xee>
10008238:	00b5d513          	srli	a0,a1,0xb
1000823c:	fe042423          	sw	zero,-24(s0)
10008240:	e919                	bnez	a0,10008256 <<alloc::string::String as core::fmt::Write>::write_char+0x68>
10008242:	fe940513          	addi	a0,s0,-23
10008246:	0065d613          	srli	a2,a1,0x6
1000824a:	0c066613          	ori	a2,a2,192
1000824e:	fec40423          	sb	a2,-24(s0)
10008252:	4909                	li	s2,2
10008254:	a8a1                	j	100082ac <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
10008256:	0105d513          	srli	a0,a1,0x10
1000825a:	e115                	bnez	a0,1000827e <<alloc::string::String as core::fmt::Write>::write_char+0x90>
1000825c:	fea40513          	addi	a0,s0,-22
10008260:	00c5d613          	srli	a2,a1,0xc
10008264:	01459693          	slli	a3,a1,0x14
10008268:	0e066613          	ori	a2,a2,224
1000826c:	82e9                	srli	a3,a3,0x1a
1000826e:	08068693          	addi	a3,a3,128
10008272:	fec40423          	sb	a2,-24(s0)
10008276:	fed404a3          	sb	a3,-23(s0)
1000827a:	490d                	li	s2,3
1000827c:	a805                	j	100082ac <<alloc::string::String as core::fmt::Write>::write_char+0xbe>
1000827e:	feb40513          	addi	a0,s0,-21
10008282:	0125d613          	srli	a2,a1,0x12
10008286:	00e59693          	slli	a3,a1,0xe
1000828a:	01459713          	slli	a4,a1,0x14
1000828e:	0f066613          	ori	a2,a2,240
10008292:	82e9                	srli	a3,a3,0x1a
10008294:	8369                	srli	a4,a4,0x1a
10008296:	08068693          	addi	a3,a3,128
1000829a:	08070713          	addi	a4,a4,128
1000829e:	fec40423          	sb	a2,-24(s0)
100082a2:	fed404a3          	sb	a3,-23(s0)
100082a6:	fee40523          	sb	a4,-22(s0)
100082aa:	4911                	li	s2,4
100082ac:	0009a603          	lw	a2,0(s3)
100082b0:	0089a483          	lw	s1,8(s3)
100082b4:	03f5f593          	andi	a1,a1,63
100082b8:	08058593          	addi	a1,a1,128
100082bc:	8e05                	sub	a2,a2,s1
100082be:	00b50023          	sb	a1,0(a0)
100082c2:	03266763          	bltu	a2,s2,100082f0 <<alloc::string::String as core::fmt::Write>::write_char+0x102>
100082c6:	0049a503          	lw	a0,4(s3)
100082ca:	9526                	add	a0,a0,s1
100082cc:	fe840593          	addi	a1,s0,-24
100082d0:	864a                	mv	a2,s2
100082d2:	00003097          	auipc	ra,0x3
100082d6:	926080e7          	jalr	-1754(ra) # 1000abf8 <memcpy>
100082da:	94ca                	add	s1,s1,s2
100082dc:	0099a423          	sw	s1,8(s3)
100082e0:	4501                	li	a0,0
100082e2:	40f2                	lw	ra,28(sp)
100082e4:	4462                	lw	s0,24(sp)
100082e6:	44d2                	lw	s1,20(sp)
100082e8:	4942                	lw	s2,16(sp)
100082ea:	49b2                	lw	s3,12(sp)
100082ec:	6105                	addi	sp,sp,32
100082ee:	8082                	ret
100082f0:	854e                	mv	a0,s3
100082f2:	85a6                	mv	a1,s1
100082f4:	864a                	mv	a2,s2
100082f6:	00000097          	auipc	ra,0x0
100082fa:	b92080e7          	jalr	-1134(ra) # 10007e88 <alloc::raw_vec::RawVecInner<A>::reserve::do_reserve_and_handle>
100082fe:	0089a483          	lw	s1,8(s3)
10008302:	b7d1                	j	100082c6 <<alloc::string::String as core::fmt::Write>::write_char+0xd8>

10008304 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>:
10008304:	7135                	addi	sp,sp,-160
10008306:	cf06                	sw	ra,156(sp)
10008308:	cd22                	sw	s0,152(sp)
1000830a:	cb26                	sw	s1,148(sp)
1000830c:	c94a                	sw	s2,144(sp)
1000830e:	c74e                	sw	s3,140(sp)
10008310:	1100                	addi	s0,sp,160
10008312:	89ae                	mv	s3,a1
10008314:	49cc                	lw	a1,20(a1)
10008316:	0105f613          	andi	a2,a1,16
1000831a:	892a                	mv	s2,a0
1000831c:	ee19                	bnez	a2,1000833a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x36>
1000831e:	0205f513          	andi	a0,a1,32
10008322:	e921                	bnez	a0,10008372 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x6e>
10008324:	00092503          	lw	a0,0(s2)
10008328:	4585                	li	a1,1
1000832a:	4485                	li	s1,1
1000832c:	864e                	mv	a2,s3
1000832e:	00002097          	auipc	ra,0x2
10008332:	50c080e7          	jalr	1292(ra) # 1000a83a <core::fmt::num::imp::<impl u32>::_fmt>
10008336:	c959                	beqz	a0,100083cc <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xc8>
10008338:	a28d                	j	1000849a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
1000833a:	4781                	li	a5,0
1000833c:	00092503          	lw	a0,0(s2)
10008340:	feb40593          	addi	a1,s0,-21
10008344:	4629                	li	a2,10
10008346:	a809                	j	10008358 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10008348:	05768693          	addi	a3,a3,87
1000834c:	8111                	srli	a0,a0,0x4
1000834e:	00d58023          	sb	a3,0(a1)
10008352:	0785                	addi	a5,a5,1
10008354:	15fd                	addi	a1,a1,-1
10008356:	c929                	beqz	a0,100083a8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10008358:	00f57693          	andi	a3,a0,15
1000835c:	fec6f6e3          	bgeu	a3,a2,10008348 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x44>
10008360:	03068693          	addi	a3,a3,48
10008364:	8111                	srli	a0,a0,0x4
10008366:	00d58023          	sb	a3,0(a1)
1000836a:	0785                	addi	a5,a5,1
1000836c:	15fd                	addi	a1,a1,-1
1000836e:	f56d                	bnez	a0,10008358 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x54>
10008370:	a825                	j	100083a8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10008372:	4781                	li	a5,0
10008374:	00092503          	lw	a0,0(s2)
10008378:	feb40593          	addi	a1,s0,-21
1000837c:	4629                	li	a2,10
1000837e:	a809                	j	10008390 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
10008380:	03768693          	addi	a3,a3,55
10008384:	8111                	srli	a0,a0,0x4
10008386:	00d58023          	sb	a3,0(a1)
1000838a:	0785                	addi	a5,a5,1
1000838c:	15fd                	addi	a1,a1,-1
1000838e:	cd09                	beqz	a0,100083a8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xa4>
10008390:	00f57693          	andi	a3,a0,15
10008394:	fec6f6e3          	bgeu	a3,a2,10008380 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x7c>
10008398:	03068693          	addi	a3,a3,48
1000839c:	8111                	srli	a0,a0,0x4
1000839e:	00d58023          	sb	a3,0(a1)
100083a2:	0785                	addi	a5,a5,1
100083a4:	15fd                	addi	a1,a1,-1
100083a6:	f56d                	bnez	a0,10008390 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x8c>
100083a8:	f6c40513          	addi	a0,s0,-148
100083ac:	8d1d                	sub	a0,a0,a5
100083ae:	08050713          	addi	a4,a0,128
100083b2:	1000d637          	lui	a2,0x1000d
100083b6:	55160613          	addi	a2,a2,1361 # 1000d551 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
100083ba:	4585                	li	a1,1
100083bc:	4689                	li	a3,2
100083be:	4485                	li	s1,1
100083c0:	854e                	mv	a0,s3
100083c2:	00001097          	auipc	ra,0x1
100083c6:	d54080e7          	jalr	-684(ra) # 10009116 <core::fmt::Formatter::pad_integral>
100083ca:	e961                	bnez	a0,1000849a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100083cc:	0209a583          	lw	a1,32(s3)
100083d0:	01c9a503          	lw	a0,28(s3)
100083d4:	45d4                	lw	a3,12(a1)
100083d6:	1000d5b7          	lui	a1,0x1000d
100083da:	42558593          	addi	a1,a1,1061 # 1000d425 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.144>
100083de:	4609                	li	a2,2
100083e0:	9682                	jalr	a3
100083e2:	c119                	beqz	a0,100083e8 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0xe4>
100083e4:	4485                	li	s1,1
100083e6:	a855                	j	1000849a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x196>
100083e8:	0149a503          	lw	a0,20(s3)
100083ec:	01057593          	andi	a1,a0,16
100083f0:	ed89                	bnez	a1,1000840a <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x106>
100083f2:	02057513          	andi	a0,a0,32
100083f6:	e531                	bnez	a0,10008442 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x13e>
100083f8:	00492503          	lw	a0,4(s2)
100083fc:	4585                	li	a1,1
100083fe:	864e                	mv	a2,s3
10008400:	00002097          	auipc	ra,0x2
10008404:	43a080e7          	jalr	1082(ra) # 1000a83a <core::fmt::num::imp::<impl u32>::_fmt>
10008408:	a841                	j	10008498 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x194>
1000840a:	4781                	li	a5,0
1000840c:	00492503          	lw	a0,4(s2)
10008410:	feb40593          	addi	a1,s0,-21
10008414:	4629                	li	a2,10
10008416:	a809                	j	10008428 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10008418:	05768693          	addi	a3,a3,87
1000841c:	8111                	srli	a0,a0,0x4
1000841e:	00d58023          	sb	a3,0(a1)
10008422:	0785                	addi	a5,a5,1
10008424:	15fd                	addi	a1,a1,-1
10008426:	c929                	beqz	a0,10008478 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10008428:	00f57693          	andi	a3,a0,15
1000842c:	fec6f6e3          	bgeu	a3,a2,10008418 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x114>
10008430:	03068693          	addi	a3,a3,48
10008434:	8111                	srli	a0,a0,0x4
10008436:	00d58023          	sb	a3,0(a1)
1000843a:	0785                	addi	a5,a5,1
1000843c:	15fd                	addi	a1,a1,-1
1000843e:	f56d                	bnez	a0,10008428 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x124>
10008440:	a825                	j	10008478 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10008442:	4781                	li	a5,0
10008444:	00492503          	lw	a0,4(s2)
10008448:	feb40593          	addi	a1,s0,-21
1000844c:	4629                	li	a2,10
1000844e:	a809                	j	10008460 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
10008450:	03768693          	addi	a3,a3,55
10008454:	8111                	srli	a0,a0,0x4
10008456:	00d58023          	sb	a3,0(a1)
1000845a:	0785                	addi	a5,a5,1
1000845c:	15fd                	addi	a1,a1,-1
1000845e:	cd09                	beqz	a0,10008478 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x174>
10008460:	00f57693          	andi	a3,a0,15
10008464:	fec6f6e3          	bgeu	a3,a2,10008450 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x14c>
10008468:	03068693          	addi	a3,a3,48
1000846c:	8111                	srli	a0,a0,0x4
1000846e:	00d58023          	sb	a3,0(a1)
10008472:	0785                	addi	a5,a5,1
10008474:	15fd                	addi	a1,a1,-1
10008476:	f56d                	bnez	a0,10008460 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt+0x15c>
10008478:	f6c40513          	addi	a0,s0,-148
1000847c:	8d1d                	sub	a0,a0,a5
1000847e:	08050713          	addi	a4,a0,128
10008482:	1000d637          	lui	a2,0x1000d
10008486:	55160613          	addi	a2,a2,1361 # 1000d551 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
1000848a:	4585                	li	a1,1
1000848c:	4689                	li	a3,2
1000848e:	854e                	mv	a0,s3
10008490:	00001097          	auipc	ra,0x1
10008494:	c86080e7          	jalr	-890(ra) # 10009116 <core::fmt::Formatter::pad_integral>
10008498:	84aa                	mv	s1,a0
1000849a:	8526                	mv	a0,s1
1000849c:	40fa                	lw	ra,156(sp)
1000849e:	446a                	lw	s0,152(sp)
100084a0:	44da                	lw	s1,148(sp)
100084a2:	494a                	lw	s2,144(sp)
100084a4:	49ba                	lw	s3,140(sp)
100084a6:	610d                	addi	sp,sp,160
100084a8:	8082                	ret

100084aa <core::char::methods::<impl char>::escape_debug_ext>:
100084aa:	7179                	addi	sp,sp,-48
100084ac:	d606                	sw	ra,44(sp)
100084ae:	d422                	sw	s0,40(sp)
100084b0:	d226                	sw	s1,36(sp)
100084b2:	d04a                	sw	s2,32(sp)
100084b4:	1800                	addi	s0,sp,48
100084b6:	02700693          	li	a3,39
100084ba:	02b6e163          	bltu	a3,a1,100084dc <core::char::methods::<impl char>::escape_debug_ext+0x32>
100084be:	00259693          	slli	a3,a1,0x2
100084c2:	1000d737          	lui	a4,0x1000d
100084c6:	2dc70713          	addi	a4,a4,732 # 1000d2dc <.LJTI68_0>
100084ca:	96ba                	add	a3,a3,a4
100084cc:	4294                	lw	a3,0(a3)
100084ce:	8682                	jr	a3
100084d0:	658d                	lui	a1,0x3
100084d2:	20000613          	li	a2,512
100084d6:	05c58593          	addi	a1,a1,92 # 305c <.Ldebug_abbrev0+0xa0>
100084da:	acfd                	j	100087d8 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100084dc:	05c00693          	li	a3,92
100084e0:	00d59863          	bne	a1,a3,100084f0 <core::char::methods::<impl char>::escape_debug_ext+0x46>
100084e4:	6599                	lui	a1,0x6
100084e6:	20000613          	li	a2,512
100084ea:	c5c58593          	addi	a1,a1,-932 # 5c5c <.Ldebug_line0+0x96b>
100084ee:	a4ed                	j	100087d8 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
100084f0:	8a05                	andi	a2,a2,1
100084f2:	18060463          	beqz	a2,1000867a <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100084f6:	2ff00613          	li	a2,767
100084fa:	18b67063          	bgeu	a2,a1,1000867a <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
100084fe:	892a                	mv	s2,a0
10008500:	852e                	mv	a0,a1
10008502:	84ae                	mv	s1,a1
10008504:	00002097          	auipc	ra,0x2
10008508:	59c080e7          	jalr	1436(ra) # 1000aaa0 <core::unicode::unicode_data::grapheme_extend::lookup_slow>
1000850c:	85a6                	mv	a1,s1
1000850e:	862a                	mv	a2,a0
10008510:	854a                	mv	a0,s2
10008512:	16060463          	beqz	a2,1000867a <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10008516:	0015d313          	srli	t1,a1,0x1
1000851a:	555552b7          	lui	t0,0x55555
1000851e:	333338b7          	lui	a7,0x33333
10008522:	0f0f1837          	lui	a6,0xf0f1
10008526:	0145d393          	srli	t2,a1,0x14
1000852a:	1000c937          	lui	s2,0x1000c
1000852e:	9f090913          	addi	s2,s2,-1552 # 1000b9f0 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0+0x7c>
10008532:	00c59e13          	slli	t3,a1,0xc
10008536:	01059e93          	slli	t4,a1,0x10
1000853a:	01459f13          	slli	t5,a1,0x14
1000853e:	01859f93          	slli	t6,a1,0x18
10008542:	0065e633          	or	a2,a1,t1
10008546:	89bd                	andi	a1,a1,15
10008548:	93ca                	add	t2,t2,s2
1000854a:	01ce5713          	srli	a4,t3,0x1c
1000854e:	01ced793          	srli	a5,t4,0x1c
10008552:	01cf5493          	srli	s1,t5,0x1c
10008556:	01cfd693          	srli	a3,t6,0x1c
1000855a:	95ca                	add	a1,a1,s2
1000855c:	974a                	add	a4,a4,s2
1000855e:	97ca                	add	a5,a5,s2
10008560:	94ca                	add	s1,s1,s2
10008562:	9936                	add	s2,s2,a3
10008564:	00265693          	srli	a3,a2,0x2
10008568:	8e55                	or	a2,a2,a3
1000856a:	00465693          	srli	a3,a2,0x4
1000856e:	8e55                	or	a2,a2,a3
10008570:	00865693          	srli	a3,a2,0x8
10008574:	8e55                	or	a2,a2,a3
10008576:	01010337          	lui	t1,0x1010
1000857a:	0003c683          	lbu	a3,0(t2)
1000857e:	00074703          	lbu	a4,0(a4)
10008582:	0007c783          	lbu	a5,0(a5)
10008586:	0004c483          	lbu	s1,0(s1)
1000858a:	fc041c23          	sh	zero,-40(s0)
1000858e:	fc040d23          	sb	zero,-38(s0)
10008592:	fcd40da3          	sb	a3,-37(s0)
10008596:	fce40e23          	sb	a4,-36(s0)
1000859a:	07d00393          	li	t2,125
1000859e:	55528713          	addi	a4,t0,1365 # 55555555 <__sstack+0x45515555>
100085a2:	00094683          	lbu	a3,0(s2)
100085a6:	0005c583          	lbu	a1,0(a1)
100085aa:	fcf40ea3          	sb	a5,-35(s0)
100085ae:	fc940f23          	sb	s1,-34(s0)
100085b2:	fcd40fa3          	sb	a3,-33(s0)
100085b6:	fe7400a3          	sb	t2,-31(s0)
100085ba:	01065693          	srli	a3,a2,0x10
100085be:	8e55                	or	a2,a2,a3
100085c0:	fff64613          	not	a2,a2
100085c4:	00165693          	srli	a3,a2,0x1
100085c8:	8ef9                	and	a3,a3,a4
100085ca:	fd840713          	addi	a4,s0,-40
100085ce:	33388793          	addi	a5,a7,819 # 33333333 <__sstack+0x232f3333>
100085d2:	9a79                	andi	a2,a2,-2
100085d4:	8e15                	sub	a2,a2,a3
100085d6:	00f676b3          	and	a3,a2,a5
100085da:	8209                	srli	a2,a2,0x2
100085dc:	8e7d                	and	a2,a2,a5
100085de:	05c00893          	li	a7,92
100085e2:	9636                	add	a2,a2,a3
100085e4:	00465693          	srli	a3,a2,0x4
100085e8:	9636                	add	a2,a2,a3
100085ea:	07500693          	li	a3,117
100085ee:	f0f80493          	addi	s1,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
100085f2:	8e65                	and	a2,a2,s1
100085f4:	07b00493          	li	s1,123
100085f8:	10130793          	addi	a5,t1,257 # 1010101 <.Lline_table_start0+0xfc7900>
100085fc:	02f60633          	mul	a2,a2,a5
10008600:	8269                	srli	a2,a2,0x1a
10008602:	ffe60793          	addi	a5,a2,-2
10008606:	963a                	add	a2,a2,a4
10008608:	973e                	add	a4,a4,a5
1000860a:	01170023          	sb	a7,0(a4)
1000860e:	fed60fa3          	sb	a3,-1(a2)
10008612:	00960023          	sb	s1,0(a2)
10008616:	feb40023          	sb	a1,-32(s0)
1000861a:	fd842583          	lw	a1,-40(s0)
1000861e:	fdc42603          	lw	a2,-36(s0)
10008622:	fe041683          	lh	a3,-32(s0)
10008626:	4729                	li	a4,10
10008628:	c10c                	sw	a1,0(a0)
1000862a:	c150                	sw	a2,4(a0)
1000862c:	00d51423          	sh	a3,8(a0)
10008630:	00f50523          	sb	a5,10(a0)
10008634:	00e505a3          	sb	a4,11(a0)
10008638:	50b2                	lw	ra,44(sp)
1000863a:	5422                	lw	s0,40(sp)
1000863c:	5492                	lw	s1,36(sp)
1000863e:	5902                	lw	s2,32(sp)
10008640:	6145                	addi	sp,sp,48
10008642:	8082                	ret
10008644:	659d                	lui	a1,0x7
10008646:	20000613          	li	a2,512
1000864a:	e5c58593          	addi	a1,a1,-420 # 6e5c <.Ldebug_line0+0x112f>
1000864e:	a269                	j	100087d8 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10008650:	10067613          	andi	a2,a2,256
10008654:	c21d                	beqz	a2,1000867a <core::char::methods::<impl char>::escape_debug_ext+0x1d0>
10008656:	6589                	lui	a1,0x2
10008658:	20000613          	li	a2,512
1000865c:	75c58593          	addi	a1,a1,1884 # 275c <.Lline_table_start0+0x110>
10008660:	aaa5                	j	100087d8 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10008662:	659d                	lui	a1,0x7
10008664:	a2b5                	j	100087d0 <core::char::methods::<impl char>::escape_debug_ext+0x326>
10008666:	659d                	lui	a1,0x7
10008668:	20000613          	li	a2,512
1000866c:	45c58593          	addi	a1,a1,1116 # 745c <.Ldebug_line0+0x172f>
10008670:	a2a5                	j	100087d8 <core::char::methods::<impl char>::escape_debug_ext+0x32e>
10008672:	0622                	slli	a2,a2,0x8
10008674:	8261                	srli	a2,a2,0x18
10008676:	14061c63          	bnez	a2,100087ce <core::char::methods::<impl char>::escape_debug_ext+0x324>
1000867a:	892a                	mv	s2,a0
1000867c:	84ae                	mv	s1,a1
1000867e:	852e                	mv	a0,a1
10008680:	00002097          	auipc	ra,0x2
10008684:	d44080e7          	jalr	-700(ra) # 1000a3c4 <core::unicode::printable::is_printable>
10008688:	cd09                	beqz	a0,100086a2 <core::char::methods::<impl char>::escape_debug_ext+0x1f8>
1000868a:	08000513          	li	a0,128
1000868e:	00a90023          	sb	a0,0(s2)
10008692:	00992223          	sw	s1,4(s2)
10008696:	50b2                	lw	ra,44(sp)
10008698:	5422                	lw	s0,40(sp)
1000869a:	5492                	lw	s1,36(sp)
1000869c:	5902                	lw	s2,32(sp)
1000869e:	6145                	addi	sp,sp,48
100086a0:	8082                	ret
100086a2:	86a6                	mv	a3,s1
100086a4:	0014d313          	srli	t1,s1,0x1
100086a8:	555552b7          	lui	t0,0x55555
100086ac:	333338b7          	lui	a7,0x33333
100086b0:	0f0f1837          	lui	a6,0xf0f1
100086b4:	0144d393          	srli	t2,s1,0x14
100086b8:	1000c7b7          	lui	a5,0x1000c
100086bc:	9f078793          	addi	a5,a5,-1552 # 1000b9f0 <.Lanon.046d06402e64a7bb462b504c0ac5bdde.0+0x7c>
100086c0:	00c49513          	slli	a0,s1,0xc
100086c4:	01049593          	slli	a1,s1,0x10
100086c8:	01449613          	slli	a2,s1,0x14
100086cc:	01849713          	slli	a4,s1,0x18
100086d0:	0064e4b3          	or	s1,s1,t1
100086d4:	8abd                	andi	a3,a3,15
100086d6:	93be                	add	t2,t2,a5
100086d8:	8171                	srli	a0,a0,0x1c
100086da:	81f1                	srli	a1,a1,0x1c
100086dc:	8271                	srli	a2,a2,0x1c
100086de:	8371                	srli	a4,a4,0x1c
100086e0:	96be                	add	a3,a3,a5
100086e2:	953e                	add	a0,a0,a5
100086e4:	95be                	add	a1,a1,a5
100086e6:	963e                	add	a2,a2,a5
100086e8:	973e                	add	a4,a4,a5
100086ea:	0024d793          	srli	a5,s1,0x2
100086ee:	8cdd                	or	s1,s1,a5
100086f0:	0044d793          	srli	a5,s1,0x4
100086f4:	8cdd                	or	s1,s1,a5
100086f6:	0084d793          	srli	a5,s1,0x8
100086fa:	8fc5                	or	a5,a5,s1
100086fc:	01010337          	lui	t1,0x1010
10008700:	0003c483          	lbu	s1,0(t2)
10008704:	00054503          	lbu	a0,0(a0)
10008708:	0005c583          	lbu	a1,0(a1)
1000870c:	00064603          	lbu	a2,0(a2)
10008710:	fe041223          	sh	zero,-28(s0)
10008714:	fe040323          	sb	zero,-26(s0)
10008718:	fe9403a3          	sb	s1,-25(s0)
1000871c:	fea40423          	sb	a0,-24(s0)
10008720:	07d00513          	li	a0,125
10008724:	55528493          	addi	s1,t0,1365 # 55555555 <__sstack+0x45515555>
10008728:	00074703          	lbu	a4,0(a4)
1000872c:	0006c683          	lbu	a3,0(a3)
10008730:	feb404a3          	sb	a1,-23(s0)
10008734:	fec40523          	sb	a2,-22(s0)
10008738:	fee405a3          	sb	a4,-21(s0)
1000873c:	fea406a3          	sb	a0,-19(s0)
10008740:	0107d513          	srli	a0,a5,0x10
10008744:	8d5d                	or	a0,a0,a5
10008746:	fff54513          	not	a0,a0
1000874a:	00155593          	srli	a1,a0,0x1
1000874e:	8de5                	and	a1,a1,s1
10008750:	fe440613          	addi	a2,s0,-28
10008754:	33388713          	addi	a4,a7,819 # 33333333 <__sstack+0x232f3333>
10008758:	9979                	andi	a0,a0,-2
1000875a:	8d0d                	sub	a0,a0,a1
1000875c:	00e575b3          	and	a1,a0,a4
10008760:	8109                	srli	a0,a0,0x2
10008762:	8d79                	and	a0,a0,a4
10008764:	05c00713          	li	a4,92
10008768:	952e                	add	a0,a0,a1
1000876a:	00455593          	srli	a1,a0,0x4
1000876e:	952e                	add	a0,a0,a1
10008770:	07500593          	li	a1,117
10008774:	f0f80793          	addi	a5,a6,-241 # f0f0f0f <.Lline_table_start0+0xf0a870e>
10008778:	8d7d                	and	a0,a0,a5
1000877a:	07b00793          	li	a5,123
1000877e:	10130493          	addi	s1,t1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10008782:	02950533          	mul	a0,a0,s1
10008786:	8169                	srli	a0,a0,0x1a
10008788:	ffe50493          	addi	s1,a0,-2
1000878c:	9532                	add	a0,a0,a2
1000878e:	9626                	add	a2,a2,s1
10008790:	00e60023          	sb	a4,0(a2)
10008794:	feb50fa3          	sb	a1,-1(a0)
10008798:	00f50023          	sb	a5,0(a0)
1000879c:	fed40623          	sb	a3,-20(s0)
100087a0:	fe442503          	lw	a0,-28(s0)
100087a4:	fe842583          	lw	a1,-24(s0)
100087a8:	fec41603          	lh	a2,-20(s0)
100087ac:	46a9                	li	a3,10
100087ae:	00a92023          	sw	a0,0(s2)
100087b2:	00b92223          	sw	a1,4(s2)
100087b6:	00c91423          	sh	a2,8(s2)
100087ba:	00990523          	sb	s1,10(s2)
100087be:	00d905a3          	sb	a3,11(s2)
100087c2:	50b2                	lw	ra,44(sp)
100087c4:	5422                	lw	s0,40(sp)
100087c6:	5492                	lw	s1,36(sp)
100087c8:	5902                	lw	s2,32(sp)
100087ca:	6145                	addi	sp,sp,48
100087cc:	8082                	ret
100087ce:	6589                	lui	a1,0x2
100087d0:	20000613          	li	a2,512
100087d4:	25c58593          	addi	a1,a1,604 # 225c <.Lline_table_start0+0x1e3>
100087d8:	c10c                	sw	a1,0(a0)
100087da:	00051223          	sh	zero,4(a0)
100087de:	00051323          	sh	zero,6(a0)
100087e2:	00051423          	sh	zero,8(a0)
100087e6:	00c51523          	sh	a2,10(a0)
100087ea:	50b2                	lw	ra,44(sp)
100087ec:	5422                	lw	s0,40(sp)
100087ee:	5492                	lw	s1,36(sp)
100087f0:	5902                	lw	s2,32(sp)
100087f2:	6145                	addi	sp,sp,48
100087f4:	8082                	ret

100087f6 <core::option::unwrap_failed>:
100087f6:	1141                	addi	sp,sp,-16
100087f8:	c606                	sw	ra,12(sp)
100087fa:	c422                	sw	s0,8(sp)
100087fc:	0800                	addi	s0,sp,16
100087fe:	862a                	mv	a2,a0
10008800:	1000d537          	lui	a0,0x1000d
10008804:	42750513          	addi	a0,a0,1063 # 1000d427 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.222>
10008808:	02b00593          	li	a1,43
1000880c:	00000097          	auipc	ra,0x0
10008810:	0ce080e7          	jalr	206(ra) # 100088da <core::panicking::panic>

10008814 <core::option::expect_failed>:
10008814:	7179                	addi	sp,sp,-48
10008816:	d606                	sw	ra,44(sp)
10008818:	d422                	sw	s0,40(sp)
1000881a:	1800                	addi	s0,sp,48
1000881c:	fca42823          	sw	a0,-48(s0)
10008820:	fcb42a23          	sw	a1,-44(s0)
10008824:	fd040513          	addi	a0,s0,-48
10008828:	1000b5b7          	lui	a1,0x1000b
1000882c:	9c258593          	addi	a1,a1,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
10008830:	1000b6b7          	lui	a3,0x1000b
10008834:	e1468693          	addi	a3,a3,-492 # 1000ae14 <.Lanon.6c7c7df7cb626c447e211ea9c8bab84b.0+0xc>
10008838:	4705                	li	a4,1
1000883a:	fe042423          	sw	zero,-24(s0)
1000883e:	fea42823          	sw	a0,-16(s0)
10008842:	feb42a23          	sw	a1,-12(s0)
10008846:	ff040513          	addi	a0,s0,-16
1000884a:	fcd42c23          	sw	a3,-40(s0)
1000884e:	fce42e23          	sw	a4,-36(s0)
10008852:	fea42023          	sw	a0,-32(s0)
10008856:	fee42223          	sw	a4,-28(s0)
1000885a:	fd840513          	addi	a0,s0,-40
1000885e:	85b2                	mv	a1,a2
10008860:	00000097          	auipc	ra,0x0
10008864:	008080e7          	jalr	8(ra) # 10008868 <core::panicking::panic_fmt>

10008868 <core::panicking::panic_fmt>:
10008868:	1101                	addi	sp,sp,-32
1000886a:	ce06                	sw	ra,28(sp)
1000886c:	cc22                	sw	s0,24(sp)
1000886e:	1000                	addi	s0,sp,32
10008870:	4605                	li	a2,1
10008872:	fea42623          	sw	a0,-20(s0)
10008876:	feb42823          	sw	a1,-16(s0)
1000887a:	fec41a23          	sh	a2,-12(s0)
1000887e:	fec40513          	addi	a0,s0,-20
10008882:	ffff9097          	auipc	ra,0xffff9
10008886:	eda080e7          	jalr	-294(ra) # 1000175c <rust_begin_unwind>

1000888a <core::panicking::panic_nounwind_fmt>:
1000888a:	7179                	addi	sp,sp,-48
1000888c:	d606                	sw	ra,44(sp)
1000888e:	d422                	sw	s0,40(sp)
10008890:	1800                	addi	s0,sp,48
10008892:	01052803          	lw	a6,16(a0)
10008896:	01452883          	lw	a7,20(a0)
1000889a:	411c                	lw	a5,0(a0)
1000889c:	4154                	lw	a3,4(a0)
1000889e:	4518                	lw	a4,8(a0)
100088a0:	4548                	lw	a0,12(a0)
100088a2:	ff042223          	sw	a6,-28(s0)
100088a6:	ff142423          	sw	a7,-24(s0)
100088aa:	fd440813          	addi	a6,s0,-44
100088ae:	fcf42a23          	sw	a5,-44(s0)
100088b2:	fcd42c23          	sw	a3,-40(s0)
100088b6:	fce42e23          	sw	a4,-36(s0)
100088ba:	fea42023          	sw	a0,-32(s0)
100088be:	ff042623          	sw	a6,-20(s0)
100088c2:	fec42823          	sw	a2,-16(s0)
100088c6:	fe040a23          	sb	zero,-12(s0)
100088ca:	feb40aa3          	sb	a1,-11(s0)
100088ce:	fec40513          	addi	a0,s0,-20
100088d2:	ffff9097          	auipc	ra,0xffff9
100088d6:	e8a080e7          	jalr	-374(ra) # 1000175c <rust_begin_unwind>

100088da <core::panicking::panic>:
100088da:	7179                	addi	sp,sp,-48
100088dc:	d606                	sw	ra,44(sp)
100088de:	d422                	sw	s0,40(sp)
100088e0:	1800                	addi	s0,sp,48
100088e2:	fea42823          	sw	a0,-16(s0)
100088e6:	feb42a23          	sw	a1,-12(s0)
100088ea:	ff040513          	addi	a0,s0,-16
100088ee:	4585                	li	a1,1
100088f0:	fe042423          	sw	zero,-24(s0)
100088f4:	4691                	li	a3,4
100088f6:	fca42c23          	sw	a0,-40(s0)
100088fa:	fcb42e23          	sw	a1,-36(s0)
100088fe:	fed42023          	sw	a3,-32(s0)
10008902:	fe042223          	sw	zero,-28(s0)
10008906:	fd840513          	addi	a0,s0,-40
1000890a:	85b2                	mv	a1,a2
1000890c:	00000097          	auipc	ra,0x0
10008910:	f5c080e7          	jalr	-164(ra) # 10008868 <core::panicking::panic_fmt>

10008914 <core::panicking::panic_nounwind>:
10008914:	7179                	addi	sp,sp,-48
10008916:	d606                	sw	ra,44(sp)
10008918:	d422                	sw	s0,40(sp)
1000891a:	1800                	addi	s0,sp,48
1000891c:	fea42823          	sw	a0,-16(s0)
10008920:	feb42a23          	sw	a1,-12(s0)
10008924:	ff040513          	addi	a0,s0,-16
10008928:	4585                	li	a1,1
1000892a:	fe042423          	sw	zero,-24(s0)
1000892e:	4611                	li	a2,4
10008930:	fca42c23          	sw	a0,-40(s0)
10008934:	fcb42e23          	sw	a1,-36(s0)
10008938:	fec42023          	sw	a2,-32(s0)
1000893c:	fe042223          	sw	zero,-28(s0)
10008940:	1000d637          	lui	a2,0x1000d
10008944:	47060613          	addi	a2,a2,1136 # 1000d470 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.227>
10008948:	fd840513          	addi	a0,s0,-40
1000894c:	4581                	li	a1,0
1000894e:	00000097          	auipc	ra,0x0
10008952:	f3c080e7          	jalr	-196(ra) # 1000888a <core::panicking::panic_nounwind_fmt>

10008956 <core::panicking::panic_bounds_check>:
10008956:	7139                	addi	sp,sp,-64
10008958:	de06                	sw	ra,60(sp)
1000895a:	dc22                	sw	s0,56(sp)
1000895c:	0080                	addi	s0,sp,64
1000895e:	fca42423          	sw	a0,-56(s0)
10008962:	fcb42623          	sw	a1,-52(s0)
10008966:	fcc40513          	addi	a0,s0,-52
1000896a:	1000a5b7          	lui	a1,0x1000a
1000896e:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
10008972:	fc840693          	addi	a3,s0,-56
10008976:	1000d737          	lui	a4,0x1000d
1000897a:	49470713          	addi	a4,a4,1172 # 1000d494 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.233>
1000897e:	4789                	li	a5,2
10008980:	fe042023          	sw	zero,-32(s0)
10008984:	fea42423          	sw	a0,-24(s0)
10008988:	feb42623          	sw	a1,-20(s0)
1000898c:	fed42823          	sw	a3,-16(s0)
10008990:	f8040693          	addi	a3,s0,-128
10008994:	daec                	sw	a1,116(a3)
10008996:	fe840513          	addi	a0,s0,-24
1000899a:	cab8                	sw	a4,80(a3)
1000899c:	cafc                	sw	a5,84(a3)
1000899e:	cea8                	sw	a0,88(a3)
100089a0:	cefc                	sw	a5,92(a3)
100089a2:	fd040513          	addi	a0,s0,-48
100089a6:	85b2                	mv	a1,a2
100089a8:	00000097          	auipc	ra,0x0
100089ac:	ec0080e7          	jalr	-320(ra) # 10008868 <core::panicking::panic_fmt>

100089b0 <core::panicking::assert_failed_inner>:
100089b0:	7119                	addi	sp,sp,-128
100089b2:	de86                	sw	ra,124(sp)
100089b4:	dca2                	sw	s0,120(sp)
100089b6:	daa6                	sw	s1,116(sp)
100089b8:	d8ca                	sw	s2,112(sp)
100089ba:	0100                	addi	s0,sp,128
100089bc:	84c2                	mv	s1,a6
100089be:	f8b42423          	sw	a1,-120(s0)
100089c2:	f8c42623          	sw	a2,-116(s0)
100089c6:	050a                	slli	a0,a0,0x2
100089c8:	1000e5b7          	lui	a1,0x1000e
100089cc:	2dc58593          	addi	a1,a1,732 # 1000e2dc <.Lswitch.table._ZN4core9panicking19assert_failed_inner17hfe0dfe1235a13d42E>
100089d0:	1000e637          	lui	a2,0x1000e
100089d4:	2e860613          	addi	a2,a2,744 # 1000e2e8 <.Lswitch.table._ZN4core9panicking19assert_failed_inner17hfe0dfe1235a13d42E.257>
100089d8:	95aa                	add	a1,a1,a0
100089da:	9532                	add	a0,a0,a2
100089dc:	4390                	lw	a2,0(a5)
100089de:	418c                	lw	a1,0(a1)
100089e0:	4108                	lw	a0,0(a0)
100089e2:	f8d42823          	sw	a3,-112(s0)
100089e6:	f8040693          	addi	a3,s0,-128
100089ea:	cad8                	sw	a4,20(a3)
100089ec:	ce8c                	sw	a1,24(a3)
100089ee:	cec8                	sw	a0,28(a3)
100089f0:	e629                	bnez	a2,10008a3a <core::panicking::assert_failed_inner+0x8a>
100089f2:	f9840813          	addi	a6,s0,-104
100089f6:	1000b5b7          	lui	a1,0x1000b
100089fa:	9c258593          	addi	a1,a1,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
100089fe:	f8840613          	addi	a2,s0,-120
10008a02:	1000b6b7          	lui	a3,0x1000b
10008a06:	9ac68693          	addi	a3,a3,-1620 # 1000a9ac <<&T as core::fmt::Debug>::fmt>
10008a0a:	f9040713          	addi	a4,s0,-112
10008a0e:	1000d7b7          	lui	a5,0x1000d
10008a12:	4d078793          	addi	a5,a5,1232 # 1000d4d0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.250>
10008a16:	450d                	li	a0,3
10008a18:	fe042423          	sw	zero,-24(s0)
10008a1c:	fb042c23          	sw	a6,-72(s0)
10008a20:	fab42e23          	sw	a1,-68(s0)
10008a24:	fcc42023          	sw	a2,-64(s0)
10008a28:	f8040613          	addi	a2,s0,-128
10008a2c:	c274                	sw	a3,68(a2)
10008a2e:	c638                	sw	a4,72(a2)
10008a30:	c674                	sw	a3,76(a2)
10008a32:	fb840593          	addi	a1,s0,-72
10008a36:	ce3c                	sw	a5,88(a2)
10008a38:	a0b5                	j	10008aa4 <core::panicking::assert_failed_inner+0xf4>
10008a3a:	fa040513          	addi	a0,s0,-96
10008a3e:	4661                	li	a2,24
10008a40:	fa040913          	addi	s2,s0,-96
10008a44:	85be                	mv	a1,a5
10008a46:	00002097          	auipc	ra,0x2
10008a4a:	1b2080e7          	jalr	434(ra) # 1000abf8 <memcpy>
10008a4e:	f9840513          	addi	a0,s0,-104
10008a52:	1000b5b7          	lui	a1,0x1000b
10008a56:	9c258593          	addi	a1,a1,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
10008a5a:	10009637          	lui	a2,0x10009
10008a5e:	f4460613          	addi	a2,a2,-188 # 10008f44 <<core::fmt::Arguments as core::fmt::Display>::fmt>
10008a62:	f8840813          	addi	a6,s0,-120
10008a66:	1000b737          	lui	a4,0x1000b
10008a6a:	9ac70713          	addi	a4,a4,-1620 # 1000a9ac <<&T as core::fmt::Debug>::fmt>
10008a6e:	f9040793          	addi	a5,s0,-112
10008a72:	1000d6b7          	lui	a3,0x1000d
10008a76:	4f468693          	addi	a3,a3,1268 # 1000d4f4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.253>
10008a7a:	faa42c23          	sw	a0,-72(s0)
10008a7e:	fab42e23          	sw	a1,-68(s0)
10008a82:	fd242023          	sw	s2,-64(s0)
10008a86:	fcc42223          	sw	a2,-60(s0)
10008a8a:	4511                	li	a0,4
10008a8c:	fe042423          	sw	zero,-24(s0)
10008a90:	fd042423          	sw	a6,-56(s0)
10008a94:	f8040613          	addi	a2,s0,-128
10008a98:	c678                	sw	a4,76(a2)
10008a9a:	ca3c                	sw	a5,80(a2)
10008a9c:	ca78                	sw	a4,84(a2)
10008a9e:	fb840593          	addi	a1,s0,-72
10008aa2:	ce34                	sw	a3,88(a2)
10008aa4:	f8040613          	addi	a2,s0,-128
10008aa8:	ce68                	sw	a0,92(a2)
10008aaa:	d22c                	sw	a1,96(a2)
10008aac:	d268                	sw	a0,100(a2)
10008aae:	fd840513          	addi	a0,s0,-40
10008ab2:	85a6                	mv	a1,s1
10008ab4:	00000097          	auipc	ra,0x0
10008ab8:	db4080e7          	jalr	-588(ra) # 10008868 <core::panicking::panic_fmt>

10008abc <core::result::unwrap_failed>:
10008abc:	7139                	addi	sp,sp,-64
10008abe:	de06                	sw	ra,60(sp)
10008ac0:	dc22                	sw	s0,56(sp)
10008ac2:	0080                	addi	s0,sp,64
10008ac4:	fca42023          	sw	a0,-64(s0)
10008ac8:	fcb42223          	sw	a1,-60(s0)
10008acc:	fcc42423          	sw	a2,-56(s0)
10008ad0:	fcd42623          	sw	a3,-52(s0)
10008ad4:	fc040813          	addi	a6,s0,-64
10008ad8:	1000b8b7          	lui	a7,0x1000b
10008adc:	9c288893          	addi	a7,a7,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
10008ae0:	fc840613          	addi	a2,s0,-56
10008ae4:	1000b6b7          	lui	a3,0x1000b
10008ae8:	9ac68693          	addi	a3,a3,-1620 # 1000a9ac <<&T as core::fmt::Debug>::fmt>
10008aec:	1000d7b7          	lui	a5,0x1000d
10008af0:	51878793          	addi	a5,a5,1304 # 1000d518 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.255>
10008af4:	4509                	li	a0,2
10008af6:	fe042023          	sw	zero,-32(s0)
10008afa:	fe840593          	addi	a1,s0,-24
10008afe:	ff042423          	sw	a6,-24(s0)
10008b02:	ff142623          	sw	a7,-20(s0)
10008b06:	fec42823          	sw	a2,-16(s0)
10008b0a:	fed42a23          	sw	a3,-12(s0)
10008b0e:	fcf42823          	sw	a5,-48(s0)
10008b12:	fca42a23          	sw	a0,-44(s0)
10008b16:	fcb42c23          	sw	a1,-40(s0)
10008b1a:	fca42e23          	sw	a0,-36(s0)
10008b1e:	fd040513          	addi	a0,s0,-48
10008b22:	85ba                	mv	a1,a4
10008b24:	00000097          	auipc	ra,0x0
10008b28:	d44080e7          	jalr	-700(ra) # 10008868 <core::panicking::panic_fmt>

10008b2c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>:
10008b2c:	715d                	addi	sp,sp,-80
10008b2e:	c686                	sw	ra,76(sp)
10008b30:	c4a2                	sw	s0,72(sp)
10008b32:	c2a6                	sw	s1,68(sp)
10008b34:	c0ca                	sw	s2,64(sp)
10008b36:	de4e                	sw	s3,60(sp)
10008b38:	dc52                	sw	s4,56(sp)
10008b3a:	da56                	sw	s5,52(sp)
10008b3c:	d85a                	sw	s6,48(sp)
10008b3e:	d65e                	sw	s7,44(sp)
10008b40:	d462                	sw	s8,40(sp)
10008b42:	d266                	sw	s9,36(sp)
10008b44:	d06a                	sw	s10,32(sp)
10008b46:	ce6e                	sw	s11,28(sp)
10008b48:	0880                	addi	s0,sp,80
10008b4a:	8c32                	mv	s8,a2
10008b4c:	892e                	mv	s2,a1
10008b4e:	4981                	li	s3,0
10008b50:	4b01                	li	s6,0
10008b52:	4b81                	li	s7,0
10008b54:	0a0a15b7          	lui	a1,0xa0a1
10008b58:	01010637          	lui	a2,0x1010
10008b5c:	4114                	lw	a3,0(a0)
10008b5e:	fcd42223          	sw	a3,-60(s0)
10008b62:	4154                	lw	a3,4(a0)
10008b64:	fcd42023          	sw	a3,-64(s0)
10008b68:	4508                	lw	a0,8(a0)
10008b6a:	fca42423          	sw	a0,-56(s0)
10008b6e:	fff90513          	addi	a0,s2,-1
10008b72:	faa42c23          	sw	a0,-72(s0)
10008b76:	41800533          	neg	a0,s8
10008b7a:	faa42e23          	sw	a0,-68(s0)
10008b7e:	a0a58a13          	addi	s4,a1,-1526 # a0a0a0a <.Lline_table_start0+0xa058209>
10008b82:	10060c93          	addi	s9,a2,256 # 1010100 <.Lline_table_start0+0xfc78ff>
10008b86:	4d29                	li	s10,10
10008b88:	80808537          	lui	a0,0x80808
10008b8c:	08050d93          	addi	s11,a0,128 # 80808080 <__sstack+0x707c8080>
10008b90:	a815                	j	10008bc4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x98>
10008b92:	fb842503          	lw	a0,-72(s0)
10008b96:	9556                	add	a0,a0,s5
10008b98:	00054503          	lbu	a0,0(a0)
10008b9c:	1559                	addi	a0,a0,-10
10008b9e:	00153513          	seqz	a0,a0
10008ba2:	fc842583          	lw	a1,-56(s0)
10008ba6:	00a58023          	sb	a0,0(a1)
10008baa:	fc042503          	lw	a0,-64(s0)
10008bae:	4554                	lw	a3,12(a0)
10008bb0:	413a8633          	sub	a2,s5,s3
10008bb4:	013905b3          	add	a1,s2,s3
10008bb8:	fc442503          	lw	a0,-60(s0)
10008bbc:	9682                	jalr	a3
10008bbe:	89a6                	mv	s3,s1
10008bc0:	12051863          	bnez	a0,10008cf0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10008bc4:	001bf513          	andi	a0,s7,1
10008bc8:	12051263          	bnez	a0,10008cec <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10008bcc:	016c7763          	bgeu	s8,s6,10008bda <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xae>
10008bd0:	0f3c1663          	bne	s8,s3,10008cbc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x190>
10008bd4:	aa21                	j	10008cec <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10008bd6:	ff6c6de3          	bltu	s8,s6,10008bd0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xa4>
10008bda:	416c0833          	sub	a6,s8,s6
10008bde:	01690533          	add	a0,s2,s6
10008be2:	459d                	li	a1,7
10008be4:	0305e263          	bltu	a1,a6,10008c08 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xdc>
10008be8:	0d6c0763          	beq	s8,s6,10008cb6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10008bec:	4581                	li	a1,0
10008bee:	fbc42603          	lw	a2,-68(s0)
10008bf2:	965a                	add	a2,a2,s6
10008bf4:	86aa                	mv	a3,a0
10008bf6:	0006c703          	lbu	a4,0(a3)
10008bfa:	09a70863          	beq	a4,s10,10008c8a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10008bfe:	15fd                	addi	a1,a1,-1
10008c00:	0685                	addi	a3,a3,1
10008c02:	feb61ae3          	bne	a2,a1,10008bf6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xca>
10008c06:	a845                	j	10008cb6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10008c08:	00350713          	addi	a4,a0,3
10008c0c:	9b71                	andi	a4,a4,-4
10008c0e:	40a70633          	sub	a2,a4,a0
10008c12:	c205                	beqz	a2,10008c32 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x106>
10008c14:	4681                	li	a3,0
10008c16:	00d505b3          	add	a1,a0,a3
10008c1a:	0005c583          	lbu	a1,0(a1)
10008c1e:	07a58863          	beq	a1,s10,10008c8e <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x162>
10008c22:	0685                	addi	a3,a3,1
10008c24:	fed619e3          	bne	a2,a3,10008c16 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xea>
10008c28:	ff880693          	addi	a3,a6,-8
10008c2c:	00c6f563          	bgeu	a3,a2,10008c36 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10a>
10008c30:	a81d                	j	10008c66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10008c32:	ff880693          	addi	a3,a6,-8
10008c36:	4591                	li	a1,4
10008c38:	972e                	add	a4,a4,a1
10008c3a:	ffc72783          	lw	a5,-4(a4)
10008c3e:	4304                	lw	s1,0(a4)
10008c40:	0147c5b3          	xor	a1,a5,s4
10008c44:	0144c4b3          	xor	s1,s1,s4
10008c48:	40bc85b3          	sub	a1,s9,a1
10008c4c:	8ddd                	or	a1,a1,a5
10008c4e:	409c87b3          	sub	a5,s9,s1
10008c52:	8fc5                	or	a5,a5,s1
10008c54:	8dfd                	and	a1,a1,a5
10008c56:	01b5f5b3          	and	a1,a1,s11
10008c5a:	01b59663          	bne	a1,s11,10008c66 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x13a>
10008c5e:	0621                	addi	a2,a2,8
10008c60:	0721                	addi	a4,a4,8
10008c62:	fcc6fce3          	bgeu	a3,a2,10008c3a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x10e>
10008c66:	04c80863          	beq	a6,a2,10008cb6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10008c6a:	00c506b3          	add	a3,a0,a2
10008c6e:	40c005b3          	neg	a1,a2
10008c72:	fbc42603          	lw	a2,-68(s0)
10008c76:	965a                	add	a2,a2,s6
10008c78:	0006c703          	lbu	a4,0(a3)
10008c7c:	01a70763          	beq	a4,s10,10008c8a <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x15e>
10008c80:	15fd                	addi	a1,a1,-1
10008c82:	0685                	addi	a3,a3,1
10008c84:	feb61ae3          	bne	a2,a1,10008c78 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x14c>
10008c88:	a03d                	j	10008cb6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x18a>
10008c8a:	40b006b3          	neg	a3,a1
10008c8e:	016685b3          	add	a1,a3,s6
10008c92:	00158b13          	addi	s6,a1,1
10008c96:	f585f0e3          	bgeu	a1,s8,10008bd6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10008c9a:	9536                	add	a0,a0,a3
10008c9c:	00054503          	lbu	a0,0(a0)
10008ca0:	f3a51be3          	bne	a0,s10,10008bd6 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0xaa>
10008ca4:	4b81                	li	s7,0
10008ca6:	84da                	mv	s1,s6
10008ca8:	8ada                	mv	s5,s6
10008caa:	fc842503          	lw	a0,-56(s0)
10008cae:	00054503          	lbu	a0,0(a0)
10008cb2:	c90d                	beqz	a0,10008ce4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10008cb4:	a821                	j	10008ccc <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1a0>
10008cb6:	8b62                	mv	s6,s8
10008cb8:	033c0a63          	beq	s8,s3,10008cec <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c0>
10008cbc:	4b85                	li	s7,1
10008cbe:	84ce                	mv	s1,s3
10008cc0:	8ae2                	mv	s5,s8
10008cc2:	fc842503          	lw	a0,-56(s0)
10008cc6:	00054503          	lbu	a0,0(a0)
10008cca:	cd09                	beqz	a0,10008ce4 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1b8>
10008ccc:	fc042503          	lw	a0,-64(s0)
10008cd0:	4554                	lw	a3,12(a0)
10008cd2:	4611                	li	a2,4
10008cd4:	fc442503          	lw	a0,-60(s0)
10008cd8:	1000d5b7          	lui	a1,0x1000d
10008cdc:	10d58593          	addi	a1,a1,269 # 1000d10d <.Lanon.b44582d197ea574d8712d3415ff70331.1+0x11>
10008ce0:	9682                	jalr	a3
10008ce2:	e519                	bnez	a0,10008cf0 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c4>
10008ce4:	eb3a97e3          	bne	s5,s3,10008b92 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x66>
10008ce8:	4501                	li	a0,0
10008cea:	bd65                	j	10008ba2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x76>
10008cec:	4501                	li	a0,0
10008cee:	a011                	j	10008cf2 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str+0x1c6>
10008cf0:	4505                	li	a0,1
10008cf2:	40b6                	lw	ra,76(sp)
10008cf4:	4426                	lw	s0,72(sp)
10008cf6:	4496                	lw	s1,68(sp)
10008cf8:	4906                	lw	s2,64(sp)
10008cfa:	59f2                	lw	s3,60(sp)
10008cfc:	5a62                	lw	s4,56(sp)
10008cfe:	5ad2                	lw	s5,52(sp)
10008d00:	5b42                	lw	s6,48(sp)
10008d02:	5bb2                	lw	s7,44(sp)
10008d04:	5c22                	lw	s8,40(sp)
10008d06:	5c92                	lw	s9,36(sp)
10008d08:	5d02                	lw	s10,32(sp)
10008d0a:	4df2                	lw	s11,28(sp)
10008d0c:	6161                	addi	sp,sp,80
10008d0e:	8082                	ret

10008d10 <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char>:
10008d10:	1101                	addi	sp,sp,-32
10008d12:	ce06                	sw	ra,28(sp)
10008d14:	cc22                	sw	s0,24(sp)
10008d16:	ca26                	sw	s1,20(sp)
10008d18:	c84a                	sw	s2,16(sp)
10008d1a:	c64e                	sw	s3,12(sp)
10008d1c:	c452                	sw	s4,8(sp)
10008d1e:	1000                	addi	s0,sp,32
10008d20:	4504                	lw	s1,8(a0)
10008d22:	0004c603          	lbu	a2,0(s1)
10008d26:	00052903          	lw	s2,0(a0)
10008d2a:	00452983          	lw	s3,4(a0)
10008d2e:	c61d                	beqz	a2,10008d5c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10008d30:	00c9a703          	lw	a4,12(s3)
10008d34:	1000d6b7          	lui	a3,0x1000d
10008d38:	10d68693          	addi	a3,a3,269 # 1000d10d <.Lanon.b44582d197ea574d8712d3415ff70331.1+0x11>
10008d3c:	4611                	li	a2,4
10008d3e:	854a                	mv	a0,s2
10008d40:	8a2e                	mv	s4,a1
10008d42:	85b6                	mv	a1,a3
10008d44:	9702                	jalr	a4
10008d46:	85d2                	mv	a1,s4
10008d48:	c911                	beqz	a0,10008d5c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_char+0x4c>
10008d4a:	4505                	li	a0,1
10008d4c:	40f2                	lw	ra,28(sp)
10008d4e:	4462                	lw	s0,24(sp)
10008d50:	44d2                	lw	s1,20(sp)
10008d52:	4942                	lw	s2,16(sp)
10008d54:	49b2                	lw	s3,12(sp)
10008d56:	4a22                	lw	s4,8(sp)
10008d58:	6105                	addi	sp,sp,32
10008d5a:	8082                	ret
10008d5c:	ff658513          	addi	a0,a1,-10
10008d60:	00153513          	seqz	a0,a0
10008d64:	00a48023          	sb	a0,0(s1)
10008d68:	0109a783          	lw	a5,16(s3)
10008d6c:	854a                	mv	a0,s2
10008d6e:	40f2                	lw	ra,28(sp)
10008d70:	4462                	lw	s0,24(sp)
10008d72:	44d2                	lw	s1,20(sp)
10008d74:	4942                	lw	s2,16(sp)
10008d76:	49b2                	lw	s3,12(sp)
10008d78:	4a22                	lw	s4,8(sp)
10008d7a:	6105                	addi	sp,sp,32
10008d7c:	8782                	jr	a5

10008d7e <core::fmt::builders::DebugStruct::field>:
10008d7e:	711d                	addi	sp,sp,-96
10008d80:	ce86                	sw	ra,92(sp)
10008d82:	cca2                	sw	s0,88(sp)
10008d84:	caa6                	sw	s1,84(sp)
10008d86:	c8ca                	sw	s2,80(sp)
10008d88:	c6ce                	sw	s3,76(sp)
10008d8a:	c4d2                	sw	s4,72(sp)
10008d8c:	c2d6                	sw	s5,68(sp)
10008d8e:	c0da                	sw	s6,64(sp)
10008d90:	de5e                	sw	s7,60(sp)
10008d92:	dc62                	sw	s8,56(sp)
10008d94:	1080                	addi	s0,sp,96
10008d96:	8aaa                	mv	s5,a0
10008d98:	00454503          	lbu	a0,4(a0)
10008d9c:	4b05                	li	s6,1
10008d9e:	4485                	li	s1,1
10008da0:	c115                	beqz	a0,10008dc4 <core::fmt::builders::DebugStruct::field+0x46>
10008da2:	009a8223          	sb	s1,4(s5)
10008da6:	016a82a3          	sb	s6,5(s5)
10008daa:	8556                	mv	a0,s5
10008dac:	40f6                	lw	ra,92(sp)
10008dae:	4466                	lw	s0,88(sp)
10008db0:	44d6                	lw	s1,84(sp)
10008db2:	4946                	lw	s2,80(sp)
10008db4:	49b6                	lw	s3,76(sp)
10008db6:	4a26                	lw	s4,72(sp)
10008db8:	4a96                	lw	s5,68(sp)
10008dba:	4b06                	lw	s6,64(sp)
10008dbc:	5bf2                	lw	s7,60(sp)
10008dbe:	5c62                	lw	s8,56(sp)
10008dc0:	6125                	addi	sp,sp,96
10008dc2:	8082                	ret
10008dc4:	89ba                	mv	s3,a4
10008dc6:	8936                	mv	s2,a3
10008dc8:	000aaa03          	lw	s4,0(s5)
10008dcc:	005ac683          	lbu	a3,5(s5)
10008dd0:	014a4503          	lbu	a0,20(s4)
10008dd4:	8911                	andi	a0,a0,4
10008dd6:	e909                	bnez	a0,10008de8 <core::fmt::builders::DebugStruct::field+0x6a>
10008dd8:	8bae                	mv	s7,a1
10008dda:	8c32                	mv	s8,a2
10008ddc:	e6ed                	bnez	a3,10008ec6 <core::fmt::builders::DebugStruct::field+0x148>
10008dde:	1000d5b7          	lui	a1,0x1000d
10008de2:	54058593          	addi	a1,a1,1344 # 1000d540 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.258>
10008de6:	a0e5                	j	10008ece <core::fmt::builders::DebugStruct::field+0x150>
10008de8:	e29d                	bnez	a3,10008e0e <core::fmt::builders::DebugStruct::field+0x90>
10008dea:	020a2683          	lw	a3,32(s4)
10008dee:	01ca2503          	lw	a0,28(s4)
10008df2:	46d8                	lw	a4,12(a3)
10008df4:	1000d6b7          	lui	a3,0x1000d
10008df8:	54568693          	addi	a3,a3,1349 # 1000d545 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.260>
10008dfc:	8bb2                	mv	s7,a2
10008dfe:	460d                	li	a2,3
10008e00:	84ae                	mv	s1,a1
10008e02:	85b6                	mv	a1,a3
10008e04:	9702                	jalr	a4
10008e06:	85a6                	mv	a1,s1
10008e08:	865e                	mv	a2,s7
10008e0a:	4485                	li	s1,1
10008e0c:	f959                	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008e0e:	000a2503          	lw	a0,0(s4)
10008e12:	01ca2683          	lw	a3,28(s4)
10008e16:	faa42a23          	sw	a0,-76(s0)
10008e1a:	004a2503          	lw	a0,4(s4)
10008e1e:	020a2703          	lw	a4,32(s4)
10008e22:	faa42c23          	sw	a0,-72(s0)
10008e26:	008a2503          	lw	a0,8(s4)
10008e2a:	faa42e23          	sw	a0,-68(s0)
10008e2e:	00ca2503          	lw	a0,12(s4)
10008e32:	fca42023          	sw	a0,-64(s0)
10008e36:	010a2503          	lw	a0,16(s4)
10008e3a:	fca42223          	sw	a0,-60(s0)
10008e3e:	014a2503          	lw	a0,20(s4)
10008e42:	4485                	li	s1,1
10008e44:	fb340793          	addi	a5,s0,-77
10008e48:	fca42423          	sw	a0,-56(s0)
10008e4c:	fa440813          	addi	a6,s0,-92
10008e50:	018a2503          	lw	a0,24(s4)
10008e54:	fad42223          	sw	a3,-92(s0)
10008e58:	fae42423          	sw	a4,-88(s0)
10008e5c:	faf42623          	sw	a5,-84(s0)
10008e60:	1000d6b7          	lui	a3,0x1000d
10008e64:	52868693          	addi	a3,a3,1320 # 1000d528 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10008e68:	fa9409a3          	sb	s1,-77(s0)
10008e6c:	fca42623          	sw	a0,-52(s0)
10008e70:	fd042823          	sw	a6,-48(s0)
10008e74:	fcd42a23          	sw	a3,-44(s0)
10008e78:	fa440513          	addi	a0,s0,-92
10008e7c:	00000097          	auipc	ra,0x0
10008e80:	cb0080e7          	jalr	-848(ra) # 10008b2c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10008e84:	fd19                	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008e86:	1000d5b7          	lui	a1,0x1000d
10008e8a:	51458593          	addi	a1,a1,1300 # 1000d514 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10008e8e:	fa440513          	addi	a0,s0,-92
10008e92:	4609                	li	a2,2
10008e94:	00000097          	auipc	ra,0x0
10008e98:	c98080e7          	jalr	-872(ra) # 10008b2c <<core::fmt::builders::PadAdapter as core::fmt::Write>::write_str>
10008e9c:	f119                	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008e9e:	00c9a603          	lw	a2,12(s3)
10008ea2:	fb440593          	addi	a1,s0,-76
10008ea6:	854a                	mv	a0,s2
10008ea8:	9602                	jalr	a2
10008eaa:	ee051ce3          	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008eae:	fd442583          	lw	a1,-44(s0)
10008eb2:	fd042503          	lw	a0,-48(s0)
10008eb6:	45d4                	lw	a3,12(a1)
10008eb8:	1000d5b7          	lui	a1,0x1000d
10008ebc:	54858593          	addi	a1,a1,1352 # 1000d548 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
10008ec0:	4609                	li	a2,2
10008ec2:	9682                	jalr	a3
10008ec4:	a8b1                	j	10008f20 <core::fmt::builders::DebugStruct::field+0x1a2>
10008ec6:	1000d5b7          	lui	a1,0x1000d
10008eca:	54358593          	addi	a1,a1,1347 # 1000d543 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.259>
10008ece:	020a2603          	lw	a2,32(s4)
10008ed2:	01ca2503          	lw	a0,28(s4)
10008ed6:	4658                	lw	a4,12(a2)
10008ed8:	0036c613          	xori	a2,a3,3
10008edc:	9702                	jalr	a4
10008ede:	4485                	li	s1,1
10008ee0:	ec0511e3          	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008ee4:	8662                	mv	a2,s8
10008ee6:	85de                	mv	a1,s7
10008ee8:	020a2683          	lw	a3,32(s4)
10008eec:	01ca2503          	lw	a0,28(s4)
10008ef0:	46d4                	lw	a3,12(a3)
10008ef2:	9682                	jalr	a3
10008ef4:	4485                	li	s1,1
10008ef6:	ea0516e3          	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008efa:	020a2583          	lw	a1,32(s4)
10008efe:	01ca2503          	lw	a0,28(s4)
10008f02:	45d4                	lw	a3,12(a1)
10008f04:	1000d5b7          	lui	a1,0x1000d
10008f08:	51458593          	addi	a1,a1,1300 # 1000d514 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.254>
10008f0c:	4609                	li	a2,2
10008f0e:	9682                	jalr	a3
10008f10:	4485                	li	s1,1
10008f12:	e80518e3          	bnez	a0,10008da2 <core::fmt::builders::DebugStruct::field+0x24>
10008f16:	00c9a603          	lw	a2,12(s3)
10008f1a:	854a                	mv	a0,s2
10008f1c:	85d2                	mv	a1,s4
10008f1e:	9602                	jalr	a2
10008f20:	84aa                	mv	s1,a0
10008f22:	b541                	j	10008da2 <core::fmt::builders::DebugStruct::field+0x24>

10008f24 <core::fmt::Write::write_fmt>:
10008f24:	1141                	addi	sp,sp,-16
10008f26:	c606                	sw	ra,12(sp)
10008f28:	c422                	sw	s0,8(sp)
10008f2a:	0800                	addi	s0,sp,16
10008f2c:	862e                	mv	a2,a1
10008f2e:	1000d5b7          	lui	a1,0x1000d
10008f32:	52858593          	addi	a1,a1,1320 # 1000d528 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
10008f36:	40b2                	lw	ra,12(sp)
10008f38:	4422                	lw	s0,8(sp)
10008f3a:	0141                	addi	sp,sp,16
10008f3c:	00000317          	auipc	t1,0x0
10008f40:	02830067          	jr	40(t1) # 10008f64 <core::fmt::write>

10008f44 <<core::fmt::Arguments as core::fmt::Display>::fmt>:
10008f44:	1141                	addi	sp,sp,-16
10008f46:	c606                	sw	ra,12(sp)
10008f48:	c422                	sw	s0,8(sp)
10008f4a:	0800                	addi	s0,sp,16
10008f4c:	4dd0                	lw	a2,28(a1)
10008f4e:	518c                	lw	a1,32(a1)
10008f50:	86aa                	mv	a3,a0
10008f52:	8532                	mv	a0,a2
10008f54:	8636                	mv	a2,a3
10008f56:	40b2                	lw	ra,12(sp)
10008f58:	4422                	lw	s0,8(sp)
10008f5a:	0141                	addi	sp,sp,16
10008f5c:	00000317          	auipc	t1,0x0
10008f60:	00830067          	jr	8(t1) # 10008f64 <core::fmt::write>

10008f64 <core::fmt::write>:
10008f64:	715d                	addi	sp,sp,-80
10008f66:	c686                	sw	ra,76(sp)
10008f68:	c4a2                	sw	s0,72(sp)
10008f6a:	c2a6                	sw	s1,68(sp)
10008f6c:	c0ca                	sw	s2,64(sp)
10008f6e:	de4e                	sw	s3,60(sp)
10008f70:	dc52                	sw	s4,56(sp)
10008f72:	da56                	sw	s5,52(sp)
10008f74:	d85a                	sw	s6,48(sp)
10008f76:	d65e                	sw	s7,44(sp)
10008f78:	d462                	sw	s8,40(sp)
10008f7a:	0880                	addi	s0,sp,80
10008f7c:	89b2                	mv	s3,a2
10008f7e:	02000613          	li	a2,32
10008f82:	0109a483          	lw	s1,16(s3)
10008f86:	fa042a23          	sw	zero,-76(s0)
10008f8a:	fa042e23          	sw	zero,-68(s0)
10008f8e:	fcc42223          	sw	a2,-60(s0)
10008f92:	fc042423          	sw	zero,-56(s0)
10008f96:	460d                	li	a2,3
10008f98:	fcc40623          	sb	a2,-52(s0)
10008f9c:	fca42823          	sw	a0,-48(s0)
10008fa0:	fcb42a23          	sw	a1,-44(s0)
10008fa4:	c8f9                	beqz	s1,1000907a <core::fmt::write+0x116>
10008fa6:	0149aa83          	lw	s5,20(s3)
10008faa:	120a8363          	beqz	s5,100090d0 <core::fmt::write+0x16c>
10008fae:	0009ab83          	lw	s7,0(s3)
10008fb2:	0089aa03          	lw	s4,8(s3)
10008fb6:	fffa8513          	addi	a0,s5,-1
10008fba:	0a96                	slli	s5,s5,0x5
10008fbc:	04c1                	addi	s1,s1,16
10008fbe:	4b09                	li	s6,2
10008fc0:	0516                	slli	a0,a0,0x5
10008fc2:	8115                	srli	a0,a0,0x5
10008fc4:	00150913          	addi	s2,a0,1
10008fc8:	0b91                	addi	s7,s7,4
10008fca:	4c05                	li	s8,1
10008fcc:	000ba603          	lw	a2,0(s7)
10008fd0:	ca19                	beqz	a2,10008fe6 <core::fmt::write+0x82>
10008fd2:	fd442683          	lw	a3,-44(s0)
10008fd6:	fd042503          	lw	a0,-48(s0)
10008fda:	ffcba583          	lw	a1,-4(s7)
10008fde:	46d4                	lw	a3,12(a3)
10008fe0:	9682                	jalr	a3
10008fe2:	10051b63          	bnez	a0,100090f8 <core::fmt::write+0x194>
10008fe6:	00c4c603          	lbu	a2,12(s1)
10008fea:	4094                	lw	a3,0(s1)
10008fec:	4498                	lw	a4,8(s1)
10008fee:	ff84a583          	lw	a1,-8(s1)
10008ff2:	ffc4a503          	lw	a0,-4(s1)
10008ff6:	fcd42223          	sw	a3,-60(s0)
10008ffa:	fce42423          	sw	a4,-56(s0)
10008ffe:	fcc40623          	sb	a2,-52(s0)
10009002:	c18d                	beqz	a1,10009024 <core::fmt::write+0xc0>
10009004:	01859663          	bne	a1,s8,10009010 <core::fmt::write+0xac>
10009008:	050e                	slli	a0,a0,0x3
1000900a:	9552                	add	a0,a0,s4
1000900c:	410c                	lw	a1,0(a0)
1000900e:	c991                	beqz	a1,10009022 <core::fmt::write+0xbe>
10009010:	ff04a603          	lw	a2,-16(s1)
10009014:	fa042a23          	sw	zero,-76(s0)
10009018:	faa42c23          	sw	a0,-72(s0)
1000901c:	01661d63          	bne	a2,s6,10009036 <core::fmt::write+0xd2>
10009020:	a025                	j	10009048 <core::fmt::write+0xe4>
10009022:	4148                	lw	a0,4(a0)
10009024:	4585                	li	a1,1
10009026:	ff04a603          	lw	a2,-16(s1)
1000902a:	fab42a23          	sw	a1,-76(s0)
1000902e:	faa42c23          	sw	a0,-72(s0)
10009032:	01660b63          	beq	a2,s6,10009048 <core::fmt::write+0xe4>
10009036:	ff44a583          	lw	a1,-12(s1)
1000903a:	01861a63          	bne	a2,s8,1000904e <core::fmt::write+0xea>
1000903e:	00359513          	slli	a0,a1,0x3
10009042:	9552                	add	a0,a0,s4
10009044:	410c                	lw	a1,0(a0)
10009046:	c199                	beqz	a1,1000904c <core::fmt::write+0xe8>
10009048:	4601                	li	a2,0
1000904a:	a019                	j	10009050 <core::fmt::write+0xec>
1000904c:	414c                	lw	a1,4(a0)
1000904e:	4605                	li	a2,1
10009050:	40c8                	lw	a0,4(s1)
10009052:	050e                	slli	a0,a0,0x3
10009054:	00aa06b3          	add	a3,s4,a0
10009058:	4288                	lw	a0,0(a3)
1000905a:	42d4                	lw	a3,4(a3)
1000905c:	fac42e23          	sw	a2,-68(s0)
10009060:	fcb42023          	sw	a1,-64(s0)
10009064:	fb440593          	addi	a1,s0,-76
10009068:	9682                	jalr	a3
1000906a:	e559                	bnez	a0,100090f8 <core::fmt::write+0x194>
1000906c:	0ba1                	addi	s7,s7,8
1000906e:	1a81                	addi	s5,s5,-32
10009070:	02048493          	addi	s1,s1,32
10009074:	f40a9ce3          	bnez	s5,10008fcc <core::fmt::write+0x68>
10009078:	a0b9                	j	100090c6 <core::fmt::write+0x162>
1000907a:	00c9a503          	lw	a0,12(s3)
1000907e:	c929                	beqz	a0,100090d0 <core::fmt::write+0x16c>
10009080:	0009aa83          	lw	s5,0(s3)
10009084:	0089a483          	lw	s1,8(s3)
10009088:	00351a13          	slli	s4,a0,0x3
1000908c:	157d                	addi	a0,a0,-1
1000908e:	050e                	slli	a0,a0,0x3
10009090:	810d                	srli	a0,a0,0x3
10009092:	00150913          	addi	s2,a0,1
10009096:	9a26                	add	s4,s4,s1
10009098:	0a91                	addi	s5,s5,4
1000909a:	000aa603          	lw	a2,0(s5)
1000909e:	ca11                	beqz	a2,100090b2 <core::fmt::write+0x14e>
100090a0:	fd442683          	lw	a3,-44(s0)
100090a4:	fd042503          	lw	a0,-48(s0)
100090a8:	ffcaa583          	lw	a1,-4(s5)
100090ac:	46d4                	lw	a3,12(a3)
100090ae:	9682                	jalr	a3
100090b0:	e521                	bnez	a0,100090f8 <core::fmt::write+0x194>
100090b2:	4088                	lw	a0,0(s1)
100090b4:	40d0                	lw	a2,4(s1)
100090b6:	fb440593          	addi	a1,s0,-76
100090ba:	9602                	jalr	a2
100090bc:	ed15                	bnez	a0,100090f8 <core::fmt::write+0x194>
100090be:	04a1                	addi	s1,s1,8
100090c0:	0aa1                	addi	s5,s5,8
100090c2:	fd449ce3          	bne	s1,s4,1000909a <core::fmt::write+0x136>
100090c6:	0049a503          	lw	a0,4(s3)
100090ca:	00a96863          	bltu	s2,a0,100090da <core::fmt::write+0x176>
100090ce:	a03d                	j	100090fc <core::fmt::write+0x198>
100090d0:	4901                	li	s2,0
100090d2:	0049a503          	lw	a0,4(s3)
100090d6:	02a07363          	bgeu	zero,a0,100090fc <core::fmt::write+0x198>
100090da:	0009a583          	lw	a1,0(s3)
100090de:	090e                	slli	s2,s2,0x3
100090e0:	fd042503          	lw	a0,-48(s0)
100090e4:	fd442683          	lw	a3,-44(s0)
100090e8:	992e                	add	s2,s2,a1
100090ea:	00092583          	lw	a1,0(s2)
100090ee:	00492603          	lw	a2,4(s2)
100090f2:	46d4                	lw	a3,12(a3)
100090f4:	9682                	jalr	a3
100090f6:	c119                	beqz	a0,100090fc <core::fmt::write+0x198>
100090f8:	4505                	li	a0,1
100090fa:	a011                	j	100090fe <core::fmt::write+0x19a>
100090fc:	4501                	li	a0,0
100090fe:	40b6                	lw	ra,76(sp)
10009100:	4426                	lw	s0,72(sp)
10009102:	4496                	lw	s1,68(sp)
10009104:	4906                	lw	s2,64(sp)
10009106:	59f2                	lw	s3,60(sp)
10009108:	5a62                	lw	s4,56(sp)
1000910a:	5ad2                	lw	s5,52(sp)
1000910c:	5b42                	lw	s6,48(sp)
1000910e:	5bb2                	lw	s7,44(sp)
10009110:	5c22                	lw	s8,40(sp)
10009112:	6161                	addi	sp,sp,80
10009114:	8082                	ret

10009116 <core::fmt::Formatter::pad_integral>:
10009116:	7139                	addi	sp,sp,-64
10009118:	de06                	sw	ra,60(sp)
1000911a:	dc22                	sw	s0,56(sp)
1000911c:	da26                	sw	s1,52(sp)
1000911e:	d84a                	sw	s2,48(sp)
10009120:	d64e                	sw	s3,44(sp)
10009122:	d452                	sw	s4,40(sp)
10009124:	d256                	sw	s5,36(sp)
10009126:	d05a                	sw	s6,32(sp)
10009128:	ce5e                	sw	s7,28(sp)
1000912a:	cc62                	sw	s8,24(sp)
1000912c:	ca66                	sw	s9,20(sp)
1000912e:	c86a                	sw	s10,16(sp)
10009130:	c66e                	sw	s11,12(sp)
10009132:	0080                	addi	s0,sp,64
10009134:	89be                	mv	s3,a5
10009136:	893a                	mv	s2,a4
10009138:	8a36                	mv	s4,a3
1000913a:	8b32                	mv	s6,a2
1000913c:	c5a9                	beqz	a1,10009186 <core::fmt::Formatter::pad_integral+0x70>
1000913e:	4944                	lw	s1,20(a0)
10009140:	0014fc13          	andi	s8,s1,1
10009144:	00110ab7          	lui	s5,0x110
10009148:	000c0463          	beqz	s8,10009150 <core::fmt::Formatter::pad_integral+0x3a>
1000914c:	02b00a93          	li	s5,43
10009150:	9c4e                	add	s8,s8,s3
10009152:	0044f593          	andi	a1,s1,4
10009156:	c1a1                	beqz	a1,10009196 <core::fmt::Formatter::pad_integral+0x80>
10009158:	45c1                	li	a1,16
1000915a:	04ba7263          	bgeu	s4,a1,1000919e <core::fmt::Formatter::pad_integral+0x88>
1000915e:	4581                	li	a1,0
10009160:	000a0f63          	beqz	s4,1000917e <core::fmt::Formatter::pad_integral+0x68>
10009164:	014b0633          	add	a2,s6,s4
10009168:	86da                	mv	a3,s6
1000916a:	00068703          	lb	a4,0(a3)
1000916e:	0685                	addi	a3,a3,1
10009170:	fc072713          	slti	a4,a4,-64
10009174:	00174713          	xori	a4,a4,1
10009178:	95ba                	add	a1,a1,a4
1000917a:	fec698e3          	bne	a3,a2,1000916a <core::fmt::Formatter::pad_integral+0x54>
1000917e:	9c2e                	add	s8,s8,a1
10009180:	410c                	lw	a1,0(a0)
10009182:	e99d                	bnez	a1,100091b8 <core::fmt::Formatter::pad_integral+0xa2>
10009184:	a8b9                	j	100091e2 <core::fmt::Formatter::pad_integral+0xcc>
10009186:	4944                	lw	s1,20(a0)
10009188:	00198c13          	addi	s8,s3,1
1000918c:	02d00a93          	li	s5,45
10009190:	0044f593          	andi	a1,s1,4
10009194:	f1f1                	bnez	a1,10009158 <core::fmt::Formatter::pad_integral+0x42>
10009196:	4b01                	li	s6,0
10009198:	410c                	lw	a1,0(a0)
1000919a:	c5a1                	beqz	a1,100091e2 <core::fmt::Formatter::pad_integral+0xcc>
1000919c:	a831                	j	100091b8 <core::fmt::Formatter::pad_integral+0xa2>
1000919e:	8baa                	mv	s7,a0
100091a0:	855a                	mv	a0,s6
100091a2:	85d2                	mv	a1,s4
100091a4:	00001097          	auipc	ra,0x1
100091a8:	c6c080e7          	jalr	-916(ra) # 10009e10 <core::str::count::do_count_chars>
100091ac:	85aa                	mv	a1,a0
100091ae:	855e                	mv	a0,s7
100091b0:	9c2e                	add	s8,s8,a1
100091b2:	000ba583          	lw	a1,0(s7)
100091b6:	c595                	beqz	a1,100091e2 <core::fmt::Formatter::pad_integral+0xcc>
100091b8:	00452c83          	lw	s9,4(a0)
100091bc:	039c7363          	bgeu	s8,s9,100091e2 <core::fmt::Formatter::pad_integral+0xcc>
100091c0:	88a1                	andi	s1,s1,8
100091c2:	e0c1                	bnez	s1,10009242 <core::fmt::Formatter::pad_integral+0x12c>
100091c4:	01854583          	lbu	a1,24(a0)
100091c8:	460d                	li	a2,3
100091ca:	00c59363          	bne	a1,a2,100091d0 <core::fmt::Formatter::pad_integral+0xba>
100091ce:	4585                	li	a1,1
100091d0:	418c8cb3          	sub	s9,s9,s8
100091d4:	c5e1                	beqz	a1,1000929c <core::fmt::Formatter::pad_integral+0x186>
100091d6:	4605                	li	a2,1
100091d8:	0ac59d63          	bne	a1,a2,10009292 <core::fmt::Formatter::pad_integral+0x17c>
100091dc:	85e6                	mv	a1,s9
100091de:	4c81                	li	s9,0
100091e0:	a875                	j	1000929c <core::fmt::Formatter::pad_integral+0x186>
100091e2:	01c52b83          	lw	s7,28(a0)
100091e6:	5104                	lw	s1,32(a0)
100091e8:	855e                	mv	a0,s7
100091ea:	85a6                	mv	a1,s1
100091ec:	8656                	mv	a2,s5
100091ee:	86da                	mv	a3,s6
100091f0:	8752                	mv	a4,s4
100091f2:	00000097          	auipc	ra,0x0
100091f6:	144080e7          	jalr	324(ra) # 10009336 <core::fmt::Formatter::pad_integral::write_prefix>
100091fa:	c10d                	beqz	a0,1000921c <core::fmt::Formatter::pad_integral+0x106>
100091fc:	4505                	li	a0,1
100091fe:	50f2                	lw	ra,60(sp)
10009200:	5462                	lw	s0,56(sp)
10009202:	54d2                	lw	s1,52(sp)
10009204:	5942                	lw	s2,48(sp)
10009206:	59b2                	lw	s3,44(sp)
10009208:	5a22                	lw	s4,40(sp)
1000920a:	5a92                	lw	s5,36(sp)
1000920c:	5b02                	lw	s6,32(sp)
1000920e:	4bf2                	lw	s7,28(sp)
10009210:	4c62                	lw	s8,24(sp)
10009212:	4cd2                	lw	s9,20(sp)
10009214:	4d42                	lw	s10,16(sp)
10009216:	4db2                	lw	s11,12(sp)
10009218:	6121                	addi	sp,sp,64
1000921a:	8082                	ret
1000921c:	44dc                	lw	a5,12(s1)
1000921e:	855e                	mv	a0,s7
10009220:	85ca                	mv	a1,s2
10009222:	864e                	mv	a2,s3
10009224:	50f2                	lw	ra,60(sp)
10009226:	5462                	lw	s0,56(sp)
10009228:	54d2                	lw	s1,52(sp)
1000922a:	5942                	lw	s2,48(sp)
1000922c:	59b2                	lw	s3,44(sp)
1000922e:	5a22                	lw	s4,40(sp)
10009230:	5a92                	lw	s5,36(sp)
10009232:	5b02                	lw	s6,32(sp)
10009234:	4bf2                	lw	s7,28(sp)
10009236:	4c62                	lw	s8,24(sp)
10009238:	4cd2                	lw	s9,20(sp)
1000923a:	4d42                	lw	s10,16(sp)
1000923c:	4db2                	lw	s11,12(sp)
1000923e:	6121                	addi	sp,sp,64
10009240:	8782                	jr	a5
10009242:	03000593          	li	a1,48
10009246:	4904                	lw	s1,16(a0)
10009248:	01854603          	lbu	a2,24(a0)
1000924c:	fcc42423          	sw	a2,-56(s0)
10009250:	01c52b83          	lw	s7,28(a0)
10009254:	02052d03          	lw	s10,32(a0)
10009258:	4605                	li	a2,1
1000925a:	c90c                	sw	a1,16(a0)
1000925c:	8daa                	mv	s11,a0
1000925e:	00c50c23          	sb	a2,24(a0)
10009262:	855e                	mv	a0,s7
10009264:	85ea                	mv	a1,s10
10009266:	8656                	mv	a2,s5
10009268:	86da                	mv	a3,s6
1000926a:	8752                	mv	a4,s4
1000926c:	00000097          	auipc	ra,0x0
10009270:	0ca080e7          	jalr	202(ra) # 10009336 <core::fmt::Formatter::pad_integral::write_prefix>
10009274:	f541                	bnez	a0,100091fc <core::fmt::Formatter::pad_integral+0xe6>
10009276:	8a26                	mv	s4,s1
10009278:	418c84b3          	sub	s1,s9,s8
1000927c:	0485                	addi	s1,s1,1
1000927e:	14fd                	addi	s1,s1,-1
10009280:	c4d1                	beqz	s1,1000930c <core::fmt::Formatter::pad_integral+0x1f6>
10009282:	010d2603          	lw	a2,16(s10)
10009286:	03000593          	li	a1,48
1000928a:	855e                	mv	a0,s7
1000928c:	9602                	jalr	a2
1000928e:	d965                	beqz	a0,1000927e <core::fmt::Formatter::pad_integral+0x168>
10009290:	b7b5                	j	100091fc <core::fmt::Formatter::pad_integral+0xe6>
10009292:	001cd593          	srli	a1,s9,0x1
10009296:	0c85                	addi	s9,s9,1
10009298:	001cdc93          	srli	s9,s9,0x1
1000929c:	01052b83          	lw	s7,16(a0)
100092a0:	01c52c03          	lw	s8,28(a0)
100092a4:	02052d03          	lw	s10,32(a0)
100092a8:	00158493          	addi	s1,a1,1
100092ac:	14fd                	addi	s1,s1,-1
100092ae:	c881                	beqz	s1,100092be <core::fmt::Formatter::pad_integral+0x1a8>
100092b0:	010d2603          	lw	a2,16(s10)
100092b4:	8562                	mv	a0,s8
100092b6:	85de                	mv	a1,s7
100092b8:	9602                	jalr	a2
100092ba:	d96d                	beqz	a0,100092ac <core::fmt::Formatter::pad_integral+0x196>
100092bc:	b781                	j	100091fc <core::fmt::Formatter::pad_integral+0xe6>
100092be:	8562                	mv	a0,s8
100092c0:	85ea                	mv	a1,s10
100092c2:	8656                	mv	a2,s5
100092c4:	86da                	mv	a3,s6
100092c6:	8752                	mv	a4,s4
100092c8:	00000097          	auipc	ra,0x0
100092cc:	06e080e7          	jalr	110(ra) # 10009336 <core::fmt::Formatter::pad_integral::write_prefix>
100092d0:	85aa                	mv	a1,a0
100092d2:	4505                	li	a0,1
100092d4:	f58d                	bnez	a1,100091fe <core::fmt::Formatter::pad_integral+0xe8>
100092d6:	00cd2683          	lw	a3,12(s10)
100092da:	8562                	mv	a0,s8
100092dc:	85ca                	mv	a1,s2
100092de:	864e                	mv	a2,s3
100092e0:	9682                	jalr	a3
100092e2:	85aa                	mv	a1,a0
100092e4:	4505                	li	a0,1
100092e6:	fd81                	bnez	a1,100091fe <core::fmt::Formatter::pad_integral+0xe8>
100092e8:	41900933          	neg	s2,s9
100092ec:	59fd                	li	s3,-1
100092ee:	54fd                	li	s1,-1
100092f0:	00990533          	add	a0,s2,s1
100092f4:	03350e63          	beq	a0,s3,10009330 <core::fmt::Formatter::pad_integral+0x21a>
100092f8:	010d2603          	lw	a2,16(s10)
100092fc:	8562                	mv	a0,s8
100092fe:	85de                	mv	a1,s7
10009300:	9602                	jalr	a2
10009302:	0485                	addi	s1,s1,1
10009304:	d575                	beqz	a0,100092f0 <core::fmt::Formatter::pad_integral+0x1da>
10009306:	0194b533          	sltu	a0,s1,s9
1000930a:	bdd5                	j	100091fe <core::fmt::Formatter::pad_integral+0xe8>
1000930c:	00cd2683          	lw	a3,12(s10)
10009310:	855e                	mv	a0,s7
10009312:	85ca                	mv	a1,s2
10009314:	864e                	mv	a2,s3
10009316:	9682                	jalr	a3
10009318:	85aa                	mv	a1,a0
1000931a:	4505                	li	a0,1
1000931c:	ee0591e3          	bnez	a1,100091fe <core::fmt::Formatter::pad_integral+0xe8>
10009320:	4501                	li	a0,0
10009322:	014da823          	sw	s4,16(s11)
10009326:	fc842583          	lw	a1,-56(s0)
1000932a:	00bd8c23          	sb	a1,24(s11)
1000932e:	bdc1                	j	100091fe <core::fmt::Formatter::pad_integral+0xe8>
10009330:	019cb533          	sltu	a0,s9,s9
10009334:	b5e9                	j	100091fe <core::fmt::Formatter::pad_integral+0xe8>

10009336 <core::fmt::Formatter::pad_integral::write_prefix>:
10009336:	1101                	addi	sp,sp,-32
10009338:	ce06                	sw	ra,28(sp)
1000933a:	cc22                	sw	s0,24(sp)
1000933c:	ca26                	sw	s1,20(sp)
1000933e:	c84a                	sw	s2,16(sp)
10009340:	c64e                	sw	s3,12(sp)
10009342:	c452                	sw	s4,8(sp)
10009344:	1000                	addi	s0,sp,32
10009346:	893a                	mv	s2,a4
10009348:	8a36                	mv	s4,a3
1000934a:	89ae                	mv	s3,a1
1000934c:	001105b7          	lui	a1,0x110
10009350:	00b60c63          	beq	a2,a1,10009368 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10009354:	0109a683          	lw	a3,16(s3)
10009358:	84aa                	mv	s1,a0
1000935a:	85b2                	mv	a1,a2
1000935c:	9682                	jalr	a3
1000935e:	85aa                	mv	a1,a0
10009360:	8526                	mv	a0,s1
10009362:	c199                	beqz	a1,10009368 <core::fmt::Formatter::pad_integral::write_prefix+0x32>
10009364:	4505                	li	a0,1
10009366:	a005                	j	10009386 <core::fmt::Formatter::pad_integral::write_prefix+0x50>
10009368:	000a0e63          	beqz	s4,10009384 <core::fmt::Formatter::pad_integral::write_prefix+0x4e>
1000936c:	00c9a783          	lw	a5,12(s3)
10009370:	85d2                	mv	a1,s4
10009372:	864a                	mv	a2,s2
10009374:	40f2                	lw	ra,28(sp)
10009376:	4462                	lw	s0,24(sp)
10009378:	44d2                	lw	s1,20(sp)
1000937a:	4942                	lw	s2,16(sp)
1000937c:	49b2                	lw	s3,12(sp)
1000937e:	4a22                	lw	s4,8(sp)
10009380:	6105                	addi	sp,sp,32
10009382:	8782                	jr	a5
10009384:	4501                	li	a0,0
10009386:	40f2                	lw	ra,28(sp)
10009388:	4462                	lw	s0,24(sp)
1000938a:	44d2                	lw	s1,20(sp)
1000938c:	4942                	lw	s2,16(sp)
1000938e:	49b2                	lw	s3,12(sp)
10009390:	4a22                	lw	s4,8(sp)
10009392:	6105                	addi	sp,sp,32
10009394:	8082                	ret

10009396 <core::fmt::Formatter::pad>:
10009396:	7179                	addi	sp,sp,-48
10009398:	d606                	sw	ra,44(sp)
1000939a:	d422                	sw	s0,40(sp)
1000939c:	d226                	sw	s1,36(sp)
1000939e:	d04a                	sw	s2,32(sp)
100093a0:	ce4e                	sw	s3,28(sp)
100093a2:	cc52                	sw	s4,24(sp)
100093a4:	ca56                	sw	s5,20(sp)
100093a6:	c85a                	sw	s6,16(sp)
100093a8:	c65e                	sw	s7,12(sp)
100093aa:	1800                	addi	s0,sp,48
100093ac:	8bb2                	mv	s7,a2
100093ae:	00052983          	lw	s3,0(a0)
100093b2:	4510                	lw	a2,8(a0)
100093b4:	00c9e6b3          	or	a3,s3,a2
100093b8:	892e                	mv	s2,a1
100093ba:	cae1                	beqz	a3,1000948a <core::fmt::Formatter::pad+0xf4>
100093bc:	8a05                	andi	a2,a2,1
100093be:	ca39                	beqz	a2,10009414 <core::fmt::Formatter::pad+0x7e>
100093c0:	454c                	lw	a1,12(a0)
100093c2:	c9d9                	beqz	a1,10009458 <core::fmt::Formatter::pad+0xc2>
100093c4:	017906b3          	add	a3,s2,s7
100093c8:	0e000893          	li	a7,224
100093cc:	0f000813          	li	a6,240
100093d0:	862e                	mv	a2,a1
100093d2:	87ca                	mv	a5,s2
100093d4:	4b81                	li	s7,0
100093d6:	a811                	j	100093ea <core::fmt::Formatter::pad+0x54>
100093d8:	00178713          	addi	a4,a5,1
100093dc:	417787b3          	sub	a5,a5,s7
100093e0:	167d                	addi	a2,a2,-1
100093e2:	40f70bb3          	sub	s7,a4,a5
100093e6:	87ba                	mv	a5,a4
100093e8:	ca35                	beqz	a2,1000945c <core::fmt::Formatter::pad+0xc6>
100093ea:	06d78963          	beq	a5,a3,1000945c <core::fmt::Formatter::pad+0xc6>
100093ee:	00078703          	lb	a4,0(a5)
100093f2:	fe0753e3          	bgez	a4,100093d8 <core::fmt::Formatter::pad+0x42>
100093f6:	0ff77713          	zext.b	a4,a4
100093fa:	01176763          	bltu	a4,a7,10009408 <core::fmt::Formatter::pad+0x72>
100093fe:	01076863          	bltu	a4,a6,1000940e <core::fmt::Formatter::pad+0x78>
10009402:	00478713          	addi	a4,a5,4
10009406:	bfd9                	j	100093dc <core::fmt::Formatter::pad+0x46>
10009408:	00278713          	addi	a4,a5,2
1000940c:	bfc1                	j	100093dc <core::fmt::Formatter::pad+0x46>
1000940e:	00378713          	addi	a4,a5,3
10009412:	b7e9                	j	100093dc <core::fmt::Formatter::pad+0x46>
10009414:	45c1                	li	a1,16
10009416:	02bbf563          	bgeu	s7,a1,10009440 <core::fmt::Formatter::pad+0xaa>
1000941a:	4581                	li	a1,0
1000941c:	000b8f63          	beqz	s7,1000943a <core::fmt::Formatter::pad+0xa4>
10009420:	01790633          	add	a2,s2,s7
10009424:	86ca                	mv	a3,s2
10009426:	00068703          	lb	a4,0(a3)
1000942a:	0685                	addi	a3,a3,1
1000942c:	fc072713          	slti	a4,a4,-64
10009430:	00174713          	xori	a4,a4,1
10009434:	95ba                	add	a1,a1,a4
10009436:	fec698e3          	bne	a3,a2,10009426 <core::fmt::Formatter::pad+0x90>
1000943a:	02099463          	bnez	s3,10009462 <core::fmt::Formatter::pad+0xcc>
1000943e:	a0b1                	j	1000948a <core::fmt::Formatter::pad+0xf4>
10009440:	84aa                	mv	s1,a0
10009442:	854a                	mv	a0,s2
10009444:	85de                	mv	a1,s7
10009446:	00001097          	auipc	ra,0x1
1000944a:	9ca080e7          	jalr	-1590(ra) # 10009e10 <core::str::count::do_count_chars>
1000944e:	85aa                	mv	a1,a0
10009450:	8526                	mv	a0,s1
10009452:	00099863          	bnez	s3,10009462 <core::fmt::Formatter::pad+0xcc>
10009456:	a815                	j	1000948a <core::fmt::Formatter::pad+0xf4>
10009458:	4b81                	li	s7,0
1000945a:	4601                	li	a2,0
1000945c:	8d91                	sub	a1,a1,a2
1000945e:	02098663          	beqz	s3,1000948a <core::fmt::Formatter::pad+0xf4>
10009462:	4154                	lw	a3,4(a0)
10009464:	02d5f363          	bgeu	a1,a3,1000948a <core::fmt::Formatter::pad+0xf4>
10009468:	01854603          	lbu	a2,24(a0)
1000946c:	ffd60713          	addi	a4,a2,-3
10009470:	00173713          	seqz	a4,a4
10009474:	177d                	addi	a4,a4,-1
10009476:	8e79                	and	a2,a2,a4
10009478:	40b68ab3          	sub	s5,a3,a1
1000947c:	ce05                	beqz	a2,100094b4 <core::fmt::Formatter::pad+0x11e>
1000947e:	4585                	li	a1,1
10009480:	02b61563          	bne	a2,a1,100094aa <core::fmt::Formatter::pad+0x114>
10009484:	8656                	mv	a2,s5
10009486:	4a81                	li	s5,0
10009488:	a035                	j	100094b4 <core::fmt::Formatter::pad+0x11e>
1000948a:	510c                	lw	a1,32(a0)
1000948c:	4d48                	lw	a0,28(a0)
1000948e:	45dc                	lw	a5,12(a1)
10009490:	85ca                	mv	a1,s2
10009492:	865e                	mv	a2,s7
10009494:	50b2                	lw	ra,44(sp)
10009496:	5422                	lw	s0,40(sp)
10009498:	5492                	lw	s1,36(sp)
1000949a:	5902                	lw	s2,32(sp)
1000949c:	49f2                	lw	s3,28(sp)
1000949e:	4a62                	lw	s4,24(sp)
100094a0:	4ad2                	lw	s5,20(sp)
100094a2:	4b42                	lw	s6,16(sp)
100094a4:	4bb2                	lw	s7,12(sp)
100094a6:	6145                	addi	sp,sp,48
100094a8:	8782                	jr	a5
100094aa:	001ad613          	srli	a2,s5,0x1
100094ae:	0a85                	addi	s5,s5,1 # 110001 <.Lline_table_start0+0xc7800>
100094b0:	001ada93          	srli	s5,s5,0x1
100094b4:	01052983          	lw	s3,16(a0)
100094b8:	01c52a03          	lw	s4,28(a0)
100094bc:	02052b03          	lw	s6,32(a0)
100094c0:	00160493          	addi	s1,a2,1
100094c4:	14fd                	addi	s1,s1,-1
100094c6:	c881                	beqz	s1,100094d6 <core::fmt::Formatter::pad+0x140>
100094c8:	010b2603          	lw	a2,16(s6)
100094cc:	8552                	mv	a0,s4
100094ce:	85ce                	mv	a1,s3
100094d0:	9602                	jalr	a2
100094d2:	d96d                	beqz	a0,100094c4 <core::fmt::Formatter::pad+0x12e>
100094d4:	a801                	j	100094e4 <core::fmt::Formatter::pad+0x14e>
100094d6:	00cb2683          	lw	a3,12(s6)
100094da:	8552                	mv	a0,s4
100094dc:	85ca                	mv	a1,s2
100094de:	865e                	mv	a2,s7
100094e0:	9682                	jalr	a3
100094e2:	c119                	beqz	a0,100094e8 <core::fmt::Formatter::pad+0x152>
100094e4:	4505                	li	a0,1
100094e6:	a025                	j	1000950e <core::fmt::Formatter::pad+0x178>
100094e8:	41500933          	neg	s2,s5
100094ec:	5bfd                	li	s7,-1
100094ee:	54fd                	li	s1,-1
100094f0:	00990533          	add	a0,s2,s1
100094f4:	01750a63          	beq	a0,s7,10009508 <core::fmt::Formatter::pad+0x172>
100094f8:	010b2603          	lw	a2,16(s6)
100094fc:	8552                	mv	a0,s4
100094fe:	85ce                	mv	a1,s3
10009500:	9602                	jalr	a2
10009502:	0485                	addi	s1,s1,1
10009504:	d575                	beqz	a0,100094f0 <core::fmt::Formatter::pad+0x15a>
10009506:	a011                	j	1000950a <core::fmt::Formatter::pad+0x174>
10009508:	84d6                	mv	s1,s5
1000950a:	0154b533          	sltu	a0,s1,s5
1000950e:	50b2                	lw	ra,44(sp)
10009510:	5422                	lw	s0,40(sp)
10009512:	5492                	lw	s1,36(sp)
10009514:	5902                	lw	s2,32(sp)
10009516:	49f2                	lw	s3,28(sp)
10009518:	4a62                	lw	s4,24(sp)
1000951a:	4ad2                	lw	s5,20(sp)
1000951c:	4b42                	lw	s6,16(sp)
1000951e:	4bb2                	lw	s7,12(sp)
10009520:	6145                	addi	sp,sp,48
10009522:	8082                	ret

10009524 <core::fmt::Formatter::write_str>:
10009524:	1141                	addi	sp,sp,-16
10009526:	c606                	sw	ra,12(sp)
10009528:	c422                	sw	s0,8(sp)
1000952a:	0800                	addi	s0,sp,16
1000952c:	5114                	lw	a3,32(a0)
1000952e:	4d48                	lw	a0,28(a0)
10009530:	46dc                	lw	a5,12(a3)
10009532:	40b2                	lw	ra,12(sp)
10009534:	4422                	lw	s0,8(sp)
10009536:	0141                	addi	sp,sp,16
10009538:	8782                	jr	a5

1000953a <core::fmt::Formatter::debug_struct_field2_finish>:
1000953a:	7139                	addi	sp,sp,-64
1000953c:	de06                	sw	ra,60(sp)
1000953e:	dc22                	sw	s0,56(sp)
10009540:	da26                	sw	s1,52(sp)
10009542:	d84a                	sw	s2,48(sp)
10009544:	d64e                	sw	s3,44(sp)
10009546:	d452                	sw	s4,40(sp)
10009548:	d256                	sw	s5,36(sp)
1000954a:	d05a                	sw	s6,32(sp)
1000954c:	ce5e                	sw	s7,28(sp)
1000954e:	cc62                	sw	s8,24(sp)
10009550:	ca66                	sw	s9,20(sp)
10009552:	0080                	addi	s0,sp,64
10009554:	8946                	mv	s2,a7
10009556:	89c2                	mv	s3,a6
10009558:	8a3e                	mv	s4,a5
1000955a:	8aba                	mv	s5,a4
1000955c:	8b36                	mv	s6,a3
1000955e:	84aa                	mv	s1,a0
10009560:	4d48                	lw	a0,28(a0)
10009562:	5094                	lw	a3,32(s1)
10009564:	00042b83          	lw	s7,0(s0)
10009568:	00442c03          	lw	s8,4(s0)
1000956c:	00842c83          	lw	s9,8(s0)
10009570:	46d4                	lw	a3,12(a3)
10009572:	9682                	jalr	a3
10009574:	fc942623          	sw	s1,-52(s0)
10009578:	fca40823          	sb	a0,-48(s0)
1000957c:	fc0408a3          	sb	zero,-47(s0)
10009580:	fcc40513          	addi	a0,s0,-52
10009584:	85da                	mv	a1,s6
10009586:	8656                	mv	a2,s5
10009588:	86d2                	mv	a3,s4
1000958a:	874e                	mv	a4,s3
1000958c:	fffff097          	auipc	ra,0xfffff
10009590:	7f2080e7          	jalr	2034(ra) # 10008d7e <core::fmt::builders::DebugStruct::field>
10009594:	fcc40513          	addi	a0,s0,-52
10009598:	85ca                	mv	a1,s2
1000959a:	865e                	mv	a2,s7
1000959c:	86e2                	mv	a3,s8
1000959e:	8766                	mv	a4,s9
100095a0:	fffff097          	auipc	ra,0xfffff
100095a4:	7de080e7          	jalr	2014(ra) # 10008d7e <core::fmt::builders::DebugStruct::field>
100095a8:	fd044583          	lbu	a1,-48(s0)
100095ac:	fd144603          	lbu	a2,-47(s0)
100095b0:	00b66533          	or	a0,a2,a1
100095b4:	ca1d                	beqz	a2,100095ea <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100095b6:	8985                	andi	a1,a1,1
100095b8:	e98d                	bnez	a1,100095ea <core::fmt::Formatter::debug_struct_field2_finish+0xb0>
100095ba:	fcc42503          	lw	a0,-52(s0)
100095be:	01454583          	lbu	a1,20(a0)
100095c2:	8991                	andi	a1,a1,4
100095c4:	e991                	bnez	a1,100095d8 <core::fmt::Formatter::debug_struct_field2_finish+0x9e>
100095c6:	510c                	lw	a1,32(a0)
100095c8:	4d48                	lw	a0,28(a0)
100095ca:	45d4                	lw	a3,12(a1)
100095cc:	1000d5b7          	lui	a1,0x1000d
100095d0:	54b58593          	addi	a1,a1,1355 # 1000d54b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100095d4:	4609                	li	a2,2
100095d6:	a809                	j	100095e8 <core::fmt::Formatter::debug_struct_field2_finish+0xae>
100095d8:	510c                	lw	a1,32(a0)
100095da:	4d48                	lw	a0,28(a0)
100095dc:	45d4                	lw	a3,12(a1)
100095de:	1000d5b7          	lui	a1,0x1000d
100095e2:	54a58593          	addi	a1,a1,1354 # 1000d54a <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100095e6:	4605                	li	a2,1
100095e8:	9682                	jalr	a3
100095ea:	8905                	andi	a0,a0,1
100095ec:	50f2                	lw	ra,60(sp)
100095ee:	5462                	lw	s0,56(sp)
100095f0:	54d2                	lw	s1,52(sp)
100095f2:	5942                	lw	s2,48(sp)
100095f4:	59b2                	lw	s3,44(sp)
100095f6:	5a22                	lw	s4,40(sp)
100095f8:	5a92                	lw	s5,36(sp)
100095fa:	5b02                	lw	s6,32(sp)
100095fc:	4bf2                	lw	s7,28(sp)
100095fe:	4c62                	lw	s8,24(sp)
10009600:	4cd2                	lw	s9,20(sp)
10009602:	6121                	addi	sp,sp,64
10009604:	8082                	ret

10009606 <core::fmt::Formatter::debug_struct_field3_finish>:
10009606:	715d                	addi	sp,sp,-80
10009608:	c686                	sw	ra,76(sp)
1000960a:	c4a2                	sw	s0,72(sp)
1000960c:	c2a6                	sw	s1,68(sp)
1000960e:	c0ca                	sw	s2,64(sp)
10009610:	de4e                	sw	s3,60(sp)
10009612:	dc52                	sw	s4,56(sp)
10009614:	da56                	sw	s5,52(sp)
10009616:	d85a                	sw	s6,48(sp)
10009618:	d65e                	sw	s7,44(sp)
1000961a:	d462                	sw	s8,40(sp)
1000961c:	d266                	sw	s9,36(sp)
1000961e:	d06a                	sw	s10,32(sp)
10009620:	ce6e                	sw	s11,28(sp)
10009622:	0880                	addi	s0,sp,80
10009624:	fd142023          	sw	a7,-64(s0)
10009628:	89c2                	mv	s3,a6
1000962a:	8a3e                	mv	s4,a5
1000962c:	8aba                	mv	s5,a4
1000962e:	8b36                	mv	s6,a3
10009630:	84aa                	mv	s1,a0
10009632:	4448                	lw	a0,12(s0)
10009634:	faa42e23          	sw	a0,-68(s0)
10009638:	01042c03          	lw	s8,16(s0)
1000963c:	01442c83          	lw	s9,20(s0)
10009640:	01842d03          	lw	s10,24(s0)
10009644:	4cc8                	lw	a0,28(s1)
10009646:	5094                	lw	a3,32(s1)
10009648:	00042d83          	lw	s11,0(s0)
1000964c:	00442903          	lw	s2,4(s0)
10009650:	00842b83          	lw	s7,8(s0)
10009654:	46d4                	lw	a3,12(a3)
10009656:	9682                	jalr	a3
10009658:	fc942223          	sw	s1,-60(s0)
1000965c:	fca40423          	sb	a0,-56(s0)
10009660:	fc0404a3          	sb	zero,-55(s0)
10009664:	fc440513          	addi	a0,s0,-60
10009668:	85da                	mv	a1,s6
1000966a:	8656                	mv	a2,s5
1000966c:	86d2                	mv	a3,s4
1000966e:	874e                	mv	a4,s3
10009670:	fffff097          	auipc	ra,0xfffff
10009674:	70e080e7          	jalr	1806(ra) # 10008d7e <core::fmt::builders::DebugStruct::field>
10009678:	fc440513          	addi	a0,s0,-60
1000967c:	fc042583          	lw	a1,-64(s0)
10009680:	866e                	mv	a2,s11
10009682:	86ca                	mv	a3,s2
10009684:	875e                	mv	a4,s7
10009686:	fffff097          	auipc	ra,0xfffff
1000968a:	6f8080e7          	jalr	1784(ra) # 10008d7e <core::fmt::builders::DebugStruct::field>
1000968e:	fc440513          	addi	a0,s0,-60
10009692:	fbc42583          	lw	a1,-68(s0)
10009696:	8662                	mv	a2,s8
10009698:	86e6                	mv	a3,s9
1000969a:	876a                	mv	a4,s10
1000969c:	fffff097          	auipc	ra,0xfffff
100096a0:	6e2080e7          	jalr	1762(ra) # 10008d7e <core::fmt::builders::DebugStruct::field>
100096a4:	fc844583          	lbu	a1,-56(s0)
100096a8:	fc944603          	lbu	a2,-55(s0)
100096ac:	00b66533          	or	a0,a2,a1
100096b0:	ca1d                	beqz	a2,100096e6 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100096b2:	8985                	andi	a1,a1,1
100096b4:	e98d                	bnez	a1,100096e6 <core::fmt::Formatter::debug_struct_field3_finish+0xe0>
100096b6:	fc442503          	lw	a0,-60(s0)
100096ba:	01454583          	lbu	a1,20(a0)
100096be:	8991                	andi	a1,a1,4
100096c0:	e991                	bnez	a1,100096d4 <core::fmt::Formatter::debug_struct_field3_finish+0xce>
100096c2:	510c                	lw	a1,32(a0)
100096c4:	4d48                	lw	a0,28(a0)
100096c6:	45d4                	lw	a3,12(a1)
100096c8:	1000d5b7          	lui	a1,0x1000d
100096cc:	54b58593          	addi	a1,a1,1355 # 1000d54b <.Lanon.1b4e28b1059549e46edceb9a00cf0822.266>
100096d0:	4609                	li	a2,2
100096d2:	a809                	j	100096e4 <core::fmt::Formatter::debug_struct_field3_finish+0xde>
100096d4:	510c                	lw	a1,32(a0)
100096d6:	4d48                	lw	a0,28(a0)
100096d8:	45d4                	lw	a3,12(a1)
100096da:	1000d5b7          	lui	a1,0x1000d
100096de:	54a58593          	addi	a1,a1,1354 # 1000d54a <.Lanon.1b4e28b1059549e46edceb9a00cf0822.265>
100096e2:	4605                	li	a2,1
100096e4:	9682                	jalr	a3
100096e6:	8905                	andi	a0,a0,1
100096e8:	40b6                	lw	ra,76(sp)
100096ea:	4426                	lw	s0,72(sp)
100096ec:	4496                	lw	s1,68(sp)
100096ee:	4906                	lw	s2,64(sp)
100096f0:	59f2                	lw	s3,60(sp)
100096f2:	5a62                	lw	s4,56(sp)
100096f4:	5ad2                	lw	s5,52(sp)
100096f6:	5b42                	lw	s6,48(sp)
100096f8:	5bb2                	lw	s7,44(sp)
100096fa:	5c22                	lw	s8,40(sp)
100096fc:	5c92                	lw	s9,36(sp)
100096fe:	5d02                	lw	s10,32(sp)
10009700:	4df2                	lw	s11,28(sp)
10009702:	6161                	addi	sp,sp,80
10009704:	8082                	ret

10009706 <core::fmt::Formatter::debug_tuple_field1_finish>:
10009706:	711d                	addi	sp,sp,-96
10009708:	ce86                	sw	ra,92(sp)
1000970a:	cca2                	sw	s0,88(sp)
1000970c:	caa6                	sw	s1,84(sp)
1000970e:	c8ca                	sw	s2,80(sp)
10009710:	c6ce                	sw	s3,76(sp)
10009712:	c4d2                	sw	s4,72(sp)
10009714:	c2d6                	sw	s5,68(sp)
10009716:	c0da                	sw	s6,64(sp)
10009718:	de5e                	sw	s7,60(sp)
1000971a:	dc62                	sw	s8,56(sp)
1000971c:	1080                	addi	s0,sp,96
1000971e:	8aba                	mv	s5,a4
10009720:	8a36                	mv	s4,a3
10009722:	8932                	mv	s2,a2
10009724:	8b2a                	mv	s6,a0
10009726:	02052b83          	lw	s7,32(a0)
1000972a:	01c52c03          	lw	s8,28(a0)
1000972e:	00cba483          	lw	s1,12(s7)
10009732:	8562                	mv	a0,s8
10009734:	9482                	jalr	s1
10009736:	4985                	li	s3,1
10009738:	cd11                	beqz	a0,10009754 <core::fmt::Formatter::debug_tuple_field1_finish+0x4e>
1000973a:	854e                	mv	a0,s3
1000973c:	40f6                	lw	ra,92(sp)
1000973e:	4466                	lw	s0,88(sp)
10009740:	44d6                	lw	s1,84(sp)
10009742:	4946                	lw	s2,80(sp)
10009744:	49b6                	lw	s3,76(sp)
10009746:	4a26                	lw	s4,72(sp)
10009748:	4a96                	lw	s5,68(sp)
1000974a:	4b06                	lw	s6,64(sp)
1000974c:	5bf2                	lw	s7,60(sp)
1000974e:	5c62                	lw	s8,56(sp)
10009750:	6125                	addi	sp,sp,96
10009752:	8082                	ret
10009754:	014b4503          	lbu	a0,20(s6)
10009758:	8911                	andi	a0,a0,4
1000975a:	e10d                	bnez	a0,1000977c <core::fmt::Formatter::debug_tuple_field1_finish+0x76>
1000975c:	1000d5b7          	lui	a1,0x1000d
10009760:	54d58593          	addi	a1,a1,1357 # 1000d54d <.Lanon.1b4e28b1059549e46edceb9a00cf0822.267>
10009764:	4605                	li	a2,1
10009766:	4985                	li	s3,1
10009768:	8562                	mv	a0,s8
1000976a:	9482                	jalr	s1
1000976c:	f579                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000976e:	00caa603          	lw	a2,12(s5)
10009772:	8552                	mv	a0,s4
10009774:	85da                	mv	a1,s6
10009776:	9602                	jalr	a2
10009778:	f169                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000977a:	a869                	j	10009814 <core::fmt::Formatter::debug_tuple_field1_finish+0x10e>
1000977c:	1000d5b7          	lui	a1,0x1000d
10009780:	54e58593          	addi	a1,a1,1358 # 1000d54e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.268>
10009784:	4609                	li	a2,2
10009786:	8562                	mv	a0,s8
10009788:	9482                	jalr	s1
1000978a:	f945                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000978c:	4985                	li	s3,1
1000978e:	fb340813          	addi	a6,s0,-77
10009792:	000b2583          	lw	a1,0(s6)
10009796:	004b2603          	lw	a2,4(s6)
1000979a:	008b2683          	lw	a3,8(s6)
1000979e:	00cb2703          	lw	a4,12(s6)
100097a2:	010b2783          	lw	a5,16(s6)
100097a6:	014b2483          	lw	s1,20(s6)
100097aa:	018b2503          	lw	a0,24(s6)
100097ae:	fb842223          	sw	s8,-92(s0)
100097b2:	fb742423          	sw	s7,-88(s0)
100097b6:	fb042623          	sw	a6,-84(s0)
100097ba:	fa440813          	addi	a6,s0,-92
100097be:	fab42a23          	sw	a1,-76(s0)
100097c2:	fac42c23          	sw	a2,-72(s0)
100097c6:	fad42e23          	sw	a3,-68(s0)
100097ca:	fce42023          	sw	a4,-64(s0)
100097ce:	1000d5b7          	lui	a1,0x1000d
100097d2:	52858593          	addi	a1,a1,1320 # 1000d528 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.256>
100097d6:	00caa603          	lw	a2,12(s5)
100097da:	fb3409a3          	sb	s3,-77(s0)
100097de:	fcf42223          	sw	a5,-60(s0)
100097e2:	fc942423          	sw	s1,-56(s0)
100097e6:	fca42623          	sw	a0,-52(s0)
100097ea:	fd042823          	sw	a6,-48(s0)
100097ee:	fcb42a23          	sw	a1,-44(s0)
100097f2:	fb440593          	addi	a1,s0,-76
100097f6:	8552                	mv	a0,s4
100097f8:	9602                	jalr	a2
100097fa:	f121                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
100097fc:	fd442583          	lw	a1,-44(s0)
10009800:	fd042503          	lw	a0,-48(s0)
10009804:	45d4                	lw	a3,12(a1)
10009806:	1000d5b7          	lui	a1,0x1000d
1000980a:	54858593          	addi	a1,a1,1352 # 1000d548 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.261>
1000980e:	4609                	li	a2,2
10009810:	9682                	jalr	a3
10009812:	f505                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
10009814:	02091363          	bnez	s2,1000983a <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10009818:	014b4503          	lbu	a0,20(s6)
1000981c:	8911                	andi	a0,a0,4
1000981e:	ed11                	bnez	a0,1000983a <core::fmt::Formatter::debug_tuple_field1_finish+0x134>
10009820:	020b2583          	lw	a1,32(s6)
10009824:	01cb2503          	lw	a0,28(s6)
10009828:	45d4                	lw	a3,12(a1)
1000982a:	1000d5b7          	lui	a1,0x1000d
1000982e:	55058593          	addi	a1,a1,1360 # 1000d550 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.271>
10009832:	4605                	li	a2,1
10009834:	4985                	li	s3,1
10009836:	9682                	jalr	a3
10009838:	f109                	bnez	a0,1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>
1000983a:	020b2583          	lw	a1,32(s6)
1000983e:	01cb2503          	lw	a0,28(s6)
10009842:	45d4                	lw	a3,12(a1)
10009844:	1000d5b7          	lui	a1,0x1000d
10009848:	42458593          	addi	a1,a1,1060 # 1000d424 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.141>
1000984c:	4605                	li	a2,1
1000984e:	9682                	jalr	a3
10009850:	89aa                	mv	s3,a0
10009852:	b5e5                	j	1000973a <core::fmt::Formatter::debug_tuple_field1_finish+0x34>

10009854 <<str as core::fmt::Debug>::fmt>:
10009854:	711d                	addi	sp,sp,-96
10009856:	ce86                	sw	ra,92(sp)
10009858:	cca2                	sw	s0,88(sp)
1000985a:	caa6                	sw	s1,84(sp)
1000985c:	c8ca                	sw	s2,80(sp)
1000985e:	c6ce                	sw	s3,76(sp)
10009860:	c4d2                	sw	s4,72(sp)
10009862:	c2d6                	sw	s5,68(sp)
10009864:	c0da                	sw	s6,64(sp)
10009866:	de5e                	sw	s7,60(sp)
10009868:	dc62                	sw	s8,56(sp)
1000986a:	da66                	sw	s9,52(sp)
1000986c:	d86a                	sw	s10,48(sp)
1000986e:	d66e                	sw	s11,44(sp)
10009870:	1080                	addi	s0,sp,96
10009872:	8aae                	mv	s5,a1
10009874:	5204                	lw	s1,32(a2)
10009876:	01c62a03          	lw	s4,28(a2)
1000987a:	0104ac83          	lw	s9,16(s1)
1000987e:	8c2a                	mv	s8,a0
10009880:	02200593          	li	a1,34
10009884:	8552                	mv	a0,s4
10009886:	9c82                	jalr	s9
10009888:	4905                	li	s2,1
1000988a:	24051f63          	bnez	a0,10009ae8 <<str as core::fmt::Debug>::fmt+0x294>
1000988e:	200a8d63          	beqz	s5,10009aa8 <<str as core::fmt::Debug>::fmt+0x254>
10009892:	fa942823          	sw	s1,-80(s0)
10009896:	4b81                	li	s7,0
10009898:	4981                	li	s3,0
1000989a:	41500533          	neg	a0,s5
1000989e:	faa42423          	sw	a0,-88(s0)
100098a2:	fa100d93          	li	s11,-95
100098a6:	6541                	lui	a0,0x10
100098a8:	02200b13          	li	s6,34
100098ac:	0505                	addi	a0,a0,1 # 10001 <.Lline_table_start0+0x8d8>
100098ae:	faa42c23          	sw	a0,-72(s0)
100098b2:	05c00913          	li	s2,92
100098b6:	fb842a23          	sw	s8,-76(s0)
100098ba:	86d6                	mv	a3,s5
100098bc:	a819                	j	100098d2 <<str as core::fmt::Debug>::fmt+0x7e>
100098be:	4505                	li	a0,1
100098c0:	954e                	add	a0,a0,s3
100098c2:	fbc42583          	lw	a1,-68(s0)
100098c6:	418586b3          	sub	a3,a1,s8
100098ca:	01a509b3          	add	s3,a0,s10
100098ce:	22068d63          	beqz	a3,10009b08 <<str as core::fmt::Debug>::fmt+0x2b4>
100098d2:	4d01                	li	s10,0
100098d4:	00dc07b3          	add	a5,s8,a3
100098d8:	40d005b3          	neg	a1,a3
100098dc:	01ac0533          	add	a0,s8,s10
100098e0:	00054603          	lbu	a2,0(a0)
100098e4:	f8160713          	addi	a4,a2,-127
100098e8:	01b76b63          	bltu	a4,s11,100098fe <<str as core::fmt::Debug>::fmt+0xaa>
100098ec:	01660963          	beq	a2,s6,100098fe <<str as core::fmt::Debug>::fmt+0xaa>
100098f0:	01260763          	beq	a2,s2,100098fe <<str as core::fmt::Debug>::fmt+0xaa>
100098f4:	0d05                	addi	s10,s10,1
100098f6:	01a58533          	add	a0,a1,s10
100098fa:	f16d                	bnez	a0,100098dc <<str as core::fmt::Debug>::fmt+0x88>
100098fc:	a249                	j	10009a7e <<str as core::fmt::Debug>::fmt+0x22a>
100098fe:	faf42e23          	sw	a5,-68(s0)
10009902:	00050583          	lb	a1,0(a0)
10009906:	00150c13          	addi	s8,a0,1
1000990a:	0ff5f493          	zext.b	s1,a1
1000990e:	0405df63          	bgez	a1,1000996c <<str as core::fmt::Debug>::fmt+0x118>
10009912:	000c4603          	lbu	a2,0(s8)
10009916:	01f4f593          	andi	a1,s1,31
1000991a:	00250c13          	addi	s8,a0,2
1000991e:	03f67693          	andi	a3,a2,63
10009922:	0e000613          	li	a2,224
10009926:	02c4eb63          	bltu	s1,a2,1000995c <<str as core::fmt::Debug>::fmt+0x108>
1000992a:	000c4703          	lbu	a4,0(s8)
1000992e:	00350613          	addi	a2,a0,3
10009932:	069a                	slli	a3,a3,0x6
10009934:	03f77713          	andi	a4,a4,63
10009938:	8ed9                	or	a3,a3,a4
1000993a:	0f000713          	li	a4,240
1000993e:	02e4e363          	bltu	s1,a4,10009964 <<str as core::fmt::Debug>::fmt+0x110>
10009942:	00450c13          	addi	s8,a0,4
10009946:	00064503          	lbu	a0,0(a2)
1000994a:	05f6                	slli	a1,a1,0x1d
1000994c:	81ad                	srli	a1,a1,0xb
1000994e:	069a                	slli	a3,a3,0x6
10009950:	03f57513          	andi	a0,a0,63
10009954:	8d4d                	or	a0,a0,a1
10009956:	00a6e4b3          	or	s1,a3,a0
1000995a:	a809                	j	1000996c <<str as core::fmt::Debug>::fmt+0x118>
1000995c:	059a                	slli	a1,a1,0x6
1000995e:	00d5e4b3          	or	s1,a1,a3
10009962:	a029                	j	1000996c <<str as core::fmt::Debug>::fmt+0x118>
10009964:	05b2                	slli	a1,a1,0xc
10009966:	00b6e4b3          	or	s1,a3,a1
1000996a:	8c32                	mv	s8,a2
1000996c:	fc040513          	addi	a0,s0,-64
10009970:	85a6                	mv	a1,s1
10009972:	fb842603          	lw	a2,-72(s0)
10009976:	fffff097          	auipc	ra,0xfffff
1000997a:	b34080e7          	jalr	-1228(ra) # 100084aa <core::char::methods::<impl char>::escape_debug_ext>
1000997e:	fc044503          	lbu	a0,-64(s0)
10009982:	08000593          	li	a1,128
10009986:	0cb50e63          	beq	a0,a1,10009a62 <<str as core::fmt::Debug>::fmt+0x20e>
1000998a:	fca44503          	lbu	a0,-54(s0)
1000998e:	fcb44583          	lbu	a1,-53(s0)
10009992:	8d89                	sub	a1,a1,a0
10009994:	0ff5f513          	zext.b	a0,a1
10009998:	4585                	li	a1,1
1000999a:	0cb50463          	beq	a0,a1,10009a62 <<str as core::fmt::Debug>::fmt+0x20e>
1000999e:	fb942623          	sw	s9,-84(s0)
100099a2:	01a986b3          	add	a3,s3,s10
100099a6:	1976e463          	bltu	a3,s7,10009b2e <<str as core::fmt::Debug>::fmt+0x2da>
100099aa:	fb442583          	lw	a1,-76(s0)
100099ae:	95de                	add	a1,a1,s7
100099b0:	000b8d63          	beqz	s7,100099ca <<str as core::fmt::Debug>::fmt+0x176>
100099b4:	015bf963          	bgeu	s7,s5,100099c6 <<str as core::fmt::Debug>::fmt+0x172>
100099b8:	00058503          	lb	a0,0(a1)
100099bc:	fbf00613          	li	a2,-65
100099c0:	00a64563          	blt	a2,a0,100099ca <<str as core::fmt::Debug>::fmt+0x176>
100099c4:	a2ad                	j	10009b2e <<str as core::fmt::Debug>::fmt+0x2da>
100099c6:	175b9463          	bne	s7,s5,10009b2e <<str as core::fmt::Debug>::fmt+0x2da>
100099ca:	c29d                	beqz	a3,100099f0 <<str as core::fmt::Debug>::fmt+0x19c>
100099cc:	0156fd63          	bgeu	a3,s5,100099e6 <<str as core::fmt::Debug>::fmt+0x192>
100099d0:	fb442503          	lw	a0,-76(s0)
100099d4:	954e                	add	a0,a0,s3
100099d6:	956a                	add	a0,a0,s10
100099d8:	00050503          	lb	a0,0(a0)
100099dc:	fbf00613          	li	a2,-65
100099e0:	00a64863          	blt	a2,a0,100099f0 <<str as core::fmt::Debug>::fmt+0x19c>
100099e4:	a2a9                	j	10009b2e <<str as core::fmt::Debug>::fmt+0x2da>
100099e6:	fa842503          	lw	a0,-88(s0)
100099ea:	9536                	add	a0,a0,a3
100099ec:	14051163          	bnez	a0,10009b2e <<str as core::fmt::Debug>::fmt+0x2da>
100099f0:	fb042503          	lw	a0,-80(s0)
100099f4:	00c52c83          	lw	s9,12(a0)
100099f8:	41798633          	sub	a2,s3,s7
100099fc:	966a                	add	a2,a2,s10
100099fe:	8552                	mv	a0,s4
10009a00:	9c82                	jalr	s9
10009a02:	12051463          	bnez	a0,10009b2a <<str as core::fmt::Debug>::fmt+0x2d6>
10009a06:	fc044503          	lbu	a0,-64(s0)
10009a0a:	08000593          	li	a1,128
10009a0e:	00b51a63          	bne	a0,a1,10009a22 <<str as core::fmt::Debug>::fmt+0x1ce>
10009a12:	fc442583          	lw	a1,-60(s0)
10009a16:	8552                	mv	a0,s4
10009a18:	fac42603          	lw	a2,-84(s0)
10009a1c:	9602                	jalr	a2
10009a1e:	cd09                	beqz	a0,10009a38 <<str as core::fmt::Debug>::fmt+0x1e4>
10009a20:	a229                	j	10009b2a <<str as core::fmt::Debug>::fmt+0x2d6>
10009a22:	fca44583          	lbu	a1,-54(s0)
10009a26:	fcb44603          	lbu	a2,-53(s0)
10009a2a:	8e0d                	sub	a2,a2,a1
10009a2c:	fc040513          	addi	a0,s0,-64
10009a30:	95aa                	add	a1,a1,a0
10009a32:	8552                	mv	a0,s4
10009a34:	9c82                	jalr	s9
10009a36:	e975                	bnez	a0,10009b2a <<str as core::fmt::Debug>::fmt+0x2d6>
10009a38:	08000513          	li	a0,128
10009a3c:	00a4f463          	bgeu	s1,a0,10009a44 <<str as core::fmt::Debug>::fmt+0x1f0>
10009a40:	4b85                	li	s7,1
10009a42:	a819                	j	10009a58 <<str as core::fmt::Debug>::fmt+0x204>
10009a44:	00b4d513          	srli	a0,s1,0xb
10009a48:	e119                	bnez	a0,10009a4e <<str as core::fmt::Debug>::fmt+0x1fa>
10009a4a:	4b89                	li	s7,2
10009a4c:	a031                	j	10009a58 <<str as core::fmt::Debug>::fmt+0x204>
10009a4e:	0104d513          	srli	a0,s1,0x10
10009a52:	00a03bb3          	snez	s7,a0
10009a56:	0b8d                	addi	s7,s7,3
10009a58:	01a98533          	add	a0,s3,s10
10009a5c:	9baa                	add	s7,s7,a0
10009a5e:	fac42c83          	lw	s9,-84(s0)
10009a62:	08000513          	li	a0,128
10009a66:	e4a4ece3          	bltu	s1,a0,100098be <<str as core::fmt::Debug>::fmt+0x6a>
10009a6a:	00b4d513          	srli	a0,s1,0xb
10009a6e:	e119                	bnez	a0,10009a74 <<str as core::fmt::Debug>::fmt+0x220>
10009a70:	4509                	li	a0,2
10009a72:	b5b9                	j	100098c0 <<str as core::fmt::Debug>::fmt+0x6c>
10009a74:	80c1                	srli	s1,s1,0x10
10009a76:	00903533          	snez	a0,s1
10009a7a:	050d                	addi	a0,a0,3
10009a7c:	b591                	j	100098c0 <<str as core::fmt::Debug>::fmt+0x6c>
10009a7e:	96ce                	add	a3,a3,s3
10009a80:	fb442c03          	lw	s8,-76(s0)
10009a84:	0976e863          	bltu	a3,s7,10009b14 <<str as core::fmt::Debug>::fmt+0x2c0>
10009a88:	4905                	li	s2,1
10009a8a:	fb042483          	lw	s1,-80(s0)
10009a8e:	020b8263          	beqz	s7,10009ab2 <<str as core::fmt::Debug>::fmt+0x25e>
10009a92:	015bfe63          	bgeu	s7,s5,10009aae <<str as core::fmt::Debug>::fmt+0x25a>
10009a96:	017c0533          	add	a0,s8,s7
10009a9a:	00050503          	lb	a0,0(a0)
10009a9e:	fbf00593          	li	a1,-65
10009aa2:	00a5c863          	blt	a1,a0,10009ab2 <<str as core::fmt::Debug>::fmt+0x25e>
10009aa6:	a0bd                	j	10009b14 <<str as core::fmt::Debug>::fmt+0x2c0>
10009aa8:	4681                	li	a3,0
10009aaa:	4b81                	li	s7,0
10009aac:	a00d                	j	10009ace <<str as core::fmt::Debug>::fmt+0x27a>
10009aae:	075b9363          	bne	s7,s5,10009b14 <<str as core::fmt::Debug>::fmt+0x2c0>
10009ab2:	ce91                	beqz	a3,10009ace <<str as core::fmt::Debug>::fmt+0x27a>
10009ab4:	0156fb63          	bgeu	a3,s5,10009aca <<str as core::fmt::Debug>::fmt+0x276>
10009ab8:	00dc0533          	add	a0,s8,a3
10009abc:	00050503          	lb	a0,0(a0)
10009ac0:	fbf00593          	li	a1,-65
10009ac4:	00a5c563          	blt	a1,a0,10009ace <<str as core::fmt::Debug>::fmt+0x27a>
10009ac8:	a0b1                	j	10009b14 <<str as core::fmt::Debug>::fmt+0x2c0>
10009aca:	05569563          	bne	a3,s5,10009b14 <<str as core::fmt::Debug>::fmt+0x2c0>
10009ace:	44d8                	lw	a4,12(s1)
10009ad0:	41768633          	sub	a2,a3,s7
10009ad4:	017c05b3          	add	a1,s8,s7
10009ad8:	8552                	mv	a0,s4
10009ada:	9702                	jalr	a4
10009adc:	e511                	bnez	a0,10009ae8 <<str as core::fmt::Debug>::fmt+0x294>
10009ade:	02200593          	li	a1,34
10009ae2:	8552                	mv	a0,s4
10009ae4:	9c82                	jalr	s9
10009ae6:	892a                	mv	s2,a0
10009ae8:	854a                	mv	a0,s2
10009aea:	40f6                	lw	ra,92(sp)
10009aec:	4466                	lw	s0,88(sp)
10009aee:	44d6                	lw	s1,84(sp)
10009af0:	4946                	lw	s2,80(sp)
10009af2:	49b6                	lw	s3,76(sp)
10009af4:	4a26                	lw	s4,72(sp)
10009af6:	4a96                	lw	s5,68(sp)
10009af8:	4b06                	lw	s6,64(sp)
10009afa:	5bf2                	lw	s7,60(sp)
10009afc:	5c62                	lw	s8,56(sp)
10009afe:	5cd2                	lw	s9,52(sp)
10009b00:	5d42                	lw	s10,48(sp)
10009b02:	5db2                	lw	s11,44(sp)
10009b04:	6125                	addi	sp,sp,96
10009b06:	8082                	ret
10009b08:	01a506b3          	add	a3,a0,s10
10009b0c:	fb442c03          	lw	s8,-76(s0)
10009b10:	f776fce3          	bgeu	a3,s7,10009a88 <<str as core::fmt::Debug>::fmt+0x234>
10009b14:	1000d737          	lui	a4,0x1000d
10009b18:	64870713          	addi	a4,a4,1608 # 1000d648 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.316>
10009b1c:	8562                	mv	a0,s8
10009b1e:	85d6                	mv	a1,s5
10009b20:	865e                	mv	a2,s7
10009b22:	00000097          	auipc	ra,0x0
10009b26:	482080e7          	jalr	1154(ra) # 10009fa4 <core::str::slice_error_fail>
10009b2a:	4905                	li	s2,1
10009b2c:	bf75                	j	10009ae8 <<str as core::fmt::Debug>::fmt+0x294>
10009b2e:	1000d737          	lui	a4,0x1000d
10009b32:	63870713          	addi	a4,a4,1592 # 1000d638 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.315>
10009b36:	fb442503          	lw	a0,-76(s0)
10009b3a:	85d6                	mv	a1,s5
10009b3c:	865e                	mv	a2,s7
10009b3e:	00000097          	auipc	ra,0x0
10009b42:	466080e7          	jalr	1126(ra) # 10009fa4 <core::str::slice_error_fail>

10009b46 <<char as core::fmt::Debug>::fmt>:
10009b46:	7179                	addi	sp,sp,-48
10009b48:	d606                	sw	ra,44(sp)
10009b4a:	d422                	sw	s0,40(sp)
10009b4c:	d226                	sw	s1,36(sp)
10009b4e:	d04a                	sw	s2,32(sp)
10009b50:	ce4e                	sw	s3,28(sp)
10009b52:	cc52                	sw	s4,24(sp)
10009b54:	1800                	addi	s0,sp,48
10009b56:	0205aa03          	lw	s4,32(a1)
10009b5a:	01c5a903          	lw	s2,28(a1)
10009b5e:	010a2983          	lw	s3,16(s4)
10009b62:	84aa                	mv	s1,a0
10009b64:	02700593          	li	a1,39
10009b68:	854a                	mv	a0,s2
10009b6a:	9982                	jalr	s3
10009b6c:	c119                	beqz	a0,10009b72 <<char as core::fmt::Debug>::fmt+0x2c>
10009b6e:	4505                	li	a0,1
10009b70:	a0b9                	j	10009bbe <<char as core::fmt::Debug>::fmt+0x78>
10009b72:	408c                	lw	a1,0(s1)
10009b74:	fdc40513          	addi	a0,s0,-36
10009b78:	10100613          	li	a2,257
10009b7c:	fdc40493          	addi	s1,s0,-36
10009b80:	fffff097          	auipc	ra,0xfffff
10009b84:	92a080e7          	jalr	-1750(ra) # 100084aa <core::char::methods::<impl char>::escape_debug_ext>
10009b88:	fdc44503          	lbu	a0,-36(s0)
10009b8c:	08000593          	li	a1,128
10009b90:	00b51863          	bne	a0,a1,10009ba0 <<char as core::fmt::Debug>::fmt+0x5a>
10009b94:	fe042583          	lw	a1,-32(s0)
10009b98:	854a                	mv	a0,s2
10009b9a:	9982                	jalr	s3
10009b9c:	f969                	bnez	a0,10009b6e <<char as core::fmt::Debug>::fmt+0x28>
10009b9e:	a821                	j	10009bb6 <<char as core::fmt::Debug>::fmt+0x70>
10009ba0:	fe644583          	lbu	a1,-26(s0)
10009ba4:	fe744603          	lbu	a2,-25(s0)
10009ba8:	00ca2683          	lw	a3,12(s4)
10009bac:	8e0d                	sub	a2,a2,a1
10009bae:	95a6                	add	a1,a1,s1
10009bb0:	854a                	mv	a0,s2
10009bb2:	9682                	jalr	a3
10009bb4:	fd4d                	bnez	a0,10009b6e <<char as core::fmt::Debug>::fmt+0x28>
10009bb6:	02700593          	li	a1,39
10009bba:	854a                	mv	a0,s2
10009bbc:	9982                	jalr	s3
10009bbe:	50b2                	lw	ra,44(sp)
10009bc0:	5422                	lw	s0,40(sp)
10009bc2:	5492                	lw	s1,36(sp)
10009bc4:	5902                	lw	s2,32(sp)
10009bc6:	49f2                	lw	s3,28(sp)
10009bc8:	4a62                	lw	s4,24(sp)
10009bca:	6145                	addi	sp,sp,48
10009bcc:	8082                	ret

10009bce <core::slice::index::slice_end_index_len_fail>:
10009bce:	1141                	addi	sp,sp,-16
10009bd0:	c606                	sw	ra,12(sp)
10009bd2:	c422                	sw	s0,8(sp)
10009bd4:	0800                	addi	s0,sp,16
10009bd6:	00001097          	auipc	ra,0x1
10009bda:	e0a080e7          	jalr	-502(ra) # 1000a9e0 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>

10009bde <core::slice::index::slice_index_order_fail>:
10009bde:	1141                	addi	sp,sp,-16
10009be0:	c606                	sw	ra,12(sp)
10009be2:	c422                	sw	s0,8(sp)
10009be4:	0800                	addi	s0,sp,16
10009be6:	00001097          	auipc	ra,0x1
10009bea:	e5a080e7          	jalr	-422(ra) # 1000aa40 <core::slice::index::slice_index_order_fail::do_panic::runtime>

10009bee <core::str::converts::from_utf8>:
10009bee:	7139                	addi	sp,sp,-64
10009bf0:	de06                	sw	ra,60(sp)
10009bf2:	dc22                	sw	s0,56(sp)
10009bf4:	da26                	sw	s1,52(sp)
10009bf6:	d84a                	sw	s2,48(sp)
10009bf8:	d64e                	sw	s3,44(sp)
10009bfa:	d452                	sw	s4,40(sp)
10009bfc:	d256                	sw	s5,36(sp)
10009bfe:	d05a                	sw	s6,32(sp)
10009c00:	ce5e                	sw	s7,28(sp)
10009c02:	cc62                	sw	s8,24(sp)
10009c04:	ca66                	sw	s9,20(sp)
10009c06:	c86a                	sw	s10,16(sp)
10009c08:	c66e                	sw	s11,12(sp)
10009c0a:	0080                	addi	s0,sp,64
10009c0c:	1a060f63          	beqz	a2,10009dca <core::str::converts::from_utf8+0x1dc>
10009c10:	4681                	li	a3,0
10009c12:	ff960713          	addi	a4,a2,-7
10009c16:	00358793          	addi	a5,a1,3
10009c1a:	00458c13          	addi	s8,a1,4
10009c1e:	40c00db3          	neg	s11,a2
10009c22:	1000d837          	lui	a6,0x1000d
10009c26:	67380813          	addi	a6,a6,1651 # 1000d673 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.345>
10009c2a:	4891                	li	a7,4
10009c2c:	0f000293          	li	t0,240
10009c30:	fbf00393          	li	t2,-65
10009c34:	0f400e13          	li	t3,244
10009c38:	f8f00e93          	li	t4,-113
10009c3c:	4f09                	li	t5,2
10009c3e:	fc000f93          	li	t6,-64
10009c42:	4b0d                	li	s6,3
10009c44:	0e000913          	li	s2,224
10009c48:	0a000993          	li	s3,160
10009c4c:	0ed00a13          	li	s4,237
10009c50:	f9f00a93          	li	s5,-97
10009c54:	4bb1                	li	s7,12
10009c56:	00e634b3          	sltu	s1,a2,a4
10009c5a:	14fd                	addi	s1,s1,-1
10009c5c:	8cf9                	and	s1,s1,a4
10009c5e:	80808737          	lui	a4,0x80808
10009c62:	9bf1                	andi	a5,a5,-4
10009c64:	40b78d33          	sub	s10,a5,a1
10009c68:	08070313          	addi	t1,a4,128 # 80808080 <__sstack+0x707c8080>
10009c6c:	4c85                	li	s9,1
10009c6e:	a021                	j	10009c76 <core::str::converts::from_utf8+0x88>
10009c70:	0685                	addi	a3,a3,1
10009c72:	14c6fc63          	bgeu	a3,a2,10009dca <core::str::converts::from_utf8+0x1dc>
10009c76:	00d58733          	add	a4,a1,a3
10009c7a:	00070703          	lb	a4,0(a4)
10009c7e:	04074363          	bltz	a4,10009cc4 <core::str::converts::from_utf8+0xd6>
10009c82:	40dd0733          	sub	a4,s10,a3
10009c86:	8b0d                	andi	a4,a4,3
10009c88:	f765                	bnez	a4,10009c70 <core::str::converts::from_utf8+0x82>
10009c8a:	0096ff63          	bgeu	a3,s1,10009ca8 <core::str::converts::from_utf8+0xba>
10009c8e:	00d58733          	add	a4,a1,a3
10009c92:	00dc07b3          	add	a5,s8,a3
10009c96:	4318                	lw	a4,0(a4)
10009c98:	439c                	lw	a5,0(a5)
10009c9a:	8f5d                	or	a4,a4,a5
10009c9c:	00677733          	and	a4,a4,t1
10009ca0:	e701                	bnez	a4,10009ca8 <core::str::converts::from_utf8+0xba>
10009ca2:	06a1                	addi	a3,a3,8
10009ca4:	fe96e5e3          	bltu	a3,s1,10009c8e <core::str::converts::from_utf8+0xa0>
10009ca8:	08c6fa63          	bgeu	a3,a2,10009d3c <core::str::converts::from_utf8+0x14e>
10009cac:	40d00733          	neg	a4,a3
10009cb0:	96ae                	add	a3,a3,a1
10009cb2:	00068783          	lb	a5,0(a3)
10009cb6:	0807c163          	bltz	a5,10009d38 <core::str::converts::from_utf8+0x14a>
10009cba:	177d                	addi	a4,a4,-1
10009cbc:	0685                	addi	a3,a3,1
10009cbe:	feed9ae3          	bne	s11,a4,10009cb2 <core::str::converts::from_utf8+0xc4>
10009cc2:	a221                	j	10009dca <core::str::converts::from_utf8+0x1dc>
10009cc4:	0ff77713          	zext.b	a4,a4
10009cc8:	00e807b3          	add	a5,a6,a4
10009ccc:	0007c783          	lbu	a5,0(a5)
10009cd0:	05178363          	beq	a5,a7,10009d16 <core::str::converts::from_utf8+0x128>
10009cd4:	03678063          	beq	a5,s6,10009cf4 <core::str::converts::from_utf8+0x106>
10009cd8:	0fe79f63          	bne	a5,t5,10009dd6 <core::str::converts::from_utf8+0x1e8>
10009cdc:	00168713          	addi	a4,a3,1
10009ce0:	0ec77963          	bgeu	a4,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009ce4:	00e587b3          	add	a5,a1,a4
10009ce8:	00078783          	lb	a5,0(a5)
10009cec:	4085                	li	ra,1
10009cee:	0cf3da63          	bge	t2,a5,10009dc2 <core::str::converts::from_utf8+0x1d4>
10009cf2:	a0fd                	j	10009de0 <core::str::converts::from_utf8+0x1f2>
10009cf4:	00168793          	addi	a5,a3,1
10009cf8:	0cc7fd63          	bgeu	a5,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009cfc:	97ae                	add	a5,a5,a1
10009cfe:	0007c083          	lbu	ra,0(a5)
10009d02:	05270063          	beq	a4,s2,10009d42 <core::str::converts::from_utf8+0x154>
10009d06:	00e2                	slli	ra,ra,0x18
10009d08:	05471963          	bne	a4,s4,10009d5a <core::str::converts::from_utf8+0x16c>
10009d0c:	4180d713          	srai	a4,ra,0x18
10009d10:	06ead363          	bge	s5,a4,10009d76 <core::str::converts::from_utf8+0x188>
10009d14:	a0c9                	j	10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d16:	00168793          	addi	a5,a3,1
10009d1a:	0ac7fc63          	bgeu	a5,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009d1e:	97ae                	add	a5,a5,a1
10009d20:	0007c083          	lbu	ra,0(a5)
10009d24:	02570463          	beq	a4,t0,10009d4c <core::str::converts::from_utf8+0x15e>
10009d28:	00e2                	slli	ra,ra,0x18
10009d2a:	07c71163          	bne	a4,t3,10009d8c <core::str::converts::from_utf8+0x19e>
10009d2e:	4180d713          	srai	a4,ra,0x18
10009d32:	06eed563          	bge	t4,a4,10009d9c <core::str::converts::from_utf8+0x1ae>
10009d36:	a045                	j	10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d38:	40e006b3          	neg	a3,a4
10009d3c:	f2c6ede3          	bltu	a3,a2,10009c76 <core::str::converts::from_utf8+0x88>
10009d40:	a069                	j	10009dca <core::str::converts::from_utf8+0x1dc>
10009d42:	0e00f713          	andi	a4,ra,224
10009d46:	03370863          	beq	a4,s3,10009d76 <core::str::converts::from_utf8+0x188>
10009d4a:	a071                	j	10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d4c:	f7008713          	addi	a4,ra,-144
10009d50:	03000793          	li	a5,48
10009d54:	04f76463          	bltu	a4,a5,10009d9c <core::str::converts::from_utf8+0x1ae>
10009d58:	a8bd                	j	10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d5a:	f1f70793          	addi	a5,a4,-225
10009d5e:	0177e863          	bltu	a5,s7,10009d6e <core::str::converts::from_utf8+0x180>
10009d62:	0fe77713          	andi	a4,a4,254
10009d66:	0ee00793          	li	a5,238
10009d6a:	06f71663          	bne	a4,a5,10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d6e:	4180d713          	srai	a4,ra,0x18
10009d72:	07f75263          	bge	a4,t6,10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d76:	00268713          	addi	a4,a3,2
10009d7a:	04c77c63          	bgeu	a4,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009d7e:	00e587b3          	add	a5,a1,a4
10009d82:	00078783          	lb	a5,0(a5)
10009d86:	02f3de63          	bge	t2,a5,10009dc2 <core::str::converts::from_utf8+0x1d4>
10009d8a:	a881                	j	10009dda <core::str::converts::from_utf8+0x1ec>
10009d8c:	f0f70713          	addi	a4,a4,-241
10009d90:	04ef6363          	bltu	t5,a4,10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d94:	4180d713          	srai	a4,ra,0x18
10009d98:	03f75f63          	bge	a4,t6,10009dd6 <core::str::converts::from_utf8+0x1e8>
10009d9c:	00268713          	addi	a4,a3,2
10009da0:	02c77963          	bgeu	a4,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009da4:	972e                	add	a4,a4,a1
10009da6:	00070703          	lb	a4,0(a4)
10009daa:	02e3c863          	blt	t2,a4,10009dda <core::str::converts::from_utf8+0x1ec>
10009dae:	00368713          	addi	a4,a3,3
10009db2:	02c77063          	bgeu	a4,a2,10009dd2 <core::str::converts::from_utf8+0x1e4>
10009db6:	00e587b3          	add	a5,a1,a4
10009dba:	00078783          	lb	a5,0(a5)
10009dbe:	02f3c063          	blt	t2,a5,10009dde <core::str::converts::from_utf8+0x1f0>
10009dc2:	00170693          	addi	a3,a4,1
10009dc6:	eac6e8e3          	bltu	a3,a2,10009c76 <core::str::converts::from_utf8+0x88>
10009dca:	4681                	li	a3,0
10009dcc:	c14c                	sw	a1,4(a0)
10009dce:	c510                	sw	a2,8(a0)
10009dd0:	a005                	j	10009df0 <core::str::converts::from_utf8+0x202>
10009dd2:	4c81                	li	s9,0
10009dd4:	a031                	j	10009de0 <core::str::converts::from_utf8+0x1f2>
10009dd6:	4085                	li	ra,1
10009dd8:	a021                	j	10009de0 <core::str::converts::from_utf8+0x1f2>
10009dda:	4089                	li	ra,2
10009ddc:	a011                	j	10009de0 <core::str::converts::from_utf8+0x1f2>
10009dde:	408d                	li	ra,3
10009de0:	0ff0f593          	zext.b	a1,ra
10009de4:	05a2                	slli	a1,a1,0x8
10009de6:	00bce5b3          	or	a1,s9,a1
10009dea:	c154                	sw	a3,4(a0)
10009dec:	c50c                	sw	a1,8(a0)
10009dee:	4685                	li	a3,1
10009df0:	c114                	sw	a3,0(a0)
10009df2:	50f2                	lw	ra,60(sp)
10009df4:	5462                	lw	s0,56(sp)
10009df6:	54d2                	lw	s1,52(sp)
10009df8:	5942                	lw	s2,48(sp)
10009dfa:	59b2                	lw	s3,44(sp)
10009dfc:	5a22                	lw	s4,40(sp)
10009dfe:	5a92                	lw	s5,36(sp)
10009e00:	5b02                	lw	s6,32(sp)
10009e02:	4bf2                	lw	s7,28(sp)
10009e04:	4c62                	lw	s8,24(sp)
10009e06:	4cd2                	lw	s9,20(sp)
10009e08:	4d42                	lw	s10,16(sp)
10009e0a:	4db2                	lw	s11,12(sp)
10009e0c:	6121                	addi	sp,sp,64
10009e0e:	8082                	ret

10009e10 <core::str::count::do_count_chars>:
10009e10:	1141                	addi	sp,sp,-16
10009e12:	c606                	sw	ra,12(sp)
10009e14:	c422                	sw	s0,8(sp)
10009e16:	c226                	sw	s1,4(sp)
10009e18:	0800                	addi	s0,sp,16
10009e1a:	862a                	mv	a2,a0
10009e1c:	050d                	addi	a0,a0,3
10009e1e:	9971                	andi	a0,a0,-4
10009e20:	40c507b3          	sub	a5,a0,a2
10009e24:	02f5f463          	bgeu	a1,a5,10009e4c <core::str::count::do_count_chars+0x3c>
10009e28:	4501                	li	a0,0
10009e2a:	cd81                	beqz	a1,10009e42 <core::str::count::do_count_chars+0x32>
10009e2c:	95b2                	add	a1,a1,a2
10009e2e:	00060683          	lb	a3,0(a2)
10009e32:	0605                	addi	a2,a2,1
10009e34:	fc06a693          	slti	a3,a3,-64
10009e38:	0016c693          	xori	a3,a3,1
10009e3c:	9536                	add	a0,a0,a3
10009e3e:	feb618e3          	bne	a2,a1,10009e2e <core::str::count::do_count_chars+0x1e>
10009e42:	40b2                	lw	ra,12(sp)
10009e44:	4422                	lw	s0,8(sp)
10009e46:	4492                	lw	s1,4(sp)
10009e48:	0141                	addi	sp,sp,16
10009e4a:	8082                	ret
10009e4c:	40f586b3          	sub	a3,a1,a5
10009e50:	0026d293          	srli	t0,a3,0x2
10009e54:	fc028ae3          	beqz	t0,10009e28 <core::str::count::do_count_chars+0x18>
10009e58:	97b2                	add	a5,a5,a2
10009e5a:	0036f593          	andi	a1,a3,3
10009e5e:	00c51463          	bne	a0,a2,10009e66 <core::str::count::do_count_chars+0x56>
10009e62:	4501                	li	a0,0
10009e64:	a821                	j	10009e7c <core::str::count::do_count_chars+0x6c>
10009e66:	4501                	li	a0,0
10009e68:	00060703          	lb	a4,0(a2)
10009e6c:	0605                	addi	a2,a2,1
10009e6e:	fc072713          	slti	a4,a4,-64
10009e72:	00174713          	xori	a4,a4,1
10009e76:	953a                	add	a0,a0,a4
10009e78:	fef618e3          	bne	a2,a5,10009e68 <core::str::count::do_count_chars+0x58>
10009e7c:	4601                	li	a2,0
10009e7e:	cd89                	beqz	a1,10009e98 <core::str::count::do_count_chars+0x88>
10009e80:	9af1                	andi	a3,a3,-4
10009e82:	96be                	add	a3,a3,a5
10009e84:	00068703          	lb	a4,0(a3)
10009e88:	15fd                	addi	a1,a1,-1
10009e8a:	fc072713          	slti	a4,a4,-64
10009e8e:	00174713          	xori	a4,a4,1
10009e92:	963a                	add	a2,a2,a4
10009e94:	0685                	addi	a3,a3,1
10009e96:	f5fd                	bnez	a1,10009e84 <core::str::count::do_count_chars+0x74>
10009e98:	010105b7          	lui	a1,0x1010
10009e9c:	00ff06b7          	lui	a3,0xff0
10009ea0:	9532                	add	a0,a0,a2
10009ea2:	10158f13          	addi	t5,a1,257 # 1010101 <.Lline_table_start0+0xfc7900>
10009ea6:	0ff68893          	addi	a7,a3,255 # ff00ff <.Lline_table_start0+0xfa78fe>
10009eaa:	4811                	li	a6,4
10009eac:	a025                	j	10009ed4 <core::str::count::do_count_chars+0xc4>
10009eae:	005387b3          	add	a5,t2,t0
10009eb2:	406e02b3          	sub	t0,t3,t1
10009eb6:	00337593          	andi	a1,t1,3
10009eba:	011ff633          	and	a2,t6,a7
10009ebe:	008fd693          	srli	a3,t6,0x8
10009ec2:	0116f6b3          	and	a3,a3,a7
10009ec6:	9636                	add	a2,a2,a3
10009ec8:	01061693          	slli	a3,a2,0x10
10009ecc:	9636                	add	a2,a2,a3
10009ece:	8241                	srli	a2,a2,0x10
10009ed0:	9532                	add	a0,a0,a2
10009ed2:	edb5                	bnez	a1,10009f4e <core::str::count::do_count_chars+0x13e>
10009ed4:	f60287e3          	beqz	t0,10009e42 <core::str::count::do_count_chars+0x32>
10009ed8:	8e16                	mv	t3,t0
10009eda:	83be                	mv	t2,a5
10009edc:	0c000593          	li	a1,192
10009ee0:	8316                	mv	t1,t0
10009ee2:	00b2e463          	bltu	t0,a1,10009eea <core::str::count::do_count_chars+0xda>
10009ee6:	0c000313          	li	t1,192
10009eea:	00231293          	slli	t0,t1,0x2
10009eee:	4f81                	li	t6,0
10009ef0:	fb0e6fe3          	bltu	t3,a6,10009eae <core::str::count::do_count_chars+0x9e>
10009ef4:	3f02f593          	andi	a1,t0,1008
10009ef8:	00b38eb3          	add	t4,t2,a1
10009efc:	879e                	mv	a5,t2
10009efe:	4394                	lw	a3,0(a5)
10009f00:	43cc                	lw	a1,4(a5)
10009f02:	4790                	lw	a2,8(a5)
10009f04:	47d8                	lw	a4,12(a5)
10009f06:	fff6c493          	not	s1,a3
10009f0a:	8299                	srli	a3,a3,0x6
10009f0c:	809d                	srli	s1,s1,0x7
10009f0e:	8ec5                	or	a3,a3,s1
10009f10:	fff5c493          	not	s1,a1
10009f14:	8199                	srli	a1,a1,0x6
10009f16:	809d                	srli	s1,s1,0x7
10009f18:	8dc5                	or	a1,a1,s1
10009f1a:	fff64493          	not	s1,a2
10009f1e:	8219                	srli	a2,a2,0x6
10009f20:	809d                	srli	s1,s1,0x7
10009f22:	8e45                	or	a2,a2,s1
10009f24:	fff74493          	not	s1,a4
10009f28:	8319                	srli	a4,a4,0x6
10009f2a:	809d                	srli	s1,s1,0x7
10009f2c:	8f45                	or	a4,a4,s1
10009f2e:	01e6f6b3          	and	a3,a3,t5
10009f32:	96fe                	add	a3,a3,t6
10009f34:	01e5f5b3          	and	a1,a1,t5
10009f38:	01e67633          	and	a2,a2,t5
10009f3c:	01e77fb3          	and	t6,a4,t5
10009f40:	95b2                	add	a1,a1,a2
10009f42:	95b6                	add	a1,a1,a3
10009f44:	07c1                	addi	a5,a5,16
10009f46:	9fae                	add	t6,t6,a1
10009f48:	fbd79be3          	bne	a5,t4,10009efe <core::str::count::do_count_chars+0xee>
10009f4c:	b78d                	j	10009eae <core::str::count::do_count_chars+0x9e>
10009f4e:	4581                	li	a1,0
10009f50:	0fc37613          	andi	a2,t1,252
10009f54:	060a                	slli	a2,a2,0x2
10009f56:	93b2                	add	t2,t2,a2
10009f58:	0c0e3613          	sltiu	a2,t3,192
10009f5c:	40c00633          	neg	a2,a2
10009f60:	00ce7633          	and	a2,t3,a2
10009f64:	8a0d                	andi	a2,a2,3
10009f66:	00261693          	slli	a3,a2,0x2
10009f6a:	0003a603          	lw	a2,0(t2)
10009f6e:	0391                	addi	t2,t2,4
10009f70:	fff64713          	not	a4,a2
10009f74:	8219                	srli	a2,a2,0x6
10009f76:	831d                	srli	a4,a4,0x7
10009f78:	8e59                	or	a2,a2,a4
10009f7a:	01e67633          	and	a2,a2,t5
10009f7e:	16f1                	addi	a3,a3,-4
10009f80:	95b2                	add	a1,a1,a2
10009f82:	f6e5                	bnez	a3,10009f6a <core::str::count::do_count_chars+0x15a>
10009f84:	0115f633          	and	a2,a1,a7
10009f88:	81a1                	srli	a1,a1,0x8
10009f8a:	0115f5b3          	and	a1,a1,a7
10009f8e:	95b2                	add	a1,a1,a2
10009f90:	01059613          	slli	a2,a1,0x10
10009f94:	95b2                	add	a1,a1,a2
10009f96:	81c1                	srli	a1,a1,0x10
10009f98:	952e                	add	a0,a0,a1
10009f9a:	40b2                	lw	ra,12(sp)
10009f9c:	4422                	lw	s0,8(sp)
10009f9e:	4492                	lw	s1,4(sp)
10009fa0:	0141                	addi	sp,sp,16
10009fa2:	8082                	ret

10009fa4 <core::str::slice_error_fail>:
10009fa4:	1141                	addi	sp,sp,-16
10009fa6:	c606                	sw	ra,12(sp)
10009fa8:	c422                	sw	s0,8(sp)
10009faa:	0800                	addi	s0,sp,16
10009fac:	00000097          	auipc	ra,0x0
10009fb0:	008080e7          	jalr	8(ra) # 10009fb4 <core::str::slice_error_fail_rt>

10009fb4 <core::str::slice_error_fail_rt>:
10009fb4:	7159                	addi	sp,sp,-112
10009fb6:	d686                	sw	ra,108(sp)
10009fb8:	d4a2                	sw	s0,104(sp)
10009fba:	1880                	addi	s0,sp,112
10009fbc:	f8c42823          	sw	a2,-112(s0)
10009fc0:	10100793          	li	a5,257
10009fc4:	f8d42a23          	sw	a3,-108(s0)
10009fc8:	02f5e163          	bltu	a1,a5,10009fea <core::str::slice_error_fail_rt+0x36>
10009fcc:	10050783          	lb	a5,256(a0)
10009fd0:	fbf00813          	li	a6,-65
10009fd4:	02f85763          	bge	a6,a5,1000a002 <core::str::slice_error_fail_rt+0x4e>
10009fd8:	10000293          	li	t0,256
10009fdc:	005507b3          	add	a5,a0,t0
10009fe0:	00078783          	lb	a5,0(a5)
10009fe4:	02f85b63          	bge	a6,a5,1000a01a <core::str::slice_error_fail_rt+0x66>
10009fe8:	a8a9                	j	1000a042 <core::str::slice_error_fail_rt+0x8e>
10009fea:	4885                	li	a7,1
10009fec:	f8a42c23          	sw	a0,-104(s0)
10009ff0:	f8b42e23          	sw	a1,-100(s0)
10009ff4:	fb142023          	sw	a7,-96(s0)
10009ff8:	fa042223          	sw	zero,-92(s0)
10009ffc:	06c5f263          	bgeu	a1,a2,1000a060 <core::str::slice_error_fail_rt+0xac>
1000a000:	a8e1                	j	1000a0d8 <core::str::slice_error_fail_rt+0x124>
1000a002:	0ff50783          	lb	a5,255(a0)
1000a006:	02f85063          	bge	a6,a5,1000a026 <core::str::slice_error_fail_rt+0x72>
1000a00a:	0ff00293          	li	t0,255
1000a00e:	005507b3          	add	a5,a0,t0
1000a012:	00078783          	lb	a5,0(a5)
1000a016:	02f84663          	blt	a6,a5,1000a042 <core::str::slice_error_fail_rt+0x8e>
1000a01a:	4601                	li	a2,0
1000a01c:	8696                	mv	a3,t0
1000a01e:	00000097          	auipc	ra,0x0
1000a022:	f86080e7          	jalr	-122(ra) # 10009fa4 <core::str::slice_error_fail>
1000a026:	0fe50783          	lb	a5,254(a0)
1000a02a:	fc07a793          	slti	a5,a5,-64
1000a02e:	0017c793          	xori	a5,a5,1
1000a032:	0fd78293          	addi	t0,a5,253
1000a036:	005507b3          	add	a5,a0,t0
1000a03a:	00078783          	lb	a5,0(a5)
1000a03e:	fcf85ee3          	bge	a6,a5,1000a01a <core::str::slice_error_fail_rt+0x66>
1000a042:	4815                	li	a6,5
1000a044:	1000d8b7          	lui	a7,0x1000d
1000a048:	77388893          	addi	a7,a7,1907 # 1000d773 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.362>
1000a04c:	f8a42c23          	sw	a0,-104(s0)
1000a050:	f8542e23          	sw	t0,-100(s0)
1000a054:	fb142023          	sw	a7,-96(s0)
1000a058:	fb042223          	sw	a6,-92(s0)
1000a05c:	06c5ee63          	bltu	a1,a2,1000a0d8 <core::str::slice_error_fail_rt+0x124>
1000a060:	06d5ec63          	bltu	a1,a3,1000a0d8 <core::str::slice_error_fail_rt+0x124>
1000a064:	0ec6f163          	bgeu	a3,a2,1000a146 <core::str::slice_error_fail_rt+0x192>
1000a068:	f9040513          	addi	a0,s0,-112
1000a06c:	1000a5b7          	lui	a1,0x1000a
1000a070:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000a074:	f9440613          	addi	a2,s0,-108
1000a078:	f9840813          	addi	a6,s0,-104
1000a07c:	1000b7b7          	lui	a5,0x1000b
1000a080:	9c278793          	addi	a5,a5,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
1000a084:	fa040693          	addi	a3,s0,-96
1000a088:	1000d8b7          	lui	a7,0x1000d
1000a08c:	78888893          	addi	a7,a7,1928 # 1000d788 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.367>
1000a090:	fca42823          	sw	a0,-48(s0)
1000a094:	fcb42a23          	sw	a1,-44(s0)
1000a098:	fcc42c23          	sw	a2,-40(s0)
1000a09c:	fcb42e23          	sw	a1,-36(s0)
1000a0a0:	4511                	li	a0,4
1000a0a2:	fc042423          	sw	zero,-56(s0)
1000a0a6:	ff042023          	sw	a6,-32(s0)
1000a0aa:	fef42223          	sw	a5,-28(s0)
1000a0ae:	fed42423          	sw	a3,-24(s0)
1000a0b2:	fef42623          	sw	a5,-20(s0)
1000a0b6:	fd040593          	addi	a1,s0,-48
1000a0ba:	fb142c23          	sw	a7,-72(s0)
1000a0be:	faa42e23          	sw	a0,-68(s0)
1000a0c2:	fcb42023          	sw	a1,-64(s0)
1000a0c6:	fca42223          	sw	a0,-60(s0)
1000a0ca:	fb840513          	addi	a0,s0,-72
1000a0ce:	85ba                	mv	a1,a4
1000a0d0:	ffffe097          	auipc	ra,0xffffe
1000a0d4:	798080e7          	jalr	1944(ra) # 10008868 <core::panicking::panic_fmt>
1000a0d8:	00c5e363          	bltu	a1,a2,1000a0de <core::str::slice_error_fail_rt+0x12a>
1000a0dc:	8636                	mv	a2,a3
1000a0de:	fac42823          	sw	a2,-80(s0)
1000a0e2:	fb040813          	addi	a6,s0,-80
1000a0e6:	1000a8b7          	lui	a7,0x1000a
1000a0ea:	7f088893          	addi	a7,a7,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000a0ee:	f9840613          	addi	a2,s0,-104
1000a0f2:	1000b6b7          	lui	a3,0x1000b
1000a0f6:	9c268693          	addi	a3,a3,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
1000a0fa:	fa040793          	addi	a5,s0,-96
1000a0fe:	1000e537          	lui	a0,0x1000e
1000a102:	82050513          	addi	a0,a0,-2016 # 1000d820 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.374>
1000a106:	458d                	li	a1,3
1000a108:	fc042423          	sw	zero,-56(s0)
1000a10c:	fd042823          	sw	a6,-48(s0)
1000a110:	fd142a23          	sw	a7,-44(s0)
1000a114:	fcc42c23          	sw	a2,-40(s0)
1000a118:	fcd42e23          	sw	a3,-36(s0)
1000a11c:	fef42023          	sw	a5,-32(s0)
1000a120:	fed42223          	sw	a3,-28(s0)
1000a124:	fd040613          	addi	a2,s0,-48
1000a128:	faa42c23          	sw	a0,-72(s0)
1000a12c:	fab42e23          	sw	a1,-68(s0)
1000a130:	fcc42023          	sw	a2,-64(s0)
1000a134:	fcb42223          	sw	a1,-60(s0)
1000a138:	fb840513          	addi	a0,s0,-72
1000a13c:	85ba                	mv	a1,a4
1000a13e:	ffffe097          	auipc	ra,0xffffe
1000a142:	72a080e7          	jalr	1834(ra) # 10008868 <core::panicking::panic_fmt>
1000a146:	ce19                	beqz	a2,1000a164 <core::str::slice_error_fail_rt+0x1b0>
1000a148:	00b67e63          	bgeu	a2,a1,1000a164 <core::str::slice_error_fail_rt+0x1b0>
1000a14c:	962a                	add	a2,a2,a0
1000a14e:	00060683          	lb	a3,0(a2)
1000a152:	fbf00793          	li	a5,-65
1000a156:	f9440613          	addi	a2,s0,-108
1000a15a:	00d7c463          	blt	a5,a3,1000a162 <core::str::slice_error_fail_rt+0x1ae>
1000a15e:	f9040613          	addi	a2,s0,-112
1000a162:	4214                	lw	a3,0(a2)
1000a164:	fad42423          	sw	a3,-88(s0)
1000a168:	862e                	mv	a2,a1
1000a16a:	02b6fa63          	bgeu	a3,a1,1000a19e <core::str::slice_error_fail_rt+0x1ea>
1000a16e:	ffd68613          	addi	a2,a3,-3
1000a172:	00c6b7b3          	sltu	a5,a3,a2
1000a176:	17fd                	addi	a5,a5,-1
1000a178:	00c7f833          	and	a6,a5,a2
1000a17c:	00168793          	addi	a5,a3,1
1000a180:	1507ea63          	bltu	a5,a6,1000a2d4 <core::str::slice_error_fail_rt+0x320>
1000a184:	41078633          	sub	a2,a5,a6
1000a188:	96aa                	add	a3,a3,a0
1000a18a:	fc000893          	li	a7,-64
1000a18e:	c619                	beqz	a2,1000a19c <core::str::slice_error_fail_rt+0x1e8>
1000a190:	00068783          	lb	a5,0(a3)
1000a194:	167d                	addi	a2,a2,-1
1000a196:	16fd                	addi	a3,a3,-1
1000a198:	ff17cbe3          	blt	a5,a7,1000a18e <core::str::slice_error_fail_rt+0x1da>
1000a19c:	9642                	add	a2,a2,a6
1000a19e:	00c506b3          	add	a3,a0,a2
1000a1a2:	ea01                	bnez	a2,1000a1b2 <core::str::slice_error_fail_rt+0x1fe>
1000a1a4:	02b61063          	bne	a2,a1,1000a1c4 <core::str::slice_error_fail_rt+0x210>
1000a1a8:	853a                	mv	a0,a4
1000a1aa:	ffffe097          	auipc	ra,0xffffe
1000a1ae:	64c080e7          	jalr	1612(ra) # 100087f6 <core::option::unwrap_failed>
1000a1b2:	02b67363          	bgeu	a2,a1,1000a1d8 <core::str::slice_error_fail_rt+0x224>
1000a1b6:	00068803          	lb	a6,0(a3)
1000a1ba:	fbf00793          	li	a5,-65
1000a1be:	ff07c3e3          	blt	a5,a6,1000a1a4 <core::str::slice_error_fail_rt+0x1f0>
1000a1c2:	a829                	j	1000a1dc <core::str::slice_error_fail_rt+0x228>
1000a1c4:	00068583          	lb	a1,0(a3)
1000a1c8:	0ff5f513          	zext.b	a0,a1
1000a1cc:	0005cd63          	bltz	a1,1000a1e6 <core::str::slice_error_fail_rt+0x232>
1000a1d0:	faa42623          	sw	a0,-84(s0)
1000a1d4:	4505                	li	a0,1
1000a1d6:	a061                	j	1000a25e <core::str::slice_error_fail_rt+0x2aa>
1000a1d8:	fcb606e3          	beq	a2,a1,1000a1a4 <core::str::slice_error_fail_rt+0x1f0>
1000a1dc:	86ae                	mv	a3,a1
1000a1de:	00000097          	auipc	ra,0x0
1000a1e2:	dc6080e7          	jalr	-570(ra) # 10009fa4 <core::str::slice_error_fail>
1000a1e6:	0016c783          	lbu	a5,1(a3)
1000a1ea:	01f57593          	andi	a1,a0,31
1000a1ee:	0df00813          	li	a6,223
1000a1f2:	03f7f793          	andi	a5,a5,63
1000a1f6:	02a87c63          	bgeu	a6,a0,1000a22e <core::str::slice_error_fail_rt+0x27a>
1000a1fa:	0026c803          	lbu	a6,2(a3)
1000a1fe:	00679893          	slli	a7,a5,0x6
1000a202:	03f87793          	andi	a5,a6,63
1000a206:	0f000813          	li	a6,240
1000a20a:	00f8e7b3          	or	a5,a7,a5
1000a20e:	03056463          	bltu	a0,a6,1000a236 <core::str::slice_error_fail_rt+0x282>
1000a212:	0036c503          	lbu	a0,3(a3)
1000a216:	05f6                	slli	a1,a1,0x1d
1000a218:	079a                	slli	a5,a5,0x6
1000a21a:	81ad                	srli	a1,a1,0xb
1000a21c:	03f57513          	andi	a0,a0,63
1000a220:	8d5d                	or	a0,a0,a5
1000a222:	8d4d                	or	a0,a0,a1
1000a224:	001105b7          	lui	a1,0x110
1000a228:	f8b500e3          	beq	a0,a1,1000a1a8 <core::str::slice_error_fail_rt+0x1f4>
1000a22c:	a801                	j	1000a23c <core::str::slice_error_fail_rt+0x288>
1000a22e:	00659513          	slli	a0,a1,0x6
1000a232:	8d5d                	or	a0,a0,a5
1000a234:	a021                	j	1000a23c <core::str::slice_error_fail_rt+0x288>
1000a236:	00c59513          	slli	a0,a1,0xc
1000a23a:	8d5d                	or	a0,a0,a5
1000a23c:	08000593          	li	a1,128
1000a240:	faa42623          	sw	a0,-84(s0)
1000a244:	00b57463          	bgeu	a0,a1,1000a24c <core::str::slice_error_fail_rt+0x298>
1000a248:	4505                	li	a0,1
1000a24a:	a811                	j	1000a25e <core::str::slice_error_fail_rt+0x2aa>
1000a24c:	00b55593          	srli	a1,a0,0xb
1000a250:	e199                	bnez	a1,1000a256 <core::str::slice_error_fail_rt+0x2a2>
1000a252:	4509                	li	a0,2
1000a254:	a029                	j	1000a25e <core::str::slice_error_fail_rt+0x2aa>
1000a256:	8141                	srli	a0,a0,0x10
1000a258:	00a03533          	snez	a0,a0
1000a25c:	050d                	addi	a0,a0,3
1000a25e:	9532                	add	a0,a0,a2
1000a260:	fa840813          	addi	a6,s0,-88
1000a264:	1000a3b7          	lui	t2,0x1000a
1000a268:	7f038393          	addi	t2,t2,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000a26c:	fac40e13          	addi	t3,s0,-84
1000a270:	1000a5b7          	lui	a1,0x1000a
1000a274:	b4658593          	addi	a1,a1,-1210 # 10009b46 <<char as core::fmt::Debug>::fmt>
1000a278:	fb040893          	addi	a7,s0,-80
1000a27c:	100082b7          	lui	t0,0x10008
1000a280:	30428293          	addi	t0,t0,772 # 10008304 <<core::ops::range::Range<Idx> as core::fmt::Debug>::fmt>
1000a284:	f9840313          	addi	t1,s0,-104
1000a288:	1000b6b7          	lui	a3,0x1000b
1000a28c:	9c268693          	addi	a3,a3,-1598 # 1000a9c2 <<&T as core::fmt::Display>::fmt>
1000a290:	fa040793          	addi	a5,s0,-96
1000a294:	fac42823          	sw	a2,-80(s0)
1000a298:	faa42a23          	sw	a0,-76(s0)
1000a29c:	1000d537          	lui	a0,0x1000d
1000a2a0:	7e050513          	addi	a0,a0,2016 # 1000d7e0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.372>
1000a2a4:	fd042823          	sw	a6,-48(s0)
1000a2a8:	fc742a23          	sw	t2,-44(s0)
1000a2ac:	fdc42c23          	sw	t3,-40(s0)
1000a2b0:	fcb42e23          	sw	a1,-36(s0)
1000a2b4:	4595                	li	a1,5
1000a2b6:	fc042423          	sw	zero,-56(s0)
1000a2ba:	ff142023          	sw	a7,-32(s0)
1000a2be:	fe542223          	sw	t0,-28(s0)
1000a2c2:	fe642423          	sw	t1,-24(s0)
1000a2c6:	fed42623          	sw	a3,-20(s0)
1000a2ca:	fef42823          	sw	a5,-16(s0)
1000a2ce:	fed42a23          	sw	a3,-12(s0)
1000a2d2:	bd89                	j	1000a124 <core::str::slice_error_fail_rt+0x170>
1000a2d4:	1000e637          	lui	a2,0x1000e
1000a2d8:	83860613          	addi	a2,a2,-1992 # 1000d838 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.375>
1000a2dc:	8542                	mv	a0,a6
1000a2de:	85be                	mv	a1,a5
1000a2e0:	00000097          	auipc	ra,0x0
1000a2e4:	8fe080e7          	jalr	-1794(ra) # 10009bde <core::slice::index::slice_index_order_fail>

1000a2e8 <core::unicode::printable::check>:
1000a2e8:	1141                	addi	sp,sp,-16
1000a2ea:	c606                	sw	ra,12(sp)
1000a2ec:	c422                	sw	s0,8(sp)
1000a2ee:	0800                	addi	s0,sp,16
1000a2f0:	4281                	li	t0,0
1000a2f2:	00855313          	srli	t1,a0,0x8
1000a2f6:	0606                	slli	a2,a2,0x1
1000a2f8:	00c583b3          	add	t2,a1,a2
1000a2fc:	0ff57e13          	zext.b	t3,a0
1000a300:	0005ce83          	lbu	t4,0(a1)
1000a304:	0015c603          	lbu	a2,1(a1)
1000a308:	0589                	addi	a1,a1,2
1000a30a:	00c288b3          	add	a7,t0,a2
1000a30e:	006e9f63          	bne	t4,t1,1000a32c <core::unicode::printable::check+0x44>
1000a312:	0658ed63          	bltu	a7,t0,1000a38c <core::unicode::printable::check+0xa4>
1000a316:	09176563          	bltu	a4,a7,1000a3a0 <core::unicode::printable::check+0xb8>
1000a31a:	92b6                	add	t0,t0,a3
1000a31c:	ca11                	beqz	a2,1000a330 <core::unicode::printable::check+0x48>
1000a31e:	0002ce83          	lbu	t4,0(t0)
1000a322:	0285                	addi	t0,t0,1
1000a324:	167d                	addi	a2,a2,-1
1000a326:	ffce9be3          	bne	t4,t3,1000a31c <core::unicode::printable::check+0x34>
1000a32a:	a899                	j	1000a380 <core::unicode::printable::check+0x98>
1000a32c:	01d36563          	bltu	t1,t4,1000a336 <core::unicode::printable::check+0x4e>
1000a330:	82c6                	mv	t0,a7
1000a332:	fc7597e3          	bne	a1,t2,1000a300 <core::unicode::printable::check+0x18>
1000a336:	983e                	add	a6,a6,a5
1000a338:	4585                	li	a1,1
1000a33a:	00078703          	lb	a4,0(a5)
1000a33e:	00178693          	addi	a3,a5,1
1000a342:	0ff77613          	zext.b	a2,a4
1000a346:	00074763          	bltz	a4,1000a354 <core::unicode::printable::check+0x6c>
1000a34a:	87b6                	mv	a5,a3
1000a34c:	8d11                	sub	a0,a0,a2
1000a34e:	00055f63          	bgez	a0,1000a36c <core::unicode::printable::check+0x84>
1000a352:	a00d                	j	1000a374 <core::unicode::printable::check+0x8c>
1000a354:	07068063          	beq	a3,a6,1000a3b4 <core::unicode::printable::check+0xcc>
1000a358:	0017c683          	lbu	a3,1(a5)
1000a35c:	0789                	addi	a5,a5,2
1000a35e:	07f67613          	andi	a2,a2,127
1000a362:	0622                	slli	a2,a2,0x8
1000a364:	8e55                	or	a2,a2,a3
1000a366:	8d11                	sub	a0,a0,a2
1000a368:	00054663          	bltz	a0,1000a374 <core::unicode::printable::check+0x8c>
1000a36c:	0015c593          	xori	a1,a1,1
1000a370:	fd0795e3          	bne	a5,a6,1000a33a <core::unicode::printable::check+0x52>
1000a374:	0015f513          	andi	a0,a1,1
1000a378:	40b2                	lw	ra,12(sp)
1000a37a:	4422                	lw	s0,8(sp)
1000a37c:	0141                	addi	sp,sp,16
1000a37e:	8082                	ret
1000a380:	00107513          	andi	a0,zero,1
1000a384:	40b2                	lw	ra,12(sp)
1000a386:	4422                	lw	s0,8(sp)
1000a388:	0141                	addi	sp,sp,16
1000a38a:	8082                	ret
1000a38c:	1000e637          	lui	a2,0x1000e
1000a390:	88060613          	addi	a2,a2,-1920 # 1000d880 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
1000a394:	8516                	mv	a0,t0
1000a396:	85c6                	mv	a1,a7
1000a398:	00000097          	auipc	ra,0x0
1000a39c:	846080e7          	jalr	-1978(ra) # 10009bde <core::slice::index::slice_index_order_fail>
1000a3a0:	1000e637          	lui	a2,0x1000e
1000a3a4:	88060613          	addi	a2,a2,-1920 # 1000d880 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.391>
1000a3a8:	8546                	mv	a0,a7
1000a3aa:	85ba                	mv	a1,a4
1000a3ac:	00000097          	auipc	ra,0x0
1000a3b0:	822080e7          	jalr	-2014(ra) # 10009bce <core::slice::index::slice_end_index_len_fail>
1000a3b4:	1000e537          	lui	a0,0x1000e
1000a3b8:	87050513          	addi	a0,a0,-1936 # 1000d870 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.390>
1000a3bc:	ffffe097          	auipc	ra,0xffffe
1000a3c0:	43a080e7          	jalr	1082(ra) # 100087f6 <core::option::unwrap_failed>

1000a3c4 <core::unicode::printable::is_printable>:
1000a3c4:	02000593          	li	a1,32
1000a3c8:	00b57463          	bgeu	a0,a1,1000a3d0 <core::unicode::printable::is_printable+0xc>
1000a3cc:	4501                	li	a0,0
1000a3ce:	8082                	ret
1000a3d0:	07f00593          	li	a1,127
1000a3d4:	00b57463          	bgeu	a0,a1,1000a3dc <core::unicode::printable::is_printable+0x18>
1000a3d8:	4505                	li	a0,1
1000a3da:	8082                	ret
1000a3dc:	01055593          	srli	a1,a0,0x10
1000a3e0:	e98d                	bnez	a1,1000a412 <core::unicode::printable::is_printable+0x4e>
1000a3e2:	0542                	slli	a0,a0,0x10
1000a3e4:	1000e5b7          	lui	a1,0x1000e
1000a3e8:	b9e58593          	addi	a1,a1,-1122 # 1000db9e <.Lanon.1b4e28b1059549e46edceb9a00cf0822.395>
1000a3ec:	1000e6b7          	lui	a3,0x1000e
1000a3f0:	bee68693          	addi	a3,a3,-1042 # 1000dbee <.Lanon.1b4e28b1059549e46edceb9a00cf0822.396>
1000a3f4:	1000e7b7          	lui	a5,0x1000e
1000a3f8:	d1078793          	addi	a5,a5,-752 # 1000dd10 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.397>
1000a3fc:	02800613          	li	a2,40
1000a400:	12200713          	li	a4,290
1000a404:	8141                	srli	a0,a0,0x10
1000a406:	12900813          	li	a6,297
1000a40a:	00000317          	auipc	t1,0x0
1000a40e:	ede30067          	jr	-290(t1) # 1000a2e8 <core::unicode::printable::check>
1000a412:	01155593          	srli	a1,a0,0x11
1000a416:	e98d                	bnez	a1,1000a448 <core::unicode::printable::is_printable+0x84>
1000a418:	0542                	slli	a0,a0,0x10
1000a41a:	1000e5b7          	lui	a1,0x1000e
1000a41e:	89058593          	addi	a1,a1,-1904 # 1000d890 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.392>
1000a422:	1000e6b7          	lui	a3,0x1000e
1000a426:	8e868693          	addi	a3,a3,-1816 # 1000d8e8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.393>
1000a42a:	1000e7b7          	lui	a5,0x1000e
1000a42e:	9b878793          	addi	a5,a5,-1608 # 1000d9b8 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.394>
1000a432:	02c00613          	li	a2,44
1000a436:	0d000713          	li	a4,208
1000a43a:	8141                	srli	a0,a0,0x10
1000a43c:	1e600813          	li	a6,486
1000a440:	00000317          	auipc	t1,0x0
1000a444:	ea830067          	jr	-344(t1) # 1000a2e8 <core::unicode::printable::check>
1000a448:	1141                	addi	sp,sp,-16
1000a44a:	c606                	sw	ra,12(sp)
1000a44c:	c422                	sw	s0,8(sp)
1000a44e:	c226                	sw	s1,4(sp)
1000a450:	0800                	addi	s0,sp,16
1000a452:	00200837          	lui	a6,0x200
1000a456:	0002a8b7          	lui	a7,0x2a
1000a45a:	fffd52b7          	lui	t0,0xfffd5
1000a45e:	fffd3337          	lui	t1,0xfffd3
1000a462:	fffd1f37          	lui	t5,0xfffd1
1000a466:	fffd03b7          	lui	t2,0xfffd0
1000a46a:	fffcfe37          	lui	t3,0xfffcf
1000a46e:	fff20eb7          	lui	t4,0xfff20
1000a472:	000e0fb7          	lui	t6,0xe0
1000a476:	1801                	addi	a6,a6,-32 # 1fffe0 <.Lline_table_start0+0x1b77df>
1000a478:	6e088593          	addi	a1,a7,1760 # 2a6e0 <.Lline_table_start0+0xc3d2>
1000a47c:	8c028493          	addi	s1,t0,-1856 # fffd48c0 <__sstack+0xeff948c0>
1000a480:	15030293          	addi	t0,t1,336 # fffd3150 <__sstack+0xeff93150>
1000a484:	010577b3          	and	a5,a0,a6
1000a488:	00b7c8b3          	xor	a7,a5,a1
1000a48c:	410f0793          	addi	a5,t5,1040 # fffd1410 <__sstack+0xeff91410>
1000a490:	800f0713          	addi	a4,t5,-2048
1000a494:	93aa                	add	t2,t2,a0
1000a496:	cb0e0593          	addi	a1,t3,-848 # fffcecb0 <__sstack+0xeff8ecb0>
1000a49a:	f00e8693          	addi	a3,t4,-256 # fff1ff00 <__sstack+0xefedff00>
1000a49e:	1f0f8613          	addi	a2,t6,496 # e01f0 <.Lline_table_start0+0x979ef>
1000a4a2:	94aa                	add	s1,s1,a0
1000a4a4:	0879                	addi	a6,a6,30
1000a4a6:	92aa                	add	t0,t0,a0
1000a4a8:	97aa                	add	a5,a5,a0
1000a4aa:	972a                	add	a4,a4,a0
1000a4ac:	95aa                	add	a1,a1,a0
1000a4ae:	96aa                	add	a3,a3,a0
1000a4b0:	00c53333          	sltu	t1,a0,a2
1000a4b4:	01057533          	and	a0,a0,a6
1000a4b8:	767d                	lui	a2,0xfffff
1000a4ba:	65e60613          	addi	a2,a2,1630 # fffff65e <__sstack+0xeffbf65e>
1000a4be:	00c73633          	sltu	a2,a4,a2
1000a4c2:	fff52737          	lui	a4,0xfff52
1000a4c6:	2b070713          	addi	a4,a4,688 # fff522b0 <__sstack+0xeff122b0>
1000a4ca:	00e6b6b3          	sltu	a3,a3,a4
1000a4ce:	0002c737          	lui	a4,0x2c
1000a4d2:	81e70713          	addi	a4,a4,-2018 # 2b81e <.Lline_table_start0+0xd510>
1000a4d6:	8d39                	xor	a0,a0,a4
1000a4d8:	ff22b713          	sltiu	a4,t0,-14
1000a4dc:	ff17b793          	sltiu	a5,a5,-15
1000a4e0:	8f7d                	and	a4,a4,a5
1000a4e2:	ffb5b593          	sltiu	a1,a1,-5
1000a4e6:	8df5                	and	a1,a1,a3
1000a4e8:	ffa4b693          	sltiu	a3,s1,-6
1000a4ec:	011037b3          	snez	a5,a7
1000a4f0:	8efd                	and	a3,a3,a5
1000a4f2:	8e79                	and	a2,a2,a4
1000a4f4:	00a03533          	snez	a0,a0
1000a4f8:	8d75                	and	a0,a0,a3
1000a4fa:	a1e3b693          	sltiu	a3,t2,-1506
1000a4fe:	8e75                	and	a2,a2,a3
1000a500:	8d71                	and	a0,a0,a2
1000a502:	0065f5b3          	and	a1,a1,t1
1000a506:	8d6d                	and	a0,a0,a1
1000a508:	40b2                	lw	ra,12(sp)
1000a50a:	4422                	lw	s0,8(sp)
1000a50c:	4492                	lw	s1,4(sp)
1000a50e:	0141                	addi	sp,sp,16
1000a510:	8082                	ret

1000a512 <core::alloc::layout::Layout::is_size_align_valid>:
1000a512:	1141                	addi	sp,sp,-16
1000a514:	c606                	sw	ra,12(sp)
1000a516:	c422                	sw	s0,8(sp)
1000a518:	0800                	addi	s0,sp,16
1000a51a:	fff58613          	addi	a2,a1,-1
1000a51e:	800006b7          	lui	a3,0x80000
1000a522:	8e8d                	sub	a3,a3,a1
1000a524:	8db1                	xor	a1,a1,a2
1000a526:	00b635b3          	sltu	a1,a2,a1
1000a52a:	00a6b533          	sltu	a0,a3,a0
1000a52e:	00154513          	xori	a0,a0,1
1000a532:	8d6d                	and	a0,a0,a1
1000a534:	40b2                	lw	ra,12(sp)
1000a536:	4422                	lw	s0,8(sp)
1000a538:	0141                	addi	sp,sp,16
1000a53a:	8082                	ret

1000a53c <core::char::methods::encode_utf8_raw::do_panic::runtime>:
1000a53c:	7171                	addi	sp,sp,-176
1000a53e:	d706                	sw	ra,172(sp)
1000a540:	d522                	sw	s0,168(sp)
1000a542:	1900                	addi	s0,sp,176
1000a544:	8836                	mv	a6,a3
1000a546:	f4a42e23          	sw	a0,-164(s0)
1000a54a:	f6b42023          	sw	a1,-160(s0)
1000a54e:	f6c42223          	sw	a2,-156(s0)
1000a552:	f6040293          	addi	t0,s0,-160
1000a556:	1000a737          	lui	a4,0x1000a
1000a55a:	7f070713          	addi	a4,a4,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000a55e:	f5c40313          	addi	t1,s0,-164
1000a562:	1000a3b7          	lui	t2,0x1000a
1000a566:	78a38393          	addi	t2,t2,1930 # 1000a78a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>
1000a56a:	f6440893          	addi	a7,s0,-156
1000a56e:	4509                	li	a0,2
1000a570:	02000613          	li	a2,32
1000a574:	458d                	li	a1,3
1000a576:	4e11                	li	t3,4
1000a578:	4685                	li	a3,1
1000a57a:	47a1                	li	a5,8
1000a57c:	f8542023          	sw	t0,-128(s0)
1000a580:	f8e42223          	sw	a4,-124(s0)
1000a584:	f8642423          	sw	t1,-120(s0)
1000a588:	f8742623          	sw	t2,-116(s0)
1000a58c:	1000e2b7          	lui	t0,0x1000e
1000a590:	ec028293          	addi	t0,t0,-320 # 1000dec0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.438>
1000a594:	f9142823          	sw	a7,-112(s0)
1000a598:	f8e42a23          	sw	a4,-108(s0)
1000a59c:	f9840713          	addi	a4,s0,-104
1000a5a0:	fdc42223          	sw	t3,-60(s0)
1000a5a4:	fcc42423          	sw	a2,-56(s0)
1000a5a8:	fcd42623          	sw	a3,-52(s0)
1000a5ac:	fcf42823          	sw	a5,-48(s0)
1000a5b0:	f8040693          	addi	a3,s0,-128
1000a5b4:	fcb40a23          	sb	a1,-44(s0)
1000a5b8:	fca42c23          	sw	a0,-40(s0)
1000a5bc:	fea42023          	sw	a0,-32(s0)
1000a5c0:	fec42423          	sw	a2,-24(s0)
1000a5c4:	f8a42c23          	sw	a0,-104(s0)
1000a5c8:	faa42023          	sw	a0,-96(s0)
1000a5cc:	fac42423          	sw	a2,-88(s0)
1000a5d0:	fa042623          	sw	zero,-84(s0)
1000a5d4:	fa042823          	sw	zero,-80(s0)
1000a5d8:	fab40a23          	sb	a1,-76(s0)
1000a5dc:	faa42c23          	sw	a0,-72(s0)
1000a5e0:	fc042023          	sw	zero,-64(s0)
1000a5e4:	fea42623          	sw	a0,-20(s0)
1000a5e8:	fe042823          	sw	zero,-16(s0)
1000a5ec:	feb40a23          	sb	a1,-12(s0)
1000a5f0:	f6e42c23          	sw	a4,-136(s0)
1000a5f4:	f6b42e23          	sw	a1,-132(s0)
1000a5f8:	f6542423          	sw	t0,-152(s0)
1000a5fc:	f6b42623          	sw	a1,-148(s0)
1000a600:	f6d42823          	sw	a3,-144(s0)
1000a604:	f6b42a23          	sw	a1,-140(s0)
1000a608:	f6840513          	addi	a0,s0,-152
1000a60c:	85c2                	mv	a1,a6
1000a60e:	ffffe097          	auipc	ra,0xffffe
1000a612:	25a080e7          	jalr	602(ra) # 10008868 <core::panicking::panic_fmt>

1000a616 <core::panicking::panic_const::panic_const_add_overflow>:
1000a616:	1101                	addi	sp,sp,-32
1000a618:	ce06                	sw	ra,28(sp)
1000a61a:	cc22                	sw	s0,24(sp)
1000a61c:	1000                	addi	s0,sp,32
1000a61e:	85aa                	mv	a1,a0
1000a620:	1000d537          	lui	a0,0x1000d
1000a624:	39850513          	addi	a0,a0,920 # 1000d398 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.125>
1000a628:	4605                	li	a2,1
1000a62a:	fe042823          	sw	zero,-16(s0)
1000a62e:	4691                	li	a3,4
1000a630:	fea42023          	sw	a0,-32(s0)
1000a634:	fec42223          	sw	a2,-28(s0)
1000a638:	fed42423          	sw	a3,-24(s0)
1000a63c:	fe042623          	sw	zero,-20(s0)
1000a640:	fe040513          	addi	a0,s0,-32
1000a644:	ffffe097          	auipc	ra,0xffffe
1000a648:	224080e7          	jalr	548(ra) # 10008868 <core::panicking::panic_fmt>

1000a64c <core::panicking::panic_const::panic_const_sub_overflow>:
1000a64c:	1101                	addi	sp,sp,-32
1000a64e:	ce06                	sw	ra,28(sp)
1000a650:	cc22                	sw	s0,24(sp)
1000a652:	1000                	addi	s0,sp,32
1000a654:	85aa                	mv	a1,a0
1000a656:	1000d537          	lui	a0,0x1000d
1000a65a:	3c450513          	addi	a0,a0,964 # 1000d3c4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.127>
1000a65e:	4605                	li	a2,1
1000a660:	fe042823          	sw	zero,-16(s0)
1000a664:	4691                	li	a3,4
1000a666:	fea42023          	sw	a0,-32(s0)
1000a66a:	fec42223          	sw	a2,-28(s0)
1000a66e:	fed42423          	sw	a3,-24(s0)
1000a672:	fe042623          	sw	zero,-20(s0)
1000a676:	fe040513          	addi	a0,s0,-32
1000a67a:	ffffe097          	auipc	ra,0xffffe
1000a67e:	1ee080e7          	jalr	494(ra) # 10008868 <core::panicking::panic_fmt>

1000a682 <core::panicking::panic_const::panic_const_shr_overflow>:
1000a682:	1101                	addi	sp,sp,-32
1000a684:	ce06                	sw	ra,28(sp)
1000a686:	cc22                	sw	s0,24(sp)
1000a688:	1000                	addi	s0,sp,32
1000a68a:	85aa                	mv	a1,a0
1000a68c:	1000d537          	lui	a0,0x1000d
1000a690:	3f050513          	addi	a0,a0,1008 # 1000d3f0 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.137>
1000a694:	4605                	li	a2,1
1000a696:	fe042823          	sw	zero,-16(s0)
1000a69a:	4691                	li	a3,4
1000a69c:	fea42023          	sw	a0,-32(s0)
1000a6a0:	fec42223          	sw	a2,-28(s0)
1000a6a4:	fed42423          	sw	a3,-24(s0)
1000a6a8:	fe042623          	sw	zero,-20(s0)
1000a6ac:	fe040513          	addi	a0,s0,-32
1000a6b0:	ffffe097          	auipc	ra,0xffffe
1000a6b4:	1b8080e7          	jalr	440(ra) # 10008868 <core::panicking::panic_fmt>

1000a6b8 <core::panicking::panic_const::panic_const_shl_overflow>:
1000a6b8:	1101                	addi	sp,sp,-32
1000a6ba:	ce06                	sw	ra,28(sp)
1000a6bc:	cc22                	sw	s0,24(sp)
1000a6be:	1000                	addi	s0,sp,32
1000a6c0:	85aa                	mv	a1,a0
1000a6c2:	1000d537          	lui	a0,0x1000d
1000a6c6:	41c50513          	addi	a0,a0,1052 # 1000d41c <.Lanon.1b4e28b1059549e46edceb9a00cf0822.139>
1000a6ca:	4605                	li	a2,1
1000a6cc:	fe042823          	sw	zero,-16(s0)
1000a6d0:	4691                	li	a3,4
1000a6d2:	fea42023          	sw	a0,-32(s0)
1000a6d6:	fec42223          	sw	a2,-28(s0)
1000a6da:	fed42423          	sw	a3,-24(s0)
1000a6de:	fe042623          	sw	zero,-20(s0)
1000a6e2:	fe040513          	addi	a0,s0,-32
1000a6e6:	ffffe097          	auipc	ra,0xffffe
1000a6ea:	182080e7          	jalr	386(ra) # 10008868 <core::panicking::panic_fmt>

1000a6ee <core::panicking::panic_const::panic_const_div_by_zero>:
1000a6ee:	1101                	addi	sp,sp,-32
1000a6f0:	ce06                	sw	ra,28(sp)
1000a6f2:	cc22                	sw	s0,24(sp)
1000a6f4:	1000                	addi	s0,sp,32
1000a6f6:	85aa                	mv	a1,a0
1000a6f8:	1000e537          	lui	a0,0x1000e
1000a6fc:	ef450513          	addi	a0,a0,-268 # 1000def4 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.442>
1000a700:	4605                	li	a2,1
1000a702:	fe042823          	sw	zero,-16(s0)
1000a706:	4691                	li	a3,4
1000a708:	fea42023          	sw	a0,-32(s0)
1000a70c:	fec42223          	sw	a2,-28(s0)
1000a710:	fed42423          	sw	a3,-24(s0)
1000a714:	fe042623          	sw	zero,-20(s0)
1000a718:	fe040513          	addi	a0,s0,-32
1000a71c:	ffffe097          	auipc	ra,0xffffe
1000a720:	14c080e7          	jalr	332(ra) # 10008868 <core::panicking::panic_fmt>

1000a724 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt>:
1000a724:	7175                	addi	sp,sp,-144
1000a726:	c706                	sw	ra,140(sp)
1000a728:	c522                	sw	s0,136(sp)
1000a72a:	0900                	addi	s0,sp,144
1000a72c:	882e                	mv	a6,a1
1000a72e:	4781                	li	a5,0
1000a730:	4108                	lw	a0,0(a0)
1000a732:	ff740593          	addi	a1,s0,-9
1000a736:	4629                	li	a2,10
1000a738:	a809                	j	1000a74a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
1000a73a:	05768693          	addi	a3,a3,87 # 80000057 <__sstack+0x6ffc0057>
1000a73e:	8111                	srli	a0,a0,0x4
1000a740:	00d58023          	sb	a3,0(a1)
1000a744:	0785                	addi	a5,a5,1
1000a746:	15fd                	addi	a1,a1,-1
1000a748:	cd09                	beqz	a0,1000a762 <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x3e>
1000a74a:	00f57693          	andi	a3,a0,15
1000a74e:	fec6f6e3          	bgeu	a3,a2,1000a73a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x16>
1000a752:	03068693          	addi	a3,a3,48
1000a756:	8111                	srli	a0,a0,0x4
1000a758:	00d58023          	sb	a3,0(a1)
1000a75c:	0785                	addi	a5,a5,1
1000a75e:	15fd                	addi	a1,a1,-1
1000a760:	f56d                	bnez	a0,1000a74a <core::fmt::num::<impl core::fmt::LowerHex for i32>::fmt+0x26>
1000a762:	f7840513          	addi	a0,s0,-136
1000a766:	8d1d                	sub	a0,a0,a5
1000a768:	08050713          	addi	a4,a0,128
1000a76c:	1000d637          	lui	a2,0x1000d
1000a770:	55160613          	addi	a2,a2,1361 # 1000d551 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
1000a774:	4585                	li	a1,1
1000a776:	4689                	li	a3,2
1000a778:	8542                	mv	a0,a6
1000a77a:	fffff097          	auipc	ra,0xfffff
1000a77e:	99c080e7          	jalr	-1636(ra) # 10009116 <core::fmt::Formatter::pad_integral>
1000a782:	40ba                	lw	ra,140(sp)
1000a784:	442a                	lw	s0,136(sp)
1000a786:	6149                	addi	sp,sp,144
1000a788:	8082                	ret

1000a78a <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt>:
1000a78a:	7175                	addi	sp,sp,-144
1000a78c:	c706                	sw	ra,140(sp)
1000a78e:	c522                	sw	s0,136(sp)
1000a790:	0900                	addi	s0,sp,144
1000a792:	882e                	mv	a6,a1
1000a794:	4781                	li	a5,0
1000a796:	4108                	lw	a0,0(a0)
1000a798:	ff740593          	addi	a1,s0,-9
1000a79c:	4629                	li	a2,10
1000a79e:	a809                	j	1000a7b0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
1000a7a0:	03768693          	addi	a3,a3,55
1000a7a4:	8111                	srli	a0,a0,0x4
1000a7a6:	00d58023          	sb	a3,0(a1)
1000a7aa:	0785                	addi	a5,a5,1
1000a7ac:	15fd                	addi	a1,a1,-1
1000a7ae:	cd09                	beqz	a0,1000a7c8 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x3e>
1000a7b0:	00f57693          	andi	a3,a0,15
1000a7b4:	fec6f6e3          	bgeu	a3,a2,1000a7a0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x16>
1000a7b8:	03068693          	addi	a3,a3,48
1000a7bc:	8111                	srli	a0,a0,0x4
1000a7be:	00d58023          	sb	a3,0(a1)
1000a7c2:	0785                	addi	a5,a5,1
1000a7c4:	15fd                	addi	a1,a1,-1
1000a7c6:	f56d                	bnez	a0,1000a7b0 <core::fmt::num::<impl core::fmt::UpperHex for i32>::fmt+0x26>
1000a7c8:	f7840513          	addi	a0,s0,-136
1000a7cc:	8d1d                	sub	a0,a0,a5
1000a7ce:	08050713          	addi	a4,a0,128
1000a7d2:	1000d637          	lui	a2,0x1000d
1000a7d6:	55160613          	addi	a2,a2,1361 # 1000d551 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.294>
1000a7da:	4585                	li	a1,1
1000a7dc:	4689                	li	a3,2
1000a7de:	8542                	mv	a0,a6
1000a7e0:	fffff097          	auipc	ra,0xfffff
1000a7e4:	936080e7          	jalr	-1738(ra) # 10009116 <core::fmt::Formatter::pad_integral>
1000a7e8:	40ba                	lw	ra,140(sp)
1000a7ea:	442a                	lw	s0,136(sp)
1000a7ec:	6149                	addi	sp,sp,144
1000a7ee:	8082                	ret

1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>:
1000a7f0:	1141                	addi	sp,sp,-16
1000a7f2:	c606                	sw	ra,12(sp)
1000a7f4:	c422                	sw	s0,8(sp)
1000a7f6:	0800                	addi	s0,sp,16
1000a7f8:	4108                	lw	a0,0(a0)
1000a7fa:	862e                	mv	a2,a1
1000a7fc:	4585                	li	a1,1
1000a7fe:	40b2                	lw	ra,12(sp)
1000a800:	4422                	lw	s0,8(sp)
1000a802:	0141                	addi	sp,sp,16
1000a804:	00000317          	auipc	t1,0x0
1000a808:	03630067          	jr	54(t1) # 1000a83a <core::fmt::num::imp::<impl u32>::_fmt>

1000a80c <core::fmt::num::imp::<impl core::fmt::Display for i32>::fmt>:
1000a80c:	1141                	addi	sp,sp,-16
1000a80e:	c606                	sw	ra,12(sp)
1000a810:	c422                	sw	s0,8(sp)
1000a812:	0800                	addi	s0,sp,16
1000a814:	4108                	lw	a0,0(a0)
1000a816:	41f55613          	srai	a2,a0,0x1f
1000a81a:	fff54693          	not	a3,a0
1000a81e:	8d31                	xor	a0,a0,a2
1000a820:	8d11                	sub	a0,a0,a2
1000a822:	01f6d613          	srli	a2,a3,0x1f
1000a826:	86ae                	mv	a3,a1
1000a828:	85b2                	mv	a1,a2
1000a82a:	8636                	mv	a2,a3
1000a82c:	40b2                	lw	ra,12(sp)
1000a82e:	4422                	lw	s0,8(sp)
1000a830:	0141                	addi	sp,sp,16
1000a832:	00000317          	auipc	t1,0x0
1000a836:	00830067          	jr	8(t1) # 1000a83a <core::fmt::num::imp::<impl u32>::_fmt>

1000a83a <core::fmt::num::imp::<impl u32>::_fmt>:
1000a83a:	7139                	addi	sp,sp,-64
1000a83c:	de06                	sw	ra,60(sp)
1000a83e:	dc22                	sw	s0,56(sp)
1000a840:	da26                	sw	s1,52(sp)
1000a842:	d84a                	sw	s2,48(sp)
1000a844:	d64e                	sw	s3,44(sp)
1000a846:	d452                	sw	s4,40(sp)
1000a848:	d256                	sw	s5,36(sp)
1000a84a:	d05a                	sw	s6,32(sp)
1000a84c:	ce5e                	sw	s7,28(sp)
1000a84e:	cc62                	sw	s8,24(sp)
1000a850:	ca66                	sw	s9,20(sp)
1000a852:	0080                	addi	s0,sp,64
1000a854:	8832                	mv	a6,a2
1000a856:	3e800613          	li	a2,1000
1000a85a:	1000deb7          	lui	t4,0x1000d
1000a85e:	553e8e93          	addi	t4,t4,1363 # 1000d553 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.295>
1000a862:	0ac56763          	bltu	a0,a2,1000a910 <core::fmt::num::imp::<impl u32>::_fmt+0xd6>
1000a866:	4781                	li	a5,0
1000a868:	fd040893          	addi	a7,s0,-48
1000a86c:	fd340293          	addi	t0,s0,-45
1000a870:	fd240313          	addi	t1,s0,-46
1000a874:	fd140393          	addi	t2,s0,-47
1000a878:	d1b71637          	lui	a2,0xd1b71
1000a87c:	6689                	lui	a3,0x2
1000a87e:	6705                	lui	a4,0x1
1000a880:	06400e13          	li	t3,100
1000a884:	009894b7          	lui	s1,0x989
1000a888:	75960f13          	addi	t5,a2,1881 # d1b71759 <__sstack+0xc1b31759>
1000a88c:	71068f93          	addi	t6,a3,1808 # 2710 <.Lline_table_start0+0xc4>
1000a890:	47b70913          	addi	s2,a4,1147 # 147b <.Lline_table_start0+0x2d>
1000a894:	67f48993          	addi	s3,s1,1663 # 98967f <.Lline_table_start0+0x940e7e>
1000a898:	8baa                	mv	s7,a0
1000a89a:	8cde                	mv	s9,s7
1000a89c:	03ebb6b3          	mulhu	a3,s7,t5
1000a8a0:	00f88a33          	add	s4,a7,a5
1000a8a4:	00f38ab3          	add	s5,t2,a5
1000a8a8:	00f30b33          	add	s6,t1,a5
1000a8ac:	00f28c33          	add	s8,t0,a5
1000a8b0:	00d6db93          	srli	s7,a3,0xd
1000a8b4:	03fb86b3          	mul	a3,s7,t6
1000a8b8:	40dc84b3          	sub	s1,s9,a3
1000a8bc:	01049693          	slli	a3,s1,0x10
1000a8c0:	82c9                	srli	a3,a3,0x12
1000a8c2:	032686b3          	mul	a3,a3,s2
1000a8c6:	0106d613          	srli	a2,a3,0x10
1000a8ca:	82c5                	srli	a3,a3,0x11
1000a8cc:	03c686b3          	mul	a3,a3,t3
1000a8d0:	7fe67613          	andi	a2,a2,2046
1000a8d4:	8c95                	sub	s1,s1,a3
1000a8d6:	9676                	add	a2,a2,t4
1000a8d8:	04c6                	slli	s1,s1,0x11
1000a8da:	80c1                	srli	s1,s1,0x10
1000a8dc:	94f6                	add	s1,s1,t4
1000a8de:	00064683          	lbu	a3,0(a2)
1000a8e2:	00164603          	lbu	a2,1(a2)
1000a8e6:	0004c703          	lbu	a4,0(s1)
1000a8ea:	0014c483          	lbu	s1,1(s1)
1000a8ee:	00da0023          	sb	a3,0(s4)
1000a8f2:	00ca8023          	sb	a2,0(s5)
1000a8f6:	00eb0023          	sb	a4,0(s6)
1000a8fa:	009c0023          	sb	s1,0(s8)
1000a8fe:	17f1                	addi	a5,a5,-4
1000a900:	f999ede3          	bltu	s3,s9,1000a89a <core::fmt::num::imp::<impl u32>::_fmt+0x60>
1000a904:	00a78693          	addi	a3,a5,10
1000a908:	4625                	li	a2,9
1000a90a:	01766863          	bltu	a2,s7,1000a91a <core::fmt::num::imp::<impl u32>::_fmt+0xe0>
1000a90e:	a0b9                	j	1000a95c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
1000a910:	46a9                	li	a3,10
1000a912:	8baa                	mv	s7,a0
1000a914:	4625                	li	a2,9
1000a916:	04a67363          	bgeu	a2,a0,1000a95c <core::fmt::num::imp::<impl u32>::_fmt+0x122>
1000a91a:	010b9613          	slli	a2,s7,0x10
1000a91e:	6705                	lui	a4,0x1
1000a920:	06400893          	li	a7,100
1000a924:	fca40293          	addi	t0,s0,-54
1000a928:	8249                	srli	a2,a2,0x12
1000a92a:	47b70713          	addi	a4,a4,1147 # 147b <.Lline_table_start0+0x2d>
1000a92e:	00d284b3          	add	s1,t0,a3
1000a932:	02e60633          	mul	a2,a2,a4
1000a936:	8245                	srli	a2,a2,0x11
1000a938:	03160733          	mul	a4,a2,a7
1000a93c:	40eb8733          	sub	a4,s7,a4
1000a940:	0746                	slli	a4,a4,0x11
1000a942:	8341                	srli	a4,a4,0x10
1000a944:	9776                	add	a4,a4,t4
1000a946:	00074783          	lbu	a5,0(a4)
1000a94a:	00174703          	lbu	a4,1(a4)
1000a94e:	16f9                	addi	a3,a3,-2
1000a950:	92b6                	add	t0,t0,a3
1000a952:	00f28023          	sb	a5,0(t0)
1000a956:	fee48fa3          	sb	a4,-1(s1)
1000a95a:	8bb2                	mv	s7,a2
1000a95c:	c119                	beqz	a0,1000a962 <core::fmt::num::imp::<impl u32>::_fmt+0x128>
1000a95e:	000b8e63          	beqz	s7,1000a97a <core::fmt::num::imp::<impl u32>::_fmt+0x140>
1000a962:	0b86                	slli	s7,s7,0x1
1000a964:	01ebf513          	andi	a0,s7,30
1000a968:	9576                	add	a0,a0,t4
1000a96a:	00154503          	lbu	a0,1(a0)
1000a96e:	16fd                	addi	a3,a3,-1
1000a970:	fca40613          	addi	a2,s0,-54
1000a974:	9636                	add	a2,a2,a3
1000a976:	00a60023          	sb	a0,0(a2)
1000a97a:	47a9                	li	a5,10
1000a97c:	fca40713          	addi	a4,s0,-54
1000a980:	8f95                	sub	a5,a5,a3
1000a982:	9736                	add	a4,a4,a3
1000a984:	4605                	li	a2,1
1000a986:	8542                	mv	a0,a6
1000a988:	4681                	li	a3,0
1000a98a:	ffffe097          	auipc	ra,0xffffe
1000a98e:	78c080e7          	jalr	1932(ra) # 10009116 <core::fmt::Formatter::pad_integral>
1000a992:	50f2                	lw	ra,60(sp)
1000a994:	5462                	lw	s0,56(sp)
1000a996:	54d2                	lw	s1,52(sp)
1000a998:	5942                	lw	s2,48(sp)
1000a99a:	59b2                	lw	s3,44(sp)
1000a99c:	5a22                	lw	s4,40(sp)
1000a99e:	5a92                	lw	s5,36(sp)
1000a9a0:	5b02                	lw	s6,32(sp)
1000a9a2:	4bf2                	lw	s7,28(sp)
1000a9a4:	4c62                	lw	s8,24(sp)
1000a9a6:	4cd2                	lw	s9,20(sp)
1000a9a8:	6121                	addi	sp,sp,64
1000a9aa:	8082                	ret

1000a9ac <<&T as core::fmt::Debug>::fmt>:
1000a9ac:	1141                	addi	sp,sp,-16
1000a9ae:	c606                	sw	ra,12(sp)
1000a9b0:	c422                	sw	s0,8(sp)
1000a9b2:	0800                	addi	s0,sp,16
1000a9b4:	4150                	lw	a2,4(a0)
1000a9b6:	4108                	lw	a0,0(a0)
1000a9b8:	465c                	lw	a5,12(a2)
1000a9ba:	40b2                	lw	ra,12(sp)
1000a9bc:	4422                	lw	s0,8(sp)
1000a9be:	0141                	addi	sp,sp,16
1000a9c0:	8782                	jr	a5

1000a9c2 <<&T as core::fmt::Display>::fmt>:
1000a9c2:	1141                	addi	sp,sp,-16
1000a9c4:	c606                	sw	ra,12(sp)
1000a9c6:	c422                	sw	s0,8(sp)
1000a9c8:	0800                	addi	s0,sp,16
1000a9ca:	4114                	lw	a3,0(a0)
1000a9cc:	4150                	lw	a2,4(a0)
1000a9ce:	852e                	mv	a0,a1
1000a9d0:	85b6                	mv	a1,a3
1000a9d2:	40b2                	lw	ra,12(sp)
1000a9d4:	4422                	lw	s0,8(sp)
1000a9d6:	0141                	addi	sp,sp,16
1000a9d8:	fffff317          	auipc	t1,0xfffff
1000a9dc:	9be30067          	jr	-1602(t1) # 10009396 <core::fmt::Formatter::pad>

1000a9e0 <core::slice::index::slice_end_index_len_fail::do_panic::runtime>:
1000a9e0:	7139                	addi	sp,sp,-64
1000a9e2:	de06                	sw	ra,60(sp)
1000a9e4:	dc22                	sw	s0,56(sp)
1000a9e6:	0080                	addi	s0,sp,64
1000a9e8:	fca42423          	sw	a0,-56(s0)
1000a9ec:	fcb42623          	sw	a1,-52(s0)
1000a9f0:	fc840513          	addi	a0,s0,-56
1000a9f4:	1000a5b7          	lui	a1,0x1000a
1000a9f8:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000a9fc:	fcc40693          	addi	a3,s0,-52
1000aa00:	1000e737          	lui	a4,0x1000e
1000aa04:	f2070713          	addi	a4,a4,-224 # 1000df20 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.477>
1000aa08:	4789                	li	a5,2
1000aa0a:	fe042023          	sw	zero,-32(s0)
1000aa0e:	fea42423          	sw	a0,-24(s0)
1000aa12:	feb42623          	sw	a1,-20(s0)
1000aa16:	fed42823          	sw	a3,-16(s0)
1000aa1a:	feb42a23          	sw	a1,-12(s0)
1000aa1e:	fe840513          	addi	a0,s0,-24
1000aa22:	fce42823          	sw	a4,-48(s0)
1000aa26:	fcf42a23          	sw	a5,-44(s0)
1000aa2a:	fca42c23          	sw	a0,-40(s0)
1000aa2e:	fcf42e23          	sw	a5,-36(s0)
1000aa32:	fd040513          	addi	a0,s0,-48
1000aa36:	85b2                	mv	a1,a2
1000aa38:	ffffe097          	auipc	ra,0xffffe
1000aa3c:	e30080e7          	jalr	-464(ra) # 10008868 <core::panicking::panic_fmt>

1000aa40 <core::slice::index::slice_index_order_fail::do_panic::runtime>:
1000aa40:	7139                	addi	sp,sp,-64
1000aa42:	de06                	sw	ra,60(sp)
1000aa44:	dc22                	sw	s0,56(sp)
1000aa46:	0080                	addi	s0,sp,64
1000aa48:	fca42423          	sw	a0,-56(s0)
1000aa4c:	fcb42623          	sw	a1,-52(s0)
1000aa50:	fc840513          	addi	a0,s0,-56
1000aa54:	1000a5b7          	lui	a1,0x1000a
1000aa58:	7f058593          	addi	a1,a1,2032 # 1000a7f0 <core::fmt::num::imp::<impl core::fmt::Display for u32>::fmt>
1000aa5c:	fcc40693          	addi	a3,s0,-52
1000aa60:	1000e737          	lui	a4,0x1000e
1000aa64:	f5470713          	addi	a4,a4,-172 # 1000df54 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.480>
1000aa68:	4789                	li	a5,2
1000aa6a:	fe042023          	sw	zero,-32(s0)
1000aa6e:	fea42423          	sw	a0,-24(s0)
1000aa72:	feb42623          	sw	a1,-20(s0)
1000aa76:	fed42823          	sw	a3,-16(s0)
1000aa7a:	feb42a23          	sw	a1,-12(s0)
1000aa7e:	fe840513          	addi	a0,s0,-24
1000aa82:	fce42823          	sw	a4,-48(s0)
1000aa86:	fcf42a23          	sw	a5,-44(s0)
1000aa8a:	fca42c23          	sw	a0,-40(s0)
1000aa8e:	fcf42e23          	sw	a5,-36(s0)
1000aa92:	fd040513          	addi	a0,s0,-48
1000aa96:	85b2                	mv	a1,a2
1000aa98:	ffffe097          	auipc	ra,0xffffe
1000aa9c:	dd0080e7          	jalr	-560(ra) # 10008868 <core::panicking::panic_fmt>

1000aaa0 <core::unicode::unicode_data::grapheme_extend::lookup_slow>:
1000aaa0:	1141                	addi	sp,sp,-16
1000aaa2:	c606                	sw	ra,12(sp)
1000aaa4:	c422                	sw	s0,8(sp)
1000aaa6:	0800                	addi	s0,sp,16
1000aaa8:	6649                	lui	a2,0x12
1000aaaa:	1000e5b7          	lui	a1,0x1000e
1000aaae:	f6458593          	addi	a1,a1,-156 # 1000df64 <core::unicode::unicode_data::grapheme_extend::SHORT_OFFSET_RUNS>
1000aab2:	82f60613          	addi	a2,a2,-2001 # 1182f <.Ldebug_info0+0x147a>
1000aab6:	00c53633          	sltu	a2,a0,a2
1000aaba:	167d                	addi	a2,a2,-1
1000aabc:	8a45                	andi	a2,a2,17
1000aabe:	00261693          	slli	a3,a2,0x2
1000aac2:	96ae                	add	a3,a3,a1
1000aac4:	5294                	lw	a3,32(a3)
1000aac6:	00b51713          	slli	a4,a0,0xb
1000aaca:	06ae                	slli	a3,a3,0xb
1000aacc:	00d736b3          	sltu	a3,a4,a3
1000aad0:	0016c693          	xori	a3,a3,1
1000aad4:	068e                	slli	a3,a3,0x3
1000aad6:	8e55                	or	a2,a2,a3
1000aad8:	00261693          	slli	a3,a2,0x2
1000aadc:	96ae                	add	a3,a3,a1
1000aade:	4a94                	lw	a3,16(a3)
1000aae0:	06ae                	slli	a3,a3,0xb
1000aae2:	00d736b3          	sltu	a3,a4,a3
1000aae6:	0016c693          	xori	a3,a3,1
1000aaea:	068a                	slli	a3,a3,0x2
1000aaec:	8e55                	or	a2,a2,a3
1000aaee:	00261693          	slli	a3,a2,0x2
1000aaf2:	96ae                	add	a3,a3,a1
1000aaf4:	4694                	lw	a3,8(a3)
1000aaf6:	06ae                	slli	a3,a3,0xb
1000aaf8:	00d736b3          	sltu	a3,a4,a3
1000aafc:	0016c693          	xori	a3,a3,1
1000ab00:	0686                	slli	a3,a3,0x1
1000ab02:	8e55                	or	a2,a2,a3
1000ab04:	00261693          	slli	a3,a2,0x2
1000ab08:	96ae                	add	a3,a3,a1
1000ab0a:	42d4                	lw	a3,4(a3)
1000ab0c:	06ae                	slli	a3,a3,0xb
1000ab0e:	00d736b3          	sltu	a3,a4,a3
1000ab12:	0016c693          	xori	a3,a3,1
1000ab16:	9636                	add	a2,a2,a3
1000ab18:	00261693          	slli	a3,a2,0x2
1000ab1c:	96ae                	add	a3,a3,a1
1000ab1e:	42d4                	lw	a3,4(a3)
1000ab20:	06ae                	slli	a3,a3,0xb
1000ab22:	00d736b3          	sltu	a3,a4,a3
1000ab26:	0016c693          	xori	a3,a3,1
1000ab2a:	9636                	add	a2,a2,a3
1000ab2c:	00261693          	slli	a3,a2,0x2
1000ab30:	96ae                	add	a3,a3,a1
1000ab32:	4294                	lw	a3,0(a3)
1000ab34:	06ae                	slli	a3,a3,0xb
1000ab36:	00e6c7b3          	xor	a5,a3,a4
1000ab3a:	00e6b6b3          	sltu	a3,a3,a4
1000ab3e:	0017b713          	seqz	a4,a5
1000ab42:	9636                	add	a2,a2,a3
1000ab44:	00c706b3          	add	a3,a4,a2
1000ab48:	02100613          	li	a2,33
1000ab4c:	08d66b63          	bltu	a2,a3,1000abe2 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x142>
1000ab50:	00269713          	slli	a4,a3,0x2
1000ab54:	972e                	add	a4,a4,a1
1000ab56:	430c                	lw	a1,0(a4)
1000ab58:	0155d793          	srli	a5,a1,0x15
1000ab5c:	00c69563          	bne	a3,a2,1000ab66 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xc6>
1000ab60:	2ef00613          	li	a2,751
1000ab64:	a021                	j	1000ab6c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xcc>
1000ab66:	4350                	lw	a2,4(a4)
1000ab68:	8255                	srli	a2,a2,0x15
1000ab6a:	cab9                	beqz	a3,1000abc0 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x120>
1000ab6c:	ffc72683          	lw	a3,-4(a4)
1000ab70:	06ae                	slli	a3,a3,0xb
1000ab72:	00b6d593          	srli	a1,a3,0xb
1000ab76:	fff7c693          	not	a3,a5
1000ab7a:	96b2                	add	a3,a3,a2
1000ab7c:	ce85                	beqz	a3,1000abb4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
1000ab7e:	2ef00713          	li	a4,751
1000ab82:	86be                	mv	a3,a5
1000ab84:	00f76463          	bltu	a4,a5,1000ab8c <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xec>
1000ab88:	2ef00693          	li	a3,751
1000ab8c:	4701                	li	a4,0
1000ab8e:	8d0d                	sub	a0,a0,a1
1000ab90:	167d                	addi	a2,a2,-1
1000ab92:	1000e837          	lui	a6,0x1000e
1000ab96:	fec80813          	addi	a6,a6,-20 # 1000dfec <core::unicode::unicode_data::grapheme_extend::OFFSETS>
1000ab9a:	02f68963          	beq	a3,a5,1000abcc <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x12c>
1000ab9e:	00f805b3          	add	a1,a6,a5
1000aba2:	0005c583          	lbu	a1,0(a1)
1000aba6:	972e                	add	a4,a4,a1
1000aba8:	00e56663          	bltu	a0,a4,1000abb4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
1000abac:	0785                	addi	a5,a5,1
1000abae:	fef616e3          	bne	a2,a5,1000ab9a <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xfa>
1000abb2:	87b2                	mv	a5,a2
1000abb4:	0017f513          	andi	a0,a5,1
1000abb8:	40b2                	lw	ra,12(sp)
1000abba:	4422                	lw	s0,8(sp)
1000abbc:	0141                	addi	sp,sp,16
1000abbe:	8082                	ret
1000abc0:	4581                	li	a1,0
1000abc2:	fff7c693          	not	a3,a5
1000abc6:	96b2                	add	a3,a3,a2
1000abc8:	fadd                	bnez	a3,1000ab7e <core::unicode::unicode_data::grapheme_extend::lookup_slow+0xde>
1000abca:	b7ed                	j	1000abb4 <core::unicode::unicode_data::grapheme_extend::lookup_slow+0x114>
1000abcc:	1000e637          	lui	a2,0x1000e
1000abd0:	e7460613          	addi	a2,a2,-396 # 1000de74 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.403>
1000abd4:	2ef00593          	li	a1,751
1000abd8:	8536                	mv	a0,a3
1000abda:	ffffe097          	auipc	ra,0xffffe
1000abde:	d7c080e7          	jalr	-644(ra) # 10008956 <core::panicking::panic_bounds_check>
1000abe2:	1000e637          	lui	a2,0x1000e
1000abe6:	e6460613          	addi	a2,a2,-412 # 1000de64 <.Lanon.1b4e28b1059549e46edceb9a00cf0822.402>
1000abea:	02200593          	li	a1,34
1000abee:	8536                	mv	a0,a3
1000abf0:	ffffe097          	auipc	ra,0xffffe
1000abf4:	d66080e7          	jalr	-666(ra) # 10008956 <core::panicking::panic_bounds_check>

1000abf8 <memcpy>:
1000abf8:	1141                	addi	sp,sp,-16
1000abfa:	c606                	sw	ra,12(sp)
1000abfc:	c422                	sw	s0,8(sp)
1000abfe:	0800                	addi	s0,sp,16
1000ac00:	46c1                	li	a3,16
1000ac02:	06d66163          	bltu	a2,a3,1000ac64 <memcpy+0x6c>
1000ac06:	40a006b3          	neg	a3,a0
1000ac0a:	0036f813          	andi	a6,a3,3
1000ac0e:	01050333          	add	t1,a0,a6
1000ac12:	00657d63          	bgeu	a0,t1,1000ac2c <memcpy+0x34>
1000ac16:	87c2                	mv	a5,a6
1000ac18:	86aa                	mv	a3,a0
1000ac1a:	872e                	mv	a4,a1
1000ac1c:	00074883          	lbu	a7,0(a4)
1000ac20:	17fd                	addi	a5,a5,-1
1000ac22:	01168023          	sb	a7,0(a3)
1000ac26:	0685                	addi	a3,a3,1
1000ac28:	0705                	addi	a4,a4,1
1000ac2a:	fbed                	bnez	a5,1000ac1c <memcpy+0x24>
1000ac2c:	95c2                	add	a1,a1,a6
1000ac2e:	410603b3          	sub	t2,a2,a6
1000ac32:	ffc3f793          	andi	a5,t2,-4
1000ac36:	0035f713          	andi	a4,a1,3
1000ac3a:	00f306b3          	add	a3,t1,a5
1000ac3e:	e721                	bnez	a4,1000ac86 <memcpy+0x8e>
1000ac40:	00d37a63          	bgeu	t1,a3,1000ac54 <memcpy+0x5c>
1000ac44:	872e                	mv	a4,a1
1000ac46:	4310                	lw	a2,0(a4)
1000ac48:	00c32023          	sw	a2,0(t1)
1000ac4c:	0311                	addi	t1,t1,4
1000ac4e:	0711                	addi	a4,a4,4
1000ac50:	fed36be3          	bltu	t1,a3,1000ac46 <memcpy+0x4e>
1000ac54:	95be                	add	a1,a1,a5
1000ac56:	0033f613          	andi	a2,t2,3
1000ac5a:	00c68733          	add	a4,a3,a2
1000ac5e:	00e6e863          	bltu	a3,a4,1000ac6e <memcpy+0x76>
1000ac62:	a831                	j	1000ac7e <memcpy+0x86>
1000ac64:	86aa                	mv	a3,a0
1000ac66:	00c50733          	add	a4,a0,a2
1000ac6a:	00e57a63          	bgeu	a0,a4,1000ac7e <memcpy+0x86>
1000ac6e:	0005c703          	lbu	a4,0(a1)
1000ac72:	167d                	addi	a2,a2,-1
1000ac74:	00e68023          	sb	a4,0(a3)
1000ac78:	0685                	addi	a3,a3,1
1000ac7a:	0585                	addi	a1,a1,1
1000ac7c:	fa6d                	bnez	a2,1000ac6e <memcpy+0x76>
1000ac7e:	40b2                	lw	ra,12(sp)
1000ac80:	4422                	lw	s0,8(sp)
1000ac82:	0141                	addi	sp,sp,16
1000ac84:	8082                	ret
1000ac86:	fcd377e3          	bgeu	t1,a3,1000ac54 <memcpy+0x5c>
1000ac8a:	00359613          	slli	a2,a1,0x3
1000ac8e:	ffc5f293          	andi	t0,a1,-4
1000ac92:	01867813          	andi	a6,a2,24
1000ac96:	0002a703          	lw	a4,0(t0)
1000ac9a:	40c00633          	neg	a2,a2
1000ac9e:	01867893          	andi	a7,a2,24
1000aca2:	0291                	addi	t0,t0,4
1000aca4:	0002a603          	lw	a2,0(t0)
1000aca8:	01075e33          	srl	t3,a4,a6
1000acac:	01161733          	sll	a4,a2,a7
1000acb0:	01c76733          	or	a4,a4,t3
1000acb4:	00e32023          	sw	a4,0(t1)
1000acb8:	0311                	addi	t1,t1,4
1000acba:	0291                	addi	t0,t0,4
1000acbc:	8732                	mv	a4,a2
1000acbe:	fed363e3          	bltu	t1,a3,1000aca4 <memcpy+0xac>
1000acc2:	bf49                	j	1000ac54 <memcpy+0x5c>

1000acc4 <memset>:
1000acc4:	1141                	addi	sp,sp,-16
1000acc6:	c606                	sw	ra,12(sp)
1000acc8:	c422                	sw	s0,8(sp)
1000acca:	0800                	addi	s0,sp,16
1000accc:	46c1                	li	a3,16
1000acce:	06d66263          	bltu	a2,a3,1000ad32 <memset+0x6e>
1000acd2:	40a006b3          	neg	a3,a0
1000acd6:	0036f813          	andi	a6,a3,3
1000acda:	01050733          	add	a4,a0,a6
1000acde:	00e57963          	bgeu	a0,a4,1000acf0 <memset+0x2c>
1000ace2:	87c2                	mv	a5,a6
1000ace4:	86aa                	mv	a3,a0
1000ace6:	00b68023          	sb	a1,0(a3)
1000acea:	17fd                	addi	a5,a5,-1
1000acec:	0685                	addi	a3,a3,1
1000acee:	ffe5                	bnez	a5,1000ace6 <memset+0x22>
1000acf0:	41060633          	sub	a2,a2,a6
1000acf4:	ffc67693          	andi	a3,a2,-4
1000acf8:	96ba                	add	a3,a3,a4
1000acfa:	00d77e63          	bgeu	a4,a3,1000ad16 <memset+0x52>
1000acfe:	0ff5f813          	zext.b	a6,a1
1000ad02:	010107b7          	lui	a5,0x1010
1000ad06:	10178793          	addi	a5,a5,257 # 1010101 <.Lline_table_start0+0xfc7900>
1000ad0a:	02f807b3          	mul	a5,a6,a5
1000ad0e:	c31c                	sw	a5,0(a4)
1000ad10:	0711                	addi	a4,a4,4
1000ad12:	fed76ee3          	bltu	a4,a3,1000ad0e <memset+0x4a>
1000ad16:	8a0d                	andi	a2,a2,3
1000ad18:	00c68733          	add	a4,a3,a2
1000ad1c:	00e6f763          	bgeu	a3,a4,1000ad2a <memset+0x66>
1000ad20:	00b68023          	sb	a1,0(a3)
1000ad24:	167d                	addi	a2,a2,-1
1000ad26:	0685                	addi	a3,a3,1
1000ad28:	fe65                	bnez	a2,1000ad20 <memset+0x5c>
1000ad2a:	40b2                	lw	ra,12(sp)
1000ad2c:	4422                	lw	s0,8(sp)
1000ad2e:	0141                	addi	sp,sp,16
1000ad30:	8082                	ret
1000ad32:	86aa                	mv	a3,a0
1000ad34:	00c50733          	add	a4,a0,a2
1000ad38:	fee564e3          	bltu	a0,a4,1000ad20 <memset+0x5c>
1000ad3c:	b7fd                	j	1000ad2a <memset+0x66>
	...

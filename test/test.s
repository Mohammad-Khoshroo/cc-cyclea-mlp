
ASM-C++/test.o:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_stext>:
   0:	00000093          	li	ra,0
   4:	00008113          	mv	sp,ra
   8:	00008193          	mv	gp,ra
   c:	00008213          	mv	tp,ra
  10:	00008293          	mv	t0,ra
  14:	00008313          	mv	t1,ra
  18:	00008393          	mv	t2,ra
  1c:	00008413          	mv	s0,ra
  20:	00008493          	mv	s1,ra
  24:	00008513          	mv	a0,ra
  28:	00008593          	mv	a1,ra
  2c:	00008613          	mv	a2,ra
  30:	00008693          	mv	a3,ra
  34:	00008713          	mv	a4,ra
  38:	00008793          	mv	a5,ra
  3c:	00008813          	mv	a6,ra
  40:	00008893          	mv	a7,ra
  44:	00008913          	mv	s2,ra
  48:	00008993          	mv	s3,ra
  4c:	00008a13          	mv	s4,ra
  50:	00008a93          	mv	s5,ra
  54:	00008b13          	mv	s6,ra
  58:	00008b93          	mv	s7,ra
  5c:	00008c13          	mv	s8,ra
  60:	00008c93          	mv	s9,ra
  64:	00008d13          	mv	s10,ra
  68:	00008d93          	mv	s11,ra
  6c:	00008e13          	mv	t3,ra
  70:	00008e93          	mv	t4,ra
  74:	00008f13          	mv	t5,ra
  78:	00008f93          	mv	t6,ra
  7c:	00106117          	auipc	sp,0x106
  80:	f7410113          	addi	sp,sp,-140 # 105ff0 <_stack_start>

00000084 <_start>:
  84:	00100d17          	auipc	s10,0x100
  88:	0b0d0d13          	addi	s10,s10,176 # 100134 <_bss_end>
  8c:	00100d97          	auipc	s11,0x100
  90:	0a8d8d93          	addi	s11,s11,168 # 100134 <_bss_end>
  94:	01bd5863          	bge	s10,s11,a4 <main_entry>

00000098 <zero_loop>:
  98:	000d2023          	sw	zero,0(s10)
  9c:	004d0d13          	addi	s10,s10,4
  a0:	ffaddce3          	bge	s11,s10,98 <zero_loop>

000000a4 <main_entry>:
  a4:	00000513          	li	a0,0
  a8:	00000593          	li	a1,0
  ac:	19c000ef          	jal	248 <main>

000000b0 <_end>:
  b0:	0000006f          	j	b0 <_end>

000000b4 <_Z20write_word_to_memorymm>:
  b4:	fe010113          	addi	sp,sp,-32
  b8:	00112e23          	sw	ra,28(sp)
  bc:	00812c23          	sw	s0,24(sp)
  c0:	02010413          	addi	s0,sp,32
  c4:	fea42623          	sw	a0,-20(s0)
  c8:	feb42423          	sw	a1,-24(s0)
  cc:	fec42703          	lw	a4,-20(s0)
  d0:	001007b7          	lui	a5,0x100
  d4:	00f707b3          	add	a5,a4,a5
  d8:	00078713          	mv	a4,a5
  dc:	fe842783          	lw	a5,-24(s0)
  e0:	00f72023          	sw	a5,0(a4)
  e4:	00000013          	nop
  e8:	01c12083          	lw	ra,28(sp)
  ec:	01812403          	lw	s0,24(sp)
  f0:	02010113          	addi	sp,sp,32
  f4:	00008067          	ret

000000f8 <_Z21read_word_from_memorym>:
  f8:	fe010113          	addi	sp,sp,-32
  fc:	00112e23          	sw	ra,28(sp)
 100:	00812c23          	sw	s0,24(sp)
 104:	02010413          	addi	s0,sp,32
 108:	fea42623          	sw	a0,-20(s0)
 10c:	fec42703          	lw	a4,-20(s0)
 110:	001007b7          	lui	a5,0x100
 114:	00f707b3          	add	a5,a4,a5
 118:	0007a783          	lw	a5,0(a5) # 100000 <_stack_len+0xff600>
 11c:	00078513          	mv	a0,a5
 120:	01c12083          	lw	ra,28(sp)
 124:	01812403          	lw	s0,24(sp)
 128:	02010113          	addi	sp,sp,32
 12c:	00008067          	ret

00000130 <_Z21write_array_to_memorymPmi>:
 130:	fd010113          	addi	sp,sp,-48
 134:	02112623          	sw	ra,44(sp)
 138:	02812423          	sw	s0,40(sp)
 13c:	03010413          	addi	s0,sp,48
 140:	fca42e23          	sw	a0,-36(s0)
 144:	fcb42c23          	sw	a1,-40(s0)
 148:	fcc42a23          	sw	a2,-44(s0)
 14c:	fe042623          	sw	zero,-20(s0)
 150:	0440006f          	j	194 <_Z21write_array_to_memorymPmi+0x64>
 154:	fec42783          	lw	a5,-20(s0)
 158:	00279793          	slli	a5,a5,0x2
 15c:	00078713          	mv	a4,a5
 160:	fdc42783          	lw	a5,-36(s0)
 164:	00f706b3          	add	a3,a4,a5
 168:	fec42783          	lw	a5,-20(s0)
 16c:	00279793          	slli	a5,a5,0x2
 170:	fd842703          	lw	a4,-40(s0)
 174:	00f707b3          	add	a5,a4,a5
 178:	0007a783          	lw	a5,0(a5)
 17c:	00078593          	mv	a1,a5
 180:	00068513          	mv	a0,a3
 184:	f31ff0ef          	jal	b4 <_Z20write_word_to_memorymm>
 188:	fec42783          	lw	a5,-20(s0)
 18c:	00178793          	addi	a5,a5,1
 190:	fef42623          	sw	a5,-20(s0)
 194:	fec42703          	lw	a4,-20(s0)
 198:	fd442783          	lw	a5,-44(s0)
 19c:	faf74ce3          	blt	a4,a5,154 <_Z21write_array_to_memorymPmi+0x24>
 1a0:	00000013          	nop
 1a4:	00000013          	nop
 1a8:	02c12083          	lw	ra,44(sp)
 1ac:	02812403          	lw	s0,40(sp)
 1b0:	03010113          	addi	sp,sp,48
 1b4:	00008067          	ret

000001b8 <_Z22read_array_from_memorymPmi>:
 1b8:	fd010113          	addi	sp,sp,-48
 1bc:	02112623          	sw	ra,44(sp)
 1c0:	02812423          	sw	s0,40(sp)
 1c4:	02912223          	sw	s1,36(sp)
 1c8:	03010413          	addi	s0,sp,48
 1cc:	fca42e23          	sw	a0,-36(s0)
 1d0:	fcb42c23          	sw	a1,-40(s0)
 1d4:	fcc42a23          	sw	a2,-44(s0)
 1d8:	fe042623          	sw	zero,-20(s0)
 1dc:	0440006f          	j	220 <_Z22read_array_from_memorymPmi+0x68>
 1e0:	fec42783          	lw	a5,-20(s0)
 1e4:	00279793          	slli	a5,a5,0x2
 1e8:	00078713          	mv	a4,a5
 1ec:	fdc42783          	lw	a5,-36(s0)
 1f0:	00f706b3          	add	a3,a4,a5
 1f4:	fec42783          	lw	a5,-20(s0)
 1f8:	00279793          	slli	a5,a5,0x2
 1fc:	fd842703          	lw	a4,-40(s0)
 200:	00f704b3          	add	s1,a4,a5
 204:	00068513          	mv	a0,a3
 208:	ef1ff0ef          	jal	f8 <_Z21read_word_from_memorym>
 20c:	00050793          	mv	a5,a0
 210:	00f4a023          	sw	a5,0(s1)
 214:	fec42783          	lw	a5,-20(s0)
 218:	00178793          	addi	a5,a5,1
 21c:	fef42623          	sw	a5,-20(s0)
 220:	fec42703          	lw	a4,-20(s0)
 224:	fd442783          	lw	a5,-44(s0)
 228:	faf74ce3          	blt	a4,a5,1e0 <_Z22read_array_from_memorymPmi+0x28>
 22c:	00000013          	nop
 230:	00000013          	nop
 234:	02c12083          	lw	ra,44(sp)
 238:	02812403          	lw	s0,40(sp)
 23c:	02412483          	lw	s1,36(sp)
 240:	03010113          	addi	sp,sp,48
 244:	00008067          	ret

00000248 <main>:
 248:	ef010113          	addi	sp,sp,-272
 24c:	10112623          	sw	ra,268(sp)
 250:	10812423          	sw	s0,264(sp)
 254:	11010413          	addi	s0,sp,272
 258:	001007b7          	lui	a5,0x100
 25c:	00078793          	mv	a5,a5
 260:	0007ae03          	lw	t3,0(a5) # 100000 <_stack_len+0xff600>
 264:	0047a303          	lw	t1,4(a5)
 268:	0087a883          	lw	a7,8(a5)
 26c:	00c7a803          	lw	a6,12(a5)
 270:	0107a503          	lw	a0,16(a5)
 274:	0147a583          	lw	a1,20(a5)
 278:	0187a603          	lw	a2,24(a5)
 27c:	01c7a683          	lw	a3,28(a5)
 280:	0207a703          	lw	a4,32(a5)
 284:	fbc42023          	sw	t3,-96(s0)
 288:	fa642223          	sw	t1,-92(s0)
 28c:	fb142423          	sw	a7,-88(s0)
 290:	fb042623          	sw	a6,-84(s0)
 294:	faa42823          	sw	a0,-80(s0)
 298:	fab42a23          	sw	a1,-76(s0)
 29c:	fac42c23          	sw	a2,-72(s0)
 2a0:	fad42e23          	sw	a3,-68(s0)
 2a4:	fce42023          	sw	a4,-64(s0)
 2a8:	0247a783          	lw	a5,36(a5)
 2ac:	fcf42223          	sw	a5,-60(s0)
 2b0:	001007b7          	lui	a5,0x100
 2b4:	02878793          	addi	a5,a5,40 # 100028 <_stack_len+0xff628>
 2b8:	0007ae03          	lw	t3,0(a5)
 2bc:	0047a303          	lw	t1,4(a5)
 2c0:	0087a883          	lw	a7,8(a5)
 2c4:	00c7a803          	lw	a6,12(a5)
 2c8:	0107a503          	lw	a0,16(a5)
 2cc:	0147a583          	lw	a1,20(a5)
 2d0:	0187a603          	lw	a2,24(a5)
 2d4:	01c7a683          	lw	a3,28(a5)
 2d8:	0207a703          	lw	a4,32(a5)
 2dc:	f7c42c23          	sw	t3,-136(s0)
 2e0:	f6642e23          	sw	t1,-132(s0)
 2e4:	f9142023          	sw	a7,-128(s0)
 2e8:	f9042223          	sw	a6,-124(s0)
 2ec:	f8a42423          	sw	a0,-120(s0)
 2f0:	f8b42623          	sw	a1,-116(s0)
 2f4:	f8c42823          	sw	a2,-112(s0)
 2f8:	f8d42a23          	sw	a3,-108(s0)
 2fc:	f8e42c23          	sw	a4,-104(s0)
 300:	0247a783          	lw	a5,36(a5)
 304:	f8f42e23          	sw	a5,-100(s0)
 308:	fa040793          	addi	a5,s0,-96
 30c:	00a00613          	li	a2,10
 310:	00078593          	mv	a1,a5
 314:	00000513          	li	a0,0
 318:	e19ff0ef          	jal	130 <_Z21write_array_to_memorymPmi>
 31c:	f7840793          	addi	a5,s0,-136
 320:	00a00613          	li	a2,10
 324:	00078593          	mv	a1,a5
 328:	02800513          	li	a0,40
 32c:	e05ff0ef          	jal	130 <_Z21write_array_to_memorymPmi>
 330:	f2840793          	addi	a5,s0,-216
 334:	00a00613          	li	a2,10
 338:	00078593          	mv	a1,a5
 33c:	00000513          	li	a0,0
 340:	e79ff0ef          	jal	1b8 <_Z22read_array_from_memorymPmi>
 344:	f0040793          	addi	a5,s0,-256
 348:	00a00613          	li	a2,10
 34c:	00078593          	mv	a1,a5
 350:	02800513          	li	a0,40
 354:	e65ff0ef          	jal	1b8 <_Z22read_array_from_memorymPmi>
 358:	00100793          	li	a5,1
 35c:	fcf42a23          	sw	a5,-44(s0)
 360:	fe042623          	sw	zero,-20(s0)
 364:	0700006f          	j	3d4 <main+0x18c>
 368:	fec42703          	lw	a4,-20(s0)
 36c:	f2840793          	addi	a5,s0,-216
 370:	00271713          	slli	a4,a4,0x2
 374:	00f707b3          	add	a5,a4,a5
 378:	0007a703          	lw	a4,0(a5)
 37c:	fec42683          	lw	a3,-20(s0)
 380:	fa040793          	addi	a5,s0,-96
 384:	00269693          	slli	a3,a3,0x2
 388:	00f687b3          	add	a5,a3,a5
 38c:	0007a783          	lw	a5,0(a5)
 390:	02f71863          	bne	a4,a5,3c0 <main+0x178>
 394:	fec42703          	lw	a4,-20(s0)
 398:	f0040793          	addi	a5,s0,-256
 39c:	00271713          	slli	a4,a4,0x2
 3a0:	00f707b3          	add	a5,a4,a5
 3a4:	0007a703          	lw	a4,0(a5)
 3a8:	fec42683          	lw	a3,-20(s0)
 3ac:	f7840793          	addi	a5,s0,-136
 3b0:	00269693          	slli	a3,a3,0x2
 3b4:	00f687b3          	add	a5,a3,a5
 3b8:	0007a783          	lw	a5,0(a5)
 3bc:	00f70663          	beq	a4,a5,3c8 <main+0x180>
 3c0:	fc042a23          	sw	zero,-44(s0)
 3c4:	01c0006f          	j	3e0 <main+0x198>
 3c8:	fec42783          	lw	a5,-20(s0)
 3cc:	00178793          	addi	a5,a5,1
 3d0:	fef42623          	sw	a5,-20(s0)
 3d4:	fec42703          	lw	a4,-20(s0)
 3d8:	00900793          	li	a5,9
 3dc:	f8e7d6e3          	bge	a5,a4,368 <main+0x120>
 3e0:	fe042423          	sw	zero,-24(s0)
 3e4:	0500006f          	j	434 <main+0x1ec>
 3e8:	fe842703          	lw	a4,-24(s0)
 3ec:	f2840793          	addi	a5,s0,-216
 3f0:	00271713          	slli	a4,a4,0x2
 3f4:	00f707b3          	add	a5,a4,a5
 3f8:	0007a703          	lw	a4,0(a5)
 3fc:	fe842683          	lw	a3,-24(s0)
 400:	f0040793          	addi	a5,s0,-256
 404:	00269693          	slli	a3,a3,0x2
 408:	00f687b3          	add	a5,a3,a5
 40c:	0007a783          	lw	a5,0(a5)
 410:	00f70733          	add	a4,a4,a5
 414:	fe842683          	lw	a3,-24(s0)
 418:	f5040793          	addi	a5,s0,-176
 41c:	00269693          	slli	a3,a3,0x2
 420:	00f687b3          	add	a5,a3,a5
 424:	00e7a023          	sw	a4,0(a5)
 428:	fe842783          	lw	a5,-24(s0)
 42c:	00178793          	addi	a5,a5,1
 430:	fef42423          	sw	a5,-24(s0)
 434:	fe842703          	lw	a4,-24(s0)
 438:	00900793          	li	a5,9
 43c:	fae7d6e3          	bge	a5,a4,3e8 <main+0x1a0>
 440:	f5040793          	addi	a5,s0,-176
 444:	00a00613          	li	a2,10
 448:	00078593          	mv	a1,a5
 44c:	05000513          	li	a0,80
 450:	ce1ff0ef          	jal	130 <_Z21write_array_to_memorymPmi>
 454:	001007b7          	lui	a5,0x100
 458:	0007a783          	lw	a5,0(a5) # 100000 <_stack_len+0xff600>
 45c:	fcf42823          	sw	a5,-48(s0)
 460:	001007b7          	lui	a5,0x100
 464:	02878793          	addi	a5,a5,40 # 100028 <_stack_len+0xff628>
 468:	0007a783          	lw	a5,0(a5)
 46c:	fcf42623          	sw	a5,-52(s0)
 470:	001007b7          	lui	a5,0x100
 474:	05078793          	addi	a5,a5,80 # 100050 <_stack_len+0xff650>
 478:	0007a783          	lw	a5,0(a5)
 47c:	fcf42423          	sw	a5,-56(s0)
 480:	fe042223          	sw	zero,-28(s0)
 484:	fe042023          	sw	zero,-32(s0)
 488:	fc042e23          	sw	zero,-36(s0)
 48c:	fc042c23          	sw	zero,-40(s0)
 490:	0700006f          	j	500 <_min_stack>
 494:	fd842703          	lw	a4,-40(s0)
 498:	f2840793          	addi	a5,s0,-216
 49c:	00271713          	slli	a4,a4,0x2
 4a0:	00f707b3          	add	a5,a4,a5
 4a4:	0007a783          	lw	a5,0(a5)
 4a8:	fe442703          	lw	a4,-28(s0)
 4ac:	00f707b3          	add	a5,a4,a5
 4b0:	fef42223          	sw	a5,-28(s0)
 4b4:	fd842703          	lw	a4,-40(s0)
 4b8:	f0040793          	addi	a5,s0,-256
 4bc:	00271713          	slli	a4,a4,0x2
 4c0:	00f707b3          	add	a5,a4,a5
 4c4:	0007a783          	lw	a5,0(a5)
 4c8:	fe042703          	lw	a4,-32(s0)
 4cc:	00f707b3          	add	a5,a4,a5
 4d0:	fef42023          	sw	a5,-32(s0)
 4d4:	fd842703          	lw	a4,-40(s0)
 4d8:	f5040793          	addi	a5,s0,-176
 4dc:	00271713          	slli	a4,a4,0x2
 4e0:	00f707b3          	add	a5,a4,a5
 4e4:	0007a783          	lw	a5,0(a5)
 4e8:	fdc42703          	lw	a4,-36(s0)
 4ec:	00f707b3          	add	a5,a4,a5
 4f0:	fcf42e23          	sw	a5,-36(s0)
 4f4:	fd842783          	lw	a5,-40(s0)
 4f8:	00178793          	addi	a5,a5,1
 4fc:	fcf42c23          	sw	a5,-40(s0)
 500:	fd842703          	lw	a4,-40(s0)
 504:	00900793          	li	a5,9
 508:	f8e7d6e3          	bge	a5,a4,494 <main+0x24c>
 50c:	ee042e23          	sw	zero,-260(s0)
 510:	0100006f          	j	520 <_min_stack+0x20>
 514:	efc42783          	lw	a5,-260(s0)
 518:	00178793          	addi	a5,a5,1
 51c:	eef42e23          	sw	a5,-260(s0)
 520:	efc42783          	lw	a5,-260(s0)
 524:	3e87b793          	sltiu	a5,a5,1000
 528:	0ff7f793          	zext.b	a5,a5
 52c:	fe0794e3          	bnez	a5,514 <_min_stack+0x14>
 530:	00000793          	li	a5,0
 534:	00078513          	mv	a0,a5
 538:	10c12083          	lw	ra,268(sp)
 53c:	10812403          	lw	s0,264(sp)
 540:	11010113          	addi	sp,sp,272
 544:	00008067          	ret

00000548 <__CTOR_LIST__>:
	...

00000550 <__CTOR_END__>:
	...

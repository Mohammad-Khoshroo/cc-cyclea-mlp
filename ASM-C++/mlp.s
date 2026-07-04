
ASM-C++/mlp.o:     file format elf32-littleriscv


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
      84:	00101d17          	auipc	s10,0x101
      88:	9dcd0d13          	addi	s10,s10,-1572 # 100a60 <__sf>
      8c:	00101d97          	auipc	s11,0x101
      90:	b54d8d93          	addi	s11,s11,-1196 # 100be0 <_bss_end>
      94:	01bd5863          	bge	s10,s11,a4 <main_entry>

00000098 <zero_loop>:
      98:	000d2023          	sw	zero,0(s10)
      9c:	004d0d13          	addi	s10,s10,4
      a0:	ffaddce3          	bge	s11,s10,98 <zero_loop>

000000a4 <main_entry>:
      a4:	00000513          	li	a0,0
      a8:	00000593          	li	a1,0
      ac:	1c0000ef          	jal	26c <main>

000000b0 <_end>:
      b0:	0000006f          	j	b0 <_end>

000000b4 <_Z20machine_trap_handlerv>:
      b4:	fe010113          	addi	sp,sp,-32
      b8:	00112e23          	sw	ra,28(sp)
      bc:	00812c23          	sw	s0,24(sp)
      c0:	00e12a23          	sw	a4,20(sp)
      c4:	00f12823          	sw	a5,16(sp)
      c8:	02010413          	addi	s0,sp,32
      cc:	342027f3          	csrr	a5,mcause
      d0:	fef42623          	sw	a5,-20(s0)
      d4:	fec42783          	lw	a5,-20(s0)
      d8:	01f7d793          	srli	a5,a5,0x1f
      dc:	fef42423          	sw	a5,-24(s0)
      e0:	fec42703          	lw	a4,-20(s0)
      e4:	800007b7          	lui	a5,0x80000
      e8:	fff78793          	addi	a5,a5,-1 # 7fffffff <_stack_start+0x7fefa00f>
      ec:	00f777b3          	and	a5,a4,a5
      f0:	fef42223          	sw	a5,-28(s0)
      f4:	fe842783          	lw	a5,-24(s0)
      f8:	04078063          	beqz	a5,138 <_Z20machine_trap_handlerv+0x84>
      fc:	fe442703          	lw	a4,-28(s0)
     100:	00300793          	li	a5,3
     104:	02f70063          	beq	a4,a5,124 <_Z20machine_trap_handlerv+0x70>
     108:	fe442703          	lw	a4,-28(s0)
     10c:	00b00793          	li	a5,11
     110:	02f71263          	bne	a4,a5,134 <_Z20machine_trap_handlerv+0x80>
     114:	001017b7          	lui	a5,0x101
     118:	00100713          	li	a4,1
     11c:	bce7a023          	sw	a4,-1088(a5) # 100bc0 <dma_done>
     120:	0180006f          	j	138 <_Z20machine_trap_handlerv+0x84>
     124:	001017b7          	lui	a5,0x101
     128:	00100713          	li	a4,1
     12c:	bce7a223          	sw	a4,-1084(a5) # 100bc4 <mma_done>
     130:	0080006f          	j	138 <_Z20machine_trap_handlerv+0x84>
     134:	00000013          	nop
     138:	00000013          	nop
     13c:	01c12083          	lw	ra,28(sp)
     140:	01812403          	lw	s0,24(sp)
     144:	01412703          	lw	a4,20(sp)
     148:	01012783          	lw	a5,16(sp)
     14c:	02010113          	addi	sp,sp,32
     150:	30200073          	mret

00000154 <_Z10DMA_configiii>:
     154:	fe010113          	addi	sp,sp,-32
     158:	00112e23          	sw	ra,28(sp)
     15c:	00812c23          	sw	s0,24(sp)
     160:	02010413          	addi	s0,sp,32
     164:	fea42623          	sw	a0,-20(s0)
     168:	feb42423          	sw	a1,-24(s0)
     16c:	fec42223          	sw	a2,-28(s0)
     170:	1a1107b7          	lui	a5,0x1a110
     174:	00478793          	addi	a5,a5,4 # 1a110004 <_stack_start+0x1a00a014>
     178:	fe442703          	lw	a4,-28(s0)
     17c:	00e7a023          	sw	a4,0(a5)
     180:	1a1107b7          	lui	a5,0x1a110
     184:	00878793          	addi	a5,a5,8 # 1a110008 <_stack_start+0x1a00a018>
     188:	fec42703          	lw	a4,-20(s0)
     18c:	00e7a023          	sw	a4,0(a5)
     190:	1a1107b7          	lui	a5,0x1a110
     194:	00c78793          	addi	a5,a5,12 # 1a11000c <_stack_start+0x1a00a01c>
     198:	fe842703          	lw	a4,-24(s0)
     19c:	00e7a023          	sw	a4,0(a5)
     1a0:	1a1107b7          	lui	a5,0x1a110
     1a4:	00100713          	li	a4,1
     1a8:	00e7a023          	sw	a4,0(a5) # 1a110000 <_stack_start+0x1a00a010>
     1ac:	00000013          	nop
     1b0:	01c12083          	lw	ra,28(sp)
     1b4:	01812403          	lw	s0,24(sp)
     1b8:	02010113          	addi	sp,sp,32
     1bc:	00008067          	ret

000001c0 <_Z15DMA_runTransferv>:
     1c0:	ff010113          	addi	sp,sp,-16
     1c4:	00112623          	sw	ra,12(sp)
     1c8:	00812423          	sw	s0,8(sp)
     1cc:	01010413          	addi	s0,sp,16
     1d0:	001017b7          	lui	a5,0x101
     1d4:	bc07a023          	sw	zero,-1088(a5) # 100bc0 <dma_done>
     1d8:	1a1107b7          	lui	a5,0x1a110
     1dc:	00200713          	li	a4,2
     1e0:	00e7a023          	sw	a4,0(a5) # 1a110000 <_stack_start+0x1a00a010>
     1e4:	00000013          	nop
     1e8:	00c12083          	lw	ra,12(sp)
     1ec:	00812403          	lw	s0,8(sp)
     1f0:	01010113          	addi	sp,sp,16
     1f4:	00008067          	ret

000001f8 <_Z10MMA_configiiii>:
     1f8:	fe010113          	addi	sp,sp,-32
     1fc:	00112e23          	sw	ra,28(sp)
     200:	00812c23          	sw	s0,24(sp)
     204:	02010413          	addi	s0,sp,32
     208:	fea42623          	sw	a0,-20(s0)
     20c:	feb42423          	sw	a1,-24(s0)
     210:	fec42223          	sw	a2,-28(s0)
     214:	fed42023          	sw	a3,-32(s0)
     218:	1a1107b7          	lui	a5,0x1a110
     21c:	01078793          	addi	a5,a5,16 # 1a110010 <_stack_start+0x1a00a020>
     220:	fec42703          	lw	a4,-20(s0)
     224:	00e7a023          	sw	a4,0(a5)
     228:	1a1107b7          	lui	a5,0x1a110
     22c:	01478793          	addi	a5,a5,20 # 1a110014 <_stack_start+0x1a00a024>
     230:	fe842703          	lw	a4,-24(s0)
     234:	00e7a023          	sw	a4,0(a5)
     238:	1a1107b7          	lui	a5,0x1a110
     23c:	01878793          	addi	a5,a5,24 # 1a110018 <_stack_start+0x1a00a028>
     240:	fe442703          	lw	a4,-28(s0)
     244:	00e7a023          	sw	a4,0(a5)
     248:	1a1107b7          	lui	a5,0x1a110
     24c:	01c78793          	addi	a5,a5,28 # 1a11001c <_stack_start+0x1a00a02c>
     250:	fe042703          	lw	a4,-32(s0)
     254:	00e7a023          	sw	a4,0(a5)
     258:	00000013          	nop
     25c:	01c12083          	lw	ra,28(sp)
     260:	01812403          	lw	s0,24(sp)
     264:	02010113          	addi	sp,sp,32
     268:	00008067          	ret

0000026c <main>:
     26c:	fb010113          	addi	sp,sp,-80
     270:	04112623          	sw	ra,76(sp)
     274:	04812423          	sw	s0,72(sp)
     278:	05010413          	addi	s0,sp,80
     27c:	00800793          	li	a5,8
     280:	3007a073          	csrs	mstatus,a5
     284:	000017b7          	lui	a5,0x1
     288:	80878793          	addi	a5,a5,-2040 # 808 <__divsf3+0x68>
     28c:	3047a073          	csrs	mie,a5
     290:	0b400793          	li	a5,180
     294:	fef42623          	sw	a5,-20(s0)
     298:	fec42783          	lw	a5,-20(s0)
     29c:	30579073          	csrw	mtvec,a5
     2a0:	fc042423          	sw	zero,-56(s0)
     2a4:	fc042623          	sw	zero,-52(s0)
     2a8:	fc042823          	sw	zero,-48(s0)
     2ac:	fc042a23          	sw	zero,-44(s0)
     2b0:	fc042c23          	sw	zero,-40(s0)
     2b4:	fc042e23          	sw	zero,-36(s0)
     2b8:	fe042023          	sw	zero,-32(s0)
     2bc:	fe042223          	sw	zero,-28(s0)
     2c0:	fe042423          	sw	zero,-24(s0)
     2c4:	00300793          	li	a5,3
     2c8:	fcf42423          	sw	a5,-56(s0)
     2cc:	00500793          	li	a5,5
     2d0:	fcf42623          	sw	a5,-52(s0)
     2d4:	001007b7          	lui	a5,0x100
     2d8:	00078793          	mv	a5,a5
     2dc:	fcf42823          	sw	a5,-48(s0)
     2e0:	00500793          	li	a5,5
     2e4:	fcf42a23          	sw	a5,-44(s0)
     2e8:	00400793          	li	a5,4
     2ec:	fcf42c23          	sw	a5,-40(s0)
     2f0:	001007b7          	lui	a5,0x100
     2f4:	00878793          	addi	a5,a5,8 # 100008 <_write+0xfb8d4>
     2f8:	fcf42e23          	sw	a5,-36(s0)
     2fc:	00300793          	li	a5,3
     300:	fef42023          	sw	a5,-32(s0)
     304:	001007b7          	lui	a5,0x100
     308:	fef42423          	sw	a5,-24(s0)
     30c:	fc840793          	addi	a5,s0,-56
     310:	00078513          	mv	a0,a5
     314:	5bc010ef          	jal	18d0 <_ZN3mlpIfLi2EE12setStoreAddrEv>
     318:	001007b7          	lui	a5,0x100
     31c:	0347a783          	lw	a5,52(a5) # 100034 <_write+0xfb900>
     320:	faf42e23          	sw	a5,-68(s0)
     324:	001007b7          	lui	a5,0x100
     328:	0387a783          	lw	a5,56(a5) # 100038 <_write+0xfb904>
     32c:	fcf42023          	sw	a5,-64(s0)
     330:	001007b7          	lui	a5,0x100
     334:	03c7a783          	lw	a5,60(a5) # 10003c <_write+0xfb908>
     338:	fcf42223          	sw	a5,-60(s0)
     33c:	fbc40713          	addi	a4,s0,-68
     340:	fc840793          	addi	a5,s0,-56
     344:	00070593          	mv	a1,a4
     348:	00078513          	mv	a0,a5
     34c:	654010ef          	jal	19a0 <_ZN3mlpIfLi2EE9loadInputEPf>
     350:	fc840793          	addi	a5,s0,-56
     354:	00078513          	mv	a0,a5
     358:	6e4010ef          	jal	1a3c <_ZN3mlpIfLi2EE3runEv>
     35c:	00000793          	li	a5,0
     360:	00078513          	mv	a0,a5
     364:	04c12083          	lw	ra,76(sp)
     368:	04812403          	lw	s0,72(sp)
     36c:	05010113          	addi	sp,sp,80
     370:	00008067          	ret

00000374 <__addsf3>:
     374:	ff010113          	addi	sp,sp,-16
     378:	00800737          	lui	a4,0x800
     37c:	fff70713          	addi	a4,a4,-1 # 7fffff <_stack_start+0x6fa00f>
     380:	0175d613          	srli	a2,a1,0x17
     384:	00812423          	sw	s0,8(sp)
     388:	01755413          	srli	s0,a0,0x17
     38c:	00a777b3          	and	a5,a4,a0
     390:	00912223          	sw	s1,4(sp)
     394:	00b77733          	and	a4,a4,a1
     398:	0ff47413          	zext.b	s0,s0
     39c:	0ff67613          	zext.b	a2,a2
     3a0:	00112623          	sw	ra,12(sp)
     3a4:	01212023          	sw	s2,0(sp)
     3a8:	01f55493          	srli	s1,a0,0x1f
     3ac:	01f5d593          	srli	a1,a1,0x1f
     3b0:	00379793          	slli	a5,a5,0x3
     3b4:	00371713          	slli	a4,a4,0x3
     3b8:	40c406b3          	sub	a3,s0,a2
     3bc:	1cb49c63          	bne	s1,a1,594 <_min_stack+0x94>
     3c0:	08d05e63          	blez	a3,45c <__addsf3+0xe8>
     3c4:	0ff00593          	li	a1,255
     3c8:	02061663          	bnez	a2,3f4 <__addsf3+0x80>
     3cc:	00070e63          	beqz	a4,3e8 <__addsf3+0x74>
     3d0:	fff68613          	addi	a2,a3,-1
     3d4:	00061863          	bnez	a2,3e4 <__addsf3+0x70>
     3d8:	00e787b3          	add	a5,a5,a4
     3dc:	00100413          	li	s0,1
     3e0:	04c0006f          	j	42c <__addsf3+0xb8>
     3e4:	02b69063          	bne	a3,a1,404 <__addsf3+0x90>
     3e8:	00068413          	mv	s0,a3
     3ec:	00078713          	mv	a4,a5
     3f0:	2c00006f          	j	6b0 <_min_stack+0x1b0>
     3f4:	feb40ce3          	beq	s0,a1,3ec <__addsf3+0x78>
     3f8:	04000637          	lui	a2,0x4000
     3fc:	00c76733          	or	a4,a4,a2
     400:	00068613          	mv	a2,a3
     404:	01b00593          	li	a1,27
     408:	00100693          	li	a3,1
     40c:	00c5ce63          	blt	a1,a2,428 <__addsf3+0xb4>
     410:	02000693          	li	a3,32
     414:	40c686b3          	sub	a3,a3,a2
     418:	00c755b3          	srl	a1,a4,a2
     41c:	00d71733          	sll	a4,a4,a3
     420:	00e03733          	snez	a4,a4
     424:	00e5e6b3          	or	a3,a1,a4
     428:	00d787b3          	add	a5,a5,a3
     42c:	00579713          	slli	a4,a5,0x5
     430:	12075263          	bgez	a4,554 <_min_stack+0x54>
     434:	00140413          	addi	s0,s0,1
     438:	0ff00713          	li	a4,255
     43c:	34e40e63          	beq	s0,a4,798 <_min_stack+0x298>
     440:	7e0006b7          	lui	a3,0x7e000
     444:	0017d713          	srli	a4,a5,0x1
     448:	fff68693          	addi	a3,a3,-1 # 7dffffff <_stack_start+0x7defa00f>
     44c:	00d77733          	and	a4,a4,a3
     450:	0017f793          	andi	a5,a5,1
     454:	00f767b3          	or	a5,a4,a5
     458:	0fc0006f          	j	554 <_min_stack+0x54>
     45c:	06068463          	beqz	a3,4c4 <__addsf3+0x150>
     460:	408606b3          	sub	a3,a2,s0
     464:	0ff00513          	li	a0,255
     468:	00041e63          	bnez	s0,484 <__addsf3+0x110>
     46c:	32078063          	beqz	a5,78c <_min_stack+0x28c>
     470:	fff68593          	addi	a1,a3,-1
     474:	f60582e3          	beqz	a1,3d8 <__addsf3+0x64>
     478:	00a69e63          	bne	a3,a0,494 <__addsf3+0x120>
     47c:	0ff00413          	li	s0,255
     480:	2300006f          	j	6b0 <_min_stack+0x1b0>
     484:	fea60ce3          	beq	a2,a0,47c <__addsf3+0x108>
     488:	040005b7          	lui	a1,0x4000
     48c:	00b7e7b3          	or	a5,a5,a1
     490:	00068593          	mv	a1,a3
     494:	01b00513          	li	a0,27
     498:	00100693          	li	a3,1
     49c:	00b54e63          	blt	a0,a1,4b8 <__addsf3+0x144>
     4a0:	02000693          	li	a3,32
     4a4:	40b686b3          	sub	a3,a3,a1
     4a8:	00b7d533          	srl	a0,a5,a1
     4ac:	00d797b3          	sll	a5,a5,a3
     4b0:	00f037b3          	snez	a5,a5
     4b4:	00f566b3          	or	a3,a0,a5
     4b8:	00e687b3          	add	a5,a3,a4
     4bc:	00060413          	mv	s0,a2
     4c0:	f6dff06f          	j	42c <__addsf3+0xb8>
     4c4:	00140693          	addi	a3,s0,1
     4c8:	0fe6f613          	andi	a2,a3,254
     4cc:	06061a63          	bnez	a2,540 <_min_stack+0x40>
     4d0:	06041063          	bnez	s0,530 <_min_stack+0x30>
     4d4:	2a078663          	beqz	a5,780 <_min_stack+0x280>
     4d8:	08070a63          	beqz	a4,56c <_min_stack+0x6c>
     4dc:	00f70733          	add	a4,a4,a5
     4e0:	00571793          	slli	a5,a4,0x5
     4e4:	1c07d663          	bgez	a5,6b0 <_min_stack+0x1b0>
     4e8:	1f8007b7          	lui	a5,0x1f800
     4ec:	00375713          	srli	a4,a4,0x3
     4f0:	fff78793          	addi	a5,a5,-1 # 1f7fffff <_stack_start+0x1f6fa00f>
     4f4:	00f777b3          	and	a5,a4,a5
     4f8:	00100413          	li	s0,1
     4fc:	0ff47413          	zext.b	s0,s0
     500:	00979793          	slli	a5,a5,0x9
     504:	01741413          	slli	s0,s0,0x17
     508:	0097d793          	srli	a5,a5,0x9
     50c:	00f46433          	or	s0,s0,a5
     510:	01f49513          	slli	a0,s1,0x1f
     514:	00c12083          	lw	ra,12(sp)
     518:	00a46533          	or	a0,s0,a0
     51c:	00812403          	lw	s0,8(sp)
     520:	00412483          	lw	s1,4(sp)
     524:	00012903          	lw	s2,0(sp)
     528:	01010113          	addi	sp,sp,16
     52c:	00008067          	ret
     530:	f40786e3          	beqz	a5,47c <__addsf3+0x108>
     534:	1c071863          	bnez	a4,704 <_min_stack+0x204>
     538:	00078713          	mv	a4,a5
     53c:	f41ff06f          	j	47c <__addsf3+0x108>
     540:	0ff00613          	li	a2,255
     544:	24c68863          	beq	a3,a2,794 <_min_stack+0x294>
     548:	00e78733          	add	a4,a5,a4
     54c:	00175793          	srli	a5,a4,0x1
     550:	00068413          	mv	s0,a3
     554:	0077f713          	andi	a4,a5,7
     558:	00070a63          	beqz	a4,56c <_min_stack+0x6c>
     55c:	00f7f713          	andi	a4,a5,15
     560:	00400693          	li	a3,4
     564:	00d70463          	beq	a4,a3,56c <_min_stack+0x6c>
     568:	00d787b3          	add	a5,a5,a3
     56c:	00579713          	slli	a4,a5,0x5
     570:	e6075ee3          	bgez	a4,3ec <__addsf3+0x78>
     574:	00140413          	addi	s0,s0,1
     578:	0ff00713          	li	a4,255
     57c:	20e40e63          	beq	s0,a4,798 <_min_stack+0x298>
     580:	1f800737          	lui	a4,0x1f800
     584:	0037d793          	srli	a5,a5,0x3
     588:	fff70713          	addi	a4,a4,-1 # 1f7fffff <_stack_start+0x1f6fa00f>
     58c:	00e7f7b3          	and	a5,a5,a4
     590:	f6dff06f          	j	4fc <__addsf3+0x188>
     594:	08d05063          	blez	a3,614 <_min_stack+0x114>
     598:	06061263          	bnez	a2,5fc <_min_stack+0xfc>
     59c:	e40706e3          	beqz	a4,3e8 <__addsf3+0x74>
     5a0:	fff68613          	addi	a2,a3,-1
     5a4:	00061863          	bnez	a2,5b4 <_min_stack+0xb4>
     5a8:	40e787b3          	sub	a5,a5,a4
     5ac:	00100413          	li	s0,1
     5b0:	0340006f          	j	5e4 <_min_stack+0xe4>
     5b4:	0ff00593          	li	a1,255
     5b8:	e2b688e3          	beq	a3,a1,3e8 <__addsf3+0x74>
     5bc:	01b00593          	li	a1,27
     5c0:	00100693          	li	a3,1
     5c4:	00c5ce63          	blt	a1,a2,5e0 <_min_stack+0xe0>
     5c8:	02000693          	li	a3,32
     5cc:	40c686b3          	sub	a3,a3,a2
     5d0:	00c755b3          	srl	a1,a4,a2
     5d4:	00d71733          	sll	a4,a4,a3
     5d8:	00e03733          	snez	a4,a4
     5dc:	00e5e6b3          	or	a3,a1,a4
     5e0:	40d787b3          	sub	a5,a5,a3
     5e4:	00579713          	slli	a4,a5,0x5
     5e8:	f60756e3          	bgez	a4,554 <_min_stack+0x54>
     5ec:	04000937          	lui	s2,0x4000
     5f0:	fff90913          	addi	s2,s2,-1 # 3ffffff <_stack_start+0x3efa00f>
     5f4:	0127f933          	and	s2,a5,s2
     5f8:	1300006f          	j	728 <_min_stack+0x228>
     5fc:	0ff00613          	li	a2,255
     600:	dec406e3          	beq	s0,a2,3ec <__addsf3+0x78>
     604:	04000637          	lui	a2,0x4000
     608:	00c76733          	or	a4,a4,a2
     60c:	00068613          	mv	a2,a3
     610:	fadff06f          	j	5bc <_min_stack+0xbc>
     614:	06068e63          	beqz	a3,690 <_min_stack+0x190>
     618:	408606b3          	sub	a3,a2,s0
     61c:	02041663          	bnez	s0,648 <_min_stack+0x148>
     620:	16078463          	beqz	a5,788 <_min_stack+0x288>
     624:	fff68513          	addi	a0,a3,-1
     628:	00051863          	bnez	a0,638 <_min_stack+0x138>
     62c:	40f707b3          	sub	a5,a4,a5
     630:	00058493          	mv	s1,a1
     634:	f79ff06f          	j	5ac <_min_stack+0xac>
     638:	0ff00813          	li	a6,255
     63c:	03069063          	bne	a3,a6,65c <_min_stack+0x15c>
     640:	00058493          	mv	s1,a1
     644:	e39ff06f          	j	47c <__addsf3+0x108>
     648:	0ff00513          	li	a0,255
     64c:	fea60ae3          	beq	a2,a0,640 <_min_stack+0x140>
     650:	04000537          	lui	a0,0x4000
     654:	00a7e7b3          	or	a5,a5,a0
     658:	00068513          	mv	a0,a3
     65c:	01b00813          	li	a6,27
     660:	00100693          	li	a3,1
     664:	00a84e63          	blt	a6,a0,680 <_min_stack+0x180>
     668:	02000693          	li	a3,32
     66c:	40a686b3          	sub	a3,a3,a0
     670:	00a7d833          	srl	a6,a5,a0
     674:	00d797b3          	sll	a5,a5,a3
     678:	00f037b3          	snez	a5,a5
     67c:	00f866b3          	or	a3,a6,a5
     680:	40d707b3          	sub	a5,a4,a3
     684:	00060413          	mv	s0,a2
     688:	00058493          	mv	s1,a1
     68c:	f59ff06f          	j	5e4 <_min_stack+0xe4>
     690:	00140693          	addi	a3,s0,1
     694:	0fe6f693          	andi	a3,a3,254
     698:	06069e63          	bnez	a3,714 <_min_stack+0x214>
     69c:	06041263          	bnez	s0,700 <_min_stack+0x200>
     6a0:	02079463          	bnez	a5,6c8 <_min_stack+0x1c8>
     6a4:	00000493          	li	s1,0
     6a8:	e4070ae3          	beqz	a4,4fc <__addsf3+0x188>
     6ac:	00058493          	mv	s1,a1
     6b0:	00375793          	srli	a5,a4,0x3
     6b4:	0ff00713          	li	a4,255
     6b8:	e4e412e3          	bne	s0,a4,4fc <__addsf3+0x188>
     6bc:	e40780e3          	beqz	a5,4fc <__addsf3+0x188>
     6c0:	004007b7          	lui	a5,0x400
     6c4:	0340006f          	j	6f8 <_min_stack+0x1f8>
     6c8:	ea0702e3          	beqz	a4,56c <_min_stack+0x6c>
     6cc:	40e786b3          	sub	a3,a5,a4
     6d0:	00569613          	slli	a2,a3,0x5
     6d4:	00065c63          	bgez	a2,6ec <_min_stack+0x1ec>
     6d8:	40f707b3          	sub	a5,a4,a5
     6dc:	00058493          	mv	s1,a1
     6e0:	00000413          	li	s0,0
     6e4:	e0078ce3          	beqz	a5,4fc <__addsf3+0x188>
     6e8:	e6dff06f          	j	554 <_min_stack+0x54>
     6ec:	00068713          	mv	a4,a3
     6f0:	fc0690e3          	bnez	a3,6b0 <_min_stack+0x1b0>
     6f4:	00000793          	li	a5,0
     6f8:	00000493          	li	s1,0
     6fc:	e01ff06f          	j	4fc <__addsf3+0x188>
     700:	e2079ae3          	bnez	a5,534 <_min_stack+0x34>
     704:	00000493          	li	s1,0
     708:	0ff00413          	li	s0,255
     70c:	004007b7          	lui	a5,0x400
     710:	dedff06f          	j	4fc <__addsf3+0x188>
     714:	40e78933          	sub	s2,a5,a4
     718:	00591693          	slli	a3,s2,0x5
     71c:	0406d263          	bgez	a3,760 <_min_stack+0x260>
     720:	40f70933          	sub	s2,a4,a5
     724:	00058493          	mv	s1,a1
     728:	00090513          	mv	a0,s2
     72c:	605000ef          	jal	1530 <__clzsi2>
     730:	ffb50513          	addi	a0,a0,-5 # 3fffffb <_stack_start+0x3efa00b>
     734:	00a91933          	sll	s2,s2,a0
     738:	02854a63          	blt	a0,s0,76c <_min_stack+0x26c>
     73c:	40850533          	sub	a0,a0,s0
     740:	00150513          	addi	a0,a0,1
     744:	02000713          	li	a4,32
     748:	40a70733          	sub	a4,a4,a0
     74c:	00a957b3          	srl	a5,s2,a0
     750:	00e91933          	sll	s2,s2,a4
     754:	01203933          	snez	s2,s2
     758:	0127e7b3          	or	a5,a5,s2
     75c:	f85ff06f          	j	6e0 <_min_stack+0x1e0>
     760:	fc0914e3          	bnez	s2,728 <_min_stack+0x228>
     764:	00000413          	li	s0,0
     768:	f8dff06f          	j	6f4 <_min_stack+0x1f4>
     76c:	fc0007b7          	lui	a5,0xfc000
     770:	fff78793          	addi	a5,a5,-1 # fbffffff <_stack_start+0xfbefa00f>
     774:	40a40433          	sub	s0,s0,a0
     778:	00f977b3          	and	a5,s2,a5
     77c:	dd9ff06f          	j	554 <_min_stack+0x54>
     780:	00070793          	mv	a5,a4
     784:	f5dff06f          	j	6e0 <_min_stack+0x1e0>
     788:	00058493          	mv	s1,a1
     78c:	00068413          	mv	s0,a3
     790:	f21ff06f          	j	6b0 <_min_stack+0x1b0>
     794:	00068413          	mv	s0,a3
     798:	00000793          	li	a5,0
     79c:	d61ff06f          	j	4fc <__addsf3+0x188>

000007a0 <__divsf3>:
     7a0:	fe010113          	addi	sp,sp,-32
     7a4:	00912a23          	sw	s1,20(sp)
     7a8:	01755493          	srli	s1,a0,0x17
     7ac:	01212823          	sw	s2,16(sp)
     7b0:	01312623          	sw	s3,12(sp)
     7b4:	01512223          	sw	s5,4(sp)
     7b8:	00951913          	slli	s2,a0,0x9
     7bc:	00112e23          	sw	ra,28(sp)
     7c0:	00812c23          	sw	s0,24(sp)
     7c4:	01412423          	sw	s4,8(sp)
     7c8:	0ff4f493          	zext.b	s1,s1
     7cc:	00058a93          	mv	s5,a1
     7d0:	00995913          	srli	s2,s2,0x9
     7d4:	01f55993          	srli	s3,a0,0x1f
     7d8:	08048463          	beqz	s1,860 <__divsf3+0xc0>
     7dc:	0ff00793          	li	a5,255
     7e0:	0af48063          	beq	s1,a5,880 <__divsf3+0xe0>
     7e4:	00391913          	slli	s2,s2,0x3
     7e8:	040007b7          	lui	a5,0x4000
     7ec:	00f96933          	or	s2,s2,a5
     7f0:	f8148493          	addi	s1,s1,-127
     7f4:	00000a13          	li	s4,0
     7f8:	017ad793          	srli	a5,s5,0x17
     7fc:	009a9413          	slli	s0,s5,0x9
     800:	0ff7f793          	zext.b	a5,a5
     804:	00945413          	srli	s0,s0,0x9
     808:	01fada93          	srli	s5,s5,0x1f
     80c:	08078863          	beqz	a5,89c <__divsf3+0xfc>
     810:	0ff00713          	li	a4,255
     814:	0ae78463          	beq	a5,a4,8bc <__divsf3+0x11c>
     818:	00341413          	slli	s0,s0,0x3
     81c:	04000737          	lui	a4,0x4000
     820:	00e46433          	or	s0,s0,a4
     824:	f8178793          	addi	a5,a5,-127 # 3ffff81 <_stack_start+0x3ef9f91>
     828:	00000713          	li	a4,0
     82c:	40f484b3          	sub	s1,s1,a5
     830:	002a1793          	slli	a5,s4,0x2
     834:	00e7e7b3          	or	a5,a5,a4
     838:	fff78793          	addi	a5,a5,-1
     83c:	00e00693          	li	a3,14
     840:	0159c533          	xor	a0,s3,s5
     844:	08f6ea63          	bltu	a3,a5,8d8 <__divsf3+0x138>
     848:	001006b7          	lui	a3,0x100
     84c:	00279793          	slli	a5,a5,0x2
     850:	04868693          	addi	a3,a3,72 # 100048 <_write+0xfb914>
     854:	00d787b3          	add	a5,a5,a3
     858:	0007a783          	lw	a5,0(a5)
     85c:	00078067          	jr	a5
     860:	02090863          	beqz	s2,890 <__divsf3+0xf0>
     864:	00090513          	mv	a0,s2
     868:	4c9000ef          	jal	1530 <__clzsi2>
     86c:	ffb50793          	addi	a5,a0,-5
     870:	f8a00493          	li	s1,-118
     874:	00f91933          	sll	s2,s2,a5
     878:	40a484b3          	sub	s1,s1,a0
     87c:	f79ff06f          	j	7f4 <__divsf3+0x54>
     880:	00200a13          	li	s4,2
     884:	f6090ae3          	beqz	s2,7f8 <__divsf3+0x58>
     888:	00300a13          	li	s4,3
     88c:	f6dff06f          	j	7f8 <__divsf3+0x58>
     890:	00000493          	li	s1,0
     894:	00100a13          	li	s4,1
     898:	f61ff06f          	j	7f8 <__divsf3+0x58>
     89c:	02040863          	beqz	s0,8cc <__divsf3+0x12c>
     8a0:	00040513          	mv	a0,s0
     8a4:	48d000ef          	jal	1530 <__clzsi2>
     8a8:	ffb50793          	addi	a5,a0,-5
     8ac:	00f41433          	sll	s0,s0,a5
     8b0:	f8a00793          	li	a5,-118
     8b4:	40a787b3          	sub	a5,a5,a0
     8b8:	f71ff06f          	j	828 <__divsf3+0x88>
     8bc:	00200713          	li	a4,2
     8c0:	f60406e3          	beqz	s0,82c <__divsf3+0x8c>
     8c4:	00300713          	li	a4,3
     8c8:	f65ff06f          	j	82c <__divsf3+0x8c>
     8cc:	00000793          	li	a5,0
     8d0:	00100713          	li	a4,1
     8d4:	f59ff06f          	j	82c <__divsf3+0x8c>
     8d8:	00541713          	slli	a4,s0,0x5
     8dc:	10897463          	bgeu	s2,s0,9e4 <__divsf3+0x244>
     8e0:	fff48493          	addi	s1,s1,-1
     8e4:	00000793          	li	a5,0
     8e8:	01075593          	srli	a1,a4,0x10
     8ec:	02b95433          	divu	s0,s2,a1
     8f0:	01071693          	slli	a3,a4,0x10
     8f4:	0106d693          	srli	a3,a3,0x10
     8f8:	0107d793          	srli	a5,a5,0x10
     8fc:	02b97933          	remu	s2,s2,a1
     900:	02868633          	mul	a2,a3,s0
     904:	01091913          	slli	s2,s2,0x10
     908:	0127e7b3          	or	a5,a5,s2
     90c:	00c7fa63          	bgeu	a5,a2,920 <__divsf3+0x180>
     910:	00f707b3          	add	a5,a4,a5
     914:	00c7f463          	bgeu	a5,a2,91c <__divsf3+0x17c>
     918:	0ce7fc63          	bgeu	a5,a4,9f0 <__divsf3+0x250>
     91c:	fff40413          	addi	s0,s0,-1
     920:	40c787b3          	sub	a5,a5,a2
     924:	02b7d633          	divu	a2,a5,a1
     928:	02b7f7b3          	remu	a5,a5,a1
     92c:	02c686b3          	mul	a3,a3,a2
     930:	01079793          	slli	a5,a5,0x10
     934:	00d7fe63          	bgeu	a5,a3,950 <__divsf3+0x1b0>
     938:	00e785b3          	add	a1,a5,a4
     93c:	00f5b833          	sltu	a6,a1,a5
     940:	00058793          	mv	a5,a1
     944:	00d5f463          	bgeu	a1,a3,94c <__divsf3+0x1ac>
     948:	0a080a63          	beqz	a6,9fc <__divsf3+0x25c>
     94c:	fff60613          	addi	a2,a2,-1 # 3ffffff <_stack_start+0x3efa00f>
     950:	01041413          	slli	s0,s0,0x10
     954:	40d787b3          	sub	a5,a5,a3
     958:	00c46433          	or	s0,s0,a2
     95c:	00f037b3          	snez	a5,a5
     960:	00f46433          	or	s0,s0,a5
     964:	07f48713          	addi	a4,s1,127
     968:	0ce05c63          	blez	a4,a40 <_stack_len+0x40>
     96c:	00747793          	andi	a5,s0,7
     970:	00078a63          	beqz	a5,984 <__divsf3+0x1e4>
     974:	00f47793          	andi	a5,s0,15
     978:	00400693          	li	a3,4
     97c:	00d78463          	beq	a5,a3,984 <__divsf3+0x1e4>
     980:	00d40433          	add	s0,s0,a3
     984:	00441793          	slli	a5,s0,0x4
     988:	0007da63          	bgez	a5,99c <__divsf3+0x1fc>
     98c:	f80007b7          	lui	a5,0xf8000
     990:	fff78793          	addi	a5,a5,-1 # f7ffffff <_stack_start+0xf7efa00f>
     994:	00f47433          	and	s0,s0,a5
     998:	08048713          	addi	a4,s1,128
     99c:	0fe00793          	li	a5,254
     9a0:	10e7c863          	blt	a5,a4,ab0 <_stack_len+0xb0>
     9a4:	00345793          	srli	a5,s0,0x3
     9a8:	01c12083          	lw	ra,28(sp)
     9ac:	01812403          	lw	s0,24(sp)
     9b0:	00979793          	slli	a5,a5,0x9
     9b4:	01771713          	slli	a4,a4,0x17
     9b8:	0097d793          	srli	a5,a5,0x9
     9bc:	00f76733          	or	a4,a4,a5
     9c0:	01f51513          	slli	a0,a0,0x1f
     9c4:	01412483          	lw	s1,20(sp)
     9c8:	01012903          	lw	s2,16(sp)
     9cc:	00c12983          	lw	s3,12(sp)
     9d0:	00812a03          	lw	s4,8(sp)
     9d4:	00412a83          	lw	s5,4(sp)
     9d8:	00a76533          	or	a0,a4,a0
     9dc:	02010113          	addi	sp,sp,32
     9e0:	00008067          	ret
     9e4:	01f91793          	slli	a5,s2,0x1f
     9e8:	00195913          	srli	s2,s2,0x1
     9ec:	efdff06f          	j	8e8 <__divsf3+0x148>
     9f0:	ffe40413          	addi	s0,s0,-2
     9f4:	00e787b3          	add	a5,a5,a4
     9f8:	f29ff06f          	j	920 <__divsf3+0x180>
     9fc:	ffe60613          	addi	a2,a2,-2
     a00:	00e587b3          	add	a5,a1,a4
     a04:	f4dff06f          	j	950 <__divsf3+0x1b0>
     a08:	000a8513          	mv	a0,s5
     a0c:	00200793          	li	a5,2
     a10:	0af70063          	beq	a4,a5,ab0 <_stack_len+0xb0>
     a14:	00300793          	li	a5,3
     a18:	08f70463          	beq	a4,a5,aa0 <_stack_len+0xa0>
     a1c:	00100793          	li	a5,1
     a20:	f4f712e3          	bne	a4,a5,964 <__divsf3+0x1c4>
     a24:	00000793          	li	a5,0
     a28:	00000713          	li	a4,0
     a2c:	f7dff06f          	j	9a8 <__divsf3+0x208>
     a30:	00098513          	mv	a0,s3
     a34:	00090413          	mv	s0,s2
     a38:	000a0713          	mv	a4,s4
     a3c:	fd1ff06f          	j	a0c <_stack_len+0xc>
     a40:	04070c63          	beqz	a4,a98 <_stack_len+0x98>
     a44:	fe600793          	li	a5,-26
     a48:	fcf74ee3          	blt	a4,a5,a24 <_stack_len+0x24>
     a4c:	00100793          	li	a5,1
     a50:	40e787b3          	sub	a5,a5,a4
     a54:	09e48493          	addi	s1,s1,158
     a58:	00f457b3          	srl	a5,s0,a5
     a5c:	00941433          	sll	s0,s0,s1
     a60:	00803433          	snez	s0,s0
     a64:	0087e7b3          	or	a5,a5,s0
     a68:	0077f713          	andi	a4,a5,7
     a6c:	00070a63          	beqz	a4,a80 <_stack_len+0x80>
     a70:	00f7f713          	andi	a4,a5,15
     a74:	00400693          	li	a3,4
     a78:	00d70463          	beq	a4,a3,a80 <_stack_len+0x80>
     a7c:	00d787b3          	add	a5,a5,a3
     a80:	00579713          	slli	a4,a5,0x5
     a84:	0037d793          	srli	a5,a5,0x3
     a88:	fa0750e3          	bgez	a4,a28 <_stack_len+0x28>
     a8c:	00000793          	li	a5,0
     a90:	00100713          	li	a4,1
     a94:	f15ff06f          	j	9a8 <__divsf3+0x208>
     a98:	00100793          	li	a5,1
     a9c:	fb9ff06f          	j	a54 <_stack_len+0x54>
     aa0:	004007b7          	lui	a5,0x400
     aa4:	0ff00713          	li	a4,255
     aa8:	00000513          	li	a0,0
     aac:	efdff06f          	j	9a8 <__divsf3+0x208>
     ab0:	00000793          	li	a5,0
     ab4:	0ff00713          	li	a4,255
     ab8:	ef1ff06f          	j	9a8 <__divsf3+0x208>

00000abc <__gesf2>:
     abc:	00800737          	lui	a4,0x800
     ac0:	fff70713          	addi	a4,a4,-1 # 7fffff <_stack_start+0x6fa00f>
     ac4:	00a77633          	and	a2,a4,a0
     ac8:	01755693          	srli	a3,a0,0x17
     acc:	0ff6f693          	zext.b	a3,a3
     ad0:	01f55793          	srli	a5,a0,0x1f
     ad4:	00b77733          	and	a4,a4,a1
     ad8:	01f5d893          	srli	a7,a1,0x1f
     adc:	00060863          	beqz	a2,aec <__gesf2+0x30>
     ae0:	f0168813          	addi	a6,a3,-255
     ae4:	ffe00513          	li	a0,-2
     ae8:	06080463          	beqz	a6,b50 <__gesf2+0x94>
     aec:	0175d593          	srli	a1,a1,0x17
     af0:	0ff5f593          	zext.b	a1,a1
     af4:	00070863          	beqz	a4,b04 <__gesf2+0x48>
     af8:	f0158813          	addi	a6,a1,-255 # 3ffff01 <_stack_start+0x3ef9f11>
     afc:	ffe00513          	li	a0,-2
     b00:	04080863          	beqz	a6,b50 <__gesf2+0x94>
     b04:	00c6e533          	or	a0,a3,a2
     b08:	00e5e833          	or	a6,a1,a4
     b0c:	00051a63          	bnez	a0,b20 <__gesf2+0x64>
     b10:	04080063          	beqz	a6,b50 <__gesf2+0x94>
     b14:	00189513          	slli	a0,a7,0x1
     b18:	fff50513          	addi	a0,a0,-1
     b1c:	00008067          	ret
     b20:	00081863          	bnez	a6,b30 <__gesf2+0x74>
     b24:	40f007b3          	neg	a5,a5
     b28:	0017e513          	ori	a0,a5,1
     b2c:	00008067          	ret
     b30:	ff179ae3          	bne	a5,a7,b24 <__gesf2+0x68>
     b34:	fed5c8e3          	blt	a1,a3,b24 <__gesf2+0x68>
     b38:	00b6d663          	bge	a3,a1,b44 <__gesf2+0x88>
     b3c:	00179513          	slli	a0,a5,0x1
     b40:	fd9ff06f          	j	b18 <__gesf2+0x5c>
     b44:	fec760e3          	bltu	a4,a2,b24 <__gesf2+0x68>
     b48:	00000513          	li	a0,0
     b4c:	fee668e3          	bltu	a2,a4,b3c <__gesf2+0x80>
     b50:	00008067          	ret

00000b54 <__lesf2>:
     b54:	00800737          	lui	a4,0x800
     b58:	fff70713          	addi	a4,a4,-1 # 7fffff <_stack_start+0x6fa00f>
     b5c:	00a77633          	and	a2,a4,a0
     b60:	01755693          	srli	a3,a0,0x17
     b64:	0ff6f693          	zext.b	a3,a3
     b68:	01f55793          	srli	a5,a0,0x1f
     b6c:	00b77733          	and	a4,a4,a1
     b70:	01f5d893          	srli	a7,a1,0x1f
     b74:	00060863          	beqz	a2,b84 <__lesf2+0x30>
     b78:	f0168813          	addi	a6,a3,-255
     b7c:	00200513          	li	a0,2
     b80:	06080463          	beqz	a6,be8 <__lesf2+0x94>
     b84:	0175d593          	srli	a1,a1,0x17
     b88:	0ff5f593          	zext.b	a1,a1
     b8c:	00070863          	beqz	a4,b9c <__lesf2+0x48>
     b90:	f0158813          	addi	a6,a1,-255
     b94:	00200513          	li	a0,2
     b98:	04080863          	beqz	a6,be8 <__lesf2+0x94>
     b9c:	00c6e533          	or	a0,a3,a2
     ba0:	00e5e833          	or	a6,a1,a4
     ba4:	00051a63          	bnez	a0,bb8 <__lesf2+0x64>
     ba8:	04080063          	beqz	a6,be8 <__lesf2+0x94>
     bac:	00189513          	slli	a0,a7,0x1
     bb0:	fff50513          	addi	a0,a0,-1
     bb4:	00008067          	ret
     bb8:	00081863          	bnez	a6,bc8 <__lesf2+0x74>
     bbc:	40f007b3          	neg	a5,a5
     bc0:	0017e513          	ori	a0,a5,1
     bc4:	00008067          	ret
     bc8:	ff179ae3          	bne	a5,a7,bbc <__lesf2+0x68>
     bcc:	fed5c8e3          	blt	a1,a3,bbc <__lesf2+0x68>
     bd0:	00b6d663          	bge	a3,a1,bdc <__lesf2+0x88>
     bd4:	00179513          	slli	a0,a5,0x1
     bd8:	fd9ff06f          	j	bb0 <__lesf2+0x5c>
     bdc:	fec760e3          	bltu	a4,a2,bbc <__lesf2+0x68>
     be0:	00000513          	li	a0,0
     be4:	fee668e3          	bltu	a2,a4,bd4 <__lesf2+0x80>
     be8:	00008067          	ret

00000bec <__mulsf3>:
     bec:	fe010113          	addi	sp,sp,-32
     bf0:	01212823          	sw	s2,16(sp)
     bf4:	01755913          	srli	s2,a0,0x17
     bf8:	00912a23          	sw	s1,20(sp)
     bfc:	01312623          	sw	s3,12(sp)
     c00:	01512223          	sw	s5,4(sp)
     c04:	00951493          	slli	s1,a0,0x9
     c08:	00112e23          	sw	ra,28(sp)
     c0c:	00812c23          	sw	s0,24(sp)
     c10:	01412423          	sw	s4,8(sp)
     c14:	0ff97913          	zext.b	s2,s2
     c18:	00058a93          	mv	s5,a1
     c1c:	0094d493          	srli	s1,s1,0x9
     c20:	01f55993          	srli	s3,a0,0x1f
     c24:	18090463          	beqz	s2,dac <__mulsf3+0x1c0>
     c28:	0ff00793          	li	a5,255
     c2c:	1af90063          	beq	s2,a5,dcc <__mulsf3+0x1e0>
     c30:	00349493          	slli	s1,s1,0x3
     c34:	040007b7          	lui	a5,0x4000
     c38:	00f4e4b3          	or	s1,s1,a5
     c3c:	f8190913          	addi	s2,s2,-127
     c40:	00000a13          	li	s4,0
     c44:	017ad793          	srli	a5,s5,0x17
     c48:	009a9413          	slli	s0,s5,0x9
     c4c:	0ff7f793          	zext.b	a5,a5
     c50:	00945413          	srli	s0,s0,0x9
     c54:	01fada93          	srli	s5,s5,0x1f
     c58:	18078863          	beqz	a5,de8 <__mulsf3+0x1fc>
     c5c:	0ff00713          	li	a4,255
     c60:	1ae78463          	beq	a5,a4,e08 <__mulsf3+0x21c>
     c64:	00341413          	slli	s0,s0,0x3
     c68:	04000737          	lui	a4,0x4000
     c6c:	00e46433          	or	s0,s0,a4
     c70:	f8178793          	addi	a5,a5,-127 # 3ffff81 <_stack_start+0x3ef9f91>
     c74:	00000713          	li	a4,0
     c78:	00f90933          	add	s2,s2,a5
     c7c:	002a1793          	slli	a5,s4,0x2
     c80:	00e7e7b3          	or	a5,a5,a4
     c84:	00a00693          	li	a3,10
     c88:	00190613          	addi	a2,s2,1
     c8c:	1cf6ce63          	blt	a3,a5,e68 <__mulsf3+0x27c>
     c90:	00200593          	li	a1,2
     c94:	0159c9b3          	xor	s3,s3,s5
     c98:	00100693          	li	a3,1
     c9c:	18f5c463          	blt	a1,a5,e24 <__mulsf3+0x238>
     ca0:	fff78793          	addi	a5,a5,-1
     ca4:	1af6f063          	bgeu	a3,a5,e44 <__mulsf3+0x258>
     ca8:	0104d713          	srli	a4,s1,0x10
     cac:	01045793          	srli	a5,s0,0x10
     cb0:	01049493          	slli	s1,s1,0x10
     cb4:	01041413          	slli	s0,s0,0x10
     cb8:	0104d493          	srli	s1,s1,0x10
     cbc:	01045413          	srli	s0,s0,0x10
     cc0:	029405b3          	mul	a1,s0,s1
     cc4:	02870433          	mul	s0,a4,s0
     cc8:	02f70733          	mul	a4,a4,a5
     ccc:	029787b3          	mul	a5,a5,s1
     cd0:	008786b3          	add	a3,a5,s0
     cd4:	0105d793          	srli	a5,a1,0x10
     cd8:	00d787b3          	add	a5,a5,a3
     cdc:	0087f663          	bgeu	a5,s0,ce8 <__mulsf3+0xfc>
     ce0:	000106b7          	lui	a3,0x10
     ce4:	00d70733          	add	a4,a4,a3
     ce8:	01059593          	slli	a1,a1,0x10
     cec:	01079693          	slli	a3,a5,0x10
     cf0:	0105d593          	srli	a1,a1,0x10
     cf4:	00b686b3          	add	a3,a3,a1
     cf8:	0107d793          	srli	a5,a5,0x10
     cfc:	00669413          	slli	s0,a3,0x6
     d00:	00e787b3          	add	a5,a5,a4
     d04:	00679793          	slli	a5,a5,0x6
     d08:	00803433          	snez	s0,s0
     d0c:	01a6d693          	srli	a3,a3,0x1a
     d10:	00d46433          	or	s0,s0,a3
     d14:	00479713          	slli	a4,a5,0x4
     d18:	0087e433          	or	s0,a5,s0
     d1c:	16075463          	bgez	a4,e84 <__mulsf3+0x298>
     d20:	00145793          	srli	a5,s0,0x1
     d24:	00147413          	andi	s0,s0,1
     d28:	0087e433          	or	s0,a5,s0
     d2c:	07f60713          	addi	a4,a2,127
     d30:	14e05e63          	blez	a4,e8c <__mulsf3+0x2a0>
     d34:	00747793          	andi	a5,s0,7
     d38:	00078a63          	beqz	a5,d4c <__mulsf3+0x160>
     d3c:	00f47793          	andi	a5,s0,15
     d40:	00400693          	li	a3,4
     d44:	00d78463          	beq	a5,a3,d4c <__mulsf3+0x160>
     d48:	00d40433          	add	s0,s0,a3
     d4c:	00441793          	slli	a5,s0,0x4
     d50:	0007da63          	bgez	a5,d64 <__mulsf3+0x178>
     d54:	f80007b7          	lui	a5,0xf8000
     d58:	fff78793          	addi	a5,a5,-1 # f7ffffff <_stack_start+0xf7efa00f>
     d5c:	00f47433          	and	s0,s0,a5
     d60:	08060713          	addi	a4,a2,128
     d64:	0fe00793          	li	a5,254
     d68:	18e7ca63          	blt	a5,a4,efc <__mulsf3+0x310>
     d6c:	00345793          	srli	a5,s0,0x3
     d70:	01c12083          	lw	ra,28(sp)
     d74:	01812403          	lw	s0,24(sp)
     d78:	00979793          	slli	a5,a5,0x9
     d7c:	01771713          	slli	a4,a4,0x17
     d80:	0097d793          	srli	a5,a5,0x9
     d84:	01f99993          	slli	s3,s3,0x1f
     d88:	00f76733          	or	a4,a4,a5
     d8c:	01412483          	lw	s1,20(sp)
     d90:	01012903          	lw	s2,16(sp)
     d94:	00812a03          	lw	s4,8(sp)
     d98:	00412a83          	lw	s5,4(sp)
     d9c:	01376533          	or	a0,a4,s3
     da0:	00c12983          	lw	s3,12(sp)
     da4:	02010113          	addi	sp,sp,32
     da8:	00008067          	ret
     dac:	02048863          	beqz	s1,ddc <__mulsf3+0x1f0>
     db0:	00048513          	mv	a0,s1
     db4:	77c000ef          	jal	1530 <__clzsi2>
     db8:	ffb50793          	addi	a5,a0,-5
     dbc:	f8a00913          	li	s2,-118
     dc0:	00f494b3          	sll	s1,s1,a5
     dc4:	40a90933          	sub	s2,s2,a0
     dc8:	e79ff06f          	j	c40 <__mulsf3+0x54>
     dcc:	00200a13          	li	s4,2
     dd0:	e6048ae3          	beqz	s1,c44 <__mulsf3+0x58>
     dd4:	00300a13          	li	s4,3
     dd8:	e6dff06f          	j	c44 <__mulsf3+0x58>
     ddc:	00000913          	li	s2,0
     de0:	00100a13          	li	s4,1
     de4:	e61ff06f          	j	c44 <__mulsf3+0x58>
     de8:	02040863          	beqz	s0,e18 <__mulsf3+0x22c>
     dec:	00040513          	mv	a0,s0
     df0:	740000ef          	jal	1530 <__clzsi2>
     df4:	ffb50793          	addi	a5,a0,-5
     df8:	00f41433          	sll	s0,s0,a5
     dfc:	f8a00793          	li	a5,-118
     e00:	40a787b3          	sub	a5,a5,a0
     e04:	e71ff06f          	j	c74 <__mulsf3+0x88>
     e08:	00200713          	li	a4,2
     e0c:	e60406e3          	beqz	s0,c78 <__mulsf3+0x8c>
     e10:	00300713          	li	a4,3
     e14:	e65ff06f          	j	c78 <__mulsf3+0x8c>
     e18:	00000793          	li	a5,0
     e1c:	00100713          	li	a4,1
     e20:	e59ff06f          	j	c78 <__mulsf3+0x8c>
     e24:	00f697b3          	sll	a5,a3,a5
     e28:	5307f693          	andi	a3,a5,1328
     e2c:	04069663          	bnez	a3,e78 <__mulsf3+0x28c>
     e30:	2407f693          	andi	a3,a5,576
     e34:	0a069c63          	bnez	a3,eec <__mulsf3+0x300>
     e38:	0887f793          	andi	a5,a5,136
     e3c:	e60786e3          	beqz	a5,ca8 <__mulsf3+0xbc>
     e40:	000a8993          	mv	s3,s5
     e44:	00200793          	li	a5,2
     e48:	0af70a63          	beq	a4,a5,efc <__mulsf3+0x310>
     e4c:	00300793          	li	a5,3
     e50:	08f70e63          	beq	a4,a5,eec <__mulsf3+0x300>
     e54:	00100793          	li	a5,1
     e58:	ecf71ae3          	bne	a4,a5,d2c <__mulsf3+0x140>
     e5c:	00000793          	li	a5,0
     e60:	00000713          	li	a4,0
     e64:	f0dff06f          	j	d70 <__mulsf3+0x184>
     e68:	00f00693          	li	a3,15
     e6c:	08d78063          	beq	a5,a3,eec <__mulsf3+0x300>
     e70:	00b00693          	li	a3,11
     e74:	fcd786e3          	beq	a5,a3,e40 <__mulsf3+0x254>
     e78:	00048413          	mv	s0,s1
     e7c:	000a0713          	mv	a4,s4
     e80:	fc5ff06f          	j	e44 <__mulsf3+0x258>
     e84:	00090613          	mv	a2,s2
     e88:	ea5ff06f          	j	d2c <__mulsf3+0x140>
     e8c:	04070c63          	beqz	a4,ee4 <__mulsf3+0x2f8>
     e90:	fe600793          	li	a5,-26
     e94:	fcf744e3          	blt	a4,a5,e5c <__mulsf3+0x270>
     e98:	00100793          	li	a5,1
     e9c:	40e787b3          	sub	a5,a5,a4
     ea0:	09e60613          	addi	a2,a2,158
     ea4:	00f457b3          	srl	a5,s0,a5
     ea8:	00c41433          	sll	s0,s0,a2
     eac:	00803433          	snez	s0,s0
     eb0:	0087e7b3          	or	a5,a5,s0
     eb4:	0077f713          	andi	a4,a5,7
     eb8:	00070a63          	beqz	a4,ecc <__mulsf3+0x2e0>
     ebc:	00f7f713          	andi	a4,a5,15
     ec0:	00400693          	li	a3,4
     ec4:	00d70463          	beq	a4,a3,ecc <__mulsf3+0x2e0>
     ec8:	00d787b3          	add	a5,a5,a3
     ecc:	00579713          	slli	a4,a5,0x5
     ed0:	0037d793          	srli	a5,a5,0x3
     ed4:	f80756e3          	bgez	a4,e60 <__mulsf3+0x274>
     ed8:	00000793          	li	a5,0
     edc:	00100713          	li	a4,1
     ee0:	e91ff06f          	j	d70 <__mulsf3+0x184>
     ee4:	00100793          	li	a5,1
     ee8:	fb9ff06f          	j	ea0 <__mulsf3+0x2b4>
     eec:	004007b7          	lui	a5,0x400
     ef0:	0ff00713          	li	a4,255
     ef4:	00000993          	li	s3,0
     ef8:	e79ff06f          	j	d70 <__mulsf3+0x184>
     efc:	00000793          	li	a5,0
     f00:	0ff00713          	li	a4,255
     f04:	e6dff06f          	j	d70 <__mulsf3+0x184>

00000f08 <__subsf3>:
     f08:	00800737          	lui	a4,0x800
     f0c:	fff70713          	addi	a4,a4,-1 # 7fffff <_stack_start+0x6fa00f>
     f10:	0175d693          	srli	a3,a1,0x17
     f14:	00a777b3          	and	a5,a4,a0
     f18:	0ff6f693          	zext.b	a3,a3
     f1c:	00b77733          	and	a4,a4,a1
     f20:	ff010113          	addi	sp,sp,-16
     f24:	00371713          	slli	a4,a4,0x3
     f28:	f0168613          	addi	a2,a3,-255 # ff01 <_write+0xb7cd>
     f2c:	00812423          	sw	s0,8(sp)
     f30:	00912223          	sw	s1,4(sp)
     f34:	01755413          	srli	s0,a0,0x17
     f38:	01f55493          	srli	s1,a0,0x1f
     f3c:	00c03633          	snez	a2,a2
     f40:	00173513          	seqz	a0,a4
     f44:	00a66633          	or	a2,a2,a0
     f48:	01f5d593          	srli	a1,a1,0x1f
     f4c:	0ff47413          	zext.b	s0,s0
     f50:	00c5c5b3          	xor	a1,a1,a2
     f54:	00112623          	sw	ra,12(sp)
     f58:	01212023          	sw	s2,0(sp)
     f5c:	00379793          	slli	a5,a5,0x3
     f60:	40d40633          	sub	a2,s0,a3
     f64:	1c959c63          	bne	a1,s1,113c <__subsf3+0x234>
     f68:	08c05e63          	blez	a2,1004 <__subsf3+0xfc>
     f6c:	0ff00513          	li	a0,255
     f70:	02069663          	bnez	a3,f9c <__subsf3+0x94>
     f74:	00070e63          	beqz	a4,f90 <__subsf3+0x88>
     f78:	fff60593          	addi	a1,a2,-1
     f7c:	00059863          	bnez	a1,f8c <__subsf3+0x84>
     f80:	00e787b3          	add	a5,a5,a4
     f84:	00100413          	li	s0,1
     f88:	04c0006f          	j	fd4 <__subsf3+0xcc>
     f8c:	02a61063          	bne	a2,a0,fac <__subsf3+0xa4>
     f90:	00060413          	mv	s0,a2
     f94:	00078713          	mv	a4,a5
     f98:	3880006f          	j	1320 <__subsf3+0x418>
     f9c:	fea40ce3          	beq	s0,a0,f94 <__subsf3+0x8c>
     fa0:	040006b7          	lui	a3,0x4000
     fa4:	00d76733          	or	a4,a4,a3
     fa8:	00060593          	mv	a1,a2
     fac:	01b00613          	li	a2,27
     fb0:	00100693          	li	a3,1
     fb4:	00b64e63          	blt	a2,a1,fd0 <__subsf3+0xc8>
     fb8:	02000693          	li	a3,32
     fbc:	40b686b3          	sub	a3,a3,a1
     fc0:	00b75633          	srl	a2,a4,a1
     fc4:	00d71733          	sll	a4,a4,a3
     fc8:	00e03733          	snez	a4,a4
     fcc:	00e666b3          	or	a3,a2,a4
     fd0:	00d787b3          	add	a5,a5,a3
     fd4:	00579713          	slli	a4,a5,0x5
     fd8:	12075263          	bgez	a4,10fc <__subsf3+0x1f4>
     fdc:	00140413          	addi	s0,s0,1
     fe0:	0ff00713          	li	a4,255
     fe4:	36e40063          	beq	s0,a4,1344 <__subsf3+0x43c>
     fe8:	7e0006b7          	lui	a3,0x7e000
     fec:	0017d713          	srli	a4,a5,0x1
     ff0:	fff68693          	addi	a3,a3,-1 # 7dffffff <_stack_start+0x7defa00f>
     ff4:	00d77733          	and	a4,a4,a3
     ff8:	0017f793          	andi	a5,a5,1
     ffc:	00f767b3          	or	a5,a4,a5
    1000:	0fc0006f          	j	10fc <__subsf3+0x1f4>
    1004:	06060463          	beqz	a2,106c <__subsf3+0x164>
    1008:	40868633          	sub	a2,a3,s0
    100c:	0ff00513          	li	a0,255
    1010:	00041e63          	bnez	s0,102c <__subsf3+0x124>
    1014:	30078463          	beqz	a5,131c <__subsf3+0x414>
    1018:	fff60593          	addi	a1,a2,-1
    101c:	f60582e3          	beqz	a1,f80 <__subsf3+0x78>
    1020:	00a61e63          	bne	a2,a0,103c <__subsf3+0x134>
    1024:	0ff00413          	li	s0,255
    1028:	2f80006f          	j	1320 <__subsf3+0x418>
    102c:	fea68ce3          	beq	a3,a0,1024 <__subsf3+0x11c>
    1030:	040005b7          	lui	a1,0x4000
    1034:	00b7e7b3          	or	a5,a5,a1
    1038:	00060593          	mv	a1,a2
    103c:	01b00513          	li	a0,27
    1040:	00100613          	li	a2,1
    1044:	00b54e63          	blt	a0,a1,1060 <__subsf3+0x158>
    1048:	02000613          	li	a2,32
    104c:	40b60633          	sub	a2,a2,a1
    1050:	00b7d533          	srl	a0,a5,a1
    1054:	00c797b3          	sll	a5,a5,a2
    1058:	00f037b3          	snez	a5,a5
    105c:	00f56633          	or	a2,a0,a5
    1060:	00e607b3          	add	a5,a2,a4
    1064:	00068413          	mv	s0,a3
    1068:	f6dff06f          	j	fd4 <__subsf3+0xcc>
    106c:	00140693          	addi	a3,s0,1
    1070:	0fe6f613          	andi	a2,a3,254
    1074:	06061a63          	bnez	a2,10e8 <__subsf3+0x1e0>
    1078:	06041063          	bnez	s0,10d8 <__subsf3+0x1d0>
    107c:	28078c63          	beqz	a5,1314 <__subsf3+0x40c>
    1080:	08070a63          	beqz	a4,1114 <__subsf3+0x20c>
    1084:	00f70733          	add	a4,a4,a5
    1088:	00571793          	slli	a5,a4,0x5
    108c:	2807da63          	bgez	a5,1320 <__subsf3+0x418>
    1090:	1f8007b7          	lui	a5,0x1f800
    1094:	00375713          	srli	a4,a4,0x3
    1098:	fff78793          	addi	a5,a5,-1 # 1f7fffff <_stack_start+0x1f6fa00f>
    109c:	00f777b3          	and	a5,a4,a5
    10a0:	00100413          	li	s0,1
    10a4:	0ff47413          	zext.b	s0,s0
    10a8:	00979793          	slli	a5,a5,0x9
    10ac:	01741413          	slli	s0,s0,0x17
    10b0:	0097d793          	srli	a5,a5,0x9
    10b4:	00f46433          	or	s0,s0,a5
    10b8:	01f49513          	slli	a0,s1,0x1f
    10bc:	00c12083          	lw	ra,12(sp)
    10c0:	00a46533          	or	a0,s0,a0
    10c4:	00812403          	lw	s0,8(sp)
    10c8:	00412483          	lw	s1,4(sp)
    10cc:	00012903          	lw	s2,0(sp)
    10d0:	01010113          	addi	sp,sp,16
    10d4:	00008067          	ret
    10d8:	f40786e3          	beqz	a5,1024 <__subsf3+0x11c>
    10dc:	1a071e63          	bnez	a4,1298 <__subsf3+0x390>
    10e0:	00078713          	mv	a4,a5
    10e4:	f41ff06f          	j	1024 <__subsf3+0x11c>
    10e8:	0ff00613          	li	a2,255
    10ec:	24c68a63          	beq	a3,a2,1340 <__subsf3+0x438>
    10f0:	00e78733          	add	a4,a5,a4
    10f4:	00175793          	srli	a5,a4,0x1
    10f8:	00068413          	mv	s0,a3
    10fc:	0077f713          	andi	a4,a5,7
    1100:	00070a63          	beqz	a4,1114 <__subsf3+0x20c>
    1104:	00f7f713          	andi	a4,a5,15
    1108:	00400693          	li	a3,4
    110c:	00d70463          	beq	a4,a3,1114 <__subsf3+0x20c>
    1110:	00d787b3          	add	a5,a5,a3
    1114:	00579713          	slli	a4,a5,0x5
    1118:	e6075ee3          	bgez	a4,f94 <__subsf3+0x8c>
    111c:	00140413          	addi	s0,s0,1
    1120:	0ff00713          	li	a4,255
    1124:	22e40063          	beq	s0,a4,1344 <__subsf3+0x43c>
    1128:	1f800737          	lui	a4,0x1f800
    112c:	0037d793          	srli	a5,a5,0x3
    1130:	fff70713          	addi	a4,a4,-1 # 1f7fffff <_stack_start+0x1f6fa00f>
    1134:	00e7f7b3          	and	a5,a5,a4
    1138:	f6dff06f          	j	10a4 <__subsf3+0x19c>
    113c:	08c05063          	blez	a2,11bc <__subsf3+0x2b4>
    1140:	06069263          	bnez	a3,11a4 <__subsf3+0x29c>
    1144:	e40706e3          	beqz	a4,f90 <__subsf3+0x88>
    1148:	fff60593          	addi	a1,a2,-1
    114c:	00059863          	bnez	a1,115c <__subsf3+0x254>
    1150:	40e787b3          	sub	a5,a5,a4
    1154:	00100413          	li	s0,1
    1158:	0340006f          	j	118c <__subsf3+0x284>
    115c:	0ff00693          	li	a3,255
    1160:	e2d608e3          	beq	a2,a3,f90 <__subsf3+0x88>
    1164:	01b00613          	li	a2,27
    1168:	00100693          	li	a3,1
    116c:	00b64e63          	blt	a2,a1,1188 <__subsf3+0x280>
    1170:	02000693          	li	a3,32
    1174:	40b686b3          	sub	a3,a3,a1
    1178:	00b75633          	srl	a2,a4,a1
    117c:	00d71733          	sll	a4,a4,a3
    1180:	00e03733          	snez	a4,a4
    1184:	00e666b3          	or	a3,a2,a4
    1188:	40d787b3          	sub	a5,a5,a3
    118c:	00579713          	slli	a4,a5,0x5
    1190:	f60756e3          	bgez	a4,10fc <__subsf3+0x1f4>
    1194:	04000937          	lui	s2,0x4000
    1198:	fff90913          	addi	s2,s2,-1 # 3ffffff <_stack_start+0x3efa00f>
    119c:	0127f933          	and	s2,a5,s2
    11a0:	11c0006f          	j	12bc <__subsf3+0x3b4>
    11a4:	0ff00693          	li	a3,255
    11a8:	ded406e3          	beq	s0,a3,f94 <__subsf3+0x8c>
    11ac:	040006b7          	lui	a3,0x4000
    11b0:	00d76733          	or	a4,a4,a3
    11b4:	00060593          	mv	a1,a2
    11b8:	fadff06f          	j	1164 <__subsf3+0x25c>
    11bc:	06060e63          	beqz	a2,1238 <__subsf3+0x330>
    11c0:	40868633          	sub	a2,a3,s0
    11c4:	02041663          	bnez	s0,11f0 <__subsf3+0x2e8>
    11c8:	02078063          	beqz	a5,11e8 <__subsf3+0x2e0>
    11cc:	fff60513          	addi	a0,a2,-1
    11d0:	00051863          	bnez	a0,11e0 <__subsf3+0x2d8>
    11d4:	40f707b3          	sub	a5,a4,a5
    11d8:	00058493          	mv	s1,a1
    11dc:	f79ff06f          	j	1154 <__subsf3+0x24c>
    11e0:	0ff00813          	li	a6,255
    11e4:	03061063          	bne	a2,a6,1204 <__subsf3+0x2fc>
    11e8:	00060413          	mv	s0,a2
    11ec:	0680006f          	j	1254 <__subsf3+0x34c>
    11f0:	0ff00513          	li	a0,255
    11f4:	14a68263          	beq	a3,a0,1338 <__subsf3+0x430>
    11f8:	04000537          	lui	a0,0x4000
    11fc:	00a7e7b3          	or	a5,a5,a0
    1200:	00060513          	mv	a0,a2
    1204:	01b00813          	li	a6,27
    1208:	00100613          	li	a2,1
    120c:	00a84e63          	blt	a6,a0,1228 <__subsf3+0x320>
    1210:	02000613          	li	a2,32
    1214:	40a60633          	sub	a2,a2,a0
    1218:	00a7d833          	srl	a6,a5,a0
    121c:	00c797b3          	sll	a5,a5,a2
    1220:	00f037b3          	snez	a5,a5
    1224:	00f86633          	or	a2,a6,a5
    1228:	40c707b3          	sub	a5,a4,a2
    122c:	00068413          	mv	s0,a3
    1230:	00058493          	mv	s1,a1
    1234:	f59ff06f          	j	118c <__subsf3+0x284>
    1238:	00140693          	addi	a3,s0,1
    123c:	0fe6f693          	andi	a3,a3,254
    1240:	06069463          	bnez	a3,12a8 <__subsf3+0x3a0>
    1244:	04041863          	bnez	s0,1294 <__subsf3+0x38c>
    1248:	00079a63          	bnez	a5,125c <__subsf3+0x354>
    124c:	00000493          	li	s1,0
    1250:	e4070ae3          	beqz	a4,10a4 <__subsf3+0x19c>
    1254:	00058493          	mv	s1,a1
    1258:	0c80006f          	j	1320 <__subsf3+0x418>
    125c:	ea070ce3          	beqz	a4,1114 <__subsf3+0x20c>
    1260:	40e786b3          	sub	a3,a5,a4
    1264:	00569613          	slli	a2,a3,0x5
    1268:	00065c63          	bgez	a2,1280 <__subsf3+0x378>
    126c:	40f707b3          	sub	a5,a4,a5
    1270:	00058493          	mv	s1,a1
    1274:	00000413          	li	s0,0
    1278:	e20786e3          	beqz	a5,10a4 <__subsf3+0x19c>
    127c:	e81ff06f          	j	10fc <__subsf3+0x1f4>
    1280:	00068713          	mv	a4,a3
    1284:	08069e63          	bnez	a3,1320 <__subsf3+0x418>
    1288:	00000793          	li	a5,0
    128c:	00000493          	li	s1,0
    1290:	e15ff06f          	j	10a4 <__subsf3+0x19c>
    1294:	e40794e3          	bnez	a5,10dc <__subsf3+0x1d4>
    1298:	00000493          	li	s1,0
    129c:	0ff00413          	li	s0,255
    12a0:	004007b7          	lui	a5,0x400
    12a4:	e01ff06f          	j	10a4 <__subsf3+0x19c>
    12a8:	40e78933          	sub	s2,a5,a4
    12ac:	00591693          	slli	a3,s2,0x5
    12b0:	0406d263          	bgez	a3,12f4 <__subsf3+0x3ec>
    12b4:	40f70933          	sub	s2,a4,a5
    12b8:	00058493          	mv	s1,a1
    12bc:	00090513          	mv	a0,s2
    12c0:	270000ef          	jal	1530 <__clzsi2>
    12c4:	ffb50513          	addi	a0,a0,-5 # 3fffffb <_stack_start+0x3efa00b>
    12c8:	00a91933          	sll	s2,s2,a0
    12cc:	02854a63          	blt	a0,s0,1300 <__subsf3+0x3f8>
    12d0:	40850533          	sub	a0,a0,s0
    12d4:	00150513          	addi	a0,a0,1
    12d8:	02000713          	li	a4,32
    12dc:	40a70733          	sub	a4,a4,a0
    12e0:	00a957b3          	srl	a5,s2,a0
    12e4:	00e91933          	sll	s2,s2,a4
    12e8:	01203933          	snez	s2,s2
    12ec:	0127e7b3          	or	a5,a5,s2
    12f0:	f85ff06f          	j	1274 <__subsf3+0x36c>
    12f4:	fc0914e3          	bnez	s2,12bc <__subsf3+0x3b4>
    12f8:	00000413          	li	s0,0
    12fc:	f8dff06f          	j	1288 <__subsf3+0x380>
    1300:	fc0007b7          	lui	a5,0xfc000
    1304:	fff78793          	addi	a5,a5,-1 # fbffffff <_stack_start+0xfbefa00f>
    1308:	40a40433          	sub	s0,s0,a0
    130c:	00f977b3          	and	a5,s2,a5
    1310:	dedff06f          	j	10fc <__subsf3+0x1f4>
    1314:	00070793          	mv	a5,a4
    1318:	f5dff06f          	j	1274 <__subsf3+0x36c>
    131c:	00060413          	mv	s0,a2
    1320:	00375793          	srli	a5,a4,0x3
    1324:	0ff00713          	li	a4,255
    1328:	d6e41ee3          	bne	s0,a4,10a4 <__subsf3+0x19c>
    132c:	d6078ce3          	beqz	a5,10a4 <__subsf3+0x19c>
    1330:	004007b7          	lui	a5,0x400
    1334:	f59ff06f          	j	128c <__subsf3+0x384>
    1338:	00068413          	mv	s0,a3
    133c:	f19ff06f          	j	1254 <__subsf3+0x34c>
    1340:	00068413          	mv	s0,a3
    1344:	00000793          	li	a5,0
    1348:	d5dff06f          	j	10a4 <__subsf3+0x19c>

0000134c <__unordsf2>:
    134c:	008007b7          	lui	a5,0x800
    1350:	fff78793          	addi	a5,a5,-1 # 7fffff <_stack_start+0x6fa00f>
    1354:	00a7f733          	and	a4,a5,a0
    1358:	01755513          	srli	a0,a0,0x17
    135c:	0ff57513          	zext.b	a0,a0
    1360:	f0150513          	addi	a0,a0,-255
    1364:	00b7f7b3          	and	a5,a5,a1
    1368:	00051663          	bnez	a0,1374 <__unordsf2+0x28>
    136c:	00100513          	li	a0,1
    1370:	00071e63          	bnez	a4,138c <__unordsf2+0x40>
    1374:	0175d593          	srli	a1,a1,0x17
    1378:	0ff5f593          	zext.b	a1,a1
    137c:	f0158593          	addi	a1,a1,-255 # 3ffff01 <_stack_start+0x3ef9f11>
    1380:	00f037b3          	snez	a5,a5
    1384:	0015b593          	seqz	a1,a1
    1388:	00b7f533          	and	a0,a5,a1
    138c:	00008067          	ret

00001390 <__fixsfsi>:
    1390:	00800637          	lui	a2,0x800
    1394:	01755713          	srli	a4,a0,0x17
    1398:	fff60793          	addi	a5,a2,-1 # 7fffff <_stack_start+0x6fa00f>
    139c:	0ff77713          	zext.b	a4,a4
    13a0:	07e00593          	li	a1,126
    13a4:	00a7f7b3          	and	a5,a5,a0
    13a8:	01f55693          	srli	a3,a0,0x1f
    13ac:	04e5d663          	bge	a1,a4,13f8 <__fixsfsi+0x68>
    13b0:	09d00593          	li	a1,157
    13b4:	00e5da63          	bge	a1,a4,13c8 <__fixsfsi+0x38>
    13b8:	80000537          	lui	a0,0x80000
    13bc:	fff50513          	addi	a0,a0,-1 # 7fffffff <_stack_start+0x7fefa00f>
    13c0:	00a68533          	add	a0,a3,a0
    13c4:	00008067          	ret
    13c8:	00c7e533          	or	a0,a5,a2
    13cc:	09500793          	li	a5,149
    13d0:	00e7dc63          	bge	a5,a4,13e8 <__fixsfsi+0x58>
    13d4:	f6a70713          	addi	a4,a4,-150
    13d8:	00e51533          	sll	a0,a0,a4
    13dc:	02068063          	beqz	a3,13fc <__fixsfsi+0x6c>
    13e0:	40a00533          	neg	a0,a0
    13e4:	00008067          	ret
    13e8:	09600793          	li	a5,150
    13ec:	40e787b3          	sub	a5,a5,a4
    13f0:	00f55533          	srl	a0,a0,a5
    13f4:	fe9ff06f          	j	13dc <__fixsfsi+0x4c>
    13f8:	00000513          	li	a0,0
    13fc:	00008067          	ret

00001400 <__floatsisf>:
    1400:	ff010113          	addi	sp,sp,-16
    1404:	00112623          	sw	ra,12(sp)
    1408:	00812423          	sw	s0,8(sp)
    140c:	00912223          	sw	s1,4(sp)
    1410:	0e050463          	beqz	a0,14f8 <__floatsisf+0xf8>
    1414:	41f55793          	srai	a5,a0,0x1f
    1418:	00a7c433          	xor	s0,a5,a0
    141c:	40f40433          	sub	s0,s0,a5
    1420:	01f55493          	srli	s1,a0,0x1f
    1424:	00040513          	mv	a0,s0
    1428:	108000ef          	jal	1530 <__clzsi2>
    142c:	09e00793          	li	a5,158
    1430:	00050693          	mv	a3,a0
    1434:	40a78533          	sub	a0,a5,a0
    1438:	00700793          	li	a5,7
    143c:	04d7d063          	bge	a5,a3,147c <__floatsisf+0x7c>
    1440:	00800793          	li	a5,8
    1444:	0cf68063          	beq	a3,a5,1504 <__floatsisf+0x104>
    1448:	ff868693          	addi	a3,a3,-8 # 3fffff8 <_stack_start+0x3efa008>
    144c:	00d41433          	sll	s0,s0,a3
    1450:	00941413          	slli	s0,s0,0x9
    1454:	00945413          	srli	s0,s0,0x9
    1458:	01751513          	slli	a0,a0,0x17
    145c:	00c12083          	lw	ra,12(sp)
    1460:	00856533          	or	a0,a0,s0
    1464:	00812403          	lw	s0,8(sp)
    1468:	01f49493          	slli	s1,s1,0x1f
    146c:	00956533          	or	a0,a0,s1
    1470:	00412483          	lw	s1,4(sp)
    1474:	01010113          	addi	sp,sp,16
    1478:	00008067          	ret
    147c:	00400793          	li	a5,4
    1480:	00500713          	li	a4,5
    1484:	06d7c263          	blt	a5,a3,14e8 <__floatsisf+0xe8>
    1488:	01b68793          	addi	a5,a3,27
    148c:	00f417b3          	sll	a5,s0,a5
    1490:	40d70733          	sub	a4,a4,a3
    1494:	00f037b3          	snez	a5,a5
    1498:	00e45433          	srl	s0,s0,a4
    149c:	0087e433          	or	s0,a5,s0
    14a0:	fc000737          	lui	a4,0xfc000
    14a4:	fff70713          	addi	a4,a4,-1 # fbffffff <_stack_start+0xfbefa00f>
    14a8:	00747793          	andi	a5,s0,7
    14ac:	00e47733          	and	a4,s0,a4
    14b0:	02078863          	beqz	a5,14e0 <__floatsisf+0xe0>
    14b4:	00f47413          	andi	s0,s0,15
    14b8:	00400793          	li	a5,4
    14bc:	02f40263          	beq	s0,a5,14e0 <__floatsisf+0xe0>
    14c0:	00f70733          	add	a4,a4,a5
    14c4:	00571793          	slli	a5,a4,0x5
    14c8:	0007dc63          	bgez	a5,14e0 <__floatsisf+0xe0>
    14cc:	fc0007b7          	lui	a5,0xfc000
    14d0:	fff78793          	addi	a5,a5,-1 # fbffffff <_stack_start+0xfbefa00f>
    14d4:	00f77733          	and	a4,a4,a5
    14d8:	09f00793          	li	a5,159
    14dc:	40d78533          	sub	a0,a5,a3
    14e0:	00375413          	srli	s0,a4,0x3
    14e4:	f6dff06f          	j	1450 <__floatsisf+0x50>
    14e8:	fae68ce3          	beq	a3,a4,14a0 <__floatsisf+0xa0>
    14ec:	ffb68793          	addi	a5,a3,-5
    14f0:	00f41433          	sll	s0,s0,a5
    14f4:	fadff06f          	j	14a0 <__floatsisf+0xa0>
    14f8:	00000493          	li	s1,0
    14fc:	00000413          	li	s0,0
    1500:	f51ff06f          	j	1450 <__floatsisf+0x50>
    1504:	09600513          	li	a0,150
    1508:	f49ff06f          	j	1450 <__floatsisf+0x50>

0000150c <__mulsi3>:
    150c:	00050613          	mv	a2,a0
    1510:	00000513          	li	a0,0
    1514:	0015f693          	andi	a3,a1,1
    1518:	00068463          	beqz	a3,1520 <__mulsi3+0x14>
    151c:	00c50533          	add	a0,a0,a2
    1520:	0015d593          	srli	a1,a1,0x1
    1524:	00161613          	slli	a2,a2,0x1
    1528:	fe0596e3          	bnez	a1,1514 <__mulsi3+0x8>
    152c:	00008067          	ret

00001530 <__clzsi2>:
    1530:	000107b7          	lui	a5,0x10
    1534:	02f57a63          	bgeu	a0,a5,1568 <__clzsi2+0x38>
    1538:	10053793          	sltiu	a5,a0,256
    153c:	0017b793          	seqz	a5,a5
    1540:	00379793          	slli	a5,a5,0x3
    1544:	00100737          	lui	a4,0x100
    1548:	00f55533          	srl	a0,a0,a5
    154c:	08470713          	addi	a4,a4,132 # 100084 <__clz_tab>
    1550:	00a70733          	add	a4,a4,a0
    1554:	00074503          	lbu	a0,0(a4)
    1558:	02000693          	li	a3,32
    155c:	40f686b3          	sub	a3,a3,a5
    1560:	40a68533          	sub	a0,a3,a0
    1564:	00008067          	ret
    1568:	01000737          	lui	a4,0x1000
    156c:	01800793          	li	a5,24
    1570:	fce57ae3          	bgeu	a0,a4,1544 <__clzsi2+0x14>
    1574:	01000793          	li	a5,16
    1578:	fcdff06f          	j	1544 <__clzsi2+0x14>

0000157c <strcmp>:
    157c:	00b56733          	or	a4,a0,a1
    1580:	fff00393          	li	t2,-1
    1584:	00377713          	andi	a4,a4,3
    1588:	10071063          	bnez	a4,1688 <strcmp+0x10c>
    158c:	7f7f87b7          	lui	a5,0x7f7f8
    1590:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <_stack_start+0x7f6f1f8f>
    1594:	00052603          	lw	a2,0(a0)
    1598:	0005a683          	lw	a3,0(a1)
    159c:	00f672b3          	and	t0,a2,a5
    15a0:	00f66333          	or	t1,a2,a5
    15a4:	00f282b3          	add	t0,t0,a5
    15a8:	0062e2b3          	or	t0,t0,t1
    15ac:	10729263          	bne	t0,t2,16b0 <strcmp+0x134>
    15b0:	08d61663          	bne	a2,a3,163c <strcmp+0xc0>
    15b4:	00452603          	lw	a2,4(a0)
    15b8:	0045a683          	lw	a3,4(a1)
    15bc:	00f672b3          	and	t0,a2,a5
    15c0:	00f66333          	or	t1,a2,a5
    15c4:	00f282b3          	add	t0,t0,a5
    15c8:	0062e2b3          	or	t0,t0,t1
    15cc:	0c729e63          	bne	t0,t2,16a8 <strcmp+0x12c>
    15d0:	06d61663          	bne	a2,a3,163c <strcmp+0xc0>
    15d4:	00852603          	lw	a2,8(a0)
    15d8:	0085a683          	lw	a3,8(a1)
    15dc:	00f672b3          	and	t0,a2,a5
    15e0:	00f66333          	or	t1,a2,a5
    15e4:	00f282b3          	add	t0,t0,a5
    15e8:	0062e2b3          	or	t0,t0,t1
    15ec:	0c729863          	bne	t0,t2,16bc <strcmp+0x140>
    15f0:	04d61663          	bne	a2,a3,163c <strcmp+0xc0>
    15f4:	00c52603          	lw	a2,12(a0)
    15f8:	00c5a683          	lw	a3,12(a1)
    15fc:	00f672b3          	and	t0,a2,a5
    1600:	00f66333          	or	t1,a2,a5
    1604:	00f282b3          	add	t0,t0,a5
    1608:	0062e2b3          	or	t0,t0,t1
    160c:	0c729263          	bne	t0,t2,16d0 <strcmp+0x154>
    1610:	02d61663          	bne	a2,a3,163c <strcmp+0xc0>
    1614:	01052603          	lw	a2,16(a0)
    1618:	0105a683          	lw	a3,16(a1)
    161c:	00f672b3          	and	t0,a2,a5
    1620:	00f66333          	or	t1,a2,a5
    1624:	00f282b3          	add	t0,t0,a5
    1628:	0062e2b3          	or	t0,t0,t1
    162c:	0a729c63          	bne	t0,t2,16e4 <strcmp+0x168>
    1630:	01450513          	addi	a0,a0,20
    1634:	01458593          	addi	a1,a1,20
    1638:	f4d60ee3          	beq	a2,a3,1594 <strcmp+0x18>
    163c:	01061713          	slli	a4,a2,0x10
    1640:	01069793          	slli	a5,a3,0x10
    1644:	00f71e63          	bne	a4,a5,1660 <strcmp+0xe4>
    1648:	01065713          	srli	a4,a2,0x10
    164c:	0106d793          	srli	a5,a3,0x10
    1650:	40f70533          	sub	a0,a4,a5
    1654:	0ff57593          	zext.b	a1,a0
    1658:	02059063          	bnez	a1,1678 <strcmp+0xfc>
    165c:	00008067          	ret
    1660:	01075713          	srli	a4,a4,0x10
    1664:	0107d793          	srli	a5,a5,0x10
    1668:	40f70533          	sub	a0,a4,a5
    166c:	0ff57593          	zext.b	a1,a0
    1670:	00059463          	bnez	a1,1678 <strcmp+0xfc>
    1674:	00008067          	ret
    1678:	0ff77713          	zext.b	a4,a4
    167c:	0ff7f793          	zext.b	a5,a5
    1680:	40f70533          	sub	a0,a4,a5
    1684:	00008067          	ret
    1688:	00054603          	lbu	a2,0(a0)
    168c:	0005c683          	lbu	a3,0(a1)
    1690:	00150513          	addi	a0,a0,1
    1694:	00158593          	addi	a1,a1,1
    1698:	00d61463          	bne	a2,a3,16a0 <strcmp+0x124>
    169c:	fe0616e3          	bnez	a2,1688 <strcmp+0x10c>
    16a0:	40d60533          	sub	a0,a2,a3
    16a4:	00008067          	ret
    16a8:	00450513          	addi	a0,a0,4
    16ac:	00458593          	addi	a1,a1,4
    16b0:	fcd61ce3          	bne	a2,a3,1688 <strcmp+0x10c>
    16b4:	00000513          	li	a0,0
    16b8:	00008067          	ret
    16bc:	00850513          	addi	a0,a0,8
    16c0:	00858593          	addi	a1,a1,8
    16c4:	fcd612e3          	bne	a2,a3,1688 <strcmp+0x10c>
    16c8:	00000513          	li	a0,0
    16cc:	00008067          	ret
    16d0:	00c50513          	addi	a0,a0,12
    16d4:	00c58593          	addi	a1,a1,12
    16d8:	fad618e3          	bne	a2,a3,1688 <strcmp+0x10c>
    16dc:	00000513          	li	a0,0
    16e0:	00008067          	ret
    16e4:	01050513          	addi	a0,a0,16
    16e8:	01058593          	addi	a1,a1,16
    16ec:	f8d61ee3          	bne	a2,a3,1688 <strcmp+0x10c>
    16f0:	00000513          	li	a0,0
    16f4:	00008067          	ret

000016f8 <memset>:
    16f8:	00f00313          	li	t1,15
    16fc:	00050713          	mv	a4,a0
    1700:	02c37e63          	bgeu	t1,a2,173c <memset+0x44>
    1704:	00f77793          	andi	a5,a4,15
    1708:	0a079063          	bnez	a5,17a8 <memset+0xb0>
    170c:	08059263          	bnez	a1,1790 <memset+0x98>
    1710:	ff067693          	andi	a3,a2,-16
    1714:	00f67613          	andi	a2,a2,15
    1718:	00e686b3          	add	a3,a3,a4
    171c:	00b72023          	sw	a1,0(a4) # 1000000 <_stack_start+0xefa010>
    1720:	00b72223          	sw	a1,4(a4)
    1724:	00b72423          	sw	a1,8(a4)
    1728:	00b72623          	sw	a1,12(a4)
    172c:	01070713          	addi	a4,a4,16
    1730:	fed766e3          	bltu	a4,a3,171c <memset+0x24>
    1734:	00061463          	bnez	a2,173c <memset+0x44>
    1738:	00008067          	ret
    173c:	40c306b3          	sub	a3,t1,a2
    1740:	00269693          	slli	a3,a3,0x2
    1744:	00000297          	auipc	t0,0x0
    1748:	005686b3          	add	a3,a3,t0
    174c:	00c68067          	jr	12(a3)
    1750:	00b70723          	sb	a1,14(a4)
    1754:	00b706a3          	sb	a1,13(a4)
    1758:	00b70623          	sb	a1,12(a4)
    175c:	00b705a3          	sb	a1,11(a4)
    1760:	00b70523          	sb	a1,10(a4)
    1764:	00b704a3          	sb	a1,9(a4)
    1768:	00b70423          	sb	a1,8(a4)
    176c:	00b703a3          	sb	a1,7(a4)
    1770:	00b70323          	sb	a1,6(a4)
    1774:	00b702a3          	sb	a1,5(a4)
    1778:	00b70223          	sb	a1,4(a4)
    177c:	00b701a3          	sb	a1,3(a4)
    1780:	00b70123          	sb	a1,2(a4)
    1784:	00b700a3          	sb	a1,1(a4)
    1788:	00b70023          	sb	a1,0(a4)
    178c:	00008067          	ret
    1790:	0ff5f593          	zext.b	a1,a1
    1794:	00859693          	slli	a3,a1,0x8
    1798:	00d5e5b3          	or	a1,a1,a3
    179c:	01059693          	slli	a3,a1,0x10
    17a0:	00d5e5b3          	or	a1,a1,a3
    17a4:	f6dff06f          	j	1710 <memset+0x18>
    17a8:	00279693          	slli	a3,a5,0x2
    17ac:	00000297          	auipc	t0,0x0
    17b0:	005686b3          	add	a3,a3,t0
    17b4:	00008293          	mv	t0,ra
    17b8:	fa0680e7          	jalr	-96(a3)
    17bc:	00028093          	mv	ra,t0
    17c0:	ff078793          	addi	a5,a5,-16
    17c4:	40f70733          	sub	a4,a4,a5
    17c8:	00f60633          	add	a2,a2,a5
    17cc:	f6c378e3          	bgeu	t1,a2,173c <memset+0x44>
    17d0:	f3dff06f          	j	170c <memset+0x14>

000017d4 <__CTOR_LIST__>:
	...

000017dc <__CTOR_END__>:
	...

Disassembly of section .text._ZSt3expf:

000017e4 <_ZSt3expf>:
    17e4:	fe010113          	addi	sp,sp,-32
    17e8:	00112e23          	sw	ra,28(sp)
    17ec:	00812c23          	sw	s0,24(sp)
    17f0:	02010413          	addi	s0,sp,32
    17f4:	fea42623          	sw	a0,-20(s0)
    17f8:	fec42503          	lw	a0,-20(s0)
    17fc:	72c000ef          	jal	1f28 <expf>
    1800:	00050793          	mv	a5,a0
    1804:	00078513          	mv	a0,a5
    1808:	01c12083          	lw	ra,28(sp)
    180c:	01812403          	lw	s0,24(sp)
    1810:	02010113          	addi	sp,sp,32
    1814:	00008067          	ret

Disassembly of section .text._ZSt4tanhf:

00001818 <_ZSt4tanhf>:
    1818:	fe010113          	addi	sp,sp,-32
    181c:	00112e23          	sw	ra,28(sp)
    1820:	00812c23          	sw	s0,24(sp)
    1824:	02010413          	addi	s0,sp,32
    1828:	fea42623          	sw	a0,-20(s0)
    182c:	fec42503          	lw	a0,-20(s0)
    1830:	7a0000ef          	jal	1fd0 <tanhf>
    1834:	00050793          	mv	a5,a0
    1838:	00078513          	mv	a0,a5
    183c:	01c12083          	lw	ra,28(sp)
    1840:	01812403          	lw	s0,24(sp)
    1844:	02010113          	addi	sp,sp,32
    1848:	00008067          	ret

Disassembly of section .text._ZL10waitForDMAv:

0000184c <_ZL10waitForDMAv>:
    184c:	ff010113          	addi	sp,sp,-16
    1850:	00112623          	sw	ra,12(sp)
    1854:	00812423          	sw	s0,8(sp)
    1858:	01010413          	addi	s0,sp,16
    185c:	00000013          	nop
    1860:	001017b7          	lui	a5,0x101
    1864:	bc07a783          	lw	a5,-1088(a5) # 100bc0 <dma_done>
    1868:	0017b793          	seqz	a5,a5
    186c:	0ff7f793          	zext.b	a5,a5
    1870:	fe0798e3          	bnez	a5,1860 <_ZL10waitForDMAv+0x14>
    1874:	00000013          	nop
    1878:	00000013          	nop
    187c:	00c12083          	lw	ra,12(sp)
    1880:	00812403          	lw	s0,8(sp)
    1884:	01010113          	addi	sp,sp,16
    1888:	00008067          	ret

Disassembly of section .text._ZL10waitForMMAv:

0000188c <_ZL10waitForMMAv>:
    188c:	ff010113          	addi	sp,sp,-16
    1890:	00112623          	sw	ra,12(sp)
    1894:	00812423          	sw	s0,8(sp)
    1898:	01010413          	addi	s0,sp,16
    189c:	00000013          	nop
    18a0:	001017b7          	lui	a5,0x101
    18a4:	bc47a783          	lw	a5,-1084(a5) # 100bc4 <mma_done>
    18a8:	0017b793          	seqz	a5,a5
    18ac:	0ff7f793          	zext.b	a5,a5
    18b0:	fe0798e3          	bnez	a5,18a0 <_ZL10waitForMMAv+0x14>
    18b4:	001017b7          	lui	a5,0x101
    18b8:	bc07a223          	sw	zero,-1084(a5) # 100bc4 <mma_done>
    18bc:	00000013          	nop
    18c0:	00c12083          	lw	ra,12(sp)
    18c4:	00812403          	lw	s0,8(sp)
    18c8:	01010113          	addi	sp,sp,16
    18cc:	00008067          	ret

Disassembly of section .text._ZN3mlpIfLi2EE12setStoreAddrEv:

000018d0 <_ZN3mlpIfLi2EE12setStoreAddrEv>:
    18d0:	fd010113          	addi	sp,sp,-48
    18d4:	02112623          	sw	ra,44(sp)
    18d8:	02812423          	sw	s0,40(sp)
    18dc:	02912223          	sw	s1,36(sp)
    18e0:	03010413          	addi	s0,sp,48
    18e4:	fca42e23          	sw	a0,-36(s0)
    18e8:	fdc42783          	lw	a5,-36(s0)
    18ec:	0207a703          	lw	a4,32(a5)
    18f0:	fdc42783          	lw	a5,-36(s0)
    18f4:	00e7ae23          	sw	a4,28(a5)
    18f8:	fe042623          	sw	zero,-20(s0)
    18fc:	07c0006f          	j	1978 <_ZN3mlpIfLi2EE12setStoreAddrEv+0xa8>
    1900:	fdc42783          	lw	a5,-36(s0)
    1904:	01c7a483          	lw	s1,28(a5)
    1908:	fdc42683          	lw	a3,-36(s0)
    190c:	fec42703          	lw	a4,-20(s0)
    1910:	00070793          	mv	a5,a4
    1914:	00179793          	slli	a5,a5,0x1
    1918:	00e787b3          	add	a5,a5,a4
    191c:	00279793          	slli	a5,a5,0x2
    1920:	00f687b3          	add	a5,a3,a5
    1924:	0007a783          	lw	a5,0(a5)
    1928:	00178613          	addi	a2,a5,1
    192c:	fdc42683          	lw	a3,-36(s0)
    1930:	fec42703          	lw	a4,-20(s0)
    1934:	00070793          	mv	a5,a4
    1938:	00179793          	slli	a5,a5,0x1
    193c:	00e787b3          	add	a5,a5,a4
    1940:	00279793          	slli	a5,a5,0x2
    1944:	00f687b3          	add	a5,a3,a5
    1948:	0047a783          	lw	a5,4(a5)
    194c:	00078593          	mv	a1,a5
    1950:	00060513          	mv	a0,a2
    1954:	bb9ff0ef          	jal	150c <__mulsi3>
    1958:	00050793          	mv	a5,a0
    195c:	00279793          	slli	a5,a5,0x2
    1960:	00f48733          	add	a4,s1,a5
    1964:	fdc42783          	lw	a5,-36(s0)
    1968:	00e7ae23          	sw	a4,28(a5)
    196c:	fec42783          	lw	a5,-20(s0)
    1970:	00178793          	addi	a5,a5,1
    1974:	fef42623          	sw	a5,-20(s0)
    1978:	fec42703          	lw	a4,-20(s0)
    197c:	00100793          	li	a5,1
    1980:	f8e7d0e3          	bge	a5,a4,1900 <_ZN3mlpIfLi2EE12setStoreAddrEv+0x30>
    1984:	00000013          	nop
    1988:	00000013          	nop
    198c:	02c12083          	lw	ra,44(sp)
    1990:	02812403          	lw	s0,40(sp)
    1994:	02412483          	lw	s1,36(sp)
    1998:	03010113          	addi	sp,sp,48
    199c:	00008067          	ret

Disassembly of section .text._ZN3mlpIfLi2EE9loadInputEPf:

000019a0 <_ZN3mlpIfLi2EE9loadInputEPf>:
    19a0:	fd010113          	addi	sp,sp,-48
    19a4:	02112623          	sw	ra,44(sp)
    19a8:	02812423          	sw	s0,40(sp)
    19ac:	03010413          	addi	s0,sp,48
    19b0:	fca42e23          	sw	a0,-36(s0)
    19b4:	fcb42c23          	sw	a1,-40(s0)
    19b8:	fdc42783          	lw	a5,-36(s0)
    19bc:	01c7a783          	lw	a5,28(a5)
    19c0:	00078713          	mv	a4,a5
    19c4:	001007b7          	lui	a5,0x100
    19c8:	0407a783          	lw	a5,64(a5) # 100040 <_write+0xfb90c>
    19cc:	00f72023          	sw	a5,0(a4)
    19d0:	fe042623          	sw	zero,-20(s0)
    19d4:	0400006f          	j	1a14 <_ZN3mlpIfLi2EE9loadInputEPf+0x74>
    19d8:	fec42783          	lw	a5,-20(s0)
    19dc:	00279793          	slli	a5,a5,0x2
    19e0:	fd842703          	lw	a4,-40(s0)
    19e4:	00f707b3          	add	a5,a4,a5
    19e8:	fdc42703          	lw	a4,-36(s0)
    19ec:	01c72683          	lw	a3,28(a4)
    19f0:	fec42703          	lw	a4,-20(s0)
    19f4:	00170713          	addi	a4,a4,1
    19f8:	00271713          	slli	a4,a4,0x2
    19fc:	00e68733          	add	a4,a3,a4
    1a00:	0007a783          	lw	a5,0(a5)
    1a04:	00f72023          	sw	a5,0(a4)
    1a08:	fec42783          	lw	a5,-20(s0)
    1a0c:	00178793          	addi	a5,a5,1
    1a10:	fef42623          	sw	a5,-20(s0)
    1a14:	fdc42783          	lw	a5,-36(s0)
    1a18:	0187a783          	lw	a5,24(a5)
    1a1c:	fec42703          	lw	a4,-20(s0)
    1a20:	faf74ce3          	blt	a4,a5,19d8 <_ZN3mlpIfLi2EE9loadInputEPf+0x38>
    1a24:	00000013          	nop
    1a28:	00000013          	nop
    1a2c:	02c12083          	lw	ra,44(sp)
    1a30:	02812403          	lw	s0,40(sp)
    1a34:	03010113          	addi	sp,sp,48
    1a38:	00008067          	ret

Disassembly of section .text._ZN3mlpIfLi2EE3runEv:

00001a3c <_ZN3mlpIfLi2EE3runEv>:
    1a3c:	fb010113          	addi	sp,sp,-80
    1a40:	04112623          	sw	ra,76(sp)
    1a44:	04812423          	sw	s0,72(sp)
    1a48:	05010413          	addi	s0,sp,80
    1a4c:	faa42e23          	sw	a0,-68(s0)
    1a50:	fbc42783          	lw	a5,-68(s0)
    1a54:	01c7a783          	lw	a5,28(a5)
    1a58:	fef42623          	sw	a5,-20(s0)
    1a5c:	fbc42783          	lw	a5,-68(s0)
    1a60:	0207a783          	lw	a5,32(a5)
    1a64:	fef42423          	sw	a5,-24(s0)
    1a68:	fbc42783          	lw	a5,-68(s0)
    1a6c:	01c7a703          	lw	a4,28(a5)
    1a70:	fbc42783          	lw	a5,-68(s0)
    1a74:	0187a783          	lw	a5,24(a5)
    1a78:	00178793          	addi	a5,a5,1
    1a7c:	00279793          	slli	a5,a5,0x2
    1a80:	00f707b3          	add	a5,a4,a5
    1a84:	fef42223          	sw	a5,-28(s0)
    1a88:	fe042023          	sw	zero,-32(s0)
    1a8c:	14c0006f          	j	1bd8 <_ZN3mlpIfLi2EE3runEv+0x19c>
    1a90:	fe042703          	lw	a4,-32(s0)
    1a94:	00070793          	mv	a5,a4
    1a98:	00179793          	slli	a5,a5,0x1
    1a9c:	00e787b3          	add	a5,a5,a4
    1aa0:	00279793          	slli	a5,a5,0x2
    1aa4:	fbc42703          	lw	a4,-68(s0)
    1aa8:	00f707b3          	add	a5,a4,a5
    1aac:	fcf42c23          	sw	a5,-40(s0)
    1ab0:	fe042783          	lw	a5,-32(s0)
    1ab4:	02f04063          	bgtz	a5,1ad4 <_ZN3mlpIfLi2EE3runEv+0x98>
    1ab8:	fe442783          	lw	a5,-28(s0)
    1abc:	00100737          	lui	a4,0x100
    1ac0:	04072703          	lw	a4,64(a4) # 100040 <_write+0xfb90c>
    1ac4:	00e7a023          	sw	a4,0(a5)
    1ac8:	fe442783          	lw	a5,-28(s0)
    1acc:	00478793          	addi	a5,a5,4
    1ad0:	fef42223          	sw	a5,-28(s0)
    1ad4:	fd842783          	lw	a5,-40(s0)
    1ad8:	0007a783          	lw	a5,0(a5)
    1adc:	00178793          	addi	a5,a5,1
    1ae0:	fcf42a23          	sw	a5,-44(s0)
    1ae4:	fd842783          	lw	a5,-40(s0)
    1ae8:	0047a783          	lw	a5,4(a5)
    1aec:	fcf42823          	sw	a5,-48(s0)
    1af0:	fc042623          	sw	zero,-52(s0)
    1af4:	fd442783          	lw	a5,-44(s0)
    1af8:	fcf42423          	sw	a5,-56(s0)
    1afc:	fc842703          	lw	a4,-56(s0)
    1b00:	fd442783          	lw	a5,-44(s0)
    1b04:	00f707b3          	add	a5,a4,a5
    1b08:	fcf42223          	sw	a5,-60(s0)
    1b0c:	00100693          	li	a3,1
    1b10:	fd442603          	lw	a2,-44(s0)
    1b14:	fd442583          	lw	a1,-44(s0)
    1b18:	00100513          	li	a0,1
    1b1c:	edcfe0ef          	jal	1f8 <_Z10MMA_configiiii>
    1b20:	fc042e23          	sw	zero,-36(s0)
    1b24:	0880006f          	j	1bac <_ZN3mlpIfLi2EE3runEv+0x170>
    1b28:	fd442603          	lw	a2,-44(s0)
    1b2c:	00000593          	li	a1,0
    1b30:	fec42503          	lw	a0,-20(s0)
    1b34:	e20fe0ef          	jal	154 <_Z10DMA_configiii>
    1b38:	e88fe0ef          	jal	1c0 <_Z15DMA_runTransferv>
    1b3c:	d11ff0ef          	jal	184c <_ZL10waitForDMAv>
    1b40:	fd442603          	lw	a2,-44(s0)
    1b44:	fc842583          	lw	a1,-56(s0)
    1b48:	fe842503          	lw	a0,-24(s0)
    1b4c:	e08fe0ef          	jal	154 <_Z10DMA_configiii>
    1b50:	e70fe0ef          	jal	1c0 <_Z15DMA_runTransferv>
    1b54:	cf9ff0ef          	jal	184c <_ZL10waitForDMAv>
    1b58:	d35ff0ef          	jal	188c <_ZL10waitForMMAv>
    1b5c:	00100613          	li	a2,1
    1b60:	fe442583          	lw	a1,-28(s0)
    1b64:	fc442503          	lw	a0,-60(s0)
    1b68:	decfe0ef          	jal	154 <_Z10DMA_configiii>
    1b6c:	e54fe0ef          	jal	1c0 <_Z15DMA_runTransferv>
    1b70:	cddff0ef          	jal	184c <_ZL10waitForDMAv>
    1b74:	fe442583          	lw	a1,-28(s0)
    1b78:	fd842503          	lw	a0,-40(s0)
    1b7c:	080000ef          	jal	1bfc <_ZN5LayerIfE8activateEi>
    1b80:	fd442783          	lw	a5,-44(s0)
    1b84:	00279793          	slli	a5,a5,0x2
    1b88:	fe842703          	lw	a4,-24(s0)
    1b8c:	00f707b3          	add	a5,a4,a5
    1b90:	fef42423          	sw	a5,-24(s0)
    1b94:	fe442783          	lw	a5,-28(s0)
    1b98:	00478793          	addi	a5,a5,4
    1b9c:	fef42223          	sw	a5,-28(s0)
    1ba0:	fdc42783          	lw	a5,-36(s0)
    1ba4:	00178793          	addi	a5,a5,1
    1ba8:	fcf42e23          	sw	a5,-36(s0)
    1bac:	fdc42703          	lw	a4,-36(s0)
    1bb0:	fd042783          	lw	a5,-48(s0)
    1bb4:	f6f74ae3          	blt	a4,a5,1b28 <_ZN3mlpIfLi2EE3runEv+0xec>
    1bb8:	fd442783          	lw	a5,-44(s0)
    1bbc:	00279793          	slli	a5,a5,0x2
    1bc0:	fec42703          	lw	a4,-20(s0)
    1bc4:	00f707b3          	add	a5,a4,a5
    1bc8:	fef42623          	sw	a5,-20(s0)
    1bcc:	fe042783          	lw	a5,-32(s0)
    1bd0:	00178793          	addi	a5,a5,1
    1bd4:	fef42023          	sw	a5,-32(s0)
    1bd8:	fe042703          	lw	a4,-32(s0)
    1bdc:	00100793          	li	a5,1
    1be0:	eae7d8e3          	bge	a5,a4,1a90 <_ZN3mlpIfLi2EE3runEv+0x54>
    1be4:	00000013          	nop
    1be8:	00000013          	nop
    1bec:	04c12083          	lw	ra,76(sp)
    1bf0:	04812403          	lw	s0,72(sp)
    1bf4:	05010113          	addi	sp,sp,80
    1bf8:	00008067          	ret

Disassembly of section .text._ZN5LayerIfE8activateEi:

00001bfc <_ZN5LayerIfE8activateEi>:
    1bfc:	fe010113          	addi	sp,sp,-32
    1c00:	00112e23          	sw	ra,28(sp)
    1c04:	00812c23          	sw	s0,24(sp)
    1c08:	02010413          	addi	s0,sp,32
    1c0c:	fea42623          	sw	a0,-20(s0)
    1c10:	feb42423          	sw	a1,-24(s0)
    1c14:	fec42783          	lw	a5,-20(s0)
    1c18:	0087a703          	lw	a4,8(a5)
    1c1c:	001007b7          	lui	a5,0x100
    1c20:	00078593          	mv	a1,a5
    1c24:	00070513          	mv	a0,a4
    1c28:	955ff0ef          	jal	157c <strcmp>
    1c2c:	00050793          	mv	a5,a0
    1c30:	00079663          	bnez	a5,1c3c <_ZN5LayerIfE8activateEi+0x40>
    1c34:	fe842503          	lw	a0,-24(s0)
    1c38:	0f4000ef          	jal	1d2c <_Z4ReLUIfEvi>
    1c3c:	fec42783          	lw	a5,-20(s0)
    1c40:	0087a703          	lw	a4,8(a5) # 100008 <_write+0xfb8d4>
    1c44:	001007b7          	lui	a5,0x100
    1c48:	01078593          	addi	a1,a5,16 # 100010 <_write+0xfb8dc>
    1c4c:	00070513          	mv	a0,a4
    1c50:	92dff0ef          	jal	157c <strcmp>
    1c54:	00050793          	mv	a5,a0
    1c58:	00079663          	bnez	a5,1c64 <_ZN5LayerIfE8activateEi+0x68>
    1c5c:	fe842503          	lw	a0,-24(s0)
    1c60:	130000ef          	jal	1d90 <_Z7sigmoidIfEvi>
    1c64:	fec42783          	lw	a5,-20(s0)
    1c68:	0087a703          	lw	a4,8(a5)
    1c6c:	001007b7          	lui	a5,0x100
    1c70:	00878593          	addi	a1,a5,8 # 100008 <_write+0xfb8d4>
    1c74:	00070513          	mv	a0,a4
    1c78:	905ff0ef          	jal	157c <strcmp>
    1c7c:	00050793          	mv	a5,a0
    1c80:	02078263          	beqz	a5,1ca4 <_ZN5LayerIfE8activateEi+0xa8>
    1c84:	fec42783          	lw	a5,-20(s0)
    1c88:	0087a703          	lw	a4,8(a5)
    1c8c:	001007b7          	lui	a5,0x100
    1c90:	01878593          	addi	a1,a5,24 # 100018 <_write+0xfb8e4>
    1c94:	00070513          	mv	a0,a4
    1c98:	8e5ff0ef          	jal	157c <strcmp>
    1c9c:	00050793          	mv	a5,a0
    1ca0:	00079663          	bnez	a5,1cac <_ZN5LayerIfE8activateEi+0xb0>
    1ca4:	fe842503          	lw	a0,-24(s0)
    1ca8:	174000ef          	jal	1e1c <_Z4TanhIfEvi>
    1cac:	fec42783          	lw	a5,-20(s0)
    1cb0:	0087a703          	lw	a4,8(a5)
    1cb4:	001007b7          	lui	a5,0x100
    1cb8:	02078593          	addi	a1,a5,32 # 100020 <_write+0xfb8ec>
    1cbc:	00070513          	mv	a0,a4
    1cc0:	8bdff0ef          	jal	157c <strcmp>
    1cc4:	00050793          	mv	a5,a0
    1cc8:	00079c63          	bnez	a5,1ce0 <_ZN5LayerIfE8activateEi+0xe4>
    1ccc:	001007b7          	lui	a5,0x100
    1cd0:	0447a783          	lw	a5,68(a5) # 100044 <_write+0xfb910>
    1cd4:	00078593          	mv	a1,a5
    1cd8:	fe842503          	lw	a0,-24(s0)
    1cdc:	190000ef          	jal	1e6c <_Z9leakyReLUIfEviT_>
    1ce0:	fec42783          	lw	a5,-20(s0)
    1ce4:	0087a783          	lw	a5,8(a5)
    1ce8:	0007c783          	lbu	a5,0(a5)
    1cec:	02078263          	beqz	a5,1d10 <_ZN5LayerIfE8activateEi+0x114>
    1cf0:	fec42783          	lw	a5,-20(s0)
    1cf4:	0087a703          	lw	a4,8(a5)
    1cf8:	001007b7          	lui	a5,0x100
    1cfc:	02c78593          	addi	a1,a5,44 # 10002c <_write+0xfb8f8>
    1d00:	00070513          	mv	a0,a4
    1d04:	879ff0ef          	jal	157c <strcmp>
    1d08:	00050793          	mv	a5,a0
    1d0c:	00079663          	bnez	a5,1d18 <_ZN5LayerIfE8activateEi+0x11c>
    1d10:	fe842503          	lw	a0,-24(s0)
    1d14:	1cc000ef          	jal	1ee0 <_Z6linearIfEvi>
    1d18:	00000013          	nop
    1d1c:	01c12083          	lw	ra,28(sp)
    1d20:	01812403          	lw	s0,24(sp)
    1d24:	02010113          	addi	sp,sp,32
    1d28:	00008067          	ret

Disassembly of section .text._Z4ReLUIfEvi:

00001d2c <_Z4ReLUIfEvi>:
    1d2c:	fd010113          	addi	sp,sp,-48
    1d30:	02112623          	sw	ra,44(sp)
    1d34:	02812423          	sw	s0,40(sp)
    1d38:	03010413          	addi	s0,sp,48
    1d3c:	fca42e23          	sw	a0,-36(s0)
    1d40:	fdc42783          	lw	a5,-36(s0)
    1d44:	fef42623          	sw	a5,-20(s0)
    1d48:	fec42783          	lw	a5,-20(s0)
    1d4c:	0007a783          	lw	a5,0(a5)
    1d50:	fef42423          	sw	a5,-24(s0)
    1d54:	00000593          	li	a1,0
    1d58:	fe842503          	lw	a0,-24(s0)
    1d5c:	d61fe0ef          	jal	abc <__gesf2>
    1d60:	00050793          	mv	a5,a0
    1d64:	00f05663          	blez	a5,1d70 <_Z4ReLUIfEvi+0x44>
    1d68:	fe842783          	lw	a5,-24(s0)
    1d6c:	0080006f          	j	1d74 <_Z4ReLUIfEvi+0x48>
    1d70:	00000793          	li	a5,0
    1d74:	fec42703          	lw	a4,-20(s0)
    1d78:	00f72023          	sw	a5,0(a4)
    1d7c:	00000013          	nop
    1d80:	02c12083          	lw	ra,44(sp)
    1d84:	02812403          	lw	s0,40(sp)
    1d88:	03010113          	addi	sp,sp,48
    1d8c:	00008067          	ret

Disassembly of section .text._Z7sigmoidIfEvi:

00001d90 <_Z7sigmoidIfEvi>:
    1d90:	fd010113          	addi	sp,sp,-48
    1d94:	02112623          	sw	ra,44(sp)
    1d98:	02812423          	sw	s0,40(sp)
    1d9c:	03010413          	addi	s0,sp,48
    1da0:	fca42e23          	sw	a0,-36(s0)
    1da4:	fdc42783          	lw	a5,-36(s0)
    1da8:	fef42623          	sw	a5,-20(s0)
    1dac:	fec42783          	lw	a5,-20(s0)
    1db0:	0007a783          	lw	a5,0(a5)
    1db4:	fef42423          	sw	a5,-24(s0)
    1db8:	fe842703          	lw	a4,-24(s0)
    1dbc:	800007b7          	lui	a5,0x80000
    1dc0:	00f747b3          	xor	a5,a4,a5
    1dc4:	00078513          	mv	a0,a5
    1dc8:	a1dff0ef          	jal	17e4 <_ZSt3expf>
    1dcc:	00050713          	mv	a4,a0
    1dd0:	001007b7          	lui	a5,0x100
    1dd4:	0407a583          	lw	a1,64(a5) # 100040 <_write+0xfb90c>
    1dd8:	00070513          	mv	a0,a4
    1ddc:	d98fe0ef          	jal	374 <__addsf3>
    1de0:	00050793          	mv	a5,a0
    1de4:	00078713          	mv	a4,a5
    1de8:	001007b7          	lui	a5,0x100
    1dec:	00070593          	mv	a1,a4
    1df0:	0407a503          	lw	a0,64(a5) # 100040 <_write+0xfb90c>
    1df4:	9adfe0ef          	jal	7a0 <__divsf3>
    1df8:	00050793          	mv	a5,a0
    1dfc:	00078713          	mv	a4,a5
    1e00:	fec42783          	lw	a5,-20(s0)
    1e04:	00e7a023          	sw	a4,0(a5)
    1e08:	00000013          	nop
    1e0c:	02c12083          	lw	ra,44(sp)
    1e10:	02812403          	lw	s0,40(sp)
    1e14:	03010113          	addi	sp,sp,48
    1e18:	00008067          	ret

Disassembly of section .text._Z4TanhIfEvi:

00001e1c <_Z4TanhIfEvi>:
    1e1c:	fd010113          	addi	sp,sp,-48
    1e20:	02112623          	sw	ra,44(sp)
    1e24:	02812423          	sw	s0,40(sp)
    1e28:	03010413          	addi	s0,sp,48
    1e2c:	fca42e23          	sw	a0,-36(s0)
    1e30:	fdc42783          	lw	a5,-36(s0)
    1e34:	fef42623          	sw	a5,-20(s0)
    1e38:	fec42783          	lw	a5,-20(s0)
    1e3c:	0007a783          	lw	a5,0(a5)
    1e40:	fef42423          	sw	a5,-24(s0)
    1e44:	fe842503          	lw	a0,-24(s0)
    1e48:	9d1ff0ef          	jal	1818 <_ZSt4tanhf>
    1e4c:	00050713          	mv	a4,a0
    1e50:	fec42783          	lw	a5,-20(s0)
    1e54:	00e7a023          	sw	a4,0(a5)
    1e58:	00000013          	nop
    1e5c:	02c12083          	lw	ra,44(sp)
    1e60:	02812403          	lw	s0,40(sp)
    1e64:	03010113          	addi	sp,sp,48
    1e68:	00008067          	ret

Disassembly of section .text._Z9leakyReLUIfEviT_:

00001e6c <_Z9leakyReLUIfEviT_>:
    1e6c:	fd010113          	addi	sp,sp,-48
    1e70:	02112623          	sw	ra,44(sp)
    1e74:	02812423          	sw	s0,40(sp)
    1e78:	03010413          	addi	s0,sp,48
    1e7c:	fca42e23          	sw	a0,-36(s0)
    1e80:	fcb42c23          	sw	a1,-40(s0)
    1e84:	fdc42783          	lw	a5,-36(s0)
    1e88:	fef42623          	sw	a5,-20(s0)
    1e8c:	fec42783          	lw	a5,-20(s0)
    1e90:	0007a783          	lw	a5,0(a5)
    1e94:	fef42423          	sw	a5,-24(s0)
    1e98:	00000593          	li	a1,0
    1e9c:	fe842503          	lw	a0,-24(s0)
    1ea0:	c1dfe0ef          	jal	abc <__gesf2>
    1ea4:	00050793          	mv	a5,a0
    1ea8:	00f05663          	blez	a5,1eb4 <_Z9leakyReLUIfEviT_+0x48>
    1eac:	fe842783          	lw	a5,-24(s0)
    1eb0:	0140006f          	j	1ec4 <_Z9leakyReLUIfEviT_+0x58>
    1eb4:	fe842583          	lw	a1,-24(s0)
    1eb8:	fd842503          	lw	a0,-40(s0)
    1ebc:	d31fe0ef          	jal	bec <__mulsf3>
    1ec0:	00050793          	mv	a5,a0
    1ec4:	fec42703          	lw	a4,-20(s0)
    1ec8:	00f72023          	sw	a5,0(a4)
    1ecc:	00000013          	nop
    1ed0:	02c12083          	lw	ra,44(sp)
    1ed4:	02812403          	lw	s0,40(sp)
    1ed8:	03010113          	addi	sp,sp,48
    1edc:	00008067          	ret

Disassembly of section .text._Z6linearIfEvi:

00001ee0 <_Z6linearIfEvi>:
    1ee0:	fd010113          	addi	sp,sp,-48
    1ee4:	02112623          	sw	ra,44(sp)
    1ee8:	02812423          	sw	s0,40(sp)
    1eec:	03010413          	addi	s0,sp,48
    1ef0:	fca42e23          	sw	a0,-36(s0)
    1ef4:	fdc42783          	lw	a5,-36(s0)
    1ef8:	fef42623          	sw	a5,-20(s0)
    1efc:	fec42783          	lw	a5,-20(s0)
    1f00:	0007a783          	lw	a5,0(a5)
    1f04:	fef42423          	sw	a5,-24(s0)
    1f08:	fec42783          	lw	a5,-20(s0)
    1f0c:	fe842703          	lw	a4,-24(s0)
    1f10:	00e7a023          	sw	a4,0(a5)
    1f14:	00000013          	nop
    1f18:	02c12083          	lw	ra,44(sp)
    1f1c:	02812403          	lw	s0,40(sp)
    1f20:	03010113          	addi	sp,sp,48
    1f24:	00008067          	ret

Disassembly of section .text.expf:

00001f28 <expf>:
    1f28:	ff010113          	addi	sp,sp,-16
    1f2c:	00812423          	sw	s0,8(sp)
    1f30:	00912223          	sw	s1,4(sp)
    1f34:	00112623          	sw	ra,12(sp)
    1f38:	00050413          	mv	s0,a0
    1f3c:	119000ef          	jal	2854 <__ieee754_expf>
    1f40:	00050493          	mv	s1,a0
    1f44:	00040513          	mv	a0,s0
    1f48:	0f9000ef          	jal	2840 <finitef>
    1f4c:	02050663          	beqz	a0,1f78 <expf+0x50>
    1f50:	001007b7          	lui	a5,0x100
    1f54:	4807a583          	lw	a1,1152(a5) # 100480 <__clz_tab+0x3fc>
    1f58:	00040513          	mv	a0,s0
    1f5c:	b61fe0ef          	jal	abc <__gesf2>
    1f60:	02a04863          	bgtz	a0,1f90 <expf+0x68>
    1f64:	001007b7          	lui	a5,0x100
    1f68:	4847a583          	lw	a1,1156(a5) # 100484 <__clz_tab+0x400>
    1f6c:	00040513          	mv	a0,s0
    1f70:	be5fe0ef          	jal	b54 <__lesf2>
    1f74:	04054463          	bltz	a0,1fbc <expf+0x94>
    1f78:	00c12083          	lw	ra,12(sp)
    1f7c:	00812403          	lw	s0,8(sp)
    1f80:	00048513          	mv	a0,s1
    1f84:	00412483          	lw	s1,4(sp)
    1f88:	01010113          	addi	sp,sp,16
    1f8c:	00008067          	ret
    1f90:	4a1000ef          	jal	2c30 <__errno>
    1f94:	001007b7          	lui	a5,0x100
    1f98:	47c7a483          	lw	s1,1148(a5) # 10047c <__clz_tab+0x3f8>
    1f9c:	00c12083          	lw	ra,12(sp)
    1fa0:	00812403          	lw	s0,8(sp)
    1fa4:	02200713          	li	a4,34
    1fa8:	00e52023          	sw	a4,0(a0)
    1fac:	00048513          	mv	a0,s1
    1fb0:	00412483          	lw	s1,4(sp)
    1fb4:	01010113          	addi	sp,sp,16
    1fb8:	00008067          	ret
    1fbc:	475000ef          	jal	2c30 <__errno>
    1fc0:	02200793          	li	a5,34
    1fc4:	00f52023          	sw	a5,0(a0)
    1fc8:	00000493          	li	s1,0
    1fcc:	fadff06f          	j	1f78 <expf+0x50>

Disassembly of section .text.tanhf:

00001fd0 <tanhf>:
    1fd0:	800006b7          	lui	a3,0x80000
    1fd4:	fe010113          	addi	sp,sp,-32
    1fd8:	fff68793          	addi	a5,a3,-1 # 7fffffff <_stack_start+0x7fefa00f>
    1fdc:	00112e23          	sw	ra,28(sp)
    1fe0:	00a7f7b3          	and	a5,a5,a0
    1fe4:	7f800637          	lui	a2,0x7f800
    1fe8:	00050713          	mv	a4,a0
    1fec:	02c7ee63          	bltu	a5,a2,2028 <tanhf+0x58>
    1ff0:	001007b7          	lui	a5,0x100
    1ff4:	5007a503          	lw	a0,1280(a5) # 100500 <one>
    1ff8:	5007a783          	lw	a5,1280(a5)
    1ffc:	00812c23          	sw	s0,24(sp)
    2000:	00070593          	mv	a1,a4
    2004:	00078413          	mv	s0,a5
    2008:	0c074e63          	bltz	a4,20e4 <tanhf+0x114>
    200c:	f94fe0ef          	jal	7a0 <__divsf3>
    2010:	00040593          	mv	a1,s0
    2014:	b60fe0ef          	jal	374 <__addsf3>
    2018:	01812403          	lw	s0,24(sp)
    201c:	01c12083          	lw	ra,28(sp)
    2020:	02010113          	addi	sp,sp,32
    2024:	00008067          	ret
    2028:	41b00637          	lui	a2,0x41b00
    202c:	08c7fa63          	bgeu	a5,a2,20c0 <tanhf+0xf0>
    2030:	24000637          	lui	a2,0x24000
    2034:	0cc7e663          	bltu	a5,a2,2100 <tanhf+0x130>
    2038:	00812c23          	sw	s0,24(sp)
    203c:	3f800637          	lui	a2,0x3f800
    2040:	0ec7e063          	bltu	a5,a2,2120 <tanhf+0x150>
    2044:	00912a23          	sw	s1,20(sp)
    2048:	00a12423          	sw	a0,8(sp)
    204c:	7e8000ef          	jal	2834 <fabsf>
    2050:	001007b7          	lui	a5,0x100
    2054:	4fc7a583          	lw	a1,1276(a5) # 1004fc <two>
    2058:	b95fe0ef          	jal	bec <__mulsf3>
    205c:	124000ef          	jal	2180 <expm1f>
    2060:	001006b7          	lui	a3,0x100
    2064:	5006a783          	lw	a5,1280(a3) # 100500 <one>
    2068:	00050593          	mv	a1,a0
    206c:	00078413          	mv	s0,a5
    2070:	001007b7          	lui	a5,0x100
    2074:	4fc7a703          	lw	a4,1276(a5) # 1004fc <two>
    2078:	4fc7a503          	lw	a0,1276(a5)
    207c:	00070493          	mv	s1,a4
    2080:	af4fe0ef          	jal	374 <__addsf3>
    2084:	00050593          	mv	a1,a0
    2088:	00048513          	mv	a0,s1
    208c:	f14fe0ef          	jal	7a0 <__divsf3>
    2090:	00050593          	mv	a1,a0
    2094:	00040513          	mv	a0,s0
    2098:	e71fe0ef          	jal	f08 <__subsf3>
    209c:	00812703          	lw	a4,8(sp)
    20a0:	01812403          	lw	s0,24(sp)
    20a4:	01412483          	lw	s1,20(sp)
    20a8:	f6075ae3          	bgez	a4,201c <tanhf+0x4c>
    20ac:	01c12083          	lw	ra,28(sp)
    20b0:	800007b7          	lui	a5,0x80000
    20b4:	00a7c533          	xor	a0,a5,a0
    20b8:	02010113          	addi	sp,sp,32
    20bc:	00008067          	ret
    20c0:	001006b7          	lui	a3,0x100
    20c4:	001007b7          	lui	a5,0x100
    20c8:	00a12423          	sw	a0,8(sp)
    20cc:	5006a503          	lw	a0,1280(a3) # 100500 <one>
    20d0:	4f87a583          	lw	a1,1272(a5) # 1004f8 <tiny>
    20d4:	e35fe0ef          	jal	f08 <__subsf3>
    20d8:	00812703          	lw	a4,8(sp)
    20dc:	f40750e3          	bgez	a4,201c <tanhf+0x4c>
    20e0:	fcdff06f          	j	20ac <tanhf+0xdc>
    20e4:	ebcfe0ef          	jal	7a0 <__divsf3>
    20e8:	00040593          	mv	a1,s0
    20ec:	e1dfe0ef          	jal	f08 <__subsf3>
    20f0:	01c12083          	lw	ra,28(sp)
    20f4:	01812403          	lw	s0,24(sp)
    20f8:	02010113          	addi	sp,sp,32
    20fc:	00008067          	ret
    2100:	001007b7          	lui	a5,0x100
    2104:	5007a503          	lw	a0,1280(a5) # 100500 <one>
    2108:	00070593          	mv	a1,a4
    210c:	00e12423          	sw	a4,8(sp)
    2110:	a64fe0ef          	jal	374 <__addsf3>
    2114:	00812583          	lw	a1,8(sp)
    2118:	ad5fe0ef          	jal	bec <__mulsf3>
    211c:	f01ff06f          	j	201c <tanhf+0x4c>
    2120:	001007b7          	lui	a5,0x100
    2124:	4fc7a603          	lw	a2,1276(a5) # 1004fc <two>
    2128:	00a12623          	sw	a0,12(sp)
    212c:	00c12423          	sw	a2,8(sp)
    2130:	704000ef          	jal	2834 <fabsf>
    2134:	00812603          	lw	a2,8(sp)
    2138:	800006b7          	lui	a3,0x80000
    213c:	00050593          	mv	a1,a0
    2140:	00c6c533          	xor	a0,a3,a2
    2144:	aa9fe0ef          	jal	bec <__mulsf3>
    2148:	038000ef          	jal	2180 <expm1f>
    214c:	001007b7          	lui	a5,0x100
    2150:	00050593          	mv	a1,a0
    2154:	4fc7a503          	lw	a0,1276(a5) # 1004fc <two>
    2158:	800006b7          	lui	a3,0x80000
    215c:	00b6c433          	xor	s0,a3,a1
    2160:	a14fe0ef          	jal	374 <__addsf3>
    2164:	00050593          	mv	a1,a0
    2168:	00040513          	mv	a0,s0
    216c:	e34fe0ef          	jal	7a0 <__divsf3>
    2170:	00c12703          	lw	a4,12(sp)
    2174:	01812403          	lw	s0,24(sp)
    2178:	ea0752e3          	bgez	a4,201c <tanhf+0x4c>
    217c:	f31ff06f          	j	20ac <tanhf+0xdc>

Disassembly of section .text.expm1f:

00002180 <expm1f>:
    2180:	80000737          	lui	a4,0x80000
    2184:	fd010113          	addi	sp,sp,-48
    2188:	fff70793          	addi	a5,a4,-1 # 7fffffff <_stack_start+0x7fefa00f>
    218c:	4195c6b7          	lui	a3,0x4195c
    2190:	02812423          	sw	s0,40(sp)
    2194:	02912223          	sw	s1,36(sp)
    2198:	02112623          	sw	ra,44(sp)
    219c:	03212023          	sw	s2,32(sp)
    21a0:	01512a23          	sw	s5,20(sp)
    21a4:	00a7f7b3          	and	a5,a5,a0
    21a8:	84368693          	addi	a3,a3,-1981 # 4195b843 <_stack_start+0x41855853>
    21ac:	00050413          	mv	s0,a0
    21b0:	00a774b3          	and	s1,a4,a0
    21b4:	0cf6f063          	bgeu	a3,a5,2274 <expm1f+0xf4>
    21b8:	7f8006b7          	lui	a3,0x7f800
    21bc:	2af6e663          	bltu	a3,a5,2468 <expm1f+0x2e8>
    21c0:	44d78863          	beq	a5,a3,2610 <expm1f+0x490>
    21c4:	2c049463          	bnez	s1,248c <expm1f+0x30c>
    21c8:	42b176b7          	lui	a3,0x42b17
    21cc:	21768693          	addi	a3,a3,535 # 42b17217 <_stack_start+0x42a11227>
    21d0:	4cf6e063          	bltu	a3,a5,2690 <expm1f+0x510>
    21d4:	2a049c63          	bnez	s1,248c <expm1f+0x30c>
    21d8:	001007b7          	lui	a5,0x100
    21dc:	4a47a583          	lw	a1,1188(a5) # 1004a4 <__clz_tab+0x420>
    21e0:	01312e23          	sw	s3,28(sp)
    21e4:	01412c23          	sw	s4,24(sp)
    21e8:	01612823          	sw	s6,16(sp)
    21ec:	a01fe0ef          	jal	bec <__mulsf3>
    21f0:	001007b7          	lui	a5,0x100
    21f4:	00050593          	mv	a1,a0
    21f8:	4887a503          	lw	a0,1160(a5) # 100488 <__clz_tab+0x404>
    21fc:	00078a93          	mv	s5,a5
    2200:	974fe0ef          	jal	374 <__addsf3>
    2204:	98cff0ef          	jal	1390 <__fixsfsi>
    2208:	00050913          	mv	s2,a0
    220c:	9f4ff0ef          	jal	1400 <__floatsisf>
    2210:	001007b7          	lui	a5,0x100
    2214:	4a07a583          	lw	a1,1184(a5) # 1004a0 <__clz_tab+0x41c>
    2218:	00050993          	mv	s3,a0
    221c:	9d1fe0ef          	jal	bec <__mulsf3>
    2220:	00050593          	mv	a1,a0
    2224:	00040513          	mv	a0,s0
    2228:	ce1fe0ef          	jal	f08 <__subsf3>
    222c:	001007b7          	lui	a5,0x100
    2230:	4947a583          	lw	a1,1172(a5) # 100494 <__clz_tab+0x410>
    2234:	00050493          	mv	s1,a0
    2238:	00098513          	mv	a0,s3
    223c:	9b1fe0ef          	jal	bec <__mulsf3>
    2240:	00050793          	mv	a5,a0
    2244:	00078593          	mv	a1,a5
    2248:	00048513          	mv	a0,s1
    224c:	00f12623          	sw	a5,12(sp)
    2250:	cb9fe0ef          	jal	f08 <__subsf3>
    2254:	00050413          	mv	s0,a0
    2258:	00040593          	mv	a1,s0
    225c:	00048513          	mv	a0,s1
    2260:	ca9fe0ef          	jal	f08 <__subsf3>
    2264:	00c12583          	lw	a1,12(sp)
    2268:	ca1fe0ef          	jal	f08 <__subsf3>
    226c:	00050b13          	mv	s6,a0
    2270:	02c0006f          	j	229c <expm1f+0x11c>
    2274:	3eb176b7          	lui	a3,0x3eb17
    2278:	21868693          	addi	a3,a3,536 # 3eb17218 <_stack_start+0x3ea11228>
    227c:	1af6e663          	bltu	a3,a5,2428 <expm1f+0x2a8>
    2280:	33000737          	lui	a4,0x33000
    2284:	30e7e463          	bltu	a5,a4,258c <expm1f+0x40c>
    2288:	01312e23          	sw	s3,28(sp)
    228c:	01412c23          	sw	s4,24(sp)
    2290:	01612823          	sw	s6,16(sp)
    2294:	00000913          	li	s2,0
    2298:	00100ab7          	lui	s5,0x100
    229c:	488aa583          	lw	a1,1160(s5) # 100488 <__clz_tab+0x404>
    22a0:	00040513          	mv	a0,s0
    22a4:	949fe0ef          	jal	bec <__mulsf3>
    22a8:	00050593          	mv	a1,a0
    22ac:	00050a13          	mv	s4,a0
    22b0:	00040513          	mv	a0,s0
    22b4:	939fe0ef          	jal	bec <__mulsf3>
    22b8:	001007b7          	lui	a5,0x100
    22bc:	4ac7a583          	lw	a1,1196(a5) # 1004ac <__clz_tab+0x428>
    22c0:	00050493          	mv	s1,a0
    22c4:	929fe0ef          	jal	bec <__mulsf3>
    22c8:	001007b7          	lui	a5,0x100
    22cc:	4b07a583          	lw	a1,1200(a5) # 1004b0 <__clz_tab+0x42c>
    22d0:	8a4fe0ef          	jal	374 <__addsf3>
    22d4:	00048593          	mv	a1,s1
    22d8:	915fe0ef          	jal	bec <__mulsf3>
    22dc:	001007b7          	lui	a5,0x100
    22e0:	4b47a583          	lw	a1,1204(a5) # 1004b4 <__clz_tab+0x430>
    22e4:	c25fe0ef          	jal	f08 <__subsf3>
    22e8:	00048593          	mv	a1,s1
    22ec:	901fe0ef          	jal	bec <__mulsf3>
    22f0:	001007b7          	lui	a5,0x100
    22f4:	4b87a583          	lw	a1,1208(a5) # 1004b8 <__clz_tab+0x434>
    22f8:	87cfe0ef          	jal	374 <__addsf3>
    22fc:	00048593          	mv	a1,s1
    2300:	8edfe0ef          	jal	bec <__mulsf3>
    2304:	001007b7          	lui	a5,0x100
    2308:	4bc7a583          	lw	a1,1212(a5) # 1004bc <__clz_tab+0x438>
    230c:	bfdfe0ef          	jal	f08 <__subsf3>
    2310:	00048593          	mv	a1,s1
    2314:	8d9fe0ef          	jal	bec <__mulsf3>
    2318:	001007b7          	lui	a5,0x100
    231c:	4c07a583          	lw	a1,1216(a5) # 1004c0 <__clz_tab+0x43c>
    2320:	854fe0ef          	jal	374 <__addsf3>
    2324:	00050993          	mv	s3,a0
    2328:	00050593          	mv	a1,a0
    232c:	000a0513          	mv	a0,s4
    2330:	8bdfe0ef          	jal	bec <__mulsf3>
    2334:	001007b7          	lui	a5,0x100
    2338:	00050593          	mv	a1,a0
    233c:	4c47a503          	lw	a0,1220(a5) # 1004c4 <__clz_tab+0x440>
    2340:	bc9fe0ef          	jal	f08 <__subsf3>
    2344:	00050593          	mv	a1,a0
    2348:	00a12623          	sw	a0,12(sp)
    234c:	00098513          	mv	a0,s3
    2350:	bb9fe0ef          	jal	f08 <__subsf3>
    2354:	00c12583          	lw	a1,12(sp)
    2358:	00050993          	mv	s3,a0
    235c:	00040513          	mv	a0,s0
    2360:	88dfe0ef          	jal	bec <__mulsf3>
    2364:	001007b7          	lui	a5,0x100
    2368:	00050593          	mv	a1,a0
    236c:	4c87a503          	lw	a0,1224(a5) # 1004c8 <__clz_tab+0x444>
    2370:	b99fe0ef          	jal	f08 <__subsf3>
    2374:	00050593          	mv	a1,a0
    2378:	00098513          	mv	a0,s3
    237c:	c24fe0ef          	jal	7a0 <__divsf3>
    2380:	00048593          	mv	a1,s1
    2384:	869fe0ef          	jal	bec <__mulsf3>
    2388:	1a090e63          	beqz	s2,2544 <expm1f+0x3c4>
    238c:	000b0593          	mv	a1,s6
    2390:	b79fe0ef          	jal	f08 <__subsf3>
    2394:	00040593          	mv	a1,s0
    2398:	855fe0ef          	jal	bec <__mulsf3>
    239c:	000b0593          	mv	a1,s6
    23a0:	b69fe0ef          	jal	f08 <__subsf3>
    23a4:	00048593          	mv	a1,s1
    23a8:	b61fe0ef          	jal	f08 <__subsf3>
    23ac:	fff00793          	li	a5,-1
    23b0:	00050493          	mv	s1,a0
    23b4:	22f90863          	beq	s2,a5,25e4 <expm1f+0x464>
    23b8:	00100793          	li	a5,1
    23bc:	14f90063          	beq	s2,a5,24fc <expm1f+0x37c>
    23c0:	00190793          	addi	a5,s2,1
    23c4:	03900713          	li	a4,57
    23c8:	01791493          	slli	s1,s2,0x17
    23cc:	24f76a63          	bltu	a4,a5,2620 <expm1f+0x4a0>
    23d0:	01600793          	li	a5,22
    23d4:	2927c063          	blt	a5,s2,2654 <expm1f+0x4d4>
    23d8:	010007b7          	lui	a5,0x1000
    23dc:	00040593          	mv	a1,s0
    23e0:	4127d7b3          	sra	a5,a5,s2
    23e4:	3f800437          	lui	s0,0x3f800
    23e8:	40f40433          	sub	s0,s0,a5
    23ec:	b1dfe0ef          	jal	f08 <__subsf3>
    23f0:	00050593          	mv	a1,a0
    23f4:	00040513          	mv	a0,s0
    23f8:	b11fe0ef          	jal	f08 <__subsf3>
    23fc:	01c12983          	lw	s3,28(sp)
    2400:	01812a03          	lw	s4,24(sp)
    2404:	01012b03          	lw	s6,16(sp)
    2408:	00a48533          	add	a0,s1,a0
    240c:	02c12083          	lw	ra,44(sp)
    2410:	02812403          	lw	s0,40(sp)
    2414:	02412483          	lw	s1,36(sp)
    2418:	02012903          	lw	s2,32(sp)
    241c:	01412a83          	lw	s5,20(sp)
    2420:	03010113          	addi	sp,sp,48
    2424:	00008067          	ret
    2428:	3f8516b7          	lui	a3,0x3f851
    242c:	01312e23          	sw	s3,28(sp)
    2430:	01412c23          	sw	s4,24(sp)
    2434:	01612823          	sw	s6,16(sp)
    2438:	59168693          	addi	a3,a3,1425 # 3f851591 <_stack_start+0x3f74b5a1>
    243c:	08f6ee63          	bltu	a3,a5,24d8 <expm1f+0x358>
    2440:	001007b7          	lui	a5,0x100
    2444:	4a07a583          	lw	a1,1184(a5) # 1004a0 <__clz_tab+0x41c>
    2448:	18048063          	beqz	s1,25c8 <expm1f+0x448>
    244c:	f29fd0ef          	jal	374 <__addsf3>
    2450:	001007b7          	lui	a5,0x100
    2454:	4907a783          	lw	a5,1168(a5) # 100490 <__clz_tab+0x40c>
    2458:	00050493          	mv	s1,a0
    245c:	fff00913          	li	s2,-1
    2460:	00100ab7          	lui	s5,0x100
    2464:	de1ff06f          	j	2244 <expm1f+0xc4>
    2468:	00050593          	mv	a1,a0
    246c:	f09fd0ef          	jal	374 <__addsf3>
    2470:	02c12083          	lw	ra,44(sp)
    2474:	02812403          	lw	s0,40(sp)
    2478:	02412483          	lw	s1,36(sp)
    247c:	02012903          	lw	s2,32(sp)
    2480:	01412a83          	lw	s5,20(sp)
    2484:	03010113          	addi	sp,sp,48
    2488:	00008067          	ret
    248c:	001007b7          	lui	a5,0x100
    2490:	49c7a583          	lw	a1,1180(a5) # 10049c <__clz_tab+0x418>
    2494:	00040513          	mv	a0,s0
    2498:	eddfd0ef          	jal	374 <__addsf3>
    249c:	00000593          	li	a1,0
    24a0:	eb4fe0ef          	jal	b54 <__lesf2>
    24a4:	16054863          	bltz	a0,2614 <expm1f+0x494>
    24a8:	001007b7          	lui	a5,0x100
    24ac:	4a47a583          	lw	a1,1188(a5) # 1004a4 <__clz_tab+0x420>
    24b0:	00040513          	mv	a0,s0
    24b4:	01312e23          	sw	s3,28(sp)
    24b8:	01412c23          	sw	s4,24(sp)
    24bc:	01612823          	sw	s6,16(sp)
    24c0:	f2cfe0ef          	jal	bec <__mulsf3>
    24c4:	001007b7          	lui	a5,0x100
    24c8:	00050593          	mv	a1,a0
    24cc:	00100ab7          	lui	s5,0x100
    24d0:	48c7a503          	lw	a0,1164(a5) # 10048c <__clz_tab+0x408>
    24d4:	d2dff06f          	j	2200 <expm1f+0x80>
    24d8:	001007b7          	lui	a5,0x100
    24dc:	4a47a583          	lw	a1,1188(a5) # 1004a4 <__clz_tab+0x420>
    24e0:	f0cfe0ef          	jal	bec <__mulsf3>
    24e4:	00050593          	mv	a1,a0
    24e8:	1e048c63          	beqz	s1,26e0 <expm1f+0x560>
    24ec:	001007b7          	lui	a5,0x100
    24f0:	48c7a503          	lw	a0,1164(a5) # 10048c <__clz_tab+0x408>
    24f4:	00100ab7          	lui	s5,0x100
    24f8:	d09ff06f          	j	2200 <expm1f+0x80>
    24fc:	001007b7          	lui	a5,0x100
    2500:	4cc7a583          	lw	a1,1228(a5) # 1004cc <__clz_tab+0x448>
    2504:	00040513          	mv	a0,s0
    2508:	e4cfe0ef          	jal	b54 <__lesf2>
    250c:	1a055263          	bgez	a0,26b0 <expm1f+0x530>
    2510:	488aa583          	lw	a1,1160(s5) # 100488 <__clz_tab+0x404>
    2514:	00040513          	mv	a0,s0
    2518:	e5dfd0ef          	jal	374 <__addsf3>
    251c:	00050593          	mv	a1,a0
    2520:	00048513          	mv	a0,s1
    2524:	9e5fe0ef          	jal	f08 <__subsf3>
    2528:	001007b7          	lui	a5,0x100
    252c:	4d07a583          	lw	a1,1232(a5) # 1004d0 <__clz_tab+0x44c>
    2530:	ebcfe0ef          	jal	bec <__mulsf3>
    2534:	01c12983          	lw	s3,28(sp)
    2538:	01812a03          	lw	s4,24(sp)
    253c:	01012b03          	lw	s6,16(sp)
    2540:	ecdff06f          	j	240c <expm1f+0x28c>
    2544:	00050593          	mv	a1,a0
    2548:	00040513          	mv	a0,s0
    254c:	ea0fe0ef          	jal	bec <__mulsf3>
    2550:	00048593          	mv	a1,s1
    2554:	9b5fe0ef          	jal	f08 <__subsf3>
    2558:	00050593          	mv	a1,a0
    255c:	00040513          	mv	a0,s0
    2560:	9a9fe0ef          	jal	f08 <__subsf3>
    2564:	02c12083          	lw	ra,44(sp)
    2568:	02812403          	lw	s0,40(sp)
    256c:	01c12983          	lw	s3,28(sp)
    2570:	01812a03          	lw	s4,24(sp)
    2574:	01012b03          	lw	s6,16(sp)
    2578:	02412483          	lw	s1,36(sp)
    257c:	02012903          	lw	s2,32(sp)
    2580:	01412a83          	lw	s5,20(sp)
    2584:	03010113          	addi	sp,sp,48
    2588:	00008067          	ret
    258c:	001007b7          	lui	a5,0x100
    2590:	4a87a583          	lw	a1,1192(a5) # 1004a8 <__clz_tab+0x424>
    2594:	de1fd0ef          	jal	374 <__addsf3>
    2598:	00050593          	mv	a1,a0
    259c:	96dfe0ef          	jal	f08 <__subsf3>
    25a0:	00050593          	mv	a1,a0
    25a4:	00040513          	mv	a0,s0
    25a8:	961fe0ef          	jal	f08 <__subsf3>
    25ac:	02c12083          	lw	ra,44(sp)
    25b0:	02812403          	lw	s0,40(sp)
    25b4:	02412483          	lw	s1,36(sp)
    25b8:	02012903          	lw	s2,32(sp)
    25bc:	01412a83          	lw	s5,20(sp)
    25c0:	03010113          	addi	sp,sp,48
    25c4:	00008067          	ret
    25c8:	941fe0ef          	jal	f08 <__subsf3>
    25cc:	001007b7          	lui	a5,0x100
    25d0:	4947a783          	lw	a5,1172(a5) # 100494 <__clz_tab+0x410>
    25d4:	00050493          	mv	s1,a0
    25d8:	00100913          	li	s2,1
    25dc:	00100ab7          	lui	s5,0x100
    25e0:	c65ff06f          	j	2244 <expm1f+0xc4>
    25e4:	00050593          	mv	a1,a0
    25e8:	00040513          	mv	a0,s0
    25ec:	91dfe0ef          	jal	f08 <__subsf3>
    25f0:	488aa583          	lw	a1,1160(s5) # 100488 <__clz_tab+0x404>
    25f4:	df8fe0ef          	jal	bec <__mulsf3>
    25f8:	488aa583          	lw	a1,1160(s5)
    25fc:	90dfe0ef          	jal	f08 <__subsf3>
    2600:	01c12983          	lw	s3,28(sp)
    2604:	01812a03          	lw	s4,24(sp)
    2608:	01012b03          	lw	s6,16(sp)
    260c:	e01ff06f          	j	240c <expm1f+0x28c>
    2610:	de048ee3          	beqz	s1,240c <expm1f+0x28c>
    2614:	001007b7          	lui	a5,0x100
    2618:	4987a503          	lw	a0,1176(a5) # 100498 <__clz_tab+0x414>
    261c:	df1ff06f          	j	240c <expm1f+0x28c>
    2620:	00040593          	mv	a1,s0
    2624:	8e5fe0ef          	jal	f08 <__subsf3>
    2628:	00100437          	lui	s0,0x100
    262c:	00050593          	mv	a1,a0
    2630:	4c042503          	lw	a0,1216(s0) # 1004c0 <__clz_tab+0x43c>
    2634:	8d5fe0ef          	jal	f08 <__subsf3>
    2638:	4c042583          	lw	a1,1216(s0)
    263c:	00a48533          	add	a0,s1,a0
    2640:	8c9fe0ef          	jal	f08 <__subsf3>
    2644:	01c12983          	lw	s3,28(sp)
    2648:	01812a03          	lw	s4,24(sp)
    264c:	01012b03          	lw	s6,16(sp)
    2650:	dbdff06f          	j	240c <expm1f+0x28c>
    2654:	07f00593          	li	a1,127
    2658:	412585b3          	sub	a1,a1,s2
    265c:	01759593          	slli	a1,a1,0x17
    2660:	d15fd0ef          	jal	374 <__addsf3>
    2664:	00050593          	mv	a1,a0
    2668:	00040513          	mv	a0,s0
    266c:	89dfe0ef          	jal	f08 <__subsf3>
    2670:	001007b7          	lui	a5,0x100
    2674:	4c07a583          	lw	a1,1216(a5) # 1004c0 <__clz_tab+0x43c>
    2678:	cfdfd0ef          	jal	374 <__addsf3>
    267c:	00a48533          	add	a0,s1,a0
    2680:	01c12983          	lw	s3,28(sp)
    2684:	01812a03          	lw	s4,24(sp)
    2688:	01012b03          	lw	s6,16(sp)
    268c:	d81ff06f          	j	240c <expm1f+0x28c>
    2690:	02812403          	lw	s0,40(sp)
    2694:	02c12083          	lw	ra,44(sp)
    2698:	02412483          	lw	s1,36(sp)
    269c:	02012903          	lw	s2,32(sp)
    26a0:	01412a83          	lw	s5,20(sp)
    26a4:	00000513          	li	a0,0
    26a8:	03010113          	addi	sp,sp,48
    26ac:	0c40006f          	j	2770 <__math_oflowf>
    26b0:	00048593          	mv	a1,s1
    26b4:	00040513          	mv	a0,s0
    26b8:	851fe0ef          	jal	f08 <__subsf3>
    26bc:	00050593          	mv	a1,a0
    26c0:	cb5fd0ef          	jal	374 <__addsf3>
    26c4:	001007b7          	lui	a5,0x100
    26c8:	4c07a583          	lw	a1,1216(a5) # 1004c0 <__clz_tab+0x43c>
    26cc:	ca9fd0ef          	jal	374 <__addsf3>
    26d0:	01c12983          	lw	s3,28(sp)
    26d4:	01812a03          	lw	s4,24(sp)
    26d8:	01012b03          	lw	s6,16(sp)
    26dc:	d31ff06f          	j	240c <expm1f+0x28c>
    26e0:	001007b7          	lui	a5,0x100
    26e4:	4887a503          	lw	a0,1160(a5) # 100488 <__clz_tab+0x404>
    26e8:	00078a93          	mv	s5,a5
    26ec:	b15ff06f          	j	2200 <expm1f+0x80>

Disassembly of section .text.with_errnof:

000026f0 <with_errnof>:
    26f0:	fe010113          	addi	sp,sp,-32
    26f4:	00812c23          	sw	s0,24(sp)
    26f8:	00112e23          	sw	ra,28(sp)
    26fc:	00050413          	mv	s0,a0
    2700:	00b12623          	sw	a1,12(sp)
    2704:	52c000ef          	jal	2c30 <__errno>
    2708:	00c12583          	lw	a1,12(sp)
    270c:	01c12083          	lw	ra,28(sp)
    2710:	00b52023          	sw	a1,0(a0)
    2714:	00040513          	mv	a0,s0
    2718:	01812403          	lw	s0,24(sp)
    271c:	02010113          	addi	sp,sp,32
    2720:	00008067          	ret

Disassembly of section .text.xflowf:

00002724 <xflowf>:
    2724:	ff010113          	addi	sp,sp,-16
    2728:	00112623          	sw	ra,12(sp)
    272c:	02050063          	beqz	a0,274c <xflowf+0x28>
    2730:	80000537          	lui	a0,0x80000
    2734:	00b54533          	xor	a0,a0,a1
    2738:	cb4fe0ef          	jal	bec <__mulsf3>
    273c:	00c12083          	lw	ra,12(sp)
    2740:	02200593          	li	a1,34
    2744:	01010113          	addi	sp,sp,16
    2748:	fa9ff06f          	j	26f0 <with_errnof>
    274c:	00058513          	mv	a0,a1
    2750:	c9cfe0ef          	jal	bec <__mulsf3>
    2754:	00c12083          	lw	ra,12(sp)
    2758:	02200593          	li	a1,34
    275c:	01010113          	addi	sp,sp,16
    2760:	f91ff06f          	j	26f0 <with_errnof>

Disassembly of section .text.__math_uflowf:

00002764 <__math_uflowf>:
    2764:	001007b7          	lui	a5,0x100
    2768:	4d47a583          	lw	a1,1236(a5) # 1004d4 <__clz_tab+0x450>
    276c:	fb9ff06f          	j	2724 <xflowf>

Disassembly of section .text.__math_oflowf:

00002770 <__math_oflowf>:
    2770:	001007b7          	lui	a5,0x100
    2774:	4d87a583          	lw	a1,1240(a5) # 1004d8 <__clz_tab+0x454>
    2778:	fadff06f          	j	2724 <xflowf>

Disassembly of section .text.__math_divzerof:

0000277c <__math_divzerof>:
    277c:	ff010113          	addi	sp,sp,-16
    2780:	00112623          	sw	ra,12(sp)
    2784:	02050263          	beqz	a0,27a8 <__math_divzerof+0x2c>
    2788:	001007b7          	lui	a5,0x100
    278c:	4987a503          	lw	a0,1176(a5) # 100498 <__clz_tab+0x414>
    2790:	00000593          	li	a1,0
    2794:	80cfe0ef          	jal	7a0 <__divsf3>
    2798:	00c12083          	lw	ra,12(sp)
    279c:	02200593          	li	a1,34
    27a0:	01010113          	addi	sp,sp,16
    27a4:	f4dff06f          	j	26f0 <with_errnof>
    27a8:	001007b7          	lui	a5,0x100
    27ac:	4c07a503          	lw	a0,1216(a5) # 1004c0 <__clz_tab+0x43c>
    27b0:	00000593          	li	a1,0
    27b4:	fedfd0ef          	jal	7a0 <__divsf3>
    27b8:	00c12083          	lw	ra,12(sp)
    27bc:	02200593          	li	a1,34
    27c0:	01010113          	addi	sp,sp,16
    27c4:	f2dff06f          	j	26f0 <with_errnof>

Disassembly of section .text.__math_invalidf:

000027c8 <__math_invalidf>:
    27c8:	ff010113          	addi	sp,sp,-16
    27cc:	00050593          	mv	a1,a0
    27d0:	00112623          	sw	ra,12(sp)
    27d4:	00812423          	sw	s0,8(sp)
    27d8:	00912223          	sw	s1,4(sp)
    27dc:	00050413          	mv	s0,a0
    27e0:	f28fe0ef          	jal	f08 <__subsf3>
    27e4:	00050593          	mv	a1,a0
    27e8:	fb9fd0ef          	jal	7a0 <__divsf3>
    27ec:	00050493          	mv	s1,a0
    27f0:	00040593          	mv	a1,s0
    27f4:	00040513          	mv	a0,s0
    27f8:	b55fe0ef          	jal	134c <__unordsf2>
    27fc:	02051063          	bnez	a0,281c <__math_invalidf+0x54>
    2800:	00812403          	lw	s0,8(sp)
    2804:	00c12083          	lw	ra,12(sp)
    2808:	00048513          	mv	a0,s1
    280c:	00412483          	lw	s1,4(sp)
    2810:	02100593          	li	a1,33
    2814:	01010113          	addi	sp,sp,16
    2818:	ed9ff06f          	j	26f0 <with_errnof>
    281c:	00c12083          	lw	ra,12(sp)
    2820:	00812403          	lw	s0,8(sp)
    2824:	00048513          	mv	a0,s1
    2828:	00412483          	lw	s1,4(sp)
    282c:	01010113          	addi	sp,sp,16
    2830:	00008067          	ret

Disassembly of section .text.fabsf:

00002834 <fabsf>:
    2834:	00151513          	slli	a0,a0,0x1
    2838:	00155513          	srli	a0,a0,0x1
    283c:	00008067          	ret

Disassembly of section .text.finitef:

00002840 <finitef>:
    2840:	00151513          	slli	a0,a0,0x1
    2844:	7f8007b7          	lui	a5,0x7f800
    2848:	00155513          	srli	a0,a0,0x1
    284c:	00f53533          	sltu	a0,a0,a5
    2850:	00008067          	ret

Disassembly of section .text.__ieee754_expf:

00002854 <__ieee754_expf>:
    2854:	fd010113          	addi	sp,sp,-48
    2858:	00151793          	slli	a5,a0,0x1
    285c:	02812423          	sw	s0,40(sp)
    2860:	02112623          	sw	ra,44(sp)
    2864:	0017d793          	srli	a5,a5,0x1
    2868:	7f800737          	lui	a4,0x7f800
    286c:	00050413          	mv	s0,a0
    2870:	1af76063          	bltu	a4,a5,2a10 <__ieee754_expf+0x1bc>
    2874:	01f55693          	srli	a3,a0,0x1f
    2878:	2ae78e63          	beq	a5,a4,2b34 <__ieee754_expf+0x2e0>
    287c:	42b17737          	lui	a4,0x42b17
    2880:	21770713          	addi	a4,a4,535 # 42b17217 <_stack_start+0x42a11227>
    2884:	28a74463          	blt	a4,a0,2b0c <__ieee754_expf+0x2b8>
    2888:	00068863          	beqz	a3,2898 <__ieee754_expf+0x44>
    288c:	42cff737          	lui	a4,0x42cff
    2890:	1b570713          	addi	a4,a4,437 # 42cff1b5 <_stack_start+0x42bf91c5>
    2894:	28f76663          	bltu	a4,a5,2b20 <__ieee754_expf+0x2cc>
    2898:	3eb17737          	lui	a4,0x3eb17
    289c:	02912223          	sw	s1,36(sp)
    28a0:	03212023          	sw	s2,32(sp)
    28a4:	21870713          	addi	a4,a4,536 # 3eb17218 <_stack_start+0x3ea11228>
    28a8:	18f77063          	bgeu	a4,a5,2a28 <__ieee754_expf+0x1d4>
    28ac:	3f851737          	lui	a4,0x3f851
    28b0:	01312e23          	sw	s3,28(sp)
    28b4:	01412c23          	sw	s4,24(sp)
    28b8:	59170713          	addi	a4,a4,1425 # 3f851591 <_stack_start+0x3f74b5a1>
    28bc:	2ef76863          	bltu	a4,a5,2bac <__ieee754_expf+0x358>
    28c0:	001007b7          	lui	a5,0x100
    28c4:	00269713          	slli	a4,a3,0x2
    28c8:	50c78793          	addi	a5,a5,1292 # 10050c <ln2HI>
    28cc:	00e787b3          	add	a5,a5,a4
    28d0:	0007a583          	lw	a1,0(a5)
    28d4:	00040513          	mv	a0,s0
    28d8:	00d12623          	sw	a3,12(sp)
    28dc:	00e12423          	sw	a4,8(sp)
    28e0:	e28fe0ef          	jal	f08 <__subsf3>
    28e4:	00812703          	lw	a4,8(sp)
    28e8:	001007b7          	lui	a5,0x100
    28ec:	50478793          	addi	a5,a5,1284 # 100504 <ln2LO>
    28f0:	00c12683          	lw	a3,12(sp)
    28f4:	00e787b3          	add	a5,a5,a4
    28f8:	0007a783          	lw	a5,0(a5)
    28fc:	0016c713          	xori	a4,a3,1
    2900:	00050993          	mv	s3,a0
    2904:	00078a13          	mv	s4,a5
    2908:	40d70933          	sub	s2,a4,a3
    290c:	000a0593          	mv	a1,s4
    2910:	00098513          	mv	a0,s3
    2914:	df4fe0ef          	jal	f08 <__subsf3>
    2918:	00050593          	mv	a1,a0
    291c:	00050413          	mv	s0,a0
    2920:	accfe0ef          	jal	bec <__mulsf3>
    2924:	001007b7          	lui	a5,0x100
    2928:	4dc7a583          	lw	a1,1244(a5) # 1004dc <__clz_tab+0x458>
    292c:	00050493          	mv	s1,a0
    2930:	abcfe0ef          	jal	bec <__mulsf3>
    2934:	001007b7          	lui	a5,0x100
    2938:	4e07a583          	lw	a1,1248(a5) # 1004e0 <__clz_tab+0x45c>
    293c:	dccfe0ef          	jal	f08 <__subsf3>
    2940:	00048593          	mv	a1,s1
    2944:	aa8fe0ef          	jal	bec <__mulsf3>
    2948:	001007b7          	lui	a5,0x100
    294c:	4e47a583          	lw	a1,1252(a5) # 1004e4 <__clz_tab+0x460>
    2950:	a25fd0ef          	jal	374 <__addsf3>
    2954:	00048593          	mv	a1,s1
    2958:	a94fe0ef          	jal	bec <__mulsf3>
    295c:	001007b7          	lui	a5,0x100
    2960:	4e87a583          	lw	a1,1256(a5) # 1004e8 <__clz_tab+0x464>
    2964:	da4fe0ef          	jal	f08 <__subsf3>
    2968:	00048593          	mv	a1,s1
    296c:	a80fe0ef          	jal	bec <__mulsf3>
    2970:	001007b7          	lui	a5,0x100
    2974:	4ec7a583          	lw	a1,1260(a5) # 1004ec <__clz_tab+0x468>
    2978:	9fdfd0ef          	jal	374 <__addsf3>
    297c:	00048593          	mv	a1,s1
    2980:	a6cfe0ef          	jal	bec <__mulsf3>
    2984:	00050593          	mv	a1,a0
    2988:	00040513          	mv	a0,s0
    298c:	d7cfe0ef          	jal	f08 <__subsf3>
    2990:	00050593          	mv	a1,a0
    2994:	00a12423          	sw	a0,8(sp)
    2998:	00040513          	mv	a0,s0
    299c:	a50fe0ef          	jal	bec <__mulsf3>
    29a0:	00812783          	lw	a5,8(sp)
    29a4:	00050493          	mv	s1,a0
    29a8:	26090c63          	beqz	s2,2c20 <__ieee754_expf+0x3cc>
    29ac:	00100737          	lui	a4,0x100
    29b0:	4f072503          	lw	a0,1264(a4) # 1004f0 <__clz_tab+0x46c>
    29b4:	00078593          	mv	a1,a5
    29b8:	d50fe0ef          	jal	f08 <__subsf3>
    29bc:	00050593          	mv	a1,a0
    29c0:	00048513          	mv	a0,s1
    29c4:	dddfd0ef          	jal	7a0 <__divsf3>
    29c8:	00050593          	mv	a1,a0
    29cc:	000a0513          	mv	a0,s4
    29d0:	d38fe0ef          	jal	f08 <__subsf3>
    29d4:	00098593          	mv	a1,s3
    29d8:	d30fe0ef          	jal	f08 <__subsf3>
    29dc:	001007b7          	lui	a5,0x100
    29e0:	00050593          	mv	a1,a0
    29e4:	4c07a503          	lw	a0,1216(a5) # 1004c0 <__clz_tab+0x43c>
    29e8:	d20fe0ef          	jal	f08 <__subsf3>
    29ec:	f8300793          	li	a5,-125
    29f0:	14f94a63          	blt	s2,a5,2b44 <__ieee754_expf+0x2f0>
    29f4:	01791793          	slli	a5,s2,0x17
    29f8:	02412483          	lw	s1,36(sp)
    29fc:	02012903          	lw	s2,32(sp)
    2a00:	01c12983          	lw	s3,28(sp)
    2a04:	01812a03          	lw	s4,24(sp)
    2a08:	00a78533          	add	a0,a5,a0
    2a0c:	00c0006f          	j	2a18 <__ieee754_expf+0x1c4>
    2a10:	00050593          	mv	a1,a0
    2a14:	961fd0ef          	jal	374 <__addsf3>
    2a18:	02c12083          	lw	ra,44(sp)
    2a1c:	02812403          	lw	s0,40(sp)
    2a20:	03010113          	addi	sp,sp,48
    2a24:	00008067          	ret
    2a28:	34000737          	lui	a4,0x34000
    2a2c:	14e7e263          	bltu	a5,a4,2b70 <__ieee754_expf+0x31c>
    2a30:	00100937          	lui	s2,0x100
    2a34:	00040593          	mv	a1,s0
    2a38:	00040513          	mv	a0,s0
    2a3c:	9b0fe0ef          	jal	bec <__mulsf3>
    2a40:	001007b7          	lui	a5,0x100
    2a44:	4dc7a583          	lw	a1,1244(a5) # 1004dc <__clz_tab+0x458>
    2a48:	00050493          	mv	s1,a0
    2a4c:	9a0fe0ef          	jal	bec <__mulsf3>
    2a50:	001007b7          	lui	a5,0x100
    2a54:	4e07a583          	lw	a1,1248(a5) # 1004e0 <__clz_tab+0x45c>
    2a58:	cb0fe0ef          	jal	f08 <__subsf3>
    2a5c:	00048593          	mv	a1,s1
    2a60:	98cfe0ef          	jal	bec <__mulsf3>
    2a64:	001007b7          	lui	a5,0x100
    2a68:	4e47a583          	lw	a1,1252(a5) # 1004e4 <__clz_tab+0x460>
    2a6c:	909fd0ef          	jal	374 <__addsf3>
    2a70:	00048593          	mv	a1,s1
    2a74:	978fe0ef          	jal	bec <__mulsf3>
    2a78:	001007b7          	lui	a5,0x100
    2a7c:	4e87a583          	lw	a1,1256(a5) # 1004e8 <__clz_tab+0x464>
    2a80:	c88fe0ef          	jal	f08 <__subsf3>
    2a84:	00048593          	mv	a1,s1
    2a88:	964fe0ef          	jal	bec <__mulsf3>
    2a8c:	001007b7          	lui	a5,0x100
    2a90:	4ec7a583          	lw	a1,1260(a5) # 1004ec <__clz_tab+0x468>
    2a94:	8e1fd0ef          	jal	374 <__addsf3>
    2a98:	00048593          	mv	a1,s1
    2a9c:	950fe0ef          	jal	bec <__mulsf3>
    2aa0:	00050593          	mv	a1,a0
    2aa4:	00040513          	mv	a0,s0
    2aa8:	c60fe0ef          	jal	f08 <__subsf3>
    2aac:	00050793          	mv	a5,a0
    2ab0:	00078593          	mv	a1,a5
    2ab4:	00040513          	mv	a0,s0
    2ab8:	00f12423          	sw	a5,8(sp)
    2abc:	930fe0ef          	jal	bec <__mulsf3>
    2ac0:	00100737          	lui	a4,0x100
    2ac4:	4f072583          	lw	a1,1264(a4) # 1004f0 <__clz_tab+0x46c>
    2ac8:	00050493          	mv	s1,a0
    2acc:	00812503          	lw	a0,8(sp)
    2ad0:	c38fe0ef          	jal	f08 <__subsf3>
    2ad4:	00050593          	mv	a1,a0
    2ad8:	00048513          	mv	a0,s1
    2adc:	cc5fd0ef          	jal	7a0 <__divsf3>
    2ae0:	00040593          	mv	a1,s0
    2ae4:	c24fe0ef          	jal	f08 <__subsf3>
    2ae8:	00050593          	mv	a1,a0
    2aec:	4c092503          	lw	a0,1216(s2) # 1004c0 <__clz_tab+0x43c>
    2af0:	c18fe0ef          	jal	f08 <__subsf3>
    2af4:	02c12083          	lw	ra,44(sp)
    2af8:	02812403          	lw	s0,40(sp)
    2afc:	02412483          	lw	s1,36(sp)
    2b00:	02012903          	lw	s2,32(sp)
    2b04:	03010113          	addi	sp,sp,48
    2b08:	00008067          	ret
    2b0c:	02812403          	lw	s0,40(sp)
    2b10:	02c12083          	lw	ra,44(sp)
    2b14:	00000513          	li	a0,0
    2b18:	03010113          	addi	sp,sp,48
    2b1c:	c55ff06f          	j	2770 <__math_oflowf>
    2b20:	02812403          	lw	s0,40(sp)
    2b24:	02c12083          	lw	ra,44(sp)
    2b28:	00000513          	li	a0,0
    2b2c:	03010113          	addi	sp,sp,48
    2b30:	c35ff06f          	j	2764 <__math_uflowf>
    2b34:	00000513          	li	a0,0
    2b38:	ee0690e3          	bnez	a3,2a18 <__ieee754_expf+0x1c4>
    2b3c:	00040513          	mv	a0,s0
    2b40:	ed9ff06f          	j	2a18 <__ieee754_expf+0x1c4>
    2b44:	00100737          	lui	a4,0x100
    2b48:	06490793          	addi	a5,s2,100
    2b4c:	4f472583          	lw	a1,1268(a4) # 1004f4 <__clz_tab+0x470>
    2b50:	01779793          	slli	a5,a5,0x17
    2b54:	00a78533          	add	a0,a5,a0
    2b58:	894fe0ef          	jal	bec <__mulsf3>
    2b5c:	02412483          	lw	s1,36(sp)
    2b60:	02012903          	lw	s2,32(sp)
    2b64:	01c12983          	lw	s3,28(sp)
    2b68:	01812a03          	lw	s4,24(sp)
    2b6c:	eadff06f          	j	2a18 <__ieee754_expf+0x1c4>
    2b70:	001007b7          	lui	a5,0x100
    2b74:	4a87a583          	lw	a1,1192(a5) # 1004a8 <__clz_tab+0x424>
    2b78:	00040513          	mv	a0,s0
    2b7c:	ff8fd0ef          	jal	374 <__addsf3>
    2b80:	001007b7          	lui	a5,0x100
    2b84:	4c07a583          	lw	a1,1216(a5) # 1004c0 <__clz_tab+0x43c>
    2b88:	00078913          	mv	s2,a5
    2b8c:	f31fd0ef          	jal	abc <__gesf2>
    2b90:	eaa052e3          	blez	a0,2a34 <__ieee754_expf+0x1e0>
    2b94:	4c092583          	lw	a1,1216(s2)
    2b98:	00040513          	mv	a0,s0
    2b9c:	fd8fd0ef          	jal	374 <__addsf3>
    2ba0:	02412483          	lw	s1,36(sp)
    2ba4:	02012903          	lw	s2,32(sp)
    2ba8:	e71ff06f          	j	2a18 <__ieee754_expf+0x1c4>
    2bac:	001007b7          	lui	a5,0x100
    2bb0:	4a47a583          	lw	a1,1188(a5) # 1004a4 <__clz_tab+0x420>
    2bb4:	00040513          	mv	a0,s0
    2bb8:	00d12423          	sw	a3,8(sp)
    2bbc:	830fe0ef          	jal	bec <__mulsf3>
    2bc0:	00812683          	lw	a3,8(sp)
    2bc4:	001007b7          	lui	a5,0x100
    2bc8:	51478793          	addi	a5,a5,1300 # 100514 <halF>
    2bcc:	00269693          	slli	a3,a3,0x2
    2bd0:	00d787b3          	add	a5,a5,a3
    2bd4:	0007a583          	lw	a1,0(a5)
    2bd8:	f9cfd0ef          	jal	374 <__addsf3>
    2bdc:	fb4fe0ef          	jal	1390 <__fixsfsi>
    2be0:	00050913          	mv	s2,a0
    2be4:	81dfe0ef          	jal	1400 <__floatsisf>
    2be8:	001007b7          	lui	a5,0x100
    2bec:	4a07a583          	lw	a1,1184(a5) # 1004a0 <__clz_tab+0x41c>
    2bf0:	00050493          	mv	s1,a0
    2bf4:	ff9fd0ef          	jal	bec <__mulsf3>
    2bf8:	00050593          	mv	a1,a0
    2bfc:	00040513          	mv	a0,s0
    2c00:	b08fe0ef          	jal	f08 <__subsf3>
    2c04:	00100737          	lui	a4,0x100
    2c08:	49472583          	lw	a1,1172(a4) # 100494 <__clz_tab+0x410>
    2c0c:	00050993          	mv	s3,a0
    2c10:	00048513          	mv	a0,s1
    2c14:	fd9fd0ef          	jal	bec <__mulsf3>
    2c18:	00050a13          	mv	s4,a0
    2c1c:	cf1ff06f          	j	290c <__ieee754_expf+0xb8>
    2c20:	01c12983          	lw	s3,28(sp)
    2c24:	01812a03          	lw	s4,24(sp)
    2c28:	00100937          	lui	s2,0x100
    2c2c:	e85ff06f          	j	2ab0 <__ieee754_expf+0x25c>

Disassembly of section .text.__errno:

00002c30 <__errno>:
    2c30:	001017b7          	lui	a5,0x101
    2c34:	a547a503          	lw	a0,-1452(a5) # 100a54 <_impure_ptr>
    2c38:	00008067          	ret

Disassembly of section .text.__fp_lock:

00002c3c <__fp_lock>:
    2c3c:	00000513          	li	a0,0
    2c40:	00008067          	ret

Disassembly of section .text.stdio_exit_handler:

00002c44 <stdio_exit_handler>:
    2c44:	00100637          	lui	a2,0x100
    2c48:	000045b7          	lui	a1,0x4
    2c4c:	00100537          	lui	a0,0x100
    2c50:	64060613          	addi	a2,a2,1600 # 100640 <__sglue>
    2c54:	12c58593          	addi	a1,a1,300 # 412c <_fclose_r>
    2c58:	52050513          	addi	a0,a0,1312 # 100520 <_impure_data>
    2c5c:	37c0006f          	j	2fd8 <_fwalk_sglue>

Disassembly of section .text.cleanup_stdio:

00002c60 <cleanup_stdio>:
    2c60:	00452583          	lw	a1,4(a0)
    2c64:	ff010113          	addi	sp,sp,-16
    2c68:	001017b7          	lui	a5,0x101
    2c6c:	00812423          	sw	s0,8(sp)
    2c70:	00112623          	sw	ra,12(sp)
    2c74:	a6078793          	addi	a5,a5,-1440 # 100a60 <__sf>
    2c78:	00050413          	mv	s0,a0
    2c7c:	00f58463          	beq	a1,a5,2c84 <cleanup_stdio+0x24>
    2c80:	4ac010ef          	jal	412c <_fclose_r>
    2c84:	00842583          	lw	a1,8(s0)
    2c88:	001017b7          	lui	a5,0x101
    2c8c:	ac878793          	addi	a5,a5,-1336 # 100ac8 <__sf+0x68>
    2c90:	00f58663          	beq	a1,a5,2c9c <cleanup_stdio+0x3c>
    2c94:	00040513          	mv	a0,s0
    2c98:	494010ef          	jal	412c <_fclose_r>
    2c9c:	00c42583          	lw	a1,12(s0)
    2ca0:	001017b7          	lui	a5,0x101
    2ca4:	b3078793          	addi	a5,a5,-1232 # 100b30 <__sf+0xd0>
    2ca8:	00f58c63          	beq	a1,a5,2cc0 <cleanup_stdio+0x60>
    2cac:	00040513          	mv	a0,s0
    2cb0:	00812403          	lw	s0,8(sp)
    2cb4:	00c12083          	lw	ra,12(sp)
    2cb8:	01010113          	addi	sp,sp,16
    2cbc:	4700106f          	j	412c <_fclose_r>
    2cc0:	00c12083          	lw	ra,12(sp)
    2cc4:	00812403          	lw	s0,8(sp)
    2cc8:	01010113          	addi	sp,sp,16
    2ccc:	00008067          	ret

Disassembly of section .text.__fp_unlock:

00002cd0 <__fp_unlock>:
    2cd0:	00000513          	li	a0,0
    2cd4:	00008067          	ret

Disassembly of section .text.global_stdio_init.part.0:

00002cd8 <global_stdio_init.part.0>:
    2cd8:	fe010113          	addi	sp,sp,-32
    2cdc:	000037b7          	lui	a5,0x3
    2ce0:	00812c23          	sw	s0,24(sp)
    2ce4:	00101737          	lui	a4,0x101
    2ce8:	c4478793          	addi	a5,a5,-956 # 2c44 <stdio_exit_handler>
    2cec:	00101437          	lui	s0,0x101
    2cf0:	00101537          	lui	a0,0x101
    2cf4:	a6040413          	addi	s0,s0,-1440 # 100a60 <__sf>
    2cf8:	00112e23          	sw	ra,28(sp)
    2cfc:	00912a23          	sw	s1,20(sp)
    2d00:	01212823          	sw	s2,16(sp)
    2d04:	01312623          	sw	s3,12(sp)
    2d08:	01412423          	sw	s4,8(sp)
    2d0c:	bcf72423          	sw	a5,-1080(a4) # 100bc8 <__stdio_exit_handler>
    2d10:	00800613          	li	a2,8
    2d14:	00400793          	li	a5,4
    2d18:	00000593          	li	a1,0
    2d1c:	abc50513          	addi	a0,a0,-1348 # 100abc <__sf+0x5c>
    2d20:	00f42623          	sw	a5,12(s0)
    2d24:	00042023          	sw	zero,0(s0)
    2d28:	00042223          	sw	zero,4(s0)
    2d2c:	00042423          	sw	zero,8(s0)
    2d30:	06042223          	sw	zero,100(s0)
    2d34:	00042823          	sw	zero,16(s0)
    2d38:	00042a23          	sw	zero,20(s0)
    2d3c:	00042c23          	sw	zero,24(s0)
    2d40:	9b9fe0ef          	jal	16f8 <memset>
    2d44:	00003a37          	lui	s4,0x3
    2d48:	000039b7          	lui	s3,0x3
    2d4c:	00003937          	lui	s2,0x3
    2d50:	000034b7          	lui	s1,0x3
    2d54:	00101537          	lui	a0,0x101
    2d58:	000107b7          	lui	a5,0x10
    2d5c:	08ca0a13          	addi	s4,s4,140 # 308c <__sread>
    2d60:	0f098993          	addi	s3,s3,240 # 30f0 <__swrite>
    2d64:	17890913          	addi	s2,s2,376 # 3178 <__sseek>
    2d68:	1dc48493          	addi	s1,s1,476 # 31dc <__sclose>
    2d6c:	00978793          	addi	a5,a5,9 # 10009 <_write+0xb8d5>
    2d70:	00800613          	li	a2,8
    2d74:	00000593          	li	a1,0
    2d78:	b2450513          	addi	a0,a0,-1244 # 100b24 <__sf+0xc4>
    2d7c:	06f42a23          	sw	a5,116(s0)
    2d80:	03442023          	sw	s4,32(s0)
    2d84:	03342223          	sw	s3,36(s0)
    2d88:	03242423          	sw	s2,40(s0)
    2d8c:	02942623          	sw	s1,44(s0)
    2d90:	00842e23          	sw	s0,28(s0)
    2d94:	06042423          	sw	zero,104(s0)
    2d98:	06042623          	sw	zero,108(s0)
    2d9c:	06042823          	sw	zero,112(s0)
    2da0:	0c042623          	sw	zero,204(s0)
    2da4:	06042c23          	sw	zero,120(s0)
    2da8:	06042e23          	sw	zero,124(s0)
    2dac:	08042023          	sw	zero,128(s0)
    2db0:	949fe0ef          	jal	16f8 <memset>
    2db4:	00101737          	lui	a4,0x101
    2db8:	00101537          	lui	a0,0x101
    2dbc:	000207b7          	lui	a5,0x20
    2dc0:	01278793          	addi	a5,a5,18 # 20012 <_write+0x1b8de>
    2dc4:	ac870713          	addi	a4,a4,-1336 # 100ac8 <__sf+0x68>
    2dc8:	b8c50513          	addi	a0,a0,-1140 # 100b8c <__sf+0x12c>
    2dcc:	00800613          	li	a2,8
    2dd0:	00000593          	li	a1,0
    2dd4:	09442423          	sw	s4,136(s0)
    2dd8:	09342623          	sw	s3,140(s0)
    2ddc:	09242823          	sw	s2,144(s0)
    2de0:	08942a23          	sw	s1,148(s0)
    2de4:	0cf42e23          	sw	a5,220(s0)
    2de8:	0c042823          	sw	zero,208(s0)
    2dec:	0c042a23          	sw	zero,212(s0)
    2df0:	0c042c23          	sw	zero,216(s0)
    2df4:	12042a23          	sw	zero,308(s0)
    2df8:	0e042023          	sw	zero,224(s0)
    2dfc:	0e042223          	sw	zero,228(s0)
    2e00:	0e042423          	sw	zero,232(s0)
    2e04:	08e42223          	sw	a4,132(s0)
    2e08:	8f1fe0ef          	jal	16f8 <memset>
    2e0c:	001017b7          	lui	a5,0x101
    2e10:	b3078793          	addi	a5,a5,-1232 # 100b30 <__sf+0xd0>
    2e14:	0f442823          	sw	s4,240(s0)
    2e18:	0f342a23          	sw	s3,244(s0)
    2e1c:	0f242c23          	sw	s2,248(s0)
    2e20:	0e942e23          	sw	s1,252(s0)
    2e24:	01c12083          	lw	ra,28(sp)
    2e28:	0ef42623          	sw	a5,236(s0)
    2e2c:	01812403          	lw	s0,24(sp)
    2e30:	01412483          	lw	s1,20(sp)
    2e34:	01012903          	lw	s2,16(sp)
    2e38:	00c12983          	lw	s3,12(sp)
    2e3c:	00812a03          	lw	s4,8(sp)
    2e40:	02010113          	addi	sp,sp,32
    2e44:	00008067          	ret

Disassembly of section .text.__sfp:

00002e48 <__sfp>:
    2e48:	001017b7          	lui	a5,0x101
    2e4c:	bc87a783          	lw	a5,-1080(a5) # 100bc8 <__stdio_exit_handler>
    2e50:	fe010113          	addi	sp,sp,-32
    2e54:	00912a23          	sw	s1,20(sp)
    2e58:	00112e23          	sw	ra,28(sp)
    2e5c:	00812c23          	sw	s0,24(sp)
    2e60:	00050493          	mv	s1,a0
    2e64:	0e078e63          	beqz	a5,2f60 <__sfp+0x118>
    2e68:	00100837          	lui	a6,0x100
    2e6c:	64080813          	addi	a6,a6,1600 # 100640 <__sglue>
    2e70:	fff00693          	li	a3,-1
    2e74:	00482783          	lw	a5,4(a6)
    2e78:	fff78793          	addi	a5,a5,-1
    2e7c:	0807c063          	bltz	a5,2efc <__sfp+0xb4>
    2e80:	00882403          	lw	s0,8(a6)
    2e84:	00c0006f          	j	2e90 <__sfp+0x48>
    2e88:	06840413          	addi	s0,s0,104
    2e8c:	06d78863          	beq	a5,a3,2efc <__sfp+0xb4>
    2e90:	00c41703          	lh	a4,12(s0)
    2e94:	fff78793          	addi	a5,a5,-1
    2e98:	fe0718e3          	bnez	a4,2e88 <__sfp+0x40>
    2e9c:	ffff07b7          	lui	a5,0xffff0
    2ea0:	00178793          	addi	a5,a5,1 # ffff0001 <_stack_start+0xffeea011>
    2ea4:	00f42623          	sw	a5,12(s0)
    2ea8:	06042223          	sw	zero,100(s0)
    2eac:	00042023          	sw	zero,0(s0)
    2eb0:	00042423          	sw	zero,8(s0)
    2eb4:	00042223          	sw	zero,4(s0)
    2eb8:	00042823          	sw	zero,16(s0)
    2ebc:	00042a23          	sw	zero,20(s0)
    2ec0:	00042c23          	sw	zero,24(s0)
    2ec4:	00800613          	li	a2,8
    2ec8:	00000593          	li	a1,0
    2ecc:	05c40513          	addi	a0,s0,92
    2ed0:	829fe0ef          	jal	16f8 <memset>
    2ed4:	02042823          	sw	zero,48(s0)
    2ed8:	02042a23          	sw	zero,52(s0)
    2edc:	04042223          	sw	zero,68(s0)
    2ee0:	04042423          	sw	zero,72(s0)
    2ee4:	01c12083          	lw	ra,28(sp)
    2ee8:	00040513          	mv	a0,s0
    2eec:	01812403          	lw	s0,24(sp)
    2ef0:	01412483          	lw	s1,20(sp)
    2ef4:	02010113          	addi	sp,sp,32
    2ef8:	00008067          	ret
    2efc:	00082403          	lw	s0,0(a6)
    2f00:	00040663          	beqz	s0,2f0c <__sfp+0xc4>
    2f04:	00040813          	mv	a6,s0
    2f08:	f6dff06f          	j	2e74 <__sfp+0x2c>
    2f0c:	1ac00593          	li	a1,428
    2f10:	00048513          	mv	a0,s1
    2f14:	01012623          	sw	a6,12(sp)
    2f18:	179000ef          	jal	3890 <_malloc_r>
    2f1c:	00c12803          	lw	a6,12(sp)
    2f20:	00050413          	mv	s0,a0
    2f24:	04050263          	beqz	a0,2f68 <__sfp+0x120>
    2f28:	00400793          	li	a5,4
    2f2c:	00f52223          	sw	a5,4(a0)
    2f30:	00c50513          	addi	a0,a0,12
    2f34:	00042023          	sw	zero,0(s0)
    2f38:	00a42423          	sw	a0,8(s0)
    2f3c:	1a000613          	li	a2,416
    2f40:	00000593          	li	a1,0
    2f44:	01012623          	sw	a6,12(sp)
    2f48:	fb0fe0ef          	jal	16f8 <memset>
    2f4c:	00c12803          	lw	a6,12(sp)
    2f50:	fff00693          	li	a3,-1
    2f54:	00882023          	sw	s0,0(a6)
    2f58:	00040813          	mv	a6,s0
    2f5c:	f19ff06f          	j	2e74 <__sfp+0x2c>
    2f60:	d79ff0ef          	jal	2cd8 <global_stdio_init.part.0>
    2f64:	f05ff06f          	j	2e68 <__sfp+0x20>
    2f68:	00082023          	sw	zero,0(a6)
    2f6c:	00c00793          	li	a5,12
    2f70:	00f4a023          	sw	a5,0(s1)
    2f74:	f71ff06f          	j	2ee4 <__sfp+0x9c>

Disassembly of section .text.__sinit:

00002f78 <__sinit>:
    2f78:	03452783          	lw	a5,52(a0)
    2f7c:	00078463          	beqz	a5,2f84 <__sinit+0xc>
    2f80:	00008067          	ret
    2f84:	00101737          	lui	a4,0x101
    2f88:	000037b7          	lui	a5,0x3
    2f8c:	bc872703          	lw	a4,-1080(a4) # 100bc8 <__stdio_exit_handler>
    2f90:	c6078793          	addi	a5,a5,-928 # 2c60 <cleanup_stdio>
    2f94:	02f52a23          	sw	a5,52(a0)
    2f98:	fe0714e3          	bnez	a4,2f80 <__sinit+0x8>
    2f9c:	d3dff06f          	j	2cd8 <global_stdio_init.part.0>

Disassembly of section .text.__sfp_lock_acquire:

00002fa0 <__sfp_lock_acquire>:
    2fa0:	00008067          	ret

Disassembly of section .text.__sfp_lock_release:

00002fa4 <__sfp_lock_release>:
    2fa4:	00008067          	ret

Disassembly of section .text.__fp_lock_all:

00002fa8 <__fp_lock_all>:
    2fa8:	00100637          	lui	a2,0x100
    2fac:	000035b7          	lui	a1,0x3
    2fb0:	64060613          	addi	a2,a2,1600 # 100640 <__sglue>
    2fb4:	c3c58593          	addi	a1,a1,-964 # 2c3c <__fp_lock>
    2fb8:	00000513          	li	a0,0
    2fbc:	01c0006f          	j	2fd8 <_fwalk_sglue>

Disassembly of section .text.__fp_unlock_all:

00002fc0 <__fp_unlock_all>:
    2fc0:	00100637          	lui	a2,0x100
    2fc4:	000035b7          	lui	a1,0x3
    2fc8:	64060613          	addi	a2,a2,1600 # 100640 <__sglue>
    2fcc:	cd058593          	addi	a1,a1,-816 # 2cd0 <__fp_unlock>
    2fd0:	00000513          	li	a0,0
    2fd4:	0040006f          	j	2fd8 <_fwalk_sglue>

Disassembly of section .text._fwalk_sglue:

00002fd8 <_fwalk_sglue>:
    2fd8:	fd010113          	addi	sp,sp,-48
    2fdc:	03212023          	sw	s2,32(sp)
    2fe0:	01312e23          	sw	s3,28(sp)
    2fe4:	01412c23          	sw	s4,24(sp)
    2fe8:	01512a23          	sw	s5,20(sp)
    2fec:	01612823          	sw	s6,16(sp)
    2ff0:	01712623          	sw	s7,12(sp)
    2ff4:	02112623          	sw	ra,44(sp)
    2ff8:	02812423          	sw	s0,40(sp)
    2ffc:	02912223          	sw	s1,36(sp)
    3000:	00060a93          	mv	s5,a2
    3004:	00050b13          	mv	s6,a0
    3008:	00058b93          	mv	s7,a1
    300c:	00000a13          	li	s4,0
    3010:	00100993          	li	s3,1
    3014:	fff00913          	li	s2,-1
    3018:	004aa483          	lw	s1,4(s5)
    301c:	fff48493          	addi	s1,s1,-1
    3020:	0204ca63          	bltz	s1,3054 <_fwalk_sglue+0x7c>
    3024:	008aa403          	lw	s0,8(s5)
    3028:	00c45783          	lhu	a5,12(s0)
    302c:	00f9fe63          	bgeu	s3,a5,3048 <_fwalk_sglue+0x70>
    3030:	00e41783          	lh	a5,14(s0)
    3034:	00040593          	mv	a1,s0
    3038:	000b0513          	mv	a0,s6
    303c:	01278663          	beq	a5,s2,3048 <_fwalk_sglue+0x70>
    3040:	000b80e7          	jalr	s7
    3044:	00aa6a33          	or	s4,s4,a0
    3048:	fff48493          	addi	s1,s1,-1
    304c:	06840413          	addi	s0,s0,104
    3050:	fd249ce3          	bne	s1,s2,3028 <_fwalk_sglue+0x50>
    3054:	000aaa83          	lw	s5,0(s5)
    3058:	fc0a90e3          	bnez	s5,3018 <_fwalk_sglue+0x40>
    305c:	02c12083          	lw	ra,44(sp)
    3060:	02812403          	lw	s0,40(sp)
    3064:	02412483          	lw	s1,36(sp)
    3068:	02012903          	lw	s2,32(sp)
    306c:	01c12983          	lw	s3,28(sp)
    3070:	01412a83          	lw	s5,20(sp)
    3074:	01012b03          	lw	s6,16(sp)
    3078:	00c12b83          	lw	s7,12(sp)
    307c:	000a0513          	mv	a0,s4
    3080:	01812a03          	lw	s4,24(sp)
    3084:	03010113          	addi	sp,sp,48
    3088:	00008067          	ret

Disassembly of section .text.__sread:

0000308c <__sread>:
    308c:	ff010113          	addi	sp,sp,-16
    3090:	00812423          	sw	s0,8(sp)
    3094:	00058413          	mv	s0,a1
    3098:	00e59583          	lh	a1,14(a1)
    309c:	00112623          	sw	ra,12(sp)
    30a0:	2f8000ef          	jal	3398 <_read_r>
    30a4:	02054063          	bltz	a0,30c4 <__sread+0x38>
    30a8:	05042783          	lw	a5,80(s0)
    30ac:	00c12083          	lw	ra,12(sp)
    30b0:	00a787b3          	add	a5,a5,a0
    30b4:	04f42823          	sw	a5,80(s0)
    30b8:	00812403          	lw	s0,8(sp)
    30bc:	01010113          	addi	sp,sp,16
    30c0:	00008067          	ret
    30c4:	00c45783          	lhu	a5,12(s0)
    30c8:	fffff737          	lui	a4,0xfffff
    30cc:	fff70713          	addi	a4,a4,-1 # ffffefff <_stack_start+0xffef900f>
    30d0:	00e7f7b3          	and	a5,a5,a4
    30d4:	00c12083          	lw	ra,12(sp)
    30d8:	00f41623          	sh	a5,12(s0)
    30dc:	00812403          	lw	s0,8(sp)
    30e0:	01010113          	addi	sp,sp,16
    30e4:	00008067          	ret

Disassembly of section .text.__seofread:

000030e8 <__seofread>:
    30e8:	00000513          	li	a0,0
    30ec:	00008067          	ret

Disassembly of section .text.__swrite:

000030f0 <__swrite>:
    30f0:	00c59783          	lh	a5,12(a1)
    30f4:	fe010113          	addi	sp,sp,-32
    30f8:	00068313          	mv	t1,a3
    30fc:	00112e23          	sw	ra,28(sp)
    3100:	1007f693          	andi	a3,a5,256
    3104:	00058713          	mv	a4,a1
    3108:	00060893          	mv	a7,a2
    310c:	00050813          	mv	a6,a0
    3110:	02069863          	bnez	a3,3140 <__swrite+0x50>
    3114:	fffff6b7          	lui	a3,0xfffff
    3118:	fff68693          	addi	a3,a3,-1 # ffffefff <_stack_start+0xffef900f>
    311c:	01c12083          	lw	ra,28(sp)
    3120:	00d7f7b3          	and	a5,a5,a3
    3124:	00e71583          	lh	a1,14(a4)
    3128:	00f71623          	sh	a5,12(a4)
    312c:	00030693          	mv	a3,t1
    3130:	00088613          	mv	a2,a7
    3134:	00080513          	mv	a0,a6
    3138:	02010113          	addi	sp,sp,32
    313c:	2c80006f          	j	3404 <_write_r>
    3140:	00e59583          	lh	a1,14(a1)
    3144:	00c12423          	sw	a2,8(sp)
    3148:	00200693          	li	a3,2
    314c:	00000613          	li	a2,0
    3150:	00612623          	sw	t1,12(sp)
    3154:	00e12023          	sw	a4,0(sp)
    3158:	00a12223          	sw	a0,4(sp)
    315c:	1d0000ef          	jal	332c <_lseek_r>
    3160:	00012703          	lw	a4,0(sp)
    3164:	00c12303          	lw	t1,12(sp)
    3168:	00812883          	lw	a7,8(sp)
    316c:	00c71783          	lh	a5,12(a4)
    3170:	00412803          	lw	a6,4(sp)
    3174:	fa1ff06f          	j	3114 <__swrite+0x24>

Disassembly of section .text.__sseek:

00003178 <__sseek>:
    3178:	ff010113          	addi	sp,sp,-16
    317c:	00812423          	sw	s0,8(sp)
    3180:	00058413          	mv	s0,a1
    3184:	00e59583          	lh	a1,14(a1)
    3188:	00112623          	sw	ra,12(sp)
    318c:	1a0000ef          	jal	332c <_lseek_r>
    3190:	fff00713          	li	a4,-1
    3194:	00c41783          	lh	a5,12(s0)
    3198:	02e50263          	beq	a0,a4,31bc <__sseek+0x44>
    319c:	00001737          	lui	a4,0x1
    31a0:	00e7e7b3          	or	a5,a5,a4
    31a4:	00c12083          	lw	ra,12(sp)
    31a8:	04a42823          	sw	a0,80(s0)
    31ac:	00f41623          	sh	a5,12(s0)
    31b0:	00812403          	lw	s0,8(sp)
    31b4:	01010113          	addi	sp,sp,16
    31b8:	00008067          	ret
    31bc:	80050713          	addi	a4,a0,-2048
    31c0:	80070713          	addi	a4,a4,-2048 # 800 <__divsf3+0x60>
    31c4:	00e7f7b3          	and	a5,a5,a4
    31c8:	00c12083          	lw	ra,12(sp)
    31cc:	00f41623          	sh	a5,12(s0)
    31d0:	00812403          	lw	s0,8(sp)
    31d4:	01010113          	addi	sp,sp,16
    31d8:	00008067          	ret

Disassembly of section .text.__sclose:

000031dc <__sclose>:
    31dc:	00e59583          	lh	a1,14(a1)
    31e0:	0040006f          	j	31e4 <_close_r>

Disassembly of section .text._close_r:

000031e4 <_close_r>:
    31e4:	ff010113          	addi	sp,sp,-16
    31e8:	00812423          	sw	s0,8(sp)
    31ec:	00912223          	sw	s1,4(sp)
    31f0:	00101437          	lui	s0,0x101
    31f4:	00050493          	mv	s1,a0
    31f8:	00058513          	mv	a0,a1
    31fc:	00112623          	sw	ra,12(sp)
    3200:	bc042623          	sw	zero,-1076(s0) # 100bcc <errno>
    3204:	3f4010ef          	jal	45f8 <_close>
    3208:	fff00793          	li	a5,-1
    320c:	00f50c63          	beq	a0,a5,3224 <_close_r+0x40>
    3210:	00c12083          	lw	ra,12(sp)
    3214:	00812403          	lw	s0,8(sp)
    3218:	00412483          	lw	s1,4(sp)
    321c:	01010113          	addi	sp,sp,16
    3220:	00008067          	ret
    3224:	bcc42783          	lw	a5,-1076(s0)
    3228:	fe0784e3          	beqz	a5,3210 <_close_r+0x2c>
    322c:	00c12083          	lw	ra,12(sp)
    3230:	00812403          	lw	s0,8(sp)
    3234:	00f4a023          	sw	a5,0(s1)
    3238:	00412483          	lw	s1,4(sp)
    323c:	01010113          	addi	sp,sp,16
    3240:	00008067          	ret

Disassembly of section .text._reclaim_reent:

00003244 <_reclaim_reent>:
    3244:	001017b7          	lui	a5,0x101
    3248:	a547a783          	lw	a5,-1452(a5) # 100a54 <_impure_ptr>
    324c:	0ca78e63          	beq	a5,a0,3328 <_reclaim_reent+0xe4>
    3250:	04452583          	lw	a1,68(a0)
    3254:	fe010113          	addi	sp,sp,-32
    3258:	00912a23          	sw	s1,20(sp)
    325c:	00112e23          	sw	ra,28(sp)
    3260:	00812c23          	sw	s0,24(sp)
    3264:	00050493          	mv	s1,a0
    3268:	04058863          	beqz	a1,32b8 <_reclaim_reent+0x74>
    326c:	01212823          	sw	s2,16(sp)
    3270:	01312623          	sw	s3,12(sp)
    3274:	00000913          	li	s2,0
    3278:	08000993          	li	s3,128
    327c:	012587b3          	add	a5,a1,s2
    3280:	0007a403          	lw	s0,0(a5)
    3284:	00040e63          	beqz	s0,32a0 <_reclaim_reent+0x5c>
    3288:	00040593          	mv	a1,s0
    328c:	00042403          	lw	s0,0(s0)
    3290:	00048513          	mv	a0,s1
    3294:	30c000ef          	jal	35a0 <_free_r>
    3298:	fe0418e3          	bnez	s0,3288 <_reclaim_reent+0x44>
    329c:	0444a583          	lw	a1,68(s1)
    32a0:	00490913          	addi	s2,s2,4
    32a4:	fd391ce3          	bne	s2,s3,327c <_reclaim_reent+0x38>
    32a8:	00048513          	mv	a0,s1
    32ac:	2f4000ef          	jal	35a0 <_free_r>
    32b0:	01012903          	lw	s2,16(sp)
    32b4:	00c12983          	lw	s3,12(sp)
    32b8:	0384a583          	lw	a1,56(s1)
    32bc:	00058663          	beqz	a1,32c8 <_reclaim_reent+0x84>
    32c0:	00048513          	mv	a0,s1
    32c4:	2dc000ef          	jal	35a0 <_free_r>
    32c8:	0404a403          	lw	s0,64(s1)
    32cc:	00040c63          	beqz	s0,32e4 <_reclaim_reent+0xa0>
    32d0:	00040593          	mv	a1,s0
    32d4:	00042403          	lw	s0,0(s0)
    32d8:	00048513          	mv	a0,s1
    32dc:	2c4000ef          	jal	35a0 <_free_r>
    32e0:	fe0418e3          	bnez	s0,32d0 <_reclaim_reent+0x8c>
    32e4:	04c4a583          	lw	a1,76(s1)
    32e8:	00058663          	beqz	a1,32f4 <_reclaim_reent+0xb0>
    32ec:	00048513          	mv	a0,s1
    32f0:	2b0000ef          	jal	35a0 <_free_r>
    32f4:	0344a783          	lw	a5,52(s1)
    32f8:	00078e63          	beqz	a5,3314 <_reclaim_reent+0xd0>
    32fc:	01812403          	lw	s0,24(sp)
    3300:	01c12083          	lw	ra,28(sp)
    3304:	00048513          	mv	a0,s1
    3308:	01412483          	lw	s1,20(sp)
    330c:	02010113          	addi	sp,sp,32
    3310:	00078067          	jr	a5
    3314:	01c12083          	lw	ra,28(sp)
    3318:	01812403          	lw	s0,24(sp)
    331c:	01412483          	lw	s1,20(sp)
    3320:	02010113          	addi	sp,sp,32
    3324:	00008067          	ret
    3328:	00008067          	ret

Disassembly of section .text._lseek_r:

0000332c <_lseek_r>:
    332c:	ff010113          	addi	sp,sp,-16
    3330:	00058793          	mv	a5,a1
    3334:	00812423          	sw	s0,8(sp)
    3338:	00912223          	sw	s1,4(sp)
    333c:	00060593          	mv	a1,a2
    3340:	00050493          	mv	s1,a0
    3344:	00068613          	mv	a2,a3
    3348:	00078513          	mv	a0,a5
    334c:	00101437          	lui	s0,0x101
    3350:	00112623          	sw	ra,12(sp)
    3354:	bc042623          	sw	zero,-1076(s0) # 100bcc <errno>
    3358:	2e0010ef          	jal	4638 <_lseek>
    335c:	fff00793          	li	a5,-1
    3360:	00f50c63          	beq	a0,a5,3378 <_lseek_r+0x4c>
    3364:	00c12083          	lw	ra,12(sp)
    3368:	00812403          	lw	s0,8(sp)
    336c:	00412483          	lw	s1,4(sp)
    3370:	01010113          	addi	sp,sp,16
    3374:	00008067          	ret
    3378:	bcc42783          	lw	a5,-1076(s0)
    337c:	fe0784e3          	beqz	a5,3364 <_lseek_r+0x38>
    3380:	00c12083          	lw	ra,12(sp)
    3384:	00812403          	lw	s0,8(sp)
    3388:	00f4a023          	sw	a5,0(s1)
    338c:	00412483          	lw	s1,4(sp)
    3390:	01010113          	addi	sp,sp,16
    3394:	00008067          	ret

Disassembly of section .text._read_r:

00003398 <_read_r>:
    3398:	ff010113          	addi	sp,sp,-16
    339c:	00058793          	mv	a5,a1
    33a0:	00812423          	sw	s0,8(sp)
    33a4:	00912223          	sw	s1,4(sp)
    33a8:	00060593          	mv	a1,a2
    33ac:	00050493          	mv	s1,a0
    33b0:	00068613          	mv	a2,a3
    33b4:	00078513          	mv	a0,a5
    33b8:	00101437          	lui	s0,0x101
    33bc:	00112623          	sw	ra,12(sp)
    33c0:	bc042623          	sw	zero,-1076(s0) # 100bcc <errno>
    33c4:	2b4010ef          	jal	4678 <_read>
    33c8:	fff00793          	li	a5,-1
    33cc:	00f50c63          	beq	a0,a5,33e4 <_read_r+0x4c>
    33d0:	00c12083          	lw	ra,12(sp)
    33d4:	00812403          	lw	s0,8(sp)
    33d8:	00412483          	lw	s1,4(sp)
    33dc:	01010113          	addi	sp,sp,16
    33e0:	00008067          	ret
    33e4:	bcc42783          	lw	a5,-1076(s0)
    33e8:	fe0784e3          	beqz	a5,33d0 <_read_r+0x38>
    33ec:	00c12083          	lw	ra,12(sp)
    33f0:	00812403          	lw	s0,8(sp)
    33f4:	00f4a023          	sw	a5,0(s1)
    33f8:	00412483          	lw	s1,4(sp)
    33fc:	01010113          	addi	sp,sp,16
    3400:	00008067          	ret

Disassembly of section .text._write_r:

00003404 <_write_r>:
    3404:	ff010113          	addi	sp,sp,-16
    3408:	00058793          	mv	a5,a1
    340c:	00812423          	sw	s0,8(sp)
    3410:	00912223          	sw	s1,4(sp)
    3414:	00060593          	mv	a1,a2
    3418:	00050493          	mv	s1,a0
    341c:	00068613          	mv	a2,a3
    3420:	00078513          	mv	a0,a5
    3424:	00101437          	lui	s0,0x101
    3428:	00112623          	sw	ra,12(sp)
    342c:	bc042623          	sw	zero,-1076(s0) # 100bcc <errno>
    3430:	304010ef          	jal	4734 <_write>
    3434:	fff00793          	li	a5,-1
    3438:	00f50c63          	beq	a0,a5,3450 <_write_r+0x4c>
    343c:	00c12083          	lw	ra,12(sp)
    3440:	00812403          	lw	s0,8(sp)
    3444:	00412483          	lw	s1,4(sp)
    3448:	01010113          	addi	sp,sp,16
    344c:	00008067          	ret
    3450:	bcc42783          	lw	a5,-1076(s0)
    3454:	fe0784e3          	beqz	a5,343c <_write_r+0x38>
    3458:	00c12083          	lw	ra,12(sp)
    345c:	00812403          	lw	s0,8(sp)
    3460:	00f4a023          	sw	a5,0(s1)
    3464:	00412483          	lw	s1,4(sp)
    3468:	01010113          	addi	sp,sp,16
    346c:	00008067          	ret

Disassembly of section .text._malloc_trim_r:

00003470 <_malloc_trim_r>:
    3470:	fe010113          	addi	sp,sp,-32
    3474:	01212823          	sw	s2,16(sp)
    3478:	00100937          	lui	s2,0x100
    347c:	00812c23          	sw	s0,24(sp)
    3480:	00912a23          	sw	s1,20(sp)
    3484:	01312623          	sw	s3,12(sp)
    3488:	00058413          	mv	s0,a1
    348c:	00112e23          	sw	ra,28(sp)
    3490:	00050993          	mv	s3,a0
    3494:	64c90913          	addi	s2,s2,1612 # 10064c <__malloc_av_>
    3498:	48d000ef          	jal	4124 <__malloc_lock>
    349c:	00892783          	lw	a5,8(s2)
    34a0:	00001737          	lui	a4,0x1
    34a4:	0047a483          	lw	s1,4(a5)
    34a8:	ffc4f493          	andi	s1,s1,-4
    34ac:	7ff48793          	addi	a5,s1,2047
    34b0:	7f078793          	addi	a5,a5,2032
    34b4:	40878433          	sub	s0,a5,s0
    34b8:	00c45413          	srli	s0,s0,0xc
    34bc:	fff40413          	addi	s0,s0,-1
    34c0:	00c41413          	slli	s0,s0,0xc
    34c4:	00e44e63          	blt	s0,a4,34e0 <_malloc_trim_r+0x70>
    34c8:	00000593          	li	a1,0
    34cc:	00098513          	mv	a0,s3
    34d0:	0c8010ef          	jal	4598 <_sbrk_r>
    34d4:	00892783          	lw	a5,8(s2)
    34d8:	009787b3          	add	a5,a5,s1
    34dc:	02f50663          	beq	a0,a5,3508 <_malloc_trim_r+0x98>
    34e0:	00098513          	mv	a0,s3
    34e4:	445000ef          	jal	4128 <__malloc_unlock>
    34e8:	01c12083          	lw	ra,28(sp)
    34ec:	01812403          	lw	s0,24(sp)
    34f0:	01412483          	lw	s1,20(sp)
    34f4:	01012903          	lw	s2,16(sp)
    34f8:	00c12983          	lw	s3,12(sp)
    34fc:	00000513          	li	a0,0
    3500:	02010113          	addi	sp,sp,32
    3504:	00008067          	ret
    3508:	408005b3          	neg	a1,s0
    350c:	00098513          	mv	a0,s3
    3510:	088010ef          	jal	4598 <_sbrk_r>
    3514:	fff00793          	li	a5,-1
    3518:	04f50663          	beq	a0,a5,3564 <_malloc_trim_r+0xf4>
    351c:	00101737          	lui	a4,0x101
    3520:	00892683          	lw	a3,8(s2)
    3524:	b9872783          	lw	a5,-1128(a4) # 100b98 <__malloc_current_mallinfo>
    3528:	408484b3          	sub	s1,s1,s0
    352c:	0014e493          	ori	s1,s1,1
    3530:	00098513          	mv	a0,s3
    3534:	408787b3          	sub	a5,a5,s0
    3538:	0096a223          	sw	s1,4(a3)
    353c:	b8f72c23          	sw	a5,-1128(a4)
    3540:	3e9000ef          	jal	4128 <__malloc_unlock>
    3544:	01c12083          	lw	ra,28(sp)
    3548:	01812403          	lw	s0,24(sp)
    354c:	01412483          	lw	s1,20(sp)
    3550:	01012903          	lw	s2,16(sp)
    3554:	00c12983          	lw	s3,12(sp)
    3558:	00100513          	li	a0,1
    355c:	02010113          	addi	sp,sp,32
    3560:	00008067          	ret
    3564:	00000593          	li	a1,0
    3568:	00098513          	mv	a0,s3
    356c:	02c010ef          	jal	4598 <_sbrk_r>
    3570:	00892703          	lw	a4,8(s2)
    3574:	00f00693          	li	a3,15
    3578:	40e507b3          	sub	a5,a0,a4
    357c:	f6f6d2e3          	bge	a3,a5,34e0 <_malloc_trim_r+0x70>
    3580:	001016b7          	lui	a3,0x101
    3584:	a586a603          	lw	a2,-1448(a3) # 100a58 <__malloc_sbrk_base>
    3588:	0017e793          	ori	a5,a5,1
    358c:	001016b7          	lui	a3,0x101
    3590:	40c50533          	sub	a0,a0,a2
    3594:	00f72223          	sw	a5,4(a4)
    3598:	b8a6ac23          	sw	a0,-1128(a3) # 100b98 <__malloc_current_mallinfo>
    359c:	f45ff06f          	j	34e0 <_malloc_trim_r+0x70>

Disassembly of section .text._free_r:

000035a0 <_free_r>:
    35a0:	12058463          	beqz	a1,36c8 <_free_r+0x128>
    35a4:	fe010113          	addi	sp,sp,-32
    35a8:	00812c23          	sw	s0,24(sp)
    35ac:	00b12623          	sw	a1,12(sp)
    35b0:	00050413          	mv	s0,a0
    35b4:	00112e23          	sw	ra,28(sp)
    35b8:	36d000ef          	jal	4124 <__malloc_lock>
    35bc:	00c12583          	lw	a1,12(sp)
    35c0:	00100837          	lui	a6,0x100
    35c4:	64c80813          	addi	a6,a6,1612 # 10064c <__malloc_av_>
    35c8:	ffc5a503          	lw	a0,-4(a1)
    35cc:	ff858713          	addi	a4,a1,-8
    35d0:	00882883          	lw	a7,8(a6)
    35d4:	ffe57793          	andi	a5,a0,-2
    35d8:	00f70633          	add	a2,a4,a5
    35dc:	00462683          	lw	a3,4(a2)
    35e0:	00157313          	andi	t1,a0,1
    35e4:	ffc6f693          	andi	a3,a3,-4
    35e8:	18c88863          	beq	a7,a2,3778 <_free_r+0x1d8>
    35ec:	00d62223          	sw	a3,4(a2)
    35f0:	00d608b3          	add	a7,a2,a3
    35f4:	0048a883          	lw	a7,4(a7)
    35f8:	0018f893          	andi	a7,a7,1
    35fc:	08031a63          	bnez	t1,3690 <_free_r+0xf0>
    3600:	ff85a303          	lw	t1,-8(a1)
    3604:	001005b7          	lui	a1,0x100
    3608:	65458593          	addi	a1,a1,1620 # 100654 <__malloc_av_+0x8>
    360c:	40670733          	sub	a4,a4,t1
    3610:	00872503          	lw	a0,8(a4)
    3614:	006787b3          	add	a5,a5,t1
    3618:	12b50a63          	beq	a0,a1,374c <_free_r+0x1ac>
    361c:	00c72303          	lw	t1,12(a4)
    3620:	00652623          	sw	t1,12(a0)
    3624:	00a32423          	sw	a0,8(t1)
    3628:	1a088063          	beqz	a7,37c8 <_free_r+0x228>
    362c:	0017e693          	ori	a3,a5,1
    3630:	00d72223          	sw	a3,4(a4)
    3634:	00f62023          	sw	a5,0(a2)
    3638:	1ff00693          	li	a3,511
    363c:	0af6e263          	bltu	a3,a5,36e0 <_free_r+0x140>
    3640:	ff87f693          	andi	a3,a5,-8
    3644:	00868693          	addi	a3,a3,8
    3648:	00482583          	lw	a1,4(a6)
    364c:	00d806b3          	add	a3,a6,a3
    3650:	0006a603          	lw	a2,0(a3)
    3654:	0057d513          	srli	a0,a5,0x5
    3658:	00100793          	li	a5,1
    365c:	00a797b3          	sll	a5,a5,a0
    3660:	00b7e7b3          	or	a5,a5,a1
    3664:	ff868593          	addi	a1,a3,-8
    3668:	00c72423          	sw	a2,8(a4)
    366c:	00b72623          	sw	a1,12(a4)
    3670:	00f82223          	sw	a5,4(a6)
    3674:	00e6a023          	sw	a4,0(a3)
    3678:	00e62623          	sw	a4,12(a2)
    367c:	00040513          	mv	a0,s0
    3680:	01812403          	lw	s0,24(sp)
    3684:	01c12083          	lw	ra,28(sp)
    3688:	02010113          	addi	sp,sp,32
    368c:	29d0006f          	j	4128 <__malloc_unlock>
    3690:	02089e63          	bnez	a7,36cc <_free_r+0x12c>
    3694:	001005b7          	lui	a1,0x100
    3698:	00d787b3          	add	a5,a5,a3
    369c:	65458593          	addi	a1,a1,1620 # 100654 <__malloc_av_+0x8>
    36a0:	00862683          	lw	a3,8(a2)
    36a4:	0017e893          	ori	a7,a5,1
    36a8:	00f70533          	add	a0,a4,a5
    36ac:	16b68463          	beq	a3,a1,3814 <_free_r+0x274>
    36b0:	00c62603          	lw	a2,12(a2)
    36b4:	00c6a623          	sw	a2,12(a3)
    36b8:	00d62423          	sw	a3,8(a2)
    36bc:	01172223          	sw	a7,4(a4)
    36c0:	00f52023          	sw	a5,0(a0)
    36c4:	f75ff06f          	j	3638 <_free_r+0x98>
    36c8:	00008067          	ret
    36cc:	00156513          	ori	a0,a0,1
    36d0:	fea5ae23          	sw	a0,-4(a1)
    36d4:	00f62023          	sw	a5,0(a2)
    36d8:	1ff00693          	li	a3,511
    36dc:	f6f6f2e3          	bgeu	a3,a5,3640 <_free_r+0xa0>
    36e0:	0097d693          	srli	a3,a5,0x9
    36e4:	00400613          	li	a2,4
    36e8:	0ed66463          	bltu	a2,a3,37d0 <_free_r+0x230>
    36ec:	0067d693          	srli	a3,a5,0x6
    36f0:	03968593          	addi	a1,a3,57
    36f4:	00359593          	slli	a1,a1,0x3
    36f8:	03868613          	addi	a2,a3,56
    36fc:	00b805b3          	add	a1,a6,a1
    3700:	0005a683          	lw	a3,0(a1)
    3704:	ff858593          	addi	a1,a1,-8
    3708:	00d59863          	bne	a1,a3,3718 <_free_r+0x178>
    370c:	1240006f          	j	3830 <_free_r+0x290>
    3710:	0086a683          	lw	a3,8(a3)
    3714:	00d58863          	beq	a1,a3,3724 <_free_r+0x184>
    3718:	0046a603          	lw	a2,4(a3)
    371c:	ffc67613          	andi	a2,a2,-4
    3720:	fec7e8e3          	bltu	a5,a2,3710 <_free_r+0x170>
    3724:	00c6a583          	lw	a1,12(a3)
    3728:	00b72623          	sw	a1,12(a4)
    372c:	00d72423          	sw	a3,8(a4)
    3730:	00040513          	mv	a0,s0
    3734:	01812403          	lw	s0,24(sp)
    3738:	01c12083          	lw	ra,28(sp)
    373c:	00e5a423          	sw	a4,8(a1)
    3740:	00e6a623          	sw	a4,12(a3)
    3744:	02010113          	addi	sp,sp,32
    3748:	1e10006f          	j	4128 <__malloc_unlock>
    374c:	0a089463          	bnez	a7,37f4 <_free_r+0x254>
    3750:	00c62583          	lw	a1,12(a2)
    3754:	00862603          	lw	a2,8(a2)
    3758:	00f686b3          	add	a3,a3,a5
    375c:	0016e793          	ori	a5,a3,1
    3760:	00b62623          	sw	a1,12(a2)
    3764:	00c5a423          	sw	a2,8(a1)
    3768:	00f72223          	sw	a5,4(a4)
    376c:	00d70733          	add	a4,a4,a3
    3770:	00d72023          	sw	a3,0(a4)
    3774:	f09ff06f          	j	367c <_free_r+0xdc>
    3778:	00d786b3          	add	a3,a5,a3
    377c:	02031063          	bnez	t1,379c <_free_r+0x1fc>
    3780:	ff85a783          	lw	a5,-8(a1)
    3784:	40f70733          	sub	a4,a4,a5
    3788:	00872603          	lw	a2,8(a4)
    378c:	00f686b3          	add	a3,a3,a5
    3790:	00c72783          	lw	a5,12(a4)
    3794:	00f62623          	sw	a5,12(a2)
    3798:	00c7a423          	sw	a2,8(a5)
    379c:	001017b7          	lui	a5,0x101
    37a0:	0016e613          	ori	a2,a3,1
    37a4:	a5c7a783          	lw	a5,-1444(a5) # 100a5c <__malloc_trim_threshold>
    37a8:	00c72223          	sw	a2,4(a4)
    37ac:	00e82423          	sw	a4,8(a6)
    37b0:	ecf6e6e3          	bltu	a3,a5,367c <_free_r+0xdc>
    37b4:	001017b7          	lui	a5,0x101
    37b8:	bd87a583          	lw	a1,-1064(a5) # 100bd8 <__malloc_top_pad>
    37bc:	00040513          	mv	a0,s0
    37c0:	cb1ff0ef          	jal	3470 <_malloc_trim_r>
    37c4:	eb9ff06f          	j	367c <_free_r+0xdc>
    37c8:	00d787b3          	add	a5,a5,a3
    37cc:	ed5ff06f          	j	36a0 <_free_r+0x100>
    37d0:	01400613          	li	a2,20
    37d4:	02d67863          	bgeu	a2,a3,3804 <_free_r+0x264>
    37d8:	05400613          	li	a2,84
    37dc:	06d66863          	bltu	a2,a3,384c <_free_r+0x2ac>
    37e0:	00c7d693          	srli	a3,a5,0xc
    37e4:	06f68593          	addi	a1,a3,111
    37e8:	00359593          	slli	a1,a1,0x3
    37ec:	06e68613          	addi	a2,a3,110
    37f0:	f0dff06f          	j	36fc <_free_r+0x15c>
    37f4:	0017e693          	ori	a3,a5,1
    37f8:	00d72223          	sw	a3,4(a4)
    37fc:	00f62023          	sw	a5,0(a2)
    3800:	e7dff06f          	j	367c <_free_r+0xdc>
    3804:	05c68593          	addi	a1,a3,92
    3808:	00359593          	slli	a1,a1,0x3
    380c:	05b68613          	addi	a2,a3,91
    3810:	eedff06f          	j	36fc <_free_r+0x15c>
    3814:	00e82a23          	sw	a4,20(a6)
    3818:	00e82823          	sw	a4,16(a6)
    381c:	00b72623          	sw	a1,12(a4)
    3820:	00b72423          	sw	a1,8(a4)
    3824:	01172223          	sw	a7,4(a4)
    3828:	00f52023          	sw	a5,0(a0)
    382c:	e51ff06f          	j	367c <_free_r+0xdc>
    3830:	00482503          	lw	a0,4(a6)
    3834:	40265613          	srai	a2,a2,0x2
    3838:	00100793          	li	a5,1
    383c:	00c797b3          	sll	a5,a5,a2
    3840:	00a7e7b3          	or	a5,a5,a0
    3844:	00f82223          	sw	a5,4(a6)
    3848:	ee1ff06f          	j	3728 <_free_r+0x188>
    384c:	15400613          	li	a2,340
    3850:	00d66c63          	bltu	a2,a3,3868 <_free_r+0x2c8>
    3854:	00f7d693          	srli	a3,a5,0xf
    3858:	07868593          	addi	a1,a3,120
    385c:	00359593          	slli	a1,a1,0x3
    3860:	07768613          	addi	a2,a3,119
    3864:	e99ff06f          	j	36fc <_free_r+0x15c>
    3868:	55400613          	li	a2,1364
    386c:	00d66c63          	bltu	a2,a3,3884 <_free_r+0x2e4>
    3870:	0127d693          	srli	a3,a5,0x12
    3874:	07d68593          	addi	a1,a3,125
    3878:	00359593          	slli	a1,a1,0x3
    387c:	07c68613          	addi	a2,a3,124
    3880:	e7dff06f          	j	36fc <_free_r+0x15c>
    3884:	3f800593          	li	a1,1016
    3888:	07e00613          	li	a2,126
    388c:	e71ff06f          	j	36fc <_free_r+0x15c>

Disassembly of section .text._malloc_r:

00003890 <_malloc_r>:
    3890:	fc010113          	addi	sp,sp,-64
    3894:	02812c23          	sw	s0,56(sp)
    3898:	02112e23          	sw	ra,60(sp)
    389c:	00b58793          	addi	a5,a1,11
    38a0:	01600713          	li	a4,22
    38a4:	00050413          	mv	s0,a0
    38a8:	08f76e63          	bltu	a4,a5,3944 <_malloc_r+0xb4>
    38ac:	01000693          	li	a3,16
    38b0:	06b6ec63          	bltu	a3,a1,3928 <_malloc_r+0x98>
    38b4:	071000ef          	jal	4124 <__malloc_lock>
    38b8:	01000693          	li	a3,16
    38bc:	01800713          	li	a4,24
    38c0:	00200893          	li	a7,2
    38c4:	00100837          	lui	a6,0x100
    38c8:	64c80813          	addi	a6,a6,1612 # 10064c <__malloc_av_>
    38cc:	00e80733          	add	a4,a6,a4
    38d0:	00472783          	lw	a5,4(a4)
    38d4:	ff870613          	addi	a2,a4,-8
    38d8:	46c78863          	beq	a5,a2,3d48 <_malloc_r+0x4b8>
    38dc:	0047a703          	lw	a4,4(a5)
    38e0:	00c7a603          	lw	a2,12(a5)
    38e4:	0087a583          	lw	a1,8(a5)
    38e8:	ffc77713          	andi	a4,a4,-4
    38ec:	00e78733          	add	a4,a5,a4
    38f0:	00472683          	lw	a3,4(a4)
    38f4:	00c5a623          	sw	a2,12(a1)
    38f8:	00f12623          	sw	a5,12(sp)
    38fc:	00b62423          	sw	a1,8(a2)
    3900:	0016e693          	ori	a3,a3,1
    3904:	00040513          	mv	a0,s0
    3908:	00d72223          	sw	a3,4(a4)
    390c:	01d000ef          	jal	4128 <__malloc_unlock>
    3910:	00c12783          	lw	a5,12(sp)
    3914:	03c12083          	lw	ra,60(sp)
    3918:	03812403          	lw	s0,56(sp)
    391c:	00878513          	addi	a0,a5,8
    3920:	04010113          	addi	sp,sp,64
    3924:	00008067          	ret
    3928:	00c00793          	li	a5,12
    392c:	00f42023          	sw	a5,0(s0)
    3930:	00000513          	li	a0,0
    3934:	03c12083          	lw	ra,60(sp)
    3938:	03812403          	lw	s0,56(sp)
    393c:	04010113          	addi	sp,sp,64
    3940:	00008067          	ret
    3944:	ff87f693          	andi	a3,a5,-8
    3948:	fe07c0e3          	bltz	a5,3928 <_malloc_r+0x98>
    394c:	fcb6eee3          	bltu	a3,a1,3928 <_malloc_r+0x98>
    3950:	00d12623          	sw	a3,12(sp)
    3954:	7d0000ef          	jal	4124 <__malloc_lock>
    3958:	00c12683          	lw	a3,12(sp)
    395c:	1f700793          	li	a5,503
    3960:	4ed7f263          	bgeu	a5,a3,3e44 <_malloc_r+0x5b4>
    3964:	0096d793          	srli	a5,a3,0x9
    3968:	16078e63          	beqz	a5,3ae4 <_malloc_r+0x254>
    396c:	00400713          	li	a4,4
    3970:	44f76463          	bltu	a4,a5,3db8 <_malloc_r+0x528>
    3974:	0066d793          	srli	a5,a3,0x6
    3978:	03978893          	addi	a7,a5,57
    397c:	03878e13          	addi	t3,a5,56
    3980:	00389513          	slli	a0,a7,0x3
    3984:	00100837          	lui	a6,0x100
    3988:	64c80813          	addi	a6,a6,1612 # 10064c <__malloc_av_>
    398c:	00a80533          	add	a0,a6,a0
    3990:	00452783          	lw	a5,4(a0)
    3994:	ff850513          	addi	a0,a0,-8
    3998:	02f50863          	beq	a0,a5,39c8 <_malloc_r+0x138>
    399c:	00f00313          	li	t1,15
    39a0:	0140006f          	j	39b4 <_malloc_r+0x124>
    39a4:	00c7a583          	lw	a1,12(a5)
    39a8:	36065063          	bgez	a2,3d08 <_malloc_r+0x478>
    39ac:	00b50e63          	beq	a0,a1,39c8 <_malloc_r+0x138>
    39b0:	00058793          	mv	a5,a1
    39b4:	0047a703          	lw	a4,4(a5)
    39b8:	ffc77713          	andi	a4,a4,-4
    39bc:	40d70633          	sub	a2,a4,a3
    39c0:	fec352e3          	bge	t1,a2,39a4 <_malloc_r+0x114>
    39c4:	000e0893          	mv	a7,t3
    39c8:	01082783          	lw	a5,16(a6)
    39cc:	00100e37          	lui	t3,0x100
    39d0:	654e0e13          	addi	t3,t3,1620 # 100654 <__malloc_av_+0x8>
    39d4:	2fc78863          	beq	a5,t3,3cc4 <_malloc_r+0x434>
    39d8:	0047a703          	lw	a4,4(a5)
    39dc:	00f00593          	li	a1,15
    39e0:	ffc77713          	andi	a4,a4,-4
    39e4:	40d70633          	sub	a2,a4,a3
    39e8:	48c5c863          	blt	a1,a2,3e78 <_malloc_r+0x5e8>
    39ec:	01c82a23          	sw	t3,20(a6)
    39f0:	01c82823          	sw	t3,16(a6)
    39f4:	44065e63          	bgez	a2,3e50 <_malloc_r+0x5c0>
    39f8:	1ff00613          	li	a2,511
    39fc:	00482303          	lw	t1,4(a6)
    3a00:	34e66c63          	bltu	a2,a4,3d58 <_malloc_r+0x4c8>
    3a04:	ff877613          	andi	a2,a4,-8
    3a08:	00860613          	addi	a2,a2,8
    3a0c:	00c80633          	add	a2,a6,a2
    3a10:	00062583          	lw	a1,0(a2)
    3a14:	00575513          	srli	a0,a4,0x5
    3a18:	00100713          	li	a4,1
    3a1c:	00a71733          	sll	a4,a4,a0
    3a20:	00e36333          	or	t1,t1,a4
    3a24:	ff860713          	addi	a4,a2,-8
    3a28:	00b7a423          	sw	a1,8(a5)
    3a2c:	00e7a623          	sw	a4,12(a5)
    3a30:	00682223          	sw	t1,4(a6)
    3a34:	00f62023          	sw	a5,0(a2)
    3a38:	00f5a623          	sw	a5,12(a1)
    3a3c:	4028d793          	srai	a5,a7,0x2
    3a40:	00100513          	li	a0,1
    3a44:	00f51533          	sll	a0,a0,a5
    3a48:	0aa36663          	bltu	t1,a0,3af4 <_malloc_r+0x264>
    3a4c:	006577b3          	and	a5,a0,t1
    3a50:	02079463          	bnez	a5,3a78 <_malloc_r+0x1e8>
    3a54:	00151513          	slli	a0,a0,0x1
    3a58:	ffc8f893          	andi	a7,a7,-4
    3a5c:	006577b3          	and	a5,a0,t1
    3a60:	00488893          	addi	a7,a7,4
    3a64:	00079a63          	bnez	a5,3a78 <_malloc_r+0x1e8>
    3a68:	00151513          	slli	a0,a0,0x1
    3a6c:	006577b3          	and	a5,a0,t1
    3a70:	00488893          	addi	a7,a7,4
    3a74:	fe078ae3          	beqz	a5,3a68 <_malloc_r+0x1d8>
    3a78:	00f00e93          	li	t4,15
    3a7c:	00389f13          	slli	t5,a7,0x3
    3a80:	01e80f33          	add	t5,a6,t5
    3a84:	000f0313          	mv	t1,t5
    3a88:	00c32703          	lw	a4,12(t1)
    3a8c:	00088f93          	mv	t6,a7
    3a90:	34e30663          	beq	t1,a4,3ddc <_malloc_r+0x54c>
    3a94:	00472603          	lw	a2,4(a4)
    3a98:	00070793          	mv	a5,a4
    3a9c:	00c72703          	lw	a4,12(a4)
    3aa0:	ffc67613          	andi	a2,a2,-4
    3aa4:	40d605b3          	sub	a1,a2,a3
    3aa8:	34bec663          	blt	t4,a1,3df4 <_malloc_r+0x564>
    3aac:	fe05c2e3          	bltz	a1,3a90 <_malloc_r+0x200>
    3ab0:	00c78633          	add	a2,a5,a2
    3ab4:	00462683          	lw	a3,4(a2)
    3ab8:	0087a583          	lw	a1,8(a5)
    3abc:	00040513          	mv	a0,s0
    3ac0:	0016e693          	ori	a3,a3,1
    3ac4:	00d62223          	sw	a3,4(a2)
    3ac8:	00e5a623          	sw	a4,12(a1)
    3acc:	00b72423          	sw	a1,8(a4)
    3ad0:	00f12623          	sw	a5,12(sp)
    3ad4:	654000ef          	jal	4128 <__malloc_unlock>
    3ad8:	00c12783          	lw	a5,12(sp)
    3adc:	00878513          	addi	a0,a5,8
    3ae0:	e55ff06f          	j	3934 <_malloc_r+0xa4>
    3ae4:	20000513          	li	a0,512
    3ae8:	04000893          	li	a7,64
    3aec:	03f00e13          	li	t3,63
    3af0:	e95ff06f          	j	3984 <_malloc_r+0xf4>
    3af4:	00882783          	lw	a5,8(a6)
    3af8:	0047a703          	lw	a4,4(a5)
    3afc:	ffc77713          	andi	a4,a4,-4
    3b00:	40d70633          	sub	a2,a4,a3
    3b04:	00d76663          	bltu	a4,a3,3b10 <_malloc_r+0x280>
    3b08:	01062593          	slti	a1,a2,16
    3b0c:	1c058063          	beqz	a1,3ccc <_malloc_r+0x43c>
    3b10:	00101637          	lui	a2,0x101
    3b14:	00101337          	lui	t1,0x101
    3b18:	bd862583          	lw	a1,-1064(a2) # 100bd8 <__malloc_top_pad>
    3b1c:	a5832503          	lw	a0,-1448(t1) # 100a58 <__malloc_sbrk_base>
    3b20:	fff00613          	li	a2,-1
    3b24:	00b685b3          	add	a1,a3,a1
    3b28:	42c50c63          	beq	a0,a2,3f60 <_malloc_r+0x6d0>
    3b2c:	00001637          	lui	a2,0x1
    3b30:	00f60613          	addi	a2,a2,15 # 100f <__subsf3+0x107>
    3b34:	00c585b3          	add	a1,a1,a2
    3b38:	fffff637          	lui	a2,0xfffff
    3b3c:	00c5f5b3          	and	a1,a1,a2
    3b40:	00040513          	mv	a0,s0
    3b44:	01012e23          	sw	a6,28(sp)
    3b48:	00f12c23          	sw	a5,24(sp)
    3b4c:	00d12a23          	sw	a3,20(sp)
    3b50:	00e12823          	sw	a4,16(sp)
    3b54:	00b12623          	sw	a1,12(sp)
    3b58:	241000ef          	jal	4598 <_sbrk_r>
    3b5c:	fff00613          	li	a2,-1
    3b60:	00c12583          	lw	a1,12(sp)
    3b64:	01012703          	lw	a4,16(sp)
    3b68:	01412683          	lw	a3,20(sp)
    3b6c:	01812783          	lw	a5,24(sp)
    3b70:	01c12803          	lw	a6,28(sp)
    3b74:	00050893          	mv	a7,a0
    3b78:	00101337          	lui	t1,0x101
    3b7c:	34c50c63          	beq	a0,a2,3ed4 <_malloc_r+0x644>
    3b80:	00e78533          	add	a0,a5,a4
    3b84:	34a8e663          	bltu	a7,a0,3ed0 <_malloc_r+0x640>
    3b88:	00101e37          	lui	t3,0x101
    3b8c:	b98e0e13          	addi	t3,t3,-1128 # 100b98 <__malloc_current_mallinfo>
    3b90:	000e2603          	lw	a2,0(t3)
    3b94:	00c58633          	add	a2,a1,a2
    3b98:	00ce2023          	sw	a2,0(t3)
    3b9c:	00060e93          	mv	t4,a2
    3ba0:	49150c63          	beq	a0,a7,4038 <_malloc_r+0x7a8>
    3ba4:	a5832f03          	lw	t5,-1448(t1) # 100a58 <__malloc_sbrk_base>
    3ba8:	fff00613          	li	a2,-1
    3bac:	4acf0463          	beq	t5,a2,4054 <_malloc_r+0x7c4>
    3bb0:	40a88633          	sub	a2,a7,a0
    3bb4:	01d60633          	add	a2,a2,t4
    3bb8:	00ce2023          	sw	a2,0(t3)
    3bbc:	0078fe93          	andi	t4,a7,7
    3bc0:	3c0e8063          	beqz	t4,3f80 <_malloc_r+0x6f0>
    3bc4:	ff88f893          	andi	a7,a7,-8
    3bc8:	00001637          	lui	a2,0x1
    3bcc:	00888893          	addi	a7,a7,8
    3bd0:	00860613          	addi	a2,a2,8 # 1008 <__subsf3+0x100>
    3bd4:	00b88333          	add	t1,a7,a1
    3bd8:	41d60633          	sub	a2,a2,t4
    3bdc:	40660633          	sub	a2,a2,t1
    3be0:	01461613          	slli	a2,a2,0x14
    3be4:	01465593          	srli	a1,a2,0x14
    3be8:	00040513          	mv	a0,s0
    3bec:	03012623          	sw	a6,44(sp)
    3bf0:	03c12423          	sw	t3,40(sp)
    3bf4:	02f12223          	sw	a5,36(sp)
    3bf8:	02d12023          	sw	a3,32(sp)
    3bfc:	00e12e23          	sw	a4,28(sp)
    3c00:	01112c23          	sw	a7,24(sp)
    3c04:	01d12a23          	sw	t4,20(sp)
    3c08:	00612823          	sw	t1,16(sp)
    3c0c:	00b12623          	sw	a1,12(sp)
    3c10:	189000ef          	jal	4598 <_sbrk_r>
    3c14:	fff00613          	li	a2,-1
    3c18:	00c12583          	lw	a1,12(sp)
    3c1c:	01012303          	lw	t1,16(sp)
    3c20:	01412e83          	lw	t4,20(sp)
    3c24:	01812883          	lw	a7,24(sp)
    3c28:	01c12703          	lw	a4,28(sp)
    3c2c:	02012683          	lw	a3,32(sp)
    3c30:	02412783          	lw	a5,36(sp)
    3c34:	02812e03          	lw	t3,40(sp)
    3c38:	02c12803          	lw	a6,44(sp)
    3c3c:	46c50263          	beq	a0,a2,40a0 <_malloc_r+0x810>
    3c40:	000e2603          	lw	a2,0(t3)
    3c44:	41150533          	sub	a0,a0,a7
    3c48:	00b50533          	add	a0,a0,a1
    3c4c:	00156513          	ori	a0,a0,1
    3c50:	01182423          	sw	a7,8(a6)
    3c54:	00c58633          	add	a2,a1,a2
    3c58:	00a8a223          	sw	a0,4(a7)
    3c5c:	00ce2023          	sw	a2,0(t3)
    3c60:	03078e63          	beq	a5,a6,3c9c <_malloc_r+0x40c>
    3c64:	00f00513          	li	a0,15
    3c68:	3ee57a63          	bgeu	a0,a4,405c <_malloc_r+0x7cc>
    3c6c:	0047a583          	lw	a1,4(a5)
    3c70:	ff470713          	addi	a4,a4,-12
    3c74:	ff877713          	andi	a4,a4,-8
    3c78:	0015f593          	andi	a1,a1,1
    3c7c:	00e5e5b3          	or	a1,a1,a4
    3c80:	00b7a223          	sw	a1,4(a5)
    3c84:	00500313          	li	t1,5
    3c88:	00e785b3          	add	a1,a5,a4
    3c8c:	0065a223          	sw	t1,4(a1)
    3c90:	0065a423          	sw	t1,8(a1)
    3c94:	40e56e63          	bltu	a0,a4,40b0 <_malloc_r+0x820>
    3c98:	0048a503          	lw	a0,4(a7)
    3c9c:	001017b7          	lui	a5,0x101
    3ca0:	bd47a703          	lw	a4,-1068(a5) # 100bd4 <__malloc_max_sbrked_mem>
    3ca4:	00c77463          	bgeu	a4,a2,3cac <_malloc_r+0x41c>
    3ca8:	bcc7aa23          	sw	a2,-1068(a5)
    3cac:	001017b7          	lui	a5,0x101
    3cb0:	bd07a703          	lw	a4,-1072(a5) # 100bd0 <__malloc_max_total_mem>
    3cb4:	00c77463          	bgeu	a4,a2,3cbc <_malloc_r+0x42c>
    3cb8:	bcc7a823          	sw	a2,-1072(a5)
    3cbc:	00088793          	mv	a5,a7
    3cc0:	21c0006f          	j	3edc <_malloc_r+0x64c>
    3cc4:	00482303          	lw	t1,4(a6)
    3cc8:	d75ff06f          	j	3a3c <_malloc_r+0x1ac>
    3ccc:	0016e713          	ori	a4,a3,1
    3cd0:	00e7a223          	sw	a4,4(a5)
    3cd4:	00d786b3          	add	a3,a5,a3
    3cd8:	00166613          	ori	a2,a2,1
    3cdc:	00d82423          	sw	a3,8(a6)
    3ce0:	00040513          	mv	a0,s0
    3ce4:	00c6a223          	sw	a2,4(a3)
    3ce8:	00f12623          	sw	a5,12(sp)
    3cec:	43c000ef          	jal	4128 <__malloc_unlock>
    3cf0:	00c12783          	lw	a5,12(sp)
    3cf4:	03c12083          	lw	ra,60(sp)
    3cf8:	03812403          	lw	s0,56(sp)
    3cfc:	00878513          	addi	a0,a5,8
    3d00:	04010113          	addi	sp,sp,64
    3d04:	00008067          	ret
    3d08:	0087a603          	lw	a2,8(a5)
    3d0c:	00e78733          	add	a4,a5,a4
    3d10:	00472683          	lw	a3,4(a4)
    3d14:	00b62623          	sw	a1,12(a2)
    3d18:	00f12623          	sw	a5,12(sp)
    3d1c:	0016e693          	ori	a3,a3,1
    3d20:	00c5a423          	sw	a2,8(a1)
    3d24:	00040513          	mv	a0,s0
    3d28:	00d72223          	sw	a3,4(a4)
    3d2c:	3fc000ef          	jal	4128 <__malloc_unlock>
    3d30:	00c12783          	lw	a5,12(sp)
    3d34:	03c12083          	lw	ra,60(sp)
    3d38:	03812403          	lw	s0,56(sp)
    3d3c:	00878513          	addi	a0,a5,8
    3d40:	04010113          	addi	sp,sp,64
    3d44:	00008067          	ret
    3d48:	00c72783          	lw	a5,12(a4)
    3d4c:	00288893          	addi	a7,a7,2
    3d50:	c6f70ce3          	beq	a4,a5,39c8 <_malloc_r+0x138>
    3d54:	b89ff06f          	j	38dc <_malloc_r+0x4c>
    3d58:	00975613          	srli	a2,a4,0x9
    3d5c:	00400593          	li	a1,4
    3d60:	14c5fe63          	bgeu	a1,a2,3ebc <_malloc_r+0x62c>
    3d64:	01400593          	li	a1,20
    3d68:	28c5e063          	bltu	a1,a2,3fe8 <_malloc_r+0x758>
    3d6c:	05c60513          	addi	a0,a2,92
    3d70:	00351513          	slli	a0,a0,0x3
    3d74:	05b60593          	addi	a1,a2,91
    3d78:	00a80533          	add	a0,a6,a0
    3d7c:	00052603          	lw	a2,0(a0)
    3d80:	ff850513          	addi	a0,a0,-8
    3d84:	00c51863          	bne	a0,a2,3d94 <_malloc_r+0x504>
    3d88:	1e00006f          	j	3f68 <_malloc_r+0x6d8>
    3d8c:	00862603          	lw	a2,8(a2)
    3d90:	00c50863          	beq	a0,a2,3da0 <_malloc_r+0x510>
    3d94:	00462583          	lw	a1,4(a2)
    3d98:	ffc5f593          	andi	a1,a1,-4
    3d9c:	feb768e3          	bltu	a4,a1,3d8c <_malloc_r+0x4fc>
    3da0:	00c62503          	lw	a0,12(a2)
    3da4:	00a7a623          	sw	a0,12(a5)
    3da8:	00c7a423          	sw	a2,8(a5)
    3dac:	00f52423          	sw	a5,8(a0)
    3db0:	00f62623          	sw	a5,12(a2)
    3db4:	c89ff06f          	j	3a3c <_malloc_r+0x1ac>
    3db8:	01400713          	li	a4,20
    3dbc:	14f77063          	bgeu	a4,a5,3efc <_malloc_r+0x66c>
    3dc0:	05400713          	li	a4,84
    3dc4:	24f76063          	bltu	a4,a5,4004 <_malloc_r+0x774>
    3dc8:	00c6d793          	srli	a5,a3,0xc
    3dcc:	06f78893          	addi	a7,a5,111
    3dd0:	06e78e13          	addi	t3,a5,110
    3dd4:	00389513          	slli	a0,a7,0x3
    3dd8:	badff06f          	j	3984 <_malloc_r+0xf4>
    3ddc:	001f8f93          	addi	t6,t6,1
    3de0:	003ff793          	andi	a5,t6,3
    3de4:	00830313          	addi	t1,t1,8
    3de8:	12078863          	beqz	a5,3f18 <_malloc_r+0x688>
    3dec:	00c32703          	lw	a4,12(t1)
    3df0:	ca1ff06f          	j	3a90 <_malloc_r+0x200>
    3df4:	0087a503          	lw	a0,8(a5)
    3df8:	0016e893          	ori	a7,a3,1
    3dfc:	0117a223          	sw	a7,4(a5)
    3e00:	00e52623          	sw	a4,12(a0)
    3e04:	00a72423          	sw	a0,8(a4)
    3e08:	00d786b3          	add	a3,a5,a3
    3e0c:	00d82a23          	sw	a3,20(a6)
    3e10:	00d82823          	sw	a3,16(a6)
    3e14:	0015e713          	ori	a4,a1,1
    3e18:	00c78633          	add	a2,a5,a2
    3e1c:	01c6a623          	sw	t3,12(a3)
    3e20:	01c6a423          	sw	t3,8(a3)
    3e24:	00e6a223          	sw	a4,4(a3)
    3e28:	00040513          	mv	a0,s0
    3e2c:	00b62023          	sw	a1,0(a2)
    3e30:	00f12623          	sw	a5,12(sp)
    3e34:	2f4000ef          	jal	4128 <__malloc_unlock>
    3e38:	00c12783          	lw	a5,12(sp)
    3e3c:	00878513          	addi	a0,a5,8
    3e40:	af5ff06f          	j	3934 <_malloc_r+0xa4>
    3e44:	0036d893          	srli	a7,a3,0x3
    3e48:	00868713          	addi	a4,a3,8
    3e4c:	a79ff06f          	j	38c4 <_malloc_r+0x34>
    3e50:	00e78733          	add	a4,a5,a4
    3e54:	00472683          	lw	a3,4(a4)
    3e58:	00f12623          	sw	a5,12(sp)
    3e5c:	00040513          	mv	a0,s0
    3e60:	0016e693          	ori	a3,a3,1
    3e64:	00d72223          	sw	a3,4(a4)
    3e68:	2c0000ef          	jal	4128 <__malloc_unlock>
    3e6c:	00c12783          	lw	a5,12(sp)
    3e70:	00878513          	addi	a0,a5,8
    3e74:	ac1ff06f          	j	3934 <_malloc_r+0xa4>
    3e78:	0016e593          	ori	a1,a3,1
    3e7c:	00b7a223          	sw	a1,4(a5)
    3e80:	00d786b3          	add	a3,a5,a3
    3e84:	00d82a23          	sw	a3,20(a6)
    3e88:	00d82823          	sw	a3,16(a6)
    3e8c:	00166593          	ori	a1,a2,1
    3e90:	00e78733          	add	a4,a5,a4
    3e94:	01c6a623          	sw	t3,12(a3)
    3e98:	01c6a423          	sw	t3,8(a3)
    3e9c:	00b6a223          	sw	a1,4(a3)
    3ea0:	00040513          	mv	a0,s0
    3ea4:	00c72023          	sw	a2,0(a4)
    3ea8:	00f12623          	sw	a5,12(sp)
    3eac:	27c000ef          	jal	4128 <__malloc_unlock>
    3eb0:	00c12783          	lw	a5,12(sp)
    3eb4:	00878513          	addi	a0,a5,8
    3eb8:	a7dff06f          	j	3934 <_malloc_r+0xa4>
    3ebc:	00675613          	srli	a2,a4,0x6
    3ec0:	03960513          	addi	a0,a2,57
    3ec4:	00351513          	slli	a0,a0,0x3
    3ec8:	03860593          	addi	a1,a2,56
    3ecc:	eadff06f          	j	3d78 <_malloc_r+0x4e8>
    3ed0:	15078863          	beq	a5,a6,4020 <_malloc_r+0x790>
    3ed4:	00882783          	lw	a5,8(a6)
    3ed8:	0047a503          	lw	a0,4(a5)
    3edc:	ffc57513          	andi	a0,a0,-4
    3ee0:	40d50633          	sub	a2,a0,a3
    3ee4:	00d56663          	bltu	a0,a3,3ef0 <_malloc_r+0x660>
    3ee8:	01062713          	slti	a4,a2,16
    3eec:	de0700e3          	beqz	a4,3ccc <_malloc_r+0x43c>
    3ef0:	00040513          	mv	a0,s0
    3ef4:	234000ef          	jal	4128 <__malloc_unlock>
    3ef8:	a39ff06f          	j	3930 <_malloc_r+0xa0>
    3efc:	05c78893          	addi	a7,a5,92
    3f00:	05b78e13          	addi	t3,a5,91
    3f04:	00389513          	slli	a0,a7,0x3
    3f08:	a7dff06f          	j	3984 <_malloc_r+0xf4>
    3f0c:	008f2783          	lw	a5,8(t5)
    3f10:	fff88893          	addi	a7,a7,-1
    3f14:	21e79463          	bne	a5,t5,411c <_malloc_r+0x88c>
    3f18:	0038f793          	andi	a5,a7,3
    3f1c:	ff8f0f13          	addi	t5,t5,-8
    3f20:	fe0796e3          	bnez	a5,3f0c <_malloc_r+0x67c>
    3f24:	00482703          	lw	a4,4(a6)
    3f28:	fff54793          	not	a5,a0
    3f2c:	00e7f7b3          	and	a5,a5,a4
    3f30:	00f82223          	sw	a5,4(a6)
    3f34:	00151513          	slli	a0,a0,0x1
    3f38:	fff50713          	addi	a4,a0,-1
    3f3c:	baf77ce3          	bgeu	a4,a5,3af4 <_malloc_r+0x264>
    3f40:	00f57733          	and	a4,a0,a5
    3f44:	00071a63          	bnez	a4,3f58 <_malloc_r+0x6c8>
    3f48:	00151513          	slli	a0,a0,0x1
    3f4c:	00f57733          	and	a4,a0,a5
    3f50:	004f8f93          	addi	t6,t6,4
    3f54:	fe070ae3          	beqz	a4,3f48 <_malloc_r+0x6b8>
    3f58:	000f8893          	mv	a7,t6
    3f5c:	b21ff06f          	j	3a7c <_malloc_r+0x1ec>
    3f60:	01058593          	addi	a1,a1,16
    3f64:	bddff06f          	j	3b40 <_malloc_r+0x2b0>
    3f68:	4025d593          	srai	a1,a1,0x2
    3f6c:	00100713          	li	a4,1
    3f70:	00b71733          	sll	a4,a4,a1
    3f74:	00e36333          	or	t1,t1,a4
    3f78:	00682223          	sw	t1,4(a6)
    3f7c:	e29ff06f          	j	3da4 <_malloc_r+0x514>
    3f80:	00b88333          	add	t1,a7,a1
    3f84:	40600633          	neg	a2,t1
    3f88:	01461613          	slli	a2,a2,0x14
    3f8c:	01465593          	srli	a1,a2,0x14
    3f90:	00040513          	mv	a0,s0
    3f94:	03012423          	sw	a6,40(sp)
    3f98:	03c12223          	sw	t3,36(sp)
    3f9c:	02f12023          	sw	a5,32(sp)
    3fa0:	00d12e23          	sw	a3,28(sp)
    3fa4:	00e12c23          	sw	a4,24(sp)
    3fa8:	01112a23          	sw	a7,20(sp)
    3fac:	00b12623          	sw	a1,12(sp)
    3fb0:	00612823          	sw	t1,16(sp)
    3fb4:	5e4000ef          	jal	4598 <_sbrk_r>
    3fb8:	fff00613          	li	a2,-1
    3fbc:	00c12583          	lw	a1,12(sp)
    3fc0:	01412883          	lw	a7,20(sp)
    3fc4:	01812703          	lw	a4,24(sp)
    3fc8:	01c12683          	lw	a3,28(sp)
    3fcc:	02012783          	lw	a5,32(sp)
    3fd0:	02412e03          	lw	t3,36(sp)
    3fd4:	02812803          	lw	a6,40(sp)
    3fd8:	c6c514e3          	bne	a0,a2,3c40 <_malloc_r+0x3b0>
    3fdc:	01012503          	lw	a0,16(sp)
    3fe0:	00000593          	li	a1,0
    3fe4:	c5dff06f          	j	3c40 <_malloc_r+0x3b0>
    3fe8:	05400593          	li	a1,84
    3fec:	06c5ee63          	bltu	a1,a2,4068 <_malloc_r+0x7d8>
    3ff0:	00c75613          	srli	a2,a4,0xc
    3ff4:	06f60513          	addi	a0,a2,111
    3ff8:	00351513          	slli	a0,a0,0x3
    3ffc:	06e60593          	addi	a1,a2,110
    4000:	d79ff06f          	j	3d78 <_malloc_r+0x4e8>
    4004:	15400713          	li	a4,340
    4008:	06f76e63          	bltu	a4,a5,4084 <_malloc_r+0x7f4>
    400c:	00f6d793          	srli	a5,a3,0xf
    4010:	07878893          	addi	a7,a5,120
    4014:	07778e13          	addi	t3,a5,119
    4018:	00389513          	slli	a0,a7,0x3
    401c:	969ff06f          	j	3984 <_malloc_r+0xf4>
    4020:	00101e37          	lui	t3,0x101
    4024:	b98e0e13          	addi	t3,t3,-1128 # 100b98 <__malloc_current_mallinfo>
    4028:	000e2e83          	lw	t4,0(t3)
    402c:	01d58eb3          	add	t4,a1,t4
    4030:	01de2023          	sw	t4,0(t3)
    4034:	b71ff06f          	j	3ba4 <_malloc_r+0x314>
    4038:	01489f13          	slli	t5,a7,0x14
    403c:	b60f14e3          	bnez	t5,3ba4 <_malloc_r+0x314>
    4040:	00882883          	lw	a7,8(a6)
    4044:	00b705b3          	add	a1,a4,a1
    4048:	0015e513          	ori	a0,a1,1
    404c:	00a8a223          	sw	a0,4(a7)
    4050:	c4dff06f          	j	3c9c <_malloc_r+0x40c>
    4054:	a5132c23          	sw	a7,-1448(t1)
    4058:	b65ff06f          	j	3bbc <_malloc_r+0x32c>
    405c:	00100793          	li	a5,1
    4060:	00f8a223          	sw	a5,4(a7)
    4064:	e8dff06f          	j	3ef0 <_malloc_r+0x660>
    4068:	15400593          	li	a1,340
    406c:	06c5ec63          	bltu	a1,a2,40e4 <_malloc_r+0x854>
    4070:	00f75613          	srli	a2,a4,0xf
    4074:	07860513          	addi	a0,a2,120
    4078:	00351513          	slli	a0,a0,0x3
    407c:	07760593          	addi	a1,a2,119
    4080:	cf9ff06f          	j	3d78 <_malloc_r+0x4e8>
    4084:	55400713          	li	a4,1364
    4088:	06f76c63          	bltu	a4,a5,4100 <_malloc_r+0x870>
    408c:	0126d793          	srli	a5,a3,0x12
    4090:	07d78893          	addi	a7,a5,125
    4094:	07c78e13          	addi	t3,a5,124
    4098:	00389513          	slli	a0,a7,0x3
    409c:	8e9ff06f          	j	3984 <_malloc_r+0xf4>
    40a0:	ff8e8e93          	addi	t4,t4,-8
    40a4:	01d30533          	add	a0,t1,t4
    40a8:	00000593          	li	a1,0
    40ac:	b95ff06f          	j	3c40 <_malloc_r+0x3b0>
    40b0:	00040513          	mv	a0,s0
    40b4:	00878593          	addi	a1,a5,8
    40b8:	01012a23          	sw	a6,20(sp)
    40bc:	01c12823          	sw	t3,16(sp)
    40c0:	00d12623          	sw	a3,12(sp)
    40c4:	cdcff0ef          	jal	35a0 <_free_r>
    40c8:	01412803          	lw	a6,20(sp)
    40cc:	01012e03          	lw	t3,16(sp)
    40d0:	00c12683          	lw	a3,12(sp)
    40d4:	00882883          	lw	a7,8(a6)
    40d8:	000e2603          	lw	a2,0(t3)
    40dc:	0048a503          	lw	a0,4(a7)
    40e0:	bbdff06f          	j	3c9c <_malloc_r+0x40c>
    40e4:	55400593          	li	a1,1364
    40e8:	02c5e463          	bltu	a1,a2,4110 <_malloc_r+0x880>
    40ec:	01275613          	srli	a2,a4,0x12
    40f0:	07d60513          	addi	a0,a2,125
    40f4:	00351513          	slli	a0,a0,0x3
    40f8:	07c60593          	addi	a1,a2,124
    40fc:	c7dff06f          	j	3d78 <_malloc_r+0x4e8>
    4100:	3f800513          	li	a0,1016
    4104:	07f00893          	li	a7,127
    4108:	07e00e13          	li	t3,126
    410c:	879ff06f          	j	3984 <_malloc_r+0xf4>
    4110:	3f800513          	li	a0,1016
    4114:	07e00593          	li	a1,126
    4118:	c61ff06f          	j	3d78 <_malloc_r+0x4e8>
    411c:	00482783          	lw	a5,4(a6)
    4120:	e15ff06f          	j	3f34 <_malloc_r+0x6a4>

Disassembly of section .text.__malloc_lock:

00004124 <__malloc_lock>:
    4124:	00008067          	ret

Disassembly of section .text.__malloc_unlock:

00004128 <__malloc_unlock>:
    4128:	00008067          	ret

Disassembly of section .text._fclose_r:

0000412c <_fclose_r>:
    412c:	ff010113          	addi	sp,sp,-16
    4130:	00112623          	sw	ra,12(sp)
    4134:	01212023          	sw	s2,0(sp)
    4138:	02058863          	beqz	a1,4168 <_fclose_r+0x3c>
    413c:	00812423          	sw	s0,8(sp)
    4140:	00912223          	sw	s1,4(sp)
    4144:	00058413          	mv	s0,a1
    4148:	00050493          	mv	s1,a0
    414c:	00050663          	beqz	a0,4158 <_fclose_r+0x2c>
    4150:	03452783          	lw	a5,52(a0)
    4154:	0c078c63          	beqz	a5,422c <_fclose_r+0x100>
    4158:	00c41783          	lh	a5,12(s0)
    415c:	02079263          	bnez	a5,4180 <_fclose_r+0x54>
    4160:	00812403          	lw	s0,8(sp)
    4164:	00412483          	lw	s1,4(sp)
    4168:	00c12083          	lw	ra,12(sp)
    416c:	00000913          	li	s2,0
    4170:	00090513          	mv	a0,s2
    4174:	00012903          	lw	s2,0(sp)
    4178:	01010113          	addi	sp,sp,16
    417c:	00008067          	ret
    4180:	00040593          	mv	a1,s0
    4184:	00048513          	mv	a0,s1
    4188:	0bc000ef          	jal	4244 <__sflush_r>
    418c:	02c42783          	lw	a5,44(s0)
    4190:	00050913          	mv	s2,a0
    4194:	00078a63          	beqz	a5,41a8 <_fclose_r+0x7c>
    4198:	01c42583          	lw	a1,28(s0)
    419c:	00048513          	mv	a0,s1
    41a0:	000780e7          	jalr	a5
    41a4:	06054463          	bltz	a0,420c <_fclose_r+0xe0>
    41a8:	00c45783          	lhu	a5,12(s0)
    41ac:	0807f793          	andi	a5,a5,128
    41b0:	06079663          	bnez	a5,421c <_fclose_r+0xf0>
    41b4:	03042583          	lw	a1,48(s0)
    41b8:	00058c63          	beqz	a1,41d0 <_fclose_r+0xa4>
    41bc:	04040793          	addi	a5,s0,64
    41c0:	00f58663          	beq	a1,a5,41cc <_fclose_r+0xa0>
    41c4:	00048513          	mv	a0,s1
    41c8:	bd8ff0ef          	jal	35a0 <_free_r>
    41cc:	02042823          	sw	zero,48(s0)
    41d0:	04442583          	lw	a1,68(s0)
    41d4:	00058863          	beqz	a1,41e4 <_fclose_r+0xb8>
    41d8:	00048513          	mv	a0,s1
    41dc:	bc4ff0ef          	jal	35a0 <_free_r>
    41e0:	04042223          	sw	zero,68(s0)
    41e4:	dbdfe0ef          	jal	2fa0 <__sfp_lock_acquire>
    41e8:	00041623          	sh	zero,12(s0)
    41ec:	db9fe0ef          	jal	2fa4 <__sfp_lock_release>
    41f0:	00c12083          	lw	ra,12(sp)
    41f4:	00812403          	lw	s0,8(sp)
    41f8:	00412483          	lw	s1,4(sp)
    41fc:	00090513          	mv	a0,s2
    4200:	00012903          	lw	s2,0(sp)
    4204:	01010113          	addi	sp,sp,16
    4208:	00008067          	ret
    420c:	00c45783          	lhu	a5,12(s0)
    4210:	fff00913          	li	s2,-1
    4214:	0807f793          	andi	a5,a5,128
    4218:	f8078ee3          	beqz	a5,41b4 <_fclose_r+0x88>
    421c:	01042583          	lw	a1,16(s0)
    4220:	00048513          	mv	a0,s1
    4224:	b7cff0ef          	jal	35a0 <_free_r>
    4228:	f8dff06f          	j	41b4 <_fclose_r+0x88>
    422c:	d4dfe0ef          	jal	2f78 <__sinit>
    4230:	f29ff06f          	j	4158 <_fclose_r+0x2c>

Disassembly of section .text.fclose:

00004234 <fclose>:
    4234:	001017b7          	lui	a5,0x101
    4238:	00050593          	mv	a1,a0
    423c:	a547a503          	lw	a0,-1452(a5) # 100a54 <_impure_ptr>
    4240:	eedff06f          	j	412c <_fclose_r>

Disassembly of section .text.__sflush_r:

00004244 <__sflush_r>:
    4244:	00c59703          	lh	a4,12(a1)
    4248:	fe010113          	addi	sp,sp,-32
    424c:	00812c23          	sw	s0,24(sp)
    4250:	01312623          	sw	s3,12(sp)
    4254:	00112e23          	sw	ra,28(sp)
    4258:	00877793          	andi	a5,a4,8
    425c:	00058413          	mv	s0,a1
    4260:	00050993          	mv	s3,a0
    4264:	12079263          	bnez	a5,4388 <__sflush_r+0x144>
    4268:	000017b7          	lui	a5,0x1
    426c:	80078793          	addi	a5,a5,-2048 # 800 <__divsf3+0x60>
    4270:	0045a683          	lw	a3,4(a1)
    4274:	00f767b3          	or	a5,a4,a5
    4278:	00f59623          	sh	a5,12(a1)
    427c:	18d05c63          	blez	a3,4414 <__sflush_r+0x1d0>
    4280:	02842803          	lw	a6,40(s0)
    4284:	0e080663          	beqz	a6,4370 <__sflush_r+0x12c>
    4288:	00912a23          	sw	s1,20(sp)
    428c:	01371693          	slli	a3,a4,0x13
    4290:	0009a483          	lw	s1,0(s3)
    4294:	0009a023          	sw	zero,0(s3)
    4298:	1806ca63          	bltz	a3,442c <__sflush_r+0x1e8>
    429c:	01c42583          	lw	a1,28(s0)
    42a0:	00000613          	li	a2,0
    42a4:	00100693          	li	a3,1
    42a8:	00098513          	mv	a0,s3
    42ac:	000800e7          	jalr	a6
    42b0:	fff00793          	li	a5,-1
    42b4:	00050613          	mv	a2,a0
    42b8:	1af50c63          	beq	a0,a5,4470 <__sflush_r+0x22c>
    42bc:	00c41783          	lh	a5,12(s0)
    42c0:	02842803          	lw	a6,40(s0)
    42c4:	0047f793          	andi	a5,a5,4
    42c8:	00078e63          	beqz	a5,42e4 <__sflush_r+0xa0>
    42cc:	00442703          	lw	a4,4(s0)
    42d0:	03042783          	lw	a5,48(s0)
    42d4:	40e60633          	sub	a2,a2,a4
    42d8:	00078663          	beqz	a5,42e4 <__sflush_r+0xa0>
    42dc:	03c42783          	lw	a5,60(s0)
    42e0:	40f60633          	sub	a2,a2,a5
    42e4:	01c42583          	lw	a1,28(s0)
    42e8:	00000693          	li	a3,0
    42ec:	00098513          	mv	a0,s3
    42f0:	000800e7          	jalr	a6
    42f4:	fff00713          	li	a4,-1
    42f8:	00c41783          	lh	a5,12(s0)
    42fc:	12e51c63          	bne	a0,a4,4434 <__sflush_r+0x1f0>
    4300:	0009a683          	lw	a3,0(s3)
    4304:	01d00713          	li	a4,29
    4308:	18d76263          	bltu	a4,a3,448c <__sflush_r+0x248>
    430c:	20400737          	lui	a4,0x20400
    4310:	00170713          	addi	a4,a4,1 # 20400001 <_stack_start+0x202fa011>
    4314:	00d75733          	srl	a4,a4,a3
    4318:	00177713          	andi	a4,a4,1
    431c:	16070863          	beqz	a4,448c <__sflush_r+0x248>
    4320:	01042683          	lw	a3,16(s0)
    4324:	fffff737          	lui	a4,0xfffff
    4328:	7ff70713          	addi	a4,a4,2047 # fffff7ff <_stack_start+0xffef980f>
    432c:	00e7f733          	and	a4,a5,a4
    4330:	00e41623          	sh	a4,12(s0)
    4334:	00042223          	sw	zero,4(s0)
    4338:	00d42023          	sw	a3,0(s0)
    433c:	01379713          	slli	a4,a5,0x13
    4340:	00075663          	bgez	a4,434c <__sflush_r+0x108>
    4344:	0009a783          	lw	a5,0(s3)
    4348:	10078863          	beqz	a5,4458 <__sflush_r+0x214>
    434c:	03042583          	lw	a1,48(s0)
    4350:	0099a023          	sw	s1,0(s3)
    4354:	10058a63          	beqz	a1,4468 <__sflush_r+0x224>
    4358:	04040793          	addi	a5,s0,64
    435c:	00f58663          	beq	a1,a5,4368 <__sflush_r+0x124>
    4360:	00098513          	mv	a0,s3
    4364:	a3cff0ef          	jal	35a0 <_free_r>
    4368:	01412483          	lw	s1,20(sp)
    436c:	02042823          	sw	zero,48(s0)
    4370:	01c12083          	lw	ra,28(sp)
    4374:	01812403          	lw	s0,24(sp)
    4378:	00c12983          	lw	s3,12(sp)
    437c:	00000513          	li	a0,0
    4380:	02010113          	addi	sp,sp,32
    4384:	00008067          	ret
    4388:	01212823          	sw	s2,16(sp)
    438c:	0105a903          	lw	s2,16(a1)
    4390:	08090a63          	beqz	s2,4424 <__sflush_r+0x1e0>
    4394:	00912a23          	sw	s1,20(sp)
    4398:	0005a483          	lw	s1,0(a1)
    439c:	00377713          	andi	a4,a4,3
    43a0:	0125a023          	sw	s2,0(a1)
    43a4:	412484b3          	sub	s1,s1,s2
    43a8:	00000793          	li	a5,0
    43ac:	00071463          	bnez	a4,43b4 <__sflush_r+0x170>
    43b0:	0145a783          	lw	a5,20(a1)
    43b4:	00f42423          	sw	a5,8(s0)
    43b8:	00904863          	bgtz	s1,43c8 <__sflush_r+0x184>
    43bc:	0640006f          	j	4420 <__sflush_r+0x1dc>
    43c0:	00a90933          	add	s2,s2,a0
    43c4:	04905e63          	blez	s1,4420 <__sflush_r+0x1dc>
    43c8:	02442783          	lw	a5,36(s0)
    43cc:	01c42583          	lw	a1,28(s0)
    43d0:	00048693          	mv	a3,s1
    43d4:	00090613          	mv	a2,s2
    43d8:	00098513          	mv	a0,s3
    43dc:	000780e7          	jalr	a5
    43e0:	40a484b3          	sub	s1,s1,a0
    43e4:	fca04ee3          	bgtz	a0,43c0 <__sflush_r+0x17c>
    43e8:	00c45783          	lhu	a5,12(s0)
    43ec:	01012903          	lw	s2,16(sp)
    43f0:	0407e793          	ori	a5,a5,64
    43f4:	01c12083          	lw	ra,28(sp)
    43f8:	00f41623          	sh	a5,12(s0)
    43fc:	01812403          	lw	s0,24(sp)
    4400:	01412483          	lw	s1,20(sp)
    4404:	00c12983          	lw	s3,12(sp)
    4408:	fff00513          	li	a0,-1
    440c:	02010113          	addi	sp,sp,32
    4410:	00008067          	ret
    4414:	03c5a683          	lw	a3,60(a1)
    4418:	e6d044e3          	bgtz	a3,4280 <__sflush_r+0x3c>
    441c:	f55ff06f          	j	4370 <__sflush_r+0x12c>
    4420:	01412483          	lw	s1,20(sp)
    4424:	01012903          	lw	s2,16(sp)
    4428:	f49ff06f          	j	4370 <__sflush_r+0x12c>
    442c:	05042603          	lw	a2,80(s0)
    4430:	e95ff06f          	j	42c4 <__sflush_r+0x80>
    4434:	01042683          	lw	a3,16(s0)
    4438:	fffff737          	lui	a4,0xfffff
    443c:	7ff70713          	addi	a4,a4,2047 # fffff7ff <_stack_start+0xffef980f>
    4440:	00e7f733          	and	a4,a5,a4
    4444:	00e41623          	sh	a4,12(s0)
    4448:	00042223          	sw	zero,4(s0)
    444c:	00d42023          	sw	a3,0(s0)
    4450:	01379713          	slli	a4,a5,0x13
    4454:	ee075ce3          	bgez	a4,434c <__sflush_r+0x108>
    4458:	03042583          	lw	a1,48(s0)
    445c:	04a42823          	sw	a0,80(s0)
    4460:	0099a023          	sw	s1,0(s3)
    4464:	ee059ae3          	bnez	a1,4358 <__sflush_r+0x114>
    4468:	01412483          	lw	s1,20(sp)
    446c:	f05ff06f          	j	4370 <__sflush_r+0x12c>
    4470:	0009a783          	lw	a5,0(s3)
    4474:	e40784e3          	beqz	a5,42bc <__sflush_r+0x78>
    4478:	fe378713          	addi	a4,a5,-29
    447c:	00070c63          	beqz	a4,4494 <__sflush_r+0x250>
    4480:	fea78793          	addi	a5,a5,-22
    4484:	00078863          	beqz	a5,4494 <__sflush_r+0x250>
    4488:	00c45783          	lhu	a5,12(s0)
    448c:	0407e793          	ori	a5,a5,64
    4490:	f65ff06f          	j	43f4 <__sflush_r+0x1b0>
    4494:	0099a023          	sw	s1,0(s3)
    4498:	01412483          	lw	s1,20(sp)
    449c:	ed5ff06f          	j	4370 <__sflush_r+0x12c>

Disassembly of section .text._fflush_r:

000044a0 <_fflush_r>:
    44a0:	00050793          	mv	a5,a0
    44a4:	00050663          	beqz	a0,44b0 <_fflush_r+0x10>
    44a8:	03452703          	lw	a4,52(a0)
    44ac:	00070e63          	beqz	a4,44c8 <_fflush_r+0x28>
    44b0:	00c59703          	lh	a4,12(a1)
    44b4:	00071663          	bnez	a4,44c0 <_fflush_r+0x20>
    44b8:	00000513          	li	a0,0
    44bc:	00008067          	ret
    44c0:	00078513          	mv	a0,a5
    44c4:	d81ff06f          	j	4244 <__sflush_r>
    44c8:	fe010113          	addi	sp,sp,-32
    44cc:	00b12623          	sw	a1,12(sp)
    44d0:	00112e23          	sw	ra,28(sp)
    44d4:	00a12423          	sw	a0,8(sp)
    44d8:	aa1fe0ef          	jal	2f78 <__sinit>
    44dc:	00c12583          	lw	a1,12(sp)
    44e0:	00812783          	lw	a5,8(sp)
    44e4:	00c59703          	lh	a4,12(a1)
    44e8:	00070a63          	beqz	a4,44fc <_fflush_r+0x5c>
    44ec:	01c12083          	lw	ra,28(sp)
    44f0:	00078513          	mv	a0,a5
    44f4:	02010113          	addi	sp,sp,32
    44f8:	d4dff06f          	j	4244 <__sflush_r>
    44fc:	01c12083          	lw	ra,28(sp)
    4500:	00000513          	li	a0,0
    4504:	02010113          	addi	sp,sp,32
    4508:	00008067          	ret

Disassembly of section .text.fflush:

0000450c <fflush>:
    450c:	06050263          	beqz	a0,4570 <fflush+0x64>
    4510:	001017b7          	lui	a5,0x101
    4514:	00050593          	mv	a1,a0
    4518:	a547a503          	lw	a0,-1452(a5) # 100a54 <_impure_ptr>
    451c:	00050663          	beqz	a0,4528 <fflush+0x1c>
    4520:	03452783          	lw	a5,52(a0)
    4524:	00078c63          	beqz	a5,453c <fflush+0x30>
    4528:	00c59783          	lh	a5,12(a1)
    452c:	00079663          	bnez	a5,4538 <fflush+0x2c>
    4530:	00000513          	li	a0,0
    4534:	00008067          	ret
    4538:	d0dff06f          	j	4244 <__sflush_r>
    453c:	fe010113          	addi	sp,sp,-32
    4540:	00b12623          	sw	a1,12(sp)
    4544:	00a12423          	sw	a0,8(sp)
    4548:	00112e23          	sw	ra,28(sp)
    454c:	a2dfe0ef          	jal	2f78 <__sinit>
    4550:	00c12583          	lw	a1,12(sp)
    4554:	00812503          	lw	a0,8(sp)
    4558:	00c59783          	lh	a5,12(a1)
    455c:	02079863          	bnez	a5,458c <fflush+0x80>
    4560:	01c12083          	lw	ra,28(sp)
    4564:	00000513          	li	a0,0
    4568:	02010113          	addi	sp,sp,32
    456c:	00008067          	ret
    4570:	00100637          	lui	a2,0x100
    4574:	000045b7          	lui	a1,0x4
    4578:	00100537          	lui	a0,0x100
    457c:	64060613          	addi	a2,a2,1600 # 100640 <__sglue>
    4580:	4a058593          	addi	a1,a1,1184 # 44a0 <_fflush_r>
    4584:	52050513          	addi	a0,a0,1312 # 100520 <_impure_data>
    4588:	a51fe06f          	j	2fd8 <_fwalk_sglue>
    458c:	01c12083          	lw	ra,28(sp)
    4590:	02010113          	addi	sp,sp,32
    4594:	cb1ff06f          	j	4244 <__sflush_r>

Disassembly of section .text._sbrk_r:

00004598 <_sbrk_r>:
    4598:	ff010113          	addi	sp,sp,-16
    459c:	00812423          	sw	s0,8(sp)
    45a0:	00912223          	sw	s1,4(sp)
    45a4:	00101437          	lui	s0,0x101
    45a8:	00050493          	mv	s1,a0
    45ac:	00058513          	mv	a0,a1
    45b0:	00112623          	sw	ra,12(sp)
    45b4:	bc042623          	sw	zero,-1076(s0) # 100bcc <errno>
    45b8:	100000ef          	jal	46b8 <_sbrk>
    45bc:	fff00793          	li	a5,-1
    45c0:	00f50c63          	beq	a0,a5,45d8 <_sbrk_r+0x40>
    45c4:	00c12083          	lw	ra,12(sp)
    45c8:	00812403          	lw	s0,8(sp)
    45cc:	00412483          	lw	s1,4(sp)
    45d0:	01010113          	addi	sp,sp,16
    45d4:	00008067          	ret
    45d8:	bcc42783          	lw	a5,-1076(s0)
    45dc:	fe0784e3          	beqz	a5,45c4 <_sbrk_r+0x2c>
    45e0:	00c12083          	lw	ra,12(sp)
    45e4:	00812403          	lw	s0,8(sp)
    45e8:	00f4a023          	sw	a5,0(s1)
    45ec:	00412483          	lw	s1,4(sp)
    45f0:	01010113          	addi	sp,sp,16
    45f4:	00008067          	ret

Disassembly of section .text._close:

000045f8 <_close>:
    45f8:	03900893          	li	a7,57
    45fc:	00000073          	ecall
    4600:	00054463          	bltz	a0,4608 <_close+0x10>
    4604:	00008067          	ret
    4608:	fe010113          	addi	sp,sp,-32
    460c:	00112e23          	sw	ra,28(sp)
    4610:	00a12623          	sw	a0,12(sp)
    4614:	e1cfe0ef          	jal	2c30 <__errno>
    4618:	00c12783          	lw	a5,12(sp)
    461c:	01c12083          	lw	ra,28(sp)
    4620:	40f007b3          	neg	a5,a5
    4624:	00f52023          	sw	a5,0(a0)
    4628:	fff00793          	li	a5,-1
    462c:	00078513          	mv	a0,a5
    4630:	02010113          	addi	sp,sp,32
    4634:	00008067          	ret

Disassembly of section .text._lseek:

00004638 <_lseek>:
    4638:	03e00893          	li	a7,62
    463c:	00000073          	ecall
    4640:	00054463          	bltz	a0,4648 <_lseek+0x10>
    4644:	00008067          	ret
    4648:	fe010113          	addi	sp,sp,-32
    464c:	00112e23          	sw	ra,28(sp)
    4650:	00a12623          	sw	a0,12(sp)
    4654:	ddcfe0ef          	jal	2c30 <__errno>
    4658:	00c12783          	lw	a5,12(sp)
    465c:	01c12083          	lw	ra,28(sp)
    4660:	40f007b3          	neg	a5,a5
    4664:	00f52023          	sw	a5,0(a0)
    4668:	fff00793          	li	a5,-1
    466c:	00078513          	mv	a0,a5
    4670:	02010113          	addi	sp,sp,32
    4674:	00008067          	ret

Disassembly of section .text._read:

00004678 <_read>:
    4678:	03f00893          	li	a7,63
    467c:	00000073          	ecall
    4680:	00054463          	bltz	a0,4688 <_read+0x10>
    4684:	00008067          	ret
    4688:	fe010113          	addi	sp,sp,-32
    468c:	00112e23          	sw	ra,28(sp)
    4690:	00a12623          	sw	a0,12(sp)
    4694:	d9cfe0ef          	jal	2c30 <__errno>
    4698:	00c12783          	lw	a5,12(sp)
    469c:	01c12083          	lw	ra,28(sp)
    46a0:	40f007b3          	neg	a5,a5
    46a4:	00f52023          	sw	a5,0(a0)
    46a8:	fff00793          	li	a5,-1
    46ac:	00078513          	mv	a0,a5
    46b0:	02010113          	addi	sp,sp,32
    46b4:	00008067          	ret

Disassembly of section .text._sbrk:

000046b8 <_sbrk>:
    46b8:	001016b7          	lui	a3,0x101
    46bc:	bdc6a783          	lw	a5,-1060(a3) # 100bdc <heap_end.0>
    46c0:	ff010113          	addi	sp,sp,-16
    46c4:	00112623          	sw	ra,12(sp)
    46c8:	00050713          	mv	a4,a0
    46cc:	02079063          	bnez	a5,46ec <_sbrk+0x34>
    46d0:	0d600893          	li	a7,214
    46d4:	00000513          	li	a0,0
    46d8:	00000073          	ecall
    46dc:	fff00793          	li	a5,-1
    46e0:	02f50c63          	beq	a0,a5,4718 <_sbrk+0x60>
    46e4:	00050793          	mv	a5,a0
    46e8:	bca6ae23          	sw	a0,-1060(a3)
    46ec:	00f70533          	add	a0,a4,a5
    46f0:	0d600893          	li	a7,214
    46f4:	00000073          	ecall
    46f8:	bdc6a783          	lw	a5,-1060(a3)
    46fc:	00f70733          	add	a4,a4,a5
    4700:	00e51c63          	bne	a0,a4,4718 <_sbrk+0x60>
    4704:	00c12083          	lw	ra,12(sp)
    4708:	bca6ae23          	sw	a0,-1060(a3)
    470c:	00078513          	mv	a0,a5
    4710:	01010113          	addi	sp,sp,16
    4714:	00008067          	ret
    4718:	d18fe0ef          	jal	2c30 <__errno>
    471c:	00c12083          	lw	ra,12(sp)
    4720:	00c00793          	li	a5,12
    4724:	00f52023          	sw	a5,0(a0)
    4728:	fff00513          	li	a0,-1
    472c:	01010113          	addi	sp,sp,16
    4730:	00008067          	ret

Disassembly of section .text._write:

00004734 <_write>:
    4734:	04000893          	li	a7,64
    4738:	00000073          	ecall
    473c:	00054463          	bltz	a0,4744 <_write+0x10>
    4740:	00008067          	ret
    4744:	fe010113          	addi	sp,sp,-32
    4748:	00112e23          	sw	ra,28(sp)
    474c:	00a12623          	sw	a0,12(sp)
    4750:	ce0fe0ef          	jal	2c30 <__errno>
    4754:	00c12783          	lw	a5,12(sp)
    4758:	01c12083          	lw	ra,28(sp)
    475c:	40f007b3          	neg	a5,a5
    4760:	00f52023          	sw	a5,0(a0)
    4764:	fff00793          	li	a5,-1
    4768:	00078513          	mv	a0,a5
    476c:	02010113          	addi	sp,sp,32
    4770:	00008067          	ret


v3.o:     file format elf32-littleriscv


Disassembly of section .text:

000100b4 <exit>:
   100b4:	ff010113          	addi	sp,sp,-16
   100b8:	00000593          	li	a1,0
   100bc:	00812423          	sw	s0,8(sp)
   100c0:	00112623          	sw	ra,12(sp)
   100c4:	00050413          	mv	s0,a0
   100c8:	340030ef          	jal	13408 <__call_exitprocs>
   100cc:	df01a783          	lw	a5,-528(gp) # 15600 <__stdio_exit_handler>
   100d0:	00078463          	beqz	a5,100d8 <exit+0x24>
   100d4:	000780e7          	jalr	a5
   100d8:	00040513          	mv	a0,s0
   100dc:	6f0040ef          	jal	147cc <_exit>

000100e0 <register_fini>:
   100e0:	00000793          	li	a5,0
   100e4:	00078863          	beqz	a5,100f4 <register_fini+0x14>
   100e8:	00014537          	lui	a0,0x14
   100ec:	69c50513          	addi	a0,a0,1692 # 1469c <__libc_fini_array>
   100f0:	44c0306f          	j	1353c <atexit>
   100f4:	00008067          	ret

000100f8 <_start>:
   100f8:	00005197          	auipc	gp,0x5
   100fc:	71818193          	addi	gp,gp,1816 # 15810 <__global_pointer$>
   10100:	00005517          	auipc	a0,0x5
   10104:	4f850513          	addi	a0,a0,1272 # 155f8 <dma_done>
   10108:	00006617          	auipc	a2,0x6
   1010c:	82060613          	addi	a2,a2,-2016 # 15928 <__BSS_END__>
   10110:	40a60633          	sub	a2,a2,a0
   10114:	00000593          	li	a1,0
   10118:	098030ef          	jal	131b0 <memset>
   1011c:	00003517          	auipc	a0,0x3
   10120:	42050513          	addi	a0,a0,1056 # 1353c <atexit>
   10124:	00050863          	beqz	a0,10134 <_start+0x3c>
   10128:	00004517          	auipc	a0,0x4
   1012c:	57450513          	addi	a0,a0,1396 # 1469c <__libc_fini_array>
   10130:	40c030ef          	jal	1353c <atexit>
   10134:	7e9020ef          	jal	1311c <__libc_init_array>
   10138:	00012503          	lw	a0,0(sp)
   1013c:	00410593          	addi	a1,sp,4
   10140:	00000613          	li	a2,0
   10144:	1fc000ef          	jal	10340 <main>
   10148:	f6dff06f          	j	100b4 <exit>

0001014c <__do_global_dtors_aux>:
   1014c:	ff010113          	addi	sp,sp,-16
   10150:	00812423          	sw	s0,8(sp)
   10154:	e0c1c783          	lbu	a5,-500(gp) # 1561c <completed.1>
   10158:	00112623          	sw	ra,12(sp)
   1015c:	02079263          	bnez	a5,10180 <__do_global_dtors_aux+0x34>
   10160:	00000793          	li	a5,0
   10164:	00078a63          	beqz	a5,10178 <__do_global_dtors_aux+0x2c>
   10168:	00015537          	lui	a0,0x15
   1016c:	ab850513          	addi	a0,a0,-1352 # 14ab8 <__EH_FRAME_BEGIN__>
   10170:	00000097          	auipc	ra,0x0
   10174:	000000e7          	jalr	zero # 0 <exit-0x100b4>
   10178:	00100793          	li	a5,1
   1017c:	e0f18623          	sb	a5,-500(gp) # 1561c <completed.1>
   10180:	00c12083          	lw	ra,12(sp)
   10184:	00812403          	lw	s0,8(sp)
   10188:	01010113          	addi	sp,sp,16
   1018c:	00008067          	ret

00010190 <frame_dummy>:
   10190:	00000793          	li	a5,0
   10194:	00078c63          	beqz	a5,101ac <frame_dummy+0x1c>
   10198:	00015537          	lui	a0,0x15
   1019c:	e1018593          	addi	a1,gp,-496 # 15620 <object.0>
   101a0:	ab850513          	addi	a0,a0,-1352 # 14ab8 <__EH_FRAME_BEGIN__>
   101a4:	00000317          	auipc	t1,0x0
   101a8:	00000067          	jr	zero # 0 <exit-0x100b4>
   101ac:	00008067          	ret

000101b0 <_Z20machine_trap_handlerv>:
   101b0:	fe010113          	addi	sp,sp,-32
   101b4:	00112e23          	sw	ra,28(sp)
   101b8:	00812c23          	sw	s0,24(sp)
   101bc:	00e12a23          	sw	a4,20(sp)
   101c0:	00f12823          	sw	a5,16(sp)
   101c4:	02010413          	addi	s0,sp,32
   101c8:	342027f3          	csrr	a5,mcause
   101cc:	fef42623          	sw	a5,-20(s0)
   101d0:	fec42783          	lw	a5,-20(s0)
   101d4:	01f7d793          	srli	a5,a5,0x1f
   101d8:	fef42423          	sw	a5,-24(s0)
   101dc:	fec42703          	lw	a4,-20(s0)
   101e0:	800007b7          	lui	a5,0x80000
   101e4:	fff78793          	addi	a5,a5,-1 # 7fffffff <__BSS_END__+0x7ffea6d7>
   101e8:	00f777b3          	and	a5,a4,a5
   101ec:	fef42223          	sw	a5,-28(s0)
   101f0:	fe842783          	lw	a5,-24(s0)
   101f4:	02078c63          	beqz	a5,1022c <_Z20machine_trap_handlerv+0x7c>
   101f8:	fe442703          	lw	a4,-28(s0)
   101fc:	00300793          	li	a5,3
   10200:	00f70e63          	beq	a4,a5,1021c <_Z20machine_trap_handlerv+0x6c>
   10204:	fe442703          	lw	a4,-28(s0)
   10208:	00b00793          	li	a5,11
   1020c:	00f71e63          	bne	a4,a5,10228 <_Z20machine_trap_handlerv+0x78>
   10210:	00100713          	li	a4,1
   10214:	dee1a423          	sw	a4,-536(gp) # 155f8 <dma_done>
   10218:	0140006f          	j	1022c <_Z20machine_trap_handlerv+0x7c>
   1021c:	00100713          	li	a4,1
   10220:	dee1a623          	sw	a4,-532(gp) # 155fc <mma_done>
   10224:	0080006f          	j	1022c <_Z20machine_trap_handlerv+0x7c>
   10228:	00000013          	nop
   1022c:	00000013          	nop
   10230:	01c12083          	lw	ra,28(sp)
   10234:	01812403          	lw	s0,24(sp)
   10238:	01412703          	lw	a4,20(sp)
   1023c:	01012783          	lw	a5,16(sp)
   10240:	02010113          	addi	sp,sp,32
   10244:	30200073          	mret

00010248 <_Z10DMA_configiii>:
   10248:	fe010113          	addi	sp,sp,-32
   1024c:	00112e23          	sw	ra,28(sp)
   10250:	00812c23          	sw	s0,24(sp)
   10254:	02010413          	addi	s0,sp,32
   10258:	fea42623          	sw	a0,-20(s0)
   1025c:	feb42423          	sw	a1,-24(s0)
   10260:	fec42223          	sw	a2,-28(s0)
   10264:	00100793          	li	a5,1
   10268:	fe442703          	lw	a4,-28(s0)
   1026c:	00e7a023          	sw	a4,0(a5)
   10270:	00200793          	li	a5,2
   10274:	fec42703          	lw	a4,-20(s0)
   10278:	00e7a023          	sw	a4,0(a5)
   1027c:	00300793          	li	a5,3
   10280:	fe842703          	lw	a4,-24(s0)
   10284:	00e7a023          	sw	a4,0(a5)
   10288:	00000713          	li	a4,0
   1028c:	00100793          	li	a5,1
   10290:	00f72023          	sw	a5,0(a4)
   10294:	00000013          	nop
   10298:	01c12083          	lw	ra,28(sp)
   1029c:	01812403          	lw	s0,24(sp)
   102a0:	02010113          	addi	sp,sp,32
   102a4:	00008067          	ret

000102a8 <_Z15DMA_runTransferv>:
   102a8:	ff010113          	addi	sp,sp,-16
   102ac:	00112623          	sw	ra,12(sp)
   102b0:	00812423          	sw	s0,8(sp)
   102b4:	01010413          	addi	s0,sp,16
   102b8:	de01a423          	sw	zero,-536(gp) # 155f8 <dma_done>
   102bc:	00000713          	li	a4,0
   102c0:	00200793          	li	a5,2
   102c4:	00f72023          	sw	a5,0(a4)
   102c8:	00000013          	nop
   102cc:	00c12083          	lw	ra,12(sp)
   102d0:	00812403          	lw	s0,8(sp)
   102d4:	01010113          	addi	sp,sp,16
   102d8:	00008067          	ret

000102dc <_Z10MMA_configiiii>:
   102dc:	fe010113          	addi	sp,sp,-32
   102e0:	00112e23          	sw	ra,28(sp)
   102e4:	00812c23          	sw	s0,24(sp)
   102e8:	02010413          	addi	s0,sp,32
   102ec:	fea42623          	sw	a0,-20(s0)
   102f0:	feb42423          	sw	a1,-24(s0)
   102f4:	fec42223          	sw	a2,-28(s0)
   102f8:	fed42023          	sw	a3,-32(s0)
   102fc:	00400793          	li	a5,4
   10300:	fec42703          	lw	a4,-20(s0)
   10304:	00e7a023          	sw	a4,0(a5)
   10308:	00500793          	li	a5,5
   1030c:	fe842703          	lw	a4,-24(s0)
   10310:	00e7a023          	sw	a4,0(a5)
   10314:	00600793          	li	a5,6
   10318:	fe442703          	lw	a4,-28(s0)
   1031c:	00e7a023          	sw	a4,0(a5)
   10320:	00700793          	li	a5,7
   10324:	fe042703          	lw	a4,-32(s0)
   10328:	00e7a023          	sw	a4,0(a5)
   1032c:	00000013          	nop
   10330:	01c12083          	lw	ra,28(sp)
   10334:	01812403          	lw	s0,24(sp)
   10338:	02010113          	addi	sp,sp,32
   1033c:	00008067          	ret

00010340 <main>:
   10340:	fb010113          	addi	sp,sp,-80
   10344:	04112623          	sw	ra,76(sp)
   10348:	04812423          	sw	s0,72(sp)
   1034c:	05010413          	addi	s0,sp,80
   10350:	00800793          	li	a5,8
   10354:	3007a073          	csrs	mstatus,a5
   10358:	000017b7          	lui	a5,0x1
   1035c:	80878793          	addi	a5,a5,-2040 # 808 <exit-0xf8ac>
   10360:	3047a073          	csrs	mie,a5
   10364:	000107b7          	lui	a5,0x10
   10368:	1b078793          	addi	a5,a5,432 # 101b0 <_Z20machine_trap_handlerv>
   1036c:	fef42623          	sw	a5,-20(s0)
   10370:	fec42783          	lw	a5,-20(s0)
   10374:	30579073          	csrw	mtvec,a5
   10378:	fc042423          	sw	zero,-56(s0)
   1037c:	fc042623          	sw	zero,-52(s0)
   10380:	fc042823          	sw	zero,-48(s0)
   10384:	fc042a23          	sw	zero,-44(s0)
   10388:	fc042c23          	sw	zero,-40(s0)
   1038c:	fc042e23          	sw	zero,-36(s0)
   10390:	fe042023          	sw	zero,-32(s0)
   10394:	fe042223          	sw	zero,-28(s0)
   10398:	fe042423          	sw	zero,-24(s0)
   1039c:	00300793          	li	a5,3
   103a0:	fcf42423          	sw	a5,-56(s0)
   103a4:	00500793          	li	a5,5
   103a8:	fcf42623          	sw	a5,-52(s0)
   103ac:	000157b7          	lui	a5,0x15
   103b0:	93478793          	addi	a5,a5,-1740 # 14934 <_write+0x40>
   103b4:	fcf42823          	sw	a5,-48(s0)
   103b8:	00500793          	li	a5,5
   103bc:	fcf42a23          	sw	a5,-44(s0)
   103c0:	00400793          	li	a5,4
   103c4:	fcf42c23          	sw	a5,-40(s0)
   103c8:	000157b7          	lui	a5,0x15
   103cc:	93c78793          	addi	a5,a5,-1732 # 1493c <_write+0x48>
   103d0:	fcf42e23          	sw	a5,-36(s0)
   103d4:	00300793          	li	a5,3
   103d8:	fef42023          	sw	a5,-32(s0)
   103dc:	00800793          	li	a5,8
   103e0:	fef42423          	sw	a5,-24(s0)
   103e4:	fc840793          	addi	a5,s0,-56
   103e8:	00078513          	mv	a0,a5
   103ec:	140000ef          	jal	1052c <_ZN3mlpIfLi2EE12setStoreAddrEv>
   103f0:	000157b7          	lui	a5,0x15
   103f4:	9687a783          	lw	a5,-1688(a5) # 14968 <_write+0x74>
   103f8:	faf42e23          	sw	a5,-68(s0)
   103fc:	000157b7          	lui	a5,0x15
   10400:	96c7a783          	lw	a5,-1684(a5) # 1496c <_write+0x78>
   10404:	fcf42023          	sw	a5,-64(s0)
   10408:	000157b7          	lui	a5,0x15
   1040c:	9707a783          	lw	a5,-1680(a5) # 14970 <_write+0x7c>
   10410:	fcf42223          	sw	a5,-60(s0)
   10414:	fbc40713          	addi	a4,s0,-68
   10418:	fc840793          	addi	a5,s0,-56
   1041c:	00070593          	mv	a1,a4
   10420:	00078513          	mv	a0,a5
   10424:	1c0000ef          	jal	105e4 <_ZN3mlpIfLi2EE9loadInputEPf>
   10428:	fc840793          	addi	a5,s0,-56
   1042c:	00078513          	mv	a0,a5
   10430:	24c000ef          	jal	1067c <_ZN3mlpIfLi2EE3runEv>
   10434:	00000793          	li	a5,0
   10438:	00078513          	mv	a0,a5
   1043c:	04c12083          	lw	ra,76(sp)
   10440:	04812403          	lw	s0,72(sp)
   10444:	05010113          	addi	sp,sp,80
   10448:	00008067          	ret

0001044c <_ZSt3expf>:
   1044c:	fe010113          	addi	sp,sp,-32
   10450:	00112e23          	sw	ra,28(sp)
   10454:	00812c23          	sw	s0,24(sp)
   10458:	02010413          	addi	s0,sp,32
   1045c:	fea42623          	sw	a0,-20(s0)
   10460:	fec42503          	lw	a0,-20(s0)
   10464:	6f8000ef          	jal	10b5c <expf>
   10468:	00050793          	mv	a5,a0
   1046c:	00078513          	mv	a0,a5
   10470:	01c12083          	lw	ra,28(sp)
   10474:	01812403          	lw	s0,24(sp)
   10478:	02010113          	addi	sp,sp,32
   1047c:	00008067          	ret

00010480 <_ZSt4tanhf>:
   10480:	fe010113          	addi	sp,sp,-32
   10484:	00112e23          	sw	ra,28(sp)
   10488:	00812c23          	sw	s0,24(sp)
   1048c:	02010413          	addi	s0,sp,32
   10490:	fea42623          	sw	a0,-20(s0)
   10494:	fec42503          	lw	a0,-20(s0)
   10498:	760000ef          	jal	10bf8 <tanhf>
   1049c:	00050793          	mv	a5,a0
   104a0:	00078513          	mv	a0,a5
   104a4:	01c12083          	lw	ra,28(sp)
   104a8:	01812403          	lw	s0,24(sp)
   104ac:	02010113          	addi	sp,sp,32
   104b0:	00008067          	ret

000104b4 <_ZL10waitForDMAv>:
   104b4:	ff010113          	addi	sp,sp,-16
   104b8:	00112623          	sw	ra,12(sp)
   104bc:	00812423          	sw	s0,8(sp)
   104c0:	01010413          	addi	s0,sp,16
   104c4:	00000013          	nop
   104c8:	de81a783          	lw	a5,-536(gp) # 155f8 <dma_done>
   104cc:	0017b793          	seqz	a5,a5
   104d0:	0ff7f793          	zext.b	a5,a5
   104d4:	fe079ae3          	bnez	a5,104c8 <_ZL10waitForDMAv+0x14>
   104d8:	00000013          	nop
   104dc:	00000013          	nop
   104e0:	00c12083          	lw	ra,12(sp)
   104e4:	00812403          	lw	s0,8(sp)
   104e8:	01010113          	addi	sp,sp,16
   104ec:	00008067          	ret

000104f0 <_ZL10waitForMMAv>:
   104f0:	ff010113          	addi	sp,sp,-16
   104f4:	00112623          	sw	ra,12(sp)
   104f8:	00812423          	sw	s0,8(sp)
   104fc:	01010413          	addi	s0,sp,16
   10500:	00000013          	nop
   10504:	dec1a783          	lw	a5,-532(gp) # 155fc <mma_done>
   10508:	0017b793          	seqz	a5,a5
   1050c:	0ff7f793          	zext.b	a5,a5
   10510:	fe079ae3          	bnez	a5,10504 <_ZL10waitForMMAv+0x14>
   10514:	de01a623          	sw	zero,-532(gp) # 155fc <mma_done>
   10518:	00000013          	nop
   1051c:	00c12083          	lw	ra,12(sp)
   10520:	00812403          	lw	s0,8(sp)
   10524:	01010113          	addi	sp,sp,16
   10528:	00008067          	ret

0001052c <_ZN3mlpIfLi2EE12setStoreAddrEv>:
   1052c:	fd010113          	addi	sp,sp,-48
   10530:	02112623          	sw	ra,44(sp)
   10534:	02812423          	sw	s0,40(sp)
   10538:	03010413          	addi	s0,sp,48
   1053c:	fca42e23          	sw	a0,-36(s0)
   10540:	fdc42783          	lw	a5,-36(s0)
   10544:	0207a703          	lw	a4,32(a5)
   10548:	fdc42783          	lw	a5,-36(s0)
   1054c:	00e7ae23          	sw	a4,28(a5)
   10550:	fe042623          	sw	zero,-20(s0)
   10554:	06c0006f          	j	105c0 <_ZN3mlpIfLi2EE12setStoreAddrEv+0x94>
   10558:	fdc42783          	lw	a5,-36(s0)
   1055c:	01c7a683          	lw	a3,28(a5)
   10560:	fdc42603          	lw	a2,-36(s0)
   10564:	fec42703          	lw	a4,-20(s0)
   10568:	00070793          	mv	a5,a4
   1056c:	00179793          	slli	a5,a5,0x1
   10570:	00e787b3          	add	a5,a5,a4
   10574:	00279793          	slli	a5,a5,0x2
   10578:	00f607b3          	add	a5,a2,a5
   1057c:	0007a783          	lw	a5,0(a5)
   10580:	00178613          	addi	a2,a5,1
   10584:	fdc42583          	lw	a1,-36(s0)
   10588:	fec42703          	lw	a4,-20(s0)
   1058c:	00070793          	mv	a5,a4
   10590:	00179793          	slli	a5,a5,0x1
   10594:	00e787b3          	add	a5,a5,a4
   10598:	00279793          	slli	a5,a5,0x2
   1059c:	00f587b3          	add	a5,a1,a5
   105a0:	0047a783          	lw	a5,4(a5)
   105a4:	02f607b3          	mul	a5,a2,a5
   105a8:	00f68733          	add	a4,a3,a5
   105ac:	fdc42783          	lw	a5,-36(s0)
   105b0:	00e7ae23          	sw	a4,28(a5)
   105b4:	fec42783          	lw	a5,-20(s0)
   105b8:	00178793          	addi	a5,a5,1
   105bc:	fef42623          	sw	a5,-20(s0)
   105c0:	fec42703          	lw	a4,-20(s0)
   105c4:	00100793          	li	a5,1
   105c8:	f8e7d8e3          	bge	a5,a4,10558 <_ZN3mlpIfLi2EE12setStoreAddrEv+0x2c>
   105cc:	00000013          	nop
   105d0:	00000013          	nop
   105d4:	02c12083          	lw	ra,44(sp)
   105d8:	02812403          	lw	s0,40(sp)
   105dc:	03010113          	addi	sp,sp,48
   105e0:	00008067          	ret

000105e4 <_ZN3mlpIfLi2EE9loadInputEPf>:
   105e4:	fd010113          	addi	sp,sp,-48
   105e8:	02112623          	sw	ra,44(sp)
   105ec:	02812423          	sw	s0,40(sp)
   105f0:	03010413          	addi	s0,sp,48
   105f4:	fca42e23          	sw	a0,-36(s0)
   105f8:	fcb42c23          	sw	a1,-40(s0)
   105fc:	fdc42783          	lw	a5,-36(s0)
   10600:	01c7a783          	lw	a5,28(a5)
   10604:	00078713          	mv	a4,a5
   10608:	000157b7          	lui	a5,0x15
   1060c:	9747a783          	lw	a5,-1676(a5) # 14974 <_write+0x80>
   10610:	00f72023          	sw	a5,0(a4)
   10614:	fe042623          	sw	zero,-20(s0)
   10618:	03c0006f          	j	10654 <_ZN3mlpIfLi2EE9loadInputEPf+0x70>
   1061c:	fec42783          	lw	a5,-20(s0)
   10620:	00279793          	slli	a5,a5,0x2
   10624:	fd842703          	lw	a4,-40(s0)
   10628:	00f707b3          	add	a5,a4,a5
   1062c:	fdc42703          	lw	a4,-36(s0)
   10630:	01c72703          	lw	a4,28(a4)
   10634:	00170693          	addi	a3,a4,1
   10638:	fec42703          	lw	a4,-20(s0)
   1063c:	00e68733          	add	a4,a3,a4
   10640:	0007a783          	lw	a5,0(a5)
   10644:	00f72023          	sw	a5,0(a4)
   10648:	fec42783          	lw	a5,-20(s0)
   1064c:	00178793          	addi	a5,a5,1
   10650:	fef42623          	sw	a5,-20(s0)
   10654:	fdc42783          	lw	a5,-36(s0)
   10658:	0187a783          	lw	a5,24(a5)
   1065c:	fec42703          	lw	a4,-20(s0)
   10660:	faf74ee3          	blt	a4,a5,1061c <_ZN3mlpIfLi2EE9loadInputEPf+0x38>
   10664:	00000013          	nop
   10668:	00000013          	nop
   1066c:	02c12083          	lw	ra,44(sp)
   10670:	02812403          	lw	s0,40(sp)
   10674:	03010113          	addi	sp,sp,48
   10678:	00008067          	ret

0001067c <_ZN3mlpIfLi2EE3runEv>:
   1067c:	fb010113          	addi	sp,sp,-80
   10680:	04112623          	sw	ra,76(sp)
   10684:	04812423          	sw	s0,72(sp)
   10688:	05010413          	addi	s0,sp,80
   1068c:	faa42e23          	sw	a0,-68(s0)
   10690:	fbc42783          	lw	a5,-68(s0)
   10694:	01c7a783          	lw	a5,28(a5)
   10698:	fef42623          	sw	a5,-20(s0)
   1069c:	fbc42783          	lw	a5,-68(s0)
   106a0:	0207a783          	lw	a5,32(a5)
   106a4:	fef42423          	sw	a5,-24(s0)
   106a8:	fbc42783          	lw	a5,-68(s0)
   106ac:	01c7a703          	lw	a4,28(a5)
   106b0:	fbc42783          	lw	a5,-68(s0)
   106b4:	0187a783          	lw	a5,24(a5)
   106b8:	00f707b3          	add	a5,a4,a5
   106bc:	00178793          	addi	a5,a5,1
   106c0:	fef42223          	sw	a5,-28(s0)
   106c4:	fe042023          	sw	zero,-32(s0)
   106c8:	1440006f          	j	1080c <_ZN3mlpIfLi2EE3runEv+0x190>
   106cc:	fe042703          	lw	a4,-32(s0)
   106d0:	00070793          	mv	a5,a4
   106d4:	00179793          	slli	a5,a5,0x1
   106d8:	00e787b3          	add	a5,a5,a4
   106dc:	00279793          	slli	a5,a5,0x2
   106e0:	fbc42703          	lw	a4,-68(s0)
   106e4:	00f707b3          	add	a5,a4,a5
   106e8:	fcf42c23          	sw	a5,-40(s0)
   106ec:	fe042783          	lw	a5,-32(s0)
   106f0:	02f04063          	bgtz	a5,10710 <_ZN3mlpIfLi2EE3runEv+0x94>
   106f4:	fe442783          	lw	a5,-28(s0)
   106f8:	00015737          	lui	a4,0x15
   106fc:	97472703          	lw	a4,-1676(a4) # 14974 <_write+0x80>
   10700:	00e7a023          	sw	a4,0(a5)
   10704:	fe442783          	lw	a5,-28(s0)
   10708:	00178793          	addi	a5,a5,1
   1070c:	fef42223          	sw	a5,-28(s0)
   10710:	fd842783          	lw	a5,-40(s0)
   10714:	0007a783          	lw	a5,0(a5)
   10718:	00178793          	addi	a5,a5,1
   1071c:	fcf42a23          	sw	a5,-44(s0)
   10720:	fd842783          	lw	a5,-40(s0)
   10724:	0047a783          	lw	a5,4(a5)
   10728:	fcf42823          	sw	a5,-48(s0)
   1072c:	fc042623          	sw	zero,-52(s0)
   10730:	fd442783          	lw	a5,-44(s0)
   10734:	fcf42423          	sw	a5,-56(s0)
   10738:	fc842703          	lw	a4,-56(s0)
   1073c:	fd442783          	lw	a5,-44(s0)
   10740:	00f707b3          	add	a5,a4,a5
   10744:	fcf42223          	sw	a5,-60(s0)
   10748:	00100693          	li	a3,1
   1074c:	fd442603          	lw	a2,-44(s0)
   10750:	fd442583          	lw	a1,-44(s0)
   10754:	00100513          	li	a0,1
   10758:	b85ff0ef          	jal	102dc <_Z10MMA_configiiii>
   1075c:	fc042e23          	sw	zero,-36(s0)
   10760:	0840006f          	j	107e4 <_ZN3mlpIfLi2EE3runEv+0x168>
   10764:	fd442603          	lw	a2,-44(s0)
   10768:	00000593          	li	a1,0
   1076c:	fec42503          	lw	a0,-20(s0)
   10770:	ad9ff0ef          	jal	10248 <_Z10DMA_configiii>
   10774:	b35ff0ef          	jal	102a8 <_Z15DMA_runTransferv>
   10778:	d3dff0ef          	jal	104b4 <_ZL10waitForDMAv>
   1077c:	fd442603          	lw	a2,-44(s0)
   10780:	fc842583          	lw	a1,-56(s0)
   10784:	fe842503          	lw	a0,-24(s0)
   10788:	ac1ff0ef          	jal	10248 <_Z10DMA_configiii>
   1078c:	b1dff0ef          	jal	102a8 <_Z15DMA_runTransferv>
   10790:	d25ff0ef          	jal	104b4 <_ZL10waitForDMAv>
   10794:	d5dff0ef          	jal	104f0 <_ZL10waitForMMAv>
   10798:	00100613          	li	a2,1
   1079c:	fe442583          	lw	a1,-28(s0)
   107a0:	fc442503          	lw	a0,-60(s0)
   107a4:	aa5ff0ef          	jal	10248 <_Z10DMA_configiii>
   107a8:	b01ff0ef          	jal	102a8 <_Z15DMA_runTransferv>
   107ac:	d09ff0ef          	jal	104b4 <_ZL10waitForDMAv>
   107b0:	fe442583          	lw	a1,-28(s0)
   107b4:	fd842503          	lw	a0,-40(s0)
   107b8:	078000ef          	jal	10830 <_ZN5LayerIfE8activateEi>
   107bc:	fe842703          	lw	a4,-24(s0)
   107c0:	fd442783          	lw	a5,-44(s0)
   107c4:	00f707b3          	add	a5,a4,a5
   107c8:	fef42423          	sw	a5,-24(s0)
   107cc:	fe442783          	lw	a5,-28(s0)
   107d0:	00178793          	addi	a5,a5,1
   107d4:	fef42223          	sw	a5,-28(s0)
   107d8:	fdc42783          	lw	a5,-36(s0)
   107dc:	00178793          	addi	a5,a5,1
   107e0:	fcf42e23          	sw	a5,-36(s0)
   107e4:	fdc42703          	lw	a4,-36(s0)
   107e8:	fd042783          	lw	a5,-48(s0)
   107ec:	f6f74ce3          	blt	a4,a5,10764 <_ZN3mlpIfLi2EE3runEv+0xe8>
   107f0:	fec42703          	lw	a4,-20(s0)
   107f4:	fd442783          	lw	a5,-44(s0)
   107f8:	00f707b3          	add	a5,a4,a5
   107fc:	fef42623          	sw	a5,-20(s0)
   10800:	fe042783          	lw	a5,-32(s0)
   10804:	00178793          	addi	a5,a5,1
   10808:	fef42023          	sw	a5,-32(s0)
   1080c:	fe042703          	lw	a4,-32(s0)
   10810:	00100793          	li	a5,1
   10814:	eae7dce3          	bge	a5,a4,106cc <_ZN3mlpIfLi2EE3runEv+0x50>
   10818:	00000013          	nop
   1081c:	00000013          	nop
   10820:	04c12083          	lw	ra,76(sp)
   10824:	04812403          	lw	s0,72(sp)
   10828:	05010113          	addi	sp,sp,80
   1082c:	00008067          	ret

00010830 <_ZN5LayerIfE8activateEi>:
   10830:	fe010113          	addi	sp,sp,-32
   10834:	00112e23          	sw	ra,28(sp)
   10838:	00812c23          	sw	s0,24(sp)
   1083c:	02010413          	addi	s0,sp,32
   10840:	fea42623          	sw	a0,-20(s0)
   10844:	feb42423          	sw	a1,-24(s0)
   10848:	fec42783          	lw	a5,-20(s0)
   1084c:	0087a703          	lw	a4,8(a5)
   10850:	000157b7          	lui	a5,0x15
   10854:	93478593          	addi	a1,a5,-1740 # 14934 <_write+0x40>
   10858:	00070513          	mv	a0,a4
   1085c:	231020ef          	jal	1328c <strcmp>
   10860:	00050793          	mv	a5,a0
   10864:	00079663          	bnez	a5,10870 <_ZN5LayerIfE8activateEi+0x40>
   10868:	fe842503          	lw	a0,-24(s0)
   1086c:	0f4000ef          	jal	10960 <_Z4ReLUIfEvi>
   10870:	fec42783          	lw	a5,-20(s0)
   10874:	0087a703          	lw	a4,8(a5)
   10878:	000157b7          	lui	a5,0x15
   1087c:	94478593          	addi	a1,a5,-1724 # 14944 <_write+0x50>
   10880:	00070513          	mv	a0,a4
   10884:	209020ef          	jal	1328c <strcmp>
   10888:	00050793          	mv	a5,a0
   1088c:	00079663          	bnez	a5,10898 <_ZN5LayerIfE8activateEi+0x68>
   10890:	fe842503          	lw	a0,-24(s0)
   10894:	130000ef          	jal	109c4 <_Z7sigmoidIfEvi>
   10898:	fec42783          	lw	a5,-20(s0)
   1089c:	0087a703          	lw	a4,8(a5)
   108a0:	000157b7          	lui	a5,0x15
   108a4:	93c78593          	addi	a1,a5,-1732 # 1493c <_write+0x48>
   108a8:	00070513          	mv	a0,a4
   108ac:	1e1020ef          	jal	1328c <strcmp>
   108b0:	00050793          	mv	a5,a0
   108b4:	02078263          	beqz	a5,108d8 <_ZN5LayerIfE8activateEi+0xa8>
   108b8:	fec42783          	lw	a5,-20(s0)
   108bc:	0087a703          	lw	a4,8(a5)
   108c0:	000157b7          	lui	a5,0x15
   108c4:	94c78593          	addi	a1,a5,-1716 # 1494c <_write+0x58>
   108c8:	00070513          	mv	a0,a4
   108cc:	1c1020ef          	jal	1328c <strcmp>
   108d0:	00050793          	mv	a5,a0
   108d4:	00079663          	bnez	a5,108e0 <_ZN5LayerIfE8activateEi+0xb0>
   108d8:	fe842503          	lw	a0,-24(s0)
   108dc:	174000ef          	jal	10a50 <_Z4TanhIfEvi>
   108e0:	fec42783          	lw	a5,-20(s0)
   108e4:	0087a703          	lw	a4,8(a5)
   108e8:	000157b7          	lui	a5,0x15
   108ec:	95478593          	addi	a1,a5,-1708 # 14954 <_write+0x60>
   108f0:	00070513          	mv	a0,a4
   108f4:	199020ef          	jal	1328c <strcmp>
   108f8:	00050793          	mv	a5,a0
   108fc:	00079c63          	bnez	a5,10914 <_ZN5LayerIfE8activateEi+0xe4>
   10900:	000157b7          	lui	a5,0x15
   10904:	9787a783          	lw	a5,-1672(a5) # 14978 <_write+0x84>
   10908:	00078593          	mv	a1,a5
   1090c:	fe842503          	lw	a0,-24(s0)
   10910:	190000ef          	jal	10aa0 <_Z9leakyReLUIfEviT_>
   10914:	fec42783          	lw	a5,-20(s0)
   10918:	0087a783          	lw	a5,8(a5)
   1091c:	0007c783          	lbu	a5,0(a5)
   10920:	02078263          	beqz	a5,10944 <_ZN5LayerIfE8activateEi+0x114>
   10924:	fec42783          	lw	a5,-20(s0)
   10928:	0087a703          	lw	a4,8(a5)
   1092c:	000157b7          	lui	a5,0x15
   10930:	96078593          	addi	a1,a5,-1696 # 14960 <_write+0x6c>
   10934:	00070513          	mv	a0,a4
   10938:	155020ef          	jal	1328c <strcmp>
   1093c:	00050793          	mv	a5,a0
   10940:	00079663          	bnez	a5,1094c <_ZN5LayerIfE8activateEi+0x11c>
   10944:	fe842503          	lw	a0,-24(s0)
   10948:	1cc000ef          	jal	10b14 <_Z6linearIfEvi>
   1094c:	00000013          	nop
   10950:	01c12083          	lw	ra,28(sp)
   10954:	01812403          	lw	s0,24(sp)
   10958:	02010113          	addi	sp,sp,32
   1095c:	00008067          	ret

00010960 <_Z4ReLUIfEvi>:
   10960:	fd010113          	addi	sp,sp,-48
   10964:	02112623          	sw	ra,44(sp)
   10968:	02812423          	sw	s0,40(sp)
   1096c:	03010413          	addi	s0,sp,48
   10970:	fca42e23          	sw	a0,-36(s0)
   10974:	fdc42783          	lw	a5,-36(s0)
   10978:	fef42623          	sw	a5,-20(s0)
   1097c:	fec42783          	lw	a5,-20(s0)
   10980:	0007a783          	lw	a5,0(a5)
   10984:	fef42423          	sw	a5,-24(s0)
   10988:	00000593          	li	a1,0
   1098c:	fe842503          	lw	a0,-24(s0)
   10990:	4f8010ef          	jal	11e88 <__gesf2>
   10994:	00050793          	mv	a5,a0
   10998:	00f05663          	blez	a5,109a4 <_Z4ReLUIfEvi+0x44>
   1099c:	fe842783          	lw	a5,-24(s0)
   109a0:	0080006f          	j	109a8 <_Z4ReLUIfEvi+0x48>
   109a4:	00000793          	li	a5,0
   109a8:	fec42703          	lw	a4,-20(s0)
   109ac:	00f72023          	sw	a5,0(a4)
   109b0:	00000013          	nop
   109b4:	02c12083          	lw	ra,44(sp)
   109b8:	02812403          	lw	s0,40(sp)
   109bc:	03010113          	addi	sp,sp,48
   109c0:	00008067          	ret

000109c4 <_Z7sigmoidIfEvi>:
   109c4:	fd010113          	addi	sp,sp,-48
   109c8:	02112623          	sw	ra,44(sp)
   109cc:	02812423          	sw	s0,40(sp)
   109d0:	03010413          	addi	s0,sp,48
   109d4:	fca42e23          	sw	a0,-36(s0)
   109d8:	fdc42783          	lw	a5,-36(s0)
   109dc:	fef42623          	sw	a5,-20(s0)
   109e0:	fec42783          	lw	a5,-20(s0)
   109e4:	0007a783          	lw	a5,0(a5)
   109e8:	fef42423          	sw	a5,-24(s0)
   109ec:	fe842703          	lw	a4,-24(s0)
   109f0:	800007b7          	lui	a5,0x80000
   109f4:	00f747b3          	xor	a5,a4,a5
   109f8:	00078513          	mv	a0,a5
   109fc:	a51ff0ef          	jal	1044c <_ZSt3expf>
   10a00:	00050713          	mv	a4,a0
   10a04:	000157b7          	lui	a5,0x15
   10a08:	9747a583          	lw	a1,-1676(a5) # 14974 <_write+0x80>
   10a0c:	00070513          	mv	a0,a4
   10a10:	531000ef          	jal	11740 <__addsf3>
   10a14:	00050793          	mv	a5,a0
   10a18:	00078713          	mv	a4,a5
   10a1c:	000157b7          	lui	a5,0x15
   10a20:	00070593          	mv	a1,a4
   10a24:	9747a503          	lw	a0,-1676(a5) # 14974 <_write+0x80>
   10a28:	144010ef          	jal	11b6c <__divsf3>
   10a2c:	00050793          	mv	a5,a0
   10a30:	00078713          	mv	a4,a5
   10a34:	fec42783          	lw	a5,-20(s0)
   10a38:	00e7a023          	sw	a4,0(a5)
   10a3c:	00000013          	nop
   10a40:	02c12083          	lw	ra,44(sp)
   10a44:	02812403          	lw	s0,40(sp)
   10a48:	03010113          	addi	sp,sp,48
   10a4c:	00008067          	ret

00010a50 <_Z4TanhIfEvi>:
   10a50:	fd010113          	addi	sp,sp,-48
   10a54:	02112623          	sw	ra,44(sp)
   10a58:	02812423          	sw	s0,40(sp)
   10a5c:	03010413          	addi	s0,sp,48
   10a60:	fca42e23          	sw	a0,-36(s0)
   10a64:	fdc42783          	lw	a5,-36(s0)
   10a68:	fef42623          	sw	a5,-20(s0)
   10a6c:	fec42783          	lw	a5,-20(s0)
   10a70:	0007a783          	lw	a5,0(a5)
   10a74:	fef42423          	sw	a5,-24(s0)
   10a78:	fe842503          	lw	a0,-24(s0)
   10a7c:	a05ff0ef          	jal	10480 <_ZSt4tanhf>
   10a80:	00050713          	mv	a4,a0
   10a84:	fec42783          	lw	a5,-20(s0)
   10a88:	00e7a023          	sw	a4,0(a5)
   10a8c:	00000013          	nop
   10a90:	02c12083          	lw	ra,44(sp)
   10a94:	02812403          	lw	s0,40(sp)
   10a98:	03010113          	addi	sp,sp,48
   10a9c:	00008067          	ret

00010aa0 <_Z9leakyReLUIfEviT_>:
   10aa0:	fd010113          	addi	sp,sp,-48
   10aa4:	02112623          	sw	ra,44(sp)
   10aa8:	02812423          	sw	s0,40(sp)
   10aac:	03010413          	addi	s0,sp,48
   10ab0:	fca42e23          	sw	a0,-36(s0)
   10ab4:	fcb42c23          	sw	a1,-40(s0)
   10ab8:	fdc42783          	lw	a5,-36(s0)
   10abc:	fef42623          	sw	a5,-20(s0)
   10ac0:	fec42783          	lw	a5,-20(s0)
   10ac4:	0007a783          	lw	a5,0(a5)
   10ac8:	fef42423          	sw	a5,-24(s0)
   10acc:	00000593          	li	a1,0
   10ad0:	fe842503          	lw	a0,-24(s0)
   10ad4:	3b4010ef          	jal	11e88 <__gesf2>
   10ad8:	00050793          	mv	a5,a0
   10adc:	00f05663          	blez	a5,10ae8 <_Z9leakyReLUIfEviT_+0x48>
   10ae0:	fe842783          	lw	a5,-24(s0)
   10ae4:	0140006f          	j	10af8 <_Z9leakyReLUIfEviT_+0x58>
   10ae8:	fe842583          	lw	a1,-24(s0)
   10aec:	fd842503          	lw	a0,-40(s0)
   10af0:	4c8010ef          	jal	11fb8 <__mulsf3>
   10af4:	00050793          	mv	a5,a0
   10af8:	fec42703          	lw	a4,-20(s0)
   10afc:	00f72023          	sw	a5,0(a4)
   10b00:	00000013          	nop
   10b04:	02c12083          	lw	ra,44(sp)
   10b08:	02812403          	lw	s0,40(sp)
   10b0c:	03010113          	addi	sp,sp,48
   10b10:	00008067          	ret

00010b14 <_Z6linearIfEvi>:
   10b14:	fd010113          	addi	sp,sp,-48
   10b18:	02112623          	sw	ra,44(sp)
   10b1c:	02812423          	sw	s0,40(sp)
   10b20:	03010413          	addi	s0,sp,48
   10b24:	fca42e23          	sw	a0,-36(s0)
   10b28:	fdc42783          	lw	a5,-36(s0)
   10b2c:	fef42623          	sw	a5,-20(s0)
   10b30:	fec42783          	lw	a5,-20(s0)
   10b34:	0007a783          	lw	a5,0(a5)
   10b38:	fef42423          	sw	a5,-24(s0)
   10b3c:	fec42783          	lw	a5,-20(s0)
   10b40:	fe842703          	lw	a4,-24(s0)
   10b44:	00e7a023          	sw	a4,0(a5)
   10b48:	00000013          	nop
   10b4c:	02c12083          	lw	ra,44(sp)
   10b50:	02812403          	lw	s0,40(sp)
   10b54:	03010113          	addi	sp,sp,48
   10b58:	00008067          	ret

00010b5c <expf>:
   10b5c:	ff010113          	addi	sp,sp,-16
   10b60:	00812423          	sw	s0,8(sp)
   10b64:	00912223          	sw	s1,4(sp)
   10b68:	00112623          	sw	ra,12(sp)
   10b6c:	00050413          	mv	s0,a0
   10b70:	055000ef          	jal	113c4 <__ieee754_expf>
   10b74:	00050493          	mv	s1,a0
   10b78:	00040513          	mv	a0,s0
   10b7c:	035000ef          	jal	113b0 <finitef>
   10b80:	02050263          	beqz	a0,10ba4 <expf+0x48>
   10b84:	d3c1a583          	lw	a1,-708(gp) # 1554c <__SDATA_BEGIN__+0x4>
   10b88:	00040513          	mv	a0,s0
   10b8c:	2fc010ef          	jal	11e88 <__gesf2>
   10b90:	02a04663          	bgtz	a0,10bbc <expf+0x60>
   10b94:	d401a583          	lw	a1,-704(gp) # 15550 <__SDATA_BEGIN__+0x8>
   10b98:	00040513          	mv	a0,s0
   10b9c:	384010ef          	jal	11f20 <__lesf2>
   10ba0:	04054263          	bltz	a0,10be4 <expf+0x88>
   10ba4:	00c12083          	lw	ra,12(sp)
   10ba8:	00812403          	lw	s0,8(sp)
   10bac:	00048513          	mv	a0,s1
   10bb0:	00412483          	lw	s1,4(sp)
   10bb4:	01010113          	addi	sp,sp,16
   10bb8:	00008067          	ret
   10bbc:	558020ef          	jal	13114 <__errno>
   10bc0:	d381a483          	lw	s1,-712(gp) # 15548 <__SDATA_BEGIN__>
   10bc4:	00c12083          	lw	ra,12(sp)
   10bc8:	00812403          	lw	s0,8(sp)
   10bcc:	02200713          	li	a4,34
   10bd0:	00e52023          	sw	a4,0(a0)
   10bd4:	00048513          	mv	a0,s1
   10bd8:	00412483          	lw	s1,4(sp)
   10bdc:	01010113          	addi	sp,sp,16
   10be0:	00008067          	ret
   10be4:	530020ef          	jal	13114 <__errno>
   10be8:	02200793          	li	a5,34
   10bec:	00f52023          	sw	a5,0(a0)
   10bf0:	00000493          	li	s1,0
   10bf4:	fb1ff06f          	j	10ba4 <expf+0x48>

00010bf8 <tanhf>:
   10bf8:	800006b7          	lui	a3,0x80000
   10bfc:	fe010113          	addi	sp,sp,-32
   10c00:	fff68793          	addi	a5,a3,-1 # 7fffffff <__BSS_END__+0x7ffea6d7>
   10c04:	00112e23          	sw	ra,28(sp)
   10c08:	00a7f7b3          	and	a5,a5,a0
   10c0c:	7f800637          	lui	a2,0x7f800
   10c10:	00050713          	mv	a4,a0
   10c14:	02c7ec63          	bltu	a5,a2,10c4c <tanhf+0x54>
   10c18:	dbc1a503          	lw	a0,-580(gp) # 155cc <one>
   10c1c:	dbc1a783          	lw	a5,-580(gp) # 155cc <one>
   10c20:	00812c23          	sw	s0,24(sp)
   10c24:	00070593          	mv	a1,a4
   10c28:	00078413          	mv	s0,a5
   10c2c:	0c074463          	bltz	a4,10cf4 <tanhf+0xfc>
   10c30:	73d000ef          	jal	11b6c <__divsf3>
   10c34:	00040593          	mv	a1,s0
   10c38:	309000ef          	jal	11740 <__addsf3>
   10c3c:	01812403          	lw	s0,24(sp)
   10c40:	01c12083          	lw	ra,28(sp)
   10c44:	02010113          	addi	sp,sp,32
   10c48:	00008067          	ret
   10c4c:	41b00637          	lui	a2,0x41b00
   10c50:	08c7f463          	bgeu	a5,a2,10cd8 <tanhf+0xe0>
   10c54:	24000637          	lui	a2,0x24000
   10c58:	0ac7ec63          	bltu	a5,a2,10d10 <tanhf+0x118>
   10c5c:	00812c23          	sw	s0,24(sp)
   10c60:	3f800637          	lui	a2,0x3f800
   10c64:	0cc7e463          	bltu	a5,a2,10d2c <tanhf+0x134>
   10c68:	00912a23          	sw	s1,20(sp)
   10c6c:	00a12423          	sw	a0,8(sp)
   10c70:	734000ef          	jal	113a4 <fabsf>
   10c74:	db81a583          	lw	a1,-584(gp) # 155c8 <two>
   10c78:	340010ef          	jal	11fb8 <__mulsf3>
   10c7c:	108000ef          	jal	10d84 <expm1f>
   10c80:	dbc1a783          	lw	a5,-580(gp) # 155cc <one>
   10c84:	00050593          	mv	a1,a0
   10c88:	00078413          	mv	s0,a5
   10c8c:	db81a703          	lw	a4,-584(gp) # 155c8 <two>
   10c90:	db81a503          	lw	a0,-584(gp) # 155c8 <two>
   10c94:	00070493          	mv	s1,a4
   10c98:	2a9000ef          	jal	11740 <__addsf3>
   10c9c:	00050593          	mv	a1,a0
   10ca0:	00048513          	mv	a0,s1
   10ca4:	6c9000ef          	jal	11b6c <__divsf3>
   10ca8:	00050593          	mv	a1,a0
   10cac:	00040513          	mv	a0,s0
   10cb0:	624010ef          	jal	122d4 <__subsf3>
   10cb4:	00812703          	lw	a4,8(sp)
   10cb8:	01812403          	lw	s0,24(sp)
   10cbc:	01412483          	lw	s1,20(sp)
   10cc0:	f80750e3          	bgez	a4,10c40 <tanhf+0x48>
   10cc4:	01c12083          	lw	ra,28(sp)
   10cc8:	800007b7          	lui	a5,0x80000
   10ccc:	00a7c533          	xor	a0,a5,a0
   10cd0:	02010113          	addi	sp,sp,32
   10cd4:	00008067          	ret
   10cd8:	00a12423          	sw	a0,8(sp)
   10cdc:	dbc1a503          	lw	a0,-580(gp) # 155cc <one>
   10ce0:	db41a583          	lw	a1,-588(gp) # 155c4 <tiny>
   10ce4:	5f0010ef          	jal	122d4 <__subsf3>
   10ce8:	00812703          	lw	a4,8(sp)
   10cec:	f4075ae3          	bgez	a4,10c40 <tanhf+0x48>
   10cf0:	fd5ff06f          	j	10cc4 <tanhf+0xcc>
   10cf4:	679000ef          	jal	11b6c <__divsf3>
   10cf8:	00040593          	mv	a1,s0
   10cfc:	5d8010ef          	jal	122d4 <__subsf3>
   10d00:	01c12083          	lw	ra,28(sp)
   10d04:	01812403          	lw	s0,24(sp)
   10d08:	02010113          	addi	sp,sp,32
   10d0c:	00008067          	ret
   10d10:	dbc1a503          	lw	a0,-580(gp) # 155cc <one>
   10d14:	00070593          	mv	a1,a4
   10d18:	00e12423          	sw	a4,8(sp)
   10d1c:	225000ef          	jal	11740 <__addsf3>
   10d20:	00812583          	lw	a1,8(sp)
   10d24:	294010ef          	jal	11fb8 <__mulsf3>
   10d28:	f19ff06f          	j	10c40 <tanhf+0x48>
   10d2c:	db81a603          	lw	a2,-584(gp) # 155c8 <two>
   10d30:	00a12623          	sw	a0,12(sp)
   10d34:	00c12423          	sw	a2,8(sp)
   10d38:	66c000ef          	jal	113a4 <fabsf>
   10d3c:	00812603          	lw	a2,8(sp)
   10d40:	800006b7          	lui	a3,0x80000
   10d44:	00050593          	mv	a1,a0
   10d48:	00c6c533          	xor	a0,a3,a2
   10d4c:	26c010ef          	jal	11fb8 <__mulsf3>
   10d50:	034000ef          	jal	10d84 <expm1f>
   10d54:	00050593          	mv	a1,a0
   10d58:	db81a503          	lw	a0,-584(gp) # 155c8 <two>
   10d5c:	800006b7          	lui	a3,0x80000
   10d60:	00b6c433          	xor	s0,a3,a1
   10d64:	1dd000ef          	jal	11740 <__addsf3>
   10d68:	00050593          	mv	a1,a0
   10d6c:	00040513          	mv	a0,s0
   10d70:	5fd000ef          	jal	11b6c <__divsf3>
   10d74:	00c12703          	lw	a4,12(sp)
   10d78:	01812403          	lw	s0,24(sp)
   10d7c:	ec0752e3          	bgez	a4,10c40 <tanhf+0x48>
   10d80:	f45ff06f          	j	10cc4 <tanhf+0xcc>

00010d84 <expm1f>:
   10d84:	80000737          	lui	a4,0x80000
   10d88:	fd010113          	addi	sp,sp,-48
   10d8c:	fff70793          	addi	a5,a4,-1 # 7fffffff <__BSS_END__+0x7ffea6d7>
   10d90:	4195c6b7          	lui	a3,0x4195c
   10d94:	02812423          	sw	s0,40(sp)
   10d98:	02912223          	sw	s1,36(sp)
   10d9c:	02112623          	sw	ra,44(sp)
   10da0:	03212023          	sw	s2,32(sp)
   10da4:	01512a23          	sw	s5,20(sp)
   10da8:	00a7f7b3          	and	a5,a5,a0
   10dac:	84368693          	addi	a3,a3,-1981 # 4195b843 <__BSS_END__+0x41945f1b>
   10db0:	00050413          	mv	s0,a0
   10db4:	00a774b3          	and	s1,a4,a0
   10db8:	0af6f863          	bgeu	a3,a5,10e68 <expm1f+0xe4>
   10dbc:	7f8006b7          	lui	a3,0x7f800
   10dc0:	26f6e663          	bltu	a3,a5,1102c <expm1f+0x2a8>
   10dc4:	3ed78063          	beq	a5,a3,111a4 <expm1f+0x420>
   10dc8:	28049463          	bnez	s1,11050 <expm1f+0x2cc>
   10dcc:	42b176b7          	lui	a3,0x42b17
   10dd0:	21768693          	addi	a3,a3,535 # 42b17217 <__BSS_END__+0x42b018ef>
   10dd4:	44f6e263          	bltu	a3,a5,11218 <expm1f+0x494>
   10dd8:	26049c63          	bnez	s1,11050 <expm1f+0x2cc>
   10ddc:	d601a583          	lw	a1,-672(gp) # 15570 <__SDATA_BEGIN__+0x28>
   10de0:	01312e23          	sw	s3,28(sp)
   10de4:	01412c23          	sw	s4,24(sp)
   10de8:	01612823          	sw	s6,16(sp)
   10dec:	1cc010ef          	jal	11fb8 <__mulsf3>
   10df0:	00050593          	mv	a1,a0
   10df4:	d441a503          	lw	a0,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   10df8:	00078a93          	mv	s5,a5
   10dfc:	145000ef          	jal	11740 <__addsf3>
   10e00:	15d010ef          	jal	1275c <__fixsfsi>
   10e04:	00050913          	mv	s2,a0
   10e08:	1c5010ef          	jal	127cc <__floatsisf>
   10e0c:	d5c1a583          	lw	a1,-676(gp) # 1556c <__SDATA_BEGIN__+0x24>
   10e10:	00050993          	mv	s3,a0
   10e14:	1a4010ef          	jal	11fb8 <__mulsf3>
   10e18:	00050593          	mv	a1,a0
   10e1c:	00040513          	mv	a0,s0
   10e20:	4b4010ef          	jal	122d4 <__subsf3>
   10e24:	d501a583          	lw	a1,-688(gp) # 15560 <__SDATA_BEGIN__+0x18>
   10e28:	00050493          	mv	s1,a0
   10e2c:	00098513          	mv	a0,s3
   10e30:	188010ef          	jal	11fb8 <__mulsf3>
   10e34:	00050793          	mv	a5,a0
   10e38:	00078593          	mv	a1,a5
   10e3c:	00048513          	mv	a0,s1
   10e40:	00f12623          	sw	a5,12(sp)
   10e44:	490010ef          	jal	122d4 <__subsf3>
   10e48:	00050413          	mv	s0,a0
   10e4c:	00040593          	mv	a1,s0
   10e50:	00048513          	mv	a0,s1
   10e54:	480010ef          	jal	122d4 <__subsf3>
   10e58:	00c12583          	lw	a1,12(sp)
   10e5c:	478010ef          	jal	122d4 <__subsf3>
   10e60:	00050b13          	mv	s6,a0
   10e64:	0280006f          	j	10e8c <expm1f+0x108>
   10e68:	3eb176b7          	lui	a3,0x3eb17
   10e6c:	21868693          	addi	a3,a3,536 # 3eb17218 <__BSS_END__+0x3eb018f0>
   10e70:	18f6e463          	bltu	a3,a5,10ff8 <expm1f+0x274>
   10e74:	33000737          	lui	a4,0x33000
   10e78:	2ae7ea63          	bltu	a5,a4,1112c <expm1f+0x3a8>
   10e7c:	01312e23          	sw	s3,28(sp)
   10e80:	01412c23          	sw	s4,24(sp)
   10e84:	01612823          	sw	s6,16(sp)
   10e88:	00000913          	li	s2,0
   10e8c:	d441a583          	lw	a1,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   10e90:	00040513          	mv	a0,s0
   10e94:	124010ef          	jal	11fb8 <__mulsf3>
   10e98:	00050593          	mv	a1,a0
   10e9c:	00050a13          	mv	s4,a0
   10ea0:	00040513          	mv	a0,s0
   10ea4:	114010ef          	jal	11fb8 <__mulsf3>
   10ea8:	d681a583          	lw	a1,-664(gp) # 15578 <__SDATA_BEGIN__+0x30>
   10eac:	00050493          	mv	s1,a0
   10eb0:	108010ef          	jal	11fb8 <__mulsf3>
   10eb4:	d6c1a583          	lw	a1,-660(gp) # 1557c <__SDATA_BEGIN__+0x34>
   10eb8:	089000ef          	jal	11740 <__addsf3>
   10ebc:	00048593          	mv	a1,s1
   10ec0:	0f8010ef          	jal	11fb8 <__mulsf3>
   10ec4:	d701a583          	lw	a1,-656(gp) # 15580 <__SDATA_BEGIN__+0x38>
   10ec8:	40c010ef          	jal	122d4 <__subsf3>
   10ecc:	00048593          	mv	a1,s1
   10ed0:	0e8010ef          	jal	11fb8 <__mulsf3>
   10ed4:	d741a583          	lw	a1,-652(gp) # 15584 <__SDATA_BEGIN__+0x3c>
   10ed8:	069000ef          	jal	11740 <__addsf3>
   10edc:	00048593          	mv	a1,s1
   10ee0:	0d8010ef          	jal	11fb8 <__mulsf3>
   10ee4:	d781a583          	lw	a1,-648(gp) # 15588 <__SDATA_BEGIN__+0x40>
   10ee8:	3ec010ef          	jal	122d4 <__subsf3>
   10eec:	00048593          	mv	a1,s1
   10ef0:	0c8010ef          	jal	11fb8 <__mulsf3>
   10ef4:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   10ef8:	049000ef          	jal	11740 <__addsf3>
   10efc:	00050993          	mv	s3,a0
   10f00:	00050593          	mv	a1,a0
   10f04:	000a0513          	mv	a0,s4
   10f08:	0b0010ef          	jal	11fb8 <__mulsf3>
   10f0c:	00050593          	mv	a1,a0
   10f10:	d801a503          	lw	a0,-640(gp) # 15590 <__SDATA_BEGIN__+0x48>
   10f14:	3c0010ef          	jal	122d4 <__subsf3>
   10f18:	00050593          	mv	a1,a0
   10f1c:	00a12623          	sw	a0,12(sp)
   10f20:	00098513          	mv	a0,s3
   10f24:	3b0010ef          	jal	122d4 <__subsf3>
   10f28:	00c12583          	lw	a1,12(sp)
   10f2c:	00050993          	mv	s3,a0
   10f30:	00040513          	mv	a0,s0
   10f34:	084010ef          	jal	11fb8 <__mulsf3>
   10f38:	00050593          	mv	a1,a0
   10f3c:	d841a503          	lw	a0,-636(gp) # 15594 <__SDATA_BEGIN__+0x4c>
   10f40:	394010ef          	jal	122d4 <__subsf3>
   10f44:	00050593          	mv	a1,a0
   10f48:	00098513          	mv	a0,s3
   10f4c:	421000ef          	jal	11b6c <__divsf3>
   10f50:	00048593          	mv	a1,s1
   10f54:	064010ef          	jal	11fb8 <__mulsf3>
   10f58:	18090663          	beqz	s2,110e4 <expm1f+0x360>
   10f5c:	000b0593          	mv	a1,s6
   10f60:	374010ef          	jal	122d4 <__subsf3>
   10f64:	00040593          	mv	a1,s0
   10f68:	050010ef          	jal	11fb8 <__mulsf3>
   10f6c:	000b0593          	mv	a1,s6
   10f70:	364010ef          	jal	122d4 <__subsf3>
   10f74:	00048593          	mv	a1,s1
   10f78:	35c010ef          	jal	122d4 <__subsf3>
   10f7c:	fff00793          	li	a5,-1
   10f80:	00050493          	mv	s1,a0
   10f84:	1ef90a63          	beq	s2,a5,11178 <expm1f+0x3f4>
   10f88:	00100793          	li	a5,1
   10f8c:	10f90c63          	beq	s2,a5,110a4 <expm1f+0x320>
   10f90:	00190793          	addi	a5,s2,1
   10f94:	03900713          	li	a4,57
   10f98:	01791493          	slli	s1,s2,0x17
   10f9c:	20f76a63          	bltu	a4,a5,111b0 <expm1f+0x42c>
   10fa0:	01600793          	li	a5,22
   10fa4:	2327ce63          	blt	a5,s2,111e0 <expm1f+0x45c>
   10fa8:	010007b7          	lui	a5,0x1000
   10fac:	00040593          	mv	a1,s0
   10fb0:	4127d7b3          	sra	a5,a5,s2
   10fb4:	3f800437          	lui	s0,0x3f800
   10fb8:	40f40433          	sub	s0,s0,a5
   10fbc:	318010ef          	jal	122d4 <__subsf3>
   10fc0:	00050593          	mv	a1,a0
   10fc4:	00040513          	mv	a0,s0
   10fc8:	30c010ef          	jal	122d4 <__subsf3>
   10fcc:	01c12983          	lw	s3,28(sp)
   10fd0:	01812a03          	lw	s4,24(sp)
   10fd4:	01012b03          	lw	s6,16(sp)
   10fd8:	00a48533          	add	a0,s1,a0
   10fdc:	02c12083          	lw	ra,44(sp)
   10fe0:	02812403          	lw	s0,40(sp)
   10fe4:	02412483          	lw	s1,36(sp)
   10fe8:	02012903          	lw	s2,32(sp)
   10fec:	01412a83          	lw	s5,20(sp)
   10ff0:	03010113          	addi	sp,sp,48
   10ff4:	00008067          	ret
   10ff8:	3f8516b7          	lui	a3,0x3f851
   10ffc:	01312e23          	sw	s3,28(sp)
   11000:	01412c23          	sw	s4,24(sp)
   11004:	01612823          	sw	s6,16(sp)
   11008:	59168693          	addi	a3,a3,1425 # 3f851591 <__BSS_END__+0x3f83bc69>
   1100c:	08f6e063          	bltu	a3,a5,1108c <expm1f+0x308>
   11010:	d5c1a583          	lw	a1,-676(gp) # 1556c <__SDATA_BEGIN__+0x24>
   11014:	14048863          	beqz	s1,11164 <expm1f+0x3e0>
   11018:	728000ef          	jal	11740 <__addsf3>
   1101c:	d4c1a783          	lw	a5,-692(gp) # 1555c <__SDATA_BEGIN__+0x14>
   11020:	00050493          	mv	s1,a0
   11024:	fff00913          	li	s2,-1
   11028:	e11ff06f          	j	10e38 <expm1f+0xb4>
   1102c:	00050593          	mv	a1,a0
   11030:	710000ef          	jal	11740 <__addsf3>
   11034:	02c12083          	lw	ra,44(sp)
   11038:	02812403          	lw	s0,40(sp)
   1103c:	02412483          	lw	s1,36(sp)
   11040:	02012903          	lw	s2,32(sp)
   11044:	01412a83          	lw	s5,20(sp)
   11048:	03010113          	addi	sp,sp,48
   1104c:	00008067          	ret
   11050:	d581a583          	lw	a1,-680(gp) # 15568 <__SDATA_BEGIN__+0x20>
   11054:	00040513          	mv	a0,s0
   11058:	6e8000ef          	jal	11740 <__addsf3>
   1105c:	00000593          	li	a1,0
   11060:	6c1000ef          	jal	11f20 <__lesf2>
   11064:	14054263          	bltz	a0,111a8 <expm1f+0x424>
   11068:	d601a583          	lw	a1,-672(gp) # 15570 <__SDATA_BEGIN__+0x28>
   1106c:	00040513          	mv	a0,s0
   11070:	01312e23          	sw	s3,28(sp)
   11074:	01412c23          	sw	s4,24(sp)
   11078:	01612823          	sw	s6,16(sp)
   1107c:	73d000ef          	jal	11fb8 <__mulsf3>
   11080:	00050593          	mv	a1,a0
   11084:	d481a503          	lw	a0,-696(gp) # 15558 <__SDATA_BEGIN__+0x10>
   11088:	d75ff06f          	j	10dfc <expm1f+0x78>
   1108c:	d601a583          	lw	a1,-672(gp) # 15570 <__SDATA_BEGIN__+0x28>
   11090:	729000ef          	jal	11fb8 <__mulsf3>
   11094:	00050593          	mv	a1,a0
   11098:	1c048663          	beqz	s1,11264 <expm1f+0x4e0>
   1109c:	d481a503          	lw	a0,-696(gp) # 15558 <__SDATA_BEGIN__+0x10>
   110a0:	d5dff06f          	j	10dfc <expm1f+0x78>
   110a4:	d881a583          	lw	a1,-632(gp) # 15598 <__SDATA_BEGIN__+0x50>
   110a8:	00040513          	mv	a0,s0
   110ac:	675000ef          	jal	11f20 <__lesf2>
   110b0:	18055463          	bgez	a0,11238 <expm1f+0x4b4>
   110b4:	d441a583          	lw	a1,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   110b8:	00040513          	mv	a0,s0
   110bc:	684000ef          	jal	11740 <__addsf3>
   110c0:	00050593          	mv	a1,a0
   110c4:	00048513          	mv	a0,s1
   110c8:	20c010ef          	jal	122d4 <__subsf3>
   110cc:	d8c1a583          	lw	a1,-628(gp) # 1559c <__SDATA_BEGIN__+0x54>
   110d0:	6e9000ef          	jal	11fb8 <__mulsf3>
   110d4:	01c12983          	lw	s3,28(sp)
   110d8:	01812a03          	lw	s4,24(sp)
   110dc:	01012b03          	lw	s6,16(sp)
   110e0:	efdff06f          	j	10fdc <expm1f+0x258>
   110e4:	00050593          	mv	a1,a0
   110e8:	00040513          	mv	a0,s0
   110ec:	6cd000ef          	jal	11fb8 <__mulsf3>
   110f0:	00048593          	mv	a1,s1
   110f4:	1e0010ef          	jal	122d4 <__subsf3>
   110f8:	00050593          	mv	a1,a0
   110fc:	00040513          	mv	a0,s0
   11100:	1d4010ef          	jal	122d4 <__subsf3>
   11104:	02c12083          	lw	ra,44(sp)
   11108:	02812403          	lw	s0,40(sp)
   1110c:	01c12983          	lw	s3,28(sp)
   11110:	01812a03          	lw	s4,24(sp)
   11114:	01012b03          	lw	s6,16(sp)
   11118:	02412483          	lw	s1,36(sp)
   1111c:	02012903          	lw	s2,32(sp)
   11120:	01412a83          	lw	s5,20(sp)
   11124:	03010113          	addi	sp,sp,48
   11128:	00008067          	ret
   1112c:	d641a583          	lw	a1,-668(gp) # 15574 <__SDATA_BEGIN__+0x2c>
   11130:	610000ef          	jal	11740 <__addsf3>
   11134:	00050593          	mv	a1,a0
   11138:	19c010ef          	jal	122d4 <__subsf3>
   1113c:	00050593          	mv	a1,a0
   11140:	00040513          	mv	a0,s0
   11144:	190010ef          	jal	122d4 <__subsf3>
   11148:	02c12083          	lw	ra,44(sp)
   1114c:	02812403          	lw	s0,40(sp)
   11150:	02412483          	lw	s1,36(sp)
   11154:	02012903          	lw	s2,32(sp)
   11158:	01412a83          	lw	s5,20(sp)
   1115c:	03010113          	addi	sp,sp,48
   11160:	00008067          	ret
   11164:	170010ef          	jal	122d4 <__subsf3>
   11168:	d501a783          	lw	a5,-688(gp) # 15560 <__SDATA_BEGIN__+0x18>
   1116c:	00050493          	mv	s1,a0
   11170:	00100913          	li	s2,1
   11174:	cc5ff06f          	j	10e38 <expm1f+0xb4>
   11178:	00050593          	mv	a1,a0
   1117c:	00040513          	mv	a0,s0
   11180:	154010ef          	jal	122d4 <__subsf3>
   11184:	d441a583          	lw	a1,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   11188:	631000ef          	jal	11fb8 <__mulsf3>
   1118c:	d441a583          	lw	a1,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   11190:	144010ef          	jal	122d4 <__subsf3>
   11194:	01c12983          	lw	s3,28(sp)
   11198:	01812a03          	lw	s4,24(sp)
   1119c:	01012b03          	lw	s6,16(sp)
   111a0:	e3dff06f          	j	10fdc <expm1f+0x258>
   111a4:	e2048ce3          	beqz	s1,10fdc <expm1f+0x258>
   111a8:	d541a503          	lw	a0,-684(gp) # 15564 <__SDATA_BEGIN__+0x1c>
   111ac:	e31ff06f          	j	10fdc <expm1f+0x258>
   111b0:	00040593          	mv	a1,s0
   111b4:	120010ef          	jal	122d4 <__subsf3>
   111b8:	00050593          	mv	a1,a0
   111bc:	d7c1a503          	lw	a0,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   111c0:	114010ef          	jal	122d4 <__subsf3>
   111c4:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   111c8:	00a48533          	add	a0,s1,a0
   111cc:	108010ef          	jal	122d4 <__subsf3>
   111d0:	01c12983          	lw	s3,28(sp)
   111d4:	01812a03          	lw	s4,24(sp)
   111d8:	01012b03          	lw	s6,16(sp)
   111dc:	e01ff06f          	j	10fdc <expm1f+0x258>
   111e0:	07f00593          	li	a1,127
   111e4:	412585b3          	sub	a1,a1,s2
   111e8:	01759593          	slli	a1,a1,0x17
   111ec:	554000ef          	jal	11740 <__addsf3>
   111f0:	00050593          	mv	a1,a0
   111f4:	00040513          	mv	a0,s0
   111f8:	0dc010ef          	jal	122d4 <__subsf3>
   111fc:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   11200:	540000ef          	jal	11740 <__addsf3>
   11204:	00a48533          	add	a0,s1,a0
   11208:	01c12983          	lw	s3,28(sp)
   1120c:	01812a03          	lw	s4,24(sp)
   11210:	01012b03          	lw	s6,16(sp)
   11214:	dc9ff06f          	j	10fdc <expm1f+0x258>
   11218:	02812403          	lw	s0,40(sp)
   1121c:	02c12083          	lw	ra,44(sp)
   11220:	02412483          	lw	s1,36(sp)
   11224:	02012903          	lw	s2,32(sp)
   11228:	01412a83          	lw	s5,20(sp)
   1122c:	00000513          	li	a0,0
   11230:	03010113          	addi	sp,sp,48
   11234:	0b80006f          	j	112ec <__math_oflowf>
   11238:	00048593          	mv	a1,s1
   1123c:	00040513          	mv	a0,s0
   11240:	094010ef          	jal	122d4 <__subsf3>
   11244:	00050593          	mv	a1,a0
   11248:	4f8000ef          	jal	11740 <__addsf3>
   1124c:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   11250:	4f0000ef          	jal	11740 <__addsf3>
   11254:	01c12983          	lw	s3,28(sp)
   11258:	01812a03          	lw	s4,24(sp)
   1125c:	01012b03          	lw	s6,16(sp)
   11260:	d7dff06f          	j	10fdc <expm1f+0x258>
   11264:	d441a503          	lw	a0,-700(gp) # 15554 <__SDATA_BEGIN__+0xc>
   11268:	00078a93          	mv	s5,a5
   1126c:	b91ff06f          	j	10dfc <expm1f+0x78>

00011270 <with_errnof>:
   11270:	fe010113          	addi	sp,sp,-32
   11274:	00812c23          	sw	s0,24(sp)
   11278:	00112e23          	sw	ra,28(sp)
   1127c:	00050413          	mv	s0,a0
   11280:	00b12623          	sw	a1,12(sp)
   11284:	691010ef          	jal	13114 <__errno>
   11288:	00c12583          	lw	a1,12(sp)
   1128c:	01c12083          	lw	ra,28(sp)
   11290:	00b52023          	sw	a1,0(a0)
   11294:	00040513          	mv	a0,s0
   11298:	01812403          	lw	s0,24(sp)
   1129c:	02010113          	addi	sp,sp,32
   112a0:	00008067          	ret

000112a4 <xflowf>:
   112a4:	ff010113          	addi	sp,sp,-16
   112a8:	00112623          	sw	ra,12(sp)
   112ac:	02050063          	beqz	a0,112cc <xflowf+0x28>
   112b0:	80000537          	lui	a0,0x80000
   112b4:	00b54533          	xor	a0,a0,a1
   112b8:	501000ef          	jal	11fb8 <__mulsf3>
   112bc:	00c12083          	lw	ra,12(sp)
   112c0:	02200593          	li	a1,34
   112c4:	01010113          	addi	sp,sp,16
   112c8:	fa9ff06f          	j	11270 <with_errnof>
   112cc:	00058513          	mv	a0,a1
   112d0:	4e9000ef          	jal	11fb8 <__mulsf3>
   112d4:	00c12083          	lw	ra,12(sp)
   112d8:	02200593          	li	a1,34
   112dc:	01010113          	addi	sp,sp,16
   112e0:	f91ff06f          	j	11270 <with_errnof>

000112e4 <__math_uflowf>:
   112e4:	d901a583          	lw	a1,-624(gp) # 155a0 <__SDATA_BEGIN__+0x58>
   112e8:	fbdff06f          	j	112a4 <xflowf>

000112ec <__math_oflowf>:
   112ec:	d941a583          	lw	a1,-620(gp) # 155a4 <__SDATA_BEGIN__+0x5c>
   112f0:	fb5ff06f          	j	112a4 <xflowf>

000112f4 <__math_divzerof>:
   112f4:	ff010113          	addi	sp,sp,-16
   112f8:	00112623          	sw	ra,12(sp)
   112fc:	02050063          	beqz	a0,1131c <__math_divzerof+0x28>
   11300:	d541a503          	lw	a0,-684(gp) # 15564 <__SDATA_BEGIN__+0x1c>
   11304:	00000593          	li	a1,0
   11308:	065000ef          	jal	11b6c <__divsf3>
   1130c:	00c12083          	lw	ra,12(sp)
   11310:	02200593          	li	a1,34
   11314:	01010113          	addi	sp,sp,16
   11318:	f59ff06f          	j	11270 <with_errnof>
   1131c:	d7c1a503          	lw	a0,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   11320:	00000593          	li	a1,0
   11324:	049000ef          	jal	11b6c <__divsf3>
   11328:	00c12083          	lw	ra,12(sp)
   1132c:	02200593          	li	a1,34
   11330:	01010113          	addi	sp,sp,16
   11334:	f3dff06f          	j	11270 <with_errnof>

00011338 <__math_invalidf>:
   11338:	ff010113          	addi	sp,sp,-16
   1133c:	00050593          	mv	a1,a0
   11340:	00112623          	sw	ra,12(sp)
   11344:	00812423          	sw	s0,8(sp)
   11348:	00912223          	sw	s1,4(sp)
   1134c:	00050413          	mv	s0,a0
   11350:	785000ef          	jal	122d4 <__subsf3>
   11354:	00050593          	mv	a1,a0
   11358:	015000ef          	jal	11b6c <__divsf3>
   1135c:	00050493          	mv	s1,a0
   11360:	00040593          	mv	a1,s0
   11364:	00040513          	mv	a0,s0
   11368:	3b0010ef          	jal	12718 <__unordsf2>
   1136c:	02051063          	bnez	a0,1138c <__math_invalidf+0x54>
   11370:	00812403          	lw	s0,8(sp)
   11374:	00c12083          	lw	ra,12(sp)
   11378:	00048513          	mv	a0,s1
   1137c:	00412483          	lw	s1,4(sp)
   11380:	02100593          	li	a1,33
   11384:	01010113          	addi	sp,sp,16
   11388:	ee9ff06f          	j	11270 <with_errnof>
   1138c:	00c12083          	lw	ra,12(sp)
   11390:	00812403          	lw	s0,8(sp)
   11394:	00048513          	mv	a0,s1
   11398:	00412483          	lw	s1,4(sp)
   1139c:	01010113          	addi	sp,sp,16
   113a0:	00008067          	ret

000113a4 <fabsf>:
   113a4:	00151513          	slli	a0,a0,0x1
   113a8:	00155513          	srli	a0,a0,0x1
   113ac:	00008067          	ret

000113b0 <finitef>:
   113b0:	00151513          	slli	a0,a0,0x1
   113b4:	7f8007b7          	lui	a5,0x7f800
   113b8:	00155513          	srli	a0,a0,0x1
   113bc:	00f53533          	sltu	a0,a0,a5
   113c0:	00008067          	ret

000113c4 <__ieee754_expf>:
   113c4:	fd010113          	addi	sp,sp,-48
   113c8:	00151793          	slli	a5,a0,0x1
   113cc:	02812423          	sw	s0,40(sp)
   113d0:	02112623          	sw	ra,44(sp)
   113d4:	0017d793          	srli	a5,a5,0x1
   113d8:	7f800737          	lui	a4,0x7f800
   113dc:	00050413          	mv	s0,a0
   113e0:	16f76e63          	bltu	a4,a5,1155c <__ieee754_expf+0x198>
   113e4:	01f55693          	srli	a3,a0,0x1f
   113e8:	26e78e63          	beq	a5,a4,11664 <__ieee754_expf+0x2a0>
   113ec:	42b17737          	lui	a4,0x42b17
   113f0:	21770713          	addi	a4,a4,535 # 42b17217 <__BSS_END__+0x42b018ef>
   113f4:	24a74463          	blt	a4,a0,1163c <__ieee754_expf+0x278>
   113f8:	00068863          	beqz	a3,11408 <__ieee754_expf+0x44>
   113fc:	42cff737          	lui	a4,0x42cff
   11400:	1b570713          	addi	a4,a4,437 # 42cff1b5 <__BSS_END__+0x42ce988d>
   11404:	24f76663          	bltu	a4,a5,11650 <__ieee754_expf+0x28c>
   11408:	3eb17737          	lui	a4,0x3eb17
   1140c:	02912223          	sw	s1,36(sp)
   11410:	03212023          	sw	s2,32(sp)
   11414:	21870713          	addi	a4,a4,536 # 3eb17218 <__BSS_END__+0x3eb018f0>
   11418:	14f77e63          	bgeu	a4,a5,11574 <__ieee754_expf+0x1b0>
   1141c:	3f851737          	lui	a4,0x3f851
   11420:	01312e23          	sw	s3,28(sp)
   11424:	01412c23          	sw	s4,24(sp)
   11428:	59170713          	addi	a4,a4,1425 # 3f851591 <__BSS_END__+0x3f83bc69>
   1142c:	2af76263          	bltu	a4,a5,116d0 <__ieee754_expf+0x30c>
   11430:	00269713          	slli	a4,a3,0x2
   11434:	dc818793          	addi	a5,gp,-568 # 155d8 <ln2HI>
   11438:	00e787b3          	add	a5,a5,a4
   1143c:	0007a583          	lw	a1,0(a5) # 7f800000 <__BSS_END__+0x7f7ea6d8>
   11440:	00040513          	mv	a0,s0
   11444:	00d12623          	sw	a3,12(sp)
   11448:	00e12423          	sw	a4,8(sp)
   1144c:	689000ef          	jal	122d4 <__subsf3>
   11450:	00812703          	lw	a4,8(sp)
   11454:	dc018793          	addi	a5,gp,-576 # 155d0 <ln2LO>
   11458:	00c12683          	lw	a3,12(sp)
   1145c:	00e787b3          	add	a5,a5,a4
   11460:	0007a783          	lw	a5,0(a5)
   11464:	0016c713          	xori	a4,a3,1
   11468:	00050993          	mv	s3,a0
   1146c:	00078a13          	mv	s4,a5
   11470:	40d70933          	sub	s2,a4,a3
   11474:	000a0593          	mv	a1,s4
   11478:	00098513          	mv	a0,s3
   1147c:	659000ef          	jal	122d4 <__subsf3>
   11480:	00050593          	mv	a1,a0
   11484:	00050413          	mv	s0,a0
   11488:	331000ef          	jal	11fb8 <__mulsf3>
   1148c:	d981a583          	lw	a1,-616(gp) # 155a8 <__SDATA_BEGIN__+0x60>
   11490:	00050493          	mv	s1,a0
   11494:	325000ef          	jal	11fb8 <__mulsf3>
   11498:	d9c1a583          	lw	a1,-612(gp) # 155ac <__SDATA_BEGIN__+0x64>
   1149c:	639000ef          	jal	122d4 <__subsf3>
   114a0:	00048593          	mv	a1,s1
   114a4:	315000ef          	jal	11fb8 <__mulsf3>
   114a8:	da01a583          	lw	a1,-608(gp) # 155b0 <__SDATA_BEGIN__+0x68>
   114ac:	294000ef          	jal	11740 <__addsf3>
   114b0:	00048593          	mv	a1,s1
   114b4:	305000ef          	jal	11fb8 <__mulsf3>
   114b8:	da41a583          	lw	a1,-604(gp) # 155b4 <__SDATA_BEGIN__+0x6c>
   114bc:	619000ef          	jal	122d4 <__subsf3>
   114c0:	00048593          	mv	a1,s1
   114c4:	2f5000ef          	jal	11fb8 <__mulsf3>
   114c8:	da81a583          	lw	a1,-600(gp) # 155b8 <__SDATA_BEGIN__+0x70>
   114cc:	274000ef          	jal	11740 <__addsf3>
   114d0:	00048593          	mv	a1,s1
   114d4:	2e5000ef          	jal	11fb8 <__mulsf3>
   114d8:	00050593          	mv	a1,a0
   114dc:	00040513          	mv	a0,s0
   114e0:	5f5000ef          	jal	122d4 <__subsf3>
   114e4:	00050593          	mv	a1,a0
   114e8:	00a12423          	sw	a0,8(sp)
   114ec:	00040513          	mv	a0,s0
   114f0:	2c9000ef          	jal	11fb8 <__mulsf3>
   114f4:	00812783          	lw	a5,8(sp)
   114f8:	00050493          	mv	s1,a0
   114fc:	22090c63          	beqz	s2,11734 <__ieee754_expf+0x370>
   11500:	dac1a503          	lw	a0,-596(gp) # 155bc <__SDATA_BEGIN__+0x74>
   11504:	00078593          	mv	a1,a5
   11508:	5cd000ef          	jal	122d4 <__subsf3>
   1150c:	00050593          	mv	a1,a0
   11510:	00048513          	mv	a0,s1
   11514:	658000ef          	jal	11b6c <__divsf3>
   11518:	00050593          	mv	a1,a0
   1151c:	000a0513          	mv	a0,s4
   11520:	5b5000ef          	jal	122d4 <__subsf3>
   11524:	00098593          	mv	a1,s3
   11528:	5ad000ef          	jal	122d4 <__subsf3>
   1152c:	00050593          	mv	a1,a0
   11530:	d7c1a503          	lw	a0,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   11534:	5a1000ef          	jal	122d4 <__subsf3>
   11538:	f8300793          	li	a5,-125
   1153c:	12f94c63          	blt	s2,a5,11674 <__ieee754_expf+0x2b0>
   11540:	01791793          	slli	a5,s2,0x17
   11544:	02412483          	lw	s1,36(sp)
   11548:	02012903          	lw	s2,32(sp)
   1154c:	01c12983          	lw	s3,28(sp)
   11550:	01812a03          	lw	s4,24(sp)
   11554:	00a78533          	add	a0,a5,a0
   11558:	00c0006f          	j	11564 <__ieee754_expf+0x1a0>
   1155c:	00050593          	mv	a1,a0
   11560:	1e0000ef          	jal	11740 <__addsf3>
   11564:	02c12083          	lw	ra,44(sp)
   11568:	02812403          	lw	s0,40(sp)
   1156c:	03010113          	addi	sp,sp,48
   11570:	00008067          	ret
   11574:	34000737          	lui	a4,0x34000
   11578:	12e7e263          	bltu	a5,a4,1169c <__ieee754_expf+0x2d8>
   1157c:	00040593          	mv	a1,s0
   11580:	00040513          	mv	a0,s0
   11584:	235000ef          	jal	11fb8 <__mulsf3>
   11588:	d981a583          	lw	a1,-616(gp) # 155a8 <__SDATA_BEGIN__+0x60>
   1158c:	00050493          	mv	s1,a0
   11590:	229000ef          	jal	11fb8 <__mulsf3>
   11594:	d9c1a583          	lw	a1,-612(gp) # 155ac <__SDATA_BEGIN__+0x64>
   11598:	53d000ef          	jal	122d4 <__subsf3>
   1159c:	00048593          	mv	a1,s1
   115a0:	219000ef          	jal	11fb8 <__mulsf3>
   115a4:	da01a583          	lw	a1,-608(gp) # 155b0 <__SDATA_BEGIN__+0x68>
   115a8:	198000ef          	jal	11740 <__addsf3>
   115ac:	00048593          	mv	a1,s1
   115b0:	209000ef          	jal	11fb8 <__mulsf3>
   115b4:	da41a583          	lw	a1,-604(gp) # 155b4 <__SDATA_BEGIN__+0x6c>
   115b8:	51d000ef          	jal	122d4 <__subsf3>
   115bc:	00048593          	mv	a1,s1
   115c0:	1f9000ef          	jal	11fb8 <__mulsf3>
   115c4:	da81a583          	lw	a1,-600(gp) # 155b8 <__SDATA_BEGIN__+0x70>
   115c8:	178000ef          	jal	11740 <__addsf3>
   115cc:	00048593          	mv	a1,s1
   115d0:	1e9000ef          	jal	11fb8 <__mulsf3>
   115d4:	00050593          	mv	a1,a0
   115d8:	00040513          	mv	a0,s0
   115dc:	4f9000ef          	jal	122d4 <__subsf3>
   115e0:	00050793          	mv	a5,a0
   115e4:	00078593          	mv	a1,a5
   115e8:	00040513          	mv	a0,s0
   115ec:	00f12423          	sw	a5,8(sp)
   115f0:	1c9000ef          	jal	11fb8 <__mulsf3>
   115f4:	dac1a583          	lw	a1,-596(gp) # 155bc <__SDATA_BEGIN__+0x74>
   115f8:	00050493          	mv	s1,a0
   115fc:	00812503          	lw	a0,8(sp)
   11600:	4d5000ef          	jal	122d4 <__subsf3>
   11604:	00050593          	mv	a1,a0
   11608:	00048513          	mv	a0,s1
   1160c:	560000ef          	jal	11b6c <__divsf3>
   11610:	00040593          	mv	a1,s0
   11614:	4c1000ef          	jal	122d4 <__subsf3>
   11618:	00050593          	mv	a1,a0
   1161c:	d7c1a503          	lw	a0,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   11620:	4b5000ef          	jal	122d4 <__subsf3>
   11624:	02c12083          	lw	ra,44(sp)
   11628:	02812403          	lw	s0,40(sp)
   1162c:	02412483          	lw	s1,36(sp)
   11630:	02012903          	lw	s2,32(sp)
   11634:	03010113          	addi	sp,sp,48
   11638:	00008067          	ret
   1163c:	02812403          	lw	s0,40(sp)
   11640:	02c12083          	lw	ra,44(sp)
   11644:	00000513          	li	a0,0
   11648:	03010113          	addi	sp,sp,48
   1164c:	ca1ff06f          	j	112ec <__math_oflowf>
   11650:	02812403          	lw	s0,40(sp)
   11654:	02c12083          	lw	ra,44(sp)
   11658:	00000513          	li	a0,0
   1165c:	03010113          	addi	sp,sp,48
   11660:	c85ff06f          	j	112e4 <__math_uflowf>
   11664:	00000513          	li	a0,0
   11668:	ee069ee3          	bnez	a3,11564 <__ieee754_expf+0x1a0>
   1166c:	00040513          	mv	a0,s0
   11670:	ef5ff06f          	j	11564 <__ieee754_expf+0x1a0>
   11674:	06490793          	addi	a5,s2,100
   11678:	db01a583          	lw	a1,-592(gp) # 155c0 <__SDATA_BEGIN__+0x78>
   1167c:	01779793          	slli	a5,a5,0x17
   11680:	00a78533          	add	a0,a5,a0
   11684:	135000ef          	jal	11fb8 <__mulsf3>
   11688:	02412483          	lw	s1,36(sp)
   1168c:	02012903          	lw	s2,32(sp)
   11690:	01c12983          	lw	s3,28(sp)
   11694:	01812a03          	lw	s4,24(sp)
   11698:	ecdff06f          	j	11564 <__ieee754_expf+0x1a0>
   1169c:	d641a583          	lw	a1,-668(gp) # 15574 <__SDATA_BEGIN__+0x2c>
   116a0:	00040513          	mv	a0,s0
   116a4:	09c000ef          	jal	11740 <__addsf3>
   116a8:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   116ac:	00078913          	mv	s2,a5
   116b0:	7d8000ef          	jal	11e88 <__gesf2>
   116b4:	eca054e3          	blez	a0,1157c <__ieee754_expf+0x1b8>
   116b8:	d7c1a583          	lw	a1,-644(gp) # 1558c <__SDATA_BEGIN__+0x44>
   116bc:	00040513          	mv	a0,s0
   116c0:	080000ef          	jal	11740 <__addsf3>
   116c4:	02412483          	lw	s1,36(sp)
   116c8:	02012903          	lw	s2,32(sp)
   116cc:	e99ff06f          	j	11564 <__ieee754_expf+0x1a0>
   116d0:	d601a583          	lw	a1,-672(gp) # 15570 <__SDATA_BEGIN__+0x28>
   116d4:	00040513          	mv	a0,s0
   116d8:	00d12423          	sw	a3,8(sp)
   116dc:	0dd000ef          	jal	11fb8 <__mulsf3>
   116e0:	00812683          	lw	a3,8(sp)
   116e4:	dd018793          	addi	a5,gp,-560 # 155e0 <halF>
   116e8:	00269693          	slli	a3,a3,0x2
   116ec:	00d787b3          	add	a5,a5,a3
   116f0:	0007a583          	lw	a1,0(a5)
   116f4:	04c000ef          	jal	11740 <__addsf3>
   116f8:	064010ef          	jal	1275c <__fixsfsi>
   116fc:	00050913          	mv	s2,a0
   11700:	0cc010ef          	jal	127cc <__floatsisf>
   11704:	d5c1a583          	lw	a1,-676(gp) # 1556c <__SDATA_BEGIN__+0x24>
   11708:	00050493          	mv	s1,a0
   1170c:	0ad000ef          	jal	11fb8 <__mulsf3>
   11710:	00050593          	mv	a1,a0
   11714:	00040513          	mv	a0,s0
   11718:	3bd000ef          	jal	122d4 <__subsf3>
   1171c:	d501a583          	lw	a1,-688(gp) # 15560 <__SDATA_BEGIN__+0x18>
   11720:	00050993          	mv	s3,a0
   11724:	00048513          	mv	a0,s1
   11728:	091000ef          	jal	11fb8 <__mulsf3>
   1172c:	00050a13          	mv	s4,a0
   11730:	d45ff06f          	j	11474 <__ieee754_expf+0xb0>
   11734:	01c12983          	lw	s3,28(sp)
   11738:	01812a03          	lw	s4,24(sp)
   1173c:	ea9ff06f          	j	115e4 <__ieee754_expf+0x220>

00011740 <__addsf3>:
   11740:	ff010113          	addi	sp,sp,-16
   11744:	00800737          	lui	a4,0x800
   11748:	fff70713          	addi	a4,a4,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   1174c:	0175d613          	srli	a2,a1,0x17
   11750:	00812423          	sw	s0,8(sp)
   11754:	01755413          	srli	s0,a0,0x17
   11758:	00a777b3          	and	a5,a4,a0
   1175c:	00912223          	sw	s1,4(sp)
   11760:	00b77733          	and	a4,a4,a1
   11764:	0ff47413          	zext.b	s0,s0
   11768:	0ff67613          	zext.b	a2,a2
   1176c:	00112623          	sw	ra,12(sp)
   11770:	01212023          	sw	s2,0(sp)
   11774:	01f55493          	srli	s1,a0,0x1f
   11778:	01f5d593          	srli	a1,a1,0x1f
   1177c:	00379793          	slli	a5,a5,0x3
   11780:	00371713          	slli	a4,a4,0x3
   11784:	40c406b3          	sub	a3,s0,a2
   11788:	1cb49c63          	bne	s1,a1,11960 <__addsf3+0x220>
   1178c:	08d05e63          	blez	a3,11828 <__addsf3+0xe8>
   11790:	0ff00593          	li	a1,255
   11794:	02061663          	bnez	a2,117c0 <__addsf3+0x80>
   11798:	00070e63          	beqz	a4,117b4 <__addsf3+0x74>
   1179c:	fff68613          	addi	a2,a3,-1
   117a0:	00061863          	bnez	a2,117b0 <__addsf3+0x70>
   117a4:	00e787b3          	add	a5,a5,a4
   117a8:	00100413          	li	s0,1
   117ac:	04c0006f          	j	117f8 <__addsf3+0xb8>
   117b0:	02b69063          	bne	a3,a1,117d0 <__addsf3+0x90>
   117b4:	00068413          	mv	s0,a3
   117b8:	00078713          	mv	a4,a5
   117bc:	2c00006f          	j	11a7c <__addsf3+0x33c>
   117c0:	feb40ce3          	beq	s0,a1,117b8 <__addsf3+0x78>
   117c4:	04000637          	lui	a2,0x4000
   117c8:	00c76733          	or	a4,a4,a2
   117cc:	00068613          	mv	a2,a3
   117d0:	01b00593          	li	a1,27
   117d4:	00100693          	li	a3,1
   117d8:	00c5ce63          	blt	a1,a2,117f4 <__addsf3+0xb4>
   117dc:	02000693          	li	a3,32
   117e0:	40c686b3          	sub	a3,a3,a2
   117e4:	00c755b3          	srl	a1,a4,a2
   117e8:	00d71733          	sll	a4,a4,a3
   117ec:	00e03733          	snez	a4,a4
   117f0:	00e5e6b3          	or	a3,a1,a4
   117f4:	00d787b3          	add	a5,a5,a3
   117f8:	00579713          	slli	a4,a5,0x5
   117fc:	12075263          	bgez	a4,11920 <__addsf3+0x1e0>
   11800:	00140413          	addi	s0,s0,1 # 3f800001 <__BSS_END__+0x3f7ea6d9>
   11804:	0ff00713          	li	a4,255
   11808:	34e40e63          	beq	s0,a4,11b64 <__addsf3+0x424>
   1180c:	7e0006b7          	lui	a3,0x7e000
   11810:	0017d713          	srli	a4,a5,0x1
   11814:	fff68693          	addi	a3,a3,-1 # 7dffffff <__BSS_END__+0x7dfea6d7>
   11818:	00d77733          	and	a4,a4,a3
   1181c:	0017f793          	andi	a5,a5,1
   11820:	00f767b3          	or	a5,a4,a5
   11824:	0fc0006f          	j	11920 <__addsf3+0x1e0>
   11828:	06068463          	beqz	a3,11890 <__addsf3+0x150>
   1182c:	408606b3          	sub	a3,a2,s0
   11830:	0ff00513          	li	a0,255
   11834:	00041e63          	bnez	s0,11850 <__addsf3+0x110>
   11838:	32078063          	beqz	a5,11b58 <__addsf3+0x418>
   1183c:	fff68593          	addi	a1,a3,-1
   11840:	f60582e3          	beqz	a1,117a4 <__addsf3+0x64>
   11844:	00a69e63          	bne	a3,a0,11860 <__addsf3+0x120>
   11848:	0ff00413          	li	s0,255
   1184c:	2300006f          	j	11a7c <__addsf3+0x33c>
   11850:	fea60ce3          	beq	a2,a0,11848 <__addsf3+0x108>
   11854:	040005b7          	lui	a1,0x4000
   11858:	00b7e7b3          	or	a5,a5,a1
   1185c:	00068593          	mv	a1,a3
   11860:	01b00513          	li	a0,27
   11864:	00100693          	li	a3,1
   11868:	00b54e63          	blt	a0,a1,11884 <__addsf3+0x144>
   1186c:	02000693          	li	a3,32
   11870:	40b686b3          	sub	a3,a3,a1
   11874:	00b7d533          	srl	a0,a5,a1
   11878:	00d797b3          	sll	a5,a5,a3
   1187c:	00f037b3          	snez	a5,a5
   11880:	00f566b3          	or	a3,a0,a5
   11884:	00e687b3          	add	a5,a3,a4
   11888:	00060413          	mv	s0,a2
   1188c:	f6dff06f          	j	117f8 <__addsf3+0xb8>
   11890:	00140693          	addi	a3,s0,1
   11894:	0fe6f613          	andi	a2,a3,254
   11898:	06061a63          	bnez	a2,1190c <__addsf3+0x1cc>
   1189c:	06041063          	bnez	s0,118fc <__addsf3+0x1bc>
   118a0:	2a078663          	beqz	a5,11b4c <__addsf3+0x40c>
   118a4:	08070a63          	beqz	a4,11938 <__addsf3+0x1f8>
   118a8:	00f70733          	add	a4,a4,a5
   118ac:	00571793          	slli	a5,a4,0x5
   118b0:	1c07d663          	bgez	a5,11a7c <__addsf3+0x33c>
   118b4:	1f8007b7          	lui	a5,0x1f800
   118b8:	00375713          	srli	a4,a4,0x3
   118bc:	fff78793          	addi	a5,a5,-1 # 1f7fffff <__BSS_END__+0x1f7ea6d7>
   118c0:	00f777b3          	and	a5,a4,a5
   118c4:	00100413          	li	s0,1
   118c8:	0ff47413          	zext.b	s0,s0
   118cc:	00979793          	slli	a5,a5,0x9
   118d0:	01741413          	slli	s0,s0,0x17
   118d4:	0097d793          	srli	a5,a5,0x9
   118d8:	00f46433          	or	s0,s0,a5
   118dc:	01f49513          	slli	a0,s1,0x1f
   118e0:	00c12083          	lw	ra,12(sp)
   118e4:	00a46533          	or	a0,s0,a0
   118e8:	00812403          	lw	s0,8(sp)
   118ec:	00412483          	lw	s1,4(sp)
   118f0:	00012903          	lw	s2,0(sp)
   118f4:	01010113          	addi	sp,sp,16
   118f8:	00008067          	ret
   118fc:	f40786e3          	beqz	a5,11848 <__addsf3+0x108>
   11900:	1c071863          	bnez	a4,11ad0 <__addsf3+0x390>
   11904:	00078713          	mv	a4,a5
   11908:	f41ff06f          	j	11848 <__addsf3+0x108>
   1190c:	0ff00613          	li	a2,255
   11910:	24c68863          	beq	a3,a2,11b60 <__addsf3+0x420>
   11914:	00e78733          	add	a4,a5,a4
   11918:	00175793          	srli	a5,a4,0x1
   1191c:	00068413          	mv	s0,a3
   11920:	0077f713          	andi	a4,a5,7
   11924:	00070a63          	beqz	a4,11938 <__addsf3+0x1f8>
   11928:	00f7f713          	andi	a4,a5,15
   1192c:	00400693          	li	a3,4
   11930:	00d70463          	beq	a4,a3,11938 <__addsf3+0x1f8>
   11934:	00d787b3          	add	a5,a5,a3
   11938:	00579713          	slli	a4,a5,0x5
   1193c:	e6075ee3          	bgez	a4,117b8 <__addsf3+0x78>
   11940:	00140413          	addi	s0,s0,1
   11944:	0ff00713          	li	a4,255
   11948:	20e40e63          	beq	s0,a4,11b64 <__addsf3+0x424>
   1194c:	1f800737          	lui	a4,0x1f800
   11950:	0037d793          	srli	a5,a5,0x3
   11954:	fff70713          	addi	a4,a4,-1 # 1f7fffff <__BSS_END__+0x1f7ea6d7>
   11958:	00e7f7b3          	and	a5,a5,a4
   1195c:	f6dff06f          	j	118c8 <__addsf3+0x188>
   11960:	08d05063          	blez	a3,119e0 <__addsf3+0x2a0>
   11964:	06061263          	bnez	a2,119c8 <__addsf3+0x288>
   11968:	e40706e3          	beqz	a4,117b4 <__addsf3+0x74>
   1196c:	fff68613          	addi	a2,a3,-1
   11970:	00061863          	bnez	a2,11980 <__addsf3+0x240>
   11974:	40e787b3          	sub	a5,a5,a4
   11978:	00100413          	li	s0,1
   1197c:	0340006f          	j	119b0 <__addsf3+0x270>
   11980:	0ff00593          	li	a1,255
   11984:	e2b688e3          	beq	a3,a1,117b4 <__addsf3+0x74>
   11988:	01b00593          	li	a1,27
   1198c:	00100693          	li	a3,1
   11990:	00c5ce63          	blt	a1,a2,119ac <__addsf3+0x26c>
   11994:	02000693          	li	a3,32
   11998:	40c686b3          	sub	a3,a3,a2
   1199c:	00c755b3          	srl	a1,a4,a2
   119a0:	00d71733          	sll	a4,a4,a3
   119a4:	00e03733          	snez	a4,a4
   119a8:	00e5e6b3          	or	a3,a1,a4
   119ac:	40d787b3          	sub	a5,a5,a3
   119b0:	00579713          	slli	a4,a5,0x5
   119b4:	f60756e3          	bgez	a4,11920 <__addsf3+0x1e0>
   119b8:	04000937          	lui	s2,0x4000
   119bc:	fff90913          	addi	s2,s2,-1 # 3ffffff <__BSS_END__+0x3fea6d7>
   119c0:	0127f933          	and	s2,a5,s2
   119c4:	1300006f          	j	11af4 <__addsf3+0x3b4>
   119c8:	0ff00613          	li	a2,255
   119cc:	dec406e3          	beq	s0,a2,117b8 <__addsf3+0x78>
   119d0:	04000637          	lui	a2,0x4000
   119d4:	00c76733          	or	a4,a4,a2
   119d8:	00068613          	mv	a2,a3
   119dc:	fadff06f          	j	11988 <__addsf3+0x248>
   119e0:	06068e63          	beqz	a3,11a5c <__addsf3+0x31c>
   119e4:	408606b3          	sub	a3,a2,s0
   119e8:	02041663          	bnez	s0,11a14 <__addsf3+0x2d4>
   119ec:	16078463          	beqz	a5,11b54 <__addsf3+0x414>
   119f0:	fff68513          	addi	a0,a3,-1
   119f4:	00051863          	bnez	a0,11a04 <__addsf3+0x2c4>
   119f8:	40f707b3          	sub	a5,a4,a5
   119fc:	00058493          	mv	s1,a1
   11a00:	f79ff06f          	j	11978 <__addsf3+0x238>
   11a04:	0ff00813          	li	a6,255
   11a08:	03069063          	bne	a3,a6,11a28 <__addsf3+0x2e8>
   11a0c:	00058493          	mv	s1,a1
   11a10:	e39ff06f          	j	11848 <__addsf3+0x108>
   11a14:	0ff00513          	li	a0,255
   11a18:	fea60ae3          	beq	a2,a0,11a0c <__addsf3+0x2cc>
   11a1c:	04000537          	lui	a0,0x4000
   11a20:	00a7e7b3          	or	a5,a5,a0
   11a24:	00068513          	mv	a0,a3
   11a28:	01b00813          	li	a6,27
   11a2c:	00100693          	li	a3,1
   11a30:	00a84e63          	blt	a6,a0,11a4c <__addsf3+0x30c>
   11a34:	02000693          	li	a3,32
   11a38:	40a686b3          	sub	a3,a3,a0
   11a3c:	00a7d833          	srl	a6,a5,a0
   11a40:	00d797b3          	sll	a5,a5,a3
   11a44:	00f037b3          	snez	a5,a5
   11a48:	00f866b3          	or	a3,a6,a5
   11a4c:	40d707b3          	sub	a5,a4,a3
   11a50:	00060413          	mv	s0,a2
   11a54:	00058493          	mv	s1,a1
   11a58:	f59ff06f          	j	119b0 <__addsf3+0x270>
   11a5c:	00140693          	addi	a3,s0,1
   11a60:	0fe6f693          	andi	a3,a3,254
   11a64:	06069e63          	bnez	a3,11ae0 <__addsf3+0x3a0>
   11a68:	06041263          	bnez	s0,11acc <__addsf3+0x38c>
   11a6c:	02079463          	bnez	a5,11a94 <__addsf3+0x354>
   11a70:	00000493          	li	s1,0
   11a74:	e4070ae3          	beqz	a4,118c8 <__addsf3+0x188>
   11a78:	00058493          	mv	s1,a1
   11a7c:	00375793          	srli	a5,a4,0x3
   11a80:	0ff00713          	li	a4,255
   11a84:	e4e412e3          	bne	s0,a4,118c8 <__addsf3+0x188>
   11a88:	e40780e3          	beqz	a5,118c8 <__addsf3+0x188>
   11a8c:	004007b7          	lui	a5,0x400
   11a90:	0340006f          	j	11ac4 <__addsf3+0x384>
   11a94:	ea0702e3          	beqz	a4,11938 <__addsf3+0x1f8>
   11a98:	40e786b3          	sub	a3,a5,a4
   11a9c:	00569613          	slli	a2,a3,0x5
   11aa0:	00065c63          	bgez	a2,11ab8 <__addsf3+0x378>
   11aa4:	40f707b3          	sub	a5,a4,a5
   11aa8:	00058493          	mv	s1,a1
   11aac:	00000413          	li	s0,0
   11ab0:	e0078ce3          	beqz	a5,118c8 <__addsf3+0x188>
   11ab4:	e6dff06f          	j	11920 <__addsf3+0x1e0>
   11ab8:	00068713          	mv	a4,a3
   11abc:	fc0690e3          	bnez	a3,11a7c <__addsf3+0x33c>
   11ac0:	00000793          	li	a5,0
   11ac4:	00000493          	li	s1,0
   11ac8:	e01ff06f          	j	118c8 <__addsf3+0x188>
   11acc:	e2079ae3          	bnez	a5,11900 <__addsf3+0x1c0>
   11ad0:	00000493          	li	s1,0
   11ad4:	0ff00413          	li	s0,255
   11ad8:	004007b7          	lui	a5,0x400
   11adc:	dedff06f          	j	118c8 <__addsf3+0x188>
   11ae0:	40e78933          	sub	s2,a5,a4
   11ae4:	00591693          	slli	a3,s2,0x5
   11ae8:	0406d263          	bgez	a3,11b2c <__addsf3+0x3ec>
   11aec:	40f70933          	sub	s2,a4,a5
   11af0:	00058493          	mv	s1,a1
   11af4:	00090513          	mv	a0,s2
   11af8:	5e1000ef          	jal	128d8 <__clzsi2>
   11afc:	ffb50513          	addi	a0,a0,-5 # 3fffffb <__BSS_END__+0x3fea6d3>
   11b00:	00a91933          	sll	s2,s2,a0
   11b04:	02854a63          	blt	a0,s0,11b38 <__addsf3+0x3f8>
   11b08:	40850533          	sub	a0,a0,s0
   11b0c:	00150513          	addi	a0,a0,1
   11b10:	02000713          	li	a4,32
   11b14:	40a70733          	sub	a4,a4,a0
   11b18:	00a957b3          	srl	a5,s2,a0
   11b1c:	00e91933          	sll	s2,s2,a4
   11b20:	01203933          	snez	s2,s2
   11b24:	0127e7b3          	or	a5,a5,s2
   11b28:	f85ff06f          	j	11aac <__addsf3+0x36c>
   11b2c:	fc0914e3          	bnez	s2,11af4 <__addsf3+0x3b4>
   11b30:	00000413          	li	s0,0
   11b34:	f8dff06f          	j	11ac0 <__addsf3+0x380>
   11b38:	fc0007b7          	lui	a5,0xfc000
   11b3c:	fff78793          	addi	a5,a5,-1 # fbffffff <__BSS_END__+0xfbfea6d7>
   11b40:	40a40433          	sub	s0,s0,a0
   11b44:	00f977b3          	and	a5,s2,a5
   11b48:	dd9ff06f          	j	11920 <__addsf3+0x1e0>
   11b4c:	00070793          	mv	a5,a4
   11b50:	f5dff06f          	j	11aac <__addsf3+0x36c>
   11b54:	00058493          	mv	s1,a1
   11b58:	00068413          	mv	s0,a3
   11b5c:	f21ff06f          	j	11a7c <__addsf3+0x33c>
   11b60:	00068413          	mv	s0,a3
   11b64:	00000793          	li	a5,0
   11b68:	d61ff06f          	j	118c8 <__addsf3+0x188>

00011b6c <__divsf3>:
   11b6c:	fe010113          	addi	sp,sp,-32
   11b70:	00912a23          	sw	s1,20(sp)
   11b74:	01755493          	srli	s1,a0,0x17
   11b78:	01212823          	sw	s2,16(sp)
   11b7c:	01312623          	sw	s3,12(sp)
   11b80:	01512223          	sw	s5,4(sp)
   11b84:	00951913          	slli	s2,a0,0x9
   11b88:	00112e23          	sw	ra,28(sp)
   11b8c:	00812c23          	sw	s0,24(sp)
   11b90:	01412423          	sw	s4,8(sp)
   11b94:	0ff4f493          	zext.b	s1,s1
   11b98:	00058a93          	mv	s5,a1
   11b9c:	00995913          	srli	s2,s2,0x9
   11ba0:	01f55993          	srli	s3,a0,0x1f
   11ba4:	08048463          	beqz	s1,11c2c <__divsf3+0xc0>
   11ba8:	0ff00793          	li	a5,255
   11bac:	0af48063          	beq	s1,a5,11c4c <__divsf3+0xe0>
   11bb0:	00391913          	slli	s2,s2,0x3
   11bb4:	040007b7          	lui	a5,0x4000
   11bb8:	00f96933          	or	s2,s2,a5
   11bbc:	f8148493          	addi	s1,s1,-127
   11bc0:	00000a13          	li	s4,0
   11bc4:	017ad793          	srli	a5,s5,0x17
   11bc8:	009a9413          	slli	s0,s5,0x9
   11bcc:	0ff7f793          	zext.b	a5,a5
   11bd0:	00945413          	srli	s0,s0,0x9
   11bd4:	01fada93          	srli	s5,s5,0x1f
   11bd8:	08078863          	beqz	a5,11c68 <__divsf3+0xfc>
   11bdc:	0ff00713          	li	a4,255
   11be0:	0ae78463          	beq	a5,a4,11c88 <__divsf3+0x11c>
   11be4:	00341413          	slli	s0,s0,0x3
   11be8:	04000737          	lui	a4,0x4000
   11bec:	00e46433          	or	s0,s0,a4
   11bf0:	f8178793          	addi	a5,a5,-127 # 3ffff81 <__BSS_END__+0x3fea659>
   11bf4:	00000713          	li	a4,0
   11bf8:	40f484b3          	sub	s1,s1,a5
   11bfc:	002a1793          	slli	a5,s4,0x2
   11c00:	00e7e7b3          	or	a5,a5,a4
   11c04:	fff78793          	addi	a5,a5,-1
   11c08:	00e00693          	li	a3,14
   11c0c:	0159c533          	xor	a0,s3,s5
   11c10:	08f6ea63          	bltu	a3,a5,11ca4 <__divsf3+0x138>
   11c14:	000156b7          	lui	a3,0x15
   11c18:	00279793          	slli	a5,a5,0x2
   11c1c:	97c68693          	addi	a3,a3,-1668 # 1497c <_write+0x88>
   11c20:	00d787b3          	add	a5,a5,a3
   11c24:	0007a783          	lw	a5,0(a5)
   11c28:	00078067          	jr	a5
   11c2c:	02090863          	beqz	s2,11c5c <__divsf3+0xf0>
   11c30:	00090513          	mv	a0,s2
   11c34:	4a5000ef          	jal	128d8 <__clzsi2>
   11c38:	ffb50793          	addi	a5,a0,-5
   11c3c:	f8a00493          	li	s1,-118
   11c40:	00f91933          	sll	s2,s2,a5
   11c44:	40a484b3          	sub	s1,s1,a0
   11c48:	f79ff06f          	j	11bc0 <__divsf3+0x54>
   11c4c:	00200a13          	li	s4,2
   11c50:	f6090ae3          	beqz	s2,11bc4 <__divsf3+0x58>
   11c54:	00300a13          	li	s4,3
   11c58:	f6dff06f          	j	11bc4 <__divsf3+0x58>
   11c5c:	00000493          	li	s1,0
   11c60:	00100a13          	li	s4,1
   11c64:	f61ff06f          	j	11bc4 <__divsf3+0x58>
   11c68:	02040863          	beqz	s0,11c98 <__divsf3+0x12c>
   11c6c:	00040513          	mv	a0,s0
   11c70:	469000ef          	jal	128d8 <__clzsi2>
   11c74:	ffb50793          	addi	a5,a0,-5
   11c78:	00f41433          	sll	s0,s0,a5
   11c7c:	f8a00793          	li	a5,-118
   11c80:	40a787b3          	sub	a5,a5,a0
   11c84:	f71ff06f          	j	11bf4 <__divsf3+0x88>
   11c88:	00200713          	li	a4,2
   11c8c:	f60406e3          	beqz	s0,11bf8 <__divsf3+0x8c>
   11c90:	00300713          	li	a4,3
   11c94:	f65ff06f          	j	11bf8 <__divsf3+0x8c>
   11c98:	00000793          	li	a5,0
   11c9c:	00100713          	li	a4,1
   11ca0:	f59ff06f          	j	11bf8 <__divsf3+0x8c>
   11ca4:	00541713          	slli	a4,s0,0x5
   11ca8:	10897463          	bgeu	s2,s0,11db0 <__divsf3+0x244>
   11cac:	fff48493          	addi	s1,s1,-1
   11cb0:	00000793          	li	a5,0
   11cb4:	01075593          	srli	a1,a4,0x10
   11cb8:	02b95433          	divu	s0,s2,a1
   11cbc:	01071693          	slli	a3,a4,0x10
   11cc0:	0106d693          	srli	a3,a3,0x10
   11cc4:	0107d793          	srli	a5,a5,0x10
   11cc8:	02b97933          	remu	s2,s2,a1
   11ccc:	02868633          	mul	a2,a3,s0
   11cd0:	01091913          	slli	s2,s2,0x10
   11cd4:	0127e7b3          	or	a5,a5,s2
   11cd8:	00c7fa63          	bgeu	a5,a2,11cec <__divsf3+0x180>
   11cdc:	00f707b3          	add	a5,a4,a5
   11ce0:	00c7f463          	bgeu	a5,a2,11ce8 <__divsf3+0x17c>
   11ce4:	0ce7fc63          	bgeu	a5,a4,11dbc <__divsf3+0x250>
   11ce8:	fff40413          	addi	s0,s0,-1
   11cec:	40c787b3          	sub	a5,a5,a2
   11cf0:	02b7d633          	divu	a2,a5,a1
   11cf4:	02b7f7b3          	remu	a5,a5,a1
   11cf8:	02c686b3          	mul	a3,a3,a2
   11cfc:	01079793          	slli	a5,a5,0x10
   11d00:	00d7fe63          	bgeu	a5,a3,11d1c <__divsf3+0x1b0>
   11d04:	00e785b3          	add	a1,a5,a4
   11d08:	00f5b833          	sltu	a6,a1,a5
   11d0c:	00058793          	mv	a5,a1
   11d10:	00d5f463          	bgeu	a1,a3,11d18 <__divsf3+0x1ac>
   11d14:	0a080a63          	beqz	a6,11dc8 <__divsf3+0x25c>
   11d18:	fff60613          	addi	a2,a2,-1 # 3ffffff <__BSS_END__+0x3fea6d7>
   11d1c:	01041413          	slli	s0,s0,0x10
   11d20:	40d787b3          	sub	a5,a5,a3
   11d24:	00c46433          	or	s0,s0,a2
   11d28:	00f037b3          	snez	a5,a5
   11d2c:	00f46433          	or	s0,s0,a5
   11d30:	07f48713          	addi	a4,s1,127
   11d34:	0ce05c63          	blez	a4,11e0c <__divsf3+0x2a0>
   11d38:	00747793          	andi	a5,s0,7
   11d3c:	00078a63          	beqz	a5,11d50 <__divsf3+0x1e4>
   11d40:	00f47793          	andi	a5,s0,15
   11d44:	00400693          	li	a3,4
   11d48:	00d78463          	beq	a5,a3,11d50 <__divsf3+0x1e4>
   11d4c:	00d40433          	add	s0,s0,a3
   11d50:	00441793          	slli	a5,s0,0x4
   11d54:	0007da63          	bgez	a5,11d68 <__divsf3+0x1fc>
   11d58:	f80007b7          	lui	a5,0xf8000
   11d5c:	fff78793          	addi	a5,a5,-1 # f7ffffff <__BSS_END__+0xf7fea6d7>
   11d60:	00f47433          	and	s0,s0,a5
   11d64:	08048713          	addi	a4,s1,128
   11d68:	0fe00793          	li	a5,254
   11d6c:	10e7c863          	blt	a5,a4,11e7c <__divsf3+0x310>
   11d70:	00345793          	srli	a5,s0,0x3
   11d74:	01c12083          	lw	ra,28(sp)
   11d78:	01812403          	lw	s0,24(sp)
   11d7c:	00979793          	slli	a5,a5,0x9
   11d80:	01771713          	slli	a4,a4,0x17
   11d84:	0097d793          	srli	a5,a5,0x9
   11d88:	00f76733          	or	a4,a4,a5
   11d8c:	01f51513          	slli	a0,a0,0x1f
   11d90:	01412483          	lw	s1,20(sp)
   11d94:	01012903          	lw	s2,16(sp)
   11d98:	00c12983          	lw	s3,12(sp)
   11d9c:	00812a03          	lw	s4,8(sp)
   11da0:	00412a83          	lw	s5,4(sp)
   11da4:	00a76533          	or	a0,a4,a0
   11da8:	02010113          	addi	sp,sp,32
   11dac:	00008067          	ret
   11db0:	01f91793          	slli	a5,s2,0x1f
   11db4:	00195913          	srli	s2,s2,0x1
   11db8:	efdff06f          	j	11cb4 <__divsf3+0x148>
   11dbc:	ffe40413          	addi	s0,s0,-2
   11dc0:	00e787b3          	add	a5,a5,a4
   11dc4:	f29ff06f          	j	11cec <__divsf3+0x180>
   11dc8:	ffe60613          	addi	a2,a2,-2
   11dcc:	00e587b3          	add	a5,a1,a4
   11dd0:	f4dff06f          	j	11d1c <__divsf3+0x1b0>
   11dd4:	000a8513          	mv	a0,s5
   11dd8:	00200793          	li	a5,2
   11ddc:	0af70063          	beq	a4,a5,11e7c <__divsf3+0x310>
   11de0:	00300793          	li	a5,3
   11de4:	08f70463          	beq	a4,a5,11e6c <__divsf3+0x300>
   11de8:	00100793          	li	a5,1
   11dec:	f4f712e3          	bne	a4,a5,11d30 <__divsf3+0x1c4>
   11df0:	00000793          	li	a5,0
   11df4:	00000713          	li	a4,0
   11df8:	f7dff06f          	j	11d74 <__divsf3+0x208>
   11dfc:	00098513          	mv	a0,s3
   11e00:	00090413          	mv	s0,s2
   11e04:	000a0713          	mv	a4,s4
   11e08:	fd1ff06f          	j	11dd8 <__divsf3+0x26c>
   11e0c:	04070c63          	beqz	a4,11e64 <__divsf3+0x2f8>
   11e10:	fe600793          	li	a5,-26
   11e14:	fcf74ee3          	blt	a4,a5,11df0 <__divsf3+0x284>
   11e18:	00100793          	li	a5,1
   11e1c:	40e787b3          	sub	a5,a5,a4
   11e20:	09e48493          	addi	s1,s1,158
   11e24:	00f457b3          	srl	a5,s0,a5
   11e28:	00941433          	sll	s0,s0,s1
   11e2c:	00803433          	snez	s0,s0
   11e30:	0087e7b3          	or	a5,a5,s0
   11e34:	0077f713          	andi	a4,a5,7
   11e38:	00070a63          	beqz	a4,11e4c <__divsf3+0x2e0>
   11e3c:	00f7f713          	andi	a4,a5,15
   11e40:	00400693          	li	a3,4
   11e44:	00d70463          	beq	a4,a3,11e4c <__divsf3+0x2e0>
   11e48:	00d787b3          	add	a5,a5,a3
   11e4c:	00579713          	slli	a4,a5,0x5
   11e50:	0037d793          	srli	a5,a5,0x3
   11e54:	fa0750e3          	bgez	a4,11df4 <__divsf3+0x288>
   11e58:	00000793          	li	a5,0
   11e5c:	00100713          	li	a4,1
   11e60:	f15ff06f          	j	11d74 <__divsf3+0x208>
   11e64:	00100793          	li	a5,1
   11e68:	fb9ff06f          	j	11e20 <__divsf3+0x2b4>
   11e6c:	004007b7          	lui	a5,0x400
   11e70:	0ff00713          	li	a4,255
   11e74:	00000513          	li	a0,0
   11e78:	efdff06f          	j	11d74 <__divsf3+0x208>
   11e7c:	00000793          	li	a5,0
   11e80:	0ff00713          	li	a4,255
   11e84:	ef1ff06f          	j	11d74 <__divsf3+0x208>

00011e88 <__gesf2>:
   11e88:	00800737          	lui	a4,0x800
   11e8c:	fff70713          	addi	a4,a4,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   11e90:	00a77633          	and	a2,a4,a0
   11e94:	01755693          	srli	a3,a0,0x17
   11e98:	0ff6f693          	zext.b	a3,a3
   11e9c:	01f55793          	srli	a5,a0,0x1f
   11ea0:	00b77733          	and	a4,a4,a1
   11ea4:	01f5d893          	srli	a7,a1,0x1f
   11ea8:	00060863          	beqz	a2,11eb8 <__gesf2+0x30>
   11eac:	f0168813          	addi	a6,a3,-255
   11eb0:	ffe00513          	li	a0,-2
   11eb4:	06080463          	beqz	a6,11f1c <__gesf2+0x94>
   11eb8:	0175d593          	srli	a1,a1,0x17
   11ebc:	0ff5f593          	zext.b	a1,a1
   11ec0:	00070863          	beqz	a4,11ed0 <__gesf2+0x48>
   11ec4:	f0158813          	addi	a6,a1,-255 # 3ffff01 <__BSS_END__+0x3fea5d9>
   11ec8:	ffe00513          	li	a0,-2
   11ecc:	04080863          	beqz	a6,11f1c <__gesf2+0x94>
   11ed0:	00c6e533          	or	a0,a3,a2
   11ed4:	00e5e833          	or	a6,a1,a4
   11ed8:	00051a63          	bnez	a0,11eec <__gesf2+0x64>
   11edc:	04080063          	beqz	a6,11f1c <__gesf2+0x94>
   11ee0:	00189513          	slli	a0,a7,0x1
   11ee4:	fff50513          	addi	a0,a0,-1
   11ee8:	00008067          	ret
   11eec:	00081863          	bnez	a6,11efc <__gesf2+0x74>
   11ef0:	40f007b3          	neg	a5,a5
   11ef4:	0017e513          	ori	a0,a5,1
   11ef8:	00008067          	ret
   11efc:	ff179ae3          	bne	a5,a7,11ef0 <__gesf2+0x68>
   11f00:	fed5c8e3          	blt	a1,a3,11ef0 <__gesf2+0x68>
   11f04:	00b6d663          	bge	a3,a1,11f10 <__gesf2+0x88>
   11f08:	00179513          	slli	a0,a5,0x1
   11f0c:	fd9ff06f          	j	11ee4 <__gesf2+0x5c>
   11f10:	fec760e3          	bltu	a4,a2,11ef0 <__gesf2+0x68>
   11f14:	00000513          	li	a0,0
   11f18:	fee668e3          	bltu	a2,a4,11f08 <__gesf2+0x80>
   11f1c:	00008067          	ret

00011f20 <__lesf2>:
   11f20:	00800737          	lui	a4,0x800
   11f24:	fff70713          	addi	a4,a4,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   11f28:	00a77633          	and	a2,a4,a0
   11f2c:	01755693          	srli	a3,a0,0x17
   11f30:	0ff6f693          	zext.b	a3,a3
   11f34:	01f55793          	srli	a5,a0,0x1f
   11f38:	00b77733          	and	a4,a4,a1
   11f3c:	01f5d893          	srli	a7,a1,0x1f
   11f40:	00060863          	beqz	a2,11f50 <__lesf2+0x30>
   11f44:	f0168813          	addi	a6,a3,-255
   11f48:	00200513          	li	a0,2
   11f4c:	06080463          	beqz	a6,11fb4 <__lesf2+0x94>
   11f50:	0175d593          	srli	a1,a1,0x17
   11f54:	0ff5f593          	zext.b	a1,a1
   11f58:	00070863          	beqz	a4,11f68 <__lesf2+0x48>
   11f5c:	f0158813          	addi	a6,a1,-255
   11f60:	00200513          	li	a0,2
   11f64:	04080863          	beqz	a6,11fb4 <__lesf2+0x94>
   11f68:	00c6e533          	or	a0,a3,a2
   11f6c:	00e5e833          	or	a6,a1,a4
   11f70:	00051a63          	bnez	a0,11f84 <__lesf2+0x64>
   11f74:	04080063          	beqz	a6,11fb4 <__lesf2+0x94>
   11f78:	00189513          	slli	a0,a7,0x1
   11f7c:	fff50513          	addi	a0,a0,-1
   11f80:	00008067          	ret
   11f84:	00081863          	bnez	a6,11f94 <__lesf2+0x74>
   11f88:	40f007b3          	neg	a5,a5
   11f8c:	0017e513          	ori	a0,a5,1
   11f90:	00008067          	ret
   11f94:	ff179ae3          	bne	a5,a7,11f88 <__lesf2+0x68>
   11f98:	fed5c8e3          	blt	a1,a3,11f88 <__lesf2+0x68>
   11f9c:	00b6d663          	bge	a3,a1,11fa8 <__lesf2+0x88>
   11fa0:	00179513          	slli	a0,a5,0x1
   11fa4:	fd9ff06f          	j	11f7c <__lesf2+0x5c>
   11fa8:	fec760e3          	bltu	a4,a2,11f88 <__lesf2+0x68>
   11fac:	00000513          	li	a0,0
   11fb0:	fee668e3          	bltu	a2,a4,11fa0 <__lesf2+0x80>
   11fb4:	00008067          	ret

00011fb8 <__mulsf3>:
   11fb8:	fe010113          	addi	sp,sp,-32
   11fbc:	01212823          	sw	s2,16(sp)
   11fc0:	01755913          	srli	s2,a0,0x17
   11fc4:	00912a23          	sw	s1,20(sp)
   11fc8:	01312623          	sw	s3,12(sp)
   11fcc:	01512223          	sw	s5,4(sp)
   11fd0:	00951493          	slli	s1,a0,0x9
   11fd4:	00112e23          	sw	ra,28(sp)
   11fd8:	00812c23          	sw	s0,24(sp)
   11fdc:	01412423          	sw	s4,8(sp)
   11fe0:	0ff97913          	zext.b	s2,s2
   11fe4:	00058a93          	mv	s5,a1
   11fe8:	0094d493          	srli	s1,s1,0x9
   11fec:	01f55993          	srli	s3,a0,0x1f
   11ff0:	18090463          	beqz	s2,12178 <__mulsf3+0x1c0>
   11ff4:	0ff00793          	li	a5,255
   11ff8:	1af90063          	beq	s2,a5,12198 <__mulsf3+0x1e0>
   11ffc:	00349493          	slli	s1,s1,0x3
   12000:	040007b7          	lui	a5,0x4000
   12004:	00f4e4b3          	or	s1,s1,a5
   12008:	f8190913          	addi	s2,s2,-127
   1200c:	00000a13          	li	s4,0
   12010:	017ad793          	srli	a5,s5,0x17
   12014:	009a9413          	slli	s0,s5,0x9
   12018:	0ff7f793          	zext.b	a5,a5
   1201c:	00945413          	srli	s0,s0,0x9
   12020:	01fada93          	srli	s5,s5,0x1f
   12024:	18078863          	beqz	a5,121b4 <__mulsf3+0x1fc>
   12028:	0ff00713          	li	a4,255
   1202c:	1ae78463          	beq	a5,a4,121d4 <__mulsf3+0x21c>
   12030:	00341413          	slli	s0,s0,0x3
   12034:	04000737          	lui	a4,0x4000
   12038:	00e46433          	or	s0,s0,a4
   1203c:	f8178793          	addi	a5,a5,-127 # 3ffff81 <__BSS_END__+0x3fea659>
   12040:	00000713          	li	a4,0
   12044:	00f90933          	add	s2,s2,a5
   12048:	002a1793          	slli	a5,s4,0x2
   1204c:	00e7e7b3          	or	a5,a5,a4
   12050:	00a00693          	li	a3,10
   12054:	00190613          	addi	a2,s2,1
   12058:	1cf6ce63          	blt	a3,a5,12234 <__mulsf3+0x27c>
   1205c:	00200593          	li	a1,2
   12060:	0159c9b3          	xor	s3,s3,s5
   12064:	00100693          	li	a3,1
   12068:	18f5c463          	blt	a1,a5,121f0 <__mulsf3+0x238>
   1206c:	fff78793          	addi	a5,a5,-1
   12070:	1af6f063          	bgeu	a3,a5,12210 <__mulsf3+0x258>
   12074:	0104d713          	srli	a4,s1,0x10
   12078:	01045793          	srli	a5,s0,0x10
   1207c:	01049493          	slli	s1,s1,0x10
   12080:	01041413          	slli	s0,s0,0x10
   12084:	0104d493          	srli	s1,s1,0x10
   12088:	01045413          	srli	s0,s0,0x10
   1208c:	029405b3          	mul	a1,s0,s1
   12090:	02870433          	mul	s0,a4,s0
   12094:	02f70733          	mul	a4,a4,a5
   12098:	029787b3          	mul	a5,a5,s1
   1209c:	008786b3          	add	a3,a5,s0
   120a0:	0105d793          	srli	a5,a1,0x10
   120a4:	00d787b3          	add	a5,a5,a3
   120a8:	0087f663          	bgeu	a5,s0,120b4 <__mulsf3+0xfc>
   120ac:	000106b7          	lui	a3,0x10
   120b0:	00d70733          	add	a4,a4,a3
   120b4:	01059593          	slli	a1,a1,0x10
   120b8:	01079693          	slli	a3,a5,0x10
   120bc:	0105d593          	srli	a1,a1,0x10
   120c0:	00b686b3          	add	a3,a3,a1
   120c4:	0107d793          	srli	a5,a5,0x10
   120c8:	00669413          	slli	s0,a3,0x6
   120cc:	00e787b3          	add	a5,a5,a4
   120d0:	00679793          	slli	a5,a5,0x6
   120d4:	00803433          	snez	s0,s0
   120d8:	01a6d693          	srli	a3,a3,0x1a
   120dc:	00d46433          	or	s0,s0,a3
   120e0:	00479713          	slli	a4,a5,0x4
   120e4:	0087e433          	or	s0,a5,s0
   120e8:	16075463          	bgez	a4,12250 <__mulsf3+0x298>
   120ec:	00145793          	srli	a5,s0,0x1
   120f0:	00147413          	andi	s0,s0,1
   120f4:	0087e433          	or	s0,a5,s0
   120f8:	07f60713          	addi	a4,a2,127
   120fc:	14e05e63          	blez	a4,12258 <__mulsf3+0x2a0>
   12100:	00747793          	andi	a5,s0,7
   12104:	00078a63          	beqz	a5,12118 <__mulsf3+0x160>
   12108:	00f47793          	andi	a5,s0,15
   1210c:	00400693          	li	a3,4
   12110:	00d78463          	beq	a5,a3,12118 <__mulsf3+0x160>
   12114:	00d40433          	add	s0,s0,a3
   12118:	00441793          	slli	a5,s0,0x4
   1211c:	0007da63          	bgez	a5,12130 <__mulsf3+0x178>
   12120:	f80007b7          	lui	a5,0xf8000
   12124:	fff78793          	addi	a5,a5,-1 # f7ffffff <__BSS_END__+0xf7fea6d7>
   12128:	00f47433          	and	s0,s0,a5
   1212c:	08060713          	addi	a4,a2,128
   12130:	0fe00793          	li	a5,254
   12134:	18e7ca63          	blt	a5,a4,122c8 <__mulsf3+0x310>
   12138:	00345793          	srli	a5,s0,0x3
   1213c:	01c12083          	lw	ra,28(sp)
   12140:	01812403          	lw	s0,24(sp)
   12144:	00979793          	slli	a5,a5,0x9
   12148:	01771713          	slli	a4,a4,0x17
   1214c:	0097d793          	srli	a5,a5,0x9
   12150:	01f99993          	slli	s3,s3,0x1f
   12154:	00f76733          	or	a4,a4,a5
   12158:	01412483          	lw	s1,20(sp)
   1215c:	01012903          	lw	s2,16(sp)
   12160:	00812a03          	lw	s4,8(sp)
   12164:	00412a83          	lw	s5,4(sp)
   12168:	01376533          	or	a0,a4,s3
   1216c:	00c12983          	lw	s3,12(sp)
   12170:	02010113          	addi	sp,sp,32
   12174:	00008067          	ret
   12178:	02048863          	beqz	s1,121a8 <__mulsf3+0x1f0>
   1217c:	00048513          	mv	a0,s1
   12180:	758000ef          	jal	128d8 <__clzsi2>
   12184:	ffb50793          	addi	a5,a0,-5
   12188:	f8a00913          	li	s2,-118
   1218c:	00f494b3          	sll	s1,s1,a5
   12190:	40a90933          	sub	s2,s2,a0
   12194:	e79ff06f          	j	1200c <__mulsf3+0x54>
   12198:	00200a13          	li	s4,2
   1219c:	e6048ae3          	beqz	s1,12010 <__mulsf3+0x58>
   121a0:	00300a13          	li	s4,3
   121a4:	e6dff06f          	j	12010 <__mulsf3+0x58>
   121a8:	00000913          	li	s2,0
   121ac:	00100a13          	li	s4,1
   121b0:	e61ff06f          	j	12010 <__mulsf3+0x58>
   121b4:	02040863          	beqz	s0,121e4 <__mulsf3+0x22c>
   121b8:	00040513          	mv	a0,s0
   121bc:	71c000ef          	jal	128d8 <__clzsi2>
   121c0:	ffb50793          	addi	a5,a0,-5
   121c4:	00f41433          	sll	s0,s0,a5
   121c8:	f8a00793          	li	a5,-118
   121cc:	40a787b3          	sub	a5,a5,a0
   121d0:	e71ff06f          	j	12040 <__mulsf3+0x88>
   121d4:	00200713          	li	a4,2
   121d8:	e60406e3          	beqz	s0,12044 <__mulsf3+0x8c>
   121dc:	00300713          	li	a4,3
   121e0:	e65ff06f          	j	12044 <__mulsf3+0x8c>
   121e4:	00000793          	li	a5,0
   121e8:	00100713          	li	a4,1
   121ec:	e59ff06f          	j	12044 <__mulsf3+0x8c>
   121f0:	00f697b3          	sll	a5,a3,a5
   121f4:	5307f693          	andi	a3,a5,1328
   121f8:	04069663          	bnez	a3,12244 <__mulsf3+0x28c>
   121fc:	2407f693          	andi	a3,a5,576
   12200:	0a069c63          	bnez	a3,122b8 <__mulsf3+0x300>
   12204:	0887f793          	andi	a5,a5,136
   12208:	e60786e3          	beqz	a5,12074 <__mulsf3+0xbc>
   1220c:	000a8993          	mv	s3,s5
   12210:	00200793          	li	a5,2
   12214:	0af70a63          	beq	a4,a5,122c8 <__mulsf3+0x310>
   12218:	00300793          	li	a5,3
   1221c:	08f70e63          	beq	a4,a5,122b8 <__mulsf3+0x300>
   12220:	00100793          	li	a5,1
   12224:	ecf71ae3          	bne	a4,a5,120f8 <__mulsf3+0x140>
   12228:	00000793          	li	a5,0
   1222c:	00000713          	li	a4,0
   12230:	f0dff06f          	j	1213c <__mulsf3+0x184>
   12234:	00f00693          	li	a3,15
   12238:	08d78063          	beq	a5,a3,122b8 <__mulsf3+0x300>
   1223c:	00b00693          	li	a3,11
   12240:	fcd786e3          	beq	a5,a3,1220c <__mulsf3+0x254>
   12244:	00048413          	mv	s0,s1
   12248:	000a0713          	mv	a4,s4
   1224c:	fc5ff06f          	j	12210 <__mulsf3+0x258>
   12250:	00090613          	mv	a2,s2
   12254:	ea5ff06f          	j	120f8 <__mulsf3+0x140>
   12258:	04070c63          	beqz	a4,122b0 <__mulsf3+0x2f8>
   1225c:	fe600793          	li	a5,-26
   12260:	fcf744e3          	blt	a4,a5,12228 <__mulsf3+0x270>
   12264:	00100793          	li	a5,1
   12268:	40e787b3          	sub	a5,a5,a4
   1226c:	09e60613          	addi	a2,a2,158
   12270:	00f457b3          	srl	a5,s0,a5
   12274:	00c41433          	sll	s0,s0,a2
   12278:	00803433          	snez	s0,s0
   1227c:	0087e7b3          	or	a5,a5,s0
   12280:	0077f713          	andi	a4,a5,7
   12284:	00070a63          	beqz	a4,12298 <__mulsf3+0x2e0>
   12288:	00f7f713          	andi	a4,a5,15
   1228c:	00400693          	li	a3,4
   12290:	00d70463          	beq	a4,a3,12298 <__mulsf3+0x2e0>
   12294:	00d787b3          	add	a5,a5,a3
   12298:	00579713          	slli	a4,a5,0x5
   1229c:	0037d793          	srli	a5,a5,0x3
   122a0:	f80756e3          	bgez	a4,1222c <__mulsf3+0x274>
   122a4:	00000793          	li	a5,0
   122a8:	00100713          	li	a4,1
   122ac:	e91ff06f          	j	1213c <__mulsf3+0x184>
   122b0:	00100793          	li	a5,1
   122b4:	fb9ff06f          	j	1226c <__mulsf3+0x2b4>
   122b8:	004007b7          	lui	a5,0x400
   122bc:	0ff00713          	li	a4,255
   122c0:	00000993          	li	s3,0
   122c4:	e79ff06f          	j	1213c <__mulsf3+0x184>
   122c8:	00000793          	li	a5,0
   122cc:	0ff00713          	li	a4,255
   122d0:	e6dff06f          	j	1213c <__mulsf3+0x184>

000122d4 <__subsf3>:
   122d4:	00800737          	lui	a4,0x800
   122d8:	fff70713          	addi	a4,a4,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   122dc:	0175d693          	srli	a3,a1,0x17
   122e0:	00a777b3          	and	a5,a4,a0
   122e4:	0ff6f693          	zext.b	a3,a3
   122e8:	00b77733          	and	a4,a4,a1
   122ec:	ff010113          	addi	sp,sp,-16
   122f0:	00371713          	slli	a4,a4,0x3
   122f4:	f0168613          	addi	a2,a3,-255 # ff01 <exit-0x1b3>
   122f8:	00812423          	sw	s0,8(sp)
   122fc:	00912223          	sw	s1,4(sp)
   12300:	01755413          	srli	s0,a0,0x17
   12304:	01f55493          	srli	s1,a0,0x1f
   12308:	00c03633          	snez	a2,a2
   1230c:	00173513          	seqz	a0,a4
   12310:	00a66633          	or	a2,a2,a0
   12314:	01f5d593          	srli	a1,a1,0x1f
   12318:	0ff47413          	zext.b	s0,s0
   1231c:	00c5c5b3          	xor	a1,a1,a2
   12320:	00112623          	sw	ra,12(sp)
   12324:	01212023          	sw	s2,0(sp)
   12328:	00379793          	slli	a5,a5,0x3
   1232c:	40d40633          	sub	a2,s0,a3
   12330:	1c959c63          	bne	a1,s1,12508 <__subsf3+0x234>
   12334:	08c05e63          	blez	a2,123d0 <__subsf3+0xfc>
   12338:	0ff00513          	li	a0,255
   1233c:	02069663          	bnez	a3,12368 <__subsf3+0x94>
   12340:	00070e63          	beqz	a4,1235c <__subsf3+0x88>
   12344:	fff60593          	addi	a1,a2,-1
   12348:	00059863          	bnez	a1,12358 <__subsf3+0x84>
   1234c:	00e787b3          	add	a5,a5,a4
   12350:	00100413          	li	s0,1
   12354:	04c0006f          	j	123a0 <__subsf3+0xcc>
   12358:	02a61063          	bne	a2,a0,12378 <__subsf3+0xa4>
   1235c:	00060413          	mv	s0,a2
   12360:	00078713          	mv	a4,a5
   12364:	3880006f          	j	126ec <__subsf3+0x418>
   12368:	fea40ce3          	beq	s0,a0,12360 <__subsf3+0x8c>
   1236c:	040006b7          	lui	a3,0x4000
   12370:	00d76733          	or	a4,a4,a3
   12374:	00060593          	mv	a1,a2
   12378:	01b00613          	li	a2,27
   1237c:	00100693          	li	a3,1
   12380:	00b64e63          	blt	a2,a1,1239c <__subsf3+0xc8>
   12384:	02000693          	li	a3,32
   12388:	40b686b3          	sub	a3,a3,a1
   1238c:	00b75633          	srl	a2,a4,a1
   12390:	00d71733          	sll	a4,a4,a3
   12394:	00e03733          	snez	a4,a4
   12398:	00e666b3          	or	a3,a2,a4
   1239c:	00d787b3          	add	a5,a5,a3
   123a0:	00579713          	slli	a4,a5,0x5
   123a4:	12075263          	bgez	a4,124c8 <__subsf3+0x1f4>
   123a8:	00140413          	addi	s0,s0,1
   123ac:	0ff00713          	li	a4,255
   123b0:	36e40063          	beq	s0,a4,12710 <__subsf3+0x43c>
   123b4:	7e0006b7          	lui	a3,0x7e000
   123b8:	0017d713          	srli	a4,a5,0x1
   123bc:	fff68693          	addi	a3,a3,-1 # 7dffffff <__BSS_END__+0x7dfea6d7>
   123c0:	00d77733          	and	a4,a4,a3
   123c4:	0017f793          	andi	a5,a5,1
   123c8:	00f767b3          	or	a5,a4,a5
   123cc:	0fc0006f          	j	124c8 <__subsf3+0x1f4>
   123d0:	06060463          	beqz	a2,12438 <__subsf3+0x164>
   123d4:	40868633          	sub	a2,a3,s0
   123d8:	0ff00513          	li	a0,255
   123dc:	00041e63          	bnez	s0,123f8 <__subsf3+0x124>
   123e0:	30078463          	beqz	a5,126e8 <__subsf3+0x414>
   123e4:	fff60593          	addi	a1,a2,-1
   123e8:	f60582e3          	beqz	a1,1234c <__subsf3+0x78>
   123ec:	00a61e63          	bne	a2,a0,12408 <__subsf3+0x134>
   123f0:	0ff00413          	li	s0,255
   123f4:	2f80006f          	j	126ec <__subsf3+0x418>
   123f8:	fea68ce3          	beq	a3,a0,123f0 <__subsf3+0x11c>
   123fc:	040005b7          	lui	a1,0x4000
   12400:	00b7e7b3          	or	a5,a5,a1
   12404:	00060593          	mv	a1,a2
   12408:	01b00513          	li	a0,27
   1240c:	00100613          	li	a2,1
   12410:	00b54e63          	blt	a0,a1,1242c <__subsf3+0x158>
   12414:	02000613          	li	a2,32
   12418:	40b60633          	sub	a2,a2,a1
   1241c:	00b7d533          	srl	a0,a5,a1
   12420:	00c797b3          	sll	a5,a5,a2
   12424:	00f037b3          	snez	a5,a5
   12428:	00f56633          	or	a2,a0,a5
   1242c:	00e607b3          	add	a5,a2,a4
   12430:	00068413          	mv	s0,a3
   12434:	f6dff06f          	j	123a0 <__subsf3+0xcc>
   12438:	00140693          	addi	a3,s0,1
   1243c:	0fe6f613          	andi	a2,a3,254
   12440:	06061a63          	bnez	a2,124b4 <__subsf3+0x1e0>
   12444:	06041063          	bnez	s0,124a4 <__subsf3+0x1d0>
   12448:	28078c63          	beqz	a5,126e0 <__subsf3+0x40c>
   1244c:	08070a63          	beqz	a4,124e0 <__subsf3+0x20c>
   12450:	00f70733          	add	a4,a4,a5
   12454:	00571793          	slli	a5,a4,0x5
   12458:	2807da63          	bgez	a5,126ec <__subsf3+0x418>
   1245c:	1f8007b7          	lui	a5,0x1f800
   12460:	00375713          	srli	a4,a4,0x3
   12464:	fff78793          	addi	a5,a5,-1 # 1f7fffff <__BSS_END__+0x1f7ea6d7>
   12468:	00f777b3          	and	a5,a4,a5
   1246c:	00100413          	li	s0,1
   12470:	0ff47413          	zext.b	s0,s0
   12474:	00979793          	slli	a5,a5,0x9
   12478:	01741413          	slli	s0,s0,0x17
   1247c:	0097d793          	srli	a5,a5,0x9
   12480:	00f46433          	or	s0,s0,a5
   12484:	01f49513          	slli	a0,s1,0x1f
   12488:	00c12083          	lw	ra,12(sp)
   1248c:	00a46533          	or	a0,s0,a0
   12490:	00812403          	lw	s0,8(sp)
   12494:	00412483          	lw	s1,4(sp)
   12498:	00012903          	lw	s2,0(sp)
   1249c:	01010113          	addi	sp,sp,16
   124a0:	00008067          	ret
   124a4:	f40786e3          	beqz	a5,123f0 <__subsf3+0x11c>
   124a8:	1a071e63          	bnez	a4,12664 <__subsf3+0x390>
   124ac:	00078713          	mv	a4,a5
   124b0:	f41ff06f          	j	123f0 <__subsf3+0x11c>
   124b4:	0ff00613          	li	a2,255
   124b8:	24c68a63          	beq	a3,a2,1270c <__subsf3+0x438>
   124bc:	00e78733          	add	a4,a5,a4
   124c0:	00175793          	srli	a5,a4,0x1
   124c4:	00068413          	mv	s0,a3
   124c8:	0077f713          	andi	a4,a5,7
   124cc:	00070a63          	beqz	a4,124e0 <__subsf3+0x20c>
   124d0:	00f7f713          	andi	a4,a5,15
   124d4:	00400693          	li	a3,4
   124d8:	00d70463          	beq	a4,a3,124e0 <__subsf3+0x20c>
   124dc:	00d787b3          	add	a5,a5,a3
   124e0:	00579713          	slli	a4,a5,0x5
   124e4:	e6075ee3          	bgez	a4,12360 <__subsf3+0x8c>
   124e8:	00140413          	addi	s0,s0,1
   124ec:	0ff00713          	li	a4,255
   124f0:	22e40063          	beq	s0,a4,12710 <__subsf3+0x43c>
   124f4:	1f800737          	lui	a4,0x1f800
   124f8:	0037d793          	srli	a5,a5,0x3
   124fc:	fff70713          	addi	a4,a4,-1 # 1f7fffff <__BSS_END__+0x1f7ea6d7>
   12500:	00e7f7b3          	and	a5,a5,a4
   12504:	f6dff06f          	j	12470 <__subsf3+0x19c>
   12508:	08c05063          	blez	a2,12588 <__subsf3+0x2b4>
   1250c:	06069263          	bnez	a3,12570 <__subsf3+0x29c>
   12510:	e40706e3          	beqz	a4,1235c <__subsf3+0x88>
   12514:	fff60593          	addi	a1,a2,-1
   12518:	00059863          	bnez	a1,12528 <__subsf3+0x254>
   1251c:	40e787b3          	sub	a5,a5,a4
   12520:	00100413          	li	s0,1
   12524:	0340006f          	j	12558 <__subsf3+0x284>
   12528:	0ff00693          	li	a3,255
   1252c:	e2d608e3          	beq	a2,a3,1235c <__subsf3+0x88>
   12530:	01b00613          	li	a2,27
   12534:	00100693          	li	a3,1
   12538:	00b64e63          	blt	a2,a1,12554 <__subsf3+0x280>
   1253c:	02000693          	li	a3,32
   12540:	40b686b3          	sub	a3,a3,a1
   12544:	00b75633          	srl	a2,a4,a1
   12548:	00d71733          	sll	a4,a4,a3
   1254c:	00e03733          	snez	a4,a4
   12550:	00e666b3          	or	a3,a2,a4
   12554:	40d787b3          	sub	a5,a5,a3
   12558:	00579713          	slli	a4,a5,0x5
   1255c:	f60756e3          	bgez	a4,124c8 <__subsf3+0x1f4>
   12560:	04000937          	lui	s2,0x4000
   12564:	fff90913          	addi	s2,s2,-1 # 3ffffff <__BSS_END__+0x3fea6d7>
   12568:	0127f933          	and	s2,a5,s2
   1256c:	11c0006f          	j	12688 <__subsf3+0x3b4>
   12570:	0ff00693          	li	a3,255
   12574:	ded406e3          	beq	s0,a3,12360 <__subsf3+0x8c>
   12578:	040006b7          	lui	a3,0x4000
   1257c:	00d76733          	or	a4,a4,a3
   12580:	00060593          	mv	a1,a2
   12584:	fadff06f          	j	12530 <__subsf3+0x25c>
   12588:	06060e63          	beqz	a2,12604 <__subsf3+0x330>
   1258c:	40868633          	sub	a2,a3,s0
   12590:	02041663          	bnez	s0,125bc <__subsf3+0x2e8>
   12594:	02078063          	beqz	a5,125b4 <__subsf3+0x2e0>
   12598:	fff60513          	addi	a0,a2,-1
   1259c:	00051863          	bnez	a0,125ac <__subsf3+0x2d8>
   125a0:	40f707b3          	sub	a5,a4,a5
   125a4:	00058493          	mv	s1,a1
   125a8:	f79ff06f          	j	12520 <__subsf3+0x24c>
   125ac:	0ff00813          	li	a6,255
   125b0:	03061063          	bne	a2,a6,125d0 <__subsf3+0x2fc>
   125b4:	00060413          	mv	s0,a2
   125b8:	0680006f          	j	12620 <__subsf3+0x34c>
   125bc:	0ff00513          	li	a0,255
   125c0:	14a68263          	beq	a3,a0,12704 <__subsf3+0x430>
   125c4:	04000537          	lui	a0,0x4000
   125c8:	00a7e7b3          	or	a5,a5,a0
   125cc:	00060513          	mv	a0,a2
   125d0:	01b00813          	li	a6,27
   125d4:	00100613          	li	a2,1
   125d8:	00a84e63          	blt	a6,a0,125f4 <__subsf3+0x320>
   125dc:	02000613          	li	a2,32
   125e0:	40a60633          	sub	a2,a2,a0
   125e4:	00a7d833          	srl	a6,a5,a0
   125e8:	00c797b3          	sll	a5,a5,a2
   125ec:	00f037b3          	snez	a5,a5
   125f0:	00f86633          	or	a2,a6,a5
   125f4:	40c707b3          	sub	a5,a4,a2
   125f8:	00068413          	mv	s0,a3
   125fc:	00058493          	mv	s1,a1
   12600:	f59ff06f          	j	12558 <__subsf3+0x284>
   12604:	00140693          	addi	a3,s0,1
   12608:	0fe6f693          	andi	a3,a3,254
   1260c:	06069463          	bnez	a3,12674 <__subsf3+0x3a0>
   12610:	04041863          	bnez	s0,12660 <__subsf3+0x38c>
   12614:	00079a63          	bnez	a5,12628 <__subsf3+0x354>
   12618:	00000493          	li	s1,0
   1261c:	e4070ae3          	beqz	a4,12470 <__subsf3+0x19c>
   12620:	00058493          	mv	s1,a1
   12624:	0c80006f          	j	126ec <__subsf3+0x418>
   12628:	ea070ce3          	beqz	a4,124e0 <__subsf3+0x20c>
   1262c:	40e786b3          	sub	a3,a5,a4
   12630:	00569613          	slli	a2,a3,0x5
   12634:	00065c63          	bgez	a2,1264c <__subsf3+0x378>
   12638:	40f707b3          	sub	a5,a4,a5
   1263c:	00058493          	mv	s1,a1
   12640:	00000413          	li	s0,0
   12644:	e20786e3          	beqz	a5,12470 <__subsf3+0x19c>
   12648:	e81ff06f          	j	124c8 <__subsf3+0x1f4>
   1264c:	00068713          	mv	a4,a3
   12650:	08069e63          	bnez	a3,126ec <__subsf3+0x418>
   12654:	00000793          	li	a5,0
   12658:	00000493          	li	s1,0
   1265c:	e15ff06f          	j	12470 <__subsf3+0x19c>
   12660:	e40794e3          	bnez	a5,124a8 <__subsf3+0x1d4>
   12664:	00000493          	li	s1,0
   12668:	0ff00413          	li	s0,255
   1266c:	004007b7          	lui	a5,0x400
   12670:	e01ff06f          	j	12470 <__subsf3+0x19c>
   12674:	40e78933          	sub	s2,a5,a4
   12678:	00591693          	slli	a3,s2,0x5
   1267c:	0406d263          	bgez	a3,126c0 <__subsf3+0x3ec>
   12680:	40f70933          	sub	s2,a4,a5
   12684:	00058493          	mv	s1,a1
   12688:	00090513          	mv	a0,s2
   1268c:	24c000ef          	jal	128d8 <__clzsi2>
   12690:	ffb50513          	addi	a0,a0,-5 # 3fffffb <__BSS_END__+0x3fea6d3>
   12694:	00a91933          	sll	s2,s2,a0
   12698:	02854a63          	blt	a0,s0,126cc <__subsf3+0x3f8>
   1269c:	40850533          	sub	a0,a0,s0
   126a0:	00150513          	addi	a0,a0,1
   126a4:	02000713          	li	a4,32
   126a8:	40a70733          	sub	a4,a4,a0
   126ac:	00a957b3          	srl	a5,s2,a0
   126b0:	00e91933          	sll	s2,s2,a4
   126b4:	01203933          	snez	s2,s2
   126b8:	0127e7b3          	or	a5,a5,s2
   126bc:	f85ff06f          	j	12640 <__subsf3+0x36c>
   126c0:	fc0914e3          	bnez	s2,12688 <__subsf3+0x3b4>
   126c4:	00000413          	li	s0,0
   126c8:	f8dff06f          	j	12654 <__subsf3+0x380>
   126cc:	fc0007b7          	lui	a5,0xfc000
   126d0:	fff78793          	addi	a5,a5,-1 # fbffffff <__BSS_END__+0xfbfea6d7>
   126d4:	40a40433          	sub	s0,s0,a0
   126d8:	00f977b3          	and	a5,s2,a5
   126dc:	dedff06f          	j	124c8 <__subsf3+0x1f4>
   126e0:	00070793          	mv	a5,a4
   126e4:	f5dff06f          	j	12640 <__subsf3+0x36c>
   126e8:	00060413          	mv	s0,a2
   126ec:	00375793          	srli	a5,a4,0x3
   126f0:	0ff00713          	li	a4,255
   126f4:	d6e41ee3          	bne	s0,a4,12470 <__subsf3+0x19c>
   126f8:	d6078ce3          	beqz	a5,12470 <__subsf3+0x19c>
   126fc:	004007b7          	lui	a5,0x400
   12700:	f59ff06f          	j	12658 <__subsf3+0x384>
   12704:	00068413          	mv	s0,a3
   12708:	f19ff06f          	j	12620 <__subsf3+0x34c>
   1270c:	00068413          	mv	s0,a3
   12710:	00000793          	li	a5,0
   12714:	d5dff06f          	j	12470 <__subsf3+0x19c>

00012718 <__unordsf2>:
   12718:	008007b7          	lui	a5,0x800
   1271c:	fff78793          	addi	a5,a5,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   12720:	00a7f733          	and	a4,a5,a0
   12724:	01755513          	srli	a0,a0,0x17
   12728:	0ff57513          	zext.b	a0,a0
   1272c:	f0150513          	addi	a0,a0,-255
   12730:	00b7f7b3          	and	a5,a5,a1
   12734:	00051663          	bnez	a0,12740 <__unordsf2+0x28>
   12738:	00100513          	li	a0,1
   1273c:	00071e63          	bnez	a4,12758 <__unordsf2+0x40>
   12740:	0175d593          	srli	a1,a1,0x17
   12744:	0ff5f593          	zext.b	a1,a1
   12748:	f0158593          	addi	a1,a1,-255 # 3ffff01 <__BSS_END__+0x3fea5d9>
   1274c:	00f037b3          	snez	a5,a5
   12750:	0015b593          	seqz	a1,a1
   12754:	00b7f533          	and	a0,a5,a1
   12758:	00008067          	ret

0001275c <__fixsfsi>:
   1275c:	00800637          	lui	a2,0x800
   12760:	01755713          	srli	a4,a0,0x17
   12764:	fff60793          	addi	a5,a2,-1 # 7fffff <__BSS_END__+0x7ea6d7>
   12768:	0ff77713          	zext.b	a4,a4
   1276c:	07e00593          	li	a1,126
   12770:	00a7f7b3          	and	a5,a5,a0
   12774:	01f55693          	srli	a3,a0,0x1f
   12778:	04e5d663          	bge	a1,a4,127c4 <__fixsfsi+0x68>
   1277c:	09d00593          	li	a1,157
   12780:	00e5da63          	bge	a1,a4,12794 <__fixsfsi+0x38>
   12784:	80000537          	lui	a0,0x80000
   12788:	fff50513          	addi	a0,a0,-1 # 7fffffff <__BSS_END__+0x7ffea6d7>
   1278c:	00a68533          	add	a0,a3,a0
   12790:	00008067          	ret
   12794:	00c7e533          	or	a0,a5,a2
   12798:	09500793          	li	a5,149
   1279c:	00e7dc63          	bge	a5,a4,127b4 <__fixsfsi+0x58>
   127a0:	f6a70713          	addi	a4,a4,-150
   127a4:	00e51533          	sll	a0,a0,a4
   127a8:	02068063          	beqz	a3,127c8 <__fixsfsi+0x6c>
   127ac:	40a00533          	neg	a0,a0
   127b0:	00008067          	ret
   127b4:	09600793          	li	a5,150
   127b8:	40e787b3          	sub	a5,a5,a4
   127bc:	00f55533          	srl	a0,a0,a5
   127c0:	fe9ff06f          	j	127a8 <__fixsfsi+0x4c>
   127c4:	00000513          	li	a0,0
   127c8:	00008067          	ret

000127cc <__floatsisf>:
   127cc:	ff010113          	addi	sp,sp,-16
   127d0:	00112623          	sw	ra,12(sp)
   127d4:	00812423          	sw	s0,8(sp)
   127d8:	00912223          	sw	s1,4(sp)
   127dc:	0e050463          	beqz	a0,128c4 <__floatsisf+0xf8>
   127e0:	41f55793          	srai	a5,a0,0x1f
   127e4:	00a7c433          	xor	s0,a5,a0
   127e8:	40f40433          	sub	s0,s0,a5
   127ec:	01f55493          	srli	s1,a0,0x1f
   127f0:	00040513          	mv	a0,s0
   127f4:	0e4000ef          	jal	128d8 <__clzsi2>
   127f8:	09e00793          	li	a5,158
   127fc:	00050693          	mv	a3,a0
   12800:	40a78533          	sub	a0,a5,a0
   12804:	00700793          	li	a5,7
   12808:	04d7d063          	bge	a5,a3,12848 <__floatsisf+0x7c>
   1280c:	00800793          	li	a5,8
   12810:	0cf68063          	beq	a3,a5,128d0 <__floatsisf+0x104>
   12814:	ff868693          	addi	a3,a3,-8 # 3fffff8 <__BSS_END__+0x3fea6d0>
   12818:	00d41433          	sll	s0,s0,a3
   1281c:	00941413          	slli	s0,s0,0x9
   12820:	00945413          	srli	s0,s0,0x9
   12824:	01751513          	slli	a0,a0,0x17
   12828:	00c12083          	lw	ra,12(sp)
   1282c:	00856533          	or	a0,a0,s0
   12830:	00812403          	lw	s0,8(sp)
   12834:	01f49493          	slli	s1,s1,0x1f
   12838:	00956533          	or	a0,a0,s1
   1283c:	00412483          	lw	s1,4(sp)
   12840:	01010113          	addi	sp,sp,16
   12844:	00008067          	ret
   12848:	00400793          	li	a5,4
   1284c:	00500713          	li	a4,5
   12850:	06d7c263          	blt	a5,a3,128b4 <__floatsisf+0xe8>
   12854:	01b68793          	addi	a5,a3,27
   12858:	00f417b3          	sll	a5,s0,a5
   1285c:	40d70733          	sub	a4,a4,a3
   12860:	00f037b3          	snez	a5,a5
   12864:	00e45433          	srl	s0,s0,a4
   12868:	0087e433          	or	s0,a5,s0
   1286c:	fc000737          	lui	a4,0xfc000
   12870:	fff70713          	addi	a4,a4,-1 # fbffffff <__BSS_END__+0xfbfea6d7>
   12874:	00747793          	andi	a5,s0,7
   12878:	00e47733          	and	a4,s0,a4
   1287c:	02078863          	beqz	a5,128ac <__floatsisf+0xe0>
   12880:	00f47413          	andi	s0,s0,15
   12884:	00400793          	li	a5,4
   12888:	02f40263          	beq	s0,a5,128ac <__floatsisf+0xe0>
   1288c:	00f70733          	add	a4,a4,a5
   12890:	00571793          	slli	a5,a4,0x5
   12894:	0007dc63          	bgez	a5,128ac <__floatsisf+0xe0>
   12898:	fc0007b7          	lui	a5,0xfc000
   1289c:	fff78793          	addi	a5,a5,-1 # fbffffff <__BSS_END__+0xfbfea6d7>
   128a0:	00f77733          	and	a4,a4,a5
   128a4:	09f00793          	li	a5,159
   128a8:	40d78533          	sub	a0,a5,a3
   128ac:	00375413          	srli	s0,a4,0x3
   128b0:	f6dff06f          	j	1281c <__floatsisf+0x50>
   128b4:	fae68ce3          	beq	a3,a4,1286c <__floatsisf+0xa0>
   128b8:	ffb68793          	addi	a5,a3,-5
   128bc:	00f41433          	sll	s0,s0,a5
   128c0:	fadff06f          	j	1286c <__floatsisf+0xa0>
   128c4:	00000493          	li	s1,0
   128c8:	00000413          	li	s0,0
   128cc:	f51ff06f          	j	1281c <__floatsisf+0x50>
   128d0:	09600513          	li	a0,150
   128d4:	f49ff06f          	j	1281c <__floatsisf+0x50>

000128d8 <__clzsi2>:
   128d8:	000107b7          	lui	a5,0x10
   128dc:	02f57a63          	bgeu	a0,a5,12910 <__clzsi2+0x38>
   128e0:	10053793          	sltiu	a5,a0,256
   128e4:	0017b793          	seqz	a5,a5
   128e8:	00379793          	slli	a5,a5,0x3
   128ec:	00015737          	lui	a4,0x15
   128f0:	00f55533          	srl	a0,a0,a5
   128f4:	9b870713          	addi	a4,a4,-1608 # 149b8 <__clz_tab>
   128f8:	00a70733          	add	a4,a4,a0
   128fc:	00074503          	lbu	a0,0(a4)
   12900:	02000693          	li	a3,32
   12904:	40f686b3          	sub	a3,a3,a5
   12908:	40a68533          	sub	a0,a3,a0
   1290c:	00008067          	ret
   12910:	01000737          	lui	a4,0x1000
   12914:	01800793          	li	a5,24
   12918:	fce57ae3          	bgeu	a0,a4,128ec <__clzsi2+0x14>
   1291c:	01000793          	li	a5,16
   12920:	fcdff06f          	j	128ec <__clzsi2+0x14>

00012924 <__fp_lock>:
   12924:	00000513          	li	a0,0
   12928:	00008067          	ret

0001292c <stdio_exit_handler>:
   1292c:	00015637          	lui	a2,0x15
   12930:	000145b7          	lui	a1,0x14
   12934:	00015537          	lui	a0,0x15
   12938:	01060613          	addi	a2,a2,16 # 15010 <__sglue>
   1293c:	1dc58593          	addi	a1,a1,476 # 141dc <_fclose_r>
   12940:	02050513          	addi	a0,a0,32 # 15020 <_impure_data>
   12944:	34c0006f          	j	12c90 <_fwalk_sglue>

00012948 <cleanup_stdio>:
   12948:	00452583          	lw	a1,4(a0)
   1294c:	ff010113          	addi	sp,sp,-16
   12950:	00812423          	sw	s0,8(sp)
   12954:	00112623          	sw	ra,12(sp)
   12958:	e2818793          	addi	a5,gp,-472 # 15638 <__sf>
   1295c:	00050413          	mv	s0,a0
   12960:	00f58463          	beq	a1,a5,12968 <cleanup_stdio+0x20>
   12964:	079010ef          	jal	141dc <_fclose_r>
   12968:	00842583          	lw	a1,8(s0)
   1296c:	e9018793          	addi	a5,gp,-368 # 156a0 <__sf+0x68>
   12970:	00f58663          	beq	a1,a5,1297c <cleanup_stdio+0x34>
   12974:	00040513          	mv	a0,s0
   12978:	065010ef          	jal	141dc <_fclose_r>
   1297c:	00c42583          	lw	a1,12(s0)
   12980:	ef818793          	addi	a5,gp,-264 # 15708 <__sf+0xd0>
   12984:	00f58c63          	beq	a1,a5,1299c <cleanup_stdio+0x54>
   12988:	00040513          	mv	a0,s0
   1298c:	00812403          	lw	s0,8(sp)
   12990:	00c12083          	lw	ra,12(sp)
   12994:	01010113          	addi	sp,sp,16
   12998:	0450106f          	j	141dc <_fclose_r>
   1299c:	00c12083          	lw	ra,12(sp)
   129a0:	00812403          	lw	s0,8(sp)
   129a4:	01010113          	addi	sp,sp,16
   129a8:	00008067          	ret

000129ac <__fp_unlock>:
   129ac:	00000513          	li	a0,0
   129b0:	00008067          	ret

000129b4 <global_stdio_init.part.0>:
   129b4:	fe010113          	addi	sp,sp,-32
   129b8:	000137b7          	lui	a5,0x13
   129bc:	00812c23          	sw	s0,24(sp)
   129c0:	92c78793          	addi	a5,a5,-1748 # 1292c <stdio_exit_handler>
   129c4:	e2818413          	addi	s0,gp,-472 # 15638 <__sf>
   129c8:	00112e23          	sw	ra,28(sp)
   129cc:	00912a23          	sw	s1,20(sp)
   129d0:	01212823          	sw	s2,16(sp)
   129d4:	01312623          	sw	s3,12(sp)
   129d8:	01412423          	sw	s4,8(sp)
   129dc:	def1a823          	sw	a5,-528(gp) # 15600 <__stdio_exit_handler>
   129e0:	00800613          	li	a2,8
   129e4:	00400793          	li	a5,4
   129e8:	00000593          	li	a1,0
   129ec:	e8418513          	addi	a0,gp,-380 # 15694 <__sf+0x5c>
   129f0:	00f42623          	sw	a5,12(s0)
   129f4:	00042023          	sw	zero,0(s0)
   129f8:	00042223          	sw	zero,4(s0)
   129fc:	00042423          	sw	zero,8(s0)
   12a00:	06042223          	sw	zero,100(s0)
   12a04:	00042823          	sw	zero,16(s0)
   12a08:	00042a23          	sw	zero,20(s0)
   12a0c:	00042c23          	sw	zero,24(s0)
   12a10:	7a0000ef          	jal	131b0 <memset>
   12a14:	00013a37          	lui	s4,0x13
   12a18:	000139b7          	lui	s3,0x13
   12a1c:	00013937          	lui	s2,0x13
   12a20:	000134b7          	lui	s1,0x13
   12a24:	000107b7          	lui	a5,0x10
   12a28:	d44a0a13          	addi	s4,s4,-700 # 12d44 <__sread>
   12a2c:	da898993          	addi	s3,s3,-600 # 12da8 <__swrite>
   12a30:	e3090913          	addi	s2,s2,-464 # 12e30 <__sseek>
   12a34:	e9448493          	addi	s1,s1,-364 # 12e94 <__sclose>
   12a38:	00978793          	addi	a5,a5,9 # 10009 <exit-0xab>
   12a3c:	00800613          	li	a2,8
   12a40:	00000593          	li	a1,0
   12a44:	eec18513          	addi	a0,gp,-276 # 156fc <__sf+0xc4>
   12a48:	06f42a23          	sw	a5,116(s0)
   12a4c:	03442023          	sw	s4,32(s0)
   12a50:	03342223          	sw	s3,36(s0)
   12a54:	03242423          	sw	s2,40(s0)
   12a58:	02942623          	sw	s1,44(s0)
   12a5c:	00842e23          	sw	s0,28(s0)
   12a60:	06042423          	sw	zero,104(s0)
   12a64:	06042623          	sw	zero,108(s0)
   12a68:	06042823          	sw	zero,112(s0)
   12a6c:	0c042623          	sw	zero,204(s0)
   12a70:	06042c23          	sw	zero,120(s0)
   12a74:	06042e23          	sw	zero,124(s0)
   12a78:	08042023          	sw	zero,128(s0)
   12a7c:	734000ef          	jal	131b0 <memset>
   12a80:	000207b7          	lui	a5,0x20
   12a84:	01278793          	addi	a5,a5,18 # 20012 <__BSS_END__+0xa6ea>
   12a88:	e9018713          	addi	a4,gp,-368 # 156a0 <__sf+0x68>
   12a8c:	f5418513          	addi	a0,gp,-172 # 15764 <__sf+0x12c>
   12a90:	00800613          	li	a2,8
   12a94:	00000593          	li	a1,0
   12a98:	09442423          	sw	s4,136(s0)
   12a9c:	09342623          	sw	s3,140(s0)
   12aa0:	09242823          	sw	s2,144(s0)
   12aa4:	08942a23          	sw	s1,148(s0)
   12aa8:	0cf42e23          	sw	a5,220(s0)
   12aac:	0c042823          	sw	zero,208(s0)
   12ab0:	0c042a23          	sw	zero,212(s0)
   12ab4:	0c042c23          	sw	zero,216(s0)
   12ab8:	12042a23          	sw	zero,308(s0)
   12abc:	0e042023          	sw	zero,224(s0)
   12ac0:	0e042223          	sw	zero,228(s0)
   12ac4:	0e042423          	sw	zero,232(s0)
   12ac8:	08e42223          	sw	a4,132(s0)
   12acc:	6e4000ef          	jal	131b0 <memset>
   12ad0:	ef818793          	addi	a5,gp,-264 # 15708 <__sf+0xd0>
   12ad4:	0f442823          	sw	s4,240(s0)
   12ad8:	0f342a23          	sw	s3,244(s0)
   12adc:	0f242c23          	sw	s2,248(s0)
   12ae0:	0e942e23          	sw	s1,252(s0)
   12ae4:	01c12083          	lw	ra,28(sp)
   12ae8:	0ef42623          	sw	a5,236(s0)
   12aec:	01812403          	lw	s0,24(sp)
   12af0:	01412483          	lw	s1,20(sp)
   12af4:	01012903          	lw	s2,16(sp)
   12af8:	00c12983          	lw	s3,12(sp)
   12afc:	00812a03          	lw	s4,8(sp)
   12b00:	02010113          	addi	sp,sp,32
   12b04:	00008067          	ret

00012b08 <__sfp>:
   12b08:	df01a783          	lw	a5,-528(gp) # 15600 <__stdio_exit_handler>
   12b0c:	fe010113          	addi	sp,sp,-32
   12b10:	00912a23          	sw	s1,20(sp)
   12b14:	00112e23          	sw	ra,28(sp)
   12b18:	00812c23          	sw	s0,24(sp)
   12b1c:	00050493          	mv	s1,a0
   12b20:	0e078e63          	beqz	a5,12c1c <__sfp+0x114>
   12b24:	00015837          	lui	a6,0x15
   12b28:	01080813          	addi	a6,a6,16 # 15010 <__sglue>
   12b2c:	fff00693          	li	a3,-1
   12b30:	00482783          	lw	a5,4(a6)
   12b34:	fff78793          	addi	a5,a5,-1
   12b38:	0807c063          	bltz	a5,12bb8 <__sfp+0xb0>
   12b3c:	00882403          	lw	s0,8(a6)
   12b40:	00c0006f          	j	12b4c <__sfp+0x44>
   12b44:	06840413          	addi	s0,s0,104
   12b48:	06d78863          	beq	a5,a3,12bb8 <__sfp+0xb0>
   12b4c:	00c41703          	lh	a4,12(s0)
   12b50:	fff78793          	addi	a5,a5,-1
   12b54:	fe0718e3          	bnez	a4,12b44 <__sfp+0x3c>
   12b58:	ffff07b7          	lui	a5,0xffff0
   12b5c:	00178793          	addi	a5,a5,1 # ffff0001 <__BSS_END__+0xfffda6d9>
   12b60:	00f42623          	sw	a5,12(s0)
   12b64:	06042223          	sw	zero,100(s0)
   12b68:	00042023          	sw	zero,0(s0)
   12b6c:	00042423          	sw	zero,8(s0)
   12b70:	00042223          	sw	zero,4(s0)
   12b74:	00042823          	sw	zero,16(s0)
   12b78:	00042a23          	sw	zero,20(s0)
   12b7c:	00042c23          	sw	zero,24(s0)
   12b80:	00800613          	li	a2,8
   12b84:	00000593          	li	a1,0
   12b88:	05c40513          	addi	a0,s0,92
   12b8c:	624000ef          	jal	131b0 <memset>
   12b90:	02042823          	sw	zero,48(s0)
   12b94:	02042a23          	sw	zero,52(s0)
   12b98:	04042223          	sw	zero,68(s0)
   12b9c:	04042423          	sw	zero,72(s0)
   12ba0:	01c12083          	lw	ra,28(sp)
   12ba4:	00040513          	mv	a0,s0
   12ba8:	01812403          	lw	s0,24(sp)
   12bac:	01412483          	lw	s1,20(sp)
   12bb0:	02010113          	addi	sp,sp,32
   12bb4:	00008067          	ret
   12bb8:	00082403          	lw	s0,0(a6)
   12bbc:	00040663          	beqz	s0,12bc8 <__sfp+0xc0>
   12bc0:	00040813          	mv	a6,s0
   12bc4:	f6dff06f          	j	12b30 <__sfp+0x28>
   12bc8:	1ac00593          	li	a1,428
   12bcc:	00048513          	mv	a0,s1
   12bd0:	01012623          	sw	a6,12(sp)
   12bd4:	589000ef          	jal	1395c <_malloc_r>
   12bd8:	00c12803          	lw	a6,12(sp)
   12bdc:	00050413          	mv	s0,a0
   12be0:	04050263          	beqz	a0,12c24 <__sfp+0x11c>
   12be4:	00400793          	li	a5,4
   12be8:	00f52223          	sw	a5,4(a0)
   12bec:	00c50513          	addi	a0,a0,12
   12bf0:	00042023          	sw	zero,0(s0)
   12bf4:	00a42423          	sw	a0,8(s0)
   12bf8:	1a000613          	li	a2,416
   12bfc:	00000593          	li	a1,0
   12c00:	01012623          	sw	a6,12(sp)
   12c04:	5ac000ef          	jal	131b0 <memset>
   12c08:	00c12803          	lw	a6,12(sp)
   12c0c:	fff00693          	li	a3,-1
   12c10:	00882023          	sw	s0,0(a6)
   12c14:	00040813          	mv	a6,s0
   12c18:	f19ff06f          	j	12b30 <__sfp+0x28>
   12c1c:	d99ff0ef          	jal	129b4 <global_stdio_init.part.0>
   12c20:	f05ff06f          	j	12b24 <__sfp+0x1c>
   12c24:	00082023          	sw	zero,0(a6)
   12c28:	00c00793          	li	a5,12
   12c2c:	00f4a023          	sw	a5,0(s1)
   12c30:	f71ff06f          	j	12ba0 <__sfp+0x98>

00012c34 <__sinit>:
   12c34:	03452783          	lw	a5,52(a0)
   12c38:	00078463          	beqz	a5,12c40 <__sinit+0xc>
   12c3c:	00008067          	ret
   12c40:	000137b7          	lui	a5,0x13
   12c44:	df01a703          	lw	a4,-528(gp) # 15600 <__stdio_exit_handler>
   12c48:	94878793          	addi	a5,a5,-1720 # 12948 <cleanup_stdio>
   12c4c:	02f52a23          	sw	a5,52(a0)
   12c50:	fe0716e3          	bnez	a4,12c3c <__sinit+0x8>
   12c54:	d61ff06f          	j	129b4 <global_stdio_init.part.0>

00012c58 <__sfp_lock_acquire>:
   12c58:	00008067          	ret

00012c5c <__sfp_lock_release>:
   12c5c:	00008067          	ret

00012c60 <__fp_lock_all>:
   12c60:	00015637          	lui	a2,0x15
   12c64:	000135b7          	lui	a1,0x13
   12c68:	01060613          	addi	a2,a2,16 # 15010 <__sglue>
   12c6c:	92458593          	addi	a1,a1,-1756 # 12924 <__fp_lock>
   12c70:	00000513          	li	a0,0
   12c74:	01c0006f          	j	12c90 <_fwalk_sglue>

00012c78 <__fp_unlock_all>:
   12c78:	00015637          	lui	a2,0x15
   12c7c:	000135b7          	lui	a1,0x13
   12c80:	01060613          	addi	a2,a2,16 # 15010 <__sglue>
   12c84:	9ac58593          	addi	a1,a1,-1620 # 129ac <__fp_unlock>
   12c88:	00000513          	li	a0,0
   12c8c:	0040006f          	j	12c90 <_fwalk_sglue>

00012c90 <_fwalk_sglue>:
   12c90:	fd010113          	addi	sp,sp,-48
   12c94:	03212023          	sw	s2,32(sp)
   12c98:	01312e23          	sw	s3,28(sp)
   12c9c:	01412c23          	sw	s4,24(sp)
   12ca0:	01512a23          	sw	s5,20(sp)
   12ca4:	01612823          	sw	s6,16(sp)
   12ca8:	01712623          	sw	s7,12(sp)
   12cac:	02112623          	sw	ra,44(sp)
   12cb0:	02812423          	sw	s0,40(sp)
   12cb4:	02912223          	sw	s1,36(sp)
   12cb8:	00060a93          	mv	s5,a2
   12cbc:	00050b13          	mv	s6,a0
   12cc0:	00058b93          	mv	s7,a1
   12cc4:	00000a13          	li	s4,0
   12cc8:	00100993          	li	s3,1
   12ccc:	fff00913          	li	s2,-1
   12cd0:	004aa483          	lw	s1,4(s5)
   12cd4:	fff48493          	addi	s1,s1,-1
   12cd8:	0204ca63          	bltz	s1,12d0c <_fwalk_sglue+0x7c>
   12cdc:	008aa403          	lw	s0,8(s5)
   12ce0:	00c45783          	lhu	a5,12(s0)
   12ce4:	00f9fe63          	bgeu	s3,a5,12d00 <_fwalk_sglue+0x70>
   12ce8:	00e41783          	lh	a5,14(s0)
   12cec:	00040593          	mv	a1,s0
   12cf0:	000b0513          	mv	a0,s6
   12cf4:	01278663          	beq	a5,s2,12d00 <_fwalk_sglue+0x70>
   12cf8:	000b80e7          	jalr	s7
   12cfc:	00aa6a33          	or	s4,s4,a0
   12d00:	fff48493          	addi	s1,s1,-1
   12d04:	06840413          	addi	s0,s0,104
   12d08:	fd249ce3          	bne	s1,s2,12ce0 <_fwalk_sglue+0x50>
   12d0c:	000aaa83          	lw	s5,0(s5)
   12d10:	fc0a90e3          	bnez	s5,12cd0 <_fwalk_sglue+0x40>
   12d14:	02c12083          	lw	ra,44(sp)
   12d18:	02812403          	lw	s0,40(sp)
   12d1c:	02412483          	lw	s1,36(sp)
   12d20:	02012903          	lw	s2,32(sp)
   12d24:	01c12983          	lw	s3,28(sp)
   12d28:	01412a83          	lw	s5,20(sp)
   12d2c:	01012b03          	lw	s6,16(sp)
   12d30:	00c12b83          	lw	s7,12(sp)
   12d34:	000a0513          	mv	a0,s4
   12d38:	01812a03          	lw	s4,24(sp)
   12d3c:	03010113          	addi	sp,sp,48
   12d40:	00008067          	ret

00012d44 <__sread>:
   12d44:	ff010113          	addi	sp,sp,-16
   12d48:	00812423          	sw	s0,8(sp)
   12d4c:	00058413          	mv	s0,a1
   12d50:	00e59583          	lh	a1,14(a1)
   12d54:	00112623          	sw	ra,12(sp)
   12d58:	2ec000ef          	jal	13044 <_read_r>
   12d5c:	02054063          	bltz	a0,12d7c <__sread+0x38>
   12d60:	05042783          	lw	a5,80(s0)
   12d64:	00c12083          	lw	ra,12(sp)
   12d68:	00a787b3          	add	a5,a5,a0
   12d6c:	04f42823          	sw	a5,80(s0)
   12d70:	00812403          	lw	s0,8(sp)
   12d74:	01010113          	addi	sp,sp,16
   12d78:	00008067          	ret
   12d7c:	00c45783          	lhu	a5,12(s0)
   12d80:	fffff737          	lui	a4,0xfffff
   12d84:	fff70713          	addi	a4,a4,-1 # ffffefff <__BSS_END__+0xfffe96d7>
   12d88:	00e7f7b3          	and	a5,a5,a4
   12d8c:	00c12083          	lw	ra,12(sp)
   12d90:	00f41623          	sh	a5,12(s0)
   12d94:	00812403          	lw	s0,8(sp)
   12d98:	01010113          	addi	sp,sp,16
   12d9c:	00008067          	ret

00012da0 <__seofread>:
   12da0:	00000513          	li	a0,0
   12da4:	00008067          	ret

00012da8 <__swrite>:
   12da8:	00c59783          	lh	a5,12(a1)
   12dac:	fe010113          	addi	sp,sp,-32
   12db0:	00068313          	mv	t1,a3
   12db4:	00112e23          	sw	ra,28(sp)
   12db8:	1007f693          	andi	a3,a5,256
   12dbc:	00058713          	mv	a4,a1
   12dc0:	00060893          	mv	a7,a2
   12dc4:	00050813          	mv	a6,a0
   12dc8:	02069863          	bnez	a3,12df8 <__swrite+0x50>
   12dcc:	fffff6b7          	lui	a3,0xfffff
   12dd0:	fff68693          	addi	a3,a3,-1 # ffffefff <__BSS_END__+0xfffe96d7>
   12dd4:	01c12083          	lw	ra,28(sp)
   12dd8:	00d7f7b3          	and	a5,a5,a3
   12ddc:	00e71583          	lh	a1,14(a4)
   12de0:	00f71623          	sh	a5,12(a4)
   12de4:	00030693          	mv	a3,t1
   12de8:	00088613          	mv	a2,a7
   12dec:	00080513          	mv	a0,a6
   12df0:	02010113          	addi	sp,sp,32
   12df4:	2b80006f          	j	130ac <_write_r>
   12df8:	00e59583          	lh	a1,14(a1)
   12dfc:	00c12423          	sw	a2,8(sp)
   12e00:	00200693          	li	a3,2
   12e04:	00000613          	li	a2,0
   12e08:	00612623          	sw	t1,12(sp)
   12e0c:	00e12023          	sw	a4,0(sp)
   12e10:	00a12223          	sw	a0,4(sp)
   12e14:	1c8000ef          	jal	12fdc <_lseek_r>
   12e18:	00012703          	lw	a4,0(sp)
   12e1c:	00c12303          	lw	t1,12(sp)
   12e20:	00812883          	lw	a7,8(sp)
   12e24:	00c71783          	lh	a5,12(a4)
   12e28:	00412803          	lw	a6,4(sp)
   12e2c:	fa1ff06f          	j	12dcc <__swrite+0x24>

00012e30 <__sseek>:
   12e30:	ff010113          	addi	sp,sp,-16
   12e34:	00812423          	sw	s0,8(sp)
   12e38:	00058413          	mv	s0,a1
   12e3c:	00e59583          	lh	a1,14(a1)
   12e40:	00112623          	sw	ra,12(sp)
   12e44:	198000ef          	jal	12fdc <_lseek_r>
   12e48:	fff00713          	li	a4,-1
   12e4c:	00c41783          	lh	a5,12(s0)
   12e50:	02e50263          	beq	a0,a4,12e74 <__sseek+0x44>
   12e54:	00001737          	lui	a4,0x1
   12e58:	00e7e7b3          	or	a5,a5,a4
   12e5c:	00c12083          	lw	ra,12(sp)
   12e60:	04a42823          	sw	a0,80(s0)
   12e64:	00f41623          	sh	a5,12(s0)
   12e68:	00812403          	lw	s0,8(sp)
   12e6c:	01010113          	addi	sp,sp,16
   12e70:	00008067          	ret
   12e74:	80050713          	addi	a4,a0,-2048
   12e78:	80070713          	addi	a4,a4,-2048 # 800 <exit-0xf8b4>
   12e7c:	00e7f7b3          	and	a5,a5,a4
   12e80:	00c12083          	lw	ra,12(sp)
   12e84:	00f41623          	sh	a5,12(s0)
   12e88:	00812403          	lw	s0,8(sp)
   12e8c:	01010113          	addi	sp,sp,16
   12e90:	00008067          	ret

00012e94 <__sclose>:
   12e94:	00e59583          	lh	a1,14(a1)
   12e98:	0040006f          	j	12e9c <_close_r>

00012e9c <_close_r>:
   12e9c:	ff010113          	addi	sp,sp,-16
   12ea0:	00812423          	sw	s0,8(sp)
   12ea4:	00912223          	sw	s1,4(sp)
   12ea8:	00050493          	mv	s1,a0
   12eac:	00058513          	mv	a0,a1
   12eb0:	00112623          	sw	ra,12(sp)
   12eb4:	de01aa23          	sw	zero,-524(gp) # 15604 <errno>
   12eb8:	0d5010ef          	jal	1478c <_close>
   12ebc:	fff00793          	li	a5,-1
   12ec0:	00f50c63          	beq	a0,a5,12ed8 <_close_r+0x3c>
   12ec4:	00c12083          	lw	ra,12(sp)
   12ec8:	00812403          	lw	s0,8(sp)
   12ecc:	00412483          	lw	s1,4(sp)
   12ed0:	01010113          	addi	sp,sp,16
   12ed4:	00008067          	ret
   12ed8:	df41a783          	lw	a5,-524(gp) # 15604 <errno>
   12edc:	fe0784e3          	beqz	a5,12ec4 <_close_r+0x28>
   12ee0:	00c12083          	lw	ra,12(sp)
   12ee4:	00812403          	lw	s0,8(sp)
   12ee8:	00f4a023          	sw	a5,0(s1)
   12eec:	00412483          	lw	s1,4(sp)
   12ef0:	01010113          	addi	sp,sp,16
   12ef4:	00008067          	ret

00012ef8 <_reclaim_reent>:
   12ef8:	ddc1a783          	lw	a5,-548(gp) # 155ec <_impure_ptr>
   12efc:	0ca78e63          	beq	a5,a0,12fd8 <_reclaim_reent+0xe0>
   12f00:	04452583          	lw	a1,68(a0)
   12f04:	fe010113          	addi	sp,sp,-32
   12f08:	00912a23          	sw	s1,20(sp)
   12f0c:	00112e23          	sw	ra,28(sp)
   12f10:	00812c23          	sw	s0,24(sp)
   12f14:	00050493          	mv	s1,a0
   12f18:	04058863          	beqz	a1,12f68 <_reclaim_reent+0x70>
   12f1c:	01212823          	sw	s2,16(sp)
   12f20:	01312623          	sw	s3,12(sp)
   12f24:	00000913          	li	s2,0
   12f28:	08000993          	li	s3,128
   12f2c:	012587b3          	add	a5,a1,s2
   12f30:	0007a403          	lw	s0,0(a5)
   12f34:	00040e63          	beqz	s0,12f50 <_reclaim_reent+0x58>
   12f38:	00040593          	mv	a1,s0
   12f3c:	00042403          	lw	s0,0(s0)
   12f40:	00048513          	mv	a0,s1
   12f44:	730000ef          	jal	13674 <_free_r>
   12f48:	fe0418e3          	bnez	s0,12f38 <_reclaim_reent+0x40>
   12f4c:	0444a583          	lw	a1,68(s1)
   12f50:	00490913          	addi	s2,s2,4
   12f54:	fd391ce3          	bne	s2,s3,12f2c <_reclaim_reent+0x34>
   12f58:	00048513          	mv	a0,s1
   12f5c:	718000ef          	jal	13674 <_free_r>
   12f60:	01012903          	lw	s2,16(sp)
   12f64:	00c12983          	lw	s3,12(sp)
   12f68:	0384a583          	lw	a1,56(s1)
   12f6c:	00058663          	beqz	a1,12f78 <_reclaim_reent+0x80>
   12f70:	00048513          	mv	a0,s1
   12f74:	700000ef          	jal	13674 <_free_r>
   12f78:	0404a403          	lw	s0,64(s1)
   12f7c:	00040c63          	beqz	s0,12f94 <_reclaim_reent+0x9c>
   12f80:	00040593          	mv	a1,s0
   12f84:	00042403          	lw	s0,0(s0)
   12f88:	00048513          	mv	a0,s1
   12f8c:	6e8000ef          	jal	13674 <_free_r>
   12f90:	fe0418e3          	bnez	s0,12f80 <_reclaim_reent+0x88>
   12f94:	04c4a583          	lw	a1,76(s1)
   12f98:	00058663          	beqz	a1,12fa4 <_reclaim_reent+0xac>
   12f9c:	00048513          	mv	a0,s1
   12fa0:	6d4000ef          	jal	13674 <_free_r>
   12fa4:	0344a783          	lw	a5,52(s1)
   12fa8:	00078e63          	beqz	a5,12fc4 <_reclaim_reent+0xcc>
   12fac:	01812403          	lw	s0,24(sp)
   12fb0:	01c12083          	lw	ra,28(sp)
   12fb4:	00048513          	mv	a0,s1
   12fb8:	01412483          	lw	s1,20(sp)
   12fbc:	02010113          	addi	sp,sp,32
   12fc0:	00078067          	jr	a5
   12fc4:	01c12083          	lw	ra,28(sp)
   12fc8:	01812403          	lw	s0,24(sp)
   12fcc:	01412483          	lw	s1,20(sp)
   12fd0:	02010113          	addi	sp,sp,32
   12fd4:	00008067          	ret
   12fd8:	00008067          	ret

00012fdc <_lseek_r>:
   12fdc:	ff010113          	addi	sp,sp,-16
   12fe0:	00058793          	mv	a5,a1
   12fe4:	00812423          	sw	s0,8(sp)
   12fe8:	00912223          	sw	s1,4(sp)
   12fec:	00060593          	mv	a1,a2
   12ff0:	00050493          	mv	s1,a0
   12ff4:	00068613          	mv	a2,a3
   12ff8:	00078513          	mv	a0,a5
   12ffc:	00112623          	sw	ra,12(sp)
   13000:	de01aa23          	sw	zero,-524(gp) # 15604 <errno>
   13004:	7f8010ef          	jal	147fc <_lseek>
   13008:	fff00793          	li	a5,-1
   1300c:	00f50c63          	beq	a0,a5,13024 <_lseek_r+0x48>
   13010:	00c12083          	lw	ra,12(sp)
   13014:	00812403          	lw	s0,8(sp)
   13018:	00412483          	lw	s1,4(sp)
   1301c:	01010113          	addi	sp,sp,16
   13020:	00008067          	ret
   13024:	df41a783          	lw	a5,-524(gp) # 15604 <errno>
   13028:	fe0784e3          	beqz	a5,13010 <_lseek_r+0x34>
   1302c:	00c12083          	lw	ra,12(sp)
   13030:	00812403          	lw	s0,8(sp)
   13034:	00f4a023          	sw	a5,0(s1)
   13038:	00412483          	lw	s1,4(sp)
   1303c:	01010113          	addi	sp,sp,16
   13040:	00008067          	ret

00013044 <_read_r>:
   13044:	ff010113          	addi	sp,sp,-16
   13048:	00058793          	mv	a5,a1
   1304c:	00812423          	sw	s0,8(sp)
   13050:	00912223          	sw	s1,4(sp)
   13054:	00060593          	mv	a1,a2
   13058:	00050493          	mv	s1,a0
   1305c:	00068613          	mv	a2,a3
   13060:	00078513          	mv	a0,a5
   13064:	00112623          	sw	ra,12(sp)
   13068:	de01aa23          	sw	zero,-524(gp) # 15604 <errno>
   1306c:	7d0010ef          	jal	1483c <_read>
   13070:	fff00793          	li	a5,-1
   13074:	00f50c63          	beq	a0,a5,1308c <_read_r+0x48>
   13078:	00c12083          	lw	ra,12(sp)
   1307c:	00812403          	lw	s0,8(sp)
   13080:	00412483          	lw	s1,4(sp)
   13084:	01010113          	addi	sp,sp,16
   13088:	00008067          	ret
   1308c:	df41a783          	lw	a5,-524(gp) # 15604 <errno>
   13090:	fe0784e3          	beqz	a5,13078 <_read_r+0x34>
   13094:	00c12083          	lw	ra,12(sp)
   13098:	00812403          	lw	s0,8(sp)
   1309c:	00f4a023          	sw	a5,0(s1)
   130a0:	00412483          	lw	s1,4(sp)
   130a4:	01010113          	addi	sp,sp,16
   130a8:	00008067          	ret

000130ac <_write_r>:
   130ac:	ff010113          	addi	sp,sp,-16
   130b0:	00058793          	mv	a5,a1
   130b4:	00812423          	sw	s0,8(sp)
   130b8:	00912223          	sw	s1,4(sp)
   130bc:	00060593          	mv	a1,a2
   130c0:	00050493          	mv	s1,a0
   130c4:	00068613          	mv	a2,a3
   130c8:	00078513          	mv	a0,a5
   130cc:	00112623          	sw	ra,12(sp)
   130d0:	de01aa23          	sw	zero,-524(gp) # 15604 <errno>
   130d4:	021010ef          	jal	148f4 <_write>
   130d8:	fff00793          	li	a5,-1
   130dc:	00f50c63          	beq	a0,a5,130f4 <_write_r+0x48>
   130e0:	00c12083          	lw	ra,12(sp)
   130e4:	00812403          	lw	s0,8(sp)
   130e8:	00412483          	lw	s1,4(sp)
   130ec:	01010113          	addi	sp,sp,16
   130f0:	00008067          	ret
   130f4:	df41a783          	lw	a5,-524(gp) # 15604 <errno>
   130f8:	fe0784e3          	beqz	a5,130e0 <_write_r+0x34>
   130fc:	00c12083          	lw	ra,12(sp)
   13100:	00812403          	lw	s0,8(sp)
   13104:	00f4a023          	sw	a5,0(s1)
   13108:	00412483          	lw	s1,4(sp)
   1310c:	01010113          	addi	sp,sp,16
   13110:	00008067          	ret

00013114 <__errno>:
   13114:	ddc1a503          	lw	a0,-548(gp) # 155ec <_impure_ptr>
   13118:	00008067          	ret

0001311c <__libc_init_array>:
   1311c:	ff010113          	addi	sp,sp,-16
   13120:	00812423          	sw	s0,8(sp)
   13124:	01212023          	sw	s2,0(sp)
   13128:	00015437          	lui	s0,0x15
   1312c:	00015937          	lui	s2,0x15
   13130:	00112623          	sw	ra,12(sp)
   13134:	00912223          	sw	s1,4(sp)
   13138:	00090913          	mv	s2,s2
   1313c:	00040413          	mv	s0,s0
   13140:	02890263          	beq	s2,s0,13164 <__libc_init_array+0x48>
   13144:	40890933          	sub	s2,s2,s0
   13148:	40295913          	srai	s2,s2,0x2
   1314c:	00000493          	li	s1,0
   13150:	00042783          	lw	a5,0(s0) # 15000 <__init_array_start>
   13154:	00148493          	addi	s1,s1,1
   13158:	00440413          	addi	s0,s0,4
   1315c:	000780e7          	jalr	a5
   13160:	ff24e8e3          	bltu	s1,s2,13150 <__libc_init_array+0x34>
   13164:	00015937          	lui	s2,0x15
   13168:	00015437          	lui	s0,0x15
   1316c:	00890913          	addi	s2,s2,8 # 15008 <__do_global_dtors_aux_fini_array_entry>
   13170:	00040413          	mv	s0,s0
   13174:	02890263          	beq	s2,s0,13198 <__libc_init_array+0x7c>
   13178:	40890933          	sub	s2,s2,s0
   1317c:	40295913          	srai	s2,s2,0x2
   13180:	00000493          	li	s1,0
   13184:	00042783          	lw	a5,0(s0) # 15000 <__init_array_start>
   13188:	00148493          	addi	s1,s1,1
   1318c:	00440413          	addi	s0,s0,4
   13190:	000780e7          	jalr	a5
   13194:	ff24e8e3          	bltu	s1,s2,13184 <__libc_init_array+0x68>
   13198:	00c12083          	lw	ra,12(sp)
   1319c:	00812403          	lw	s0,8(sp)
   131a0:	00412483          	lw	s1,4(sp)
   131a4:	00012903          	lw	s2,0(sp)
   131a8:	01010113          	addi	sp,sp,16
   131ac:	00008067          	ret

000131b0 <memset>:
   131b0:	00f00313          	li	t1,15
   131b4:	00050713          	mv	a4,a0
   131b8:	02c37e63          	bgeu	t1,a2,131f4 <memset+0x44>
   131bc:	00f77793          	andi	a5,a4,15
   131c0:	0a079063          	bnez	a5,13260 <memset+0xb0>
   131c4:	08059263          	bnez	a1,13248 <memset+0x98>
   131c8:	ff067693          	andi	a3,a2,-16
   131cc:	00f67613          	andi	a2,a2,15
   131d0:	00e686b3          	add	a3,a3,a4
   131d4:	00b72023          	sw	a1,0(a4)
   131d8:	00b72223          	sw	a1,4(a4)
   131dc:	00b72423          	sw	a1,8(a4)
   131e0:	00b72623          	sw	a1,12(a4)
   131e4:	01070713          	addi	a4,a4,16
   131e8:	fed766e3          	bltu	a4,a3,131d4 <memset+0x24>
   131ec:	00061463          	bnez	a2,131f4 <memset+0x44>
   131f0:	00008067          	ret
   131f4:	40c306b3          	sub	a3,t1,a2
   131f8:	00269693          	slli	a3,a3,0x2
   131fc:	00000297          	auipc	t0,0x0
   13200:	005686b3          	add	a3,a3,t0
   13204:	00c68067          	jr	12(a3)
   13208:	00b70723          	sb	a1,14(a4)
   1320c:	00b706a3          	sb	a1,13(a4)
   13210:	00b70623          	sb	a1,12(a4)
   13214:	00b705a3          	sb	a1,11(a4)
   13218:	00b70523          	sb	a1,10(a4)
   1321c:	00b704a3          	sb	a1,9(a4)
   13220:	00b70423          	sb	a1,8(a4)
   13224:	00b703a3          	sb	a1,7(a4)
   13228:	00b70323          	sb	a1,6(a4)
   1322c:	00b702a3          	sb	a1,5(a4)
   13230:	00b70223          	sb	a1,4(a4)
   13234:	00b701a3          	sb	a1,3(a4)
   13238:	00b70123          	sb	a1,2(a4)
   1323c:	00b700a3          	sb	a1,1(a4)
   13240:	00b70023          	sb	a1,0(a4)
   13244:	00008067          	ret
   13248:	0ff5f593          	zext.b	a1,a1
   1324c:	00859693          	slli	a3,a1,0x8
   13250:	00d5e5b3          	or	a1,a1,a3
   13254:	01059693          	slli	a3,a1,0x10
   13258:	00d5e5b3          	or	a1,a1,a3
   1325c:	f6dff06f          	j	131c8 <memset+0x18>
   13260:	00279693          	slli	a3,a5,0x2
   13264:	00000297          	auipc	t0,0x0
   13268:	005686b3          	add	a3,a3,t0
   1326c:	00008293          	mv	t0,ra
   13270:	fa0680e7          	jalr	-96(a3)
   13274:	00028093          	mv	ra,t0
   13278:	ff078793          	addi	a5,a5,-16
   1327c:	40f70733          	sub	a4,a4,a5
   13280:	00f60633          	add	a2,a2,a5
   13284:	f6c378e3          	bgeu	t1,a2,131f4 <memset+0x44>
   13288:	f3dff06f          	j	131c4 <memset+0x14>

0001328c <strcmp>:
   1328c:	00b56733          	or	a4,a0,a1
   13290:	fff00393          	li	t2,-1
   13294:	00377713          	andi	a4,a4,3
   13298:	10071063          	bnez	a4,13398 <strcmp+0x10c>
   1329c:	7f7f87b7          	lui	a5,0x7f7f8
   132a0:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__BSS_END__+0x7f7e2657>
   132a4:	00052603          	lw	a2,0(a0)
   132a8:	0005a683          	lw	a3,0(a1)
   132ac:	00f672b3          	and	t0,a2,a5
   132b0:	00f66333          	or	t1,a2,a5
   132b4:	00f282b3          	add	t0,t0,a5
   132b8:	0062e2b3          	or	t0,t0,t1
   132bc:	10729263          	bne	t0,t2,133c0 <strcmp+0x134>
   132c0:	08d61663          	bne	a2,a3,1334c <strcmp+0xc0>
   132c4:	00452603          	lw	a2,4(a0)
   132c8:	0045a683          	lw	a3,4(a1)
   132cc:	00f672b3          	and	t0,a2,a5
   132d0:	00f66333          	or	t1,a2,a5
   132d4:	00f282b3          	add	t0,t0,a5
   132d8:	0062e2b3          	or	t0,t0,t1
   132dc:	0c729e63          	bne	t0,t2,133b8 <strcmp+0x12c>
   132e0:	06d61663          	bne	a2,a3,1334c <strcmp+0xc0>
   132e4:	00852603          	lw	a2,8(a0)
   132e8:	0085a683          	lw	a3,8(a1)
   132ec:	00f672b3          	and	t0,a2,a5
   132f0:	00f66333          	or	t1,a2,a5
   132f4:	00f282b3          	add	t0,t0,a5
   132f8:	0062e2b3          	or	t0,t0,t1
   132fc:	0c729863          	bne	t0,t2,133cc <strcmp+0x140>
   13300:	04d61663          	bne	a2,a3,1334c <strcmp+0xc0>
   13304:	00c52603          	lw	a2,12(a0)
   13308:	00c5a683          	lw	a3,12(a1)
   1330c:	00f672b3          	and	t0,a2,a5
   13310:	00f66333          	or	t1,a2,a5
   13314:	00f282b3          	add	t0,t0,a5
   13318:	0062e2b3          	or	t0,t0,t1
   1331c:	0c729263          	bne	t0,t2,133e0 <strcmp+0x154>
   13320:	02d61663          	bne	a2,a3,1334c <strcmp+0xc0>
   13324:	01052603          	lw	a2,16(a0)
   13328:	0105a683          	lw	a3,16(a1)
   1332c:	00f672b3          	and	t0,a2,a5
   13330:	00f66333          	or	t1,a2,a5
   13334:	00f282b3          	add	t0,t0,a5
   13338:	0062e2b3          	or	t0,t0,t1
   1333c:	0a729c63          	bne	t0,t2,133f4 <strcmp+0x168>
   13340:	01450513          	addi	a0,a0,20
   13344:	01458593          	addi	a1,a1,20
   13348:	f4d60ee3          	beq	a2,a3,132a4 <strcmp+0x18>
   1334c:	01061713          	slli	a4,a2,0x10
   13350:	01069793          	slli	a5,a3,0x10
   13354:	00f71e63          	bne	a4,a5,13370 <strcmp+0xe4>
   13358:	01065713          	srli	a4,a2,0x10
   1335c:	0106d793          	srli	a5,a3,0x10
   13360:	40f70533          	sub	a0,a4,a5
   13364:	0ff57593          	zext.b	a1,a0
   13368:	02059063          	bnez	a1,13388 <strcmp+0xfc>
   1336c:	00008067          	ret
   13370:	01075713          	srli	a4,a4,0x10
   13374:	0107d793          	srli	a5,a5,0x10
   13378:	40f70533          	sub	a0,a4,a5
   1337c:	0ff57593          	zext.b	a1,a0
   13380:	00059463          	bnez	a1,13388 <strcmp+0xfc>
   13384:	00008067          	ret
   13388:	0ff77713          	zext.b	a4,a4
   1338c:	0ff7f793          	zext.b	a5,a5
   13390:	40f70533          	sub	a0,a4,a5
   13394:	00008067          	ret
   13398:	00054603          	lbu	a2,0(a0)
   1339c:	0005c683          	lbu	a3,0(a1)
   133a0:	00150513          	addi	a0,a0,1
   133a4:	00158593          	addi	a1,a1,1
   133a8:	00d61463          	bne	a2,a3,133b0 <strcmp+0x124>
   133ac:	fe0616e3          	bnez	a2,13398 <strcmp+0x10c>
   133b0:	40d60533          	sub	a0,a2,a3
   133b4:	00008067          	ret
   133b8:	00450513          	addi	a0,a0,4
   133bc:	00458593          	addi	a1,a1,4
   133c0:	fcd61ce3          	bne	a2,a3,13398 <strcmp+0x10c>
   133c4:	00000513          	li	a0,0
   133c8:	00008067          	ret
   133cc:	00850513          	addi	a0,a0,8
   133d0:	00858593          	addi	a1,a1,8
   133d4:	fcd612e3          	bne	a2,a3,13398 <strcmp+0x10c>
   133d8:	00000513          	li	a0,0
   133dc:	00008067          	ret
   133e0:	00c50513          	addi	a0,a0,12
   133e4:	00c58593          	addi	a1,a1,12
   133e8:	fad618e3          	bne	a2,a3,13398 <strcmp+0x10c>
   133ec:	00000513          	li	a0,0
   133f0:	00008067          	ret
   133f4:	01050513          	addi	a0,a0,16
   133f8:	01058593          	addi	a1,a1,16
   133fc:	f8d61ee3          	bne	a2,a3,13398 <strcmp+0x10c>
   13400:	00000513          	li	a0,0
   13404:	00008067          	ret

00013408 <__call_exitprocs>:
   13408:	fd010113          	addi	sp,sp,-48
   1340c:	01412c23          	sw	s4,24(sp)
   13410:	03212023          	sw	s2,32(sp)
   13414:	df81a903          	lw	s2,-520(gp) # 15608 <__atexit>
   13418:	02112623          	sw	ra,44(sp)
   1341c:	06090c63          	beqz	s2,13494 <__call_exitprocs+0x8c>
   13420:	01312e23          	sw	s3,28(sp)
   13424:	01512a23          	sw	s5,20(sp)
   13428:	01612823          	sw	s6,16(sp)
   1342c:	01712623          	sw	s7,12(sp)
   13430:	02812423          	sw	s0,40(sp)
   13434:	02912223          	sw	s1,36(sp)
   13438:	01812423          	sw	s8,8(sp)
   1343c:	00050b13          	mv	s6,a0
   13440:	00058b93          	mv	s7,a1
   13444:	fff00993          	li	s3,-1
   13448:	00100a93          	li	s5,1
   1344c:	00492483          	lw	s1,4(s2)
   13450:	fff48413          	addi	s0,s1,-1
   13454:	02044263          	bltz	s0,13478 <__call_exitprocs+0x70>
   13458:	00249493          	slli	s1,s1,0x2
   1345c:	009904b3          	add	s1,s2,s1
   13460:	040b8463          	beqz	s7,134a8 <__call_exitprocs+0xa0>
   13464:	1044a783          	lw	a5,260(s1)
   13468:	05778063          	beq	a5,s7,134a8 <__call_exitprocs+0xa0>
   1346c:	fff40413          	addi	s0,s0,-1
   13470:	ffc48493          	addi	s1,s1,-4
   13474:	ff3418e3          	bne	s0,s3,13464 <__call_exitprocs+0x5c>
   13478:	02812403          	lw	s0,40(sp)
   1347c:	02412483          	lw	s1,36(sp)
   13480:	01c12983          	lw	s3,28(sp)
   13484:	01412a83          	lw	s5,20(sp)
   13488:	01012b03          	lw	s6,16(sp)
   1348c:	00c12b83          	lw	s7,12(sp)
   13490:	00812c03          	lw	s8,8(sp)
   13494:	02c12083          	lw	ra,44(sp)
   13498:	02012903          	lw	s2,32(sp)
   1349c:	01812a03          	lw	s4,24(sp)
   134a0:	03010113          	addi	sp,sp,48
   134a4:	00008067          	ret
   134a8:	00492783          	lw	a5,4(s2)
   134ac:	0044a683          	lw	a3,4(s1)
   134b0:	fff78793          	addi	a5,a5,-1
   134b4:	06878a63          	beq	a5,s0,13528 <__call_exitprocs+0x120>
   134b8:	0004a223          	sw	zero,4(s1)
   134bc:	02068663          	beqz	a3,134e8 <__call_exitprocs+0xe0>
   134c0:	18892783          	lw	a5,392(s2)
   134c4:	008a9733          	sll	a4,s5,s0
   134c8:	00492c03          	lw	s8,4(s2)
   134cc:	00f777b3          	and	a5,a4,a5
   134d0:	02079463          	bnez	a5,134f8 <__call_exitprocs+0xf0>
   134d4:	000680e7          	jalr	a3
   134d8:	00492703          	lw	a4,4(s2)
   134dc:	df81a783          	lw	a5,-520(gp) # 15608 <__atexit>
   134e0:	03871e63          	bne	a4,s8,1351c <__call_exitprocs+0x114>
   134e4:	03279c63          	bne	a5,s2,1351c <__call_exitprocs+0x114>
   134e8:	fff40413          	addi	s0,s0,-1
   134ec:	ffc48493          	addi	s1,s1,-4
   134f0:	f73418e3          	bne	s0,s3,13460 <__call_exitprocs+0x58>
   134f4:	f85ff06f          	j	13478 <__call_exitprocs+0x70>
   134f8:	18c92783          	lw	a5,396(s2)
   134fc:	0844a583          	lw	a1,132(s1)
   13500:	00f77733          	and	a4,a4,a5
   13504:	02071663          	bnez	a4,13530 <__call_exitprocs+0x128>
   13508:	000b0513          	mv	a0,s6
   1350c:	000680e7          	jalr	a3
   13510:	00492703          	lw	a4,4(s2)
   13514:	df81a783          	lw	a5,-520(gp) # 15608 <__atexit>
   13518:	fd8706e3          	beq	a4,s8,134e4 <__call_exitprocs+0xdc>
   1351c:	f4078ee3          	beqz	a5,13478 <__call_exitprocs+0x70>
   13520:	00078913          	mv	s2,a5
   13524:	f29ff06f          	j	1344c <__call_exitprocs+0x44>
   13528:	00892223          	sw	s0,4(s2)
   1352c:	f91ff06f          	j	134bc <__call_exitprocs+0xb4>
   13530:	00058513          	mv	a0,a1
   13534:	000680e7          	jalr	a3
   13538:	fa1ff06f          	j	134d8 <__call_exitprocs+0xd0>

0001353c <atexit>:
   1353c:	00050593          	mv	a1,a0
   13540:	00000693          	li	a3,0
   13544:	00000613          	li	a2,0
   13548:	00000513          	li	a0,0
   1354c:	1ac0106f          	j	146f8 <__register_exitproc>

00013550 <_malloc_trim_r>:
   13550:	fe010113          	addi	sp,sp,-32
   13554:	01212823          	sw	s2,16(sp)
   13558:	00015937          	lui	s2,0x15
   1355c:	00812c23          	sw	s0,24(sp)
   13560:	00912a23          	sw	s1,20(sp)
   13564:	01312623          	sw	s3,12(sp)
   13568:	00058413          	mv	s0,a1
   1356c:	00112e23          	sw	ra,28(sp)
   13570:	00050993          	mv	s3,a0
   13574:	14090913          	addi	s2,s2,320 # 15140 <__malloc_av_>
   13578:	45d000ef          	jal	141d4 <__malloc_lock>
   1357c:	00892783          	lw	a5,8(s2)
   13580:	00001737          	lui	a4,0x1
   13584:	0047a483          	lw	s1,4(a5)
   13588:	ffc4f493          	andi	s1,s1,-4
   1358c:	7ff48793          	addi	a5,s1,2047
   13590:	7f078793          	addi	a5,a5,2032
   13594:	40878433          	sub	s0,a5,s0
   13598:	00c45413          	srli	s0,s0,0xc
   1359c:	fff40413          	addi	s0,s0,-1
   135a0:	00c41413          	slli	s0,s0,0xc
   135a4:	00e44e63          	blt	s0,a4,135c0 <_malloc_trim_r+0x70>
   135a8:	00000593          	li	a1,0
   135ac:	00098513          	mv	a0,s3
   135b0:	090010ef          	jal	14640 <_sbrk_r>
   135b4:	00892783          	lw	a5,8(s2)
   135b8:	009787b3          	add	a5,a5,s1
   135bc:	02f50663          	beq	a0,a5,135e8 <_malloc_trim_r+0x98>
   135c0:	00098513          	mv	a0,s3
   135c4:	415000ef          	jal	141d8 <__malloc_unlock>
   135c8:	01c12083          	lw	ra,28(sp)
   135cc:	01812403          	lw	s0,24(sp)
   135d0:	01412483          	lw	s1,20(sp)
   135d4:	01012903          	lw	s2,16(sp)
   135d8:	00c12983          	lw	s3,12(sp)
   135dc:	00000513          	li	a0,0
   135e0:	02010113          	addi	sp,sp,32
   135e4:	00008067          	ret
   135e8:	408005b3          	neg	a1,s0
   135ec:	00098513          	mv	a0,s3
   135f0:	050010ef          	jal	14640 <_sbrk_r>
   135f4:	fff00793          	li	a5,-1
   135f8:	04f50463          	beq	a0,a5,13640 <_malloc_trim_r+0xf0>
   135fc:	00892683          	lw	a3,8(s2)
   13600:	f601a783          	lw	a5,-160(gp) # 15770 <__malloc_current_mallinfo>
   13604:	408484b3          	sub	s1,s1,s0
   13608:	0014e493          	ori	s1,s1,1
   1360c:	00098513          	mv	a0,s3
   13610:	408787b3          	sub	a5,a5,s0
   13614:	0096a223          	sw	s1,4(a3)
   13618:	f6f1a023          	sw	a5,-160(gp) # 15770 <__malloc_current_mallinfo>
   1361c:	3bd000ef          	jal	141d8 <__malloc_unlock>
   13620:	01c12083          	lw	ra,28(sp)
   13624:	01812403          	lw	s0,24(sp)
   13628:	01412483          	lw	s1,20(sp)
   1362c:	01012903          	lw	s2,16(sp)
   13630:	00c12983          	lw	s3,12(sp)
   13634:	00100513          	li	a0,1
   13638:	02010113          	addi	sp,sp,32
   1363c:	00008067          	ret
   13640:	00000593          	li	a1,0
   13644:	00098513          	mv	a0,s3
   13648:	7f9000ef          	jal	14640 <_sbrk_r>
   1364c:	00892703          	lw	a4,8(s2)
   13650:	00f00693          	li	a3,15
   13654:	40e507b3          	sub	a5,a0,a4
   13658:	f6f6d4e3          	bge	a3,a5,135c0 <_malloc_trim_r+0x70>
   1365c:	de01a603          	lw	a2,-544(gp) # 155f0 <__malloc_sbrk_base>
   13660:	0017e793          	ori	a5,a5,1
   13664:	40c50533          	sub	a0,a0,a2
   13668:	00f72223          	sw	a5,4(a4) # 1004 <exit-0xf0b0>
   1366c:	f6a1a023          	sw	a0,-160(gp) # 15770 <__malloc_current_mallinfo>
   13670:	f51ff06f          	j	135c0 <_malloc_trim_r+0x70>

00013674 <_free_r>:
   13674:	12058463          	beqz	a1,1379c <_free_r+0x128>
   13678:	fe010113          	addi	sp,sp,-32
   1367c:	00812c23          	sw	s0,24(sp)
   13680:	00b12623          	sw	a1,12(sp)
   13684:	00050413          	mv	s0,a0
   13688:	00112e23          	sw	ra,28(sp)
   1368c:	349000ef          	jal	141d4 <__malloc_lock>
   13690:	00c12583          	lw	a1,12(sp)
   13694:	00015837          	lui	a6,0x15
   13698:	14080813          	addi	a6,a6,320 # 15140 <__malloc_av_>
   1369c:	ffc5a503          	lw	a0,-4(a1)
   136a0:	ff858713          	addi	a4,a1,-8
   136a4:	00882883          	lw	a7,8(a6)
   136a8:	ffe57793          	andi	a5,a0,-2
   136ac:	00f70633          	add	a2,a4,a5
   136b0:	00462683          	lw	a3,4(a2)
   136b4:	00157313          	andi	t1,a0,1
   136b8:	ffc6f693          	andi	a3,a3,-4
   136bc:	18c88863          	beq	a7,a2,1384c <_free_r+0x1d8>
   136c0:	00d62223          	sw	a3,4(a2)
   136c4:	00d608b3          	add	a7,a2,a3
   136c8:	0048a883          	lw	a7,4(a7)
   136cc:	0018f893          	andi	a7,a7,1
   136d0:	08031a63          	bnez	t1,13764 <_free_r+0xf0>
   136d4:	ff85a303          	lw	t1,-8(a1)
   136d8:	000155b7          	lui	a1,0x15
   136dc:	14858593          	addi	a1,a1,328 # 15148 <__malloc_av_+0x8>
   136e0:	40670733          	sub	a4,a4,t1
   136e4:	00872503          	lw	a0,8(a4)
   136e8:	006787b3          	add	a5,a5,t1
   136ec:	12b50a63          	beq	a0,a1,13820 <_free_r+0x1ac>
   136f0:	00c72303          	lw	t1,12(a4)
   136f4:	00652623          	sw	t1,12(a0)
   136f8:	00a32423          	sw	a0,8(t1) # 101ac <frame_dummy+0x1c>
   136fc:	18088c63          	beqz	a7,13894 <_free_r+0x220>
   13700:	0017e693          	ori	a3,a5,1
   13704:	00d72223          	sw	a3,4(a4)
   13708:	00f62023          	sw	a5,0(a2)
   1370c:	1ff00693          	li	a3,511
   13710:	0af6e263          	bltu	a3,a5,137b4 <_free_r+0x140>
   13714:	ff87f693          	andi	a3,a5,-8
   13718:	00868693          	addi	a3,a3,8
   1371c:	00482583          	lw	a1,4(a6)
   13720:	00d806b3          	add	a3,a6,a3
   13724:	0006a603          	lw	a2,0(a3)
   13728:	0057d513          	srli	a0,a5,0x5
   1372c:	00100793          	li	a5,1
   13730:	00a797b3          	sll	a5,a5,a0
   13734:	00b7e7b3          	or	a5,a5,a1
   13738:	ff868593          	addi	a1,a3,-8
   1373c:	00c72423          	sw	a2,8(a4)
   13740:	00b72623          	sw	a1,12(a4)
   13744:	00f82223          	sw	a5,4(a6)
   13748:	00e6a023          	sw	a4,0(a3)
   1374c:	00e62623          	sw	a4,12(a2)
   13750:	00040513          	mv	a0,s0
   13754:	01812403          	lw	s0,24(sp)
   13758:	01c12083          	lw	ra,28(sp)
   1375c:	02010113          	addi	sp,sp,32
   13760:	2790006f          	j	141d8 <__malloc_unlock>
   13764:	02089e63          	bnez	a7,137a0 <_free_r+0x12c>
   13768:	000155b7          	lui	a1,0x15
   1376c:	00d787b3          	add	a5,a5,a3
   13770:	14858593          	addi	a1,a1,328 # 15148 <__malloc_av_+0x8>
   13774:	00862683          	lw	a3,8(a2)
   13778:	0017e893          	ori	a7,a5,1
   1377c:	00f70533          	add	a0,a4,a5
   13780:	16b68063          	beq	a3,a1,138e0 <_free_r+0x26c>
   13784:	00c62603          	lw	a2,12(a2)
   13788:	00c6a623          	sw	a2,12(a3)
   1378c:	00d62423          	sw	a3,8(a2)
   13790:	01172223          	sw	a7,4(a4)
   13794:	00f52023          	sw	a5,0(a0)
   13798:	f75ff06f          	j	1370c <_free_r+0x98>
   1379c:	00008067          	ret
   137a0:	00156513          	ori	a0,a0,1
   137a4:	fea5ae23          	sw	a0,-4(a1)
   137a8:	00f62023          	sw	a5,0(a2)
   137ac:	1ff00693          	li	a3,511
   137b0:	f6f6f2e3          	bgeu	a3,a5,13714 <_free_r+0xa0>
   137b4:	0097d693          	srli	a3,a5,0x9
   137b8:	00400613          	li	a2,4
   137bc:	0ed66063          	bltu	a2,a3,1389c <_free_r+0x228>
   137c0:	0067d693          	srli	a3,a5,0x6
   137c4:	03968593          	addi	a1,a3,57
   137c8:	00359593          	slli	a1,a1,0x3
   137cc:	03868613          	addi	a2,a3,56
   137d0:	00b805b3          	add	a1,a6,a1
   137d4:	0005a683          	lw	a3,0(a1)
   137d8:	ff858593          	addi	a1,a1,-8
   137dc:	00d59863          	bne	a1,a3,137ec <_free_r+0x178>
   137e0:	11c0006f          	j	138fc <_free_r+0x288>
   137e4:	0086a683          	lw	a3,8(a3)
   137e8:	00d58863          	beq	a1,a3,137f8 <_free_r+0x184>
   137ec:	0046a603          	lw	a2,4(a3)
   137f0:	ffc67613          	andi	a2,a2,-4
   137f4:	fec7e8e3          	bltu	a5,a2,137e4 <_free_r+0x170>
   137f8:	00c6a583          	lw	a1,12(a3)
   137fc:	00b72623          	sw	a1,12(a4)
   13800:	00d72423          	sw	a3,8(a4)
   13804:	00040513          	mv	a0,s0
   13808:	01812403          	lw	s0,24(sp)
   1380c:	01c12083          	lw	ra,28(sp)
   13810:	00e5a423          	sw	a4,8(a1)
   13814:	00e6a623          	sw	a4,12(a3)
   13818:	02010113          	addi	sp,sp,32
   1381c:	1bd0006f          	j	141d8 <__malloc_unlock>
   13820:	0a089063          	bnez	a7,138c0 <_free_r+0x24c>
   13824:	00c62583          	lw	a1,12(a2)
   13828:	00862603          	lw	a2,8(a2)
   1382c:	00f686b3          	add	a3,a3,a5
   13830:	0016e793          	ori	a5,a3,1
   13834:	00b62623          	sw	a1,12(a2)
   13838:	00c5a423          	sw	a2,8(a1)
   1383c:	00f72223          	sw	a5,4(a4)
   13840:	00d70733          	add	a4,a4,a3
   13844:	00d72023          	sw	a3,0(a4)
   13848:	f09ff06f          	j	13750 <_free_r+0xdc>
   1384c:	00d786b3          	add	a3,a5,a3
   13850:	02031063          	bnez	t1,13870 <_free_r+0x1fc>
   13854:	ff85a783          	lw	a5,-8(a1)
   13858:	40f70733          	sub	a4,a4,a5
   1385c:	00872603          	lw	a2,8(a4)
   13860:	00f686b3          	add	a3,a3,a5
   13864:	00c72783          	lw	a5,12(a4)
   13868:	00f62623          	sw	a5,12(a2)
   1386c:	00c7a423          	sw	a2,8(a5)
   13870:	0016e613          	ori	a2,a3,1
   13874:	de41a783          	lw	a5,-540(gp) # 155f4 <__malloc_trim_threshold>
   13878:	00c72223          	sw	a2,4(a4)
   1387c:	00e82423          	sw	a4,8(a6)
   13880:	ecf6e8e3          	bltu	a3,a5,13750 <_free_r+0xdc>
   13884:	e041a583          	lw	a1,-508(gp) # 15614 <__malloc_top_pad>
   13888:	00040513          	mv	a0,s0
   1388c:	cc5ff0ef          	jal	13550 <_malloc_trim_r>
   13890:	ec1ff06f          	j	13750 <_free_r+0xdc>
   13894:	00d787b3          	add	a5,a5,a3
   13898:	eddff06f          	j	13774 <_free_r+0x100>
   1389c:	01400613          	li	a2,20
   138a0:	02d67863          	bgeu	a2,a3,138d0 <_free_r+0x25c>
   138a4:	05400613          	li	a2,84
   138a8:	06d66863          	bltu	a2,a3,13918 <_free_r+0x2a4>
   138ac:	00c7d693          	srli	a3,a5,0xc
   138b0:	06f68593          	addi	a1,a3,111
   138b4:	00359593          	slli	a1,a1,0x3
   138b8:	06e68613          	addi	a2,a3,110
   138bc:	f15ff06f          	j	137d0 <_free_r+0x15c>
   138c0:	0017e693          	ori	a3,a5,1
   138c4:	00d72223          	sw	a3,4(a4)
   138c8:	00f62023          	sw	a5,0(a2)
   138cc:	e85ff06f          	j	13750 <_free_r+0xdc>
   138d0:	05c68593          	addi	a1,a3,92
   138d4:	00359593          	slli	a1,a1,0x3
   138d8:	05b68613          	addi	a2,a3,91
   138dc:	ef5ff06f          	j	137d0 <_free_r+0x15c>
   138e0:	00e82a23          	sw	a4,20(a6)
   138e4:	00e82823          	sw	a4,16(a6)
   138e8:	00b72623          	sw	a1,12(a4)
   138ec:	00b72423          	sw	a1,8(a4)
   138f0:	01172223          	sw	a7,4(a4)
   138f4:	00f52023          	sw	a5,0(a0)
   138f8:	e59ff06f          	j	13750 <_free_r+0xdc>
   138fc:	00482503          	lw	a0,4(a6)
   13900:	40265613          	srai	a2,a2,0x2
   13904:	00100793          	li	a5,1
   13908:	00c797b3          	sll	a5,a5,a2
   1390c:	00a7e7b3          	or	a5,a5,a0
   13910:	00f82223          	sw	a5,4(a6)
   13914:	ee9ff06f          	j	137fc <_free_r+0x188>
   13918:	15400613          	li	a2,340
   1391c:	00d66c63          	bltu	a2,a3,13934 <_free_r+0x2c0>
   13920:	00f7d693          	srli	a3,a5,0xf
   13924:	07868593          	addi	a1,a3,120
   13928:	00359593          	slli	a1,a1,0x3
   1392c:	07768613          	addi	a2,a3,119
   13930:	ea1ff06f          	j	137d0 <_free_r+0x15c>
   13934:	55400613          	li	a2,1364
   13938:	00d66c63          	bltu	a2,a3,13950 <_free_r+0x2dc>
   1393c:	0127d693          	srli	a3,a5,0x12
   13940:	07d68593          	addi	a1,a3,125
   13944:	00359593          	slli	a1,a1,0x3
   13948:	07c68613          	addi	a2,a3,124
   1394c:	e85ff06f          	j	137d0 <_free_r+0x15c>
   13950:	3f800593          	li	a1,1016
   13954:	07e00613          	li	a2,126
   13958:	e79ff06f          	j	137d0 <_free_r+0x15c>

0001395c <_malloc_r>:
   1395c:	fc010113          	addi	sp,sp,-64
   13960:	02812c23          	sw	s0,56(sp)
   13964:	02112e23          	sw	ra,60(sp)
   13968:	00b58793          	addi	a5,a1,11
   1396c:	01600713          	li	a4,22
   13970:	00050413          	mv	s0,a0
   13974:	08f76e63          	bltu	a4,a5,13a10 <_malloc_r+0xb4>
   13978:	01000693          	li	a3,16
   1397c:	06b6ec63          	bltu	a3,a1,139f4 <_malloc_r+0x98>
   13980:	055000ef          	jal	141d4 <__malloc_lock>
   13984:	01000693          	li	a3,16
   13988:	01800713          	li	a4,24
   1398c:	00200893          	li	a7,2
   13990:	00015837          	lui	a6,0x15
   13994:	14080813          	addi	a6,a6,320 # 15140 <__malloc_av_>
   13998:	00e80733          	add	a4,a6,a4
   1399c:	00472783          	lw	a5,4(a4)
   139a0:	ff870613          	addi	a2,a4,-8
   139a4:	44c78c63          	beq	a5,a2,13dfc <_malloc_r+0x4a0>
   139a8:	0047a703          	lw	a4,4(a5)
   139ac:	00c7a603          	lw	a2,12(a5)
   139b0:	0087a583          	lw	a1,8(a5)
   139b4:	ffc77713          	andi	a4,a4,-4
   139b8:	00e78733          	add	a4,a5,a4
   139bc:	00472683          	lw	a3,4(a4)
   139c0:	00c5a623          	sw	a2,12(a1)
   139c4:	00f12623          	sw	a5,12(sp)
   139c8:	00b62423          	sw	a1,8(a2)
   139cc:	0016e693          	ori	a3,a3,1
   139d0:	00040513          	mv	a0,s0
   139d4:	00d72223          	sw	a3,4(a4)
   139d8:	001000ef          	jal	141d8 <__malloc_unlock>
   139dc:	00c12783          	lw	a5,12(sp)
   139e0:	03c12083          	lw	ra,60(sp)
   139e4:	03812403          	lw	s0,56(sp)
   139e8:	00878513          	addi	a0,a5,8
   139ec:	04010113          	addi	sp,sp,64
   139f0:	00008067          	ret
   139f4:	00c00793          	li	a5,12
   139f8:	00f42023          	sw	a5,0(s0)
   139fc:	00000513          	li	a0,0
   13a00:	03c12083          	lw	ra,60(sp)
   13a04:	03812403          	lw	s0,56(sp)
   13a08:	04010113          	addi	sp,sp,64
   13a0c:	00008067          	ret
   13a10:	ff87f693          	andi	a3,a5,-8
   13a14:	fe07c0e3          	bltz	a5,139f4 <_malloc_r+0x98>
   13a18:	fcb6eee3          	bltu	a3,a1,139f4 <_malloc_r+0x98>
   13a1c:	00d12623          	sw	a3,12(sp)
   13a20:	7b4000ef          	jal	141d4 <__malloc_lock>
   13a24:	00c12683          	lw	a3,12(sp)
   13a28:	1f700793          	li	a5,503
   13a2c:	4cd7f663          	bgeu	a5,a3,13ef8 <_malloc_r+0x59c>
   13a30:	0096d793          	srli	a5,a3,0x9
   13a34:	16078e63          	beqz	a5,13bb0 <_malloc_r+0x254>
   13a38:	00400713          	li	a4,4
   13a3c:	42f76863          	bltu	a4,a5,13e6c <_malloc_r+0x510>
   13a40:	0066d793          	srli	a5,a3,0x6
   13a44:	03978893          	addi	a7,a5,57
   13a48:	03878e13          	addi	t3,a5,56
   13a4c:	00389513          	slli	a0,a7,0x3
   13a50:	00015837          	lui	a6,0x15
   13a54:	14080813          	addi	a6,a6,320 # 15140 <__malloc_av_>
   13a58:	00a80533          	add	a0,a6,a0
   13a5c:	00452783          	lw	a5,4(a0)
   13a60:	ff850513          	addi	a0,a0,-8
   13a64:	02f50863          	beq	a0,a5,13a94 <_malloc_r+0x138>
   13a68:	00f00313          	li	t1,15
   13a6c:	0140006f          	j	13a80 <_malloc_r+0x124>
   13a70:	00c7a583          	lw	a1,12(a5)
   13a74:	34065463          	bgez	a2,13dbc <_malloc_r+0x460>
   13a78:	00b50e63          	beq	a0,a1,13a94 <_malloc_r+0x138>
   13a7c:	00058793          	mv	a5,a1
   13a80:	0047a703          	lw	a4,4(a5)
   13a84:	ffc77713          	andi	a4,a4,-4
   13a88:	40d70633          	sub	a2,a4,a3
   13a8c:	fec352e3          	bge	t1,a2,13a70 <_malloc_r+0x114>
   13a90:	000e0893          	mv	a7,t3
   13a94:	01082783          	lw	a5,16(a6)
   13a98:	00015e37          	lui	t3,0x15
   13a9c:	148e0e13          	addi	t3,t3,328 # 15148 <__malloc_av_+0x8>
   13aa0:	2dc78c63          	beq	a5,t3,13d78 <_malloc_r+0x41c>
   13aa4:	0047a703          	lw	a4,4(a5)
   13aa8:	00f00593          	li	a1,15
   13aac:	ffc77713          	andi	a4,a4,-4
   13ab0:	40d70633          	sub	a2,a4,a3
   13ab4:	46c5cc63          	blt	a1,a2,13f2c <_malloc_r+0x5d0>
   13ab8:	01c82a23          	sw	t3,20(a6)
   13abc:	01c82823          	sw	t3,16(a6)
   13ac0:	44065263          	bgez	a2,13f04 <_malloc_r+0x5a8>
   13ac4:	1ff00613          	li	a2,511
   13ac8:	00482303          	lw	t1,4(a6)
   13acc:	34e66063          	bltu	a2,a4,13e0c <_malloc_r+0x4b0>
   13ad0:	ff877613          	andi	a2,a4,-8
   13ad4:	00860613          	addi	a2,a2,8
   13ad8:	00c80633          	add	a2,a6,a2
   13adc:	00062583          	lw	a1,0(a2)
   13ae0:	00575513          	srli	a0,a4,0x5
   13ae4:	00100713          	li	a4,1
   13ae8:	00a71733          	sll	a4,a4,a0
   13aec:	00e36333          	or	t1,t1,a4
   13af0:	ff860713          	addi	a4,a2,-8
   13af4:	00b7a423          	sw	a1,8(a5)
   13af8:	00e7a623          	sw	a4,12(a5)
   13afc:	00682223          	sw	t1,4(a6)
   13b00:	00f62023          	sw	a5,0(a2)
   13b04:	00f5a623          	sw	a5,12(a1)
   13b08:	4028d793          	srai	a5,a7,0x2
   13b0c:	00100513          	li	a0,1
   13b10:	00f51533          	sll	a0,a0,a5
   13b14:	0aa36663          	bltu	t1,a0,13bc0 <_malloc_r+0x264>
   13b18:	006577b3          	and	a5,a0,t1
   13b1c:	02079463          	bnez	a5,13b44 <_malloc_r+0x1e8>
   13b20:	00151513          	slli	a0,a0,0x1
   13b24:	ffc8f893          	andi	a7,a7,-4
   13b28:	006577b3          	and	a5,a0,t1
   13b2c:	00488893          	addi	a7,a7,4
   13b30:	00079a63          	bnez	a5,13b44 <_malloc_r+0x1e8>
   13b34:	00151513          	slli	a0,a0,0x1
   13b38:	006577b3          	and	a5,a0,t1
   13b3c:	00488893          	addi	a7,a7,4
   13b40:	fe078ae3          	beqz	a5,13b34 <_malloc_r+0x1d8>
   13b44:	00f00e93          	li	t4,15
   13b48:	00389f13          	slli	t5,a7,0x3
   13b4c:	01e80f33          	add	t5,a6,t5
   13b50:	000f0313          	mv	t1,t5
   13b54:	00c32703          	lw	a4,12(t1)
   13b58:	00088f93          	mv	t6,a7
   13b5c:	32e30a63          	beq	t1,a4,13e90 <_malloc_r+0x534>
   13b60:	00472603          	lw	a2,4(a4)
   13b64:	00070793          	mv	a5,a4
   13b68:	00c72703          	lw	a4,12(a4)
   13b6c:	ffc67613          	andi	a2,a2,-4
   13b70:	40d605b3          	sub	a1,a2,a3
   13b74:	32beca63          	blt	t4,a1,13ea8 <_malloc_r+0x54c>
   13b78:	fe05c2e3          	bltz	a1,13b5c <_malloc_r+0x200>
   13b7c:	00c78633          	add	a2,a5,a2
   13b80:	00462683          	lw	a3,4(a2)
   13b84:	0087a583          	lw	a1,8(a5)
   13b88:	00040513          	mv	a0,s0
   13b8c:	0016e693          	ori	a3,a3,1
   13b90:	00d62223          	sw	a3,4(a2)
   13b94:	00e5a623          	sw	a4,12(a1)
   13b98:	00b72423          	sw	a1,8(a4)
   13b9c:	00f12623          	sw	a5,12(sp)
   13ba0:	638000ef          	jal	141d8 <__malloc_unlock>
   13ba4:	00c12783          	lw	a5,12(sp)
   13ba8:	00878513          	addi	a0,a5,8
   13bac:	e55ff06f          	j	13a00 <_malloc_r+0xa4>
   13bb0:	20000513          	li	a0,512
   13bb4:	04000893          	li	a7,64
   13bb8:	03f00e13          	li	t3,63
   13bbc:	e95ff06f          	j	13a50 <_malloc_r+0xf4>
   13bc0:	00882783          	lw	a5,8(a6)
   13bc4:	0047a703          	lw	a4,4(a5)
   13bc8:	ffc77713          	andi	a4,a4,-4
   13bcc:	40d70633          	sub	a2,a4,a3
   13bd0:	00d76663          	bltu	a4,a3,13bdc <_malloc_r+0x280>
   13bd4:	01062593          	slti	a1,a2,16
   13bd8:	1a058463          	beqz	a1,13d80 <_malloc_r+0x424>
   13bdc:	e041a583          	lw	a1,-508(gp) # 15614 <__malloc_top_pad>
   13be0:	de01a503          	lw	a0,-544(gp) # 155f0 <__malloc_sbrk_base>
   13be4:	fff00613          	li	a2,-1
   13be8:	00b685b3          	add	a1,a3,a1
   13bec:	42c50463          	beq	a0,a2,14014 <_malloc_r+0x6b8>
   13bf0:	00001637          	lui	a2,0x1
   13bf4:	00f60613          	addi	a2,a2,15 # 100f <exit-0xf0a5>
   13bf8:	00c585b3          	add	a1,a1,a2
   13bfc:	fffff637          	lui	a2,0xfffff
   13c00:	00c5f5b3          	and	a1,a1,a2
   13c04:	00040513          	mv	a0,s0
   13c08:	01012e23          	sw	a6,28(sp)
   13c0c:	00f12c23          	sw	a5,24(sp)
   13c10:	00d12a23          	sw	a3,20(sp)
   13c14:	00e12823          	sw	a4,16(sp)
   13c18:	00b12623          	sw	a1,12(sp)
   13c1c:	225000ef          	jal	14640 <_sbrk_r>
   13c20:	fff00613          	li	a2,-1
   13c24:	00c12583          	lw	a1,12(sp)
   13c28:	01012703          	lw	a4,16(sp)
   13c2c:	01412683          	lw	a3,20(sp)
   13c30:	01812783          	lw	a5,24(sp)
   13c34:	01c12803          	lw	a6,28(sp)
   13c38:	00050893          	mv	a7,a0
   13c3c:	34c50663          	beq	a0,a2,13f88 <_malloc_r+0x62c>
   13c40:	00e78533          	add	a0,a5,a4
   13c44:	34a8e063          	bltu	a7,a0,13f84 <_malloc_r+0x628>
   13c48:	f6018e13          	addi	t3,gp,-160 # 15770 <__malloc_current_mallinfo>
   13c4c:	000e2603          	lw	a2,0(t3)
   13c50:	00c58633          	add	a2,a1,a2
   13c54:	00ce2023          	sw	a2,0(t3)
   13c58:	00060e93          	mv	t4,a2
   13c5c:	49150663          	beq	a0,a7,140e8 <_malloc_r+0x78c>
   13c60:	de01af03          	lw	t5,-544(gp) # 155f0 <__malloc_sbrk_base>
   13c64:	fff00613          	li	a2,-1
   13c68:	48cf0e63          	beq	t5,a2,14104 <_malloc_r+0x7a8>
   13c6c:	40a88633          	sub	a2,a7,a0
   13c70:	01d60633          	add	a2,a2,t4
   13c74:	00ce2023          	sw	a2,0(t3)
   13c78:	0078fe93          	andi	t4,a7,7
   13c7c:	3a0e8c63          	beqz	t4,14034 <_malloc_r+0x6d8>
   13c80:	ff88f893          	andi	a7,a7,-8
   13c84:	00001637          	lui	a2,0x1
   13c88:	00888893          	addi	a7,a7,8
   13c8c:	00860613          	addi	a2,a2,8 # 1008 <exit-0xf0ac>
   13c90:	00b88333          	add	t1,a7,a1
   13c94:	41d60633          	sub	a2,a2,t4
   13c98:	40660633          	sub	a2,a2,t1
   13c9c:	01461613          	slli	a2,a2,0x14
   13ca0:	01465593          	srli	a1,a2,0x14
   13ca4:	00040513          	mv	a0,s0
   13ca8:	03012623          	sw	a6,44(sp)
   13cac:	03c12423          	sw	t3,40(sp)
   13cb0:	02f12223          	sw	a5,36(sp)
   13cb4:	02d12023          	sw	a3,32(sp)
   13cb8:	00e12e23          	sw	a4,28(sp)
   13cbc:	01112c23          	sw	a7,24(sp)
   13cc0:	01d12a23          	sw	t4,20(sp)
   13cc4:	00612823          	sw	t1,16(sp)
   13cc8:	00b12623          	sw	a1,12(sp)
   13ccc:	175000ef          	jal	14640 <_sbrk_r>
   13cd0:	fff00613          	li	a2,-1
   13cd4:	00c12583          	lw	a1,12(sp)
   13cd8:	01012303          	lw	t1,16(sp)
   13cdc:	01412e83          	lw	t4,20(sp)
   13ce0:	01812883          	lw	a7,24(sp)
   13ce4:	01c12703          	lw	a4,28(sp)
   13ce8:	02012683          	lw	a3,32(sp)
   13cec:	02412783          	lw	a5,36(sp)
   13cf0:	02812e03          	lw	t3,40(sp)
   13cf4:	02c12803          	lw	a6,44(sp)
   13cf8:	44c50c63          	beq	a0,a2,14150 <_malloc_r+0x7f4>
   13cfc:	000e2603          	lw	a2,0(t3)
   13d00:	41150533          	sub	a0,a0,a7
   13d04:	00b50533          	add	a0,a0,a1
   13d08:	00156513          	ori	a0,a0,1
   13d0c:	01182423          	sw	a7,8(a6)
   13d10:	00c58633          	add	a2,a1,a2
   13d14:	00a8a223          	sw	a0,4(a7)
   13d18:	00ce2023          	sw	a2,0(t3)
   13d1c:	03078e63          	beq	a5,a6,13d58 <_malloc_r+0x3fc>
   13d20:	00f00513          	li	a0,15
   13d24:	3ee57463          	bgeu	a0,a4,1410c <_malloc_r+0x7b0>
   13d28:	0047a583          	lw	a1,4(a5)
   13d2c:	ff470713          	addi	a4,a4,-12
   13d30:	ff877713          	andi	a4,a4,-8
   13d34:	0015f593          	andi	a1,a1,1
   13d38:	00e5e5b3          	or	a1,a1,a4
   13d3c:	00b7a223          	sw	a1,4(a5)
   13d40:	00500313          	li	t1,5
   13d44:	00e785b3          	add	a1,a5,a4
   13d48:	0065a223          	sw	t1,4(a1)
   13d4c:	0065a423          	sw	t1,8(a1)
   13d50:	40e56863          	bltu	a0,a4,14160 <_malloc_r+0x804>
   13d54:	0048a503          	lw	a0,4(a7)
   13d58:	e001a703          	lw	a4,-512(gp) # 15610 <__malloc_max_sbrked_mem>
   13d5c:	00c77463          	bgeu	a4,a2,13d64 <_malloc_r+0x408>
   13d60:	e0c1a023          	sw	a2,-512(gp) # 15610 <__malloc_max_sbrked_mem>
   13d64:	dfc1a703          	lw	a4,-516(gp) # 1560c <__malloc_max_total_mem>
   13d68:	00c77463          	bgeu	a4,a2,13d70 <_malloc_r+0x414>
   13d6c:	dec1ae23          	sw	a2,-516(gp) # 1560c <__malloc_max_total_mem>
   13d70:	00088793          	mv	a5,a7
   13d74:	21c0006f          	j	13f90 <_malloc_r+0x634>
   13d78:	00482303          	lw	t1,4(a6)
   13d7c:	d8dff06f          	j	13b08 <_malloc_r+0x1ac>
   13d80:	0016e713          	ori	a4,a3,1
   13d84:	00e7a223          	sw	a4,4(a5)
   13d88:	00d786b3          	add	a3,a5,a3
   13d8c:	00166613          	ori	a2,a2,1
   13d90:	00d82423          	sw	a3,8(a6)
   13d94:	00040513          	mv	a0,s0
   13d98:	00c6a223          	sw	a2,4(a3)
   13d9c:	00f12623          	sw	a5,12(sp)
   13da0:	438000ef          	jal	141d8 <__malloc_unlock>
   13da4:	00c12783          	lw	a5,12(sp)
   13da8:	03c12083          	lw	ra,60(sp)
   13dac:	03812403          	lw	s0,56(sp)
   13db0:	00878513          	addi	a0,a5,8
   13db4:	04010113          	addi	sp,sp,64
   13db8:	00008067          	ret
   13dbc:	0087a603          	lw	a2,8(a5)
   13dc0:	00e78733          	add	a4,a5,a4
   13dc4:	00472683          	lw	a3,4(a4)
   13dc8:	00b62623          	sw	a1,12(a2)
   13dcc:	00f12623          	sw	a5,12(sp)
   13dd0:	0016e693          	ori	a3,a3,1
   13dd4:	00c5a423          	sw	a2,8(a1)
   13dd8:	00040513          	mv	a0,s0
   13ddc:	00d72223          	sw	a3,4(a4)
   13de0:	3f8000ef          	jal	141d8 <__malloc_unlock>
   13de4:	00c12783          	lw	a5,12(sp)
   13de8:	03c12083          	lw	ra,60(sp)
   13dec:	03812403          	lw	s0,56(sp)
   13df0:	00878513          	addi	a0,a5,8
   13df4:	04010113          	addi	sp,sp,64
   13df8:	00008067          	ret
   13dfc:	00c72783          	lw	a5,12(a4)
   13e00:	00288893          	addi	a7,a7,2
   13e04:	c8f708e3          	beq	a4,a5,13a94 <_malloc_r+0x138>
   13e08:	ba1ff06f          	j	139a8 <_malloc_r+0x4c>
   13e0c:	00975613          	srli	a2,a4,0x9
   13e10:	00400593          	li	a1,4
   13e14:	14c5fe63          	bgeu	a1,a2,13f70 <_malloc_r+0x614>
   13e18:	01400593          	li	a1,20
   13e1c:	28c5e063          	bltu	a1,a2,1409c <_malloc_r+0x740>
   13e20:	05c60513          	addi	a0,a2,92
   13e24:	00351513          	slli	a0,a0,0x3
   13e28:	05b60593          	addi	a1,a2,91
   13e2c:	00a80533          	add	a0,a6,a0
   13e30:	00052603          	lw	a2,0(a0)
   13e34:	ff850513          	addi	a0,a0,-8
   13e38:	00c51863          	bne	a0,a2,13e48 <_malloc_r+0x4ec>
   13e3c:	1e00006f          	j	1401c <_malloc_r+0x6c0>
   13e40:	00862603          	lw	a2,8(a2)
   13e44:	00c50863          	beq	a0,a2,13e54 <_malloc_r+0x4f8>
   13e48:	00462583          	lw	a1,4(a2)
   13e4c:	ffc5f593          	andi	a1,a1,-4
   13e50:	feb768e3          	bltu	a4,a1,13e40 <_malloc_r+0x4e4>
   13e54:	00c62503          	lw	a0,12(a2)
   13e58:	00a7a623          	sw	a0,12(a5)
   13e5c:	00c7a423          	sw	a2,8(a5)
   13e60:	00f52423          	sw	a5,8(a0)
   13e64:	00f62623          	sw	a5,12(a2)
   13e68:	ca1ff06f          	j	13b08 <_malloc_r+0x1ac>
   13e6c:	01400713          	li	a4,20
   13e70:	14f77063          	bgeu	a4,a5,13fb0 <_malloc_r+0x654>
   13e74:	05400713          	li	a4,84
   13e78:	24f76063          	bltu	a4,a5,140b8 <_malloc_r+0x75c>
   13e7c:	00c6d793          	srli	a5,a3,0xc
   13e80:	06f78893          	addi	a7,a5,111
   13e84:	06e78e13          	addi	t3,a5,110
   13e88:	00389513          	slli	a0,a7,0x3
   13e8c:	bc5ff06f          	j	13a50 <_malloc_r+0xf4>
   13e90:	001f8f93          	addi	t6,t6,1
   13e94:	003ff793          	andi	a5,t6,3
   13e98:	00830313          	addi	t1,t1,8
   13e9c:	12078863          	beqz	a5,13fcc <_malloc_r+0x670>
   13ea0:	00c32703          	lw	a4,12(t1)
   13ea4:	cb9ff06f          	j	13b5c <_malloc_r+0x200>
   13ea8:	0087a503          	lw	a0,8(a5)
   13eac:	0016e893          	ori	a7,a3,1
   13eb0:	0117a223          	sw	a7,4(a5)
   13eb4:	00e52623          	sw	a4,12(a0)
   13eb8:	00a72423          	sw	a0,8(a4)
   13ebc:	00d786b3          	add	a3,a5,a3
   13ec0:	00d82a23          	sw	a3,20(a6)
   13ec4:	00d82823          	sw	a3,16(a6)
   13ec8:	0015e713          	ori	a4,a1,1
   13ecc:	00c78633          	add	a2,a5,a2
   13ed0:	01c6a623          	sw	t3,12(a3)
   13ed4:	01c6a423          	sw	t3,8(a3)
   13ed8:	00e6a223          	sw	a4,4(a3)
   13edc:	00040513          	mv	a0,s0
   13ee0:	00b62023          	sw	a1,0(a2)
   13ee4:	00f12623          	sw	a5,12(sp)
   13ee8:	2f0000ef          	jal	141d8 <__malloc_unlock>
   13eec:	00c12783          	lw	a5,12(sp)
   13ef0:	00878513          	addi	a0,a5,8
   13ef4:	b0dff06f          	j	13a00 <_malloc_r+0xa4>
   13ef8:	0036d893          	srli	a7,a3,0x3
   13efc:	00868713          	addi	a4,a3,8
   13f00:	a91ff06f          	j	13990 <_malloc_r+0x34>
   13f04:	00e78733          	add	a4,a5,a4
   13f08:	00472683          	lw	a3,4(a4)
   13f0c:	00f12623          	sw	a5,12(sp)
   13f10:	00040513          	mv	a0,s0
   13f14:	0016e693          	ori	a3,a3,1
   13f18:	00d72223          	sw	a3,4(a4)
   13f1c:	2bc000ef          	jal	141d8 <__malloc_unlock>
   13f20:	00c12783          	lw	a5,12(sp)
   13f24:	00878513          	addi	a0,a5,8
   13f28:	ad9ff06f          	j	13a00 <_malloc_r+0xa4>
   13f2c:	0016e593          	ori	a1,a3,1
   13f30:	00b7a223          	sw	a1,4(a5)
   13f34:	00d786b3          	add	a3,a5,a3
   13f38:	00d82a23          	sw	a3,20(a6)
   13f3c:	00d82823          	sw	a3,16(a6)
   13f40:	00166593          	ori	a1,a2,1
   13f44:	00e78733          	add	a4,a5,a4
   13f48:	01c6a623          	sw	t3,12(a3)
   13f4c:	01c6a423          	sw	t3,8(a3)
   13f50:	00b6a223          	sw	a1,4(a3)
   13f54:	00040513          	mv	a0,s0
   13f58:	00c72023          	sw	a2,0(a4)
   13f5c:	00f12623          	sw	a5,12(sp)
   13f60:	278000ef          	jal	141d8 <__malloc_unlock>
   13f64:	00c12783          	lw	a5,12(sp)
   13f68:	00878513          	addi	a0,a5,8
   13f6c:	a95ff06f          	j	13a00 <_malloc_r+0xa4>
   13f70:	00675613          	srli	a2,a4,0x6
   13f74:	03960513          	addi	a0,a2,57
   13f78:	00351513          	slli	a0,a0,0x3
   13f7c:	03860593          	addi	a1,a2,56
   13f80:	eadff06f          	j	13e2c <_malloc_r+0x4d0>
   13f84:	15078863          	beq	a5,a6,140d4 <_malloc_r+0x778>
   13f88:	00882783          	lw	a5,8(a6)
   13f8c:	0047a503          	lw	a0,4(a5)
   13f90:	ffc57513          	andi	a0,a0,-4
   13f94:	40d50633          	sub	a2,a0,a3
   13f98:	00d56663          	bltu	a0,a3,13fa4 <_malloc_r+0x648>
   13f9c:	01062713          	slti	a4,a2,16
   13fa0:	de0700e3          	beqz	a4,13d80 <_malloc_r+0x424>
   13fa4:	00040513          	mv	a0,s0
   13fa8:	230000ef          	jal	141d8 <__malloc_unlock>
   13fac:	a51ff06f          	j	139fc <_malloc_r+0xa0>
   13fb0:	05c78893          	addi	a7,a5,92
   13fb4:	05b78e13          	addi	t3,a5,91
   13fb8:	00389513          	slli	a0,a7,0x3
   13fbc:	a95ff06f          	j	13a50 <_malloc_r+0xf4>
   13fc0:	008f2783          	lw	a5,8(t5)
   13fc4:	fff88893          	addi	a7,a7,-1
   13fc8:	21e79263          	bne	a5,t5,141cc <_malloc_r+0x870>
   13fcc:	0038f793          	andi	a5,a7,3
   13fd0:	ff8f0f13          	addi	t5,t5,-8
   13fd4:	fe0796e3          	bnez	a5,13fc0 <_malloc_r+0x664>
   13fd8:	00482703          	lw	a4,4(a6)
   13fdc:	fff54793          	not	a5,a0
   13fe0:	00e7f7b3          	and	a5,a5,a4
   13fe4:	00f82223          	sw	a5,4(a6)
   13fe8:	00151513          	slli	a0,a0,0x1
   13fec:	fff50713          	addi	a4,a0,-1
   13ff0:	bcf778e3          	bgeu	a4,a5,13bc0 <_malloc_r+0x264>
   13ff4:	00f57733          	and	a4,a0,a5
   13ff8:	00071a63          	bnez	a4,1400c <_malloc_r+0x6b0>
   13ffc:	00151513          	slli	a0,a0,0x1
   14000:	00f57733          	and	a4,a0,a5
   14004:	004f8f93          	addi	t6,t6,4
   14008:	fe070ae3          	beqz	a4,13ffc <_malloc_r+0x6a0>
   1400c:	000f8893          	mv	a7,t6
   14010:	b39ff06f          	j	13b48 <_malloc_r+0x1ec>
   14014:	01058593          	addi	a1,a1,16
   14018:	bedff06f          	j	13c04 <_malloc_r+0x2a8>
   1401c:	4025d593          	srai	a1,a1,0x2
   14020:	00100713          	li	a4,1
   14024:	00b71733          	sll	a4,a4,a1
   14028:	00e36333          	or	t1,t1,a4
   1402c:	00682223          	sw	t1,4(a6)
   14030:	e29ff06f          	j	13e58 <_malloc_r+0x4fc>
   14034:	00b88333          	add	t1,a7,a1
   14038:	40600633          	neg	a2,t1
   1403c:	01461613          	slli	a2,a2,0x14
   14040:	01465593          	srli	a1,a2,0x14
   14044:	00040513          	mv	a0,s0
   14048:	03012423          	sw	a6,40(sp)
   1404c:	03c12223          	sw	t3,36(sp)
   14050:	02f12023          	sw	a5,32(sp)
   14054:	00d12e23          	sw	a3,28(sp)
   14058:	00e12c23          	sw	a4,24(sp)
   1405c:	01112a23          	sw	a7,20(sp)
   14060:	00b12623          	sw	a1,12(sp)
   14064:	00612823          	sw	t1,16(sp)
   14068:	5d8000ef          	jal	14640 <_sbrk_r>
   1406c:	fff00613          	li	a2,-1
   14070:	00c12583          	lw	a1,12(sp)
   14074:	01412883          	lw	a7,20(sp)
   14078:	01812703          	lw	a4,24(sp)
   1407c:	01c12683          	lw	a3,28(sp)
   14080:	02012783          	lw	a5,32(sp)
   14084:	02412e03          	lw	t3,36(sp)
   14088:	02812803          	lw	a6,40(sp)
   1408c:	c6c518e3          	bne	a0,a2,13cfc <_malloc_r+0x3a0>
   14090:	01012503          	lw	a0,16(sp)
   14094:	00000593          	li	a1,0
   14098:	c65ff06f          	j	13cfc <_malloc_r+0x3a0>
   1409c:	05400593          	li	a1,84
   140a0:	06c5ec63          	bltu	a1,a2,14118 <_malloc_r+0x7bc>
   140a4:	00c75613          	srli	a2,a4,0xc
   140a8:	06f60513          	addi	a0,a2,111
   140ac:	00351513          	slli	a0,a0,0x3
   140b0:	06e60593          	addi	a1,a2,110
   140b4:	d79ff06f          	j	13e2c <_malloc_r+0x4d0>
   140b8:	15400713          	li	a4,340
   140bc:	06f76c63          	bltu	a4,a5,14134 <_malloc_r+0x7d8>
   140c0:	00f6d793          	srli	a5,a3,0xf
   140c4:	07878893          	addi	a7,a5,120
   140c8:	07778e13          	addi	t3,a5,119
   140cc:	00389513          	slli	a0,a7,0x3
   140d0:	981ff06f          	j	13a50 <_malloc_r+0xf4>
   140d4:	f6018e13          	addi	t3,gp,-160 # 15770 <__malloc_current_mallinfo>
   140d8:	000e2e83          	lw	t4,0(t3)
   140dc:	01d58eb3          	add	t4,a1,t4
   140e0:	01de2023          	sw	t4,0(t3)
   140e4:	b7dff06f          	j	13c60 <_malloc_r+0x304>
   140e8:	01489f13          	slli	t5,a7,0x14
   140ec:	b60f1ae3          	bnez	t5,13c60 <_malloc_r+0x304>
   140f0:	00882883          	lw	a7,8(a6)
   140f4:	00b705b3          	add	a1,a4,a1
   140f8:	0015e513          	ori	a0,a1,1
   140fc:	00a8a223          	sw	a0,4(a7)
   14100:	c59ff06f          	j	13d58 <_malloc_r+0x3fc>
   14104:	df11a023          	sw	a7,-544(gp) # 155f0 <__malloc_sbrk_base>
   14108:	b71ff06f          	j	13c78 <_malloc_r+0x31c>
   1410c:	00100793          	li	a5,1
   14110:	00f8a223          	sw	a5,4(a7)
   14114:	e91ff06f          	j	13fa4 <_malloc_r+0x648>
   14118:	15400593          	li	a1,340
   1411c:	06c5ec63          	bltu	a1,a2,14194 <_malloc_r+0x838>
   14120:	00f75613          	srli	a2,a4,0xf
   14124:	07860513          	addi	a0,a2,120
   14128:	00351513          	slli	a0,a0,0x3
   1412c:	07760593          	addi	a1,a2,119
   14130:	cfdff06f          	j	13e2c <_malloc_r+0x4d0>
   14134:	55400713          	li	a4,1364
   14138:	06f76c63          	bltu	a4,a5,141b0 <_malloc_r+0x854>
   1413c:	0126d793          	srli	a5,a3,0x12
   14140:	07d78893          	addi	a7,a5,125
   14144:	07c78e13          	addi	t3,a5,124
   14148:	00389513          	slli	a0,a7,0x3
   1414c:	905ff06f          	j	13a50 <_malloc_r+0xf4>
   14150:	ff8e8e93          	addi	t4,t4,-8
   14154:	01d30533          	add	a0,t1,t4
   14158:	00000593          	li	a1,0
   1415c:	ba1ff06f          	j	13cfc <_malloc_r+0x3a0>
   14160:	00040513          	mv	a0,s0
   14164:	00878593          	addi	a1,a5,8
   14168:	01012a23          	sw	a6,20(sp)
   1416c:	01c12823          	sw	t3,16(sp)
   14170:	00d12623          	sw	a3,12(sp)
   14174:	d00ff0ef          	jal	13674 <_free_r>
   14178:	01412803          	lw	a6,20(sp)
   1417c:	01012e03          	lw	t3,16(sp)
   14180:	00c12683          	lw	a3,12(sp)
   14184:	00882883          	lw	a7,8(a6)
   14188:	000e2603          	lw	a2,0(t3)
   1418c:	0048a503          	lw	a0,4(a7)
   14190:	bc9ff06f          	j	13d58 <_malloc_r+0x3fc>
   14194:	55400593          	li	a1,1364
   14198:	02c5e463          	bltu	a1,a2,141c0 <_malloc_r+0x864>
   1419c:	01275613          	srli	a2,a4,0x12
   141a0:	07d60513          	addi	a0,a2,125
   141a4:	00351513          	slli	a0,a0,0x3
   141a8:	07c60593          	addi	a1,a2,124
   141ac:	c81ff06f          	j	13e2c <_malloc_r+0x4d0>
   141b0:	3f800513          	li	a0,1016
   141b4:	07f00893          	li	a7,127
   141b8:	07e00e13          	li	t3,126
   141bc:	895ff06f          	j	13a50 <_malloc_r+0xf4>
   141c0:	3f800513          	li	a0,1016
   141c4:	07e00593          	li	a1,126
   141c8:	c65ff06f          	j	13e2c <_malloc_r+0x4d0>
   141cc:	00482783          	lw	a5,4(a6)
   141d0:	e19ff06f          	j	13fe8 <_malloc_r+0x68c>

000141d4 <__malloc_lock>:
   141d4:	00008067          	ret

000141d8 <__malloc_unlock>:
   141d8:	00008067          	ret

000141dc <_fclose_r>:
   141dc:	ff010113          	addi	sp,sp,-16
   141e0:	00112623          	sw	ra,12(sp)
   141e4:	01212023          	sw	s2,0(sp)
   141e8:	02058863          	beqz	a1,14218 <_fclose_r+0x3c>
   141ec:	00812423          	sw	s0,8(sp)
   141f0:	00912223          	sw	s1,4(sp)
   141f4:	00058413          	mv	s0,a1
   141f8:	00050493          	mv	s1,a0
   141fc:	00050663          	beqz	a0,14208 <_fclose_r+0x2c>
   14200:	03452783          	lw	a5,52(a0)
   14204:	0c078c63          	beqz	a5,142dc <_fclose_r+0x100>
   14208:	00c41783          	lh	a5,12(s0)
   1420c:	02079263          	bnez	a5,14230 <_fclose_r+0x54>
   14210:	00812403          	lw	s0,8(sp)
   14214:	00412483          	lw	s1,4(sp)
   14218:	00c12083          	lw	ra,12(sp)
   1421c:	00000913          	li	s2,0
   14220:	00090513          	mv	a0,s2
   14224:	00012903          	lw	s2,0(sp)
   14228:	01010113          	addi	sp,sp,16
   1422c:	00008067          	ret
   14230:	00040593          	mv	a1,s0
   14234:	00048513          	mv	a0,s1
   14238:	0b8000ef          	jal	142f0 <__sflush_r>
   1423c:	02c42783          	lw	a5,44(s0)
   14240:	00050913          	mv	s2,a0
   14244:	00078a63          	beqz	a5,14258 <_fclose_r+0x7c>
   14248:	01c42583          	lw	a1,28(s0)
   1424c:	00048513          	mv	a0,s1
   14250:	000780e7          	jalr	a5
   14254:	06054463          	bltz	a0,142bc <_fclose_r+0xe0>
   14258:	00c45783          	lhu	a5,12(s0)
   1425c:	0807f793          	andi	a5,a5,128
   14260:	06079663          	bnez	a5,142cc <_fclose_r+0xf0>
   14264:	03042583          	lw	a1,48(s0)
   14268:	00058c63          	beqz	a1,14280 <_fclose_r+0xa4>
   1426c:	04040793          	addi	a5,s0,64
   14270:	00f58663          	beq	a1,a5,1427c <_fclose_r+0xa0>
   14274:	00048513          	mv	a0,s1
   14278:	bfcff0ef          	jal	13674 <_free_r>
   1427c:	02042823          	sw	zero,48(s0)
   14280:	04442583          	lw	a1,68(s0)
   14284:	00058863          	beqz	a1,14294 <_fclose_r+0xb8>
   14288:	00048513          	mv	a0,s1
   1428c:	be8ff0ef          	jal	13674 <_free_r>
   14290:	04042223          	sw	zero,68(s0)
   14294:	9c5fe0ef          	jal	12c58 <__sfp_lock_acquire>
   14298:	00041623          	sh	zero,12(s0)
   1429c:	9c1fe0ef          	jal	12c5c <__sfp_lock_release>
   142a0:	00c12083          	lw	ra,12(sp)
   142a4:	00812403          	lw	s0,8(sp)
   142a8:	00412483          	lw	s1,4(sp)
   142ac:	00090513          	mv	a0,s2
   142b0:	00012903          	lw	s2,0(sp)
   142b4:	01010113          	addi	sp,sp,16
   142b8:	00008067          	ret
   142bc:	00c45783          	lhu	a5,12(s0)
   142c0:	fff00913          	li	s2,-1
   142c4:	0807f793          	andi	a5,a5,128
   142c8:	f8078ee3          	beqz	a5,14264 <_fclose_r+0x88>
   142cc:	01042583          	lw	a1,16(s0)
   142d0:	00048513          	mv	a0,s1
   142d4:	ba0ff0ef          	jal	13674 <_free_r>
   142d8:	f8dff06f          	j	14264 <_fclose_r+0x88>
   142dc:	959fe0ef          	jal	12c34 <__sinit>
   142e0:	f29ff06f          	j	14208 <_fclose_r+0x2c>

000142e4 <fclose>:
   142e4:	00050593          	mv	a1,a0
   142e8:	ddc1a503          	lw	a0,-548(gp) # 155ec <_impure_ptr>
   142ec:	ef1ff06f          	j	141dc <_fclose_r>

000142f0 <__sflush_r>:
   142f0:	00c59703          	lh	a4,12(a1)
   142f4:	fe010113          	addi	sp,sp,-32
   142f8:	00812c23          	sw	s0,24(sp)
   142fc:	01312623          	sw	s3,12(sp)
   14300:	00112e23          	sw	ra,28(sp)
   14304:	00877793          	andi	a5,a4,8
   14308:	00058413          	mv	s0,a1
   1430c:	00050993          	mv	s3,a0
   14310:	12079263          	bnez	a5,14434 <__sflush_r+0x144>
   14314:	000017b7          	lui	a5,0x1
   14318:	80078793          	addi	a5,a5,-2048 # 800 <exit-0xf8b4>
   1431c:	0045a683          	lw	a3,4(a1)
   14320:	00f767b3          	or	a5,a4,a5
   14324:	00f59623          	sh	a5,12(a1)
   14328:	18d05c63          	blez	a3,144c0 <__sflush_r+0x1d0>
   1432c:	02842803          	lw	a6,40(s0)
   14330:	0e080663          	beqz	a6,1441c <__sflush_r+0x12c>
   14334:	00912a23          	sw	s1,20(sp)
   14338:	01371693          	slli	a3,a4,0x13
   1433c:	0009a483          	lw	s1,0(s3)
   14340:	0009a023          	sw	zero,0(s3)
   14344:	1806ca63          	bltz	a3,144d8 <__sflush_r+0x1e8>
   14348:	01c42583          	lw	a1,28(s0)
   1434c:	00000613          	li	a2,0
   14350:	00100693          	li	a3,1
   14354:	00098513          	mv	a0,s3
   14358:	000800e7          	jalr	a6
   1435c:	fff00793          	li	a5,-1
   14360:	00050613          	mv	a2,a0
   14364:	1af50c63          	beq	a0,a5,1451c <__sflush_r+0x22c>
   14368:	00c41783          	lh	a5,12(s0)
   1436c:	02842803          	lw	a6,40(s0)
   14370:	0047f793          	andi	a5,a5,4
   14374:	00078e63          	beqz	a5,14390 <__sflush_r+0xa0>
   14378:	00442703          	lw	a4,4(s0)
   1437c:	03042783          	lw	a5,48(s0)
   14380:	40e60633          	sub	a2,a2,a4
   14384:	00078663          	beqz	a5,14390 <__sflush_r+0xa0>
   14388:	03c42783          	lw	a5,60(s0)
   1438c:	40f60633          	sub	a2,a2,a5
   14390:	01c42583          	lw	a1,28(s0)
   14394:	00000693          	li	a3,0
   14398:	00098513          	mv	a0,s3
   1439c:	000800e7          	jalr	a6
   143a0:	fff00713          	li	a4,-1
   143a4:	00c41783          	lh	a5,12(s0)
   143a8:	12e51c63          	bne	a0,a4,144e0 <__sflush_r+0x1f0>
   143ac:	0009a683          	lw	a3,0(s3)
   143b0:	01d00713          	li	a4,29
   143b4:	18d76263          	bltu	a4,a3,14538 <__sflush_r+0x248>
   143b8:	20400737          	lui	a4,0x20400
   143bc:	00170713          	addi	a4,a4,1 # 20400001 <__BSS_END__+0x203ea6d9>
   143c0:	00d75733          	srl	a4,a4,a3
   143c4:	00177713          	andi	a4,a4,1
   143c8:	16070863          	beqz	a4,14538 <__sflush_r+0x248>
   143cc:	01042683          	lw	a3,16(s0)
   143d0:	fffff737          	lui	a4,0xfffff
   143d4:	7ff70713          	addi	a4,a4,2047 # fffff7ff <__BSS_END__+0xfffe9ed7>
   143d8:	00e7f733          	and	a4,a5,a4
   143dc:	00e41623          	sh	a4,12(s0)
   143e0:	00042223          	sw	zero,4(s0)
   143e4:	00d42023          	sw	a3,0(s0)
   143e8:	01379713          	slli	a4,a5,0x13
   143ec:	00075663          	bgez	a4,143f8 <__sflush_r+0x108>
   143f0:	0009a783          	lw	a5,0(s3)
   143f4:	10078863          	beqz	a5,14504 <__sflush_r+0x214>
   143f8:	03042583          	lw	a1,48(s0)
   143fc:	0099a023          	sw	s1,0(s3)
   14400:	10058a63          	beqz	a1,14514 <__sflush_r+0x224>
   14404:	04040793          	addi	a5,s0,64
   14408:	00f58663          	beq	a1,a5,14414 <__sflush_r+0x124>
   1440c:	00098513          	mv	a0,s3
   14410:	a64ff0ef          	jal	13674 <_free_r>
   14414:	01412483          	lw	s1,20(sp)
   14418:	02042823          	sw	zero,48(s0)
   1441c:	01c12083          	lw	ra,28(sp)
   14420:	01812403          	lw	s0,24(sp)
   14424:	00c12983          	lw	s3,12(sp)
   14428:	00000513          	li	a0,0
   1442c:	02010113          	addi	sp,sp,32
   14430:	00008067          	ret
   14434:	01212823          	sw	s2,16(sp)
   14438:	0105a903          	lw	s2,16(a1)
   1443c:	08090a63          	beqz	s2,144d0 <__sflush_r+0x1e0>
   14440:	00912a23          	sw	s1,20(sp)
   14444:	0005a483          	lw	s1,0(a1)
   14448:	00377713          	andi	a4,a4,3
   1444c:	0125a023          	sw	s2,0(a1)
   14450:	412484b3          	sub	s1,s1,s2
   14454:	00000793          	li	a5,0
   14458:	00071463          	bnez	a4,14460 <__sflush_r+0x170>
   1445c:	0145a783          	lw	a5,20(a1)
   14460:	00f42423          	sw	a5,8(s0)
   14464:	00904863          	bgtz	s1,14474 <__sflush_r+0x184>
   14468:	0640006f          	j	144cc <__sflush_r+0x1dc>
   1446c:	00a90933          	add	s2,s2,a0
   14470:	04905e63          	blez	s1,144cc <__sflush_r+0x1dc>
   14474:	02442783          	lw	a5,36(s0)
   14478:	01c42583          	lw	a1,28(s0)
   1447c:	00048693          	mv	a3,s1
   14480:	00090613          	mv	a2,s2
   14484:	00098513          	mv	a0,s3
   14488:	000780e7          	jalr	a5
   1448c:	40a484b3          	sub	s1,s1,a0
   14490:	fca04ee3          	bgtz	a0,1446c <__sflush_r+0x17c>
   14494:	00c45783          	lhu	a5,12(s0)
   14498:	01012903          	lw	s2,16(sp)
   1449c:	0407e793          	ori	a5,a5,64
   144a0:	01c12083          	lw	ra,28(sp)
   144a4:	00f41623          	sh	a5,12(s0)
   144a8:	01812403          	lw	s0,24(sp)
   144ac:	01412483          	lw	s1,20(sp)
   144b0:	00c12983          	lw	s3,12(sp)
   144b4:	fff00513          	li	a0,-1
   144b8:	02010113          	addi	sp,sp,32
   144bc:	00008067          	ret
   144c0:	03c5a683          	lw	a3,60(a1)
   144c4:	e6d044e3          	bgtz	a3,1432c <__sflush_r+0x3c>
   144c8:	f55ff06f          	j	1441c <__sflush_r+0x12c>
   144cc:	01412483          	lw	s1,20(sp)
   144d0:	01012903          	lw	s2,16(sp)
   144d4:	f49ff06f          	j	1441c <__sflush_r+0x12c>
   144d8:	05042603          	lw	a2,80(s0)
   144dc:	e95ff06f          	j	14370 <__sflush_r+0x80>
   144e0:	01042683          	lw	a3,16(s0)
   144e4:	fffff737          	lui	a4,0xfffff
   144e8:	7ff70713          	addi	a4,a4,2047 # fffff7ff <__BSS_END__+0xfffe9ed7>
   144ec:	00e7f733          	and	a4,a5,a4
   144f0:	00e41623          	sh	a4,12(s0)
   144f4:	00042223          	sw	zero,4(s0)
   144f8:	00d42023          	sw	a3,0(s0)
   144fc:	01379713          	slli	a4,a5,0x13
   14500:	ee075ce3          	bgez	a4,143f8 <__sflush_r+0x108>
   14504:	03042583          	lw	a1,48(s0)
   14508:	04a42823          	sw	a0,80(s0)
   1450c:	0099a023          	sw	s1,0(s3)
   14510:	ee059ae3          	bnez	a1,14404 <__sflush_r+0x114>
   14514:	01412483          	lw	s1,20(sp)
   14518:	f05ff06f          	j	1441c <__sflush_r+0x12c>
   1451c:	0009a783          	lw	a5,0(s3)
   14520:	e40784e3          	beqz	a5,14368 <__sflush_r+0x78>
   14524:	fe378713          	addi	a4,a5,-29
   14528:	00070c63          	beqz	a4,14540 <__sflush_r+0x250>
   1452c:	fea78793          	addi	a5,a5,-22
   14530:	00078863          	beqz	a5,14540 <__sflush_r+0x250>
   14534:	00c45783          	lhu	a5,12(s0)
   14538:	0407e793          	ori	a5,a5,64
   1453c:	f65ff06f          	j	144a0 <__sflush_r+0x1b0>
   14540:	0099a023          	sw	s1,0(s3)
   14544:	01412483          	lw	s1,20(sp)
   14548:	ed5ff06f          	j	1441c <__sflush_r+0x12c>

0001454c <_fflush_r>:
   1454c:	00050793          	mv	a5,a0
   14550:	00050663          	beqz	a0,1455c <_fflush_r+0x10>
   14554:	03452703          	lw	a4,52(a0)
   14558:	00070e63          	beqz	a4,14574 <_fflush_r+0x28>
   1455c:	00c59703          	lh	a4,12(a1)
   14560:	00071663          	bnez	a4,1456c <_fflush_r+0x20>
   14564:	00000513          	li	a0,0
   14568:	00008067          	ret
   1456c:	00078513          	mv	a0,a5
   14570:	d81ff06f          	j	142f0 <__sflush_r>
   14574:	fe010113          	addi	sp,sp,-32
   14578:	00b12623          	sw	a1,12(sp)
   1457c:	00112e23          	sw	ra,28(sp)
   14580:	00a12423          	sw	a0,8(sp)
   14584:	eb0fe0ef          	jal	12c34 <__sinit>
   14588:	00c12583          	lw	a1,12(sp)
   1458c:	00812783          	lw	a5,8(sp)
   14590:	00c59703          	lh	a4,12(a1)
   14594:	00070a63          	beqz	a4,145a8 <_fflush_r+0x5c>
   14598:	01c12083          	lw	ra,28(sp)
   1459c:	00078513          	mv	a0,a5
   145a0:	02010113          	addi	sp,sp,32
   145a4:	d4dff06f          	j	142f0 <__sflush_r>
   145a8:	01c12083          	lw	ra,28(sp)
   145ac:	00000513          	li	a0,0
   145b0:	02010113          	addi	sp,sp,32
   145b4:	00008067          	ret

000145b8 <fflush>:
   145b8:	06050063          	beqz	a0,14618 <fflush+0x60>
   145bc:	00050593          	mv	a1,a0
   145c0:	ddc1a503          	lw	a0,-548(gp) # 155ec <_impure_ptr>
   145c4:	00050663          	beqz	a0,145d0 <fflush+0x18>
   145c8:	03452783          	lw	a5,52(a0)
   145cc:	00078c63          	beqz	a5,145e4 <fflush+0x2c>
   145d0:	00c59783          	lh	a5,12(a1)
   145d4:	00079663          	bnez	a5,145e0 <fflush+0x28>
   145d8:	00000513          	li	a0,0
   145dc:	00008067          	ret
   145e0:	d11ff06f          	j	142f0 <__sflush_r>
   145e4:	fe010113          	addi	sp,sp,-32
   145e8:	00b12623          	sw	a1,12(sp)
   145ec:	00a12423          	sw	a0,8(sp)
   145f0:	00112e23          	sw	ra,28(sp)
   145f4:	e40fe0ef          	jal	12c34 <__sinit>
   145f8:	00c12583          	lw	a1,12(sp)
   145fc:	00812503          	lw	a0,8(sp)
   14600:	00c59783          	lh	a5,12(a1)
   14604:	02079863          	bnez	a5,14634 <fflush+0x7c>
   14608:	01c12083          	lw	ra,28(sp)
   1460c:	00000513          	li	a0,0
   14610:	02010113          	addi	sp,sp,32
   14614:	00008067          	ret
   14618:	00015637          	lui	a2,0x15
   1461c:	000145b7          	lui	a1,0x14
   14620:	00015537          	lui	a0,0x15
   14624:	01060613          	addi	a2,a2,16 # 15010 <__sglue>
   14628:	54c58593          	addi	a1,a1,1356 # 1454c <_fflush_r>
   1462c:	02050513          	addi	a0,a0,32 # 15020 <_impure_data>
   14630:	e60fe06f          	j	12c90 <_fwalk_sglue>
   14634:	01c12083          	lw	ra,28(sp)
   14638:	02010113          	addi	sp,sp,32
   1463c:	cb5ff06f          	j	142f0 <__sflush_r>

00014640 <_sbrk_r>:
   14640:	ff010113          	addi	sp,sp,-16
   14644:	00812423          	sw	s0,8(sp)
   14648:	00912223          	sw	s1,4(sp)
   1464c:	00050493          	mv	s1,a0
   14650:	00058513          	mv	a0,a1
   14654:	00112623          	sw	ra,12(sp)
   14658:	de01aa23          	sw	zero,-524(gp) # 15604 <errno>
   1465c:	220000ef          	jal	1487c <_sbrk>
   14660:	fff00793          	li	a5,-1
   14664:	00f50c63          	beq	a0,a5,1467c <_sbrk_r+0x3c>
   14668:	00c12083          	lw	ra,12(sp)
   1466c:	00812403          	lw	s0,8(sp)
   14670:	00412483          	lw	s1,4(sp)
   14674:	01010113          	addi	sp,sp,16
   14678:	00008067          	ret
   1467c:	df41a783          	lw	a5,-524(gp) # 15604 <errno>
   14680:	fe0784e3          	beqz	a5,14668 <_sbrk_r+0x28>
   14684:	00c12083          	lw	ra,12(sp)
   14688:	00812403          	lw	s0,8(sp)
   1468c:	00f4a023          	sw	a5,0(s1)
   14690:	00412483          	lw	s1,4(sp)
   14694:	01010113          	addi	sp,sp,16
   14698:	00008067          	ret

0001469c <__libc_fini_array>:
   1469c:	ff010113          	addi	sp,sp,-16
   146a0:	00812423          	sw	s0,8(sp)
   146a4:	000157b7          	lui	a5,0x15
   146a8:	00015437          	lui	s0,0x15
   146ac:	00c78793          	addi	a5,a5,12 # 1500c <__fini_array_end>
   146b0:	00840413          	addi	s0,s0,8 # 15008 <__do_global_dtors_aux_fini_array_entry>
   146b4:	408787b3          	sub	a5,a5,s0
   146b8:	00912223          	sw	s1,4(sp)
   146bc:	00112623          	sw	ra,12(sp)
   146c0:	4027d493          	srai	s1,a5,0x2
   146c4:	02048063          	beqz	s1,146e4 <__libc_fini_array+0x48>
   146c8:	ffc40413          	addi	s0,s0,-4
   146cc:	00f40433          	add	s0,s0,a5
   146d0:	00042783          	lw	a5,0(s0)
   146d4:	fff48493          	addi	s1,s1,-1
   146d8:	ffc40413          	addi	s0,s0,-4
   146dc:	000780e7          	jalr	a5
   146e0:	fe0498e3          	bnez	s1,146d0 <__libc_fini_array+0x34>
   146e4:	00c12083          	lw	ra,12(sp)
   146e8:	00812403          	lw	s0,8(sp)
   146ec:	00412483          	lw	s1,4(sp)
   146f0:	01010113          	addi	sp,sp,16
   146f4:	00008067          	ret

000146f8 <__register_exitproc>:
   146f8:	df81a783          	lw	a5,-520(gp) # 15608 <__atexit>
   146fc:	04078c63          	beqz	a5,14754 <__register_exitproc+0x5c>
   14700:	0047a703          	lw	a4,4(a5)
   14704:	01f00813          	li	a6,31
   14708:	06e84e63          	blt	a6,a4,14784 <__register_exitproc+0x8c>
   1470c:	00271813          	slli	a6,a4,0x2
   14710:	02050663          	beqz	a0,1473c <__register_exitproc+0x44>
   14714:	01078333          	add	t1,a5,a6
   14718:	08c32423          	sw	a2,136(t1)
   1471c:	1887a883          	lw	a7,392(a5)
   14720:	00100613          	li	a2,1
   14724:	00e61633          	sll	a2,a2,a4
   14728:	00c8e8b3          	or	a7,a7,a2
   1472c:	1917a423          	sw	a7,392(a5)
   14730:	10d32423          	sw	a3,264(t1)
   14734:	00200693          	li	a3,2
   14738:	02d50463          	beq	a0,a3,14760 <__register_exitproc+0x68>
   1473c:	00170713          	addi	a4,a4,1
   14740:	00e7a223          	sw	a4,4(a5)
   14744:	010787b3          	add	a5,a5,a6
   14748:	00b7a423          	sw	a1,8(a5)
   1474c:	00000513          	li	a0,0
   14750:	00008067          	ret
   14754:	f8818793          	addi	a5,gp,-120 # 15798 <__atexit0>
   14758:	def1ac23          	sw	a5,-520(gp) # 15608 <__atexit>
   1475c:	fa5ff06f          	j	14700 <__register_exitproc+0x8>
   14760:	18c7a683          	lw	a3,396(a5)
   14764:	00170713          	addi	a4,a4,1
   14768:	00e7a223          	sw	a4,4(a5)
   1476c:	00c6e6b3          	or	a3,a3,a2
   14770:	18d7a623          	sw	a3,396(a5)
   14774:	010787b3          	add	a5,a5,a6
   14778:	00b7a423          	sw	a1,8(a5)
   1477c:	00000513          	li	a0,0
   14780:	00008067          	ret
   14784:	fff00513          	li	a0,-1
   14788:	00008067          	ret

0001478c <_close>:
   1478c:	03900893          	li	a7,57
   14790:	00000073          	ecall
   14794:	00054463          	bltz	a0,1479c <_close+0x10>
   14798:	00008067          	ret
   1479c:	fe010113          	addi	sp,sp,-32
   147a0:	00112e23          	sw	ra,28(sp)
   147a4:	00a12623          	sw	a0,12(sp)
   147a8:	96dfe0ef          	jal	13114 <__errno>
   147ac:	00c12783          	lw	a5,12(sp)
   147b0:	01c12083          	lw	ra,28(sp)
   147b4:	40f007b3          	neg	a5,a5
   147b8:	00f52023          	sw	a5,0(a0)
   147bc:	fff00793          	li	a5,-1
   147c0:	00078513          	mv	a0,a5
   147c4:	02010113          	addi	sp,sp,32
   147c8:	00008067          	ret

000147cc <_exit>:
   147cc:	05d00893          	li	a7,93
   147d0:	00000073          	ecall
   147d4:	00054463          	bltz	a0,147dc <_exit+0x10>
   147d8:	0000006f          	j	147d8 <_exit+0xc>
   147dc:	fe010113          	addi	sp,sp,-32
   147e0:	00112e23          	sw	ra,28(sp)
   147e4:	00a12623          	sw	a0,12(sp)
   147e8:	92dfe0ef          	jal	13114 <__errno>
   147ec:	00c12783          	lw	a5,12(sp)
   147f0:	40f007b3          	neg	a5,a5
   147f4:	00f52023          	sw	a5,0(a0)
   147f8:	0000006f          	j	147f8 <_exit+0x2c>

000147fc <_lseek>:
   147fc:	03e00893          	li	a7,62
   14800:	00000073          	ecall
   14804:	00054463          	bltz	a0,1480c <_lseek+0x10>
   14808:	00008067          	ret
   1480c:	fe010113          	addi	sp,sp,-32
   14810:	00112e23          	sw	ra,28(sp)
   14814:	00a12623          	sw	a0,12(sp)
   14818:	8fdfe0ef          	jal	13114 <__errno>
   1481c:	00c12783          	lw	a5,12(sp)
   14820:	01c12083          	lw	ra,28(sp)
   14824:	40f007b3          	neg	a5,a5
   14828:	00f52023          	sw	a5,0(a0)
   1482c:	fff00793          	li	a5,-1
   14830:	00078513          	mv	a0,a5
   14834:	02010113          	addi	sp,sp,32
   14838:	00008067          	ret

0001483c <_read>:
   1483c:	03f00893          	li	a7,63
   14840:	00000073          	ecall
   14844:	00054463          	bltz	a0,1484c <_read+0x10>
   14848:	00008067          	ret
   1484c:	fe010113          	addi	sp,sp,-32
   14850:	00112e23          	sw	ra,28(sp)
   14854:	00a12623          	sw	a0,12(sp)
   14858:	8bdfe0ef          	jal	13114 <__errno>
   1485c:	00c12783          	lw	a5,12(sp)
   14860:	01c12083          	lw	ra,28(sp)
   14864:	40f007b3          	neg	a5,a5
   14868:	00f52023          	sw	a5,0(a0)
   1486c:	fff00793          	li	a5,-1
   14870:	00078513          	mv	a0,a5
   14874:	02010113          	addi	sp,sp,32
   14878:	00008067          	ret

0001487c <_sbrk>:
   1487c:	e081a783          	lw	a5,-504(gp) # 15618 <heap_end.0>
   14880:	ff010113          	addi	sp,sp,-16
   14884:	00112623          	sw	ra,12(sp)
   14888:	00050713          	mv	a4,a0
   1488c:	02079063          	bnez	a5,148ac <_sbrk+0x30>
   14890:	0d600893          	li	a7,214
   14894:	00000513          	li	a0,0
   14898:	00000073          	ecall
   1489c:	fff00793          	li	a5,-1
   148a0:	02f50c63          	beq	a0,a5,148d8 <_sbrk+0x5c>
   148a4:	00050793          	mv	a5,a0
   148a8:	e0a1a423          	sw	a0,-504(gp) # 15618 <heap_end.0>
   148ac:	00f70533          	add	a0,a4,a5
   148b0:	0d600893          	li	a7,214
   148b4:	00000073          	ecall
   148b8:	e081a783          	lw	a5,-504(gp) # 15618 <heap_end.0>
   148bc:	00f70733          	add	a4,a4,a5
   148c0:	00e51c63          	bne	a0,a4,148d8 <_sbrk+0x5c>
   148c4:	00c12083          	lw	ra,12(sp)
   148c8:	e0a1a423          	sw	a0,-504(gp) # 15618 <heap_end.0>
   148cc:	00078513          	mv	a0,a5
   148d0:	01010113          	addi	sp,sp,16
   148d4:	00008067          	ret
   148d8:	83dfe0ef          	jal	13114 <__errno>
   148dc:	00c12083          	lw	ra,12(sp)
   148e0:	00c00793          	li	a5,12
   148e4:	00f52023          	sw	a5,0(a0)
   148e8:	fff00513          	li	a0,-1
   148ec:	01010113          	addi	sp,sp,16
   148f0:	00008067          	ret

000148f4 <_write>:
   148f4:	04000893          	li	a7,64
   148f8:	00000073          	ecall
   148fc:	00054463          	bltz	a0,14904 <_write+0x10>
   14900:	00008067          	ret
   14904:	fe010113          	addi	sp,sp,-32
   14908:	00112e23          	sw	ra,28(sp)
   1490c:	00a12623          	sw	a0,12(sp)
   14910:	805fe0ef          	jal	13114 <__errno>
   14914:	00c12783          	lw	a5,12(sp)
   14918:	01c12083          	lw	ra,28(sp)
   1491c:	40f007b3          	neg	a5,a5
   14920:	00f52023          	sw	a5,0(a0)
   14924:	fff00793          	li	a5,-1
   14928:	00078513          	mv	a0,a5
   1492c:	02010113          	addi	sp,sp,32
   14930:	00008067          	ret


test/mlp-pre-test/src.elf:     file format elf32-littleriscv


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
  7c:	00002117          	auipc	sp,0x2
  80:	f8410113          	addi	sp,sp,-124 # 2000 <_stack_start>

00000084 <_start>:
  84:	00001d17          	auipc	s10,0x1
  88:	f88d0d13          	addi	s10,s10,-120 # 100c <mma_done>
  8c:	00001d97          	auipc	s11,0x1
  90:	f88d8d93          	addi	s11,s11,-120 # 1014 <_bss_end>
  94:	01bd5863          	bge	s10,s11,a4 <main_entry>

00000098 <zero_loop>:
  98:	000d2023          	sw	zero,0(s10)
  9c:	004d0d13          	addi	s10,s10,4
  a0:	ffaddce3          	bge	s11,s10,98 <zero_loop>

000000a4 <main_entry>:
  a4:	00000513          	li	a0,0
  a8:	00000593          	li	a1,0
  ac:	12c000ef          	jal	1d8 <__DTOR_END__>

000000b0 <_end>:
  b0:	0000006f          	j	b0 <_end>

000000b4 <machine_trap_handler>:
  b4:	ff010113          	addi	sp,sp,-16
  b8:	00e12623          	sw	a4,12(sp)
  bc:	00f12423          	sw	a5,8(sp)
  c0:	342027f3          	csrr	a5,mcause
  c4:	0007ca63          	bltz	a5,d8 <machine_trap_handler+0x24>
  c8:	00c12703          	lw	a4,12(sp)
  cc:	00812783          	lw	a5,8(sp)
  d0:	01010113          	addi	sp,sp,16
  d4:	30200073          	mret
  d8:	00179793          	slli	a5,a5,0x1
  dc:	0017d793          	srli	a5,a5,0x1
  e0:	00300713          	li	a4,3
  e4:	02e78463          	beq	a5,a4,10c <machine_trap_handler+0x58>
  e8:	00b00713          	li	a4,11
  ec:	fce79ee3          	bne	a5,a4,c8 <machine_trap_handler+0x14>
  f0:	000017b7          	lui	a5,0x1
  f4:	00100713          	li	a4,1
  f8:	00e7a823          	sw	a4,16(a5) # 1010 <dma_done>
  fc:	00c12703          	lw	a4,12(sp)
 100:	00812783          	lw	a5,8(sp)
 104:	01010113          	addi	sp,sp,16
 108:	30200073          	mret
 10c:	000017b7          	lui	a5,0x1
 110:	00100713          	li	a4,1
 114:	00e7a623          	sw	a4,12(a5) # 100c <mma_done>
 118:	00c12703          	lw	a4,12(sp)
 11c:	00812783          	lw	a5,8(sp)
 120:	01010113          	addi	sp,sp,16
 124:	30200073          	mret

00000128 <DMA_config_Load>:
 128:	1a110737          	lui	a4,0x1a110
 12c:	00c72023          	sw	a2,0(a4) # 1a110000 <_stack_start+0x1a10e000>
 130:	00a72223          	sw	a0,4(a4)
 134:	00070793          	mv	a5,a4
 138:	00b72423          	sw	a1,8(a4)
 13c:	00100713          	li	a4,1
 140:	00e7a623          	sw	a4,12(a5)
 144:	00008067          	ret

00000148 <DMA_config_Store>:
 148:	1a110737          	lui	a4,0x1a110
 14c:	00c72023          	sw	a2,0(a4) # 1a110000 <_stack_start+0x1a10e000>
 150:	00a72223          	sw	a0,4(a4)
 154:	00070793          	mv	a5,a4
 158:	00b72423          	sw	a1,8(a4)
 15c:	00100713          	li	a4,1
 160:	00e7a623          	sw	a4,12(a5)
 164:	00008067          	ret

00000168 <DMA_runLoad>:
 168:	000017b7          	lui	a5,0x1
 16c:	0007a823          	sw	zero,16(a5) # 1010 <dma_done>
 170:	00200713          	li	a4,2
 174:	1a1107b7          	lui	a5,0x1a110
 178:	00e7a623          	sw	a4,12(a5) # 1a11000c <_stack_start+0x1a10e00c>
 17c:	00008067          	ret

00000180 <DMA_runStore>:
 180:	000017b7          	lui	a5,0x1
 184:	0007a823          	sw	zero,16(a5) # 1010 <dma_done>
 188:	00300713          	li	a4,3
 18c:	1a1107b7          	lui	a5,0x1a110
 190:	00e7a623          	sw	a4,12(a5) # 1a11000c <_stack_start+0x1a10e00c>
 194:	00008067          	ret

00000198 <MMA_config>:
 198:	1a1107b7          	lui	a5,0x1a110
 19c:	00a7a823          	sw	a0,16(a5) # 1a110010 <_stack_start+0x1a10e010>
 1a0:	00b7aa23          	sw	a1,20(a5)
 1a4:	00c7ac23          	sw	a2,24(a5)
 1a8:	00d7ae23          	sw	a3,28(a5)
 1ac:	00008067          	ret

000001b0 <ReLU_f>:
 1b0:	00052783          	lw	a5,0(a0)
 1b4:	80000737          	lui	a4,0x80000
 1b8:	00f77663          	bgeu	a4,a5,1c4 <ReLU_f+0x14>
 1bc:	00000793          	li	a5,0
 1c0:	00f52023          	sw	a5,0(a0)
 1c4:	00008067          	ret

000001c8 <__CTOR_LIST__>:
	...

000001d0 <__CTOR_END__>:
	...

Disassembly of section .text.startup:

000001d8 <main>:
 1d8:	00800793          	li	a5,8
 1dc:	3007a073          	csrs	mstatus,a5
 1e0:	000017b7          	lui	a5,0x1
 1e4:	80878793          	addi	a5,a5,-2040 # 808 <_min_stack+0x308>
 1e8:	000015b7          	lui	a1,0x1
 1ec:	3047a073          	csrs	mie,a5
 1f0:	0b400793          	li	a5,180
 1f4:	30579073          	csrw	mtvec,a5
 1f8:	000017b7          	lui	a5,0x1
 1fc:	0007a503          	lw	a0,0(a5) # 1000 <_stack_len+0x600>
 200:	000017b7          	lui	a5,0x1
 204:	0047a603          	lw	a2,4(a5) # 1004 <_stack_len+0x604>
 208:	00001737          	lui	a4,0x1
 20c:	00872683          	lw	a3,8(a4) # 1008 <_stack_len+0x608>
 210:	00a5a023          	sw	a0,0(a1) # 1000 <_stack_len+0x600>
 214:	00c5a223          	sw	a2,4(a1)
 218:	00d5a423          	sw	a3,8(a1)
 21c:	00a5a623          	sw	a0,12(a1)
 220:	00c5a823          	sw	a2,16(a1)
 224:	00d5aa23          	sw	a3,20(a1)
 228:	00100793          	li	a5,1
 22c:	1a110737          	lui	a4,0x1a110
 230:	00f72823          	sw	a5,16(a4) # 1a110010 <_stack_start+0x1a10e010>
 234:	1a1106b7          	lui	a3,0x1a110
 238:	00300713          	li	a4,3
 23c:	00e6aa23          	sw	a4,20(a3) # 1a110014 <_stack_start+0x1a10e014>
 240:	00e6ac23          	sw	a4,24(a3)
 244:	00f6ae23          	sw	a5,28(a3)
 248:	1a110637          	lui	a2,0x1a110
 24c:	00e62023          	sw	a4,0(a2) # 1a110000 <_stack_start+0x1a10e000>
 250:	00b62223          	sw	a1,4(a2)
 254:	00062423          	sw	zero,8(a2)
 258:	00f62623          	sw	a5,12(a2)
 25c:	000017b7          	lui	a5,0x1
 260:	0007a823          	sw	zero,16(a5) # 1010 <dma_done>
 264:	00200693          	li	a3,2
 268:	00d62623          	sw	a3,12(a2)
 26c:	0107a703          	lw	a4,16(a5)
 270:	fe070ee3          	beqz	a4,26c <main+0x94>
 274:	1a110737          	lui	a4,0x1a110
 278:	00300593          	li	a1,3
 27c:	00001637          	lui	a2,0x1
 280:	00b72023          	sw	a1,0(a4) # 1a110000 <_stack_start+0x1a10e000>
 284:	00c60613          	addi	a2,a2,12 # 100c <mma_done>
 288:	00c72223          	sw	a2,4(a4)
 28c:	00b72423          	sw	a1,8(a4)
 290:	00100693          	li	a3,1
 294:	00d72623          	sw	a3,12(a4)
 298:	0007a823          	sw	zero,16(a5)
 29c:	00200693          	li	a3,2
 2a0:	00d72623          	sw	a3,12(a4)
 2a4:	0107a703          	lw	a4,16(a5)
 2a8:	fe070ee3          	beqz	a4,2a4 <main+0xcc>
 2ac:	000016b7          	lui	a3,0x1
 2b0:	00c6a703          	lw	a4,12(a3) # 100c <mma_done>
 2b4:	fe070ee3          	beqz	a4,2b0 <main+0xd8>
 2b8:	0006a623          	sw	zero,12(a3)
 2bc:	1a110737          	lui	a4,0x1a110
 2c0:	00100593          	li	a1,1
 2c4:	00b72023          	sw	a1,0(a4) # 1a110000 <_stack_start+0x1a10e000>
 2c8:	00600513          	li	a0,6
 2cc:	00001637          	lui	a2,0x1
 2d0:	00a72223          	sw	a0,4(a4)
 2d4:	01860613          	addi	a2,a2,24 # 1018 <_bss_end+0x4>
 2d8:	00c72423          	sw	a2,8(a4)
 2dc:	00b72623          	sw	a1,12(a4)
 2e0:	0007a823          	sw	zero,16(a5)
 2e4:	00300693          	li	a3,3
 2e8:	00d72623          	sw	a3,12(a4)
 2ec:	0107a703          	lw	a4,16(a5)
 2f0:	fe070ee3          	beqz	a4,2ec <main+0x114>
 2f4:	000017b7          	lui	a5,0x1
 2f8:	0187a703          	lw	a4,24(a5) # 1018 <_bss_end+0x4>
 2fc:	800006b7          	lui	a3,0x80000
 300:	01878793          	addi	a5,a5,24
 304:	00e6f663          	bgeu	a3,a4,310 <main+0x138>
 308:	00000713          	li	a4,0
 30c:	00e7a023          	sw	a4,0(a5)
 310:	0000006f          	j	310 <main+0x138>

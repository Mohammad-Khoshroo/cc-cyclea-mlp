
test/write-read/src.elf:     file format elf32-littleriscv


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
  88:	fccd0d13          	addi	s10,s10,-52 # 1050 <_bss_end>
  8c:	00001d97          	auipc	s11,0x1
  90:	fc4d8d93          	addi	s11,s11,-60 # 1050 <_bss_end>
  94:	01bd5863          	bge	s10,s11,a4 <main_entry>

00000098 <zero_loop>:
  98:	000d2023          	sw	zero,0(s10)
  9c:	004d0d13          	addi	s10,s10,4
  a0:	ffaddce3          	bge	s11,s10,98 <zero_loop>

000000a4 <main_entry>:
  a4:	00000513          	li	a0,0
  a8:	00000593          	li	a1,0
  ac:	0a0000ef          	jal	14c <__DTOR_END__>

000000b0 <_end>:
  b0:	0000006f          	j	b0 <_end>

000000b4 <write_word_to_memory>:
  b4:	000017b7          	lui	a5,0x1
  b8:	00f50533          	add	a0,a0,a5
  bc:	00b52023          	sw	a1,0(a0)
  c0:	00008067          	ret

000000c4 <read_word_from_memory>:
  c4:	000017b7          	lui	a5,0x1
  c8:	00f50533          	add	a0,a0,a5
  cc:	00052503          	lw	a0,0(a0)
  d0:	00008067          	ret

000000d4 <write_array_to_memory>:
  d4:	02c05863          	blez	a2,104 <write_array_to_memory+0x30>
  d8:	00001737          	lui	a4,0x1
  dc:	00058793          	mv	a5,a1
  e0:	00261613          	slli	a2,a2,0x2
  e4:	00e50533          	add	a0,a0,a4
  e8:	00c585b3          	add	a1,a1,a2
  ec:	40f50533          	sub	a0,a0,a5
  f0:	0007a683          	lw	a3,0(a5) # 1000 <_stack_len+0x600>
  f4:	00f50733          	add	a4,a0,a5
  f8:	00478793          	addi	a5,a5,4
  fc:	00d72023          	sw	a3,0(a4) # 1000 <_stack_len+0x600>
 100:	feb798e3          	bne	a5,a1,f0 <write_array_to_memory+0x1c>
 104:	00008067          	ret

00000108 <read_array_from_memory>:
 108:	02c05863          	blez	a2,138 <read_array_from_memory+0x30>
 10c:	00001737          	lui	a4,0x1
 110:	00058793          	mv	a5,a1
 114:	00261613          	slli	a2,a2,0x2
 118:	00e50533          	add	a0,a0,a4
 11c:	00c585b3          	add	a1,a1,a2
 120:	40f50533          	sub	a0,a0,a5
 124:	00f50733          	add	a4,a0,a5
 128:	00072703          	lw	a4,0(a4) # 1000 <_stack_len+0x600>
 12c:	00478793          	addi	a5,a5,4
 130:	fee7ae23          	sw	a4,-4(a5)
 134:	feb798e3          	bne	a5,a1,124 <read_array_from_memory+0x1c>
 138:	00008067          	ret

0000013c <__CTOR_LIST__>:
	...

00000144 <__CTOR_END__>:
	...

Disassembly of section .text.startup:

0000014c <main>:
 14c:	000017b7          	lui	a5,0x1
 150:	00078793          	mv	a5,a5
 154:	0047a683          	lw	a3,4(a5) # 1004 <_stack_len+0x604>
 158:	f3010113          	addi	sp,sp,-208
 15c:	0087a703          	lw	a4,8(a5)
 160:	0007a603          	lw	a2,0(a5)
 164:	00d12623          	sw	a3,12(sp)
 168:	0107a683          	lw	a3,16(a5)
 16c:	00e12823          	sw	a4,16(sp)
 170:	0147a703          	lw	a4,20(a5)
 174:	00c12423          	sw	a2,8(sp)
 178:	00d12c23          	sw	a3,24(sp)
 17c:	00c7a603          	lw	a2,12(a5)
 180:	01c7a683          	lw	a3,28(a5)
 184:	00e12e23          	sw	a4,28(sp)
 188:	0207a703          	lw	a4,32(a5)
 18c:	00c12a23          	sw	a2,20(sp)
 190:	02d12223          	sw	a3,36(sp)
 194:	0187a603          	lw	a2,24(a5)
 198:	0287a683          	lw	a3,40(a5)
 19c:	02e12423          	sw	a4,40(sp)
 1a0:	02c7a703          	lw	a4,44(a5)
 1a4:	02c12023          	sw	a2,32(sp)
 1a8:	02d12823          	sw	a3,48(sp)
 1ac:	0247a603          	lw	a2,36(a5)
 1b0:	0307a683          	lw	a3,48(a5)
 1b4:	02e12a23          	sw	a4,52(sp)
 1b8:	0347a703          	lw	a4,52(a5)
 1bc:	0387a883          	lw	a7,56(a5)
 1c0:	03c7a803          	lw	a6,60(a5)
 1c4:	0407a503          	lw	a0,64(a5)
 1c8:	02c12623          	sw	a2,44(sp)
 1cc:	02d12c23          	sw	a3,56(sp)
 1d0:	0447a603          	lw	a2,68(a5)
 1d4:	0487a683          	lw	a3,72(a5)
 1d8:	04c7a783          	lw	a5,76(a5)
 1dc:	02e12e23          	sw	a4,60(sp)
 1e0:	000015b7          	lui	a1,0x1
 1e4:	00810713          	addi	a4,sp,8
 1e8:	04f12a23          	sw	a5,84(sp)
 1ec:	05112023          	sw	a7,64(sp)
 1f0:	05012223          	sw	a6,68(sp)
 1f4:	04a12423          	sw	a0,72(sp)
 1f8:	04c12623          	sw	a2,76(sp)
 1fc:	04d12823          	sw	a3,80(sp)
 200:	40e585b3          	sub	a1,a1,a4
 204:	03010793          	addi	a5,sp,48
 208:	00072603          	lw	a2,0(a4)
 20c:	00e586b3          	add	a3,a1,a4
 210:	00470713          	addi	a4,a4,4
 214:	00c6a023          	sw	a2,0(a3)
 218:	fee798e3          	bne	a5,a4,208 <main+0xbc>
 21c:	00001637          	lui	a2,0x1
 220:	02860613          	addi	a2,a2,40 # 1028 <_stack_len+0x628>
 224:	40f60633          	sub	a2,a2,a5
 228:	05810513          	addi	a0,sp,88
 22c:	0007a683          	lw	a3,0(a5)
 230:	00f60733          	add	a4,a2,a5
 234:	00478793          	addi	a5,a5,4
 238:	00d72023          	sw	a3,0(a4)
 23c:	fef518e3          	bne	a0,a5,22c <main+0xe0>
 240:	08010793          	addi	a5,sp,128
 244:	00001637          	lui	a2,0x1
 248:	00078713          	mv	a4,a5
 24c:	40f60633          	sub	a2,a2,a5
 250:	0a810593          	addi	a1,sp,168
 254:	00e606b3          	add	a3,a2,a4
 258:	0006a683          	lw	a3,0(a3)
 25c:	00470713          	addi	a4,a4,4
 260:	fed72e23          	sw	a3,-4(a4)
 264:	feb718e3          	bne	a4,a1,254 <main+0x108>
 268:	00001837          	lui	a6,0x1
 26c:	02880813          	addi	a6,a6,40 # 1028 <_stack_len+0x628>
 270:	40b80833          	sub	a6,a6,a1
 274:	00058613          	mv	a2,a1
 278:	00e806b3          	add	a3,a6,a4
 27c:	0006a683          	lw	a3,0(a3)
 280:	00470713          	addi	a4,a4,4
 284:	fed72e23          	sw	a3,-4(a4)
 288:	0d010693          	addi	a3,sp,208
 28c:	fed716e3          	bne	a4,a3,278 <main+0x12c>
 290:	00050693          	mv	a3,a0
 294:	0007a703          	lw	a4,0(a5)
 298:	00062803          	lw	a6,0(a2) # 1000 <_stack_len+0x600>
 29c:	00478793          	addi	a5,a5,4
 2a0:	00460613          	addi	a2,a2,4
 2a4:	01070733          	add	a4,a4,a6
 2a8:	00e6a023          	sw	a4,0(a3)
 2ac:	00468693          	addi	a3,a3,4
 2b0:	feb792e3          	bne	a5,a1,294 <main+0x148>
 2b4:	00001637          	lui	a2,0x1
 2b8:	05060613          	addi	a2,a2,80 # 1050 <_bss_end>
 2bc:	00050793          	mv	a5,a0
 2c0:	40a60633          	sub	a2,a2,a0
 2c4:	02850513          	addi	a0,a0,40
 2c8:	0007a683          	lw	a3,0(a5)
 2cc:	00f60733          	add	a4,a2,a5
 2d0:	00478793          	addi	a5,a5,4
 2d4:	00d72023          	sw	a3,0(a4)
 2d8:	fef518e3          	bne	a0,a5,2c8 <main+0x17c>
 2dc:	0000006f          	j	2dc <main+0x190>

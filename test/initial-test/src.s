
test/initial-test/src.elf:     file format elf32-littleriscv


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
  88:	fb8d0d13          	addi	s10,s10,-72 # 103c <output_data>
  8c:	00001d97          	auipc	s11,0x1
  90:	000d8d93          	mv	s11,s11
  94:	01bd5863          	bge	s10,s11,a4 <main_entry>

00000098 <zero_loop>:
  98:	000d2023          	sw	zero,0(s10)
  9c:	004d0d13          	addi	s10,s10,4
  a0:	ffaddce3          	bge	s11,s10,98 <zero_loop>

000000a4 <main_entry>:
  a4:	00000513          	li	a0,0
  a8:	00000593          	li	a1,0
  ac:	018000ef          	jal	c4 <__DTOR_END__>

000000b0 <_end>:
  b0:	0000006f          	j	b0 <_end>

000000b4 <__CTOR_LIST__>:
	...

000000bc <__CTOR_END__>:
	...

Disassembly of section .text.startup:

000000c4 <main>:
  c4:	000017b7          	lui	a5,0x1
  c8:	00078793          	mv	a5,a5
  cc:	0007a683          	lw	a3,0(a5) # 1000 <input_data>
  d0:	0047a603          	lw	a2,4(a5)
  d4:	00001737          	lui	a4,0x1
  d8:	03c70713          	addi	a4,a4,60 # 103c <output_data>
  dc:	00c686b3          	add	a3,a3,a2
  e0:	00d72023          	sw	a3,0(a4)
  e4:	0007a683          	lw	a3,0(a5)
  e8:	0047a603          	lw	a2,4(a5)
  ec:	40c686b3          	sub	a3,a3,a2
  f0:	00d72223          	sw	a3,4(a4)
  f4:	0087a683          	lw	a3,8(a5)
  f8:	00c7a603          	lw	a2,12(a5)
  fc:	00c686b3          	add	a3,a3,a2
 100:	00d72423          	sw	a3,8(a4)
 104:	00c7a683          	lw	a3,12(a5)
 108:	0087a603          	lw	a2,8(a5)
 10c:	00c6f6b3          	and	a3,a3,a2
 110:	00d72623          	sw	a3,12(a4)
 114:	00c7a683          	lw	a3,12(a5)
 118:	0087a603          	lw	a2,8(a5)
 11c:	00c6e6b3          	or	a3,a3,a2
 120:	00d72823          	sw	a3,16(a4)
 124:	00c7a683          	lw	a3,12(a5)
 128:	0087a603          	lw	a2,8(a5)
 12c:	00c6c6b3          	xor	a3,a3,a2
 130:	00d72a23          	sw	a3,20(a4)
 134:	0087a683          	lw	a3,8(a5)
 138:	00269693          	slli	a3,a3,0x2
 13c:	00d72c23          	sw	a3,24(a4)
 140:	0087a683          	lw	a3,8(a5)
 144:	0016d693          	srli	a3,a3,0x1
 148:	00d72e23          	sw	a3,28(a4)
 14c:	0107a683          	lw	a3,16(a5)
 150:	00168693          	addi	a3,a3,1
 154:	02d72023          	sw	a3,32(a4)
 158:	0147a683          	lw	a3,20(a5)
 15c:	0187a603          	lw	a2,24(a5)
 160:	00c6f6b3          	and	a3,a3,a2
 164:	02d72223          	sw	a3,36(a4)
 168:	0147a683          	lw	a3,20(a5)
 16c:	0187a603          	lw	a2,24(a5)
 170:	00c6e6b3          	or	a3,a3,a2
 174:	02d72423          	sw	a3,40(a4)
 178:	0147a683          	lw	a3,20(a5)
 17c:	0187a603          	lw	a2,24(a5)
 180:	00c6c6b3          	xor	a3,a3,a2
 184:	02d72623          	sw	a3,44(a4)
 188:	0007a683          	lw	a3,0(a5)
 18c:	0047a603          	lw	a2,4(a5)
 190:	02c686b3          	mul	a3,a3,a2
 194:	02d72823          	sw	a3,48(a4)
 198:	0087a683          	lw	a3,8(a5)
 19c:	00c7a603          	lw	a2,12(a5)
 1a0:	02c686b3          	mul	a3,a3,a2
 1a4:	02d72a23          	sw	a3,52(a4)
 1a8:	0107a683          	lw	a3,16(a5)
 1ac:	0247a603          	lw	a2,36(a5)
 1b0:	02c6b6b3          	mulhu	a3,a3,a2
 1b4:	02d72c23          	sw	a3,56(a4)
 1b8:	0207a683          	lw	a3,32(a5)
 1bc:	0247a603          	lw	a2,36(a5)
 1c0:	02c686b3          	mul	a3,a3,a2
 1c4:	02d72e23          	sw	a3,60(a4)
 1c8:	0007a603          	lw	a2,0(a5)
 1cc:	0047a683          	lw	a3,4(a5)
 1d0:	04c6f263          	bgeu	a3,a2,214 <main+0x150>
 1d4:	111116b7          	lui	a3,0x11111
 1d8:	11168693          	addi	a3,a3,273 # 11111111 <_stack_start+0x1110f111>
 1dc:	04d72023          	sw	a3,64(a4)
 1e0:	01c7a783          	lw	a5,28(a5)
 1e4:	0407c063          	bltz	a5,224 <main+0x160>
 1e8:	444447b7          	lui	a5,0x44444
 1ec:	44478793          	addi	a5,a5,1092 # 44444444 <_stack_start+0x44442444>
 1f0:	04f72223          	sw	a5,68(a4)
 1f4:	00072783          	lw	a5,0(a4)
 1f8:	00472603          	lw	a2,4(a4)
 1fc:	000016b7          	lui	a3,0x1
 200:	00c787b3          	add	a5,a5,a2
 204:	04f72423          	sw	a5,72(a4)
 208:	0386a783          	lw	a5,56(a3) # 1038 <magic_start>
 20c:	04f72623          	sw	a5,76(a4)
 210:	0000006f          	j	210 <main+0x14c>
 214:	222226b7          	lui	a3,0x22222
 218:	22268693          	addi	a3,a3,546 # 22222222 <_stack_start+0x22220222>
 21c:	04d72023          	sw	a3,64(a4)
 220:	fc1ff06f          	j	1e0 <main+0x11c>
 224:	333337b7          	lui	a5,0x33333
 228:	33378793          	addi	a5,a5,819 # 33333333 <_stack_start+0x33331333>
 22c:	04f72223          	sw	a5,68(a4)
 230:	fc5ff06f          	j	1f4 <main+0x130>

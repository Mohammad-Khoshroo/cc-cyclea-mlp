
test/initial-test/1.elf:     file format elf32-littleriscv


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
  88:	f7cd0d13          	addi	s10,s10,-132 # 1000 <_bss_end>
  8c:	00001d97          	auipc	s11,0x1
  90:	f74d8d93          	addi	s11,s11,-140 # 1000 <_bss_end>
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
  c4:	00001637          	lui	a2,0x1
  c8:	00500793          	li	a5,5
  cc:	10f62023          	sw	a5,256(a2) # 1100 <_bss_end+0x100>
  d0:	00300793          	li	a5,3
  d4:	10f62223          	sw	a5,260(a2)
  d8:	00a00713          	li	a4,10
  dc:	10e62423          	sw	a4,264(a2)
  e0:	00f00593          	li	a1,15
  e4:	10b62623          	sw	a1,268(a2)
  e8:	123455b7          	lui	a1,0x12345
  ec:	67858593          	addi	a1,a1,1656 # 12345678 <_stack_start+0x12343678>
  f0:	10b62823          	sw	a1,272(a2)
  f4:	aaaab5b7          	lui	a1,0xaaaab
  f8:	aaa58593          	addi	a1,a1,-1366 # aaaaaaaa <_stack_start+0xaaaa8aaa>
  fc:	55555837          	lui	a6,0x55555
 100:	10b62a23          	sw	a1,276(a2)
 104:	55580813          	addi	a6,a6,1365 # 55555555 <_stack_start+0x55553555>
 108:	11062c23          	sw	a6,280(a2)
 10c:	80000337          	lui	t1,0x80000
 110:	10662e23          	sw	t1,284(a2)
 114:	fff00813          	li	a6,-1
 118:	13062023          	sw	a6,288(a2)
 11c:	00800e13          	li	t3,8
 120:	13c62223          	sw	t3,292(a2)
 124:	10062e83          	lw	t4,256(a2)
 128:	10462f03          	lw	t5,260(a2)
 12c:	01ee8eb3          	add	t4,t4,t5
 130:	15d62023          	sw	t4,320(a2)
 134:	10062e83          	lw	t4,256(a2)
 138:	10462f03          	lw	t5,260(a2)
 13c:	41ee8eb3          	sub	t4,t4,t5
 140:	15d62223          	sw	t4,324(a2)
 144:	10862e83          	lw	t4,264(a2)
 148:	10c62f03          	lw	t5,268(a2)
 14c:	01ee8eb3          	add	t4,t4,t5
 150:	15d62423          	sw	t4,328(a2)
 154:	10c62e83          	lw	t4,268(a2)
 158:	10862f03          	lw	t5,264(a2)
 15c:	01eefeb3          	and	t4,t4,t5
 160:	15d62623          	sw	t4,332(a2)
 164:	10c62e83          	lw	t4,268(a2)
 168:	10862f03          	lw	t5,264(a2)
 16c:	01eeeeb3          	or	t4,t4,t5
 170:	15d62823          	sw	t4,336(a2)
 174:	10c62e83          	lw	t4,268(a2)
 178:	10862f03          	lw	t5,264(a2)
 17c:	01eeceb3          	xor	t4,t4,t5
 180:	15d62a23          	sw	t4,340(a2)
 184:	10862e83          	lw	t4,264(a2)
 188:	002e9e93          	slli	t4,t4,0x2
 18c:	15d62c23          	sw	t4,344(a2)
 190:	10862e83          	lw	t4,264(a2)
 194:	001ede93          	srli	t4,t4,0x1
 198:	15d62e23          	sw	t4,348(a2)
 19c:	11062e83          	lw	t4,272(a2)
 1a0:	001e8e93          	addi	t4,t4,1
 1a4:	17d62023          	sw	t4,352(a2)
 1a8:	11462e83          	lw	t4,276(a2)
 1ac:	11862f03          	lw	t5,280(a2)
 1b0:	01eefeb3          	and	t4,t4,t5
 1b4:	17d62223          	sw	t4,356(a2)
 1b8:	11462e83          	lw	t4,276(a2)
 1bc:	11862f03          	lw	t5,280(a2)
 1c0:	01eeeeb3          	or	t4,t4,t5
 1c4:	17d62423          	sw	t4,360(a2)
 1c8:	11462503          	lw	a0,276(a2)
 1cc:	11862e03          	lw	t3,280(a2)
 1d0:	01c54533          	xor	a0,a0,t3
 1d4:	16a62623          	sw	a0,364(a2)
 1d8:	10062f03          	lw	t5,256(a2)
 1dc:	10462583          	lw	a1,260(a2)
 1e0:	02bf0f33          	mul	t5,t5,a1
 1e4:	17e62823          	sw	t5,368(a2)
 1e8:	10862783          	lw	a5,264(a2)
 1ec:	10c62703          	lw	a4,268(a2)
 1f0:	02e787b3          	mul	a5,a5,a4
 1f4:	16f62a23          	sw	a5,372(a2)
 1f8:	11062783          	lw	a5,272(a2)
 1fc:	12462703          	lw	a4,292(a2)
 200:	02e7b7b3          	mulhu	a5,a5,a4
 204:	16f62c23          	sw	a5,376(a2)
 208:	12062783          	lw	a5,288(a2)
 20c:	12462703          	lw	a4,292(a2)
 210:	02e787b3          	mul	a5,a5,a4
 214:	16f62e23          	sw	a5,380(a2)
 218:	10062703          	lw	a4,256(a2)
 21c:	10462783          	lw	a5,260(a2)
 220:	06e7f063          	bgeu	a5,a4,280 <main+0x1bc>
 224:	11111737          	lui	a4,0x11111
 228:	000017b7          	lui	a5,0x1
 22c:	11170713          	addi	a4,a4,273 # 11111111 <_stack_start+0x1110f111>
 230:	18e7a023          	sw	a4,384(a5) # 1180 <_bss_end+0x180>
 234:	000017b7          	lui	a5,0x1
 238:	11c78793          	addi	a5,a5,284 # 111c <_bss_end+0x11c>
 23c:	0007a783          	lw	a5,0(a5)
 240:	0407ca63          	bltz	a5,294 <main+0x1d0>
 244:	44444737          	lui	a4,0x44444
 248:	000017b7          	lui	a5,0x1
 24c:	44470713          	addi	a4,a4,1092 # 44444444 <_stack_start+0x44442444>
 250:	18e7a223          	sw	a4,388(a5) # 1184 <_bss_end+0x184>
 254:	00001737          	lui	a4,0x1
 258:	14470793          	addi	a5,a4,324 # 1144 <_bss_end+0x144>
 25c:	14072603          	lw	a2,320(a4)
 260:	0007a783          	lw	a5,0(a5)
 264:	000016b7          	lui	a3,0x1
 268:	deadc737          	lui	a4,0xdeadc
 26c:	00f60633          	add	a2,a2,a5
 270:	18c6a423          	sw	a2,392(a3) # 1188 <_bss_end+0x188>
 274:	eef70713          	addi	a4,a4,-273 # deadbeef <_stack_start+0xdead9eef>
 278:	18e6a623          	sw	a4,396(a3)
 27c:	0000006f          	j	27c <main+0x1b8>
 280:	22222737          	lui	a4,0x22222
 284:	000017b7          	lui	a5,0x1
 288:	22270713          	addi	a4,a4,546 # 22222222 <_stack_start+0x22220222>
 28c:	18e7a023          	sw	a4,384(a5) # 1180 <_bss_end+0x180>
 290:	fa5ff06f          	j	234 <main+0x170>
 294:	33333737          	lui	a4,0x33333
 298:	000017b7          	lui	a5,0x1
 29c:	33370713          	addi	a4,a4,819 # 33333333 <_stack_start+0x33331333>
 2a0:	18e7a223          	sw	a4,388(a5) # 1184 <_bss_end+0x184>
 2a4:	fb1ff06f          	j	254 <main+0x190>

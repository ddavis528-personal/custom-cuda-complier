	.text
.Lccv_text:
	.file	"int64.cu"
	.globl	_Z8int64opsPKjS0_Pji
	.type	_Z8int64opsPKjS0_Pji,@function
_Z8int64opsPKjS0_Pji:
	movi r1, 2
	ld.global r5, [r1 + 56]
	srd r7, 0
	setp.le p0, r5, r7
	@p0 bra LBB0_32
	shl r3, r7, 2
	ld.global r0, [r1 + 44]
	add r0, r3
	ld.global r0, [#1, r0, 0, 0]
	ld.global r2, [r1 + 36]
	add r1, r2, r3
	ld.global r14, [#0, r1, 0, 0]
	clz r6, r14
	setp.ne p0, r14, 0
	clz r4, r0
	add r3, r4, 32
	@p0 mov r3, r6
	sra r6, r5, 31
	xor r5, r6
	sub r5, r6
	st.local r7, [28]
	add r6, r7, 1
	sra r7, r6, 31
	xor r8, r6, r7
	sub r7, r8, r7
	rcp.u32 r8, r5
	mul.lo r9, r8, r5
	neg r9, r9
	mul.hi.u r9, r8, r9
	add r8, r9
	mul.hi.u r8, r7, r8
	mul.lo r9, r8, r5
	sub r9, r7, r9
	setp.le.u p0, r5, r9
	add r10, r8, 1
	@p0 mov r8, r10
	sub r10, r9, r5
	@p0 mov r9, r10
	setp.le.u p0, r5, r9
	add r9, r8, 1
	@p0 mov r8, r9
	mul.lo r5, r8
	sub r5, r7, r5
	setp.lt p0, r6, 0
	neg r6, r5
	@p0 mov r5, r6
	shl r5, 2
	add r2, r5
	ld.global r12, [#0, r2, 0, 0]
	or r10, r12, 1
	clz r2, r10
	or r2, r2, 32
	setp.ne p0, r0, 0
	@p0 mov r2, r4
	and r4, r0, 63
	movi r5, 32
	sub r5, r4
	shl r6, r14, r4
	shr r7, r0, r5
	or r6, r7
	add r7, r4, -32
	shl r8, r0, r7
	setp.lt.u p0, r4, 32
	@p0 mov r8, r6
	shl r5, r14, r5
	shr r6, r0, r4
	or r5, r6
	shr r6, r14, r7
	@p0 mov r6, r5
	sra r1, r14, r7
	mov r7, r10
	@p0 mov r1, r5
	setp.eq p1, r4, 0
	@p1 mov r1, r0
	st.local r1, [32]
	@p1 mov r6, r0
	st.local r6, [40]
	@p1 mov r8, r14
	st.local r8, [36]
	sra r5, r14, r4
	sra r1, r14, 31
	@p0 mov r1, r5
	st.local r1, [44]
	shl r5, r0, r4
	shr r4, r14, r4
	movi r6, 0
	@p0 sel r1, r4, r6
	st.local r1, [48]
	@p0 sel r1, r5, r6
	st.local r1, [52]
	setp.eq p0, r14, r0
	st.pred.local 1, [144]
	setp.lt p0, r14, r0
	st.pred.local 1, [156]
	setp.lt.u p2, r0, r12
	pxor p1, 2, 0
	st.pred.local 4, [152]
	ld.pred.local 1, [144]
	pand p0, 0, 1
	st.pred.local 1, [164]
	setp.lt.u p1, r14, r0
	pxor p2, 2, 1
	ld.pred.local 1, [144]
	pand p0, 0, 2
	st.pred.local 1, [144]
	setp.lt.u p0, r2, r3
	st.pred.local 1, [148]
	sub r2, r3
	or r3, r0, r14
	setp.eq p0, r3, 0
	or r3, r7, r0
	setp.eq p2, r3, 0
	por p0, 2, 0
	st.pred.local 1, [152]
	ld.pred.local 1, [144]
	pxor p0, 1, 0
	st.pred.local 1, [144]
	ld.pred.local 1, [156]
	ld.pred.local 2, [160]
	pxor p0, 0, 1
	st.pred.local 1, [156]
	add r1, r0, r14
	add r3, r12, r0
	st.local r3, [80]
	setp.lt.u p1, r3, r12
	@p1 add r1, r1, 1
	st.local r1, [72]
	sub r1, r14, r0
	ld.pred.local 1, [160]
	@p0 add r1, r1, -1
	st.local r1, [76]
	movi r1, 63
	setp.lt.u p1, r1, r2
	movi r3, 0
	ld.pred.local 1, [148]
	@p0 add r3, r3, -1
	setp.ne p2, r3, 0
	pxor p1, 1, 2
	setp.eq p0, r3, 0
	pand p0, 0, 1
	pxor p0, 2, 0
	ld.pred.local 2, [148]
	por p1, 1, 0
	ld.pred.local 1, [156]
	@p0 sel r1, r0, r12
	st.local r1, [60]
	@p0 sel r1, r14, r0
	st.local r1, [56]
	ld.pred.local 1, [144]
	@p0 sel r1, r0, r12
	st.local r1, [68]
	@p0 sel r1, r14, r0
	st.local r1, [64]
	@p1 sel r13, r6, r14
	@p1 sel r15, r6, r0
	st.local r7, [12]
	@p1 bra LBB0_8
	xor r4, r2, 63
	or r4, r3
	setp.eq p0, r4, 0
	@p0 bra LBB0_8
	movi r4, 63
	sub r5, r4, r2
	movi r10, 32
	sub r4, r10, r5
	shr r4, r0, r4
	shl r6, r14, r5
	or r6, r4
	movi r4, 31
	sub r4, r2
	shl r4, r0, r4
	setp.lt.u p0, r5, 32
	@p0 mov r4, r6
	setp.eq p1, r5, 0
	@p1 mov r4, r14
	shl r5, r0, r5
	movi r11, 0
	@p0 sel r5, r5, r11
	add r9, r2, 1
	setp.eq p0, r9, 0
	@p0 add r3, r3, 1
	or r2, r9, r3
	setp.eq p0, r2, 0
	@!p0 bra LBB0_4
	movi r10, 0
	ld.local r7, [12]
	bra.short LBB0_7
LBB0_4:
	mov r8, r12
	sub r2, r10, r9
	shl r2, r14, r2
	shr r6, r0, r9
	or r2, r6
	add r6, r9, -32
	shr r13, r14, r6
	setp.lt.u p0, r9, 32
	@p0 mov r13, r2
	setp.eq p1, r9, 0
	@p1 mov r13, r0
	mov r1, r14
	shr r2, r14, r9
	movi r10, 0
	@p0 sel r14, r2, r10
	ld.local r7, [12]
	setp.eq p0, r7, 0
	mov r2, r0
	@p0 add r2, r2, -1
	add r12, r7, -1
LBB0_5:
	shl r14, 1
	shr r15, r13, 31
	or r14, r15
	shl r13, 1
	shr r15, r4, 31
	or r13, r15
	setp.lt.u p0, r12, r13
	sub r15, r2, r14
	@p0 add r15, r15, -1
	sra r15, r15, 31
	and r6, r15, r0
	sub r14, r6
	shl r4, 1
	shr r6, r5, 31
	or r4, r6
	and r6, r15, r7
	setp.lt.u p0, r13, r6
	ld.local r7, [12]
	sub r13, r6
	shl r5, 1
	or r5, r11
	or r4, r10
	setp.eq p1, r9, 0
	@p1 add r3, r3, -1
	@p0 add r14, r14, -1
	add r9, r9, -1
	or r6, r9, r3
	and r11, r15, 1
	setp.eq p0, r6, 0
	@!p0 bra LBB0_5
	mov r14, r1
	mov r12, r8
LBB0_7:
	shl r2, r5, 1
	or r15, r11, r2
	shr r2, r5, 31
	shl r4, 1
	or r2, r4
	or r13, r10, r2
LBB0_8:
	st.local r12, [20]
	mul.hi.u r2, r12, r0
	st.local r2, [96]
	sra r10, r14, 31
	xor r2, r10, r14
	sub r12, r2, r10
	xor r1, r10, r0
	setp.lt.u p0, r1, r10
	st.local r12, [92]
	@p0 add r12, r12, -1
	st.local r1, [112]
	sub r8, r1, r10
	clz r2, r8
	add r1, r2, 32
	clz r2, r12
	setp.ne p0, r12, 0
	st.local r1, [108]
	@p0 sel r2, r2, r1
	sra r4, r0, 31
	xor r3, r4, r0
	sub r11, r3, r4
	xor r3, r4, r7
	setp.lt.u p0, r3, r4
	@p0 add r11, r11, -1
	sub r9, r3, r4
	clz r3, r9
	add r3, r3, 32
	clz r5, r11
	setp.ne p0, r11, 0
	@p0 mov r3, r5
	mul.hi.u r5, r15, r7
	mad.acc r5, r15, r0
	st.local r13, [16]
	mad.acc r5, r13, r7
	mul.lo r1, r15, r7
	st.local r1, [116]
	setp.lt.u p2, r0, r1
	setp.lt.u p0, r3, r2
	st.pred.local 1, [144]
	sub r3, r2
	sub r1, r14, r5
	or r2, r8, r12
	setp.eq p1, r2, 0
	or r2, r9, r11
	setp.eq p0, r2, 0
	por p0, 0, 1
	st.pred.local 1, [148]
	@p2 add r1, r1, -1
	st.local r1, [88]
	st.local r10, [104]
	xor r1, r4, r10
	st.local r1, [100]
	movi r1, 63
	setp.lt.u p0, r1, r3
	movi r6, 0
	ld.pred.local 2, [140]
	@p1 add r6, r6, -1
	setp.ne p2, r6, 0
	pxor p0, 0, 2
	setp.eq p1, r6, 0
	pand p0, 1, 0
	pxor p0, 2, 0
	ld.pred.local 2, [144]
	por p0, 1, 0
	movi r1, 0
	@p0 sel r2, r1, r8
	@p0 sel r5, r1, r12
	st.local r8, [24]
	st.local r15, [84]
	@p0 bra LBB0_9
	xor r4, r3, 63
	or r4, r6
	setp.eq p0, r4, 0
	ld.local r10, [16]
	ld.local r13, [20]
	@p0 bra LBB0_17
	movi r1, 63
	sub r1, r3
	movi r4, 32
	sub r2, r4, r1
	shr r2, r8, r2
	shl r5, r12, r1
	or r2, r5
	movi r5, 31
	sub r5, r3
	shl r7, r8, r5
	setp.lt.u p0, r1, 32
	@p0 mov r7, r2
	setp.eq p1, r1, 0
	@p1 mov r7, r12
	shl r1, r8, r1
	movi r2, 0
	@p0 sel r10, r1, r2
	add r5, r3, 1
	setp.eq p0, r5, 0
	@p0 add r6, r6, 1
	or r1, r5, r6
	setp.eq p0, r1, 0
	@!p0 bra LBB0_10
	movi r12, 0
	bra.short LBB0_13
LBB0_9:
	ld.local r10, [16]
	ld.local r13, [20]
	bra.short LBB0_17
LBB0_10:
	st.local r14, [136]
	sub r1, r4, r5
	shl r1, r12, r1
	shr r2, r8, r5
	or r1, r2
	add r2, r5, -32
	shr r15, r12, r2
	setp.lt.u p0, r5, 32
	@p0 mov r15, r1
	setp.eq p1, r5, 0
	@p1 mov r15, r8
	shr r1, r12, r5
	movi r12, 0
	@p0 sel r13, r1, r12
	setp.eq p0, r9, 0
	mov r3, r11
	@p0 add r3, r3, -1
	add r4, r9, -1
	movi r2, 0
LBB0_11:
	shl r13, 1
	shr r14, r15, 31
	or r13, r14
	shl r15, 1
	shr r14, r7, 31
	or r14, r15
	setp.lt.u p0, r4, r14
	sub r15, r3, r13
	@p0 add r15, r15, -1
	sra r8, r15, 31
	and r15, r8, r11
	sub r13, r15
	shl r7, 1
	shr r15, r10, 31
	or r7, r15
	and r15, r8, r9
	setp.lt.u p0, r14, r15
	sub r15, r14, r15
	shl r10, 1
	or r10, r2
	or r7, r12
	setp.eq p1, r5, 0
	@p1 add r6, r6, -1
	@p0 add r13, r13, -1
	add r5, r5, -1
	or r1, r5, r6
	and r2, r8, 1
	setp.eq p0, r1, 0
	@!p0 bra LBB0_11
	ld.local r14, [136]
	ld.local r13, [20]
	ld.local r15, [84]
LBB0_13:
	shl r3, r10, 1
	or r2, r3
	shr r3, r10, 31
	shl r7, 1
	or r3, r7
	or r5, r12, r3
	ld.local r10, [16]
LBB0_17:
	shl r1, r14, 25
	st.local r1, [120]
	shr r1, r0, 7
	st.local r1, [124]
	ld.local r1, [96]
	mad.acc r1, r13, r14
	st.local r1, [128]
	clz r1, r0
	add r1, r1, 32
	clz r3, r14
	setp.ne p0, r14, 0
	@p0 mov r1, r3
	movi r3, 54
	setp.lt.u p0, r3, r1
	sub r4, r3, r1
	movi r11, 63
	setp.lt.u p1, r11, r4
	movi r9, 0
	movi r7, 0
	@p0 add r7, r7, -1
	setp.ne p0, r7, 0
	pxor p1, 1, 0
	setp.eq p2, r7, 0
	pand p1, 2, 1
	ld.local r8, [100]
	xor r1, r2, r8
	sub r6, r1, r8
	ld.local r3, [12]
	mul.hi.u r2, r6, r3
	mad.acc r2, r6, r0
	setp.lt.u p2, r1, r8
	xor r1, r5, r8
	sub r1, r8
	@p2 add r1, r1, -1
	pxor p0, 0, 1
	st.local r1, [100]
	mad.lo r1, r1, r3, r2
	sub r12, r14, r1
	st.local r6, [96]
	mul.lo r3, r6
	setp.lt.u p1, r0, r3
	@p1 add r12, r12, -1
	or r1, r0, r14
	setp.eq p1, r1, 0
	por p0, 1, 0
	movi r8, 1000
	@p0 sel r2, r9, r0
	@p0 sel r6, r9, r14
	@p0 bra LBB0_24
	xor r1, r4, 63
	or r1, r7
	setp.eq p0, r1, 0
	@p0 bra LBB0_24
	st.local r12, [140]
	movi r1, 63
	sub r1, r4
	movi r6, 32
	sub r2, r6, r1
	shr r2, r0, r2
	shl r5, r14, r1
	or r2, r5
	movi r5, 31
	sub r5, r4
	shl r5, r0, r5
	setp.lt.u p0, r1, 32
	@p0 mov r5, r2
	setp.eq p1, r1, 0
	@p1 mov r5, r14
	shl r1, r0, r1
	movi r2, 0
	@p0 sel r9, r1, r2
	add r12, r4, 1
	setp.eq p0, r12, 0
	@p0 add r7, r7, 1
	or r1, r12, r7
	setp.eq p0, r1, 0
	@!p0 bra LBB0_20
	movi r6, 0
	bra.short LBB0_23
LBB0_20:
	sub r1, r6, r12
	shl r1, r14, r1
	shr r2, r0, r12
	or r1, r2
	add r2, r12, -32
	shr r4, r14, r2
	setp.lt.u p0, r12, 32
	@p0 mov r4, r1
	setp.eq p1, r12, 0
	@p1 mov r4, r0
	st.local r14, [136]
	shr r1, r14, r12
	movi r6, 0
	@p0 sel r11, r1, r6
	setp.eq p0, r8, 0
	movi r10, 0
	@p0 add r10, r10, -1
	add r15, r8, -1
	movi r2, 0
LBB0_21:
	shl r11, 1
	shr r1, r4, 31
	or r11, r1
	shl r4, 1
	shr r1, r5, 31
	or r1, r4
	setp.lt.u p0, r15, r1
	sub r4, r10, r11
	@p0 add r4, r4, -1
	shl r5, 1
	shr r13, r9, 31
	or r5, r13
	sra r13, r4, 31
	and r4, r13, r8
	setp.lt.u p0, r1, r4
	sub r4, r1, r4
	shl r9, 1
	or r9, r2
	or r5, r6
	setp.eq p1, r12, 0
	@p1 add r7, r7, -1
	@p0 add r11, r11, -1
	add r12, r12, -1
	or r1, r12, r7
	and r2, r13, 1
	setp.eq p0, r1, 0
	@!p0 bra LBB0_21
	ld.local r14, [136]
	ld.local r13, [20]
	ld.local r15, [84]
	ld.local r10, [16]
	movi r11, 63
LBB0_23:
	shl r1, r9, 1
	or r2, r1
	shr r1, r9, 31
	shl r5, 1
	or r1, r5
	or r6, r1
	ld.local r12, [140]
LBB0_24:
	ld.local r1, [120]
	ld.local r4, [124]
	or r1, r4
	st.local r1, [120]
	ld.local r1, [128]
	mad.acc r1, r0, r0
	st.local r1, [124]
	mul.lo r1, r13, r0
	st.local r1, [128]
	sub r1, r0, r13
	st.local r1, [132]
	ld.local r1, [116]
	sub r1, r0, r1
	st.local r1, [116]
	sub r1, r0, r3
	st.local r1, [12]
	ld.local r5, [104]
	ld.local r1, [112]
	setp.lt.u p0, r1, r5
	ld.local r9, [92]
	@p0 add r9, r9, -1
	clz r1, r9
	setp.ne p0, r9, 0
	ld.local r4, [108]
	@p0 mov r4, r1
	mul.hi.u r1, r8, r2
	mad.acc r1, r8, r6
	sub r1, r14, r1
	mul.lo r2, r8
	setp.lt.u p0, r0, r2
	@p0 add r1, r1, -1
	sub r1, r0, r2
	st.local r1, [92]
	movi r1, 61
	setp.lt.u p0, r1, r4
	sub r4, r1, r4
	setp.lt.u p1, r11, r4
	movi r3, 0
	@p0 add r3, r3, -1
	setp.ne p0, r3, 0
	pxor p1, 1, 0
	setp.eq p2, r3, 0
	pand p1, 2, 1
	pxor p0, 0, 1
	ld.local r2, [24]
	or r1, r2, r9
	setp.eq p1, r1, 0
	por p0, 1, 0
	not r8, r5
	movi r1, 0
	@p0 sel r11, r1, r2
	@p0 sel r6, r1, r9
	@p0 bra LBB0_31
	xor r1, r4, 63
	or r1, r3
	setp.eq p0, r1, 0
	@p0 bra LBB0_31
	movi r1, 63
	sub r1, r4
	movi r2, 32
	sub r2, r1
	ld.local r7, [24]
	shr r2, r7, r2
	shl r5, r9, r1
	or r2, r5
	movi r5, 31
	sub r5, r4
	shl r6, r7, r5
	setp.lt.u p0, r1, 32
	@p0 mov r6, r2
	setp.eq p1, r1, 0
	@p1 mov r6, r9
	shl r1, r7, r1
	movi r2, 0
	@p0 sel r15, r1, r2
	add r11, r4, 1
	setp.eq p0, r11, 0
	@p0 add r3, r3, 1
	or r1, r11, r3
	setp.eq p0, r1, 0
	@!p0 bra LBB0_27
	movi r4, 0
	bra.short LBB0_30
LBB0_27:
	st.local r12, [140]
	st.local r14, [136]
	movi r12, 7
	movi r1, 32
	sub r1, r11
	shl r1, r9, r1
	shr r2, r7, r11
	or r1, r2
	add r2, r11, -32
	mov r4, r9
	shr r9, r4, r2
	setp.lt.u p0, r11, 32
	@p0 mov r9, r1
	setp.eq p1, r11, 0
	@p1 mov r9, r7
	shr r1, r4, r11
	movi r4, 0
	@p0 sel r13, r1, r4
	setp.eq p0, r12, 0
	movi r10, 0
	@p0 add r10, r10, -1
	add r7, r12, -1
	movi r2, 0
LBB0_28:
	shl r13, 1
	shr r1, r9, 31
	or r13, r1
	shl r9, 1
	shr r1, r6, 31
	or r1, r9
	setp.lt.u p0, r7, r1
	sub r9, r10, r13
	@p0 add r9, r9, -1
	shl r6, 1
	shr r14, r15, 31
	or r6, r14
	sra r14, r9, 31
	and r9, r14, r12
	setp.lt.u p0, r1, r9
	sub r9, r1, r9
	shl r15, 1
	or r15, r2
	or r6, r4
	setp.eq p1, r11, 0
	@p1 add r3, r3, -1
	@p0 add r13, r13, -1
	add r11, r11, -1
	or r1, r11, r3
	and r2, r14, 1
	setp.eq p0, r1, 0
	@!p0 bra LBB0_28
	ld.local r14, [136]
	ld.local r13, [20]
	ld.local r10, [16]
	ld.local r12, [140]
LBB0_30:
	shl r1, r15, 1
	or r11, r2, r1
	shr r1, r15, 31
	shl r6, 1
	or r1, r6
	or r6, r4, r1
	ld.local r15, [84]
LBB0_31:
	movi r3, 2
	ld.global r1, [r3 + 52]
	movi r2, 136
	ld.local r5, [28]
	mad.lo r2, r5, r2, r1
	ld.local r4, [80]
	st.global r4, [#2, r2, 0, 0]
	add r4, r2, 4
	ld.local r7, [72]
	st.global r7, [#2, r4, 0, 0]
	add r4, r2, 8
	ld.local r7, [132]
	st.global r7, [#2, r4, 0, 0]
	add r2, 12
	ld.local r4, [76]
	st.global r4, [#2, r2, 0, 0]
	mul.lo r5, r5, 136
	add r2, r5, 16
	add r1, r2
	ld.local r4, [128]
	st.global r4, [#2, r1, 0, 0]
	ld.global r1, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [124]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 24
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [120]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	shr r2, r14, 7
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 32
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [52]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [36]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 40
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [40]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [48]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 48
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [32]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [44]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 56
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [68]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [64]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 64
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [60]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [56]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 72
	ld.global r2, [r3 + 52]
	add r2, r1
	st.global r15, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	st.global r10, [#2, r1, 0, 0]
	add r1, r5, 80
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [116]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [88]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 88
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [96]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	ld.local r2, [100]
	st.global r2, [#2, r1, 0, 0]
	add r1, r5, 96
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [12]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	st.global r12, [#2, r1, 0, 0]
	add r1, r5, 104
	ld.global r2, [r3 + 52]
	add r2, r1
	ld.local r4, [92]
	st.global r4, [#2, r2, 0, 0]
	ld.global r2, [r3 + 52]
	add r1, r2
	add r1, 4
	movi r2, 0
	st.global r2, [#2, r1, 0, 0]
	xor r1, r11, r8
	add r4, r5, 112
	ld.global r7, [r3 + 52]
	add r7, r4
	sub r9, r1, r8
	st.global r9, [#2, r7, 0, 0]
	setp.lt.u p0, r1, r8
	xor r1, r6, r8
	sub r1, r8
	@p0 add r1, r1, -1
	ld.global r6, [r3 + 52]
	add r4, r6
	add r4, 4
	st.global r1, [#2, r4, 0, 0]
	xor r1, r0, r13
	xor r4, r14, r0
	or r1, r4
	setp.eq p0, r1, 0
	movi r1, 0
	@p0 add r1, r1, 1
	add r4, r5, 120
	ld.global r6, [r3 + 52]
	add r6, r4
	st.global r1, [#2, r6, 0, 0]
	ld.global r1, [r3 + 52]
	add r1, r4
	add r1, 4
	st.global r2, [#2, r1, 0, 0]
	mad.lo r1, r0, r14, r0
	add r2, r5, 128
	ld.global r4, [r3 + 52]
	add r4, r2
	st.global r1, [#2, r4, 0, 0]
	mul.lo r4, r0, r14
	setp.lt.u p0, r1, r4
	mul.hi.u r0, r0, r14
	add r0, r14
	@p0 add r0, r0, 1
	ld.global r1, [r3 + 52]
	add r1, r2
	add r1, 4
	st.global r0, [#2, r1, 0, 0]
LBB0_32:
	exit
Lfunc_end0:
	.size	_Z8int64opsPKjS0_Pji, Lfunc_end0-_Z8int64opsPKjS0_Pji

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z8int64opsPKjS0_Pji-.Lccv_text
	.long	0
	.byte	0
	.zero	3

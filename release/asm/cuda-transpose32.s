	.text
.Lccv_text:
	.file	"transpose32.cu"
	.globl	_Z11transpose32PfPKfi
	.type	_Z11transpose32PfPKfi,@function
_Z11transpose32PfPKfi:
	pmov p3, 1
	movi r2, 2
	@p3 ld.global r0, [r2 + 48]
	@!p3 shfl.idx r0, r0, 0
	shr r5, r0, 5
	rcp.u32 r1, r5
	mul.lo r3, r1, r5
	neg r3, r3
	@p3 mul.hi.u r3, r1, r3
	@p3 add r1, r1, r3
	srd r3, 1
	@p3 mul.hi.u r1, r3, r1
	@!p3 shfl.idx r1, r1, 0
	mul.lo r4, r1, r5
	@p3 sub r4, r3, r4
	@!p3 shfl.idx r4, r4, 0
	setp.le.u p0, r5, r4
	@p3 add r6, r1, 1
	pand p0, 0, 3
	@p0 mov r1, r6
	@p3 sub r6, r4, r5
	@p0 mov r4, r6
	@!p3 shfl.idx r4, r4, 0
	setp.le.u p0, r5, r4
	@p3 add r4, r1, 1
	pand p0, 0, 3
	@p0 mov r1, r4
	@!p3 shfl.idx r1, r1, 0
	srd r8, 0
	shr r4, r8, 5
	movi r9, 1023
	setp.lt.u p0, r9, r8
	and r6, r8, 31
	shl r3, 5
	mul.lo r7, r1, r5
	shl r1, 5
	shl r5, r0, 2
	@p0 bra LBB0_3
	add r10, r4, r1
	mad.lo r10, r0, r10, r3
	add r10, r6
	shl r11, r7, 5
	sub r10, r11
	mov r11, r4
LBB0_2:
	ld.global r12, [r2 + 44]
	shl r13, r10, 2
	add r12, r13
	ld.global r12, [#1, r12, 0, 0]
	mul.lo r13, r11, 132
	st.shared r12, [r13, r6, 1, 0]
	add r10, r5
	add r12, r11, 4
	setp.lt.u p0, r11, 28
	mov r11, r12
	@p0 bra LBB0_2
LBB0_3:
	setp.lt.u p0, r9, r8
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_6
	add r2, r4, r3
	shl r7, 5
	sub r2, r7
	mad.lo r0, r0, r2, r1
	add r0, r6
	movi r1, 2
	mul.lo r2, r6, 132
LBB0_5:
	ld.global r3, [r1 + 36]
	shl r6, r0, 2
	add r3, r6
	ld.shared r6, [r2, r4, 1, 0]
	st.global r6, [#0, r3, 0, 0]
	add r0, r5
	add r3, r4, 4
	setp.lt.u p0, r4, 28
	mov r4, r3
	@p0 bra LBB0_5
LBB0_6:
	exit
Lfunc_end0:
	.size	_Z11transpose32PfPKfi, Lfunc_end0-_Z11transpose32PfPKfi

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z11transpose32PfPKfi-.Lccv_text
	.long	4224
	.byte	1
	.zero	3

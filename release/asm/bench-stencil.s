	.text
.Lccv_text:
	.file	"stencil.cu"
	.globl	_Z8stencil5PfPKfii
	.type	_Z8stencil5PfPKfii,@function
_Z8stencil5PfPKfii:
	srd r0, 0
	movi r1, 2
	ld.global r2, [r1 + 48]
	setp.le p0, r2, r0
	ld.global r3, [r1]
	@p0 bra LBB0_8
	srd r4, 1
	add r5, r4, -1
	mul.lo r5, r2
	mul.lo r6, r4, r2
	add r7, r4, 1
	mul.lo r7, r2
	add r8, r2, -1
	ld.global r9, [r1 + 52]
	add r9, r9, -1
	f48 r11, 1056964608
LBB0_2:
	add r12, r6, r0
	ld.global r13, [r1 + 44]
	shl r12, 2
	add r13, r12
	ld.global r13, [#1, r13, 0, 0]
	setp.eq p0, r4, 0
	@p0 bra LBB0_7
	setp.eq p0, r0, 0
	@p0 bra LBB0_7
	setp.eq p0, r8, r0
	@p0 bra LBB0_7
	setp.eq p0, r4, r9
	@p0 bra LBB0_7
	ld.global r14, [r1 + 44]
	add r15, r14, r12
	ld.global r10, [#1, r15, 0, 4]
	ld.global r15, [#1, r15, 0, -4]
	fadd r15, r10
	add r10, r5, r0
	shl r10, 2
	add r10, r14
	ld.global r10, [#1, r10, 0, 0]
	fadd r10, r15
	add r15, r7, r0
	shl r15, 2
	add r14, r15
	ld.global r14, [#1, r14, 0, 0]
	fadd r14, r10
	f48 r10, 1040187392
	fmul r14, r10
	ffma.f0 r13, r13, r11, r14
LBB0_7:
	ld.global r10, [r1 + 36]
	add r10, r12
	st.global r13, [#0, r10, 0, 0]
	add r0, r3
	setp.lt p0, r0, r2
	@p0 bra LBB0_2
LBB0_8:
	exit
Lfunc_end0:
	.size	_Z8stencil5PfPKfii, Lfunc_end0-_Z8stencil5PfPKfii

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z8stencil5PfPKfii-.Lccv_text
	.long	0
	.byte	0
	.zero	3

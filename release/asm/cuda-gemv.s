	.text
.Lccv_text:
	.file	"gemv.cu"
	.globl	_Z4gemvPfPKfS1_i
	.type	_Z4gemvPfPKfS1_i,@function
_Z4gemvPfPKfS1_i:
	movi r0, 2
	ld.global r1, [r0]
	srd r2, 0
	srd r3, 1
	mad.lo r4, r3, r1, r2
	ld.global r3, [r0 + 56]
	setp.lt p0, r3, 1
	st.local r4, [16]
	@p0 bra LBB0_1
	mul.lo r4, r3
	movi r6, 0
	shl r1, r2, 2
	st.local r1, [12]
	movi r12, 100
	movi r13, 104
	movi r7, 108
	movi r14, 112
	movi r15, 116
	movi r1, 120
	movi r5, 124
	movi r9, 0
	bra.short LBB0_4
LBB0_6:
	add r8, r4, r6
	shl r8, 2
	bar.arrive 0
	bar.wait 0
	ld.global r10, [r0 + 44]
	add r8, r10
	movi r10, 0
	ld.shared r10, [r10 + 0]
	ld.global r11, [#1, r8, 0, 0]
	ffma.acc.f0 r9, r11, r10
	add r10, r8, 4
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 4
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 8
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 8
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 12
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 12
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 16
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 16
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 20
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 20
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 24
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 24
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 28
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 28
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 32
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 32
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 36
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 36
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 40
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 40
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 44
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 44
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 48
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 48
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 52
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 52
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 56
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 56
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 60
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 60
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 64
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 64
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 68
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 68
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 72
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 72
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 76
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 76
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 80
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 80
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 84
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 84
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 88
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 88
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 92
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 92
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 96
	ld.global r10, [#1, r10, 0, 0]
	movi r11, 96
	ld.shared r11, [r11 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 100
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r12 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 104
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r13 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 108
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r7 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 112
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r14 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 116
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r15 + 0]
	ffma.acc.f0 r9, r10, r11
	add r10, r8, 120
	ld.global r10, [#1, r10, 0, 0]
	ld.shared r11, [r1 + 0]
	ffma.acc.f0 r9, r10, r11
	add r8, r8, 124
	ld.global r8, [#1, r8, 0, 0]
	ld.shared r10, [r5 + 0]
	ffma.acc.f0 r9, r8, r10
	add r6, r6, 32
	setp.lt p0, r6, r3
	bar.arrive 0
	bar.wait 0
	@!p0 bra LBB0_2
LBB0_4:
	movi r8, 31
	setp.lt.u p0, r8, r2
	@p0 bra LBB0_6
	add r8, r2, r6
	shl r8, 2
	ld.global r10, [r0 + 52]
	add r8, r10
	ld.global r8, [#2, r8, 0, 0]
	ld.local r10, [12]
	st.shared r8, [r10 + 0]
	bra.short LBB0_6
LBB0_1:
	movi r9, 0
LBB0_2:
	ld.local r1, [16]
	shl r1, 2
	ld.global r0, [r0 + 36]
	add r0, r1
	st.global r9, [#0, r0, 0, 0]
	exit
Lfunc_end0:
	.size	_Z4gemvPfPKfS1_i, Lfunc_end0-_Z4gemvPfPKfS1_i

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z4gemvPfPKfS1_i-.Lccv_text
	.long	128
	.byte	1
	.zero	3

	.text
.Lccv_text:
	.file	"gemv8.cu"
	.globl	_Z5gemv8PiPKiS1_i
	.type	_Z5gemv8PiPKiS1_i,@function
_Z5gemv8PiPKiS1_i:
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
	shl r1, r2, 2
	st.local r1, [12]
	movi r9, 100
	movi r10, 104
	movi r11, 108
	movi r12, 112
	movi r6, 116
	movi r13, 120
	movi r14, 124
	movi r15, 0
	movi r5, 0
	bra.short LBB0_4
LBB0_6:
	add r1, r4, r15
	shl r1, 2
	bar.arrive 0
	bar.wait 0
	ld.global r7, [r0 + 44]
	add r1, r7
	movi r7, 0
	ld.shared r7, [r7 + 0]
	ld.global r8, [#1, r1, 0, 0]
	dp4.acc r5, r7, r8
	add r7, r1, 4
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 4
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 8
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 8
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 12
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 12
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 16
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 16
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 20
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 20
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 24
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 24
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 28
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 28
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 32
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 32
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 36
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 36
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 40
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 40
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 44
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 44
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 48
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 48
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 52
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 52
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 56
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 56
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 60
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 60
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 64
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 64
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 68
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 68
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 72
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 72
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 76
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 76
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 80
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 80
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 84
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 84
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 88
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 88
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 92
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 92
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 96
	ld.global r7, [#1, r7, 0, 0]
	movi r8, 96
	ld.shared r8, [r8 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 100
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r9 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 104
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r10 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 108
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r11 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 112
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r12 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 116
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r6 + 0]
	dp4.acc r5, r8, r7
	add r7, r1, 120
	ld.global r7, [#1, r7, 0, 0]
	ld.shared r8, [r13 + 0]
	dp4.acc r5, r8, r7
	add r1, r1, 124
	ld.global r1, [#1, r1, 0, 0]
	ld.shared r7, [r14 + 0]
	dp4.acc r5, r7, r1
	add r15, r15, 32
	setp.lt p0, r15, r3
	bar.arrive 0
	bar.wait 0
	@!p0 bra LBB0_2
LBB0_4:
	movi r1, 31
	setp.lt.u p0, r1, r2
	@p0 bra LBB0_6
	add r1, r2, r15
	shl r1, 2
	ld.global r7, [r0 + 52]
	add r1, r7
	ld.global r1, [#2, r1, 0, 0]
	ld.local r7, [12]
	st.shared r1, [r7 + 0]
	bra.short LBB0_6
LBB0_1:
	movi r5, 0
LBB0_2:
	ld.local r1, [16]
	shl r1, 2
	ld.global r0, [r0 + 36]
	add r0, r1
	st.global r5, [#0, r0, 0, 0]
	exit
Lfunc_end0:
	.size	_Z5gemv8PiPKiS1_i, Lfunc_end0-_Z5gemv8PiPKiS1_i

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z5gemv8PiPKiS1_i-.Lccv_text
	.long	128
	.byte	1
	.zero	3

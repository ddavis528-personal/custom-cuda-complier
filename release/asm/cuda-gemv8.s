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
	mad.lo r1, r3, r1, r2
	ld.global r3, [r0 + 56]
	setp.lt p0, r3, 1
	@p0 bra LBB0_1
	mul.lo r4, r1, r3
	movi r5, 0
	shl r6, r2, 2
	movi r7, 31
	movi r8, 0
	movi r10, 0
LBB0_4:
	setp.lt.u p0, r7, r2
	@p0 bra LBB0_6
	add r9, r2, r8
	shl r9, 2
	ld.global r11, [r0 + 52]
	add r9, r11
	ld.global r9, [#2, r9, 0, 0]
	st.shared r9, [r6 + 0]
LBB0_6:
	add r9, r4, r8
	shl r9, 2
	bar.arrive 0
	bar.wait 0
	ld.global r11, [r0 + 44]
	add r9, r11
	ld.global r11, [#1, r9, 0, 0]
	ld.shared r12, [r5 + 0]
	dp4.acc r10, r12, r11
	add r11, r9, 4
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 4]
	dp4.acc r10, r12, r11
	add r11, r9, 8
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 8]
	dp4.acc r10, r12, r11
	add r11, r9, 12
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 12]
	dp4.acc r10, r12, r11
	add r11, r9, 16
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 16]
	dp4.acc r10, r12, r11
	add r11, r9, 20
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 20]
	dp4.acc r10, r12, r11
	add r11, r9, 24
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 24]
	dp4.acc r10, r12, r11
	add r11, r9, 28
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 28]
	dp4.acc r10, r12, r11
	add r11, r9, 32
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 32]
	dp4.acc r10, r12, r11
	add r11, r9, 36
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 36]
	dp4.acc r10, r12, r11
	add r11, r9, 40
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 40]
	dp4.acc r10, r12, r11
	add r11, r9, 44
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 44]
	dp4.acc r10, r12, r11
	add r11, r9, 48
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 48]
	dp4.acc r10, r12, r11
	add r11, r9, 52
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 52]
	dp4.acc r10, r12, r11
	add r11, r9, 56
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 56]
	dp4.acc r10, r12, r11
	add r11, r9, 60
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 60]
	dp4.acc r10, r12, r11
	add r11, r9, 64
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 64]
	dp4.acc r10, r12, r11
	add r11, r9, 68
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 68]
	dp4.acc r10, r12, r11
	add r11, r9, 72
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 72]
	dp4.acc r10, r12, r11
	add r11, r9, 76
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 76]
	dp4.acc r10, r12, r11
	add r11, r9, 80
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 80]
	dp4.acc r10, r12, r11
	add r11, r9, 84
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 84]
	dp4.acc r10, r12, r11
	add r11, r9, 88
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 88]
	dp4.acc r10, r12, r11
	add r11, r9, 92
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 92]
	dp4.acc r10, r12, r11
	add r11, r9, 96
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 96]
	dp4.acc r10, r12, r11
	add r11, r9, 100
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 100]
	dp4.acc r10, r12, r11
	add r11, r9, 104
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 104]
	dp4.acc r10, r12, r11
	add r11, r9, 108
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 108]
	dp4.acc r10, r12, r11
	add r11, r9, 112
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 112]
	dp4.acc r10, r12, r11
	add r11, r9, 116
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 116]
	dp4.acc r10, r12, r11
	add r11, r9, 120
	ld.global r11, [#1, r11, 0, 0]
	ld.shared r12, [r5 + 120]
	dp4.acc r10, r12, r11
	add r9, r9, 124
	ld.global r9, [#1, r9, 0, 0]
	ld.shared r11, [r5 + 124]
	dp4.acc r10, r11, r9
	add r8, r8, 32
	setp.lt p0, r8, r3
	bar.arrive 0
	bar.wait 0
	@!p0 bra LBB0_2
	bra.short LBB0_4
LBB0_1:
	movi r10, 0
LBB0_2:
	shl r1, 2
	ld.global r0, [r0 + 36]
	add r0, r1
	st.global r10, [#0, r0, 0, 0]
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

	.text
.Lccv_text:
	.file	"histogram.cu"
	.globl	_Z9histogramPjPKji
	.type	_Z9histogramPjPKji,@function
_Z9histogramPjPKji:
	srd r0, 0
	movi r1, 255
	setp.lt p0, r1, r0
	movi r1, 2
	ld.global r3, [r1 + 48]
	ld.global r1, [r1]
	@p0 bra LBB0_3
	movi r2, 0
	movi r4, 256
	mov r5, r0
LBB0_2:
	shl r6, r5, 2
	st.shared r2, [r6 + 0]
	add r5, r1
	setp.lt p0, r5, r4
	@p0 bra LBB0_2
LBB0_3:
	srd r4, 1
	mad.lo r2, r4, r3, r0
	add r4, 1
	mul.lo r3, r4
	setp.le p0, r3, r2
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_6
	movi r4, 2
	movi r5, 1
	movi r6, 0
LBB0_5:
	shl r7, r2, 2
	ld.global r8, [r4 + 44]
	add r7, r8
	ld.global r8, [r4 + 40]
	ld.global.u8 r7, [r8, r7, 0, 0]
	shl r7, 2
	atom.add.shared r7, [r7, r6, 0, 0], r5
	add r2, r1
	setp.lt p0, r2, r3
	@p0 bra LBB0_5
LBB0_6:
	movi r2, 255
	setp.lt p0, r2, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_11
	movi r2, 256
	movi r3, 2
LBB0_8:
	shl r5, r0, 2
	ld.shared r4, [r5 + 0]
	setp.eq p0, r4, 0
	@p0 bra LBB0_10
	ld.global r6, [r3 + 36]
	add r5, r6
	ld.global r6, [r3 + 32]
	atom.add.global r4, [r6, r5, 0, 0], r4
LBB0_10:
	add r0, r1
	setp.lt p0, r0, r2
	@p0 bra LBB0_8
LBB0_11:
	exit
Lfunc_end0:
	.size	_Z9histogramPjPKji, Lfunc_end0-_Z9histogramPjPKji

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z9histogramPjPKji-.Lccv_text
	.long	1024
	.byte	1
	.zero	3

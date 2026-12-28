	.text
.Lccv_text:
	.file	"histogram.cu"
	.globl	_Z9histogramPjPKji
	.type	_Z9histogramPjPKji,@function
_Z9histogramPjPKji:
	srd r0, 0
	movi r1, 1023
	setp.lt p0, r1, r0
	movi r1, 2
	ld.global r4, [r1 + 48]
	ld.global r1, [r1]
	@p0 bra LBB0_3
	movi r2, 0
	movi r3, 1024
	mov r5, r0
LBB0_2:
	shl r6, r5, 2
	st.shared r2, [r6 + 0]
	add r5, r1
	setp.lt p0, r5, r3
	@p0 bra LBB0_2
LBB0_3:
	srd r2, 1
	add r3, r2, 1
	mul.lo r3, r4
	mad.lo r4, r2, r4, r0
	setp.le p0, r3, r4
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_6
	shl r5, r0, 5
	and r5, r5, -1024
	movi r6, 2
	movi r7, 1
LBB0_5:
	shl r8, r4, 2
	ld.global r9, [r6 + 44]
	add r8, r9
	ld.global r9, [r6 + 40]
	ld.global.u8 r8, [r9, r8, 0, 0]
	atom.add.shared r8, [r5, r8, 1, 0], r7
	add r4, r1
	setp.lt p0, r4, r3
	@p0 bra LBB0_5
LBB0_6:
	movi r3, 255
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_14
	shr r5, r1, 5
	f48 r3, 134217724
	and r3, r5
	and r4, r5, 3
	add r5, r5, -1
	shl r2, 8
	movi r6, 2
	movi r7, 256
LBB0_8:
	movi r9, 0
	setp.lt.u p0, r1, 32
	@p0 bra LBB0_13
	movi r8, 0
	setp.lt.u p0, r5, 3
	movi r9, 0
	@p0 bra LBB0_10
LBB0_15:
	shl r10, r8, 10
	ld.shared r11, [r10, r0, 1, 0]
	add r9, r11
	shl r11, r0, 2
	add r10, r11
	ld.shared r11, [r10 + 1024]
	add r9, r11
	ld.shared r11, [r10 + 2048]
	add r9, r11
	ld.shared r10, [r10 + 3072]
	add r9, r10
	add r8, 4
	setp.eq p0, r3, r8
	@!p0 bra LBB0_15
LBB0_10:
	setp.eq p0, r4, 0
	@p0 bra LBB0_13
	mov r10, r4
LBB0_12:
	shl r11, r8, 10
	ld.shared r11, [r11, r0, 1, 0]
	add r9, r11
	add r8, 1
	add r10, r10, -1
	setp.ne p0, r10, 0
	@p0 bra LBB0_12
LBB0_13:
	add r8, r0, r2
	shl r8, 2
	ld.global r10, [r6 + 36]
	add r8, r10
	st.global r9, [#0, r8, 0, 0]
	add r0, r1
	setp.lt p0, r0, r7
	@p0 bra LBB0_8
LBB0_14:
	exit
Lfunc_end0:
	.size	_Z9histogramPjPKji, Lfunc_end0-_Z9histogramPjPKji

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z9histogramPjPKji-.Lccv_text
	.long	4096
	.byte	1
	.zero	3

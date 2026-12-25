	.text
.Lccv_text:
	.file	"sgemm.cu"
	.globl	_Z5sgemmPfPKfS1_ii
	.type	_Z5sgemmPfPKfS1_ii,@function
_Z5sgemmPfPKfS1_ii:
	pmov p3, 1
	movi r4, 2
	@p3 ld.global r1, [r4 + 60]
	@!p3 shfl.idx r1, r1, 0
	rcp.u32 r0, r1
	mul.lo r2, r0, r1
	neg r2, r2
	@p3 mul.hi.u r2, r0, r2
	@p3 add r2, r0, r2
	srd r0, 1
	@p3 mul.hi.u r12, r0, r2
	@!p3 shfl.idx r12, r12, 0
	mul.lo r2, r12, r1
	@p3 sub r2, r0, r2
	@!p3 shfl.idx r2, r2, 0
	setp.le.u p0, r1, r2
	@p3 add r3, r12, 1
	pand p0, 0, 3
	@p0 mov r12, r3
	@p3 sub r3, r2, r1
	@p0 mov r2, r3
	@!p3 shfl.idx r2, r2, 0
	setp.le.u p0, r1, r2
	@p3 add r2, r12, 1
	pand p0, 0, 3
	@p0 mov r12, r2
	@!p3 shfl.idx r12, r12, 0
	mul.lo r3, r12, r1
	@p3 sub r5, r0, r3
	@!p3 shfl.idx r5, r5, 0
	srd r6, 0
	shr r1, r6, 2
	f48 r2, 1073741822
	and r14, r1, r2
	shl r2, r6, 1
	and r15, r2, 14
	shl r12, 3
	shl r5, 4
	st.local r5, [172]
	@p3 ld.global r13, [r4 + 56]
	@!p3 shfl.idx r13, r13, 0
	setp.lt p0, r13, 1
	st.local r12, [168]
	st.local r13, [12]
	st.local r14, [176]
	st.local r15, [180]
	@p0 bra LBB0_1
	add r2, r6, 96
	shr r2, 4
	shl r0, 4
	shr r4, r6, 4
	add r5, r4, 4
	mad.lo r9, r13, r5, r0
	add r11, r6, 32
	mad.lo r10, r13, r2, r0
	shr r5, r11, 4
	mad.lo r8, r13, r5, r0
	mad.acc r0, r13, r4
	shl r3, 4
	sub r7, r0, r3
	sub r8, r3
	sub r9, r3
	sub r10, r3
	and r0, r6, 7
	add r3, r12, r0
	shl r0, 2
	shr r11, 3
	mad.lo r12, r13, r3, r11
	st.local r12, [152]
	shl r11, 5
	shr r12, r6, 3
	mad.lo r3, r13, r3, r12
	st.local r3, [140]
	shl r12, 5
	or r3, r12, r0
	st.local r3, [144]
	or r0, r11
	st.local r0, [156]
	shl r5, 6
	shl r4, 6
	shl r2, 6
	and r0, r6, 15
	st.local r0, [136]
	shl r0, r0, 2
	or r11, r2, r0
	or r12, r4, r0
	or r3, r5, r0
	movi r4, 0
	movi r0, 0
	shl r5, r13, 3
	shl r2, r15, 2
	or r13, r2, 708
	st.local r13, [16]
	or r13, r2, 704
	st.local r13, [20]
	shl r14, r14, 2
	add r13, r14, 224
	st.local r13, [24]
	or r13, r2, 644
	st.local r13, [28]
	or r13, r2, 640
	st.local r13, [32]
	add r13, r14, 192
	st.local r13, [36]
	or r13, r2, 580
	st.local r13, [40]
	or r13, r2, 576
	st.local r13, [44]
	add r13, r14, 160
	st.local r13, [48]
	or r13, r2, 516
	st.local r13, [52]
	or r13, r2, 512
	st.local r13, [56]
	add r13, r14, 128
	st.local r13, [60]
	or r13, r2, 452
	st.local r13, [64]
	or r13, r2, 448
	st.local r13, [68]
	add r13, r14, 96
	st.local r13, [72]
	or r13, r2, 388
	st.local r13, [76]
	or r13, r2, 384
	st.local r13, [80]
	add r13, r14, 64
	st.local r13, [84]
	or r13, r2, 324
	st.local r13, [88]
	or r13, r2, 320
	st.local r13, [92]
	add r13, r14, 32
	st.local r13, [96]
	or r13, r2, 260
	st.local r13, [100]
	or r2, r2, 256
	st.local r2, [104]
	shl r1, 2
	or r13, r1, 4
	add r1, r13, 224
	st.local r1, [108]
	add r1, r13, 192
	st.local r1, [112]
	add r1, r13, 160
	st.local r1, [116]
	add r1, r13, 128
	st.local r1, [120]
	add r1, r13, 96
	st.local r1, [124]
	add r1, r13, 64
	st.local r1, [128]
	add r1, r13, 32
	st.local r1, [132]
	add r1, r12, 256
	st.local r1, [148]
	add r1, r11, 256
	st.local r1, [184]
	or r11, r12, 256
	add r1, r11, 256
	st.local r1, [164]
	add r1, r3, 256
	st.local r1, [160]
	movi r15, 0
	movi r3, 0
	movi r11, 0
	bra.short LBB0_3
LBB0_7:
	bar.arrive 0
	bar.wait 0
	ld.local r1, [100]
	ld.shared r2, [r1 + 0]
	ld.local r1, [104]
	ld.shared r12, [r1 + 0]
	ld.shared r1, [r14 + 0]
	ffma.acc.f0 r11, r1, r12
	ffma.f0 r1, r1, r2, r3
	ld.shared r3, [r13 + 0]
	ffma.f0 r12, r3, r12, r15
	ffma.acc.f0 r0, r3, r2
	ld.local r2, [92]
	ld.shared r2, [r2 + 0]
	ld.local r3, [88]
	ld.shared r3, [r3 + 0]
	ld.local r15, [132]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r0, r15, r3
	ffma.acc.f0 r12, r15, r2
	ld.local r15, [96]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r1, r15, r3
	ffma.f0 r2, r15, r2, r11
	ld.local r3, [76]
	ld.shared r3, [r3 + 0]
	ld.local r11, [80]
	ld.shared r11, [r11 + 0]
	ld.local r15, [84]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r2, r15, r11
	ffma.acc.f0 r1, r15, r3
	ld.local r15, [128]
	ld.shared r15, [r15 + 0]
	ffma.f0 r11, r15, r11, r12
	ffma.acc.f0 r0, r15, r3
	ld.local r3, [68]
	ld.shared r3, [r3 + 0]
	ld.local r12, [64]
	ld.shared r12, [r12 + 0]
	ld.local r15, [124]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r0, r15, r12
	ffma.acc.f0 r11, r15, r3
	ld.local r15, [72]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r1, r15, r12
	ffma.acc.f0 r2, r15, r3
	ld.local r3, [52]
	ld.shared r3, [r3 + 0]
	ld.local r12, [56]
	ld.shared r12, [r12 + 0]
	ld.local r15, [60]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r2, r15, r12
	ffma.acc.f0 r1, r15, r3
	ld.local r15, [120]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r11, r15, r12
	ffma.acc.f0 r0, r15, r3
	ld.local r3, [44]
	ld.shared r3, [r3 + 0]
	ld.local r12, [40]
	ld.shared r12, [r12 + 0]
	ld.local r15, [116]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r0, r15, r12
	ffma.acc.f0 r11, r15, r3
	ld.local r15, [48]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r1, r15, r12
	ffma.acc.f0 r2, r15, r3
	ld.local r3, [28]
	ld.shared r3, [r3 + 0]
	ld.local r12, [32]
	ld.shared r12, [r12 + 0]
	ld.local r15, [36]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r2, r15, r12
	ffma.acc.f0 r1, r15, r3
	ld.local r15, [112]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r11, r15, r12
	ffma.acc.f0 r0, r15, r3
	ld.local r3, [20]
	ld.shared r12, [r3 + 0]
	ld.local r3, [16]
	ld.shared r3, [r3 + 0]
	ld.local r15, [108]
	ld.shared r15, [r15 + 0]
	ffma.acc.f0 r0, r15, r3
	ffma.f0 r15, r15, r12, r11
	ld.local r11, [24]
	ld.shared r11, [r11 + 0]
	ffma.f0 r3, r11, r3, r1
	ffma.f0 r11, r11, r12, r2
	add r7, r5
	add r8, r5
	add r9, r5
	add r10, r5
	@p3 add r4, r4, 8
	@!p3 shfl.idx r4, r4, 0
	ld.local r1, [12]
	setp.lt p0, r4, r1
	bar.arrive 0
	bar.wait 0
	@!p0 bra LBB0_8
LBB0_3:
	movi r1, 63
	setp.lt.u p0, r1, r6
	@p0 bra LBB0_5
	ld.local r1, [140]
	add r12, r1, r4
	shl r12, 2
	movi r1, 2
	ld.global r2, [r1 + 44]
	add r2, r12
	ld.global r2, [#1, r2, 0, 0]
	ld.local r1, [144]
	st.shared r2, [r1 + 0]
	setp.lt.u p0, r6, 32
	@!p0 bra LBB0_5
	ld.local r1, [152]
	add r2, r1, r4
	shl r2, 2
	movi r1, 2
	ld.global r12, [r1 + 44]
	add r2, r12
	ld.global r2, [#1, r2, 0, 0]
	ld.local r1, [156]
	st.shared r2, [r1 + 0]
LBB0_5:
	movi r1, 127
	setp.lt.u p0, r1, r6
	@p0 bra LBB0_7
	ld.local r1, [136]
	add r2, r1, r7
	shl r2, 2
	movi r1, 2
	ld.global r12, [r1 + 52]
	add r2, r12
	ld.global r2, [#2, r2, 0, 0]
	ld.local r1, [148]
	st.shared r2, [r1 + 0]
	setp.lt.u p0, r6, 96
	@!p0 bra LBB0_7
	ld.local r1, [136]
	add r1, r8
	shl r1, 2
	movi r2, 2
	ld.global r2, [r2 + 52]
	add r1, r2
	ld.global r1, [#2, r1, 0, 0]
	ld.local r2, [160]
	st.shared r1, [r2 + 0]
	movi r1, 63
	setp.lt.u p0, r1, r6
	@p0 bra LBB0_7
	ld.local r1, [136]
	add r1, r9
	shl r1, 2
	movi r2, 2
	ld.global r2, [r2 + 52]
	add r1, r2
	ld.global r1, [#2, r1, 0, 0]
	ld.local r2, [164]
	st.shared r1, [r2 + 0]
	movi r1, 31
	setp.lt.u p0, r1, r6
	@p0 bra LBB0_7
	ld.local r1, [136]
	add r1, r10
	shl r1, 2
	movi r2, 2
	ld.global r2, [r2 + 52]
	add r1, r2
	ld.global r1, [#2, r1, 0, 0]
	ld.local r2, [184]
	st.shared r1, [r2 + 0]
	bra.short LBB0_7
LBB0_1:
	movi r0, 0
	movi r15, 0
	movi r3, 0
	movi r11, 0
LBB0_8:
	ld.local r1, [172]
	ld.local r2, [180]
	or r1, r2
	ld.local r2, [168]
	ld.local r4, [176]
	add r2, r4
	ld.local r6, [12]
	mad.lo r4, r2, r6, r1
	shl r4, 2
	movi r5, 2
	@p3 ld.global r5, [r5 + 36]
	@!p3 shfl.idx r5, r5, 0
	add r4, r5
	st.global r11, [#0, r4, 0, 0]
	add r4, 4
	st.global r3, [#0, r4, 0, 0]
	or r2, 1
	mad.acc r1, r2, r6
	shl r1, 2
	add r1, r5
	st.global r15, [#0, r1, 0, 0]
	add r1, 4
	st.global r0, [#0, r1, 0, 0]
	exit
Lfunc_end0:
	.size	_Z5sgemmPfPKfS1_ii, Lfunc_end0-_Z5sgemmPfPKfS1_ii

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z5sgemmPfPKfS1_ii-.Lccv_text
	.long	768
	.byte	1
	.zero	3

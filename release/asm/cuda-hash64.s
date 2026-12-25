	.text
.Lccv_text:
	.file	"hash64.cu"
	.globl	_Z6hash64PKjPKhPji
	.type	_Z6hash64PKjPKhPji,@function
_Z6hash64PKjPKhPji:
	movi r0, 2
	ld.global r0, [r0 + 56]
	srd r2, 0
	setp.le p0, r0, r2
	@p0 bra LBB0_2
	shl r0, r2, 2
	movi r1, 2
	ld.global r1, [r1 + 36]
	add r0, r1
	ld.global r7, [#0, r0, 0, 0]
	f48 r0, 2064213139
	add r0, r2
	st.local r0, [12]
	setp.lt.u p0, r0, r2
	mov r0, r7
	@p0 add r0, r0, 1
	f48 r1, 1401181202
	add r14, r0, r1
	st.local r14, [108]
	f48 r0, 4199801000
	add r3, r2, r0
	setp.lt.u p0, r3, r2
	mov r0, r7
	@p0 add r0, r0, 1
	f48 r1, 4055616971
	add r8, r0, r1
	st.local r8, [104]
	f48 r0, 2111796287
	add r6, r2, r0
	setp.lt.u p0, r6, r2
	st.local r6, [48]
	mov r0, r7
	@p0 add r0, r0, 1
	f48 r1, 3668340012
	add r5, r0, r1
	st.local r5, [24]
	f48 r0, 4271175722
	add r0, r2
	st.local r0, [20]
	setp.lt.u p0, r0, r2
	mov r0, r7
	@p0 add r0, r0, 1
	f48 r1, 1013904242
	add r13, r0, r1
	f48 r0, 4223592574
	add r0, r2
	st.local r0, [32]
	setp.lt.u p0, r0, r2
	mov r0, r7
	@p0 add r0, r0, 1
	f48 r1, 3041712728
	add r0, r1
	st.local r0, [16]
	ld.local r0, [16]
	f48 r0, 2088004713
	add r1, r2, r0
	setp.lt.u p0, r1, r2
	st.local r1, [40]
	mov r4, r7
	@p0 add r4, r4, 1
	f48 r0, 4247384148
	add r12, r2, r0
	f48 r0, 2135587861
	add r11, r2, r0
	setp.lt.u p0, r11, r2
	mov r10, r7
	@p0 add r10, r10, 1
	setp.lt.u p0, r12, r2
	@p0 add r7, r7, 1
	add r9, r4, 387276959
	shl r4, r9, 2
	shr r15, r1, 30
	or r0, r15, r4
	st.local r0, [44]
	shl r15, r5, 2
	shr r5, r6, 30
	or r0, r5, r15
	st.local r0, [52]
	shl r15, r8, 2
	shr r4, r3, 30
	or r0, r4, r15
	st.local r0, [28]
	shl r15, r14, 2
	ld.local r8, [12]
	shr r5, r8, 30
	or r5, r15
	shl r15, r13, 2
	ld.local r1, [20]
	shr r14, r1, 30
	or r14, r15
	f48 r15, 2654435769
	add r15, r10
	f48 r10, 2027808485
	add r4, r7, r10
	st.local r4, [36]
	shl r7, r4, 2
	shr r10, r12, 30
	or r10, r7
	ld.local r4, [16]
	shl r7, r4, 2
	ld.local r0, [32]
	shr r4, r0, 30
	or r4, r7
	shl r7, r15, 2
	shr r6, r11, 30
	or r6, r7
	shr r7, r13, 30
	xor r7, r13
	st.local r7, [120]
	xor r13, r14, r1
	shr r7, r9, 30
	xor r7, r9
	st.local r7, [112]
	shr r7, r15, 30
	xor r7, r15
	st.local r7, [116]
	xor r5, r8
	st.local r5, [20]
	ld.local r1, [28]
	xor r1, r3
	st.local r1, [28]
	ld.local r1, [48]
	ld.local r3, [52]
	xor r15, r3, r1
	ld.local r1, [40]
	ld.local r3, [44]
	xor r8, r3, r1
	xor r14, r6, r11
	xor r0, r4
	st.local r0, [32]
	xor r9, r10, r12
	shl r2, 4
	movi r3, 2
	ld.global r0, [r3 + 44]
	add r0, r2
	add r1, r0, 15
	ld.global r3, [r3 + 40]
	movi r4, 2
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [40]
	add r1, r0, 14
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [44]
	add r1, r0, 13
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [48]
	add r1, r0, 12
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [52]
	add r1, r0, 11
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [56]
	add r1, r0, 10
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [60]
	add r1, r0, 9
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [64]
	add r1, r0, 8
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [68]
	add r1, r0, 7
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [72]
	add r1, r0, 6
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [76]
	add r1, r0, 5
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [80]
	add r1, r0, 4
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [84]
	add r1, r0, 3
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [88]
	add r1, r0, 2
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [92]
	add r1, r0, 1
	ld.global.u8 r1, [r3, r1, 0, 0]
	st.local r1, [96]
	ld.global.u8 r0, [r3, r0, 0, 0]
	st.local r0, [100]
	ld.global r0, [r4 + 52]
	add r0, r2
	st.local r0, [12]
	f48 r1, 3210233709
	f48 r0, 484763065
	mul.hi.u r2, r13, r0
	mad.acc r2, r13, r1
	ld.local r3, [120]
	mad.lo r5, r3, r0, r2
	st.local r5, [120]
	ld.local r2, [24]
	shr r3, r2, 30
	xor r10, r3, r2
	ld.local r2, [104]
	shr r4, r2, 30
	xor r7, r4, r2
	ld.local r2, [108]
	shr r4, r2, 30
	xor r4, r2
	mul.hi.u r6, r14, r0
	mad.acc r6, r14, r1
	ld.local r2, [116]
	mad.lo r3, r2, r0, r6
	st.local r8, [132]
	mul.hi.u r6, r8, r0
	mad.acc r6, r8, r1
	ld.local r2, [112]
	mad.lo r2, r2, r0, r6
	st.local r2, [24]
	st.local r15, [128]
	mul.hi.u r6, r15, r0
	mad.lo r2, r15, r1, r6
	ld.local r8, [28]
	mul.hi.u r6, r8, r0
	mad.acc r6, r8, r1
	ld.local r11, [20]
	mul.hi.u r8, r11, r0
	mad.acc r8, r11, r1
	mov r11, r9
	st.local r11, [124]
	mul.hi.u r9, r11, r0
	mad.acc r9, r11, r1
	ld.local r12, [32]
	mul.hi.u r11, r12, r0
	mad.lo r1, r12, r1, r11
	mad.lo r15, r4, r0, r8
	st.local r15, [116]
	mad.lo r7, r7, r0, r6
	st.local r7, [108]
	mad.acc r2, r10, r0
	st.local r2, [140]
	mul.lo r2, r13, r0
	shl r8, r5, 5
	shr r10, r2, 27
	or r8, r10
	ld.local r4, [36]
	shr r10, r4, 30
	xor r11, r10, r4
	ld.local r4, [16]
	shr r10, r4, 30
	xor r10, r4
	mul.lo r13, r14, r0
	shl r14, r3, 5
	shr r12, r13, 27
	or r4, r12, r14
	st.local r4, [136]
	mad.lo r10, r10, r0, r1
	mad.lo r6, r11, r0, r9
	st.local r6, [104]
	shr r1, r3, 27
	xor r1, r3
	st.local r1, [16]
	xor r1, r8, r2
	st.local r1, [36]
	ld.local r1, [132]
	mul.lo r12, r1, r0
	ld.local r1, [24]
	shl r1, r1, 5
	shr r2, r12, 27
	or r1, r2
	st.local r1, [112]
	ld.local r1, [128]
	mul.lo r4, r1, r0
	ld.local r5, [140]
	shl r8, r5, 5
	shr r9, r4, 27
	or r1, r9, r8
	st.local r1, [128]
	ld.local r1, [28]
	mul.lo r8, r1, r0
	shl r9, r7, 5
	shr r11, r8, 27
	or r1, r11, r9
	st.local r1, [28]
	ld.local r1, [20]
	mul.lo r9, r1, r0
	shl r11, r15, 5
	shr r3, r9, 27
	or r1, r3, r11
	st.local r1, [20]
	ld.local r1, [32]
	mul.lo r1, r0
	shl r11, r10, 5
	shr r14, r1, 27
	or r14, r11
	ld.local r2, [136]
	xor r11, r2, r13
	ld.local r2, [124]
	mul.lo r13, r2, r0
	ld.local r2, [120]
	shr r0, r2, 27
	xor r3, r0, r2
	shl r0, r6, 5
	shr r7, r13, 27
	or r2, r7, r0
	f48 r7, 2496678331
	f48 r0, 321982955
	mul.hi.u r15, r11, r0
	mad.acc r15, r11, r7
	ld.local r6, [16]
	mad.acc r15, r6, r0
	shr r6, r5, 27
	xor r6, r5
	xor r14, r1
	ld.local r1, [20]
	xor r1, r9
	st.local r1, [20]
	ld.local r1, [28]
	xor r8, r1
	ld.local r1, [128]
	xor r5, r1, r4
	xor r1, r2, r13
	st.local r1, [16]
	ld.local r1, [112]
	xor r13, r1, r12
	ld.local r2, [36]
	mul.hi.u r1, r2, r0
	mad.acc r1, r2, r7
	mad.acc r1, r3, r0
	ld.local r3, [24]
	shr r2, r3, 27
	xor r2, r3
	st.local r2, [24]
	shr r2, r10, 27
	xor r9, r2, r10
	ld.local r3, [116]
	shr r2, r3, 27
	xor r4, r2, r3
	ld.local r3, [108]
	shr r2, r3, 27
	xor r2, r3
	shr r10, r15, 31
	xor r3, r10, r15
	st.local r3, [32]
	shl r15, 1
	mul.lo r10, r11, r0
	shr r11, r10, 31
	or r3, r11, r15
	st.local r5, [28]
	mul.hi.u r11, r5, r0
	mad.acc r11, r5, r7
	mad.lo r12, r6, r0, r11
	mul.hi.u r6, r8, r0
	mad.acc r6, r8, r7
	mad.lo r5, r2, r0, r6
	ld.local r2, [20]
	mul.hi.u r6, r2, r0
	mad.acc r6, r2, r7
	mad.lo r4, r4, r0, r6
	mul.hi.u r6, r14, r0
	mad.acc r6, r14, r7
	mad.lo r15, r9, r0, r6
	mul.hi.u r6, r13, r0
	mad.acc r6, r13, r7
	ld.local r2, [24]
	mad.lo r11, r2, r0, r6
	ld.local r2, [16]
	mul.hi.u r6, r2, r0
	mad.lo r2, r2, r7, r6
	st.local r2, [108]
	ld.local r2, [104]
	shr r7, r2, 27
	xor r7, r2
	shr r9, r1, 31
	xor r9, r1
	ld.local r2, [32]
	add r9, r2
	xor r3, r10
	shl r1, 1
	ld.local r2, [36]
	mul.lo r10, r2, r0
	shr r6, r10, 31
	or r1, r6
	xor r1, r10
	add r2, r1, r3
	setp.lt.u p0, r2, r1
	@p0 add r9, r9, 1
	mul.lo r1, r13, r0
	shl r3, r11, 1
	shr r6, r1, 31
	or r3, r6
	st.local r3, [24]
	mul.lo r14, r0
	shl r3, r15, 1
	shr r6, r14, 31
	or r3, r6
	st.local r3, [32]
	ld.local r3, [20]
	mul.lo r3, r0
	shl r6, r4, 1
	shr r10, r3, 31
	or r6, r10
	st.local r6, [20]
	mul.lo r8, r0
	shl r6, r5, 1
	shr r13, r8, 31
	or r13, r6
	ld.local r6, [108]
	mad.acc r6, r7, r0
	shr r7, r12, 31
	xor r7, r12
	add r7, r9
	shl r12, 1
	ld.local r9, [28]
	mul.lo r9, r0
	shr r10, r9, 31
	or r10, r12
	xor r9, r10
	add r2, r9
	setp.lt.u p0, r2, r9
	@p0 add r7, r7, 1
	ld.local r9, [16]
	mul.lo r9, r0
	shr r0, r5, 31
	xor r0, r5
	shr r5, r4, 31
	xor r4, r5
	shr r5, r15, 31
	xor r5, r15
	shr r10, r11, 31
	xor r10, r11
	shr r11, r6, 31
	xor r11, r6
	add r7, r11
	xor r8, r13
	ld.local r11, [20]
	xor r3, r11
	ld.local r11, [32]
	xor r11, r14
	ld.local r12, [24]
	xor r1, r12
	shl r6, 1
	shr r12, r9, 31
	or r6, r12
	xor r6, r9
	add r2, r6
	setp.lt.u p0, r2, r6
	@p0 add r7, r7, 1
	add r6, r10, r7
	add r2, r1
	setp.lt.u p0, r2, r1
	@p0 add r6, r6, 1
	add r1, r5, r6
	add r2, r11
	setp.lt.u p0, r2, r11
	@p0 add r1, r1, 1
	add r1, r4
	add r2, r3
	setp.lt.u p0, r2, r3
	@p0 add r1, r1, 1
	add r0, r1
	add r1, r8, r2
	ld.local r2, [12]
	st.global r1, [#2, r2, 0, 0]
	setp.lt.u p0, r1, r8
	@p0 add r0, r0, 1
	add r1, r2, 4
	st.global r0, [#2, r1, 0, 0]
	f48 r0, 2216829733
	ld.local r1, [100]
	xor r15, r1, r0
	mul.lo r0, r15, 435
	ld.local r1, [96]
	xor r4, r0, r1
	mul.lo r1, r4, 435
	ld.local r2, [92]
	xor r14, r1, r2
	mul.lo r1, r14, 435
	ld.local r2, [88]
	xor r13, r1, r2
	mul.lo r1, r13, 435
	ld.local r2, [84]
	xor r12, r1, r2
	mul.lo r1, r12, 435
	ld.local r2, [80]
	xor r11, r1, r2
	mul.lo r1, r11, 435
	ld.local r2, [76]
	xor r10, r1, r2
	mul.lo r1, r10, 435
	ld.local r2, [72]
	xor r9, r1, r2
	mul.lo r1, r9, 435
	ld.local r2, [68]
	xor r8, r1, r2
	mul.lo r1, r8, 435
	ld.local r2, [64]
	xor r2, r1
	mul.lo r1, r2, 435
	ld.local r3, [60]
	xor r7, r1, r3
	mul.lo r1, r7, 435
	ld.local r3, [56]
	xor r6, r1, r3
	mul.lo r1, r6, 435
	ld.local r3, [52]
	xor r5, r1, r3
	mul.lo r1, r5, 435
	ld.local r3, [48]
	xor r0, r1, r3
	st.local r0, [24]
	mul.lo r1, r0, 435
	ld.local r3, [44]
	xor r0, r1, r3
	st.local r0, [20]
	mul.lo r1, r0, 435
	ld.local r3, [40]
	xor r0, r1, r3
	st.local r0, [16]
	ld.local r1, [12]
	add r1, 8
	mul.lo r3, r0, 435
	st.global r3, [#2, r1, 0, 0]
	movi r1, 435
	mul.hi.u r3, r4, r1
	shl r4, 8
	add r0, r3, r4
	mul.hi.u r3, r15, r1
	shl r15, 8
	or r3, r15
	mad.acc r0, r3, r1
	mul.hi.u r3, r14, r1
	shl r14, 8
	add r3, r14
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r13, r1
	shl r13, 8
	add r3, r13
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r12, r1
	shl r12, 8
	add r3, r12
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r11, r1
	shl r11, 8
	add r3, r11
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r10, r1
	shl r10, 8
	add r3, r10
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r9, r1
	shl r9, 8
	add r3, r9
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r8, r1
	shl r8, 8
	add r3, r8
	mad.lo r0, r0, r1, r3
	mul.hi.u r3, r2, r1
	shl r2, 8
	add r2, r3
	mad.lo r0, r0, r1, r2
	mul.hi.u r2, r7, r1
	shl r7, 8
	add r2, r7
	mad.lo r0, r0, r1, r2
	mul.hi.u r2, r6, r1
	shl r6, 8
	add r2, r6
	mad.lo r0, r0, r1, r2
	mul.hi.u r2, r5, r1
	shl r5, 8
	add r2, r5
	mad.lo r0, r0, r1, r2
	ld.local r3, [24]
	mul.hi.u r2, r3, r1
	shl r3, 8
	add r2, r3
	mad.lo r0, r0, r1, r2
	ld.local r3, [20]
	mul.hi.u r2, r3, r1
	shl r3, 8
	add r2, r3
	mad.lo r0, r0, r1, r2
	ld.local r3, [16]
	mul.hi.u r2, r3, r1
	shl r3, 8
	add r2, r3
	mad.lo r0, r0, r1, r2
	f48 r1, 1375942116
	add r0, r1
	ld.local r1, [12]
	add r1, 12
	st.global r0, [#2, r1, 0, 0]
LBB0_2:
	exit
Lfunc_end0:
	.size	_Z6hash64PKjPKhPji, Lfunc_end0-_Z6hash64PKjPKhPji

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z6hash64PKjPKhPji-.Lccv_text
	.long	0
	.byte	0
	.zero	3

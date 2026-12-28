	.text
.Lccv_text:
	.file	"cta-reduce-grid.cu"
	.globl	_Z10cta_reducePKjPj
	.type	_Z10cta_reducePKjPj,@function
_Z10cta_reducePKjPj:
	srd r1, 1
	shl r1, 7
	srd r0, 0
	add r1, r0
	movi r2, 2
	ld.global r2, [r2 + 36]
	shl r1, 2
	add r2, r1
	movi r3, 0
	ld.global r2, [#0, r2, 0, 0]
	setp.lt.u p0, r2, 2
	@p0 bra LBB0_3
	movi r4, 1
LBB0_2:
	mul.lo r5, r2, 3
	add r5, 1
	and r6, r2, 1
	shr r2, 1
	setp.ne p0, r6, 0
	@p0 mov r2, r5
	add r3, 1
	setp.lt.u p0, r4, r2
	@p0 bra LBB0_2
LBB0_3:
	shl r2, r0, 2
	st.shared r3, [r2 + 0]
	movi r3, 63
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_5
	movi r3, 256
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_5:
	movi r3, 31
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_7
	movi r3, 128
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_7:
	movi r3, 15
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_9
	movi r3, 64
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_9:
	movi r3, 7
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_11
	movi r3, 32
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_11:
	movi r3, 3
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_13
	movi r3, 16
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_13:
	movi r3, 1
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_15
	movi r3, 8
	ld.shared r3, [r3, r0, 1, 0]
	ld.shared r4, [r2 + 0]
	add r3, r4
	st.shared r3, [r2 + 0]
LBB0_15:
	movi r3, 0
	setp.lt p0, r3, r0
	bar.arrive 0
	bar.wait 0
	@p0 bra LBB0_17
	movi r4, 4
	ld.shared r4, [r4, r0, 1, 0]
	ld.shared r5, [r2 + 0]
	add r4, r5
	st.shared r4, [r2 + 0]
LBB0_17:
	bar.arrive 0
	bar.wait 0
	movi r2, 2
	ld.global r2, [r2 + 44]
	add r1, r2
	ld.shared r2, [r3 + 0]
	add r0, r2
	st.global r0, [#1, r1, 0, 0]
	exit
Lfunc_end0:
	.size	_Z10cta_reducePKjPj, Lfunc_end0-_Z10cta_reducePKjPj

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z10cta_reducePKjPj-.Lccv_text
	.long	512
	.byte	1
	.zero	3

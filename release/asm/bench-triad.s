	.text
.Lccv_text:
	.file	"triad.cu"
	.globl	_Z5triadPfPKfS1_fi
	.type	_Z5triadPfPKfS1_fi,@function
_Z5triadPfPKfS1_fi:
	movi r0, 2
	ld.global r2, [r0 + 60]
	srd r1, 0
	srd r3, 1
	mad.acc r1, r3, r2
	add r3, 1
	mul.lo r2, r3
	ld.global r3, [r0 + 56]
	ld.global r4, [r0]
	setp.le p0, r2, r1
	@p0 bra LBB0_2
LBB0_1:
	shl r5, r1, 2
	ld.global r6, [r0 + 44]
	add r6, r5
	ld.global r6, [#1, r6, 0, 0]
	ld.global r7, [r0 + 52]
	add r7, r5
	ld.global r7, [#2, r7, 0, 0]
	ffma.acc.f0 r6, r7, r3
	ld.global r7, [r0 + 36]
	add r5, r7
	st.global r6, [#0, r5, 0, 0]
	add r1, r4
	setp.lt p0, r1, r2
	@p0 bra LBB0_1
LBB0_2:
	exit
Lfunc_end0:
	.size	_Z5triadPfPKfS1_fi, Lfunc_end0-_Z5triadPfPKfS1_fi

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z5triadPfPKfS1_fi-.Lccv_text
	.long	0
	.byte	0
	.zero	3

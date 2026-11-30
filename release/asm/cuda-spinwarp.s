	.text
.Lccv_text:
	.file	"spinwarp.cu"
	.globl	_Z8spinwarpPViPi
	.type	_Z8spinwarpPViPi,@function
_Z8spinwarpPViPi:
	srd r0, 0
	mov r3, r0
	shr r3, 5
	setp.eq p0, r3, 7
	mov r4, r3
	shl r4, 8
	movi r1, 64
	@p0 mov r4, r1
	movi r1, 2
	ld.global r1, [r1 + 36]
	setp.lt.u p0, r0, 32
	mov r2, r0
	@p0 bra LBB0_4
	setp.eq p0, r4, 0
	mov r2, r0
	@p0 bra LBB0_4
	f48 r5, 2748932008
	f48 r6, 3934847009
	mov r2, r0
LBB0_3:
	mad.lo r2, r2, r6, r5
	add r4, r4, -8
	setp.eq p0, r4, 0
	@!p0 bra LBB0_3
LBB0_4:
	setp.eq p0, r3, 7
	@!p0 bra LBB0_5
	shl r0, 2
	movi r3, 2
	ld.global r3, [r3 + 44]
	add r0, r3, r0
	st.global r2, [#1, r0, 0, 0]
	movi r0, 1
	st.global r0, [#0, r1, 0, 0]
	exit
LBB0_5:
	movi r3, 1
LBB0_6:
	add r3, r3, -1
	ld.global r4, [#0, r1, 0, 0]
	setp.eq p0, r4, 0
	@p0 bra LBB0_6
	setp.ne p0, r3, 0
	movi r1, 0
	@p0 add r1, r1, 1
	movi r3, 31
	setp.lt.u p0, r3, r0
	@p0 mov r1, r2
	shl r0, 2
	movi r2, 2
	ld.global r2, [r2 + 44]
	add r0, r2, r0
	st.global r1, [#1, r0, 0, 0]
	exit
Lfunc_end0:
	.size	_Z8spinwarpPViPi, Lfunc_end0-_Z8spinwarpPViPi

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z8spinwarpPViPi-.Lccv_text
	.long	0
	.byte	0
	.zero	3

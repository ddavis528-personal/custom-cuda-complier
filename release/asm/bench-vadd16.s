	.text
.Lccv_text:
	.file	"vadd16.cu"
	.globl	_Z6vadd16PsPKsS1_i
	.type	_Z6vadd16PsPKsS1_i,@function
_Z6vadd16PsPKsS1_i:
	chwidth.multi 12288, 1
	movi r0, 2
	ld.global r1, [r0]
	srd r2, 0
	srd r3, 1
	mad.lo r1, r3, r1, r2
	ld.global r2, [r0 + 56]
	setp.le.u p0, r2, r1
	@p0 bra LBB0_2
	shl r1, 1
	ld.global r2, [r0 + 44]
	add r2, r1
	ld.global r3, [r0 + 40]
	ld.global.u16 r13, [r3, r2, 0, 0]
	ld.global r2, [r0 + 52]
	add r2, r1
	ld.global r3, [r0 + 48]
	ld.global.u16 r12, [r3, r2, 0, 0]
	add r13, r12, r13
	ld.global r2, [r0 + 36]
	add r1, r2, r1
	ld.global r0, [r0 + 32]
	st.global.16 r13, [r0, r1, 0, 0]
LBB0_2:
	exit
Lfunc_end0:
	.size	_Z6vadd16PsPKsS1_i, Lfunc_end0-_Z6vadd16PsPKsS1_i

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z6vadd16PsPKsS1_i-.Lccv_text
	.long	0
	.byte	0
	.zero	3

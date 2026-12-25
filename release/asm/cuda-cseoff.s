	.text
.Lccv_text:
	.file	"cseoff.cu"
	.type	_Z4maskii,@function
_Z4maskii:
	setp.eq p0, r1, r2
	movi r1, 0
	@p0 add r1, r1, -1
	ret 224
Lfunc_end0:
	.size	_Z4maskii, Lfunc_end0-_Z4maskii

	.type	_Z3putPhii,@function
_Z3putPhii:
	add r0, r2, 300
	st.global.8 r4, [r1, r0, 0, 0]
	add r0, r3
	add r2, r4, 1
	st.global.8 r2, [r1, r0, 0, 0]
	ret 224
Lfunc_end1:
	.size	_Z3putPhii, Lfunc_end1-_Z3putPhii

	.type	_Z4putwPiii,@function
_Z4putwPiii:
	add r0, r2, 25000
	st.global r4, [r1, r0, 0, 0]
	shl r3, 2
	add r0, r3
	add r2, r4, 2
	st.global r2, [r1, r0, 0, 0]
	ret 224
Lfunc_end2:
	.size	_Z4putwPiii, Lfunc_end2-_Z4putwPiii

	.globl	_Z6cseoffPhPi
	.type	_Z6cseoffPhPi,@function
_Z6cseoffPhPi:
	f48 r0, 1431655766
	srd r4, 0
	mul.hi.s r0, r4, r0
	shr r1, r0, 31
	add r0, r1
	mul.lo r0, r0, 3
	sub r1, r4, r0
	movi r0, 2
	ld.global r5, [r0 + 40]
	ld.global r7, [r0 + 32]
	ld.global r3, [r0 + 36]
	ld.global r6, [r0 + 44]
	movi r2, 1
	call r14, _Z4maskii
	mov r0, r4
	shl r0, 12
	add r6, r0
	add r0, r6, 400
	st.global r1, [#1, r0, 0, 0]
	mov r0, r4
	shl r0, 9
	add r2, r3, r0
	and r0, r4, 7
	add r3, r0, 1
	mov r1, r7
	call r14, _Z3putPhii
	and r0, r4, 15
	add r3, r0, 1
	mov r1, r5
	mov r2, r6
	call r14, _Z4putwPiii
	exit
Lfunc_end3:
	.size	_Z6cseoffPhPi, Lfunc_end3-_Z6cseoffPhPi

	.section	.ccv_kinfo,"a",@progbits
	.p2align	2, 0x0
	.short	1
	.short	12
	.long	1
	.long	_Z6cseoffPhPi-.Lccv_text
	.long	0
	.byte	0
	.zero	3

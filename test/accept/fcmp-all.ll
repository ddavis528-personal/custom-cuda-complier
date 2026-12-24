; Every fcmp relation, ordered and unordered, driven from memory so that
; tools/check-fcmp.sh can feed it every operand class (F-227).
;
; Word t is a, word 256 + t is b; word 512 + t gets bit k set when relation k
; holds, k in the order olt ole ogt oge oeq une ult ule ugt
; uge (one, ord, ueq and uno are F-24's, not yet selected). Before F-227 the unordered relations reached the selector as
; SETULT..SETUGE -- also the unsigned integer codes -- and were selected as an
; unsigned compare of the floats' bit patterns: wrong for every negative
; operand, and silent.
declare i32 @llvm.nvvm.read.ptx.sreg.tid.x()
define void @k() {
entry:
  %t   = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %wb  = load i32, ptr addrspace(4) inttoptr (i64 131104 to ptr addrspace(4)), align 4, !invariant.load !0
  %e   = zext i32 %wb to i64
  %w   = shl nuw nsw i64 %e, 16
  %p   = inttoptr i64 %w to ptr

  %zt  = zext i32 %t to i64
  %pa  = getelementptr inbounds float, ptr %p, i64 %zt
  %a   = load float, ptr %pa, align 4
  %i2  = add i32 %t, 256
  %z2  = zext i32 %i2 to i64
  %pb  = getelementptr inbounds float, ptr %p, i64 %z2
  %b   = load float, ptr %pb, align 4

  %c0 = fcmp olt float %a, %b
  %x0 = zext i1 %c0 to i32
  %s0 = shl i32 %x0, 0
  %r0 = or i32 0, %s0
  %c1 = fcmp ole float %a, %b
  %x1 = zext i1 %c1 to i32
  %s1 = shl i32 %x1, 1
  %r1 = or i32 %r0, %s1
  %c2 = fcmp ogt float %a, %b
  %x2 = zext i1 %c2 to i32
  %s2 = shl i32 %x2, 2
  %r2 = or i32 %r1, %s2
  %c3 = fcmp oge float %a, %b
  %x3 = zext i1 %c3 to i32
  %s3 = shl i32 %x3, 3
  %r3 = or i32 %r2, %s3
  %c4 = fcmp oeq float %a, %b
  %x4 = zext i1 %c4 to i32
  %s4 = shl i32 %x4, 4
  %r4 = or i32 %r3, %s4
  %c5 = fcmp une float %a, %b
  %x5 = zext i1 %c5 to i32
  %s5 = shl i32 %x5, 5
  %r5 = or i32 %r4, %s5
  %c6 = fcmp ult float %a, %b
  %x6 = zext i1 %c6 to i32
  %s6 = shl i32 %x6, 6
  %r6 = or i32 %r5, %s6
  %c7 = fcmp ule float %a, %b
  %x7 = zext i1 %c7 to i32
  %s7 = shl i32 %x7, 7
  %r7 = or i32 %r6, %s7
  %c8 = fcmp ugt float %a, %b
  %x8 = zext i1 %c8 to i32
  %s8 = shl i32 %x8, 8
  %r8 = or i32 %r7, %s8
  %c9 = fcmp uge float %a, %b
  %x9 = zext i1 %c9 to i32
  %s9 = shl i32 %x9, 9
  %r9 = or i32 %r8, %s9

  %i3  = add i32 %t, 512
  %z3  = zext i32 %i3 to i64
  %g   = getelementptr inbounds i32, ptr %p, i64 %z3
  store i32 %r9, ptr %g, align 4
  ret void
}
!0 = !{}

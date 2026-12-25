; F-28: the half of branch relaxation that keeps a branch short. A diamond
; whose arms both have side effects needs one unconditional branch in any
; linear order -- one arm must jump over the other -- and both arms are a few
; bytes, so it fits `bra.short`'s ±256 bytes. tools/check-relaxation.py
; asserts the object holds C_BRA. (reduce.cu served until the reconvergence
; layout, PF-73 (1b), left it with no unconditional branch at all.)
define void @k(i32 %x) {
entry:
  %rb = load i32, ptr addrspace(4) inttoptr (i64 131104 to ptr addrspace(4)), align 4, !invariant.load !0
  %e = zext i32 %rb to i64
  %w = shl nuw nsw i64 %e, 16
  %p = inttoptr i64 %w to ptr
  %c = icmp sgt i32 %x, 7
  br i1 %c, label %then, label %else
then:
  store volatile i32 %x, ptr %p, align 4
  br label %join
else:
  %q = getelementptr inbounds i32, ptr %p, i64 1
  store volatile i32 %x, ptr %q, align 4
  br label %join
join:
  %r = getelementptr inbounds i32, ptr %p, i64 2
  store volatile i32 0, ptr %r, align 4
  ret void
}
!0 = !{}

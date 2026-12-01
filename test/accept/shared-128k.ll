; WA-15 (6): exactly 128 KB (131072 bytes) of .shared, a CTA's most, is
; accepted; one word more is test/reject/shared-over-128k.ll's case.
@buf = internal addrspace(3) global [32768 x i32] undef, align 4

define void @k(i32 %i) {
  %p = getelementptr [32768 x i32], ptr addrspace(3) @buf, i32 0, i32 %i
  store i32 1, ptr addrspace(3) %p, align 4
  ret void
}

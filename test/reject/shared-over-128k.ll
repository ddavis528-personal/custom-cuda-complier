; expect: .shared past 128 KB
; WA-15 (6): RAU gives a CTA at most 128 KB (131072 bytes) of .shared, so a
; kernel needing more could never launch. The layout is one per module: @a
; (100000 bytes) sits at 0 and @b (40000) at 100000, so @k2, which names only
; @b, still needs 140000 bytes and is refused; @k1 needs 100000 and is not.
@a = internal addrspace(3) global [25000 x i32] undef, align 4
@b = internal addrspace(3) global [10000 x i32] undef, align 4

define void @k1(i32 %i) {
  %p = getelementptr [25000 x i32], ptr addrspace(3) @a, i32 0, i32 %i
  store i32 1, ptr addrspace(3) %p, align 4
  ret void
}

define void @k2(i32 %i) {
  %p = getelementptr [10000 x i32], ptr addrspace(3) @b, i32 0, i32 %i
  store i32 2, ptr addrspace(3) %p, align 4
  ret void
}

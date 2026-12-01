; .ccv_kinfo (WA-1, CP-85), per kernel: two kernels in one module, each
; reaching its own .shared objects and barriers, one of them only through a
; call. The layout is one per module, so @a sits at 0 (256 B), @b at 256
; (64 B) and @c at 384 (align 128, 4 B).
;   @ka names @a and calls @helper, which names @b and barrier 3: shared
;       ends at 320, rounded to 384; barriers 4.
;   @kb names only @c, and __syncthreads (barrier 0): shared ends at 388,
;       rounded to 512; barriers 1.
;   @kc names nothing and calls nothing: 0 and 0.
@a = internal addrspace(3) global [64 x float] undef, align 4
@b = internal addrspace(3) global [16 x float] undef, align 4
@c = internal addrspace(3) global i32 undef, align 128

define internal void @helper(i32 %i) noinline {
  %p = getelementptr [16 x float], ptr addrspace(3) @b, i32 0, i32 %i
  store float 2.0, ptr addrspace(3) %p, align 4
  call void @llvm.nvvm.barrier.sync(i32 3)
  ret void
}

define void @ka(i32 %i) {
  %p = getelementptr [64 x float], ptr addrspace(3) @a, i32 0, i32 %i
  store float 1.0, ptr addrspace(3) %p, align 4
  call void @helper(i32 %i)
  ret void
}

define void @kb() {
  store i32 7, ptr addrspace(3) @c, align 4
  call void @llvm.nvvm.barrier0()
  ret void
}

define void @kc() {
  ret void
}

declare void @llvm.nvvm.barrier.sync(i32)
declare void @llvm.nvvm.barrier0()

!nvvm.annotations = !{!0, !1, !2}
!0 = !{ptr @ka, !"kernel", i32 1}
!1 = !{ptr @kb, !"kernel", i32 1}
!2 = !{ptr @kc, !"kernel", i32 1}

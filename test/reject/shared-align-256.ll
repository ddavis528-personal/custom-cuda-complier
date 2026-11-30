; expect: .shared object aligned past 128 bytes
; __shared__ __align__(256) float buf[64]: .shared offsets are fixed at compile
; time from the CTA's allocation base, which RAU aligns to 128 bytes and no
; more (WA-4, CP-85), so a 256-byte alignment could not be honoured.
@buf = internal addrspace(3) global [64 x float] undef, align 256

define void @k() {
  %p = getelementptr [64 x float], ptr addrspace(3) @buf, i32 0, i32 3
  store float 1.0, ptr addrspace(3) %p, align 4
  ret void
}

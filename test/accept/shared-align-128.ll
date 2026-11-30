; __shared__ __align__(128) float buf[64]: 128 bytes is the granule RAU places
; a CTA's .shared allocation on (WA-4, CP-85), so it is honoured.
@buf = internal addrspace(3) global [64 x float] undef, align 128

define void @k() {
  %p = getelementptr [64 x float], ptr addrspace(3) @buf, i32 0, i32 3
  store float 1.0, ptr addrspace(3) %p, align 4
  ret void
}

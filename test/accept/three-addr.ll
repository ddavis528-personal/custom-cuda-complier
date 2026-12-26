; PF-73 (1): a two-address form whose tied source stays live, and a select
; whose false arm stays live, cost no copy (tools/check-three-addr.sh).
;
; Word t is a, word 256 + t is b; word 512 + t gets the result. Every value
; below is read again after the operation that would have tied it: s = a + b
; and m = a * b keep a; h = a << 3 keeps a; the select keeps both arms. With
; -ccv-opt-base each costs a `mov` and a compressed op; without it, one
; three-address op, and with -ccv-three-addr-sel `sel` for the select.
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

  %s   = fadd float %a, %b
  %m   = fmul float %a, %b
  %mx  = call float @llvm.maxnum.f32(float %a, float %s)
  %ai  = bitcast float %a to i32
  %h   = shl i32 %ai, 3
  %c   = fcmp olt float %s, %m
  %sel = select i1 %c, float %s, float %m
  %si  = bitcast float %sel to i32
  %mi  = bitcast float %m to i32
  %mxi = bitcast float %mx to i32
  %bi  = bitcast float %b to i32
  %x0  = xor i32 %si, %h
  %x1  = xor i32 %x0, %mi
  %x2  = xor i32 %x1, %ai
  %x3  = xor i32 %x2, %mxi
  %x4  = add i32 %x3, %bi
  %i3  = add i32 %t, 512
  %z3  = zext i32 %i3 to i64
  %pr  = getelementptr inbounds i32, ptr %p, i64 %z3
  store i32 %x4, ptr %pr, align 4
  ret void
}
declare float @llvm.maxnum.f32(float, float)
!0 = !{}

; F-SHARED (WA-6, CP-85): thread t stores t to buf[t], 64 words, so the
; kernel's .ccv_kinfo entry asks for 256 bytes. On 64 threads every store lies
; inside the allocation; on 96, warp 2's 32 lanes store at bytes 256 to 383,
; past it, and with ccv-sim -cta -shared-bytes 256 warp 2 raises F-SHARED,
; every lane, at 256, in its own record file (oracle.2.jsonl).
@buf = internal addrspace(3) global [64 x i32] undef, align 4

define void @bound() {
  %t = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %p = getelementptr [64 x i32], ptr addrspace(3) @buf, i32 0, i32 %t
  store i32 %t, ptr addrspace(3) %p, align 4
  ret void
}

declare i32 @llvm.nvvm.read.ptx.sreg.tid.x()

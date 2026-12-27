; PF-73 (5): short divergent arms in an innermost loop become selects, a
; private array's push and pop through its spare element
; (tools/check-if-convert.sh).
;
; Word t is lane t's seed a; word 192 + t gets its result; word 128 + t is
; written by the loop as below. Each of 24 steps takes n's low two bits:
; 3 pushes (stack[sp++] = n ^ i, while sp < 7), 0 pops (v = stack[--sp], while
; sp > 1), anything else rewrites the top (stack[sp - 1] = n ^ 85) and mixes
; n. The two branches that pick among those are divergent, with arms of a few
; instructions that store to the stack and load from it: the pass flattens
; them, the inner pair first, and no branch of theirs is left.
; Two more stay: a branch on i alone (uniform, so it costs one arm, not two)
; and a divergent arm that stores to global memory, which no spare element
; can absorb.
;
; Every arm's store must reach its element only when the arm is taken: the
; negative control, -ccv-if-convert-unguarded, hoists them without the spare
; element, and a top rewritten on a push or a pop changes what later pops read.
declare i32 @llvm.nvvm.read.ptx.sreg.tid.x()
define void @k() {
entry:
  %stk = alloca [8 x i32], align 4
  %t   = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %wb  = load i32, ptr addrspace(4) inttoptr (i64 131104 to ptr addrspace(4)), align 4, !invariant.load !0
  %e   = zext i32 %wb to i64
  %w   = shl nuw nsw i64 %e, 16
  %p   = inttoptr i64 %w to ptr
  %zt  = zext i32 %t to i64
  %pa  = getelementptr inbounds i32, ptr %p, i64 %zt
  %a   = load i32, ptr %pa, align 4
  store i32 %a, ptr %stk, align 4
  br label %loop

loop:
  %i   = phi i32 [ 0, %entry ], [ %i1, %latch ]
  %n   = phi i32 [ %a, %entry ], [ %n1, %latch ]
  %sp  = phi i32 [ 1, %entry ], [ %sp1, %latch ]
  %acc = phi i32 [ 0, %entry ], [ %acc2, %latch ]
  %bit = and i32 %n, 3
  %top = add nsw i32 %sp, -1
  %tx  = sext i32 %top to i64
  %isp = icmp eq i32 %bit, 3
  %room = icmp slt i32 %sp, 7
  %c1  = and i1 %isp, %room
  br i1 %c1, label %push, label %else

push:
  %pv  = xor i32 %n, %i
  %spx = sext i32 %sp to i64
  %pp  = getelementptr inbounds [8 x i32], ptr %stk, i64 0, i64 %spx
  store i32 %pv, ptr %pp, align 4
  %spp = add nsw i32 %sp, 1
  %vp  = mul i32 %n, 3
  br label %join

else:
  %isz = icmp eq i32 %bit, 0
  %deep = icmp sgt i32 %sp, 1
  %c2  = and i1 %isz, %deep
  br i1 %c2, label %pop, label %mid

pop:
  %qp  = getelementptr inbounds [8 x i32], ptr %stk, i64 0, i64 %tx
  %vq  = load i32, ptr %qp, align 4
  br label %join

mid:
  %tp  = getelementptr inbounds [8 x i32], ptr %stk, i64 0, i64 %tx
  %tv  = xor i32 %n, 85
  store i32 %tv, ptr %tp, align 4
  %vm  = add i32 %n, %bit
  br label %join

join:
  %v   = phi i32 [ %vp, %push ], [ %vq, %pop ], [ %vm, %mid ]
  %sp1 = phi i32 [ %spp, %push ], [ %top, %pop ], [ %sp, %mid ]
  %h   = mul i32 %v, -1640531535
  %hs  = lshr i32 %h, 13
  %n1  = xor i32 %h, %hs
  %acc1 = add i32 %acc, %v
  %ib  = and i32 %i, 4
  %uc  = icmp ne i32 %ib, 0
  br i1 %uc, label %uarm, label %ujoin

uarm:
  %acc1u = add i32 %acc1, 7
  br label %ujoin

ujoin:
  %acc2 = phi i32 [ %acc1u, %uarm ], [ %acc1, %join ]
  %gc  = icmp eq i32 %bit, 1
  br i1 %gc, label %garm, label %latch

garm:
  %go  = add i32 %t, 128
  %gx  = zext i32 %go to i64
  %gp  = getelementptr inbounds i32, ptr %p, i64 %gx
  store i32 %i, ptr %gp, align 4
  br label %latch

latch:
  %i1  = add nuw nsw i32 %i, 1
  %done = icmp eq i32 %i1, 24
  br i1 %done, label %exit, label %loop

exit:
  %r   = xor i32 %acc2, %sp1
  %ro  = add i32 %t, 192
  %rx  = zext i32 %ro to i64
  %rp  = getelementptr inbounds i32, ptr %p, i64 %rx
  store i32 %r, ptr %rp, align 4
  ret void
}
!0 = !{}

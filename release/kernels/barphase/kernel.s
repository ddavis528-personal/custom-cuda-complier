# barphase: test/barphase.s, by hand (the compiler emits no bar.wait.phase);
# ccv-as source. Load at ccv-sim's -code-base; entry at offset 0.
# SA-1 (CP-98, CP-100): bar.wait.phase on a counted barrier, by hand -- the
# compiler emits none. One CTA of two warps (ccv-sim -threads 64 -cta).
# Barrier 1 counts 24. Its three phases:
#   phase 0: warp 1 lanes 0-7, then warp 0 lanes 0-15 of one 32-lane arrive,
#   phase 1: the same arrive's lanes 16-31, then warp 0's group A (lanes 0-7),
#   phase 2: warp 0's group B (lanes 16-31), then warp 1 lanes 0-7,
# so one counted arrive is split across two phases and two diverged groups of
# one warp arrive in different phases. Warp 1 waits on barrier 1 without
# arriving, by parity: 1 (the first completion), then 0, then 1. Group B waits
# for parity 0 before it arrives again. Barrier 2 (64) orders warp 1's phase-0
# arrivals before warp 0's arrive; barrier 3 (40) holds group A until warp 1
# has passed its first wait. No wait can pass early or late under any issue
# order, so the results are exact:
#   0x60000 + 4l (out0) = 100 + l, every lane: x0, written before the arrive
#   0x70000 + 4l (out1) = 200 + l for l < 8, else 0: x1, group A's
#   0x80000 + 4l (out2) = 300 + l for l >= 16, else 0: x2, group B's
# The parity operand is a predicate's lane bit: P1 all ones (also the guard),
# P2 all zeros. Control: ccv-sim -ccv-test-bar-phase-invert, the parity
# compare inverted (the PTX try_wait.parity sense), deadlocks or reads early.
        BAR_INIT       1, 24
        BAR_INIT       2, 64
        BAR_INIT       3, 40
        SRD            R0, 0                 # thread in the CTA
        ANDI           R1, R0, 31            # lane
        SHRI           R2, R0, 5             # warp
        POR            P1, 5, 1              # P1 = !P1 | P1: all ones
        SETP_LT_NPI    P2, R9, R0, 0         # P2: all zeros
        SETP_EQ_NPI    P0, R9, R2, 1
        BRA_PRED       0, consumer
# ---- warp 0, the producer
        C_BAR_ARRIVE   2                     # after warp 1's phase-0 arrivals
        C_BAR_WAIT     2
        ADDI           R3, R1, 100
        MOVI           R10, 3
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # x0[l] = 100 + l
        C_BAR_ARRIVE   1                     # lanes 0-15 end phase 0, 16-31 open phase 1
        SETP_LT_NPI    P0, R9, R1, 16
        BRA_PRED       0, grpa               # lanes 0-15
# group B, lanes 16-31, at the lower PC: it reaches its wait first
        BAR_WAIT_PHASE 1, 1, 2               # parity 0: phase 1 complete
        ADDI           R3, R1, 300
        MOVI           R10, 5
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # x2[l] = 300 + l
        C_BAR_ARRIVE   1                     # into phase 2
        C_EXIT         0
grpa:   SETP_LT_NPI    P0, R9, R1, 8
        BRA_PRED       4, idle               # lanes 8-15 take no further part
        C_BAR_ARRIVE   3                     # group A, lanes 0-7: wait for warp 1's
        C_BAR_WAIT     3                     # first read
        ADDI           R3, R1, 200
        MOVI           R10, 4
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # x1[l] = 200 + l
        C_BAR_ARRIVE   1                     # ends phase 1
idle:   C_EXIT         0
# ---- warp 1, the consumer
consumer:
        SETP_LT_NPI    P0, R9, R1, 8
        BRA_PRED       4, c0
        C_BAR_ARRIVE   1                     # lanes 0-7, phase 0
c0:     C_BAR_ARRIVE   2
        C_BAR_WAIT     2
        BAR_WAIT_PHASE 1, 1, 1               # parity 1: phase 0 complete
        MOVI           R10, 3
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0
        MOVI           R11, 6
        ST_GLOBAL_IDX  R3, R11, R1, 1, 0     # out0 = x0
        C_BAR_ARRIVE   3                     # releases group A
        BAR_WAIT_PHASE 1, 1, 2               # parity 0: phase 1 complete
        MOVI           R10, 4
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0
        MOVI           R11, 7
        ST_GLOBAL_IDX  R3, R11, R1, 1, 0     # out1 = x1
        BRA_PRED       4, c4
        C_BAR_ARRIVE   1                     # lanes 0-7, phase 2
c4:     BAR_WAIT_PHASE 1, 1, 1               # parity 1: phase 2 complete
        MOVI           R10, 5
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0
        MOVI           R11, 8
        ST_GLOBAL_IDX  R3, R11, R1, 1, 0     # out2 = x2
        C_EXIT         0

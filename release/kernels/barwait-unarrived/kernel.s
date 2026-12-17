# barwait-unarrived: test/barwait-unarrived.s, by hand (the compiler emits no wait without its
# arrive); ccv-as source. Load at ccv-sim's -code-base; entry at offset 0.
# O-99 (SA-15 (b), DA 2026-12-17): a bar.wait #id from a lane that never
# arrived at that barrier since its CTA started passes at once. One warp of a
# two-warp CTA (ccv-sim -threads 64 -cta); nothing ever arrives at barrier 1,
# so before O-99 ccv-sim held every such wait until a completion that never
# comes. Each warp waits on barrier 1 without arriving, then writes
#   0x60000 + 4t = 100 + t, every thread t of the CTA,
# then both meet at barrier 2 (default rule) and wait on barrier 1 again,
# still never having arrived there, and write
#   0x60100 + 4t = 200 + t.
# Control: ccv-sim -ccv-test-wait-unarrived-blocks, the wait blocking as if
# the lane had arrived in phase 0, deadlocks before any write.
        SRD            R0, 0                 # thread in the CTA
        C_BAR_WAIT     1                     # never arrived: passes
        ADDI           R3, R0, 100
        MOVI           R10, 6
        ST_GLOBAL_IDX  R3, R10, R0, 1, 0     # 0x60000[t] = 100 + t
        C_BAR_ARRIVE   2
        C_BAR_WAIT     2
        C_BAR_WAIT     1                     # still never arrived: passes
        ADDI           R3, R0, 200
        MOVI           R10, 6
        ADDI           R4, R0, 64
        ST_GLOBAL_IDX  R3, R10, R4, 1, 0     # 0x60100[t] = 200 + t
        C_EXIT         0

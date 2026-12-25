# syu_initover: test/syu-initover.s, by hand (SA-23; TI-862 (3)); ccv-as source.
# Load at ccv-sim's -code-base; entry at offset 0.
# SA-23 (2), syu_initover (SYU tab rev 95; TI-862 (3) takes CP's hand .s):
# bar.init over arrived and parked lanes, O-74 with O-102. One CTA of two
# warps (ccv-sim -threads 64 -cta -barriers 5). Warp 1 arrives at barrier 2
# under count 0 (the default rule, which waits for warp 0 too) and parks on
# bar.wait 2. Warp 0, once barrier 3 says warp 1 has arrived, runs
# bar.init 2, 24: the 32 arrivals meet it, so the init completes phase 0 at
# once with all 32 (O-102: none carries) and releases every lane of warp 1,
# which writes out0. Barrier 4 (default rule) holds warp 0 until warp 1 has
# written and exited; warp 0 copies out0 to out1. Warp 0's own 32-lane arrive
# at count 24 then completes phase 1 with lanes 0-23 and carries 24-31 (O-74,
# arrivals after the init), and bar.init 2, 4 over those 8 completes phase 2
# with all 8 (O-102 again: under the old rule it would complete two phases).
#   0x60000 + 4l (out0) = 100 + l;  0x70000 + 4l (out1) = 100 + l
#   final epochs (-bar-epochs): barrier 0: 0, 1: 0, 2: 3, 3: 1, 4: 1
# Controls: ccv-sim -ccv-test-bar-init-carry (the first n complete, the rest
# carry) leaves warp 1's lanes 24-31 parked, and -ccv-test-bar-init-no-recheck
# (an init that does not re-check the arrivals made) leaves all 32: both hang
# (deadlock).
        SRD            R0, 0                 # thread in the CTA
        ANDI           R1, R0, 31            # lane
        SHRI           R2, R0, 5             # warp
        SETP_EQ_NPI    P0, R9, R2, 1
        BRA_PRED       0, parked
# ---- warp 0, the initiator
        C_BAR_ARRIVE   3                     # completes once warp 1, which arrives at
        C_BAR_WAIT     3                     # #3 after #2, has arrived at #2
        BAR_INIT       2, 24                 # 32 arrivals meet 24: phase 0 completes now, all 32
        C_BAR_ARRIVE   4                     # with every lane of warp 1
        C_BAR_WAIT     4
        MOVI           R10, 6
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0
        MOVI           R11, 7
        ST_GLOBAL_IDX  R3, R11, R1, 1, 0     # out1[l] = out0[l]
        C_BAR_ARRIVE   2                     # lanes 0-23 complete phase 1, 24-31 carry
        BAR_INIT       2, 4                  # 8 arrivals meet 4: phase 2 completes, all 8
        C_EXIT         0
# ---- warp 1, parked
parked: C_BAR_ARRIVE   2                     # 32 arrivals under count 0
        C_BAR_ARRIVE   3
        C_BAR_WAIT     2                     # warp 0 never arrives in phase 0
        ADDI           R3, R1, 100
        MOVI           R10, 6
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # out0[l] = 100 + l, released by the init
        C_BAR_ARRIVE   4
        C_EXIT         0

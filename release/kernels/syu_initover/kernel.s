# syu_initover: test/syu-initover.s, by hand (SA-23; TI-862 (3)); ccv-as source.
# Load at ccv-sim's -code-base; entry at offset 0.
# SA-23 (2), syu_initover (SYU tab rev 95; TI-862 (3) takes CP's hand .s):
# bar.init over arrived and parked lanes (O-74), the case CCVBarrierInit
# leaves beside its arrive. One CTA of two warps (ccv-sim -threads 64 -cta
# -barriers 5). Warp 1 arrives at barrier 2 under count 0 (the default rule,
# which waits for warp 0 too) and parks on bar.wait 2. Warp 0, once barrier 3
# says warp 1 has arrived, runs bar.init 2, 24: the 32 arrivals meet it, so
# the init completes phase 0 at once (init_completes) and releases warp 1's
# lanes 0-23 (init_over_parked); lanes 24-31 are carried into phase 1 and stay
# parked (init_carry). Barrier 4 (count 56) holds warp 0 until lanes 0-23 have
# been released and written. Warp 0's second bar.init 2, 40 is not met by the
# 8 carried arrivals; its own 32-lane arrive meets it and releases lanes
# 24-31, which read what warp 0 wrote before that arrive:
#   0x60000 + 4l (out0) = 100 + l for l < 24, else 400 + l (x + 100)
#   0x70000 + 4l (out1) = 100 + l for l < 24, else 0: warp 0's read of out0
#   final epochs (-bar-epochs): barrier 0: 0, 1: 0, 2: 2, 3: 1, 4: 1
# Control: ccv-sim -ccv-test-bar-init-no-recheck, an init that does not
# re-check the arrivals already made, hangs (deadlock).
        BAR_INIT       4, 56
        SRD            R0, 0                 # thread in the CTA
        ANDI           R1, R0, 31            # lane
        SHRI           R2, R0, 5             # warp
        SETP_EQ_NPI    P0, R9, R2, 1
        BRA_PRED       0, parked
# ---- warp 0, the initiator
        C_BAR_ARRIVE   3                     # completes once warp 1, which arrives at
        C_BAR_WAIT     3                     # #3 after #2, has arrived at #2
        BAR_INIT       2, 24                 # 32 arrivals meet 24: phase 0 completes now
        C_BAR_ARRIVE   4                     # with warp 1's released lanes 0-23
        C_BAR_WAIT     4
        MOVI           R10, 6
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0
        MOVI           R11, 7
        ST_GLOBAL_IDX  R3, R11, R1, 1, 0     # out1[l] = out0[l]: lanes 24-31 not yet written
        BAR_INIT       2, 40                 # 8 carried arrivals: not met
        ADDI           R3, R1, 300
        MOVI           R10, 8
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # x[l] = 300 + l, before the arrive
        C_BAR_ARRIVE   2                     # 8 + 32 = 40: phase 1 completes
        C_BAR_WAIT     2
        C_EXIT         0
# ---- warp 1, parked
parked: C_BAR_ARRIVE   2                     # 32 arrivals under count 0
        C_BAR_ARRIVE   3
        C_BAR_WAIT     2                     # warp 0 never arrives in phase 0
        SETP_LT_NPI    P0, R9, R1, 24
        BRA_PRED       4, late
        ADDI           R3, R1, 100
        MOVI           R10, 6
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # out0[l] = 100 + l, released by the init
        C_BAR_ARRIVE   4
        C_EXIT         0
late:   MOVI           R10, 8
        LD_GLOBAL_IDX  R3, R10, R1, 1, 0     # x[l]: released only by phase 1
        ADDI           R3, R3, 100
        MOVI           R10, 6
        ST_GLOBAL_IDX  R3, R10, R1, 1, 0     # out0[l] = 400 + l
        C_EXIT         0

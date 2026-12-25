# syu_barcount1: test/syu-barcount1.s, by hand (SA-23; TI-862 (3)); ccv-as source.
# Load at ccv-sim's -code-base; entry at offset 0.
# SA-23 (1), syu_barcount1 (SYU tab rev 95; TI-862 (3) takes CP's hand .s):
# bar.init n = 1 with 32 lanes in one arrive, AR 564's worst case for the
# 31-cycle hold. One CTA of four warps (ccv-sim -threads 128 -cta
# -barriers 3 -shared-bytes 512). Each warp, all 32 lanes, writes its .shared
# slot, arrives at barrier 1 (count 1) and waits, then reads the next warp's
# slot. Each lane's arrival completes a phase of its own, so one arrive is 32
# phases (k = 32) and barrier 1 ends at Epoch 128; the wait passes at once,
# so barrier 2 (default rule) is what orders the slots before the reads:
#   0x60000 + 4t (out) = 100 + (t + 32) % 128, every thread t
#   final epochs (-bar-epochs): barrier 0: 0, 1: 128, 2: 1
# Control: ccv-sim -ccv-test-bar-count-drop drops the lanes of an arrive past
# the nth, so barrier 1 ends at Epoch 4 and the barriers_end check fails.
        BAR_INIT       1, 1
        SRD            R0, 0                 # thread in the CTA
        ADDI           R3, R0, 100
        MOVI           R12, 0                # .shared base
        ST_SHARED_IDX  R3, R12, R0, 1, 0     # slot[t] = 100 + t
        C_BAR_ARRIVE   1                     # 32 lanes, n = 1: 32 phases
        C_BAR_WAIT     1                     # each lane's phase is already complete
        C_BAR_ARRIVE   2                     # every warp's slots written
        C_BAR_WAIT     2
        ADDI           R4, R0, 32
        ANDI           R4, R4, 127           # the next warp's thread, same lane
        LD_SHARED_IDX  R5, R12, R4, 1, 0
        MOVI           R10, 6
        ST_GLOBAL_IDX  R5, R10, R0, 1, 0     # out[t] = slot[(t + 32) % 128]
        C_EXIT         0

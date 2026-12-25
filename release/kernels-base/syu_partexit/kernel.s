# syu_partexit: test/syu-partexit.s, by hand (SA-23; TI-862 (3)); ccv-as source.
# Load at ccv-sim's -code-base; entry at offset 0.
# SA-23 (5), syu_partexit (SYU tab rev 95, OA 699 (a); TI-862 (3) takes CP's
# hand .s): a predicated partial exit at the default barrier with other warps
# parked. One CTA of two warps (ccv-sim -threads 64 -cta -barriers 2). In
# warp 0, lanes 0-15 take the exit (a branch on P0 to exit; C_EXIT has no
# guard of its own) while lanes 16-31 and warp 1 wait at barrier 0 under the
# default rule. Barrier 1 (count 64) holds lanes 0-15 until every other lane
# has arrived at barrier 0, so the exit is the last event and its coverage is
# what completes the phase (exit_partial, exit_completes):
#   0x60000 + 4t (out) = 0 for t < 16, else 100 + t % 16: x, written by the
#   exiting lanes before their arrive at barrier 1
#   final epochs (-bar-epochs): barrier 0: 1, 1: 1
# Control: ccv-sim -ccv-test-bar-no-exit (bar-no-exit), an exit that re-checks
# no barrier, deadlocks.
        BAR_INIT       1, 64
        SRD            R0, 0                 # thread in the CTA
        SETP_LT_NPI    P0, R9, R0, 16        # warp 0, lanes 0-15
        BRA_PRED       0, leave
        C_BAR_ARRIVE   0                     # default rule: waits for lanes 0-15
        C_BAR_ARRIVE   1                     # after this lane's arrive at #0
        C_BAR_WAIT     0                     # parked until lanes 0-15 exit
        ANDI           R4, R0, 15
        MOVI           R10, 3
        LD_GLOBAL_IDX  R3, R10, R4, 1, 0     # x[t % 16]
        MOVI           R11, 6
        ST_GLOBAL_IDX  R3, R11, R0, 1, 0     # out[t]
        C_EXIT         0
leave:  ADDI           R3, R0, 100
        MOVI           R10, 3
        ST_GLOBAL_IDX  R3, R10, R0, 1, 0     # x[t] = 100 + t
        C_BAR_ARRIVE   1
        C_BAR_WAIT     1                     # every other lane is at barrier 0
        C_EXIT         0                     # the exit completes barrier 0's phase

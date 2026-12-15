# O-97 (ISA v1.9 §5.12): nanowait, monitor, mwait and srd 4-7. The waits are
# hints, which a functional run treats as no-ops (§5.12 allows it), so the
# kernel runs straight through; srd 4-7 read time, which ccv-sim gives as 0
# (TI-802). Qualifier 4 is !P0, and P0 starts false, so every lane executes.
# monitor arms the line at (5 << 16) + 4 * lane 0's tid = 0x50000. Each lane
# stores 7 + %clock + %clock_hi + %globaltimer + %globaltimer_hi = 7 to word
# tid of window 5: peek 0x50000 and 0x5007c give 7 and 7.
        SRD           R1, 0
        MOVI          R2, 1000
        NANOWAIT      4, R2
        MOVI          R3, 5
        SHLI          R5, R1, 2
        MONITOR       4, R3, R5
        MWAIT         4, R2
        SRD           R6, 4
        SRD           R7, 5
        SRD           R8, 6
        SRD           R9, 7
        ADDI          R10, R6, 7
        ADD           R10, R10, R7, R10
        ADD           R10, R10, R8, R10
        ADD           R10, R10, R9, R10
        ST_GLOBAL_IDX R10, R3, R5, 0, 0
        C_EXIT        0

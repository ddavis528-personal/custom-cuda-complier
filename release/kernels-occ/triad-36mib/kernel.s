# triad-36mib: test/bench/triad.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R0, 2   # 0x0000
        LD_GLOBAL        R2, R0, 60   # 0x0004
        SRD              R1, 0   # 0x0008
        SRD              R3, 1   # 0x000a
        MAD_ACC          R1, R3, R2   # 0x000c
        C_ADDI           R3, 1   # 0x000e
        C_MUL_LO         R2, R3   # 0x0010
        LD_GLOBAL        R3, R0, 56   # 0x0012
        C_LD_GLOBAL      R4, R0   # 0x0016
        SETP_LE_NP       P0, R0, R2, R1   # 0x0018
        BRA_PRED         0, L004e   # 0x001c
L0020:  SHLI             R5, R1, 2   # 0x0020
        LD_GLOBAL        R6, R0, 44   # 0x0024
        C_ADD            R6, R5   # 0x0028
        LD_GLOBAL_SLOT   R6, 1, R6, 0, 0   # 0x002a
        LD_GLOBAL        R7, R0, 52   # 0x002e
        C_ADD            R7, R5   # 0x0032
        LD_GLOBAL_SLOT   R7, 2, R7, 0, 0   # 0x0034
        FFMA_ACC_F0      R6, R7, R3   # 0x0038
        LD_GLOBAL        R7, R0, 36   # 0x003a
        C_ADD            R5, R7   # 0x003e
        ST_GLOBAL_SLOT   R6, 0, R5, 0, 0   # 0x0040
        C_ADD            R1, R4   # 0x0044
        SETP_LT_NP       P0, R0, R1, R2   # 0x0046
        BRA_PRED         0, L0020   # 0x004a
L004e:  C_EXIT           0   # 0x004e

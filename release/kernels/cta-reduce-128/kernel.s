# cta-reduce-128: test/cuda/cta-reduce.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R0, 2   # 0x0000
        LD_GLOBAL        R2, R0, 36   # 0x0004
        SRD              R0, 0   # 0x0008
        SHLI             R1, R0, 2   # 0x000a
        ADD              R3, R2, R1, R0   # 0x000e
        MOVI             R2, 0   # 0x0012
        LD_GLOBAL_SLOT   R3, 0, R3, 0, 0   # 0x0016
        SETP_LT_U_NPI    P0, R0, R3, 2   # 0x001a
        BRA_PRED         0, L0044   # 0x001e
        MOVI             R4, 1   # 0x0022
L0026:  MULI             R5, R3, 3   # 0x0026
        C_ADDI           R5, 1   # 0x002a
        ANDI             R6, R3, 1   # 0x002c
        C_SHRI           R3, 1   # 0x0030
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0032
        MOV_P            R3, 0, R5, R0, R0   # 0x0036
        C_ADDI           R2, 1   # 0x003a
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x003c
        BRA_PRED         0, L0026   # 0x0040
L0044:  ST_SHARED        R2, R1, 0   # 0x0044
        MOVI             R2, 63   # 0x0048
        SETP_LT_NP       P0, R0, R2, R0   # 0x004c
        C_BAR_ARRIVE     0   # 0x0050
        C_BAR_WAIT       0   # 0x0052
        BRA_PRED         0, L006a   # 0x0054
        MOVI             R2, 256   # 0x0058
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x005c
        LD_SHARED        R3, R1, 0   # 0x0060
        C_ADD            R2, R3   # 0x0064
        ST_SHARED        R2, R1, 0   # 0x0066
L006a:  MOVI             R2, 31   # 0x006a
        SETP_LT_NP       P0, R0, R2, R0   # 0x006e
        C_BAR_ARRIVE     0   # 0x0072
        C_BAR_WAIT       0   # 0x0074
        BRA_PRED         0, L008c   # 0x0076
        MOVI             R2, 128   # 0x007a
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x007e
        LD_SHARED        R3, R1, 0   # 0x0082
        C_ADD            R2, R3   # 0x0086
        ST_SHARED        R2, R1, 0   # 0x0088
L008c:  MOVI             R2, 15   # 0x008c
        SETP_LT_NP       P0, R0, R2, R0   # 0x0090
        C_BAR_ARRIVE     0   # 0x0094
        C_BAR_WAIT       0   # 0x0096
        BRA_PRED         0, L00ae   # 0x0098
        MOVI             R2, 64   # 0x009c
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x00a0
        LD_SHARED        R3, R1, 0   # 0x00a4
        C_ADD            R2, R3   # 0x00a8
        ST_SHARED        R2, R1, 0   # 0x00aa
L00ae:  MOVI             R2, 7   # 0x00ae
        SETP_LT_NP       P0, R0, R2, R0   # 0x00b2
        C_BAR_ARRIVE     0   # 0x00b6
        C_BAR_WAIT       0   # 0x00b8
        BRA_PRED         0, L00d0   # 0x00ba
        MOVI             R2, 32   # 0x00be
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x00c2
        LD_SHARED        R3, R1, 0   # 0x00c6
        C_ADD            R2, R3   # 0x00ca
        ST_SHARED        R2, R1, 0   # 0x00cc
L00d0:  MOVI             R2, 3   # 0x00d0
        SETP_LT_NP       P0, R0, R2, R0   # 0x00d4
        C_BAR_ARRIVE     0   # 0x00d8
        C_BAR_WAIT       0   # 0x00da
        BRA_PRED         0, L00f2   # 0x00dc
        MOVI             R2, 16   # 0x00e0
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x00e4
        LD_SHARED        R3, R1, 0   # 0x00e8
        C_ADD            R2, R3   # 0x00ec
        ST_SHARED        R2, R1, 0   # 0x00ee
L00f2:  MOVI             R2, 1   # 0x00f2
        SETP_LT_NP       P0, R0, R2, R0   # 0x00f6
        C_BAR_ARRIVE     0   # 0x00fa
        C_BAR_WAIT       0   # 0x00fc
        BRA_PRED         0, L0114   # 0x00fe
        MOVI             R2, 8   # 0x0102
        LD_SHARED_IDX    R2, R2, R0, 1, 0   # 0x0106
        LD_SHARED        R3, R1, 0   # 0x010a
        C_ADD            R2, R3   # 0x010e
        ST_SHARED        R2, R1, 0   # 0x0110
L0114:  MOVI             R2, 0   # 0x0114
        SETP_LT_NP       P0, R0, R2, R0   # 0x0118
        C_BAR_ARRIVE     0   # 0x011c
        C_BAR_WAIT       0   # 0x011e
        BRA_PRED         0, L0136   # 0x0120
        MOVI             R3, 4   # 0x0124
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x0128
        LD_SHARED        R4, R1, 0   # 0x012c
        C_ADD            R3, R4   # 0x0130
        ST_SHARED        R3, R1, 0   # 0x0132
L0136:  C_BAR_ARRIVE     0   # 0x0136
        C_BAR_WAIT       0   # 0x0138
        MOVI             R3, 2   # 0x013a
        LD_GLOBAL        R3, R3, 44   # 0x013e
        C_ADD            R1, R3   # 0x0142
        LD_SHARED        R2, R2, 0   # 0x0144
        C_ADD            R0, R2   # 0x0148
        ST_GLOBAL_SLOT   R0, 1, R1, 0, 0   # 0x014a
        C_EXIT           0   # 0x014e

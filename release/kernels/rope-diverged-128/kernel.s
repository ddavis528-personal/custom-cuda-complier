# rope-diverged-128: test/cuda/fusion/rope.cu -Itest/cuda/fusion, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        PMOV_IMM         P3, 1   # 0x0000
        SRD              R0, 1   # 0x0006
        ST_LOCAL         R0, 28   # 0x0008
        SHLI             R0, R0, 2   # 0x000c
        MOVI             R6, 2   # 0x0010
        LD_GLOBAL_P      R1, 3, R6, 36   # 0x0014
        ADD_P            R3, 3, R1, R0, R0   # 0x0018
        SHFL_IDX         R3, 7, R3, 0   # 0x001c
        LD_GLOBAL_P      R0, 3, R6, 72   # 0x0020
        SHFL_IDX         R0, 7, R0, 0   # 0x0024
        ST_LOCAL         R0, 12   # 0x0028
        LD_GLOBAL_P      R0, 3, R6, 68   # 0x002c
        SHFL_IDX         R0, 7, R0, 0   # 0x0030
        ST_LOCAL         R0, 16   # 0x0034
        LD_GLOBAL_P      R2, 3, R6, 0   # 0x0038
        SHFL_IDX         R2, 7, R2, 0   # 0x003c
        LD_GLOBAL_SLOT   R4, 0, R3, 0, 0   # 0x0040
        LD_GLOBAL_P      R3, 3, R6, 76   # 0x0044
        SHFL_IDX         R3, 7, R3, 0   # 0x0048
        C_MUL_LO         R4, R3   # 0x004c
        C_SHRI           R3, 1   # 0x004e
        LD_GLOBAL_P      R0, 3, R6, 64   # 0x0050
        SHFL_IDX         R0, 7, R0, 0   # 0x0054
        ST_LOCAL         R0, 20   # 0x0058
        SETP_LT_NPI      P0, R0, R0, 1   # 0x005c
        BRA_PRED         0, L0112   # 0x0060
        LD_LOCAL         R0, 28   # 0x0064
        LD_LOCAL         R1, 20   # 0x0068
        MUL_LO           R10, R0, R1, R0   # 0x006c
        ADD_P            R8, 3, R3, R4, R0   # 0x0070
        SHFL_IDX         R8, 7, R8, 0   # 0x0074
        LD_LOCAL         R0, 12   # 0x0078
        MADLO_P          R9, 3, R10, R0, R3   # 0x007c
        SHFL_IDX         R9, 7, R9, 0   # 0x0080
        C_MUL_LO         R10, R0   # 0x0084
        MOVI             R11, 0   # 0x0086
        SRD              R0, 0   # 0x008a
        ST_LOCAL         R0, 24   # 0x008c
        C_BRA            L00a8   # 0x0090
L0092:  LD_LOCAL         R0, 12   # 0x0092
        C_ADD            R10, R0   # 0x0096
        C_ADD            R9, R0   # 0x0098
        C_ADDI           R11, 1   # 0x009a
        LD_LOCAL         R0, 20   # 0x009c
        SETP_EQ_NP       P0, R0, R11, R0   # 0x00a0
        BRA_PRED         0, L0112   # 0x00a4
L00a8:  LD_LOCAL         R0, 24   # 0x00a8
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x00ac
        C_MOV            R13, R0   # 0x00b0
        BRA_PRED         0, L0092   # 0x00b2
L00b6:  ADD              R14, R9, R13, R0   # 0x00b6
        C_SHLI           R14, 2   # 0x00ba
        ADD              R15, R10, R13, R0   # 0x00bc
        C_SHLI           R15, 2   # 0x00c0
        LD_GLOBAL        R5, R6, 44   # 0x00c2
        C_ADD            R15, R5   # 0x00c6
        C_ADD            R5, R14   # 0x00c8
        ADD              R14, R4, R13, R0   # 0x00ca
        C_SHLI           R14, 2   # 0x00ce
        LD_GLOBAL        R1, R6, 60   # 0x00d0
        C_ADD            R14, R1   # 0x00d4
        ADD              R7, R8, R13, R0   # 0x00d6
        C_SHLI           R7, 2   # 0x00da
        C_ADD            R1, R7   # 0x00dc
        LD_GLOBAL_SLOT   R1, 3, R1, 0, 0   # 0x00de
        LD_GLOBAL_SLOT   R7, 1, R5, 0, 0   # 0x00e2
        FMUL             R0, R1, R7, R0   # 0x00e6
        FNEG_F0          R0, R0, R0, R0   # 0x00ea
        LD_GLOBAL_SLOT   R14, 3, R14, 0, 0   # 0x00ee
        LD_GLOBAL_SLOT   R12, 1, R15, 0, 0   # 0x00f2
        FFMA_ACC_F0      R0, R14, R12   # 0x00f6
        ST_GLOBAL_SLOT   R0, 1, R15, 0, 0   # 0x00f8
        C_FMUL           R14, R7   # 0x00fc
        FFMA_F0          R0, R1, R12, R14   # 0x00fe
        ST_GLOBAL_SLOT   R0, 1, R5, 0, 0   # 0x0102
        C_ADD            R13, R2   # 0x0106
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x0108
        BRA_PRED         0, L00b6   # 0x010c
        C_BRA            L0092   # 0x0110
L0112:  LD_LOCAL         R0, 16   # 0x0112
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0116
        BRA_PRED         0, L01c6   # 0x011a
        LD_LOCAL         R0, 16   # 0x011e
        LD_LOCAL         R1, 28   # 0x0122
        MUL_LO           R7, R1, R0, R0   # 0x0126
        ADD              R5, R3, R4, R0   # 0x012a
        LD_LOCAL         R0, 12   # 0x012e
        MADLO            R6, R7, R0, R3   # 0x0132
        C_MUL_LO         R7, R0   # 0x0136
        MOVI             R8, 0   # 0x0138
        SRD              R0, 0   # 0x013c
        ST_LOCAL         R0, 20   # 0x013e
        MOVI             R10, 2   # 0x0142
        C_BRA            L015e   # 0x0146
L0148:  LD_LOCAL         R0, 12   # 0x0148
        C_ADD            R7, R0   # 0x014c
        C_ADD            R6, R0   # 0x014e
        C_ADDI           R8, 1   # 0x0150
        LD_LOCAL         R0, 16   # 0x0152
        SETP_EQ_NP       P0, R0, R8, R0   # 0x0156
        BRA_PRED         0, L01c6   # 0x015a
L015e:  LD_LOCAL         R11, 20   # 0x015e
        SETP_LE_U_NP     P0, R0, R3, R11   # 0x0162
        BRA_PRED         0, L0148   # 0x0166
L016a:  ADD              R0, R6, R11, R0   # 0x016a
        C_SHLI           R0, 2   # 0x016e
        ADD              R1, R7, R11, R0   # 0x0170
        C_SHLI           R1, 2   # 0x0174
        LD_GLOBAL        R12, R10, 52   # 0x0176
        C_ADD            R1, R12   # 0x017a
        C_ADD            R0, R12   # 0x017c
        ADD              R12, R4, R11, R0   # 0x017e
        C_SHLI           R12, 2   # 0x0182
        LD_GLOBAL        R13, R10, 60   # 0x0184
        C_ADD            R12, R13   # 0x0188
        ADD              R14, R5, R11, R0   # 0x018a
        C_SHLI           R14, 2   # 0x018e
        C_ADD            R13, R14   # 0x0190
        LD_GLOBAL_SLOT   R13, 3, R13, 0, 0   # 0x0192
        LD_GLOBAL_SLOT   R14, 2, R0, 0, 0   # 0x0196
        FMUL             R15, R13, R14, R0   # 0x019a
        FNEG_F0          R15, R15, R0, R0   # 0x019e
        LD_GLOBAL_SLOT   R12, 3, R12, 0, 0   # 0x01a2
        LD_GLOBAL_SLOT   R9, 2, R1, 0, 0   # 0x01a6
        FFMA_ACC_F0      R15, R12, R9   # 0x01aa
        ST_GLOBAL_SLOT   R15, 2, R1, 0, 0   # 0x01ac
        C_FMUL           R12, R14   # 0x01b0
        FFMA_F0          R1, R13, R9, R12   # 0x01b2
        ST_GLOBAL_SLOT   R1, 2, R0, 0, 0   # 0x01b6
        C_ADD            R11, R2   # 0x01ba
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x01bc
        BRA_PRED         0, L016a   # 0x01c0
        C_BRA            L0148   # 0x01c4
L01c6:  C_EXIT           0   # 0x01c6

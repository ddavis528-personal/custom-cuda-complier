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
        BRA_PRED         0, L010e   # 0x0060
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
L0090:  LD_LOCAL         R0, 24   # 0x0090
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x0094
        C_MOV            R13, R0   # 0x0098
        BRA_PRED         0, L00f8   # 0x009a
L009e:  ADD              R14, R9, R13, R0   # 0x009e
        C_SHLI           R14, 2   # 0x00a2
        ADD              R15, R10, R13, R0   # 0x00a4
        C_SHLI           R15, 2   # 0x00a8
        LD_GLOBAL        R5, R6, 44   # 0x00aa
        C_ADD            R15, R5   # 0x00ae
        C_ADD            R5, R14   # 0x00b0
        ADD              R14, R4, R13, R0   # 0x00b2
        C_SHLI           R14, 2   # 0x00b6
        LD_GLOBAL        R1, R6, 60   # 0x00b8
        C_ADD            R14, R1   # 0x00bc
        ADD              R7, R8, R13, R0   # 0x00be
        C_SHLI           R7, 2   # 0x00c2
        C_ADD            R1, R7   # 0x00c4
        LD_GLOBAL_SLOT   R1, 3, R1, 0, 0   # 0x00c6
        LD_GLOBAL_SLOT   R7, 1, R5, 0, 0   # 0x00ca
        FMUL             R0, R1, R7, R0   # 0x00ce
        FNEG_F0          R0, R0, R0, R0   # 0x00d2
        LD_GLOBAL_SLOT   R14, 3, R14, 0, 0   # 0x00d6
        LD_GLOBAL_SLOT   R12, 1, R15, 0, 0   # 0x00da
        FFMA_ACC_F0      R0, R14, R12   # 0x00de
        ST_GLOBAL_SLOT   R0, 1, R15, 0, 0   # 0x00e0
        C_FMUL           R14, R7   # 0x00e4
        FFMA_F0          R0, R1, R12, R14   # 0x00e6
        ST_GLOBAL_SLOT   R0, 1, R5, 0, 0   # 0x00ea
        C_ADD            R13, R2   # 0x00ee
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x00f0
        BRA_PRED         0, L009e   # 0x00f4
L00f8:  LD_LOCAL         R0, 12   # 0x00f8
        C_ADD            R10, R0   # 0x00fc
        C_ADD            R9, R0   # 0x00fe
        C_ADDI           R11, 1   # 0x0100
        LD_LOCAL         R0, 20   # 0x0102
        SETP_EQ_NP       P0, R0, R11, R0   # 0x0106
        BRA_PRED         4, L0090   # 0x010a
L010e:  LD_LOCAL         R0, 16   # 0x010e
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0112
        BRA_PRED         0, L01be   # 0x0116
        LD_LOCAL         R0, 16   # 0x011a
        LD_LOCAL         R1, 28   # 0x011e
        MUL_LO           R7, R1, R0, R0   # 0x0122
        ADD              R5, R3, R4, R0   # 0x0126
        LD_LOCAL         R0, 12   # 0x012a
        MADLO            R6, R7, R0, R3   # 0x012e
        C_MUL_LO         R7, R0   # 0x0132
        MOVI             R8, 0   # 0x0134
        SRD              R0, 0   # 0x0138
        ST_LOCAL         R0, 20   # 0x013a
        MOVI             R10, 2   # 0x013e
L0142:  LD_LOCAL         R11, 20   # 0x0142
        SETP_LE_U_NP     P0, R0, R3, R11   # 0x0146
        BRA_PRED         0, L01a8   # 0x014a
L014e:  ADD              R0, R6, R11, R0   # 0x014e
        C_SHLI           R0, 2   # 0x0152
        ADD              R1, R7, R11, R0   # 0x0154
        C_SHLI           R1, 2   # 0x0158
        LD_GLOBAL        R12, R10, 52   # 0x015a
        C_ADD            R1, R12   # 0x015e
        C_ADD            R0, R12   # 0x0160
        ADD              R12, R4, R11, R0   # 0x0162
        C_SHLI           R12, 2   # 0x0166
        LD_GLOBAL        R13, R10, 60   # 0x0168
        C_ADD            R12, R13   # 0x016c
        ADD              R14, R5, R11, R0   # 0x016e
        C_SHLI           R14, 2   # 0x0172
        C_ADD            R13, R14   # 0x0174
        LD_GLOBAL_SLOT   R13, 3, R13, 0, 0   # 0x0176
        LD_GLOBAL_SLOT   R14, 2, R0, 0, 0   # 0x017a
        FMUL             R15, R13, R14, R0   # 0x017e
        FNEG_F0          R15, R15, R0, R0   # 0x0182
        LD_GLOBAL_SLOT   R12, 3, R12, 0, 0   # 0x0186
        LD_GLOBAL_SLOT   R9, 2, R1, 0, 0   # 0x018a
        FFMA_ACC_F0      R15, R12, R9   # 0x018e
        ST_GLOBAL_SLOT   R15, 2, R1, 0, 0   # 0x0190
        C_FMUL           R12, R14   # 0x0194
        FFMA_F0          R1, R13, R9, R12   # 0x0196
        ST_GLOBAL_SLOT   R1, 2, R0, 0, 0   # 0x019a
        C_ADD            R11, R2   # 0x019e
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x01a0
        BRA_PRED         0, L014e   # 0x01a4
L01a8:  LD_LOCAL         R0, 12   # 0x01a8
        C_ADD            R7, R0   # 0x01ac
        C_ADD            R6, R0   # 0x01ae
        C_ADDI           R8, 1   # 0x01b0
        LD_LOCAL         R0, 16   # 0x01b2
        SETP_EQ_NP       P0, R0, R8, R0   # 0x01b6
        BRA_PRED         4, L0142   # 0x01ba
L01be:  C_EXIT           0   # 0x01be

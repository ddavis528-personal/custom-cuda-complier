# gemv-k2048: test/cuda/gemv.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R0, 2   # 0x0000
        C_LD_GLOBAL      R1, R0   # 0x0004
        SRD              R2, 0   # 0x0006
        SRD              R3, 1   # 0x0008
        MADLO            R1, R3, R1, R2   # 0x000a
        LD_GLOBAL        R3, R0, 56   # 0x000e
        SETP_LT_NPI      P0, R0, R3, 1   # 0x0012
        BRA_PRED         0, L022e   # 0x0016
        MUL_LO           R4, R1, R3, R0   # 0x001a
        MOVI             R5, 0   # 0x001e
        MOVI             R6, 0   # 0x0022
        SHLI             R7, R2, 2   # 0x0026
        MOVI             R8, 31   # 0x002a
        MOVI             R10, 0   # 0x002e
L0032:  SETP_LT_U_NP     P0, R0, R8, R2   # 0x0032
        BRA_PRED         0, L004e   # 0x0036
        ADD              R9, R2, R6, R0   # 0x003a
        C_SHLI           R9, 2   # 0x003e
        LD_GLOBAL        R11, R0, 52   # 0x0040
        C_ADD            R9, R11   # 0x0044
        LD_GLOBAL_SLOT   R9, 2, R9, 0, 0   # 0x0046
        ST_SHARED        R9, R7, 0   # 0x004a
L004e:  ADD              R9, R4, R6, R0   # 0x004e
        C_SHLI           R9, 2   # 0x0052
        C_BAR_ARRIVE     0   # 0x0054
        C_BAR_WAIT       0   # 0x0056
        LD_GLOBAL        R11, R0, 44   # 0x0058
        C_ADD            R9, R11   # 0x005c
        LD_GLOBAL_SLOT   R11, 1, R9, 0, 0   # 0x005e
        LD_SHARED        R12, R5, 0   # 0x0062
        FFMA_ACC_F0      R10, R11, R12   # 0x0066
        ADDI             R11, R9, 4   # 0x0068
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x006c
        LD_SHARED        R12, R5, 4   # 0x0070
        FFMA_ACC_F0      R10, R11, R12   # 0x0074
        ADDI             R11, R9, 8   # 0x0076
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x007a
        LD_SHARED        R12, R5, 8   # 0x007e
        FFMA_ACC_F0      R10, R11, R12   # 0x0082
        ADDI             R11, R9, 12   # 0x0084
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0088
        LD_SHARED        R12, R5, 12   # 0x008c
        FFMA_ACC_F0      R10, R11, R12   # 0x0090
        ADDI             R11, R9, 16   # 0x0092
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0096
        LD_SHARED        R12, R5, 16   # 0x009a
        FFMA_ACC_F0      R10, R11, R12   # 0x009e
        ADDI             R11, R9, 20   # 0x00a0
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00a4
        LD_SHARED        R12, R5, 20   # 0x00a8
        FFMA_ACC_F0      R10, R11, R12   # 0x00ac
        ADDI             R11, R9, 24   # 0x00ae
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00b2
        LD_SHARED        R12, R5, 24   # 0x00b6
        FFMA_ACC_F0      R10, R11, R12   # 0x00ba
        ADDI             R11, R9, 28   # 0x00bc
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00c0
        LD_SHARED        R12, R5, 28   # 0x00c4
        FFMA_ACC_F0      R10, R11, R12   # 0x00c8
        ADDI             R11, R9, 32   # 0x00ca
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00ce
        LD_SHARED        R12, R5, 32   # 0x00d2
        FFMA_ACC_F0      R10, R11, R12   # 0x00d6
        ADDI             R11, R9, 36   # 0x00d8
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00dc
        LD_SHARED        R12, R5, 36   # 0x00e0
        FFMA_ACC_F0      R10, R11, R12   # 0x00e4
        ADDI             R11, R9, 40   # 0x00e6
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00ea
        LD_SHARED        R12, R5, 40   # 0x00ee
        FFMA_ACC_F0      R10, R11, R12   # 0x00f2
        ADDI             R11, R9, 44   # 0x00f4
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x00f8
        LD_SHARED        R12, R5, 44   # 0x00fc
        FFMA_ACC_F0      R10, R11, R12   # 0x0100
        ADDI             R11, R9, 48   # 0x0102
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0106
        LD_SHARED        R12, R5, 48   # 0x010a
        FFMA_ACC_F0      R10, R11, R12   # 0x010e
        ADDI             R11, R9, 52   # 0x0110
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0114
        LD_SHARED        R12, R5, 52   # 0x0118
        FFMA_ACC_F0      R10, R11, R12   # 0x011c
        ADDI             R11, R9, 56   # 0x011e
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0122
        LD_SHARED        R12, R5, 56   # 0x0126
        FFMA_ACC_F0      R10, R11, R12   # 0x012a
        ADDI             R11, R9, 60   # 0x012c
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0130
        LD_SHARED        R12, R5, 60   # 0x0134
        FFMA_ACC_F0      R10, R11, R12   # 0x0138
        ADDI             R11, R9, 64   # 0x013a
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x013e
        LD_SHARED        R12, R5, 64   # 0x0142
        FFMA_ACC_F0      R10, R11, R12   # 0x0146
        ADDI             R11, R9, 68   # 0x0148
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x014c
        LD_SHARED        R12, R5, 68   # 0x0150
        FFMA_ACC_F0      R10, R11, R12   # 0x0154
        ADDI             R11, R9, 72   # 0x0156
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x015a
        LD_SHARED        R12, R5, 72   # 0x015e
        FFMA_ACC_F0      R10, R11, R12   # 0x0162
        ADDI             R11, R9, 76   # 0x0164
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0168
        LD_SHARED        R12, R5, 76   # 0x016c
        FFMA_ACC_F0      R10, R11, R12   # 0x0170
        ADDI             R11, R9, 80   # 0x0172
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0176
        LD_SHARED        R12, R5, 80   # 0x017a
        FFMA_ACC_F0      R10, R11, R12   # 0x017e
        ADDI             R11, R9, 84   # 0x0180
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0184
        LD_SHARED        R12, R5, 84   # 0x0188
        FFMA_ACC_F0      R10, R11, R12   # 0x018c
        ADDI             R11, R9, 88   # 0x018e
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0192
        LD_SHARED        R12, R5, 88   # 0x0196
        FFMA_ACC_F0      R10, R11, R12   # 0x019a
        ADDI             R11, R9, 92   # 0x019c
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01a0
        LD_SHARED        R12, R5, 92   # 0x01a4
        FFMA_ACC_F0      R10, R11, R12   # 0x01a8
        ADDI             R11, R9, 96   # 0x01aa
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01ae
        LD_SHARED        R12, R5, 96   # 0x01b2
        FFMA_ACC_F0      R10, R11, R12   # 0x01b6
        ADDI             R11, R9, 100   # 0x01b8
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01bc
        LD_SHARED        R12, R5, 100   # 0x01c0
        FFMA_ACC_F0      R10, R11, R12   # 0x01c4
        ADDI             R11, R9, 104   # 0x01c6
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01ca
        LD_SHARED        R12, R5, 104   # 0x01ce
        FFMA_ACC_F0      R10, R11, R12   # 0x01d2
        ADDI             R11, R9, 108   # 0x01d4
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01d8
        LD_SHARED        R12, R5, 108   # 0x01dc
        FFMA_ACC_F0      R10, R11, R12   # 0x01e0
        ADDI             R11, R9, 112   # 0x01e2
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01e6
        LD_SHARED        R12, R5, 112   # 0x01ea
        FFMA_ACC_F0      R10, R11, R12   # 0x01ee
        ADDI             R11, R9, 116   # 0x01f0
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x01f4
        LD_SHARED        R12, R5, 116   # 0x01f8
        FFMA_ACC_F0      R10, R11, R12   # 0x01fc
        ADDI             R11, R9, 120   # 0x01fe
        LD_GLOBAL_SLOT   R11, 1, R11, 0, 0   # 0x0202
        LD_SHARED        R12, R5, 120   # 0x0206
        FFMA_ACC_F0      R10, R11, R12   # 0x020a
        ADDI             R9, R9, 124   # 0x020c
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0210
        LD_SHARED        R11, R5, 124   # 0x0214
        FFMA_ACC_F0      R10, R9, R11   # 0x0218
        ADDI             R6, R6, 32   # 0x021a
        SETP_LT_NP       P0, R0, R6, R3   # 0x021e
        C_BAR_ARRIVE     0   # 0x0222
        C_BAR_WAIT       0   # 0x0224
        BRA_PRED         4, L0232   # 0x0226
        BRA              L0032   # 0x022a
L022e:  MOVI             R10, 0   # 0x022e
L0232:  C_SHLI           R1, 2   # 0x0232
        LD_GLOBAL        R0, R0, 36   # 0x0234
        C_ADD            R0, R1   # 0x0238
        ST_GLOBAL_SLOT   R10, 0, R0, 0, 0   # 0x023a
        C_EXIT           0   # 0x023e

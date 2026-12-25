# gemv-k2048: test/cuda/gemv.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R0, 2   # 0x0000
        C_LD_GLOBAL      R1, R0   # 0x0004
        SRD              R2, 0   # 0x0006
        SRD              R3, 1   # 0x0008
        MADLO            R4, R3, R1, R2   # 0x000a
        LD_GLOBAL        R3, R0, 56   # 0x000e
        SETP_LT_NPI      P0, R0, R3, 1   # 0x0012
        ST_LOCAL         R4, 16   # 0x0016
        BRA_PRED         0, L02b8   # 0x001a
        C_MUL_LO         R4, R3   # 0x001e
        MOVI             R6, 0   # 0x0020
        SHLI             R1, R2, 2   # 0x0024
        ST_LOCAL         R1, 12   # 0x0028
        MOVI             R12, 100   # 0x002c
        MOVI             R13, 104   # 0x0030
        MOVI             R7, 108   # 0x0034
        MOVI             R14, 112   # 0x0038
        MOVI             R15, 116   # 0x003c
        MOVI             R1, 120   # 0x0040
        MOVI             R5, 124   # 0x0044
        MOVI             R9, 0   # 0x0048
        BRA              L0290   # 0x004c
L0050:  ADD              R8, R4, R6, R0   # 0x0050
        C_SHLI           R8, 2   # 0x0054
        C_BAR_ARRIVE     0   # 0x0056
        C_BAR_WAIT       0   # 0x0058
        LD_GLOBAL        R10, R0, 44   # 0x005a
        C_ADD            R8, R10   # 0x005e
        MOVI             R10, 0   # 0x0060
        LD_SHARED        R10, R10, 0   # 0x0064
        LD_GLOBAL_SLOT   R11, 1, R8, 0, 0   # 0x0068
        FFMA_ACC_F0      R9, R11, R10   # 0x006c
        ADDI             R10, R8, 4   # 0x006e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0072
        MOVI             R11, 4   # 0x0076
        LD_SHARED        R11, R11, 0   # 0x007a
        FFMA_ACC_F0      R9, R10, R11   # 0x007e
        ADDI             R10, R8, 8   # 0x0080
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0084
        MOVI             R11, 8   # 0x0088
        LD_SHARED        R11, R11, 0   # 0x008c
        FFMA_ACC_F0      R9, R10, R11   # 0x0090
        ADDI             R10, R8, 12   # 0x0092
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0096
        MOVI             R11, 12   # 0x009a
        LD_SHARED        R11, R11, 0   # 0x009e
        FFMA_ACC_F0      R9, R10, R11   # 0x00a2
        ADDI             R10, R8, 16   # 0x00a4
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00a8
        MOVI             R11, 16   # 0x00ac
        LD_SHARED        R11, R11, 0   # 0x00b0
        FFMA_ACC_F0      R9, R10, R11   # 0x00b4
        ADDI             R10, R8, 20   # 0x00b6
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00ba
        MOVI             R11, 20   # 0x00be
        LD_SHARED        R11, R11, 0   # 0x00c2
        FFMA_ACC_F0      R9, R10, R11   # 0x00c6
        ADDI             R10, R8, 24   # 0x00c8
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00cc
        MOVI             R11, 24   # 0x00d0
        LD_SHARED        R11, R11, 0   # 0x00d4
        FFMA_ACC_F0      R9, R10, R11   # 0x00d8
        ADDI             R10, R8, 28   # 0x00da
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00de
        MOVI             R11, 28   # 0x00e2
        LD_SHARED        R11, R11, 0   # 0x00e6
        FFMA_ACC_F0      R9, R10, R11   # 0x00ea
        ADDI             R10, R8, 32   # 0x00ec
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00f0
        MOVI             R11, 32   # 0x00f4
        LD_SHARED        R11, R11, 0   # 0x00f8
        FFMA_ACC_F0      R9, R10, R11   # 0x00fc
        ADDI             R10, R8, 36   # 0x00fe
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0102
        MOVI             R11, 36   # 0x0106
        LD_SHARED        R11, R11, 0   # 0x010a
        FFMA_ACC_F0      R9, R10, R11   # 0x010e
        ADDI             R10, R8, 40   # 0x0110
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0114
        MOVI             R11, 40   # 0x0118
        LD_SHARED        R11, R11, 0   # 0x011c
        FFMA_ACC_F0      R9, R10, R11   # 0x0120
        ADDI             R10, R8, 44   # 0x0122
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0126
        MOVI             R11, 44   # 0x012a
        LD_SHARED        R11, R11, 0   # 0x012e
        FFMA_ACC_F0      R9, R10, R11   # 0x0132
        ADDI             R10, R8, 48   # 0x0134
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0138
        MOVI             R11, 48   # 0x013c
        LD_SHARED        R11, R11, 0   # 0x0140
        FFMA_ACC_F0      R9, R10, R11   # 0x0144
        ADDI             R10, R8, 52   # 0x0146
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x014a
        MOVI             R11, 52   # 0x014e
        LD_SHARED        R11, R11, 0   # 0x0152
        FFMA_ACC_F0      R9, R10, R11   # 0x0156
        ADDI             R10, R8, 56   # 0x0158
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x015c
        MOVI             R11, 56   # 0x0160
        LD_SHARED        R11, R11, 0   # 0x0164
        FFMA_ACC_F0      R9, R10, R11   # 0x0168
        ADDI             R10, R8, 60   # 0x016a
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x016e
        MOVI             R11, 60   # 0x0172
        LD_SHARED        R11, R11, 0   # 0x0176
        FFMA_ACC_F0      R9, R10, R11   # 0x017a
        ADDI             R10, R8, 64   # 0x017c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0180
        MOVI             R11, 64   # 0x0184
        LD_SHARED        R11, R11, 0   # 0x0188
        FFMA_ACC_F0      R9, R10, R11   # 0x018c
        ADDI             R10, R8, 68   # 0x018e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0192
        MOVI             R11, 68   # 0x0196
        LD_SHARED        R11, R11, 0   # 0x019a
        FFMA_ACC_F0      R9, R10, R11   # 0x019e
        ADDI             R10, R8, 72   # 0x01a0
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01a4
        MOVI             R11, 72   # 0x01a8
        LD_SHARED        R11, R11, 0   # 0x01ac
        FFMA_ACC_F0      R9, R10, R11   # 0x01b0
        ADDI             R10, R8, 76   # 0x01b2
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01b6
        MOVI             R11, 76   # 0x01ba
        LD_SHARED        R11, R11, 0   # 0x01be
        FFMA_ACC_F0      R9, R10, R11   # 0x01c2
        ADDI             R10, R8, 80   # 0x01c4
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01c8
        MOVI             R11, 80   # 0x01cc
        LD_SHARED        R11, R11, 0   # 0x01d0
        FFMA_ACC_F0      R9, R10, R11   # 0x01d4
        ADDI             R10, R8, 84   # 0x01d6
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01da
        MOVI             R11, 84   # 0x01de
        LD_SHARED        R11, R11, 0   # 0x01e2
        FFMA_ACC_F0      R9, R10, R11   # 0x01e6
        ADDI             R10, R8, 88   # 0x01e8
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01ec
        MOVI             R11, 88   # 0x01f0
        LD_SHARED        R11, R11, 0   # 0x01f4
        FFMA_ACC_F0      R9, R10, R11   # 0x01f8
        ADDI             R10, R8, 92   # 0x01fa
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01fe
        MOVI             R11, 92   # 0x0202
        LD_SHARED        R11, R11, 0   # 0x0206
        FFMA_ACC_F0      R9, R10, R11   # 0x020a
        ADDI             R10, R8, 96   # 0x020c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0210
        MOVI             R11, 96   # 0x0214
        LD_SHARED        R11, R11, 0   # 0x0218
        FFMA_ACC_F0      R9, R10, R11   # 0x021c
        ADDI             R10, R8, 100   # 0x021e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0222
        LD_SHARED        R11, R12, 0   # 0x0226
        FFMA_ACC_F0      R9, R10, R11   # 0x022a
        ADDI             R10, R8, 104   # 0x022c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0230
        LD_SHARED        R11, R13, 0   # 0x0234
        FFMA_ACC_F0      R9, R10, R11   # 0x0238
        ADDI             R10, R8, 108   # 0x023a
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x023e
        LD_SHARED        R11, R7, 0   # 0x0242
        FFMA_ACC_F0      R9, R10, R11   # 0x0246
        ADDI             R10, R8, 112   # 0x0248
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x024c
        LD_SHARED        R11, R14, 0   # 0x0250
        FFMA_ACC_F0      R9, R10, R11   # 0x0254
        ADDI             R10, R8, 116   # 0x0256
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x025a
        LD_SHARED        R11, R15, 0   # 0x025e
        FFMA_ACC_F0      R9, R10, R11   # 0x0262
        ADDI             R10, R8, 120   # 0x0264
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0268
        LD_SHARED        R11, R1, 0   # 0x026c
        FFMA_ACC_F0      R9, R10, R11   # 0x0270
        ADDI             R8, R8, 124   # 0x0272
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x0276
        LD_SHARED        R10, R5, 0   # 0x027a
        FFMA_ACC_F0      R9, R8, R10   # 0x027e
        ADDI             R6, R6, 32   # 0x0280
        SETP_LT_NP       P0, R0, R6, R3   # 0x0284
        C_BAR_ARRIVE     0   # 0x0288
        C_BAR_WAIT       0   # 0x028a
        BRA_PRED         4, L02bc   # 0x028c
L0290:  MOVI             R8, 31   # 0x0290
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x0294
        BRA_PRED         0, L0050   # 0x0298
        ADD              R8, R2, R6, R0   # 0x029c
        C_SHLI           R8, 2   # 0x02a0
        LD_GLOBAL        R10, R0, 52   # 0x02a2
        C_ADD            R8, R10   # 0x02a6
        LD_GLOBAL_SLOT   R8, 2, R8, 0, 0   # 0x02a8
        LD_LOCAL         R10, 12   # 0x02ac
        ST_SHARED        R8, R10, 0   # 0x02b0
        BRA              L0050   # 0x02b4
L02b8:  MOVI             R9, 0   # 0x02b8
L02bc:  LD_LOCAL         R1, 16   # 0x02bc
        C_SHLI           R1, 2   # 0x02c0
        LD_GLOBAL        R0, R0, 36   # 0x02c2
        C_ADD            R0, R1   # 0x02c6
        ST_GLOBAL_SLOT   R9, 0, R0, 0, 0   # 0x02c8
        C_EXIT           0   # 0x02cc

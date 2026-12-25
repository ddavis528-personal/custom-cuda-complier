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
        BRA_PRED         0, L02b4   # 0x001a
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
L004c:  MOVI             R8, 31   # 0x004c
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x0050
        BRA_PRED         0, L0070   # 0x0054
        ADD              R8, R2, R6, R0   # 0x0058
        C_SHLI           R8, 2   # 0x005c
        LD_GLOBAL        R10, R0, 52   # 0x005e
        C_ADD            R8, R10   # 0x0062
        LD_GLOBAL_SLOT   R8, 2, R8, 0, 0   # 0x0064
        LD_LOCAL         R10, 12   # 0x0068
        ST_SHARED        R8, R10, 0   # 0x006c
L0070:  ADD              R8, R4, R6, R0   # 0x0070
        C_SHLI           R8, 2   # 0x0074
        C_BAR_ARRIVE     0   # 0x0076
        C_BAR_WAIT       0   # 0x0078
        LD_GLOBAL        R10, R0, 44   # 0x007a
        C_ADD            R8, R10   # 0x007e
        MOVI             R10, 0   # 0x0080
        LD_SHARED        R10, R10, 0   # 0x0084
        LD_GLOBAL_SLOT   R11, 1, R8, 0, 0   # 0x0088
        FFMA_ACC_F0      R9, R11, R10   # 0x008c
        ADDI             R10, R8, 4   # 0x008e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0092
        MOVI             R11, 4   # 0x0096
        LD_SHARED        R11, R11, 0   # 0x009a
        FFMA_ACC_F0      R9, R10, R11   # 0x009e
        ADDI             R10, R8, 8   # 0x00a0
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00a4
        MOVI             R11, 8   # 0x00a8
        LD_SHARED        R11, R11, 0   # 0x00ac
        FFMA_ACC_F0      R9, R10, R11   # 0x00b0
        ADDI             R10, R8, 12   # 0x00b2
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00b6
        MOVI             R11, 12   # 0x00ba
        LD_SHARED        R11, R11, 0   # 0x00be
        FFMA_ACC_F0      R9, R10, R11   # 0x00c2
        ADDI             R10, R8, 16   # 0x00c4
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00c8
        MOVI             R11, 16   # 0x00cc
        LD_SHARED        R11, R11, 0   # 0x00d0
        FFMA_ACC_F0      R9, R10, R11   # 0x00d4
        ADDI             R10, R8, 20   # 0x00d6
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00da
        MOVI             R11, 20   # 0x00de
        LD_SHARED        R11, R11, 0   # 0x00e2
        FFMA_ACC_F0      R9, R10, R11   # 0x00e6
        ADDI             R10, R8, 24   # 0x00e8
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00ec
        MOVI             R11, 24   # 0x00f0
        LD_SHARED        R11, R11, 0   # 0x00f4
        FFMA_ACC_F0      R9, R10, R11   # 0x00f8
        ADDI             R10, R8, 28   # 0x00fa
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x00fe
        MOVI             R11, 28   # 0x0102
        LD_SHARED        R11, R11, 0   # 0x0106
        FFMA_ACC_F0      R9, R10, R11   # 0x010a
        ADDI             R10, R8, 32   # 0x010c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0110
        MOVI             R11, 32   # 0x0114
        LD_SHARED        R11, R11, 0   # 0x0118
        FFMA_ACC_F0      R9, R10, R11   # 0x011c
        ADDI             R10, R8, 36   # 0x011e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0122
        MOVI             R11, 36   # 0x0126
        LD_SHARED        R11, R11, 0   # 0x012a
        FFMA_ACC_F0      R9, R10, R11   # 0x012e
        ADDI             R10, R8, 40   # 0x0130
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0134
        MOVI             R11, 40   # 0x0138
        LD_SHARED        R11, R11, 0   # 0x013c
        FFMA_ACC_F0      R9, R10, R11   # 0x0140
        ADDI             R10, R8, 44   # 0x0142
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0146
        MOVI             R11, 44   # 0x014a
        LD_SHARED        R11, R11, 0   # 0x014e
        FFMA_ACC_F0      R9, R10, R11   # 0x0152
        ADDI             R10, R8, 48   # 0x0154
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0158
        MOVI             R11, 48   # 0x015c
        LD_SHARED        R11, R11, 0   # 0x0160
        FFMA_ACC_F0      R9, R10, R11   # 0x0164
        ADDI             R10, R8, 52   # 0x0166
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x016a
        MOVI             R11, 52   # 0x016e
        LD_SHARED        R11, R11, 0   # 0x0172
        FFMA_ACC_F0      R9, R10, R11   # 0x0176
        ADDI             R10, R8, 56   # 0x0178
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x017c
        MOVI             R11, 56   # 0x0180
        LD_SHARED        R11, R11, 0   # 0x0184
        FFMA_ACC_F0      R9, R10, R11   # 0x0188
        ADDI             R10, R8, 60   # 0x018a
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x018e
        MOVI             R11, 60   # 0x0192
        LD_SHARED        R11, R11, 0   # 0x0196
        FFMA_ACC_F0      R9, R10, R11   # 0x019a
        ADDI             R10, R8, 64   # 0x019c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01a0
        MOVI             R11, 64   # 0x01a4
        LD_SHARED        R11, R11, 0   # 0x01a8
        FFMA_ACC_F0      R9, R10, R11   # 0x01ac
        ADDI             R10, R8, 68   # 0x01ae
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01b2
        MOVI             R11, 68   # 0x01b6
        LD_SHARED        R11, R11, 0   # 0x01ba
        FFMA_ACC_F0      R9, R10, R11   # 0x01be
        ADDI             R10, R8, 72   # 0x01c0
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01c4
        MOVI             R11, 72   # 0x01c8
        LD_SHARED        R11, R11, 0   # 0x01cc
        FFMA_ACC_F0      R9, R10, R11   # 0x01d0
        ADDI             R10, R8, 76   # 0x01d2
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01d6
        MOVI             R11, 76   # 0x01da
        LD_SHARED        R11, R11, 0   # 0x01de
        FFMA_ACC_F0      R9, R10, R11   # 0x01e2
        ADDI             R10, R8, 80   # 0x01e4
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01e8
        MOVI             R11, 80   # 0x01ec
        LD_SHARED        R11, R11, 0   # 0x01f0
        FFMA_ACC_F0      R9, R10, R11   # 0x01f4
        ADDI             R10, R8, 84   # 0x01f6
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x01fa
        MOVI             R11, 84   # 0x01fe
        LD_SHARED        R11, R11, 0   # 0x0202
        FFMA_ACC_F0      R9, R10, R11   # 0x0206
        ADDI             R10, R8, 88   # 0x0208
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x020c
        MOVI             R11, 88   # 0x0210
        LD_SHARED        R11, R11, 0   # 0x0214
        FFMA_ACC_F0      R9, R10, R11   # 0x0218
        ADDI             R10, R8, 92   # 0x021a
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x021e
        MOVI             R11, 92   # 0x0222
        LD_SHARED        R11, R11, 0   # 0x0226
        FFMA_ACC_F0      R9, R10, R11   # 0x022a
        ADDI             R10, R8, 96   # 0x022c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0230
        MOVI             R11, 96   # 0x0234
        LD_SHARED        R11, R11, 0   # 0x0238
        FFMA_ACC_F0      R9, R10, R11   # 0x023c
        ADDI             R10, R8, 100   # 0x023e
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0242
        LD_SHARED        R11, R12, 0   # 0x0246
        FFMA_ACC_F0      R9, R10, R11   # 0x024a
        ADDI             R10, R8, 104   # 0x024c
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0250
        LD_SHARED        R11, R13, 0   # 0x0254
        FFMA_ACC_F0      R9, R10, R11   # 0x0258
        ADDI             R10, R8, 108   # 0x025a
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x025e
        LD_SHARED        R11, R7, 0   # 0x0262
        FFMA_ACC_F0      R9, R10, R11   # 0x0266
        ADDI             R10, R8, 112   # 0x0268
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x026c
        LD_SHARED        R11, R14, 0   # 0x0270
        FFMA_ACC_F0      R9, R10, R11   # 0x0274
        ADDI             R10, R8, 116   # 0x0276
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x027a
        LD_SHARED        R11, R15, 0   # 0x027e
        FFMA_ACC_F0      R9, R10, R11   # 0x0282
        ADDI             R10, R8, 120   # 0x0284
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0288
        LD_SHARED        R11, R1, 0   # 0x028c
        FFMA_ACC_F0      R9, R10, R11   # 0x0290
        ADDI             R8, R8, 124   # 0x0292
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x0296
        LD_SHARED        R10, R5, 0   # 0x029a
        FFMA_ACC_F0      R9, R8, R10   # 0x029e
        ADDI             R6, R6, 32   # 0x02a0
        SETP_LT_NP       P0, R0, R6, R3   # 0x02a4
        C_BAR_ARRIVE     0   # 0x02a8
        C_BAR_WAIT       0   # 0x02aa
        BRA_PRED         4, L02b8   # 0x02ac
        BRA              L004c   # 0x02b0
L02b4:  MOVI             R9, 0   # 0x02b4
L02b8:  LD_LOCAL         R1, 16   # 0x02b8
        C_SHLI           R1, 2   # 0x02bc
        LD_GLOBAL        R0, R0, 36   # 0x02be
        C_ADD            R0, R1   # 0x02c2
        ST_GLOBAL_SLOT   R9, 0, R0, 0, 0   # 0x02c4
        C_EXIT           0   # 0x02c8

# sgemm-128: test/cuda/sgemm.cu -DBX=16 -DBY=8, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        PMOV_IMM         P3, 1   # 0x0000
        MOVI             R4, 2   # 0x0006
        LD_GLOBAL_P      R0, 3, R4, 60   # 0x000a
        SHFL_IDX         R0, 7, R0, 0   # 0x000e
        RCP_U32          R1, R0, R0, R0   # 0x0012
        MUL_LO           R2, R1, R0, R0   # 0x0016
        C_NEG            R2, R2   # 0x001a
        MUL_HI_U_P       R2, 3, R1, R2, R0   # 0x001c
        ADD_P            R2, 3, R1, R2, R0   # 0x0020
        SRD              R1, 1   # 0x0024
        MUL_HI_U_P       R5, 3, R1, R2, R0   # 0x0026
        SHFL_IDX         R5, 7, R5, 0   # 0x002a
        MUL_LO           R2, R5, R0, R0   # 0x002e
        SUB_P            R2, 3, R1, R2, R0   # 0x0032
        SHFL_IDX         R2, 7, R2, 0   # 0x0036
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x003a
        ADDI_P           R3, 3, R5, 1   # 0x003e
        PAND             P0, 0, 3   # 0x0042
        MOV_P            R5, 0, R3, R0, R0   # 0x0044
        SUB_P            R3, 3, R2, R0, R0   # 0x0048
        MOV_P            R2, 0, R3, R0, R0   # 0x004c
        SHFL_IDX         R2, 7, R2, 0   # 0x0050
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x0054
        ADDI_P           R2, 3, R5, 1   # 0x0058
        PAND             P0, 0, 3   # 0x005c
        MOV_P            R5, 0, R2, R0, R0   # 0x005e
        SHFL_IDX         R5, 7, R5, 0   # 0x0062
        MUL_LO           R2, R5, R0, R0   # 0x0066
        SUB_P            R7, 3, R1, R2, R0   # 0x006a
        SHFL_IDX         R7, 7, R7, 0   # 0x006e
        SRD              R6, 0   # 0x0072
        SHRI             R0, R6, 3   # 0x0074
        MOVI48           R3, 536870910   # 0x0078
        AND              R9, R0, R3, R0   # 0x007e
        SHLI             R3, R6, 1   # 0x0082
        ANDI             R11, R3, 30   # 0x0086
        C_SHLI           R5, 4   # 0x008a
        C_SHLI           R7, 5   # 0x008c
        ST_LOCAL         R7, 156   # 0x008e
        LD_GLOBAL_P      R12, 3, R4, 56   # 0x0092
        SHFL_IDX         R12, 7, R12, 0   # 0x0096
        SETP_LT_NPI      P0, R0, R12, 1   # 0x009a
        ST_LOCAL         R5, 152   # 0x009e
        ST_LOCAL         R9, 160   # 0x00a2
        ST_LOCAL         R11, 164   # 0x00a6
        BRA_PRED         0, L0410   # 0x00aa
        C_SHLI           R1, 5   # 0x00ae
        ANDI             R3, R6, 31   # 0x00b0
        C_OR             R1, R3   # 0x00b4
        C_SHLI           R2, 5   # 0x00b6
        SUB              R7, R1, R2, R0   # 0x00b8
        ANDI             R1, R6, 15   # 0x00bc
        ADD              R2, R5, R1, R0   # 0x00c0
        C_SHLI           R1, 2   # 0x00c4
        SHRI             R4, R6, 4   # 0x00c6
        MADLO            R2, R12, R2, R4   # 0x00ca
        ST_LOCAL         R2, 128   # 0x00ce
        C_SHLI           R4, 6   # 0x00d2
        C_OR             R1, R4   # 0x00d4
        ST_LOCAL         R1, 132   # 0x00d6
        C_SHLI           R3, 2   # 0x00da
        SHRI             R2, R6, 5   # 0x00dc
        ADDI             R4, R6, 128   # 0x00e0
        C_SHRI           R4, 5   # 0x00e4
        SHLI             R1, R4, 7   # 0x00e6
        C_OR             R1, R3   # 0x00ea
        SHLI             R5, R2, 7   # 0x00ec
        OR               R13, R5, R3, R0   # 0x00f0
        MOVI             R10, 0   # 0x00f4
        MOVI             R8, 0   # 0x00f8
        C_MUL_LO         R2, R12   # 0x00fc
        ST_LOCAL         R2, 136   # 0x00fe
        MUL_LO           R2, R12, R4, R0   # 0x0102
        ST_LOCAL         R2, 144   # 0x0106
        SHLI             R2, R12, 3   # 0x010a
        ST_LOCAL         R2, 12   # 0x010e
        SHLI             R2, R11, 2   # 0x0112
        ORI              R3, R2, 1412   # 0x0116
        ST_LOCAL         R3, 16   # 0x011a
        ORI              R3, R2, 1408   # 0x011e
        ST_LOCAL         R3, 20   # 0x0122
        SHLI             R4, R9, 2   # 0x0126
        ADDI             R3, R4, 448   # 0x012a
        ST_LOCAL         R3, 24   # 0x012e
        ORI              R3, R2, 1284   # 0x0132
        ST_LOCAL         R3, 28   # 0x0136
        ORI              R3, R2, 1280   # 0x013a
        ST_LOCAL         R3, 32   # 0x013e
        ADDI             R3, R4, 384   # 0x0142
        ST_LOCAL         R3, 36   # 0x0146
        ORI              R3, R2, 1156   # 0x014a
        ST_LOCAL         R3, 40   # 0x014e
        ORI              R3, R2, 1152   # 0x0152
        ST_LOCAL         R3, 44   # 0x0156
        ADDI             R3, R4, 320   # 0x015a
        ST_LOCAL         R3, 48   # 0x015e
        ORI              R3, R2, 1028   # 0x0162
        ST_LOCAL         R3, 52   # 0x0166
        ORI              R3, R2, 1024   # 0x016a
        ST_LOCAL         R3, 56   # 0x016e
        ADDI             R3, R4, 256   # 0x0172
        ST_LOCAL         R3, 60   # 0x0176
        ORI              R3, R2, 900   # 0x017a
        ST_LOCAL         R3, 64   # 0x017e
        ORI              R3, R2, 896   # 0x0182
        ST_LOCAL         R3, 68   # 0x0186
        ADDI             R3, R4, 192   # 0x018a
        ST_LOCAL         R3, 72   # 0x018e
        ORI              R3, R2, 772   # 0x0192
        ST_LOCAL         R3, 76   # 0x0196
        ORI              R3, R2, 768   # 0x019a
        ST_LOCAL         R3, 80   # 0x019e
        ADDI             R3, R4, 128   # 0x01a2
        ST_LOCAL         R3, 84   # 0x01a6
        ORI              R3, R2, 644   # 0x01aa
        ST_LOCAL         R3, 88   # 0x01ae
        ORI              R3, R2, 640   # 0x01b2
        ST_LOCAL         R3, 92   # 0x01b6
        ADDI             R3, R4, 64   # 0x01ba
        ST_LOCAL         R3, 96   # 0x01be
        ORI              R3, R2, 516   # 0x01c2
        ST_LOCAL         R3, 100   # 0x01c6
        ORI              R2, R2, 512   # 0x01ca
        ST_LOCAL         R2, 104   # 0x01ce
        C_SHLI           R0, 2   # 0x01d2
        ORI              R15, R0, 4   # 0x01d4
        ADDI             R0, R15, 448   # 0x01d8
        ST_LOCAL         R0, 108   # 0x01dc
        ADDI             R0, R15, 384   # 0x01e0
        ST_LOCAL         R0, 112   # 0x01e4
        ADDI             R0, R15, 320   # 0x01e8
        ST_LOCAL         R0, 116   # 0x01ec
        ADDI             R0, R15, 256   # 0x01f0
        ST_LOCAL         R0, 120   # 0x01f4
        ADDI             R0, R15, 192   # 0x01f8
        ST_LOCAL         R0, 124   # 0x01fc
        ADDI             R2, R15, 128   # 0x0200
        ADDI             R11, R15, 64   # 0x0204
        ADDI             R0, R13, 512   # 0x0208
        ST_LOCAL         R0, 140   # 0x020c
        ADDI             R0, R1, 512   # 0x0210
        ST_LOCAL         R0, 148   # 0x0214
        MOVI             R1, 0   # 0x0218
        MOVI             R13, 0   # 0x021c
        MOVI             R14, 0   # 0x0220
        BRA              L0388   # 0x0224
L0228:  C_BAR_ARRIVE     0   # 0x0228
        C_BAR_WAIT       0   # 0x022a
        LD_LOCAL         R0, 100   # 0x022c
        LD_SHARED        R3, R0, 0   # 0x0230
        LD_LOCAL         R0, 104   # 0x0234
        LD_SHARED        R5, R0, 0   # 0x0238
        LD_SHARED        R12, R4, 0   # 0x023c
        FFMA_ACC_F0      R14, R12, R5   # 0x0240
        FFMA_F0          R12, R12, R3, R13   # 0x0242
        LD_SHARED        R13, R15, 0   # 0x0246
        FFMA_ACC_F0      R1, R13, R5   # 0x024a
        FFMA_F0          R3, R13, R3, R8   # 0x024c
        LD_LOCAL         R0, 92   # 0x0250
        LD_SHARED        R5, R0, 0   # 0x0254
        LD_LOCAL         R0, 88   # 0x0258
        LD_SHARED        R8, R0, 0   # 0x025c
        LD_SHARED        R13, R11, 0   # 0x0260
        FFMA_ACC_F0      R3, R13, R8   # 0x0264
        FFMA_ACC_F0      R1, R13, R5   # 0x0266
        LD_LOCAL         R0, 96   # 0x0268
        LD_SHARED        R13, R0, 0   # 0x026c
        FFMA_F0          R8, R13, R8, R12   # 0x0270
        FFMA_F0          R5, R13, R5, R14   # 0x0274
        LD_LOCAL         R0, 76   # 0x0278
        LD_SHARED        R12, R0, 0   # 0x027c
        LD_LOCAL         R0, 80   # 0x0280
        LD_SHARED        R13, R0, 0   # 0x0284
        LD_LOCAL         R0, 84   # 0x0288
        LD_SHARED        R14, R0, 0   # 0x028c
        FFMA_ACC_F0      R5, R14, R13   # 0x0290
        FFMA_ACC_F0      R8, R14, R12   # 0x0292
        LD_SHARED        R14, R2, 0   # 0x0294
        FFMA_ACC_F0      R1, R14, R13   # 0x0298
        FFMA_ACC_F0      R3, R14, R12   # 0x029a
        LD_LOCAL         R0, 68   # 0x029c
        LD_SHARED        R12, R0, 0   # 0x02a0
        LD_LOCAL         R0, 64   # 0x02a4
        LD_SHARED        R13, R0, 0   # 0x02a8
        LD_LOCAL         R0, 124   # 0x02ac
        LD_SHARED        R14, R0, 0   # 0x02b0
        FFMA_ACC_F0      R3, R14, R13   # 0x02b4
        FFMA_ACC_F0      R1, R14, R12   # 0x02b6
        LD_LOCAL         R0, 72   # 0x02b8
        LD_SHARED        R14, R0, 0   # 0x02bc
        FFMA_ACC_F0      R8, R14, R13   # 0x02c0
        FFMA_ACC_F0      R5, R14, R12   # 0x02c2
        LD_LOCAL         R0, 52   # 0x02c4
        LD_SHARED        R12, R0, 0   # 0x02c8
        LD_LOCAL         R0, 56   # 0x02cc
        LD_SHARED        R13, R0, 0   # 0x02d0
        LD_LOCAL         R0, 60   # 0x02d4
        LD_SHARED        R14, R0, 0   # 0x02d8
        FFMA_ACC_F0      R5, R14, R13   # 0x02dc
        FFMA_ACC_F0      R8, R14, R12   # 0x02de
        LD_LOCAL         R0, 120   # 0x02e0
        LD_SHARED        R14, R0, 0   # 0x02e4
        FFMA_ACC_F0      R1, R14, R13   # 0x02e8
        FFMA_ACC_F0      R3, R14, R12   # 0x02ea
        LD_LOCAL         R0, 44   # 0x02ec
        LD_SHARED        R12, R0, 0   # 0x02f0
        LD_LOCAL         R0, 40   # 0x02f4
        LD_SHARED        R13, R0, 0   # 0x02f8
        LD_LOCAL         R0, 116   # 0x02fc
        LD_SHARED        R14, R0, 0   # 0x0300
        FFMA_ACC_F0      R3, R14, R13   # 0x0304
        FFMA_ACC_F0      R1, R14, R12   # 0x0306
        LD_LOCAL         R0, 48   # 0x0308
        LD_SHARED        R14, R0, 0   # 0x030c
        FFMA_ACC_F0      R8, R14, R13   # 0x0310
        FFMA_ACC_F0      R5, R14, R12   # 0x0312
        LD_LOCAL         R0, 28   # 0x0314
        LD_SHARED        R12, R0, 0   # 0x0318
        LD_LOCAL         R0, 32   # 0x031c
        LD_SHARED        R13, R0, 0   # 0x0320
        LD_LOCAL         R0, 36   # 0x0324
        LD_SHARED        R14, R0, 0   # 0x0328
        FFMA_ACC_F0      R5, R14, R13   # 0x032c
        FFMA_F0          R14, R14, R12, R8   # 0x032e
        LD_LOCAL         R0, 112   # 0x0332
        LD_SHARED        R8, R0, 0   # 0x0336
        FFMA_ACC_F0      R1, R8, R13   # 0x033a
        FFMA_ACC_F0      R3, R8, R12   # 0x033c
        LD_LOCAL         R0, 20   # 0x033e
        LD_SHARED        R12, R0, 0   # 0x0342
        LD_LOCAL         R0, 16   # 0x0346
        LD_SHARED        R13, R0, 0   # 0x034a
        LD_LOCAL         R0, 108   # 0x034e
        LD_SHARED        R0, R0, 0   # 0x0352
        FFMA_F0          R8, R0, R13, R3   # 0x0356
        FFMA_ACC_F0      R1, R0, R12   # 0x035a
        LD_LOCAL         R0, 24   # 0x035c
        LD_SHARED        R0, R0, 0   # 0x0360
        FFMA_F0          R13, R0, R13, R14   # 0x0364
        FFMA_F0          R14, R0, R12, R5   # 0x0368
        LD_LOCAL         R0, 12   # 0x036c
        C_ADD            R7, R0   # 0x0370
        ADDI_P           R10, 3, R10, 8   # 0x0372
        SHFL_IDX         R10, 7, R10, 0   # 0x0376
        C_MOV            R12, R9   # 0x037a
        SETP_LT_NP       P0, R0, R10, R12   # 0x037c
        C_BAR_ARRIVE     0   # 0x0380
        C_BAR_WAIT       0   # 0x0382
        BRA_PRED         4, L0420   # 0x0384
L0388:  MOVI             R0, 128   # 0x0388
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x038c
        BRA_PRED         4, L03b4   # 0x0390
        LD_LOCAL         R0, 128   # 0x0394
        ADD              R3, R0, R10, R0   # 0x0398
        C_SHLI           R3, 2   # 0x039c
        MOVI             R0, 2   # 0x039e
        LD_GLOBAL        R5, R0, 44   # 0x03a2
        C_ADD            R3, R5   # 0x03a6
        LD_GLOBAL_SLOT   R3, 1, R3, 0, 0   # 0x03a8
        LD_LOCAL         R0, 132   # 0x03ac
        ST_SHARED        R3, R0, 0   # 0x03b0
L03b4:  C_MOV            R9, R12   # 0x03b4
        MOVI             R0, 255   # 0x03b6
        SETP_LT_U_NP     P0, R0, R0, R6   # 0x03ba
        BRA_PRED         0, L0228   # 0x03be
        LD_LOCAL         R0, 136   # 0x03c2
        ADD              R5, R0, R7, R0   # 0x03c6
        C_SHLI           R5, 2   # 0x03ca
        MOVI             R0, 2   # 0x03cc
        LD_GLOBAL        R3, R0, 52   # 0x03d0
        C_ADD            R3, R5   # 0x03d4
        LD_GLOBAL_SLOT   R3, 2, R3, 0, 0   # 0x03d6
        LD_LOCAL         R0, 140   # 0x03da
        ST_SHARED        R3, R0, 0   # 0x03de
        MOVI             R0, 128   # 0x03e2
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x03e6
        BRA_PRED         4, L0228   # 0x03ea
        LD_LOCAL         R0, 144   # 0x03ee
        C_ADD            R0, R7   # 0x03f2
        C_SHLI           R0, 2   # 0x03f4
        MOVI             R3, 2   # 0x03f6
        LD_GLOBAL        R3, R3, 52   # 0x03fa
        C_ADD            R0, R3   # 0x03fe
        LD_GLOBAL_SLOT   R0, 2, R0, 0, 0   # 0x0400
        LD_LOCAL         R3, 148   # 0x0404
        ST_SHARED        R0, R3, 0   # 0x0408
        BRA              L0228   # 0x040c
L0410:  MOVI             R8, 0   # 0x0410
        MOVI             R1, 0   # 0x0414
        MOVI             R13, 0   # 0x0418
        MOVI             R14, 0   # 0x041c
L0420:  LD_LOCAL         R0, 156   # 0x0420
        LD_LOCAL         R2, 164   # 0x0424
        C_OR             R0, R2   # 0x0428
        LD_LOCAL         R2, 152   # 0x042a
        LD_LOCAL         R3, 160   # 0x042e
        C_ADD            R2, R3   # 0x0432
        MADLO            R3, R2, R12, R0   # 0x0434
        C_SHLI           R3, 2   # 0x0438
        MOVI             R4, 2   # 0x043a
        LD_GLOBAL_P      R4, 3, R4, 36   # 0x043e
        SHFL_IDX         R4, 7, R4, 0   # 0x0442
        C_ADD            R3, R4   # 0x0446
        ST_GLOBAL_SLOT   R14, 0, R3, 0, 0   # 0x0448
        C_ADDI           R3, 4   # 0x044c
        ST_GLOBAL_SLOT   R13, 0, R3, 0, 0   # 0x044e
        C_ORI            R2, 1   # 0x0452
        MAD_ACC          R0, R2, R12   # 0x0454
        C_SHLI           R0, 2   # 0x0456
        C_ADD            R0, R4   # 0x0458
        ST_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x045a
        C_ADDI           R0, 4   # 0x045e
        ST_GLOBAL_SLOT   R8, 0, R0, 0, 0   # 0x0460
        C_EXIT           0   # 0x0464

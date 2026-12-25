# sgemm-n256: test/cuda/sgemm.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        PMOV_IMM         P3, 1   # 0x0000
        MOVI             R4, 2   # 0x0006
        LD_GLOBAL_P      R1, 3, R4, 60   # 0x000a
        SHFL_IDX         R1, 7, R1, 0   # 0x000e
        RCP_U32          R0, R1, R0, R0   # 0x0012
        MUL_LO           R2, R0, R1, R0   # 0x0016
        C_NEG            R2, R2   # 0x001a
        MUL_HI_U_P       R2, 3, R0, R2, R0   # 0x001c
        ADD_P            R2, 3, R0, R2, R0   # 0x0020
        SRD              R0, 1   # 0x0024
        MUL_HI_U_P       R12, 3, R0, R2, R0   # 0x0026
        SHFL_IDX         R12, 7, R12, 0   # 0x002a
        MUL_LO           R2, R12, R1, R0   # 0x002e
        SUB_P            R2, 3, R0, R2, R0   # 0x0032
        SHFL_IDX         R2, 7, R2, 0   # 0x0036
        SETP_LE_U_NP     P0, R0, R1, R2   # 0x003a
        ADDI_P           R3, 3, R12, 1   # 0x003e
        PAND             P0, 0, 3   # 0x0042
        MOV_P            R12, 0, R3, R0, R0   # 0x0044
        SUB_P            R3, 3, R2, R1, R0   # 0x0048
        MOV_P            R2, 0, R3, R0, R0   # 0x004c
        SHFL_IDX         R2, 7, R2, 0   # 0x0050
        SETP_LE_U_NP     P0, R0, R1, R2   # 0x0054
        ADDI_P           R2, 3, R12, 1   # 0x0058
        PAND             P0, 0, 3   # 0x005c
        MOV_P            R12, 0, R2, R0, R0   # 0x005e
        SHFL_IDX         R12, 7, R12, 0   # 0x0062
        MUL_LO           R3, R12, R1, R0   # 0x0066
        SUB_P            R5, 3, R0, R3, R0   # 0x006a
        SHFL_IDX         R5, 7, R5, 0   # 0x006e
        SRD              R6, 0   # 0x0072
        SHRI             R1, R6, 2   # 0x0074
        MOVI48           R2, 1073741822   # 0x0078
        AND              R14, R1, R2, R0   # 0x007e
        SHLI             R2, R6, 1   # 0x0082
        ANDI             R15, R2, 14   # 0x0086
        C_SHLI           R12, 3   # 0x008a
        C_SHLI           R5, 4   # 0x008c
        ST_LOCAL         R5, 172   # 0x008e
        LD_GLOBAL_P      R13, 3, R4, 56   # 0x0092
        SHFL_IDX         R13, 7, R13, 0   # 0x0096
        SETP_LT_NPI      P0, R0, R13, 1   # 0x009a
        ST_LOCAL         R12, 168   # 0x009e
        ST_LOCAL         R13, 12   # 0x00a2
        ST_LOCAL         R14, 176   # 0x00a6
        ST_LOCAL         R15, 180   # 0x00aa
        BRA_PRED         0, L04da   # 0x00ae
        ADDI             R2, R6, 96   # 0x00b2
        C_SHRI           R2, 4   # 0x00b6
        C_SHLI           R0, 4   # 0x00b8
        SHRI             R4, R6, 4   # 0x00ba
        ADDI             R5, R4, 4   # 0x00be
        MADLO            R9, R13, R5, R0   # 0x00c2
        ADDI             R11, R6, 32   # 0x00c6
        MADLO            R10, R13, R2, R0   # 0x00ca
        SHRI             R5, R11, 4   # 0x00ce
        MADLO            R8, R13, R5, R0   # 0x00d2
        MAD_ACC          R0, R13, R4   # 0x00d6
        C_SHLI           R3, 4   # 0x00d8
        SUB              R7, R0, R3, R0   # 0x00da
        C_SUB            R8, R3   # 0x00de
        C_SUB            R9, R3   # 0x00e0
        C_SUB            R10, R3   # 0x00e2
        ANDI             R0, R6, 7   # 0x00e4
        ADD              R3, R12, R0, R0   # 0x00e8
        C_SHLI           R0, 2   # 0x00ec
        C_SHRI           R11, 3   # 0x00ee
        MADLO            R12, R13, R3, R11   # 0x00f0
        ST_LOCAL         R12, 152   # 0x00f4
        C_SHLI           R11, 5   # 0x00f8
        SHRI             R12, R6, 3   # 0x00fa
        MADLO            R3, R13, R3, R12   # 0x00fe
        ST_LOCAL         R3, 140   # 0x0102
        C_SHLI           R12, 5   # 0x0106
        OR               R3, R12, R0, R0   # 0x0108
        ST_LOCAL         R3, 144   # 0x010c
        C_OR             R0, R11   # 0x0110
        ST_LOCAL         R0, 156   # 0x0112
        C_SHLI           R5, 6   # 0x0116
        C_SHLI           R4, 6   # 0x0118
        C_SHLI           R2, 6   # 0x011a
        ANDI             R0, R6, 15   # 0x011c
        ST_LOCAL         R0, 136   # 0x0120
        SHLI             R0, R0, 2   # 0x0124
        OR               R11, R2, R0, R0   # 0x0128
        OR               R12, R4, R0, R0   # 0x012c
        OR               R3, R5, R0, R0   # 0x0130
        MOVI             R4, 0   # 0x0134
        MOVI             R0, 0   # 0x0138
        SHLI             R5, R13, 3   # 0x013c
        SHLI             R2, R15, 2   # 0x0140
        ORI              R13, R2, 708   # 0x0144
        ST_LOCAL         R13, 16   # 0x0148
        ORI              R13, R2, 704   # 0x014c
        ST_LOCAL         R13, 20   # 0x0150
        SHLI             R14, R14, 2   # 0x0154
        ADDI             R13, R14, 224   # 0x0158
        ST_LOCAL         R13, 24   # 0x015c
        ORI              R13, R2, 644   # 0x0160
        ST_LOCAL         R13, 28   # 0x0164
        ORI              R13, R2, 640   # 0x0168
        ST_LOCAL         R13, 32   # 0x016c
        ADDI             R13, R14, 192   # 0x0170
        ST_LOCAL         R13, 36   # 0x0174
        ORI              R13, R2, 580   # 0x0178
        ST_LOCAL         R13, 40   # 0x017c
        ORI              R13, R2, 576   # 0x0180
        ST_LOCAL         R13, 44   # 0x0184
        ADDI             R13, R14, 160   # 0x0188
        ST_LOCAL         R13, 48   # 0x018c
        ORI              R13, R2, 516   # 0x0190
        ST_LOCAL         R13, 52   # 0x0194
        ORI              R13, R2, 512   # 0x0198
        ST_LOCAL         R13, 56   # 0x019c
        ADDI             R13, R14, 128   # 0x01a0
        ST_LOCAL         R13, 60   # 0x01a4
        ORI              R13, R2, 452   # 0x01a8
        ST_LOCAL         R13, 64   # 0x01ac
        ORI              R13, R2, 448   # 0x01b0
        ST_LOCAL         R13, 68   # 0x01b4
        ADDI             R13, R14, 96   # 0x01b8
        ST_LOCAL         R13, 72   # 0x01bc
        ORI              R13, R2, 388   # 0x01c0
        ST_LOCAL         R13, 76   # 0x01c4
        ORI              R13, R2, 384   # 0x01c8
        ST_LOCAL         R13, 80   # 0x01cc
        ADDI             R13, R14, 64   # 0x01d0
        ST_LOCAL         R13, 84   # 0x01d4
        ORI              R13, R2, 324   # 0x01d8
        ST_LOCAL         R13, 88   # 0x01dc
        ORI              R13, R2, 320   # 0x01e0
        ST_LOCAL         R13, 92   # 0x01e4
        ADDI             R13, R14, 32   # 0x01e8
        ST_LOCAL         R13, 96   # 0x01ec
        ORI              R13, R2, 260   # 0x01f0
        ST_LOCAL         R13, 100   # 0x01f4
        ORI              R2, R2, 256   # 0x01f8
        ST_LOCAL         R2, 104   # 0x01fc
        C_SHLI           R1, 2   # 0x0200
        ORI              R13, R1, 4   # 0x0202
        ADDI             R1, R13, 224   # 0x0206
        ST_LOCAL         R1, 108   # 0x020a
        ADDI             R1, R13, 192   # 0x020e
        ST_LOCAL         R1, 112   # 0x0212
        ADDI             R1, R13, 160   # 0x0216
        ST_LOCAL         R1, 116   # 0x021a
        ADDI             R1, R13, 128   # 0x021e
        ST_LOCAL         R1, 120   # 0x0222
        ADDI             R1, R13, 96   # 0x0226
        ST_LOCAL         R1, 124   # 0x022a
        ADDI             R1, R13, 64   # 0x022e
        ST_LOCAL         R1, 128   # 0x0232
        ADDI             R1, R13, 32   # 0x0236
        ST_LOCAL         R1, 132   # 0x023a
        ADDI             R1, R12, 256   # 0x023e
        ST_LOCAL         R1, 148   # 0x0242
        ADDI             R1, R11, 256   # 0x0246
        ST_LOCAL         R1, 184   # 0x024a
        ORI              R11, R12, 256   # 0x024e
        ADDI             R1, R11, 256   # 0x0252
        ST_LOCAL         R1, 164   # 0x0256
        ADDI             R1, R3, 256   # 0x025a
        ST_LOCAL         R1, 160   # 0x025e
        MOVI             R15, 0   # 0x0262
        MOVI             R3, 0   # 0x0266
        MOVI             R11, 0   # 0x026a
        BRA              L03dc   # 0x026e
L0272:  C_BAR_ARRIVE     0   # 0x0272
        C_BAR_WAIT       0   # 0x0274
        LD_LOCAL         R1, 100   # 0x0276
        LD_SHARED        R2, R1, 0   # 0x027a
        LD_LOCAL         R1, 104   # 0x027e
        LD_SHARED        R12, R1, 0   # 0x0282
        LD_SHARED        R1, R14, 0   # 0x0286
        FFMA_ACC_F0      R11, R1, R12   # 0x028a
        FFMA_F0          R1, R1, R2, R3   # 0x028c
        LD_SHARED        R3, R13, 0   # 0x0290
        FFMA_F0          R12, R3, R12, R15   # 0x0294
        FFMA_ACC_F0      R0, R3, R2   # 0x0298
        LD_LOCAL         R2, 92   # 0x029a
        LD_SHARED        R2, R2, 0   # 0x029e
        LD_LOCAL         R3, 88   # 0x02a2
        LD_SHARED        R3, R3, 0   # 0x02a6
        LD_LOCAL         R15, 132   # 0x02aa
        LD_SHARED        R15, R15, 0   # 0x02ae
        FFMA_ACC_F0      R0, R15, R3   # 0x02b2
        FFMA_ACC_F0      R12, R15, R2   # 0x02b4
        LD_LOCAL         R15, 96   # 0x02b6
        LD_SHARED        R15, R15, 0   # 0x02ba
        FFMA_ACC_F0      R1, R15, R3   # 0x02be
        FFMA_F0          R2, R15, R2, R11   # 0x02c0
        LD_LOCAL         R3, 76   # 0x02c4
        LD_SHARED        R3, R3, 0   # 0x02c8
        LD_LOCAL         R11, 80   # 0x02cc
        LD_SHARED        R11, R11, 0   # 0x02d0
        LD_LOCAL         R15, 84   # 0x02d4
        LD_SHARED        R15, R15, 0   # 0x02d8
        FFMA_ACC_F0      R2, R15, R11   # 0x02dc
        FFMA_ACC_F0      R1, R15, R3   # 0x02de
        LD_LOCAL         R15, 128   # 0x02e0
        LD_SHARED        R15, R15, 0   # 0x02e4
        FFMA_F0          R11, R15, R11, R12   # 0x02e8
        FFMA_ACC_F0      R0, R15, R3   # 0x02ec
        LD_LOCAL         R3, 68   # 0x02ee
        LD_SHARED        R3, R3, 0   # 0x02f2
        LD_LOCAL         R12, 64   # 0x02f6
        LD_SHARED        R12, R12, 0   # 0x02fa
        LD_LOCAL         R15, 124   # 0x02fe
        LD_SHARED        R15, R15, 0   # 0x0302
        FFMA_ACC_F0      R0, R15, R12   # 0x0306
        FFMA_ACC_F0      R11, R15, R3   # 0x0308
        LD_LOCAL         R15, 72   # 0x030a
        LD_SHARED        R15, R15, 0   # 0x030e
        FFMA_ACC_F0      R1, R15, R12   # 0x0312
        FFMA_ACC_F0      R2, R15, R3   # 0x0314
        LD_LOCAL         R3, 52   # 0x0316
        LD_SHARED        R3, R3, 0   # 0x031a
        LD_LOCAL         R12, 56   # 0x031e
        LD_SHARED        R12, R12, 0   # 0x0322
        LD_LOCAL         R15, 60   # 0x0326
        LD_SHARED        R15, R15, 0   # 0x032a
        FFMA_ACC_F0      R2, R15, R12   # 0x032e
        FFMA_ACC_F0      R1, R15, R3   # 0x0330
        LD_LOCAL         R15, 120   # 0x0332
        LD_SHARED        R15, R15, 0   # 0x0336
        FFMA_ACC_F0      R11, R15, R12   # 0x033a
        FFMA_ACC_F0      R0, R15, R3   # 0x033c
        LD_LOCAL         R3, 44   # 0x033e
        LD_SHARED        R3, R3, 0   # 0x0342
        LD_LOCAL         R12, 40   # 0x0346
        LD_SHARED        R12, R12, 0   # 0x034a
        LD_LOCAL         R15, 116   # 0x034e
        LD_SHARED        R15, R15, 0   # 0x0352
        FFMA_ACC_F0      R0, R15, R12   # 0x0356
        FFMA_ACC_F0      R11, R15, R3   # 0x0358
        LD_LOCAL         R15, 48   # 0x035a
        LD_SHARED        R15, R15, 0   # 0x035e
        FFMA_ACC_F0      R1, R15, R12   # 0x0362
        FFMA_ACC_F0      R2, R15, R3   # 0x0364
        LD_LOCAL         R3, 28   # 0x0366
        LD_SHARED        R3, R3, 0   # 0x036a
        LD_LOCAL         R12, 32   # 0x036e
        LD_SHARED        R12, R12, 0   # 0x0372
        LD_LOCAL         R15, 36   # 0x0376
        LD_SHARED        R15, R15, 0   # 0x037a
        FFMA_ACC_F0      R2, R15, R12   # 0x037e
        FFMA_ACC_F0      R1, R15, R3   # 0x0380
        LD_LOCAL         R15, 112   # 0x0382
        LD_SHARED        R15, R15, 0   # 0x0386
        FFMA_ACC_F0      R11, R15, R12   # 0x038a
        FFMA_ACC_F0      R0, R15, R3   # 0x038c
        LD_LOCAL         R3, 20   # 0x038e
        LD_SHARED        R12, R3, 0   # 0x0392
        LD_LOCAL         R3, 16   # 0x0396
        LD_SHARED        R3, R3, 0   # 0x039a
        LD_LOCAL         R15, 108   # 0x039e
        LD_SHARED        R15, R15, 0   # 0x03a2
        FFMA_ACC_F0      R0, R15, R3   # 0x03a6
        FFMA_F0          R15, R15, R12, R11   # 0x03a8
        LD_LOCAL         R11, 24   # 0x03ac
        LD_SHARED        R11, R11, 0   # 0x03b0
        FFMA_F0          R3, R11, R3, R1   # 0x03b4
        FFMA_F0          R11, R11, R12, R2   # 0x03b8
        C_ADD            R7, R5   # 0x03bc
        C_ADD            R8, R5   # 0x03be
        C_ADD            R9, R5   # 0x03c0
        C_ADD            R10, R5   # 0x03c2
        ADDI_P           R4, 3, R4, 8   # 0x03c4
        SHFL_IDX         R4, 7, R4, 0   # 0x03c8
        LD_LOCAL         R1, 12   # 0x03cc
        SETP_LT_NP       P0, R0, R4, R1   # 0x03d0
        C_BAR_ARRIVE     0   # 0x03d4
        C_BAR_WAIT       0   # 0x03d6
        BRA_PRED         4, L04ea   # 0x03d8
L03dc:  MOVI             R1, 63   # 0x03dc
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x03e0
        BRA_PRED         0, L0430   # 0x03e4
        LD_LOCAL         R1, 140   # 0x03e8
        ADD              R12, R1, R4, R0   # 0x03ec
        C_SHLI           R12, 2   # 0x03f0
        MOVI             R1, 2   # 0x03f2
        LD_GLOBAL        R2, R1, 44   # 0x03f6
        C_ADD            R2, R12   # 0x03fa
        LD_GLOBAL_SLOT   R2, 1, R2, 0, 0   # 0x03fc
        LD_LOCAL         R1, 144   # 0x0400
        ST_SHARED        R2, R1, 0   # 0x0404
        SETP_LT_U_NPI    P0, R0, R6, 32   # 0x0408
        BRA_PRED         4, L0430   # 0x040c
        LD_LOCAL         R1, 152   # 0x0410
        ADD              R2, R1, R4, R0   # 0x0414
        C_SHLI           R2, 2   # 0x0418
        MOVI             R1, 2   # 0x041a
        LD_GLOBAL        R12, R1, 44   # 0x041e
        C_ADD            R2, R12   # 0x0422
        LD_GLOBAL_SLOT   R2, 1, R2, 0, 0   # 0x0424
        LD_LOCAL         R1, 156   # 0x0428
        ST_SHARED        R2, R1, 0   # 0x042c
L0430:  MOVI             R1, 127   # 0x0430
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x0434
        BRA_PRED         0, L0272   # 0x0438
        LD_LOCAL         R1, 136   # 0x043c
        ADD              R2, R1, R7, R0   # 0x0440
        C_SHLI           R2, 2   # 0x0444
        MOVI             R1, 2   # 0x0446
        LD_GLOBAL        R12, R1, 52   # 0x044a
        C_ADD            R2, R12   # 0x044e
        LD_GLOBAL_SLOT   R2, 2, R2, 0, 0   # 0x0450
        LD_LOCAL         R1, 148   # 0x0454
        ST_SHARED        R2, R1, 0   # 0x0458
        SETP_LT_U_NPI    P0, R0, R6, 96   # 0x045c
        BRA_PRED         4, L0272   # 0x0460
        LD_LOCAL         R1, 136   # 0x0464
        C_ADD            R1, R8   # 0x0468
        C_SHLI           R1, 2   # 0x046a
        MOVI             R2, 2   # 0x046c
        LD_GLOBAL        R2, R2, 52   # 0x0470
        C_ADD            R1, R2   # 0x0474
        LD_GLOBAL_SLOT   R1, 2, R1, 0, 0   # 0x0476
        LD_LOCAL         R2, 160   # 0x047a
        ST_SHARED        R1, R2, 0   # 0x047e
        MOVI             R1, 63   # 0x0482
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x0486
        BRA_PRED         0, L0272   # 0x048a
        LD_LOCAL         R1, 136   # 0x048e
        C_ADD            R1, R9   # 0x0492
        C_SHLI           R1, 2   # 0x0494
        MOVI             R2, 2   # 0x0496
        LD_GLOBAL        R2, R2, 52   # 0x049a
        C_ADD            R1, R2   # 0x049e
        LD_GLOBAL_SLOT   R1, 2, R1, 0, 0   # 0x04a0
        LD_LOCAL         R2, 164   # 0x04a4
        ST_SHARED        R1, R2, 0   # 0x04a8
        MOVI             R1, 31   # 0x04ac
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x04b0
        BRA_PRED         0, L0272   # 0x04b4
        LD_LOCAL         R1, 136   # 0x04b8
        C_ADD            R1, R10   # 0x04bc
        C_SHLI           R1, 2   # 0x04be
        MOVI             R2, 2   # 0x04c0
        LD_GLOBAL        R2, R2, 52   # 0x04c4
        C_ADD            R1, R2   # 0x04c8
        LD_GLOBAL_SLOT   R1, 2, R1, 0, 0   # 0x04ca
        LD_LOCAL         R2, 184   # 0x04ce
        ST_SHARED        R1, R2, 0   # 0x04d2
        BRA              L0272   # 0x04d6
L04da:  MOVI             R0, 0   # 0x04da
        MOVI             R15, 0   # 0x04de
        MOVI             R3, 0   # 0x04e2
        MOVI             R11, 0   # 0x04e6
L04ea:  LD_LOCAL         R1, 172   # 0x04ea
        LD_LOCAL         R2, 180   # 0x04ee
        C_OR             R1, R2   # 0x04f2
        LD_LOCAL         R2, 168   # 0x04f4
        LD_LOCAL         R4, 176   # 0x04f8
        C_ADD            R2, R4   # 0x04fc
        LD_LOCAL         R6, 12   # 0x04fe
        MADLO            R4, R2, R6, R1   # 0x0502
        C_SHLI           R4, 2   # 0x0506
        MOVI             R5, 2   # 0x0508
        LD_GLOBAL_P      R5, 3, R5, 36   # 0x050c
        SHFL_IDX         R5, 7, R5, 0   # 0x0510
        C_ADD            R4, R5   # 0x0514
        ST_GLOBAL_SLOT   R11, 0, R4, 0, 0   # 0x0516
        C_ADDI           R4, 4   # 0x051a
        ST_GLOBAL_SLOT   R3, 0, R4, 0, 0   # 0x051c
        C_ORI            R2, 1   # 0x0520
        MAD_ACC          R1, R2, R6   # 0x0522
        C_SHLI           R1, 2   # 0x0524
        C_ADD            R1, R5   # 0x0526
        ST_GLOBAL_SLOT   R15, 0, R1, 0, 0   # 0x0528
        C_ADDI           R1, 4   # 0x052c
        ST_GLOBAL_SLOT   R0, 0, R1, 0, 0   # 0x052e
        C_EXIT           0   # 0x0532

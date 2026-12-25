# coremark-derived-pl-fault: test/coremark-derived -DCCV_SEED_PER_LANE, compiled with
# -ccv-test-i16-legal so that it FAULTS (O-81's negative kernel); ccv-as
# source, reassembled byte for byte by tools/ccv-dis.py --check. Load at
# ccv-sim's -code-base (0x1000); the kernel's entry is 0x3820.
        ST_LOCAL         R14, 68   # 0x0000
        C_MOV            R14, R3   # 0x0004
        C_MOV            R7, R2   # 0x0006
        MOVI48           R0, 3435973837   # 0x0008
        MUL_HI_U         R9, R1, R0, R0   # 0x000e
        C_SHRI           R9, 4   # 0x0012
        ADDI             R2, R9, -2   # 0x0014
        SHLI             R0, R2, 4   # 0x0018
        ADD              R10, R14, R0, R0   # 0x001c
        C_MOV            R0, R2   # 0x0020
        SHLI             R5, R7, 16   # 0x0022
        ADD              R13, R5, R10, R0   # 0x0026
        OR               R2, R5, R10, R0   # 0x002a
        C_ANDN           R2, R13   # 0x002e
        AND              R3, R5, R10, R0   # 0x0030
        C_OR             R2, R3   # 0x0034
        ST_GLOBAL_IDX    R13, R7, R14, 0, 8   # 0x0036
        SHRI             R15, R2, 31   # 0x003a
        SHRI             R6, R7, 16   # 0x003e
        ADD              R8, R6, R15, R0   # 0x0042
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x0046
        MOVI             R2, 0   # 0x004a
        ST_GLOBAL_IDX    R2, R7, R14, 0, 4   # 0x004e
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x0052
        MOVI             R3, 32896   # 0x0056
        C_CHWIDTH        R3, 1   # 0x005a
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 0   # 0x005c
        C_CHWIDTH        R3, 0   # 0x0060
        C_MOV            R3, R2   # 0x0062
        C_CHWIDTH        R3, 1   # 0x0064
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 2   # 0x0066
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x006a
        ST_LOCAL         R10, 16   # 0x006e
        BRA_PRED         0, L00f0   # 0x0072
        C_CHWIDTH        R3, 0   # 0x0076
        ADDI             R3, R14, 16   # 0x0078
        C_MOV            R2, R10   # 0x007c
        ADD              R10, R5, R3, R0   # 0x007e
        OR               R11, R5, R3, R0   # 0x0082
        C_ANDN           R11, R10   # 0x0086
        AND              R12, R5, R3, R0   # 0x0088
        C_OR             R11, R12   # 0x008c
        MOVI             R12, 0   # 0x008e
        ST_GLOBAL_IDX    R12, R7, R14, 0, 20   # 0x0092
        ST_GLOBAL_IDX    R12, R7, R14, 0, 16   # 0x0096
        ST_GLOBAL_IDX    R10, R7, R14, 0, 0   # 0x009a
        SHRI             R10, R11, 31   # 0x009e
        C_ADD            R10, R6   # 0x00a2
        ST_GLOBAL_IDX    R10, R7, R14, 0, 4   # 0x00a4
        ADDI             R10, R2, 4   # 0x00a8
        ADD              R11, R5, R10, R0   # 0x00ac
        ST_GLOBAL_IDX    R11, R7, R14, 0, 24   # 0x00b0
        OR               R12, R5, R10, R0   # 0x00b4
        ANDN             R11, R12, R11, R0   # 0x00b8
        C_AND            R10, R5   # 0x00bc
        C_OR             R10, R11   # 0x00be
        SHRI             R10, R10, 31   # 0x00c0
        C_ADD            R10, R6   # 0x00c4
        ST_GLOBAL_IDX    R10, R7, R14, 0, 28   # 0x00c6
        MOVI             R10, 32767   # 0x00ca
        C_CHWIDTH        R10, 1   # 0x00ce
        SZ_GLOBAL_ST_16  R10, R7, R2, 0, 6   # 0x00d0
        C_CHWIDTH        R10, 0   # 0x00d4
        MOVI             R10, 65535   # 0x00d6
        C_CHWIDTH        R10, 1   # 0x00da
        SZ_GLOBAL_ST_16  R10, R7, R2, 0, 4   # 0x00dc
        C_CHWIDTH        R10, 0   # 0x00e0
        ADDI             R12, R14, 32   # 0x00e2
        ADDI             R10, R2, 8   # 0x00e6
        ST_LOCAL         R7, 12   # 0x00ea
        C_BRA            L0100   # 0x00ee
L00f0:  C_CHWIDTH        R3, 0   # 0x00f0
        ST_LOCAL         R2, 12   # 0x00f2
        ADDI             R12, R14, 16   # 0x00f6
        C_ADDI           R10, 4   # 0x00fa
        MOVI             R3, 0   # 0x00fc
L0100:  C_MOV            R11, R4   # 0x0100
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0102
        ST_LOCAL         R0, 72   # 0x0106
        BRA_PRED         0, L059a   # 0x010a
        ST_LOCAL         R11, 32   # 0x010e
        ANDI             R2, R9, 1   # 0x0112
        ADDI             R1, R1, -60   # 0x0116
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x011a
        SHLI             R1, R0, 2   # 0x011e
        ST_LOCAL         R1, 20   # 0x0122
        BRA_PRED         4, L0138   # 0x0126
        MOVI             R1, 0   # 0x012a
        C_MOV            R4, R1   # 0x012e
        MOVI             R9, 0   # 0x0130
        BRA              L044e   # 0x0134
L0138:  ST_LOCAL         R2, 76   # 0x0138
        MOVI             R4, 0   # 0x013c
        ANDI             R0, R0, -2   # 0x0140
        ST_LOCAL         R0, 24   # 0x0144
        MOVI             R1, 120   # 0x0148
        C_MOV            R2, R1   # 0x014c
        ST_LOCAL         R2, 44   # 0x014e
        MOVI             R1, 6   # 0x0152
        C_MOV            R2, R1   # 0x0156
        ST_LOCAL         R2, 56   # 0x0158
        MOVI             R1, 32767   # 0x015c
        C_MOV            R2, R1   # 0x0160
        ST_LOCAL         R2, 48   # 0x0162
        MOVI             R1, 1   # 0x0166
        C_MOV            R2, R1   # 0x016a
        ST_LOCAL         R2, 60   # 0x016c
        MOVI             R1, 7   # 0x0170
        C_MOV            R2, R1   # 0x0174
        ST_LOCAL         R2, 64   # 0x0176
        ST_LOCAL         R15, 28   # 0x017a
        ST_LOCAL         R13, 36   # 0x017e
        ST_LOCAL         R8, 40   # 0x0182
L0186:  ADDI             R9, R12, 16   # 0x0186
        ADD              R1, R5, R9, R0   # 0x018a
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x018e
        OR               R11, R5, R9, R0   # 0x0192
        ANDN             R1, R11, R1, R0   # 0x0196
        AND              R11, R5, R9, R0   # 0x019a
        C_OR             R1, R11   # 0x019e
        SHRI             R1, R1, 31   # 0x01a0
        SETP_EQ_NP       P1, R0, R1, R15   # 0x01a4
        ADD              R11, R6, R1, R0   # 0x01a8
        C_MOV            R1, R4   # 0x01ac
        SETP_LT_U_NP     P2, R0, R11, R8   # 0x01ae
        BRA_PRED         2, L01c4   # 0x01b2
        PAND             P0, 1, 0   # 0x01b6
        BRA_PRED         0, L01c4   # 0x01b8
        C_MOV            R11, R10   # 0x01bc
        C_MOV            R9, R12   # 0x01be
        BRA              L02d4   # 0x01c0
L01c4:  LD_LOCAL         R0, 16   # 0x01c4
        LD_LOCAL         R2, 20   # 0x01c8
        ADD              R11, R0, R2, R0   # 0x01cc
        ADD              R0, R5, R11, R0   # 0x01d0
        OR               R2, R5, R11, R0   # 0x01d4
        C_ANDN           R2, R0   # 0x01d8
        C_AND            R11, R5   # 0x01da
        C_OR             R2, R11   # 0x01dc
        ADDI             R11, R10, 4   # 0x01de
        ADD              R8, R5, R11, R0   # 0x01e2
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x01e6
        OR               R0, R5, R11, R0   # 0x01ea
        C_ANDN           R0, R8   # 0x01ee
        AND              R8, R5, R11, R0   # 0x01f0
        C_OR             R0, R8   # 0x01f4
        SHRI             R0, R0, 31   # 0x01f6
        SHRI             R2, R2, 31   # 0x01fa
        SETP_EQ_NP       P1, R0, R0, R2   # 0x01fe
        C_ADD            R0, R6   # 0x0202
        C_ADD            R2, R6   # 0x0204
        SETP_LT_U_NP     P2, R0, R0, R2   # 0x0206
        BRA_PRED         2, L021a   # 0x020a
        PAND             P0, 1, 0   # 0x020e
        BRA_PRED         0, L021a   # 0x0210
        C_MOV            R11, R10   # 0x0214
        C_MOV            R9, R12   # 0x0216
        C_BRA            L02ca   # 0x0218
L021a:  C_CHWIDTH        R0, 1   # 0x021a
        LD_LOCAL         R2, 32   # 0x021c
        XOR              R0, R1, R2, R0   # 0x0220
        C_CHWIDTH        R0, 0   # 0x0224
        SHLI             R0, R0, 3   # 0x0226
        LD_LOCAL         R2, 44   # 0x022a
        C_CHWIDTH        R2, 1   # 0x022e
        AND              R2, R0, R2, R0   # 0x0230
        LD_LOCAL         R0, 56   # 0x0234
        C_CHWIDTH        R0, 1   # 0x0238
        AND              R0, R1, R0, R0   # 0x023a
        OR               R0, R2, R0, R0   # 0x023e
        CHWIDTH_MULTI    5, 0   # 0x0242
        MULI             R0, R0, 257   # 0x0246
        C_CHWIDTH        R0, 1   # 0x024a
        LD_LOCAL         R13, 12   # 0x024c
        SHLI             R2, R13, 16   # 0x0250
        AND              R8, R2, R3, R0   # 0x0254
        ADD              R15, R2, R3, R0   # 0x0258
        C_OR             R2, R3   # 0x025c
        C_ANDN           R2, R15   # 0x025e
        C_OR             R2, R8   # 0x0260
        SHRI             R2, R2, 31   # 0x0262
        SHRI             R3, R13, 16   # 0x0266
        C_ADD            R2, R3   # 0x026a
        ST_GLOBAL_IDX    R15, R7, R12, 0, 0   # 0x026c
        ST_GLOBAL_IDX    R2, R7, R12, 0, 4   # 0x0270
        ADD              R2, R5, R12, R0   # 0x0274
        OR               R3, R5, R12, R0   # 0x0278
        C_ANDN           R3, R2   # 0x027c
        AND              R15, R5, R12, R0   # 0x027e
        C_OR             R3, R15   # 0x0282
        SHRI             R3, R3, 31   # 0x0284
        C_ADD            R3, R6   # 0x0288
        ST_GLOBAL_IDX    R3, R7, R14, 0, 4   # 0x028a
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x028e
        ADD              R2, R5, R10, R0   # 0x0292
        OR               R3, R5, R10, R0   # 0x0296
        C_ANDN           R3, R2   # 0x029a
        AND              R15, R5, R10, R0   # 0x029c
        C_OR             R3, R15   # 0x02a0
        LD_LOCAL         R15, 28   # 0x02a2
        SHRI             R3, R3, 31   # 0x02a6
        C_ADD            R3, R6   # 0x02aa
        ST_GLOBAL_IDX    R3, R7, R12, 0, 12   # 0x02ac
        ST_GLOBAL_IDX    R2, R7, R12, 0, 8   # 0x02b0
        LD_LOCAL         R3, 48   # 0x02b4
        C_CHWIDTH        R3, 1   # 0x02b8
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 2   # 0x02ba
        C_CHWIDTH        R3, 0   # 0x02be
        SZ_GLOBAL_ST_16  R0, R7, R10, 0, 0   # 0x02c0
        ST_LOCAL         R7, 12   # 0x02c4
        C_MOV            R3, R12   # 0x02c8
L02ca:  C_CHWIDTH        R0, 0   # 0x02ca
        LD_LOCAL         R8, 40   # 0x02cc
        LD_LOCAL         R13, 36   # 0x02d0
L02d4:  ADDI             R12, R9, 16   # 0x02d4
        ADD              R0, R5, R12, R0   # 0x02d8
        SETP_LT_U_NP     P0, R0, R0, R13   # 0x02dc
        OR               R2, R5, R12, R0   # 0x02e0
        ANDN             R0, R2, R0, R0   # 0x02e4
        AND              R2, R5, R12, R0   # 0x02e8
        C_OR             R0, R2   # 0x02ec
        SHRI             R0, R0, 31   # 0x02ee
        SETP_EQ_NP       P1, R0, R0, R15   # 0x02f2
        C_ADD            R0, R6   # 0x02f6
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x02f8
        BRA_PRED         2, L030e   # 0x02fc
        PAND             P0, 1, 0   # 0x0300
        BRA_PRED         0, L030e   # 0x0302
        C_MOV            R10, R11   # 0x0306
        C_MOV            R12, R9   # 0x0308
        BRA              L0434   # 0x030a
L030e:  LD_LOCAL         R0, 16   # 0x030e
        LD_LOCAL         R2, 20   # 0x0312
        C_ADD            R0, R2   # 0x0316
        ADD              R2, R5, R0, R0   # 0x0318
        OR               R15, R5, R0, R0   # 0x031c
        C_ANDN           R15, R2   # 0x0320
        C_AND            R0, R5   # 0x0322
        C_OR             R0, R15   # 0x0324
        ADDI             R10, R11, 4   # 0x0326
        ADD              R15, R5, R10, R0   # 0x032a
        SETP_LT_U_NP     P0, R0, R15, R2   # 0x032e
        OR               R2, R5, R10, R0   # 0x0332
        C_ANDN           R2, R15   # 0x0336
        AND              R15, R5, R10, R0   # 0x0338
        C_OR             R2, R15   # 0x033c
        SHRI             R2, R2, 31   # 0x033e
        SHRI             R0, R0, 31   # 0x0342
        SETP_EQ_NP       P1, R0, R2, R0   # 0x0346
        C_ADD            R2, R6   # 0x034a
        C_ADD            R0, R6   # 0x034c
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x034e
        BRA_PRED         2, L0362   # 0x0352
        PAND             P0, 1, 0   # 0x0356
        BRA_PRED         0, L0362   # 0x0358
        C_MOV            R10, R11   # 0x035c
        C_MOV            R12, R9   # 0x035e
        C_BRA            L0430   # 0x0360
L0362:  C_CHWIDTH        R0, 1   # 0x0362
        LD_LOCAL         R2, 60   # 0x0364
        C_CHWIDTH        R2, 1   # 0x0368
        OR               R2, R1, R2, R0   # 0x036a
        LD_LOCAL         R1, 32   # 0x036e
        XOR              R0, R2, R1, R0   # 0x0372
        C_CHWIDTH        R0, 0   # 0x0376
        LD_LOCAL         R1, 64   # 0x0378
        AND              R2, R2, R1, R0   # 0x037c
        SHLI             R0, R0, 3   # 0x0380
        LD_LOCAL         R1, 44   # 0x0384
        C_CHWIDTH        R1, 1   # 0x0388
        AND              R1, R0, R1, R0   # 0x038a
        C_CHWIDTH        R0, 1   # 0x038e
        OR               R0, R1, R2, R0   # 0x0390
        CHWIDTH_MULTI    7, 0   # 0x0394
        MULI             R0, R0, 257   # 0x0398
        C_MOV            R2, R0   # 0x039c
        ST_LOCAL         R2, 52   # 0x039e
        C_MOV            R0, R6   # 0x03a2
        C_MOV            R6, R13   # 0x03a4
        C_MOV            R13, R8   # 0x03a6
        LD_LOCAL         R8, 12   # 0x03a8
        SHLI             R1, R8, 16   # 0x03ac
        AND              R2, R1, R3, R0   # 0x03b0
        ADD              R15, R1, R3, R0   # 0x03b4
        C_OR             R1, R3   # 0x03b8
        C_ANDN           R1, R15   # 0x03ba
        C_OR             R1, R2   # 0x03bc
        SHRI             R1, R1, 31   # 0x03be
        SHRI             R2, R8, 16   # 0x03c2
        C_MOV            R8, R13   # 0x03c6
        C_MOV            R13, R6   # 0x03c8
        C_MOV            R6, R0   # 0x03ca
        C_ADD            R1, R2   # 0x03cc
        ST_GLOBAL_IDX    R15, R7, R9, 0, 0   # 0x03ce
        ST_GLOBAL_IDX    R1, R7, R9, 0, 4   # 0x03d2
        ADD              R1, R5, R9, R0   # 0x03d6
        OR               R2, R5, R9, R0   # 0x03da
        C_ANDN           R2, R1   # 0x03de
        AND              R3, R5, R9, R0   # 0x03e0
        C_OR             R2, R3   # 0x03e4
        SHRI             R2, R2, 31   # 0x03e6
        C_ADD            R2, R6   # 0x03ea
        ST_GLOBAL_IDX    R2, R7, R14, 0, 4   # 0x03ec
        ST_GLOBAL_IDX    R1, R7, R14, 0, 0   # 0x03f0
        ADD              R1, R5, R11, R0   # 0x03f4
        OR               R2, R5, R11, R0   # 0x03f8
        C_ANDN           R2, R1   # 0x03fc
        AND              R3, R5, R11, R0   # 0x03fe
        C_OR             R2, R3   # 0x0402
        SHRI             R2, R2, 31   # 0x0404
        C_ADD            R2, R6   # 0x0408
        ST_GLOBAL_IDX    R2, R7, R9, 0, 12   # 0x040a
        ST_GLOBAL_IDX    R1, R7, R9, 0, 8   # 0x040e
        LD_LOCAL         R3, 48   # 0x0412
        C_CHWIDTH        R3, 1   # 0x0416
        SZ_GLOBAL_ST_16  R3, R7, R11, 0, 2   # 0x0418
        C_CHWIDTH        R3, 0   # 0x041c
        LD_LOCAL         R3, 52   # 0x041e
        C_CHWIDTH        R3, 1   # 0x0422
        SZ_GLOBAL_ST_16  R3, R7, R11, 0, 0   # 0x0424
        C_CHWIDTH        R3, 0   # 0x0428
        ST_LOCAL         R7, 12   # 0x042a
        C_MOV            R3, R9   # 0x042e
L0430:  LD_LOCAL         R15, 28   # 0x0430
L0434:  C_ADDI           R4, 2   # 0x0434
        LD_LOCAL         R0, 24   # 0x0436
        SETP_EQ_NP       P0, R0, R0, R4   # 0x043a
        BRA_PRED         4, L0186   # 0x043e
        C_CHWIDTH        R4, 1   # 0x0442
        LD_LOCAL         R1, 12   # 0x0444
        C_MOV            R9, R3   # 0x0448
        LD_LOCAL         R2, 76   # 0x044a
L044e:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x044e
        LD_LOCAL         R11, 32   # 0x0452
        BRA_PRED         0, L05ac   # 0x0456
        LD_LOCAL         R0, 16   # 0x045a
        LD_LOCAL         R1, 20   # 0x045e
        C_ADD            R0, R1   # 0x0462
        ADD              R1, R5, R0, R0   # 0x0464
        OR               R9, R5, R0, R0   # 0x0468
        C_ANDN           R9, R1   # 0x046c
        C_AND            R0, R5   # 0x046e
        C_OR             R0, R9   # 0x0470
        ADDI             R9, R10, 4   # 0x0472
        ADD              R11, R5, R9, R0   # 0x0476
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x047a
        ST_PRED_LOCAL    1, 80   # 0x047e
        OR               R1, R5, R9, R0   # 0x0482
        C_ANDN           R1, R11   # 0x0486
        C_AND            R9, R5   # 0x0488
        C_OR             R1, R9   # 0x048a
        SHRI             R1, R1, 31   # 0x048c
        SHRI             R0, R0, 31   # 0x0490
        SETP_EQ_NP       P0, R0, R1, R0   # 0x0494
        ST_PRED_LOCAL    1, 84   # 0x0498
        C_ADD            R1, R6   # 0x049c
        C_ADD            R0, R6   # 0x049e
        SETP_LT_U_NP     P2, R0, R1, R0   # 0x04a0
        ADDI             R0, R12, 16   # 0x04a4
        ADD              R1, R5, R0, R0   # 0x04a8
        C_MOV            R2, R15   # 0x04ac
        SETP_LE_U_NP     P0, R0, R13, R1   # 0x04ae
        OR               R15, R5, R0, R0   # 0x04b2
        ANDN             R1, R15, R1, R0   # 0x04b6
        C_AND            R0, R5   # 0x04ba
        C_OR             R0, R1   # 0x04bc
        SHRI             R0, R0, 31   # 0x04be
        SETP_NE_NP       P1, R0, R0, R2   # 0x04c2
        POR              P0, 1, 0   # 0x04c6
        C_ADD            R0, R6   # 0x04c8
        SETP_LE_U_NP     P1, R0, R8, R0   # 0x04ca
        PAND             P0, 1, 0   # 0x04ce
        BRA_PRED         0, L05a2   # 0x04d0
        C_CHWIDTH        R4, 1   # 0x04d4
        LD_PRED_LOCAL    1, 80   # 0x04d6
        LD_PRED_LOCAL    2, 80   # 0x04da
        PAND             P0, 1, 0   # 0x04de
        POR              P0, 2, 0   # 0x04e0
        LD_LOCAL         R11, 32   # 0x04e2
        BRA_PRED         4, L059a   # 0x04e6
        LD_LOCAL         R15, 12   # 0x04ea
        SHLI             R0, R15, 16   # 0x04ee
        AND              R1, R0, R3, R0   # 0x04f2
        ADD              R2, R0, R3, R0   # 0x04f6
        C_OR             R0, R3   # 0x04fa
        C_ANDN           R0, R2   # 0x04fc
        C_OR             R0, R1   # 0x04fe
        SHRI             R0, R0, 31   # 0x0500
        SHRI             R1, R15, 16   # 0x0504
        C_ADD            R0, R1   # 0x0508
        ST_GLOBAL_IDX    R2, R7, R12, 0, 0   # 0x050a
        ST_GLOBAL_IDX    R0, R7, R12, 0, 4   # 0x050e
        ADD              R0, R5, R12, R0   # 0x0512
        OR               R1, R5, R12, R0   # 0x0516
        C_ANDN           R1, R0   # 0x051a
        AND              R2, R5, R12, R0   # 0x051c
        C_OR             R1, R2   # 0x0520
        SHRI             R1, R1, 31   # 0x0522
        C_ADD            R1, R6   # 0x0526
        ST_GLOBAL_IDX    R1, R7, R14, 0, 4   # 0x0528
        ST_GLOBAL_IDX    R0, R7, R14, 0, 0   # 0x052c
        ADD              R0, R5, R10, R0   # 0x0530
        OR               R1, R5, R10, R0   # 0x0534
        C_ANDN           R1, R0   # 0x0538
        AND              R2, R5, R10, R0   # 0x053a
        C_CHWIDTH        R5, 1   # 0x053e
        C_OR             R1, R2   # 0x0540
        SHRI             R1, R1, 31   # 0x0542
        C_ADD            R1, R6   # 0x0546
        C_CHWIDTH        R6, 1   # 0x0548
        ST_GLOBAL_IDX    R1, R7, R12, 0, 12   # 0x054a
        ST_GLOBAL_IDX    R0, R7, R12, 0, 8   # 0x054e
        MOVI             R0, 7   # 0x0552
        AND              R6, R4, R0, R0   # 0x0556
        C_CHWIDTH        R0, 1   # 0x055a
        XOR              R0, R4, R11, R0   # 0x055c
        C_CHWIDTH        R0, 0   # 0x0560
        MOVI             R1, 32767   # 0x0562
        C_CHWIDTH        R1, 1   # 0x0566
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 2   # 0x0568
        C_CHWIDTH        R1, 0   # 0x056c
        SHLI             R0, R0, 3   # 0x056e
        MOVI             R1, 120   # 0x0572
        AND              R5, R0, R1, R0   # 0x0576
        C_CHWIDTH        R0, 1   # 0x057a
        OR               R0, R5, R6, R0   # 0x057c
        CHWIDTH_MULTI    33, 0   # 0x0580
        MULI             R0, R0, 257   # 0x0584
        C_MOV            R1, R0   # 0x0588
        C_CHWIDTH        R0, 0   # 0x058a
        C_CHWIDTH        R1, 1   # 0x058c
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 0   # 0x058e
        C_CHWIDTH        R1, 0   # 0x0592
        C_MOV            R1, R7   # 0x0594
        C_MOV            R9, R12   # 0x0596
        C_BRA            L05ac   # 0x0598
L059a:  LD_LOCAL         R1, 12   # 0x059a
        C_MOV            R9, R3   # 0x059e
        C_BRA            L05ac   # 0x05a0
L05a2:  LD_LOCAL         R1, 12   # 0x05a2
        C_MOV            R9, R3   # 0x05a6
        LD_LOCAL         R11, 32   # 0x05a8
L05ac:  CHWIDTH_MULTI    80, 0   # 0x05ac
        LD_GLOBAL_IDX    R2, R1, R9, 0, 4   # 0x05b0
        LD_GLOBAL_IDX    R0, R1, R9, 0, 0   # 0x05b4
        MOVI             R5, 65535   # 0x05b8
        AND              R3, R2, R5, R0   # 0x05bc
        C_OR             R3, R0   # 0x05c0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x05c2
        BRA_PRED         0, L0668   # 0x05c6
        SHRI             R3, R0, 16   # 0x05ca
        SHLI             R2, R2, 16   # 0x05ce
        OR               R8, R2, R3, R0   # 0x05d2
        AND              R10, R0, R5, R0   # 0x05d6
        MOVI48           R0, 3435973837   # 0x05da
        LD_LOCAL         R2, 72   # 0x05e0
        MUL_HI_U         R0, R2, R0, R0   # 0x05e4
        MOVI             R2, 1   # 0x05e8
        C_SHRI           R0, 2   # 0x05ec
        MOVI             R3, 16383   # 0x05ee
        C_MOV            R6, R3   # 0x05f2
        MOVI             R3, 1792   # 0x05f4
        C_MOV            R4, R3   # 0x05f8
L05fa:  C_CHWIDTH        R12, 1   # 0x05fa
        C_CHWIDTH        R13, 0   # 0x05fc
        C_MOV            R3, R10   # 0x05fe
        C_MOV            R15, R8   # 0x0600
        C_MOV            R13, R2   # 0x0602
        C_CHWIDTH        R13, 1   # 0x0604
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0606
        C_ADDI           R2, 1   # 0x060a
        BRA_PRED         0, L062a   # 0x060c
        XOR              R13, R13, R11, R0   # 0x0610
        AND              R13, R13, R6, R0   # 0x0614
        C_MOV            R8, R2   # 0x0618
        C_CHWIDTH        R8, 1   # 0x061a
        C_CHWIDTH        R8, 0   # 0x061c
        SHLI             R8, R8, 8   # 0x061e
        AND              R12, R8, R4, R0   # 0x0622
        OR               R13, R12, R13, R0   # 0x0626
L062a:  LD_GLOBAL_IDX    R8, R1, R9, 0, 8   # 0x062a
        LD_GLOBAL_IDX    R1, R1, R9, 0, 12   # 0x062e
        SHLI             R1, R1, 16   # 0x0632
        SHRI             R9, R8, 16   # 0x0636
        C_OR             R1, R9   # 0x063a
        C_AND            R8, R5   # 0x063c
        SZ_GLOBAL_ST_16  R13, R1, R8, 0, 2   # 0x063e
        LD_GLOBAL_IDX    R1, R15, R3, 0, 4   # 0x0642
        LD_GLOBAL_IDX    R9, R15, R3, 0, 0   # 0x0646
        SHRI             R8, R9, 16   # 0x064a
        SHLI             R10, R1, 16   # 0x064e
        C_OR             R8, R10   # 0x0652
        C_AND            R1, R5   # 0x0654
        C_OR             R1, R9   # 0x0656
        AND              R10, R9, R5, R0   # 0x0658
        SETP_NE_NPI      P0, R0, R1, 0   # 0x065c
        C_MOV            R1, R15   # 0x0660
        C_MOV            R9, R3   # 0x0662
        BRA_PRED         0, L05fa   # 0x0664
L0668:  MOVI             R10, 1   # 0x0668
        MOVI             R6, 0   # 0x066c
L0670:  MOVI             R2, 0   # 0x0670
        MOVI             R4, 0   # 0x0674
        MOVI             R1, 0   # 0x0678
        MOVI             R0, 0   # 0x067c
        ST_LOCAL         R0, 12   # 0x0680
        ST_LOCAL         R0, 16   # 0x0684
        ST_LOCAL         R10, 28   # 0x0688
L068c:  ST_LOCAL         R2, 20   # 0x068c
        SETP_LT_NPI      P0, R0, R10, 1   # 0x0690
        BRA_PRED         0, L06d2   # 0x0694
        MOVI             R0, 0   # 0x0698
        C_MOV            R3, R7   # 0x069c
        C_MOV            R15, R14   # 0x069e
L06a0:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x06a0
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x06a4
        AND              R3, R8, R5, R0   # 0x06a8
        C_OR             R3, R2   # 0x06ac
        SETP_NE_NPI      P0, R0, R3, 0   # 0x06ae
        BRA_PRED         4, L06dc   # 0x06b2
        SHRI             R3, R2, 16   # 0x06b6
        SHLI             R15, R8, 16   # 0x06ba
        C_OR             R3, R15   # 0x06be
        AND              R15, R2, R5, R0   # 0x06c0
        C_ADDI           R0, 1   # 0x06c4
        SETP_EQ_NP       P0, R0, R10, R0   # 0x06c6
        BRA_PRED         4, L06a0   # 0x06ca
        C_MOV            R9, R10   # 0x06ce
        C_BRA            L06e8   # 0x06d0
L06d2:  MOVI             R9, 0   # 0x06d2
        C_MOV            R3, R7   # 0x06d6
        C_MOV            R15, R14   # 0x06d8
        C_BRA            L06e8   # 0x06da
L06dc:  MOVI             R3, 0   # 0x06dc
        ADDI             R9, R0, 1   # 0x06e0
        MOVI             R15, 0   # 0x06e4
L06e8:  LD_LOCAL         R0, 20   # 0x06e8
        C_ADDI           R0, 1   # 0x06ec
        ST_LOCAL         R0, 24   # 0x06ee
        C_MOV            R2, R7   # 0x06f2
        C_MOV            R0, R14   # 0x06f4
        C_MOV            R7, R3   # 0x06f6
        C_MOV            R14, R15   # 0x06f8
L06fa:  SETP_LT_NP       P0, R0, R6, R9   # 0x06fa
        BRA_PRED         0, L0730   # 0x06fe
        SHLI             R3, R7, 16   # 0x0702
        AND              R15, R3, R14, R0   # 0x0706
        ADD              R8, R3, R14, R0   # 0x070a
        C_OR             R3, R14   # 0x070e
        C_ANDN           R3, R8   # 0x0710
        C_OR             R3, R15   # 0x0712
        SHRI             R3, R3, 31   # 0x0714
        SHRI             R15, R7, 16   # 0x0718
        C_ADD            R3, R15   # 0x071c
        C_OR             R3, R8   # 0x071e
        SETP_LT_NPI      P0, R0, R10, 1   # 0x0720
        BRA_PRED         0, L0892   # 0x0724
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0728
        BRA_PRED         0, L0892   # 0x072c
L0730:  SETP_NE_NPI      P0, R0, R9, 0   # 0x0730
        BRA_PRED         4, L0802   # 0x0734
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0738
        BRA_PRED         0, L07d8   # 0x073c
        C_CHWIDTH        R12, 0   # 0x0740
        SHLI             R3, R7, 16   # 0x0742
        AND              R15, R3, R14, R0   # 0x0746
        ADD              R8, R3, R14, R0   # 0x074a
        C_OR             R3, R14   # 0x074e
        C_ANDN           R3, R8   # 0x0750
        C_OR             R3, R15   # 0x0752
        SHRI             R3, R3, 31   # 0x0754
        SHRI             R15, R7, 16   # 0x0758
        C_ADD            R3, R15   # 0x075c
        C_OR             R3, R8   # 0x075e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0760
        BRA_PRED         4, L07d8   # 0x0764
        C_CHWIDTH        R13, 1   # 0x0768
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x076a
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x076e
        SHLI             R15, R15, 16   # 0x0772
        SHRI             R8, R3, 16   # 0x0776
        C_OR             R15, R8   # 0x077a
        LD_GLOBAL_IDX    R8, R7, R14, 0, 8   # 0x077c
        LD_GLOBAL_IDX    R11, R7, R14, 0, 12   # 0x0780
        C_AND            R3, R5   # 0x0784
        SZ_GLOBAL_LD_U8  R13, R15, R3, 0, 1   # 0x0786
        SZ_GLOBAL_ST_8   R13, R15, R3, 0, 0   # 0x078a
        SHLI             R11, R11, 16   # 0x078e
        SHRI             R12, R8, 16   # 0x0792
        C_OR             R11, R12   # 0x0796
        C_AND            R8, R5   # 0x0798
        SZ_GLOBAL_LD_U8  R13, R11, R8, 0, 1   # 0x079a
        SZ_GLOBAL_ST_8   R13, R11, R8, 0, 0   # 0x079e
        SZ_GLOBAL_LD_U16 R13, R15, R3, 0, 2   # 0x07a2
        C_CHWIDTH        R3, 1   # 0x07a6
        SZ_GLOBAL_LD_U16 R3, R11, R8, 0, 2   # 0x07a8
        CVT_SEXT         R15, R3, R0, R0   # 0x07ac
        C_CHWIDTH        R3, 0   # 0x07b0
        CVT_SEXT         R3, R13, R0, R0   # 0x07b2
        SETP_LT_NP       P0, R0, R15, R3   # 0x07b6
        BRA_PRED         4, L07d8   # 0x07ba
        C_CHWIDTH        R13, 0   # 0x07be
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x07c0
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x07c4
        SHLI             R15, R15, 16   # 0x07c8
        SHRI             R8, R3, 16   # 0x07cc
        OR               R13, R15, R8, R0   # 0x07d0
        C_AND            R3, R5   # 0x07d4
        C_BRA            L081e   # 0x07d6
L07d8:  CHWIDTH_MULTI    12288, 0   # 0x07d8
        LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x07dc
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x07e0
        SHLI             R15, R15, 16   # 0x07e4
        SHRI             R8, R3, 16   # 0x07e8
        OR               R12, R15, R8, R0   # 0x07ec
        AND              R11, R3, R5, R0   # 0x07f0
        ADDI             R9, R9, -1   # 0x07f4
        C_MOV            R13, R7   # 0x07f8
        C_MOV            R3, R14   # 0x07fa
        C_MOV            R15, R2   # 0x07fc
        C_MOV            R8, R0   # 0x07fe
        C_BRA            L082c   # 0x0800
L0802:  C_CHWIDTH        R13, 0   # 0x0802
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x0804
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x0808
        SHLI             R15, R15, 16   # 0x080c
        SHRI             R8, R3, 16   # 0x0810
        OR               R13, R15, R8, R0   # 0x0814
        C_AND            R3, R5   # 0x0818
        MOVI             R9, 0   # 0x081a
L081e:  C_CHWIDTH        R12, 0   # 0x081e
        ADDI             R10, R10, -1   # 0x0820
        C_MOV            R12, R2   # 0x0824
        C_MOV            R11, R0   # 0x0826
        C_MOV            R15, R7   # 0x0828
        C_MOV            R8, R14   # 0x082a
L082c:  SHLI             R0, R4, 16   # 0x082c
        AND              R2, R0, R1, R0   # 0x0830
        ADD              R7, R0, R1, R0   # 0x0834
        C_OR             R0, R1   # 0x0838
        C_ANDN           R0, R7   # 0x083a
        C_OR             R0, R2   # 0x083c
        SHRI             R0, R0, 31   # 0x083e
        SHRI             R2, R4, 16   # 0x0842
        C_ADD            R0, R2   # 0x0846
        C_OR             R0, R7   # 0x0848
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x084a
        BRA_PRED         4, L085c   # 0x084e
        ST_LOCAL         R15, 12   # 0x0852
        ST_LOCAL         R8, 16   # 0x0856
        C_BRA            L0882   # 0x085a
L085c:  SHLI             R0, R15, 16   # 0x085c
        ADD              R2, R0, R8, R0   # 0x0860
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x0864
        OR               R7, R0, R8, R0   # 0x0868
        ANDN             R2, R7, R2, R0   # 0x086c
        C_AND            R0, R8   # 0x0870
        C_OR             R0, R2   # 0x0872
        SHRI             R0, R0, 31   # 0x0874
        SHRI             R2, R15, 16   # 0x0878
        C_ADD            R0, R2   # 0x087c
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x087e
L0882:  C_MOV            R2, R12   # 0x0882
        C_MOV            R0, R11   # 0x0884
        C_MOV            R7, R13   # 0x0886
        C_MOV            R14, R3   # 0x0888
        C_MOV            R4, R15   # 0x088a
        C_MOV            R1, R8   # 0x088c
        BRA              L06fa   # 0x088e
L0892:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0892
        LD_LOCAL         R10, 28   # 0x0896
        LD_LOCAL         R2, 24   # 0x089a
        BRA_PRED         4, L068c   # 0x089e
        ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x08a2
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x08a6
        C_SHLI           R10, 1   # 0x08aa
        LD_LOCAL         R0, 20   # 0x08ac
        SETP_NE_NPI      P0, R0, R0, 0   # 0x08b0
        LD_LOCAL         R1, 12   # 0x08b4
        C_MOV            R7, R1   # 0x08b8
        LD_LOCAL         R2, 16   # 0x08ba
        C_MOV            R14, R2   # 0x08be
        BRA_PRED         0, L0670   # 0x08c0
        CHWIDTH_MULTI    12288, 0   # 0x08c4
        LD_LOCAL         R14, 68   # 0x08c8
        C_RET            224   # 0x08cc
        ST_LOCAL         R14, 44   # 0x08ce
        ST_LOCAL         R6, 48   # 0x08d2
        ST_LOCAL         R5, 52   # 0x08d6
        ST_LOCAL         R3, 24   # 0x08da
        C_MOV            R0, R1   # 0x08de
        MOVI             R7, 1   # 0x08e0
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x08e4
        MOV_P            R7, 0, R4, R0, R0   # 0x08e8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x08ec
        BRA_PRED         0, L0912   # 0x08f0
        MOVI48           R15, 4294967295   # 0x08f4
        MOVI             R3, 8   # 0x08fa
L08fe:  ADDI             R4, R15, 2   # 0x08fe
        C_MUL_LO         R4, R3   # 0x0902
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0904
        C_ADDI           R3, 8   # 0x0908
        C_ADDI           R15, 1   # 0x090a
        BRA_PRED         0, L08fe   # 0x090c
        C_BRA            L0918   # 0x0910
L0912:  MOVI48           R15, 4294967295   # 0x0912
L0918:  SHLI             R1, R2, 16   # 0x0918
        LD_LOCAL         R0, 24   # 0x091c
        C_ADD            R0, R1   # 0x0920
        ST_LOCAL         R1, 56   # 0x0922
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0926
        SHRI             R3, R2, 16   # 0x092a
        ST_LOCAL         R3, 60   # 0x092e
        ADDI_P           R3, 0, R3, 1   # 0x0932
        C_NEG            R4, R0   # 0x0936
        ANDI             R1, R4, 3   # 0x0938
        ST_LOCAL         R1, 32   # 0x093c
        ADD              R4, R0, R1, R0   # 0x0940
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0944
        ADDI_P           R3, 0, R3, 1   # 0x0948
        MUL_LO           R1, R15, R15, R0   # 0x094c
        SHRI             R0, R1, 31   # 0x0950
        C_ADD            R0, R3   # 0x0954
        C_SHLI           R1, 1   # 0x0956
        ST_LOCAL         R1, 28   # 0x0958
        ADD              R3, R4, R1, R0   # 0x095c
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0960
        ADDI_P           R0, 0, R0, 1   # 0x0964
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0968
        BRA_PRED         0, L0af2   # 0x096c
        C_CHWIDTH        R0, 1   # 0x0970
        LD_LOCAL         R1, 24   # 0x0972
        C_MOV            R14, R1   # 0x0976
        MOVI             R9, 0   # 0x0978
        C_MOV            R6, R9   # 0x097c
        SUB              R0, R6, R14, R0   # 0x097e
        C_CHWIDTH        R0, 0   # 0x0982
        C_ANDI           R0, 3   # 0x0984
        ADD              R10, R1, R0, R0   # 0x0986
        MOVI             R11, 1   # 0x098a
        SHLI             R12, R15, 1   # 0x098e
        ANDI             R13, R15, -2   # 0x0992
        ANDI             R0, R15, 1   # 0x0996
        ST_LOCAL         R0, 12   # 0x099a
        LD_LOCAL         R0, 28   # 0x099e
        ADD              R14, R10, R0, R0   # 0x09a2
        MOVI48           R0, 4294901760   # 0x09a6
        MOVI             R3, 255   # 0x09ac
        C_MOV            R6, R3   # 0x09b0
        MOVI             R4, 0   # 0x09b2
        ST_LOCAL         R15, 36   # 0x09b6
        ST_LOCAL         R12, 40   # 0x09ba
L09be:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x09be
        BRA_PRED         4, L09cc   # 0x09c2
        MOVI             R8, 0   # 0x09c6
        C_BRA            L0a82   # 0x09ca
L09cc:  ST_LOCAL         R4, 20   # 0x09cc
        ST_LOCAL         R9, 16   # 0x09d0
        MOVI             R3, 0   # 0x09d4
        SHLI             R15, R11, 1   # 0x09d8
        MOVI             R8, 0   # 0x09dc
L09e0:  C_CHWIDTH        R5, 0   # 0x09e0
        ADD              R4, R11, R8, R0   # 0x09e2
        MUL_LO           R12, R7, R4, R0   # 0x09e6
        SRAI             R9, R12, 31   # 0x09ea
        SHRI             R9, R9, 16   # 0x09ee
        MADLO            R7, R7, R4, R9   # 0x09f2
        C_AND            R7, R0   # 0x09f6
        SUB              R7, R12, R7, R0   # 0x09f8
        ADD              R9, R14, R3, R0   # 0x09fc
        ADD              R12, R4, R7, R0   # 0x0a00
        SZ_GLOBAL_ST_16  R12, R2, R9, 0, 0   # 0x0a04
        ADD              R12, R10, R3, R0   # 0x0a08
        ADD              R5, R15, R3, R0   # 0x0a0c
        ADD              R1, R5, R7, R0   # 0x0a10
        C_CHWIDTH        R1, 1   # 0x0a14
        AND              R1, R1, R6, R0   # 0x0a16
        SZ_GLOBAL_ST_16  R1, R2, R12, 0, 0   # 0x0a1a
        C_CHWIDTH        R1, 0   # 0x0a1e
        ADDI             R1, R4, 1   # 0x0a20
        MUL_LO           R4, R7, R1, R0   # 0x0a24
        C_MOV            R0, R13   # 0x0a28
        SRAI             R13, R4, 31   # 0x0a2a
        SHRI             R13, R13, 16   # 0x0a2e
        MADLO            R7, R7, R1, R13   # 0x0a32
        C_MOV            R13, R0   # 0x0a36
        MOVI48           R0, 4294901760   # 0x0a38
        C_AND            R7, R0   # 0x0a3e
        SUB              R7, R4, R7, R0   # 0x0a40
        ADDI             R4, R9, 2   # 0x0a44
        C_ADD            R1, R7   # 0x0a48
        SZ_GLOBAL_ST_16  R1, R2, R4, 0, 0   # 0x0a4a
        ADD              R1, R5, R7, R0   # 0x0a4e
        C_CHWIDTH        R5, 1   # 0x0a52
        ADDI             R5, R1, 2   # 0x0a54
        AND              R5, R5, R6, R0   # 0x0a58
        ADDI             R1, R12, 2   # 0x0a5c
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0a60
        C_ADDI           R3, 4   # 0x0a64
        C_ADDI           R8, 2   # 0x0a66
        SETP_NE_NP       P0, R0, R13, R8   # 0x0a68
        BRA_PRED         0, L09e0   # 0x0a6c
        C_ADD            R11, R8   # 0x0a70
        LD_LOCAL         R15, 36   # 0x0a72
        LD_LOCAL         R9, 16   # 0x0a76
        LD_LOCAL         R12, 40   # 0x0a7a
        LD_LOCAL         R4, 20   # 0x0a7e
L0a82:  C_CHWIDTH        R5, 0   # 0x0a82
        LD_LOCAL         R0, 12   # 0x0a84
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0a88
        MOVI48           R0, 4294901760   # 0x0a8c
        BRA_PRED         0, L0ae0   # 0x0a92
        MUL_LO           R1, R4, R15, R0   # 0x0a96
        MUL_LO           R3, R7, R11, R0   # 0x0a9a
        C_MOV            R5, R4   # 0x0a9e
        SRAI             R4, R3, 31   # 0x0aa0
        SHRI             R4, R4, 16   # 0x0aa4
        MAD_ACC          R4, R7, R11   # 0x0aa8
        C_AND            R4, R0   # 0x0aaa
        SUB              R7, R3, R4, R0   # 0x0aac
        LD_LOCAL         R3, 24   # 0x0ab0
        LD_LOCAL         R4, 32   # 0x0ab4
        C_ADD            R3, R4   # 0x0ab8
        C_ADD            R1, R8   # 0x0aba
        C_SHLI           R1, 1   # 0x0abc
        C_ADD            R1, R3   # 0x0abe
        LD_LOCAL         R3, 28   # 0x0ac0
        C_ADD            R3, R1   # 0x0ac4
        ADD              R4, R7, R11, R0   # 0x0ac6
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x0aca
        ADD              R3, R4, R11, R0   # 0x0ace
        C_MOV            R4, R5   # 0x0ad2
        C_CHWIDTH        R5, 1   # 0x0ad4
        AND              R5, R3, R6, R0   # 0x0ad6
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0ada
        C_ADDI           R11, 1   # 0x0ade
L0ae0:  C_CHWIDTH        R5, 0   # 0x0ae0
        C_ADD            R14, R12   # 0x0ae2
        C_ADD            R10, R12   # 0x0ae4
        C_ADD            R9, R15   # 0x0ae6
        C_ADDI           R4, 1   # 0x0ae8
        SETP_NE_NP       P0, R0, R4, R15   # 0x0aea
        BRA_PRED         0, L09be   # 0x0aee
L0af2:  LD_LOCAL         R0, 24   # 0x0af2
        LD_LOCAL         R1, 32   # 0x0af6
        C_ADD            R0, R1   # 0x0afa
        LD_LOCAL         R7, 56   # 0x0afc
        ADD              R1, R7, R0, R0   # 0x0b00
        OR               R2, R7, R0, R0   # 0x0b04
        C_ANDN           R2, R1   # 0x0b08
        AND              R3, R7, R0, R0   # 0x0b0a
        C_OR             R2, R3   # 0x0b0e
        LD_LOCAL         R3, 28   # 0x0b10
        C_ADD            R0, R3   # 0x0b14
        C_ADD            R3, R0   # 0x0b16
        ADD              R4, R7, R3, R0   # 0x0b18
        C_NEG            R4, R4   # 0x0b1c
        C_ANDI           R4, 3   # 0x0b1e
        C_ADD            R3, R4   # 0x0b20
        ADD              R4, R7, R0, R0   # 0x0b22
        OR               R5, R7, R0, R0   # 0x0b26
        C_ANDN           R5, R4   # 0x0b2a
        C_AND            R0, R7   # 0x0b2c
        C_OR             R0, R5   # 0x0b2e
        LD_LOCAL         R5, 48   # 0x0b30
        LD_LOCAL         R6, 52   # 0x0b34
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x0b38
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x0b3c
        SHRI             R1, R2, 31   # 0x0b40
        LD_LOCAL         R2, 60   # 0x0b44
        C_ADD            R1, R2   # 0x0b48
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x0b4a
        SHRI             R0, R0, 31   # 0x0b4e
        C_ADD            R0, R2   # 0x0b52
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x0b54
        ADD              R0, R7, R3, R0   # 0x0b58
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x0b5c
        OR               R1, R7, R3, R0   # 0x0b60
        ANDN             R0, R1, R0, R0   # 0x0b64
        AND              R1, R7, R3, R0   # 0x0b68
        C_OR             R0, R1   # 0x0b6c
        SHRI             R0, R0, 31   # 0x0b6e
        C_ADD            R0, R2   # 0x0b72
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0b74
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0b78
        LD_LOCAL         R14, 44   # 0x0b7c
        C_MOV            R1, R15   # 0x0b80
        C_RET            224   # 0x0b82
        ST_LOCAL         R14, 12   # 0x0b84
        MOVI             R0, 0   # 0x0b88
        ST_LOCAL         R1, 16   # 0x0b8c
        ADDI             R5, R1, -1   # 0x0b90
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0b94
        BRA_PRED         0, L0ca0   # 0x0b98
        C_CHWIDTH        R2, 1   # 0x0b9c
        MOVI             R9, 0   # 0x0b9e
        MOVI             R6, 2   # 0x0ba2
        MOVI             R7, 65535   # 0x0ba6
        MOVI             R10, 0   # 0x0baa
        MOVI             R8, 0   # 0x0bae
L0bb2:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0bb2
        BRA_PRED         0, L0c24   # 0x0bb6
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0bba
        BRA_PRED         0, L0c14   # 0x0bbe
        ADD              R11, R4, R0, R0   # 0x0bc2
        MOVI             R12, 0   # 0x0bc6
L0bca:  ADD              R13, R11, R12, R0   # 0x0bca
        ADD              R15, R12, R10, R0   # 0x0bce
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0bd2
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0bd6
        ADDI             R14, R15, 1   # 0x0bda
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0bde
        ADDI             R1, R13, 1   # 0x0be2
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0be6
        ADDI             R1, R15, 2   # 0x0bea
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0bee
        ADDI             R14, R13, 2   # 0x0bf2
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0bf6
        ADDI             R1, R15, 3   # 0x0bfa
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0bfe
        ADDI             R14, R13, 3   # 0x0c02
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0c06
        C_ADDI           R12, 4   # 0x0c0a
        SETP_NE_NP       P0, R0, R8, R12   # 0x0c0c
        BRA_PRED         0, L0bca   # 0x0c10
L0c14:  C_ADD            R0, R8   # 0x0c14
        ADD              R1, R0, R4, R0   # 0x0c16
        MOVI             R14, 44   # 0x0c1a
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0c1e
        C_ADDI           R0, 1   # 0x0c22
L0c24:  C_CHWIDTH        R2, 1   # 0x0c24
        ADDI             R2, R2, 1   # 0x0c26
        C_CHWIDTH        R2, 0   # 0x0c2a
        ANDI             R10, R2, 7   # 0x0c2c
        MOVI             R8, 4   # 0x0c30
        SETP_LT_NP       P0, R0, R8, R10   # 0x0c34
        BRA_PRED         0, L0c52   # 0x0c38
        MOVI             R9, 0   # 0x0c3c
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0c40
        BRA_PRED         0, L0c70   # 0x0c44
        MOVI             R8, 8   # 0x0c48
        MOVI             R9, 32   # 0x0c4c
        C_BRA            L0c70   # 0x0c50
L0c52:  ADDI             R1, R10, -5   # 0x0c52
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0c56
        BRA_PRED         0, L0c68   # 0x0c5a
        MOVI             R8, 8   # 0x0c5e
        MOVI             R9, 96   # 0x0c62
        C_BRA            L0c70   # 0x0c66
L0c68:  MOVI             R8, 8   # 0x0c68
        MOVI             R9, 64   # 0x0c6c
L0c70:  ANDI             R1, R2, 24   # 0x0c70
        C_ADD            R1, R9   # 0x0c74
        LD_GLOBAL        R14, R6, 28   # 0x0c76
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0c7a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0c7e
        SHLI             R1, R1, 16   # 0x0c82
        SHRI             R14, R15, 16   # 0x0c86
        OR               R9, R1, R14, R0   # 0x0c8a
        AND              R10, R15, R7, R0   # 0x0c8e
        ADD              R1, R0, R8, R0   # 0x0c92
        C_ADDI           R1, 1   # 0x0c96
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0c98
        BRA_PRED         0, L0bb2   # 0x0c9c
L0ca0:  LD_LOCAL         R1, 16   # 0x0ca0
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0ca4
        BRA_PRED         0, L0d42   # 0x0ca8
        SUB              R2, R1, R0, R0   # 0x0cac
        ANDI             R5, R2, 7   # 0x0cb0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0cb4
        C_MOV            R2, R0   # 0x0cb8
        BRA_PRED         0, L0cda   # 0x0cba
        MOVI             R6, 0   # 0x0cbe
        C_MOV            R2, R0   # 0x0cc2
L0cc4:  ADD              R7, R4, R2, R0   # 0x0cc4
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0cc8
        C_ADDI           R2, 1   # 0x0ccc
        ADDI             R5, R5, -1   # 0x0cce
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0cd2
        BRA_PRED         0, L0cc4   # 0x0cd6
L0cda:  C_SUB            R0, R1   # 0x0cda
        MOVI48           R5, 4294967288   # 0x0cdc
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0ce2
        BRA_PRED         0, L0d42   # 0x0ce6
        ADDI             R0, R2, 7   # 0x0cea
        C_NEG            R1, R1   # 0x0cee
        MOVI             R2, 0   # 0x0cf0
L0cf4:  ADD              R5, R4, R0, R0   # 0x0cf4
        ADDI             R6, R5, -7   # 0x0cf8
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0cfc
        ADDI             R6, R5, -6   # 0x0d00
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d04
        ADDI             R6, R5, -5   # 0x0d08
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d0c
        ADDI             R6, R5, -4   # 0x0d10
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d14
        ADDI             R6, R5, -3   # 0x0d18
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d1c
        ADDI             R6, R5, -2   # 0x0d20
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d24
        ADDI             R6, R5, -1   # 0x0d28
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d2c
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0d30
        C_ADDI           R0, 8   # 0x0d34
        ADD              R5, R1, R0, R0   # 0x0d36
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0d3a
        BRA_PRED         0, L0cf4   # 0x0d3e
L0d42:  LD_LOCAL         R14, 12   # 0x0d42
        C_RET            224   # 0x0d46
        CHWIDTH_MULTI    12, 1   # 0x0d48
        C_MOV            R0, R1   # 0x0d4c
        C_CHWIDTH        R0, 1   # 0x0d4e
        XOR              R3, R0, R2, R0   # 0x0d50
        CHWIDTH_MULTI    13, 0   # 0x0d54
        C_ANDI           R3, 1   # 0x0d58
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d5a
        MOVI             R3, 40961   # 0x0d5e
        C_MOV            R7, R3   # 0x0d62
        C_CHWIDTH        R3, 1   # 0x0d64
        SHRI             R2, R2, 1   # 0x0d66
        XOR              R3, R2, R7, R0   # 0x0d6a
        C_CHWIDTH        R3, 0   # 0x0d6e
        MOV_P            R2, 0, R3, R0, R0   # 0x0d70
        C_CHWIDTH        R2, 1   # 0x0d74
        SHRI             R3, R0, 1   # 0x0d76
        C_CHWIDTH        R3, 1   # 0x0d7a
        XOR              R3, R3, R2, R0   # 0x0d7c
        CHWIDTH_MULTI    12, 0   # 0x0d80
        C_ANDI           R3, 1   # 0x0d84
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d86
        C_CHWIDTH        R3, 1   # 0x0d8a
        SHRI             R2, R2, 1   # 0x0d8c
        XOR              R3, R2, R7, R0   # 0x0d90
        C_CHWIDTH        R3, 0   # 0x0d94
        SEL              R2, 0, R3, R2, R0   # 0x0d96
        C_CHWIDTH        R2, 1   # 0x0d9a
        SHRI             R3, R0, 2   # 0x0d9c
        C_CHWIDTH        R3, 1   # 0x0da0
        XOR              R3, R3, R2, R0   # 0x0da2
        CHWIDTH_MULTI    12, 0   # 0x0da6
        C_ANDI           R3, 1   # 0x0daa
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0dac
        C_CHWIDTH        R3, 1   # 0x0db0
        SHRI             R2, R2, 1   # 0x0db2
        XOR              R3, R2, R7, R0   # 0x0db6
        C_CHWIDTH        R3, 0   # 0x0dba
        SEL              R2, 0, R3, R2, R0   # 0x0dbc
        C_CHWIDTH        R2, 1   # 0x0dc0
        SHRI             R3, R0, 3   # 0x0dc2
        C_CHWIDTH        R3, 1   # 0x0dc6
        XOR              R3, R3, R2, R0   # 0x0dc8
        CHWIDTH_MULTI    12, 0   # 0x0dcc
        C_ANDI           R3, 1   # 0x0dd0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0dd2
        C_CHWIDTH        R3, 1   # 0x0dd6
        SHRI             R2, R2, 1   # 0x0dd8
        XOR              R3, R2, R7, R0   # 0x0ddc
        C_CHWIDTH        R3, 0   # 0x0de0
        SEL              R2, 0, R3, R2, R0   # 0x0de2
        C_CHWIDTH        R2, 1   # 0x0de6
        SHRI             R3, R0, 4   # 0x0de8
        C_CHWIDTH        R3, 1   # 0x0dec
        XOR              R3, R3, R2, R0   # 0x0dee
        CHWIDTH_MULTI    12, 0   # 0x0df2
        C_ANDI           R3, 1   # 0x0df6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0df8
        C_CHWIDTH        R3, 1   # 0x0dfc
        SHRI             R2, R2, 1   # 0x0dfe
        XOR              R3, R2, R7, R0   # 0x0e02
        C_CHWIDTH        R3, 0   # 0x0e06
        SEL              R2, 0, R3, R2, R0   # 0x0e08
        C_CHWIDTH        R2, 1   # 0x0e0c
        SHRI             R3, R0, 5   # 0x0e0e
        C_CHWIDTH        R3, 1   # 0x0e12
        XOR              R3, R3, R2, R0   # 0x0e14
        CHWIDTH_MULTI    12, 0   # 0x0e18
        C_ANDI           R3, 1   # 0x0e1c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e1e
        C_CHWIDTH        R3, 1   # 0x0e22
        SHRI             R2, R2, 1   # 0x0e24
        XOR              R3, R2, R7, R0   # 0x0e28
        C_CHWIDTH        R3, 0   # 0x0e2c
        SEL              R2, 0, R3, R2, R0   # 0x0e2e
        C_CHWIDTH        R2, 1   # 0x0e32
        SHRI             R3, R0, 6   # 0x0e34
        C_CHWIDTH        R3, 1   # 0x0e38
        XOR              R3, R3, R2, R0   # 0x0e3a
        CHWIDTH_MULTI    12, 0   # 0x0e3e
        C_ANDI           R3, 1   # 0x0e42
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e44
        C_CHWIDTH        R3, 1   # 0x0e48
        SHRI             R2, R2, 1   # 0x0e4a
        XOR              R3, R2, R7, R0   # 0x0e4e
        C_CHWIDTH        R3, 0   # 0x0e52
        SEL              R2, 0, R3, R2, R0   # 0x0e54
        MOVI             R3, 128   # 0x0e58
        C_MOV            R6, R3   # 0x0e5c
        C_CHWIDTH        R3, 1   # 0x0e5e
        AND              R3, R0, R6, R0   # 0x0e60
        C_CHWIDTH        R3, 0   # 0x0e64
        SHRI             R3, R3, 7   # 0x0e66
        ANDI             R4, R2, 1   # 0x0e6a
        C_CHWIDTH        R2, 1   # 0x0e6e
        C_CHWIDTH        R2, 0   # 0x0e70
        SETP_EQ_NP       P0, R0, R3, R4   # 0x0e72
        C_CHWIDTH        R3, 1   # 0x0e76
        SHRI             R2, R2, 1   # 0x0e78
        XOR              R3, R2, R7, R0   # 0x0e7c
        C_CHWIDTH        R3, 0   # 0x0e80
        MOV_P            R3, 0, R2, R0, R0   # 0x0e82
        C_CHWIDTH        R3, 1   # 0x0e86
        SHRI             R2, R0, 8   # 0x0e88
        C_CHWIDTH        R2, 1   # 0x0e8c
        XOR              R2, R3, R2, R0   # 0x0e8e
        CHWIDTH_MULTI    12, 0   # 0x0e92
        C_ANDI           R2, 1   # 0x0e96
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0e98
        SHRI             R2, R3, 1   # 0x0e9c
        C_CHWIDTH        R3, 1   # 0x0ea0
        XOR              R3, R2, R7, R0   # 0x0ea2
        C_CHWIDTH        R3, 0   # 0x0ea6
        SEL              R2, 0, R3, R2, R0   # 0x0ea8
        C_CHWIDTH        R2, 1   # 0x0eac
        SHRI             R3, R0, 9   # 0x0eae
        C_CHWIDTH        R3, 1   # 0x0eb2
        XOR              R3, R3, R2, R0   # 0x0eb4
        CHWIDTH_MULTI    12, 0   # 0x0eb8
        C_ANDI           R3, 1   # 0x0ebc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ebe
        C_CHWIDTH        R3, 1   # 0x0ec2
        SHRI             R2, R2, 1   # 0x0ec4
        XOR              R3, R2, R7, R0   # 0x0ec8
        C_CHWIDTH        R3, 0   # 0x0ecc
        SEL              R2, 0, R3, R2, R0   # 0x0ece
        C_CHWIDTH        R2, 1   # 0x0ed2
        SHRI             R3, R0, 10   # 0x0ed4
        C_CHWIDTH        R3, 1   # 0x0ed8
        XOR              R3, R3, R2, R0   # 0x0eda
        CHWIDTH_MULTI    12, 0   # 0x0ede
        C_ANDI           R3, 1   # 0x0ee2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ee4
        C_CHWIDTH        R3, 1   # 0x0ee8
        SHRI             R2, R2, 1   # 0x0eea
        XOR              R3, R2, R7, R0   # 0x0eee
        C_CHWIDTH        R3, 0   # 0x0ef2
        SEL              R2, 0, R3, R2, R0   # 0x0ef4
        C_CHWIDTH        R2, 1   # 0x0ef8
        SHRI             R3, R0, 11   # 0x0efa
        C_CHWIDTH        R3, 1   # 0x0efe
        XOR              R3, R3, R2, R0   # 0x0f00
        CHWIDTH_MULTI    12, 0   # 0x0f04
        C_ANDI           R3, 1   # 0x0f08
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f0a
        C_CHWIDTH        R3, 1   # 0x0f0e
        SHRI             R2, R2, 1   # 0x0f10
        XOR              R3, R2, R7, R0   # 0x0f14
        C_CHWIDTH        R3, 0   # 0x0f18
        SEL              R2, 0, R3, R2, R0   # 0x0f1a
        C_CHWIDTH        R2, 1   # 0x0f1e
        SHRI             R3, R0, 12   # 0x0f20
        C_CHWIDTH        R3, 1   # 0x0f24
        XOR              R3, R3, R2, R0   # 0x0f26
        CHWIDTH_MULTI    12, 0   # 0x0f2a
        C_ANDI           R3, 1   # 0x0f2e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f30
        C_CHWIDTH        R3, 1   # 0x0f34
        SHRI             R2, R2, 1   # 0x0f36
        XOR              R3, R2, R7, R0   # 0x0f3a
        C_CHWIDTH        R3, 0   # 0x0f3e
        SEL              R2, 0, R3, R2, R0   # 0x0f40
        C_CHWIDTH        R2, 1   # 0x0f44
        SHRI             R3, R0, 13   # 0x0f46
        C_CHWIDTH        R3, 1   # 0x0f4a
        XOR              R3, R3, R2, R0   # 0x0f4c
        CHWIDTH_MULTI    12, 0   # 0x0f50
        C_ANDI           R3, 1   # 0x0f54
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f56
        C_CHWIDTH        R3, 1   # 0x0f5a
        SHRI             R2, R2, 1   # 0x0f5c
        XOR              R3, R2, R7, R0   # 0x0f60
        C_CHWIDTH        R3, 0   # 0x0f64
        SEL              R2, 0, R3, R2, R0   # 0x0f66
        C_CHWIDTH        R2, 1   # 0x0f6a
        SHRI             R3, R0, 14   # 0x0f6c
        C_CHWIDTH        R3, 1   # 0x0f70
        XOR              R3, R3, R2, R0   # 0x0f72
        CHWIDTH_MULTI    12, 0   # 0x0f76
        C_ANDI           R3, 1   # 0x0f7a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f7c
        C_CHWIDTH        R3, 1   # 0x0f80
        SHRI             R2, R2, 1   # 0x0f82
        XOR              R3, R2, R7, R0   # 0x0f86
        C_CHWIDTH        R3, 0   # 0x0f8a
        SEL              R2, 0, R3, R2, R0   # 0x0f8c
        SHRI             R0, R0, 15   # 0x0f90
        ANDI             R3, R2, 1   # 0x0f94
        C_CHWIDTH        R2, 1   # 0x0f98
        C_CHWIDTH        R2, 0   # 0x0f9a
        SETP_EQ_NP       P0, R0, R0, R3   # 0x0f9c
        SHRI             R0, R2, 1   # 0x0fa0
        C_CHWIDTH        R2, 1   # 0x0fa4
        XOR              R2, R0, R7, R0   # 0x0fa6
        C_CHWIDTH        R2, 0   # 0x0faa
        MOV_P            R2, 0, R0, R0, R0   # 0x0fac
        C_CHWIDTH        R2, 1   # 0x0fb0
        SHRI             R0, R1, 16   # 0x0fb2
        C_MOV            R5, R0   # 0x0fb6
        C_CHWIDTH        R0, 1   # 0x0fb8
        XOR              R0, R2, R5, R0   # 0x0fba
        CHWIDTH_MULTI    5, 0   # 0x0fbe
        C_ANDI           R0, 1   # 0x0fc2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0fc4
        SHRI             R0, R2, 1   # 0x0fc8
        C_CHWIDTH        R2, 1   # 0x0fcc
        XOR              R2, R0, R7, R0   # 0x0fce
        C_CHWIDTH        R2, 0   # 0x0fd2
        SEL              R0, 0, R2, R0, R0   # 0x0fd4
        SHRI             R2, R1, 17   # 0x0fd8
        C_XOR            R2, R0   # 0x0fdc
        C_CHWIDTH        R0, 1   # 0x0fde
        C_CHWIDTH        R0, 0   # 0x0fe0
        C_ANDI           R2, 1   # 0x0fe2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0fe4
        C_CHWIDTH        R2, 1   # 0x0fe8
        SHRI             R0, R0, 1   # 0x0fea
        XOR              R2, R0, R7, R0   # 0x0fee
        C_CHWIDTH        R2, 0   # 0x0ff2
        SEL              R0, 0, R2, R0, R0   # 0x0ff4
        SHRI             R2, R1, 18   # 0x0ff8
        C_XOR            R2, R0   # 0x0ffc
        C_CHWIDTH        R0, 1   # 0x0ffe
        C_CHWIDTH        R0, 0   # 0x1000
        C_ANDI           R2, 1   # 0x1002
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1004
        C_CHWIDTH        R2, 1   # 0x1008
        SHRI             R0, R0, 1   # 0x100a
        XOR              R2, R0, R7, R0   # 0x100e
        C_CHWIDTH        R2, 0   # 0x1012
        SEL              R0, 0, R2, R0, R0   # 0x1014
        SHRI             R2, R1, 19   # 0x1018
        C_XOR            R2, R0   # 0x101c
        C_CHWIDTH        R0, 1   # 0x101e
        C_CHWIDTH        R0, 0   # 0x1020
        C_ANDI           R2, 1   # 0x1022
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1024
        C_CHWIDTH        R2, 1   # 0x1028
        SHRI             R0, R0, 1   # 0x102a
        XOR              R2, R0, R7, R0   # 0x102e
        C_CHWIDTH        R2, 0   # 0x1032
        SEL              R0, 0, R2, R0, R0   # 0x1034
        SHRI             R2, R1, 20   # 0x1038
        C_XOR            R2, R0   # 0x103c
        C_CHWIDTH        R0, 1   # 0x103e
        C_CHWIDTH        R0, 0   # 0x1040
        C_ANDI           R2, 1   # 0x1042
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1044
        C_CHWIDTH        R2, 1   # 0x1048
        SHRI             R0, R0, 1   # 0x104a
        XOR              R2, R0, R7, R0   # 0x104e
        C_CHWIDTH        R2, 0   # 0x1052
        SEL              R0, 0, R2, R0, R0   # 0x1054
        SHRI             R2, R1, 21   # 0x1058
        C_XOR            R2, R0   # 0x105c
        C_CHWIDTH        R0, 1   # 0x105e
        C_CHWIDTH        R0, 0   # 0x1060
        C_ANDI           R2, 1   # 0x1062
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1064
        C_CHWIDTH        R2, 1   # 0x1068
        SHRI             R0, R0, 1   # 0x106a
        XOR              R2, R0, R7, R0   # 0x106e
        C_CHWIDTH        R2, 0   # 0x1072
        SEL              R0, 0, R2, R0, R0   # 0x1074
        SHRI             R2, R1, 22   # 0x1078
        C_XOR            R2, R0   # 0x107c
        C_CHWIDTH        R0, 1   # 0x107e
        C_CHWIDTH        R0, 0   # 0x1080
        C_ANDI           R2, 1   # 0x1082
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1084
        C_CHWIDTH        R2, 1   # 0x1088
        SHRI             R0, R0, 1   # 0x108a
        XOR              R2, R0, R7, R0   # 0x108e
        C_CHWIDTH        R2, 0   # 0x1092
        SEL              R0, 0, R2, R0, R0   # 0x1094
        C_CHWIDTH        R2, 1   # 0x1098
        AND              R2, R5, R6, R0   # 0x109a
        C_CHWIDTH        R2, 0   # 0x109e
        SHRI             R2, R2, 7   # 0x10a0
        ANDI             R3, R0, 1   # 0x10a4
        C_CHWIDTH        R0, 1   # 0x10a8
        C_CHWIDTH        R0, 0   # 0x10aa
        SETP_EQ_NP       P0, R0, R2, R3   # 0x10ac
        C_CHWIDTH        R2, 1   # 0x10b0
        SHRI             R0, R0, 1   # 0x10b2
        XOR              R2, R0, R7, R0   # 0x10b6
        C_CHWIDTH        R2, 0   # 0x10ba
        MOV_P            R2, 0, R0, R0, R0   # 0x10bc
        SHRI             R0, R1, 24   # 0x10c0
        C_XOR            R0, R2   # 0x10c4
        C_CHWIDTH        R2, 1   # 0x10c6
        C_CHWIDTH        R2, 0   # 0x10c8
        C_ANDI           R0, 1   # 0x10ca
        SETP_NE_NPI      P0, R0, R0, 0   # 0x10cc
        SHRI             R0, R2, 1   # 0x10d0
        C_CHWIDTH        R2, 1   # 0x10d4
        XOR              R2, R0, R7, R0   # 0x10d6
        C_CHWIDTH        R2, 0   # 0x10da
        SEL              R0, 0, R2, R0, R0   # 0x10dc
        SHRI             R2, R1, 25   # 0x10e0
        C_XOR            R2, R0   # 0x10e4
        C_CHWIDTH        R0, 1   # 0x10e6
        C_CHWIDTH        R0, 0   # 0x10e8
        C_ANDI           R2, 1   # 0x10ea
        SETP_NE_NPI      P0, R0, R2, 0   # 0x10ec
        C_CHWIDTH        R2, 1   # 0x10f0
        SHRI             R0, R0, 1   # 0x10f2
        XOR              R2, R0, R7, R0   # 0x10f6
        C_CHWIDTH        R2, 0   # 0x10fa
        SEL              R0, 0, R2, R0, R0   # 0x10fc
        SHRI             R2, R1, 26   # 0x1100
        C_XOR            R2, R0   # 0x1104
        C_CHWIDTH        R0, 1   # 0x1106
        C_CHWIDTH        R0, 0   # 0x1108
        C_ANDI           R2, 1   # 0x110a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x110c
        C_CHWIDTH        R2, 1   # 0x1110
        SHRI             R0, R0, 1   # 0x1112
        XOR              R2, R0, R7, R0   # 0x1116
        C_CHWIDTH        R2, 0   # 0x111a
        SEL              R0, 0, R2, R0, R0   # 0x111c
        SHRI             R2, R1, 27   # 0x1120
        C_XOR            R2, R0   # 0x1124
        C_CHWIDTH        R0, 1   # 0x1126
        C_CHWIDTH        R0, 0   # 0x1128
        C_ANDI           R2, 1   # 0x112a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x112c
        C_CHWIDTH        R2, 1   # 0x1130
        SHRI             R0, R0, 1   # 0x1132
        XOR              R2, R0, R7, R0   # 0x1136
        C_CHWIDTH        R2, 0   # 0x113a
        SEL              R0, 0, R2, R0, R0   # 0x113c
        SHRI             R2, R1, 28   # 0x1140
        C_XOR            R2, R0   # 0x1144
        C_CHWIDTH        R0, 1   # 0x1146
        C_CHWIDTH        R0, 0   # 0x1148
        C_ANDI           R2, 1   # 0x114a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x114c
        C_CHWIDTH        R2, 1   # 0x1150
        SHRI             R0, R0, 1   # 0x1152
        XOR              R2, R0, R7, R0   # 0x1156
        C_CHWIDTH        R2, 0   # 0x115a
        SEL              R0, 0, R2, R0, R0   # 0x115c
        SHRI             R2, R1, 29   # 0x1160
        C_XOR            R2, R0   # 0x1164
        C_CHWIDTH        R0, 1   # 0x1166
        C_CHWIDTH        R0, 0   # 0x1168
        C_ANDI           R2, 1   # 0x116a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x116c
        C_CHWIDTH        R2, 1   # 0x1170
        SHRI             R0, R0, 1   # 0x1172
        XOR              R2, R0, R7, R0   # 0x1176
        C_CHWIDTH        R2, 0   # 0x117a
        SEL              R0, 0, R2, R0, R0   # 0x117c
        SHRI             R2, R1, 30   # 0x1180
        C_XOR            R2, R0   # 0x1184
        C_CHWIDTH        R0, 1   # 0x1186
        C_CHWIDTH        R0, 0   # 0x1188
        C_ANDI           R2, 1   # 0x118a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x118c
        C_CHWIDTH        R2, 1   # 0x1190
        SHRI             R0, R0, 1   # 0x1192
        XOR              R2, R0, R7, R0   # 0x1196
        C_CHWIDTH        R2, 0   # 0x119a
        SEL              R0, 0, R2, R0, R0   # 0x119c
        SHRI             R1, R1, 31   # 0x11a0
        ANDI             R2, R0, 1   # 0x11a4
        C_CHWIDTH        R0, 1   # 0x11a8
        C_CHWIDTH        R0, 0   # 0x11aa
        SETP_EQ_NP       P0, R0, R1, R2   # 0x11ac
        C_CHWIDTH        R1, 1   # 0x11b0
        SHRI             R0, R0, 1   # 0x11b2
        XOR              R1, R0, R7, R0   # 0x11b6
        C_CHWIDTH        R1, 0   # 0x11ba
        MOV_P            R1, 0, R0, R0, R0   # 0x11bc
        MOVI             R0, 65535   # 0x11c0
        C_AND            R1, R0   # 0x11c4
        C_RET            224   # 0x11c6
        MOVI             R15, 2   # 0x11c8
        LD_GLOBAL        R15, R15, 24   # 0x11cc
        SRD              R0, 3   # 0x11d0
        C_ADD            R15, R0   # 0x11d2
        ST_LOCAL         R8, 64   # 0x11d4
        ST_LOCAL         R9, 68   # 0x11d8
        ST_LOCAL         R10, 72   # 0x11dc
        ST_LOCAL         R11, 76   # 0x11e0
        ST_LOCAL         R12, 80   # 0x11e4
        ST_LOCAL         R13, 84   # 0x11e8
        ST_LOCAL         R14, 44   # 0x11ec
        ST_LOCAL         R5, 52   # 0x11f0
        C_MOV            R13, R3   # 0x11f4
        C_MOV            R0, R2   # 0x11f6
        C_CHWIDTH        R2, 1   # 0x11f8
        ST_LOCAL         R1, 36   # 0x11fa
        MOVI             R1, 32   # 0x11fe
        SZ_GLOBAL_LD_U16 R2, R15, R1, 0, 0   # 0x1202
        C_CHWIDTH        R2, 0   # 0x1206
        ST_LOCAL         R2, 48   # 0x1208
        MOVI             R9, 0   # 0x120c
        ST_GLOBAL        R9, R15, 28   # 0x1210
        ST_GLOBAL        R9, R15, 24   # 0x1214
        ST_GLOBAL        R9, R15, 20   # 0x1218
        ST_GLOBAL        R9, R15, 16   # 0x121c
        ST_GLOBAL        R9, R15, 12   # 0x1220
        ST_GLOBAL        R9, R15, 8   # 0x1224
        ST_GLOBAL        R9, R15, 4   # 0x1228
        C_ST_GLOBAL      R9, R15   # 0x122c
        SZ_GLOBAL_LD_U8  R1, R0, R13, 0, 0   # 0x122e
        C_MOV            R8, R1   # 0x1232
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1234
        MOVI             R1, 0   # 0x1238
        ST_LOCAL         R1, 20   # 0x123c
        ST_LOCAL         R1, 24   # 0x1240
        ST_LOCAL         R1, 16   # 0x1244
        ST_LOCAL         R1, 12   # 0x1248
        ST_LOCAL         R1, 32   # 0x124c
        ST_LOCAL         R1, 28   # 0x1250
        BRA_PRED         0, L14c2   # 0x1254
        ST_LOCAL         R6, 60   # 0x1258
        ST_LOCAL         R4, 56   # 0x125c
        MOVI             R1, 255   # 0x1260
        C_MOV            R14, R1   # 0x1264
        MOVI             R7, 3   # 0x1266
        MOVI             R10, 245   # 0x126a
        MOVI             R2, 5   # 0x126e
        MOVI             R1, 223   # 0x1272
        C_MOV            R6, R1   # 0x1276
        ST_LOCAL         R6, 40   # 0x1278
        MOVI             R1, 0   # 0x127c
        ST_LOCAL         R1, 20   # 0x1280
        ST_LOCAL         R1, 24   # 0x1284
        ST_LOCAL         R1, 16   # 0x1288
        ST_LOCAL         R1, 12   # 0x128c
        ST_LOCAL         R1, 32   # 0x1290
        ST_LOCAL         R1, 28   # 0x1294
        C_MOV            R6, R8   # 0x1298
        MOVI             R4, 0   # 0x129a
        C_MOV            R3, R13   # 0x129e
L12a0:  C_CHWIDTH        R5, 1   # 0x12a0
        AND              R5, R6, R14, R0   # 0x12a2
        C_CHWIDTH        R5, 0   # 0x12a6
        SETP_NE_NPI      P0, R0, R5, 44   # 0x12a8
        ADDI             R11, R3, 1   # 0x12ac
        BRA_PRED         4, L1494   # 0x12b0
        SETP_LT_NP       P0, R0, R7, R4   # 0x12b4
        BRA_PRED         4, L12f0   # 0x12b8
        SETP_LT_NP       P0, R0, R2, R4   # 0x12bc
        BRA_PRED         0, L1320   # 0x12c0
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x12c4
        BRA_PRED         0, L1398   # 0x12c8
        SETP_EQ_NPI      P0, R0, R4, 5   # 0x12cc
        BRA_PRED         4, L147e   # 0x12d0
        C_CHWIDTH        R4, 1   # 0x12d4
        LD_LOCAL         R5, 40   # 0x12d6
        AND              R4, R6, R5, R0   # 0x12da
        C_CHWIDTH        R4, 0   # 0x12de
        SETP_NE_NPI      P0, R0, R4, 69   # 0x12e0
        BRA_PRED         0, L1420   # 0x12e4
        MOVI             R4, 3   # 0x12e8
        BRA              L143e   # 0x12ec
L12f0:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x12f0
        BRA_PRED         0, L135c   # 0x12f4
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x12f8
        BRA_PRED         0, L13cc   # 0x12fc
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1300
        BRA_PRED         4, L147e   # 0x1304
        SETP_EQ_NPI      P0, R0, R5, 45   # 0x1308
        BRA_PRED         0, L1318   # 0x130c
        SETP_NE_NPI      P0, R0, R5, 43   # 0x1310
        BRA_PRED         0, L145a   # 0x1314
L1318:  MOVI             R4, 6   # 0x1318
        BRA              L145e   # 0x131c
L1320:  SETP_EQ_NPI      P0, R0, R4, 6   # 0x1320
        BRA_PRED         0, L13a6   # 0x1324
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1328
        BRA_PRED         4, L147e   # 0x132c
        CHWIDTH_MULTI    80, 1   # 0x1330
        ADDI             R6, R6, -58   # 0x1334
        AND              R4, R6, R14, R0   # 0x1338
        C_CHWIDTH        R4, 0   # 0x133c
        SETP_LT_U_NP     P0, R0, R10, R4   # 0x133e
        MOVI             R4, 7   # 0x1342
        BRA_PRED         0, L147e   # 0x1346
        MOVI             R4, 1   # 0x134a
        LD_LOCAL         R5, 32   # 0x134e
        C_ADDI           R5, 1   # 0x1352
        ST_LOCAL         R5, 32   # 0x1354
        BRA              L147e   # 0x1358
L135c:  CHWIDTH_MULTI    80, 1   # 0x135c
        ADDI             R6, R6, -58   # 0x1360
        AND              R4, R6, R14, R0   # 0x1364
        C_CHWIDTH        R4, 0   # 0x1368
        SETP_LT_U_NP     P0, R0, R10, R4   # 0x136a
        MOVI             R4, 4   # 0x136e
        BRA_PRED         0, L1478   # 0x1372
        MOVI             R4, 2   # 0x1376
        SETP_EQ_NPI      P0, R0, R5, 43   # 0x137a
        BRA_PRED         0, L1478   # 0x137e
        SETP_EQ_NPI      P0, R0, R5, 45   # 0x1382
        BRA_PRED         0, L1478   # 0x1386
        SETP_NE_NPI      P0, R0, R5, 46   # 0x138a
        BRA_PRED         0, L146a   # 0x138e
        MOVI             R4, 5   # 0x1392
        C_BRA            L1478   # 0x1396
L1398:  SETP_NE_NPI      P0, R0, R5, 46   # 0x1398
        BRA_PRED         0, L13f6   # 0x139c
        MOVI             R4, 5   # 0x13a0
        C_BRA            L1414   # 0x13a4
L13a6:  CHWIDTH_MULTI    80, 1   # 0x13a6
        ADDI             R6, R6, -58   # 0x13aa
        AND              R4, R6, R14, R0   # 0x13ae
        C_CHWIDTH        R4, 0   # 0x13b2
        MOVI             R5, 246   # 0x13b4
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x13b8
        MOVI             R4, 1   # 0x13bc
        MOVI             R5, 7   # 0x13c0
        SEL              R4, 0, R4, R5, R0   # 0x13c4
        C_ADDI           R9, 1   # 0x13c8
        C_BRA            L147e   # 0x13ca
L13cc:  CHWIDTH_MULTI    80, 1   # 0x13cc
        ADDI             R6, R6, -58   # 0x13d0
        AND              R4, R6, R14, R0   # 0x13d4
        CHWIDTH_MULTI    80, 0   # 0x13d8
        MOVI             R6, 246   # 0x13dc
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x13e0
        BRA_PRED         4, L144a   # 0x13e4
        SETP_EQ_NPI      P0, R0, R5, 46   # 0x13e8
        MOVI             R4, 1   # 0x13ec
        SEL              R4, 0, R2, R4, R0   # 0x13f0
        C_BRA            L144e   # 0x13f4
L13f6:  CHWIDTH_MULTI    80, 1   # 0x13f6
        ADDI             R6, R6, -58   # 0x13fa
        AND              R4, R6, R14, R0   # 0x13fe
        C_CHWIDTH        R4, 0   # 0x1402
        SETP_LT_U_NP     P0, R0, R10, R4   # 0x1404
        MOVI             R4, 4   # 0x1408
        BRA_PRED         0, L147e   # 0x140c
        MOVI             R4, 1   # 0x1410
L1414:  LD_LOCAL         R5, 24   # 0x1414
        C_ADDI           R5, 1   # 0x1418
        ST_LOCAL         R5, 24   # 0x141a
        C_BRA            L147e   # 0x141e
L1420:  CHWIDTH_MULTI    80, 1   # 0x1420
        ADDI             R6, R6, -58   # 0x1424
        AND              R4, R6, R14, R0   # 0x1428
        C_CHWIDTH        R4, 0   # 0x142c
        SETP_LT_U_NP     P0, R0, R10, R4   # 0x142e
        MOVI             R4, 5   # 0x1432
        BRA_PRED         0, L147e   # 0x1436
        MOVI             R4, 1   # 0x143a
L143e:  LD_LOCAL         R5, 20   # 0x143e
        C_ADDI           R5, 1   # 0x1442
        ST_LOCAL         R5, 20   # 0x1444
        C_BRA            L147e   # 0x1448
L144a:  MOVI             R4, 4   # 0x144a
L144e:  LD_LOCAL         R5, 12   # 0x144e
        C_ADDI           R5, 1   # 0x1452
        ST_LOCAL         R5, 12   # 0x1454
        C_BRA            L147e   # 0x1458
L145a:  MOVI             R4, 1   # 0x145a
L145e:  LD_LOCAL         R5, 16   # 0x145e
        C_ADDI           R5, 1   # 0x1462
        ST_LOCAL         R5, 16   # 0x1464
        C_BRA            L147e   # 0x1468
L146a:  MOVI             R4, 1   # 0x146a
        LD_LOCAL         R5, 32   # 0x146e
        C_ADDI           R5, 1   # 0x1472
        ST_LOCAL         R5, 32   # 0x1474
L1478:  C_ADDI           R1, 1   # 0x1478
        ST_LOCAL         R1, 28   # 0x147a
L147e:  SZ_GLOBAL_LD_U8  R3, R0, R3, 0, 1   # 0x147e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1482
        BRA_PRED         0, L1494   # 0x1486
        C_CHWIDTH        R6, 0   # 0x148a
        SETP_EQ_NPI      P0, R0, R4, 1   # 0x148c
        BRA_PRED         4, L14b2   # 0x1490
L1494:  C_CHWIDTH        R6, 0   # 0x1494
        LD_GLOBAL_IDX    R3, R15, R4, 1, 0   # 0x1496
        C_ADDI           R3, 1   # 0x149a
        ST_GLOBAL_IDX    R3, R15, R4, 1, 0   # 0x149c
        SZ_GLOBAL_LD_U8  R3, R0, R11, 0, 0   # 0x14a0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x14a4
        BRA_PRED         0, L14ba   # 0x14a8
        C_CHWIDTH        R6, 0   # 0x14ac
        MOVI             R4, 0   # 0x14ae
L14b2:  C_MOV            R6, R3   # 0x14b2
        C_MOV            R3, R11   # 0x14b4
        BRA              L12a0   # 0x14b6
L14ba:  LD_LOCAL         R4, 56   # 0x14ba
        LD_LOCAL         R6, 60   # 0x14be
L14c2:  C_CHWIDTH        R6, 1   # 0x14c2
        LD_LOCAL         R2, 36   # 0x14c4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x14c8
        SHLI             R7, R0, 16   # 0x14cc
        CVT_SEXT         R14, R6, R0, R0   # 0x14d0
        ADD              R10, R13, R2, R0   # 0x14d4
        SHRI             R11, R0, 16   # 0x14d8
        BRA_PRED         0, L155c   # 0x14dc
        C_CHWIDTH        R6, 0   # 0x14e0
        C_MOV            R6, R4   # 0x14e2
        ADD              R2, R13, R7, R0   # 0x14e4
        ADD              R1, R14, R7, R0   # 0x14e8
        C_ADD            R2, R14   # 0x14ec
        C_NOT            R2, R2   # 0x14ee
        C_MOV            R4, R13   # 0x14f0
L14f2:  SZ_GLOBAL_LD_U8  R3, R0, R4, 0, 0   # 0x14f2
        SETP_EQ_NPI      P0, R0, R3, 44   # 0x14f6
        BRA_PRED         0, L150a   # 0x14fa
        C_CHWIDTH        R3, 1   # 0x14fe
        XOR              R3, R3, R6, R0   # 0x1500
        C_CHWIDTH        R3, 0   # 0x1504
        SZ_GLOBAL_ST_8   R3, R0, R4, 0, 0   # 0x1506
L150a:  ADD              R3, R14, R4, R0   # 0x150a
        OR               R5, R7, R3, R0   # 0x150e
        C_AND            R5, R2   # 0x1512
        AND              R8, R7, R3, R0   # 0x1514
        C_OR             R5, R8   # 0x1518
        C_ADD            R4, R1   # 0x151a
        ADD              R8, R7, R10, R0   # 0x151c
        SETP_LT_U_NP     P0, R0, R4, R8   # 0x1520
        OR               R4, R7, R10, R0   # 0x1524
        C_ANDN           R4, R8   # 0x1528
        AND              R8, R7, R10, R0   # 0x152a
        C_OR             R4, R8   # 0x152e
        SHRI             R4, R4, 31   # 0x1530
        SHRI             R5, R5, 31   # 0x1534
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1538
        C_ADD            R4, R11   # 0x153c
        C_ADD            R5, R11   # 0x153e
        SETP_LT_U_NP     P2, R0, R5, R4   # 0x1540
        C_SUB            R2, R14   # 0x1544
        C_MOV            R4, R3   # 0x1546
        BRA_PRED         2, L14f2   # 0x1548
        PAND             P0, 1, 0   # 0x154c
        C_MOV            R4, R3   # 0x154e
        BRA_PRED         0, L14f2   # 0x1550
        C_CHWIDTH        R8, 1   # 0x1554
        SZ_GLOBAL_LD_U8  R8, R0, R13, 0, 0   # 0x1556
        C_CHWIDTH        R8, 0   # 0x155a
L155c:  C_CHWIDTH        R6, 0   # 0x155c
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x155e
        BRA_PRED         0, L17b2   # 0x1562
        MOVI             R1, 0   # 0x1566
        MOVI             R2, 255   # 0x156a
        C_MOV            R4, R2   # 0x156e
        MOVI             R12, 3   # 0x1570
        MOVI             R3, 223   # 0x1574
        C_MOV            R6, R3   # 0x1578
        ST_LOCAL         R6, 40   # 0x157a
        C_MOV            R3, R13   # 0x157e
L1580:  C_CHWIDTH        R6, 1   # 0x1580
        AND              R6, R8, R4, R0   # 0x1582
        C_CHWIDTH        R6, 0   # 0x1586
        SETP_NE_NPI      P0, R0, R6, 44   # 0x1588
        ADDI             R5, R3, 1   # 0x158c
        BRA_PRED         4, L1790   # 0x1590
        SETP_LT_NP       P0, R0, R12, R1   # 0x1594
        BRA_PRED         4, L15d4   # 0x1598
        MOVI             R2, 5   # 0x159c
        SETP_LT_NP       P0, R0, R2, R1   # 0x15a0
        BRA_PRED         0, L1604   # 0x15a4
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x15a8
        BRA_PRED         0, L1686   # 0x15ac
        SETP_EQ_NPI      P0, R0, R1, 5   # 0x15b0
        BRA_PRED         4, L177c   # 0x15b4
        C_CHWIDTH        R1, 1   # 0x15b8
        LD_LOCAL         R6, 40   # 0x15ba
        AND              R1, R8, R6, R0   # 0x15be
        C_CHWIDTH        R1, 0   # 0x15c2
        SETP_NE_NPI      P0, R0, R1, 69   # 0x15c4
        BRA_PRED         0, L1716   # 0x15c8
        MOVI             R1, 3   # 0x15cc
        BRA              L1738   # 0x15d0
L15d4:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x15d4
        BRA_PRED         0, L1644   # 0x15d8
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x15dc
        BRA_PRED         0, L16ba   # 0x15e0
        SETP_EQ_NPI      P0, R0, R1, 3   # 0x15e4
        BRA_PRED         4, L177c   # 0x15e8
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x15ec
        BRA_PRED         0, L15fc   # 0x15f0
        SETP_NE_NPI      P0, R0, R6, 43   # 0x15f4
        BRA_PRED         0, L1754   # 0x15f8
L15fc:  MOVI             R1, 6   # 0x15fc
        BRA              L1758   # 0x1600
L1604:  SETP_EQ_NPI      P0, R0, R1, 6   # 0x1604
        BRA_PRED         0, L1694   # 0x1608
        SETP_EQ_NPI      P0, R0, R1, 7   # 0x160c
        BRA_PRED         4, L177c   # 0x1610
        CHWIDTH_MULTI    66, 1   # 0x1614
        ADDI             R6, R8, -58   # 0x1618
        AND              R1, R6, R4, R0   # 0x161c
        C_CHWIDTH        R1, 0   # 0x1620
        MOVI             R2, 245   # 0x1622
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1626
        MOVI             R1, 7   # 0x162a
        BRA_PRED         0, L177c   # 0x162e
        MOVI             R1, 1   # 0x1632
        LD_LOCAL         R2, 32   # 0x1636
        C_ADDI           R2, 1   # 0x163a
        ST_LOCAL         R2, 32   # 0x163c
        BRA              L177c   # 0x1640
L1644:  CHWIDTH_MULTI    6, 1   # 0x1644
        ADDI             R2, R8, -58   # 0x1648
        AND              R1, R2, R4, R0   # 0x164c
        CHWIDTH_MULTI    6, 0   # 0x1650
        MOVI             R2, 245   # 0x1654
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1658
        MOVI             R1, 4   # 0x165c
        BRA_PRED         0, L1772   # 0x1660
        MOVI             R1, 2   # 0x1664
        SETP_EQ_NPI      P0, R0, R6, 43   # 0x1668
        BRA_PRED         0, L1772   # 0x166c
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x1670
        BRA_PRED         0, L1772   # 0x1674
        SETP_NE_NPI      P0, R0, R6, 46   # 0x1678
        BRA_PRED         0, L1764   # 0x167c
        MOVI             R1, 5   # 0x1680
        C_BRA            L1772   # 0x1684
L1686:  SETP_NE_NPI      P0, R0, R6, 46   # 0x1686
        BRA_PRED         0, L16e8   # 0x168a
        MOVI             R1, 5   # 0x168e
        C_BRA            L170a   # 0x1692
L1694:  CHWIDTH_MULTI    66, 1   # 0x1694
        ADDI             R6, R8, -58   # 0x1698
        AND              R1, R6, R4, R0   # 0x169c
        C_CHWIDTH        R1, 0   # 0x16a0
        MOVI             R2, 246   # 0x16a2
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x16a6
        MOVI             R1, 1   # 0x16aa
        MOVI             R2, 7   # 0x16ae
        SEL              R1, 0, R1, R2, R0   # 0x16b2
        C_ADDI           R9, 1   # 0x16b6
        C_BRA            L177c   # 0x16b8
L16ba:  CHWIDTH_MULTI    6, 1   # 0x16ba
        ADDI             R2, R8, -58   # 0x16be
        AND              R1, R2, R4, R0   # 0x16c2
        CHWIDTH_MULTI    6, 0   # 0x16c6
        MOVI             R2, 246   # 0x16ca
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x16ce
        BRA_PRED         4, L1744   # 0x16d2
        SETP_EQ_NPI      P0, R0, R6, 46   # 0x16d6
        MOVI             R1, 5   # 0x16da
        MOVI             R2, 1   # 0x16de
        SEL              R1, 0, R1, R2, R0   # 0x16e2
        C_BRA            L1748   # 0x16e6
L16e8:  CHWIDTH_MULTI    66, 1   # 0x16e8
        ADDI             R6, R8, -58   # 0x16ec
        AND              R1, R6, R4, R0   # 0x16f0
        C_CHWIDTH        R1, 0   # 0x16f4
        MOVI             R2, 245   # 0x16f6
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x16fa
        MOVI             R1, 4   # 0x16fe
        BRA_PRED         0, L177c   # 0x1702
        MOVI             R1, 1   # 0x1706
L170a:  LD_LOCAL         R2, 24   # 0x170a
        C_ADDI           R2, 1   # 0x170e
        ST_LOCAL         R2, 24   # 0x1710
        C_BRA            L177c   # 0x1714
L1716:  CHWIDTH_MULTI    66, 1   # 0x1716
        ADDI             R6, R8, -58   # 0x171a
        AND              R1, R6, R4, R0   # 0x171e
        C_CHWIDTH        R1, 0   # 0x1722
        MOVI             R2, 245   # 0x1724
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1728
        MOVI             R1, 5   # 0x172c
        BRA_PRED         0, L177c   # 0x1730
        MOVI             R1, 1   # 0x1734
L1738:  LD_LOCAL         R2, 20   # 0x1738
        C_ADDI           R2, 1   # 0x173c
        ST_LOCAL         R2, 20   # 0x173e
        C_BRA            L177c   # 0x1742
L1744:  MOVI             R1, 4   # 0x1744
L1748:  LD_LOCAL         R2, 12   # 0x1748
        C_ADDI           R2, 1   # 0x174c
        ST_LOCAL         R2, 12   # 0x174e
        C_BRA            L177c   # 0x1752
L1754:  MOVI             R1, 1   # 0x1754
L1758:  LD_LOCAL         R2, 16   # 0x1758
        C_ADDI           R2, 1   # 0x175c
        ST_LOCAL         R2, 16   # 0x175e
        C_BRA            L177c   # 0x1762
L1764:  MOVI             R1, 1   # 0x1764
        LD_LOCAL         R2, 32   # 0x1768
        C_ADDI           R2, 1   # 0x176c
        ST_LOCAL         R2, 32   # 0x176e
L1772:  LD_LOCAL         R2, 28   # 0x1772
        C_ADDI           R2, 1   # 0x1776
        ST_LOCAL         R2, 28   # 0x1778
L177c:  SZ_GLOBAL_LD_U8  R3, R0, R3, 0, 1   # 0x177c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1780
        BRA_PRED         0, L1790   # 0x1784
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1788
        BRA_PRED         4, L17aa   # 0x178c
L1790:  LD_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x1790
        C_ADDI           R2, 1   # 0x1794
        ST_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x1796
        SZ_GLOBAL_LD_U8  R3, R0, R5, 0, 0   # 0x179a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x179e
        BRA_PRED         0, L17b2   # 0x17a2
        MOVI             R1, 0   # 0x17a6
L17aa:  C_MOV            R8, R3   # 0x17aa
        C_MOV            R3, R5   # 0x17ac
        BRA              L1580   # 0x17ae
L17b2:  C_CHWIDTH        R6, 0   # 0x17b2
        LD_LOCAL         R1, 36   # 0x17b4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x17b8
        BRA_PRED         0, L1836   # 0x17bc
        LD_LOCAL         R1, 52   # 0x17c0
        C_MOV            R6, R1   # 0x17c4
        ADD              R2, R13, R7, R0   # 0x17c6
        ADD              R1, R14, R7, R0   # 0x17ca
        C_ADD            R2, R14   # 0x17ce
        C_NOT            R2, R2   # 0x17d0
L17d2:  SZ_GLOBAL_LD_U8  R3, R0, R13, 0, 0   # 0x17d2
        SETP_EQ_NPI      P0, R0, R3, 44   # 0x17d6
        BRA_PRED         0, L17ea   # 0x17da
        C_CHWIDTH        R3, 1   # 0x17de
        XOR              R3, R3, R6, R0   # 0x17e0
        C_CHWIDTH        R3, 0   # 0x17e4
        SZ_GLOBAL_ST_8   R3, R0, R13, 0, 0   # 0x17e6
L17ea:  ADD              R3, R14, R13, R0   # 0x17ea
        OR               R4, R7, R3, R0   # 0x17ee
        C_AND            R4, R2   # 0x17f2
        AND              R5, R7, R3, R0   # 0x17f4
        C_OR             R4, R5   # 0x17f8
        ADD              R5, R1, R13, R0   # 0x17fa
        ADD              R8, R7, R10, R0   # 0x17fe
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1802
        OR               R5, R7, R10, R0   # 0x1806
        C_ANDN           R5, R8   # 0x180a
        AND              R8, R7, R10, R0   # 0x180c
        C_OR             R5, R8   # 0x1810
        SHRI             R5, R5, 31   # 0x1812
        SHRI             R4, R4, 31   # 0x1816
        SETP_EQ_NP       P1, R0, R4, R5   # 0x181a
        C_ADD            R5, R11   # 0x181e
        C_ADD            R4, R11   # 0x1820
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1822
        C_SUB            R2, R14   # 0x1826
        C_MOV            R13, R3   # 0x1828
        BRA_PRED         2, L17d2   # 0x182a
        PAND             P0, 1, 0   # 0x182e
        C_MOV            R13, R3   # 0x1830
        BRA_PRED         0, L17d2   # 0x1832
L1836:  C_LD_GLOBAL      R1, R15   # 0x1836
        LD_LOCAL         R2, 48   # 0x1838
        CALL             R14, 129668   # 0x183c
        MOVI             R15, 2   # 0x1840
        LD_GLOBAL        R15, R15, 24   # 0x1844
        SRD              R3, 3   # 0x1848
        C_ADD            R15, R3   # 0x184a
        C_MOV            R2, R1   # 0x184c
        LD_LOCAL         R1, 28   # 0x184e
        CALL             R14, 129657   # 0x1852
        MOVI             R15, 2   # 0x1856
        LD_GLOBAL        R15, R15, 24   # 0x185a
        SRD              R3, 3   # 0x185e
        C_ADD            R15, R3   # 0x1860
        C_MOV            R2, R1   # 0x1862
        LD_GLOBAL        R1, R15, 4   # 0x1864
        CALL             R14, 129646   # 0x1868
        MOVI             R15, 2   # 0x186c
        LD_GLOBAL        R15, R15, 24   # 0x1870
        SRD              R3, 3   # 0x1874
        C_ADD            R15, R3   # 0x1876
        C_MOV            R2, R1   # 0x1878
        LD_LOCAL         R1, 32   # 0x187a
        CALL             R14, 129635   # 0x187e
        MOVI             R15, 2   # 0x1882
        LD_GLOBAL        R15, R15, 24   # 0x1886
        SRD              R3, 3   # 0x188a
        C_ADD            R15, R3   # 0x188c
        C_MOV            R2, R1   # 0x188e
        LD_GLOBAL        R1, R15, 8   # 0x1890
        CALL             R14, 129624   # 0x1894
        MOVI             R15, 2   # 0x1898
        LD_GLOBAL        R15, R15, 24   # 0x189c
        SRD              R3, 3   # 0x18a0
        C_ADD            R15, R3   # 0x18a2
        C_MOV            R2, R1   # 0x18a4
        LD_LOCAL         R1, 12   # 0x18a6
        CALL             R14, 129613   # 0x18aa
        MOVI             R15, 2   # 0x18ae
        LD_GLOBAL        R15, R15, 24   # 0x18b2
        SRD              R3, 3   # 0x18b6
        C_ADD            R15, R3   # 0x18b8
        C_MOV            R2, R1   # 0x18ba
        LD_GLOBAL        R1, R15, 12   # 0x18bc
        CALL             R14, 129602   # 0x18c0
        MOVI             R15, 2   # 0x18c4
        LD_GLOBAL        R15, R15, 24   # 0x18c8
        SRD              R3, 3   # 0x18cc
        C_ADD            R15, R3   # 0x18ce
        C_MOV            R2, R1   # 0x18d0
        LD_LOCAL         R1, 16   # 0x18d2
        CALL             R14, 129591   # 0x18d6
        MOVI             R15, 2   # 0x18da
        LD_GLOBAL        R15, R15, 24   # 0x18de
        SRD              R3, 3   # 0x18e2
        C_ADD            R15, R3   # 0x18e4
        C_MOV            R2, R1   # 0x18e6
        LD_GLOBAL        R1, R15, 16   # 0x18e8
        CALL             R14, 129580   # 0x18ec
        MOVI             R15, 2   # 0x18f0
        LD_GLOBAL        R15, R15, 24   # 0x18f4
        SRD              R3, 3   # 0x18f8
        C_ADD            R15, R3   # 0x18fa
        C_MOV            R2, R1   # 0x18fc
        LD_LOCAL         R1, 24   # 0x18fe
        CALL             R14, 129569   # 0x1902
        MOVI             R15, 2   # 0x1906
        LD_GLOBAL        R15, R15, 24   # 0x190a
        SRD              R3, 3   # 0x190e
        C_ADD            R15, R3   # 0x1910
        C_MOV            R2, R1   # 0x1912
        LD_GLOBAL        R1, R15, 20   # 0x1914
        CALL             R14, 129558   # 0x1918
        MOVI             R15, 2   # 0x191c
        LD_GLOBAL        R15, R15, 24   # 0x1920
        SRD              R3, 3   # 0x1924
        C_ADD            R15, R3   # 0x1926
        C_MOV            R2, R1   # 0x1928
        LD_LOCAL         R1, 20   # 0x192a
        CALL             R14, 129547   # 0x192e
        MOVI             R15, 2   # 0x1932
        LD_GLOBAL        R15, R15, 24   # 0x1936
        SRD              R3, 3   # 0x193a
        C_ADD            R15, R3   # 0x193c
        C_MOV            R2, R1   # 0x193e
        LD_GLOBAL        R1, R15, 24   # 0x1940
        CALL             R14, 129536   # 0x1944
        MOVI             R15, 2   # 0x1948
        LD_GLOBAL        R15, R15, 24   # 0x194c
        SRD              R3, 3   # 0x1950
        C_ADD            R15, R3   # 0x1952
        C_MOV            R2, R1   # 0x1954
        C_MOV            R1, R9   # 0x1956
        CALL             R14, 129526   # 0x1958
        MOVI             R15, 2   # 0x195c
        LD_GLOBAL        R15, R15, 24   # 0x1960
        SRD              R3, 3   # 0x1964
        C_ADD            R15, R3   # 0x1966
        C_MOV            R2, R1   # 0x1968
        LD_GLOBAL        R1, R15, 28   # 0x196a
        CALL             R14, 129515   # 0x196e
        MOVI             R15, 2   # 0x1972
        LD_GLOBAL        R15, R15, 24   # 0x1976
        SRD              R3, 3   # 0x197a
        C_ADD            R15, R3   # 0x197c
        C_MOV            R2, R1   # 0x197e
        MOVI             R1, 0   # 0x1980
        CALL             R14, 129504   # 0x1984
        MOVI             R15, 2   # 0x1988
        LD_GLOBAL        R15, R15, 24   # 0x198c
        SRD              R3, 3   # 0x1990
        C_ADD            R15, R3   # 0x1992
        LD_LOCAL         R14, 44   # 0x1994
        LD_LOCAL         R13, 84   # 0x1998
        LD_LOCAL         R12, 80   # 0x199c
        LD_LOCAL         R11, 76   # 0x19a0
        LD_LOCAL         R10, 72   # 0x19a4
        LD_LOCAL         R9, 68   # 0x19a8
        LD_LOCAL         R8, 64   # 0x19ac
        C_RET            224   # 0x19b0
        CHWIDTH_MULTI    7, 1   # 0x19b2
        XOR              R0, R2, R1, R0   # 0x19b6
        CHWIDTH_MULTI    7, 0   # 0x19ba
        C_ANDI           R0, 1   # 0x19be
        SETP_NE_NPI      P0, R0, R0, 0   # 0x19c0
        MOVI             R0, 40961   # 0x19c4
        C_MOV            R7, R0   # 0x19c8
        SHRI             R0, R2, 1   # 0x19ca
        C_CHWIDTH        R2, 1   # 0x19ce
        XOR              R2, R0, R7, R0   # 0x19d0
        C_CHWIDTH        R2, 0   # 0x19d4
        MOV_P            R0, 0, R2, R0, R0   # 0x19d6
        C_CHWIDTH        R0, 1   # 0x19da
        SHRI             R2, R1, 1   # 0x19dc
        C_CHWIDTH        R2, 1   # 0x19e0
        XOR              R2, R2, R0, R0   # 0x19e2
        CHWIDTH_MULTI    5, 0   # 0x19e6
        C_ANDI           R2, 1   # 0x19ea
        SETP_NE_NPI      P0, R0, R2, 0   # 0x19ec
        C_CHWIDTH        R2, 1   # 0x19f0
        SHRI             R0, R0, 1   # 0x19f2
        XOR              R2, R0, R7, R0   # 0x19f6
        C_CHWIDTH        R2, 0   # 0x19fa
        SEL              R0, 0, R2, R0, R0   # 0x19fc
        C_CHWIDTH        R0, 1   # 0x1a00
        SHRI             R2, R1, 2   # 0x1a02
        C_CHWIDTH        R2, 1   # 0x1a06
        XOR              R2, R2, R0, R0   # 0x1a08
        CHWIDTH_MULTI    5, 0   # 0x1a0c
        C_ANDI           R2, 1   # 0x1a10
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a12
        C_CHWIDTH        R2, 1   # 0x1a16
        SHRI             R0, R0, 1   # 0x1a18
        XOR              R2, R0, R7, R0   # 0x1a1c
        C_CHWIDTH        R2, 0   # 0x1a20
        SEL              R0, 0, R2, R0, R0   # 0x1a22
        C_CHWIDTH        R0, 1   # 0x1a26
        SHRI             R2, R1, 3   # 0x1a28
        C_CHWIDTH        R2, 1   # 0x1a2c
        XOR              R2, R2, R0, R0   # 0x1a2e
        CHWIDTH_MULTI    5, 0   # 0x1a32
        C_ANDI           R2, 1   # 0x1a36
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a38
        C_CHWIDTH        R2, 1   # 0x1a3c
        SHRI             R0, R0, 1   # 0x1a3e
        XOR              R2, R0, R7, R0   # 0x1a42
        C_CHWIDTH        R2, 0   # 0x1a46
        SEL              R0, 0, R2, R0, R0   # 0x1a48
        C_CHWIDTH        R0, 1   # 0x1a4c
        SHRI             R2, R1, 4   # 0x1a4e
        C_CHWIDTH        R2, 1   # 0x1a52
        XOR              R2, R2, R0, R0   # 0x1a54
        CHWIDTH_MULTI    5, 0   # 0x1a58
        C_ANDI           R2, 1   # 0x1a5c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a5e
        C_CHWIDTH        R2, 1   # 0x1a62
        SHRI             R0, R0, 1   # 0x1a64
        XOR              R2, R0, R7, R0   # 0x1a68
        C_CHWIDTH        R2, 0   # 0x1a6c
        SEL              R0, 0, R2, R0, R0   # 0x1a6e
        C_CHWIDTH        R0, 1   # 0x1a72
        SHRI             R2, R1, 5   # 0x1a74
        C_CHWIDTH        R2, 1   # 0x1a78
        XOR              R2, R2, R0, R0   # 0x1a7a
        CHWIDTH_MULTI    5, 0   # 0x1a7e
        C_ANDI           R2, 1   # 0x1a82
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a84
        C_CHWIDTH        R2, 1   # 0x1a88
        SHRI             R0, R0, 1   # 0x1a8a
        XOR              R2, R0, R7, R0   # 0x1a8e
        C_CHWIDTH        R2, 0   # 0x1a92
        SEL              R0, 0, R2, R0, R0   # 0x1a94
        C_CHWIDTH        R0, 1   # 0x1a98
        SHRI             R2, R1, 6   # 0x1a9a
        C_CHWIDTH        R2, 1   # 0x1a9e
        XOR              R2, R2, R0, R0   # 0x1aa0
        CHWIDTH_MULTI    5, 0   # 0x1aa4
        C_ANDI           R2, 1   # 0x1aa8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1aaa
        C_CHWIDTH        R2, 1   # 0x1aae
        SHRI             R0, R0, 1   # 0x1ab0
        XOR              R2, R0, R7, R0   # 0x1ab4
        C_CHWIDTH        R2, 0   # 0x1ab8
        SEL              R0, 0, R2, R0, R0   # 0x1aba
        MOVI             R2, 128   # 0x1abe
        C_CHWIDTH        R2, 1   # 0x1ac2
        AND              R2, R1, R2, R0   # 0x1ac4
        C_CHWIDTH        R2, 0   # 0x1ac8
        SHRI             R2, R2, 7   # 0x1aca
        ANDI             R3, R0, 1   # 0x1ace
        C_CHWIDTH        R0, 1   # 0x1ad2
        C_CHWIDTH        R0, 0   # 0x1ad4
        SETP_EQ_NP       P0, R0, R2, R3   # 0x1ad6
        C_CHWIDTH        R2, 1   # 0x1ada
        SHRI             R0, R0, 1   # 0x1adc
        XOR              R2, R0, R7, R0   # 0x1ae0
        C_CHWIDTH        R2, 0   # 0x1ae4
        MOV_P            R2, 0, R0, R0, R0   # 0x1ae6
        C_CHWIDTH        R2, 1   # 0x1aea
        SHRI             R0, R1, 8   # 0x1aec
        C_CHWIDTH        R0, 1   # 0x1af0
        XOR              R0, R2, R0, R0   # 0x1af2
        CHWIDTH_MULTI    5, 0   # 0x1af6
        C_ANDI           R0, 1   # 0x1afa
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1afc
        SHRI             R0, R2, 1   # 0x1b00
        C_CHWIDTH        R2, 1   # 0x1b04
        XOR              R2, R0, R7, R0   # 0x1b06
        C_CHWIDTH        R2, 0   # 0x1b0a
        SEL              R0, 0, R2, R0, R0   # 0x1b0c
        C_CHWIDTH        R0, 1   # 0x1b10
        SHRI             R2, R1, 9   # 0x1b12
        C_CHWIDTH        R2, 1   # 0x1b16
        XOR              R2, R2, R0, R0   # 0x1b18
        CHWIDTH_MULTI    5, 0   # 0x1b1c
        C_ANDI           R2, 1   # 0x1b20
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b22
        C_CHWIDTH        R2, 1   # 0x1b26
        SHRI             R0, R0, 1   # 0x1b28
        XOR              R2, R0, R7, R0   # 0x1b2c
        C_CHWIDTH        R2, 0   # 0x1b30
        SEL              R0, 0, R2, R0, R0   # 0x1b32
        C_CHWIDTH        R0, 1   # 0x1b36
        SHRI             R2, R1, 10   # 0x1b38
        C_CHWIDTH        R2, 1   # 0x1b3c
        XOR              R2, R2, R0, R0   # 0x1b3e
        CHWIDTH_MULTI    5, 0   # 0x1b42
        C_ANDI           R2, 1   # 0x1b46
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b48
        C_CHWIDTH        R2, 1   # 0x1b4c
        SHRI             R0, R0, 1   # 0x1b4e
        XOR              R2, R0, R7, R0   # 0x1b52
        C_CHWIDTH        R2, 0   # 0x1b56
        SEL              R0, 0, R2, R0, R0   # 0x1b58
        C_CHWIDTH        R0, 1   # 0x1b5c
        SHRI             R2, R1, 11   # 0x1b5e
        C_CHWIDTH        R2, 1   # 0x1b62
        XOR              R2, R2, R0, R0   # 0x1b64
        CHWIDTH_MULTI    5, 0   # 0x1b68
        C_ANDI           R2, 1   # 0x1b6c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b6e
        C_CHWIDTH        R2, 1   # 0x1b72
        SHRI             R0, R0, 1   # 0x1b74
        XOR              R2, R0, R7, R0   # 0x1b78
        C_CHWIDTH        R2, 0   # 0x1b7c
        SEL              R0, 0, R2, R0, R0   # 0x1b7e
        C_CHWIDTH        R0, 1   # 0x1b82
        SHRI             R2, R1, 12   # 0x1b84
        C_CHWIDTH        R2, 1   # 0x1b88
        XOR              R2, R2, R0, R0   # 0x1b8a
        CHWIDTH_MULTI    5, 0   # 0x1b8e
        C_ANDI           R2, 1   # 0x1b92
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b94
        C_CHWIDTH        R2, 1   # 0x1b98
        SHRI             R0, R0, 1   # 0x1b9a
        XOR              R2, R0, R7, R0   # 0x1b9e
        C_CHWIDTH        R2, 0   # 0x1ba2
        SEL              R0, 0, R2, R0, R0   # 0x1ba4
        C_CHWIDTH        R0, 1   # 0x1ba8
        SHRI             R2, R1, 13   # 0x1baa
        C_CHWIDTH        R2, 1   # 0x1bae
        XOR              R2, R2, R0, R0   # 0x1bb0
        CHWIDTH_MULTI    5, 0   # 0x1bb4
        C_ANDI           R2, 1   # 0x1bb8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bba
        C_CHWIDTH        R2, 1   # 0x1bbe
        SHRI             R0, R0, 1   # 0x1bc0
        XOR              R2, R0, R7, R0   # 0x1bc4
        C_CHWIDTH        R2, 0   # 0x1bc8
        SEL              R0, 0, R2, R0, R0   # 0x1bca
        C_CHWIDTH        R0, 1   # 0x1bce
        SHRI             R2, R1, 14   # 0x1bd0
        C_CHWIDTH        R2, 1   # 0x1bd4
        XOR              R2, R2, R0, R0   # 0x1bd6
        CHWIDTH_MULTI    5, 0   # 0x1bda
        C_ANDI           R2, 1   # 0x1bde
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1be0
        C_CHWIDTH        R2, 1   # 0x1be4
        SHRI             R0, R0, 1   # 0x1be6
        XOR              R2, R0, R7, R0   # 0x1bea
        C_CHWIDTH        R2, 0   # 0x1bee
        SEL              R0, 0, R2, R0, R0   # 0x1bf0
        SHRI             R1, R1, 15   # 0x1bf4
        ANDI             R2, R0, 1   # 0x1bf8
        C_CHWIDTH        R0, 1   # 0x1bfc
        C_CHWIDTH        R0, 0   # 0x1bfe
        SETP_EQ_NP       P0, R0, R1, R2   # 0x1c00
        C_CHWIDTH        R1, 1   # 0x1c04
        SHRI             R0, R0, 1   # 0x1c06
        XOR              R1, R0, R7, R0   # 0x1c0a
        C_CHWIDTH        R1, 0   # 0x1c0e
        MOV_P            R1, 0, R0, R0, R0   # 0x1c10
        MOVI             R0, 65535   # 0x1c14
        C_AND            R1, R0   # 0x1c18
        C_RET            224   # 0x1c1a
        ST_LOCAL         R8, 72   # 0x1c1c
        ST_LOCAL         R9, 76   # 0x1c20
        ST_LOCAL         R10, 80   # 0x1c24
        ST_LOCAL         R11, 84   # 0x1c28
        ST_LOCAL         R12, 88   # 0x1c2c
        ST_LOCAL         R13, 92   # 0x1c30
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1c34
        SHLI             R0, R0, 16   # 0x1c38
        ST_LOCAL         R0, 40   # 0x1c3c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1c40
        ST_LOCAL         R0, 64   # 0x1c44
        SHRI             R0, R0, 16   # 0x1c48
        ST_LOCAL         R0, 68   # 0x1c4c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1c50
        SHLI             R0, R0, 16   # 0x1c54
        LD_GLOBAL_IDX    R15, R1, R2, 0, 8   # 0x1c58
        SHRI             R5, R15, 16   # 0x1c5c
        C_OR             R0, R5   # 0x1c60
        LD_GLOBAL_IDX    R5, R1, R2, 0, 28   # 0x1c62
        SHLI             R5, R5, 16   # 0x1c66
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x1c6a
        SHRI             R7, R6, 16   # 0x1c6e
        C_OR             R5, R7   # 0x1c72
        ST_LOCAL         R5, 28   # 0x1c74
        MOVI             R5, 65535   # 0x1c78
        AND              R7, R15, R5, R0   # 0x1c7c
        C_AND            R5, R6   # 0x1c80
        C_CHWIDTH        R6, 1   # 0x1c82
        ST_LOCAL         R5, 12   # 0x1c84
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x1c88
        MOVI             R8, 0   # 0x1c8c
        MOVI             R1, 61440   # 0x1c90
        C_MOV            R11, R3   # 0x1c94
        OR               R6, R11, R1, R0   # 0x1c96
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c9a
        ANDI             R12, R2, -2   # 0x1c9e
        ANDI             R1, R2, 1   # 0x1ca2
        ST_LOCAL         R1, 24   # 0x1ca6
        ADDI             R1, R2, -1   # 0x1caa
        ST_LOCAL         R1, 20   # 0x1cae
        CVT_SEXT         R10, R6, R0, R0   # 0x1cb2
        ANDI             R9, R2, -4   # 0x1cb6
        ST_LOCAL         R9, 36   # 0x1cba
        ST_LOCAL         R14, 48   # 0x1cbe
        ST_LOCAL         R11, 52   # 0x1cc2
        ST_LOCAL         R4, 56   # 0x1cc6
        BRA_PRED         0, L1f38   # 0x1cca
        C_CHWIDTH        R6, 0   # 0x1cce
        ANDI             R1, R2, 3   # 0x1cd0
        MOVI             R6, 0   # 0x1cd4
L1cd8:  CHWIDTH_MULTI    40960, 1   # 0x1cd8
        MOVI             R3, 0   # 0x1cdc
        LD_LOCAL         R5, 20   # 0x1ce0
        SETP_LT_U_NPI    P0, R0, R5, 3   # 0x1ce4
        BRA_PRED         0, L1d3c   # 0x1ce8
L1cec:  ADD              R5, R8, R3, R0   # 0x1cec
        C_SHLI           R5, 1   # 0x1cf0
        C_ADD            R5, R7   # 0x1cf2
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1cf4
        ADD              R15, R15, R11, R0   # 0x1cf8
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1cfc
        C_CHWIDTH        R15, 0   # 0x1d00
        ADDI             R15, R5, 2   # 0x1d02
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d06
        ADD              R13, R13, R11, R0   # 0x1d0a
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d0e
        ADDI             R15, R5, 4   # 0x1d12
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d16
        ADD              R13, R13, R11, R0   # 0x1d1a
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d1e
        C_CHWIDTH        R15, 1   # 0x1d22
        C_ADDI           R5, 6   # 0x1d24
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1d26
        ADD              R15, R15, R11, R0   # 0x1d2a
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1d2e
        C_ADDI           R3, 4   # 0x1d32
        SETP_NE_NP       P0, R0, R9, R3   # 0x1d34
        BRA_PRED         0, L1cec   # 0x1d38
L1d3c:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1d3c
        BRA_PRED         0, L1d6a   # 0x1d40
        C_CHWIDTH        R15, 0   # 0x1d44
        C_ADD            R3, R8   # 0x1d46
        C_MOV            R5, R1   # 0x1d48
L1d4a:  SHLI             R15, R3, 1   # 0x1d4a
        C_ADD            R15, R7   # 0x1d4e
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d50
        ADD              R13, R13, R11, R0   # 0x1d54
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d58
        C_ADDI           R3, 1   # 0x1d5c
        ADDI             R5, R5, -1   # 0x1d5e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1d62
        BRA_PRED         0, L1d4a   # 0x1d66
L1d6a:  C_CHWIDTH        R15, 0   # 0x1d6a
        C_ADD            R8, R2   # 0x1d6c
        C_ADDI           R6, 1   # 0x1d6e
        SETP_NE_NP       P0, R0, R6, R2   # 0x1d70
        BRA_PRED         0, L1cd8   # 0x1d74
        C_CHWIDTH        R13, 0   # 0x1d78
        C_CHWIDTH        R11, 1   # 0x1d7a
        MOVI             R4, 0   # 0x1d7c
        CVT_SEXT         R14, R11, R0, R0   # 0x1d80
        C_CHWIDTH        R11, 0   # 0x1d84
        MOVI             R15, 0   # 0x1d86
        LD_LOCAL         R11, 28   # 0x1d8a
        LD_LOCAL         R6, 12   # 0x1d8e
L1d92:  LD_LOCAL         R3, 20   # 0x1d92
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1d96
        MOVI             R5, 0   # 0x1d9a
        LD_LOCAL         R13, 36   # 0x1d9e
        BRA_PRED         0, L1e10   # 0x1da2
L1da6:  ADD              R3, R4, R5, R0   # 0x1da6
        SHLI             R8, R3, 2   # 0x1daa
        C_ADD            R8, R6   # 0x1dae
        SHLI             R9, R3, 1   # 0x1db0
        C_ADD            R9, R7   # 0x1db4
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1db6
        C_MUL_LO         R9, R14   # 0x1dba
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1dbc
        ADDI             R8, R3, 1   # 0x1dc0
        SHLI             R9, R8, 2   # 0x1dc4
        C_ADD            R9, R6   # 0x1dc8
        C_SHLI           R8, 1   # 0x1dca
        C_ADD            R8, R7   # 0x1dcc
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1dce
        C_MUL_LO         R8, R14   # 0x1dd2
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1dd4
        ADDI             R8, R3, 2   # 0x1dd8
        SHLI             R9, R8, 2   # 0x1ddc
        C_ADD            R9, R6   # 0x1de0
        C_SHLI           R8, 1   # 0x1de2
        C_ADD            R8, R7   # 0x1de4
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1de6
        C_MUL_LO         R8, R14   # 0x1dea
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1dec
        C_ADDI           R3, 3   # 0x1df0
        SHLI             R8, R3, 2   # 0x1df2
        C_ADD            R8, R6   # 0x1df6
        C_SHLI           R3, 1   # 0x1df8
        C_ADD            R3, R7   # 0x1dfa
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1dfc
        C_MUL_LO         R3, R14   # 0x1e00
        ST_GLOBAL_IDX    R3, R11, R8, 0, 0   # 0x1e02
        C_ADDI           R5, 4   # 0x1e06
        SETP_NE_NP       P0, R0, R13, R5   # 0x1e08
        BRA_PRED         0, L1da6   # 0x1e0c
L1e10:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1e10
        BRA_PRED         0, L1e42   # 0x1e14
        ADD              R3, R5, R4, R0   # 0x1e18
        C_MOV            R5, R1   # 0x1e1c
L1e1e:  SHLI             R8, R3, 2   # 0x1e1e
        C_ADD            R8, R6   # 0x1e22
        SHLI             R9, R3, 1   # 0x1e24
        C_ADD            R9, R7   # 0x1e28
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1e2a
        C_MUL_LO         R9, R14   # 0x1e2e
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1e30
        C_ADDI           R3, 1   # 0x1e34
        ADDI             R5, R5, -1   # 0x1e36
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1e3a
        BRA_PRED         0, L1e1e   # 0x1e3e
L1e42:  C_ADD            R4, R2   # 0x1e42
        C_ADDI           R15, 1   # 0x1e44
        SETP_NE_NP       P0, R0, R15, R2   # 0x1e46
        BRA_PRED         0, L1d92   # 0x1e4a
        MOVI             R8, 0   # 0x1e4e
        C_MOV            R5, R8   # 0x1e52
        MOVI             R14, 10   # 0x1e54
        MOVI             R13, 0   # 0x1e58
        MOVI             R4, 0   # 0x1e5c
        MOVI             R1, 0   # 0x1e60
        MOVI             R15, 0   # 0x1e64
L1e68:  ST_LOCAL         R4, 32   # 0x1e68
        LD_LOCAL         R3, 20   # 0x1e6c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e70
        BRA_PRED         0, L1ee6   # 0x1e74
        MOVI             R9, 0   # 0x1e78
L1e7c:  C_CHWIDTH        R5, 0   # 0x1e7c
        ADD              R3, R13, R9, R0   # 0x1e7e
        C_SHLI           R3, 2   # 0x1e82
        C_ADD            R3, R6   # 0x1e84
        C_MOV            R4, R5   # 0x1e86
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1e88
        SETP_LT_NP       P0, R0, R1, R5   # 0x1e8c
        MOVI             R6, 0   # 0x1e90
        ADDI_P           R6, 0, R6, 1   # 0x1e94
        C_ADD            R15, R5   # 0x1e98
        SETP_LT_NP       P0, R0, R10, R15   # 0x1e9a
        MOV_P            R6, 0, R14, R0, R0   # 0x1e9e
        C_CHWIDTH        R6, 1   # 0x1ea2
        MOV_P            R15, 0, R8, R0, R0   # 0x1ea4
        ADDI             R1, R3, 4   # 0x1ea8
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1eac
        SETP_LT_NP       P0, R0, R5, R1   # 0x1eb0
        MOVI             R3, 0   # 0x1eb4
        ADDI_P           R3, 0, R3, 1   # 0x1eb8
        C_ADD            R15, R1   # 0x1ebc
        SETP_LT_NP       P0, R0, R10, R15   # 0x1ebe
        C_CHWIDTH        R5, 1   # 0x1ec2
        MOV_P            R3, 0, R14, R0, R0   # 0x1ec4
        MOV_P            R15, 0, R8, R0, R0   # 0x1ec8
        ADD              R6, R6, R4, R0   # 0x1ecc
        ADD              R5, R3, R6, R0   # 0x1ed0
        C_CHWIDTH        R6, 0   # 0x1ed4
        LD_LOCAL         R6, 12   # 0x1ed6
        C_ADDI           R9, 2   # 0x1eda
        SETP_NE_NP       P0, R0, R12, R9   # 0x1edc
        BRA_PRED         0, L1e7c   # 0x1ee0
        C_BRA            L1eea   # 0x1ee4
L1ee6:  MOVI             R9, 0   # 0x1ee6
L1eea:  LD_LOCAL         R3, 24   # 0x1eea
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1eee
        LD_LOCAL         R4, 32   # 0x1ef2
        BRA_PRED         0, L1f2a   # 0x1ef6
        C_CHWIDTH        R5, 1   # 0x1efa
        MUL_LO           R3, R4, R2, R0   # 0x1efc
        C_ADD            R3, R9   # 0x1f00
        C_SHLI           R3, 2   # 0x1f02
        C_ADD            R3, R6   # 0x1f04
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x1f06
        SETP_LT_NP       P0, R0, R1, R3   # 0x1f0a
        C_ADD            R15, R3   # 0x1f0e
        SETP_LT_NP       P1, R0, R10, R15   # 0x1f10
        MOV_P            R15, 1, R8, R0, R0   # 0x1f14
        MOVI             R1, 0   # 0x1f18
        ADDI_P           R1, 0, R1, 1   # 0x1f1c
        MOV_P            R1, 1, R14, R0, R0   # 0x1f20
        ADD              R5, R1, R5, R0   # 0x1f24
        C_MOV            R1, R3   # 0x1f28
L1f2a:  C_ADD            R13, R2   # 0x1f2a
        C_ADDI           R4, 1   # 0x1f2c
        SETP_NE_NP       P0, R0, R4, R2   # 0x1f2e
        BRA_PRED         4, L1f3e   # 0x1f32
        C_BRA            L1e68   # 0x1f36
L1f38:  C_MOV            R5, R8   # 0x1f38
        LD_LOCAL         R11, 28   # 0x1f3a
L1f3e:  C_CHWIDTH        R5, 0   # 0x1f3e
        ST_LOCAL         R5, 60   # 0x1f40
        LD_LOCAL         R1, 40   # 0x1f44
        LD_LOCAL         R3, 68   # 0x1f48
        OR               R8, R1, R3, R0   # 0x1f4c
        LD_LOCAL         R1, 64   # 0x1f50
        MOVI             R3, 65535   # 0x1f54
        AND              R9, R1, R3, R0   # 0x1f58
        MOVI             R1, 0   # 0x1f5c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1f60
        ST_LOCAL         R10, 16   # 0x1f64
        BRA_PRED         0, L211e   # 0x1f68
        MOVI             R4, 0   # 0x1f6c
L1f70:  C_CHWIDTH        R6, 0   # 0x1f70
        LD_LOCAL         R3, 20   # 0x1f72
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f76
        BRA_PRED         0, L1fb8   # 0x1f7a
        MOVI             R6, 0   # 0x1f7e
        MOVI             R5, 0   # 0x1f82
L1f86:  ADD              R3, R1, R6, R0   # 0x1f86
        C_SHLI           R3, 1   # 0x1f8a
        C_ADD            R3, R7   # 0x1f8c
        SHLI             R14, R6, 1   # 0x1f8e
        C_ADD            R14, R9   # 0x1f92
        SZ_GLOBAL_LD_S16 R15, R8, R14, 0, 0   # 0x1f94
        SZ_GLOBAL_LD_S16 R13, R0, R3, 0, 0   # 0x1f98
        MAD_ACC          R5, R15, R13   # 0x1f9c
        C_ADDI           R14, 2   # 0x1f9e
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x1fa0
        C_ADDI           R3, 2   # 0x1fa4
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1fa6
        MAD_ACC          R5, R14, R3   # 0x1faa
        C_ADDI           R6, 2   # 0x1fac
        SETP_NE_NP       P0, R0, R12, R6   # 0x1fae
        BRA_PRED         0, L1f86   # 0x1fb2
        C_BRA            L1fc0   # 0x1fb6
L1fb8:  MOVI             R6, 0   # 0x1fb8
        MOVI             R5, 0   # 0x1fbc
L1fc0:  LD_LOCAL         R3, 24   # 0x1fc0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fc4
        BRA_PRED         0, L1fe6   # 0x1fc8
        MUL_LO           R3, R4, R2, R0   # 0x1fcc
        SHLI             R14, R6, 1   # 0x1fd0
        C_ADD            R14, R9   # 0x1fd4
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x1fd6
        C_ADD            R3, R6   # 0x1fda
        C_SHLI           R3, 1   # 0x1fdc
        C_ADD            R3, R7   # 0x1fde
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1fe0
        MAD_ACC          R5, R14, R3   # 0x1fe4
L1fe6:  SHLI             R3, R4, 2   # 0x1fe6
        LD_LOCAL         R6, 12   # 0x1fea
        C_ADD            R3, R6   # 0x1fee
        ST_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1ff0
        C_ADD            R1, R2   # 0x1ff4
        C_ADDI           R4, 1   # 0x1ff6
        SETP_NE_NP       P0, R0, R4, R2   # 0x1ff8
        BRA_PRED         0, L1f70   # 0x1ffc
        MOVI             R1, 0   # 0x2000
        C_MOV            R5, R1   # 0x2004
        MOVI             R4, 0   # 0x2006
        ST_LOCAL         R1, 32   # 0x200a
        MOVI             R13, 0   # 0x200e
        ST_LOCAL         R2, 44   # 0x2012
L2016:  LD_LOCAL         R3, 20   # 0x2016
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x201a
        BRA_PRED         0, L20a8   # 0x201e
        MOVI             R6, 0   # 0x2022
        LD_LOCAL         R3, 12   # 0x2026
        LD_LOCAL         R3, 16   # 0x202a
L202e:  C_CHWIDTH        R5, 0   # 0x202e
        ADD              R3, R4, R6, R0   # 0x2030
        C_SHLI           R3, 2   # 0x2034
        LD_LOCAL         R15, 12   # 0x2036
        C_ADD            R3, R15   # 0x203a
        C_MOV            R15, R5   # 0x203c
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x203e
        SETP_LT_NP       P0, R0, R1, R5   # 0x2042
        C_MOV            R10, R4   # 0x2046
        MOVI             R4, 0   # 0x2048
        ADDI_P           R4, 0, R4, 1   # 0x204c
        C_ADD            R13, R5   # 0x2050
        LD_LOCAL         R2, 16   # 0x2052
        SETP_LT_NP       P0, R0, R2, R13   # 0x2056
        MOVI             R1, 10   # 0x205a
        MOV_P            R4, 0, R1, R0, R0   # 0x205e
        MOVI             R14, 0   # 0x2062
        MOV_P            R13, 0, R14, R0, R0   # 0x2066
        ADDI             R1, R3, 4   # 0x206a
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x206e
        SETP_LT_NP       P0, R0, R5, R1   # 0x2072
        MOVI             R3, 0   # 0x2076
        ADDI_P           R3, 0, R3, 1   # 0x207a
        C_ADD            R13, R1   # 0x207e
        SETP_LT_NP       P0, R0, R2, R13   # 0x2080
        C_CHWIDTH        R5, 1   # 0x2084
        MOVI             R2, 10   # 0x2086
        MOV_P            R3, 0, R2, R0, R0   # 0x208a
        MOV_P            R13, 0, R14, R0, R0   # 0x208e
        ADD              R5, R4, R15, R0   # 0x2092
        C_MOV            R4, R10   # 0x2096
        ADD              R5, R3, R5, R0   # 0x2098
        C_ADDI           R6, 2   # 0x209c
        SETP_NE_NP       P0, R0, R12, R6   # 0x209e
        BRA_PRED         0, L202e   # 0x20a2
        C_BRA            L20b0   # 0x20a6
L20a8:  MOVI             R6, 0   # 0x20a8
        LD_LOCAL         R3, 16   # 0x20ac
L20b0:  LD_LOCAL         R3, 24   # 0x20b0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20b4
        LD_LOCAL         R14, 16   # 0x20b8
        MOVI             R15, 0   # 0x20bc
        MOVI             R10, 10   # 0x20c0
        LD_LOCAL         R2, 44   # 0x20c4
        BRA_PRED         0, L2106   # 0x20c8
        C_CHWIDTH        R5, 1   # 0x20cc
        LD_LOCAL         R3, 32   # 0x20ce
        C_MUL_LO         R3, R2   # 0x20d2
        C_ADD            R3, R6   # 0x20d4
        C_SHLI           R3, 2   # 0x20d6
        C_MOV            R6, R4   # 0x20d8
        LD_LOCAL         R4, 12   # 0x20da
        C_ADD            R3, R4   # 0x20de
        C_MOV            R4, R6   # 0x20e0
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x20e2
        SETP_LT_NP       P0, R0, R1, R3   # 0x20e6
        C_ADD            R13, R3   # 0x20ea
        SETP_LT_NP       P1, R0, R14, R13   # 0x20ec
        MOV_P            R13, 1, R15, R0, R0   # 0x20f0
        MOVI             R1, 0   # 0x20f4
        ADDI_P           R1, 0, R1, 1   # 0x20f8
        MOV_P            R1, 1, R10, R0, R0   # 0x20fc
        ADD              R5, R1, R5, R0   # 0x2100
        C_MOV            R1, R3   # 0x2104
L2106:  C_ADD            R4, R2   # 0x2106
        LD_LOCAL         R3, 32   # 0x2108
        C_ADDI           R3, 1   # 0x210c
        ST_LOCAL         R3, 32   # 0x210e
        SETP_NE_NP       P0, R0, R3, R2   # 0x2112
        BRA_PRED         4, L2120   # 0x2116
        BRA              L2016   # 0x211a
L211e:  C_MOV            R5, R1   # 0x211e
L2120:  C_CHWIDTH        R5, 0   # 0x2120
        ST_LOCAL         R5, 64   # 0x2122
        MOVI             R1, 0   # 0x2126
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x212a
        SHLI             R4, R2, 1   # 0x212e
        LD_LOCAL         R3, 36   # 0x2132
        BRA_PRED         0, L2316   # 0x2136
        MOVI             R5, 0   # 0x213a
L213e:  ST_LOCAL         R5, 32   # 0x213e
        MUL_LO           R14, R5, R2, R0   # 0x2142
        MOVI             R15, 0   # 0x2146
L214a:  LD_LOCAL         R3, 20   # 0x214a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x214e
        MOVI             R13, 0   # 0x2152
        MOVI             R5, 0   # 0x2156
        BRA_PRED         0, L219a   # 0x215a
        C_CHWIDTH        R6, 0   # 0x215e
        C_MOV            R3, R15   # 0x2160
L2162:  ADD              R6, R1, R13, R0   # 0x2162
        C_SHLI           R6, 1   # 0x2166
        C_ADD            R6, R7   # 0x2168
        SHLI             R11, R3, 1   # 0x216a
        C_ADD            R11, R9   # 0x216e
        SZ_GLOBAL_LD_S16 R11, R8, R11, 0, 0   # 0x2170
        SZ_GLOBAL_LD_S16 R10, R0, R6, 0, 0   # 0x2174
        MAD_ACC          R5, R11, R10   # 0x2178
        ADD              R10, R2, R3, R0   # 0x217a
        C_SHLI           R10, 1   # 0x217e
        C_ADD            R10, R9   # 0x2180
        SZ_GLOBAL_LD_S16 R10, R8, R10, 0, 0   # 0x2182
        C_ADDI           R6, 2   # 0x2186
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x2188
        MAD_ACC          R5, R10, R6   # 0x218c
        C_ADD            R3, R4   # 0x218e
        C_ADDI           R13, 2   # 0x2190
        SETP_NE_NP       P0, R0, R12, R13   # 0x2192
        BRA_PRED         0, L2162   # 0x2196
L219a:  C_CHWIDTH        R6, 0   # 0x219a
        LD_LOCAL         R3, 24   # 0x219c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21a0
        BRA_PRED         0, L21c2   # 0x21a4
        MADLO            R3, R13, R2, R15   # 0x21a8
        C_SHLI           R3, 1   # 0x21ac
        C_ADD            R3, R9   # 0x21ae
        SZ_GLOBAL_LD_S16 R3, R8, R3, 0, 0   # 0x21b0
        ADD              R6, R13, R14, R0   # 0x21b4
        C_SHLI           R6, 1   # 0x21b8
        C_ADD            R6, R7   # 0x21ba
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x21bc
        MAD_ACC          R5, R3, R6   # 0x21c0
L21c2:  ADD              R3, R15, R14, R0   # 0x21c2
        C_SHLI           R3, 2   # 0x21c6
        LD_LOCAL         R6, 12   # 0x21c8
        C_ADD            R3, R6   # 0x21cc
        LD_LOCAL         R6, 28   # 0x21ce
        ST_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x21d2
        C_ADDI           R15, 1   # 0x21d6
        SETP_NE_NP       P0, R0, R15, R2   # 0x21d8
        BRA_PRED         0, L214a   # 0x21dc
        C_ADD            R1, R2   # 0x21e0
        LD_LOCAL         R5, 32   # 0x21e2
        C_ADDI           R5, 1   # 0x21e6
        SETP_NE_NP       P0, R0, R5, R2   # 0x21e8
        BRA_PRED         0, L213e   # 0x21ec
        MOVI             R1, 0   # 0x21f0
        C_MOV            R10, R1   # 0x21f4
        MOVI             R5, 0   # 0x21f6
        ST_LOCAL         R1, 40   # 0x21fa
        MOVI             R14, 0   # 0x21fe
L2202:  LD_LOCAL         R3, 20   # 0x2202
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2206
        BRA_PRED         0, L22a0   # 0x220a
        MOVI             R13, 0   # 0x220e
        LD_LOCAL         R3, 12   # 0x2212
        LD_LOCAL         R3, 16   # 0x2216
        ST_LOCAL         R5, 32   # 0x221a
L221e:  C_CHWIDTH        R10, 0   # 0x221e
        ADD              R3, R5, R13, R0   # 0x2220
        C_SHLI           R3, 2   # 0x2224
        LD_LOCAL         R5, 12   # 0x2226
        C_ADD            R3, R5   # 0x222a
        LD_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x222c
        SETP_LT_NP       P0, R0, R1, R5   # 0x2230
        C_MOV            R15, R10   # 0x2234
        MOVI             R10, 0   # 0x2236
        ADDI_P           R10, 0, R10, 1   # 0x223a
        C_ADD            R14, R5   # 0x223e
        LD_LOCAL         R11, 16   # 0x2240
        SETP_LT_NP       P0, R0, R11, R14   # 0x2244
        MOVI             R1, 10   # 0x2248
        MOV_P            R10, 0, R1, R0, R0   # 0x224c
        MOVI             R1, 0   # 0x2250
        MOV_P            R14, 0, R1, R0, R0   # 0x2254
        ADDI             R1, R3, 4   # 0x2258
        LD_GLOBAL_IDX    R1, R6, R1, 0, 0   # 0x225c
        SETP_LT_NP       P0, R0, R5, R1   # 0x2260
        MOVI             R3, 0   # 0x2264
        ADDI_P           R3, 0, R3, 1   # 0x2268
        C_ADD            R14, R1   # 0x226c
        SETP_LT_NP       P0, R0, R11, R14   # 0x226e
        MOVI             R5, 10   # 0x2272
        MOV_P            R3, 0, R5, R0, R0   # 0x2276
        MOVI             R5, 0   # 0x227a
        MOV_P            R14, 0, R5, R0, R0   # 0x227e
        C_CHWIDTH        R5, 1   # 0x2282
        ADD              R5, R10, R15, R0   # 0x2284
        C_CHWIDTH        R10, 1   # 0x2288
        ADD              R10, R3, R5, R0   # 0x228a
        C_CHWIDTH        R5, 0   # 0x228e
        LD_LOCAL         R5, 32   # 0x2290
        C_ADDI           R13, 2   # 0x2294
        SETP_NE_NP       P0, R0, R12, R13   # 0x2296
        BRA_PRED         0, L221e   # 0x229a
        C_BRA            L22a8   # 0x229e
L22a0:  MOVI             R13, 0   # 0x22a0
        LD_LOCAL         R3, 16   # 0x22a4
L22a8:  LD_LOCAL         R3, 24   # 0x22a8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x22ac
        LD_LOCAL         R11, 16   # 0x22b0
        MOVI             R15, 0   # 0x22b4
        BRA_PRED         0, L22fa   # 0x22b8
        C_CHWIDTH        R10, 1   # 0x22bc
        LD_LOCAL         R3, 40   # 0x22be
        C_MUL_LO         R3, R2   # 0x22c2
        C_ADD            R3, R13   # 0x22c4
        C_SHLI           R3, 2   # 0x22c6
        C_MOV            R13, R5   # 0x22c8
        LD_LOCAL         R5, 12   # 0x22ca
        C_ADD            R3, R5   # 0x22ce
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x22d0
        SETP_LT_NP       P0, R0, R1, R3   # 0x22d4
        C_ADD            R14, R3   # 0x22d8
        SETP_LT_NP       P1, R0, R11, R14   # 0x22da
        MOV_P            R14, 1, R15, R0, R0   # 0x22de
        MOVI             R1, 0   # 0x22e2
        ADDI_P           R1, 0, R1, 1   # 0x22e6
        MOVI             R5, 10   # 0x22ea
        MOV_P            R1, 1, R5, R0, R0   # 0x22ee
        C_MOV            R5, R13   # 0x22f2
        ADD              R10, R1, R10, R0   # 0x22f4
        C_MOV            R1, R3   # 0x22f8
L22fa:  C_ADD            R5, R2   # 0x22fa
        LD_LOCAL         R3, 40   # 0x22fc
        C_ADDI           R3, 1   # 0x2300
        ST_LOCAL         R3, 40   # 0x2302
        SETP_NE_NP       P0, R0, R3, R2   # 0x2306
        LD_LOCAL         R3, 36   # 0x230a
        BRA_PRED         4, L2318   # 0x230e
        BRA              L2202   # 0x2312
L2316:  C_MOV            R10, R1   # 0x2316
L2318:  CHWIDTH_MULTI    1088, 0   # 0x2318
        MOVI             R6, 0   # 0x231c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2320
        ST_LOCAL         R10, 40   # 0x2324
        BRA_PRED         0, L2516   # 0x2328
        MOVI             R3, 0   # 0x232c
L2330:  ST_LOCAL         R3, 32   # 0x2330
        MUL_LO           R14, R3, R2, R0   # 0x2334
        MOVI             R3, 0   # 0x2338
L233c:  LD_LOCAL         R1, 20   # 0x233c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2340
        MOVI             R5, 0   # 0x2344
        MOVI             R1, 0   # 0x2348
        BRA_PRED         0, L23a6   # 0x234c
        C_MOV            R13, R3   # 0x2350
L2352:  ADD              R10, R6, R5, R0   # 0x2352
        C_SHLI           R10, 1   # 0x2356
        C_ADD            R10, R7   # 0x2358
        SHLI             R11, R13, 1   # 0x235a
        C_ADD            R11, R9   # 0x235e
        SZ_GLOBAL_LD_U16 R11, R8, R11, 0, 0   # 0x2360
        SZ_GLOBAL_LD_U16 R15, R0, R10, 0, 0   # 0x2364
        C_MUL_LO         R15, R11   # 0x2368
        SHRI             R11, R15, 5   # 0x236a
        ANDI             R11, R11, 127   # 0x236e
        C_SHRI           R15, 2   # 0x2372
        C_ANDI           R15, 15   # 0x2374
        MAD_ACC          R1, R15, R11   # 0x2376
        ADD              R15, R2, R13, R0   # 0x2378
        C_SHLI           R15, 1   # 0x237c
        C_ADD            R15, R9   # 0x237e
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x2380
        C_ADDI           R10, 2   # 0x2384
        SZ_GLOBAL_LD_U16 R10, R0, R10, 0, 0   # 0x2386
        C_MUL_LO         R15, R10   # 0x238a
        SHRI             R10, R15, 5   # 0x238c
        ANDI             R10, R10, 127   # 0x2390
        C_SHRI           R15, 2   # 0x2394
        C_ANDI           R15, 15   # 0x2396
        MAD_ACC          R1, R15, R10   # 0x2398
        C_ADD            R13, R4   # 0x239a
        C_ADDI           R5, 2   # 0x239c
        SETP_NE_NP       P0, R0, R12, R5   # 0x239e
        BRA_PRED         0, L2352   # 0x23a2
L23a6:  LD_LOCAL         R15, 24   # 0x23a6
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x23aa
        BRA_PRED         0, L23d8   # 0x23ae
        MADLO            R15, R5, R2, R3   # 0x23b2
        C_SHLI           R15, 1   # 0x23b6
        C_ADD            R15, R9   # 0x23b8
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x23ba
        C_ADD            R5, R14   # 0x23be
        C_SHLI           R5, 1   # 0x23c0
        C_ADD            R5, R7   # 0x23c2
        SZ_GLOBAL_LD_U16 R5, R0, R5, 0, 0   # 0x23c4
        C_MUL_LO         R5, R15   # 0x23c8
        SHRI             R15, R5, 5   # 0x23ca
        ANDI             R15, R15, 127   # 0x23ce
        C_SHRI           R5, 2   # 0x23d2
        C_ANDI           R5, 15   # 0x23d4
        MAD_ACC          R1, R5, R15   # 0x23d6
L23d8:  ADD              R5, R3, R14, R0   # 0x23d8
        C_SHLI           R5, 2   # 0x23dc
        LD_LOCAL         R15, 12   # 0x23de
        C_ADD            R5, R15   # 0x23e2
        LD_LOCAL         R11, 28   # 0x23e4
        ST_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x23e8
        C_ADDI           R3, 1   # 0x23ec
        SETP_NE_NP       P0, R0, R3, R2   # 0x23ee
        BRA_PRED         0, L233c   # 0x23f2
        C_ADD            R6, R2   # 0x23f6
        LD_LOCAL         R3, 32   # 0x23f8
        C_ADDI           R3, 1   # 0x23fc
        SETP_NE_NP       P0, R0, R3, R2   # 0x23fe
        BRA_PRED         0, L2330   # 0x2402
        MOVI             R1, 0   # 0x2406
        C_MOV            R8, R1   # 0x240a
        MOVI             R15, 0   # 0x240c
        MOVI             R1, 0   # 0x2410
        ST_LOCAL         R1, 32   # 0x2414
        MOVI             R13, 0   # 0x2418
        LD_LOCAL         R10, 16   # 0x241c
L2420:  LD_LOCAL         R3, 20   # 0x2420
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2424
        BRA_PRED         0, L24ac   # 0x2428
        MOVI             R9, 0   # 0x242c
        LD_LOCAL         R3, 12   # 0x2430
L2434:  C_CHWIDTH        R8, 1   # 0x2434
        C_CHWIDTH        R5, 0   # 0x2436
        ADD              R3, R15, R9, R0   # 0x2438
        C_SHLI           R3, 2   # 0x243c
        LD_LOCAL         R4, 12   # 0x243e
        C_ADD            R3, R4   # 0x2442
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x2444
        C_MOV            R14, R15   # 0x2448
        SETP_LT_NP       P0, R0, R13, R5   # 0x244a
        MOVI             R15, 0   # 0x244e
        ADDI_P           R15, 0, R15, 1   # 0x2452
        C_ADD            R1, R5   # 0x2456
        LD_LOCAL         R10, 16   # 0x2458
        SETP_LT_NP       P0, R0, R10, R1   # 0x245c
        LD_LOCAL         R10, 16   # 0x2460
        MOVI             R4, 10   # 0x2464
        MOV_P            R15, 0, R4, R0, R0   # 0x2468
        MOVI             R6, 0   # 0x246c
        MOV_P            R1, 0, R6, R0, R0   # 0x2470
        C_ADDI           R3, 4   # 0x2474
        LD_GLOBAL_IDX    R13, R11, R3, 0, 0   # 0x2476
        SETP_LT_NP       P0, R0, R5, R13   # 0x247a
        MOVI             R3, 0   # 0x247e
        ADDI_P           R3, 0, R3, 1   # 0x2482
        C_ADD            R1, R13   # 0x2486
        SETP_LT_NP       P0, R0, R10, R1   # 0x2488
        C_CHWIDTH        R5, 1   # 0x248c
        MOV_P            R3, 0, R4, R0, R0   # 0x248e
        MOV_P            R1, 0, R6, R0, R0   # 0x2492
        ADD              R5, R15, R8, R0   # 0x2496
        C_MOV            R15, R14   # 0x249a
        ADD              R8, R3, R5, R0   # 0x249c
        C_ADDI           R9, 2   # 0x24a0
        SETP_NE_NP       P0, R0, R12, R9   # 0x24a2
        BRA_PRED         0, L2434   # 0x24a6
        C_BRA            L24b0   # 0x24aa
L24ac:  MOVI             R9, 0   # 0x24ac
L24b0:  LD_LOCAL         R3, 24   # 0x24b0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x24b4
        MOVI             R14, 0   # 0x24b8
        MOVI             R6, 10   # 0x24bc
        BRA_PRED         0, L24fc   # 0x24c0
        C_CHWIDTH        R8, 1   # 0x24c4
        LD_LOCAL         R3, 32   # 0x24c6
        C_MUL_LO         R3, R2   # 0x24ca
        C_ADD            R3, R9   # 0x24cc
        C_SHLI           R3, 2   # 0x24ce
        LD_LOCAL         R4, 12   # 0x24d0
        C_ADD            R3, R4   # 0x24d4
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x24d6
        SETP_LT_NP       P0, R0, R13, R3   # 0x24da
        C_ADD            R1, R3   # 0x24de
        SETP_LT_NP       P1, R0, R10, R1   # 0x24e0
        C_CHWIDTH        R5, 0   # 0x24e4
        MOV_P            R1, 1, R14, R0, R0   # 0x24e6
        MOVI             R5, 0   # 0x24ea
        ADDI_P           R5, 0, R5, 1   # 0x24ee
        MOV_P            R5, 1, R6, R0, R0   # 0x24f2
        ADD              R8, R5, R8, R0   # 0x24f6
        C_MOV            R13, R3   # 0x24fa
L24fc:  C_ADD            R15, R2   # 0x24fc
        LD_LOCAL         R3, 32   # 0x24fe
        C_ADDI           R3, 1   # 0x2502
        ST_LOCAL         R3, 32   # 0x2504
        SETP_NE_NP       P0, R0, R3, R2   # 0x2508
        LD_LOCAL         R9, 36   # 0x250c
        BRA_PRED         4, L251a   # 0x2510
        C_BRA            L2420   # 0x2514
L2516:  C_MOV            R8, R6   # 0x2516
        C_MOV            R9, R3   # 0x2518
L251a:  C_CHWIDTH        R5, 0   # 0x251a
        LD_LOCAL         R1, 56   # 0x251c
        C_MOV            R5, R1   # 0x2520
        C_CHWIDTH        R5, 1   # 0x2522
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2524
        LD_LOCAL         R12, 52   # 0x2528
        LD_LOCAL         R10, 40   # 0x252c
        BRA_PRED         0, L25e0   # 0x2530
        MOVI             R1, 0   # 0x2534
        ANDI             R4, R2, 3   # 0x2538
        MOVI             R6, 0   # 0x253c
L2540:  LD_LOCAL         R3, 20   # 0x2540
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x2544
        MOVI             R3, 0   # 0x2548
        BRA_PRED         0, L25a4   # 0x254c
L2550:  CHWIDTH_MULTI    40960, 1   # 0x2550
        ADD              R14, R1, R3, R0   # 0x2554
        C_SHLI           R14, 1   # 0x2558
        C_ADD            R14, R7   # 0x255a
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x255c
        SUB              R15, R15, R12, R0   # 0x2560
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2564
        C_CHWIDTH        R15, 0   # 0x2568
        ADDI             R15, R14, 2   # 0x256a
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x256e
        SUB              R13, R13, R12, R0   # 0x2572
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x2576
        ADDI             R15, R14, 4   # 0x257a
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x257e
        SUB              R13, R13, R12, R0   # 0x2582
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x2586
        C_CHWIDTH        R15, 1   # 0x258a
        C_ADDI           R14, 6   # 0x258c
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x258e
        SUB              R15, R15, R12, R0   # 0x2592
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2596
        C_ADDI           R3, 4   # 0x259a
        SETP_NE_NP       P0, R0, R9, R3   # 0x259c
        BRA_PRED         0, L2550   # 0x25a0
L25a4:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x25a4
        BRA_PRED         0, L25d4   # 0x25a8
        C_ADD            R3, R1   # 0x25ac
        C_MOV            R14, R4   # 0x25ae
L25b0:  C_CHWIDTH        R13, 1   # 0x25b0
        C_CHWIDTH        R15, 0   # 0x25b2
        SHLI             R15, R3, 1   # 0x25b4
        C_ADD            R15, R7   # 0x25b8
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x25ba
        SUB              R13, R13, R12, R0   # 0x25be
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x25c2
        C_ADDI           R3, 1   # 0x25c6
        ADDI             R14, R14, -1   # 0x25c8
        SETP_NE_NPI      P0, R0, R14, 0   # 0x25cc
        BRA_PRED         0, L25b0   # 0x25d0
L25d4:  C_ADD            R1, R2   # 0x25d4
        C_ADDI           R6, 1   # 0x25d6
        SETP_NE_NP       P0, R0, R6, R2   # 0x25d8
        BRA_PRED         0, L2540   # 0x25dc
L25e0:  CHWIDTH_MULTI    41248, 0   # 0x25e0
        LD_LOCAL         R1, 60   # 0x25e4
        MOVI             R2, 0   # 0x25e8
        CALL             R14, 129505   # 0x25ec
        C_MOV            R2, R1   # 0x25f0
        LD_LOCAL         R1, 64   # 0x25f2
        CALL             R14, 129500   # 0x25f6
        C_MOV            R2, R1   # 0x25fa
        C_MOV            R1, R10   # 0x25fc
        CALL             R14, 129496   # 0x25fe
        C_MOV            R2, R1   # 0x2602
        C_MOV            R1, R8   # 0x2604
        CALL             R14, 129492   # 0x2606
        C_MOV            R2, R5   # 0x260a
        CALL             R14, 129489   # 0x260c
        LD_LOCAL         R14, 48   # 0x2610
        LD_LOCAL         R13, 92   # 0x2614
        LD_LOCAL         R12, 88   # 0x2618
        LD_LOCAL         R11, 84   # 0x261c
        LD_LOCAL         R10, 80   # 0x2620
        LD_LOCAL         R9, 76   # 0x2624
        LD_LOCAL         R8, 72   # 0x2628
        C_RET            224   # 0x262c
        CHWIDTH_MULTI    7, 1   # 0x262e
        XOR              R0, R2, R1, R0   # 0x2632
        CHWIDTH_MULTI    7, 0   # 0x2636
        C_ANDI           R0, 1   # 0x263a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x263c
        MOVI             R0, 40961   # 0x2640
        C_MOV            R7, R0   # 0x2644
        SHRI             R0, R2, 1   # 0x2646
        C_CHWIDTH        R2, 1   # 0x264a
        XOR              R2, R0, R7, R0   # 0x264c
        C_CHWIDTH        R2, 0   # 0x2650
        MOV_P            R0, 0, R2, R0, R0   # 0x2652
        C_CHWIDTH        R0, 1   # 0x2656
        SHRI             R2, R1, 1   # 0x2658
        C_CHWIDTH        R2, 1   # 0x265c
        XOR              R2, R2, R0, R0   # 0x265e
        CHWIDTH_MULTI    5, 0   # 0x2662
        C_ANDI           R2, 1   # 0x2666
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2668
        C_CHWIDTH        R2, 1   # 0x266c
        SHRI             R0, R0, 1   # 0x266e
        XOR              R2, R0, R7, R0   # 0x2672
        C_CHWIDTH        R2, 0   # 0x2676
        SEL              R0, 0, R2, R0, R0   # 0x2678
        C_CHWIDTH        R0, 1   # 0x267c
        SHRI             R2, R1, 2   # 0x267e
        C_CHWIDTH        R2, 1   # 0x2682
        XOR              R2, R2, R0, R0   # 0x2684
        CHWIDTH_MULTI    5, 0   # 0x2688
        C_ANDI           R2, 1   # 0x268c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x268e
        C_CHWIDTH        R2, 1   # 0x2692
        SHRI             R0, R0, 1   # 0x2694
        XOR              R2, R0, R7, R0   # 0x2698
        C_CHWIDTH        R2, 0   # 0x269c
        SEL              R0, 0, R2, R0, R0   # 0x269e
        C_CHWIDTH        R0, 1   # 0x26a2
        SHRI             R2, R1, 3   # 0x26a4
        C_CHWIDTH        R2, 1   # 0x26a8
        XOR              R2, R2, R0, R0   # 0x26aa
        CHWIDTH_MULTI    5, 0   # 0x26ae
        C_ANDI           R2, 1   # 0x26b2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26b4
        C_CHWIDTH        R2, 1   # 0x26b8
        SHRI             R0, R0, 1   # 0x26ba
        XOR              R2, R0, R7, R0   # 0x26be
        C_CHWIDTH        R2, 0   # 0x26c2
        SEL              R0, 0, R2, R0, R0   # 0x26c4
        C_CHWIDTH        R0, 1   # 0x26c8
        SHRI             R2, R1, 4   # 0x26ca
        C_CHWIDTH        R2, 1   # 0x26ce
        XOR              R2, R2, R0, R0   # 0x26d0
        CHWIDTH_MULTI    5, 0   # 0x26d4
        C_ANDI           R2, 1   # 0x26d8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26da
        C_CHWIDTH        R2, 1   # 0x26de
        SHRI             R0, R0, 1   # 0x26e0
        XOR              R2, R0, R7, R0   # 0x26e4
        C_CHWIDTH        R2, 0   # 0x26e8
        SEL              R0, 0, R2, R0, R0   # 0x26ea
        C_CHWIDTH        R0, 1   # 0x26ee
        SHRI             R2, R1, 5   # 0x26f0
        C_CHWIDTH        R2, 1   # 0x26f4
        XOR              R2, R2, R0, R0   # 0x26f6
        CHWIDTH_MULTI    5, 0   # 0x26fa
        C_ANDI           R2, 1   # 0x26fe
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2700
        C_CHWIDTH        R2, 1   # 0x2704
        SHRI             R0, R0, 1   # 0x2706
        XOR              R2, R0, R7, R0   # 0x270a
        C_CHWIDTH        R2, 0   # 0x270e
        SEL              R0, 0, R2, R0, R0   # 0x2710
        C_CHWIDTH        R0, 1   # 0x2714
        SHRI             R2, R1, 6   # 0x2716
        C_CHWIDTH        R2, 1   # 0x271a
        XOR              R2, R2, R0, R0   # 0x271c
        CHWIDTH_MULTI    5, 0   # 0x2720
        C_ANDI           R2, 1   # 0x2724
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2726
        C_CHWIDTH        R2, 1   # 0x272a
        SHRI             R0, R0, 1   # 0x272c
        XOR              R2, R0, R7, R0   # 0x2730
        C_CHWIDTH        R2, 0   # 0x2734
        SEL              R0, 0, R2, R0, R0   # 0x2736
        MOVI             R2, 128   # 0x273a
        C_CHWIDTH        R2, 1   # 0x273e
        AND              R2, R1, R2, R0   # 0x2740
        C_CHWIDTH        R2, 0   # 0x2744
        SHRI             R2, R2, 7   # 0x2746
        ANDI             R3, R0, 1   # 0x274a
        C_CHWIDTH        R0, 1   # 0x274e
        C_CHWIDTH        R0, 0   # 0x2750
        SETP_EQ_NP       P0, R0, R2, R3   # 0x2752
        C_CHWIDTH        R2, 1   # 0x2756
        SHRI             R0, R0, 1   # 0x2758
        XOR              R2, R0, R7, R0   # 0x275c
        C_CHWIDTH        R2, 0   # 0x2760
        MOV_P            R2, 0, R0, R0, R0   # 0x2762
        C_CHWIDTH        R2, 1   # 0x2766
        SHRI             R0, R1, 8   # 0x2768
        C_CHWIDTH        R0, 1   # 0x276c
        XOR              R0, R2, R0, R0   # 0x276e
        CHWIDTH_MULTI    5, 0   # 0x2772
        C_ANDI           R0, 1   # 0x2776
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2778
        SHRI             R0, R2, 1   # 0x277c
        C_CHWIDTH        R2, 1   # 0x2780
        XOR              R2, R0, R7, R0   # 0x2782
        C_CHWIDTH        R2, 0   # 0x2786
        SEL              R0, 0, R2, R0, R0   # 0x2788
        C_CHWIDTH        R0, 1   # 0x278c
        SHRI             R2, R1, 9   # 0x278e
        C_CHWIDTH        R2, 1   # 0x2792
        XOR              R2, R2, R0, R0   # 0x2794
        CHWIDTH_MULTI    5, 0   # 0x2798
        C_ANDI           R2, 1   # 0x279c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x279e
        C_CHWIDTH        R2, 1   # 0x27a2
        SHRI             R0, R0, 1   # 0x27a4
        XOR              R2, R0, R7, R0   # 0x27a8
        C_CHWIDTH        R2, 0   # 0x27ac
        SEL              R0, 0, R2, R0, R0   # 0x27ae
        C_CHWIDTH        R0, 1   # 0x27b2
        SHRI             R2, R1, 10   # 0x27b4
        C_CHWIDTH        R2, 1   # 0x27b8
        XOR              R2, R2, R0, R0   # 0x27ba
        CHWIDTH_MULTI    5, 0   # 0x27be
        C_ANDI           R2, 1   # 0x27c2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27c4
        C_CHWIDTH        R2, 1   # 0x27c8
        SHRI             R0, R0, 1   # 0x27ca
        XOR              R2, R0, R7, R0   # 0x27ce
        C_CHWIDTH        R2, 0   # 0x27d2
        SEL              R0, 0, R2, R0, R0   # 0x27d4
        C_CHWIDTH        R0, 1   # 0x27d8
        SHRI             R2, R1, 11   # 0x27da
        C_CHWIDTH        R2, 1   # 0x27de
        XOR              R2, R2, R0, R0   # 0x27e0
        CHWIDTH_MULTI    5, 0   # 0x27e4
        C_ANDI           R2, 1   # 0x27e8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27ea
        C_CHWIDTH        R2, 1   # 0x27ee
        SHRI             R0, R0, 1   # 0x27f0
        XOR              R2, R0, R7, R0   # 0x27f4
        C_CHWIDTH        R2, 0   # 0x27f8
        SEL              R0, 0, R2, R0, R0   # 0x27fa
        C_CHWIDTH        R0, 1   # 0x27fe
        SHRI             R2, R1, 12   # 0x2800
        C_CHWIDTH        R2, 1   # 0x2804
        XOR              R2, R2, R0, R0   # 0x2806
        CHWIDTH_MULTI    5, 0   # 0x280a
        C_ANDI           R2, 1   # 0x280e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2810
        C_CHWIDTH        R2, 1   # 0x2814
        SHRI             R0, R0, 1   # 0x2816
        XOR              R2, R0, R7, R0   # 0x281a
        C_CHWIDTH        R2, 0   # 0x281e
        SEL              R0, 0, R2, R0, R0   # 0x2820
        C_CHWIDTH        R0, 1   # 0x2824
        SHRI             R2, R1, 13   # 0x2826
        C_CHWIDTH        R2, 1   # 0x282a
        XOR              R2, R2, R0, R0   # 0x282c
        CHWIDTH_MULTI    5, 0   # 0x2830
        C_ANDI           R2, 1   # 0x2834
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2836
        C_CHWIDTH        R2, 1   # 0x283a
        SHRI             R0, R0, 1   # 0x283c
        XOR              R2, R0, R7, R0   # 0x2840
        C_CHWIDTH        R2, 0   # 0x2844
        SEL              R0, 0, R2, R0, R0   # 0x2846
        C_CHWIDTH        R0, 1   # 0x284a
        SHRI             R2, R1, 14   # 0x284c
        C_CHWIDTH        R2, 1   # 0x2850
        XOR              R2, R2, R0, R0   # 0x2852
        CHWIDTH_MULTI    5, 0   # 0x2856
        C_ANDI           R2, 1   # 0x285a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x285c
        C_CHWIDTH        R2, 1   # 0x2860
        SHRI             R0, R0, 1   # 0x2862
        XOR              R2, R0, R7, R0   # 0x2866
        C_CHWIDTH        R2, 0   # 0x286a
        SEL              R0, 0, R2, R0, R0   # 0x286c
        SHRI             R1, R1, 15   # 0x2870
        ANDI             R2, R0, 1   # 0x2874
        C_CHWIDTH        R0, 1   # 0x2878
        C_CHWIDTH        R0, 0   # 0x287a
        SETP_EQ_NP       P0, R0, R1, R2   # 0x287c
        C_CHWIDTH        R1, 1   # 0x2880
        SHRI             R0, R0, 1   # 0x2882
        XOR              R1, R0, R7, R0   # 0x2886
        C_CHWIDTH        R1, 0   # 0x288a
        MOV_P            R1, 0, R0, R0, R0   # 0x288c
        MOVI             R0, 65535   # 0x2890
        C_AND            R1, R0   # 0x2894
        C_RET            224   # 0x2896
        MOVI             R15, 2   # 0x2898
        LD_GLOBAL        R15, R15, 24   # 0x289c
        SRD              R0, 3   # 0x28a0
        C_ADD            R15, R0   # 0x28a2
        ST_LOCAL         R8, 196   # 0x28a4
        C_CHWIDTH        R8, 1   # 0x28a8
        ST_LOCAL         R9, 200   # 0x28aa
        ST_LOCAL         R10, 204   # 0x28ae
        ST_LOCAL         R11, 208   # 0x28b2
        ST_LOCAL         R12, 212   # 0x28b6
        ST_LOCAL         R13, 216   # 0x28ba
        ST_LOCAL         R14, 184   # 0x28be
        ST_LOCAL         R2, 120   # 0x28c2
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x28c6
        SHLI             R0, R0, 16   # 0x28ca
        LD_GLOBAL_IDX    R5, R1, R2, 0, 56   # 0x28ce
        SHRI             R4, R5, 16   # 0x28d2
        OR               R6, R0, R4, R0   # 0x28d6
        MOVI             R0, 65535   # 0x28da
        AND              R7, R5, R0, R0   # 0x28de
        ST_LOCAL         R1, 104   # 0x28e2
        SZ_GLOBAL_LD_U16 R8, R1, R2, 0, 4   # 0x28e6
        MOVI             R2, 0   # 0x28ea
        C_MOV            R14, R3   # 0x28ee
        C_CHWIDTH        R14, 1   # 0x28f0
        CVT_SEXT         R3, R8, R0, R0   # 0x28f2
        SETP_LT_NPI      P0, R0, R3, 1   # 0x28f6
        BRA_PRED         0, L2c2c   # 0x28fa
        C_CHWIDTH        R14, 0   # 0x28fe
        C_MOV            R12, R7   # 0x2900
        C_CHWIDTH        R7, 1   # 0x2902
        C_MOV            R1, R6   # 0x2904
        ADDI             R7, R8, 255   # 0x2906
        CHWIDTH_MULTI    384, 0   # 0x290a
        ST_LOCAL         R7, 128   # 0x290e
        MOVI             R4, 1   # 0x2912
        C_MOV            R7, R4   # 0x2916
        ST_LOCAL         R7, 108   # 0x2918
        MOVI             R4, 255   # 0x291c
        C_MOV            R6, R2   # 0x2920
        ST_LOCAL         R2, 96   # 0x2922
        ST_LOCAL         R2, 116   # 0x2926
        ST_LOCAL         R14, 124   # 0x292a
        C_MOV            R5, R14   # 0x292e
        C_CHWIDTH        R5, 1   # 0x2930
        ST_LOCAL         R8, 100   # 0x2932
        ST_LOCAL         R4, 112   # 0x2936
L293a:  C_CHWIDTH        R11, 0   # 0x293a
        C_MOV            R11, R1   # 0x293c
        SHLI             R7, R11, 16   # 0x293e
        C_MOV            R9, R12   # 0x2942
        AND              R14, R7, R9, R0   # 0x2944
        ADD              R8, R7, R9, R0   # 0x2948
        C_OR             R7, R9   # 0x294c
        C_ANDN           R7, R8   # 0x294e
        C_OR             R7, R14   # 0x2950
        SHRI             R7, R7, 31   # 0x2952
        SHRI             R14, R11, 16   # 0x2956
        C_ADD            R7, R14   # 0x295a
        OR               R10, R8, R7, R0   # 0x295c
        CVT_SEXT         R7, R5, R0, R0   # 0x2960
        MOVI48           R3, 4294967295   # 0x2964
        SETP_LT_NP       P0, R0, R3, R7   # 0x296a
        BRA_PRED         4, L29ce   # 0x296e
        MOVI             R8, 0   # 0x2972
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2976
        BRA_PRED         0, L2a2e   # 0x297a
        C_CHWIDTH        R5, 0   # 0x297e
        C_MOV            R11, R1   # 0x2980
        C_MOV            R9, R12   # 0x2982
L2984:  LD_GLOBAL_IDX    R7, R11, R9, 0, 8   # 0x2984
        LD_GLOBAL_IDX    R14, R11, R9, 0, 12   # 0x2988
        SHLI             R14, R14, 16   # 0x298c
        SHRI             R3, R7, 16   # 0x2990
        C_OR             R3, R14   # 0x2994
        C_CHWIDTH        R14, 1   # 0x2996
        C_AND            R7, R0   # 0x2998
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 2   # 0x299a
        C_CHWIDTH        R14, 0   # 0x299e
        SETP_EQ_NP       P0, R0, R14, R5   # 0x29a0
        BRA_PRED         0, L2a3c   # 0x29a4
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x29a8
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x29ac
        SHRI             R14, R7, 16   # 0x29b0
        SHLI             R9, R3, 16   # 0x29b4
        OR               R11, R9, R14, R0   # 0x29b8
        C_AND            R3, R0   # 0x29bc
        C_OR             R3, R7   # 0x29be
        AND              R9, R7, R0, R0   # 0x29c0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x29c4
        BRA_PRED         4, L2984   # 0x29c8
        C_BRA            L2a2e   # 0x29cc
L29ce:  MOVI             R8, 0   # 0x29ce
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x29d2
        BRA_PRED         0, L2a2e   # 0x29d6
L29da:  LD_GLOBAL_IDX    R3, R11, R9, 0, 8   # 0x29da
        LD_GLOBAL_IDX    R7, R11, R9, 0, 12   # 0x29de
        SHLI             R7, R7, 16   # 0x29e2
        SHRI             R14, R3, 16   # 0x29e6
        C_OR             R7, R14   # 0x29ea
        C_CHWIDTH        R14, 1   # 0x29ec
        C_AND            R3, R0   # 0x29ee
        SZ_GLOBAL_LD_U16 R14, R7, R3, 0, 0   # 0x29f0
        C_CHWIDTH        R3, 1   # 0x29f4
        XOR              R14, R14, R2, R0   # 0x29f6
        AND              R3, R14, R4, R0   # 0x29fa
        C_CHWIDTH        R3, 0   # 0x29fe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2a00
        BRA_PRED         0, L2a3c   # 0x2a04
        C_CHWIDTH        R14, 0   # 0x2a08
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2a0a
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2a0e
        SHRI             R14, R7, 16   # 0x2a12
        SHLI             R9, R3, 16   # 0x2a16
        OR               R11, R9, R14, R0   # 0x2a1a
        C_AND            R3, R0   # 0x2a1e
        C_OR             R3, R7   # 0x2a20
        AND              R9, R7, R0, R0   # 0x2a22
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2a26
        BRA_PRED         0, L29da   # 0x2a2a
L2a2e:  MOVI             R9, 0   # 0x2a2e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a32
        BRA_PRED         0, L2aa4   # 0x2a36
        C_BRA            L2a48   # 0x2a3a
L2a3c:  C_CHWIDTH        R14, 0   # 0x2a3c
        C_MOV            R8, R11   # 0x2a3e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a40
        BRA_PRED         0, L2aa4   # 0x2a44
L2a48:  MOVI             R10, 0   # 0x2a48
        MOVI             R14, 0   # 0x2a4c
L2a50:  C_MOV            R4, R12   # 0x2a50
        C_MOV            R11, R1   # 0x2a52
        SHLI             R3, R10, 16   # 0x2a54
        AND              R7, R3, R14, R0   # 0x2a58
        ADD              R1, R3, R14, R0   # 0x2a5c
        C_OR             R3, R14   # 0x2a60
        C_ANDN           R3, R1   # 0x2a62
        C_OR             R3, R7   # 0x2a64
        SHRI             R3, R3, 31   # 0x2a66
        SHRI             R7, R10, 16   # 0x2a6a
        C_ADD            R3, R7   # 0x2a6e
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x2a70
        ST_GLOBAL_IDX    R1, R11, R4, 0, 0   # 0x2a74
        LD_GLOBAL_IDX    R14, R11, R4, 0, 4   # 0x2a78
        ST_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2a7c
        SHRI             R3, R7, 16   # 0x2a80
        SHLI             R10, R14, 16   # 0x2a84
        OR               R1, R10, R3, R0   # 0x2a88
        AND              R3, R14, R0, R0   # 0x2a8c
        C_OR             R3, R7   # 0x2a90
        AND              R12, R7, R0, R0   # 0x2a92
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2a96
        C_MOV            R10, R11   # 0x2a9a
        C_MOV            R14, R4   # 0x2a9c
        BRA_PRED         0, L2a50   # 0x2a9e
        C_BRA            L2aac   # 0x2aa2
L2aa4:  MOVI             R11, 0   # 0x2aa4
        MOVI             R4, 0   # 0x2aa8
L2aac:  C_MOV            R12, R4   # 0x2aac
        C_MOV            R1, R11   # 0x2aae
        SHLI             R3, R8, 16   # 0x2ab0
        AND              R7, R3, R9, R0   # 0x2ab4
        ADD              R14, R3, R9, R0   # 0x2ab8
        C_OR             R3, R9   # 0x2abc
        C_ANDN           R3, R14   # 0x2abe
        C_OR             R3, R7   # 0x2ac0
        SHRI             R3, R3, 31   # 0x2ac2
        SHRI             R7, R8, 16   # 0x2ac6
        C_ADD            R3, R7   # 0x2aca
        C_OR             R3, R14   # 0x2acc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ace
        BRA_PRED         0, L2b2c   # 0x2ad2
        C_CHWIDTH        R11, 1   # 0x2ad6
        C_MOV            R7, R1   # 0x2ad8
        C_MOV            R4, R12   # 0x2ada
        LD_GLOBAL_IDX    R3, R7, R4, 0, 0   # 0x2adc
        LD_GLOBAL_IDX    R7, R7, R4, 0, 4   # 0x2ae0
        SHLI             R7, R7, 16   # 0x2ae4
        SHRI             R14, R3, 16   # 0x2ae8
        C_OR             R7, R14   # 0x2aec
        C_AND            R3, R0   # 0x2aee
        LD_GLOBAL_IDX    R14, R7, R3, 0, 8   # 0x2af0
        LD_GLOBAL_IDX    R3, R7, R3, 0, 12   # 0x2af4
        SHLI             R3, R3, 16   # 0x2af8
        SHRI             R7, R14, 16   # 0x2afc
        C_OR             R3, R7   # 0x2b00
        AND              R7, R14, R0, R0   # 0x2b02
        C_CHWIDTH        R14, 1   # 0x2b06
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 0   # 0x2b08
        C_CHWIDTH        R14, 0   # 0x2b0c
        SHRI             R3, R14, 8   # 0x2b0e
        LD_LOCAL         R14, 108   # 0x2b12
        AND              R11, R3, R14, R0   # 0x2b16
        LD_LOCAL         R14, 116   # 0x2b1a
        C_CHWIDTH        R14, 1   # 0x2b1e
        ADDI             R14, R14, 1   # 0x2b20
        C_CHWIDTH        R14, 0   # 0x2b24
        ST_LOCAL         R14, 116   # 0x2b26
        C_BRA            L2bc6   # 0x2b2a
L2b2c:  CHWIDTH_MULTI    3072, 1   # 0x2b2c
        LD_GLOBAL_IDX    R3, R8, R9, 0, 12   # 0x2b30
        SHLI             R3, R3, 16   # 0x2b34
        LD_GLOBAL_IDX    R7, R8, R9, 0, 8   # 0x2b38
        SHRI             R14, R7, 16   # 0x2b3c
        C_OR             R3, R14   # 0x2b40
        C_AND            R7, R0   # 0x2b42
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 0   # 0x2b44
        C_CHWIDTH        R10, 0   # 0x2b48
        LD_GLOBAL_IDX    R14, R8, R9, 0, 4   # 0x2b4a
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x2b4e
        SHRI             R3, R10, 9   # 0x2b52
        C_CHWIDTH        R3, 1   # 0x2b56
        AND              R3, R10, R3, R0   # 0x2b58
        AND              R10, R14, R0, R0   # 0x2b5c
        C_OR             R10, R7   # 0x2b60
        LD_LOCAL         R4, 108   # 0x2b62
        AND              R11, R3, R4, R0   # 0x2b66
        C_CHWIDTH        R3, 0   # 0x2b6a
        LD_LOCAL         R3, 96   # 0x2b6c
        C_CHWIDTH        R3, 1   # 0x2b70
        ADDI             R3, R3, 1   # 0x2b72
        C_CHWIDTH        R3, 0   # 0x2b76
        ST_LOCAL         R3, 96   # 0x2b78
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b7c
        BRA_PRED         0, L2bc6   # 0x2b80
        SHRI             R3, R7, 16   # 0x2b84
        SHLI             R14, R14, 16   # 0x2b88
        C_OR             R3, R14   # 0x2b8c
        C_AND            R7, R0   # 0x2b8e
        LD_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2b90
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 4   # 0x2b94
        ST_GLOBAL_IDX    R10, R8, R9, 0, 4   # 0x2b98
        ST_GLOBAL_IDX    R14, R8, R9, 0, 0   # 0x2b9c
        C_MOV            R9, R1   # 0x2ba0
        C_MOV            R4, R12   # 0x2ba2
        LD_GLOBAL_IDX    R14, R9, R4, 0, 0   # 0x2ba4
        SZ_GLOBAL_LD_U16 R8, R9, R4, 0, 4   # 0x2ba8
        ST_GLOBAL_IDX    R8, R3, R7, 0, 4   # 0x2bac
        ST_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2bb0
        SHRI             R14, R3, 16   # 0x2bb4
        ST_GLOBAL_IDX    R14, R9, R4, 0, 4   # 0x2bb8
        SHLI             R3, R3, 16   # 0x2bbc
        C_OR             R3, R7   # 0x2bc0
        ST_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x2bc2
L2bc6:  CHWIDTH_MULTI    108, 1   # 0x2bc6
        ADD              R6, R11, R6, R0   # 0x2bca
        C_MOV            R14, R0   # 0x2bce
        XOR              R3, R5, R14, R0   # 0x2bd0
        C_CHWIDTH        R3, 0   # 0x2bd4
        SHRI             R3, R3, 15   # 0x2bd6
        ADD              R5, R5, R3, R0   # 0x2bda
        ADDI             R2, R2, 1   # 0x2bde
        C_CHWIDTH        R2, 0   # 0x2be2
        LD_LOCAL         R8, 100   # 0x2be4
        SETP_NE_NP       P0, R0, R2, R8   # 0x2be8
        LD_LOCAL         R4, 112   # 0x2bec
        BRA_PRED         0, L293a   # 0x2bf0
        C_CHWIDTH        R5, 0   # 0x2bf4
        C_CHWIDTH        R2, 1   # 0x2bf6
        MOVI             R0, 255   # 0x2bf8
        LD_LOCAL         R14, 128   # 0x2bfc
        AND              R2, R14, R0, R0   # 0x2c00
        C_CHWIDTH        R2, 0   # 0x2c04
        LD_LOCAL         R0, 96   # 0x2c06
        SHLI             R0, R0, 2   # 0x2c0a
        LD_LOCAL         R14, 116   # 0x2c0e
        C_CHWIDTH        R14, 1   # 0x2c12
        SUB              R14, R0, R14, R0   # 0x2c14
        C_CHWIDTH        R0, 1   # 0x2c18
        ADD              R0, R14, R6, R0   # 0x2c1a
        CHWIDTH_MULTI    16449, 0   # 0x2c1e
        C_MOV            R6, R1   # 0x2c22
        C_MOV            R7, R12   # 0x2c24
        LD_LOCAL         R14, 124   # 0x2c26
        C_BRA            L2c32   # 0x2c2a
L2c2c:  C_CHWIDTH        R14, 0   # 0x2c2c
        C_MOV            R5, R14   # 0x2c2e
        C_MOV            R0, R2   # 0x2c30
L2c32:  C_CHWIDTH        R14, 1   # 0x2c32
        ST_LOCAL         R5, 188   # 0x2c34
        ST_LOCAL         R0, 180   # 0x2c38
        CVT_SEXT         R0, R14, R0, R0   # 0x2c3c
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2c40
        ST_LOCAL         R2, 192   # 0x2c44
        BRA_PRED         0, L3252   # 0x2c48
        CHWIDTH_MULTI    18432, 0   # 0x2c4c
        MOVI             R0, 1   # 0x2c50
        ST_LOCAL         R0, 168   # 0x2c54
        MOVI             R12, 65535   # 0x2c58
        MOVI             R0, 128   # 0x2c5c
        C_MOV            R14, R0   # 0x2c60
        ST_LOCAL         R14, 108   # 0x2c62
        MOVI             R0, 7   # 0x2c66
        C_MOV            R14, R0   # 0x2c6a
        ST_LOCAL         R14, 128   # 0x2c6c
        MOVI             R0, 15   # 0x2c70
        C_MOV            R14, R0   # 0x2c74
        ST_LOCAL         R14, 132   # 0x2c76
        MOVI             R0, 127   # 0x2c7a
        C_MOV            R14, R0   # 0x2c7e
        ST_LOCAL         R14, 112   # 0x2c80
        MOVI             R0, 65280   # 0x2c84
        C_MOV            R14, R0   # 0x2c88
        ST_LOCAL         R14, 136   # 0x2c8a
L2c8e:  MOVI             R5, 0   # 0x2c8e
        MOVI             R10, 0   # 0x2c92
        MOVI             R11, 0   # 0x2c96
        MOVI             R0, 0   # 0x2c9a
        ST_LOCAL         R0, 164   # 0x2c9e
        ST_LOCAL         R0, 160   # 0x2ca2
L2ca6:  LD_LOCAL         R4, 168   # 0x2ca6
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2caa
        BRA_PRED         0, L2ce8   # 0x2cae
        MOVI             R2, 0   # 0x2cb2
        C_MOV            R0, R6   # 0x2cb6
        C_MOV            R1, R7   # 0x2cb8
L2cba:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x2cba
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x2cbe
        AND              R0, R3, R12, R0   # 0x2cc2
        C_OR             R0, R1   # 0x2cc6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2cc8
        BRA_PRED         4, L2cf2   # 0x2ccc
        SHRI             R0, R1, 16   # 0x2cd0
        SHLI             R3, R3, 16   # 0x2cd4
        C_OR             R0, R3   # 0x2cd8
        C_AND            R1, R12   # 0x2cda
        C_ADDI           R2, 1   # 0x2cdc
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2cde
        BRA_PRED         4, L2cba   # 0x2ce2
        C_BRA            L2cfe   # 0x2ce6
L2ce8:  MOVI             R4, 0   # 0x2ce8
        C_MOV            R0, R6   # 0x2cec
        C_MOV            R1, R7   # 0x2cee
        C_BRA            L2cfe   # 0x2cf0
L2cf2:  MOVI             R0, 0   # 0x2cf2
        ADDI             R4, R2, 1   # 0x2cf6
        MOVI             R1, 0   # 0x2cfa
L2cfe:  ST_LOCAL         R5, 176   # 0x2cfe
        ADDI             R2, R5, 1   # 0x2d02
        ST_LOCAL         R2, 172   # 0x2d06
        C_MOV            R9, R6   # 0x2d0a
        C_MOV            R13, R7   # 0x2d0c
        C_MOV            R6, R0   # 0x2d0e
        C_MOV            R7, R1   # 0x2d10
        LD_LOCAL         R0, 168   # 0x2d12
        ST_LOCAL         R0, 100   # 0x2d16
L2d1a:  MOVI             R0, 0   # 0x2d1a
        SETP_LT_NP       P0, R0, R0, R4   # 0x2d1e
        BRA_PRED         0, L2d58   # 0x2d22
        SHLI             R0, R6, 16   # 0x2d26
        AND              R1, R0, R7, R0   # 0x2d2a
        ADD              R2, R0, R7, R0   # 0x2d2e
        C_OR             R0, R7   # 0x2d32
        C_ANDN           R0, R2   # 0x2d34
        C_OR             R0, R1   # 0x2d36
        SHRI             R0, R0, 31   # 0x2d38
        SHRI             R1, R6, 16   # 0x2d3c
        C_ADD            R0, R1   # 0x2d40
        C_OR             R0, R2   # 0x2d42
        LD_LOCAL         R1, 100   # 0x2d44
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2d48
        BRA_PRED         0, L3212   # 0x2d4c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d50
        BRA_PRED         0, L3212   # 0x2d54
L2d58:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2d58
        BRA_PRED         4, L2e98   # 0x2d5c
        LD_LOCAL         R0, 100   # 0x2d60
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d64
        BRA_PRED         0, L2ece   # 0x2d68
        SHLI             R0, R6, 16   # 0x2d6c
        AND              R1, R0, R7, R0   # 0x2d70
        ADD              R2, R0, R7, R0   # 0x2d74
        C_OR             R0, R7   # 0x2d78
        C_ANDN           R0, R2   # 0x2d7a
        C_OR             R0, R1   # 0x2d7c
        SHRI             R0, R0, 31   # 0x2d7e
        SHRI             R1, R6, 16   # 0x2d82
        C_ADD            R0, R1   # 0x2d86
        C_OR             R0, R2   # 0x2d88
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2d8a
        BRA_PRED         4, L2ece   # 0x2d8e
        LD_GLOBAL_IDX    R3, R6, R7, 0, 8   # 0x2d92
        ST_LOCAL         R7, 116   # 0x2d96
        LD_GLOBAL_IDX    R5, R6, R7, 0, 12   # 0x2d9a
        LD_GLOBAL_IDX    R0, R9, R13, 0, 8   # 0x2d9e
        LD_GLOBAL_IDX    R1, R9, R13, 0, 12   # 0x2da2
        SHLI             R1, R1, 16   # 0x2da6
        SHRI             R2, R0, 16   # 0x2daa
        C_OR             R1, R2   # 0x2dae
        AND              R2, R0, R12, R0   # 0x2db0
        CHWIDTH_MULTI    4097, 1   # 0x2db4
        SZ_GLOBAL_LD_U16 R12, R1, R2, 0, 0   # 0x2db8
        LD_LOCAL         R7, 108   # 0x2dbc
        AND              R0, R12, R7, R0   # 0x2dc0
        C_CHWIDTH        R0, 0   # 0x2dc4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dc6
        ST_LOCAL         R4, 96   # 0x2dca
        BRA_PRED         4, L2ef4   # 0x2dce
        C_CHWIDTH        R0, 1   # 0x2dd2
        ST_LOCAL         R2, 152   # 0x2dd4
        ST_LOCAL         R1, 148   # 0x2dd8
        ST_LOCAL         R5, 144   # 0x2ddc
        ST_LOCAL         R3, 140   # 0x2de0
        LD_LOCAL         R14, 128   # 0x2de4
        AND              R0, R12, R14, R0   # 0x2de8
        CHWIDTH_MULTI    4097, 0   # 0x2dec
        SHRI             R1, R12, 3   # 0x2df0
        C_CHWIDTH        R1, 1   # 0x2df4
        LD_LOCAL         R14, 132   # 0x2df6
        AND              R1, R1, R14, R0   # 0x2dfa
        C_CHWIDTH        R1, 0   # 0x2dfe
        MULI             R1, R1, 17   # 0x2e00
        C_MOV            R3, R1   # 0x2e04
        C_CHWIDTH        R3, 1   # 0x2e06
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2e08
        BRA_PRED         0, L2f00   # 0x2e0c
        C_CHWIDTH        R8, 0   # 0x2e10
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e12
        C_MOV            R4, R12   # 0x2e16
        BRA_PRED         0, L2f48   # 0x2e18
        C_CHWIDTH        R3, 0   # 0x2e1c
        ST_LOCAL         R13, 156   # 0x2e1e
        ST_LOCAL         R6, 124   # 0x2e22
        MOVI             R1, 34   # 0x2e26
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2e2a
        SEL              R6, 0, R3, R1, R0   # 0x2e2e
        LD_LOCAL         R13, 104   # 0x2e32
        LD_LOCAL         R8, 120   # 0x2e36
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2e3a
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2e3e
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2e42
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2e46
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2e4a
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2e4e
        ST_GLOBAL        R3, R15, 32   # 0x2e52
        SHLI             R2, R2, 16   # 0x2e56
        SHRI             R3, R0, 16   # 0x2e5a
        C_OR             R2, R3   # 0x2e5e
        MOVI             R3, 65535   # 0x2e60
        C_AND            R3, R0   # 0x2e64
        CALL             R14, 127407   # 0x2e66
        C_CHWIDTH        R0, 1   # 0x2e6a
        MOVI             R15, 2   # 0x2e6c
        LD_GLOBAL        R15, R15, 24   # 0x2e70
        SRD              R3, 3   # 0x2e74
        C_ADD            R15, R3   # 0x2e76
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2e78
        C_CHWIDTH        R0, 0   # 0x2e7c
        C_MOV            R4, R1   # 0x2e7e
        C_CHWIDTH        R4, 1   # 0x2e80
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e82
        BRA_PRED         0, L2e8e   # 0x2e86
        SZ_GLOBAL_ST_16  R4, R13, R8, 0, 102   # 0x2e8a
L2e8e:  LD_LOCAL         R6, 124   # 0x2e8e
        LD_LOCAL         R13, 156   # 0x2e92
        C_BRA            L2f48   # 0x2e96
L2e98:  LD_GLOBAL_IDX    R1, R6, R7, 0, 0   # 0x2e98
        LD_GLOBAL_IDX    R0, R6, R7, 0, 4   # 0x2e9c
        SHLI             R0, R0, 16   # 0x2ea0
        SHRI             R2, R1, 16   # 0x2ea4
        C_OR             R0, R2   # 0x2ea8
        AND              R2, R1, R12, R0   # 0x2eaa
        MOVI             R1, 0   # 0x2eae
        ST_LOCAL         R1, 96   # 0x2eb2
        LD_LOCAL         R1, 100   # 0x2eb6
        ADDI             R1, R1, -1   # 0x2eba
        ST_LOCAL         R1, 100   # 0x2ebe
        C_MOV            R1, R9   # 0x2ec2
        C_MOV            R3, R13   # 0x2ec4
        C_MOV            R4, R6   # 0x2ec6
        C_MOV            R5, R7   # 0x2ec8
        BRA              L31a6   # 0x2eca
L2ece:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x2ece
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x2ed2
        SHLI             R1, R1, 16   # 0x2ed6
        SHRI             R2, R0, 16   # 0x2eda
        C_OR             R1, R2   # 0x2ede
        AND              R3, R0, R12, R0   # 0x2ee0
        ADDI             R4, R4, -1   # 0x2ee4
        ST_LOCAL         R4, 96   # 0x2ee8
        C_MOV            R0, R6   # 0x2eec
        C_MOV            R2, R7   # 0x2eee
        BRA              L31a2   # 0x2ef0
L2ef4:  C_CHWIDTH        R2, 1   # 0x2ef4
        LD_LOCAL         R14, 112   # 0x2ef6
        AND              R2, R12, R14, R0   # 0x2efa
        C_BRA            L2fa6   # 0x2efe
L2f00:  CHWIDTH_MULTI    264, 0   # 0x2f00
        ST_LOCAL         R6, 124   # 0x2f04
        LD_LOCAL         R1, 104   # 0x2f08
        LD_LOCAL         R8, 120   # 0x2f0c
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x2f10
        ADDI             R2, R8, 64   # 0x2f14
        CALL             R14, 128640   # 0x2f18
        C_CHWIDTH        R0, 1   # 0x2f1c
        MOVI             R15, 2   # 0x2f1e
        LD_GLOBAL        R15, R15, 24   # 0x2f22
        SRD              R3, 3   # 0x2f26
        C_ADD            R15, R3   # 0x2f28
        LD_LOCAL         R3, 104   # 0x2f2a
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x2f2e
        C_CHWIDTH        R0, 0   # 0x2f32
        C_MOV            R4, R1   # 0x2f34
        C_CHWIDTH        R4, 1   # 0x2f36
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2f38
        BRA_PRED         0, L2f44   # 0x2f3c
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x2f40
L2f44:  LD_LOCAL         R6, 124   # 0x2f44
L2f48:  CHWIDTH_MULTI    24, 0   # 0x2f48
        LD_LOCAL         R5, 120   # 0x2f4c
        LD_LOCAL         R8, 104   # 0x2f50
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x2f54
        C_MOV            R1, R4   # 0x2f58
        CALL             R14, 129896   # 0x2f5a
        C_CHWIDTH        R2, 1   # 0x2f5e
        MOVI             R15, 2   # 0x2f60
        LD_GLOBAL        R15, R15, 24   # 0x2f64
        SRD              R3, 3   # 0x2f68
        C_ADD            R15, R3   # 0x2f6a
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x2f6c
        LD_LOCAL         R14, 112   # 0x2f70
        AND              R2, R4, R14, R0   # 0x2f74
        LD_LOCAL         R14, 136   # 0x2f78
        C_CHWIDTH        R14, 1   # 0x2f7c
        AND              R14, R12, R14, R0   # 0x2f7e
        OR               R14, R14, R2, R0   # 0x2f82
        LD_LOCAL         R7, 108   # 0x2f86
        OR               R14, R14, R7, R0   # 0x2f8a
        LD_LOCAL         R0, 148   # 0x2f8e
        LD_LOCAL         R1, 152   # 0x2f92
        SZ_GLOBAL_ST_16  R14, R0, R1, 0, 0   # 0x2f96
        LD_LOCAL         R4, 96   # 0x2f9a
        LD_LOCAL         R3, 140   # 0x2f9e
        LD_LOCAL         R5, 144   # 0x2fa2
L2fa6:  C_CHWIDTH        R12, 1   # 0x2fa6
        SHLI             R0, R5, 16   # 0x2fa8
        SHRI             R1, R3, 16   # 0x2fac
        C_OR             R1, R0   # 0x2fb0
        MOVI             R0, 65535   # 0x2fb2
        C_AND            R3, R0   # 0x2fb6
        C_CHWIDTH        R0, 1   # 0x2fb8
        SZ_GLOBAL_LD_U16 R12, R1, R3, 0, 0   # 0x2fba
        AND              R0, R12, R7, R0   # 0x2fbe
        C_CHWIDTH        R0, 0   # 0x2fc2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2fc4
        BRA_PRED         4, L3092   # 0x2fc8
        C_CHWIDTH        R0, 1   # 0x2fcc
        CHWIDTH_MULTI    16388, 0   # 0x2fce
        ST_LOCAL         R3, 148   # 0x2fd2
        ST_LOCAL         R1, 144   # 0x2fd6
        ST_LOCAL         R2, 140   # 0x2fda
        LD_LOCAL         R14, 128   # 0x2fde
        AND              R0, R12, R14, R0   # 0x2fe2
        CHWIDTH_MULTI    4097, 0   # 0x2fe6
        SHRI             R1, R12, 3   # 0x2fea
        C_CHWIDTH        R1, 1   # 0x2fee
        LD_LOCAL         R14, 132   # 0x2ff0
        AND              R1, R1, R14, R0   # 0x2ff4
        C_CHWIDTH        R1, 0   # 0x2ff8
        MULI             R1, R1, 17   # 0x2ffa
        C_MOV            R3, R1   # 0x2ffe
        C_CHWIDTH        R3, 1   # 0x3000
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x3002
        BRA_PRED         0, L30a0   # 0x3006
        SETP_NE_NPI      P0, R0, R0, 0   # 0x300a
        C_MOV            R4, R12   # 0x300e
        BRA_PRED         0, L30e8   # 0x3010
        CHWIDTH_MULTI    264, 0   # 0x3014
        ST_LOCAL         R9, 152   # 0x3018
        ST_LOCAL         R6, 124   # 0x301c
        MOVI             R1, 34   # 0x3020
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3024
        SEL              R6, 0, R3, R1, R0   # 0x3028
        LD_LOCAL         R9, 104   # 0x302c
        LD_LOCAL         R8, 120   # 0x3030
        SZ_GLOBAL_LD_U16 R5, R9, R8, 0, 2   # 0x3034
        SZ_GLOBAL_LD_U16 R4, R9, R8, 0, 0   # 0x3038
        LD_GLOBAL_IDX    R1, R9, R8, 0, 40   # 0x303c
        LD_GLOBAL_IDX    R0, R9, R8, 0, 32   # 0x3040
        LD_GLOBAL_IDX    R2, R9, R8, 0, 36   # 0x3044
        SZ_GLOBAL_LD_U16 R3, R9, R8, 0, 96   # 0x3048
        ST_GLOBAL        R3, R15, 32   # 0x304c
        SHLI             R2, R2, 16   # 0x3050
        SHRI             R3, R0, 16   # 0x3054
        C_OR             R2, R3   # 0x3058
        MOVI             R3, 65535   # 0x305a
        C_AND            R3, R0   # 0x305e
        CALL             R14, 127154   # 0x3060
        C_CHWIDTH        R0, 1   # 0x3064
        MOVI             R15, 2   # 0x3066
        LD_GLOBAL        R15, R15, 24   # 0x306a
        SRD              R3, 3   # 0x306e
        C_ADD            R15, R3   # 0x3070
        SZ_GLOBAL_LD_U16 R0, R9, R8, 0, 102   # 0x3072
        C_CHWIDTH        R0, 0   # 0x3076
        C_MOV            R4, R1   # 0x3078
        C_CHWIDTH        R4, 1   # 0x307a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x307c
        BRA_PRED         0, L3088   # 0x3080
        SZ_GLOBAL_ST_16  R4, R9, R8, 0, 102   # 0x3084
L3088:  LD_LOCAL         R6, 124   # 0x3088
        LD_LOCAL         R9, 152   # 0x308c
        C_BRA            L30e8   # 0x3090
L3092:  C_CHWIDTH        R0, 1   # 0x3092
        C_CHWIDTH        R14, 0   # 0x3094
        LD_LOCAL         R14, 112   # 0x3096
        AND              R0, R12, R14, R0   # 0x309a
        C_BRA            L3142   # 0x309e
L30a0:  CHWIDTH_MULTI    264, 0   # 0x30a0
        ST_LOCAL         R6, 124   # 0x30a4
        LD_LOCAL         R1, 104   # 0x30a8
        LD_LOCAL         R8, 120   # 0x30ac
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x30b0
        ADDI             R2, R8, 64   # 0x30b4
        CALL             R14, 128432   # 0x30b8
        C_CHWIDTH        R0, 1   # 0x30bc
        MOVI             R15, 2   # 0x30be
        LD_GLOBAL        R15, R15, 24   # 0x30c2
        SRD              R3, 3   # 0x30c6
        C_ADD            R15, R3   # 0x30c8
        LD_LOCAL         R3, 104   # 0x30ca
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x30ce
        C_CHWIDTH        R0, 0   # 0x30d2
        C_MOV            R4, R1   # 0x30d4
        C_CHWIDTH        R4, 1   # 0x30d6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30d8
        BRA_PRED         0, L30e4   # 0x30dc
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x30e0
L30e4:  LD_LOCAL         R6, 124   # 0x30e4
L30e8:  CHWIDTH_MULTI    280, 0   # 0x30e8
        LD_LOCAL         R5, 120   # 0x30ec
        LD_LOCAL         R8, 104   # 0x30f0
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x30f4
        C_MOV            R1, R4   # 0x30f8
        CALL             R14, 129688   # 0x30fa
        C_CHWIDTH        R0, 1   # 0x30fe
        MOVI             R15, 2   # 0x3100
        LD_GLOBAL        R15, R15, 24   # 0x3104
        SRD              R3, 3   # 0x3108
        C_ADD            R15, R3   # 0x310a
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x310c
        LD_LOCAL         R14, 112   # 0x3110
        AND              R0, R4, R14, R0   # 0x3114
        LD_LOCAL         R14, 136   # 0x3118
        C_CHWIDTH        R14, 1   # 0x311c
        AND              R14, R12, R14, R0   # 0x311e
        OR               R14, R14, R0, R0   # 0x3122
        LD_LOCAL         R7, 108   # 0x3126
        OR               R14, R14, R7, R0   # 0x312a
        LD_LOCAL         R1, 144   # 0x312e
        LD_LOCAL         R2, 148   # 0x3132
        SZ_GLOBAL_ST_16  R14, R1, R2, 0, 0   # 0x3136
        LD_LOCAL         R4, 96   # 0x313a
        LD_LOCAL         R2, 140   # 0x313e
L3142:  CHWIDTH_MULTI    4101, 0   # 0x3142
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x3146
        LD_LOCAL         R5, 116   # 0x314a
        MOVI             R12, 65535   # 0x314e
        BRA_PRED         4, L3180   # 0x3152
        LD_GLOBAL_IDX    R1, R6, R5, 0, 0   # 0x3156
        LD_GLOBAL_IDX    R0, R6, R5, 0, 4   # 0x315a
        SHLI             R0, R0, 16   # 0x315e
        SHRI             R2, R1, 16   # 0x3162
        C_OR             R0, R2   # 0x3166
        AND              R2, R1, R12, R0   # 0x3168
        LD_LOCAL         R1, 100   # 0x316c
        ADDI             R1, R1, -1   # 0x3170
        ST_LOCAL         R1, 100   # 0x3174
        C_MOV            R1, R9   # 0x3178
        C_MOV            R3, R13   # 0x317a
        C_MOV            R4, R6   # 0x317c
        C_BRA            L31a6   # 0x317e
L3180:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x3180
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x3184
        SHLI             R1, R1, 16   # 0x3188
        SHRI             R2, R0, 16   # 0x318c
        C_OR             R1, R2   # 0x3190
        AND              R3, R0, R12, R0   # 0x3192
        ADDI             R4, R4, -1   # 0x3196
        ST_LOCAL         R4, 96   # 0x319a
        C_MOV            R0, R6   # 0x319e
        C_MOV            R2, R5   # 0x31a0
L31a2:  C_MOV            R4, R9   # 0x31a2
        C_MOV            R5, R13   # 0x31a4
L31a6:  C_CHWIDTH        R14, 0   # 0x31a6
        SHLI             R6, R10, 16   # 0x31a8
        AND              R7, R6, R11, R0   # 0x31ac
        ADD              R14, R6, R11, R0   # 0x31b0
        C_OR             R6, R11   # 0x31b4
        C_ANDN           R6, R14   # 0x31b6
        C_OR             R6, R7   # 0x31b8
        SHRI             R6, R6, 31   # 0x31ba
        SHRI             R7, R10, 16   # 0x31be
        C_ADD            R6, R7   # 0x31c2
        C_OR             R6, R14   # 0x31c4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x31c6
        BRA_PRED         4, L31d8   # 0x31ca
        ST_LOCAL         R4, 164   # 0x31ce
        ST_LOCAL         R5, 160   # 0x31d2
        C_BRA            L31fe   # 0x31d6
L31d8:  SHLI             R6, R4, 16   # 0x31d8
        ADD              R7, R6, R5, R0   # 0x31dc
        ST_GLOBAL_IDX    R7, R10, R11, 0, 0   # 0x31e0
        OR               R14, R6, R5, R0   # 0x31e4
        ANDN             R7, R14, R7, R0   # 0x31e8
        C_AND            R6, R5   # 0x31ec
        C_OR             R6, R7   # 0x31ee
        SHRI             R6, R6, 31   # 0x31f0
        SHRI             R7, R4, 16   # 0x31f4
        C_ADD            R6, R7   # 0x31f8
        ST_GLOBAL_IDX    R6, R10, R11, 0, 4   # 0x31fa
L31fe:  C_MOV            R9, R1   # 0x31fe
        C_MOV            R13, R3   # 0x3200
        C_MOV            R6, R0   # 0x3202
        C_MOV            R7, R2   # 0x3204
        C_MOV            R10, R4   # 0x3206
        C_MOV            R11, R5   # 0x3208
        LD_LOCAL         R4, 96   # 0x320a
        BRA              L2d1a   # 0x320e
L3212:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x3212
        LD_LOCAL         R5, 172   # 0x3216
        BRA_PRED         4, L2ca6   # 0x321a
        C_CHWIDTH        R8, 0   # 0x321e
        MOVI             R0, 0   # 0x3220
        ST_GLOBAL_IDX    R0, R10, R11, 0, 4   # 0x3224
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x3228
        LD_LOCAL         R0, 168   # 0x322c
        C_SHLI           R0, 1   # 0x3230
        ST_LOCAL         R0, 168   # 0x3232
        LD_LOCAL         R0, 176   # 0x3236
        SETP_NE_NPI      P0, R0, R0, 0   # 0x323a
        LD_LOCAL         R8, 164   # 0x323e
        C_MOV            R6, R8   # 0x3242
        LD_LOCAL         R9, 160   # 0x3244
        C_MOV            R7, R9   # 0x3248
        BRA_PRED         4, L3258   # 0x324a
        BRA              L2c8e   # 0x324e
L3252:  C_CHWIDTH        R8, 0   # 0x3252
        C_MOV            R8, R6   # 0x3254
        C_MOV            R9, R7   # 0x3256
L3258:  CHWIDTH_MULTI    18432, 0   # 0x3258
        LD_GLOBAL_IDX    R1, R8, R9, 0, 0   # 0x325c
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x3260
        SHLI             R0, R0, 16   # 0x3264
        SHRI             R2, R1, 16   # 0x3268
        OR               R3, R0, R2, R0   # 0x326c
        MOVI             R0, 65535   # 0x3270
        AND              R4, R1, R0, R0   # 0x3274
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x3278
        SHLI             R1, R1, 16   # 0x327c
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x3280
        SHRI             R5, R2, 16   # 0x3284
        C_OR             R5, R1   # 0x3288
        AND              R6, R2, R0, R0   # 0x328a
        LD_GLOBAL_IDX    R7, R5, R6, 0, 8   # 0x328e
        SZ_GLOBAL_LD_U16 R1, R5, R6, 0, 12   # 0x3292
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x3296
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x329a
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x329e
        ST_GLOBAL_IDX    R7, R3, R4, 0, 8   # 0x32a2
        AND              R7, R2, R0, R0   # 0x32a6
        ST_GLOBAL_IDX    R7, R5, R6, 0, 12   # 0x32aa
        ST_GLOBAL_IDX    R1, R5, R6, 0, 8   # 0x32ae
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x32b2
        SZ_GLOBAL_LD_U16 R14, R5, R6, 0, 4   # 0x32b6
        ST_GLOBAL_IDX    R14, R3, R4, 0, 4   # 0x32ba
        ST_GLOBAL_IDX    R7, R3, R4, 0, 0   # 0x32be
        LD_LOCAL         R10, 188   # 0x32c2
        C_MOV            R4, R10   # 0x32c6
        C_CHWIDTH        R4, 1   # 0x32c8
        C_MOV            R7, R10   # 0x32ca
        C_CHWIDTH        R7, 1   # 0x32cc
        C_MOV            R11, R10   # 0x32ce
        C_CHWIDTH        R11, 1   # 0x32d0
        CVT_SEXT         R3, R4, R0, R0   # 0x32d2
        CHWIDTH_MULTI    144, 0   # 0x32d6
        MOVI48           R4, 4294967295   # 0x32da
        SETP_LT_NP       P0, R0, R4, R3   # 0x32e0
        MOVI             R3, 0   # 0x32e4
        ST_GLOBAL_IDX    R3, R5, R6, 0, 4   # 0x32e8
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x32ec
        C_MOV            R13, R8   # 0x32f0
        ST_LOCAL         R9, 160   # 0x32f2
        BRA_PRED         4, L3344   # 0x32f6
L32fa:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x32fa
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x32fe
        SHLI             R4, R4, 16   # 0x3302
        SHRI             R7, R3, 16   # 0x3306
        C_OR             R4, R7   # 0x330a
        C_CHWIDTH        R7, 1   # 0x330c
        C_AND            R3, R0   # 0x330e
        SZ_GLOBAL_LD_U16 R7, R4, R3, 0, 2   # 0x3310
        C_CHWIDTH        R7, 0   # 0x3314
        SETP_EQ_NP       P0, R0, R7, R10   # 0x3316
        BRA_PRED         0, L3398   # 0x331a
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x331e
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3322
        SHRI             R7, R4, 16   # 0x3326
        SHLI             R14, R3, 16   # 0x332a
        OR               R8, R14, R7, R0   # 0x332e
        C_AND            R3, R0   # 0x3332
        C_OR             R3, R4   # 0x3334
        AND              R9, R4, R0, R0   # 0x3336
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x333a
        BRA_PRED         4, L32fa   # 0x333e
        C_BRA            L3390   # 0x3342
L3344:  LD_LOCAL         R10, 192   # 0x3344
L3348:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x3348
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x334c
        SHLI             R4, R4, 16   # 0x3350
        SHRI             R7, R3, 16   # 0x3354
        C_OR             R4, R7   # 0x3358
        C_CHWIDTH        R7, 1   # 0x335a
        C_AND            R3, R0   # 0x335c
        SZ_GLOBAL_LD_U8  R7, R4, R3, 0, 0   # 0x335e
        C_CHWIDTH        R7, 0   # 0x3362
        SETP_EQ_NP       P0, R0, R7, R10   # 0x3364
        BRA_PRED         0, L3398   # 0x3368
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x336c
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3370
        SHRI             R7, R4, 16   # 0x3374
        SHLI             R14, R3, 16   # 0x3378
        OR               R8, R14, R7, R0   # 0x337c
        C_AND            R3, R0   # 0x3380
        C_OR             R3, R4   # 0x3382
        AND              R9, R4, R0, R0   # 0x3384
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3388
        BRA_PRED         0, L3348   # 0x338c
L3390:  MOVI             R8, 0   # 0x3390
        MOVI             R9, 0   # 0x3394
L3398:  SHLI             R2, R2, 16   # 0x3398
        SHRI             R3, R1, 16   # 0x339c
        SHLI             R4, R8, 16   # 0x33a0
        AND              R7, R4, R9, R0   # 0x33a4
        ADD              R14, R4, R9, R0   # 0x33a8
        C_OR             R4, R9   # 0x33ac
        C_ANDN           R4, R14   # 0x33ae
        C_OR             R4, R7   # 0x33b0
        SHRI             R4, R4, 31   # 0x33b2
        SHRI             R7, R8, 16   # 0x33b6
        C_ADD            R4, R7   # 0x33ba
        C_OR             R4, R14   # 0x33bc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x33be
        BRA_PRED         0, L33e8   # 0x33c2
        C_MOV            R7, R13   # 0x33c6
        LD_LOCAL         R14, 160   # 0x33c8
        LD_GLOBAL_IDX    R4, R7, R14, 0, 0   # 0x33cc
        LD_GLOBAL_IDX    R7, R7, R14, 0, 4   # 0x33d0
        SHLI             R7, R7, 16   # 0x33d4
        SHRI             R14, R4, 16   # 0x33d8
        OR               R8, R7, R14, R0   # 0x33dc
        MOVI             R7, 65535   # 0x33e0
        AND              R9, R4, R7, R0   # 0x33e4
L33e8:  C_CHWIDTH        R11, 0   # 0x33e8
        OR               R10, R2, R3, R0   # 0x33ea
        AND              R11, R1, R0, R0   # 0x33ee
        SHLI             R0, R8, 16   # 0x33f2
        AND              R1, R0, R9, R0   # 0x33f6
        ADD              R2, R0, R9, R0   # 0x33fa
        C_OR             R0, R9   # 0x33fe
        C_ANDN           R0, R2   # 0x3400
        C_OR             R0, R1   # 0x3402
        SHRI             R0, R0, 31   # 0x3404
        SHRI             R1, R8, 16   # 0x3408
        C_ADD            R0, R1   # 0x340c
        C_OR             R0, R2   # 0x340e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3410
        BRA_PRED         0, L3480   # 0x3414
        C_CHWIDTH        R4, 1   # 0x3418
        C_MOV            R1, R13   # 0x341a
        LD_LOCAL         R2, 160   # 0x341c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x3420
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x3424
        SHLI             R1, R1, 16   # 0x3428
        SHRI             R2, R0, 16   # 0x342c
        C_OR             R1, R2   # 0x3430
        MOVI             R12, 65535   # 0x3432
        C_AND            R0, R12   # 0x3436
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x3438
        LD_LOCAL         R2, 180   # 0x343c
L3440:  CHWIDTH_MULTI    20, 0   # 0x3440
        C_MOV            R1, R4   # 0x3444
        CALL             R14, 127668   # 0x3446
        MOVI             R15, 2   # 0x344a
        LD_GLOBAL        R15, R15, 24   # 0x344e
        SRD              R3, 3   # 0x3452
        C_ADD            R15, R3   # 0x3454
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x3456
        LD_GLOBAL_IDX    R2, R8, R9, 0, 0   # 0x345a
        SHRI             R3, R2, 16   # 0x345e
        SHLI             R7, R0, 16   # 0x3462
        OR               R8, R7, R3, R0   # 0x3466
        C_AND            R0, R12   # 0x346a
        C_OR             R0, R2   # 0x346c
        AND              R9, R2, R12, R0   # 0x346e
        C_MOV            R2, R1   # 0x3472
        C_CHWIDTH        R2, 1   # 0x3474
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3476
        BRA_PRED         0, L3440   # 0x347a
        C_BRA            L3484   # 0x347e
L3480:  LD_LOCAL         R2, 180   # 0x3480
L3484:  C_CHWIDTH        R2, 0   # 0x3484
        ST_LOCAL         R2, 180   # 0x3486
        LD_LOCAL         R7, 160   # 0x348a
        LD_GLOBAL_IDX    R1, R13, R7, 0, 0   # 0x348e
        LD_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x3492
        SHLI             R0, R0, 16   # 0x3496
        SHRI             R2, R1, 16   # 0x349a
        C_OR             R2, R0   # 0x349e
        MOVI             R0, 65535   # 0x34a0
        C_AND            R1, R0   # 0x34a4
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x34a6
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x34aa
        ST_GLOBAL_IDX    R4, R5, R6, 0, 12   # 0x34ae
        ST_GLOBAL_IDX    R3, R5, R6, 0, 8   # 0x34b2
        SHRI             R3, R10, 16   # 0x34b6
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x34ba
        SHLI             R3, R10, 16   # 0x34be
        C_OR             R3, R11   # 0x34c2
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x34c4
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x34c8
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x34cc
        ST_GLOBAL_IDX    R4, R5, R6, 0, 4   # 0x34d0
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x34d4
        SHRI             R3, R5, 16   # 0x34d8
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x34dc
        SHLI             R3, R5, 16   # 0x34e0
        C_OR             R3, R6   # 0x34e4
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x34e6
        C_MOV            R1, R13   # 0x34ea
        C_MOV            R13, R7   # 0x34ec
        MOVI             R9, 1   # 0x34ee
L34f2:  MOVI             R5, 0   # 0x34f2
        MOVI             R2, 0   # 0x34f6
        MOVI             R4, 0   # 0x34fa
        MOVI             R3, 0   # 0x34fe
        ST_LOCAL         R3, 96   # 0x3502
        ST_LOCAL         R3, 100   # 0x3506
        ST_LOCAL         R9, 112   # 0x350a
L350e:  ST_LOCAL         R5, 104   # 0x350e
        SETP_LT_NPI      P0, R0, R9, 1   # 0x3512
        BRA_PRED         0, L3552   # 0x3516
        MOVI             R5, 0   # 0x351a
        C_MOV            R6, R1   # 0x351e
        C_MOV            R7, R13   # 0x3520
L3522:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x3522
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x3526
        AND              R6, R14, R0, R0   # 0x352a
        C_OR             R6, R7   # 0x352e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x3530
        BRA_PRED         4, L355c   # 0x3534
        SHRI             R6, R7, 16   # 0x3538
        SHLI             R14, R14, 16   # 0x353c
        C_OR             R6, R14   # 0x3540
        C_AND            R7, R0   # 0x3542
        C_ADDI           R5, 1   # 0x3544
        SETP_EQ_NP       P0, R0, R9, R5   # 0x3546
        BRA_PRED         4, L3522   # 0x354a
        C_MOV            R8, R9   # 0x354e
        C_BRA            L3568   # 0x3550
L3552:  MOVI             R8, 0   # 0x3552
        C_MOV            R6, R1   # 0x3556
        C_MOV            R7, R13   # 0x3558
        C_BRA            L3568   # 0x355a
L355c:  MOVI             R6, 0   # 0x355c
        ADDI             R8, R5, 1   # 0x3560
        MOVI             R7, 0   # 0x3564
L3568:  LD_LOCAL         R5, 104   # 0x3568
        C_ADDI           R5, 1   # 0x356c
        ST_LOCAL         R5, 108   # 0x356e
        C_MOV            R5, R1   # 0x3572
        C_MOV            R14, R13   # 0x3574
        C_MOV            R1, R6   # 0x3576
        C_MOV            R13, R7   # 0x3578
L357a:  SETP_LT_NP       P0, R0, R3, R8   # 0x357a
        BRA_PRED         0, L35b0   # 0x357e
        SHLI             R6, R1, 16   # 0x3582
        AND              R7, R6, R13, R0   # 0x3586
        ADD              R10, R6, R13, R0   # 0x358a
        C_OR             R6, R13   # 0x358e
        C_ANDN           R6, R10   # 0x3590
        C_OR             R6, R7   # 0x3592
        SHRI             R6, R6, 31   # 0x3594
        SHRI             R7, R1, 16   # 0x3598
        C_ADD            R6, R7   # 0x359c
        C_OR             R6, R10   # 0x359e
        SETP_LT_NPI      P0, R0, R9, 1   # 0x35a0
        BRA_PRED         0, L3742   # 0x35a4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x35a8
        BRA_PRED         0, L3742   # 0x35ac
L35b0:  SETP_NE_NPI      P0, R0, R8, 0   # 0x35b0
        BRA_PRED         4, L3666   # 0x35b4
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x35b8
        BRA_PRED         0, L3690   # 0x35bc
        SHLI             R6, R1, 16   # 0x35c0
        AND              R7, R6, R13, R0   # 0x35c4
        ADD              R10, R6, R13, R0   # 0x35c8
        C_OR             R6, R13   # 0x35cc
        C_ANDN           R6, R10   # 0x35ce
        C_OR             R6, R7   # 0x35d0
        SHRI             R6, R6, 31   # 0x35d2
        SHRI             R7, R1, 16   # 0x35d6
        C_ADD            R6, R7   # 0x35da
        C_OR             R6, R10   # 0x35dc
        SETP_NE_NPI      P0, R0, R6, 0   # 0x35de
        BRA_PRED         4, L3690   # 0x35e2
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x35e6
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x35ea
        SHLI             R7, R7, 16   # 0x35ee
        SHRI             R10, R6, 16   # 0x35f2
        C_OR             R7, R10   # 0x35f6
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x35f8
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x35fc
        C_AND            R6, R0   # 0x3600
        C_MOV            R3, R13   # 0x3602
        C_CHWIDTH        R13, 1   # 0x3604
        SZ_GLOBAL_LD_U8  R13, R7, R6, 0, 1   # 0x3606
        SZ_GLOBAL_ST_8   R13, R7, R6, 0, 0   # 0x360a
        SHLI             R11, R11, 16   # 0x360e
        SHRI             R12, R10, 16   # 0x3612
        C_OR             R11, R12   # 0x3616
        C_AND            R10, R0   # 0x3618
        SZ_GLOBAL_LD_U8  R13, R11, R10, 0, 1   # 0x361a
        SZ_GLOBAL_ST_8   R13, R11, R10, 0, 0   # 0x361e
        SZ_GLOBAL_LD_U16 R13, R7, R6, 0, 2   # 0x3622
        C_CHWIDTH        R7, 1   # 0x3626
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x3628
        CVT_SEXT         R6, R7, R0, R0   # 0x362c
        C_CHWIDTH        R7, 0   # 0x3630
        CVT_SEXT         R7, R13, R0, R0   # 0x3632
        SETP_LT_NP       P0, R0, R6, R7   # 0x3636
        BRA_PRED         4, L36b4   # 0x363a
        C_CHWIDTH        R13, 0   # 0x363e
        LD_GLOBAL_IDX    R6, R1, R3, 0, 0   # 0x3640
        LD_GLOBAL_IDX    R7, R1, R3, 0, 4   # 0x3644
        SHLI             R7, R7, 16   # 0x3648
        SHRI             R10, R6, 16   # 0x364c
        OR               R12, R7, R10, R0   # 0x3650
        AND              R13, R6, R0, R0   # 0x3654
        ADDI             R9, R9, -1   # 0x3658
        C_MOV            R11, R5   # 0x365c
        C_MOV            R10, R14   # 0x365e
        C_MOV            R6, R1   # 0x3660
        C_MOV            R7, R3   # 0x3662
        C_BRA            L36da   # 0x3664
L3666:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x3666
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x366a
        SHLI             R7, R7, 16   # 0x366e
        SHRI             R8, R6, 16   # 0x3672
        OR               R12, R7, R8, R0   # 0x3676
        C_MOV            R7, R13   # 0x367a
        AND              R13, R6, R0, R0   # 0x367c
        MOVI             R8, 0   # 0x3680
        ADDI             R9, R9, -1   # 0x3684
        C_MOV            R11, R5   # 0x3688
        C_MOV            R10, R14   # 0x368a
        C_MOV            R6, R1   # 0x368c
        C_BRA            L36de   # 0x368e
L3690:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x3690
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x3694
        SHLI             R7, R7, 16   # 0x3698
        SHRI             R10, R6, 16   # 0x369c
        OR               R11, R7, R10, R0   # 0x36a0
        AND              R10, R6, R0, R0   # 0x36a4
        ADDI             R8, R8, -1   # 0x36a8
        C_MOV            R12, R1   # 0x36ac
        C_MOV            R6, R5   # 0x36ae
        C_MOV            R7, R14   # 0x36b0
        C_BRA            L36de   # 0x36b2
L36b4:  C_CHWIDTH        R13, 0   # 0x36b4
        LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x36b6
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x36ba
        SHLI             R7, R7, 16   # 0x36be
        SHRI             R10, R6, 16   # 0x36c2
        OR               R11, R7, R10, R0   # 0x36c6
        AND              R10, R6, R0, R0   # 0x36ca
        ADDI             R8, R8, -1   # 0x36ce
        C_MOV            R12, R1   # 0x36d2
        C_MOV            R13, R3   # 0x36d4
        C_MOV            R6, R5   # 0x36d6
        C_MOV            R7, R14   # 0x36d8
L36da:  MOVI             R3, 0   # 0x36da
L36de:  SHLI             R5, R2, 16   # 0x36de
        AND              R14, R5, R4, R0   # 0x36e2
        ADD              R1, R5, R4, R0   # 0x36e6
        C_OR             R5, R4   # 0x36ea
        C_ANDN           R5, R1   # 0x36ec
        C_OR             R5, R14   # 0x36ee
        SHRI             R5, R5, 31   # 0x36f0
        SHRI             R14, R2, 16   # 0x36f4
        C_ADD            R5, R14   # 0x36f8
        C_OR             R1, R5   # 0x36fa
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x36fc
        BRA_PRED         4, L370e   # 0x3700
        ST_LOCAL         R6, 96   # 0x3704
        ST_LOCAL         R7, 100   # 0x3708
        C_BRA            L3734   # 0x370c
L370e:  SHLI             R1, R6, 16   # 0x370e
        ADD              R5, R1, R7, R0   # 0x3712
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x3716
        OR               R14, R1, R7, R0   # 0x371a
        ANDN             R5, R14, R5, R0   # 0x371e
        C_AND            R1, R7   # 0x3722
        C_OR             R1, R5   # 0x3724
        SHRI             R1, R1, 31   # 0x3726
        SHRI             R5, R6, 16   # 0x372a
        C_ADD            R1, R5   # 0x372e
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x3730
L3734:  C_MOV            R5, R11   # 0x3734
        C_MOV            R14, R10   # 0x3736
        C_MOV            R1, R12   # 0x3738
        C_MOV            R2, R6   # 0x373a
        C_MOV            R4, R7   # 0x373c
        BRA              L357a   # 0x373e
L3742:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x3742
        LD_LOCAL         R9, 112   # 0x3746
        LD_LOCAL         R5, 108   # 0x374a
        BRA_PRED         4, L350e   # 0x374e
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x3752
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x3756
        C_SHLI           R9, 1   # 0x375a
        LD_LOCAL         R1, 104   # 0x375c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3760
        LD_LOCAL         R3, 96   # 0x3764
        C_MOV            R1, R3   # 0x3768
        LD_LOCAL         R4, 100   # 0x376a
        C_MOV            R13, R4   # 0x376e
        BRA_PRED         0, L34f2   # 0x3770
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x3774
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x3778
        MOVI             R5, 65535   # 0x377c
        AND              R2, R1, R5, R0   # 0x3780
        C_OR             R2, R0   # 0x3784
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3786
        BRA_PRED         0, L37fa   # 0x378a
        SHRI             R2, R0, 16   # 0x378e
        SHLI             R1, R1, 16   # 0x3792
        OR               R6, R1, R2, R0   # 0x3796
        AND              R8, R0, R5, R0   # 0x379a
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x379e
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x37a2
        C_CHWIDTH        R4, 1   # 0x37a6
        SHLI             R1, R1, 16   # 0x37a8
        SHRI             R2, R0, 16   # 0x37ac
        C_OR             R1, R2   # 0x37b0
        C_AND            R0, R5   # 0x37b2
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x37b4
        LD_LOCAL         R2, 180   # 0x37b8
L37bc:  CHWIDTH_MULTI    20, 0   # 0x37bc
        C_MOV            R1, R4   # 0x37c0
        CALL             R14, 127222   # 0x37c2
        MOVI             R15, 2   # 0x37c6
        LD_GLOBAL        R15, R15, 24   # 0x37ca
        SRD              R3, 3   # 0x37ce
        C_ADD            R15, R3   # 0x37d0
        LD_GLOBAL_IDX    R0, R6, R8, 0, 4   # 0x37d2
        LD_GLOBAL_IDX    R2, R6, R8, 0, 0   # 0x37d6
        SHRI             R3, R2, 16   # 0x37da
        SHLI             R6, R0, 16   # 0x37de
        C_OR             R6, R3   # 0x37e2
        C_AND            R0, R5   # 0x37e4
        C_OR             R0, R2   # 0x37e6
        AND              R8, R2, R5, R0   # 0x37e8
        C_MOV            R2, R1   # 0x37ec
        C_CHWIDTH        R2, 1   # 0x37ee
        SETP_NE_NPI      P0, R0, R0, 0   # 0x37f0
        BRA_PRED         0, L37bc   # 0x37f4
        C_BRA            L37fe   # 0x37f8
L37fa:  LD_LOCAL         R2, 180   # 0x37fa
L37fe:  C_CHWIDTH        R2, 0   # 0x37fe
        LD_LOCAL         R14, 184   # 0x3800
        C_MOV            R1, R2   # 0x3804
        LD_LOCAL         R13, 216   # 0x3806
        LD_LOCAL         R12, 212   # 0x380a
        LD_LOCAL         R11, 208   # 0x380e
        LD_LOCAL         R10, 204   # 0x3812
        LD_LOCAL         R9, 200   # 0x3816
        LD_LOCAL         R8, 196   # 0x381a
        C_RET            224   # 0x381e
        MOVI             R15, 2   # 0x3820
        LD_GLOBAL        R15, R15, 24   # 0x3824
        SRD              R14, 3   # 0x3828
        C_ADD            R15, R14   # 0x382a
        MOVI             R0, 2   # 0x382c
        LD_GLOBAL        R1, R0, 44   # 0x3830
        ST_LOCAL         R1, 228   # 0x3834
        LD_GLOBAL        R1, R0, 40   # 0x3838
        ST_LOCAL         R1, 224   # 0x383c
        LD_GLOBAL        R1, R0, 48   # 0x3840
        LD_GLOBAL        R8, R0, 32   # 0x3844
        LD_GLOBAL        R0, R0, 36   # 0x3848
        MOVI             R2, 102   # 0x384c
        C_CHWIDTH        R2, 1   # 0x3850
        MOVI             R3, 36   # 0x3852
        C_ADDI           R3, 4   # 0x3856
        MOVI             R10, 36   # 0x3858
        SZ_GLOBAL_ST_16  R2, R15, R3, 0, 0   # 0x385c
        C_CHWIDTH        R2, 0   # 0x3860
        MOVI             R2, 2000   # 0x3862
        SRD              R11, 0   # 0x3866
        MADLO            R3, R11, R2, R0   # 0x3868
        ADDI             R2, R3, 1332   # 0x386c
        SHLI             R0, R8, 16   # 0x3870
        ADD              R4, R0, R2, R0   # 0x3874
        OR               R5, R0, R2, R0   # 0x3878
        C_ANDN           R5, R4   # 0x387c
        C_AND            R2, R0   # 0x387e
        OR               R9, R2, R5, R0   # 0x3880
        ADD              R5, R0, R3, R0   # 0x3884
        OR               R6, R0, R3, R0   # 0x3888
        C_ANDN           R6, R5   # 0x388c
        AND              R7, R0, R3, R0   # 0x388e
        C_OR             R6, R7   # 0x3892
        ADDI             R7, R10, 2   # 0x3894
        MOVI             R2, 0   # 0x3898
        C_MOV            R14, R2   # 0x389c
        ST_LOCAL         R14, 232   # 0x389e
        C_MOV            R2, R14   # 0x38a2
        C_CHWIDTH        R2, 1   # 0x38a4
        SZ_GLOBAL_ST_16  R2, R15, R7, 0, 0   # 0x38a6
        C_CHWIDTH        R2, 0   # 0x38aa
        MOVI             R7, 7   # 0x38ac
        ST_GLOBAL        R7, R15, 84   # 0x38b0
        ST_GLOBAL        R1, R15, 80   # 0x38b4
        ST_GLOBAL        R5, R15, 52   # 0x38b8
        ST_GLOBAL        R5, R15, 44   # 0x38bc
        ST_GLOBAL        R4, R15, 68   # 0x38c0
        ADDI             R2, R3, 666   # 0x38c4
        ADD              R1, R0, R2, R0   # 0x38c8
        OR               R4, R0, R2, R0   # 0x38cc
        C_MOV            R7, R2   # 0x38d0
        ST_LOCAL         R7, 236   # 0x38d2
        C_ANDN           R4, R1   # 0x38d6
        ST_GLOBAL        R1, R15, 60   # 0x38d8
        SHRI             R1, R6, 31   # 0x38dc
        C_MOV            R2, R8   # 0x38e0
        ST_LOCAL         R2, 240   # 0x38e2
        SHRI             R5, R2, 16   # 0x38e6
        C_ADD            R1, R5   # 0x38ea
        ST_GLOBAL        R1, R15, 56   # 0x38ec
        ST_GLOBAL        R1, R15, 48   # 0x38f0
        SHRI             R1, R9, 31   # 0x38f4
        C_ADD            R1, R5   # 0x38f8
        ST_GLOBAL        R1, R15, 72   # 0x38fa
        C_AND            R0, R7   # 0x38fe
        C_OR             R0, R4   # 0x3900
        SHRI             R0, R0, 31   # 0x3902
        C_ADD            R0, R5   # 0x3906
        ST_GLOBAL        R0, R15, 64   # 0x3908
        C_MOV            R4, R11   # 0x390c
        ST_LOCAL         R4, 220   # 0x390e
        SZ_GLOBAL_ST_16  R4, R15, R10, 0, 0   # 0x3912
        MOVI             R0, 666   # 0x3916
        ST_GLOBAL        R0, R15, 76   # 0x391a
        MOVI             R1, 666   # 0x391e
        CALL             R14, 123757   # 0x3922
        MOVI             R15, 2   # 0x3926
        LD_GLOBAL        R15, R15, 24   # 0x392a
        SRD              R3, 3   # 0x392e
        C_ADD            R15, R3   # 0x3930
        SHLI             R0, R1, 16   # 0x3932
        ADD              R3, R0, R2, R0   # 0x3936
        OR               R4, R0, R2, R0   # 0x393a
        C_ANDN           R4, R3   # 0x393e
        ST_GLOBAL        R3, R15, 92   # 0x3940
        C_AND            R0, R2   # 0x3944
        C_OR             R0, R4   # 0x3946
        SHRI             R0, R0, 31   # 0x3948
        SHRI             R1, R1, 16   # 0x394c
        C_ADD            R0, R1   # 0x3950
        ST_GLOBAL        R0, R15, 96   # 0x3952
        LD_LOCAL         R0, 220   # 0x3956
        SHLI             R0, R0, 16   # 0x395a
        SRAI             R4, R0, 16   # 0x395e
        MOVI             R0, 36   # 0x3962
        ADDI             R6, R0, 64   # 0x3966
        MOVI             R1, 666   # 0x396a
        LD_LOCAL         R2, 240   # 0x396e
        LD_LOCAL         R3, 236   # 0x3972
        C_MOV            R5, R15   # 0x3976
        CALL             R14, 124841   # 0x3978
        MOVI             R15, 2   # 0x397c
        LD_GLOBAL        R15, R15, 24   # 0x3980
        SRD              R3, 3   # 0x3984
        C_ADD            R15, R3   # 0x3986
        MOVI             R0, 36   # 0x3988
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x398c
        MOVI             R0, 65535   # 0x3990
        LD_GLOBAL        R1, R15, 68   # 0x3994
        AND              R4, R1, R0, R0   # 0x3998
        SHRI             R0, R1, 16   # 0x399c
        LD_GLOBAL        R1, R15, 72   # 0x39a0
        SHLI             R1, R1, 16   # 0x39a4
        OR               R3, R1, R0, R0   # 0x39a8
        LD_GLOBAL        R1, R15, 76   # 0x39ac
        CALL             R14, 125160   # 0x39b0
        MOVI             R15, 2   # 0x39b4
        LD_GLOBAL        R15, R15, 24   # 0x39b8
        SRD              R3, 3   # 0x39bc
        C_ADD            R15, R3   # 0x39be
        LD_LOCAL         R11, 232   # 0x39c0
        MOVI             R0, 0   # 0x39c4
        ST_GLOBAL        R0, R15, 136   # 0x39c8
        ST_GLOBAL        R0, R15, 132   # 0x39cc
        LD_GLOBAL        R0, R15, 80   # 0x39d0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x39d4
        C_MOV            R12, R11   # 0x39d8
        C_CHWIDTH        R12, 1   # 0x39da
        C_MOV            R13, R11   # 0x39dc
        C_CHWIDTH        R13, 1   # 0x39de
        C_MOV            R14, R11   # 0x39e0
        CHWIDTH_MULTI    18432, 1   # 0x39e2
        BRA_PRED         0, L3b20   # 0x39e6
        CHWIDTH_MULTI    30720, 0   # 0x39ea
        MOVI             R8, 1   # 0x39ee
        C_MOV            R1, R15   # 0x39f2
        MOVI             R2, 36   # 0x39f4
        MOVI             R3, 1   # 0x39f8
        CALL             R14, 128844   # 0x39fc
        MOVI             R15, 2   # 0x3a00
        LD_GLOBAL        R15, R15, 24   # 0x3a04
        SRD              R3, 3   # 0x3a08
        C_ADD            R15, R3   # 0x3a0a
        MOVI             R10, 36   # 0x3a0c
        ADDI             R9, R10, 96   # 0x3a10
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a14
        CALL             R14, 128521   # 0x3a18
        MOVI             R15, 2   # 0x3a1c
        LD_GLOBAL        R15, R15, 24   # 0x3a20
        SRD              R3, 3   # 0x3a24
        C_ADD            R15, R3   # 0x3a26
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3a28
        C_MOV            R1, R15   # 0x3a2c
        MOVI             R2, 36   # 0x3a2e
        MOVI             R3, 65535   # 0x3a32
        CALL             R14, 128815   # 0x3a36
        MOVI             R15, 2   # 0x3a3a
        LD_GLOBAL        R15, R15, 24   # 0x3a3e
        SRD              R3, 3   # 0x3a42
        C_ADD            R15, R3   # 0x3a44
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a46
        CALL             R14, 128496   # 0x3a4a
        MOVI             R15, 2   # 0x3a4e
        LD_GLOBAL        R15, R15, 24   # 0x3a52
        SRD              R3, 3   # 0x3a56
        C_ADD            R15, R3   # 0x3a58
        ADDI             R0, R10, 98   # 0x3a5a
        C_MOV            R13, R1   # 0x3a5e
        C_CHWIDTH        R13, 1   # 0x3a60
        SZ_GLOBAL_ST_16  R13, R15, R0, 0, 0   # 0x3a62
        SZ_GLOBAL_ST_16  R13, R15, R9, 0, 0   # 0x3a66
        C_CHWIDTH        R13, 0   # 0x3a6a
        LD_GLOBAL        R0, R15, 80   # 0x3a6c
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x3a70
        C_MOV            R14, R13   # 0x3a74
        BRA_PRED         0, L3b08   # 0x3a76
        MOVI             R0, 36   # 0x3a7a
        ADDI             R9, R0, 96   # 0x3a7e
L3a82:  C_CHWIDTH        R14, 0   # 0x3a82
        C_MOV            R1, R15   # 0x3a84
        MOVI             R2, 36   # 0x3a86
        MOVI             R3, 1   # 0x3a8a
        CALL             R14, 128771   # 0x3a8e
        MOVI             R15, 2   # 0x3a92
        LD_GLOBAL        R15, R15, 24   # 0x3a96
        SRD              R3, 3   # 0x3a9a
        C_ADD            R15, R3   # 0x3a9c
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a9e
        CALL             R14, 128452   # 0x3aa2
        MOVI             R15, 2   # 0x3aa6
        LD_GLOBAL        R15, R15, 24   # 0x3aaa
        SRD              R3, 3   # 0x3aae
        C_ADD            R15, R3   # 0x3ab0
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3ab2
        C_MOV            R1, R15   # 0x3ab6
        MOVI             R2, 36   # 0x3ab8
        MOVI             R3, 65535   # 0x3abc
        CALL             R14, 128746   # 0x3ac0
        MOVI             R15, 2   # 0x3ac4
        LD_GLOBAL        R15, R15, 24   # 0x3ac8
        SRD              R3, 3   # 0x3acc
        C_ADD            R15, R3   # 0x3ace
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3ad0
        CALL             R14, 128427   # 0x3ad4
        MOVI             R15, 2   # 0x3ad8
        LD_GLOBAL        R15, R15, 24   # 0x3adc
        SRD              R3, 3   # 0x3ae0
        C_ADD            R15, R3   # 0x3ae2
        C_MOV            R14, R1   # 0x3ae4
        C_CHWIDTH        R14, 1   # 0x3ae6
        SZ_GLOBAL_ST_16  R14, R15, R9, 0, 0   # 0x3ae8
        C_ADDI           R8, 1   # 0x3aec
        LD_GLOBAL        R0, R15, 80   # 0x3aee
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x3af2
        BRA_PRED         0, L3a82   # 0x3af6
        C_CHWIDTH        R13, 1   # 0x3afa
        MOVI             R0, 36   # 0x3afc
        ADDI             R0, R0, 98   # 0x3b00
        SZ_GLOBAL_LD_U16 R13, R15, R0, 0, 0   # 0x3b04
L3b08:  CHWIDTH_MULTI    30720, 1   # 0x3b08
        MOVI             R0, 36   # 0x3b0c
        ADDI             R1, R0, 102   # 0x3b10
        SZ_GLOBAL_LD_U16 R11, R15, R1, 0, 0   # 0x3b14
        ADDI             R0, R0, 100   # 0x3b18
        SZ_GLOBAL_LD_U16 R12, R15, R0, 0, 0   # 0x3b1c
L3b20:  LD_LOCAL         R1, 220   # 0x3b20
        C_SHLI           R1, 3   # 0x3b24
        LD_LOCAL         R0, 228   # 0x3b26
        C_ADD            R0, R1   # 0x3b2a
        LD_LOCAL         R2, 224   # 0x3b2c
        SZ_GLOBAL_ST_16  R14, R2, R0, 0, 0   # 0x3b30
        ADDI             R1, R0, 2   # 0x3b34
        SZ_GLOBAL_ST_16  R13, R2, R1, 0, 0   # 0x3b38
        ADDI             R1, R0, 4   # 0x3b3c
        SZ_GLOBAL_ST_16  R12, R2, R1, 0, 0   # 0x3b40
        C_ADDI           R0, 6   # 0x3b44
        SZ_GLOBAL_ST_16  R11, R2, R0, 0, 0   # 0x3b46
        C_EXIT           0   # 0x3b4a

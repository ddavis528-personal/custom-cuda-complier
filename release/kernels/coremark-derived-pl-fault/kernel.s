# coremark-derived-pl-fault: test/coremark-derived -DCCV_SEED_PER_LANE, compiled with
# -ccv-test-i16-legal so that it FAULTS (O-81's negative kernel); ccv-as
# source, reassembled byte for byte by tools/ccv-dis.py --check. Load at
# ccv-sim's -code-base (0x1000); the kernel's entry is 0x3824.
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
        BRA_PRED         0, L155e   # 0x14dc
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
        BRA_PRED         2, L1554   # 0x1548
        PAND             P0, 1, 0   # 0x154c
        C_MOV            R4, R3   # 0x154e
        BRA_PRED         4, L1556   # 0x1550
L1554:  C_BRA            L14f2   # 0x1554
L1556:  C_CHWIDTH        R8, 1   # 0x1556
        SZ_GLOBAL_LD_U8  R8, R0, R13, 0, 0   # 0x1558
        C_CHWIDTH        R8, 0   # 0x155c
L155e:  C_CHWIDTH        R6, 0   # 0x155e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x1560
        BRA_PRED         0, L17b4   # 0x1564
        MOVI             R1, 0   # 0x1568
        MOVI             R2, 255   # 0x156c
        C_MOV            R4, R2   # 0x1570
        MOVI             R12, 3   # 0x1572
        MOVI             R3, 223   # 0x1576
        C_MOV            R6, R3   # 0x157a
        ST_LOCAL         R6, 40   # 0x157c
        C_MOV            R3, R13   # 0x1580
L1582:  C_CHWIDTH        R6, 1   # 0x1582
        AND              R6, R8, R4, R0   # 0x1584
        C_CHWIDTH        R6, 0   # 0x1588
        SETP_NE_NPI      P0, R0, R6, 44   # 0x158a
        ADDI             R5, R3, 1   # 0x158e
        BRA_PRED         4, L1792   # 0x1592
        SETP_LT_NP       P0, R0, R12, R1   # 0x1596
        BRA_PRED         4, L15d6   # 0x159a
        MOVI             R2, 5   # 0x159e
        SETP_LT_NP       P0, R0, R2, R1   # 0x15a2
        BRA_PRED         0, L1606   # 0x15a6
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x15aa
        BRA_PRED         0, L1688   # 0x15ae
        SETP_EQ_NPI      P0, R0, R1, 5   # 0x15b2
        BRA_PRED         4, L177e   # 0x15b6
        C_CHWIDTH        R1, 1   # 0x15ba
        LD_LOCAL         R6, 40   # 0x15bc
        AND              R1, R8, R6, R0   # 0x15c0
        C_CHWIDTH        R1, 0   # 0x15c4
        SETP_NE_NPI      P0, R0, R1, 69   # 0x15c6
        BRA_PRED         0, L1718   # 0x15ca
        MOVI             R1, 3   # 0x15ce
        BRA              L173a   # 0x15d2
L15d6:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x15d6
        BRA_PRED         0, L1646   # 0x15da
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x15de
        BRA_PRED         0, L16bc   # 0x15e2
        SETP_EQ_NPI      P0, R0, R1, 3   # 0x15e6
        BRA_PRED         4, L177e   # 0x15ea
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x15ee
        BRA_PRED         0, L15fe   # 0x15f2
        SETP_NE_NPI      P0, R0, R6, 43   # 0x15f6
        BRA_PRED         0, L1756   # 0x15fa
L15fe:  MOVI             R1, 6   # 0x15fe
        BRA              L175a   # 0x1602
L1606:  SETP_EQ_NPI      P0, R0, R1, 6   # 0x1606
        BRA_PRED         0, L1696   # 0x160a
        SETP_EQ_NPI      P0, R0, R1, 7   # 0x160e
        BRA_PRED         4, L177e   # 0x1612
        CHWIDTH_MULTI    66, 1   # 0x1616
        ADDI             R6, R8, -58   # 0x161a
        AND              R1, R6, R4, R0   # 0x161e
        C_CHWIDTH        R1, 0   # 0x1622
        MOVI             R2, 245   # 0x1624
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1628
        MOVI             R1, 7   # 0x162c
        BRA_PRED         0, L177e   # 0x1630
        MOVI             R1, 1   # 0x1634
        LD_LOCAL         R2, 32   # 0x1638
        C_ADDI           R2, 1   # 0x163c
        ST_LOCAL         R2, 32   # 0x163e
        BRA              L177e   # 0x1642
L1646:  CHWIDTH_MULTI    6, 1   # 0x1646
        ADDI             R2, R8, -58   # 0x164a
        AND              R1, R2, R4, R0   # 0x164e
        CHWIDTH_MULTI    6, 0   # 0x1652
        MOVI             R2, 245   # 0x1656
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x165a
        MOVI             R1, 4   # 0x165e
        BRA_PRED         0, L1774   # 0x1662
        MOVI             R1, 2   # 0x1666
        SETP_EQ_NPI      P0, R0, R6, 43   # 0x166a
        BRA_PRED         0, L1774   # 0x166e
        SETP_EQ_NPI      P0, R0, R6, 45   # 0x1672
        BRA_PRED         0, L1774   # 0x1676
        SETP_NE_NPI      P0, R0, R6, 46   # 0x167a
        BRA_PRED         0, L1766   # 0x167e
        MOVI             R1, 5   # 0x1682
        C_BRA            L1774   # 0x1686
L1688:  SETP_NE_NPI      P0, R0, R6, 46   # 0x1688
        BRA_PRED         0, L16ea   # 0x168c
        MOVI             R1, 5   # 0x1690
        C_BRA            L170c   # 0x1694
L1696:  CHWIDTH_MULTI    66, 1   # 0x1696
        ADDI             R6, R8, -58   # 0x169a
        AND              R1, R6, R4, R0   # 0x169e
        C_CHWIDTH        R1, 0   # 0x16a2
        MOVI             R2, 246   # 0x16a4
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x16a8
        MOVI             R1, 1   # 0x16ac
        MOVI             R2, 7   # 0x16b0
        SEL              R1, 0, R1, R2, R0   # 0x16b4
        C_ADDI           R9, 1   # 0x16b8
        C_BRA            L177e   # 0x16ba
L16bc:  CHWIDTH_MULTI    6, 1   # 0x16bc
        ADDI             R2, R8, -58   # 0x16c0
        AND              R1, R2, R4, R0   # 0x16c4
        CHWIDTH_MULTI    6, 0   # 0x16c8
        MOVI             R2, 246   # 0x16cc
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x16d0
        BRA_PRED         4, L1746   # 0x16d4
        SETP_EQ_NPI      P0, R0, R6, 46   # 0x16d8
        MOVI             R1, 5   # 0x16dc
        MOVI             R2, 1   # 0x16e0
        SEL              R1, 0, R1, R2, R0   # 0x16e4
        C_BRA            L174a   # 0x16e8
L16ea:  CHWIDTH_MULTI    66, 1   # 0x16ea
        ADDI             R6, R8, -58   # 0x16ee
        AND              R1, R6, R4, R0   # 0x16f2
        C_CHWIDTH        R1, 0   # 0x16f6
        MOVI             R2, 245   # 0x16f8
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x16fc
        MOVI             R1, 4   # 0x1700
        BRA_PRED         0, L177e   # 0x1704
        MOVI             R1, 1   # 0x1708
L170c:  LD_LOCAL         R2, 24   # 0x170c
        C_ADDI           R2, 1   # 0x1710
        ST_LOCAL         R2, 24   # 0x1712
        C_BRA            L177e   # 0x1716
L1718:  CHWIDTH_MULTI    66, 1   # 0x1718
        ADDI             R6, R8, -58   # 0x171c
        AND              R1, R6, R4, R0   # 0x1720
        C_CHWIDTH        R1, 0   # 0x1724
        MOVI             R2, 245   # 0x1726
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x172a
        MOVI             R1, 5   # 0x172e
        BRA_PRED         0, L177e   # 0x1732
        MOVI             R1, 1   # 0x1736
L173a:  LD_LOCAL         R2, 20   # 0x173a
        C_ADDI           R2, 1   # 0x173e
        ST_LOCAL         R2, 20   # 0x1740
        C_BRA            L177e   # 0x1744
L1746:  MOVI             R1, 4   # 0x1746
L174a:  LD_LOCAL         R2, 12   # 0x174a
        C_ADDI           R2, 1   # 0x174e
        ST_LOCAL         R2, 12   # 0x1750
        C_BRA            L177e   # 0x1754
L1756:  MOVI             R1, 1   # 0x1756
L175a:  LD_LOCAL         R2, 16   # 0x175a
        C_ADDI           R2, 1   # 0x175e
        ST_LOCAL         R2, 16   # 0x1760
        C_BRA            L177e   # 0x1764
L1766:  MOVI             R1, 1   # 0x1766
        LD_LOCAL         R2, 32   # 0x176a
        C_ADDI           R2, 1   # 0x176e
        ST_LOCAL         R2, 32   # 0x1770
L1774:  LD_LOCAL         R2, 28   # 0x1774
        C_ADDI           R2, 1   # 0x1778
        ST_LOCAL         R2, 28   # 0x177a
L177e:  SZ_GLOBAL_LD_U8  R3, R0, R3, 0, 1   # 0x177e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1782
        BRA_PRED         0, L1792   # 0x1786
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x178a
        BRA_PRED         4, L17ac   # 0x178e
L1792:  LD_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x1792
        C_ADDI           R2, 1   # 0x1796
        ST_GLOBAL_IDX    R2, R15, R1, 1, 0   # 0x1798
        SZ_GLOBAL_LD_U8  R3, R0, R5, 0, 0   # 0x179c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x17a0
        BRA_PRED         0, L17b4   # 0x17a4
        MOVI             R1, 0   # 0x17a8
L17ac:  C_MOV            R8, R3   # 0x17ac
        C_MOV            R3, R5   # 0x17ae
        BRA              L1582   # 0x17b0
L17b4:  C_CHWIDTH        R6, 0   # 0x17b4
        LD_LOCAL         R1, 36   # 0x17b6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x17ba
        BRA_PRED         0, L183a   # 0x17be
        LD_LOCAL         R1, 52   # 0x17c2
        C_MOV            R6, R1   # 0x17c6
        ADD              R2, R13, R7, R0   # 0x17c8
        ADD              R1, R14, R7, R0   # 0x17cc
        C_ADD            R2, R14   # 0x17d0
        C_NOT            R2, R2   # 0x17d2
L17d4:  SZ_GLOBAL_LD_U8  R3, R0, R13, 0, 0   # 0x17d4
        SETP_EQ_NPI      P0, R0, R3, 44   # 0x17d8
        BRA_PRED         0, L17ec   # 0x17dc
        C_CHWIDTH        R3, 1   # 0x17e0
        XOR              R3, R3, R6, R0   # 0x17e2
        C_CHWIDTH        R3, 0   # 0x17e6
        SZ_GLOBAL_ST_8   R3, R0, R13, 0, 0   # 0x17e8
L17ec:  ADD              R3, R14, R13, R0   # 0x17ec
        OR               R4, R7, R3, R0   # 0x17f0
        C_AND            R4, R2   # 0x17f4
        AND              R5, R7, R3, R0   # 0x17f6
        C_OR             R4, R5   # 0x17fa
        ADD              R5, R1, R13, R0   # 0x17fc
        ADD              R8, R7, R10, R0   # 0x1800
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1804
        OR               R5, R7, R10, R0   # 0x1808
        C_ANDN           R5, R8   # 0x180c
        AND              R8, R7, R10, R0   # 0x180e
        C_OR             R5, R8   # 0x1812
        SHRI             R5, R5, 31   # 0x1814
        SHRI             R4, R4, 31   # 0x1818
        SETP_EQ_NP       P1, R0, R4, R5   # 0x181c
        C_ADD            R5, R11   # 0x1820
        C_ADD            R4, R11   # 0x1822
        SETP_LT_U_NP     P2, R0, R4, R5   # 0x1824
        C_SUB            R2, R14   # 0x1828
        C_MOV            R13, R3   # 0x182a
        BRA_PRED         2, L1838   # 0x182c
        PAND             P0, 1, 0   # 0x1830
        C_MOV            R13, R3   # 0x1832
        BRA_PRED         4, L183a   # 0x1834
L1838:  C_BRA            L17d4   # 0x1838
L183a:  C_LD_GLOBAL      R1, R15   # 0x183a
        LD_LOCAL         R2, 48   # 0x183c
        CALL             R14, 129666   # 0x1840
        MOVI             R15, 2   # 0x1844
        LD_GLOBAL        R15, R15, 24   # 0x1848
        SRD              R3, 3   # 0x184c
        C_ADD            R15, R3   # 0x184e
        C_MOV            R2, R1   # 0x1850
        LD_LOCAL         R1, 28   # 0x1852
        CALL             R14, 129655   # 0x1856
        MOVI             R15, 2   # 0x185a
        LD_GLOBAL        R15, R15, 24   # 0x185e
        SRD              R3, 3   # 0x1862
        C_ADD            R15, R3   # 0x1864
        C_MOV            R2, R1   # 0x1866
        LD_GLOBAL        R1, R15, 4   # 0x1868
        CALL             R14, 129644   # 0x186c
        MOVI             R15, 2   # 0x1870
        LD_GLOBAL        R15, R15, 24   # 0x1874
        SRD              R3, 3   # 0x1878
        C_ADD            R15, R3   # 0x187a
        C_MOV            R2, R1   # 0x187c
        LD_LOCAL         R1, 32   # 0x187e
        CALL             R14, 129633   # 0x1882
        MOVI             R15, 2   # 0x1886
        LD_GLOBAL        R15, R15, 24   # 0x188a
        SRD              R3, 3   # 0x188e
        C_ADD            R15, R3   # 0x1890
        C_MOV            R2, R1   # 0x1892
        LD_GLOBAL        R1, R15, 8   # 0x1894
        CALL             R14, 129622   # 0x1898
        MOVI             R15, 2   # 0x189c
        LD_GLOBAL        R15, R15, 24   # 0x18a0
        SRD              R3, 3   # 0x18a4
        C_ADD            R15, R3   # 0x18a6
        C_MOV            R2, R1   # 0x18a8
        LD_LOCAL         R1, 12   # 0x18aa
        CALL             R14, 129611   # 0x18ae
        MOVI             R15, 2   # 0x18b2
        LD_GLOBAL        R15, R15, 24   # 0x18b6
        SRD              R3, 3   # 0x18ba
        C_ADD            R15, R3   # 0x18bc
        C_MOV            R2, R1   # 0x18be
        LD_GLOBAL        R1, R15, 12   # 0x18c0
        CALL             R14, 129600   # 0x18c4
        MOVI             R15, 2   # 0x18c8
        LD_GLOBAL        R15, R15, 24   # 0x18cc
        SRD              R3, 3   # 0x18d0
        C_ADD            R15, R3   # 0x18d2
        C_MOV            R2, R1   # 0x18d4
        LD_LOCAL         R1, 16   # 0x18d6
        CALL             R14, 129589   # 0x18da
        MOVI             R15, 2   # 0x18de
        LD_GLOBAL        R15, R15, 24   # 0x18e2
        SRD              R3, 3   # 0x18e6
        C_ADD            R15, R3   # 0x18e8
        C_MOV            R2, R1   # 0x18ea
        LD_GLOBAL        R1, R15, 16   # 0x18ec
        CALL             R14, 129578   # 0x18f0
        MOVI             R15, 2   # 0x18f4
        LD_GLOBAL        R15, R15, 24   # 0x18f8
        SRD              R3, 3   # 0x18fc
        C_ADD            R15, R3   # 0x18fe
        C_MOV            R2, R1   # 0x1900
        LD_LOCAL         R1, 24   # 0x1902
        CALL             R14, 129567   # 0x1906
        MOVI             R15, 2   # 0x190a
        LD_GLOBAL        R15, R15, 24   # 0x190e
        SRD              R3, 3   # 0x1912
        C_ADD            R15, R3   # 0x1914
        C_MOV            R2, R1   # 0x1916
        LD_GLOBAL        R1, R15, 20   # 0x1918
        CALL             R14, 129556   # 0x191c
        MOVI             R15, 2   # 0x1920
        LD_GLOBAL        R15, R15, 24   # 0x1924
        SRD              R3, 3   # 0x1928
        C_ADD            R15, R3   # 0x192a
        C_MOV            R2, R1   # 0x192c
        LD_LOCAL         R1, 20   # 0x192e
        CALL             R14, 129545   # 0x1932
        MOVI             R15, 2   # 0x1936
        LD_GLOBAL        R15, R15, 24   # 0x193a
        SRD              R3, 3   # 0x193e
        C_ADD            R15, R3   # 0x1940
        C_MOV            R2, R1   # 0x1942
        LD_GLOBAL        R1, R15, 24   # 0x1944
        CALL             R14, 129534   # 0x1948
        MOVI             R15, 2   # 0x194c
        LD_GLOBAL        R15, R15, 24   # 0x1950
        SRD              R3, 3   # 0x1954
        C_ADD            R15, R3   # 0x1956
        C_MOV            R2, R1   # 0x1958
        C_MOV            R1, R9   # 0x195a
        CALL             R14, 129524   # 0x195c
        MOVI             R15, 2   # 0x1960
        LD_GLOBAL        R15, R15, 24   # 0x1964
        SRD              R3, 3   # 0x1968
        C_ADD            R15, R3   # 0x196a
        C_MOV            R2, R1   # 0x196c
        LD_GLOBAL        R1, R15, 28   # 0x196e
        CALL             R14, 129513   # 0x1972
        MOVI             R15, 2   # 0x1976
        LD_GLOBAL        R15, R15, 24   # 0x197a
        SRD              R3, 3   # 0x197e
        C_ADD            R15, R3   # 0x1980
        C_MOV            R2, R1   # 0x1982
        MOVI             R1, 0   # 0x1984
        CALL             R14, 129502   # 0x1988
        MOVI             R15, 2   # 0x198c
        LD_GLOBAL        R15, R15, 24   # 0x1990
        SRD              R3, 3   # 0x1994
        C_ADD            R15, R3   # 0x1996
        LD_LOCAL         R14, 44   # 0x1998
        LD_LOCAL         R13, 84   # 0x199c
        LD_LOCAL         R12, 80   # 0x19a0
        LD_LOCAL         R11, 76   # 0x19a4
        LD_LOCAL         R10, 72   # 0x19a8
        LD_LOCAL         R9, 68   # 0x19ac
        LD_LOCAL         R8, 64   # 0x19b0
        C_RET            224   # 0x19b4
        CHWIDTH_MULTI    7, 1   # 0x19b6
        XOR              R0, R2, R1, R0   # 0x19ba
        CHWIDTH_MULTI    7, 0   # 0x19be
        C_ANDI           R0, 1   # 0x19c2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x19c4
        MOVI             R0, 40961   # 0x19c8
        C_MOV            R7, R0   # 0x19cc
        SHRI             R0, R2, 1   # 0x19ce
        C_CHWIDTH        R2, 1   # 0x19d2
        XOR              R2, R0, R7, R0   # 0x19d4
        C_CHWIDTH        R2, 0   # 0x19d8
        MOV_P            R0, 0, R2, R0, R0   # 0x19da
        C_CHWIDTH        R0, 1   # 0x19de
        SHRI             R2, R1, 1   # 0x19e0
        C_CHWIDTH        R2, 1   # 0x19e4
        XOR              R2, R2, R0, R0   # 0x19e6
        CHWIDTH_MULTI    5, 0   # 0x19ea
        C_ANDI           R2, 1   # 0x19ee
        SETP_NE_NPI      P0, R0, R2, 0   # 0x19f0
        C_CHWIDTH        R2, 1   # 0x19f4
        SHRI             R0, R0, 1   # 0x19f6
        XOR              R2, R0, R7, R0   # 0x19fa
        C_CHWIDTH        R2, 0   # 0x19fe
        SEL              R0, 0, R2, R0, R0   # 0x1a00
        C_CHWIDTH        R0, 1   # 0x1a04
        SHRI             R2, R1, 2   # 0x1a06
        C_CHWIDTH        R2, 1   # 0x1a0a
        XOR              R2, R2, R0, R0   # 0x1a0c
        CHWIDTH_MULTI    5, 0   # 0x1a10
        C_ANDI           R2, 1   # 0x1a14
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a16
        C_CHWIDTH        R2, 1   # 0x1a1a
        SHRI             R0, R0, 1   # 0x1a1c
        XOR              R2, R0, R7, R0   # 0x1a20
        C_CHWIDTH        R2, 0   # 0x1a24
        SEL              R0, 0, R2, R0, R0   # 0x1a26
        C_CHWIDTH        R0, 1   # 0x1a2a
        SHRI             R2, R1, 3   # 0x1a2c
        C_CHWIDTH        R2, 1   # 0x1a30
        XOR              R2, R2, R0, R0   # 0x1a32
        CHWIDTH_MULTI    5, 0   # 0x1a36
        C_ANDI           R2, 1   # 0x1a3a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a3c
        C_CHWIDTH        R2, 1   # 0x1a40
        SHRI             R0, R0, 1   # 0x1a42
        XOR              R2, R0, R7, R0   # 0x1a46
        C_CHWIDTH        R2, 0   # 0x1a4a
        SEL              R0, 0, R2, R0, R0   # 0x1a4c
        C_CHWIDTH        R0, 1   # 0x1a50
        SHRI             R2, R1, 4   # 0x1a52
        C_CHWIDTH        R2, 1   # 0x1a56
        XOR              R2, R2, R0, R0   # 0x1a58
        CHWIDTH_MULTI    5, 0   # 0x1a5c
        C_ANDI           R2, 1   # 0x1a60
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a62
        C_CHWIDTH        R2, 1   # 0x1a66
        SHRI             R0, R0, 1   # 0x1a68
        XOR              R2, R0, R7, R0   # 0x1a6c
        C_CHWIDTH        R2, 0   # 0x1a70
        SEL              R0, 0, R2, R0, R0   # 0x1a72
        C_CHWIDTH        R0, 1   # 0x1a76
        SHRI             R2, R1, 5   # 0x1a78
        C_CHWIDTH        R2, 1   # 0x1a7c
        XOR              R2, R2, R0, R0   # 0x1a7e
        CHWIDTH_MULTI    5, 0   # 0x1a82
        C_ANDI           R2, 1   # 0x1a86
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1a88
        C_CHWIDTH        R2, 1   # 0x1a8c
        SHRI             R0, R0, 1   # 0x1a8e
        XOR              R2, R0, R7, R0   # 0x1a92
        C_CHWIDTH        R2, 0   # 0x1a96
        SEL              R0, 0, R2, R0, R0   # 0x1a98
        C_CHWIDTH        R0, 1   # 0x1a9c
        SHRI             R2, R1, 6   # 0x1a9e
        C_CHWIDTH        R2, 1   # 0x1aa2
        XOR              R2, R2, R0, R0   # 0x1aa4
        CHWIDTH_MULTI    5, 0   # 0x1aa8
        C_ANDI           R2, 1   # 0x1aac
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1aae
        C_CHWIDTH        R2, 1   # 0x1ab2
        SHRI             R0, R0, 1   # 0x1ab4
        XOR              R2, R0, R7, R0   # 0x1ab8
        C_CHWIDTH        R2, 0   # 0x1abc
        SEL              R0, 0, R2, R0, R0   # 0x1abe
        MOVI             R2, 128   # 0x1ac2
        C_CHWIDTH        R2, 1   # 0x1ac6
        AND              R2, R1, R2, R0   # 0x1ac8
        C_CHWIDTH        R2, 0   # 0x1acc
        SHRI             R2, R2, 7   # 0x1ace
        ANDI             R3, R0, 1   # 0x1ad2
        C_CHWIDTH        R0, 1   # 0x1ad6
        C_CHWIDTH        R0, 0   # 0x1ad8
        SETP_EQ_NP       P0, R0, R2, R3   # 0x1ada
        C_CHWIDTH        R2, 1   # 0x1ade
        SHRI             R0, R0, 1   # 0x1ae0
        XOR              R2, R0, R7, R0   # 0x1ae4
        C_CHWIDTH        R2, 0   # 0x1ae8
        MOV_P            R2, 0, R0, R0, R0   # 0x1aea
        C_CHWIDTH        R2, 1   # 0x1aee
        SHRI             R0, R1, 8   # 0x1af0
        C_CHWIDTH        R0, 1   # 0x1af4
        XOR              R0, R2, R0, R0   # 0x1af6
        CHWIDTH_MULTI    5, 0   # 0x1afa
        C_ANDI           R0, 1   # 0x1afe
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1b00
        SHRI             R0, R2, 1   # 0x1b04
        C_CHWIDTH        R2, 1   # 0x1b08
        XOR              R2, R0, R7, R0   # 0x1b0a
        C_CHWIDTH        R2, 0   # 0x1b0e
        SEL              R0, 0, R2, R0, R0   # 0x1b10
        C_CHWIDTH        R0, 1   # 0x1b14
        SHRI             R2, R1, 9   # 0x1b16
        C_CHWIDTH        R2, 1   # 0x1b1a
        XOR              R2, R2, R0, R0   # 0x1b1c
        CHWIDTH_MULTI    5, 0   # 0x1b20
        C_ANDI           R2, 1   # 0x1b24
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b26
        C_CHWIDTH        R2, 1   # 0x1b2a
        SHRI             R0, R0, 1   # 0x1b2c
        XOR              R2, R0, R7, R0   # 0x1b30
        C_CHWIDTH        R2, 0   # 0x1b34
        SEL              R0, 0, R2, R0, R0   # 0x1b36
        C_CHWIDTH        R0, 1   # 0x1b3a
        SHRI             R2, R1, 10   # 0x1b3c
        C_CHWIDTH        R2, 1   # 0x1b40
        XOR              R2, R2, R0, R0   # 0x1b42
        CHWIDTH_MULTI    5, 0   # 0x1b46
        C_ANDI           R2, 1   # 0x1b4a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b4c
        C_CHWIDTH        R2, 1   # 0x1b50
        SHRI             R0, R0, 1   # 0x1b52
        XOR              R2, R0, R7, R0   # 0x1b56
        C_CHWIDTH        R2, 0   # 0x1b5a
        SEL              R0, 0, R2, R0, R0   # 0x1b5c
        C_CHWIDTH        R0, 1   # 0x1b60
        SHRI             R2, R1, 11   # 0x1b62
        C_CHWIDTH        R2, 1   # 0x1b66
        XOR              R2, R2, R0, R0   # 0x1b68
        CHWIDTH_MULTI    5, 0   # 0x1b6c
        C_ANDI           R2, 1   # 0x1b70
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b72
        C_CHWIDTH        R2, 1   # 0x1b76
        SHRI             R0, R0, 1   # 0x1b78
        XOR              R2, R0, R7, R0   # 0x1b7c
        C_CHWIDTH        R2, 0   # 0x1b80
        SEL              R0, 0, R2, R0, R0   # 0x1b82
        C_CHWIDTH        R0, 1   # 0x1b86
        SHRI             R2, R1, 12   # 0x1b88
        C_CHWIDTH        R2, 1   # 0x1b8c
        XOR              R2, R2, R0, R0   # 0x1b8e
        CHWIDTH_MULTI    5, 0   # 0x1b92
        C_ANDI           R2, 1   # 0x1b96
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b98
        C_CHWIDTH        R2, 1   # 0x1b9c
        SHRI             R0, R0, 1   # 0x1b9e
        XOR              R2, R0, R7, R0   # 0x1ba2
        C_CHWIDTH        R2, 0   # 0x1ba6
        SEL              R0, 0, R2, R0, R0   # 0x1ba8
        C_CHWIDTH        R0, 1   # 0x1bac
        SHRI             R2, R1, 13   # 0x1bae
        C_CHWIDTH        R2, 1   # 0x1bb2
        XOR              R2, R2, R0, R0   # 0x1bb4
        CHWIDTH_MULTI    5, 0   # 0x1bb8
        C_ANDI           R2, 1   # 0x1bbc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bbe
        C_CHWIDTH        R2, 1   # 0x1bc2
        SHRI             R0, R0, 1   # 0x1bc4
        XOR              R2, R0, R7, R0   # 0x1bc8
        C_CHWIDTH        R2, 0   # 0x1bcc
        SEL              R0, 0, R2, R0, R0   # 0x1bce
        C_CHWIDTH        R0, 1   # 0x1bd2
        SHRI             R2, R1, 14   # 0x1bd4
        C_CHWIDTH        R2, 1   # 0x1bd8
        XOR              R2, R2, R0, R0   # 0x1bda
        CHWIDTH_MULTI    5, 0   # 0x1bde
        C_ANDI           R2, 1   # 0x1be2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1be4
        C_CHWIDTH        R2, 1   # 0x1be8
        SHRI             R0, R0, 1   # 0x1bea
        XOR              R2, R0, R7, R0   # 0x1bee
        C_CHWIDTH        R2, 0   # 0x1bf2
        SEL              R0, 0, R2, R0, R0   # 0x1bf4
        SHRI             R1, R1, 15   # 0x1bf8
        ANDI             R2, R0, 1   # 0x1bfc
        C_CHWIDTH        R0, 1   # 0x1c00
        C_CHWIDTH        R0, 0   # 0x1c02
        SETP_EQ_NP       P0, R0, R1, R2   # 0x1c04
        C_CHWIDTH        R1, 1   # 0x1c08
        SHRI             R0, R0, 1   # 0x1c0a
        XOR              R1, R0, R7, R0   # 0x1c0e
        C_CHWIDTH        R1, 0   # 0x1c12
        MOV_P            R1, 0, R0, R0, R0   # 0x1c14
        MOVI             R0, 65535   # 0x1c18
        C_AND            R1, R0   # 0x1c1c
        C_RET            224   # 0x1c1e
        ST_LOCAL         R8, 72   # 0x1c20
        ST_LOCAL         R9, 76   # 0x1c24
        ST_LOCAL         R10, 80   # 0x1c28
        ST_LOCAL         R11, 84   # 0x1c2c
        ST_LOCAL         R12, 88   # 0x1c30
        ST_LOCAL         R13, 92   # 0x1c34
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1c38
        SHLI             R0, R0, 16   # 0x1c3c
        ST_LOCAL         R0, 40   # 0x1c40
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1c44
        ST_LOCAL         R0, 64   # 0x1c48
        SHRI             R0, R0, 16   # 0x1c4c
        ST_LOCAL         R0, 68   # 0x1c50
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1c54
        SHLI             R0, R0, 16   # 0x1c58
        LD_GLOBAL_IDX    R15, R1, R2, 0, 8   # 0x1c5c
        SHRI             R5, R15, 16   # 0x1c60
        C_OR             R0, R5   # 0x1c64
        LD_GLOBAL_IDX    R5, R1, R2, 0, 28   # 0x1c66
        SHLI             R5, R5, 16   # 0x1c6a
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x1c6e
        SHRI             R7, R6, 16   # 0x1c72
        C_OR             R5, R7   # 0x1c76
        ST_LOCAL         R5, 28   # 0x1c78
        MOVI             R5, 65535   # 0x1c7c
        AND              R7, R15, R5, R0   # 0x1c80
        C_AND            R5, R6   # 0x1c84
        C_CHWIDTH        R6, 1   # 0x1c86
        ST_LOCAL         R5, 12   # 0x1c88
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x1c8c
        MOVI             R8, 0   # 0x1c90
        MOVI             R1, 61440   # 0x1c94
        C_MOV            R11, R3   # 0x1c98
        OR               R6, R11, R1, R0   # 0x1c9a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c9e
        ANDI             R12, R2, -2   # 0x1ca2
        ANDI             R1, R2, 1   # 0x1ca6
        ST_LOCAL         R1, 24   # 0x1caa
        ADDI             R1, R2, -1   # 0x1cae
        ST_LOCAL         R1, 20   # 0x1cb2
        CVT_SEXT         R10, R6, R0, R0   # 0x1cb6
        ANDI             R9, R2, -4   # 0x1cba
        ST_LOCAL         R9, 36   # 0x1cbe
        ST_LOCAL         R14, 48   # 0x1cc2
        ST_LOCAL         R11, 52   # 0x1cc6
        ST_LOCAL         R4, 56   # 0x1cca
        BRA_PRED         0, L1f3c   # 0x1cce
        C_CHWIDTH        R6, 0   # 0x1cd2
        ANDI             R1, R2, 3   # 0x1cd4
        MOVI             R6, 0   # 0x1cd8
L1cdc:  CHWIDTH_MULTI    40960, 1   # 0x1cdc
        MOVI             R3, 0   # 0x1ce0
        LD_LOCAL         R5, 20   # 0x1ce4
        SETP_LT_U_NPI    P0, R0, R5, 3   # 0x1ce8
        BRA_PRED         0, L1d40   # 0x1cec
L1cf0:  ADD              R5, R8, R3, R0   # 0x1cf0
        C_SHLI           R5, 1   # 0x1cf4
        C_ADD            R5, R7   # 0x1cf6
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1cf8
        ADD              R15, R15, R11, R0   # 0x1cfc
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1d00
        C_CHWIDTH        R15, 0   # 0x1d04
        ADDI             R15, R5, 2   # 0x1d06
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d0a
        ADD              R13, R13, R11, R0   # 0x1d0e
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d12
        ADDI             R15, R5, 4   # 0x1d16
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d1a
        ADD              R13, R13, R11, R0   # 0x1d1e
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d22
        C_CHWIDTH        R15, 1   # 0x1d26
        C_ADDI           R5, 6   # 0x1d28
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1d2a
        ADD              R15, R15, R11, R0   # 0x1d2e
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1d32
        C_ADDI           R3, 4   # 0x1d36
        SETP_NE_NP       P0, R0, R9, R3   # 0x1d38
        BRA_PRED         0, L1cf0   # 0x1d3c
L1d40:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1d40
        BRA_PRED         0, L1d6e   # 0x1d44
        C_CHWIDTH        R15, 0   # 0x1d48
        C_ADD            R3, R8   # 0x1d4a
        C_MOV            R5, R1   # 0x1d4c
L1d4e:  SHLI             R15, R3, 1   # 0x1d4e
        C_ADD            R15, R7   # 0x1d52
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1d54
        ADD              R13, R13, R11, R0   # 0x1d58
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1d5c
        C_ADDI           R3, 1   # 0x1d60
        ADDI             R5, R5, -1   # 0x1d62
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1d66
        BRA_PRED         0, L1d4e   # 0x1d6a
L1d6e:  C_CHWIDTH        R15, 0   # 0x1d6e
        C_ADD            R8, R2   # 0x1d70
        C_ADDI           R6, 1   # 0x1d72
        SETP_NE_NP       P0, R0, R6, R2   # 0x1d74
        BRA_PRED         0, L1cdc   # 0x1d78
        C_CHWIDTH        R13, 0   # 0x1d7c
        C_CHWIDTH        R11, 1   # 0x1d7e
        MOVI             R4, 0   # 0x1d80
        CVT_SEXT         R14, R11, R0, R0   # 0x1d84
        C_CHWIDTH        R11, 0   # 0x1d88
        MOVI             R15, 0   # 0x1d8a
        LD_LOCAL         R11, 28   # 0x1d8e
        LD_LOCAL         R6, 12   # 0x1d92
L1d96:  LD_LOCAL         R3, 20   # 0x1d96
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1d9a
        MOVI             R5, 0   # 0x1d9e
        LD_LOCAL         R13, 36   # 0x1da2
        BRA_PRED         0, L1e14   # 0x1da6
L1daa:  ADD              R3, R4, R5, R0   # 0x1daa
        SHLI             R8, R3, 2   # 0x1dae
        C_ADD            R8, R6   # 0x1db2
        SHLI             R9, R3, 1   # 0x1db4
        C_ADD            R9, R7   # 0x1db8
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1dba
        C_MUL_LO         R9, R14   # 0x1dbe
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1dc0
        ADDI             R8, R3, 1   # 0x1dc4
        SHLI             R9, R8, 2   # 0x1dc8
        C_ADD            R9, R6   # 0x1dcc
        C_SHLI           R8, 1   # 0x1dce
        C_ADD            R8, R7   # 0x1dd0
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1dd2
        C_MUL_LO         R8, R14   # 0x1dd6
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1dd8
        ADDI             R8, R3, 2   # 0x1ddc
        SHLI             R9, R8, 2   # 0x1de0
        C_ADD            R9, R6   # 0x1de4
        C_SHLI           R8, 1   # 0x1de6
        C_ADD            R8, R7   # 0x1de8
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1dea
        C_MUL_LO         R8, R14   # 0x1dee
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1df0
        C_ADDI           R3, 3   # 0x1df4
        SHLI             R8, R3, 2   # 0x1df6
        C_ADD            R8, R6   # 0x1dfa
        C_SHLI           R3, 1   # 0x1dfc
        C_ADD            R3, R7   # 0x1dfe
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1e00
        C_MUL_LO         R3, R14   # 0x1e04
        ST_GLOBAL_IDX    R3, R11, R8, 0, 0   # 0x1e06
        C_ADDI           R5, 4   # 0x1e0a
        SETP_NE_NP       P0, R0, R13, R5   # 0x1e0c
        BRA_PRED         0, L1daa   # 0x1e10
L1e14:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1e14
        BRA_PRED         0, L1e46   # 0x1e18
        ADD              R3, R5, R4, R0   # 0x1e1c
        C_MOV            R5, R1   # 0x1e20
L1e22:  SHLI             R8, R3, 2   # 0x1e22
        C_ADD            R8, R6   # 0x1e26
        SHLI             R9, R3, 1   # 0x1e28
        C_ADD            R9, R7   # 0x1e2c
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1e2e
        C_MUL_LO         R9, R14   # 0x1e32
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1e34
        C_ADDI           R3, 1   # 0x1e38
        ADDI             R5, R5, -1   # 0x1e3a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1e3e
        BRA_PRED         0, L1e22   # 0x1e42
L1e46:  C_ADD            R4, R2   # 0x1e46
        C_ADDI           R15, 1   # 0x1e48
        SETP_NE_NP       P0, R0, R15, R2   # 0x1e4a
        BRA_PRED         0, L1d96   # 0x1e4e
        MOVI             R8, 0   # 0x1e52
        C_MOV            R5, R8   # 0x1e56
        MOVI             R14, 10   # 0x1e58
        MOVI             R13, 0   # 0x1e5c
        MOVI             R4, 0   # 0x1e60
        MOVI             R1, 0   # 0x1e64
        MOVI             R15, 0   # 0x1e68
L1e6c:  ST_LOCAL         R4, 32   # 0x1e6c
        LD_LOCAL         R3, 20   # 0x1e70
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e74
        BRA_PRED         0, L1eea   # 0x1e78
        MOVI             R9, 0   # 0x1e7c
L1e80:  C_CHWIDTH        R5, 0   # 0x1e80
        ADD              R3, R13, R9, R0   # 0x1e82
        C_SHLI           R3, 2   # 0x1e86
        C_ADD            R3, R6   # 0x1e88
        C_MOV            R4, R5   # 0x1e8a
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1e8c
        SETP_LT_NP       P0, R0, R1, R5   # 0x1e90
        MOVI             R6, 0   # 0x1e94
        ADDI_P           R6, 0, R6, 1   # 0x1e98
        C_ADD            R15, R5   # 0x1e9c
        SETP_LT_NP       P0, R0, R10, R15   # 0x1e9e
        MOV_P            R6, 0, R14, R0, R0   # 0x1ea2
        C_CHWIDTH        R6, 1   # 0x1ea6
        MOV_P            R15, 0, R8, R0, R0   # 0x1ea8
        ADDI             R1, R3, 4   # 0x1eac
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1eb0
        SETP_LT_NP       P0, R0, R5, R1   # 0x1eb4
        MOVI             R3, 0   # 0x1eb8
        ADDI_P           R3, 0, R3, 1   # 0x1ebc
        C_ADD            R15, R1   # 0x1ec0
        SETP_LT_NP       P0, R0, R10, R15   # 0x1ec2
        C_CHWIDTH        R5, 1   # 0x1ec6
        MOV_P            R3, 0, R14, R0, R0   # 0x1ec8
        MOV_P            R15, 0, R8, R0, R0   # 0x1ecc
        ADD              R6, R6, R4, R0   # 0x1ed0
        ADD              R5, R3, R6, R0   # 0x1ed4
        C_CHWIDTH        R6, 0   # 0x1ed8
        LD_LOCAL         R6, 12   # 0x1eda
        C_ADDI           R9, 2   # 0x1ede
        SETP_NE_NP       P0, R0, R12, R9   # 0x1ee0
        BRA_PRED         0, L1e80   # 0x1ee4
        C_BRA            L1eee   # 0x1ee8
L1eea:  MOVI             R9, 0   # 0x1eea
L1eee:  LD_LOCAL         R3, 24   # 0x1eee
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1ef2
        LD_LOCAL         R4, 32   # 0x1ef6
        BRA_PRED         0, L1f2e   # 0x1efa
        C_CHWIDTH        R5, 1   # 0x1efe
        MUL_LO           R3, R4, R2, R0   # 0x1f00
        C_ADD            R3, R9   # 0x1f04
        C_SHLI           R3, 2   # 0x1f06
        C_ADD            R3, R6   # 0x1f08
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x1f0a
        SETP_LT_NP       P0, R0, R1, R3   # 0x1f0e
        C_ADD            R15, R3   # 0x1f12
        SETP_LT_NP       P1, R0, R10, R15   # 0x1f14
        MOV_P            R15, 1, R8, R0, R0   # 0x1f18
        MOVI             R1, 0   # 0x1f1c
        ADDI_P           R1, 0, R1, 1   # 0x1f20
        MOV_P            R1, 1, R14, R0, R0   # 0x1f24
        ADD              R5, R1, R5, R0   # 0x1f28
        C_MOV            R1, R3   # 0x1f2c
L1f2e:  C_ADD            R13, R2   # 0x1f2e
        C_ADDI           R4, 1   # 0x1f30
        SETP_NE_NP       P0, R0, R4, R2   # 0x1f32
        BRA_PRED         4, L1f42   # 0x1f36
        C_BRA            L1e6c   # 0x1f3a
L1f3c:  C_MOV            R5, R8   # 0x1f3c
        LD_LOCAL         R11, 28   # 0x1f3e
L1f42:  C_CHWIDTH        R5, 0   # 0x1f42
        ST_LOCAL         R5, 60   # 0x1f44
        LD_LOCAL         R1, 40   # 0x1f48
        LD_LOCAL         R3, 68   # 0x1f4c
        OR               R8, R1, R3, R0   # 0x1f50
        LD_LOCAL         R1, 64   # 0x1f54
        MOVI             R3, 65535   # 0x1f58
        AND              R9, R1, R3, R0   # 0x1f5c
        MOVI             R1, 0   # 0x1f60
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1f64
        ST_LOCAL         R10, 16   # 0x1f68
        BRA_PRED         0, L2122   # 0x1f6c
        MOVI             R4, 0   # 0x1f70
L1f74:  C_CHWIDTH        R6, 0   # 0x1f74
        LD_LOCAL         R3, 20   # 0x1f76
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f7a
        BRA_PRED         0, L1fbc   # 0x1f7e
        MOVI             R6, 0   # 0x1f82
        MOVI             R5, 0   # 0x1f86
L1f8a:  ADD              R3, R1, R6, R0   # 0x1f8a
        C_SHLI           R3, 1   # 0x1f8e
        C_ADD            R3, R7   # 0x1f90
        SHLI             R14, R6, 1   # 0x1f92
        C_ADD            R14, R9   # 0x1f96
        SZ_GLOBAL_LD_S16 R15, R8, R14, 0, 0   # 0x1f98
        SZ_GLOBAL_LD_S16 R13, R0, R3, 0, 0   # 0x1f9c
        MAD_ACC          R5, R15, R13   # 0x1fa0
        C_ADDI           R14, 2   # 0x1fa2
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x1fa4
        C_ADDI           R3, 2   # 0x1fa8
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1faa
        MAD_ACC          R5, R14, R3   # 0x1fae
        C_ADDI           R6, 2   # 0x1fb0
        SETP_NE_NP       P0, R0, R12, R6   # 0x1fb2
        BRA_PRED         0, L1f8a   # 0x1fb6
        C_BRA            L1fc4   # 0x1fba
L1fbc:  MOVI             R6, 0   # 0x1fbc
        MOVI             R5, 0   # 0x1fc0
L1fc4:  LD_LOCAL         R3, 24   # 0x1fc4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fc8
        BRA_PRED         0, L1fea   # 0x1fcc
        MUL_LO           R3, R4, R2, R0   # 0x1fd0
        SHLI             R14, R6, 1   # 0x1fd4
        C_ADD            R14, R9   # 0x1fd8
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x1fda
        C_ADD            R3, R6   # 0x1fde
        C_SHLI           R3, 1   # 0x1fe0
        C_ADD            R3, R7   # 0x1fe2
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1fe4
        MAD_ACC          R5, R14, R3   # 0x1fe8
L1fea:  SHLI             R3, R4, 2   # 0x1fea
        LD_LOCAL         R6, 12   # 0x1fee
        C_ADD            R3, R6   # 0x1ff2
        ST_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1ff4
        C_ADD            R1, R2   # 0x1ff8
        C_ADDI           R4, 1   # 0x1ffa
        SETP_NE_NP       P0, R0, R4, R2   # 0x1ffc
        BRA_PRED         0, L1f74   # 0x2000
        MOVI             R1, 0   # 0x2004
        C_MOV            R5, R1   # 0x2008
        MOVI             R4, 0   # 0x200a
        ST_LOCAL         R1, 32   # 0x200e
        MOVI             R13, 0   # 0x2012
        ST_LOCAL         R2, 44   # 0x2016
L201a:  LD_LOCAL         R3, 20   # 0x201a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x201e
        BRA_PRED         0, L20ac   # 0x2022
        MOVI             R6, 0   # 0x2026
        LD_LOCAL         R3, 12   # 0x202a
        LD_LOCAL         R3, 16   # 0x202e
L2032:  C_CHWIDTH        R5, 0   # 0x2032
        ADD              R3, R4, R6, R0   # 0x2034
        C_SHLI           R3, 2   # 0x2038
        LD_LOCAL         R15, 12   # 0x203a
        C_ADD            R3, R15   # 0x203e
        C_MOV            R15, R5   # 0x2040
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x2042
        SETP_LT_NP       P0, R0, R1, R5   # 0x2046
        C_MOV            R10, R4   # 0x204a
        MOVI             R4, 0   # 0x204c
        ADDI_P           R4, 0, R4, 1   # 0x2050
        C_ADD            R13, R5   # 0x2054
        LD_LOCAL         R2, 16   # 0x2056
        SETP_LT_NP       P0, R0, R2, R13   # 0x205a
        MOVI             R1, 10   # 0x205e
        MOV_P            R4, 0, R1, R0, R0   # 0x2062
        MOVI             R14, 0   # 0x2066
        MOV_P            R13, 0, R14, R0, R0   # 0x206a
        ADDI             R1, R3, 4   # 0x206e
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x2072
        SETP_LT_NP       P0, R0, R5, R1   # 0x2076
        MOVI             R3, 0   # 0x207a
        ADDI_P           R3, 0, R3, 1   # 0x207e
        C_ADD            R13, R1   # 0x2082
        SETP_LT_NP       P0, R0, R2, R13   # 0x2084
        C_CHWIDTH        R5, 1   # 0x2088
        MOVI             R2, 10   # 0x208a
        MOV_P            R3, 0, R2, R0, R0   # 0x208e
        MOV_P            R13, 0, R14, R0, R0   # 0x2092
        ADD              R5, R4, R15, R0   # 0x2096
        C_MOV            R4, R10   # 0x209a
        ADD              R5, R3, R5, R0   # 0x209c
        C_ADDI           R6, 2   # 0x20a0
        SETP_NE_NP       P0, R0, R12, R6   # 0x20a2
        BRA_PRED         0, L2032   # 0x20a6
        C_BRA            L20b4   # 0x20aa
L20ac:  MOVI             R6, 0   # 0x20ac
        LD_LOCAL         R3, 16   # 0x20b0
L20b4:  LD_LOCAL         R3, 24   # 0x20b4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20b8
        LD_LOCAL         R14, 16   # 0x20bc
        MOVI             R15, 0   # 0x20c0
        MOVI             R10, 10   # 0x20c4
        LD_LOCAL         R2, 44   # 0x20c8
        BRA_PRED         0, L210a   # 0x20cc
        C_CHWIDTH        R5, 1   # 0x20d0
        LD_LOCAL         R3, 32   # 0x20d2
        C_MUL_LO         R3, R2   # 0x20d6
        C_ADD            R3, R6   # 0x20d8
        C_SHLI           R3, 2   # 0x20da
        C_MOV            R6, R4   # 0x20dc
        LD_LOCAL         R4, 12   # 0x20de
        C_ADD            R3, R4   # 0x20e2
        C_MOV            R4, R6   # 0x20e4
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x20e6
        SETP_LT_NP       P0, R0, R1, R3   # 0x20ea
        C_ADD            R13, R3   # 0x20ee
        SETP_LT_NP       P1, R0, R14, R13   # 0x20f0
        MOV_P            R13, 1, R15, R0, R0   # 0x20f4
        MOVI             R1, 0   # 0x20f8
        ADDI_P           R1, 0, R1, 1   # 0x20fc
        MOV_P            R1, 1, R10, R0, R0   # 0x2100
        ADD              R5, R1, R5, R0   # 0x2104
        C_MOV            R1, R3   # 0x2108
L210a:  C_ADD            R4, R2   # 0x210a
        LD_LOCAL         R3, 32   # 0x210c
        C_ADDI           R3, 1   # 0x2110
        ST_LOCAL         R3, 32   # 0x2112
        SETP_NE_NP       P0, R0, R3, R2   # 0x2116
        BRA_PRED         4, L2124   # 0x211a
        BRA              L201a   # 0x211e
L2122:  C_MOV            R5, R1   # 0x2122
L2124:  C_CHWIDTH        R5, 0   # 0x2124
        ST_LOCAL         R5, 64   # 0x2126
        MOVI             R1, 0   # 0x212a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x212e
        SHLI             R4, R2, 1   # 0x2132
        LD_LOCAL         R3, 36   # 0x2136
        BRA_PRED         0, L231a   # 0x213a
        MOVI             R5, 0   # 0x213e
L2142:  ST_LOCAL         R5, 32   # 0x2142
        MUL_LO           R14, R5, R2, R0   # 0x2146
        MOVI             R15, 0   # 0x214a
L214e:  LD_LOCAL         R3, 20   # 0x214e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2152
        MOVI             R13, 0   # 0x2156
        MOVI             R5, 0   # 0x215a
        BRA_PRED         0, L219e   # 0x215e
        C_CHWIDTH        R6, 0   # 0x2162
        C_MOV            R3, R15   # 0x2164
L2166:  ADD              R6, R1, R13, R0   # 0x2166
        C_SHLI           R6, 1   # 0x216a
        C_ADD            R6, R7   # 0x216c
        SHLI             R11, R3, 1   # 0x216e
        C_ADD            R11, R9   # 0x2172
        SZ_GLOBAL_LD_S16 R11, R8, R11, 0, 0   # 0x2174
        SZ_GLOBAL_LD_S16 R10, R0, R6, 0, 0   # 0x2178
        MAD_ACC          R5, R11, R10   # 0x217c
        ADD              R10, R2, R3, R0   # 0x217e
        C_SHLI           R10, 1   # 0x2182
        C_ADD            R10, R9   # 0x2184
        SZ_GLOBAL_LD_S16 R10, R8, R10, 0, 0   # 0x2186
        C_ADDI           R6, 2   # 0x218a
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x218c
        MAD_ACC          R5, R10, R6   # 0x2190
        C_ADD            R3, R4   # 0x2192
        C_ADDI           R13, 2   # 0x2194
        SETP_NE_NP       P0, R0, R12, R13   # 0x2196
        BRA_PRED         0, L2166   # 0x219a
L219e:  C_CHWIDTH        R6, 0   # 0x219e
        LD_LOCAL         R3, 24   # 0x21a0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21a4
        BRA_PRED         0, L21c6   # 0x21a8
        MADLO            R3, R13, R2, R15   # 0x21ac
        C_SHLI           R3, 1   # 0x21b0
        C_ADD            R3, R9   # 0x21b2
        SZ_GLOBAL_LD_S16 R3, R8, R3, 0, 0   # 0x21b4
        ADD              R6, R13, R14, R0   # 0x21b8
        C_SHLI           R6, 1   # 0x21bc
        C_ADD            R6, R7   # 0x21be
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x21c0
        MAD_ACC          R5, R3, R6   # 0x21c4
L21c6:  ADD              R3, R15, R14, R0   # 0x21c6
        C_SHLI           R3, 2   # 0x21ca
        LD_LOCAL         R6, 12   # 0x21cc
        C_ADD            R3, R6   # 0x21d0
        LD_LOCAL         R6, 28   # 0x21d2
        ST_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x21d6
        C_ADDI           R15, 1   # 0x21da
        SETP_NE_NP       P0, R0, R15, R2   # 0x21dc
        BRA_PRED         0, L214e   # 0x21e0
        C_ADD            R1, R2   # 0x21e4
        LD_LOCAL         R5, 32   # 0x21e6
        C_ADDI           R5, 1   # 0x21ea
        SETP_NE_NP       P0, R0, R5, R2   # 0x21ec
        BRA_PRED         0, L2142   # 0x21f0
        MOVI             R1, 0   # 0x21f4
        C_MOV            R10, R1   # 0x21f8
        MOVI             R5, 0   # 0x21fa
        ST_LOCAL         R1, 40   # 0x21fe
        MOVI             R14, 0   # 0x2202
L2206:  LD_LOCAL         R3, 20   # 0x2206
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x220a
        BRA_PRED         0, L22a4   # 0x220e
        MOVI             R13, 0   # 0x2212
        LD_LOCAL         R3, 12   # 0x2216
        LD_LOCAL         R3, 16   # 0x221a
        ST_LOCAL         R5, 32   # 0x221e
L2222:  C_CHWIDTH        R10, 0   # 0x2222
        ADD              R3, R5, R13, R0   # 0x2224
        C_SHLI           R3, 2   # 0x2228
        LD_LOCAL         R5, 12   # 0x222a
        C_ADD            R3, R5   # 0x222e
        LD_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x2230
        SETP_LT_NP       P0, R0, R1, R5   # 0x2234
        C_MOV            R15, R10   # 0x2238
        MOVI             R10, 0   # 0x223a
        ADDI_P           R10, 0, R10, 1   # 0x223e
        C_ADD            R14, R5   # 0x2242
        LD_LOCAL         R11, 16   # 0x2244
        SETP_LT_NP       P0, R0, R11, R14   # 0x2248
        MOVI             R1, 10   # 0x224c
        MOV_P            R10, 0, R1, R0, R0   # 0x2250
        MOVI             R1, 0   # 0x2254
        MOV_P            R14, 0, R1, R0, R0   # 0x2258
        ADDI             R1, R3, 4   # 0x225c
        LD_GLOBAL_IDX    R1, R6, R1, 0, 0   # 0x2260
        SETP_LT_NP       P0, R0, R5, R1   # 0x2264
        MOVI             R3, 0   # 0x2268
        ADDI_P           R3, 0, R3, 1   # 0x226c
        C_ADD            R14, R1   # 0x2270
        SETP_LT_NP       P0, R0, R11, R14   # 0x2272
        MOVI             R5, 10   # 0x2276
        MOV_P            R3, 0, R5, R0, R0   # 0x227a
        MOVI             R5, 0   # 0x227e
        MOV_P            R14, 0, R5, R0, R0   # 0x2282
        C_CHWIDTH        R5, 1   # 0x2286
        ADD              R5, R10, R15, R0   # 0x2288
        C_CHWIDTH        R10, 1   # 0x228c
        ADD              R10, R3, R5, R0   # 0x228e
        C_CHWIDTH        R5, 0   # 0x2292
        LD_LOCAL         R5, 32   # 0x2294
        C_ADDI           R13, 2   # 0x2298
        SETP_NE_NP       P0, R0, R12, R13   # 0x229a
        BRA_PRED         0, L2222   # 0x229e
        C_BRA            L22ac   # 0x22a2
L22a4:  MOVI             R13, 0   # 0x22a4
        LD_LOCAL         R3, 16   # 0x22a8
L22ac:  LD_LOCAL         R3, 24   # 0x22ac
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x22b0
        LD_LOCAL         R11, 16   # 0x22b4
        MOVI             R15, 0   # 0x22b8
        BRA_PRED         0, L22fe   # 0x22bc
        C_CHWIDTH        R10, 1   # 0x22c0
        LD_LOCAL         R3, 40   # 0x22c2
        C_MUL_LO         R3, R2   # 0x22c6
        C_ADD            R3, R13   # 0x22c8
        C_SHLI           R3, 2   # 0x22ca
        C_MOV            R13, R5   # 0x22cc
        LD_LOCAL         R5, 12   # 0x22ce
        C_ADD            R3, R5   # 0x22d2
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x22d4
        SETP_LT_NP       P0, R0, R1, R3   # 0x22d8
        C_ADD            R14, R3   # 0x22dc
        SETP_LT_NP       P1, R0, R11, R14   # 0x22de
        MOV_P            R14, 1, R15, R0, R0   # 0x22e2
        MOVI             R1, 0   # 0x22e6
        ADDI_P           R1, 0, R1, 1   # 0x22ea
        MOVI             R5, 10   # 0x22ee
        MOV_P            R1, 1, R5, R0, R0   # 0x22f2
        C_MOV            R5, R13   # 0x22f6
        ADD              R10, R1, R10, R0   # 0x22f8
        C_MOV            R1, R3   # 0x22fc
L22fe:  C_ADD            R5, R2   # 0x22fe
        LD_LOCAL         R3, 40   # 0x2300
        C_ADDI           R3, 1   # 0x2304
        ST_LOCAL         R3, 40   # 0x2306
        SETP_NE_NP       P0, R0, R3, R2   # 0x230a
        LD_LOCAL         R3, 36   # 0x230e
        BRA_PRED         4, L231c   # 0x2312
        BRA              L2206   # 0x2316
L231a:  C_MOV            R10, R1   # 0x231a
L231c:  CHWIDTH_MULTI    1088, 0   # 0x231c
        MOVI             R6, 0   # 0x2320
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2324
        ST_LOCAL         R10, 40   # 0x2328
        BRA_PRED         0, L251a   # 0x232c
        MOVI             R3, 0   # 0x2330
L2334:  ST_LOCAL         R3, 32   # 0x2334
        MUL_LO           R14, R3, R2, R0   # 0x2338
        MOVI             R3, 0   # 0x233c
L2340:  LD_LOCAL         R1, 20   # 0x2340
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2344
        MOVI             R5, 0   # 0x2348
        MOVI             R1, 0   # 0x234c
        BRA_PRED         0, L23aa   # 0x2350
        C_MOV            R13, R3   # 0x2354
L2356:  ADD              R10, R6, R5, R0   # 0x2356
        C_SHLI           R10, 1   # 0x235a
        C_ADD            R10, R7   # 0x235c
        SHLI             R11, R13, 1   # 0x235e
        C_ADD            R11, R9   # 0x2362
        SZ_GLOBAL_LD_U16 R11, R8, R11, 0, 0   # 0x2364
        SZ_GLOBAL_LD_U16 R15, R0, R10, 0, 0   # 0x2368
        C_MUL_LO         R15, R11   # 0x236c
        SHRI             R11, R15, 5   # 0x236e
        ANDI             R11, R11, 127   # 0x2372
        C_SHRI           R15, 2   # 0x2376
        C_ANDI           R15, 15   # 0x2378
        MAD_ACC          R1, R15, R11   # 0x237a
        ADD              R15, R2, R13, R0   # 0x237c
        C_SHLI           R15, 1   # 0x2380
        C_ADD            R15, R9   # 0x2382
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x2384
        C_ADDI           R10, 2   # 0x2388
        SZ_GLOBAL_LD_U16 R10, R0, R10, 0, 0   # 0x238a
        C_MUL_LO         R15, R10   # 0x238e
        SHRI             R10, R15, 5   # 0x2390
        ANDI             R10, R10, 127   # 0x2394
        C_SHRI           R15, 2   # 0x2398
        C_ANDI           R15, 15   # 0x239a
        MAD_ACC          R1, R15, R10   # 0x239c
        C_ADD            R13, R4   # 0x239e
        C_ADDI           R5, 2   # 0x23a0
        SETP_NE_NP       P0, R0, R12, R5   # 0x23a2
        BRA_PRED         0, L2356   # 0x23a6
L23aa:  LD_LOCAL         R15, 24   # 0x23aa
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x23ae
        BRA_PRED         0, L23dc   # 0x23b2
        MADLO            R15, R5, R2, R3   # 0x23b6
        C_SHLI           R15, 1   # 0x23ba
        C_ADD            R15, R9   # 0x23bc
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x23be
        C_ADD            R5, R14   # 0x23c2
        C_SHLI           R5, 1   # 0x23c4
        C_ADD            R5, R7   # 0x23c6
        SZ_GLOBAL_LD_U16 R5, R0, R5, 0, 0   # 0x23c8
        C_MUL_LO         R5, R15   # 0x23cc
        SHRI             R15, R5, 5   # 0x23ce
        ANDI             R15, R15, 127   # 0x23d2
        C_SHRI           R5, 2   # 0x23d6
        C_ANDI           R5, 15   # 0x23d8
        MAD_ACC          R1, R5, R15   # 0x23da
L23dc:  ADD              R5, R3, R14, R0   # 0x23dc
        C_SHLI           R5, 2   # 0x23e0
        LD_LOCAL         R15, 12   # 0x23e2
        C_ADD            R5, R15   # 0x23e6
        LD_LOCAL         R11, 28   # 0x23e8
        ST_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x23ec
        C_ADDI           R3, 1   # 0x23f0
        SETP_NE_NP       P0, R0, R3, R2   # 0x23f2
        BRA_PRED         0, L2340   # 0x23f6
        C_ADD            R6, R2   # 0x23fa
        LD_LOCAL         R3, 32   # 0x23fc
        C_ADDI           R3, 1   # 0x2400
        SETP_NE_NP       P0, R0, R3, R2   # 0x2402
        BRA_PRED         0, L2334   # 0x2406
        MOVI             R1, 0   # 0x240a
        C_MOV            R8, R1   # 0x240e
        MOVI             R15, 0   # 0x2410
        MOVI             R1, 0   # 0x2414
        ST_LOCAL         R1, 32   # 0x2418
        MOVI             R13, 0   # 0x241c
        LD_LOCAL         R10, 16   # 0x2420
L2424:  LD_LOCAL         R3, 20   # 0x2424
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2428
        BRA_PRED         0, L24b0   # 0x242c
        MOVI             R9, 0   # 0x2430
        LD_LOCAL         R3, 12   # 0x2434
L2438:  C_CHWIDTH        R8, 1   # 0x2438
        C_CHWIDTH        R5, 0   # 0x243a
        ADD              R3, R15, R9, R0   # 0x243c
        C_SHLI           R3, 2   # 0x2440
        LD_LOCAL         R4, 12   # 0x2442
        C_ADD            R3, R4   # 0x2446
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x2448
        C_MOV            R14, R15   # 0x244c
        SETP_LT_NP       P0, R0, R13, R5   # 0x244e
        MOVI             R15, 0   # 0x2452
        ADDI_P           R15, 0, R15, 1   # 0x2456
        C_ADD            R1, R5   # 0x245a
        LD_LOCAL         R10, 16   # 0x245c
        SETP_LT_NP       P0, R0, R10, R1   # 0x2460
        LD_LOCAL         R10, 16   # 0x2464
        MOVI             R4, 10   # 0x2468
        MOV_P            R15, 0, R4, R0, R0   # 0x246c
        MOVI             R6, 0   # 0x2470
        MOV_P            R1, 0, R6, R0, R0   # 0x2474
        C_ADDI           R3, 4   # 0x2478
        LD_GLOBAL_IDX    R13, R11, R3, 0, 0   # 0x247a
        SETP_LT_NP       P0, R0, R5, R13   # 0x247e
        MOVI             R3, 0   # 0x2482
        ADDI_P           R3, 0, R3, 1   # 0x2486
        C_ADD            R1, R13   # 0x248a
        SETP_LT_NP       P0, R0, R10, R1   # 0x248c
        C_CHWIDTH        R5, 1   # 0x2490
        MOV_P            R3, 0, R4, R0, R0   # 0x2492
        MOV_P            R1, 0, R6, R0, R0   # 0x2496
        ADD              R5, R15, R8, R0   # 0x249a
        C_MOV            R15, R14   # 0x249e
        ADD              R8, R3, R5, R0   # 0x24a0
        C_ADDI           R9, 2   # 0x24a4
        SETP_NE_NP       P0, R0, R12, R9   # 0x24a6
        BRA_PRED         0, L2438   # 0x24aa
        C_BRA            L24b4   # 0x24ae
L24b0:  MOVI             R9, 0   # 0x24b0
L24b4:  LD_LOCAL         R3, 24   # 0x24b4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x24b8
        MOVI             R14, 0   # 0x24bc
        MOVI             R6, 10   # 0x24c0
        BRA_PRED         0, L2500   # 0x24c4
        C_CHWIDTH        R8, 1   # 0x24c8
        LD_LOCAL         R3, 32   # 0x24ca
        C_MUL_LO         R3, R2   # 0x24ce
        C_ADD            R3, R9   # 0x24d0
        C_SHLI           R3, 2   # 0x24d2
        LD_LOCAL         R4, 12   # 0x24d4
        C_ADD            R3, R4   # 0x24d8
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x24da
        SETP_LT_NP       P0, R0, R13, R3   # 0x24de
        C_ADD            R1, R3   # 0x24e2
        SETP_LT_NP       P1, R0, R10, R1   # 0x24e4
        C_CHWIDTH        R5, 0   # 0x24e8
        MOV_P            R1, 1, R14, R0, R0   # 0x24ea
        MOVI             R5, 0   # 0x24ee
        ADDI_P           R5, 0, R5, 1   # 0x24f2
        MOV_P            R5, 1, R6, R0, R0   # 0x24f6
        ADD              R8, R5, R8, R0   # 0x24fa
        C_MOV            R13, R3   # 0x24fe
L2500:  C_ADD            R15, R2   # 0x2500
        LD_LOCAL         R3, 32   # 0x2502
        C_ADDI           R3, 1   # 0x2506
        ST_LOCAL         R3, 32   # 0x2508
        SETP_NE_NP       P0, R0, R3, R2   # 0x250c
        LD_LOCAL         R9, 36   # 0x2510
        BRA_PRED         4, L251e   # 0x2514
        C_BRA            L2424   # 0x2518
L251a:  C_MOV            R8, R6   # 0x251a
        C_MOV            R9, R3   # 0x251c
L251e:  C_CHWIDTH        R5, 0   # 0x251e
        LD_LOCAL         R1, 56   # 0x2520
        C_MOV            R5, R1   # 0x2524
        C_CHWIDTH        R5, 1   # 0x2526
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2528
        LD_LOCAL         R12, 52   # 0x252c
        LD_LOCAL         R10, 40   # 0x2530
        BRA_PRED         0, L25e4   # 0x2534
        MOVI             R1, 0   # 0x2538
        ANDI             R4, R2, 3   # 0x253c
        MOVI             R6, 0   # 0x2540
L2544:  LD_LOCAL         R3, 20   # 0x2544
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x2548
        MOVI             R3, 0   # 0x254c
        BRA_PRED         0, L25a8   # 0x2550
L2554:  CHWIDTH_MULTI    40960, 1   # 0x2554
        ADD              R14, R1, R3, R0   # 0x2558
        C_SHLI           R14, 1   # 0x255c
        C_ADD            R14, R7   # 0x255e
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x2560
        SUB              R15, R15, R12, R0   # 0x2564
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x2568
        C_CHWIDTH        R15, 0   # 0x256c
        ADDI             R15, R14, 2   # 0x256e
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x2572
        SUB              R13, R13, R12, R0   # 0x2576
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x257a
        ADDI             R15, R14, 4   # 0x257e
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x2582
        SUB              R13, R13, R12, R0   # 0x2586
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x258a
        C_CHWIDTH        R15, 1   # 0x258e
        C_ADDI           R14, 6   # 0x2590
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x2592
        SUB              R15, R15, R12, R0   # 0x2596
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x259a
        C_ADDI           R3, 4   # 0x259e
        SETP_NE_NP       P0, R0, R9, R3   # 0x25a0
        BRA_PRED         0, L2554   # 0x25a4
L25a8:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x25a8
        BRA_PRED         0, L25d8   # 0x25ac
        C_ADD            R3, R1   # 0x25b0
        C_MOV            R14, R4   # 0x25b2
L25b4:  C_CHWIDTH        R13, 1   # 0x25b4
        C_CHWIDTH        R15, 0   # 0x25b6
        SHLI             R15, R3, 1   # 0x25b8
        C_ADD            R15, R7   # 0x25bc
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x25be
        SUB              R13, R13, R12, R0   # 0x25c2
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x25c6
        C_ADDI           R3, 1   # 0x25ca
        ADDI             R14, R14, -1   # 0x25cc
        SETP_NE_NPI      P0, R0, R14, 0   # 0x25d0
        BRA_PRED         0, L25b4   # 0x25d4
L25d8:  C_ADD            R1, R2   # 0x25d8
        C_ADDI           R6, 1   # 0x25da
        SETP_NE_NP       P0, R0, R6, R2   # 0x25dc
        BRA_PRED         0, L2544   # 0x25e0
L25e4:  CHWIDTH_MULTI    41248, 0   # 0x25e4
        LD_LOCAL         R1, 60   # 0x25e8
        MOVI             R2, 0   # 0x25ec
        CALL             R14, 129505   # 0x25f0
        C_MOV            R2, R1   # 0x25f4
        LD_LOCAL         R1, 64   # 0x25f6
        CALL             R14, 129500   # 0x25fa
        C_MOV            R2, R1   # 0x25fe
        C_MOV            R1, R10   # 0x2600
        CALL             R14, 129496   # 0x2602
        C_MOV            R2, R1   # 0x2606
        C_MOV            R1, R8   # 0x2608
        CALL             R14, 129492   # 0x260a
        C_MOV            R2, R5   # 0x260e
        CALL             R14, 129489   # 0x2610
        LD_LOCAL         R14, 48   # 0x2614
        LD_LOCAL         R13, 92   # 0x2618
        LD_LOCAL         R12, 88   # 0x261c
        LD_LOCAL         R11, 84   # 0x2620
        LD_LOCAL         R10, 80   # 0x2624
        LD_LOCAL         R9, 76   # 0x2628
        LD_LOCAL         R8, 72   # 0x262c
        C_RET            224   # 0x2630
        CHWIDTH_MULTI    7, 1   # 0x2632
        XOR              R0, R2, R1, R0   # 0x2636
        CHWIDTH_MULTI    7, 0   # 0x263a
        C_ANDI           R0, 1   # 0x263e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2640
        MOVI             R0, 40961   # 0x2644
        C_MOV            R7, R0   # 0x2648
        SHRI             R0, R2, 1   # 0x264a
        C_CHWIDTH        R2, 1   # 0x264e
        XOR              R2, R0, R7, R0   # 0x2650
        C_CHWIDTH        R2, 0   # 0x2654
        MOV_P            R0, 0, R2, R0, R0   # 0x2656
        C_CHWIDTH        R0, 1   # 0x265a
        SHRI             R2, R1, 1   # 0x265c
        C_CHWIDTH        R2, 1   # 0x2660
        XOR              R2, R2, R0, R0   # 0x2662
        CHWIDTH_MULTI    5, 0   # 0x2666
        C_ANDI           R2, 1   # 0x266a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x266c
        C_CHWIDTH        R2, 1   # 0x2670
        SHRI             R0, R0, 1   # 0x2672
        XOR              R2, R0, R7, R0   # 0x2676
        C_CHWIDTH        R2, 0   # 0x267a
        SEL              R0, 0, R2, R0, R0   # 0x267c
        C_CHWIDTH        R0, 1   # 0x2680
        SHRI             R2, R1, 2   # 0x2682
        C_CHWIDTH        R2, 1   # 0x2686
        XOR              R2, R2, R0, R0   # 0x2688
        CHWIDTH_MULTI    5, 0   # 0x268c
        C_ANDI           R2, 1   # 0x2690
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2692
        C_CHWIDTH        R2, 1   # 0x2696
        SHRI             R0, R0, 1   # 0x2698
        XOR              R2, R0, R7, R0   # 0x269c
        C_CHWIDTH        R2, 0   # 0x26a0
        SEL              R0, 0, R2, R0, R0   # 0x26a2
        C_CHWIDTH        R0, 1   # 0x26a6
        SHRI             R2, R1, 3   # 0x26a8
        C_CHWIDTH        R2, 1   # 0x26ac
        XOR              R2, R2, R0, R0   # 0x26ae
        CHWIDTH_MULTI    5, 0   # 0x26b2
        C_ANDI           R2, 1   # 0x26b6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26b8
        C_CHWIDTH        R2, 1   # 0x26bc
        SHRI             R0, R0, 1   # 0x26be
        XOR              R2, R0, R7, R0   # 0x26c2
        C_CHWIDTH        R2, 0   # 0x26c6
        SEL              R0, 0, R2, R0, R0   # 0x26c8
        C_CHWIDTH        R0, 1   # 0x26cc
        SHRI             R2, R1, 4   # 0x26ce
        C_CHWIDTH        R2, 1   # 0x26d2
        XOR              R2, R2, R0, R0   # 0x26d4
        CHWIDTH_MULTI    5, 0   # 0x26d8
        C_ANDI           R2, 1   # 0x26dc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x26de
        C_CHWIDTH        R2, 1   # 0x26e2
        SHRI             R0, R0, 1   # 0x26e4
        XOR              R2, R0, R7, R0   # 0x26e8
        C_CHWIDTH        R2, 0   # 0x26ec
        SEL              R0, 0, R2, R0, R0   # 0x26ee
        C_CHWIDTH        R0, 1   # 0x26f2
        SHRI             R2, R1, 5   # 0x26f4
        C_CHWIDTH        R2, 1   # 0x26f8
        XOR              R2, R2, R0, R0   # 0x26fa
        CHWIDTH_MULTI    5, 0   # 0x26fe
        C_ANDI           R2, 1   # 0x2702
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2704
        C_CHWIDTH        R2, 1   # 0x2708
        SHRI             R0, R0, 1   # 0x270a
        XOR              R2, R0, R7, R0   # 0x270e
        C_CHWIDTH        R2, 0   # 0x2712
        SEL              R0, 0, R2, R0, R0   # 0x2714
        C_CHWIDTH        R0, 1   # 0x2718
        SHRI             R2, R1, 6   # 0x271a
        C_CHWIDTH        R2, 1   # 0x271e
        XOR              R2, R2, R0, R0   # 0x2720
        CHWIDTH_MULTI    5, 0   # 0x2724
        C_ANDI           R2, 1   # 0x2728
        SETP_NE_NPI      P0, R0, R2, 0   # 0x272a
        C_CHWIDTH        R2, 1   # 0x272e
        SHRI             R0, R0, 1   # 0x2730
        XOR              R2, R0, R7, R0   # 0x2734
        C_CHWIDTH        R2, 0   # 0x2738
        SEL              R0, 0, R2, R0, R0   # 0x273a
        MOVI             R2, 128   # 0x273e
        C_CHWIDTH        R2, 1   # 0x2742
        AND              R2, R1, R2, R0   # 0x2744
        C_CHWIDTH        R2, 0   # 0x2748
        SHRI             R2, R2, 7   # 0x274a
        ANDI             R3, R0, 1   # 0x274e
        C_CHWIDTH        R0, 1   # 0x2752
        C_CHWIDTH        R0, 0   # 0x2754
        SETP_EQ_NP       P0, R0, R2, R3   # 0x2756
        C_CHWIDTH        R2, 1   # 0x275a
        SHRI             R0, R0, 1   # 0x275c
        XOR              R2, R0, R7, R0   # 0x2760
        C_CHWIDTH        R2, 0   # 0x2764
        MOV_P            R2, 0, R0, R0, R0   # 0x2766
        C_CHWIDTH        R2, 1   # 0x276a
        SHRI             R0, R1, 8   # 0x276c
        C_CHWIDTH        R0, 1   # 0x2770
        XOR              R0, R2, R0, R0   # 0x2772
        CHWIDTH_MULTI    5, 0   # 0x2776
        C_ANDI           R0, 1   # 0x277a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x277c
        SHRI             R0, R2, 1   # 0x2780
        C_CHWIDTH        R2, 1   # 0x2784
        XOR              R2, R0, R7, R0   # 0x2786
        C_CHWIDTH        R2, 0   # 0x278a
        SEL              R0, 0, R2, R0, R0   # 0x278c
        C_CHWIDTH        R0, 1   # 0x2790
        SHRI             R2, R1, 9   # 0x2792
        C_CHWIDTH        R2, 1   # 0x2796
        XOR              R2, R2, R0, R0   # 0x2798
        CHWIDTH_MULTI    5, 0   # 0x279c
        C_ANDI           R2, 1   # 0x27a0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27a2
        C_CHWIDTH        R2, 1   # 0x27a6
        SHRI             R0, R0, 1   # 0x27a8
        XOR              R2, R0, R7, R0   # 0x27ac
        C_CHWIDTH        R2, 0   # 0x27b0
        SEL              R0, 0, R2, R0, R0   # 0x27b2
        C_CHWIDTH        R0, 1   # 0x27b6
        SHRI             R2, R1, 10   # 0x27b8
        C_CHWIDTH        R2, 1   # 0x27bc
        XOR              R2, R2, R0, R0   # 0x27be
        CHWIDTH_MULTI    5, 0   # 0x27c2
        C_ANDI           R2, 1   # 0x27c6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27c8
        C_CHWIDTH        R2, 1   # 0x27cc
        SHRI             R0, R0, 1   # 0x27ce
        XOR              R2, R0, R7, R0   # 0x27d2
        C_CHWIDTH        R2, 0   # 0x27d6
        SEL              R0, 0, R2, R0, R0   # 0x27d8
        C_CHWIDTH        R0, 1   # 0x27dc
        SHRI             R2, R1, 11   # 0x27de
        C_CHWIDTH        R2, 1   # 0x27e2
        XOR              R2, R2, R0, R0   # 0x27e4
        CHWIDTH_MULTI    5, 0   # 0x27e8
        C_ANDI           R2, 1   # 0x27ec
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27ee
        C_CHWIDTH        R2, 1   # 0x27f2
        SHRI             R0, R0, 1   # 0x27f4
        XOR              R2, R0, R7, R0   # 0x27f8
        C_CHWIDTH        R2, 0   # 0x27fc
        SEL              R0, 0, R2, R0, R0   # 0x27fe
        C_CHWIDTH        R0, 1   # 0x2802
        SHRI             R2, R1, 12   # 0x2804
        C_CHWIDTH        R2, 1   # 0x2808
        XOR              R2, R2, R0, R0   # 0x280a
        CHWIDTH_MULTI    5, 0   # 0x280e
        C_ANDI           R2, 1   # 0x2812
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2814
        C_CHWIDTH        R2, 1   # 0x2818
        SHRI             R0, R0, 1   # 0x281a
        XOR              R2, R0, R7, R0   # 0x281e
        C_CHWIDTH        R2, 0   # 0x2822
        SEL              R0, 0, R2, R0, R0   # 0x2824
        C_CHWIDTH        R0, 1   # 0x2828
        SHRI             R2, R1, 13   # 0x282a
        C_CHWIDTH        R2, 1   # 0x282e
        XOR              R2, R2, R0, R0   # 0x2830
        CHWIDTH_MULTI    5, 0   # 0x2834
        C_ANDI           R2, 1   # 0x2838
        SETP_NE_NPI      P0, R0, R2, 0   # 0x283a
        C_CHWIDTH        R2, 1   # 0x283e
        SHRI             R0, R0, 1   # 0x2840
        XOR              R2, R0, R7, R0   # 0x2844
        C_CHWIDTH        R2, 0   # 0x2848
        SEL              R0, 0, R2, R0, R0   # 0x284a
        C_CHWIDTH        R0, 1   # 0x284e
        SHRI             R2, R1, 14   # 0x2850
        C_CHWIDTH        R2, 1   # 0x2854
        XOR              R2, R2, R0, R0   # 0x2856
        CHWIDTH_MULTI    5, 0   # 0x285a
        C_ANDI           R2, 1   # 0x285e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2860
        C_CHWIDTH        R2, 1   # 0x2864
        SHRI             R0, R0, 1   # 0x2866
        XOR              R2, R0, R7, R0   # 0x286a
        C_CHWIDTH        R2, 0   # 0x286e
        SEL              R0, 0, R2, R0, R0   # 0x2870
        SHRI             R1, R1, 15   # 0x2874
        ANDI             R2, R0, 1   # 0x2878
        C_CHWIDTH        R0, 1   # 0x287c
        C_CHWIDTH        R0, 0   # 0x287e
        SETP_EQ_NP       P0, R0, R1, R2   # 0x2880
        C_CHWIDTH        R1, 1   # 0x2884
        SHRI             R0, R0, 1   # 0x2886
        XOR              R1, R0, R7, R0   # 0x288a
        C_CHWIDTH        R1, 0   # 0x288e
        MOV_P            R1, 0, R0, R0, R0   # 0x2890
        MOVI             R0, 65535   # 0x2894
        C_AND            R1, R0   # 0x2898
        C_RET            224   # 0x289a
        MOVI             R15, 2   # 0x289c
        LD_GLOBAL        R15, R15, 24   # 0x28a0
        SRD              R0, 3   # 0x28a4
        C_ADD            R15, R0   # 0x28a6
        ST_LOCAL         R8, 196   # 0x28a8
        C_CHWIDTH        R8, 1   # 0x28ac
        ST_LOCAL         R9, 200   # 0x28ae
        ST_LOCAL         R10, 204   # 0x28b2
        ST_LOCAL         R11, 208   # 0x28b6
        ST_LOCAL         R12, 212   # 0x28ba
        ST_LOCAL         R13, 216   # 0x28be
        ST_LOCAL         R14, 184   # 0x28c2
        ST_LOCAL         R2, 120   # 0x28c6
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x28ca
        SHLI             R0, R0, 16   # 0x28ce
        LD_GLOBAL_IDX    R5, R1, R2, 0, 56   # 0x28d2
        SHRI             R4, R5, 16   # 0x28d6
        OR               R6, R0, R4, R0   # 0x28da
        MOVI             R0, 65535   # 0x28de
        AND              R7, R5, R0, R0   # 0x28e2
        ST_LOCAL         R1, 104   # 0x28e6
        SZ_GLOBAL_LD_U16 R8, R1, R2, 0, 4   # 0x28ea
        MOVI             R2, 0   # 0x28ee
        C_MOV            R14, R3   # 0x28f2
        C_CHWIDTH        R14, 1   # 0x28f4
        CVT_SEXT         R3, R8, R0, R0   # 0x28f6
        SETP_LT_NPI      P0, R0, R3, 1   # 0x28fa
        BRA_PRED         0, L2c30   # 0x28fe
        C_CHWIDTH        R14, 0   # 0x2902
        C_MOV            R12, R7   # 0x2904
        C_CHWIDTH        R7, 1   # 0x2906
        C_MOV            R1, R6   # 0x2908
        ADDI             R7, R8, 255   # 0x290a
        CHWIDTH_MULTI    384, 0   # 0x290e
        ST_LOCAL         R7, 128   # 0x2912
        MOVI             R4, 1   # 0x2916
        C_MOV            R7, R4   # 0x291a
        ST_LOCAL         R7, 108   # 0x291c
        MOVI             R4, 255   # 0x2920
        C_MOV            R6, R2   # 0x2924
        ST_LOCAL         R2, 96   # 0x2926
        ST_LOCAL         R2, 116   # 0x292a
        ST_LOCAL         R14, 124   # 0x292e
        C_MOV            R5, R14   # 0x2932
        C_CHWIDTH        R5, 1   # 0x2934
        ST_LOCAL         R8, 100   # 0x2936
        ST_LOCAL         R4, 112   # 0x293a
L293e:  C_CHWIDTH        R11, 0   # 0x293e
        C_MOV            R11, R1   # 0x2940
        SHLI             R7, R11, 16   # 0x2942
        C_MOV            R9, R12   # 0x2946
        AND              R14, R7, R9, R0   # 0x2948
        ADD              R8, R7, R9, R0   # 0x294c
        C_OR             R7, R9   # 0x2950
        C_ANDN           R7, R8   # 0x2952
        C_OR             R7, R14   # 0x2954
        SHRI             R7, R7, 31   # 0x2956
        SHRI             R14, R11, 16   # 0x295a
        C_ADD            R7, R14   # 0x295e
        OR               R10, R8, R7, R0   # 0x2960
        CVT_SEXT         R7, R5, R0, R0   # 0x2964
        MOVI48           R3, 4294967295   # 0x2968
        SETP_LT_NP       P0, R0, R3, R7   # 0x296e
        BRA_PRED         4, L29d2   # 0x2972
        MOVI             R8, 0   # 0x2976
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x297a
        BRA_PRED         0, L2a32   # 0x297e
        C_CHWIDTH        R5, 0   # 0x2982
        C_MOV            R11, R1   # 0x2984
        C_MOV            R9, R12   # 0x2986
L2988:  LD_GLOBAL_IDX    R7, R11, R9, 0, 8   # 0x2988
        LD_GLOBAL_IDX    R14, R11, R9, 0, 12   # 0x298c
        SHLI             R14, R14, 16   # 0x2990
        SHRI             R3, R7, 16   # 0x2994
        C_OR             R3, R14   # 0x2998
        C_CHWIDTH        R14, 1   # 0x299a
        C_AND            R7, R0   # 0x299c
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 2   # 0x299e
        C_CHWIDTH        R14, 0   # 0x29a2
        SETP_EQ_NP       P0, R0, R14, R5   # 0x29a4
        BRA_PRED         0, L2a40   # 0x29a8
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x29ac
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x29b0
        SHRI             R14, R7, 16   # 0x29b4
        SHLI             R9, R3, 16   # 0x29b8
        OR               R11, R9, R14, R0   # 0x29bc
        C_AND            R3, R0   # 0x29c0
        C_OR             R3, R7   # 0x29c2
        AND              R9, R7, R0, R0   # 0x29c4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x29c8
        BRA_PRED         4, L2988   # 0x29cc
        C_BRA            L2a32   # 0x29d0
L29d2:  MOVI             R8, 0   # 0x29d2
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x29d6
        BRA_PRED         0, L2a32   # 0x29da
L29de:  LD_GLOBAL_IDX    R3, R11, R9, 0, 8   # 0x29de
        LD_GLOBAL_IDX    R7, R11, R9, 0, 12   # 0x29e2
        SHLI             R7, R7, 16   # 0x29e6
        SHRI             R14, R3, 16   # 0x29ea
        C_OR             R7, R14   # 0x29ee
        C_CHWIDTH        R14, 1   # 0x29f0
        C_AND            R3, R0   # 0x29f2
        SZ_GLOBAL_LD_U16 R14, R7, R3, 0, 0   # 0x29f4
        C_CHWIDTH        R3, 1   # 0x29f8
        XOR              R14, R14, R2, R0   # 0x29fa
        AND              R3, R14, R4, R0   # 0x29fe
        C_CHWIDTH        R3, 0   # 0x2a02
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2a04
        BRA_PRED         0, L2a40   # 0x2a08
        C_CHWIDTH        R14, 0   # 0x2a0c
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2a0e
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2a12
        SHRI             R14, R7, 16   # 0x2a16
        SHLI             R9, R3, 16   # 0x2a1a
        OR               R11, R9, R14, R0   # 0x2a1e
        C_AND            R3, R0   # 0x2a22
        C_OR             R3, R7   # 0x2a24
        AND              R9, R7, R0, R0   # 0x2a26
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2a2a
        BRA_PRED         0, L29de   # 0x2a2e
L2a32:  MOVI             R9, 0   # 0x2a32
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a36
        BRA_PRED         0, L2aa8   # 0x2a3a
        C_BRA            L2a4c   # 0x2a3e
L2a40:  C_CHWIDTH        R14, 0   # 0x2a40
        C_MOV            R8, R11   # 0x2a42
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2a44
        BRA_PRED         0, L2aa8   # 0x2a48
L2a4c:  MOVI             R10, 0   # 0x2a4c
        MOVI             R14, 0   # 0x2a50
L2a54:  C_MOV            R4, R12   # 0x2a54
        C_MOV            R11, R1   # 0x2a56
        SHLI             R3, R10, 16   # 0x2a58
        AND              R7, R3, R14, R0   # 0x2a5c
        ADD              R1, R3, R14, R0   # 0x2a60
        C_OR             R3, R14   # 0x2a64
        C_ANDN           R3, R1   # 0x2a66
        C_OR             R3, R7   # 0x2a68
        SHRI             R3, R3, 31   # 0x2a6a
        SHRI             R7, R10, 16   # 0x2a6e
        C_ADD            R3, R7   # 0x2a72
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x2a74
        ST_GLOBAL_IDX    R1, R11, R4, 0, 0   # 0x2a78
        LD_GLOBAL_IDX    R14, R11, R4, 0, 4   # 0x2a7c
        ST_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2a80
        SHRI             R3, R7, 16   # 0x2a84
        SHLI             R10, R14, 16   # 0x2a88
        OR               R1, R10, R3, R0   # 0x2a8c
        AND              R3, R14, R0, R0   # 0x2a90
        C_OR             R3, R7   # 0x2a94
        AND              R12, R7, R0, R0   # 0x2a96
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2a9a
        C_MOV            R10, R11   # 0x2a9e
        C_MOV            R14, R4   # 0x2aa0
        BRA_PRED         0, L2a54   # 0x2aa2
        C_BRA            L2ab0   # 0x2aa6
L2aa8:  MOVI             R11, 0   # 0x2aa8
        MOVI             R4, 0   # 0x2aac
L2ab0:  C_MOV            R12, R4   # 0x2ab0
        C_MOV            R1, R11   # 0x2ab2
        SHLI             R3, R8, 16   # 0x2ab4
        AND              R7, R3, R9, R0   # 0x2ab8
        ADD              R14, R3, R9, R0   # 0x2abc
        C_OR             R3, R9   # 0x2ac0
        C_ANDN           R3, R14   # 0x2ac2
        C_OR             R3, R7   # 0x2ac4
        SHRI             R3, R3, 31   # 0x2ac6
        SHRI             R7, R8, 16   # 0x2aca
        C_ADD            R3, R7   # 0x2ace
        C_OR             R3, R14   # 0x2ad0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2ad2
        BRA_PRED         0, L2b30   # 0x2ad6
        C_CHWIDTH        R11, 1   # 0x2ada
        C_MOV            R7, R1   # 0x2adc
        C_MOV            R4, R12   # 0x2ade
        LD_GLOBAL_IDX    R3, R7, R4, 0, 0   # 0x2ae0
        LD_GLOBAL_IDX    R7, R7, R4, 0, 4   # 0x2ae4
        SHLI             R7, R7, 16   # 0x2ae8
        SHRI             R14, R3, 16   # 0x2aec
        C_OR             R7, R14   # 0x2af0
        C_AND            R3, R0   # 0x2af2
        LD_GLOBAL_IDX    R14, R7, R3, 0, 8   # 0x2af4
        LD_GLOBAL_IDX    R3, R7, R3, 0, 12   # 0x2af8
        SHLI             R3, R3, 16   # 0x2afc
        SHRI             R7, R14, 16   # 0x2b00
        C_OR             R3, R7   # 0x2b04
        AND              R7, R14, R0, R0   # 0x2b06
        C_CHWIDTH        R14, 1   # 0x2b0a
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 0   # 0x2b0c
        C_CHWIDTH        R14, 0   # 0x2b10
        SHRI             R3, R14, 8   # 0x2b12
        LD_LOCAL         R14, 108   # 0x2b16
        AND              R11, R3, R14, R0   # 0x2b1a
        LD_LOCAL         R14, 116   # 0x2b1e
        C_CHWIDTH        R14, 1   # 0x2b22
        ADDI             R14, R14, 1   # 0x2b24
        C_CHWIDTH        R14, 0   # 0x2b28
        ST_LOCAL         R14, 116   # 0x2b2a
        C_BRA            L2bca   # 0x2b2e
L2b30:  CHWIDTH_MULTI    3072, 1   # 0x2b30
        LD_GLOBAL_IDX    R3, R8, R9, 0, 12   # 0x2b34
        SHLI             R3, R3, 16   # 0x2b38
        LD_GLOBAL_IDX    R7, R8, R9, 0, 8   # 0x2b3c
        SHRI             R14, R7, 16   # 0x2b40
        C_OR             R3, R14   # 0x2b44
        C_AND            R7, R0   # 0x2b46
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 0   # 0x2b48
        C_CHWIDTH        R10, 0   # 0x2b4c
        LD_GLOBAL_IDX    R14, R8, R9, 0, 4   # 0x2b4e
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x2b52
        SHRI             R3, R10, 9   # 0x2b56
        C_CHWIDTH        R3, 1   # 0x2b5a
        AND              R3, R10, R3, R0   # 0x2b5c
        AND              R10, R14, R0, R0   # 0x2b60
        C_OR             R10, R7   # 0x2b64
        LD_LOCAL         R4, 108   # 0x2b66
        AND              R11, R3, R4, R0   # 0x2b6a
        C_CHWIDTH        R3, 0   # 0x2b6e
        LD_LOCAL         R3, 96   # 0x2b70
        C_CHWIDTH        R3, 1   # 0x2b74
        ADDI             R3, R3, 1   # 0x2b76
        C_CHWIDTH        R3, 0   # 0x2b7a
        ST_LOCAL         R3, 96   # 0x2b7c
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b80
        BRA_PRED         0, L2bca   # 0x2b84
        SHRI             R3, R7, 16   # 0x2b88
        SHLI             R14, R14, 16   # 0x2b8c
        C_OR             R3, R14   # 0x2b90
        C_AND            R7, R0   # 0x2b92
        LD_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2b94
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 4   # 0x2b98
        ST_GLOBAL_IDX    R10, R8, R9, 0, 4   # 0x2b9c
        ST_GLOBAL_IDX    R14, R8, R9, 0, 0   # 0x2ba0
        C_MOV            R9, R1   # 0x2ba4
        C_MOV            R4, R12   # 0x2ba6
        LD_GLOBAL_IDX    R14, R9, R4, 0, 0   # 0x2ba8
        SZ_GLOBAL_LD_U16 R8, R9, R4, 0, 4   # 0x2bac
        ST_GLOBAL_IDX    R8, R3, R7, 0, 4   # 0x2bb0
        ST_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2bb4
        SHRI             R14, R3, 16   # 0x2bb8
        ST_GLOBAL_IDX    R14, R9, R4, 0, 4   # 0x2bbc
        SHLI             R3, R3, 16   # 0x2bc0
        C_OR             R3, R7   # 0x2bc4
        ST_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x2bc6
L2bca:  CHWIDTH_MULTI    108, 1   # 0x2bca
        ADD              R6, R11, R6, R0   # 0x2bce
        C_MOV            R14, R0   # 0x2bd2
        XOR              R3, R5, R14, R0   # 0x2bd4
        C_CHWIDTH        R3, 0   # 0x2bd8
        SHRI             R3, R3, 15   # 0x2bda
        ADD              R5, R5, R3, R0   # 0x2bde
        ADDI             R2, R2, 1   # 0x2be2
        C_CHWIDTH        R2, 0   # 0x2be6
        LD_LOCAL         R8, 100   # 0x2be8
        SETP_NE_NP       P0, R0, R2, R8   # 0x2bec
        LD_LOCAL         R4, 112   # 0x2bf0
        BRA_PRED         0, L293e   # 0x2bf4
        C_CHWIDTH        R5, 0   # 0x2bf8
        C_CHWIDTH        R2, 1   # 0x2bfa
        MOVI             R0, 255   # 0x2bfc
        LD_LOCAL         R14, 128   # 0x2c00
        AND              R2, R14, R0, R0   # 0x2c04
        C_CHWIDTH        R2, 0   # 0x2c08
        LD_LOCAL         R0, 96   # 0x2c0a
        SHLI             R0, R0, 2   # 0x2c0e
        LD_LOCAL         R14, 116   # 0x2c12
        C_CHWIDTH        R14, 1   # 0x2c16
        SUB              R14, R0, R14, R0   # 0x2c18
        C_CHWIDTH        R0, 1   # 0x2c1c
        ADD              R0, R14, R6, R0   # 0x2c1e
        CHWIDTH_MULTI    16449, 0   # 0x2c22
        C_MOV            R6, R1   # 0x2c26
        C_MOV            R7, R12   # 0x2c28
        LD_LOCAL         R14, 124   # 0x2c2a
        C_BRA            L2c36   # 0x2c2e
L2c30:  C_CHWIDTH        R14, 0   # 0x2c30
        C_MOV            R5, R14   # 0x2c32
        C_MOV            R0, R2   # 0x2c34
L2c36:  C_CHWIDTH        R14, 1   # 0x2c36
        ST_LOCAL         R5, 188   # 0x2c38
        ST_LOCAL         R0, 180   # 0x2c3c
        CVT_SEXT         R0, R14, R0, R0   # 0x2c40
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2c44
        ST_LOCAL         R2, 192   # 0x2c48
        BRA_PRED         0, L3256   # 0x2c4c
        CHWIDTH_MULTI    18432, 0   # 0x2c50
        MOVI             R0, 1   # 0x2c54
        ST_LOCAL         R0, 168   # 0x2c58
        MOVI             R12, 65535   # 0x2c5c
        MOVI             R0, 128   # 0x2c60
        C_MOV            R14, R0   # 0x2c64
        ST_LOCAL         R14, 108   # 0x2c66
        MOVI             R0, 7   # 0x2c6a
        C_MOV            R14, R0   # 0x2c6e
        ST_LOCAL         R14, 128   # 0x2c70
        MOVI             R0, 15   # 0x2c74
        C_MOV            R14, R0   # 0x2c78
        ST_LOCAL         R14, 132   # 0x2c7a
        MOVI             R0, 127   # 0x2c7e
        C_MOV            R14, R0   # 0x2c82
        ST_LOCAL         R14, 112   # 0x2c84
        MOVI             R0, 65280   # 0x2c88
        C_MOV            R14, R0   # 0x2c8c
        ST_LOCAL         R14, 136   # 0x2c8e
L2c92:  MOVI             R5, 0   # 0x2c92
        MOVI             R10, 0   # 0x2c96
        MOVI             R11, 0   # 0x2c9a
        MOVI             R0, 0   # 0x2c9e
        ST_LOCAL         R0, 164   # 0x2ca2
        ST_LOCAL         R0, 160   # 0x2ca6
L2caa:  LD_LOCAL         R4, 168   # 0x2caa
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2cae
        BRA_PRED         0, L2cec   # 0x2cb2
        MOVI             R2, 0   # 0x2cb6
        C_MOV            R0, R6   # 0x2cba
        C_MOV            R1, R7   # 0x2cbc
L2cbe:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x2cbe
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x2cc2
        AND              R0, R3, R12, R0   # 0x2cc6
        C_OR             R0, R1   # 0x2cca
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ccc
        BRA_PRED         4, L2cf6   # 0x2cd0
        SHRI             R0, R1, 16   # 0x2cd4
        SHLI             R3, R3, 16   # 0x2cd8
        C_OR             R0, R3   # 0x2cdc
        C_AND            R1, R12   # 0x2cde
        C_ADDI           R2, 1   # 0x2ce0
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2ce2
        BRA_PRED         4, L2cbe   # 0x2ce6
        C_BRA            L2d02   # 0x2cea
L2cec:  MOVI             R4, 0   # 0x2cec
        C_MOV            R0, R6   # 0x2cf0
        C_MOV            R1, R7   # 0x2cf2
        C_BRA            L2d02   # 0x2cf4
L2cf6:  MOVI             R0, 0   # 0x2cf6
        ADDI             R4, R2, 1   # 0x2cfa
        MOVI             R1, 0   # 0x2cfe
L2d02:  ST_LOCAL         R5, 176   # 0x2d02
        ADDI             R2, R5, 1   # 0x2d06
        ST_LOCAL         R2, 172   # 0x2d0a
        C_MOV            R9, R6   # 0x2d0e
        C_MOV            R13, R7   # 0x2d10
        C_MOV            R6, R0   # 0x2d12
        C_MOV            R7, R1   # 0x2d14
        LD_LOCAL         R0, 168   # 0x2d16
        ST_LOCAL         R0, 100   # 0x2d1a
L2d1e:  MOVI             R0, 0   # 0x2d1e
        SETP_LT_NP       P0, R0, R0, R4   # 0x2d22
        BRA_PRED         0, L2d5c   # 0x2d26
        SHLI             R0, R6, 16   # 0x2d2a
        AND              R1, R0, R7, R0   # 0x2d2e
        ADD              R2, R0, R7, R0   # 0x2d32
        C_OR             R0, R7   # 0x2d36
        C_ANDN           R0, R2   # 0x2d38
        C_OR             R0, R1   # 0x2d3a
        SHRI             R0, R0, 31   # 0x2d3c
        SHRI             R1, R6, 16   # 0x2d40
        C_ADD            R0, R1   # 0x2d44
        C_OR             R0, R2   # 0x2d46
        LD_LOCAL         R1, 100   # 0x2d48
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2d4c
        BRA_PRED         0, L3216   # 0x2d50
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d54
        BRA_PRED         0, L3216   # 0x2d58
L2d5c:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2d5c
        BRA_PRED         4, L2e9c   # 0x2d60
        LD_LOCAL         R0, 100   # 0x2d64
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2d68
        BRA_PRED         0, L2ed2   # 0x2d6c
        SHLI             R0, R6, 16   # 0x2d70
        AND              R1, R0, R7, R0   # 0x2d74
        ADD              R2, R0, R7, R0   # 0x2d78
        C_OR             R0, R7   # 0x2d7c
        C_ANDN           R0, R2   # 0x2d7e
        C_OR             R0, R1   # 0x2d80
        SHRI             R0, R0, 31   # 0x2d82
        SHRI             R1, R6, 16   # 0x2d86
        C_ADD            R0, R1   # 0x2d8a
        C_OR             R0, R2   # 0x2d8c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2d8e
        BRA_PRED         4, L2ed2   # 0x2d92
        LD_GLOBAL_IDX    R3, R6, R7, 0, 8   # 0x2d96
        ST_LOCAL         R7, 116   # 0x2d9a
        LD_GLOBAL_IDX    R5, R6, R7, 0, 12   # 0x2d9e
        LD_GLOBAL_IDX    R0, R9, R13, 0, 8   # 0x2da2
        LD_GLOBAL_IDX    R1, R9, R13, 0, 12   # 0x2da6
        SHLI             R1, R1, 16   # 0x2daa
        SHRI             R2, R0, 16   # 0x2dae
        C_OR             R1, R2   # 0x2db2
        AND              R2, R0, R12, R0   # 0x2db4
        CHWIDTH_MULTI    4097, 1   # 0x2db8
        SZ_GLOBAL_LD_U16 R12, R1, R2, 0, 0   # 0x2dbc
        LD_LOCAL         R7, 108   # 0x2dc0
        AND              R0, R12, R7, R0   # 0x2dc4
        C_CHWIDTH        R0, 0   # 0x2dc8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dca
        ST_LOCAL         R4, 96   # 0x2dce
        BRA_PRED         4, L2ef8   # 0x2dd2
        C_CHWIDTH        R0, 1   # 0x2dd6
        ST_LOCAL         R2, 152   # 0x2dd8
        ST_LOCAL         R1, 148   # 0x2ddc
        ST_LOCAL         R5, 144   # 0x2de0
        ST_LOCAL         R3, 140   # 0x2de4
        LD_LOCAL         R14, 128   # 0x2de8
        AND              R0, R12, R14, R0   # 0x2dec
        CHWIDTH_MULTI    4097, 0   # 0x2df0
        SHRI             R1, R12, 3   # 0x2df4
        C_CHWIDTH        R1, 1   # 0x2df8
        LD_LOCAL         R14, 132   # 0x2dfa
        AND              R1, R1, R14, R0   # 0x2dfe
        C_CHWIDTH        R1, 0   # 0x2e02
        MULI             R1, R1, 17   # 0x2e04
        C_MOV            R3, R1   # 0x2e08
        C_CHWIDTH        R3, 1   # 0x2e0a
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2e0c
        BRA_PRED         0, L2f04   # 0x2e10
        C_CHWIDTH        R8, 0   # 0x2e14
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e16
        C_MOV            R4, R12   # 0x2e1a
        BRA_PRED         0, L2f4c   # 0x2e1c
        C_CHWIDTH        R3, 0   # 0x2e20
        ST_LOCAL         R13, 156   # 0x2e22
        ST_LOCAL         R6, 124   # 0x2e26
        MOVI             R1, 34   # 0x2e2a
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2e2e
        SEL              R6, 0, R3, R1, R0   # 0x2e32
        LD_LOCAL         R13, 104   # 0x2e36
        LD_LOCAL         R8, 120   # 0x2e3a
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2e3e
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2e42
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2e46
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2e4a
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2e4e
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2e52
        ST_GLOBAL        R3, R15, 32   # 0x2e56
        SHLI             R2, R2, 16   # 0x2e5a
        SHRI             R3, R0, 16   # 0x2e5e
        C_OR             R2, R3   # 0x2e62
        MOVI             R3, 65535   # 0x2e64
        C_AND            R3, R0   # 0x2e68
        CALL             R14, 127405   # 0x2e6a
        C_CHWIDTH        R0, 1   # 0x2e6e
        MOVI             R15, 2   # 0x2e70
        LD_GLOBAL        R15, R15, 24   # 0x2e74
        SRD              R3, 3   # 0x2e78
        C_ADD            R15, R3   # 0x2e7a
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2e7c
        C_CHWIDTH        R0, 0   # 0x2e80
        C_MOV            R4, R1   # 0x2e82
        C_CHWIDTH        R4, 1   # 0x2e84
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e86
        BRA_PRED         0, L2e92   # 0x2e8a
        SZ_GLOBAL_ST_16  R4, R13, R8, 0, 102   # 0x2e8e
L2e92:  LD_LOCAL         R6, 124   # 0x2e92
        LD_LOCAL         R13, 156   # 0x2e96
        C_BRA            L2f4c   # 0x2e9a
L2e9c:  LD_GLOBAL_IDX    R1, R6, R7, 0, 0   # 0x2e9c
        LD_GLOBAL_IDX    R0, R6, R7, 0, 4   # 0x2ea0
        SHLI             R0, R0, 16   # 0x2ea4
        SHRI             R2, R1, 16   # 0x2ea8
        C_OR             R0, R2   # 0x2eac
        AND              R2, R1, R12, R0   # 0x2eae
        MOVI             R1, 0   # 0x2eb2
        ST_LOCAL         R1, 96   # 0x2eb6
        LD_LOCAL         R1, 100   # 0x2eba
        ADDI             R1, R1, -1   # 0x2ebe
        ST_LOCAL         R1, 100   # 0x2ec2
        C_MOV            R1, R9   # 0x2ec6
        C_MOV            R3, R13   # 0x2ec8
        C_MOV            R4, R6   # 0x2eca
        C_MOV            R5, R7   # 0x2ecc
        BRA              L31aa   # 0x2ece
L2ed2:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x2ed2
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x2ed6
        SHLI             R1, R1, 16   # 0x2eda
        SHRI             R2, R0, 16   # 0x2ede
        C_OR             R1, R2   # 0x2ee2
        AND              R3, R0, R12, R0   # 0x2ee4
        ADDI             R4, R4, -1   # 0x2ee8
        ST_LOCAL         R4, 96   # 0x2eec
        C_MOV            R0, R6   # 0x2ef0
        C_MOV            R2, R7   # 0x2ef2
        BRA              L31a6   # 0x2ef4
L2ef8:  C_CHWIDTH        R2, 1   # 0x2ef8
        LD_LOCAL         R14, 112   # 0x2efa
        AND              R2, R12, R14, R0   # 0x2efe
        C_BRA            L2faa   # 0x2f02
L2f04:  CHWIDTH_MULTI    264, 0   # 0x2f04
        ST_LOCAL         R6, 124   # 0x2f08
        LD_LOCAL         R1, 104   # 0x2f0c
        LD_LOCAL         R8, 120   # 0x2f10
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x2f14
        ADDI             R2, R8, 64   # 0x2f18
        CALL             R14, 128640   # 0x2f1c
        C_CHWIDTH        R0, 1   # 0x2f20
        MOVI             R15, 2   # 0x2f22
        LD_GLOBAL        R15, R15, 24   # 0x2f26
        SRD              R3, 3   # 0x2f2a
        C_ADD            R15, R3   # 0x2f2c
        LD_LOCAL         R3, 104   # 0x2f2e
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x2f32
        C_CHWIDTH        R0, 0   # 0x2f36
        C_MOV            R4, R1   # 0x2f38
        C_CHWIDTH        R4, 1   # 0x2f3a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2f3c
        BRA_PRED         0, L2f48   # 0x2f40
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x2f44
L2f48:  LD_LOCAL         R6, 124   # 0x2f48
L2f4c:  CHWIDTH_MULTI    24, 0   # 0x2f4c
        LD_LOCAL         R5, 120   # 0x2f50
        LD_LOCAL         R8, 104   # 0x2f54
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x2f58
        C_MOV            R1, R4   # 0x2f5c
        CALL             R14, 129896   # 0x2f5e
        C_CHWIDTH        R2, 1   # 0x2f62
        MOVI             R15, 2   # 0x2f64
        LD_GLOBAL        R15, R15, 24   # 0x2f68
        SRD              R3, 3   # 0x2f6c
        C_ADD            R15, R3   # 0x2f6e
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x2f70
        LD_LOCAL         R14, 112   # 0x2f74
        AND              R2, R4, R14, R0   # 0x2f78
        LD_LOCAL         R14, 136   # 0x2f7c
        C_CHWIDTH        R14, 1   # 0x2f80
        AND              R14, R12, R14, R0   # 0x2f82
        OR               R14, R14, R2, R0   # 0x2f86
        LD_LOCAL         R7, 108   # 0x2f8a
        OR               R14, R14, R7, R0   # 0x2f8e
        LD_LOCAL         R0, 148   # 0x2f92
        LD_LOCAL         R1, 152   # 0x2f96
        SZ_GLOBAL_ST_16  R14, R0, R1, 0, 0   # 0x2f9a
        LD_LOCAL         R4, 96   # 0x2f9e
        LD_LOCAL         R3, 140   # 0x2fa2
        LD_LOCAL         R5, 144   # 0x2fa6
L2faa:  C_CHWIDTH        R12, 1   # 0x2faa
        SHLI             R0, R5, 16   # 0x2fac
        SHRI             R1, R3, 16   # 0x2fb0
        C_OR             R1, R0   # 0x2fb4
        MOVI             R0, 65535   # 0x2fb6
        C_AND            R3, R0   # 0x2fba
        C_CHWIDTH        R0, 1   # 0x2fbc
        SZ_GLOBAL_LD_U16 R12, R1, R3, 0, 0   # 0x2fbe
        AND              R0, R12, R7, R0   # 0x2fc2
        C_CHWIDTH        R0, 0   # 0x2fc6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2fc8
        BRA_PRED         4, L3096   # 0x2fcc
        C_CHWIDTH        R0, 1   # 0x2fd0
        CHWIDTH_MULTI    16388, 0   # 0x2fd2
        ST_LOCAL         R3, 148   # 0x2fd6
        ST_LOCAL         R1, 144   # 0x2fda
        ST_LOCAL         R2, 140   # 0x2fde
        LD_LOCAL         R14, 128   # 0x2fe2
        AND              R0, R12, R14, R0   # 0x2fe6
        CHWIDTH_MULTI    4097, 0   # 0x2fea
        SHRI             R1, R12, 3   # 0x2fee
        C_CHWIDTH        R1, 1   # 0x2ff2
        LD_LOCAL         R14, 132   # 0x2ff4
        AND              R1, R1, R14, R0   # 0x2ff8
        C_CHWIDTH        R1, 0   # 0x2ffc
        MULI             R1, R1, 17   # 0x2ffe
        C_MOV            R3, R1   # 0x3002
        C_CHWIDTH        R3, 1   # 0x3004
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x3006
        BRA_PRED         0, L30a4   # 0x300a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x300e
        C_MOV            R4, R12   # 0x3012
        BRA_PRED         0, L30ec   # 0x3014
        CHWIDTH_MULTI    264, 0   # 0x3018
        ST_LOCAL         R9, 152   # 0x301c
        ST_LOCAL         R6, 124   # 0x3020
        MOVI             R1, 34   # 0x3024
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3028
        SEL              R6, 0, R3, R1, R0   # 0x302c
        LD_LOCAL         R9, 104   # 0x3030
        LD_LOCAL         R8, 120   # 0x3034
        SZ_GLOBAL_LD_U16 R5, R9, R8, 0, 2   # 0x3038
        SZ_GLOBAL_LD_U16 R4, R9, R8, 0, 0   # 0x303c
        LD_GLOBAL_IDX    R1, R9, R8, 0, 40   # 0x3040
        LD_GLOBAL_IDX    R0, R9, R8, 0, 32   # 0x3044
        LD_GLOBAL_IDX    R2, R9, R8, 0, 36   # 0x3048
        SZ_GLOBAL_LD_U16 R3, R9, R8, 0, 96   # 0x304c
        ST_GLOBAL        R3, R15, 32   # 0x3050
        SHLI             R2, R2, 16   # 0x3054
        SHRI             R3, R0, 16   # 0x3058
        C_OR             R2, R3   # 0x305c
        MOVI             R3, 65535   # 0x305e
        C_AND            R3, R0   # 0x3062
        CALL             R14, 127152   # 0x3064
        C_CHWIDTH        R0, 1   # 0x3068
        MOVI             R15, 2   # 0x306a
        LD_GLOBAL        R15, R15, 24   # 0x306e
        SRD              R3, 3   # 0x3072
        C_ADD            R15, R3   # 0x3074
        SZ_GLOBAL_LD_U16 R0, R9, R8, 0, 102   # 0x3076
        C_CHWIDTH        R0, 0   # 0x307a
        C_MOV            R4, R1   # 0x307c
        C_CHWIDTH        R4, 1   # 0x307e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3080
        BRA_PRED         0, L308c   # 0x3084
        SZ_GLOBAL_ST_16  R4, R9, R8, 0, 102   # 0x3088
L308c:  LD_LOCAL         R6, 124   # 0x308c
        LD_LOCAL         R9, 152   # 0x3090
        C_BRA            L30ec   # 0x3094
L3096:  C_CHWIDTH        R0, 1   # 0x3096
        C_CHWIDTH        R14, 0   # 0x3098
        LD_LOCAL         R14, 112   # 0x309a
        AND              R0, R12, R14, R0   # 0x309e
        C_BRA            L3146   # 0x30a2
L30a4:  CHWIDTH_MULTI    264, 0   # 0x30a4
        ST_LOCAL         R6, 124   # 0x30a8
        LD_LOCAL         R1, 104   # 0x30ac
        LD_LOCAL         R8, 120   # 0x30b0
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x30b4
        ADDI             R2, R8, 64   # 0x30b8
        CALL             R14, 128432   # 0x30bc
        C_CHWIDTH        R0, 1   # 0x30c0
        MOVI             R15, 2   # 0x30c2
        LD_GLOBAL        R15, R15, 24   # 0x30c6
        SRD              R3, 3   # 0x30ca
        C_ADD            R15, R3   # 0x30cc
        LD_LOCAL         R3, 104   # 0x30ce
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x30d2
        C_CHWIDTH        R0, 0   # 0x30d6
        C_MOV            R4, R1   # 0x30d8
        C_CHWIDTH        R4, 1   # 0x30da
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30dc
        BRA_PRED         0, L30e8   # 0x30e0
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x30e4
L30e8:  LD_LOCAL         R6, 124   # 0x30e8
L30ec:  CHWIDTH_MULTI    280, 0   # 0x30ec
        LD_LOCAL         R5, 120   # 0x30f0
        LD_LOCAL         R8, 104   # 0x30f4
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x30f8
        C_MOV            R1, R4   # 0x30fc
        CALL             R14, 129688   # 0x30fe
        C_CHWIDTH        R0, 1   # 0x3102
        MOVI             R15, 2   # 0x3104
        LD_GLOBAL        R15, R15, 24   # 0x3108
        SRD              R3, 3   # 0x310c
        C_ADD            R15, R3   # 0x310e
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x3110
        LD_LOCAL         R14, 112   # 0x3114
        AND              R0, R4, R14, R0   # 0x3118
        LD_LOCAL         R14, 136   # 0x311c
        C_CHWIDTH        R14, 1   # 0x3120
        AND              R14, R12, R14, R0   # 0x3122
        OR               R14, R14, R0, R0   # 0x3126
        LD_LOCAL         R7, 108   # 0x312a
        OR               R14, R14, R7, R0   # 0x312e
        LD_LOCAL         R1, 144   # 0x3132
        LD_LOCAL         R2, 148   # 0x3136
        SZ_GLOBAL_ST_16  R14, R1, R2, 0, 0   # 0x313a
        LD_LOCAL         R4, 96   # 0x313e
        LD_LOCAL         R2, 140   # 0x3142
L3146:  CHWIDTH_MULTI    4101, 0   # 0x3146
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x314a
        LD_LOCAL         R5, 116   # 0x314e
        MOVI             R12, 65535   # 0x3152
        BRA_PRED         4, L3184   # 0x3156
        LD_GLOBAL_IDX    R1, R6, R5, 0, 0   # 0x315a
        LD_GLOBAL_IDX    R0, R6, R5, 0, 4   # 0x315e
        SHLI             R0, R0, 16   # 0x3162
        SHRI             R2, R1, 16   # 0x3166
        C_OR             R0, R2   # 0x316a
        AND              R2, R1, R12, R0   # 0x316c
        LD_LOCAL         R1, 100   # 0x3170
        ADDI             R1, R1, -1   # 0x3174
        ST_LOCAL         R1, 100   # 0x3178
        C_MOV            R1, R9   # 0x317c
        C_MOV            R3, R13   # 0x317e
        C_MOV            R4, R6   # 0x3180
        C_BRA            L31aa   # 0x3182
L3184:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x3184
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x3188
        SHLI             R1, R1, 16   # 0x318c
        SHRI             R2, R0, 16   # 0x3190
        C_OR             R1, R2   # 0x3194
        AND              R3, R0, R12, R0   # 0x3196
        ADDI             R4, R4, -1   # 0x319a
        ST_LOCAL         R4, 96   # 0x319e
        C_MOV            R0, R6   # 0x31a2
        C_MOV            R2, R5   # 0x31a4
L31a6:  C_MOV            R4, R9   # 0x31a6
        C_MOV            R5, R13   # 0x31a8
L31aa:  C_CHWIDTH        R14, 0   # 0x31aa
        SHLI             R6, R10, 16   # 0x31ac
        AND              R7, R6, R11, R0   # 0x31b0
        ADD              R14, R6, R11, R0   # 0x31b4
        C_OR             R6, R11   # 0x31b8
        C_ANDN           R6, R14   # 0x31ba
        C_OR             R6, R7   # 0x31bc
        SHRI             R6, R6, 31   # 0x31be
        SHRI             R7, R10, 16   # 0x31c2
        C_ADD            R6, R7   # 0x31c6
        C_OR             R6, R14   # 0x31c8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x31ca
        BRA_PRED         4, L31dc   # 0x31ce
        ST_LOCAL         R4, 164   # 0x31d2
        ST_LOCAL         R5, 160   # 0x31d6
        C_BRA            L3202   # 0x31da
L31dc:  SHLI             R6, R4, 16   # 0x31dc
        ADD              R7, R6, R5, R0   # 0x31e0
        ST_GLOBAL_IDX    R7, R10, R11, 0, 0   # 0x31e4
        OR               R14, R6, R5, R0   # 0x31e8
        ANDN             R7, R14, R7, R0   # 0x31ec
        C_AND            R6, R5   # 0x31f0
        C_OR             R6, R7   # 0x31f2
        SHRI             R6, R6, 31   # 0x31f4
        SHRI             R7, R4, 16   # 0x31f8
        C_ADD            R6, R7   # 0x31fc
        ST_GLOBAL_IDX    R6, R10, R11, 0, 4   # 0x31fe
L3202:  C_MOV            R9, R1   # 0x3202
        C_MOV            R13, R3   # 0x3204
        C_MOV            R6, R0   # 0x3206
        C_MOV            R7, R2   # 0x3208
        C_MOV            R10, R4   # 0x320a
        C_MOV            R11, R5   # 0x320c
        LD_LOCAL         R4, 96   # 0x320e
        BRA              L2d1e   # 0x3212
L3216:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x3216
        LD_LOCAL         R5, 172   # 0x321a
        BRA_PRED         4, L2caa   # 0x321e
        C_CHWIDTH        R8, 0   # 0x3222
        MOVI             R0, 0   # 0x3224
        ST_GLOBAL_IDX    R0, R10, R11, 0, 4   # 0x3228
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x322c
        LD_LOCAL         R0, 168   # 0x3230
        C_SHLI           R0, 1   # 0x3234
        ST_LOCAL         R0, 168   # 0x3236
        LD_LOCAL         R0, 176   # 0x323a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x323e
        LD_LOCAL         R8, 164   # 0x3242
        C_MOV            R6, R8   # 0x3246
        LD_LOCAL         R9, 160   # 0x3248
        C_MOV            R7, R9   # 0x324c
        BRA_PRED         4, L325c   # 0x324e
        BRA              L2c92   # 0x3252
L3256:  C_CHWIDTH        R8, 0   # 0x3256
        C_MOV            R8, R6   # 0x3258
        C_MOV            R9, R7   # 0x325a
L325c:  CHWIDTH_MULTI    18432, 0   # 0x325c
        LD_GLOBAL_IDX    R1, R8, R9, 0, 0   # 0x3260
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x3264
        SHLI             R0, R0, 16   # 0x3268
        SHRI             R2, R1, 16   # 0x326c
        OR               R3, R0, R2, R0   # 0x3270
        MOVI             R0, 65535   # 0x3274
        AND              R4, R1, R0, R0   # 0x3278
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x327c
        SHLI             R1, R1, 16   # 0x3280
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x3284
        SHRI             R5, R2, 16   # 0x3288
        C_OR             R5, R1   # 0x328c
        AND              R6, R2, R0, R0   # 0x328e
        LD_GLOBAL_IDX    R7, R5, R6, 0, 8   # 0x3292
        SZ_GLOBAL_LD_U16 R1, R5, R6, 0, 12   # 0x3296
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x329a
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x329e
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x32a2
        ST_GLOBAL_IDX    R7, R3, R4, 0, 8   # 0x32a6
        AND              R7, R2, R0, R0   # 0x32aa
        ST_GLOBAL_IDX    R7, R5, R6, 0, 12   # 0x32ae
        ST_GLOBAL_IDX    R1, R5, R6, 0, 8   # 0x32b2
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x32b6
        SZ_GLOBAL_LD_U16 R14, R5, R6, 0, 4   # 0x32ba
        ST_GLOBAL_IDX    R14, R3, R4, 0, 4   # 0x32be
        ST_GLOBAL_IDX    R7, R3, R4, 0, 0   # 0x32c2
        LD_LOCAL         R10, 188   # 0x32c6
        C_MOV            R4, R10   # 0x32ca
        C_CHWIDTH        R4, 1   # 0x32cc
        C_MOV            R7, R10   # 0x32ce
        C_CHWIDTH        R7, 1   # 0x32d0
        C_MOV            R11, R10   # 0x32d2
        C_CHWIDTH        R11, 1   # 0x32d4
        CVT_SEXT         R3, R4, R0, R0   # 0x32d6
        CHWIDTH_MULTI    144, 0   # 0x32da
        MOVI48           R4, 4294967295   # 0x32de
        SETP_LT_NP       P0, R0, R4, R3   # 0x32e4
        MOVI             R3, 0   # 0x32e8
        ST_GLOBAL_IDX    R3, R5, R6, 0, 4   # 0x32ec
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x32f0
        C_MOV            R13, R8   # 0x32f4
        ST_LOCAL         R9, 160   # 0x32f6
        BRA_PRED         4, L3348   # 0x32fa
L32fe:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x32fe
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x3302
        SHLI             R4, R4, 16   # 0x3306
        SHRI             R7, R3, 16   # 0x330a
        C_OR             R4, R7   # 0x330e
        C_CHWIDTH        R7, 1   # 0x3310
        C_AND            R3, R0   # 0x3312
        SZ_GLOBAL_LD_U16 R7, R4, R3, 0, 2   # 0x3314
        C_CHWIDTH        R7, 0   # 0x3318
        SETP_EQ_NP       P0, R0, R7, R10   # 0x331a
        BRA_PRED         0, L339c   # 0x331e
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x3322
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3326
        SHRI             R7, R4, 16   # 0x332a
        SHLI             R14, R3, 16   # 0x332e
        OR               R8, R14, R7, R0   # 0x3332
        C_AND            R3, R0   # 0x3336
        C_OR             R3, R4   # 0x3338
        AND              R9, R4, R0, R0   # 0x333a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x333e
        BRA_PRED         4, L32fe   # 0x3342
        C_BRA            L3394   # 0x3346
L3348:  LD_LOCAL         R10, 192   # 0x3348
L334c:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x334c
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x3350
        SHLI             R4, R4, 16   # 0x3354
        SHRI             R7, R3, 16   # 0x3358
        C_OR             R4, R7   # 0x335c
        C_CHWIDTH        R7, 1   # 0x335e
        C_AND            R3, R0   # 0x3360
        SZ_GLOBAL_LD_U8  R7, R4, R3, 0, 0   # 0x3362
        C_CHWIDTH        R7, 0   # 0x3366
        SETP_EQ_NP       P0, R0, R7, R10   # 0x3368
        BRA_PRED         0, L339c   # 0x336c
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x3370
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3374
        SHRI             R7, R4, 16   # 0x3378
        SHLI             R14, R3, 16   # 0x337c
        OR               R8, R14, R7, R0   # 0x3380
        C_AND            R3, R0   # 0x3384
        C_OR             R3, R4   # 0x3386
        AND              R9, R4, R0, R0   # 0x3388
        SETP_NE_NPI      P0, R0, R3, 0   # 0x338c
        BRA_PRED         0, L334c   # 0x3390
L3394:  MOVI             R8, 0   # 0x3394
        MOVI             R9, 0   # 0x3398
L339c:  SHLI             R2, R2, 16   # 0x339c
        SHRI             R3, R1, 16   # 0x33a0
        SHLI             R4, R8, 16   # 0x33a4
        AND              R7, R4, R9, R0   # 0x33a8
        ADD              R14, R4, R9, R0   # 0x33ac
        C_OR             R4, R9   # 0x33b0
        C_ANDN           R4, R14   # 0x33b2
        C_OR             R4, R7   # 0x33b4
        SHRI             R4, R4, 31   # 0x33b6
        SHRI             R7, R8, 16   # 0x33ba
        C_ADD            R4, R7   # 0x33be
        C_OR             R4, R14   # 0x33c0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x33c2
        BRA_PRED         0, L33ec   # 0x33c6
        C_MOV            R7, R13   # 0x33ca
        LD_LOCAL         R14, 160   # 0x33cc
        LD_GLOBAL_IDX    R4, R7, R14, 0, 0   # 0x33d0
        LD_GLOBAL_IDX    R7, R7, R14, 0, 4   # 0x33d4
        SHLI             R7, R7, 16   # 0x33d8
        SHRI             R14, R4, 16   # 0x33dc
        OR               R8, R7, R14, R0   # 0x33e0
        MOVI             R7, 65535   # 0x33e4
        AND              R9, R4, R7, R0   # 0x33e8
L33ec:  C_CHWIDTH        R11, 0   # 0x33ec
        OR               R10, R2, R3, R0   # 0x33ee
        AND              R11, R1, R0, R0   # 0x33f2
        SHLI             R0, R8, 16   # 0x33f6
        AND              R1, R0, R9, R0   # 0x33fa
        ADD              R2, R0, R9, R0   # 0x33fe
        C_OR             R0, R9   # 0x3402
        C_ANDN           R0, R2   # 0x3404
        C_OR             R0, R1   # 0x3406
        SHRI             R0, R0, 31   # 0x3408
        SHRI             R1, R8, 16   # 0x340c
        C_ADD            R0, R1   # 0x3410
        C_OR             R0, R2   # 0x3412
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3414
        BRA_PRED         0, L3484   # 0x3418
        C_CHWIDTH        R4, 1   # 0x341c
        C_MOV            R1, R13   # 0x341e
        LD_LOCAL         R2, 160   # 0x3420
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x3424
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x3428
        SHLI             R1, R1, 16   # 0x342c
        SHRI             R2, R0, 16   # 0x3430
        C_OR             R1, R2   # 0x3434
        MOVI             R12, 65535   # 0x3436
        C_AND            R0, R12   # 0x343a
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x343c
        LD_LOCAL         R2, 180   # 0x3440
L3444:  CHWIDTH_MULTI    20, 0   # 0x3444
        C_MOV            R1, R4   # 0x3448
        CALL             R14, 127668   # 0x344a
        MOVI             R15, 2   # 0x344e
        LD_GLOBAL        R15, R15, 24   # 0x3452
        SRD              R3, 3   # 0x3456
        C_ADD            R15, R3   # 0x3458
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x345a
        LD_GLOBAL_IDX    R2, R8, R9, 0, 0   # 0x345e
        SHRI             R3, R2, 16   # 0x3462
        SHLI             R7, R0, 16   # 0x3466
        OR               R8, R7, R3, R0   # 0x346a
        C_AND            R0, R12   # 0x346e
        C_OR             R0, R2   # 0x3470
        AND              R9, R2, R12, R0   # 0x3472
        C_MOV            R2, R1   # 0x3476
        C_CHWIDTH        R2, 1   # 0x3478
        SETP_NE_NPI      P0, R0, R0, 0   # 0x347a
        BRA_PRED         0, L3444   # 0x347e
        C_BRA            L3488   # 0x3482
L3484:  LD_LOCAL         R2, 180   # 0x3484
L3488:  C_CHWIDTH        R2, 0   # 0x3488
        ST_LOCAL         R2, 180   # 0x348a
        LD_LOCAL         R7, 160   # 0x348e
        LD_GLOBAL_IDX    R1, R13, R7, 0, 0   # 0x3492
        LD_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x3496
        SHLI             R0, R0, 16   # 0x349a
        SHRI             R2, R1, 16   # 0x349e
        C_OR             R2, R0   # 0x34a2
        MOVI             R0, 65535   # 0x34a4
        C_AND            R1, R0   # 0x34a8
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x34aa
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x34ae
        ST_GLOBAL_IDX    R4, R5, R6, 0, 12   # 0x34b2
        ST_GLOBAL_IDX    R3, R5, R6, 0, 8   # 0x34b6
        SHRI             R3, R10, 16   # 0x34ba
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x34be
        SHLI             R3, R10, 16   # 0x34c2
        C_OR             R3, R11   # 0x34c6
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x34c8
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x34cc
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x34d0
        ST_GLOBAL_IDX    R4, R5, R6, 0, 4   # 0x34d4
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x34d8
        SHRI             R3, R5, 16   # 0x34dc
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x34e0
        SHLI             R3, R5, 16   # 0x34e4
        C_OR             R3, R6   # 0x34e8
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x34ea
        C_MOV            R1, R13   # 0x34ee
        C_MOV            R13, R7   # 0x34f0
        MOVI             R9, 1   # 0x34f2
L34f6:  MOVI             R5, 0   # 0x34f6
        MOVI             R2, 0   # 0x34fa
        MOVI             R4, 0   # 0x34fe
        MOVI             R3, 0   # 0x3502
        ST_LOCAL         R3, 96   # 0x3506
        ST_LOCAL         R3, 100   # 0x350a
        ST_LOCAL         R9, 112   # 0x350e
L3512:  ST_LOCAL         R5, 104   # 0x3512
        SETP_LT_NPI      P0, R0, R9, 1   # 0x3516
        BRA_PRED         0, L3556   # 0x351a
        MOVI             R5, 0   # 0x351e
        C_MOV            R6, R1   # 0x3522
        C_MOV            R7, R13   # 0x3524
L3526:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x3526
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x352a
        AND              R6, R14, R0, R0   # 0x352e
        C_OR             R6, R7   # 0x3532
        SETP_NE_NPI      P0, R0, R6, 0   # 0x3534
        BRA_PRED         4, L3560   # 0x3538
        SHRI             R6, R7, 16   # 0x353c
        SHLI             R14, R14, 16   # 0x3540
        C_OR             R6, R14   # 0x3544
        C_AND            R7, R0   # 0x3546
        C_ADDI           R5, 1   # 0x3548
        SETP_EQ_NP       P0, R0, R9, R5   # 0x354a
        BRA_PRED         4, L3526   # 0x354e
        C_MOV            R8, R9   # 0x3552
        C_BRA            L356c   # 0x3554
L3556:  MOVI             R8, 0   # 0x3556
        C_MOV            R6, R1   # 0x355a
        C_MOV            R7, R13   # 0x355c
        C_BRA            L356c   # 0x355e
L3560:  MOVI             R6, 0   # 0x3560
        ADDI             R8, R5, 1   # 0x3564
        MOVI             R7, 0   # 0x3568
L356c:  LD_LOCAL         R5, 104   # 0x356c
        C_ADDI           R5, 1   # 0x3570
        ST_LOCAL         R5, 108   # 0x3572
        C_MOV            R5, R1   # 0x3576
        C_MOV            R14, R13   # 0x3578
        C_MOV            R1, R6   # 0x357a
        C_MOV            R13, R7   # 0x357c
L357e:  SETP_LT_NP       P0, R0, R3, R8   # 0x357e
        BRA_PRED         0, L35b4   # 0x3582
        SHLI             R6, R1, 16   # 0x3586
        AND              R7, R6, R13, R0   # 0x358a
        ADD              R10, R6, R13, R0   # 0x358e
        C_OR             R6, R13   # 0x3592
        C_ANDN           R6, R10   # 0x3594
        C_OR             R6, R7   # 0x3596
        SHRI             R6, R6, 31   # 0x3598
        SHRI             R7, R1, 16   # 0x359c
        C_ADD            R6, R7   # 0x35a0
        C_OR             R6, R10   # 0x35a2
        SETP_LT_NPI      P0, R0, R9, 1   # 0x35a4
        BRA_PRED         0, L3746   # 0x35a8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x35ac
        BRA_PRED         0, L3746   # 0x35b0
L35b4:  SETP_NE_NPI      P0, R0, R8, 0   # 0x35b4
        BRA_PRED         4, L366a   # 0x35b8
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x35bc
        BRA_PRED         0, L3694   # 0x35c0
        SHLI             R6, R1, 16   # 0x35c4
        AND              R7, R6, R13, R0   # 0x35c8
        ADD              R10, R6, R13, R0   # 0x35cc
        C_OR             R6, R13   # 0x35d0
        C_ANDN           R6, R10   # 0x35d2
        C_OR             R6, R7   # 0x35d4
        SHRI             R6, R6, 31   # 0x35d6
        SHRI             R7, R1, 16   # 0x35da
        C_ADD            R6, R7   # 0x35de
        C_OR             R6, R10   # 0x35e0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x35e2
        BRA_PRED         4, L3694   # 0x35e6
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x35ea
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x35ee
        SHLI             R7, R7, 16   # 0x35f2
        SHRI             R10, R6, 16   # 0x35f6
        C_OR             R7, R10   # 0x35fa
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x35fc
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x3600
        C_AND            R6, R0   # 0x3604
        C_MOV            R3, R13   # 0x3606
        C_CHWIDTH        R13, 1   # 0x3608
        SZ_GLOBAL_LD_U8  R13, R7, R6, 0, 1   # 0x360a
        SZ_GLOBAL_ST_8   R13, R7, R6, 0, 0   # 0x360e
        SHLI             R11, R11, 16   # 0x3612
        SHRI             R12, R10, 16   # 0x3616
        C_OR             R11, R12   # 0x361a
        C_AND            R10, R0   # 0x361c
        SZ_GLOBAL_LD_U8  R13, R11, R10, 0, 1   # 0x361e
        SZ_GLOBAL_ST_8   R13, R11, R10, 0, 0   # 0x3622
        SZ_GLOBAL_LD_U16 R13, R7, R6, 0, 2   # 0x3626
        C_CHWIDTH        R7, 1   # 0x362a
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x362c
        CVT_SEXT         R6, R7, R0, R0   # 0x3630
        C_CHWIDTH        R7, 0   # 0x3634
        CVT_SEXT         R7, R13, R0, R0   # 0x3636
        SETP_LT_NP       P0, R0, R6, R7   # 0x363a
        BRA_PRED         4, L36b8   # 0x363e
        C_CHWIDTH        R13, 0   # 0x3642
        LD_GLOBAL_IDX    R6, R1, R3, 0, 0   # 0x3644
        LD_GLOBAL_IDX    R7, R1, R3, 0, 4   # 0x3648
        SHLI             R7, R7, 16   # 0x364c
        SHRI             R10, R6, 16   # 0x3650
        OR               R12, R7, R10, R0   # 0x3654
        AND              R13, R6, R0, R0   # 0x3658
        ADDI             R9, R9, -1   # 0x365c
        C_MOV            R11, R5   # 0x3660
        C_MOV            R10, R14   # 0x3662
        C_MOV            R6, R1   # 0x3664
        C_MOV            R7, R3   # 0x3666
        C_BRA            L36de   # 0x3668
L366a:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x366a
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x366e
        SHLI             R7, R7, 16   # 0x3672
        SHRI             R8, R6, 16   # 0x3676
        OR               R12, R7, R8, R0   # 0x367a
        C_MOV            R7, R13   # 0x367e
        AND              R13, R6, R0, R0   # 0x3680
        MOVI             R8, 0   # 0x3684
        ADDI             R9, R9, -1   # 0x3688
        C_MOV            R11, R5   # 0x368c
        C_MOV            R10, R14   # 0x368e
        C_MOV            R6, R1   # 0x3690
        C_BRA            L36e2   # 0x3692
L3694:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x3694
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x3698
        SHLI             R7, R7, 16   # 0x369c
        SHRI             R10, R6, 16   # 0x36a0
        OR               R11, R7, R10, R0   # 0x36a4
        AND              R10, R6, R0, R0   # 0x36a8
        ADDI             R8, R8, -1   # 0x36ac
        C_MOV            R12, R1   # 0x36b0
        C_MOV            R6, R5   # 0x36b2
        C_MOV            R7, R14   # 0x36b4
        C_BRA            L36e2   # 0x36b6
L36b8:  C_CHWIDTH        R13, 0   # 0x36b8
        LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x36ba
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x36be
        SHLI             R7, R7, 16   # 0x36c2
        SHRI             R10, R6, 16   # 0x36c6
        OR               R11, R7, R10, R0   # 0x36ca
        AND              R10, R6, R0, R0   # 0x36ce
        ADDI             R8, R8, -1   # 0x36d2
        C_MOV            R12, R1   # 0x36d6
        C_MOV            R13, R3   # 0x36d8
        C_MOV            R6, R5   # 0x36da
        C_MOV            R7, R14   # 0x36dc
L36de:  MOVI             R3, 0   # 0x36de
L36e2:  SHLI             R5, R2, 16   # 0x36e2
        AND              R14, R5, R4, R0   # 0x36e6
        ADD              R1, R5, R4, R0   # 0x36ea
        C_OR             R5, R4   # 0x36ee
        C_ANDN           R5, R1   # 0x36f0
        C_OR             R5, R14   # 0x36f2
        SHRI             R5, R5, 31   # 0x36f4
        SHRI             R14, R2, 16   # 0x36f8
        C_ADD            R5, R14   # 0x36fc
        C_OR             R1, R5   # 0x36fe
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x3700
        BRA_PRED         4, L3712   # 0x3704
        ST_LOCAL         R6, 96   # 0x3708
        ST_LOCAL         R7, 100   # 0x370c
        C_BRA            L3738   # 0x3710
L3712:  SHLI             R1, R6, 16   # 0x3712
        ADD              R5, R1, R7, R0   # 0x3716
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x371a
        OR               R14, R1, R7, R0   # 0x371e
        ANDN             R5, R14, R5, R0   # 0x3722
        C_AND            R1, R7   # 0x3726
        C_OR             R1, R5   # 0x3728
        SHRI             R1, R1, 31   # 0x372a
        SHRI             R5, R6, 16   # 0x372e
        C_ADD            R1, R5   # 0x3732
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x3734
L3738:  C_MOV            R5, R11   # 0x3738
        C_MOV            R14, R10   # 0x373a
        C_MOV            R1, R12   # 0x373c
        C_MOV            R2, R6   # 0x373e
        C_MOV            R4, R7   # 0x3740
        BRA              L357e   # 0x3742
L3746:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x3746
        LD_LOCAL         R9, 112   # 0x374a
        LD_LOCAL         R5, 108   # 0x374e
        BRA_PRED         4, L3512   # 0x3752
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x3756
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x375a
        C_SHLI           R9, 1   # 0x375e
        LD_LOCAL         R1, 104   # 0x3760
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3764
        LD_LOCAL         R3, 96   # 0x3768
        C_MOV            R1, R3   # 0x376c
        LD_LOCAL         R4, 100   # 0x376e
        C_MOV            R13, R4   # 0x3772
        BRA_PRED         0, L34f6   # 0x3774
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x3778
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x377c
        MOVI             R5, 65535   # 0x3780
        AND              R2, R1, R5, R0   # 0x3784
        C_OR             R2, R0   # 0x3788
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x378a
        BRA_PRED         0, L37fe   # 0x378e
        SHRI             R2, R0, 16   # 0x3792
        SHLI             R1, R1, 16   # 0x3796
        OR               R6, R1, R2, R0   # 0x379a
        AND              R8, R0, R5, R0   # 0x379e
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x37a2
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x37a6
        C_CHWIDTH        R4, 1   # 0x37aa
        SHLI             R1, R1, 16   # 0x37ac
        SHRI             R2, R0, 16   # 0x37b0
        C_OR             R1, R2   # 0x37b4
        C_AND            R0, R5   # 0x37b6
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x37b8
        LD_LOCAL         R2, 180   # 0x37bc
L37c0:  CHWIDTH_MULTI    20, 0   # 0x37c0
        C_MOV            R1, R4   # 0x37c4
        CALL             R14, 127222   # 0x37c6
        MOVI             R15, 2   # 0x37ca
        LD_GLOBAL        R15, R15, 24   # 0x37ce
        SRD              R3, 3   # 0x37d2
        C_ADD            R15, R3   # 0x37d4
        LD_GLOBAL_IDX    R0, R6, R8, 0, 4   # 0x37d6
        LD_GLOBAL_IDX    R2, R6, R8, 0, 0   # 0x37da
        SHRI             R3, R2, 16   # 0x37de
        SHLI             R6, R0, 16   # 0x37e2
        C_OR             R6, R3   # 0x37e6
        C_AND            R0, R5   # 0x37e8
        C_OR             R0, R2   # 0x37ea
        AND              R8, R2, R5, R0   # 0x37ec
        C_MOV            R2, R1   # 0x37f0
        C_CHWIDTH        R2, 1   # 0x37f2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x37f4
        BRA_PRED         0, L37c0   # 0x37f8
        C_BRA            L3802   # 0x37fc
L37fe:  LD_LOCAL         R2, 180   # 0x37fe
L3802:  C_CHWIDTH        R2, 0   # 0x3802
        LD_LOCAL         R14, 184   # 0x3804
        C_MOV            R1, R2   # 0x3808
        LD_LOCAL         R13, 216   # 0x380a
        LD_LOCAL         R12, 212   # 0x380e
        LD_LOCAL         R11, 208   # 0x3812
        LD_LOCAL         R10, 204   # 0x3816
        LD_LOCAL         R9, 200   # 0x381a
        LD_LOCAL         R8, 196   # 0x381e
        C_RET            224   # 0x3822
        MOVI             R15, 2   # 0x3824
        LD_GLOBAL        R15, R15, 24   # 0x3828
        SRD              R14, 3   # 0x382c
        C_ADD            R15, R14   # 0x382e
        MOVI             R0, 2   # 0x3830
        LD_GLOBAL        R1, R0, 44   # 0x3834
        ST_LOCAL         R1, 228   # 0x3838
        LD_GLOBAL        R1, R0, 40   # 0x383c
        ST_LOCAL         R1, 224   # 0x3840
        LD_GLOBAL        R1, R0, 48   # 0x3844
        LD_GLOBAL        R8, R0, 32   # 0x3848
        LD_GLOBAL        R0, R0, 36   # 0x384c
        MOVI             R2, 102   # 0x3850
        C_CHWIDTH        R2, 1   # 0x3854
        MOVI             R3, 36   # 0x3856
        C_ADDI           R3, 4   # 0x385a
        MOVI             R10, 36   # 0x385c
        SZ_GLOBAL_ST_16  R2, R15, R3, 0, 0   # 0x3860
        C_CHWIDTH        R2, 0   # 0x3864
        MOVI             R2, 2000   # 0x3866
        SRD              R11, 0   # 0x386a
        MADLO            R3, R11, R2, R0   # 0x386c
        ADDI             R2, R3, 1332   # 0x3870
        SHLI             R0, R8, 16   # 0x3874
        ADD              R4, R0, R2, R0   # 0x3878
        OR               R5, R0, R2, R0   # 0x387c
        C_ANDN           R5, R4   # 0x3880
        C_AND            R2, R0   # 0x3882
        OR               R9, R2, R5, R0   # 0x3884
        ADD              R5, R0, R3, R0   # 0x3888
        OR               R6, R0, R3, R0   # 0x388c
        C_ANDN           R6, R5   # 0x3890
        AND              R7, R0, R3, R0   # 0x3892
        C_OR             R6, R7   # 0x3896
        ADDI             R7, R10, 2   # 0x3898
        MOVI             R2, 0   # 0x389c
        C_MOV            R14, R2   # 0x38a0
        ST_LOCAL         R14, 232   # 0x38a2
        C_MOV            R2, R14   # 0x38a6
        C_CHWIDTH        R2, 1   # 0x38a8
        SZ_GLOBAL_ST_16  R2, R15, R7, 0, 0   # 0x38aa
        C_CHWIDTH        R2, 0   # 0x38ae
        MOVI             R7, 7   # 0x38b0
        ST_GLOBAL        R7, R15, 84   # 0x38b4
        ST_GLOBAL        R1, R15, 80   # 0x38b8
        ST_GLOBAL        R5, R15, 52   # 0x38bc
        ST_GLOBAL        R5, R15, 44   # 0x38c0
        ST_GLOBAL        R4, R15, 68   # 0x38c4
        ADDI             R2, R3, 666   # 0x38c8
        ADD              R1, R0, R2, R0   # 0x38cc
        OR               R4, R0, R2, R0   # 0x38d0
        C_MOV            R7, R2   # 0x38d4
        ST_LOCAL         R7, 236   # 0x38d6
        C_ANDN           R4, R1   # 0x38da
        ST_GLOBAL        R1, R15, 60   # 0x38dc
        SHRI             R1, R6, 31   # 0x38e0
        C_MOV            R2, R8   # 0x38e4
        ST_LOCAL         R2, 240   # 0x38e6
        SHRI             R5, R2, 16   # 0x38ea
        C_ADD            R1, R5   # 0x38ee
        ST_GLOBAL        R1, R15, 56   # 0x38f0
        ST_GLOBAL        R1, R15, 48   # 0x38f4
        SHRI             R1, R9, 31   # 0x38f8
        C_ADD            R1, R5   # 0x38fc
        ST_GLOBAL        R1, R15, 72   # 0x38fe
        C_AND            R0, R7   # 0x3902
        C_OR             R0, R4   # 0x3904
        SHRI             R0, R0, 31   # 0x3906
        C_ADD            R0, R5   # 0x390a
        ST_GLOBAL        R0, R15, 64   # 0x390c
        C_MOV            R4, R11   # 0x3910
        ST_LOCAL         R4, 220   # 0x3912
        SZ_GLOBAL_ST_16  R4, R15, R10, 0, 0   # 0x3916
        MOVI             R0, 666   # 0x391a
        ST_GLOBAL        R0, R15, 76   # 0x391e
        MOVI             R1, 666   # 0x3922
        CALL             R14, 123755   # 0x3926
        MOVI             R15, 2   # 0x392a
        LD_GLOBAL        R15, R15, 24   # 0x392e
        SRD              R3, 3   # 0x3932
        C_ADD            R15, R3   # 0x3934
        SHLI             R0, R1, 16   # 0x3936
        ADD              R3, R0, R2, R0   # 0x393a
        OR               R4, R0, R2, R0   # 0x393e
        C_ANDN           R4, R3   # 0x3942
        ST_GLOBAL        R3, R15, 92   # 0x3944
        C_AND            R0, R2   # 0x3948
        C_OR             R0, R4   # 0x394a
        SHRI             R0, R0, 31   # 0x394c
        SHRI             R1, R1, 16   # 0x3950
        C_ADD            R0, R1   # 0x3954
        ST_GLOBAL        R0, R15, 96   # 0x3956
        LD_LOCAL         R0, 220   # 0x395a
        SHLI             R0, R0, 16   # 0x395e
        SRAI             R4, R0, 16   # 0x3962
        MOVI             R0, 36   # 0x3966
        ADDI             R6, R0, 64   # 0x396a
        MOVI             R1, 666   # 0x396e
        LD_LOCAL         R2, 240   # 0x3972
        LD_LOCAL         R3, 236   # 0x3976
        C_MOV            R5, R15   # 0x397a
        CALL             R14, 124839   # 0x397c
        MOVI             R15, 2   # 0x3980
        LD_GLOBAL        R15, R15, 24   # 0x3984
        SRD              R3, 3   # 0x3988
        C_ADD            R15, R3   # 0x398a
        MOVI             R0, 36   # 0x398c
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3990
        MOVI             R0, 65535   # 0x3994
        LD_GLOBAL        R1, R15, 68   # 0x3998
        AND              R4, R1, R0, R0   # 0x399c
        SHRI             R0, R1, 16   # 0x39a0
        LD_GLOBAL        R1, R15, 72   # 0x39a4
        SHLI             R1, R1, 16   # 0x39a8
        OR               R3, R1, R0, R0   # 0x39ac
        LD_GLOBAL        R1, R15, 76   # 0x39b0
        CALL             R14, 125158   # 0x39b4
        MOVI             R15, 2   # 0x39b8
        LD_GLOBAL        R15, R15, 24   # 0x39bc
        SRD              R3, 3   # 0x39c0
        C_ADD            R15, R3   # 0x39c2
        LD_LOCAL         R11, 232   # 0x39c4
        MOVI             R0, 0   # 0x39c8
        ST_GLOBAL        R0, R15, 136   # 0x39cc
        ST_GLOBAL        R0, R15, 132   # 0x39d0
        LD_GLOBAL        R0, R15, 80   # 0x39d4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x39d8
        C_MOV            R12, R11   # 0x39dc
        C_CHWIDTH        R12, 1   # 0x39de
        C_MOV            R13, R11   # 0x39e0
        C_CHWIDTH        R13, 1   # 0x39e2
        C_MOV            R14, R11   # 0x39e4
        CHWIDTH_MULTI    18432, 1   # 0x39e6
        BRA_PRED         0, L3b24   # 0x39ea
        CHWIDTH_MULTI    30720, 0   # 0x39ee
        MOVI             R8, 1   # 0x39f2
        C_MOV            R1, R15   # 0x39f6
        MOVI             R2, 36   # 0x39f8
        MOVI             R3, 1   # 0x39fc
        CALL             R14, 128844   # 0x3a00
        MOVI             R15, 2   # 0x3a04
        LD_GLOBAL        R15, R15, 24   # 0x3a08
        SRD              R3, 3   # 0x3a0c
        C_ADD            R15, R3   # 0x3a0e
        MOVI             R10, 36   # 0x3a10
        ADDI             R9, R10, 96   # 0x3a14
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a18
        CALL             R14, 128521   # 0x3a1c
        MOVI             R15, 2   # 0x3a20
        LD_GLOBAL        R15, R15, 24   # 0x3a24
        SRD              R3, 3   # 0x3a28
        C_ADD            R15, R3   # 0x3a2a
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3a2c
        C_MOV            R1, R15   # 0x3a30
        MOVI             R2, 36   # 0x3a32
        MOVI             R3, 65535   # 0x3a36
        CALL             R14, 128815   # 0x3a3a
        MOVI             R15, 2   # 0x3a3e
        LD_GLOBAL        R15, R15, 24   # 0x3a42
        SRD              R3, 3   # 0x3a46
        C_ADD            R15, R3   # 0x3a48
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3a4a
        CALL             R14, 128496   # 0x3a4e
        MOVI             R15, 2   # 0x3a52
        LD_GLOBAL        R15, R15, 24   # 0x3a56
        SRD              R3, 3   # 0x3a5a
        C_ADD            R15, R3   # 0x3a5c
        ADDI             R0, R10, 98   # 0x3a5e
        C_MOV            R13, R1   # 0x3a62
        C_CHWIDTH        R13, 1   # 0x3a64
        SZ_GLOBAL_ST_16  R13, R15, R0, 0, 0   # 0x3a66
        SZ_GLOBAL_ST_16  R13, R15, R9, 0, 0   # 0x3a6a
        C_CHWIDTH        R13, 0   # 0x3a6e
        LD_GLOBAL        R0, R15, 80   # 0x3a70
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x3a74
        C_MOV            R14, R13   # 0x3a78
        BRA_PRED         0, L3b0c   # 0x3a7a
        MOVI             R0, 36   # 0x3a7e
        ADDI             R9, R0, 96   # 0x3a82
L3a86:  C_CHWIDTH        R14, 0   # 0x3a86
        C_MOV            R1, R15   # 0x3a88
        MOVI             R2, 36   # 0x3a8a
        MOVI             R3, 1   # 0x3a8e
        CALL             R14, 128771   # 0x3a92
        MOVI             R15, 2   # 0x3a96
        LD_GLOBAL        R15, R15, 24   # 0x3a9a
        SRD              R3, 3   # 0x3a9e
        C_ADD            R15, R3   # 0x3aa0
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3aa2
        CALL             R14, 128452   # 0x3aa6
        MOVI             R15, 2   # 0x3aaa
        LD_GLOBAL        R15, R15, 24   # 0x3aae
        SRD              R3, 3   # 0x3ab2
        C_ADD            R15, R3   # 0x3ab4
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3ab6
        C_MOV            R1, R15   # 0x3aba
        MOVI             R2, 36   # 0x3abc
        MOVI             R3, 65535   # 0x3ac0
        CALL             R14, 128746   # 0x3ac4
        MOVI             R15, 2   # 0x3ac8
        LD_GLOBAL        R15, R15, 24   # 0x3acc
        SRD              R3, 3   # 0x3ad0
        C_ADD            R15, R3   # 0x3ad2
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3ad4
        CALL             R14, 128427   # 0x3ad8
        MOVI             R15, 2   # 0x3adc
        LD_GLOBAL        R15, R15, 24   # 0x3ae0
        SRD              R3, 3   # 0x3ae4
        C_ADD            R15, R3   # 0x3ae6
        C_MOV            R14, R1   # 0x3ae8
        C_CHWIDTH        R14, 1   # 0x3aea
        SZ_GLOBAL_ST_16  R14, R15, R9, 0, 0   # 0x3aec
        C_ADDI           R8, 1   # 0x3af0
        LD_GLOBAL        R0, R15, 80   # 0x3af2
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x3af6
        BRA_PRED         0, L3a86   # 0x3afa
        C_CHWIDTH        R13, 1   # 0x3afe
        MOVI             R0, 36   # 0x3b00
        ADDI             R0, R0, 98   # 0x3b04
        SZ_GLOBAL_LD_U16 R13, R15, R0, 0, 0   # 0x3b08
L3b0c:  CHWIDTH_MULTI    30720, 1   # 0x3b0c
        MOVI             R0, 36   # 0x3b10
        ADDI             R1, R0, 102   # 0x3b14
        SZ_GLOBAL_LD_U16 R11, R15, R1, 0, 0   # 0x3b18
        ADDI             R0, R0, 100   # 0x3b1c
        SZ_GLOBAL_LD_U16 R12, R15, R0, 0, 0   # 0x3b20
L3b24:  LD_LOCAL         R1, 220   # 0x3b24
        C_SHLI           R1, 3   # 0x3b28
        LD_LOCAL         R0, 228   # 0x3b2a
        C_ADD            R0, R1   # 0x3b2e
        LD_LOCAL         R2, 224   # 0x3b30
        SZ_GLOBAL_ST_16  R14, R2, R0, 0, 0   # 0x3b34
        ADDI             R1, R0, 2   # 0x3b38
        SZ_GLOBAL_ST_16  R13, R2, R1, 0, 0   # 0x3b3c
        ADDI             R1, R0, 4   # 0x3b40
        SZ_GLOBAL_ST_16  R12, R2, R1, 0, 0   # 0x3b44
        C_ADDI           R0, 6   # 0x3b48
        SZ_GLOBAL_ST_16  R11, R2, R0, 0, 0   # 0x3b4a
        C_EXIT           0   # 0x3b4e

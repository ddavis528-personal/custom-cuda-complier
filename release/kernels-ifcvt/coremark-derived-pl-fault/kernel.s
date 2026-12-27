# coremark-derived-pl-fault: test/coremark-derived -DCCV_SEED_PER_LANE, compiled with
# -ccv-test-i16-legal so that it FAULTS (O-81's negative kernel); ccv-as
# source, reassembled byte for byte by tools/ccv-dis.py --check. Load at
# ccv-sim's -code-base (0x1000); the kernel's entry is 0x396e.
        ST_LOCAL         R14, 72   # 0x0000
        C_MOV            R14, R3   # 0x0004
        C_MOV            R7, R2   # 0x0006
        MOVI48           R0, 3435973837   # 0x0008
        MUL_HI_U         R0, R1, R0, R0   # 0x000e
        C_SHRI           R0, 4   # 0x0012
        ADDI             R9, R0, -2   # 0x0014
        SHLI             R2, R9, 4   # 0x0018
        ADD              R10, R14, R2, R0   # 0x001c
        SHLI             R5, R7, 16   # 0x0020
        ADD              R13, R5, R10, R0   # 0x0024
        OR               R2, R5, R10, R0   # 0x0028
        C_ANDN           R2, R13   # 0x002c
        AND              R3, R5, R10, R0   # 0x002e
        C_OR             R2, R3   # 0x0032
        ST_GLOBAL_IDX    R13, R7, R14, 0, 8   # 0x0034
        SHRI             R15, R2, 31   # 0x0038
        SHRI             R6, R7, 16   # 0x003c
        ADD              R8, R6, R15, R0   # 0x0040
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x0044
        MOVI             R2, 0   # 0x0048
        ST_GLOBAL_IDX    R2, R7, R14, 0, 4   # 0x004c
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x0050
        MOVI             R3, 32896   # 0x0054
        C_CHWIDTH        R3, 1   # 0x0058
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 0   # 0x005a
        C_CHWIDTH        R3, 0   # 0x005e
        C_MOV            R3, R2   # 0x0060
        C_CHWIDTH        R3, 1   # 0x0062
        SZ_GLOBAL_ST_16  R3, R7, R10, 0, 2   # 0x0064
        SETP_LT_U_NPI    P0, R0, R9, 3   # 0x0068
        ST_LOCAL         R9, 68   # 0x006c
        ST_LOCAL         R10, 16   # 0x0070
        BRA_PRED         0, L00f6   # 0x0074
        C_CHWIDTH        R3, 0   # 0x0078
        ADDI             R3, R14, 16   # 0x007a
        ADD              R9, R5, R3, R0   # 0x007e
        C_MOV            R2, R10   # 0x0082
        OR               R10, R5, R3, R0   # 0x0084
        C_ANDN           R10, R9   # 0x0088
        AND              R11, R5, R3, R0   # 0x008a
        C_OR             R10, R11   # 0x008e
        MOVI             R11, 0   # 0x0090
        ST_GLOBAL_IDX    R11, R7, R14, 0, 20   # 0x0094
        ST_GLOBAL_IDX    R11, R7, R14, 0, 16   # 0x0098
        ST_GLOBAL_IDX    R9, R7, R14, 0, 0   # 0x009c
        SHRI             R9, R10, 31   # 0x00a0
        C_ADD            R9, R6   # 0x00a4
        ST_GLOBAL_IDX    R9, R7, R14, 0, 4   # 0x00a6
        ADDI             R9, R2, 4   # 0x00aa
        ADD              R10, R5, R9, R0   # 0x00ae
        ST_GLOBAL_IDX    R10, R7, R14, 0, 24   # 0x00b2
        OR               R11, R5, R9, R0   # 0x00b6
        ANDN             R10, R11, R10, R0   # 0x00ba
        C_AND            R9, R5   # 0x00be
        C_OR             R9, R10   # 0x00c0
        SHRI             R9, R9, 31   # 0x00c2
        C_ADD            R9, R6   # 0x00c6
        ST_GLOBAL_IDX    R9, R7, R14, 0, 28   # 0x00c8
        MOVI             R9, 32767   # 0x00cc
        C_CHWIDTH        R9, 1   # 0x00d0
        SZ_GLOBAL_ST_16  R9, R7, R2, 0, 6   # 0x00d2
        C_CHWIDTH        R9, 0   # 0x00d6
        MOVI             R9, 65535   # 0x00d8
        C_CHWIDTH        R9, 1   # 0x00dc
        SZ_GLOBAL_ST_16  R9, R7, R2, 0, 4   # 0x00de
        C_CHWIDTH        R9, 0   # 0x00e2
        LD_LOCAL         R9, 68   # 0x00e4
        ADDI             R12, R14, 32   # 0x00e8
        ADDI             R10, R2, 8   # 0x00ec
        ST_LOCAL         R7, 12   # 0x00f0
        C_BRA            L0106   # 0x00f4
L00f6:  C_CHWIDTH        R3, 0   # 0x00f6
        ST_LOCAL         R2, 12   # 0x00f8
        ADDI             R12, R14, 16   # 0x00fc
        C_ADDI           R10, 4   # 0x0100
        MOVI             R3, 0   # 0x0102
L0106:  C_MOV            R2, R4   # 0x0106
        ST_LOCAL         R2, 32   # 0x0108
        C_MOV            R4, R9   # 0x010c
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x010e
        BRA_PRED         0, L05ae   # 0x0112
        ANDI             R2, R0, 1   # 0x0116
        ADDI             R0, R1, -60   # 0x011a
        SETP_LT_U_NPI    P0, R0, R0, 20   # 0x011e
        SHLI             R0, R4, 2   # 0x0122
        ST_LOCAL         R0, 20   # 0x0126
        BRA_PRED         4, L0144   # 0x012a
        MOVI             R1, 0   # 0x012e
        C_MOV            R4, R1   # 0x0132
        MOVI             R9, 0   # 0x0134
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0138
        BRA_PRED         4, L0468   # 0x013c
        BRA              L05b8   # 0x0140
L0144:  ST_LOCAL         R2, 76   # 0x0144
        MOVI             R0, 0   # 0x0148
        ANDI             R1, R4, -2   # 0x014c
        ST_LOCAL         R1, 24   # 0x0150
        MOVI             R1, 120   # 0x0154
        C_MOV            R4, R1   # 0x0158
        ST_LOCAL         R4, 44   # 0x015a
        MOVI             R1, 6   # 0x015e
        C_MOV            R4, R1   # 0x0162
        ST_LOCAL         R4, 56   # 0x0164
        MOVI             R1, 32767   # 0x0168
        C_MOV            R4, R1   # 0x016c
        ST_LOCAL         R4, 48   # 0x016e
        MOVI             R1, 1   # 0x0172
        C_MOV            R4, R1   # 0x0176
        ST_LOCAL         R4, 60   # 0x0178
        MOVI             R1, 7   # 0x017c
        C_MOV            R4, R1   # 0x0180
        ST_LOCAL         R4, 64   # 0x0182
        ST_LOCAL         R15, 28   # 0x0186
        ST_LOCAL         R13, 36   # 0x018a
        ST_LOCAL         R8, 40   # 0x018e
L0192:  C_CHWIDTH        R4, 0   # 0x0192
        ADDI             R9, R12, 16   # 0x0194
        ADD              R1, R5, R9, R0   # 0x0198
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x019c
        OR               R11, R5, R9, R0   # 0x01a0
        ANDN             R1, R11, R1, R0   # 0x01a4
        AND              R11, R5, R9, R0   # 0x01a8
        C_OR             R1, R11   # 0x01ac
        SHRI             R1, R1, 31   # 0x01ae
        SETP_EQ_NP       P1, R0, R1, R15   # 0x01b2
        ADD              R11, R6, R1, R0   # 0x01b6
        C_MOV            R1, R0   # 0x01ba
        SETP_LT_U_NP     P2, R0, R11, R8   # 0x01bc
        BRA_PRED         2, L01d4   # 0x01c0
        C_CHWIDTH        R4, 0   # 0x01c4
        PAND             P0, 1, 0   # 0x01c6
        BRA_PRED         0, L01d4   # 0x01c8
        C_MOV            R11, R10   # 0x01cc
        C_MOV            R9, R12   # 0x01ce
        BRA              L02e4   # 0x01d0
L01d4:  LD_LOCAL         R2, 16   # 0x01d4
        LD_LOCAL         R4, 20   # 0x01d8
        ADD              R11, R2, R4, R0   # 0x01dc
        ADD              R2, R5, R11, R0   # 0x01e0
        OR               R4, R5, R11, R0   # 0x01e4
        C_ANDN           R4, R2   # 0x01e8
        C_AND            R11, R5   # 0x01ea
        C_OR             R4, R11   # 0x01ec
        ADDI             R11, R10, 4   # 0x01ee
        ADD              R8, R5, R11, R0   # 0x01f2
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x01f6
        OR               R2, R5, R11, R0   # 0x01fa
        C_ANDN           R2, R8   # 0x01fe
        AND              R8, R5, R11, R0   # 0x0200
        C_OR             R2, R8   # 0x0204
        SHRI             R2, R2, 31   # 0x0206
        SHRI             R4, R4, 31   # 0x020a
        SETP_EQ_NP       P1, R0, R2, R4   # 0x020e
        C_ADD            R2, R6   # 0x0212
        C_ADD            R4, R6   # 0x0214
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x0216
        BRA_PRED         2, L022a   # 0x021a
        PAND             P0, 1, 0   # 0x021e
        BRA_PRED         0, L022a   # 0x0220
        C_MOV            R11, R10   # 0x0224
        C_MOV            R9, R12   # 0x0226
        C_BRA            L02d8   # 0x0228
L022a:  C_CHWIDTH        R2, 1   # 0x022a
        LD_LOCAL         R4, 32   # 0x022c
        XOR              R2, R1, R4, R0   # 0x0230
        C_CHWIDTH        R2, 0   # 0x0234
        SHLI             R2, R2, 3   # 0x0236
        LD_LOCAL         R4, 44   # 0x023a
        C_CHWIDTH        R4, 1   # 0x023e
        AND              R4, R2, R4, R0   # 0x0240
        LD_LOCAL         R2, 56   # 0x0244
        C_CHWIDTH        R2, 1   # 0x0248
        AND              R2, R1, R2, R0   # 0x024a
        OR               R2, R4, R2, R0   # 0x024e
        CHWIDTH_MULTI    20, 0   # 0x0252
        MULI             R2, R2, 257   # 0x0256
        C_CHWIDTH        R2, 1   # 0x025a
        LD_LOCAL         R13, 12   # 0x025c
        SHLI             R4, R13, 16   # 0x0260
        AND              R8, R4, R3, R0   # 0x0264
        ADD              R15, R4, R3, R0   # 0x0268
        C_OR             R3, R4   # 0x026c
        C_ANDN           R3, R15   # 0x026e
        C_OR             R3, R8   # 0x0270
        SHRI             R3, R3, 31   # 0x0272
        SHRI             R4, R13, 16   # 0x0276
        C_ADD            R3, R4   # 0x027a
        ST_GLOBAL_IDX    R15, R7, R12, 0, 0   # 0x027c
        ST_GLOBAL_IDX    R3, R7, R12, 0, 4   # 0x0280
        ADD              R3, R5, R12, R0   # 0x0284
        OR               R4, R5, R12, R0   # 0x0288
        C_ANDN           R4, R3   # 0x028c
        AND              R15, R5, R12, R0   # 0x028e
        C_OR             R4, R15   # 0x0292
        SHRI             R4, R4, 31   # 0x0294
        C_ADD            R4, R6   # 0x0298
        ST_GLOBAL_IDX    R4, R7, R14, 0, 4   # 0x029a
        ST_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x029e
        ADD              R3, R5, R10, R0   # 0x02a2
        OR               R4, R5, R10, R0   # 0x02a6
        C_ANDN           R4, R3   # 0x02aa
        AND              R15, R5, R10, R0   # 0x02ac
        C_OR             R4, R15   # 0x02b0
        LD_LOCAL         R15, 28   # 0x02b2
        SHRI             R4, R4, 31   # 0x02b6
        C_ADD            R4, R6   # 0x02ba
        ST_GLOBAL_IDX    R4, R7, R12, 0, 12   # 0x02bc
        ST_GLOBAL_IDX    R3, R7, R12, 0, 8   # 0x02c0
        LD_LOCAL         R4, 48   # 0x02c4
        C_CHWIDTH        R4, 1   # 0x02c8
        SZ_GLOBAL_ST_16  R4, R7, R10, 0, 2   # 0x02ca
        SZ_GLOBAL_ST_16  R2, R7, R10, 0, 0   # 0x02ce
        ST_LOCAL         R7, 12   # 0x02d2
        C_MOV            R3, R12   # 0x02d6
L02d8:  CHWIDTH_MULTI    20, 0   # 0x02d8
        LD_LOCAL         R8, 40   # 0x02dc
        LD_LOCAL         R13, 36   # 0x02e0
L02e4:  ADDI             R12, R9, 16   # 0x02e4
        ADD              R2, R5, R12, R0   # 0x02e8
        SETP_LT_U_NP     P0, R0, R2, R13   # 0x02ec
        OR               R4, R5, R12, R0   # 0x02f0
        ANDN             R2, R4, R2, R0   # 0x02f4
        AND              R4, R5, R12, R0   # 0x02f8
        C_OR             R2, R4   # 0x02fc
        SHRI             R2, R2, 31   # 0x02fe
        SETP_EQ_NP       P1, R0, R2, R15   # 0x0302
        C_ADD            R2, R6   # 0x0306
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x0308
        BRA_PRED         2, L031e   # 0x030c
        PAND             P0, 1, 0   # 0x0310
        BRA_PRED         0, L031e   # 0x0312
        C_MOV            R10, R11   # 0x0316
        C_MOV            R12, R9   # 0x0318
        BRA              L0442   # 0x031a
L031e:  LD_LOCAL         R2, 16   # 0x031e
        LD_LOCAL         R4, 20   # 0x0322
        C_ADD            R2, R4   # 0x0326
        ADD              R4, R5, R2, R0   # 0x0328
        OR               R15, R5, R2, R0   # 0x032c
        C_ANDN           R15, R4   # 0x0330
        C_AND            R2, R5   # 0x0332
        C_OR             R2, R15   # 0x0334
        ADDI             R10, R11, 4   # 0x0336
        ADD              R15, R5, R10, R0   # 0x033a
        SETP_LT_U_NP     P0, R0, R15, R4   # 0x033e
        OR               R4, R5, R10, R0   # 0x0342
        C_ANDN           R4, R15   # 0x0346
        AND              R15, R5, R10, R0   # 0x0348
        C_OR             R4, R15   # 0x034c
        SHRI             R4, R4, 31   # 0x034e
        SHRI             R2, R2, 31   # 0x0352
        SETP_EQ_NP       P1, R0, R4, R2   # 0x0356
        C_ADD            R4, R6   # 0x035a
        C_ADD            R2, R6   # 0x035c
        SETP_LT_U_NP     P2, R0, R4, R2   # 0x035e
        BRA_PRED         2, L0372   # 0x0362
        PAND             P0, 1, 0   # 0x0366
        BRA_PRED         0, L0372   # 0x0368
        C_MOV            R10, R11   # 0x036c
        C_MOV            R12, R9   # 0x036e
        C_BRA            L043e   # 0x0370
L0372:  LD_LOCAL         R4, 60   # 0x0372
        C_CHWIDTH        R4, 1   # 0x0376
        OR               R4, R1, R4, R0   # 0x0378
        C_CHWIDTH        R1, 1   # 0x037c
        LD_LOCAL         R2, 32   # 0x037e
        XOR              R1, R4, R2, R0   # 0x0382
        C_CHWIDTH        R1, 0   # 0x0386
        LD_LOCAL         R2, 64   # 0x0388
        AND              R4, R4, R2, R0   # 0x038c
        SHLI             R1, R1, 3   # 0x0390
        LD_LOCAL         R2, 44   # 0x0394
        C_CHWIDTH        R2, 1   # 0x0398
        AND              R2, R1, R2, R0   # 0x039a
        C_CHWIDTH        R1, 1   # 0x039e
        OR               R1, R2, R4, R0   # 0x03a0
        CHWIDTH_MULTI    22, 0   # 0x03a4
        MULI             R1, R1, 257   # 0x03a8
        C_MOV            R4, R1   # 0x03ac
        ST_LOCAL         R4, 52   # 0x03ae
        C_MOV            R1, R6   # 0x03b2
        C_MOV            R6, R13   # 0x03b4
        C_MOV            R13, R8   # 0x03b6
        LD_LOCAL         R8, 12   # 0x03b8
        SHLI             R2, R8, 16   # 0x03bc
        AND              R4, R2, R3, R0   # 0x03c0
        ADD              R15, R2, R3, R0   # 0x03c4
        C_OR             R2, R3   # 0x03c8
        C_ANDN           R2, R15   # 0x03ca
        C_OR             R2, R4   # 0x03cc
        SHRI             R2, R2, 31   # 0x03ce
        SHRI             R3, R8, 16   # 0x03d2
        C_MOV            R8, R13   # 0x03d6
        C_MOV            R13, R6   # 0x03d8
        C_MOV            R6, R1   # 0x03da
        C_ADD            R2, R3   # 0x03dc
        ST_GLOBAL_IDX    R15, R7, R9, 0, 0   # 0x03de
        ST_GLOBAL_IDX    R2, R7, R9, 0, 4   # 0x03e2
        ADD              R2, R5, R9, R0   # 0x03e6
        OR               R3, R5, R9, R0   # 0x03ea
        C_ANDN           R3, R2   # 0x03ee
        AND              R4, R5, R9, R0   # 0x03f0
        C_OR             R3, R4   # 0x03f4
        SHRI             R3, R3, 31   # 0x03f6
        C_ADD            R3, R6   # 0x03fa
        ST_GLOBAL_IDX    R3, R7, R14, 0, 4   # 0x03fc
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x0400
        ADD              R2, R5, R11, R0   # 0x0404
        OR               R3, R5, R11, R0   # 0x0408
        C_ANDN           R3, R2   # 0x040c
        AND              R4, R5, R11, R0   # 0x040e
        C_OR             R3, R4   # 0x0412
        SHRI             R3, R3, 31   # 0x0414
        C_ADD            R3, R6   # 0x0418
        ST_GLOBAL_IDX    R3, R7, R9, 0, 12   # 0x041a
        ST_GLOBAL_IDX    R2, R7, R9, 0, 8   # 0x041e
        LD_LOCAL         R4, 48   # 0x0422
        C_CHWIDTH        R4, 1   # 0x0426
        SZ_GLOBAL_ST_16  R4, R7, R11, 0, 2   # 0x0428
        C_CHWIDTH        R4, 0   # 0x042c
        LD_LOCAL         R4, 52   # 0x042e
        C_CHWIDTH        R4, 1   # 0x0432
        SZ_GLOBAL_ST_16  R4, R7, R11, 0, 0   # 0x0434
        ST_LOCAL         R7, 12   # 0x0438
        C_MOV            R3, R9   # 0x043c
L043e:  LD_LOCAL         R15, 28   # 0x043e
L0442:  C_CHWIDTH        R4, 0   # 0x0442
        C_ADDI           R0, 2   # 0x0444
        LD_LOCAL         R1, 24   # 0x0446
        SETP_EQ_NP       P0, R0, R1, R0   # 0x044a
        BRA_PRED         4, L0192   # 0x044e
        C_MOV            R4, R0   # 0x0452
        C_CHWIDTH        R4, 1   # 0x0454
        LD_LOCAL         R1, 12   # 0x0456
        C_MOV            R9, R3   # 0x045a
        LD_LOCAL         R2, 76   # 0x045c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0460
        BRA_PRED         0, L05b8   # 0x0464
L0468:  C_CHWIDTH        R4, 0   # 0x0468
        LD_LOCAL         R0, 16   # 0x046a
        LD_LOCAL         R1, 20   # 0x046e
        C_ADD            R1, R0   # 0x0472
        ADD              R9, R5, R1, R0   # 0x0474
        OR               R11, R5, R1, R0   # 0x0478
        C_ANDN           R11, R9   # 0x047c
        C_AND            R1, R5   # 0x047e
        C_OR             R1, R11   # 0x0480
        ADDI             R11, R10, 4   # 0x0482
        ADD              R0, R5, R11, R0   # 0x0486
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x048a
        ST_PRED_LOCAL    1, 80   # 0x048e
        OR               R9, R5, R11, R0   # 0x0492
        ANDN             R0, R9, R0, R0   # 0x0496
        AND              R9, R5, R11, R0   # 0x049a
        C_OR             R0, R9   # 0x049e
        SHRI             R0, R0, 31   # 0x04a0
        SHRI             R1, R1, 31   # 0x04a4
        SETP_EQ_NP       P0, R0, R0, R1   # 0x04a8
        ST_PRED_LOCAL    1, 84   # 0x04ac
        C_ADD            R0, R6   # 0x04b0
        C_ADD            R1, R6   # 0x04b2
        SETP_LT_U_NP     P2, R0, R0, R1   # 0x04b4
        ADDI             R0, R12, 16   # 0x04b8
        ADD              R1, R5, R0, R0   # 0x04bc
        C_MOV            R2, R15   # 0x04c0
        SETP_LE_U_NP     P0, R0, R13, R1   # 0x04c2
        OR               R15, R5, R0, R0   # 0x04c6
        ANDN             R1, R15, R1, R0   # 0x04ca
        C_AND            R0, R5   # 0x04ce
        C_OR             R0, R1   # 0x04d0
        SHRI             R0, R0, 31   # 0x04d2
        SETP_NE_NP       P1, R0, R0, R2   # 0x04d6
        POR              P0, 1, 0   # 0x04da
        C_ADD            R0, R6   # 0x04dc
        SETP_LE_U_NP     P1, R0, R8, R0   # 0x04de
        PAND             P0, 1, 0   # 0x04e2
        BRA_PRED         0, L05ae   # 0x04e4
        C_MOV            R15, R4   # 0x04e8
        LD_PRED_LOCAL    1, 80   # 0x04ea
        LD_PRED_LOCAL    2, 80   # 0x04ee
        PAND             P0, 1, 0   # 0x04f2
        POR              P0, 2, 0   # 0x04f4
        LD_LOCAL         R4, 12   # 0x04f6
        BRA_PRED         4, L05b4   # 0x04fa
        SHLI             R0, R4, 16   # 0x04fe
        AND              R1, R0, R3, R0   # 0x0502
        ADD              R2, R0, R3, R0   # 0x0506
        C_OR             R0, R3   # 0x050a
        C_ANDN           R0, R2   # 0x050c
        C_OR             R0, R1   # 0x050e
        SHRI             R0, R0, 31   # 0x0510
        SHRI             R1, R4, 16   # 0x0514
        C_ADD            R0, R1   # 0x0518
        ST_GLOBAL_IDX    R2, R7, R12, 0, 0   # 0x051a
        ST_GLOBAL_IDX    R0, R7, R12, 0, 4   # 0x051e
        ADD              R0, R5, R12, R0   # 0x0522
        OR               R1, R5, R12, R0   # 0x0526
        C_ANDN           R1, R0   # 0x052a
        AND              R2, R5, R12, R0   # 0x052c
        C_OR             R1, R2   # 0x0530
        SHRI             R1, R1, 31   # 0x0532
        C_ADD            R1, R6   # 0x0536
        ST_GLOBAL_IDX    R1, R7, R14, 0, 4   # 0x0538
        ST_GLOBAL_IDX    R0, R7, R14, 0, 0   # 0x053c
        ADD              R0, R5, R10, R0   # 0x0540
        OR               R1, R5, R10, R0   # 0x0544
        C_ANDN           R1, R0   # 0x0548
        AND              R2, R5, R10, R0   # 0x054a
        C_OR             R1, R2   # 0x054e
        SHRI             R1, R1, 31   # 0x0550
        C_ADD            R1, R6   # 0x0554
        C_CHWIDTH        R6, 1   # 0x0556
        ST_GLOBAL_IDX    R1, R7, R12, 0, 12   # 0x0558
        ST_GLOBAL_IDX    R0, R7, R12, 0, 8   # 0x055c
        MOVI             R0, 7   # 0x0560
        AND              R6, R15, R0, R0   # 0x0564
        C_CHWIDTH        R0, 1   # 0x0568
        LD_LOCAL         R5, 32   # 0x056a
        XOR              R0, R15, R5, R0   # 0x056e
        C_CHWIDTH        R5, 1   # 0x0572
        C_CHWIDTH        R0, 0   # 0x0574
        MOVI             R1, 32767   # 0x0576
        C_CHWIDTH        R1, 1   # 0x057a
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 2   # 0x057c
        C_CHWIDTH        R1, 0   # 0x0580
        SHLI             R0, R0, 3   # 0x0582
        MOVI             R1, 120   # 0x0586
        AND              R5, R0, R1, R0   # 0x058a
        C_CHWIDTH        R0, 1   # 0x058e
        OR               R0, R5, R6, R0   # 0x0590
        CHWIDTH_MULTI    33, 0   # 0x0594
        MULI             R0, R0, 257   # 0x0598
        C_MOV            R1, R0   # 0x059c
        C_CHWIDTH        R0, 0   # 0x059e
        C_CHWIDTH        R1, 1   # 0x05a0
        SZ_GLOBAL_ST_16  R1, R7, R10, 0, 0   # 0x05a2
        C_CHWIDTH        R1, 0   # 0x05a6
        C_MOV            R1, R7   # 0x05a8
        C_MOV            R9, R12   # 0x05aa
        C_BRA            L05b8   # 0x05ac
L05ae:  LD_LOCAL         R1, 12   # 0x05ae
        C_BRA            L05b6   # 0x05b2
L05b4:  C_MOV            R1, R4   # 0x05b4
L05b6:  C_MOV            R9, R3   # 0x05b6
L05b8:  C_CHWIDTH        R6, 0   # 0x05b8
        LD_GLOBAL_IDX    R2, R1, R9, 0, 4   # 0x05ba
        LD_GLOBAL_IDX    R0, R1, R9, 0, 0   # 0x05be
        MOVI             R5, 65535   # 0x05c2
        AND              R3, R2, R5, R0   # 0x05c6
        C_OR             R3, R0   # 0x05ca
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x05cc
        LD_LOCAL         R13, 32   # 0x05d0
        BRA_PRED         0, L0682   # 0x05d4
        SHRI             R3, R0, 16   # 0x05d8
        SHLI             R2, R2, 16   # 0x05dc
        OR               R15, R2, R3, R0   # 0x05e0
        AND              R11, R0, R5, R0   # 0x05e4
        MOVI48           R0, 3435973837   # 0x05e8
        LD_LOCAL         R2, 68   # 0x05ee
        MUL_HI_U         R0, R2, R0, R0   # 0x05f2
        MOVI             R8, 1   # 0x05f6
        C_SHRI           R0, 2   # 0x05fa
        MOVI             R2, 16383   # 0x05fc
        C_MOV            R6, R2   # 0x0600
        MOVI             R2, 1792   # 0x0602
        C_MOV            R3, R2   # 0x0606
L0608:  C_CHWIDTH        R4, 0   # 0x0608
        C_MOV            R2, R11   # 0x060a
        C_MOV            R10, R15   # 0x060c
        C_MOV            R4, R8   # 0x060e
        C_CHWIDTH        R4, 1   # 0x0610
        XOR              R4, R4, R13, R0   # 0x0612
        AND              R4, R4, R6, R0   # 0x0616
        ADDI             R12, R8, 1   # 0x061a
        C_MOV            R15, R12   # 0x061e
        C_CHWIDTH        R15, 1   # 0x0620
        C_CHWIDTH        R15, 0   # 0x0622
        SHLI             R15, R15, 8   # 0x0624
        C_CHWIDTH        R15, 1   # 0x0628
        AND              R15, R15, R3, R0   # 0x062a
        OR               R4, R15, R4, R0   # 0x062e
        C_CHWIDTH        R4, 0   # 0x0632
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x0634
        C_CHWIDTH        R15, 0   # 0x0638
        MOV_P            R4, 0, R8, R0, R0   # 0x063a
        C_CHWIDTH        R4, 1   # 0x063e
        LD_GLOBAL_IDX    R15, R1, R9, 0, 8   # 0x0640
        LD_GLOBAL_IDX    R1, R1, R9, 0, 12   # 0x0644
        SHLI             R1, R1, 16   # 0x0648
        SHRI             R8, R15, 16   # 0x064c
        C_OR             R1, R8   # 0x0650
        C_AND            R15, R5   # 0x0652
        SZ_GLOBAL_ST_16  R4, R1, R15, 0, 2   # 0x0654
        C_CHWIDTH        R4, 0   # 0x0658
        LD_GLOBAL_IDX    R1, R10, R2, 0, 4   # 0x065a
        LD_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x065e
        SHRI             R15, R4, 16   # 0x0662
        SHLI             R8, R1, 16   # 0x0666
        C_OR             R15, R8   # 0x066a
        C_AND            R1, R5   # 0x066c
        C_OR             R1, R4   # 0x066e
        AND              R11, R4, R5, R0   # 0x0670
        SETP_NE_NPI      P0, R0, R1, 0   # 0x0674
        C_MOV            R1, R10   # 0x0678
        C_MOV            R9, R2   # 0x067a
        C_MOV            R8, R12   # 0x067c
        BRA_PRED         0, L0608   # 0x067e
L0682:  MOVI             R10, 1   # 0x0682
        MOVI             R6, 0   # 0x0686
L068a:  C_CHWIDTH        R4, 0   # 0x068a
        MOVI             R2, 0   # 0x068c
        MOVI             R4, 0   # 0x0690
        MOVI             R1, 0   # 0x0694
        MOVI             R0, 0   # 0x0698
        ST_LOCAL         R0, 12   # 0x069c
        ST_LOCAL         R0, 16   # 0x06a0
        ST_LOCAL         R10, 28   # 0x06a4
L06a8:  ST_LOCAL         R2, 20   # 0x06a8
        SETP_LT_NPI      P0, R0, R10, 1   # 0x06ac
        BRA_PRED         0, L06ee   # 0x06b0
        MOVI             R0, 0   # 0x06b4
        C_MOV            R3, R7   # 0x06b8
        C_MOV            R15, R14   # 0x06ba
L06bc:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x06bc
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x06c0
        AND              R3, R8, R5, R0   # 0x06c4
        C_OR             R3, R2   # 0x06c8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x06ca
        BRA_PRED         4, L06f8   # 0x06ce
        SHRI             R3, R2, 16   # 0x06d2
        SHLI             R15, R8, 16   # 0x06d6
        C_OR             R3, R15   # 0x06da
        AND              R15, R2, R5, R0   # 0x06dc
        C_ADDI           R0, 1   # 0x06e0
        SETP_EQ_NP       P0, R0, R10, R0   # 0x06e2
        BRA_PRED         4, L06bc   # 0x06e6
        C_MOV            R9, R10   # 0x06ea
        C_BRA            L0704   # 0x06ec
L06ee:  MOVI             R9, 0   # 0x06ee
        C_MOV            R3, R7   # 0x06f2
        C_MOV            R15, R14   # 0x06f4
        C_BRA            L0704   # 0x06f6
L06f8:  MOVI             R3, 0   # 0x06f8
        ADDI             R9, R0, 1   # 0x06fc
        MOVI             R15, 0   # 0x0700
L0704:  LD_LOCAL         R0, 20   # 0x0704
        C_ADDI           R0, 1   # 0x0708
        ST_LOCAL         R0, 24   # 0x070a
        C_MOV            R2, R7   # 0x070e
        C_MOV            R0, R14   # 0x0710
        C_MOV            R7, R3   # 0x0712
        C_MOV            R14, R15   # 0x0714
L0716:  SETP_LT_NP       P0, R0, R6, R9   # 0x0716
        BRA_PRED         0, L074c   # 0x071a
        SHLI             R3, R7, 16   # 0x071e
        AND              R15, R3, R14, R0   # 0x0722
        ADD              R8, R3, R14, R0   # 0x0726
        C_OR             R3, R14   # 0x072a
        C_ANDN           R3, R8   # 0x072c
        C_OR             R3, R15   # 0x072e
        SHRI             R3, R3, 31   # 0x0730
        SHRI             R15, R7, 16   # 0x0734
        C_ADD            R3, R15   # 0x0738
        C_OR             R3, R8   # 0x073a
        SETP_LT_NPI      P0, R0, R10, 1   # 0x073c
        BRA_PRED         0, L08a6   # 0x0740
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0744
        BRA_PRED         0, L08a6   # 0x0748
L074c:  SETP_NE_NPI      P0, R0, R9, 0   # 0x074c
        BRA_PRED         4, L081a   # 0x0750
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0754
        BRA_PRED         0, L07f2   # 0x0758
        SHLI             R3, R7, 16   # 0x075c
        AND              R15, R3, R14, R0   # 0x0760
        ADD              R8, R3, R14, R0   # 0x0764
        C_OR             R3, R14   # 0x0768
        C_ANDN           R3, R8   # 0x076a
        C_OR             R3, R15   # 0x076c
        SHRI             R3, R3, 31   # 0x076e
        SHRI             R15, R7, 16   # 0x0772
        C_ADD            R3, R15   # 0x0776
        C_OR             R3, R8   # 0x0778
        SETP_NE_NPI      P0, R0, R3, 0   # 0x077a
        BRA_PRED         4, L07f2   # 0x077e
        C_CHWIDTH        R13, 1   # 0x0782
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x0784
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x0788
        SHLI             R15, R15, 16   # 0x078c
        SHRI             R8, R3, 16   # 0x0790
        C_OR             R15, R8   # 0x0794
        LD_GLOBAL_IDX    R8, R7, R14, 0, 8   # 0x0796
        LD_GLOBAL_IDX    R11, R7, R14, 0, 12   # 0x079a
        C_AND            R3, R5   # 0x079e
        SZ_GLOBAL_LD_U8  R13, R15, R3, 0, 1   # 0x07a0
        SZ_GLOBAL_ST_8   R13, R15, R3, 0, 0   # 0x07a4
        SHLI             R11, R11, 16   # 0x07a8
        SHRI             R12, R8, 16   # 0x07ac
        C_OR             R11, R12   # 0x07b0
        C_AND            R8, R5   # 0x07b2
        SZ_GLOBAL_LD_U8  R13, R11, R8, 0, 1   # 0x07b4
        SZ_GLOBAL_ST_8   R13, R11, R8, 0, 0   # 0x07b8
        SZ_GLOBAL_LD_U16 R13, R15, R3, 0, 2   # 0x07bc
        C_CHWIDTH        R3, 1   # 0x07c0
        SZ_GLOBAL_LD_U16 R3, R11, R8, 0, 2   # 0x07c2
        CVT_SEXT         R15, R3, R0, R0   # 0x07c6
        C_CHWIDTH        R3, 0   # 0x07ca
        CVT_SEXT         R3, R13, R0, R0   # 0x07cc
        SETP_LT_NP       P0, R0, R15, R3   # 0x07d0
        BRA_PRED         4, L07f2   # 0x07d4
        C_CHWIDTH        R13, 0   # 0x07d8
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x07da
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x07de
        SHLI             R15, R15, 16   # 0x07e2
        SHRI             R8, R3, 16   # 0x07e6
        OR               R13, R15, R8, R0   # 0x07ea
        C_AND            R3, R5   # 0x07ee
        C_BRA            L0834   # 0x07f0
L07f2:  C_CHWIDTH        R13, 0   # 0x07f2
        LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x07f4
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x07f8
        SHLI             R15, R15, 16   # 0x07fc
        SHRI             R8, R3, 16   # 0x0800
        OR               R12, R15, R8, R0   # 0x0804
        AND              R11, R3, R5, R0   # 0x0808
        ADDI             R9, R9, -1   # 0x080c
        C_MOV            R13, R7   # 0x0810
        C_MOV            R3, R14   # 0x0812
        C_MOV            R15, R2   # 0x0814
        C_MOV            R8, R0   # 0x0816
        C_BRA            L0840   # 0x0818
L081a:  LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x081a
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x081e
        SHLI             R15, R15, 16   # 0x0822
        SHRI             R8, R3, 16   # 0x0826
        OR               R13, R15, R8, R0   # 0x082a
        C_AND            R3, R5   # 0x082e
        MOVI             R9, 0   # 0x0830
L0834:  ADDI             R10, R10, -1   # 0x0834
        C_MOV            R12, R2   # 0x0838
        C_MOV            R11, R0   # 0x083a
        C_MOV            R15, R7   # 0x083c
        C_MOV            R8, R14   # 0x083e
L0840:  SHLI             R0, R4, 16   # 0x0840
        AND              R2, R0, R1, R0   # 0x0844
        ADD              R7, R0, R1, R0   # 0x0848
        C_OR             R0, R1   # 0x084c
        C_ANDN           R0, R7   # 0x084e
        C_OR             R0, R2   # 0x0850
        SHRI             R0, R0, 31   # 0x0852
        SHRI             R2, R4, 16   # 0x0856
        C_ADD            R0, R2   # 0x085a
        C_OR             R0, R7   # 0x085c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x085e
        BRA_PRED         4, L0870   # 0x0862
        ST_LOCAL         R15, 12   # 0x0866
        ST_LOCAL         R8, 16   # 0x086a
        C_BRA            L0896   # 0x086e
L0870:  SHLI             R0, R15, 16   # 0x0870
        ADD              R2, R0, R8, R0   # 0x0874
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x0878
        OR               R7, R0, R8, R0   # 0x087c
        ANDN             R2, R7, R2, R0   # 0x0880
        C_AND            R0, R8   # 0x0884
        C_OR             R0, R2   # 0x0886
        SHRI             R0, R0, 31   # 0x0888
        SHRI             R2, R15, 16   # 0x088c
        C_ADD            R0, R2   # 0x0890
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x0892
L0896:  C_MOV            R2, R12   # 0x0896
        C_MOV            R0, R11   # 0x0898
        C_MOV            R7, R13   # 0x089a
        C_MOV            R14, R3   # 0x089c
        C_MOV            R4, R15   # 0x089e
        C_MOV            R1, R8   # 0x08a0
        BRA              L0716   # 0x08a2
L08a6:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x08a6
        LD_LOCAL         R10, 28   # 0x08aa
        LD_LOCAL         R2, 24   # 0x08ae
        BRA_PRED         4, L06a8   # 0x08b2
        ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x08b6
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x08ba
        C_SHLI           R10, 1   # 0x08be
        LD_LOCAL         R0, 20   # 0x08c0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x08c4
        LD_LOCAL         R1, 12   # 0x08c8
        C_MOV            R7, R1   # 0x08cc
        LD_LOCAL         R2, 16   # 0x08ce
        C_MOV            R14, R2   # 0x08d2
        BRA_PRED         0, L068a   # 0x08d4
        LD_LOCAL         R14, 72   # 0x08d8
        C_RET            224   # 0x08dc
        ST_LOCAL         R14, 44   # 0x08de
        ST_LOCAL         R6, 48   # 0x08e2
        ST_LOCAL         R5, 52   # 0x08e6
        ST_LOCAL         R3, 24   # 0x08ea
        C_MOV            R0, R1   # 0x08ee
        MOVI             R7, 1   # 0x08f0
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x08f4
        MOV_P            R7, 0, R4, R0, R0   # 0x08f8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x08fc
        BRA_PRED         0, L0922   # 0x0900
        MOVI48           R15, 4294967295   # 0x0904
        MOVI             R3, 8   # 0x090a
L090e:  ADDI             R4, R15, 2   # 0x090e
        C_MUL_LO         R4, R3   # 0x0912
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0914
        C_ADDI           R3, 8   # 0x0918
        C_ADDI           R15, 1   # 0x091a
        BRA_PRED         0, L090e   # 0x091c
        C_BRA            L0928   # 0x0920
L0922:  MOVI48           R15, 4294967295   # 0x0922
L0928:  SHLI             R1, R2, 16   # 0x0928
        LD_LOCAL         R0, 24   # 0x092c
        C_ADD            R0, R1   # 0x0930
        ST_LOCAL         R1, 56   # 0x0932
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0936
        SHRI             R3, R2, 16   # 0x093a
        ST_LOCAL         R3, 60   # 0x093e
        ADDI_P           R3, 0, R3, 1   # 0x0942
        C_NEG            R4, R0   # 0x0946
        ANDI             R1, R4, 3   # 0x0948
        ST_LOCAL         R1, 32   # 0x094c
        ADD              R4, R0, R1, R0   # 0x0950
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0954
        ADDI_P           R3, 0, R3, 1   # 0x0958
        MUL_LO           R1, R15, R15, R0   # 0x095c
        SHRI             R0, R1, 31   # 0x0960
        C_ADD            R0, R3   # 0x0964
        C_SHLI           R1, 1   # 0x0966
        ST_LOCAL         R1, 28   # 0x0968
        ADD              R3, R4, R1, R0   # 0x096c
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x0970
        ADDI_P           R0, 0, R0, 1   # 0x0974
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0978
        BRA_PRED         0, L0b02   # 0x097c
        C_CHWIDTH        R0, 1   # 0x0980
        LD_LOCAL         R1, 24   # 0x0982
        C_MOV            R14, R1   # 0x0986
        MOVI             R9, 0   # 0x0988
        C_MOV            R6, R9   # 0x098c
        SUB              R0, R6, R14, R0   # 0x098e
        C_CHWIDTH        R0, 0   # 0x0992
        C_ANDI           R0, 3   # 0x0994
        ADD              R10, R1, R0, R0   # 0x0996
        MOVI             R11, 1   # 0x099a
        SHLI             R12, R15, 1   # 0x099e
        ANDI             R13, R15, -2   # 0x09a2
        ANDI             R0, R15, 1   # 0x09a6
        ST_LOCAL         R0, 12   # 0x09aa
        LD_LOCAL         R0, 28   # 0x09ae
        ADD              R14, R10, R0, R0   # 0x09b2
        MOVI48           R0, 4294901760   # 0x09b6
        MOVI             R3, 255   # 0x09bc
        C_MOV            R6, R3   # 0x09c0
        MOVI             R4, 0   # 0x09c2
        ST_LOCAL         R15, 36   # 0x09c6
        ST_LOCAL         R12, 40   # 0x09ca
L09ce:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x09ce
        BRA_PRED         4, L09dc   # 0x09d2
        MOVI             R8, 0   # 0x09d6
        C_BRA            L0a92   # 0x09da
L09dc:  ST_LOCAL         R4, 20   # 0x09dc
        ST_LOCAL         R9, 16   # 0x09e0
        MOVI             R3, 0   # 0x09e4
        SHLI             R15, R11, 1   # 0x09e8
        MOVI             R8, 0   # 0x09ec
L09f0:  C_CHWIDTH        R5, 0   # 0x09f0
        ADD              R4, R11, R8, R0   # 0x09f2
        MUL_LO           R12, R7, R4, R0   # 0x09f6
        SRAI             R9, R12, 31   # 0x09fa
        SHRI             R9, R9, 16   # 0x09fe
        MADLO            R7, R7, R4, R9   # 0x0a02
        C_AND            R7, R0   # 0x0a06
        SUB              R7, R12, R7, R0   # 0x0a08
        ADD              R9, R14, R3, R0   # 0x0a0c
        ADD              R12, R4, R7, R0   # 0x0a10
        SZ_GLOBAL_ST_16  R12, R2, R9, 0, 0   # 0x0a14
        ADD              R12, R10, R3, R0   # 0x0a18
        ADD              R5, R15, R3, R0   # 0x0a1c
        ADD              R1, R5, R7, R0   # 0x0a20
        C_CHWIDTH        R1, 1   # 0x0a24
        AND              R1, R1, R6, R0   # 0x0a26
        SZ_GLOBAL_ST_16  R1, R2, R12, 0, 0   # 0x0a2a
        C_CHWIDTH        R1, 0   # 0x0a2e
        ADDI             R1, R4, 1   # 0x0a30
        MUL_LO           R4, R7, R1, R0   # 0x0a34
        C_MOV            R0, R13   # 0x0a38
        SRAI             R13, R4, 31   # 0x0a3a
        SHRI             R13, R13, 16   # 0x0a3e
        MADLO            R7, R7, R1, R13   # 0x0a42
        C_MOV            R13, R0   # 0x0a46
        MOVI48           R0, 4294901760   # 0x0a48
        C_AND            R7, R0   # 0x0a4e
        SUB              R7, R4, R7, R0   # 0x0a50
        ADDI             R4, R9, 2   # 0x0a54
        C_ADD            R1, R7   # 0x0a58
        SZ_GLOBAL_ST_16  R1, R2, R4, 0, 0   # 0x0a5a
        ADD              R1, R5, R7, R0   # 0x0a5e
        C_CHWIDTH        R5, 1   # 0x0a62
        ADDI             R5, R1, 2   # 0x0a64
        AND              R5, R5, R6, R0   # 0x0a68
        ADDI             R1, R12, 2   # 0x0a6c
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0a70
        C_ADDI           R3, 4   # 0x0a74
        C_ADDI           R8, 2   # 0x0a76
        SETP_NE_NP       P0, R0, R13, R8   # 0x0a78
        BRA_PRED         0, L09f0   # 0x0a7c
        C_ADD            R11, R8   # 0x0a80
        LD_LOCAL         R15, 36   # 0x0a82
        LD_LOCAL         R9, 16   # 0x0a86
        LD_LOCAL         R12, 40   # 0x0a8a
        LD_LOCAL         R4, 20   # 0x0a8e
L0a92:  C_CHWIDTH        R5, 0   # 0x0a92
        LD_LOCAL         R0, 12   # 0x0a94
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0a98
        MOVI48           R0, 4294901760   # 0x0a9c
        BRA_PRED         0, L0af0   # 0x0aa2
        MUL_LO           R1, R4, R15, R0   # 0x0aa6
        MUL_LO           R3, R7, R11, R0   # 0x0aaa
        C_MOV            R5, R4   # 0x0aae
        SRAI             R4, R3, 31   # 0x0ab0
        SHRI             R4, R4, 16   # 0x0ab4
        MAD_ACC          R4, R7, R11   # 0x0ab8
        C_AND            R4, R0   # 0x0aba
        SUB              R7, R3, R4, R0   # 0x0abc
        LD_LOCAL         R3, 24   # 0x0ac0
        LD_LOCAL         R4, 32   # 0x0ac4
        C_ADD            R3, R4   # 0x0ac8
        C_ADD            R1, R8   # 0x0aca
        C_SHLI           R1, 1   # 0x0acc
        C_ADD            R1, R3   # 0x0ace
        LD_LOCAL         R3, 28   # 0x0ad0
        C_ADD            R3, R1   # 0x0ad4
        ADD              R4, R7, R11, R0   # 0x0ad6
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x0ada
        ADD              R3, R4, R11, R0   # 0x0ade
        C_MOV            R4, R5   # 0x0ae2
        C_CHWIDTH        R5, 1   # 0x0ae4
        AND              R5, R3, R6, R0   # 0x0ae6
        SZ_GLOBAL_ST_16  R5, R2, R1, 0, 0   # 0x0aea
        C_ADDI           R11, 1   # 0x0aee
L0af0:  C_CHWIDTH        R5, 0   # 0x0af0
        C_ADD            R14, R12   # 0x0af2
        C_ADD            R10, R12   # 0x0af4
        C_ADD            R9, R15   # 0x0af6
        C_ADDI           R4, 1   # 0x0af8
        SETP_NE_NP       P0, R0, R4, R15   # 0x0afa
        BRA_PRED         0, L09ce   # 0x0afe
L0b02:  LD_LOCAL         R0, 24   # 0x0b02
        LD_LOCAL         R1, 32   # 0x0b06
        C_ADD            R0, R1   # 0x0b0a
        LD_LOCAL         R7, 56   # 0x0b0c
        ADD              R1, R7, R0, R0   # 0x0b10
        OR               R2, R7, R0, R0   # 0x0b14
        C_ANDN           R2, R1   # 0x0b18
        AND              R3, R7, R0, R0   # 0x0b1a
        C_OR             R2, R3   # 0x0b1e
        LD_LOCAL         R3, 28   # 0x0b20
        C_ADD            R0, R3   # 0x0b24
        C_ADD            R3, R0   # 0x0b26
        ADD              R4, R7, R3, R0   # 0x0b28
        C_NEG            R4, R4   # 0x0b2c
        C_ANDI           R4, 3   # 0x0b2e
        C_ADD            R3, R4   # 0x0b30
        ADD              R4, R7, R0, R0   # 0x0b32
        OR               R5, R7, R0, R0   # 0x0b36
        C_ANDN           R5, R4   # 0x0b3a
        C_AND            R0, R7   # 0x0b3c
        C_OR             R0, R5   # 0x0b3e
        LD_LOCAL         R5, 48   # 0x0b40
        LD_LOCAL         R6, 52   # 0x0b44
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x0b48
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x0b4c
        SHRI             R1, R2, 31   # 0x0b50
        LD_LOCAL         R2, 60   # 0x0b54
        C_ADD            R1, R2   # 0x0b58
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x0b5a
        SHRI             R0, R0, 31   # 0x0b5e
        C_ADD            R0, R2   # 0x0b62
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x0b64
        ADD              R0, R7, R3, R0   # 0x0b68
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x0b6c
        OR               R1, R7, R3, R0   # 0x0b70
        ANDN             R0, R1, R0, R0   # 0x0b74
        AND              R1, R7, R3, R0   # 0x0b78
        C_OR             R0, R1   # 0x0b7c
        SHRI             R0, R0, 31   # 0x0b7e
        C_ADD            R0, R2   # 0x0b82
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0b84
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0b88
        LD_LOCAL         R14, 44   # 0x0b8c
        C_MOV            R1, R15   # 0x0b90
        C_RET            224   # 0x0b92
        ST_LOCAL         R14, 12   # 0x0b94
        MOVI             R0, 0   # 0x0b98
        ST_LOCAL         R1, 16   # 0x0b9c
        ADDI             R5, R1, -1   # 0x0ba0
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0ba4
        BRA_PRED         0, L0cb0   # 0x0ba8
        C_CHWIDTH        R2, 1   # 0x0bac
        MOVI             R9, 0   # 0x0bae
        MOVI             R6, 2   # 0x0bb2
        MOVI             R7, 65535   # 0x0bb6
        MOVI             R10, 0   # 0x0bba
        MOVI             R8, 0   # 0x0bbe
L0bc2:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0bc2
        BRA_PRED         0, L0c34   # 0x0bc6
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0bca
        BRA_PRED         0, L0c24   # 0x0bce
        ADD              R11, R4, R0, R0   # 0x0bd2
        MOVI             R12, 0   # 0x0bd6
L0bda:  ADD              R13, R11, R12, R0   # 0x0bda
        ADD              R15, R12, R10, R0   # 0x0bde
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0be2
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0be6
        ADDI             R14, R15, 1   # 0x0bea
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0bee
        ADDI             R1, R13, 1   # 0x0bf2
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0bf6
        ADDI             R1, R15, 2   # 0x0bfa
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0bfe
        ADDI             R14, R13, 2   # 0x0c02
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0c06
        ADDI             R1, R15, 3   # 0x0c0a
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0c0e
        ADDI             R14, R13, 3   # 0x0c12
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0c16
        C_ADDI           R12, 4   # 0x0c1a
        SETP_NE_NP       P0, R0, R8, R12   # 0x0c1c
        BRA_PRED         0, L0bda   # 0x0c20
L0c24:  C_ADD            R0, R8   # 0x0c24
        ADD              R1, R0, R4, R0   # 0x0c26
        MOVI             R14, 44   # 0x0c2a
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0c2e
        C_ADDI           R0, 1   # 0x0c32
L0c34:  C_CHWIDTH        R2, 1   # 0x0c34
        ADDI             R2, R2, 1   # 0x0c36
        C_CHWIDTH        R2, 0   # 0x0c3a
        ANDI             R10, R2, 7   # 0x0c3c
        MOVI             R8, 4   # 0x0c40
        SETP_LT_NP       P0, R0, R8, R10   # 0x0c44
        BRA_PRED         0, L0c62   # 0x0c48
        MOVI             R9, 0   # 0x0c4c
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0c50
        BRA_PRED         0, L0c80   # 0x0c54
        MOVI             R8, 8   # 0x0c58
        MOVI             R9, 32   # 0x0c5c
        C_BRA            L0c80   # 0x0c60
L0c62:  ADDI             R1, R10, -5   # 0x0c62
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0c66
        BRA_PRED         0, L0c78   # 0x0c6a
        MOVI             R8, 8   # 0x0c6e
        MOVI             R9, 96   # 0x0c72
        C_BRA            L0c80   # 0x0c76
L0c78:  MOVI             R8, 8   # 0x0c78
        MOVI             R9, 64   # 0x0c7c
L0c80:  ANDI             R1, R2, 24   # 0x0c80
        C_ADD            R1, R9   # 0x0c84
        LD_GLOBAL        R14, R6, 28   # 0x0c86
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0c8a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0c8e
        SHLI             R1, R1, 16   # 0x0c92
        SHRI             R14, R15, 16   # 0x0c96
        OR               R9, R1, R14, R0   # 0x0c9a
        AND              R10, R15, R7, R0   # 0x0c9e
        ADD              R1, R0, R8, R0   # 0x0ca2
        C_ADDI           R1, 1   # 0x0ca6
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0ca8
        BRA_PRED         0, L0bc2   # 0x0cac
L0cb0:  LD_LOCAL         R1, 16   # 0x0cb0
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0cb4
        BRA_PRED         0, L0d52   # 0x0cb8
        SUB              R2, R1, R0, R0   # 0x0cbc
        ANDI             R5, R2, 7   # 0x0cc0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0cc4
        C_MOV            R2, R0   # 0x0cc8
        BRA_PRED         0, L0cea   # 0x0cca
        MOVI             R6, 0   # 0x0cce
        C_MOV            R2, R0   # 0x0cd2
L0cd4:  ADD              R7, R4, R2, R0   # 0x0cd4
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0cd8
        C_ADDI           R2, 1   # 0x0cdc
        ADDI             R5, R5, -1   # 0x0cde
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0ce2
        BRA_PRED         0, L0cd4   # 0x0ce6
L0cea:  C_SUB            R0, R1   # 0x0cea
        MOVI48           R5, 4294967288   # 0x0cec
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0cf2
        BRA_PRED         0, L0d52   # 0x0cf6
        ADDI             R0, R2, 7   # 0x0cfa
        C_NEG            R1, R1   # 0x0cfe
        MOVI             R2, 0   # 0x0d00
L0d04:  ADD              R5, R4, R0, R0   # 0x0d04
        ADDI             R6, R5, -7   # 0x0d08
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d0c
        ADDI             R6, R5, -6   # 0x0d10
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d14
        ADDI             R6, R5, -5   # 0x0d18
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d1c
        ADDI             R6, R5, -4   # 0x0d20
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d24
        ADDI             R6, R5, -3   # 0x0d28
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d2c
        ADDI             R6, R5, -2   # 0x0d30
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d34
        ADDI             R6, R5, -1   # 0x0d38
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0d3c
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0d40
        C_ADDI           R0, 8   # 0x0d44
        ADD              R5, R1, R0, R0   # 0x0d46
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0d4a
        BRA_PRED         0, L0d04   # 0x0d4e
L0d52:  LD_LOCAL         R14, 12   # 0x0d52
        C_RET            224   # 0x0d56
        CHWIDTH_MULTI    12, 1   # 0x0d58
        C_MOV            R0, R1   # 0x0d5c
        C_CHWIDTH        R0, 1   # 0x0d5e
        XOR              R3, R0, R2, R0   # 0x0d60
        CHWIDTH_MULTI    13, 0   # 0x0d64
        C_ANDI           R3, 1   # 0x0d68
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d6a
        MOVI             R3, 40961   # 0x0d6e
        C_MOV            R7, R3   # 0x0d72
        C_CHWIDTH        R3, 1   # 0x0d74
        SHRI             R2, R2, 1   # 0x0d76
        XOR              R3, R2, R7, R0   # 0x0d7a
        C_CHWIDTH        R3, 0   # 0x0d7e
        MOV_P            R2, 0, R3, R0, R0   # 0x0d80
        C_CHWIDTH        R2, 1   # 0x0d84
        SHRI             R3, R0, 1   # 0x0d86
        C_CHWIDTH        R3, 1   # 0x0d8a
        XOR              R3, R3, R2, R0   # 0x0d8c
        CHWIDTH_MULTI    12, 0   # 0x0d90
        C_ANDI           R3, 1   # 0x0d94
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0d96
        C_CHWIDTH        R3, 1   # 0x0d9a
        SHRI             R2, R2, 1   # 0x0d9c
        XOR              R3, R2, R7, R0   # 0x0da0
        C_CHWIDTH        R3, 0   # 0x0da4
        SEL              R2, 0, R3, R2, R0   # 0x0da6
        C_CHWIDTH        R2, 1   # 0x0daa
        SHRI             R3, R0, 2   # 0x0dac
        C_CHWIDTH        R3, 1   # 0x0db0
        XOR              R3, R3, R2, R0   # 0x0db2
        CHWIDTH_MULTI    12, 0   # 0x0db6
        C_ANDI           R3, 1   # 0x0dba
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0dbc
        C_CHWIDTH        R3, 1   # 0x0dc0
        SHRI             R2, R2, 1   # 0x0dc2
        XOR              R3, R2, R7, R0   # 0x0dc6
        C_CHWIDTH        R3, 0   # 0x0dca
        SEL              R2, 0, R3, R2, R0   # 0x0dcc
        C_CHWIDTH        R2, 1   # 0x0dd0
        SHRI             R3, R0, 3   # 0x0dd2
        C_CHWIDTH        R3, 1   # 0x0dd6
        XOR              R3, R3, R2, R0   # 0x0dd8
        CHWIDTH_MULTI    12, 0   # 0x0ddc
        C_ANDI           R3, 1   # 0x0de0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0de2
        C_CHWIDTH        R3, 1   # 0x0de6
        SHRI             R2, R2, 1   # 0x0de8
        XOR              R3, R2, R7, R0   # 0x0dec
        C_CHWIDTH        R3, 0   # 0x0df0
        SEL              R2, 0, R3, R2, R0   # 0x0df2
        C_CHWIDTH        R2, 1   # 0x0df6
        SHRI             R3, R0, 4   # 0x0df8
        C_CHWIDTH        R3, 1   # 0x0dfc
        XOR              R3, R3, R2, R0   # 0x0dfe
        CHWIDTH_MULTI    12, 0   # 0x0e02
        C_ANDI           R3, 1   # 0x0e06
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e08
        C_CHWIDTH        R3, 1   # 0x0e0c
        SHRI             R2, R2, 1   # 0x0e0e
        XOR              R3, R2, R7, R0   # 0x0e12
        C_CHWIDTH        R3, 0   # 0x0e16
        SEL              R2, 0, R3, R2, R0   # 0x0e18
        C_CHWIDTH        R2, 1   # 0x0e1c
        SHRI             R3, R0, 5   # 0x0e1e
        C_CHWIDTH        R3, 1   # 0x0e22
        XOR              R3, R3, R2, R0   # 0x0e24
        CHWIDTH_MULTI    12, 0   # 0x0e28
        C_ANDI           R3, 1   # 0x0e2c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e2e
        C_CHWIDTH        R3, 1   # 0x0e32
        SHRI             R2, R2, 1   # 0x0e34
        XOR              R3, R2, R7, R0   # 0x0e38
        C_CHWIDTH        R3, 0   # 0x0e3c
        SEL              R2, 0, R3, R2, R0   # 0x0e3e
        C_CHWIDTH        R2, 1   # 0x0e42
        SHRI             R3, R0, 6   # 0x0e44
        C_CHWIDTH        R3, 1   # 0x0e48
        XOR              R3, R3, R2, R0   # 0x0e4a
        CHWIDTH_MULTI    12, 0   # 0x0e4e
        C_ANDI           R3, 1   # 0x0e52
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0e54
        C_CHWIDTH        R3, 1   # 0x0e58
        SHRI             R2, R2, 1   # 0x0e5a
        XOR              R3, R2, R7, R0   # 0x0e5e
        C_CHWIDTH        R3, 0   # 0x0e62
        SEL              R2, 0, R3, R2, R0   # 0x0e64
        MOVI             R3, 128   # 0x0e68
        C_MOV            R6, R3   # 0x0e6c
        C_CHWIDTH        R3, 1   # 0x0e6e
        AND              R3, R0, R6, R0   # 0x0e70
        C_CHWIDTH        R3, 0   # 0x0e74
        SHRI             R3, R3, 7   # 0x0e76
        ANDI             R4, R2, 1   # 0x0e7a
        C_CHWIDTH        R2, 1   # 0x0e7e
        C_CHWIDTH        R2, 0   # 0x0e80
        SETP_EQ_NP       P0, R0, R3, R4   # 0x0e82
        C_CHWIDTH        R3, 1   # 0x0e86
        SHRI             R2, R2, 1   # 0x0e88
        XOR              R3, R2, R7, R0   # 0x0e8c
        C_CHWIDTH        R3, 0   # 0x0e90
        MOV_P            R3, 0, R2, R0, R0   # 0x0e92
        C_CHWIDTH        R3, 1   # 0x0e96
        SHRI             R2, R0, 8   # 0x0e98
        C_CHWIDTH        R2, 1   # 0x0e9c
        XOR              R2, R3, R2, R0   # 0x0e9e
        CHWIDTH_MULTI    12, 0   # 0x0ea2
        C_ANDI           R2, 1   # 0x0ea6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0ea8
        SHRI             R2, R3, 1   # 0x0eac
        C_CHWIDTH        R3, 1   # 0x0eb0
        XOR              R3, R2, R7, R0   # 0x0eb2
        C_CHWIDTH        R3, 0   # 0x0eb6
        SEL              R2, 0, R3, R2, R0   # 0x0eb8
        C_CHWIDTH        R2, 1   # 0x0ebc
        SHRI             R3, R0, 9   # 0x0ebe
        C_CHWIDTH        R3, 1   # 0x0ec2
        XOR              R3, R3, R2, R0   # 0x0ec4
        CHWIDTH_MULTI    12, 0   # 0x0ec8
        C_ANDI           R3, 1   # 0x0ecc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ece
        C_CHWIDTH        R3, 1   # 0x0ed2
        SHRI             R2, R2, 1   # 0x0ed4
        XOR              R3, R2, R7, R0   # 0x0ed8
        C_CHWIDTH        R3, 0   # 0x0edc
        SEL              R2, 0, R3, R2, R0   # 0x0ede
        C_CHWIDTH        R2, 1   # 0x0ee2
        SHRI             R3, R0, 10   # 0x0ee4
        C_CHWIDTH        R3, 1   # 0x0ee8
        XOR              R3, R3, R2, R0   # 0x0eea
        CHWIDTH_MULTI    12, 0   # 0x0eee
        C_ANDI           R3, 1   # 0x0ef2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0ef4
        C_CHWIDTH        R3, 1   # 0x0ef8
        SHRI             R2, R2, 1   # 0x0efa
        XOR              R3, R2, R7, R0   # 0x0efe
        C_CHWIDTH        R3, 0   # 0x0f02
        SEL              R2, 0, R3, R2, R0   # 0x0f04
        C_CHWIDTH        R2, 1   # 0x0f08
        SHRI             R3, R0, 11   # 0x0f0a
        C_CHWIDTH        R3, 1   # 0x0f0e
        XOR              R3, R3, R2, R0   # 0x0f10
        CHWIDTH_MULTI    12, 0   # 0x0f14
        C_ANDI           R3, 1   # 0x0f18
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f1a
        C_CHWIDTH        R3, 1   # 0x0f1e
        SHRI             R2, R2, 1   # 0x0f20
        XOR              R3, R2, R7, R0   # 0x0f24
        C_CHWIDTH        R3, 0   # 0x0f28
        SEL              R2, 0, R3, R2, R0   # 0x0f2a
        C_CHWIDTH        R2, 1   # 0x0f2e
        SHRI             R3, R0, 12   # 0x0f30
        C_CHWIDTH        R3, 1   # 0x0f34
        XOR              R3, R3, R2, R0   # 0x0f36
        CHWIDTH_MULTI    12, 0   # 0x0f3a
        C_ANDI           R3, 1   # 0x0f3e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f40
        C_CHWIDTH        R3, 1   # 0x0f44
        SHRI             R2, R2, 1   # 0x0f46
        XOR              R3, R2, R7, R0   # 0x0f4a
        C_CHWIDTH        R3, 0   # 0x0f4e
        SEL              R2, 0, R3, R2, R0   # 0x0f50
        C_CHWIDTH        R2, 1   # 0x0f54
        SHRI             R3, R0, 13   # 0x0f56
        C_CHWIDTH        R3, 1   # 0x0f5a
        XOR              R3, R3, R2, R0   # 0x0f5c
        CHWIDTH_MULTI    12, 0   # 0x0f60
        C_ANDI           R3, 1   # 0x0f64
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f66
        C_CHWIDTH        R3, 1   # 0x0f6a
        SHRI             R2, R2, 1   # 0x0f6c
        XOR              R3, R2, R7, R0   # 0x0f70
        C_CHWIDTH        R3, 0   # 0x0f74
        SEL              R2, 0, R3, R2, R0   # 0x0f76
        C_CHWIDTH        R2, 1   # 0x0f7a
        SHRI             R3, R0, 14   # 0x0f7c
        C_CHWIDTH        R3, 1   # 0x0f80
        XOR              R3, R3, R2, R0   # 0x0f82
        CHWIDTH_MULTI    12, 0   # 0x0f86
        C_ANDI           R3, 1   # 0x0f8a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0f8c
        C_CHWIDTH        R3, 1   # 0x0f90
        SHRI             R2, R2, 1   # 0x0f92
        XOR              R3, R2, R7, R0   # 0x0f96
        C_CHWIDTH        R3, 0   # 0x0f9a
        SEL              R2, 0, R3, R2, R0   # 0x0f9c
        SHRI             R0, R0, 15   # 0x0fa0
        ANDI             R3, R2, 1   # 0x0fa4
        C_CHWIDTH        R2, 1   # 0x0fa8
        C_CHWIDTH        R2, 0   # 0x0faa
        SETP_EQ_NP       P0, R0, R0, R3   # 0x0fac
        SHRI             R0, R2, 1   # 0x0fb0
        C_CHWIDTH        R2, 1   # 0x0fb4
        XOR              R2, R0, R7, R0   # 0x0fb6
        C_CHWIDTH        R2, 0   # 0x0fba
        MOV_P            R2, 0, R0, R0, R0   # 0x0fbc
        C_CHWIDTH        R2, 1   # 0x0fc0
        SHRI             R0, R1, 16   # 0x0fc2
        C_MOV            R5, R0   # 0x0fc6
        C_CHWIDTH        R0, 1   # 0x0fc8
        XOR              R0, R2, R5, R0   # 0x0fca
        CHWIDTH_MULTI    5, 0   # 0x0fce
        C_ANDI           R0, 1   # 0x0fd2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0fd4
        SHRI             R0, R2, 1   # 0x0fd8
        C_CHWIDTH        R2, 1   # 0x0fdc
        XOR              R2, R0, R7, R0   # 0x0fde
        C_CHWIDTH        R2, 0   # 0x0fe2
        SEL              R0, 0, R2, R0, R0   # 0x0fe4
        SHRI             R2, R1, 17   # 0x0fe8
        C_XOR            R2, R0   # 0x0fec
        C_CHWIDTH        R0, 1   # 0x0fee
        C_CHWIDTH        R0, 0   # 0x0ff0
        C_ANDI           R2, 1   # 0x0ff2
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0ff4
        C_CHWIDTH        R2, 1   # 0x0ff8
        SHRI             R0, R0, 1   # 0x0ffa
        XOR              R2, R0, R7, R0   # 0x0ffe
        C_CHWIDTH        R2, 0   # 0x1002
        SEL              R0, 0, R2, R0, R0   # 0x1004
        SHRI             R2, R1, 18   # 0x1008
        C_XOR            R2, R0   # 0x100c
        C_CHWIDTH        R0, 1   # 0x100e
        C_CHWIDTH        R0, 0   # 0x1010
        C_ANDI           R2, 1   # 0x1012
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1014
        C_CHWIDTH        R2, 1   # 0x1018
        SHRI             R0, R0, 1   # 0x101a
        XOR              R2, R0, R7, R0   # 0x101e
        C_CHWIDTH        R2, 0   # 0x1022
        SEL              R0, 0, R2, R0, R0   # 0x1024
        SHRI             R2, R1, 19   # 0x1028
        C_XOR            R2, R0   # 0x102c
        C_CHWIDTH        R0, 1   # 0x102e
        C_CHWIDTH        R0, 0   # 0x1030
        C_ANDI           R2, 1   # 0x1032
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1034
        C_CHWIDTH        R2, 1   # 0x1038
        SHRI             R0, R0, 1   # 0x103a
        XOR              R2, R0, R7, R0   # 0x103e
        C_CHWIDTH        R2, 0   # 0x1042
        SEL              R0, 0, R2, R0, R0   # 0x1044
        SHRI             R2, R1, 20   # 0x1048
        C_XOR            R2, R0   # 0x104c
        C_CHWIDTH        R0, 1   # 0x104e
        C_CHWIDTH        R0, 0   # 0x1050
        C_ANDI           R2, 1   # 0x1052
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1054
        C_CHWIDTH        R2, 1   # 0x1058
        SHRI             R0, R0, 1   # 0x105a
        XOR              R2, R0, R7, R0   # 0x105e
        C_CHWIDTH        R2, 0   # 0x1062
        SEL              R0, 0, R2, R0, R0   # 0x1064
        SHRI             R2, R1, 21   # 0x1068
        C_XOR            R2, R0   # 0x106c
        C_CHWIDTH        R0, 1   # 0x106e
        C_CHWIDTH        R0, 0   # 0x1070
        C_ANDI           R2, 1   # 0x1072
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1074
        C_CHWIDTH        R2, 1   # 0x1078
        SHRI             R0, R0, 1   # 0x107a
        XOR              R2, R0, R7, R0   # 0x107e
        C_CHWIDTH        R2, 0   # 0x1082
        SEL              R0, 0, R2, R0, R0   # 0x1084
        SHRI             R2, R1, 22   # 0x1088
        C_XOR            R2, R0   # 0x108c
        C_CHWIDTH        R0, 1   # 0x108e
        C_CHWIDTH        R0, 0   # 0x1090
        C_ANDI           R2, 1   # 0x1092
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1094
        C_CHWIDTH        R2, 1   # 0x1098
        SHRI             R0, R0, 1   # 0x109a
        XOR              R2, R0, R7, R0   # 0x109e
        C_CHWIDTH        R2, 0   # 0x10a2
        SEL              R0, 0, R2, R0, R0   # 0x10a4
        C_CHWIDTH        R2, 1   # 0x10a8
        AND              R2, R5, R6, R0   # 0x10aa
        C_CHWIDTH        R2, 0   # 0x10ae
        SHRI             R2, R2, 7   # 0x10b0
        ANDI             R3, R0, 1   # 0x10b4
        C_CHWIDTH        R0, 1   # 0x10b8
        C_CHWIDTH        R0, 0   # 0x10ba
        SETP_EQ_NP       P0, R0, R2, R3   # 0x10bc
        C_CHWIDTH        R2, 1   # 0x10c0
        SHRI             R0, R0, 1   # 0x10c2
        XOR              R2, R0, R7, R0   # 0x10c6
        C_CHWIDTH        R2, 0   # 0x10ca
        MOV_P            R2, 0, R0, R0, R0   # 0x10cc
        SHRI             R0, R1, 24   # 0x10d0
        C_XOR            R0, R2   # 0x10d4
        C_CHWIDTH        R2, 1   # 0x10d6
        C_CHWIDTH        R2, 0   # 0x10d8
        C_ANDI           R0, 1   # 0x10da
        SETP_NE_NPI      P0, R0, R0, 0   # 0x10dc
        SHRI             R0, R2, 1   # 0x10e0
        C_CHWIDTH        R2, 1   # 0x10e4
        XOR              R2, R0, R7, R0   # 0x10e6
        C_CHWIDTH        R2, 0   # 0x10ea
        SEL              R0, 0, R2, R0, R0   # 0x10ec
        SHRI             R2, R1, 25   # 0x10f0
        C_XOR            R2, R0   # 0x10f4
        C_CHWIDTH        R0, 1   # 0x10f6
        C_CHWIDTH        R0, 0   # 0x10f8
        C_ANDI           R2, 1   # 0x10fa
        SETP_NE_NPI      P0, R0, R2, 0   # 0x10fc
        C_CHWIDTH        R2, 1   # 0x1100
        SHRI             R0, R0, 1   # 0x1102
        XOR              R2, R0, R7, R0   # 0x1106
        C_CHWIDTH        R2, 0   # 0x110a
        SEL              R0, 0, R2, R0, R0   # 0x110c
        SHRI             R2, R1, 26   # 0x1110
        C_XOR            R2, R0   # 0x1114
        C_CHWIDTH        R0, 1   # 0x1116
        C_CHWIDTH        R0, 0   # 0x1118
        C_ANDI           R2, 1   # 0x111a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x111c
        C_CHWIDTH        R2, 1   # 0x1120
        SHRI             R0, R0, 1   # 0x1122
        XOR              R2, R0, R7, R0   # 0x1126
        C_CHWIDTH        R2, 0   # 0x112a
        SEL              R0, 0, R2, R0, R0   # 0x112c
        SHRI             R2, R1, 27   # 0x1130
        C_XOR            R2, R0   # 0x1134
        C_CHWIDTH        R0, 1   # 0x1136
        C_CHWIDTH        R0, 0   # 0x1138
        C_ANDI           R2, 1   # 0x113a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x113c
        C_CHWIDTH        R2, 1   # 0x1140
        SHRI             R0, R0, 1   # 0x1142
        XOR              R2, R0, R7, R0   # 0x1146
        C_CHWIDTH        R2, 0   # 0x114a
        SEL              R0, 0, R2, R0, R0   # 0x114c
        SHRI             R2, R1, 28   # 0x1150
        C_XOR            R2, R0   # 0x1154
        C_CHWIDTH        R0, 1   # 0x1156
        C_CHWIDTH        R0, 0   # 0x1158
        C_ANDI           R2, 1   # 0x115a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x115c
        C_CHWIDTH        R2, 1   # 0x1160
        SHRI             R0, R0, 1   # 0x1162
        XOR              R2, R0, R7, R0   # 0x1166
        C_CHWIDTH        R2, 0   # 0x116a
        SEL              R0, 0, R2, R0, R0   # 0x116c
        SHRI             R2, R1, 29   # 0x1170
        C_XOR            R2, R0   # 0x1174
        C_CHWIDTH        R0, 1   # 0x1176
        C_CHWIDTH        R0, 0   # 0x1178
        C_ANDI           R2, 1   # 0x117a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x117c
        C_CHWIDTH        R2, 1   # 0x1180
        SHRI             R0, R0, 1   # 0x1182
        XOR              R2, R0, R7, R0   # 0x1186
        C_CHWIDTH        R2, 0   # 0x118a
        SEL              R0, 0, R2, R0, R0   # 0x118c
        SHRI             R2, R1, 30   # 0x1190
        C_XOR            R2, R0   # 0x1194
        C_CHWIDTH        R0, 1   # 0x1196
        C_CHWIDTH        R0, 0   # 0x1198
        C_ANDI           R2, 1   # 0x119a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x119c
        C_CHWIDTH        R2, 1   # 0x11a0
        SHRI             R0, R0, 1   # 0x11a2
        XOR              R2, R0, R7, R0   # 0x11a6
        C_CHWIDTH        R2, 0   # 0x11aa
        SEL              R0, 0, R2, R0, R0   # 0x11ac
        SHRI             R1, R1, 31   # 0x11b0
        ANDI             R2, R0, 1   # 0x11b4
        C_CHWIDTH        R0, 1   # 0x11b8
        C_CHWIDTH        R0, 0   # 0x11ba
        SETP_EQ_NP       P0, R0, R1, R2   # 0x11bc
        C_CHWIDTH        R1, 1   # 0x11c0
        SHRI             R0, R0, 1   # 0x11c2
        XOR              R1, R0, R7, R0   # 0x11c6
        C_CHWIDTH        R1, 0   # 0x11ca
        MOV_P            R1, 0, R0, R0, R0   # 0x11cc
        MOVI             R0, 65535   # 0x11d0
        C_AND            R1, R0   # 0x11d4
        C_RET            224   # 0x11d6
        MOVI             R15, 2   # 0x11d8
        LD_GLOBAL        R15, R15, 24   # 0x11dc
        SRD              R0, 3   # 0x11e0
        C_ADD            R15, R0   # 0x11e2
        ST_LOCAL         R8, 76   # 0x11e4
        ST_LOCAL         R9, 80   # 0x11e8
        ST_LOCAL         R10, 84   # 0x11ec
        ST_LOCAL         R11, 88   # 0x11f0
        ST_LOCAL         R12, 92   # 0x11f4
        ST_LOCAL         R13, 96   # 0x11f8
        ST_LOCAL         R14, 64   # 0x11fc
        ST_LOCAL         R5, 72   # 0x1200
        C_MOV            R0, R2   # 0x1204
        C_CHWIDTH        R2, 1   # 0x1206
        ST_LOCAL         R1, 56   # 0x1208
        MOVI             R1, 32   # 0x120c
        SZ_GLOBAL_LD_U16 R2, R15, R1, 0, 0   # 0x1210
        C_CHWIDTH        R2, 0   # 0x1214
        ST_LOCAL         R2, 68   # 0x1216
        MOVI             R10, 0   # 0x121a
        ST_GLOBAL        R10, R15, 28   # 0x121e
        ST_GLOBAL        R10, R15, 24   # 0x1222
        ST_GLOBAL        R10, R15, 20   # 0x1226
        ST_GLOBAL        R10, R15, 16   # 0x122a
        ST_GLOBAL        R10, R15, 12   # 0x122e
        ST_GLOBAL        R10, R15, 8   # 0x1232
        ST_GLOBAL        R10, R15, 4   # 0x1236
        C_ST_GLOBAL      R10, R15   # 0x123a
        SZ_GLOBAL_LD_U8  R2, R0, R3, 0, 0   # 0x123c
        C_MOV            R1, R2   # 0x1240
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1242
        MOVI             R11, 0   # 0x1246
        MOVI             R2, 0   # 0x124a
        ST_LOCAL         R2, 32   # 0x124e
        ST_LOCAL         R2, 36   # 0x1252
        ST_LOCAL         R2, 40   # 0x1256
        ST_LOCAL         R2, 28   # 0x125a
        ST_LOCAL         R2, 52   # 0x125e
        BRA_PRED         0, L1562   # 0x1262
        ST_LOCAL         R6, 60   # 0x1266
        ST_LOCAL         R4, 24   # 0x126a
        ST_LOCAL         R2, 44   # 0x126e
        MOVI             R2, 255   # 0x1272
        C_MOV            R14, R2   # 0x1276
        MOVI             R2, 223   # 0x1278
        C_MOV            R7, R2   # 0x127c
        ST_LOCAL         R7, 20   # 0x127e
        MOVI             R2, 0   # 0x1282
        ST_LOCAL         R2, 48   # 0x1286
        ST_LOCAL         R2, 32   # 0x128a
        ST_LOCAL         R2, 36   # 0x128e
        ST_LOCAL         R2, 40   # 0x1292
        ST_LOCAL         R2, 28   # 0x1296
        ST_LOCAL         R2, 52   # 0x129a
        MOVI             R5, 0   # 0x129e
        ST_LOCAL         R2, 12   # 0x12a2
        ST_LOCAL         R2, 16   # 0x12a6
        MOVI             R4, 0   # 0x12aa
        MOVI             R9, 0   # 0x12ae
        C_MOV            R6, R1   # 0x12b2
        MOVI             R13, 0   # 0x12b4
        C_MOV            R8, R3   # 0x12b8
L12ba:  C_CHWIDTH        R7, 1   # 0x12ba
        AND              R7, R6, R14, R0   # 0x12bc
        C_CHWIDTH        R7, 0   # 0x12c0
        SETP_NE_NPI      P0, R0, R7, 44   # 0x12c2
        ADDI             R12, R8, 1   # 0x12c6
        BRA_PRED         4, L1526   # 0x12ca
        MOVI             R2, 3   # 0x12ce
        SETP_LT_NP       P0, R0, R2, R13   # 0x12d2
        BRA_PRED         4, L135a   # 0x12d6
        MOVI             R2, 5   # 0x12da
        SETP_LT_NP       P0, R0, R2, R13   # 0x12de
        BRA_PRED         0, L138a   # 0x12e2
        SETP_EQ_NPI      P0, R0, R13, 4   # 0x12e6
        BRA_PRED         0, L1422   # 0x12ea
        SETP_EQ_NPI      P0, R0, R13, 5   # 0x12ee
        BRA_PRED         4, L150e   # 0x12f2
        CHWIDTH_MULTI    132, 1   # 0x12f6
        ADDI             R7, R6, -58   # 0x12fa
        AND              R2, R7, R14, R0   # 0x12fe
        CHWIDTH_MULTI    132, 0   # 0x1302
        MOVI             R7, 246   # 0x1306
        SETP_LT_U_NP     P1, R0, R2, R7   # 0x130a
        MOVI             R2, 5   # 0x130e
        MOVI             R7, 1   # 0x1312
        SEL              R13, 1, R7, R2, R0   # 0x1316
        C_CHWIDTH        R2, 1   # 0x131a
        LD_LOCAL         R7, 20   # 0x131c
        AND              R2, R6, R7, R0   # 0x1320
        C_CHWIDTH        R2, 0   # 0x1324
        SETP_EQ_NPI      P0, R0, R2, 69   # 0x1326
        MOVI             R2, 3   # 0x132a
        MOV_P            R13, 0, R2, R0, R0   # 0x132e
        ADDI             R2, R9, 1   # 0x1332
        LD_LOCAL         R6, 48   # 0x1336
        MOV_P            R6, 1, R2, R0, R0   # 0x133a
        MOV_P            R11, 1, R2, R0, R0   # 0x133e
        MOV_P            R9, 1, R2, R0, R0   # 0x1342
        MOV_P            R9, 0, R2, R0, R0   # 0x1346
        MOV_P            R11, 0, R2, R0, R0   # 0x134a
        MOV_P            R6, 0, R2, R0, R0   # 0x134e
        ST_LOCAL         R6, 48   # 0x1352
        BRA              L150e   # 0x1356
L135a:  SETP_EQ_NPI      P0, R0, R13, 0   # 0x135a
        BRA_PRED         0, L13e0   # 0x135e
        SETP_EQ_NPI      P0, R0, R13, 2   # 0x1362
        BRA_PRED         0, L14a6   # 0x1366
        SETP_EQ_NPI      P0, R0, R13, 3   # 0x136a
        BRA_PRED         4, L150e   # 0x136e
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x1372
        BRA_PRED         0, L1382   # 0x1376
        SETP_NE_NPI      P0, R0, R7, 43   # 0x137a
        BRA_PRED         0, L14e2   # 0x137e
L1382:  MOVI             R13, 6   # 0x1382
        BRA              L14e6   # 0x1386
L138a:  SETP_EQ_NPI      P0, R0, R13, 6   # 0x138a
        BRA_PRED         0, L1478   # 0x138e
        SETP_EQ_NPI      P0, R0, R13, 7   # 0x1392
        BRA_PRED         4, L150e   # 0x1396
        CHWIDTH_MULTI    132, 1   # 0x139a
        ADDI             R7, R6, -58   # 0x139e
        AND              R2, R7, R14, R0   # 0x13a2
        C_CHWIDTH        R2, 0   # 0x13a6
        MOVI             R6, 246   # 0x13a8
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x13ac
        MOVI             R2, 1   # 0x13b0
        MOVI             R6, 7   # 0x13b4
        SEL              R13, 0, R2, R6, R0   # 0x13b8
        ADDI             R2, R10, 1   # 0x13bc
        MOV_P            R10, 0, R2, R0, R0   # 0x13c0
        LD_LOCAL         R6, 12   # 0x13c4
        MOV_P            R6, 0, R2, R0, R0   # 0x13c8
        ST_LOCAL         R6, 12   # 0x13cc
        LD_LOCAL         R6, 28   # 0x13d0
        MOV_P            R6, 0, R2, R0, R0   # 0x13d4
        ST_LOCAL         R6, 28   # 0x13d8
        BRA              L150e   # 0x13dc
L13e0:  CHWIDTH_MULTI    68, 1   # 0x13e0
        ADDI             R6, R6, -58   # 0x13e4
        AND              R2, R6, R14, R0   # 0x13e8
        CHWIDTH_MULTI    68, 0   # 0x13ec
        MOVI             R6, 245   # 0x13f0
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x13f4
        MOVI             R13, 4   # 0x13f8
        BRA_PRED         0, L1500   # 0x13fc
        MOVI             R13, 2   # 0x1400
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x1404
        BRA_PRED         0, L1500   # 0x1408
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x140c
        BRA_PRED         0, L1500   # 0x1410
        SETP_NE_NPI      P0, R0, R7, 46   # 0x1414
        BRA_PRED         0, L14f2   # 0x1418
        MOVI             R13, 5   # 0x141c
        C_BRA            L1500   # 0x1420
L1422:  CHWIDTH_MULTI    68, 1   # 0x1422
        ADDI             R6, R6, -58   # 0x1426
        AND              R2, R6, R14, R0   # 0x142a
        CHWIDTH_MULTI    68, 0   # 0x142e
        MOVI             R6, 246   # 0x1432
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x1436
        MOVI             R2, 1   # 0x143a
        MOVI             R6, 4   # 0x143e
        SEL              R13, 1, R2, R6, R0   # 0x1442
        SETP_EQ_NPI      P0, R0, R7, 46   # 0x1446
        MOVI             R2, 5   # 0x144a
        MOV_P            R13, 0, R2, R0, R0   # 0x144e
        ADDI             R2, R4, 1   # 0x1452
        LD_LOCAL         R6, 32   # 0x1456
        MOV_P            R6, 1, R2, R0, R0   # 0x145a
        MOV_P            R5, 1, R2, R0, R0   # 0x145e
        MOV_P            R4, 1, R2, R0, R0   # 0x1462
        MOV_P            R4, 0, R2, R0, R0   # 0x1466
        MOV_P            R5, 0, R2, R0, R0   # 0x146a
        MOV_P            R6, 0, R2, R0, R0   # 0x146e
        ST_LOCAL         R6, 32   # 0x1472
        C_BRA            L150e   # 0x1476
L1478:  CHWIDTH_MULTI    132, 1   # 0x1478
        ADDI             R7, R6, -58   # 0x147c
        AND              R2, R7, R14, R0   # 0x1480
        C_CHWIDTH        R2, 0   # 0x1484
        MOVI             R6, 246   # 0x1486
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x148a
        MOVI             R2, 1   # 0x148e
        MOVI             R6, 7   # 0x1492
        SEL              R13, 0, R2, R6, R0   # 0x1496
        LD_LOCAL         R2, 44   # 0x149a
        C_ADDI           R2, 1   # 0x149e
        ST_LOCAL         R2, 44   # 0x14a0
        C_BRA            L150e   # 0x14a4
L14a6:  SETP_EQ_NPI      P0, R0, R7, 46   # 0x14a6
        MOVI             R2, 5   # 0x14aa
        MOVI             R7, 1   # 0x14ae
        SEL              R2, 0, R2, R7, R0   # 0x14b2
        C_CHWIDTH        R7, 1   # 0x14b6
        ADDI             R7, R6, -58   # 0x14b8
        C_CHWIDTH        R6, 1   # 0x14bc
        AND              R6, R7, R14, R0   # 0x14be
        CHWIDTH_MULTI    192, 0   # 0x14c2
        MOVI             R7, 246   # 0x14c6
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x14ca
        MOVI             R6, 4   # 0x14ce
        SEL              R13, 0, R2, R6, R0   # 0x14d2
        LD_LOCAL         R2, 40   # 0x14d6
        C_ADDI           R2, 1   # 0x14da
        ST_LOCAL         R2, 40   # 0x14dc
        C_BRA            L150e   # 0x14e0
L14e2:  MOVI             R13, 1   # 0x14e2
L14e6:  LD_LOCAL         R2, 36   # 0x14e6
        C_ADDI           R2, 1   # 0x14ea
        ST_LOCAL         R2, 36   # 0x14ec
        C_BRA            L150e   # 0x14f0
L14f2:  MOVI             R13, 1   # 0x14f2
        C_ADDI           R10, 1   # 0x14f6
        ST_LOCAL         R10, 12   # 0x14f8
        ST_LOCAL         R10, 28   # 0x14fc
L1500:  LD_LOCAL         R2, 16   # 0x1500
        C_ADDI           R2, 1   # 0x1504
        ST_LOCAL         R2, 52   # 0x1506
        ST_LOCAL         R2, 16   # 0x150a
L150e:  SZ_GLOBAL_LD_U8  R6, R0, R8, 0, 1   # 0x150e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1512
        BRA_PRED         0, L1526   # 0x1516
        SETP_EQ_NPI      P0, R0, R13, 1   # 0x151a
        BRA_PRED         0, L1526   # 0x151e
        C_MOV            R8, R12   # 0x1522
        C_BRA            L154c   # 0x1524
L1526:  LD_GLOBAL_IDX    R2, R15, R13, 1, 0   # 0x1526
        C_ADDI           R2, 1   # 0x152a
        ST_GLOBAL_IDX    R2, R15, R13, 1, 0   # 0x152c
        SZ_GLOBAL_LD_U8  R4, R0, R12, 0, 0   # 0x1530
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x1534
        BRA_PRED         0, L1550   # 0x1538
        MOVI             R13, 0   # 0x153c
        C_MOV            R6, R4   # 0x1540
        C_MOV            R4, R5   # 0x1542
        C_MOV            R9, R11   # 0x1544
        LD_LOCAL         R10, 12   # 0x1546
        C_MOV            R8, R12   # 0x154a
L154c:  BRA              L12ba   # 0x154c
L1550:  C_CHWIDTH        R7, 0   # 0x1550
        LD_LOCAL         R10, 44   # 0x1552
        LD_LOCAL         R11, 48   # 0x1556
        LD_LOCAL         R4, 24   # 0x155a
        LD_LOCAL         R6, 60   # 0x155e
L1562:  C_CHWIDTH        R6, 1   # 0x1562
        LD_LOCAL         R5, 56   # 0x1564
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1568
        SHLI             R7, R0, 16   # 0x156c
        CVT_SEXT         R14, R6, R0, R0   # 0x1570
        ADD              R13, R3, R5, R0   # 0x1574
        SHRI             R12, R0, 16   # 0x1578
        BRA_PRED         0, L15fe   # 0x157c
        C_CHWIDTH        R6, 0   # 0x1580
        C_MOV            R6, R4   # 0x1582
        ADD              R2, R3, R7, R0   # 0x1584
        ADD              R1, R14, R7, R0   # 0x1588
        C_ADD            R2, R14   # 0x158c
        C_NOT            R2, R2   # 0x158e
        C_MOV            R5, R3   # 0x1590
L1592:  SZ_GLOBAL_LD_U8  R4, R0, R5, 0, 0   # 0x1592
        SETP_EQ_NPI      P0, R0, R4, 44   # 0x1596
        BRA_PRED         0, L15aa   # 0x159a
        C_CHWIDTH        R4, 1   # 0x159e
        XOR              R4, R4, R6, R0   # 0x15a0
        C_CHWIDTH        R4, 0   # 0x15a4
        SZ_GLOBAL_ST_8   R4, R0, R5, 0, 0   # 0x15a6
L15aa:  ADD              R4, R14, R5, R0   # 0x15aa
        OR               R8, R7, R4, R0   # 0x15ae
        C_AND            R8, R2   # 0x15b2
        AND              R9, R7, R4, R0   # 0x15b4
        C_OR             R8, R9   # 0x15b8
        C_ADD            R5, R1   # 0x15ba
        ADD              R9, R7, R13, R0   # 0x15bc
        SETP_LT_U_NP     P0, R0, R5, R9   # 0x15c0
        OR               R5, R7, R13, R0   # 0x15c4
        C_ANDN           R5, R9   # 0x15c8
        AND              R9, R7, R13, R0   # 0x15ca
        C_OR             R5, R9   # 0x15ce
        SHRI             R5, R5, 31   # 0x15d0
        SHRI             R8, R8, 31   # 0x15d4
        SETP_EQ_NP       P1, R0, R8, R5   # 0x15d8
        C_ADD            R5, R12   # 0x15dc
        C_ADD            R8, R12   # 0x15de
        SETP_LT_U_NP     P2, R0, R8, R5   # 0x15e0
        C_SUB            R2, R14   # 0x15e4
        C_MOV            R5, R4   # 0x15e6
        BRA_PRED         2, L15f4   # 0x15e8
        PAND             P0, 1, 0   # 0x15ec
        C_MOV            R5, R4   # 0x15ee
        BRA_PRED         4, L15f6   # 0x15f0
L15f4:  C_BRA            L1592   # 0x15f4
L15f6:  C_CHWIDTH        R1, 1   # 0x15f6
        SZ_GLOBAL_LD_U8  R1, R0, R3, 0, 0   # 0x15f8
        C_CHWIDTH        R1, 0   # 0x15fc
L15fe:  C_CHWIDTH        R6, 0   # 0x15fe
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1600
        BRA_PRED         0, L1902   # 0x1604
        ST_LOCAL         R10, 44   # 0x1608
        MOVI             R2, 0   # 0x160c
        MOVI             R4, 255   # 0x1610
        MOVI             R5, 223   # 0x1614
        C_MOV            R6, R5   # 0x1618
        ST_LOCAL         R6, 60   # 0x161a
        LD_LOCAL         R5, 32   # 0x161e
        ST_LOCAL         R5, 20   # 0x1622
        ST_LOCAL         R11, 24   # 0x1626
        LD_LOCAL         R6, 28   # 0x162a
        ST_LOCAL         R6, 16   # 0x162e
        C_MOV            R10, R11   # 0x1632
        C_MOV            R11, R5   # 0x1634
        ST_LOCAL         R10, 48   # 0x1636
        ST_LOCAL         R6, 12   # 0x163a
        C_MOV            R5, R3   # 0x163e
L1640:  C_CHWIDTH        R6, 0   # 0x1640
        C_CHWIDTH        R8, 1   # 0x1642
        AND              R8, R1, R4, R0   # 0x1644
        C_CHWIDTH        R8, 0   # 0x1648
        SETP_NE_NPI      P0, R0, R8, 44   # 0x164a
        ADDI             R9, R5, 1   # 0x164e
        BRA_PRED         4, L18ca   # 0x1652
        MOVI             R6, 3   # 0x1656
        SETP_LT_NP       P0, R0, R6, R2   # 0x165a
        BRA_PRED         4, L16ea   # 0x165e
        MOVI             R6, 5   # 0x1662
        SETP_LT_NP       P0, R0, R6, R2   # 0x1666
        BRA_PRED         0, L171a   # 0x166a
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x166e
        BRA_PRED         0, L17ba   # 0x1672
        SETP_EQ_NPI      P0, R0, R2, 5   # 0x1676
        BRA_PRED         4, L18b2   # 0x167a
        CHWIDTH_MULTI    68, 1   # 0x167e
        ADDI             R6, R1, -58   # 0x1682
        C_CHWIDTH        R1, 1   # 0x1686
        AND              R2, R6, R4, R0   # 0x1688
        CHWIDTH_MULTI    68, 0   # 0x168c
        MOVI             R6, 246   # 0x1690
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x1694
        MOVI             R2, 5   # 0x1698
        MOVI             R6, 1   # 0x169c
        SEL              R2, 1, R6, R2, R0   # 0x16a0
        LD_LOCAL         R6, 60   # 0x16a4
        AND              R1, R1, R6, R0   # 0x16a8
        C_CHWIDTH        R1, 0   # 0x16ac
        SETP_EQ_NPI      P0, R0, R1, 69   # 0x16ae
        MOVI             R1, 3   # 0x16b2
        MOV_P            R2, 0, R1, R0, R0   # 0x16b6
        ADDI             R1, R10, 1   # 0x16ba
        LD_LOCAL         R6, 48   # 0x16be
        MOV_P            R6, 1, R1, R0, R0   # 0x16c2
        LD_LOCAL         R8, 24   # 0x16c6
        MOV_P            R8, 1, R1, R0, R0   # 0x16ca
        MOV_P            R10, 1, R1, R0, R0   # 0x16ce
        MOV_P            R10, 0, R1, R0, R0   # 0x16d2
        MOV_P            R8, 0, R1, R0, R0   # 0x16d6
        ST_LOCAL         R8, 24   # 0x16da
        MOV_P            R6, 0, R1, R0, R0   # 0x16de
        ST_LOCAL         R6, 48   # 0x16e2
        BRA              L18b2   # 0x16e6
L16ea:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x16ea
        BRA_PRED         0, L177a   # 0x16ee
        SETP_EQ_NPI      P0, R0, R2, 2   # 0x16f2
        BRA_PRED         0, L1846   # 0x16f6
        SETP_EQ_NPI      P0, R0, R2, 3   # 0x16fa
        BRA_PRED         4, L18b2   # 0x16fe
        SETP_EQ_NPI      P0, R0, R8, 45   # 0x1702
        BRA_PRED         0, L1712   # 0x1706
        SETP_NE_NPI      P0, R0, R8, 43   # 0x170a
        BRA_PRED         0, L1882   # 0x170e
L1712:  MOVI             R2, 6   # 0x1712
        BRA              L1886   # 0x1716
L171a:  SETP_EQ_NPI      P0, R0, R2, 6   # 0x171a
        BRA_PRED         0, L1818   # 0x171e
        SETP_EQ_NPI      P0, R0, R2, 7   # 0x1722
        BRA_PRED         4, L18b2   # 0x1726
        C_CHWIDTH        R6, 1   # 0x172a
        ADDI             R6, R1, -58   # 0x172c
        C_CHWIDTH        R1, 1   # 0x1730
        AND              R1, R6, R4, R0   # 0x1732
        CHWIDTH_MULTI    66, 0   # 0x1736
        MOVI             R2, 246   # 0x173a
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x173e
        MOVI             R1, 1   # 0x1742
        MOVI             R2, 7   # 0x1746
        SEL              R2, 0, R1, R2, R0   # 0x174a
        LD_LOCAL         R6, 12   # 0x174e
        ADDI             R1, R6, 1   # 0x1752
        MOV_P            R6, 0, R1, R0, R0   # 0x1756
        ST_LOCAL         R6, 12   # 0x175a
        LD_LOCAL         R6, 16   # 0x175e
        MOV_P            R6, 0, R1, R0, R0   # 0x1762
        ST_LOCAL         R6, 16   # 0x1766
        LD_LOCAL         R6, 28   # 0x176a
        MOV_P            R6, 0, R1, R0, R0   # 0x176e
        ST_LOCAL         R6, 28   # 0x1772
        BRA              L18b2   # 0x1776
L177a:  C_CHWIDTH        R6, 1   # 0x177a
        ADDI             R6, R1, -58   # 0x177c
        C_CHWIDTH        R1, 1   # 0x1780
        AND              R1, R6, R4, R0   # 0x1782
        C_CHWIDTH        R1, 0   # 0x1786
        MOVI             R2, 245   # 0x1788
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x178c
        MOVI             R2, 4   # 0x1790
        BRA_PRED         0, L18a8   # 0x1794
        MOVI             R2, 2   # 0x1798
        SETP_EQ_NPI      P0, R0, R8, 43   # 0x179c
        BRA_PRED         0, L18a8   # 0x17a0
        SETP_EQ_NPI      P0, R0, R8, 45   # 0x17a4
        BRA_PRED         0, L18a8   # 0x17a8
        SETP_NE_NPI      P0, R0, R8, 46   # 0x17ac
        BRA_PRED         0, L1892   # 0x17b0
        MOVI             R2, 5   # 0x17b4
        C_BRA            L18a8   # 0x17b8
L17ba:  C_CHWIDTH        R6, 1   # 0x17ba
        ADDI             R6, R1, -58   # 0x17bc
        C_CHWIDTH        R1, 1   # 0x17c0
        AND              R1, R6, R4, R0   # 0x17c2
        CHWIDTH_MULTI    66, 0   # 0x17c6
        MOVI             R2, 246   # 0x17ca
        SETP_LT_U_NP     P1, R0, R1, R2   # 0x17ce
        MOVI             R1, 1   # 0x17d2
        MOVI             R2, 4   # 0x17d6
        SEL              R2, 1, R1, R2, R0   # 0x17da
        SETP_EQ_NPI      P0, R0, R8, 46   # 0x17de
        MOVI             R1, 5   # 0x17e2
        MOV_P            R2, 0, R1, R0, R0   # 0x17e6
        ADDI             R1, R11, 1   # 0x17ea
        LD_LOCAL         R6, 32   # 0x17ee
        MOV_P            R6, 1, R1, R0, R0   # 0x17f2
        LD_LOCAL         R8, 20   # 0x17f6
        MOV_P            R8, 1, R1, R0, R0   # 0x17fa
        MOV_P            R11, 1, R1, R0, R0   # 0x17fe
        MOV_P            R11, 0, R1, R0, R0   # 0x1802
        MOV_P            R8, 0, R1, R0, R0   # 0x1806
        ST_LOCAL         R8, 20   # 0x180a
        MOV_P            R6, 0, R1, R0, R0   # 0x180e
        ST_LOCAL         R6, 32   # 0x1812
        C_BRA            L18b2   # 0x1816
L1818:  C_CHWIDTH        R6, 1   # 0x1818
        ADDI             R6, R1, -58   # 0x181a
        C_CHWIDTH        R1, 1   # 0x181e
        AND              R1, R6, R4, R0   # 0x1820
        C_CHWIDTH        R1, 0   # 0x1824
        MOVI             R2, 246   # 0x1826
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x182a
        MOVI             R1, 1   # 0x182e
        MOVI             R2, 7   # 0x1832
        SEL              R2, 0, R1, R2, R0   # 0x1836
        LD_LOCAL         R1, 44   # 0x183a
        C_ADDI           R1, 1   # 0x183e
        ST_LOCAL         R1, 44   # 0x1840
        C_BRA            L18b2   # 0x1844
L1846:  SETP_EQ_NPI      P0, R0, R8, 46   # 0x1846
        MOVI             R2, 5   # 0x184a
        MOVI             R6, 1   # 0x184e
        SEL              R2, 0, R2, R6, R0   # 0x1852
        C_CHWIDTH        R6, 1   # 0x1856
        ADDI             R6, R1, -58   # 0x1858
        C_CHWIDTH        R1, 1   # 0x185c
        AND              R1, R6, R4, R0   # 0x185e
        CHWIDTH_MULTI    66, 0   # 0x1862
        MOVI             R6, 246   # 0x1866
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x186a
        MOVI             R1, 4   # 0x186e
        SEL              R2, 0, R2, R1, R0   # 0x1872
        LD_LOCAL         R1, 40   # 0x1876
        C_ADDI           R1, 1   # 0x187a
        ST_LOCAL         R1, 40   # 0x187c
        C_BRA            L18b2   # 0x1880
L1882:  MOVI             R2, 1   # 0x1882
L1886:  LD_LOCAL         R1, 36   # 0x1886
        C_ADDI           R1, 1   # 0x188a
        ST_LOCAL         R1, 36   # 0x188c
        C_BRA            L18b2   # 0x1890
L1892:  MOVI             R2, 1   # 0x1892
        LD_LOCAL         R1, 12   # 0x1896
        C_ADDI           R1, 1   # 0x189a
        ST_LOCAL         R1, 16   # 0x189c
        ST_LOCAL         R1, 28   # 0x18a0
        ST_LOCAL         R1, 12   # 0x18a4
L18a8:  LD_LOCAL         R1, 52   # 0x18a8
        C_ADDI           R1, 1   # 0x18ac
        ST_LOCAL         R1, 52   # 0x18ae
L18b2:  SZ_GLOBAL_LD_U8  R1, R0, R5, 0, 1   # 0x18b2
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x18b6
        BRA_PRED         0, L18ca   # 0x18ba
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x18be
        BRA_PRED         0, L18ca   # 0x18c2
        C_MOV            R5, R9   # 0x18c6
        C_BRA            L18f6   # 0x18c8
L18ca:  LD_GLOBAL_IDX    R1, R15, R2, 1, 0   # 0x18ca
        C_ADDI           R1, 1   # 0x18ce
        ST_GLOBAL_IDX    R1, R15, R2, 1, 0   # 0x18d0
        SZ_GLOBAL_LD_U8  R1, R0, R9, 0, 0   # 0x18d4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x18d8
        BRA_PRED         0, L18fa   # 0x18dc
        MOVI             R2, 0   # 0x18e0
        LD_LOCAL         R11, 20   # 0x18e4
        LD_LOCAL         R10, 24   # 0x18e8
        LD_LOCAL         R5, 16   # 0x18ec
        ST_LOCAL         R5, 12   # 0x18f0
        C_MOV            R5, R9   # 0x18f4
L18f6:  BRA              L1640   # 0x18f6
L18fa:  LD_LOCAL         R10, 44   # 0x18fa
        LD_LOCAL         R11, 48   # 0x18fe
L1902:  C_CHWIDTH        R6, 0   # 0x1902
        LD_LOCAL         R1, 56   # 0x1904
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1908
        BRA_PRED         0, L1986   # 0x190c
        LD_LOCAL         R1, 72   # 0x1910
        C_MOV            R6, R1   # 0x1914
        ADD              R2, R3, R7, R0   # 0x1916
        ADD              R1, R14, R7, R0   # 0x191a
        C_ADD            R2, R14   # 0x191e
        C_NOT            R2, R2   # 0x1920
L1922:  SZ_GLOBAL_LD_U8  R4, R0, R3, 0, 0   # 0x1922
        SETP_EQ_NPI      P0, R0, R4, 44   # 0x1926
        BRA_PRED         0, L193a   # 0x192a
        C_CHWIDTH        R4, 1   # 0x192e
        XOR              R4, R4, R6, R0   # 0x1930
        C_CHWIDTH        R4, 0   # 0x1934
        SZ_GLOBAL_ST_8   R4, R0, R3, 0, 0   # 0x1936
L193a:  ADD              R4, R14, R3, R0   # 0x193a
        OR               R5, R7, R4, R0   # 0x193e
        C_AND            R5, R2   # 0x1942
        AND              R8, R7, R4, R0   # 0x1944
        C_OR             R5, R8   # 0x1948
        C_ADD            R3, R1   # 0x194a
        ADD              R8, R7, R13, R0   # 0x194c
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x1950
        OR               R3, R7, R13, R0   # 0x1954
        C_ANDN           R3, R8   # 0x1958
        AND              R8, R7, R13, R0   # 0x195a
        C_OR             R3, R8   # 0x195e
        SHRI             R3, R3, 31   # 0x1960
        SHRI             R5, R5, 31   # 0x1964
        SETP_EQ_NP       P1, R0, R5, R3   # 0x1968
        C_ADD            R3, R12   # 0x196c
        C_ADD            R5, R12   # 0x196e
        SETP_LT_U_NP     P2, R0, R5, R3   # 0x1970
        C_SUB            R2, R14   # 0x1974
        C_MOV            R3, R4   # 0x1976
        BRA_PRED         2, L1984   # 0x1978
        PAND             P0, 1, 0   # 0x197c
        C_MOV            R3, R4   # 0x197e
        BRA_PRED         4, L1986   # 0x1980
L1984:  C_BRA            L1922   # 0x1984
L1986:  C_LD_GLOBAL      R1, R15   # 0x1986
        LD_LOCAL         R2, 68   # 0x1988
        CALL             R14, 129508   # 0x198c
        MOVI             R15, 2   # 0x1990
        LD_GLOBAL        R15, R15, 24   # 0x1994
        SRD              R3, 3   # 0x1998
        C_ADD            R15, R3   # 0x199a
        C_MOV            R2, R1   # 0x199c
        LD_LOCAL         R1, 52   # 0x199e
        CALL             R14, 129497   # 0x19a2
        MOVI             R15, 2   # 0x19a6
        LD_GLOBAL        R15, R15, 24   # 0x19aa
        SRD              R3, 3   # 0x19ae
        C_ADD            R15, R3   # 0x19b0
        C_MOV            R2, R1   # 0x19b2
        LD_GLOBAL        R1, R15, 4   # 0x19b4
        CALL             R14, 129486   # 0x19b8
        MOVI             R15, 2   # 0x19bc
        LD_GLOBAL        R15, R15, 24   # 0x19c0
        SRD              R3, 3   # 0x19c4
        C_ADD            R15, R3   # 0x19c6
        C_MOV            R2, R1   # 0x19c8
        LD_LOCAL         R1, 28   # 0x19ca
        CALL             R14, 129475   # 0x19ce
        MOVI             R15, 2   # 0x19d2
        LD_GLOBAL        R15, R15, 24   # 0x19d6
        SRD              R3, 3   # 0x19da
        C_ADD            R15, R3   # 0x19dc
        C_MOV            R2, R1   # 0x19de
        LD_GLOBAL        R1, R15, 8   # 0x19e0
        CALL             R14, 129464   # 0x19e4
        MOVI             R15, 2   # 0x19e8
        LD_GLOBAL        R15, R15, 24   # 0x19ec
        SRD              R3, 3   # 0x19f0
        C_ADD            R15, R3   # 0x19f2
        C_MOV            R2, R1   # 0x19f4
        LD_LOCAL         R1, 40   # 0x19f6
        CALL             R14, 129453   # 0x19fa
        MOVI             R15, 2   # 0x19fe
        LD_GLOBAL        R15, R15, 24   # 0x1a02
        SRD              R3, 3   # 0x1a06
        C_ADD            R15, R3   # 0x1a08
        C_MOV            R2, R1   # 0x1a0a
        LD_GLOBAL        R1, R15, 12   # 0x1a0c
        CALL             R14, 129442   # 0x1a10
        MOVI             R15, 2   # 0x1a14
        LD_GLOBAL        R15, R15, 24   # 0x1a18
        SRD              R3, 3   # 0x1a1c
        C_ADD            R15, R3   # 0x1a1e
        C_MOV            R2, R1   # 0x1a20
        LD_LOCAL         R1, 36   # 0x1a22
        CALL             R14, 129431   # 0x1a26
        MOVI             R15, 2   # 0x1a2a
        LD_GLOBAL        R15, R15, 24   # 0x1a2e
        SRD              R3, 3   # 0x1a32
        C_ADD            R15, R3   # 0x1a34
        C_MOV            R2, R1   # 0x1a36
        LD_GLOBAL        R1, R15, 16   # 0x1a38
        CALL             R14, 129420   # 0x1a3c
        MOVI             R15, 2   # 0x1a40
        LD_GLOBAL        R15, R15, 24   # 0x1a44
        SRD              R3, 3   # 0x1a48
        C_ADD            R15, R3   # 0x1a4a
        C_MOV            R2, R1   # 0x1a4c
        LD_LOCAL         R1, 32   # 0x1a4e
        CALL             R14, 129409   # 0x1a52
        MOVI             R15, 2   # 0x1a56
        LD_GLOBAL        R15, R15, 24   # 0x1a5a
        SRD              R3, 3   # 0x1a5e
        C_ADD            R15, R3   # 0x1a60
        C_MOV            R2, R1   # 0x1a62
        LD_GLOBAL        R1, R15, 20   # 0x1a64
        CALL             R14, 129398   # 0x1a68
        MOVI             R15, 2   # 0x1a6c
        LD_GLOBAL        R15, R15, 24   # 0x1a70
        SRD              R3, 3   # 0x1a74
        C_ADD            R15, R3   # 0x1a76
        C_MOV            R2, R1   # 0x1a78
        C_MOV            R1, R11   # 0x1a7a
        CALL             R14, 129388   # 0x1a7c
        MOVI             R15, 2   # 0x1a80
        LD_GLOBAL        R15, R15, 24   # 0x1a84
        SRD              R3, 3   # 0x1a88
        C_ADD            R15, R3   # 0x1a8a
        C_MOV            R2, R1   # 0x1a8c
        LD_GLOBAL        R1, R15, 24   # 0x1a8e
        CALL             R14, 129377   # 0x1a92
        MOVI             R15, 2   # 0x1a96
        LD_GLOBAL        R15, R15, 24   # 0x1a9a
        SRD              R3, 3   # 0x1a9e
        C_ADD            R15, R3   # 0x1aa0
        C_MOV            R2, R1   # 0x1aa2
        C_MOV            R1, R10   # 0x1aa4
        CALL             R14, 129367   # 0x1aa6
        MOVI             R15, 2   # 0x1aaa
        LD_GLOBAL        R15, R15, 24   # 0x1aae
        SRD              R3, 3   # 0x1ab2
        C_ADD            R15, R3   # 0x1ab4
        C_MOV            R2, R1   # 0x1ab6
        LD_GLOBAL        R1, R15, 28   # 0x1ab8
        CALL             R14, 129356   # 0x1abc
        MOVI             R15, 2   # 0x1ac0
        LD_GLOBAL        R15, R15, 24   # 0x1ac4
        SRD              R3, 3   # 0x1ac8
        C_ADD            R15, R3   # 0x1aca
        C_MOV            R2, R1   # 0x1acc
        MOVI             R1, 0   # 0x1ace
        CALL             R14, 129345   # 0x1ad2
        MOVI             R15, 2   # 0x1ad6
        LD_GLOBAL        R15, R15, 24   # 0x1ada
        SRD              R3, 3   # 0x1ade
        C_ADD            R15, R3   # 0x1ae0
        LD_LOCAL         R14, 64   # 0x1ae2
        LD_LOCAL         R13, 96   # 0x1ae6
        LD_LOCAL         R12, 92   # 0x1aea
        LD_LOCAL         R11, 88   # 0x1aee
        LD_LOCAL         R10, 84   # 0x1af2
        LD_LOCAL         R9, 80   # 0x1af6
        LD_LOCAL         R8, 76   # 0x1afa
        C_RET            224   # 0x1afe
        CHWIDTH_MULTI    7, 1   # 0x1b00
        XOR              R0, R2, R1, R0   # 0x1b04
        CHWIDTH_MULTI    7, 0   # 0x1b08
        C_ANDI           R0, 1   # 0x1b0c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1b0e
        MOVI             R0, 40961   # 0x1b12
        C_MOV            R7, R0   # 0x1b16
        SHRI             R0, R2, 1   # 0x1b18
        C_CHWIDTH        R2, 1   # 0x1b1c
        XOR              R2, R0, R7, R0   # 0x1b1e
        C_CHWIDTH        R2, 0   # 0x1b22
        MOV_P            R0, 0, R2, R0, R0   # 0x1b24
        C_CHWIDTH        R0, 1   # 0x1b28
        SHRI             R2, R1, 1   # 0x1b2a
        C_CHWIDTH        R2, 1   # 0x1b2e
        XOR              R2, R2, R0, R0   # 0x1b30
        CHWIDTH_MULTI    5, 0   # 0x1b34
        C_ANDI           R2, 1   # 0x1b38
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b3a
        C_CHWIDTH        R2, 1   # 0x1b3e
        SHRI             R0, R0, 1   # 0x1b40
        XOR              R2, R0, R7, R0   # 0x1b44
        C_CHWIDTH        R2, 0   # 0x1b48
        SEL              R0, 0, R2, R0, R0   # 0x1b4a
        C_CHWIDTH        R0, 1   # 0x1b4e
        SHRI             R2, R1, 2   # 0x1b50
        C_CHWIDTH        R2, 1   # 0x1b54
        XOR              R2, R2, R0, R0   # 0x1b56
        CHWIDTH_MULTI    5, 0   # 0x1b5a
        C_ANDI           R2, 1   # 0x1b5e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b60
        C_CHWIDTH        R2, 1   # 0x1b64
        SHRI             R0, R0, 1   # 0x1b66
        XOR              R2, R0, R7, R0   # 0x1b6a
        C_CHWIDTH        R2, 0   # 0x1b6e
        SEL              R0, 0, R2, R0, R0   # 0x1b70
        C_CHWIDTH        R0, 1   # 0x1b74
        SHRI             R2, R1, 3   # 0x1b76
        C_CHWIDTH        R2, 1   # 0x1b7a
        XOR              R2, R2, R0, R0   # 0x1b7c
        CHWIDTH_MULTI    5, 0   # 0x1b80
        C_ANDI           R2, 1   # 0x1b84
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1b86
        C_CHWIDTH        R2, 1   # 0x1b8a
        SHRI             R0, R0, 1   # 0x1b8c
        XOR              R2, R0, R7, R0   # 0x1b90
        C_CHWIDTH        R2, 0   # 0x1b94
        SEL              R0, 0, R2, R0, R0   # 0x1b96
        C_CHWIDTH        R0, 1   # 0x1b9a
        SHRI             R2, R1, 4   # 0x1b9c
        C_CHWIDTH        R2, 1   # 0x1ba0
        XOR              R2, R2, R0, R0   # 0x1ba2
        CHWIDTH_MULTI    5, 0   # 0x1ba6
        C_ANDI           R2, 1   # 0x1baa
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bac
        C_CHWIDTH        R2, 1   # 0x1bb0
        SHRI             R0, R0, 1   # 0x1bb2
        XOR              R2, R0, R7, R0   # 0x1bb6
        C_CHWIDTH        R2, 0   # 0x1bba
        SEL              R0, 0, R2, R0, R0   # 0x1bbc
        C_CHWIDTH        R0, 1   # 0x1bc0
        SHRI             R2, R1, 5   # 0x1bc2
        C_CHWIDTH        R2, 1   # 0x1bc6
        XOR              R2, R2, R0, R0   # 0x1bc8
        CHWIDTH_MULTI    5, 0   # 0x1bcc
        C_ANDI           R2, 1   # 0x1bd0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bd2
        C_CHWIDTH        R2, 1   # 0x1bd6
        SHRI             R0, R0, 1   # 0x1bd8
        XOR              R2, R0, R7, R0   # 0x1bdc
        C_CHWIDTH        R2, 0   # 0x1be0
        SEL              R0, 0, R2, R0, R0   # 0x1be2
        C_CHWIDTH        R0, 1   # 0x1be6
        SHRI             R2, R1, 6   # 0x1be8
        C_CHWIDTH        R2, 1   # 0x1bec
        XOR              R2, R2, R0, R0   # 0x1bee
        CHWIDTH_MULTI    5, 0   # 0x1bf2
        C_ANDI           R2, 1   # 0x1bf6
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1bf8
        C_CHWIDTH        R2, 1   # 0x1bfc
        SHRI             R0, R0, 1   # 0x1bfe
        XOR              R2, R0, R7, R0   # 0x1c02
        C_CHWIDTH        R2, 0   # 0x1c06
        SEL              R0, 0, R2, R0, R0   # 0x1c08
        MOVI             R2, 128   # 0x1c0c
        C_CHWIDTH        R2, 1   # 0x1c10
        AND              R2, R1, R2, R0   # 0x1c12
        C_CHWIDTH        R2, 0   # 0x1c16
        SHRI             R2, R2, 7   # 0x1c18
        ANDI             R3, R0, 1   # 0x1c1c
        C_CHWIDTH        R0, 1   # 0x1c20
        C_CHWIDTH        R0, 0   # 0x1c22
        SETP_EQ_NP       P0, R0, R2, R3   # 0x1c24
        C_CHWIDTH        R2, 1   # 0x1c28
        SHRI             R0, R0, 1   # 0x1c2a
        XOR              R2, R0, R7, R0   # 0x1c2e
        C_CHWIDTH        R2, 0   # 0x1c32
        MOV_P            R2, 0, R0, R0, R0   # 0x1c34
        C_CHWIDTH        R2, 1   # 0x1c38
        SHRI             R0, R1, 8   # 0x1c3a
        C_CHWIDTH        R0, 1   # 0x1c3e
        XOR              R0, R2, R0, R0   # 0x1c40
        CHWIDTH_MULTI    5, 0   # 0x1c44
        C_ANDI           R0, 1   # 0x1c48
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c4a
        SHRI             R0, R2, 1   # 0x1c4e
        C_CHWIDTH        R2, 1   # 0x1c52
        XOR              R2, R0, R7, R0   # 0x1c54
        C_CHWIDTH        R2, 0   # 0x1c58
        SEL              R0, 0, R2, R0, R0   # 0x1c5a
        C_CHWIDTH        R0, 1   # 0x1c5e
        SHRI             R2, R1, 9   # 0x1c60
        C_CHWIDTH        R2, 1   # 0x1c64
        XOR              R2, R2, R0, R0   # 0x1c66
        CHWIDTH_MULTI    5, 0   # 0x1c6a
        C_ANDI           R2, 1   # 0x1c6e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1c70
        C_CHWIDTH        R2, 1   # 0x1c74
        SHRI             R0, R0, 1   # 0x1c76
        XOR              R2, R0, R7, R0   # 0x1c7a
        C_CHWIDTH        R2, 0   # 0x1c7e
        SEL              R0, 0, R2, R0, R0   # 0x1c80
        C_CHWIDTH        R0, 1   # 0x1c84
        SHRI             R2, R1, 10   # 0x1c86
        C_CHWIDTH        R2, 1   # 0x1c8a
        XOR              R2, R2, R0, R0   # 0x1c8c
        CHWIDTH_MULTI    5, 0   # 0x1c90
        C_ANDI           R2, 1   # 0x1c94
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1c96
        C_CHWIDTH        R2, 1   # 0x1c9a
        SHRI             R0, R0, 1   # 0x1c9c
        XOR              R2, R0, R7, R0   # 0x1ca0
        C_CHWIDTH        R2, 0   # 0x1ca4
        SEL              R0, 0, R2, R0, R0   # 0x1ca6
        C_CHWIDTH        R0, 1   # 0x1caa
        SHRI             R2, R1, 11   # 0x1cac
        C_CHWIDTH        R2, 1   # 0x1cb0
        XOR              R2, R2, R0, R0   # 0x1cb2
        CHWIDTH_MULTI    5, 0   # 0x1cb6
        C_ANDI           R2, 1   # 0x1cba
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1cbc
        C_CHWIDTH        R2, 1   # 0x1cc0
        SHRI             R0, R0, 1   # 0x1cc2
        XOR              R2, R0, R7, R0   # 0x1cc6
        C_CHWIDTH        R2, 0   # 0x1cca
        SEL              R0, 0, R2, R0, R0   # 0x1ccc
        C_CHWIDTH        R0, 1   # 0x1cd0
        SHRI             R2, R1, 12   # 0x1cd2
        C_CHWIDTH        R2, 1   # 0x1cd6
        XOR              R2, R2, R0, R0   # 0x1cd8
        CHWIDTH_MULTI    5, 0   # 0x1cdc
        C_ANDI           R2, 1   # 0x1ce0
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1ce2
        C_CHWIDTH        R2, 1   # 0x1ce6
        SHRI             R0, R0, 1   # 0x1ce8
        XOR              R2, R0, R7, R0   # 0x1cec
        C_CHWIDTH        R2, 0   # 0x1cf0
        SEL              R0, 0, R2, R0, R0   # 0x1cf2
        C_CHWIDTH        R0, 1   # 0x1cf6
        SHRI             R2, R1, 13   # 0x1cf8
        C_CHWIDTH        R2, 1   # 0x1cfc
        XOR              R2, R2, R0, R0   # 0x1cfe
        CHWIDTH_MULTI    5, 0   # 0x1d02
        C_ANDI           R2, 1   # 0x1d06
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1d08
        C_CHWIDTH        R2, 1   # 0x1d0c
        SHRI             R0, R0, 1   # 0x1d0e
        XOR              R2, R0, R7, R0   # 0x1d12
        C_CHWIDTH        R2, 0   # 0x1d16
        SEL              R0, 0, R2, R0, R0   # 0x1d18
        C_CHWIDTH        R0, 1   # 0x1d1c
        SHRI             R2, R1, 14   # 0x1d1e
        C_CHWIDTH        R2, 1   # 0x1d22
        XOR              R2, R2, R0, R0   # 0x1d24
        CHWIDTH_MULTI    5, 0   # 0x1d28
        C_ANDI           R2, 1   # 0x1d2c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1d2e
        C_CHWIDTH        R2, 1   # 0x1d32
        SHRI             R0, R0, 1   # 0x1d34
        XOR              R2, R0, R7, R0   # 0x1d38
        C_CHWIDTH        R2, 0   # 0x1d3c
        SEL              R0, 0, R2, R0, R0   # 0x1d3e
        SHRI             R1, R1, 15   # 0x1d42
        ANDI             R2, R0, 1   # 0x1d46
        C_CHWIDTH        R0, 1   # 0x1d4a
        C_CHWIDTH        R0, 0   # 0x1d4c
        SETP_EQ_NP       P0, R0, R1, R2   # 0x1d4e
        C_CHWIDTH        R1, 1   # 0x1d52
        SHRI             R0, R0, 1   # 0x1d54
        XOR              R1, R0, R7, R0   # 0x1d58
        C_CHWIDTH        R1, 0   # 0x1d5c
        MOV_P            R1, 0, R0, R0, R0   # 0x1d5e
        MOVI             R0, 65535   # 0x1d62
        C_AND            R1, R0   # 0x1d66
        C_RET            224   # 0x1d68
        ST_LOCAL         R8, 72   # 0x1d6a
        ST_LOCAL         R9, 76   # 0x1d6e
        ST_LOCAL         R10, 80   # 0x1d72
        ST_LOCAL         R11, 84   # 0x1d76
        ST_LOCAL         R12, 88   # 0x1d7a
        ST_LOCAL         R13, 92   # 0x1d7e
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1d82
        SHLI             R0, R0, 16   # 0x1d86
        ST_LOCAL         R0, 40   # 0x1d8a
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1d8e
        ST_LOCAL         R0, 64   # 0x1d92
        SHRI             R0, R0, 16   # 0x1d96
        ST_LOCAL         R0, 68   # 0x1d9a
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1d9e
        SHLI             R0, R0, 16   # 0x1da2
        LD_GLOBAL_IDX    R15, R1, R2, 0, 8   # 0x1da6
        SHRI             R5, R15, 16   # 0x1daa
        C_OR             R0, R5   # 0x1dae
        LD_GLOBAL_IDX    R5, R1, R2, 0, 28   # 0x1db0
        SHLI             R5, R5, 16   # 0x1db4
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x1db8
        SHRI             R7, R6, 16   # 0x1dbc
        C_OR             R5, R7   # 0x1dc0
        ST_LOCAL         R5, 28   # 0x1dc2
        MOVI             R5, 65535   # 0x1dc6
        AND              R7, R15, R5, R0   # 0x1dca
        C_AND            R5, R6   # 0x1dce
        C_CHWIDTH        R6, 1   # 0x1dd0
        ST_LOCAL         R5, 12   # 0x1dd2
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x1dd6
        MOVI             R8, 0   # 0x1dda
        MOVI             R1, 61440   # 0x1dde
        C_MOV            R11, R3   # 0x1de2
        OR               R6, R11, R1, R0   # 0x1de4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1de8
        ANDI             R12, R2, -2   # 0x1dec
        ANDI             R1, R2, 1   # 0x1df0
        ST_LOCAL         R1, 24   # 0x1df4
        ADDI             R1, R2, -1   # 0x1df8
        ST_LOCAL         R1, 20   # 0x1dfc
        CVT_SEXT         R10, R6, R0, R0   # 0x1e00
        ANDI             R9, R2, -4   # 0x1e04
        ST_LOCAL         R9, 36   # 0x1e08
        ST_LOCAL         R14, 48   # 0x1e0c
        ST_LOCAL         R11, 52   # 0x1e10
        ST_LOCAL         R4, 56   # 0x1e14
        BRA_PRED         0, L2086   # 0x1e18
        C_CHWIDTH        R6, 0   # 0x1e1c
        ANDI             R1, R2, 3   # 0x1e1e
        MOVI             R6, 0   # 0x1e22
L1e26:  CHWIDTH_MULTI    40960, 1   # 0x1e26
        MOVI             R3, 0   # 0x1e2a
        LD_LOCAL         R5, 20   # 0x1e2e
        SETP_LT_U_NPI    P0, R0, R5, 3   # 0x1e32
        BRA_PRED         0, L1e8a   # 0x1e36
L1e3a:  ADD              R5, R8, R3, R0   # 0x1e3a
        C_SHLI           R5, 1   # 0x1e3e
        C_ADD            R5, R7   # 0x1e40
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1e42
        ADD              R15, R15, R11, R0   # 0x1e46
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1e4a
        C_CHWIDTH        R15, 0   # 0x1e4e
        ADDI             R15, R5, 2   # 0x1e50
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1e54
        ADD              R13, R13, R11, R0   # 0x1e58
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1e5c
        ADDI             R15, R5, 4   # 0x1e60
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1e64
        ADD              R13, R13, R11, R0   # 0x1e68
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1e6c
        C_CHWIDTH        R15, 1   # 0x1e70
        C_ADDI           R5, 6   # 0x1e72
        SZ_GLOBAL_LD_U16 R15, R0, R5, 0, 0   # 0x1e74
        ADD              R15, R15, R11, R0   # 0x1e78
        SZ_GLOBAL_ST_16  R15, R0, R5, 0, 0   # 0x1e7c
        C_ADDI           R3, 4   # 0x1e80
        SETP_NE_NP       P0, R0, R9, R3   # 0x1e82
        BRA_PRED         0, L1e3a   # 0x1e86
L1e8a:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1e8a
        BRA_PRED         0, L1eb8   # 0x1e8e
        C_CHWIDTH        R15, 0   # 0x1e92
        C_ADD            R3, R8   # 0x1e94
        C_MOV            R5, R1   # 0x1e96
L1e98:  SHLI             R15, R3, 1   # 0x1e98
        C_ADD            R15, R7   # 0x1e9c
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x1e9e
        ADD              R13, R13, R11, R0   # 0x1ea2
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x1ea6
        C_ADDI           R3, 1   # 0x1eaa
        ADDI             R5, R5, -1   # 0x1eac
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1eb0
        BRA_PRED         0, L1e98   # 0x1eb4
L1eb8:  C_CHWIDTH        R15, 0   # 0x1eb8
        C_ADD            R8, R2   # 0x1eba
        C_ADDI           R6, 1   # 0x1ebc
        SETP_NE_NP       P0, R0, R6, R2   # 0x1ebe
        BRA_PRED         0, L1e26   # 0x1ec2
        C_CHWIDTH        R13, 0   # 0x1ec6
        C_CHWIDTH        R11, 1   # 0x1ec8
        MOVI             R4, 0   # 0x1eca
        CVT_SEXT         R14, R11, R0, R0   # 0x1ece
        C_CHWIDTH        R11, 0   # 0x1ed2
        MOVI             R15, 0   # 0x1ed4
        LD_LOCAL         R11, 28   # 0x1ed8
        LD_LOCAL         R6, 12   # 0x1edc
L1ee0:  LD_LOCAL         R3, 20   # 0x1ee0
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1ee4
        MOVI             R5, 0   # 0x1ee8
        LD_LOCAL         R13, 36   # 0x1eec
        BRA_PRED         0, L1f5e   # 0x1ef0
L1ef4:  ADD              R3, R4, R5, R0   # 0x1ef4
        SHLI             R8, R3, 2   # 0x1ef8
        C_ADD            R8, R6   # 0x1efc
        SHLI             R9, R3, 1   # 0x1efe
        C_ADD            R9, R7   # 0x1f02
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1f04
        C_MUL_LO         R9, R14   # 0x1f08
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1f0a
        ADDI             R8, R3, 1   # 0x1f0e
        SHLI             R9, R8, 2   # 0x1f12
        C_ADD            R9, R6   # 0x1f16
        C_SHLI           R8, 1   # 0x1f18
        C_ADD            R8, R7   # 0x1f1a
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1f1c
        C_MUL_LO         R8, R14   # 0x1f20
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1f22
        ADDI             R8, R3, 2   # 0x1f26
        SHLI             R9, R8, 2   # 0x1f2a
        C_ADD            R9, R6   # 0x1f2e
        C_SHLI           R8, 1   # 0x1f30
        C_ADD            R8, R7   # 0x1f32
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1f34
        C_MUL_LO         R8, R14   # 0x1f38
        ST_GLOBAL_IDX    R8, R11, R9, 0, 0   # 0x1f3a
        C_ADDI           R3, 3   # 0x1f3e
        SHLI             R8, R3, 2   # 0x1f40
        C_ADD            R8, R6   # 0x1f44
        C_SHLI           R3, 1   # 0x1f46
        C_ADD            R3, R7   # 0x1f48
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1f4a
        C_MUL_LO         R3, R14   # 0x1f4e
        ST_GLOBAL_IDX    R3, R11, R8, 0, 0   # 0x1f50
        C_ADDI           R5, 4   # 0x1f54
        SETP_NE_NP       P0, R0, R13, R5   # 0x1f56
        BRA_PRED         0, L1ef4   # 0x1f5a
L1f5e:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1f5e
        BRA_PRED         0, L1f90   # 0x1f62
        ADD              R3, R5, R4, R0   # 0x1f66
        C_MOV            R5, R1   # 0x1f6a
L1f6c:  SHLI             R8, R3, 2   # 0x1f6c
        C_ADD            R8, R6   # 0x1f70
        SHLI             R9, R3, 1   # 0x1f72
        C_ADD            R9, R7   # 0x1f76
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1f78
        C_MUL_LO         R9, R14   # 0x1f7c
        ST_GLOBAL_IDX    R9, R11, R8, 0, 0   # 0x1f7e
        C_ADDI           R3, 1   # 0x1f82
        ADDI             R5, R5, -1   # 0x1f84
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1f88
        BRA_PRED         0, L1f6c   # 0x1f8c
L1f90:  C_ADD            R4, R2   # 0x1f90
        C_ADDI           R15, 1   # 0x1f92
        SETP_NE_NP       P0, R0, R15, R2   # 0x1f94
        BRA_PRED         0, L1ee0   # 0x1f98
        MOVI             R8, 0   # 0x1f9c
        C_MOV            R5, R8   # 0x1fa0
        MOVI             R14, 10   # 0x1fa2
        MOVI             R13, 0   # 0x1fa6
        MOVI             R4, 0   # 0x1faa
        MOVI             R1, 0   # 0x1fae
        MOVI             R15, 0   # 0x1fb2
L1fb6:  ST_LOCAL         R4, 32   # 0x1fb6
        LD_LOCAL         R3, 20   # 0x1fba
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fbe
        BRA_PRED         0, L2034   # 0x1fc2
        MOVI             R9, 0   # 0x1fc6
L1fca:  C_CHWIDTH        R5, 0   # 0x1fca
        ADD              R3, R13, R9, R0   # 0x1fcc
        C_SHLI           R3, 2   # 0x1fd0
        C_ADD            R3, R6   # 0x1fd2
        C_MOV            R4, R5   # 0x1fd4
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x1fd6
        SETP_LT_NP       P0, R0, R1, R5   # 0x1fda
        MOVI             R6, 0   # 0x1fde
        ADDI_P           R6, 0, R6, 1   # 0x1fe2
        C_ADD            R15, R5   # 0x1fe6
        SETP_LT_NP       P0, R0, R10, R15   # 0x1fe8
        MOV_P            R6, 0, R14, R0, R0   # 0x1fec
        C_CHWIDTH        R6, 1   # 0x1ff0
        MOV_P            R15, 0, R8, R0, R0   # 0x1ff2
        ADDI             R1, R3, 4   # 0x1ff6
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1ffa
        SETP_LT_NP       P0, R0, R5, R1   # 0x1ffe
        MOVI             R3, 0   # 0x2002
        ADDI_P           R3, 0, R3, 1   # 0x2006
        C_ADD            R15, R1   # 0x200a
        SETP_LT_NP       P0, R0, R10, R15   # 0x200c
        C_CHWIDTH        R5, 1   # 0x2010
        MOV_P            R3, 0, R14, R0, R0   # 0x2012
        MOV_P            R15, 0, R8, R0, R0   # 0x2016
        ADD              R6, R6, R4, R0   # 0x201a
        ADD              R5, R3, R6, R0   # 0x201e
        C_CHWIDTH        R6, 0   # 0x2022
        LD_LOCAL         R6, 12   # 0x2024
        C_ADDI           R9, 2   # 0x2028
        SETP_NE_NP       P0, R0, R12, R9   # 0x202a
        BRA_PRED         0, L1fca   # 0x202e
        C_BRA            L2038   # 0x2032
L2034:  MOVI             R9, 0   # 0x2034
L2038:  LD_LOCAL         R3, 24   # 0x2038
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x203c
        LD_LOCAL         R4, 32   # 0x2040
        BRA_PRED         0, L2078   # 0x2044
        C_CHWIDTH        R5, 1   # 0x2048
        MUL_LO           R3, R4, R2, R0   # 0x204a
        C_ADD            R3, R9   # 0x204e
        C_SHLI           R3, 2   # 0x2050
        C_ADD            R3, R6   # 0x2052
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2054
        SETP_LT_NP       P0, R0, R1, R3   # 0x2058
        C_ADD            R15, R3   # 0x205c
        SETP_LT_NP       P1, R0, R10, R15   # 0x205e
        MOV_P            R15, 1, R8, R0, R0   # 0x2062
        MOVI             R1, 0   # 0x2066
        ADDI_P           R1, 0, R1, 1   # 0x206a
        MOV_P            R1, 1, R14, R0, R0   # 0x206e
        ADD              R5, R1, R5, R0   # 0x2072
        C_MOV            R1, R3   # 0x2076
L2078:  C_ADD            R13, R2   # 0x2078
        C_ADDI           R4, 1   # 0x207a
        SETP_NE_NP       P0, R0, R4, R2   # 0x207c
        BRA_PRED         4, L208c   # 0x2080
        C_BRA            L1fb6   # 0x2084
L2086:  C_MOV            R5, R8   # 0x2086
        LD_LOCAL         R11, 28   # 0x2088
L208c:  C_CHWIDTH        R5, 0   # 0x208c
        ST_LOCAL         R5, 60   # 0x208e
        LD_LOCAL         R1, 40   # 0x2092
        LD_LOCAL         R3, 68   # 0x2096
        OR               R8, R1, R3, R0   # 0x209a
        LD_LOCAL         R1, 64   # 0x209e
        MOVI             R3, 65535   # 0x20a2
        AND              R9, R1, R3, R0   # 0x20a6
        MOVI             R1, 0   # 0x20aa
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x20ae
        ST_LOCAL         R10, 16   # 0x20b2
        BRA_PRED         0, L226c   # 0x20b6
        MOVI             R4, 0   # 0x20ba
L20be:  C_CHWIDTH        R6, 0   # 0x20be
        LD_LOCAL         R3, 20   # 0x20c0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20c4
        BRA_PRED         0, L2106   # 0x20c8
        MOVI             R6, 0   # 0x20cc
        MOVI             R5, 0   # 0x20d0
L20d4:  ADD              R3, R1, R6, R0   # 0x20d4
        C_SHLI           R3, 1   # 0x20d8
        C_ADD            R3, R7   # 0x20da
        SHLI             R14, R6, 1   # 0x20dc
        C_ADD            R14, R9   # 0x20e0
        SZ_GLOBAL_LD_S16 R15, R8, R14, 0, 0   # 0x20e2
        SZ_GLOBAL_LD_S16 R13, R0, R3, 0, 0   # 0x20e6
        MAD_ACC          R5, R15, R13   # 0x20ea
        C_ADDI           R14, 2   # 0x20ec
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x20ee
        C_ADDI           R3, 2   # 0x20f2
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x20f4
        MAD_ACC          R5, R14, R3   # 0x20f8
        C_ADDI           R6, 2   # 0x20fa
        SETP_NE_NP       P0, R0, R12, R6   # 0x20fc
        BRA_PRED         0, L20d4   # 0x2100
        C_BRA            L210e   # 0x2104
L2106:  MOVI             R6, 0   # 0x2106
        MOVI             R5, 0   # 0x210a
L210e:  LD_LOCAL         R3, 24   # 0x210e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2112
        BRA_PRED         0, L2134   # 0x2116
        MUL_LO           R3, R4, R2, R0   # 0x211a
        SHLI             R14, R6, 1   # 0x211e
        C_ADD            R14, R9   # 0x2122
        SZ_GLOBAL_LD_S16 R14, R8, R14, 0, 0   # 0x2124
        C_ADD            R3, R6   # 0x2128
        C_SHLI           R3, 1   # 0x212a
        C_ADD            R3, R7   # 0x212c
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x212e
        MAD_ACC          R5, R14, R3   # 0x2132
L2134:  SHLI             R3, R4, 2   # 0x2134
        LD_LOCAL         R6, 12   # 0x2138
        C_ADD            R3, R6   # 0x213c
        ST_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x213e
        C_ADD            R1, R2   # 0x2142
        C_ADDI           R4, 1   # 0x2144
        SETP_NE_NP       P0, R0, R4, R2   # 0x2146
        BRA_PRED         0, L20be   # 0x214a
        MOVI             R1, 0   # 0x214e
        C_MOV            R5, R1   # 0x2152
        MOVI             R4, 0   # 0x2154
        ST_LOCAL         R1, 32   # 0x2158
        MOVI             R13, 0   # 0x215c
        ST_LOCAL         R2, 44   # 0x2160
L2164:  LD_LOCAL         R3, 20   # 0x2164
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2168
        BRA_PRED         0, L21f6   # 0x216c
        MOVI             R6, 0   # 0x2170
        LD_LOCAL         R3, 12   # 0x2174
        LD_LOCAL         R3, 16   # 0x2178
L217c:  C_CHWIDTH        R5, 0   # 0x217c
        ADD              R3, R4, R6, R0   # 0x217e
        C_SHLI           R3, 2   # 0x2182
        LD_LOCAL         R15, 12   # 0x2184
        C_ADD            R3, R15   # 0x2188
        C_MOV            R15, R5   # 0x218a
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x218c
        SETP_LT_NP       P0, R0, R1, R5   # 0x2190
        C_MOV            R10, R4   # 0x2194
        MOVI             R4, 0   # 0x2196
        ADDI_P           R4, 0, R4, 1   # 0x219a
        C_ADD            R13, R5   # 0x219e
        LD_LOCAL         R2, 16   # 0x21a0
        SETP_LT_NP       P0, R0, R2, R13   # 0x21a4
        MOVI             R1, 10   # 0x21a8
        MOV_P            R4, 0, R1, R0, R0   # 0x21ac
        MOVI             R14, 0   # 0x21b0
        MOV_P            R13, 0, R14, R0, R0   # 0x21b4
        ADDI             R1, R3, 4   # 0x21b8
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x21bc
        SETP_LT_NP       P0, R0, R5, R1   # 0x21c0
        MOVI             R3, 0   # 0x21c4
        ADDI_P           R3, 0, R3, 1   # 0x21c8
        C_ADD            R13, R1   # 0x21cc
        SETP_LT_NP       P0, R0, R2, R13   # 0x21ce
        C_CHWIDTH        R5, 1   # 0x21d2
        MOVI             R2, 10   # 0x21d4
        MOV_P            R3, 0, R2, R0, R0   # 0x21d8
        MOV_P            R13, 0, R14, R0, R0   # 0x21dc
        ADD              R5, R4, R15, R0   # 0x21e0
        C_MOV            R4, R10   # 0x21e4
        ADD              R5, R3, R5, R0   # 0x21e6
        C_ADDI           R6, 2   # 0x21ea
        SETP_NE_NP       P0, R0, R12, R6   # 0x21ec
        BRA_PRED         0, L217c   # 0x21f0
        C_BRA            L21fe   # 0x21f4
L21f6:  MOVI             R6, 0   # 0x21f6
        LD_LOCAL         R3, 16   # 0x21fa
L21fe:  LD_LOCAL         R3, 24   # 0x21fe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2202
        LD_LOCAL         R14, 16   # 0x2206
        MOVI             R15, 0   # 0x220a
        MOVI             R10, 10   # 0x220e
        LD_LOCAL         R2, 44   # 0x2212
        BRA_PRED         0, L2254   # 0x2216
        C_CHWIDTH        R5, 1   # 0x221a
        LD_LOCAL         R3, 32   # 0x221c
        C_MUL_LO         R3, R2   # 0x2220
        C_ADD            R3, R6   # 0x2222
        C_SHLI           R3, 2   # 0x2224
        C_MOV            R6, R4   # 0x2226
        LD_LOCAL         R4, 12   # 0x2228
        C_ADD            R3, R4   # 0x222c
        C_MOV            R4, R6   # 0x222e
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2230
        SETP_LT_NP       P0, R0, R1, R3   # 0x2234
        C_ADD            R13, R3   # 0x2238
        SETP_LT_NP       P1, R0, R14, R13   # 0x223a
        MOV_P            R13, 1, R15, R0, R0   # 0x223e
        MOVI             R1, 0   # 0x2242
        ADDI_P           R1, 0, R1, 1   # 0x2246
        MOV_P            R1, 1, R10, R0, R0   # 0x224a
        ADD              R5, R1, R5, R0   # 0x224e
        C_MOV            R1, R3   # 0x2252
L2254:  C_ADD            R4, R2   # 0x2254
        LD_LOCAL         R3, 32   # 0x2256
        C_ADDI           R3, 1   # 0x225a
        ST_LOCAL         R3, 32   # 0x225c
        SETP_NE_NP       P0, R0, R3, R2   # 0x2260
        BRA_PRED         4, L226e   # 0x2264
        BRA              L2164   # 0x2268
L226c:  C_MOV            R5, R1   # 0x226c
L226e:  C_CHWIDTH        R5, 0   # 0x226e
        ST_LOCAL         R5, 64   # 0x2270
        MOVI             R1, 0   # 0x2274
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2278
        SHLI             R4, R2, 1   # 0x227c
        LD_LOCAL         R3, 36   # 0x2280
        BRA_PRED         0, L2464   # 0x2284
        MOVI             R5, 0   # 0x2288
L228c:  ST_LOCAL         R5, 32   # 0x228c
        MUL_LO           R14, R5, R2, R0   # 0x2290
        MOVI             R15, 0   # 0x2294
L2298:  LD_LOCAL         R3, 20   # 0x2298
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x229c
        MOVI             R13, 0   # 0x22a0
        MOVI             R5, 0   # 0x22a4
        BRA_PRED         0, L22e8   # 0x22a8
        C_CHWIDTH        R6, 0   # 0x22ac
        C_MOV            R3, R15   # 0x22ae
L22b0:  ADD              R6, R1, R13, R0   # 0x22b0
        C_SHLI           R6, 1   # 0x22b4
        C_ADD            R6, R7   # 0x22b6
        SHLI             R11, R3, 1   # 0x22b8
        C_ADD            R11, R9   # 0x22bc
        SZ_GLOBAL_LD_S16 R11, R8, R11, 0, 0   # 0x22be
        SZ_GLOBAL_LD_S16 R10, R0, R6, 0, 0   # 0x22c2
        MAD_ACC          R5, R11, R10   # 0x22c6
        ADD              R10, R2, R3, R0   # 0x22c8
        C_SHLI           R10, 1   # 0x22cc
        C_ADD            R10, R9   # 0x22ce
        SZ_GLOBAL_LD_S16 R10, R8, R10, 0, 0   # 0x22d0
        C_ADDI           R6, 2   # 0x22d4
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x22d6
        MAD_ACC          R5, R10, R6   # 0x22da
        C_ADD            R3, R4   # 0x22dc
        C_ADDI           R13, 2   # 0x22de
        SETP_NE_NP       P0, R0, R12, R13   # 0x22e0
        BRA_PRED         0, L22b0   # 0x22e4
L22e8:  C_CHWIDTH        R6, 0   # 0x22e8
        LD_LOCAL         R3, 24   # 0x22ea
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x22ee
        BRA_PRED         0, L2310   # 0x22f2
        MADLO            R3, R13, R2, R15   # 0x22f6
        C_SHLI           R3, 1   # 0x22fa
        C_ADD            R3, R9   # 0x22fc
        SZ_GLOBAL_LD_S16 R3, R8, R3, 0, 0   # 0x22fe
        ADD              R6, R13, R14, R0   # 0x2302
        C_SHLI           R6, 1   # 0x2306
        C_ADD            R6, R7   # 0x2308
        SZ_GLOBAL_LD_S16 R6, R0, R6, 0, 0   # 0x230a
        MAD_ACC          R5, R3, R6   # 0x230e
L2310:  ADD              R3, R15, R14, R0   # 0x2310
        C_SHLI           R3, 2   # 0x2314
        LD_LOCAL         R6, 12   # 0x2316
        C_ADD            R3, R6   # 0x231a
        LD_LOCAL         R6, 28   # 0x231c
        ST_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x2320
        C_ADDI           R15, 1   # 0x2324
        SETP_NE_NP       P0, R0, R15, R2   # 0x2326
        BRA_PRED         0, L2298   # 0x232a
        C_ADD            R1, R2   # 0x232e
        LD_LOCAL         R5, 32   # 0x2330
        C_ADDI           R5, 1   # 0x2334
        SETP_NE_NP       P0, R0, R5, R2   # 0x2336
        BRA_PRED         0, L228c   # 0x233a
        MOVI             R1, 0   # 0x233e
        C_MOV            R10, R1   # 0x2342
        MOVI             R5, 0   # 0x2344
        ST_LOCAL         R1, 40   # 0x2348
        MOVI             R14, 0   # 0x234c
L2350:  LD_LOCAL         R3, 20   # 0x2350
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2354
        BRA_PRED         0, L23ee   # 0x2358
        MOVI             R13, 0   # 0x235c
        LD_LOCAL         R3, 12   # 0x2360
        LD_LOCAL         R3, 16   # 0x2364
        ST_LOCAL         R5, 32   # 0x2368
L236c:  C_CHWIDTH        R10, 0   # 0x236c
        ADD              R3, R5, R13, R0   # 0x236e
        C_SHLI           R3, 2   # 0x2372
        LD_LOCAL         R5, 12   # 0x2374
        C_ADD            R3, R5   # 0x2378
        LD_GLOBAL_IDX    R5, R6, R3, 0, 0   # 0x237a
        SETP_LT_NP       P0, R0, R1, R5   # 0x237e
        C_MOV            R15, R10   # 0x2382
        MOVI             R10, 0   # 0x2384
        ADDI_P           R10, 0, R10, 1   # 0x2388
        C_ADD            R14, R5   # 0x238c
        LD_LOCAL         R11, 16   # 0x238e
        SETP_LT_NP       P0, R0, R11, R14   # 0x2392
        MOVI             R1, 10   # 0x2396
        MOV_P            R10, 0, R1, R0, R0   # 0x239a
        MOVI             R1, 0   # 0x239e
        MOV_P            R14, 0, R1, R0, R0   # 0x23a2
        ADDI             R1, R3, 4   # 0x23a6
        LD_GLOBAL_IDX    R1, R6, R1, 0, 0   # 0x23aa
        SETP_LT_NP       P0, R0, R5, R1   # 0x23ae
        MOVI             R3, 0   # 0x23b2
        ADDI_P           R3, 0, R3, 1   # 0x23b6
        C_ADD            R14, R1   # 0x23ba
        SETP_LT_NP       P0, R0, R11, R14   # 0x23bc
        MOVI             R5, 10   # 0x23c0
        MOV_P            R3, 0, R5, R0, R0   # 0x23c4
        MOVI             R5, 0   # 0x23c8
        MOV_P            R14, 0, R5, R0, R0   # 0x23cc
        C_CHWIDTH        R5, 1   # 0x23d0
        ADD              R5, R10, R15, R0   # 0x23d2
        C_CHWIDTH        R10, 1   # 0x23d6
        ADD              R10, R3, R5, R0   # 0x23d8
        C_CHWIDTH        R5, 0   # 0x23dc
        LD_LOCAL         R5, 32   # 0x23de
        C_ADDI           R13, 2   # 0x23e2
        SETP_NE_NP       P0, R0, R12, R13   # 0x23e4
        BRA_PRED         0, L236c   # 0x23e8
        C_BRA            L23f6   # 0x23ec
L23ee:  MOVI             R13, 0   # 0x23ee
        LD_LOCAL         R3, 16   # 0x23f2
L23f6:  LD_LOCAL         R3, 24   # 0x23f6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x23fa
        LD_LOCAL         R11, 16   # 0x23fe
        MOVI             R15, 0   # 0x2402
        BRA_PRED         0, L2448   # 0x2406
        C_CHWIDTH        R10, 1   # 0x240a
        LD_LOCAL         R3, 40   # 0x240c
        C_MUL_LO         R3, R2   # 0x2410
        C_ADD            R3, R13   # 0x2412
        C_SHLI           R3, 2   # 0x2414
        C_MOV            R13, R5   # 0x2416
        LD_LOCAL         R5, 12   # 0x2418
        C_ADD            R3, R5   # 0x241c
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x241e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2422
        C_ADD            R14, R3   # 0x2426
        SETP_LT_NP       P1, R0, R11, R14   # 0x2428
        MOV_P            R14, 1, R15, R0, R0   # 0x242c
        MOVI             R1, 0   # 0x2430
        ADDI_P           R1, 0, R1, 1   # 0x2434
        MOVI             R5, 10   # 0x2438
        MOV_P            R1, 1, R5, R0, R0   # 0x243c
        C_MOV            R5, R13   # 0x2440
        ADD              R10, R1, R10, R0   # 0x2442
        C_MOV            R1, R3   # 0x2446
L2448:  C_ADD            R5, R2   # 0x2448
        LD_LOCAL         R3, 40   # 0x244a
        C_ADDI           R3, 1   # 0x244e
        ST_LOCAL         R3, 40   # 0x2450
        SETP_NE_NP       P0, R0, R3, R2   # 0x2454
        LD_LOCAL         R3, 36   # 0x2458
        BRA_PRED         4, L2466   # 0x245c
        BRA              L2350   # 0x2460
L2464:  C_MOV            R10, R1   # 0x2464
L2466:  CHWIDTH_MULTI    1088, 0   # 0x2466
        MOVI             R6, 0   # 0x246a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x246e
        ST_LOCAL         R10, 40   # 0x2472
        BRA_PRED         0, L2664   # 0x2476
        MOVI             R3, 0   # 0x247a
L247e:  ST_LOCAL         R3, 32   # 0x247e
        MUL_LO           R14, R3, R2, R0   # 0x2482
        MOVI             R3, 0   # 0x2486
L248a:  LD_LOCAL         R1, 20   # 0x248a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x248e
        MOVI             R5, 0   # 0x2492
        MOVI             R1, 0   # 0x2496
        BRA_PRED         0, L24f4   # 0x249a
        C_MOV            R13, R3   # 0x249e
L24a0:  ADD              R10, R6, R5, R0   # 0x24a0
        C_SHLI           R10, 1   # 0x24a4
        C_ADD            R10, R7   # 0x24a6
        SHLI             R11, R13, 1   # 0x24a8
        C_ADD            R11, R9   # 0x24ac
        SZ_GLOBAL_LD_U16 R11, R8, R11, 0, 0   # 0x24ae
        SZ_GLOBAL_LD_U16 R15, R0, R10, 0, 0   # 0x24b2
        C_MUL_LO         R15, R11   # 0x24b6
        SHRI             R11, R15, 5   # 0x24b8
        ANDI             R11, R11, 127   # 0x24bc
        C_SHRI           R15, 2   # 0x24c0
        C_ANDI           R15, 15   # 0x24c2
        MAD_ACC          R1, R15, R11   # 0x24c4
        ADD              R15, R2, R13, R0   # 0x24c6
        C_SHLI           R15, 1   # 0x24ca
        C_ADD            R15, R9   # 0x24cc
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x24ce
        C_ADDI           R10, 2   # 0x24d2
        SZ_GLOBAL_LD_U16 R10, R0, R10, 0, 0   # 0x24d4
        C_MUL_LO         R15, R10   # 0x24d8
        SHRI             R10, R15, 5   # 0x24da
        ANDI             R10, R10, 127   # 0x24de
        C_SHRI           R15, 2   # 0x24e2
        C_ANDI           R15, 15   # 0x24e4
        MAD_ACC          R1, R15, R10   # 0x24e6
        C_ADD            R13, R4   # 0x24e8
        C_ADDI           R5, 2   # 0x24ea
        SETP_NE_NP       P0, R0, R12, R5   # 0x24ec
        BRA_PRED         0, L24a0   # 0x24f0
L24f4:  LD_LOCAL         R15, 24   # 0x24f4
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x24f8
        BRA_PRED         0, L2526   # 0x24fc
        MADLO            R15, R5, R2, R3   # 0x2500
        C_SHLI           R15, 1   # 0x2504
        C_ADD            R15, R9   # 0x2506
        SZ_GLOBAL_LD_U16 R15, R8, R15, 0, 0   # 0x2508
        C_ADD            R5, R14   # 0x250c
        C_SHLI           R5, 1   # 0x250e
        C_ADD            R5, R7   # 0x2510
        SZ_GLOBAL_LD_U16 R5, R0, R5, 0, 0   # 0x2512
        C_MUL_LO         R5, R15   # 0x2516
        SHRI             R15, R5, 5   # 0x2518
        ANDI             R15, R15, 127   # 0x251c
        C_SHRI           R5, 2   # 0x2520
        C_ANDI           R5, 15   # 0x2522
        MAD_ACC          R1, R5, R15   # 0x2524
L2526:  ADD              R5, R3, R14, R0   # 0x2526
        C_SHLI           R5, 2   # 0x252a
        LD_LOCAL         R15, 12   # 0x252c
        C_ADD            R5, R15   # 0x2530
        LD_LOCAL         R11, 28   # 0x2532
        ST_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2536
        C_ADDI           R3, 1   # 0x253a
        SETP_NE_NP       P0, R0, R3, R2   # 0x253c
        BRA_PRED         0, L248a   # 0x2540
        C_ADD            R6, R2   # 0x2544
        LD_LOCAL         R3, 32   # 0x2546
        C_ADDI           R3, 1   # 0x254a
        SETP_NE_NP       P0, R0, R3, R2   # 0x254c
        BRA_PRED         0, L247e   # 0x2550
        MOVI             R1, 0   # 0x2554
        C_MOV            R8, R1   # 0x2558
        MOVI             R15, 0   # 0x255a
        MOVI             R1, 0   # 0x255e
        ST_LOCAL         R1, 32   # 0x2562
        MOVI             R13, 0   # 0x2566
        LD_LOCAL         R10, 16   # 0x256a
L256e:  LD_LOCAL         R3, 20   # 0x256e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2572
        BRA_PRED         0, L25fa   # 0x2576
        MOVI             R9, 0   # 0x257a
        LD_LOCAL         R3, 12   # 0x257e
L2582:  C_CHWIDTH        R8, 1   # 0x2582
        C_CHWIDTH        R5, 0   # 0x2584
        ADD              R3, R15, R9, R0   # 0x2586
        C_SHLI           R3, 2   # 0x258a
        LD_LOCAL         R4, 12   # 0x258c
        C_ADD            R3, R4   # 0x2590
        LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x2592
        C_MOV            R14, R15   # 0x2596
        SETP_LT_NP       P0, R0, R13, R5   # 0x2598
        MOVI             R15, 0   # 0x259c
        ADDI_P           R15, 0, R15, 1   # 0x25a0
        C_ADD            R1, R5   # 0x25a4
        LD_LOCAL         R10, 16   # 0x25a6
        SETP_LT_NP       P0, R0, R10, R1   # 0x25aa
        LD_LOCAL         R10, 16   # 0x25ae
        MOVI             R4, 10   # 0x25b2
        MOV_P            R15, 0, R4, R0, R0   # 0x25b6
        MOVI             R6, 0   # 0x25ba
        MOV_P            R1, 0, R6, R0, R0   # 0x25be
        C_ADDI           R3, 4   # 0x25c2
        LD_GLOBAL_IDX    R13, R11, R3, 0, 0   # 0x25c4
        SETP_LT_NP       P0, R0, R5, R13   # 0x25c8
        MOVI             R3, 0   # 0x25cc
        ADDI_P           R3, 0, R3, 1   # 0x25d0
        C_ADD            R1, R13   # 0x25d4
        SETP_LT_NP       P0, R0, R10, R1   # 0x25d6
        C_CHWIDTH        R5, 1   # 0x25da
        MOV_P            R3, 0, R4, R0, R0   # 0x25dc
        MOV_P            R1, 0, R6, R0, R0   # 0x25e0
        ADD              R5, R15, R8, R0   # 0x25e4
        C_MOV            R15, R14   # 0x25e8
        ADD              R8, R3, R5, R0   # 0x25ea
        C_ADDI           R9, 2   # 0x25ee
        SETP_NE_NP       P0, R0, R12, R9   # 0x25f0
        BRA_PRED         0, L2582   # 0x25f4
        C_BRA            L25fe   # 0x25f8
L25fa:  MOVI             R9, 0   # 0x25fa
L25fe:  LD_LOCAL         R3, 24   # 0x25fe
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2602
        MOVI             R14, 0   # 0x2606
        MOVI             R6, 10   # 0x260a
        BRA_PRED         0, L264a   # 0x260e
        C_CHWIDTH        R8, 1   # 0x2612
        LD_LOCAL         R3, 32   # 0x2614
        C_MUL_LO         R3, R2   # 0x2618
        C_ADD            R3, R9   # 0x261a
        C_SHLI           R3, 2   # 0x261c
        LD_LOCAL         R4, 12   # 0x261e
        C_ADD            R3, R4   # 0x2622
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2624
        SETP_LT_NP       P0, R0, R13, R3   # 0x2628
        C_ADD            R1, R3   # 0x262c
        SETP_LT_NP       P1, R0, R10, R1   # 0x262e
        C_CHWIDTH        R5, 0   # 0x2632
        MOV_P            R1, 1, R14, R0, R0   # 0x2634
        MOVI             R5, 0   # 0x2638
        ADDI_P           R5, 0, R5, 1   # 0x263c
        MOV_P            R5, 1, R6, R0, R0   # 0x2640
        ADD              R8, R5, R8, R0   # 0x2644
        C_MOV            R13, R3   # 0x2648
L264a:  C_ADD            R15, R2   # 0x264a
        LD_LOCAL         R3, 32   # 0x264c
        C_ADDI           R3, 1   # 0x2650
        ST_LOCAL         R3, 32   # 0x2652
        SETP_NE_NP       P0, R0, R3, R2   # 0x2656
        LD_LOCAL         R9, 36   # 0x265a
        BRA_PRED         4, L2668   # 0x265e
        C_BRA            L256e   # 0x2662
L2664:  C_MOV            R8, R6   # 0x2664
        C_MOV            R9, R3   # 0x2666
L2668:  C_CHWIDTH        R5, 0   # 0x2668
        LD_LOCAL         R1, 56   # 0x266a
        C_MOV            R5, R1   # 0x266e
        C_CHWIDTH        R5, 1   # 0x2670
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2672
        LD_LOCAL         R12, 52   # 0x2676
        LD_LOCAL         R10, 40   # 0x267a
        BRA_PRED         0, L272e   # 0x267e
        MOVI             R1, 0   # 0x2682
        ANDI             R4, R2, 3   # 0x2686
        MOVI             R6, 0   # 0x268a
L268e:  LD_LOCAL         R3, 20   # 0x268e
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x2692
        MOVI             R3, 0   # 0x2696
        BRA_PRED         0, L26f2   # 0x269a
L269e:  CHWIDTH_MULTI    40960, 1   # 0x269e
        ADD              R14, R1, R3, R0   # 0x26a2
        C_SHLI           R14, 1   # 0x26a6
        C_ADD            R14, R7   # 0x26a8
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x26aa
        SUB              R15, R15, R12, R0   # 0x26ae
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x26b2
        C_CHWIDTH        R15, 0   # 0x26b6
        ADDI             R15, R14, 2   # 0x26b8
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x26bc
        SUB              R13, R13, R12, R0   # 0x26c0
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x26c4
        ADDI             R15, R14, 4   # 0x26c8
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x26cc
        SUB              R13, R13, R12, R0   # 0x26d0
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x26d4
        C_CHWIDTH        R15, 1   # 0x26d8
        C_ADDI           R14, 6   # 0x26da
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x26dc
        SUB              R15, R15, R12, R0   # 0x26e0
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x26e4
        C_ADDI           R3, 4   # 0x26e8
        SETP_NE_NP       P0, R0, R9, R3   # 0x26ea
        BRA_PRED         0, L269e   # 0x26ee
L26f2:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x26f2
        BRA_PRED         0, L2722   # 0x26f6
        C_ADD            R3, R1   # 0x26fa
        C_MOV            R14, R4   # 0x26fc
L26fe:  C_CHWIDTH        R13, 1   # 0x26fe
        C_CHWIDTH        R15, 0   # 0x2700
        SHLI             R15, R3, 1   # 0x2702
        C_ADD            R15, R7   # 0x2706
        SZ_GLOBAL_LD_U16 R13, R0, R15, 0, 0   # 0x2708
        SUB              R13, R13, R12, R0   # 0x270c
        SZ_GLOBAL_ST_16  R13, R0, R15, 0, 0   # 0x2710
        C_ADDI           R3, 1   # 0x2714
        ADDI             R14, R14, -1   # 0x2716
        SETP_NE_NPI      P0, R0, R14, 0   # 0x271a
        BRA_PRED         0, L26fe   # 0x271e
L2722:  C_ADD            R1, R2   # 0x2722
        C_ADDI           R6, 1   # 0x2724
        SETP_NE_NP       P0, R0, R6, R2   # 0x2726
        BRA_PRED         0, L268e   # 0x272a
L272e:  CHWIDTH_MULTI    41248, 0   # 0x272e
        LD_LOCAL         R1, 60   # 0x2732
        MOVI             R2, 0   # 0x2736
        CALL             R14, 129505   # 0x273a
        C_MOV            R2, R1   # 0x273e
        LD_LOCAL         R1, 64   # 0x2740
        CALL             R14, 129500   # 0x2744
        C_MOV            R2, R1   # 0x2748
        C_MOV            R1, R10   # 0x274a
        CALL             R14, 129496   # 0x274c
        C_MOV            R2, R1   # 0x2750
        C_MOV            R1, R8   # 0x2752
        CALL             R14, 129492   # 0x2754
        C_MOV            R2, R5   # 0x2758
        CALL             R14, 129489   # 0x275a
        LD_LOCAL         R14, 48   # 0x275e
        LD_LOCAL         R13, 92   # 0x2762
        LD_LOCAL         R12, 88   # 0x2766
        LD_LOCAL         R11, 84   # 0x276a
        LD_LOCAL         R10, 80   # 0x276e
        LD_LOCAL         R9, 76   # 0x2772
        LD_LOCAL         R8, 72   # 0x2776
        C_RET            224   # 0x277a
        CHWIDTH_MULTI    7, 1   # 0x277c
        XOR              R0, R2, R1, R0   # 0x2780
        CHWIDTH_MULTI    7, 0   # 0x2784
        C_ANDI           R0, 1   # 0x2788
        SETP_NE_NPI      P0, R0, R0, 0   # 0x278a
        MOVI             R0, 40961   # 0x278e
        C_MOV            R7, R0   # 0x2792
        SHRI             R0, R2, 1   # 0x2794
        C_CHWIDTH        R2, 1   # 0x2798
        XOR              R2, R0, R7, R0   # 0x279a
        C_CHWIDTH        R2, 0   # 0x279e
        MOV_P            R0, 0, R2, R0, R0   # 0x27a0
        C_CHWIDTH        R0, 1   # 0x27a4
        SHRI             R2, R1, 1   # 0x27a6
        C_CHWIDTH        R2, 1   # 0x27aa
        XOR              R2, R2, R0, R0   # 0x27ac
        CHWIDTH_MULTI    5, 0   # 0x27b0
        C_ANDI           R2, 1   # 0x27b4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27b6
        C_CHWIDTH        R2, 1   # 0x27ba
        SHRI             R0, R0, 1   # 0x27bc
        XOR              R2, R0, R7, R0   # 0x27c0
        C_CHWIDTH        R2, 0   # 0x27c4
        SEL              R0, 0, R2, R0, R0   # 0x27c6
        C_CHWIDTH        R0, 1   # 0x27ca
        SHRI             R2, R1, 2   # 0x27cc
        C_CHWIDTH        R2, 1   # 0x27d0
        XOR              R2, R2, R0, R0   # 0x27d2
        CHWIDTH_MULTI    5, 0   # 0x27d6
        C_ANDI           R2, 1   # 0x27da
        SETP_NE_NPI      P0, R0, R2, 0   # 0x27dc
        C_CHWIDTH        R2, 1   # 0x27e0
        SHRI             R0, R0, 1   # 0x27e2
        XOR              R2, R0, R7, R0   # 0x27e6
        C_CHWIDTH        R2, 0   # 0x27ea
        SEL              R0, 0, R2, R0, R0   # 0x27ec
        C_CHWIDTH        R0, 1   # 0x27f0
        SHRI             R2, R1, 3   # 0x27f2
        C_CHWIDTH        R2, 1   # 0x27f6
        XOR              R2, R2, R0, R0   # 0x27f8
        CHWIDTH_MULTI    5, 0   # 0x27fc
        C_ANDI           R2, 1   # 0x2800
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2802
        C_CHWIDTH        R2, 1   # 0x2806
        SHRI             R0, R0, 1   # 0x2808
        XOR              R2, R0, R7, R0   # 0x280c
        C_CHWIDTH        R2, 0   # 0x2810
        SEL              R0, 0, R2, R0, R0   # 0x2812
        C_CHWIDTH        R0, 1   # 0x2816
        SHRI             R2, R1, 4   # 0x2818
        C_CHWIDTH        R2, 1   # 0x281c
        XOR              R2, R2, R0, R0   # 0x281e
        CHWIDTH_MULTI    5, 0   # 0x2822
        C_ANDI           R2, 1   # 0x2826
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2828
        C_CHWIDTH        R2, 1   # 0x282c
        SHRI             R0, R0, 1   # 0x282e
        XOR              R2, R0, R7, R0   # 0x2832
        C_CHWIDTH        R2, 0   # 0x2836
        SEL              R0, 0, R2, R0, R0   # 0x2838
        C_CHWIDTH        R0, 1   # 0x283c
        SHRI             R2, R1, 5   # 0x283e
        C_CHWIDTH        R2, 1   # 0x2842
        XOR              R2, R2, R0, R0   # 0x2844
        CHWIDTH_MULTI    5, 0   # 0x2848
        C_ANDI           R2, 1   # 0x284c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x284e
        C_CHWIDTH        R2, 1   # 0x2852
        SHRI             R0, R0, 1   # 0x2854
        XOR              R2, R0, R7, R0   # 0x2858
        C_CHWIDTH        R2, 0   # 0x285c
        SEL              R0, 0, R2, R0, R0   # 0x285e
        C_CHWIDTH        R0, 1   # 0x2862
        SHRI             R2, R1, 6   # 0x2864
        C_CHWIDTH        R2, 1   # 0x2868
        XOR              R2, R2, R0, R0   # 0x286a
        CHWIDTH_MULTI    5, 0   # 0x286e
        C_ANDI           R2, 1   # 0x2872
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2874
        C_CHWIDTH        R2, 1   # 0x2878
        SHRI             R0, R0, 1   # 0x287a
        XOR              R2, R0, R7, R0   # 0x287e
        C_CHWIDTH        R2, 0   # 0x2882
        SEL              R0, 0, R2, R0, R0   # 0x2884
        MOVI             R2, 128   # 0x2888
        C_CHWIDTH        R2, 1   # 0x288c
        AND              R2, R1, R2, R0   # 0x288e
        C_CHWIDTH        R2, 0   # 0x2892
        SHRI             R2, R2, 7   # 0x2894
        ANDI             R3, R0, 1   # 0x2898
        C_CHWIDTH        R0, 1   # 0x289c
        C_CHWIDTH        R0, 0   # 0x289e
        SETP_EQ_NP       P0, R0, R2, R3   # 0x28a0
        C_CHWIDTH        R2, 1   # 0x28a4
        SHRI             R0, R0, 1   # 0x28a6
        XOR              R2, R0, R7, R0   # 0x28aa
        C_CHWIDTH        R2, 0   # 0x28ae
        MOV_P            R2, 0, R0, R0, R0   # 0x28b0
        C_CHWIDTH        R2, 1   # 0x28b4
        SHRI             R0, R1, 8   # 0x28b6
        C_CHWIDTH        R0, 1   # 0x28ba
        XOR              R0, R2, R0, R0   # 0x28bc
        CHWIDTH_MULTI    5, 0   # 0x28c0
        C_ANDI           R0, 1   # 0x28c4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x28c6
        SHRI             R0, R2, 1   # 0x28ca
        C_CHWIDTH        R2, 1   # 0x28ce
        XOR              R2, R0, R7, R0   # 0x28d0
        C_CHWIDTH        R2, 0   # 0x28d4
        SEL              R0, 0, R2, R0, R0   # 0x28d6
        C_CHWIDTH        R0, 1   # 0x28da
        SHRI             R2, R1, 9   # 0x28dc
        C_CHWIDTH        R2, 1   # 0x28e0
        XOR              R2, R2, R0, R0   # 0x28e2
        CHWIDTH_MULTI    5, 0   # 0x28e6
        C_ANDI           R2, 1   # 0x28ea
        SETP_NE_NPI      P0, R0, R2, 0   # 0x28ec
        C_CHWIDTH        R2, 1   # 0x28f0
        SHRI             R0, R0, 1   # 0x28f2
        XOR              R2, R0, R7, R0   # 0x28f6
        C_CHWIDTH        R2, 0   # 0x28fa
        SEL              R0, 0, R2, R0, R0   # 0x28fc
        C_CHWIDTH        R0, 1   # 0x2900
        SHRI             R2, R1, 10   # 0x2902
        C_CHWIDTH        R2, 1   # 0x2906
        XOR              R2, R2, R0, R0   # 0x2908
        CHWIDTH_MULTI    5, 0   # 0x290c
        C_ANDI           R2, 1   # 0x2910
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2912
        C_CHWIDTH        R2, 1   # 0x2916
        SHRI             R0, R0, 1   # 0x2918
        XOR              R2, R0, R7, R0   # 0x291c
        C_CHWIDTH        R2, 0   # 0x2920
        SEL              R0, 0, R2, R0, R0   # 0x2922
        C_CHWIDTH        R0, 1   # 0x2926
        SHRI             R2, R1, 11   # 0x2928
        C_CHWIDTH        R2, 1   # 0x292c
        XOR              R2, R2, R0, R0   # 0x292e
        CHWIDTH_MULTI    5, 0   # 0x2932
        C_ANDI           R2, 1   # 0x2936
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2938
        C_CHWIDTH        R2, 1   # 0x293c
        SHRI             R0, R0, 1   # 0x293e
        XOR              R2, R0, R7, R0   # 0x2942
        C_CHWIDTH        R2, 0   # 0x2946
        SEL              R0, 0, R2, R0, R0   # 0x2948
        C_CHWIDTH        R0, 1   # 0x294c
        SHRI             R2, R1, 12   # 0x294e
        C_CHWIDTH        R2, 1   # 0x2952
        XOR              R2, R2, R0, R0   # 0x2954
        CHWIDTH_MULTI    5, 0   # 0x2958
        C_ANDI           R2, 1   # 0x295c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x295e
        C_CHWIDTH        R2, 1   # 0x2962
        SHRI             R0, R0, 1   # 0x2964
        XOR              R2, R0, R7, R0   # 0x2968
        C_CHWIDTH        R2, 0   # 0x296c
        SEL              R0, 0, R2, R0, R0   # 0x296e
        C_CHWIDTH        R0, 1   # 0x2972
        SHRI             R2, R1, 13   # 0x2974
        C_CHWIDTH        R2, 1   # 0x2978
        XOR              R2, R2, R0, R0   # 0x297a
        CHWIDTH_MULTI    5, 0   # 0x297e
        C_ANDI           R2, 1   # 0x2982
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2984
        C_CHWIDTH        R2, 1   # 0x2988
        SHRI             R0, R0, 1   # 0x298a
        XOR              R2, R0, R7, R0   # 0x298e
        C_CHWIDTH        R2, 0   # 0x2992
        SEL              R0, 0, R2, R0, R0   # 0x2994
        C_CHWIDTH        R0, 1   # 0x2998
        SHRI             R2, R1, 14   # 0x299a
        C_CHWIDTH        R2, 1   # 0x299e
        XOR              R2, R2, R0, R0   # 0x29a0
        CHWIDTH_MULTI    5, 0   # 0x29a4
        C_ANDI           R2, 1   # 0x29a8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x29aa
        C_CHWIDTH        R2, 1   # 0x29ae
        SHRI             R0, R0, 1   # 0x29b0
        XOR              R2, R0, R7, R0   # 0x29b4
        C_CHWIDTH        R2, 0   # 0x29b8
        SEL              R0, 0, R2, R0, R0   # 0x29ba
        SHRI             R1, R1, 15   # 0x29be
        ANDI             R2, R0, 1   # 0x29c2
        C_CHWIDTH        R0, 1   # 0x29c6
        C_CHWIDTH        R0, 0   # 0x29c8
        SETP_EQ_NP       P0, R0, R1, R2   # 0x29ca
        C_CHWIDTH        R1, 1   # 0x29ce
        SHRI             R0, R0, 1   # 0x29d0
        XOR              R1, R0, R7, R0   # 0x29d4
        C_CHWIDTH        R1, 0   # 0x29d8
        MOV_P            R1, 0, R0, R0, R0   # 0x29da
        MOVI             R0, 65535   # 0x29de
        C_AND            R1, R0   # 0x29e2
        C_RET            224   # 0x29e4
        MOVI             R15, 2   # 0x29e6
        LD_GLOBAL        R15, R15, 24   # 0x29ea
        SRD              R0, 3   # 0x29ee
        C_ADD            R15, R0   # 0x29f0
        ST_LOCAL         R8, 200   # 0x29f2
        C_CHWIDTH        R8, 1   # 0x29f6
        ST_LOCAL         R9, 204   # 0x29f8
        ST_LOCAL         R10, 208   # 0x29fc
        ST_LOCAL         R11, 212   # 0x2a00
        ST_LOCAL         R12, 216   # 0x2a04
        ST_LOCAL         R13, 220   # 0x2a08
        ST_LOCAL         R14, 188   # 0x2a0c
        ST_LOCAL         R2, 124   # 0x2a10
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x2a14
        SHLI             R0, R0, 16   # 0x2a18
        LD_GLOBAL_IDX    R5, R1, R2, 0, 56   # 0x2a1c
        SHRI             R4, R5, 16   # 0x2a20
        OR               R6, R0, R4, R0   # 0x2a24
        MOVI             R0, 65535   # 0x2a28
        AND              R7, R5, R0, R0   # 0x2a2c
        ST_LOCAL         R1, 108   # 0x2a30
        SZ_GLOBAL_LD_U16 R8, R1, R2, 0, 4   # 0x2a34
        MOVI             R2, 0   # 0x2a38
        C_MOV            R14, R3   # 0x2a3c
        C_CHWIDTH        R14, 1   # 0x2a3e
        CVT_SEXT         R3, R8, R0, R0   # 0x2a40
        SETP_LT_NPI      P0, R0, R3, 1   # 0x2a44
        BRA_PRED         0, L2d7a   # 0x2a48
        C_CHWIDTH        R14, 0   # 0x2a4c
        C_MOV            R12, R7   # 0x2a4e
        C_CHWIDTH        R7, 1   # 0x2a50
        C_MOV            R1, R6   # 0x2a52
        ADDI             R7, R8, 255   # 0x2a54
        CHWIDTH_MULTI    384, 0   # 0x2a58
        ST_LOCAL         R7, 132   # 0x2a5c
        MOVI             R4, 1   # 0x2a60
        C_MOV            R7, R4   # 0x2a64
        ST_LOCAL         R7, 112   # 0x2a66
        MOVI             R4, 255   # 0x2a6a
        C_MOV            R6, R2   # 0x2a6e
        ST_LOCAL         R2, 100   # 0x2a70
        ST_LOCAL         R2, 120   # 0x2a74
        ST_LOCAL         R14, 128   # 0x2a78
        C_MOV            R5, R14   # 0x2a7c
        C_CHWIDTH        R5, 1   # 0x2a7e
        ST_LOCAL         R8, 104   # 0x2a80
        ST_LOCAL         R4, 116   # 0x2a84
L2a88:  C_CHWIDTH        R11, 0   # 0x2a88
        C_MOV            R11, R1   # 0x2a8a
        SHLI             R7, R11, 16   # 0x2a8c
        C_MOV            R9, R12   # 0x2a90
        AND              R14, R7, R9, R0   # 0x2a92
        ADD              R8, R7, R9, R0   # 0x2a96
        C_OR             R7, R9   # 0x2a9a
        C_ANDN           R7, R8   # 0x2a9c
        C_OR             R7, R14   # 0x2a9e
        SHRI             R7, R7, 31   # 0x2aa0
        SHRI             R14, R11, 16   # 0x2aa4
        C_ADD            R7, R14   # 0x2aa8
        OR               R10, R8, R7, R0   # 0x2aaa
        CVT_SEXT         R7, R5, R0, R0   # 0x2aae
        MOVI48           R3, 4294967295   # 0x2ab2
        SETP_LT_NP       P0, R0, R3, R7   # 0x2ab8
        BRA_PRED         4, L2b1c   # 0x2abc
        MOVI             R8, 0   # 0x2ac0
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2ac4
        BRA_PRED         0, L2b7c   # 0x2ac8
        C_CHWIDTH        R5, 0   # 0x2acc
        C_MOV            R11, R1   # 0x2ace
        C_MOV            R9, R12   # 0x2ad0
L2ad2:  LD_GLOBAL_IDX    R7, R11, R9, 0, 8   # 0x2ad2
        LD_GLOBAL_IDX    R14, R11, R9, 0, 12   # 0x2ad6
        SHLI             R14, R14, 16   # 0x2ada
        SHRI             R3, R7, 16   # 0x2ade
        C_OR             R3, R14   # 0x2ae2
        C_CHWIDTH        R14, 1   # 0x2ae4
        C_AND            R7, R0   # 0x2ae6
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 2   # 0x2ae8
        C_CHWIDTH        R14, 0   # 0x2aec
        SETP_EQ_NP       P0, R0, R14, R5   # 0x2aee
        BRA_PRED         0, L2b8a   # 0x2af2
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2af6
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2afa
        SHRI             R14, R7, 16   # 0x2afe
        SHLI             R9, R3, 16   # 0x2b02
        OR               R11, R9, R14, R0   # 0x2b06
        C_AND            R3, R0   # 0x2b0a
        C_OR             R3, R7   # 0x2b0c
        AND              R9, R7, R0, R0   # 0x2b0e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2b12
        BRA_PRED         4, L2ad2   # 0x2b16
        C_BRA            L2b7c   # 0x2b1a
L2b1c:  MOVI             R8, 0   # 0x2b1c
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b20
        BRA_PRED         0, L2b7c   # 0x2b24
L2b28:  LD_GLOBAL_IDX    R3, R11, R9, 0, 8   # 0x2b28
        LD_GLOBAL_IDX    R7, R11, R9, 0, 12   # 0x2b2c
        SHLI             R7, R7, 16   # 0x2b30
        SHRI             R14, R3, 16   # 0x2b34
        C_OR             R7, R14   # 0x2b38
        C_CHWIDTH        R14, 1   # 0x2b3a
        C_AND            R3, R0   # 0x2b3c
        SZ_GLOBAL_LD_U16 R14, R7, R3, 0, 0   # 0x2b3e
        C_CHWIDTH        R3, 1   # 0x2b42
        XOR              R14, R14, R2, R0   # 0x2b44
        AND              R3, R14, R4, R0   # 0x2b48
        C_CHWIDTH        R3, 0   # 0x2b4c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2b4e
        BRA_PRED         0, L2b8a   # 0x2b52
        C_CHWIDTH        R14, 0   # 0x2b56
        LD_GLOBAL_IDX    R3, R11, R9, 0, 4   # 0x2b58
        LD_GLOBAL_IDX    R7, R11, R9, 0, 0   # 0x2b5c
        SHRI             R14, R7, 16   # 0x2b60
        SHLI             R9, R3, 16   # 0x2b64
        OR               R11, R9, R14, R0   # 0x2b68
        C_AND            R3, R0   # 0x2b6c
        C_OR             R3, R7   # 0x2b6e
        AND              R9, R7, R0, R0   # 0x2b70
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2b74
        BRA_PRED         0, L2b28   # 0x2b78
L2b7c:  MOVI             R9, 0   # 0x2b7c
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b80
        BRA_PRED         0, L2bf2   # 0x2b84
        C_BRA            L2b96   # 0x2b88
L2b8a:  C_CHWIDTH        R14, 0   # 0x2b8a
        C_MOV            R8, R11   # 0x2b8c
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2b8e
        BRA_PRED         0, L2bf2   # 0x2b92
L2b96:  MOVI             R10, 0   # 0x2b96
        MOVI             R14, 0   # 0x2b9a
L2b9e:  C_MOV            R4, R12   # 0x2b9e
        C_MOV            R11, R1   # 0x2ba0
        SHLI             R3, R10, 16   # 0x2ba2
        AND              R7, R3, R14, R0   # 0x2ba6
        ADD              R1, R3, R14, R0   # 0x2baa
        C_OR             R3, R14   # 0x2bae
        C_ANDN           R3, R1   # 0x2bb0
        C_OR             R3, R7   # 0x2bb2
        SHRI             R3, R3, 31   # 0x2bb4
        SHRI             R7, R10, 16   # 0x2bb8
        C_ADD            R3, R7   # 0x2bbc
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x2bbe
        ST_GLOBAL_IDX    R1, R11, R4, 0, 0   # 0x2bc2
        LD_GLOBAL_IDX    R14, R11, R4, 0, 4   # 0x2bc6
        ST_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2bca
        SHRI             R3, R7, 16   # 0x2bce
        SHLI             R10, R14, 16   # 0x2bd2
        OR               R1, R10, R3, R0   # 0x2bd6
        AND              R3, R14, R0, R0   # 0x2bda
        C_OR             R3, R7   # 0x2bde
        AND              R12, R7, R0, R0   # 0x2be0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2be4
        C_MOV            R10, R11   # 0x2be8
        C_MOV            R14, R4   # 0x2bea
        BRA_PRED         0, L2b9e   # 0x2bec
        C_BRA            L2bfa   # 0x2bf0
L2bf2:  MOVI             R11, 0   # 0x2bf2
        MOVI             R4, 0   # 0x2bf6
L2bfa:  C_MOV            R12, R4   # 0x2bfa
        C_MOV            R1, R11   # 0x2bfc
        SHLI             R3, R8, 16   # 0x2bfe
        AND              R7, R3, R9, R0   # 0x2c02
        ADD              R14, R3, R9, R0   # 0x2c06
        C_OR             R3, R9   # 0x2c0a
        C_ANDN           R3, R14   # 0x2c0c
        C_OR             R3, R7   # 0x2c0e
        SHRI             R3, R3, 31   # 0x2c10
        SHRI             R7, R8, 16   # 0x2c14
        C_ADD            R3, R7   # 0x2c18
        C_OR             R3, R14   # 0x2c1a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2c1c
        BRA_PRED         0, L2c7a   # 0x2c20
        C_CHWIDTH        R11, 1   # 0x2c24
        C_MOV            R7, R1   # 0x2c26
        C_MOV            R4, R12   # 0x2c28
        LD_GLOBAL_IDX    R3, R7, R4, 0, 0   # 0x2c2a
        LD_GLOBAL_IDX    R7, R7, R4, 0, 4   # 0x2c2e
        SHLI             R7, R7, 16   # 0x2c32
        SHRI             R14, R3, 16   # 0x2c36
        C_OR             R7, R14   # 0x2c3a
        C_AND            R3, R0   # 0x2c3c
        LD_GLOBAL_IDX    R14, R7, R3, 0, 8   # 0x2c3e
        LD_GLOBAL_IDX    R3, R7, R3, 0, 12   # 0x2c42
        SHLI             R3, R3, 16   # 0x2c46
        SHRI             R7, R14, 16   # 0x2c4a
        C_OR             R3, R7   # 0x2c4e
        AND              R7, R14, R0, R0   # 0x2c50
        C_CHWIDTH        R14, 1   # 0x2c54
        SZ_GLOBAL_LD_U16 R14, R3, R7, 0, 0   # 0x2c56
        C_CHWIDTH        R14, 0   # 0x2c5a
        SHRI             R3, R14, 8   # 0x2c5c
        LD_LOCAL         R14, 112   # 0x2c60
        AND              R11, R3, R14, R0   # 0x2c64
        LD_LOCAL         R14, 120   # 0x2c68
        C_CHWIDTH        R14, 1   # 0x2c6c
        ADDI             R14, R14, 1   # 0x2c6e
        C_CHWIDTH        R14, 0   # 0x2c72
        ST_LOCAL         R14, 120   # 0x2c74
        C_BRA            L2d14   # 0x2c78
L2c7a:  CHWIDTH_MULTI    3072, 1   # 0x2c7a
        LD_GLOBAL_IDX    R3, R8, R9, 0, 12   # 0x2c7e
        SHLI             R3, R3, 16   # 0x2c82
        LD_GLOBAL_IDX    R7, R8, R9, 0, 8   # 0x2c86
        SHRI             R14, R7, 16   # 0x2c8a
        C_OR             R3, R14   # 0x2c8e
        C_AND            R7, R0   # 0x2c90
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 0   # 0x2c92
        C_CHWIDTH        R10, 0   # 0x2c96
        LD_GLOBAL_IDX    R14, R8, R9, 0, 4   # 0x2c98
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x2c9c
        SHRI             R3, R10, 9   # 0x2ca0
        C_CHWIDTH        R3, 1   # 0x2ca4
        AND              R3, R10, R3, R0   # 0x2ca6
        AND              R10, R14, R0, R0   # 0x2caa
        C_OR             R10, R7   # 0x2cae
        LD_LOCAL         R4, 112   # 0x2cb0
        AND              R11, R3, R4, R0   # 0x2cb4
        C_CHWIDTH        R3, 0   # 0x2cb8
        LD_LOCAL         R3, 100   # 0x2cba
        C_CHWIDTH        R3, 1   # 0x2cbe
        ADDI             R3, R3, 1   # 0x2cc0
        C_CHWIDTH        R3, 0   # 0x2cc4
        ST_LOCAL         R3, 100   # 0x2cc6
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x2cca
        BRA_PRED         0, L2d14   # 0x2cce
        SHRI             R3, R7, 16   # 0x2cd2
        SHLI             R14, R14, 16   # 0x2cd6
        C_OR             R3, R14   # 0x2cda
        C_AND            R7, R0   # 0x2cdc
        LD_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2cde
        SZ_GLOBAL_LD_U16 R10, R3, R7, 0, 4   # 0x2ce2
        ST_GLOBAL_IDX    R10, R8, R9, 0, 4   # 0x2ce6
        ST_GLOBAL_IDX    R14, R8, R9, 0, 0   # 0x2cea
        C_MOV            R9, R1   # 0x2cee
        C_MOV            R4, R12   # 0x2cf0
        LD_GLOBAL_IDX    R14, R9, R4, 0, 0   # 0x2cf2
        SZ_GLOBAL_LD_U16 R8, R9, R4, 0, 4   # 0x2cf6
        ST_GLOBAL_IDX    R8, R3, R7, 0, 4   # 0x2cfa
        ST_GLOBAL_IDX    R14, R3, R7, 0, 0   # 0x2cfe
        SHRI             R14, R3, 16   # 0x2d02
        ST_GLOBAL_IDX    R14, R9, R4, 0, 4   # 0x2d06
        SHLI             R3, R3, 16   # 0x2d0a
        C_OR             R3, R7   # 0x2d0e
        ST_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x2d10
L2d14:  CHWIDTH_MULTI    108, 1   # 0x2d14
        ADD              R6, R11, R6, R0   # 0x2d18
        C_MOV            R14, R0   # 0x2d1c
        XOR              R3, R5, R14, R0   # 0x2d1e
        C_CHWIDTH        R3, 0   # 0x2d22
        SHRI             R3, R3, 15   # 0x2d24
        ADD              R5, R5, R3, R0   # 0x2d28
        ADDI             R2, R2, 1   # 0x2d2c
        C_CHWIDTH        R2, 0   # 0x2d30
        LD_LOCAL         R8, 104   # 0x2d32
        SETP_NE_NP       P0, R0, R2, R8   # 0x2d36
        LD_LOCAL         R4, 116   # 0x2d3a
        BRA_PRED         0, L2a88   # 0x2d3e
        C_CHWIDTH        R5, 0   # 0x2d42
        C_CHWIDTH        R2, 1   # 0x2d44
        MOVI             R0, 255   # 0x2d46
        LD_LOCAL         R14, 132   # 0x2d4a
        AND              R2, R14, R0, R0   # 0x2d4e
        C_CHWIDTH        R2, 0   # 0x2d52
        LD_LOCAL         R0, 100   # 0x2d54
        SHLI             R0, R0, 2   # 0x2d58
        LD_LOCAL         R14, 120   # 0x2d5c
        C_CHWIDTH        R14, 1   # 0x2d60
        SUB              R14, R0, R14, R0   # 0x2d62
        C_CHWIDTH        R0, 1   # 0x2d66
        ADD              R0, R14, R6, R0   # 0x2d68
        CHWIDTH_MULTI    16449, 0   # 0x2d6c
        C_MOV            R6, R1   # 0x2d70
        C_MOV            R7, R12   # 0x2d72
        LD_LOCAL         R14, 128   # 0x2d74
        C_BRA            L2d80   # 0x2d78
L2d7a:  C_CHWIDTH        R14, 0   # 0x2d7a
        C_MOV            R5, R14   # 0x2d7c
        C_MOV            R0, R2   # 0x2d7e
L2d80:  C_CHWIDTH        R14, 1   # 0x2d80
        ST_LOCAL         R5, 192   # 0x2d82
        ST_LOCAL         R0, 184   # 0x2d86
        CVT_SEXT         R0, R14, R0, R0   # 0x2d8a
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2d8e
        ST_LOCAL         R2, 196   # 0x2d92
        BRA_PRED         0, L33a0   # 0x2d96
        CHWIDTH_MULTI    18432, 0   # 0x2d9a
        MOVI             R0, 1   # 0x2d9e
        ST_LOCAL         R0, 172   # 0x2da2
        MOVI             R12, 65535   # 0x2da6
        MOVI             R0, 128   # 0x2daa
        C_MOV            R14, R0   # 0x2dae
        ST_LOCAL         R14, 112   # 0x2db0
        MOVI             R0, 7   # 0x2db4
        C_MOV            R14, R0   # 0x2db8
        ST_LOCAL         R14, 132   # 0x2dba
        MOVI             R0, 15   # 0x2dbe
        C_MOV            R14, R0   # 0x2dc2
        ST_LOCAL         R14, 136   # 0x2dc4
        MOVI             R0, 127   # 0x2dc8
        C_MOV            R14, R0   # 0x2dcc
        ST_LOCAL         R14, 116   # 0x2dce
        MOVI             R0, 65280   # 0x2dd2
        C_MOV            R14, R0   # 0x2dd6
        ST_LOCAL         R14, 140   # 0x2dd8
L2ddc:  MOVI             R5, 0   # 0x2ddc
        MOVI             R10, 0   # 0x2de0
        MOVI             R11, 0   # 0x2de4
        MOVI             R0, 0   # 0x2de8
        ST_LOCAL         R0, 168   # 0x2dec
        ST_LOCAL         R0, 164   # 0x2df0
L2df4:  LD_LOCAL         R4, 172   # 0x2df4
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2df8
        BRA_PRED         0, L2e36   # 0x2dfc
        MOVI             R2, 0   # 0x2e00
        C_MOV            R0, R6   # 0x2e04
        C_MOV            R1, R7   # 0x2e06
L2e08:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x2e08
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x2e0c
        AND              R0, R3, R12, R0   # 0x2e10
        C_OR             R0, R1   # 0x2e14
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2e16
        BRA_PRED         4, L2e40   # 0x2e1a
        SHRI             R0, R1, 16   # 0x2e1e
        SHLI             R3, R3, 16   # 0x2e22
        C_OR             R0, R3   # 0x2e26
        C_AND            R1, R12   # 0x2e28
        C_ADDI           R2, 1   # 0x2e2a
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2e2c
        BRA_PRED         4, L2e08   # 0x2e30
        C_BRA            L2e4c   # 0x2e34
L2e36:  MOVI             R4, 0   # 0x2e36
        C_MOV            R0, R6   # 0x2e3a
        C_MOV            R1, R7   # 0x2e3c
        C_BRA            L2e4c   # 0x2e3e
L2e40:  MOVI             R0, 0   # 0x2e40
        ADDI             R4, R2, 1   # 0x2e44
        MOVI             R1, 0   # 0x2e48
L2e4c:  ST_LOCAL         R5, 180   # 0x2e4c
        ADDI             R2, R5, 1   # 0x2e50
        ST_LOCAL         R2, 176   # 0x2e54
        C_MOV            R9, R6   # 0x2e58
        C_MOV            R13, R7   # 0x2e5a
        C_MOV            R6, R0   # 0x2e5c
        C_MOV            R7, R1   # 0x2e5e
        LD_LOCAL         R0, 172   # 0x2e60
        ST_LOCAL         R0, 104   # 0x2e64
L2e68:  MOVI             R0, 0   # 0x2e68
        SETP_LT_NP       P0, R0, R0, R4   # 0x2e6c
        BRA_PRED         0, L2ea6   # 0x2e70
        SHLI             R0, R6, 16   # 0x2e74
        AND              R1, R0, R7, R0   # 0x2e78
        ADD              R2, R0, R7, R0   # 0x2e7c
        C_OR             R0, R7   # 0x2e80
        C_ANDN           R0, R2   # 0x2e82
        C_OR             R0, R1   # 0x2e84
        SHRI             R0, R0, 31   # 0x2e86
        SHRI             R1, R6, 16   # 0x2e8a
        C_ADD            R0, R1   # 0x2e8e
        C_OR             R0, R2   # 0x2e90
        LD_LOCAL         R1, 104   # 0x2e92
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2e96
        BRA_PRED         0, L3360   # 0x2e9a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e9e
        BRA_PRED         0, L3360   # 0x2ea2
L2ea6:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2ea6
        BRA_PRED         4, L2fe6   # 0x2eaa
        LD_LOCAL         R0, 104   # 0x2eae
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2eb2
        BRA_PRED         0, L301c   # 0x2eb6
        SHLI             R0, R6, 16   # 0x2eba
        AND              R1, R0, R7, R0   # 0x2ebe
        ADD              R2, R0, R7, R0   # 0x2ec2
        C_OR             R0, R7   # 0x2ec6
        C_ANDN           R0, R2   # 0x2ec8
        C_OR             R0, R1   # 0x2eca
        SHRI             R0, R0, 31   # 0x2ecc
        SHRI             R1, R6, 16   # 0x2ed0
        C_ADD            R0, R1   # 0x2ed4
        C_OR             R0, R2   # 0x2ed6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ed8
        BRA_PRED         4, L301c   # 0x2edc
        LD_GLOBAL_IDX    R3, R6, R7, 0, 8   # 0x2ee0
        ST_LOCAL         R7, 120   # 0x2ee4
        LD_GLOBAL_IDX    R5, R6, R7, 0, 12   # 0x2ee8
        LD_GLOBAL_IDX    R0, R9, R13, 0, 8   # 0x2eec
        LD_GLOBAL_IDX    R1, R9, R13, 0, 12   # 0x2ef0
        SHLI             R1, R1, 16   # 0x2ef4
        SHRI             R2, R0, 16   # 0x2ef8
        C_OR             R1, R2   # 0x2efc
        AND              R2, R0, R12, R0   # 0x2efe
        CHWIDTH_MULTI    4097, 1   # 0x2f02
        SZ_GLOBAL_LD_U16 R12, R1, R2, 0, 0   # 0x2f06
        LD_LOCAL         R7, 112   # 0x2f0a
        AND              R0, R12, R7, R0   # 0x2f0e
        C_CHWIDTH        R0, 0   # 0x2f12
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2f14
        ST_LOCAL         R4, 100   # 0x2f18
        BRA_PRED         4, L3042   # 0x2f1c
        C_CHWIDTH        R0, 1   # 0x2f20
        ST_LOCAL         R2, 156   # 0x2f22
        ST_LOCAL         R1, 152   # 0x2f26
        ST_LOCAL         R5, 148   # 0x2f2a
        ST_LOCAL         R3, 144   # 0x2f2e
        LD_LOCAL         R14, 132   # 0x2f32
        AND              R0, R12, R14, R0   # 0x2f36
        CHWIDTH_MULTI    4097, 0   # 0x2f3a
        SHRI             R1, R12, 3   # 0x2f3e
        C_CHWIDTH        R1, 1   # 0x2f42
        LD_LOCAL         R14, 136   # 0x2f44
        AND              R1, R1, R14, R0   # 0x2f48
        C_CHWIDTH        R1, 0   # 0x2f4c
        MULI             R1, R1, 17   # 0x2f4e
        C_MOV            R3, R1   # 0x2f52
        C_CHWIDTH        R3, 1   # 0x2f54
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2f56
        BRA_PRED         0, L304e   # 0x2f5a
        C_CHWIDTH        R8, 0   # 0x2f5e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2f60
        C_MOV            R4, R12   # 0x2f64
        BRA_PRED         0, L3096   # 0x2f66
        C_CHWIDTH        R3, 0   # 0x2f6a
        ST_LOCAL         R13, 160   # 0x2f6c
        ST_LOCAL         R6, 128   # 0x2f70
        MOVI             R1, 34   # 0x2f74
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2f78
        SEL              R6, 0, R3, R1, R0   # 0x2f7c
        LD_LOCAL         R13, 108   # 0x2f80
        LD_LOCAL         R8, 124   # 0x2f84
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2f88
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2f8c
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2f90
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x2f94
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2f98
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2f9c
        ST_GLOBAL        R3, R15, 32   # 0x2fa0
        SHLI             R2, R2, 16   # 0x2fa4
        SHRI             R3, R0, 16   # 0x2fa8
        C_OR             R2, R3   # 0x2fac
        MOVI             R3, 65535   # 0x2fae
        C_AND            R3, R0   # 0x2fb2
        CALL             R14, 127248   # 0x2fb4
        C_CHWIDTH        R0, 1   # 0x2fb8
        MOVI             R15, 2   # 0x2fba
        LD_GLOBAL        R15, R15, 24   # 0x2fbe
        SRD              R3, 3   # 0x2fc2
        C_ADD            R15, R3   # 0x2fc4
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x2fc6
        C_CHWIDTH        R0, 0   # 0x2fca
        C_MOV            R4, R1   # 0x2fcc
        C_CHWIDTH        R4, 1   # 0x2fce
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2fd0
        BRA_PRED         0, L2fdc   # 0x2fd4
        SZ_GLOBAL_ST_16  R4, R13, R8, 0, 102   # 0x2fd8
L2fdc:  LD_LOCAL         R6, 128   # 0x2fdc
        LD_LOCAL         R13, 160   # 0x2fe0
        C_BRA            L3096   # 0x2fe4
L2fe6:  LD_GLOBAL_IDX    R1, R6, R7, 0, 0   # 0x2fe6
        LD_GLOBAL_IDX    R0, R6, R7, 0, 4   # 0x2fea
        SHLI             R0, R0, 16   # 0x2fee
        SHRI             R2, R1, 16   # 0x2ff2
        C_OR             R0, R2   # 0x2ff6
        AND              R2, R1, R12, R0   # 0x2ff8
        MOVI             R1, 0   # 0x2ffc
        ST_LOCAL         R1, 100   # 0x3000
        LD_LOCAL         R1, 104   # 0x3004
        ADDI             R1, R1, -1   # 0x3008
        ST_LOCAL         R1, 104   # 0x300c
        C_MOV            R1, R9   # 0x3010
        C_MOV            R3, R13   # 0x3012
        C_MOV            R4, R6   # 0x3014
        C_MOV            R5, R7   # 0x3016
        BRA              L32f4   # 0x3018
L301c:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x301c
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x3020
        SHLI             R1, R1, 16   # 0x3024
        SHRI             R2, R0, 16   # 0x3028
        C_OR             R1, R2   # 0x302c
        AND              R3, R0, R12, R0   # 0x302e
        ADDI             R4, R4, -1   # 0x3032
        ST_LOCAL         R4, 100   # 0x3036
        C_MOV            R0, R6   # 0x303a
        C_MOV            R2, R7   # 0x303c
        BRA              L32f0   # 0x303e
L3042:  C_CHWIDTH        R2, 1   # 0x3042
        LD_LOCAL         R14, 116   # 0x3044
        AND              R2, R12, R14, R0   # 0x3048
        C_BRA            L30f4   # 0x304c
L304e:  CHWIDTH_MULTI    264, 0   # 0x304e
        ST_LOCAL         R6, 128   # 0x3052
        LD_LOCAL         R1, 108   # 0x3056
        LD_LOCAL         R8, 124   # 0x305a
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x305e
        ADDI             R2, R8, 64   # 0x3062
        CALL             R14, 128640   # 0x3066
        C_CHWIDTH        R0, 1   # 0x306a
        MOVI             R15, 2   # 0x306c
        LD_GLOBAL        R15, R15, 24   # 0x3070
        SRD              R3, 3   # 0x3074
        C_ADD            R15, R3   # 0x3076
        LD_LOCAL         R3, 108   # 0x3078
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x307c
        C_CHWIDTH        R0, 0   # 0x3080
        C_MOV            R4, R1   # 0x3082
        C_CHWIDTH        R4, 1   # 0x3084
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3086
        BRA_PRED         0, L3092   # 0x308a
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x308e
L3092:  LD_LOCAL         R6, 128   # 0x3092
L3096:  CHWIDTH_MULTI    24, 0   # 0x3096
        LD_LOCAL         R5, 124   # 0x309a
        LD_LOCAL         R8, 108   # 0x309e
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x30a2
        C_MOV            R1, R4   # 0x30a6
        CALL             R14, 129896   # 0x30a8
        C_CHWIDTH        R2, 1   # 0x30ac
        MOVI             R15, 2   # 0x30ae
        LD_GLOBAL        R15, R15, 24   # 0x30b2
        SRD              R3, 3   # 0x30b6
        C_ADD            R15, R3   # 0x30b8
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x30ba
        LD_LOCAL         R14, 116   # 0x30be
        AND              R2, R4, R14, R0   # 0x30c2
        LD_LOCAL         R14, 140   # 0x30c6
        C_CHWIDTH        R14, 1   # 0x30ca
        AND              R14, R12, R14, R0   # 0x30cc
        OR               R14, R14, R2, R0   # 0x30d0
        LD_LOCAL         R7, 112   # 0x30d4
        OR               R14, R14, R7, R0   # 0x30d8
        LD_LOCAL         R0, 152   # 0x30dc
        LD_LOCAL         R1, 156   # 0x30e0
        SZ_GLOBAL_ST_16  R14, R0, R1, 0, 0   # 0x30e4
        LD_LOCAL         R4, 100   # 0x30e8
        LD_LOCAL         R3, 144   # 0x30ec
        LD_LOCAL         R5, 148   # 0x30f0
L30f4:  C_CHWIDTH        R12, 1   # 0x30f4
        SHLI             R0, R5, 16   # 0x30f6
        SHRI             R1, R3, 16   # 0x30fa
        C_OR             R1, R0   # 0x30fe
        MOVI             R0, 65535   # 0x3100
        C_AND            R3, R0   # 0x3104
        C_CHWIDTH        R0, 1   # 0x3106
        SZ_GLOBAL_LD_U16 R12, R1, R3, 0, 0   # 0x3108
        AND              R0, R12, R7, R0   # 0x310c
        C_CHWIDTH        R0, 0   # 0x3110
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3112
        BRA_PRED         4, L31e0   # 0x3116
        C_CHWIDTH        R0, 1   # 0x311a
        CHWIDTH_MULTI    16388, 0   # 0x311c
        ST_LOCAL         R3, 152   # 0x3120
        ST_LOCAL         R1, 148   # 0x3124
        ST_LOCAL         R2, 144   # 0x3128
        LD_LOCAL         R14, 132   # 0x312c
        AND              R0, R12, R14, R0   # 0x3130
        CHWIDTH_MULTI    4097, 0   # 0x3134
        SHRI             R1, R12, 3   # 0x3138
        C_CHWIDTH        R1, 1   # 0x313c
        LD_LOCAL         R14, 136   # 0x313e
        AND              R1, R1, R14, R0   # 0x3142
        C_CHWIDTH        R1, 0   # 0x3146
        MULI             R1, R1, 17   # 0x3148
        C_MOV            R3, R1   # 0x314c
        C_CHWIDTH        R3, 1   # 0x314e
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x3150
        BRA_PRED         0, L31ee   # 0x3154
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3158
        C_MOV            R4, R12   # 0x315c
        BRA_PRED         0, L3236   # 0x315e
        CHWIDTH_MULTI    264, 0   # 0x3162
        ST_LOCAL         R9, 156   # 0x3166
        ST_LOCAL         R6, 128   # 0x316a
        MOVI             R1, 34   # 0x316e
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3172
        SEL              R6, 0, R3, R1, R0   # 0x3176
        LD_LOCAL         R9, 108   # 0x317a
        LD_LOCAL         R8, 124   # 0x317e
        SZ_GLOBAL_LD_U16 R5, R9, R8, 0, 2   # 0x3182
        SZ_GLOBAL_LD_U16 R4, R9, R8, 0, 0   # 0x3186
        LD_GLOBAL_IDX    R1, R9, R8, 0, 40   # 0x318a
        LD_GLOBAL_IDX    R0, R9, R8, 0, 32   # 0x318e
        LD_GLOBAL_IDX    R2, R9, R8, 0, 36   # 0x3192
        SZ_GLOBAL_LD_U16 R3, R9, R8, 0, 96   # 0x3196
        ST_GLOBAL        R3, R15, 32   # 0x319a
        SHLI             R2, R2, 16   # 0x319e
        SHRI             R3, R0, 16   # 0x31a2
        C_OR             R2, R3   # 0x31a6
        MOVI             R3, 65535   # 0x31a8
        C_AND            R3, R0   # 0x31ac
        CALL             R14, 126995   # 0x31ae
        C_CHWIDTH        R0, 1   # 0x31b2
        MOVI             R15, 2   # 0x31b4
        LD_GLOBAL        R15, R15, 24   # 0x31b8
        SRD              R3, 3   # 0x31bc
        C_ADD            R15, R3   # 0x31be
        SZ_GLOBAL_LD_U16 R0, R9, R8, 0, 102   # 0x31c0
        C_CHWIDTH        R0, 0   # 0x31c4
        C_MOV            R4, R1   # 0x31c6
        C_CHWIDTH        R4, 1   # 0x31c8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x31ca
        BRA_PRED         0, L31d6   # 0x31ce
        SZ_GLOBAL_ST_16  R4, R9, R8, 0, 102   # 0x31d2
L31d6:  LD_LOCAL         R6, 128   # 0x31d6
        LD_LOCAL         R9, 156   # 0x31da
        C_BRA            L3236   # 0x31de
L31e0:  C_CHWIDTH        R0, 1   # 0x31e0
        C_CHWIDTH        R14, 0   # 0x31e2
        LD_LOCAL         R14, 116   # 0x31e4
        AND              R0, R12, R14, R0   # 0x31e8
        C_BRA            L3290   # 0x31ec
L31ee:  CHWIDTH_MULTI    264, 0   # 0x31ee
        ST_LOCAL         R6, 128   # 0x31f2
        LD_LOCAL         R1, 108   # 0x31f6
        LD_LOCAL         R8, 124   # 0x31fa
        SZ_GLOBAL_LD_U16 R4, R1, R8, 0, 96   # 0x31fe
        ADDI             R2, R8, 64   # 0x3202
        CALL             R14, 128432   # 0x3206
        C_CHWIDTH        R0, 1   # 0x320a
        MOVI             R15, 2   # 0x320c
        LD_GLOBAL        R15, R15, 24   # 0x3210
        SRD              R3, 3   # 0x3214
        C_ADD            R15, R3   # 0x3216
        LD_LOCAL         R3, 108   # 0x3218
        SZ_GLOBAL_LD_U16 R0, R3, R8, 0, 100   # 0x321c
        C_CHWIDTH        R0, 0   # 0x3220
        C_MOV            R4, R1   # 0x3222
        C_CHWIDTH        R4, 1   # 0x3224
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3226
        BRA_PRED         0, L3232   # 0x322a
        SZ_GLOBAL_ST_16  R4, R3, R8, 0, 100   # 0x322e
L3232:  LD_LOCAL         R6, 128   # 0x3232
L3236:  CHWIDTH_MULTI    280, 0   # 0x3236
        LD_LOCAL         R5, 124   # 0x323a
        LD_LOCAL         R8, 108   # 0x323e
        SZ_GLOBAL_LD_U16 R2, R8, R5, 0, 96   # 0x3242
        C_MOV            R1, R4   # 0x3246
        CALL             R14, 129688   # 0x3248
        C_CHWIDTH        R0, 1   # 0x324c
        MOVI             R15, 2   # 0x324e
        LD_GLOBAL        R15, R15, 24   # 0x3252
        SRD              R3, 3   # 0x3256
        C_ADD            R15, R3   # 0x3258
        SZ_GLOBAL_ST_16  R1, R8, R5, 0, 96   # 0x325a
        LD_LOCAL         R14, 116   # 0x325e
        AND              R0, R4, R14, R0   # 0x3262
        LD_LOCAL         R14, 140   # 0x3266
        C_CHWIDTH        R14, 1   # 0x326a
        AND              R14, R12, R14, R0   # 0x326c
        OR               R14, R14, R0, R0   # 0x3270
        LD_LOCAL         R7, 112   # 0x3274
        OR               R14, R14, R7, R0   # 0x3278
        LD_LOCAL         R1, 148   # 0x327c
        LD_LOCAL         R2, 152   # 0x3280
        SZ_GLOBAL_ST_16  R14, R1, R2, 0, 0   # 0x3284
        LD_LOCAL         R4, 100   # 0x3288
        LD_LOCAL         R2, 144   # 0x328c
L3290:  CHWIDTH_MULTI    4101, 0   # 0x3290
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x3294
        LD_LOCAL         R5, 120   # 0x3298
        MOVI             R12, 65535   # 0x329c
        BRA_PRED         4, L32ce   # 0x32a0
        LD_GLOBAL_IDX    R1, R6, R5, 0, 0   # 0x32a4
        LD_GLOBAL_IDX    R0, R6, R5, 0, 4   # 0x32a8
        SHLI             R0, R0, 16   # 0x32ac
        SHRI             R2, R1, 16   # 0x32b0
        C_OR             R0, R2   # 0x32b4
        AND              R2, R1, R12, R0   # 0x32b6
        LD_LOCAL         R1, 104   # 0x32ba
        ADDI             R1, R1, -1   # 0x32be
        ST_LOCAL         R1, 104   # 0x32c2
        C_MOV            R1, R9   # 0x32c6
        C_MOV            R3, R13   # 0x32c8
        C_MOV            R4, R6   # 0x32ca
        C_BRA            L32f4   # 0x32cc
L32ce:  LD_GLOBAL_IDX    R0, R9, R13, 0, 0   # 0x32ce
        LD_GLOBAL_IDX    R1, R9, R13, 0, 4   # 0x32d2
        SHLI             R1, R1, 16   # 0x32d6
        SHRI             R2, R0, 16   # 0x32da
        C_OR             R1, R2   # 0x32de
        AND              R3, R0, R12, R0   # 0x32e0
        ADDI             R4, R4, -1   # 0x32e4
        ST_LOCAL         R4, 100   # 0x32e8
        C_MOV            R0, R6   # 0x32ec
        C_MOV            R2, R5   # 0x32ee
L32f0:  C_MOV            R4, R9   # 0x32f0
        C_MOV            R5, R13   # 0x32f2
L32f4:  C_CHWIDTH        R14, 0   # 0x32f4
        SHLI             R6, R10, 16   # 0x32f6
        AND              R7, R6, R11, R0   # 0x32fa
        ADD              R14, R6, R11, R0   # 0x32fe
        C_OR             R6, R11   # 0x3302
        C_ANDN           R6, R14   # 0x3304
        C_OR             R6, R7   # 0x3306
        SHRI             R6, R6, 31   # 0x3308
        SHRI             R7, R10, 16   # 0x330c
        C_ADD            R6, R7   # 0x3310
        C_OR             R6, R14   # 0x3312
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3314
        BRA_PRED         4, L3326   # 0x3318
        ST_LOCAL         R4, 168   # 0x331c
        ST_LOCAL         R5, 164   # 0x3320
        C_BRA            L334c   # 0x3324
L3326:  SHLI             R6, R4, 16   # 0x3326
        ADD              R7, R6, R5, R0   # 0x332a
        ST_GLOBAL_IDX    R7, R10, R11, 0, 0   # 0x332e
        OR               R14, R6, R5, R0   # 0x3332
        ANDN             R7, R14, R7, R0   # 0x3336
        C_AND            R6, R5   # 0x333a
        C_OR             R6, R7   # 0x333c
        SHRI             R6, R6, 31   # 0x333e
        SHRI             R7, R4, 16   # 0x3342
        C_ADD            R6, R7   # 0x3346
        ST_GLOBAL_IDX    R6, R10, R11, 0, 4   # 0x3348
L334c:  C_MOV            R9, R1   # 0x334c
        C_MOV            R13, R3   # 0x334e
        C_MOV            R6, R0   # 0x3350
        C_MOV            R7, R2   # 0x3352
        C_MOV            R10, R4   # 0x3354
        C_MOV            R11, R5   # 0x3356
        LD_LOCAL         R4, 100   # 0x3358
        BRA              L2e68   # 0x335c
L3360:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x3360
        LD_LOCAL         R5, 176   # 0x3364
        BRA_PRED         4, L2df4   # 0x3368
        C_CHWIDTH        R8, 0   # 0x336c
        MOVI             R0, 0   # 0x336e
        ST_GLOBAL_IDX    R0, R10, R11, 0, 4   # 0x3372
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x3376
        LD_LOCAL         R0, 172   # 0x337a
        C_SHLI           R0, 1   # 0x337e
        ST_LOCAL         R0, 172   # 0x3380
        LD_LOCAL         R0, 180   # 0x3384
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3388
        LD_LOCAL         R8, 168   # 0x338c
        C_MOV            R6, R8   # 0x3390
        LD_LOCAL         R9, 164   # 0x3392
        C_MOV            R7, R9   # 0x3396
        BRA_PRED         4, L33a6   # 0x3398
        BRA              L2ddc   # 0x339c
L33a0:  C_CHWIDTH        R8, 0   # 0x33a0
        C_MOV            R8, R6   # 0x33a2
        C_MOV            R9, R7   # 0x33a4
L33a6:  CHWIDTH_MULTI    18432, 0   # 0x33a6
        LD_GLOBAL_IDX    R1, R8, R9, 0, 0   # 0x33aa
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x33ae
        SHLI             R0, R0, 16   # 0x33b2
        SHRI             R2, R1, 16   # 0x33b6
        OR               R3, R0, R2, R0   # 0x33ba
        MOVI             R0, 65535   # 0x33be
        AND              R4, R1, R0, R0   # 0x33c2
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x33c6
        SHLI             R1, R1, 16   # 0x33ca
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x33ce
        SHRI             R5, R2, 16   # 0x33d2
        C_OR             R5, R1   # 0x33d6
        AND              R6, R2, R0, R0   # 0x33d8
        LD_GLOBAL_IDX    R7, R5, R6, 0, 8   # 0x33dc
        SZ_GLOBAL_LD_U16 R1, R5, R6, 0, 12   # 0x33e0
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x33e4
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x33e8
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x33ec
        ST_GLOBAL_IDX    R7, R3, R4, 0, 8   # 0x33f0
        AND              R7, R2, R0, R0   # 0x33f4
        ST_GLOBAL_IDX    R7, R5, R6, 0, 12   # 0x33f8
        ST_GLOBAL_IDX    R1, R5, R6, 0, 8   # 0x33fc
        LD_GLOBAL_IDX    R7, R5, R6, 0, 0   # 0x3400
        SZ_GLOBAL_LD_U16 R14, R5, R6, 0, 4   # 0x3404
        ST_GLOBAL_IDX    R14, R3, R4, 0, 4   # 0x3408
        ST_GLOBAL_IDX    R7, R3, R4, 0, 0   # 0x340c
        LD_LOCAL         R10, 192   # 0x3410
        C_MOV            R4, R10   # 0x3414
        C_CHWIDTH        R4, 1   # 0x3416
        C_MOV            R7, R10   # 0x3418
        C_CHWIDTH        R7, 1   # 0x341a
        C_MOV            R11, R10   # 0x341c
        C_CHWIDTH        R11, 1   # 0x341e
        CVT_SEXT         R3, R4, R0, R0   # 0x3420
        CHWIDTH_MULTI    144, 0   # 0x3424
        MOVI48           R4, 4294967295   # 0x3428
        SETP_LT_NP       P0, R0, R4, R3   # 0x342e
        MOVI             R3, 0   # 0x3432
        ST_GLOBAL_IDX    R3, R5, R6, 0, 4   # 0x3436
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x343a
        C_MOV            R13, R8   # 0x343e
        ST_LOCAL         R9, 164   # 0x3440
        BRA_PRED         4, L3492   # 0x3444
L3448:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x3448
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x344c
        SHLI             R4, R4, 16   # 0x3450
        SHRI             R7, R3, 16   # 0x3454
        C_OR             R4, R7   # 0x3458
        C_CHWIDTH        R7, 1   # 0x345a
        C_AND            R3, R0   # 0x345c
        SZ_GLOBAL_LD_U16 R7, R4, R3, 0, 2   # 0x345e
        C_CHWIDTH        R7, 0   # 0x3462
        SETP_EQ_NP       P0, R0, R7, R10   # 0x3464
        BRA_PRED         0, L34e6   # 0x3468
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x346c
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x3470
        SHRI             R7, R4, 16   # 0x3474
        SHLI             R14, R3, 16   # 0x3478
        OR               R8, R14, R7, R0   # 0x347c
        C_AND            R3, R0   # 0x3480
        C_OR             R3, R4   # 0x3482
        AND              R9, R4, R0, R0   # 0x3484
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3488
        BRA_PRED         4, L3448   # 0x348c
        C_BRA            L34de   # 0x3490
L3492:  LD_LOCAL         R10, 196   # 0x3492
L3496:  LD_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x3496
        LD_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x349a
        SHLI             R4, R4, 16   # 0x349e
        SHRI             R7, R3, 16   # 0x34a2
        C_OR             R4, R7   # 0x34a6
        C_CHWIDTH        R7, 1   # 0x34a8
        C_AND            R3, R0   # 0x34aa
        SZ_GLOBAL_LD_U8  R7, R4, R3, 0, 0   # 0x34ac
        C_CHWIDTH        R7, 0   # 0x34b0
        SETP_EQ_NP       P0, R0, R7, R10   # 0x34b2
        BRA_PRED         0, L34e6   # 0x34b6
        LD_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x34ba
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x34be
        SHRI             R7, R4, 16   # 0x34c2
        SHLI             R14, R3, 16   # 0x34c6
        OR               R8, R14, R7, R0   # 0x34ca
        C_AND            R3, R0   # 0x34ce
        C_OR             R3, R4   # 0x34d0
        AND              R9, R4, R0, R0   # 0x34d2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x34d6
        BRA_PRED         0, L3496   # 0x34da
L34de:  MOVI             R8, 0   # 0x34de
        MOVI             R9, 0   # 0x34e2
L34e6:  SHLI             R2, R2, 16   # 0x34e6
        SHRI             R3, R1, 16   # 0x34ea
        SHLI             R4, R8, 16   # 0x34ee
        AND              R7, R4, R9, R0   # 0x34f2
        ADD              R14, R4, R9, R0   # 0x34f6
        C_OR             R4, R9   # 0x34fa
        C_ANDN           R4, R14   # 0x34fc
        C_OR             R4, R7   # 0x34fe
        SHRI             R4, R4, 31   # 0x3500
        SHRI             R7, R8, 16   # 0x3504
        C_ADD            R4, R7   # 0x3508
        C_OR             R4, R14   # 0x350a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x350c
        BRA_PRED         0, L3536   # 0x3510
        C_MOV            R7, R13   # 0x3514
        LD_LOCAL         R14, 164   # 0x3516
        LD_GLOBAL_IDX    R4, R7, R14, 0, 0   # 0x351a
        LD_GLOBAL_IDX    R7, R7, R14, 0, 4   # 0x351e
        SHLI             R7, R7, 16   # 0x3522
        SHRI             R14, R4, 16   # 0x3526
        OR               R8, R7, R14, R0   # 0x352a
        MOVI             R7, 65535   # 0x352e
        AND              R9, R4, R7, R0   # 0x3532
L3536:  C_CHWIDTH        R11, 0   # 0x3536
        OR               R10, R2, R3, R0   # 0x3538
        AND              R11, R1, R0, R0   # 0x353c
        SHLI             R0, R8, 16   # 0x3540
        AND              R1, R0, R9, R0   # 0x3544
        ADD              R2, R0, R9, R0   # 0x3548
        C_OR             R0, R9   # 0x354c
        C_ANDN           R0, R2   # 0x354e
        C_OR             R0, R1   # 0x3550
        SHRI             R0, R0, 31   # 0x3552
        SHRI             R1, R8, 16   # 0x3556
        C_ADD            R0, R1   # 0x355a
        C_OR             R0, R2   # 0x355c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x355e
        BRA_PRED         0, L35ce   # 0x3562
        C_CHWIDTH        R4, 1   # 0x3566
        C_MOV            R1, R13   # 0x3568
        LD_LOCAL         R2, 164   # 0x356a
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x356e
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x3572
        SHLI             R1, R1, 16   # 0x3576
        SHRI             R2, R0, 16   # 0x357a
        C_OR             R1, R2   # 0x357e
        MOVI             R12, 65535   # 0x3580
        C_AND            R0, R12   # 0x3584
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x3586
        LD_LOCAL         R2, 184   # 0x358a
L358e:  CHWIDTH_MULTI    20, 0   # 0x358e
        C_MOV            R1, R4   # 0x3592
        CALL             R14, 127668   # 0x3594
        MOVI             R15, 2   # 0x3598
        LD_GLOBAL        R15, R15, 24   # 0x359c
        SRD              R3, 3   # 0x35a0
        C_ADD            R15, R3   # 0x35a2
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x35a4
        LD_GLOBAL_IDX    R2, R8, R9, 0, 0   # 0x35a8
        SHRI             R3, R2, 16   # 0x35ac
        SHLI             R7, R0, 16   # 0x35b0
        OR               R8, R7, R3, R0   # 0x35b4
        C_AND            R0, R12   # 0x35b8
        C_OR             R0, R2   # 0x35ba
        AND              R9, R2, R12, R0   # 0x35bc
        C_MOV            R2, R1   # 0x35c0
        C_CHWIDTH        R2, 1   # 0x35c2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x35c4
        BRA_PRED         0, L358e   # 0x35c8
        C_BRA            L35d2   # 0x35cc
L35ce:  LD_LOCAL         R2, 184   # 0x35ce
L35d2:  C_CHWIDTH        R2, 0   # 0x35d2
        ST_LOCAL         R2, 184   # 0x35d4
        LD_LOCAL         R7, 164   # 0x35d8
        LD_GLOBAL_IDX    R1, R13, R7, 0, 0   # 0x35dc
        LD_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x35e0
        SHLI             R0, R0, 16   # 0x35e4
        SHRI             R2, R1, 16   # 0x35e8
        C_OR             R2, R0   # 0x35ec
        MOVI             R0, 65535   # 0x35ee
        C_AND            R1, R0   # 0x35f2
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x35f4
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x35f8
        ST_GLOBAL_IDX    R4, R5, R6, 0, 12   # 0x35fc
        ST_GLOBAL_IDX    R3, R5, R6, 0, 8   # 0x3600
        SHRI             R3, R10, 16   # 0x3604
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x3608
        SHLI             R3, R10, 16   # 0x360c
        C_OR             R3, R11   # 0x3610
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x3612
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x3616
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x361a
        ST_GLOBAL_IDX    R4, R5, R6, 0, 4   # 0x361e
        ST_GLOBAL_IDX    R3, R5, R6, 0, 0   # 0x3622
        SHRI             R3, R5, 16   # 0x3626
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x362a
        SHLI             R3, R5, 16   # 0x362e
        C_OR             R3, R6   # 0x3632
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x3634
        C_MOV            R1, R13   # 0x3638
        C_MOV            R13, R7   # 0x363a
        MOVI             R9, 1   # 0x363c
L3640:  MOVI             R5, 0   # 0x3640
        MOVI             R2, 0   # 0x3644
        MOVI             R4, 0   # 0x3648
        MOVI             R3, 0   # 0x364c
        ST_LOCAL         R3, 100   # 0x3650
        ST_LOCAL         R3, 104   # 0x3654
        ST_LOCAL         R9, 116   # 0x3658
L365c:  ST_LOCAL         R5, 108   # 0x365c
        SETP_LT_NPI      P0, R0, R9, 1   # 0x3660
        BRA_PRED         0, L36a0   # 0x3664
        MOVI             R5, 0   # 0x3668
        C_MOV            R6, R1   # 0x366c
        C_MOV            R7, R13   # 0x366e
L3670:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x3670
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x3674
        AND              R6, R14, R0, R0   # 0x3678
        C_OR             R6, R7   # 0x367c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x367e
        BRA_PRED         4, L36aa   # 0x3682
        SHRI             R6, R7, 16   # 0x3686
        SHLI             R14, R14, 16   # 0x368a
        C_OR             R6, R14   # 0x368e
        C_AND            R7, R0   # 0x3690
        C_ADDI           R5, 1   # 0x3692
        SETP_EQ_NP       P0, R0, R9, R5   # 0x3694
        BRA_PRED         4, L3670   # 0x3698
        C_MOV            R8, R9   # 0x369c
        C_BRA            L36b6   # 0x369e
L36a0:  MOVI             R8, 0   # 0x36a0
        C_MOV            R6, R1   # 0x36a4
        C_MOV            R7, R13   # 0x36a6
        C_BRA            L36b6   # 0x36a8
L36aa:  MOVI             R6, 0   # 0x36aa
        ADDI             R8, R5, 1   # 0x36ae
        MOVI             R7, 0   # 0x36b2
L36b6:  LD_LOCAL         R5, 108   # 0x36b6
        C_ADDI           R5, 1   # 0x36ba
        ST_LOCAL         R5, 112   # 0x36bc
        C_MOV            R5, R1   # 0x36c0
        C_MOV            R14, R13   # 0x36c2
        C_MOV            R1, R6   # 0x36c4
        C_MOV            R13, R7   # 0x36c6
L36c8:  SETP_LT_NP       P0, R0, R3, R8   # 0x36c8
        BRA_PRED         0, L36fe   # 0x36cc
        SHLI             R6, R1, 16   # 0x36d0
        AND              R7, R6, R13, R0   # 0x36d4
        ADD              R10, R6, R13, R0   # 0x36d8
        C_OR             R6, R13   # 0x36dc
        C_ANDN           R6, R10   # 0x36de
        C_OR             R6, R7   # 0x36e0
        SHRI             R6, R6, 31   # 0x36e2
        SHRI             R7, R1, 16   # 0x36e6
        C_ADD            R6, R7   # 0x36ea
        C_OR             R6, R10   # 0x36ec
        SETP_LT_NPI      P0, R0, R9, 1   # 0x36ee
        BRA_PRED         0, L3890   # 0x36f2
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x36f6
        BRA_PRED         0, L3890   # 0x36fa
L36fe:  SETP_NE_NPI      P0, R0, R8, 0   # 0x36fe
        BRA_PRED         4, L37b4   # 0x3702
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x3706
        BRA_PRED         0, L37de   # 0x370a
        SHLI             R6, R1, 16   # 0x370e
        AND              R7, R6, R13, R0   # 0x3712
        ADD              R10, R6, R13, R0   # 0x3716
        C_OR             R6, R13   # 0x371a
        C_ANDN           R6, R10   # 0x371c
        C_OR             R6, R7   # 0x371e
        SHRI             R6, R6, 31   # 0x3720
        SHRI             R7, R1, 16   # 0x3724
        C_ADD            R6, R7   # 0x3728
        C_OR             R6, R10   # 0x372a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x372c
        BRA_PRED         4, L37de   # 0x3730
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x3734
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x3738
        SHLI             R7, R7, 16   # 0x373c
        SHRI             R10, R6, 16   # 0x3740
        C_OR             R7, R10   # 0x3744
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x3746
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x374a
        C_AND            R6, R0   # 0x374e
        C_MOV            R3, R13   # 0x3750
        C_CHWIDTH        R13, 1   # 0x3752
        SZ_GLOBAL_LD_U8  R13, R7, R6, 0, 1   # 0x3754
        SZ_GLOBAL_ST_8   R13, R7, R6, 0, 0   # 0x3758
        SHLI             R11, R11, 16   # 0x375c
        SHRI             R12, R10, 16   # 0x3760
        C_OR             R11, R12   # 0x3764
        C_AND            R10, R0   # 0x3766
        SZ_GLOBAL_LD_U8  R13, R11, R10, 0, 1   # 0x3768
        SZ_GLOBAL_ST_8   R13, R11, R10, 0, 0   # 0x376c
        SZ_GLOBAL_LD_U16 R13, R7, R6, 0, 2   # 0x3770
        C_CHWIDTH        R7, 1   # 0x3774
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x3776
        CVT_SEXT         R6, R7, R0, R0   # 0x377a
        C_CHWIDTH        R7, 0   # 0x377e
        CVT_SEXT         R7, R13, R0, R0   # 0x3780
        SETP_LT_NP       P0, R0, R6, R7   # 0x3784
        BRA_PRED         4, L3802   # 0x3788
        C_CHWIDTH        R13, 0   # 0x378c
        LD_GLOBAL_IDX    R6, R1, R3, 0, 0   # 0x378e
        LD_GLOBAL_IDX    R7, R1, R3, 0, 4   # 0x3792
        SHLI             R7, R7, 16   # 0x3796
        SHRI             R10, R6, 16   # 0x379a
        OR               R12, R7, R10, R0   # 0x379e
        AND              R13, R6, R0, R0   # 0x37a2
        ADDI             R9, R9, -1   # 0x37a6
        C_MOV            R11, R5   # 0x37aa
        C_MOV            R10, R14   # 0x37ac
        C_MOV            R6, R1   # 0x37ae
        C_MOV            R7, R3   # 0x37b0
        C_BRA            L3828   # 0x37b2
L37b4:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x37b4
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x37b8
        SHLI             R7, R7, 16   # 0x37bc
        SHRI             R8, R6, 16   # 0x37c0
        OR               R12, R7, R8, R0   # 0x37c4
        C_MOV            R7, R13   # 0x37c8
        AND              R13, R6, R0, R0   # 0x37ca
        MOVI             R8, 0   # 0x37ce
        ADDI             R9, R9, -1   # 0x37d2
        C_MOV            R11, R5   # 0x37d6
        C_MOV            R10, R14   # 0x37d8
        C_MOV            R6, R1   # 0x37da
        C_BRA            L382c   # 0x37dc
L37de:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x37de
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x37e2
        SHLI             R7, R7, 16   # 0x37e6
        SHRI             R10, R6, 16   # 0x37ea
        OR               R11, R7, R10, R0   # 0x37ee
        AND              R10, R6, R0, R0   # 0x37f2
        ADDI             R8, R8, -1   # 0x37f6
        C_MOV            R12, R1   # 0x37fa
        C_MOV            R6, R5   # 0x37fc
        C_MOV            R7, R14   # 0x37fe
        C_BRA            L382c   # 0x3800
L3802:  C_CHWIDTH        R13, 0   # 0x3802
        LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x3804
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x3808
        SHLI             R7, R7, 16   # 0x380c
        SHRI             R10, R6, 16   # 0x3810
        OR               R11, R7, R10, R0   # 0x3814
        AND              R10, R6, R0, R0   # 0x3818
        ADDI             R8, R8, -1   # 0x381c
        C_MOV            R12, R1   # 0x3820
        C_MOV            R13, R3   # 0x3822
        C_MOV            R6, R5   # 0x3824
        C_MOV            R7, R14   # 0x3826
L3828:  MOVI             R3, 0   # 0x3828
L382c:  SHLI             R5, R2, 16   # 0x382c
        AND              R14, R5, R4, R0   # 0x3830
        ADD              R1, R5, R4, R0   # 0x3834
        C_OR             R5, R4   # 0x3838
        C_ANDN           R5, R1   # 0x383a
        C_OR             R5, R14   # 0x383c
        SHRI             R5, R5, 31   # 0x383e
        SHRI             R14, R2, 16   # 0x3842
        C_ADD            R5, R14   # 0x3846
        C_OR             R1, R5   # 0x3848
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x384a
        BRA_PRED         4, L385c   # 0x384e
        ST_LOCAL         R6, 100   # 0x3852
        ST_LOCAL         R7, 104   # 0x3856
        C_BRA            L3882   # 0x385a
L385c:  SHLI             R1, R6, 16   # 0x385c
        ADD              R5, R1, R7, R0   # 0x3860
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x3864
        OR               R14, R1, R7, R0   # 0x3868
        ANDN             R5, R14, R5, R0   # 0x386c
        C_AND            R1, R7   # 0x3870
        C_OR             R1, R5   # 0x3872
        SHRI             R1, R1, 31   # 0x3874
        SHRI             R5, R6, 16   # 0x3878
        C_ADD            R1, R5   # 0x387c
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x387e
L3882:  C_MOV            R5, R11   # 0x3882
        C_MOV            R14, R10   # 0x3884
        C_MOV            R1, R12   # 0x3886
        C_MOV            R2, R6   # 0x3888
        C_MOV            R4, R7   # 0x388a
        BRA              L36c8   # 0x388c
L3890:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x3890
        LD_LOCAL         R9, 116   # 0x3894
        LD_LOCAL         R5, 112   # 0x3898
        BRA_PRED         4, L365c   # 0x389c
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x38a0
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x38a4
        C_SHLI           R9, 1   # 0x38a8
        LD_LOCAL         R1, 108   # 0x38aa
        SETP_NE_NPI      P0, R0, R1, 0   # 0x38ae
        LD_LOCAL         R3, 100   # 0x38b2
        C_MOV            R1, R3   # 0x38b6
        LD_LOCAL         R4, 104   # 0x38b8
        C_MOV            R13, R4   # 0x38bc
        BRA_PRED         0, L3640   # 0x38be
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x38c2
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x38c6
        MOVI             R5, 65535   # 0x38ca
        AND              R2, R1, R5, R0   # 0x38ce
        C_OR             R2, R0   # 0x38d2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x38d4
        BRA_PRED         0, L3948   # 0x38d8
        SHRI             R2, R0, 16   # 0x38dc
        SHLI             R1, R1, 16   # 0x38e0
        OR               R6, R1, R2, R0   # 0x38e4
        AND              R8, R0, R5, R0   # 0x38e8
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x38ec
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x38f0
        C_CHWIDTH        R4, 1   # 0x38f4
        SHLI             R1, R1, 16   # 0x38f6
        SHRI             R2, R0, 16   # 0x38fa
        C_OR             R1, R2   # 0x38fe
        C_AND            R0, R5   # 0x3900
        SZ_GLOBAL_LD_U16 R4, R1, R0, 0, 0   # 0x3902
        LD_LOCAL         R2, 184   # 0x3906
L390a:  CHWIDTH_MULTI    20, 0   # 0x390a
        C_MOV            R1, R4   # 0x390e
        CALL             R14, 127222   # 0x3910
        MOVI             R15, 2   # 0x3914
        LD_GLOBAL        R15, R15, 24   # 0x3918
        SRD              R3, 3   # 0x391c
        C_ADD            R15, R3   # 0x391e
        LD_GLOBAL_IDX    R0, R6, R8, 0, 4   # 0x3920
        LD_GLOBAL_IDX    R2, R6, R8, 0, 0   # 0x3924
        SHRI             R3, R2, 16   # 0x3928
        SHLI             R6, R0, 16   # 0x392c
        C_OR             R6, R3   # 0x3930
        C_AND            R0, R5   # 0x3932
        C_OR             R0, R2   # 0x3934
        AND              R8, R2, R5, R0   # 0x3936
        C_MOV            R2, R1   # 0x393a
        C_CHWIDTH        R2, 1   # 0x393c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x393e
        BRA_PRED         0, L390a   # 0x3942
        C_BRA            L394c   # 0x3946
L3948:  LD_LOCAL         R2, 184   # 0x3948
L394c:  C_CHWIDTH        R2, 0   # 0x394c
        LD_LOCAL         R14, 188   # 0x394e
        C_MOV            R1, R2   # 0x3952
        LD_LOCAL         R13, 220   # 0x3954
        LD_LOCAL         R12, 216   # 0x3958
        LD_LOCAL         R11, 212   # 0x395c
        LD_LOCAL         R10, 208   # 0x3960
        LD_LOCAL         R9, 204   # 0x3964
        LD_LOCAL         R8, 200   # 0x3968
        C_RET            224   # 0x396c
        MOVI             R15, 2   # 0x396e
        LD_GLOBAL        R15, R15, 24   # 0x3972
        SRD              R14, 3   # 0x3976
        C_ADD            R15, R14   # 0x3978
        MOVI             R0, 2   # 0x397a
        LD_GLOBAL        R1, R0, 44   # 0x397e
        ST_LOCAL         R1, 232   # 0x3982
        LD_GLOBAL        R1, R0, 40   # 0x3986
        ST_LOCAL         R1, 228   # 0x398a
        LD_GLOBAL        R1, R0, 48   # 0x398e
        LD_GLOBAL        R8, R0, 32   # 0x3992
        LD_GLOBAL        R0, R0, 36   # 0x3996
        MOVI             R2, 102   # 0x399a
        C_CHWIDTH        R2, 1   # 0x399e
        MOVI             R3, 36   # 0x39a0
        C_ADDI           R3, 4   # 0x39a4
        MOVI             R10, 36   # 0x39a6
        SZ_GLOBAL_ST_16  R2, R15, R3, 0, 0   # 0x39aa
        C_CHWIDTH        R2, 0   # 0x39ae
        MOVI             R2, 2000   # 0x39b0
        SRD              R11, 0   # 0x39b4
        MADLO            R3, R11, R2, R0   # 0x39b6
        ADDI             R2, R3, 1332   # 0x39ba
        SHLI             R0, R8, 16   # 0x39be
        ADD              R4, R0, R2, R0   # 0x39c2
        OR               R5, R0, R2, R0   # 0x39c6
        C_ANDN           R5, R4   # 0x39ca
        C_AND            R2, R0   # 0x39cc
        OR               R9, R2, R5, R0   # 0x39ce
        ADD              R5, R0, R3, R0   # 0x39d2
        OR               R6, R0, R3, R0   # 0x39d6
        C_ANDN           R6, R5   # 0x39da
        AND              R7, R0, R3, R0   # 0x39dc
        C_OR             R6, R7   # 0x39e0
        ADDI             R7, R10, 2   # 0x39e2
        MOVI             R2, 0   # 0x39e6
        C_MOV            R14, R2   # 0x39ea
        ST_LOCAL         R14, 236   # 0x39ec
        C_MOV            R2, R14   # 0x39f0
        C_CHWIDTH        R2, 1   # 0x39f2
        SZ_GLOBAL_ST_16  R2, R15, R7, 0, 0   # 0x39f4
        C_CHWIDTH        R2, 0   # 0x39f8
        MOVI             R7, 7   # 0x39fa
        ST_GLOBAL        R7, R15, 84   # 0x39fe
        ST_GLOBAL        R1, R15, 80   # 0x3a02
        ST_GLOBAL        R5, R15, 52   # 0x3a06
        ST_GLOBAL        R5, R15, 44   # 0x3a0a
        ST_GLOBAL        R4, R15, 68   # 0x3a0e
        ADDI             R2, R3, 666   # 0x3a12
        ADD              R1, R0, R2, R0   # 0x3a16
        OR               R4, R0, R2, R0   # 0x3a1a
        C_MOV            R7, R2   # 0x3a1e
        ST_LOCAL         R7, 240   # 0x3a20
        C_ANDN           R4, R1   # 0x3a24
        ST_GLOBAL        R1, R15, 60   # 0x3a26
        SHRI             R1, R6, 31   # 0x3a2a
        C_MOV            R2, R8   # 0x3a2e
        ST_LOCAL         R2, 244   # 0x3a30
        SHRI             R5, R2, 16   # 0x3a34
        C_ADD            R1, R5   # 0x3a38
        ST_GLOBAL        R1, R15, 56   # 0x3a3a
        ST_GLOBAL        R1, R15, 48   # 0x3a3e
        SHRI             R1, R9, 31   # 0x3a42
        C_ADD            R1, R5   # 0x3a46
        ST_GLOBAL        R1, R15, 72   # 0x3a48
        C_AND            R0, R7   # 0x3a4c
        C_OR             R0, R4   # 0x3a4e
        SHRI             R0, R0, 31   # 0x3a50
        C_ADD            R0, R5   # 0x3a54
        ST_GLOBAL        R0, R15, 64   # 0x3a56
        C_MOV            R4, R11   # 0x3a5a
        ST_LOCAL         R4, 224   # 0x3a5c
        SZ_GLOBAL_ST_16  R4, R15, R10, 0, 0   # 0x3a60
        MOVI             R0, 666   # 0x3a64
        ST_GLOBAL        R0, R15, 76   # 0x3a68
        MOVI             R1, 666   # 0x3a6c
        CALL             R14, 123590   # 0x3a70
        MOVI             R15, 2   # 0x3a74
        LD_GLOBAL        R15, R15, 24   # 0x3a78
        SRD              R3, 3   # 0x3a7c
        C_ADD            R15, R3   # 0x3a7e
        SHLI             R0, R1, 16   # 0x3a80
        ADD              R3, R0, R2, R0   # 0x3a84
        OR               R4, R0, R2, R0   # 0x3a88
        C_ANDN           R4, R3   # 0x3a8c
        ST_GLOBAL        R3, R15, 92   # 0x3a8e
        C_AND            R0, R2   # 0x3a92
        C_OR             R0, R4   # 0x3a94
        SHRI             R0, R0, 31   # 0x3a96
        SHRI             R1, R1, 16   # 0x3a9a
        C_ADD            R0, R1   # 0x3a9e
        ST_GLOBAL        R0, R15, 96   # 0x3aa0
        LD_LOCAL         R0, 224   # 0x3aa4
        SHLI             R0, R0, 16   # 0x3aa8
        SRAI             R4, R0, 16   # 0x3aac
        MOVI             R0, 36   # 0x3ab0
        ADDI             R6, R0, 64   # 0x3ab4
        MOVI             R1, 666   # 0x3ab8
        LD_LOCAL         R2, 244   # 0x3abc
        LD_LOCAL         R3, 240   # 0x3ac0
        C_MOV            R5, R15   # 0x3ac4
        CALL             R14, 124682   # 0x3ac6
        MOVI             R15, 2   # 0x3aca
        LD_GLOBAL        R15, R15, 24   # 0x3ace
        SRD              R3, 3   # 0x3ad2
        C_ADD            R15, R3   # 0x3ad4
        MOVI             R0, 36   # 0x3ad6
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3ada
        MOVI             R0, 65535   # 0x3ade
        LD_GLOBAL        R1, R15, 68   # 0x3ae2
        AND              R4, R1, R0, R0   # 0x3ae6
        SHRI             R0, R1, 16   # 0x3aea
        LD_GLOBAL        R1, R15, 72   # 0x3aee
        SHLI             R1, R1, 16   # 0x3af2
        OR               R3, R1, R0, R0   # 0x3af6
        LD_GLOBAL        R1, R15, 76   # 0x3afa
        CALL             R14, 125001   # 0x3afe
        MOVI             R15, 2   # 0x3b02
        LD_GLOBAL        R15, R15, 24   # 0x3b06
        SRD              R3, 3   # 0x3b0a
        C_ADD            R15, R3   # 0x3b0c
        LD_LOCAL         R11, 236   # 0x3b0e
        MOVI             R0, 0   # 0x3b12
        ST_GLOBAL        R0, R15, 136   # 0x3b16
        ST_GLOBAL        R0, R15, 132   # 0x3b1a
        LD_GLOBAL        R0, R15, 80   # 0x3b1e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3b22
        C_MOV            R12, R11   # 0x3b26
        C_CHWIDTH        R12, 1   # 0x3b28
        C_MOV            R13, R11   # 0x3b2a
        C_CHWIDTH        R13, 1   # 0x3b2c
        C_MOV            R14, R11   # 0x3b2e
        CHWIDTH_MULTI    18432, 1   # 0x3b30
        BRA_PRED         0, L3c6e   # 0x3b34
        CHWIDTH_MULTI    30720, 0   # 0x3b38
        MOVI             R8, 1   # 0x3b3c
        C_MOV            R1, R15   # 0x3b40
        MOVI             R2, 36   # 0x3b42
        MOVI             R3, 1   # 0x3b46
        CALL             R14, 128844   # 0x3b4a
        MOVI             R15, 2   # 0x3b4e
        LD_GLOBAL        R15, R15, 24   # 0x3b52
        SRD              R3, 3   # 0x3b56
        C_ADD            R15, R3   # 0x3b58
        MOVI             R10, 36   # 0x3b5a
        ADDI             R9, R10, 96   # 0x3b5e
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3b62
        CALL             R14, 128521   # 0x3b66
        MOVI             R15, 2   # 0x3b6a
        LD_GLOBAL        R15, R15, 24   # 0x3b6e
        SRD              R3, 3   # 0x3b72
        C_ADD            R15, R3   # 0x3b74
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3b76
        C_MOV            R1, R15   # 0x3b7a
        MOVI             R2, 36   # 0x3b7c
        MOVI             R3, 65535   # 0x3b80
        CALL             R14, 128815   # 0x3b84
        MOVI             R15, 2   # 0x3b88
        LD_GLOBAL        R15, R15, 24   # 0x3b8c
        SRD              R3, 3   # 0x3b90
        C_ADD            R15, R3   # 0x3b92
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3b94
        CALL             R14, 128496   # 0x3b98
        MOVI             R15, 2   # 0x3b9c
        LD_GLOBAL        R15, R15, 24   # 0x3ba0
        SRD              R3, 3   # 0x3ba4
        C_ADD            R15, R3   # 0x3ba6
        ADDI             R0, R10, 98   # 0x3ba8
        C_MOV            R13, R1   # 0x3bac
        C_CHWIDTH        R13, 1   # 0x3bae
        SZ_GLOBAL_ST_16  R13, R15, R0, 0, 0   # 0x3bb0
        SZ_GLOBAL_ST_16  R13, R15, R9, 0, 0   # 0x3bb4
        C_CHWIDTH        R13, 0   # 0x3bb8
        LD_GLOBAL        R0, R15, 80   # 0x3bba
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x3bbe
        C_MOV            R14, R13   # 0x3bc2
        BRA_PRED         0, L3c56   # 0x3bc4
        MOVI             R0, 36   # 0x3bc8
        ADDI             R9, R0, 96   # 0x3bcc
L3bd0:  C_CHWIDTH        R14, 0   # 0x3bd0
        C_MOV            R1, R15   # 0x3bd2
        MOVI             R2, 36   # 0x3bd4
        MOVI             R3, 1   # 0x3bd8
        CALL             R14, 128771   # 0x3bdc
        MOVI             R15, 2   # 0x3be0
        LD_GLOBAL        R15, R15, 24   # 0x3be4
        SRD              R3, 3   # 0x3be8
        C_ADD            R15, R3   # 0x3bea
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3bec
        CALL             R14, 128452   # 0x3bf0
        MOVI             R15, 2   # 0x3bf4
        LD_GLOBAL        R15, R15, 24   # 0x3bf8
        SRD              R3, 3   # 0x3bfc
        C_ADD            R15, R3   # 0x3bfe
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3c00
        C_MOV            R1, R15   # 0x3c04
        MOVI             R2, 36   # 0x3c06
        MOVI             R3, 65535   # 0x3c0a
        CALL             R14, 128746   # 0x3c0e
        MOVI             R15, 2   # 0x3c12
        LD_GLOBAL        R15, R15, 24   # 0x3c16
        SRD              R3, 3   # 0x3c1a
        C_ADD            R15, R3   # 0x3c1c
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3c1e
        CALL             R14, 128427   # 0x3c22
        MOVI             R15, 2   # 0x3c26
        LD_GLOBAL        R15, R15, 24   # 0x3c2a
        SRD              R3, 3   # 0x3c2e
        C_ADD            R15, R3   # 0x3c30
        C_MOV            R14, R1   # 0x3c32
        C_CHWIDTH        R14, 1   # 0x3c34
        SZ_GLOBAL_ST_16  R14, R15, R9, 0, 0   # 0x3c36
        C_ADDI           R8, 1   # 0x3c3a
        LD_GLOBAL        R0, R15, 80   # 0x3c3c
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x3c40
        BRA_PRED         0, L3bd0   # 0x3c44
        C_CHWIDTH        R13, 1   # 0x3c48
        MOVI             R0, 36   # 0x3c4a
        ADDI             R0, R0, 98   # 0x3c4e
        SZ_GLOBAL_LD_U16 R13, R15, R0, 0, 0   # 0x3c52
L3c56:  CHWIDTH_MULTI    30720, 1   # 0x3c56
        MOVI             R0, 36   # 0x3c5a
        ADDI             R1, R0, 102   # 0x3c5e
        SZ_GLOBAL_LD_U16 R11, R15, R1, 0, 0   # 0x3c62
        ADDI             R0, R0, 100   # 0x3c66
        SZ_GLOBAL_LD_U16 R12, R15, R0, 0, 0   # 0x3c6a
L3c6e:  LD_LOCAL         R1, 224   # 0x3c6e
        C_SHLI           R1, 3   # 0x3c72
        LD_LOCAL         R0, 232   # 0x3c74
        C_ADD            R0, R1   # 0x3c78
        LD_LOCAL         R2, 228   # 0x3c7a
        SZ_GLOBAL_ST_16  R14, R2, R0, 0, 0   # 0x3c7e
        ADDI             R1, R0, 2   # 0x3c82
        SZ_GLOBAL_ST_16  R13, R2, R1, 0, 0   # 0x3c86
        ADDI             R1, R0, 4   # 0x3c8a
        SZ_GLOBAL_ST_16  R12, R2, R1, 0, 0   # 0x3c8e
        C_ADDI           R0, 6   # 0x3c92
        SZ_GLOBAL_ST_16  R11, R2, R0, 0, 0   # 0x3c94
        C_EXIT           0   # 0x3c98

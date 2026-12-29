# coremark-derived: test/coremark-derived, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x33a0.
        MOVI48           R0, 3435973837   # 0x0000
        ST_LOCAL         R14, 44   # 0x0006
        C_MOV            R9, R3   # 0x000a
        SHLI             R5, R2, 16   # 0x000c
        MOVI             R13, 0   # 0x0010
        ST_GLOBAL_IDX    R13, R2, R9, 0, 0   # 0x0014
        MUL_HI_U         R8, R1, R0, R0   # 0x0018
        SHRI             R6, R2, 16   # 0x001c
        ST_GLOBAL_IDX    R13, R2, R9, 0, 4   # 0x0020
        C_SHRI           R8, 4   # 0x0024
        ADDI             R10, R8, -2   # 0x0026
        SHLI             R0, R10, 4   # 0x002a
        ADD              R12, R9, R0, R0   # 0x002e
        ADD              R15, R5, R12, R0   # 0x0032
        OR               R0, R5, R12, R0   # 0x0036
        AND              R3, R5, R12, R0   # 0x003a
        C_ANDN           R0, R15   # 0x003e
        C_OR             R0, R3   # 0x0040
        SHRI             R0, R0, 31   # 0x0042
        ADD              R11, R6, R0, R0   # 0x0046
        ST_LOCAL         R0, 20   # 0x004a
        MOVI             R0, 32896   # 0x004e
        ST_GLOBAL_IDX    R15, R2, R9, 0, 8   # 0x0052
        ST_GLOBAL_IDX    R11, R2, R9, 0, 12   # 0x0056
        SZ_GLOBAL_ST_16  R13, R2, R12, 0, 2   # 0x005a
        SZ_GLOBAL_ST_16  R0, R2, R12, 0, 0   # 0x005e
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0062
        ST_LOCAL         R2, 16   # 0x0066
        ST_LOCAL         R12, 24   # 0x006a
        BRA_PRED         0, L00dc   # 0x006e
        MOVI             R0, 0   # 0x0072
        ST_GLOBAL_IDX    R0, R2, R9, 0, 16   # 0x0076
        ST_GLOBAL_IDX    R0, R2, R9, 0, 20   # 0x007a
        ADDI             R0, R9, 16   # 0x007e
        C_MOV            R13, R2   # 0x0082
        ADD              R3, R5, R0, R0   # 0x0084
        OR               R7, R5, R0, R0   # 0x0088
        AND              R14, R5, R0, R0   # 0x008c
        C_ANDN           R7, R3   # 0x0090
        ST_GLOBAL_IDX    R3, R13, R9, 0, 0   # 0x0092
        ADDI             R3, R12, 4   # 0x0096
        C_OR             R7, R14   # 0x009a
        OR               R14, R5, R3, R0   # 0x009c
        SHRI             R7, R7, 31   # 0x00a0
        C_ADD            R7, R6   # 0x00a4
        ST_GLOBAL_IDX    R7, R13, R9, 0, 4   # 0x00a6
        ADD              R7, R5, R3, R0   # 0x00aa
        C_AND            R3, R5   # 0x00ae
        C_ANDN           R14, R7   # 0x00b0
        ST_GLOBAL_IDX    R7, R13, R9, 0, 24   # 0x00b2
        C_OR             R3, R14   # 0x00b6
        ADDI             R14, R12, 8   # 0x00b8
        SHRI             R3, R3, 31   # 0x00bc
        C_ADD            R3, R6   # 0x00c0
        ST_GLOBAL_IDX    R3, R13, R9, 0, 28   # 0x00c2
        MOVI             R3, 65535   # 0x00c6
        SZ_GLOBAL_ST_16  R3, R13, R12, 0, 4   # 0x00ca
        MOVI             R3, 32767   # 0x00ce
        SZ_GLOBAL_ST_16  R3, R13, R12, 0, 6   # 0x00d2
        ADDI             R12, R9, 32   # 0x00d6
        C_BRA            L00e8   # 0x00da
L00dc:  ADDI             R14, R12, 4   # 0x00dc
        MOVI             R0, 0   # 0x00e0
        ADDI             R12, R9, 16   # 0x00e4
L00e8:  SETP_EQ_NPI      P0, R0, R10, 0   # 0x00e8
        ST_LOCAL         R9, 12   # 0x00ec
        BRA_PRED         0, L0124   # 0x00f0
        ADDI             R1, R1, -60   # 0x00f4
        MOVI             R2, 0   # 0x00f8
        ANDI             R7, R8, 1   # 0x00fc
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x0100
        SHLI             R1, R10, 2   # 0x0104
        ST_LOCAL         R1, 28   # 0x0108
        ST_LOCAL         R4, 40   # 0x010c
        ST_LOCAL         R10, 48   # 0x0110
        BRA_PRED         4, L012c   # 0x0114
        MOVI             R3, 0   # 0x0118
        MOVI             R1, 0   # 0x011c
        BRA              L03a8   # 0x0120
L0124:  C_MOV            R2, R13   # 0x0124
        C_MOV            R3, R0   # 0x0126
        BRA              L04f8   # 0x0128
L012c:  ANDI             R1, R10, -2   # 0x012c
        ST_LOCAL         R7, 52   # 0x0130
        ST_LOCAL         R1, 36   # 0x0134
        MOVI             R1, 0   # 0x0138
        ST_LOCAL         R11, 32   # 0x013c
L0140:  ADDI             R7, R12, 16   # 0x0140
        ADD              R2, R5, R7, R0   # 0x0144
        OR               R3, R5, R7, R0   # 0x0148
        AND              R10, R5, R7, R0   # 0x014c
        C_ANDN           R3, R2   # 0x0150
        SETP_LT_U_NP     P0, R0, R2, R15   # 0x0152
        LD_LOCAL         R2, 20   # 0x0156
        C_OR             R3, R10   # 0x015a
        SHRI             R3, R3, 31   # 0x015c
        ADD              R10, R6, R3, R0   # 0x0160
        SETP_EQ_NP       P1, R0, R3, R2   # 0x0164
        SETP_LT_U_NP     P2, R0, R10, R11   # 0x0168
        BRA_PRED         2, L017c   # 0x016c
        PAND             P0, 1, 0   # 0x0170
        BRA_PRED         0, L017c   # 0x0172
        C_MOV            R10, R14   # 0x0176
        C_MOV            R7, R12   # 0x0178
        C_BRA            L0264   # 0x017a
L017c:  LD_LOCAL         R2, 24   # 0x017c
        LD_LOCAL         R3, 28   # 0x0180
        ADDI             R10, R14, 4   # 0x0184
        OR               R11, R5, R10, R0   # 0x0188
        AND              R4, R5, R10, R0   # 0x018c
        C_ADD            R2, R3   # 0x0190
        ADD              R3, R5, R10, R0   # 0x0192
        ADD              R8, R5, R2, R0   # 0x0196
        OR               R9, R5, R2, R0   # 0x019a
        C_ANDN           R11, R3   # 0x019e
        C_AND            R2, R5   # 0x01a0
        C_ANDN           R9, R8   # 0x01a2
        C_OR             R4, R11   # 0x01a4
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x01a6
        C_OR             R2, R9   # 0x01aa
        SHRI             R4, R4, 31   # 0x01ac
        SHRI             R2, R2, 31   # 0x01b0
        ADD              R11, R6, R4, R0   # 0x01b4
        ADD              R9, R6, R2, R0   # 0x01b8
        SETP_EQ_NP       P1, R0, R4, R2   # 0x01bc
        SETP_LT_U_NP     P2, R0, R11, R9   # 0x01c0
        BRA_PRED         2, L01d4   # 0x01c4
        PAND             P0, 1, 0   # 0x01c8
        BRA_PRED         0, L01d4   # 0x01ca
        C_MOV            R10, R14   # 0x01ce
        C_MOV            R7, R12   # 0x01d0
        C_BRA            L0260   # 0x01d2
L01d4:  LD_LOCAL         R2, 40   # 0x01d4
        ANDI             R3, R1, 6   # 0x01d8
        SHRI             R8, R13, 16   # 0x01dc
        C_XOR            R2, R1   # 0x01e0
        C_SHLI           R2, 3   # 0x01e2
        ANDI             R2, R2, 120   # 0x01e4
        C_OR             R2, R3   # 0x01e8
        SHLI             R3, R13, 16   # 0x01ea
        LD_LOCAL         R13, 16   # 0x01ee
        ADD              R4, R3, R0, R0   # 0x01f2
        OR               R9, R3, R0, R0   # 0x01f6
        C_AND            R0, R3   # 0x01fa
        OR               R3, R5, R12, R0   # 0x01fc
        MULI             R2, R2, 257   # 0x0200
        C_ANDN           R9, R4   # 0x0204
        C_OR             R0, R9   # 0x0206
        ST_GLOBAL_IDX    R4, R13, R12, 0, 0   # 0x0208
        AND              R4, R5, R12, R0   # 0x020c
        SHRI             R0, R0, 31   # 0x0210
        C_ADD            R0, R8   # 0x0214
        ST_GLOBAL_IDX    R0, R13, R12, 0, 4   # 0x0216
        ADD              R0, R5, R12, R0   # 0x021a
        C_ANDN           R3, R0   # 0x021e
        C_OR             R3, R4   # 0x0220
        LD_LOCAL         R4, 12   # 0x0222
        SHRI             R3, R3, 31   # 0x0226
        C_ADD            R3, R6   # 0x022a
        ST_GLOBAL_IDX    R0, R13, R4, 0, 0   # 0x022c
        ST_GLOBAL_IDX    R3, R13, R4, 0, 4   # 0x0230
        ADD              R0, R5, R14, R0   # 0x0234
        OR               R3, R5, R14, R0   # 0x0238
        AND              R4, R5, R14, R0   # 0x023c
        C_ANDN           R3, R0   # 0x0240
        ST_GLOBAL_IDX    R0, R13, R12, 0, 8   # 0x0242
        MOVI             R0, 32767   # 0x0246
        C_OR             R3, R4   # 0x024a
        SHRI             R3, R3, 31   # 0x024c
        C_ADD            R3, R6   # 0x0250
        ST_GLOBAL_IDX    R3, R13, R12, 0, 12   # 0x0252
        SZ_GLOBAL_ST_16  R2, R13, R14, 0, 0   # 0x0256
        SZ_GLOBAL_ST_16  R0, R13, R14, 0, 2   # 0x025a
        C_MOV            R0, R12   # 0x025e
L0260:  LD_LOCAL         R11, 32   # 0x0260
L0264:  ADDI             R12, R7, 16   # 0x0264
        ADD              R2, R5, R12, R0   # 0x0268
        OR               R3, R5, R12, R0   # 0x026c
        AND              R4, R5, R12, R0   # 0x0270
        C_ANDN           R3, R2   # 0x0274
        SETP_LT_U_NP     P0, R0, R2, R15   # 0x0276
        LD_LOCAL         R2, 20   # 0x027a
        C_OR             R3, R4   # 0x027e
        SHRI             R3, R3, 31   # 0x0280
        ADD              R4, R6, R3, R0   # 0x0284
        SETP_EQ_NP       P1, R0, R3, R2   # 0x0288
        SETP_LT_U_NP     P2, R0, R4, R11   # 0x028c
        BRA_PRED         2, L02a0   # 0x0290
        PAND             P0, 1, 0   # 0x0294
        BRA_PRED         0, L02a0   # 0x0296
        C_MOV            R14, R10   # 0x029a
        C_MOV            R12, R7   # 0x029c
        C_BRA            L038a   # 0x029e
L02a0:  LD_LOCAL         R2, 24   # 0x02a0
        LD_LOCAL         R3, 28   # 0x02a4
        ADDI             R14, R10, 4   # 0x02a8
        OR               R4, R5, R14, R0   # 0x02ac
        AND              R8, R5, R14, R0   # 0x02b0
        C_ADD            R2, R3   # 0x02b4
        ADD              R3, R5, R14, R0   # 0x02b6
        ADD              R9, R5, R2, R0   # 0x02ba
        OR               R11, R5, R2, R0   # 0x02be
        C_ANDN           R4, R3   # 0x02c2
        C_AND            R2, R5   # 0x02c4
        C_ANDN           R11, R9   # 0x02c6
        C_OR             R4, R8   # 0x02c8
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x02ca
        C_OR             R2, R11   # 0x02ce
        SHRI             R4, R4, 31   # 0x02d0
        SHRI             R2, R2, 31   # 0x02d4
        ADD              R8, R6, R4, R0   # 0x02d8
        ADD              R11, R6, R2, R0   # 0x02dc
        SETP_EQ_NP       P1, R0, R4, R2   # 0x02e0
        SETP_LT_U_NP     P2, R0, R8, R11   # 0x02e4
        BRA_PRED         2, L02f8   # 0x02e8
        PAND             P0, 1, 0   # 0x02ec
        BRA_PRED         0, L02f8   # 0x02ee
        C_MOV            R14, R10   # 0x02f2
        C_MOV            R12, R7   # 0x02f4
        C_BRA            L0386   # 0x02f6
L02f8:  LD_LOCAL         R3, 40   # 0x02f8
        ORI              R2, R1, 1   # 0x02fc
        SHRI             R8, R13, 16   # 0x0300
        C_XOR            R3, R2   # 0x0304
        C_ANDI           R2, 7   # 0x0306
        C_SHLI           R3, 3   # 0x0308
        ANDI             R3, R3, 120   # 0x030a
        C_OR             R2, R3   # 0x030e
        SHLI             R3, R13, 16   # 0x0310
        LD_LOCAL         R13, 16   # 0x0314
        ADD              R4, R3, R0, R0   # 0x0318
        OR               R9, R3, R0, R0   # 0x031c
        C_AND            R0, R3   # 0x0320
        OR               R3, R5, R7, R0   # 0x0322
        MULI             R2, R2, 257   # 0x0326
        C_ANDN           R9, R4   # 0x032a
        C_OR             R0, R9   # 0x032c
        ST_GLOBAL_IDX    R4, R13, R7, 0, 0   # 0x032e
        AND              R4, R5, R7, R0   # 0x0332
        SHRI             R0, R0, 31   # 0x0336
        C_ADD            R0, R8   # 0x033a
        ST_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x033c
        ADD              R0, R5, R7, R0   # 0x0340
        C_ANDN           R3, R0   # 0x0344
        C_OR             R3, R4   # 0x0346
        LD_LOCAL         R4, 12   # 0x0348
        SHRI             R3, R3, 31   # 0x034c
        C_ADD            R3, R6   # 0x0350
        ST_GLOBAL_IDX    R0, R13, R4, 0, 0   # 0x0352
        ST_GLOBAL_IDX    R3, R13, R4, 0, 4   # 0x0356
        ADD              R0, R5, R10, R0   # 0x035a
        OR               R3, R5, R10, R0   # 0x035e
        AND              R4, R5, R10, R0   # 0x0362
        C_ANDN           R3, R0   # 0x0366
        ST_GLOBAL_IDX    R0, R13, R7, 0, 8   # 0x0368
        MOVI             R0, 32767   # 0x036c
        C_OR             R3, R4   # 0x0370
        SHRI             R3, R3, 31   # 0x0372
        C_ADD            R3, R6   # 0x0376
        ST_GLOBAL_IDX    R3, R13, R7, 0, 12   # 0x0378
        SZ_GLOBAL_ST_16  R2, R13, R10, 0, 0   # 0x037c
        SZ_GLOBAL_ST_16  R0, R13, R10, 0, 2   # 0x0380
        C_MOV            R0, R7   # 0x0384
L0386:  LD_LOCAL         R11, 32   # 0x0386
L038a:  LD_LOCAL         R2, 36   # 0x038a
        C_ADDI           R1, 2   # 0x038e
        SETP_EQ_NP       P0, R0, R2, R1   # 0x0390
        BRA_PRED         4, L0140   # 0x0394
        C_MOV            R2, R13   # 0x0398
        C_MOV            R3, R0   # 0x039a
        LD_LOCAL         R4, 40   # 0x039c
        LD_LOCAL         R10, 48   # 0x03a0
        LD_LOCAL         R7, 52   # 0x03a4
L03a8:  SETP_EQ_NPI      P0, R0, R7, 0   # 0x03a8
        BRA_PRED         0, L04f8   # 0x03ac
        ADDI             R2, R12, 16   # 0x03b0
        ADD              R3, R5, R2, R0   # 0x03b4
        OR               R7, R5, R2, R0   # 0x03b8
        C_AND            R2, R5   # 0x03bc
        C_ANDN           R7, R3   # 0x03be
        C_OR             R2, R7   # 0x03c0
        SHRI             R7, R2, 31   # 0x03c2
        ADD              R2, R6, R7, R0   # 0x03c6
        ST_LOCAL         R2, 32   # 0x03ca
        C_MOV            R8, R11   # 0x03ce
        LD_LOCAL         R2, 24   # 0x03d0
        LD_LOCAL         R10, 28   # 0x03d4
        ADD              R11, R2, R10, R0   # 0x03d8
        ADDI             R2, R14, 4   # 0x03dc
        ADD              R9, R5, R2, R0   # 0x03e0
        OR               R10, R5, R2, R0   # 0x03e4
        C_AND            R2, R5   # 0x03e8
        C_ANDN           R10, R9   # 0x03ea
        C_OR             R2, R10   # 0x03ec
        OR               R10, R5, R11, R0   # 0x03ee
        SHRI             R2, R2, 31   # 0x03f2
        ADD              R4, R6, R2, R0   # 0x03f6
        ST_LOCAL         R4, 24   # 0x03fa
        C_MOV            R4, R2   # 0x03fe
        SETP_LE_U_NP     P0, R0, R15, R3   # 0x0400
        LD_LOCAL         R3, 20   # 0x0404
        ADD              R2, R5, R11, R0   # 0x0408
        C_AND            R11, R5   # 0x040c
        C_ANDN           R10, R2   # 0x040e
        C_OR             R10, R11   # 0x0410
        SHRI             R10, R10, 31   # 0x0412
        SETP_NE_NP       P1, R0, R7, R3   # 0x0416
        LD_LOCAL         R3, 32   # 0x041a
        ADD              R11, R6, R10, R0   # 0x041e
        POR              P0, 1, 0   # 0x0422
        SETP_LE_U_NP     P1, R0, R8, R3   # 0x0424
        PAND             P0, 1, 0   # 0x0428
        ST_PRED_LOCAL    1, 56   # 0x042a
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x042e
        ST_PRED_LOCAL    1, 60   # 0x0432
        SETP_EQ_NP       P2, R0, R4, R10   # 0x0436
        LD_LOCAL         R2, 24   # 0x043a
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x043e
        LD_PRED_LOCAL    2, 52   # 0x0442
        BRA_PRED         1, L04ec   # 0x0446
        LD_PRED_LOCAL    2, 56   # 0x044a
        LD_LOCAL         R8, 12   # 0x044e
        LD_LOCAL         R4, 40   # 0x0452
        PAND             P1, 2, 1   # 0x0456
        POR              P0, 0, 1   # 0x0458
        BRA_PRED         4, L04e6   # 0x045a
        XOR              R2, R1, R4, R0   # 0x045e
        C_ANDI           R1, 7   # 0x0462
        SHRI             R7, R13, 16   # 0x0464
        C_SHLI           R2, 3   # 0x0468
        ANDI             R2, R2, 120   # 0x046a
        C_OR             R1, R2   # 0x046e
        SHLI             R2, R13, 16   # 0x0470
        ADD              R3, R2, R0, R0   # 0x0474
        OR               R15, R2, R0, R0   # 0x0478
        C_AND            R0, R2   # 0x047c
        OR               R2, R5, R12, R0   # 0x047e
        MULI             R1, R1, 257   # 0x0482
        C_ANDN           R15, R3   # 0x0486
        C_OR             R0, R15   # 0x0488
        SHRI             R0, R0, 31   # 0x048a
        C_ADD            R0, R7   # 0x048e
        LD_LOCAL         R7, 16   # 0x0490
        ST_GLOBAL_IDX    R3, R7, R12, 0, 0   # 0x0494
        ST_GLOBAL_IDX    R0, R7, R12, 0, 4   # 0x0498
        ADD              R0, R5, R12, R0   # 0x049c
        AND              R3, R5, R12, R0   # 0x04a0
        C_ANDN           R2, R0   # 0x04a4
        ST_GLOBAL_IDX    R0, R7, R8, 0, 0   # 0x04a6
        ADD              R0, R5, R14, R0   # 0x04aa
        C_OR             R2, R3   # 0x04ae
        AND              R3, R5, R14, R0   # 0x04b0
        SHRI             R2, R2, 31   # 0x04b4
        C_ADD            R2, R6   # 0x04b8
        ST_GLOBAL_IDX    R2, R7, R8, 0, 4   # 0x04ba
        OR               R2, R5, R14, R0   # 0x04be
        ST_GLOBAL_IDX    R0, R7, R12, 0, 8   # 0x04c2
        C_ANDN           R2, R0   # 0x04c6
        MOVI             R0, 32767   # 0x04c8
        C_OR             R2, R3   # 0x04cc
        SHRI             R2, R2, 31   # 0x04ce
        C_ADD            R2, R6   # 0x04d2
        ST_GLOBAL_IDX    R2, R7, R12, 0, 12   # 0x04d4
        SZ_GLOBAL_ST_16  R1, R7, R14, 0, 0   # 0x04d8
        SZ_GLOBAL_ST_16  R0, R7, R14, 0, 2   # 0x04dc
        C_MOV            R2, R7   # 0x04e0
        C_MOV            R3, R12   # 0x04e2
        C_BRA            L04f4   # 0x04e4
L04e6:  C_MOV            R2, R13   # 0x04e6
        C_MOV            R3, R0   # 0x04e8
        C_BRA            L04f4   # 0x04ea
L04ec:  C_MOV            R2, R13   # 0x04ec
        C_MOV            R3, R0   # 0x04ee
        LD_LOCAL         R4, 40   # 0x04f0
L04f4:  LD_LOCAL         R10, 48   # 0x04f4
L04f8:  LD_GLOBAL_IDX    R0, R2, R3, 0, 0   # 0x04f8
        LD_GLOBAL_IDX    R5, R2, R3, 0, 4   # 0x04fc
        MOVI             R1, 65535   # 0x0500
        AND              R6, R5, R1, R0   # 0x0504
        C_OR             R6, R0   # 0x0508
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x050a
        BRA_PRED         0, L059a   # 0x050e
        SHRI             R6, R0, 16   # 0x0512
        MOVI             R15, 1   # 0x0516
        AND              R14, R0, R1, R0   # 0x051a
        MOVI48           R0, 3435973837   # 0x051e
        SHLI             R5, R5, 16   # 0x0524
        MUL_HI_U         R0, R10, R0, R0   # 0x0528
        OR               R7, R5, R6, R0   # 0x052c
        MOVI             R5, 16383   # 0x0530
        C_SHRI           R0, 2   # 0x0534
L0536:  ADDI             R6, R15, 1   # 0x0536
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x053a
        XOR              R8, R15, R4, R0   # 0x053e
        AND              R9, R8, R5, R0   # 0x0542
        SHLI             R8, R6, 8   # 0x0546
        ANDI             R8, R8, 1792   # 0x054a
        C_OR             R8, R9   # 0x054e
        MOV_P            R8, 0, R15, R0, R0   # 0x0550
        LD_GLOBAL_IDX    R15, R2, R3, 0, 8   # 0x0554
        LD_GLOBAL_IDX    R2, R2, R3, 0, 12   # 0x0558
        C_MOV            R3, R14   # 0x055c
        SHRI             R14, R15, 16   # 0x055e
        SHLI             R2, R2, 16   # 0x0562
        C_AND            R15, R1   # 0x0566
        C_OR             R2, R14   # 0x0568
        SZ_GLOBAL_ST_16  R8, R2, R15, 0, 2   # 0x056a
        LD_GLOBAL_IDX    R10, R7, R3, 0, 0   # 0x056e
        LD_GLOBAL_IDX    R2, R7, R3, 0, 4   # 0x0572
        SHRI             R15, R10, 16   # 0x0576
        SHLI             R8, R2, 16   # 0x057a
        AND              R9, R2, R1, R0   # 0x057e
        C_MOV            R2, R7   # 0x0582
        AND              R14, R10, R1, R0   # 0x0584
        OR               R7, R8, R15, R0   # 0x0588
        OR               R15, R10, R9, R0   # 0x058c
        SETP_NE_NPI      P0, R0, R15, 0   # 0x0590
        C_MOV            R15, R6   # 0x0594
        BRA_PRED         0, L0536   # 0x0596
L059a:  MOVI             R8, 1   # 0x059a
        MOVI             R4, 0   # 0x059e
L05a2:  LD_LOCAL         R10, 16   # 0x05a2
        LD_LOCAL         R9, 12   # 0x05a6
        MOVI             R2, 0   # 0x05aa
        ST_LOCAL         R2, 16   # 0x05ae
        MOVI             R7, 0   # 0x05b2
        MOVI             R14, 0   # 0x05b6
        MOVI             R0, 0   # 0x05ba
        ST_LOCAL         R2, 12   # 0x05be
        ST_LOCAL         R8, 24   # 0x05c2
L05c6:  SETP_LT_NPI      P0, R0, R8, 1   # 0x05c6
        BRA_PRED         0, L060a   # 0x05ca
        C_MOV            R11, R10   # 0x05ce
        MOVI             R2, 0   # 0x05d0
        C_MOV            R3, R9   # 0x05d4
L05d6:  LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x05d6
        LD_GLOBAL_IDX    R3, R11, R3, 0, 4   # 0x05da
        AND              R6, R3, R1, R0   # 0x05de
        C_OR             R6, R5   # 0x05e2
        SETP_NE_NPI      P0, R0, R6, 0   # 0x05e4
        BRA_PRED         4, L0614   # 0x05e8
        C_ADDI           R2, 1   # 0x05ec
        SHRI             R6, R5, 16   # 0x05ee
        SHLI             R3, R3, 16   # 0x05f2
        OR               R11, R3, R6, R0   # 0x05f6
        AND              R3, R5, R1, R0   # 0x05fa
        SETP_EQ_NP       P0, R0, R8, R2   # 0x05fe
        BRA_PRED         4, L05d6   # 0x0602
        C_MOV            R15, R8   # 0x0606
        C_BRA            L0620   # 0x0608
L060a:  MOVI             R15, 0   # 0x060a
        C_MOV            R11, R10   # 0x060e
        C_MOV            R3, R9   # 0x0610
        C_BRA            L0620   # 0x0612
L0614:  ADDI             R15, R2, 1   # 0x0614
        MOVI             R11, 0   # 0x0618
        MOVI             R3, 0   # 0x061c
L0620:  ADDI             R2, R7, 1   # 0x0620
        ST_LOCAL         R7, 28   # 0x0624
        ST_LOCAL         R2, 20   # 0x0628
        C_MOV            R2, R10   # 0x062c
        C_MOV            R7, R9   # 0x062e
L0630:  C_MOV            R13, R2   # 0x0630
        C_MOV            R12, R7   # 0x0632
        C_MOV            R10, R11   # 0x0634
        C_MOV            R9, R3   # 0x0636
L0638:  SETP_LT_NP       P0, R0, R4, R15   # 0x0638
        BRA_PRED         0, L066e   # 0x063c
        SETP_LT_NPI      P0, R0, R8, 1   # 0x0640
        SHLI             R2, R10, 16   # 0x0644
        SHRI             R5, R10, 16   # 0x0648
        ADD              R3, R2, R9, R0   # 0x064c
        OR               R6, R2, R9, R0   # 0x0650
        C_AND            R2, R9   # 0x0654
        C_ANDN           R6, R3   # 0x0656
        C_OR             R2, R6   # 0x0658
        SHRI             R2, R2, 31   # 0x065a
        C_ADD            R2, R5   # 0x065e
        C_OR             R2, R3   # 0x0660
        BRA_PRED         0, L07c0   # 0x0662
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0666
        BRA_PRED         0, L07c0   # 0x066a
L066e:  SETP_NE_NPI      P0, R0, R15, 0   # 0x066e
        BRA_PRED         4, L072e   # 0x0672
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0676
        BRA_PRED         0, L070a   # 0x067a
        SHLI             R2, R10, 16   # 0x067e
        SHRI             R5, R10, 16   # 0x0682
        ADD              R3, R2, R9, R0   # 0x0686
        OR               R6, R2, R9, R0   # 0x068a
        C_AND            R2, R9   # 0x068e
        C_ANDN           R6, R3   # 0x0690
        C_OR             R2, R6   # 0x0692
        SHRI             R2, R2, 31   # 0x0694
        C_ADD            R2, R5   # 0x0698
        C_OR             R2, R3   # 0x069a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x069c
        BRA_PRED         4, L070a   # 0x06a0
        LD_GLOBAL_IDX    R2, R13, R12, 0, 8   # 0x06a4
        LD_GLOBAL_IDX    R3, R13, R12, 0, 12   # 0x06a8
        SHRI             R5, R2, 16   # 0x06ac
        SHLI             R3, R3, 16   # 0x06b0
        C_AND            R2, R1   # 0x06b4
        C_OR             R3, R5   # 0x06b6
        LD_GLOBAL_IDX    R5, R10, R9, 0, 8   # 0x06b8
        LD_GLOBAL_IDX    R6, R10, R9, 0, 12   # 0x06bc
        SHRI             R7, R5, 16   # 0x06c0
        SHLI             R6, R6, 16   # 0x06c4
        C_AND            R5, R1   # 0x06c8
        C_OR             R6, R7   # 0x06ca
        SZ_GLOBAL_LD_U8  R7, R3, R2, 0, 1   # 0x06cc
        SZ_GLOBAL_ST_8   R7, R3, R2, 0, 0   # 0x06d0
        SZ_GLOBAL_LD_U8  R7, R6, R5, 0, 1   # 0x06d4
        SZ_GLOBAL_ST_8   R7, R6, R5, 0, 0   # 0x06d8
        SZ_GLOBAL_LD_U16 R2, R3, R2, 0, 2   # 0x06dc
        SZ_GLOBAL_LD_U16 R3, R6, R5, 0, 2   # 0x06e0
        SHLI             R2, R2, 16   # 0x06e4
        SHLI             R3, R3, 16   # 0x06e8
        SRAI             R2, R2, 16   # 0x06ec
        SRAI             R3, R3, 16   # 0x06f0
        SETP_LT_NP       P0, R0, R3, R2   # 0x06f4
        BRA_PRED         4, L070a   # 0x06f8
        LD_GLOBAL_IDX    R2, R10, R9, 0, 0   # 0x06fc
        LD_GLOBAL_IDX    R3, R10, R9, 0, 4   # 0x0700
        ADDI             R8, R8, -1   # 0x0704
        C_BRA            L073e   # 0x0708
L070a:  LD_GLOBAL_IDX    R3, R13, R12, 0, 0   # 0x070a
        LD_GLOBAL_IDX    R2, R13, R12, 0, 4   # 0x070e
        ADDI             R15, R15, -1   # 0x0712
        C_MOV            R11, R10   # 0x0716
        SHRI             R5, R3, 16   # 0x0718
        SHLI             R2, R2, 16   # 0x071c
        AND              R7, R3, R1, R0   # 0x0720
        C_MOV            R3, R9   # 0x0724
        C_OR             R2, R5   # 0x0726
        C_MOV            R5, R13   # 0x0728
        C_MOV            R6, R12   # 0x072a
        C_BRA            L0756   # 0x072c
L072e:  LD_GLOBAL_IDX    R2, R10, R9, 0, 0   # 0x072e
        LD_GLOBAL_IDX    R3, R10, R9, 0, 4   # 0x0732
        ADDI             R8, R8, -1   # 0x0736
        MOVI             R15, 0   # 0x073a
L073e:  SHRI             R5, R2, 16   # 0x073e
        SHLI             R3, R3, 16   # 0x0742
        OR               R11, R3, R5, R0   # 0x0746
        AND              R3, R2, R1, R0   # 0x074a
        C_MOV            R2, R13   # 0x074e
        C_MOV            R7, R12   # 0x0750
        C_MOV            R5, R10   # 0x0752
        C_MOV            R6, R9   # 0x0754
L0756:  SHLI             R9, R14, 16   # 0x0756
        SHRI             R12, R14, 16   # 0x075a
        ADD              R10, R9, R0, R0   # 0x075e
        OR               R13, R9, R0, R0   # 0x0762
        C_AND            R9, R0   # 0x0766
        C_ANDN           R13, R10   # 0x0768
        C_OR             R9, R13   # 0x076a
        SHRI             R9, R9, 31   # 0x076c
        C_ADD            R9, R12   # 0x0770
        C_OR             R9, R10   # 0x0772
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x0774
        BRA_PRED         0, L07b0   # 0x0778
        SHLI             R9, R5, 16   # 0x077c
        SHRI             R12, R5, 16   # 0x0780
        ADD              R10, R9, R6, R0   # 0x0784
        OR               R13, R9, R6, R0   # 0x0788
        C_AND            R9, R6   # 0x078c
        ST_GLOBAL_IDX    R10, R14, R0, 0, 0   # 0x078e
        C_ANDN           R13, R10   # 0x0792
        C_OR             R9, R13   # 0x0794
        SHRI             R9, R9, 31   # 0x0796
        C_ADD            R9, R12   # 0x079a
        ST_GLOBAL_IDX    R9, R14, R0, 0, 4   # 0x079c
        C_MOV            R13, R2   # 0x07a0
        C_MOV            R12, R7   # 0x07a2
        C_MOV            R10, R11   # 0x07a4
        C_MOV            R9, R3   # 0x07a6
        C_MOV            R14, R5   # 0x07a8
        C_MOV            R0, R6   # 0x07aa
        BRA              L0638   # 0x07ac
L07b0:  ST_LOCAL         R5, 16   # 0x07b0
        ST_LOCAL         R6, 12   # 0x07b4
        C_MOV            R14, R5   # 0x07b8
        C_MOV            R0, R6   # 0x07ba
        BRA              L0630   # 0x07bc
L07c0:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x07c0
        LD_LOCAL         R8, 24   # 0x07c4
        LD_LOCAL         R7, 20   # 0x07c8
        BRA_PRED         4, L05c6   # 0x07cc
        ST_GLOBAL_IDX    R4, R14, R0, 0, 0   # 0x07d0
        ST_GLOBAL_IDX    R4, R14, R0, 0, 4   # 0x07d4
        C_SHLI           R8, 1   # 0x07d8
        LD_LOCAL         R0, 28   # 0x07da
        SETP_NE_NPI      P0, R0, R0, 0   # 0x07de
        BRA_PRED         0, L05a2   # 0x07e2
        LD_LOCAL         R14, 44   # 0x07e6
        LD_LOCAL         R1, 16   # 0x07ea
        LD_LOCAL         R2, 12   # 0x07ee
        C_RET            224   # 0x07f2
        MOVI             R15, 1   # 0x07f4
        ST_LOCAL         R14, 48   # 0x07f8
        ST_LOCAL         R6, 52   # 0x07fc
        ST_LOCAL         R5, 56   # 0x0800
        ST_LOCAL         R3, 24   # 0x0804
        C_MOV            R0, R1   # 0x0808
        SETP_LT_U_NP     P0, R0, R15, R4   # 0x080a
        MOV_P            R15, 0, R4, R0, R0   # 0x080e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0812
        BRA_PRED         0, L0838   # 0x0816
        MOVI48           R7, 4294967295   # 0x081a
        MOVI             R3, 8   # 0x0820
L0824:  ADDI             R4, R7, 2   # 0x0824
        C_ADDI           R7, 1   # 0x0828
        C_MUL_LO         R4, R3   # 0x082a
        C_ADDI           R3, 8   # 0x082c
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x082e
        BRA_PRED         0, L0824   # 0x0832
        C_BRA            L083e   # 0x0836
L0838:  MOVI48           R7, 4294967295   # 0x0838
L083e:  LD_LOCAL         R0, 24   # 0x083e
        SHLI             R1, R2, 16   # 0x0842
        ST_LOCAL         R1, 60   # 0x0846
        SHRI             R4, R2, 16   # 0x084a
        C_ADD            R0, R1   # 0x084e
        C_NEG            R3, R0   # 0x0850
        ANDI             R5, R3, 3   # 0x0852
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0856
        ST_LOCAL         R4, 64   # 0x085a
        C_MOV            R3, R4   # 0x085e
        ADD              R4, R0, R5, R0   # 0x0860
        ADDI_P           R3, 0, R3, 1   # 0x0864
        ST_LOCAL         R5, 32   # 0x0868
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x086c
        MUL_LO           R0, R7, R7, R0   # 0x0870
        SHLI             R1, R0, 1   # 0x0874
        ADDI_P           R3, 0, R3, 1   # 0x0878
        SHRI             R0, R0, 31   # 0x087c
        ADD              R5, R4, R1, R0   # 0x0880
        ST_LOCAL         R1, 28   # 0x0884
        C_ADD            R0, R3   # 0x0888
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x088a
        ADDI_P           R0, 0, R0, 1   # 0x088e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0892
        BRA_PRED         0, L09fc   # 0x0896
        LD_LOCAL         R1, 24   # 0x089a
        ANDI             R14, R7, 1   # 0x089e
        MOVI             R4, 1   # 0x08a2
        MOVI48           R10, 4294901760   # 0x08a6
        ANDI             R9, R7, -2   # 0x08ac
        SHLI             R8, R7, 1   # 0x08b0
        MOVI             R12, 0   # 0x08b4
        C_NEG            R0, R1   # 0x08b8
        C_ANDI           R0, 3   # 0x08ba
        ADD              R11, R1, R0, R0   # 0x08bc
        LD_LOCAL         R0, 28   # 0x08c0
        ST_LOCAL         R7, 36   # 0x08c4
        ST_LOCAL         R14, 40   # 0x08c8
        ST_LOCAL         R8, 44   # 0x08cc
        ADD              R13, R11, R0, R0   # 0x08d0
        MOVI             R0, 0   # 0x08d4
L08d8:  SETP_EQ_NPI      P0, R0, R7, 1   # 0x08d8
        BRA_PRED         4, L08e6   # 0x08dc
        MOVI             R5, 0   # 0x08e0
        C_BRA            L09a2   # 0x08e4
L08e6:  ST_LOCAL         R12, 20   # 0x08e6
        ST_LOCAL         R0, 16   # 0x08ea
        SHLI             R0, R4, 1   # 0x08ee
        MOVI             R3, 0   # 0x08f2
        MOVI             R5, 0   # 0x08f6
        ST_LOCAL         R0, 12   # 0x08fa
L08fe:  ADD              R7, R4, R5, R0   # 0x08fe
        MOVI48           R8, 4294901760   # 0x0902
        C_MOV            R0, R9   # 0x0908
        LD_LOCAL         R1, 12   # 0x090a
        C_ADDI           R5, 2   # 0x090e
        MUL_LO           R9, R15, R7, R0   # 0x0910
        ADDI             R14, R7, 1   # 0x0914
        SRAI             R12, R9, 31   # 0x0918
        SHRI             R12, R12, 16   # 0x091c
        MADLO            R15, R15, R7, R12   # 0x0920
        ADD              R12, R13, R3, R0   # 0x0924
        C_AND            R15, R10   # 0x0928
        SUB              R15, R9, R15, R0   # 0x092a
        ADD              R9, R1, R3, R0   # 0x092e
        ADD              R1, R11, R3, R0   # 0x0932
        C_ADDI           R3, 4   # 0x0936
        C_ADD            R7, R15   # 0x0938
        ADD              R6, R9, R15, R0   # 0x093a
        SZ_GLOBAL_ST_16  R7, R2, R12, 0, 0   # 0x093e
        MUL_LO           R7, R15, R14, R0   # 0x0942
        ANDI             R6, R6, 255   # 0x0946
        SRAI             R10, R7, 31   # 0x094a
        SZ_GLOBAL_ST_16  R6, R2, R1, 0, 0   # 0x094e
        C_ADDI           R1, 2   # 0x0952
        SHRI             R6, R10, 16   # 0x0954
        ADDI             R10, R12, 2   # 0x0958
        MAD_ACC          R6, R15, R14   # 0x095c
        C_AND            R6, R8   # 0x095e
        SUB              R15, R7, R6, R0   # 0x0960
        ADD              R6, R14, R15, R0   # 0x0964
        ADD              R7, R9, R15, R0   # 0x0968
        C_MOV            R9, R0   # 0x096c
        SZ_GLOBAL_ST_16  R6, R2, R10, 0, 0   # 0x096e
        ADDI             R6, R7, 2   # 0x0972
        MOVI48           R10, 4294901760   # 0x0976
        ANDI             R6, R6, 255   # 0x097c
        SZ_GLOBAL_ST_16  R6, R2, R1, 0, 0   # 0x0980
        SETP_NE_NP       P0, R0, R9, R5   # 0x0984
        BRA_PRED         0, L08fe   # 0x0988
        LD_LOCAL         R7, 36   # 0x098c
        LD_LOCAL         R14, 40   # 0x0990
        LD_LOCAL         R8, 44   # 0x0994
        LD_LOCAL         R0, 16   # 0x0998
        LD_LOCAL         R12, 20   # 0x099c
        C_ADD            R4, R5   # 0x09a0
L09a2:  SETP_EQ_NPI      P0, R0, R14, 0   # 0x09a2
        BRA_PRED         0, L09ec   # 0x09a6
        MUL_LO           R3, R15, R4, R0   # 0x09aa
        MUL_LO           R1, R12, R7, R0   # 0x09ae
        SRAI             R6, R3, 31   # 0x09b2
        C_ADD            R1, R5   # 0x09b6
        LD_LOCAL         R5, 24   # 0x09b8
        SHRI             R6, R6, 16   # 0x09bc
        C_SHLI           R1, 1   # 0x09c0
        MAD_ACC          R6, R15, R4   # 0x09c2
        C_AND            R6, R10   # 0x09c4
        SUB              R15, R3, R6, R0   # 0x09c6
        LD_LOCAL         R6, 32   # 0x09ca
        ADD              R3, R15, R4, R0   # 0x09ce
        C_ADD            R5, R6   # 0x09d2
        C_ADD            R1, R5   # 0x09d4
        LD_LOCAL         R5, 28   # 0x09d6
        C_ADD            R5, R1   # 0x09da
        SZ_GLOBAL_ST_16  R3, R2, R5, 0, 0   # 0x09dc
        C_ADD            R3, R4   # 0x09e0
        C_ADDI           R4, 1   # 0x09e2
        ANDI             R3, R3, 255   # 0x09e4
        SZ_GLOBAL_ST_16  R3, R2, R1, 0, 0   # 0x09e8
L09ec:  C_ADDI           R12, 1   # 0x09ec
        C_ADD            R11, R8   # 0x09ee
        C_ADD            R13, R8   # 0x09f0
        C_ADD            R0, R7   # 0x09f2
        SETP_NE_NP       P0, R0, R12, R7   # 0x09f4
        BRA_PRED         0, L08d8   # 0x09f8
L09fc:  LD_LOCAL         R0, 24   # 0x09fc
        LD_LOCAL         R1, 32   # 0x0a00
        LD_LOCAL         R6, 60   # 0x0a04
        LD_LOCAL         R14, 64   # 0x0a08
        LD_LOCAL         R4, 52   # 0x0a0c
        LD_LOCAL         R5, 56   # 0x0a10
        C_ADD            R0, R1   # 0x0a14
        ADD              R1, R6, R0, R0   # 0x0a16
        OR               R2, R6, R0, R0   # 0x0a1a
        AND              R3, R6, R0, R0   # 0x0a1e
        C_ANDN           R2, R1   # 0x0a22
        ST_GLOBAL_IDX    R1, R5, R4, 0, 8   # 0x0a24
        C_OR             R2, R3   # 0x0a28
        SHRI             R2, R2, 31   # 0x0a2a
        C_ADD            R2, R14   # 0x0a2e
        ST_GLOBAL_IDX    R2, R5, R4, 0, 12   # 0x0a30
        LD_LOCAL         R15, 28   # 0x0a34
        C_ADD            R0, R15   # 0x0a38
        ADD              R1, R6, R0, R0   # 0x0a3a
        OR               R2, R6, R0, R0   # 0x0a3e
        AND              R3, R6, R0, R0   # 0x0a42
        C_ADD            R0, R15   # 0x0a46
        C_ANDN           R2, R1   # 0x0a48
        ST_GLOBAL_IDX    R1, R5, R4, 0, 16   # 0x0a4a
        ADD              R1, R6, R0, R0   # 0x0a4e
        C_OR             R2, R3   # 0x0a52
        C_NEG            R1, R1   # 0x0a54
        SHRI             R2, R2, 31   # 0x0a56
        C_ANDI           R1, 3   # 0x0a5a
        C_ADD            R2, R14   # 0x0a5c
        C_ADD            R0, R1   # 0x0a5e
        ST_GLOBAL_IDX    R2, R5, R4, 0, 20   # 0x0a60
        ADD              R1, R6, R0, R0   # 0x0a64
        OR               R2, R6, R0, R0   # 0x0a68
        C_AND            R0, R6   # 0x0a6c
        C_ANDN           R2, R1   # 0x0a6e
        ST_GLOBAL_IDX    R1, R5, R4, 0, 24   # 0x0a70
        C_OR             R0, R2   # 0x0a74
        SHRI             R0, R0, 31   # 0x0a76
        C_ADD            R0, R14   # 0x0a7a
        ST_GLOBAL_IDX    R0, R5, R4, 0, 28   # 0x0a7c
        ST_GLOBAL_IDX    R7, R5, R4, 0, 0   # 0x0a80
        LD_LOCAL         R14, 48   # 0x0a84
        C_MOV            R1, R7   # 0x0a88
        C_RET            224   # 0x0a8a
        ADDI             R5, R1, -1   # 0x0a8c
        ST_LOCAL         R14, 12   # 0x0a90
        ST_LOCAL         R1, 16   # 0x0a94
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0a98
        MOVI             R0, 0   # 0x0a9c
        BRA_PRED         0, L0ba4   # 0x0aa0
        MOVI             R9, 0   # 0x0aa4
        MOVI             R6, 65535   # 0x0aa8
        MOVI             R7, 2   # 0x0aac
        MOVI             R10, 0   # 0x0ab0
        MOVI             R8, 0   # 0x0ab4
L0ab8:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0ab8
        BRA_PRED         0, L0b2a   # 0x0abc
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0ac0
        BRA_PRED         0, L0b1a   # 0x0ac4
        ADD              R11, R4, R0, R0   # 0x0ac8
        MOVI             R12, 0   # 0x0acc
L0ad0:  ADD              R13, R12, R10, R0   # 0x0ad0
        SZ_GLOBAL_LD_U8  R14, R9, R13, 0, 0   # 0x0ad4
        ADD              R15, R11, R12, R0   # 0x0ad8
        ADDI             R1, R15, 1   # 0x0adc
        C_ADDI           R12, 4   # 0x0ae0
        SZ_GLOBAL_ST_8   R14, R3, R15, 0, 0   # 0x0ae2
        ADDI             R14, R13, 1   # 0x0ae6
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0aea
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0aee
        ADDI             R1, R13, 2   # 0x0af2
        ADDI             R14, R15, 2   # 0x0af6
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0afa
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0afe
        ADDI             R1, R13, 3   # 0x0b02
        ADDI             R14, R15, 3   # 0x0b06
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0b0a
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0b0e
        SETP_NE_NP       P0, R0, R8, R12   # 0x0b12
        BRA_PRED         0, L0ad0   # 0x0b16
L0b1a:  C_ADD            R0, R8   # 0x0b1a
        MOVI             R14, 44   # 0x0b1c
        ADD              R1, R0, R4, R0   # 0x0b20
        C_ADDI           R0, 1   # 0x0b24
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0b26
L0b2a:  C_ADDI           R2, 1   # 0x0b2a
        MOVI             R8, 4   # 0x0b2c
        ANDI             R10, R2, 7   # 0x0b30
        SETP_LT_NP       P0, R0, R8, R10   # 0x0b34
        BRA_PRED         0, L0b52   # 0x0b38
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0b3c
        MOVI             R9, 0   # 0x0b40
        BRA_PRED         0, L0b70   # 0x0b44
        MOVI             R8, 8   # 0x0b48
        MOVI             R9, 32   # 0x0b4c
        C_BRA            L0b70   # 0x0b50
L0b52:  ADDI             R1, R10, -5   # 0x0b52
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0b56
        BRA_PRED         0, L0b68   # 0x0b5a
        MOVI             R8, 8   # 0x0b5e
        MOVI             R9, 96   # 0x0b62
        C_BRA            L0b70   # 0x0b66
L0b68:  MOVI             R8, 8   # 0x0b68
        MOVI             R9, 64   # 0x0b6c
L0b70:  LD_GLOBAL        R14, R7, 28   # 0x0b70
        AND              R1, R2, R6, R0   # 0x0b74
        ANDI             R1, R1, 24   # 0x0b78
        C_ADD            R1, R9   # 0x0b7c
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0b7e
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0b82
        SHRI             R14, R15, 16   # 0x0b86
        SHLI             R1, R1, 16   # 0x0b8a
        AND              R10, R15, R6, R0   # 0x0b8e
        OR               R9, R1, R14, R0   # 0x0b92
        ADD              R1, R0, R8, R0   # 0x0b96
        C_ADDI           R1, 1   # 0x0b9a
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0b9c
        BRA_PRED         0, L0ab8   # 0x0ba0
L0ba4:  LD_LOCAL         R1, 16   # 0x0ba4
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0ba8
        BRA_PRED         0, L0c46   # 0x0bac
        SUB              R2, R1, R0, R0   # 0x0bb0
        ANDI             R5, R2, 7   # 0x0bb4
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0bb8
        C_MOV            R2, R0   # 0x0bbc
        BRA_PRED         0, L0bde   # 0x0bbe
        C_MOV            R2, R0   # 0x0bc2
        MOVI             R6, 0   # 0x0bc4
L0bc8:  ADD              R7, R4, R2, R0   # 0x0bc8
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0bcc
        ADDI             R5, R5, -1   # 0x0bd0
        C_ADDI           R2, 1   # 0x0bd4
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0bd6
        BRA_PRED         0, L0bc8   # 0x0bda
L0bde:  C_SUB            R0, R1   # 0x0bde
        MOVI48           R5, 4294967288   # 0x0be0
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0be6
        BRA_PRED         0, L0c46   # 0x0bea
        C_NEG            R0, R1   # 0x0bee
        ADDI             R1, R2, 7   # 0x0bf0
        MOVI             R2, 0   # 0x0bf4
L0bf8:  ADD              R5, R4, R1, R0   # 0x0bf8
        C_ADDI           R1, 8   # 0x0bfc
        ADDI             R6, R5, -7   # 0x0bfe
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c02
        ADDI             R6, R5, -6   # 0x0c06
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c0a
        ADDI             R6, R5, -5   # 0x0c0e
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c12
        ADDI             R6, R5, -4   # 0x0c16
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c1a
        ADDI             R6, R5, -3   # 0x0c1e
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c22
        ADDI             R6, R5, -2   # 0x0c26
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c2a
        ADDI             R6, R5, -1   # 0x0c2e
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c32
        ADD              R6, R0, R1, R0   # 0x0c36
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0c3a
        SETP_NE_NPI      P0, R0, R6, 7   # 0x0c3e
        BRA_PRED         0, L0bf8   # 0x0c42
L0c46:  LD_LOCAL         R14, 12   # 0x0c46
        C_RET            224   # 0x0c4a
        MOVI             R0, 32768   # 0x0c4c
        SHRI             R3, R1, 1   # 0x0c50
        ANDI             R5, R1, 128   # 0x0c54
        AND              R4, R1, R0, R0   # 0x0c58
        XOR              R0, R1, R2, R0   # 0x0c5c
        C_SHRI           R2, 1   # 0x0c60
        C_SHRI           R5, 7   # 0x0c62
        C_ANDI           R0, 1   # 0x0c64
        C_SHRI           R4, 15   # 0x0c66
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0c68
        MOVI48           R0, 4294942721   # 0x0c6c
        XOR              R6, R2, R0, R0   # 0x0c72
        MOV_P            R2, 0, R6, R0, R0   # 0x0c76
        SHRI             R6, R1, 2   # 0x0c7a
        C_XOR            R3, R2   # 0x0c7e
        C_SHRI           R2, 1   # 0x0c80
        C_ANDI           R3, 1   # 0x0c82
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0c84
        MOVI             R3, 32767   # 0x0c88
        C_AND            R2, R3   # 0x0c8c
        XOR              R7, R2, R0, R0   # 0x0c8e
        MOV_P            R2, 0, R7, R0, R0   # 0x0c92
        SHRI             R7, R1, 3   # 0x0c96
        C_XOR            R6, R2   # 0x0c9a
        C_SHRI           R2, 1   # 0x0c9c
        C_ANDI           R6, 1   # 0x0c9e
        C_AND            R2, R3   # 0x0ca0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0ca2
        XOR              R6, R2, R0, R0   # 0x0ca6
        MOV_P            R2, 0, R6, R0, R0   # 0x0caa
        XOR              R6, R7, R2, R0   # 0x0cae
        C_SHRI           R2, 1   # 0x0cb2
        SHRI             R7, R1, 4   # 0x0cb4
        C_ANDI           R6, 1   # 0x0cb8
        C_AND            R2, R3   # 0x0cba
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cbc
        XOR              R6, R2, R0, R0   # 0x0cc0
        MOV_P            R2, 0, R6, R0, R0   # 0x0cc4
        XOR              R6, R7, R2, R0   # 0x0cc8
        C_SHRI           R2, 1   # 0x0ccc
        SHRI             R7, R1, 5   # 0x0cce
        C_ANDI           R6, 1   # 0x0cd2
        C_AND            R2, R3   # 0x0cd4
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cd6
        XOR              R6, R2, R0, R0   # 0x0cda
        MOV_P            R2, 0, R6, R0, R0   # 0x0cde
        XOR              R6, R7, R2, R0   # 0x0ce2
        C_SHRI           R2, 1   # 0x0ce6
        SHRI             R7, R1, 6   # 0x0ce8
        C_ANDI           R6, 1   # 0x0cec
        C_AND            R2, R3   # 0x0cee
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cf0
        XOR              R6, R2, R0, R0   # 0x0cf4
        MOV_P            R2, 0, R6, R0, R0   # 0x0cf8
        XOR              R6, R7, R2, R0   # 0x0cfc
        C_SHRI           R2, 1   # 0x0d00
        C_ANDI           R6, 1   # 0x0d02
        C_AND            R2, R3   # 0x0d04
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0d06
        XOR              R6, R2, R0, R0   # 0x0d0a
        MOV_P            R2, 0, R6, R0, R0   # 0x0d0e
        ANDI             R6, R2, 1   # 0x0d12
        C_SHRI           R2, 1   # 0x0d16
        C_AND            R2, R3   # 0x0d18
        SETP_EQ_NP       P0, R0, R5, R6   # 0x0d1a
        SHRI             R6, R1, 9   # 0x0d1e
        XOR              R5, R2, R0, R0   # 0x0d22
        MOV_P            R5, 0, R2, R0, R0   # 0x0d26
        SHRI             R2, R1, 8   # 0x0d2a
        C_XOR            R2, R5   # 0x0d2e
        C_SHRI           R5, 1   # 0x0d30
        C_ANDI           R2, 1   # 0x0d32
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d34
        AND              R2, R5, R3, R0   # 0x0d38
        XOR              R5, R2, R0, R0   # 0x0d3c
        MOV_P            R2, 0, R5, R0, R0   # 0x0d40
        XOR              R5, R6, R2, R0   # 0x0d44
        C_SHRI           R2, 1   # 0x0d48
        SHRI             R6, R1, 10   # 0x0d4a
        C_ANDI           R5, 1   # 0x0d4e
        C_AND            R2, R3   # 0x0d50
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d52
        XOR              R5, R2, R0, R0   # 0x0d56
        MOV_P            R2, 0, R5, R0, R0   # 0x0d5a
        XOR              R5, R6, R2, R0   # 0x0d5e
        C_SHRI           R2, 1   # 0x0d62
        SHRI             R6, R1, 11   # 0x0d64
        C_ANDI           R5, 1   # 0x0d68
        C_AND            R2, R3   # 0x0d6a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d6c
        XOR              R5, R2, R0, R0   # 0x0d70
        MOV_P            R2, 0, R5, R0, R0   # 0x0d74
        XOR              R5, R6, R2, R0   # 0x0d78
        C_SHRI           R2, 1   # 0x0d7c
        SHRI             R6, R1, 12   # 0x0d7e
        C_ANDI           R5, 1   # 0x0d82
        C_AND            R2, R3   # 0x0d84
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d86
        XOR              R5, R2, R0, R0   # 0x0d8a
        MOV_P            R2, 0, R5, R0, R0   # 0x0d8e
        XOR              R5, R6, R2, R0   # 0x0d92
        C_SHRI           R2, 1   # 0x0d96
        SHRI             R6, R1, 13   # 0x0d98
        C_ANDI           R5, 1   # 0x0d9c
        C_AND            R2, R3   # 0x0d9e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0da0
        XOR              R5, R2, R0, R0   # 0x0da4
        MOV_P            R2, 0, R5, R0, R0   # 0x0da8
        XOR              R5, R6, R2, R0   # 0x0dac
        C_SHRI           R2, 1   # 0x0db0
        SHRI             R6, R1, 14   # 0x0db2
        C_ANDI           R5, 1   # 0x0db6
        C_AND            R2, R3   # 0x0db8
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0dba
        XOR              R5, R2, R0, R0   # 0x0dbe
        MOV_P            R2, 0, R5, R0, R0   # 0x0dc2
        XOR              R5, R6, R2, R0   # 0x0dc6
        C_SHRI           R2, 1   # 0x0dca
        C_ANDI           R5, 1   # 0x0dcc
        C_AND            R2, R3   # 0x0dce
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0dd0
        XOR              R5, R2, R0, R0   # 0x0dd4
        MOV_P            R2, 0, R5, R0, R0   # 0x0dd8
        ANDI             R5, R2, 1   # 0x0ddc
        C_SHRI           R2, 1   # 0x0de0
        C_AND            R2, R3   # 0x0de2
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0de4
        SHRI             R5, R1, 17   # 0x0de8
        XOR              R4, R2, R0, R0   # 0x0dec
        MOV_P            R4, 0, R2, R0, R0   # 0x0df0
        SHRI             R2, R1, 16   # 0x0df4
        C_XOR            R2, R4   # 0x0df8
        C_SHRI           R4, 1   # 0x0dfa
        C_ANDI           R2, 1   # 0x0dfc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0dfe
        AND              R2, R4, R3, R0   # 0x0e02
        XOR              R4, R2, R0, R0   # 0x0e06
        MOV_P            R2, 0, R4, R0, R0   # 0x0e0a
        XOR              R4, R5, R2, R0   # 0x0e0e
        C_SHRI           R2, 1   # 0x0e12
        SHRI             R5, R1, 18   # 0x0e14
        C_ANDI           R4, 1   # 0x0e18
        C_AND            R2, R3   # 0x0e1a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e1c
        XOR              R4, R2, R0, R0   # 0x0e20
        MOV_P            R2, 0, R4, R0, R0   # 0x0e24
        XOR              R4, R5, R2, R0   # 0x0e28
        C_SHRI           R2, 1   # 0x0e2c
        SHRI             R5, R1, 19   # 0x0e2e
        C_ANDI           R4, 1   # 0x0e32
        C_AND            R2, R3   # 0x0e34
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e36
        XOR              R4, R2, R0, R0   # 0x0e3a
        MOV_P            R2, 0, R4, R0, R0   # 0x0e3e
        XOR              R4, R5, R2, R0   # 0x0e42
        C_SHRI           R2, 1   # 0x0e46
        SHRI             R5, R1, 20   # 0x0e48
        C_ANDI           R4, 1   # 0x0e4c
        C_AND            R2, R3   # 0x0e4e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e50
        XOR              R4, R2, R0, R0   # 0x0e54
        MOV_P            R2, 0, R4, R0, R0   # 0x0e58
        XOR              R4, R5, R2, R0   # 0x0e5c
        C_SHRI           R2, 1   # 0x0e60
        SHRI             R5, R1, 21   # 0x0e62
        C_ANDI           R4, 1   # 0x0e66
        C_AND            R2, R3   # 0x0e68
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e6a
        XOR              R4, R2, R0, R0   # 0x0e6e
        MOV_P            R2, 0, R4, R0, R0   # 0x0e72
        XOR              R4, R5, R2, R0   # 0x0e76
        C_SHRI           R2, 1   # 0x0e7a
        SHRI             R5, R1, 22   # 0x0e7c
        C_ANDI           R4, 1   # 0x0e80
        C_AND            R2, R3   # 0x0e82
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e84
        XOR              R4, R2, R0, R0   # 0x0e88
        MOV_P            R2, 0, R4, R0, R0   # 0x0e8c
        XOR              R4, R5, R2, R0   # 0x0e90
        C_SHRI           R2, 1   # 0x0e94
        SHRI             R5, R1, 23   # 0x0e96
        C_ANDI           R4, 1   # 0x0e9a
        C_AND            R2, R3   # 0x0e9c
        C_ANDI           R5, 1   # 0x0e9e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ea0
        XOR              R4, R2, R0, R0   # 0x0ea4
        MOV_P            R2, 0, R4, R0, R0   # 0x0ea8
        ANDI             R4, R2, 1   # 0x0eac
        C_SHRI           R2, 1   # 0x0eb0
        C_AND            R2, R3   # 0x0eb2
        SETP_EQ_NP       P0, R0, R5, R4   # 0x0eb4
        SHRI             R5, R1, 25   # 0x0eb8
        XOR              R4, R2, R0, R0   # 0x0ebc
        MOV_P            R4, 0, R2, R0, R0   # 0x0ec0
        SHRI             R2, R1, 24   # 0x0ec4
        C_XOR            R2, R4   # 0x0ec8
        C_SHRI           R4, 1   # 0x0eca
        C_ANDI           R2, 1   # 0x0ecc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0ece
        AND              R2, R4, R3, R0   # 0x0ed2
        XOR              R4, R2, R0, R0   # 0x0ed6
        MOV_P            R2, 0, R4, R0, R0   # 0x0eda
        XOR              R4, R5, R2, R0   # 0x0ede
        C_SHRI           R2, 1   # 0x0ee2
        SHRI             R5, R1, 26   # 0x0ee4
        C_ANDI           R4, 1   # 0x0ee8
        C_AND            R2, R3   # 0x0eea
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0eec
        XOR              R4, R2, R0, R0   # 0x0ef0
        MOV_P            R2, 0, R4, R0, R0   # 0x0ef4
        XOR              R4, R5, R2, R0   # 0x0ef8
        C_SHRI           R2, 1   # 0x0efc
        SHRI             R5, R1, 27   # 0x0efe
        C_ANDI           R4, 1   # 0x0f02
        C_AND            R2, R3   # 0x0f04
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f06
        XOR              R4, R2, R0, R0   # 0x0f0a
        MOV_P            R2, 0, R4, R0, R0   # 0x0f0e
        XOR              R4, R5, R2, R0   # 0x0f12
        C_SHRI           R2, 1   # 0x0f16
        SHRI             R5, R1, 28   # 0x0f18
        C_ANDI           R4, 1   # 0x0f1c
        C_AND            R2, R3   # 0x0f1e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f20
        XOR              R4, R2, R0, R0   # 0x0f24
        MOV_P            R2, 0, R4, R0, R0   # 0x0f28
        XOR              R4, R5, R2, R0   # 0x0f2c
        C_SHRI           R2, 1   # 0x0f30
        SHRI             R5, R1, 29   # 0x0f32
        C_ANDI           R4, 1   # 0x0f36
        C_AND            R2, R3   # 0x0f38
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f3a
        XOR              R4, R2, R0, R0   # 0x0f3e
        MOV_P            R2, 0, R4, R0, R0   # 0x0f42
        XOR              R4, R5, R2, R0   # 0x0f46
        C_SHRI           R2, 1   # 0x0f4a
        SHRI             R5, R1, 30   # 0x0f4c
        SHRI             R1, R1, 31   # 0x0f50
        C_ANDI           R4, 1   # 0x0f54
        C_AND            R2, R3   # 0x0f56
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f58
        XOR              R4, R2, R0, R0   # 0x0f5c
        MOV_P            R2, 0, R4, R0, R0   # 0x0f60
        XOR              R4, R5, R2, R0   # 0x0f64
        C_SHRI           R2, 1   # 0x0f68
        C_ANDI           R4, 1   # 0x0f6a
        C_AND            R2, R3   # 0x0f6c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f6e
        C_XOR            R0, R2   # 0x0f72
        MOV_P            R2, 0, R0, R0, R0   # 0x0f74
        ANDI             R0, R2, 1   # 0x0f78
        C_SHRI           R2, 1   # 0x0f7c
        SETP_EQ_NP       P0, R0, R1, R0   # 0x0f7e
        AND              R0, R2, R3, R0   # 0x0f82
        MOVI             R1, 40961   # 0x0f86
        C_XOR            R1, R0   # 0x0f8a
        MOV_P            R1, 0, R0, R0, R0   # 0x0f8c
        C_RET            224   # 0x0f90
        MOVI             R15, 2   # 0x0f92
        LD_GLOBAL        R15, R15, 24   # 0x0f96
        SRD              R0, 3   # 0x0f9a
        ST_LOCAL         R8, 76   # 0x0f9c
        ST_LOCAL         R9, 80   # 0x0fa0
        ST_LOCAL         R10, 84   # 0x0fa4
        ST_LOCAL         R11, 88   # 0x0fa8
        ST_LOCAL         R12, 92   # 0x0fac
        ST_LOCAL         R13, 96   # 0x0fb0
        ST_LOCAL         R14, 64   # 0x0fb4
        ST_LOCAL         R6, 60   # 0x0fb8
        ST_LOCAL         R5, 68   # 0x0fbc
        ST_LOCAL         R4, 24   # 0x0fc0
        ST_LOCAL         R1, 56   # 0x0fc4
        MOVI             R1, 0   # 0x0fc8
        C_ADD            R15, R0   # 0x0fcc
        LD_GLOBAL        R0, R15, 32   # 0x0fce
        ST_LOCAL         R0, 72   # 0x0fd2
        MOVI             R0, 0   # 0x0fd6
        C_ST_GLOBAL      R1, R15   # 0x0fda
        ST_GLOBAL        R1, R15, 4   # 0x0fdc
        ST_GLOBAL        R1, R15, 8   # 0x0fe0
        ST_GLOBAL        R1, R15, 12   # 0x0fe4
        ST_GLOBAL        R1, R15, 16   # 0x0fe8
        ST_GLOBAL        R1, R15, 20   # 0x0fec
        ST_GLOBAL        R1, R15, 24   # 0x0ff0
        ST_LOCAL         R0, 40   # 0x0ff4
        ST_GLOBAL        R1, R15, 28   # 0x0ff8
        ST_LOCAL         R2, 12   # 0x0ffc
        SZ_GLOBAL_LD_U8  R0, R2, R3, 0, 0   # 0x1000
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1004
        MOVI             R1, 0   # 0x1008
        ST_LOCAL         R1, 32   # 0x100c
        ST_LOCAL         R1, 36   # 0x1010
        ST_LOCAL         R1, 44   # 0x1014
        ST_LOCAL         R1, 48   # 0x1018
        ST_LOCAL         R1, 28   # 0x101c
        ST_LOCAL         R1, 52   # 0x1020
        BRA_PRED         0, L12cc   # 0x1024
        MOVI             R2, 0   # 0x1028
        ST_LOCAL         R1, 40   # 0x102c
        ST_LOCAL         R1, 32   # 0x1030
        ST_LOCAL         R1, 36   # 0x1034
        ST_LOCAL         R1, 44   # 0x1038
        ST_LOCAL         R1, 48   # 0x103c
        ST_LOCAL         R1, 28   # 0x1040
        ST_LOCAL         R1, 52   # 0x1044
        MOVI             R13, 0   # 0x1048
        MOVI             R8, 0   # 0x104c
        ST_LOCAL         R2, 16   # 0x1050
        ST_LOCAL         R2, 20   # 0x1054
        C_MOV            R7, R0   # 0x1058
        C_MOV            R14, R3   # 0x105a
        MOVI             R6, 0   # 0x105c
        MOVI             R11, 0   # 0x1060
        MOVI             R10, 0   # 0x1064
        MOVI             R12, 0   # 0x1068
L106c:  ANDI             R4, R7, 255   # 0x106c
        SETP_NE_NPI      P0, R0, R4, 44   # 0x1070
        ADDI             R9, R14, 1   # 0x1074
        BRA_PRED         4, L129c   # 0x1078
        MOVI             R5, 3   # 0x107c
        SETP_LT_NP       P0, R0, R5, R12   # 0x1080
        BRA_PRED         4, L10f8   # 0x1084
        MOVI             R5, 5   # 0x1088
        SETP_LT_NP       P0, R0, R5, R12   # 0x108c
        BRA_PRED         0, L1130   # 0x1090
        SETP_EQ_NPI      P0, R0, R12, 4   # 0x1094
        BRA_PRED         0, L11b0   # 0x1098
        SETP_EQ_NPI      P0, R0, R12, 5   # 0x109c
        BRA_PRED         4, L1254   # 0x10a0
        ADDI             R5, R7, -58   # 0x10a4
        MOVI             R12, 1   # 0x10a8
        ANDI             R4, R7, 223   # 0x10ac
        MOVI             R7, 246   # 0x10b0
        ANDI             R5, R5, 255   # 0x10b4
        SETP_EQ_NPI      P0, R0, R4, 69   # 0x10b8
        ADDI             R4, R11, 1   # 0x10bc
        SETP_LT_U_NP     P1, R0, R5, R7   # 0x10c0
        LD_LOCAL         R5, 32   # 0x10c4
        MOVI             R7, 5   # 0x10c8
        MOV_P            R5, 1, R4, R0, R0   # 0x10cc
        MOV_P            R1, 1, R4, R0, R0   # 0x10d0
        MOV_P            R11, 1, R4, R0, R0   # 0x10d4
        SEL              R12, 1, R12, R7, R0   # 0x10d8
        MOV_P            R5, 0, R4, R0, R0   # 0x10dc
        ST_LOCAL         R5, 32   # 0x10e0
        MOV_P            R1, 0, R4, R0, R0   # 0x10e4
        MOV_P            R11, 0, R4, R0, R0   # 0x10e8
        MOVI             R4, 3   # 0x10ec
        MOV_P            R12, 0, R4, R0, R0   # 0x10f0
        BRA              L1254   # 0x10f4
L10f8:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x10f8
        BRA_PRED         0, L1172   # 0x10fc
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x1100
        BRA_PRED         0, L1222   # 0x1104
        SETP_EQ_NPI      P0, R0, R12, 3   # 0x1108
        BRA_PRED         4, L1254   # 0x110c
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x1110
        LD_LOCAL         R2, 12   # 0x1114
        BRA_PRED         0, L1124   # 0x1118
        SETP_NE_NPI      P0, R0, R4, 43   # 0x111c
        BRA_PRED         0, L1260   # 0x1120
L1124:  LD_LOCAL         R4, 44   # 0x1124
        MOVI             R12, 6   # 0x1128
        BRA              L1268   # 0x112c
L1130:  SETP_EQ_NPI      P0, R0, R12, 6   # 0x1130
        BRA_PRED         0, L11fe   # 0x1134
        SETP_EQ_NPI      P0, R0, R12, 7   # 0x1138
        BRA_PRED         4, L1254   # 0x113c
        ADDI             R4, R7, -58   # 0x1140
        MOVI             R5, 246   # 0x1144
        ANDI             R4, R4, 255   # 0x1148
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x114c
        LD_LOCAL         R5, 28   # 0x1150
        ADDI             R4, R10, 1   # 0x1154
        MOV_P            R5, 0, R4, R0, R0   # 0x1158
        ST_LOCAL         R5, 28   # 0x115c
        LD_LOCAL         R2, 16   # 0x1160
        MOV_P            R2, 0, R4, R0, R0   # 0x1164
        ST_LOCAL         R2, 16   # 0x1168
        MOV_P            R10, 0, R4, R0, R0   # 0x116c
        C_BRA            L1218   # 0x1170
L1172:  ADDI             R5, R7, -58   # 0x1172
        MOVI             R7, 245   # 0x1176
        MOVI             R12, 4   # 0x117a
        ANDI             R5, R5, 255   # 0x117e
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x1182
        BRA_PRED         0, L125a   # 0x1186
        SETP_EQ_NPI      P0, R0, R4, 43   # 0x118a
        LD_LOCAL         R2, 12   # 0x118e
        MOVI             R12, 2   # 0x1192
        BRA_PRED         0, L127e   # 0x1196
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x119a
        BRA_PRED         0, L127e   # 0x119e
        SETP_NE_NPI      P0, R0, R4, 46   # 0x11a2
        BRA_PRED         0, L1270   # 0x11a6
        MOVI             R12, 5   # 0x11aa
        C_BRA            L127e   # 0x11ae
L11b0:  ADDI             R5, R7, -58   # 0x11b0
        MOVI             R7, 246   # 0x11b4
        MOVI             R12, 4   # 0x11b8
        SETP_EQ_NPI      P0, R0, R4, 46   # 0x11bc
        ADDI             R4, R6, 1   # 0x11c0
        ANDI             R5, R5, 255   # 0x11c4
        SETP_LT_U_NP     P1, R0, R5, R7   # 0x11c8
        LD_LOCAL         R5, 36   # 0x11cc
        MOVI             R7, 1   # 0x11d0
        MOV_P            R5, 1, R4, R0, R0   # 0x11d4
        MOV_P            R13, 1, R4, R0, R0   # 0x11d8
        MOV_P            R6, 1, R4, R0, R0   # 0x11dc
        SEL              R12, 1, R7, R12, R0   # 0x11e0
        MOV_P            R5, 0, R4, R0, R0   # 0x11e4
        ST_LOCAL         R5, 36   # 0x11e8
        MOV_P            R13, 0, R4, R0, R0   # 0x11ec
        MOV_P            R6, 0, R4, R0, R0   # 0x11f0
        MOVI             R4, 5   # 0x11f4
        MOV_P            R12, 0, R4, R0, R0   # 0x11f8
        C_BRA            L1254   # 0x11fc
L11fe:  ADDI             R4, R7, -58   # 0x11fe
        MOVI             R5, 246   # 0x1202
        ANDI             R4, R4, 255   # 0x1206
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x120a
        LD_LOCAL         R4, 40   # 0x120e
        C_ADDI           R4, 1   # 0x1212
        ST_LOCAL         R4, 40   # 0x1214
L1218:  MOVI             R4, 1   # 0x1218
        MOVI             R5, 7   # 0x121c
        C_BRA            L1250   # 0x1220
L1222:  ADDI             R5, R7, -58   # 0x1222
        MOVI             R7, 246   # 0x1226
        ANDI             R5, R5, 255   # 0x122a
        SETP_LT_U_NP     P0, R0, R5, R7   # 0x122e
        SETP_EQ_NPI      P1, R0, R4, 46   # 0x1232
        LD_LOCAL         R4, 48   # 0x1236
        MOVI             R5, 1   # 0x123a
        C_ADDI           R4, 1   # 0x123e
        ST_LOCAL         R4, 48   # 0x1240
        MOVI             R4, 5   # 0x1244
        SEL              R4, 1, R4, R5, R0   # 0x1248
        MOVI             R5, 4   # 0x124c
L1250:  SEL              R12, 0, R4, R5, R0   # 0x1250
L1254:  LD_LOCAL         R2, 12   # 0x1254
        C_BRA            L1288   # 0x1258
L125a:  LD_LOCAL         R2, 12   # 0x125a
        C_BRA            L127e   # 0x125e
L1260:  LD_LOCAL         R4, 44   # 0x1260
        MOVI             R12, 1   # 0x1264
L1268:  C_ADDI           R4, 1   # 0x1268
        ST_LOCAL         R4, 44   # 0x126a
        C_BRA            L1288   # 0x126e
L1270:  C_ADDI           R10, 1   # 0x1270
        MOVI             R12, 1   # 0x1272
        ST_LOCAL         R10, 16   # 0x1276
        ST_LOCAL         R10, 28   # 0x127a
L127e:  C_ADDI           R8, 1   # 0x127e
        ST_LOCAL         R8, 20   # 0x1280
        ST_LOCAL         R8, 52   # 0x1284
L1288:  SZ_GLOBAL_LD_U8  R7, R2, R14, 0, 1   # 0x1288
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x128c
        BRA_PRED         0, L129c   # 0x1290
        SETP_EQ_NPI      P0, R0, R12, 1   # 0x1294
        BRA_PRED         4, L12c6   # 0x1298
L129c:  LD_GLOBAL_IDX    R4, R15, R12, 1, 0   # 0x129c
        C_ADDI           R4, 1   # 0x12a0
        ST_GLOBAL_IDX    R4, R15, R12, 1, 0   # 0x12a2
        MOVI             R12, 0   # 0x12a6
        LD_LOCAL         R2, 12   # 0x12aa
        SZ_GLOBAL_LD_U8  R7, R2, R9, 0, 0   # 0x12ae
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x12b2
        LD_LOCAL         R8, 20   # 0x12b6
        C_MOV            R6, R13   # 0x12ba
        C_MOV            R11, R1   # 0x12bc
        LD_LOCAL         R10, 16   # 0x12be
        BRA_PRED         0, L12cc   # 0x12c2
L12c6:  C_MOV            R14, R9   # 0x12c6
        BRA              L106c   # 0x12c8
L12cc:  LD_LOCAL         R4, 56   # 0x12cc
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x12d0
        LD_LOCAL         R1, 60   # 0x12d4
        ADD              R14, R3, R4, R0   # 0x12d8
        SHLI             R1, R1, 16   # 0x12dc
        ST_LOCAL         R1, 60   # 0x12e0
        LD_LOCAL         R7, 12   # 0x12e4
        SHLI             R6, R7, 16   # 0x12e8
        SHRI             R2, R7, 16   # 0x12ec
        BRA_PRED         0, L1374   # 0x12f0
        LD_LOCAL         R0, 60   # 0x12f4
        ADD              R4, R3, R6, R0   # 0x12f8
        C_MOV            R8, R3   # 0x12fc
        SRAI             R0, R0, 16   # 0x12fe
        C_ADD            R4, R0   # 0x1302
        ADD              R1, R0, R6, R0   # 0x1304
        C_NOT            R4, R4   # 0x1308
L130a:  SZ_GLOBAL_LD_U8  R5, R7, R8, 0, 0   # 0x130a
        SETP_EQ_NPI      P0, R0, R5, 44   # 0x130e
        BRA_PRED         0, L1320   # 0x1312
        LD_LOCAL         R9, 24   # 0x1316
        C_XOR            R5, R9   # 0x131a
        SZ_GLOBAL_ST_8   R5, R7, R8, 0, 0   # 0x131c
L1320:  ADD              R5, R0, R8, R0   # 0x1320
        ADD              R11, R6, R14, R0   # 0x1324
        OR               R12, R6, R14, R0   # 0x1328
        AND              R13, R6, R14, R0   # 0x132c
        C_ADD            R8, R1   # 0x1330
        OR               R9, R6, R5, R0   # 0x1332
        AND              R10, R6, R5, R0   # 0x1336
        C_ANDN           R12, R11   # 0x133a
        SETP_LT_U_NP     P0, R0, R8, R11   # 0x133c
        C_AND            R9, R4   # 0x1340
        C_OR             R12, R13   # 0x1342
        C_SUB            R4, R0   # 0x1344
        C_OR             R9, R10   # 0x1346
        SHRI             R12, R12, 31   # 0x1348
        SHRI             R9, R9, 31   # 0x134c
        ADD              R13, R2, R12, R0   # 0x1350
        ADD              R10, R2, R9, R0   # 0x1354
        SETP_EQ_NP       P1, R0, R9, R12   # 0x1358
        SETP_LT_U_NP     P2, R0, R10, R13   # 0x135c
        C_MOV            R8, R5   # 0x1360
        BRA_PRED         2, L136e   # 0x1362
        C_MOV            R8, R5   # 0x1366
        PAND             P0, 1, 0   # 0x1368
        BRA_PRED         4, L1370   # 0x136a
L136e:  C_BRA            L130a   # 0x136e
L1370:  SZ_GLOBAL_LD_U8  R0, R7, R3, 0, 0   # 0x1370
L1374:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x1374
        BRA_PRED         0, L15f0   # 0x1378
        LD_LOCAL         R11, 36   # 0x137c
        MOVI             R5, 0   # 0x1380
        ST_LOCAL         R11, 20   # 0x1384
        LD_LOCAL         R10, 32   # 0x1388
        C_MOV            R8, R10   # 0x138c
        LD_LOCAL         R1, 28   # 0x138e
        ST_LOCAL         R1, 16   # 0x1392
        C_MOV            R9, R3   # 0x1396
L1398:  ANDI             R4, R0, 255   # 0x1398
        SETP_NE_NPI      P0, R0, R4, 44   # 0x139c
        ADDI             R13, R9, 1   # 0x13a0
        BRA_PRED         4, L15c6   # 0x13a4
        MOVI             R12, 3   # 0x13a8
        SETP_LT_NP       P0, R0, R12, R5   # 0x13ac
        BRA_PRED         4, L1424   # 0x13b0
        MOVI             R12, 5   # 0x13b4
        SETP_LT_NP       P0, R0, R12, R5   # 0x13b8
        BRA_PRED         0, L1458   # 0x13bc
        SETP_EQ_NPI      P0, R0, R5, 4   # 0x13c0
        BRA_PRED         0, L14d4   # 0x13c4
        SETP_EQ_NPI      P0, R0, R5, 5   # 0x13c8
        BRA_PRED         4, L15b2   # 0x13cc
        ANDI             R4, R0, 223   # 0x13d0
        MOVI             R5, 246   # 0x13d4
        MOVI             R12, 1   # 0x13d8
        ADDI             R0, R0, -58   # 0x13dc
        ANDI             R0, R0, 255   # 0x13e0
        SETP_EQ_NPI      P0, R0, R4, 69   # 0x13e4
        ADDI             R4, R10, 1   # 0x13e8
        SETP_LT_U_NP     P1, R0, R0, R5   # 0x13ec
        LD_LOCAL         R0, 32   # 0x13f0
        MOVI             R5, 5   # 0x13f4
        MOV_P            R0, 1, R4, R0, R0   # 0x13f8
        MOV_P            R8, 1, R4, R0, R0   # 0x13fc
        MOV_P            R10, 1, R4, R0, R0   # 0x1400
        SEL              R5, 1, R12, R5, R0   # 0x1404
        MOV_P            R0, 0, R4, R0, R0   # 0x1408
        ST_LOCAL         R0, 32   # 0x140c
        MOVI             R0, 3   # 0x1410
        MOV_P            R8, 0, R4, R0, R0   # 0x1414
        MOV_P            R10, 0, R4, R0, R0   # 0x1418
        MOV_P            R5, 0, R0, R0, R0   # 0x141c
        BRA              L15b2   # 0x1420
L1424:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x1424
        BRA_PRED         0, L149a   # 0x1428
        SETP_EQ_NPI      P0, R0, R5, 2   # 0x142c
        BRA_PRED         0, L1556   # 0x1430
        SETP_EQ_NPI      P0, R0, R5, 3   # 0x1434
        BRA_PRED         4, L15b2   # 0x1438
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x143c
        BRA_PRED         0, L144c   # 0x1440
        SETP_NE_NPI      P0, R0, R4, 43   # 0x1444
        BRA_PRED         0, L158a   # 0x1448
L144c:  LD_LOCAL         R0, 44   # 0x144c
        MOVI             R5, 6   # 0x1450
        BRA              L1592   # 0x1454
L1458:  SETP_EQ_NPI      P0, R0, R5, 6   # 0x1458
        BRA_PRED         0, L1532   # 0x145c
        SETP_EQ_NPI      P0, R0, R5, 7   # 0x1460
        BRA_PRED         4, L15b2   # 0x1464
        ADDI             R0, R0, -58   # 0x1468
        MOVI             R4, 246   # 0x146c
        ANDI             R0, R0, 255   # 0x1470
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x1474
        LD_LOCAL         R4, 28   # 0x1478
        ADDI             R0, R1, 1   # 0x147c
        MOV_P            R4, 0, R0, R0, R0   # 0x1480
        ST_LOCAL         R4, 28   # 0x1484
        LD_LOCAL         R4, 16   # 0x1488
        MOV_P            R4, 0, R0, R0, R0   # 0x148c
        ST_LOCAL         R4, 16   # 0x1490
        MOV_P            R1, 0, R0, R0, R0   # 0x1494
        C_BRA            L154c   # 0x1498
L149a:  ADDI             R0, R0, -58   # 0x149a
        MOVI             R5, 245   # 0x149e
        ANDI             R0, R0, 255   # 0x14a2
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x14a6
        MOVI             R5, 4   # 0x14aa
        BRA_PRED         0, L15a8   # 0x14ae
        SETP_EQ_NPI      P0, R0, R4, 43   # 0x14b2
        MOVI             R5, 2   # 0x14b6
        BRA_PRED         0, L15a8   # 0x14ba
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x14be
        BRA_PRED         0, L15a8   # 0x14c2
        SETP_NE_NPI      P0, R0, R4, 46   # 0x14c6
        BRA_PRED         0, L159a   # 0x14ca
        MOVI             R5, 5   # 0x14ce
        C_BRA            L15a8   # 0x14d2
L14d4:  ADDI             R0, R0, -58   # 0x14d4
        MOVI             R5, 246   # 0x14d8
        MOVI             R12, 4   # 0x14dc
        SETP_EQ_NPI      P0, R0, R4, 46   # 0x14e0
        ADDI             R4, R11, 1   # 0x14e4
        ANDI             R0, R0, 255   # 0x14e8
        SETP_LT_U_NP     P1, R0, R0, R5   # 0x14ec
        LD_LOCAL         R0, 36   # 0x14f0
        MOVI             R5, 1   # 0x14f4
        MOV_P            R0, 1, R4, R0, R0   # 0x14f8
        C_MOV            R7, R8   # 0x14fc
        LD_LOCAL         R8, 20   # 0x14fe
        MOV_P            R8, 1, R4, R0, R0   # 0x1502
        MOV_P            R11, 1, R4, R0, R0   # 0x1506
        SEL              R5, 1, R5, R12, R0   # 0x150a
        MOV_P            R0, 0, R4, R0, R0   # 0x150e
        ST_LOCAL         R0, 36   # 0x1512
        MOV_P            R8, 0, R4, R0, R0   # 0x1516
        MOVI             R0, 5   # 0x151a
        ST_LOCAL         R8, 20   # 0x151e
        C_MOV            R8, R7   # 0x1522
        LD_LOCAL         R7, 12   # 0x1524
        MOV_P            R11, 0, R4, R0, R0   # 0x1528
        MOV_P            R5, 0, R0, R0, R0   # 0x152c
        C_BRA            L15b2   # 0x1530
L1532:  ADDI             R0, R0, -58   # 0x1532
        MOVI             R4, 246   # 0x1536
        ANDI             R0, R0, 255   # 0x153a
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x153e
        LD_LOCAL         R0, 40   # 0x1542
        C_ADDI           R0, 1   # 0x1546
        ST_LOCAL         R0, 40   # 0x1548
L154c:  MOVI             R0, 1   # 0x154c
        MOVI             R4, 7   # 0x1550
        C_BRA            L1584   # 0x1554
L1556:  ADDI             R0, R0, -58   # 0x1556
        MOVI             R5, 246   # 0x155a
        ANDI             R0, R0, 255   # 0x155e
        SETP_LT_U_NP     P0, R0, R0, R5   # 0x1562
        SETP_EQ_NPI      P1, R0, R4, 46   # 0x1566
        LD_LOCAL         R0, 48   # 0x156a
        MOVI             R4, 1   # 0x156e
        C_ADDI           R0, 1   # 0x1572
        ST_LOCAL         R0, 48   # 0x1574
        MOVI             R0, 5   # 0x1578
        SEL              R0, 1, R0, R4, R0   # 0x157c
        MOVI             R4, 4   # 0x1580
L1584:  SEL              R5, 0, R0, R4, R0   # 0x1584
        C_BRA            L15b2   # 0x1588
L158a:  LD_LOCAL         R0, 44   # 0x158a
        MOVI             R5, 1   # 0x158e
L1592:  C_ADDI           R0, 1   # 0x1592
        ST_LOCAL         R0, 44   # 0x1594
        C_BRA            L15b2   # 0x1598
L159a:  C_ADDI           R1, 1   # 0x159a
        MOVI             R5, 1   # 0x159c
        ST_LOCAL         R1, 16   # 0x15a0
        ST_LOCAL         R1, 28   # 0x15a4
L15a8:  LD_LOCAL         R0, 52   # 0x15a8
        C_ADDI           R0, 1   # 0x15ac
        ST_LOCAL         R0, 52   # 0x15ae
L15b2:  SZ_GLOBAL_LD_U8  R0, R7, R9, 0, 1   # 0x15b2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x15b6
        BRA_PRED         0, L15c6   # 0x15ba
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x15be
        BRA_PRED         4, L15ea   # 0x15c2
L15c6:  LD_GLOBAL_IDX    R0, R15, R5, 1, 0   # 0x15c6
        C_ADDI           R0, 1   # 0x15ca
        ST_GLOBAL_IDX    R0, R15, R5, 1, 0   # 0x15cc
        MOVI             R5, 0   # 0x15d0
        SZ_GLOBAL_LD_U8  R0, R7, R13, 0, 0   # 0x15d4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x15d8
        LD_LOCAL         R11, 20   # 0x15dc
        C_MOV            R10, R8   # 0x15e0
        LD_LOCAL         R1, 16   # 0x15e2
        BRA_PRED         0, L15f0   # 0x15e6
L15ea:  C_MOV            R9, R13   # 0x15ea
        BRA              L1398   # 0x15ec
L15f0:  LD_LOCAL         R0, 56   # 0x15f0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x15f4
        LD_LOCAL         R13, 68   # 0x15f8
        BRA_PRED         0, L1676   # 0x15fc
        LD_LOCAL         R0, 60   # 0x1600
        ADD              R4, R3, R6, R0   # 0x1604
        SRAI             R0, R0, 16   # 0x1608
        C_ADD            R4, R0   # 0x160c
        ADD              R1, R0, R6, R0   # 0x160e
        C_NOT            R4, R4   # 0x1612
L1614:  SZ_GLOBAL_LD_U8  R5, R7, R3, 0, 0   # 0x1614
        SETP_EQ_NPI      P0, R0, R5, 44   # 0x1618
        BRA_PRED         0, L1626   # 0x161c
        C_XOR            R5, R13   # 0x1620
        SZ_GLOBAL_ST_8   R5, R7, R3, 0, 0   # 0x1622
L1626:  ADD              R5, R0, R3, R0   # 0x1626
        ADD              R10, R6, R14, R0   # 0x162a
        OR               R11, R6, R14, R0   # 0x162e
        AND              R12, R6, R14, R0   # 0x1632
        C_ADD            R3, R1   # 0x1636
        OR               R8, R6, R5, R0   # 0x1638
        AND              R9, R6, R5, R0   # 0x163c
        C_ANDN           R11, R10   # 0x1640
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x1642
        C_AND            R8, R4   # 0x1646
        C_OR             R11, R12   # 0x1648
        C_SUB            R4, R0   # 0x164a
        C_OR             R8, R9   # 0x164c
        SHRI             R11, R11, 31   # 0x164e
        SHRI             R8, R8, 31   # 0x1652
        ADD              R12, R2, R11, R0   # 0x1656
        ADD              R9, R2, R8, R0   # 0x165a
        SETP_EQ_NP       P1, R0, R8, R11   # 0x165e
        SETP_LT_U_NP     P2, R0, R9, R12   # 0x1662
        C_MOV            R3, R5   # 0x1666
        BRA_PRED         2, L1674   # 0x1668
        C_MOV            R3, R5   # 0x166c
        PAND             P0, 1, 0   # 0x166e
        BRA_PRED         4, L1676   # 0x1670
L1674:  C_BRA            L1614   # 0x1674
L1676:  C_LD_GLOBAL      R1, R15   # 0x1676
        LD_LOCAL         R2, 72   # 0x1678
        MOVI             R0, 65535   # 0x167c
        C_AND            R2, R0   # 0x1680
        CALL             R14, 129763   # 0x1682
        MOVI             R15, 2   # 0x1686
        LD_GLOBAL        R15, R15, 24   # 0x168a
        SRD              R3, 3   # 0x168e
        C_MOV            R2, R1   # 0x1690
        LD_LOCAL         R1, 52   # 0x1692
        C_ADD            R15, R3   # 0x1696
        CALL             R14, 129752   # 0x1698
        MOVI             R15, 2   # 0x169c
        LD_GLOBAL        R15, R15, 24   # 0x16a0
        SRD              R3, 3   # 0x16a4
        C_MOV            R2, R1   # 0x16a6
        C_ADD            R15, R3   # 0x16a8
        LD_GLOBAL        R1, R15, 4   # 0x16aa
        CALL             R14, 129741   # 0x16ae
        MOVI             R15, 2   # 0x16b2
        LD_GLOBAL        R15, R15, 24   # 0x16b6
        SRD              R3, 3   # 0x16ba
        C_MOV            R2, R1   # 0x16bc
        LD_LOCAL         R1, 28   # 0x16be
        C_ADD            R15, R3   # 0x16c2
        CALL             R14, 129730   # 0x16c4
        MOVI             R15, 2   # 0x16c8
        LD_GLOBAL        R15, R15, 24   # 0x16cc
        SRD              R3, 3   # 0x16d0
        C_MOV            R2, R1   # 0x16d2
        C_ADD            R15, R3   # 0x16d4
        LD_GLOBAL        R1, R15, 8   # 0x16d6
        CALL             R14, 129719   # 0x16da
        MOVI             R15, 2   # 0x16de
        LD_GLOBAL        R15, R15, 24   # 0x16e2
        SRD              R3, 3   # 0x16e6
        C_MOV            R2, R1   # 0x16e8
        LD_LOCAL         R1, 48   # 0x16ea
        C_ADD            R15, R3   # 0x16ee
        CALL             R14, 129708   # 0x16f0
        MOVI             R15, 2   # 0x16f4
        LD_GLOBAL        R15, R15, 24   # 0x16f8
        SRD              R3, 3   # 0x16fc
        C_MOV            R2, R1   # 0x16fe
        C_ADD            R15, R3   # 0x1700
        LD_GLOBAL        R1, R15, 12   # 0x1702
        CALL             R14, 129697   # 0x1706
        MOVI             R15, 2   # 0x170a
        LD_GLOBAL        R15, R15, 24   # 0x170e
        SRD              R3, 3   # 0x1712
        C_MOV            R2, R1   # 0x1714
        LD_LOCAL         R1, 44   # 0x1716
        C_ADD            R15, R3   # 0x171a
        CALL             R14, 129686   # 0x171c
        MOVI             R15, 2   # 0x1720
        LD_GLOBAL        R15, R15, 24   # 0x1724
        SRD              R3, 3   # 0x1728
        C_MOV            R2, R1   # 0x172a
        C_ADD            R15, R3   # 0x172c
        LD_GLOBAL        R1, R15, 16   # 0x172e
        CALL             R14, 129675   # 0x1732
        MOVI             R15, 2   # 0x1736
        LD_GLOBAL        R15, R15, 24   # 0x173a
        SRD              R3, 3   # 0x173e
        C_MOV            R2, R1   # 0x1740
        LD_LOCAL         R1, 36   # 0x1742
        C_ADD            R15, R3   # 0x1746
        CALL             R14, 129664   # 0x1748
        MOVI             R15, 2   # 0x174c
        LD_GLOBAL        R15, R15, 24   # 0x1750
        SRD              R3, 3   # 0x1754
        C_MOV            R2, R1   # 0x1756
        C_ADD            R15, R3   # 0x1758
        LD_GLOBAL        R1, R15, 20   # 0x175a
        CALL             R14, 129653   # 0x175e
        MOVI             R15, 2   # 0x1762
        LD_GLOBAL        R15, R15, 24   # 0x1766
        SRD              R3, 3   # 0x176a
        C_MOV            R2, R1   # 0x176c
        LD_LOCAL         R1, 32   # 0x176e
        C_ADD            R15, R3   # 0x1772
        CALL             R14, 129642   # 0x1774
        MOVI             R15, 2   # 0x1778
        LD_GLOBAL        R15, R15, 24   # 0x177c
        SRD              R3, 3   # 0x1780
        C_MOV            R2, R1   # 0x1782
        C_ADD            R15, R3   # 0x1784
        LD_GLOBAL        R1, R15, 24   # 0x1786
        CALL             R14, 129631   # 0x178a
        MOVI             R15, 2   # 0x178e
        LD_GLOBAL        R15, R15, 24   # 0x1792
        SRD              R3, 3   # 0x1796
        C_MOV            R2, R1   # 0x1798
        LD_LOCAL         R1, 40   # 0x179a
        C_ADD            R15, R3   # 0x179e
        CALL             R14, 129620   # 0x17a0
        MOVI             R15, 2   # 0x17a4
        LD_GLOBAL        R15, R15, 24   # 0x17a8
        SRD              R3, 3   # 0x17ac
        C_MOV            R2, R1   # 0x17ae
        C_ADD            R15, R3   # 0x17b0
        LD_GLOBAL        R1, R15, 28   # 0x17b2
        CALL             R14, 129609   # 0x17b6
        MOVI             R15, 2   # 0x17ba
        LD_GLOBAL        R15, R15, 24   # 0x17be
        SRD              R3, 3   # 0x17c2
        C_MOV            R2, R1   # 0x17c4
        MOVI             R1, 0   # 0x17c6
        C_ADD            R15, R3   # 0x17ca
        CALL             R14, 129598   # 0x17cc
        MOVI             R15, 2   # 0x17d0
        LD_GLOBAL        R15, R15, 24   # 0x17d4
        SRD              R3, 3   # 0x17d8
        LD_LOCAL         R14, 64   # 0x17da
        LD_LOCAL         R13, 96   # 0x17de
        LD_LOCAL         R12, 92   # 0x17e2
        LD_LOCAL         R11, 88   # 0x17e6
        LD_LOCAL         R10, 84   # 0x17ea
        LD_LOCAL         R9, 80   # 0x17ee
        LD_LOCAL         R8, 76   # 0x17f2
        C_ADD            R15, R3   # 0x17f6
        C_RET            224   # 0x17f8
        XOR              R3, R2, R1, R0   # 0x17fa
        MOVI             R0, 32768   # 0x17fe
        C_SHRI           R2, 1   # 0x1802
        SHRI             R4, R1, 1   # 0x1804
        ANDI             R5, R1, 128   # 0x1808
        C_AND            R0, R1   # 0x180c
        C_ANDI           R3, 1   # 0x180e
        C_SHRI           R5, 7   # 0x1810
        C_SHRI           R0, 15   # 0x1812
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1814
        MOVI48           R3, 4294942721   # 0x1818
        XOR              R6, R2, R3, R0   # 0x181e
        MOV_P            R2, 0, R6, R0, R0   # 0x1822
        SHRI             R6, R1, 2   # 0x1826
        C_XOR            R4, R2   # 0x182a
        C_SHRI           R2, 1   # 0x182c
        C_ANDI           R4, 1   # 0x182e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1830
        MOVI             R4, 32767   # 0x1834
        C_AND            R2, R4   # 0x1838
        XOR              R7, R2, R3, R0   # 0x183a
        MOV_P            R2, 0, R7, R0, R0   # 0x183e
        SHRI             R7, R1, 3   # 0x1842
        C_XOR            R6, R2   # 0x1846
        C_SHRI           R2, 1   # 0x1848
        C_ANDI           R6, 1   # 0x184a
        C_AND            R2, R4   # 0x184c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x184e
        XOR              R6, R2, R3, R0   # 0x1852
        MOV_P            R2, 0, R6, R0, R0   # 0x1856
        XOR              R6, R7, R2, R0   # 0x185a
        C_SHRI           R2, 1   # 0x185e
        SHRI             R7, R1, 4   # 0x1860
        C_ANDI           R6, 1   # 0x1864
        C_AND            R2, R4   # 0x1866
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1868
        XOR              R6, R2, R3, R0   # 0x186c
        MOV_P            R2, 0, R6, R0, R0   # 0x1870
        XOR              R6, R7, R2, R0   # 0x1874
        C_SHRI           R2, 1   # 0x1878
        SHRI             R7, R1, 5   # 0x187a
        C_ANDI           R6, 1   # 0x187e
        C_AND            R2, R4   # 0x1880
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1882
        XOR              R6, R2, R3, R0   # 0x1886
        MOV_P            R2, 0, R6, R0, R0   # 0x188a
        XOR              R6, R7, R2, R0   # 0x188e
        C_SHRI           R2, 1   # 0x1892
        SHRI             R7, R1, 6   # 0x1894
        C_ANDI           R6, 1   # 0x1898
        C_AND            R2, R4   # 0x189a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x189c
        XOR              R6, R2, R3, R0   # 0x18a0
        MOV_P            R2, 0, R6, R0, R0   # 0x18a4
        XOR              R6, R7, R2, R0   # 0x18a8
        C_SHRI           R2, 1   # 0x18ac
        C_ANDI           R6, 1   # 0x18ae
        C_AND            R2, R4   # 0x18b0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x18b2
        XOR              R6, R2, R3, R0   # 0x18b6
        MOV_P            R2, 0, R6, R0, R0   # 0x18ba
        ANDI             R6, R2, 1   # 0x18be
        C_SHRI           R2, 1   # 0x18c2
        C_AND            R2, R4   # 0x18c4
        SETP_EQ_NP       P0, R0, R5, R6   # 0x18c6
        SHRI             R6, R1, 9   # 0x18ca
        XOR              R5, R2, R3, R0   # 0x18ce
        MOV_P            R5, 0, R2, R0, R0   # 0x18d2
        SHRI             R2, R1, 8   # 0x18d6
        C_XOR            R2, R5   # 0x18da
        C_SHRI           R5, 1   # 0x18dc
        C_ANDI           R2, 1   # 0x18de
        SETP_NE_NPI      P0, R0, R2, 0   # 0x18e0
        AND              R2, R5, R4, R0   # 0x18e4
        XOR              R5, R2, R3, R0   # 0x18e8
        MOV_P            R2, 0, R5, R0, R0   # 0x18ec
        XOR              R5, R6, R2, R0   # 0x18f0
        C_SHRI           R2, 1   # 0x18f4
        SHRI             R6, R1, 10   # 0x18f6
        C_ANDI           R5, 1   # 0x18fa
        C_AND            R2, R4   # 0x18fc
        SETP_NE_NPI      P0, R0, R5, 0   # 0x18fe
        XOR              R5, R2, R3, R0   # 0x1902
        MOV_P            R2, 0, R5, R0, R0   # 0x1906
        XOR              R5, R6, R2, R0   # 0x190a
        C_SHRI           R2, 1   # 0x190e
        SHRI             R6, R1, 11   # 0x1910
        C_ANDI           R5, 1   # 0x1914
        C_AND            R2, R4   # 0x1916
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1918
        XOR              R5, R2, R3, R0   # 0x191c
        MOV_P            R2, 0, R5, R0, R0   # 0x1920
        XOR              R5, R6, R2, R0   # 0x1924
        C_SHRI           R2, 1   # 0x1928
        SHRI             R6, R1, 12   # 0x192a
        C_ANDI           R5, 1   # 0x192e
        C_AND            R2, R4   # 0x1930
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1932
        XOR              R5, R2, R3, R0   # 0x1936
        MOV_P            R2, 0, R5, R0, R0   # 0x193a
        XOR              R5, R6, R2, R0   # 0x193e
        C_SHRI           R2, 1   # 0x1942
        SHRI             R6, R1, 13   # 0x1944
        C_SHRI           R1, 14   # 0x1948
        C_ANDI           R5, 1   # 0x194a
        C_AND            R2, R4   # 0x194c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x194e
        XOR              R5, R2, R3, R0   # 0x1952
        MOV_P            R2, 0, R5, R0, R0   # 0x1956
        XOR              R5, R6, R2, R0   # 0x195a
        C_SHRI           R2, 1   # 0x195e
        C_ANDI           R5, 1   # 0x1960
        C_AND            R2, R4   # 0x1962
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1964
        XOR              R5, R2, R3, R0   # 0x1968
        MOV_P            R2, 0, R5, R0, R0   # 0x196c
        C_XOR            R1, R2   # 0x1970
        C_SHRI           R2, 1   # 0x1972
        C_ANDI           R1, 1   # 0x1974
        SETP_NE_NPI      P0, R0, R1, 0   # 0x1976
        AND              R1, R2, R4, R0   # 0x197a
        XOR              R2, R1, R3, R0   # 0x197e
        MOV_P            R1, 0, R2, R0, R0   # 0x1982
        ANDI             R2, R1, 1   # 0x1986
        C_SHRI           R1, 1   # 0x198a
        SETP_EQ_NP       P0, R0, R0, R2   # 0x198c
        AND              R0, R1, R4, R0   # 0x1990
        MOVI             R1, 40961   # 0x1994
        C_XOR            R1, R0   # 0x1998
        MOV_P            R1, 0, R0, R0, R0   # 0x199a
        C_RET            224   # 0x199e
        ST_LOCAL         R8, 76   # 0x19a0
        ST_LOCAL         R9, 80   # 0x19a4
        ST_LOCAL         R10, 84   # 0x19a8
        ST_LOCAL         R11, 88   # 0x19ac
        ST_LOCAL         R12, 92   # 0x19b0
        ST_LOCAL         R13, 96   # 0x19b4
        ST_LOCAL         R14, 60   # 0x19b8
        ST_LOCAL         R4, 64   # 0x19bc
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x19c0
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x19c4
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x19c8
        MOVI             R14, 65535   # 0x19cc
        SHLI             R4, R4, 16   # 0x19d0
        SHRI             R5, R6, 16   # 0x19d4
        ANDI             R10, R0, -2   # 0x19d8
        OR               R7, R4, R5, R0   # 0x19dc
        AND              R4, R6, R14, R0   # 0x19e0
        ST_LOCAL         R4, 16   # 0x19e4
        LD_GLOBAL_IDX    R6, R1, R2, 0, 8   # 0x19e8
        LD_GLOBAL_IDX    R4, R1, R2, 0, 12   # 0x19ec
        SHLI             R4, R4, 16   # 0x19f0
        SHRI             R5, R6, 16   # 0x19f4
        C_OR             R4, R5   # 0x19f8
        AND              R5, R6, R14, R0   # 0x19fa
        C_MOV            R14, R7   # 0x19fe
        LD_GLOBAL_IDX    R6, R1, R2, 0, 16   # 0x1a00
        LD_GLOBAL_IDX    R1, R1, R2, 0, 20   # 0x1a04
        ANDI             R7, R0, -4   # 0x1a08
        SHRI             R2, R6, 16   # 0x1a0c
        SHLI             R1, R1, 16   # 0x1a10
        ST_LOCAL         R6, 36   # 0x1a14
        MOVI             R6, 0   # 0x1a18
        ST_LOCAL         R2, 52   # 0x1a1c
        ST_LOCAL         R1, 72   # 0x1a20
        ORI              R1, R3, -4096   # 0x1a24
        ST_LOCAL         R3, 56   # 0x1a28
        ST_LOCAL         R1, 20   # 0x1a2c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1a30
        MOVI             R1, 0   # 0x1a34
        ST_LOCAL         R1, 44   # 0x1a38
        ADDI             R1, R0, -1   # 0x1a3c
        ST_LOCAL         R1, 24   # 0x1a40
        ANDI             R1, R0, 1   # 0x1a44
        ST_LOCAL         R1, 28   # 0x1a48
        ST_LOCAL         R14, 12   # 0x1a4c
        ST_LOCAL         R7, 40   # 0x1a50
        ST_LOCAL         R0, 48   # 0x1a54
        BRA_PRED         0, L1cee   # 0x1a58
        LD_LOCAL         R6, 56   # 0x1a5c
        ANDI             R12, R0, 3   # 0x1a60
        MOVI             R1, 0   # 0x1a64
        MOVI             R2, 0   # 0x1a68
L1a6c:  LD_LOCAL         R3, 24   # 0x1a6c
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1a70
        MOVI             R3, 0   # 0x1a74
        BRA_PRED         0, L1ac0   # 0x1a78
L1a7c:  ADD              R14, R1, R3, R0   # 0x1a7c
        C_ADDI           R3, 4   # 0x1a80
        C_SHLI           R14, 1   # 0x1a82
        C_ADD            R14, R5   # 0x1a84
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x1a86
        ADDI             R9, R14, 2   # 0x1a8a
        ADDI             R11, R14, 4   # 0x1a8e
        C_ADD            R15, R6   # 0x1a92
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x1a94
        C_ADDI           R14, 6   # 0x1a98
        SZ_GLOBAL_LD_U16 R15, R4, R9, 0, 0   # 0x1a9a
        C_ADD            R15, R6   # 0x1a9e
        SZ_GLOBAL_ST_16  R15, R4, R9, 0, 0   # 0x1aa0
        SZ_GLOBAL_LD_U16 R15, R4, R11, 0, 0   # 0x1aa4
        C_ADD            R15, R6   # 0x1aa8
        SZ_GLOBAL_ST_16  R15, R4, R11, 0, 0   # 0x1aaa
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x1aae
        C_ADD            R15, R6   # 0x1ab2
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x1ab4
        SETP_NE_NP       P0, R0, R7, R3   # 0x1ab8
        BRA_PRED         0, L1a7c   # 0x1abc
L1ac0:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x1ac0
        BRA_PRED         0, L1aea   # 0x1ac4
        C_ADD            R3, R1   # 0x1ac8
        C_MOV            R14, R12   # 0x1aca
L1acc:  SHLI             R15, R3, 1   # 0x1acc
        ADDI             R14, R14, -1   # 0x1ad0
        C_ADDI           R3, 1   # 0x1ad4
        C_ADD            R15, R5   # 0x1ad6
        SZ_GLOBAL_LD_U16 R9, R4, R15, 0, 0   # 0x1ad8
        C_ADD            R9, R6   # 0x1adc
        SZ_GLOBAL_ST_16  R9, R4, R15, 0, 0   # 0x1ade
        SETP_NE_NPI      P0, R0, R14, 0   # 0x1ae2
        BRA_PRED         0, L1acc   # 0x1ae6
L1aea:  C_ADDI           R2, 1   # 0x1aea
        C_ADD            R1, R0   # 0x1aec
        SETP_NE_NP       P0, R0, R2, R0   # 0x1aee
        BRA_PRED         0, L1a6c   # 0x1af2
        SHLI             R1, R6, 16   # 0x1af6
        LD_LOCAL         R6, 12   # 0x1afa
        LD_LOCAL         R11, 16   # 0x1afe
        MOVI             R2, 0   # 0x1b02
        MOVI             R15, 0   # 0x1b06
        SRAI             R1, R1, 16   # 0x1b0a
L1b0e:  LD_LOCAL         R3, 24   # 0x1b0e
        MOVI             R14, 0   # 0x1b12
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1b16
        BRA_PRED         0, L1ba0   # 0x1b1a
L1b1e:  ADD              R3, R2, R14, R0   # 0x1b1e
        C_ADDI           R14, 4   # 0x1b22
        SHLI             R9, R3, 1   # 0x1b24
        ADDI             R11, R3, 1   # 0x1b28
        SHLI             R13, R3, 2   # 0x1b2c
        C_ADD            R9, R5   # 0x1b30
        SHLI             R8, R11, 1   # 0x1b32
        C_SHLI           R11, 2   # 0x1b36
        SZ_GLOBAL_LD_S16 R9, R4, R9, 0, 0   # 0x1b38
        LD_LOCAL         R7, 16   # 0x1b3c
        C_ADD            R8, R5   # 0x1b40
        C_MUL_LO         R9, R1   # 0x1b42
        C_ADD            R13, R7   # 0x1b44
        ST_GLOBAL_IDX    R9, R6, R13, 0, 0   # 0x1b46
        ADDI             R9, R3, 2   # 0x1b4a
        C_ADDI           R3, 3   # 0x1b4e
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1b50
        LD_LOCAL         R7, 16   # 0x1b54
        SHLI             R13, R9, 1   # 0x1b58
        C_SHLI           R9, 2   # 0x1b5c
        C_MUL_LO         R8, R1   # 0x1b5e
        C_ADD            R11, R7   # 0x1b60
        ST_GLOBAL_IDX    R8, R6, R11, 0, 0   # 0x1b62
        ADD              R8, R5, R13, R0   # 0x1b66
        SHLI             R11, R3, 1   # 0x1b6a
        C_SHLI           R3, 2   # 0x1b6e
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1b70
        LD_LOCAL         R7, 16   # 0x1b74
        C_MUL_LO         R8, R1   # 0x1b78
        C_ADD            R9, R7   # 0x1b7a
        ST_GLOBAL_IDX    R8, R6, R9, 0, 0   # 0x1b7c
        ADD              R8, R5, R11, R0   # 0x1b80
        LD_LOCAL         R11, 16   # 0x1b84
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1b88
        C_ADD            R3, R11   # 0x1b8c
        C_MUL_LO         R8, R1   # 0x1b8e
        ST_GLOBAL_IDX    R8, R6, R3, 0, 0   # 0x1b90
        LD_LOCAL         R3, 40   # 0x1b94
        SETP_NE_NP       P0, R0, R3, R14   # 0x1b98
        BRA_PRED         0, L1b1e   # 0x1b9c
L1ba0:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x1ba0
        BRA_PRED         0, L1bd2   # 0x1ba4
        ADD              R3, R14, R2, R0   # 0x1ba8
        C_MOV            R14, R12   # 0x1bac
L1bae:  SHLI             R8, R3, 1   # 0x1bae
        SHLI             R9, R3, 2   # 0x1bb2
        ADDI             R14, R14, -1   # 0x1bb6
        C_ADDI           R3, 1   # 0x1bba
        C_ADD            R8, R5   # 0x1bbc
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1bbe
        C_ADD            R9, R11   # 0x1bc2
        C_MUL_LO         R8, R1   # 0x1bc4
        ST_GLOBAL_IDX    R8, R6, R9, 0, 0   # 0x1bc6
        SETP_NE_NPI      P0, R0, R14, 0   # 0x1bca
        BRA_PRED         0, L1bae   # 0x1bce
L1bd2:  C_ADDI           R15, 1   # 0x1bd2
        C_ADD            R2, R0   # 0x1bd4
        SETP_NE_NP       P0, R0, R15, R0   # 0x1bd6
        BRA_PRED         0, L1b0e   # 0x1bda
        MOVI             R8, 0   # 0x1bde
        MOVI             R11, 0   # 0x1be2
        MOVI             R6, 0   # 0x1be6
        MOVI             R1, 0   # 0x1bea
        MOVI             R15, 0   # 0x1bee
        MOVI             R13, 10   # 0x1bf2
L1bf6:  ST_LOCAL         R11, 32   # 0x1bf6
        LD_LOCAL         R2, 24   # 0x1bfa
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1bfe
        BRA_PRED         0, L1c8a   # 0x1c02
        LD_LOCAL         R2, 16   # 0x1c06
        LD_LOCAL         R0, 20   # 0x1c0a
        LD_LOCAL         R0, 12   # 0x1c0e
        MOVI             R9, 0   # 0x1c12
L1c16:  LD_LOCAL         R2, 16   # 0x1c16
        C_MOV            R0, R6   # 0x1c1a
        LD_LOCAL         R6, 12   # 0x1c1c
        MOVI             R12, 0   # 0x1c20
        ADD              R3, R8, R9, R0   # 0x1c24
        C_ADDI           R9, 2   # 0x1c28
        C_SHLI           R3, 2   # 0x1c2a
        C_ADD            R3, R2   # 0x1c2c
        LD_GLOBAL_IDX    R14, R6, R3, 0, 0   # 0x1c2e
        C_MOV            R7, R8   # 0x1c32
        LD_LOCAL         R11, 20   # 0x1c34
        MOVI             R8, 0   # 0x1c38
        C_ADDI           R3, 4   # 0x1c3c
        C_ADD            R15, R14   # 0x1c3e
        SETP_LT_NP       P0, R0, R11, R15   # 0x1c40
        SETP_LT_NP       P1, R0, R1, R14   # 0x1c44
        MOVI             R1, 0   # 0x1c48
        ADDI_P           R8, 1, R8, 1   # 0x1c4c
        MOV_P            R15, 0, R1, R0, R0   # 0x1c50
        MOV_P            R8, 0, R13, R0, R0   # 0x1c54
        ADD              R2, R8, R0, R0   # 0x1c58
        C_MOV            R8, R7   # 0x1c5c
        LD_GLOBAL_IDX    R1, R6, R3, 0, 0   # 0x1c5e
        MOVI             R0, 0   # 0x1c62
        C_ADD            R15, R1   # 0x1c66
        SETP_LT_NP       P0, R0, R11, R15   # 0x1c68
        SETP_LT_NP       P1, R0, R14, R1   # 0x1c6c
        ADDI_P           R12, 1, R12, 1   # 0x1c70
        MOV_P            R15, 0, R0, R0, R0   # 0x1c74
        MOV_P            R12, 0, R13, R0, R0   # 0x1c78
        ADD              R6, R12, R2, R0   # 0x1c7c
        SETP_NE_NP       P0, R0, R10, R9   # 0x1c80
        BRA_PRED         0, L1c16   # 0x1c84
        C_BRA            L1c8e   # 0x1c88
L1c8a:  MOVI             R9, 0   # 0x1c8a
L1c8e:  LD_LOCAL         R2, 28   # 0x1c8e
        MOVI             R7, 0   # 0x1c92
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1c96
        LD_LOCAL         R11, 32   # 0x1c9a
        LD_LOCAL         R0, 48   # 0x1c9e
        MOVI             R14, 10   # 0x1ca2
        BRA_PRED         0, L1ce2   # 0x1ca6
        LD_LOCAL         R3, 16   # 0x1caa
        MUL_LO           R2, R11, R0, R0   # 0x1cae
        C_ADD            R2, R9   # 0x1cb2
        C_SHLI           R2, 2   # 0x1cb4
        C_ADD            R2, R3   # 0x1cb6
        LD_LOCAL         R3, 12   # 0x1cb8
        LD_GLOBAL_IDX    R2, R3, R2, 0, 0   # 0x1cbc
        LD_LOCAL         R3, 20   # 0x1cc0
        C_ADD            R15, R2   # 0x1cc4
        SETP_LT_NP       P0, R0, R3, R15   # 0x1cc6
        SETP_LT_NP       P1, R0, R1, R2   # 0x1cca
        MOVI             R1, 0   # 0x1cce
        ADDI_P           R1, 1, R1, 1   # 0x1cd2
        MOV_P            R15, 0, R7, R0, R0   # 0x1cd6
        MOV_P            R1, 0, R14, R0, R0   # 0x1cda
        C_ADD            R6, R1   # 0x1cde
        C_MOV            R1, R2   # 0x1ce0
L1ce2:  C_ADDI           R11, 1   # 0x1ce2
        C_ADD            R8, R0   # 0x1ce4
        SETP_NE_NP       P0, R0, R11, R0   # 0x1ce6
        BRA_PRED         0, L1bf6   # 0x1cea
L1cee:  ST_LOCAL         R6, 68   # 0x1cee
        LD_LOCAL         R1, 52   # 0x1cf2
        LD_LOCAL         R2, 72   # 0x1cf6
        OR               R13, R2, R1, R0   # 0x1cfa
        LD_LOCAL         R2, 36   # 0x1cfe
        MOVI             R1, 65535   # 0x1d02
        AND              R15, R2, R1, R0   # 0x1d06
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1d0a
        LD_LOCAL         R6, 12   # 0x1d0e
        BRA_PRED         0, L1ed4   # 0x1d12
        LD_LOCAL         R0, 48   # 0x1d16
        MOVI             R1, 0   # 0x1d1a
        MOVI             R2, 0   # 0x1d1e
L1d22:  LD_LOCAL         R3, 24   # 0x1d22
        MOVI             R14, 0   # 0x1d26
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d2a
        MOVI             R3, 0   # 0x1d2e
        BRA_PRED         0, L1d68   # 0x1d32
L1d36:  ADD              R8, R1, R3, R0   # 0x1d36
        SHLI             R11, R3, 1   # 0x1d3a
        C_ADDI           R3, 2   # 0x1d3e
        C_SHLI           R8, 1   # 0x1d40
        C_ADD            R11, R15   # 0x1d42
        C_ADD            R8, R5   # 0x1d44
        SZ_GLOBAL_LD_S16 R9, R4, R8, 0, 0   # 0x1d46
        SZ_GLOBAL_LD_S16 R12, R13, R11, 0, 0   # 0x1d4a
        C_ADDI           R8, 2   # 0x1d4e
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1d50
        MAD_ACC          R14, R12, R9   # 0x1d54
        ADDI             R9, R11, 2   # 0x1d56
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1d5a
        MAD_ACC          R14, R9, R8   # 0x1d5e
        SETP_NE_NP       P0, R0, R10, R3   # 0x1d60
        BRA_PRED         0, L1d36   # 0x1d64
L1d68:  LD_LOCAL         R7, 28   # 0x1d68
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1d6c
        BRA_PRED         0, L1d8c   # 0x1d70
        MUL_LO           R8, R2, R0, R0   # 0x1d74
        C_ADD            R8, R3   # 0x1d78
        C_SHLI           R3, 1   # 0x1d7a
        C_SHLI           R8, 1   # 0x1d7c
        C_ADD            R3, R15   # 0x1d7e
        C_ADD            R8, R5   # 0x1d80
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1d82
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1d86
        MAD_ACC          R14, R3, R8   # 0x1d8a
L1d8c:  LD_LOCAL         R7, 16   # 0x1d8c
        SHLI             R3, R2, 2   # 0x1d90
        C_ADDI           R2, 1   # 0x1d94
        C_ADD            R1, R0   # 0x1d96
        C_ADD            R3, R7   # 0x1d98
        ST_GLOBAL_IDX    R14, R6, R3, 0, 0   # 0x1d9a
        SETP_NE_NP       P0, R0, R2, R0   # 0x1d9e
        BRA_PRED         0, L1d22   # 0x1da2
        MOVI             R7, 0   # 0x1da6
        MOVI             R14, 0   # 0x1daa
        MOVI             R12, 0   # 0x1dae
        MOVI             R1, 0   # 0x1db2
        ST_LOCAL         R1, 44   # 0x1db6
        MOVI             R0, 0   # 0x1dba
        MOVI             R11, 0   # 0x1dbe
L1dc2:  ST_LOCAL         R12, 36   # 0x1dc2
        LD_LOCAL         R1, 24   # 0x1dc6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1dca
        BRA_PRED         0, L1e5e   # 0x1dce
        LD_LOCAL         R1, 16   # 0x1dd2
        LD_LOCAL         R1, 20   # 0x1dd6
        LD_LOCAL         R6, 44   # 0x1dda
        LD_LOCAL         R1, 12   # 0x1dde
        MOVI             R9, 0   # 0x1de2
        ST_LOCAL         R14, 32   # 0x1de6
L1dea:  LD_LOCAL         R1, 16   # 0x1dea
        LD_LOCAL         R12, 12   # 0x1dee
        ADD              R3, R14, R9, R0   # 0x1df2
        MOVI             R2, 0   # 0x1df6
        C_ADDI           R9, 2   # 0x1dfa
        C_SHLI           R3, 2   # 0x1dfc
        C_ADD            R3, R1   # 0x1dfe
        MOVI             R1, 0   # 0x1e00
        LD_GLOBAL_IDX    R14, R12, R3, 0, 0   # 0x1e04
        LD_LOCAL         R7, 20   # 0x1e08
        C_ADDI           R3, 4   # 0x1e0c
        C_ADD            R11, R14   # 0x1e0e
        SETP_LT_NP       P0, R0, R7, R11   # 0x1e10
        SETP_LT_NP       P1, R0, R0, R14   # 0x1e14
        MOVI             R0, 0   # 0x1e18
        MOVI             R8, 10   # 0x1e1c
        ADDI_P           R1, 1, R1, 1   # 0x1e20
        MOV_P            R11, 0, R0, R0, R0   # 0x1e24
        MOV_P            R1, 0, R8, R0, R0   # 0x1e28
        LD_GLOBAL_IDX    R0, R12, R3, 0, 0   # 0x1e2c
        C_ADD            R1, R6   # 0x1e30
        C_ADD            R11, R0   # 0x1e32
        SETP_LT_NP       P0, R0, R7, R11   # 0x1e34
        SETP_LT_NP       P1, R0, R14, R0   # 0x1e38
        LD_LOCAL         R14, 32   # 0x1e3c
        MOVI             R7, 0   # 0x1e40
        ADDI_P           R2, 1, R2, 1   # 0x1e44
        MOV_P            R11, 0, R7, R0, R0   # 0x1e48
        MOV_P            R2, 0, R8, R0, R0   # 0x1e4c
        ADD              R6, R2, R1, R0   # 0x1e50
        SETP_NE_NP       P0, R0, R10, R9   # 0x1e54
        BRA_PRED         0, L1dea   # 0x1e58
        C_BRA            L1e6a   # 0x1e5c
L1e5e:  LD_LOCAL         R6, 44   # 0x1e5e
        LD_LOCAL         R1, 12   # 0x1e62
        MOVI             R9, 0   # 0x1e66
L1e6a:  ST_LOCAL         R6, 44   # 0x1e6a
        MOVI             R6, 10   # 0x1e6e
        LD_LOCAL         R1, 28   # 0x1e72
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1e76
        LD_LOCAL         R3, 12   # 0x1e7a
        LD_LOCAL         R12, 36   # 0x1e7e
        BRA_PRED         0, L1ec4   # 0x1e82
        LD_LOCAL         R1, 48   # 0x1e86
        LD_LOCAL         R2, 16   # 0x1e8a
        C_MUL_LO         R1, R12   # 0x1e8e
        C_ADD            R1, R9   # 0x1e90
        C_SHLI           R1, 2   # 0x1e92
        C_ADD            R1, R2   # 0x1e94
        LD_GLOBAL_IDX    R1, R3, R1, 0, 0   # 0x1e96
        LD_LOCAL         R2, 20   # 0x1e9a
        C_ADD            R11, R1   # 0x1e9e
        SETP_LT_NP       P0, R0, R2, R11   # 0x1ea0
        SETP_LT_NP       P1, R0, R0, R1   # 0x1ea4
        MOVI             R2, 0   # 0x1ea8
        ADDI_P           R2, 1, R2, 1   # 0x1eac
        MOV_P            R11, 0, R7, R0, R0   # 0x1eb0
        MOV_P            R2, 0, R6, R0, R0   # 0x1eb4
        LD_LOCAL         R3, 44   # 0x1eb8
        C_ADD            R3, R2   # 0x1ebc
        ST_LOCAL         R3, 44   # 0x1ebe
        C_MOV            R0, R1   # 0x1ec2
L1ec4:  LD_LOCAL         R1, 48   # 0x1ec4
        C_ADDI           R12, 1   # 0x1ec8
        C_ADD            R14, R1   # 0x1eca
        SETP_NE_NP       P0, R0, R12, R1   # 0x1ecc
        BRA_PRED         0, L1dc2   # 0x1ed0
L1ed4:  LD_LOCAL         R1, 40   # 0x1ed4
        LD_LOCAL         R0, 48   # 0x1ed8
        MOVI             R8, 0   # 0x1edc
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1ee0
        SHLI             R1, R0, 1   # 0x1ee4
        BRA_PRED         0, L20d8   # 0x1ee8
        MOVI             R2, 0   # 0x1eec
        MOVI             R7, 0   # 0x1ef0
L1ef4:  MUL_LO           R11, R7, R0, R0   # 0x1ef4
        MOVI             R8, 0   # 0x1ef8
        ST_LOCAL         R7, 32   # 0x1efc
L1f00:  LD_LOCAL         R3, 24   # 0x1f00
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f04
        BRA_PRED         0, L1f52   # 0x1f08
        C_MOV            R12, R8   # 0x1f0c
        MOVI             R14, 0   # 0x1f0e
        MOVI             R3, 0   # 0x1f12
L1f16:  ADD              R9, R2, R14, R0   # 0x1f16
        SHLI             R6, R12, 1   # 0x1f1a
        C_ADDI           R14, 2   # 0x1f1e
        C_SHLI           R9, 1   # 0x1f20
        C_ADD            R6, R15   # 0x1f22
        C_ADD            R9, R5   # 0x1f24
        SZ_GLOBAL_LD_S16 R7, R4, R9, 0, 0   # 0x1f26
        SZ_GLOBAL_LD_S16 R6, R13, R6, 0, 0   # 0x1f2a
        MAD_ACC          R3, R6, R7   # 0x1f2e
        ADD              R6, R0, R12, R0   # 0x1f30
        ADDI             R7, R9, 2   # 0x1f34
        C_ADD            R12, R1   # 0x1f38
        C_SHLI           R6, 1   # 0x1f3a
        SZ_GLOBAL_LD_S16 R7, R4, R7, 0, 0   # 0x1f3c
        C_ADD            R6, R15   # 0x1f40
        SZ_GLOBAL_LD_S16 R6, R13, R6, 0, 0   # 0x1f42
        MAD_ACC          R3, R6, R7   # 0x1f46
        SETP_NE_NP       P0, R0, R10, R14   # 0x1f48
        BRA_PRED         0, L1f16   # 0x1f4c
        C_BRA            L1f5a   # 0x1f50
L1f52:  MOVI             R14, 0   # 0x1f52
        MOVI             R3, 0   # 0x1f56
L1f5a:  LD_LOCAL         R6, 28   # 0x1f5a
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1f5e
        BRA_PRED         0, L1f80   # 0x1f62
        ADD              R6, R14, R11, R0   # 0x1f66
        MADLO            R7, R14, R0, R8   # 0x1f6a
        C_SHLI           R6, 1   # 0x1f6e
        C_SHLI           R7, 1   # 0x1f70
        C_ADD            R6, R5   # 0x1f72
        C_ADD            R7, R15   # 0x1f74
        SZ_GLOBAL_LD_S16 R6, R4, R6, 0, 0   # 0x1f76
        SZ_GLOBAL_LD_S16 R7, R13, R7, 0, 0   # 0x1f7a
        MAD_ACC          R3, R7, R6   # 0x1f7e
L1f80:  LD_LOCAL         R7, 16   # 0x1f80
        ADD              R6, R8, R11, R0   # 0x1f84
        C_ADDI           R8, 1   # 0x1f88
        C_SHLI           R6, 2   # 0x1f8a
        C_ADD            R6, R7   # 0x1f8c
        LD_LOCAL         R7, 12   # 0x1f8e
        ST_GLOBAL_IDX    R3, R7, R6, 0, 0   # 0x1f92
        C_MOV            R6, R7   # 0x1f96
        SETP_NE_NP       P0, R0, R8, R0   # 0x1f98
        BRA_PRED         0, L1f00   # 0x1f9c
        LD_LOCAL         R7, 32   # 0x1fa0
        C_ADD            R2, R0   # 0x1fa4
        C_ADDI           R7, 1   # 0x1fa6
        SETP_NE_NP       P0, R0, R7, R0   # 0x1fa8
        BRA_PRED         0, L1ef4   # 0x1fac
        MOVI             R7, 0   # 0x1fb0
        MOVI             R2, 0   # 0x1fb4
        ST_LOCAL         R2, 52   # 0x1fb8
        MOVI             R8, 0   # 0x1fbc
        MOVI             R12, 0   # 0x1fc0
L1fc4:  LD_LOCAL         R3, 24   # 0x1fc4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1fc8
        BRA_PRED         0, L206a   # 0x1fcc
        LD_LOCAL         R3, 16   # 0x1fd0
        LD_LOCAL         R3, 20   # 0x1fd4
        MOVI             R14, 0   # 0x1fd8
        ST_LOCAL         R7, 36   # 0x1fdc
L1fe0:  LD_LOCAL         R6, 16   # 0x1fe0
        ADD              R3, R7, R14, R0   # 0x1fe4
        MOVI             R7, 0   # 0x1fe8
        MOVI             R9, 0   # 0x1fec
        C_ADDI           R14, 2   # 0x1ff0
        C_SHLI           R3, 2   # 0x1ff2
        C_ADD            R3, R6   # 0x1ff4
        LD_LOCAL         R6, 12   # 0x1ff6
        LD_GLOBAL_IDX    R6, R6, R3, 0, 0   # 0x1ffa
        C_ADDI           R3, 4   # 0x1ffe
        ST_LOCAL         R3, 32   # 0x2000
        C_MOV            R3, R8   # 0x2004
        LD_LOCAL         R11, 20   # 0x2006
        C_ADD            R2, R6   # 0x200a
        SETP_LT_NP       P0, R0, R11, R2   # 0x200c
        SETP_LT_NP       P1, R0, R12, R6   # 0x2010
        MOVI             R8, 0   # 0x2014
        ADDI_P           R7, 1, R7, 1   # 0x2018
        MOV_P            R2, 0, R8, R0, R0   # 0x201c
        MOVI             R8, 10   # 0x2020
        MOV_P            R7, 0, R8, R0, R0   # 0x2024
        LD_LOCAL         R8, 12   # 0x2028
        C_ADD            R7, R3   # 0x202c
        LD_LOCAL         R3, 32   # 0x202e
        LD_GLOBAL_IDX    R12, R8, R3, 0, 0   # 0x2032
        C_ADD            R2, R12   # 0x2036
        SETP_LT_NP       P0, R0, R11, R2   # 0x2038
        SETP_LT_NP       P1, R0, R6, R12   # 0x203c
        MOVI             R3, 0   # 0x2040
        LD_LOCAL         R6, 12   # 0x2044
        ADDI_P           R9, 1, R9, 1   # 0x2048
        MOV_P            R2, 0, R3, R0, R0   # 0x204c
        MOVI             R3, 10   # 0x2050
        MOV_P            R9, 0, R3, R0, R0   # 0x2054
        ADD              R8, R9, R7, R0   # 0x2058
        LD_LOCAL         R7, 36   # 0x205c
        SETP_NE_NP       P0, R0, R10, R14   # 0x2060
        BRA_PRED         0, L1fe0   # 0x2064
        C_BRA            L206e   # 0x2068
L206a:  MOVI             R14, 0   # 0x206a
L206e:  C_MOV            R11, R12   # 0x206e
        LD_LOCAL         R3, 28   # 0x2070
        MOVI             R12, 10   # 0x2074
        MOVI             R9, 0   # 0x2078
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x207c
        BRA_PRED         0, L20c2   # 0x2080
        LD_LOCAL         R3, 52   # 0x2084
        C_MUL_LO         R3, R0   # 0x2088
        C_ADD            R3, R14   # 0x208a
        C_MOV            R14, R7   # 0x208c
        LD_LOCAL         R7, 16   # 0x208e
        C_SHLI           R3, 2   # 0x2092
        C_ADD            R3, R7   # 0x2094
        C_MOV            R7, R14   # 0x2096
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x2098
        LD_LOCAL         R6, 20   # 0x209c
        C_ADD            R2, R3   # 0x20a0
        SETP_LT_NP       P0, R0, R6, R2   # 0x20a2
        SETP_LT_NP       P1, R0, R11, R3   # 0x20a6
        MOVI             R6, 0   # 0x20aa
        ADDI_P           R6, 1, R6, 1   # 0x20ae
        MOV_P            R2, 0, R9, R0, R0   # 0x20b2
        MOV_P            R6, 0, R12, R0, R0   # 0x20b6
        C_ADD            R8, R6   # 0x20ba
        LD_LOCAL         R6, 12   # 0x20bc
        C_MOV            R11, R3   # 0x20c0
L20c2:  LD_LOCAL         R3, 52   # 0x20c2
        C_ADD            R7, R0   # 0x20c6
        C_ADDI           R3, 1   # 0x20c8
        ST_LOCAL         R3, 52   # 0x20ca
        SETP_NE_NP       P0, R0, R3, R0   # 0x20ce
        C_MOV            R12, R11   # 0x20d2
        BRA_PRED         0, L1fc4   # 0x20d4
L20d8:  ST_LOCAL         R8, 36   # 0x20d8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x20dc
        MOVI             R8, 0   # 0x20e0
        BRA_PRED         0, L22f0   # 0x20e4
        MOVI             R2, 0   # 0x20e8
        MOVI             R6, 0   # 0x20ec
L20f0:  MUL_LO           R11, R6, R0, R0   # 0x20f0
        MOVI             R3, 0   # 0x20f4
        ST_LOCAL         R6, 32   # 0x20f8
L20fc:  LD_LOCAL         R6, 24   # 0x20fc
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2100
        BRA_PRED         0, L216c   # 0x2104
        C_MOV            R12, R3   # 0x2108
        MOVI             R14, 0   # 0x210a
        MOVI             R9, 0   # 0x210e
L2112:  ADD              R6, R2, R14, R0   # 0x2112
        SHLI             R8, R12, 1   # 0x2116
        C_ADDI           R14, 2   # 0x211a
        C_SHLI           R6, 1   # 0x211c
        C_ADD            R8, R15   # 0x211e
        C_ADD            R6, R5   # 0x2120
        SZ_GLOBAL_LD_U16 R7, R4, R6, 0, 0   # 0x2122
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x2126
        C_ADDI           R6, 2   # 0x212a
        SZ_GLOBAL_LD_U16 R6, R4, R6, 0, 0   # 0x212c
        C_MUL_LO         R7, R8   # 0x2130
        ADD              R8, R0, R12, R0   # 0x2132
        C_ADD            R12, R1   # 0x2136
        C_SHLI           R8, 1   # 0x2138
        C_ADD            R8, R15   # 0x213a
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x213c
        C_MUL_LO         R6, R8   # 0x2140
        SHRI             R8, R7, 2   # 0x2142
        C_SHRI           R7, 5   # 0x2146
        C_ANDI           R8, 15   # 0x2148
        ANDI             R7, R7, 127   # 0x214a
        MADLO            R7, R8, R7, R9   # 0x214e
        SHRI             R8, R6, 2   # 0x2152
        C_SHRI           R6, 5   # 0x2156
        C_ANDI           R8, 15   # 0x2158
        ANDI             R6, R6, 127   # 0x215a
        MADLO            R9, R8, R6, R7   # 0x215e
        SETP_NE_NP       P0, R0, R10, R14   # 0x2162
        BRA_PRED         0, L2112   # 0x2166
        C_BRA            L2174   # 0x216a
L216c:  MOVI             R14, 0   # 0x216c
        MOVI             R9, 0   # 0x2170
L2174:  LD_LOCAL         R6, 28   # 0x2174
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2178
        BRA_PRED         0, L21a8   # 0x217c
        ADD              R6, R14, R11, R0   # 0x2180
        MADLO            R7, R14, R0, R3   # 0x2184
        C_SHLI           R6, 1   # 0x2188
        C_SHLI           R7, 1   # 0x218a
        C_ADD            R6, R5   # 0x218c
        C_ADD            R7, R15   # 0x218e
        SZ_GLOBAL_LD_U16 R6, R4, R6, 0, 0   # 0x2190
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x2194
        C_MUL_LO         R6, R7   # 0x2198
        SHRI             R7, R6, 2   # 0x219a
        C_SHRI           R6, 5   # 0x219e
        C_ANDI           R7, 15   # 0x21a0
        ANDI             R6, R6, 127   # 0x21a2
        MAD_ACC          R9, R7, R6   # 0x21a6
L21a8:  LD_LOCAL         R7, 16   # 0x21a8
        ADD              R6, R3, R11, R0   # 0x21ac
        C_ADDI           R3, 1   # 0x21b0
        C_SHLI           R6, 2   # 0x21b2
        C_ADD            R6, R7   # 0x21b4
        LD_LOCAL         R7, 12   # 0x21b6
        ST_GLOBAL_IDX    R9, R7, R6, 0, 0   # 0x21ba
        SETP_NE_NP       P0, R0, R3, R0   # 0x21be
        BRA_PRED         0, L20fc   # 0x21c2
        LD_LOCAL         R6, 32   # 0x21c6
        C_ADD            R2, R0   # 0x21ca
        C_ADDI           R6, 1   # 0x21cc
        SETP_NE_NP       P0, R0, R6, R0   # 0x21ce
        BRA_PRED         0, L20f0   # 0x21d2
        LD_LOCAL         R6, 12   # 0x21d6
        MOVI             R9, 0   # 0x21da
        MOVI             R11, 0   # 0x21de
        MOVI             R8, 0   # 0x21e2
        MOVI             R13, 0   # 0x21e6
        MOVI             R12, 0   # 0x21ea
L21ee:  ST_LOCAL         R11, 32   # 0x21ee
        LD_LOCAL         R3, 24   # 0x21f2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21f6
        BRA_PRED         0, L228c   # 0x21fa
        LD_LOCAL         R1, 16   # 0x21fe
        LD_LOCAL         R1, 20   # 0x2202
        MOVI             R14, 0   # 0x2206
L220a:  LD_LOCAL         R2, 16   # 0x220a
        LD_LOCAL         R6, 12   # 0x220e
        ADD              R3, R9, R14, R0   # 0x2212
        MOVI             R7, 0   # 0x2216
        MOVI             R11, 0   # 0x221a
        C_ADDI           R14, 2   # 0x221e
        C_SHLI           R3, 2   # 0x2220
        C_ADD            R3, R2   # 0x2222
        LD_GLOBAL_IDX    R6, R6, R3, 0, 0   # 0x2224
        C_MOV            R2, R8   # 0x2228
        C_MOV            R15, R9   # 0x222a
        LD_LOCAL         R1, 20   # 0x222c
        C_ADDI           R3, 4   # 0x2230
        MOVI             R9, 0   # 0x2232
        ADD              R8, R6, R12, R0   # 0x2236
        SETP_LT_NP       P0, R0, R1, R8   # 0x223a
        SETP_LT_NP       P1, R0, R13, R6   # 0x223e
        MOVI             R12, 10   # 0x2242
        ADDI_P           R7, 1, R7, 1   # 0x2246
        MOV_P            R8, 0, R11, R0, R0   # 0x224a
        MOV_P            R7, 0, R12, R0, R0   # 0x224e
        LD_LOCAL         R12, 12   # 0x2252
        C_ADD            R7, R2   # 0x2256
        LD_GLOBAL_IDX    R13, R12, R3, 0, 0   # 0x2258
        ADD              R12, R13, R8, R0   # 0x225c
        SETP_LT_NP       P0, R0, R1, R12   # 0x2260
        SETP_LT_NP       P1, R0, R6, R13   # 0x2264
        LD_LOCAL         R6, 12   # 0x2268
        MOVI             R1, 10   # 0x226c
        ADDI_P           R9, 1, R9, 1   # 0x2270
        MOV_P            R12, 0, R11, R0, R0   # 0x2274
        MOV_P            R9, 0, R1, R0, R0   # 0x2278
        ADD              R8, R9, R7, R0   # 0x227c
        C_MOV            R9, R15   # 0x2280
        SETP_NE_NP       P0, R0, R10, R14   # 0x2282
        BRA_PRED         0, L220a   # 0x2286
        C_BRA            L2294   # 0x228a
L228c:  LD_LOCAL         R1, 20   # 0x228c
        MOVI             R14, 0   # 0x2290
L2294:  LD_LOCAL         R3, 28   # 0x2294
        MOVI             R2, 0   # 0x2298
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x229c
        LD_LOCAL         R1, 20   # 0x22a0
        LD_LOCAL         R11, 32   # 0x22a4
        MOVI             R15, 10   # 0x22a8
        BRA_PRED         0, L22e4   # 0x22ac
        LD_LOCAL         R7, 16   # 0x22b0
        MUL_LO           R3, R11, R0, R0   # 0x22b4
        C_ADD            R3, R14   # 0x22b8
        C_SHLI           R3, 2   # 0x22ba
        C_ADD            R3, R7   # 0x22bc
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x22be
        C_ADD            R12, R3   # 0x22c2
        SETP_LT_NP       P0, R0, R1, R12   # 0x22c4
        SETP_LT_NP       P1, R0, R13, R3   # 0x22c8
        MOVI             R6, 0   # 0x22cc
        ADDI_P           R6, 1, R6, 1   # 0x22d0
        MOV_P            R12, 0, R2, R0, R0   # 0x22d4
        MOV_P            R6, 0, R15, R0, R0   # 0x22d8
        C_ADD            R8, R6   # 0x22dc
        LD_LOCAL         R6, 12   # 0x22de
        C_MOV            R13, R3   # 0x22e2
L22e4:  C_ADDI           R11, 1   # 0x22e4
        C_ADD            R9, R0   # 0x22e6
        SETP_NE_NP       P0, R0, R11, R0   # 0x22e8
        BRA_PRED         0, L21ee   # 0x22ec
L22f0:  C_MOV            R12, R8   # 0x22f0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x22f2
        LD_LOCAL         R9, 56   # 0x22f6
        LD_LOCAL         R11, 44   # 0x22fa
        BRA_PRED         0, L239c   # 0x22fe
        ANDI             R1, R0, 3   # 0x2302
        MOVI             R2, 0   # 0x2306
        MOVI             R3, 0   # 0x230a
L230e:  LD_LOCAL         R6, 24   # 0x230e
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x2312
        LD_LOCAL         R10, 40   # 0x2316
        MOVI             R6, 0   # 0x231a
        BRA_PRED         0, L2366   # 0x231e
L2322:  ADD              R7, R2, R6, R0   # 0x2322
        C_ADDI           R6, 4   # 0x2326
        C_SHLI           R7, 1   # 0x2328
        C_ADD            R7, R5   # 0x232a
        SZ_GLOBAL_LD_U16 R14, R4, R7, 0, 0   # 0x232c
        ADDI             R15, R7, 2   # 0x2330
        ADDI             R8, R7, 4   # 0x2334
        C_SUB            R14, R9   # 0x2338
        SZ_GLOBAL_ST_16  R14, R4, R7, 0, 0   # 0x233a
        C_ADDI           R7, 6   # 0x233e
        SZ_GLOBAL_LD_U16 R14, R4, R15, 0, 0   # 0x2340
        C_SUB            R14, R9   # 0x2344
        SZ_GLOBAL_ST_16  R14, R4, R15, 0, 0   # 0x2346
        SZ_GLOBAL_LD_U16 R14, R4, R8, 0, 0   # 0x234a
        C_SUB            R14, R9   # 0x234e
        SZ_GLOBAL_ST_16  R14, R4, R8, 0, 0   # 0x2350
        SZ_GLOBAL_LD_U16 R14, R4, R7, 0, 0   # 0x2354
        C_SUB            R14, R9   # 0x2358
        SZ_GLOBAL_ST_16  R14, R4, R7, 0, 0   # 0x235a
        SETP_NE_NP       P0, R0, R10, R6   # 0x235e
        BRA_PRED         0, L2322   # 0x2362
L2366:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x2366
        BRA_PRED         0, L2390   # 0x236a
        C_ADD            R6, R2   # 0x236e
        C_MOV            R7, R1   # 0x2370
L2372:  SHLI             R14, R6, 1   # 0x2372
        ADDI             R7, R7, -1   # 0x2376
        C_ADDI           R6, 1   # 0x237a
        C_ADD            R14, R5   # 0x237c
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x237e
        C_SUB            R15, R9   # 0x2382
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x2384
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2388
        BRA_PRED         0, L2372   # 0x238c
L2390:  C_ADDI           R3, 1   # 0x2390
        C_ADD            R2, R0   # 0x2392
        SETP_NE_NP       P0, R0, R3, R0   # 0x2394
        BRA_PRED         0, L230e   # 0x2398
L239c:  LD_LOCAL         R0, 68   # 0x239c
        MOVI             R2, 0   # 0x23a0
        SHLI             R0, R0, 16   # 0x23a4
        SRAI             R1, R0, 16   # 0x23a8
        CALL             R14, 129573   # 0x23ac
        SHLI             R0, R11, 16   # 0x23b0
        C_MOV            R2, R1   # 0x23b4
        SRAI             R1, R0, 16   # 0x23b6
        CALL             R14, 129566   # 0x23ba
        C_MOV            R2, R1   # 0x23be
        LD_LOCAL         R0, 36   # 0x23c0
        SHLI             R0, R0, 16   # 0x23c4
        SRAI             R1, R0, 16   # 0x23c8
        CALL             R14, 129557   # 0x23cc
        SHLI             R0, R12, 16   # 0x23d0
        C_MOV            R2, R1   # 0x23d4
        SRAI             R1, R0, 16   # 0x23d6
        CALL             R14, 129550   # 0x23da
        LD_LOCAL         R2, 64   # 0x23de
        MOVI             R0, 65535   # 0x23e2
        C_AND            R2, R0   # 0x23e6
        SHLI             R0, R1, 16   # 0x23e8
        SRAI             R1, R0, 16   # 0x23ec
        CALL             R14, 129539   # 0x23f0
        LD_LOCAL         R14, 60   # 0x23f4
        LD_LOCAL         R13, 96   # 0x23f8
        LD_LOCAL         R12, 92   # 0x23fc
        LD_LOCAL         R11, 88   # 0x2400
        LD_LOCAL         R10, 84   # 0x2404
        LD_LOCAL         R9, 80   # 0x2408
        LD_LOCAL         R8, 76   # 0x240c
        C_RET            224   # 0x2410
        XOR              R0, R2, R1, R0   # 0x2412
        C_SHRI           R2, 1   # 0x2416
        SHRI             R3, R1, 1   # 0x2418
        ANDI             R4, R1, 128   # 0x241c
        C_ANDI           R0, 1   # 0x2420
        C_SHRI           R4, 7   # 0x2422
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2424
        MOVI48           R0, 4294942721   # 0x2428
        XOR              R5, R2, R0, R0   # 0x242e
        MOV_P            R2, 0, R5, R0, R0   # 0x2432
        SHRI             R5, R1, 2   # 0x2436
        C_XOR            R3, R2   # 0x243a
        C_SHRI           R2, 1   # 0x243c
        C_ANDI           R3, 1   # 0x243e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2440
        MOVI             R3, 32767   # 0x2444
        C_AND            R2, R3   # 0x2448
        XOR              R6, R2, R0, R0   # 0x244a
        MOV_P            R2, 0, R6, R0, R0   # 0x244e
        SHRI             R6, R1, 3   # 0x2452
        C_XOR            R5, R2   # 0x2456
        C_SHRI           R2, 1   # 0x2458
        C_ANDI           R5, 1   # 0x245a
        C_AND            R2, R3   # 0x245c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x245e
        XOR              R5, R2, R0, R0   # 0x2462
        MOV_P            R2, 0, R5, R0, R0   # 0x2466
        XOR              R5, R6, R2, R0   # 0x246a
        C_SHRI           R2, 1   # 0x246e
        SHRI             R6, R1, 4   # 0x2470
        C_ANDI           R5, 1   # 0x2474
        C_AND            R2, R3   # 0x2476
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2478
        XOR              R5, R2, R0, R0   # 0x247c
        MOV_P            R2, 0, R5, R0, R0   # 0x2480
        XOR              R5, R6, R2, R0   # 0x2484
        C_SHRI           R2, 1   # 0x2488
        SHRI             R6, R1, 5   # 0x248a
        C_ANDI           R5, 1   # 0x248e
        C_AND            R2, R3   # 0x2490
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2492
        XOR              R5, R2, R0, R0   # 0x2496
        MOV_P            R2, 0, R5, R0, R0   # 0x249a
        XOR              R5, R6, R2, R0   # 0x249e
        C_SHRI           R2, 1   # 0x24a2
        SHRI             R6, R1, 6   # 0x24a4
        C_ANDI           R5, 1   # 0x24a8
        C_AND            R2, R3   # 0x24aa
        SETP_NE_NPI      P0, R0, R5, 0   # 0x24ac
        XOR              R5, R2, R0, R0   # 0x24b0
        MOV_P            R2, 0, R5, R0, R0   # 0x24b4
        XOR              R5, R6, R2, R0   # 0x24b8
        C_SHRI           R2, 1   # 0x24bc
        C_ANDI           R5, 1   # 0x24be
        C_AND            R2, R3   # 0x24c0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x24c2
        XOR              R5, R2, R0, R0   # 0x24c6
        MOV_P            R2, 0, R5, R0, R0   # 0x24ca
        ANDI             R5, R2, 1   # 0x24ce
        C_SHRI           R2, 1   # 0x24d2
        C_AND            R2, R3   # 0x24d4
        SETP_EQ_NP       P0, R0, R4, R5   # 0x24d6
        SHRI             R5, R1, 9   # 0x24da
        XOR              R4, R2, R0, R0   # 0x24de
        MOV_P            R4, 0, R2, R0, R0   # 0x24e2
        SHRI             R2, R1, 8   # 0x24e6
        C_XOR            R2, R4   # 0x24ea
        C_SHRI           R4, 1   # 0x24ec
        C_ANDI           R2, 1   # 0x24ee
        SETP_NE_NPI      P0, R0, R2, 0   # 0x24f0
        AND              R2, R4, R3, R0   # 0x24f4
        XOR              R4, R2, R0, R0   # 0x24f8
        MOV_P            R2, 0, R4, R0, R0   # 0x24fc
        XOR              R4, R5, R2, R0   # 0x2500
        C_SHRI           R2, 1   # 0x2504
        SHRI             R5, R1, 10   # 0x2506
        C_ANDI           R4, 1   # 0x250a
        C_AND            R2, R3   # 0x250c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x250e
        XOR              R4, R2, R0, R0   # 0x2512
        MOV_P            R2, 0, R4, R0, R0   # 0x2516
        XOR              R4, R5, R2, R0   # 0x251a
        C_SHRI           R2, 1   # 0x251e
        SHRI             R5, R1, 11   # 0x2520
        C_ANDI           R4, 1   # 0x2524
        C_AND            R2, R3   # 0x2526
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2528
        XOR              R4, R2, R0, R0   # 0x252c
        MOV_P            R2, 0, R4, R0, R0   # 0x2530
        XOR              R4, R5, R2, R0   # 0x2534
        C_SHRI           R2, 1   # 0x2538
        SHRI             R5, R1, 12   # 0x253a
        C_ANDI           R4, 1   # 0x253e
        C_AND            R2, R3   # 0x2540
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2542
        XOR              R4, R2, R0, R0   # 0x2546
        MOV_P            R2, 0, R4, R0, R0   # 0x254a
        XOR              R4, R5, R2, R0   # 0x254e
        C_SHRI           R2, 1   # 0x2552
        SHRI             R5, R1, 13   # 0x2554
        C_ANDI           R4, 1   # 0x2558
        C_AND            R2, R3   # 0x255a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x255c
        XOR              R4, R2, R0, R0   # 0x2560
        MOV_P            R2, 0, R4, R0, R0   # 0x2564
        XOR              R4, R5, R2, R0   # 0x2568
        C_SHRI           R2, 1   # 0x256c
        SHRI             R5, R1, 14   # 0x256e
        C_SHRI           R1, 15   # 0x2572
        C_ANDI           R4, 1   # 0x2574
        C_AND            R2, R3   # 0x2576
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2578
        XOR              R4, R2, R0, R0   # 0x257c
        MOV_P            R2, 0, R4, R0, R0   # 0x2580
        XOR              R4, R5, R2, R0   # 0x2584
        C_SHRI           R2, 1   # 0x2588
        C_ANDI           R4, 1   # 0x258a
        C_AND            R2, R3   # 0x258c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x258e
        C_XOR            R0, R2   # 0x2592
        MOV_P            R2, 0, R0, R0, R0   # 0x2594
        ANDI             R0, R2, 1   # 0x2598
        C_SHRI           R2, 1   # 0x259c
        SETP_EQ_NP       P0, R0, R1, R0   # 0x259e
        AND              R0, R2, R3, R0   # 0x25a2
        MOVI             R1, 40961   # 0x25a6
        C_XOR            R1, R0   # 0x25aa
        MOV_P            R1, 0, R0, R0, R0   # 0x25ac
        C_RET            224   # 0x25b0
        MOVI             R15, 2   # 0x25b2
        LD_GLOBAL        R15, R15, 24   # 0x25b6
        SRD              R0, 3   # 0x25ba
        ST_LOCAL         R8, 184   # 0x25bc
        ST_LOCAL         R9, 188   # 0x25c0
        ST_LOCAL         R10, 192   # 0x25c4
        ST_LOCAL         R11, 196   # 0x25c8
        ST_LOCAL         R12, 200   # 0x25cc
        ST_LOCAL         R13, 204   # 0x25d0
        ST_LOCAL         R14, 176   # 0x25d4
        ST_LOCAL         R2, 112   # 0x25d8
        ST_LOCAL         R1, 120   # 0x25dc
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x25e0
        C_ADD            R15, R0   # 0x25e4
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x25e6
        SHRI             R5, R4, 16   # 0x25ea
        SHLI             R0, R0, 16   # 0x25ee
        OR               R8, R0, R5, R0   # 0x25f2
        MOVI             R0, 65535   # 0x25f6
        AND              R14, R4, R0, R0   # 0x25fa
        SZ_GLOBAL_LD_S16 R4, R1, R2, 0, 4   # 0x25fe
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2602
        BRA_PRED         0, L28d0   # 0x2606
        ADDI             R1, R4, 255   # 0x260a
        MOVI             R5, 0   # 0x260e
        MOVI             R7, 0   # 0x2612
        ST_LOCAL         R1, 128   # 0x2616
        MOVI             R1, 0   # 0x261a
        ST_LOCAL         R1, 104   # 0x261e
        ST_LOCAL         R1, 116   # 0x2622
        ST_LOCAL         R3, 124   # 0x2626
        C_MOV            R6, R3   # 0x262a
        ST_LOCAL         R4, 108   # 0x262c
L2630:  SHLI             R2, R6, 16   # 0x2630
        MOVI48           R1, 4294967295   # 0x2634
        SHRI             R10, R8, 16   # 0x263a
        SRAI             R2, R2, 16   # 0x263e
        SETP_LT_NP       P0, R0, R1, R2   # 0x2642
        SHLI             R2, R8, 16   # 0x2646
        ST_LOCAL         R7, 100   # 0x264a
        ADD              R9, R2, R14, R0   # 0x264e
        OR               R11, R2, R14, R0   # 0x2652
        C_AND            R2, R14   # 0x2656
        C_ANDN           R11, R9   # 0x2658
        C_OR             R2, R11   # 0x265a
        SHRI             R2, R2, 31   # 0x265c
        C_ADD            R2, R10   # 0x2660
        OR               R11, R9, R2, R0   # 0x2662
        BRA_PRED         4, L26c2   # 0x2666
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x266a
        MOVI             R9, 0   # 0x266e
        BRA_PRED         0, L271a   # 0x2672
        C_MOV            R12, R8   # 0x2676
        C_MOV            R10, R14   # 0x2678
L267a:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x267a
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x267e
        SHRI             R7, R2, 16   # 0x2682
        SHLI             R13, R13, 16   # 0x2686
        C_AND            R2, R0   # 0x268a
        C_OR             R7, R13   # 0x268c
        SZ_GLOBAL_LD_U16 R2, R7, R2, 0, 2   # 0x268e
        AND              R7, R6, R0, R0   # 0x2692
        SETP_EQ_NP       P0, R0, R2, R7   # 0x2696
        BRA_PRED         0, L2720   # 0x269a
        LD_GLOBAL_IDX    R2, R12, R10, 0, 0   # 0x269e
        LD_GLOBAL_IDX    R7, R12, R10, 0, 4   # 0x26a2
        SHRI             R10, R2, 16   # 0x26a6
        SHLI             R12, R7, 16   # 0x26aa
        C_AND            R7, R0   # 0x26ae
        C_OR             R12, R10   # 0x26b0
        AND              R10, R2, R0, R0   # 0x26b2
        C_OR             R2, R7   # 0x26b6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x26b8
        BRA_PRED         4, L267a   # 0x26bc
        C_BRA            L271a   # 0x26c0
L26c2:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x26c2
        MOVI             R9, 0   # 0x26c6
        C_MOV            R12, R8   # 0x26ca
        C_MOV            R10, R14   # 0x26cc
        BRA_PRED         0, L271a   # 0x26ce
L26d2:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x26d2
        LD_GLOBAL_IDX    R7, R12, R10, 0, 12   # 0x26d6
        SHRI             R13, R2, 16   # 0x26da
        SHLI             R7, R7, 16   # 0x26de
        C_AND            R2, R0   # 0x26e2
        C_OR             R7, R13   # 0x26e4
        SZ_GLOBAL_LD_U16 R2, R7, R2, 0, 0   # 0x26e6
        C_XOR            R2, R5   # 0x26ea
        ANDI             R2, R2, 255   # 0x26ec
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x26f0
        BRA_PRED         0, L2720   # 0x26f4
        LD_GLOBAL_IDX    R2, R12, R10, 0, 0   # 0x26f8
        LD_GLOBAL_IDX    R7, R12, R10, 0, 4   # 0x26fc
        SHRI             R10, R2, 16   # 0x2700
        SHLI             R12, R7, 16   # 0x2704
        C_AND            R7, R0   # 0x2708
        C_OR             R12, R10   # 0x270a
        AND              R10, R2, R0, R0   # 0x270c
        C_OR             R2, R7   # 0x2710
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2712
        BRA_PRED         0, L26d2   # 0x2716
L271a:  MOVI             R10, 0   # 0x271a
        C_BRA            L2722   # 0x271e
L2720:  C_MOV            R9, R12   # 0x2720
L2722:  ST_LOCAL         R6, 168   # 0x2722
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2726
        BRA_PRED         0, L2790   # 0x272a
        C_MOV            R6, R8   # 0x272e
        MOVI             R13, 0   # 0x2730
        MOVI             R2, 0   # 0x2734
        C_MOV            R12, R14   # 0x2738
L273a:  C_MOV            R4, R12   # 0x273a
        C_MOV            R11, R6   # 0x273c
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x273e
        LD_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2742
        SHLI             R14, R13, 16   # 0x2746
        ADD              R8, R14, R2, R0   # 0x274a
        SHRI             R13, R13, 16   # 0x274e
        ST_GLOBAL_IDX    R8, R11, R4, 0, 0   # 0x2752
        SHRI             R1, R7, 16   # 0x2756
        SHLI             R12, R3, 16   # 0x275a
        OR               R6, R12, R1, R0   # 0x275e
        OR               R1, R14, R2, R0   # 0x2762
        C_AND            R2, R14   # 0x2766
        AND              R12, R7, R0, R0   # 0x2768
        C_ANDN           R1, R8   # 0x276c
        C_MOV            R8, R11   # 0x276e
        C_OR             R1, R2   # 0x2770
        SHRI             R1, R1, 31   # 0x2772
        C_ADD            R1, R13   # 0x2776
        ST_GLOBAL_IDX    R1, R8, R4, 0, 4   # 0x2778
        AND              R1, R3, R0, R0   # 0x277c
        C_OR             R1, R7   # 0x2780
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2782
        C_MOV            R13, R8   # 0x2786
        C_MOV            R2, R4   # 0x2788
        BRA_PRED         0, L273a   # 0x278a
        C_BRA            L2798   # 0x278e
L2790:  MOVI             R8, 0   # 0x2790
        MOVI             R4, 0   # 0x2794
L2798:  SHLI             R1, R9, 16   # 0x2798
        SHRI             R3, R9, 16   # 0x279c
        ADD              R2, R1, R10, R0   # 0x27a0
        OR               R7, R1, R10, R0   # 0x27a4
        C_AND            R1, R10   # 0x27a8
        C_ANDN           R7, R2   # 0x27aa
        C_OR             R1, R7   # 0x27ac
        SHRI             R1, R1, 31   # 0x27ae
        C_ADD            R1, R3   # 0x27b2
        C_OR             R1, R2   # 0x27b4
        SETP_NE_NPI      P0, R0, R1, 0   # 0x27b6
        BRA_PRED         0, L2804   # 0x27ba
        LD_LOCAL         R1, 116   # 0x27be
        C_ADDI           R1, 1   # 0x27c2
        ST_LOCAL         R1, 116   # 0x27c4
        LD_GLOBAL_IDX    R1, R8, R4, 0, 0   # 0x27c8
        LD_GLOBAL_IDX    R2, R8, R4, 0, 4   # 0x27cc
        SHRI             R3, R1, 16   # 0x27d0
        SHLI             R2, R2, 16   # 0x27d4
        C_AND            R1, R0   # 0x27d8
        C_OR             R2, R3   # 0x27da
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x27dc
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x27e0
        C_MOV            R14, R4   # 0x27e4
        SHRI             R2, R3, 16   # 0x27e6
        SHLI             R1, R1, 16   # 0x27ea
        C_OR             R1, R2   # 0x27ee
        AND              R2, R3, R0, R0   # 0x27f0
        SZ_GLOBAL_LD_U16 R1, R1, R2, 0, 0   # 0x27f4
        LD_LOCAL         R6, 168   # 0x27f8
        C_SHRI           R1, 8   # 0x27fc
        ANDI             R11, R1, 1   # 0x27fe
        C_BRA            L288e   # 0x2802
L2804:  LD_LOCAL         R1, 104   # 0x2804
        C_ADDI           R1, 1   # 0x2808
        ST_LOCAL         R1, 104   # 0x280a
        LD_GLOBAL_IDX    R1, R9, R10, 0, 8   # 0x280e
        LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x2812
        SHRI             R3, R1, 16   # 0x2816
        SHLI             R2, R2, 16   # 0x281a
        C_AND            R1, R0   # 0x281e
        C_OR             R2, R3   # 0x2820
        SZ_GLOBAL_LD_U16 R1, R2, R1, 0, 0   # 0x2822
        SHRI             R2, R1, 9   # 0x2826
        C_AND            R1, R2   # 0x282a
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x282c
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x2830
        ANDI             R11, R1, 1   # 0x2834
        AND              R1, R12, R0, R0   # 0x2838
        C_OR             R1, R2   # 0x283c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x283e
        LD_LOCAL         R6, 168   # 0x2842
        BRA_PRED         0, L288c   # 0x2846
        SHRI             R1, R2, 16   # 0x284a
        SHLI             R3, R12, 16   # 0x284e
        C_AND            R2, R0   # 0x2852
        C_OR             R1, R3   # 0x2854
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x2856
        SZ_GLOBAL_LD_U16 R7, R1, R2, 0, 4   # 0x285a
        ST_GLOBAL_IDX    R3, R9, R10, 0, 0   # 0x285e
        ST_GLOBAL_IDX    R7, R9, R10, 0, 4   # 0x2862
        LD_GLOBAL_IDX    R3, R8, R4, 0, 0   # 0x2866
        SZ_GLOBAL_LD_U16 R7, R8, R4, 0, 4   # 0x286a
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x286e
        SHLI             R3, R1, 16   # 0x2872
        ST_GLOBAL_IDX    R7, R1, R2, 0, 4   # 0x2876
        C_MOV            R14, R4   # 0x287a
        SHRI             R1, R1, 16   # 0x287c
        C_OR             R2, R3   # 0x2880
        ST_GLOBAL_IDX    R2, R8, R14, 0, 0   # 0x2882
        ST_GLOBAL_IDX    R1, R8, R14, 0, 4   # 0x2886
        C_BRA            L288e   # 0x288a
L288c:  C_MOV            R14, R4   # 0x288c
L288e:  LD_LOCAL         R7, 100   # 0x288e
        LD_LOCAL         R4, 108   # 0x2892
        MOVI             R1, 32768   # 0x2896
        C_ADDI           R5, 1   # 0x289a
        C_ANDN           R1, R6   # 0x289c
        C_SHRI           R1, 15   # 0x289e
        C_ADD            R6, R1   # 0x28a0
        AND              R1, R5, R0, R0   # 0x28a2
        AND              R2, R4, R0, R0   # 0x28a6
        C_ADD            R7, R11   # 0x28aa
        SETP_NE_NP       P0, R0, R1, R2   # 0x28ac
        BRA_PRED         0, L2630   # 0x28b0
        LD_LOCAL         R0, 128   # 0x28b4
        ANDI             R1, R0, 255   # 0x28b8
        LD_LOCAL         R0, 104   # 0x28bc
        LD_LOCAL         R2, 116   # 0x28c0
        LD_LOCAL         R3, 124   # 0x28c4
        C_SHLI           R0, 2   # 0x28c8
        C_SUB            R0, R2   # 0x28ca
        C_ADD            R0, R7   # 0x28cc
        C_BRA            L28da   # 0x28ce
L28d0:  MOVI             R1, 0   # 0x28d0
        C_MOV            R6, R3   # 0x28d4
        MOVI             R0, 0   # 0x28d6
L28da:  ST_LOCAL         R1, 180   # 0x28da
        ST_LOCAL         R6, 168   # 0x28de
        ST_LOCAL         R0, 172   # 0x28e2
        SHLI             R0, R3, 16   # 0x28e6
        SRAI             R0, R0, 16   # 0x28ea
        SETP_LT_NPI      P0, R0, R0, 1   # 0x28ee
        BRA_PRED         0, L2dfa   # 0x28f2
        MOVI             R4, 1   # 0x28f6
        MOVI             R10, 65535   # 0x28fa
        MOVI             R9, 0   # 0x28fe
L2902:  MOVI             R0, 0   # 0x2902
        ST_LOCAL         R0, 108   # 0x2906
        MOVI             R5, 0   # 0x290a
        MOVI             R13, 0   # 0x290e
        C_MOV            R11, R14   # 0x2912
        ST_LOCAL         R0, 148   # 0x2914
        ST_LOCAL         R0, 152   # 0x2918
        ST_LOCAL         R4, 160   # 0x291c
L2920:  SETP_LT_NPI      P0, R0, R4, 1   # 0x2920
        BRA_PRED         0, L2962   # 0x2924
        C_MOV            R0, R8   # 0x2928
        MOVI             R2, 0   # 0x292a
        C_MOV            R1, R11   # 0x292e
L2930:  LD_GLOBAL_IDX    R3, R0, R1, 0, 0   # 0x2930
        LD_GLOBAL_IDX    R0, R0, R1, 0, 4   # 0x2934
        AND              R1, R0, R10, R0   # 0x2938
        C_OR             R1, R3   # 0x293c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x293e
        BRA_PRED         4, L296c   # 0x2942
        C_ADDI           R2, 1   # 0x2946
        SHRI             R1, R3, 16   # 0x2948
        SHLI             R0, R0, 16   # 0x294c
        C_OR             R0, R1   # 0x2950
        AND              R1, R3, R10, R0   # 0x2952
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2956
        BRA_PRED         4, L2930   # 0x295a
        C_MOV            R6, R4   # 0x295e
        C_BRA            L2978   # 0x2960
L2962:  MOVI             R6, 0   # 0x2962
        C_MOV            R0, R8   # 0x2966
        C_MOV            R1, R11   # 0x2968
        C_BRA            L2978   # 0x296a
L296c:  ADDI             R6, R2, 1   # 0x296c
        MOVI             R0, 0   # 0x2970
        MOVI             R1, 0   # 0x2974
L2978:  ADDI             R2, R5, 1   # 0x2978
        ST_LOCAL         R5, 164   # 0x297c
        ST_LOCAL         R2, 156   # 0x2980
        C_MOV            R2, R8   # 0x2984
        C_MOV            R3, R11   # 0x2986
        ST_LOCAL         R4, 104   # 0x2988
L298c:  C_MOV            R12, R2   # 0x298c
        C_MOV            R7, R3   # 0x298e
        C_MOV            R8, R0   # 0x2990
        C_MOV            R11, R1   # 0x2992
L2994:  SETP_LT_NP       P0, R0, R9, R6   # 0x2994
        BRA_PRED         0, L29ce   # 0x2998
        LD_LOCAL         R0, 104   # 0x299c
        SHRI             R2, R8, 16   # 0x29a0
        SETP_LT_NPI      P0, R0, R0, 1   # 0x29a4
        SHLI             R0, R8, 16   # 0x29a8
        ADD              R1, R0, R11, R0   # 0x29ac
        OR               R3, R0, R11, R0   # 0x29b0
        C_AND            R0, R11   # 0x29b4
        C_ANDN           R3, R1   # 0x29b6
        C_OR             R0, R3   # 0x29b8
        SHRI             R0, R0, 31   # 0x29ba
        C_ADD            R0, R2   # 0x29be
        C_OR             R0, R1   # 0x29c0
        BRA_PRED         0, L2dc8   # 0x29c2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x29c6
        BRA_PRED         0, L2dc8   # 0x29ca
L29ce:  SETP_NE_NPI      P0, R0, R6, 0   # 0x29ce
        BRA_PRED         4, L2ad6   # 0x29d2
        LD_LOCAL         R0, 104   # 0x29d6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x29da
        BRA_PRED         0, L2b02   # 0x29de
        SHLI             R0, R8, 16   # 0x29e2
        SHRI             R2, R8, 16   # 0x29e6
        ADD              R1, R0, R11, R0   # 0x29ea
        OR               R3, R0, R11, R0   # 0x29ee
        C_AND            R0, R11   # 0x29f2
        C_ANDN           R3, R1   # 0x29f4
        C_OR             R0, R3   # 0x29f6
        SHRI             R0, R0, 31   # 0x29f8
        C_ADD            R0, R2   # 0x29fc
        C_OR             R0, R1   # 0x29fe
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a00
        BRA_PRED         4, L2b02   # 0x2a04
        LD_GLOBAL_IDX    R0, R12, R7, 0, 8   # 0x2a08
        LD_GLOBAL_IDX    R1, R12, R7, 0, 12   # 0x2a0c
        LD_GLOBAL_IDX    R3, R8, R11, 0, 8   # 0x2a10
        SHRI             R2, R0, 16   # 0x2a14
        SHLI             R1, R1, 16   # 0x2a18
        AND              R4, R0, R10, R0   # 0x2a1c
        C_OR             R2, R1   # 0x2a20
        LD_GLOBAL_IDX    R1, R8, R11, 0, 12   # 0x2a22
        SZ_GLOBAL_LD_U16 R9, R2, R4, 0, 0   # 0x2a26
        ANDI             R0, R9, 128   # 0x2a2a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2a2e
        ST_LOCAL         R6, 100   # 0x2a32
        ST_LOCAL         R7, 116   # 0x2a36
        BRA_PRED         4, L2b0e   # 0x2a3a
        SHRI             R0, R9, 3   # 0x2a3e
        ST_LOCAL         R4, 136   # 0x2a42
        ST_LOCAL         R2, 132   # 0x2a46
        ST_LOCAL         R1, 128   # 0x2a4a
        ST_LOCAL         R3, 124   # 0x2a4e
        C_ANDI           R0, 15   # 0x2a52
        MULI             R3, R0, 17   # 0x2a54
        ANDI             R0, R9, 7   # 0x2a58
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2a5c
        ST_LOCAL         R12, 140   # 0x2a60
        BRA_PRED         0, L2b14   # 0x2a64
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a68
        C_MOV            R1, R9   # 0x2a6c
        BRA_PRED         0, L2b4a   # 0x2a6e
        MOVI             R1, 34   # 0x2a72
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2a76
        MOVI             R4, 65535   # 0x2a7a
        SEL              R6, 0, R3, R1, R0   # 0x2a7e
        LD_LOCAL         R12, 112   # 0x2a82
        LD_LOCAL         R10, 120   # 0x2a86
        LD_GLOBAL_IDX    R1, R10, R12, 0, 40   # 0x2a8a
        LD_GLOBAL_IDX    R0, R10, R12, 0, 32   # 0x2a8e
        LD_GLOBAL_IDX    R2, R10, R12, 0, 36   # 0x2a92
        SZ_GLOBAL_LD_U16 R5, R10, R12, 0, 2   # 0x2a96
        SHRI             R3, R0, 16   # 0x2a9a
        SHLI             R2, R2, 16   # 0x2a9e
        C_OR             R2, R3   # 0x2aa2
        AND              R3, R0, R4, R0   # 0x2aa4
        SZ_GLOBAL_LD_U16 R4, R10, R12, 0, 0   # 0x2aa8
        SZ_GLOBAL_LD_U16 R0, R10, R12, 0, 96   # 0x2aac
        ST_GLOBAL        R0, R15, 32   # 0x2ab0
        CALL             R14, 127597   # 0x2ab4
        MOVI             R15, 2   # 0x2ab8
        LD_GLOBAL        R15, R15, 24   # 0x2abc
        SRD              R3, 3   # 0x2ac0
        SZ_GLOBAL_LD_U16 R0, R10, R12, 0, 102   # 0x2ac2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ac6
        C_ADD            R15, R3   # 0x2aca
        BRA_PRED         0, L2b4a   # 0x2acc
        SZ_GLOBAL_ST_16  R1, R10, R12, 0, 102   # 0x2ad0
        C_BRA            L2b4a   # 0x2ad4
L2ad6:  LD_GLOBAL_IDX    R1, R8, R11, 0, 0   # 0x2ad6
        LD_GLOBAL_IDX    R0, R8, R11, 0, 4   # 0x2ada
        SHRI             R2, R1, 16   # 0x2ade
        SHLI             R0, R0, 16   # 0x2ae2
        C_AND            R1, R10   # 0x2ae6
        C_OR             R0, R2   # 0x2ae8
        LD_LOCAL         R2, 104   # 0x2aea
        ADDI             R2, R2, -1   # 0x2aee
        ST_LOCAL         R2, 104   # 0x2af2
        MOVI             R2, 0   # 0x2af6
        ST_LOCAL         R2, 100   # 0x2afa
        BRA              L2d1a   # 0x2afe
L2b02:  LD_GLOBAL_IDX    R0, R12, R7, 0, 0   # 0x2b02
        LD_GLOBAL_IDX    R1, R12, R7, 0, 4   # 0x2b06
        BRA              L2d30   # 0x2b0a
L2b0e:  ANDI             R2, R9, 127   # 0x2b0e
        C_BRA            L2ba8   # 0x2b12
L2b14:  LD_LOCAL         R0, 112   # 0x2b14
        LD_LOCAL         R10, 120   # 0x2b18
        SZ_GLOBAL_LD_U16 R4, R10, R0, 0, 96   # 0x2b1c
        ADDI             R2, R0, 64   # 0x2b20
        C_MOV            R1, R10   # 0x2b24
        CALL             R14, 128827   # 0x2b26
        MOVI             R15, 2   # 0x2b2a
        LD_GLOBAL        R15, R15, 24   # 0x2b2e
        SRD              R3, 3   # 0x2b32
        LD_LOCAL         R2, 112   # 0x2b34
        SZ_GLOBAL_LD_U16 R0, R10, R2, 0, 100   # 0x2b38
        C_ADD            R15, R3   # 0x2b3c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b3e
        BRA_PRED         0, L2b4a   # 0x2b42
        SZ_GLOBAL_ST_16  R1, R10, R2, 0, 100   # 0x2b46
L2b4a:  LD_LOCAL         R7, 112   # 0x2b4a
        LD_LOCAL         R10, 120   # 0x2b4e
        MOVI             R0, 65535   # 0x2b52
        SZ_GLOBAL_LD_U16 R2, R10, R7, 0, 96   # 0x2b56
        C_MOV            R12, R1   # 0x2b5a
        AND              R1, R12, R0, R0   # 0x2b5c
        CALL             R14, 130135   # 0x2b60
        MOVI             R15, 2   # 0x2b64
        ANDI             R2, R12, 127   # 0x2b68
        LD_GLOBAL        R15, R15, 24   # 0x2b6c
        SRD              R3, 3   # 0x2b70
        SZ_GLOBAL_ST_16  R1, R10, R7, 0, 96   # 0x2b72
        MOVI             R0, 65280   # 0x2b76
        C_AND            R0, R9   # 0x2b7a
        MOVI             R10, 65535   # 0x2b7c
        LD_LOCAL         R1, 132   # 0x2b80
        C_OR             R0, R2   # 0x2b84
        ORI              R0, R0, 128   # 0x2b86
        C_ADD            R15, R3   # 0x2b8a
        LD_LOCAL         R3, 136   # 0x2b8c
        SZ_GLOBAL_ST_16  R0, R1, R3, 0, 0   # 0x2b90
        LD_LOCAL         R6, 100   # 0x2b94
        LD_LOCAL         R7, 116   # 0x2b98
        LD_LOCAL         R3, 124   # 0x2b9c
        LD_LOCAL         R1, 128   # 0x2ba0
        LD_LOCAL         R12, 140   # 0x2ba4
L2ba8:  SHRI             R0, R3, 16   # 0x2ba8
        SHLI             R1, R1, 16   # 0x2bac
        C_AND            R3, R10   # 0x2bb0
        C_OR             R1, R0   # 0x2bb2
        SZ_GLOBAL_LD_U16 R9, R1, R3, 0, 0   # 0x2bb4
        ANDI             R0, R9, 128   # 0x2bb8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2bbc
        BRA_PRED         4, L2c58   # 0x2bc0
        SHRI             R0, R9, 3   # 0x2bc4
        ST_LOCAL         R3, 132   # 0x2bc8
        ST_LOCAL         R1, 128   # 0x2bcc
        ST_LOCAL         R2, 124   # 0x2bd0
        C_ANDI           R0, 15   # 0x2bd4
        MULI             R3, R0, 17   # 0x2bd6
        ANDI             R0, R9, 7   # 0x2bda
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2bde
        ST_LOCAL         R13, 144   # 0x2be2
        BRA_PRED         0, L2c5e   # 0x2be6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2bea
        C_MOV            R1, R9   # 0x2bee
        BRA_PRED         0, L2c94   # 0x2bf0
        MOVI             R1, 34   # 0x2bf4
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2bf8
        MOVI             R4, 65535   # 0x2bfc
        SEL              R6, 0, R3, R1, R0   # 0x2c00
        LD_LOCAL         R13, 112   # 0x2c04
        LD_LOCAL         R10, 120   # 0x2c08
        LD_GLOBAL_IDX    R1, R10, R13, 0, 40   # 0x2c0c
        LD_GLOBAL_IDX    R0, R10, R13, 0, 32   # 0x2c10
        LD_GLOBAL_IDX    R2, R10, R13, 0, 36   # 0x2c14
        SZ_GLOBAL_LD_U16 R5, R10, R13, 0, 2   # 0x2c18
        SHRI             R3, R0, 16   # 0x2c1c
        SHLI             R2, R2, 16   # 0x2c20
        C_OR             R2, R3   # 0x2c24
        AND              R3, R0, R4, R0   # 0x2c26
        SZ_GLOBAL_LD_U16 R4, R10, R13, 0, 0   # 0x2c2a
        SZ_GLOBAL_LD_U16 R0, R10, R13, 0, 96   # 0x2c2e
        ST_GLOBAL        R0, R15, 32   # 0x2c32
        CALL             R14, 127404   # 0x2c36
        MOVI             R15, 2   # 0x2c3a
        LD_GLOBAL        R15, R15, 24   # 0x2c3e
        SRD              R3, 3   # 0x2c42
        SZ_GLOBAL_LD_U16 R0, R10, R13, 0, 102   # 0x2c44
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2c48
        C_ADD            R15, R3   # 0x2c4c
        BRA_PRED         0, L2c94   # 0x2c4e
        SZ_GLOBAL_ST_16  R1, R10, R13, 0, 102   # 0x2c52
        C_BRA            L2c94   # 0x2c56
L2c58:  ANDI             R0, R9, 127   # 0x2c58
        C_BRA            L2cea   # 0x2c5c
L2c5e:  LD_LOCAL         R0, 112   # 0x2c5e
        LD_LOCAL         R10, 120   # 0x2c62
        SZ_GLOBAL_LD_U16 R4, R10, R0, 0, 96   # 0x2c66
        ADDI             R2, R0, 64   # 0x2c6a
        C_MOV            R1, R10   # 0x2c6e
        CALL             R14, 128662   # 0x2c70
        MOVI             R15, 2   # 0x2c74
        LD_GLOBAL        R15, R15, 24   # 0x2c78
        SRD              R3, 3   # 0x2c7c
        LD_LOCAL         R2, 112   # 0x2c7e
        SZ_GLOBAL_LD_U16 R0, R10, R2, 0, 100   # 0x2c82
        C_ADD            R15, R3   # 0x2c86
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2c88
        BRA_PRED         0, L2c94   # 0x2c8c
        SZ_GLOBAL_ST_16  R1, R10, R2, 0, 100   # 0x2c90
L2c94:  LD_LOCAL         R7, 112   # 0x2c94
        LD_LOCAL         R10, 120   # 0x2c98
        MOVI             R0, 65535   # 0x2c9c
        SZ_GLOBAL_LD_U16 R2, R10, R7, 0, 96   # 0x2ca0
        C_MOV            R13, R1   # 0x2ca4
        AND              R1, R13, R0, R0   # 0x2ca6
        CALL             R14, 129970   # 0x2caa
        MOVI             R15, 2   # 0x2cae
        ANDI             R0, R13, 127   # 0x2cb2
        LD_GLOBAL        R15, R15, 24   # 0x2cb6
        SRD              R3, 3   # 0x2cba
        SZ_GLOBAL_ST_16  R1, R10, R7, 0, 96   # 0x2cbc
        MOVI             R1, 65280   # 0x2cc0
        LD_LOCAL         R2, 128   # 0x2cc4
        C_AND            R1, R9   # 0x2cc8
        C_OR             R1, R0   # 0x2cca
        ORI              R1, R1, 128   # 0x2ccc
        C_ADD            R15, R3   # 0x2cd0
        LD_LOCAL         R3, 132   # 0x2cd2
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2cd6
        LD_LOCAL         R6, 100   # 0x2cda
        LD_LOCAL         R7, 116   # 0x2cde
        LD_LOCAL         R2, 124   # 0x2ce2
        LD_LOCAL         R13, 144   # 0x2ce6
L2cea:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2cea
        MOVI             R9, 0   # 0x2cee
        BRA_PRED         4, L2d24   # 0x2cf2
        LD_GLOBAL_IDX    R1, R8, R11, 0, 0   # 0x2cf6
        LD_GLOBAL_IDX    R0, R8, R11, 0, 4   # 0x2cfa
        MOVI             R10, 65535   # 0x2cfe
        SHRI             R2, R1, 16   # 0x2d02
        SHLI             R0, R0, 16   # 0x2d06
        C_AND            R1, R10   # 0x2d0a
        C_OR             R0, R2   # 0x2d0c
        LD_LOCAL         R2, 104   # 0x2d0e
        ADDI             R2, R2, -1   # 0x2d12
        ST_LOCAL         R2, 104   # 0x2d16
L2d1a:  C_MOV            R2, R12   # 0x2d1a
        C_MOV            R3, R7   # 0x2d1c
        C_MOV            R4, R8   # 0x2d1e
        C_MOV            R5, R11   # 0x2d20
        C_BRA            L2d4e   # 0x2d22
L2d24:  LD_GLOBAL_IDX    R0, R12, R7, 0, 0   # 0x2d24
        LD_GLOBAL_IDX    R1, R12, R7, 0, 4   # 0x2d28
        MOVI             R10, 65535   # 0x2d2c
L2d30:  SHRI             R2, R0, 16   # 0x2d30
        SHLI             R1, R1, 16   # 0x2d34
        C_OR             R2, R1   # 0x2d38
        ADDI             R6, R6, -1   # 0x2d3a
        ST_LOCAL         R6, 100   # 0x2d3e
        AND              R3, R0, R10, R0   # 0x2d42
        C_MOV            R0, R8   # 0x2d46
        C_MOV            R1, R11   # 0x2d48
        C_MOV            R4, R12   # 0x2d4a
        C_MOV            R5, R7   # 0x2d4c
L2d4e:  LD_LOCAL         R11, 108   # 0x2d4e
        SHLI             R6, R11, 16   # 0x2d52
        SHRI             R14, R11, 16   # 0x2d56
        ADD              R7, R6, R13, R0   # 0x2d5a
        OR               R8, R6, R13, R0   # 0x2d5e
        C_AND            R6, R13   # 0x2d62
        C_ANDN           R8, R7   # 0x2d64
        C_OR             R6, R8   # 0x2d66
        SHRI             R6, R6, 31   # 0x2d68
        C_ADD            R6, R14   # 0x2d6c
        C_OR             R6, R7   # 0x2d6e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2d70
        BRA_PRED         0, L2db2   # 0x2d74
        SHLI             R6, R4, 16   # 0x2d78
        SHRI             R14, R4, 16   # 0x2d7c
        ADD              R7, R6, R5, R0   # 0x2d80
        OR               R8, R6, R5, R0   # 0x2d84
        C_AND            R6, R5   # 0x2d88
        ST_GLOBAL_IDX    R7, R11, R13, 0, 0   # 0x2d8a
        C_ANDN           R8, R7   # 0x2d8e
        C_OR             R6, R8   # 0x2d90
        SHRI             R6, R6, 31   # 0x2d92
        C_ADD            R6, R14   # 0x2d96
        ST_GLOBAL_IDX    R6, R11, R13, 0, 4   # 0x2d98
        C_MOV            R12, R2   # 0x2d9c
        C_MOV            R7, R3   # 0x2d9e
        C_MOV            R8, R0   # 0x2da0
        C_MOV            R11, R1   # 0x2da2
        ST_LOCAL         R4, 108   # 0x2da4
        C_MOV            R13, R5   # 0x2da8
        LD_LOCAL         R6, 100   # 0x2daa
        BRA              L2994   # 0x2dae
L2db2:  ST_LOCAL         R4, 148   # 0x2db2
        ST_LOCAL         R5, 152   # 0x2db6
        ST_LOCAL         R4, 108   # 0x2dba
        C_MOV            R13, R5   # 0x2dbe
        LD_LOCAL         R6, 100   # 0x2dc0
        BRA              L298c   # 0x2dc4
L2dc8:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dc8
        LD_LOCAL         R4, 160   # 0x2dcc
        LD_LOCAL         R5, 156   # 0x2dd0
        BRA_PRED         4, L2920   # 0x2dd4
        LD_LOCAL         R0, 108   # 0x2dd8
        C_SHLI           R4, 1   # 0x2ddc
        ST_GLOBAL_IDX    R9, R0, R13, 0, 0   # 0x2dde
        ST_GLOBAL_IDX    R9, R0, R13, 0, 4   # 0x2de2
        LD_LOCAL         R0, 164   # 0x2de6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2dea
        LD_LOCAL         R8, 148   # 0x2dee
        LD_LOCAL         R14, 152   # 0x2df2
        BRA_PRED         0, L2902   # 0x2df6
L2dfa:  LD_GLOBAL_IDX    R1, R8, R14, 0, 0   # 0x2dfa
        LD_GLOBAL_IDX    R0, R8, R14, 0, 4   # 0x2dfe
        C_MOV            R12, R14   # 0x2e02
        SHRI             R2, R1, 16   # 0x2e04
        SHLI             R0, R0, 16   # 0x2e08
        OR               R3, R0, R2, R0   # 0x2e0c
        MOVI             R0, 65535   # 0x2e10
        AND              R4, R1, R0, R0   # 0x2e14
        LD_GLOBAL_IDX    R1, R3, R4, 0, 0   # 0x2e18
        LD_GLOBAL_IDX    R2, R3, R4, 0, 4   # 0x2e1c
        C_MOV            R11, R8   # 0x2e20
        SHRI             R5, R1, 16   # 0x2e22
        SHLI             R2, R2, 16   # 0x2e26
        AND              R9, R1, R0, R0   # 0x2e2a
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2e2e
        OR               R8, R2, R5, R0   # 0x2e32
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2e36
        LD_GLOBAL_IDX    R5, R8, R9, 0, 8   # 0x2e3a
        SZ_GLOBAL_LD_U16 R6, R8, R9, 0, 12   # 0x2e3e
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2e42
        AND              R5, R2, R0, R0   # 0x2e46
        ST_GLOBAL_IDX    R6, R3, R4, 0, 12   # 0x2e4a
        ST_GLOBAL_IDX    R1, R8, R9, 0, 8   # 0x2e4e
        ST_GLOBAL_IDX    R5, R8, R9, 0, 12   # 0x2e52
        LD_GLOBAL_IDX    R5, R8, R9, 0, 0   # 0x2e56
        SZ_GLOBAL_LD_U16 R6, R8, R9, 0, 4   # 0x2e5a
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2e5e
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2e62
        MOVI             R3, 0   # 0x2e66
        MOVI48           R4, 4294967295   # 0x2e6a
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x2e70
        ST_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x2e74
        LD_LOCAL         R6, 168   # 0x2e78
        SHLI             R3, R6, 16   # 0x2e7c
        SRAI             R3, R3, 16   # 0x2e80
        SETP_LT_NP       P0, R0, R4, R3   # 0x2e84
        ST_LOCAL         R11, 148   # 0x2e88
        ST_LOCAL         R12, 152   # 0x2e8c
        BRA_PRED         4, L2ee2   # 0x2e90
L2e94:  LD_GLOBAL_IDX    R3, R11, R12, 0, 8   # 0x2e94
        LD_GLOBAL_IDX    R4, R11, R12, 0, 12   # 0x2e98
        SHRI             R5, R3, 16   # 0x2e9c
        SHLI             R4, R4, 16   # 0x2ea0
        C_AND            R3, R0   # 0x2ea4
        C_OR             R4, R5   # 0x2ea6
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2ea8
        AND              R4, R6, R0, R0   # 0x2eac
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2eb0
        BRA_PRED         0, L2f32   # 0x2eb4
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2eb8
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2ebc
        SHRI             R5, R3, 16   # 0x2ec0
        SHLI             R6, R4, 16   # 0x2ec4
        C_AND            R4, R0   # 0x2ec8
        AND              R12, R3, R0, R0   # 0x2eca
        OR               R11, R6, R5, R0   # 0x2ece
        LD_LOCAL         R6, 168   # 0x2ed2
        C_OR             R3, R4   # 0x2ed6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ed8
        BRA_PRED         4, L2e94   # 0x2edc
        C_BRA            L2f2a   # 0x2ee0
L2ee2:  LD_LOCAL         R7, 180   # 0x2ee2
L2ee6:  LD_GLOBAL_IDX    R3, R11, R12, 0, 8   # 0x2ee6
        LD_GLOBAL_IDX    R4, R11, R12, 0, 12   # 0x2eea
        SHRI             R5, R3, 16   # 0x2eee
        SHLI             R4, R4, 16   # 0x2ef2
        C_AND            R3, R0   # 0x2ef6
        C_OR             R4, R5   # 0x2ef8
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2efa
        SETP_EQ_NP       P0, R0, R3, R7   # 0x2efe
        BRA_PRED         0, L2f32   # 0x2f02
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2f06
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2f0a
        SHLI             R6, R4, 16   # 0x2f0e
        C_AND            R4, R0   # 0x2f12
        SHRI             R5, R3, 16   # 0x2f14
        AND              R12, R3, R0, R0   # 0x2f18
        C_OR             R3, R4   # 0x2f1c
        OR               R11, R6, R5, R0   # 0x2f1e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2f22
        BRA_PRED         0, L2ee6   # 0x2f26
L2f2a:  MOVI             R11, 0   # 0x2f2a
        MOVI             R12, 0   # 0x2f2e
L2f32:  SHLI             R4, R11, 16   # 0x2f32
        SHRI             R6, R11, 16   # 0x2f36
        SHRI             R3, R1, 16   # 0x2f3a
        SHLI             R2, R2, 16   # 0x2f3e
        ADD              R5, R4, R12, R0   # 0x2f42
        OR               R7, R4, R12, R0   # 0x2f46
        C_AND            R4, R12   # 0x2f4a
        C_ANDN           R7, R5   # 0x2f4c
        C_OR             R4, R7   # 0x2f4e
        SHRI             R4, R4, 31   # 0x2f50
        C_ADD            R4, R6   # 0x2f54
        C_OR             R4, R5   # 0x2f56
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2f58
        BRA_PRED         0, L2f84   # 0x2f5c
        LD_LOCAL         R5, 148   # 0x2f60
        LD_LOCAL         R6, 152   # 0x2f64
        LD_GLOBAL_IDX    R4, R5, R6, 0, 0   # 0x2f68
        LD_GLOBAL_IDX    R5, R5, R6, 0, 4   # 0x2f6c
        SHRI             R6, R4, 16   # 0x2f70
        SHLI             R5, R5, 16   # 0x2f74
        OR               R11, R5, R6, R0   # 0x2f78
        MOVI             R5, 65535   # 0x2f7c
        AND              R12, R4, R5, R0   # 0x2f80
L2f84:  C_OR             R2, R3   # 0x2f84
        ST_LOCAL         R2, 100   # 0x2f86
        C_AND            R0, R1   # 0x2f8a
        ST_LOCAL         R0, 104   # 0x2f8c
        SHLI             R0, R11, 16   # 0x2f90
        SHRI             R2, R11, 16   # 0x2f94
        ADD              R1, R0, R12, R0   # 0x2f98
        OR               R3, R0, R12, R0   # 0x2f9c
        C_AND            R0, R12   # 0x2fa0
        C_ANDN           R3, R1   # 0x2fa2
        C_OR             R0, R3   # 0x2fa4
        SHRI             R0, R0, 31   # 0x2fa6
        C_ADD            R0, R2   # 0x2faa
        C_OR             R0, R1   # 0x2fac
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2fae
        BRA_PRED         0, L301c   # 0x2fb2
        LD_LOCAL         R1, 148   # 0x2fb6
        LD_LOCAL         R2, 152   # 0x2fba
        MOVI             R13, 65535   # 0x2fbe
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x2fc2
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x2fc6
        SHRI             R2, R0, 16   # 0x2fca
        SHLI             R1, R1, 16   # 0x2fce
        C_AND            R0, R13   # 0x2fd2
        C_OR             R1, R2   # 0x2fd4
        SZ_GLOBAL_LD_S16 R10, R1, R0, 0, 0   # 0x2fd6
        LD_LOCAL         R1, 172   # 0x2fda
L2fde:  AND              R2, R1, R13, R0   # 0x2fde
        C_MOV            R1, R10   # 0x2fe2
        CALL             R14, 128009   # 0x2fe4
        MOVI             R15, 2   # 0x2fe8
        LD_GLOBAL        R15, R15, 24   # 0x2fec
        SRD              R3, 3   # 0x2ff0
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2ff2
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2ff6
        C_ADD            R15, R3   # 0x2ffa
        SHRI             R2, R0, 16   # 0x2ffc
        SHLI             R3, R4, 16   # 0x3000
        AND              R12, R0, R13, R0   # 0x3004
        OR               R11, R3, R2, R0   # 0x3008
        AND              R2, R4, R13, R0   # 0x300c
        C_OR             R0, R2   # 0x3010
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3012
        BRA_PRED         0, L2fde   # 0x3016
        C_BRA            L3020   # 0x301a
L301c:  LD_LOCAL         R1, 172   # 0x301c
L3020:  ST_LOCAL         R1, 172   # 0x3020
        MOVI             R14, 1   # 0x3024
        LD_LOCAL         R0, 148   # 0x3028
        LD_LOCAL         R2, 152   # 0x302c
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x3030
        LD_GLOBAL_IDX    R0, R0, R2, 0, 4   # 0x3034
        SHRI             R2, R1, 16   # 0x3038
        SHLI             R0, R0, 16   # 0x303c
        C_OR             R2, R0   # 0x3040
        MOVI             R0, 65535   # 0x3042
        C_AND            R1, R0   # 0x3046
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x3048
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x304c
        ST_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x3050
        ST_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x3054
        LD_LOCAL         R0, 100   # 0x3058
        LD_LOCAL         R4, 104   # 0x305c
        SHLI             R3, R0, 16   # 0x3060
        C_OR             R3, R4   # 0x3064
        SHRI             R4, R0, 16   # 0x3066
        MOVI             R0, 0   # 0x306a
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x306e
        ST_GLOBAL_IDX    R4, R2, R1, 0, 12   # 0x3072
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x3076
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x307a
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x307e
        SHLI             R3, R8, 16   # 0x3082
        ST_GLOBAL_IDX    R4, R8, R9, 0, 4   # 0x3086
        SHRI             R4, R8, 16   # 0x308a
        C_OR             R3, R9   # 0x308e
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x3090
        ST_GLOBAL_IDX    R4, R2, R1, 0, 4   # 0x3094
L3098:  LD_LOCAL         R9, 148   # 0x3098
        LD_LOCAL         R8, 152   # 0x309c
        MOVI             R3, 0   # 0x30a0
        ST_LOCAL         R3, 148   # 0x30a4
        MOVI             R11, 0   # 0x30a8
        MOVI             R1, 0   # 0x30ac
        MOVI             R2, 0   # 0x30b0
        ST_LOCAL         R3, 152   # 0x30b4
        ST_LOCAL         R14, 104   # 0x30b8
L30bc:  SETP_LT_NPI      P0, R0, R14, 1   # 0x30bc
        BRA_PRED         0, L3106   # 0x30c0
        C_MOV            R10, R9   # 0x30c4
        MOVI             R3, 0   # 0x30c6
        MOVI             R6, 65535   # 0x30ca
        C_MOV            R13, R8   # 0x30ce
L30d0:  LD_GLOBAL_IDX    R4, R10, R13, 0, 0   # 0x30d0
        LD_GLOBAL_IDX    R5, R10, R13, 0, 4   # 0x30d4
        C_AND            R6, R5   # 0x30d8
        C_OR             R6, R4   # 0x30da
        SETP_NE_NPI      P0, R0, R6, 0   # 0x30dc
        BRA_PRED         4, L3110   # 0x30e0
        SHRI             R6, R4, 16   # 0x30e4
        SHLI             R5, R5, 16   # 0x30e8
        C_ADDI           R3, 1   # 0x30ec
        OR               R10, R5, R6, R0   # 0x30ee
        MOVI             R6, 65535   # 0x30f2
        AND              R13, R4, R6, R0   # 0x30f6
        SETP_EQ_NP       P0, R0, R14, R3   # 0x30fa
        BRA_PRED         4, L30d0   # 0x30fe
        C_MOV            R7, R14   # 0x3102
        C_BRA            L311c   # 0x3104
L3106:  MOVI             R7, 0   # 0x3106
        C_MOV            R10, R9   # 0x310a
        C_MOV            R13, R8   # 0x310c
        C_BRA            L311c   # 0x310e
L3110:  ADDI             R7, R3, 1   # 0x3110
        MOVI             R10, 0   # 0x3114
        MOVI             R13, 0   # 0x3118
L311c:  ADDI             R3, R11, 1   # 0x311c
        ST_LOCAL         R11, 108   # 0x3120
        ST_LOCAL         R3, 100   # 0x3124
        C_MOV            R5, R9   # 0x3128
        C_MOV            R6, R8   # 0x312a
L312c:  C_MOV            R12, R5   # 0x312c
        C_MOV            R11, R6   # 0x312e
        C_MOV            R9, R10   # 0x3130
        C_MOV            R8, R13   # 0x3132
L3134:  SETP_LT_NP       P0, R0, R0, R7   # 0x3134
        MOVI             R13, 65535   # 0x3138
        BRA_PRED         0, L316e   # 0x313c
        SETP_LT_NPI      P0, R0, R14, 1   # 0x3140
        SHLI             R3, R9, 16   # 0x3144
        SHRI             R5, R9, 16   # 0x3148
        ADD              R4, R3, R8, R0   # 0x314c
        OR               R6, R3, R8, R0   # 0x3150
        C_AND            R3, R8   # 0x3154
        C_ANDN           R6, R4   # 0x3156
        C_OR             R3, R6   # 0x3158
        SHRI             R3, R3, 31   # 0x315a
        C_ADD            R3, R5   # 0x315e
        C_OR             R3, R4   # 0x3160
        BRA_PRED         0, L32c4   # 0x3162
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3166
        BRA_PRED         0, L32c4   # 0x316a
L316e:  SETP_NE_NPI      P0, R0, R7, 0   # 0x316e
        BRA_PRED         4, L322e   # 0x3172
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x3176
        BRA_PRED         0, L320a   # 0x317a
        SHLI             R3, R9, 16   # 0x317e
        SHRI             R5, R9, 16   # 0x3182
        ADD              R4, R3, R8, R0   # 0x3186
        OR               R6, R3, R8, R0   # 0x318a
        C_AND            R3, R8   # 0x318e
        C_ANDN           R6, R4   # 0x3190
        C_OR             R3, R6   # 0x3192
        SHRI             R3, R3, 31   # 0x3194
        C_ADD            R3, R5   # 0x3198
        C_OR             R3, R4   # 0x319a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x319c
        BRA_PRED         4, L320a   # 0x31a0
        LD_GLOBAL_IDX    R3, R12, R11, 0, 8   # 0x31a4
        LD_GLOBAL_IDX    R4, R12, R11, 0, 12   # 0x31a8
        SHRI             R5, R3, 16   # 0x31ac
        SHLI             R4, R4, 16   # 0x31b0
        C_AND            R3, R13   # 0x31b4
        C_OR             R4, R5   # 0x31b6
        LD_GLOBAL_IDX    R5, R9, R8, 0, 8   # 0x31b8
        LD_GLOBAL_IDX    R6, R9, R8, 0, 12   # 0x31bc
        SHRI             R10, R5, 16   # 0x31c0
        SHLI             R6, R6, 16   # 0x31c4
        C_AND            R5, R13   # 0x31c8
        C_OR             R6, R10   # 0x31ca
        SZ_GLOBAL_LD_U8  R10, R4, R3, 0, 1   # 0x31cc
        SZ_GLOBAL_ST_8   R10, R4, R3, 0, 0   # 0x31d0
        SZ_GLOBAL_LD_U8  R10, R6, R5, 0, 1   # 0x31d4
        SZ_GLOBAL_ST_8   R10, R6, R5, 0, 0   # 0x31d8
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x31dc
        SZ_GLOBAL_LD_U16 R4, R6, R5, 0, 2   # 0x31e0
        SHLI             R3, R3, 16   # 0x31e4
        SHLI             R4, R4, 16   # 0x31e8
        SRAI             R3, R3, 16   # 0x31ec
        SRAI             R4, R4, 16   # 0x31f0
        SETP_LT_NP       P0, R0, R4, R3   # 0x31f4
        BRA_PRED         4, L320a   # 0x31f8
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x31fc
        LD_GLOBAL_IDX    R4, R9, R8, 0, 4   # 0x3200
        ADDI             R14, R14, -1   # 0x3204
        C_BRA            L323e   # 0x3208
L320a:  LD_GLOBAL_IDX    R3, R12, R11, 0, 0   # 0x320a
        LD_GLOBAL_IDX    R4, R12, R11, 0, 4   # 0x320e
        ADDI             R7, R7, -1   # 0x3212
        C_MOV            R10, R9   # 0x3216
        SHRI             R5, R3, 16   # 0x3218
        SHLI             R4, R4, 16   # 0x321c
        AND              R6, R3, R13, R0   # 0x3220
        C_MOV            R13, R8   # 0x3224
        C_MOV            R3, R12   # 0x3226
        C_OR             R5, R4   # 0x3228
        C_MOV            R4, R11   # 0x322a
        C_BRA            L325a   # 0x322c
L322e:  LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x322e
        LD_GLOBAL_IDX    R4, R9, R8, 0, 4   # 0x3232
        ADDI             R14, R14, -1   # 0x3236
        MOVI             R7, 0   # 0x323a
L323e:  SHRI             R5, R3, 16   # 0x323e
        SHLI             R4, R4, 16   # 0x3242
        OR               R10, R4, R5, R0   # 0x3246
        MOVI             R4, 65535   # 0x324a
        AND              R13, R3, R4, R0   # 0x324e
        C_MOV            R5, R12   # 0x3252
        C_MOV            R6, R11   # 0x3254
        C_MOV            R3, R9   # 0x3256
        C_MOV            R4, R8   # 0x3258
L325a:  SHLI             R8, R1, 16   # 0x325a
        SHRI             R11, R1, 16   # 0x325e
        ADD              R9, R8, R2, R0   # 0x3262
        OR               R12, R8, R2, R0   # 0x3266
        C_AND            R8, R2   # 0x326a
        C_ANDN           R12, R9   # 0x326c
        C_OR             R8, R12   # 0x326e
        SHRI             R8, R8, 31   # 0x3270
        C_ADD            R8, R11   # 0x3274
        C_OR             R8, R9   # 0x3276
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x3278
        BRA_PRED         0, L32b4   # 0x327c
        SHLI             R8, R3, 16   # 0x3280
        SHRI             R11, R3, 16   # 0x3284
        ADD              R9, R8, R4, R0   # 0x3288
        OR               R12, R8, R4, R0   # 0x328c
        C_AND            R8, R4   # 0x3290
        ST_GLOBAL_IDX    R9, R1, R2, 0, 0   # 0x3292
        C_ANDN           R12, R9   # 0x3296
        C_OR             R8, R12   # 0x3298
        SHRI             R8, R8, 31   # 0x329a
        C_ADD            R8, R11   # 0x329e
        ST_GLOBAL_IDX    R8, R1, R2, 0, 4   # 0x32a0
        C_MOV            R12, R5   # 0x32a4
        C_MOV            R11, R6   # 0x32a6
        C_MOV            R9, R10   # 0x32a8
        C_MOV            R8, R13   # 0x32aa
        C_MOV            R1, R3   # 0x32ac
        C_MOV            R2, R4   # 0x32ae
        BRA              L3134   # 0x32b0
L32b4:  ST_LOCAL         R3, 148   # 0x32b4
        ST_LOCAL         R4, 152   # 0x32b8
        C_MOV            R1, R3   # 0x32bc
        C_MOV            R2, R4   # 0x32be
        BRA              L312c   # 0x32c0
L32c4:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x32c4
        LD_LOCAL         R14, 104   # 0x32c8
        LD_LOCAL         R11, 100   # 0x32cc
        BRA_PRED         4, L30bc   # 0x32d0
        MOVI             R3, 0   # 0x32d4
        C_SHLI           R14, 1   # 0x32d8
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x32da
        ST_GLOBAL_IDX    R3, R1, R2, 0, 4   # 0x32de
        MOVI             R0, 0   # 0x32e2
        LD_LOCAL         R1, 108   # 0x32e6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x32ea
        BRA_PRED         0, L3098   # 0x32ee
        LD_LOCAL         R3, 148   # 0x32f2
        LD_LOCAL         R4, 152   # 0x32f6
        MOVI             R8, 65535   # 0x32fa
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x32fe
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x3302
        AND              R2, R1, R8, R0   # 0x3306
        C_OR             R2, R0   # 0x330a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x330c
        BRA_PRED         0, L337e   # 0x3310
        SHRI             R2, R0, 16   # 0x3314
        SHLI             R1, R1, 16   # 0x3318
        AND              R11, R0, R8, R0   # 0x331c
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x3320
        OR               R9, R1, R2, R0   # 0x3324
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x3328
        SHRI             R2, R0, 16   # 0x332c
        C_AND            R0, R8   # 0x3330
        SHLI             R1, R1, 16   # 0x3332
        C_OR             R1, R2   # 0x3336
        SZ_GLOBAL_LD_S16 R10, R1, R0, 0, 0   # 0x3338
        LD_LOCAL         R1, 172   # 0x333c
L3340:  AND              R2, R1, R8, R0   # 0x3340
        C_MOV            R1, R10   # 0x3344
        CALL             R14, 127576   # 0x3346
        MOVI             R15, 2   # 0x334a
        LD_GLOBAL        R15, R15, 24   # 0x334e
        SRD              R3, 3   # 0x3352
        LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x3354
        LD_GLOBAL_IDX    R4, R9, R11, 0, 4   # 0x3358
        C_ADD            R15, R3   # 0x335c
        SHRI             R2, R0, 16   # 0x335e
        SHLI             R3, R4, 16   # 0x3362
        AND              R11, R0, R8, R0   # 0x3366
        OR               R9, R3, R2, R0   # 0x336a
        AND              R2, R4, R8, R0   # 0x336e
        C_OR             R0, R2   # 0x3372
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3374
        BRA_PRED         0, L3340   # 0x3378
        C_BRA            L3382   # 0x337c
L337e:  LD_LOCAL         R1, 172   # 0x337e
L3382:  LD_LOCAL         R14, 176   # 0x3382
        LD_LOCAL         R13, 204   # 0x3386
        LD_LOCAL         R12, 200   # 0x338a
        LD_LOCAL         R11, 196   # 0x338e
        LD_LOCAL         R10, 192   # 0x3392
        LD_LOCAL         R9, 188   # 0x3396
        LD_LOCAL         R8, 184   # 0x339a
        C_RET            224   # 0x339e
        MOVI             R15, 2   # 0x33a0
        LD_GLOBAL        R15, R15, 24   # 0x33a4
        MOVI             R0, 2   # 0x33a8
        SRD              R14, 3   # 0x33ac
        LD_GLOBAL        R5, R0, 32   # 0x33ae
        LD_GLOBAL        R1, R0, 36   # 0x33b2
        LD_GLOBAL        R2, R0, 40   # 0x33b6
        MOVI             R3, 102   # 0x33ba
        ST_LOCAL         R2, 208   # 0x33be
        C_ADD            R15, R14   # 0x33c2
        SHRI             R6, R5, 16   # 0x33c4
        LD_GLOBAL        R2, R0, 44   # 0x33c8
        ST_LOCAL         R2, 212   # 0x33cc
        MOVI             R2, 0   # 0x33d0
        LD_GLOBAL        R0, R0, 48   # 0x33d4
        SRD              R4, 0   # 0x33d8
        ST_GLOBAL        R2, R15, 36   # 0x33da
        MOVI             R2, 36   # 0x33de
        C_ADDI           R2, 4   # 0x33e2
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x33e4
        ST_GLOBAL        R0, R15, 80   # 0x33e8
        MOVI             R0, 7   # 0x33ec
        ST_GLOBAL        R0, R15, 84   # 0x33f0
        MOVI             R0, 666   # 0x33f4
        ST_GLOBAL        R0, R15, 76   # 0x33f8
        MOVI             R0, 2000   # 0x33fc
        ST_LOCAL         R4, 216   # 0x3400
        C_MOV            R2, R5   # 0x3404
        MADLO            R3, R4, R0, R1   # 0x3406
        SHLI             R0, R5, 16   # 0x340a
        ST_LOCAL         R2, 224   # 0x340e
        ADD              R1, R0, R3, R0   # 0x3412
        OR               R4, R0, R3, R0   # 0x3416
        AND              R5, R0, R3, R0   # 0x341a
        C_ANDN           R4, R1   # 0x341e
        ST_GLOBAL        R1, R15, 44   # 0x3420
        C_OR             R4, R5   # 0x3424
        ADDI             R5, R3, 666   # 0x3426
        SHRI             R4, R4, 31   # 0x342a
        C_ADD            R4, R6   # 0x342e
        ST_GLOBAL        R4, R15, 48   # 0x3430
        ST_GLOBAL        R1, R15, 52   # 0x3434
        ST_GLOBAL        R4, R15, 56   # 0x3438
        ADD              R1, R0, R5, R0   # 0x343c
        OR               R4, R0, R5, R0   # 0x3440
        ST_LOCAL         R5, 220   # 0x3444
        C_AND            R5, R0   # 0x3448
        C_ANDN           R4, R1   # 0x344a
        ST_GLOBAL        R1, R15, 60   # 0x344c
        ADDI             R1, R3, 1332   # 0x3450
        C_OR             R4, R5   # 0x3454
        OR               R5, R0, R1, R0   # 0x3456
        SHRI             R4, R4, 31   # 0x345a
        C_ADD            R4, R6   # 0x345e
        ST_GLOBAL        R4, R15, 64   # 0x3460
        ADD              R4, R0, R1, R0   # 0x3464
        C_AND            R0, R1   # 0x3468
        MOVI             R1, 666   # 0x346a
        C_ANDN           R5, R4   # 0x346e
        ST_GLOBAL        R4, R15, 68   # 0x3470
        MOVI             R4, 0   # 0x3474
        C_OR             R0, R5   # 0x3478
        SHRI             R0, R0, 31   # 0x347a
        C_ADD            R0, R6   # 0x347e
        ST_GLOBAL        R0, R15, 72   # 0x3480
        CALL             R14, 124348   # 0x3484
        MOVI             R15, 2   # 0x3488
        LD_GLOBAL        R15, R15, 24   # 0x348c
        SRD              R3, 3   # 0x3490
        C_MOV            R0, R1   # 0x3492
        MOVI             R1, 666   # 0x3494
        C_ADD            R15, R3   # 0x3498
        SHLI             R3, R0, 16   # 0x349a
        SHRI             R0, R0, 16   # 0x349e
        ADD              R4, R3, R2, R0   # 0x34a2
        OR               R6, R3, R2, R0   # 0x34a6
        C_MOV            R5, R15   # 0x34aa
        C_AND            R2, R3   # 0x34ac
        ST_GLOBAL        R4, R15, 92   # 0x34ae
        ANDN             R4, R6, R4, R0   # 0x34b2
        C_OR             R2, R4   # 0x34b6
        MOVI             R4, 0   # 0x34b8
        SHRI             R2, R2, 31   # 0x34bc
        C_ADD            R0, R2   # 0x34c0
        ST_GLOBAL        R0, R15, 96   # 0x34c2
        MOVI             R0, 36   # 0x34c6
        LD_LOCAL         R2, 224   # 0x34ca
        LD_LOCAL         R3, 220   # 0x34ce
        ADDI             R6, R0, 64   # 0x34d2
        CALL             R14, 125325   # 0x34d6
        MOVI             R15, 2   # 0x34da
        LD_GLOBAL        R15, R15, 24   # 0x34de
        SRD              R3, 3   # 0x34e2
        C_ADD            R15, R3   # 0x34e4
        LD_GLOBAL        R1, R15, 76   # 0x34e6
        LD_GLOBAL        R0, R15, 68   # 0x34ea
        LD_GLOBAL        R2, R15, 72   # 0x34ee
        SHRI             R3, R0, 16   # 0x34f2
        SHLI             R2, R2, 16   # 0x34f6
        C_OR             R3, R2   # 0x34fa
        MOVI             R2, 65535   # 0x34fc
        AND              R4, R0, R2, R0   # 0x3500
        MOVI             R0, 36   # 0x3504
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3508
        CALL             R14, 125630   # 0x350c
        MOVI             R15, 2   # 0x3510
        LD_GLOBAL        R15, R15, 24   # 0x3514
        SRD              R3, 3   # 0x3518
        MOVI             R5, 0   # 0x351a
        MOVI             R2, 0   # 0x351e
        MOVI             R1, 0   # 0x3522
        C_ADD            R15, R3   # 0x3526
        ST_GLOBAL        R5, R15, 132   # 0x3528
        ST_GLOBAL        R5, R15, 136   # 0x352c
        LD_GLOBAL        R0, R15, 80   # 0x3530
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3534
        MOVI             R0, 0   # 0x3538
        BRA_PRED         0, L3676   # 0x353c
        C_MOV            R1, R15   # 0x3540
        MOVI             R2, 36   # 0x3542
        MOVI             R3, 1   # 0x3546
        MOVI             R8, 1   # 0x354a
        CALL             R14, 129072   # 0x354e
        MOVI             R15, 2   # 0x3552
        LD_GLOBAL        R15, R15, 24   # 0x3556
        SRD              R3, 3   # 0x355a
        MOVI             R10, 36   # 0x355c
        ADDI             R9, R10, 96   # 0x3560
        MOVI             R11, 65535   # 0x3564
        C_AND            R1, R11   # 0x3568
        C_ADD            R15, R3   # 0x356a
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x356c
        CALL             R14, 128847   # 0x3570
        MOVI             R15, 2   # 0x3574
        LD_GLOBAL        R15, R15, 24   # 0x3578
        SRD              R3, 3   # 0x357c
        C_MOV            R0, R1   # 0x357e
        MOVI             R2, 36   # 0x3580
        C_ADD            R15, R3   # 0x3584
        MOVI             R3, 65535   # 0x3586
        C_MOV            R1, R15   # 0x358a
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x358c
        CALL             R14, 129039   # 0x3590
        MOVI             R15, 2   # 0x3594
        C_AND            R1, R11   # 0x3598
        LD_GLOBAL        R15, R15, 24   # 0x359a
        SRD              R3, 3   # 0x359e
        C_ADD            R15, R3   # 0x35a0
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x35a2
        CALL             R14, 128820   # 0x35a6
        MOVI             R15, 2   # 0x35aa
        LD_GLOBAL        R15, R15, 24   # 0x35ae
        SRD              R3, 3   # 0x35b2
        C_MOV            R0, R1   # 0x35b4
        ADDI             R1, R10, 98   # 0x35b6
        C_ADD            R15, R3   # 0x35ba
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x35bc
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x35c0
        LD_GLOBAL        R1, R15, 80   # 0x35c4
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x35c8
        C_MOV            R1, R0   # 0x35cc
        BRA_PRED         0, L3662   # 0x35ce
        MOVI             R0, 36   # 0x35d2
        ADDI             R9, R0, 96   # 0x35d6
        MOVI             R10, 65535   # 0x35da
L35de:  C_MOV            R1, R15   # 0x35de
        MOVI             R2, 36   # 0x35e0
        MOVI             R3, 1   # 0x35e4
        CALL             R14, 128995   # 0x35e8
        MOVI             R15, 2   # 0x35ec
        C_AND            R1, R10   # 0x35f0
        LD_GLOBAL        R15, R15, 24   # 0x35f2
        SRD              R3, 3   # 0x35f6
        C_ADD            R15, R3   # 0x35f8
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x35fa
        CALL             R14, 128776   # 0x35fe
        MOVI             R15, 2   # 0x3602
        LD_GLOBAL        R15, R15, 24   # 0x3606
        SRD              R3, 3   # 0x360a
        C_MOV            R0, R1   # 0x360c
        MOVI             R2, 36   # 0x360e
        C_ADD            R15, R3   # 0x3612
        MOVI             R3, 65535   # 0x3614
        C_MOV            R1, R15   # 0x3618
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x361a
        CALL             R14, 128968   # 0x361e
        MOVI             R15, 2   # 0x3622
        C_AND            R1, R10   # 0x3626
        LD_GLOBAL        R15, R15, 24   # 0x3628
        SRD              R3, 3   # 0x362c
        C_ADD            R15, R3   # 0x362e
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3630
        CALL             R14, 128749   # 0x3634
        MOVI             R15, 2   # 0x3638
        C_ADDI           R8, 1   # 0x363c
        LD_GLOBAL        R15, R15, 24   # 0x363e
        SRD              R3, 3   # 0x3642
        C_ADD            R15, R3   # 0x3644
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3646
        LD_GLOBAL        R0, R15, 80   # 0x364a
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x364e
        BRA_PRED         0, L35de   # 0x3652
        MOVI             R0, 36   # 0x3656
        ADDI             R0, R0, 98   # 0x365a
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x365e
L3662:  MOVI             R3, 36   # 0x3662
        ADDI             R2, R3, 100   # 0x3666
        ADDI             R3, R3, 102   # 0x366a
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x366e
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x3672
L3676:  LD_LOCAL         R4, 216   # 0x3676
        LD_LOCAL         R3, 212   # 0x367a
        C_SHLI           R4, 3   # 0x367e
        C_ADD            R3, R4   # 0x3680
        LD_LOCAL         R4, 208   # 0x3682
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x3686
        ADDI             R1, R3, 2   # 0x368a
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x368e
        ADDI             R0, R3, 4   # 0x3692
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x3696
        ADDI             R0, R3, 6   # 0x369a
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x369e
        C_EXIT           0   # 0x36a2

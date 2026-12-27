# coremark-derived-pl: test/coremark-derived -DCCV_SEED_PER_LANE, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x3230.
        ST_LOCAL         R14, 36   # 0x0000
        ST_LOCAL         R4, 32   # 0x0004
        C_MOV            R14, R3   # 0x0008
        C_MOV            R7, R2   # 0x000a
        MOVI48           R0, 3435973837   # 0x000c
        MUL_HI_U         R11, R1, R0, R0   # 0x0012
        C_SHRI           R11, 4   # 0x0016
        ADDI             R4, R11, -2   # 0x0018
        SHLI             R0, R4, 4   # 0x001c
        ADD              R3, R14, R0, R0   # 0x0020
        SHLI             R5, R7, 16   # 0x0024
        ADD              R15, R5, R3, R0   # 0x0028
        OR               R0, R5, R3, R0   # 0x002c
        C_ANDN           R0, R15   # 0x0030
        AND              R2, R5, R3, R0   # 0x0032
        C_OR             R0, R2   # 0x0036
        C_MOV            R2, R3   # 0x0038
        ST_GLOBAL_IDX    R15, R7, R14, 0, 8   # 0x003a
        SHRI             R0, R0, 31   # 0x003e
        SHRI             R6, R7, 16   # 0x0042
        ST_LOCAL         R0, 12   # 0x0046
        ADD              R8, R6, R0, R0   # 0x004a
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x004e
        MOVI             R13, 0   # 0x0052
        ST_GLOBAL_IDX    R13, R7, R14, 0, 4   # 0x0056
        ST_GLOBAL_IDX    R13, R7, R14, 0, 0   # 0x005a
        MOVI             R0, 32896   # 0x005e
        SZ_GLOBAL_ST_16  R0, R7, R2, 0, 0   # 0x0062
        SZ_GLOBAL_ST_16  R13, R7, R2, 0, 2   # 0x0066
        SETP_LT_U_NPI    P0, R0, R4, 3   # 0x006a
        BRA_PRED         0, L00e6   # 0x006e
        ADDI             R3, R14, 16   # 0x0072
        ADD              R0, R5, R3, R0   # 0x0076
        OR               R9, R5, R3, R0   # 0x007a
        C_ANDN           R9, R0   # 0x007e
        AND              R12, R5, R3, R0   # 0x0080
        C_OR             R9, R12   # 0x0084
        MOVI             R12, 0   # 0x0086
        ST_GLOBAL_IDX    R12, R7, R14, 0, 20   # 0x008a
        ST_GLOBAL_IDX    R12, R7, R14, 0, 16   # 0x008e
        ST_GLOBAL_IDX    R0, R7, R14, 0, 0   # 0x0092
        SHRI             R0, R9, 31   # 0x0096
        C_ADD            R0, R6   # 0x009a
        ST_GLOBAL_IDX    R0, R7, R14, 0, 4   # 0x009c
        ADDI             R0, R2, 4   # 0x00a0
        ADD              R9, R5, R0, R0   # 0x00a4
        ST_GLOBAL_IDX    R9, R7, R14, 0, 24   # 0x00a8
        OR               R12, R5, R0, R0   # 0x00ac
        ANDN             R9, R12, R9, R0   # 0x00b0
        C_AND            R0, R5   # 0x00b4
        C_OR             R0, R9   # 0x00b6
        SHRI             R0, R0, 31   # 0x00b8
        C_ADD            R0, R6   # 0x00bc
        ST_GLOBAL_IDX    R0, R7, R14, 0, 28   # 0x00be
        MOVI             R0, 32767   # 0x00c2
        SZ_GLOBAL_ST_16  R0, R7, R2, 0, 6   # 0x00c6
        MOVI             R0, 65535   # 0x00ca
        SZ_GLOBAL_ST_16  R0, R7, R2, 0, 4   # 0x00ce
        ADDI             R12, R14, 32   # 0x00d2
        ADDI             R0, R2, 8   # 0x00d6
        C_MOV            R13, R7   # 0x00da
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x00dc
        BRA_PRED         0, L0126   # 0x00e0
        C_BRA            L00fa   # 0x00e4
L00e6:  ADDI             R12, R14, 16   # 0x00e6
        ADDI             R0, R2, 4   # 0x00ea
        MOVI             R3, 0   # 0x00ee
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x00f2
        BRA_PRED         0, L0126   # 0x00f6
L00fa:  MOVI             R9, 0   # 0x00fa
        ANDI             R10, R11, 1   # 0x00fe
        ST_LOCAL         R10, 40   # 0x0102
        ADDI             R1, R1, -60   # 0x0106
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x010a
        SHLI             R1, R4, 2   # 0x010e
        ST_LOCAL         R1, 16   # 0x0112
        BRA_PRED         4, L012e   # 0x0116
        MOVI             R11, 0   # 0x011a
        MOVI             R1, 0   # 0x011e
        BRA              L038e   # 0x0122
L0126:  C_MOV            R9, R13   # 0x0126
        C_MOV            R11, R3   # 0x0128
        BRA              L04b2   # 0x012a
L012e:  ST_LOCAL         R2, 20   # 0x012e
        MOVI             R1, 0   # 0x0132
        ST_LOCAL         R4, 44   # 0x0136
        ANDI             R2, R4, -2   # 0x013a
        ST_LOCAL         R2, 24   # 0x013e
        ST_LOCAL         R8, 28   # 0x0142
L0146:  ADDI             R9, R12, 16   # 0x0146
        AND              R10, R5, R9, R0   # 0x014a
        ADD              R11, R5, R9, R0   # 0x014e
        OR               R4, R5, R9, R0   # 0x0152
        C_ANDN           R4, R11   # 0x0156
        C_OR             R4, R10   # 0x0158
        SHRI             R4, R4, 31   # 0x015a
        LD_LOCAL         R2, 12   # 0x015e
        SETP_EQ_NP       P0, R0, R4, R2   # 0x0162
        C_ADD            R4, R6   # 0x0166
        SETP_LT_U_NP     P1, R0, R11, R15   # 0x0168
        SETP_LT_U_NP     P2, R0, R4, R8   # 0x016c
        BRA_PRED         2, L017a   # 0x0170
        PAND             P0, 0, 1   # 0x0174
        BRA_PRED         4, L01ca   # 0x0176
L017a:  LD_LOCAL         R2, 20   # 0x017a
        LD_LOCAL         R4, 16   # 0x017e
        C_ADD            R4, R2   # 0x0182
        ADD              R10, R5, R4, R0   # 0x0184
        OR               R11, R5, R4, R0   # 0x0188
        C_ANDN           R11, R10   # 0x018c
        C_AND            R4, R5   # 0x018e
        C_OR             R4, R11   # 0x0190
        ADDI             R11, R0, 4   # 0x0192
        ADD              R2, R5, R11, R0   # 0x0196
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x019a
        OR               R10, R5, R11, R0   # 0x019e
        ANDN             R2, R10, R2, R0   # 0x01a2
        AND              R10, R5, R11, R0   # 0x01a6
        C_OR             R2, R10   # 0x01aa
        SHRI             R2, R2, 31   # 0x01ac
        SHRI             R4, R4, 31   # 0x01b0
        SETP_EQ_NP       P1, R0, R2, R4   # 0x01b4
        C_ADD            R2, R6   # 0x01b8
        C_ADD            R4, R6   # 0x01ba
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x01bc
        BRA_PRED         2, L01d0   # 0x01c0
        PAND             P0, 1, 0   # 0x01c4
        BRA_PRED         0, L01d0   # 0x01c6
L01ca:  C_MOV            R11, R0   # 0x01ca
        C_MOV            R9, R12   # 0x01cc
        C_BRA            L025a   # 0x01ce
L01d0:  LD_LOCAL         R2, 32   # 0x01d0
        C_XOR            R2, R1   # 0x01d4
        C_SHLI           R2, 3   # 0x01d6
        ANDI             R2, R2, 120   # 0x01d8
        ANDI             R4, R1, 6   # 0x01dc
        C_OR             R2, R4   # 0x01e0
        MULI             R2, R2, 257   # 0x01e2
        SHLI             R4, R13, 16   # 0x01e6
        AND              R10, R4, R3, R0   # 0x01ea
        ADD              R8, R4, R3, R0   # 0x01ee
        C_OR             R3, R4   # 0x01f2
        C_ANDN           R3, R8   # 0x01f4
        C_OR             R3, R10   # 0x01f6
        SHRI             R3, R3, 31   # 0x01f8
        SHRI             R4, R13, 16   # 0x01fc
        C_ADD            R3, R4   # 0x0200
        ST_GLOBAL_IDX    R8, R7, R12, 0, 0   # 0x0202
        ST_GLOBAL_IDX    R3, R7, R12, 0, 4   # 0x0206
        ADD              R3, R5, R12, R0   # 0x020a
        OR               R4, R5, R12, R0   # 0x020e
        C_ANDN           R4, R3   # 0x0212
        AND              R8, R5, R12, R0   # 0x0214
        C_OR             R4, R8   # 0x0218
        SHRI             R4, R4, 31   # 0x021a
        C_ADD            R4, R6   # 0x021e
        ST_GLOBAL_IDX    R4, R7, R14, 0, 4   # 0x0220
        ST_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x0224
        ADD              R3, R5, R0, R0   # 0x0228
        OR               R4, R5, R0, R0   # 0x022c
        C_ANDN           R4, R3   # 0x0230
        AND              R8, R5, R0, R0   # 0x0232
        C_OR             R4, R8   # 0x0236
        LD_LOCAL         R8, 28   # 0x0238
        SHRI             R4, R4, 31   # 0x023c
        C_ADD            R4, R6   # 0x0240
        ST_GLOBAL_IDX    R4, R7, R12, 0, 12   # 0x0242
        ST_GLOBAL_IDX    R3, R7, R12, 0, 8   # 0x0246
        MOVI             R3, 32767   # 0x024a
        SZ_GLOBAL_ST_16  R3, R7, R0, 0, 2   # 0x024e
        SZ_GLOBAL_ST_16  R2, R7, R0, 0, 0   # 0x0252
        C_MOV            R13, R7   # 0x0256
        C_MOV            R3, R12   # 0x0258
L025a:  ADDI             R12, R9, 16   # 0x025a
        AND              R0, R5, R12, R0   # 0x025e
        ADD              R2, R5, R12, R0   # 0x0262
        OR               R4, R5, R12, R0   # 0x0266
        C_ANDN           R4, R2   # 0x026a
        C_OR             R0, R4   # 0x026c
        SHRI             R0, R0, 31   # 0x026e
        LD_LOCAL         R4, 12   # 0x0272
        SETP_EQ_NP       P0, R0, R0, R4   # 0x0276
        C_ADD            R0, R6   # 0x027a
        SETP_LT_U_NP     P1, R0, R2, R15   # 0x027c
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x0280
        BRA_PRED         2, L0294   # 0x0284
        PAND             P0, 0, 1   # 0x0288
        BRA_PRED         0, L0294   # 0x028a
        C_MOV            R0, R11   # 0x028e
        C_MOV            R12, R9   # 0x0290
        C_BRA            L0374   # 0x0292
L0294:  LD_LOCAL         R0, 20   # 0x0294
        LD_LOCAL         R2, 16   # 0x0298
        C_ADD            R0, R2   # 0x029c
        ADD              R2, R5, R0, R0   # 0x029e
        OR               R4, R5, R0, R0   # 0x02a2
        C_ANDN           R4, R2   # 0x02a6
        C_AND            R0, R5   # 0x02a8
        C_OR             R4, R0   # 0x02aa
        ADDI             R0, R11, 4   # 0x02ac
        ADD              R8, R5, R0, R0   # 0x02b0
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x02b4
        OR               R2, R5, R0, R0   # 0x02b8
        C_ANDN           R2, R8   # 0x02bc
        AND              R8, R5, R0, R0   # 0x02be
        C_OR             R2, R8   # 0x02c2
        SHRI             R2, R2, 31   # 0x02c4
        SHRI             R4, R4, 31   # 0x02c8
        SETP_EQ_NP       P1, R0, R2, R4   # 0x02cc
        C_ADD            R2, R6   # 0x02d0
        C_ADD            R4, R6   # 0x02d2
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x02d4
        BRA_PRED         2, L02e8   # 0x02d8
        PAND             P0, 1, 0   # 0x02dc
        BRA_PRED         0, L02e8   # 0x02de
        C_MOV            R0, R11   # 0x02e2
        C_MOV            R12, R9   # 0x02e4
        C_BRA            L0370   # 0x02e6
L02e8:  ORI              R2, R1, 1   # 0x02e8
        LD_LOCAL         R4, 32   # 0x02ec
        C_XOR            R4, R2   # 0x02f0
        C_SHLI           R4, 3   # 0x02f2
        ANDI             R4, R4, 120   # 0x02f4
        C_ANDI           R2, 7   # 0x02f8
        C_OR             R2, R4   # 0x02fa
        MULI             R2, R2, 257   # 0x02fc
        SHLI             R4, R13, 16   # 0x0300
        AND              R8, R4, R3, R0   # 0x0304
        ADD              R10, R4, R3, R0   # 0x0308
        C_OR             R3, R4   # 0x030c
        C_ANDN           R3, R10   # 0x030e
        C_OR             R3, R8   # 0x0310
        SHRI             R3, R3, 31   # 0x0312
        SHRI             R4, R13, 16   # 0x0316
        C_ADD            R3, R4   # 0x031a
        ST_GLOBAL_IDX    R10, R7, R9, 0, 0   # 0x031c
        ST_GLOBAL_IDX    R3, R7, R9, 0, 4   # 0x0320
        ADD              R3, R5, R9, R0   # 0x0324
        OR               R4, R5, R9, R0   # 0x0328
        C_ANDN           R4, R3   # 0x032c
        AND              R8, R5, R9, R0   # 0x032e
        C_OR             R4, R8   # 0x0332
        SHRI             R4, R4, 31   # 0x0334
        C_ADD            R4, R6   # 0x0338
        ST_GLOBAL_IDX    R4, R7, R14, 0, 4   # 0x033a
        ST_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x033e
        ADD              R3, R5, R11, R0   # 0x0342
        OR               R4, R5, R11, R0   # 0x0346
        C_ANDN           R4, R3   # 0x034a
        AND              R8, R5, R11, R0   # 0x034c
        C_OR             R4, R8   # 0x0350
        SHRI             R4, R4, 31   # 0x0352
        C_ADD            R4, R6   # 0x0356
        ST_GLOBAL_IDX    R4, R7, R9, 0, 12   # 0x0358
        ST_GLOBAL_IDX    R3, R7, R9, 0, 8   # 0x035c
        MOVI             R3, 32767   # 0x0360
        SZ_GLOBAL_ST_16  R3, R7, R11, 0, 2   # 0x0364
        SZ_GLOBAL_ST_16  R2, R7, R11, 0, 0   # 0x0368
        C_MOV            R13, R7   # 0x036c
        C_MOV            R3, R9   # 0x036e
L0370:  LD_LOCAL         R8, 28   # 0x0370
L0374:  C_ADDI           R1, 2   # 0x0374
        LD_LOCAL         R2, 24   # 0x0376
        SETP_EQ_NP       P0, R0, R2, R1   # 0x037a
        BRA_PRED         4, L0146   # 0x037e
        C_MOV            R9, R13   # 0x0382
        C_MOV            R11, R3   # 0x0384
        LD_LOCAL         R4, 44   # 0x0386
        LD_LOCAL         R2, 20   # 0x038a
L038e:  LD_LOCAL         R10, 40   # 0x038e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0392
        BRA_PRED         0, L04b2   # 0x0396
        C_MOV            R9, R2   # 0x039a
        C_MOV            R2, R8   # 0x039c
        C_MOV            R8, R4   # 0x039e
        LD_LOCAL         R4, 16   # 0x03a0
        C_ADD            R4, R9   # 0x03a4
        ADD              R9, R5, R4, R0   # 0x03a6
        OR               R10, R5, R4, R0   # 0x03aa
        C_ANDN           R10, R9   # 0x03ae
        C_AND            R4, R5   # 0x03b0
        C_OR             R4, R10   # 0x03b2
        ADDI             R10, R0, 4   # 0x03b4
        ADD              R11, R5, R10, R0   # 0x03b8
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x03bc
        ST_PRED_LOCAL    1, 48   # 0x03c0
        OR               R9, R5, R10, R0   # 0x03c4
        C_ANDN           R9, R11   # 0x03c8
        C_AND            R10, R5   # 0x03ca
        C_OR             R9, R10   # 0x03cc
        SHRI             R9, R9, 31   # 0x03ce
        SHRI             R4, R4, 31   # 0x03d2
        SETP_EQ_NP       P0, R0, R9, R4   # 0x03d6
        ST_PRED_LOCAL    1, 52   # 0x03da
        C_ADD            R9, R6   # 0x03de
        C_ADD            R4, R6   # 0x03e0
        SETP_LT_U_NP     P2, R0, R9, R4   # 0x03e2
        ADDI             R4, R12, 16   # 0x03e6
        ADD              R9, R5, R4, R0   # 0x03ea
        SETP_LE_U_NP     P0, R0, R15, R9   # 0x03ee
        OR               R15, R5, R4, R0   # 0x03f2
        C_ANDN           R15, R9   # 0x03f6
        C_AND            R4, R5   # 0x03f8
        C_OR             R4, R15   # 0x03fa
        SHRI             R4, R4, 31   # 0x03fc
        LD_LOCAL         R15, 12   # 0x0400
        SETP_NE_NP       P1, R0, R4, R15   # 0x0404
        POR              P0, 1, 0   # 0x0408
        C_ADD            R4, R6   # 0x040a
        SETP_LE_U_NP     P1, R0, R2, R4   # 0x040c
        PAND             P0, 1, 0   # 0x0410
        BRA_PRED         0, L04ac   # 0x0412
        LD_PRED_LOCAL    1, 48   # 0x0416
        LD_PRED_LOCAL    2, 48   # 0x041a
        PAND             P0, 1, 0   # 0x041e
        POR              P0, 2, 0   # 0x0420
        BRA_PRED         4, L04ac   # 0x0422
        SHLI             R2, R13, 16   # 0x0426
        AND              R4, R2, R3, R0   # 0x042a
        ADD              R15, R2, R3, R0   # 0x042e
        C_OR             R2, R3   # 0x0432
        C_ANDN           R2, R15   # 0x0434
        C_OR             R2, R4   # 0x0436
        SHRI             R2, R2, 31   # 0x0438
        SHRI             R3, R13, 16   # 0x043c
        C_ADD            R2, R3   # 0x0440
        ST_GLOBAL_IDX    R15, R7, R12, 0, 0   # 0x0442
        ST_GLOBAL_IDX    R2, R7, R12, 0, 4   # 0x0446
        ADD              R2, R5, R12, R0   # 0x044a
        OR               R3, R5, R12, R0   # 0x044e
        C_ANDN           R3, R2   # 0x0452
        AND              R4, R5, R12, R0   # 0x0454
        C_OR             R3, R4   # 0x0458
        SHRI             R3, R3, 31   # 0x045a
        C_ADD            R3, R6   # 0x045e
        ST_GLOBAL_IDX    R3, R7, R14, 0, 4   # 0x0460
        ST_GLOBAL_IDX    R2, R7, R14, 0, 0   # 0x0464
        ADD              R2, R5, R0, R0   # 0x0468
        OR               R3, R5, R0, R0   # 0x046c
        C_ANDN           R3, R2   # 0x0470
        AND              R4, R5, R0, R0   # 0x0472
        C_OR             R3, R4   # 0x0476
        SHRI             R3, R3, 31   # 0x0478
        C_ADD            R3, R6   # 0x047c
        ST_GLOBAL_IDX    R3, R7, R12, 0, 12   # 0x047e
        ST_GLOBAL_IDX    R2, R7, R12, 0, 8   # 0x0482
        MOVI             R2, 32767   # 0x0486
        SZ_GLOBAL_ST_16  R2, R7, R0, 0, 2   # 0x048a
        LD_LOCAL         R2, 32   # 0x048e
        C_XOR            R2, R1   # 0x0492
        C_SHLI           R2, 3   # 0x0494
        ANDI             R2, R2, 120   # 0x0496
        C_ANDI           R1, 7   # 0x049a
        C_OR             R1, R2   # 0x049c
        MULI             R1, R1, 257   # 0x049e
        SZ_GLOBAL_ST_16  R1, R7, R0, 0, 0   # 0x04a2
        C_MOV            R9, R7   # 0x04a6
        C_MOV            R11, R12   # 0x04a8
        C_BRA            L04b0   # 0x04aa
L04ac:  C_MOV            R9, R13   # 0x04ac
        C_MOV            R11, R3   # 0x04ae
L04b0:  C_MOV            R4, R8   # 0x04b0
L04b2:  LD_GLOBAL_IDX    R1, R9, R11, 0, 4   # 0x04b2
        LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x04b6
        MOVI             R5, 65535   # 0x04ba
        AND              R2, R1, R5, R0   # 0x04be
        C_OR             R2, R0   # 0x04c2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x04c4
        LD_LOCAL         R10, 32   # 0x04c8
        BRA_PRED         0, L0550   # 0x04cc
        SHRI             R2, R0, 16   # 0x04d0
        SHLI             R1, R1, 16   # 0x04d4
        C_OR             R2, R1   # 0x04d8
        AND              R6, R0, R5, R0   # 0x04da
        MOVI48           R0, 3435973837   # 0x04de
        MUL_HI_U         R0, R4, R0, R0   # 0x04e4
        MOVI             R3, 1   # 0x04e8
        C_SHRI           R0, 2   # 0x04ec
        MOVI             R1, 16383   # 0x04ee
L04f2:  C_MOV            R4, R6   # 0x04f2
        C_MOV            R15, R2   # 0x04f4
        XOR              R2, R3, R10, R0   # 0x04f6
        C_AND            R2, R1   # 0x04fa
        ADDI             R8, R3, 1   # 0x04fc
        SHLI             R6, R8, 8   # 0x0500
        ANDI             R6, R6, 1792   # 0x0504
        C_OR             R2, R6   # 0x0508
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x050a
        MOV_P            R2, 0, R3, R0, R0   # 0x050e
        LD_GLOBAL_IDX    R3, R9, R11, 0, 8   # 0x0512
        LD_GLOBAL_IDX    R6, R9, R11, 0, 12   # 0x0516
        SHLI             R6, R6, 16   # 0x051a
        SHRI             R9, R3, 16   # 0x051e
        C_OR             R6, R9   # 0x0522
        C_AND            R3, R5   # 0x0524
        SZ_GLOBAL_ST_16  R2, R6, R3, 0, 2   # 0x0526
        LD_GLOBAL_IDX    R3, R15, R4, 0, 4   # 0x052a
        LD_GLOBAL_IDX    R6, R15, R4, 0, 0   # 0x052e
        SHRI             R2, R6, 16   # 0x0532
        SHLI             R9, R3, 16   # 0x0536
        C_OR             R2, R9   # 0x053a
        C_AND            R3, R5   # 0x053c
        C_OR             R3, R6   # 0x053e
        C_AND            R6, R5   # 0x0540
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0542
        C_MOV            R9, R15   # 0x0546
        C_MOV            R11, R4   # 0x0548
        C_MOV            R3, R8   # 0x054a
        BRA_PRED         0, L04f2   # 0x054c
L0550:  MOVI             R10, 1   # 0x0550
        MOVI             R6, 0   # 0x0554
L0558:  MOVI             R2, 0   # 0x0558
        MOVI             R4, 0   # 0x055c
        MOVI             R1, 0   # 0x0560
        MOVI             R0, 0   # 0x0564
        ST_LOCAL         R0, 12   # 0x0568
        ST_LOCAL         R0, 16   # 0x056c
        ST_LOCAL         R10, 28   # 0x0570
L0574:  ST_LOCAL         R2, 20   # 0x0574
        SETP_LT_NPI      P0, R0, R10, 1   # 0x0578
        BRA_PRED         0, L05ba   # 0x057c
        MOVI             R0, 0   # 0x0580
        C_MOV            R3, R7   # 0x0584
        C_MOV            R15, R14   # 0x0586
L0588:  LD_GLOBAL_IDX    R8, R3, R15, 0, 4   # 0x0588
        LD_GLOBAL_IDX    R2, R3, R15, 0, 0   # 0x058c
        AND              R3, R8, R5, R0   # 0x0590
        C_OR             R3, R2   # 0x0594
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0596
        BRA_PRED         4, L05c4   # 0x059a
        SHRI             R3, R2, 16   # 0x059e
        SHLI             R15, R8, 16   # 0x05a2
        C_OR             R3, R15   # 0x05a6
        AND              R15, R2, R5, R0   # 0x05a8
        C_ADDI           R0, 1   # 0x05ac
        SETP_EQ_NP       P0, R0, R10, R0   # 0x05ae
        BRA_PRED         4, L0588   # 0x05b2
        C_MOV            R9, R10   # 0x05b6
        C_BRA            L05d0   # 0x05b8
L05ba:  MOVI             R9, 0   # 0x05ba
        C_MOV            R3, R7   # 0x05be
        C_MOV            R15, R14   # 0x05c0
        C_BRA            L05d0   # 0x05c2
L05c4:  MOVI             R3, 0   # 0x05c4
        ADDI             R9, R0, 1   # 0x05c8
        MOVI             R15, 0   # 0x05cc
L05d0:  LD_LOCAL         R0, 20   # 0x05d0
        C_ADDI           R0, 1   # 0x05d4
        ST_LOCAL         R0, 24   # 0x05d6
        C_MOV            R2, R7   # 0x05da
        C_MOV            R0, R14   # 0x05dc
        C_MOV            R7, R3   # 0x05de
        C_MOV            R14, R15   # 0x05e0
L05e2:  SETP_LT_NP       P0, R0, R6, R9   # 0x05e2
        BRA_PRED         0, L0618   # 0x05e6
        SHLI             R3, R7, 16   # 0x05ea
        AND              R15, R3, R14, R0   # 0x05ee
        ADD              R8, R3, R14, R0   # 0x05f2
        C_OR             R3, R14   # 0x05f6
        C_ANDN           R3, R8   # 0x05f8
        C_OR             R3, R15   # 0x05fa
        SHRI             R3, R3, 31   # 0x05fc
        SHRI             R15, R7, 16   # 0x0600
        C_ADD            R3, R15   # 0x0604
        C_OR             R3, R8   # 0x0606
        SETP_LT_NPI      P0, R0, R10, 1   # 0x0608
        BRA_PRED         0, L0770   # 0x060c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0610
        BRA_PRED         0, L0770   # 0x0614
L0618:  SETP_NE_NPI      P0, R0, R9, 0   # 0x0618
        BRA_PRED         4, L06e4   # 0x061c
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0620
        BRA_PRED         0, L06be   # 0x0624
        SHLI             R3, R7, 16   # 0x0628
        AND              R15, R3, R14, R0   # 0x062c
        ADD              R8, R3, R14, R0   # 0x0630
        C_OR             R3, R14   # 0x0634
        C_ANDN           R3, R8   # 0x0636
        C_OR             R3, R15   # 0x0638
        SHRI             R3, R3, 31   # 0x063a
        SHRI             R15, R7, 16   # 0x063e
        C_ADD            R3, R15   # 0x0642
        C_OR             R3, R8   # 0x0644
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0646
        BRA_PRED         4, L06be   # 0x064a
        LD_GLOBAL_IDX    R3, R2, R0, 0, 8   # 0x064e
        LD_GLOBAL_IDX    R15, R2, R0, 0, 12   # 0x0652
        SHLI             R15, R15, 16   # 0x0656
        SHRI             R8, R3, 16   # 0x065a
        C_OR             R15, R8   # 0x065e
        LD_GLOBAL_IDX    R8, R7, R14, 0, 8   # 0x0660
        LD_GLOBAL_IDX    R11, R7, R14, 0, 12   # 0x0664
        C_AND            R3, R5   # 0x0668
        SZ_GLOBAL_LD_U8  R12, R15, R3, 0, 1   # 0x066a
        SZ_GLOBAL_ST_8   R12, R15, R3, 0, 0   # 0x066e
        SHLI             R11, R11, 16   # 0x0672
        SHRI             R12, R8, 16   # 0x0676
        C_OR             R11, R12   # 0x067a
        C_AND            R8, R5   # 0x067c
        SZ_GLOBAL_LD_U8  R12, R11, R8, 0, 1   # 0x067e
        SZ_GLOBAL_ST_8   R12, R11, R8, 0, 0   # 0x0682
        SZ_GLOBAL_LD_U16 R3, R15, R3, 0, 2   # 0x0686
        SZ_GLOBAL_LD_U16 R15, R11, R8, 0, 2   # 0x068a
        SHLI             R15, R15, 16   # 0x068e
        SRAI             R15, R15, 16   # 0x0692
        SHLI             R3, R3, 16   # 0x0696
        SRAI             R3, R3, 16   # 0x069a
        SETP_LT_NP       P0, R0, R15, R3   # 0x069e
        BRA_PRED         4, L06be   # 0x06a2
        LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x06a6
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x06aa
        SHLI             R15, R15, 16   # 0x06ae
        SHRI             R8, R3, 16   # 0x06b2
        OR               R13, R15, R8, R0   # 0x06b6
        C_AND            R3, R5   # 0x06ba
        C_BRA            L06fe   # 0x06bc
L06be:  LD_GLOBAL_IDX    R3, R2, R0, 0, 0   # 0x06be
        LD_GLOBAL_IDX    R15, R2, R0, 0, 4   # 0x06c2
        SHLI             R15, R15, 16   # 0x06c6
        SHRI             R8, R3, 16   # 0x06ca
        OR               R12, R15, R8, R0   # 0x06ce
        AND              R11, R3, R5, R0   # 0x06d2
        ADDI             R9, R9, -1   # 0x06d6
        C_MOV            R13, R7   # 0x06da
        C_MOV            R3, R14   # 0x06dc
        C_MOV            R15, R2   # 0x06de
        C_MOV            R8, R0   # 0x06e0
        C_BRA            L070a   # 0x06e2
L06e4:  LD_GLOBAL_IDX    R3, R7, R14, 0, 0   # 0x06e4
        LD_GLOBAL_IDX    R15, R7, R14, 0, 4   # 0x06e8
        SHLI             R15, R15, 16   # 0x06ec
        SHRI             R8, R3, 16   # 0x06f0
        OR               R13, R15, R8, R0   # 0x06f4
        C_AND            R3, R5   # 0x06f8
        MOVI             R9, 0   # 0x06fa
L06fe:  ADDI             R10, R10, -1   # 0x06fe
        C_MOV            R12, R2   # 0x0702
        C_MOV            R11, R0   # 0x0704
        C_MOV            R15, R7   # 0x0706
        C_MOV            R8, R14   # 0x0708
L070a:  SHLI             R0, R4, 16   # 0x070a
        AND              R2, R0, R1, R0   # 0x070e
        ADD              R7, R0, R1, R0   # 0x0712
        C_OR             R0, R1   # 0x0716
        C_ANDN           R0, R7   # 0x0718
        C_OR             R0, R2   # 0x071a
        SHRI             R0, R0, 31   # 0x071c
        SHRI             R2, R4, 16   # 0x0720
        C_ADD            R0, R2   # 0x0724
        C_OR             R0, R7   # 0x0726
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0728
        BRA_PRED         4, L073a   # 0x072c
        ST_LOCAL         R15, 12   # 0x0730
        ST_LOCAL         R8, 16   # 0x0734
        C_BRA            L0760   # 0x0738
L073a:  SHLI             R0, R15, 16   # 0x073a
        ADD              R2, R0, R8, R0   # 0x073e
        ST_GLOBAL_IDX    R2, R4, R1, 0, 0   # 0x0742
        OR               R7, R0, R8, R0   # 0x0746
        ANDN             R2, R7, R2, R0   # 0x074a
        C_AND            R0, R8   # 0x074e
        C_OR             R0, R2   # 0x0750
        SHRI             R0, R0, 31   # 0x0752
        SHRI             R2, R15, 16   # 0x0756
        C_ADD            R0, R2   # 0x075a
        ST_GLOBAL_IDX    R0, R4, R1, 0, 4   # 0x075c
L0760:  C_MOV            R2, R12   # 0x0760
        C_MOV            R0, R11   # 0x0762
        C_MOV            R7, R13   # 0x0764
        C_MOV            R14, R3   # 0x0766
        C_MOV            R4, R15   # 0x0768
        C_MOV            R1, R8   # 0x076a
        BRA              L05e2   # 0x076c
L0770:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0770
        LD_LOCAL         R10, 28   # 0x0774
        LD_LOCAL         R2, 24   # 0x0778
        BRA_PRED         4, L0574   # 0x077c
        ST_GLOBAL_IDX    R6, R4, R1, 0, 4   # 0x0780
        ST_GLOBAL_IDX    R6, R4, R1, 0, 0   # 0x0784
        C_SHLI           R10, 1   # 0x0788
        LD_LOCAL         R0, 20   # 0x078a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x078e
        LD_LOCAL         R1, 12   # 0x0792
        C_MOV            R7, R1   # 0x0796
        LD_LOCAL         R2, 16   # 0x0798
        C_MOV            R14, R2   # 0x079c
        BRA_PRED         0, L0558   # 0x079e
        LD_LOCAL         R14, 36   # 0x07a2
        C_RET            224   # 0x07a6
        ST_LOCAL         R14, 44   # 0x07a8
        ST_LOCAL         R6, 48   # 0x07ac
        ST_LOCAL         R5, 52   # 0x07b0
        ST_LOCAL         R3, 20   # 0x07b4
        C_MOV            R0, R1   # 0x07b8
        MOVI             R7, 1   # 0x07ba
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x07be
        MOV_P            R7, 0, R4, R0, R0   # 0x07c2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x07c6
        BRA_PRED         0, L07ec   # 0x07ca
        MOVI48           R15, 4294967295   # 0x07ce
        MOVI             R3, 8   # 0x07d4
L07d8:  ADDI             R4, R15, 2   # 0x07d8
        C_MUL_LO         R4, R3   # 0x07dc
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x07de
        C_ADDI           R3, 8   # 0x07e2
        C_ADDI           R15, 1   # 0x07e4
        BRA_PRED         0, L07d8   # 0x07e6
        C_BRA            L07f2   # 0x07ea
L07ec:  MOVI48           R15, 4294967295   # 0x07ec
L07f2:  SHLI             R1, R2, 16   # 0x07f2
        LD_LOCAL         R0, 20   # 0x07f6
        C_ADD            R0, R1   # 0x07fa
        ST_LOCAL         R1, 56   # 0x07fc
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0800
        SHRI             R3, R2, 16   # 0x0804
        ST_LOCAL         R3, 60   # 0x0808
        ADDI_P           R3, 0, R3, 1   # 0x080c
        C_NEG            R4, R0   # 0x0810
        ANDI             R1, R4, 3   # 0x0812
        ST_LOCAL         R1, 28   # 0x0816
        ADD              R4, R0, R1, R0   # 0x081a
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x081e
        ADDI_P           R3, 0, R3, 1   # 0x0822
        MUL_LO           R1, R15, R15, R0   # 0x0826
        SHRI             R0, R1, 31   # 0x082a
        C_ADD            R0, R3   # 0x082e
        C_SHLI           R1, 1   # 0x0830
        ST_LOCAL         R1, 24   # 0x0832
        ADD              R3, R4, R1, R0   # 0x0836
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x083a
        ADDI_P           R0, 0, R0, 1   # 0x083e
        SETP_EQ_NPI      P0, R0, R15, 0   # 0x0842
        BRA_PRED         0, L099a   # 0x0846
        LD_LOCAL         R1, 20   # 0x084a
        C_NEG            R0, R1   # 0x084e
        C_ANDI           R0, 3   # 0x0850
        ADD              R9, R1, R0, R0   # 0x0852
        MOVI             R10, 1   # 0x0856
        MOVI             R6, 0   # 0x085a
        SHLI             R8, R15, 1   # 0x085e
        ANDI             R13, R15, -2   # 0x0862
        ANDI             R11, R15, 1   # 0x0866
        LD_LOCAL         R0, 24   # 0x086a
        ADD              R14, R9, R0, R0   # 0x086e
        MOVI48           R0, 4294901760   # 0x0872
        MOVI             R12, 0   # 0x0878
        ST_LOCAL         R15, 32   # 0x087c
        ST_LOCAL         R8, 36   # 0x0880
        ST_LOCAL         R11, 40   # 0x0884
L0888:  SETP_EQ_NPI      P0, R0, R15, 1   # 0x0888
        BRA_PRED         4, L089e   # 0x088c
        MOVI             R5, 0   # 0x0890
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x0894
        BRA_PRED         0, L098a   # 0x0898
        C_BRA            L0946   # 0x089c
L089e:  ST_LOCAL         R12, 16   # 0x089e
        ST_LOCAL         R6, 12   # 0x08a2
        MOVI             R8, 0   # 0x08a6
        SHLI             R3, R10, 1   # 0x08aa
        MOVI             R5, 0   # 0x08ae
L08b2:  ADD              R15, R10, R5, R0   # 0x08b2
        MUL_LO           R4, R7, R15, R0   # 0x08b6
        SRAI             R12, R4, 31   # 0x08ba
        SHRI             R12, R12, 16   # 0x08be
        MADLO            R7, R7, R15, R12   # 0x08c2
        C_AND            R7, R0   # 0x08c6
        C_SUB            R4, R7   # 0x08c8
        ADD              R12, R14, R8, R0   # 0x08ca
        ADD              R7, R15, R4, R0   # 0x08ce
        SZ_GLOBAL_ST_16  R7, R2, R12, 0, 0   # 0x08d2
        ADD              R11, R9, R8, R0   # 0x08d6
        ADD              R6, R3, R8, R0   # 0x08da
        ADD              R7, R6, R4, R0   # 0x08de
        ANDI             R7, R7, 255   # 0x08e2
        SZ_GLOBAL_ST_16  R7, R2, R11, 0, 0   # 0x08e6
        C_ADDI           R15, 1   # 0x08ea
        MUL_LO           R7, R4, R15, R0   # 0x08ec
        SRAI             R1, R7, 31   # 0x08f0
        SHRI             R1, R1, 16   # 0x08f4
        MAD_ACC          R1, R4, R15   # 0x08f8
        C_AND            R1, R0   # 0x08fa
        C_SUB            R7, R1   # 0x08fc
        ADDI             R1, R12, 2   # 0x08fe
        ADD              R4, R15, R7, R0   # 0x0902
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x0906
        ADDI             R1, R11, 2   # 0x090a
        ADD              R4, R6, R7, R0   # 0x090e
        C_ADDI           R4, 2   # 0x0912
        ANDI             R4, R4, 255   # 0x0914
        SZ_GLOBAL_ST_16  R4, R2, R1, 0, 0   # 0x0918
        C_ADDI           R8, 4   # 0x091c
        C_ADDI           R5, 2   # 0x091e
        SETP_NE_NP       P0, R0, R13, R5   # 0x0920
        BRA_PRED         0, L08b2   # 0x0924
        C_ADD            R10, R5   # 0x0928
        LD_LOCAL         R15, 32   # 0x092a
        LD_LOCAL         R6, 12   # 0x092e
        LD_LOCAL         R8, 36   # 0x0932
        LD_LOCAL         R11, 40   # 0x0936
        LD_LOCAL         R12, 16   # 0x093a
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x093e
        BRA_PRED         0, L098a   # 0x0942
L0946:  MUL_LO           R1, R12, R15, R0   # 0x0946
        MUL_LO           R3, R7, R10, R0   # 0x094a
        SRAI             R4, R3, 31   # 0x094e
        SHRI             R4, R4, 16   # 0x0952
        MAD_ACC          R4, R7, R10   # 0x0956
        C_AND            R4, R0   # 0x0958
        SUB              R7, R3, R4, R0   # 0x095a
        LD_LOCAL         R3, 20   # 0x095e
        LD_LOCAL         R4, 28   # 0x0962
        C_ADD            R3, R4   # 0x0966
        C_ADD            R1, R5   # 0x0968
        C_SHLI           R1, 1   # 0x096a
        C_ADD            R1, R3   # 0x096c
        LD_LOCAL         R3, 24   # 0x096e
        C_ADD            R3, R1   # 0x0972
        ADD              R4, R7, R10, R0   # 0x0974
        SZ_GLOBAL_ST_16  R4, R2, R3, 0, 0   # 0x0978
        ADD              R3, R4, R10, R0   # 0x097c
        ANDI             R3, R3, 255   # 0x0980
        SZ_GLOBAL_ST_16  R3, R2, R1, 0, 0   # 0x0984
        C_ADDI           R10, 1   # 0x0988
L098a:  C_ADD            R14, R8   # 0x098a
        C_ADD            R9, R8   # 0x098c
        C_ADD            R6, R15   # 0x098e
        C_ADDI           R12, 1   # 0x0990
        SETP_NE_NP       P0, R0, R12, R15   # 0x0992
        BRA_PRED         0, L0888   # 0x0996
L099a:  LD_LOCAL         R0, 20   # 0x099a
        LD_LOCAL         R1, 28   # 0x099e
        C_ADD            R0, R1   # 0x09a2
        LD_LOCAL         R7, 56   # 0x09a4
        ADD              R1, R7, R0, R0   # 0x09a8
        OR               R2, R7, R0, R0   # 0x09ac
        C_ANDN           R2, R1   # 0x09b0
        AND              R3, R7, R0, R0   # 0x09b2
        C_OR             R2, R3   # 0x09b6
        LD_LOCAL         R3, 24   # 0x09b8
        C_ADD            R0, R3   # 0x09bc
        C_ADD            R3, R0   # 0x09be
        ADD              R4, R7, R3, R0   # 0x09c0
        C_NEG            R4, R4   # 0x09c4
        C_ANDI           R4, 3   # 0x09c6
        C_ADD            R3, R4   # 0x09c8
        ADD              R4, R7, R0, R0   # 0x09ca
        OR               R5, R7, R0, R0   # 0x09ce
        C_ANDN           R5, R4   # 0x09d2
        C_AND            R0, R7   # 0x09d4
        C_OR             R0, R5   # 0x09d6
        LD_LOCAL         R5, 48   # 0x09d8
        LD_LOCAL         R6, 52   # 0x09dc
        ST_GLOBAL_IDX    R1, R6, R5, 0, 8   # 0x09e0
        ST_GLOBAL_IDX    R4, R6, R5, 0, 16   # 0x09e4
        SHRI             R1, R2, 31   # 0x09e8
        LD_LOCAL         R2, 60   # 0x09ec
        C_ADD            R1, R2   # 0x09f0
        ST_GLOBAL_IDX    R1, R6, R5, 0, 12   # 0x09f2
        SHRI             R0, R0, 31   # 0x09f6
        C_ADD            R0, R2   # 0x09fa
        ST_GLOBAL_IDX    R0, R6, R5, 0, 20   # 0x09fc
        ADD              R0, R7, R3, R0   # 0x0a00
        ST_GLOBAL_IDX    R0, R6, R5, 0, 24   # 0x0a04
        OR               R1, R7, R3, R0   # 0x0a08
        ANDN             R0, R1, R0, R0   # 0x0a0c
        AND              R1, R7, R3, R0   # 0x0a10
        C_OR             R0, R1   # 0x0a14
        SHRI             R0, R0, 31   # 0x0a16
        C_ADD            R0, R2   # 0x0a1a
        ST_GLOBAL_IDX    R0, R6, R5, 0, 28   # 0x0a1c
        ST_GLOBAL_IDX    R15, R6, R5, 0, 0   # 0x0a20
        LD_LOCAL         R14, 44   # 0x0a24
        C_MOV            R1, R15   # 0x0a28
        C_RET            224   # 0x0a2a
        ST_LOCAL         R14, 12   # 0x0a2c
        MOVI             R0, 0   # 0x0a30
        ST_LOCAL         R1, 16   # 0x0a34
        ADDI             R5, R1, -1   # 0x0a38
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0a3c
        BRA_PRED         0, L0b44   # 0x0a40
        MOVI             R9, 0   # 0x0a44
        MOVI             R6, 65535   # 0x0a48
        MOVI             R7, 2   # 0x0a4c
        MOVI             R10, 0   # 0x0a50
        MOVI             R8, 0   # 0x0a54
L0a58:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0a58
        BRA_PRED         0, L0aca   # 0x0a5c
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0a60
        BRA_PRED         0, L0aba   # 0x0a64
        ADD              R11, R4, R0, R0   # 0x0a68
        MOVI             R12, 0   # 0x0a6c
L0a70:  ADD              R13, R11, R12, R0   # 0x0a70
        ADD              R15, R12, R10, R0   # 0x0a74
        SZ_GLOBAL_LD_U8  R14, R9, R15, 0, 0   # 0x0a78
        SZ_GLOBAL_ST_8   R14, R3, R13, 0, 0   # 0x0a7c
        ADDI             R14, R15, 1   # 0x0a80
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0a84
        ADDI             R1, R13, 1   # 0x0a88
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0a8c
        ADDI             R1, R15, 2   # 0x0a90
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0a94
        ADDI             R14, R13, 2   # 0x0a98
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0a9c
        ADDI             R1, R15, 3   # 0x0aa0
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0aa4
        ADDI             R14, R13, 3   # 0x0aa8
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0aac
        C_ADDI           R12, 4   # 0x0ab0
        SETP_NE_NP       P0, R0, R8, R12   # 0x0ab2
        BRA_PRED         0, L0a70   # 0x0ab6
L0aba:  C_ADD            R0, R8   # 0x0aba
        ADD              R1, R0, R4, R0   # 0x0abc
        MOVI             R14, 44   # 0x0ac0
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0ac4
        C_ADDI           R0, 1   # 0x0ac8
L0aca:  C_ADDI           R2, 1   # 0x0aca
        ANDI             R10, R2, 7   # 0x0acc
        MOVI             R8, 4   # 0x0ad0
        SETP_LT_NP       P0, R0, R8, R10   # 0x0ad4
        BRA_PRED         0, L0af2   # 0x0ad8
        MOVI             R9, 0   # 0x0adc
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0ae0
        BRA_PRED         0, L0b10   # 0x0ae4
        MOVI             R8, 8   # 0x0ae8
        MOVI             R9, 32   # 0x0aec
        C_BRA            L0b10   # 0x0af0
L0af2:  ADDI             R1, R10, -5   # 0x0af2
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0af6
        BRA_PRED         0, L0b08   # 0x0afa
        MOVI             R8, 8   # 0x0afe
        MOVI             R9, 96   # 0x0b02
        C_BRA            L0b10   # 0x0b06
L0b08:  MOVI             R8, 8   # 0x0b08
        MOVI             R9, 64   # 0x0b0c
L0b10:  AND              R1, R2, R6, R0   # 0x0b10
        ANDI             R1, R1, 24   # 0x0b14
        C_ADD            R1, R9   # 0x0b18
        LD_GLOBAL        R14, R7, 28   # 0x0b1a
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0b1e
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0b22
        SHLI             R1, R1, 16   # 0x0b26
        SHRI             R14, R15, 16   # 0x0b2a
        OR               R9, R1, R14, R0   # 0x0b2e
        AND              R10, R15, R6, R0   # 0x0b32
        ADD              R1, R0, R8, R0   # 0x0b36
        C_ADDI           R1, 1   # 0x0b3a
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0b3c
        BRA_PRED         0, L0a58   # 0x0b40
L0b44:  LD_LOCAL         R1, 16   # 0x0b44
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0b48
        BRA_PRED         0, L0be6   # 0x0b4c
        SUB              R2, R1, R0, R0   # 0x0b50
        ANDI             R5, R2, 7   # 0x0b54
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0b58
        C_MOV            R2, R0   # 0x0b5c
        BRA_PRED         0, L0b7e   # 0x0b5e
        MOVI             R6, 0   # 0x0b62
        C_MOV            R2, R0   # 0x0b66
L0b68:  ADD              R7, R4, R2, R0   # 0x0b68
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0b6c
        C_ADDI           R2, 1   # 0x0b70
        ADDI             R5, R5, -1   # 0x0b72
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0b76
        BRA_PRED         0, L0b68   # 0x0b7a
L0b7e:  C_SUB            R0, R1   # 0x0b7e
        MOVI48           R5, 4294967288   # 0x0b80
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0b86
        BRA_PRED         0, L0be6   # 0x0b8a
        ADDI             R0, R2, 7   # 0x0b8e
        C_NEG            R1, R1   # 0x0b92
        MOVI             R2, 0   # 0x0b94
L0b98:  ADD              R5, R4, R0, R0   # 0x0b98
        ADDI             R6, R5, -7   # 0x0b9c
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0ba0
        ADDI             R6, R5, -6   # 0x0ba4
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0ba8
        ADDI             R6, R5, -5   # 0x0bac
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bb0
        ADDI             R6, R5, -4   # 0x0bb4
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bb8
        ADDI             R6, R5, -3   # 0x0bbc
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bc0
        ADDI             R6, R5, -2   # 0x0bc4
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bc8
        ADDI             R6, R5, -1   # 0x0bcc
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bd0
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0bd4
        C_ADDI           R0, 8   # 0x0bd8
        ADD              R5, R1, R0, R0   # 0x0bda
        SETP_NE_NPI      P0, R0, R5, 7   # 0x0bde
        BRA_PRED         0, L0b98   # 0x0be2
L0be6:  LD_LOCAL         R14, 12   # 0x0be6
        C_RET            224   # 0x0bea
        XOR              R0, R1, R2, R0   # 0x0bec
        C_ANDI           R0, 1   # 0x0bf0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0bf2
        C_SHRI           R2, 1   # 0x0bf6
        MOVI48           R0, 4294942721   # 0x0bf8
        XOR              R3, R2, R0, R0   # 0x0bfe
        MOV_P            R2, 0, R3, R0, R0   # 0x0c02
        SHRI             R3, R1, 1   # 0x0c06
        C_XOR            R3, R2   # 0x0c0a
        C_ANDI           R3, 1   # 0x0c0c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0c0e
        C_SHRI           R2, 1   # 0x0c12
        MOVI             R3, 32767   # 0x0c14
        C_AND            R2, R3   # 0x0c18
        XOR              R4, R2, R0, R0   # 0x0c1a
        MOV_P            R2, 0, R4, R0, R0   # 0x0c1e
        SHRI             R4, R1, 2   # 0x0c22
        C_XOR            R4, R2   # 0x0c26
        C_ANDI           R4, 1   # 0x0c28
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c2a
        C_SHRI           R2, 1   # 0x0c2e
        C_AND            R2, R3   # 0x0c30
        XOR              R4, R2, R0, R0   # 0x0c32
        MOV_P            R2, 0, R4, R0, R0   # 0x0c36
        SHRI             R4, R1, 3   # 0x0c3a
        C_XOR            R4, R2   # 0x0c3e
        C_ANDI           R4, 1   # 0x0c40
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c42
        C_SHRI           R2, 1   # 0x0c46
        C_AND            R2, R3   # 0x0c48
        XOR              R4, R2, R0, R0   # 0x0c4a
        MOV_P            R2, 0, R4, R0, R0   # 0x0c4e
        SHRI             R4, R1, 4   # 0x0c52
        C_XOR            R4, R2   # 0x0c56
        C_ANDI           R4, 1   # 0x0c58
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c5a
        C_SHRI           R2, 1   # 0x0c5e
        C_AND            R2, R3   # 0x0c60
        XOR              R4, R2, R0, R0   # 0x0c62
        MOV_P            R2, 0, R4, R0, R0   # 0x0c66
        SHRI             R4, R1, 5   # 0x0c6a
        C_XOR            R4, R2   # 0x0c6e
        C_ANDI           R4, 1   # 0x0c70
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c72
        C_SHRI           R2, 1   # 0x0c76
        C_AND            R2, R3   # 0x0c78
        XOR              R4, R2, R0, R0   # 0x0c7a
        MOV_P            R2, 0, R4, R0, R0   # 0x0c7e
        SHRI             R4, R1, 6   # 0x0c82
        C_XOR            R4, R2   # 0x0c86
        C_ANDI           R4, 1   # 0x0c88
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0c8a
        C_SHRI           R2, 1   # 0x0c8e
        C_AND            R2, R3   # 0x0c90
        XOR              R4, R2, R0, R0   # 0x0c92
        MOV_P            R2, 0, R4, R0, R0   # 0x0c96
        ANDI             R4, R1, 128   # 0x0c9a
        C_SHRI           R4, 7   # 0x0c9e
        ANDI             R5, R2, 1   # 0x0ca0
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0ca4
        C_SHRI           R2, 1   # 0x0ca8
        C_AND            R2, R3   # 0x0caa
        XOR              R4, R2, R0, R0   # 0x0cac
        MOV_P            R4, 0, R2, R0, R0   # 0x0cb0
        SHRI             R2, R1, 8   # 0x0cb4
        C_XOR            R2, R4   # 0x0cb8
        C_ANDI           R2, 1   # 0x0cba
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0cbc
        C_SHRI           R4, 1   # 0x0cc0
        AND              R2, R4, R3, R0   # 0x0cc2
        XOR              R4, R2, R0, R0   # 0x0cc6
        MOV_P            R2, 0, R4, R0, R0   # 0x0cca
        SHRI             R4, R1, 9   # 0x0cce
        C_XOR            R4, R2   # 0x0cd2
        C_ANDI           R4, 1   # 0x0cd4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cd6
        C_SHRI           R2, 1   # 0x0cda
        C_AND            R2, R3   # 0x0cdc
        XOR              R4, R2, R0, R0   # 0x0cde
        MOV_P            R2, 0, R4, R0, R0   # 0x0ce2
        SHRI             R4, R1, 10   # 0x0ce6
        C_XOR            R4, R2   # 0x0cea
        C_ANDI           R4, 1   # 0x0cec
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0cee
        C_SHRI           R2, 1   # 0x0cf2
        C_AND            R2, R3   # 0x0cf4
        XOR              R4, R2, R0, R0   # 0x0cf6
        MOV_P            R2, 0, R4, R0, R0   # 0x0cfa
        SHRI             R4, R1, 11   # 0x0cfe
        C_XOR            R4, R2   # 0x0d02
        C_ANDI           R4, 1   # 0x0d04
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d06
        C_SHRI           R2, 1   # 0x0d0a
        C_AND            R2, R3   # 0x0d0c
        XOR              R4, R2, R0, R0   # 0x0d0e
        MOV_P            R2, 0, R4, R0, R0   # 0x0d12
        SHRI             R4, R1, 12   # 0x0d16
        C_XOR            R4, R2   # 0x0d1a
        C_ANDI           R4, 1   # 0x0d1c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d1e
        C_SHRI           R2, 1   # 0x0d22
        C_AND            R2, R3   # 0x0d24
        XOR              R4, R2, R0, R0   # 0x0d26
        MOV_P            R2, 0, R4, R0, R0   # 0x0d2a
        SHRI             R4, R1, 13   # 0x0d2e
        C_XOR            R4, R2   # 0x0d32
        C_ANDI           R4, 1   # 0x0d34
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d36
        C_SHRI           R2, 1   # 0x0d3a
        C_AND            R2, R3   # 0x0d3c
        XOR              R4, R2, R0, R0   # 0x0d3e
        MOV_P            R2, 0, R4, R0, R0   # 0x0d42
        SHRI             R4, R1, 14   # 0x0d46
        C_XOR            R4, R2   # 0x0d4a
        C_ANDI           R4, 1   # 0x0d4c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d4e
        C_SHRI           R2, 1   # 0x0d52
        C_AND            R2, R3   # 0x0d54
        XOR              R4, R2, R0, R0   # 0x0d56
        MOV_P            R2, 0, R4, R0, R0   # 0x0d5a
        MOVI             R4, 32768   # 0x0d5e
        C_AND            R4, R1   # 0x0d62
        C_SHRI           R4, 15   # 0x0d64
        ANDI             R5, R2, 1   # 0x0d66
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0d6a
        C_SHRI           R2, 1   # 0x0d6e
        C_AND            R2, R3   # 0x0d70
        XOR              R4, R2, R0, R0   # 0x0d72
        MOV_P            R4, 0, R2, R0, R0   # 0x0d76
        SHRI             R2, R1, 16   # 0x0d7a
        C_XOR            R2, R4   # 0x0d7e
        C_ANDI           R2, 1   # 0x0d80
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d82
        C_SHRI           R4, 1   # 0x0d86
        AND              R2, R4, R3, R0   # 0x0d88
        XOR              R4, R2, R0, R0   # 0x0d8c
        MOV_P            R2, 0, R4, R0, R0   # 0x0d90
        SHRI             R4, R1, 17   # 0x0d94
        C_XOR            R4, R2   # 0x0d98
        C_ANDI           R4, 1   # 0x0d9a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0d9c
        C_SHRI           R2, 1   # 0x0da0
        C_AND            R2, R3   # 0x0da2
        XOR              R4, R2, R0, R0   # 0x0da4
        MOV_P            R2, 0, R4, R0, R0   # 0x0da8
        SHRI             R4, R1, 18   # 0x0dac
        C_XOR            R4, R2   # 0x0db0
        C_ANDI           R4, 1   # 0x0db2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0db4
        C_SHRI           R2, 1   # 0x0db8
        C_AND            R2, R3   # 0x0dba
        XOR              R4, R2, R0, R0   # 0x0dbc
        MOV_P            R2, 0, R4, R0, R0   # 0x0dc0
        SHRI             R4, R1, 19   # 0x0dc4
        C_XOR            R4, R2   # 0x0dc8
        C_ANDI           R4, 1   # 0x0dca
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dcc
        C_SHRI           R2, 1   # 0x0dd0
        C_AND            R2, R3   # 0x0dd2
        XOR              R4, R2, R0, R0   # 0x0dd4
        MOV_P            R2, 0, R4, R0, R0   # 0x0dd8
        SHRI             R4, R1, 20   # 0x0ddc
        C_XOR            R4, R2   # 0x0de0
        C_ANDI           R4, 1   # 0x0de2
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0de4
        C_SHRI           R2, 1   # 0x0de8
        C_AND            R2, R3   # 0x0dea
        XOR              R4, R2, R0, R0   # 0x0dec
        MOV_P            R2, 0, R4, R0, R0   # 0x0df0
        SHRI             R4, R1, 21   # 0x0df4
        C_XOR            R4, R2   # 0x0df8
        C_ANDI           R4, 1   # 0x0dfa
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0dfc
        C_SHRI           R2, 1   # 0x0e00
        C_AND            R2, R3   # 0x0e02
        XOR              R4, R2, R0, R0   # 0x0e04
        MOV_P            R2, 0, R4, R0, R0   # 0x0e08
        SHRI             R4, R1, 22   # 0x0e0c
        C_XOR            R4, R2   # 0x0e10
        C_ANDI           R4, 1   # 0x0e12
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e14
        C_SHRI           R2, 1   # 0x0e18
        C_AND            R2, R3   # 0x0e1a
        XOR              R4, R2, R0, R0   # 0x0e1c
        MOV_P            R2, 0, R4, R0, R0   # 0x0e20
        SHRI             R4, R1, 23   # 0x0e24
        C_ANDI           R4, 1   # 0x0e28
        ANDI             R5, R2, 1   # 0x0e2a
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0e2e
        C_SHRI           R2, 1   # 0x0e32
        C_AND            R2, R3   # 0x0e34
        XOR              R4, R2, R0, R0   # 0x0e36
        MOV_P            R4, 0, R2, R0, R0   # 0x0e3a
        SHRI             R2, R1, 24   # 0x0e3e
        C_XOR            R2, R4   # 0x0e42
        C_ANDI           R2, 1   # 0x0e44
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0e46
        C_SHRI           R4, 1   # 0x0e4a
        AND              R2, R4, R3, R0   # 0x0e4c
        XOR              R4, R2, R0, R0   # 0x0e50
        MOV_P            R2, 0, R4, R0, R0   # 0x0e54
        SHRI             R4, R1, 25   # 0x0e58
        C_XOR            R4, R2   # 0x0e5c
        C_ANDI           R4, 1   # 0x0e5e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e60
        C_SHRI           R2, 1   # 0x0e64
        C_AND            R2, R3   # 0x0e66
        XOR              R4, R2, R0, R0   # 0x0e68
        MOV_P            R2, 0, R4, R0, R0   # 0x0e6c
        SHRI             R4, R1, 26   # 0x0e70
        C_XOR            R4, R2   # 0x0e74
        C_ANDI           R4, 1   # 0x0e76
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e78
        C_SHRI           R2, 1   # 0x0e7c
        C_AND            R2, R3   # 0x0e7e
        XOR              R4, R2, R0, R0   # 0x0e80
        MOV_P            R2, 0, R4, R0, R0   # 0x0e84
        SHRI             R4, R1, 27   # 0x0e88
        C_XOR            R4, R2   # 0x0e8c
        C_ANDI           R4, 1   # 0x0e8e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e90
        C_SHRI           R2, 1   # 0x0e94
        C_AND            R2, R3   # 0x0e96
        XOR              R4, R2, R0, R0   # 0x0e98
        MOV_P            R2, 0, R4, R0, R0   # 0x0e9c
        SHRI             R4, R1, 28   # 0x0ea0
        C_XOR            R4, R2   # 0x0ea4
        C_ANDI           R4, 1   # 0x0ea6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ea8
        C_SHRI           R2, 1   # 0x0eac
        C_AND            R2, R3   # 0x0eae
        XOR              R4, R2, R0, R0   # 0x0eb0
        MOV_P            R2, 0, R4, R0, R0   # 0x0eb4
        SHRI             R4, R1, 29   # 0x0eb8
        C_XOR            R4, R2   # 0x0ebc
        C_ANDI           R4, 1   # 0x0ebe
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ec0
        C_SHRI           R2, 1   # 0x0ec4
        C_AND            R2, R3   # 0x0ec6
        XOR              R4, R2, R0, R0   # 0x0ec8
        MOV_P            R2, 0, R4, R0, R0   # 0x0ecc
        SHRI             R4, R1, 30   # 0x0ed0
        C_XOR            R4, R2   # 0x0ed4
        C_SHRI           R2, 1   # 0x0ed6
        C_AND            R2, R3   # 0x0ed8
        C_XOR            R0, R2   # 0x0eda
        C_ANDI           R4, 1   # 0x0edc
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ede
        MOV_P            R2, 0, R0, R0, R0   # 0x0ee2
        SHRI             R0, R1, 31   # 0x0ee6
        ANDI             R1, R2, 1   # 0x0eea
        SETP_EQ_NP       P0, R0, R0, R1   # 0x0eee
        C_SHRI           R2, 1   # 0x0ef2
        AND              R0, R2, R3, R0   # 0x0ef4
        MOVI             R1, 40961   # 0x0ef8
        C_XOR            R1, R0   # 0x0efc
        MOV_P            R1, 0, R0, R0, R0   # 0x0efe
        C_RET            224   # 0x0f02
        MOVI             R15, 2   # 0x0f04
        LD_GLOBAL        R15, R15, 24   # 0x0f08
        SRD              R0, 3   # 0x0f0c
        C_ADD            R15, R0   # 0x0f0e
        ST_LOCAL         R8, 72   # 0x0f10
        ST_LOCAL         R9, 76   # 0x0f14
        ST_LOCAL         R10, 80   # 0x0f18
        ST_LOCAL         R11, 84   # 0x0f1c
        ST_LOCAL         R12, 88   # 0x0f20
        ST_LOCAL         R13, 92   # 0x0f24
        ST_LOCAL         R14, 52   # 0x0f28
        ST_LOCAL         R6, 64   # 0x0f2c
        ST_LOCAL         R5, 56   # 0x0f30
        ST_LOCAL         R4, 68   # 0x0f34
        ST_LOCAL         R1, 48   # 0x0f38
        MOVI             R1, 0   # 0x0f3c
        ST_GLOBAL        R1, R15, 28   # 0x0f40
        ST_GLOBAL        R1, R15, 24   # 0x0f44
        ST_GLOBAL        R1, R15, 20   # 0x0f48
        ST_GLOBAL        R1, R15, 16   # 0x0f4c
        ST_GLOBAL        R1, R15, 12   # 0x0f50
        ST_GLOBAL        R1, R15, 8   # 0x0f54
        ST_GLOBAL        R1, R15, 4   # 0x0f58
        MOVI             R0, 0   # 0x0f5c
        ST_LOCAL         R0, 32   # 0x0f60
        C_ST_GLOBAL      R1, R15   # 0x0f64
        SZ_GLOBAL_LD_U8  R10, R2, R3, 0, 0   # 0x0f66
        LD_GLOBAL        R0, R15, 32   # 0x0f6a
        ST_LOCAL         R0, 60   # 0x0f6e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0f72
        MOVI             R0, 0   # 0x0f76
        ST_LOCAL         R0, 24   # 0x0f7a
        ST_LOCAL         R0, 28   # 0x0f7e
        ST_LOCAL         R0, 36   # 0x0f82
        ST_LOCAL         R0, 40   # 0x0f86
        ST_LOCAL         R0, 20   # 0x0f8a
        ST_LOCAL         R0, 44   # 0x0f8e
        BRA_PRED         0, L122e   # 0x0f92
        ST_LOCAL         R0, 32   # 0x0f96
        ST_LOCAL         R0, 24   # 0x0f9a
        ST_LOCAL         R0, 28   # 0x0f9e
        ST_LOCAL         R0, 36   # 0x0fa2
        ST_LOCAL         R0, 40   # 0x0fa6
        ST_LOCAL         R0, 20   # 0x0faa
        ST_LOCAL         R0, 44   # 0x0fae
        MOVI             R4, 0   # 0x0fb2
        ST_LOCAL         R4, 12   # 0x0fb6
        ST_LOCAL         R4, 16   # 0x0fba
        MOVI             R13, 0   # 0x0fbe
        MOVI             R6, 0   # 0x0fc2
        MOVI             R11, 0   # 0x0fc6
        MOVI             R8, 0   # 0x0fca
        C_MOV            R14, R10   # 0x0fce
        MOVI             R12, 0   # 0x0fd0
        C_MOV            R5, R3   # 0x0fd4
L0fd6:  ANDI             R4, R14, 255   # 0x0fd6
        SETP_NE_NPI      P0, R0, R4, 44   # 0x0fda
        ADDI             R7, R5, 1   # 0x0fde
        BRA_PRED         4, L1202   # 0x0fe2
        MOVI             R9, 3   # 0x0fe6
        SETP_LT_NP       P0, R0, R9, R12   # 0x0fea
        BRA_PRED         4, L1062   # 0x0fee
        MOVI             R9, 5   # 0x0ff2
        SETP_LT_NP       P0, R0, R9, R12   # 0x0ff6
        BRA_PRED         0, L1092   # 0x0ffa
        SETP_EQ_NPI      P0, R0, R12, 4   # 0x0ffe
        BRA_PRED         0, L111c   # 0x1002
        SETP_EQ_NPI      P0, R0, R12, 5   # 0x1006
        BRA_PRED         4, L11ee   # 0x100a
        ADDI             R4, R14, -58   # 0x100e
        ANDI             R4, R4, 255   # 0x1012
        MOVI             R9, 246   # 0x1016
        SETP_LT_U_NP     P1, R0, R4, R9   # 0x101a
        MOVI             R4, 5   # 0x101e
        MOVI             R9, 1   # 0x1022
        SEL              R12, 1, R9, R4, R0   # 0x1026
        ANDI             R4, R14, 223   # 0x102a
        SETP_EQ_NPI      P0, R0, R4, 69   # 0x102e
        MOVI             R4, 3   # 0x1032
        MOV_P            R12, 0, R4, R0, R0   # 0x1036
        ADDI             R4, R11, 1   # 0x103a
        LD_LOCAL         R14, 24   # 0x103e
        MOV_P            R14, 1, R4, R0, R0   # 0x1042
        MOV_P            R1, 1, R4, R0, R0   # 0x1046
        MOV_P            R11, 1, R4, R0, R0   # 0x104a
        MOV_P            R11, 0, R4, R0, R0   # 0x104e
        MOV_P            R1, 0, R4, R0, R0   # 0x1052
        MOV_P            R14, 0, R4, R0, R0   # 0x1056
        ST_LOCAL         R14, 24   # 0x105a
        BRA              L11ee   # 0x105e
L1062:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x1062
        BRA_PRED         0, L10e2   # 0x1066
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x106a
        BRA_PRED         0, L1192   # 0x106e
        SETP_EQ_NPI      P0, R0, R12, 3   # 0x1072
        BRA_PRED         4, L11ee   # 0x1076
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x107a
        BRA_PRED         0, L108a   # 0x107e
        SETP_NE_NPI      P0, R0, R4, 43   # 0x1082
        BRA_PRED         0, L11c6   # 0x1086
L108a:  MOVI             R12, 6   # 0x108a
        BRA              L11ca   # 0x108e
L1092:  SETP_EQ_NPI      P0, R0, R12, 6   # 0x1092
        BRA_PRED         0, L116a   # 0x1096
        SETP_EQ_NPI      P0, R0, R12, 7   # 0x109a
        BRA_PRED         4, L11ee   # 0x109e
        ADDI             R4, R14, -58   # 0x10a2
        ANDI             R4, R4, 255   # 0x10a6
        MOVI             R14, 246   # 0x10aa
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x10ae
        MOVI             R4, 1   # 0x10b2
        MOVI             R14, 7   # 0x10b6
        SEL              R12, 0, R4, R14, R0   # 0x10ba
        ADDI             R4, R8, 1   # 0x10be
        MOV_P            R8, 0, R4, R0, R0   # 0x10c2
        LD_LOCAL         R14, 12   # 0x10c6
        MOV_P            R14, 0, R4, R0, R0   # 0x10ca
        ST_LOCAL         R14, 12   # 0x10ce
        LD_LOCAL         R14, 20   # 0x10d2
        MOV_P            R14, 0, R4, R0, R0   # 0x10d6
        ST_LOCAL         R14, 20   # 0x10da
        BRA              L11ee   # 0x10de
L10e2:  ADDI             R14, R14, -58   # 0x10e2
        ANDI             R14, R14, 255   # 0x10e6
        MOVI             R9, 245   # 0x10ea
        SETP_LT_U_NP     P0, R0, R9, R14   # 0x10ee
        MOVI             R12, 4   # 0x10f2
        BRA_PRED         0, L11e4   # 0x10f6
        MOVI             R12, 2   # 0x10fa
        SETP_EQ_NPI      P0, R0, R4, 43   # 0x10fe
        BRA_PRED         0, L11e4   # 0x1102
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x1106
        BRA_PRED         0, L11e4   # 0x110a
        SETP_NE_NPI      P0, R0, R4, 46   # 0x110e
        BRA_PRED         0, L11d6   # 0x1112
        MOVI             R12, 5   # 0x1116
        C_BRA            L11e4   # 0x111a
L111c:  ADDI             R14, R14, -58   # 0x111c
        ANDI             R14, R14, 255   # 0x1120
        MOVI             R9, 246   # 0x1124
        SETP_LT_U_NP     P1, R0, R14, R9   # 0x1128
        MOVI             R14, 1   # 0x112c
        MOVI             R9, 4   # 0x1130
        SEL              R12, 1, R14, R9, R0   # 0x1134
        SETP_EQ_NPI      P0, R0, R4, 46   # 0x1138
        MOVI             R4, 5   # 0x113c
        MOV_P            R12, 0, R4, R0, R0   # 0x1140
        ADDI             R4, R6, 1   # 0x1144
        LD_LOCAL         R14, 28   # 0x1148
        MOV_P            R14, 1, R4, R0, R0   # 0x114c
        MOV_P            R0, 1, R4, R0, R0   # 0x1150
        MOV_P            R6, 1, R4, R0, R0   # 0x1154
        MOV_P            R6, 0, R4, R0, R0   # 0x1158
        MOV_P            R0, 0, R4, R0, R0   # 0x115c
        MOV_P            R14, 0, R4, R0, R0   # 0x1160
        ST_LOCAL         R14, 28   # 0x1164
        C_BRA            L11ee   # 0x1168
L116a:  ADDI             R4, R14, -58   # 0x116a
        ANDI             R4, R4, 255   # 0x116e
        MOVI             R14, 246   # 0x1172
        SETP_LT_U_NP     P0, R0, R4, R14   # 0x1176
        MOVI             R4, 1   # 0x117a
        MOVI             R14, 7   # 0x117e
        SEL              R12, 0, R4, R14, R0   # 0x1182
        LD_LOCAL         R4, 32   # 0x1186
        C_ADDI           R4, 1   # 0x118a
        ST_LOCAL         R4, 32   # 0x118c
        C_BRA            L11ee   # 0x1190
L1192:  SETP_EQ_NPI      P0, R0, R4, 46   # 0x1192
        MOVI             R4, 5   # 0x1196
        MOVI             R9, 1   # 0x119a
        SEL              R4, 0, R4, R9, R0   # 0x119e
        ADDI             R14, R14, -58   # 0x11a2
        ANDI             R14, R14, 255   # 0x11a6
        MOVI             R9, 246   # 0x11aa
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x11ae
        MOVI             R14, 4   # 0x11b2
        SEL              R12, 0, R4, R14, R0   # 0x11b6
        LD_LOCAL         R4, 40   # 0x11ba
        C_ADDI           R4, 1   # 0x11be
        ST_LOCAL         R4, 40   # 0x11c0
        C_BRA            L11ee   # 0x11c4
L11c6:  MOVI             R12, 1   # 0x11c6
L11ca:  LD_LOCAL         R4, 36   # 0x11ca
        C_ADDI           R4, 1   # 0x11ce
        ST_LOCAL         R4, 36   # 0x11d0
        C_BRA            L11ee   # 0x11d4
L11d6:  MOVI             R12, 1   # 0x11d6
        C_ADDI           R8, 1   # 0x11da
        ST_LOCAL         R8, 12   # 0x11dc
        ST_LOCAL         R8, 20   # 0x11e0
L11e4:  C_ADDI           R13, 1   # 0x11e4
        ST_LOCAL         R13, 16   # 0x11e6
        ST_LOCAL         R13, 44   # 0x11ea
L11ee:  SZ_GLOBAL_LD_U8  R14, R2, R5, 0, 1   # 0x11ee
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x11f2
        BRA_PRED         0, L1202   # 0x11f6
        SETP_EQ_NPI      P0, R0, R12, 1   # 0x11fa
        BRA_PRED         4, L1228   # 0x11fe
L1202:  LD_GLOBAL_IDX    R4, R15, R12, 1, 0   # 0x1202
        C_ADDI           R4, 1   # 0x1206
        ST_GLOBAL_IDX    R4, R15, R12, 1, 0   # 0x1208
        SZ_GLOBAL_LD_U8  R14, R2, R7, 0, 0   # 0x120c
        MOVI             R12, 0   # 0x1210
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1214
        LD_LOCAL         R13, 16   # 0x1218
        C_MOV            R6, R0   # 0x121c
        C_MOV            R11, R1   # 0x121e
        LD_LOCAL         R8, 12   # 0x1220
        BRA_PRED         0, L122e   # 0x1224
L1228:  C_MOV            R5, R7   # 0x1228
        BRA              L0fd6   # 0x122a
L122e:  LD_LOCAL         R1, 48   # 0x122e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1232
        SHLI             R0, R2, 16   # 0x1236
        LD_LOCAL         R4, 64   # 0x123a
        SHLI             R12, R4, 16   # 0x123e
        ADD              R6, R3, R1, R0   # 0x1242
        SHRI             R14, R2, 16   # 0x1246
        BRA_PRED         0, L12c6   # 0x124a
        ADD              R5, R3, R0, R0   # 0x124e
        SRAI             R1, R12, 16   # 0x1252
        ADD              R4, R1, R0, R0   # 0x1256
        C_ADD            R5, R1   # 0x125a
        C_NOT            R5, R5   # 0x125c
        C_MOV            R8, R3   # 0x125e
        LD_LOCAL         R11, 68   # 0x1260
L1264:  SZ_GLOBAL_LD_U8  R7, R2, R8, 0, 0   # 0x1264
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x1268
        BRA_PRED         0, L1276   # 0x126c
        C_XOR            R7, R11   # 0x1270
        SZ_GLOBAL_ST_8   R7, R2, R8, 0, 0   # 0x1272
L1276:  ADD              R7, R1, R8, R0   # 0x1276
        OR               R9, R0, R7, R0   # 0x127a
        C_AND            R9, R5   # 0x127e
        AND              R10, R0, R7, R0   # 0x1280
        C_OR             R9, R10   # 0x1284
        C_ADD            R8, R4   # 0x1286
        ADD              R10, R0, R6, R0   # 0x1288
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x128c
        OR               R8, R0, R6, R0   # 0x1290
        C_ANDN           R8, R10   # 0x1294
        AND              R10, R0, R6, R0   # 0x1296
        C_OR             R8, R10   # 0x129a
        SHRI             R8, R8, 31   # 0x129c
        SHRI             R9, R9, 31   # 0x12a0
        SETP_EQ_NP       P1, R0, R9, R8   # 0x12a4
        C_ADD            R8, R14   # 0x12a8
        C_ADD            R9, R14   # 0x12aa
        SETP_LT_U_NP     P2, R0, R9, R8   # 0x12ac
        C_SUB            R5, R1   # 0x12b0
        C_MOV            R8, R7   # 0x12b2
        BRA_PRED         2, L12c0   # 0x12b4
        PAND             P0, 1, 0   # 0x12b8
        C_MOV            R8, R7   # 0x12ba
        BRA_PRED         4, L12c2   # 0x12bc
L12c0:  C_BRA            L1264   # 0x12c0
L12c2:  SZ_GLOBAL_LD_U8  R10, R2, R3, 0, 0   # 0x12c2
L12c6:  ST_LOCAL         R12, 64   # 0x12c6
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x12ca
        BRA_PRED         0, L154c   # 0x12ce
        MOVI             R1, 0   # 0x12d2
        LD_LOCAL         R9, 28   # 0x12d6
        ST_LOCAL         R9, 16   # 0x12da
        LD_LOCAL         R8, 24   # 0x12de
        C_MOV            R13, R8   # 0x12e2
        LD_LOCAL         R12, 20   # 0x12e4
        ST_LOCAL         R12, 12   # 0x12e8
        C_MOV            R7, R3   # 0x12ec
L12ee:  ANDI             R4, R10, 255   # 0x12ee
        SETP_NE_NPI      P0, R0, R4, 44   # 0x12f2
        ADDI             R5, R7, 1   # 0x12f6
        BRA_PRED         4, L1522   # 0x12fa
        MOVI             R11, 3   # 0x12fe
        SETP_LT_NP       P0, R0, R11, R1   # 0x1302
        BRA_PRED         4, L137a   # 0x1306
        MOVI             R11, 5   # 0x130a
        SETP_LT_NP       P0, R0, R11, R1   # 0x130e
        BRA_PRED         0, L13aa   # 0x1312
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x1316
        BRA_PRED         0, L1434   # 0x131a
        SETP_EQ_NPI      P0, R0, R1, 5   # 0x131e
        BRA_PRED         4, L150e   # 0x1322
        ADDI             R1, R10, -58   # 0x1326
        ANDI             R1, R1, 255   # 0x132a
        MOVI             R4, 246   # 0x132e
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x1332
        MOVI             R1, 5   # 0x1336
        MOVI             R4, 1   # 0x133a
        SEL              R1, 1, R4, R1, R0   # 0x133e
        ANDI             R4, R10, 223   # 0x1342
        SETP_EQ_NPI      P0, R0, R4, 69   # 0x1346
        MOVI             R4, 3   # 0x134a
        MOV_P            R1, 0, R4, R0, R0   # 0x134e
        ADDI             R4, R8, 1   # 0x1352
        LD_LOCAL         R10, 24   # 0x1356
        MOV_P            R10, 1, R4, R0, R0   # 0x135a
        MOV_P            R13, 1, R4, R0, R0   # 0x135e
        MOV_P            R8, 1, R4, R0, R0   # 0x1362
        MOV_P            R8, 0, R4, R0, R0   # 0x1366
        MOV_P            R13, 0, R4, R0, R0   # 0x136a
        MOV_P            R10, 0, R4, R0, R0   # 0x136e
        ST_LOCAL         R10, 24   # 0x1372
        BRA              L150e   # 0x1376
L137a:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x137a
        BRA_PRED         0, L13fa   # 0x137e
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x1382
        BRA_PRED         0, L14b2   # 0x1386
        SETP_EQ_NPI      P0, R0, R1, 3   # 0x138a
        BRA_PRED         4, L150e   # 0x138e
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x1392
        BRA_PRED         0, L13a2   # 0x1396
        SETP_NE_NPI      P0, R0, R4, 43   # 0x139a
        BRA_PRED         0, L14e6   # 0x139e
L13a2:  MOVI             R1, 6   # 0x13a2
        BRA              L14ea   # 0x13a6
L13aa:  SETP_EQ_NPI      P0, R0, R1, 6   # 0x13aa
        BRA_PRED         0, L148a   # 0x13ae
        SETP_EQ_NPI      P0, R0, R1, 7   # 0x13b2
        BRA_PRED         4, L150e   # 0x13b6
        ADDI             R1, R10, -58   # 0x13ba
        ANDI             R1, R1, 255   # 0x13be
        MOVI             R4, 246   # 0x13c2
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x13c6
        MOVI             R1, 1   # 0x13ca
        MOVI             R4, 7   # 0x13ce
        SEL              R1, 0, R1, R4, R0   # 0x13d2
        ADDI             R4, R12, 1   # 0x13d6
        MOV_P            R12, 0, R4, R0, R0   # 0x13da
        LD_LOCAL         R10, 12   # 0x13de
        MOV_P            R10, 0, R4, R0, R0   # 0x13e2
        ST_LOCAL         R10, 12   # 0x13e6
        LD_LOCAL         R10, 20   # 0x13ea
        MOV_P            R10, 0, R4, R0, R0   # 0x13ee
        ST_LOCAL         R10, 20   # 0x13f2
        BRA              L150e   # 0x13f6
L13fa:  ADDI             R1, R10, -58   # 0x13fa
        ANDI             R1, R1, 255   # 0x13fe
        MOVI             R10, 245   # 0x1402
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x1406
        MOVI             R1, 4   # 0x140a
        BRA_PRED         0, L1504   # 0x140e
        MOVI             R1, 2   # 0x1412
        SETP_EQ_NPI      P0, R0, R4, 43   # 0x1416
        BRA_PRED         0, L1504   # 0x141a
        SETP_EQ_NPI      P0, R0, R4, 45   # 0x141e
        BRA_PRED         0, L1504   # 0x1422
        SETP_NE_NPI      P0, R0, R4, 46   # 0x1426
        BRA_PRED         0, L14f6   # 0x142a
        MOVI             R1, 5   # 0x142e
        C_BRA            L1504   # 0x1432
L1434:  ADDI             R1, R10, -58   # 0x1434
        ANDI             R1, R1, 255   # 0x1438
        MOVI             R10, 246   # 0x143c
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x1440
        MOVI             R1, 1   # 0x1444
        MOVI             R10, 4   # 0x1448
        SEL              R1, 1, R1, R10, R0   # 0x144c
        SETP_EQ_NPI      P0, R0, R4, 46   # 0x1450
        MOVI             R4, 5   # 0x1454
        MOV_P            R1, 0, R4, R0, R0   # 0x1458
        ADDI             R4, R9, 1   # 0x145c
        LD_LOCAL         R10, 28   # 0x1460
        MOV_P            R10, 1, R4, R0, R0   # 0x1464
        LD_LOCAL         R11, 16   # 0x1468
        MOV_P            R11, 1, R4, R0, R0   # 0x146c
        MOV_P            R9, 1, R4, R0, R0   # 0x1470
        MOV_P            R9, 0, R4, R0, R0   # 0x1474
        MOV_P            R11, 0, R4, R0, R0   # 0x1478
        ST_LOCAL         R11, 16   # 0x147c
        MOV_P            R10, 0, R4, R0, R0   # 0x1480
        ST_LOCAL         R10, 28   # 0x1484
        C_BRA            L150e   # 0x1488
L148a:  ADDI             R1, R10, -58   # 0x148a
        ANDI             R1, R1, 255   # 0x148e
        MOVI             R4, 246   # 0x1492
        SETP_LT_U_NP     P0, R0, R1, R4   # 0x1496
        MOVI             R1, 1   # 0x149a
        MOVI             R4, 7   # 0x149e
        SEL              R1, 0, R1, R4, R0   # 0x14a2
        LD_LOCAL         R4, 32   # 0x14a6
        C_ADDI           R4, 1   # 0x14aa
        ST_LOCAL         R4, 32   # 0x14ac
        C_BRA            L150e   # 0x14b0
L14b2:  SETP_EQ_NPI      P0, R0, R4, 46   # 0x14b2
        MOVI             R1, 5   # 0x14b6
        MOVI             R4, 1   # 0x14ba
        SEL              R1, 0, R1, R4, R0   # 0x14be
        ADDI             R4, R10, -58   # 0x14c2
        ANDI             R4, R4, 255   # 0x14c6
        MOVI             R10, 246   # 0x14ca
        SETP_LT_U_NP     P0, R0, R4, R10   # 0x14ce
        MOVI             R4, 4   # 0x14d2
        SEL              R1, 0, R1, R4, R0   # 0x14d6
        LD_LOCAL         R4, 40   # 0x14da
        C_ADDI           R4, 1   # 0x14de
        ST_LOCAL         R4, 40   # 0x14e0
        C_BRA            L150e   # 0x14e4
L14e6:  MOVI             R1, 1   # 0x14e6
L14ea:  LD_LOCAL         R4, 36   # 0x14ea
        C_ADDI           R4, 1   # 0x14ee
        ST_LOCAL         R4, 36   # 0x14f0
        C_BRA            L150e   # 0x14f4
L14f6:  MOVI             R1, 1   # 0x14f6
        C_ADDI           R12, 1   # 0x14fa
        ST_LOCAL         R12, 12   # 0x14fc
        ST_LOCAL         R12, 20   # 0x1500
L1504:  LD_LOCAL         R4, 44   # 0x1504
        C_ADDI           R4, 1   # 0x1508
        ST_LOCAL         R4, 44   # 0x150a
L150e:  SZ_GLOBAL_LD_U8  R10, R2, R7, 0, 1   # 0x150e
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x1512
        BRA_PRED         0, L1522   # 0x1516
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x151a
        BRA_PRED         4, L1546   # 0x151e
L1522:  LD_GLOBAL_IDX    R4, R15, R1, 1, 0   # 0x1522
        C_ADDI           R4, 1   # 0x1526
        ST_GLOBAL_IDX    R4, R15, R1, 1, 0   # 0x1528
        SZ_GLOBAL_LD_U8  R10, R2, R5, 0, 0   # 0x152c
        MOVI             R1, 0   # 0x1530
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x1534
        LD_LOCAL         R9, 16   # 0x1538
        C_MOV            R8, R13   # 0x153c
        LD_LOCAL         R12, 12   # 0x153e
        BRA_PRED         0, L154c   # 0x1542
L1546:  C_MOV            R7, R5   # 0x1546
        BRA              L12ee   # 0x1548
L154c:  LD_LOCAL         R1, 48   # 0x154c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1550
        LD_LOCAL         R10, 56   # 0x1554
        BRA_PRED         0, L15ce   # 0x1558
        ADD              R5, R3, R0, R0   # 0x155c
        LD_LOCAL         R1, 64   # 0x1560
        SRAI             R1, R1, 16   # 0x1564
        ADD              R4, R1, R0, R0   # 0x1568
        C_ADD            R5, R1   # 0x156c
        C_NOT            R5, R5   # 0x156e
L1570:  SZ_GLOBAL_LD_U8  R7, R2, R3, 0, 0   # 0x1570
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x1574
        BRA_PRED         0, L1582   # 0x1578
        C_XOR            R7, R10   # 0x157c
        SZ_GLOBAL_ST_8   R7, R2, R3, 0, 0   # 0x157e
L1582:  ADD              R7, R1, R3, R0   # 0x1582
        OR               R8, R0, R7, R0   # 0x1586
        C_AND            R8, R5   # 0x158a
        AND              R9, R0, R7, R0   # 0x158c
        C_OR             R8, R9   # 0x1590
        C_ADD            R3, R4   # 0x1592
        ADD              R9, R0, R6, R0   # 0x1594
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x1598
        OR               R3, R0, R6, R0   # 0x159c
        C_ANDN           R3, R9   # 0x15a0
        AND              R9, R0, R6, R0   # 0x15a2
        C_OR             R3, R9   # 0x15a6
        SHRI             R3, R3, 31   # 0x15a8
        SHRI             R8, R8, 31   # 0x15ac
        SETP_EQ_NP       P1, R0, R8, R3   # 0x15b0
        C_ADD            R3, R14   # 0x15b4
        C_ADD            R8, R14   # 0x15b6
        SETP_LT_U_NP     P2, R0, R8, R3   # 0x15b8
        C_SUB            R5, R1   # 0x15bc
        C_MOV            R3, R7   # 0x15be
        BRA_PRED         2, L15cc   # 0x15c0
        PAND             P0, 1, 0   # 0x15c4
        C_MOV            R3, R7   # 0x15c6
        BRA_PRED         4, L15ce   # 0x15c8
L15cc:  C_BRA            L1570   # 0x15cc
L15ce:  MOVI             R0, 65535   # 0x15ce
        LD_LOCAL         R1, 60   # 0x15d2
        AND              R2, R1, R0, R0   # 0x15d6
        C_LD_GLOBAL      R1, R15   # 0x15da
        CALL             R14, 129798   # 0x15dc
        MOVI             R15, 2   # 0x15e0
        LD_GLOBAL        R15, R15, 24   # 0x15e4
        SRD              R3, 3   # 0x15e8
        C_ADD            R15, R3   # 0x15ea
        C_MOV            R2, R1   # 0x15ec
        LD_LOCAL         R1, 44   # 0x15ee
        CALL             R14, 129787   # 0x15f2
        MOVI             R15, 2   # 0x15f6
        LD_GLOBAL        R15, R15, 24   # 0x15fa
        SRD              R3, 3   # 0x15fe
        C_ADD            R15, R3   # 0x1600
        C_MOV            R2, R1   # 0x1602
        LD_GLOBAL        R1, R15, 4   # 0x1604
        CALL             R14, 129776   # 0x1608
        MOVI             R15, 2   # 0x160c
        LD_GLOBAL        R15, R15, 24   # 0x1610
        SRD              R3, 3   # 0x1614
        C_ADD            R15, R3   # 0x1616
        C_MOV            R2, R1   # 0x1618
        LD_LOCAL         R1, 20   # 0x161a
        CALL             R14, 129765   # 0x161e
        MOVI             R15, 2   # 0x1622
        LD_GLOBAL        R15, R15, 24   # 0x1626
        SRD              R3, 3   # 0x162a
        C_ADD            R15, R3   # 0x162c
        C_MOV            R2, R1   # 0x162e
        LD_GLOBAL        R1, R15, 8   # 0x1630
        CALL             R14, 129754   # 0x1634
        MOVI             R15, 2   # 0x1638
        LD_GLOBAL        R15, R15, 24   # 0x163c
        SRD              R3, 3   # 0x1640
        C_ADD            R15, R3   # 0x1642
        C_MOV            R2, R1   # 0x1644
        LD_LOCAL         R1, 40   # 0x1646
        CALL             R14, 129743   # 0x164a
        MOVI             R15, 2   # 0x164e
        LD_GLOBAL        R15, R15, 24   # 0x1652
        SRD              R3, 3   # 0x1656
        C_ADD            R15, R3   # 0x1658
        C_MOV            R2, R1   # 0x165a
        LD_GLOBAL        R1, R15, 12   # 0x165c
        CALL             R14, 129732   # 0x1660
        MOVI             R15, 2   # 0x1664
        LD_GLOBAL        R15, R15, 24   # 0x1668
        SRD              R3, 3   # 0x166c
        C_ADD            R15, R3   # 0x166e
        C_MOV            R2, R1   # 0x1670
        LD_LOCAL         R1, 36   # 0x1672
        CALL             R14, 129721   # 0x1676
        MOVI             R15, 2   # 0x167a
        LD_GLOBAL        R15, R15, 24   # 0x167e
        SRD              R3, 3   # 0x1682
        C_ADD            R15, R3   # 0x1684
        C_MOV            R2, R1   # 0x1686
        LD_GLOBAL        R1, R15, 16   # 0x1688
        CALL             R14, 129710   # 0x168c
        MOVI             R15, 2   # 0x1690
        LD_GLOBAL        R15, R15, 24   # 0x1694
        SRD              R3, 3   # 0x1698
        C_ADD            R15, R3   # 0x169a
        C_MOV            R2, R1   # 0x169c
        LD_LOCAL         R1, 28   # 0x169e
        CALL             R14, 129699   # 0x16a2
        MOVI             R15, 2   # 0x16a6
        LD_GLOBAL        R15, R15, 24   # 0x16aa
        SRD              R3, 3   # 0x16ae
        C_ADD            R15, R3   # 0x16b0
        C_MOV            R2, R1   # 0x16b2
        LD_GLOBAL        R1, R15, 20   # 0x16b4
        CALL             R14, 129688   # 0x16b8
        MOVI             R15, 2   # 0x16bc
        LD_GLOBAL        R15, R15, 24   # 0x16c0
        SRD              R3, 3   # 0x16c4
        C_ADD            R15, R3   # 0x16c6
        C_MOV            R2, R1   # 0x16c8
        LD_LOCAL         R1, 24   # 0x16ca
        CALL             R14, 129677   # 0x16ce
        MOVI             R15, 2   # 0x16d2
        LD_GLOBAL        R15, R15, 24   # 0x16d6
        SRD              R3, 3   # 0x16da
        C_ADD            R15, R3   # 0x16dc
        C_MOV            R2, R1   # 0x16de
        LD_GLOBAL        R1, R15, 24   # 0x16e0
        CALL             R14, 129666   # 0x16e4
        MOVI             R15, 2   # 0x16e8
        LD_GLOBAL        R15, R15, 24   # 0x16ec
        SRD              R3, 3   # 0x16f0
        C_ADD            R15, R3   # 0x16f2
        C_MOV            R2, R1   # 0x16f4
        LD_LOCAL         R1, 32   # 0x16f6
        CALL             R14, 129655   # 0x16fa
        MOVI             R15, 2   # 0x16fe
        LD_GLOBAL        R15, R15, 24   # 0x1702
        SRD              R3, 3   # 0x1706
        C_ADD            R15, R3   # 0x1708
        C_MOV            R2, R1   # 0x170a
        LD_GLOBAL        R1, R15, 28   # 0x170c
        CALL             R14, 129644   # 0x1710
        MOVI             R15, 2   # 0x1714
        LD_GLOBAL        R15, R15, 24   # 0x1718
        SRD              R3, 3   # 0x171c
        C_ADD            R15, R3   # 0x171e
        C_MOV            R2, R1   # 0x1720
        MOVI             R1, 0   # 0x1722
        CALL             R14, 129633   # 0x1726
        MOVI             R15, 2   # 0x172a
        LD_GLOBAL        R15, R15, 24   # 0x172e
        SRD              R3, 3   # 0x1732
        C_ADD            R15, R3   # 0x1734
        LD_LOCAL         R14, 52   # 0x1736
        LD_LOCAL         R13, 92   # 0x173a
        LD_LOCAL         R12, 88   # 0x173e
        LD_LOCAL         R11, 84   # 0x1742
        LD_LOCAL         R10, 80   # 0x1746
        LD_LOCAL         R9, 76   # 0x174a
        LD_LOCAL         R8, 72   # 0x174e
        C_RET            224   # 0x1752
        XOR              R0, R2, R1, R0   # 0x1754
        C_ANDI           R0, 1   # 0x1758
        SETP_NE_NPI      P0, R0, R0, 0   # 0x175a
        C_SHRI           R2, 1   # 0x175e
        MOVI48           R3, 4294942721   # 0x1760
        XOR              R0, R2, R3, R0   # 0x1766
        MOV_P            R2, 0, R0, R0, R0   # 0x176a
        SHRI             R0, R1, 1   # 0x176e
        C_XOR            R0, R2   # 0x1772
        C_ANDI           R0, 1   # 0x1774
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1776
        C_SHRI           R2, 1   # 0x177a
        MOVI             R0, 32767   # 0x177c
        C_AND            R2, R0   # 0x1780
        XOR              R4, R2, R3, R0   # 0x1782
        MOV_P            R2, 0, R4, R0, R0   # 0x1786
        SHRI             R4, R1, 2   # 0x178a
        C_XOR            R4, R2   # 0x178e
        C_ANDI           R4, 1   # 0x1790
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1792
        C_SHRI           R2, 1   # 0x1796
        C_AND            R2, R0   # 0x1798
        XOR              R4, R2, R3, R0   # 0x179a
        MOV_P            R2, 0, R4, R0, R0   # 0x179e
        SHRI             R4, R1, 3   # 0x17a2
        C_XOR            R4, R2   # 0x17a6
        C_ANDI           R4, 1   # 0x17a8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17aa
        C_SHRI           R2, 1   # 0x17ae
        C_AND            R2, R0   # 0x17b0
        XOR              R4, R2, R3, R0   # 0x17b2
        MOV_P            R2, 0, R4, R0, R0   # 0x17b6
        SHRI             R4, R1, 4   # 0x17ba
        C_XOR            R4, R2   # 0x17be
        C_ANDI           R4, 1   # 0x17c0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17c2
        C_SHRI           R2, 1   # 0x17c6
        C_AND            R2, R0   # 0x17c8
        XOR              R4, R2, R3, R0   # 0x17ca
        MOV_P            R2, 0, R4, R0, R0   # 0x17ce
        SHRI             R4, R1, 5   # 0x17d2
        C_XOR            R4, R2   # 0x17d6
        C_ANDI           R4, 1   # 0x17d8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17da
        C_SHRI           R2, 1   # 0x17de
        C_AND            R2, R0   # 0x17e0
        XOR              R4, R2, R3, R0   # 0x17e2
        MOV_P            R2, 0, R4, R0, R0   # 0x17e6
        SHRI             R4, R1, 6   # 0x17ea
        C_XOR            R4, R2   # 0x17ee
        C_ANDI           R4, 1   # 0x17f0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x17f2
        C_SHRI           R2, 1   # 0x17f6
        C_AND            R2, R0   # 0x17f8
        XOR              R4, R2, R3, R0   # 0x17fa
        MOV_P            R2, 0, R4, R0, R0   # 0x17fe
        ANDI             R4, R1, 128   # 0x1802
        C_SHRI           R4, 7   # 0x1806
        ANDI             R5, R2, 1   # 0x1808
        SETP_EQ_NP       P0, R0, R4, R5   # 0x180c
        C_SHRI           R2, 1   # 0x1810
        C_AND            R2, R0   # 0x1812
        XOR              R4, R2, R3, R0   # 0x1814
        MOV_P            R4, 0, R2, R0, R0   # 0x1818
        SHRI             R2, R1, 8   # 0x181c
        C_XOR            R2, R4   # 0x1820
        C_ANDI           R2, 1   # 0x1822
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1824
        C_SHRI           R4, 1   # 0x1828
        AND              R2, R4, R0, R0   # 0x182a
        XOR              R4, R2, R3, R0   # 0x182e
        MOV_P            R2, 0, R4, R0, R0   # 0x1832
        SHRI             R4, R1, 9   # 0x1836
        C_XOR            R4, R2   # 0x183a
        C_ANDI           R4, 1   # 0x183c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x183e
        C_SHRI           R2, 1   # 0x1842
        C_AND            R2, R0   # 0x1844
        XOR              R4, R2, R3, R0   # 0x1846
        MOV_P            R2, 0, R4, R0, R0   # 0x184a
        SHRI             R4, R1, 10   # 0x184e
        C_XOR            R4, R2   # 0x1852
        C_ANDI           R4, 1   # 0x1854
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1856
        C_SHRI           R2, 1   # 0x185a
        C_AND            R2, R0   # 0x185c
        XOR              R4, R2, R3, R0   # 0x185e
        MOV_P            R2, 0, R4, R0, R0   # 0x1862
        SHRI             R4, R1, 11   # 0x1866
        C_XOR            R4, R2   # 0x186a
        C_ANDI           R4, 1   # 0x186c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x186e
        C_SHRI           R2, 1   # 0x1872
        C_AND            R2, R0   # 0x1874
        XOR              R4, R2, R3, R0   # 0x1876
        MOV_P            R2, 0, R4, R0, R0   # 0x187a
        SHRI             R4, R1, 12   # 0x187e
        C_XOR            R4, R2   # 0x1882
        C_ANDI           R4, 1   # 0x1884
        SETP_NE_NPI      P0, R0, R4, 0   # 0x1886
        C_SHRI           R2, 1   # 0x188a
        C_AND            R2, R0   # 0x188c
        XOR              R4, R2, R3, R0   # 0x188e
        MOV_P            R2, 0, R4, R0, R0   # 0x1892
        SHRI             R4, R1, 13   # 0x1896
        C_XOR            R4, R2   # 0x189a
        C_ANDI           R4, 1   # 0x189c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x189e
        C_SHRI           R2, 1   # 0x18a2
        C_AND            R2, R0   # 0x18a4
        XOR              R4, R2, R3, R0   # 0x18a6
        MOV_P            R2, 0, R4, R0, R0   # 0x18aa
        SHRI             R4, R1, 14   # 0x18ae
        C_XOR            R4, R2   # 0x18b2
        C_SHRI           R2, 1   # 0x18b4
        C_AND            R2, R0   # 0x18b6
        C_XOR            R3, R2   # 0x18b8
        C_ANDI           R4, 1   # 0x18ba
        SETP_NE_NPI      P0, R0, R4, 0   # 0x18bc
        MOV_P            R2, 0, R3, R0, R0   # 0x18c0
        MOVI             R3, 32768   # 0x18c4
        C_AND            R1, R3   # 0x18c8
        C_SHRI           R1, 15   # 0x18ca
        ANDI             R3, R2, 1   # 0x18cc
        SETP_EQ_NP       P0, R0, R1, R3   # 0x18d0
        C_SHRI           R2, 1   # 0x18d4
        C_AND            R0, R2   # 0x18d6
        MOVI             R1, 40961   # 0x18d8
        C_XOR            R1, R0   # 0x18dc
        MOV_P            R1, 0, R0, R0, R0   # 0x18de
        C_RET            224   # 0x18e2
        ST_LOCAL         R8, 72   # 0x18e4
        ST_LOCAL         R9, 76   # 0x18e8
        ST_LOCAL         R10, 80   # 0x18ec
        ST_LOCAL         R11, 84   # 0x18f0
        ST_LOCAL         R12, 88   # 0x18f4
        ST_LOCAL         R13, 92   # 0x18f8
        ST_LOCAL         R14, 56   # 0x18fc
        ST_LOCAL         R4, 60   # 0x1900
        LD_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x1904
        SHLI             R0, R0, 16   # 0x1908
        ST_LOCAL         R0, 40   # 0x190c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 16   # 0x1910
        ST_LOCAL         R0, 44   # 0x1914
        SHRI             R0, R0, 16   # 0x1918
        ST_LOCAL         R0, 68   # 0x191c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x1920
        SHLI             R0, R0, 16   # 0x1924
        LD_GLOBAL_IDX    R7, R1, R2, 0, 8   # 0x1928
        SHRI             R4, R7, 16   # 0x192c
        C_OR             R0, R4   # 0x1930
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x1932
        SHLI             R4, R4, 16   # 0x1936
        LD_GLOBAL_IDX    R5, R1, R2, 0, 24   # 0x193a
        SHRI             R6, R5, 16   # 0x193e
        OR               R8, R4, R6, R0   # 0x1942
        MOVI             R6, 65535   # 0x1946
        AND              R4, R7, R6, R0   # 0x194a
        C_AND            R5, R6   # 0x194e
        ST_LOCAL         R5, 16   # 0x1950
        LD_GLOBAL_IDX    R1, R1, R2, 0, 0   # 0x1954
        ST_LOCAL         R3, 48   # 0x1958
        ORI              R2, R3, -4096   # 0x195c
        ST_LOCAL         R2, 28   # 0x1960
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1964
        ANDI             R10, R1, -2   # 0x1968
        ANDI             R2, R1, 1   # 0x196c
        ST_LOCAL         R2, 24   # 0x1970
        ADDI             R2, R1, -1   # 0x1974
        ST_LOCAL         R2, 20   # 0x1978
        ANDI             R2, R1, -4   # 0x197c
        ST_LOCAL         R2, 52   # 0x1980
        MOVI             R9, 0   # 0x1984
        BRA_PRED         0, L1bee   # 0x1988
        ANDI             R2, R1, 3   # 0x198c
        MOVI             R5, 0   # 0x1990
        MOVI             R6, 0   # 0x1994
        LD_LOCAL         R7, 48   # 0x1998
        LD_LOCAL         R14, 52   # 0x199c
L19a0:  LD_LOCAL         R3, 20   # 0x19a0
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x19a4
        MOVI             R3, 0   # 0x19a8
        BRA_PRED         0, L19f4   # 0x19ac
L19b0:  ADD              R15, R5, R3, R0   # 0x19b0
        C_SHLI           R15, 1   # 0x19b4
        C_ADD            R15, R4   # 0x19b6
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x19b8
        C_ADD            R9, R7   # 0x19bc
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x19be
        ADDI             R9, R15, 2   # 0x19c2
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x19c6
        C_ADD            R11, R7   # 0x19ca
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x19cc
        ADDI             R9, R15, 4   # 0x19d0
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x19d4
        C_ADD            R11, R7   # 0x19d8
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x19da
        C_ADDI           R15, 6   # 0x19de
        SZ_GLOBAL_LD_U16 R9, R0, R15, 0, 0   # 0x19e0
        C_ADD            R9, R7   # 0x19e4
        SZ_GLOBAL_ST_16  R9, R0, R15, 0, 0   # 0x19e6
        C_ADDI           R3, 4   # 0x19ea
        SETP_NE_NP       P0, R0, R14, R3   # 0x19ec
        BRA_PRED         0, L19b0   # 0x19f0
L19f4:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x19f4
        BRA_PRED         0, L1a1e   # 0x19f8
        C_ADD            R3, R5   # 0x19fc
        C_MOV            R15, R2   # 0x19fe
L1a00:  SHLI             R9, R3, 1   # 0x1a00
        C_ADD            R9, R4   # 0x1a04
        SZ_GLOBAL_LD_U16 R11, R0, R9, 0, 0   # 0x1a06
        C_ADD            R11, R7   # 0x1a0a
        SZ_GLOBAL_ST_16  R11, R0, R9, 0, 0   # 0x1a0c
        C_ADDI           R3, 1   # 0x1a10
        ADDI             R15, R15, -1   # 0x1a12
        SETP_NE_NPI      P0, R0, R15, 0   # 0x1a16
        BRA_PRED         0, L1a00   # 0x1a1a
L1a1e:  C_ADD            R5, R1   # 0x1a1e
        C_ADDI           R6, 1   # 0x1a20
        SETP_NE_NP       P0, R0, R6, R1   # 0x1a22
        BRA_PRED         0, L19a0   # 0x1a26
        MOVI             R5, 0   # 0x1a2a
        SHLI             R3, R7, 16   # 0x1a2e
        SRAI             R15, R3, 16   # 0x1a32
        MOVI             R11, 0   # 0x1a36
        LD_LOCAL         R7, 16   # 0x1a3a
L1a3e:  LD_LOCAL         R3, 20   # 0x1a3e
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1a42
        MOVI             R6, 0   # 0x1a46
        BRA_PRED         0, L1ab8   # 0x1a4a
L1a4e:  ADD              R3, R5, R6, R0   # 0x1a4e
        SHLI             R9, R3, 2   # 0x1a52
        C_ADD            R9, R7   # 0x1a56
        SHLI             R12, R3, 1   # 0x1a58
        C_ADD            R12, R4   # 0x1a5c
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x1a5e
        C_MUL_LO         R12, R15   # 0x1a62
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x1a64
        ADDI             R9, R3, 1   # 0x1a68
        SHLI             R12, R9, 2   # 0x1a6c
        C_ADD            R12, R7   # 0x1a70
        C_SHLI           R9, 1   # 0x1a72
        C_ADD            R9, R4   # 0x1a74
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1a76
        C_MUL_LO         R9, R15   # 0x1a7a
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x1a7c
        ADDI             R9, R3, 2   # 0x1a80
        SHLI             R12, R9, 2   # 0x1a84
        C_ADD            R12, R7   # 0x1a88
        C_SHLI           R9, 1   # 0x1a8a
        C_ADD            R9, R4   # 0x1a8c
        SZ_GLOBAL_LD_S16 R9, R0, R9, 0, 0   # 0x1a8e
        C_MUL_LO         R9, R15   # 0x1a92
        ST_GLOBAL_IDX    R9, R8, R12, 0, 0   # 0x1a94
        C_ADDI           R3, 3   # 0x1a98
        SHLI             R9, R3, 2   # 0x1a9a
        C_ADD            R9, R7   # 0x1a9e
        C_SHLI           R3, 1   # 0x1aa0
        C_ADD            R3, R4   # 0x1aa2
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1aa4
        C_MUL_LO         R3, R15   # 0x1aa8
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x1aaa
        C_ADDI           R6, 4   # 0x1aae
        SETP_NE_NP       P0, R0, R14, R6   # 0x1ab0
        BRA_PRED         0, L1a4e   # 0x1ab4
L1ab8:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x1ab8
        BRA_PRED         0, L1aea   # 0x1abc
        ADD              R3, R6, R5, R0   # 0x1ac0
        C_MOV            R6, R2   # 0x1ac4
L1ac6:  SHLI             R9, R3, 2   # 0x1ac6
        C_ADD            R9, R7   # 0x1aca
        SHLI             R12, R3, 1   # 0x1acc
        C_ADD            R12, R4   # 0x1ad0
        SZ_GLOBAL_LD_S16 R12, R0, R12, 0, 0   # 0x1ad2
        C_MUL_LO         R12, R15   # 0x1ad6
        ST_GLOBAL_IDX    R12, R8, R9, 0, 0   # 0x1ad8
        C_ADDI           R3, 1   # 0x1adc
        ADDI             R6, R6, -1   # 0x1ade
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1ae2
        BRA_PRED         0, L1ac6   # 0x1ae6
L1aea:  C_ADD            R5, R1   # 0x1aea
        C_ADDI           R11, 1   # 0x1aec
        SETP_NE_NP       P0, R0, R11, R1   # 0x1aee
        BRA_PRED         0, L1a3e   # 0x1af2
        MOVI             R12, 10   # 0x1af6
        MOVI             R2, 0   # 0x1afa
        MOVI             R14, 0   # 0x1afe
        MOVI             R9, 0   # 0x1b02
        MOVI             R11, 0   # 0x1b06
        MOVI             R13, 0   # 0x1b0a
        MOVI             R15, 0   # 0x1b0e
L1b12:  ST_LOCAL         R14, 36   # 0x1b12
        ST_LOCAL         R2, 32   # 0x1b16
        LD_LOCAL         R3, 20   # 0x1b1a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1b1e
        BRA_PRED         0, L1b96   # 0x1b22
        MOVI             R6, 0   # 0x1b26
        C_MOV            R3, R11   # 0x1b2a
        LD_LOCAL         R2, 28   # 0x1b2c
        LD_LOCAL         R14, 32   # 0x1b30
L1b34:  C_MOV            R5, R9   # 0x1b34
        ADD              R9, R14, R6, R0   # 0x1b36
        C_SHLI           R9, 2   # 0x1b3a
        C_ADD            R9, R7   # 0x1b3c
        LD_GLOBAL_IDX    R7, R8, R9, 0, 0   # 0x1b3e
        C_ADDI           R9, 4   # 0x1b42
        LD_GLOBAL_IDX    R11, R8, R9, 0, 0   # 0x1b44
        SETP_LT_NP       P0, R0, R7, R11   # 0x1b48
        MOVI             R9, 0   # 0x1b4c
        ADDI_P           R9, 0, R9, 1   # 0x1b50
        C_ADD            R13, R7   # 0x1b54
        SETP_LT_NP       P0, R0, R2, R13   # 0x1b56
        MOV_P            R13, 0, R15, R0, R0   # 0x1b5a
        C_ADD            R13, R11   # 0x1b5e
        SETP_LT_NP       P1, R0, R2, R13   # 0x1b60
        MOVI             R12, 10   # 0x1b64
        MOV_P            R13, 1, R15, R0, R0   # 0x1b68
        MOV_P            R9, 1, R12, R0, R0   # 0x1b6c
        SETP_LT_NP       P1, R0, R3, R7   # 0x1b70
        LD_LOCAL         R7, 16   # 0x1b74
        MOVI             R3, 0   # 0x1b78
        ADDI_P           R3, 1, R3, 1   # 0x1b7c
        MOV_P            R3, 0, R12, R0, R0   # 0x1b80
        C_ADD            R3, R5   # 0x1b84
        C_ADD            R9, R3   # 0x1b86
        C_ADDI           R6, 2   # 0x1b88
        SETP_NE_NP       P0, R0, R10, R6   # 0x1b8a
        C_MOV            R3, R11   # 0x1b8e
        BRA_PRED         0, L1b34   # 0x1b90
        C_BRA            L1b9a   # 0x1b94
L1b96:  MOVI             R6, 0   # 0x1b96
L1b9a:  LD_LOCAL         R2, 24   # 0x1b9a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1b9e
        MOVI             R5, 0   # 0x1ba2
        LD_LOCAL         R14, 36   # 0x1ba6
        BRA_PRED         0, L1bde   # 0x1baa
        MUL_LO           R3, R14, R1, R0   # 0x1bae
        C_ADD            R3, R6   # 0x1bb2
        C_SHLI           R3, 2   # 0x1bb4
        C_ADD            R3, R7   # 0x1bb6
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1bb8
        C_ADD            R13, R3   # 0x1bbc
        LD_LOCAL         R2, 28   # 0x1bbe
        SETP_LT_NP       P0, R0, R2, R13   # 0x1bc2
        MOV_P            R13, 0, R5, R0, R0   # 0x1bc6
        SETP_LT_NP       P1, R0, R11, R3   # 0x1bca
        MOVI             R6, 0   # 0x1bce
        ADDI_P           R6, 1, R6, 1   # 0x1bd2
        MOV_P            R6, 0, R12, R0, R0   # 0x1bd6
        C_ADD            R9, R6   # 0x1bda
        C_MOV            R11, R3   # 0x1bdc
L1bde:  LD_LOCAL         R2, 32   # 0x1bde
        C_ADD            R2, R1   # 0x1be2
        C_ADDI           R14, 1   # 0x1be4
        SETP_NE_NP       P0, R0, R14, R1   # 0x1be6
        BRA_PRED         0, L1b12   # 0x1bea
L1bee:  ST_LOCAL         R9, 64   # 0x1bee
        LD_LOCAL         R2, 40   # 0x1bf2
        LD_LOCAL         R3, 68   # 0x1bf6
        OR               R13, R2, R3, R0   # 0x1bfa
        LD_LOCAL         R2, 44   # 0x1bfe
        MOVI             R3, 65535   # 0x1c02
        AND              R6, R2, R3, R0   # 0x1c06
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1c0a
        MOVI             R14, 0   # 0x1c0e
        ST_LOCAL         R8, 12   # 0x1c12
        BRA_PRED         0, L1dbe   # 0x1c16
        MOVI             R2, 0   # 0x1c1a
        MOVI             R5, 0   # 0x1c1e
L1c22:  LD_LOCAL         R3, 20   # 0x1c22
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1c26
        MOVI             R3, 0   # 0x1c2a
        MOVI             R7, 0   # 0x1c2e
        BRA_PRED         0, L1c66   # 0x1c32
L1c36:  ADD              R15, R2, R3, R0   # 0x1c36
        C_SHLI           R15, 1   # 0x1c3a
        C_ADD            R15, R4   # 0x1c3c
        SHLI             R9, R3, 1   # 0x1c3e
        C_ADD            R9, R6   # 0x1c42
        SZ_GLOBAL_LD_S16 R11, R13, R9, 0, 0   # 0x1c44
        SZ_GLOBAL_LD_S16 R12, R0, R15, 0, 0   # 0x1c48
        MAD_ACC          R7, R11, R12   # 0x1c4c
        C_ADDI           R9, 2   # 0x1c4e
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1c50
        C_ADDI           R15, 2   # 0x1c54
        SZ_GLOBAL_LD_S16 R15, R0, R15, 0, 0   # 0x1c56
        MAD_ACC          R7, R9, R15   # 0x1c5a
        C_ADDI           R3, 2   # 0x1c5c
        SETP_NE_NP       P0, R0, R10, R3   # 0x1c5e
        BRA_PRED         0, L1c36   # 0x1c62
L1c66:  LD_LOCAL         R14, 24   # 0x1c66
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x1c6a
        BRA_PRED         0, L1c8c   # 0x1c6e
        MUL_LO           R15, R5, R1, R0   # 0x1c72
        SHLI             R9, R3, 1   # 0x1c76
        C_ADD            R9, R6   # 0x1c7a
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1c7c
        C_ADD            R3, R15   # 0x1c80
        C_SHLI           R3, 1   # 0x1c82
        C_ADD            R3, R4   # 0x1c84
        SZ_GLOBAL_LD_S16 R3, R0, R3, 0, 0   # 0x1c86
        MAD_ACC          R7, R9, R3   # 0x1c8a
L1c8c:  SHLI             R3, R5, 2   # 0x1c8c
        LD_LOCAL         R14, 16   # 0x1c90
        C_ADD            R3, R14   # 0x1c94
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1c96
        C_ADD            R2, R1   # 0x1c9a
        C_ADDI           R5, 1   # 0x1c9c
        SETP_NE_NP       P0, R0, R5, R1   # 0x1c9e
        BRA_PRED         0, L1c22   # 0x1ca2
        MOVI             R9, 0   # 0x1ca6
        MOVI             R2, 0   # 0x1caa
        ST_LOCAL         R2, 36   # 0x1cae
        MOVI             R14, 0   # 0x1cb2
        MOVI             R12, 0   # 0x1cb6
        MOVI             R11, 0   # 0x1cba
L1cbe:  LD_LOCAL         R2, 20   # 0x1cbe
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1cc2
        BRA_PRED         0, L1d54   # 0x1cc6
        MOVI             R15, 0   # 0x1cca
        C_MOV            R3, R12   # 0x1cce
        LD_LOCAL         R2, 16   # 0x1cd0
        LD_LOCAL         R2, 28   # 0x1cd4
        C_MOV            R8, R14   # 0x1cd8
L1cda:  ST_LOCAL         R8, 32   # 0x1cda
        C_MOV            R14, R9   # 0x1cde
        ADD              R9, R14, R15, R0   # 0x1ce0
        C_SHLI           R9, 2   # 0x1ce4
        LD_LOCAL         R2, 16   # 0x1ce6
        C_ADD            R9, R2   # 0x1cea
        LD_LOCAL         R5, 12   # 0x1cec
        LD_GLOBAL_IDX    R2, R5, R9, 0, 0   # 0x1cf0
        C_ADDI           R9, 4   # 0x1cf4
        LD_GLOBAL_IDX    R12, R5, R9, 0, 0   # 0x1cf6
        SETP_LT_NP       P0, R0, R2, R12   # 0x1cfa
        MOVI             R9, 0   # 0x1cfe
        ADDI_P           R9, 0, R9, 1   # 0x1d02
        C_ADD            R11, R2   # 0x1d06
        LD_LOCAL         R8, 28   # 0x1d08
        SETP_LT_NP       P0, R0, R8, R11   # 0x1d0c
        MOVI             R7, 0   # 0x1d10
        MOV_P            R11, 0, R7, R0, R0   # 0x1d14
        C_ADD            R11, R12   # 0x1d18
        SETP_LT_NP       P1, R0, R8, R11   # 0x1d1a
        MOV_P            R11, 1, R7, R0, R0   # 0x1d1e
        MOVI             R5, 10   # 0x1d22
        MOV_P            R9, 1, R5, R0, R0   # 0x1d26
        SETP_LT_NP       P1, R0, R3, R2   # 0x1d2a
        MOVI             R2, 0   # 0x1d2e
        ADDI_P           R2, 1, R2, 1   # 0x1d32
        MOV_P            R2, 0, R5, R0, R0   # 0x1d36
        LD_LOCAL         R3, 32   # 0x1d3a
        C_ADD            R2, R3   # 0x1d3e
        ADD              R8, R9, R2, R0   # 0x1d40
        C_MOV            R9, R14   # 0x1d44
        C_ADDI           R15, 2   # 0x1d46
        SETP_NE_NP       P0, R0, R10, R15   # 0x1d48
        C_MOV            R3, R12   # 0x1d4c
        BRA_PRED         0, L1cda   # 0x1d4e
        C_BRA            L1d5a   # 0x1d52
L1d54:  MOVI             R15, 0   # 0x1d54
        C_MOV            R8, R14   # 0x1d58
L1d5a:  LD_LOCAL         R2, 24   # 0x1d5a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1d5e
        MOVI             R5, 0   # 0x1d62
        MOVI             R7, 10   # 0x1d66
        C_MOV            R14, R8   # 0x1d6a
        LD_LOCAL         R8, 12   # 0x1d6c
        BRA_PRED         0, L1daa   # 0x1d70
        LD_LOCAL         R2, 36   # 0x1d74
        C_MUL_LO         R2, R1   # 0x1d78
        C_ADD            R2, R15   # 0x1d7a
        C_SHLI           R2, 2   # 0x1d7c
        LD_LOCAL         R3, 16   # 0x1d7e
        C_ADD            R2, R3   # 0x1d82
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x1d84
        C_ADD            R11, R2   # 0x1d88
        LD_LOCAL         R3, 28   # 0x1d8a
        SETP_LT_NP       P0, R0, R3, R11   # 0x1d8e
        MOV_P            R11, 0, R5, R0, R0   # 0x1d92
        SETP_LT_NP       P1, R0, R12, R2   # 0x1d96
        MOVI             R3, 0   # 0x1d9a
        ADDI_P           R3, 1, R3, 1   # 0x1d9e
        MOV_P            R3, 0, R7, R0, R0   # 0x1da2
        C_ADD            R14, R3   # 0x1da6
        C_MOV            R12, R2   # 0x1da8
L1daa:  C_ADD            R9, R1   # 0x1daa
        LD_LOCAL         R2, 36   # 0x1dac
        C_ADDI           R2, 1   # 0x1db0
        ST_LOCAL         R2, 36   # 0x1db2
        SETP_NE_NP       P0, R0, R2, R1   # 0x1db6
        BRA_PRED         0, L1cbe   # 0x1dba
L1dbe:  ST_LOCAL         R14, 32   # 0x1dbe
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1dc2
        SHLI             R2, R1, 1   # 0x1dc6
        MOVI             R14, 0   # 0x1dca
        BRA_PRED         0, L1fb8   # 0x1dce
        MOVI             R5, 0   # 0x1dd2
        MOVI             R7, 0   # 0x1dd6
L1dda:  ST_LOCAL         R7, 36   # 0x1dda
        MUL_LO           R15, R7, R1, R0   # 0x1dde
        MOVI             R12, 0   # 0x1de2
L1de6:  LD_LOCAL         R3, 20   # 0x1de6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1dea
        BRA_PRED         0, L1e38   # 0x1dee
        MOVI             R9, 0   # 0x1df2
        C_MOV            R3, R12   # 0x1df6
        MOVI             R7, 0   # 0x1df8
L1dfc:  ADD              R11, R5, R9, R0   # 0x1dfc
        C_SHLI           R11, 1   # 0x1e00
        C_ADD            R11, R4   # 0x1e02
        SHLI             R8, R3, 1   # 0x1e04
        C_ADD            R8, R6   # 0x1e08
        SZ_GLOBAL_LD_S16 R8, R13, R8, 0, 0   # 0x1e0a
        SZ_GLOBAL_LD_S16 R14, R0, R11, 0, 0   # 0x1e0e
        MAD_ACC          R7, R8, R14   # 0x1e12
        ADD              R14, R1, R3, R0   # 0x1e14
        C_SHLI           R14, 1   # 0x1e18
        C_ADD            R14, R6   # 0x1e1a
        SZ_GLOBAL_LD_S16 R14, R13, R14, 0, 0   # 0x1e1c
        ADDI             R8, R11, 2   # 0x1e20
        SZ_GLOBAL_LD_S16 R8, R0, R8, 0, 0   # 0x1e24
        MAD_ACC          R7, R14, R8   # 0x1e28
        C_ADD            R3, R2   # 0x1e2a
        C_ADDI           R9, 2   # 0x1e2c
        SETP_NE_NP       P0, R0, R10, R9   # 0x1e2e
        BRA_PRED         0, L1dfc   # 0x1e32
        C_BRA            L1e40   # 0x1e36
L1e38:  MOVI             R9, 0   # 0x1e38
        MOVI             R7, 0   # 0x1e3c
L1e40:  LD_LOCAL         R3, 24   # 0x1e40
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e44
        BRA_PRED         0, L1e66   # 0x1e48
        MADLO            R3, R9, R1, R12   # 0x1e4c
        C_SHLI           R3, 1   # 0x1e50
        C_ADD            R3, R6   # 0x1e52
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1e54
        ADD              R14, R9, R15, R0   # 0x1e58
        C_SHLI           R14, 1   # 0x1e5c
        C_ADD            R14, R4   # 0x1e5e
        SZ_GLOBAL_LD_S16 R14, R0, R14, 0, 0   # 0x1e60
        MAD_ACC          R7, R3, R14   # 0x1e64
L1e66:  ADD              R3, R12, R15, R0   # 0x1e66
        C_SHLI           R3, 2   # 0x1e6a
        LD_LOCAL         R14, 16   # 0x1e6c
        C_ADD            R3, R14   # 0x1e70
        LD_LOCAL         R8, 12   # 0x1e72
        ST_GLOBAL_IDX    R7, R8, R3, 0, 0   # 0x1e76
        C_ADDI           R12, 1   # 0x1e7a
        SETP_NE_NP       P0, R0, R12, R1   # 0x1e7c
        BRA_PRED         0, L1de6   # 0x1e80
        C_ADD            R5, R1   # 0x1e84
        LD_LOCAL         R7, 36   # 0x1e86
        C_ADDI           R7, 1   # 0x1e8a
        SETP_NE_NP       P0, R0, R7, R1   # 0x1e8c
        BRA_PRED         0, L1dda   # 0x1e90
        MOVI             R9, 0   # 0x1e94
        MOVI             R3, 0   # 0x1e98
        ST_LOCAL         R3, 44   # 0x1e9c
        MOVI             R14, 0   # 0x1ea0
        MOVI             R12, 0   # 0x1ea4
        MOVI             R5, 0   # 0x1ea8
        LD_LOCAL         R7, 16   # 0x1eac
L1eb0:  ST_LOCAL         R9, 40   # 0x1eb0
        LD_LOCAL         R3, 20   # 0x1eb4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1eb8
        BRA_PRED         0, L1f52   # 0x1ebc
        MOVI             R9, 0   # 0x1ec0
        C_MOV            R3, R12   # 0x1ec4
        LD_LOCAL         R15, 28   # 0x1ec6
        LD_LOCAL         R15, 40   # 0x1eca
L1ece:  ST_LOCAL         R14, 36   # 0x1ece
        LD_LOCAL         R14, 40   # 0x1ed2
        C_ADD            R14, R9   # 0x1ed6
        C_SHLI           R14, 2   # 0x1ed8
        C_ADD            R14, R7   # 0x1eda
        LD_LOCAL         R7, 12   # 0x1edc
        LD_GLOBAL_IDX    R8, R7, R14, 0, 0   # 0x1ee0
        C_ADDI           R14, 4   # 0x1ee4
        LD_LOCAL         R7, 12   # 0x1ee6
        LD_GLOBAL_IDX    R12, R7, R14, 0, 0   # 0x1eea
        LD_LOCAL         R15, 16   # 0x1eee
        SETP_LT_NP       P0, R0, R8, R12   # 0x1ef2
        MOVI             R14, 0   # 0x1ef6
        ADDI_P           R14, 0, R14, 1   # 0x1efa
        C_ADD            R5, R8   # 0x1efe
        LD_LOCAL         R7, 28   # 0x1f00
        SETP_LT_NP       P0, R0, R7, R5   # 0x1f04
        MOVI             R11, 0   # 0x1f08
        MOV_P            R5, 0, R11, R0, R0   # 0x1f0c
        C_ADD            R5, R12   # 0x1f10
        SETP_LT_NP       P1, R0, R7, R5   # 0x1f12
        C_MOV            R7, R15   # 0x1f16
        MOVI             R15, 0   # 0x1f18
        MOV_P            R5, 1, R15, R0, R0   # 0x1f1c
        MOVI             R15, 10   # 0x1f20
        MOV_P            R14, 1, R15, R0, R0   # 0x1f24
        SETP_LT_NP       P1, R0, R3, R8   # 0x1f28
        LD_LOCAL         R8, 12   # 0x1f2c
        MOVI             R3, 0   # 0x1f30
        ADDI_P           R3, 1, R3, 1   # 0x1f34
        MOV_P            R3, 0, R15, R0, R0   # 0x1f38
        LD_LOCAL         R15, 36   # 0x1f3c
        C_ADD            R3, R15   # 0x1f40
        C_ADD            R14, R3   # 0x1f42
        C_ADDI           R9, 2   # 0x1f44
        SETP_NE_NP       P0, R0, R10, R9   # 0x1f46
        C_MOV            R3, R12   # 0x1f4a
        BRA_PRED         0, L1ece   # 0x1f4c
        C_BRA            L1f56   # 0x1f50
L1f52:  MOVI             R9, 0   # 0x1f52
L1f56:  LD_LOCAL         R3, 24   # 0x1f56
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f5a
        MOVI             R11, 0   # 0x1f5e
        MOVI             R15, 10   # 0x1f62
        BRA_PRED         0, L1fa0   # 0x1f66
        LD_LOCAL         R3, 44   # 0x1f6a
        C_MUL_LO         R3, R1   # 0x1f6e
        C_ADD            R3, R9   # 0x1f70
        C_SHLI           R3, 2   # 0x1f72
        C_ADD            R3, R7   # 0x1f74
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x1f76
        C_ADD            R5, R3   # 0x1f7a
        C_MOV            R9, R14   # 0x1f7c
        LD_LOCAL         R14, 28   # 0x1f7e
        SETP_LT_NP       P0, R0, R14, R5   # 0x1f82
        MOV_P            R5, 0, R11, R0, R0   # 0x1f86
        SETP_LT_NP       P1, R0, R12, R3   # 0x1f8a
        MOVI             R14, 0   # 0x1f8e
        ADDI_P           R14, 1, R14, 1   # 0x1f92
        MOV_P            R14, 0, R15, R0, R0   # 0x1f96
        C_ADD            R9, R14   # 0x1f9a
        C_MOV            R14, R9   # 0x1f9c
        C_MOV            R12, R3   # 0x1f9e
L1fa0:  LD_LOCAL         R9, 40   # 0x1fa0
        C_ADD            R9, R1   # 0x1fa4
        LD_LOCAL         R3, 44   # 0x1fa6
        C_ADDI           R3, 1   # 0x1faa
        ST_LOCAL         R3, 44   # 0x1fac
        SETP_NE_NP       P0, R0, R3, R1   # 0x1fb0
        BRA_PRED         0, L1eb0   # 0x1fb4
L1fb8:  ST_LOCAL         R14, 36   # 0x1fb8
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1fbc
        MOVI             R14, 0   # 0x1fc0
        BRA_PRED         0, L21b4   # 0x1fc4
        MOVI             R5, 0   # 0x1fc8
        MOVI             R7, 0   # 0x1fcc
L1fd0:  ST_LOCAL         R7, 40   # 0x1fd0
        MUL_LO           R11, R7, R1, R0   # 0x1fd4
        MOVI             R3, 0   # 0x1fd8
L1fdc:  LD_LOCAL         R7, 20   # 0x1fdc
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1fe0
        BRA_PRED         0, L204c   # 0x1fe4
        MOVI             R9, 0   # 0x1fe8
        C_MOV            R12, R3   # 0x1fec
        MOVI             R15, 0   # 0x1fee
L1ff2:  ADD              R14, R5, R9, R0   # 0x1ff2
        C_SHLI           R14, 1   # 0x1ff6
        C_ADD            R14, R4   # 0x1ff8
        SHLI             R8, R12, 1   # 0x1ffa
        C_ADD            R8, R6   # 0x1ffe
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x2000
        SZ_GLOBAL_LD_U16 R7, R0, R14, 0, 0   # 0x2004
        C_MUL_LO         R7, R8   # 0x2008
        SHRI             R8, R7, 5   # 0x200a
        ANDI             R8, R8, 127   # 0x200e
        C_SHRI           R7, 2   # 0x2012
        C_ANDI           R7, 15   # 0x2014
        MADLO            R7, R7, R8, R15   # 0x2016
        ADD              R15, R1, R12, R0   # 0x201a
        C_SHLI           R15, 1   # 0x201e
        C_ADD            R15, R6   # 0x2020
        SZ_GLOBAL_LD_U16 R15, R13, R15, 0, 0   # 0x2022
        C_ADDI           R14, 2   # 0x2026
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x2028
        C_MUL_LO         R14, R15   # 0x202c
        SHRI             R15, R14, 5   # 0x202e
        ANDI             R15, R15, 127   # 0x2032
        C_SHRI           R14, 2   # 0x2036
        C_ANDI           R14, 15   # 0x2038
        MADLO            R15, R14, R15, R7   # 0x203a
        C_ADD            R12, R2   # 0x203e
        C_ADDI           R9, 2   # 0x2040
        SETP_NE_NP       P0, R0, R10, R9   # 0x2042
        BRA_PRED         0, L1ff2   # 0x2046
        C_BRA            L2054   # 0x204a
L204c:  MOVI             R9, 0   # 0x204c
        MOVI             R15, 0   # 0x2050
L2054:  LD_LOCAL         R7, 24   # 0x2054
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2058
        BRA_PRED         0, L2088   # 0x205c
        MADLO            R7, R9, R1, R3   # 0x2060
        C_SHLI           R7, 1   # 0x2064
        C_ADD            R7, R6   # 0x2066
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x2068
        ADD              R14, R9, R11, R0   # 0x206c
        C_SHLI           R14, 1   # 0x2070
        C_ADD            R14, R4   # 0x2072
        SZ_GLOBAL_LD_U16 R14, R0, R14, 0, 0   # 0x2074
        C_MUL_LO         R7, R14   # 0x2078
        SHRI             R14, R7, 5   # 0x207a
        ANDI             R14, R14, 127   # 0x207e
        C_SHRI           R7, 2   # 0x2082
        C_ANDI           R7, 15   # 0x2084
        MAD_ACC          R15, R7, R14   # 0x2086
L2088:  ADD              R7, R3, R11, R0   # 0x2088
        C_SHLI           R7, 2   # 0x208c
        LD_LOCAL         R14, 16   # 0x208e
        C_ADD            R7, R14   # 0x2092
        LD_LOCAL         R8, 12   # 0x2094
        ST_GLOBAL_IDX    R15, R8, R7, 0, 0   # 0x2098
        C_ADDI           R3, 1   # 0x209c
        SETP_NE_NP       P0, R0, R3, R1   # 0x209e
        BRA_PRED         0, L1fdc   # 0x20a2
        C_ADD            R5, R1   # 0x20a6
        LD_LOCAL         R7, 40   # 0x20a8
        C_ADDI           R7, 1   # 0x20ac
        SETP_NE_NP       P0, R0, R7, R1   # 0x20ae
        BRA_PRED         0, L1fd0   # 0x20b2
        MOVI             R11, 0   # 0x20b6
        MOVI             R6, 0   # 0x20ba
        MOVI             R15, 0   # 0x20be
        MOVI             R14, 0   # 0x20c2
        MOVI             R13, 0   # 0x20c6
        MOVI             R12, 0   # 0x20ca
L20ce:  ST_LOCAL         R15, 40   # 0x20ce
        LD_LOCAL         R3, 20   # 0x20d2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x20d6
        BRA_PRED         0, L215c   # 0x20da
        MOVI             R9, 0   # 0x20de
        C_MOV            R3, R13   # 0x20e2
        LD_LOCAL         R2, 16   # 0x20e4
        LD_LOCAL         R2, 28   # 0x20e8
L20ec:  ADD              R7, R6, R9, R0   # 0x20ec
        C_SHLI           R7, 2   # 0x20f0
        LD_LOCAL         R5, 16   # 0x20f2
        C_ADD            R7, R5   # 0x20f6
        C_MOV            R5, R14   # 0x20f8
        LD_GLOBAL_IDX    R14, R8, R7, 0, 0   # 0x20fa
        C_ADDI           R7, 4   # 0x20fe
        LD_GLOBAL_IDX    R13, R8, R7, 0, 0   # 0x2100
        SETP_LT_NP       P0, R0, R14, R13   # 0x2104
        MOVI             R7, 0   # 0x2108
        ADDI_P           R7, 0, R7, 1   # 0x210c
        ADD              R8, R14, R12, R0   # 0x2110
        SETP_LT_NP       P0, R0, R2, R8   # 0x2114
        MOVI             R11, 0   # 0x2118
        MOV_P            R8, 0, R11, R0, R0   # 0x211c
        ADD              R12, R13, R8, R0   # 0x2120
        SETP_LT_NP       P1, R0, R2, R12   # 0x2124
        LD_LOCAL         R8, 12   # 0x2128
        MOV_P            R12, 1, R11, R0, R0   # 0x212c
        MOVI             R15, 10   # 0x2130
        MOV_P            R7, 1, R15, R0, R0   # 0x2134
        SETP_LT_NP       P1, R0, R3, R14   # 0x2138
        MOVI             R3, 0   # 0x213c
        ADDI_P           R3, 1, R3, 1   # 0x2140
        MOV_P            R3, 0, R15, R0, R0   # 0x2144
        C_ADD            R3, R5   # 0x2148
        ADD              R14, R7, R3, R0   # 0x214a
        C_ADDI           R9, 2   # 0x214e
        SETP_NE_NP       P0, R0, R10, R9   # 0x2150
        C_MOV            R3, R13   # 0x2154
        BRA_PRED         0, L20ec   # 0x2156
        C_BRA            L2164   # 0x215a
L215c:  MOVI             R9, 0   # 0x215c
        LD_LOCAL         R2, 28   # 0x2160
L2164:  LD_LOCAL         R3, 24   # 0x2164
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2168
        MOVI             R5, 10   # 0x216c
        LD_LOCAL         R15, 40   # 0x2170
        BRA_PRED         0, L21a8   # 0x2174
        MUL_LO           R3, R15, R1, R0   # 0x2178
        C_ADD            R3, R9   # 0x217c
        C_SHLI           R3, 2   # 0x217e
        LD_LOCAL         R7, 16   # 0x2180
        C_ADD            R3, R7   # 0x2184
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x2186
        C_ADD            R12, R3   # 0x218a
        SETP_LT_NP       P0, R0, R2, R12   # 0x218c
        MOV_P            R12, 0, R11, R0, R0   # 0x2190
        SETP_LT_NP       P1, R0, R13, R3   # 0x2194
        MOVI             R7, 0   # 0x2198
        ADDI_P           R7, 1, R7, 1   # 0x219c
        MOV_P            R7, 0, R5, R0, R0   # 0x21a0
        C_ADD            R14, R7   # 0x21a4
        C_MOV            R13, R3   # 0x21a6
L21a8:  C_ADD            R6, R1   # 0x21a8
        C_ADDI           R15, 1   # 0x21aa
        SETP_NE_NP       P0, R0, R15, R1   # 0x21ac
        BRA_PRED         0, L20ce   # 0x21b0
L21b4:  C_MOV            R10, R14   # 0x21b4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x21b6
        LD_LOCAL         R8, 48   # 0x21ba
        LD_LOCAL         R9, 52   # 0x21be
        BRA_PRED         0, L225c   # 0x21c2
        MOVI             R2, 0   # 0x21c6
        ANDI             R3, R1, 3   # 0x21ca
        MOVI             R5, 0   # 0x21ce
L21d2:  LD_LOCAL         R6, 20   # 0x21d2
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x21d6
        MOVI             R6, 0   # 0x21da
        BRA_PRED         0, L2226   # 0x21de
L21e2:  ADD              R7, R2, R6, R0   # 0x21e2
        C_SHLI           R7, 1   # 0x21e6
        C_ADD            R7, R4   # 0x21e8
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x21ea
        C_SUB            R14, R8   # 0x21ee
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x21f0
        ADDI             R14, R7, 2   # 0x21f4
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x21f8
        C_SUB            R15, R8   # 0x21fc
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x21fe
        ADDI             R14, R7, 4   # 0x2202
        SZ_GLOBAL_LD_U16 R15, R0, R14, 0, 0   # 0x2206
        C_SUB            R15, R8   # 0x220a
        SZ_GLOBAL_ST_16  R15, R0, R14, 0, 0   # 0x220c
        C_ADDI           R7, 6   # 0x2210
        SZ_GLOBAL_LD_U16 R14, R0, R7, 0, 0   # 0x2212
        C_SUB            R14, R8   # 0x2216
        SZ_GLOBAL_ST_16  R14, R0, R7, 0, 0   # 0x2218
        C_ADDI           R6, 4   # 0x221c
        SETP_NE_NP       P0, R0, R9, R6   # 0x221e
        BRA_PRED         0, L21e2   # 0x2222
L2226:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x2226
        BRA_PRED         0, L2250   # 0x222a
        C_ADD            R6, R2   # 0x222e
        C_MOV            R14, R3   # 0x2230
L2232:  SHLI             R7, R6, 1   # 0x2232
        C_ADD            R7, R4   # 0x2236
        SZ_GLOBAL_LD_U16 R15, R0, R7, 0, 0   # 0x2238
        C_SUB            R15, R8   # 0x223c
        SZ_GLOBAL_ST_16  R15, R0, R7, 0, 0   # 0x223e
        C_ADDI           R6, 1   # 0x2242
        ADDI             R14, R14, -1   # 0x2244
        SETP_NE_NPI      P0, R0, R14, 0   # 0x2248
        BRA_PRED         0, L2232   # 0x224c
L2250:  C_ADD            R2, R1   # 0x2250
        C_ADDI           R5, 1   # 0x2252
        SETP_NE_NP       P0, R0, R5, R1   # 0x2254
        BRA_PRED         0, L21d2   # 0x2258
L225c:  LD_LOCAL         R0, 64   # 0x225c
        SHLI             R0, R0, 16   # 0x2260
        SRAI             R1, R0, 16   # 0x2264
        MOVI             R2, 0   # 0x2268
        CALL             R14, 129650   # 0x226c
        C_MOV            R2, R1   # 0x2270
        LD_LOCAL         R0, 32   # 0x2272
        SHLI             R0, R0, 16   # 0x2276
        SRAI             R1, R0, 16   # 0x227a
        CALL             R14, 129641   # 0x227e
        C_MOV            R2, R1   # 0x2282
        LD_LOCAL         R0, 36   # 0x2284
        SHLI             R0, R0, 16   # 0x2288
        SRAI             R1, R0, 16   # 0x228c
        CALL             R14, 129632   # 0x2290
        C_MOV            R2, R1   # 0x2294
        SHLI             R0, R10, 16   # 0x2296
        SRAI             R1, R0, 16   # 0x229a
        CALL             R14, 129625   # 0x229e
        MOVI             R0, 65535   # 0x22a2
        LD_LOCAL         R2, 60   # 0x22a6
        C_AND            R2, R0   # 0x22aa
        SHLI             R0, R1, 16   # 0x22ac
        SRAI             R1, R0, 16   # 0x22b0
        CALL             R14, 129614   # 0x22b4
        LD_LOCAL         R14, 56   # 0x22b8
        LD_LOCAL         R13, 92   # 0x22bc
        LD_LOCAL         R12, 88   # 0x22c0
        LD_LOCAL         R11, 84   # 0x22c4
        LD_LOCAL         R10, 80   # 0x22c8
        LD_LOCAL         R9, 76   # 0x22cc
        LD_LOCAL         R8, 72   # 0x22d0
        C_RET            224   # 0x22d4
        XOR              R0, R2, R1, R0   # 0x22d6
        C_ANDI           R0, 1   # 0x22da
        SETP_NE_NPI      P0, R0, R0, 0   # 0x22dc
        C_SHRI           R2, 1   # 0x22e0
        MOVI48           R3, 4294942721   # 0x22e2
        XOR              R0, R2, R3, R0   # 0x22e8
        MOV_P            R2, 0, R0, R0, R0   # 0x22ec
        SHRI             R0, R1, 1   # 0x22f0
        C_XOR            R0, R2   # 0x22f4
        C_ANDI           R0, 1   # 0x22f6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x22f8
        C_SHRI           R2, 1   # 0x22fc
        MOVI             R0, 32767   # 0x22fe
        C_AND            R2, R0   # 0x2302
        XOR              R4, R2, R3, R0   # 0x2304
        MOV_P            R2, 0, R4, R0, R0   # 0x2308
        SHRI             R4, R1, 2   # 0x230c
        C_XOR            R4, R2   # 0x2310
        C_ANDI           R4, 1   # 0x2312
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2314
        C_SHRI           R2, 1   # 0x2318
        C_AND            R2, R0   # 0x231a
        XOR              R4, R2, R3, R0   # 0x231c
        MOV_P            R2, 0, R4, R0, R0   # 0x2320
        SHRI             R4, R1, 3   # 0x2324
        C_XOR            R4, R2   # 0x2328
        C_ANDI           R4, 1   # 0x232a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x232c
        C_SHRI           R2, 1   # 0x2330
        C_AND            R2, R0   # 0x2332
        XOR              R4, R2, R3, R0   # 0x2334
        MOV_P            R2, 0, R4, R0, R0   # 0x2338
        SHRI             R4, R1, 4   # 0x233c
        C_XOR            R4, R2   # 0x2340
        C_ANDI           R4, 1   # 0x2342
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2344
        C_SHRI           R2, 1   # 0x2348
        C_AND            R2, R0   # 0x234a
        XOR              R4, R2, R3, R0   # 0x234c
        MOV_P            R2, 0, R4, R0, R0   # 0x2350
        SHRI             R4, R1, 5   # 0x2354
        C_XOR            R4, R2   # 0x2358
        C_ANDI           R4, 1   # 0x235a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x235c
        C_SHRI           R2, 1   # 0x2360
        C_AND            R2, R0   # 0x2362
        XOR              R4, R2, R3, R0   # 0x2364
        MOV_P            R2, 0, R4, R0, R0   # 0x2368
        SHRI             R4, R1, 6   # 0x236c
        C_XOR            R4, R2   # 0x2370
        C_ANDI           R4, 1   # 0x2372
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2374
        C_SHRI           R2, 1   # 0x2378
        C_AND            R2, R0   # 0x237a
        XOR              R4, R2, R3, R0   # 0x237c
        MOV_P            R2, 0, R4, R0, R0   # 0x2380
        ANDI             R4, R1, 128   # 0x2384
        C_SHRI           R4, 7   # 0x2388
        ANDI             R5, R2, 1   # 0x238a
        SETP_EQ_NP       P0, R0, R4, R5   # 0x238e
        C_SHRI           R2, 1   # 0x2392
        C_AND            R2, R0   # 0x2394
        XOR              R4, R2, R3, R0   # 0x2396
        MOV_P            R4, 0, R2, R0, R0   # 0x239a
        SHRI             R2, R1, 8   # 0x239e
        C_XOR            R2, R4   # 0x23a2
        C_ANDI           R2, 1   # 0x23a4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x23a6
        C_SHRI           R4, 1   # 0x23aa
        AND              R2, R4, R0, R0   # 0x23ac
        XOR              R4, R2, R3, R0   # 0x23b0
        MOV_P            R2, 0, R4, R0, R0   # 0x23b4
        SHRI             R4, R1, 9   # 0x23b8
        C_XOR            R4, R2   # 0x23bc
        C_ANDI           R4, 1   # 0x23be
        SETP_NE_NPI      P0, R0, R4, 0   # 0x23c0
        C_SHRI           R2, 1   # 0x23c4
        C_AND            R2, R0   # 0x23c6
        XOR              R4, R2, R3, R0   # 0x23c8
        MOV_P            R2, 0, R4, R0, R0   # 0x23cc
        SHRI             R4, R1, 10   # 0x23d0
        C_XOR            R4, R2   # 0x23d4
        C_ANDI           R4, 1   # 0x23d6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x23d8
        C_SHRI           R2, 1   # 0x23dc
        C_AND            R2, R0   # 0x23de
        XOR              R4, R2, R3, R0   # 0x23e0
        MOV_P            R2, 0, R4, R0, R0   # 0x23e4
        SHRI             R4, R1, 11   # 0x23e8
        C_XOR            R4, R2   # 0x23ec
        C_ANDI           R4, 1   # 0x23ee
        SETP_NE_NPI      P0, R0, R4, 0   # 0x23f0
        C_SHRI           R2, 1   # 0x23f4
        C_AND            R2, R0   # 0x23f6
        XOR              R4, R2, R3, R0   # 0x23f8
        MOV_P            R2, 0, R4, R0, R0   # 0x23fc
        SHRI             R4, R1, 12   # 0x2400
        C_XOR            R4, R2   # 0x2404
        C_ANDI           R4, 1   # 0x2406
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2408
        C_SHRI           R2, 1   # 0x240c
        C_AND            R2, R0   # 0x240e
        XOR              R4, R2, R3, R0   # 0x2410
        MOV_P            R2, 0, R4, R0, R0   # 0x2414
        SHRI             R4, R1, 13   # 0x2418
        C_XOR            R4, R2   # 0x241c
        C_ANDI           R4, 1   # 0x241e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2420
        C_SHRI           R2, 1   # 0x2424
        C_AND            R2, R0   # 0x2426
        XOR              R4, R2, R3, R0   # 0x2428
        MOV_P            R2, 0, R4, R0, R0   # 0x242c
        SHRI             R4, R1, 14   # 0x2430
        C_XOR            R4, R2   # 0x2434
        C_SHRI           R2, 1   # 0x2436
        C_AND            R2, R0   # 0x2438
        C_XOR            R3, R2   # 0x243a
        C_ANDI           R4, 1   # 0x243c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x243e
        MOV_P            R2, 0, R3, R0, R0   # 0x2442
        C_SHRI           R1, 15   # 0x2446
        ANDI             R3, R2, 1   # 0x2448
        SETP_EQ_NP       P0, R0, R1, R3   # 0x244c
        C_SHRI           R2, 1   # 0x2450
        C_AND            R0, R2   # 0x2452
        MOVI             R1, 40961   # 0x2454
        C_XOR            R1, R0   # 0x2458
        MOV_P            R1, 0, R0, R0, R0   # 0x245a
        C_RET            224   # 0x245e
        MOVI             R15, 2   # 0x2460
        LD_GLOBAL        R15, R15, 24   # 0x2464
        SRD              R0, 3   # 0x2468
        C_ADD            R15, R0   # 0x246a
        ST_LOCAL         R8, 176   # 0x246c
        ST_LOCAL         R9, 180   # 0x2470
        ST_LOCAL         R10, 184   # 0x2474
        ST_LOCAL         R11, 188   # 0x2478
        ST_LOCAL         R12, 192   # 0x247c
        ST_LOCAL         R13, 196   # 0x2480
        ST_LOCAL         R14, 168   # 0x2484
        C_MOV            R14, R3   # 0x2488
        ST_LOCAL         R2, 116   # 0x248a
        ST_LOCAL         R1, 120   # 0x248e
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x2492
        SHLI             R0, R0, 16   # 0x2496
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x249a
        SHRI             R3, R4, 16   # 0x249e
        OR               R12, R0, R3, R0   # 0x24a2
        MOVI             R0, 65535   # 0x24a6
        AND              R6, R4, R0, R0   # 0x24aa
        SZ_GLOBAL_LD_S16 R1, R1, R2, 0, 4   # 0x24ae
        SETP_LT_NPI      P0, R0, R1, 1   # 0x24b2
        BRA_PRED         0, L2774   # 0x24b6
        MOVI             R4, 0   # 0x24ba
        ADDI             R2, R1, 255   # 0x24be
        ST_LOCAL         R2, 104   # 0x24c2
        MOVI             R5, 0   # 0x24c6
        MOVI             R7, 0   # 0x24ca
        MOVI             R2, 0   # 0x24ce
        ST_LOCAL         R2, 96   # 0x24d2
        ST_LOCAL         R14, 100   # 0x24d6
        C_MOV            R3, R14   # 0x24da
L24dc:  SHLI             R2, R12, 16   # 0x24dc
        AND              R9, R2, R6, R0   # 0x24e0
        ADD              R10, R2, R6, R0   # 0x24e4
        C_OR             R2, R6   # 0x24e8
        C_ANDN           R2, R10   # 0x24ea
        C_OR             R2, R9   # 0x24ec
        SHRI             R2, R2, 31   # 0x24ee
        SHRI             R9, R12, 16   # 0x24f2
        C_ADD            R2, R9   # 0x24f6
        OR               R11, R10, R2, R0   # 0x24f8
        SHLI             R2, R3, 16   # 0x24fc
        SRAI             R2, R2, 16   # 0x2500
        MOVI48           R14, 4294967295   # 0x2504
        SETP_LT_NP       P0, R0, R14, R2   # 0x250a
        BRA_PRED         4, L256e   # 0x250e
        MOVI             R9, 0   # 0x2512
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2516
        BRA_PRED         0, L25de   # 0x251a
        C_MOV            R14, R12   # 0x251e
        C_MOV            R8, R6   # 0x2520
        C_MOV            R10, R6   # 0x2522
L2524:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2524
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x2528
        SHLI             R13, R13, 16   # 0x252c
        SHRI             R6, R2, 16   # 0x2530
        C_OR             R6, R13   # 0x2534
        C_MOV            R13, R3   # 0x2536
        C_AND            R2, R0   # 0x2538
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 2   # 0x253a
        AND              R6, R13, R0, R0   # 0x253e
        SETP_EQ_NP       P0, R0, R2, R6   # 0x2542
        BRA_PRED         0, L25ce   # 0x2546
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x254a
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x254e
        SHRI             R10, R6, 16   # 0x2552
        SHLI             R12, R2, 16   # 0x2556
        C_OR             R12, R10   # 0x255a
        C_AND            R2, R0   # 0x255c
        C_OR             R2, R6   # 0x255e
        AND              R10, R6, R0, R0   # 0x2560
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2564
        BRA_PRED         4, L2524   # 0x2568
        C_BRA            L25c8   # 0x256c
L256e:  MOVI             R9, 0   # 0x256e
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2572
        C_MOV            R14, R12   # 0x2576
        C_MOV            R8, R6   # 0x2578
        C_MOV            R10, R6   # 0x257a
        BRA_PRED         0, L25c8   # 0x257c
L2580:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2580
        LD_GLOBAL_IDX    R6, R12, R10, 0, 12   # 0x2584
        SHLI             R6, R6, 16   # 0x2588
        SHRI             R13, R2, 16   # 0x258c
        C_OR             R6, R13   # 0x2590
        C_AND            R2, R0   # 0x2592
        SZ_GLOBAL_LD_U16 R2, R6, R2, 0, 0   # 0x2594
        C_XOR            R2, R4   # 0x2598
        ANDI             R2, R2, 255   # 0x259a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x259e
        BRA_PRED         0, L25ce   # 0x25a2
        LD_GLOBAL_IDX    R2, R12, R10, 0, 4   # 0x25a6
        LD_GLOBAL_IDX    R6, R12, R10, 0, 0   # 0x25aa
        SHRI             R10, R6, 16   # 0x25ae
        SHLI             R12, R2, 16   # 0x25b2
        C_OR             R12, R10   # 0x25b6
        C_AND            R2, R0   # 0x25b8
        C_OR             R2, R6   # 0x25ba
        AND              R10, R6, R0, R0   # 0x25bc
        SETP_NE_NPI      P0, R0, R2, 0   # 0x25c0
        BRA_PRED         0, L2580   # 0x25c4
L25c8:  MOVI             R10, 0   # 0x25c8
        C_BRA            L25d0   # 0x25cc
L25ce:  C_MOV            R9, R12   # 0x25ce
L25d0:  C_MOV            R12, R14   # 0x25d0
        C_MOV            R6, R8   # 0x25d2
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x25d4
        BRA_PRED         0, L2642   # 0x25d8
        C_BRA            L25ea   # 0x25dc
L25de:  MOVI             R10, 0   # 0x25de
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x25e2
        BRA_PRED         0, L2642   # 0x25e6
L25ea:  MOVI             R14, 0   # 0x25ea
        MOVI             R2, 0   # 0x25ee
L25f2:  C_MOV            R13, R6   # 0x25f2
        C_MOV            R11, R12   # 0x25f4
        SHLI             R6, R14, 16   # 0x25f6
        AND              R12, R6, R2, R0   # 0x25fa
        ADD              R8, R6, R2, R0   # 0x25fe
        C_OR             R2, R6   # 0x2602
        C_ANDN           R2, R8   # 0x2604
        C_OR             R2, R12   # 0x2606
        SHRI             R2, R2, 31   # 0x2608
        SHRI             R6, R14, 16   # 0x260c
        C_ADD            R2, R6   # 0x2610
        LD_GLOBAL_IDX    R6, R11, R13, 0, 0   # 0x2612
        ST_GLOBAL_IDX    R8, R11, R13, 0, 0   # 0x2616
        LD_GLOBAL_IDX    R14, R11, R13, 0, 4   # 0x261a
        ST_GLOBAL_IDX    R2, R11, R13, 0, 4   # 0x261e
        SHRI             R2, R6, 16   # 0x2622
        SHLI             R12, R14, 16   # 0x2626
        C_OR             R12, R2   # 0x262a
        AND              R2, R14, R0, R0   # 0x262c
        C_OR             R2, R6   # 0x2630
        C_AND            R6, R0   # 0x2632
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2634
        C_MOV            R14, R11   # 0x2638
        C_MOV            R2, R13   # 0x263a
        BRA_PRED         0, L25f2   # 0x263c
        C_BRA            L264a   # 0x2640
L2642:  MOVI             R11, 0   # 0x2642
        MOVI             R13, 0   # 0x2646
L264a:  C_MOV            R8, R13   # 0x264a
        C_MOV            R14, R11   # 0x264c
        SHLI             R2, R9, 16   # 0x264e
        AND              R6, R2, R10, R0   # 0x2652
        ADD              R11, R2, R10, R0   # 0x2656
        C_OR             R2, R10   # 0x265a
        C_ANDN           R2, R11   # 0x265c
        C_OR             R2, R6   # 0x265e
        SHRI             R2, R2, 31   # 0x2660
        SHRI             R6, R9, 16   # 0x2664
        C_ADD            R2, R6   # 0x2668
        C_OR             R2, R11   # 0x266a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x266c
        BRA_PRED         0, L26b8   # 0x2670
        C_MOV            R12, R14   # 0x2674
        C_MOV            R6, R8   # 0x2676
        LD_GLOBAL_IDX    R2, R12, R6, 0, 0   # 0x2678
        LD_GLOBAL_IDX    R6, R12, R6, 0, 4   # 0x267c
        SHLI             R6, R6, 16   # 0x2680
        SHRI             R9, R2, 16   # 0x2684
        C_OR             R6, R9   # 0x2688
        C_AND            R2, R0   # 0x268a
        LD_GLOBAL_IDX    R9, R6, R2, 0, 8   # 0x268c
        LD_GLOBAL_IDX    R2, R6, R2, 0, 12   # 0x2690
        SHLI             R2, R2, 16   # 0x2694
        SHRI             R6, R9, 16   # 0x2698
        C_OR             R2, R6   # 0x269c
        AND              R6, R9, R0, R0   # 0x269e
        SZ_GLOBAL_LD_U16 R2, R2, R6, 0, 0   # 0x26a2
        LD_LOCAL         R6, 96   # 0x26a6
        C_ADDI           R6, 1   # 0x26aa
        ST_LOCAL         R6, 96   # 0x26ac
        C_SHRI           R2, 8   # 0x26b0
        ANDI             R11, R2, 1   # 0x26b2
        C_BRA            L273a   # 0x26b6
L26b8:  LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x26b8
        SHLI             R2, R2, 16   # 0x26bc
        LD_GLOBAL_IDX    R6, R9, R10, 0, 8   # 0x26c0
        SHRI             R11, R6, 16   # 0x26c4
        C_OR             R2, R11   # 0x26c8
        C_AND            R6, R0   # 0x26ca
        SZ_GLOBAL_LD_U16 R6, R2, R6, 0, 0   # 0x26cc
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x26d0
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x26d4
        SHRI             R11, R6, 9   # 0x26d8
        C_AND            R6, R11   # 0x26dc
        AND              R11, R12, R0, R0   # 0x26de
        OR               R13, R2, R11, R0   # 0x26e2
        C_ADDI           R7, 1   # 0x26e6
        ANDI             R11, R6, 1   # 0x26e8
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x26ec
        BRA_PRED         0, L2738   # 0x26f0
        SHRI             R6, R2, 16   # 0x26f4
        SHLI             R12, R12, 16   # 0x26f8
        C_OR             R6, R12   # 0x26fc
        C_AND            R2, R0   # 0x26fe
        LD_GLOBAL_IDX    R12, R6, R2, 0, 0   # 0x2700
        SZ_GLOBAL_LD_U16 R13, R6, R2, 0, 4   # 0x2704
        ST_GLOBAL_IDX    R13, R9, R10, 0, 4   # 0x2708
        ST_GLOBAL_IDX    R12, R9, R10, 0, 0   # 0x270c
        C_MOV            R12, R14   # 0x2710
        C_MOV            R14, R8   # 0x2712
        LD_GLOBAL_IDX    R9, R12, R14, 0, 0   # 0x2714
        SZ_GLOBAL_LD_U16 R10, R12, R14, 0, 4   # 0x2718
        ST_GLOBAL_IDX    R10, R6, R2, 0, 4   # 0x271c
        ST_GLOBAL_IDX    R9, R6, R2, 0, 0   # 0x2720
        SHRI             R9, R6, 16   # 0x2724
        ST_GLOBAL_IDX    R9, R12, R14, 0, 4   # 0x2728
        SHLI             R6, R6, 16   # 0x272c
        C_OR             R2, R6   # 0x2730
        ST_GLOBAL_IDX    R2, R12, R14, 0, 0   # 0x2732
        C_BRA            L273a   # 0x2736
L2738:  C_MOV            R12, R14   # 0x2738
L273a:  AND              R2, R1, R0, R0   # 0x273a
        C_ADDI           R4, 1   # 0x273e
        AND              R6, R4, R0, R0   # 0x2740
        SETP_NE_NP       P0, R0, R6, R2   # 0x2744
        C_ADD            R5, R11   # 0x2748
        MOVI             R2, 32768   # 0x274a
        C_ANDN           R2, R3   # 0x274e
        C_SHRI           R2, 15   # 0x2750
        C_ADD            R3, R2   # 0x2752
        C_MOV            R6, R8   # 0x2754
        BRA_PRED         0, L24dc   # 0x2756
        C_SHLI           R7, 2   # 0x275a
        LD_LOCAL         R0, 96   # 0x275c
        SUB              R0, R7, R0, R0   # 0x2760
        C_ADD            R0, R5   # 0x2764
        LD_LOCAL         R1, 104   # 0x2766
        ANDI             R1, R1, 255   # 0x276a
        LD_LOCAL         R14, 100   # 0x276e
        C_BRA            L277e   # 0x2772
L2774:  MOVI             R1, 0   # 0x2774
        C_MOV            R3, R14   # 0x2778
        MOVI             R0, 0   # 0x277a
L277e:  ST_LOCAL         R1, 172   # 0x277e
        ST_LOCAL         R3, 164   # 0x2782
        ST_LOCAL         R0, 160   # 0x2786
        SHLI             R0, R14, 16   # 0x278a
        SRAI             R0, R0, 16   # 0x278e
        SETP_LT_NPI      P0, R0, R0, 1   # 0x2792
        BRA_PRED         0, L2cb0   # 0x2796
        MOVI             R4, 1   # 0x279a
        MOVI             R7, 65535   # 0x279e
        MOVI             R8, 0   # 0x27a2
L27a6:  MOVI             R5, 0   # 0x27a6
        MOVI             R11, 0   # 0x27aa
        MOVI             R10, 0   # 0x27ae
        MOVI             R0, 0   # 0x27b2
        ST_LOCAL         R0, 140   # 0x27b6
        ST_LOCAL         R0, 144   # 0x27ba
        LD_LOCAL         R0, 120   # 0x27be
        ST_LOCAL         R4, 148   # 0x27c2
L27c6:  SETP_LT_NPI      P0, R0, R4, 1   # 0x27c6
        BRA_PRED         0, L2804   # 0x27ca
        MOVI             R2, 0   # 0x27ce
        C_MOV            R0, R12   # 0x27d2
        C_MOV            R1, R6   # 0x27d4
L27d6:  LD_GLOBAL_IDX    R3, R0, R1, 0, 4   # 0x27d6
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x27da
        AND              R0, R3, R7, R0   # 0x27de
        C_OR             R0, R1   # 0x27e2
        SETP_NE_NPI      P0, R0, R0, 0   # 0x27e4
        BRA_PRED         4, L280e   # 0x27e8
        SHRI             R0, R1, 16   # 0x27ec
        SHLI             R3, R3, 16   # 0x27f0
        C_OR             R0, R3   # 0x27f4
        C_AND            R1, R7   # 0x27f6
        C_ADDI           R2, 1   # 0x27f8
        SETP_EQ_NP       P0, R0, R4, R2   # 0x27fa
        BRA_PRED         4, L27d6   # 0x27fe
        C_BRA            L281a   # 0x2802
L2804:  MOVI             R4, 0   # 0x2804
        C_MOV            R0, R12   # 0x2808
        C_MOV            R1, R6   # 0x280a
        C_BRA            L281a   # 0x280c
L280e:  MOVI             R0, 0   # 0x280e
        ADDI             R4, R2, 1   # 0x2812
        MOVI             R1, 0   # 0x2816
L281a:  ST_LOCAL         R5, 156   # 0x281a
        ADDI             R2, R5, 1   # 0x281e
        ST_LOCAL         R2, 152   # 0x2822
        C_MOV            R9, R12   # 0x2826
        C_MOV            R14, R6   # 0x2828
        C_MOV            R12, R0   # 0x282a
        C_MOV            R6, R1   # 0x282c
        LD_LOCAL         R0, 148   # 0x282e
        ST_LOCAL         R0, 100   # 0x2832
L2836:  SETP_LT_NP       P0, R0, R8, R4   # 0x2836
        BRA_PRED         0, L2870   # 0x283a
        SHLI             R0, R12, 16   # 0x283e
        AND              R1, R0, R6, R0   # 0x2842
        ADD              R2, R0, R6, R0   # 0x2846
        C_OR             R0, R6   # 0x284a
        C_ANDN           R0, R2   # 0x284c
        C_OR             R0, R1   # 0x284e
        SHRI             R0, R0, 31   # 0x2850
        SHRI             R1, R12, 16   # 0x2854
        C_ADD            R0, R1   # 0x2858
        C_OR             R0, R2   # 0x285a
        LD_LOCAL         R1, 100   # 0x285c
        SETP_LT_NPI      P0, R0, R1, 1   # 0x2860
        BRA_PRED         0, L2c7a   # 0x2864
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2868
        BRA_PRED         0, L2c7a   # 0x286c
L2870:  SETP_NE_NPI      P0, R0, R4, 0   # 0x2870
        BRA_PRED         4, L2980   # 0x2874
        LD_LOCAL         R0, 100   # 0x2878
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x287c
        BRA_PRED         0, L29b6   # 0x2880
        SHLI             R0, R12, 16   # 0x2884
        AND              R1, R0, R6, R0   # 0x2888
        ADD              R2, R0, R6, R0   # 0x288c
        C_OR             R0, R6   # 0x2890
        C_ANDN           R0, R2   # 0x2892
        C_OR             R0, R1   # 0x2894
        SHRI             R0, R0, 31   # 0x2896
        SHRI             R1, R12, 16   # 0x289a
        C_ADD            R0, R1   # 0x289e
        C_OR             R0, R2   # 0x28a0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x28a2
        BRA_PRED         4, L29b6   # 0x28a6
        LD_GLOBAL_IDX    R3, R12, R6, 0, 8   # 0x28aa
        ST_LOCAL         R12, 104   # 0x28ae
        LD_GLOBAL_IDX    R5, R12, R6, 0, 12   # 0x28b2
        LD_GLOBAL_IDX    R0, R9, R14, 0, 8   # 0x28b6
        LD_GLOBAL_IDX    R1, R9, R14, 0, 12   # 0x28ba
        SHLI             R1, R1, 16   # 0x28be
        SHRI             R2, R0, 16   # 0x28c2
        OR               R13, R1, R2, R0   # 0x28c6
        AND              R1, R0, R7, R0   # 0x28ca
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x28ce
        ANDI             R0, R12, 128   # 0x28d2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x28d6
        ST_LOCAL         R4, 96   # 0x28da
        ST_LOCAL         R6, 108   # 0x28de
        ST_LOCAL         R14, 112   # 0x28e2
        BRA_PRED         4, L29e0   # 0x28e6
        ST_LOCAL         R1, 132   # 0x28ea
        ST_LOCAL         R13, 136   # 0x28ee
        ST_LOCAL         R5, 128   # 0x28f2
        ST_LOCAL         R3, 124   # 0x28f6
        SHRI             R0, R12, 3   # 0x28fa
        C_ANDI           R0, 15   # 0x28fe
        MULI             R3, R0, 17   # 0x2900
        ANDI             R0, R12, 7   # 0x2904
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2908
        LD_LOCAL         R8, 120   # 0x290c
        BRA_PRED         0, L29ea   # 0x2910
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2914
        C_MOV            R6, R12   # 0x2918
        BRA_PRED         0, L2a1e   # 0x291a
        MOVI             R1, 34   # 0x291e
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2922
        SEL              R6, 0, R3, R1, R0   # 0x2926
        C_MOV            R13, R8   # 0x292a
        LD_LOCAL         R8, 116   # 0x292c
        SZ_GLOBAL_LD_U16 R5, R13, R8, 0, 2   # 0x2930
        SZ_GLOBAL_LD_U16 R4, R13, R8, 0, 0   # 0x2934
        LD_GLOBAL_IDX    R1, R13, R8, 0, 40   # 0x2938
        LD_GLOBAL_IDX    R0, R13, R8, 0, 32   # 0x293c
        LD_GLOBAL_IDX    R2, R13, R8, 0, 36   # 0x2940
        SZ_GLOBAL_LD_U16 R3, R13, R8, 0, 96   # 0x2944
        ST_GLOBAL        R3, R15, 32   # 0x2948
        SHLI             R2, R2, 16   # 0x294c
        SHRI             R3, R0, 16   # 0x2950
        C_OR             R2, R3   # 0x2954
        AND              R3, R0, R7, R0   # 0x2956
        CALL             R14, 127699   # 0x295a
        MOVI             R15, 2   # 0x295e
        LD_GLOBAL        R15, R15, 24   # 0x2962
        SRD              R3, 3   # 0x2966
        C_ADD            R15, R3   # 0x2968
        C_MOV            R6, R1   # 0x296a
        SZ_GLOBAL_LD_U16 R0, R13, R8, 0, 102   # 0x296c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2970
        BRA_PRED         0, L297c   # 0x2974
        SZ_GLOBAL_ST_16  R6, R13, R8, 0, 102   # 0x2978
L297c:  C_MOV            R8, R13   # 0x297c
        C_BRA            L2a1a   # 0x297e
L2980:  LD_GLOBAL_IDX    R1, R12, R6, 0, 0   # 0x2980
        LD_GLOBAL_IDX    R0, R12, R6, 0, 4   # 0x2984
        SHLI             R0, R0, 16   # 0x2988
        SHRI             R2, R1, 16   # 0x298c
        C_OR             R0, R2   # 0x2990
        AND              R2, R1, R7, R0   # 0x2992
        MOVI             R1, 0   # 0x2996
        ST_LOCAL         R1, 96   # 0x299a
        LD_LOCAL         R1, 100   # 0x299e
        ADDI             R1, R1, -1   # 0x29a2
        ST_LOCAL         R1, 100   # 0x29a6
        C_MOV            R1, R9   # 0x29aa
        C_MOV            R3, R14   # 0x29ac
        C_MOV            R4, R12   # 0x29ae
        C_MOV            R5, R6   # 0x29b0
        BRA              L2c0c   # 0x29b2
L29b6:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x29b6
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x29ba
        SHLI             R1, R1, 16   # 0x29be
        SHRI             R2, R0, 16   # 0x29c2
        C_OR             R1, R2   # 0x29c6
        AND              R3, R0, R7, R0   # 0x29c8
        ADDI             R4, R4, -1   # 0x29cc
        ST_LOCAL         R4, 96   # 0x29d0
        C_MOV            R0, R12   # 0x29d4
        C_MOV            R2, R6   # 0x29d6
        C_MOV            R4, R9   # 0x29d8
        C_MOV            R5, R14   # 0x29da
        BRA              L2c0c   # 0x29dc
L29e0:  ANDI             R2, R12, 127   # 0x29e0
        LD_LOCAL         R8, 120   # 0x29e4
        C_BRA            L2a6e   # 0x29e8
L29ea:  LD_LOCAL         R13, 116   # 0x29ea
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 96   # 0x29ee
        ADDI             R2, R13, 64   # 0x29f2
        C_MOV            R1, R8   # 0x29f6
        CALL             R14, 128884   # 0x29f8
        MOVI             R15, 2   # 0x29fc
        LD_GLOBAL        R15, R15, 24   # 0x2a00
        SRD              R3, 3   # 0x2a04
        C_ADD            R15, R3   # 0x2a06
        C_MOV            R6, R1   # 0x2a08
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 100   # 0x2a0a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a0e
        BRA_PRED         0, L2a1a   # 0x2a12
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 100   # 0x2a16
L2a1a:  MOVI             R7, 65535   # 0x2a1a
L2a1e:  AND              R1, R6, R7, R0   # 0x2a1e
        LD_LOCAL         R7, 116   # 0x2a22
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x2a26
        CALL             R14, 130132   # 0x2a2a
        MOVI             R15, 2   # 0x2a2e
        LD_GLOBAL        R15, R15, 24   # 0x2a32
        SRD              R3, 3   # 0x2a36
        C_ADD            R15, R3   # 0x2a38
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2a3a
        MOVI             R7, 65535   # 0x2a3e
        MOVI             R0, 65280   # 0x2a42
        C_AND            R0, R12   # 0x2a46
        ANDI             R2, R6, 127   # 0x2a48
        C_OR             R0, R2   # 0x2a4c
        ORI              R0, R0, 128   # 0x2a4e
        LD_LOCAL         R1, 132   # 0x2a52
        LD_LOCAL         R3, 136   # 0x2a56
        SZ_GLOBAL_ST_16  R0, R3, R1, 0, 0   # 0x2a5a
        LD_LOCAL         R6, 108   # 0x2a5e
        LD_LOCAL         R14, 112   # 0x2a62
        LD_LOCAL         R3, 124   # 0x2a66
        LD_LOCAL         R5, 128   # 0x2a6a
L2a6e:  SHLI             R0, R5, 16   # 0x2a6e
        SHRI             R1, R3, 16   # 0x2a72
        OR               R13, R0, R1, R0   # 0x2a76
        AND              R1, R3, R7, R0   # 0x2a7a
        SZ_GLOBAL_LD_U16 R12, R13, R1, 0, 0   # 0x2a7e
        ANDI             R0, R12, 128   # 0x2a82
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2a86
        BRA_PRED         4, L2b18   # 0x2a8a
        ST_LOCAL         R1, 132   # 0x2a8e
        ST_LOCAL         R2, 124   # 0x2a92
        SHRI             R0, R12, 3   # 0x2a96
        C_ANDI           R0, 15   # 0x2a9a
        MULI             R3, R0, 17   # 0x2a9c
        ANDI             R0, R12, 7   # 0x2aa0
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2aa4
        ST_LOCAL         R13, 128   # 0x2aa8
        BRA_PRED         0, L2b22   # 0x2aac
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ab0
        C_MOV            R6, R12   # 0x2ab4
        BRA_PRED         0, L2b5a   # 0x2ab6
        MOVI             R1, 34   # 0x2aba
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2abe
        SEL              R6, 0, R3, R1, R0   # 0x2ac2
        LD_LOCAL         R13, 116   # 0x2ac6
        SZ_GLOBAL_LD_U16 R5, R8, R13, 0, 2   # 0x2aca
        SZ_GLOBAL_LD_U16 R4, R8, R13, 0, 0   # 0x2ace
        LD_GLOBAL_IDX    R1, R8, R13, 0, 40   # 0x2ad2
        LD_GLOBAL_IDX    R0, R8, R13, 0, 32   # 0x2ad6
        LD_GLOBAL_IDX    R2, R8, R13, 0, 36   # 0x2ada
        SZ_GLOBAL_LD_U16 R3, R8, R13, 0, 96   # 0x2ade
        ST_GLOBAL        R3, R15, 32   # 0x2ae2
        SHLI             R2, R2, 16   # 0x2ae6
        SHRI             R3, R0, 16   # 0x2aea
        C_OR             R2, R3   # 0x2aee
        AND              R3, R0, R7, R0   # 0x2af0
        CALL             R14, 127494   # 0x2af4
        MOVI             R15, 2   # 0x2af8
        LD_GLOBAL        R15, R15, 24   # 0x2afc
        SRD              R3, 3   # 0x2b00
        C_ADD            R15, R3   # 0x2b02
        C_MOV            R6, R1   # 0x2b04
        SZ_GLOBAL_LD_U16 R0, R8, R13, 0, 102   # 0x2b06
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b0a
        BRA_PRED         0, L2b56   # 0x2b0e
        SZ_GLOBAL_ST_16  R6, R8, R13, 0, 102   # 0x2b12
        C_BRA            L2b56   # 0x2b16
L2b18:  MOVI             R13, 65535   # 0x2b18
        ANDI             R0, R12, 127   # 0x2b1c
        C_BRA            L2ba8   # 0x2b20
L2b22:  LD_LOCAL         R0, 116   # 0x2b22
        SZ_GLOBAL_LD_U16 R4, R8, R0, 0, 96   # 0x2b26
        ADDI             R2, R0, 64   # 0x2b2a
        C_MOV            R1, R8   # 0x2b2e
        CALL             R14, 128728   # 0x2b30
        MOVI             R15, 2   # 0x2b34
        LD_GLOBAL        R15, R15, 24   # 0x2b38
        SRD              R3, 3   # 0x2b3c
        C_ADD            R15, R3   # 0x2b3e
        C_MOV            R6, R1   # 0x2b40
        LD_LOCAL         R1, 116   # 0x2b42
        SZ_GLOBAL_LD_U16 R0, R8, R1, 0, 100   # 0x2b46
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b4a
        BRA_PRED         0, L2b56   # 0x2b4e
        SZ_GLOBAL_ST_16  R6, R8, R1, 0, 100   # 0x2b52
L2b56:  MOVI             R7, 65535   # 0x2b56
L2b5a:  MOVI             R13, 65535   # 0x2b5a
        AND              R1, R6, R7, R0   # 0x2b5e
        LD_LOCAL         R7, 116   # 0x2b62
        SZ_GLOBAL_LD_U16 R2, R8, R7, 0, 96   # 0x2b66
        CALL             R14, 129972   # 0x2b6a
        MOVI             R15, 2   # 0x2b6e
        LD_GLOBAL        R15, R15, 24   # 0x2b72
        SRD              R3, 3   # 0x2b76
        C_ADD            R15, R3   # 0x2b78
        SZ_GLOBAL_ST_16  R1, R8, R7, 0, 96   # 0x2b7a
        MOVI             R0, 65280   # 0x2b7e
        AND              R1, R12, R0, R0   # 0x2b82
        ANDI             R0, R6, 127   # 0x2b86
        C_OR             R1, R0   # 0x2b8a
        ORI              R1, R1, 128   # 0x2b8c
        LD_LOCAL         R2, 128   # 0x2b90
        LD_LOCAL         R3, 132   # 0x2b94
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2b98
        LD_LOCAL         R6, 108   # 0x2b9c
        LD_LOCAL         R14, 112   # 0x2ba0
        LD_LOCAL         R2, 124   # 0x2ba4
L2ba8:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2ba8
        LD_LOCAL         R4, 104   # 0x2bac
        BRA_PRED         4, L2bde   # 0x2bb0
        LD_GLOBAL_IDX    R1, R4, R6, 0, 0   # 0x2bb4
        LD_GLOBAL_IDX    R0, R4, R6, 0, 4   # 0x2bb8
        SHLI             R0, R0, 16   # 0x2bbc
        SHRI             R2, R1, 16   # 0x2bc0
        C_OR             R0, R2   # 0x2bc4
        AND              R2, R1, R13, R0   # 0x2bc6
        LD_LOCAL         R1, 100   # 0x2bca
        ADDI             R1, R1, -1   # 0x2bce
        ST_LOCAL         R1, 100   # 0x2bd2
        C_MOV            R1, R9   # 0x2bd6
        C_MOV            R3, R14   # 0x2bd8
        C_MOV            R5, R6   # 0x2bda
        C_BRA            L2c08   # 0x2bdc
L2bde:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x2bde
        LD_GLOBAL_IDX    R1, R9, R14, 0, 4   # 0x2be2
        SHLI             R1, R1, 16   # 0x2be6
        SHRI             R2, R0, 16   # 0x2bea
        C_OR             R1, R2   # 0x2bee
        AND              R3, R0, R13, R0   # 0x2bf0
        LD_LOCAL         R0, 96   # 0x2bf4
        ADDI             R0, R0, -1   # 0x2bf8
        ST_LOCAL         R0, 96   # 0x2bfc
        C_MOV            R0, R4   # 0x2c00
        C_MOV            R2, R6   # 0x2c02
        C_MOV            R4, R9   # 0x2c04
        C_MOV            R5, R14   # 0x2c06
L2c08:  MOVI             R8, 0   # 0x2c08
L2c0c:  SHLI             R6, R11, 16   # 0x2c0c
        AND              R7, R6, R10, R0   # 0x2c10
        ADD              R14, R6, R10, R0   # 0x2c14
        C_OR             R6, R10   # 0x2c18
        C_ANDN           R6, R14   # 0x2c1a
        C_OR             R6, R7   # 0x2c1c
        SHRI             R6, R6, 31   # 0x2c1e
        SHRI             R7, R11, 16   # 0x2c22
        C_ADD            R6, R7   # 0x2c26
        C_OR             R6, R14   # 0x2c28
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2c2a
        BRA_PRED         4, L2c3c   # 0x2c2e
        ST_LOCAL         R4, 140   # 0x2c32
        ST_LOCAL         R5, 144   # 0x2c36
        C_BRA            L2c62   # 0x2c3a
L2c3c:  SHLI             R6, R4, 16   # 0x2c3c
        ADD              R7, R6, R5, R0   # 0x2c40
        ST_GLOBAL_IDX    R7, R11, R10, 0, 0   # 0x2c44
        OR               R14, R6, R5, R0   # 0x2c48
        ANDN             R7, R14, R7, R0   # 0x2c4c
        C_AND            R6, R5   # 0x2c50
        C_OR             R6, R7   # 0x2c52
        SHRI             R6, R6, 31   # 0x2c54
        SHRI             R7, R4, 16   # 0x2c58
        C_ADD            R6, R7   # 0x2c5c
        ST_GLOBAL_IDX    R6, R11, R10, 0, 4   # 0x2c5e
L2c62:  C_MOV            R9, R1   # 0x2c62
        C_MOV            R14, R3   # 0x2c64
        C_MOV            R12, R0   # 0x2c66
        C_MOV            R6, R2   # 0x2c68
        C_MOV            R11, R4   # 0x2c6a
        C_MOV            R10, R5   # 0x2c6c
        MOVI             R7, 65535   # 0x2c6e
        LD_LOCAL         R4, 96   # 0x2c72
        BRA              L2836   # 0x2c76
L2c7a:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2c7a
        LD_LOCAL         R4, 148   # 0x2c7e
        LD_LOCAL         R5, 152   # 0x2c82
        BRA_PRED         4, L27c6   # 0x2c86
        ST_GLOBAL_IDX    R8, R11, R10, 0, 4   # 0x2c8a
        ST_GLOBAL_IDX    R8, R11, R10, 0, 0   # 0x2c8e
        C_SHLI           R4, 1   # 0x2c92
        LD_LOCAL         R0, 156   # 0x2c94
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2c98
        LD_LOCAL         R9, 140   # 0x2c9c
        C_MOV            R12, R9   # 0x2ca0
        LD_LOCAL         R13, 144   # 0x2ca2
        C_MOV            R6, R13   # 0x2ca6
        BRA_PRED         4, L2cb4   # 0x2ca8
        BRA              L27a6   # 0x2cac
L2cb0:  C_MOV            R9, R12   # 0x2cb0
        C_MOV            R13, R6   # 0x2cb2
L2cb4:  LD_GLOBAL_IDX    R1, R9, R13, 0, 0   # 0x2cb4
        LD_GLOBAL_IDX    R0, R9, R13, 0, 4   # 0x2cb8
        SHLI             R0, R0, 16   # 0x2cbc
        SHRI             R2, R1, 16   # 0x2cc0
        OR               R3, R0, R2, R0   # 0x2cc4
        MOVI             R0, 65535   # 0x2cc8
        AND              R4, R1, R0, R0   # 0x2ccc
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x2cd0
        SHLI             R1, R1, 16   # 0x2cd4
        LD_GLOBAL_IDX    R2, R3, R4, 0, 0   # 0x2cd8
        SHRI             R5, R2, 16   # 0x2cdc
        OR               R7, R1, R5, R0   # 0x2ce0
        AND              R8, R2, R0, R0   # 0x2ce4
        LD_GLOBAL_IDX    R5, R7, R8, 0, 8   # 0x2ce8
        SZ_GLOBAL_LD_U16 R1, R7, R8, 0, 12   # 0x2cec
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2cf0
        ST_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x2cf4
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2cf8
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2cfc
        AND              R5, R2, R0, R0   # 0x2d00
        ST_GLOBAL_IDX    R5, R7, R8, 0, 12   # 0x2d04
        ST_GLOBAL_IDX    R1, R7, R8, 0, 8   # 0x2d08
        LD_GLOBAL_IDX    R5, R7, R8, 0, 0   # 0x2d0c
        SZ_GLOBAL_LD_U16 R6, R7, R8, 0, 4   # 0x2d10
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2d14
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2d18
        LD_LOCAL         R3, 164   # 0x2d1c
        SHLI             R3, R3, 16   # 0x2d20
        SRAI             R3, R3, 16   # 0x2d24
        MOVI48           R4, 4294967295   # 0x2d28
        SETP_LT_NP       P0, R0, R4, R3   # 0x2d2e
        MOVI             R3, 0   # 0x2d32
        ST_GLOBAL_IDX    R3, R7, R8, 0, 4   # 0x2d36
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2d3a
        ST_LOCAL         R9, 140   # 0x2d3e
        C_MOV            R14, R13   # 0x2d42
        C_MOV            R10, R14   # 0x2d44
        BRA_PRED         4, L2d98   # 0x2d46
        LD_LOCAL         R11, 164   # 0x2d4a
L2d4e:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2d4e
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2d52
        SHLI             R4, R4, 16   # 0x2d56
        SHRI             R5, R3, 16   # 0x2d5a
        C_OR             R4, R5   # 0x2d5e
        C_AND            R3, R0   # 0x2d60
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2d62
        AND              R4, R11, R0, R0   # 0x2d66
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2d6a
        BRA_PRED         0, L2de8   # 0x2d6e
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2d72
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2d76
        SHRI             R5, R4, 16   # 0x2d7a
        SHLI             R6, R3, 16   # 0x2d7e
        OR               R9, R6, R5, R0   # 0x2d82
        C_AND            R3, R0   # 0x2d86
        C_OR             R3, R4   # 0x2d88
        AND              R10, R4, R0, R0   # 0x2d8a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2d8e
        BRA_PRED         4, L2d4e   # 0x2d92
        C_BRA            L2de0   # 0x2d96
L2d98:  LD_LOCAL         R11, 172   # 0x2d98
L2d9c:  LD_GLOBAL_IDX    R3, R9, R10, 0, 8   # 0x2d9c
        LD_GLOBAL_IDX    R4, R9, R10, 0, 12   # 0x2da0
        SHLI             R4, R4, 16   # 0x2da4
        SHRI             R5, R3, 16   # 0x2da8
        C_OR             R4, R5   # 0x2dac
        C_AND            R3, R0   # 0x2dae
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2db0
        SETP_EQ_NP       P0, R0, R3, R11   # 0x2db4
        BRA_PRED         0, L2de8   # 0x2db8
        LD_GLOBAL_IDX    R3, R9, R10, 0, 4   # 0x2dbc
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2dc0
        SHRI             R5, R4, 16   # 0x2dc4
        SHLI             R6, R3, 16   # 0x2dc8
        OR               R9, R6, R5, R0   # 0x2dcc
        C_AND            R3, R0   # 0x2dd0
        C_OR             R3, R4   # 0x2dd2
        AND              R10, R4, R0, R0   # 0x2dd4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2dd8
        BRA_PRED         0, L2d9c   # 0x2ddc
L2de0:  MOVI             R9, 0   # 0x2de0
        MOVI             R10, 0   # 0x2de4
L2de8:  SHLI             R2, R2, 16   # 0x2de8
        SHRI             R3, R1, 16   # 0x2dec
        SHLI             R4, R9, 16   # 0x2df0
        AND              R5, R4, R10, R0   # 0x2df4
        ADD              R6, R4, R10, R0   # 0x2df8
        C_OR             R4, R10   # 0x2dfc
        C_ANDN           R4, R6   # 0x2dfe
        C_OR             R4, R5   # 0x2e00
        SHRI             R4, R4, 31   # 0x2e02
        SHRI             R5, R9, 16   # 0x2e06
        C_ADD            R4, R5   # 0x2e0a
        C_OR             R4, R6   # 0x2e0c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2e0e
        BRA_PRED         0, L2e36   # 0x2e12
        LD_LOCAL         R5, 140   # 0x2e16
        LD_GLOBAL_IDX    R4, R5, R14, 0, 0   # 0x2e1a
        LD_GLOBAL_IDX    R5, R5, R14, 0, 4   # 0x2e1e
        SHLI             R5, R5, 16   # 0x2e22
        SHRI             R6, R4, 16   # 0x2e26
        OR               R9, R5, R6, R0   # 0x2e2a
        MOVI             R5, 65535   # 0x2e2e
        AND              R10, R4, R5, R0   # 0x2e32
L2e36:  OR               R11, R2, R3, R0   # 0x2e36
        C_AND            R0, R1   # 0x2e3a
        ST_LOCAL         R0, 96   # 0x2e3c
        SHLI             R0, R9, 16   # 0x2e40
        AND              R1, R0, R10, R0   # 0x2e44
        ADD              R2, R0, R10, R0   # 0x2e48
        C_OR             R0, R10   # 0x2e4c
        C_ANDN           R0, R2   # 0x2e4e
        C_OR             R0, R1   # 0x2e50
        SHRI             R0, R0, 31   # 0x2e52
        SHRI             R1, R9, 16   # 0x2e56
        C_ADD            R0, R1   # 0x2e5a
        C_OR             R0, R2   # 0x2e5c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e5e
        BRA_PRED         0, L2ec8   # 0x2e62
        LD_LOCAL         R1, 140   # 0x2e66
        LD_GLOBAL_IDX    R0, R1, R14, 0, 8   # 0x2e6a
        C_MOV            R12, R14   # 0x2e6e
        LD_GLOBAL_IDX    R1, R1, R14, 0, 12   # 0x2e70
        SHLI             R1, R1, 16   # 0x2e74
        SHRI             R2, R0, 16   # 0x2e78
        C_OR             R1, R2   # 0x2e7c
        MOVI             R13, 65535   # 0x2e7e
        C_AND            R0, R13   # 0x2e82
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x2e84
        LD_LOCAL         R1, 160   # 0x2e88
L2e8c:  AND              R2, R1, R13, R0   # 0x2e8c
        C_MOV            R1, R6   # 0x2e90
        CALL             R14, 128095   # 0x2e92
        MOVI             R15, 2   # 0x2e96
        LD_GLOBAL        R15, R15, 24   # 0x2e9a
        SRD              R3, 3   # 0x2e9e
        C_ADD            R15, R3   # 0x2ea0
        LD_GLOBAL_IDX    R0, R9, R10, 0, 4   # 0x2ea2
        LD_GLOBAL_IDX    R4, R9, R10, 0, 0   # 0x2ea6
        SHRI             R2, R4, 16   # 0x2eaa
        SHLI             R3, R0, 16   # 0x2eae
        OR               R9, R3, R2, R0   # 0x2eb2
        C_AND            R0, R13   # 0x2eb6
        C_OR             R0, R4   # 0x2eb8
        AND              R10, R4, R13, R0   # 0x2eba
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2ebe
        BRA_PRED         0, L2e8c   # 0x2ec2
        C_BRA            L2ece   # 0x2ec6
L2ec8:  C_MOV            R12, R14   # 0x2ec8
        LD_LOCAL         R1, 160   # 0x2eca
L2ece:  ST_LOCAL         R1, 160   # 0x2ece
        LD_LOCAL         R5, 140   # 0x2ed2
        C_MOV            R13, R12   # 0x2ed6
        LD_GLOBAL_IDX    R1, R5, R13, 0, 0   # 0x2ed8
        LD_GLOBAL_IDX    R0, R5, R13, 0, 4   # 0x2edc
        SHLI             R0, R0, 16   # 0x2ee0
        SHRI             R2, R1, 16   # 0x2ee4
        C_OR             R2, R0   # 0x2ee8
        MOVI             R0, 65535   # 0x2eea
        C_AND            R1, R0   # 0x2eee
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2ef0
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x2ef4
        ST_GLOBAL_IDX    R4, R7, R8, 0, 12   # 0x2ef8
        ST_GLOBAL_IDX    R3, R7, R8, 0, 8   # 0x2efc
        SHRI             R3, R11, 16   # 0x2f00
        ST_GLOBAL_IDX    R3, R2, R1, 0, 12   # 0x2f04
        SHLI             R3, R11, 16   # 0x2f08
        LD_LOCAL         R4, 96   # 0x2f0c
        C_OR             R3, R4   # 0x2f10
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2f12
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2f16
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x2f1a
        ST_GLOBAL_IDX    R4, R7, R8, 0, 4   # 0x2f1e
        ST_GLOBAL_IDX    R3, R7, R8, 0, 0   # 0x2f22
        SHRI             R3, R7, 16   # 0x2f26
        ST_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x2f2a
        SHLI             R3, R7, 16   # 0x2f2e
        C_OR             R3, R8   # 0x2f32
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2f34
        C_MOV            R1, R5   # 0x2f38
        MOVI             R9, 1   # 0x2f3a
        MOVI             R3, 0   # 0x2f3e
L2f42:  MOVI             R6, 0   # 0x2f42
        MOVI             R2, 0   # 0x2f46
        MOVI             R4, 0   # 0x2f4a
        MOVI             R5, 0   # 0x2f4e
        ST_LOCAL         R5, 96   # 0x2f52
        ST_LOCAL         R5, 100   # 0x2f56
        ST_LOCAL         R9, 112   # 0x2f5a
L2f5e:  ST_LOCAL         R6, 104   # 0x2f5e
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2f62
        BRA_PRED         0, L2fa2   # 0x2f66
        MOVI             R5, 0   # 0x2f6a
        C_MOV            R6, R1   # 0x2f6e
        C_MOV            R7, R13   # 0x2f70
L2f72:  LD_GLOBAL_IDX    R14, R6, R7, 0, 4   # 0x2f72
        LD_GLOBAL_IDX    R7, R6, R7, 0, 0   # 0x2f76
        AND              R6, R14, R0, R0   # 0x2f7a
        C_OR             R6, R7   # 0x2f7e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2f80
        BRA_PRED         4, L2fac   # 0x2f84
        SHRI             R6, R7, 16   # 0x2f88
        SHLI             R14, R14, 16   # 0x2f8c
        C_OR             R6, R14   # 0x2f90
        C_AND            R7, R0   # 0x2f92
        C_ADDI           R5, 1   # 0x2f94
        SETP_EQ_NP       P0, R0, R9, R5   # 0x2f96
        BRA_PRED         4, L2f72   # 0x2f9a
        C_MOV            R8, R9   # 0x2f9e
        C_BRA            L2fb8   # 0x2fa0
L2fa2:  MOVI             R8, 0   # 0x2fa2
        C_MOV            R6, R1   # 0x2fa6
        C_MOV            R7, R13   # 0x2fa8
        C_BRA            L2fb8   # 0x2faa
L2fac:  MOVI             R6, 0   # 0x2fac
        ADDI             R8, R5, 1   # 0x2fb0
        MOVI             R7, 0   # 0x2fb4
L2fb8:  LD_LOCAL         R5, 104   # 0x2fb8
        C_ADDI           R5, 1   # 0x2fbc
        ST_LOCAL         R5, 108   # 0x2fbe
        C_MOV            R5, R1   # 0x2fc2
        C_MOV            R14, R13   # 0x2fc4
        C_MOV            R1, R6   # 0x2fc6
        C_MOV            R13, R7   # 0x2fc8
L2fca:  SETP_LT_NP       P0, R0, R3, R8   # 0x2fca
        BRA_PRED         0, L3000   # 0x2fce
        SHLI             R6, R1, 16   # 0x2fd2
        AND              R7, R6, R13, R0   # 0x2fd6
        ADD              R10, R6, R13, R0   # 0x2fda
        C_OR             R6, R13   # 0x2fde
        C_ANDN           R6, R10   # 0x2fe0
        C_OR             R6, R7   # 0x2fe2
        SHRI             R6, R6, 31   # 0x2fe4
        SHRI             R7, R1, 16   # 0x2fe8
        C_ADD            R6, R7   # 0x2fec
        C_OR             R6, R10   # 0x2fee
        SETP_LT_NPI      P0, R0, R9, 1   # 0x2ff0
        BRA_PRED         0, L315a   # 0x2ff4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2ff8
        BRA_PRED         0, L315a   # 0x2ffc
L3000:  SETP_NE_NPI      P0, R0, R8, 0   # 0x3000
        BRA_PRED         4, L30ce   # 0x3004
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x3008
        BRA_PRED         0, L30aa   # 0x300c
        SHLI             R6, R1, 16   # 0x3010
        AND              R7, R6, R13, R0   # 0x3014
        ADD              R10, R6, R13, R0   # 0x3018
        C_OR             R6, R13   # 0x301c
        C_ANDN           R6, R10   # 0x301e
        C_OR             R6, R7   # 0x3020
        SHRI             R6, R6, 31   # 0x3022
        SHRI             R7, R1, 16   # 0x3026
        C_ADD            R6, R7   # 0x302a
        C_OR             R6, R10   # 0x302c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x302e
        BRA_PRED         4, L30aa   # 0x3032
        LD_GLOBAL_IDX    R6, R5, R14, 0, 8   # 0x3036
        LD_GLOBAL_IDX    R7, R5, R14, 0, 12   # 0x303a
        SHLI             R7, R7, 16   # 0x303e
        SHRI             R10, R6, 16   # 0x3042
        C_OR             R7, R10   # 0x3046
        LD_GLOBAL_IDX    R10, R1, R13, 0, 8   # 0x3048
        LD_GLOBAL_IDX    R11, R1, R13, 0, 12   # 0x304c
        C_AND            R6, R0   # 0x3050
        SZ_GLOBAL_LD_U8  R12, R7, R6, 0, 1   # 0x3052
        SZ_GLOBAL_ST_8   R12, R7, R6, 0, 0   # 0x3056
        SHLI             R11, R11, 16   # 0x305a
        SHRI             R12, R10, 16   # 0x305e
        C_OR             R11, R12   # 0x3062
        C_AND            R10, R0   # 0x3064
        SZ_GLOBAL_LD_U8  R12, R11, R10, 0, 1   # 0x3066
        SZ_GLOBAL_ST_8   R12, R11, R10, 0, 0   # 0x306a
        SZ_GLOBAL_LD_U16 R6, R7, R6, 0, 2   # 0x306e
        SZ_GLOBAL_LD_U16 R7, R11, R10, 0, 2   # 0x3072
        SHLI             R7, R7, 16   # 0x3076
        SRAI             R7, R7, 16   # 0x307a
        SHLI             R6, R6, 16   # 0x307e
        SRAI             R6, R6, 16   # 0x3082
        SETP_LT_NP       P0, R0, R7, R6   # 0x3086
        BRA_PRED         4, L30aa   # 0x308a
        LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x308e
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x3092
        SHLI             R7, R7, 16   # 0x3096
        SHRI             R10, R6, 16   # 0x309a
        OR               R12, R7, R10, R0   # 0x309e
        C_MOV            R7, R13   # 0x30a2
        AND              R13, R6, R0, R0   # 0x30a4
        C_BRA            L30ec   # 0x30a8
L30aa:  LD_GLOBAL_IDX    R6, R5, R14, 0, 0   # 0x30aa
        LD_GLOBAL_IDX    R7, R5, R14, 0, 4   # 0x30ae
        SHLI             R7, R7, 16   # 0x30b2
        SHRI             R10, R6, 16   # 0x30b6
        OR               R11, R7, R10, R0   # 0x30ba
        AND              R10, R6, R0, R0   # 0x30be
        ADDI             R8, R8, -1   # 0x30c2
        C_MOV            R12, R1   # 0x30c6
        C_MOV            R6, R5   # 0x30c8
        C_MOV            R7, R14   # 0x30ca
        C_BRA            L30f6   # 0x30cc
L30ce:  LD_GLOBAL_IDX    R6, R1, R13, 0, 0   # 0x30ce
        LD_GLOBAL_IDX    R7, R1, R13, 0, 4   # 0x30d2
        SHLI             R7, R7, 16   # 0x30d6
        SHRI             R8, R6, 16   # 0x30da
        OR               R12, R7, R8, R0   # 0x30de
        C_MOV            R7, R13   # 0x30e2
        AND              R13, R6, R0, R0   # 0x30e4
        MOVI             R8, 0   # 0x30e8
L30ec:  ADDI             R9, R9, -1   # 0x30ec
        C_MOV            R11, R5   # 0x30f0
        C_MOV            R10, R14   # 0x30f2
        C_MOV            R6, R1   # 0x30f4
L30f6:  SHLI             R5, R2, 16   # 0x30f6
        AND              R14, R5, R4, R0   # 0x30fa
        ADD              R1, R5, R4, R0   # 0x30fe
        C_OR             R5, R4   # 0x3102
        C_ANDN           R5, R1   # 0x3104
        C_OR             R5, R14   # 0x3106
        SHRI             R5, R5, 31   # 0x3108
        SHRI             R14, R2, 16   # 0x310c
        C_ADD            R5, R14   # 0x3110
        C_OR             R1, R5   # 0x3112
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x3114
        BRA_PRED         4, L3126   # 0x3118
        ST_LOCAL         R6, 96   # 0x311c
        ST_LOCAL         R7, 100   # 0x3120
        C_BRA            L314c   # 0x3124
L3126:  SHLI             R1, R6, 16   # 0x3126
        ADD              R5, R1, R7, R0   # 0x312a
        ST_GLOBAL_IDX    R5, R2, R4, 0, 0   # 0x312e
        OR               R14, R1, R7, R0   # 0x3132
        ANDN             R5, R14, R5, R0   # 0x3136
        C_AND            R1, R7   # 0x313a
        C_OR             R1, R5   # 0x313c
        SHRI             R1, R1, 31   # 0x313e
        SHRI             R5, R6, 16   # 0x3142
        C_ADD            R1, R5   # 0x3146
        ST_GLOBAL_IDX    R1, R2, R4, 0, 4   # 0x3148
L314c:  C_MOV            R5, R11   # 0x314c
        C_MOV            R14, R10   # 0x314e
        C_MOV            R1, R12   # 0x3150
        C_MOV            R2, R6   # 0x3152
        C_MOV            R4, R7   # 0x3154
        BRA              L2fca   # 0x3156
L315a:  SETP_EQ_NPI      P0, R0, R6, 0   # 0x315a
        LD_LOCAL         R9, 112   # 0x315e
        LD_LOCAL         R6, 108   # 0x3162
        BRA_PRED         4, L2f5e   # 0x3166
        ST_GLOBAL_IDX    R3, R2, R4, 0, 4   # 0x316a
        ST_GLOBAL_IDX    R3, R2, R4, 0, 0   # 0x316e
        C_SHLI           R9, 1   # 0x3172
        LD_LOCAL         R1, 104   # 0x3174
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3178
        LD_LOCAL         R4, 96   # 0x317c
        C_MOV            R1, R4   # 0x3180
        LD_LOCAL         R5, 100   # 0x3182
        C_MOV            R13, R5   # 0x3186
        BRA_PRED         0, L2f42   # 0x3188
        LD_GLOBAL_IDX    R1, R4, R5, 0, 4   # 0x318c
        LD_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x3190
        MOVI             R7, 65535   # 0x3194
        AND              R2, R1, R7, R0   # 0x3198
        C_OR             R2, R0   # 0x319c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x319e
        BRA_PRED         0, L320e   # 0x31a2
        SHRI             R2, R0, 16   # 0x31a6
        SHLI             R1, R1, 16   # 0x31aa
        OR               R8, R1, R2, R0   # 0x31ae
        AND              R9, R0, R7, R0   # 0x31b2
        LD_GLOBAL_IDX    R0, R4, R5, 0, 8   # 0x31b6
        LD_GLOBAL_IDX    R1, R4, R5, 0, 12   # 0x31ba
        SHLI             R1, R1, 16   # 0x31be
        SHRI             R2, R0, 16   # 0x31c2
        C_OR             R1, R2   # 0x31c6
        C_AND            R0, R7   # 0x31c8
        SZ_GLOBAL_LD_S16 R6, R1, R0, 0, 0   # 0x31ca
        LD_LOCAL         R1, 160   # 0x31ce
L31d2:  AND              R2, R1, R7, R0   # 0x31d2
        C_MOV            R1, R6   # 0x31d6
        CALL             R14, 127676   # 0x31d8
        MOVI             R15, 2   # 0x31dc
        LD_GLOBAL        R15, R15, 24   # 0x31e0
        SRD              R3, 3   # 0x31e4
        C_ADD            R15, R3   # 0x31e6
        LD_GLOBAL_IDX    R0, R8, R9, 0, 4   # 0x31e8
        LD_GLOBAL_IDX    R4, R8, R9, 0, 0   # 0x31ec
        SHRI             R2, R4, 16   # 0x31f0
        SHLI             R3, R0, 16   # 0x31f4
        OR               R8, R3, R2, R0   # 0x31f8
        C_AND            R0, R7   # 0x31fc
        C_OR             R0, R4   # 0x31fe
        AND              R9, R4, R7, R0   # 0x3200
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3204
        BRA_PRED         0, L31d2   # 0x3208
        C_BRA            L3212   # 0x320c
L320e:  LD_LOCAL         R1, 160   # 0x320e
L3212:  LD_LOCAL         R14, 168   # 0x3212
        LD_LOCAL         R13, 196   # 0x3216
        LD_LOCAL         R12, 192   # 0x321a
        LD_LOCAL         R11, 188   # 0x321e
        LD_LOCAL         R10, 184   # 0x3222
        LD_LOCAL         R9, 180   # 0x3226
        LD_LOCAL         R8, 176   # 0x322a
        C_RET            224   # 0x322e
        MOVI             R15, 2   # 0x3230
        LD_GLOBAL        R15, R15, 24   # 0x3234
        SRD              R14, 3   # 0x3238
        C_ADD            R15, R14   # 0x323a
        MOVI             R0, 2   # 0x323c
        LD_GLOBAL        R1, R0, 44   # 0x3240
        ST_LOCAL         R1, 208   # 0x3244
        LD_GLOBAL        R1, R0, 40   # 0x3248
        ST_LOCAL         R1, 204   # 0x324c
        LD_GLOBAL        R1, R0, 48   # 0x3250
        LD_GLOBAL        R9, R0, 32   # 0x3254
        LD_GLOBAL        R0, R0, 36   # 0x3258
        MOVI             R2, 36   # 0x325c
        C_ADDI           R2, 4   # 0x3260
        MOVI             R8, 36   # 0x3262
        MOVI             R3, 102   # 0x3266
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x326a
        MOVI             R2, 2000   # 0x326e
        SRD              R11, 0   # 0x3272
        MADLO            R3, R11, R2, R0   # 0x3274
        ADDI             R2, R3, 1332   # 0x3278
        SHLI             R0, R9, 16   # 0x327c
        ADD              R4, R0, R2, R0   # 0x3280
        OR               R5, R0, R2, R0   # 0x3284
        C_ANDN           R5, R4   # 0x3288
        C_AND            R2, R0   # 0x328a
        OR               R10, R2, R5, R0   # 0x328c
        ADD              R5, R0, R3, R0   # 0x3290
        OR               R6, R0, R3, R0   # 0x3294
        C_ANDN           R6, R5   # 0x3298
        AND              R7, R0, R3, R0   # 0x329a
        C_OR             R6, R7   # 0x329e
        ADDI             R7, R8, 2   # 0x32a0
        MOVI             R12, 36   # 0x32a4
        MOVI             R8, 0   # 0x32a8
        SZ_GLOBAL_ST_16  R8, R15, R7, 0, 0   # 0x32ac
        MOVI             R7, 7   # 0x32b0
        ST_GLOBAL        R7, R15, 84   # 0x32b4
        ST_GLOBAL        R1, R15, 80   # 0x32b8
        ST_GLOBAL        R5, R15, 52   # 0x32bc
        ST_GLOBAL        R5, R15, 44   # 0x32c0
        ST_GLOBAL        R4, R15, 68   # 0x32c4
        ADDI             R2, R3, 666   # 0x32c8
        ADD              R1, R0, R2, R0   # 0x32cc
        OR               R4, R0, R2, R0   # 0x32d0
        C_MOV            R7, R2   # 0x32d4
        ST_LOCAL         R7, 212   # 0x32d6
        C_ANDN           R4, R1   # 0x32da
        ST_GLOBAL        R1, R15, 60   # 0x32dc
        SHRI             R1, R6, 31   # 0x32e0
        C_MOV            R2, R9   # 0x32e4
        ST_LOCAL         R2, 216   # 0x32e6
        SHRI             R5, R2, 16   # 0x32ea
        C_ADD            R1, R5   # 0x32ee
        ST_GLOBAL        R1, R15, 56   # 0x32f0
        ST_GLOBAL        R1, R15, 48   # 0x32f4
        SHRI             R1, R10, 31   # 0x32f8
        C_ADD            R1, R5   # 0x32fc
        ST_GLOBAL        R1, R15, 72   # 0x32fe
        C_AND            R0, R7   # 0x3302
        C_OR             R0, R4   # 0x3304
        SHRI             R0, R0, 31   # 0x3306
        C_ADD            R0, R5   # 0x330a
        ST_GLOBAL        R0, R15, 64   # 0x330c
        C_MOV            R4, R11   # 0x3310
        ST_LOCAL         R4, 200   # 0x3312
        SZ_GLOBAL_ST_16  R4, R15, R12, 0, 0   # 0x3316
        MOVI             R0, 666   # 0x331a
        ST_GLOBAL        R0, R15, 76   # 0x331e
        MOVI             R1, 666   # 0x3322
        CALL             R14, 124523   # 0x3326
        MOVI             R15, 2   # 0x332a
        LD_GLOBAL        R15, R15, 24   # 0x332e
        SRD              R3, 3   # 0x3332
        C_ADD            R15, R3   # 0x3334
        SHLI             R0, R1, 16   # 0x3336
        ADD              R3, R0, R2, R0   # 0x333a
        OR               R4, R0, R2, R0   # 0x333e
        C_ANDN           R4, R3   # 0x3342
        ST_GLOBAL        R3, R15, 92   # 0x3344
        C_AND            R0, R2   # 0x3348
        C_OR             R0, R4   # 0x334a
        SHRI             R0, R0, 31   # 0x334c
        SHRI             R1, R1, 16   # 0x3350
        C_ADD            R0, R1   # 0x3354
        ST_GLOBAL        R0, R15, 96   # 0x3356
        LD_LOCAL         R0, 200   # 0x335a
        SHLI             R0, R0, 16   # 0x335e
        SRAI             R4, R0, 16   # 0x3362
        MOVI             R0, 36   # 0x3366
        ADDI             R6, R0, 64   # 0x336a
        MOVI             R1, 666   # 0x336e
        LD_LOCAL         R2, 216   # 0x3372
        LD_LOCAL         R3, 212   # 0x3376
        C_MOV            R5, R15   # 0x337a
        CALL             R14, 125460   # 0x337c
        MOVI             R15, 2   # 0x3380
        LD_GLOBAL        R15, R15, 24   # 0x3384
        SRD              R3, 3   # 0x3388
        C_ADD            R15, R3   # 0x338a
        MOVI             R0, 36   # 0x338c
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3390
        MOVI             R1, 65535   # 0x3394
        LD_GLOBAL        R0, R15, 68   # 0x3398
        AND              R4, R0, R1, R0   # 0x339c
        SHRI             R0, R0, 16   # 0x33a0
        LD_GLOBAL        R1, R15, 72   # 0x33a4
        SHLI             R1, R1, 16   # 0x33a8
        OR               R3, R1, R0, R0   # 0x33ac
        LD_GLOBAL        R1, R15, 76   # 0x33b0
        CALL             R14, 125754   # 0x33b4
        MOVI             R15, 2   # 0x33b8
        LD_GLOBAL        R15, R15, 24   # 0x33bc
        SRD              R3, 3   # 0x33c0
        C_ADD            R15, R3   # 0x33c2
        MOVI             R5, 0   # 0x33c4
        ST_GLOBAL        R5, R15, 136   # 0x33c8
        ST_GLOBAL        R5, R15, 132   # 0x33cc
        LD_GLOBAL        R0, R15, 80   # 0x33d0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x33d4
        MOVI             R2, 0   # 0x33d8
        MOVI             R0, 0   # 0x33dc
        MOVI             R1, 0   # 0x33e0
        BRA_PRED         0, L351a   # 0x33e4
        MOVI             R8, 1   # 0x33e8
        C_MOV            R1, R15   # 0x33ec
        MOVI             R2, 36   # 0x33ee
        MOVI             R3, 1   # 0x33f2
        CALL             R14, 129075   # 0x33f6
        MOVI             R15, 2   # 0x33fa
        LD_GLOBAL        R15, R15, 24   # 0x33fe
        SRD              R3, 3   # 0x3402
        C_ADD            R15, R3   # 0x3404
        MOVI             R11, 65535   # 0x3406
        C_AND            R1, R11   # 0x340a
        MOVI             R10, 36   # 0x340c
        ADDI             R9, R10, 96   # 0x3410
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3414
        CALL             R14, 128861   # 0x3418
        MOVI             R15, 2   # 0x341c
        LD_GLOBAL        R15, R15, 24   # 0x3420
        SRD              R3, 3   # 0x3424
        C_ADD            R15, R3   # 0x3426
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3428
        C_MOV            R1, R15   # 0x342c
        MOVI             R2, 36   # 0x342e
        MOVI             R3, 65535   # 0x3432
        CALL             R14, 129043   # 0x3436
        MOVI             R15, 2   # 0x343a
        LD_GLOBAL        R15, R15, 24   # 0x343e
        SRD              R3, 3   # 0x3442
        C_ADD            R15, R3   # 0x3444
        C_AND            R1, R11   # 0x3446
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3448
        CALL             R14, 128835   # 0x344c
        MOVI             R15, 2   # 0x3450
        LD_GLOBAL        R15, R15, 24   # 0x3454
        SRD              R3, 3   # 0x3458
        C_ADD            R15, R3   # 0x345a
        C_MOV            R0, R1   # 0x345c
        ADDI             R1, R10, 98   # 0x345e
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x3462
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x3466
        LD_GLOBAL        R1, R15, 80   # 0x346a
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x346e
        C_MOV            R1, R0   # 0x3472
        BRA_PRED         0, L3506   # 0x3474
        MOVI             R0, 36   # 0x3478
        MOVI             R9, 65535   # 0x347c
        ADDI             R10, R0, 96   # 0x3480
L3484:  C_MOV            R1, R15   # 0x3484
        MOVI             R2, 36   # 0x3486
        MOVI             R3, 1   # 0x348a
        CALL             R14, 128999   # 0x348e
        MOVI             R15, 2   # 0x3492
        LD_GLOBAL        R15, R15, 24   # 0x3496
        SRD              R3, 3   # 0x349a
        C_ADD            R15, R3   # 0x349c
        C_AND            R1, R9   # 0x349e
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x34a0
        CALL             R14, 128791   # 0x34a4
        MOVI             R15, 2   # 0x34a8
        LD_GLOBAL        R15, R15, 24   # 0x34ac
        SRD              R3, 3   # 0x34b0
        C_ADD            R15, R3   # 0x34b2
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x34b4
        C_MOV            R1, R15   # 0x34b8
        MOVI             R2, 36   # 0x34ba
        MOVI             R3, 65535   # 0x34be
        CALL             R14, 128973   # 0x34c2
        MOVI             R15, 2   # 0x34c6
        LD_GLOBAL        R15, R15, 24   # 0x34ca
        SRD              R3, 3   # 0x34ce
        C_ADD            R15, R3   # 0x34d0
        C_AND            R1, R9   # 0x34d2
        SZ_GLOBAL_LD_U16 R2, R15, R10, 0, 0   # 0x34d4
        CALL             R14, 128765   # 0x34d8
        MOVI             R15, 2   # 0x34dc
        LD_GLOBAL        R15, R15, 24   # 0x34e0
        SRD              R3, 3   # 0x34e4
        C_ADD            R15, R3   # 0x34e6
        SZ_GLOBAL_ST_16  R1, R15, R10, 0, 0   # 0x34e8
        C_ADDI           R8, 1   # 0x34ec
        LD_GLOBAL        R0, R15, 80   # 0x34ee
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x34f2
        BRA_PRED         0, L3484   # 0x34f6
        MOVI             R0, 36   # 0x34fa
        ADDI             R0, R0, 98   # 0x34fe
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x3502
L3506:  MOVI             R2, 36   # 0x3506
        ADDI             R3, R2, 102   # 0x350a
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x350e
        ADDI             R2, R2, 100   # 0x3512
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x3516
L351a:  LD_LOCAL         R4, 200   # 0x351a
        C_SHLI           R4, 3   # 0x351e
        LD_LOCAL         R3, 208   # 0x3520
        C_ADD            R3, R4   # 0x3524
        LD_LOCAL         R4, 204   # 0x3526
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x352a
        ADDI             R1, R3, 2   # 0x352e
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x3532
        ADDI             R0, R3, 4   # 0x3536
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x353a
        ADDI             R0, R3, 6   # 0x353e
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x3542
        C_EXIT           0   # 0x3546

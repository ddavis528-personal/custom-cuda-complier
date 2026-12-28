# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x39e0.
        ANDI             R7, R6, 511   # 0x0000
        MOVI             R8, 24   # 0x0004
        ADDI48           R15, R2, 23176   # 0x0008
L000e:  MADLO            R9, R7, R8, R2   # 0x000e
        LD_GLOBAL_IDX    R10, R1, R9, 0, 12   # 0x0012
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0016
        BRA_PRED         0, L0070   # 0x001a
        LD_GLOBAL_IDX    R10, R1, R9, 0, 0   # 0x001e
        SETP_NE_NP       P0, R0, R10, R6   # 0x0022
        BRA_PRED         0, L0086   # 0x0026
        LD_GLOBAL_IDX    R10, R1, R9, 0, 8   # 0x002a
        SETP_NE_NP       P0, R0, R10, R5   # 0x002e
        BRA_PRED         0, L0086   # 0x0032
        SETP_LT_NPI      P0, R0, R5, 1   # 0x0036
        LD_GLOBAL_IDX    R9, R1, R9, 0, 4   # 0x003a
        BRA_PRED         0, L0076   # 0x003e
        ADD              R10, R15, R9, R0   # 0x0042
        MOVI             R9, 0   # 0x0046
L004a:  ADD              R11, R10, R9, R0   # 0x004a
        SZ_GLOBAL_LD_U8  R11, R1, R11, 0, 0   # 0x004e
        ADD              R12, R4, R9, R0   # 0x0052
        SZ_GLOBAL_LD_U8  R12, R3, R12, 0, 0   # 0x0056
        SETP_NE_NP       P0, R0, R11, R12   # 0x005a
        BRA_PRED         0, L007a   # 0x005e
        C_ADDI           R9, 1   # 0x0062
        SETP_NE_NP       P0, R0, R5, R9   # 0x0064
        BRA_PRED         0, L004a   # 0x0068
        C_MOV            R9, R5   # 0x006c
        C_BRA            L007a   # 0x006e
L0070:  MOVI             R9, 2   # 0x0070
        C_BRA            L0094   # 0x0074
L0076:  MOVI             R9, 0   # 0x0076
L007a:  SETP_EQ_NP       P0, R0, R9, R5   # 0x007a
        MOVI             R9, 1   # 0x007e
        BRA_PRED         0, L0092   # 0x0082
L0086:  C_ADDI           R7, 1   # 0x0086
        MOVI             R9, 0   # 0x0088
        ANDI             R7, R7, 511   # 0x008c
        C_BRA            L0094   # 0x0090
L0092:  C_MOV            R0, R7   # 0x0092
L0094:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x0094
        BRA_PRED         0, L000e   # 0x0098
        SETP_NE_NPI      P0, R0, R9, 2   # 0x009c
        BRA_PRED         0, L01ae   # 0x00a0
        ADDI48           R15, R2, 27276   # 0x00a4
        MOVI             R0, 383   # 0x00aa
        LD_GLOBAL_IDX    R8, R1, R15, 0, 0   # 0x00ae
        SETP_LT_NP       P0, R0, R0, R8   # 0x00b2
        BRA_PRED         0, L00d4   # 0x00b6
        ADDI48           R0, R2, 27272   # 0x00ba
        MOVI             R11, 4097   # 0x00c0
        LD_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x00c4
        ADD              R10, R9, R5, R0   # 0x00c8
        SETP_LT_NP       P0, R0, R10, R11   # 0x00cc
        BRA_PRED         0, L00e0   # 0x00d0
L00d4:  ADDI48           R15, R2, 27324   # 0x00d4
        MOVI             R7, 0   # 0x00da
        C_BRA            L01a0   # 0x00de
L00e0:  SETP_LT_NPI      P0, R0, R5, 1   # 0x00e0
        MOVI             R10, 24   # 0x00e4
        MADLO            R10, R7, R10, R2   # 0x00e8
        ST_GLOBAL_IDX    R6, R1, R10, 0, 0   # 0x00ec
        MOVI             R6, 1   # 0x00f0
        ST_GLOBAL_IDX    R5, R1, R10, 0, 8   # 0x00f4
        ST_GLOBAL_IDX    R9, R1, R10, 0, 4   # 0x00f8
        ST_GLOBAL_IDX    R6, R1, R10, 0, 12   # 0x00fc
        MOVI             R6, 0   # 0x0100
        ST_GLOBAL_IDX    R6, R1, R10, 0, 16   # 0x0104
        ST_GLOBAL_IDX    R6, R1, R10, 0, 20   # 0x0108
        BRA_PRED         0, L01a4   # 0x010c
        ANDI             R15, R5, 1   # 0x0110
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x0114
        MOVI             R6, 0   # 0x0118
        BRA_PRED         0, L0172   # 0x011c
        MOVI48           R8, 2147483646   # 0x0120
        C_AND            R5, R8   # 0x0126
L0128:  LD_GLOBAL_IDX    R8, R1, R0, 0, 0   # 0x0128
        ADD              R10, R6, R4, R0   # 0x012c
        SZ_GLOBAL_LD_U8  R11, R3, R10, 0, 0   # 0x0130
        C_ADDI           R6, 2   # 0x0134
        ADDI             R9, R8, 1   # 0x0136
        C_ADD            R8, R2   # 0x013a
        ADDI48           R8, R8, 23176   # 0x013c
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0142
        SZ_GLOBAL_ST_8   R11, R1, R8, 0, 0   # 0x0146
        ADDI             R8, R10, 1   # 0x014a
        LD_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x014e
        SZ_GLOBAL_LD_U8  R8, R3, R8, 0, 0   # 0x0152
        ADDI             R10, R9, 1   # 0x0156
        C_ADD            R9, R2   # 0x015a
        ADDI48           R9, R9, 23176   # 0x015c
        ST_GLOBAL_IDX    R10, R1, R0, 0, 0   # 0x0162
        SZ_GLOBAL_ST_8   R8, R1, R9, 0, 0   # 0x0166
        SETP_NE_NP       P0, R0, R5, R6   # 0x016a
        BRA_PRED         0, L0128   # 0x016e
L0172:  SETP_EQ_NPI      P0, R0, R15, 0   # 0x0172
        ADDI48           R15, R2, 27276   # 0x0176
        BRA_PRED         0, L01a0   # 0x017c
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0180
        C_ADD            R4, R6   # 0x0184
        SZ_GLOBAL_LD_U8  R3, R3, R4, 0, 0   # 0x0186
        ADDI             R6, R5, 1   # 0x018a
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x018e
        ADD              R0, R2, R5, R0   # 0x0192
        ADDI48           R0, R0, 23176   # 0x0196
        SZ_GLOBAL_ST_8   R3, R1, R0, 0, 0   # 0x019c
L01a0:  LD_GLOBAL_IDX    R8, R1, R15, 0, 0   # 0x01a0
L01a4:  ADDI             R0, R8, 1   # 0x01a4
        ST_GLOBAL_IDX    R0, R1, R15, 0, 0   # 0x01a8
        C_MOV            R0, R7   # 0x01ac
L01ae:  C_MOV            R1, R0   # 0x01ae
        C_RET            224   # 0x01b0
        ADDI48           R0, R2, 27304   # 0x01b2
        PMOV_IMM         P0, 0   # 0x01b8
        PMOV_IMM         P1, 4294967295   # 0x01be
        ADDI48           R3, R2, 27308   # 0x01c4
        ADDI48           R9, R2, 27344   # 0x01ca
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x01d0
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x01d4
        LD_GLOBAL_IDX    R13, R1, R9, 0, 0   # 0x01d8
        SHRI             R4, R0, 16   # 0x01dc
        SHLI             R3, R3, 16   # 0x01e0
        C_OR             R3, R4   # 0x01e4
        MOVI             R4, 65535   # 0x01e6
        AND              R10, R0, R4, R0   # 0x01ea
        ADDI48           R4, R2, 27316   # 0x01ee
        MOVI             R0, 12   # 0x01f4
L01f8:  ADD              R7, R10, R13, R0   # 0x01f8
        SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 0   # 0x01fc
        SETP_LT_NP       P2, R0, R0, R6   # 0x0200
        BRA_PRED         6, L024c   # 0x0204
        SETP_EQ_NPI      P2, R0, R6, 13   # 0x0208
        BRA_PRED         2, L0254   # 0x020c
        SETP_EQ_NPI      P2, R0, R6, 47   # 0x0210
        BRA_PRED         2, L0222   # 0x0214
        SETP_NE_NPI      P2, R0, R6, 32   # 0x0218
        BRA_PRED         2, L0274   # 0x021c
        C_BRA            L0254   # 0x0220
L0222:  SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 1   # 0x0222
        SETP_NE_NPI      P2, R0, R6, 47   # 0x0226
        BRA_PRED         2, L0274   # 0x022a
        C_ADDI           R13, 2   # 0x022e
L0230:  ADD              R6, R10, R13, R0   # 0x0230
        SZ_GLOBAL_LD_U8  R6, R3, R6, 0, 0   # 0x0234
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x0238
        BRA_PRED         2, L026c   # 0x023c
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x0240
        BRA_PRED         2, L026c   # 0x0244
        C_ADDI           R13, 1   # 0x0248
        C_BRA            L0230   # 0x024a
L024c:  SETP_EQ_NPI      P2, R0, R6, 9   # 0x024c
        BRA_PRED         6, L0258   # 0x0250
L0254:  C_ADDI           R13, 1   # 0x0254
        C_BRA            L026c   # 0x0256
L0258:  SETP_EQ_NPI      P2, R0, R6, 10   # 0x0258
        BRA_PRED         6, L0274   # 0x025c
        LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0260
        C_ADDI           R13, 1   # 0x0264
        C_ADDI           R6, 1   # 0x0266
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0268
L026c:  POR              P2, 1, 1   # 0x026c
        BRA_PRED         6, L027c   # 0x026e
        C_BRA            L027a   # 0x0272
L0274:  POR              P2, 0, 0   # 0x0274
        BRA_PRED         6, L027c   # 0x0276
L027a:  C_BRA            L01f8   # 0x027a
L027c:  ADD              R4, R10, R13, R0   # 0x027c
        SZ_GLOBAL_LD_U8  R7, R3, R4, 0, 0   # 0x0280
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0284
        MOVI             R0, 0   # 0x0288
        BRA_PRED         0, L0326   # 0x028c
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x0290
        BRA_PRED         0, L032e   # 0x0294
        SHLI             R6, R7, 24   # 0x0298
        SRAI             R6, R6, 24   # 0x029c
        ORI              R15, R6, 32   # 0x02a0
        ADDI             R15, R15, -123   # 0x02a4
        SETP_LT_U_NPI    P0, R0, R15, -26   # 0x02a8
        BRA_PRED         4, L032e   # 0x02ac
        ADDI             R15, R6, -58   # 0x02b0
        SETP_LT_U_NPI    P0, R0, R15, -10   # 0x02b4
        BRA_PRED         4, L03dc   # 0x02b8
        ADDI             R4, R13, 1   # 0x02bc
        MOVI             R6, 46   # 0x02c0
        ADD              R5, R10, R4, R0   # 0x02c4
        SZ_GLOBAL_LD_U8  R5, R3, R5, 0, 0   # 0x02c8
        SETP_LT_NP       P0, R0, R6, R7   # 0x02cc
        MOVI             R3, 19   # 0x02d0
        BRA_PRED         4, L0472   # 0x02d4
        MOVI             R6, 93   # 0x02d8
        SETP_LT_NP       P0, R0, R6, R7   # 0x02dc
        BRA_PRED         0, L04aa   # 0x02e0
        MOVI             R6, 59   # 0x02e4
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e8
        BRA_PRED         4, L0522   # 0x02ec
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02f0
        BRA_PRED         0, L0590   # 0x02f4
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f8
        BRA_PRED         0, L0576   # 0x02fc
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x0300
        BRA_PRED         4, L05d0   # 0x0304
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0308
        BRA_PRED         0, L05dc   # 0x030c
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0310
        MOVI             R3, 29   # 0x0314
        BRA_PRED         0, L05d0   # 0x0318
        C_ADDI           R13, 2   # 0x031c
        MOVI             R3, 32   # 0x031e
        BRA              L05e2   # 0x0322
L0326:  MOVI             R3, 0   # 0x0326
        BRA              L05e2   # 0x032a
L032e:  ST_LOCAL         R9, 20   # 0x032e
        ST_LOCAL         R14, 16   # 0x0332
        MOVI48           R6, 2166136261   # 0x0336
        MOVI             R5, 0   # 0x033c
        MOVI48           R0, 16777619   # 0x0340
        MOVI48           R14, 4294967269   # 0x0346
        MOVI48           R15, 4294967285   # 0x034c
L0352:  ADD              R8, R13, R5, R0   # 0x0352
        ANDI             R7, R7, 255   # 0x0356
        C_ADDI           R5, 1   # 0x035a
        C_ADD            R8, R10   # 0x035c
        C_XOR            R6, R7   # 0x035e
        ADDI             R7, R8, 1   # 0x0360
        C_MUL_LO         R6, R0   # 0x0364
        SZ_GLOBAL_LD_U8  R7, R3, R7, 0, 0   # 0x0366
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x036a
        BRA_PRED         0, L0396   # 0x036e
        SHLI             R8, R7, 24   # 0x0372
        SRAI             R8, R8, 24   # 0x0376
        ORI              R9, R8, 32   # 0x037a
        ADDI             R9, R9, -123   # 0x037e
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x0382
        BRA_PRED         0, L0396   # 0x0386
        ADDI             R8, R8, -58   # 0x038a
        SETP_LT_U_NP     P0, R0, R15, R8   # 0x038e
        BRA_PRED         4, L0398   # 0x0392
L0396:  C_BRA            L0352   # 0x0396
L0398:  ST_LOCAL         R1, 12   # 0x0398
        LD_LOCAL         R1, 12   # 0x039c
        ST_LOCAL         R5, 24   # 0x03a0
        CALL             R14, 130604   # 0x03a4
        C_MOV            R0, R1   # 0x03a8
        LD_LOCAL         R1, 12   # 0x03aa
        MOVI             R3, 24   # 0x03ae
        MADLO            R4, R0, R3, R2   # 0x03b2
        LD_GLOBAL_IDX    R3, R1, R4, 0, 12   # 0x03b6
        SETP_NE_NPI      P0, R0, R3, 2   # 0x03ba
        LD_LOCAL         R3, 24   # 0x03be
        C_ADD            R13, R3   # 0x03c2
        MOVI             R3, 2   # 0x03c4
        BRA_PRED         0, L03d0   # 0x03c8
        LD_GLOBAL_IDX    R3, R1, R4, 0, 16   # 0x03cc
L03d0:  LD_LOCAL         R14, 16   # 0x03d0
        LD_LOCAL         R9, 20   # 0x03d4
        BRA              L05e2   # 0x03d8
L03dc:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03dc
        BRA_PRED         0, L0440   # 0x03e0
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e4
        ANDI             R0, R0, 223   # 0x03e8
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03ec
        BRA_PRED         0, L0440   # 0x03f0
        C_ADDI           R13, 1   # 0x03f4
        MOVI             R0, 0   # 0x03f6
        MOVI             R4, 9   # 0x03fa
L03fe:  C_ADDI           R13, 1   # 0x03fe
        ADD              R6, R10, R13, R0   # 0x0400
        SZ_GLOBAL_LD_S8  R6, R3, R6, 0, 0   # 0x0404
        ADDI             R7, R6, -48   # 0x0408
        ORI              R6, R6, 32   # 0x040c
        SETP_LT_U_NPI    P0, R0, R7, 10   # 0x0410
        SETP_LT_U_NP     P1, R0, R4, R7   # 0x0414
        ADDI             R15, R6, -97   # 0x0418
        SETP_LT_U_NPI    P2, R0, R15, 6   # 0x041c
        SHLI             R15, R0, 4   # 0x0420
        C_MOV            R8, R0   # 0x0424
        C_ADD            R6, R15   # 0x0426
        OR               R0, R7, R15, R0   # 0x0428
        POR              P0, 0, 2   # 0x042c
        ADDI             R6, R6, -87   # 0x042e
        MOV_P            R8, 2, R6, R0, R0   # 0x0432
        MOV_P            R0, 1, R8, R0, R0   # 0x0436
        BRA_PRED         0, L03fe   # 0x043a
        C_BRA            L046a   # 0x043e
L0440:  ADDI             R7, R6, -48   # 0x0440
        MOVI             R0, 0   # 0x0444
        MOVI             R4, 10   # 0x0448
        MOVI             R6, 9   # 0x044c
L0450:  C_ADDI           R13, 1   # 0x0450
        MADLO            R0, R0, R4, R7   # 0x0452
        ADD              R7, R10, R13, R0   # 0x0456
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x045a
        ADDI             R7, R7, -48   # 0x045e
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0462
        BRA_PRED         4, L0450   # 0x0466
L046a:  MOVI             R3, 1   # 0x046a
        BRA              L05e2   # 0x046e
L0472:  MOVI             R6, 40   # 0x0472
        SETP_LT_NP       P0, R0, R6, R7   # 0x0476
        BRA_PRED         4, L04d4   # 0x047a
        MOVI             R5, 42   # 0x047e
        SETP_LT_NP       P0, R0, R5, R7   # 0x0482
        BRA_PRED         4, L050c   # 0x0486
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x048a
        BRA_PRED         0, L0570   # 0x048e
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x0492
        BRA_PRED         0, L056a   # 0x0496
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x049a
        BRA_PRED         4, L05d0   # 0x049e
        MOVI             R3, 34   # 0x04a2
        BRA              L05d0   # 0x04a6
L04aa:  MOVI             R6, 123   # 0x04aa
        SETP_LT_NP       P0, R0, R6, R7   # 0x04ae
        BRA_PRED         4, L0538   # 0x04b2
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04b6
        BRA_PRED         0, L05ac   # 0x04ba
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04be
        BRA_PRED         0, L0584   # 0x04c2
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04c6
        BRA_PRED         4, L05d0   # 0x04ca
        MOVI             R3, 18   # 0x04ce
        C_BRA            L05d0   # 0x04d2
L04d4:  MOVI             R6, 37   # 0x04d4
        SETP_LT_NP       P0, R0, R6, R7   # 0x04d8
        BRA_PRED         0, L04f6   # 0x04dc
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x04e0
        BRA_PRED         0, L054e   # 0x04e4
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x04e8
        BRA_PRED         4, L05d0   # 0x04ec
        MOVI             R3, 37   # 0x04f0
        C_BRA            L05d0   # 0x04f4
L04f6:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x04f6
        BRA_PRED         0, L055c   # 0x04fa
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x04fe
        BRA_PRED         4, L05d0   # 0x0502
        MOVI             R3, 10   # 0x0506
        C_BRA            L05d0   # 0x050a
L050c:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x050c
        BRA_PRED         0, L058a   # 0x0510
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x0514
        BRA_PRED         4, L05d0   # 0x0518
        MOVI             R3, 35   # 0x051c
        C_BRA            L05d0   # 0x0520
L0522:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x0522
        BRA_PRED         0, L05c6   # 0x0526
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x052a
        BRA_PRED         4, L05d0   # 0x052e
        MOVI             R3, 15   # 0x0532
        C_BRA            L05d0   # 0x0536
L0538:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0538
        BRA_PRED         0, L05cc   # 0x053c
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x0540
        BRA_PRED         4, L05d0   # 0x0544
        MOVI             R3, 12   # 0x0548
        C_BRA            L05d0   # 0x054c
L054e:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x054e
        MOVI             R6, 26   # 0x0552
        MOVI             R3, 17   # 0x0556
        C_BRA            L05b8   # 0x055a
L055c:  SETP_EQ_NPI      P0, R0, R5, 38   # 0x055c
        MOVI             R6, 21   # 0x0560
        MOVI             R3, 24   # 0x0564
        C_BRA            L05b8   # 0x0568
L056a:  MOVI             R3, 14   # 0x056a
        C_BRA            L05d0   # 0x056e
L0570:  MOVI             R3, 33   # 0x0570
        C_BRA            L05d0   # 0x0574
L0576:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x0576
        MOVI             R6, 25   # 0x057a
        MOVI             R3, 16   # 0x057e
        C_BRA            L05b8   # 0x0582
L0584:  MOVI             R3, 13   # 0x0584
        C_BRA            L05d0   # 0x0588
L058a:  MOVI             R3, 11   # 0x058a
        C_BRA            L05d0   # 0x058e
L0590:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x0590
        BRA_PRED         0, L05d4   # 0x0594
        SETP_NE_NPI      P0, R0, R5, 60   # 0x0598
        MOVI             R3, 27   # 0x059c
        BRA_PRED         0, L05d0   # 0x05a0
        C_ADDI           R13, 2   # 0x05a4
        MOVI             R3, 31   # 0x05a6
        C_BRA            L05e2   # 0x05aa
L05ac:  SETP_EQ_NPI      P0, R0, R5, 124   # 0x05ac
        MOVI             R6, 20   # 0x05b0
        MOVI             R3, 22   # 0x05b4
L05b8:  ADDI             R5, R13, 2   # 0x05b8
        MOV_P            R3, 0, R6, R0, R0   # 0x05bc
        MOV_P            R4, 0, R5, R0, R0   # 0x05c0
        C_BRA            L05d0   # 0x05c4
L05c6:  MOVI             R3, 36   # 0x05c6
        C_BRA            L05d0   # 0x05ca
L05cc:  MOVI             R3, 23   # 0x05cc
L05d0:  C_MOV            R13, R4   # 0x05d0
        C_BRA            L05e2   # 0x05d2
L05d4:  C_ADDI           R13, 2   # 0x05d4
        MOVI             R3, 28   # 0x05d6
        C_BRA            L05e2   # 0x05da
L05dc:  C_ADDI           R13, 2   # 0x05dc
        MOVI             R3, 30   # 0x05de
L05e2:  ADDI48           R4, R2, 27336   # 0x05e2
        ST_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x05e8
        ADDI48           R3, R2, 27340   # 0x05ec
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x05f2
        ADDI48           R0, R2, 27320   # 0x05f6
        ST_GLOBAL_IDX    R13, R1, R9, 0, 0   # 0x05fc
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0600
        C_ADDI           R2, 1   # 0x0604
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0606
        C_RET            224   # 0x060a
        ADDI             R0, R3, 128   # 0x060c
        MOVI             R4, 255   # 0x0610
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0614
        ADDI48           R0, R2, 27360   # 0x0618
        MOVI             R4, 4095   # 0x061e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0622
        BRA_PRED         0, L0666   # 0x0626
        SETP_LT_NP       P0, R0, R4, R6   # 0x062a
        BRA_PRED         0, L06a8   # 0x062e
        ADDI48           R4, R2, 27352   # 0x0632
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0638
        ADDI48           R5, R2, 27356   # 0x063c
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0642
        SHRI             R7, R4, 16   # 0x0646
        SHLI             R5, R5, 16   # 0x064a
        C_OR             R5, R7   # 0x064e
        MOVI             R7, 65535   # 0x0650
        C_AND            R4, R7   # 0x0654
        C_ADD            R4, R6   # 0x0656
        MOVI             R6, 1   # 0x0658
        SZ_GLOBAL_ST_8   R6, R5, R4, 0, 0   # 0x065c
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0660
        C_BRA            L06b8   # 0x0664
L0666:  SETP_LT_NP       P0, R0, R4, R6   # 0x0666
        ADDI48           R4, R2, 27324   # 0x066a
        ADDI48           R5, R2, 27352   # 0x0670
        ADDI48           R2, R2, 27356   # 0x0676
        BRA_PRED         0, L06e0   # 0x067c
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x0680
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0684
        SHRI             R8, R7, 16   # 0x0688
        SHLI             R15, R15, 16   # 0x068c
        C_OR             R15, R8   # 0x0690
        MOVI             R8, 65535   # 0x0692
        C_AND            R7, R8   # 0x0696
        C_ADD            R6, R7   # 0x0698
        MOVI             R7, 2   # 0x069a
        SZ_GLOBAL_ST_8   R7, R15, R6, 0, 0   # 0x069e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06a2
        C_BRA            L06ea   # 0x06a6
L06a8:  ADDI48           R4, R2, 27324   # 0x06a8
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06ae
        C_ADDI           R5, 1   # 0x06b2
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06b4
L06b8:  ADDI             R7, R6, 1   # 0x06b8
        MOVI             R4, 4094   # 0x06bc
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x06c0
        SETP_LT_NP       P0, R0, R4, R6   # 0x06c4
        BRA_PRED         0, L0722   # 0x06c8
        ADDI48           R4, R2, 27352   # 0x06cc
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x06d2
        ADDI48           R2, R2, 27356   # 0x06d6
        BRA              L07e4   # 0x06dc
L06e0:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x06e0
        C_ADDI           R7, 1   # 0x06e4
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x06e6
L06ea:  ADDI             R7, R6, 1   # 0x06ea
        MOVI             R15, 4094   # 0x06ee
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x06f2
        SETP_LT_NP       P0, R0, R15, R6   # 0x06f6
        BRA_PRED         0, L0734   # 0x06fa
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x06fe
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0702
        SHRI             R8, R6, 16   # 0x0706
        SHLI             R15, R15, 16   # 0x070a
        C_OR             R15, R8   # 0x070e
        MOVI             R8, 65535   # 0x0710
        C_AND            R6, R8   # 0x0714
        C_ADD            R6, R7   # 0x0716
        SZ_GLOBAL_ST_8   R3, R15, R6, 0, 0   # 0x0718
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x071c
        C_BRA            L073e   # 0x0720
L0722:  ADDI48           R2, R2, 27324   # 0x0722
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0728
        C_ADDI           R3, 1   # 0x072c
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x072e
        C_BRA            L080e   # 0x0732
L0734:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0734
        C_ADDI           R6, 1   # 0x0738
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x073a
L073e:  ADDI             R6, R7, 1   # 0x073e
        MOVI             R15, 4094   # 0x0742
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0746
        SETP_LT_NP       P0, R0, R15, R7   # 0x074a
        BRA_PRED         0, L077a   # 0x074e
        LD_GLOBAL_IDX    R15, R1, R5, 0, 0   # 0x0752
        LD_GLOBAL_IDX    R8, R1, R2, 0, 0   # 0x0756
        SHRI             R7, R3, 8   # 0x075a
        SHRI             R9, R15, 16   # 0x075e
        SHLI             R8, R8, 16   # 0x0762
        C_OR             R8, R9   # 0x0766
        MOVI             R9, 65535   # 0x0768
        C_AND            R15, R9   # 0x076c
        C_ADD            R6, R15   # 0x076e
        SZ_GLOBAL_ST_8   R7, R8, R6, 0, 0   # 0x0770
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0774
        C_BRA            L0784   # 0x0778
L077a:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x077a
        C_ADDI           R7, 1   # 0x077e
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0780
L0784:  ADDI             R15, R6, 1   # 0x0784
        MOVI             R7, 4094   # 0x0788
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x078c
        SRAI             R3, R3, 16   # 0x0790
        SETP_LT_NP       P0, R0, R7, R6   # 0x0794
        BRA_PRED         0, L07c0   # 0x0798
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x079c
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07a0
        SHRI             R8, R6, 16   # 0x07a4
        SHLI             R7, R7, 16   # 0x07a8
        C_OR             R7, R8   # 0x07ac
        MOVI             R8, 65535   # 0x07ae
        C_AND            R6, R8   # 0x07b2
        C_ADD            R6, R15   # 0x07b4
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x07b6
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07ba
        C_BRA            L07ca   # 0x07be
L07c0:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07c0
        C_ADDI           R6, 1   # 0x07c4
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07c6
L07ca:  ADDI             R7, R15, 1   # 0x07ca
        MOVI             R6, 4094   # 0x07ce
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x07d2
        SETP_LT_NP       P0, R0, R6, R15   # 0x07d6
        BRA_PRED         0, L0804   # 0x07da
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x07de
        C_SHRI           R3, 8   # 0x07e2
L07e4:  LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x07e4
        SHRI             R5, R4, 16   # 0x07e8
        SHLI             R2, R2, 16   # 0x07ec
        C_OR             R2, R5   # 0x07f0
        MOVI             R5, 65535   # 0x07f2
        C_AND            R4, R5   # 0x07f6
        C_ADD            R4, R7   # 0x07f8
        SZ_GLOBAL_ST_8   R3, R2, R4, 0, 0   # 0x07fa
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x07fe
        C_BRA            L080e   # 0x0802
L0804:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0804
        C_ADDI           R2, 1   # 0x0808
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x080a
L080e:  ADDI             R2, R7, 1   # 0x080e
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0812
        C_RET            224   # 0x0816
        MOVI             R0, 1   # 0x0818
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x081c
        MOVI             R0, 29   # 0x0820
        SETP_LT_NP       P0, R0, R0, R1   # 0x0824
        BRA_PRED         0, L085a   # 0x0828
        MOVI             R0, 25   # 0x082c
        SETP_LT_NP       P0, R0, R0, R1   # 0x0830
        BRA_PRED         0, L088c   # 0x0834
        MOVI             R0, 23   # 0x0838
        SETP_LT_NP       P0, R0, R0, R1   # 0x083c
        BRA_PRED         0, L08d2   # 0x0840
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x0844
        BRA_PRED         0, L09a2   # 0x0848
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x084c
        BRA_PRED         4, L09f6   # 0x0850
        XOR              R1, R3, R2, R0   # 0x0854
        C_RET            224   # 0x0858
L085a:  MOVI             R0, 33   # 0x085a
        SETP_LT_NP       P0, R0, R0, R1   # 0x085e
        BRA_PRED         0, L08b0   # 0x0862
        MOVI             R0, 31   # 0x0866
        SETP_LT_NP       P0, R0, R0, R1   # 0x086a
        BRA_PRED         0, L08e8   # 0x086e
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x0872
        BRA_PRED         0, L09a8   # 0x0876
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x087a
        BRA_PRED         4, L09f6   # 0x087e
        ANDI             R0, R3, 31   # 0x0882
        SHL              R1, R2, R0, R0   # 0x0886
        C_RET            224   # 0x088a
L088c:  MOVI             R0, 27   # 0x088c
        SETP_LT_NP       P0, R0, R0, R1   # 0x0890
        BRA_PRED         0, L08fe   # 0x0894
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x0898
        BRA_PRED         0, L09ae   # 0x089c
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x08a0
        BRA_PRED         4, L09f6   # 0x08a4
        SETP_LT_NP       P0, R0, R2, R3   # 0x08a8
        BRA              L09ce   # 0x08ac
L08b0:  MOVI             R0, 35   # 0x08b0
        SETP_LT_NP       P0, R0, R0, R1   # 0x08b4
        BRA_PRED         0, L0914   # 0x08b8
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x08bc
        BRA_PRED         0, L09b4   # 0x08c0
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x08c4
        BRA_PRED         4, L09f6   # 0x08c8
        MUL_LO           R1, R3, R2, R0   # 0x08cc
        C_RET            224   # 0x08d0
L08d2:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x08d2
        BRA_PRED         0, L09ba   # 0x08d6
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x08da
        BRA_PRED         4, L09f6   # 0x08de
        SETP_EQ_NP       P0, R0, R2, R3   # 0x08e2
        C_BRA            L09ce   # 0x08e6
L08e8:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x08e8
        BRA_PRED         0, L09c0   # 0x08ec
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x08f0
        BRA_PRED         4, L09f6   # 0x08f4
        ADD              R1, R3, R2, R0   # 0x08f8
        C_RET            224   # 0x08fc
L08fe:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x08fe
        BRA_PRED         0, L09ca   # 0x0902
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x0906
        BRA_PRED         4, L09f6   # 0x090a
        SETP_LT_NP       P0, R0, R3, R2   # 0x090e
        C_BRA            L09ce   # 0x0912
L0914:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x0914
        BRA_PRED         0, L09d8   # 0x0918
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x091c
        BRA_PRED         4, L09f6   # 0x0920
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0924
        BRA_PRED         0, L09f6   # 0x0928
        MOVI48           R0, 2147483648   # 0x092c
        SETP_NE_NP       P0, R0, R2, R0   # 0x0932
        BRA_PRED         0, L0942   # 0x0936
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x093a
        BRA_PRED         0, L09f6   # 0x093e
L0942:  SETP_LT_NPI      P0, R0, R2, 0   # 0x0942
        SRAI             R0, R2, 31   # 0x0946
        XOR              R1, R2, R0, R0   # 0x094a
        SUB              R0, R1, R0, R0   # 0x094e
        SRAI             R1, R3, 31   # 0x0952
        XOR              R2, R3, R1, R0   # 0x0956
        SUB              R1, R2, R1, R0   # 0x095a
        RCP_U32          R2, R1, R0, R0   # 0x095e
        MUL_LO           R3, R2, R1, R0   # 0x0962
        C_NEG            R3, R3   # 0x0966
        MUL_HI_U         R3, R2, R3, R0   # 0x0968
        C_ADD            R2, R3   # 0x096c
        MUL_HI_U         R2, R0, R2, R0   # 0x096e
        MUL_LO           R3, R2, R1, R0   # 0x0972
        SUB              R3, R0, R3, R0   # 0x0976
        SETP_LE_U_NP     P1, R0, R1, R3   # 0x097a
        ADDI             R4, R2, 1   # 0x097e
        MOV_P            R2, 1, R4, R0, R0   # 0x0982
        SUB              R4, R3, R1, R0   # 0x0986
        MOV_P            R3, 1, R4, R0, R0   # 0x098a
        SETP_LE_U_NP     P1, R0, R1, R3   # 0x098e
        ADDI             R3, R2, 1   # 0x0992
        MOV_P            R2, 1, R3, R0, R0   # 0x0996
        C_MUL_LO         R1, R2   # 0x099a
        SUB              R1, R0, R1, R0   # 0x099c
        C_BRA            L0a58   # 0x09a0
L09a2:  OR               R1, R3, R2, R0   # 0x09a2
        C_RET            224   # 0x09a6
L09a8:  SETP_LE_NP       P0, R0, R3, R2   # 0x09a8
        C_BRA            L09ce   # 0x09ac
L09ae:  SETP_NE_NP       P0, R0, R2, R3   # 0x09ae
        C_BRA            L09ce   # 0x09b2
L09b4:  SUB              R1, R2, R3, R0   # 0x09b4
        C_RET            224   # 0x09b8
L09ba:  AND              R1, R3, R2, R0   # 0x09ba
        C_RET            224   # 0x09be
L09c0:  ANDI             R0, R3, 31   # 0x09c0
        SRA              R1, R2, R0, R0   # 0x09c4
        C_RET            224   # 0x09c8
L09ca:  SETP_LE_NP       P0, R0, R2, R3   # 0x09ca
L09ce:  MOVI             R1, 0   # 0x09ce
        ADDI_P           R1, 0, R1, 1   # 0x09d2
        C_RET            224   # 0x09d6
L09d8:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x09d8
        BRA_PRED         0, L09f6   # 0x09dc
        MOVI48           R0, 2147483648   # 0x09e0
        SETP_NE_NP       P0, R0, R2, R0   # 0x09e6
        BRA_PRED         0, L0a00   # 0x09ea
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x09ee
        BRA_PRED         4, L0a00   # 0x09f2
L09f6:  MOVI             R1, 0   # 0x09f6
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x09fa
        C_RET            224   # 0x09fe
L0a00:  SRAI             R0, R2, 31   # 0x0a00
        XOR              R1, R2, R0, R0   # 0x0a04
        SUB              R0, R1, R0, R0   # 0x0a08
        SRAI             R1, R3, 31   # 0x0a0c
        XOR              R4, R3, R1, R0   # 0x0a10
        C_SUB            R4, R1   # 0x0a14
        RCP_U32          R1, R4, R0, R0   # 0x0a16
        MUL_LO           R5, R1, R4, R0   # 0x0a1a
        C_NEG            R5, R5   # 0x0a1e
        MUL_HI_U         R5, R1, R5, R0   # 0x0a20
        C_ADD            R1, R5   # 0x0a24
        MUL_HI_U         R1, R0, R1, R0   # 0x0a26
        MUL_LO           R5, R1, R4, R0   # 0x0a2a
        C_SUB            R0, R5   # 0x0a2e
        SETP_LE_U_NP     P0, R0, R4, R0   # 0x0a30
        ADDI             R5, R1, 1   # 0x0a34
        MOV_P            R1, 0, R5, R0, R0   # 0x0a38
        SUB              R5, R0, R4, R0   # 0x0a3c
        MOV_P            R0, 0, R5, R0, R0   # 0x0a40
        SETP_LE_U_NP     P0, R0, R4, R0   # 0x0a44
        ADDI             R0, R1, 1   # 0x0a48
        MOV_P            R1, 0, R0, R0, R0   # 0x0a4c
        XOR              R0, R2, R3, R0   # 0x0a50
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0a54
L0a58:  C_NEG            R0, R1   # 0x0a58
        MOV_P            R1, 0, R0, R0, R0   # 0x0a5a
        C_RET            224   # 0x0a5e
        MOVI             R15, 2   # 0x0a60
        LD_GLOBAL        R15, R15, 24   # 0x0a64
        SRD              R0, 3   # 0x0a68
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0a6a
        C_ADD            R15, R0   # 0x0a6e
        MOVI             R0, 21   # 0x0a70
        SETP_LT_NP       P0, R0, R0, R6   # 0x0a74
        BRA_PRED         0, L0aee   # 0x0a78
        ANDI             R0, R6, -2   # 0x0a7c
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0a80
        BRA_PRED         4, L0aee   # 0x0a84
        ADDI             R0, R6, -4   # 0x0a88
        MOVI             R3, 2   # 0x0a8c
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0a90
        BRA_PRED         0, L0e44   # 0x0a94
        ADDI48           R0, R2, 20352   # 0x0a98
        MOVI             R3, 0   # 0x0a9e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0aa2
        SETP_LT_NP       P0, R0, R3, R0   # 0x0aa6
        BRA_PRED         4, L0b04   # 0x0aaa
        ADDI             R0, R0, -1   # 0x0aae
        MOVI             R3, 12   # 0x0ab2
        MADLO            R3, R0, R3, R2   # 0x0ab6
        ADDI48           R4, R3, 19204   # 0x0aba
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0ac0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0ac4
        BRA_PRED         0, L0d50   # 0x0ac8
        ADDI48           R3, R3, 19208   # 0x0acc
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0ad2
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0ad6
        BRA_PRED         0, L0ddc   # 0x0ada
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0ade
        BRA_PRED         0, L0dec   # 0x0ae2
        C_MOV            R11, R14   # 0x0ae6
        C_NEG            R10, R3   # 0x0ae8
        BRA              L0df0   # 0x0aea
L0aee:  ADDI48           R0, R2, 20352   # 0x0aee
        MOVI             R7, 1   # 0x0af4
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0af8
        SETP_LT_NP       P0, R0, R7, R5   # 0x0afc
        BRA_PRED         0, L0b14   # 0x0b00
L0b04:  ADDI48           R0, R2, 27324   # 0x0b04
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b0a
        C_ADDI           R2, 1   # 0x0b0e
        BRA              L0e40   # 0x0b10
L0b14:  SETP_LT_NPI      P0, R0, R6, 22   # 0x0b14
        ADDI             R7, R5, -1   # 0x0b18
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b1c
        BRA_PRED         0, L0bcc   # 0x0b20
        MOVI             R0, 12   # 0x0b24
        MADLO            R0, R7, R0, R2   # 0x0b28
        ADDI48           R3, R0, 19192   # 0x0b2c
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b32
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b36
        BRA_PRED         0, L0c84   # 0x0b3a
        ADDI48           R0, R0, 19204   # 0x0b3e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b44
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0b48
        BRA_PRED         0, L0c84   # 0x0b4c
        MOVI             R0, 12   # 0x0b50
        C_MOV            R4, R15   # 0x0b54
        MADLO            R8, R7, R0, R2   # 0x0b56
        MOVI             R5, 0   # 0x0b5a
        ADDI48           R11, R8, 19196   # 0x0b5e
        ADDI48           R3, R8, 19208   # 0x0b64
        LD_GLOBAL_IDX    R0, R1, R11, 0, 0   # 0x0b6a
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b6e
        C_MOV            R9, R1   # 0x0b72
        C_MOV            R1, R6   # 0x0b74
        C_MOV            R10, R2   # 0x0b76
        C_MOV            R2, R0   # 0x0b78
        C_MOV            R12, R14   # 0x0b7a
        CALL             R14, 130636   # 0x0b7c
        MOVI             R15, 2   # 0x0b80
        LD_GLOBAL        R15, R15, 24   # 0x0b84
        SRD              R3, 3   # 0x0b88
        C_MOV            R2, R10   # 0x0b8a
        C_MOV            R14, R12   # 0x0b8c
        C_MOV            R10, R1   # 0x0b8e
        C_MOV            R1, R9   # 0x0b90
        C_ADD            R15, R3   # 0x0b92
        C_LD_GLOBAL      R0, R15   # 0x0b94
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0b96
        BRA_PRED         0, L0c84   # 0x0b9a
        ADDI48           R0, R8, 19188   # 0x0b9e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0ba4
        ADDI48           R3, R2, 27360   # 0x0ba8
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0bae
        C_MOV            R3, R10   # 0x0bb2
        CALL             R14, 130346   # 0x0bb4
        MOVI             R15, 2   # 0x0bb8
        LD_GLOBAL        R15, R15, 24   # 0x0bbc
        SRD              R3, 3   # 0x0bc0
        C_MOV            R14, R12   # 0x0bc2
        ST_GLOBAL_IDX    R10, R1, R11, 0, 0   # 0x0bc4
        C_ADD            R15, R3   # 0x0bc8
        C_RET            224   # 0x0bca
L0bcc:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0bcc
        BRA_PRED         0, L0c3a   # 0x0bd0
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0bd4
        MOVI             R5, 4094   # 0x0bd8
        SETP_LT_NP       P0, R0, R5, R0   # 0x0bdc
        BRA_PRED         0, L0c3a   # 0x0be0
        ADDI48           R5, R2, 27360   # 0x0be4
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0bea
        ADDI48           R6, R2, 27352   # 0x0bee
        ADDI48           R9, R2, 27356   # 0x0bf4
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0bfa
        LD_GLOBAL_IDX    R10, R1, R9, 0, 0   # 0x0bfe
        SHRI             R11, R8, 16   # 0x0c02
        SHLI             R10, R10, 16   # 0x0c06
        C_SUB            R5, R0   # 0x0c0a
        C_OR             R10, R11   # 0x0c0c
        MOVI             R11, 65535   # 0x0c0e
        ADDI             R5, R5, -2   # 0x0c12
        C_AND            R8, R11   # 0x0c16
        C_ADD            R8, R0   # 0x0c18
        SZ_GLOBAL_ST_8   R5, R10, R8, 0, 0   # 0x0c1a
        C_SHRI           R5, 8   # 0x0c1e
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0c20
        LD_GLOBAL_IDX    R8, R1, R9, 0, 0   # 0x0c24
        SHRI             R9, R6, 16   # 0x0c28
        SHLI             R8, R8, 16   # 0x0c2c
        C_AND            R6, R11   # 0x0c30
        C_OR             R8, R9   # 0x0c32
        C_ADD            R0, R6   # 0x0c34
        SZ_GLOBAL_ST_8   R5, R8, R0, 0, 1   # 0x0c36
L0c3a:  ADDI48           R0, R2, 27360   # 0x0c3a
        MOVI             R6, 4095   # 0x0c40
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c44
        SETP_LT_NP       P0, R0, R6, R5   # 0x0c48
        BRA_PRED         0, L0cce   # 0x0c4c
        ADDI48           R6, R2, 27352   # 0x0c50
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0c56
        ADDI48           R8, R2, 27356   # 0x0c5a
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0c60
        SHRI             R9, R6, 16   # 0x0c64
        SHLI             R8, R8, 16   # 0x0c68
        C_OR             R8, R9   # 0x0c6c
        MOVI             R9, 65535   # 0x0c6e
        C_AND            R6, R9   # 0x0c72
        C_ADD            R5, R6   # 0x0c74
        MOVI             R6, 13   # 0x0c76
        SZ_GLOBAL_ST_8   R6, R8, R5, 0, 0   # 0x0c7a
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c7e
        C_BRA            L0cde   # 0x0c82
L0c84:  ADDI48           R0, R2, 27360   # 0x0c84
        MOVI             R4, 4095   # 0x0c8a
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0c8e
        SETP_LT_NP       P0, R0, R4, R3   # 0x0c92
        BRA_PRED         0, L0db2   # 0x0c96
        ADDI             R4, R6, 10   # 0x0c9a
        ADDI48           R5, R2, 27352   # 0x0c9e
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0ca4
        ADDI48           R6, R2, 27356   # 0x0ca8
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cae
        SHRI             R8, R5, 16   # 0x0cb2
        SHLI             R6, R6, 16   # 0x0cb6
        C_OR             R6, R8   # 0x0cba
        MOVI             R8, 65535   # 0x0cbc
        C_AND            R5, R8   # 0x0cc0
        C_ADD            R3, R5   # 0x0cc2
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 0   # 0x0cc4
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0cc8
        C_BRA            L0dc2   # 0x0ccc
L0cce:  ADDI48           R6, R2, 27324   # 0x0cce
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0cd4
        C_ADDI           R8, 1   # 0x0cd8
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0cda
L0cde:  C_ADDI           R5, 1   # 0x0cde
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0ce0
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0ce4
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0ce8
        BRA_PRED         0, L0dc8   # 0x0cec
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0cf0
        MOVI             R3, 4094   # 0x0cf4
        SETP_LT_NP       P0, R0, R3, R0   # 0x0cf8
        BRA_PRED         0, L0dc8   # 0x0cfc
        ADDI48           R4, R2, 27352   # 0x0d00
        ADDI48           R6, R2, 27356   # 0x0d06
        SUB              R3, R5, R0, R0   # 0x0d0c
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0d10
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d14
        ADDI             R3, R3, -2   # 0x0d18
        SHRI             R9, R5, 16   # 0x0d1c
        SHLI             R8, R8, 16   # 0x0d20
        C_OR             R8, R9   # 0x0d24
        MOVI             R9, 65535   # 0x0d26
        C_AND            R5, R9   # 0x0d2a
        C_ADD            R5, R0   # 0x0d2c
        SZ_GLOBAL_ST_8   R3, R8, R5, 0, 0   # 0x0d2e
        C_SHRI           R3, 8   # 0x0d32
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d34
        LD_GLOBAL_IDX    R5, R1, R6, 0, 0   # 0x0d38
        SHRI             R6, R4, 16   # 0x0d3c
        SHLI             R5, R5, 16   # 0x0d40
        C_AND            R4, R9   # 0x0d44
        C_OR             R5, R6   # 0x0d46
        C_ADD            R0, R4   # 0x0d48
        SZ_GLOBAL_ST_8   R3, R5, R0, 0, 1   # 0x0d4a
        C_BRA            L0dc8   # 0x0d4e
L0d50:  ADDI48           R0, R2, 27360   # 0x0d50
        MOVI             R4, 4095   # 0x0d56
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d5a
        SETP_LT_NP       P0, R0, R4, R3   # 0x0d5e
        BRA_PRED         0, L0e2c   # 0x0d62
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0d66
        MOVI             R5, 16   # 0x0d6a
        SETP_EQ_NPI      P1, R0, R6, 5   # 0x0d6e
        MOVI             R4, 15   # 0x0d72
        MOV_P            R5, 1, R4, R0, R0   # 0x0d76
        MOVI             R4, 14   # 0x0d7a
        MOV_P            R5, 0, R4, R0, R0   # 0x0d7e
        ADDI48           R4, R2, 27352   # 0x0d82
        ADDI48           R2, R2, 27356   # 0x0d88
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d8e
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0d92
        SHRI             R6, R4, 16   # 0x0d96
        SHLI             R2, R2, 16   # 0x0d9a
        C_OR             R2, R6   # 0x0d9e
        MOVI             R6, 65535   # 0x0da0
        C_AND            R4, R6   # 0x0da4
        C_ADD            R3, R4   # 0x0da6
        SZ_GLOBAL_ST_8   R5, R2, R3, 0, 0   # 0x0da8
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dac
        C_BRA            L0e3c   # 0x0db0
L0db2:  ADDI48           R4, R2, 27324   # 0x0db2
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0db8
        C_ADDI           R5, 1   # 0x0dbc
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0dbe
L0dc2:  C_ADDI           R3, 1   # 0x0dc2
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dc4
L0dc8:  MOVI             R0, 12   # 0x0dc8
        MADLO            R0, R7, R0, R2   # 0x0dcc
        MOVI             R2, 0   # 0x0dd0
        ADDI48           R0, R0, 19192   # 0x0dd4
        C_BRA            L0e40   # 0x0dda
L0ddc:  C_MOV            R11, R14   # 0x0ddc
        MOVI             R10, 0   # 0x0dde
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0de2
        ADDI_P           R10, 0, R10, 1   # 0x0de6
        C_BRA            L0df0   # 0x0dea
L0dec:  C_MOV            R11, R14   # 0x0dec
        C_NOT            R10, R3   # 0x0dee
L0df0:  MOVI             R3, 12   # 0x0df0
        MADLO            R12, R0, R3, R2   # 0x0df4
        ADDI48           R3, R2, 27360   # 0x0df8
        ADDI48           R0, R12, 19200   # 0x0dfe
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e04
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e08
        C_MOV            R3, R10   # 0x0e0c
        CALL             R14, 130045   # 0x0e0e
        MOVI             R15, 2   # 0x0e12
        ADDI48           R0, R12, 19208   # 0x0e16
        LD_GLOBAL        R15, R15, 24   # 0x0e1c
        SRD              R3, 3   # 0x0e20
        ST_GLOBAL_IDX    R10, R1, R0, 0, 0   # 0x0e22
        C_MOV            R14, R11   # 0x0e26
        C_ADD            R15, R3   # 0x0e28
        C_RET            224   # 0x0e2a
L0e2c:  ADDI48           R2, R2, 27324   # 0x0e2c
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e32
        C_ADDI           R4, 1   # 0x0e36
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e38
L0e3c:  ADDI             R2, R3, 1   # 0x0e3c
L0e40:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0e40
L0e44:  C_RET            224   # 0x0e44
        ST_LOCAL         R14, 88   # 0x0e46
        C_MOV            R11, R2   # 0x0e4a
        MOVI             R0, 0   # 0x0e4c
        PMOV_IMM         P0, 0   # 0x0e50
        C_MOV            R10, R1   # 0x0e56
        ST_PRED_LOCAL    1, 100   # 0x0e58
        ADDI48           R6, R11, 20352   # 0x0e5c
        PMOV_IMM         P0, 4294967295   # 0x0e62
        ST_PRED_LOCAL    1, 104   # 0x0e68
        MOVI             R1, 1   # 0x0e6c
        ADDI48           R12, R11, 27328   # 0x0e70
        MOVI             R15, 1   # 0x0e76
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x0e7a
        ADDI48           R0, R11, 17664   # 0x0e7e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0e84
        ADDI48           R0, R11, 17648   # 0x0e88
        MOVI             R1, 96   # 0x0e8e
        ST_LOCAL         R0, 64   # 0x0e92
        ST_LOCAL         R10, 32   # 0x0e96
        ST_LOCAL         R11, 36   # 0x0e9a
        ST_LOCAL         R12, 52   # 0x0e9e
        ST_LOCAL         R6, 56   # 0x0ea2
L0ea6:  SETP_LT_NP       P0, R0, R1, R15   # 0x0ea6
        ST_LOCAL         R15, 28   # 0x0eaa
        SEL              R0, 0, R15, R1, R0   # 0x0eae
        ST_LOCAL         R0, 48   # 0x0eb2
L0eb6:  LD_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x0eb6
        MOVI             R1, 16   # 0x0eba
        ADDI48           R14, R11, 27336   # 0x0ebe
        ADDI48           R6, R11, 27340   # 0x0ec4
        ADDI48           R7, R11, 27332   # 0x0eca
        SETP_LT_NP       P0, R0, R1, R0   # 0x0ed0
        BRA_PRED         4, L0ef4   # 0x0ed4
        ADDI             R1, R0, -17   # 0x0ed8
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0edc
        LD_LOCAL         R3, 28   # 0x0ee0
        BRA_PRED         0, L0f04   # 0x0ee4
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0ee8
        BRA_PRED         4, L0f04   # 0x0eec
        BRA              L1b1a   # 0x0ef0
L0ef4:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0ef4
        LD_LOCAL         R5, 56   # 0x0ef8
        LD_LOCAL         R3, 28   # 0x0efc
        BRA_PRED         4, L0f76   # 0x0f00
L0f04:  LD_LOCAL         R1, 48   # 0x0f04
        SETP_EQ_NP       P0, R0, R1, R3   # 0x0f08
        BRA_PRED         0, L1b1a   # 0x0f0c
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0f10
        BRA_PRED         4, L0f1e   # 0x0f14
        MOVI             R1, 5   # 0x0f18
        C_BRA            L0f3a   # 0x0f1c
L0f1e:  SETP_EQ_NPI      P0, R0, R0, 34   # 0x0f1e
        MOVI             R1, 4   # 0x0f22
        BRA_PRED         0, L0f3a   # 0x0f26
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0f2a
        MOVI             R0, 2   # 0x0f2e
        MOVI             R1, 6   # 0x0f32
        SEL              R1, 0, R1, R0, R0   # 0x0f36
L0f3a:  SHLI             R0, R3, 4   # 0x0f3a
        C_ADDI           R3, 1   # 0x0f3e
        C_ADD            R0, R11   # 0x0f40
        ADDI48           R0, R0, 17664   # 0x0f42
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0f48
        ST_LOCAL         R3, 28   # 0x0f4c
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x0f50
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x0f54
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x0f58
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x0f5c
        C_MOV            R1, R10   # 0x0f60
        C_MOV            R2, R11   # 0x0f62
        CALL             R14, 129317   # 0x0f64
        LD_LOCAL         R12, 52   # 0x0f68
        LD_LOCAL         R11, 36   # 0x0f6c
        LD_LOCAL         R10, 32   # 0x0f70
        C_BRA            L0eb6   # 0x0f74
L0f76:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0f76
        ADDI48           R1, R11, 27352   # 0x0f7a
        ST_LOCAL         R1, 80   # 0x0f80
        ADDI48           R2, R11, 27360   # 0x0f84
        ADDI48           R1, R11, 27356   # 0x0f8a
        ST_LOCAL         R1, 84   # 0x0f90
        ST_LOCAL         R14, 68   # 0x0f94
        ST_LOCAL         R2, 92   # 0x0f98
        ST_LOCAL         R7, 72   # 0x0f9c
        BRA_PRED         0, L0fe0   # 0x0fa0
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x0fa4
        BRA_PRED         4, L1b1a   # 0x0fa8
        LD_GLOBAL_IDX    R1, R10, R14, 0, 0   # 0x0fac
        SETP_NE_NPI      P0, R0, R1, 10   # 0x0fb0
        LD_GLOBAL_IDX    R2, R10, R7, 0, 0   # 0x0fb4
        BRA_PRED         0, L1004   # 0x0fb8
        MOVI             R0, 24   # 0x0fbc
        MADLO            R0, R2, R0, R11   # 0x0fc0
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x0fc4
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x0fc8
        BRA_PRED         0, L1118   # 0x0fcc
        SETP_NE_NPI      P0, R0, R1, 3   # 0x0fd0
        BRA_PRED         0, L1176   # 0x0fd4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x0fd8
        BRA              L118c   # 0x0fdc
L0fe0:  LD_GLOBAL_IDX    R3, R10, R7, 0, 0   # 0x0fe0
        LD_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x0fe4
        SETP_LT_NPI      P0, R0, R0, 96   # 0x0fe8
        BRA_PRED         0, L102a   # 0x0fec
        ADDI48           R0, R11, 27324   # 0x0ff0
        C_MOV            R13, R6   # 0x0ff6
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0ff8
        C_ADDI           R1, 1   # 0x0ffc
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0ffe
        C_BRA            L1062   # 0x1002
L1004:  LD_LOCAL         R0, 92   # 0x1004
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1008
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x100c
        SETP_LT_NPI      P0, R0, R3, 96   # 0x1010
        BRA_PRED         0, L107c   # 0x1014
        ADDI48           R3, R11, 27324   # 0x1018
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x101e
        C_ADDI           R4, 1   # 0x1022
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x1024
        C_BRA            L10ae   # 0x1028
L102a:  C_MOV            R13, R6   # 0x102a
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x102c
        ADDI             R2, R0, 1   # 0x1030
        ST_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1034
        MOVI             R2, 12   # 0x1038
        MADLO            R0, R0, R2, R11   # 0x103c
        ADDI48           R2, R0, 19200   # 0x1040
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1046
        ADDI48           R1, R0, 19204   # 0x104a
        ADDI48           R0, R0, 19208   # 0x1050
        MOVI             R2, 1   # 0x1056
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x105a
        ST_GLOBAL_IDX    R3, R10, R0, 0, 0   # 0x105e
L1062:  C_MOV            R1, R10   # 0x1062
        C_MOV            R2, R11   # 0x1064
        CALL             R14, 129745   # 0x1066
        LD_LOCAL         R0, 68   # 0x106a
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x106e
        C_MOV            R6, R13   # 0x1072
        LD_LOCAL         R7, 72   # 0x1074
        BRA              L12f6   # 0x1078
L107c:  ADDI             R4, R3, 1   # 0x107c
        ST_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x1080
        MOVI             R4, 12   # 0x1084
        MOVI             R5, 0   # 0x1088
        MADLO            R3, R3, R4, R11   # 0x108c
        ADDI48           R4, R3, 19200   # 0x1090
        ST_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x1096
        ADDI48           R4, R3, 19204   # 0x109a
        ADDI48           R3, R3, 19208   # 0x10a0
        ST_GLOBAL_IDX    R5, R10, R4, 0, 0   # 0x10a6
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x10aa
L10ae:  MOVI             R3, 24   # 0x10ae
        MADLO            R2, R2, R3, R11   # 0x10b2
        LD_GLOBAL_IDX    R3, R10, R2, 0, 12   # 0x10b6
        SETP_NE_NPI      P0, R0, R3, 4   # 0x10ba
        BRA_PRED         0, L1104   # 0x10be
        MOVI             R1, 4095   # 0x10c2
        SETP_LT_NP       P0, R0, R1, R0   # 0x10c6
        BRA_PRED         0, L1282   # 0x10ca
        LD_LOCAL         R1, 80   # 0x10ce
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x10d2
        LD_LOCAL         R3, 84   # 0x10d6
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x10da
        SHRI             R4, R1, 16   # 0x10de
        SHLI             R3, R3, 16   # 0x10e2
        C_OR             R3, R4   # 0x10e6
        MOVI             R4, 65535   # 0x10e8
        C_AND            R1, R4   # 0x10ec
        C_ADD            R0, R1   # 0x10ee
        MOVI             R1, 3   # 0x10f0
        SZ_GLOBAL_ST_8   R1, R3, R0, 0, 0   # 0x10f4
        LD_LOCAL         R5, 92   # 0x10f8
        LD_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x10fc
        BRA              L1296   # 0x1100
L1104:  ADDI48           R0, R11, 27324   # 0x1104
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x110a
        C_ADDI           R2, 1   # 0x110e
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1110
        BRA              L12f6   # 0x1114
L1118:  ADDI48           R1, R11, 27280   # 0x1118
        MOVI             R3, 63   # 0x111e
        LD_GLOBAL_IDX    R4, R10, R1, 0, 0   # 0x1122
        SETP_LT_NP       P0, R0, R3, R4   # 0x1126
        BRA_PRED         0, L1176   # 0x112a
        ADDI             R3, R4, 1   # 0x112e
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1132
        MOVI             R1, 3   # 0x1136
        ST_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x113a
        ST_GLOBAL_IDX    R4, R10, R0, 0, 16   # 0x113e
        SHLI             R0, R4, 2   # 0x1142
        ST_LOCAL         R4, 48   # 0x1146
        C_ADD            R0, R11   # 0x114a
        ADDI48           R1, R0, 20356   # 0x114c
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1152
        ADDI48           R1, R0, 20612   # 0x1156
        ADDI48           R0, R0, 20868   # 0x115c
        MOVI48           R2, 4294967295   # 0x1162
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1168
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x116c
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x1170
        C_BRA            L1194   # 0x1174
L1176:  ADDI48           R0, R11, 27324   # 0x1176
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x117c
        C_ADDI           R1, 1   # 0x1180
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1182
        MOVI48           R0, 4294967295   # 0x1186
L118c:  ST_LOCAL         R0, 48   # 0x118c
        MOVI             R0, 10   # 0x1190
L1194:  ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x1194
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1198
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x119c
        C_MOV            R1, R10   # 0x11a0
        C_MOV            R2, R11   # 0x11a2
        ST_LOCAL         R6, 76   # 0x11a4
        CALL             R14, 129027   # 0x11a8
        LD_LOCAL         R0, 68   # 0x11ac
        LD_LOCAL         R1, 32   # 0x11b0
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x11b4
        LD_LOCAL         R2, 52   # 0x11b8
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x11bc
        LD_LOCAL         R0, 76   # 0x11c0
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x11c4
        LD_LOCAL         R2, 72   # 0x11c8
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x11cc
        LD_LOCAL         R2, 36   # 0x11d0
        CALL             R14, 129005   # 0x11d4
        LD_LOCAL         R15, 28   # 0x11d8
        SETP_LT_NPI      P0, R0, R15, 96   # 0x11dc
        BRA_PRED         0, L1214   # 0x11e0
        LD_LOCAL         R11, 36   # 0x11e4
        LD_LOCAL         R10, 32   # 0x11e8
        ADDI48           R0, R11, 27324   # 0x11ec
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x11f2
        C_ADDI           R1, 1   # 0x11f6
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x11f8
        MOVI             R0, 1   # 0x11fc
        LD_LOCAL         R6, 56   # 0x1200
        LD_LOCAL         R12, 52   # 0x1204
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1208
        BRA_PRED         4, L1272   # 0x120c
        BRA              L131a   # 0x1210
L1214:  LD_LOCAL         R11, 36   # 0x1214
        LD_LOCAL         R10, 32   # 0x1218
        SHLI             R0, R15, 4   # 0x121c
        MOVI             R2, 3   # 0x1220
        C_ADDI           R15, 1   # 0x1224
        C_ADD            R0, R11   # 0x1226
        ADDI48           R1, R0, 17664   # 0x1228
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x122e
        ADDI48           R1, R0, 17672   # 0x1232
        ADDI48           R0, R0, 17676   # 0x1238
        LD_LOCAL         R3, 48   # 0x123e
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1242
        LD_LOCAL         R12, 52   # 0x1246
        LD_GLOBAL_IDX    R1, R10, R12, 0, 0   # 0x124a
        SETP_EQ_NPI      P0, R0, R1, 11   # 0x124e
        MOVI             R1, 0   # 0x1252
        ADDI_P           R1, 0, R1, -1   # 0x1256
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x125a
        MOVI             R0, 0   # 0x125e
        SEL              R0, 0, R0, R2, R0   # 0x1262
        LD_LOCAL         R6, 56   # 0x1266
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x126a
        BRA_PRED         0, L131a   # 0x126e
L1272:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x1272
        MOVI             R1, 96   # 0x1276
        BRA_PRED         0, L1b16   # 0x127a
        BRA              L1b2a   # 0x127e
L1282:  ADDI48           R1, R11, 27324   # 0x1282
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1288
        C_ADDI           R3, 1   # 0x128c
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x128e
        LD_LOCAL         R5, 92   # 0x1292
L1296:  ADDI             R1, R0, 1   # 0x1296
        MOVI             R3, 4094   # 0x129a
        ST_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x129e
        SETP_LT_NP       P0, R0, R3, R0   # 0x12a2
        BRA_PRED         0, L12da   # 0x12a6
        LD_GLOBAL_IDX    R0, R10, R2, 0, 16   # 0x12aa
        LD_LOCAL         R2, 80   # 0x12ae
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x12b2
        LD_LOCAL         R3, 84   # 0x12b6
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x12ba
        SHRI             R4, R2, 16   # 0x12be
        SHLI             R3, R3, 16   # 0x12c2
        C_OR             R3, R4   # 0x12c6
        MOVI             R4, 65535   # 0x12c8
        C_AND            R2, R4   # 0x12cc
        C_ADD            R1, R2   # 0x12ce
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x12d0
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x12d4
        C_BRA            L12ea   # 0x12d8
L12da:  ADDI48           R0, R11, 27324   # 0x12da
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x12e0
        C_ADDI           R2, 1   # 0x12e4
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x12e6
L12ea:  ADDI             R0, R1, 1   # 0x12ea
        ST_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x12ee
        LD_GLOBAL_IDX    R1, R10, R14, 0, 0   # 0x12f2
L12f6:  ST_GLOBAL_IDX    R1, R10, R12, 0, 0   # 0x12f6
        ST_LOCAL         R6, 76   # 0x12fa
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x12fe
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1302
        C_MOV            R1, R10   # 0x1306
        C_MOV            R2, R11   # 0x1308
        CALL             R14, 128850   # 0x130a
        LD_LOCAL         R11, 36   # 0x130e
        LD_LOCAL         R10, 32   # 0x1312
        LD_LOCAL         R15, 28   # 0x1316
L131a:  SHLI             R0, R15, 4   # 0x131a
        MOVI             R2, 2   # 0x131e
        ADD              R1, R11, R0, R0   # 0x1322
        ADDI48           R1, R1, 17648   # 0x1326
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x132c
        ADDI             R1, R1, -4   # 0x1330
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1334
        BRA_PRED         0, L1384   # 0x1338
        LD_LOCAL         R1, 64   # 0x133c
        ADD              R13, R1, R0, R0   # 0x1340
L1344:  ADDI             R15, R15, -1   # 0x1344
        ST_LOCAL         R15, 28   # 0x1348
        C_MOV            R1, R10   # 0x134c
        C_MOV            R2, R11   # 0x134e
        C_MOV            R3, R10   # 0x1350
        C_MOV            R4, R13   # 0x1352
        CALL             R14, 129924   # 0x1354
        LD_LOCAL         R15, 28   # 0x1358
        LD_LOCAL         R11, 36   # 0x135c
        LD_LOCAL         R10, 32   # 0x1360
        ADDI             R13, R13, -16   # 0x1364
        SHLI             R0, R15, 4   # 0x1368
        C_ADD            R0, R11   # 0x136c
        ADDI48           R0, R0, 17648   # 0x136e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1374
        ADDI             R0, R0, -4   # 0x1378
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x137c
        BRA_PRED         0, L1344   # 0x1380
L1384:  LD_LOCAL         R0, 52   # 0x1384
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1388
        SETP_EQ_NPI      P0, R0, R1, 20   # 0x138c
        ST_LOCAL         R1, 60   # 0x1390
        BRA_PRED         0, L13a6   # 0x1394
        SETP_EQ_NPI      P0, R0, R1, 21   # 0x1398
        BRA_PRED         4, L13ac   # 0x139c
        MOVI             R5, 2   # 0x13a0
        C_BRA            L140e   # 0x13a4
L13a6:  MOVI             R5, 1   # 0x13a6
        C_BRA            L140e   # 0x13aa
L13ac:  ADDI             R0, R1, -22   # 0x13ac
        MOVI             R1, 15   # 0x13b0
        MOVI             R5, 0   # 0x13b4
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x13b8
        BRA_PRED         0, L140e   # 0x13bc
        LD_LOCAL         R1, 60   # 0x13c0
        MOVI             R0, 24   # 0x13c4
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x13c8
        BRA_PRED         0, L13d6   # 0x13cc
        ADDI             R5, R1, -19   # 0x13d0
        C_BRA            L140e   # 0x13d4
L13d6:  SETP_LT_U_NPI    P0, R0, R1, 27   # 0x13d6
        MOVI             R5, 6   # 0x13da
        BRA_PRED         0, L140e   # 0x13de
        LD_LOCAL         R1, 60   # 0x13e2
        SETP_LT_U_NPI    P0, R0, R1, 31   # 0x13e6
        SETP_LT_U_NPI    P1, R0, R1, 33   # 0x13ea
        SETP_LT_U_NPI    P2, R0, R1, 35   # 0x13ee
        MOVI             R0, 10   # 0x13f2
        MOVI             R1, 9   # 0x13f6
        SEL              R5, 2, R1, R0, R0   # 0x13fa
        MOVI             R0, 8   # 0x13fe
        MOV_P            R5, 1, R0, R0, R0   # 0x1402
        MOVI             R0, 7   # 0x1406
        MOV_P            R5, 0, R0, R0, R0   # 0x140a
L140e:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x140e
        BRA_PRED         0, L1520   # 0x1412
        LD_LOCAL         R1, 64   # 0x1416
        SHLI             R0, R15, 4   # 0x141a
        ST_LOCAL         R5, 48   # 0x141e
        ADD              R13, R1, R0, R0   # 0x1422
L1426:  SHLI             R0, R15, 4   # 0x1426
        C_ADD            R0, R11   # 0x142a
        ADDI48           R1, R0, 17648   # 0x142c
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1432
        SETP_EQ_NPI      P0, R0, R1, 20   # 0x1436
        BRA_PRED         4, L144c   # 0x143a
        MOVI             R1, 1   # 0x143e
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x1442
        BRA_PRED         0, L14fc   # 0x1446
        C_BRA            L14d2   # 0x144a
L144c:  SETP_EQ_NPI      P0, R0, R1, 21   # 0x144c
        BRA_PRED         4, L1462   # 0x1450
        MOVI             R1, 2   # 0x1454
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x1458
        BRA_PRED         4, L14d2   # 0x145c
        C_BRA            L14fc   # 0x1460
L1462:  ADDI             R2, R1, -22   # 0x1462
        ADDI             R3, R1, -19   # 0x1466
        SETP_LT_U_NPI    P0, R0, R2, 16   # 0x146a
        ST_PRED_LOCAL    1, 40   # 0x146e
        SETP_LT_U_NPI    P0, R0, R1, 25   # 0x1472
        ST_PRED_LOCAL    1, 44   # 0x1476
        SETP_LT_U_NPI    P0, R0, R1, 27   # 0x147a
        ST_PRED_LOCAL    1, 96   # 0x147e
        SETP_LT_U_NPI    P1, R0, R1, 31   # 0x1482
        SETP_LT_U_NPI    P0, R0, R1, 33   # 0x1486
        MOVI             R2, 9   # 0x148a
        SETP_LT_U_NPI    P2, R0, R1, 35   # 0x148e
        MOVI             R1, 10   # 0x1492
        SEL              R1, 2, R2, R1, R0   # 0x1496
        MOVI             R2, 8   # 0x149a
        MOV_P            R1, 0, R2, R0, R0   # 0x149e
        MOVI             R2, 7   # 0x14a2
        MOV_P            R1, 1, R2, R0, R0   # 0x14a6
        MOVI             R2, 6   # 0x14aa
        LD_PRED_LOCAL    1, 96   # 0x14ae
        MOV_P            R1, 0, R2, R0, R0   # 0x14b2
        LD_PRED_LOCAL    1, 44   # 0x14b6
        MOVI             R2, 0   # 0x14ba
        MOV_P            R1, 0, R3, R0, R0   # 0x14be
        LD_PRED_LOCAL    1, 40   # 0x14c2
        SEL              R1, 0, R1, R2, R0   # 0x14c6
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x14ca
        BRA_PRED         0, L14fc   # 0x14ce
L14d2:  ADDI             R15, R15, -1   # 0x14d2
        ST_LOCAL         R15, 28   # 0x14d6
        C_MOV            R1, R10   # 0x14da
        C_MOV            R2, R11   # 0x14dc
        C_MOV            R3, R10   # 0x14de
        C_MOV            R4, R13   # 0x14e0
        CALL             R14, 129725   # 0x14e2
        LD_LOCAL         R5, 48   # 0x14e6
        LD_LOCAL         R15, 28   # 0x14ea
        LD_LOCAL         R11, 36   # 0x14ee
        LD_LOCAL         R10, 32   # 0x14f2
        ADDI             R13, R13, -16   # 0x14f6
        C_BRA            L1426   # 0x14fa
L14fc:  SETP_LT_NPI      P0, R0, R15, 96   # 0x14fc
        BRA_PRED         0, L15ac   # 0x1500
        ADDI48           R0, R11, 27324   # 0x1504
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x150a
        C_ADDI           R1, 1   # 0x150e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1510
        MOVI             R0, 1   # 0x1514
        LD_LOCAL         R6, 56   # 0x1518
        BRA              L1afe   # 0x151c
L1520:  LD_LOCAL         R1, 60   # 0x1520
        SETP_EQ_NPI      P0, R0, R1, 14   # 0x1524
        BRA_PRED         0, L1534   # 0x1528
        SETP_NE_NPI      P0, R0, R1, 11   # 0x152c
        BRA_PRED         0, L1a4e   # 0x1530
L1534:  LD_LOCAL         R1, 64   # 0x1534
        SHLI             R0, R15, 4   # 0x1538
        ADD              R13, R1, R0, R0   # 0x153c
L1540:  SHLI             R0, R15, 4   # 0x1540
        MOVI             R5, 1   # 0x1544
        MOVI             R3, 0   # 0x1548
        ADD              R1, R11, R0, R0   # 0x154c
        ADDI48           R0, R1, 17648   # 0x1550
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1556
        ANDI             R2, R0, -2   # 0x155a
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x155e
        ADDI             R2, R0, -22   # 0x1562
        SETP_LT_U_NPI    P1, R0, R2, 16   # 0x1566
        SETP_LT_U_NPI    P2, R0, R0, 25   # 0x156a
        ADDI             R2, R0, -19   # 0x156e
        SEL              R2, 2, R2, R5, R0   # 0x1572
        SEL              R2, 1, R2, R3, R0   # 0x1576
        MOV_P            R2, 0, R5, R0, R0   # 0x157a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x157e
        BRA_PRED         0, L1630   # 0x1582
        ADDI             R15, R15, -1   # 0x1586
        ST_LOCAL         R15, 28   # 0x158a
        C_MOV            R1, R10   # 0x158e
        C_MOV            R2, R11   # 0x1590
        C_MOV            R3, R10   # 0x1592
        C_MOV            R4, R13   # 0x1594
        CALL             R14, 129635   # 0x1596
        LD_LOCAL         R15, 28   # 0x159a
        LD_LOCAL         R11, 36   # 0x159e
        LD_LOCAL         R10, 32   # 0x15a2
        ADDI             R13, R13, -16   # 0x15a6
        C_BRA            L1540   # 0x15aa
L15ac:  LD_LOCAL         R2, 60   # 0x15ac
        ADDI48           R1, R0, 17664   # 0x15b0
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x15b6
        ADDI48           R0, R0, 17668   # 0x15ba
        MOVI             R1, 0   # 0x15c0
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x15c4
        ANDI             R1, R2, -2   # 0x15c8
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15cc
        LD_LOCAL         R7, 52   # 0x15d0
        LD_LOCAL         R14, 68   # 0x15d4
        BRA_PRED         0, L17aa   # 0x15d8
        LD_LOCAL         R6, 92   # 0x15dc
        MOVI             R1, 4095   # 0x15e0
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x15e4
        SETP_LT_NP       P0, R0, R1, R3   # 0x15e8
        BRA_PRED         0, L168c   # 0x15ec
        LD_LOCAL         R1, 60   # 0x15f0
        MOVI             R5, 9   # 0x15f4
        SETP_EQ_NPI      P0, R0, R1, 21   # 0x15f8
        LD_LOCAL         R1, 80   # 0x15fc
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1600
        LD_LOCAL         R2, 84   # 0x1604
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x1608
        SHRI             R4, R1, 16   # 0x160c
        SHLI             R2, R2, 16   # 0x1610
        C_OR             R2, R4   # 0x1614
        MOVI             R4, 65535   # 0x1616
        C_AND            R1, R4   # 0x161a
        MOVI             R4, 8   # 0x161c
        SEL              R4, 0, R4, R5, R0   # 0x1620
        C_ADD            R1, R3   # 0x1624
        SZ_GLOBAL_ST_8   R4, R2, R1, 0, 0   # 0x1626
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x162a
        C_BRA            L169c   # 0x162e
L1630:  LD_LOCAL         R2, 60   # 0x1630
        SETP_NE_NPI      P0, R0, R2, 11   # 0x1634
        BRA_PRED         0, L1660   # 0x1638
        SETP_NE_NPI      P0, R0, R0, 2   # 0x163c
        BRA_PRED         0, L1660   # 0x1640
        ADDI             R15, R15, -1   # 0x1644
        ST_LOCAL         R15, 28   # 0x1648
        LD_LOCAL         R0, 68   # 0x164c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1650
        LD_LOCAL         R1, 52   # 0x1654
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1658
        BRA              L1a1a   # 0x165c
L1660:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x1660
        LD_LOCAL         R7, 52   # 0x1664
        LD_LOCAL         R14, 68   # 0x1668
        BRA_PRED         0, L17e8   # 0x166c
        SETP_NE_NPI      P0, R0, R0, 1   # 0x1670
        LD_LOCAL         R6, 56   # 0x1674
        BRA_PRED         0, L199a   # 0x1678
        LD_PRED_LOCAL    1, 104   # 0x167c
        MOVI             R0, 0   # 0x1680
        BRA_PRED         4, L1afe   # 0x1684
        BRA              L1a4e   # 0x1688
L168c:  ADDI48           R1, R11, 27324   # 0x168c
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1692
        C_ADDI           R2, 1   # 0x1696
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1698
L169c:  ADDI             R1, R3, 1   # 0x169c
        MOVI48           R2, 4294967293   # 0x16a0
        MOVI             R4, 4094   # 0x16a6
        C_SUB            R2, R3   # 0x16aa
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x16ac
        C_MOV            R8, R6   # 0x16b0
        SETP_LT_NP       P0, R0, R4, R3   # 0x16b2
        BRA_PRED         0, L16e6   # 0x16b6
        LD_LOCAL         R3, 80   # 0x16ba
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x16be
        LD_LOCAL         R4, 84   # 0x16c2
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x16c6
        SHRI             R5, R3, 16   # 0x16ca
        SHLI             R4, R4, 16   # 0x16ce
        C_OR             R4, R5   # 0x16d2
        MOVI             R5, 65535   # 0x16d4
        C_AND            R3, R5   # 0x16d8
        C_ADD            R3, R1   # 0x16da
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x16dc
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x16e0
        C_BRA            L16f8   # 0x16e4
L16e6:  ADDI48           R3, R11, 27324   # 0x16e6
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x16ec
        C_ADDI           R4, 1   # 0x16f0
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x16f2
        C_MOV            R4, R1   # 0x16f6
L16f8:  ADDI             R3, R4, 1   # 0x16f8
        MOVI             R5, 4094   # 0x16fc
        ST_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x1700
        SETP_LT_NP       P0, R0, R5, R4   # 0x1704
        BRA_PRED         0, L173a   # 0x1708
        LD_LOCAL         R4, 80   # 0x170c
        C_SHRI           R2, 8   # 0x1710
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1712
        LD_LOCAL         R5, 84   # 0x1716
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x171a
        SHRI             R6, R4, 16   # 0x171e
        SHLI             R5, R5, 16   # 0x1722
        C_OR             R5, R6   # 0x1726
        MOVI             R6, 65535   # 0x1728
        C_AND            R4, R6   # 0x172c
        C_ADD            R3, R4   # 0x172e
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x1730
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x1734
        C_BRA            L174a   # 0x1738
L173a:  ADDI48           R2, R11, 27324   # 0x173a
        LD_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x1740
        C_ADDI           R4, 1   # 0x1744
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x1746
L174a:  ADDI             R2, R3, 1   # 0x174a
        ST_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x174e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1752
        MOVI             R0, 4094   # 0x1756
        SETP_LT_NP       P0, R0, R0, R3   # 0x175a
        BRA_PRED         4, L1774   # 0x175e
        ADDI48           R0, R11, 27324   # 0x1762
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1768
        C_ADDI           R1, 1   # 0x176c
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x176e
        C_BRA            L17a2   # 0x1772
L1774:  LD_LOCAL         R0, 80   # 0x1774
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1778
        LD_LOCAL         R1, 84   # 0x177c
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1780
        SHRI             R3, R0, 16   # 0x1784
        SHLI             R1, R1, 16   # 0x1788
        C_OR             R1, R3   # 0x178c
        MOVI             R3, 65535   # 0x178e
        C_AND            R0, R3   # 0x1792
        C_ADD            R0, R2   # 0x1794
        MOVI             R2, 5   # 0x1796
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x179a
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x179e
L17a2:  ADDI             R0, R2, 1   # 0x17a2
        ST_GLOBAL_IDX    R0, R10, R8, 0, 0   # 0x17a6
L17aa:  C_ADDI           R15, 1   # 0x17aa
        ST_LOCAL         R15, 28   # 0x17ac
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x17b0
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x17b4
        LD_LOCAL         R0, 76   # 0x17b8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x17bc
        LD_LOCAL         R1, 72   # 0x17c0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x17c4
        C_MOV            R1, R10   # 0x17c8
        C_MOV            R2, R11   # 0x17ca
        CALL             R14, 128241   # 0x17cc
        LD_LOCAL         R15, 28   # 0x17d0
        LD_LOCAL         R11, 36   # 0x17d4
        LD_LOCAL         R10, 32   # 0x17d8
        LD_LOCAL         R6, 56   # 0x17dc
        MOVI             R0, 6   # 0x17e0
        BRA              L1afe   # 0x17e4
L17e8:  LD_LOCAL         R0, 60   # 0x17e8
        SETP_NE_NPI      P0, R0, R0, 14   # 0x17ec
        ADDI48           R0, R1, 17660   # 0x17f0
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x17f6
        C_ADDI           R2, 1   # 0x17fa
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x17fc
        BRA_PRED         0, L183c   # 0x1800
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x1804
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1808
        LD_LOCAL         R0, 76   # 0x180c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1810
        LD_LOCAL         R1, 72   # 0x1814
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1818
        C_MOV            R1, R10   # 0x181c
        C_MOV            R2, R11   # 0x181e
        ST_LOCAL         R15, 28   # 0x1820
        CALL             R14, 128197   # 0x1824
        LD_LOCAL         R15, 28   # 0x1828
        LD_LOCAL         R11, 36   # 0x182c
        LD_LOCAL         R10, 32   # 0x1830
        MOVI             R0, 6   # 0x1834
        BRA              L1a42   # 0x1838
L183c:  ADDI48           R1, R1, 17656   # 0x183c
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1842
        SETP_LT_NPI      P0, R0, R3, 0   # 0x1846
        LD_LOCAL         R6, 56   # 0x184a
        BRA_PRED         0, L198e   # 0x184e
        LD_LOCAL         R8, 92   # 0x1852
        MOVI             R3, 4095   # 0x1856
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x185a
        SETP_LT_NP       P0, R0, R3, R2   # 0x185e
        BRA_PRED         0, L1896   # 0x1862
        LD_LOCAL         R3, 80   # 0x1866
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x186a
        LD_LOCAL         R4, 84   # 0x186e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1872
        SHRI             R5, R3, 16   # 0x1876
        SHLI             R4, R4, 16   # 0x187a
        C_OR             R4, R5   # 0x187e
        MOVI             R5, 65535   # 0x1880
        C_AND            R3, R5   # 0x1884
        C_ADD            R2, R3   # 0x1886
        MOVI             R3, 10   # 0x1888
        SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x188c
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x1890
        C_BRA            L18a6   # 0x1894
L1896:  ADDI48           R3, R11, 27324   # 0x1896
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x189c
        C_ADDI           R4, 1   # 0x18a0
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x18a2
L18a6:  C_ADDI           R2, 1   # 0x18a6
        MOVI             R5, 511   # 0x18a8
        ST_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x18ac
        ADDI48           R4, R11, 23172   # 0x18b0
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x18b6
        SETP_LT_NP       P0, R0, R5, R3   # 0x18ba
        BRA_PRED         0, L18dc   # 0x18be
        ADDI             R5, R3, 1   # 0x18c2
        ST_GLOBAL_IDX    R5, R10, R4, 0, 0   # 0x18c6
        C_SHLI           R3, 2   # 0x18ca
        C_ADD            R3, R11   # 0x18cc
        ADDI48           R3, R3, 21124   # 0x18ce
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x18d4
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x18d8
L18dc:  MOVI             R3, 4095   # 0x18dc
        SETP_LT_NP       P0, R0, R3, R2   # 0x18e0
        BRA_PRED         0, L191c   # 0x18e4
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x18e8
        LD_LOCAL         R3, 80   # 0x18ec
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x18f0
        LD_LOCAL         R4, 84   # 0x18f4
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x18f8
        SHRI             R5, R3, 16   # 0x18fc
        SHLI             R4, R4, 16   # 0x1900
        C_OR             R4, R5   # 0x1904
        MOVI             R5, 65535   # 0x1906
        C_AND            R3, R5   # 0x190a
        C_ADD            R2, R3   # 0x190c
        SZ_GLOBAL_ST_8   R1, R4, R2, 0, 0   # 0x190e
        LD_LOCAL         R8, 92   # 0x1912
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x1916
        C_BRA            L1930   # 0x191a
L191c:  ADDI48           R1, R11, 27324   # 0x191c
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1922
        C_ADDI           R3, 1   # 0x1926
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1928
        LD_LOCAL         R8, 92   # 0x192c
L1930:  ADDI             R1, R2, 1   # 0x1930
        MOVI             R3, 4094   # 0x1934
        ST_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x1938
        SETP_LT_NP       P0, R0, R3, R2   # 0x193c
        BRA_PRED         0, L1974   # 0x1940
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1944
        LD_LOCAL         R3, 80   # 0x1948
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x194c
        LD_LOCAL         R4, 84   # 0x1950
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1954
        SHRI             R5, R3, 16   # 0x1958
        SHLI             R4, R4, 16   # 0x195c
        C_OR             R4, R5   # 0x1960
        MOVI             R5, 65535   # 0x1962
        C_AND            R3, R5   # 0x1966
        C_ADD            R1, R3   # 0x1968
        SZ_GLOBAL_ST_8   R2, R4, R1, 0, 0   # 0x196a
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x196e
        C_BRA            L1984   # 0x1972
L1974:  ADDI48           R2, R11, 27324   # 0x1974
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x197a
        C_ADDI           R3, 1   # 0x197e
        ST_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x1980
L1984:  C_ADDI           R1, 1   # 0x1984
        ST_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x1986
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x198a
L198e:  LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x198e
        SETP_LE_NP       P0, R0, R2, R0   # 0x1992
        BRA_PRED         0, L19b8   # 0x1996
L199a:  ADDI48           R0, R11, 27324   # 0x199a
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x19a0
        C_ADDI           R1, 1   # 0x19a4
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x19a6
        MOVI             R0, 1   # 0x19aa
        LD_PRED_LOCAL    1, 100   # 0x19ae
        BRA_PRED         4, L1afe   # 0x19b2
        C_BRA            L1a4e   # 0x19b6
L19b8:  C_SUB            R0, R2   # 0x19b8
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x19ba
        SETP_LT_NPI      P0, R0, R0, 96   # 0x19be
        BRA_PRED         0, L19d8   # 0x19c2
        ADDI48           R0, R11, 27324   # 0x19c6
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x19cc
        C_ADDI           R1, 1   # 0x19d0
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x19d2
        C_BRA            L1a0a   # 0x19d6
L19d8:  ADDI             R1, R0, 1   # 0x19d8
        MOVI             R2, 0   # 0x19dc
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x19e0
        MOVI             R1, 12   # 0x19e4
        MADLO            R0, R0, R1, R11   # 0x19e8
        ADDI48           R1, R0, 19200   # 0x19ec
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x19f2
        ADDI48           R1, R0, 19204   # 0x19f6
        ADDI48           R0, R0, 19208   # 0x19fc
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1a02
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1a06
L1a0a:  ADDI             R15, R15, -1   # 0x1a0a
        ST_LOCAL         R15, 28   # 0x1a0e
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x1a12
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1a16
L1a1a:  LD_LOCAL         R0, 76   # 0x1a1a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1a1e
        LD_LOCAL         R1, 72   # 0x1a22
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1a26
        C_MOV            R1, R10   # 0x1a2a
        C_MOV            R2, R11   # 0x1a2c
        CALL             R14, 127936   # 0x1a2e
        LD_LOCAL         R15, 28   # 0x1a32
        LD_LOCAL         R11, 36   # 0x1a36
        LD_LOCAL         R10, 32   # 0x1a3a
        MOVI             R0, 7   # 0x1a3e
L1a42:  LD_PRED_LOCAL    1, 100   # 0x1a42
        LD_LOCAL         R6, 56   # 0x1a46
        BRA_PRED         4, L1afe   # 0x1a4a
L1a4e:  LD_LOCAL         R0, 64   # 0x1a4e
        ADDI             R3, R15, -1   # 0x1a52
        C_SHLI           R15, 4   # 0x1a56
        ADD              R13, R0, R15, R0   # 0x1a58
L1a5c:  SHLI             R0, R3, 4   # 0x1a5c
        MOVI             R2, 1   # 0x1a60
        C_ADD            R0, R11   # 0x1a64
        ADDI48           R0, R0, 17664   # 0x1a66
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1a6c
        ANDI             R1, R0, -2   # 0x1a70
        SETP_EQ_NPI      P0, R0, R1, 20   # 0x1a74
        ADDI             R1, R0, -22   # 0x1a78
        SETP_LT_U_NPI    P1, R0, R1, 16   # 0x1a7c
        SETP_LT_U_NPI    P2, R0, R0, 25   # 0x1a80
        ADDI             R0, R0, -19   # 0x1a84
        MOVI             R1, 0   # 0x1a88
        SEL              R0, 2, R0, R2, R0   # 0x1a8c
        SEL              R0, 1, R0, R1, R0   # 0x1a90
        MOV_P            R0, 0, R2, R0, R0   # 0x1a94
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1a98
        BRA_PRED         0, L1ac6   # 0x1a9c
        C_MOV            R1, R10   # 0x1aa0
        C_MOV            R2, R11   # 0x1aa2
        ST_LOCAL         R3, 28   # 0x1aa4
        C_MOV            R3, R10   # 0x1aa8
        C_MOV            R4, R13   # 0x1aaa
        CALL             R14, 128984   # 0x1aac
        LD_LOCAL         R3, 28   # 0x1ab0
        LD_LOCAL         R11, 36   # 0x1ab4
        LD_LOCAL         R10, 32   # 0x1ab8
        ADDI             R13, R13, -16   # 0x1abc
        ADDI             R3, R3, -1   # 0x1ac0
        C_BRA            L1a5c   # 0x1ac4
L1ac6:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1ac6
        LD_LOCAL         R6, 56   # 0x1aca
        BRA_PRED         0, L1ae6   # 0x1ace
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1ad2
        MOVI             R15, 1   # 0x1ad6
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x1ada
        MOVI             R0, 1   # 0x1ade
        BRA_PRED         0, L1afe   # 0x1ae2
L1ae6:  ADDI48           R0, R11, 27324   # 0x1ae6
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1aec
        ADDI             R15, R3, 1   # 0x1af0
        C_ADDI           R1, 1   # 0x1af4
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1af6
        MOVI             R0, 1   # 0x1afa
L1afe:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x1afe
        BRA_PRED         0, L131a   # 0x1b02
        SETP_EQ_NPI      P0, R0, R0, 6   # 0x1b06
        LD_LOCAL         R12, 52   # 0x1b0a
        MOVI             R1, 96   # 0x1b0e
        BRA_PRED         4, L1b2a   # 0x1b12
L1b16:  BRA              L0ea6   # 0x1b16
L1b1a:  ADDI48           R0, R11, 27324   # 0x1b1a
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1b20
        C_ADDI           R1, 1   # 0x1b24
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1b26
L1b2a:  LD_LOCAL         R14, 88   # 0x1b2a
        C_RET            224   # 0x1b2e
        ADDI48           R0, R2, 16384   # 0x1b30
        ST_LOCAL         R14, 172   # 0x1b36
        ST_LOCAL         R3, 168   # 0x1b3a
        MOVI             R3, 0   # 0x1b3e
        ST_LOCAL         R2, 140   # 0x1b42
        ST_LOCAL         R1, 136   # 0x1b46
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b4a
        ADDI48           R0, R2, 27284   # 0x1b4e
        ADDI48           R3, R2, 16388   # 0x1b54
        ST_LOCAL         R0, 156   # 0x1b5a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b5e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b62
        ADDI48           R0, R2, 27292   # 0x1b66
        ADDI48           R3, R2, 16392   # 0x1b6c
        ST_LOCAL         R0, 160   # 0x1b72
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b76
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b7a
        ADDI48           R3, R2, 27288   # 0x1b7e
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b84
        ST_LOCAL         R3, 164   # 0x1b88
        C_ADDI           R0, 1   # 0x1b8c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b8e
        ADDI48           R0, R2, 27336   # 0x1b92
        ADDI48           R3, R2, 27328   # 0x1b98
        ST_LOCAL         R0, 148   # 0x1b9e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1ba2
        ST_LOCAL         R3, 144   # 0x1ba6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1baa
        ADDI48           R0, R2, 27340   # 0x1bae
        ADDI48           R3, R2, 27332   # 0x1bb4
        ST_LOCAL         R0, 152   # 0x1bba
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bbe
        ST_LOCAL         R3, 132   # 0x1bc2
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bc6
        CALL             R14, 127730   # 0x1bca
        LD_LOCAL         R12, 144   # 0x1bce
        LD_LOCAL         R11, 136   # 0x1bd2
        LD_LOCAL         R10, 140   # 0x1bd6
        ADDI48           R0, R10, 27324   # 0x1bda
        ST_LOCAL         R0, 128   # 0x1be0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1be4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1be8
        BRA_PRED         0, L2e44   # 0x1bec
        MOVI             R14, 20   # 0x1bf0
        MOVI             R15, 65535   # 0x1bf4
        MOVI             R8, 4094   # 0x1bf8
        MOVI48           R9, 4294967295   # 0x1bfc
        MOVI             R7, 1   # 0x1c02
L1c06:  LD_GLOBAL_IDX    R4, R11, R12, 0, 0   # 0x1c06
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c0a
        BRA_PRED         0, L1c52   # 0x1c0e
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c12
        ADDI48           R6, R10, 27360   # 0x1c16
        ADDI48           R5, R10, 27352   # 0x1c1c
        ADDI48           R0, R10, 27356   # 0x1c22
        ST_LOCAL         R0, 108   # 0x1c28
        ST_LOCAL         R6, 116   # 0x1c2c
        ST_LOCAL         R5, 112   # 0x1c30
        BRA_PRED         0, L1c72   # 0x1c34
        MADLO            R0, R7, R14, R10   # 0x1c38
        ADDI48           R0, R0, 16364   # 0x1c3c
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1c42
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1c46
        BRA_PRED         4, L1c5a   # 0x1c4a
        BRA              L27d4   # 0x1c4e
L1c52:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c52
        BRA_PRED         0, L1cbe   # 0x1c56
L1c5a:  LD_LOCAL         R1, 128   # 0x1c5a
        MOVI             R0, 1   # 0x1c5e
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1c62
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1c66
        BRA_PRED         4, L2e2c   # 0x1c6a
        BRA              L2e34   # 0x1c6e
L1c72:  MOVI             R0, 3   # 0x1c72
        ST_LOCAL         R7, 124   # 0x1c76
        SETP_LT_NP       P0, R0, R0, R4   # 0x1c7a
        LD_LOCAL         R1, 148   # 0x1c7e
        LD_LOCAL         R7, 132   # 0x1c82
        BRA_PRED         4, L1d52   # 0x1c86
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1c8a
        BRA_PRED         0, L1ca2   # 0x1c8e
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1c92
        BRA_PRED         0, L1ea2   # 0x1c96
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1c9a
        BRA_PRED         0, L1f9a   # 0x1c9e
L1ca2:  LD_LOCAL         R0, 124   # 0x1ca2
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1ca6
        BRA_PRED         0, L1f06   # 0x1caa
        LD_LOCAL         R1, 128   # 0x1cae
        MOVI             R0, 1   # 0x1cb2
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1cb6
        BRA              L2e20   # 0x1cba
L1cbe:  MADLO            R0, R7, R14, R10   # 0x1cbe
        MOVI             R2, 1   # 0x1cc2
        C_ADDI           R7, 1   # 0x1cc6
        ADDI48           R1, R0, 16384   # 0x1cc8
        ST_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x1cce
        ADDI48           R2, R0, 16388   # 0x1cd2
        ADDI48           R0, R0, 16392   # 0x1cd8
        LD_LOCAL         R1, 156   # 0x1cde
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1ce2
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x1ce6
        LD_LOCAL         R1, 160   # 0x1cea
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1cee
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x1cf2
        ST_LOCAL         R7, 124   # 0x1cf6
        LD_LOCAL         R1, 164   # 0x1cfa
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1cfe
        C_ADDI           R0, 1   # 0x1d02
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d04
        LD_LOCAL         R0, 148   # 0x1d08
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d0c
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d10
        LD_LOCAL         R0, 152   # 0x1d14
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d18
        LD_LOCAL         R1, 132   # 0x1d1c
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d20
        C_MOV            R1, R11   # 0x1d24
        C_MOV            R2, R10   # 0x1d26
        CALL             R14, 127555   # 0x1d28
        LD_LOCAL         R7, 124   # 0x1d2c
        LD_LOCAL         R12, 144   # 0x1d30
        LD_LOCAL         R11, 136   # 0x1d34
        LD_LOCAL         R10, 140   # 0x1d38
        MOVI48           R9, 4294967295   # 0x1d3c
        MOVI             R8, 4094   # 0x1d42
        MOVI             R15, 65535   # 0x1d46
        MOVI             R14, 20   # 0x1d4a
        BRA              L227c   # 0x1d4e
L1d52:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d52
        BRA_PRED         0, L1f6e   # 0x1d56
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d5a
        BRA_PRED         4, L1f9a   # 0x1d5e
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d62
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d66
        LD_LOCAL         R0, 152   # 0x1d6a
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d6e
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1d72
        C_MOV            R1, R11   # 0x1d76
        C_MOV            R2, R10   # 0x1d78
        CALL             R14, 127514   # 0x1d7a
        LD_LOCAL         R12, 144   # 0x1d7e
        LD_LOCAL         R11, 136   # 0x1d82
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d86
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1d8a
        BRA_PRED         4, L228c   # 0x1d8e
        LD_LOCAL         R1, 132   # 0x1d92
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d96
        ST_LOCAL         R0, 120   # 0x1d9a
        LD_LOCAL         R0, 148   # 0x1d9e
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1da2
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1da6
        LD_LOCAL         R0, 152   # 0x1daa
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1dae
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1db2
        C_MOV            R1, R11   # 0x1db6
        LD_LOCAL         R2, 140   # 0x1db8
        CALL             R14, 127481   # 0x1dbc
        LD_LOCAL         R12, 144   # 0x1dc0
        LD_LOCAL         R11, 136   # 0x1dc4
        LD_GLOBAL_IDX    R13, R11, R12, 0, 0   # 0x1dc8
        SETP_NE_NPI      P0, R0, R13, 16   # 0x1dcc
        BRA_PRED         0, L1e16   # 0x1dd0
        LD_LOCAL         R0, 148   # 0x1dd4
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1dd8
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1ddc
        LD_LOCAL         R0, 152   # 0x1de0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1de4
        LD_LOCAL         R1, 132   # 0x1de8
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1dec
        C_MOV            R1, R11   # 0x1df0
        LD_LOCAL         R2, 140   # 0x1df2
        ST_LOCAL         R13, 176   # 0x1df6
        CALL             R14, 127450   # 0x1dfa
        LD_LOCAL         R1, 136   # 0x1dfe
        LD_LOCAL         R2, 140   # 0x1e02
        CALL             R14, 129054   # 0x1e06
        LD_LOCAL         R13, 176   # 0x1e0a
        LD_LOCAL         R12, 144   # 0x1e0e
        LD_LOCAL         R11, 136   # 0x1e12
L1e16:  LD_LOCAL         R0, 160   # 0x1e16
        MOVI             R14, 20   # 0x1e1a
        LD_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x1e1e
        MOVI             R15, 65535   # 0x1e22
        MOVI             R8, 4094   # 0x1e26
        MOVI48           R9, 4294967295   # 0x1e2a
        ADDI             R2, R1, 1   # 0x1e30
        ST_LOCAL         R2, 176   # 0x1e34
        ST_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x1e38
        MOVI             R0, 24   # 0x1e3c
        LD_LOCAL         R2, 120   # 0x1e40
        LD_LOCAL         R10, 140   # 0x1e44
        MADLO            R0, R2, R0, R10   # 0x1e48
        LD_GLOBAL_IDX    R3, R11, R0, 0, 12   # 0x1e4c
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e50
        LD_LOCAL         R7, 132   # 0x1e54
        LD_LOCAL         R6, 116   # 0x1e58
        BRA_PRED         0, L1e90   # 0x1e5c
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e60
        BRA_PRED         0, L1e7c   # 0x1e64
        LD_GLOBAL_IDX    R4, R11, R0, 0, 20   # 0x1e68
        LD_LOCAL         R5, 164   # 0x1e6c
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x1e70
        SETP_NE_NP       P0, R0, R4, R5   # 0x1e74
        BRA_PRED         4, L1e90   # 0x1e78
L1e7c:  LD_LOCAL         R4, 156   # 0x1e7c
        MOVI             R5, 256   # 0x1e80
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x1e84
        SETP_LT_NP       P0, R0, R4, R5   # 0x1e88
        BRA_PRED         0, L2436   # 0x1e8c
L1e90:  LD_LOCAL         R4, 128   # 0x1e90
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x1e94
        C_ADDI           R3, 1   # 0x1e98
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x1e9a
        BRA              L2496   # 0x1e9e
L1ea2:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1ea2
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1ea6
        LD_LOCAL         R0, 152   # 0x1eaa
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1eae
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1eb2
        C_MOV            R1, R11   # 0x1eb6
        C_MOV            R2, R10   # 0x1eb8
        CALL             R14, 127354   # 0x1eba
        LD_LOCAL         R1, 136   # 0x1ebe
        LD_LOCAL         R2, 140   # 0x1ec2
        CALL             R14, 128958   # 0x1ec6
        LD_LOCAL         R6, 116   # 0x1eca
        LD_LOCAL         R11, 136   # 0x1ece
        MOVI             R0, 4095   # 0x1ed2
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x1ed6
        SETP_LT_NP       P0, R0, R0, R1   # 0x1eda
        BRA_PRED         0, L2092   # 0x1ede
        LD_LOCAL         R5, 112   # 0x1ee2
        MOVI             R15, 65535   # 0x1ee6
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x1eea
        LD_LOCAL         R2, 108   # 0x1eee
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x1ef2
        SHRI             R3, R0, 16   # 0x1ef6
        C_AND            R0, R15   # 0x1efa
        C_ADD            R0, R1   # 0x1efc
        MOVI             R1, 11   # 0x1efe
        BRA              L2066   # 0x1f02
L1f06:  ST_LOCAL         R4, 176   # 0x1f06
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x1f0a
        ST_LOCAL         R0, 120   # 0x1f0e
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1f12
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1f16
        LD_LOCAL         R0, 152   # 0x1f1a
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1f1e
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1f22
        C_MOV            R1, R11   # 0x1f26
        C_MOV            R2, R10   # 0x1f28
        CALL             R14, 127298   # 0x1f2a
        LD_LOCAL         R3, 144   # 0x1f2e
        LD_LOCAL         R1, 136   # 0x1f32
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f36
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1f3a
        BRA_PRED         4, L20c6   # 0x1f3e
        LD_LOCAL         R0, 148   # 0x1f42
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f46
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f4a
        LD_LOCAL         R0, 152   # 0x1f4e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f52
        LD_LOCAL         R2, 132   # 0x1f56
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f5a
        LD_LOCAL         R2, 140   # 0x1f5e
        CALL             R14, 127270   # 0x1f62
        LD_LOCAL         R1, 136   # 0x1f66
        BRA              L20d4   # 0x1f6a
L1f6e:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1f6e
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1f72
        BRA_PRED         0, L1f9a   # 0x1f76
        LD_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1f7a
        MOVI             R1, 24   # 0x1f7e
        MADLO            R0, R0, R1, R10   # 0x1f82
        LD_GLOBAL_IDX    R1, R11, R0, 0, 12   # 0x1f86
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1f8a
        BRA_PRED         0, L22c8   # 0x1f8e
        LD_GLOBAL_IDX    R0, R11, R0, 0, 16   # 0x1f92
        BRA              L22d8   # 0x1f96
L1f9a:  ANDI             R0, R4, -2   # 0x1f9a
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1f9e
        BRA_PRED         0, L201e   # 0x1fa2
        LD_LOCAL         R1, 124   # 0x1fa6
L1faa:  C_MOV            R3, R1   # 0x1faa
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1fac
        BRA_PRED         0, L22b8   # 0x1fb0
        ADDI             R1, R3, -1   # 0x1fb4
        MADLO            R0, R1, R14, R10   # 0x1fb8
        ADDI48           R2, R0, 16384   # 0x1fbc
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x1fc2
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1fc6
        BRA_PRED         4, L1faa   # 0x1fca
        SETP_NE_NPI      P0, R0, R4, 9   # 0x1fce
        ST_LOCAL         R3, 120   # 0x1fd2
        BRA_PRED         0, L23fc   # 0x1fd6
        ADDI48           R0, R0, 16392   # 0x1fda
        MOVI             R1, 4095   # 0x1fe0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1fe4
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x1fe8
        SETP_LT_NP       P0, R0, R1, R2   # 0x1fec
        LD_LOCAL         R14, 108   # 0x1ff0
        BRA_PRED         0, L256e   # 0x1ff4
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x1ff8
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x1ffc
        SHRI             R4, R1, 16   # 0x2000
        SHLI             R3, R3, 16   # 0x2004
        C_AND            R1, R15   # 0x2008
        C_OR             R3, R4   # 0x200a
        C_ADD            R1, R2   # 0x200c
        MOVI             R2, 7   # 0x200e
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x2012
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2016
        BRA              L257a   # 0x201a
L201e:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x201e
        BRA_PRED         0, L275a   # 0x2022
        C_MOV            R1, R11   # 0x2026
        C_MOV            R2, R10   # 0x2028
        CALL             R14, 128780   # 0x202a
        LD_LOCAL         R6, 116   # 0x202e
        LD_LOCAL         R11, 136   # 0x2032
        MOVI             R0, 4095   # 0x2036
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x203a
        SETP_LT_NP       P0, R0, R0, R1   # 0x203e
        BRA_PRED         0, L2092   # 0x2042
        LD_LOCAL         R5, 112   # 0x2046
        MOVI             R15, 65535   # 0x204a
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x204e
        LD_LOCAL         R2, 108   # 0x2052
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2056
        SHRI             R3, R0, 16   # 0x205a
        C_AND            R0, R15   # 0x205e
        C_ADD            R0, R1   # 0x2060
        MOVI             R1, 5   # 0x2062
L2066:  SHLI             R2, R2, 16   # 0x2066
        C_OR             R2, R3   # 0x206a
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x206c
        MOVI             R14, 20   # 0x2070
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2074
        LD_LOCAL         R10, 140   # 0x2078
        LD_LOCAL         R12, 144   # 0x207c
        LD_LOCAL         R7, 132   # 0x2080
        MOVI             R8, 4094   # 0x2084
        MOVI48           R9, 4294967295   # 0x2088
        BRA              L2562   # 0x208e
L2092:  LD_LOCAL         R2, 128   # 0x2092
        MOVI             R14, 20   # 0x2096
        LD_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x209a
        MOVI             R15, 65535   # 0x209e
        MOVI             R8, 4094   # 0x20a2
        MOVI48           R9, 4294967295   # 0x20a6
        C_ADDI           R0, 1   # 0x20ac
        ST_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x20ae
        LD_LOCAL         R10, 140   # 0x20b2
        LD_LOCAL         R12, 144   # 0x20b6
        LD_LOCAL         R7, 132   # 0x20ba
        LD_LOCAL         R5, 112   # 0x20be
        BRA              L2562   # 0x20c2
L20c6:  LD_LOCAL         R2, 128   # 0x20c6
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20ca
        C_ADDI           R0, 1   # 0x20ce
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20d0
L20d4:  LD_LOCAL         R2, 140   # 0x20d4
        CALL             R14, 128693   # 0x20d8
        LD_LOCAL         R11, 136   # 0x20dc
        LD_LOCAL         R12, 144   # 0x20e0
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x20e4
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x20e8
        BRA_PRED         4, L2120   # 0x20ec
        LD_LOCAL         R0, 148   # 0x20f0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x20f4
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x20f8
        LD_LOCAL         R0, 152   # 0x20fc
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2100
        LD_LOCAL         R1, 132   # 0x2104
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2108
        C_MOV            R1, R11   # 0x210c
        LD_LOCAL         R2, 140   # 0x210e
        CALL             R14, 127054   # 0x2112
        LD_LOCAL         R12, 144   # 0x2116
        LD_LOCAL         R11, 136   # 0x211a
        C_BRA            L212e   # 0x211e
L2120:  LD_LOCAL         R1, 128   # 0x2120
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2124
        C_ADDI           R0, 1   # 0x2128
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x212a
L212e:  LD_LOCAL         R7, 124   # 0x212e
        LD_LOCAL         R6, 116   # 0x2132
        LD_LOCAL         R5, 112   # 0x2136
        LD_LOCAL         R0, 176   # 0x213a
        MOVI             R1, 2   # 0x213e
        MOVI             R14, 20   # 0x2142
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x2146
        MOVI             R0, 4   # 0x214a
        MOVI             R15, 65535   # 0x214e
        MOVI             R8, 4094   # 0x2152
        MOVI48           R9, 4294967295   # 0x2156
        SEL              R1, 0, R1, R0, R0   # 0x215c
        LD_LOCAL         R10, 140   # 0x2160
        MADLO            R0, R7, R14, R10   # 0x2164
        ADDI48           R2, R0, 16384   # 0x2168
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x216e
        MOVI             R1, 4095   # 0x2172
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2176
        SETP_LT_NP       P0, R0, R1, R3   # 0x217a
        BRA_PRED         0, L21aa   # 0x217e
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2182
        LD_LOCAL         R2, 108   # 0x2186
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x218a
        SHRI             R4, R1, 16   # 0x218e
        C_AND            R1, R15   # 0x2192
        C_ADD            R1, R3   # 0x2194
        MOVI             R3, 6   # 0x2196
        SHLI             R2, R2, 16   # 0x219a
        C_OR             R2, R4   # 0x219e
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x21a0
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x21a4
        C_BRA            L21b8   # 0x21a8
L21aa:  LD_LOCAL         R2, 128   # 0x21aa
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x21ae
        C_ADDI           R1, 1   # 0x21b2
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x21b4
L21b8:  ADDI             R1, R3, 1   # 0x21b8
        MOVI48           R2, 4294967293   # 0x21bc
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x21c2
        C_SUB            R2, R3   # 0x21c6
        SETP_LT_NP       P0, R0, R8, R3   # 0x21c8
        BRA_PRED         0, L21f4   # 0x21cc
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x21d0
        LD_LOCAL         R4, 108   # 0x21d4
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x21d8
        SHRI             R5, R3, 16   # 0x21dc
        C_AND            R3, R15   # 0x21e0
        C_ADD            R3, R1   # 0x21e2
        SHLI             R4, R4, 16   # 0x21e4
        C_OR             R4, R5   # 0x21e8
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x21ea
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x21ee
        C_BRA            L2204   # 0x21f2
L21f4:  LD_LOCAL         R4, 128   # 0x21f4
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x21f8
        C_ADDI           R3, 1   # 0x21fc
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x21fe
        C_MOV            R4, R1   # 0x2202
L2204:  ADDI             R3, R4, 1   # 0x2204
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2208
        SETP_LT_NP       P0, R0, R8, R4   # 0x220c
        BRA_PRED         0, L2242   # 0x2210
        LD_LOCAL         R4, 112   # 0x2214
        C_SHRI           R2, 8   # 0x2218
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x221a
        LD_LOCAL         R5, 108   # 0x221e
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x2222
        SHRI             R6, R4, 16   # 0x2226
        C_AND            R4, R15   # 0x222a
        C_ADD            R3, R4   # 0x222c
        SHLI             R5, R5, 16   # 0x222e
        C_OR             R5, R6   # 0x2232
        LD_LOCAL         R6, 116   # 0x2234
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x2238
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x223c
        C_BRA            L2250   # 0x2240
L2242:  LD_LOCAL         R4, 128   # 0x2242
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2246
        C_ADDI           R2, 1   # 0x224a
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x224c
L2250:  LD_LOCAL         R4, 120   # 0x2250
        ADDI             R2, R3, 1   # 0x2254
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2258
        ADDI48           R2, R0, 16388   # 0x225c
        C_ADDI           R7, 1   # 0x2262
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2264
        ADDI48           R1, R0, 16392   # 0x2268
        ADDI48           R0, R0, 16396   # 0x226e
        ST_GLOBAL_IDX    R4, R11, R1, 0, 0   # 0x2274
        ST_GLOBAL_IDX    R9, R11, R0, 0, 0   # 0x2278
L227c:  MOVI             R0, 3   # 0x227c
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2280
        BRA_PRED         4, L2e2c   # 0x2284
        BRA              L2e34   # 0x2288
L228c:  LD_LOCAL         R1, 128   # 0x228c
        MOVI             R14, 20   # 0x2290
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2294
        MOVI             R15, 65535   # 0x2298
        MOVI             R8, 4094   # 0x229c
        MOVI48           R9, 4294967295   # 0x22a0
        C_ADDI           R0, 1   # 0x22a6
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x22a8
        MOVI             R0, 1   # 0x22ac
        LD_LOCAL         R10, 140   # 0x22b0
        BRA              L2e20   # 0x22b4
L22b8:  LD_LOCAL         R0, 128   # 0x22b8
        MOVI             R1, 1   # 0x22bc
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x22c0
        BRA              L274e   # 0x22c4
L22c8:  LD_LOCAL         R0, 128   # 0x22c8
        MOVI             R1, 1   # 0x22cc
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x22d0
        MOVI             R0, 0   # 0x22d4
L22d8:  ST_LOCAL         R0, 120   # 0x22d8
        MOVI             R0, 16   # 0x22dc
        LD_LOCAL         R1, 152   # 0x22e0
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x22e4
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x22e8
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x22ec
        C_MOV            R1, R11   # 0x22f0
        C_MOV            R2, R10   # 0x22f2
        CALL             R14, 126813   # 0x22f4
        LD_LOCAL         R0, 136   # 0x22f8
        LD_LOCAL         R1, 148   # 0x22fc
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2300
        LD_LOCAL         R1, 136   # 0x2304
        LD_LOCAL         R2, 144   # 0x2308
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x230c
        LD_LOCAL         R0, 136   # 0x2310
        LD_LOCAL         R1, 152   # 0x2314
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2318
        LD_LOCAL         R1, 136   # 0x231c
        LD_LOCAL         R2, 132   # 0x2320
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2324
        LD_LOCAL         R1, 136   # 0x2328
        LD_LOCAL         R2, 140   # 0x232c
        CALL             R14, 126783   # 0x2330
        LD_LOCAL         R1, 136   # 0x2334
        LD_LOCAL         R2, 140   # 0x2338
        CALL             R14, 128387   # 0x233c
        LD_LOCAL         R11, 136   # 0x2340
        LD_LOCAL         R6, 116   # 0x2344
        MOVI             R1, 4095   # 0x2348
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x234c
        SETP_LT_NP       P0, R0, R1, R0   # 0x2350
        BRA_PRED         0, L2392   # 0x2354
        LD_LOCAL         R5, 112   # 0x2358
        MOVI             R15, 65535   # 0x235c
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2360
        LD_LOCAL         R2, 108   # 0x2364
        MOVI             R8, 4094   # 0x2368
        MOVI48           R9, 4294967295   # 0x236c
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2372
        SHRI             R3, R1, 16   # 0x2376
        C_AND            R1, R15   # 0x237a
        C_ADD            R0, R1   # 0x237c
        MOVI             R1, 4   # 0x237e
        SHLI             R2, R2, 16   # 0x2382
        C_OR             R2, R3   # 0x2386
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x2388
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x238c
        C_BRA            L23b2   # 0x2390
L2392:  LD_LOCAL         R2, 128   # 0x2392
        MOVI             R15, 65535   # 0x2396
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x239a
        MOVI             R8, 4094   # 0x239e
        MOVI48           R9, 4294967295   # 0x23a2
        C_ADDI           R1, 1   # 0x23a8
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x23aa
        LD_LOCAL         R5, 112   # 0x23ae
L23b2:  ADDI             R1, R0, 1   # 0x23b2
        MOVI             R14, 20   # 0x23b6
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x23ba
        SETP_LT_NP       P0, R0, R8, R0   # 0x23be
        LD_LOCAL         R10, 140   # 0x23c2
        LD_LOCAL         R12, 144   # 0x23c6
        LD_LOCAL         R7, 132   # 0x23ca
        BRA_PRED         0, L2554   # 0x23ce
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x23d2
        LD_LOCAL         R2, 108   # 0x23d6
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x23da
        SHRI             R3, R0, 16   # 0x23de
        C_AND            R0, R15   # 0x23e2
        C_ADD            R0, R1   # 0x23e4
        LD_LOCAL         R1, 120   # 0x23e6
        SHLI             R2, R2, 16   # 0x23ea
        C_OR             R2, R3   # 0x23ee
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x23f0
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x23f4
        BRA              L2562   # 0x23f8
L23fc:  LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x23fc
        MOVI             R1, 4095   # 0x2400
        SETP_LT_NP       P0, R0, R1, R3   # 0x2404
        LD_LOCAL         R9, 108   # 0x2408
        BRA_PRED         0, L25b0   # 0x240c
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2410
        LD_GLOBAL_IDX    R2, R11, R9, 0, 0   # 0x2414
        SHRI             R4, R1, 16   # 0x2418
        SHLI             R2, R2, 16   # 0x241c
        C_AND            R1, R15   # 0x2420
        C_OR             R2, R4   # 0x2422
        C_ADD            R1, R3   # 0x2424
        MOVI             R3, 7   # 0x2426
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x242a
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x242e
        BRA              L25bc   # 0x2432
L2436:  LD_LOCAL         R6, 156   # 0x2436
        ADDI             R5, R4, 1   # 0x243a
        ST_GLOBAL_IDX    R5, R11, R6, 0, 0   # 0x243e
        C_SHLI           R4, 4   # 0x2442
        C_ADD            R4, R10   # 0x2444
        ADDI48           R5, R4, 12288   # 0x2446
        LD_LOCAL         R6, 116   # 0x244c
        LD_LOCAL         R2, 120   # 0x2450
        ST_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2454
        ADDI48           R5, R4, 12292   # 0x2458
        ST_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x245e
        ADDI48           R5, R4, 12296   # 0x2462
        ADDI48           R4, R4, 12300   # 0x2468
        LD_GLOBAL_IDX    R3, R11, R0, 0, 16   # 0x246e
        ST_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2472
        LD_GLOBAL_IDX    R3, R11, R0, 0, 20   # 0x2476
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x247a
        MOVI             R3, 4   # 0x247e
        ST_GLOBAL_IDX    R3, R11, R0, 0, 12   # 0x2482
        ST_GLOBAL_IDX    R1, R11, R0, 0, 16   # 0x2486
        LD_LOCAL         R3, 164   # 0x248a
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x248e
        ST_GLOBAL_IDX    R3, R11, R0, 0, 20   # 0x2492
L2496:  ADDI48           R3, R10, 27296   # 0x2496
        LD_GLOBAL_IDX    R4, R11, R3, 0, 0   # 0x249c
        SETP_LT_NP       P0, R0, R1, R4   # 0x24a0
        LD_LOCAL         R5, 112   # 0x24a4
        BRA_PRED         0, L24b4   # 0x24a8
        LD_LOCAL         R2, 176   # 0x24ac
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x24b0
L24b4:  MOVI             R2, 255   # 0x24b4
        SETP_LT_NP       P0, R0, R1, R2   # 0x24b8
        BRA_PRED         0, L24ce   # 0x24bc
        LD_LOCAL         R2, 128   # 0x24c0
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x24c4
        C_ADDI           R1, 1   # 0x24c8
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x24ca
L24ce:  SETP_NE_NPI      P0, R0, R13, 16   # 0x24ce
        BRA_PRED         0, L275a   # 0x24d2
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x24d6
        MOVI             R1, 4095   # 0x24da
        SETP_LT_NP       P0, R0, R1, R2   # 0x24de
        BRA_PRED         0, L250e   # 0x24e2
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x24e6
        LD_LOCAL         R3, 108   # 0x24ea
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x24ee
        SHRI             R4, R1, 16   # 0x24f2
        C_AND            R1, R15   # 0x24f6
        C_ADD            R1, R2   # 0x24f8
        MOVI             R2, 4   # 0x24fa
        SHLI             R3, R3, 16   # 0x24fe
        C_OR             R3, R4   # 0x2502
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x2504
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2508
        C_BRA            L251c   # 0x250c
L250e:  LD_LOCAL         R3, 128   # 0x250e
        LD_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2512
        C_ADDI           R1, 1   # 0x2516
        ST_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2518
L251c:  ADDI             R1, R2, 1   # 0x251c
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2520
        SETP_LT_NP       P0, R0, R8, R2   # 0x2524
        BRA_PRED         0, L2554   # 0x2528
        LD_GLOBAL_IDX    R0, R11, R0, 0, 16   # 0x252c
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2530
        LD_LOCAL         R3, 108   # 0x2534
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2538
        SHRI             R4, R2, 16   # 0x253c
        C_AND            R2, R15   # 0x2540
        C_ADD            R1, R2   # 0x2542
        SHLI             R3, R3, 16   # 0x2544
        C_OR             R3, R4   # 0x2548
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x254a
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x254e
        C_BRA            L2562   # 0x2552
L2554:  LD_LOCAL         R2, 128   # 0x2554
        LD_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x2558
        C_ADDI           R0, 1   # 0x255c
        ST_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x255e
L2562:  ADDI             R0, R1, 1   # 0x2562
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2566
        BRA              L275a   # 0x256a
L256e:  LD_LOCAL         R1, 128   # 0x256e
        MOVI             R3, 1   # 0x2572
        ST_GLOBAL_IDX    R3, R11, R1, 0, 0   # 0x2576
L257a:  ADDI             R1, R2, 1   # 0x257a
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x257e
        C_SUB            R0, R2   # 0x2582
        ADDI             R0, R0, -3   # 0x2584
        SETP_LT_NP       P0, R0, R8, R2   # 0x2588
        BRA_PRED         0, L25f4   # 0x258c
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2590
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x2594
        SHRI             R4, R2, 16   # 0x2598
        SHLI             R3, R3, 16   # 0x259c
        C_AND            R2, R15   # 0x25a0
        C_OR             R3, R4   # 0x25a2
        C_ADD            R1, R2   # 0x25a4
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x25a6
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x25aa
        C_BRA            L2602   # 0x25ae
L25b0:  LD_LOCAL         R1, 128   # 0x25b0
        MOVI             R2, 1   # 0x25b4
        ST_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x25b8
L25bc:  ADDI             R1, R3, 1   # 0x25bc
        MOVI48           R2, 4294967293   # 0x25c0
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x25c6
        C_SUB            R2, R3   # 0x25ca
        SETP_LT_NP       P0, R0, R8, R3   # 0x25cc
        BRA_PRED         0, L2634   # 0x25d0
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x25d4
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x25d8
        SHRI             R5, R3, 16   # 0x25dc
        SHLI             R4, R4, 16   # 0x25e0
        C_AND            R3, R15   # 0x25e4
        C_OR             R4, R5   # 0x25e6
        C_ADD            R3, R1   # 0x25e8
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x25ea
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x25ee
        C_BRA            L2644   # 0x25f2
L25f4:  LD_LOCAL         R3, 128   # 0x25f4
        LD_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x25f8
        C_ADDI           R2, 1   # 0x25fc
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x25fe
L2602:  ADDI             R2, R1, 1   # 0x2602
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2606
        SETP_LT_NP       P0, R0, R8, R1   # 0x260a
        BRA_PRED         0, L2680   # 0x260e
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2612
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x2616
        C_SHRI           R0, 8   # 0x261a
        SHRI             R4, R1, 16   # 0x261c
        SHLI             R3, R3, 16   # 0x2620
        C_AND            R1, R15   # 0x2624
        C_OR             R3, R4   # 0x2626
        C_ADD            R1, R2   # 0x2628
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x262a
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x262e
        C_BRA            L268e   # 0x2632
L2634:  LD_LOCAL         R4, 128   # 0x2634
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2638
        C_ADDI           R3, 1   # 0x263c
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x263e
        C_MOV            R4, R1   # 0x2642
L2644:  ADDI             R3, R4, 1   # 0x2644
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2648
        SETP_LT_NP       P0, R0, R8, R4   # 0x264c
        BRA_PRED         0, L269c   # 0x2650
        LD_LOCAL         R14, 112   # 0x2654
        C_SHRI           R2, 8   # 0x2658
        LD_GLOBAL_IDX    R4, R11, R14, 0, 0   # 0x265a
        LD_GLOBAL_IDX    R5, R11, R9, 0, 0   # 0x265e
        SHRI             R6, R4, 16   # 0x2662
        SHLI             R5, R5, 16   # 0x2666
        C_AND            R4, R15   # 0x266a
        C_OR             R5, R6   # 0x266c
        LD_LOCAL         R6, 116   # 0x266e
        C_ADD            R3, R4   # 0x2672
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x2674
        C_MOV            R5, R14   # 0x2678
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x267a
        C_BRA            L26ae   # 0x267e
L2680:  LD_LOCAL         R1, 128   # 0x2680
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2684
        C_ADDI           R0, 1   # 0x2688
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x268a
L268e:  LD_LOCAL         R1, 148   # 0x268e
        ADDI             R0, R2, 1   # 0x2692
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2696
        C_BRA            L2704   # 0x269a
L269c:  LD_LOCAL         R4, 128   # 0x269c
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x26a0
        C_ADDI           R2, 1   # 0x26a4
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x26a6
        LD_LOCAL         R5, 112   # 0x26aa
L26ae:  ADDI             R2, R3, 1   # 0x26ae
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x26b2
        ADDI48           R0, R0, 16396   # 0x26b6
        LD_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x26bc
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x26c0
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x26c4
        C_MOV            R6, R5   # 0x26c8
        SHRI             R5, R3, 16   # 0x26ca
        SHLI             R4, R4, 16   # 0x26ce
        C_AND            R3, R15   # 0x26d2
        C_OR             R4, R5   # 0x26d4
        C_ADD            R3, R1   # 0x26d6
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x26d8
        LD_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x26dc
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x26e0
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x26e4
        SHRI             R5, R3, 16   # 0x26e8
        SHLI             R4, R4, 16   # 0x26ec
        C_AND            R3, R15   # 0x26f0
        C_SHRI           R2, 8   # 0x26f2
        C_OR             R4, R5   # 0x26f4
        C_ADD            R3, R1   # 0x26f6
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 1   # 0x26f8
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x26fc
        LD_LOCAL         R1, 148   # 0x2700
L2704:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2704
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2708
        LD_LOCAL         R0, 152   # 0x270c
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2710
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x2714
        C_MOV            R1, R11   # 0x2718
        C_MOV            R2, R10   # 0x271a
        CALL             R14, 126281   # 0x271c
        LD_LOCAL         R7, 132   # 0x2720
        LD_LOCAL         R12, 144   # 0x2724
        LD_LOCAL         R11, 136   # 0x2728
        LD_LOCAL         R10, 140   # 0x272c
        LD_LOCAL         R6, 116   # 0x2730
        LD_LOCAL         R5, 112   # 0x2734
        LD_LOCAL         R3, 120   # 0x2738
        MOVI             R14, 20   # 0x273c
        MOVI             R15, 65535   # 0x2740
        MOVI             R8, 4094   # 0x2744
        MOVI48           R9, 4294967295   # 0x2748
L274e:  MOVI             R0, 1   # 0x274e
        SETP_LT_NP       P0, R0, R0, R3   # 0x2752
        BRA_PRED         4, L2e20   # 0x2756
L275a:  LD_GLOBAL_IDX    R2, R11, R12, 0, 0   # 0x275a
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x275e
        BRA_PRED         4, L27b6   # 0x2762
        LD_LOCAL         R0, 148   # 0x2766
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x276a
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x276e
        LD_LOCAL         R0, 152   # 0x2772
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2776
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x277a
        C_MOV            R1, R11   # 0x277e
        ST_LOCAL         R2, 120   # 0x2780
        C_MOV            R2, R10   # 0x2784
        CALL             R14, 126228   # 0x2786
        LD_LOCAL         R2, 120   # 0x278a
        LD_LOCAL         R5, 112   # 0x278e
        LD_LOCAL         R6, 116   # 0x2792
        LD_LOCAL         R12, 144   # 0x2796
        LD_LOCAL         R11, 136   # 0x279a
        LD_LOCAL         R10, 140   # 0x279e
        MOVI48           R9, 4294967295   # 0x27a2
        MOVI             R8, 4094   # 0x27a8
        MOVI             R15, 65535   # 0x27ac
        MOVI             R14, 20   # 0x27b0
        C_BRA            L27c4   # 0x27b4
L27b6:  LD_LOCAL         R1, 128   # 0x27b6
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x27ba
        C_ADDI           R0, 1   # 0x27be
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x27c0
L27c4:  LD_LOCAL         R7, 124   # 0x27c4
        SETP_NE_NPI      P0, R0, R2, 15   # 0x27c8
        MOVI             R0, 1   # 0x27cc
        BRA_PRED         0, L2e16   # 0x27d0
L27d4:  LD_LOCAL         R13, 132   # 0x27d4
L27d8:  MADLO            R0, R7, R14, R10   # 0x27d8
        ST_LOCAL         R0, 120   # 0x27dc
        ADDI48           R0, R0, 16364   # 0x27e0
        LD_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x27e6
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x27ea
        BRA_PRED         0, L284a   # 0x27ee
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x27f2
        BRA_PRED         0, L2a48   # 0x27f6
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x27fa
        BRA_PRED         4, L2bc2   # 0x27fe
        LD_LOCAL         R0, 120   # 0x2802
        MOVI             R1, 4095   # 0x2806
        ADDI48           R0, R0, 16372   # 0x280a
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2810
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2814
        SETP_LT_NP       P0, R0, R1, R2   # 0x2818
        BRA_PRED         0, L2a8e   # 0x281c
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2820
        LD_LOCAL         R3, 108   # 0x2824
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2828
        SHRI             R4, R1, 16   # 0x282c
        C_AND            R1, R15   # 0x2830
        C_ADD            R1, R2   # 0x2832
        MOVI             R2, 7   # 0x2834
        SHLI             R3, R3, 16   # 0x2838
        C_OR             R3, R4   # 0x283c
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x283e
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2842
        BRA              L2a9c   # 0x2846
L284a:  LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x284a
        SETP_NE_NPI      P0, R0, R0, 13   # 0x284e
        MOVI             R0, 6   # 0x2852
        BRA_PRED         0, L2df6   # 0x2856
        LD_LOCAL         R0, 148   # 0x285a
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x285e
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2862
        LD_LOCAL         R0, 152   # 0x2866
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x286a
        ST_GLOBAL_IDX    R0, R11, R13, 0, 0   # 0x286e
        C_MOV            R1, R11   # 0x2872
        C_MOV            R2, R10   # 0x2874
        ST_LOCAL         R7, 124   # 0x2876
        CALL             R14, 126106   # 0x287a
        LD_LOCAL         R5, 112   # 0x287e
        LD_LOCAL         R7, 124   # 0x2882
        LD_LOCAL         R11, 136   # 0x2886
        LD_LOCAL         R10, 140   # 0x288a
        LD_LOCAL         R0, 120   # 0x288e
        MOVI48           R9, 4294967295   # 0x2892
        MOVI             R8, 4094   # 0x2898
        ADDI48           R0, R0, 16368   # 0x289c
        MOVI             R15, 65535   # 0x28a2
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x28a6
        LD_LOCAL         R1, 156   # 0x28aa
        LD_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x28ae
        SETP_LE_NP       P0, R0, R2, R0   # 0x28b2
        BRA_PRED         0, L29b0   # 0x28b6
        SUB              R1, R2, R0, R0   # 0x28ba
        MOVI             R6, 24   # 0x28be
        C_ANDI           R1, 1   # 0x28c2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28c4
        C_MOV            R1, R2   # 0x28c8
        BRA_PRED         4, L2914   # 0x28ca
        ADDI             R1, R2, -1   # 0x28ce
        SHLI             R3, R1, 4   # 0x28d2
        C_ADD            R3, R10   # 0x28d6
        ADDI48           R4, R3, 12288   # 0x28d8
        ADDI48           R5, R3, 12292   # 0x28de
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x28e4
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x28e8
        MADLO            R4, R4, R6, R10   # 0x28ec
        ST_GLOBAL_IDX    R5, R11, R4, 0, 12   # 0x28f0
        ADDI48           R5, R3, 12296   # 0x28f4
        ADDI48           R3, R3, 12300   # 0x28fa
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x2900
        ST_GLOBAL_IDX    R5, R11, R4, 0, 16   # 0x2904
        LD_LOCAL         R5, 112   # 0x2908
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x290c
        ST_GLOBAL_IDX    R3, R11, R4, 0, 20   # 0x2910
L2914:  ADDI             R3, R0, 1   # 0x2914
        SETP_EQ_NP       P0, R0, R2, R3   # 0x2918
        BRA_PRED         0, L29a8   # 0x291c
L2920:  SHLI             R2, R1, 4   # 0x2920
        ADDI             R1, R1, -2   # 0x2924
        C_ADD            R2, R10   # 0x2928
        ADDI48           R3, R2, 12272   # 0x292a
        ADDI48           R4, R2, 12276   # 0x2930
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2936
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x293a
        MADLO            R3, R3, R6, R10   # 0x293e
        ST_GLOBAL_IDX    R4, R11, R3, 0, 12   # 0x2942
        ADDI48           R4, R2, 12280   # 0x2946
        ADDI48           R2, R2, 12284   # 0x294c
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2952
        ST_GLOBAL_IDX    R4, R11, R3, 0, 16   # 0x2956
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x295a
        ST_GLOBAL_IDX    R2, R11, R3, 0, 20   # 0x295e
        SHLI             R2, R1, 4   # 0x2962
        C_ADD            R2, R10   # 0x2966
        ADDI48           R3, R2, 12288   # 0x2968
        ADDI48           R4, R2, 12292   # 0x296e
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2974
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2978
        MADLO            R3, R3, R6, R10   # 0x297c
        ST_GLOBAL_IDX    R4, R11, R3, 0, 12   # 0x2980
        ADDI48           R4, R2, 12296   # 0x2984
        ADDI48           R2, R2, 12300   # 0x298a
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2990
        ST_GLOBAL_IDX    R4, R11, R3, 0, 16   # 0x2994
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2998
        ST_GLOBAL_IDX    R2, R11, R3, 0, 20   # 0x299c
        SETP_LT_NP       P0, R0, R0, R1   # 0x29a0
        BRA_PRED         0, L2920   # 0x29a4
L29a8:  LD_LOCAL         R1, 156   # 0x29a8
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x29ac
L29b0:  LD_LOCAL         R0, 120   # 0x29b0
        ADDI             R7, R7, -1   # 0x29b4
        MOVI             R14, 20   # 0x29b8
        ADDI48           R0, R0, 16372   # 0x29bc
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x29c2
        LD_LOCAL         R1, 160   # 0x29c6
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x29ca
        LD_LOCAL         R1, 164   # 0x29ce
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x29d2
        ADDI             R0, R0, -1   # 0x29d6
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x29da
        SETP_NE_NPI      P0, R0, R7, 0   # 0x29de
        LD_LOCAL         R12, 144   # 0x29e2
        LD_LOCAL         R13, 132   # 0x29e6
        LD_LOCAL         R6, 116   # 0x29ea
        MOVI             R0, 7   # 0x29ee
        BRA_PRED         0, L2df6   # 0x29f2
        C_MOV            R1, R11   # 0x29f6
        MOVI             R3, 0   # 0x29f8
        C_MOV            R2, R10   # 0x29fc
        CALL             R14, 126469   # 0x29fe
        LD_LOCAL         R6, 116   # 0x2a02
        MOVI             R1, 4095   # 0x2a06
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2a0a
        SETP_LT_NP       P0, R0, R1, R0   # 0x2a0e
        BRA_PRED         0, L2d98   # 0x2a12
        LD_LOCAL         R5, 112   # 0x2a16
        MOVI             R15, 65535   # 0x2a1a
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2a1e
        LD_LOCAL         R4, 108   # 0x2a22
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2a26
        SHRI             R3, R1, 16   # 0x2a2a
        C_AND            R1, R15   # 0x2a2e
        C_ADD            R0, R1   # 0x2a30
        MOVI             R1, 11   # 0x2a32
        SHLI             R2, R2, 16   # 0x2a36
        C_OR             R2, R3   # 0x2a3a
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x2a3c
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2a40
        BRA              L2db2   # 0x2a44
L2a48:  LD_GLOBAL_IDX    R1, R11, R12, 0, 0   # 0x2a48
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2a4c
        BRA_PRED         0, L2bc2   # 0x2a50
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2a54
        MOVI             R1, 4095   # 0x2a58
        SETP_LT_NP       P0, R0, R1, R3   # 0x2a5c
        BRA_PRED         0, L2c34   # 0x2a60
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2a64
        LD_LOCAL         R9, 108   # 0x2a68
        LD_GLOBAL_IDX    R2, R11, R9, 0, 0   # 0x2a6c
        SHRI             R4, R1, 16   # 0x2a70
        C_AND            R1, R15   # 0x2a74
        C_ADD            R1, R3   # 0x2a76
        MOVI             R3, 7   # 0x2a78
        SHLI             R2, R2, 16   # 0x2a7c
        C_OR             R2, R4   # 0x2a80
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x2a82
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2a86
        BRA              L2c46   # 0x2a8a
L2a8e:  LD_LOCAL         R3, 128   # 0x2a8e
        LD_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2a92
        C_ADDI           R1, 1   # 0x2a96
        ST_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2a98
L2a9c:  ADDI             R1, R2, 1   # 0x2a9c
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2aa0
        C_SUB            R0, R2   # 0x2aa4
        ADDI             R0, R0, -3   # 0x2aa6
        SETP_LT_NP       P0, R0, R8, R2   # 0x2aaa
        BRA_PRED         0, L2ad6   # 0x2aae
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2ab2
        LD_LOCAL         R3, 108   # 0x2ab6
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2aba
        SHRI             R4, R2, 16   # 0x2abe
        C_AND            R2, R15   # 0x2ac2
        C_ADD            R1, R2   # 0x2ac4
        SHLI             R3, R3, 16   # 0x2ac6
        C_OR             R3, R4   # 0x2aca
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x2acc
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2ad0
        C_BRA            L2ae4   # 0x2ad4
L2ad6:  LD_LOCAL         R3, 128   # 0x2ad6
        LD_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x2ada
        C_ADDI           R2, 1   # 0x2ade
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x2ae0
L2ae4:  ADDI             R2, R1, 1   # 0x2ae4
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2ae8
        SETP_LT_NP       P0, R0, R8, R1   # 0x2aec
        BRA_PRED         0, L2b1a   # 0x2af0
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2af4
        LD_LOCAL         R3, 108   # 0x2af8
        C_SHRI           R0, 8   # 0x2afc
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2afe
        SHRI             R4, R1, 16   # 0x2b02
        C_AND            R1, R15   # 0x2b06
        C_ADD            R1, R2   # 0x2b08
        SHLI             R3, R3, 16   # 0x2b0a
        C_OR             R3, R4   # 0x2b0e
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x2b10
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2b14
        C_BRA            L2b28   # 0x2b18
L2b1a:  LD_LOCAL         R1, 128   # 0x2b1a
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2b1e
        C_ADDI           R0, 1   # 0x2b22
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2b24
L2b28:  ADDI             R0, R2, 1   # 0x2b28
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2b2c
        LD_LOCAL         R0, 120   # 0x2b30
        ADDI48           R0, R0, 16376   # 0x2b34
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2b3a
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b3e
        BRA_PRED         0, L2bc2   # 0x2b42
L2b46:  LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2b46
        LD_LOCAL         R2, 108   # 0x2b4a
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2b4e
        SHRI             R3, R1, 16   # 0x2b52
        C_AND            R1, R15   # 0x2b56
        ADD              R4, R1, R0, R0   # 0x2b58
        SHLI             R2, R2, 16   # 0x2b5c
        C_OR             R3, R2   # 0x2b60
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2b62
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2b66
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x2b6a
        BRA_PRED         0, L2ba8   # 0x2b6e
        LD_GLOBAL_IDX    R5, R11, R6, 0, 0   # 0x2b72
        C_SUB            R5, R0   # 0x2b76
        ADDI             R5, R5, -2   # 0x2b78
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2b7c
        C_SHRI           R5, 8   # 0x2b80
        LD_LOCAL         R3, 112   # 0x2b82
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2b86
        LD_LOCAL         R4, 108   # 0x2b8a
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2b8e
        SHRI             R6, R3, 16   # 0x2b92
        C_AND            R3, R15   # 0x2b96
        C_ADD            R0, R3   # 0x2b98
        SHLI             R4, R4, 16   # 0x2b9a
        C_OR             R4, R6   # 0x2b9e
        LD_LOCAL         R6, 116   # 0x2ba0
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2ba4
L2ba8:  C_SHLI           R2, 8   # 0x2ba8
        OR               R0, R2, R1, R0   # 0x2baa
        SHLI             R1, R0, 16   # 0x2bae
        SRAI             R1, R1, 16   # 0x2bb2
        SETP_LT_NP       P0, R0, R9, R1   # 0x2bb6
        LD_LOCAL         R5, 112   # 0x2bba
        BRA_PRED         0, L2b46   # 0x2bbe
L2bc2:  LD_LOCAL         R0, 120   # 0x2bc2
        ADDI48           R0, R0, 16368   # 0x2bc6
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2bcc
        SETP_LT_NP       P0, R0, R8, R0   # 0x2bd0
        BRA_PRED         0, L2c28   # 0x2bd4
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2bd8
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2bdc
        C_MOV            R14, R13   # 0x2be0
        C_MOV            R13, R12   # 0x2be2
        LD_LOCAL         R12, 108   # 0x2be4
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2be8
        C_SUB            R1, R0   # 0x2bec
        SHRI             R4, R2, 16   # 0x2bee
        C_AND            R2, R15   # 0x2bf2
        ADDI             R1, R1, -2   # 0x2bf4
        C_ADD            R2, R0   # 0x2bf8
        SHLI             R3, R3, 16   # 0x2bfa
        C_OR             R3, R4   # 0x2bfe
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x2c00
        C_SHRI           R1, 8   # 0x2c04
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2c06
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2c0a
        C_MOV            R12, R13   # 0x2c0e
        C_MOV            R13, R14   # 0x2c10
        MOVI             R14, 20   # 0x2c12
        SHRI             R4, R2, 16   # 0x2c16
        SHLI             R3, R3, 16   # 0x2c1a
        C_AND            R2, R15   # 0x2c1e
        C_OR             R3, R4   # 0x2c20
        C_ADD            R0, R2   # 0x2c22
        SZ_GLOBAL_ST_8   R1, R3, R0, 0, 1   # 0x2c24
L2c28:  ADDI             R7, R7, -1   # 0x2c28
        MOVI             R0, 0   # 0x2c2c
        BRA              L2df6   # 0x2c30
L2c34:  LD_LOCAL         R2, 128   # 0x2c34
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2c38
        C_ADDI           R1, 1   # 0x2c3c
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2c3e
        LD_LOCAL         R9, 108   # 0x2c42
L2c46:  ADDI             R1, R3, 1   # 0x2c46
        MOVI48           R2, 4294967293   # 0x2c4a
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2c50
        C_SUB            R2, R3   # 0x2c54
        SETP_LT_NP       P0, R0, R8, R3   # 0x2c56
        BRA_PRED         0, L2c7e   # 0x2c5a
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2c5e
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x2c62
        SHRI             R5, R3, 16   # 0x2c66
        SHLI             R4, R4, 16   # 0x2c6a
        C_AND            R3, R15   # 0x2c6e
        C_OR             R4, R5   # 0x2c70
        C_ADD            R3, R1   # 0x2c72
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2c74
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x2c78
        C_BRA            L2c8e   # 0x2c7c
L2c7e:  LD_LOCAL         R4, 128   # 0x2c7e
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2c82
        C_ADDI           R3, 1   # 0x2c86
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2c88
        C_MOV            R4, R1   # 0x2c8c
L2c8e:  ADDI             R3, R4, 1   # 0x2c8e
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2c92
        SETP_LT_NP       P0, R0, R8, R4   # 0x2c96
        BRA_PRED         0, L2cc8   # 0x2c9a
        LD_LOCAL         R4, 112   # 0x2c9e
        C_SHRI           R2, 8   # 0x2ca2
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2ca4
        LD_GLOBAL_IDX    R5, R11, R9, 0, 0   # 0x2ca8
        SHRI             R6, R4, 16   # 0x2cac
        SHLI             R5, R5, 16   # 0x2cb0
        C_AND            R4, R15   # 0x2cb4
        C_OR             R5, R6   # 0x2cb6
        LD_LOCAL         R6, 116   # 0x2cb8
        C_ADD            R3, R4   # 0x2cbc
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x2cbe
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2cc2
        C_BRA            L2cd6   # 0x2cc6
L2cc8:  LD_LOCAL         R4, 128   # 0x2cc8
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2ccc
        C_ADDI           R2, 1   # 0x2cd0
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2cd2
L2cd6:  ADDI             R4, R3, 1   # 0x2cd6
        ST_LOCAL         R7, 124   # 0x2cda
        ST_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x2cde
        LD_LOCAL         R2, 120   # 0x2ce2
        ADDI48           R2, R2, 16368   # 0x2ce6
        LD_GLOBAL_IDX    R3, R11, R2, 0, 0   # 0x2cec
        SETP_LT_NP       P0, R0, R8, R3   # 0x2cf0
        BRA_PRED         0, L2d38   # 0x2cf4
        LD_LOCAL         R14, 112   # 0x2cf8
        C_SUB            R4, R3   # 0x2cfc
        LD_GLOBAL_IDX    R5, R11, R14, 0, 0   # 0x2cfe
        LD_GLOBAL_IDX    R6, R11, R9, 0, 0   # 0x2d02
        ADDI             R4, R4, -2   # 0x2d06
        SHRI             R7, R5, 16   # 0x2d0a
        SHLI             R6, R6, 16   # 0x2d0e
        C_AND            R5, R15   # 0x2d12
        C_OR             R6, R7   # 0x2d14
        C_ADD            R5, R3   # 0x2d16
        SZ_GLOBAL_ST_8   R4, R6, R5, 0, 0   # 0x2d18
        C_SHRI           R4, 8   # 0x2d1c
        LD_GLOBAL_IDX    R5, R11, R14, 0, 0   # 0x2d1e
        LD_GLOBAL_IDX    R6, R11, R9, 0, 0   # 0x2d22
        SHRI             R7, R5, 16   # 0x2d26
        SHLI             R6, R6, 16   # 0x2d2a
        C_AND            R5, R15   # 0x2d2e
        C_OR             R6, R7   # 0x2d30
        C_ADD            R3, R5   # 0x2d32
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2d34
L2d38:  MOVI             R3, 3   # 0x2d38
        ST_GLOBAL_IDX    R3, R11, R0, 0, 0   # 0x2d3c
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2d40
        LD_LOCAL         R0, 148   # 0x2d44
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2d48
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2d4c
        LD_LOCAL         R0, 152   # 0x2d50
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2d54
        ST_GLOBAL_IDX    R0, R11, R13, 0, 0   # 0x2d58
        C_MOV            R1, R11   # 0x2d5c
        C_MOV            R2, R10   # 0x2d5e
        CALL             R14, 125479   # 0x2d60
        LD_LOCAL         R13, 132   # 0x2d64
        LD_LOCAL         R12, 144   # 0x2d68
        LD_LOCAL         R11, 136   # 0x2d6c
        LD_LOCAL         R10, 140   # 0x2d70
        LD_LOCAL         R7, 124   # 0x2d74
        LD_LOCAL         R6, 116   # 0x2d78
        LD_LOCAL         R5, 112   # 0x2d7c
        MOVI             R15, 65535   # 0x2d80
        MOVI             R0, 6   # 0x2d84
        MOVI             R14, 20   # 0x2d88
        MOVI             R8, 4094   # 0x2d8c
        MOVI48           R9, 4294967295   # 0x2d90
        C_BRA            L2df6   # 0x2d96
L2d98:  LD_LOCAL         R2, 128   # 0x2d98
        MOVI             R15, 65535   # 0x2d9c
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2da0
        C_ADDI           R1, 1   # 0x2da4
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2da6
        LD_LOCAL         R5, 112   # 0x2daa
        LD_LOCAL         R4, 108   # 0x2dae
L2db2:  C_ADDI           R0, 1   # 0x2db2
        MOVI             R7, 0   # 0x2db4
        MOVI             R14, 20   # 0x2db8
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2dbc
        ADDI48           R0, R10, 27296   # 0x2dc0
        MOVI             R8, 4094   # 0x2dc6
        MOVI48           R9, 4294967295   # 0x2dca
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2dd0
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2dd4
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2dd8
        SHRI             R3, R1, 16   # 0x2ddc
        SHLI             R2, R2, 16   # 0x2de0
        C_AND            R1, R15   # 0x2de4
        C_OR             R2, R3   # 0x2de6
        LD_LOCAL         R3, 168   # 0x2de8
        C_ADD            R1, R3   # 0x2dec
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 2   # 0x2dee
        MOVI             R0, 1   # 0x2df2
L2df6:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2df6
        BRA_PRED         0, L2e06   # 0x2dfa
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2dfe
        BRA_PRED         4, L2e0a   # 0x2e02
L2e06:  BRA              L27d8   # 0x2e06
L2e0a:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2e0a
        BRA_PRED         0, L2e16   # 0x2e0e
        MOVI             R0, 0   # 0x2e12
L2e16:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e16
        BRA_PRED         0, L2e34   # 0x2e1a
        C_BRA            L2e2c   # 0x2e1e
L2e20:  LD_LOCAL         R7, 124   # 0x2e20
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e24
        BRA_PRED         0, L2e34   # 0x2e28
L2e2c:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2e2c
        BRA_PRED         0, L2e44   # 0x2e30
L2e34:  LD_LOCAL         R0, 128   # 0x2e34
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2e38
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e3c
        BRA_PRED         0, L1c06   # 0x2e40
L2e44:  LD_LOCAL         R14, 172   # 0x2e44
        C_RET            224   # 0x2e48
        MOVI             R15, 2   # 0x2e4a
        LD_GLOBAL        R15, R15, 24   # 0x2e4e
        SRD              R0, 3   # 0x2e52
        ST_LOCAL         R14, 248   # 0x2e54
        ST_LOCAL         R6, 252   # 0x2e58
        ST_LOCAL         R3, 200   # 0x2e5c
        C_MOV            R7, R1   # 0x2e60
        MOVI             R1, 24   # 0x2e62
        MOVI             R8, 0   # 0x2e66
        MOVI             R9, 519   # 0x2e6a
        C_ADD            R15, R0   # 0x2e6e
        LD_GLOBAL        R0, R15, 4   # 0x2e70
        ST_LOCAL         R0, 256   # 0x2e74
        MOVI             R0, 2   # 0x2e78
        LD_GLOBAL        R3, R0, 28   # 0x2e7c
        MOVI             R0, 7   # 0x2e80
L2e84:  MADLO            R14, R0, R1, R2   # 0x2e84
        C_ADDI           R0, 8   # 0x2e88
        ADDI             R6, R14, -168   # 0x2e8a
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e8e
        ADDI             R6, R14, -144   # 0x2e92
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e96
        ADDI             R6, R14, -120   # 0x2e9a
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e9e
        ADDI             R6, R14, -96   # 0x2ea2
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ea6
        ADDI             R6, R14, -72   # 0x2eaa
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eae
        ADDI             R6, R14, -48   # 0x2eb2
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eb6
        ADDI             R6, R14, -24   # 0x2eba
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ebe
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2ec2
        SETP_EQ_NP       P0, R0, R0, R9   # 0x2ec6
        BRA_PRED         4, L2e84   # 0x2eca
        ADDI48           R0, R2, 23172   # 0x2ece
        MOVI             R6, 0   # 0x2ed4
        MOVI             R1, 0   # 0x2ed8
        ST_LOCAL         R0, 284   # 0x2edc
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2ee0
        ADDI48           R0, R2, 27360   # 0x2ee4
        MOVI48           R10, 16777619   # 0x2eea
        MOVI48           R11, 1090652232   # 0x2ef0
        MOVI             R12, 32   # 0x2ef6
        ST_LOCAL         R0, 236   # 0x2efa
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2efe
        ADDI48           R0, R2, 27324   # 0x2f02
        ST_LOCAL         R0, 204   # 0x2f08
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f0c
        ADDI48           R0, R2, 27320   # 0x2f10
        ST_LOCAL         R0, 272   # 0x2f16
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f1a
        ADDI48           R0, R2, 27272   # 0x2f1e
        ST_LOCAL         R0, 268   # 0x2f24
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f28
        ADDI48           R0, R2, 27276   # 0x2f2c
        ST_LOCAL         R0, 276   # 0x2f32
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f36
        ADDI48           R0, R2, 27280   # 0x2f3a
        ST_LOCAL         R0, 224   # 0x2f40
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f44
        ADDI48           R0, R2, 27284   # 0x2f48
        ST_LOCAL         R0, 216   # 0x2f4e
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f52
        ADDI48           R0, R2, 27288   # 0x2f56
        ST_LOCAL         R0, 220   # 0x2f5c
        ST_LOCAL         R1, 180   # 0x2f60
        ADDI48           R1, R2, 27316   # 0x2f64
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f6a
        MOVI             R0, 1   # 0x2f6e
        ST_LOCAL         R1, 280   # 0x2f72
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f76
        SHLI             R0, R4, 16   # 0x2f7a
        ST_LOCAL         R4, 264   # 0x2f7e
        SHRI             R4, R4, 16   # 0x2f82
        ST_LOCAL         R5, 260   # 0x2f86
        ADD              R1, R0, R5, R0   # 0x2f8a
        OR               R6, R0, R5, R0   # 0x2f8e
        C_AND            R0, R5   # 0x2f92
        C_ANDN           R6, R1   # 0x2f94
        C_OR             R0, R6   # 0x2f96
        SHRI             R0, R0, 31   # 0x2f98
        C_ADD            R0, R4   # 0x2f9c
        ADDI48           R4, R2, 27352   # 0x2f9e
        ST_LOCAL         R4, 240   # 0x2fa4
        ST_GLOBAL_IDX    R1, R7, R4, 0, 0   # 0x2fa8
        ADDI48           R1, R2, 27356   # 0x2fac
        MOVI             R4, 0   # 0x2fb2
        ST_LOCAL         R1, 244   # 0x2fb6
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2fba
        MOVI             R0, 105   # 0x2fbe
        ST_LOCAL         R7, 184   # 0x2fc2
        ST_LOCAL         R2, 188   # 0x2fc6
        ST_LOCAL         R3, 196   # 0x2fca
L2fce:  ANDI             R1, R0, 255   # 0x2fce
        ST_LOCAL         R4, 192   # 0x2fd2
        MOVI48           R6, 2166136261   # 0x2fd6
        MOVI             R13, 0   # 0x2fdc
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x2fe0
        MOVI             R9, 128   # 0x2fe4
        BRA_PRED         0, L3040   # 0x2fe8
        LD_LOCAL         R1, 180   # 0x2fec
        MOVI             R5, 0   # 0x2ff0
        C_ADDI           R1, 1   # 0x2ff4
L2ff6:  ADD              R8, R1, R5, R0   # 0x2ff6
        ADDI             R13, R5, 1   # 0x2ffa
        ANDI             R0, R0, 255   # 0x2ffe
        SUB              R5, R12, R8, R0   # 0x3002
        SHR              R4, R11, R8, R0   # 0x3006
        C_XOR            R0, R6   # 0x300a
        SHL              R5, R9, R5, R0   # 0x300c
        MUL_LO           R6, R0, R10, R0   # 0x3010
        SZ_GLOBAL_LD_U8  R0, R3, R8, 0, 0   # 0x3014
        OR               R14, R4, R5, R0   # 0x3018
        ADDI             R4, R8, -32   # 0x301c
        SETP_LT_U_NPI    P0, R0, R8, 32   # 0x3020
        SHR              R4, R9, R4, R0   # 0x3024
        MOV_P            R4, 0, R14, R0, R0   # 0x3028
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x302c
        MOV_P            R4, 0, R11, R0, R0   # 0x3030
        C_MOV            R5, R13   # 0x3034
        C_ANDI           R4, 1   # 0x3036
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3038
        BRA_PRED         4, L2ff6   # 0x303c
L3040:  C_MOV            R1, R7   # 0x3040
        LD_LOCAL         R4, 180   # 0x3042
        ST_LOCAL         R4, 180   # 0x3046
        C_MOV            R5, R13   # 0x304a
        CALL             R14, 124888   # 0x304c
        MOVI             R15, 2   # 0x3050
        LD_GLOBAL        R15, R15, 24   # 0x3054
        SRD              R3, 3   # 0x3058
        MOVI             R0, 24   # 0x305a
        MOVI             R12, 32   # 0x305e
        MOVI48           R11, 1090652232   # 0x3062
        C_ADD            R15, R3   # 0x3068
        LD_LOCAL         R3, 196   # 0x306a
        LD_LOCAL         R2, 188   # 0x306e
        LD_LOCAL         R7, 184   # 0x3072
        MOVI48           R10, 16777619   # 0x3076
        MADLO            R0, R1, R0, R2   # 0x307c
        MOVI             R1, 2   # 0x3080
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x3084
        LD_LOCAL         R4, 192   # 0x3088
        ADDI             R1, R4, 3   # 0x308c
        C_ADDI           R4, 1   # 0x3090
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x3092
        LD_LOCAL         R0, 180   # 0x3096
        C_ADD            R0, R13   # 0x309a
        ADDI             R1, R0, 1   # 0x309c
        SZ_GLOBAL_LD_U8  R0, R3, R1, 0, 0   # 0x30a0
        ST_LOCAL         R1, 180   # 0x30a4
        SETP_EQ_NPI      P0, R0, R1, 40   # 0x30a8
        BRA_PRED         4, L2fce   # 0x30ac
        MOVI             R0, 2   # 0x30b0
        LD_GLOBAL        R0, R0, 28   # 0x30b4
        LD_LOCAL         R1, 200   # 0x30b8
        C_SHLI           R1, 2   # 0x30bc
        ADDI48           R1, R1, 18604   # 0x30be
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30c4
        SHLI             R1, R3, 16   # 0x30c8
        SHRI             R3, R3, 16   # 0x30cc
        ADDI             R0, R0, 41   # 0x30d0
        ADD              R5, R1, R0, R0   # 0x30d4
        OR               R4, R1, R0, R0   # 0x30d8
        C_AND            R0, R1   # 0x30dc
        ADDI48           R1, R2, 27304   # 0x30de
        C_ANDN           R4, R5   # 0x30e4
        ST_GLOBAL_IDX    R5, R7, R1, 0, 0   # 0x30e6
        ADDI48           R1, R2, 27308   # 0x30ea
        C_OR             R0, R4   # 0x30f0
        SHRI             R0, R0, 31   # 0x30f2
        C_ADD            R0, R3   # 0x30f6
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x30f8
        ADDI48           R0, R2, 27344   # 0x30fc
        MOVI             R1, 0   # 0x3102
        ST_GLOBAL_IDX    R1, R7, R0, 0, 0   # 0x3106
        C_MOV            R1, R7   # 0x310a
        CALL             R14, 125009   # 0x310c
        MOVI             R15, 2   # 0x3110
        LD_GLOBAL        R15, R15, 24   # 0x3114
        SRD              R3, 3   # 0x3118
        LD_LOCAL         R0, 188   # 0x311a
        ADDI48           R1, R0, 27336   # 0x311e
        LD_LOCAL         R0, 184   # 0x3124
        C_ADD            R15, R3   # 0x3128
        ST_LOCAL         R1, 192   # 0x312a
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x312e
        LD_LOCAL         R1, 188   # 0x3132
        ADDI48           R2, R1, 27328   # 0x3136
        ST_LOCAL         R2, 180   # 0x313c
        LD_LOCAL         R1, 184   # 0x3140
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3144
        LD_LOCAL         R0, 188   # 0x3148
        ADDI48           R1, R0, 27340   # 0x314c
        LD_LOCAL         R0, 184   # 0x3152
        ST_LOCAL         R1, 196   # 0x3156
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x315a
        LD_LOCAL         R1, 188   # 0x315e
        ADDI48           R2, R1, 27332   # 0x3162
        LD_LOCAL         R1, 184   # 0x3168
        ST_LOCAL         R2, 200   # 0x316c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3170
        LD_LOCAL         R1, 184   # 0x3174
        LD_LOCAL         R2, 188   # 0x3178
        CALL             R14, 124953   # 0x317c
        MOVI             R15, 2   # 0x3180
        LD_GLOBAL        R15, R15, 24   # 0x3184
        SRD              R3, 3   # 0x3188
        LD_LOCAL         R5, 180   # 0x318a
        LD_LOCAL         R6, 188   # 0x318e
        LD_LOCAL         R14, 184   # 0x3192
        C_ADD            R15, R3   # 0x3196
L3198:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3198
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x319c
        BRA_PRED         0, L383c   # 0x31a0
        LD_LOCAL         R1, 204   # 0x31a4
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x31a8
        SETP_NE_NPI      P0, R0, R1, 0   # 0x31ac
        BRA_PRED         0, L383c   # 0x31b0
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x31b4
        BRA_PRED         4, L320c   # 0x31b8
        LD_LOCAL         R0, 192   # 0x31bc
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31c0
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31c4
        LD_LOCAL         R0, 196   # 0x31c8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31cc
        LD_LOCAL         R1, 200   # 0x31d0
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x31d4
        C_MOV            R1, R14   # 0x31d8
        C_MOV            R2, R6   # 0x31da
        CALL             R14, 124905   # 0x31dc
        MOVI             R15, 2   # 0x31e0
        LD_GLOBAL        R15, R15, 24   # 0x31e4
        SRD              R3, 3   # 0x31e8
        LD_LOCAL         R4, 200   # 0x31ea
        LD_LOCAL         R5, 180   # 0x31ee
        LD_LOCAL         R6, 188   # 0x31f2
        LD_LOCAL         R14, 184   # 0x31f6
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31fa
        C_ADD            R15, R3   # 0x31fe
        SETP_NE_NPI      P0, R0, R0, 2   # 0x3200
        BRA_PRED         4, L3224   # 0x3204
        BRA              L382e   # 0x3208
L320c:  LD_LOCAL         R1, 204   # 0x320c
        MOVI             R2, 1   # 0x3210
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3214
        LD_LOCAL         R4, 200   # 0x3218
        SETP_NE_NPI      P0, R0, R0, 2   # 0x321c
        BRA_PRED         0, L382e   # 0x3220
L3224:  LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x3224
        MOVI             R1, 24   # 0x3228
        MADLO            R1, R0, R1, R6   # 0x322c
        LD_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x3230
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x3234
        BRA_PRED         0, L325a   # 0x3238
        SETP_NE_NPI      P0, R0, R2, 3   # 0x323c
        BRA_PRED         0, L382e   # 0x3240
        LD_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x3244
        SHLI             R0, R7, 2   # 0x3248
        C_ADD            R0, R6   # 0x324c
        ADDI48           R0, R0, 20612   # 0x324e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3254
        C_BRA            L32b0   # 0x3258
L325a:  LD_LOCAL         R2, 224   # 0x325a
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x325e
        MOVI             R2, 63   # 0x3262
        SETP_LT_NP       P0, R0, R2, R7   # 0x3266
        BRA_PRED         0, L382e   # 0x326a
        LD_LOCAL         R3, 224   # 0x326e
        ADDI             R2, R7, 1   # 0x3272
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x3276
        MOVI             R2, 3   # 0x327a
        ST_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x327e
        ST_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x3282
        C_MOV            R1, R7   # 0x3286
        C_SHLI           R1, 2   # 0x3288
        C_ADD            R1, R6   # 0x328a
        ADDI48           R2, R1, 20356   # 0x328c
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3292
        ADDI48           R2, R1, 20612   # 0x3296
        ADDI48           R1, R1, 20868   # 0x329c
        MOVI48           R0, 4294967295   # 0x32a2
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x32a8
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32ac
L32b0:  MOVI48           R1, 4294967295   # 0x32b0
        SETP_LT_NP       P0, R0, R1, R0   # 0x32b6
        BRA_PRED         0, L382e   # 0x32ba
        ST_LOCAL         R7, 228   # 0x32be
        LD_LOCAL         R0, 192   # 0x32c2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32c6
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x32ca
        LD_LOCAL         R0, 196   # 0x32ce
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32d2
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32d6
        C_MOV            R1, R14   # 0x32da
        C_MOV            R2, R6   # 0x32dc
        CALL             R14, 124776   # 0x32de
        MOVI             R15, 2   # 0x32e2
        LD_GLOBAL        R15, R15, 24   # 0x32e6
        SRD              R3, 3   # 0x32ea
        LD_LOCAL         R10, 180   # 0x32ec
        LD_LOCAL         R14, 184   # 0x32f0
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32f4
        C_ADD            R15, R3   # 0x32f8
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x32fa
        BRA_PRED         4, L3342   # 0x32fe
        LD_LOCAL         R0, 192   # 0x3302
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3306
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x330a
        LD_LOCAL         R0, 196   # 0x330e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3312
        LD_LOCAL         R1, 200   # 0x3316
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x331a
        C_MOV            R1, R14   # 0x331e
        LD_LOCAL         R2, 188   # 0x3320
        CALL             R14, 124741   # 0x3324
        MOVI             R15, 2   # 0x3328
        LD_GLOBAL        R15, R15, 24   # 0x332c
        SRD              R3, 3   # 0x3330
        LD_LOCAL         R10, 180   # 0x3332
        LD_LOCAL         R14, 184   # 0x3336
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x333a
        C_ADD            R15, R3   # 0x333e
        C_BRA            L3350   # 0x3340
L3342:  LD_LOCAL         R2, 204   # 0x3342
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3346
        C_ADDI           R1, 1   # 0x334a
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x334c
L3350:  LD_LOCAL         R1, 220   # 0x3350
        MOVI             R2, 1   # 0x3354
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3358
        MOVI             R1, 0   # 0x335c
        LD_LOCAL         R6, 188   # 0x3360
        ADDI48           R2, R6, 27296   # 0x3364
        ST_LOCAL         R2, 208   # 0x336a
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x336e
        ADDI48           R2, R6, 27292   # 0x3372
        ST_LOCAL         R2, 212   # 0x3378
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x337c
        LD_LOCAL         R1, 216   # 0x3380
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3384
        ST_LOCAL         R1, 232   # 0x3388
        SETP_NE_NPI      P0, R0, R0, 3   # 0x338c
        LD_LOCAL         R1, 192   # 0x3390
        LD_LOCAL         R2, 196   # 0x3394
        LD_LOCAL         R3, 200   # 0x3398
        BRA_PRED         0, L356a   # 0x339c
L33a0:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x33a0
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33a4
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33a8
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x33ac
        C_MOV            R1, R14   # 0x33b0
        C_MOV            R2, R6   # 0x33b2
        CALL             R14, 124669   # 0x33b4
        MOVI             R15, 2   # 0x33b8
        LD_GLOBAL        R15, R15, 24   # 0x33bc
        SRD              R3, 3   # 0x33c0
        LD_LOCAL         R10, 180   # 0x33c2
        LD_LOCAL         R14, 184   # 0x33c6
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33ca
        C_ADD            R15, R3   # 0x33ce
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x33d0
        BRA_PRED         4, L3574   # 0x33d4
        LD_LOCAL         R9, 200   # 0x33d8
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x33dc
        LD_LOCAL         R2, 212   # 0x33e0
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33e4
        ADDI             R1, R0, 1   # 0x33e8
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33ec
        MOVI             R2, 24   # 0x33f0
        LD_LOCAL         R6, 188   # 0x33f4
        MADLO            R7, R3, R2, R6   # 0x33f8
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x33fc
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x3400
        C_MOV            R2, R6   # 0x3404
        BRA_PRED         0, L343a   # 0x3406
        SETP_NE_NPI      P0, R0, R4, 4   # 0x340a
        BRA_PRED         0, L3426   # 0x340e
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x3412
        LD_LOCAL         R6, 220   # 0x3416
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x341a
        SETP_NE_NP       P0, R0, R5, R6   # 0x341e
        BRA_PRED         4, L343a   # 0x3422
L3426:  LD_LOCAL         R5, 216   # 0x3426
        MOVI             R6, 256   # 0x342a
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x342e
        SETP_LT_NP       P0, R0, R5, R6   # 0x3432
        BRA_PRED         0, L344a   # 0x3436
L343a:  LD_LOCAL         R3, 204   # 0x343a
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x343e
        C_ADDI           R4, 1   # 0x3442
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3444
        C_BRA            L34a2   # 0x3448
L344a:  LD_LOCAL         R8, 216   # 0x344a
        ADDI             R6, R5, 1   # 0x344e
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x3452
        C_SHLI           R5, 4   # 0x3456
        C_ADD            R5, R2   # 0x3458
        ADDI48           R6, R5, 12288   # 0x345a
        ST_GLOBAL_IDX    R3, R14, R6, 0, 0   # 0x3460
        ADDI48           R3, R5, 12292   # 0x3464
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x346a
        ADDI48           R4, R5, 12296   # 0x346e
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x3474
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3478
        ADDI48           R4, R5, 12300   # 0x347c
        LD_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x3482
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3486
        MOVI             R3, 4   # 0x348a
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x348e
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x3492
        LD_LOCAL         R3, 220   # 0x3496
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x349a
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x349e
L34a2:  LD_LOCAL         R3, 208   # 0x34a2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x34a6
        SETP_LT_NP       P0, R0, R0, R3   # 0x34aa
        LD_LOCAL         R4, 196   # 0x34ae
        BRA_PRED         0, L34be   # 0x34b2
        LD_LOCAL         R3, 208   # 0x34b6
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x34ba
L34be:  MOVI             R1, 255   # 0x34be
        SETP_LT_NP       P0, R0, R0, R1   # 0x34c2
        LD_LOCAL         R3, 192   # 0x34c6
        BRA_PRED         0, L34dc   # 0x34ca
        LD_LOCAL         R1, 204   # 0x34ce
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34d2
        C_ADDI           R0, 1   # 0x34d6
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34d8
L34dc:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34dc
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34e0
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x34e4
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x34e8
        C_MOV            R1, R14   # 0x34ec
        CALL             R14, 124512   # 0x34ee
        MOVI             R15, 2   # 0x34f2
        LD_GLOBAL        R15, R15, 24   # 0x34f6
        SRD              R3, 3   # 0x34fa
        LD_LOCAL         R4, 196   # 0x34fc
        C_ADD            R15, R3   # 0x3500
        LD_LOCAL         R3, 200   # 0x3502
        LD_LOCAL         R10, 180   # 0x3506
        LD_LOCAL         R6, 188   # 0x350a
        LD_LOCAL         R14, 184   # 0x350e
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3512
        SETP_NE_NPI      P0, R0, R0, 14   # 0x3516
        LD_LOCAL         R1, 192   # 0x351a
        BRA_PRED         0, L356a   # 0x351e
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3522
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3526
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x352a
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x352e
        C_MOV            R1, R14   # 0x3532
        C_MOV            R2, R6   # 0x3534
        CALL             R14, 124476   # 0x3536
        MOVI             R15, 2   # 0x353a
        LD_GLOBAL        R15, R15, 24   # 0x353e
        SRD              R3, 3   # 0x3542
        LD_LOCAL         R2, 196   # 0x3544
        C_ADD            R15, R3   # 0x3548
        LD_LOCAL         R3, 200   # 0x354a
        LD_LOCAL         R10, 180   # 0x354e
        LD_LOCAL         R6, 188   # 0x3552
        LD_LOCAL         R14, 184   # 0x3556
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x355a
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x355e
        LD_LOCAL         R1, 192   # 0x3562
        BRA_PRED         0, L33a0   # 0x3566
L356a:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x356a
        BRA_PRED         4, L35cc   # 0x356e
        C_BRA            L3592   # 0x3572
L3574:  LD_LOCAL         R2, 204   # 0x3574
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3578
        C_ADDI           R1, 1   # 0x357c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x357e
        LD_LOCAL         R6, 188   # 0x3582
        LD_LOCAL         R3, 200   # 0x3586
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x358a
        BRA_PRED         4, L35cc   # 0x358e
L3592:  LD_LOCAL         R0, 192   # 0x3592
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3596
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x359a
        LD_LOCAL         R0, 196   # 0x359e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x35a2
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x35a6
        C_MOV            R1, R14   # 0x35aa
        C_MOV            R2, R6   # 0x35ac
        CALL             R14, 124416   # 0x35ae
        MOVI             R15, 2   # 0x35b2
        LD_GLOBAL        R15, R15, 24   # 0x35b6
        SRD              R3, 3   # 0x35ba
        LD_LOCAL         R10, 180   # 0x35bc
        LD_LOCAL         R6, 188   # 0x35c0
        LD_LOCAL         R14, 184   # 0x35c4
        C_ADD            R15, R3   # 0x35c8
        C_BRA            L35da   # 0x35ca
L35cc:  LD_LOCAL         R1, 204   # 0x35cc
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35d0
        C_ADDI           R0, 1   # 0x35d4
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35d6
L35da:  LD_LOCAL         R7, 236   # 0x35da
        LD_LOCAL         R8, 240   # 0x35de
        LD_LOCAL         R9, 244   # 0x35e2
        LD_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x35e6
        LD_LOCAL         R1, 228   # 0x35ea
        C_SHLI           R1, 2   # 0x35ee
        C_ADD            R1, R6   # 0x35f0
        ADDI48           R2, R1, 20612   # 0x35f2
        ADDI48           R1, R1, 20868   # 0x35f8
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x35fe
        LD_LOCAL         R0, 212   # 0x3602
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3606
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x360a
        MOVI             R0, 4093   # 0x360e
        LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x3612
        SETP_LT_NP       P0, R0, R0, R3   # 0x3616
        BRA_PRED         0, L382e   # 0x361a
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x361e
        LD_GLOBAL_IDX    R1, R14, R9, 0, 0   # 0x3622
        MOVI             R5, 65535   # 0x3626
        SHRI             R2, R0, 16   # 0x362a
        SHLI             R1, R1, 16   # 0x362e
        C_AND            R0, R5   # 0x3632
        C_OR             R1, R2   # 0x3634
        C_ADD            R0, R3   # 0x3636
        MOVI             R2, 12   # 0x3638
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x363c
        MOVI             R2, 4094   # 0x3640
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x3644
        ADDI             R0, R1, 1   # 0x3648
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x364c
        SETP_LT_NP       P0, R0, R2, R1   # 0x3650
        BRA_PRED         0, L3684   # 0x3654
        LD_LOCAL         R1, 212   # 0x3658
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x365c
        LD_GLOBAL_IDX    R2, R14, R8, 0, 0   # 0x3660
        LD_GLOBAL_IDX    R4, R14, R9, 0, 0   # 0x3664
        SHRI             R5, R2, 16   # 0x3668
        SHLI             R4, R4, 16   # 0x366c
        C_OR             R4, R5   # 0x3670
        MOVI             R5, 65535   # 0x3672
        C_AND            R2, R5   # 0x3676
        C_ADD            R0, R2   # 0x3678
        SZ_GLOBAL_ST_8   R1, R4, R0, 0, 0   # 0x367a
        LD_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x367e
        C_BRA            L3692   # 0x3682
L3684:  LD_LOCAL         R2, 204   # 0x3684
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3688
        C_ADDI           R1, 1   # 0x368c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x368e
L3692:  ADDI             R1, R0, 1   # 0x3692
        MOVI             R2, 4094   # 0x3696
        ST_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x369a
        SETP_LT_NP       P0, R0, R2, R0   # 0x369e
        BRA_PRED         0, L36ca   # 0x36a2
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x36a6
        LD_GLOBAL_IDX    R2, R14, R9, 0, 0   # 0x36aa
        SHRI             R4, R0, 16   # 0x36ae
        SHLI             R2, R2, 16   # 0x36b2
        C_AND            R0, R5   # 0x36b6
        C_OR             R2, R4   # 0x36b8
        C_ADD            R0, R1   # 0x36ba
        MOVI             R1, 0   # 0x36bc
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x36c0
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x36c4
        C_BRA            L36d8   # 0x36c8
L36ca:  LD_LOCAL         R2, 204   # 0x36ca
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36ce
        C_ADDI           R0, 1   # 0x36d2
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36d4
L36d8:  ADDI             R0, R1, 1   # 0x36d8
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x36dc
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x36e0
        SETP_NE_NPI      P0, R0, R0, 12   # 0x36e4
        BRA_PRED         0, L382e   # 0x36e8
        LD_LOCAL         R0, 220   # 0x36ec
        MOVI             R1, 1   # 0x36f0
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36f4
        C_MOV            R1, R14   # 0x36f8
        C_MOV            R2, R6   # 0x36fa
        CALL             R14, 127512   # 0x36fc
        MOVI             R15, 2   # 0x3700
        LD_GLOBAL        R15, R15, 24   # 0x3704
        SRD              R3, 3   # 0x3708
        LD_LOCAL         R5, 180   # 0x370a
        LD_LOCAL         R6, 188   # 0x370e
        LD_LOCAL         R14, 184   # 0x3712
        LD_LOCAL         R0, 216   # 0x3716
        MOVI             R7, 24   # 0x371a
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x371e
        LD_LOCAL         R8, 232   # 0x3722
        C_ADD            R15, R3   # 0x3726
        SETP_LE_NP       P0, R0, R1, R8   # 0x3728
        BRA_PRED         0, L381e   # 0x372c
        SUB              R0, R1, R8, R0   # 0x3730
        C_ANDI           R0, 1   # 0x3734
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3736
        C_MOV            R0, R1   # 0x373a
        BRA_PRED         4, L3782   # 0x373c
        ADDI             R0, R1, -1   # 0x3740
        SHLI             R2, R0, 4   # 0x3744
        C_ADD            R2, R6   # 0x3748
        ADDI48           R3, R2, 12288   # 0x374a
        ADDI48           R4, R2, 12292   # 0x3750
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3756
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x375a
        MADLO            R3, R3, R7, R6   # 0x375e
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x3762
        ADDI48           R4, R2, 12296   # 0x3766
        ADDI48           R2, R2, 12300   # 0x376c
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3772
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x3776
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x377a
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x377e
L3782:  ADDI             R2, R8, 1   # 0x3782
        SETP_EQ_NP       P0, R0, R1, R2   # 0x3786
        BRA_PRED         0, L3816   # 0x378a
L378e:  SHLI             R1, R0, 4   # 0x378e
        ADDI             R0, R0, -2   # 0x3792
        C_ADD            R1, R6   # 0x3796
        ADDI48           R2, R1, 12272   # 0x3798
        ADDI48           R3, R1, 12276   # 0x379e
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37a4
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37a8
        MADLO            R2, R2, R7, R6   # 0x37ac
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37b0
        ADDI48           R3, R1, 12280   # 0x37b4
        ADDI48           R1, R1, 12284   # 0x37ba
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37c0
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37c4
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37c8
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37cc
        SHLI             R1, R0, 4   # 0x37d0
        C_ADD            R1, R6   # 0x37d4
        ADDI48           R2, R1, 12288   # 0x37d6
        ADDI48           R3, R1, 12292   # 0x37dc
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37e2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37e6
        MADLO            R2, R2, R7, R6   # 0x37ea
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37ee
        ADDI48           R3, R1, 12296   # 0x37f2
        ADDI48           R1, R1, 12300   # 0x37f8
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37fe
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x3802
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3806
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x380a
        SETP_LT_NP       P0, R0, R8, R0   # 0x380e
        BRA_PRED         0, L378e   # 0x3812
L3816:  LD_LOCAL         R0, 216   # 0x3816
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x381a
L381e:  LD_LOCAL         R0, 220   # 0x381e
        MOVI             R1, 0   # 0x3822
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3826
        BRA              L3198   # 0x382a
L382e:  LD_LOCAL         R1, 204   # 0x382e
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3832
        C_ADDI           R0, 1   # 0x3836
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3838
L383c:  LD_LOCAL         R0, 284   # 0x383c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3840
        SETP_LT_NPI      P0, R0, R0, 1   # 0x3844
        LD_LOCAL         R8, 260   # 0x3848
        LD_LOCAL         R9, 264   # 0x384c
        BRA_PRED         0, L38ce   # 0x3850
        MOVI             R1, 0   # 0x3854
        MOVI             R2, 4094   # 0x3858
L385c:  SHLI             R3, R1, 2   # 0x385c
        C_ADD            R3, R6   # 0x3860
        ADDI48           R3, R3, 21124   # 0x3862
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3868
        SETP_LT_NP       P0, R0, R2, R3   # 0x386c
        BRA_PRED         0, L38ce   # 0x3870
        C_ADD            R3, R8   # 0x3874
        SZ_GLOBAL_LD_U8  R4, R9, R3, 0, 0   # 0x3876
        SZ_GLOBAL_LD_U8  R3, R9, R3, 0, 1   # 0x387a
        LD_LOCAL         R5, 224   # 0x387e
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3882
        SETP_LE_NP       P0, R0, R5, R4   # 0x3886
        BRA_PRED         0, L38b6   # 0x388a
        C_SHLI           R4, 2   # 0x388e
        C_ADD            R4, R6   # 0x3890
        ADDI48           R5, R4, 20612   # 0x3892
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3898
        SETP_LT_NPI      P0, R0, R5, 0   # 0x389c
        BRA_PRED         0, L38b6   # 0x38a0
        ADDI48           R4, R4, 20868   # 0x38a4
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x38aa
        SETP_EQ_NP       P0, R0, R4, R3   # 0x38ae
        BRA_PRED         0, L38c4   # 0x38b2
L38b6:  LD_LOCAL         R4, 204   # 0x38b6
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38ba
        C_ADDI           R3, 1   # 0x38be
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38c0
L38c4:  C_ADDI           R1, 1   # 0x38c4
        SETP_NE_NP       P0, R0, R0, R1   # 0x38c6
        BRA_PRED         0, L385c   # 0x38ca
L38ce:  LD_LOCAL         R0, 236   # 0x38ce
        MOVI             R2, 4096   # 0x38d2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38d6
        SETP_LT_NP       P0, R0, R0, R2   # 0x38da
        MOV_P            R2, 0, R0, R0, R0   # 0x38de
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38e2
        BRA_PRED         0, L3902   # 0x38e6
        ANDI             R1, R2, 3   # 0x38ea
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38ee
        BRA_PRED         4, L390a   # 0x38f2
        MOVI48           R2, 2166136261   # 0x38f6
        MOVI             R3, 0   # 0x38fc
        C_BRA            L395a   # 0x3900
L3902:  MOVI48           R2, 2166136261   # 0x3902
        C_BRA            L3982   # 0x3908
L390a:  MOVI             R3, 8188   # 0x390a
        AND              R4, R2, R3, R0   # 0x390e
        MOVI48           R2, 2166136261   # 0x3912
        MOVI             R3, 0   # 0x3918
        MOVI48           R5, 16777619   # 0x391c
L3922:  ADD              R6, R3, R8, R0   # 0x3922
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x3926
        C_ADDI           R3, 4   # 0x392a
        C_XOR            R2, R7   # 0x392c
        ADDI             R7, R6, 1   # 0x392e
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3932
        C_MUL_LO         R2, R5   # 0x3936
        C_XOR            R2, R7   # 0x3938
        ADDI             R7, R6, 2   # 0x393a
        C_ADDI           R6, 3   # 0x393e
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3940
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x3944
        C_MUL_LO         R2, R5   # 0x3948
        C_XOR            R2, R7   # 0x394a
        C_MUL_LO         R2, R5   # 0x394c
        C_XOR            R2, R6   # 0x394e
        SETP_EQ_NP       P0, R0, R4, R3   # 0x3950
        C_MUL_LO         R2, R5   # 0x3954
        BRA_PRED         4, L3922   # 0x3956
L395a:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x395a
        BRA_PRED         0, L3982   # 0x395e
        MOVI48           R4, 16777619   # 0x3962
L3968:  ADD              R5, R8, R3, R0   # 0x3968
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x396c
        ADDI             R1, R1, -1   # 0x3970
        C_ADDI           R3, 1   # 0x3974
        C_XOR            R2, R5   # 0x3976
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3978
        C_MUL_LO         R2, R4   # 0x397c
        BRA_PRED         0, L3968   # 0x397e
L3982:  LD_LOCAL         R1, 252   # 0x3982
        LD_LOCAL         R3, 256   # 0x3986
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x398a
        LD_LOCAL         R0, 272   # 0x398e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3992
        ST_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x3996
        LD_LOCAL         R0, 276   # 0x399a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x399e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x39a2
        LD_LOCAL         R0, 204   # 0x39a6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39aa
        ST_GLOBAL_IDX    R0, R1, R3, 0, 12   # 0x39ae
        ST_GLOBAL_IDX    R2, R1, R3, 0, 16   # 0x39b2
        LD_LOCAL         R0, 224   # 0x39b6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39ba
        ST_GLOBAL_IDX    R0, R1, R3, 0, 20   # 0x39be
        LD_LOCAL         R0, 280   # 0x39c2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39c6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 24   # 0x39ca
        LD_LOCAL         R0, 268   # 0x39ce
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39d2
        ST_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x39d6
        LD_LOCAL         R14, 248   # 0x39da
        C_RET            224   # 0x39de
        MOVI             R15, 2   # 0x39e0
        LD_GLOBAL        R15, R15, 24   # 0x39e4
        MOVI             R0, 2   # 0x39e8
        SRD              R14, 3   # 0x39ec
        LD_GLOBAL        R4, R0, 32   # 0x39ee
        LD_GLOBAL        R7, R0, 36   # 0x39f2
        LD_GLOBAL        R6, R0, 40   # 0x39f6
        LD_GLOBAL        R8, R0, 44   # 0x39fa
        LD_GLOBAL        R1, R0, 48   # 0x39fe
        LD_GLOBAL        R2, R0, 52   # 0x3a02
        LD_GLOBAL        R12, R0, 56   # 0x3a06
        SRD              R11, 0   # 0x3a0a
        SHLI             R0, R11, 15   # 0x3a0c
        MUL_LO           R5, R11, R12, R0   # 0x3a10
        ADD              R9, R2, R0, R0   # 0x3a14
        C_ADD            R15, R14   # 0x3a18
        SHLI             R3, R5, 12   # 0x3a1a
        ST_LOCAL         R5, 288   # 0x3a1e
        SHLI             R10, R5, 3   # 0x3a22
        SETP_LT_NPI      P0, R0, R12, 1   # 0x3a26
        ST_LOCAL         R4, 300   # 0x3a2a
        ST_LOCAL         R6, 292   # 0x3a2e
        ST_LOCAL         R1, 304   # 0x3a32
        ST_LOCAL         R9, 308   # 0x3a36
        ST_LOCAL         R11, 332   # 0x3a3a
        ADD              R5, R7, R3, R0   # 0x3a3e
        ST_LOCAL         R5, 328   # 0x3a42
        ST_LOCAL         R8, 340   # 0x3a46
        ST_LOCAL         R10, 344   # 0x3a4a
        BRA_PRED         0, L3ab0   # 0x3a4e
        SRAI             R0, R11, 31   # 0x3a52
        SHRI             R0, R0, 29   # 0x3a56
        C_ADD            R0, R11   # 0x3a5a
        ANDI             R0, R0, -8   # 0x3a5c
        SUB              R3, R11, R0, R0   # 0x3a60
        SHLI             R0, R10, 2   # 0x3a64
        C_ADD            R0, R8   # 0x3a68
        ST_GLOBAL        R0, R15, 4   # 0x3a6a
        C_MOV            R2, R9   # 0x3a6e
        LD_LOCAL         R5, 328   # 0x3a70
        LD_LOCAL         R6, 292   # 0x3a74
        ST_LOCAL         R12, 296   # 0x3a78
        CALL             R14, 129509   # 0x3a7c
        MOVI             R15, 2   # 0x3a80
        LD_GLOBAL        R15, R15, 24   # 0x3a84
        SRD              R3, 3   # 0x3a88
        LD_LOCAL         R12, 296   # 0x3a8a
        LD_LOCAL         R5, 328   # 0x3a8e
        LD_LOCAL         R11, 332   # 0x3a92
        LD_LOCAL         R10, 344   # 0x3a96
        LD_LOCAL         R9, 308   # 0x3a9a
        LD_LOCAL         R8, 340   # 0x3a9e
        LD_LOCAL         R1, 304   # 0x3aa2
        LD_LOCAL         R6, 292   # 0x3aa6
        LD_LOCAL         R4, 300   # 0x3aaa
        C_ADD            R15, R3   # 0x3aae
L3ab0:  SETP_LT_NPI      P0, R0, R12, 2   # 0x3ab0
        BRA_PRED         0, L3c30   # 0x3ab4
        ADDI             R0, R12, -1   # 0x3ab8
        MOVI             R10, 1   # 0x3abc
        ANDI             R2, R0, 1   # 0x3ac0
        ST_LOCAL         R2, 348   # 0x3ac4
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x3ac8
        BRA_PRED         0, L3be0   # 0x3acc
        LD_LOCAL         R3, 288   # 0x3ad0
        LD_LOCAL         R2, 340   # 0x3ad4
        ANDI             R0, R0, -2   # 0x3ad8
        C_NEG            R0, R0   # 0x3adc
        ST_LOCAL         R0, 336   # 0x3ade
        MOVI             R0, 0   # 0x3ae2
        ST_LOCAL         R0, 288   # 0x3ae6
        C_SHLI           R3, 5   # 0x3aea
        C_ADD            R2, R3   # 0x3aec
        MOVI             R3, 16   # 0x3aee
        ADDI             R2, R2, 64   # 0x3af2
L3af6:  ST_LOCAL         R3, 316   # 0x3af6
        ADD              R3, R11, R10, R0   # 0x3afa
        ST_LOCAL         R2, 296   # 0x3afe
        ST_LOCAL         R10, 312   # 0x3b02
        SRAI             R0, R3, 31   # 0x3b06
        ST_LOCAL         R3, 324   # 0x3b0a
        SHRI             R0, R0, 29   # 0x3b0e
        C_ADD            R0, R3   # 0x3b12
        ANDI             R0, R0, -8   # 0x3b14
        C_SUB            R3, R0   # 0x3b18
        LD_LOCAL         R0, 288   # 0x3b1a
        ST_LOCAL         R0, 288   # 0x3b1e
        C_ADD            R0, R5   # 0x3b22
        ST_LOCAL         R0, 320   # 0x3b24
        ADDI48           R5, R0, 4096   # 0x3b28
        ADDI             R0, R2, -32   # 0x3b2e
        ST_GLOBAL        R0, R15, 4   # 0x3b32
        C_MOV            R2, R9   # 0x3b36
        LD_LOCAL         R6, 292   # 0x3b38
        CALL             R14, 129413   # 0x3b3c
        MOVI             R15, 2   # 0x3b40
        LD_GLOBAL        R15, R15, 24   # 0x3b44
        SRD              R3, 3   # 0x3b48
        LD_LOCAL         R0, 324   # 0x3b4a
        LD_LOCAL         R2, 320   # 0x3b4e
        C_ADDI           R0, 1   # 0x3b52
        C_ADD            R15, R3   # 0x3b54
        ADDI48           R5, R2, 8192   # 0x3b56
        SRAI             R1, R0, 31   # 0x3b5c
        SHRI             R1, R1, 29   # 0x3b60
        C_ADD            R1, R0   # 0x3b64
        ANDI             R1, R1, -8   # 0x3b66
        SUB              R3, R0, R1, R0   # 0x3b6a
        LD_LOCAL         R0, 288   # 0x3b6e
        ADDI48           R0, R0, 8192   # 0x3b72
        ST_LOCAL         R0, 288   # 0x3b78
        LD_LOCAL         R0, 296   # 0x3b7c
        ST_GLOBAL        R0, R15, 4   # 0x3b80
        LD_LOCAL         R1, 304   # 0x3b84
        LD_LOCAL         R2, 308   # 0x3b88
        LD_LOCAL         R4, 300   # 0x3b8c
        LD_LOCAL         R6, 292   # 0x3b90
        CALL             R14, 129369   # 0x3b94
        MOVI             R15, 2   # 0x3b98
        LD_GLOBAL        R15, R15, 24   # 0x3b9c
        SRD              R3, 3   # 0x3ba0
        C_ADD            R15, R3   # 0x3ba2
        LD_LOCAL         R3, 316   # 0x3ba4
        LD_LOCAL         R2, 296   # 0x3ba8
        LD_LOCAL         R10, 312   # 0x3bac
        LD_LOCAL         R5, 328   # 0x3bb0
        LD_LOCAL         R11, 332   # 0x3bb4
        LD_LOCAL         R9, 308   # 0x3bb8
        LD_LOCAL         R1, 304   # 0x3bbc
        LD_LOCAL         R6, 292   # 0x3bc0
        LD_LOCAL         R4, 300   # 0x3bc4
        LD_LOCAL         R0, 336   # 0x3bc8
        C_ADDI           R10, 2   # 0x3bcc
        ADDI             R2, R2, 64   # 0x3bce
        ADDI             R3, R3, 16   # 0x3bd2
        C_ADD            R0, R10   # 0x3bd6
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3bd8
        BRA_PRED         0, L3af6   # 0x3bdc
L3be0:  LD_LOCAL         R0, 348   # 0x3be0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3be4
        LD_LOCAL         R7, 340   # 0x3be8
        LD_LOCAL         R8, 344   # 0x3bec
        BRA_PRED         0, L3c30   # 0x3bf0
        ADD              R0, R10, R11, R0   # 0x3bf4
        C_SHLI           R8, 2   # 0x3bf8
        SRAI             R2, R0, 31   # 0x3bfa
        SHRI             R2, R2, 29   # 0x3bfe
        C_ADD            R2, R0   # 0x3c02
        ANDI             R2, R2, -8   # 0x3c04
        SUB              R3, R0, R2, R0   # 0x3c08
        SHLI             R0, R10, 12   # 0x3c0c
        C_SHLI           R10, 5   # 0x3c10
        C_ADD            R5, R0   # 0x3c12
        ADD              R0, R7, R8, R0   # 0x3c14
        C_ADD            R0, R10   # 0x3c18
        ST_GLOBAL        R0, R15, 4   # 0x3c1a
        C_MOV            R2, R9   # 0x3c1e
        CALL             R14, 129299   # 0x3c20
        MOVI             R15, 2   # 0x3c24
        LD_GLOBAL        R15, R15, 24   # 0x3c28
        SRD              R3, 3   # 0x3c2c
        C_ADD            R15, R3   # 0x3c2e
L3c30:  C_EXIT           0   # 0x3c30

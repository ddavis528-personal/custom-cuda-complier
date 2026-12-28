# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x3996.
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
        ADDI48           R8, R2, 27344   # 0x01ca
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x01d0
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x01d4
        LD_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x01d8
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
        BRA_PRED         4, L047c   # 0x02d4
        MOVI             R6, 93   # 0x02d8
        SETP_LT_NP       P0, R0, R6, R7   # 0x02dc
        BRA_PRED         0, L04b4   # 0x02e0
        MOVI             R6, 59   # 0x02e4
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e8
        BRA_PRED         4, L052c   # 0x02ec
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02f0
        BRA_PRED         0, L059a   # 0x02f4
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f8
        BRA_PRED         0, L0580   # 0x02fc
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x0300
        BRA_PRED         4, L05da   # 0x0304
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0308
        BRA_PRED         0, L05e6   # 0x030c
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0310
        MOVI             R3, 29   # 0x0314
        BRA_PRED         0, L05da   # 0x0318
        C_ADDI           R13, 2   # 0x031c
        MOVI             R3, 32   # 0x031e
        BRA              L05ec   # 0x0322
L0326:  MOVI             R3, 0   # 0x0326
        BRA              L05ec   # 0x032a
L032e:  ST_LOCAL         R8, 20   # 0x032e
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
        LD_LOCAL         R8, 20   # 0x03d4
        BRA              L05ec   # 0x03d8
L03dc:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03dc
        BRA_PRED         0, L044a   # 0x03e0
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e4
        ANDI             R0, R0, 223   # 0x03e8
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03ec
        BRA_PRED         0, L044a   # 0x03f0
        C_ADDI           R13, 1   # 0x03f4
        MOVI             R0, 0   # 0x03f6
        MOVI             R4, 9   # 0x03fa
        PMOV_IMM         P0, 4294967295   # 0x03fe
L0404:  ADD              R6, R13, R10, R0   # 0x0404
        C_ADDI           R6, 1   # 0x0408
        SZ_GLOBAL_LD_S8  R7, R3, R6, 0, 0   # 0x040a
        ADDI             R6, R7, -48   # 0x040e
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x0412
        BRA_PRED         5, L043c   # 0x0416
        ORI              R6, R7, 32   # 0x041a
        ADDI             R7, R6, -97   # 0x041e
        SETP_LT_U_NPI    P1, R0, R7, 6   # 0x0422
        SHLI             R7, R0, 4   # 0x0426
        C_ADD            R6, R7   # 0x042a
        ADDI             R6, R6, -87   # 0x042c
        MOV_P            R0, 1, R6, R0, R0   # 0x0430
        C_ADDI           R13, 1   # 0x0434
        BRA_PRED         5, L0474   # 0x0436
        C_BRA            L0448   # 0x043a
L043c:  C_SHLI           R0, 4   # 0x043c
        POR              P1, 0, 0   # 0x043e
        C_OR             R0, R6   # 0x0440
        C_ADDI           R13, 1   # 0x0442
        BRA_PRED         5, L0474   # 0x0444
L0448:  C_BRA            L0404   # 0x0448
L044a:  ADDI             R7, R6, -48   # 0x044a
        MOVI             R0, 0   # 0x044e
        MOVI             R4, 10   # 0x0452
        MOVI             R6, 9   # 0x0456
L045a:  C_ADDI           R13, 1   # 0x045a
        MADLO            R0, R0, R4, R7   # 0x045c
        ADD              R7, R10, R13, R0   # 0x0460
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x0464
        ADDI             R7, R7, -48   # 0x0468
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x046c
        BRA_PRED         4, L045a   # 0x0470
L0474:  MOVI             R3, 1   # 0x0474
        BRA              L05ec   # 0x0478
L047c:  MOVI             R6, 40   # 0x047c
        SETP_LT_NP       P0, R0, R6, R7   # 0x0480
        BRA_PRED         4, L04de   # 0x0484
        MOVI             R5, 42   # 0x0488
        SETP_LT_NP       P0, R0, R5, R7   # 0x048c
        BRA_PRED         4, L0516   # 0x0490
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x0494
        BRA_PRED         0, L057a   # 0x0498
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x049c
        BRA_PRED         0, L0574   # 0x04a0
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04a4
        BRA_PRED         4, L05da   # 0x04a8
        MOVI             R3, 34   # 0x04ac
        BRA              L05da   # 0x04b0
L04b4:  MOVI             R6, 123   # 0x04b4
        SETP_LT_NP       P0, R0, R6, R7   # 0x04b8
        BRA_PRED         4, L0542   # 0x04bc
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04c0
        BRA_PRED         0, L05b6   # 0x04c4
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04c8
        BRA_PRED         0, L058e   # 0x04cc
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04d0
        BRA_PRED         4, L05da   # 0x04d4
        MOVI             R3, 18   # 0x04d8
        C_BRA            L05da   # 0x04dc
L04de:  MOVI             R6, 37   # 0x04de
        SETP_LT_NP       P0, R0, R6, R7   # 0x04e2
        BRA_PRED         0, L0500   # 0x04e6
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x04ea
        BRA_PRED         0, L0558   # 0x04ee
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x04f2
        BRA_PRED         4, L05da   # 0x04f6
        MOVI             R3, 37   # 0x04fa
        C_BRA            L05da   # 0x04fe
L0500:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x0500
        BRA_PRED         0, L0566   # 0x0504
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x0508
        BRA_PRED         4, L05da   # 0x050c
        MOVI             R3, 10   # 0x0510
        C_BRA            L05da   # 0x0514
L0516:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x0516
        BRA_PRED         0, L0594   # 0x051a
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x051e
        BRA_PRED         4, L05da   # 0x0522
        MOVI             R3, 35   # 0x0526
        C_BRA            L05da   # 0x052a
L052c:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x052c
        BRA_PRED         0, L05d0   # 0x0530
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x0534
        BRA_PRED         4, L05da   # 0x0538
        MOVI             R3, 15   # 0x053c
        C_BRA            L05da   # 0x0540
L0542:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0542
        BRA_PRED         0, L05d6   # 0x0546
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x054a
        BRA_PRED         4, L05da   # 0x054e
        MOVI             R3, 12   # 0x0552
        C_BRA            L05da   # 0x0556
L0558:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x0558
        MOVI             R6, 26   # 0x055c
        MOVI             R3, 17   # 0x0560
        C_BRA            L05c2   # 0x0564
L0566:  SETP_EQ_NPI      P0, R0, R5, 38   # 0x0566
        MOVI             R6, 21   # 0x056a
        MOVI             R3, 24   # 0x056e
        C_BRA            L05c2   # 0x0572
L0574:  MOVI             R3, 14   # 0x0574
        C_BRA            L05da   # 0x0578
L057a:  MOVI             R3, 33   # 0x057a
        C_BRA            L05da   # 0x057e
L0580:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x0580
        MOVI             R6, 25   # 0x0584
        MOVI             R3, 16   # 0x0588
        C_BRA            L05c2   # 0x058c
L058e:  MOVI             R3, 13   # 0x058e
        C_BRA            L05da   # 0x0592
L0594:  MOVI             R3, 11   # 0x0594
        C_BRA            L05da   # 0x0598
L059a:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x059a
        BRA_PRED         0, L05de   # 0x059e
        SETP_NE_NPI      P0, R0, R5, 60   # 0x05a2
        MOVI             R3, 27   # 0x05a6
        BRA_PRED         0, L05da   # 0x05aa
        C_ADDI           R13, 2   # 0x05ae
        MOVI             R3, 31   # 0x05b0
        C_BRA            L05ec   # 0x05b4
L05b6:  SETP_EQ_NPI      P0, R0, R5, 124   # 0x05b6
        MOVI             R6, 20   # 0x05ba
        MOVI             R3, 22   # 0x05be
L05c2:  ADDI             R5, R13, 2   # 0x05c2
        MOV_P            R3, 0, R6, R0, R0   # 0x05c6
        MOV_P            R4, 0, R5, R0, R0   # 0x05ca
        C_BRA            L05da   # 0x05ce
L05d0:  MOVI             R3, 36   # 0x05d0
        C_BRA            L05da   # 0x05d4
L05d6:  MOVI             R3, 23   # 0x05d6
L05da:  C_MOV            R13, R4   # 0x05da
        C_BRA            L05ec   # 0x05dc
L05de:  C_ADDI           R13, 2   # 0x05de
        MOVI             R3, 28   # 0x05e0
        C_BRA            L05ec   # 0x05e4
L05e6:  C_ADDI           R13, 2   # 0x05e6
        MOVI             R3, 30   # 0x05e8
L05ec:  ADDI48           R4, R2, 27336   # 0x05ec
        ST_GLOBAL_IDX    R3, R1, R4, 0, 0   # 0x05f2
        ADDI48           R3, R2, 27340   # 0x05f6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x05fc
        ADDI48           R0, R2, 27320   # 0x0600
        ST_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x0606
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x060a
        C_ADDI           R2, 1   # 0x060e
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0610
        C_RET            224   # 0x0614
        ADDI             R0, R3, 128   # 0x0616
        MOVI             R4, 255   # 0x061a
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x061e
        ADDI48           R0, R2, 27360   # 0x0622
        MOVI             R4, 4095   # 0x0628
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x062c
        BRA_PRED         0, L0670   # 0x0630
        SETP_LT_NP       P0, R0, R4, R6   # 0x0634
        BRA_PRED         0, L06b2   # 0x0638
        ADDI48           R4, R2, 27352   # 0x063c
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0642
        ADDI48           R5, R2, 27356   # 0x0646
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x064c
        SHRI             R7, R4, 16   # 0x0650
        SHLI             R5, R5, 16   # 0x0654
        C_OR             R5, R7   # 0x0658
        MOVI             R7, 65535   # 0x065a
        C_AND            R4, R7   # 0x065e
        C_ADD            R4, R6   # 0x0660
        MOVI             R6, 1   # 0x0662
        SZ_GLOBAL_ST_8   R6, R5, R4, 0, 0   # 0x0666
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x066a
        C_BRA            L06c2   # 0x066e
L0670:  SETP_LT_NP       P0, R0, R4, R6   # 0x0670
        ADDI48           R4, R2, 27324   # 0x0674
        ADDI48           R5, R2, 27352   # 0x067a
        ADDI48           R2, R2, 27356   # 0x0680
        BRA_PRED         0, L06ea   # 0x0686
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x068a
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x068e
        SHRI             R8, R7, 16   # 0x0692
        SHLI             R15, R15, 16   # 0x0696
        C_OR             R15, R8   # 0x069a
        MOVI             R8, 65535   # 0x069c
        C_AND            R7, R8   # 0x06a0
        C_ADD            R6, R7   # 0x06a2
        MOVI             R7, 2   # 0x06a4
        SZ_GLOBAL_ST_8   R7, R15, R6, 0, 0   # 0x06a8
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06ac
        C_BRA            L06f4   # 0x06b0
L06b2:  ADDI48           R4, R2, 27324   # 0x06b2
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06b8
        C_ADDI           R5, 1   # 0x06bc
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06be
L06c2:  ADDI             R7, R6, 1   # 0x06c2
        MOVI             R4, 4094   # 0x06c6
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x06ca
        SETP_LT_NP       P0, R0, R4, R6   # 0x06ce
        BRA_PRED         0, L072c   # 0x06d2
        ADDI48           R4, R2, 27352   # 0x06d6
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x06dc
        ADDI48           R2, R2, 27356   # 0x06e0
        BRA              L07ee   # 0x06e6
L06ea:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x06ea
        C_ADDI           R7, 1   # 0x06ee
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x06f0
L06f4:  ADDI             R7, R6, 1   # 0x06f4
        MOVI             R15, 4094   # 0x06f8
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x06fc
        SETP_LT_NP       P0, R0, R15, R6   # 0x0700
        BRA_PRED         0, L073e   # 0x0704
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0708
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x070c
        SHRI             R8, R6, 16   # 0x0710
        SHLI             R15, R15, 16   # 0x0714
        C_OR             R15, R8   # 0x0718
        MOVI             R8, 65535   # 0x071a
        C_AND            R6, R8   # 0x071e
        C_ADD            R6, R7   # 0x0720
        SZ_GLOBAL_ST_8   R3, R15, R6, 0, 0   # 0x0722
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0726
        C_BRA            L0748   # 0x072a
L072c:  ADDI48           R2, R2, 27324   # 0x072c
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0732
        C_ADDI           R3, 1   # 0x0736
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0738
        C_BRA            L0818   # 0x073c
L073e:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x073e
        C_ADDI           R6, 1   # 0x0742
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0744
L0748:  ADDI             R6, R7, 1   # 0x0748
        MOVI             R15, 4094   # 0x074c
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0750
        SETP_LT_NP       P0, R0, R15, R7   # 0x0754
        BRA_PRED         0, L0784   # 0x0758
        LD_GLOBAL_IDX    R15, R1, R5, 0, 0   # 0x075c
        LD_GLOBAL_IDX    R8, R1, R2, 0, 0   # 0x0760
        SHRI             R7, R3, 8   # 0x0764
        SHRI             R9, R15, 16   # 0x0768
        SHLI             R8, R8, 16   # 0x076c
        C_OR             R8, R9   # 0x0770
        MOVI             R9, 65535   # 0x0772
        C_AND            R15, R9   # 0x0776
        C_ADD            R6, R15   # 0x0778
        SZ_GLOBAL_ST_8   R7, R8, R6, 0, 0   # 0x077a
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x077e
        C_BRA            L078e   # 0x0782
L0784:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0784
        C_ADDI           R7, 1   # 0x0788
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x078a
L078e:  ADDI             R15, R6, 1   # 0x078e
        MOVI             R7, 4094   # 0x0792
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x0796
        SRAI             R3, R3, 16   # 0x079a
        SETP_LT_NP       P0, R0, R7, R6   # 0x079e
        BRA_PRED         0, L07ca   # 0x07a2
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07a6
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07aa
        SHRI             R8, R6, 16   # 0x07ae
        SHLI             R7, R7, 16   # 0x07b2
        C_OR             R7, R8   # 0x07b6
        MOVI             R8, 65535   # 0x07b8
        C_AND            R6, R8   # 0x07bc
        C_ADD            R6, R15   # 0x07be
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x07c0
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07c4
        C_BRA            L07d4   # 0x07c8
L07ca:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07ca
        C_ADDI           R6, 1   # 0x07ce
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07d0
L07d4:  ADDI             R7, R15, 1   # 0x07d4
        MOVI             R6, 4094   # 0x07d8
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x07dc
        SETP_LT_NP       P0, R0, R6, R15   # 0x07e0
        BRA_PRED         0, L080e   # 0x07e4
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x07e8
        C_SHRI           R3, 8   # 0x07ec
L07ee:  LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x07ee
        SHRI             R5, R4, 16   # 0x07f2
        SHLI             R2, R2, 16   # 0x07f6
        C_OR             R2, R5   # 0x07fa
        MOVI             R5, 65535   # 0x07fc
        C_AND            R4, R5   # 0x0800
        C_ADD            R4, R7   # 0x0802
        SZ_GLOBAL_ST_8   R3, R2, R4, 0, 0   # 0x0804
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0808
        C_BRA            L0818   # 0x080c
L080e:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x080e
        C_ADDI           R2, 1   # 0x0812
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0814
L0818:  ADDI             R2, R7, 1   # 0x0818
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x081c
        C_RET            224   # 0x0820
        MOVI             R0, 1   # 0x0822
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x0826
        MOVI             R0, 29   # 0x082a
        SETP_LT_NP       P0, R0, R0, R1   # 0x082e
        BRA_PRED         0, L0864   # 0x0832
        MOVI             R0, 25   # 0x0836
        SETP_LT_NP       P0, R0, R0, R1   # 0x083a
        BRA_PRED         0, L0896   # 0x083e
        MOVI             R0, 23   # 0x0842
        SETP_LT_NP       P0, R0, R0, R1   # 0x0846
        BRA_PRED         0, L08dc   # 0x084a
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x084e
        BRA_PRED         0, L09ac   # 0x0852
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x0856
        BRA_PRED         4, L0a00   # 0x085a
        XOR              R1, R3, R2, R0   # 0x085e
        C_RET            224   # 0x0862
L0864:  MOVI             R0, 33   # 0x0864
        SETP_LT_NP       P0, R0, R0, R1   # 0x0868
        BRA_PRED         0, L08ba   # 0x086c
        MOVI             R0, 31   # 0x0870
        SETP_LT_NP       P0, R0, R0, R1   # 0x0874
        BRA_PRED         0, L08f2   # 0x0878
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x087c
        BRA_PRED         0, L09b2   # 0x0880
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x0884
        BRA_PRED         4, L0a00   # 0x0888
        ANDI             R0, R3, 31   # 0x088c
        SHL              R1, R2, R0, R0   # 0x0890
        C_RET            224   # 0x0894
L0896:  MOVI             R0, 27   # 0x0896
        SETP_LT_NP       P0, R0, R0, R1   # 0x089a
        BRA_PRED         0, L0908   # 0x089e
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x08a2
        BRA_PRED         0, L09b8   # 0x08a6
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x08aa
        BRA_PRED         4, L0a00   # 0x08ae
        SETP_LT_NP       P0, R0, R2, R3   # 0x08b2
        BRA              L09d8   # 0x08b6
L08ba:  MOVI             R0, 35   # 0x08ba
        SETP_LT_NP       P0, R0, R0, R1   # 0x08be
        BRA_PRED         0, L091e   # 0x08c2
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x08c6
        BRA_PRED         0, L09be   # 0x08ca
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x08ce
        BRA_PRED         4, L0a00   # 0x08d2
        MUL_LO           R1, R3, R2, R0   # 0x08d6
        C_RET            224   # 0x08da
L08dc:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x08dc
        BRA_PRED         0, L09c4   # 0x08e0
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x08e4
        BRA_PRED         4, L0a00   # 0x08e8
        SETP_EQ_NP       P0, R0, R2, R3   # 0x08ec
        C_BRA            L09d8   # 0x08f0
L08f2:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x08f2
        BRA_PRED         0, L09ca   # 0x08f6
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x08fa
        BRA_PRED         4, L0a00   # 0x08fe
        ADD              R1, R3, R2, R0   # 0x0902
        C_RET            224   # 0x0906
L0908:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x0908
        BRA_PRED         0, L09d4   # 0x090c
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x0910
        BRA_PRED         4, L0a00   # 0x0914
        SETP_LT_NP       P0, R0, R3, R2   # 0x0918
        C_BRA            L09d8   # 0x091c
L091e:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x091e
        BRA_PRED         0, L09e2   # 0x0922
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x0926
        BRA_PRED         4, L0a00   # 0x092a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x092e
        BRA_PRED         0, L0a00   # 0x0932
        MOVI48           R0, 2147483648   # 0x0936
        SETP_NE_NP       P0, R0, R2, R0   # 0x093c
        BRA_PRED         0, L094c   # 0x0940
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0944
        BRA_PRED         0, L0a00   # 0x0948
L094c:  SETP_LT_NPI      P0, R0, R2, 0   # 0x094c
        SRAI             R0, R2, 31   # 0x0950
        XOR              R1, R2, R0, R0   # 0x0954
        SUB              R0, R1, R0, R0   # 0x0958
        SRAI             R1, R3, 31   # 0x095c
        XOR              R2, R3, R1, R0   # 0x0960
        SUB              R1, R2, R1, R0   # 0x0964
        RCP_U32          R2, R1, R0, R0   # 0x0968
        MUL_LO           R3, R2, R1, R0   # 0x096c
        C_NEG            R3, R3   # 0x0970
        MUL_HI_U         R3, R2, R3, R0   # 0x0972
        C_ADD            R2, R3   # 0x0976
        MUL_HI_U         R2, R0, R2, R0   # 0x0978
        MUL_LO           R3, R2, R1, R0   # 0x097c
        SUB              R3, R0, R3, R0   # 0x0980
        SETP_LE_U_NP     P1, R0, R1, R3   # 0x0984
        ADDI             R4, R2, 1   # 0x0988
        MOV_P            R2, 1, R4, R0, R0   # 0x098c
        SUB              R4, R3, R1, R0   # 0x0990
        MOV_P            R3, 1, R4, R0, R0   # 0x0994
        SETP_LE_U_NP     P1, R0, R1, R3   # 0x0998
        ADDI             R3, R2, 1   # 0x099c
        MOV_P            R2, 1, R3, R0, R0   # 0x09a0
        C_MUL_LO         R1, R2   # 0x09a4
        SUB              R1, R0, R1, R0   # 0x09a6
        C_BRA            L0a62   # 0x09aa
L09ac:  OR               R1, R3, R2, R0   # 0x09ac
        C_RET            224   # 0x09b0
L09b2:  SETP_LE_NP       P0, R0, R3, R2   # 0x09b2
        C_BRA            L09d8   # 0x09b6
L09b8:  SETP_NE_NP       P0, R0, R2, R3   # 0x09b8
        C_BRA            L09d8   # 0x09bc
L09be:  SUB              R1, R2, R3, R0   # 0x09be
        C_RET            224   # 0x09c2
L09c4:  AND              R1, R3, R2, R0   # 0x09c4
        C_RET            224   # 0x09c8
L09ca:  ANDI             R0, R3, 31   # 0x09ca
        SRA              R1, R2, R0, R0   # 0x09ce
        C_RET            224   # 0x09d2
L09d4:  SETP_LE_NP       P0, R0, R2, R3   # 0x09d4
L09d8:  MOVI             R1, 0   # 0x09d8
        ADDI_P           R1, 0, R1, 1   # 0x09dc
        C_RET            224   # 0x09e0
L09e2:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x09e2
        BRA_PRED         0, L0a00   # 0x09e6
        MOVI48           R0, 2147483648   # 0x09ea
        SETP_NE_NP       P0, R0, R2, R0   # 0x09f0
        BRA_PRED         0, L0a0a   # 0x09f4
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x09f8
        BRA_PRED         4, L0a0a   # 0x09fc
L0a00:  MOVI             R1, 0   # 0x0a00
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a04
        C_RET            224   # 0x0a08
L0a0a:  SRAI             R0, R2, 31   # 0x0a0a
        XOR              R1, R2, R0, R0   # 0x0a0e
        SUB              R0, R1, R0, R0   # 0x0a12
        SRAI             R1, R3, 31   # 0x0a16
        XOR              R4, R3, R1, R0   # 0x0a1a
        C_SUB            R4, R1   # 0x0a1e
        RCP_U32          R1, R4, R0, R0   # 0x0a20
        MUL_LO           R5, R1, R4, R0   # 0x0a24
        C_NEG            R5, R5   # 0x0a28
        MUL_HI_U         R5, R1, R5, R0   # 0x0a2a
        C_ADD            R1, R5   # 0x0a2e
        MUL_HI_U         R1, R0, R1, R0   # 0x0a30
        MUL_LO           R5, R1, R4, R0   # 0x0a34
        C_SUB            R0, R5   # 0x0a38
        SETP_LE_U_NP     P0, R0, R4, R0   # 0x0a3a
        ADDI             R5, R1, 1   # 0x0a3e
        MOV_P            R1, 0, R5, R0, R0   # 0x0a42
        SUB              R5, R0, R4, R0   # 0x0a46
        MOV_P            R0, 0, R5, R0, R0   # 0x0a4a
        SETP_LE_U_NP     P0, R0, R4, R0   # 0x0a4e
        ADDI             R0, R1, 1   # 0x0a52
        MOV_P            R1, 0, R0, R0, R0   # 0x0a56
        XOR              R0, R2, R3, R0   # 0x0a5a
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0a5e
L0a62:  C_NEG            R0, R1   # 0x0a62
        MOV_P            R1, 0, R0, R0, R0   # 0x0a64
        C_RET            224   # 0x0a68
        MOVI             R15, 2   # 0x0a6a
        LD_GLOBAL        R15, R15, 24   # 0x0a6e
        SRD              R0, 3   # 0x0a72
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0a74
        C_ADD            R15, R0   # 0x0a78
        MOVI             R0, 21   # 0x0a7a
        SETP_LT_NP       P0, R0, R0, R6   # 0x0a7e
        BRA_PRED         0, L0af8   # 0x0a82
        ANDI             R0, R6, -2   # 0x0a86
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0a8a
        BRA_PRED         4, L0af8   # 0x0a8e
        ADDI             R0, R6, -4   # 0x0a92
        MOVI             R3, 2   # 0x0a96
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0a9a
        BRA_PRED         0, L0e4e   # 0x0a9e
        ADDI48           R0, R2, 20352   # 0x0aa2
        MOVI             R3, 0   # 0x0aa8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0aac
        SETP_LT_NP       P0, R0, R3, R0   # 0x0ab0
        BRA_PRED         4, L0b0e   # 0x0ab4
        ADDI             R0, R0, -1   # 0x0ab8
        MOVI             R3, 12   # 0x0abc
        MADLO            R3, R0, R3, R2   # 0x0ac0
        ADDI48           R4, R3, 19204   # 0x0ac4
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0aca
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0ace
        BRA_PRED         0, L0d5a   # 0x0ad2
        ADDI48           R3, R3, 19208   # 0x0ad6
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0adc
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0ae0
        BRA_PRED         0, L0de6   # 0x0ae4
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0ae8
        BRA_PRED         0, L0df6   # 0x0aec
        C_MOV            R11, R14   # 0x0af0
        C_NEG            R10, R3   # 0x0af2
        BRA              L0dfa   # 0x0af4
L0af8:  ADDI48           R0, R2, 20352   # 0x0af8
        MOVI             R7, 1   # 0x0afe
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b02
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b06
        BRA_PRED         0, L0b1e   # 0x0b0a
L0b0e:  ADDI48           R0, R2, 27324   # 0x0b0e
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b14
        C_ADDI           R2, 1   # 0x0b18
        BRA              L0e4a   # 0x0b1a
L0b1e:  SETP_LT_NPI      P0, R0, R6, 22   # 0x0b1e
        ADDI             R7, R5, -1   # 0x0b22
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b26
        BRA_PRED         0, L0bd6   # 0x0b2a
        MOVI             R0, 12   # 0x0b2e
        MADLO            R0, R7, R0, R2   # 0x0b32
        ADDI48           R3, R0, 19192   # 0x0b36
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b3c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b40
        BRA_PRED         0, L0c8e   # 0x0b44
        ADDI48           R0, R0, 19204   # 0x0b48
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b4e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0b52
        BRA_PRED         0, L0c8e   # 0x0b56
        MOVI             R0, 12   # 0x0b5a
        C_MOV            R4, R15   # 0x0b5e
        MADLO            R8, R7, R0, R2   # 0x0b60
        MOVI             R5, 0   # 0x0b64
        ADDI48           R11, R8, 19196   # 0x0b68
        ADDI48           R3, R8, 19208   # 0x0b6e
        LD_GLOBAL_IDX    R0, R1, R11, 0, 0   # 0x0b74
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b78
        C_MOV            R9, R1   # 0x0b7c
        C_MOV            R1, R6   # 0x0b7e
        C_MOV            R10, R2   # 0x0b80
        C_MOV            R2, R0   # 0x0b82
        C_MOV            R12, R14   # 0x0b84
        CALL             R14, 130636   # 0x0b86
        MOVI             R15, 2   # 0x0b8a
        LD_GLOBAL        R15, R15, 24   # 0x0b8e
        SRD              R3, 3   # 0x0b92
        C_MOV            R2, R10   # 0x0b94
        C_MOV            R14, R12   # 0x0b96
        C_MOV            R10, R1   # 0x0b98
        C_MOV            R1, R9   # 0x0b9a
        C_ADD            R15, R3   # 0x0b9c
        C_LD_GLOBAL      R0, R15   # 0x0b9e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0ba0
        BRA_PRED         0, L0c8e   # 0x0ba4
        ADDI48           R0, R8, 19188   # 0x0ba8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0bae
        ADDI48           R3, R2, 27360   # 0x0bb2
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0bb8
        C_MOV            R3, R10   # 0x0bbc
        CALL             R14, 130346   # 0x0bbe
        MOVI             R15, 2   # 0x0bc2
        LD_GLOBAL        R15, R15, 24   # 0x0bc6
        SRD              R3, 3   # 0x0bca
        C_MOV            R14, R12   # 0x0bcc
        ST_GLOBAL_IDX    R10, R1, R11, 0, 0   # 0x0bce
        C_ADD            R15, R3   # 0x0bd2
        C_RET            224   # 0x0bd4
L0bd6:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0bd6
        BRA_PRED         0, L0c44   # 0x0bda
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0bde
        MOVI             R5, 4094   # 0x0be2
        SETP_LT_NP       P0, R0, R5, R0   # 0x0be6
        BRA_PRED         0, L0c44   # 0x0bea
        ADDI48           R5, R2, 27360   # 0x0bee
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0bf4
        ADDI48           R6, R2, 27352   # 0x0bf8
        ADDI48           R9, R2, 27356   # 0x0bfe
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0c04
        LD_GLOBAL_IDX    R10, R1, R9, 0, 0   # 0x0c08
        SHRI             R11, R8, 16   # 0x0c0c
        SHLI             R10, R10, 16   # 0x0c10
        C_SUB            R5, R0   # 0x0c14
        C_OR             R10, R11   # 0x0c16
        MOVI             R11, 65535   # 0x0c18
        ADDI             R5, R5, -2   # 0x0c1c
        C_AND            R8, R11   # 0x0c20
        C_ADD            R8, R0   # 0x0c22
        SZ_GLOBAL_ST_8   R5, R10, R8, 0, 0   # 0x0c24
        C_SHRI           R5, 8   # 0x0c28
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0c2a
        LD_GLOBAL_IDX    R8, R1, R9, 0, 0   # 0x0c2e
        SHRI             R9, R6, 16   # 0x0c32
        SHLI             R8, R8, 16   # 0x0c36
        C_AND            R6, R11   # 0x0c3a
        C_OR             R8, R9   # 0x0c3c
        C_ADD            R0, R6   # 0x0c3e
        SZ_GLOBAL_ST_8   R5, R8, R0, 0, 1   # 0x0c40
L0c44:  ADDI48           R0, R2, 27360   # 0x0c44
        MOVI             R6, 4095   # 0x0c4a
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c4e
        SETP_LT_NP       P0, R0, R6, R5   # 0x0c52
        BRA_PRED         0, L0cd8   # 0x0c56
        ADDI48           R6, R2, 27352   # 0x0c5a
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0c60
        ADDI48           R8, R2, 27356   # 0x0c64
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0c6a
        SHRI             R9, R6, 16   # 0x0c6e
        SHLI             R8, R8, 16   # 0x0c72
        C_OR             R8, R9   # 0x0c76
        MOVI             R9, 65535   # 0x0c78
        C_AND            R6, R9   # 0x0c7c
        C_ADD            R5, R6   # 0x0c7e
        MOVI             R6, 13   # 0x0c80
        SZ_GLOBAL_ST_8   R6, R8, R5, 0, 0   # 0x0c84
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c88
        C_BRA            L0ce8   # 0x0c8c
L0c8e:  ADDI48           R0, R2, 27360   # 0x0c8e
        MOVI             R4, 4095   # 0x0c94
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0c98
        SETP_LT_NP       P0, R0, R4, R3   # 0x0c9c
        BRA_PRED         0, L0dbc   # 0x0ca0
        ADDI             R4, R6, 10   # 0x0ca4
        ADDI48           R5, R2, 27352   # 0x0ca8
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0cae
        ADDI48           R6, R2, 27356   # 0x0cb2
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cb8
        SHRI             R8, R5, 16   # 0x0cbc
        SHLI             R6, R6, 16   # 0x0cc0
        C_OR             R6, R8   # 0x0cc4
        MOVI             R8, 65535   # 0x0cc6
        C_AND            R5, R8   # 0x0cca
        C_ADD            R3, R5   # 0x0ccc
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 0   # 0x0cce
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0cd2
        C_BRA            L0dcc   # 0x0cd6
L0cd8:  ADDI48           R6, R2, 27324   # 0x0cd8
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0cde
        C_ADDI           R8, 1   # 0x0ce2
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0ce4
L0ce8:  C_ADDI           R5, 1   # 0x0ce8
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cea
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0cee
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0cf2
        BRA_PRED         0, L0dd2   # 0x0cf6
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0cfa
        MOVI             R3, 4094   # 0x0cfe
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d02
        BRA_PRED         0, L0dd2   # 0x0d06
        ADDI48           R4, R2, 27352   # 0x0d0a
        ADDI48           R6, R2, 27356   # 0x0d10
        SUB              R3, R5, R0, R0   # 0x0d16
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0d1a
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d1e
        ADDI             R3, R3, -2   # 0x0d22
        SHRI             R9, R5, 16   # 0x0d26
        SHLI             R8, R8, 16   # 0x0d2a
        C_OR             R8, R9   # 0x0d2e
        MOVI             R9, 65535   # 0x0d30
        C_AND            R5, R9   # 0x0d34
        C_ADD            R5, R0   # 0x0d36
        SZ_GLOBAL_ST_8   R3, R8, R5, 0, 0   # 0x0d38
        C_SHRI           R3, 8   # 0x0d3c
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d3e
        LD_GLOBAL_IDX    R5, R1, R6, 0, 0   # 0x0d42
        SHRI             R6, R4, 16   # 0x0d46
        SHLI             R5, R5, 16   # 0x0d4a
        C_AND            R4, R9   # 0x0d4e
        C_OR             R5, R6   # 0x0d50
        C_ADD            R0, R4   # 0x0d52
        SZ_GLOBAL_ST_8   R3, R5, R0, 0, 1   # 0x0d54
        C_BRA            L0dd2   # 0x0d58
L0d5a:  ADDI48           R0, R2, 27360   # 0x0d5a
        MOVI             R4, 4095   # 0x0d60
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d64
        SETP_LT_NP       P0, R0, R4, R3   # 0x0d68
        BRA_PRED         0, L0e36   # 0x0d6c
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0d70
        MOVI             R5, 16   # 0x0d74
        SETP_EQ_NPI      P1, R0, R6, 5   # 0x0d78
        MOVI             R4, 15   # 0x0d7c
        MOV_P            R5, 1, R4, R0, R0   # 0x0d80
        MOVI             R4, 14   # 0x0d84
        MOV_P            R5, 0, R4, R0, R0   # 0x0d88
        ADDI48           R4, R2, 27352   # 0x0d8c
        ADDI48           R2, R2, 27356   # 0x0d92
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d98
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0d9c
        SHRI             R6, R4, 16   # 0x0da0
        SHLI             R2, R2, 16   # 0x0da4
        C_OR             R2, R6   # 0x0da8
        MOVI             R6, 65535   # 0x0daa
        C_AND            R4, R6   # 0x0dae
        C_ADD            R3, R4   # 0x0db0
        SZ_GLOBAL_ST_8   R5, R2, R3, 0, 0   # 0x0db2
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0db6
        C_BRA            L0e46   # 0x0dba
L0dbc:  ADDI48           R4, R2, 27324   # 0x0dbc
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0dc2
        C_ADDI           R5, 1   # 0x0dc6
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0dc8
L0dcc:  C_ADDI           R3, 1   # 0x0dcc
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dce
L0dd2:  MOVI             R0, 12   # 0x0dd2
        MADLO            R0, R7, R0, R2   # 0x0dd6
        MOVI             R2, 0   # 0x0dda
        ADDI48           R0, R0, 19192   # 0x0dde
        C_BRA            L0e4a   # 0x0de4
L0de6:  C_MOV            R11, R14   # 0x0de6
        MOVI             R10, 0   # 0x0de8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0dec
        ADDI_P           R10, 0, R10, 1   # 0x0df0
        C_BRA            L0dfa   # 0x0df4
L0df6:  C_MOV            R11, R14   # 0x0df6
        C_NOT            R10, R3   # 0x0df8
L0dfa:  MOVI             R3, 12   # 0x0dfa
        MADLO            R12, R0, R3, R2   # 0x0dfe
        ADDI48           R3, R2, 27360   # 0x0e02
        ADDI48           R0, R12, 19200   # 0x0e08
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e0e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e12
        C_MOV            R3, R10   # 0x0e16
        CALL             R14, 130045   # 0x0e18
        MOVI             R15, 2   # 0x0e1c
        ADDI48           R0, R12, 19208   # 0x0e20
        LD_GLOBAL        R15, R15, 24   # 0x0e26
        SRD              R3, 3   # 0x0e2a
        ST_GLOBAL_IDX    R10, R1, R0, 0, 0   # 0x0e2c
        C_MOV            R14, R11   # 0x0e30
        C_ADD            R15, R3   # 0x0e32
        C_RET            224   # 0x0e34
L0e36:  ADDI48           R2, R2, 27324   # 0x0e36
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e3c
        C_ADDI           R4, 1   # 0x0e40
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e42
L0e46:  ADDI             R2, R3, 1   # 0x0e46
L0e4a:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0e4a
L0e4e:  C_RET            224   # 0x0e4e
        ST_LOCAL         R14, 80   # 0x0e50
        C_MOV            R11, R2   # 0x0e54
        MOVI             R0, 0   # 0x0e56
        PMOV_IMM         P0, 0   # 0x0e5a
        C_MOV            R10, R1   # 0x0e60
        ST_PRED_LOCAL    1, 40   # 0x0e62
        ADDI48           R6, R11, 20352   # 0x0e66
        PMOV_IMM         P0, 4294967295   # 0x0e6c
        ST_PRED_LOCAL    1, 44   # 0x0e72
        MOVI             R1, 1   # 0x0e76
        ADDI48           R12, R11, 27328   # 0x0e7a
        MOVI             R15, 1   # 0x0e80
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x0e84
        ADDI48           R0, R11, 17664   # 0x0e88
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0e8e
        ADDI48           R0, R11, 17648   # 0x0e92
        MOVI             R1, 96   # 0x0e98
        ST_LOCAL         R0, 60   # 0x0e9c
        ST_LOCAL         R10, 32   # 0x0ea0
        ST_LOCAL         R11, 36   # 0x0ea4
        ST_LOCAL         R12, 52   # 0x0ea8
        ST_LOCAL         R6, 56   # 0x0eac
L0eb0:  SETP_LT_NP       P0, R0, R1, R15   # 0x0eb0
        ST_LOCAL         R15, 28   # 0x0eb4
        SEL              R0, 0, R15, R1, R0   # 0x0eb8
        ST_LOCAL         R0, 48   # 0x0ebc
L0ec0:  LD_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x0ec0
        MOVI             R1, 16   # 0x0ec4
        ADDI48           R14, R11, 27336   # 0x0ec8
        ADDI48           R6, R11, 27340   # 0x0ece
        ADDI48           R7, R11, 27332   # 0x0ed4
        SETP_LT_NP       P0, R0, R1, R0   # 0x0eda
        BRA_PRED         4, L0efe   # 0x0ede
        ADDI             R1, R0, -17   # 0x0ee2
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0ee6
        LD_LOCAL         R3, 28   # 0x0eea
        BRA_PRED         0, L0f0e   # 0x0eee
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0ef2
        BRA_PRED         4, L0f0e   # 0x0ef6
        BRA              L1ad0   # 0x0efa
L0efe:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0efe
        LD_LOCAL         R5, 56   # 0x0f02
        LD_LOCAL         R3, 28   # 0x0f06
        BRA_PRED         4, L0f80   # 0x0f0a
L0f0e:  LD_LOCAL         R1, 48   # 0x0f0e
        SETP_EQ_NP       P0, R0, R1, R3   # 0x0f12
        BRA_PRED         0, L1ad0   # 0x0f16
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0f1a
        BRA_PRED         4, L0f28   # 0x0f1e
        MOVI             R1, 5   # 0x0f22
        C_BRA            L0f44   # 0x0f26
L0f28:  SETP_EQ_NPI      P0, R0, R0, 34   # 0x0f28
        MOVI             R1, 4   # 0x0f2c
        BRA_PRED         0, L0f44   # 0x0f30
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0f34
        MOVI             R0, 2   # 0x0f38
        MOVI             R1, 6   # 0x0f3c
        SEL              R1, 0, R1, R0, R0   # 0x0f40
L0f44:  SHLI             R0, R3, 4   # 0x0f44
        C_ADDI           R3, 1   # 0x0f48
        C_ADD            R0, R11   # 0x0f4a
        ADDI48           R0, R0, 17664   # 0x0f4c
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x0f52
        ST_LOCAL         R3, 28   # 0x0f56
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x0f5a
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x0f5e
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x0f62
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x0f66
        C_MOV            R1, R10   # 0x0f6a
        C_MOV            R2, R11   # 0x0f6c
        CALL             R14, 129312   # 0x0f6e
        LD_LOCAL         R12, 52   # 0x0f72
        LD_LOCAL         R11, 36   # 0x0f76
        LD_LOCAL         R10, 32   # 0x0f7a
        C_BRA            L0ec0   # 0x0f7e
L0f80:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0f80
        ST_LOCAL         R14, 68   # 0x0f84
        ADDI48           R2, R11, 27360   # 0x0f88
        ST_LOCAL         R2, 84   # 0x0f8e
        ADDI48           R15, R11, 27352   # 0x0f92
        ADDI48           R8, R11, 27356   # 0x0f98
        ST_LOCAL         R15, 88   # 0x0f9e
        ST_LOCAL         R8, 92   # 0x0fa2
        ST_LOCAL         R7, 72   # 0x0fa6
        BRA_PRED         0, L0fea   # 0x0faa
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x0fae
        BRA_PRED         4, L1ad0   # 0x0fb2
        LD_GLOBAL_IDX    R1, R10, R14, 0, 0   # 0x0fb6
        SETP_NE_NPI      P0, R0, R1, 10   # 0x0fba
        LD_GLOBAL_IDX    R2, R10, R7, 0, 0   # 0x0fbe
        BRA_PRED         0, L100e   # 0x0fc2
        MOVI             R0, 24   # 0x0fc6
        MADLO            R0, R2, R0, R11   # 0x0fca
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x0fce
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x0fd2
        BRA_PRED         0, L111a   # 0x0fd6
        SETP_NE_NPI      P0, R0, R1, 3   # 0x0fda
        BRA_PRED         0, L1178   # 0x0fde
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x0fe2
        BRA              L118e   # 0x0fe6
L0fea:  LD_GLOBAL_IDX    R3, R10, R7, 0, 0   # 0x0fea
        LD_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x0fee
        SETP_LT_NPI      P0, R0, R0, 96   # 0x0ff2
        BRA_PRED         0, L1034   # 0x0ff6
        ADDI48           R0, R11, 27324   # 0x0ffa
        C_MOV            R13, R6   # 0x1000
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1002
        C_ADDI           R1, 1   # 0x1006
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1008
        C_BRA            L106c   # 0x100c
L100e:  LD_LOCAL         R0, 84   # 0x100e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1012
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x1016
        SETP_LT_NPI      P0, R0, R3, 96   # 0x101a
        BRA_PRED         0, L1086   # 0x101e
        ADDI48           R3, R11, 27324   # 0x1022
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x1028
        C_ADDI           R4, 1   # 0x102c
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x102e
        C_BRA            L10b8   # 0x1032
L1034:  C_MOV            R13, R6   # 0x1034
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1036
        ADDI             R2, R0, 1   # 0x103a
        ST_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x103e
        MOVI             R2, 12   # 0x1042
        MADLO            R0, R0, R2, R11   # 0x1046
        ADDI48           R2, R0, 19200   # 0x104a
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1050
        ADDI48           R1, R0, 19204   # 0x1054
        ADDI48           R0, R0, 19208   # 0x105a
        MOVI             R2, 1   # 0x1060
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1064
        ST_GLOBAL_IDX    R3, R10, R0, 0, 0   # 0x1068
L106c:  C_MOV            R1, R10   # 0x106c
        C_MOV            R2, R11   # 0x106e
        CALL             R14, 129745   # 0x1070
        LD_LOCAL         R0, 68   # 0x1074
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1078
        C_MOV            R6, R13   # 0x107c
        LD_LOCAL         R7, 72   # 0x107e
        BRA              L12ee   # 0x1082
L1086:  ADDI             R4, R3, 1   # 0x1086
        ST_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x108a
        MOVI             R4, 12   # 0x108e
        MOVI             R5, 0   # 0x1092
        MADLO            R3, R3, R4, R11   # 0x1096
        ADDI48           R4, R3, 19200   # 0x109a
        ST_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x10a0
        ADDI48           R4, R3, 19204   # 0x10a4
        ADDI48           R3, R3, 19208   # 0x10aa
        ST_GLOBAL_IDX    R5, R10, R4, 0, 0   # 0x10b0
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x10b4
L10b8:  MOVI             R3, 24   # 0x10b8
        MADLO            R2, R2, R3, R11   # 0x10bc
        LD_GLOBAL_IDX    R3, R10, R2, 0, 12   # 0x10c0
        SETP_NE_NPI      P0, R0, R3, 4   # 0x10c4
        BRA_PRED         0, L1106   # 0x10c8
        MOVI             R1, 4095   # 0x10cc
        SETP_LT_NP       P0, R0, R1, R0   # 0x10d0
        BRA_PRED         0, L1282   # 0x10d4
        LD_GLOBAL_IDX    R1, R10, R15, 0, 0   # 0x10d8
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x10dc
        SHRI             R4, R1, 16   # 0x10e0
        SHLI             R3, R3, 16   # 0x10e4
        C_OR             R3, R4   # 0x10e8
        MOVI             R4, 65535   # 0x10ea
        C_AND            R1, R4   # 0x10ee
        C_ADD            R0, R1   # 0x10f0
        MOVI             R1, 3   # 0x10f2
        SZ_GLOBAL_ST_8   R1, R3, R0, 0, 0   # 0x10f6
        LD_LOCAL         R5, 84   # 0x10fa
        LD_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x10fe
        BRA              L1296   # 0x1102
L1106:  ADDI48           R0, R11, 27324   # 0x1106
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x110c
        C_ADDI           R2, 1   # 0x1110
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1112
        BRA              L12ee   # 0x1116
L111a:  ADDI48           R1, R11, 27280   # 0x111a
        MOVI             R3, 63   # 0x1120
        LD_GLOBAL_IDX    R4, R10, R1, 0, 0   # 0x1124
        SETP_LT_NP       P0, R0, R3, R4   # 0x1128
        BRA_PRED         0, L1178   # 0x112c
        ADDI             R3, R4, 1   # 0x1130
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1134
        MOVI             R1, 3   # 0x1138
        ST_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x113c
        ST_GLOBAL_IDX    R4, R10, R0, 0, 16   # 0x1140
        SHLI             R0, R4, 2   # 0x1144
        ST_LOCAL         R4, 48   # 0x1148
        C_ADD            R0, R11   # 0x114c
        ADDI48           R1, R0, 20356   # 0x114e
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1154
        ADDI48           R1, R0, 20612   # 0x1158
        ADDI48           R0, R0, 20868   # 0x115e
        MOVI48           R2, 4294967295   # 0x1164
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x116a
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x116e
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x1172
        C_BRA            L1196   # 0x1176
L1178:  ADDI48           R0, R11, 27324   # 0x1178
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x117e
        C_ADDI           R1, 1   # 0x1182
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1184
        MOVI48           R0, 4294967295   # 0x1188
L118e:  ST_LOCAL         R0, 48   # 0x118e
        MOVI             R0, 10   # 0x1192
L1196:  ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x1196
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x119a
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x119e
        C_MOV            R1, R10   # 0x11a2
        C_MOV            R2, R11   # 0x11a4
        ST_LOCAL         R6, 76   # 0x11a6
        CALL             R14, 129026   # 0x11aa
        LD_LOCAL         R0, 68   # 0x11ae
        LD_LOCAL         R1, 32   # 0x11b2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x11b6
        LD_LOCAL         R2, 52   # 0x11ba
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x11be
        LD_LOCAL         R0, 76   # 0x11c2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x11c6
        LD_LOCAL         R2, 72   # 0x11ca
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x11ce
        LD_LOCAL         R2, 36   # 0x11d2
        CALL             R14, 129004   # 0x11d6
        LD_LOCAL         R15, 28   # 0x11da
        SETP_LT_NPI      P0, R0, R15, 96   # 0x11de
        BRA_PRED         0, L1214   # 0x11e2
        LD_LOCAL         R11, 36   # 0x11e6
        LD_LOCAL         R10, 32   # 0x11ea
        ADDI48           R0, R11, 27324   # 0x11ee
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x11f4
        C_ADDI           R1, 1   # 0x11f8
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x11fa
        MOVI             R0, 1   # 0x11fe
        LD_LOCAL         R6, 56   # 0x1202
        LD_LOCAL         R12, 52   # 0x1206
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x120a
        BRA_PRED         4, L1272   # 0x120e
        C_BRA            L1312   # 0x1212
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
        BRA_PRED         0, L1312   # 0x126e
L1272:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x1272
        MOVI             R1, 96   # 0x1276
        BRA_PRED         0, L1acc   # 0x127a
        BRA              L1ae0   # 0x127e
L1282:  ADDI48           R1, R11, 27324   # 0x1282
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1288
        C_ADDI           R3, 1   # 0x128c
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x128e
        LD_LOCAL         R5, 84   # 0x1292
L1296:  ADDI             R1, R0, 1   # 0x1296
        MOVI             R3, 4094   # 0x129a
        ST_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x129e
        SETP_LT_NP       P0, R0, R3, R0   # 0x12a2
        BRA_PRED         0, L12d2   # 0x12a6
        LD_GLOBAL_IDX    R0, R10, R2, 0, 16   # 0x12aa
        LD_GLOBAL_IDX    R2, R10, R15, 0, 0   # 0x12ae
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x12b2
        SHRI             R4, R2, 16   # 0x12b6
        SHLI             R3, R3, 16   # 0x12ba
        C_OR             R3, R4   # 0x12be
        MOVI             R4, 65535   # 0x12c0
        C_AND            R2, R4   # 0x12c4
        C_ADD            R1, R2   # 0x12c6
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x12c8
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x12cc
        C_BRA            L12e2   # 0x12d0
L12d2:  ADDI48           R0, R11, 27324   # 0x12d2
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x12d8
        C_ADDI           R2, 1   # 0x12dc
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x12de
L12e2:  ADDI             R0, R1, 1   # 0x12e2
        ST_GLOBAL_IDX    R0, R10, R5, 0, 0   # 0x12e6
        LD_GLOBAL_IDX    R1, R10, R14, 0, 0   # 0x12ea
L12ee:  ST_GLOBAL_IDX    R1, R10, R12, 0, 0   # 0x12ee
        ST_LOCAL         R6, 76   # 0x12f2
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x12f6
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x12fa
        C_MOV            R1, R10   # 0x12fe
        C_MOV            R2, R11   # 0x1300
        CALL             R14, 128854   # 0x1302
        LD_LOCAL         R11, 36   # 0x1306
        LD_LOCAL         R10, 32   # 0x130a
        LD_LOCAL         R15, 28   # 0x130e
L1312:  SHLI             R0, R15, 4   # 0x1312
        MOVI             R2, 2   # 0x1316
        ADD              R1, R11, R0, R0   # 0x131a
        ADDI48           R1, R1, 17648   # 0x131e
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1324
        ADDI             R1, R1, -4   # 0x1328
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x132c
        BRA_PRED         0, L137c   # 0x1330
        LD_LOCAL         R1, 60   # 0x1334
        ADD              R13, R1, R0, R0   # 0x1338
L133c:  ADDI             R15, R15, -1   # 0x133c
        ST_LOCAL         R15, 28   # 0x1340
        C_MOV            R1, R10   # 0x1344
        C_MOV            R2, R11   # 0x1346
        C_MOV            R3, R10   # 0x1348
        C_MOV            R4, R13   # 0x134a
        CALL             R14, 129933   # 0x134c
        LD_LOCAL         R15, 28   # 0x1350
        LD_LOCAL         R11, 36   # 0x1354
        LD_LOCAL         R10, 32   # 0x1358
        ADDI             R13, R13, -16   # 0x135c
        SHLI             R0, R15, 4   # 0x1360
        C_ADD            R0, R11   # 0x1364
        ADDI48           R0, R0, 17648   # 0x1366
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x136c
        ADDI             R0, R0, -4   # 0x1370
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x1374
        BRA_PRED         0, L133c   # 0x1378
L137c:  LD_LOCAL         R0, 52   # 0x137c
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1380
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x1384
        BRA_PRED         0, L139a   # 0x1388
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x138c
        BRA_PRED         4, L13a0   # 0x1390
        MOVI             R5, 2   # 0x1394
        C_BRA            L13fa   # 0x1398
L139a:  MOVI             R5, 1   # 0x139a
        C_BRA            L13fa   # 0x139e
L13a0:  ADDI             R0, R2, -22   # 0x13a0
        MOVI             R1, 15   # 0x13a4
        MOVI             R5, 0   # 0x13a8
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x13ac
        BRA_PRED         0, L13fa   # 0x13b0
        MOVI             R0, 24   # 0x13b4
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x13b8
        BRA_PRED         0, L13c6   # 0x13bc
        ADDI             R5, R2, -19   # 0x13c0
        C_BRA            L13fa   # 0x13c4
L13c6:  SETP_LT_U_NPI    P0, R0, R2, 27   # 0x13c6
        MOVI             R5, 6   # 0x13ca
        BRA_PRED         0, L13fa   # 0x13ce
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x13d2
        MOVI             R1, 9   # 0x13d6
        SETP_LT_U_NPI    P1, R0, R2, 33   # 0x13da
        SETP_LT_U_NPI    P2, R0, R2, 35   # 0x13de
        MOVI             R0, 10   # 0x13e2
        SEL              R5, 2, R1, R0, R0   # 0x13e6
        MOVI             R0, 8   # 0x13ea
        MOV_P            R5, 1, R0, R0, R0   # 0x13ee
        MOVI             R0, 7   # 0x13f2
        MOV_P            R5, 0, R0, R0, R0   # 0x13f6
L13fa:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x13fa
        BRA_PRED         0, L14f2   # 0x13fe
        ST_LOCAL         R2, 64   # 0x1402
        SHLI             R0, R15, 4   # 0x1406
        LD_LOCAL         R1, 60   # 0x140a
        ST_LOCAL         R5, 48   # 0x140e
        ADD              R13, R1, R0, R0   # 0x1412
L1416:  SHLI             R0, R15, 4   # 0x1416
        C_ADD            R0, R11   # 0x141a
        ADDI48           R1, R0, 17648   # 0x141c
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1422
        SETP_EQ_NPI      P0, R0, R1, 20   # 0x1426
        BRA_PRED         0, L143c   # 0x142a
        SETP_EQ_NPI      P0, R0, R1, 21   # 0x142e
        BRA_PRED         4, L1442   # 0x1432
        MOVI             R2, 2   # 0x1436
        C_BRA            L149c   # 0x143a
L143c:  MOVI             R2, 1   # 0x143c
        C_BRA            L149c   # 0x1440
L1442:  ADDI             R2, R1, -22   # 0x1442
        MOVI             R3, 15   # 0x1446
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x144a
        MOVI             R2, 0   # 0x144e
        BRA_PRED         0, L149c   # 0x1452
        MOVI             R2, 24   # 0x1456
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x145a
        BRA_PRED         0, L1468   # 0x145e
        ADDI             R2, R1, -19   # 0x1462
        C_BRA            L149c   # 0x1466
L1468:  SETP_LT_U_NPI    P0, R0, R1, 27   # 0x1468
        MOVI             R2, 6   # 0x146c
        BRA_PRED         0, L149c   # 0x1470
        SETP_LT_U_NPI    P0, R0, R1, 31   # 0x1474
        SETP_LT_U_NPI    P1, R0, R1, 33   # 0x1478
        MOVI             R2, 9   # 0x147c
        SETP_LT_U_NPI    P2, R0, R1, 35   # 0x1480
        MOVI             R1, 10   # 0x1484
        SEL              R2, 2, R2, R1, R0   # 0x1488
        MOVI             R1, 8   # 0x148c
        MOV_P            R2, 1, R1, R0, R0   # 0x1490
        MOVI             R1, 7   # 0x1494
        MOV_P            R2, 0, R1, R0, R0   # 0x1498
L149c:  SETP_LT_U_NP     P0, R0, R2, R5   # 0x149c
        BRA_PRED         0, L14ce   # 0x14a0
        ADDI             R15, R15, -1   # 0x14a4
        ST_LOCAL         R15, 28   # 0x14a8
        C_MOV            R1, R10   # 0x14ac
        C_MOV            R2, R11   # 0x14ae
        C_MOV            R3, R10   # 0x14b0
        C_MOV            R4, R13   # 0x14b2
        CALL             R14, 129753   # 0x14b4
        LD_LOCAL         R5, 48   # 0x14b8
        LD_LOCAL         R15, 28   # 0x14bc
        LD_LOCAL         R11, 36   # 0x14c0
        LD_LOCAL         R10, 32   # 0x14c4
        ADDI             R13, R13, -16   # 0x14c8
        C_BRA            L1416   # 0x14cc
L14ce:  SETP_LT_NPI      P0, R0, R15, 96   # 0x14ce
        BRA_PRED         0, L1586   # 0x14d2
        ADDI48           R0, R11, 27324   # 0x14d6
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x14dc
        C_ADDI           R1, 1   # 0x14e0
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x14e2
        MOVI             R0, 1   # 0x14e6
        LD_LOCAL         R6, 56   # 0x14ea
        BRA              L1ab4   # 0x14ee
L14f2:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x14f2
        BRA_PRED         0, L1502   # 0x14f6
        SETP_NE_NPI      P0, R0, R2, 11   # 0x14fa
        BRA_PRED         0, L19fc   # 0x14fe
L1502:  ST_LOCAL         R2, 64   # 0x1502
        SHLI             R0, R15, 4   # 0x1506
        LD_LOCAL         R1, 60   # 0x150a
        ADD              R13, R1, R0, R0   # 0x150e
L1512:  SHLI             R0, R15, 4   # 0x1512
        ADD              R1, R11, R0, R0   # 0x1516
        ADDI48           R0, R1, 17648   # 0x151a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1520
        ANDI             R2, R0, -2   # 0x1524
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x1528
        MOVI             R2, 1   # 0x152c
        BRA_PRED         0, L1558   # 0x1530
        ADDI             R2, R0, -22   # 0x1534
        MOVI             R3, 15   # 0x1538
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x153c
        MOVI             R2, 0   # 0x1540
        BRA_PRED         0, L1558   # 0x1544
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1548
        MOVI             R3, 1   # 0x154c
        ADDI             R2, R0, -19   # 0x1550
        SEL              R2, 0, R2, R3, R0   # 0x1554
L1558:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x1558
        BRA_PRED         0, L1606   # 0x155c
        ADDI             R15, R15, -1   # 0x1560
        ST_LOCAL         R15, 28   # 0x1564
        C_MOV            R1, R10   # 0x1568
        C_MOV            R2, R11   # 0x156a
        C_MOV            R3, R10   # 0x156c
        C_MOV            R4, R13   # 0x156e
        CALL             R14, 129659   # 0x1570
        LD_LOCAL         R15, 28   # 0x1574
        LD_LOCAL         R11, 36   # 0x1578
        LD_LOCAL         R10, 32   # 0x157c
        ADDI             R13, R13, -16   # 0x1580
        C_BRA            L1512   # 0x1584
L1586:  LD_LOCAL         R2, 64   # 0x1586
        ADDI48           R1, R0, 17664   # 0x158a
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1590
        ADDI48           R0, R0, 17668   # 0x1594
        MOVI             R1, 0   # 0x159a
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x159e
        ANDI             R1, R2, -2   # 0x15a2
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15a6
        LD_LOCAL         R7, 52   # 0x15aa
        LD_LOCAL         R14, 68   # 0x15ae
        BRA_PRED         0, L1768   # 0x15b2
        LD_LOCAL         R6, 84   # 0x15b6
        MOVI             R1, 4095   # 0x15ba
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x15be
        SETP_LT_NP       P0, R0, R1, R3   # 0x15c2
        LD_LOCAL         R9, 88   # 0x15c6
        LD_LOCAL         R12, 92   # 0x15ca
        BRA_PRED         0, L1662   # 0x15ce
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x15d2
        LD_GLOBAL_IDX    R1, R10, R9, 0, 0   # 0x15d6
        LD_GLOBAL_IDX    R2, R10, R12, 0, 0   # 0x15da
        MOVI             R5, 9   # 0x15de
        SHRI             R4, R1, 16   # 0x15e2
        SHLI             R2, R2, 16   # 0x15e6
        C_OR             R2, R4   # 0x15ea
        MOVI             R4, 65535   # 0x15ec
        C_AND            R1, R4   # 0x15f0
        MOVI             R4, 8   # 0x15f2
        SEL              R4, 0, R4, R5, R0   # 0x15f6
        C_ADD            R1, R3   # 0x15fa
        SZ_GLOBAL_ST_8   R4, R2, R1, 0, 0   # 0x15fc
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x1600
        C_BRA            L1672   # 0x1604
L1606:  LD_LOCAL         R2, 64   # 0x1606
        SETP_NE_NPI      P0, R0, R2, 11   # 0x160a
        BRA_PRED         0, L1636   # 0x160e
        SETP_NE_NPI      P0, R0, R0, 2   # 0x1612
        BRA_PRED         0, L1636   # 0x1616
        ADDI             R15, R15, -1   # 0x161a
        ST_LOCAL         R15, 28   # 0x161e
        LD_LOCAL         R0, 68   # 0x1622
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1626
        LD_LOCAL         R1, 52   # 0x162a
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x162e
        BRA              L19c8   # 0x1632
L1636:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x1636
        LD_LOCAL         R7, 52   # 0x163a
        LD_LOCAL         R14, 68   # 0x163e
        BRA_PRED         0, L17a6   # 0x1642
        SETP_NE_NPI      P0, R0, R0, 1   # 0x1646
        LD_LOCAL         R6, 56   # 0x164a
        BRA_PRED         0, L1948   # 0x164e
        LD_PRED_LOCAL    1, 44   # 0x1652
        MOVI             R0, 0   # 0x1656
        BRA_PRED         4, L1ab4   # 0x165a
        BRA              L19fc   # 0x165e
L1662:  ADDI48           R1, R11, 27324   # 0x1662
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1668
        C_ADDI           R2, 1   # 0x166c
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x166e
L1672:  ADDI             R1, R3, 1   # 0x1672
        MOVI48           R2, 4294967293   # 0x1676
        MOVI             R4, 4094   # 0x167c
        C_SUB            R2, R3   # 0x1680
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1682
        C_MOV            R8, R6   # 0x1686
        SETP_LT_NP       P0, R0, R4, R3   # 0x1688
        BRA_PRED         0, L16b4   # 0x168c
        LD_GLOBAL_IDX    R3, R10, R9, 0, 0   # 0x1690
        LD_GLOBAL_IDX    R4, R10, R12, 0, 0   # 0x1694
        SHRI             R5, R3, 16   # 0x1698
        SHLI             R4, R4, 16   # 0x169c
        C_OR             R4, R5   # 0x16a0
        MOVI             R5, 65535   # 0x16a2
        C_AND            R3, R5   # 0x16a6
        C_ADD            R3, R1   # 0x16a8
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x16aa
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x16ae
        C_BRA            L16c6   # 0x16b2
L16b4:  ADDI48           R3, R11, 27324   # 0x16b4
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x16ba
        C_ADDI           R4, 1   # 0x16be
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x16c0
        C_MOV            R4, R1   # 0x16c4
L16c6:  ADDI             R3, R4, 1   # 0x16c6
        MOVI             R5, 4094   # 0x16ca
        ST_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x16ce
        SETP_LT_NP       P0, R0, R5, R4   # 0x16d2
        BRA_PRED         0, L1700   # 0x16d6
        LD_GLOBAL_IDX    R4, R10, R9, 0, 0   # 0x16da
        LD_GLOBAL_IDX    R5, R10, R12, 0, 0   # 0x16de
        C_SHRI           R2, 8   # 0x16e2
        SHRI             R6, R4, 16   # 0x16e4
        SHLI             R5, R5, 16   # 0x16e8
        C_OR             R5, R6   # 0x16ec
        MOVI             R6, 65535   # 0x16ee
        C_AND            R4, R6   # 0x16f2
        C_ADD            R3, R4   # 0x16f4
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x16f6
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x16fa
        C_BRA            L1710   # 0x16fe
L1700:  ADDI48           R2, R11, 27324   # 0x1700
        LD_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x1706
        C_ADDI           R4, 1   # 0x170a
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x170c
L1710:  ADDI             R2, R3, 1   # 0x1710
        ST_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x1714
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1718
        MOVI             R0, 4094   # 0x171c
        SETP_LT_NP       P0, R0, R0, R3   # 0x1720
        BRA_PRED         4, L173a   # 0x1724
        ADDI48           R0, R11, 27324   # 0x1728
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x172e
        C_ADDI           R1, 1   # 0x1732
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1734
        C_BRA            L1760   # 0x1738
L173a:  LD_GLOBAL_IDX    R0, R10, R9, 0, 0   # 0x173a
        LD_GLOBAL_IDX    R1, R10, R12, 0, 0   # 0x173e
        SHRI             R3, R0, 16   # 0x1742
        SHLI             R1, R1, 16   # 0x1746
        C_OR             R1, R3   # 0x174a
        MOVI             R3, 65535   # 0x174c
        C_AND            R0, R3   # 0x1750
        C_ADD            R0, R2   # 0x1752
        MOVI             R2, 5   # 0x1754
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x1758
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x175c
L1760:  ADDI             R0, R2, 1   # 0x1760
        ST_GLOBAL_IDX    R0, R10, R8, 0, 0   # 0x1764
L1768:  C_ADDI           R15, 1   # 0x1768
        ST_LOCAL         R15, 28   # 0x176a
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x176e
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1772
        LD_LOCAL         R0, 76   # 0x1776
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x177a
        LD_LOCAL         R1, 72   # 0x177e
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1782
        C_MOV            R1, R10   # 0x1786
        C_MOV            R2, R11   # 0x1788
        CALL             R14, 128274   # 0x178a
        LD_LOCAL         R15, 28   # 0x178e
        LD_LOCAL         R11, 36   # 0x1792
        LD_LOCAL         R10, 32   # 0x1796
        LD_LOCAL         R6, 56   # 0x179a
        MOVI             R0, 6   # 0x179e
        BRA              L1ab4   # 0x17a2
L17a6:  LD_LOCAL         R0, 64   # 0x17a6
        SETP_NE_NPI      P0, R0, R0, 14   # 0x17aa
        ADDI48           R0, R1, 17660   # 0x17ae
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x17b4
        C_ADDI           R2, 1   # 0x17b8
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x17ba
        BRA_PRED         0, L17fa   # 0x17be
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x17c2
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x17c6
        LD_LOCAL         R0, 76   # 0x17ca
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x17ce
        LD_LOCAL         R1, 72   # 0x17d2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x17d6
        C_MOV            R1, R10   # 0x17da
        C_MOV            R2, R11   # 0x17dc
        ST_LOCAL         R15, 28   # 0x17de
        CALL             R14, 128230   # 0x17e2
        LD_LOCAL         R15, 28   # 0x17e6
        LD_LOCAL         R11, 36   # 0x17ea
        LD_LOCAL         R10, 32   # 0x17ee
        MOVI             R0, 6   # 0x17f2
        BRA              L19f0   # 0x17f6
L17fa:  ADDI48           R1, R1, 17656   # 0x17fa
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x1800
        SETP_LT_NPI      P0, R0, R3, 0   # 0x1804
        LD_LOCAL         R6, 56   # 0x1808
        LD_LOCAL         R9, 88   # 0x180c
        LD_LOCAL         R12, 92   # 0x1810
        BRA_PRED         0, L193c   # 0x1814
        LD_LOCAL         R8, 84   # 0x1818
        MOVI             R3, 4095   # 0x181c
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x1820
        SETP_LT_NP       P0, R0, R3, R2   # 0x1824
        BRA_PRED         0, L1854   # 0x1828
        LD_GLOBAL_IDX    R3, R10, R9, 0, 0   # 0x182c
        LD_GLOBAL_IDX    R4, R10, R12, 0, 0   # 0x1830
        SHRI             R5, R3, 16   # 0x1834
        SHLI             R4, R4, 16   # 0x1838
        C_OR             R4, R5   # 0x183c
        MOVI             R5, 65535   # 0x183e
        C_AND            R3, R5   # 0x1842
        C_ADD            R2, R3   # 0x1844
        MOVI             R3, 10   # 0x1846
        SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x184a
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x184e
        C_BRA            L1864   # 0x1852
L1854:  ADDI48           R3, R11, 27324   # 0x1854
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x185a
        C_ADDI           R4, 1   # 0x185e
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x1860
L1864:  C_ADDI           R2, 1   # 0x1864
        MOVI             R5, 511   # 0x1866
        ST_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x186a
        ADDI48           R4, R11, 23172   # 0x186e
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1874
        SETP_LT_NP       P0, R0, R5, R3   # 0x1878
        BRA_PRED         0, L189a   # 0x187c
        ADDI             R5, R3, 1   # 0x1880
        ST_GLOBAL_IDX    R5, R10, R4, 0, 0   # 0x1884
        C_SHLI           R3, 2   # 0x1888
        C_ADD            R3, R11   # 0x188a
        ADDI48           R3, R3, 21124   # 0x188c
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1892
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x1896
L189a:  MOVI             R3, 4095   # 0x189a
        SETP_LT_NP       P0, R0, R3, R2   # 0x189e
        BRA_PRED         0, L18d2   # 0x18a2
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x18a6
        LD_GLOBAL_IDX    R3, R10, R9, 0, 0   # 0x18aa
        LD_GLOBAL_IDX    R4, R10, R12, 0, 0   # 0x18ae
        SHRI             R5, R3, 16   # 0x18b2
        SHLI             R4, R4, 16   # 0x18b6
        C_OR             R4, R5   # 0x18ba
        MOVI             R5, 65535   # 0x18bc
        C_AND            R3, R5   # 0x18c0
        C_ADD            R2, R3   # 0x18c2
        SZ_GLOBAL_ST_8   R1, R4, R2, 0, 0   # 0x18c4
        LD_LOCAL         R8, 84   # 0x18c8
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x18cc
        C_BRA            L18e6   # 0x18d0
L18d2:  ADDI48           R1, R11, 27324   # 0x18d2
        LD_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x18d8
        C_ADDI           R3, 1   # 0x18dc
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x18de
        LD_LOCAL         R8, 84   # 0x18e2
L18e6:  ADDI             R1, R2, 1   # 0x18e6
        MOVI             R3, 4094   # 0x18ea
        ST_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x18ee
        SETP_LT_NP       P0, R0, R3, R2   # 0x18f2
        BRA_PRED         0, L1922   # 0x18f6
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x18fa
        LD_GLOBAL_IDX    R3, R10, R9, 0, 0   # 0x18fe
        LD_GLOBAL_IDX    R4, R10, R12, 0, 0   # 0x1902
        SHRI             R5, R3, 16   # 0x1906
        SHLI             R4, R4, 16   # 0x190a
        C_OR             R4, R5   # 0x190e
        MOVI             R5, 65535   # 0x1910
        C_AND            R3, R5   # 0x1914
        C_ADD            R1, R3   # 0x1916
        SZ_GLOBAL_ST_8   R2, R4, R1, 0, 0   # 0x1918
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x191c
        C_BRA            L1932   # 0x1920
L1922:  ADDI48           R2, R11, 27324   # 0x1922
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x1928
        C_ADDI           R3, 1   # 0x192c
        ST_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x192e
L1932:  C_ADDI           R1, 1   # 0x1932
        ST_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x1934
        LD_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x1938
L193c:  LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x193c
        SETP_LE_NP       P0, R0, R2, R0   # 0x1940
        BRA_PRED         0, L1966   # 0x1944
L1948:  ADDI48           R0, R11, 27324   # 0x1948
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x194e
        C_ADDI           R1, 1   # 0x1952
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1954
        MOVI             R0, 1   # 0x1958
        LD_PRED_LOCAL    1, 40   # 0x195c
        BRA_PRED         4, L1ab4   # 0x1960
        C_BRA            L19fc   # 0x1964
L1966:  C_SUB            R0, R2   # 0x1966
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1968
        SETP_LT_NPI      P0, R0, R0, 96   # 0x196c
        BRA_PRED         0, L1986   # 0x1970
        ADDI48           R0, R11, 27324   # 0x1974
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x197a
        C_ADDI           R1, 1   # 0x197e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1980
        C_BRA            L19b8   # 0x1984
L1986:  ADDI             R1, R0, 1   # 0x1986
        MOVI             R2, 0   # 0x198a
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x198e
        MOVI             R1, 12   # 0x1992
        MADLO            R0, R0, R1, R11   # 0x1996
        ADDI48           R1, R0, 19200   # 0x199a
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x19a0
        ADDI48           R1, R0, 19204   # 0x19a4
        ADDI48           R0, R0, 19208   # 0x19aa
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x19b0
        ST_GLOBAL_IDX    R2, R10, R0, 0, 0   # 0x19b4
L19b8:  ADDI             R15, R15, -1   # 0x19b8
        ST_LOCAL         R15, 28   # 0x19bc
        LD_GLOBAL_IDX    R0, R10, R14, 0, 0   # 0x19c0
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x19c4
L19c8:  LD_LOCAL         R0, 76   # 0x19c8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x19cc
        LD_LOCAL         R1, 72   # 0x19d0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x19d4
        C_MOV            R1, R10   # 0x19d8
        C_MOV            R2, R11   # 0x19da
        CALL             R14, 127977   # 0x19dc
        LD_LOCAL         R15, 28   # 0x19e0
        LD_LOCAL         R11, 36   # 0x19e4
        LD_LOCAL         R10, 32   # 0x19e8
        MOVI             R0, 7   # 0x19ec
L19f0:  LD_PRED_LOCAL    1, 40   # 0x19f0
        LD_LOCAL         R6, 56   # 0x19f4
        BRA_PRED         4, L1ab4   # 0x19f8
L19fc:  LD_LOCAL         R0, 60   # 0x19fc
        ADDI             R3, R15, -1   # 0x1a00
        C_SHLI           R15, 4   # 0x1a04
        ADD              R13, R0, R15, R0   # 0x1a06
L1a0a:  SHLI             R0, R3, 4   # 0x1a0a
        C_ADD            R0, R11   # 0x1a0e
        ADDI48           R0, R0, 17664   # 0x1a10
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1a16
        ANDI             R1, R0, -2   # 0x1a1a
        SETP_EQ_NPI      P0, R0, R1, 20   # 0x1a1e
        MOVI             R1, 1   # 0x1a22
        BRA_PRED         0, L1a4e   # 0x1a26
        ADDI             R1, R0, -22   # 0x1a2a
        MOVI             R2, 15   # 0x1a2e
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1a32
        MOVI             R1, 0   # 0x1a36
        BRA_PRED         0, L1a4e   # 0x1a3a
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1a3e
        MOVI             R1, 1   # 0x1a42
        ADDI             R0, R0, -19   # 0x1a46
        SEL              R1, 0, R0, R1, R0   # 0x1a4a
L1a4e:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1a4e
        BRA_PRED         0, L1a7c   # 0x1a52
        C_MOV            R1, R10   # 0x1a56
        C_MOV            R2, R11   # 0x1a58
        ST_LOCAL         R3, 28   # 0x1a5a
        C_MOV            R3, R10   # 0x1a5e
        C_MOV            R4, R13   # 0x1a60
        CALL             R14, 129026   # 0x1a62
        LD_LOCAL         R3, 28   # 0x1a66
        LD_LOCAL         R11, 36   # 0x1a6a
        LD_LOCAL         R10, 32   # 0x1a6e
        ADDI             R13, R13, -16   # 0x1a72
        ADDI             R3, R3, -1   # 0x1a76
        C_BRA            L1a0a   # 0x1a7a
L1a7c:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1a7c
        LD_LOCAL         R6, 56   # 0x1a80
        BRA_PRED         0, L1a9c   # 0x1a84
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1a88
        MOVI             R15, 1   # 0x1a8c
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x1a90
        MOVI             R0, 1   # 0x1a94
        BRA_PRED         0, L1ab4   # 0x1a98
L1a9c:  ADDI48           R0, R11, 27324   # 0x1a9c
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1aa2
        ADDI             R15, R3, 1   # 0x1aa6
        C_ADDI           R1, 1   # 0x1aaa
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1aac
        MOVI             R0, 1   # 0x1ab0
L1ab4:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x1ab4
        BRA_PRED         0, L1312   # 0x1ab8
        SETP_EQ_NPI      P0, R0, R0, 6   # 0x1abc
        LD_LOCAL         R12, 52   # 0x1ac0
        MOVI             R1, 96   # 0x1ac4
        BRA_PRED         4, L1ae0   # 0x1ac8
L1acc:  BRA              L0eb0   # 0x1acc
L1ad0:  ADDI48           R0, R11, 27324   # 0x1ad0
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1ad6
        C_ADDI           R1, 1   # 0x1ada
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1adc
L1ae0:  LD_LOCAL         R14, 80   # 0x1ae0
        C_RET            224   # 0x1ae4
        ADDI48           R0, R2, 16384   # 0x1ae6
        ST_LOCAL         R14, 160   # 0x1aec
        ST_LOCAL         R3, 156   # 0x1af0
        MOVI             R3, 0   # 0x1af4
        ST_LOCAL         R2, 128   # 0x1af8
        ST_LOCAL         R1, 124   # 0x1afc
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b00
        ADDI48           R0, R2, 27284   # 0x1b04
        ADDI48           R3, R2, 16388   # 0x1b0a
        ST_LOCAL         R0, 144   # 0x1b10
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b14
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b18
        ADDI48           R0, R2, 27292   # 0x1b1c
        ADDI48           R3, R2, 16392   # 0x1b22
        ST_LOCAL         R0, 148   # 0x1b28
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b2c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b30
        ADDI48           R3, R2, 27288   # 0x1b34
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b3a
        ST_LOCAL         R3, 152   # 0x1b3e
        C_ADDI           R0, 1   # 0x1b42
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b44
        ADDI48           R0, R2, 27336   # 0x1b48
        ADDI48           R3, R2, 27328   # 0x1b4e
        ST_LOCAL         R0, 136   # 0x1b54
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b58
        ST_LOCAL         R3, 132   # 0x1b5c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b60
        ADDI48           R0, R2, 27340   # 0x1b64
        ADDI48           R3, R2, 27332   # 0x1b6a
        ST_LOCAL         R0, 140   # 0x1b70
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b74
        ST_LOCAL         R3, 120   # 0x1b78
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b7c
        CALL             R14, 127767   # 0x1b80
        LD_LOCAL         R12, 132   # 0x1b84
        LD_LOCAL         R11, 124   # 0x1b88
        LD_LOCAL         R10, 128   # 0x1b8c
        ADDI48           R0, R10, 27324   # 0x1b90
        ST_LOCAL         R0, 116   # 0x1b96
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1b9a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1b9e
        BRA_PRED         0, L2dfa   # 0x1ba2
        MOVI             R14, 20   # 0x1ba6
        MOVI             R15, 65535   # 0x1baa
        MOVI             R8, 4094   # 0x1bae
        MOVI48           R9, 4294967295   # 0x1bb2
        MOVI             R7, 1   # 0x1bb8
L1bbc:  LD_GLOBAL_IDX    R4, R11, R12, 0, 0   # 0x1bbc
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1bc0
        BRA_PRED         0, L1c08   # 0x1bc4
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1bc8
        ADDI48           R6, R10, 27360   # 0x1bcc
        ADDI48           R5, R10, 27352   # 0x1bd2
        ADDI48           R0, R10, 27356   # 0x1bd8
        ST_LOCAL         R0, 96   # 0x1bde
        ST_LOCAL         R6, 104   # 0x1be2
        ST_LOCAL         R5, 100   # 0x1be6
        BRA_PRED         0, L1c28   # 0x1bea
        MADLO            R0, R7, R14, R10   # 0x1bee
        ADDI48           R0, R0, 16364   # 0x1bf2
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1bf8
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1bfc
        BRA_PRED         4, L1c10   # 0x1c00
        BRA              L278a   # 0x1c04
L1c08:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c08
        BRA_PRED         0, L1c74   # 0x1c0c
L1c10:  LD_LOCAL         R1, 116   # 0x1c10
        MOVI             R0, 1   # 0x1c14
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1c18
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1c1c
        BRA_PRED         4, L2de2   # 0x1c20
        BRA              L2dea   # 0x1c24
L1c28:  MOVI             R0, 3   # 0x1c28
        ST_LOCAL         R7, 112   # 0x1c2c
        SETP_LT_NP       P0, R0, R0, R4   # 0x1c30
        LD_LOCAL         R1, 136   # 0x1c34
        LD_LOCAL         R7, 120   # 0x1c38
        BRA_PRED         4, L1d08   # 0x1c3c
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1c40
        BRA_PRED         0, L1c58   # 0x1c44
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1c48
        BRA_PRED         0, L1e58   # 0x1c4c
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1c50
        BRA_PRED         0, L1f50   # 0x1c54
L1c58:  LD_LOCAL         R0, 112   # 0x1c58
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1c5c
        BRA_PRED         0, L1ebc   # 0x1c60
        LD_LOCAL         R1, 116   # 0x1c64
        MOVI             R0, 1   # 0x1c68
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1c6c
        BRA              L2dd6   # 0x1c70
L1c74:  MADLO            R0, R7, R14, R10   # 0x1c74
        MOVI             R2, 1   # 0x1c78
        C_ADDI           R7, 1   # 0x1c7c
        ADDI48           R1, R0, 16384   # 0x1c7e
        ST_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x1c84
        ADDI48           R2, R0, 16388   # 0x1c88
        ADDI48           R0, R0, 16392   # 0x1c8e
        LD_LOCAL         R1, 144   # 0x1c94
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1c98
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x1c9c
        LD_LOCAL         R1, 148   # 0x1ca0
        LD_GLOBAL_IDX    R1, R11, R1, 0, 0   # 0x1ca4
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x1ca8
        ST_LOCAL         R7, 112   # 0x1cac
        LD_LOCAL         R1, 152   # 0x1cb0
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1cb4
        C_ADDI           R0, 1   # 0x1cb8
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1cba
        LD_LOCAL         R0, 136   # 0x1cbe
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1cc2
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1cc6
        LD_LOCAL         R0, 140   # 0x1cca
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1cce
        LD_LOCAL         R1, 120   # 0x1cd2
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1cd6
        C_MOV            R1, R11   # 0x1cda
        C_MOV            R2, R10   # 0x1cdc
        CALL             R14, 127592   # 0x1cde
        LD_LOCAL         R7, 112   # 0x1ce2
        LD_LOCAL         R12, 132   # 0x1ce6
        LD_LOCAL         R11, 124   # 0x1cea
        LD_LOCAL         R10, 128   # 0x1cee
        MOVI48           R9, 4294967295   # 0x1cf2
        MOVI             R8, 4094   # 0x1cf8
        MOVI             R15, 65535   # 0x1cfc
        MOVI             R14, 20   # 0x1d00
        BRA              L2232   # 0x1d04
L1d08:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d08
        BRA_PRED         0, L1f24   # 0x1d0c
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d10
        BRA_PRED         4, L1f50   # 0x1d14
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d18
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d1c
        LD_LOCAL         R0, 140   # 0x1d20
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d24
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1d28
        C_MOV            R1, R11   # 0x1d2c
        C_MOV            R2, R10   # 0x1d2e
        CALL             R14, 127551   # 0x1d30
        LD_LOCAL         R12, 132   # 0x1d34
        LD_LOCAL         R11, 124   # 0x1d38
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d3c
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1d40
        BRA_PRED         4, L2242   # 0x1d44
        LD_LOCAL         R1, 120   # 0x1d48
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d4c
        ST_LOCAL         R0, 108   # 0x1d50
        LD_LOCAL         R0, 136   # 0x1d54
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d58
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d5c
        LD_LOCAL         R0, 140   # 0x1d60
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d64
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1d68
        C_MOV            R1, R11   # 0x1d6c
        LD_LOCAL         R2, 128   # 0x1d6e
        CALL             R14, 127518   # 0x1d72
        LD_LOCAL         R12, 132   # 0x1d76
        LD_LOCAL         R11, 124   # 0x1d7a
        LD_GLOBAL_IDX    R13, R11, R12, 0, 0   # 0x1d7e
        SETP_NE_NPI      P0, R0, R13, 16   # 0x1d82
        BRA_PRED         0, L1dcc   # 0x1d86
        LD_LOCAL         R0, 136   # 0x1d8a
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d8e
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1d92
        LD_LOCAL         R0, 140   # 0x1d96
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1d9a
        LD_LOCAL         R1, 120   # 0x1d9e
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1da2
        C_MOV            R1, R11   # 0x1da6
        LD_LOCAL         R2, 128   # 0x1da8
        ST_LOCAL         R13, 164   # 0x1dac
        CALL             R14, 127487   # 0x1db0
        LD_LOCAL         R1, 124   # 0x1db4
        LD_LOCAL         R2, 128   # 0x1db8
        CALL             R14, 129096   # 0x1dbc
        LD_LOCAL         R13, 164   # 0x1dc0
        LD_LOCAL         R12, 132   # 0x1dc4
        LD_LOCAL         R11, 124   # 0x1dc8
L1dcc:  LD_LOCAL         R0, 148   # 0x1dcc
        MOVI             R14, 20   # 0x1dd0
        LD_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x1dd4
        MOVI             R15, 65535   # 0x1dd8
        MOVI             R8, 4094   # 0x1ddc
        MOVI48           R9, 4294967295   # 0x1de0
        ADDI             R2, R1, 1   # 0x1de6
        ST_LOCAL         R2, 164   # 0x1dea
        ST_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x1dee
        MOVI             R0, 24   # 0x1df2
        LD_LOCAL         R2, 108   # 0x1df6
        LD_LOCAL         R10, 128   # 0x1dfa
        MADLO            R0, R2, R0, R10   # 0x1dfe
        LD_GLOBAL_IDX    R3, R11, R0, 0, 12   # 0x1e02
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e06
        LD_LOCAL         R7, 120   # 0x1e0a
        LD_LOCAL         R6, 104   # 0x1e0e
        BRA_PRED         0, L1e46   # 0x1e12
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e16
        BRA_PRED         0, L1e32   # 0x1e1a
        LD_GLOBAL_IDX    R4, R11, R0, 0, 20   # 0x1e1e
        LD_LOCAL         R5, 152   # 0x1e22
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x1e26
        SETP_NE_NP       P0, R0, R4, R5   # 0x1e2a
        BRA_PRED         4, L1e46   # 0x1e2e
L1e32:  LD_LOCAL         R4, 144   # 0x1e32
        MOVI             R5, 256   # 0x1e36
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x1e3a
        SETP_LT_NP       P0, R0, R4, R5   # 0x1e3e
        BRA_PRED         0, L23ec   # 0x1e42
L1e46:  LD_LOCAL         R4, 116   # 0x1e46
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x1e4a
        C_ADDI           R3, 1   # 0x1e4e
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x1e50
        BRA              L244c   # 0x1e54
L1e58:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1e58
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1e5c
        LD_LOCAL         R0, 140   # 0x1e60
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1e64
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1e68
        C_MOV            R1, R11   # 0x1e6c
        C_MOV            R2, R10   # 0x1e6e
        CALL             R14, 127391   # 0x1e70
        LD_LOCAL         R1, 124   # 0x1e74
        LD_LOCAL         R2, 128   # 0x1e78
        CALL             R14, 129000   # 0x1e7c
        LD_LOCAL         R6, 104   # 0x1e80
        LD_LOCAL         R11, 124   # 0x1e84
        MOVI             R0, 4095   # 0x1e88
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x1e8c
        SETP_LT_NP       P0, R0, R0, R1   # 0x1e90
        BRA_PRED         0, L2048   # 0x1e94
        LD_LOCAL         R5, 100   # 0x1e98
        MOVI             R15, 65535   # 0x1e9c
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x1ea0
        LD_LOCAL         R2, 96   # 0x1ea4
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x1ea8
        SHRI             R3, R0, 16   # 0x1eac
        C_AND            R0, R15   # 0x1eb0
        C_ADD            R0, R1   # 0x1eb2
        MOVI             R1, 11   # 0x1eb4
        BRA              L201c   # 0x1eb8
L1ebc:  ST_LOCAL         R4, 164   # 0x1ebc
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x1ec0
        ST_LOCAL         R0, 108   # 0x1ec4
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1ec8
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x1ecc
        LD_LOCAL         R0, 140   # 0x1ed0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1ed4
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1ed8
        C_MOV            R1, R11   # 0x1edc
        C_MOV            R2, R10   # 0x1ede
        CALL             R14, 127335   # 0x1ee0
        LD_LOCAL         R3, 132   # 0x1ee4
        LD_LOCAL         R1, 124   # 0x1ee8
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1eec
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1ef0
        BRA_PRED         4, L207c   # 0x1ef4
        LD_LOCAL         R0, 136   # 0x1ef8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1efc
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f00
        LD_LOCAL         R0, 140   # 0x1f04
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f08
        LD_LOCAL         R2, 120   # 0x1f0c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f10
        LD_LOCAL         R2, 128   # 0x1f14
        CALL             R14, 127307   # 0x1f18
        LD_LOCAL         R1, 124   # 0x1f1c
        BRA              L208a   # 0x1f20
L1f24:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x1f24
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1f28
        BRA_PRED         0, L1f50   # 0x1f2c
        LD_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x1f30
        MOVI             R1, 24   # 0x1f34
        MADLO            R0, R0, R1, R10   # 0x1f38
        LD_GLOBAL_IDX    R1, R11, R0, 0, 12   # 0x1f3c
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1f40
        BRA_PRED         0, L227e   # 0x1f44
        LD_GLOBAL_IDX    R0, R11, R0, 0, 16   # 0x1f48
        BRA              L228e   # 0x1f4c
L1f50:  ANDI             R0, R4, -2   # 0x1f50
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1f54
        BRA_PRED         0, L1fd4   # 0x1f58
        LD_LOCAL         R1, 112   # 0x1f5c
L1f60:  C_MOV            R3, R1   # 0x1f60
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1f62
        BRA_PRED         0, L226e   # 0x1f66
        ADDI             R1, R3, -1   # 0x1f6a
        MADLO            R0, R1, R14, R10   # 0x1f6e
        ADDI48           R2, R0, 16384   # 0x1f72
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x1f78
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1f7c
        BRA_PRED         4, L1f60   # 0x1f80
        SETP_NE_NPI      P0, R0, R4, 9   # 0x1f84
        ST_LOCAL         R3, 108   # 0x1f88
        BRA_PRED         0, L23b2   # 0x1f8c
        ADDI48           R0, R0, 16392   # 0x1f90
        MOVI             R1, 4095   # 0x1f96
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x1f9a
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x1f9e
        SETP_LT_NP       P0, R0, R1, R2   # 0x1fa2
        LD_LOCAL         R14, 96   # 0x1fa6
        BRA_PRED         0, L2524   # 0x1faa
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x1fae
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x1fb2
        SHRI             R4, R1, 16   # 0x1fb6
        SHLI             R3, R3, 16   # 0x1fba
        C_AND            R1, R15   # 0x1fbe
        C_OR             R3, R4   # 0x1fc0
        C_ADD            R1, R2   # 0x1fc2
        MOVI             R2, 7   # 0x1fc4
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x1fc8
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x1fcc
        BRA              L2530   # 0x1fd0
L1fd4:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x1fd4
        BRA_PRED         0, L2710   # 0x1fd8
        C_MOV            R1, R11   # 0x1fdc
        C_MOV            R2, R10   # 0x1fde
        CALL             R14, 128822   # 0x1fe0
        LD_LOCAL         R6, 104   # 0x1fe4
        LD_LOCAL         R11, 124   # 0x1fe8
        MOVI             R0, 4095   # 0x1fec
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x1ff0
        SETP_LT_NP       P0, R0, R0, R1   # 0x1ff4
        BRA_PRED         0, L2048   # 0x1ff8
        LD_LOCAL         R5, 100   # 0x1ffc
        MOVI             R15, 65535   # 0x2000
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x2004
        LD_LOCAL         R2, 96   # 0x2008
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x200c
        SHRI             R3, R0, 16   # 0x2010
        C_AND            R0, R15   # 0x2014
        C_ADD            R0, R1   # 0x2016
        MOVI             R1, 5   # 0x2018
L201c:  SHLI             R2, R2, 16   # 0x201c
        C_OR             R2, R3   # 0x2020
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x2022
        MOVI             R14, 20   # 0x2026
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x202a
        LD_LOCAL         R10, 128   # 0x202e
        LD_LOCAL         R12, 132   # 0x2032
        LD_LOCAL         R7, 120   # 0x2036
        MOVI             R8, 4094   # 0x203a
        MOVI48           R9, 4294967295   # 0x203e
        BRA              L2518   # 0x2044
L2048:  LD_LOCAL         R2, 116   # 0x2048
        MOVI             R14, 20   # 0x204c
        LD_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x2050
        MOVI             R15, 65535   # 0x2054
        MOVI             R8, 4094   # 0x2058
        MOVI48           R9, 4294967295   # 0x205c
        C_ADDI           R0, 1   # 0x2062
        ST_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x2064
        LD_LOCAL         R10, 128   # 0x2068
        LD_LOCAL         R12, 132   # 0x206c
        LD_LOCAL         R7, 120   # 0x2070
        LD_LOCAL         R5, 100   # 0x2074
        BRA              L2518   # 0x2078
L207c:  LD_LOCAL         R2, 116   # 0x207c
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2080
        C_ADDI           R0, 1   # 0x2084
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2086
L208a:  LD_LOCAL         R2, 128   # 0x208a
        CALL             R14, 128735   # 0x208e
        LD_LOCAL         R11, 124   # 0x2092
        LD_LOCAL         R12, 132   # 0x2096
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x209a
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x209e
        BRA_PRED         4, L20d6   # 0x20a2
        LD_LOCAL         R0, 136   # 0x20a6
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x20aa
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x20ae
        LD_LOCAL         R0, 140   # 0x20b2
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x20b6
        LD_LOCAL         R1, 120   # 0x20ba
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x20be
        C_MOV            R1, R11   # 0x20c2
        LD_LOCAL         R2, 128   # 0x20c4
        CALL             R14, 127091   # 0x20c8
        LD_LOCAL         R12, 132   # 0x20cc
        LD_LOCAL         R11, 124   # 0x20d0
        C_BRA            L20e4   # 0x20d4
L20d6:  LD_LOCAL         R1, 116   # 0x20d6
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x20da
        C_ADDI           R0, 1   # 0x20de
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x20e0
L20e4:  LD_LOCAL         R7, 112   # 0x20e4
        LD_LOCAL         R6, 104   # 0x20e8
        LD_LOCAL         R5, 100   # 0x20ec
        LD_LOCAL         R0, 164   # 0x20f0
        MOVI             R1, 2   # 0x20f4
        MOVI             R14, 20   # 0x20f8
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x20fc
        MOVI             R0, 4   # 0x2100
        MOVI             R15, 65535   # 0x2104
        MOVI             R8, 4094   # 0x2108
        MOVI48           R9, 4294967295   # 0x210c
        SEL              R1, 0, R1, R0, R0   # 0x2112
        LD_LOCAL         R10, 128   # 0x2116
        MADLO            R0, R7, R14, R10   # 0x211a
        ADDI48           R2, R0, 16384   # 0x211e
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2124
        MOVI             R1, 4095   # 0x2128
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x212c
        SETP_LT_NP       P0, R0, R1, R3   # 0x2130
        BRA_PRED         0, L2160   # 0x2134
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2138
        LD_LOCAL         R2, 96   # 0x213c
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2140
        SHRI             R4, R1, 16   # 0x2144
        C_AND            R1, R15   # 0x2148
        C_ADD            R1, R3   # 0x214a
        MOVI             R3, 6   # 0x214c
        SHLI             R2, R2, 16   # 0x2150
        C_OR             R2, R4   # 0x2154
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x2156
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x215a
        C_BRA            L216e   # 0x215e
L2160:  LD_LOCAL         R2, 116   # 0x2160
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2164
        C_ADDI           R1, 1   # 0x2168
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x216a
L216e:  ADDI             R1, R3, 1   # 0x216e
        MOVI48           R2, 4294967293   # 0x2172
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2178
        C_SUB            R2, R3   # 0x217c
        SETP_LT_NP       P0, R0, R8, R3   # 0x217e
        BRA_PRED         0, L21aa   # 0x2182
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2186
        LD_LOCAL         R4, 96   # 0x218a
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x218e
        SHRI             R5, R3, 16   # 0x2192
        C_AND            R3, R15   # 0x2196
        C_ADD            R3, R1   # 0x2198
        SHLI             R4, R4, 16   # 0x219a
        C_OR             R4, R5   # 0x219e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x21a0
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x21a4
        C_BRA            L21ba   # 0x21a8
L21aa:  LD_LOCAL         R4, 116   # 0x21aa
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x21ae
        C_ADDI           R3, 1   # 0x21b2
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x21b4
        C_MOV            R4, R1   # 0x21b8
L21ba:  ADDI             R3, R4, 1   # 0x21ba
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x21be
        SETP_LT_NP       P0, R0, R8, R4   # 0x21c2
        BRA_PRED         0, L21f8   # 0x21c6
        LD_LOCAL         R4, 100   # 0x21ca
        C_SHRI           R2, 8   # 0x21ce
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x21d0
        LD_LOCAL         R5, 96   # 0x21d4
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x21d8
        SHRI             R6, R4, 16   # 0x21dc
        C_AND            R4, R15   # 0x21e0
        C_ADD            R3, R4   # 0x21e2
        SHLI             R5, R5, 16   # 0x21e4
        C_OR             R5, R6   # 0x21e8
        LD_LOCAL         R6, 104   # 0x21ea
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x21ee
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x21f2
        C_BRA            L2206   # 0x21f6
L21f8:  LD_LOCAL         R4, 116   # 0x21f8
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x21fc
        C_ADDI           R2, 1   # 0x2200
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2202
L2206:  LD_LOCAL         R4, 108   # 0x2206
        ADDI             R2, R3, 1   # 0x220a
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x220e
        ADDI48           R2, R0, 16388   # 0x2212
        C_ADDI           R7, 1   # 0x2218
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x221a
        ADDI48           R1, R0, 16392   # 0x221e
        ADDI48           R0, R0, 16396   # 0x2224
        ST_GLOBAL_IDX    R4, R11, R1, 0, 0   # 0x222a
        ST_GLOBAL_IDX    R9, R11, R0, 0, 0   # 0x222e
L2232:  MOVI             R0, 3   # 0x2232
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2236
        BRA_PRED         4, L2de2   # 0x223a
        BRA              L2dea   # 0x223e
L2242:  LD_LOCAL         R1, 116   # 0x2242
        MOVI             R14, 20   # 0x2246
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x224a
        MOVI             R15, 65535   # 0x224e
        MOVI             R8, 4094   # 0x2252
        MOVI48           R9, 4294967295   # 0x2256
        C_ADDI           R0, 1   # 0x225c
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x225e
        MOVI             R0, 1   # 0x2262
        LD_LOCAL         R10, 128   # 0x2266
        BRA              L2dd6   # 0x226a
L226e:  LD_LOCAL         R0, 116   # 0x226e
        MOVI             R1, 1   # 0x2272
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x2276
        BRA              L2704   # 0x227a
L227e:  LD_LOCAL         R0, 116   # 0x227e
        MOVI             R1, 1   # 0x2282
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x2286
        MOVI             R0, 0   # 0x228a
L228e:  ST_LOCAL         R0, 108   # 0x228e
        MOVI             R0, 16   # 0x2292
        LD_LOCAL         R1, 140   # 0x2296
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x229a
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x229e
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x22a2
        C_MOV            R1, R11   # 0x22a6
        C_MOV            R2, R10   # 0x22a8
        CALL             R14, 126850   # 0x22aa
        LD_LOCAL         R0, 124   # 0x22ae
        LD_LOCAL         R1, 136   # 0x22b2
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x22b6
        LD_LOCAL         R1, 124   # 0x22ba
        LD_LOCAL         R2, 132   # 0x22be
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x22c2
        LD_LOCAL         R0, 124   # 0x22c6
        LD_LOCAL         R1, 140   # 0x22ca
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x22ce
        LD_LOCAL         R1, 124   # 0x22d2
        LD_LOCAL         R2, 120   # 0x22d6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x22da
        LD_LOCAL         R1, 124   # 0x22de
        LD_LOCAL         R2, 128   # 0x22e2
        CALL             R14, 126820   # 0x22e6
        LD_LOCAL         R1, 124   # 0x22ea
        LD_LOCAL         R2, 128   # 0x22ee
        CALL             R14, 128429   # 0x22f2
        LD_LOCAL         R11, 124   # 0x22f6
        LD_LOCAL         R6, 104   # 0x22fa
        MOVI             R1, 4095   # 0x22fe
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2302
        SETP_LT_NP       P0, R0, R1, R0   # 0x2306
        BRA_PRED         0, L2348   # 0x230a
        LD_LOCAL         R5, 100   # 0x230e
        MOVI             R15, 65535   # 0x2312
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2316
        LD_LOCAL         R2, 96   # 0x231a
        MOVI             R8, 4094   # 0x231e
        MOVI48           R9, 4294967295   # 0x2322
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2328
        SHRI             R3, R1, 16   # 0x232c
        C_AND            R1, R15   # 0x2330
        C_ADD            R0, R1   # 0x2332
        MOVI             R1, 4   # 0x2334
        SHLI             R2, R2, 16   # 0x2338
        C_OR             R2, R3   # 0x233c
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x233e
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2342
        C_BRA            L2368   # 0x2346
L2348:  LD_LOCAL         R2, 116   # 0x2348
        MOVI             R15, 65535   # 0x234c
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2350
        MOVI             R8, 4094   # 0x2354
        MOVI48           R9, 4294967295   # 0x2358
        C_ADDI           R1, 1   # 0x235e
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2360
        LD_LOCAL         R5, 100   # 0x2364
L2368:  ADDI             R1, R0, 1   # 0x2368
        MOVI             R14, 20   # 0x236c
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2370
        SETP_LT_NP       P0, R0, R8, R0   # 0x2374
        LD_LOCAL         R10, 128   # 0x2378
        LD_LOCAL         R12, 132   # 0x237c
        LD_LOCAL         R7, 120   # 0x2380
        BRA_PRED         0, L250a   # 0x2384
        LD_GLOBAL_IDX    R0, R11, R5, 0, 0   # 0x2388
        LD_LOCAL         R2, 96   # 0x238c
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2390
        SHRI             R3, R0, 16   # 0x2394
        C_AND            R0, R15   # 0x2398
        C_ADD            R0, R1   # 0x239a
        LD_LOCAL         R1, 108   # 0x239c
        SHLI             R2, R2, 16   # 0x23a0
        C_OR             R2, R3   # 0x23a4
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x23a6
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x23aa
        BRA              L2518   # 0x23ae
L23b2:  LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x23b2
        MOVI             R1, 4095   # 0x23b6
        SETP_LT_NP       P0, R0, R1, R3   # 0x23ba
        LD_LOCAL         R9, 96   # 0x23be
        BRA_PRED         0, L2566   # 0x23c2
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x23c6
        LD_GLOBAL_IDX    R2, R11, R9, 0, 0   # 0x23ca
        SHRI             R4, R1, 16   # 0x23ce
        SHLI             R2, R2, 16   # 0x23d2
        C_AND            R1, R15   # 0x23d6
        C_OR             R2, R4   # 0x23d8
        C_ADD            R1, R3   # 0x23da
        MOVI             R3, 7   # 0x23dc
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x23e0
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x23e4
        BRA              L2572   # 0x23e8
L23ec:  LD_LOCAL         R6, 144   # 0x23ec
        ADDI             R5, R4, 1   # 0x23f0
        ST_GLOBAL_IDX    R5, R11, R6, 0, 0   # 0x23f4
        C_SHLI           R4, 4   # 0x23f8
        C_ADD            R4, R10   # 0x23fa
        ADDI48           R5, R4, 12288   # 0x23fc
        LD_LOCAL         R6, 104   # 0x2402
        LD_LOCAL         R2, 108   # 0x2406
        ST_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x240a
        ADDI48           R5, R4, 12292   # 0x240e
        ST_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2414
        ADDI48           R5, R4, 12296   # 0x2418
        ADDI48           R4, R4, 12300   # 0x241e
        LD_GLOBAL_IDX    R3, R11, R0, 0, 16   # 0x2424
        ST_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2428
        LD_GLOBAL_IDX    R3, R11, R0, 0, 20   # 0x242c
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2430
        MOVI             R3, 4   # 0x2434
        ST_GLOBAL_IDX    R3, R11, R0, 0, 12   # 0x2438
        ST_GLOBAL_IDX    R1, R11, R0, 0, 16   # 0x243c
        LD_LOCAL         R3, 152   # 0x2440
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2444
        ST_GLOBAL_IDX    R3, R11, R0, 0, 20   # 0x2448
L244c:  ADDI48           R3, R10, 27296   # 0x244c
        LD_GLOBAL_IDX    R4, R11, R3, 0, 0   # 0x2452
        SETP_LT_NP       P0, R0, R1, R4   # 0x2456
        LD_LOCAL         R5, 100   # 0x245a
        BRA_PRED         0, L246a   # 0x245e
        LD_LOCAL         R2, 164   # 0x2462
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x2466
L246a:  MOVI             R2, 255   # 0x246a
        SETP_LT_NP       P0, R0, R1, R2   # 0x246e
        BRA_PRED         0, L2484   # 0x2472
        LD_LOCAL         R2, 116   # 0x2476
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x247a
        C_ADDI           R1, 1   # 0x247e
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2480
L2484:  SETP_NE_NPI      P0, R0, R13, 16   # 0x2484
        BRA_PRED         0, L2710   # 0x2488
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x248c
        MOVI             R1, 4095   # 0x2490
        SETP_LT_NP       P0, R0, R1, R2   # 0x2494
        BRA_PRED         0, L24c4   # 0x2498
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x249c
        LD_LOCAL         R3, 96   # 0x24a0
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x24a4
        SHRI             R4, R1, 16   # 0x24a8
        C_AND            R1, R15   # 0x24ac
        C_ADD            R1, R2   # 0x24ae
        MOVI             R2, 4   # 0x24b0
        SHLI             R3, R3, 16   # 0x24b4
        C_OR             R3, R4   # 0x24b8
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x24ba
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x24be
        C_BRA            L24d2   # 0x24c2
L24c4:  LD_LOCAL         R3, 116   # 0x24c4
        LD_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x24c8
        C_ADDI           R1, 1   # 0x24cc
        ST_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x24ce
L24d2:  ADDI             R1, R2, 1   # 0x24d2
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x24d6
        SETP_LT_NP       P0, R0, R8, R2   # 0x24da
        BRA_PRED         0, L250a   # 0x24de
        LD_GLOBAL_IDX    R0, R11, R0, 0, 16   # 0x24e2
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x24e6
        LD_LOCAL         R3, 96   # 0x24ea
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x24ee
        SHRI             R4, R2, 16   # 0x24f2
        C_AND            R2, R15   # 0x24f6
        C_ADD            R1, R2   # 0x24f8
        SHLI             R3, R3, 16   # 0x24fa
        C_OR             R3, R4   # 0x24fe
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x2500
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2504
        C_BRA            L2518   # 0x2508
L250a:  LD_LOCAL         R2, 116   # 0x250a
        LD_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x250e
        C_ADDI           R0, 1   # 0x2512
        ST_GLOBAL_IDX    R0, R11, R2, 0, 0   # 0x2514
L2518:  ADDI             R0, R1, 1   # 0x2518
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x251c
        BRA              L2710   # 0x2520
L2524:  LD_LOCAL         R1, 116   # 0x2524
        MOVI             R3, 1   # 0x2528
        ST_GLOBAL_IDX    R3, R11, R1, 0, 0   # 0x252c
L2530:  ADDI             R1, R2, 1   # 0x2530
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2534
        C_SUB            R0, R2   # 0x2538
        ADDI             R0, R0, -3   # 0x253a
        SETP_LT_NP       P0, R0, R8, R2   # 0x253e
        BRA_PRED         0, L25aa   # 0x2542
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2546
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x254a
        SHRI             R4, R2, 16   # 0x254e
        SHLI             R3, R3, 16   # 0x2552
        C_AND            R2, R15   # 0x2556
        C_OR             R3, R4   # 0x2558
        C_ADD            R1, R2   # 0x255a
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x255c
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2560
        C_BRA            L25b8   # 0x2564
L2566:  LD_LOCAL         R1, 116   # 0x2566
        MOVI             R2, 1   # 0x256a
        ST_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x256e
L2572:  ADDI             R1, R3, 1   # 0x2572
        MOVI48           R2, 4294967293   # 0x2576
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x257c
        C_SUB            R2, R3   # 0x2580
        SETP_LT_NP       P0, R0, R8, R3   # 0x2582
        BRA_PRED         0, L25ea   # 0x2586
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x258a
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x258e
        SHRI             R5, R3, 16   # 0x2592
        SHLI             R4, R4, 16   # 0x2596
        C_AND            R3, R15   # 0x259a
        C_OR             R4, R5   # 0x259c
        C_ADD            R3, R1   # 0x259e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x25a0
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x25a4
        C_BRA            L25fa   # 0x25a8
L25aa:  LD_LOCAL         R3, 116   # 0x25aa
        LD_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x25ae
        C_ADDI           R2, 1   # 0x25b2
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x25b4
L25b8:  ADDI             R2, R1, 1   # 0x25b8
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x25bc
        SETP_LT_NP       P0, R0, R8, R1   # 0x25c0
        BRA_PRED         0, L2636   # 0x25c4
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x25c8
        LD_GLOBAL_IDX    R3, R11, R14, 0, 0   # 0x25cc
        C_SHRI           R0, 8   # 0x25d0
        SHRI             R4, R1, 16   # 0x25d2
        SHLI             R3, R3, 16   # 0x25d6
        C_AND            R1, R15   # 0x25da
        C_OR             R3, R4   # 0x25dc
        C_ADD            R1, R2   # 0x25de
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x25e0
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x25e4
        C_BRA            L2644   # 0x25e8
L25ea:  LD_LOCAL         R4, 116   # 0x25ea
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x25ee
        C_ADDI           R3, 1   # 0x25f2
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x25f4
        C_MOV            R4, R1   # 0x25f8
L25fa:  ADDI             R3, R4, 1   # 0x25fa
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x25fe
        SETP_LT_NP       P0, R0, R8, R4   # 0x2602
        BRA_PRED         0, L2652   # 0x2606
        LD_LOCAL         R14, 100   # 0x260a
        C_SHRI           R2, 8   # 0x260e
        LD_GLOBAL_IDX    R4, R11, R14, 0, 0   # 0x2610
        LD_GLOBAL_IDX    R5, R11, R9, 0, 0   # 0x2614
        SHRI             R6, R4, 16   # 0x2618
        SHLI             R5, R5, 16   # 0x261c
        C_AND            R4, R15   # 0x2620
        C_OR             R5, R6   # 0x2622
        LD_LOCAL         R6, 104   # 0x2624
        C_ADD            R3, R4   # 0x2628
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x262a
        C_MOV            R5, R14   # 0x262e
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2630
        C_BRA            L2664   # 0x2634
L2636:  LD_LOCAL         R1, 116   # 0x2636
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x263a
        C_ADDI           R0, 1   # 0x263e
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2640
L2644:  LD_LOCAL         R1, 136   # 0x2644
        ADDI             R0, R2, 1   # 0x2648
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x264c
        C_BRA            L26ba   # 0x2650
L2652:  LD_LOCAL         R4, 116   # 0x2652
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2656
        C_ADDI           R2, 1   # 0x265a
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x265c
        LD_LOCAL         R5, 100   # 0x2660
L2664:  ADDI             R2, R3, 1   # 0x2664
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2668
        ADDI48           R0, R0, 16396   # 0x266c
        LD_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x2672
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2676
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x267a
        C_MOV            R6, R5   # 0x267e
        SHRI             R5, R3, 16   # 0x2680
        SHLI             R4, R4, 16   # 0x2684
        C_AND            R3, R15   # 0x2688
        C_OR             R4, R5   # 0x268a
        C_ADD            R3, R1   # 0x268c
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x268e
        LD_GLOBAL_IDX    R2, R11, R0, 0, 0   # 0x2692
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2696
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x269a
        SHRI             R5, R3, 16   # 0x269e
        SHLI             R4, R4, 16   # 0x26a2
        C_AND            R3, R15   # 0x26a6
        C_SHRI           R2, 8   # 0x26a8
        C_OR             R4, R5   # 0x26aa
        C_ADD            R3, R1   # 0x26ac
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 1   # 0x26ae
        ST_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x26b2
        LD_LOCAL         R1, 136   # 0x26b6
L26ba:  LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x26ba
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x26be
        LD_LOCAL         R0, 140   # 0x26c2
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x26c6
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x26ca
        C_MOV            R1, R11   # 0x26ce
        C_MOV            R2, R10   # 0x26d0
        CALL             R14, 126318   # 0x26d2
        LD_LOCAL         R7, 120   # 0x26d6
        LD_LOCAL         R12, 132   # 0x26da
        LD_LOCAL         R11, 124   # 0x26de
        LD_LOCAL         R10, 128   # 0x26e2
        LD_LOCAL         R6, 104   # 0x26e6
        LD_LOCAL         R5, 100   # 0x26ea
        LD_LOCAL         R3, 108   # 0x26ee
        MOVI             R14, 20   # 0x26f2
        MOVI             R15, 65535   # 0x26f6
        MOVI             R8, 4094   # 0x26fa
        MOVI48           R9, 4294967295   # 0x26fe
L2704:  MOVI             R0, 1   # 0x2704
        SETP_LT_NP       P0, R0, R0, R3   # 0x2708
        BRA_PRED         4, L2dd6   # 0x270c
L2710:  LD_GLOBAL_IDX    R2, R11, R12, 0, 0   # 0x2710
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x2714
        BRA_PRED         4, L276c   # 0x2718
        LD_LOCAL         R0, 136   # 0x271c
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2720
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2724
        LD_LOCAL         R0, 140   # 0x2728
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x272c
        ST_GLOBAL_IDX    R0, R11, R7, 0, 0   # 0x2730
        C_MOV            R1, R11   # 0x2734
        ST_LOCAL         R2, 108   # 0x2736
        C_MOV            R2, R10   # 0x273a
        CALL             R14, 126265   # 0x273c
        LD_LOCAL         R2, 108   # 0x2740
        LD_LOCAL         R5, 100   # 0x2744
        LD_LOCAL         R6, 104   # 0x2748
        LD_LOCAL         R12, 132   # 0x274c
        LD_LOCAL         R11, 124   # 0x2750
        LD_LOCAL         R10, 128   # 0x2754
        MOVI48           R9, 4294967295   # 0x2758
        MOVI             R8, 4094   # 0x275e
        MOVI             R15, 65535   # 0x2762
        MOVI             R14, 20   # 0x2766
        C_BRA            L277a   # 0x276a
L276c:  LD_LOCAL         R1, 116   # 0x276c
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2770
        C_ADDI           R0, 1   # 0x2774
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2776
L277a:  LD_LOCAL         R7, 112   # 0x277a
        SETP_NE_NPI      P0, R0, R2, 15   # 0x277e
        MOVI             R0, 1   # 0x2782
        BRA_PRED         0, L2dcc   # 0x2786
L278a:  LD_LOCAL         R13, 120   # 0x278a
L278e:  MADLO            R0, R7, R14, R10   # 0x278e
        ST_LOCAL         R0, 108   # 0x2792
        ADDI48           R0, R0, 16364   # 0x2796
        LD_GLOBAL_IDX    R1, R11, R0, 0, 0   # 0x279c
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x27a0
        BRA_PRED         0, L2800   # 0x27a4
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x27a8
        BRA_PRED         0, L29fe   # 0x27ac
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x27b0
        BRA_PRED         4, L2b78   # 0x27b4
        LD_LOCAL         R0, 108   # 0x27b8
        MOVI             R1, 4095   # 0x27bc
        ADDI48           R0, R0, 16372   # 0x27c0
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x27c6
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x27ca
        SETP_LT_NP       P0, R0, R1, R2   # 0x27ce
        BRA_PRED         0, L2a44   # 0x27d2
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x27d6
        LD_LOCAL         R3, 96   # 0x27da
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x27de
        SHRI             R4, R1, 16   # 0x27e2
        C_AND            R1, R15   # 0x27e6
        C_ADD            R1, R2   # 0x27e8
        MOVI             R2, 7   # 0x27ea
        SHLI             R3, R3, 16   # 0x27ee
        C_OR             R3, R4   # 0x27f2
        SZ_GLOBAL_ST_8   R2, R3, R1, 0, 0   # 0x27f4
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x27f8
        BRA              L2a52   # 0x27fc
L2800:  LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2800
        SETP_NE_NPI      P0, R0, R0, 13   # 0x2804
        MOVI             R0, 6   # 0x2808
        BRA_PRED         0, L2dac   # 0x280c
        LD_LOCAL         R0, 136   # 0x2810
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2814
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2818
        LD_LOCAL         R0, 140   # 0x281c
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2820
        ST_GLOBAL_IDX    R0, R11, R13, 0, 0   # 0x2824
        C_MOV            R1, R11   # 0x2828
        C_MOV            R2, R10   # 0x282a
        ST_LOCAL         R7, 112   # 0x282c
        CALL             R14, 126143   # 0x2830
        LD_LOCAL         R5, 100   # 0x2834
        LD_LOCAL         R7, 112   # 0x2838
        LD_LOCAL         R11, 124   # 0x283c
        LD_LOCAL         R10, 128   # 0x2840
        LD_LOCAL         R0, 108   # 0x2844
        MOVI48           R9, 4294967295   # 0x2848
        MOVI             R8, 4094   # 0x284e
        ADDI48           R0, R0, 16368   # 0x2852
        MOVI             R15, 65535   # 0x2858
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x285c
        LD_LOCAL         R1, 144   # 0x2860
        LD_GLOBAL_IDX    R2, R11, R1, 0, 0   # 0x2864
        SETP_LE_NP       P0, R0, R2, R0   # 0x2868
        BRA_PRED         0, L2966   # 0x286c
        SUB              R1, R2, R0, R0   # 0x2870
        MOVI             R6, 24   # 0x2874
        C_ANDI           R1, 1   # 0x2878
        SETP_NE_NPI      P0, R0, R1, 0   # 0x287a
        C_MOV            R1, R2   # 0x287e
        BRA_PRED         4, L28ca   # 0x2880
        ADDI             R1, R2, -1   # 0x2884
        SHLI             R3, R1, 4   # 0x2888
        C_ADD            R3, R10   # 0x288c
        ADDI48           R4, R3, 12288   # 0x288e
        ADDI48           R5, R3, 12292   # 0x2894
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x289a
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x289e
        MADLO            R4, R4, R6, R10   # 0x28a2
        ST_GLOBAL_IDX    R5, R11, R4, 0, 12   # 0x28a6
        ADDI48           R5, R3, 12296   # 0x28aa
        ADDI48           R3, R3, 12300   # 0x28b0
        LD_GLOBAL_IDX    R5, R11, R5, 0, 0   # 0x28b6
        ST_GLOBAL_IDX    R5, R11, R4, 0, 16   # 0x28ba
        LD_LOCAL         R5, 100   # 0x28be
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x28c2
        ST_GLOBAL_IDX    R3, R11, R4, 0, 20   # 0x28c6
L28ca:  ADDI             R3, R0, 1   # 0x28ca
        SETP_EQ_NP       P0, R0, R2, R3   # 0x28ce
        BRA_PRED         0, L295e   # 0x28d2
L28d6:  SHLI             R2, R1, 4   # 0x28d6
        ADDI             R1, R1, -2   # 0x28da
        C_ADD            R2, R10   # 0x28de
        ADDI48           R3, R2, 12272   # 0x28e0
        ADDI48           R4, R2, 12276   # 0x28e6
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x28ec
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x28f0
        MADLO            R3, R3, R6, R10   # 0x28f4
        ST_GLOBAL_IDX    R4, R11, R3, 0, 12   # 0x28f8
        ADDI48           R4, R2, 12280   # 0x28fc
        ADDI48           R2, R2, 12284   # 0x2902
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2908
        ST_GLOBAL_IDX    R4, R11, R3, 0, 16   # 0x290c
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2910
        ST_GLOBAL_IDX    R2, R11, R3, 0, 20   # 0x2914
        SHLI             R2, R1, 4   # 0x2918
        C_ADD            R2, R10   # 0x291c
        ADDI48           R3, R2, 12288   # 0x291e
        ADDI48           R4, R2, 12292   # 0x2924
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x292a
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x292e
        MADLO            R3, R3, R6, R10   # 0x2932
        ST_GLOBAL_IDX    R4, R11, R3, 0, 12   # 0x2936
        ADDI48           R4, R2, 12296   # 0x293a
        ADDI48           R2, R2, 12300   # 0x2940
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2946
        ST_GLOBAL_IDX    R4, R11, R3, 0, 16   # 0x294a
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x294e
        ST_GLOBAL_IDX    R2, R11, R3, 0, 20   # 0x2952
        SETP_LT_NP       P0, R0, R0, R1   # 0x2956
        BRA_PRED         0, L28d6   # 0x295a
L295e:  LD_LOCAL         R1, 144   # 0x295e
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2962
L2966:  LD_LOCAL         R0, 108   # 0x2966
        ADDI             R7, R7, -1   # 0x296a
        MOVI             R14, 20   # 0x296e
        ADDI48           R0, R0, 16372   # 0x2972
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2978
        LD_LOCAL         R1, 148   # 0x297c
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2980
        LD_LOCAL         R1, 152   # 0x2984
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2988
        ADDI             R0, R0, -1   # 0x298c
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2990
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2994
        LD_LOCAL         R12, 132   # 0x2998
        LD_LOCAL         R13, 120   # 0x299c
        LD_LOCAL         R6, 104   # 0x29a0
        MOVI             R0, 7   # 0x29a4
        BRA_PRED         0, L2dac   # 0x29a8
        C_MOV            R1, R11   # 0x29ac
        MOVI             R3, 0   # 0x29ae
        C_MOV            R2, R10   # 0x29b2
        CALL             R14, 126511   # 0x29b4
        LD_LOCAL         R6, 104   # 0x29b8
        MOVI             R1, 4095   # 0x29bc
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x29c0
        SETP_LT_NP       P0, R0, R1, R0   # 0x29c4
        BRA_PRED         0, L2d4e   # 0x29c8
        LD_LOCAL         R5, 100   # 0x29cc
        MOVI             R15, 65535   # 0x29d0
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x29d4
        LD_LOCAL         R4, 96   # 0x29d8
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x29dc
        SHRI             R3, R1, 16   # 0x29e0
        C_AND            R1, R15   # 0x29e4
        C_ADD            R0, R1   # 0x29e6
        MOVI             R1, 11   # 0x29e8
        SHLI             R2, R2, 16   # 0x29ec
        C_OR             R2, R3   # 0x29f0
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x29f2
        LD_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x29f6
        BRA              L2d68   # 0x29fa
L29fe:  LD_GLOBAL_IDX    R1, R11, R12, 0, 0   # 0x29fe
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2a02
        BRA_PRED         0, L2b78   # 0x2a06
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2a0a
        MOVI             R1, 4095   # 0x2a0e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2a12
        BRA_PRED         0, L2bea   # 0x2a16
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2a1a
        LD_LOCAL         R9, 96   # 0x2a1e
        LD_GLOBAL_IDX    R2, R11, R9, 0, 0   # 0x2a22
        SHRI             R4, R1, 16   # 0x2a26
        C_AND            R1, R15   # 0x2a2a
        C_ADD            R1, R3   # 0x2a2c
        MOVI             R3, 7   # 0x2a2e
        SHLI             R2, R2, 16   # 0x2a32
        C_OR             R2, R4   # 0x2a36
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x2a38
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2a3c
        BRA              L2bfc   # 0x2a40
L2a44:  LD_LOCAL         R3, 116   # 0x2a44
        LD_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2a48
        C_ADDI           R1, 1   # 0x2a4c
        ST_GLOBAL_IDX    R1, R11, R3, 0, 0   # 0x2a4e
L2a52:  ADDI             R1, R2, 1   # 0x2a52
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2a56
        C_SUB            R0, R2   # 0x2a5a
        ADDI             R0, R0, -3   # 0x2a5c
        SETP_LT_NP       P0, R0, R8, R2   # 0x2a60
        BRA_PRED         0, L2a8c   # 0x2a64
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2a68
        LD_LOCAL         R3, 96   # 0x2a6c
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2a70
        SHRI             R4, R2, 16   # 0x2a74
        C_AND            R2, R15   # 0x2a78
        C_ADD            R1, R2   # 0x2a7a
        SHLI             R3, R3, 16   # 0x2a7c
        C_OR             R3, R4   # 0x2a80
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x2a82
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2a86
        C_BRA            L2a9a   # 0x2a8a
L2a8c:  LD_LOCAL         R3, 116   # 0x2a8c
        LD_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x2a90
        C_ADDI           R2, 1   # 0x2a94
        ST_GLOBAL_IDX    R2, R11, R3, 0, 0   # 0x2a96
L2a9a:  ADDI             R2, R1, 1   # 0x2a9a
        ST_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2a9e
        SETP_LT_NP       P0, R0, R8, R1   # 0x2aa2
        BRA_PRED         0, L2ad0   # 0x2aa6
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2aaa
        LD_LOCAL         R3, 96   # 0x2aae
        C_SHRI           R0, 8   # 0x2ab2
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2ab4
        SHRI             R4, R1, 16   # 0x2ab8
        C_AND            R1, R15   # 0x2abc
        C_ADD            R1, R2   # 0x2abe
        SHLI             R3, R3, 16   # 0x2ac0
        C_OR             R3, R4   # 0x2ac4
        SZ_GLOBAL_ST_8   R0, R3, R1, 0, 0   # 0x2ac6
        LD_GLOBAL_IDX    R2, R11, R6, 0, 0   # 0x2aca
        C_BRA            L2ade   # 0x2ace
L2ad0:  LD_LOCAL         R1, 116   # 0x2ad0
        LD_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2ad4
        C_ADDI           R0, 1   # 0x2ad8
        ST_GLOBAL_IDX    R0, R11, R1, 0, 0   # 0x2ada
L2ade:  ADDI             R0, R2, 1   # 0x2ade
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2ae2
        LD_LOCAL         R0, 108   # 0x2ae6
        ADDI48           R0, R0, 16376   # 0x2aea
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2af0
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2af4
        BRA_PRED         0, L2b78   # 0x2af8
L2afc:  LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2afc
        LD_LOCAL         R2, 96   # 0x2b00
        LD_GLOBAL_IDX    R2, R11, R2, 0, 0   # 0x2b04
        SHRI             R3, R1, 16   # 0x2b08
        C_AND            R1, R15   # 0x2b0c
        ADD              R4, R1, R0, R0   # 0x2b0e
        SHLI             R2, R2, 16   # 0x2b12
        C_OR             R3, R2   # 0x2b16
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2b18
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2b1c
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x2b20
        BRA_PRED         0, L2b5e   # 0x2b24
        LD_GLOBAL_IDX    R5, R11, R6, 0, 0   # 0x2b28
        C_SUB            R5, R0   # 0x2b2c
        ADDI             R5, R5, -2   # 0x2b2e
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2b32
        C_SHRI           R5, 8   # 0x2b36
        LD_LOCAL         R3, 100   # 0x2b38
        LD_GLOBAL_IDX    R3, R11, R3, 0, 0   # 0x2b3c
        LD_LOCAL         R4, 96   # 0x2b40
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2b44
        SHRI             R6, R3, 16   # 0x2b48
        C_AND            R3, R15   # 0x2b4c
        C_ADD            R0, R3   # 0x2b4e
        SHLI             R4, R4, 16   # 0x2b50
        C_OR             R4, R6   # 0x2b54
        LD_LOCAL         R6, 104   # 0x2b56
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2b5a
L2b5e:  C_SHLI           R2, 8   # 0x2b5e
        OR               R0, R2, R1, R0   # 0x2b60
        SHLI             R1, R0, 16   # 0x2b64
        SRAI             R1, R1, 16   # 0x2b68
        SETP_LT_NP       P0, R0, R9, R1   # 0x2b6c
        LD_LOCAL         R5, 100   # 0x2b70
        BRA_PRED         0, L2afc   # 0x2b74
L2b78:  LD_LOCAL         R0, 108   # 0x2b78
        ADDI48           R0, R0, 16368   # 0x2b7c
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2b82
        SETP_LT_NP       P0, R0, R8, R0   # 0x2b86
        BRA_PRED         0, L2bde   # 0x2b8a
        LD_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2b8e
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2b92
        C_MOV            R14, R13   # 0x2b96
        C_MOV            R13, R12   # 0x2b98
        LD_LOCAL         R12, 96   # 0x2b9a
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2b9e
        C_SUB            R1, R0   # 0x2ba2
        SHRI             R4, R2, 16   # 0x2ba4
        C_AND            R2, R15   # 0x2ba8
        ADDI             R1, R1, -2   # 0x2baa
        C_ADD            R2, R0   # 0x2bae
        SHLI             R3, R3, 16   # 0x2bb0
        C_OR             R3, R4   # 0x2bb4
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x2bb6
        C_SHRI           R1, 8   # 0x2bba
        LD_GLOBAL_IDX    R2, R11, R5, 0, 0   # 0x2bbc
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2bc0
        C_MOV            R12, R13   # 0x2bc4
        C_MOV            R13, R14   # 0x2bc6
        MOVI             R14, 20   # 0x2bc8
        SHRI             R4, R2, 16   # 0x2bcc
        SHLI             R3, R3, 16   # 0x2bd0
        C_AND            R2, R15   # 0x2bd4
        C_OR             R3, R4   # 0x2bd6
        C_ADD            R0, R2   # 0x2bd8
        SZ_GLOBAL_ST_8   R1, R3, R0, 0, 1   # 0x2bda
L2bde:  ADDI             R7, R7, -1   # 0x2bde
        MOVI             R0, 0   # 0x2be2
        BRA              L2dac   # 0x2be6
L2bea:  LD_LOCAL         R2, 116   # 0x2bea
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2bee
        C_ADDI           R1, 1   # 0x2bf2
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2bf4
        LD_LOCAL         R9, 96   # 0x2bf8
L2bfc:  ADDI             R1, R3, 1   # 0x2bfc
        MOVI48           R2, 4294967293   # 0x2c00
        ST_GLOBAL_IDX    R1, R11, R6, 0, 0   # 0x2c06
        C_SUB            R2, R3   # 0x2c0a
        SETP_LT_NP       P0, R0, R8, R3   # 0x2c0c
        BRA_PRED         0, L2c34   # 0x2c10
        LD_GLOBAL_IDX    R3, R11, R5, 0, 0   # 0x2c14
        LD_GLOBAL_IDX    R4, R11, R9, 0, 0   # 0x2c18
        SHRI             R5, R3, 16   # 0x2c1c
        SHLI             R4, R4, 16   # 0x2c20
        C_AND            R3, R15   # 0x2c24
        C_OR             R4, R5   # 0x2c26
        C_ADD            R3, R1   # 0x2c28
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2c2a
        LD_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x2c2e
        C_BRA            L2c44   # 0x2c32
L2c34:  LD_LOCAL         R4, 116   # 0x2c34
        LD_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2c38
        C_ADDI           R3, 1   # 0x2c3c
        ST_GLOBAL_IDX    R3, R11, R4, 0, 0   # 0x2c3e
        C_MOV            R4, R1   # 0x2c42
L2c44:  ADDI             R3, R4, 1   # 0x2c44
        ST_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2c48
        SETP_LT_NP       P0, R0, R8, R4   # 0x2c4c
        BRA_PRED         0, L2c7e   # 0x2c50
        LD_LOCAL         R4, 100   # 0x2c54
        C_SHRI           R2, 8   # 0x2c58
        LD_GLOBAL_IDX    R4, R11, R4, 0, 0   # 0x2c5a
        LD_GLOBAL_IDX    R5, R11, R9, 0, 0   # 0x2c5e
        SHRI             R6, R4, 16   # 0x2c62
        SHLI             R5, R5, 16   # 0x2c66
        C_AND            R4, R15   # 0x2c6a
        C_OR             R5, R6   # 0x2c6c
        LD_LOCAL         R6, 104   # 0x2c6e
        C_ADD            R3, R4   # 0x2c72
        SZ_GLOBAL_ST_8   R2, R5, R3, 0, 0   # 0x2c74
        LD_GLOBAL_IDX    R3, R11, R6, 0, 0   # 0x2c78
        C_BRA            L2c8c   # 0x2c7c
L2c7e:  LD_LOCAL         R4, 116   # 0x2c7e
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2c82
        C_ADDI           R2, 1   # 0x2c86
        ST_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2c88
L2c8c:  ADDI             R4, R3, 1   # 0x2c8c
        ST_LOCAL         R7, 112   # 0x2c90
        ST_GLOBAL_IDX    R4, R11, R6, 0, 0   # 0x2c94
        LD_LOCAL         R2, 108   # 0x2c98
        ADDI48           R2, R2, 16368   # 0x2c9c
        LD_GLOBAL_IDX    R3, R11, R2, 0, 0   # 0x2ca2
        SETP_LT_NP       P0, R0, R8, R3   # 0x2ca6
        BRA_PRED         0, L2cee   # 0x2caa
        LD_LOCAL         R14, 100   # 0x2cae
        C_SUB            R4, R3   # 0x2cb2
        LD_GLOBAL_IDX    R5, R11, R14, 0, 0   # 0x2cb4
        LD_GLOBAL_IDX    R6, R11, R9, 0, 0   # 0x2cb8
        ADDI             R4, R4, -2   # 0x2cbc
        SHRI             R7, R5, 16   # 0x2cc0
        SHLI             R6, R6, 16   # 0x2cc4
        C_AND            R5, R15   # 0x2cc8
        C_OR             R6, R7   # 0x2cca
        C_ADD            R5, R3   # 0x2ccc
        SZ_GLOBAL_ST_8   R4, R6, R5, 0, 0   # 0x2cce
        C_SHRI           R4, 8   # 0x2cd2
        LD_GLOBAL_IDX    R5, R11, R14, 0, 0   # 0x2cd4
        LD_GLOBAL_IDX    R6, R11, R9, 0, 0   # 0x2cd8
        SHRI             R7, R5, 16   # 0x2cdc
        SHLI             R6, R6, 16   # 0x2ce0
        C_AND            R5, R15   # 0x2ce4
        C_OR             R6, R7   # 0x2ce6
        C_ADD            R3, R5   # 0x2ce8
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2cea
L2cee:  MOVI             R3, 3   # 0x2cee
        ST_GLOBAL_IDX    R3, R11, R0, 0, 0   # 0x2cf2
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2cf6
        LD_LOCAL         R0, 136   # 0x2cfa
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2cfe
        ST_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2d02
        LD_LOCAL         R0, 140   # 0x2d06
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2d0a
        ST_GLOBAL_IDX    R0, R11, R13, 0, 0   # 0x2d0e
        C_MOV            R1, R11   # 0x2d12
        C_MOV            R2, R10   # 0x2d14
        CALL             R14, 125516   # 0x2d16
        LD_LOCAL         R13, 120   # 0x2d1a
        LD_LOCAL         R12, 132   # 0x2d1e
        LD_LOCAL         R11, 124   # 0x2d22
        LD_LOCAL         R10, 128   # 0x2d26
        LD_LOCAL         R7, 112   # 0x2d2a
        LD_LOCAL         R6, 104   # 0x2d2e
        LD_LOCAL         R5, 100   # 0x2d32
        MOVI             R15, 65535   # 0x2d36
        MOVI             R0, 6   # 0x2d3a
        MOVI             R14, 20   # 0x2d3e
        MOVI             R8, 4094   # 0x2d42
        MOVI48           R9, 4294967295   # 0x2d46
        C_BRA            L2dac   # 0x2d4c
L2d4e:  LD_LOCAL         R2, 116   # 0x2d4e
        MOVI             R15, 65535   # 0x2d52
        LD_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2d56
        C_ADDI           R1, 1   # 0x2d5a
        ST_GLOBAL_IDX    R1, R11, R2, 0, 0   # 0x2d5c
        LD_LOCAL         R5, 100   # 0x2d60
        LD_LOCAL         R4, 96   # 0x2d64
L2d68:  C_ADDI           R0, 1   # 0x2d68
        MOVI             R7, 0   # 0x2d6a
        MOVI             R14, 20   # 0x2d6e
        ST_GLOBAL_IDX    R0, R11, R6, 0, 0   # 0x2d72
        ADDI48           R0, R10, 27296   # 0x2d76
        MOVI             R8, 4094   # 0x2d7c
        MOVI48           R9, 4294967295   # 0x2d80
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2d86
        LD_GLOBAL_IDX    R1, R11, R5, 0, 0   # 0x2d8a
        LD_GLOBAL_IDX    R2, R11, R4, 0, 0   # 0x2d8e
        SHRI             R3, R1, 16   # 0x2d92
        SHLI             R2, R2, 16   # 0x2d96
        C_AND            R1, R15   # 0x2d9a
        C_OR             R2, R3   # 0x2d9c
        LD_LOCAL         R3, 156   # 0x2d9e
        C_ADD            R1, R3   # 0x2da2
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 2   # 0x2da4
        MOVI             R0, 1   # 0x2da8
L2dac:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dac
        BRA_PRED         0, L2dbc   # 0x2db0
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2db4
        BRA_PRED         4, L2dc0   # 0x2db8
L2dbc:  BRA              L278e   # 0x2dbc
L2dc0:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2dc0
        BRA_PRED         0, L2dcc   # 0x2dc4
        MOVI             R0, 0   # 0x2dc8
L2dcc:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2dcc
        BRA_PRED         0, L2dea   # 0x2dd0
        C_BRA            L2de2   # 0x2dd4
L2dd6:  LD_LOCAL         R7, 112   # 0x2dd6
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2dda
        BRA_PRED         0, L2dea   # 0x2dde
L2de2:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2de2
        BRA_PRED         0, L2dfa   # 0x2de6
L2dea:  LD_LOCAL         R0, 116   # 0x2dea
        LD_GLOBAL_IDX    R0, R11, R0, 0, 0   # 0x2dee
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2df2
        BRA_PRED         0, L1bbc   # 0x2df6
L2dfa:  LD_LOCAL         R14, 160   # 0x2dfa
        C_RET            224   # 0x2dfe
        MOVI             R15, 2   # 0x2e00
        LD_GLOBAL        R15, R15, 24   # 0x2e04
        SRD              R0, 3   # 0x2e08
        ST_LOCAL         R14, 236   # 0x2e0a
        ST_LOCAL         R6, 240   # 0x2e0e
        ST_LOCAL         R3, 188   # 0x2e12
        C_MOV            R7, R1   # 0x2e16
        MOVI             R1, 24   # 0x2e18
        MOVI             R8, 0   # 0x2e1c
        MOVI             R9, 519   # 0x2e20
        C_ADD            R15, R0   # 0x2e24
        LD_GLOBAL        R0, R15, 4   # 0x2e26
        ST_LOCAL         R0, 244   # 0x2e2a
        MOVI             R0, 2   # 0x2e2e
        LD_GLOBAL        R3, R0, 28   # 0x2e32
        MOVI             R0, 7   # 0x2e36
L2e3a:  MADLO            R14, R0, R1, R2   # 0x2e3a
        C_ADDI           R0, 8   # 0x2e3e
        ADDI             R6, R14, -168   # 0x2e40
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e44
        ADDI             R6, R14, -144   # 0x2e48
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e4c
        ADDI             R6, R14, -120   # 0x2e50
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e54
        ADDI             R6, R14, -96   # 0x2e58
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e5c
        ADDI             R6, R14, -72   # 0x2e60
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e64
        ADDI             R6, R14, -48   # 0x2e68
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e6c
        ADDI             R6, R14, -24   # 0x2e70
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e74
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2e78
        SETP_EQ_NP       P0, R0, R0, R9   # 0x2e7c
        BRA_PRED         4, L2e3a   # 0x2e80
        ADDI48           R0, R2, 23172   # 0x2e84
        MOVI             R6, 0   # 0x2e8a
        MOVI             R1, 0   # 0x2e8e
        ST_LOCAL         R0, 272   # 0x2e92
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2e96
        ADDI48           R0, R2, 27360   # 0x2e9a
        MOVI48           R10, 16777619   # 0x2ea0
        MOVI48           R11, 1090652232   # 0x2ea6
        MOVI             R12, 32   # 0x2eac
        ST_LOCAL         R0, 224   # 0x2eb0
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2eb4
        ADDI48           R0, R2, 27324   # 0x2eb8
        ST_LOCAL         R0, 192   # 0x2ebe
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2ec2
        ADDI48           R0, R2, 27320   # 0x2ec6
        ST_LOCAL         R0, 260   # 0x2ecc
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2ed0
        ADDI48           R0, R2, 27272   # 0x2ed4
        ST_LOCAL         R0, 256   # 0x2eda
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2ede
        ADDI48           R0, R2, 27276   # 0x2ee2
        ST_LOCAL         R0, 264   # 0x2ee8
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2eec
        ADDI48           R0, R2, 27280   # 0x2ef0
        ST_LOCAL         R0, 212   # 0x2ef6
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2efa
        ADDI48           R0, R2, 27284   # 0x2efe
        ST_LOCAL         R0, 204   # 0x2f04
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f08
        ADDI48           R0, R2, 27288   # 0x2f0c
        ST_LOCAL         R0, 208   # 0x2f12
        ST_LOCAL         R1, 168   # 0x2f16
        ADDI48           R1, R2, 27316   # 0x2f1a
        ST_GLOBAL_IDX    R6, R7, R0, 0, 0   # 0x2f20
        MOVI             R0, 1   # 0x2f24
        ST_LOCAL         R1, 268   # 0x2f28
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f2c
        SHLI             R0, R4, 16   # 0x2f30
        ST_LOCAL         R4, 252   # 0x2f34
        SHRI             R4, R4, 16   # 0x2f38
        ST_LOCAL         R5, 248   # 0x2f3c
        ADD              R1, R0, R5, R0   # 0x2f40
        OR               R6, R0, R5, R0   # 0x2f44
        C_AND            R0, R5   # 0x2f48
        C_ANDN           R6, R1   # 0x2f4a
        C_OR             R0, R6   # 0x2f4c
        SHRI             R0, R0, 31   # 0x2f4e
        C_ADD            R0, R4   # 0x2f52
        ADDI48           R4, R2, 27352   # 0x2f54
        ST_LOCAL         R4, 228   # 0x2f5a
        ST_GLOBAL_IDX    R1, R7, R4, 0, 0   # 0x2f5e
        ADDI48           R1, R2, 27356   # 0x2f62
        MOVI             R4, 0   # 0x2f68
        ST_LOCAL         R1, 232   # 0x2f6c
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f70
        MOVI             R0, 105   # 0x2f74
        ST_LOCAL         R7, 172   # 0x2f78
        ST_LOCAL         R2, 176   # 0x2f7c
        ST_LOCAL         R3, 184   # 0x2f80
L2f84:  ANDI             R1, R0, 255   # 0x2f84
        ST_LOCAL         R4, 180   # 0x2f88
        MOVI48           R6, 2166136261   # 0x2f8c
        MOVI             R13, 0   # 0x2f92
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x2f96
        MOVI             R9, 128   # 0x2f9a
        BRA_PRED         0, L2ff6   # 0x2f9e
        LD_LOCAL         R1, 168   # 0x2fa2
        MOVI             R5, 0   # 0x2fa6
        C_ADDI           R1, 1   # 0x2faa
L2fac:  ADD              R8, R1, R5, R0   # 0x2fac
        ADDI             R13, R5, 1   # 0x2fb0
        ANDI             R0, R0, 255   # 0x2fb4
        SUB              R5, R12, R8, R0   # 0x2fb8
        SHR              R4, R11, R8, R0   # 0x2fbc
        C_XOR            R0, R6   # 0x2fc0
        SHL              R5, R9, R5, R0   # 0x2fc2
        MUL_LO           R6, R0, R10, R0   # 0x2fc6
        SZ_GLOBAL_LD_U8  R0, R3, R8, 0, 0   # 0x2fca
        OR               R14, R4, R5, R0   # 0x2fce
        ADDI             R4, R8, -32   # 0x2fd2
        SETP_LT_U_NPI    P0, R0, R8, 32   # 0x2fd6
        SHR              R4, R9, R4, R0   # 0x2fda
        MOV_P            R4, 0, R14, R0, R0   # 0x2fde
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x2fe2
        MOV_P            R4, 0, R11, R0, R0   # 0x2fe6
        C_MOV            R5, R13   # 0x2fea
        C_ANDI           R4, 1   # 0x2fec
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2fee
        BRA_PRED         4, L2fac   # 0x2ff2
L2ff6:  C_MOV            R1, R7   # 0x2ff6
        LD_LOCAL         R4, 168   # 0x2ff8
        ST_LOCAL         R4, 168   # 0x2ffc
        C_MOV            R5, R13   # 0x3000
        CALL             R14, 124925   # 0x3002
        MOVI             R15, 2   # 0x3006
        LD_GLOBAL        R15, R15, 24   # 0x300a
        SRD              R3, 3   # 0x300e
        MOVI             R0, 24   # 0x3010
        MOVI             R12, 32   # 0x3014
        MOVI48           R11, 1090652232   # 0x3018
        C_ADD            R15, R3   # 0x301e
        LD_LOCAL         R3, 184   # 0x3020
        LD_LOCAL         R2, 176   # 0x3024
        LD_LOCAL         R7, 172   # 0x3028
        MOVI48           R10, 16777619   # 0x302c
        MADLO            R0, R1, R0, R2   # 0x3032
        MOVI             R1, 2   # 0x3036
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x303a
        LD_LOCAL         R4, 180   # 0x303e
        ADDI             R1, R4, 3   # 0x3042
        C_ADDI           R4, 1   # 0x3046
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x3048
        LD_LOCAL         R0, 168   # 0x304c
        C_ADD            R0, R13   # 0x3050
        ADDI             R1, R0, 1   # 0x3052
        SZ_GLOBAL_LD_U8  R0, R3, R1, 0, 0   # 0x3056
        ST_LOCAL         R1, 168   # 0x305a
        SETP_EQ_NPI      P0, R0, R1, 40   # 0x305e
        BRA_PRED         4, L2f84   # 0x3062
        MOVI             R0, 2   # 0x3066
        LD_GLOBAL        R0, R0, 28   # 0x306a
        LD_LOCAL         R1, 188   # 0x306e
        C_SHLI           R1, 2   # 0x3072
        ADDI48           R1, R1, 18604   # 0x3074
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x307a
        SHLI             R1, R3, 16   # 0x307e
        SHRI             R3, R3, 16   # 0x3082
        ADDI             R0, R0, 41   # 0x3086
        ADD              R5, R1, R0, R0   # 0x308a
        OR               R4, R1, R0, R0   # 0x308e
        C_AND            R0, R1   # 0x3092
        ADDI48           R1, R2, 27304   # 0x3094
        C_ANDN           R4, R5   # 0x309a
        ST_GLOBAL_IDX    R5, R7, R1, 0, 0   # 0x309c
        ADDI48           R1, R2, 27308   # 0x30a0
        C_OR             R0, R4   # 0x30a6
        SHRI             R0, R0, 31   # 0x30a8
        C_ADD            R0, R3   # 0x30ac
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x30ae
        ADDI48           R0, R2, 27344   # 0x30b2
        MOVI             R1, 0   # 0x30b8
        ST_GLOBAL_IDX    R1, R7, R0, 0, 0   # 0x30bc
        C_MOV            R1, R7   # 0x30c0
        CALL             R14, 125046   # 0x30c2
        MOVI             R15, 2   # 0x30c6
        LD_GLOBAL        R15, R15, 24   # 0x30ca
        SRD              R3, 3   # 0x30ce
        LD_LOCAL         R0, 176   # 0x30d0
        ADDI48           R1, R0, 27336   # 0x30d4
        LD_LOCAL         R0, 172   # 0x30da
        C_ADD            R15, R3   # 0x30de
        ST_LOCAL         R1, 180   # 0x30e0
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30e4
        LD_LOCAL         R1, 176   # 0x30e8
        ADDI48           R2, R1, 27328   # 0x30ec
        ST_LOCAL         R2, 168   # 0x30f2
        LD_LOCAL         R1, 172   # 0x30f6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x30fa
        LD_LOCAL         R0, 176   # 0x30fe
        ADDI48           R1, R0, 27340   # 0x3102
        LD_LOCAL         R0, 172   # 0x3108
        ST_LOCAL         R1, 184   # 0x310c
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3110
        LD_LOCAL         R1, 176   # 0x3114
        ADDI48           R2, R1, 27332   # 0x3118
        LD_LOCAL         R1, 172   # 0x311e
        ST_LOCAL         R2, 188   # 0x3122
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3126
        LD_LOCAL         R1, 172   # 0x312a
        LD_LOCAL         R2, 176   # 0x312e
        CALL             R14, 124990   # 0x3132
        MOVI             R15, 2   # 0x3136
        LD_GLOBAL        R15, R15, 24   # 0x313a
        SRD              R3, 3   # 0x313e
        LD_LOCAL         R5, 168   # 0x3140
        LD_LOCAL         R6, 176   # 0x3144
        LD_LOCAL         R14, 172   # 0x3148
        C_ADD            R15, R3   # 0x314c
L314e:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x314e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3152
        BRA_PRED         0, L37f2   # 0x3156
        LD_LOCAL         R1, 192   # 0x315a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x315e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3162
        BRA_PRED         0, L37f2   # 0x3166
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x316a
        BRA_PRED         4, L31c2   # 0x316e
        LD_LOCAL         R0, 180   # 0x3172
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3176
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x317a
        LD_LOCAL         R0, 184   # 0x317e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3182
        LD_LOCAL         R1, 188   # 0x3186
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x318a
        C_MOV            R1, R14   # 0x318e
        C_MOV            R2, R6   # 0x3190
        CALL             R14, 124942   # 0x3192
        MOVI             R15, 2   # 0x3196
        LD_GLOBAL        R15, R15, 24   # 0x319a
        SRD              R3, 3   # 0x319e
        LD_LOCAL         R4, 188   # 0x31a0
        LD_LOCAL         R5, 168   # 0x31a4
        LD_LOCAL         R6, 176   # 0x31a8
        LD_LOCAL         R14, 172   # 0x31ac
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31b0
        C_ADD            R15, R3   # 0x31b4
        SETP_NE_NPI      P0, R0, R0, 2   # 0x31b6
        BRA_PRED         4, L31da   # 0x31ba
        BRA              L37e4   # 0x31be
L31c2:  LD_LOCAL         R1, 192   # 0x31c2
        MOVI             R2, 1   # 0x31c6
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x31ca
        LD_LOCAL         R4, 188   # 0x31ce
        SETP_NE_NPI      P0, R0, R0, 2   # 0x31d2
        BRA_PRED         0, L37e4   # 0x31d6
L31da:  LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x31da
        MOVI             R1, 24   # 0x31de
        MADLO            R1, R0, R1, R6   # 0x31e2
        LD_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x31e6
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x31ea
        BRA_PRED         0, L3210   # 0x31ee
        SETP_NE_NPI      P0, R0, R2, 3   # 0x31f2
        BRA_PRED         0, L37e4   # 0x31f6
        LD_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x31fa
        SHLI             R0, R7, 2   # 0x31fe
        C_ADD            R0, R6   # 0x3202
        ADDI48           R0, R0, 20612   # 0x3204
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x320a
        C_BRA            L3266   # 0x320e
L3210:  LD_LOCAL         R2, 212   # 0x3210
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x3214
        MOVI             R2, 63   # 0x3218
        SETP_LT_NP       P0, R0, R2, R7   # 0x321c
        BRA_PRED         0, L37e4   # 0x3220
        LD_LOCAL         R3, 212   # 0x3224
        ADDI             R2, R7, 1   # 0x3228
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x322c
        MOVI             R2, 3   # 0x3230
        ST_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x3234
        ST_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x3238
        C_MOV            R1, R7   # 0x323c
        C_SHLI           R1, 2   # 0x323e
        C_ADD            R1, R6   # 0x3240
        ADDI48           R2, R1, 20356   # 0x3242
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3248
        ADDI48           R2, R1, 20612   # 0x324c
        ADDI48           R1, R1, 20868   # 0x3252
        MOVI48           R0, 4294967295   # 0x3258
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x325e
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3262
L3266:  MOVI48           R1, 4294967295   # 0x3266
        SETP_LT_NP       P0, R0, R1, R0   # 0x326c
        BRA_PRED         0, L37e4   # 0x3270
        ST_LOCAL         R7, 216   # 0x3274
        LD_LOCAL         R0, 180   # 0x3278
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x327c
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3280
        LD_LOCAL         R0, 184   # 0x3284
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3288
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x328c
        C_MOV            R1, R14   # 0x3290
        C_MOV            R2, R6   # 0x3292
        CALL             R14, 124813   # 0x3294
        MOVI             R15, 2   # 0x3298
        LD_GLOBAL        R15, R15, 24   # 0x329c
        SRD              R3, 3   # 0x32a0
        LD_LOCAL         R10, 168   # 0x32a2
        LD_LOCAL         R14, 172   # 0x32a6
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32aa
        C_ADD            R15, R3   # 0x32ae
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x32b0
        BRA_PRED         4, L32f8   # 0x32b4
        LD_LOCAL         R0, 180   # 0x32b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32bc
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32c0
        LD_LOCAL         R0, 184   # 0x32c4
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32c8
        LD_LOCAL         R1, 188   # 0x32cc
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32d0
        C_MOV            R1, R14   # 0x32d4
        LD_LOCAL         R2, 176   # 0x32d6
        CALL             R14, 124778   # 0x32da
        MOVI             R15, 2   # 0x32de
        LD_GLOBAL        R15, R15, 24   # 0x32e2
        SRD              R3, 3   # 0x32e6
        LD_LOCAL         R10, 168   # 0x32e8
        LD_LOCAL         R14, 172   # 0x32ec
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32f0
        C_ADD            R15, R3   # 0x32f4
        C_BRA            L3306   # 0x32f6
L32f8:  LD_LOCAL         R2, 192   # 0x32f8
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x32fc
        C_ADDI           R1, 1   # 0x3300
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3302
L3306:  LD_LOCAL         R1, 208   # 0x3306
        MOVI             R2, 1   # 0x330a
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x330e
        MOVI             R1, 0   # 0x3312
        LD_LOCAL         R6, 176   # 0x3316
        ADDI48           R2, R6, 27296   # 0x331a
        ST_LOCAL         R2, 196   # 0x3320
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3324
        ADDI48           R2, R6, 27292   # 0x3328
        ST_LOCAL         R2, 200   # 0x332e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3332
        LD_LOCAL         R1, 204   # 0x3336
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x333a
        ST_LOCAL         R1, 220   # 0x333e
        SETP_NE_NPI      P0, R0, R0, 3   # 0x3342
        LD_LOCAL         R1, 180   # 0x3346
        LD_LOCAL         R2, 184   # 0x334a
        LD_LOCAL         R3, 188   # 0x334e
        BRA_PRED         0, L3520   # 0x3352
L3356:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3356
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x335a
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x335e
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3362
        C_MOV            R1, R14   # 0x3366
        C_MOV            R2, R6   # 0x3368
        CALL             R14, 124706   # 0x336a
        MOVI             R15, 2   # 0x336e
        LD_GLOBAL        R15, R15, 24   # 0x3372
        SRD              R3, 3   # 0x3376
        LD_LOCAL         R10, 168   # 0x3378
        LD_LOCAL         R14, 172   # 0x337c
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3380
        C_ADD            R15, R3   # 0x3384
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x3386
        BRA_PRED         4, L352a   # 0x338a
        LD_LOCAL         R9, 188   # 0x338e
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x3392
        LD_LOCAL         R2, 200   # 0x3396
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x339a
        ADDI             R1, R0, 1   # 0x339e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33a2
        MOVI             R2, 24   # 0x33a6
        LD_LOCAL         R6, 176   # 0x33aa
        MADLO            R7, R3, R2, R6   # 0x33ae
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x33b2
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x33b6
        C_MOV            R2, R6   # 0x33ba
        BRA_PRED         0, L33f0   # 0x33bc
        SETP_NE_NPI      P0, R0, R4, 4   # 0x33c0
        BRA_PRED         0, L33dc   # 0x33c4
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x33c8
        LD_LOCAL         R6, 208   # 0x33cc
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x33d0
        SETP_NE_NP       P0, R0, R5, R6   # 0x33d4
        BRA_PRED         4, L33f0   # 0x33d8
L33dc:  LD_LOCAL         R5, 204   # 0x33dc
        MOVI             R6, 256   # 0x33e0
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x33e4
        SETP_LT_NP       P0, R0, R5, R6   # 0x33e8
        BRA_PRED         0, L3400   # 0x33ec
L33f0:  LD_LOCAL         R3, 192   # 0x33f0
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x33f4
        C_ADDI           R4, 1   # 0x33f8
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x33fa
        C_BRA            L3458   # 0x33fe
L3400:  LD_LOCAL         R8, 204   # 0x3400
        ADDI             R6, R5, 1   # 0x3404
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x3408
        C_SHLI           R5, 4   # 0x340c
        C_ADD            R5, R2   # 0x340e
        ADDI48           R6, R5, 12288   # 0x3410
        ST_GLOBAL_IDX    R3, R14, R6, 0, 0   # 0x3416
        ADDI48           R3, R5, 12292   # 0x341a
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3420
        ADDI48           R4, R5, 12296   # 0x3424
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x342a
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x342e
        ADDI48           R4, R5, 12300   # 0x3432
        LD_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x3438
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x343c
        MOVI             R3, 4   # 0x3440
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x3444
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x3448
        LD_LOCAL         R3, 208   # 0x344c
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3450
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x3454
L3458:  LD_LOCAL         R3, 196   # 0x3458
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x345c
        SETP_LT_NP       P0, R0, R0, R3   # 0x3460
        LD_LOCAL         R4, 184   # 0x3464
        BRA_PRED         0, L3474   # 0x3468
        LD_LOCAL         R3, 196   # 0x346c
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x3470
L3474:  MOVI             R1, 255   # 0x3474
        SETP_LT_NP       P0, R0, R0, R1   # 0x3478
        LD_LOCAL         R3, 180   # 0x347c
        BRA_PRED         0, L3492   # 0x3480
        LD_LOCAL         R1, 192   # 0x3484
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3488
        C_ADDI           R0, 1   # 0x348c
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x348e
L3492:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3492
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3496
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x349a
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x349e
        C_MOV            R1, R14   # 0x34a2
        CALL             R14, 124549   # 0x34a4
        MOVI             R15, 2   # 0x34a8
        LD_GLOBAL        R15, R15, 24   # 0x34ac
        SRD              R3, 3   # 0x34b0
        LD_LOCAL         R4, 184   # 0x34b2
        C_ADD            R15, R3   # 0x34b6
        LD_LOCAL         R3, 188   # 0x34b8
        LD_LOCAL         R10, 168   # 0x34bc
        LD_LOCAL         R6, 176   # 0x34c0
        LD_LOCAL         R14, 172   # 0x34c4
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34c8
        SETP_NE_NPI      P0, R0, R0, 14   # 0x34cc
        LD_LOCAL         R1, 180   # 0x34d0
        BRA_PRED         0, L3520   # 0x34d4
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34d8
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34dc
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x34e0
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34e4
        C_MOV            R1, R14   # 0x34e8
        C_MOV            R2, R6   # 0x34ea
        CALL             R14, 124513   # 0x34ec
        MOVI             R15, 2   # 0x34f0
        LD_GLOBAL        R15, R15, 24   # 0x34f4
        SRD              R3, 3   # 0x34f8
        LD_LOCAL         R2, 184   # 0x34fa
        C_ADD            R15, R3   # 0x34fe
        LD_LOCAL         R3, 188   # 0x3500
        LD_LOCAL         R10, 168   # 0x3504
        LD_LOCAL         R6, 176   # 0x3508
        LD_LOCAL         R14, 172   # 0x350c
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3510
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x3514
        LD_LOCAL         R1, 180   # 0x3518
        BRA_PRED         0, L3356   # 0x351c
L3520:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x3520
        BRA_PRED         4, L3582   # 0x3524
        C_BRA            L3548   # 0x3528
L352a:  LD_LOCAL         R2, 192   # 0x352a
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x352e
        C_ADDI           R1, 1   # 0x3532
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3534
        LD_LOCAL         R6, 176   # 0x3538
        LD_LOCAL         R3, 188   # 0x353c
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x3540
        BRA_PRED         4, L3582   # 0x3544
L3548:  LD_LOCAL         R0, 180   # 0x3548
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x354c
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3550
        LD_LOCAL         R0, 184   # 0x3554
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3558
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x355c
        C_MOV            R1, R14   # 0x3560
        C_MOV            R2, R6   # 0x3562
        CALL             R14, 124453   # 0x3564
        MOVI             R15, 2   # 0x3568
        LD_GLOBAL        R15, R15, 24   # 0x356c
        SRD              R3, 3   # 0x3570
        LD_LOCAL         R10, 168   # 0x3572
        LD_LOCAL         R6, 176   # 0x3576
        LD_LOCAL         R14, 172   # 0x357a
        C_ADD            R15, R3   # 0x357e
        C_BRA            L3590   # 0x3580
L3582:  LD_LOCAL         R1, 192   # 0x3582
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3586
        C_ADDI           R0, 1   # 0x358a
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x358c
L3590:  LD_LOCAL         R7, 224   # 0x3590
        LD_LOCAL         R8, 228   # 0x3594
        LD_LOCAL         R9, 232   # 0x3598
        LD_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x359c
        LD_LOCAL         R1, 216   # 0x35a0
        C_SHLI           R1, 2   # 0x35a4
        C_ADD            R1, R6   # 0x35a6
        ADDI48           R2, R1, 20612   # 0x35a8
        ADDI48           R1, R1, 20868   # 0x35ae
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x35b4
        LD_LOCAL         R0, 200   # 0x35b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x35bc
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35c0
        MOVI             R0, 4093   # 0x35c4
        LD_GLOBAL_IDX    R3, R14, R7, 0, 0   # 0x35c8
        SETP_LT_NP       P0, R0, R0, R3   # 0x35cc
        BRA_PRED         0, L37e4   # 0x35d0
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x35d4
        LD_GLOBAL_IDX    R1, R14, R9, 0, 0   # 0x35d8
        MOVI             R5, 65535   # 0x35dc
        SHRI             R2, R0, 16   # 0x35e0
        SHLI             R1, R1, 16   # 0x35e4
        C_AND            R0, R5   # 0x35e8
        C_OR             R1, R2   # 0x35ea
        C_ADD            R0, R3   # 0x35ec
        MOVI             R2, 12   # 0x35ee
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x35f2
        MOVI             R2, 4094   # 0x35f6
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x35fa
        ADDI             R0, R1, 1   # 0x35fe
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x3602
        SETP_LT_NP       P0, R0, R2, R1   # 0x3606
        BRA_PRED         0, L363a   # 0x360a
        LD_LOCAL         R1, 200   # 0x360e
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3612
        LD_GLOBAL_IDX    R2, R14, R8, 0, 0   # 0x3616
        LD_GLOBAL_IDX    R4, R14, R9, 0, 0   # 0x361a
        SHRI             R5, R2, 16   # 0x361e
        SHLI             R4, R4, 16   # 0x3622
        C_OR             R4, R5   # 0x3626
        MOVI             R5, 65535   # 0x3628
        C_AND            R2, R5   # 0x362c
        C_ADD            R0, R2   # 0x362e
        SZ_GLOBAL_ST_8   R1, R4, R0, 0, 0   # 0x3630
        LD_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x3634
        C_BRA            L3648   # 0x3638
L363a:  LD_LOCAL         R2, 192   # 0x363a
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x363e
        C_ADDI           R1, 1   # 0x3642
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3644
L3648:  ADDI             R1, R0, 1   # 0x3648
        MOVI             R2, 4094   # 0x364c
        ST_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x3650
        SETP_LT_NP       P0, R0, R2, R0   # 0x3654
        BRA_PRED         0, L3680   # 0x3658
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x365c
        LD_GLOBAL_IDX    R2, R14, R9, 0, 0   # 0x3660
        SHRI             R4, R0, 16   # 0x3664
        SHLI             R2, R2, 16   # 0x3668
        C_AND            R0, R5   # 0x366c
        C_OR             R2, R4   # 0x366e
        C_ADD            R0, R1   # 0x3670
        MOVI             R1, 0   # 0x3672
        SZ_GLOBAL_ST_8   R1, R2, R0, 0, 0   # 0x3676
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x367a
        C_BRA            L368e   # 0x367e
L3680:  LD_LOCAL         R2, 192   # 0x3680
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3684
        C_ADDI           R0, 1   # 0x3688
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x368a
L368e:  ADDI             R0, R1, 1   # 0x368e
        ST_GLOBAL_IDX    R0, R14, R7, 0, 0   # 0x3692
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3696
        SETP_NE_NPI      P0, R0, R0, 12   # 0x369a
        BRA_PRED         0, L37e4   # 0x369e
        LD_LOCAL         R0, 208   # 0x36a2
        MOVI             R1, 1   # 0x36a6
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36aa
        C_MOV            R1, R14   # 0x36ae
        C_MOV            R2, R6   # 0x36b0
        CALL             R14, 127512   # 0x36b2
        MOVI             R15, 2   # 0x36b6
        LD_GLOBAL        R15, R15, 24   # 0x36ba
        SRD              R3, 3   # 0x36be
        LD_LOCAL         R5, 168   # 0x36c0
        LD_LOCAL         R6, 176   # 0x36c4
        LD_LOCAL         R14, 172   # 0x36c8
        LD_LOCAL         R0, 204   # 0x36cc
        MOVI             R7, 24   # 0x36d0
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36d4
        LD_LOCAL         R8, 220   # 0x36d8
        C_ADD            R15, R3   # 0x36dc
        SETP_LE_NP       P0, R0, R1, R8   # 0x36de
        BRA_PRED         0, L37d4   # 0x36e2
        SUB              R0, R1, R8, R0   # 0x36e6
        C_ANDI           R0, 1   # 0x36ea
        SETP_NE_NPI      P0, R0, R0, 0   # 0x36ec
        C_MOV            R0, R1   # 0x36f0
        BRA_PRED         4, L3738   # 0x36f2
        ADDI             R0, R1, -1   # 0x36f6
        SHLI             R2, R0, 4   # 0x36fa
        C_ADD            R2, R6   # 0x36fe
        ADDI48           R3, R2, 12288   # 0x3700
        ADDI48           R4, R2, 12292   # 0x3706
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x370c
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3710
        MADLO            R3, R3, R7, R6   # 0x3714
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x3718
        ADDI48           R4, R2, 12296   # 0x371c
        ADDI48           R2, R2, 12300   # 0x3722
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3728
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x372c
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3730
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x3734
L3738:  ADDI             R2, R8, 1   # 0x3738
        SETP_EQ_NP       P0, R0, R1, R2   # 0x373c
        BRA_PRED         0, L37cc   # 0x3740
L3744:  SHLI             R1, R0, 4   # 0x3744
        ADDI             R0, R0, -2   # 0x3748
        C_ADD            R1, R6   # 0x374c
        ADDI48           R2, R1, 12272   # 0x374e
        ADDI48           R3, R1, 12276   # 0x3754
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x375a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x375e
        MADLO            R2, R2, R7, R6   # 0x3762
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x3766
        ADDI48           R3, R1, 12280   # 0x376a
        ADDI48           R1, R1, 12284   # 0x3770
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3776
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x377a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x377e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x3782
        SHLI             R1, R0, 4   # 0x3786
        C_ADD            R1, R6   # 0x378a
        ADDI48           R2, R1, 12288   # 0x378c
        ADDI48           R3, R1, 12292   # 0x3792
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3798
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x379c
        MADLO            R2, R2, R7, R6   # 0x37a0
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37a4
        ADDI48           R3, R1, 12296   # 0x37a8
        ADDI48           R1, R1, 12300   # 0x37ae
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37b4
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37b8
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37bc
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37c0
        SETP_LT_NP       P0, R0, R8, R0   # 0x37c4
        BRA_PRED         0, L3744   # 0x37c8
L37cc:  LD_LOCAL         R0, 204   # 0x37cc
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x37d0
L37d4:  LD_LOCAL         R0, 208   # 0x37d4
        MOVI             R1, 0   # 0x37d8
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x37dc
        BRA              L314e   # 0x37e0
L37e4:  LD_LOCAL         R1, 192   # 0x37e4
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x37e8
        C_ADDI           R0, 1   # 0x37ec
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x37ee
L37f2:  LD_LOCAL         R0, 272   # 0x37f2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x37f6
        SETP_LT_NPI      P0, R0, R0, 1   # 0x37fa
        LD_LOCAL         R8, 248   # 0x37fe
        LD_LOCAL         R9, 252   # 0x3802
        BRA_PRED         0, L3884   # 0x3806
        MOVI             R1, 0   # 0x380a
        MOVI             R2, 4094   # 0x380e
L3812:  SHLI             R3, R1, 2   # 0x3812
        C_ADD            R3, R6   # 0x3816
        ADDI48           R3, R3, 21124   # 0x3818
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x381e
        SETP_LT_NP       P0, R0, R2, R3   # 0x3822
        BRA_PRED         0, L3884   # 0x3826
        C_ADD            R3, R8   # 0x382a
        SZ_GLOBAL_LD_U8  R4, R9, R3, 0, 0   # 0x382c
        SZ_GLOBAL_LD_U8  R3, R9, R3, 0, 1   # 0x3830
        LD_LOCAL         R5, 212   # 0x3834
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3838
        SETP_LE_NP       P0, R0, R5, R4   # 0x383c
        BRA_PRED         0, L386c   # 0x3840
        C_SHLI           R4, 2   # 0x3844
        C_ADD            R4, R6   # 0x3846
        ADDI48           R5, R4, 20612   # 0x3848
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x384e
        SETP_LT_NPI      P0, R0, R5, 0   # 0x3852
        BRA_PRED         0, L386c   # 0x3856
        ADDI48           R4, R4, 20868   # 0x385a
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3860
        SETP_EQ_NP       P0, R0, R4, R3   # 0x3864
        BRA_PRED         0, L387a   # 0x3868
L386c:  LD_LOCAL         R4, 192   # 0x386c
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3870
        C_ADDI           R3, 1   # 0x3874
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3876
L387a:  C_ADDI           R1, 1   # 0x387a
        SETP_NE_NP       P0, R0, R0, R1   # 0x387c
        BRA_PRED         0, L3812   # 0x3880
L3884:  LD_LOCAL         R0, 224   # 0x3884
        MOVI             R2, 4096   # 0x3888
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x388c
        SETP_LT_NP       P0, R0, R0, R2   # 0x3890
        MOV_P            R2, 0, R0, R0, R0   # 0x3894
        SETP_LT_NPI      P0, R0, R0, 1   # 0x3898
        BRA_PRED         0, L38b8   # 0x389c
        ANDI             R1, R2, 3   # 0x38a0
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38a4
        BRA_PRED         4, L38c0   # 0x38a8
        MOVI48           R2, 2166136261   # 0x38ac
        MOVI             R3, 0   # 0x38b2
        C_BRA            L3910   # 0x38b6
L38b8:  MOVI48           R2, 2166136261   # 0x38b8
        C_BRA            L3938   # 0x38be
L38c0:  MOVI             R3, 8188   # 0x38c0
        AND              R4, R2, R3, R0   # 0x38c4
        MOVI48           R2, 2166136261   # 0x38c8
        MOVI             R3, 0   # 0x38ce
        MOVI48           R5, 16777619   # 0x38d2
L38d8:  ADD              R6, R3, R8, R0   # 0x38d8
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x38dc
        C_ADDI           R3, 4   # 0x38e0
        C_XOR            R2, R7   # 0x38e2
        ADDI             R7, R6, 1   # 0x38e4
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x38e8
        C_MUL_LO         R2, R5   # 0x38ec
        C_XOR            R2, R7   # 0x38ee
        ADDI             R7, R6, 2   # 0x38f0
        C_ADDI           R6, 3   # 0x38f4
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x38f6
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x38fa
        C_MUL_LO         R2, R5   # 0x38fe
        C_XOR            R2, R7   # 0x3900
        C_MUL_LO         R2, R5   # 0x3902
        C_XOR            R2, R6   # 0x3904
        SETP_EQ_NP       P0, R0, R4, R3   # 0x3906
        C_MUL_LO         R2, R5   # 0x390a
        BRA_PRED         4, L38d8   # 0x390c
L3910:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x3910
        BRA_PRED         0, L3938   # 0x3914
        MOVI48           R4, 16777619   # 0x3918
L391e:  ADD              R5, R8, R3, R0   # 0x391e
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x3922
        ADDI             R1, R1, -1   # 0x3926
        C_ADDI           R3, 1   # 0x392a
        C_XOR            R2, R5   # 0x392c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x392e
        C_MUL_LO         R2, R4   # 0x3932
        BRA_PRED         0, L391e   # 0x3934
L3938:  LD_LOCAL         R1, 240   # 0x3938
        LD_LOCAL         R3, 244   # 0x393c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x3940
        LD_LOCAL         R0, 260   # 0x3944
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3948
        ST_GLOBAL_IDX    R0, R1, R3, 0, 4   # 0x394c
        LD_LOCAL         R0, 264   # 0x3950
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3954
        ST_GLOBAL_IDX    R0, R1, R3, 0, 8   # 0x3958
        LD_LOCAL         R0, 192   # 0x395c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3960
        ST_GLOBAL_IDX    R0, R1, R3, 0, 12   # 0x3964
        ST_GLOBAL_IDX    R2, R1, R3, 0, 16   # 0x3968
        LD_LOCAL         R0, 212   # 0x396c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3970
        ST_GLOBAL_IDX    R0, R1, R3, 0, 20   # 0x3974
        LD_LOCAL         R0, 268   # 0x3978
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x397c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 24   # 0x3980
        LD_LOCAL         R0, 256   # 0x3984
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3988
        ST_GLOBAL_IDX    R0, R1, R3, 0, 28   # 0x398c
        LD_LOCAL         R14, 236   # 0x3990
        C_RET            224   # 0x3994
        MOVI             R15, 2   # 0x3996
        LD_GLOBAL        R15, R15, 24   # 0x399a
        MOVI             R0, 2   # 0x399e
        SRD              R14, 3   # 0x39a2
        LD_GLOBAL        R4, R0, 32   # 0x39a4
        LD_GLOBAL        R7, R0, 36   # 0x39a8
        LD_GLOBAL        R6, R0, 40   # 0x39ac
        LD_GLOBAL        R8, R0, 44   # 0x39b0
        LD_GLOBAL        R1, R0, 48   # 0x39b4
        LD_GLOBAL        R2, R0, 52   # 0x39b8
        LD_GLOBAL        R12, R0, 56   # 0x39bc
        SRD              R11, 0   # 0x39c0
        SHLI             R0, R11, 15   # 0x39c2
        MUL_LO           R5, R11, R12, R0   # 0x39c6
        ADD              R9, R2, R0, R0   # 0x39ca
        C_ADD            R15, R14   # 0x39ce
        SHLI             R3, R5, 12   # 0x39d0
        ST_LOCAL         R5, 276   # 0x39d4
        SHLI             R10, R5, 3   # 0x39d8
        SETP_LT_NPI      P0, R0, R12, 1   # 0x39dc
        ST_LOCAL         R4, 288   # 0x39e0
        ST_LOCAL         R6, 280   # 0x39e4
        ST_LOCAL         R1, 292   # 0x39e8
        ST_LOCAL         R9, 296   # 0x39ec
        ST_LOCAL         R11, 320   # 0x39f0
        ADD              R5, R7, R3, R0   # 0x39f4
        ST_LOCAL         R5, 316   # 0x39f8
        ST_LOCAL         R8, 328   # 0x39fc
        ST_LOCAL         R10, 332   # 0x3a00
        BRA_PRED         0, L3a66   # 0x3a04
        SRAI             R0, R11, 31   # 0x3a08
        SHRI             R0, R0, 29   # 0x3a0c
        C_ADD            R0, R11   # 0x3a10
        ANDI             R0, R0, -8   # 0x3a12
        SUB              R3, R11, R0, R0   # 0x3a16
        SHLI             R0, R10, 2   # 0x3a1a
        C_ADD            R0, R8   # 0x3a1e
        ST_GLOBAL        R0, R15, 4   # 0x3a20
        C_MOV            R2, R9   # 0x3a24
        LD_LOCAL         R5, 316   # 0x3a26
        LD_LOCAL         R6, 280   # 0x3a2a
        ST_LOCAL         R12, 284   # 0x3a2e
        CALL             R14, 129509   # 0x3a32
        MOVI             R15, 2   # 0x3a36
        LD_GLOBAL        R15, R15, 24   # 0x3a3a
        SRD              R3, 3   # 0x3a3e
        LD_LOCAL         R12, 284   # 0x3a40
        LD_LOCAL         R5, 316   # 0x3a44
        LD_LOCAL         R11, 320   # 0x3a48
        LD_LOCAL         R10, 332   # 0x3a4c
        LD_LOCAL         R9, 296   # 0x3a50
        LD_LOCAL         R8, 328   # 0x3a54
        LD_LOCAL         R1, 292   # 0x3a58
        LD_LOCAL         R6, 280   # 0x3a5c
        LD_LOCAL         R4, 288   # 0x3a60
        C_ADD            R15, R3   # 0x3a64
L3a66:  SETP_LT_NPI      P0, R0, R12, 2   # 0x3a66
        BRA_PRED         0, L3be6   # 0x3a6a
        ADDI             R0, R12, -1   # 0x3a6e
        MOVI             R10, 1   # 0x3a72
        ANDI             R2, R0, 1   # 0x3a76
        ST_LOCAL         R2, 336   # 0x3a7a
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x3a7e
        BRA_PRED         0, L3b96   # 0x3a82
        LD_LOCAL         R3, 276   # 0x3a86
        LD_LOCAL         R2, 328   # 0x3a8a
        ANDI             R0, R0, -2   # 0x3a8e
        C_NEG            R0, R0   # 0x3a92
        ST_LOCAL         R0, 324   # 0x3a94
        MOVI             R0, 0   # 0x3a98
        ST_LOCAL         R0, 276   # 0x3a9c
        C_SHLI           R3, 5   # 0x3aa0
        C_ADD            R2, R3   # 0x3aa2
        MOVI             R3, 16   # 0x3aa4
        ADDI             R2, R2, 64   # 0x3aa8
L3aac:  ST_LOCAL         R3, 304   # 0x3aac
        ADD              R3, R11, R10, R0   # 0x3ab0
        ST_LOCAL         R2, 284   # 0x3ab4
        ST_LOCAL         R10, 300   # 0x3ab8
        SRAI             R0, R3, 31   # 0x3abc
        ST_LOCAL         R3, 312   # 0x3ac0
        SHRI             R0, R0, 29   # 0x3ac4
        C_ADD            R0, R3   # 0x3ac8
        ANDI             R0, R0, -8   # 0x3aca
        C_SUB            R3, R0   # 0x3ace
        LD_LOCAL         R0, 276   # 0x3ad0
        ST_LOCAL         R0, 276   # 0x3ad4
        C_ADD            R0, R5   # 0x3ad8
        ST_LOCAL         R0, 308   # 0x3ada
        ADDI48           R5, R0, 4096   # 0x3ade
        ADDI             R0, R2, -32   # 0x3ae4
        ST_GLOBAL        R0, R15, 4   # 0x3ae8
        C_MOV            R2, R9   # 0x3aec
        LD_LOCAL         R6, 280   # 0x3aee
        CALL             R14, 129413   # 0x3af2
        MOVI             R15, 2   # 0x3af6
        LD_GLOBAL        R15, R15, 24   # 0x3afa
        SRD              R3, 3   # 0x3afe
        LD_LOCAL         R0, 312   # 0x3b00
        LD_LOCAL         R2, 308   # 0x3b04
        C_ADDI           R0, 1   # 0x3b08
        C_ADD            R15, R3   # 0x3b0a
        ADDI48           R5, R2, 8192   # 0x3b0c
        SRAI             R1, R0, 31   # 0x3b12
        SHRI             R1, R1, 29   # 0x3b16
        C_ADD            R1, R0   # 0x3b1a
        ANDI             R1, R1, -8   # 0x3b1c
        SUB              R3, R0, R1, R0   # 0x3b20
        LD_LOCAL         R0, 276   # 0x3b24
        ADDI48           R0, R0, 8192   # 0x3b28
        ST_LOCAL         R0, 276   # 0x3b2e
        LD_LOCAL         R0, 284   # 0x3b32
        ST_GLOBAL        R0, R15, 4   # 0x3b36
        LD_LOCAL         R1, 292   # 0x3b3a
        LD_LOCAL         R2, 296   # 0x3b3e
        LD_LOCAL         R4, 288   # 0x3b42
        LD_LOCAL         R6, 280   # 0x3b46
        CALL             R14, 129369   # 0x3b4a
        MOVI             R15, 2   # 0x3b4e
        LD_GLOBAL        R15, R15, 24   # 0x3b52
        SRD              R3, 3   # 0x3b56
        C_ADD            R15, R3   # 0x3b58
        LD_LOCAL         R3, 304   # 0x3b5a
        LD_LOCAL         R2, 284   # 0x3b5e
        LD_LOCAL         R10, 300   # 0x3b62
        LD_LOCAL         R5, 316   # 0x3b66
        LD_LOCAL         R11, 320   # 0x3b6a
        LD_LOCAL         R9, 296   # 0x3b6e
        LD_LOCAL         R1, 292   # 0x3b72
        LD_LOCAL         R6, 280   # 0x3b76
        LD_LOCAL         R4, 288   # 0x3b7a
        LD_LOCAL         R0, 324   # 0x3b7e
        C_ADDI           R10, 2   # 0x3b82
        ADDI             R2, R2, 64   # 0x3b84
        ADDI             R3, R3, 16   # 0x3b88
        C_ADD            R0, R10   # 0x3b8c
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3b8e
        BRA_PRED         0, L3aac   # 0x3b92
L3b96:  LD_LOCAL         R0, 336   # 0x3b96
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3b9a
        LD_LOCAL         R7, 328   # 0x3b9e
        LD_LOCAL         R8, 332   # 0x3ba2
        BRA_PRED         0, L3be6   # 0x3ba6
        ADD              R0, R10, R11, R0   # 0x3baa
        C_SHLI           R8, 2   # 0x3bae
        SRAI             R2, R0, 31   # 0x3bb0
        SHRI             R2, R2, 29   # 0x3bb4
        C_ADD            R2, R0   # 0x3bb8
        ANDI             R2, R2, -8   # 0x3bba
        SUB              R3, R0, R2, R0   # 0x3bbe
        SHLI             R0, R10, 12   # 0x3bc2
        C_SHLI           R10, 5   # 0x3bc6
        C_ADD            R5, R0   # 0x3bc8
        ADD              R0, R7, R8, R0   # 0x3bca
        C_ADD            R0, R10   # 0x3bce
        ST_GLOBAL        R0, R15, 4   # 0x3bd0
        C_MOV            R2, R9   # 0x3bd4
        CALL             R14, 129299   # 0x3bd6
        MOVI             R15, 2   # 0x3bda
        LD_GLOBAL        R15, R15, 24   # 0x3bde
        SRD              R3, 3   # 0x3be2
        C_ADD            R15, R3   # 0x3be4
L3be6:  C_EXIT           0   # 0x3be6

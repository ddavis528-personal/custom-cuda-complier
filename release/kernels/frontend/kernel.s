# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x39ca.
        C_MOV            R0, R1   # 0x0000
        ADDI48           R7, R2, 23176   # 0x0002
        ANDI             R1, R6, 511   # 0x0008
        MOVI             R15, 24   # 0x000c
L0010:  MADLO            R9, R1, R15, R2   # 0x0010
        LD_GLOBAL_IDX    R10, R0, R9, 0, 12   # 0x0014
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x0018
        BRA_PRED         0, L0072   # 0x001c
        LD_GLOBAL_IDX    R10, R0, R9, 0, 0   # 0x0020
        SETP_NE_NP       P0, R0, R10, R6   # 0x0024
        BRA_PRED         0, L0088   # 0x0028
        LD_GLOBAL_IDX    R10, R0, R9, 0, 8   # 0x002c
        SETP_NE_NP       P0, R0, R10, R5   # 0x0030
        BRA_PRED         0, L0088   # 0x0034
        LD_GLOBAL_IDX    R9, R0, R9, 0, 4   # 0x0038
        SETP_LT_NPI      P0, R0, R5, 1   # 0x003c
        BRA_PRED         0, L0078   # 0x0040
        ADD              R10, R7, R9, R0   # 0x0044
        MOVI             R9, 0   # 0x0048
L004c:  ADD              R11, R4, R9, R0   # 0x004c
        SZ_GLOBAL_LD_U8  R11, R3, R11, 0, 0   # 0x0050
        ADD              R12, R10, R9, R0   # 0x0054
        SZ_GLOBAL_LD_U8  R12, R0, R12, 0, 0   # 0x0058
        SETP_NE_NP       P0, R0, R12, R11   # 0x005c
        BRA_PRED         0, L007c   # 0x0060
        C_ADDI           R9, 1   # 0x0064
        SETP_NE_NP       P0, R0, R5, R9   # 0x0066
        BRA_PRED         0, L004c   # 0x006a
        C_MOV            R9, R5   # 0x006e
        C_BRA            L007c   # 0x0070
L0072:  MOVI             R9, 2   # 0x0072
        C_BRA            L0096   # 0x0076
L0078:  MOVI             R9, 0   # 0x0078
L007c:  SETP_EQ_NP       P0, R0, R9, R5   # 0x007c
        MOVI             R9, 1   # 0x0080
        BRA_PRED         0, L0094   # 0x0084
L0088:  MOVI             R9, 0   # 0x0088
        C_ADDI           R1, 1   # 0x008c
        ANDI             R1, R1, 511   # 0x008e
        C_BRA            L0096   # 0x0092
L0094:  C_MOV            R8, R1   # 0x0094
L0096:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x0096
        BRA_PRED         0, L0010   # 0x009a
        SETP_NE_NPI      P0, R0, R9, 2   # 0x009e
        BRA_PRED         0, L00e2   # 0x00a2
        ADDI48           R15, R2, 27276   # 0x00a6
        LD_GLOBAL_IDX    R8, R0, R15, 0, 0   # 0x00ac
        MOVI             R7, 383   # 0x00b0
        SETP_LT_NP       P0, R0, R7, R8   # 0x00b4
        BRA_PRED         0, L00d6   # 0x00b8
        ADDI48           R7, R2, 27272   # 0x00bc
        LD_GLOBAL_IDX    R9, R0, R7, 0, 0   # 0x00c2
        ADD              R10, R9, R5, R0   # 0x00c6
        MOVI             R11, 4097   # 0x00ca
        SETP_LT_NP       P0, R0, R10, R11   # 0x00ce
        BRA_PRED         0, L00e6   # 0x00d2
L00d6:  MOVI             R1, 0   # 0x00d6
        ADDI48           R15, R2, 27324   # 0x00da
        C_BRA            L01a2   # 0x00e0
L00e2:  C_MOV            R1, R8   # 0x00e2
        C_RET            224   # 0x00e4
L00e6:  MOVI             R10, 24   # 0x00e6
        MADLO            R10, R1, R10, R2   # 0x00ea
        ST_GLOBAL_IDX    R6, R0, R10, 0, 0   # 0x00ee
        MOVI             R6, 0   # 0x00f2
        ST_GLOBAL_IDX    R6, R0, R10, 0, 20   # 0x00f6
        ST_GLOBAL_IDX    R6, R0, R10, 0, 16   # 0x00fa
        MOVI             R6, 1   # 0x00fe
        ST_GLOBAL_IDX    R6, R0, R10, 0, 12   # 0x0102
        ST_GLOBAL_IDX    R9, R0, R10, 0, 4   # 0x0106
        ST_GLOBAL_IDX    R5, R0, R10, 0, 8   # 0x010a
        SETP_LT_NPI      P0, R0, R5, 1   # 0x010e
        BRA_PRED         0, L01a6   # 0x0112
        MOVI             R6, 0   # 0x0116
        ANDI             R8, R5, 1   # 0x011a
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x011e
        BRA_PRED         0, L0176   # 0x0122
        MOVI48           R15, 2147483646   # 0x0126
        C_AND            R5, R15   # 0x012c
L012e:  ADD              R15, R6, R4, R0   # 0x012e
        SZ_GLOBAL_LD_U8  R9, R3, R15, 0, 0   # 0x0132
        LD_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x0136
        ADDI             R11, R10, 1   # 0x013a
        ST_GLOBAL_IDX    R11, R0, R7, 0, 0   # 0x013e
        C_ADD            R10, R2   # 0x0142
        ADDI48           R10, R10, 23176   # 0x0144
        SZ_GLOBAL_ST_8   R9, R0, R10, 0, 0   # 0x014a
        C_ADDI           R15, 1   # 0x014e
        SZ_GLOBAL_LD_U8  R15, R3, R15, 0, 0   # 0x0150
        LD_GLOBAL_IDX    R9, R0, R7, 0, 0   # 0x0154
        ADDI             R10, R9, 1   # 0x0158
        ST_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x015c
        C_ADD            R9, R2   # 0x0160
        ADDI48           R9, R9, 23176   # 0x0162
        SZ_GLOBAL_ST_8   R15, R0, R9, 0, 0   # 0x0168
        C_ADDI           R6, 2   # 0x016c
        SETP_NE_NP       P0, R0, R5, R6   # 0x016e
        BRA_PRED         0, L012e   # 0x0172
L0176:  ADDI48           R15, R2, 27276   # 0x0176
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x017c
        BRA_PRED         0, L01a2   # 0x0180
        C_ADD            R4, R6   # 0x0184
        SZ_GLOBAL_LD_U8  R3, R3, R4, 0, 0   # 0x0186
        LD_GLOBAL_IDX    R4, R0, R7, 0, 0   # 0x018a
        ADDI             R5, R4, 1   # 0x018e
        ST_GLOBAL_IDX    R5, R0, R7, 0, 0   # 0x0192
        C_ADD            R2, R4   # 0x0196
        ADDI48           R2, R2, 23176   # 0x0198
        SZ_GLOBAL_ST_8   R3, R0, R2, 0, 0   # 0x019e
L01a2:  LD_GLOBAL_IDX    R8, R0, R15, 0, 0   # 0x01a2
L01a6:  ADDI             R2, R8, 1   # 0x01a6
        ST_GLOBAL_IDX    R2, R0, R15, 0, 0   # 0x01aa
        C_RET            224   # 0x01ae
        ADDI48           R0, R2, 27308   # 0x01b0
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x01b6
        SHLI             R0, R0, 16   # 0x01ba
        ADDI48           R3, R2, 27304   # 0x01be
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x01c4
        SHRI             R3, R4, 16   # 0x01c8
        C_OR             R3, R0   # 0x01cc
        ADDI48           R8, R2, 27344   # 0x01ce
        LD_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x01d4
        MOVI             R0, 65535   # 0x01d8
        AND              R10, R4, R0, R0   # 0x01dc
        PMOV_IMM         P0, 0   # 0x01e0
        MOVI             R0, 12   # 0x01e6
        ADDI48           R4, R2, 27316   # 0x01ea
        PMOV_IMM         P1, 4294967295   # 0x01f0
L01f6:  ADD              R7, R10, R13, R0   # 0x01f6
        SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 0   # 0x01fa
        SETP_LT_NP       P2, R0, R0, R6   # 0x01fe
        BRA_PRED         6, L0220   # 0x0202
        SETP_EQ_NPI      P2, R0, R6, 13   # 0x0206
        BRA_PRED         2, L023a   # 0x020a
        SETP_EQ_NPI      P2, R0, R6, 47   # 0x020e
        BRA_PRED         2, L023e   # 0x0212
        SETP_NE_NPI      P2, R0, R6, 32   # 0x0216
        BRA_PRED         6, L023a   # 0x021a
        C_BRA            L024a   # 0x021e
L0220:  SETP_EQ_NPI      P2, R0, R6, 9   # 0x0220
        BRA_PRED         2, L023a   # 0x0224
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x0228
        BRA_PRED         6, L024a   # 0x022c
        LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0230
        C_ADDI           R6, 1   # 0x0234
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0236
L023a:  C_ADDI           R13, 1   # 0x023a
        C_BRA            L0270   # 0x023c
L023e:  SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 1   # 0x023e
        SETP_NE_NPI      P2, R0, R6, 47   # 0x0242
        BRA_PRED         6, L0252   # 0x0246
L024a:  POR              P2, 0, 0   # 0x024a
        BRA_PRED         2, L01f6   # 0x024c
        C_BRA            L0276   # 0x0250
L0252:  C_ADDI           R13, 2   # 0x0252
L0254:  ADD              R6, R10, R13, R0   # 0x0254
        SZ_GLOBAL_LD_U8  R6, R3, R6, 0, 0   # 0x0258
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x025c
        BRA_PRED         2, L0270   # 0x0260
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x0264
        BRA_PRED         2, L0270   # 0x0268
        C_ADDI           R13, 1   # 0x026c
        C_BRA            L0254   # 0x026e
L0270:  POR              P2, 1, 1   # 0x0270
        BRA_PRED         2, L01f6   # 0x0272
L0276:  ADD              R4, R10, R13, R0   # 0x0276
        SZ_GLOBAL_LD_U8  R7, R3, R4, 0, 0   # 0x027a
        MOVI             R0, 0   # 0x027e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0282
        BRA_PRED         0, L031e   # 0x0286
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x028a
        BRA_PRED         0, L0326   # 0x028e
        SHLI             R6, R7, 24   # 0x0292
        SRAI             R6, R6, 24   # 0x0296
        ORI              R15, R6, 32   # 0x029a
        ADDI             R15, R15, -123   # 0x029e
        SETP_LT_U_NPI    P0, R0, R15, -26   # 0x02a2
        BRA_PRED         4, L0326   # 0x02a6
        ADDI             R15, R6, -58   # 0x02aa
        SETP_LT_U_NPI    P0, R0, R15, -10   # 0x02ae
        BRA_PRED         4, L03dc   # 0x02b2
        ADDI             R4, R13, 1   # 0x02b6
        ADD              R5, R10, R4, R0   # 0x02ba
        SZ_GLOBAL_LD_U8  R5, R3, R5, 0, 0   # 0x02be
        MOVI             R3, 46   # 0x02c2
        SETP_LT_NP       P0, R0, R3, R7   # 0x02c6
        MOVI             R3, 19   # 0x02ca
        BRA_PRED         4, L047c   # 0x02ce
        MOVI             R6, 93   # 0x02d2
        SETP_LT_NP       P0, R0, R6, R7   # 0x02d6
        BRA_PRED         0, L04b6   # 0x02da
        MOVI             R6, 59   # 0x02de
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e2
        BRA_PRED         4, L053c   # 0x02e6
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02ea
        BRA_PRED         0, L05ce   # 0x02ee
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f2
        BRA_PRED         0, L05a8   # 0x02f6
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x02fa
        BRA_PRED         4, L05e8   # 0x02fe
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0302
        BRA_PRED         0, L061e   # 0x0306
        MOVI             R3, 29   # 0x030a
        SETP_NE_NPI      P0, R0, R5, 62   # 0x030e
        BRA_PRED         0, L05e8   # 0x0312
        MOVI             R3, 32   # 0x0316
        BRA              L0622   # 0x031a
L031e:  MOVI             R3, 0   # 0x031e
        BRA              L0624   # 0x0322
L0326:  ST_LOCAL         R8, 24   # 0x0326
        ST_LOCAL         R14, 20   # 0x032a
        MOVI48           R6, 2166136261   # 0x032e
        MOVI             R5, 0   # 0x0334
        MOVI48           R0, 16777619   # 0x0338
        MOVI48           R14, 4294967269   # 0x033e
        MOVI48           R15, 4294967285   # 0x0344
L034a:  ANDI             R7, R7, 255   # 0x034a
        C_XOR            R6, R7   # 0x034e
        C_MUL_LO         R6, R0   # 0x0350
        ADD              R7, R13, R5, R0   # 0x0352
        C_ADD            R7, R10   # 0x0356
        C_ADDI           R7, 1   # 0x0358
        SZ_GLOBAL_LD_U8  R7, R3, R7, 0, 0   # 0x035a
        C_ADDI           R5, 1   # 0x035e
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x0360
        BRA_PRED         0, L034a   # 0x0364
        SHLI             R8, R7, 24   # 0x0368
        SRAI             R8, R8, 24   # 0x036c
        ORI              R9, R8, 32   # 0x0370
        ADDI             R9, R9, -123   # 0x0374
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x0378
        BRA_PRED         0, L034a   # 0x037c
        ADDI             R8, R8, -58   # 0x0380
        SETP_LT_U_NP     P0, R0, R15, R8   # 0x0384
        BRA_PRED         0, L034a   # 0x0388
        ST_LOCAL         R1, 12   # 0x038c
        LD_LOCAL         R1, 12   # 0x0390
        ST_LOCAL         R2, 16   # 0x0394
        LD_LOCAL         R2, 16   # 0x0398
        ST_LOCAL         R5, 28   # 0x039c
        CALL             R14, 130606   # 0x03a0
        LD_LOCAL         R2, 16   # 0x03a4
        C_MOV            R0, R1   # 0x03a8
        LD_LOCAL         R1, 12   # 0x03aa
        LD_LOCAL         R3, 28   # 0x03ae
        C_ADD            R13, R3   # 0x03b2
        MOVI             R3, 24   # 0x03b4
        MADLO            R4, R0, R3, R2   # 0x03b8
        LD_GLOBAL_IDX    R5, R1, R4, 0, 12   # 0x03bc
        MOVI             R3, 2   # 0x03c0
        SETP_NE_NPI      P0, R0, R5, 2   # 0x03c4
        BRA_PRED         0, L03d0   # 0x03c8
        LD_GLOBAL_IDX    R3, R1, R4, 0, 16   # 0x03cc
L03d0:  LD_LOCAL         R14, 20   # 0x03d0
        LD_LOCAL         R8, 24   # 0x03d4
        BRA              L0624   # 0x03d8
L03dc:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03dc
        BRA_PRED         0, L044a   # 0x03e0
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e4
        ANDI             R0, R0, 223   # 0x03e8
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03ec
        BRA_PRED         0, L044a   # 0x03f0
        MOVI             R0, 0   # 0x03f4
        C_ADDI           R13, 1   # 0x03f8
        MOVI             R4, 9   # 0x03fa
        PMOV_IMM         P0, 4294967295   # 0x03fe
L0404:  ADD              R6, R13, R10, R0   # 0x0404
        C_ADDI           R6, 1   # 0x0408
        SZ_GLOBAL_LD_S8  R7, R3, R6, 0, 0   # 0x040a
        ADDI             R6, R7, -48   # 0x040e
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x0412
        BRA_PRED         5, L043c   # 0x0416
        ORI              R6, R7, 32   # 0x041a
        SHLI             R7, R0, 4   # 0x041e
        C_ADD            R7, R6   # 0x0422
        ADDI             R7, R7, -87   # 0x0424
        ADDI             R6, R6, -97   # 0x0428
        SETP_LT_U_NPI    P1, R0, R6, 6   # 0x042c
        MOV_P            R0, 1, R7, R0, R0   # 0x0430
        C_ADDI           R13, 1   # 0x0434
        BRA_PRED         5, L0474   # 0x0436
        C_BRA            L0404   # 0x043a
L043c:  C_SHLI           R0, 4   # 0x043c
        C_OR             R0, R6   # 0x043e
        POR              P1, 0, 0   # 0x0440
        C_ADDI           R13, 1   # 0x0442
        BRA_PRED         1, L0404   # 0x0444
        C_BRA            L0474   # 0x0448
L044a:  MOVI             R0, 0   # 0x044a
        ADDI             R7, R6, -48   # 0x044e
        MOVI             R4, 10   # 0x0452
        MOVI             R6, 9   # 0x0456
L045a:  MADLO            R0, R0, R4, R7   # 0x045a
        C_ADDI           R13, 1   # 0x045e
        ADD              R7, R10, R13, R0   # 0x0460
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x0464
        ADDI             R7, R7, -48   # 0x0468
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x046c
        BRA_PRED         4, L045a   # 0x0470
L0474:  MOVI             R3, 1   # 0x0474
        BRA              L0624   # 0x0478
L047c:  MOVI             R6, 40   # 0x047c
        SETP_LT_NP       P0, R0, R6, R7   # 0x0480
        BRA_PRED         4, L04e4   # 0x0484
        MOVI             R5, 42   # 0x0488
        SETP_LT_NP       P0, R0, R5, R7   # 0x048c
        BRA_PRED         4, L0524   # 0x0490
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x0494
        BRA_PRED         0, L05a0   # 0x0498
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x049c
        BRA_PRED         0, L0598   # 0x04a0
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04a4
        BRA_PRED         4, L05e8   # 0x04a8
        MOVI             R3, 34   # 0x04ac
        C_MOV            R13, R4   # 0x04b0
        BRA              L0624   # 0x04b2
L04b6:  MOVI             R6, 123   # 0x04b6
        SETP_LT_NP       P0, R0, R6, R7   # 0x04ba
        BRA_PRED         4, L0554   # 0x04be
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04c2
        BRA_PRED         0, L05ec   # 0x04c6
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04ca
        BRA_PRED         0, L05be   # 0x04ce
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04d2
        BRA_PRED         4, L05e8   # 0x04d6
        MOVI             R3, 18   # 0x04da
        C_MOV            R13, R4   # 0x04de
        BRA              L0624   # 0x04e0
L04e4:  MOVI             R6, 37   # 0x04e4
        SETP_LT_NP       P0, R0, R6, R7   # 0x04e8
        BRA_PRED         0, L050a   # 0x04ec
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x04f0
        BRA_PRED         0, L056c   # 0x04f4
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x04f8
        BRA_PRED         4, L05e8   # 0x04fc
        MOVI             R3, 37   # 0x0500
        C_MOV            R13, R4   # 0x0504
        BRA              L0624   # 0x0506
L050a:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x050a
        BRA_PRED         0, L0582   # 0x050e
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x0512
        BRA_PRED         4, L05e8   # 0x0516
        MOVI             R3, 10   # 0x051a
        C_MOV            R13, R4   # 0x051e
        BRA              L0624   # 0x0520
L0524:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x0524
        BRA_PRED         0, L05c6   # 0x0528
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x052c
        BRA_PRED         4, L05e8   # 0x0530
        MOVI             R3, 35   # 0x0534
        C_MOV            R13, R4   # 0x0538
        C_BRA            L0624   # 0x053a
L053c:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x053c
        BRA_PRED         0, L0608   # 0x0540
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x0544
        BRA_PRED         4, L05e8   # 0x0548
        MOVI             R3, 15   # 0x054c
        C_MOV            R13, R4   # 0x0550
        C_BRA            L0624   # 0x0552
L0554:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0554
        BRA_PRED         0, L0610   # 0x0558
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x055c
        BRA_PRED         4, L05e8   # 0x0560
        MOVI             R3, 12   # 0x0564
        C_MOV            R13, R4   # 0x0568
        C_BRA            L0624   # 0x056a
L056c:  ADDI             R3, R13, 2   # 0x056c
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0570
        MOV_P            R4, 0, R3, R0, R0   # 0x0574
        MOVI             R5, 26   # 0x0578
        MOVI             R3, 17   # 0x057c
        C_BRA            L0600   # 0x0580
L0582:  ADDI             R3, R13, 2   # 0x0582
        SETP_EQ_NPI      P0, R0, R5, 38   # 0x0586
        MOV_P            R4, 0, R3, R0, R0   # 0x058a
        MOVI             R5, 21   # 0x058e
        MOVI             R3, 24   # 0x0592
        C_BRA            L0600   # 0x0596
L0598:  MOVI             R3, 14   # 0x0598
        C_MOV            R13, R4   # 0x059c
        C_BRA            L0624   # 0x059e
L05a0:  MOVI             R3, 33   # 0x05a0
        C_MOV            R13, R4   # 0x05a4
        C_BRA            L0624   # 0x05a6
L05a8:  ADDI             R3, R13, 2   # 0x05a8
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x05ac
        MOV_P            R4, 0, R3, R0, R0   # 0x05b0
        MOVI             R5, 25   # 0x05b4
        MOVI             R3, 16   # 0x05b8
        C_BRA            L0600   # 0x05bc
L05be:  MOVI             R3, 13   # 0x05be
        C_MOV            R13, R4   # 0x05c2
        C_BRA            L0624   # 0x05c4
L05c6:  MOVI             R3, 11   # 0x05c6
        C_MOV            R13, R4   # 0x05ca
        C_BRA            L0624   # 0x05cc
L05ce:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x05ce
        BRA_PRED         0, L0618   # 0x05d2
        MOVI             R3, 27   # 0x05d6
        SETP_NE_NPI      P0, R0, R5, 60   # 0x05da
        BRA_PRED         0, L05e8   # 0x05de
        MOVI             R3, 31   # 0x05e2
        C_BRA            L0622   # 0x05e6
L05e8:  C_MOV            R13, R4   # 0x05e8
        C_BRA            L0624   # 0x05ea
L05ec:  ADDI             R3, R13, 2   # 0x05ec
        SETP_EQ_NPI      P0, R0, R5, 124   # 0x05f0
        MOV_P            R4, 0, R3, R0, R0   # 0x05f4
        MOVI             R5, 20   # 0x05f8
        MOVI             R3, 22   # 0x05fc
L0600:  MOV_P            R3, 0, R5, R0, R0   # 0x0600
        C_MOV            R13, R4   # 0x0604
        C_BRA            L0624   # 0x0606
L0608:  MOVI             R3, 36   # 0x0608
        C_MOV            R13, R4   # 0x060c
        C_BRA            L0624   # 0x060e
L0610:  MOVI             R3, 23   # 0x0610
        C_MOV            R13, R4   # 0x0614
        C_BRA            L0624   # 0x0616
L0618:  MOVI             R3, 28   # 0x0618
        C_BRA            L0622   # 0x061c
L061e:  MOVI             R3, 30   # 0x061e
L0622:  C_ADDI           R13, 2   # 0x0622
L0624:  ST_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x0624
        ADDI48           R4, R2, 27340   # 0x0628
        ST_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x062e
        ADDI48           R0, R2, 27336   # 0x0632
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0638
        ADDI48           R0, R2, 27320   # 0x063c
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0642
        C_ADDI           R2, 1   # 0x0646
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0648
        C_RET            224   # 0x064c
        ADDI48           R0, R2, 27360   # 0x064e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0654
        ADDI             R4, R3, 128   # 0x0658
        MOVI             R5, 255   # 0x065c
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x0660
        BRA_PRED         0, L06a8   # 0x0664
        MOVI             R4, 4095   # 0x0668
        SETP_LT_NP       P0, R0, R4, R6   # 0x066c
        BRA_PRED         0, L06ee   # 0x0670
        ADDI48           R4, R2, 27356   # 0x0674
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x067a
        SHLI             R4, R4, 16   # 0x067e
        ADDI48           R5, R2, 27352   # 0x0682
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0688
        SHRI             R7, R5, 16   # 0x068c
        C_OR             R4, R7   # 0x0690
        MOVI             R7, 65535   # 0x0692
        C_AND            R5, R7   # 0x0696
        C_ADD            R5, R6   # 0x0698
        MOVI             R6, 1   # 0x069a
        SZ_GLOBAL_ST_8   R6, R4, R5, 0, 0   # 0x069e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06a2
        C_BRA            L06fe   # 0x06a6
L06a8:  MOVI             R4, 4095   # 0x06a8
        SETP_LT_NP       P0, R0, R4, R6   # 0x06ac
        ADDI48           R4, R2, 27324   # 0x06b0
        ADDI48           R5, R2, 27356   # 0x06b6
        ADDI48           R2, R2, 27352   # 0x06bc
        BRA_PRED         0, L073c   # 0x06c2
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x06c6
        SHLI             R7, R7, 16   # 0x06ca
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x06ce
        SHRI             R8, R15, 16   # 0x06d2
        C_OR             R7, R8   # 0x06d6
        MOVI             R8, 65535   # 0x06d8
        C_AND            R15, R8   # 0x06dc
        C_ADD            R6, R15   # 0x06de
        MOVI             R15, 2   # 0x06e0
        SZ_GLOBAL_ST_8   R15, R7, R6, 0, 0   # 0x06e4
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06e8
        C_BRA            L0746   # 0x06ec
L06ee:  ADDI48           R4, R2, 27324   # 0x06ee
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06f4
        C_ADDI           R5, 1   # 0x06f8
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06fa
L06fe:  ADDI             R7, R6, 1   # 0x06fe
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0702
        MOVI             R4, 4094   # 0x0706
        SETP_LT_NP       P0, R0, R4, R6   # 0x070a
        BRA_PRED         0, L077e   # 0x070e
        ADDI48           R4, R2, 27356   # 0x0712
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0718
        SHLI             R4, R4, 16   # 0x071c
        ADDI48           R2, R2, 27352   # 0x0720
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0726
        SHRI             R5, R2, 16   # 0x072a
        C_OR             R4, R5   # 0x072e
        MOVI             R5, 65535   # 0x0730
        C_AND            R2, R5   # 0x0734
        C_ADD            R2, R7   # 0x0736
        BRA              L0856   # 0x0738
L073c:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x073c
        C_ADDI           R7, 1   # 0x0740
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0742
L0746:  ADDI             R7, R6, 1   # 0x0746
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x074a
        MOVI             R15, 4094   # 0x074e
        SETP_LT_NP       P0, R0, R15, R6   # 0x0752
        BRA_PRED         0, L0790   # 0x0756
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x075a
        SHLI             R6, R6, 16   # 0x075e
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0762
        SHRI             R8, R15, 16   # 0x0766
        C_OR             R6, R8   # 0x076a
        MOVI             R8, 65535   # 0x076c
        C_AND            R15, R8   # 0x0770
        C_ADD            R7, R15   # 0x0772
        SZ_GLOBAL_ST_8   R3, R6, R7, 0, 0   # 0x0774
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0778
        C_BRA            L079a   # 0x077c
L077e:  ADDI48           R2, R2, 27324   # 0x077e
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0784
        C_ADDI           R3, 1   # 0x0788
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x078a
        C_BRA            L086a   # 0x078e
L0790:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0790
        C_ADDI           R6, 1   # 0x0794
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0796
L079a:  ADDI             R15, R7, 1   # 0x079a
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x079e
        MOVI             R6, 4094   # 0x07a2
        SETP_LT_NP       P0, R0, R6, R7   # 0x07a6
        BRA_PRED         0, L07d6   # 0x07aa
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07ae
        SHLI             R6, R6, 16   # 0x07b2
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07b6
        SHRI             R8, R7, 16   # 0x07ba
        C_OR             R6, R8   # 0x07be
        MOVI             R8, 65535   # 0x07c0
        C_AND            R7, R8   # 0x07c4
        C_ADD            R7, R15   # 0x07c6
        SHRI             R15, R3, 8   # 0x07c8
        SZ_GLOBAL_ST_8   R15, R6, R7, 0, 0   # 0x07cc
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07d0
        C_BRA            L07e0   # 0x07d4
L07d6:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07d6
        C_ADDI           R6, 1   # 0x07da
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07dc
L07e0:  ADDI             R6, R15, 1   # 0x07e0
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x07e4
        MOVI             R7, 4094   # 0x07e8
        SETP_LT_NP       P0, R0, R7, R15   # 0x07ec
        SRAI             R3, R3, 16   # 0x07f0
        BRA_PRED         0, L081c   # 0x07f4
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x07f8
        SHLI             R7, R7, 16   # 0x07fc
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0800
        SHRI             R8, R15, 16   # 0x0804
        C_OR             R7, R8   # 0x0808
        MOVI             R8, 65535   # 0x080a
        C_AND            R15, R8   # 0x080e
        C_ADD            R6, R15   # 0x0810
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x0812
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0816
        C_BRA            L0826   # 0x081a
L081c:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x081c
        C_ADDI           R7, 1   # 0x0820
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0822
L0826:  ADDI             R7, R6, 1   # 0x0826
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x082a
        MOVI             R15, 4094   # 0x082e
        SETP_LT_NP       P0, R0, R15, R6   # 0x0832
        BRA_PRED         0, L0860   # 0x0836
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x083a
        SHLI             R4, R4, 16   # 0x083e
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0842
        SHRI             R5, R2, 16   # 0x0846
        C_OR             R4, R5   # 0x084a
        MOVI             R5, 65535   # 0x084c
        C_AND            R2, R5   # 0x0850
        C_ADD            R2, R7   # 0x0852
        C_SHRI           R3, 8   # 0x0854
L0856:  SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x0856
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x085a
        C_BRA            L086a   # 0x085e
L0860:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0860
        C_ADDI           R2, 1   # 0x0864
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0866
L086a:  ADDI             R2, R7, 1   # 0x086a
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x086e
        C_RET            224   # 0x0872
        MOVI             R0, 1   # 0x0874
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x0878
        MOVI             R0, 29   # 0x087c
        SETP_LT_NP       P0, R0, R0, R1   # 0x0880
        BRA_PRED         0, L08b6   # 0x0884
        MOVI             R0, 25   # 0x0888
        SETP_LT_NP       P0, R0, R0, R1   # 0x088c
        BRA_PRED         0, L08e8   # 0x0890
        MOVI             R0, 23   # 0x0894
        SETP_LT_NP       P0, R0, R0, R1   # 0x0898
        BRA_PRED         0, L092e   # 0x089c
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x08a0
        BRA_PRED         0, L09fc   # 0x08a4
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x08a8
        BRA_PRED         4, L0a50   # 0x08ac
        XOR              R1, R3, R2, R0   # 0x08b0
        C_RET            224   # 0x08b4
L08b6:  MOVI             R0, 33   # 0x08b6
        SETP_LT_NP       P0, R0, R0, R1   # 0x08ba
        BRA_PRED         0, L090c   # 0x08be
        MOVI             R0, 31   # 0x08c2
        SETP_LT_NP       P0, R0, R0, R1   # 0x08c6
        BRA_PRED         0, L0944   # 0x08ca
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x08ce
        BRA_PRED         0, L0a02   # 0x08d2
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x08d6
        BRA_PRED         4, L0a50   # 0x08da
        ANDI             R0, R3, 31   # 0x08de
        SHL              R1, R2, R0, R0   # 0x08e2
        C_RET            224   # 0x08e6
L08e8:  MOVI             R0, 27   # 0x08e8
        SETP_LT_NP       P0, R0, R0, R1   # 0x08ec
        BRA_PRED         0, L095a   # 0x08f0
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x08f4
        BRA_PRED         0, L0a08   # 0x08f8
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x08fc
        BRA_PRED         4, L0a50   # 0x0900
        SETP_LT_NP       P0, R0, R2, R3   # 0x0904
        BRA              L0a28   # 0x0908
L090c:  MOVI             R0, 35   # 0x090c
        SETP_LT_NP       P0, R0, R0, R1   # 0x0910
        BRA_PRED         0, L0970   # 0x0914
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x0918
        BRA_PRED         0, L0a0e   # 0x091c
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x0920
        BRA_PRED         4, L0a50   # 0x0924
        MUL_LO           R1, R3, R2, R0   # 0x0928
        C_RET            224   # 0x092c
L092e:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x092e
        BRA_PRED         0, L0a14   # 0x0932
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x0936
        BRA_PRED         4, L0a50   # 0x093a
        SETP_EQ_NP       P0, R0, R2, R3   # 0x093e
        C_BRA            L0a28   # 0x0942
L0944:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x0944
        BRA_PRED         0, L0a1a   # 0x0948
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x094c
        BRA_PRED         4, L0a50   # 0x0950
        ADD              R1, R3, R2, R0   # 0x0954
        C_RET            224   # 0x0958
L095a:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x095a
        BRA_PRED         0, L0a24   # 0x095e
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x0962
        BRA_PRED         4, L0a50   # 0x0966
        SETP_LT_NP       P0, R0, R3, R2   # 0x096a
        C_BRA            L0a28   # 0x096e
L0970:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x0970
        BRA_PRED         0, L0a32   # 0x0974
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x0978
        BRA_PRED         4, L0a50   # 0x097c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0980
        BRA_PRED         0, L0a50   # 0x0984
        MOVI48           R0, 2147483648   # 0x0988
        SETP_NE_NP       P0, R0, R2, R0   # 0x098e
        BRA_PRED         0, L099e   # 0x0992
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0996
        BRA_PRED         0, L0a50   # 0x099a
L099e:  SRAI             R0, R3, 31   # 0x099e
        XOR              R1, R3, R0, R0   # 0x09a2
        SUB              R0, R1, R0, R0   # 0x09a6
        SRAI             R1, R2, 31   # 0x09aa
        XOR              R3, R2, R1, R0   # 0x09ae
        SUB              R1, R3, R1, R0   # 0x09b2
        RCP_U32          R3, R0, R0, R0   # 0x09b6
        MUL_LO           R4, R3, R0, R0   # 0x09ba
        C_NEG            R4, R4   # 0x09be
        MUL_HI_U         R4, R3, R4, R0   # 0x09c0
        C_ADD            R3, R4   # 0x09c4
        MUL_HI_U         R3, R1, R3, R0   # 0x09c6
        MUL_LO           R4, R3, R0, R0   # 0x09ca
        SUB              R4, R1, R4, R0   # 0x09ce
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09d2
        ADDI             R5, R3, 1   # 0x09d6
        MOV_P            R3, 0, R5, R0, R0   # 0x09da
        SUB              R5, R4, R0, R0   # 0x09de
        MOV_P            R4, 0, R5, R0, R0   # 0x09e2
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09e6
        ADDI             R4, R3, 1   # 0x09ea
        MOV_P            R3, 0, R4, R0, R0   # 0x09ee
        C_MUL_LO         R0, R3   # 0x09f2
        C_SUB            R1, R0   # 0x09f4
        SETP_LT_NPI      P0, R0, R2, 0   # 0x09f6
        C_BRA            L0ab2   # 0x09fa
L09fc:  OR               R1, R3, R2, R0   # 0x09fc
        C_RET            224   # 0x0a00
L0a02:  SETP_LE_NP       P0, R0, R3, R2   # 0x0a02
        C_BRA            L0a28   # 0x0a06
L0a08:  SETP_NE_NP       P0, R0, R2, R3   # 0x0a08
        C_BRA            L0a28   # 0x0a0c
L0a0e:  SUB              R1, R2, R3, R0   # 0x0a0e
        C_RET            224   # 0x0a12
L0a14:  AND              R1, R3, R2, R0   # 0x0a14
        C_RET            224   # 0x0a18
L0a1a:  ANDI             R0, R3, 31   # 0x0a1a
        SRA              R1, R2, R0, R0   # 0x0a1e
        C_RET            224   # 0x0a22
L0a24:  SETP_LE_NP       P0, R0, R2, R3   # 0x0a24
L0a28:  MOVI             R1, 0   # 0x0a28
        ADDI_P           R1, 0, R1, 1   # 0x0a2c
        C_RET            224   # 0x0a30
L0a32:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0a32
        BRA_PRED         0, L0a50   # 0x0a36
        MOVI48           R0, 2147483648   # 0x0a3a
        SETP_NE_NP       P0, R0, R2, R0   # 0x0a40
        BRA_PRED         0, L0a5a   # 0x0a44
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0a48
        BRA_PRED         4, L0a5a   # 0x0a4c
L0a50:  MOVI             R1, 0   # 0x0a50
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a54
        C_RET            224   # 0x0a58
L0a5a:  SRAI             R0, R3, 31   # 0x0a5a
        XOR              R1, R3, R0, R0   # 0x0a5e
        SUB              R0, R1, R0, R0   # 0x0a62
        SRAI             R1, R2, 31   # 0x0a66
        XOR              R4, R2, R1, R0   # 0x0a6a
        C_SUB            R4, R1   # 0x0a6e
        RCP_U32          R1, R0, R0, R0   # 0x0a70
        MUL_LO           R5, R1, R0, R0   # 0x0a74
        C_NEG            R5, R5   # 0x0a78
        MUL_HI_U         R5, R1, R5, R0   # 0x0a7a
        C_ADD            R1, R5   # 0x0a7e
        MUL_HI_U         R1, R4, R1, R0   # 0x0a80
        MUL_LO           R5, R1, R0, R0   # 0x0a84
        C_SUB            R4, R5   # 0x0a88
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a8a
        ADDI             R5, R1, 1   # 0x0a8e
        MOV_P            R1, 0, R5, R0, R0   # 0x0a92
        SUB              R5, R4, R0, R0   # 0x0a96
        MOV_P            R4, 0, R5, R0, R0   # 0x0a9a
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a9e
        ADDI             R0, R1, 1   # 0x0aa2
        MOV_P            R1, 0, R0, R0, R0   # 0x0aa6
        XOR              R0, R2, R3, R0   # 0x0aaa
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0aae
L0ab2:  C_NEG            R0, R1   # 0x0ab2
        MOV_P            R1, 0, R0, R0, R0   # 0x0ab4
        C_RET            224   # 0x0ab8
        MOVI             R15, 2   # 0x0aba
        LD_GLOBAL        R15, R15, 24   # 0x0abe
        SRD              R0, 3   # 0x0ac2
        C_ADD            R15, R0   # 0x0ac4
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0ac6
        MOVI             R0, 21   # 0x0aca
        SETP_LT_NP       P0, R0, R0, R6   # 0x0ace
        BRA_PRED         0, L0b48   # 0x0ad2
        ANDI             R0, R6, -2   # 0x0ad6
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0ada
        BRA_PRED         4, L0b48   # 0x0ade
        ADDI             R0, R6, -4   # 0x0ae2
        MOVI             R3, 2   # 0x0ae6
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0aea
        BRA_PRED         0, L0e9c   # 0x0aee
        ADDI48           R0, R2, 20352   # 0x0af2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0af8
        MOVI             R3, 0   # 0x0afc
        SETP_LT_NP       P0, R0, R3, R0   # 0x0b00
        BRA_PRED         4, L0b5e   # 0x0b04
        ADDI             R0, R0, -1   # 0x0b08
        MOVI             R3, 12   # 0x0b0c
        MADLO            R3, R0, R3, R2   # 0x0b10
        ADDI48           R4, R3, 19204   # 0x0b14
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0b1a
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0b1e
        BRA_PRED         0, L0da8   # 0x0b22
        ADDI48           R3, R3, 19208   # 0x0b26
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b2c
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0b30
        BRA_PRED         0, L0e34   # 0x0b34
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0b38
        BRA_PRED         0, L0e44   # 0x0b3c
        C_MOV            R10, R14   # 0x0b40
        C_NEG            R9, R3   # 0x0b42
        BRA              L0e48   # 0x0b44
L0b48:  ADDI48           R0, R2, 20352   # 0x0b48
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b4e
        MOVI             R7, 1   # 0x0b52
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b56
        BRA_PRED         0, L0b6e   # 0x0b5a
L0b5e:  ADDI48           R0, R2, 27324   # 0x0b5e
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b64
        C_ADDI           R2, 1   # 0x0b68
        BRA              L0e98   # 0x0b6a
L0b6e:  ADDI             R7, R5, -1   # 0x0b6e
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b72
        SETP_LT_NPI      P0, R0, R6, 22   # 0x0b76
        BRA_PRED         0, L0c26   # 0x0b7a
        MOVI             R0, 12   # 0x0b7e
        MADLO            R0, R7, R0, R2   # 0x0b82
        ADDI48           R3, R0, 19192   # 0x0b86
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b8c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b90
        BRA_PRED         0, L0cde   # 0x0b94
        ADDI48           R0, R0, 19204   # 0x0b98
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b9e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0ba2
        BRA_PRED         0, L0cde   # 0x0ba6
        MOVI             R0, 12   # 0x0baa
        MADLO            R8, R7, R0, R2   # 0x0bae
        ADDI48           R0, R8, 19208   # 0x0bb2
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0bb8
        ADDI48           R10, R8, 19196   # 0x0bbc
        LD_GLOBAL_IDX    R0, R1, R10, 0, 0   # 0x0bc2
        C_MOV            R12, R1   # 0x0bc6
        C_MOV            R1, R6   # 0x0bc8
        C_MOV            R9, R2   # 0x0bca
        C_MOV            R2, R0   # 0x0bcc
        C_MOV            R4, R15   # 0x0bce
        MOVI             R5, 0   # 0x0bd0
        C_MOV            R11, R14   # 0x0bd4
        CALL             R14, 130637   # 0x0bd6
        MOVI             R15, 2   # 0x0bda
        LD_GLOBAL        R15, R15, 24   # 0x0bde
        SRD              R3, 3   # 0x0be2
        C_ADD            R15, R3   # 0x0be4
        C_MOV            R2, R9   # 0x0be6
        C_MOV            R14, R11   # 0x0be8
        C_MOV            R9, R1   # 0x0bea
        C_MOV            R1, R12   # 0x0bec
        C_LD_GLOBAL      R0, R15   # 0x0bee
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bf0
        BRA_PRED         0, L0cde   # 0x0bf4
        ADDI48           R0, R8, 19188   # 0x0bf8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0bfe
        ADDI48           R3, R2, 27360   # 0x0c02
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0c08
        C_MOV            R3, R9   # 0x0c0c
        CALL             R14, 130334   # 0x0c0e
        MOVI             R15, 2   # 0x0c12
        LD_GLOBAL        R15, R15, 24   # 0x0c16
        SRD              R3, 3   # 0x0c1a
        C_ADD            R15, R3   # 0x0c1c
        C_MOV            R14, R11   # 0x0c1e
        ST_GLOBAL_IDX    R9, R1, R10, 0, 0   # 0x0c20
        C_RET            224   # 0x0c24
L0c26:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0c26
        BRA_PRED         0, L0c94   # 0x0c2a
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0c2e
        MOVI             R5, 4094   # 0x0c32
        SETP_LT_NP       P0, R0, R5, R0   # 0x0c36
        BRA_PRED         0, L0c94   # 0x0c3a
        ADDI48           R5, R2, 27356   # 0x0c3e
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0c44
        SHLI             R6, R6, 16   # 0x0c48
        ADDI48           R8, R2, 27352   # 0x0c4c
        LD_GLOBAL_IDX    R9, R1, R8, 0, 0   # 0x0c52
        SHRI             R10, R9, 16   # 0x0c56
        C_OR             R6, R10   # 0x0c5a
        MOVI             R10, 65535   # 0x0c5c
        C_AND            R9, R10   # 0x0c60
        C_ADD            R9, R0   # 0x0c62
        ADDI48           R11, R2, 27360   # 0x0c64
        LD_GLOBAL_IDX    R11, R1, R11, 0, 0   # 0x0c6a
        C_SUB            R11, R0   # 0x0c6e
        ADDI             R11, R11, -2   # 0x0c70
        SZ_GLOBAL_ST_8   R11, R6, R9, 0, 0   # 0x0c74
        LD_GLOBAL_IDX    R6, R1, R8, 0, 0   # 0x0c78
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0c7c
        SHLI             R5, R5, 16   # 0x0c80
        SHRI             R8, R6, 16   # 0x0c84
        C_OR             R5, R8   # 0x0c88
        C_AND            R6, R10   # 0x0c8a
        C_ADD            R0, R6   # 0x0c8c
        C_SHRI           R11, 8   # 0x0c8e
        SZ_GLOBAL_ST_8   R11, R5, R0, 0, 1   # 0x0c90
L0c94:  ADDI48           R0, R2, 27360   # 0x0c94
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c9a
        MOVI             R6, 4095   # 0x0c9e
        SETP_LT_NP       P0, R0, R6, R5   # 0x0ca2
        BRA_PRED         0, L0d28   # 0x0ca6
        ADDI48           R6, R2, 27356   # 0x0caa
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cb0
        SHLI             R6, R6, 16   # 0x0cb4
        ADDI48           R8, R2, 27352   # 0x0cb8
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0cbe
        SHRI             R9, R8, 16   # 0x0cc2
        C_OR             R6, R9   # 0x0cc6
        MOVI             R9, 65535   # 0x0cc8
        C_AND            R8, R9   # 0x0ccc
        C_ADD            R5, R8   # 0x0cce
        MOVI             R8, 13   # 0x0cd0
        SZ_GLOBAL_ST_8   R8, R6, R5, 0, 0   # 0x0cd4
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cd8
        C_BRA            L0d38   # 0x0cdc
L0cde:  ADDI48           R0, R2, 27360   # 0x0cde
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0ce4
        MOVI             R4, 4095   # 0x0ce8
        SETP_LT_NP       P0, R0, R4, R3   # 0x0cec
        BRA_PRED         0, L0e0a   # 0x0cf0
        ADDI48           R4, R2, 27356   # 0x0cf4
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0cfa
        SHLI             R4, R4, 16   # 0x0cfe
        ADDI48           R5, R2, 27352   # 0x0d02
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0d08
        SHRI             R8, R5, 16   # 0x0d0c
        C_OR             R4, R8   # 0x0d10
        MOVI             R8, 65535   # 0x0d12
        C_AND            R5, R8   # 0x0d16
        C_ADD            R3, R5   # 0x0d18
        ADDI             R5, R6, 10   # 0x0d1a
        SZ_GLOBAL_ST_8   R5, R4, R3, 0, 0   # 0x0d1e
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d22
        C_BRA            L0e1a   # 0x0d26
L0d28:  ADDI48           R6, R2, 27324   # 0x0d28
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d2e
        C_ADDI           R8, 1   # 0x0d32
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d34
L0d38:  C_ADDI           R5, 1   # 0x0d38
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0d3a
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0d3e
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0d42
        BRA_PRED         0, L0e20   # 0x0d46
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0d4a
        MOVI             R3, 4094   # 0x0d4e
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d52
        BRA_PRED         0, L0e20   # 0x0d56
        ADDI48           R3, R2, 27356   # 0x0d5a
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x0d60
        SHLI             R4, R4, 16   # 0x0d64
        ADDI48           R6, R2, 27352   # 0x0d68
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d6e
        SHRI             R9, R8, 16   # 0x0d72
        C_OR             R4, R9   # 0x0d76
        MOVI             R9, 65535   # 0x0d78
        C_AND            R8, R9   # 0x0d7c
        C_ADD            R8, R0   # 0x0d7e
        C_SUB            R5, R0   # 0x0d80
        ADDI             R5, R5, -2   # 0x0d82
        SZ_GLOBAL_ST_8   R5, R4, R8, 0, 0   # 0x0d86
        LD_GLOBAL_IDX    R4, R1, R6, 0, 0   # 0x0d8a
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0d8e
        SHLI             R3, R3, 16   # 0x0d92
        SHRI             R6, R4, 16   # 0x0d96
        C_OR             R3, R6   # 0x0d9a
        C_AND            R4, R9   # 0x0d9c
        C_ADD            R0, R4   # 0x0d9e
        C_SHRI           R5, 8   # 0x0da0
        SZ_GLOBAL_ST_8   R5, R3, R0, 0, 1   # 0x0da2
        C_BRA            L0e20   # 0x0da6
L0da8:  ADDI48           R0, R2, 27360   # 0x0da8
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dae
        MOVI             R4, 4095   # 0x0db2
        SETP_LT_NP       P0, R0, R4, R3   # 0x0db6
        BRA_PRED         0, L0e84   # 0x0dba
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0dbe
        MOVI             R4, 15   # 0x0dc2
        MOVI             R5, 16   # 0x0dc6
        MOV_P            R5, 0, R4, R0, R0   # 0x0dca
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0dce
        MOVI             R4, 14   # 0x0dd2
        MOV_P            R5, 0, R4, R0, R0   # 0x0dd6
        ADDI48           R4, R2, 27356   # 0x0dda
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0de0
        SHLI             R4, R4, 16   # 0x0de4
        ADDI48           R2, R2, 27352   # 0x0de8
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0dee
        SHRI             R6, R2, 16   # 0x0df2
        C_OR             R4, R6   # 0x0df6
        MOVI             R6, 65535   # 0x0df8
        C_AND            R2, R6   # 0x0dfc
        C_ADD            R2, R3   # 0x0dfe
        SZ_GLOBAL_ST_8   R5, R4, R2, 0, 0   # 0x0e00
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e04
        C_BRA            L0e94   # 0x0e08
L0e0a:  ADDI48           R4, R2, 27324   # 0x0e0a
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e10
        C_ADDI           R5, 1   # 0x0e14
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e16
L0e1a:  C_ADDI           R3, 1   # 0x0e1a
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e1c
L0e20:  MOVI             R0, 12   # 0x0e20
        MADLO            R0, R7, R0, R2   # 0x0e24
        ADDI48           R0, R0, 19192   # 0x0e28
        MOVI             R2, 0   # 0x0e2e
        C_BRA            L0e98   # 0x0e32
L0e34:  C_MOV            R10, R14   # 0x0e34
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e36
        MOVI             R9, 0   # 0x0e3a
        ADDI_P           R9, 0, R9, 1   # 0x0e3e
        C_BRA            L0e48   # 0x0e42
L0e44:  C_MOV            R10, R14   # 0x0e44
        C_NOT            R9, R3   # 0x0e46
L0e48:  MOVI             R3, 12   # 0x0e48
        MADLO            R11, R0, R3, R2   # 0x0e4c
        ADDI48           R0, R11, 19200   # 0x0e50
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e56
        ADDI48           R3, R2, 27360   # 0x0e5a
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e60
        C_MOV            R3, R9   # 0x0e64
        CALL             R14, 130034   # 0x0e66
        MOVI             R15, 2   # 0x0e6a
        LD_GLOBAL        R15, R15, 24   # 0x0e6e
        SRD              R3, 3   # 0x0e72
        C_ADD            R15, R3   # 0x0e74
        ADDI48           R0, R11, 19208   # 0x0e76
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0e7c
        C_MOV            R14, R10   # 0x0e80
        C_RET            224   # 0x0e82
L0e84:  ADDI48           R2, R2, 27324   # 0x0e84
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e8a
        C_ADDI           R4, 1   # 0x0e8e
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e90
L0e94:  ADDI             R2, R3, 1   # 0x0e94
L0e98:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0e98
L0e9c:  C_RET            224   # 0x0e9c
        ST_LOCAL         R14, 84   # 0x0e9e
        C_MOV            R10, R2   # 0x0ea2
        C_MOV            R9, R1   # 0x0ea4
        ADDI48           R6, R10, 20352   # 0x0ea6
        MOVI             R0, 0   # 0x0eac
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0eb0
        ADDI48           R0, R10, 17664   # 0x0eb4
        MOVI             R1, 1   # 0x0eba
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0ebe
        ADDI48           R0, R10, 17648   # 0x0ec2
        ST_LOCAL         R0, 64   # 0x0ec8
        MOVI             R1, 96   # 0x0ecc
        ADDI48           R11, R10, 27328   # 0x0ed0
        PMOV_IMM         P0, 0   # 0x0ed6
        ST_PRED_LOCAL    1, 56   # 0x0edc
        PMOV_IMM         P0, 4294967295   # 0x0ee0
        ST_PRED_LOCAL    1, 60   # 0x0ee6
        MOVI             R15, 1   # 0x0eea
        ST_LOCAL         R9, 36   # 0x0eee
        ST_LOCAL         R10, 40   # 0x0ef2
        ST_LOCAL         R11, 48   # 0x0ef6
        ST_LOCAL         R6, 52   # 0x0efa
L0efe:  SETP_LT_NP       P0, R0, R1, R15   # 0x0efe
        SEL              R0, 0, R15, R1, R0   # 0x0f02
        ST_LOCAL         R0, 44   # 0x0f06
L0f0a:  LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f0a
        MOVI             R1, 16   # 0x0f0e
        SETP_LT_NP       P0, R0, R1, R0   # 0x0f12
        ADDI48           R14, R10, 27336   # 0x0f16
        ADDI48           R6, R10, 27340   # 0x0f1c
        ADDI48           R7, R10, 27332   # 0x0f22
        ST_LOCAL         R15, 32   # 0x0f28
        BRA_PRED         4, L0f48   # 0x0f2c
        ADDI             R1, R0, -17   # 0x0f30
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0f34
        BRA_PRED         0, L0f54   # 0x0f38
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0f3c
        BRA_PRED         4, L0f54   # 0x0f40
        BRA              L1b32   # 0x0f44
L0f48:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0f48
        LD_LOCAL         R5, 52   # 0x0f4c
        BRA_PRED         4, L0fc6   # 0x0f50
L0f54:  LD_LOCAL         R1, 44   # 0x0f54
        SETP_EQ_NP       P0, R0, R1, R15   # 0x0f58
        BRA_PRED         0, L1b32   # 0x0f5c
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0f60
        BRA_PRED         4, L0f6e   # 0x0f64
        MOVI             R1, 5   # 0x0f68
        C_BRA            L0f8a   # 0x0f6c
L0f6e:  MOVI             R1, 4   # 0x0f6e
        SETP_EQ_NPI      P0, R0, R0, 34   # 0x0f72
        BRA_PRED         0, L0f8a   # 0x0f76
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0f7a
        MOVI             R0, 2   # 0x0f7e
        MOVI             R1, 6   # 0x0f82
        SEL              R1, 0, R1, R0, R0   # 0x0f86
L0f8a:  SHLI             R0, R15, 4   # 0x0f8a
        C_ADD            R0, R10   # 0x0f8e
        ADDI48           R0, R0, 17664   # 0x0f90
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0f96
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x0f9a
        ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f9e
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0fa2
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x0fa6
        C_MOV            R1, R9   # 0x0faa
        C_MOV            R2, R10   # 0x0fac
        CALL             R14, 129279   # 0x0fae
        LD_LOCAL         R15, 32   # 0x0fb2
        LD_LOCAL         R11, 48   # 0x0fb6
        LD_LOCAL         R10, 40   # 0x0fba
        LD_LOCAL         R9, 36   # 0x0fbe
        C_ADDI           R15, 1   # 0x0fc2
        C_BRA            L0f0a   # 0x0fc4
L0fc6:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0fc6
        ADDI48           R1, R10, 27360   # 0x0fca
        ST_LOCAL         R1, 88   # 0x0fd0
        ADDI48           R8, R10, 27356   # 0x0fd4
        ADDI48           R12, R10, 27352   # 0x0fda
        ST_LOCAL         R14, 72   # 0x0fe0
        ST_LOCAL         R8, 96   # 0x0fe4
        ST_LOCAL         R12, 92   # 0x0fe8
        BRA_PRED         0, L102c   # 0x0fec
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x0ff0
        BRA_PRED         4, L1b32   # 0x0ff4
        LD_GLOBAL_IDX    R1, R9, R7, 0, 0   # 0x0ff8
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x0ffc
        SETP_NE_NPI      P0, R0, R2, 10   # 0x1000
        BRA_PRED         0, L104e   # 0x1004
        MOVI             R0, 24   # 0x1008
        MADLO            R0, R1, R0, R10   # 0x100c
        LD_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x1010
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1014
        BRA_PRED         0, L115e   # 0x1018
        SETP_NE_NPI      P0, R0, R2, 3   # 0x101c
        BRA_PRED         0, L11bc   # 0x1020
        LD_GLOBAL_IDX    R0, R9, R0, 0, 16   # 0x1024
        BRA              L11d2   # 0x1028
L102c:  LD_GLOBAL_IDX    R3, R9, R7, 0, 0   # 0x102c
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1030
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1034
        BRA_PRED         0, L1074   # 0x1038
        C_MOV            R13, R7   # 0x103c
        C_MOV            R12, R6   # 0x103e
        ADDI48           R0, R10, 27324   # 0x1040
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1046
        C_ADDI           R1, 1   # 0x104a
        C_BRA            L10ae   # 0x104c
L104e:  LD_LOCAL         R0, 88   # 0x104e
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1052
        LD_GLOBAL_IDX    R3, R9, R5, 0, 0   # 0x1056
        SETP_LT_NPI      P0, R0, R3, 96   # 0x105a
        BRA_PRED         0, L10ca   # 0x105e
        ADDI48           R3, R10, 27324   # 0x1062
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1068
        C_ADDI           R4, 1   # 0x106c
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x106e
        C_BRA            L10fc   # 0x1072
L1074:  C_MOV            R13, R7   # 0x1074
        C_MOV            R12, R6   # 0x1076
        ADDI             R1, R0, 1   # 0x1078
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x107c
        MOVI             R1, 12   # 0x1080
        MADLO            R0, R0, R1, R10   # 0x1084
        LD_LOCAL         R1, 88   # 0x1088
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x108c
        ADDI48           R2, R0, 19208   # 0x1090
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1096
        ADDI48           R2, R0, 19204   # 0x109a
        MOVI             R4, 1   # 0x10a0
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x10a4
        ADDI48           R0, R0, 19200   # 0x10a8
L10ae:  ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x10ae
        C_MOV            R1, R9   # 0x10b2
        C_MOV            R2, R10   # 0x10b4
        CALL             R14, 129738   # 0x10b6
        LD_LOCAL         R0, 72   # 0x10ba
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x10be
        C_MOV            R6, R12   # 0x10c2
        C_MOV            R7, R13   # 0x10c4
        BRA              L1338   # 0x10c6
L10ca:  ADDI             R4, R3, 1   # 0x10ca
        ST_GLOBAL_IDX    R4, R9, R5, 0, 0   # 0x10ce
        MOVI             R4, 12   # 0x10d2
        MADLO            R3, R3, R4, R10   # 0x10d6
        ADDI48           R4, R3, 19208   # 0x10da
        MOVI             R5, 0   # 0x10e0
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10e4
        ADDI48           R4, R3, 19204   # 0x10e8
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10ee
        ADDI48           R3, R3, 19200   # 0x10f2
        ST_GLOBAL_IDX    R0, R9, R3, 0, 0   # 0x10f8
L10fc:  MOVI             R3, 24   # 0x10fc
        MADLO            R1, R1, R3, R10   # 0x1100
        LD_GLOBAL_IDX    R3, R9, R1, 0, 12   # 0x1104
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1108
        BRA_PRED         0, L114a   # 0x110c
        MOVI             R2, 4095   # 0x1110
        SETP_LT_NP       P0, R0, R2, R0   # 0x1114
        BRA_PRED         0, L12cc   # 0x1118
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x111c
        SHLI             R2, R2, 16   # 0x1120
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1124
        SHRI             R4, R3, 16   # 0x1128
        C_OR             R2, R4   # 0x112c
        MOVI             R4, 65535   # 0x112e
        C_AND            R3, R4   # 0x1132
        C_ADD            R0, R3   # 0x1134
        MOVI             R3, 3   # 0x1136
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 0   # 0x113a
        LD_LOCAL         R5, 88   # 0x113e
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1142
        BRA              L12e0   # 0x1146
L114a:  ADDI48           R0, R10, 27324   # 0x114a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1150
        C_ADDI           R1, 1   # 0x1154
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1156
        BRA              L1338   # 0x115a
L115e:  ADDI48           R2, R10, 27280   # 0x115e
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1164
        MOVI             R3, 63   # 0x1168
        SETP_LT_NP       P0, R0, R3, R4   # 0x116c
        BRA_PRED         0, L11bc   # 0x1170
        ADDI             R3, R4, 1   # 0x1174
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1178
        MOVI             R2, 3   # 0x117c
        ST_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x1180
        ST_GLOBAL_IDX    R4, R9, R0, 0, 16   # 0x1184
        ST_LOCAL         R4, 44   # 0x1188
        SHLI             R0, R4, 2   # 0x118c
        C_ADD            R0, R10   # 0x1190
        ADDI48           R2, R0, 20356   # 0x1192
        ST_GLOBAL_IDX    R1, R9, R2, 0, 0   # 0x1198
        ADDI48           R1, R0, 20612   # 0x119c
        MOVI48           R2, 4294967295   # 0x11a2
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x11a8
        ADDI48           R0, R0, 20868   # 0x11ac
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x11b2
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x11b6
        C_BRA            L11da   # 0x11ba
L11bc:  ADDI48           R0, R10, 27324   # 0x11bc
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11c2
        C_ADDI           R1, 1   # 0x11c6
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11c8
        MOVI48           R0, 4294967295   # 0x11cc
L11d2:  ST_LOCAL         R0, 44   # 0x11d2
        MOVI             R0, 10   # 0x11d6
L11da:  ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x11da
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x11de
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x11e2
        C_MOV            R1, R9   # 0x11e6
        C_MOV            R2, R10   # 0x11e8
        ST_LOCAL         R6, 76   # 0x11ea
        ST_LOCAL         R7, 80   # 0x11ee
        CALL             R14, 128989   # 0x11f2
        LD_LOCAL         R0, 72   # 0x11f6
        LD_LOCAL         R1, 36   # 0x11fa
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x11fe
        LD_LOCAL         R2, 48   # 0x1202
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1206
        LD_LOCAL         R0, 76   # 0x120a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x120e
        LD_LOCAL         R2, 80   # 0x1212
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1216
        LD_LOCAL         R2, 40   # 0x121a
        CALL             R14, 128967   # 0x121e
        LD_LOCAL         R15, 32   # 0x1222
        SETP_LT_NPI      P0, R0, R15, 96   # 0x1226
        BRA_PRED         0, L125e   # 0x122a
        LD_LOCAL         R10, 40   # 0x122e
        ADDI48           R0, R10, 27324   # 0x1232
        LD_LOCAL         R9, 36   # 0x1238
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x123c
        C_ADDI           R1, 1   # 0x1240
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1242
        MOVI             R0, 1   # 0x1246
        LD_LOCAL         R6, 52   # 0x124a
        LD_LOCAL         R11, 48   # 0x124e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1252
        BRA_PRED         4, L12bc   # 0x1256
        BRA              L1360   # 0x125a
L125e:  SHLI             R0, R15, 4   # 0x125e
        LD_LOCAL         R10, 40   # 0x1262
        C_ADD            R0, R10   # 0x1266
        ADDI48           R1, R0, 17672   # 0x1268
        LD_LOCAL         R2, 44   # 0x126e
        LD_LOCAL         R9, 36   # 0x1272
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1276
        ADDI48           R1, R0, 17664   # 0x127a
        MOVI             R2, 3   # 0x1280
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1284
        ADDI48           R0, R0, 17676   # 0x1288
        LD_LOCAL         R11, 48   # 0x128e
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x1292
        SETP_EQ_NPI      P0, R0, R1, 11   # 0x1296
        MOVI             R1, 0   # 0x129a
        ADDI_P           R1, 0, R1, -1   # 0x129e
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x12a2
        MOVI             R0, 0   # 0x12a6
        SEL              R0, 0, R0, R2, R0   # 0x12aa
        C_ADDI           R15, 1   # 0x12ae
        LD_LOCAL         R6, 52   # 0x12b0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x12b4
        BRA_PRED         0, L1360   # 0x12b8
L12bc:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x12bc
        MOVI             R1, 96   # 0x12c0
        BRA_PRED         0, L0efe   # 0x12c4
        BRA              L1b42   # 0x12c8
L12cc:  ADDI48           R2, R10, 27324   # 0x12cc
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12d2
        C_ADDI           R3, 1   # 0x12d6
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12d8
        LD_LOCAL         R5, 88   # 0x12dc
L12e0:  ADDI             R2, R0, 1   # 0x12e0
        ST_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x12e4
        MOVI             R3, 4094   # 0x12e8
        SETP_LT_NP       P0, R0, R3, R0   # 0x12ec
        BRA_PRED         0, L131c   # 0x12f0
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x12f4
        SHLI             R0, R0, 16   # 0x12f8
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x12fc
        SHRI             R4, R3, 16   # 0x1300
        C_OR             R0, R4   # 0x1304
        MOVI             R4, 65535   # 0x1306
        C_AND            R3, R4   # 0x130a
        C_ADD            R2, R3   # 0x130c
        LD_GLOBAL_IDX    R1, R9, R1, 0, 16   # 0x130e
        SZ_GLOBAL_ST_8   R1, R0, R2, 0, 0   # 0x1312
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1316
        C_BRA            L132c   # 0x131a
L131c:  ADDI48           R0, R10, 27324   # 0x131c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1322
        C_ADDI           R1, 1   # 0x1326
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1328
L132c:  ADDI             R0, R2, 1   # 0x132c
        ST_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1330
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1334
L1338:  ST_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1338
        ST_LOCAL         R6, 76   # 0x133c
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1340
        ST_LOCAL         R7, 80   # 0x1344
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1348
        C_MOV            R1, R9   # 0x134c
        C_MOV            R2, R10   # 0x134e
        CALL             R14, 128814   # 0x1350
        LD_LOCAL         R10, 40   # 0x1354
        LD_LOCAL         R9, 36   # 0x1358
        LD_LOCAL         R15, 32   # 0x135c
L1360:  SHLI             R0, R15, 4   # 0x1360
        ADD              R1, R10, R0, R0   # 0x1364
        ADDI48           R1, R1, 17648   # 0x1368
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x136e
        ADDI             R1, R1, -4   # 0x1372
        MOVI             R2, 2   # 0x1376
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x137a
        BRA_PRED         0, L13ca   # 0x137e
        LD_LOCAL         R1, 64   # 0x1382
        ADD              R13, R1, R0, R0   # 0x1386
L138a:  ST_LOCAL         R15, 32   # 0x138a
        C_MOV            R1, R9   # 0x138e
        C_MOV            R2, R10   # 0x1390
        C_MOV            R3, R9   # 0x1392
        C_MOV            R4, R13   # 0x1394
        CALL             R14, 129936   # 0x1396
        LD_LOCAL         R15, 32   # 0x139a
        LD_LOCAL         R10, 40   # 0x139e
        LD_LOCAL         R9, 36   # 0x13a2
        ADDI             R15, R15, -1   # 0x13a6
        SHLI             R0, R15, 4   # 0x13aa
        C_ADD            R0, R10   # 0x13ae
        ADDI48           R0, R0, 17648   # 0x13b0
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x13b6
        ADDI             R13, R13, -16   # 0x13ba
        ADDI             R0, R0, -4   # 0x13be
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x13c2
        BRA_PRED         0, L138a   # 0x13c6
L13ca:  LD_LOCAL         R0, 48   # 0x13ca
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x13ce
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x13d2
        BRA_PRED         0, L13e8   # 0x13d6
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x13da
        BRA_PRED         4, L13ee   # 0x13de
        MOVI             R5, 2   # 0x13e2
        C_BRA            L1448   # 0x13e6
L13e8:  MOVI             R5, 1   # 0x13e8
        C_BRA            L1448   # 0x13ec
L13ee:  ADDI             R0, R2, -22   # 0x13ee
        MOVI             R1, 15   # 0x13f2
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x13f6
        MOVI             R5, 0   # 0x13fa
        BRA_PRED         0, L1448   # 0x13fe
        MOVI             R0, 24   # 0x1402
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x1406
        BRA_PRED         0, L1414   # 0x140a
        ADDI             R5, R2, -19   # 0x140e
        C_BRA            L1448   # 0x1412
L1414:  MOVI             R5, 6   # 0x1414
        SETP_LT_U_NPI    P0, R0, R2, 27   # 0x1418
        BRA_PRED         0, L1448   # 0x141c
        SETP_LT_U_NPI    P0, R0, R2, 35   # 0x1420
        MOVI             R0, 10   # 0x1424
        MOVI             R1, 9   # 0x1428
        SEL              R5, 0, R1, R0, R0   # 0x142c
        SETP_LT_U_NPI    P0, R0, R2, 33   # 0x1430
        MOVI             R0, 8   # 0x1434
        MOV_P            R5, 0, R0, R0, R0   # 0x1438
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x143c
        MOVI             R0, 7   # 0x1440
        MOV_P            R5, 0, R0, R0, R0   # 0x1444
L1448:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x1448
        BRA_PRED         0, L153e   # 0x144c
        ST_LOCAL         R2, 68   # 0x1450
        SHLI             R0, R15, 4   # 0x1454
        LD_LOCAL         R1, 64   # 0x1458
        ADD              R13, R1, R0, R0   # 0x145c
        ST_LOCAL         R5, 44   # 0x1460
L1464:  SHLI             R0, R15, 4   # 0x1464
        ADD              R1, R10, R0, R0   # 0x1468
        ADDI48           R0, R1, 17648   # 0x146c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1472
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x1476
        BRA_PRED         0, L148c   # 0x147a
        SETP_EQ_NPI      P0, R0, R0, 21   # 0x147e
        BRA_PRED         4, L1492   # 0x1482
        MOVI             R2, 2   # 0x1486
        C_BRA            L14ec   # 0x148a
L148c:  MOVI             R2, 1   # 0x148c
        C_BRA            L14ec   # 0x1490
L1492:  ADDI             R2, R0, -22   # 0x1492
        MOVI             R3, 15   # 0x1496
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x149a
        MOVI             R2, 0   # 0x149e
        BRA_PRED         0, L14ec   # 0x14a2
        MOVI             R2, 24   # 0x14a6
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x14aa
        BRA_PRED         0, L14b8   # 0x14ae
        ADDI             R2, R0, -19   # 0x14b2
        C_BRA            L14ec   # 0x14b6
L14b8:  MOVI             R2, 6   # 0x14b8
        SETP_LT_U_NPI    P0, R0, R0, 27   # 0x14bc
        BRA_PRED         0, L14ec   # 0x14c0
        SETP_LT_U_NPI    P0, R0, R0, 35   # 0x14c4
        MOVI             R2, 10   # 0x14c8
        MOVI             R3, 9   # 0x14cc
        SEL              R2, 0, R3, R2, R0   # 0x14d0
        SETP_LT_U_NPI    P0, R0, R0, 33   # 0x14d4
        MOVI             R3, 8   # 0x14d8
        MOV_P            R2, 0, R3, R0, R0   # 0x14dc
        SETP_LT_U_NPI    P0, R0, R0, 31   # 0x14e0
        MOVI             R0, 7   # 0x14e4
        MOV_P            R2, 0, R0, R0, R0   # 0x14e8
L14ec:  SETP_LT_U_NP     P0, R0, R2, R5   # 0x14ec
        ST_LOCAL         R15, 32   # 0x14f0
        BRA_PRED         0, L151e   # 0x14f4
        C_MOV            R1, R9   # 0x14f8
        C_MOV            R2, R10   # 0x14fa
        C_MOV            R3, R9   # 0x14fc
        C_MOV            R4, R13   # 0x14fe
        CALL             R14, 129755   # 0x1500
        LD_LOCAL         R5, 44   # 0x1504
        LD_LOCAL         R15, 32   # 0x1508
        LD_LOCAL         R10, 40   # 0x150c
        LD_LOCAL         R9, 36   # 0x1510
        ADDI             R13, R13, -16   # 0x1514
        ADDI             R15, R15, -1   # 0x1518
        C_BRA            L1464   # 0x151c
L151e:  SETP_LT_NPI      P0, R0, R15, 96   # 0x151e
        BRA_PRED         0, L15d2   # 0x1522
        ADDI48           R0, R10, 27324   # 0x1526
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x152c
        C_ADDI           R1, 1   # 0x1530
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1532
        MOVI             R0, 1   # 0x1536
        BRA              L1804   # 0x153a
L153e:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x153e
        BRA_PRED         0, L154e   # 0x1542
        SETP_NE_NPI      P0, R0, R2, 11   # 0x1546
        BRA_PRED         0, L1a5e   # 0x154a
L154e:  ST_LOCAL         R2, 68   # 0x154e
        SHLI             R0, R15, 4   # 0x1552
        LD_LOCAL         R1, 64   # 0x1556
        ADD              R13, R1, R0, R0   # 0x155a
L155e:  SHLI             R0, R15, 4   # 0x155e
        ADD              R1, R10, R0, R0   # 0x1562
        ADDI48           R0, R1, 17648   # 0x1566
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x156c
        MOVI             R2, 1   # 0x1570
        ANDI             R3, R0, -2   # 0x1574
        SETP_EQ_NPI      P0, R0, R3, 20   # 0x1578
        BRA_PRED         0, L15a4   # 0x157c
        ADDI             R2, R0, -22   # 0x1580
        MOVI             R3, 15   # 0x1584
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x1588
        MOVI             R2, 0   # 0x158c
        BRA_PRED         0, L15a4   # 0x1590
        ADDI             R2, R0, -19   # 0x1594
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1598
        MOVI             R3, 1   # 0x159c
        SEL              R2, 0, R2, R3, R0   # 0x15a0
L15a4:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x15a4
        ST_LOCAL         R15, 32   # 0x15a8
        BRA_PRED         0, L1652   # 0x15ac
        C_MOV            R1, R9   # 0x15b0
        C_MOV            R2, R10   # 0x15b2
        C_MOV            R3, R9   # 0x15b4
        C_MOV            R4, R13   # 0x15b6
        CALL             R14, 129663   # 0x15b8
        LD_LOCAL         R15, 32   # 0x15bc
        LD_LOCAL         R10, 40   # 0x15c0
        LD_LOCAL         R9, 36   # 0x15c4
        ADDI             R13, R13, -16   # 0x15c8
        ADDI             R15, R15, -1   # 0x15cc
        C_BRA            L155e   # 0x15d0
L15d2:  ADDI48           R0, R1, 17668   # 0x15d2
        MOVI             R2, 0   # 0x15d8
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x15dc
        ADDI48           R1, R1, 17664   # 0x15e0
        LD_LOCAL         R2, 68   # 0x15e6
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x15ea
        ANDI             R1, R2, -2   # 0x15ee
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15f2
        LD_LOCAL         R7, 48   # 0x15f6
        LD_LOCAL         R14, 72   # 0x15fa
        BRA_PRED         0, L17d2   # 0x15fe
        LD_LOCAL         R15, 88   # 0x1602
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1606
        MOVI             R1, 4095   # 0x160a
        SETP_LT_NP       P0, R0, R1, R3   # 0x160e
        LD_LOCAL         R8, 96   # 0x1612
        LD_LOCAL         R11, 92   # 0x1616
        BRA_PRED         0, L16ce   # 0x161a
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x161e
        MOVI             R1, 8   # 0x1622
        MOVI             R2, 9   # 0x1626
        SEL              R1, 0, R1, R2, R0   # 0x162a
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x162e
        SHLI             R2, R2, 16   # 0x1632
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1636
        SHRI             R5, R4, 16   # 0x163a
        C_OR             R2, R5   # 0x163e
        MOVI             R5, 65535   # 0x1640
        C_AND            R4, R5   # 0x1644
        C_ADD            R3, R4   # 0x1646
        SZ_GLOBAL_ST_8   R1, R2, R3, 0, 0   # 0x1648
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x164c
        C_BRA            L16de   # 0x1650
L1652:  LD_LOCAL         R2, 68   # 0x1652
        SETP_NE_NPI      P0, R0, R2, 11   # 0x1656
        BRA_PRED         0, L16a2   # 0x165a
        SETP_NE_NPI      P0, R0, R0, 2   # 0x165e
        BRA_PRED         0, L16a2   # 0x1662
        LD_LOCAL         R0, 72   # 0x1666
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x166a
        LD_LOCAL         R1, 48   # 0x166e
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1672
        LD_LOCAL         R0, 76   # 0x1676
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x167a
        LD_LOCAL         R1, 80   # 0x167e
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1682
        C_MOV            R1, R9   # 0x1686
        C_MOV            R2, R10   # 0x1688
        CALL             R14, 128401   # 0x168a
        LD_LOCAL         R15, 32   # 0x168e
        LD_LOCAL         R10, 40   # 0x1692
        LD_LOCAL         R9, 36   # 0x1696
        MOVI             R0, 7   # 0x169a
        BRA              L1a4e   # 0x169e
L16a2:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x16a2
        LD_LOCAL         R7, 48   # 0x16a6
        LD_LOCAL         R14, 72   # 0x16aa
        BRA_PRED         0, L180c   # 0x16ae
        SETP_NE_NPI      P0, R0, R0, 1   # 0x16b2
        LD_LOCAL         R6, 52   # 0x16b6
        BRA_PRED         0, L19ae   # 0x16ba
        MOVI             R0, 0   # 0x16be
        LD_PRED_LOCAL    1, 60   # 0x16c2
        BRA_PRED         4, L1b18   # 0x16c6
        BRA              L1a5e   # 0x16ca
L16ce:  ADDI48           R1, R10, 27324   # 0x16ce
        LD_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16d4
        C_ADDI           R2, 1   # 0x16d8
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16da
L16de:  ADDI             R1, R3, 1   # 0x16de
        ST_GLOBAL_IDX    R1, R9, R15, 0, 0   # 0x16e2
        MOVI48           R2, 4294967293   # 0x16e6
        C_SUB            R2, R3   # 0x16ec
        MOVI             R4, 4094   # 0x16ee
        SETP_LT_NP       P0, R0, R4, R3   # 0x16f2
        BRA_PRED         0, L171e   # 0x16f6
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x16fa
        SHLI             R3, R3, 16   # 0x16fe
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1702
        SHRI             R5, R4, 16   # 0x1706
        C_OR             R3, R5   # 0x170a
        MOVI             R5, 65535   # 0x170c
        C_AND            R4, R5   # 0x1710
        C_ADD            R4, R1   # 0x1712
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x1714
        LD_GLOBAL_IDX    R4, R9, R15, 0, 0   # 0x1718
        C_BRA            L1730   # 0x171c
L171e:  ADDI48           R3, R10, 27324   # 0x171e
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1724
        C_ADDI           R4, 1   # 0x1728
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x172a
        C_MOV            R4, R1   # 0x172e
L1730:  ADDI             R3, R4, 1   # 0x1730
        ST_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1734
        MOVI             R5, 4094   # 0x1738
        SETP_LT_NP       P0, R0, R5, R4   # 0x173c
        BRA_PRED         0, L176a   # 0x1740
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x1744
        SHLI             R4, R4, 16   # 0x1748
        LD_GLOBAL_IDX    R5, R9, R11, 0, 0   # 0x174c
        SHRI             R6, R5, 16   # 0x1750
        C_OR             R4, R6   # 0x1754
        MOVI             R6, 65535   # 0x1756
        C_AND            R5, R6   # 0x175a
        C_ADD            R3, R5   # 0x175c
        C_SHRI           R2, 8   # 0x175e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x1760
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1764
        C_BRA            L177a   # 0x1768
L176a:  ADDI48           R2, R10, 27324   # 0x176a
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1770
        C_ADDI           R4, 1   # 0x1774
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1776
L177a:  ADDI             R2, R3, 1   # 0x177a
        ST_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x177e
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1782
        MOVI             R0, 4094   # 0x1786
        SETP_LT_NP       P0, R0, R0, R3   # 0x178a
        BRA_PRED         4, L17a4   # 0x178e
        ADDI48           R0, R10, 27324   # 0x1792
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1798
        C_ADDI           R1, 1   # 0x179c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x179e
        C_BRA            L17ca   # 0x17a2
L17a4:  LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x17a4
        SHLI             R0, R0, 16   # 0x17a8
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x17ac
        SHRI             R3, R1, 16   # 0x17b0
        C_OR             R0, R3   # 0x17b4
        MOVI             R3, 65535   # 0x17b6
        C_AND            R1, R3   # 0x17ba
        C_ADD            R1, R2   # 0x17bc
        MOVI             R2, 5   # 0x17be
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x17c2
        LD_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17c6
L17ca:  ADDI             R0, R2, 1   # 0x17ca
        ST_GLOBAL_IDX    R0, R9, R15, 0, 0   # 0x17ce
L17d2:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x17d2
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x17d6
        LD_LOCAL         R0, 76   # 0x17da
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x17de
        LD_LOCAL         R1, 80   # 0x17e2
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x17e6
        C_MOV            R1, R9   # 0x17ea
        C_MOV            R2, R10   # 0x17ec
        CALL             R14, 128223   # 0x17ee
        LD_LOCAL         R10, 40   # 0x17f2
        LD_LOCAL         R9, 36   # 0x17f6
        MOVI             R0, 6   # 0x17fa
        LD_LOCAL         R15, 32   # 0x17fe
        C_ADDI           R15, 1   # 0x1802
L1804:  LD_LOCAL         R6, 52   # 0x1804
        BRA              L1b18   # 0x1808
L180c:  ADDI48           R0, R1, 17660   # 0x180c
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1812
        C_ADDI           R2, 1   # 0x1816
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1818
        LD_LOCAL         R3, 68   # 0x181c
        SETP_NE_NPI      P0, R0, R3, 14   # 0x1820
        BRA_PRED         0, L185c   # 0x1824
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1828
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x182c
        LD_LOCAL         R0, 76   # 0x1830
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1834
        LD_LOCAL         R1, 80   # 0x1838
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x183c
        C_MOV            R1, R9   # 0x1840
        C_MOV            R2, R10   # 0x1842
        CALL             R14, 128180   # 0x1844
        LD_LOCAL         R15, 32   # 0x1848
        LD_LOCAL         R10, 40   # 0x184c
        LD_LOCAL         R9, 36   # 0x1850
        MOVI             R0, 6   # 0x1854
        BRA              L1a52   # 0x1858
L185c:  ADDI48           R1, R1, 17656   # 0x185c
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1862
        SETP_LT_NPI      P0, R0, R3, 0   # 0x1866
        LD_LOCAL         R6, 52   # 0x186a
        LD_LOCAL         R11, 92   # 0x186e
        BRA_PRED         0, L19a2   # 0x1872
        LD_LOCAL         R8, 88   # 0x1876
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x187a
        MOVI             R3, 4095   # 0x187e
        SETP_LT_NP       P0, R0, R3, R2   # 0x1882
        BRA_PRED         0, L18b6   # 0x1886
        LD_LOCAL         R3, 96   # 0x188a
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x188e
        SHLI             R3, R3, 16   # 0x1892
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1896
        SHRI             R5, R4, 16   # 0x189a
        C_OR             R3, R5   # 0x189e
        MOVI             R5, 65535   # 0x18a0
        C_AND            R4, R5   # 0x18a4
        C_ADD            R2, R4   # 0x18a6
        MOVI             R4, 10   # 0x18a8
        SZ_GLOBAL_ST_8   R4, R3, R2, 0, 0   # 0x18ac
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18b0
        C_BRA            L18c6   # 0x18b4
L18b6:  ADDI48           R3, R10, 27324   # 0x18b6
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18bc
        C_ADDI           R4, 1   # 0x18c0
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18c2
L18c6:  C_ADDI           R2, 1   # 0x18c6
        ST_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18c8
        ADDI48           R4, R10, 23172   # 0x18cc
        LD_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x18d2
        MOVI             R5, 511   # 0x18d6
        SETP_LT_NP       P0, R0, R5, R3   # 0x18da
        BRA_PRED         0, L18fc   # 0x18de
        ADDI             R5, R3, 1   # 0x18e2
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x18e6
        C_SHLI           R3, 2   # 0x18ea
        C_ADD            R3, R10   # 0x18ec
        ADDI48           R3, R3, 21124   # 0x18ee
        ST_GLOBAL_IDX    R2, R9, R3, 0, 0   # 0x18f4
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18f8
L18fc:  LD_LOCAL         R8, 96   # 0x18fc
        MOVI             R3, 4095   # 0x1900
        SETP_LT_NP       P0, R0, R3, R2   # 0x1904
        BRA_PRED         0, L1938   # 0x1908
        LD_GLOBAL_IDX    R3, R9, R11, 0, 0   # 0x190c
        MOVI             R4, 65535   # 0x1910
        C_AND            R4, R3   # 0x1914
        SHRI             R3, R3, 16   # 0x1916
        LD_GLOBAL_IDX    R5, R9, R8, 0, 0   # 0x191a
        SHLI             R5, R5, 16   # 0x191e
        C_OR             R3, R5   # 0x1922
        C_ADD            R2, R4   # 0x1924
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1926
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x192a
        LD_LOCAL         R5, 88   # 0x192e
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1932
        C_BRA            L194c   # 0x1936
L1938:  ADDI48           R1, R10, 27324   # 0x1938
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x193e
        C_ADDI           R3, 1   # 0x1942
        ST_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1944
        LD_LOCAL         R5, 88   # 0x1948
L194c:  ADDI             R1, R2, 1   # 0x194c
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1950
        MOVI             R3, 4094   # 0x1954
        SETP_LT_NP       P0, R0, R3, R2   # 0x1958
        BRA_PRED         0, L1988   # 0x195c
        LD_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1960
        MOVI             R3, 65535   # 0x1964
        C_AND            R3, R2   # 0x1968
        SHRI             R2, R2, 16   # 0x196a
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x196e
        SHLI             R4, R4, 16   # 0x1972
        C_OR             R2, R4   # 0x1976
        C_ADD            R1, R3   # 0x1978
        LD_GLOBAL_IDX    R3, R9, R0, 0, 0   # 0x197a
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x197e
        LD_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1982
        C_BRA            L1998   # 0x1986
L1988:  ADDI48           R2, R10, 27324   # 0x1988
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x198e
        C_ADDI           R3, 1   # 0x1992
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1994
L1998:  C_ADDI           R1, 1   # 0x1998
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x199a
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x199e
L19a2:  LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19a2
        SETP_LE_NP       P0, R0, R2, R0   # 0x19a6
        BRA_PRED         0, L19cc   # 0x19aa
L19ae:  ADDI48           R0, R10, 27324   # 0x19ae
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19b4
        C_ADDI           R1, 1   # 0x19b8
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19ba
        MOVI             R0, 1   # 0x19be
        LD_PRED_LOCAL    1, 56   # 0x19c2
        BRA_PRED         4, L1b18   # 0x19c6
        C_BRA            L1a5e   # 0x19ca
L19cc:  C_SUB            R0, R2   # 0x19cc
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19ce
        SETP_LT_NPI      P0, R0, R0, 96   # 0x19d2
        BRA_PRED         0, L19ec   # 0x19d6
        ADDI48           R0, R10, 27324   # 0x19da
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19e0
        C_ADDI           R1, 1   # 0x19e4
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19e6
        C_BRA            L1a1e   # 0x19ea
L19ec:  ADDI             R1, R0, 1   # 0x19ec
        ST_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x19f0
        MOVI             R1, 12   # 0x19f4
        MADLO            R0, R0, R1, R10   # 0x19f8
        ADDI48           R1, R0, 19208   # 0x19fc
        MOVI             R2, 0   # 0x1a02
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a06
        ADDI48           R1, R0, 19204   # 0x1a0a
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a10
        ADDI48           R0, R0, 19200   # 0x1a14
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1a1a
L1a1e:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1a1e
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1a22
        LD_LOCAL         R0, 76   # 0x1a26
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a2a
        LD_LOCAL         R1, 80   # 0x1a2e
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1a32
        C_MOV            R1, R9   # 0x1a36
        C_MOV            R2, R10   # 0x1a38
        CALL             R14, 127929   # 0x1a3a
        LD_LOCAL         R10, 40   # 0x1a3e
        LD_LOCAL         R9, 36   # 0x1a42
        MOVI             R0, 7   # 0x1a46
        LD_LOCAL         R15, 32   # 0x1a4a
L1a4e:  ADDI             R15, R15, -1   # 0x1a4e
L1a52:  LD_PRED_LOCAL    1, 56   # 0x1a52
        LD_LOCAL         R6, 52   # 0x1a56
        BRA_PRED         4, L1b18   # 0x1a5a
L1a5e:  SHLI             R0, R15, 4   # 0x1a5e
        LD_LOCAL         R1, 64   # 0x1a62
        ADD              R13, R1, R0, R0   # 0x1a66
        ADDI             R3, R15, -1   # 0x1a6a
L1a6e:  SHLI             R0, R3, 4   # 0x1a6e
        C_ADD            R0, R10   # 0x1a72
        ADDI48           R0, R0, 17664   # 0x1a74
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a7a
        MOVI             R1, 1   # 0x1a7e
        ANDI             R2, R0, -2   # 0x1a82
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x1a86
        BRA_PRED         0, L1ab2   # 0x1a8a
        ADDI             R1, R0, -22   # 0x1a8e
        MOVI             R2, 15   # 0x1a92
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1a96
        MOVI             R1, 0   # 0x1a9a
        BRA_PRED         0, L1ab2   # 0x1a9e
        ADDI             R1, R0, -19   # 0x1aa2
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1aa6
        MOVI             R0, 1   # 0x1aaa
        SEL              R1, 0, R1, R0, R0   # 0x1aae
L1ab2:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1ab2
        BRA_PRED         0, L1ae0   # 0x1ab6
        C_MOV            R1, R9   # 0x1aba
        C_MOV            R2, R10   # 0x1abc
        ST_LOCAL         R3, 32   # 0x1abe
        C_MOV            R3, R9   # 0x1ac2
        C_MOV            R4, R13   # 0x1ac4
        CALL             R14, 129016   # 0x1ac6
        LD_LOCAL         R3, 32   # 0x1aca
        LD_LOCAL         R10, 40   # 0x1ace
        LD_LOCAL         R9, 36   # 0x1ad2
        ADDI             R13, R13, -16   # 0x1ad6
        ADDI             R3, R3, -1   # 0x1ada
        C_BRA            L1a6e   # 0x1ade
L1ae0:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1ae0
        LD_LOCAL         R6, 52   # 0x1ae4
        BRA_PRED         0, L1b00   # 0x1ae8
        LD_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1aec
        MOVI             R0, 1   # 0x1af0
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1af4
        MOVI             R15, 1   # 0x1af8
        BRA_PRED         0, L1b18   # 0x1afc
L1b00:  ADDI             R15, R3, 1   # 0x1b00
        ADDI48           R0, R10, 27324   # 0x1b04
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b0a
        C_ADDI           R1, 1   # 0x1b0e
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b10
        MOVI             R0, 1   # 0x1b14
L1b18:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x1b18
        BRA_PRED         0, L1360   # 0x1b1c
        SETP_EQ_NPI      P0, R0, R0, 6   # 0x1b20
        MOVI             R1, 96   # 0x1b24
        LD_LOCAL         R11, 48   # 0x1b28
        BRA_PRED         0, L0efe   # 0x1b2c
        C_BRA            L1b42   # 0x1b30
L1b32:  ADDI48           R0, R10, 27324   # 0x1b32
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b38
        C_ADDI           R1, 1   # 0x1b3c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b3e
L1b42:  LD_LOCAL         R14, 84   # 0x1b42
        C_RET            224   # 0x1b46
        ST_LOCAL         R14, 164   # 0x1b48
        ST_LOCAL         R3, 160   # 0x1b4c
        ST_LOCAL         R1, 128   # 0x1b50
        ADDI48           R0, R2, 16384   # 0x1b54
        MOVI             R3, 0   # 0x1b5a
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b5e
        ADDI48           R0, R2, 27284   # 0x1b62
        ST_LOCAL         R0, 148   # 0x1b68
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b6c
        ADDI48           R3, R2, 16388   # 0x1b70
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b76
        ADDI48           R0, R2, 27292   # 0x1b7a
        ST_LOCAL         R0, 152   # 0x1b80
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b84
        ADDI48           R3, R2, 16392   # 0x1b88
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b8e
        ADDI48           R0, R2, 27336   # 0x1b92
        ST_LOCAL         R0, 140   # 0x1b98
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b9c
        ADDI48           R3, R2, 27328   # 0x1ba0
        ST_LOCAL         R3, 136   # 0x1ba6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1baa
        ADDI48           R0, R2, 27340   # 0x1bae
        ST_LOCAL         R0, 144   # 0x1bb4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bb8
        ADDI48           R3, R2, 27332   # 0x1bbc
        ST_LOCAL         R3, 124   # 0x1bc2
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bc6
        ADDI48           R3, R2, 27288   # 0x1bca
        ST_LOCAL         R2, 132   # 0x1bd0
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bd4
        C_ADDI           R0, 1   # 0x1bd8
        ST_LOCAL         R3, 156   # 0x1bda
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bde
        CALL             R14, 127717   # 0x1be2
        LD_LOCAL         R11, 136   # 0x1be6
        LD_LOCAL         R10, 128   # 0x1bea
        LD_LOCAL         R9, 132   # 0x1bee
        ADDI48           R0, R9, 27324   # 0x1bf2
        ST_LOCAL         R0, 120   # 0x1bf8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1bfc
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c00
        BRA_PRED         0, L2e42   # 0x1c04
        MOVI             R13, 20   # 0x1c08
        MOVI             R14, 65535   # 0x1c0c
        MOVI             R15, 4094   # 0x1c10
        MOVI48           R8, 4294967295   # 0x1c14
        MOVI             R7, 1   # 0x1c1a
L1c1e:  LD_GLOBAL_IDX    R4, R10, R11, 0, 0   # 0x1c1e
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c22
        BRA_PRED         0, L1c6a   # 0x1c26
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c2a
        ADDI48           R6, R9, 27360   # 0x1c2e
        ADDI48           R5, R9, 27352   # 0x1c34
        ADDI48           R0, R9, 27356   # 0x1c3a
        ST_LOCAL         R0, 100   # 0x1c40
        ST_LOCAL         R6, 108   # 0x1c44
        ST_LOCAL         R5, 104   # 0x1c48
        BRA_PRED         0, L1c8a   # 0x1c4c
        MADLO            R0, R7, R13, R9   # 0x1c50
        ADDI48           R0, R0, 16364   # 0x1c54
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c5a
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1c5e
        BRA_PRED         4, L1c72   # 0x1c62
        BRA              L27e6   # 0x1c66
L1c6a:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c6a
        BRA_PRED         0, L1cd6   # 0x1c6e
L1c72:  MOVI             R0, 1   # 0x1c72
        LD_LOCAL         R1, 120   # 0x1c76
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1c7a
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1c7e
        BRA_PRED         4, L2e2a   # 0x1c82
        BRA              L2e32   # 0x1c86
L1c8a:  ST_LOCAL         R7, 116   # 0x1c8a
        MOVI             R0, 3   # 0x1c8e
        SETP_LT_NP       P0, R0, R0, R4   # 0x1c92
        LD_LOCAL         R1, 140   # 0x1c96
        LD_LOCAL         R7, 124   # 0x1c9a
        BRA_PRED         4, L1d68   # 0x1c9e
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1ca2
        BRA_PRED         0, L1cba   # 0x1ca6
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1caa
        BRA_PRED         0, L1eb4   # 0x1cae
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1cb2
        BRA_PRED         0, L1fb2   # 0x1cb6
L1cba:  LD_LOCAL         R0, 116   # 0x1cba
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1cbe
        BRA_PRED         0, L1f1e   # 0x1cc2
        MOVI             R0, 1   # 0x1cc6
        LD_LOCAL         R1, 120   # 0x1cca
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1cce
        BRA              L2e1e   # 0x1cd2
L1cd6:  MADLO            R0, R7, R13, R9   # 0x1cd6
        ADDI48           R1, R0, 16384   # 0x1cda
        MOVI             R2, 1   # 0x1ce0
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1ce4
        LD_LOCAL         R1, 148   # 0x1ce8
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1cec
        ADDI48           R2, R0, 16388   # 0x1cf0
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1cf6
        ADDI48           R0, R0, 16392   # 0x1cfa
        LD_LOCAL         R1, 152   # 0x1d00
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d04
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1d08
        LD_LOCAL         R0, 140   # 0x1d0c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d10
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d14
        LD_LOCAL         R0, 144   # 0x1d18
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d1c
        LD_LOCAL         R1, 124   # 0x1d20
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d24
        LD_LOCAL         R1, 156   # 0x1d28
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d2c
        C_ADDI           R0, 1   # 0x1d30
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d32
        C_MOV            R1, R10   # 0x1d36
        C_MOV            R2, R9   # 0x1d38
        ST_LOCAL         R7, 116   # 0x1d3a
        CALL             R14, 127543   # 0x1d3e
        LD_LOCAL         R7, 116   # 0x1d42
        MOVI48           R8, 4294967295   # 0x1d46
        MOVI             R15, 4094   # 0x1d4c
        MOVI             R14, 65535   # 0x1d50
        MOVI             R13, 20   # 0x1d54
        LD_LOCAL         R11, 136   # 0x1d58
        LD_LOCAL         R10, 128   # 0x1d5c
        LD_LOCAL         R9, 132   # 0x1d60
        BRA              L2292   # 0x1d64
L1d68:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d68
        BRA_PRED         0, L1f86   # 0x1d6c
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d70
        BRA_PRED         4, L1fb2   # 0x1d74
        LD_LOCAL         R0, 144   # 0x1d78
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d7c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1d80
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d84
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d88
        C_MOV            R1, R10   # 0x1d8c
        C_MOV            R2, R9   # 0x1d8e
        CALL             R14, 127502   # 0x1d90
        LD_LOCAL         R11, 136   # 0x1d94
        LD_LOCAL         R10, 128   # 0x1d98
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d9c
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1da0
        BRA_PRED         4, L22a4   # 0x1da4
        LD_LOCAL         R0, 144   # 0x1da8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dac
        LD_LOCAL         R2, 124   # 0x1db0
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1db4
        ST_LOCAL         R1, 112   # 0x1db8
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x1dbc
        LD_LOCAL         R0, 140   # 0x1dc0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dc4
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1dc8
        C_MOV            R1, R10   # 0x1dcc
        LD_LOCAL         R2, 132   # 0x1dce
        CALL             R14, 127469   # 0x1dd2
        LD_LOCAL         R11, 136   # 0x1dd6
        LD_LOCAL         R10, 128   # 0x1dda
        LD_GLOBAL_IDX    R12, R10, R11, 0, 0   # 0x1dde
        SETP_NE_NPI      P0, R0, R12, 16   # 0x1de2
        BRA_PRED         0, L1e2c   # 0x1de6
        LD_LOCAL         R0, 140   # 0x1dea
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dee
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1df2
        LD_LOCAL         R0, 144   # 0x1df6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dfa
        LD_LOCAL         R1, 124   # 0x1dfe
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1e02
        C_MOV            R1, R10   # 0x1e06
        LD_LOCAL         R2, 132   # 0x1e08
        ST_LOCAL         R12, 168   # 0x1e0c
        CALL             R14, 127438   # 0x1e10
        LD_LOCAL         R1, 128   # 0x1e14
        LD_LOCAL         R2, 132   # 0x1e18
        CALL             R14, 129087   # 0x1e1c
        LD_LOCAL         R12, 168   # 0x1e20
        LD_LOCAL         R11, 136   # 0x1e24
        LD_LOCAL         R10, 128   # 0x1e28
L1e2c:  MOVI             R0, 24   # 0x1e2c
        LD_LOCAL         R1, 112   # 0x1e30
        LD_LOCAL         R9, 132   # 0x1e34
        MADLO            R0, R1, R0, R9   # 0x1e38
        LD_LOCAL         R3, 152   # 0x1e3c
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x1e40
        ADDI             R2, R1, 1   # 0x1e44
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1e48
        LD_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x1e4c
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e50
        LD_LOCAL         R7, 124   # 0x1e54
        MOVI             R13, 20   # 0x1e58
        MOVI             R14, 65535   # 0x1e5c
        MOVI             R15, 4094   # 0x1e60
        MOVI48           R8, 4294967295   # 0x1e64
        LD_LOCAL         R6, 108   # 0x1e6a
        BRA_PRED         0, L1ea2   # 0x1e6e
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e72
        BRA_PRED         0, L1e8e   # 0x1e76
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x1e7a
        LD_LOCAL         R5, 156   # 0x1e7e
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x1e82
        SETP_NE_NP       P0, R0, R4, R5   # 0x1e86
        BRA_PRED         4, L1ea2   # 0x1e8a
L1e8e:  LD_LOCAL         R4, 148   # 0x1e8e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1e92
        MOVI             R5, 256   # 0x1e96
        SETP_LT_NP       P0, R0, R4, R5   # 0x1e9a
        BRA_PRED         0, L244e   # 0x1e9e
L1ea2:  LD_LOCAL         R4, 120   # 0x1ea2
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1ea6
        C_ADDI           R3, 1   # 0x1eaa
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1eac
        BRA              L24ae   # 0x1eb0
L1eb4:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1eb4
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1eb8
        LD_LOCAL         R0, 144   # 0x1ebc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ec0
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1ec4
        C_MOV            R1, R10   # 0x1ec8
        C_MOV            R2, R9   # 0x1eca
        CALL             R14, 127344   # 0x1ecc
        LD_LOCAL         R1, 128   # 0x1ed0
        LD_LOCAL         R2, 132   # 0x1ed4
        CALL             R14, 128993   # 0x1ed8
        LD_LOCAL         R6, 108   # 0x1edc
        LD_LOCAL         R10, 128   # 0x1ee0
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1ee4
        MOVI             R0, 4095   # 0x1ee8
        SETP_LT_NP       P0, R0, R0, R1   # 0x1eec
        BRA_PRED         0, L20aa   # 0x1ef0
        LD_LOCAL         R0, 100   # 0x1ef4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ef8
        SHLI             R0, R0, 16   # 0x1efc
        LD_LOCAL         R5, 104   # 0x1f00
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1f04
        SHRI             R3, R2, 16   # 0x1f08
        C_OR             R0, R3   # 0x1f0c
        MOVI             R14, 65535   # 0x1f0e
        C_AND            R2, R14   # 0x1f12
        C_ADD            R1, R2   # 0x1f14
        MOVI             R2, 11   # 0x1f16
        BRA              L2084   # 0x1f1a
L1f1e:  ST_LOCAL         R4, 168   # 0x1f1e
        LD_LOCAL         R0, 144   # 0x1f22
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f26
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f2a
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f2e
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f32
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1f36
        ST_LOCAL         R0, 112   # 0x1f3a
        C_MOV            R1, R10   # 0x1f3e
        C_MOV            R2, R9   # 0x1f40
        CALL             R14, 127285   # 0x1f42
        LD_LOCAL         R3, 136   # 0x1f46
        LD_LOCAL         R1, 128   # 0x1f4a
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f4e
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1f52
        BRA_PRED         4, L20de   # 0x1f56
        LD_LOCAL         R0, 140   # 0x1f5a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f5e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f62
        LD_LOCAL         R0, 144   # 0x1f66
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f6a
        LD_LOCAL         R2, 124   # 0x1f6e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f72
        LD_LOCAL         R2, 132   # 0x1f76
        CALL             R14, 127257   # 0x1f7a
        LD_LOCAL         R1, 128   # 0x1f7e
        BRA              L20ec   # 0x1f82
L1f86:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f86
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1f8a
        BRA_PRED         0, L1fb2   # 0x1f8e
        LD_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f92
        MOVI             R1, 24   # 0x1f96
        MADLO            R0, R0, R1, R9   # 0x1f9a
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x1f9e
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1fa2
        BRA_PRED         0, L22e0   # 0x1fa6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x1faa
        BRA              L22f0   # 0x1fae
L1fb2:  ANDI             R0, R4, -2   # 0x1fb2
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1fb6
        BRA_PRED         0, L2036   # 0x1fba
        LD_LOCAL         R1, 116   # 0x1fbe
L1fc2:  C_MOV            R3, R1   # 0x1fc2
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1fc4
        BRA_PRED         0, L22d0   # 0x1fc8
        ADDI             R1, R3, -1   # 0x1fcc
        MADLO            R0, R1, R13, R9   # 0x1fd0
        ADDI48           R2, R0, 16384   # 0x1fd4
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x1fda
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1fde
        BRA_PRED         4, L1fc2   # 0x1fe2
        SETP_NE_NPI      P0, R0, R4, 9   # 0x1fe6
        ST_LOCAL         R3, 112   # 0x1fea
        BRA_PRED         0, L2414   # 0x1fee
        ADDI48           R0, R0, 16392   # 0x1ff2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ff8
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x1ffc
        MOVI             R1, 4095   # 0x2000
        SETP_LT_NP       P0, R0, R1, R2   # 0x2004
        LD_LOCAL         R8, 100   # 0x2008
        BRA_PRED         0, L2582   # 0x200c
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2010
        SHLI             R1, R1, 16   # 0x2014
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2018
        SHRI             R4, R3, 16   # 0x201c
        C_OR             R1, R4   # 0x2020
        C_AND            R3, R14   # 0x2022
        C_ADD            R2, R3   # 0x2024
        MOVI             R3, 7   # 0x2026
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x202a
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x202e
        BRA              L258e   # 0x2032
L2036:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x2036
        BRA_PRED         0, L276c   # 0x203a
        C_MOV            R1, R10   # 0x203e
        C_MOV            R2, R9   # 0x2040
        CALL             R14, 128812   # 0x2042
        LD_LOCAL         R6, 108   # 0x2046
        LD_LOCAL         R10, 128   # 0x204a
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x204e
        MOVI             R0, 4095   # 0x2052
        SETP_LT_NP       P0, R0, R0, R1   # 0x2056
        BRA_PRED         0, L20aa   # 0x205a
        LD_LOCAL         R0, 100   # 0x205e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2062
        SHLI             R0, R0, 16   # 0x2066
        LD_LOCAL         R5, 104   # 0x206a
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x206e
        SHRI             R3, R2, 16   # 0x2072
        C_OR             R0, R3   # 0x2076
        MOVI             R14, 65535   # 0x2078
        C_AND            R2, R14   # 0x207c
        C_ADD            R1, R2   # 0x207e
        MOVI             R2, 5   # 0x2080
L2084:  SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x2084
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2088
        LD_LOCAL         R9, 132   # 0x208c
        LD_LOCAL         R11, 136   # 0x2090
        LD_LOCAL         R7, 124   # 0x2094
        MOVI             R13, 20   # 0x2098
        MOVI             R15, 4094   # 0x209c
        MOVI48           R8, 4294967295   # 0x20a0
        BRA              L2576   # 0x20a6
L20aa:  LD_LOCAL         R2, 120   # 0x20aa
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20ae
        C_ADDI           R0, 1   # 0x20b2
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20b4
        LD_LOCAL         R9, 132   # 0x20b8
        LD_LOCAL         R11, 136   # 0x20bc
        LD_LOCAL         R7, 124   # 0x20c0
        MOVI             R13, 20   # 0x20c4
        MOVI             R14, 65535   # 0x20c8
        MOVI             R15, 4094   # 0x20cc
        MOVI48           R8, 4294967295   # 0x20d0
        LD_LOCAL         R5, 104   # 0x20d6
        BRA              L2576   # 0x20da
L20de:  LD_LOCAL         R2, 120   # 0x20de
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20e2
        C_ADDI           R0, 1   # 0x20e6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20e8
L20ec:  LD_LOCAL         R2, 132   # 0x20ec
        CALL             R14, 128725   # 0x20f0
        LD_LOCAL         R10, 128   # 0x20f4
        LD_LOCAL         R11, 136   # 0x20f8
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x20fc
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x2100
        BRA_PRED         4, L2138   # 0x2104
        LD_LOCAL         R0, 140   # 0x2108
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x210c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2110
        LD_LOCAL         R0, 144   # 0x2114
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2118
        LD_LOCAL         R1, 124   # 0x211c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2120
        C_MOV            R1, R10   # 0x2124
        LD_LOCAL         R2, 132   # 0x2126
        CALL             R14, 127041   # 0x212a
        LD_LOCAL         R11, 136   # 0x212e
        LD_LOCAL         R10, 128   # 0x2132
        C_BRA            L2146   # 0x2136
L2138:  LD_LOCAL         R1, 120   # 0x2138
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x213c
        C_ADDI           R0, 1   # 0x2140
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2142
L2146:  MOVI             R13, 20   # 0x2146
        MOVI             R14, 65535   # 0x214a
        MOVI             R15, 4094   # 0x214e
        MOVI48           R8, 4294967295   # 0x2152
        LD_LOCAL         R7, 116   # 0x2158
        LD_LOCAL         R6, 108   # 0x215c
        LD_LOCAL         R5, 104   # 0x2160
        LD_LOCAL         R0, 168   # 0x2164
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x2168
        MOVI             R0, 4   # 0x216c
        MOVI             R1, 2   # 0x2170
        SEL              R1, 0, R1, R0, R0   # 0x2174
        LD_LOCAL         R9, 132   # 0x2178
        MADLO            R0, R7, R13, R9   # 0x217c
        ADDI48           R2, R0, 16384   # 0x2180
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2186
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x218a
        MOVI             R1, 4095   # 0x218e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2192
        BRA_PRED         0, L21c2   # 0x2196
        LD_LOCAL         R1, 100   # 0x219a
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x219e
        SHLI             R1, R1, 16   # 0x21a2
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x21a6
        SHRI             R4, R2, 16   # 0x21aa
        C_OR             R1, R4   # 0x21ae
        C_AND            R2, R14   # 0x21b0
        C_ADD            R2, R3   # 0x21b2
        MOVI             R3, 6   # 0x21b4
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x21b8
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21bc
        C_BRA            L21d0   # 0x21c0
L21c2:  LD_LOCAL         R2, 120   # 0x21c2
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21c6
        C_ADDI           R1, 1   # 0x21ca
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21cc
L21d0:  ADDI             R1, R3, 1   # 0x21d0
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x21d4
        MOVI48           R2, 4294967293   # 0x21d8
        C_SUB            R2, R3   # 0x21de
        SETP_LT_NP       P0, R0, R15, R3   # 0x21e0
        BRA_PRED         0, L220c   # 0x21e4
        LD_LOCAL         R3, 100   # 0x21e8
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x21ec
        SHLI             R3, R3, 16   # 0x21f0
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x21f4
        SHRI             R5, R4, 16   # 0x21f8
        C_OR             R3, R5   # 0x21fc
        C_AND            R4, R14   # 0x21fe
        C_ADD            R4, R1   # 0x2200
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2202
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2206
        C_BRA            L221c   # 0x220a
L220c:  LD_LOCAL         R4, 120   # 0x220c
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2210
        C_ADDI           R3, 1   # 0x2214
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2216
        C_MOV            R4, R1   # 0x221a
L221c:  ADDI             R3, R4, 1   # 0x221c
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2220
        SETP_LT_NP       P0, R0, R15, R4   # 0x2224
        BRA_PRED         0, L225a   # 0x2228
        LD_LOCAL         R4, 100   # 0x222c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2230
        SHLI             R4, R4, 16   # 0x2234
        LD_LOCAL         R5, 104   # 0x2238
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x223c
        SHRI             R6, R5, 16   # 0x2240
        C_OR             R4, R6   # 0x2244
        LD_LOCAL         R6, 108   # 0x2246
        C_AND            R5, R14   # 0x224a
        C_ADD            R3, R5   # 0x224c
        C_SHRI           R2, 8   # 0x224e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2250
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2254
        C_BRA            L2268   # 0x2258
L225a:  LD_LOCAL         R4, 120   # 0x225a
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x225e
        C_ADDI           R2, 1   # 0x2262
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2264
L2268:  LD_LOCAL         R4, 112   # 0x2268
        ADDI             R2, R3, 1   # 0x226c
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2270
        ADDI48           R2, R0, 16396   # 0x2274
        ST_GLOBAL_IDX    R8, R10, R2, 0, 0   # 0x227a
        ADDI48           R2, R0, 16392   # 0x227e
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x2284
        ADDI48           R0, R0, 16388   # 0x2288
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x228e
L2292:  MOVI             R0, 3   # 0x2292
        C_ADDI           R7, 1   # 0x2296
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2298
        BRA_PRED         4, L2e2a   # 0x229c
        BRA              L2e32   # 0x22a0
L22a4:  LD_LOCAL         R1, 120   # 0x22a4
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22a8
        C_ADDI           R0, 1   # 0x22ac
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22ae
        MOVI             R0, 1   # 0x22b2
        LD_LOCAL         R9, 132   # 0x22b6
        MOVI             R13, 20   # 0x22ba
        MOVI             R14, 65535   # 0x22be
        MOVI             R15, 4094   # 0x22c2
        MOVI48           R8, 4294967295   # 0x22c6
        BRA              L2e1e   # 0x22cc
L22d0:  LD_LOCAL         R0, 120   # 0x22d0
        MOVI             R1, 1   # 0x22d4
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22d8
        BRA              L2760   # 0x22dc
L22e0:  LD_LOCAL         R0, 120   # 0x22e0
        MOVI             R1, 1   # 0x22e4
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22e8
        MOVI             R0, 0   # 0x22ec
L22f0:  ST_LOCAL         R0, 112   # 0x22f0
        LD_LOCAL         R1, 144   # 0x22f4
        MOVI             R0, 16   # 0x22f8
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x22fc
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2300
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2304
        C_MOV            R1, R10   # 0x2308
        C_MOV            R2, R9   # 0x230a
        CALL             R14, 126800   # 0x230c
        LD_LOCAL         R0, 128   # 0x2310
        LD_LOCAL         R1, 140   # 0x2314
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2318
        LD_LOCAL         R1, 128   # 0x231c
        LD_LOCAL         R2, 136   # 0x2320
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2324
        LD_LOCAL         R0, 128   # 0x2328
        LD_LOCAL         R1, 144   # 0x232c
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2330
        LD_LOCAL         R1, 128   # 0x2334
        LD_LOCAL         R2, 124   # 0x2338
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x233c
        LD_LOCAL         R1, 128   # 0x2340
        LD_LOCAL         R2, 132   # 0x2344
        CALL             R14, 126770   # 0x2348
        LD_LOCAL         R1, 128   # 0x234c
        LD_LOCAL         R2, 132   # 0x2350
        CALL             R14, 128419   # 0x2354
        LD_LOCAL         R10, 128   # 0x2358
        LD_LOCAL         R6, 108   # 0x235c
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2360
        MOVI             R1, 4095   # 0x2364
        SETP_LT_NP       P0, R0, R1, R0   # 0x2368
        BRA_PRED         0, L23aa   # 0x236c
        LD_LOCAL         R1, 100   # 0x2370
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2374
        SHLI             R1, R1, 16   # 0x2378
        LD_LOCAL         R5, 104   # 0x237c
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2380
        SHRI             R3, R2, 16   # 0x2384
        C_OR             R1, R3   # 0x2388
        MOVI             R14, 65535   # 0x238a
        C_AND            R2, R14   # 0x238e
        C_ADD            R0, R2   # 0x2390
        MOVI             R2, 4   # 0x2392
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x2396
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x239a
        MOVI             R15, 4094   # 0x239e
        MOVI48           R8, 4294967295   # 0x23a2
        C_BRA            L23ca   # 0x23a8
L23aa:  LD_LOCAL         R2, 120   # 0x23aa
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23ae
        C_ADDI           R1, 1   # 0x23b2
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23b4
        MOVI             R14, 65535   # 0x23b8
        MOVI             R15, 4094   # 0x23bc
        MOVI48           R8, 4294967295   # 0x23c0
        LD_LOCAL         R5, 104   # 0x23c6
L23ca:  ADDI             R1, R0, 1   # 0x23ca
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x23ce
        SETP_LT_NP       P0, R0, R15, R0   # 0x23d2
        LD_LOCAL         R9, 132   # 0x23d6
        LD_LOCAL         R11, 136   # 0x23da
        LD_LOCAL         R7, 124   # 0x23de
        MOVI             R13, 20   # 0x23e2
        BRA_PRED         0, L2568   # 0x23e6
        LD_LOCAL         R0, 100   # 0x23ea
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x23ee
        SHLI             R0, R0, 16   # 0x23f2
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x23f6
        SHRI             R3, R2, 16   # 0x23fa
        C_OR             R0, R3   # 0x23fe
        C_AND            R2, R14   # 0x2400
        C_ADD            R1, R2   # 0x2402
        LD_LOCAL         R2, 112   # 0x2404
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x2408
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x240c
        BRA              L2576   # 0x2410
L2414:  LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2414
        MOVI             R1, 4095   # 0x2418
        SETP_LT_NP       P0, R0, R1, R3   # 0x241c
        LD_LOCAL         R8, 100   # 0x2420
        BRA_PRED         0, L25c4   # 0x2424
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2428
        SHLI             R1, R1, 16   # 0x242c
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2430
        SHRI             R4, R2, 16   # 0x2434
        C_OR             R1, R4   # 0x2438
        C_AND            R2, R14   # 0x243a
        C_ADD            R2, R3   # 0x243c
        MOVI             R3, 7   # 0x243e
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2442
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2446
        BRA              L25d0   # 0x244a
L244e:  ADDI             R5, R4, 1   # 0x244e
        LD_LOCAL         R6, 148   # 0x2452
        ST_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2456
        LD_LOCAL         R6, 108   # 0x245a
        C_SHLI           R4, 4   # 0x245e
        C_ADD            R4, R9   # 0x2460
        ADDI48           R5, R4, 12292   # 0x2462
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2468
        ADDI48           R3, R4, 12288   # 0x246c
        LD_LOCAL         R5, 112   # 0x2472
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x2476
        LD_GLOBAL_IDX    R3, R10, R0, 0, 16   # 0x247a
        ADDI48           R5, R4, 12296   # 0x247e
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2484
        ADDI48           R3, R4, 12300   # 0x2488
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x248e
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x2492
        ST_GLOBAL_IDX    R1, R10, R0, 0, 16   # 0x2496
        MOVI             R3, 4   # 0x249a
        ST_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x249e
        LD_LOCAL         R3, 156   # 0x24a2
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x24a6
        ST_GLOBAL_IDX    R3, R10, R0, 0, 20   # 0x24aa
L24ae:  ADDI48           R3, R9, 27296   # 0x24ae
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24b4
        SETP_LT_NP       P0, R0, R1, R4   # 0x24b8
        LD_LOCAL         R5, 104   # 0x24bc
        BRA_PRED         0, L24c8   # 0x24c0
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x24c4
L24c8:  MOVI             R2, 255   # 0x24c8
        SETP_LT_NP       P0, R0, R1, R2   # 0x24cc
        BRA_PRED         0, L24e2   # 0x24d0
        LD_LOCAL         R2, 120   # 0x24d4
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24d8
        C_ADDI           R1, 1   # 0x24dc
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24de
L24e2:  SETP_NE_NPI      P0, R0, R12, 16   # 0x24e2
        BRA_PRED         0, L276c   # 0x24e6
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x24ea
        MOVI             R1, 4095   # 0x24ee
        SETP_LT_NP       P0, R0, R1, R2   # 0x24f2
        BRA_PRED         0, L2522   # 0x24f6
        LD_LOCAL         R1, 100   # 0x24fa
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x24fe
        SHLI             R1, R1, 16   # 0x2502
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2506
        SHRI             R4, R3, 16   # 0x250a
        C_OR             R1, R4   # 0x250e
        C_AND            R3, R14   # 0x2510
        C_ADD            R2, R3   # 0x2512
        MOVI             R3, 4   # 0x2514
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2518
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x251c
        C_BRA            L2530   # 0x2520
L2522:  LD_LOCAL         R3, 120   # 0x2522
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2526
        C_ADDI           R1, 1   # 0x252a
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x252c
L2530:  ADDI             R1, R2, 1   # 0x2530
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2534
        SETP_LT_NP       P0, R0, R15, R2   # 0x2538
        BRA_PRED         0, L2568   # 0x253c
        LD_LOCAL         R2, 100   # 0x2540
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2544
        SHLI             R2, R2, 16   # 0x2548
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x254c
        SHRI             R4, R3, 16   # 0x2550
        C_OR             R2, R4   # 0x2554
        C_AND            R3, R14   # 0x2556
        C_ADD            R1, R3   # 0x2558
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x255a
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x255e
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2562
        C_BRA            L2576   # 0x2566
L2568:  LD_LOCAL         R2, 120   # 0x2568
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x256c
        C_ADDI           R0, 1   # 0x2570
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2572
L2576:  ADDI             R0, R1, 1   # 0x2576
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x257a
        BRA              L276c   # 0x257e
L2582:  LD_LOCAL         R1, 120   # 0x2582
        MOVI             R3, 1   # 0x2586
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x258a
L258e:  ADDI             R1, R2, 1   # 0x258e
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2592
        SETP_LT_NP       P0, R0, R15, R2   # 0x2596
        C_SUB            R0, R2   # 0x259a
        ADDI             R0, R0, -3   # 0x259c
        BRA_PRED         0, L2608   # 0x25a0
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x25a4
        SHLI             R2, R2, 16   # 0x25a8
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x25ac
        SHRI             R4, R3, 16   # 0x25b0
        C_OR             R2, R4   # 0x25b4
        C_AND            R3, R14   # 0x25b6
        C_ADD            R1, R3   # 0x25b8
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x25ba
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25be
        C_BRA            L2616   # 0x25c2
L25c4:  LD_LOCAL         R1, 120   # 0x25c4
        MOVI             R2, 1   # 0x25c8
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x25cc
L25d0:  ADDI             R1, R3, 1   # 0x25d0
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25d4
        MOVI48           R2, 4294967293   # 0x25d8
        C_SUB            R2, R3   # 0x25de
        SETP_LT_NP       P0, R0, R15, R3   # 0x25e0
        BRA_PRED         0, L2648   # 0x25e4
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x25e8
        SHLI             R3, R3, 16   # 0x25ec
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x25f0
        SHRI             R5, R4, 16   # 0x25f4
        C_OR             R3, R5   # 0x25f8
        C_AND            R4, R14   # 0x25fa
        C_ADD            R4, R1   # 0x25fc
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x25fe
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2602
        C_BRA            L2658   # 0x2606
L2608:  LD_LOCAL         R3, 120   # 0x2608
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x260c
        C_ADDI           R2, 1   # 0x2610
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2612
L2616:  ADDI             R2, R1, 1   # 0x2616
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x261a
        SETP_LT_NP       P0, R0, R15, R1   # 0x261e
        BRA_PRED         0, L2694   # 0x2622
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2626
        SHLI             R1, R1, 16   # 0x262a
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x262e
        SHRI             R4, R3, 16   # 0x2632
        C_OR             R1, R4   # 0x2636
        C_AND            R3, R14   # 0x2638
        C_ADD            R2, R3   # 0x263a
        C_SHRI           R0, 8   # 0x263c
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x263e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2642
        C_BRA            L26a2   # 0x2646
L2648:  LD_LOCAL         R4, 120   # 0x2648
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x264c
        C_ADDI           R3, 1   # 0x2650
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2652
        C_MOV            R4, R1   # 0x2656
L2658:  ADDI             R3, R4, 1   # 0x2658
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x265c
        SETP_LT_NP       P0, R0, R15, R4   # 0x2660
        BRA_PRED         0, L26b0   # 0x2664
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2668
        SHLI             R4, R4, 16   # 0x266c
        LD_LOCAL         R15, 104   # 0x2670
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2674
        SHRI             R6, R5, 16   # 0x2678
        C_OR             R4, R6   # 0x267c
        LD_LOCAL         R6, 108   # 0x267e
        C_AND            R5, R14   # 0x2682
        C_ADD            R3, R5   # 0x2684
        C_MOV            R5, R15   # 0x2686
        C_SHRI           R2, 8   # 0x2688
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x268a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x268e
        C_BRA            L26c2   # 0x2692
L2694:  LD_LOCAL         R1, 120   # 0x2694
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2698
        C_ADDI           R0, 1   # 0x269c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x269e
L26a2:  LD_LOCAL         R1, 140   # 0x26a2
        ADDI             R0, R2, 1   # 0x26a6
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x26aa
        C_BRA            L2716   # 0x26ae
L26b0:  LD_LOCAL         R4, 120   # 0x26b0
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26b4
        C_ADDI           R2, 1   # 0x26b8
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26ba
        LD_LOCAL         R5, 104   # 0x26be
L26c2:  ADDI             R2, R3, 1   # 0x26c2
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x26c6
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x26ca
        SHLI             R2, R2, 16   # 0x26ce
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26d2
        SHRI             R4, R3, 16   # 0x26d6
        C_OR             R2, R4   # 0x26da
        ADDI48           R0, R0, 16396   # 0x26dc
        C_AND            R3, R14   # 0x26e2
        C_ADD            R3, R1   # 0x26e4
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x26e6
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 0   # 0x26ea
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x26ee
        SHLI             R2, R2, 16   # 0x26f2
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26f6
        SHRI             R4, R3, 16   # 0x26fa
        C_OR             R2, R4   # 0x26fe
        C_AND            R3, R14   # 0x2700
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2702
        C_SHRI           R4, 8   # 0x2706
        C_ADD            R3, R1   # 0x2708
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 1   # 0x270a
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x270e
        LD_LOCAL         R1, 140   # 0x2712
L2716:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2716
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x271a
        LD_LOCAL         R0, 144   # 0x271e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2722
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2726
        C_MOV            R1, R10   # 0x272a
        C_MOV            R2, R9   # 0x272c
        CALL             R14, 126271   # 0x272e
        LD_LOCAL         R7, 124   # 0x2732
        LD_LOCAL         R11, 136   # 0x2736
        LD_LOCAL         R10, 128   # 0x273a
        LD_LOCAL         R9, 132   # 0x273e
        MOVI             R13, 20   # 0x2742
        MOVI             R14, 65535   # 0x2746
        MOVI             R15, 4094   # 0x274a
        MOVI48           R8, 4294967295   # 0x274e
        LD_LOCAL         R6, 108   # 0x2754
        LD_LOCAL         R5, 104   # 0x2758
        LD_LOCAL         R3, 112   # 0x275c
L2760:  MOVI             R0, 1   # 0x2760
        SETP_LT_NP       P0, R0, R0, R3   # 0x2764
        BRA_PRED         4, L2e1e   # 0x2768
L276c:  LD_GLOBAL_IDX    R2, R10, R11, 0, 0   # 0x276c
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x2770
        BRA_PRED         4, L27c8   # 0x2774
        LD_LOCAL         R0, 140   # 0x2778
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x277c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2780
        LD_LOCAL         R0, 144   # 0x2784
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2788
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x278c
        C_MOV            R1, R10   # 0x2790
        ST_LOCAL         R2, 112   # 0x2792
        C_MOV            R2, R9   # 0x2796
        CALL             R14, 126218   # 0x2798
        LD_LOCAL         R2, 112   # 0x279c
        LD_LOCAL         R5, 104   # 0x27a0
        LD_LOCAL         R6, 108   # 0x27a4
        MOVI48           R8, 4294967295   # 0x27a8
        MOVI             R15, 4094   # 0x27ae
        MOVI             R14, 65535   # 0x27b2
        MOVI             R13, 20   # 0x27b6
        LD_LOCAL         R11, 136   # 0x27ba
        LD_LOCAL         R10, 128   # 0x27be
        LD_LOCAL         R9, 132   # 0x27c2
        C_BRA            L27d6   # 0x27c6
L27c8:  LD_LOCAL         R1, 120   # 0x27c8
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27cc
        C_ADDI           R0, 1   # 0x27d0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27d2
L27d6:  LD_LOCAL         R7, 116   # 0x27d6
        MOVI             R0, 1   # 0x27da
        SETP_NE_NPI      P0, R0, R2, 15   # 0x27de
        BRA_PRED         0, L2e14   # 0x27e2
L27e6:  LD_LOCAL         R12, 124   # 0x27e6
L27ea:  MADLO            R0, R7, R13, R9   # 0x27ea
        ST_LOCAL         R0, 112   # 0x27ee
        ADDI48           R0, R0, 16364   # 0x27f2
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x27f8
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x27fc
        BRA_PRED         0, L285c   # 0x2800
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x2804
        BRA_PRED         0, L2a5a   # 0x2808
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x280c
        BRA_PRED         4, L2bd4   # 0x2810
        LD_LOCAL         R0, 112   # 0x2814
        ADDI48           R0, R0, 16372   # 0x2818
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x281e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2822
        MOVI             R1, 4095   # 0x2826
        SETP_LT_NP       P0, R0, R1, R2   # 0x282a
        BRA_PRED         0, L2aa0   # 0x282e
        LD_LOCAL         R1, 100   # 0x2832
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2836
        SHLI             R1, R1, 16   # 0x283a
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x283e
        SHRI             R4, R3, 16   # 0x2842
        C_OR             R1, R4   # 0x2846
        C_AND            R3, R14   # 0x2848
        C_ADD            R2, R3   # 0x284a
        MOVI             R3, 7   # 0x284c
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2850
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2854
        BRA              L2aae   # 0x2858
L285c:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x285c
        MOVI             R0, 6   # 0x2860
        SETP_NE_NPI      P0, R0, R1, 13   # 0x2864
        BRA_PRED         0, L2df8   # 0x2868
        LD_LOCAL         R0, 140   # 0x286c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2870
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2874
        LD_LOCAL         R0, 144   # 0x2878
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x287c
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2880
        C_MOV            R1, R10   # 0x2884
        C_MOV            R2, R9   # 0x2886
        ST_LOCAL         R7, 116   # 0x2888
        CALL             R14, 126096   # 0x288c
        LD_LOCAL         R5, 104   # 0x2890
        LD_LOCAL         R7, 116   # 0x2894
        MOVI48           R8, 4294967295   # 0x2898
        MOVI             R15, 4094   # 0x289e
        MOVI             R14, 65535   # 0x28a2
        LD_LOCAL         R10, 128   # 0x28a6
        LD_LOCAL         R9, 132   # 0x28aa
        LD_LOCAL         R0, 112   # 0x28ae
        ADDI48           R0, R0, 16368   # 0x28b2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x28b8
        LD_LOCAL         R1, 148   # 0x28bc
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x28c0
        SETP_LE_NP       P0, R0, R2, R0   # 0x28c4
        BRA_PRED         0, L29c2   # 0x28c8
        SUB              R1, R2, R0, R0   # 0x28cc
        C_ANDI           R1, 1   # 0x28d0
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28d2
        C_MOV            R1, R2   # 0x28d6
        MOVI             R6, 24   # 0x28d8
        BRA_PRED         4, L2926   # 0x28dc
        ADDI             R1, R2, -1   # 0x28e0
        SHLI             R3, R1, 4   # 0x28e4
        C_ADD            R3, R9   # 0x28e8
        ADDI48           R4, R3, 12288   # 0x28ea
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x28f0
        MADLO            R4, R4, R6, R9   # 0x28f4
        ADDI48           R5, R3, 12292   # 0x28f8
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x28fe
        ST_GLOBAL_IDX    R5, R10, R4, 0, 12   # 0x2902
        ADDI48           R5, R3, 12296   # 0x2906
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x290c
        ST_GLOBAL_IDX    R5, R10, R4, 0, 16   # 0x2910
        LD_LOCAL         R5, 104   # 0x2914
        ADDI48           R3, R3, 12300   # 0x2918
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x291e
        ST_GLOBAL_IDX    R3, R10, R4, 0, 20   # 0x2922
L2926:  ADDI             R3, R0, 1   # 0x2926
        SETP_EQ_NP       P0, R0, R2, R3   # 0x292a
        BRA_PRED         0, L29ba   # 0x292e
L2932:  SHLI             R2, R1, 4   # 0x2932
        C_ADD            R2, R9   # 0x2936
        ADDI48           R3, R2, 12272   # 0x2938
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x293e
        MADLO            R3, R3, R6, R9   # 0x2942
        ADDI48           R4, R2, 12276   # 0x2946
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x294c
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2950
        ADDI48           R4, R2, 12280   # 0x2954
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x295a
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x295e
        ADDI48           R2, R2, 12284   # 0x2962
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2968
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x296c
        ADDI             R1, R1, -2   # 0x2970
        SHLI             R2, R1, 4   # 0x2974
        C_ADD            R2, R9   # 0x2978
        ADDI48           R3, R2, 12288   # 0x297a
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2980
        MADLO            R3, R3, R6, R9   # 0x2984
        ADDI48           R4, R2, 12292   # 0x2988
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x298e
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2992
        ADDI48           R4, R2, 12296   # 0x2996
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x299c
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x29a0
        ADDI48           R2, R2, 12300   # 0x29a4
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x29aa
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x29ae
        SETP_LT_NP       P0, R0, R0, R1   # 0x29b2
        BRA_PRED         0, L2932   # 0x29b6
L29ba:  LD_LOCAL         R1, 148   # 0x29ba
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29be
L29c2:  LD_LOCAL         R0, 112   # 0x29c2
        ADDI48           R0, R0, 16372   # 0x29c6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x29cc
        LD_LOCAL         R1, 152   # 0x29d0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29d4
        LD_LOCAL         R1, 156   # 0x29d8
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29dc
        ADDI             R0, R0, -1   # 0x29e0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29e4
        MOVI             R0, 7   # 0x29e8
        ADDI             R7, R7, -1   # 0x29ec
        SETP_NE_NPI      P0, R0, R7, 0   # 0x29f0
        LD_LOCAL         R11, 136   # 0x29f4
        LD_LOCAL         R12, 124   # 0x29f8
        MOVI             R13, 20   # 0x29fc
        LD_LOCAL         R6, 108   # 0x2a00
        BRA_PRED         0, L2df8   # 0x2a04
        C_MOV            R1, R10   # 0x2a08
        C_MOV            R2, R9   # 0x2a0a
        MOVI             R3, 0   # 0x2a0c
        CALL             R14, 126493   # 0x2a10
        LD_LOCAL         R6, 108   # 0x2a14
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a18
        MOVI             R1, 4095   # 0x2a1c
        SETP_LT_NP       P0, R0, R1, R0   # 0x2a20
        BRA_PRED         0, L2d9e   # 0x2a24
        LD_LOCAL         R4, 100   # 0x2a28
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2a2c
        SHLI             R1, R1, 16   # 0x2a30
        LD_LOCAL         R5, 104   # 0x2a34
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a38
        SHRI             R3, R2, 16   # 0x2a3c
        C_OR             R1, R3   # 0x2a40
        MOVI             R14, 65535   # 0x2a42
        C_AND            R2, R14   # 0x2a46
        C_ADD            R0, R2   # 0x2a48
        MOVI             R2, 11   # 0x2a4a
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x2a4e
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a52
        BRA              L2db8   # 0x2a56
L2a5a:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2a5a
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2a5e
        BRA_PRED         0, L2bd4   # 0x2a62
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a66
        MOVI             R1, 4095   # 0x2a6a
        SETP_LT_NP       P0, R0, R1, R3   # 0x2a6e
        BRA_PRED         0, L2c3a   # 0x2a72
        LD_LOCAL         R8, 100   # 0x2a76
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2a7a
        SHLI             R1, R1, 16   # 0x2a7e
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a82
        SHRI             R4, R2, 16   # 0x2a86
        C_OR             R1, R4   # 0x2a8a
        C_AND            R2, R14   # 0x2a8c
        C_ADD            R2, R3   # 0x2a8e
        MOVI             R3, 7   # 0x2a90
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2a94
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a98
        BRA              L2c4c   # 0x2a9c
L2aa0:  LD_LOCAL         R3, 120   # 0x2aa0
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2aa4
        C_ADDI           R1, 1   # 0x2aa8
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2aaa
L2aae:  ADDI             R1, R2, 1   # 0x2aae
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ab2
        SETP_LT_NP       P0, R0, R15, R2   # 0x2ab6
        C_SUB            R0, R2   # 0x2aba
        ADDI             R0, R0, -3   # 0x2abc
        BRA_PRED         0, L2ae8   # 0x2ac0
        LD_LOCAL         R2, 100   # 0x2ac4
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2ac8
        SHLI             R2, R2, 16   # 0x2acc
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2ad0
        SHRI             R4, R3, 16   # 0x2ad4
        C_OR             R2, R4   # 0x2ad8
        C_AND            R3, R14   # 0x2ada
        C_ADD            R1, R3   # 0x2adc
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2ade
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ae2
        C_BRA            L2af6   # 0x2ae6
L2ae8:  LD_LOCAL         R3, 120   # 0x2ae8
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2aec
        C_ADDI           R2, 1   # 0x2af0
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2af2
L2af6:  ADDI             R2, R1, 1   # 0x2af6
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2afa
        SETP_LT_NP       P0, R0, R15, R1   # 0x2afe
        BRA_PRED         0, L2b2c   # 0x2b02
        LD_LOCAL         R1, 100   # 0x2b06
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2b0a
        SHLI             R1, R1, 16   # 0x2b0e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2b12
        SHRI             R4, R3, 16   # 0x2b16
        C_OR             R1, R4   # 0x2b1a
        C_AND            R3, R14   # 0x2b1c
        C_ADD            R2, R3   # 0x2b1e
        C_SHRI           R0, 8   # 0x2b20
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2b22
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2b26
        C_BRA            L2b3a   # 0x2b2a
L2b2c:  LD_LOCAL         R1, 120   # 0x2b2c
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b30
        C_ADDI           R0, 1   # 0x2b34
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b36
L2b3a:  ADDI             R0, R2, 1   # 0x2b3a
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2b3e
        LD_LOCAL         R0, 112   # 0x2b42
        ADDI48           R0, R0, 16376   # 0x2b46
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2b4c
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b50
        BRA_PRED         0, L2bd4   # 0x2b54
L2b58:  LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2b58
        LD_LOCAL         R2, 100   # 0x2b5c
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2b60
        SHLI             R2, R2, 16   # 0x2b64
        SHRI             R3, R1, 16   # 0x2b68
        C_OR             R3, R2   # 0x2b6c
        C_AND            R1, R14   # 0x2b6e
        ADD              R4, R1, R0, R0   # 0x2b70
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2b74
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2b78
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x2b7c
        BRA_PRED         0, L2bba   # 0x2b80
        LD_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2b84
        C_SUB            R5, R0   # 0x2b88
        ADDI             R5, R5, -2   # 0x2b8a
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2b8e
        LD_LOCAL         R3, 104   # 0x2b92
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2b96
        LD_LOCAL         R4, 100   # 0x2b9a
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2b9e
        SHLI             R4, R4, 16   # 0x2ba2
        SHRI             R6, R3, 16   # 0x2ba6
        C_OR             R4, R6   # 0x2baa
        LD_LOCAL         R6, 108   # 0x2bac
        C_AND            R3, R14   # 0x2bb0
        C_ADD            R0, R3   # 0x2bb2
        C_SHRI           R5, 8   # 0x2bb4
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2bb6
L2bba:  C_SHLI           R2, 8   # 0x2bba
        OR               R0, R2, R1, R0   # 0x2bbc
        SHLI             R1, R0, 16   # 0x2bc0
        SRAI             R1, R1, 16   # 0x2bc4
        SETP_LT_NP       P0, R0, R8, R1   # 0x2bc8
        LD_LOCAL         R5, 104   # 0x2bcc
        BRA_PRED         0, L2b58   # 0x2bd0
L2bd4:  LD_LOCAL         R0, 112   # 0x2bd4
        ADDI48           R0, R0, 16368   # 0x2bd8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2bde
        SETP_LT_NP       P0, R0, R15, R0   # 0x2be2
        BRA_PRED         0, L2c2e   # 0x2be6
        LD_LOCAL         R4, 100   # 0x2bea
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2bee
        SHLI             R1, R1, 16   # 0x2bf2
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2bf6
        SHRI             R3, R2, 16   # 0x2bfa
        C_OR             R1, R3   # 0x2bfe
        C_AND            R2, R14   # 0x2c00
        C_ADD            R2, R0   # 0x2c02
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2c04
        C_SUB            R3, R0   # 0x2c08
        ADDI             R3, R3, -2   # 0x2c0a
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2c0e
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2c12
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2c16
        SHLI             R2, R2, 16   # 0x2c1a
        SHRI             R4, R1, 16   # 0x2c1e
        C_OR             R2, R4   # 0x2c22
        C_AND            R1, R14   # 0x2c24
        C_ADD            R0, R1   # 0x2c26
        C_SHRI           R3, 8   # 0x2c28
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 1   # 0x2c2a
L2c2e:  MOVI             R0, 0   # 0x2c2e
        ADDI             R7, R7, -1   # 0x2c32
        BRA              L2df8   # 0x2c36
L2c3a:  LD_LOCAL         R2, 120   # 0x2c3a
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c3e
        C_ADDI           R1, 1   # 0x2c42
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c44
        LD_LOCAL         R8, 100   # 0x2c48
L2c4c:  ADDI             R1, R3, 1   # 0x2c4c
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2c50
        MOVI48           R2, 4294967293   # 0x2c54
        C_SUB            R2, R3   # 0x2c5a
        SETP_LT_NP       P0, R0, R15, R3   # 0x2c5c
        BRA_PRED         0, L2c84   # 0x2c60
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2c64
        SHLI             R3, R3, 16   # 0x2c68
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2c6c
        SHRI             R5, R4, 16   # 0x2c70
        C_OR             R3, R5   # 0x2c74
        C_AND            R4, R14   # 0x2c76
        C_ADD            R4, R1   # 0x2c78
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2c7a
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2c7e
        C_BRA            L2c94   # 0x2c82
L2c84:  LD_LOCAL         R4, 120   # 0x2c84
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2c88
        C_ADDI           R3, 1   # 0x2c8c
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2c8e
        C_MOV            R4, R1   # 0x2c92
L2c94:  ADDI             R3, R4, 1   # 0x2c94
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2c98
        SETP_LT_NP       P0, R0, R15, R4   # 0x2c9c
        BRA_PRED         0, L2cce   # 0x2ca0
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2ca4
        SHLI             R4, R4, 16   # 0x2ca8
        LD_LOCAL         R5, 104   # 0x2cac
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2cb0
        SHRI             R6, R5, 16   # 0x2cb4
        C_OR             R4, R6   # 0x2cb8
        LD_LOCAL         R6, 108   # 0x2cba
        C_AND            R5, R14   # 0x2cbe
        C_ADD            R3, R5   # 0x2cc0
        C_SHRI           R2, 8   # 0x2cc2
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2cc4
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2cc8
        C_BRA            L2cdc   # 0x2ccc
L2cce:  LD_LOCAL         R4, 120   # 0x2cce
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2cd2
        C_ADDI           R2, 1   # 0x2cd6
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2cd8
L2cdc:  ST_LOCAL         R7, 116   # 0x2cdc
        ADDI             R4, R3, 1   # 0x2ce0
        ST_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2ce4
        LD_LOCAL         R2, 112   # 0x2ce8
        ADDI48           R2, R2, 16368   # 0x2cec
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x2cf2
        SETP_LT_NP       P0, R0, R15, R3   # 0x2cf6
        BRA_PRED         0, L2d3e   # 0x2cfa
        LD_GLOBAL_IDX    R5, R10, R8, 0, 0   # 0x2cfe
        SHLI             R5, R5, 16   # 0x2d02
        LD_LOCAL         R15, 104   # 0x2d06
        LD_GLOBAL_IDX    R6, R10, R15, 0, 0   # 0x2d0a
        SHRI             R7, R6, 16   # 0x2d0e
        C_OR             R5, R7   # 0x2d12
        C_AND            R6, R14   # 0x2d14
        C_ADD            R6, R3   # 0x2d16
        C_SUB            R4, R3   # 0x2d18
        ADDI             R4, R4, -2   # 0x2d1a
        SZ_GLOBAL_ST_8   R4, R5, R6, 0, 0   # 0x2d1e
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2d22
        LD_GLOBAL_IDX    R6, R10, R8, 0, 0   # 0x2d26
        SHLI             R6, R6, 16   # 0x2d2a
        SHRI             R7, R5, 16   # 0x2d2e
        C_OR             R6, R7   # 0x2d32
        C_AND            R5, R14   # 0x2d34
        C_ADD            R3, R5   # 0x2d36
        C_SHRI           R4, 8   # 0x2d38
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2d3a
L2d3e:  ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2d3e
        MOVI             R1, 3   # 0x2d42
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2d46
        LD_LOCAL         R0, 140   # 0x2d4a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d4e
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2d52
        LD_LOCAL         R0, 144   # 0x2d56
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d5a
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2d5e
        C_MOV            R1, R10   # 0x2d62
        C_MOV            R2, R9   # 0x2d64
        CALL             R14, 125475   # 0x2d66
        MOVI             R14, 65535   # 0x2d6a
        LD_LOCAL         R12, 124   # 0x2d6e
        LD_LOCAL         R11, 136   # 0x2d72
        LD_LOCAL         R10, 128   # 0x2d76
        LD_LOCAL         R9, 132   # 0x2d7a
        MOVI             R0, 6   # 0x2d7e
        MOVI             R13, 20   # 0x2d82
        MOVI             R15, 4094   # 0x2d86
        MOVI48           R8, 4294967295   # 0x2d8a
        LD_LOCAL         R7, 116   # 0x2d90
        LD_LOCAL         R6, 108   # 0x2d94
        LD_LOCAL         R5, 104   # 0x2d98
        C_BRA            L2df8   # 0x2d9c
L2d9e:  LD_LOCAL         R2, 120   # 0x2d9e
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2da2
        C_ADDI           R1, 1   # 0x2da6
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2da8
        MOVI             R14, 65535   # 0x2dac
        LD_LOCAL         R5, 104   # 0x2db0
        LD_LOCAL         R4, 100   # 0x2db4
L2db8:  C_ADDI           R0, 1   # 0x2db8
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2dba
        LD_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x2dbe
        SHLI             R0, R0, 16   # 0x2dc2
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2dc6
        SHRI             R2, R1, 16   # 0x2dca
        C_OR             R0, R2   # 0x2dce
        ADDI48           R2, R9, 27296   # 0x2dd0
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2dd6
        C_AND            R1, R14   # 0x2dda
        LD_LOCAL         R3, 160   # 0x2ddc
        C_ADD            R1, R3   # 0x2de0
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 2   # 0x2de2
        MOVI             R7, 0   # 0x2de6
        MOVI             R0, 1   # 0x2dea
        MOVI             R15, 4094   # 0x2dee
        MOVI48           R8, 4294967295   # 0x2df2
L2df8:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2df8
        BRA_PRED         0, L27ea   # 0x2dfc
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2e00
        BRA_PRED         0, L27ea   # 0x2e04
        SETP_NE_NPI      P0, R0, R0, 6   # 0x2e08
        BRA_PRED         0, L2e14   # 0x2e0c
        MOVI             R0, 0   # 0x2e10
L2e14:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e14
        BRA_PRED         0, L2e32   # 0x2e18
        C_BRA            L2e2a   # 0x2e1c
L2e1e:  LD_LOCAL         R7, 116   # 0x2e1e
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e22
        BRA_PRED         0, L2e32   # 0x2e26
L2e2a:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2e2a
        BRA_PRED         0, L2e42   # 0x2e2e
L2e32:  LD_LOCAL         R0, 120   # 0x2e32
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2e36
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e3a
        BRA_PRED         0, L1c1e   # 0x2e3e
L2e42:  LD_LOCAL         R14, 164   # 0x2e42
        C_RET            224   # 0x2e46
        MOVI             R15, 2   # 0x2e48
        LD_GLOBAL        R15, R15, 24   # 0x2e4c
        SRD              R0, 3   # 0x2e50
        C_ADD            R15, R0   # 0x2e52
        ST_LOCAL         R14, 240   # 0x2e54
        ST_LOCAL         R6, 244   # 0x2e58
        ST_LOCAL         R3, 192   # 0x2e5c
        C_MOV            R7, R1   # 0x2e60
        MOVI             R0, 7   # 0x2e62
        LD_GLOBAL        R1, R15, 4   # 0x2e66
        ST_LOCAL         R1, 248   # 0x2e6a
        MOVI             R1, 2   # 0x2e6e
        LD_GLOBAL        R9, R1, 28   # 0x2e72
        MOVI             R1, 24   # 0x2e76
        MOVI             R8, 0   # 0x2e7a
        MOVI             R3, 519   # 0x2e7e
L2e82:  MADLO            R14, R0, R1, R2   # 0x2e82
        ADDI             R6, R14, -168   # 0x2e86
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e8a
        ADDI             R6, R14, -144   # 0x2e8e
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e92
        ADDI             R6, R14, -120   # 0x2e96
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e9a
        ADDI             R6, R14, -96   # 0x2e9e
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ea2
        ADDI             R6, R14, -72   # 0x2ea6
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eaa
        ADDI             R6, R14, -48   # 0x2eae
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eb2
        ADDI             R6, R14, -24   # 0x2eb6
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eba
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2ebe
        C_ADDI           R0, 8   # 0x2ec2
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2ec4
        BRA_PRED         4, L2e82   # 0x2ec8
        ADDI48           R1, R2, 27316   # 0x2ecc
        MOVI             R0, 1   # 0x2ed2
        ST_LOCAL         R1, 260   # 0x2ed6
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2eda
        SHLI             R0, R4, 16   # 0x2ede
        ADD              R1, R0, R5, R0   # 0x2ee2
        ADDI48           R3, R2, 27352   # 0x2ee6
        ST_LOCAL         R3, 232   # 0x2eec
        ST_GLOBAL_IDX    R1, R7, R3, 0, 0   # 0x2ef0
        OR               R3, R0, R5, R0   # 0x2ef4
        ANDN             R1, R3, R1, R0   # 0x2ef8
        ST_LOCAL         R5, 252   # 0x2efc
        C_AND            R0, R5   # 0x2f00
        C_OR             R0, R1   # 0x2f02
        SHRI             R0, R0, 31   # 0x2f04
        ST_LOCAL         R4, 256   # 0x2f08
        SHRI             R1, R4, 16   # 0x2f0c
        C_ADD            R0, R1   # 0x2f10
        ADDI48           R1, R2, 27356   # 0x2f12
        ST_LOCAL         R1, 236   # 0x2f18
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f1c
        ADDI48           R0, R2, 27360   # 0x2f20
        MOVI             R4, 0   # 0x2f26
        ST_LOCAL         R0, 228   # 0x2f2a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f2e
        ADDI48           R0, R2, 23172   # 0x2f32
        ST_LOCAL         R0, 276   # 0x2f38
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f3c
        ADDI48           R0, R2, 27324   # 0x2f40
        ST_LOCAL         R0, 196   # 0x2f46
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f4a
        ADDI48           R0, R2, 27320   # 0x2f4e
        ST_LOCAL         R0, 268   # 0x2f54
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f58
        ADDI48           R0, R2, 27272   # 0x2f5c
        ST_LOCAL         R0, 264   # 0x2f62
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f66
        ADDI48           R0, R2, 27276   # 0x2f6a
        ST_LOCAL         R0, 272   # 0x2f70
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f74
        ADDI48           R0, R2, 27280   # 0x2f78
        ST_LOCAL         R0, 216   # 0x2f7e
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f82
        ADDI48           R0, R2, 27284   # 0x2f86
        ST_LOCAL         R0, 208   # 0x2f8c
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f90
        ADDI48           R0, R2, 27288   # 0x2f94
        ST_LOCAL         R0, 212   # 0x2f9a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f9e
        MOVI             R0, 105   # 0x2fa2
        MOVI             R10, 32   # 0x2fa6
        MOVI             R11, 128   # 0x2faa
        MOVI48           R12, 1090652232   # 0x2fae
        MOVI             R3, 0   # 0x2fb4
        ST_LOCAL         R7, 172   # 0x2fb8
        ST_LOCAL         R2, 176   # 0x2fbc
        ST_LOCAL         R9, 188   # 0x2fc0
L2fc4:  ST_LOCAL         R3, 180   # 0x2fc4
        MOVI48           R6, 2166136261   # 0x2fc8
        ANDI             R1, R0, 255   # 0x2fce
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x2fd2
        MOVI             R13, 0   # 0x2fd6
        MOVI48           R7, 16777619   # 0x2fda
        BRA_PRED         0, L3030   # 0x2fe0
        ADDI             R1, R4, 1   # 0x2fe4
L2fe8:  ADD              R14, R1, R13, R0   # 0x2fe8
        SUB              R3, R10, R14, R0   # 0x2fec
        SHL              R3, R11, R3, R0   # 0x2ff0
        SHR              R5, R12, R14, R0   # 0x2ff4
        C_OR             R3, R5   # 0x2ff8
        ADDI             R5, R14, -32   # 0x2ffa
        SHR              R8, R11, R5, R0   # 0x2ffe
        SETP_LT_U_NPI    P0, R0, R14, 32   # 0x3002
        MOV_P            R8, 0, R3, R0, R0   # 0x3006
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x300a
        MOV_P            R8, 0, R12, R0, R0   # 0x300e
        SZ_GLOBAL_LD_U8  R3, R9, R14, 0, 0   # 0x3012
        ANDI             R0, R0, 255   # 0x3016
        C_XOR            R0, R6   # 0x301a
        MUL_LO           R6, R0, R7, R0   # 0x301c
        C_ADDI           R13, 1   # 0x3020
        ANDI             R0, R8, 1   # 0x3022
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3026
        C_MOV            R0, R3   # 0x302a
        BRA_PRED         4, L2fe8   # 0x302c
L3030:  LD_LOCAL         R1, 172   # 0x3030
        C_MOV            R3, R9   # 0x3034
        C_MOV            R5, R13   # 0x3036
        ST_LOCAL         R4, 184   # 0x3038
        CALL             R14, 124896   # 0x303c
        MOVI             R15, 2   # 0x3040
        LD_GLOBAL        R15, R15, 24   # 0x3044
        SRD              R3, 3   # 0x3048
        C_ADD            R15, R3   # 0x304a
        MOVI48           R12, 1090652232   # 0x304c
        MOVI             R11, 128   # 0x3052
        MOVI             R10, 32   # 0x3056
        LD_LOCAL         R9, 188   # 0x305a
        LD_LOCAL         R2, 176   # 0x305e
        LD_LOCAL         R7, 172   # 0x3062
        MOVI             R0, 24   # 0x3066
        MADLO            R0, R1, R0, R2   # 0x306a
        LD_LOCAL         R3, 180   # 0x306e
        ADDI             R1, R3, 3   # 0x3072
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x3076
        MOVI             R1, 2   # 0x307a
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x307e
        LD_LOCAL         R0, 184   # 0x3082
        C_ADD            R0, R13   # 0x3086
        C_ADDI           R3, 1   # 0x3088
        ADDI             R4, R0, 1   # 0x308a
        SZ_GLOBAL_LD_U8  R0, R9, R4, 0, 0   # 0x308e
        SETP_EQ_NPI      P0, R0, R4, 40   # 0x3092
        BRA_PRED         4, L2fc4   # 0x3096
        MOVI             R0, 2   # 0x309a
        LD_GLOBAL        R0, R0, 28   # 0x309e
        LD_LOCAL         R1, 192   # 0x30a2
        C_SHLI           R1, 2   # 0x30a6
        ADDI48           R1, R1, 18604   # 0x30a8
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30ae
        ADDI48           R1, R2, 27344   # 0x30b2
        MOVI             R3, 0   # 0x30b8
        ST_GLOBAL_IDX    R3, R7, R1, 0, 0   # 0x30bc
        ADDI             R0, R0, 41   # 0x30c0
        SHLI             R1, R9, 16   # 0x30c4
        ADD              R4, R1, R0, R0   # 0x30c8
        ADDI48           R3, R2, 27304   # 0x30cc
        ST_GLOBAL_IDX    R4, R7, R3, 0, 0   # 0x30d2
        OR               R3, R1, R0, R0   # 0x30d6
        C_ANDN           R3, R4   # 0x30da
        C_AND            R0, R1   # 0x30dc
        C_OR             R0, R3   # 0x30de
        SHRI             R1, R9, 16   # 0x30e0
        SHRI             R0, R0, 31   # 0x30e4
        C_ADD            R0, R1   # 0x30e8
        ADDI48           R1, R2, 27308   # 0x30ea
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x30f0
        C_MOV            R1, R7   # 0x30f4
        CALL             R14, 125019   # 0x30f6
        MOVI             R15, 2   # 0x30fa
        LD_GLOBAL        R15, R15, 24   # 0x30fe
        SRD              R3, 3   # 0x3102
        C_ADD            R15, R3   # 0x3104
        LD_LOCAL         R0, 176   # 0x3106
        ADDI48           R1, R0, 27340   # 0x310a
        LD_LOCAL         R0, 172   # 0x3110
        ST_LOCAL         R1, 184   # 0x3114
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3118
        LD_LOCAL         R1, 176   # 0x311c
        ADDI48           R2, R1, 27332   # 0x3120
        LD_LOCAL         R1, 172   # 0x3126
        ST_LOCAL         R2, 192   # 0x312a
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x312e
        LD_LOCAL         R0, 176   # 0x3132
        ADDI48           R1, R0, 27336   # 0x3136
        LD_LOCAL         R0, 172   # 0x313c
        ST_LOCAL         R1, 188   # 0x3140
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3144
        LD_LOCAL         R1, 176   # 0x3148
        ADDI48           R2, R1, 27328   # 0x314c
        ST_LOCAL         R2, 180   # 0x3152
        LD_LOCAL         R1, 172   # 0x3156
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x315a
        LD_LOCAL         R1, 172   # 0x315e
        LD_LOCAL         R2, 176   # 0x3162
        CALL             R14, 124963   # 0x3166
        MOVI             R15, 2   # 0x316a
        LD_GLOBAL        R15, R15, 24   # 0x316e
        SRD              R3, 3   # 0x3172
        C_ADD            R15, R3   # 0x3174
        LD_LOCAL         R5, 180   # 0x3176
        LD_LOCAL         R6, 176   # 0x317a
        LD_LOCAL         R14, 172   # 0x317e
L3182:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3182
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3186
        BRA_PRED         0, L3824   # 0x318a
        LD_LOCAL         R1, 196   # 0x318e
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3192
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3196
        BRA_PRED         0, L3824   # 0x319a
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x319e
        BRA_PRED         4, L31f6   # 0x31a2
        LD_LOCAL         R0, 184   # 0x31a6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31aa
        LD_LOCAL         R1, 192   # 0x31ae
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x31b2
        LD_LOCAL         R0, 188   # 0x31b6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31ba
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31be
        C_MOV            R1, R14   # 0x31c2
        C_MOV            R2, R6   # 0x31c4
        CALL             R14, 124915   # 0x31c6
        MOVI             R15, 2   # 0x31ca
        LD_GLOBAL        R15, R15, 24   # 0x31ce
        SRD              R3, 3   # 0x31d2
        C_ADD            R15, R3   # 0x31d4
        LD_LOCAL         R5, 180   # 0x31d6
        LD_LOCAL         R4, 192   # 0x31da
        LD_LOCAL         R6, 176   # 0x31de
        LD_LOCAL         R14, 172   # 0x31e2
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31e6
        SETP_NE_NPI      P0, R0, R0, 2   # 0x31ea
        BRA_PRED         4, L320e   # 0x31ee
        BRA              L3816   # 0x31f2
L31f6:  LD_LOCAL         R1, 196   # 0x31f6
        MOVI             R2, 1   # 0x31fa
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x31fe
        LD_LOCAL         R4, 192   # 0x3202
        SETP_NE_NPI      P0, R0, R0, 2   # 0x3206
        BRA_PRED         0, L3816   # 0x320a
L320e:  LD_GLOBAL_IDX    R1, R14, R4, 0, 0   # 0x320e
        MOVI             R0, 24   # 0x3212
        MADLO            R0, R1, R0, R6   # 0x3216
        LD_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x321a
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x321e
        BRA_PRED         0, L3244   # 0x3222
        SETP_NE_NPI      P0, R0, R2, 3   # 0x3226
        BRA_PRED         0, L3816   # 0x322a
        LD_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x322e
        SHLI             R0, R7, 2   # 0x3232
        C_ADD            R0, R6   # 0x3236
        ADDI48           R0, R0, 20612   # 0x3238
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x323e
        C_BRA            L329c   # 0x3242
L3244:  LD_LOCAL         R2, 216   # 0x3244
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x3248
        MOVI             R2, 63   # 0x324c
        SETP_LT_NP       P0, R0, R2, R7   # 0x3250
        BRA_PRED         0, L3816   # 0x3254
        ADDI             R2, R7, 1   # 0x3258
        LD_LOCAL         R3, 216   # 0x325c
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x3260
        MOVI             R2, 3   # 0x3264
        ST_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x3268
        ST_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x326c
        SHLI             R0, R7, 2   # 0x3270
        ADD              R2, R6, R0, R0   # 0x3274
        ADDI48           R0, R2, 20356   # 0x3278
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x327e
        ADDI48           R1, R2, 20612   # 0x3282
        MOVI48           R0, 4294967295   # 0x3288
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x328e
        ADDI48           R1, R2, 20868   # 0x3292
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3298
L329c:  MOVI48           R1, 4294967295   # 0x329c
        SETP_LT_NP       P0, R0, R1, R0   # 0x32a2
        BRA_PRED         0, L3816   # 0x32a6
        ST_LOCAL         R7, 220   # 0x32aa
        LD_LOCAL         R0, 184   # 0x32ae
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32b2
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32b6
        LD_LOCAL         R0, 188   # 0x32ba
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32be
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x32c2
        C_MOV            R1, R14   # 0x32c6
        C_MOV            R2, R6   # 0x32c8
        CALL             R14, 124785   # 0x32ca
        MOVI             R15, 2   # 0x32ce
        LD_GLOBAL        R15, R15, 24   # 0x32d2
        SRD              R3, 3   # 0x32d6
        C_ADD            R15, R3   # 0x32d8
        LD_LOCAL         R10, 180   # 0x32da
        LD_LOCAL         R14, 172   # 0x32de
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32e2
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x32e6
        BRA_PRED         4, L332e   # 0x32ea
        LD_LOCAL         R0, 184   # 0x32ee
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32f2
        LD_LOCAL         R1, 192   # 0x32f6
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32fa
        LD_LOCAL         R0, 188   # 0x32fe
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3302
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3306
        C_MOV            R1, R14   # 0x330a
        LD_LOCAL         R2, 176   # 0x330c
        CALL             R14, 124750   # 0x3310
        MOVI             R15, 2   # 0x3314
        LD_GLOBAL        R15, R15, 24   # 0x3318
        SRD              R3, 3   # 0x331c
        C_ADD            R15, R3   # 0x331e
        LD_LOCAL         R10, 180   # 0x3320
        LD_LOCAL         R14, 172   # 0x3324
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3328
        C_BRA            L333c   # 0x332c
L332e:  LD_LOCAL         R2, 196   # 0x332e
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3332
        C_ADDI           R1, 1   # 0x3336
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3338
L333c:  LD_LOCAL         R1, 212   # 0x333c
        MOVI             R2, 1   # 0x3340
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3344
        LD_LOCAL         R6, 176   # 0x3348
        ADDI48           R2, R6, 27296   # 0x334c
        MOVI             R1, 0   # 0x3352
        ST_LOCAL         R2, 200   # 0x3356
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x335a
        ADDI48           R2, R6, 27292   # 0x335e
        ST_LOCAL         R2, 204   # 0x3364
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3368
        LD_LOCAL         R1, 208   # 0x336c
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3370
        ST_LOCAL         R1, 224   # 0x3374
        SETP_NE_NPI      P0, R0, R0, 3   # 0x3378
        LD_LOCAL         R1, 184   # 0x337c
        LD_LOCAL         R3, 192   # 0x3380
        LD_LOCAL         R2, 188   # 0x3384
        BRA_PRED         0, L3556   # 0x3388
L338c:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x338c
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3390
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3394
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3398
        C_MOV            R1, R14   # 0x339c
        C_MOV            R2, R6   # 0x339e
        CALL             R14, 124678   # 0x33a0
        MOVI             R15, 2   # 0x33a4
        LD_GLOBAL        R15, R15, 24   # 0x33a8
        SRD              R3, 3   # 0x33ac
        C_ADD            R15, R3   # 0x33ae
        LD_LOCAL         R10, 180   # 0x33b0
        LD_LOCAL         R14, 172   # 0x33b4
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33b8
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x33bc
        BRA_PRED         4, L3560   # 0x33c0
        LD_LOCAL         R2, 204   # 0x33c4
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33c8
        ADDI             R1, R0, 1   # 0x33cc
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33d0
        LD_LOCAL         R9, 192   # 0x33d4
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x33d8
        MOVI             R2, 24   # 0x33dc
        LD_LOCAL         R6, 176   # 0x33e0
        MADLO            R7, R3, R2, R6   # 0x33e4
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x33e8
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x33ec
        C_MOV            R2, R6   # 0x33f0
        BRA_PRED         0, L3426   # 0x33f2
        SETP_NE_NPI      P0, R0, R4, 4   # 0x33f6
        BRA_PRED         0, L3412   # 0x33fa
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x33fe
        LD_LOCAL         R6, 212   # 0x3402
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x3406
        SETP_NE_NP       P0, R0, R5, R6   # 0x340a
        BRA_PRED         4, L3426   # 0x340e
L3412:  LD_LOCAL         R5, 208   # 0x3412
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3416
        MOVI             R6, 256   # 0x341a
        SETP_LT_NP       P0, R0, R5, R6   # 0x341e
        BRA_PRED         0, L3436   # 0x3422
L3426:  LD_LOCAL         R3, 196   # 0x3426
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x342a
        C_ADDI           R4, 1   # 0x342e
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3430
        C_BRA            L348e   # 0x3434
L3436:  ADDI             R6, R5, 1   # 0x3436
        LD_LOCAL         R8, 208   # 0x343a
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x343e
        C_SHLI           R5, 4   # 0x3442
        C_ADD            R5, R2   # 0x3444
        ADDI48           R6, R5, 12292   # 0x3446
        ST_GLOBAL_IDX    R4, R14, R6, 0, 0   # 0x344c
        ADDI48           R4, R5, 12288   # 0x3450
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3456
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x345a
        ADDI48           R4, R5, 12296   # 0x345e
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3464
        ADDI48           R3, R5, 12300   # 0x3468
        LD_GLOBAL_IDX    R4, R14, R7, 0, 20   # 0x346e
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3472
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x3476
        MOVI             R3, 4   # 0x347a
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x347e
        LD_LOCAL         R3, 212   # 0x3482
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3486
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x348a
L348e:  LD_LOCAL         R3, 200   # 0x348e
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3492
        SETP_LT_NP       P0, R0, R0, R3   # 0x3496
        LD_LOCAL         R4, 188   # 0x349a
        BRA_PRED         0, L34aa   # 0x349e
        LD_LOCAL         R3, 200   # 0x34a2
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x34a6
L34aa:  MOVI             R1, 255   # 0x34aa
        SETP_LT_NP       P0, R0, R0, R1   # 0x34ae
        LD_LOCAL         R3, 184   # 0x34b2
        BRA_PRED         0, L34c8   # 0x34b6
        LD_LOCAL         R1, 196   # 0x34ba
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34be
        C_ADDI           R0, 1   # 0x34c2
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34c4
L34c8:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34c8
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x34cc
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x34d0
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34d4
        C_MOV            R1, R14   # 0x34d8
        CALL             R14, 124521   # 0x34da
        MOVI             R15, 2   # 0x34de
        LD_GLOBAL        R15, R15, 24   # 0x34e2
        SRD              R3, 3   # 0x34e6
        C_ADD            R15, R3   # 0x34e8
        LD_LOCAL         R4, 188   # 0x34ea
        LD_LOCAL         R10, 180   # 0x34ee
        LD_LOCAL         R3, 192   # 0x34f2
        LD_LOCAL         R6, 176   # 0x34f6
        LD_LOCAL         R14, 172   # 0x34fa
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34fe
        SETP_NE_NPI      P0, R0, R0, 14   # 0x3502
        LD_LOCAL         R1, 184   # 0x3506
        BRA_PRED         0, L3556   # 0x350a
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x350e
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3512
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x3516
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x351a
        C_MOV            R1, R14   # 0x351e
        C_MOV            R2, R6   # 0x3520
        CALL             R14, 124485   # 0x3522
        MOVI             R15, 2   # 0x3526
        LD_GLOBAL        R15, R15, 24   # 0x352a
        SRD              R3, 3   # 0x352e
        C_ADD            R15, R3   # 0x3530
        LD_LOCAL         R2, 188   # 0x3532
        LD_LOCAL         R10, 180   # 0x3536
        LD_LOCAL         R3, 192   # 0x353a
        LD_LOCAL         R6, 176   # 0x353e
        LD_LOCAL         R14, 172   # 0x3542
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3546
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x354a
        LD_LOCAL         R1, 184   # 0x354e
        BRA_PRED         0, L338c   # 0x3552
L3556:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x3556
        BRA_PRED         4, L35b8   # 0x355a
        C_BRA            L357e   # 0x355e
L3560:  LD_LOCAL         R2, 196   # 0x3560
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3564
        C_ADDI           R1, 1   # 0x3568
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x356a
        LD_LOCAL         R6, 176   # 0x356e
        LD_LOCAL         R3, 192   # 0x3572
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x3576
        BRA_PRED         4, L35b8   # 0x357a
L357e:  LD_LOCAL         R0, 188   # 0x357e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3582
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3586
        LD_LOCAL         R0, 184   # 0x358a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x358e
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3592
        C_MOV            R1, R14   # 0x3596
        C_MOV            R2, R6   # 0x3598
        CALL             R14, 124425   # 0x359a
        MOVI             R15, 2   # 0x359e
        LD_GLOBAL        R15, R15, 24   # 0x35a2
        SRD              R3, 3   # 0x35a6
        C_ADD            R15, R3   # 0x35a8
        LD_LOCAL         R10, 180   # 0x35aa
        LD_LOCAL         R6, 176   # 0x35ae
        LD_LOCAL         R14, 172   # 0x35b2
        C_BRA            L35c6   # 0x35b6
L35b8:  LD_LOCAL         R1, 196   # 0x35b8
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35bc
        C_ADDI           R0, 1   # 0x35c0
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35c2
L35c6:  LD_LOCAL         R5, 228   # 0x35c6
        LD_LOCAL         R7, 232   # 0x35ca
        LD_LOCAL         R8, 236   # 0x35ce
        MOVI             R9, 65535   # 0x35d2
        LD_LOCAL         R0, 220   # 0x35d6
        C_SHLI           R0, 2   # 0x35da
        C_ADD            R0, R6   # 0x35dc
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x35de
        ADDI48           R2, R0, 20612   # 0x35e2
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x35e8
        LD_LOCAL         R1, 204   # 0x35ec
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x35f0
        ADDI48           R0, R0, 20868   # 0x35f4
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x35fa
        LD_GLOBAL_IDX    R3, R14, R5, 0, 0   # 0x35fe
        MOVI             R0, 4093   # 0x3602
        SETP_LT_NP       P0, R0, R0, R3   # 0x3606
        BRA_PRED         0, L3816   # 0x360a
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x360e
        SHLI             R0, R0, 16   # 0x3612
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x3616
        SHRI             R2, R1, 16   # 0x361a
        C_OR             R0, R2   # 0x361e
        C_AND            R1, R9   # 0x3620
        C_ADD            R1, R3   # 0x3622
        MOVI             R2, 12   # 0x3624
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x3628
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x362c
        ADDI             R0, R1, 1   # 0x3630
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3634
        MOVI             R2, 4094   # 0x3638
        SETP_LT_NP       P0, R0, R2, R1   # 0x363c
        BRA_PRED         0, L366c   # 0x3640
        LD_GLOBAL_IDX    R1, R14, R8, 0, 0   # 0x3644
        SHLI             R1, R1, 16   # 0x3648
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x364c
        SHRI             R4, R2, 16   # 0x3650
        C_OR             R1, R4   # 0x3654
        C_AND            R2, R9   # 0x3656
        C_ADD            R0, R2   # 0x3658
        LD_LOCAL         R2, 204   # 0x365a
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x365e
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x3662
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3666
        C_BRA            L367a   # 0x366a
L366c:  LD_LOCAL         R2, 196   # 0x366c
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3670
        C_ADDI           R1, 1   # 0x3674
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3676
L367a:  ADDI             R1, R0, 1   # 0x367a
        ST_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x367e
        MOVI             R2, 4094   # 0x3682
        SETP_LT_NP       P0, R0, R2, R0   # 0x3686
        BRA_PRED         0, L36b2   # 0x368a
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x368e
        SHLI             R0, R0, 16   # 0x3692
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x3696
        SHRI             R4, R2, 16   # 0x369a
        C_OR             R0, R4   # 0x369e
        C_AND            R2, R9   # 0x36a0
        C_ADD            R1, R2   # 0x36a2
        MOVI             R2, 0   # 0x36a4
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x36a8
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36ac
        C_BRA            L36c0   # 0x36b0
L36b2:  LD_LOCAL         R2, 196   # 0x36b2
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36b6
        C_ADDI           R0, 1   # 0x36ba
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36bc
L36c0:  ADDI             R0, R1, 1   # 0x36c0
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x36c4
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x36c8
        SETP_NE_NPI      P0, R0, R0, 12   # 0x36cc
        BRA_PRED         0, L3816   # 0x36d0
        LD_LOCAL         R0, 212   # 0x36d4
        MOVI             R1, 1   # 0x36d8
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36dc
        C_MOV            R1, R14   # 0x36e0
        C_MOV            R2, R6   # 0x36e2
        CALL             R14, 127536   # 0x36e4
        MOVI             R15, 2   # 0x36e8
        LD_GLOBAL        R15, R15, 24   # 0x36ec
        SRD              R3, 3   # 0x36f0
        C_ADD            R15, R3   # 0x36f2
        LD_LOCAL         R5, 180   # 0x36f4
        LD_LOCAL         R6, 176   # 0x36f8
        LD_LOCAL         R14, 172   # 0x36fc
        LD_LOCAL         R0, 208   # 0x3700
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3704
        LD_LOCAL         R8, 224   # 0x3708
        SETP_LE_NP       P0, R0, R1, R8   # 0x370c
        MOVI             R7, 24   # 0x3710
        BRA_PRED         0, L3806   # 0x3714
        SUB              R0, R1, R8, R0   # 0x3718
        C_ANDI           R0, 1   # 0x371c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x371e
        C_MOV            R0, R1   # 0x3722
        BRA_PRED         4, L376a   # 0x3724
        ADDI             R0, R1, -1   # 0x3728
        SHLI             R2, R0, 4   # 0x372c
        C_ADD            R2, R6   # 0x3730
        ADDI48           R3, R2, 12288   # 0x3732
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3738
        MADLO            R3, R3, R7, R6   # 0x373c
        ADDI48           R4, R2, 12292   # 0x3740
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3746
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x374a
        ADDI48           R4, R2, 12296   # 0x374e
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3754
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x3758
        ADDI48           R2, R2, 12300   # 0x375c
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3762
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x3766
L376a:  ADDI             R2, R8, 1   # 0x376a
        SETP_EQ_NP       P0, R0, R1, R2   # 0x376e
        BRA_PRED         0, L37fe   # 0x3772
L3776:  SHLI             R1, R0, 4   # 0x3776
        C_ADD            R1, R6   # 0x377a
        ADDI48           R2, R1, 12272   # 0x377c
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3782
        MADLO            R2, R2, R7, R6   # 0x3786
        ADDI48           R3, R1, 12276   # 0x378a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3790
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x3794
        ADDI48           R3, R1, 12280   # 0x3798
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x379e
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37a2
        ADDI48           R1, R1, 12284   # 0x37a6
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37ac
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37b0
        ADDI             R0, R0, -2   # 0x37b4
        SHLI             R1, R0, 4   # 0x37b8
        C_ADD            R1, R6   # 0x37bc
        ADDI48           R2, R1, 12288   # 0x37be
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37c4
        MADLO            R2, R2, R7, R6   # 0x37c8
        ADDI48           R3, R1, 12292   # 0x37cc
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37d2
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37d6
        ADDI48           R3, R1, 12296   # 0x37da
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37e0
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37e4
        ADDI48           R1, R1, 12300   # 0x37e8
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37ee
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37f2
        SETP_LT_NP       P0, R0, R8, R0   # 0x37f6
        BRA_PRED         0, L3776   # 0x37fa
L37fe:  LD_LOCAL         R0, 208   # 0x37fe
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x3802
L3806:  LD_LOCAL         R0, 212   # 0x3806
        MOVI             R1, 0   # 0x380a
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x380e
        BRA              L3182   # 0x3812
L3816:  LD_LOCAL         R1, 196   # 0x3816
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x381a
        C_ADDI           R0, 1   # 0x381e
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3820
L3824:  LD_LOCAL         R0, 276   # 0x3824
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3828
        SETP_LT_NPI      P0, R0, R0, 1   # 0x382c
        LD_LOCAL         R8, 252   # 0x3830
        LD_LOCAL         R9, 256   # 0x3834
        BRA_PRED         0, L38b8   # 0x3838
        MOVI             R1, 0   # 0x383c
        MOVI             R2, 4094   # 0x3840
L3844:  SHLI             R3, R1, 2   # 0x3844
        C_ADD            R3, R6   # 0x3848
        ADDI48           R3, R3, 21124   # 0x384a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3850
        SETP_LT_NP       P0, R0, R2, R3   # 0x3854
        BRA_PRED         0, L38b8   # 0x3858
        ADD              R4, R8, R3, R0   # 0x385c
        SZ_GLOBAL_LD_U8  R3, R9, R4, 0, 1   # 0x3860
        SZ_GLOBAL_LD_U8  R4, R9, R4, 0, 0   # 0x3864
        LD_LOCAL         R5, 216   # 0x3868
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x386c
        SETP_LE_NP       P0, R0, R5, R4   # 0x3870
        BRA_PRED         0, L38a0   # 0x3874
        C_SHLI           R4, 2   # 0x3878
        C_ADD            R4, R6   # 0x387a
        ADDI48           R5, R4, 20612   # 0x387c
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3882
        SETP_LT_NPI      P0, R0, R5, 0   # 0x3886
        BRA_PRED         0, L38a0   # 0x388a
        ADDI48           R4, R4, 20868   # 0x388e
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3894
        SETP_EQ_NP       P0, R0, R4, R3   # 0x3898
        BRA_PRED         0, L38ae   # 0x389c
L38a0:  LD_LOCAL         R4, 196   # 0x38a0
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38a4
        C_ADDI           R3, 1   # 0x38a8
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38aa
L38ae:  C_ADDI           R1, 1   # 0x38ae
        SETP_NE_NP       P0, R0, R0, R1   # 0x38b0
        BRA_PRED         0, L3844   # 0x38b4
L38b8:  LD_LOCAL         R0, 228   # 0x38b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38bc
        MOVI             R2, 4096   # 0x38c0
        SETP_LT_NP       P0, R0, R0, R2   # 0x38c4
        MOV_P            R2, 0, R0, R0, R0   # 0x38c8
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38cc
        BRA_PRED         0, L38ec   # 0x38d0
        ANDI             R1, R2, 3   # 0x38d4
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38d8
        BRA_PRED         4, L38f4   # 0x38dc
        MOVI48           R3, 2166136261   # 0x38e0
        MOVI             R2, 0   # 0x38e6
        C_BRA            L3944   # 0x38ea
L38ec:  MOVI48           R3, 2166136261   # 0x38ec
        C_BRA            L396c   # 0x38f2
L38f4:  MOVI             R3, 8188   # 0x38f4
        AND              R4, R2, R3, R0   # 0x38f8
        MOVI48           R3, 2166136261   # 0x38fc
        MOVI             R2, 0   # 0x3902
        MOVI48           R5, 16777619   # 0x3906
L390c:  ADD              R6, R2, R8, R0   # 0x390c
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x3910
        C_XOR            R3, R7   # 0x3914
        ADDI             R7, R6, 1   # 0x3916
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x391a
        C_MUL_LO         R3, R5   # 0x391e
        C_XOR            R3, R7   # 0x3920
        C_MUL_LO         R3, R5   # 0x3922
        ADDI             R7, R6, 2   # 0x3924
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3928
        C_XOR            R3, R7   # 0x392c
        C_ADDI           R6, 3   # 0x392e
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x3930
        C_MUL_LO         R3, R5   # 0x3934
        C_XOR            R3, R6   # 0x3936
        C_MUL_LO         R3, R5   # 0x3938
        C_ADDI           R2, 4   # 0x393a
        SETP_EQ_NP       P0, R0, R4, R2   # 0x393c
        BRA_PRED         4, L390c   # 0x3940
L3944:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x3944
        BRA_PRED         0, L396c   # 0x3948
        MOVI48           R4, 16777619   # 0x394c
L3952:  ADD              R5, R8, R2, R0   # 0x3952
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x3956
        C_XOR            R3, R5   # 0x395a
        C_MUL_LO         R3, R4   # 0x395c
        C_ADDI           R2, 1   # 0x395e
        ADDI             R1, R1, -1   # 0x3960
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3964
        BRA_PRED         0, L3952   # 0x3968
L396c:  LD_LOCAL         R1, 244   # 0x396c
        LD_LOCAL         R2, 248   # 0x3970
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3974
        LD_LOCAL         R0, 268   # 0x3978
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x397c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x3980
        LD_LOCAL         R0, 272   # 0x3984
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3988
        ST_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x398c
        LD_LOCAL         R0, 196   # 0x3990
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3994
        ST_GLOBAL_IDX    R3, R1, R2, 0, 16   # 0x3998
        ST_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x399c
        LD_LOCAL         R0, 216   # 0x39a0
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39a4
        ST_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x39a8
        LD_LOCAL         R0, 260   # 0x39ac
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39b0
        ST_GLOBAL_IDX    R0, R1, R2, 0, 24   # 0x39b4
        LD_LOCAL         R0, 264   # 0x39b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39bc
        ST_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x39c0
        LD_LOCAL         R14, 240   # 0x39c4
        C_RET            224   # 0x39c8
        MOVI             R15, 2   # 0x39ca
        LD_GLOBAL        R15, R15, 24   # 0x39ce
        SRD              R14, 3   # 0x39d2
        C_ADD            R15, R14   # 0x39d4
        SRD              R8, 0   # 0x39d6
        SHLI             R0, R8, 15   # 0x39d8
        MOVI             R5, 2   # 0x39dc
        LD_GLOBAL        R2, R5, 52   # 0x39e0
        LD_GLOBAL        R1, R5, 48   # 0x39e4
        LD_GLOBAL        R9, R5, 44   # 0x39e8
        LD_GLOBAL        R6, R5, 40   # 0x39ec
        LD_GLOBAL        R3, R5, 36   # 0x39f0
        LD_GLOBAL        R4, R5, 32   # 0x39f4
        LD_GLOBAL        R11, R5, 56   # 0x39f8
        MUL_LO           R5, R8, R11, R0   # 0x39fc
        SHLI             R10, R5, 3   # 0x3a00
        ST_LOCAL         R5, 284   # 0x3a04
        SHLI             R5, R5, 12   # 0x3a08
        SETP_LT_NPI      P0, R0, R11, 1   # 0x3a0c
        C_ADD            R2, R0   # 0x3a10
        C_ADD            R5, R3   # 0x3a12
        ST_LOCAL         R6, 280   # 0x3a14
        ST_LOCAL         R1, 288   # 0x3a18
        ST_LOCAL         R4, 292   # 0x3a1c
        ST_LOCAL         R8, 324   # 0x3a20
        ST_LOCAL         R2, 296   # 0x3a24
        ST_LOCAL         R5, 320   # 0x3a28
        ST_LOCAL         R9, 332   # 0x3a2c
        ST_LOCAL         R10, 336   # 0x3a30
        BRA_PRED         0, L3a94   # 0x3a34
        SHLI             R0, R10, 2   # 0x3a38
        C_ADD            R0, R9   # 0x3a3c
        ST_GLOBAL        R0, R15, 4   # 0x3a3e
        SRAI             R0, R8, 31   # 0x3a42
        SHRI             R0, R0, 29   # 0x3a46
        C_ADD            R0, R8   # 0x3a4a
        ANDI             R0, R0, -8   # 0x3a4c
        SUB              R3, R8, R0, R0   # 0x3a50
        LD_LOCAL         R5, 320   # 0x3a54
        LD_LOCAL         R6, 280   # 0x3a58
        ST_LOCAL         R11, 300   # 0x3a5c
        CALL             R14, 129522   # 0x3a60
        MOVI             R15, 2   # 0x3a64
        LD_GLOBAL        R15, R15, 24   # 0x3a68
        SRD              R3, 3   # 0x3a6c
        C_ADD            R15, R3   # 0x3a6e
        LD_LOCAL         R11, 300   # 0x3a70
        LD_LOCAL         R10, 336   # 0x3a74
        LD_LOCAL         R9, 332   # 0x3a78
        LD_LOCAL         R5, 320   # 0x3a7c
        LD_LOCAL         R2, 296   # 0x3a80
        LD_LOCAL         R8, 324   # 0x3a84
        LD_LOCAL         R4, 292   # 0x3a88
        LD_LOCAL         R1, 288   # 0x3a8c
        LD_LOCAL         R6, 280   # 0x3a90
L3a94:  SETP_LT_NPI      P0, R0, R11, 2   # 0x3a94
        BRA_PRED         0, L3c04   # 0x3a98
        MOVI             R7, 1   # 0x3a9c
        ADDI             R0, R11, -1   # 0x3aa0
        ANDI             R3, R0, 1   # 0x3aa4
        ST_LOCAL         R3, 340   # 0x3aa8
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x3aac
        BRA_PRED         0, L3bb8   # 0x3ab0
        LD_LOCAL         R6, 284   # 0x3ab4
        C_SHLI           R6, 5   # 0x3ab8
        LD_LOCAL         R3, 332   # 0x3aba
        C_ADD            R3, R6   # 0x3abe
        MOVI             R9, 16   # 0x3ac0
        MOVI             R10, 0   # 0x3ac4
        ANDI             R0, R0, -2   # 0x3ac8
        C_NEG            R0, R0   # 0x3acc
        ST_LOCAL         R0, 328   # 0x3ace
        ADDI             R3, R3, 64   # 0x3ad2
L3ad6:  ST_LOCAL         R3, 284   # 0x3ad6
        ST_LOCAL         R10, 308   # 0x3ada
        ST_LOCAL         R9, 304   # 0x3ade
        ST_LOCAL         R7, 300   # 0x3ae2
        ADDI             R0, R3, -32   # 0x3ae6
        ST_GLOBAL        R0, R15, 4   # 0x3aea
        ADD              R3, R8, R7, R0   # 0x3aee
        ST_LOCAL         R3, 316   # 0x3af2
        SRAI             R0, R3, 31   # 0x3af6
        SHRI             R0, R0, 29   # 0x3afa
        C_ADD            R0, R3   # 0x3afe
        ANDI             R0, R0, -8   # 0x3b00
        C_SUB            R3, R0   # 0x3b04
        ADD              R0, R5, R10, R0   # 0x3b06
        ST_LOCAL         R0, 312   # 0x3b0a
        ADDI48           R5, R0, 4096   # 0x3b0e
        LD_LOCAL         R6, 280   # 0x3b14
        CALL             R14, 129430   # 0x3b18
        MOVI             R15, 2   # 0x3b1c
        LD_GLOBAL        R15, R15, 24   # 0x3b20
        SRD              R3, 3   # 0x3b24
        C_ADD            R15, R3   # 0x3b26
        LD_LOCAL         R0, 316   # 0x3b28
        C_ADDI           R0, 1   # 0x3b2c
        SRAI             R1, R0, 31   # 0x3b2e
        SHRI             R1, R1, 29   # 0x3b32
        C_ADD            R1, R0   # 0x3b36
        ANDI             R1, R1, -8   # 0x3b38
        SUB              R3, R0, R1, R0   # 0x3b3c
        LD_LOCAL         R0, 312   # 0x3b40
        ADDI48           R5, R0, 8192   # 0x3b44
        LD_LOCAL         R0, 284   # 0x3b4a
        ST_GLOBAL        R0, R15, 4   # 0x3b4e
        LD_LOCAL         R1, 288   # 0x3b52
        LD_LOCAL         R2, 296   # 0x3b56
        LD_LOCAL         R4, 292   # 0x3b5a
        LD_LOCAL         R6, 280   # 0x3b5e
        CALL             R14, 129393   # 0x3b62
        MOVI             R15, 2   # 0x3b66
        LD_GLOBAL        R15, R15, 24   # 0x3b6a
        SRD              R3, 3   # 0x3b6e
        C_ADD            R15, R3   # 0x3b70
        LD_LOCAL         R3, 284   # 0x3b72
        LD_LOCAL         R10, 308   # 0x3b76
        LD_LOCAL         R9, 304   # 0x3b7a
        LD_LOCAL         R7, 300   # 0x3b7e
        LD_LOCAL         R5, 320   # 0x3b82
        LD_LOCAL         R2, 296   # 0x3b86
        LD_LOCAL         R8, 324   # 0x3b8a
        LD_LOCAL         R4, 292   # 0x3b8e
        LD_LOCAL         R1, 288   # 0x3b92
        LD_LOCAL         R6, 280   # 0x3b96
        ADDI48           R10, R10, 8192   # 0x3b9a
        ADDI             R9, R9, 16   # 0x3ba0
        ADDI             R3, R3, 64   # 0x3ba4
        C_ADDI           R7, 2   # 0x3ba8
        LD_LOCAL         R0, 328   # 0x3baa
        C_ADD            R0, R7   # 0x3bae
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3bb0
        BRA_PRED         0, L3ad6   # 0x3bb4
L3bb8:  LD_LOCAL         R0, 340   # 0x3bb8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3bbc
        LD_LOCAL         R0, 332   # 0x3bc0
        LD_LOCAL         R3, 336   # 0x3bc4
        BRA_PRED         0, L3c04   # 0x3bc8
        C_SHLI           R3, 2   # 0x3bcc
        C_ADD            R0, R3   # 0x3bce
        SHLI             R3, R7, 5   # 0x3bd0
        C_ADD            R0, R3   # 0x3bd4
        ST_GLOBAL        R0, R15, 4   # 0x3bd6
        ADD              R0, R7, R8, R0   # 0x3bda
        SRAI             R3, R0, 31   # 0x3bde
        SHRI             R3, R3, 29   # 0x3be2
        C_ADD            R3, R0   # 0x3be6
        ANDI             R3, R3, -8   # 0x3be8
        SUB              R3, R0, R3, R0   # 0x3bec
        C_SHLI           R7, 12   # 0x3bf0
        C_ADD            R5, R7   # 0x3bf2
        CALL             R14, 129320   # 0x3bf4
        MOVI             R15, 2   # 0x3bf8
        LD_GLOBAL        R15, R15, 24   # 0x3bfc
        SRD              R3, 3   # 0x3c00
        C_ADD            R15, R3   # 0x3c02
L3c04:  C_EXIT           0   # 0x3c04

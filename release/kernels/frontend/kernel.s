# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x39d4.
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
        BRA_PRED         2, L0276   # 0x024c
        C_BRA            L0278   # 0x0250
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
        BRA_PRED         6, L0278   # 0x0272
L0276:  C_BRA            L01f6   # 0x0276
L0278:  ADD              R4, R10, R13, R0   # 0x0278
        SZ_GLOBAL_LD_U8  R7, R3, R4, 0, 0   # 0x027c
        MOVI             R0, 0   # 0x0280
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0284
        BRA_PRED         0, L0320   # 0x0288
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x028c
        BRA_PRED         0, L0328   # 0x0290
        SHLI             R6, R7, 24   # 0x0294
        SRAI             R6, R6, 24   # 0x0298
        ORI              R15, R6, 32   # 0x029c
        ADDI             R15, R15, -123   # 0x02a0
        SETP_LT_U_NPI    P0, R0, R15, -26   # 0x02a4
        BRA_PRED         4, L0328   # 0x02a8
        ADDI             R15, R6, -58   # 0x02ac
        SETP_LT_U_NPI    P0, R0, R15, -10   # 0x02b0
        BRA_PRED         4, L03e0   # 0x02b4
        ADDI             R4, R13, 1   # 0x02b8
        ADD              R5, R10, R4, R0   # 0x02bc
        SZ_GLOBAL_LD_U8  R5, R3, R5, 0, 0   # 0x02c0
        MOVI             R3, 46   # 0x02c4
        SETP_LT_NP       P0, R0, R3, R7   # 0x02c8
        MOVI             R3, 19   # 0x02cc
        BRA_PRED         4, L0480   # 0x02d0
        MOVI             R6, 93   # 0x02d4
        SETP_LT_NP       P0, R0, R6, R7   # 0x02d8
        BRA_PRED         0, L04ba   # 0x02dc
        MOVI             R6, 59   # 0x02e0
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e4
        BRA_PRED         4, L0540   # 0x02e8
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02ec
        BRA_PRED         0, L05d2   # 0x02f0
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f4
        BRA_PRED         0, L05ac   # 0x02f8
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x02fc
        BRA_PRED         4, L05ec   # 0x0300
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0304
        BRA_PRED         0, L0622   # 0x0308
        MOVI             R3, 29   # 0x030c
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0310
        BRA_PRED         0, L05ec   # 0x0314
        MOVI             R3, 32   # 0x0318
        BRA              L0626   # 0x031c
L0320:  MOVI             R3, 0   # 0x0320
        BRA              L0628   # 0x0324
L0328:  ST_LOCAL         R8, 24   # 0x0328
        ST_LOCAL         R14, 20   # 0x032c
        MOVI48           R6, 2166136261   # 0x0330
        MOVI             R5, 0   # 0x0336
        MOVI48           R0, 16777619   # 0x033a
        MOVI48           R14, 4294967269   # 0x0340
        MOVI48           R15, 4294967285   # 0x0346
L034c:  ANDI             R7, R7, 255   # 0x034c
        C_XOR            R6, R7   # 0x0350
        C_MUL_LO         R6, R0   # 0x0352
        ADD              R7, R13, R5, R0   # 0x0354
        C_ADD            R7, R10   # 0x0358
        C_ADDI           R7, 1   # 0x035a
        SZ_GLOBAL_LD_U8  R7, R3, R7, 0, 0   # 0x035c
        C_ADDI           R5, 1   # 0x0360
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x0362
        BRA_PRED         0, L038e   # 0x0366
        SHLI             R8, R7, 24   # 0x036a
        SRAI             R8, R8, 24   # 0x036e
        ORI              R9, R8, 32   # 0x0372
        ADDI             R9, R9, -123   # 0x0376
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x037a
        BRA_PRED         0, L038e   # 0x037e
        ADDI             R8, R8, -58   # 0x0382
        SETP_LT_U_NP     P0, R0, R15, R8   # 0x0386
        BRA_PRED         4, L0390   # 0x038a
L038e:  C_BRA            L034c   # 0x038e
L0390:  ST_LOCAL         R1, 12   # 0x0390
        LD_LOCAL         R1, 12   # 0x0394
        ST_LOCAL         R2, 16   # 0x0398
        LD_LOCAL         R2, 16   # 0x039c
        ST_LOCAL         R5, 28   # 0x03a0
        CALL             R14, 130604   # 0x03a4
        LD_LOCAL         R2, 16   # 0x03a8
        C_MOV            R0, R1   # 0x03ac
        LD_LOCAL         R1, 12   # 0x03ae
        LD_LOCAL         R3, 28   # 0x03b2
        C_ADD            R13, R3   # 0x03b6
        MOVI             R3, 24   # 0x03b8
        MADLO            R4, R0, R3, R2   # 0x03bc
        LD_GLOBAL_IDX    R5, R1, R4, 0, 12   # 0x03c0
        MOVI             R3, 2   # 0x03c4
        SETP_NE_NPI      P0, R0, R5, 2   # 0x03c8
        BRA_PRED         0, L03d4   # 0x03cc
        LD_GLOBAL_IDX    R3, R1, R4, 0, 16   # 0x03d0
L03d4:  LD_LOCAL         R14, 20   # 0x03d4
        LD_LOCAL         R8, 24   # 0x03d8
        BRA              L0628   # 0x03dc
L03e0:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03e0
        BRA_PRED         0, L044e   # 0x03e4
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e8
        ANDI             R0, R0, 223   # 0x03ec
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03f0
        BRA_PRED         0, L044e   # 0x03f4
        MOVI             R0, 0   # 0x03f8
        C_ADDI           R13, 1   # 0x03fc
        MOVI             R4, 9   # 0x03fe
        PMOV_IMM         P0, 4294967295   # 0x0402
L0408:  ADD              R6, R13, R10, R0   # 0x0408
        C_ADDI           R6, 1   # 0x040c
        SZ_GLOBAL_LD_S8  R7, R3, R6, 0, 0   # 0x040e
        ADDI             R6, R7, -48   # 0x0412
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x0416
        BRA_PRED         5, L0440   # 0x041a
        ORI              R6, R7, 32   # 0x041e
        SHLI             R7, R0, 4   # 0x0422
        C_ADD            R7, R6   # 0x0426
        ADDI             R7, R7, -87   # 0x0428
        ADDI             R6, R6, -97   # 0x042c
        SETP_LT_U_NPI    P1, R0, R6, 6   # 0x0430
        MOV_P            R0, 1, R7, R0, R0   # 0x0434
        C_ADDI           R13, 1   # 0x0438
        BRA_PRED         5, L0478   # 0x043a
        C_BRA            L044c   # 0x043e
L0440:  C_SHLI           R0, 4   # 0x0440
        C_OR             R0, R6   # 0x0442
        POR              P1, 0, 0   # 0x0444
        C_ADDI           R13, 1   # 0x0446
        BRA_PRED         5, L0478   # 0x0448
L044c:  C_BRA            L0408   # 0x044c
L044e:  MOVI             R0, 0   # 0x044e
        ADDI             R7, R6, -48   # 0x0452
        MOVI             R4, 10   # 0x0456
        MOVI             R6, 9   # 0x045a
L045e:  MADLO            R0, R0, R4, R7   # 0x045e
        C_ADDI           R13, 1   # 0x0462
        ADD              R7, R10, R13, R0   # 0x0464
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x0468
        ADDI             R7, R7, -48   # 0x046c
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0470
        BRA_PRED         4, L045e   # 0x0474
L0478:  MOVI             R3, 1   # 0x0478
        BRA              L0628   # 0x047c
L0480:  MOVI             R6, 40   # 0x0480
        SETP_LT_NP       P0, R0, R6, R7   # 0x0484
        BRA_PRED         4, L04e8   # 0x0488
        MOVI             R5, 42   # 0x048c
        SETP_LT_NP       P0, R0, R5, R7   # 0x0490
        BRA_PRED         4, L0528   # 0x0494
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x0498
        BRA_PRED         0, L05a4   # 0x049c
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x04a0
        BRA_PRED         0, L059c   # 0x04a4
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04a8
        BRA_PRED         4, L05ec   # 0x04ac
        MOVI             R3, 34   # 0x04b0
        C_MOV            R13, R4   # 0x04b4
        BRA              L0628   # 0x04b6
L04ba:  MOVI             R6, 123   # 0x04ba
        SETP_LT_NP       P0, R0, R6, R7   # 0x04be
        BRA_PRED         4, L0558   # 0x04c2
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04c6
        BRA_PRED         0, L05f0   # 0x04ca
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04ce
        BRA_PRED         0, L05c2   # 0x04d2
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04d6
        BRA_PRED         4, L05ec   # 0x04da
        MOVI             R3, 18   # 0x04de
        C_MOV            R13, R4   # 0x04e2
        BRA              L0628   # 0x04e4
L04e8:  MOVI             R6, 37   # 0x04e8
        SETP_LT_NP       P0, R0, R6, R7   # 0x04ec
        BRA_PRED         0, L050e   # 0x04f0
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x04f4
        BRA_PRED         0, L0570   # 0x04f8
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x04fc
        BRA_PRED         4, L05ec   # 0x0500
        MOVI             R3, 37   # 0x0504
        C_MOV            R13, R4   # 0x0508
        BRA              L0628   # 0x050a
L050e:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x050e
        BRA_PRED         0, L0586   # 0x0512
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x0516
        BRA_PRED         4, L05ec   # 0x051a
        MOVI             R3, 10   # 0x051e
        C_MOV            R13, R4   # 0x0522
        BRA              L0628   # 0x0524
L0528:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x0528
        BRA_PRED         0, L05ca   # 0x052c
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x0530
        BRA_PRED         4, L05ec   # 0x0534
        MOVI             R3, 35   # 0x0538
        C_MOV            R13, R4   # 0x053c
        C_BRA            L0628   # 0x053e
L0540:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x0540
        BRA_PRED         0, L060c   # 0x0544
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x0548
        BRA_PRED         4, L05ec   # 0x054c
        MOVI             R3, 15   # 0x0550
        C_MOV            R13, R4   # 0x0554
        C_BRA            L0628   # 0x0556
L0558:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0558
        BRA_PRED         0, L0614   # 0x055c
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x0560
        BRA_PRED         4, L05ec   # 0x0564
        MOVI             R3, 12   # 0x0568
        C_MOV            R13, R4   # 0x056c
        C_BRA            L0628   # 0x056e
L0570:  ADDI             R3, R13, 2   # 0x0570
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0574
        MOV_P            R4, 0, R3, R0, R0   # 0x0578
        MOVI             R5, 26   # 0x057c
        MOVI             R3, 17   # 0x0580
        C_BRA            L0604   # 0x0584
L0586:  ADDI             R3, R13, 2   # 0x0586
        SETP_EQ_NPI      P0, R0, R5, 38   # 0x058a
        MOV_P            R4, 0, R3, R0, R0   # 0x058e
        MOVI             R5, 21   # 0x0592
        MOVI             R3, 24   # 0x0596
        C_BRA            L0604   # 0x059a
L059c:  MOVI             R3, 14   # 0x059c
        C_MOV            R13, R4   # 0x05a0
        C_BRA            L0628   # 0x05a2
L05a4:  MOVI             R3, 33   # 0x05a4
        C_MOV            R13, R4   # 0x05a8
        C_BRA            L0628   # 0x05aa
L05ac:  ADDI             R3, R13, 2   # 0x05ac
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x05b0
        MOV_P            R4, 0, R3, R0, R0   # 0x05b4
        MOVI             R5, 25   # 0x05b8
        MOVI             R3, 16   # 0x05bc
        C_BRA            L0604   # 0x05c0
L05c2:  MOVI             R3, 13   # 0x05c2
        C_MOV            R13, R4   # 0x05c6
        C_BRA            L0628   # 0x05c8
L05ca:  MOVI             R3, 11   # 0x05ca
        C_MOV            R13, R4   # 0x05ce
        C_BRA            L0628   # 0x05d0
L05d2:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x05d2
        BRA_PRED         0, L061c   # 0x05d6
        MOVI             R3, 27   # 0x05da
        SETP_NE_NPI      P0, R0, R5, 60   # 0x05de
        BRA_PRED         0, L05ec   # 0x05e2
        MOVI             R3, 31   # 0x05e6
        C_BRA            L0626   # 0x05ea
L05ec:  C_MOV            R13, R4   # 0x05ec
        C_BRA            L0628   # 0x05ee
L05f0:  ADDI             R3, R13, 2   # 0x05f0
        SETP_EQ_NPI      P0, R0, R5, 124   # 0x05f4
        MOV_P            R4, 0, R3, R0, R0   # 0x05f8
        MOVI             R5, 20   # 0x05fc
        MOVI             R3, 22   # 0x0600
L0604:  MOV_P            R3, 0, R5, R0, R0   # 0x0604
        C_MOV            R13, R4   # 0x0608
        C_BRA            L0628   # 0x060a
L060c:  MOVI             R3, 36   # 0x060c
        C_MOV            R13, R4   # 0x0610
        C_BRA            L0628   # 0x0612
L0614:  MOVI             R3, 23   # 0x0614
        C_MOV            R13, R4   # 0x0618
        C_BRA            L0628   # 0x061a
L061c:  MOVI             R3, 28   # 0x061c
        C_BRA            L0626   # 0x0620
L0622:  MOVI             R3, 30   # 0x0622
L0626:  C_ADDI           R13, 2   # 0x0626
L0628:  ST_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x0628
        ADDI48           R4, R2, 27340   # 0x062c
        ST_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x0632
        ADDI48           R0, R2, 27336   # 0x0636
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x063c
        ADDI48           R0, R2, 27320   # 0x0640
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0646
        C_ADDI           R2, 1   # 0x064a
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x064c
        C_RET            224   # 0x0650
        ADDI48           R0, R2, 27360   # 0x0652
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0658
        ADDI             R4, R3, 128   # 0x065c
        MOVI             R5, 255   # 0x0660
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x0664
        BRA_PRED         0, L06ac   # 0x0668
        MOVI             R4, 4095   # 0x066c
        SETP_LT_NP       P0, R0, R4, R6   # 0x0670
        BRA_PRED         0, L06f2   # 0x0674
        ADDI48           R4, R2, 27356   # 0x0678
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x067e
        SHLI             R4, R4, 16   # 0x0682
        ADDI48           R5, R2, 27352   # 0x0686
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x068c
        SHRI             R7, R5, 16   # 0x0690
        C_OR             R4, R7   # 0x0694
        MOVI             R7, 65535   # 0x0696
        C_AND            R5, R7   # 0x069a
        C_ADD            R5, R6   # 0x069c
        MOVI             R6, 1   # 0x069e
        SZ_GLOBAL_ST_8   R6, R4, R5, 0, 0   # 0x06a2
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06a6
        C_BRA            L0702   # 0x06aa
L06ac:  MOVI             R4, 4095   # 0x06ac
        SETP_LT_NP       P0, R0, R4, R6   # 0x06b0
        ADDI48           R4, R2, 27324   # 0x06b4
        ADDI48           R5, R2, 27356   # 0x06ba
        ADDI48           R2, R2, 27352   # 0x06c0
        BRA_PRED         0, L0740   # 0x06c6
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x06ca
        SHLI             R7, R7, 16   # 0x06ce
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x06d2
        SHRI             R8, R15, 16   # 0x06d6
        C_OR             R7, R8   # 0x06da
        MOVI             R8, 65535   # 0x06dc
        C_AND            R15, R8   # 0x06e0
        C_ADD            R6, R15   # 0x06e2
        MOVI             R15, 2   # 0x06e4
        SZ_GLOBAL_ST_8   R15, R7, R6, 0, 0   # 0x06e8
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06ec
        C_BRA            L074a   # 0x06f0
L06f2:  ADDI48           R4, R2, 27324   # 0x06f2
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06f8
        C_ADDI           R5, 1   # 0x06fc
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06fe
L0702:  ADDI             R7, R6, 1   # 0x0702
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0706
        MOVI             R4, 4094   # 0x070a
        SETP_LT_NP       P0, R0, R4, R6   # 0x070e
        BRA_PRED         0, L0782   # 0x0712
        ADDI48           R4, R2, 27356   # 0x0716
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x071c
        SHLI             R4, R4, 16   # 0x0720
        ADDI48           R2, R2, 27352   # 0x0724
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x072a
        SHRI             R5, R2, 16   # 0x072e
        C_OR             R4, R5   # 0x0732
        MOVI             R5, 65535   # 0x0734
        C_AND            R2, R5   # 0x0738
        C_ADD            R2, R7   # 0x073a
        BRA              L085a   # 0x073c
L0740:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0740
        C_ADDI           R7, 1   # 0x0744
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0746
L074a:  ADDI             R7, R6, 1   # 0x074a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x074e
        MOVI             R15, 4094   # 0x0752
        SETP_LT_NP       P0, R0, R15, R6   # 0x0756
        BRA_PRED         0, L0794   # 0x075a
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x075e
        SHLI             R6, R6, 16   # 0x0762
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0766
        SHRI             R8, R15, 16   # 0x076a
        C_OR             R6, R8   # 0x076e
        MOVI             R8, 65535   # 0x0770
        C_AND            R15, R8   # 0x0774
        C_ADD            R7, R15   # 0x0776
        SZ_GLOBAL_ST_8   R3, R6, R7, 0, 0   # 0x0778
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x077c
        C_BRA            L079e   # 0x0780
L0782:  ADDI48           R2, R2, 27324   # 0x0782
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0788
        C_ADDI           R3, 1   # 0x078c
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x078e
        C_BRA            L086e   # 0x0792
L0794:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0794
        C_ADDI           R6, 1   # 0x0798
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x079a
L079e:  ADDI             R15, R7, 1   # 0x079e
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07a2
        MOVI             R6, 4094   # 0x07a6
        SETP_LT_NP       P0, R0, R6, R7   # 0x07aa
        BRA_PRED         0, L07da   # 0x07ae
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07b2
        SHLI             R6, R6, 16   # 0x07b6
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07ba
        SHRI             R8, R7, 16   # 0x07be
        C_OR             R6, R8   # 0x07c2
        MOVI             R8, 65535   # 0x07c4
        C_AND            R7, R8   # 0x07c8
        C_ADD            R7, R15   # 0x07ca
        SHRI             R15, R3, 8   # 0x07cc
        SZ_GLOBAL_ST_8   R15, R6, R7, 0, 0   # 0x07d0
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07d4
        C_BRA            L07e4   # 0x07d8
L07da:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07da
        C_ADDI           R6, 1   # 0x07de
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07e0
L07e4:  ADDI             R6, R15, 1   # 0x07e4
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x07e8
        MOVI             R7, 4094   # 0x07ec
        SETP_LT_NP       P0, R0, R7, R15   # 0x07f0
        SRAI             R3, R3, 16   # 0x07f4
        BRA_PRED         0, L0820   # 0x07f8
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x07fc
        SHLI             R7, R7, 16   # 0x0800
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0804
        SHRI             R8, R15, 16   # 0x0808
        C_OR             R7, R8   # 0x080c
        MOVI             R8, 65535   # 0x080e
        C_AND            R15, R8   # 0x0812
        C_ADD            R6, R15   # 0x0814
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x0816
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x081a
        C_BRA            L082a   # 0x081e
L0820:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0820
        C_ADDI           R7, 1   # 0x0824
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0826
L082a:  ADDI             R7, R6, 1   # 0x082a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x082e
        MOVI             R15, 4094   # 0x0832
        SETP_LT_NP       P0, R0, R15, R6   # 0x0836
        BRA_PRED         0, L0864   # 0x083a
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x083e
        SHLI             R4, R4, 16   # 0x0842
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0846
        SHRI             R5, R2, 16   # 0x084a
        C_OR             R4, R5   # 0x084e
        MOVI             R5, 65535   # 0x0850
        C_AND            R2, R5   # 0x0854
        C_ADD            R2, R7   # 0x0856
        C_SHRI           R3, 8   # 0x0858
L085a:  SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x085a
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x085e
        C_BRA            L086e   # 0x0862
L0864:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0864
        C_ADDI           R2, 1   # 0x0868
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x086a
L086e:  ADDI             R2, R7, 1   # 0x086e
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0872
        C_RET            224   # 0x0876
        MOVI             R0, 1   # 0x0878
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x087c
        MOVI             R0, 29   # 0x0880
        SETP_LT_NP       P0, R0, R0, R1   # 0x0884
        BRA_PRED         0, L08ba   # 0x0888
        MOVI             R0, 25   # 0x088c
        SETP_LT_NP       P0, R0, R0, R1   # 0x0890
        BRA_PRED         0, L08ec   # 0x0894
        MOVI             R0, 23   # 0x0898
        SETP_LT_NP       P0, R0, R0, R1   # 0x089c
        BRA_PRED         0, L0932   # 0x08a0
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x08a4
        BRA_PRED         0, L0a00   # 0x08a8
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x08ac
        BRA_PRED         4, L0a54   # 0x08b0
        XOR              R1, R3, R2, R0   # 0x08b4
        C_RET            224   # 0x08b8
L08ba:  MOVI             R0, 33   # 0x08ba
        SETP_LT_NP       P0, R0, R0, R1   # 0x08be
        BRA_PRED         0, L0910   # 0x08c2
        MOVI             R0, 31   # 0x08c6
        SETP_LT_NP       P0, R0, R0, R1   # 0x08ca
        BRA_PRED         0, L0948   # 0x08ce
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x08d2
        BRA_PRED         0, L0a06   # 0x08d6
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x08da
        BRA_PRED         4, L0a54   # 0x08de
        ANDI             R0, R3, 31   # 0x08e2
        SHL              R1, R2, R0, R0   # 0x08e6
        C_RET            224   # 0x08ea
L08ec:  MOVI             R0, 27   # 0x08ec
        SETP_LT_NP       P0, R0, R0, R1   # 0x08f0
        BRA_PRED         0, L095e   # 0x08f4
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x08f8
        BRA_PRED         0, L0a0c   # 0x08fc
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x0900
        BRA_PRED         4, L0a54   # 0x0904
        SETP_LT_NP       P0, R0, R2, R3   # 0x0908
        BRA              L0a2c   # 0x090c
L0910:  MOVI             R0, 35   # 0x0910
        SETP_LT_NP       P0, R0, R0, R1   # 0x0914
        BRA_PRED         0, L0974   # 0x0918
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x091c
        BRA_PRED         0, L0a12   # 0x0920
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x0924
        BRA_PRED         4, L0a54   # 0x0928
        MUL_LO           R1, R3, R2, R0   # 0x092c
        C_RET            224   # 0x0930
L0932:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x0932
        BRA_PRED         0, L0a18   # 0x0936
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x093a
        BRA_PRED         4, L0a54   # 0x093e
        SETP_EQ_NP       P0, R0, R2, R3   # 0x0942
        C_BRA            L0a2c   # 0x0946
L0948:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x0948
        BRA_PRED         0, L0a1e   # 0x094c
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x0950
        BRA_PRED         4, L0a54   # 0x0954
        ADD              R1, R3, R2, R0   # 0x0958
        C_RET            224   # 0x095c
L095e:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x095e
        BRA_PRED         0, L0a28   # 0x0962
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x0966
        BRA_PRED         4, L0a54   # 0x096a
        SETP_LT_NP       P0, R0, R3, R2   # 0x096e
        C_BRA            L0a2c   # 0x0972
L0974:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x0974
        BRA_PRED         0, L0a36   # 0x0978
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x097c
        BRA_PRED         4, L0a54   # 0x0980
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0984
        BRA_PRED         0, L0a54   # 0x0988
        MOVI48           R0, 2147483648   # 0x098c
        SETP_NE_NP       P0, R0, R2, R0   # 0x0992
        BRA_PRED         0, L09a2   # 0x0996
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x099a
        BRA_PRED         0, L0a54   # 0x099e
L09a2:  SRAI             R0, R3, 31   # 0x09a2
        XOR              R1, R3, R0, R0   # 0x09a6
        SUB              R0, R1, R0, R0   # 0x09aa
        SRAI             R1, R2, 31   # 0x09ae
        XOR              R3, R2, R1, R0   # 0x09b2
        SUB              R1, R3, R1, R0   # 0x09b6
        RCP_U32          R3, R0, R0, R0   # 0x09ba
        MUL_LO           R4, R3, R0, R0   # 0x09be
        C_NEG            R4, R4   # 0x09c2
        MUL_HI_U         R4, R3, R4, R0   # 0x09c4
        C_ADD            R3, R4   # 0x09c8
        MUL_HI_U         R3, R1, R3, R0   # 0x09ca
        MUL_LO           R4, R3, R0, R0   # 0x09ce
        SUB              R4, R1, R4, R0   # 0x09d2
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09d6
        ADDI             R5, R3, 1   # 0x09da
        MOV_P            R3, 0, R5, R0, R0   # 0x09de
        SUB              R5, R4, R0, R0   # 0x09e2
        MOV_P            R4, 0, R5, R0, R0   # 0x09e6
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09ea
        ADDI             R4, R3, 1   # 0x09ee
        MOV_P            R3, 0, R4, R0, R0   # 0x09f2
        C_MUL_LO         R0, R3   # 0x09f6
        C_SUB            R1, R0   # 0x09f8
        SETP_LT_NPI      P0, R0, R2, 0   # 0x09fa
        C_BRA            L0ab6   # 0x09fe
L0a00:  OR               R1, R3, R2, R0   # 0x0a00
        C_RET            224   # 0x0a04
L0a06:  SETP_LE_NP       P0, R0, R3, R2   # 0x0a06
        C_BRA            L0a2c   # 0x0a0a
L0a0c:  SETP_NE_NP       P0, R0, R2, R3   # 0x0a0c
        C_BRA            L0a2c   # 0x0a10
L0a12:  SUB              R1, R2, R3, R0   # 0x0a12
        C_RET            224   # 0x0a16
L0a18:  AND              R1, R3, R2, R0   # 0x0a18
        C_RET            224   # 0x0a1c
L0a1e:  ANDI             R0, R3, 31   # 0x0a1e
        SRA              R1, R2, R0, R0   # 0x0a22
        C_RET            224   # 0x0a26
L0a28:  SETP_LE_NP       P0, R0, R2, R3   # 0x0a28
L0a2c:  MOVI             R1, 0   # 0x0a2c
        ADDI_P           R1, 0, R1, 1   # 0x0a30
        C_RET            224   # 0x0a34
L0a36:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0a36
        BRA_PRED         0, L0a54   # 0x0a3a
        MOVI48           R0, 2147483648   # 0x0a3e
        SETP_NE_NP       P0, R0, R2, R0   # 0x0a44
        BRA_PRED         0, L0a5e   # 0x0a48
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0a4c
        BRA_PRED         4, L0a5e   # 0x0a50
L0a54:  MOVI             R1, 0   # 0x0a54
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a58
        C_RET            224   # 0x0a5c
L0a5e:  SRAI             R0, R3, 31   # 0x0a5e
        XOR              R1, R3, R0, R0   # 0x0a62
        SUB              R0, R1, R0, R0   # 0x0a66
        SRAI             R1, R2, 31   # 0x0a6a
        XOR              R4, R2, R1, R0   # 0x0a6e
        C_SUB            R4, R1   # 0x0a72
        RCP_U32          R1, R0, R0, R0   # 0x0a74
        MUL_LO           R5, R1, R0, R0   # 0x0a78
        C_NEG            R5, R5   # 0x0a7c
        MUL_HI_U         R5, R1, R5, R0   # 0x0a7e
        C_ADD            R1, R5   # 0x0a82
        MUL_HI_U         R1, R4, R1, R0   # 0x0a84
        MUL_LO           R5, R1, R0, R0   # 0x0a88
        C_SUB            R4, R5   # 0x0a8c
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a8e
        ADDI             R5, R1, 1   # 0x0a92
        MOV_P            R1, 0, R5, R0, R0   # 0x0a96
        SUB              R5, R4, R0, R0   # 0x0a9a
        MOV_P            R4, 0, R5, R0, R0   # 0x0a9e
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0aa2
        ADDI             R0, R1, 1   # 0x0aa6
        MOV_P            R1, 0, R0, R0, R0   # 0x0aaa
        XOR              R0, R2, R3, R0   # 0x0aae
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0ab2
L0ab6:  C_NEG            R0, R1   # 0x0ab6
        MOV_P            R1, 0, R0, R0, R0   # 0x0ab8
        C_RET            224   # 0x0abc
        MOVI             R15, 2   # 0x0abe
        LD_GLOBAL        R15, R15, 24   # 0x0ac2
        SRD              R0, 3   # 0x0ac6
        C_ADD            R15, R0   # 0x0ac8
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0aca
        MOVI             R0, 21   # 0x0ace
        SETP_LT_NP       P0, R0, R0, R6   # 0x0ad2
        BRA_PRED         0, L0b4c   # 0x0ad6
        ANDI             R0, R6, -2   # 0x0ada
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0ade
        BRA_PRED         4, L0b4c   # 0x0ae2
        ADDI             R0, R6, -4   # 0x0ae6
        MOVI             R3, 2   # 0x0aea
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0aee
        BRA_PRED         0, L0ea0   # 0x0af2
        ADDI48           R0, R2, 20352   # 0x0af6
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0afc
        MOVI             R3, 0   # 0x0b00
        SETP_LT_NP       P0, R0, R3, R0   # 0x0b04
        BRA_PRED         4, L0b62   # 0x0b08
        ADDI             R0, R0, -1   # 0x0b0c
        MOVI             R3, 12   # 0x0b10
        MADLO            R3, R0, R3, R2   # 0x0b14
        ADDI48           R4, R3, 19204   # 0x0b18
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0b1e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0b22
        BRA_PRED         0, L0dac   # 0x0b26
        ADDI48           R3, R3, 19208   # 0x0b2a
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b30
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0b34
        BRA_PRED         0, L0e38   # 0x0b38
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0b3c
        BRA_PRED         0, L0e48   # 0x0b40
        C_MOV            R10, R14   # 0x0b44
        C_NEG            R9, R3   # 0x0b46
        BRA              L0e4c   # 0x0b48
L0b4c:  ADDI48           R0, R2, 20352   # 0x0b4c
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b52
        MOVI             R7, 1   # 0x0b56
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b5a
        BRA_PRED         0, L0b72   # 0x0b5e
L0b62:  ADDI48           R0, R2, 27324   # 0x0b62
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b68
        C_ADDI           R2, 1   # 0x0b6c
        BRA              L0e9c   # 0x0b6e
L0b72:  ADDI             R7, R5, -1   # 0x0b72
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b76
        SETP_LT_NPI      P0, R0, R6, 22   # 0x0b7a
        BRA_PRED         0, L0c2a   # 0x0b7e
        MOVI             R0, 12   # 0x0b82
        MADLO            R0, R7, R0, R2   # 0x0b86
        ADDI48           R3, R0, 19192   # 0x0b8a
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b90
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b94
        BRA_PRED         0, L0ce2   # 0x0b98
        ADDI48           R0, R0, 19204   # 0x0b9c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0ba2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0ba6
        BRA_PRED         0, L0ce2   # 0x0baa
        MOVI             R0, 12   # 0x0bae
        MADLO            R8, R7, R0, R2   # 0x0bb2
        ADDI48           R0, R8, 19208   # 0x0bb6
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0bbc
        ADDI48           R10, R8, 19196   # 0x0bc0
        LD_GLOBAL_IDX    R0, R1, R10, 0, 0   # 0x0bc6
        C_MOV            R12, R1   # 0x0bca
        C_MOV            R1, R6   # 0x0bcc
        C_MOV            R9, R2   # 0x0bce
        C_MOV            R2, R0   # 0x0bd0
        C_MOV            R4, R15   # 0x0bd2
        MOVI             R5, 0   # 0x0bd4
        C_MOV            R11, R14   # 0x0bd8
        CALL             R14, 130637   # 0x0bda
        MOVI             R15, 2   # 0x0bde
        LD_GLOBAL        R15, R15, 24   # 0x0be2
        SRD              R3, 3   # 0x0be6
        C_ADD            R15, R3   # 0x0be8
        C_MOV            R2, R9   # 0x0bea
        C_MOV            R14, R11   # 0x0bec
        C_MOV            R9, R1   # 0x0bee
        C_MOV            R1, R12   # 0x0bf0
        C_LD_GLOBAL      R0, R15   # 0x0bf2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bf4
        BRA_PRED         0, L0ce2   # 0x0bf8
        ADDI48           R0, R8, 19188   # 0x0bfc
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0c02
        ADDI48           R3, R2, 27360   # 0x0c06
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0c0c
        C_MOV            R3, R9   # 0x0c10
        CALL             R14, 130334   # 0x0c12
        MOVI             R15, 2   # 0x0c16
        LD_GLOBAL        R15, R15, 24   # 0x0c1a
        SRD              R3, 3   # 0x0c1e
        C_ADD            R15, R3   # 0x0c20
        C_MOV            R14, R11   # 0x0c22
        ST_GLOBAL_IDX    R9, R1, R10, 0, 0   # 0x0c24
        C_RET            224   # 0x0c28
L0c2a:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0c2a
        BRA_PRED         0, L0c98   # 0x0c2e
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0c32
        MOVI             R5, 4094   # 0x0c36
        SETP_LT_NP       P0, R0, R5, R0   # 0x0c3a
        BRA_PRED         0, L0c98   # 0x0c3e
        ADDI48           R5, R2, 27356   # 0x0c42
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0c48
        SHLI             R6, R6, 16   # 0x0c4c
        ADDI48           R8, R2, 27352   # 0x0c50
        LD_GLOBAL_IDX    R9, R1, R8, 0, 0   # 0x0c56
        SHRI             R10, R9, 16   # 0x0c5a
        C_OR             R6, R10   # 0x0c5e
        MOVI             R10, 65535   # 0x0c60
        C_AND            R9, R10   # 0x0c64
        C_ADD            R9, R0   # 0x0c66
        ADDI48           R11, R2, 27360   # 0x0c68
        LD_GLOBAL_IDX    R11, R1, R11, 0, 0   # 0x0c6e
        C_SUB            R11, R0   # 0x0c72
        ADDI             R11, R11, -2   # 0x0c74
        SZ_GLOBAL_ST_8   R11, R6, R9, 0, 0   # 0x0c78
        LD_GLOBAL_IDX    R6, R1, R8, 0, 0   # 0x0c7c
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0c80
        SHLI             R5, R5, 16   # 0x0c84
        SHRI             R8, R6, 16   # 0x0c88
        C_OR             R5, R8   # 0x0c8c
        C_AND            R6, R10   # 0x0c8e
        C_ADD            R0, R6   # 0x0c90
        C_SHRI           R11, 8   # 0x0c92
        SZ_GLOBAL_ST_8   R11, R5, R0, 0, 1   # 0x0c94
L0c98:  ADDI48           R0, R2, 27360   # 0x0c98
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c9e
        MOVI             R6, 4095   # 0x0ca2
        SETP_LT_NP       P0, R0, R6, R5   # 0x0ca6
        BRA_PRED         0, L0d2c   # 0x0caa
        ADDI48           R6, R2, 27356   # 0x0cae
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cb4
        SHLI             R6, R6, 16   # 0x0cb8
        ADDI48           R8, R2, 27352   # 0x0cbc
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0cc2
        SHRI             R9, R8, 16   # 0x0cc6
        C_OR             R6, R9   # 0x0cca
        MOVI             R9, 65535   # 0x0ccc
        C_AND            R8, R9   # 0x0cd0
        C_ADD            R5, R8   # 0x0cd2
        MOVI             R8, 13   # 0x0cd4
        SZ_GLOBAL_ST_8   R8, R6, R5, 0, 0   # 0x0cd8
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cdc
        C_BRA            L0d3c   # 0x0ce0
L0ce2:  ADDI48           R0, R2, 27360   # 0x0ce2
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0ce8
        MOVI             R4, 4095   # 0x0cec
        SETP_LT_NP       P0, R0, R4, R3   # 0x0cf0
        BRA_PRED         0, L0e0e   # 0x0cf4
        ADDI48           R4, R2, 27356   # 0x0cf8
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0cfe
        SHLI             R4, R4, 16   # 0x0d02
        ADDI48           R5, R2, 27352   # 0x0d06
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0d0c
        SHRI             R8, R5, 16   # 0x0d10
        C_OR             R4, R8   # 0x0d14
        MOVI             R8, 65535   # 0x0d16
        C_AND            R5, R8   # 0x0d1a
        C_ADD            R3, R5   # 0x0d1c
        ADDI             R5, R6, 10   # 0x0d1e
        SZ_GLOBAL_ST_8   R5, R4, R3, 0, 0   # 0x0d22
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d26
        C_BRA            L0e1e   # 0x0d2a
L0d2c:  ADDI48           R6, R2, 27324   # 0x0d2c
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d32
        C_ADDI           R8, 1   # 0x0d36
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d38
L0d3c:  C_ADDI           R5, 1   # 0x0d3c
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0d3e
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0d42
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0d46
        BRA_PRED         0, L0e24   # 0x0d4a
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0d4e
        MOVI             R3, 4094   # 0x0d52
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d56
        BRA_PRED         0, L0e24   # 0x0d5a
        ADDI48           R3, R2, 27356   # 0x0d5e
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x0d64
        SHLI             R4, R4, 16   # 0x0d68
        ADDI48           R6, R2, 27352   # 0x0d6c
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d72
        SHRI             R9, R8, 16   # 0x0d76
        C_OR             R4, R9   # 0x0d7a
        MOVI             R9, 65535   # 0x0d7c
        C_AND            R8, R9   # 0x0d80
        C_ADD            R8, R0   # 0x0d82
        C_SUB            R5, R0   # 0x0d84
        ADDI             R5, R5, -2   # 0x0d86
        SZ_GLOBAL_ST_8   R5, R4, R8, 0, 0   # 0x0d8a
        LD_GLOBAL_IDX    R4, R1, R6, 0, 0   # 0x0d8e
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0d92
        SHLI             R3, R3, 16   # 0x0d96
        SHRI             R6, R4, 16   # 0x0d9a
        C_OR             R3, R6   # 0x0d9e
        C_AND            R4, R9   # 0x0da0
        C_ADD            R0, R4   # 0x0da2
        C_SHRI           R5, 8   # 0x0da4
        SZ_GLOBAL_ST_8   R5, R3, R0, 0, 1   # 0x0da6
        C_BRA            L0e24   # 0x0daa
L0dac:  ADDI48           R0, R2, 27360   # 0x0dac
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0db2
        MOVI             R4, 4095   # 0x0db6
        SETP_LT_NP       P0, R0, R4, R3   # 0x0dba
        BRA_PRED         0, L0e88   # 0x0dbe
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0dc2
        MOVI             R4, 15   # 0x0dc6
        MOVI             R5, 16   # 0x0dca
        MOV_P            R5, 0, R4, R0, R0   # 0x0dce
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0dd2
        MOVI             R4, 14   # 0x0dd6
        MOV_P            R5, 0, R4, R0, R0   # 0x0dda
        ADDI48           R4, R2, 27356   # 0x0dde
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0de4
        SHLI             R4, R4, 16   # 0x0de8
        ADDI48           R2, R2, 27352   # 0x0dec
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0df2
        SHRI             R6, R2, 16   # 0x0df6
        C_OR             R4, R6   # 0x0dfa
        MOVI             R6, 65535   # 0x0dfc
        C_AND            R2, R6   # 0x0e00
        C_ADD            R2, R3   # 0x0e02
        SZ_GLOBAL_ST_8   R5, R4, R2, 0, 0   # 0x0e04
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e08
        C_BRA            L0e98   # 0x0e0c
L0e0e:  ADDI48           R4, R2, 27324   # 0x0e0e
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e14
        C_ADDI           R5, 1   # 0x0e18
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e1a
L0e1e:  C_ADDI           R3, 1   # 0x0e1e
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e20
L0e24:  MOVI             R0, 12   # 0x0e24
        MADLO            R0, R7, R0, R2   # 0x0e28
        ADDI48           R0, R0, 19192   # 0x0e2c
        MOVI             R2, 0   # 0x0e32
        C_BRA            L0e9c   # 0x0e36
L0e38:  C_MOV            R10, R14   # 0x0e38
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e3a
        MOVI             R9, 0   # 0x0e3e
        ADDI_P           R9, 0, R9, 1   # 0x0e42
        C_BRA            L0e4c   # 0x0e46
L0e48:  C_MOV            R10, R14   # 0x0e48
        C_NOT            R9, R3   # 0x0e4a
L0e4c:  MOVI             R3, 12   # 0x0e4c
        MADLO            R11, R0, R3, R2   # 0x0e50
        ADDI48           R0, R11, 19200   # 0x0e54
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e5a
        ADDI48           R3, R2, 27360   # 0x0e5e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e64
        C_MOV            R3, R9   # 0x0e68
        CALL             R14, 130034   # 0x0e6a
        MOVI             R15, 2   # 0x0e6e
        LD_GLOBAL        R15, R15, 24   # 0x0e72
        SRD              R3, 3   # 0x0e76
        C_ADD            R15, R3   # 0x0e78
        ADDI48           R0, R11, 19208   # 0x0e7a
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0e80
        C_MOV            R14, R10   # 0x0e84
        C_RET            224   # 0x0e86
L0e88:  ADDI48           R2, R2, 27324   # 0x0e88
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e8e
        C_ADDI           R4, 1   # 0x0e92
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e94
L0e98:  ADDI             R2, R3, 1   # 0x0e98
L0e9c:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0e9c
L0ea0:  C_RET            224   # 0x0ea0
        ST_LOCAL         R14, 84   # 0x0ea2
        C_MOV            R10, R2   # 0x0ea6
        C_MOV            R9, R1   # 0x0ea8
        ADDI48           R6, R10, 20352   # 0x0eaa
        MOVI             R0, 0   # 0x0eb0
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0eb4
        ADDI48           R0, R10, 17664   # 0x0eb8
        MOVI             R1, 1   # 0x0ebe
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0ec2
        ADDI48           R0, R10, 17648   # 0x0ec6
        ST_LOCAL         R0, 64   # 0x0ecc
        MOVI             R1, 96   # 0x0ed0
        ADDI48           R11, R10, 27328   # 0x0ed4
        PMOV_IMM         P0, 0   # 0x0eda
        ST_PRED_LOCAL    1, 56   # 0x0ee0
        PMOV_IMM         P0, 4294967295   # 0x0ee4
        ST_PRED_LOCAL    1, 60   # 0x0eea
        MOVI             R15, 1   # 0x0eee
        ST_LOCAL         R9, 36   # 0x0ef2
        ST_LOCAL         R10, 40   # 0x0ef6
        ST_LOCAL         R11, 48   # 0x0efa
        ST_LOCAL         R6, 52   # 0x0efe
L0f02:  SETP_LT_NP       P0, R0, R1, R15   # 0x0f02
        SEL              R0, 0, R15, R1, R0   # 0x0f06
        ST_LOCAL         R0, 44   # 0x0f0a
L0f0e:  LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f0e
        MOVI             R1, 16   # 0x0f12
        SETP_LT_NP       P0, R0, R1, R0   # 0x0f16
        ADDI48           R14, R10, 27336   # 0x0f1a
        ADDI48           R6, R10, 27340   # 0x0f20
        ADDI48           R7, R10, 27332   # 0x0f26
        ST_LOCAL         R15, 32   # 0x0f2c
        BRA_PRED         4, L0f4c   # 0x0f30
        ADDI             R1, R0, -17   # 0x0f34
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0f38
        BRA_PRED         0, L0f58   # 0x0f3c
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0f40
        BRA_PRED         4, L0f58   # 0x0f44
        BRA              L1b38   # 0x0f48
L0f4c:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0f4c
        LD_LOCAL         R5, 52   # 0x0f50
        BRA_PRED         4, L0fca   # 0x0f54
L0f58:  LD_LOCAL         R1, 44   # 0x0f58
        SETP_EQ_NP       P0, R0, R1, R15   # 0x0f5c
        BRA_PRED         0, L1b38   # 0x0f60
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0f64
        BRA_PRED         4, L0f72   # 0x0f68
        MOVI             R1, 5   # 0x0f6c
        C_BRA            L0f8e   # 0x0f70
L0f72:  MOVI             R1, 4   # 0x0f72
        SETP_EQ_NPI      P0, R0, R0, 34   # 0x0f76
        BRA_PRED         0, L0f8e   # 0x0f7a
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0f7e
        MOVI             R0, 2   # 0x0f82
        MOVI             R1, 6   # 0x0f86
        SEL              R1, 0, R1, R0, R0   # 0x0f8a
L0f8e:  SHLI             R0, R15, 4   # 0x0f8e
        C_ADD            R0, R10   # 0x0f92
        ADDI48           R0, R0, 17664   # 0x0f94
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0f9a
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x0f9e
        ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0fa2
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0fa6
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x0faa
        C_MOV            R1, R9   # 0x0fae
        C_MOV            R2, R10   # 0x0fb0
        CALL             R14, 129277   # 0x0fb2
        LD_LOCAL         R15, 32   # 0x0fb6
        LD_LOCAL         R11, 48   # 0x0fba
        LD_LOCAL         R10, 40   # 0x0fbe
        LD_LOCAL         R9, 36   # 0x0fc2
        C_ADDI           R15, 1   # 0x0fc6
        C_BRA            L0f0e   # 0x0fc8
L0fca:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0fca
        ADDI48           R1, R10, 27360   # 0x0fce
        ST_LOCAL         R1, 88   # 0x0fd4
        ADDI48           R8, R10, 27356   # 0x0fd8
        ADDI48           R12, R10, 27352   # 0x0fde
        ST_LOCAL         R14, 72   # 0x0fe4
        ST_LOCAL         R8, 96   # 0x0fe8
        ST_LOCAL         R12, 92   # 0x0fec
        BRA_PRED         0, L1030   # 0x0ff0
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x0ff4
        BRA_PRED         4, L1b38   # 0x0ff8
        LD_GLOBAL_IDX    R1, R9, R7, 0, 0   # 0x0ffc
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1000
        SETP_NE_NPI      P0, R0, R2, 10   # 0x1004
        BRA_PRED         0, L1052   # 0x1008
        MOVI             R0, 24   # 0x100c
        MADLO            R0, R1, R0, R10   # 0x1010
        LD_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x1014
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1018
        BRA_PRED         0, L1162   # 0x101c
        SETP_NE_NPI      P0, R0, R2, 3   # 0x1020
        BRA_PRED         0, L11c0   # 0x1024
        LD_GLOBAL_IDX    R0, R9, R0, 0, 16   # 0x1028
        BRA              L11d6   # 0x102c
L1030:  LD_GLOBAL_IDX    R3, R9, R7, 0, 0   # 0x1030
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1034
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1038
        BRA_PRED         0, L1078   # 0x103c
        C_MOV            R13, R7   # 0x1040
        C_MOV            R12, R6   # 0x1042
        ADDI48           R0, R10, 27324   # 0x1044
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x104a
        C_ADDI           R1, 1   # 0x104e
        C_BRA            L10b2   # 0x1050
L1052:  LD_LOCAL         R0, 88   # 0x1052
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1056
        LD_GLOBAL_IDX    R3, R9, R5, 0, 0   # 0x105a
        SETP_LT_NPI      P0, R0, R3, 96   # 0x105e
        BRA_PRED         0, L10ce   # 0x1062
        ADDI48           R3, R10, 27324   # 0x1066
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x106c
        C_ADDI           R4, 1   # 0x1070
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1072
        C_BRA            L1100   # 0x1076
L1078:  C_MOV            R13, R7   # 0x1078
        C_MOV            R12, R6   # 0x107a
        ADDI             R1, R0, 1   # 0x107c
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1080
        MOVI             R1, 12   # 0x1084
        MADLO            R0, R0, R1, R10   # 0x1088
        LD_LOCAL         R1, 88   # 0x108c
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1090
        ADDI48           R2, R0, 19208   # 0x1094
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x109a
        ADDI48           R2, R0, 19204   # 0x109e
        MOVI             R4, 1   # 0x10a4
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x10a8
        ADDI48           R0, R0, 19200   # 0x10ac
L10b2:  ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x10b2
        C_MOV            R1, R9   # 0x10b6
        C_MOV            R2, R10   # 0x10b8
        CALL             R14, 129738   # 0x10ba
        LD_LOCAL         R0, 72   # 0x10be
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x10c2
        C_MOV            R6, R12   # 0x10c6
        C_MOV            R7, R13   # 0x10c8
        BRA              L133c   # 0x10ca
L10ce:  ADDI             R4, R3, 1   # 0x10ce
        ST_GLOBAL_IDX    R4, R9, R5, 0, 0   # 0x10d2
        MOVI             R4, 12   # 0x10d6
        MADLO            R3, R3, R4, R10   # 0x10da
        ADDI48           R4, R3, 19208   # 0x10de
        MOVI             R5, 0   # 0x10e4
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10e8
        ADDI48           R4, R3, 19204   # 0x10ec
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10f2
        ADDI48           R3, R3, 19200   # 0x10f6
        ST_GLOBAL_IDX    R0, R9, R3, 0, 0   # 0x10fc
L1100:  MOVI             R3, 24   # 0x1100
        MADLO            R1, R1, R3, R10   # 0x1104
        LD_GLOBAL_IDX    R3, R9, R1, 0, 12   # 0x1108
        SETP_NE_NPI      P0, R0, R3, 4   # 0x110c
        BRA_PRED         0, L114e   # 0x1110
        MOVI             R2, 4095   # 0x1114
        SETP_LT_NP       P0, R0, R2, R0   # 0x1118
        BRA_PRED         0, L12d0   # 0x111c
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1120
        SHLI             R2, R2, 16   # 0x1124
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1128
        SHRI             R4, R3, 16   # 0x112c
        C_OR             R2, R4   # 0x1130
        MOVI             R4, 65535   # 0x1132
        C_AND            R3, R4   # 0x1136
        C_ADD            R0, R3   # 0x1138
        MOVI             R3, 3   # 0x113a
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 0   # 0x113e
        LD_LOCAL         R5, 88   # 0x1142
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1146
        BRA              L12e4   # 0x114a
L114e:  ADDI48           R0, R10, 27324   # 0x114e
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1154
        C_ADDI           R1, 1   # 0x1158
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x115a
        BRA              L133c   # 0x115e
L1162:  ADDI48           R2, R10, 27280   # 0x1162
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1168
        MOVI             R3, 63   # 0x116c
        SETP_LT_NP       P0, R0, R3, R4   # 0x1170
        BRA_PRED         0, L11c0   # 0x1174
        ADDI             R3, R4, 1   # 0x1178
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x117c
        MOVI             R2, 3   # 0x1180
        ST_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x1184
        ST_GLOBAL_IDX    R4, R9, R0, 0, 16   # 0x1188
        ST_LOCAL         R4, 44   # 0x118c
        SHLI             R0, R4, 2   # 0x1190
        C_ADD            R0, R10   # 0x1194
        ADDI48           R2, R0, 20356   # 0x1196
        ST_GLOBAL_IDX    R1, R9, R2, 0, 0   # 0x119c
        ADDI48           R1, R0, 20612   # 0x11a0
        MOVI48           R2, 4294967295   # 0x11a6
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x11ac
        ADDI48           R0, R0, 20868   # 0x11b0
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x11b6
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x11ba
        C_BRA            L11de   # 0x11be
L11c0:  ADDI48           R0, R10, 27324   # 0x11c0
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11c6
        C_ADDI           R1, 1   # 0x11ca
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11cc
        MOVI48           R0, 4294967295   # 0x11d0
L11d6:  ST_LOCAL         R0, 44   # 0x11d6
        MOVI             R0, 10   # 0x11da
L11de:  ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x11de
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x11e2
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x11e6
        C_MOV            R1, R9   # 0x11ea
        C_MOV            R2, R10   # 0x11ec
        ST_LOCAL         R6, 76   # 0x11ee
        ST_LOCAL         R7, 80   # 0x11f2
        CALL             R14, 128987   # 0x11f6
        LD_LOCAL         R0, 72   # 0x11fa
        LD_LOCAL         R1, 36   # 0x11fe
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1202
        LD_LOCAL         R2, 48   # 0x1206
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x120a
        LD_LOCAL         R0, 76   # 0x120e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1212
        LD_LOCAL         R2, 80   # 0x1216
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x121a
        LD_LOCAL         R2, 40   # 0x121e
        CALL             R14, 128965   # 0x1222
        LD_LOCAL         R15, 32   # 0x1226
        SETP_LT_NPI      P0, R0, R15, 96   # 0x122a
        BRA_PRED         0, L1262   # 0x122e
        LD_LOCAL         R10, 40   # 0x1232
        ADDI48           R0, R10, 27324   # 0x1236
        LD_LOCAL         R9, 36   # 0x123c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1240
        C_ADDI           R1, 1   # 0x1244
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1246
        MOVI             R0, 1   # 0x124a
        LD_LOCAL         R6, 52   # 0x124e
        LD_LOCAL         R11, 48   # 0x1252
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1256
        BRA_PRED         4, L12c0   # 0x125a
        BRA              L1364   # 0x125e
L1262:  SHLI             R0, R15, 4   # 0x1262
        LD_LOCAL         R10, 40   # 0x1266
        C_ADD            R0, R10   # 0x126a
        ADDI48           R1, R0, 17672   # 0x126c
        LD_LOCAL         R2, 44   # 0x1272
        LD_LOCAL         R9, 36   # 0x1276
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x127a
        ADDI48           R1, R0, 17664   # 0x127e
        MOVI             R2, 3   # 0x1284
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1288
        ADDI48           R0, R0, 17676   # 0x128c
        LD_LOCAL         R11, 48   # 0x1292
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x1296
        SETP_EQ_NPI      P0, R0, R1, 11   # 0x129a
        MOVI             R1, 0   # 0x129e
        ADDI_P           R1, 0, R1, -1   # 0x12a2
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x12a6
        MOVI             R0, 0   # 0x12aa
        SEL              R0, 0, R0, R2, R0   # 0x12ae
        C_ADDI           R15, 1   # 0x12b2
        LD_LOCAL         R6, 52   # 0x12b4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x12b8
        BRA_PRED         0, L1364   # 0x12bc
L12c0:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x12c0
        MOVI             R1, 96   # 0x12c4
        BRA_PRED         0, L1b34   # 0x12c8
        BRA              L1b48   # 0x12cc
L12d0:  ADDI48           R2, R10, 27324   # 0x12d0
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12d6
        C_ADDI           R3, 1   # 0x12da
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12dc
        LD_LOCAL         R5, 88   # 0x12e0
L12e4:  ADDI             R2, R0, 1   # 0x12e4
        ST_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x12e8
        MOVI             R3, 4094   # 0x12ec
        SETP_LT_NP       P0, R0, R3, R0   # 0x12f0
        BRA_PRED         0, L1320   # 0x12f4
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x12f8
        SHLI             R0, R0, 16   # 0x12fc
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1300
        SHRI             R4, R3, 16   # 0x1304
        C_OR             R0, R4   # 0x1308
        MOVI             R4, 65535   # 0x130a
        C_AND            R3, R4   # 0x130e
        C_ADD            R2, R3   # 0x1310
        LD_GLOBAL_IDX    R1, R9, R1, 0, 16   # 0x1312
        SZ_GLOBAL_ST_8   R1, R0, R2, 0, 0   # 0x1316
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x131a
        C_BRA            L1330   # 0x131e
L1320:  ADDI48           R0, R10, 27324   # 0x1320
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1326
        C_ADDI           R1, 1   # 0x132a
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x132c
L1330:  ADDI             R0, R2, 1   # 0x1330
        ST_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1334
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1338
L133c:  ST_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x133c
        ST_LOCAL         R6, 76   # 0x1340
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1344
        ST_LOCAL         R7, 80   # 0x1348
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x134c
        C_MOV            R1, R9   # 0x1350
        C_MOV            R2, R10   # 0x1352
        CALL             R14, 128812   # 0x1354
        LD_LOCAL         R10, 40   # 0x1358
        LD_LOCAL         R9, 36   # 0x135c
        LD_LOCAL         R15, 32   # 0x1360
L1364:  SHLI             R0, R15, 4   # 0x1364
        ADD              R1, R10, R0, R0   # 0x1368
        ADDI48           R1, R1, 17648   # 0x136c
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1372
        ADDI             R1, R1, -4   # 0x1376
        MOVI             R2, 2   # 0x137a
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x137e
        BRA_PRED         0, L13ce   # 0x1382
        LD_LOCAL         R1, 64   # 0x1386
        ADD              R13, R1, R0, R0   # 0x138a
L138e:  ST_LOCAL         R15, 32   # 0x138e
        C_MOV            R1, R9   # 0x1392
        C_MOV            R2, R10   # 0x1394
        C_MOV            R3, R9   # 0x1396
        C_MOV            R4, R13   # 0x1398
        CALL             R14, 129936   # 0x139a
        LD_LOCAL         R15, 32   # 0x139e
        LD_LOCAL         R10, 40   # 0x13a2
        LD_LOCAL         R9, 36   # 0x13a6
        ADDI             R15, R15, -1   # 0x13aa
        SHLI             R0, R15, 4   # 0x13ae
        C_ADD            R0, R10   # 0x13b2
        ADDI48           R0, R0, 17648   # 0x13b4
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x13ba
        ADDI             R13, R13, -16   # 0x13be
        ADDI             R0, R0, -4   # 0x13c2
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x13c6
        BRA_PRED         0, L138e   # 0x13ca
L13ce:  LD_LOCAL         R0, 48   # 0x13ce
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x13d2
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x13d6
        BRA_PRED         0, L13ec   # 0x13da
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x13de
        BRA_PRED         4, L13f2   # 0x13e2
        MOVI             R5, 2   # 0x13e6
        C_BRA            L144c   # 0x13ea
L13ec:  MOVI             R5, 1   # 0x13ec
        C_BRA            L144c   # 0x13f0
L13f2:  ADDI             R0, R2, -22   # 0x13f2
        MOVI             R1, 15   # 0x13f6
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x13fa
        MOVI             R5, 0   # 0x13fe
        BRA_PRED         0, L144c   # 0x1402
        MOVI             R0, 24   # 0x1406
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x140a
        BRA_PRED         0, L1418   # 0x140e
        ADDI             R5, R2, -19   # 0x1412
        C_BRA            L144c   # 0x1416
L1418:  MOVI             R5, 6   # 0x1418
        SETP_LT_U_NPI    P0, R0, R2, 27   # 0x141c
        BRA_PRED         0, L144c   # 0x1420
        SETP_LT_U_NPI    P0, R0, R2, 35   # 0x1424
        MOVI             R0, 10   # 0x1428
        MOVI             R1, 9   # 0x142c
        SEL              R5, 0, R1, R0, R0   # 0x1430
        SETP_LT_U_NPI    P0, R0, R2, 33   # 0x1434
        MOVI             R0, 8   # 0x1438
        MOV_P            R5, 0, R0, R0, R0   # 0x143c
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x1440
        MOVI             R0, 7   # 0x1444
        MOV_P            R5, 0, R0, R0, R0   # 0x1448
L144c:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x144c
        BRA_PRED         0, L1542   # 0x1450
        ST_LOCAL         R2, 68   # 0x1454
        SHLI             R0, R15, 4   # 0x1458
        LD_LOCAL         R1, 64   # 0x145c
        ADD              R13, R1, R0, R0   # 0x1460
        ST_LOCAL         R5, 44   # 0x1464
L1468:  SHLI             R0, R15, 4   # 0x1468
        ADD              R1, R10, R0, R0   # 0x146c
        ADDI48           R0, R1, 17648   # 0x1470
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1476
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x147a
        BRA_PRED         0, L1490   # 0x147e
        SETP_EQ_NPI      P0, R0, R0, 21   # 0x1482
        BRA_PRED         4, L1496   # 0x1486
        MOVI             R2, 2   # 0x148a
        C_BRA            L14f0   # 0x148e
L1490:  MOVI             R2, 1   # 0x1490
        C_BRA            L14f0   # 0x1494
L1496:  ADDI             R2, R0, -22   # 0x1496
        MOVI             R3, 15   # 0x149a
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x149e
        MOVI             R2, 0   # 0x14a2
        BRA_PRED         0, L14f0   # 0x14a6
        MOVI             R2, 24   # 0x14aa
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x14ae
        BRA_PRED         0, L14bc   # 0x14b2
        ADDI             R2, R0, -19   # 0x14b6
        C_BRA            L14f0   # 0x14ba
L14bc:  MOVI             R2, 6   # 0x14bc
        SETP_LT_U_NPI    P0, R0, R0, 27   # 0x14c0
        BRA_PRED         0, L14f0   # 0x14c4
        SETP_LT_U_NPI    P0, R0, R0, 35   # 0x14c8
        MOVI             R2, 10   # 0x14cc
        MOVI             R3, 9   # 0x14d0
        SEL              R2, 0, R3, R2, R0   # 0x14d4
        SETP_LT_U_NPI    P0, R0, R0, 33   # 0x14d8
        MOVI             R3, 8   # 0x14dc
        MOV_P            R2, 0, R3, R0, R0   # 0x14e0
        SETP_LT_U_NPI    P0, R0, R0, 31   # 0x14e4
        MOVI             R0, 7   # 0x14e8
        MOV_P            R2, 0, R0, R0, R0   # 0x14ec
L14f0:  SETP_LT_U_NP     P0, R0, R2, R5   # 0x14f0
        ST_LOCAL         R15, 32   # 0x14f4
        BRA_PRED         0, L1522   # 0x14f8
        C_MOV            R1, R9   # 0x14fc
        C_MOV            R2, R10   # 0x14fe
        C_MOV            R3, R9   # 0x1500
        C_MOV            R4, R13   # 0x1502
        CALL             R14, 129755   # 0x1504
        LD_LOCAL         R5, 44   # 0x1508
        LD_LOCAL         R15, 32   # 0x150c
        LD_LOCAL         R10, 40   # 0x1510
        LD_LOCAL         R9, 36   # 0x1514
        ADDI             R13, R13, -16   # 0x1518
        ADDI             R15, R15, -1   # 0x151c
        C_BRA            L1468   # 0x1520
L1522:  SETP_LT_NPI      P0, R0, R15, 96   # 0x1522
        BRA_PRED         0, L15d6   # 0x1526
        ADDI48           R0, R10, 27324   # 0x152a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1530
        C_ADDI           R1, 1   # 0x1534
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1536
        MOVI             R0, 1   # 0x153a
        BRA              L1808   # 0x153e
L1542:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x1542
        BRA_PRED         0, L1552   # 0x1546
        SETP_NE_NPI      P0, R0, R2, 11   # 0x154a
        BRA_PRED         0, L1a62   # 0x154e
L1552:  ST_LOCAL         R2, 68   # 0x1552
        SHLI             R0, R15, 4   # 0x1556
        LD_LOCAL         R1, 64   # 0x155a
        ADD              R13, R1, R0, R0   # 0x155e
L1562:  SHLI             R0, R15, 4   # 0x1562
        ADD              R1, R10, R0, R0   # 0x1566
        ADDI48           R0, R1, 17648   # 0x156a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1570
        MOVI             R2, 1   # 0x1574
        ANDI             R3, R0, -2   # 0x1578
        SETP_EQ_NPI      P0, R0, R3, 20   # 0x157c
        BRA_PRED         0, L15a8   # 0x1580
        ADDI             R2, R0, -22   # 0x1584
        MOVI             R3, 15   # 0x1588
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x158c
        MOVI             R2, 0   # 0x1590
        BRA_PRED         0, L15a8   # 0x1594
        ADDI             R2, R0, -19   # 0x1598
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x159c
        MOVI             R3, 1   # 0x15a0
        SEL              R2, 0, R2, R3, R0   # 0x15a4
L15a8:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x15a8
        ST_LOCAL         R15, 32   # 0x15ac
        BRA_PRED         0, L1656   # 0x15b0
        C_MOV            R1, R9   # 0x15b4
        C_MOV            R2, R10   # 0x15b6
        C_MOV            R3, R9   # 0x15b8
        C_MOV            R4, R13   # 0x15ba
        CALL             R14, 129663   # 0x15bc
        LD_LOCAL         R15, 32   # 0x15c0
        LD_LOCAL         R10, 40   # 0x15c4
        LD_LOCAL         R9, 36   # 0x15c8
        ADDI             R13, R13, -16   # 0x15cc
        ADDI             R15, R15, -1   # 0x15d0
        C_BRA            L1562   # 0x15d4
L15d6:  ADDI48           R0, R1, 17668   # 0x15d6
        MOVI             R2, 0   # 0x15dc
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x15e0
        ADDI48           R1, R1, 17664   # 0x15e4
        LD_LOCAL         R2, 68   # 0x15ea
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x15ee
        ANDI             R1, R2, -2   # 0x15f2
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15f6
        LD_LOCAL         R7, 48   # 0x15fa
        LD_LOCAL         R14, 72   # 0x15fe
        BRA_PRED         0, L17d6   # 0x1602
        LD_LOCAL         R15, 88   # 0x1606
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x160a
        MOVI             R1, 4095   # 0x160e
        SETP_LT_NP       P0, R0, R1, R3   # 0x1612
        LD_LOCAL         R8, 96   # 0x1616
        LD_LOCAL         R11, 92   # 0x161a
        BRA_PRED         0, L16d2   # 0x161e
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x1622
        MOVI             R1, 8   # 0x1626
        MOVI             R2, 9   # 0x162a
        SEL              R1, 0, R1, R2, R0   # 0x162e
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1632
        SHLI             R2, R2, 16   # 0x1636
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x163a
        SHRI             R5, R4, 16   # 0x163e
        C_OR             R2, R5   # 0x1642
        MOVI             R5, 65535   # 0x1644
        C_AND            R4, R5   # 0x1648
        C_ADD            R3, R4   # 0x164a
        SZ_GLOBAL_ST_8   R1, R2, R3, 0, 0   # 0x164c
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1650
        C_BRA            L16e2   # 0x1654
L1656:  LD_LOCAL         R2, 68   # 0x1656
        SETP_NE_NPI      P0, R0, R2, 11   # 0x165a
        BRA_PRED         0, L16a6   # 0x165e
        SETP_NE_NPI      P0, R0, R0, 2   # 0x1662
        BRA_PRED         0, L16a6   # 0x1666
        LD_LOCAL         R0, 72   # 0x166a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x166e
        LD_LOCAL         R1, 48   # 0x1672
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1676
        LD_LOCAL         R0, 76   # 0x167a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x167e
        LD_LOCAL         R1, 80   # 0x1682
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1686
        C_MOV            R1, R9   # 0x168a
        C_MOV            R2, R10   # 0x168c
        CALL             R14, 128399   # 0x168e
        LD_LOCAL         R15, 32   # 0x1692
        LD_LOCAL         R10, 40   # 0x1696
        LD_LOCAL         R9, 36   # 0x169a
        MOVI             R0, 7   # 0x169e
        BRA              L1a52   # 0x16a2
L16a6:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x16a6
        LD_LOCAL         R7, 48   # 0x16aa
        LD_LOCAL         R14, 72   # 0x16ae
        BRA_PRED         0, L1810   # 0x16b2
        SETP_NE_NPI      P0, R0, R0, 1   # 0x16b6
        LD_LOCAL         R6, 52   # 0x16ba
        BRA_PRED         0, L19b2   # 0x16be
        MOVI             R0, 0   # 0x16c2
        LD_PRED_LOCAL    1, 60   # 0x16c6
        BRA_PRED         4, L1b1c   # 0x16ca
        BRA              L1a62   # 0x16ce
L16d2:  ADDI48           R1, R10, 27324   # 0x16d2
        LD_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16d8
        C_ADDI           R2, 1   # 0x16dc
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16de
L16e2:  ADDI             R1, R3, 1   # 0x16e2
        ST_GLOBAL_IDX    R1, R9, R15, 0, 0   # 0x16e6
        MOVI48           R2, 4294967293   # 0x16ea
        C_SUB            R2, R3   # 0x16f0
        MOVI             R4, 4094   # 0x16f2
        SETP_LT_NP       P0, R0, R4, R3   # 0x16f6
        BRA_PRED         0, L1722   # 0x16fa
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x16fe
        SHLI             R3, R3, 16   # 0x1702
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1706
        SHRI             R5, R4, 16   # 0x170a
        C_OR             R3, R5   # 0x170e
        MOVI             R5, 65535   # 0x1710
        C_AND            R4, R5   # 0x1714
        C_ADD            R4, R1   # 0x1716
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x1718
        LD_GLOBAL_IDX    R4, R9, R15, 0, 0   # 0x171c
        C_BRA            L1734   # 0x1720
L1722:  ADDI48           R3, R10, 27324   # 0x1722
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1728
        C_ADDI           R4, 1   # 0x172c
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x172e
        C_MOV            R4, R1   # 0x1732
L1734:  ADDI             R3, R4, 1   # 0x1734
        ST_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1738
        MOVI             R5, 4094   # 0x173c
        SETP_LT_NP       P0, R0, R5, R4   # 0x1740
        BRA_PRED         0, L176e   # 0x1744
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x1748
        SHLI             R4, R4, 16   # 0x174c
        LD_GLOBAL_IDX    R5, R9, R11, 0, 0   # 0x1750
        SHRI             R6, R5, 16   # 0x1754
        C_OR             R4, R6   # 0x1758
        MOVI             R6, 65535   # 0x175a
        C_AND            R5, R6   # 0x175e
        C_ADD            R3, R5   # 0x1760
        C_SHRI           R2, 8   # 0x1762
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x1764
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1768
        C_BRA            L177e   # 0x176c
L176e:  ADDI48           R2, R10, 27324   # 0x176e
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1774
        C_ADDI           R4, 1   # 0x1778
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x177a
L177e:  ADDI             R2, R3, 1   # 0x177e
        ST_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x1782
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1786
        MOVI             R0, 4094   # 0x178a
        SETP_LT_NP       P0, R0, R0, R3   # 0x178e
        BRA_PRED         4, L17a8   # 0x1792
        ADDI48           R0, R10, 27324   # 0x1796
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x179c
        C_ADDI           R1, 1   # 0x17a0
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x17a2
        C_BRA            L17ce   # 0x17a6
L17a8:  LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x17a8
        SHLI             R0, R0, 16   # 0x17ac
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x17b0
        SHRI             R3, R1, 16   # 0x17b4
        C_OR             R0, R3   # 0x17b8
        MOVI             R3, 65535   # 0x17ba
        C_AND            R1, R3   # 0x17be
        C_ADD            R1, R2   # 0x17c0
        MOVI             R2, 5   # 0x17c2
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x17c6
        LD_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17ca
L17ce:  ADDI             R0, R2, 1   # 0x17ce
        ST_GLOBAL_IDX    R0, R9, R15, 0, 0   # 0x17d2
L17d6:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x17d6
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x17da
        LD_LOCAL         R0, 76   # 0x17de
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x17e2
        LD_LOCAL         R1, 80   # 0x17e6
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x17ea
        C_MOV            R1, R9   # 0x17ee
        C_MOV            R2, R10   # 0x17f0
        CALL             R14, 128221   # 0x17f2
        LD_LOCAL         R10, 40   # 0x17f6
        LD_LOCAL         R9, 36   # 0x17fa
        MOVI             R0, 6   # 0x17fe
        LD_LOCAL         R15, 32   # 0x1802
        C_ADDI           R15, 1   # 0x1806
L1808:  LD_LOCAL         R6, 52   # 0x1808
        BRA              L1b1c   # 0x180c
L1810:  ADDI48           R0, R1, 17660   # 0x1810
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1816
        C_ADDI           R2, 1   # 0x181a
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x181c
        LD_LOCAL         R3, 68   # 0x1820
        SETP_NE_NPI      P0, R0, R3, 14   # 0x1824
        BRA_PRED         0, L1860   # 0x1828
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x182c
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1830
        LD_LOCAL         R0, 76   # 0x1834
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1838
        LD_LOCAL         R1, 80   # 0x183c
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1840
        C_MOV            R1, R9   # 0x1844
        C_MOV            R2, R10   # 0x1846
        CALL             R14, 128178   # 0x1848
        LD_LOCAL         R15, 32   # 0x184c
        LD_LOCAL         R10, 40   # 0x1850
        LD_LOCAL         R9, 36   # 0x1854
        MOVI             R0, 6   # 0x1858
        BRA              L1a56   # 0x185c
L1860:  ADDI48           R1, R1, 17656   # 0x1860
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1866
        SETP_LT_NPI      P0, R0, R3, 0   # 0x186a
        LD_LOCAL         R6, 52   # 0x186e
        LD_LOCAL         R11, 92   # 0x1872
        BRA_PRED         0, L19a6   # 0x1876
        LD_LOCAL         R8, 88   # 0x187a
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x187e
        MOVI             R3, 4095   # 0x1882
        SETP_LT_NP       P0, R0, R3, R2   # 0x1886
        BRA_PRED         0, L18ba   # 0x188a
        LD_LOCAL         R3, 96   # 0x188e
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1892
        SHLI             R3, R3, 16   # 0x1896
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x189a
        SHRI             R5, R4, 16   # 0x189e
        C_OR             R3, R5   # 0x18a2
        MOVI             R5, 65535   # 0x18a4
        C_AND            R4, R5   # 0x18a8
        C_ADD            R2, R4   # 0x18aa
        MOVI             R4, 10   # 0x18ac
        SZ_GLOBAL_ST_8   R4, R3, R2, 0, 0   # 0x18b0
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18b4
        C_BRA            L18ca   # 0x18b8
L18ba:  ADDI48           R3, R10, 27324   # 0x18ba
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18c0
        C_ADDI           R4, 1   # 0x18c4
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18c6
L18ca:  C_ADDI           R2, 1   # 0x18ca
        ST_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18cc
        ADDI48           R4, R10, 23172   # 0x18d0
        LD_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x18d6
        MOVI             R5, 511   # 0x18da
        SETP_LT_NP       P0, R0, R5, R3   # 0x18de
        BRA_PRED         0, L1900   # 0x18e2
        ADDI             R5, R3, 1   # 0x18e6
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x18ea
        C_SHLI           R3, 2   # 0x18ee
        C_ADD            R3, R10   # 0x18f0
        ADDI48           R3, R3, 21124   # 0x18f2
        ST_GLOBAL_IDX    R2, R9, R3, 0, 0   # 0x18f8
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18fc
L1900:  LD_LOCAL         R8, 96   # 0x1900
        MOVI             R3, 4095   # 0x1904
        SETP_LT_NP       P0, R0, R3, R2   # 0x1908
        BRA_PRED         0, L193c   # 0x190c
        LD_GLOBAL_IDX    R3, R9, R11, 0, 0   # 0x1910
        MOVI             R4, 65535   # 0x1914
        C_AND            R4, R3   # 0x1918
        SHRI             R3, R3, 16   # 0x191a
        LD_GLOBAL_IDX    R5, R9, R8, 0, 0   # 0x191e
        SHLI             R5, R5, 16   # 0x1922
        C_OR             R3, R5   # 0x1926
        C_ADD            R2, R4   # 0x1928
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x192a
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x192e
        LD_LOCAL         R5, 88   # 0x1932
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1936
        C_BRA            L1950   # 0x193a
L193c:  ADDI48           R1, R10, 27324   # 0x193c
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1942
        C_ADDI           R3, 1   # 0x1946
        ST_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1948
        LD_LOCAL         R5, 88   # 0x194c
L1950:  ADDI             R1, R2, 1   # 0x1950
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1954
        MOVI             R3, 4094   # 0x1958
        SETP_LT_NP       P0, R0, R3, R2   # 0x195c
        BRA_PRED         0, L198c   # 0x1960
        LD_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1964
        MOVI             R3, 65535   # 0x1968
        C_AND            R3, R2   # 0x196c
        SHRI             R2, R2, 16   # 0x196e
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x1972
        SHLI             R4, R4, 16   # 0x1976
        C_OR             R2, R4   # 0x197a
        C_ADD            R1, R3   # 0x197c
        LD_GLOBAL_IDX    R3, R9, R0, 0, 0   # 0x197e
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x1982
        LD_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1986
        C_BRA            L199c   # 0x198a
L198c:  ADDI48           R2, R10, 27324   # 0x198c
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1992
        C_ADDI           R3, 1   # 0x1996
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1998
L199c:  C_ADDI           R1, 1   # 0x199c
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x199e
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x19a2
L19a6:  LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19a6
        SETP_LE_NP       P0, R0, R2, R0   # 0x19aa
        BRA_PRED         0, L19d0   # 0x19ae
L19b2:  ADDI48           R0, R10, 27324   # 0x19b2
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19b8
        C_ADDI           R1, 1   # 0x19bc
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19be
        MOVI             R0, 1   # 0x19c2
        LD_PRED_LOCAL    1, 56   # 0x19c6
        BRA_PRED         4, L1b1c   # 0x19ca
        C_BRA            L1a62   # 0x19ce
L19d0:  C_SUB            R0, R2   # 0x19d0
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19d2
        SETP_LT_NPI      P0, R0, R0, 96   # 0x19d6
        BRA_PRED         0, L19f0   # 0x19da
        ADDI48           R0, R10, 27324   # 0x19de
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19e4
        C_ADDI           R1, 1   # 0x19e8
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19ea
        C_BRA            L1a22   # 0x19ee
L19f0:  ADDI             R1, R0, 1   # 0x19f0
        ST_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x19f4
        MOVI             R1, 12   # 0x19f8
        MADLO            R0, R0, R1, R10   # 0x19fc
        ADDI48           R1, R0, 19208   # 0x1a00
        MOVI             R2, 0   # 0x1a06
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a0a
        ADDI48           R1, R0, 19204   # 0x1a0e
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a14
        ADDI48           R0, R0, 19200   # 0x1a18
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1a1e
L1a22:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1a22
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1a26
        LD_LOCAL         R0, 76   # 0x1a2a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a2e
        LD_LOCAL         R1, 80   # 0x1a32
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1a36
        C_MOV            R1, R9   # 0x1a3a
        C_MOV            R2, R10   # 0x1a3c
        CALL             R14, 127927   # 0x1a3e
        LD_LOCAL         R10, 40   # 0x1a42
        LD_LOCAL         R9, 36   # 0x1a46
        MOVI             R0, 7   # 0x1a4a
        LD_LOCAL         R15, 32   # 0x1a4e
L1a52:  ADDI             R15, R15, -1   # 0x1a52
L1a56:  LD_PRED_LOCAL    1, 56   # 0x1a56
        LD_LOCAL         R6, 52   # 0x1a5a
        BRA_PRED         4, L1b1c   # 0x1a5e
L1a62:  SHLI             R0, R15, 4   # 0x1a62
        LD_LOCAL         R1, 64   # 0x1a66
        ADD              R13, R1, R0, R0   # 0x1a6a
        ADDI             R3, R15, -1   # 0x1a6e
L1a72:  SHLI             R0, R3, 4   # 0x1a72
        C_ADD            R0, R10   # 0x1a76
        ADDI48           R0, R0, 17664   # 0x1a78
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a7e
        MOVI             R1, 1   # 0x1a82
        ANDI             R2, R0, -2   # 0x1a86
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x1a8a
        BRA_PRED         0, L1ab6   # 0x1a8e
        ADDI             R1, R0, -22   # 0x1a92
        MOVI             R2, 15   # 0x1a96
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1a9a
        MOVI             R1, 0   # 0x1a9e
        BRA_PRED         0, L1ab6   # 0x1aa2
        ADDI             R1, R0, -19   # 0x1aa6
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1aaa
        MOVI             R0, 1   # 0x1aae
        SEL              R1, 0, R1, R0, R0   # 0x1ab2
L1ab6:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1ab6
        BRA_PRED         0, L1ae4   # 0x1aba
        C_MOV            R1, R9   # 0x1abe
        C_MOV            R2, R10   # 0x1ac0
        ST_LOCAL         R3, 32   # 0x1ac2
        C_MOV            R3, R9   # 0x1ac6
        C_MOV            R4, R13   # 0x1ac8
        CALL             R14, 129016   # 0x1aca
        LD_LOCAL         R3, 32   # 0x1ace
        LD_LOCAL         R10, 40   # 0x1ad2
        LD_LOCAL         R9, 36   # 0x1ad6
        ADDI             R13, R13, -16   # 0x1ada
        ADDI             R3, R3, -1   # 0x1ade
        C_BRA            L1a72   # 0x1ae2
L1ae4:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1ae4
        LD_LOCAL         R6, 52   # 0x1ae8
        BRA_PRED         0, L1b04   # 0x1aec
        LD_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1af0
        MOVI             R0, 1   # 0x1af4
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1af8
        MOVI             R15, 1   # 0x1afc
        BRA_PRED         0, L1b1c   # 0x1b00
L1b04:  ADDI             R15, R3, 1   # 0x1b04
        ADDI48           R0, R10, 27324   # 0x1b08
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b0e
        C_ADDI           R1, 1   # 0x1b12
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b14
        MOVI             R0, 1   # 0x1b18
L1b1c:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x1b1c
        BRA_PRED         0, L1364   # 0x1b20
        SETP_EQ_NPI      P0, R0, R0, 6   # 0x1b24
        MOVI             R1, 96   # 0x1b28
        LD_LOCAL         R11, 48   # 0x1b2c
        BRA_PRED         4, L1b48   # 0x1b30
L1b34:  BRA              L0f02   # 0x1b34
L1b38:  ADDI48           R0, R10, 27324   # 0x1b38
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b3e
        C_ADDI           R1, 1   # 0x1b42
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b44
L1b48:  LD_LOCAL         R14, 84   # 0x1b48
        C_RET            224   # 0x1b4c
        ST_LOCAL         R14, 164   # 0x1b4e
        ST_LOCAL         R3, 160   # 0x1b52
        ST_LOCAL         R1, 128   # 0x1b56
        ADDI48           R0, R2, 16384   # 0x1b5a
        MOVI             R3, 0   # 0x1b60
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b64
        ADDI48           R0, R2, 27284   # 0x1b68
        ST_LOCAL         R0, 148   # 0x1b6e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b72
        ADDI48           R3, R2, 16388   # 0x1b76
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b7c
        ADDI48           R0, R2, 27292   # 0x1b80
        ST_LOCAL         R0, 152   # 0x1b86
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b8a
        ADDI48           R3, R2, 16392   # 0x1b8e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b94
        ADDI48           R0, R2, 27336   # 0x1b98
        ST_LOCAL         R0, 140   # 0x1b9e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1ba2
        ADDI48           R3, R2, 27328   # 0x1ba6
        ST_LOCAL         R3, 136   # 0x1bac
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bb0
        ADDI48           R0, R2, 27340   # 0x1bb4
        ST_LOCAL         R0, 144   # 0x1bba
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bbe
        ADDI48           R3, R2, 27332   # 0x1bc2
        ST_LOCAL         R3, 124   # 0x1bc8
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bcc
        ADDI48           R3, R2, 27288   # 0x1bd0
        ST_LOCAL         R2, 132   # 0x1bd6
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bda
        C_ADDI           R0, 1   # 0x1bde
        ST_LOCAL         R3, 156   # 0x1be0
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1be4
        CALL             R14, 127714   # 0x1be8
        LD_LOCAL         R11, 136   # 0x1bec
        LD_LOCAL         R10, 128   # 0x1bf0
        LD_LOCAL         R9, 132   # 0x1bf4
        ADDI48           R0, R9, 27324   # 0x1bf8
        ST_LOCAL         R0, 120   # 0x1bfe
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c02
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c06
        BRA_PRED         0, L2e4c   # 0x1c0a
        MOVI             R13, 20   # 0x1c0e
        MOVI             R14, 65535   # 0x1c12
        MOVI             R15, 4094   # 0x1c16
        MOVI48           R8, 4294967295   # 0x1c1a
        MOVI             R7, 1   # 0x1c20
L1c24:  LD_GLOBAL_IDX    R4, R10, R11, 0, 0   # 0x1c24
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c28
        BRA_PRED         0, L1c70   # 0x1c2c
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c30
        ADDI48           R6, R9, 27360   # 0x1c34
        ADDI48           R5, R9, 27352   # 0x1c3a
        ADDI48           R0, R9, 27356   # 0x1c40
        ST_LOCAL         R0, 100   # 0x1c46
        ST_LOCAL         R6, 108   # 0x1c4a
        ST_LOCAL         R5, 104   # 0x1c4e
        BRA_PRED         0, L1c90   # 0x1c52
        MADLO            R0, R7, R13, R9   # 0x1c56
        ADDI48           R0, R0, 16364   # 0x1c5a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c60
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1c64
        BRA_PRED         4, L1c78   # 0x1c68
        BRA              L27ec   # 0x1c6c
L1c70:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c70
        BRA_PRED         0, L1cdc   # 0x1c74
L1c78:  MOVI             R0, 1   # 0x1c78
        LD_LOCAL         R1, 120   # 0x1c7c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1c80
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1c84
        BRA_PRED         4, L2e34   # 0x1c88
        BRA              L2e3c   # 0x1c8c
L1c90:  ST_LOCAL         R7, 116   # 0x1c90
        MOVI             R0, 3   # 0x1c94
        SETP_LT_NP       P0, R0, R0, R4   # 0x1c98
        LD_LOCAL         R1, 140   # 0x1c9c
        LD_LOCAL         R7, 124   # 0x1ca0
        BRA_PRED         4, L1d6e   # 0x1ca4
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1ca8
        BRA_PRED         0, L1cc0   # 0x1cac
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1cb0
        BRA_PRED         0, L1eba   # 0x1cb4
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1cb8
        BRA_PRED         0, L1fb8   # 0x1cbc
L1cc0:  LD_LOCAL         R0, 116   # 0x1cc0
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1cc4
        BRA_PRED         0, L1f24   # 0x1cc8
        MOVI             R0, 1   # 0x1ccc
        LD_LOCAL         R1, 120   # 0x1cd0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1cd4
        BRA              L2e28   # 0x1cd8
L1cdc:  MADLO            R0, R7, R13, R9   # 0x1cdc
        ADDI48           R1, R0, 16384   # 0x1ce0
        MOVI             R2, 1   # 0x1ce6
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1cea
        LD_LOCAL         R1, 148   # 0x1cee
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1cf2
        ADDI48           R2, R0, 16388   # 0x1cf6
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1cfc
        ADDI48           R0, R0, 16392   # 0x1d00
        LD_LOCAL         R1, 152   # 0x1d06
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d0a
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1d0e
        LD_LOCAL         R0, 140   # 0x1d12
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d16
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d1a
        LD_LOCAL         R0, 144   # 0x1d1e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d22
        LD_LOCAL         R1, 124   # 0x1d26
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d2a
        LD_LOCAL         R1, 156   # 0x1d2e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d32
        C_ADDI           R0, 1   # 0x1d36
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d38
        C_MOV            R1, R10   # 0x1d3c
        C_MOV            R2, R9   # 0x1d3e
        ST_LOCAL         R7, 116   # 0x1d40
        CALL             R14, 127540   # 0x1d44
        LD_LOCAL         R7, 116   # 0x1d48
        MOVI48           R8, 4294967295   # 0x1d4c
        MOVI             R15, 4094   # 0x1d52
        MOVI             R14, 65535   # 0x1d56
        MOVI             R13, 20   # 0x1d5a
        LD_LOCAL         R11, 136   # 0x1d5e
        LD_LOCAL         R10, 128   # 0x1d62
        LD_LOCAL         R9, 132   # 0x1d66
        BRA              L2298   # 0x1d6a
L1d6e:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d6e
        BRA_PRED         0, L1f8c   # 0x1d72
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d76
        BRA_PRED         4, L1fb8   # 0x1d7a
        LD_LOCAL         R0, 144   # 0x1d7e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d82
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1d86
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d8a
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d8e
        C_MOV            R1, R10   # 0x1d92
        C_MOV            R2, R9   # 0x1d94
        CALL             R14, 127499   # 0x1d96
        LD_LOCAL         R11, 136   # 0x1d9a
        LD_LOCAL         R10, 128   # 0x1d9e
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1da2
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1da6
        BRA_PRED         4, L22aa   # 0x1daa
        LD_LOCAL         R0, 144   # 0x1dae
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1db2
        LD_LOCAL         R2, 124   # 0x1db6
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1dba
        ST_LOCAL         R1, 112   # 0x1dbe
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x1dc2
        LD_LOCAL         R0, 140   # 0x1dc6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dca
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1dce
        C_MOV            R1, R10   # 0x1dd2
        LD_LOCAL         R2, 132   # 0x1dd4
        CALL             R14, 127466   # 0x1dd8
        LD_LOCAL         R11, 136   # 0x1ddc
        LD_LOCAL         R10, 128   # 0x1de0
        LD_GLOBAL_IDX    R12, R10, R11, 0, 0   # 0x1de4
        SETP_NE_NPI      P0, R0, R12, 16   # 0x1de8
        BRA_PRED         0, L1e32   # 0x1dec
        LD_LOCAL         R0, 140   # 0x1df0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1df4
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1df8
        LD_LOCAL         R0, 144   # 0x1dfc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e00
        LD_LOCAL         R1, 124   # 0x1e04
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1e08
        C_MOV            R1, R10   # 0x1e0c
        LD_LOCAL         R2, 132   # 0x1e0e
        ST_LOCAL         R12, 168   # 0x1e12
        CALL             R14, 127435   # 0x1e16
        LD_LOCAL         R1, 128   # 0x1e1a
        LD_LOCAL         R2, 132   # 0x1e1e
        CALL             R14, 129086   # 0x1e22
        LD_LOCAL         R12, 168   # 0x1e26
        LD_LOCAL         R11, 136   # 0x1e2a
        LD_LOCAL         R10, 128   # 0x1e2e
L1e32:  MOVI             R0, 24   # 0x1e32
        LD_LOCAL         R1, 112   # 0x1e36
        LD_LOCAL         R9, 132   # 0x1e3a
        MADLO            R0, R1, R0, R9   # 0x1e3e
        LD_LOCAL         R3, 152   # 0x1e42
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x1e46
        ADDI             R2, R1, 1   # 0x1e4a
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1e4e
        LD_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x1e52
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e56
        LD_LOCAL         R7, 124   # 0x1e5a
        MOVI             R13, 20   # 0x1e5e
        MOVI             R14, 65535   # 0x1e62
        MOVI             R15, 4094   # 0x1e66
        MOVI48           R8, 4294967295   # 0x1e6a
        LD_LOCAL         R6, 108   # 0x1e70
        BRA_PRED         0, L1ea8   # 0x1e74
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e78
        BRA_PRED         0, L1e94   # 0x1e7c
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x1e80
        LD_LOCAL         R5, 156   # 0x1e84
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x1e88
        SETP_NE_NP       P0, R0, R4, R5   # 0x1e8c
        BRA_PRED         4, L1ea8   # 0x1e90
L1e94:  LD_LOCAL         R4, 148   # 0x1e94
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1e98
        MOVI             R5, 256   # 0x1e9c
        SETP_LT_NP       P0, R0, R4, R5   # 0x1ea0
        BRA_PRED         0, L2454   # 0x1ea4
L1ea8:  LD_LOCAL         R4, 120   # 0x1ea8
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1eac
        C_ADDI           R3, 1   # 0x1eb0
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1eb2
        BRA              L24b4   # 0x1eb6
L1eba:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1eba
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1ebe
        LD_LOCAL         R0, 144   # 0x1ec2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ec6
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1eca
        C_MOV            R1, R10   # 0x1ece
        C_MOV            R2, R9   # 0x1ed0
        CALL             R14, 127341   # 0x1ed2
        LD_LOCAL         R1, 128   # 0x1ed6
        LD_LOCAL         R2, 132   # 0x1eda
        CALL             R14, 128992   # 0x1ede
        LD_LOCAL         R6, 108   # 0x1ee2
        LD_LOCAL         R10, 128   # 0x1ee6
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1eea
        MOVI             R0, 4095   # 0x1eee
        SETP_LT_NP       P0, R0, R0, R1   # 0x1ef2
        BRA_PRED         0, L20b0   # 0x1ef6
        LD_LOCAL         R0, 100   # 0x1efa
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1efe
        SHLI             R0, R0, 16   # 0x1f02
        LD_LOCAL         R5, 104   # 0x1f06
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1f0a
        SHRI             R3, R2, 16   # 0x1f0e
        C_OR             R0, R3   # 0x1f12
        MOVI             R14, 65535   # 0x1f14
        C_AND            R2, R14   # 0x1f18
        C_ADD            R1, R2   # 0x1f1a
        MOVI             R2, 11   # 0x1f1c
        BRA              L208a   # 0x1f20
L1f24:  ST_LOCAL         R4, 168   # 0x1f24
        LD_LOCAL         R0, 144   # 0x1f28
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f2c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f30
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f34
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f38
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1f3c
        ST_LOCAL         R0, 112   # 0x1f40
        C_MOV            R1, R10   # 0x1f44
        C_MOV            R2, R9   # 0x1f46
        CALL             R14, 127282   # 0x1f48
        LD_LOCAL         R3, 136   # 0x1f4c
        LD_LOCAL         R1, 128   # 0x1f50
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f54
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1f58
        BRA_PRED         4, L20e4   # 0x1f5c
        LD_LOCAL         R0, 140   # 0x1f60
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f64
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f68
        LD_LOCAL         R0, 144   # 0x1f6c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f70
        LD_LOCAL         R2, 124   # 0x1f74
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f78
        LD_LOCAL         R2, 132   # 0x1f7c
        CALL             R14, 127254   # 0x1f80
        LD_LOCAL         R1, 128   # 0x1f84
        BRA              L20f2   # 0x1f88
L1f8c:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f8c
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1f90
        BRA_PRED         0, L1fb8   # 0x1f94
        LD_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f98
        MOVI             R1, 24   # 0x1f9c
        MADLO            R0, R0, R1, R9   # 0x1fa0
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x1fa4
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1fa8
        BRA_PRED         0, L22e6   # 0x1fac
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x1fb0
        BRA              L22f6   # 0x1fb4
L1fb8:  ANDI             R0, R4, -2   # 0x1fb8
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1fbc
        BRA_PRED         0, L203c   # 0x1fc0
        LD_LOCAL         R1, 116   # 0x1fc4
L1fc8:  C_MOV            R3, R1   # 0x1fc8
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1fca
        BRA_PRED         0, L22d6   # 0x1fce
        ADDI             R1, R3, -1   # 0x1fd2
        MADLO            R0, R1, R13, R9   # 0x1fd6
        ADDI48           R2, R0, 16384   # 0x1fda
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x1fe0
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1fe4
        BRA_PRED         4, L1fc8   # 0x1fe8
        SETP_NE_NPI      P0, R0, R4, 9   # 0x1fec
        ST_LOCAL         R3, 112   # 0x1ff0
        BRA_PRED         0, L241a   # 0x1ff4
        ADDI48           R0, R0, 16392   # 0x1ff8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ffe
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2002
        MOVI             R1, 4095   # 0x2006
        SETP_LT_NP       P0, R0, R1, R2   # 0x200a
        LD_LOCAL         R8, 100   # 0x200e
        BRA_PRED         0, L2588   # 0x2012
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2016
        SHLI             R1, R1, 16   # 0x201a
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x201e
        SHRI             R4, R3, 16   # 0x2022
        C_OR             R1, R4   # 0x2026
        C_AND            R3, R14   # 0x2028
        C_ADD            R2, R3   # 0x202a
        MOVI             R3, 7   # 0x202c
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2030
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2034
        BRA              L2594   # 0x2038
L203c:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x203c
        BRA_PRED         0, L2772   # 0x2040
        C_MOV            R1, R10   # 0x2044
        C_MOV            R2, R9   # 0x2046
        CALL             R14, 128811   # 0x2048
        LD_LOCAL         R6, 108   # 0x204c
        LD_LOCAL         R10, 128   # 0x2050
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2054
        MOVI             R0, 4095   # 0x2058
        SETP_LT_NP       P0, R0, R0, R1   # 0x205c
        BRA_PRED         0, L20b0   # 0x2060
        LD_LOCAL         R0, 100   # 0x2064
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2068
        SHLI             R0, R0, 16   # 0x206c
        LD_LOCAL         R5, 104   # 0x2070
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2074
        SHRI             R3, R2, 16   # 0x2078
        C_OR             R0, R3   # 0x207c
        MOVI             R14, 65535   # 0x207e
        C_AND            R2, R14   # 0x2082
        C_ADD            R1, R2   # 0x2084
        MOVI             R2, 5   # 0x2086
L208a:  SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x208a
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x208e
        LD_LOCAL         R9, 132   # 0x2092
        LD_LOCAL         R11, 136   # 0x2096
        LD_LOCAL         R7, 124   # 0x209a
        MOVI             R13, 20   # 0x209e
        MOVI             R15, 4094   # 0x20a2
        MOVI48           R8, 4294967295   # 0x20a6
        BRA              L257c   # 0x20ac
L20b0:  LD_LOCAL         R2, 120   # 0x20b0
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20b4
        C_ADDI           R0, 1   # 0x20b8
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20ba
        LD_LOCAL         R9, 132   # 0x20be
        LD_LOCAL         R11, 136   # 0x20c2
        LD_LOCAL         R7, 124   # 0x20c6
        MOVI             R13, 20   # 0x20ca
        MOVI             R14, 65535   # 0x20ce
        MOVI             R15, 4094   # 0x20d2
        MOVI48           R8, 4294967295   # 0x20d6
        LD_LOCAL         R5, 104   # 0x20dc
        BRA              L257c   # 0x20e0
L20e4:  LD_LOCAL         R2, 120   # 0x20e4
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20e8
        C_ADDI           R0, 1   # 0x20ec
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20ee
L20f2:  LD_LOCAL         R2, 132   # 0x20f2
        CALL             R14, 128724   # 0x20f6
        LD_LOCAL         R10, 128   # 0x20fa
        LD_LOCAL         R11, 136   # 0x20fe
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2102
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x2106
        BRA_PRED         4, L213e   # 0x210a
        LD_LOCAL         R0, 140   # 0x210e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2112
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2116
        LD_LOCAL         R0, 144   # 0x211a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x211e
        LD_LOCAL         R1, 124   # 0x2122
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2126
        C_MOV            R1, R10   # 0x212a
        LD_LOCAL         R2, 132   # 0x212c
        CALL             R14, 127038   # 0x2130
        LD_LOCAL         R11, 136   # 0x2134
        LD_LOCAL         R10, 128   # 0x2138
        C_BRA            L214c   # 0x213c
L213e:  LD_LOCAL         R1, 120   # 0x213e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2142
        C_ADDI           R0, 1   # 0x2146
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2148
L214c:  MOVI             R13, 20   # 0x214c
        MOVI             R14, 65535   # 0x2150
        MOVI             R15, 4094   # 0x2154
        MOVI48           R8, 4294967295   # 0x2158
        LD_LOCAL         R7, 116   # 0x215e
        LD_LOCAL         R6, 108   # 0x2162
        LD_LOCAL         R5, 104   # 0x2166
        LD_LOCAL         R0, 168   # 0x216a
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x216e
        MOVI             R0, 4   # 0x2172
        MOVI             R1, 2   # 0x2176
        SEL              R1, 0, R1, R0, R0   # 0x217a
        LD_LOCAL         R9, 132   # 0x217e
        MADLO            R0, R7, R13, R9   # 0x2182
        ADDI48           R2, R0, 16384   # 0x2186
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x218c
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2190
        MOVI             R1, 4095   # 0x2194
        SETP_LT_NP       P0, R0, R1, R3   # 0x2198
        BRA_PRED         0, L21c8   # 0x219c
        LD_LOCAL         R1, 100   # 0x21a0
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x21a4
        SHLI             R1, R1, 16   # 0x21a8
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x21ac
        SHRI             R4, R2, 16   # 0x21b0
        C_OR             R1, R4   # 0x21b4
        C_AND            R2, R14   # 0x21b6
        C_ADD            R2, R3   # 0x21b8
        MOVI             R3, 6   # 0x21ba
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x21be
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21c2
        C_BRA            L21d6   # 0x21c6
L21c8:  LD_LOCAL         R2, 120   # 0x21c8
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21cc
        C_ADDI           R1, 1   # 0x21d0
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21d2
L21d6:  ADDI             R1, R3, 1   # 0x21d6
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x21da
        MOVI48           R2, 4294967293   # 0x21de
        C_SUB            R2, R3   # 0x21e4
        SETP_LT_NP       P0, R0, R15, R3   # 0x21e6
        BRA_PRED         0, L2212   # 0x21ea
        LD_LOCAL         R3, 100   # 0x21ee
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x21f2
        SHLI             R3, R3, 16   # 0x21f6
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x21fa
        SHRI             R5, R4, 16   # 0x21fe
        C_OR             R3, R5   # 0x2202
        C_AND            R4, R14   # 0x2204
        C_ADD            R4, R1   # 0x2206
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2208
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x220c
        C_BRA            L2222   # 0x2210
L2212:  LD_LOCAL         R4, 120   # 0x2212
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2216
        C_ADDI           R3, 1   # 0x221a
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x221c
        C_MOV            R4, R1   # 0x2220
L2222:  ADDI             R3, R4, 1   # 0x2222
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2226
        SETP_LT_NP       P0, R0, R15, R4   # 0x222a
        BRA_PRED         0, L2260   # 0x222e
        LD_LOCAL         R4, 100   # 0x2232
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2236
        SHLI             R4, R4, 16   # 0x223a
        LD_LOCAL         R5, 104   # 0x223e
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2242
        SHRI             R6, R5, 16   # 0x2246
        C_OR             R4, R6   # 0x224a
        LD_LOCAL         R6, 108   # 0x224c
        C_AND            R5, R14   # 0x2250
        C_ADD            R3, R5   # 0x2252
        C_SHRI           R2, 8   # 0x2254
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2256
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x225a
        C_BRA            L226e   # 0x225e
L2260:  LD_LOCAL         R4, 120   # 0x2260
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2264
        C_ADDI           R2, 1   # 0x2268
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x226a
L226e:  LD_LOCAL         R4, 112   # 0x226e
        ADDI             R2, R3, 1   # 0x2272
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2276
        ADDI48           R2, R0, 16396   # 0x227a
        ST_GLOBAL_IDX    R8, R10, R2, 0, 0   # 0x2280
        ADDI48           R2, R0, 16392   # 0x2284
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x228a
        ADDI48           R0, R0, 16388   # 0x228e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2294
L2298:  MOVI             R0, 3   # 0x2298
        C_ADDI           R7, 1   # 0x229c
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x229e
        BRA_PRED         4, L2e34   # 0x22a2
        BRA              L2e3c   # 0x22a6
L22aa:  LD_LOCAL         R1, 120   # 0x22aa
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22ae
        C_ADDI           R0, 1   # 0x22b2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22b4
        MOVI             R0, 1   # 0x22b8
        LD_LOCAL         R9, 132   # 0x22bc
        MOVI             R13, 20   # 0x22c0
        MOVI             R14, 65535   # 0x22c4
        MOVI             R15, 4094   # 0x22c8
        MOVI48           R8, 4294967295   # 0x22cc
        BRA              L2e28   # 0x22d2
L22d6:  LD_LOCAL         R0, 120   # 0x22d6
        MOVI             R1, 1   # 0x22da
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22de
        BRA              L2766   # 0x22e2
L22e6:  LD_LOCAL         R0, 120   # 0x22e6
        MOVI             R1, 1   # 0x22ea
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22ee
        MOVI             R0, 0   # 0x22f2
L22f6:  ST_LOCAL         R0, 112   # 0x22f6
        LD_LOCAL         R1, 144   # 0x22fa
        MOVI             R0, 16   # 0x22fe
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2302
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2306
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x230a
        C_MOV            R1, R10   # 0x230e
        C_MOV            R2, R9   # 0x2310
        CALL             R14, 126797   # 0x2312
        LD_LOCAL         R0, 128   # 0x2316
        LD_LOCAL         R1, 140   # 0x231a
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x231e
        LD_LOCAL         R1, 128   # 0x2322
        LD_LOCAL         R2, 136   # 0x2326
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x232a
        LD_LOCAL         R0, 128   # 0x232e
        LD_LOCAL         R1, 144   # 0x2332
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2336
        LD_LOCAL         R1, 128   # 0x233a
        LD_LOCAL         R2, 124   # 0x233e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2342
        LD_LOCAL         R1, 128   # 0x2346
        LD_LOCAL         R2, 132   # 0x234a
        CALL             R14, 126767   # 0x234e
        LD_LOCAL         R1, 128   # 0x2352
        LD_LOCAL         R2, 132   # 0x2356
        CALL             R14, 128418   # 0x235a
        LD_LOCAL         R10, 128   # 0x235e
        LD_LOCAL         R6, 108   # 0x2362
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2366
        MOVI             R1, 4095   # 0x236a
        SETP_LT_NP       P0, R0, R1, R0   # 0x236e
        BRA_PRED         0, L23b0   # 0x2372
        LD_LOCAL         R1, 100   # 0x2376
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x237a
        SHLI             R1, R1, 16   # 0x237e
        LD_LOCAL         R5, 104   # 0x2382
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2386
        SHRI             R3, R2, 16   # 0x238a
        C_OR             R1, R3   # 0x238e
        MOVI             R14, 65535   # 0x2390
        C_AND            R2, R14   # 0x2394
        C_ADD            R0, R2   # 0x2396
        MOVI             R2, 4   # 0x2398
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x239c
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x23a0
        MOVI             R15, 4094   # 0x23a4
        MOVI48           R8, 4294967295   # 0x23a8
        C_BRA            L23d0   # 0x23ae
L23b0:  LD_LOCAL         R2, 120   # 0x23b0
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23b4
        C_ADDI           R1, 1   # 0x23b8
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23ba
        MOVI             R14, 65535   # 0x23be
        MOVI             R15, 4094   # 0x23c2
        MOVI48           R8, 4294967295   # 0x23c6
        LD_LOCAL         R5, 104   # 0x23cc
L23d0:  ADDI             R1, R0, 1   # 0x23d0
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x23d4
        SETP_LT_NP       P0, R0, R15, R0   # 0x23d8
        LD_LOCAL         R9, 132   # 0x23dc
        LD_LOCAL         R11, 136   # 0x23e0
        LD_LOCAL         R7, 124   # 0x23e4
        MOVI             R13, 20   # 0x23e8
        BRA_PRED         0, L256e   # 0x23ec
        LD_LOCAL         R0, 100   # 0x23f0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x23f4
        SHLI             R0, R0, 16   # 0x23f8
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x23fc
        SHRI             R3, R2, 16   # 0x2400
        C_OR             R0, R3   # 0x2404
        C_AND            R2, R14   # 0x2406
        C_ADD            R1, R2   # 0x2408
        LD_LOCAL         R2, 112   # 0x240a
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x240e
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2412
        BRA              L257c   # 0x2416
L241a:  LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x241a
        MOVI             R1, 4095   # 0x241e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2422
        LD_LOCAL         R8, 100   # 0x2426
        BRA_PRED         0, L25ca   # 0x242a
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x242e
        SHLI             R1, R1, 16   # 0x2432
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2436
        SHRI             R4, R2, 16   # 0x243a
        C_OR             R1, R4   # 0x243e
        C_AND            R2, R14   # 0x2440
        C_ADD            R2, R3   # 0x2442
        MOVI             R3, 7   # 0x2444
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2448
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x244c
        BRA              L25d6   # 0x2450
L2454:  ADDI             R5, R4, 1   # 0x2454
        LD_LOCAL         R6, 148   # 0x2458
        ST_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x245c
        LD_LOCAL         R6, 108   # 0x2460
        C_SHLI           R4, 4   # 0x2464
        C_ADD            R4, R9   # 0x2466
        ADDI48           R5, R4, 12292   # 0x2468
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x246e
        ADDI48           R3, R4, 12288   # 0x2472
        LD_LOCAL         R5, 112   # 0x2478
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x247c
        LD_GLOBAL_IDX    R3, R10, R0, 0, 16   # 0x2480
        ADDI48           R5, R4, 12296   # 0x2484
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x248a
        ADDI48           R3, R4, 12300   # 0x248e
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x2494
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x2498
        ST_GLOBAL_IDX    R1, R10, R0, 0, 16   # 0x249c
        MOVI             R3, 4   # 0x24a0
        ST_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x24a4
        LD_LOCAL         R3, 156   # 0x24a8
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x24ac
        ST_GLOBAL_IDX    R3, R10, R0, 0, 20   # 0x24b0
L24b4:  ADDI48           R3, R9, 27296   # 0x24b4
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24ba
        SETP_LT_NP       P0, R0, R1, R4   # 0x24be
        LD_LOCAL         R5, 104   # 0x24c2
        BRA_PRED         0, L24ce   # 0x24c6
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x24ca
L24ce:  MOVI             R2, 255   # 0x24ce
        SETP_LT_NP       P0, R0, R1, R2   # 0x24d2
        BRA_PRED         0, L24e8   # 0x24d6
        LD_LOCAL         R2, 120   # 0x24da
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24de
        C_ADDI           R1, 1   # 0x24e2
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24e4
L24e8:  SETP_NE_NPI      P0, R0, R12, 16   # 0x24e8
        BRA_PRED         0, L2772   # 0x24ec
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x24f0
        MOVI             R1, 4095   # 0x24f4
        SETP_LT_NP       P0, R0, R1, R2   # 0x24f8
        BRA_PRED         0, L2528   # 0x24fc
        LD_LOCAL         R1, 100   # 0x2500
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2504
        SHLI             R1, R1, 16   # 0x2508
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x250c
        SHRI             R4, R3, 16   # 0x2510
        C_OR             R1, R4   # 0x2514
        C_AND            R3, R14   # 0x2516
        C_ADD            R2, R3   # 0x2518
        MOVI             R3, 4   # 0x251a
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x251e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2522
        C_BRA            L2536   # 0x2526
L2528:  LD_LOCAL         R3, 120   # 0x2528
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x252c
        C_ADDI           R1, 1   # 0x2530
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2532
L2536:  ADDI             R1, R2, 1   # 0x2536
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x253a
        SETP_LT_NP       P0, R0, R15, R2   # 0x253e
        BRA_PRED         0, L256e   # 0x2542
        LD_LOCAL         R2, 100   # 0x2546
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x254a
        SHLI             R2, R2, 16   # 0x254e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2552
        SHRI             R4, R3, 16   # 0x2556
        C_OR             R2, R4   # 0x255a
        C_AND            R3, R14   # 0x255c
        C_ADD            R1, R3   # 0x255e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x2560
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2564
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2568
        C_BRA            L257c   # 0x256c
L256e:  LD_LOCAL         R2, 120   # 0x256e
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2572
        C_ADDI           R0, 1   # 0x2576
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2578
L257c:  ADDI             R0, R1, 1   # 0x257c
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2580
        BRA              L2772   # 0x2584
L2588:  LD_LOCAL         R1, 120   # 0x2588
        MOVI             R3, 1   # 0x258c
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x2590
L2594:  ADDI             R1, R2, 1   # 0x2594
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2598
        SETP_LT_NP       P0, R0, R15, R2   # 0x259c
        C_SUB            R0, R2   # 0x25a0
        ADDI             R0, R0, -3   # 0x25a2
        BRA_PRED         0, L260e   # 0x25a6
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x25aa
        SHLI             R2, R2, 16   # 0x25ae
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x25b2
        SHRI             R4, R3, 16   # 0x25b6
        C_OR             R2, R4   # 0x25ba
        C_AND            R3, R14   # 0x25bc
        C_ADD            R1, R3   # 0x25be
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x25c0
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25c4
        C_BRA            L261c   # 0x25c8
L25ca:  LD_LOCAL         R1, 120   # 0x25ca
        MOVI             R2, 1   # 0x25ce
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x25d2
L25d6:  ADDI             R1, R3, 1   # 0x25d6
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25da
        MOVI48           R2, 4294967293   # 0x25de
        C_SUB            R2, R3   # 0x25e4
        SETP_LT_NP       P0, R0, R15, R3   # 0x25e6
        BRA_PRED         0, L264e   # 0x25ea
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x25ee
        SHLI             R3, R3, 16   # 0x25f2
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x25f6
        SHRI             R5, R4, 16   # 0x25fa
        C_OR             R3, R5   # 0x25fe
        C_AND            R4, R14   # 0x2600
        C_ADD            R4, R1   # 0x2602
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2604
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2608
        C_BRA            L265e   # 0x260c
L260e:  LD_LOCAL         R3, 120   # 0x260e
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2612
        C_ADDI           R2, 1   # 0x2616
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2618
L261c:  ADDI             R2, R1, 1   # 0x261c
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2620
        SETP_LT_NP       P0, R0, R15, R1   # 0x2624
        BRA_PRED         0, L269a   # 0x2628
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x262c
        SHLI             R1, R1, 16   # 0x2630
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2634
        SHRI             R4, R3, 16   # 0x2638
        C_OR             R1, R4   # 0x263c
        C_AND            R3, R14   # 0x263e
        C_ADD            R2, R3   # 0x2640
        C_SHRI           R0, 8   # 0x2642
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2644
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2648
        C_BRA            L26a8   # 0x264c
L264e:  LD_LOCAL         R4, 120   # 0x264e
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2652
        C_ADDI           R3, 1   # 0x2656
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2658
        C_MOV            R4, R1   # 0x265c
L265e:  ADDI             R3, R4, 1   # 0x265e
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2662
        SETP_LT_NP       P0, R0, R15, R4   # 0x2666
        BRA_PRED         0, L26b6   # 0x266a
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x266e
        SHLI             R4, R4, 16   # 0x2672
        LD_LOCAL         R15, 104   # 0x2676
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x267a
        SHRI             R6, R5, 16   # 0x267e
        C_OR             R4, R6   # 0x2682
        LD_LOCAL         R6, 108   # 0x2684
        C_AND            R5, R14   # 0x2688
        C_ADD            R3, R5   # 0x268a
        C_MOV            R5, R15   # 0x268c
        C_SHRI           R2, 8   # 0x268e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2690
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2694
        C_BRA            L26c8   # 0x2698
L269a:  LD_LOCAL         R1, 120   # 0x269a
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x269e
        C_ADDI           R0, 1   # 0x26a2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x26a4
L26a8:  LD_LOCAL         R1, 140   # 0x26a8
        ADDI             R0, R2, 1   # 0x26ac
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x26b0
        C_BRA            L271c   # 0x26b4
L26b6:  LD_LOCAL         R4, 120   # 0x26b6
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26ba
        C_ADDI           R2, 1   # 0x26be
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26c0
        LD_LOCAL         R5, 104   # 0x26c4
L26c8:  ADDI             R2, R3, 1   # 0x26c8
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x26cc
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x26d0
        SHLI             R2, R2, 16   # 0x26d4
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26d8
        SHRI             R4, R3, 16   # 0x26dc
        C_OR             R2, R4   # 0x26e0
        ADDI48           R0, R0, 16396   # 0x26e2
        C_AND            R3, R14   # 0x26e8
        C_ADD            R3, R1   # 0x26ea
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x26ec
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 0   # 0x26f0
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x26f4
        SHLI             R2, R2, 16   # 0x26f8
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26fc
        SHRI             R4, R3, 16   # 0x2700
        C_OR             R2, R4   # 0x2704
        C_AND            R3, R14   # 0x2706
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2708
        C_SHRI           R4, 8   # 0x270c
        C_ADD            R3, R1   # 0x270e
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 1   # 0x2710
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2714
        LD_LOCAL         R1, 140   # 0x2718
L271c:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x271c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2720
        LD_LOCAL         R0, 144   # 0x2724
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2728
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x272c
        C_MOV            R1, R10   # 0x2730
        C_MOV            R2, R9   # 0x2732
        CALL             R14, 126268   # 0x2734
        LD_LOCAL         R7, 124   # 0x2738
        LD_LOCAL         R11, 136   # 0x273c
        LD_LOCAL         R10, 128   # 0x2740
        LD_LOCAL         R9, 132   # 0x2744
        MOVI             R13, 20   # 0x2748
        MOVI             R14, 65535   # 0x274c
        MOVI             R15, 4094   # 0x2750
        MOVI48           R8, 4294967295   # 0x2754
        LD_LOCAL         R6, 108   # 0x275a
        LD_LOCAL         R5, 104   # 0x275e
        LD_LOCAL         R3, 112   # 0x2762
L2766:  MOVI             R0, 1   # 0x2766
        SETP_LT_NP       P0, R0, R0, R3   # 0x276a
        BRA_PRED         4, L2e28   # 0x276e
L2772:  LD_GLOBAL_IDX    R2, R10, R11, 0, 0   # 0x2772
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x2776
        BRA_PRED         4, L27ce   # 0x277a
        LD_LOCAL         R0, 140   # 0x277e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2782
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2786
        LD_LOCAL         R0, 144   # 0x278a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x278e
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2792
        C_MOV            R1, R10   # 0x2796
        ST_LOCAL         R2, 112   # 0x2798
        C_MOV            R2, R9   # 0x279c
        CALL             R14, 126215   # 0x279e
        LD_LOCAL         R2, 112   # 0x27a2
        LD_LOCAL         R5, 104   # 0x27a6
        LD_LOCAL         R6, 108   # 0x27aa
        MOVI48           R8, 4294967295   # 0x27ae
        MOVI             R15, 4094   # 0x27b4
        MOVI             R14, 65535   # 0x27b8
        MOVI             R13, 20   # 0x27bc
        LD_LOCAL         R11, 136   # 0x27c0
        LD_LOCAL         R10, 128   # 0x27c4
        LD_LOCAL         R9, 132   # 0x27c8
        C_BRA            L27dc   # 0x27cc
L27ce:  LD_LOCAL         R1, 120   # 0x27ce
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27d2
        C_ADDI           R0, 1   # 0x27d6
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27d8
L27dc:  LD_LOCAL         R7, 116   # 0x27dc
        MOVI             R0, 1   # 0x27e0
        SETP_NE_NPI      P0, R0, R2, 15   # 0x27e4
        BRA_PRED         0, L2e1e   # 0x27e8
L27ec:  LD_LOCAL         R12, 124   # 0x27ec
L27f0:  MADLO            R0, R7, R13, R9   # 0x27f0
        ST_LOCAL         R0, 112   # 0x27f4
        ADDI48           R0, R0, 16364   # 0x27f8
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x27fe
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x2802
        BRA_PRED         0, L2862   # 0x2806
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x280a
        BRA_PRED         0, L2a60   # 0x280e
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x2812
        BRA_PRED         4, L2bda   # 0x2816
        LD_LOCAL         R0, 112   # 0x281a
        ADDI48           R0, R0, 16372   # 0x281e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2824
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2828
        MOVI             R1, 4095   # 0x282c
        SETP_LT_NP       P0, R0, R1, R2   # 0x2830
        BRA_PRED         0, L2aa6   # 0x2834
        LD_LOCAL         R1, 100   # 0x2838
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x283c
        SHLI             R1, R1, 16   # 0x2840
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2844
        SHRI             R4, R3, 16   # 0x2848
        C_OR             R1, R4   # 0x284c
        C_AND            R3, R14   # 0x284e
        C_ADD            R2, R3   # 0x2850
        MOVI             R3, 7   # 0x2852
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2856
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x285a
        BRA              L2ab4   # 0x285e
L2862:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2862
        MOVI             R0, 6   # 0x2866
        SETP_NE_NPI      P0, R0, R1, 13   # 0x286a
        BRA_PRED         0, L2dfe   # 0x286e
        LD_LOCAL         R0, 140   # 0x2872
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2876
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x287a
        LD_LOCAL         R0, 144   # 0x287e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2882
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2886
        C_MOV            R1, R10   # 0x288a
        C_MOV            R2, R9   # 0x288c
        ST_LOCAL         R7, 116   # 0x288e
        CALL             R14, 126093   # 0x2892
        LD_LOCAL         R5, 104   # 0x2896
        LD_LOCAL         R7, 116   # 0x289a
        MOVI48           R8, 4294967295   # 0x289e
        MOVI             R15, 4094   # 0x28a4
        MOVI             R14, 65535   # 0x28a8
        LD_LOCAL         R10, 128   # 0x28ac
        LD_LOCAL         R9, 132   # 0x28b0
        LD_LOCAL         R0, 112   # 0x28b4
        ADDI48           R0, R0, 16368   # 0x28b8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x28be
        LD_LOCAL         R1, 148   # 0x28c2
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x28c6
        SETP_LE_NP       P0, R0, R2, R0   # 0x28ca
        BRA_PRED         0, L29c8   # 0x28ce
        SUB              R1, R2, R0, R0   # 0x28d2
        C_ANDI           R1, 1   # 0x28d6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28d8
        C_MOV            R1, R2   # 0x28dc
        MOVI             R6, 24   # 0x28de
        BRA_PRED         4, L292c   # 0x28e2
        ADDI             R1, R2, -1   # 0x28e6
        SHLI             R3, R1, 4   # 0x28ea
        C_ADD            R3, R9   # 0x28ee
        ADDI48           R4, R3, 12288   # 0x28f0
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x28f6
        MADLO            R4, R4, R6, R9   # 0x28fa
        ADDI48           R5, R3, 12292   # 0x28fe
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2904
        ST_GLOBAL_IDX    R5, R10, R4, 0, 12   # 0x2908
        ADDI48           R5, R3, 12296   # 0x290c
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2912
        ST_GLOBAL_IDX    R5, R10, R4, 0, 16   # 0x2916
        LD_LOCAL         R5, 104   # 0x291a
        ADDI48           R3, R3, 12300   # 0x291e
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2924
        ST_GLOBAL_IDX    R3, R10, R4, 0, 20   # 0x2928
L292c:  ADDI             R3, R0, 1   # 0x292c
        SETP_EQ_NP       P0, R0, R2, R3   # 0x2930
        BRA_PRED         0, L29c0   # 0x2934
L2938:  SHLI             R2, R1, 4   # 0x2938
        C_ADD            R2, R9   # 0x293c
        ADDI48           R3, R2, 12272   # 0x293e
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2944
        MADLO            R3, R3, R6, R9   # 0x2948
        ADDI48           R4, R2, 12276   # 0x294c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2952
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2956
        ADDI48           R4, R2, 12280   # 0x295a
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2960
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x2964
        ADDI48           R2, R2, 12284   # 0x2968
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x296e
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x2972
        ADDI             R1, R1, -2   # 0x2976
        SHLI             R2, R1, 4   # 0x297a
        C_ADD            R2, R9   # 0x297e
        ADDI48           R3, R2, 12288   # 0x2980
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2986
        MADLO            R3, R3, R6, R9   # 0x298a
        ADDI48           R4, R2, 12292   # 0x298e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2994
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2998
        ADDI48           R4, R2, 12296   # 0x299c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x29a2
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x29a6
        ADDI48           R2, R2, 12300   # 0x29aa
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x29b0
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x29b4
        SETP_LT_NP       P0, R0, R0, R1   # 0x29b8
        BRA_PRED         0, L2938   # 0x29bc
L29c0:  LD_LOCAL         R1, 148   # 0x29c0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29c4
L29c8:  LD_LOCAL         R0, 112   # 0x29c8
        ADDI48           R0, R0, 16372   # 0x29cc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x29d2
        LD_LOCAL         R1, 152   # 0x29d6
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29da
        LD_LOCAL         R1, 156   # 0x29de
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29e2
        ADDI             R0, R0, -1   # 0x29e6
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29ea
        MOVI             R0, 7   # 0x29ee
        ADDI             R7, R7, -1   # 0x29f2
        SETP_NE_NPI      P0, R0, R7, 0   # 0x29f6
        LD_LOCAL         R11, 136   # 0x29fa
        LD_LOCAL         R12, 124   # 0x29fe
        MOVI             R13, 20   # 0x2a02
        LD_LOCAL         R6, 108   # 0x2a06
        BRA_PRED         0, L2dfe   # 0x2a0a
        C_MOV            R1, R10   # 0x2a0e
        C_MOV            R2, R9   # 0x2a10
        MOVI             R3, 0   # 0x2a12
        CALL             R14, 126492   # 0x2a16
        LD_LOCAL         R6, 108   # 0x2a1a
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a1e
        MOVI             R1, 4095   # 0x2a22
        SETP_LT_NP       P0, R0, R1, R0   # 0x2a26
        BRA_PRED         0, L2da4   # 0x2a2a
        LD_LOCAL         R4, 100   # 0x2a2e
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2a32
        SHLI             R1, R1, 16   # 0x2a36
        LD_LOCAL         R5, 104   # 0x2a3a
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a3e
        SHRI             R3, R2, 16   # 0x2a42
        C_OR             R1, R3   # 0x2a46
        MOVI             R14, 65535   # 0x2a48
        C_AND            R2, R14   # 0x2a4c
        C_ADD            R0, R2   # 0x2a4e
        MOVI             R2, 11   # 0x2a50
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x2a54
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a58
        BRA              L2dbe   # 0x2a5c
L2a60:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2a60
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2a64
        BRA_PRED         0, L2bda   # 0x2a68
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a6c
        MOVI             R1, 4095   # 0x2a70
        SETP_LT_NP       P0, R0, R1, R3   # 0x2a74
        BRA_PRED         0, L2c40   # 0x2a78
        LD_LOCAL         R8, 100   # 0x2a7c
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2a80
        SHLI             R1, R1, 16   # 0x2a84
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a88
        SHRI             R4, R2, 16   # 0x2a8c
        C_OR             R1, R4   # 0x2a90
        C_AND            R2, R14   # 0x2a92
        C_ADD            R2, R3   # 0x2a94
        MOVI             R3, 7   # 0x2a96
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2a9a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a9e
        BRA              L2c52   # 0x2aa2
L2aa6:  LD_LOCAL         R3, 120   # 0x2aa6
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2aaa
        C_ADDI           R1, 1   # 0x2aae
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2ab0
L2ab4:  ADDI             R1, R2, 1   # 0x2ab4
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ab8
        SETP_LT_NP       P0, R0, R15, R2   # 0x2abc
        C_SUB            R0, R2   # 0x2ac0
        ADDI             R0, R0, -3   # 0x2ac2
        BRA_PRED         0, L2aee   # 0x2ac6
        LD_LOCAL         R2, 100   # 0x2aca
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2ace
        SHLI             R2, R2, 16   # 0x2ad2
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2ad6
        SHRI             R4, R3, 16   # 0x2ada
        C_OR             R2, R4   # 0x2ade
        C_AND            R3, R14   # 0x2ae0
        C_ADD            R1, R3   # 0x2ae2
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2ae4
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ae8
        C_BRA            L2afc   # 0x2aec
L2aee:  LD_LOCAL         R3, 120   # 0x2aee
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2af2
        C_ADDI           R2, 1   # 0x2af6
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2af8
L2afc:  ADDI             R2, R1, 1   # 0x2afc
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2b00
        SETP_LT_NP       P0, R0, R15, R1   # 0x2b04
        BRA_PRED         0, L2b32   # 0x2b08
        LD_LOCAL         R1, 100   # 0x2b0c
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2b10
        SHLI             R1, R1, 16   # 0x2b14
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2b18
        SHRI             R4, R3, 16   # 0x2b1c
        C_OR             R1, R4   # 0x2b20
        C_AND            R3, R14   # 0x2b22
        C_ADD            R2, R3   # 0x2b24
        C_SHRI           R0, 8   # 0x2b26
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2b28
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2b2c
        C_BRA            L2b40   # 0x2b30
L2b32:  LD_LOCAL         R1, 120   # 0x2b32
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b36
        C_ADDI           R0, 1   # 0x2b3a
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b3c
L2b40:  ADDI             R0, R2, 1   # 0x2b40
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2b44
        LD_LOCAL         R0, 112   # 0x2b48
        ADDI48           R0, R0, 16376   # 0x2b4c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2b52
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b56
        BRA_PRED         0, L2bda   # 0x2b5a
L2b5e:  LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2b5e
        LD_LOCAL         R2, 100   # 0x2b62
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2b66
        SHLI             R2, R2, 16   # 0x2b6a
        SHRI             R3, R1, 16   # 0x2b6e
        C_OR             R3, R2   # 0x2b72
        C_AND            R1, R14   # 0x2b74
        ADD              R4, R1, R0, R0   # 0x2b76
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2b7a
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2b7e
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x2b82
        BRA_PRED         0, L2bc0   # 0x2b86
        LD_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2b8a
        C_SUB            R5, R0   # 0x2b8e
        ADDI             R5, R5, -2   # 0x2b90
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2b94
        LD_LOCAL         R3, 104   # 0x2b98
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2b9c
        LD_LOCAL         R4, 100   # 0x2ba0
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2ba4
        SHLI             R4, R4, 16   # 0x2ba8
        SHRI             R6, R3, 16   # 0x2bac
        C_OR             R4, R6   # 0x2bb0
        LD_LOCAL         R6, 108   # 0x2bb2
        C_AND            R3, R14   # 0x2bb6
        C_ADD            R0, R3   # 0x2bb8
        C_SHRI           R5, 8   # 0x2bba
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2bbc
L2bc0:  C_SHLI           R2, 8   # 0x2bc0
        OR               R0, R2, R1, R0   # 0x2bc2
        SHLI             R1, R0, 16   # 0x2bc6
        SRAI             R1, R1, 16   # 0x2bca
        SETP_LT_NP       P0, R0, R8, R1   # 0x2bce
        LD_LOCAL         R5, 104   # 0x2bd2
        BRA_PRED         0, L2b5e   # 0x2bd6
L2bda:  LD_LOCAL         R0, 112   # 0x2bda
        ADDI48           R0, R0, 16368   # 0x2bde
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2be4
        SETP_LT_NP       P0, R0, R15, R0   # 0x2be8
        BRA_PRED         0, L2c34   # 0x2bec
        LD_LOCAL         R4, 100   # 0x2bf0
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2bf4
        SHLI             R1, R1, 16   # 0x2bf8
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2bfc
        SHRI             R3, R2, 16   # 0x2c00
        C_OR             R1, R3   # 0x2c04
        C_AND            R2, R14   # 0x2c06
        C_ADD            R2, R0   # 0x2c08
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2c0a
        C_SUB            R3, R0   # 0x2c0e
        ADDI             R3, R3, -2   # 0x2c10
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2c14
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2c18
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2c1c
        SHLI             R2, R2, 16   # 0x2c20
        SHRI             R4, R1, 16   # 0x2c24
        C_OR             R2, R4   # 0x2c28
        C_AND            R1, R14   # 0x2c2a
        C_ADD            R0, R1   # 0x2c2c
        C_SHRI           R3, 8   # 0x2c2e
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 1   # 0x2c30
L2c34:  MOVI             R0, 0   # 0x2c34
        ADDI             R7, R7, -1   # 0x2c38
        BRA              L2dfe   # 0x2c3c
L2c40:  LD_LOCAL         R2, 120   # 0x2c40
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c44
        C_ADDI           R1, 1   # 0x2c48
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c4a
        LD_LOCAL         R8, 100   # 0x2c4e
L2c52:  ADDI             R1, R3, 1   # 0x2c52
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2c56
        MOVI48           R2, 4294967293   # 0x2c5a
        C_SUB            R2, R3   # 0x2c60
        SETP_LT_NP       P0, R0, R15, R3   # 0x2c62
        BRA_PRED         0, L2c8a   # 0x2c66
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2c6a
        SHLI             R3, R3, 16   # 0x2c6e
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2c72
        SHRI             R5, R4, 16   # 0x2c76
        C_OR             R3, R5   # 0x2c7a
        C_AND            R4, R14   # 0x2c7c
        C_ADD            R4, R1   # 0x2c7e
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2c80
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2c84
        C_BRA            L2c9a   # 0x2c88
L2c8a:  LD_LOCAL         R4, 120   # 0x2c8a
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2c8e
        C_ADDI           R3, 1   # 0x2c92
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2c94
        C_MOV            R4, R1   # 0x2c98
L2c9a:  ADDI             R3, R4, 1   # 0x2c9a
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2c9e
        SETP_LT_NP       P0, R0, R15, R4   # 0x2ca2
        BRA_PRED         0, L2cd4   # 0x2ca6
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2caa
        SHLI             R4, R4, 16   # 0x2cae
        LD_LOCAL         R5, 104   # 0x2cb2
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2cb6
        SHRI             R6, R5, 16   # 0x2cba
        C_OR             R4, R6   # 0x2cbe
        LD_LOCAL         R6, 108   # 0x2cc0
        C_AND            R5, R14   # 0x2cc4
        C_ADD            R3, R5   # 0x2cc6
        C_SHRI           R2, 8   # 0x2cc8
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2cca
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2cce
        C_BRA            L2ce2   # 0x2cd2
L2cd4:  LD_LOCAL         R4, 120   # 0x2cd4
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2cd8
        C_ADDI           R2, 1   # 0x2cdc
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2cde
L2ce2:  ST_LOCAL         R7, 116   # 0x2ce2
        ADDI             R4, R3, 1   # 0x2ce6
        ST_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2cea
        LD_LOCAL         R2, 112   # 0x2cee
        ADDI48           R2, R2, 16368   # 0x2cf2
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x2cf8
        SETP_LT_NP       P0, R0, R15, R3   # 0x2cfc
        BRA_PRED         0, L2d44   # 0x2d00
        LD_GLOBAL_IDX    R5, R10, R8, 0, 0   # 0x2d04
        SHLI             R5, R5, 16   # 0x2d08
        LD_LOCAL         R15, 104   # 0x2d0c
        LD_GLOBAL_IDX    R6, R10, R15, 0, 0   # 0x2d10
        SHRI             R7, R6, 16   # 0x2d14
        C_OR             R5, R7   # 0x2d18
        C_AND            R6, R14   # 0x2d1a
        C_ADD            R6, R3   # 0x2d1c
        C_SUB            R4, R3   # 0x2d1e
        ADDI             R4, R4, -2   # 0x2d20
        SZ_GLOBAL_ST_8   R4, R5, R6, 0, 0   # 0x2d24
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2d28
        LD_GLOBAL_IDX    R6, R10, R8, 0, 0   # 0x2d2c
        SHLI             R6, R6, 16   # 0x2d30
        SHRI             R7, R5, 16   # 0x2d34
        C_OR             R6, R7   # 0x2d38
        C_AND            R5, R14   # 0x2d3a
        C_ADD            R3, R5   # 0x2d3c
        C_SHRI           R4, 8   # 0x2d3e
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2d40
L2d44:  ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2d44
        MOVI             R1, 3   # 0x2d48
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2d4c
        LD_LOCAL         R0, 140   # 0x2d50
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d54
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2d58
        LD_LOCAL         R0, 144   # 0x2d5c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d60
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2d64
        C_MOV            R1, R10   # 0x2d68
        C_MOV            R2, R9   # 0x2d6a
        CALL             R14, 125472   # 0x2d6c
        MOVI             R14, 65535   # 0x2d70
        LD_LOCAL         R12, 124   # 0x2d74
        LD_LOCAL         R11, 136   # 0x2d78
        LD_LOCAL         R10, 128   # 0x2d7c
        LD_LOCAL         R9, 132   # 0x2d80
        MOVI             R0, 6   # 0x2d84
        MOVI             R13, 20   # 0x2d88
        MOVI             R15, 4094   # 0x2d8c
        MOVI48           R8, 4294967295   # 0x2d90
        LD_LOCAL         R7, 116   # 0x2d96
        LD_LOCAL         R6, 108   # 0x2d9a
        LD_LOCAL         R5, 104   # 0x2d9e
        C_BRA            L2dfe   # 0x2da2
L2da4:  LD_LOCAL         R2, 120   # 0x2da4
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2da8
        C_ADDI           R1, 1   # 0x2dac
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2dae
        MOVI             R14, 65535   # 0x2db2
        LD_LOCAL         R5, 104   # 0x2db6
        LD_LOCAL         R4, 100   # 0x2dba
L2dbe:  C_ADDI           R0, 1   # 0x2dbe
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2dc0
        LD_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x2dc4
        SHLI             R0, R0, 16   # 0x2dc8
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2dcc
        SHRI             R2, R1, 16   # 0x2dd0
        C_OR             R0, R2   # 0x2dd4
        ADDI48           R2, R9, 27296   # 0x2dd6
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2ddc
        C_AND            R1, R14   # 0x2de0
        LD_LOCAL         R3, 160   # 0x2de2
        C_ADD            R1, R3   # 0x2de6
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 2   # 0x2de8
        MOVI             R7, 0   # 0x2dec
        MOVI             R0, 1   # 0x2df0
        MOVI             R15, 4094   # 0x2df4
        MOVI48           R8, 4294967295   # 0x2df8
L2dfe:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2dfe
        BRA_PRED         0, L2e0e   # 0x2e02
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2e06
        BRA_PRED         4, L2e12   # 0x2e0a
L2e0e:  BRA              L27f0   # 0x2e0e
L2e12:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2e12
        BRA_PRED         0, L2e1e   # 0x2e16
        MOVI             R0, 0   # 0x2e1a
L2e1e:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e1e
        BRA_PRED         0, L2e3c   # 0x2e22
        C_BRA            L2e34   # 0x2e26
L2e28:  LD_LOCAL         R7, 116   # 0x2e28
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e2c
        BRA_PRED         0, L2e3c   # 0x2e30
L2e34:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2e34
        BRA_PRED         0, L2e4c   # 0x2e38
L2e3c:  LD_LOCAL         R0, 120   # 0x2e3c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2e40
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e44
        BRA_PRED         0, L1c24   # 0x2e48
L2e4c:  LD_LOCAL         R14, 164   # 0x2e4c
        C_RET            224   # 0x2e50
        MOVI             R15, 2   # 0x2e52
        LD_GLOBAL        R15, R15, 24   # 0x2e56
        SRD              R0, 3   # 0x2e5a
        C_ADD            R15, R0   # 0x2e5c
        ST_LOCAL         R14, 240   # 0x2e5e
        ST_LOCAL         R6, 244   # 0x2e62
        ST_LOCAL         R3, 192   # 0x2e66
        C_MOV            R7, R1   # 0x2e6a
        MOVI             R0, 7   # 0x2e6c
        LD_GLOBAL        R1, R15, 4   # 0x2e70
        ST_LOCAL         R1, 248   # 0x2e74
        MOVI             R1, 2   # 0x2e78
        LD_GLOBAL        R9, R1, 28   # 0x2e7c
        MOVI             R1, 24   # 0x2e80
        MOVI             R8, 0   # 0x2e84
        MOVI             R3, 519   # 0x2e88
L2e8c:  MADLO            R14, R0, R1, R2   # 0x2e8c
        ADDI             R6, R14, -168   # 0x2e90
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e94
        ADDI             R6, R14, -144   # 0x2e98
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2e9c
        ADDI             R6, R14, -120   # 0x2ea0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ea4
        ADDI             R6, R14, -96   # 0x2ea8
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eac
        ADDI             R6, R14, -72   # 0x2eb0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eb4
        ADDI             R6, R14, -48   # 0x2eb8
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ebc
        ADDI             R6, R14, -24   # 0x2ec0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ec4
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2ec8
        C_ADDI           R0, 8   # 0x2ecc
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2ece
        BRA_PRED         4, L2e8c   # 0x2ed2
        ADDI48           R1, R2, 27316   # 0x2ed6
        MOVI             R0, 1   # 0x2edc
        ST_LOCAL         R1, 260   # 0x2ee0
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2ee4
        SHLI             R0, R4, 16   # 0x2ee8
        ADD              R1, R0, R5, R0   # 0x2eec
        ADDI48           R3, R2, 27352   # 0x2ef0
        ST_LOCAL         R3, 232   # 0x2ef6
        ST_GLOBAL_IDX    R1, R7, R3, 0, 0   # 0x2efa
        OR               R3, R0, R5, R0   # 0x2efe
        ANDN             R1, R3, R1, R0   # 0x2f02
        ST_LOCAL         R5, 252   # 0x2f06
        C_AND            R0, R5   # 0x2f0a
        C_OR             R0, R1   # 0x2f0c
        SHRI             R0, R0, 31   # 0x2f0e
        ST_LOCAL         R4, 256   # 0x2f12
        SHRI             R1, R4, 16   # 0x2f16
        C_ADD            R0, R1   # 0x2f1a
        ADDI48           R1, R2, 27356   # 0x2f1c
        ST_LOCAL         R1, 236   # 0x2f22
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f26
        ADDI48           R0, R2, 27360   # 0x2f2a
        MOVI             R4, 0   # 0x2f30
        ST_LOCAL         R0, 228   # 0x2f34
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f38
        ADDI48           R0, R2, 23172   # 0x2f3c
        ST_LOCAL         R0, 276   # 0x2f42
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f46
        ADDI48           R0, R2, 27324   # 0x2f4a
        ST_LOCAL         R0, 196   # 0x2f50
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f54
        ADDI48           R0, R2, 27320   # 0x2f58
        ST_LOCAL         R0, 268   # 0x2f5e
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f62
        ADDI48           R0, R2, 27272   # 0x2f66
        ST_LOCAL         R0, 264   # 0x2f6c
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f70
        ADDI48           R0, R2, 27276   # 0x2f74
        ST_LOCAL         R0, 272   # 0x2f7a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f7e
        ADDI48           R0, R2, 27280   # 0x2f82
        ST_LOCAL         R0, 216   # 0x2f88
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f8c
        ADDI48           R0, R2, 27284   # 0x2f90
        ST_LOCAL         R0, 208   # 0x2f96
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f9a
        ADDI48           R0, R2, 27288   # 0x2f9e
        ST_LOCAL         R0, 212   # 0x2fa4
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fa8
        MOVI             R0, 105   # 0x2fac
        MOVI             R10, 32   # 0x2fb0
        MOVI             R11, 128   # 0x2fb4
        MOVI48           R12, 1090652232   # 0x2fb8
        MOVI             R3, 0   # 0x2fbe
        ST_LOCAL         R7, 172   # 0x2fc2
        ST_LOCAL         R2, 176   # 0x2fc6
        ST_LOCAL         R9, 188   # 0x2fca
L2fce:  ST_LOCAL         R3, 180   # 0x2fce
        MOVI48           R6, 2166136261   # 0x2fd2
        ANDI             R1, R0, 255   # 0x2fd8
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x2fdc
        MOVI             R13, 0   # 0x2fe0
        MOVI48           R7, 16777619   # 0x2fe4
        BRA_PRED         0, L303a   # 0x2fea
        ADDI             R1, R4, 1   # 0x2fee
L2ff2:  ADD              R14, R1, R13, R0   # 0x2ff2
        SUB              R3, R10, R14, R0   # 0x2ff6
        SHL              R3, R11, R3, R0   # 0x2ffa
        SHR              R5, R12, R14, R0   # 0x2ffe
        C_OR             R3, R5   # 0x3002
        ADDI             R5, R14, -32   # 0x3004
        SHR              R8, R11, R5, R0   # 0x3008
        SETP_LT_U_NPI    P0, R0, R14, 32   # 0x300c
        MOV_P            R8, 0, R3, R0, R0   # 0x3010
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x3014
        MOV_P            R8, 0, R12, R0, R0   # 0x3018
        SZ_GLOBAL_LD_U8  R3, R9, R14, 0, 0   # 0x301c
        ANDI             R0, R0, 255   # 0x3020
        C_XOR            R0, R6   # 0x3024
        MUL_LO           R6, R0, R7, R0   # 0x3026
        C_ADDI           R13, 1   # 0x302a
        ANDI             R0, R8, 1   # 0x302c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3030
        C_MOV            R0, R3   # 0x3034
        BRA_PRED         4, L2ff2   # 0x3036
L303a:  LD_LOCAL         R1, 172   # 0x303a
        C_MOV            R3, R9   # 0x303e
        C_MOV            R5, R13   # 0x3040
        ST_LOCAL         R4, 184   # 0x3042
        CALL             R14, 124891   # 0x3046
        MOVI             R15, 2   # 0x304a
        LD_GLOBAL        R15, R15, 24   # 0x304e
        SRD              R3, 3   # 0x3052
        C_ADD            R15, R3   # 0x3054
        MOVI48           R12, 1090652232   # 0x3056
        MOVI             R11, 128   # 0x305c
        MOVI             R10, 32   # 0x3060
        LD_LOCAL         R9, 188   # 0x3064
        LD_LOCAL         R2, 176   # 0x3068
        LD_LOCAL         R7, 172   # 0x306c
        MOVI             R0, 24   # 0x3070
        MADLO            R0, R1, R0, R2   # 0x3074
        LD_LOCAL         R3, 180   # 0x3078
        ADDI             R1, R3, 3   # 0x307c
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x3080
        MOVI             R1, 2   # 0x3084
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x3088
        LD_LOCAL         R0, 184   # 0x308c
        C_ADD            R0, R13   # 0x3090
        C_ADDI           R3, 1   # 0x3092
        ADDI             R4, R0, 1   # 0x3094
        SZ_GLOBAL_LD_U8  R0, R9, R4, 0, 0   # 0x3098
        SETP_EQ_NPI      P0, R0, R4, 40   # 0x309c
        BRA_PRED         4, L2fce   # 0x30a0
        MOVI             R0, 2   # 0x30a4
        LD_GLOBAL        R0, R0, 28   # 0x30a8
        LD_LOCAL         R1, 192   # 0x30ac
        C_SHLI           R1, 2   # 0x30b0
        ADDI48           R1, R1, 18604   # 0x30b2
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30b8
        ADDI48           R1, R2, 27344   # 0x30bc
        MOVI             R3, 0   # 0x30c2
        ST_GLOBAL_IDX    R3, R7, R1, 0, 0   # 0x30c6
        ADDI             R0, R0, 41   # 0x30ca
        SHLI             R1, R9, 16   # 0x30ce
        ADD              R4, R1, R0, R0   # 0x30d2
        ADDI48           R3, R2, 27304   # 0x30d6
        ST_GLOBAL_IDX    R4, R7, R3, 0, 0   # 0x30dc
        OR               R3, R1, R0, R0   # 0x30e0
        C_ANDN           R3, R4   # 0x30e4
        C_AND            R0, R1   # 0x30e6
        C_OR             R0, R3   # 0x30e8
        SHRI             R1, R9, 16   # 0x30ea
        SHRI             R0, R0, 31   # 0x30ee
        C_ADD            R0, R1   # 0x30f2
        ADDI48           R1, R2, 27308   # 0x30f4
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x30fa
        C_MOV            R1, R7   # 0x30fe
        CALL             R14, 125014   # 0x3100
        MOVI             R15, 2   # 0x3104
        LD_GLOBAL        R15, R15, 24   # 0x3108
        SRD              R3, 3   # 0x310c
        C_ADD            R15, R3   # 0x310e
        LD_LOCAL         R0, 176   # 0x3110
        ADDI48           R1, R0, 27340   # 0x3114
        LD_LOCAL         R0, 172   # 0x311a
        ST_LOCAL         R1, 184   # 0x311e
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3122
        LD_LOCAL         R1, 176   # 0x3126
        ADDI48           R2, R1, 27332   # 0x312a
        LD_LOCAL         R1, 172   # 0x3130
        ST_LOCAL         R2, 192   # 0x3134
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3138
        LD_LOCAL         R0, 176   # 0x313c
        ADDI48           R1, R0, 27336   # 0x3140
        LD_LOCAL         R0, 172   # 0x3146
        ST_LOCAL         R1, 188   # 0x314a
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x314e
        LD_LOCAL         R1, 176   # 0x3152
        ADDI48           R2, R1, 27328   # 0x3156
        ST_LOCAL         R2, 180   # 0x315c
        LD_LOCAL         R1, 172   # 0x3160
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3164
        LD_LOCAL         R1, 172   # 0x3168
        LD_LOCAL         R2, 176   # 0x316c
        CALL             R14, 124958   # 0x3170
        MOVI             R15, 2   # 0x3174
        LD_GLOBAL        R15, R15, 24   # 0x3178
        SRD              R3, 3   # 0x317c
        C_ADD            R15, R3   # 0x317e
        LD_LOCAL         R5, 180   # 0x3180
        LD_LOCAL         R6, 176   # 0x3184
        LD_LOCAL         R14, 172   # 0x3188
L318c:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x318c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3190
        BRA_PRED         0, L382e   # 0x3194
        LD_LOCAL         R1, 196   # 0x3198
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x319c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x31a0
        BRA_PRED         0, L382e   # 0x31a4
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x31a8
        BRA_PRED         4, L3200   # 0x31ac
        LD_LOCAL         R0, 184   # 0x31b0
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31b4
        LD_LOCAL         R1, 192   # 0x31b8
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x31bc
        LD_LOCAL         R0, 188   # 0x31c0
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31c4
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31c8
        C_MOV            R1, R14   # 0x31cc
        C_MOV            R2, R6   # 0x31ce
        CALL             R14, 124910   # 0x31d0
        MOVI             R15, 2   # 0x31d4
        LD_GLOBAL        R15, R15, 24   # 0x31d8
        SRD              R3, 3   # 0x31dc
        C_ADD            R15, R3   # 0x31de
        LD_LOCAL         R5, 180   # 0x31e0
        LD_LOCAL         R4, 192   # 0x31e4
        LD_LOCAL         R6, 176   # 0x31e8
        LD_LOCAL         R14, 172   # 0x31ec
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31f0
        SETP_NE_NPI      P0, R0, R0, 2   # 0x31f4
        BRA_PRED         4, L3218   # 0x31f8
        BRA              L3820   # 0x31fc
L3200:  LD_LOCAL         R1, 196   # 0x3200
        MOVI             R2, 1   # 0x3204
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3208
        LD_LOCAL         R4, 192   # 0x320c
        SETP_NE_NPI      P0, R0, R0, 2   # 0x3210
        BRA_PRED         0, L3820   # 0x3214
L3218:  LD_GLOBAL_IDX    R1, R14, R4, 0, 0   # 0x3218
        MOVI             R0, 24   # 0x321c
        MADLO            R0, R1, R0, R6   # 0x3220
        LD_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x3224
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x3228
        BRA_PRED         0, L324e   # 0x322c
        SETP_NE_NPI      P0, R0, R2, 3   # 0x3230
        BRA_PRED         0, L3820   # 0x3234
        LD_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x3238
        SHLI             R0, R7, 2   # 0x323c
        C_ADD            R0, R6   # 0x3240
        ADDI48           R0, R0, 20612   # 0x3242
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3248
        C_BRA            L32a6   # 0x324c
L324e:  LD_LOCAL         R2, 216   # 0x324e
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x3252
        MOVI             R2, 63   # 0x3256
        SETP_LT_NP       P0, R0, R2, R7   # 0x325a
        BRA_PRED         0, L3820   # 0x325e
        ADDI             R2, R7, 1   # 0x3262
        LD_LOCAL         R3, 216   # 0x3266
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x326a
        MOVI             R2, 3   # 0x326e
        ST_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x3272
        ST_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x3276
        SHLI             R0, R7, 2   # 0x327a
        ADD              R2, R6, R0, R0   # 0x327e
        ADDI48           R0, R2, 20356   # 0x3282
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3288
        ADDI48           R1, R2, 20612   # 0x328c
        MOVI48           R0, 4294967295   # 0x3292
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3298
        ADDI48           R1, R2, 20868   # 0x329c
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32a2
L32a6:  MOVI48           R1, 4294967295   # 0x32a6
        SETP_LT_NP       P0, R0, R1, R0   # 0x32ac
        BRA_PRED         0, L3820   # 0x32b0
        ST_LOCAL         R7, 220   # 0x32b4
        LD_LOCAL         R0, 184   # 0x32b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32bc
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32c0
        LD_LOCAL         R0, 188   # 0x32c4
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32c8
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x32cc
        C_MOV            R1, R14   # 0x32d0
        C_MOV            R2, R6   # 0x32d2
        CALL             R14, 124780   # 0x32d4
        MOVI             R15, 2   # 0x32d8
        LD_GLOBAL        R15, R15, 24   # 0x32dc
        SRD              R3, 3   # 0x32e0
        C_ADD            R15, R3   # 0x32e2
        LD_LOCAL         R10, 180   # 0x32e4
        LD_LOCAL         R14, 172   # 0x32e8
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32ec
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x32f0
        BRA_PRED         4, L3338   # 0x32f4
        LD_LOCAL         R0, 184   # 0x32f8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32fc
        LD_LOCAL         R1, 192   # 0x3300
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3304
        LD_LOCAL         R0, 188   # 0x3308
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x330c
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3310
        C_MOV            R1, R14   # 0x3314
        LD_LOCAL         R2, 176   # 0x3316
        CALL             R14, 124745   # 0x331a
        MOVI             R15, 2   # 0x331e
        LD_GLOBAL        R15, R15, 24   # 0x3322
        SRD              R3, 3   # 0x3326
        C_ADD            R15, R3   # 0x3328
        LD_LOCAL         R10, 180   # 0x332a
        LD_LOCAL         R14, 172   # 0x332e
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3332
        C_BRA            L3346   # 0x3336
L3338:  LD_LOCAL         R2, 196   # 0x3338
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x333c
        C_ADDI           R1, 1   # 0x3340
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3342
L3346:  LD_LOCAL         R1, 212   # 0x3346
        MOVI             R2, 1   # 0x334a
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x334e
        LD_LOCAL         R6, 176   # 0x3352
        ADDI48           R2, R6, 27296   # 0x3356
        MOVI             R1, 0   # 0x335c
        ST_LOCAL         R2, 200   # 0x3360
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3364
        ADDI48           R2, R6, 27292   # 0x3368
        ST_LOCAL         R2, 204   # 0x336e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3372
        LD_LOCAL         R1, 208   # 0x3376
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x337a
        ST_LOCAL         R1, 224   # 0x337e
        SETP_NE_NPI      P0, R0, R0, 3   # 0x3382
        LD_LOCAL         R1, 184   # 0x3386
        LD_LOCAL         R3, 192   # 0x338a
        LD_LOCAL         R2, 188   # 0x338e
        BRA_PRED         0, L3560   # 0x3392
L3396:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3396
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x339a
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x339e
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33a2
        C_MOV            R1, R14   # 0x33a6
        C_MOV            R2, R6   # 0x33a8
        CALL             R14, 124673   # 0x33aa
        MOVI             R15, 2   # 0x33ae
        LD_GLOBAL        R15, R15, 24   # 0x33b2
        SRD              R3, 3   # 0x33b6
        C_ADD            R15, R3   # 0x33b8
        LD_LOCAL         R10, 180   # 0x33ba
        LD_LOCAL         R14, 172   # 0x33be
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33c2
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x33c6
        BRA_PRED         4, L356a   # 0x33ca
        LD_LOCAL         R2, 204   # 0x33ce
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33d2
        ADDI             R1, R0, 1   # 0x33d6
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33da
        LD_LOCAL         R9, 192   # 0x33de
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x33e2
        MOVI             R2, 24   # 0x33e6
        LD_LOCAL         R6, 176   # 0x33ea
        MADLO            R7, R3, R2, R6   # 0x33ee
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x33f2
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x33f6
        C_MOV            R2, R6   # 0x33fa
        BRA_PRED         0, L3430   # 0x33fc
        SETP_NE_NPI      P0, R0, R4, 4   # 0x3400
        BRA_PRED         0, L341c   # 0x3404
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x3408
        LD_LOCAL         R6, 212   # 0x340c
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x3410
        SETP_NE_NP       P0, R0, R5, R6   # 0x3414
        BRA_PRED         4, L3430   # 0x3418
L341c:  LD_LOCAL         R5, 208   # 0x341c
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3420
        MOVI             R6, 256   # 0x3424
        SETP_LT_NP       P0, R0, R5, R6   # 0x3428
        BRA_PRED         0, L3440   # 0x342c
L3430:  LD_LOCAL         R3, 196   # 0x3430
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3434
        C_ADDI           R4, 1   # 0x3438
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x343a
        C_BRA            L3498   # 0x343e
L3440:  ADDI             R6, R5, 1   # 0x3440
        LD_LOCAL         R8, 208   # 0x3444
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x3448
        C_SHLI           R5, 4   # 0x344c
        C_ADD            R5, R2   # 0x344e
        ADDI48           R6, R5, 12292   # 0x3450
        ST_GLOBAL_IDX    R4, R14, R6, 0, 0   # 0x3456
        ADDI48           R4, R5, 12288   # 0x345a
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3460
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x3464
        ADDI48           R4, R5, 12296   # 0x3468
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x346e
        ADDI48           R3, R5, 12300   # 0x3472
        LD_GLOBAL_IDX    R4, R14, R7, 0, 20   # 0x3478
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x347c
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x3480
        MOVI             R3, 4   # 0x3484
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x3488
        LD_LOCAL         R3, 212   # 0x348c
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3490
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x3494
L3498:  LD_LOCAL         R3, 200   # 0x3498
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x349c
        SETP_LT_NP       P0, R0, R0, R3   # 0x34a0
        LD_LOCAL         R4, 188   # 0x34a4
        BRA_PRED         0, L34b4   # 0x34a8
        LD_LOCAL         R3, 200   # 0x34ac
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x34b0
L34b4:  MOVI             R1, 255   # 0x34b4
        SETP_LT_NP       P0, R0, R0, R1   # 0x34b8
        LD_LOCAL         R3, 184   # 0x34bc
        BRA_PRED         0, L34d2   # 0x34c0
        LD_LOCAL         R1, 196   # 0x34c4
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34c8
        C_ADDI           R0, 1   # 0x34cc
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34ce
L34d2:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34d2
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x34d6
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x34da
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34de
        C_MOV            R1, R14   # 0x34e2
        CALL             R14, 124516   # 0x34e4
        MOVI             R15, 2   # 0x34e8
        LD_GLOBAL        R15, R15, 24   # 0x34ec
        SRD              R3, 3   # 0x34f0
        C_ADD            R15, R3   # 0x34f2
        LD_LOCAL         R4, 188   # 0x34f4
        LD_LOCAL         R10, 180   # 0x34f8
        LD_LOCAL         R3, 192   # 0x34fc
        LD_LOCAL         R6, 176   # 0x3500
        LD_LOCAL         R14, 172   # 0x3504
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3508
        SETP_NE_NPI      P0, R0, R0, 14   # 0x350c
        LD_LOCAL         R1, 184   # 0x3510
        BRA_PRED         0, L3560   # 0x3514
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3518
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x351c
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x3520
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3524
        C_MOV            R1, R14   # 0x3528
        C_MOV            R2, R6   # 0x352a
        CALL             R14, 124480   # 0x352c
        MOVI             R15, 2   # 0x3530
        LD_GLOBAL        R15, R15, 24   # 0x3534
        SRD              R3, 3   # 0x3538
        C_ADD            R15, R3   # 0x353a
        LD_LOCAL         R2, 188   # 0x353c
        LD_LOCAL         R10, 180   # 0x3540
        LD_LOCAL         R3, 192   # 0x3544
        LD_LOCAL         R6, 176   # 0x3548
        LD_LOCAL         R14, 172   # 0x354c
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3550
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x3554
        LD_LOCAL         R1, 184   # 0x3558
        BRA_PRED         0, L3396   # 0x355c
L3560:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x3560
        BRA_PRED         4, L35c2   # 0x3564
        C_BRA            L3588   # 0x3568
L356a:  LD_LOCAL         R2, 196   # 0x356a
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x356e
        C_ADDI           R1, 1   # 0x3572
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3574
        LD_LOCAL         R6, 176   # 0x3578
        LD_LOCAL         R3, 192   # 0x357c
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x3580
        BRA_PRED         4, L35c2   # 0x3584
L3588:  LD_LOCAL         R0, 188   # 0x3588
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x358c
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3590
        LD_LOCAL         R0, 184   # 0x3594
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3598
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x359c
        C_MOV            R1, R14   # 0x35a0
        C_MOV            R2, R6   # 0x35a2
        CALL             R14, 124420   # 0x35a4
        MOVI             R15, 2   # 0x35a8
        LD_GLOBAL        R15, R15, 24   # 0x35ac
        SRD              R3, 3   # 0x35b0
        C_ADD            R15, R3   # 0x35b2
        LD_LOCAL         R10, 180   # 0x35b4
        LD_LOCAL         R6, 176   # 0x35b8
        LD_LOCAL         R14, 172   # 0x35bc
        C_BRA            L35d0   # 0x35c0
L35c2:  LD_LOCAL         R1, 196   # 0x35c2
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35c6
        C_ADDI           R0, 1   # 0x35ca
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35cc
L35d0:  LD_LOCAL         R5, 228   # 0x35d0
        LD_LOCAL         R7, 232   # 0x35d4
        LD_LOCAL         R8, 236   # 0x35d8
        MOVI             R9, 65535   # 0x35dc
        LD_LOCAL         R0, 220   # 0x35e0
        C_SHLI           R0, 2   # 0x35e4
        C_ADD            R0, R6   # 0x35e6
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x35e8
        ADDI48           R2, R0, 20612   # 0x35ec
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x35f2
        LD_LOCAL         R1, 204   # 0x35f6
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x35fa
        ADDI48           R0, R0, 20868   # 0x35fe
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3604
        LD_GLOBAL_IDX    R3, R14, R5, 0, 0   # 0x3608
        MOVI             R0, 4093   # 0x360c
        SETP_LT_NP       P0, R0, R0, R3   # 0x3610
        BRA_PRED         0, L3820   # 0x3614
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x3618
        SHLI             R0, R0, 16   # 0x361c
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x3620
        SHRI             R2, R1, 16   # 0x3624
        C_OR             R0, R2   # 0x3628
        C_AND            R1, R9   # 0x362a
        C_ADD            R1, R3   # 0x362c
        MOVI             R2, 12   # 0x362e
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x3632
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3636
        ADDI             R0, R1, 1   # 0x363a
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x363e
        MOVI             R2, 4094   # 0x3642
        SETP_LT_NP       P0, R0, R2, R1   # 0x3646
        BRA_PRED         0, L3676   # 0x364a
        LD_GLOBAL_IDX    R1, R14, R8, 0, 0   # 0x364e
        SHLI             R1, R1, 16   # 0x3652
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x3656
        SHRI             R4, R2, 16   # 0x365a
        C_OR             R1, R4   # 0x365e
        C_AND            R2, R9   # 0x3660
        C_ADD            R0, R2   # 0x3662
        LD_LOCAL         R2, 204   # 0x3664
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3668
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x366c
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3670
        C_BRA            L3684   # 0x3674
L3676:  LD_LOCAL         R2, 196   # 0x3676
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x367a
        C_ADDI           R1, 1   # 0x367e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3680
L3684:  ADDI             R1, R0, 1   # 0x3684
        ST_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3688
        MOVI             R2, 4094   # 0x368c
        SETP_LT_NP       P0, R0, R2, R0   # 0x3690
        BRA_PRED         0, L36bc   # 0x3694
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x3698
        SHLI             R0, R0, 16   # 0x369c
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x36a0
        SHRI             R4, R2, 16   # 0x36a4
        C_OR             R0, R4   # 0x36a8
        C_AND            R2, R9   # 0x36aa
        C_ADD            R1, R2   # 0x36ac
        MOVI             R2, 0   # 0x36ae
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x36b2
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36b6
        C_BRA            L36ca   # 0x36ba
L36bc:  LD_LOCAL         R2, 196   # 0x36bc
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36c0
        C_ADDI           R0, 1   # 0x36c4
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36c6
L36ca:  ADDI             R0, R1, 1   # 0x36ca
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x36ce
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x36d2
        SETP_NE_NPI      P0, R0, R0, 12   # 0x36d6
        BRA_PRED         0, L3820   # 0x36da
        LD_LOCAL         R0, 212   # 0x36de
        MOVI             R1, 1   # 0x36e2
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36e6
        C_MOV            R1, R14   # 0x36ea
        C_MOV            R2, R6   # 0x36ec
        CALL             R14, 127534   # 0x36ee
        MOVI             R15, 2   # 0x36f2
        LD_GLOBAL        R15, R15, 24   # 0x36f6
        SRD              R3, 3   # 0x36fa
        C_ADD            R15, R3   # 0x36fc
        LD_LOCAL         R5, 180   # 0x36fe
        LD_LOCAL         R6, 176   # 0x3702
        LD_LOCAL         R14, 172   # 0x3706
        LD_LOCAL         R0, 208   # 0x370a
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x370e
        LD_LOCAL         R8, 224   # 0x3712
        SETP_LE_NP       P0, R0, R1, R8   # 0x3716
        MOVI             R7, 24   # 0x371a
        BRA_PRED         0, L3810   # 0x371e
        SUB              R0, R1, R8, R0   # 0x3722
        C_ANDI           R0, 1   # 0x3726
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3728
        C_MOV            R0, R1   # 0x372c
        BRA_PRED         4, L3774   # 0x372e
        ADDI             R0, R1, -1   # 0x3732
        SHLI             R2, R0, 4   # 0x3736
        C_ADD            R2, R6   # 0x373a
        ADDI48           R3, R2, 12288   # 0x373c
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3742
        MADLO            R3, R3, R7, R6   # 0x3746
        ADDI48           R4, R2, 12292   # 0x374a
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3750
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x3754
        ADDI48           R4, R2, 12296   # 0x3758
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x375e
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x3762
        ADDI48           R2, R2, 12300   # 0x3766
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x376c
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x3770
L3774:  ADDI             R2, R8, 1   # 0x3774
        SETP_EQ_NP       P0, R0, R1, R2   # 0x3778
        BRA_PRED         0, L3808   # 0x377c
L3780:  SHLI             R1, R0, 4   # 0x3780
        C_ADD            R1, R6   # 0x3784
        ADDI48           R2, R1, 12272   # 0x3786
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x378c
        MADLO            R2, R2, R7, R6   # 0x3790
        ADDI48           R3, R1, 12276   # 0x3794
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x379a
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x379e
        ADDI48           R3, R1, 12280   # 0x37a2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37a8
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37ac
        ADDI48           R1, R1, 12284   # 0x37b0
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37b6
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37ba
        ADDI             R0, R0, -2   # 0x37be
        SHLI             R1, R0, 4   # 0x37c2
        C_ADD            R1, R6   # 0x37c6
        ADDI48           R2, R1, 12288   # 0x37c8
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37ce
        MADLO            R2, R2, R7, R6   # 0x37d2
        ADDI48           R3, R1, 12292   # 0x37d6
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37dc
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37e0
        ADDI48           R3, R1, 12296   # 0x37e4
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37ea
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37ee
        ADDI48           R1, R1, 12300   # 0x37f2
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37f8
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37fc
        SETP_LT_NP       P0, R0, R8, R0   # 0x3800
        BRA_PRED         0, L3780   # 0x3804
L3808:  LD_LOCAL         R0, 208   # 0x3808
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x380c
L3810:  LD_LOCAL         R0, 212   # 0x3810
        MOVI             R1, 0   # 0x3814
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3818
        BRA              L318c   # 0x381c
L3820:  LD_LOCAL         R1, 196   # 0x3820
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3824
        C_ADDI           R0, 1   # 0x3828
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x382a
L382e:  LD_LOCAL         R0, 276   # 0x382e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3832
        SETP_LT_NPI      P0, R0, R0, 1   # 0x3836
        LD_LOCAL         R8, 252   # 0x383a
        LD_LOCAL         R9, 256   # 0x383e
        BRA_PRED         0, L38c2   # 0x3842
        MOVI             R1, 0   # 0x3846
        MOVI             R2, 4094   # 0x384a
L384e:  SHLI             R3, R1, 2   # 0x384e
        C_ADD            R3, R6   # 0x3852
        ADDI48           R3, R3, 21124   # 0x3854
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x385a
        SETP_LT_NP       P0, R0, R2, R3   # 0x385e
        BRA_PRED         0, L38c2   # 0x3862
        ADD              R4, R8, R3, R0   # 0x3866
        SZ_GLOBAL_LD_U8  R3, R9, R4, 0, 1   # 0x386a
        SZ_GLOBAL_LD_U8  R4, R9, R4, 0, 0   # 0x386e
        LD_LOCAL         R5, 216   # 0x3872
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3876
        SETP_LE_NP       P0, R0, R5, R4   # 0x387a
        BRA_PRED         0, L38aa   # 0x387e
        C_SHLI           R4, 2   # 0x3882
        C_ADD            R4, R6   # 0x3884
        ADDI48           R5, R4, 20612   # 0x3886
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x388c
        SETP_LT_NPI      P0, R0, R5, 0   # 0x3890
        BRA_PRED         0, L38aa   # 0x3894
        ADDI48           R4, R4, 20868   # 0x3898
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x389e
        SETP_EQ_NP       P0, R0, R4, R3   # 0x38a2
        BRA_PRED         0, L38b8   # 0x38a6
L38aa:  LD_LOCAL         R4, 196   # 0x38aa
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38ae
        C_ADDI           R3, 1   # 0x38b2
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38b4
L38b8:  C_ADDI           R1, 1   # 0x38b8
        SETP_NE_NP       P0, R0, R0, R1   # 0x38ba
        BRA_PRED         0, L384e   # 0x38be
L38c2:  LD_LOCAL         R0, 228   # 0x38c2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38c6
        MOVI             R2, 4096   # 0x38ca
        SETP_LT_NP       P0, R0, R0, R2   # 0x38ce
        MOV_P            R2, 0, R0, R0, R0   # 0x38d2
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38d6
        BRA_PRED         0, L38f6   # 0x38da
        ANDI             R1, R2, 3   # 0x38de
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38e2
        BRA_PRED         4, L38fe   # 0x38e6
        MOVI48           R3, 2166136261   # 0x38ea
        MOVI             R2, 0   # 0x38f0
        C_BRA            L394e   # 0x38f4
L38f6:  MOVI48           R3, 2166136261   # 0x38f6
        C_BRA            L3976   # 0x38fc
L38fe:  MOVI             R3, 8188   # 0x38fe
        AND              R4, R2, R3, R0   # 0x3902
        MOVI48           R3, 2166136261   # 0x3906
        MOVI             R2, 0   # 0x390c
        MOVI48           R5, 16777619   # 0x3910
L3916:  ADD              R6, R2, R8, R0   # 0x3916
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x391a
        C_XOR            R3, R7   # 0x391e
        ADDI             R7, R6, 1   # 0x3920
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3924
        C_MUL_LO         R3, R5   # 0x3928
        C_XOR            R3, R7   # 0x392a
        C_MUL_LO         R3, R5   # 0x392c
        ADDI             R7, R6, 2   # 0x392e
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3932
        C_XOR            R3, R7   # 0x3936
        C_ADDI           R6, 3   # 0x3938
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x393a
        C_MUL_LO         R3, R5   # 0x393e
        C_XOR            R3, R6   # 0x3940
        C_MUL_LO         R3, R5   # 0x3942
        C_ADDI           R2, 4   # 0x3944
        SETP_EQ_NP       P0, R0, R4, R2   # 0x3946
        BRA_PRED         4, L3916   # 0x394a
L394e:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x394e
        BRA_PRED         0, L3976   # 0x3952
        MOVI48           R4, 16777619   # 0x3956
L395c:  ADD              R5, R8, R2, R0   # 0x395c
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x3960
        C_XOR            R3, R5   # 0x3964
        C_MUL_LO         R3, R4   # 0x3966
        C_ADDI           R2, 1   # 0x3968
        ADDI             R1, R1, -1   # 0x396a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x396e
        BRA_PRED         0, L395c   # 0x3972
L3976:  LD_LOCAL         R1, 244   # 0x3976
        LD_LOCAL         R2, 248   # 0x397a
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x397e
        LD_LOCAL         R0, 268   # 0x3982
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3986
        ST_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x398a
        LD_LOCAL         R0, 272   # 0x398e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3992
        ST_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x3996
        LD_LOCAL         R0, 196   # 0x399a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x399e
        ST_GLOBAL_IDX    R3, R1, R2, 0, 16   # 0x39a2
        ST_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x39a6
        LD_LOCAL         R0, 216   # 0x39aa
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39ae
        ST_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x39b2
        LD_LOCAL         R0, 260   # 0x39b6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39ba
        ST_GLOBAL_IDX    R0, R1, R2, 0, 24   # 0x39be
        LD_LOCAL         R0, 264   # 0x39c2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39c6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x39ca
        LD_LOCAL         R14, 240   # 0x39ce
        C_RET            224   # 0x39d2
        MOVI             R15, 2   # 0x39d4
        LD_GLOBAL        R15, R15, 24   # 0x39d8
        SRD              R14, 3   # 0x39dc
        C_ADD            R15, R14   # 0x39de
        SRD              R8, 0   # 0x39e0
        SHLI             R0, R8, 15   # 0x39e2
        MOVI             R5, 2   # 0x39e6
        LD_GLOBAL        R2, R5, 52   # 0x39ea
        LD_GLOBAL        R1, R5, 48   # 0x39ee
        LD_GLOBAL        R9, R5, 44   # 0x39f2
        LD_GLOBAL        R6, R5, 40   # 0x39f6
        LD_GLOBAL        R3, R5, 36   # 0x39fa
        LD_GLOBAL        R4, R5, 32   # 0x39fe
        LD_GLOBAL        R11, R5, 56   # 0x3a02
        MUL_LO           R5, R8, R11, R0   # 0x3a06
        SHLI             R10, R5, 3   # 0x3a0a
        ST_LOCAL         R5, 284   # 0x3a0e
        SHLI             R5, R5, 12   # 0x3a12
        SETP_LT_NPI      P0, R0, R11, 1   # 0x3a16
        C_ADD            R2, R0   # 0x3a1a
        C_ADD            R5, R3   # 0x3a1c
        ST_LOCAL         R6, 280   # 0x3a1e
        ST_LOCAL         R1, 288   # 0x3a22
        ST_LOCAL         R4, 292   # 0x3a26
        ST_LOCAL         R8, 324   # 0x3a2a
        ST_LOCAL         R2, 296   # 0x3a2e
        ST_LOCAL         R5, 320   # 0x3a32
        ST_LOCAL         R9, 332   # 0x3a36
        ST_LOCAL         R10, 336   # 0x3a3a
        BRA_PRED         0, L3a9e   # 0x3a3e
        SHLI             R0, R10, 2   # 0x3a42
        C_ADD            R0, R9   # 0x3a46
        ST_GLOBAL        R0, R15, 4   # 0x3a48
        SRAI             R0, R8, 31   # 0x3a4c
        SHRI             R0, R0, 29   # 0x3a50
        C_ADD            R0, R8   # 0x3a54
        ANDI             R0, R0, -8   # 0x3a56
        SUB              R3, R8, R0, R0   # 0x3a5a
        LD_LOCAL         R5, 320   # 0x3a5e
        LD_LOCAL         R6, 280   # 0x3a62
        ST_LOCAL         R11, 300   # 0x3a66
        CALL             R14, 129522   # 0x3a6a
        MOVI             R15, 2   # 0x3a6e
        LD_GLOBAL        R15, R15, 24   # 0x3a72
        SRD              R3, 3   # 0x3a76
        C_ADD            R15, R3   # 0x3a78
        LD_LOCAL         R11, 300   # 0x3a7a
        LD_LOCAL         R10, 336   # 0x3a7e
        LD_LOCAL         R9, 332   # 0x3a82
        LD_LOCAL         R5, 320   # 0x3a86
        LD_LOCAL         R2, 296   # 0x3a8a
        LD_LOCAL         R8, 324   # 0x3a8e
        LD_LOCAL         R4, 292   # 0x3a92
        LD_LOCAL         R1, 288   # 0x3a96
        LD_LOCAL         R6, 280   # 0x3a9a
L3a9e:  SETP_LT_NPI      P0, R0, R11, 2   # 0x3a9e
        BRA_PRED         0, L3c0e   # 0x3aa2
        MOVI             R7, 1   # 0x3aa6
        ADDI             R0, R11, -1   # 0x3aaa
        ANDI             R3, R0, 1   # 0x3aae
        ST_LOCAL         R3, 340   # 0x3ab2
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x3ab6
        BRA_PRED         0, L3bc2   # 0x3aba
        LD_LOCAL         R6, 284   # 0x3abe
        C_SHLI           R6, 5   # 0x3ac2
        LD_LOCAL         R3, 332   # 0x3ac4
        C_ADD            R3, R6   # 0x3ac8
        MOVI             R9, 16   # 0x3aca
        MOVI             R10, 0   # 0x3ace
        ANDI             R0, R0, -2   # 0x3ad2
        C_NEG            R0, R0   # 0x3ad6
        ST_LOCAL         R0, 328   # 0x3ad8
        ADDI             R3, R3, 64   # 0x3adc
L3ae0:  ST_LOCAL         R3, 284   # 0x3ae0
        ST_LOCAL         R10, 308   # 0x3ae4
        ST_LOCAL         R9, 304   # 0x3ae8
        ST_LOCAL         R7, 300   # 0x3aec
        ADDI             R0, R3, -32   # 0x3af0
        ST_GLOBAL        R0, R15, 4   # 0x3af4
        ADD              R3, R8, R7, R0   # 0x3af8
        ST_LOCAL         R3, 316   # 0x3afc
        SRAI             R0, R3, 31   # 0x3b00
        SHRI             R0, R0, 29   # 0x3b04
        C_ADD            R0, R3   # 0x3b08
        ANDI             R0, R0, -8   # 0x3b0a
        C_SUB            R3, R0   # 0x3b0e
        ADD              R0, R5, R10, R0   # 0x3b10
        ST_LOCAL         R0, 312   # 0x3b14
        ADDI48           R5, R0, 4096   # 0x3b18
        LD_LOCAL         R6, 280   # 0x3b1e
        CALL             R14, 129430   # 0x3b22
        MOVI             R15, 2   # 0x3b26
        LD_GLOBAL        R15, R15, 24   # 0x3b2a
        SRD              R3, 3   # 0x3b2e
        C_ADD            R15, R3   # 0x3b30
        LD_LOCAL         R0, 316   # 0x3b32
        C_ADDI           R0, 1   # 0x3b36
        SRAI             R1, R0, 31   # 0x3b38
        SHRI             R1, R1, 29   # 0x3b3c
        C_ADD            R1, R0   # 0x3b40
        ANDI             R1, R1, -8   # 0x3b42
        SUB              R3, R0, R1, R0   # 0x3b46
        LD_LOCAL         R0, 312   # 0x3b4a
        ADDI48           R5, R0, 8192   # 0x3b4e
        LD_LOCAL         R0, 284   # 0x3b54
        ST_GLOBAL        R0, R15, 4   # 0x3b58
        LD_LOCAL         R1, 288   # 0x3b5c
        LD_LOCAL         R2, 296   # 0x3b60
        LD_LOCAL         R4, 292   # 0x3b64
        LD_LOCAL         R6, 280   # 0x3b68
        CALL             R14, 129393   # 0x3b6c
        MOVI             R15, 2   # 0x3b70
        LD_GLOBAL        R15, R15, 24   # 0x3b74
        SRD              R3, 3   # 0x3b78
        C_ADD            R15, R3   # 0x3b7a
        LD_LOCAL         R3, 284   # 0x3b7c
        LD_LOCAL         R10, 308   # 0x3b80
        LD_LOCAL         R9, 304   # 0x3b84
        LD_LOCAL         R7, 300   # 0x3b88
        LD_LOCAL         R5, 320   # 0x3b8c
        LD_LOCAL         R2, 296   # 0x3b90
        LD_LOCAL         R8, 324   # 0x3b94
        LD_LOCAL         R4, 292   # 0x3b98
        LD_LOCAL         R1, 288   # 0x3b9c
        LD_LOCAL         R6, 280   # 0x3ba0
        ADDI48           R10, R10, 8192   # 0x3ba4
        ADDI             R9, R9, 16   # 0x3baa
        ADDI             R3, R3, 64   # 0x3bae
        C_ADDI           R7, 2   # 0x3bb2
        LD_LOCAL         R0, 328   # 0x3bb4
        C_ADD            R0, R7   # 0x3bb8
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3bba
        BRA_PRED         0, L3ae0   # 0x3bbe
L3bc2:  LD_LOCAL         R0, 340   # 0x3bc2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3bc6
        LD_LOCAL         R0, 332   # 0x3bca
        LD_LOCAL         R3, 336   # 0x3bce
        BRA_PRED         0, L3c0e   # 0x3bd2
        C_SHLI           R3, 2   # 0x3bd6
        C_ADD            R0, R3   # 0x3bd8
        SHLI             R3, R7, 5   # 0x3bda
        C_ADD            R0, R3   # 0x3bde
        ST_GLOBAL        R0, R15, 4   # 0x3be0
        ADD              R0, R7, R8, R0   # 0x3be4
        SRAI             R3, R0, 31   # 0x3be8
        SHRI             R3, R3, 29   # 0x3bec
        C_ADD            R3, R0   # 0x3bf0
        ANDI             R3, R3, -8   # 0x3bf2
        SUB              R3, R0, R3, R0   # 0x3bf6
        C_SHLI           R7, 12   # 0x3bfa
        C_ADD            R5, R7   # 0x3bfc
        CALL             R14, 129320   # 0x3bfe
        MOVI             R15, 2   # 0x3c02
        LD_GLOBAL        R15, R15, 24   # 0x3c06
        SRD              R3, 3   # 0x3c0a
        C_ADD            R15, R3   # 0x3c0c
L3c0e:  C_EXIT           0   # 0x3c0e

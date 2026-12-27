# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x39e2.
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
        ADDI48           R9, R2, 27344   # 0x01ce
        LD_GLOBAL_IDX    R13, R1, R9, 0, 0   # 0x01d4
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
        BRA_PRED         4, L0478   # 0x02d0
        MOVI             R6, 93   # 0x02d4
        SETP_LT_NP       P0, R0, R6, R7   # 0x02d8
        BRA_PRED         0, L04b2   # 0x02dc
        MOVI             R6, 59   # 0x02e0
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e4
        BRA_PRED         4, L0538   # 0x02e8
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02ec
        BRA_PRED         0, L05ca   # 0x02f0
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f4
        BRA_PRED         0, L05a4   # 0x02f8
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x02fc
        BRA_PRED         4, L05e4   # 0x0300
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0304
        BRA_PRED         0, L061a   # 0x0308
        MOVI             R3, 29   # 0x030c
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0310
        BRA_PRED         0, L05e4   # 0x0314
        MOVI             R3, 32   # 0x0318
        BRA              L061e   # 0x031c
L0320:  MOVI             R3, 0   # 0x0320
        BRA              L0620   # 0x0324
L0328:  ST_LOCAL         R9, 24   # 0x0328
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
        LD_LOCAL         R9, 24   # 0x03d8
        BRA              L0620   # 0x03dc
L03e0:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03e0
        BRA_PRED         0, L0446   # 0x03e4
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e8
        ANDI             R0, R0, 223   # 0x03ec
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03f0
        BRA_PRED         0, L0446   # 0x03f4
        MOVI             R6, 0   # 0x03f8
        C_ADDI           R13, 1   # 0x03fc
        MOVI             R4, 9   # 0x03fe
L0402:  C_ADDI           R13, 1   # 0x0402
        ADD              R0, R10, R13, R0   # 0x0404
        SZ_GLOBAL_LD_S8  R0, R3, R0, 0, 0   # 0x0408
        ORI              R7, R0, 32   # 0x040c
        SHLI             R15, R6, 4   # 0x0410
        ADD              R8, R15, R7, R0   # 0x0414
        ADDI             R8, R8, -87   # 0x0418
        ADDI             R7, R7, -97   # 0x041c
        SETP_LT_U_NPI    P0, R0, R7, 6   # 0x0420
        MOV_P            R6, 0, R8, R0, R0   # 0x0424
        ADDI             R7, R0, -48   # 0x0428
        SETP_LT_U_NP     P1, R0, R4, R7   # 0x042c
        OR               R0, R7, R15, R0   # 0x0430
        MOV_P            R0, 1, R6, R0, R0   # 0x0434
        SETP_LT_U_NPI    P1, R0, R7, 10   # 0x0438
        POR              P0, 1, 0   # 0x043c
        C_MOV            R6, R0   # 0x043e
        BRA_PRED         0, L0402   # 0x0440
        C_BRA            L0470   # 0x0444
L0446:  MOVI             R0, 0   # 0x0446
        ADDI             R7, R6, -48   # 0x044a
        MOVI             R4, 10   # 0x044e
        MOVI             R6, 9   # 0x0452
L0456:  MADLO            R0, R0, R4, R7   # 0x0456
        C_ADDI           R13, 1   # 0x045a
        ADD              R7, R10, R13, R0   # 0x045c
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x0460
        ADDI             R7, R7, -48   # 0x0464
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0468
        BRA_PRED         4, L0456   # 0x046c
L0470:  MOVI             R3, 1   # 0x0470
        BRA              L0620   # 0x0474
L0478:  MOVI             R6, 40   # 0x0478
        SETP_LT_NP       P0, R0, R6, R7   # 0x047c
        BRA_PRED         4, L04e0   # 0x0480
        MOVI             R5, 42   # 0x0484
        SETP_LT_NP       P0, R0, R5, R7   # 0x0488
        BRA_PRED         4, L0520   # 0x048c
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x0490
        BRA_PRED         0, L059c   # 0x0494
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x0498
        BRA_PRED         0, L0594   # 0x049c
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04a0
        BRA_PRED         4, L05e4   # 0x04a4
        MOVI             R3, 34   # 0x04a8
        C_MOV            R13, R4   # 0x04ac
        BRA              L0620   # 0x04ae
L04b2:  MOVI             R6, 123   # 0x04b2
        SETP_LT_NP       P0, R0, R6, R7   # 0x04b6
        BRA_PRED         4, L0550   # 0x04ba
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04be
        BRA_PRED         0, L05e8   # 0x04c2
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04c6
        BRA_PRED         0, L05ba   # 0x04ca
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04ce
        BRA_PRED         4, L05e4   # 0x04d2
        MOVI             R3, 18   # 0x04d6
        C_MOV            R13, R4   # 0x04da
        BRA              L0620   # 0x04dc
L04e0:  MOVI             R6, 37   # 0x04e0
        SETP_LT_NP       P0, R0, R6, R7   # 0x04e4
        BRA_PRED         0, L0506   # 0x04e8
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x04ec
        BRA_PRED         0, L0568   # 0x04f0
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x04f4
        BRA_PRED         4, L05e4   # 0x04f8
        MOVI             R3, 37   # 0x04fc
        C_MOV            R13, R4   # 0x0500
        BRA              L0620   # 0x0502
L0506:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x0506
        BRA_PRED         0, L057e   # 0x050a
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x050e
        BRA_PRED         4, L05e4   # 0x0512
        MOVI             R3, 10   # 0x0516
        C_MOV            R13, R4   # 0x051a
        BRA              L0620   # 0x051c
L0520:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x0520
        BRA_PRED         0, L05c2   # 0x0524
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x0528
        BRA_PRED         4, L05e4   # 0x052c
        MOVI             R3, 35   # 0x0530
        C_MOV            R13, R4   # 0x0534
        C_BRA            L0620   # 0x0536
L0538:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x0538
        BRA_PRED         0, L0604   # 0x053c
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x0540
        BRA_PRED         4, L05e4   # 0x0544
        MOVI             R3, 15   # 0x0548
        C_MOV            R13, R4   # 0x054c
        C_BRA            L0620   # 0x054e
L0550:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0550
        BRA_PRED         0, L060c   # 0x0554
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x0558
        BRA_PRED         4, L05e4   # 0x055c
        MOVI             R3, 12   # 0x0560
        C_MOV            R13, R4   # 0x0564
        C_BRA            L0620   # 0x0566
L0568:  ADDI             R3, R13, 2   # 0x0568
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x056c
        MOV_P            R4, 0, R3, R0, R0   # 0x0570
        MOVI             R5, 26   # 0x0574
        MOVI             R3, 17   # 0x0578
        C_BRA            L05fc   # 0x057c
L057e:  ADDI             R3, R13, 2   # 0x057e
        SETP_EQ_NPI      P0, R0, R5, 38   # 0x0582
        MOV_P            R4, 0, R3, R0, R0   # 0x0586
        MOVI             R5, 21   # 0x058a
        MOVI             R3, 24   # 0x058e
        C_BRA            L05fc   # 0x0592
L0594:  MOVI             R3, 14   # 0x0594
        C_MOV            R13, R4   # 0x0598
        C_BRA            L0620   # 0x059a
L059c:  MOVI             R3, 33   # 0x059c
        C_MOV            R13, R4   # 0x05a0
        C_BRA            L0620   # 0x05a2
L05a4:  ADDI             R3, R13, 2   # 0x05a4
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x05a8
        MOV_P            R4, 0, R3, R0, R0   # 0x05ac
        MOVI             R5, 25   # 0x05b0
        MOVI             R3, 16   # 0x05b4
        C_BRA            L05fc   # 0x05b8
L05ba:  MOVI             R3, 13   # 0x05ba
        C_MOV            R13, R4   # 0x05be
        C_BRA            L0620   # 0x05c0
L05c2:  MOVI             R3, 11   # 0x05c2
        C_MOV            R13, R4   # 0x05c6
        C_BRA            L0620   # 0x05c8
L05ca:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x05ca
        BRA_PRED         0, L0614   # 0x05ce
        MOVI             R3, 27   # 0x05d2
        SETP_NE_NPI      P0, R0, R5, 60   # 0x05d6
        BRA_PRED         0, L05e4   # 0x05da
        MOVI             R3, 31   # 0x05de
        C_BRA            L061e   # 0x05e2
L05e4:  C_MOV            R13, R4   # 0x05e4
        C_BRA            L0620   # 0x05e6
L05e8:  ADDI             R3, R13, 2   # 0x05e8
        SETP_EQ_NPI      P0, R0, R5, 124   # 0x05ec
        MOV_P            R4, 0, R3, R0, R0   # 0x05f0
        MOVI             R5, 20   # 0x05f4
        MOVI             R3, 22   # 0x05f8
L05fc:  MOV_P            R3, 0, R5, R0, R0   # 0x05fc
        C_MOV            R13, R4   # 0x0600
        C_BRA            L0620   # 0x0602
L0604:  MOVI             R3, 36   # 0x0604
        C_MOV            R13, R4   # 0x0608
        C_BRA            L0620   # 0x060a
L060c:  MOVI             R3, 23   # 0x060c
        C_MOV            R13, R4   # 0x0610
        C_BRA            L0620   # 0x0612
L0614:  MOVI             R3, 28   # 0x0614
        C_BRA            L061e   # 0x0618
L061a:  MOVI             R3, 30   # 0x061a
L061e:  C_ADDI           R13, 2   # 0x061e
L0620:  ST_GLOBAL_IDX    R13, R1, R9, 0, 0   # 0x0620
        ADDI48           R4, R2, 27340   # 0x0624
        ST_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x062a
        ADDI48           R0, R2, 27336   # 0x062e
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0634
        ADDI48           R0, R2, 27320   # 0x0638
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x063e
        C_ADDI           R2, 1   # 0x0642
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0644
        C_RET            224   # 0x0648
        ADDI48           R0, R2, 27360   # 0x064a
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0650
        ADDI             R4, R3, 128   # 0x0654
        MOVI             R5, 255   # 0x0658
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x065c
        BRA_PRED         0, L06a4   # 0x0660
        MOVI             R4, 4095   # 0x0664
        SETP_LT_NP       P0, R0, R4, R6   # 0x0668
        BRA_PRED         0, L06ea   # 0x066c
        ADDI48           R4, R2, 27356   # 0x0670
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0676
        SHLI             R4, R4, 16   # 0x067a
        ADDI48           R5, R2, 27352   # 0x067e
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0684
        SHRI             R7, R5, 16   # 0x0688
        C_OR             R4, R7   # 0x068c
        MOVI             R7, 65535   # 0x068e
        C_AND            R5, R7   # 0x0692
        C_ADD            R5, R6   # 0x0694
        MOVI             R6, 1   # 0x0696
        SZ_GLOBAL_ST_8   R6, R4, R5, 0, 0   # 0x069a
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x069e
        C_BRA            L06fa   # 0x06a2
L06a4:  MOVI             R4, 4095   # 0x06a4
        SETP_LT_NP       P0, R0, R4, R6   # 0x06a8
        ADDI48           R4, R2, 27324   # 0x06ac
        ADDI48           R5, R2, 27356   # 0x06b2
        ADDI48           R2, R2, 27352   # 0x06b8
        BRA_PRED         0, L0738   # 0x06be
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x06c2
        SHLI             R7, R7, 16   # 0x06c6
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x06ca
        SHRI             R8, R15, 16   # 0x06ce
        C_OR             R7, R8   # 0x06d2
        MOVI             R8, 65535   # 0x06d4
        C_AND            R15, R8   # 0x06d8
        C_ADD            R6, R15   # 0x06da
        MOVI             R15, 2   # 0x06dc
        SZ_GLOBAL_ST_8   R15, R7, R6, 0, 0   # 0x06e0
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06e4
        C_BRA            L0742   # 0x06e8
L06ea:  ADDI48           R4, R2, 27324   # 0x06ea
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06f0
        C_ADDI           R5, 1   # 0x06f4
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x06f6
L06fa:  ADDI             R7, R6, 1   # 0x06fa
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x06fe
        MOVI             R4, 4094   # 0x0702
        SETP_LT_NP       P0, R0, R4, R6   # 0x0706
        BRA_PRED         0, L077a   # 0x070a
        ADDI48           R4, R2, 27356   # 0x070e
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0714
        SHLI             R4, R4, 16   # 0x0718
        ADDI48           R2, R2, 27352   # 0x071c
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0722
        SHRI             R5, R2, 16   # 0x0726
        C_OR             R4, R5   # 0x072a
        MOVI             R5, 65535   # 0x072c
        C_AND            R2, R5   # 0x0730
        C_ADD            R2, R7   # 0x0732
        BRA              L0852   # 0x0734
L0738:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0738
        C_ADDI           R7, 1   # 0x073c
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x073e
L0742:  ADDI             R7, R6, 1   # 0x0742
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0746
        MOVI             R15, 4094   # 0x074a
        SETP_LT_NP       P0, R0, R15, R6   # 0x074e
        BRA_PRED         0, L078c   # 0x0752
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0756
        SHLI             R6, R6, 16   # 0x075a
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x075e
        SHRI             R8, R15, 16   # 0x0762
        C_OR             R6, R8   # 0x0766
        MOVI             R8, 65535   # 0x0768
        C_AND            R15, R8   # 0x076c
        C_ADD            R7, R15   # 0x076e
        SZ_GLOBAL_ST_8   R3, R6, R7, 0, 0   # 0x0770
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0774
        C_BRA            L0796   # 0x0778
L077a:  ADDI48           R2, R2, 27324   # 0x077a
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0780
        C_ADDI           R3, 1   # 0x0784
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0786
        C_BRA            L0866   # 0x078a
L078c:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x078c
        C_ADDI           R6, 1   # 0x0790
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0792
L0796:  ADDI             R15, R7, 1   # 0x0796
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x079a
        MOVI             R6, 4094   # 0x079e
        SETP_LT_NP       P0, R0, R6, R7   # 0x07a2
        BRA_PRED         0, L07d2   # 0x07a6
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07aa
        SHLI             R6, R6, 16   # 0x07ae
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07b2
        SHRI             R8, R7, 16   # 0x07b6
        C_OR             R6, R8   # 0x07ba
        MOVI             R8, 65535   # 0x07bc
        C_AND            R7, R8   # 0x07c0
        C_ADD            R7, R15   # 0x07c2
        SHRI             R15, R3, 8   # 0x07c4
        SZ_GLOBAL_ST_8   R15, R6, R7, 0, 0   # 0x07c8
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07cc
        C_BRA            L07dc   # 0x07d0
L07d2:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07d2
        C_ADDI           R6, 1   # 0x07d6
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07d8
L07dc:  ADDI             R6, R15, 1   # 0x07dc
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x07e0
        MOVI             R7, 4094   # 0x07e4
        SETP_LT_NP       P0, R0, R7, R15   # 0x07e8
        SRAI             R3, R3, 16   # 0x07ec
        BRA_PRED         0, L0818   # 0x07f0
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x07f4
        SHLI             R7, R7, 16   # 0x07f8
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x07fc
        SHRI             R8, R15, 16   # 0x0800
        C_OR             R7, R8   # 0x0804
        MOVI             R8, 65535   # 0x0806
        C_AND            R15, R8   # 0x080a
        C_ADD            R6, R15   # 0x080c
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x080e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0812
        C_BRA            L0822   # 0x0816
L0818:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0818
        C_ADDI           R7, 1   # 0x081c
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x081e
L0822:  ADDI             R7, R6, 1   # 0x0822
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0826
        MOVI             R15, 4094   # 0x082a
        SETP_LT_NP       P0, R0, R15, R6   # 0x082e
        BRA_PRED         0, L085c   # 0x0832
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x0836
        SHLI             R4, R4, 16   # 0x083a
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x083e
        SHRI             R5, R2, 16   # 0x0842
        C_OR             R4, R5   # 0x0846
        MOVI             R5, 65535   # 0x0848
        C_AND            R2, R5   # 0x084c
        C_ADD            R2, R7   # 0x084e
        C_SHRI           R3, 8   # 0x0850
L0852:  SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x0852
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0856
        C_BRA            L0866   # 0x085a
L085c:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x085c
        C_ADDI           R2, 1   # 0x0860
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0862
L0866:  ADDI             R2, R7, 1   # 0x0866
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x086a
        C_RET            224   # 0x086e
        MOVI             R0, 1   # 0x0870
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x0874
        MOVI             R0, 29   # 0x0878
        SETP_LT_NP       P0, R0, R0, R1   # 0x087c
        BRA_PRED         0, L08b2   # 0x0880
        MOVI             R0, 25   # 0x0884
        SETP_LT_NP       P0, R0, R0, R1   # 0x0888
        BRA_PRED         0, L08e4   # 0x088c
        MOVI             R0, 23   # 0x0890
        SETP_LT_NP       P0, R0, R0, R1   # 0x0894
        BRA_PRED         0, L092a   # 0x0898
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x089c
        BRA_PRED         0, L09f8   # 0x08a0
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x08a4
        BRA_PRED         4, L0a4c   # 0x08a8
        XOR              R1, R3, R2, R0   # 0x08ac
        C_RET            224   # 0x08b0
L08b2:  MOVI             R0, 33   # 0x08b2
        SETP_LT_NP       P0, R0, R0, R1   # 0x08b6
        BRA_PRED         0, L0908   # 0x08ba
        MOVI             R0, 31   # 0x08be
        SETP_LT_NP       P0, R0, R0, R1   # 0x08c2
        BRA_PRED         0, L0940   # 0x08c6
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x08ca
        BRA_PRED         0, L09fe   # 0x08ce
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x08d2
        BRA_PRED         4, L0a4c   # 0x08d6
        ANDI             R0, R3, 31   # 0x08da
        SHL              R1, R2, R0, R0   # 0x08de
        C_RET            224   # 0x08e2
L08e4:  MOVI             R0, 27   # 0x08e4
        SETP_LT_NP       P0, R0, R0, R1   # 0x08e8
        BRA_PRED         0, L0956   # 0x08ec
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x08f0
        BRA_PRED         0, L0a04   # 0x08f4
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x08f8
        BRA_PRED         4, L0a4c   # 0x08fc
        SETP_LT_NP       P0, R0, R2, R3   # 0x0900
        BRA              L0a24   # 0x0904
L0908:  MOVI             R0, 35   # 0x0908
        SETP_LT_NP       P0, R0, R0, R1   # 0x090c
        BRA_PRED         0, L096c   # 0x0910
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x0914
        BRA_PRED         0, L0a0a   # 0x0918
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x091c
        BRA_PRED         4, L0a4c   # 0x0920
        MUL_LO           R1, R3, R2, R0   # 0x0924
        C_RET            224   # 0x0928
L092a:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x092a
        BRA_PRED         0, L0a10   # 0x092e
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x0932
        BRA_PRED         4, L0a4c   # 0x0936
        SETP_EQ_NP       P0, R0, R2, R3   # 0x093a
        C_BRA            L0a24   # 0x093e
L0940:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x0940
        BRA_PRED         0, L0a16   # 0x0944
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x0948
        BRA_PRED         4, L0a4c   # 0x094c
        ADD              R1, R3, R2, R0   # 0x0950
        C_RET            224   # 0x0954
L0956:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x0956
        BRA_PRED         0, L0a20   # 0x095a
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x095e
        BRA_PRED         4, L0a4c   # 0x0962
        SETP_LT_NP       P0, R0, R3, R2   # 0x0966
        C_BRA            L0a24   # 0x096a
L096c:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x096c
        BRA_PRED         0, L0a2e   # 0x0970
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x0974
        BRA_PRED         4, L0a4c   # 0x0978
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x097c
        BRA_PRED         0, L0a4c   # 0x0980
        MOVI48           R0, 2147483648   # 0x0984
        SETP_NE_NP       P0, R0, R2, R0   # 0x098a
        BRA_PRED         0, L099a   # 0x098e
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0992
        BRA_PRED         0, L0a4c   # 0x0996
L099a:  SRAI             R0, R3, 31   # 0x099a
        XOR              R1, R3, R0, R0   # 0x099e
        SUB              R0, R1, R0, R0   # 0x09a2
        SRAI             R1, R2, 31   # 0x09a6
        XOR              R3, R2, R1, R0   # 0x09aa
        SUB              R1, R3, R1, R0   # 0x09ae
        RCP_U32          R3, R0, R0, R0   # 0x09b2
        MUL_LO           R4, R3, R0, R0   # 0x09b6
        C_NEG            R4, R4   # 0x09ba
        MUL_HI_U         R4, R3, R4, R0   # 0x09bc
        C_ADD            R3, R4   # 0x09c0
        MUL_HI_U         R3, R1, R3, R0   # 0x09c2
        MUL_LO           R4, R3, R0, R0   # 0x09c6
        SUB              R4, R1, R4, R0   # 0x09ca
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09ce
        ADDI             R5, R3, 1   # 0x09d2
        MOV_P            R3, 0, R5, R0, R0   # 0x09d6
        SUB              R5, R4, R0, R0   # 0x09da
        MOV_P            R4, 0, R5, R0, R0   # 0x09de
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09e2
        ADDI             R4, R3, 1   # 0x09e6
        MOV_P            R3, 0, R4, R0, R0   # 0x09ea
        C_MUL_LO         R0, R3   # 0x09ee
        C_SUB            R1, R0   # 0x09f0
        SETP_LT_NPI      P0, R0, R2, 0   # 0x09f2
        C_BRA            L0aae   # 0x09f6
L09f8:  OR               R1, R3, R2, R0   # 0x09f8
        C_RET            224   # 0x09fc
L09fe:  SETP_LE_NP       P0, R0, R3, R2   # 0x09fe
        C_BRA            L0a24   # 0x0a02
L0a04:  SETP_NE_NP       P0, R0, R2, R3   # 0x0a04
        C_BRA            L0a24   # 0x0a08
L0a0a:  SUB              R1, R2, R3, R0   # 0x0a0a
        C_RET            224   # 0x0a0e
L0a10:  AND              R1, R3, R2, R0   # 0x0a10
        C_RET            224   # 0x0a14
L0a16:  ANDI             R0, R3, 31   # 0x0a16
        SRA              R1, R2, R0, R0   # 0x0a1a
        C_RET            224   # 0x0a1e
L0a20:  SETP_LE_NP       P0, R0, R2, R3   # 0x0a20
L0a24:  MOVI             R1, 0   # 0x0a24
        ADDI_P           R1, 0, R1, 1   # 0x0a28
        C_RET            224   # 0x0a2c
L0a2e:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0a2e
        BRA_PRED         0, L0a4c   # 0x0a32
        MOVI48           R0, 2147483648   # 0x0a36
        SETP_NE_NP       P0, R0, R2, R0   # 0x0a3c
        BRA_PRED         0, L0a56   # 0x0a40
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0a44
        BRA_PRED         4, L0a56   # 0x0a48
L0a4c:  MOVI             R1, 0   # 0x0a4c
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a50
        C_RET            224   # 0x0a54
L0a56:  SRAI             R0, R3, 31   # 0x0a56
        XOR              R1, R3, R0, R0   # 0x0a5a
        SUB              R0, R1, R0, R0   # 0x0a5e
        SRAI             R1, R2, 31   # 0x0a62
        XOR              R4, R2, R1, R0   # 0x0a66
        C_SUB            R4, R1   # 0x0a6a
        RCP_U32          R1, R0, R0, R0   # 0x0a6c
        MUL_LO           R5, R1, R0, R0   # 0x0a70
        C_NEG            R5, R5   # 0x0a74
        MUL_HI_U         R5, R1, R5, R0   # 0x0a76
        C_ADD            R1, R5   # 0x0a7a
        MUL_HI_U         R1, R4, R1, R0   # 0x0a7c
        MUL_LO           R5, R1, R0, R0   # 0x0a80
        C_SUB            R4, R5   # 0x0a84
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a86
        ADDI             R5, R1, 1   # 0x0a8a
        MOV_P            R1, 0, R5, R0, R0   # 0x0a8e
        SUB              R5, R4, R0, R0   # 0x0a92
        MOV_P            R4, 0, R5, R0, R0   # 0x0a96
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a9a
        ADDI             R0, R1, 1   # 0x0a9e
        MOV_P            R1, 0, R0, R0, R0   # 0x0aa2
        XOR              R0, R2, R3, R0   # 0x0aa6
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0aaa
L0aae:  C_NEG            R0, R1   # 0x0aae
        MOV_P            R1, 0, R0, R0, R0   # 0x0ab0
        C_RET            224   # 0x0ab4
        MOVI             R15, 2   # 0x0ab6
        LD_GLOBAL        R15, R15, 24   # 0x0aba
        SRD              R0, 3   # 0x0abe
        C_ADD            R15, R0   # 0x0ac0
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0ac2
        MOVI             R0, 21   # 0x0ac6
        SETP_LT_NP       P0, R0, R0, R6   # 0x0aca
        BRA_PRED         0, L0b44   # 0x0ace
        ANDI             R0, R6, -2   # 0x0ad2
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0ad6
        BRA_PRED         4, L0b44   # 0x0ada
        ADDI             R0, R6, -4   # 0x0ade
        MOVI             R3, 2   # 0x0ae2
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0ae6
        BRA_PRED         0, L0e98   # 0x0aea
        ADDI48           R0, R2, 20352   # 0x0aee
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0af4
        MOVI             R3, 0   # 0x0af8
        SETP_LT_NP       P0, R0, R3, R0   # 0x0afc
        BRA_PRED         4, L0b5a   # 0x0b00
        ADDI             R0, R0, -1   # 0x0b04
        MOVI             R3, 12   # 0x0b08
        MADLO            R3, R0, R3, R2   # 0x0b0c
        ADDI48           R4, R3, 19204   # 0x0b10
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0b16
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0b1a
        BRA_PRED         0, L0da4   # 0x0b1e
        ADDI48           R3, R3, 19208   # 0x0b22
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b28
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0b2c
        BRA_PRED         0, L0e30   # 0x0b30
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0b34
        BRA_PRED         0, L0e40   # 0x0b38
        C_MOV            R10, R14   # 0x0b3c
        C_NEG            R9, R3   # 0x0b3e
        BRA              L0e44   # 0x0b40
L0b44:  ADDI48           R0, R2, 20352   # 0x0b44
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b4a
        MOVI             R7, 1   # 0x0b4e
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b52
        BRA_PRED         0, L0b6a   # 0x0b56
L0b5a:  ADDI48           R0, R2, 27324   # 0x0b5a
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b60
        C_ADDI           R2, 1   # 0x0b64
        BRA              L0e94   # 0x0b66
L0b6a:  ADDI             R7, R5, -1   # 0x0b6a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b6e
        SETP_LT_NPI      P0, R0, R6, 22   # 0x0b72
        BRA_PRED         0, L0c22   # 0x0b76
        MOVI             R0, 12   # 0x0b7a
        MADLO            R0, R7, R0, R2   # 0x0b7e
        ADDI48           R3, R0, 19192   # 0x0b82
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b88
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b8c
        BRA_PRED         0, L0cda   # 0x0b90
        ADDI48           R0, R0, 19204   # 0x0b94
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b9a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0b9e
        BRA_PRED         0, L0cda   # 0x0ba2
        MOVI             R0, 12   # 0x0ba6
        MADLO            R8, R7, R0, R2   # 0x0baa
        ADDI48           R0, R8, 19208   # 0x0bae
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0bb4
        ADDI48           R10, R8, 19196   # 0x0bb8
        LD_GLOBAL_IDX    R0, R1, R10, 0, 0   # 0x0bbe
        C_MOV            R12, R1   # 0x0bc2
        C_MOV            R1, R6   # 0x0bc4
        C_MOV            R9, R2   # 0x0bc6
        C_MOV            R2, R0   # 0x0bc8
        C_MOV            R4, R15   # 0x0bca
        MOVI             R5, 0   # 0x0bcc
        C_MOV            R11, R14   # 0x0bd0
        CALL             R14, 130637   # 0x0bd2
        MOVI             R15, 2   # 0x0bd6
        LD_GLOBAL        R15, R15, 24   # 0x0bda
        SRD              R3, 3   # 0x0bde
        C_ADD            R15, R3   # 0x0be0
        C_MOV            R2, R9   # 0x0be2
        C_MOV            R14, R11   # 0x0be4
        C_MOV            R9, R1   # 0x0be6
        C_MOV            R1, R12   # 0x0be8
        C_LD_GLOBAL      R0, R15   # 0x0bea
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bec
        BRA_PRED         0, L0cda   # 0x0bf0
        ADDI48           R0, R8, 19188   # 0x0bf4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0bfa
        ADDI48           R3, R2, 27360   # 0x0bfe
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0c04
        C_MOV            R3, R9   # 0x0c08
        CALL             R14, 130334   # 0x0c0a
        MOVI             R15, 2   # 0x0c0e
        LD_GLOBAL        R15, R15, 24   # 0x0c12
        SRD              R3, 3   # 0x0c16
        C_ADD            R15, R3   # 0x0c18
        C_MOV            R14, R11   # 0x0c1a
        ST_GLOBAL_IDX    R9, R1, R10, 0, 0   # 0x0c1c
        C_RET            224   # 0x0c20
L0c22:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0c22
        BRA_PRED         0, L0c90   # 0x0c26
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0c2a
        MOVI             R5, 4094   # 0x0c2e
        SETP_LT_NP       P0, R0, R5, R0   # 0x0c32
        BRA_PRED         0, L0c90   # 0x0c36
        ADDI48           R5, R2, 27356   # 0x0c3a
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0c40
        SHLI             R6, R6, 16   # 0x0c44
        ADDI48           R8, R2, 27352   # 0x0c48
        LD_GLOBAL_IDX    R9, R1, R8, 0, 0   # 0x0c4e
        SHRI             R10, R9, 16   # 0x0c52
        C_OR             R6, R10   # 0x0c56
        MOVI             R10, 65535   # 0x0c58
        C_AND            R9, R10   # 0x0c5c
        C_ADD            R9, R0   # 0x0c5e
        ADDI48           R11, R2, 27360   # 0x0c60
        LD_GLOBAL_IDX    R11, R1, R11, 0, 0   # 0x0c66
        C_SUB            R11, R0   # 0x0c6a
        ADDI             R11, R11, -2   # 0x0c6c
        SZ_GLOBAL_ST_8   R11, R6, R9, 0, 0   # 0x0c70
        LD_GLOBAL_IDX    R6, R1, R8, 0, 0   # 0x0c74
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0c78
        SHLI             R5, R5, 16   # 0x0c7c
        SHRI             R8, R6, 16   # 0x0c80
        C_OR             R5, R8   # 0x0c84
        C_AND            R6, R10   # 0x0c86
        C_ADD            R0, R6   # 0x0c88
        C_SHRI           R11, 8   # 0x0c8a
        SZ_GLOBAL_ST_8   R11, R5, R0, 0, 1   # 0x0c8c
L0c90:  ADDI48           R0, R2, 27360   # 0x0c90
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0c96
        MOVI             R6, 4095   # 0x0c9a
        SETP_LT_NP       P0, R0, R6, R5   # 0x0c9e
        BRA_PRED         0, L0d24   # 0x0ca2
        ADDI48           R6, R2, 27356   # 0x0ca6
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cac
        SHLI             R6, R6, 16   # 0x0cb0
        ADDI48           R8, R2, 27352   # 0x0cb4
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0cba
        SHRI             R9, R8, 16   # 0x0cbe
        C_OR             R6, R9   # 0x0cc2
        MOVI             R9, 65535   # 0x0cc4
        C_AND            R8, R9   # 0x0cc8
        C_ADD            R5, R8   # 0x0cca
        MOVI             R8, 13   # 0x0ccc
        SZ_GLOBAL_ST_8   R8, R6, R5, 0, 0   # 0x0cd0
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cd4
        C_BRA            L0d34   # 0x0cd8
L0cda:  ADDI48           R0, R2, 27360   # 0x0cda
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0ce0
        MOVI             R4, 4095   # 0x0ce4
        SETP_LT_NP       P0, R0, R4, R3   # 0x0ce8
        BRA_PRED         0, L0e06   # 0x0cec
        ADDI48           R4, R2, 27356   # 0x0cf0
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0cf6
        SHLI             R4, R4, 16   # 0x0cfa
        ADDI48           R5, R2, 27352   # 0x0cfe
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0d04
        SHRI             R8, R5, 16   # 0x0d08
        C_OR             R4, R8   # 0x0d0c
        MOVI             R8, 65535   # 0x0d0e
        C_AND            R5, R8   # 0x0d12
        C_ADD            R3, R5   # 0x0d14
        ADDI             R5, R6, 10   # 0x0d16
        SZ_GLOBAL_ST_8   R5, R4, R3, 0, 0   # 0x0d1a
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d1e
        C_BRA            L0e16   # 0x0d22
L0d24:  ADDI48           R6, R2, 27324   # 0x0d24
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d2a
        C_ADDI           R8, 1   # 0x0d2e
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d30
L0d34:  C_ADDI           R5, 1   # 0x0d34
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0d36
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0d3a
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0d3e
        BRA_PRED         0, L0e1c   # 0x0d42
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0d46
        MOVI             R3, 4094   # 0x0d4a
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d4e
        BRA_PRED         0, L0e1c   # 0x0d52
        ADDI48           R3, R2, 27356   # 0x0d56
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x0d5c
        SHLI             R4, R4, 16   # 0x0d60
        ADDI48           R6, R2, 27352   # 0x0d64
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d6a
        SHRI             R9, R8, 16   # 0x0d6e
        C_OR             R4, R9   # 0x0d72
        MOVI             R9, 65535   # 0x0d74
        C_AND            R8, R9   # 0x0d78
        C_ADD            R8, R0   # 0x0d7a
        C_SUB            R5, R0   # 0x0d7c
        ADDI             R5, R5, -2   # 0x0d7e
        SZ_GLOBAL_ST_8   R5, R4, R8, 0, 0   # 0x0d82
        LD_GLOBAL_IDX    R4, R1, R6, 0, 0   # 0x0d86
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0d8a
        SHLI             R3, R3, 16   # 0x0d8e
        SHRI             R6, R4, 16   # 0x0d92
        C_OR             R3, R6   # 0x0d96
        C_AND            R4, R9   # 0x0d98
        C_ADD            R0, R4   # 0x0d9a
        C_SHRI           R5, 8   # 0x0d9c
        SZ_GLOBAL_ST_8   R5, R3, R0, 0, 1   # 0x0d9e
        C_BRA            L0e1c   # 0x0da2
L0da4:  ADDI48           R0, R2, 27360   # 0x0da4
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0daa
        MOVI             R4, 4095   # 0x0dae
        SETP_LT_NP       P0, R0, R4, R3   # 0x0db2
        BRA_PRED         0, L0e80   # 0x0db6
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0dba
        MOVI             R4, 15   # 0x0dbe
        MOVI             R5, 16   # 0x0dc2
        MOV_P            R5, 0, R4, R0, R0   # 0x0dc6
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0dca
        MOVI             R4, 14   # 0x0dce
        MOV_P            R5, 0, R4, R0, R0   # 0x0dd2
        ADDI48           R4, R2, 27356   # 0x0dd6
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0ddc
        SHLI             R4, R4, 16   # 0x0de0
        ADDI48           R2, R2, 27352   # 0x0de4
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0dea
        SHRI             R6, R2, 16   # 0x0dee
        C_OR             R4, R6   # 0x0df2
        MOVI             R6, 65535   # 0x0df4
        C_AND            R2, R6   # 0x0df8
        C_ADD            R2, R3   # 0x0dfa
        SZ_GLOBAL_ST_8   R5, R4, R2, 0, 0   # 0x0dfc
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e00
        C_BRA            L0e90   # 0x0e04
L0e06:  ADDI48           R4, R2, 27324   # 0x0e06
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e0c
        C_ADDI           R5, 1   # 0x0e10
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e12
L0e16:  C_ADDI           R3, 1   # 0x0e16
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e18
L0e1c:  MOVI             R0, 12   # 0x0e1c
        MADLO            R0, R7, R0, R2   # 0x0e20
        ADDI48           R0, R0, 19192   # 0x0e24
        MOVI             R2, 0   # 0x0e2a
        C_BRA            L0e94   # 0x0e2e
L0e30:  C_MOV            R10, R14   # 0x0e30
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e32
        MOVI             R9, 0   # 0x0e36
        ADDI_P           R9, 0, R9, 1   # 0x0e3a
        C_BRA            L0e44   # 0x0e3e
L0e40:  C_MOV            R10, R14   # 0x0e40
        C_NOT            R9, R3   # 0x0e42
L0e44:  MOVI             R3, 12   # 0x0e44
        MADLO            R11, R0, R3, R2   # 0x0e48
        ADDI48           R0, R11, 19200   # 0x0e4c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e52
        ADDI48           R3, R2, 27360   # 0x0e56
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e5c
        C_MOV            R3, R9   # 0x0e60
        CALL             R14, 130034   # 0x0e62
        MOVI             R15, 2   # 0x0e66
        LD_GLOBAL        R15, R15, 24   # 0x0e6a
        SRD              R3, 3   # 0x0e6e
        C_ADD            R15, R3   # 0x0e70
        ADDI48           R0, R11, 19208   # 0x0e72
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0e78
        C_MOV            R14, R10   # 0x0e7c
        C_RET            224   # 0x0e7e
L0e80:  ADDI48           R2, R2, 27324   # 0x0e80
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e86
        C_ADDI           R4, 1   # 0x0e8a
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e8c
L0e90:  ADDI             R2, R3, 1   # 0x0e90
L0e94:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0e94
L0e98:  C_RET            224   # 0x0e98
        ST_LOCAL         R14, 92   # 0x0e9a
        C_MOV            R10, R2   # 0x0e9e
        C_MOV            R9, R1   # 0x0ea0
        ADDI48           R6, R10, 20352   # 0x0ea2
        MOVI             R0, 0   # 0x0ea8
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0eac
        ADDI48           R0, R10, 17664   # 0x0eb0
        MOVI             R1, 1   # 0x0eb6
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0eba
        ADDI48           R0, R10, 17648   # 0x0ebe
        ST_LOCAL         R0, 64   # 0x0ec4
        MOVI             R1, 96   # 0x0ec8
        ADDI48           R11, R10, 27328   # 0x0ecc
        PMOV_IMM         P0, 0   # 0x0ed2
        ST_PRED_LOCAL    1, 56   # 0x0ed8
        PMOV_IMM         P0, 4294967295   # 0x0edc
        ST_PRED_LOCAL    1, 60   # 0x0ee2
        MOVI             R15, 1   # 0x0ee6
        ST_LOCAL         R9, 36   # 0x0eea
        ST_LOCAL         R10, 40   # 0x0eee
        ST_LOCAL         R11, 48   # 0x0ef2
        ST_LOCAL         R6, 52   # 0x0ef6
L0efa:  SETP_LT_NP       P0, R0, R1, R15   # 0x0efa
        SEL              R0, 0, R15, R1, R0   # 0x0efe
        ST_LOCAL         R0, 44   # 0x0f02
L0f06:  LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f06
        MOVI             R1, 16   # 0x0f0a
        SETP_LT_NP       P0, R0, R1, R0   # 0x0f0e
        ADDI48           R14, R10, 27336   # 0x0f12
        ADDI48           R6, R10, 27340   # 0x0f18
        ADDI48           R7, R10, 27332   # 0x0f1e
        ST_LOCAL         R15, 32   # 0x0f24
        BRA_PRED         4, L0f44   # 0x0f28
        ADDI             R1, R0, -17   # 0x0f2c
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0f30
        BRA_PRED         0, L0f50   # 0x0f34
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0f38
        BRA_PRED         4, L0f50   # 0x0f3c
        BRA              L1b46   # 0x0f40
L0f44:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0f44
        LD_LOCAL         R5, 52   # 0x0f48
        BRA_PRED         4, L0fc2   # 0x0f4c
L0f50:  LD_LOCAL         R1, 44   # 0x0f50
        SETP_EQ_NP       P0, R0, R1, R15   # 0x0f54
        BRA_PRED         0, L1b46   # 0x0f58
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0f5c
        BRA_PRED         4, L0f6a   # 0x0f60
        MOVI             R1, 5   # 0x0f64
        C_BRA            L0f86   # 0x0f68
L0f6a:  MOVI             R1, 4   # 0x0f6a
        SETP_EQ_NPI      P0, R0, R0, 34   # 0x0f6e
        BRA_PRED         0, L0f86   # 0x0f72
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0f76
        MOVI             R0, 2   # 0x0f7a
        MOVI             R1, 6   # 0x0f7e
        SEL              R1, 0, R1, R0, R0   # 0x0f82
L0f86:  SHLI             R0, R15, 4   # 0x0f86
        C_ADD            R0, R10   # 0x0f8a
        ADDI48           R0, R0, 17664   # 0x0f8c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0f92
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x0f96
        ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f9a
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0f9e
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x0fa2
        C_MOV            R1, R9   # 0x0fa6
        C_MOV            R2, R10   # 0x0fa8
        CALL             R14, 129281   # 0x0faa
        LD_LOCAL         R15, 32   # 0x0fae
        LD_LOCAL         R11, 48   # 0x0fb2
        LD_LOCAL         R10, 40   # 0x0fb6
        LD_LOCAL         R9, 36   # 0x0fba
        C_ADDI           R15, 1   # 0x0fbe
        C_BRA            L0f06   # 0x0fc0
L0fc2:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0fc2
        ADDI48           R1, R10, 27360   # 0x0fc6
        ST_LOCAL         R1, 96   # 0x0fcc
        ADDI48           R1, R10, 27356   # 0x0fd0
        ST_LOCAL         R1, 84   # 0x0fd6
        ADDI48           R1, R10, 27352   # 0x0fda
        ST_LOCAL         R1, 88   # 0x0fe0
        ST_LOCAL         R14, 72   # 0x0fe4
        BRA_PRED         0, L1028   # 0x0fe8
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x0fec
        BRA_PRED         4, L1b46   # 0x0ff0
        LD_GLOBAL_IDX    R1, R9, R7, 0, 0   # 0x0ff4
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x0ff8
        SETP_NE_NPI      P0, R0, R2, 10   # 0x0ffc
        BRA_PRED         0, L104a   # 0x1000
        MOVI             R0, 24   # 0x1004
        MADLO            R0, R1, R0, R10   # 0x1008
        LD_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x100c
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1010
        BRA_PRED         0, L1162   # 0x1014
        SETP_NE_NPI      P0, R0, R2, 3   # 0x1018
        BRA_PRED         0, L11c0   # 0x101c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 16   # 0x1020
        BRA              L11d6   # 0x1024
L1028:  LD_GLOBAL_IDX    R3, R9, R7, 0, 0   # 0x1028
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x102c
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1030
        BRA_PRED         0, L1070   # 0x1034
        C_MOV            R13, R7   # 0x1038
        C_MOV            R12, R6   # 0x103a
        ADDI48           R0, R10, 27324   # 0x103c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1042
        C_ADDI           R1, 1   # 0x1046
        C_BRA            L10aa   # 0x1048
L104a:  LD_LOCAL         R0, 96   # 0x104a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x104e
        LD_GLOBAL_IDX    R3, R9, R5, 0, 0   # 0x1052
        SETP_LT_NPI      P0, R0, R3, 96   # 0x1056
        BRA_PRED         0, L10c6   # 0x105a
        ADDI48           R3, R10, 27324   # 0x105e
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1064
        C_ADDI           R4, 1   # 0x1068
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x106a
        C_BRA            L10f8   # 0x106e
L1070:  C_MOV            R13, R7   # 0x1070
        C_MOV            R12, R6   # 0x1072
        ADDI             R1, R0, 1   # 0x1074
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1078
        MOVI             R1, 12   # 0x107c
        MADLO            R0, R0, R1, R10   # 0x1080
        LD_LOCAL         R1, 96   # 0x1084
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1088
        ADDI48           R2, R0, 19208   # 0x108c
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1092
        ADDI48           R2, R0, 19204   # 0x1096
        MOVI             R4, 1   # 0x109c
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x10a0
        ADDI48           R0, R0, 19200   # 0x10a4
L10aa:  ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x10aa
        C_MOV            R1, R9   # 0x10ae
        C_MOV            R2, R10   # 0x10b0
        CALL             R14, 129738   # 0x10b2
        LD_LOCAL         R0, 72   # 0x10b6
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x10ba
        C_MOV            R6, R12   # 0x10be
        C_MOV            R7, R13   # 0x10c0
        BRA              L1344   # 0x10c2
L10c6:  ADDI             R4, R3, 1   # 0x10c6
        ST_GLOBAL_IDX    R4, R9, R5, 0, 0   # 0x10ca
        MOVI             R4, 12   # 0x10ce
        MADLO            R3, R3, R4, R10   # 0x10d2
        ADDI48           R4, R3, 19208   # 0x10d6
        MOVI             R5, 0   # 0x10dc
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10e0
        ADDI48           R4, R3, 19204   # 0x10e4
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x10ea
        ADDI48           R3, R3, 19200   # 0x10ee
        ST_GLOBAL_IDX    R0, R9, R3, 0, 0   # 0x10f4
L10f8:  MOVI             R3, 24   # 0x10f8
        MADLO            R1, R1, R3, R10   # 0x10fc
        LD_GLOBAL_IDX    R3, R9, R1, 0, 12   # 0x1100
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1104
        BRA_PRED         0, L114e   # 0x1108
        MOVI             R2, 4095   # 0x110c
        SETP_LT_NP       P0, R0, R2, R0   # 0x1110
        BRA_PRED         0, L12d0   # 0x1114
        LD_LOCAL         R2, 84   # 0x1118
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x111c
        SHLI             R2, R2, 16   # 0x1120
        LD_LOCAL         R3, 88   # 0x1124
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1128
        SHRI             R4, R3, 16   # 0x112c
        C_OR             R2, R4   # 0x1130
        MOVI             R4, 65535   # 0x1132
        C_AND            R3, R4   # 0x1136
        C_ADD            R0, R3   # 0x1138
        MOVI             R3, 3   # 0x113a
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 0   # 0x113e
        LD_LOCAL         R5, 96   # 0x1142
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1146
        BRA              L12e4   # 0x114a
L114e:  ADDI48           R0, R10, 27324   # 0x114e
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1154
        C_ADDI           R1, 1   # 0x1158
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x115a
        BRA              L1344   # 0x115e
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
        BRA              L136c   # 0x125e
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
        BRA_PRED         0, L136c   # 0x12bc
L12c0:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x12c0
        MOVI             R1, 96   # 0x12c4
        BRA_PRED         0, L1b42   # 0x12c8
        BRA              L1b56   # 0x12cc
L12d0:  ADDI48           R2, R10, 27324   # 0x12d0
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12d6
        C_ADDI           R3, 1   # 0x12da
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x12dc
        LD_LOCAL         R5, 96   # 0x12e0
L12e4:  ADDI             R2, R0, 1   # 0x12e4
        ST_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x12e8
        MOVI             R3, 4094   # 0x12ec
        SETP_LT_NP       P0, R0, R3, R0   # 0x12f0
        BRA_PRED         0, L1328   # 0x12f4
        LD_LOCAL         R0, 84   # 0x12f8
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x12fc
        SHLI             R0, R0, 16   # 0x1300
        LD_LOCAL         R3, 88   # 0x1304
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1308
        SHRI             R4, R3, 16   # 0x130c
        C_OR             R0, R4   # 0x1310
        MOVI             R4, 65535   # 0x1312
        C_AND            R3, R4   # 0x1316
        C_ADD            R2, R3   # 0x1318
        LD_GLOBAL_IDX    R1, R9, R1, 0, 16   # 0x131a
        SZ_GLOBAL_ST_8   R1, R0, R2, 0, 0   # 0x131e
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1322
        C_BRA            L1338   # 0x1326
L1328:  ADDI48           R0, R10, 27324   # 0x1328
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x132e
        C_ADDI           R1, 1   # 0x1332
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1334
L1338:  ADDI             R0, R2, 1   # 0x1338
        ST_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x133c
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1340
L1344:  ST_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1344
        ST_LOCAL         R6, 76   # 0x1348
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x134c
        ST_LOCAL         R7, 80   # 0x1350
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1354
        C_MOV            R1, R9   # 0x1358
        C_MOV            R2, R10   # 0x135a
        CALL             R14, 128808   # 0x135c
        LD_LOCAL         R10, 40   # 0x1360
        LD_LOCAL         R9, 36   # 0x1364
        LD_LOCAL         R15, 32   # 0x1368
L136c:  SHLI             R0, R15, 4   # 0x136c
        ADD              R1, R10, R0, R0   # 0x1370
        ADDI48           R1, R1, 17648   # 0x1374
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x137a
        ADDI             R1, R1, -4   # 0x137e
        MOVI             R2, 2   # 0x1382
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1386
        BRA_PRED         0, L13d6   # 0x138a
        LD_LOCAL         R1, 64   # 0x138e
        ADD              R13, R1, R0, R0   # 0x1392
L1396:  ST_LOCAL         R15, 32   # 0x1396
        C_MOV            R1, R9   # 0x139a
        C_MOV            R2, R10   # 0x139c
        C_MOV            R3, R9   # 0x139e
        C_MOV            R4, R13   # 0x13a0
        CALL             R14, 129928   # 0x13a2
        LD_LOCAL         R15, 32   # 0x13a6
        LD_LOCAL         R10, 40   # 0x13aa
        LD_LOCAL         R9, 36   # 0x13ae
        ADDI             R15, R15, -1   # 0x13b2
        SHLI             R0, R15, 4   # 0x13b6
        C_ADD            R0, R10   # 0x13ba
        ADDI48           R0, R0, 17648   # 0x13bc
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x13c2
        ADDI             R13, R13, -16   # 0x13c6
        ADDI             R0, R0, -4   # 0x13ca
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x13ce
        BRA_PRED         0, L1396   # 0x13d2
L13d6:  LD_LOCAL         R0, 48   # 0x13d6
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x13da
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x13de
        BRA_PRED         0, L13f4   # 0x13e2
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x13e6
        BRA_PRED         4, L13fa   # 0x13ea
        MOVI             R13, 2   # 0x13ee
        C_BRA            L1454   # 0x13f2
L13f4:  MOVI             R13, 1   # 0x13f4
        C_BRA            L1454   # 0x13f8
L13fa:  ADDI             R0, R2, -22   # 0x13fa
        MOVI             R1, 15   # 0x13fe
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x1402
        MOVI             R13, 0   # 0x1406
        BRA_PRED         0, L1454   # 0x140a
        MOVI             R0, 24   # 0x140e
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x1412
        BRA_PRED         0, L1420   # 0x1416
        ADDI             R13, R2, -19   # 0x141a
        C_BRA            L1454   # 0x141e
L1420:  MOVI             R13, 6   # 0x1420
        SETP_LT_U_NPI    P0, R0, R2, 27   # 0x1424
        BRA_PRED         0, L1454   # 0x1428
        SETP_LT_U_NPI    P0, R0, R2, 35   # 0x142c
        MOVI             R0, 10   # 0x1430
        MOVI             R1, 9   # 0x1434
        SEL              R13, 0, R1, R0, R0   # 0x1438
        SETP_LT_U_NPI    P0, R0, R2, 33   # 0x143c
        MOVI             R0, 8   # 0x1440
        MOV_P            R13, 0, R0, R0, R0   # 0x1444
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x1448
        MOVI             R0, 7   # 0x144c
        MOV_P            R13, 0, R0, R0, R0   # 0x1450
L1454:  SETP_EQ_NPI      P0, R0, R13, 0   # 0x1454
        BRA_PRED         0, L153e   # 0x1458
        ST_LOCAL         R2, 68   # 0x145c
        SHLI             R0, R15, 4   # 0x1460
        LD_LOCAL         R1, 64   # 0x1464
        ADD              R4, R1, R0, R0   # 0x1468
L146c:  SHLI             R0, R15, 4   # 0x146c
        ADD              R1, R10, R0, R0   # 0x1470
        ADDI48           R0, R1, 17648   # 0x1474
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x147a
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x147e
        BRA_PRED         0, L1494   # 0x1482
        SETP_EQ_NPI      P0, R0, R0, 21   # 0x1486
        BRA_PRED         4, L149a   # 0x148a
        MOVI             R0, 2   # 0x148e
        C_BRA            L14ea   # 0x1492
L1494:  MOVI             R0, 1   # 0x1494
        C_BRA            L14ea   # 0x1498
L149a:  SETP_LT_U_NPI    P0, R0, R0, 35   # 0x149a
        MOVI             R2, 10   # 0x149e
        MOVI             R3, 9   # 0x14a2
        SEL              R2, 0, R3, R2, R0   # 0x14a6
        SETP_LT_U_NPI    P0, R0, R0, 33   # 0x14aa
        MOVI             R3, 8   # 0x14ae
        MOV_P            R2, 0, R3, R0, R0   # 0x14b2
        SETP_LT_U_NPI    P0, R0, R0, 31   # 0x14b6
        MOVI             R3, 7   # 0x14ba
        MOV_P            R2, 0, R3, R0, R0   # 0x14be
        SETP_LT_U_NPI    P0, R0, R0, 27   # 0x14c2
        MOVI             R3, 6   # 0x14c6
        MOV_P            R2, 0, R3, R0, R0   # 0x14ca
        ADDI             R3, R0, -19   # 0x14ce
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x14d2
        MOV_P            R2, 0, R3, R0, R0   # 0x14d6
        ADDI             R0, R0, -22   # 0x14da
        SETP_LT_U_NPI    P0, R0, R0, 16   # 0x14de
        MOVI             R0, 0   # 0x14e2
        SEL              R0, 0, R2, R0, R0   # 0x14e6
L14ea:  SETP_LT_U_NP     P0, R0, R0, R13   # 0x14ea
        ST_LOCAL         R15, 32   # 0x14ee
        BRA_PRED         0, L151e   # 0x14f2
        C_MOV            R1, R9   # 0x14f6
        C_MOV            R2, R10   # 0x14f8
        C_MOV            R3, R9   # 0x14fa
        ST_LOCAL         R4, 44   # 0x14fc
        CALL             R14, 129753   # 0x1500
        LD_LOCAL         R4, 44   # 0x1504
        LD_LOCAL         R15, 32   # 0x1508
        LD_LOCAL         R10, 40   # 0x150c
        LD_LOCAL         R9, 36   # 0x1510
        ADDI             R4, R4, -16   # 0x1514
        ADDI             R15, R15, -1   # 0x1518
        C_BRA            L146c   # 0x151c
L151e:  SETP_LT_NPI      P0, R0, R15, 96   # 0x151e
        BRA_PRED         0, L15ca   # 0x1522
        ADDI48           R0, R10, 27324   # 0x1526
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x152c
        C_ADDI           R1, 1   # 0x1530
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1532
        MOVI             R0, 1   # 0x1536
        BRA              L1814   # 0x153a
L153e:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x153e
        BRA_PRED         0, L154e   # 0x1542
        SETP_NE_NPI      P0, R0, R2, 11   # 0x1546
        BRA_PRED         0, L1a7a   # 0x154a
L154e:  ST_LOCAL         R2, 68   # 0x154e
        SHLI             R0, R15, 4   # 0x1552
        LD_LOCAL         R1, 64   # 0x1556
        ADD              R13, R1, R0, R0   # 0x155a
L155e:  SHLI             R0, R15, 4   # 0x155e
        ADD              R1, R10, R0, R0   # 0x1562
        ADDI48           R0, R1, 17648   # 0x1566
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x156c
        ADDI             R2, R0, -19   # 0x1570
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1574
        MOVI             R5, 1   # 0x1578
        SEL              R2, 0, R2, R5, R0   # 0x157c
        ADDI             R3, R0, -22   # 0x1580
        SETP_LT_U_NPI    P0, R0, R3, 16   # 0x1584
        MOVI             R3, 0   # 0x1588
        SEL              R2, 0, R2, R3, R0   # 0x158c
        ANDI             R3, R0, -2   # 0x1590
        SETP_EQ_NPI      P0, R0, R3, 20   # 0x1594
        MOV_P            R2, 0, R5, R0, R0   # 0x1598
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x159c
        ST_LOCAL         R15, 32   # 0x15a0
        BRA_PRED         0, L164a   # 0x15a4
        C_MOV            R1, R9   # 0x15a8
        C_MOV            R2, R10   # 0x15aa
        C_MOV            R3, R9   # 0x15ac
        C_MOV            R4, R13   # 0x15ae
        CALL             R14, 129665   # 0x15b0
        LD_LOCAL         R15, 32   # 0x15b4
        LD_LOCAL         R10, 40   # 0x15b8
        LD_LOCAL         R9, 36   # 0x15bc
        ADDI             R13, R13, -16   # 0x15c0
        ADDI             R15, R15, -1   # 0x15c4
        C_BRA            L155e   # 0x15c8
L15ca:  ADDI48           R0, R1, 17668   # 0x15ca
        MOVI             R2, 0   # 0x15d0
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x15d4
        ADDI48           R1, R1, 17664   # 0x15d8
        LD_LOCAL         R2, 68   # 0x15de
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x15e2
        ANDI             R1, R2, -2   # 0x15e6
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15ea
        LD_LOCAL         R7, 48   # 0x15ee
        LD_LOCAL         R14, 72   # 0x15f2
        BRA_PRED         0, L17e2   # 0x15f6
        LD_LOCAL         R15, 96   # 0x15fa
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x15fe
        MOVI             R1, 4095   # 0x1602
        SETP_LT_NP       P0, R0, R1, R3   # 0x1606
        BRA_PRED         0, L16c6   # 0x160a
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x160e
        MOVI             R1, 8   # 0x1612
        MOVI             R2, 9   # 0x1616
        SEL              R1, 0, R1, R2, R0   # 0x161a
        LD_LOCAL         R2, 84   # 0x161e
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x1622
        SHLI             R2, R2, 16   # 0x1626
        LD_LOCAL         R4, 88   # 0x162a
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x162e
        SHRI             R5, R4, 16   # 0x1632
        C_OR             R2, R5   # 0x1636
        MOVI             R5, 65535   # 0x1638
        C_AND            R4, R5   # 0x163c
        C_ADD            R3, R4   # 0x163e
        SZ_GLOBAL_ST_8   R1, R2, R3, 0, 0   # 0x1640
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1644
        C_BRA            L16d6   # 0x1648
L164a:  LD_LOCAL         R2, 68   # 0x164a
        SETP_NE_NPI      P0, R0, R2, 11   # 0x164e
        BRA_PRED         0, L169a   # 0x1652
        SETP_NE_NPI      P0, R0, R0, 2   # 0x1656
        BRA_PRED         0, L169a   # 0x165a
        LD_LOCAL         R0, 72   # 0x165e
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1662
        LD_LOCAL         R1, 48   # 0x1666
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x166a
        LD_LOCAL         R0, 76   # 0x166e
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1672
        LD_LOCAL         R1, 80   # 0x1676
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x167a
        C_MOV            R1, R9   # 0x167e
        C_MOV            R2, R10   # 0x1680
        CALL             R14, 128405   # 0x1682
        LD_LOCAL         R15, 32   # 0x1686
        LD_LOCAL         R10, 40   # 0x168a
        LD_LOCAL         R9, 36   # 0x168e
        MOVI             R0, 7   # 0x1692
        BRA              L1a6a   # 0x1696
L169a:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x169a
        LD_LOCAL         R7, 48   # 0x169e
        LD_LOCAL         R14, 72   # 0x16a2
        BRA_PRED         0, L181c   # 0x16a6
        SETP_NE_NPI      P0, R0, R0, 1   # 0x16aa
        LD_LOCAL         R6, 52   # 0x16ae
        BRA_PRED         0, L19ca   # 0x16b2
        MOVI             R0, 0   # 0x16b6
        LD_PRED_LOCAL    1, 60   # 0x16ba
        BRA_PRED         4, L1b2a   # 0x16be
        BRA              L1a7a   # 0x16c2
L16c6:  ADDI48           R1, R10, 27324   # 0x16c6
        LD_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16cc
        C_ADDI           R2, 1   # 0x16d0
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16d2
L16d6:  ADDI             R1, R3, 1   # 0x16d6
        ST_GLOBAL_IDX    R1, R9, R15, 0, 0   # 0x16da
        MOVI48           R2, 4294967293   # 0x16de
        C_SUB            R2, R3   # 0x16e4
        MOVI             R4, 4094   # 0x16e6
        SETP_LT_NP       P0, R0, R4, R3   # 0x16ea
        BRA_PRED         0, L171e   # 0x16ee
        LD_LOCAL         R3, 84   # 0x16f2
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x16f6
        SHLI             R3, R3, 16   # 0x16fa
        LD_LOCAL         R4, 88   # 0x16fe
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x1702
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
        BRA_PRED         0, L1772   # 0x1740
        LD_LOCAL         R4, 84   # 0x1744
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x1748
        SHLI             R4, R4, 16   # 0x174c
        LD_LOCAL         R5, 88   # 0x1750
        LD_GLOBAL_IDX    R5, R9, R5, 0, 0   # 0x1754
        SHRI             R6, R5, 16   # 0x1758
        C_OR             R4, R6   # 0x175c
        MOVI             R6, 65535   # 0x175e
        C_AND            R5, R6   # 0x1762
        C_ADD            R3, R5   # 0x1764
        C_SHRI           R2, 8   # 0x1766
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x1768
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x176c
        C_BRA            L1782   # 0x1770
L1772:  ADDI48           R2, R10, 27324   # 0x1772
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1778
        C_ADDI           R4, 1   # 0x177c
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x177e
L1782:  ADDI             R2, R3, 1   # 0x1782
        ST_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x1786
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x178a
        MOVI             R0, 4094   # 0x178e
        SETP_LT_NP       P0, R0, R0, R3   # 0x1792
        BRA_PRED         4, L17ac   # 0x1796
        ADDI48           R0, R10, 27324   # 0x179a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x17a0
        C_ADDI           R1, 1   # 0x17a4
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x17a6
        C_BRA            L17da   # 0x17aa
L17ac:  LD_LOCAL         R0, 84   # 0x17ac
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x17b0
        SHLI             R0, R0, 16   # 0x17b4
        LD_LOCAL         R1, 88   # 0x17b8
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x17bc
        SHRI             R3, R1, 16   # 0x17c0
        C_OR             R0, R3   # 0x17c4
        MOVI             R3, 65535   # 0x17c6
        C_AND            R1, R3   # 0x17ca
        C_ADD            R1, R2   # 0x17cc
        MOVI             R2, 5   # 0x17ce
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x17d2
        LD_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17d6
L17da:  ADDI             R0, R2, 1   # 0x17da
        ST_GLOBAL_IDX    R0, R9, R15, 0, 0   # 0x17de
L17e2:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x17e2
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x17e6
        LD_LOCAL         R0, 76   # 0x17ea
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x17ee
        LD_LOCAL         R1, 80   # 0x17f2
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x17f6
        C_MOV            R1, R9   # 0x17fa
        C_MOV            R2, R10   # 0x17fc
        CALL             R14, 128215   # 0x17fe
        LD_LOCAL         R10, 40   # 0x1802
        LD_LOCAL         R9, 36   # 0x1806
        MOVI             R0, 6   # 0x180a
        LD_LOCAL         R15, 32   # 0x180e
        C_ADDI           R15, 1   # 0x1812
L1814:  LD_LOCAL         R6, 52   # 0x1814
        BRA              L1b2a   # 0x1818
L181c:  ADDI48           R0, R1, 17660   # 0x181c
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1822
        C_ADDI           R2, 1   # 0x1826
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1828
        LD_LOCAL         R3, 68   # 0x182c
        SETP_NE_NPI      P0, R0, R3, 14   # 0x1830
        BRA_PRED         0, L186c   # 0x1834
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1838
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x183c
        LD_LOCAL         R0, 76   # 0x1840
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1844
        LD_LOCAL         R1, 80   # 0x1848
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x184c
        C_MOV            R1, R9   # 0x1850
        C_MOV            R2, R10   # 0x1852
        CALL             R14, 128172   # 0x1854
        LD_LOCAL         R15, 32   # 0x1858
        LD_LOCAL         R10, 40   # 0x185c
        LD_LOCAL         R9, 36   # 0x1860
        MOVI             R0, 6   # 0x1864
        BRA              L1a6e   # 0x1868
L186c:  ADDI48           R1, R1, 17656   # 0x186c
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1872
        SETP_LT_NPI      P0, R0, R3, 0   # 0x1876
        LD_LOCAL         R6, 52   # 0x187a
        BRA_PRED         0, L19be   # 0x187e
        LD_LOCAL         R8, 96   # 0x1882
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1886
        MOVI             R3, 4095   # 0x188a
        SETP_LT_NP       P0, R0, R3, R2   # 0x188e
        BRA_PRED         0, L18c6   # 0x1892
        LD_LOCAL         R3, 84   # 0x1896
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x189a
        SHLI             R3, R3, 16   # 0x189e
        LD_LOCAL         R4, 88   # 0x18a2
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x18a6
        SHRI             R5, R4, 16   # 0x18aa
        C_OR             R3, R5   # 0x18ae
        MOVI             R5, 65535   # 0x18b0
        C_AND            R4, R5   # 0x18b4
        C_ADD            R2, R4   # 0x18b6
        MOVI             R4, 10   # 0x18b8
        SZ_GLOBAL_ST_8   R4, R3, R2, 0, 0   # 0x18bc
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18c0
        C_BRA            L18d6   # 0x18c4
L18c6:  ADDI48           R3, R10, 27324   # 0x18c6
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18cc
        C_ADDI           R4, 1   # 0x18d0
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18d2
L18d6:  C_ADDI           R2, 1   # 0x18d6
        ST_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18d8
        ADDI48           R4, R10, 23172   # 0x18dc
        LD_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x18e2
        MOVI             R5, 511   # 0x18e6
        SETP_LT_NP       P0, R0, R5, R3   # 0x18ea
        BRA_PRED         0, L190c   # 0x18ee
        ADDI             R5, R3, 1   # 0x18f2
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x18f6
        C_SHLI           R3, 2   # 0x18fa
        C_ADD            R3, R10   # 0x18fc
        ADDI48           R3, R3, 21124   # 0x18fe
        ST_GLOBAL_IDX    R2, R9, R3, 0, 0   # 0x1904
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1908
L190c:  MOVI             R3, 4095   # 0x190c
        SETP_LT_NP       P0, R0, R3, R2   # 0x1910
        BRA_PRED         0, L194c   # 0x1914
        LD_LOCAL         R3, 88   # 0x1918
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x191c
        MOVI             R4, 65535   # 0x1920
        C_AND            R4, R3   # 0x1924
        SHRI             R3, R3, 16   # 0x1926
        LD_LOCAL         R5, 84   # 0x192a
        LD_GLOBAL_IDX    R5, R9, R5, 0, 0   # 0x192e
        SHLI             R5, R5, 16   # 0x1932
        C_OR             R3, R5   # 0x1936
        C_ADD            R2, R4   # 0x1938
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x193a
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x193e
        LD_LOCAL         R5, 96   # 0x1942
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1946
        C_BRA            L1960   # 0x194a
L194c:  ADDI48           R1, R10, 27324   # 0x194c
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1952
        C_ADDI           R3, 1   # 0x1956
        ST_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1958
        LD_LOCAL         R5, 96   # 0x195c
L1960:  ADDI             R1, R2, 1   # 0x1960
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1964
        MOVI             R3, 4094   # 0x1968
        SETP_LT_NP       P0, R0, R3, R2   # 0x196c
        BRA_PRED         0, L19a4   # 0x1970
        LD_LOCAL         R2, 88   # 0x1974
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x1978
        MOVI             R3, 65535   # 0x197c
        C_AND            R3, R2   # 0x1980
        SHRI             R2, R2, 16   # 0x1982
        LD_LOCAL         R4, 84   # 0x1986
        LD_GLOBAL_IDX    R4, R9, R4, 0, 0   # 0x198a
        SHLI             R4, R4, 16   # 0x198e
        C_OR             R2, R4   # 0x1992
        C_ADD            R1, R3   # 0x1994
        LD_GLOBAL_IDX    R3, R9, R0, 0, 0   # 0x1996
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x199a
        LD_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x199e
        C_BRA            L19b4   # 0x19a2
L19a4:  ADDI48           R2, R10, 27324   # 0x19a4
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x19aa
        C_ADDI           R3, 1   # 0x19ae
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x19b0
L19b4:  C_ADDI           R1, 1   # 0x19b4
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x19b6
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x19ba
L19be:  LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19be
        SETP_LE_NP       P0, R0, R2, R0   # 0x19c2
        BRA_PRED         0, L19e8   # 0x19c6
L19ca:  ADDI48           R0, R10, 27324   # 0x19ca
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19d0
        C_ADDI           R1, 1   # 0x19d4
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19d6
        MOVI             R0, 1   # 0x19da
        LD_PRED_LOCAL    1, 56   # 0x19de
        BRA_PRED         4, L1b2a   # 0x19e2
        C_BRA            L1a7a   # 0x19e6
L19e8:  C_SUB            R0, R2   # 0x19e8
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x19ea
        SETP_LT_NPI      P0, R0, R0, 96   # 0x19ee
        BRA_PRED         0, L1a08   # 0x19f2
        ADDI48           R0, R10, 27324   # 0x19f6
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19fc
        C_ADDI           R1, 1   # 0x1a00
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a02
        C_BRA            L1a3a   # 0x1a06
L1a08:  ADDI             R1, R0, 1   # 0x1a08
        ST_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1a0c
        MOVI             R1, 12   # 0x1a10
        MADLO            R0, R0, R1, R10   # 0x1a14
        ADDI48           R1, R0, 19208   # 0x1a18
        MOVI             R2, 0   # 0x1a1e
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a22
        ADDI48           R1, R0, 19204   # 0x1a26
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a2c
        ADDI48           R0, R0, 19200   # 0x1a30
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1a36
L1a3a:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1a3a
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1a3e
        LD_LOCAL         R0, 76   # 0x1a42
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a46
        LD_LOCAL         R1, 80   # 0x1a4a
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1a4e
        C_MOV            R1, R9   # 0x1a52
        C_MOV            R2, R10   # 0x1a54
        CALL             R14, 127915   # 0x1a56
        LD_LOCAL         R10, 40   # 0x1a5a
        LD_LOCAL         R9, 36   # 0x1a5e
        MOVI             R0, 7   # 0x1a62
        LD_LOCAL         R15, 32   # 0x1a66
L1a6a:  ADDI             R15, R15, -1   # 0x1a6a
L1a6e:  LD_PRED_LOCAL    1, 56   # 0x1a6e
        LD_LOCAL         R6, 52   # 0x1a72
        BRA_PRED         4, L1b2a   # 0x1a76
L1a7a:  SHLI             R0, R15, 4   # 0x1a7a
        LD_LOCAL         R1, 64   # 0x1a7e
        ADD              R4, R1, R0, R0   # 0x1a82
        ADDI             R13, R15, -1   # 0x1a86
L1a8a:  SHLI             R0, R13, 4   # 0x1a8a
        C_ADD            R0, R10   # 0x1a8e
        ADDI48           R0, R0, 17664   # 0x1a90
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a96
        ADDI             R1, R0, -19   # 0x1a9a
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x1a9e
        MOVI             R3, 1   # 0x1aa2
        SEL              R1, 0, R1, R3, R0   # 0x1aa6
        ADDI             R2, R0, -22   # 0x1aaa
        SETP_LT_U_NPI    P0, R0, R2, 16   # 0x1aae
        MOVI             R2, 0   # 0x1ab2
        SEL              R1, 0, R1, R2, R0   # 0x1ab6
        ANDI             R0, R0, -2   # 0x1aba
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x1abe
        MOV_P            R1, 0, R3, R0, R0   # 0x1ac2
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1ac6
        BRA_PRED         0, L1af2   # 0x1aca
        C_MOV            R1, R9   # 0x1ace
        C_MOV            R2, R10   # 0x1ad0
        C_MOV            R3, R9   # 0x1ad2
        ST_LOCAL         R4, 32   # 0x1ad4
        CALL             R14, 129005   # 0x1ad8
        LD_LOCAL         R4, 32   # 0x1adc
        LD_LOCAL         R10, 40   # 0x1ae0
        LD_LOCAL         R9, 36   # 0x1ae4
        ADDI             R4, R4, -16   # 0x1ae8
        ADDI             R13, R13, -1   # 0x1aec
        C_BRA            L1a8a   # 0x1af0
L1af2:  SETP_NE_NPI      P0, R0, R13, 0   # 0x1af2
        LD_LOCAL         R6, 52   # 0x1af6
        BRA_PRED         0, L1b12   # 0x1afa
        LD_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1afe
        MOVI             R0, 1   # 0x1b02
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1b06
        MOVI             R15, 1   # 0x1b0a
        BRA_PRED         0, L1b2a   # 0x1b0e
L1b12:  ADDI             R15, R13, 1   # 0x1b12
        ADDI48           R0, R10, 27324   # 0x1b16
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b1c
        C_ADDI           R1, 1   # 0x1b20
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b22
        MOVI             R0, 1   # 0x1b26
L1b2a:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x1b2a
        BRA_PRED         0, L136c   # 0x1b2e
        SETP_EQ_NPI      P0, R0, R0, 6   # 0x1b32
        MOVI             R1, 96   # 0x1b36
        LD_LOCAL         R11, 48   # 0x1b3a
        BRA_PRED         4, L1b56   # 0x1b3e
L1b42:  BRA              L0efa   # 0x1b42
L1b46:  ADDI48           R0, R10, 27324   # 0x1b46
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b4c
        C_ADDI           R1, 1   # 0x1b50
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b52
L1b56:  LD_LOCAL         R14, 92   # 0x1b56
        C_RET            224   # 0x1b5a
        ST_LOCAL         R14, 164   # 0x1b5c
        ST_LOCAL         R3, 160   # 0x1b60
        ST_LOCAL         R1, 128   # 0x1b64
        ADDI48           R0, R2, 16384   # 0x1b68
        MOVI             R3, 0   # 0x1b6e
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b72
        ADDI48           R0, R2, 27284   # 0x1b76
        ST_LOCAL         R0, 148   # 0x1b7c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b80
        ADDI48           R3, R2, 16388   # 0x1b84
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b8a
        ADDI48           R0, R2, 27292   # 0x1b8e
        ST_LOCAL         R0, 152   # 0x1b94
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b98
        ADDI48           R3, R2, 16392   # 0x1b9c
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1ba2
        ADDI48           R0, R2, 27336   # 0x1ba6
        ST_LOCAL         R0, 140   # 0x1bac
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bb0
        ADDI48           R3, R2, 27328   # 0x1bb4
        ST_LOCAL         R3, 136   # 0x1bba
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bbe
        ADDI48           R0, R2, 27340   # 0x1bc2
        ST_LOCAL         R0, 144   # 0x1bc8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bcc
        ADDI48           R3, R2, 27332   # 0x1bd0
        ST_LOCAL         R3, 124   # 0x1bd6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bda
        ADDI48           R3, R2, 27288   # 0x1bde
        ST_LOCAL         R2, 132   # 0x1be4
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1be8
        C_ADDI           R0, 1   # 0x1bec
        ST_LOCAL         R3, 156   # 0x1bee
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bf2
        CALL             R14, 127707   # 0x1bf6
        LD_LOCAL         R11, 136   # 0x1bfa
        LD_LOCAL         R10, 128   # 0x1bfe
        LD_LOCAL         R9, 132   # 0x1c02
        ADDI48           R0, R9, 27324   # 0x1c06
        ST_LOCAL         R0, 120   # 0x1c0c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c10
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c14
        BRA_PRED         0, L2e5a   # 0x1c18
        MOVI             R13, 20   # 0x1c1c
        MOVI             R14, 65535   # 0x1c20
        MOVI             R15, 4094   # 0x1c24
        MOVI48           R8, 4294967295   # 0x1c28
        MOVI             R7, 1   # 0x1c2e
L1c32:  LD_GLOBAL_IDX    R4, R10, R11, 0, 0   # 0x1c32
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c36
        BRA_PRED         0, L1c7e   # 0x1c3a
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c3e
        ADDI48           R6, R9, 27360   # 0x1c42
        ADDI48           R5, R9, 27352   # 0x1c48
        ADDI48           R0, R9, 27356   # 0x1c4e
        ST_LOCAL         R0, 100   # 0x1c54
        ST_LOCAL         R6, 108   # 0x1c58
        ST_LOCAL         R5, 104   # 0x1c5c
        BRA_PRED         0, L1c9e   # 0x1c60
        MADLO            R0, R7, R13, R9   # 0x1c64
        ADDI48           R0, R0, 16364   # 0x1c68
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c6e
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1c72
        BRA_PRED         4, L1c86   # 0x1c76
        BRA              L27fa   # 0x1c7a
L1c7e:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c7e
        BRA_PRED         0, L1cea   # 0x1c82
L1c86:  MOVI             R0, 1   # 0x1c86
        LD_LOCAL         R1, 120   # 0x1c8a
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1c8e
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1c92
        BRA_PRED         4, L2e42   # 0x1c96
        BRA              L2e4a   # 0x1c9a
L1c9e:  ST_LOCAL         R7, 116   # 0x1c9e
        MOVI             R0, 3   # 0x1ca2
        SETP_LT_NP       P0, R0, R0, R4   # 0x1ca6
        LD_LOCAL         R1, 140   # 0x1caa
        LD_LOCAL         R7, 124   # 0x1cae
        BRA_PRED         4, L1d7c   # 0x1cb2
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1cb6
        BRA_PRED         0, L1cce   # 0x1cba
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1cbe
        BRA_PRED         0, L1ec8   # 0x1cc2
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1cc6
        BRA_PRED         0, L1fc6   # 0x1cca
L1cce:  LD_LOCAL         R0, 116   # 0x1cce
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1cd2
        BRA_PRED         0, L1f32   # 0x1cd6
        MOVI             R0, 1   # 0x1cda
        LD_LOCAL         R1, 120   # 0x1cde
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1ce2
        BRA              L2e36   # 0x1ce6
L1cea:  MADLO            R0, R7, R13, R9   # 0x1cea
        ADDI48           R1, R0, 16384   # 0x1cee
        MOVI             R2, 1   # 0x1cf4
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1cf8
        LD_LOCAL         R1, 148   # 0x1cfc
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d00
        ADDI48           R2, R0, 16388   # 0x1d04
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1d0a
        ADDI48           R0, R0, 16392   # 0x1d0e
        LD_LOCAL         R1, 152   # 0x1d14
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d18
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1d1c
        LD_LOCAL         R0, 140   # 0x1d20
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d24
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d28
        LD_LOCAL         R0, 144   # 0x1d2c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d30
        LD_LOCAL         R1, 124   # 0x1d34
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d38
        LD_LOCAL         R1, 156   # 0x1d3c
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d40
        C_ADDI           R0, 1   # 0x1d44
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d46
        C_MOV            R1, R10   # 0x1d4a
        C_MOV            R2, R9   # 0x1d4c
        ST_LOCAL         R7, 116   # 0x1d4e
        CALL             R14, 127533   # 0x1d52
        LD_LOCAL         R7, 116   # 0x1d56
        MOVI48           R8, 4294967295   # 0x1d5a
        MOVI             R15, 4094   # 0x1d60
        MOVI             R14, 65535   # 0x1d64
        MOVI             R13, 20   # 0x1d68
        LD_LOCAL         R11, 136   # 0x1d6c
        LD_LOCAL         R10, 128   # 0x1d70
        LD_LOCAL         R9, 132   # 0x1d74
        BRA              L22a6   # 0x1d78
L1d7c:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d7c
        BRA_PRED         0, L1f9a   # 0x1d80
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d84
        BRA_PRED         4, L1fc6   # 0x1d88
        LD_LOCAL         R0, 144   # 0x1d8c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d90
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1d94
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d98
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d9c
        C_MOV            R1, R10   # 0x1da0
        C_MOV            R2, R9   # 0x1da2
        CALL             R14, 127492   # 0x1da4
        LD_LOCAL         R11, 136   # 0x1da8
        LD_LOCAL         R10, 128   # 0x1dac
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1db0
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1db4
        BRA_PRED         4, L22b8   # 0x1db8
        LD_LOCAL         R0, 144   # 0x1dbc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dc0
        LD_LOCAL         R2, 124   # 0x1dc4
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1dc8
        ST_LOCAL         R1, 112   # 0x1dcc
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x1dd0
        LD_LOCAL         R0, 140   # 0x1dd4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dd8
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1ddc
        C_MOV            R1, R10   # 0x1de0
        LD_LOCAL         R2, 132   # 0x1de2
        CALL             R14, 127459   # 0x1de6
        LD_LOCAL         R11, 136   # 0x1dea
        LD_LOCAL         R10, 128   # 0x1dee
        LD_GLOBAL_IDX    R12, R10, R11, 0, 0   # 0x1df2
        SETP_NE_NPI      P0, R0, R12, 16   # 0x1df6
        BRA_PRED         0, L1e40   # 0x1dfa
        LD_LOCAL         R0, 140   # 0x1dfe
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e02
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1e06
        LD_LOCAL         R0, 144   # 0x1e0a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e0e
        LD_LOCAL         R1, 124   # 0x1e12
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1e16
        C_MOV            R1, R10   # 0x1e1a
        LD_LOCAL         R2, 132   # 0x1e1c
        ST_LOCAL         R12, 168   # 0x1e20
        CALL             R14, 127428   # 0x1e24
        LD_LOCAL         R1, 128   # 0x1e28
        LD_LOCAL         R2, 132   # 0x1e2c
        CALL             R14, 129075   # 0x1e30
        LD_LOCAL         R12, 168   # 0x1e34
        LD_LOCAL         R11, 136   # 0x1e38
        LD_LOCAL         R10, 128   # 0x1e3c
L1e40:  MOVI             R0, 24   # 0x1e40
        LD_LOCAL         R1, 112   # 0x1e44
        LD_LOCAL         R9, 132   # 0x1e48
        MADLO            R0, R1, R0, R9   # 0x1e4c
        LD_LOCAL         R3, 152   # 0x1e50
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x1e54
        ADDI             R2, R1, 1   # 0x1e58
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1e5c
        LD_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x1e60
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e64
        LD_LOCAL         R7, 124   # 0x1e68
        MOVI             R13, 20   # 0x1e6c
        MOVI             R14, 65535   # 0x1e70
        MOVI             R15, 4094   # 0x1e74
        MOVI48           R8, 4294967295   # 0x1e78
        LD_LOCAL         R6, 108   # 0x1e7e
        BRA_PRED         0, L1eb6   # 0x1e82
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e86
        BRA_PRED         0, L1ea2   # 0x1e8a
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x1e8e
        LD_LOCAL         R5, 156   # 0x1e92
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x1e96
        SETP_NE_NP       P0, R0, R4, R5   # 0x1e9a
        BRA_PRED         4, L1eb6   # 0x1e9e
L1ea2:  LD_LOCAL         R4, 148   # 0x1ea2
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1ea6
        MOVI             R5, 256   # 0x1eaa
        SETP_LT_NP       P0, R0, R4, R5   # 0x1eae
        BRA_PRED         0, L2462   # 0x1eb2
L1eb6:  LD_LOCAL         R4, 120   # 0x1eb6
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1eba
        C_ADDI           R3, 1   # 0x1ebe
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1ec0
        BRA              L24c2   # 0x1ec4
L1ec8:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1ec8
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1ecc
        LD_LOCAL         R0, 144   # 0x1ed0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ed4
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1ed8
        C_MOV            R1, R10   # 0x1edc
        C_MOV            R2, R9   # 0x1ede
        CALL             R14, 127334   # 0x1ee0
        LD_LOCAL         R1, 128   # 0x1ee4
        LD_LOCAL         R2, 132   # 0x1ee8
        CALL             R14, 128981   # 0x1eec
        LD_LOCAL         R6, 108   # 0x1ef0
        LD_LOCAL         R10, 128   # 0x1ef4
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1ef8
        MOVI             R0, 4095   # 0x1efc
        SETP_LT_NP       P0, R0, R0, R1   # 0x1f00
        BRA_PRED         0, L20be   # 0x1f04
        LD_LOCAL         R0, 100   # 0x1f08
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f0c
        SHLI             R0, R0, 16   # 0x1f10
        LD_LOCAL         R5, 104   # 0x1f14
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1f18
        SHRI             R3, R2, 16   # 0x1f1c
        C_OR             R0, R3   # 0x1f20
        MOVI             R14, 65535   # 0x1f22
        C_AND            R2, R14   # 0x1f26
        C_ADD            R1, R2   # 0x1f28
        MOVI             R2, 11   # 0x1f2a
        BRA              L2098   # 0x1f2e
L1f32:  ST_LOCAL         R4, 168   # 0x1f32
        LD_LOCAL         R0, 144   # 0x1f36
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f3a
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f3e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f42
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f46
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1f4a
        ST_LOCAL         R0, 112   # 0x1f4e
        C_MOV            R1, R10   # 0x1f52
        C_MOV            R2, R9   # 0x1f54
        CALL             R14, 127275   # 0x1f56
        LD_LOCAL         R3, 136   # 0x1f5a
        LD_LOCAL         R1, 128   # 0x1f5e
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f62
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1f66
        BRA_PRED         4, L20f2   # 0x1f6a
        LD_LOCAL         R0, 140   # 0x1f6e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f72
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f76
        LD_LOCAL         R0, 144   # 0x1f7a
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f7e
        LD_LOCAL         R2, 124   # 0x1f82
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f86
        LD_LOCAL         R2, 132   # 0x1f8a
        CALL             R14, 127247   # 0x1f8e
        LD_LOCAL         R1, 128   # 0x1f92
        BRA              L2100   # 0x1f96
L1f9a:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f9a
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1f9e
        BRA_PRED         0, L1fc6   # 0x1fa2
        LD_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1fa6
        MOVI             R1, 24   # 0x1faa
        MADLO            R0, R0, R1, R9   # 0x1fae
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x1fb2
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1fb6
        BRA_PRED         0, L22f4   # 0x1fba
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x1fbe
        BRA              L2304   # 0x1fc2
L1fc6:  ANDI             R0, R4, -2   # 0x1fc6
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1fca
        BRA_PRED         0, L204a   # 0x1fce
        LD_LOCAL         R1, 116   # 0x1fd2
L1fd6:  C_MOV            R3, R1   # 0x1fd6
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1fd8
        BRA_PRED         0, L22e4   # 0x1fdc
        ADDI             R1, R3, -1   # 0x1fe0
        MADLO            R0, R1, R13, R9   # 0x1fe4
        ADDI48           R2, R0, 16384   # 0x1fe8
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x1fee
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x1ff2
        BRA_PRED         4, L1fd6   # 0x1ff6
        SETP_NE_NPI      P0, R0, R4, 9   # 0x1ffa
        ST_LOCAL         R3, 112   # 0x1ffe
        BRA_PRED         0, L2428   # 0x2002
        ADDI48           R0, R0, 16392   # 0x2006
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x200c
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2010
        MOVI             R1, 4095   # 0x2014
        SETP_LT_NP       P0, R0, R1, R2   # 0x2018
        LD_LOCAL         R8, 100   # 0x201c
        BRA_PRED         0, L2596   # 0x2020
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2024
        SHLI             R1, R1, 16   # 0x2028
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x202c
        SHRI             R4, R3, 16   # 0x2030
        C_OR             R1, R4   # 0x2034
        C_AND            R3, R14   # 0x2036
        C_ADD            R2, R3   # 0x2038
        MOVI             R3, 7   # 0x203a
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x203e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2042
        BRA              L25a2   # 0x2046
L204a:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x204a
        BRA_PRED         0, L2780   # 0x204e
        C_MOV            R1, R10   # 0x2052
        C_MOV            R2, R9   # 0x2054
        CALL             R14, 128800   # 0x2056
        LD_LOCAL         R6, 108   # 0x205a
        LD_LOCAL         R10, 128   # 0x205e
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2062
        MOVI             R0, 4095   # 0x2066
        SETP_LT_NP       P0, R0, R0, R1   # 0x206a
        BRA_PRED         0, L20be   # 0x206e
        LD_LOCAL         R0, 100   # 0x2072
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2076
        SHLI             R0, R0, 16   # 0x207a
        LD_LOCAL         R5, 104   # 0x207e
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2082
        SHRI             R3, R2, 16   # 0x2086
        C_OR             R0, R3   # 0x208a
        MOVI             R14, 65535   # 0x208c
        C_AND            R2, R14   # 0x2090
        C_ADD            R1, R2   # 0x2092
        MOVI             R2, 5   # 0x2094
L2098:  SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x2098
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x209c
        LD_LOCAL         R9, 132   # 0x20a0
        LD_LOCAL         R11, 136   # 0x20a4
        LD_LOCAL         R7, 124   # 0x20a8
        MOVI             R13, 20   # 0x20ac
        MOVI             R15, 4094   # 0x20b0
        MOVI48           R8, 4294967295   # 0x20b4
        BRA              L258a   # 0x20ba
L20be:  LD_LOCAL         R2, 120   # 0x20be
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20c2
        C_ADDI           R0, 1   # 0x20c6
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20c8
        LD_LOCAL         R9, 132   # 0x20cc
        LD_LOCAL         R11, 136   # 0x20d0
        LD_LOCAL         R7, 124   # 0x20d4
        MOVI             R13, 20   # 0x20d8
        MOVI             R14, 65535   # 0x20dc
        MOVI             R15, 4094   # 0x20e0
        MOVI48           R8, 4294967295   # 0x20e4
        LD_LOCAL         R5, 104   # 0x20ea
        BRA              L258a   # 0x20ee
L20f2:  LD_LOCAL         R2, 120   # 0x20f2
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20f6
        C_ADDI           R0, 1   # 0x20fa
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x20fc
L2100:  LD_LOCAL         R2, 132   # 0x2100
        CALL             R14, 128713   # 0x2104
        LD_LOCAL         R10, 128   # 0x2108
        LD_LOCAL         R11, 136   # 0x210c
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2110
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x2114
        BRA_PRED         4, L214c   # 0x2118
        LD_LOCAL         R0, 140   # 0x211c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2120
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2124
        LD_LOCAL         R0, 144   # 0x2128
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x212c
        LD_LOCAL         R1, 124   # 0x2130
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2134
        C_MOV            R1, R10   # 0x2138
        LD_LOCAL         R2, 132   # 0x213a
        CALL             R14, 127031   # 0x213e
        LD_LOCAL         R11, 136   # 0x2142
        LD_LOCAL         R10, 128   # 0x2146
        C_BRA            L215a   # 0x214a
L214c:  LD_LOCAL         R1, 120   # 0x214c
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2150
        C_ADDI           R0, 1   # 0x2154
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2156
L215a:  MOVI             R13, 20   # 0x215a
        MOVI             R14, 65535   # 0x215e
        MOVI             R15, 4094   # 0x2162
        MOVI48           R8, 4294967295   # 0x2166
        LD_LOCAL         R7, 116   # 0x216c
        LD_LOCAL         R6, 108   # 0x2170
        LD_LOCAL         R5, 104   # 0x2174
        LD_LOCAL         R0, 168   # 0x2178
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x217c
        MOVI             R0, 4   # 0x2180
        MOVI             R1, 2   # 0x2184
        SEL              R1, 0, R1, R0, R0   # 0x2188
        LD_LOCAL         R9, 132   # 0x218c
        MADLO            R0, R7, R13, R9   # 0x2190
        ADDI48           R2, R0, 16384   # 0x2194
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x219a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x219e
        MOVI             R1, 4095   # 0x21a2
        SETP_LT_NP       P0, R0, R1, R3   # 0x21a6
        BRA_PRED         0, L21d6   # 0x21aa
        LD_LOCAL         R1, 100   # 0x21ae
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x21b2
        SHLI             R1, R1, 16   # 0x21b6
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x21ba
        SHRI             R4, R2, 16   # 0x21be
        C_OR             R1, R4   # 0x21c2
        C_AND            R2, R14   # 0x21c4
        C_ADD            R2, R3   # 0x21c6
        MOVI             R3, 6   # 0x21c8
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x21cc
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21d0
        C_BRA            L21e4   # 0x21d4
L21d6:  LD_LOCAL         R2, 120   # 0x21d6
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21da
        C_ADDI           R1, 1   # 0x21de
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21e0
L21e4:  ADDI             R1, R3, 1   # 0x21e4
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x21e8
        MOVI48           R2, 4294967293   # 0x21ec
        C_SUB            R2, R3   # 0x21f2
        SETP_LT_NP       P0, R0, R15, R3   # 0x21f4
        BRA_PRED         0, L2220   # 0x21f8
        LD_LOCAL         R3, 100   # 0x21fc
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2200
        SHLI             R3, R3, 16   # 0x2204
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2208
        SHRI             R5, R4, 16   # 0x220c
        C_OR             R3, R5   # 0x2210
        C_AND            R4, R14   # 0x2212
        C_ADD            R4, R1   # 0x2214
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2216
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x221a
        C_BRA            L2230   # 0x221e
L2220:  LD_LOCAL         R4, 120   # 0x2220
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2224
        C_ADDI           R3, 1   # 0x2228
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x222a
        C_MOV            R4, R1   # 0x222e
L2230:  ADDI             R3, R4, 1   # 0x2230
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2234
        SETP_LT_NP       P0, R0, R15, R4   # 0x2238
        BRA_PRED         0, L226e   # 0x223c
        LD_LOCAL         R4, 100   # 0x2240
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2244
        SHLI             R4, R4, 16   # 0x2248
        LD_LOCAL         R5, 104   # 0x224c
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2250
        SHRI             R6, R5, 16   # 0x2254
        C_OR             R4, R6   # 0x2258
        LD_LOCAL         R6, 108   # 0x225a
        C_AND            R5, R14   # 0x225e
        C_ADD            R3, R5   # 0x2260
        C_SHRI           R2, 8   # 0x2262
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2264
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2268
        C_BRA            L227c   # 0x226c
L226e:  LD_LOCAL         R4, 120   # 0x226e
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2272
        C_ADDI           R2, 1   # 0x2276
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2278
L227c:  LD_LOCAL         R4, 112   # 0x227c
        ADDI             R2, R3, 1   # 0x2280
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2284
        ADDI48           R2, R0, 16396   # 0x2288
        ST_GLOBAL_IDX    R8, R10, R2, 0, 0   # 0x228e
        ADDI48           R2, R0, 16392   # 0x2292
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x2298
        ADDI48           R0, R0, 16388   # 0x229c
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22a2
L22a6:  MOVI             R0, 3   # 0x22a6
        C_ADDI           R7, 1   # 0x22aa
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x22ac
        BRA_PRED         4, L2e42   # 0x22b0
        BRA              L2e4a   # 0x22b4
L22b8:  LD_LOCAL         R1, 120   # 0x22b8
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22bc
        C_ADDI           R0, 1   # 0x22c0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22c2
        MOVI             R0, 1   # 0x22c6
        LD_LOCAL         R9, 132   # 0x22ca
        MOVI             R13, 20   # 0x22ce
        MOVI             R14, 65535   # 0x22d2
        MOVI             R15, 4094   # 0x22d6
        MOVI48           R8, 4294967295   # 0x22da
        BRA              L2e36   # 0x22e0
L22e4:  LD_LOCAL         R0, 120   # 0x22e4
        MOVI             R1, 1   # 0x22e8
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22ec
        BRA              L2774   # 0x22f0
L22f4:  LD_LOCAL         R0, 120   # 0x22f4
        MOVI             R1, 1   # 0x22f8
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22fc
        MOVI             R0, 0   # 0x2300
L2304:  ST_LOCAL         R0, 112   # 0x2304
        LD_LOCAL         R1, 144   # 0x2308
        MOVI             R0, 16   # 0x230c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2310
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2314
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2318
        C_MOV            R1, R10   # 0x231c
        C_MOV            R2, R9   # 0x231e
        CALL             R14, 126790   # 0x2320
        LD_LOCAL         R0, 128   # 0x2324
        LD_LOCAL         R1, 140   # 0x2328
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x232c
        LD_LOCAL         R1, 128   # 0x2330
        LD_LOCAL         R2, 136   # 0x2334
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2338
        LD_LOCAL         R0, 128   # 0x233c
        LD_LOCAL         R1, 144   # 0x2340
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2344
        LD_LOCAL         R1, 128   # 0x2348
        LD_LOCAL         R2, 124   # 0x234c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2350
        LD_LOCAL         R1, 128   # 0x2354
        LD_LOCAL         R2, 132   # 0x2358
        CALL             R14, 126760   # 0x235c
        LD_LOCAL         R1, 128   # 0x2360
        LD_LOCAL         R2, 132   # 0x2364
        CALL             R14, 128407   # 0x2368
        LD_LOCAL         R10, 128   # 0x236c
        LD_LOCAL         R6, 108   # 0x2370
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2374
        MOVI             R1, 4095   # 0x2378
        SETP_LT_NP       P0, R0, R1, R0   # 0x237c
        BRA_PRED         0, L23be   # 0x2380
        LD_LOCAL         R1, 100   # 0x2384
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2388
        SHLI             R1, R1, 16   # 0x238c
        LD_LOCAL         R5, 104   # 0x2390
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2394
        SHRI             R3, R2, 16   # 0x2398
        C_OR             R1, R3   # 0x239c
        MOVI             R14, 65535   # 0x239e
        C_AND            R2, R14   # 0x23a2
        C_ADD            R0, R2   # 0x23a4
        MOVI             R2, 4   # 0x23a6
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x23aa
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x23ae
        MOVI             R15, 4094   # 0x23b2
        MOVI48           R8, 4294967295   # 0x23b6
        C_BRA            L23de   # 0x23bc
L23be:  LD_LOCAL         R2, 120   # 0x23be
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23c2
        C_ADDI           R1, 1   # 0x23c6
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23c8
        MOVI             R14, 65535   # 0x23cc
        MOVI             R15, 4094   # 0x23d0
        MOVI48           R8, 4294967295   # 0x23d4
        LD_LOCAL         R5, 104   # 0x23da
L23de:  ADDI             R1, R0, 1   # 0x23de
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x23e2
        SETP_LT_NP       P0, R0, R15, R0   # 0x23e6
        LD_LOCAL         R9, 132   # 0x23ea
        LD_LOCAL         R11, 136   # 0x23ee
        LD_LOCAL         R7, 124   # 0x23f2
        MOVI             R13, 20   # 0x23f6
        BRA_PRED         0, L257c   # 0x23fa
        LD_LOCAL         R0, 100   # 0x23fe
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2402
        SHLI             R0, R0, 16   # 0x2406
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x240a
        SHRI             R3, R2, 16   # 0x240e
        C_OR             R0, R3   # 0x2412
        C_AND            R2, R14   # 0x2414
        C_ADD            R1, R2   # 0x2416
        LD_LOCAL         R2, 112   # 0x2418
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x241c
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2420
        BRA              L258a   # 0x2424
L2428:  LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2428
        MOVI             R1, 4095   # 0x242c
        SETP_LT_NP       P0, R0, R1, R3   # 0x2430
        LD_LOCAL         R8, 100   # 0x2434
        BRA_PRED         0, L25d8   # 0x2438
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x243c
        SHLI             R1, R1, 16   # 0x2440
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2444
        SHRI             R4, R2, 16   # 0x2448
        C_OR             R1, R4   # 0x244c
        C_AND            R2, R14   # 0x244e
        C_ADD            R2, R3   # 0x2450
        MOVI             R3, 7   # 0x2452
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2456
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x245a
        BRA              L25e4   # 0x245e
L2462:  ADDI             R5, R4, 1   # 0x2462
        LD_LOCAL         R6, 148   # 0x2466
        ST_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x246a
        LD_LOCAL         R6, 108   # 0x246e
        C_SHLI           R4, 4   # 0x2472
        C_ADD            R4, R9   # 0x2474
        ADDI48           R5, R4, 12292   # 0x2476
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x247c
        ADDI48           R3, R4, 12288   # 0x2480
        LD_LOCAL         R5, 112   # 0x2486
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x248a
        LD_GLOBAL_IDX    R3, R10, R0, 0, 16   # 0x248e
        ADDI48           R5, R4, 12296   # 0x2492
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2498
        ADDI48           R3, R4, 12300   # 0x249c
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x24a2
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24a6
        ST_GLOBAL_IDX    R1, R10, R0, 0, 16   # 0x24aa
        MOVI             R3, 4   # 0x24ae
        ST_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x24b2
        LD_LOCAL         R3, 156   # 0x24b6
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x24ba
        ST_GLOBAL_IDX    R3, R10, R0, 0, 20   # 0x24be
L24c2:  ADDI48           R3, R9, 27296   # 0x24c2
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24c8
        SETP_LT_NP       P0, R0, R1, R4   # 0x24cc
        LD_LOCAL         R5, 104   # 0x24d0
        BRA_PRED         0, L24dc   # 0x24d4
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x24d8
L24dc:  MOVI             R2, 255   # 0x24dc
        SETP_LT_NP       P0, R0, R1, R2   # 0x24e0
        BRA_PRED         0, L24f6   # 0x24e4
        LD_LOCAL         R2, 120   # 0x24e8
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24ec
        C_ADDI           R1, 1   # 0x24f0
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24f2
L24f6:  SETP_NE_NPI      P0, R0, R12, 16   # 0x24f6
        BRA_PRED         0, L2780   # 0x24fa
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x24fe
        MOVI             R1, 4095   # 0x2502
        SETP_LT_NP       P0, R0, R1, R2   # 0x2506
        BRA_PRED         0, L2536   # 0x250a
        LD_LOCAL         R1, 100   # 0x250e
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2512
        SHLI             R1, R1, 16   # 0x2516
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x251a
        SHRI             R4, R3, 16   # 0x251e
        C_OR             R1, R4   # 0x2522
        C_AND            R3, R14   # 0x2524
        C_ADD            R2, R3   # 0x2526
        MOVI             R3, 4   # 0x2528
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x252c
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2530
        C_BRA            L2544   # 0x2534
L2536:  LD_LOCAL         R3, 120   # 0x2536
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x253a
        C_ADDI           R1, 1   # 0x253e
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2540
L2544:  ADDI             R1, R2, 1   # 0x2544
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2548
        SETP_LT_NP       P0, R0, R15, R2   # 0x254c
        BRA_PRED         0, L257c   # 0x2550
        LD_LOCAL         R2, 100   # 0x2554
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2558
        SHLI             R2, R2, 16   # 0x255c
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2560
        SHRI             R4, R3, 16   # 0x2564
        C_OR             R2, R4   # 0x2568
        C_AND            R3, R14   # 0x256a
        C_ADD            R1, R3   # 0x256c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x256e
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2572
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2576
        C_BRA            L258a   # 0x257a
L257c:  LD_LOCAL         R2, 120   # 0x257c
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2580
        C_ADDI           R0, 1   # 0x2584
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2586
L258a:  ADDI             R0, R1, 1   # 0x258a
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x258e
        BRA              L2780   # 0x2592
L2596:  LD_LOCAL         R1, 120   # 0x2596
        MOVI             R3, 1   # 0x259a
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x259e
L25a2:  ADDI             R1, R2, 1   # 0x25a2
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25a6
        SETP_LT_NP       P0, R0, R15, R2   # 0x25aa
        C_SUB            R0, R2   # 0x25ae
        ADDI             R0, R0, -3   # 0x25b0
        BRA_PRED         0, L261c   # 0x25b4
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x25b8
        SHLI             R2, R2, 16   # 0x25bc
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x25c0
        SHRI             R4, R3, 16   # 0x25c4
        C_OR             R2, R4   # 0x25c8
        C_AND            R3, R14   # 0x25ca
        C_ADD            R1, R3   # 0x25cc
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x25ce
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25d2
        C_BRA            L262a   # 0x25d6
L25d8:  LD_LOCAL         R1, 120   # 0x25d8
        MOVI             R2, 1   # 0x25dc
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x25e0
L25e4:  ADDI             R1, R3, 1   # 0x25e4
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25e8
        MOVI48           R2, 4294967293   # 0x25ec
        C_SUB            R2, R3   # 0x25f2
        SETP_LT_NP       P0, R0, R15, R3   # 0x25f4
        BRA_PRED         0, L265c   # 0x25f8
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x25fc
        SHLI             R3, R3, 16   # 0x2600
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2604
        SHRI             R5, R4, 16   # 0x2608
        C_OR             R3, R5   # 0x260c
        C_AND            R4, R14   # 0x260e
        C_ADD            R4, R1   # 0x2610
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2612
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2616
        C_BRA            L266c   # 0x261a
L261c:  LD_LOCAL         R3, 120   # 0x261c
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2620
        C_ADDI           R2, 1   # 0x2624
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2626
L262a:  ADDI             R2, R1, 1   # 0x262a
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x262e
        SETP_LT_NP       P0, R0, R15, R1   # 0x2632
        BRA_PRED         0, L26a8   # 0x2636
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x263a
        SHLI             R1, R1, 16   # 0x263e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2642
        SHRI             R4, R3, 16   # 0x2646
        C_OR             R1, R4   # 0x264a
        C_AND            R3, R14   # 0x264c
        C_ADD            R2, R3   # 0x264e
        C_SHRI           R0, 8   # 0x2650
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2652
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2656
        C_BRA            L26b6   # 0x265a
L265c:  LD_LOCAL         R4, 120   # 0x265c
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2660
        C_ADDI           R3, 1   # 0x2664
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2666
        C_MOV            R4, R1   # 0x266a
L266c:  ADDI             R3, R4, 1   # 0x266c
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2670
        SETP_LT_NP       P0, R0, R15, R4   # 0x2674
        BRA_PRED         0, L26c4   # 0x2678
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x267c
        SHLI             R4, R4, 16   # 0x2680
        LD_LOCAL         R15, 104   # 0x2684
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2688
        SHRI             R6, R5, 16   # 0x268c
        C_OR             R4, R6   # 0x2690
        LD_LOCAL         R6, 108   # 0x2692
        C_AND            R5, R14   # 0x2696
        C_ADD            R3, R5   # 0x2698
        C_MOV            R5, R15   # 0x269a
        C_SHRI           R2, 8   # 0x269c
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x269e
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x26a2
        C_BRA            L26d6   # 0x26a6
L26a8:  LD_LOCAL         R1, 120   # 0x26a8
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x26ac
        C_ADDI           R0, 1   # 0x26b0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x26b2
L26b6:  LD_LOCAL         R1, 140   # 0x26b6
        ADDI             R0, R2, 1   # 0x26ba
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x26be
        C_BRA            L272a   # 0x26c2
L26c4:  LD_LOCAL         R4, 120   # 0x26c4
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26c8
        C_ADDI           R2, 1   # 0x26cc
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x26ce
        LD_LOCAL         R5, 104   # 0x26d2
L26d6:  ADDI             R2, R3, 1   # 0x26d6
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x26da
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x26de
        SHLI             R2, R2, 16   # 0x26e2
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26e6
        SHRI             R4, R3, 16   # 0x26ea
        C_OR             R2, R4   # 0x26ee
        ADDI48           R0, R0, 16396   # 0x26f0
        C_AND            R3, R14   # 0x26f6
        C_ADD            R3, R1   # 0x26f8
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x26fa
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 0   # 0x26fe
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2702
        SHLI             R2, R2, 16   # 0x2706
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x270a
        SHRI             R4, R3, 16   # 0x270e
        C_OR             R2, R4   # 0x2712
        C_AND            R3, R14   # 0x2714
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2716
        C_SHRI           R4, 8   # 0x271a
        C_ADD            R3, R1   # 0x271c
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 1   # 0x271e
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2722
        LD_LOCAL         R1, 140   # 0x2726
L272a:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x272a
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x272e
        LD_LOCAL         R0, 144   # 0x2732
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2736
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x273a
        C_MOV            R1, R10   # 0x273e
        C_MOV            R2, R9   # 0x2740
        CALL             R14, 126261   # 0x2742
        LD_LOCAL         R7, 124   # 0x2746
        LD_LOCAL         R11, 136   # 0x274a
        LD_LOCAL         R10, 128   # 0x274e
        LD_LOCAL         R9, 132   # 0x2752
        MOVI             R13, 20   # 0x2756
        MOVI             R14, 65535   # 0x275a
        MOVI             R15, 4094   # 0x275e
        MOVI48           R8, 4294967295   # 0x2762
        LD_LOCAL         R6, 108   # 0x2768
        LD_LOCAL         R5, 104   # 0x276c
        LD_LOCAL         R3, 112   # 0x2770
L2774:  MOVI             R0, 1   # 0x2774
        SETP_LT_NP       P0, R0, R0, R3   # 0x2778
        BRA_PRED         4, L2e36   # 0x277c
L2780:  LD_GLOBAL_IDX    R2, R10, R11, 0, 0   # 0x2780
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x2784
        BRA_PRED         4, L27dc   # 0x2788
        LD_LOCAL         R0, 140   # 0x278c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2790
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2794
        LD_LOCAL         R0, 144   # 0x2798
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x279c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x27a0
        C_MOV            R1, R10   # 0x27a4
        ST_LOCAL         R2, 112   # 0x27a6
        C_MOV            R2, R9   # 0x27aa
        CALL             R14, 126208   # 0x27ac
        LD_LOCAL         R2, 112   # 0x27b0
        LD_LOCAL         R5, 104   # 0x27b4
        LD_LOCAL         R6, 108   # 0x27b8
        MOVI48           R8, 4294967295   # 0x27bc
        MOVI             R15, 4094   # 0x27c2
        MOVI             R14, 65535   # 0x27c6
        MOVI             R13, 20   # 0x27ca
        LD_LOCAL         R11, 136   # 0x27ce
        LD_LOCAL         R10, 128   # 0x27d2
        LD_LOCAL         R9, 132   # 0x27d6
        C_BRA            L27ea   # 0x27da
L27dc:  LD_LOCAL         R1, 120   # 0x27dc
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27e0
        C_ADDI           R0, 1   # 0x27e4
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27e6
L27ea:  LD_LOCAL         R7, 116   # 0x27ea
        MOVI             R0, 1   # 0x27ee
        SETP_NE_NPI      P0, R0, R2, 15   # 0x27f2
        BRA_PRED         0, L2e2c   # 0x27f6
L27fa:  LD_LOCAL         R12, 124   # 0x27fa
L27fe:  MADLO            R0, R7, R13, R9   # 0x27fe
        ST_LOCAL         R0, 112   # 0x2802
        ADDI48           R0, R0, 16364   # 0x2806
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x280c
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x2810
        BRA_PRED         0, L2870   # 0x2814
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x2818
        BRA_PRED         0, L2a6e   # 0x281c
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x2820
        BRA_PRED         4, L2be8   # 0x2824
        LD_LOCAL         R0, 112   # 0x2828
        ADDI48           R0, R0, 16372   # 0x282c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2832
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2836
        MOVI             R1, 4095   # 0x283a
        SETP_LT_NP       P0, R0, R1, R2   # 0x283e
        BRA_PRED         0, L2ab4   # 0x2842
        LD_LOCAL         R1, 100   # 0x2846
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x284a
        SHLI             R1, R1, 16   # 0x284e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2852
        SHRI             R4, R3, 16   # 0x2856
        C_OR             R1, R4   # 0x285a
        C_AND            R3, R14   # 0x285c
        C_ADD            R2, R3   # 0x285e
        MOVI             R3, 7   # 0x2860
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2864
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2868
        BRA              L2ac2   # 0x286c
L2870:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2870
        MOVI             R0, 6   # 0x2874
        SETP_NE_NPI      P0, R0, R1, 13   # 0x2878
        BRA_PRED         0, L2e0c   # 0x287c
        LD_LOCAL         R0, 140   # 0x2880
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2884
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2888
        LD_LOCAL         R0, 144   # 0x288c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2890
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2894
        C_MOV            R1, R10   # 0x2898
        C_MOV            R2, R9   # 0x289a
        ST_LOCAL         R7, 116   # 0x289c
        CALL             R14, 126086   # 0x28a0
        LD_LOCAL         R5, 104   # 0x28a4
        LD_LOCAL         R7, 116   # 0x28a8
        MOVI48           R8, 4294967295   # 0x28ac
        MOVI             R15, 4094   # 0x28b2
        MOVI             R14, 65535   # 0x28b6
        LD_LOCAL         R10, 128   # 0x28ba
        LD_LOCAL         R9, 132   # 0x28be
        LD_LOCAL         R0, 112   # 0x28c2
        ADDI48           R0, R0, 16368   # 0x28c6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x28cc
        LD_LOCAL         R1, 148   # 0x28d0
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x28d4
        SETP_LE_NP       P0, R0, R2, R0   # 0x28d8
        BRA_PRED         0, L29d6   # 0x28dc
        SUB              R1, R2, R0, R0   # 0x28e0
        C_ANDI           R1, 1   # 0x28e4
        SETP_NE_NPI      P0, R0, R1, 0   # 0x28e6
        C_MOV            R1, R2   # 0x28ea
        MOVI             R6, 24   # 0x28ec
        BRA_PRED         4, L293a   # 0x28f0
        ADDI             R1, R2, -1   # 0x28f4
        SHLI             R3, R1, 4   # 0x28f8
        C_ADD            R3, R9   # 0x28fc
        ADDI48           R4, R3, 12288   # 0x28fe
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2904
        MADLO            R4, R4, R6, R9   # 0x2908
        ADDI48           R5, R3, 12292   # 0x290c
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2912
        ST_GLOBAL_IDX    R5, R10, R4, 0, 12   # 0x2916
        ADDI48           R5, R3, 12296   # 0x291a
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2920
        ST_GLOBAL_IDX    R5, R10, R4, 0, 16   # 0x2924
        LD_LOCAL         R5, 104   # 0x2928
        ADDI48           R3, R3, 12300   # 0x292c
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2932
        ST_GLOBAL_IDX    R3, R10, R4, 0, 20   # 0x2936
L293a:  ADDI             R3, R0, 1   # 0x293a
        SETP_EQ_NP       P0, R0, R2, R3   # 0x293e
        BRA_PRED         0, L29ce   # 0x2942
L2946:  SHLI             R2, R1, 4   # 0x2946
        C_ADD            R2, R9   # 0x294a
        ADDI48           R3, R2, 12272   # 0x294c
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2952
        MADLO            R3, R3, R6, R9   # 0x2956
        ADDI48           R4, R2, 12276   # 0x295a
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2960
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2964
        ADDI48           R4, R2, 12280   # 0x2968
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x296e
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x2972
        ADDI48           R2, R2, 12284   # 0x2976
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x297c
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x2980
        ADDI             R1, R1, -2   # 0x2984
        SHLI             R2, R1, 4   # 0x2988
        C_ADD            R2, R9   # 0x298c
        ADDI48           R3, R2, 12288   # 0x298e
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2994
        MADLO            R3, R3, R6, R9   # 0x2998
        ADDI48           R4, R2, 12292   # 0x299c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x29a2
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x29a6
        ADDI48           R4, R2, 12296   # 0x29aa
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x29b0
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x29b4
        ADDI48           R2, R2, 12300   # 0x29b8
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x29be
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x29c2
        SETP_LT_NP       P0, R0, R0, R1   # 0x29c6
        BRA_PRED         0, L2946   # 0x29ca
L29ce:  LD_LOCAL         R1, 148   # 0x29ce
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29d2
L29d6:  LD_LOCAL         R0, 112   # 0x29d6
        ADDI48           R0, R0, 16372   # 0x29da
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x29e0
        LD_LOCAL         R1, 152   # 0x29e4
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29e8
        LD_LOCAL         R1, 156   # 0x29ec
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29f0
        ADDI             R0, R0, -1   # 0x29f4
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29f8
        MOVI             R0, 7   # 0x29fc
        ADDI             R7, R7, -1   # 0x2a00
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2a04
        LD_LOCAL         R11, 136   # 0x2a08
        LD_LOCAL         R12, 124   # 0x2a0c
        MOVI             R13, 20   # 0x2a10
        LD_LOCAL         R6, 108   # 0x2a14
        BRA_PRED         0, L2e0c   # 0x2a18
        C_MOV            R1, R10   # 0x2a1c
        C_MOV            R2, R9   # 0x2a1e
        MOVI             R3, 0   # 0x2a20
        CALL             R14, 126481   # 0x2a24
        LD_LOCAL         R6, 108   # 0x2a28
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a2c
        MOVI             R1, 4095   # 0x2a30
        SETP_LT_NP       P0, R0, R1, R0   # 0x2a34
        BRA_PRED         0, L2db2   # 0x2a38
        LD_LOCAL         R4, 100   # 0x2a3c
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2a40
        SHLI             R1, R1, 16   # 0x2a44
        LD_LOCAL         R5, 104   # 0x2a48
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a4c
        SHRI             R3, R2, 16   # 0x2a50
        C_OR             R1, R3   # 0x2a54
        MOVI             R14, 65535   # 0x2a56
        C_AND            R2, R14   # 0x2a5a
        C_ADD            R0, R2   # 0x2a5c
        MOVI             R2, 11   # 0x2a5e
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x2a62
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2a66
        BRA              L2dcc   # 0x2a6a
L2a6e:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2a6e
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2a72
        BRA_PRED         0, L2be8   # 0x2a76
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a7a
        MOVI             R1, 4095   # 0x2a7e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2a82
        BRA_PRED         0, L2c4e   # 0x2a86
        LD_LOCAL         R8, 100   # 0x2a8a
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2a8e
        SHLI             R1, R1, 16   # 0x2a92
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a96
        SHRI             R4, R2, 16   # 0x2a9a
        C_OR             R1, R4   # 0x2a9e
        C_AND            R2, R14   # 0x2aa0
        C_ADD            R2, R3   # 0x2aa2
        MOVI             R3, 7   # 0x2aa4
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2aa8
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2aac
        BRA              L2c60   # 0x2ab0
L2ab4:  LD_LOCAL         R3, 120   # 0x2ab4
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2ab8
        C_ADDI           R1, 1   # 0x2abc
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2abe
L2ac2:  ADDI             R1, R2, 1   # 0x2ac2
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ac6
        SETP_LT_NP       P0, R0, R15, R2   # 0x2aca
        C_SUB            R0, R2   # 0x2ace
        ADDI             R0, R0, -3   # 0x2ad0
        BRA_PRED         0, L2afc   # 0x2ad4
        LD_LOCAL         R2, 100   # 0x2ad8
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2adc
        SHLI             R2, R2, 16   # 0x2ae0
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2ae4
        SHRI             R4, R3, 16   # 0x2ae8
        C_OR             R2, R4   # 0x2aec
        C_AND            R3, R14   # 0x2aee
        C_ADD            R1, R3   # 0x2af0
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2af2
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2af6
        C_BRA            L2b0a   # 0x2afa
L2afc:  LD_LOCAL         R3, 120   # 0x2afc
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2b00
        C_ADDI           R2, 1   # 0x2b04
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2b06
L2b0a:  ADDI             R2, R1, 1   # 0x2b0a
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2b0e
        SETP_LT_NP       P0, R0, R15, R1   # 0x2b12
        BRA_PRED         0, L2b40   # 0x2b16
        LD_LOCAL         R1, 100   # 0x2b1a
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2b1e
        SHLI             R1, R1, 16   # 0x2b22
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2b26
        SHRI             R4, R3, 16   # 0x2b2a
        C_OR             R1, R4   # 0x2b2e
        C_AND            R3, R14   # 0x2b30
        C_ADD            R2, R3   # 0x2b32
        C_SHRI           R0, 8   # 0x2b34
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2b36
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2b3a
        C_BRA            L2b4e   # 0x2b3e
L2b40:  LD_LOCAL         R1, 120   # 0x2b40
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b44
        C_ADDI           R0, 1   # 0x2b48
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2b4a
L2b4e:  ADDI             R0, R2, 1   # 0x2b4e
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2b52
        LD_LOCAL         R0, 112   # 0x2b56
        ADDI48           R0, R0, 16376   # 0x2b5a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2b60
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2b64
        BRA_PRED         0, L2be8   # 0x2b68
L2b6c:  LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2b6c
        LD_LOCAL         R2, 100   # 0x2b70
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2b74
        SHLI             R2, R2, 16   # 0x2b78
        SHRI             R3, R1, 16   # 0x2b7c
        C_OR             R3, R2   # 0x2b80
        C_AND            R1, R14   # 0x2b82
        ADD              R4, R1, R0, R0   # 0x2b84
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2b88
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2b8c
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x2b90
        BRA_PRED         0, L2bce   # 0x2b94
        LD_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2b98
        C_SUB            R5, R0   # 0x2b9c
        ADDI             R5, R5, -2   # 0x2b9e
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2ba2
        LD_LOCAL         R3, 104   # 0x2ba6
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2baa
        LD_LOCAL         R4, 100   # 0x2bae
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2bb2
        SHLI             R4, R4, 16   # 0x2bb6
        SHRI             R6, R3, 16   # 0x2bba
        C_OR             R4, R6   # 0x2bbe
        LD_LOCAL         R6, 108   # 0x2bc0
        C_AND            R3, R14   # 0x2bc4
        C_ADD            R0, R3   # 0x2bc6
        C_SHRI           R5, 8   # 0x2bc8
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2bca
L2bce:  C_SHLI           R2, 8   # 0x2bce
        OR               R0, R2, R1, R0   # 0x2bd0
        SHLI             R1, R0, 16   # 0x2bd4
        SRAI             R1, R1, 16   # 0x2bd8
        SETP_LT_NP       P0, R0, R8, R1   # 0x2bdc
        LD_LOCAL         R5, 104   # 0x2be0
        BRA_PRED         0, L2b6c   # 0x2be4
L2be8:  LD_LOCAL         R0, 112   # 0x2be8
        ADDI48           R0, R0, 16368   # 0x2bec
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2bf2
        SETP_LT_NP       P0, R0, R15, R0   # 0x2bf6
        BRA_PRED         0, L2c42   # 0x2bfa
        LD_LOCAL         R4, 100   # 0x2bfe
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2c02
        SHLI             R1, R1, 16   # 0x2c06
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2c0a
        SHRI             R3, R2, 16   # 0x2c0e
        C_OR             R1, R3   # 0x2c12
        C_AND            R2, R14   # 0x2c14
        C_ADD            R2, R0   # 0x2c16
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2c18
        C_SUB            R3, R0   # 0x2c1c
        ADDI             R3, R3, -2   # 0x2c1e
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2c22
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2c26
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2c2a
        SHLI             R2, R2, 16   # 0x2c2e
        SHRI             R4, R1, 16   # 0x2c32
        C_OR             R2, R4   # 0x2c36
        C_AND            R1, R14   # 0x2c38
        C_ADD            R0, R1   # 0x2c3a
        C_SHRI           R3, 8   # 0x2c3c
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 1   # 0x2c3e
L2c42:  MOVI             R0, 0   # 0x2c42
        ADDI             R7, R7, -1   # 0x2c46
        BRA              L2e0c   # 0x2c4a
L2c4e:  LD_LOCAL         R2, 120   # 0x2c4e
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c52
        C_ADDI           R1, 1   # 0x2c56
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c58
        LD_LOCAL         R8, 100   # 0x2c5c
L2c60:  ADDI             R1, R3, 1   # 0x2c60
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2c64
        MOVI48           R2, 4294967293   # 0x2c68
        C_SUB            R2, R3   # 0x2c6e
        SETP_LT_NP       P0, R0, R15, R3   # 0x2c70
        BRA_PRED         0, L2c98   # 0x2c74
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2c78
        SHLI             R3, R3, 16   # 0x2c7c
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2c80
        SHRI             R5, R4, 16   # 0x2c84
        C_OR             R3, R5   # 0x2c88
        C_AND            R4, R14   # 0x2c8a
        C_ADD            R4, R1   # 0x2c8c
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2c8e
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2c92
        C_BRA            L2ca8   # 0x2c96
L2c98:  LD_LOCAL         R4, 120   # 0x2c98
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2c9c
        C_ADDI           R3, 1   # 0x2ca0
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2ca2
        C_MOV            R4, R1   # 0x2ca6
L2ca8:  ADDI             R3, R4, 1   # 0x2ca8
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2cac
        SETP_LT_NP       P0, R0, R15, R4   # 0x2cb0
        BRA_PRED         0, L2ce2   # 0x2cb4
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2cb8
        SHLI             R4, R4, 16   # 0x2cbc
        LD_LOCAL         R5, 104   # 0x2cc0
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2cc4
        SHRI             R6, R5, 16   # 0x2cc8
        C_OR             R4, R6   # 0x2ccc
        LD_LOCAL         R6, 108   # 0x2cce
        C_AND            R5, R14   # 0x2cd2
        C_ADD            R3, R5   # 0x2cd4
        C_SHRI           R2, 8   # 0x2cd6
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2cd8
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2cdc
        C_BRA            L2cf0   # 0x2ce0
L2ce2:  LD_LOCAL         R4, 120   # 0x2ce2
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2ce6
        C_ADDI           R2, 1   # 0x2cea
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2cec
L2cf0:  ST_LOCAL         R7, 116   # 0x2cf0
        ADDI             R4, R3, 1   # 0x2cf4
        ST_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2cf8
        LD_LOCAL         R2, 112   # 0x2cfc
        ADDI48           R2, R2, 16368   # 0x2d00
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x2d06
        SETP_LT_NP       P0, R0, R15, R3   # 0x2d0a
        BRA_PRED         0, L2d52   # 0x2d0e
        LD_GLOBAL_IDX    R5, R10, R8, 0, 0   # 0x2d12
        SHLI             R5, R5, 16   # 0x2d16
        LD_LOCAL         R15, 104   # 0x2d1a
        LD_GLOBAL_IDX    R6, R10, R15, 0, 0   # 0x2d1e
        SHRI             R7, R6, 16   # 0x2d22
        C_OR             R5, R7   # 0x2d26
        C_AND            R6, R14   # 0x2d28
        C_ADD            R6, R3   # 0x2d2a
        C_SUB            R4, R3   # 0x2d2c
        ADDI             R4, R4, -2   # 0x2d2e
        SZ_GLOBAL_ST_8   R4, R5, R6, 0, 0   # 0x2d32
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2d36
        LD_GLOBAL_IDX    R6, R10, R8, 0, 0   # 0x2d3a
        SHLI             R6, R6, 16   # 0x2d3e
        SHRI             R7, R5, 16   # 0x2d42
        C_OR             R6, R7   # 0x2d46
        C_AND            R5, R14   # 0x2d48
        C_ADD            R3, R5   # 0x2d4a
        C_SHRI           R4, 8   # 0x2d4c
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2d4e
L2d52:  ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2d52
        MOVI             R1, 3   # 0x2d56
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2d5a
        LD_LOCAL         R0, 140   # 0x2d5e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d62
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2d66
        LD_LOCAL         R0, 144   # 0x2d6a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2d6e
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2d72
        C_MOV            R1, R10   # 0x2d76
        C_MOV            R2, R9   # 0x2d78
        CALL             R14, 125465   # 0x2d7a
        MOVI             R14, 65535   # 0x2d7e
        LD_LOCAL         R12, 124   # 0x2d82
        LD_LOCAL         R11, 136   # 0x2d86
        LD_LOCAL         R10, 128   # 0x2d8a
        LD_LOCAL         R9, 132   # 0x2d8e
        MOVI             R0, 6   # 0x2d92
        MOVI             R13, 20   # 0x2d96
        MOVI             R15, 4094   # 0x2d9a
        MOVI48           R8, 4294967295   # 0x2d9e
        LD_LOCAL         R7, 116   # 0x2da4
        LD_LOCAL         R6, 108   # 0x2da8
        LD_LOCAL         R5, 104   # 0x2dac
        C_BRA            L2e0c   # 0x2db0
L2db2:  LD_LOCAL         R2, 120   # 0x2db2
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2db6
        C_ADDI           R1, 1   # 0x2dba
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2dbc
        MOVI             R14, 65535   # 0x2dc0
        LD_LOCAL         R5, 104   # 0x2dc4
        LD_LOCAL         R4, 100   # 0x2dc8
L2dcc:  C_ADDI           R0, 1   # 0x2dcc
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2dce
        LD_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x2dd2
        SHLI             R0, R0, 16   # 0x2dd6
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2dda
        SHRI             R2, R1, 16   # 0x2dde
        C_OR             R0, R2   # 0x2de2
        ADDI48           R2, R9, 27296   # 0x2de4
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2dea
        C_AND            R1, R14   # 0x2dee
        LD_LOCAL         R3, 160   # 0x2df0
        C_ADD            R1, R3   # 0x2df4
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 2   # 0x2df6
        MOVI             R7, 0   # 0x2dfa
        MOVI             R0, 1   # 0x2dfe
        MOVI             R15, 4094   # 0x2e02
        MOVI48           R8, 4294967295   # 0x2e06
L2e0c:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e0c
        BRA_PRED         0, L2e1c   # 0x2e10
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2e14
        BRA_PRED         4, L2e20   # 0x2e18
L2e1c:  BRA              L27fe   # 0x2e1c
L2e20:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2e20
        BRA_PRED         0, L2e2c   # 0x2e24
        MOVI             R0, 0   # 0x2e28
L2e2c:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e2c
        BRA_PRED         0, L2e4a   # 0x2e30
        C_BRA            L2e42   # 0x2e34
L2e36:  LD_LOCAL         R7, 116   # 0x2e36
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e3a
        BRA_PRED         0, L2e4a   # 0x2e3e
L2e42:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2e42
        BRA_PRED         0, L2e5a   # 0x2e46
L2e4a:  LD_LOCAL         R0, 120   # 0x2e4a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2e4e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2e52
        BRA_PRED         0, L1c32   # 0x2e56
L2e5a:  LD_LOCAL         R14, 164   # 0x2e5a
        C_RET            224   # 0x2e5e
        MOVI             R15, 2   # 0x2e60
        LD_GLOBAL        R15, R15, 24   # 0x2e64
        SRD              R0, 3   # 0x2e68
        C_ADD            R15, R0   # 0x2e6a
        ST_LOCAL         R14, 240   # 0x2e6c
        ST_LOCAL         R6, 244   # 0x2e70
        ST_LOCAL         R3, 192   # 0x2e74
        C_MOV            R7, R1   # 0x2e78
        MOVI             R0, 7   # 0x2e7a
        LD_GLOBAL        R1, R15, 4   # 0x2e7e
        ST_LOCAL         R1, 248   # 0x2e82
        MOVI             R1, 2   # 0x2e86
        LD_GLOBAL        R9, R1, 28   # 0x2e8a
        MOVI             R1, 24   # 0x2e8e
        MOVI             R8, 0   # 0x2e92
        MOVI             R3, 519   # 0x2e96
L2e9a:  MADLO            R14, R0, R1, R2   # 0x2e9a
        ADDI             R6, R14, -168   # 0x2e9e
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ea2
        ADDI             R6, R14, -144   # 0x2ea6
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eaa
        ADDI             R6, R14, -120   # 0x2eae
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eb2
        ADDI             R6, R14, -96   # 0x2eb6
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eba
        ADDI             R6, R14, -72   # 0x2ebe
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ec2
        ADDI             R6, R14, -48   # 0x2ec6
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eca
        ADDI             R6, R14, -24   # 0x2ece
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ed2
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2ed6
        C_ADDI           R0, 8   # 0x2eda
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2edc
        BRA_PRED         4, L2e9a   # 0x2ee0
        ADDI48           R1, R2, 27316   # 0x2ee4
        MOVI             R0, 1   # 0x2eea
        ST_LOCAL         R1, 260   # 0x2eee
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2ef2
        SHLI             R0, R4, 16   # 0x2ef6
        ADD              R1, R0, R5, R0   # 0x2efa
        ADDI48           R3, R2, 27352   # 0x2efe
        ST_LOCAL         R3, 232   # 0x2f04
        ST_GLOBAL_IDX    R1, R7, R3, 0, 0   # 0x2f08
        OR               R3, R0, R5, R0   # 0x2f0c
        ANDN             R1, R3, R1, R0   # 0x2f10
        ST_LOCAL         R5, 252   # 0x2f14
        C_AND            R0, R5   # 0x2f18
        C_OR             R0, R1   # 0x2f1a
        SHRI             R0, R0, 31   # 0x2f1c
        ST_LOCAL         R4, 256   # 0x2f20
        SHRI             R1, R4, 16   # 0x2f24
        C_ADD            R0, R1   # 0x2f28
        ADDI48           R1, R2, 27356   # 0x2f2a
        ST_LOCAL         R1, 236   # 0x2f30
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f34
        ADDI48           R0, R2, 27360   # 0x2f38
        MOVI             R4, 0   # 0x2f3e
        ST_LOCAL         R0, 228   # 0x2f42
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f46
        ADDI48           R0, R2, 23172   # 0x2f4a
        ST_LOCAL         R0, 276   # 0x2f50
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f54
        ADDI48           R0, R2, 27324   # 0x2f58
        ST_LOCAL         R0, 196   # 0x2f5e
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f62
        ADDI48           R0, R2, 27320   # 0x2f66
        ST_LOCAL         R0, 268   # 0x2f6c
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f70
        ADDI48           R0, R2, 27272   # 0x2f74
        ST_LOCAL         R0, 264   # 0x2f7a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f7e
        ADDI48           R0, R2, 27276   # 0x2f82
        ST_LOCAL         R0, 272   # 0x2f88
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f8c
        ADDI48           R0, R2, 27280   # 0x2f90
        ST_LOCAL         R0, 216   # 0x2f96
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f9a
        ADDI48           R0, R2, 27284   # 0x2f9e
        ST_LOCAL         R0, 208   # 0x2fa4
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fa8
        ADDI48           R0, R2, 27288   # 0x2fac
        ST_LOCAL         R0, 212   # 0x2fb2
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fb6
        MOVI             R0, 105   # 0x2fba
        MOVI             R10, 32   # 0x2fbe
        MOVI             R11, 128   # 0x2fc2
        MOVI48           R12, 1090652232   # 0x2fc6
        MOVI             R3, 0   # 0x2fcc
        ST_LOCAL         R7, 172   # 0x2fd0
        ST_LOCAL         R2, 176   # 0x2fd4
        ST_LOCAL         R9, 188   # 0x2fd8
L2fdc:  ST_LOCAL         R3, 180   # 0x2fdc
        MOVI48           R6, 2166136261   # 0x2fe0
        ANDI             R1, R0, 255   # 0x2fe6
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x2fea
        MOVI             R13, 0   # 0x2fee
        MOVI48           R7, 16777619   # 0x2ff2
        BRA_PRED         0, L3048   # 0x2ff8
        ADDI             R1, R4, 1   # 0x2ffc
L3000:  ADD              R14, R1, R13, R0   # 0x3000
        SUB              R3, R10, R14, R0   # 0x3004
        SHL              R3, R11, R3, R0   # 0x3008
        SHR              R5, R12, R14, R0   # 0x300c
        C_OR             R3, R5   # 0x3010
        ADDI             R5, R14, -32   # 0x3012
        SHR              R8, R11, R5, R0   # 0x3016
        SETP_LT_U_NPI    P0, R0, R14, 32   # 0x301a
        MOV_P            R8, 0, R3, R0, R0   # 0x301e
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x3022
        MOV_P            R8, 0, R12, R0, R0   # 0x3026
        SZ_GLOBAL_LD_U8  R3, R9, R14, 0, 0   # 0x302a
        ANDI             R0, R0, 255   # 0x302e
        C_XOR            R0, R6   # 0x3032
        MUL_LO           R6, R0, R7, R0   # 0x3034
        C_ADDI           R13, 1   # 0x3038
        ANDI             R0, R8, 1   # 0x303a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x303e
        C_MOV            R0, R3   # 0x3042
        BRA_PRED         4, L3000   # 0x3044
L3048:  LD_LOCAL         R1, 172   # 0x3048
        C_MOV            R3, R9   # 0x304c
        C_MOV            R5, R13   # 0x304e
        ST_LOCAL         R4, 184   # 0x3050
        CALL             R14, 124884   # 0x3054
        MOVI             R15, 2   # 0x3058
        LD_GLOBAL        R15, R15, 24   # 0x305c
        SRD              R3, 3   # 0x3060
        C_ADD            R15, R3   # 0x3062
        MOVI48           R12, 1090652232   # 0x3064
        MOVI             R11, 128   # 0x306a
        MOVI             R10, 32   # 0x306e
        LD_LOCAL         R9, 188   # 0x3072
        LD_LOCAL         R2, 176   # 0x3076
        LD_LOCAL         R7, 172   # 0x307a
        MOVI             R0, 24   # 0x307e
        MADLO            R0, R1, R0, R2   # 0x3082
        LD_LOCAL         R3, 180   # 0x3086
        ADDI             R1, R3, 3   # 0x308a
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x308e
        MOVI             R1, 2   # 0x3092
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x3096
        LD_LOCAL         R0, 184   # 0x309a
        C_ADD            R0, R13   # 0x309e
        C_ADDI           R3, 1   # 0x30a0
        ADDI             R4, R0, 1   # 0x30a2
        SZ_GLOBAL_LD_U8  R0, R9, R4, 0, 0   # 0x30a6
        SETP_EQ_NPI      P0, R0, R4, 40   # 0x30aa
        BRA_PRED         4, L2fdc   # 0x30ae
        MOVI             R0, 2   # 0x30b2
        LD_GLOBAL        R0, R0, 28   # 0x30b6
        LD_LOCAL         R1, 192   # 0x30ba
        C_SHLI           R1, 2   # 0x30be
        ADDI48           R1, R1, 18604   # 0x30c0
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30c6
        ADDI48           R1, R2, 27344   # 0x30ca
        MOVI             R3, 0   # 0x30d0
        ST_GLOBAL_IDX    R3, R7, R1, 0, 0   # 0x30d4
        ADDI             R0, R0, 41   # 0x30d8
        SHLI             R1, R9, 16   # 0x30dc
        ADD              R4, R1, R0, R0   # 0x30e0
        ADDI48           R3, R2, 27304   # 0x30e4
        ST_GLOBAL_IDX    R4, R7, R3, 0, 0   # 0x30ea
        OR               R3, R1, R0, R0   # 0x30ee
        C_ANDN           R3, R4   # 0x30f2
        C_AND            R0, R1   # 0x30f4
        C_OR             R0, R3   # 0x30f6
        SHRI             R1, R9, 16   # 0x30f8
        SHRI             R0, R0, 31   # 0x30fc
        C_ADD            R0, R1   # 0x3100
        ADDI48           R1, R2, 27308   # 0x3102
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x3108
        C_MOV            R1, R7   # 0x310c
        CALL             R14, 125007   # 0x310e
        MOVI             R15, 2   # 0x3112
        LD_GLOBAL        R15, R15, 24   # 0x3116
        SRD              R3, 3   # 0x311a
        C_ADD            R15, R3   # 0x311c
        LD_LOCAL         R0, 176   # 0x311e
        ADDI48           R1, R0, 27340   # 0x3122
        LD_LOCAL         R0, 172   # 0x3128
        ST_LOCAL         R1, 184   # 0x312c
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3130
        LD_LOCAL         R1, 176   # 0x3134
        ADDI48           R2, R1, 27332   # 0x3138
        LD_LOCAL         R1, 172   # 0x313e
        ST_LOCAL         R2, 192   # 0x3142
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3146
        LD_LOCAL         R0, 176   # 0x314a
        ADDI48           R1, R0, 27336   # 0x314e
        LD_LOCAL         R0, 172   # 0x3154
        ST_LOCAL         R1, 188   # 0x3158
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x315c
        LD_LOCAL         R1, 176   # 0x3160
        ADDI48           R2, R1, 27328   # 0x3164
        ST_LOCAL         R2, 180   # 0x316a
        LD_LOCAL         R1, 172   # 0x316e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3172
        LD_LOCAL         R1, 172   # 0x3176
        LD_LOCAL         R2, 176   # 0x317a
        CALL             R14, 124951   # 0x317e
        MOVI             R15, 2   # 0x3182
        LD_GLOBAL        R15, R15, 24   # 0x3186
        SRD              R3, 3   # 0x318a
        C_ADD            R15, R3   # 0x318c
        LD_LOCAL         R5, 180   # 0x318e
        LD_LOCAL         R6, 176   # 0x3192
        LD_LOCAL         R14, 172   # 0x3196
L319a:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x319a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x319e
        BRA_PRED         0, L383c   # 0x31a2
        LD_LOCAL         R1, 196   # 0x31a6
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x31aa
        SETP_NE_NPI      P0, R0, R1, 0   # 0x31ae
        BRA_PRED         0, L383c   # 0x31b2
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x31b6
        BRA_PRED         4, L320e   # 0x31ba
        LD_LOCAL         R0, 184   # 0x31be
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31c2
        LD_LOCAL         R1, 192   # 0x31c6
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x31ca
        LD_LOCAL         R0, 188   # 0x31ce
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31d2
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31d6
        C_MOV            R1, R14   # 0x31da
        C_MOV            R2, R6   # 0x31dc
        CALL             R14, 124903   # 0x31de
        MOVI             R15, 2   # 0x31e2
        LD_GLOBAL        R15, R15, 24   # 0x31e6
        SRD              R3, 3   # 0x31ea
        C_ADD            R15, R3   # 0x31ec
        LD_LOCAL         R5, 180   # 0x31ee
        LD_LOCAL         R4, 192   # 0x31f2
        LD_LOCAL         R6, 176   # 0x31f6
        LD_LOCAL         R14, 172   # 0x31fa
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31fe
        SETP_NE_NPI      P0, R0, R0, 2   # 0x3202
        BRA_PRED         4, L3226   # 0x3206
        BRA              L382e   # 0x320a
L320e:  LD_LOCAL         R1, 196   # 0x320e
        MOVI             R2, 1   # 0x3212
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3216
        LD_LOCAL         R4, 192   # 0x321a
        SETP_NE_NPI      P0, R0, R0, 2   # 0x321e
        BRA_PRED         0, L382e   # 0x3222
L3226:  LD_GLOBAL_IDX    R1, R14, R4, 0, 0   # 0x3226
        MOVI             R0, 24   # 0x322a
        MADLO            R0, R1, R0, R6   # 0x322e
        LD_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x3232
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x3236
        BRA_PRED         0, L325c   # 0x323a
        SETP_NE_NPI      P0, R0, R2, 3   # 0x323e
        BRA_PRED         0, L382e   # 0x3242
        LD_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x3246
        SHLI             R0, R7, 2   # 0x324a
        C_ADD            R0, R6   # 0x324e
        ADDI48           R0, R0, 20612   # 0x3250
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3256
        C_BRA            L32b4   # 0x325a
L325c:  LD_LOCAL         R2, 216   # 0x325c
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x3260
        MOVI             R2, 63   # 0x3264
        SETP_LT_NP       P0, R0, R2, R7   # 0x3268
        BRA_PRED         0, L382e   # 0x326c
        ADDI             R2, R7, 1   # 0x3270
        LD_LOCAL         R3, 216   # 0x3274
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x3278
        MOVI             R2, 3   # 0x327c
        ST_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x3280
        ST_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x3284
        SHLI             R0, R7, 2   # 0x3288
        ADD              R2, R6, R0, R0   # 0x328c
        ADDI48           R0, R2, 20356   # 0x3290
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3296
        ADDI48           R1, R2, 20612   # 0x329a
        MOVI48           R0, 4294967295   # 0x32a0
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32a6
        ADDI48           R1, R2, 20868   # 0x32aa
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32b0
L32b4:  MOVI48           R1, 4294967295   # 0x32b4
        SETP_LT_NP       P0, R0, R1, R0   # 0x32ba
        BRA_PRED         0, L382e   # 0x32be
        ST_LOCAL         R7, 220   # 0x32c2
        LD_LOCAL         R0, 184   # 0x32c6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32ca
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32ce
        LD_LOCAL         R0, 188   # 0x32d2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32d6
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x32da
        C_MOV            R1, R14   # 0x32de
        C_MOV            R2, R6   # 0x32e0
        CALL             R14, 124773   # 0x32e2
        MOVI             R15, 2   # 0x32e6
        LD_GLOBAL        R15, R15, 24   # 0x32ea
        SRD              R3, 3   # 0x32ee
        C_ADD            R15, R3   # 0x32f0
        LD_LOCAL         R10, 180   # 0x32f2
        LD_LOCAL         R14, 172   # 0x32f6
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x32fa
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x32fe
        BRA_PRED         4, L3346   # 0x3302
        LD_LOCAL         R0, 184   # 0x3306
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x330a
        LD_LOCAL         R1, 192   # 0x330e
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3312
        LD_LOCAL         R0, 188   # 0x3316
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x331a
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x331e
        C_MOV            R1, R14   # 0x3322
        LD_LOCAL         R2, 176   # 0x3324
        CALL             R14, 124738   # 0x3328
        MOVI             R15, 2   # 0x332c
        LD_GLOBAL        R15, R15, 24   # 0x3330
        SRD              R3, 3   # 0x3334
        C_ADD            R15, R3   # 0x3336
        LD_LOCAL         R10, 180   # 0x3338
        LD_LOCAL         R14, 172   # 0x333c
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3340
        C_BRA            L3354   # 0x3344
L3346:  LD_LOCAL         R2, 196   # 0x3346
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x334a
        C_ADDI           R1, 1   # 0x334e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3350
L3354:  LD_LOCAL         R1, 212   # 0x3354
        MOVI             R2, 1   # 0x3358
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x335c
        LD_LOCAL         R6, 176   # 0x3360
        ADDI48           R2, R6, 27296   # 0x3364
        MOVI             R1, 0   # 0x336a
        ST_LOCAL         R2, 200   # 0x336e
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3372
        ADDI48           R2, R6, 27292   # 0x3376
        ST_LOCAL         R2, 204   # 0x337c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3380
        LD_LOCAL         R1, 208   # 0x3384
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3388
        ST_LOCAL         R1, 224   # 0x338c
        SETP_NE_NPI      P0, R0, R0, 3   # 0x3390
        LD_LOCAL         R1, 184   # 0x3394
        LD_LOCAL         R3, 192   # 0x3398
        LD_LOCAL         R2, 188   # 0x339c
        BRA_PRED         0, L356e   # 0x33a0
L33a4:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x33a4
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x33a8
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33ac
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33b0
        C_MOV            R1, R14   # 0x33b4
        C_MOV            R2, R6   # 0x33b6
        CALL             R14, 124666   # 0x33b8
        MOVI             R15, 2   # 0x33bc
        LD_GLOBAL        R15, R15, 24   # 0x33c0
        SRD              R3, 3   # 0x33c4
        C_ADD            R15, R3   # 0x33c6
        LD_LOCAL         R10, 180   # 0x33c8
        LD_LOCAL         R14, 172   # 0x33cc
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33d0
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x33d4
        BRA_PRED         4, L3578   # 0x33d8
        LD_LOCAL         R2, 204   # 0x33dc
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33e0
        ADDI             R1, R0, 1   # 0x33e4
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33e8
        LD_LOCAL         R9, 192   # 0x33ec
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x33f0
        MOVI             R2, 24   # 0x33f4
        LD_LOCAL         R6, 176   # 0x33f8
        MADLO            R7, R3, R2, R6   # 0x33fc
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x3400
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x3404
        C_MOV            R2, R6   # 0x3408
        BRA_PRED         0, L343e   # 0x340a
        SETP_NE_NPI      P0, R0, R4, 4   # 0x340e
        BRA_PRED         0, L342a   # 0x3412
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x3416
        LD_LOCAL         R6, 212   # 0x341a
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x341e
        SETP_NE_NP       P0, R0, R5, R6   # 0x3422
        BRA_PRED         4, L343e   # 0x3426
L342a:  LD_LOCAL         R5, 208   # 0x342a
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x342e
        MOVI             R6, 256   # 0x3432
        SETP_LT_NP       P0, R0, R5, R6   # 0x3436
        BRA_PRED         0, L344e   # 0x343a
L343e:  LD_LOCAL         R3, 196   # 0x343e
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3442
        C_ADDI           R4, 1   # 0x3446
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3448
        C_BRA            L34a6   # 0x344c
L344e:  ADDI             R6, R5, 1   # 0x344e
        LD_LOCAL         R8, 208   # 0x3452
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x3456
        C_SHLI           R5, 4   # 0x345a
        C_ADD            R5, R2   # 0x345c
        ADDI48           R6, R5, 12292   # 0x345e
        ST_GLOBAL_IDX    R4, R14, R6, 0, 0   # 0x3464
        ADDI48           R4, R5, 12288   # 0x3468
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x346e
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x3472
        ADDI48           R4, R5, 12296   # 0x3476
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x347c
        ADDI48           R3, R5, 12300   # 0x3480
        LD_GLOBAL_IDX    R4, R14, R7, 0, 20   # 0x3486
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x348a
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x348e
        MOVI             R3, 4   # 0x3492
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x3496
        LD_LOCAL         R3, 212   # 0x349a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x349e
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x34a2
L34a6:  LD_LOCAL         R3, 200   # 0x34a6
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x34aa
        SETP_LT_NP       P0, R0, R0, R3   # 0x34ae
        LD_LOCAL         R4, 188   # 0x34b2
        BRA_PRED         0, L34c2   # 0x34b6
        LD_LOCAL         R3, 200   # 0x34ba
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x34be
L34c2:  MOVI             R1, 255   # 0x34c2
        SETP_LT_NP       P0, R0, R0, R1   # 0x34c6
        LD_LOCAL         R3, 184   # 0x34ca
        BRA_PRED         0, L34e0   # 0x34ce
        LD_LOCAL         R1, 196   # 0x34d2
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34d6
        C_ADDI           R0, 1   # 0x34da
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34dc
L34e0:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34e0
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x34e4
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x34e8
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x34ec
        C_MOV            R1, R14   # 0x34f0
        CALL             R14, 124509   # 0x34f2
        MOVI             R15, 2   # 0x34f6
        LD_GLOBAL        R15, R15, 24   # 0x34fa
        SRD              R3, 3   # 0x34fe
        C_ADD            R15, R3   # 0x3500
        LD_LOCAL         R4, 188   # 0x3502
        LD_LOCAL         R10, 180   # 0x3506
        LD_LOCAL         R3, 192   # 0x350a
        LD_LOCAL         R6, 176   # 0x350e
        LD_LOCAL         R14, 172   # 0x3512
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3516
        SETP_NE_NPI      P0, R0, R0, 14   # 0x351a
        LD_LOCAL         R1, 184   # 0x351e
        BRA_PRED         0, L356e   # 0x3522
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3526
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x352a
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x352e
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3532
        C_MOV            R1, R14   # 0x3536
        C_MOV            R2, R6   # 0x3538
        CALL             R14, 124473   # 0x353a
        MOVI             R15, 2   # 0x353e
        LD_GLOBAL        R15, R15, 24   # 0x3542
        SRD              R3, 3   # 0x3546
        C_ADD            R15, R3   # 0x3548
        LD_LOCAL         R2, 188   # 0x354a
        LD_LOCAL         R10, 180   # 0x354e
        LD_LOCAL         R3, 192   # 0x3552
        LD_LOCAL         R6, 176   # 0x3556
        LD_LOCAL         R14, 172   # 0x355a
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x355e
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x3562
        LD_LOCAL         R1, 184   # 0x3566
        BRA_PRED         0, L33a4   # 0x356a
L356e:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x356e
        BRA_PRED         4, L35d0   # 0x3572
        C_BRA            L3596   # 0x3576
L3578:  LD_LOCAL         R2, 196   # 0x3578
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x357c
        C_ADDI           R1, 1   # 0x3580
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3582
        LD_LOCAL         R6, 176   # 0x3586
        LD_LOCAL         R3, 192   # 0x358a
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x358e
        BRA_PRED         4, L35d0   # 0x3592
L3596:  LD_LOCAL         R0, 188   # 0x3596
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x359a
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x359e
        LD_LOCAL         R0, 184   # 0x35a2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x35a6
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x35aa
        C_MOV            R1, R14   # 0x35ae
        C_MOV            R2, R6   # 0x35b0
        CALL             R14, 124413   # 0x35b2
        MOVI             R15, 2   # 0x35b6
        LD_GLOBAL        R15, R15, 24   # 0x35ba
        SRD              R3, 3   # 0x35be
        C_ADD            R15, R3   # 0x35c0
        LD_LOCAL         R10, 180   # 0x35c2
        LD_LOCAL         R6, 176   # 0x35c6
        LD_LOCAL         R14, 172   # 0x35ca
        C_BRA            L35de   # 0x35ce
L35d0:  LD_LOCAL         R1, 196   # 0x35d0
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35d4
        C_ADDI           R0, 1   # 0x35d8
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35da
L35de:  LD_LOCAL         R5, 228   # 0x35de
        LD_LOCAL         R7, 232   # 0x35e2
        LD_LOCAL         R8, 236   # 0x35e6
        MOVI             R9, 65535   # 0x35ea
        LD_LOCAL         R0, 220   # 0x35ee
        C_SHLI           R0, 2   # 0x35f2
        C_ADD            R0, R6   # 0x35f4
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x35f6
        ADDI48           R2, R0, 20612   # 0x35fa
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3600
        LD_LOCAL         R1, 204   # 0x3604
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3608
        ADDI48           R0, R0, 20868   # 0x360c
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3612
        LD_GLOBAL_IDX    R3, R14, R5, 0, 0   # 0x3616
        MOVI             R0, 4093   # 0x361a
        SETP_LT_NP       P0, R0, R0, R3   # 0x361e
        BRA_PRED         0, L382e   # 0x3622
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x3626
        SHLI             R0, R0, 16   # 0x362a
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x362e
        SHRI             R2, R1, 16   # 0x3632
        C_OR             R0, R2   # 0x3636
        C_AND            R1, R9   # 0x3638
        C_ADD            R1, R3   # 0x363a
        MOVI             R2, 12   # 0x363c
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x3640
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3644
        ADDI             R0, R1, 1   # 0x3648
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x364c
        MOVI             R2, 4094   # 0x3650
        SETP_LT_NP       P0, R0, R2, R1   # 0x3654
        BRA_PRED         0, L3684   # 0x3658
        LD_GLOBAL_IDX    R1, R14, R8, 0, 0   # 0x365c
        SHLI             R1, R1, 16   # 0x3660
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x3664
        SHRI             R4, R2, 16   # 0x3668
        C_OR             R1, R4   # 0x366c
        C_AND            R2, R9   # 0x366e
        C_ADD            R0, R2   # 0x3670
        LD_LOCAL         R2, 204   # 0x3672
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3676
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x367a
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x367e
        C_BRA            L3692   # 0x3682
L3684:  LD_LOCAL         R2, 196   # 0x3684
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3688
        C_ADDI           R1, 1   # 0x368c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x368e
L3692:  ADDI             R1, R0, 1   # 0x3692
        ST_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3696
        MOVI             R2, 4094   # 0x369a
        SETP_LT_NP       P0, R0, R2, R0   # 0x369e
        BRA_PRED         0, L36ca   # 0x36a2
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x36a6
        SHLI             R0, R0, 16   # 0x36aa
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x36ae
        SHRI             R4, R2, 16   # 0x36b2
        C_OR             R0, R4   # 0x36b6
        C_AND            R2, R9   # 0x36b8
        C_ADD            R1, R2   # 0x36ba
        MOVI             R2, 0   # 0x36bc
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x36c0
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36c4
        C_BRA            L36d8   # 0x36c8
L36ca:  LD_LOCAL         R2, 196   # 0x36ca
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36ce
        C_ADDI           R0, 1   # 0x36d2
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36d4
L36d8:  ADDI             R0, R1, 1   # 0x36d8
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x36dc
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x36e0
        SETP_NE_NPI      P0, R0, R0, 12   # 0x36e4
        BRA_PRED         0, L382e   # 0x36e8
        LD_LOCAL         R0, 212   # 0x36ec
        MOVI             R1, 1   # 0x36f0
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36f4
        C_MOV            R1, R14   # 0x36f8
        C_MOV            R2, R6   # 0x36fa
        CALL             R14, 127534   # 0x36fc
        MOVI             R15, 2   # 0x3700
        LD_GLOBAL        R15, R15, 24   # 0x3704
        SRD              R3, 3   # 0x3708
        C_ADD            R15, R3   # 0x370a
        LD_LOCAL         R5, 180   # 0x370c
        LD_LOCAL         R6, 176   # 0x3710
        LD_LOCAL         R14, 172   # 0x3714
        LD_LOCAL         R0, 208   # 0x3718
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x371c
        LD_LOCAL         R8, 224   # 0x3720
        SETP_LE_NP       P0, R0, R1, R8   # 0x3724
        MOVI             R7, 24   # 0x3728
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
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3750
        MADLO            R3, R3, R7, R6   # 0x3754
        ADDI48           R4, R2, 12292   # 0x3758
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x375e
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x3762
        ADDI48           R4, R2, 12296   # 0x3766
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x376c
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x3770
        ADDI48           R2, R2, 12300   # 0x3774
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x377a
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x377e
L3782:  ADDI             R2, R8, 1   # 0x3782
        SETP_EQ_NP       P0, R0, R1, R2   # 0x3786
        BRA_PRED         0, L3816   # 0x378a
L378e:  SHLI             R1, R0, 4   # 0x378e
        C_ADD            R1, R6   # 0x3792
        ADDI48           R2, R1, 12272   # 0x3794
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x379a
        MADLO            R2, R2, R7, R6   # 0x379e
        ADDI48           R3, R1, 12276   # 0x37a2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37a8
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37ac
        ADDI48           R3, R1, 12280   # 0x37b0
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37b6
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37ba
        ADDI48           R1, R1, 12284   # 0x37be
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37c4
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37c8
        ADDI             R0, R0, -2   # 0x37cc
        SHLI             R1, R0, 4   # 0x37d0
        C_ADD            R1, R6   # 0x37d4
        ADDI48           R2, R1, 12288   # 0x37d6
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37dc
        MADLO            R2, R2, R7, R6   # 0x37e0
        ADDI48           R3, R1, 12292   # 0x37e4
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37ea
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37ee
        ADDI48           R3, R1, 12296   # 0x37f2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37f8
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37fc
        ADDI48           R1, R1, 12300   # 0x3800
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3806
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x380a
        SETP_LT_NP       P0, R0, R8, R0   # 0x380e
        BRA_PRED         0, L378e   # 0x3812
L3816:  LD_LOCAL         R0, 208   # 0x3816
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x381a
L381e:  LD_LOCAL         R0, 212   # 0x381e
        MOVI             R1, 0   # 0x3822
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3826
        BRA              L319a   # 0x382a
L382e:  LD_LOCAL         R1, 196   # 0x382e
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3832
        C_ADDI           R0, 1   # 0x3836
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3838
L383c:  LD_LOCAL         R0, 276   # 0x383c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3840
        SETP_LT_NPI      P0, R0, R0, 1   # 0x3844
        LD_LOCAL         R8, 252   # 0x3848
        LD_LOCAL         R9, 256   # 0x384c
        BRA_PRED         0, L38d0   # 0x3850
        MOVI             R1, 0   # 0x3854
        MOVI             R2, 4094   # 0x3858
L385c:  SHLI             R3, R1, 2   # 0x385c
        C_ADD            R3, R6   # 0x3860
        ADDI48           R3, R3, 21124   # 0x3862
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3868
        SETP_LT_NP       P0, R0, R2, R3   # 0x386c
        BRA_PRED         0, L38d0   # 0x3870
        ADD              R4, R8, R3, R0   # 0x3874
        SZ_GLOBAL_LD_U8  R3, R9, R4, 0, 1   # 0x3878
        SZ_GLOBAL_LD_U8  R4, R9, R4, 0, 0   # 0x387c
        LD_LOCAL         R5, 216   # 0x3880
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3884
        SETP_LE_NP       P0, R0, R5, R4   # 0x3888
        BRA_PRED         0, L38b8   # 0x388c
        C_SHLI           R4, 2   # 0x3890
        C_ADD            R4, R6   # 0x3892
        ADDI48           R5, R4, 20612   # 0x3894
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x389a
        SETP_LT_NPI      P0, R0, R5, 0   # 0x389e
        BRA_PRED         0, L38b8   # 0x38a2
        ADDI48           R4, R4, 20868   # 0x38a6
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x38ac
        SETP_EQ_NP       P0, R0, R4, R3   # 0x38b0
        BRA_PRED         0, L38c6   # 0x38b4
L38b8:  LD_LOCAL         R4, 196   # 0x38b8
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38bc
        C_ADDI           R3, 1   # 0x38c0
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38c2
L38c6:  C_ADDI           R1, 1   # 0x38c6
        SETP_NE_NP       P0, R0, R0, R1   # 0x38c8
        BRA_PRED         0, L385c   # 0x38cc
L38d0:  LD_LOCAL         R0, 228   # 0x38d0
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38d4
        MOVI             R2, 4096   # 0x38d8
        SETP_LT_NP       P0, R0, R0, R2   # 0x38dc
        MOV_P            R2, 0, R0, R0, R0   # 0x38e0
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38e4
        BRA_PRED         0, L3904   # 0x38e8
        ANDI             R1, R2, 3   # 0x38ec
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38f0
        BRA_PRED         4, L390c   # 0x38f4
        MOVI48           R3, 2166136261   # 0x38f8
        MOVI             R2, 0   # 0x38fe
        C_BRA            L395c   # 0x3902
L3904:  MOVI48           R3, 2166136261   # 0x3904
        C_BRA            L3984   # 0x390a
L390c:  MOVI             R3, 8188   # 0x390c
        AND              R4, R2, R3, R0   # 0x3910
        MOVI48           R3, 2166136261   # 0x3914
        MOVI             R2, 0   # 0x391a
        MOVI48           R5, 16777619   # 0x391e
L3924:  ADD              R6, R2, R8, R0   # 0x3924
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x3928
        C_XOR            R3, R7   # 0x392c
        ADDI             R7, R6, 1   # 0x392e
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3932
        C_MUL_LO         R3, R5   # 0x3936
        C_XOR            R3, R7   # 0x3938
        C_MUL_LO         R3, R5   # 0x393a
        ADDI             R7, R6, 2   # 0x393c
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x3940
        C_XOR            R3, R7   # 0x3944
        C_ADDI           R6, 3   # 0x3946
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x3948
        C_MUL_LO         R3, R5   # 0x394c
        C_XOR            R3, R6   # 0x394e
        C_MUL_LO         R3, R5   # 0x3950
        C_ADDI           R2, 4   # 0x3952
        SETP_EQ_NP       P0, R0, R4, R2   # 0x3954
        BRA_PRED         4, L3924   # 0x3958
L395c:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x395c
        BRA_PRED         0, L3984   # 0x3960
        MOVI48           R4, 16777619   # 0x3964
L396a:  ADD              R5, R8, R2, R0   # 0x396a
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x396e
        C_XOR            R3, R5   # 0x3972
        C_MUL_LO         R3, R4   # 0x3974
        C_ADDI           R2, 1   # 0x3976
        ADDI             R1, R1, -1   # 0x3978
        SETP_NE_NPI      P0, R0, R1, 0   # 0x397c
        BRA_PRED         0, L396a   # 0x3980
L3984:  LD_LOCAL         R1, 244   # 0x3984
        LD_LOCAL         R2, 248   # 0x3988
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x398c
        LD_LOCAL         R0, 268   # 0x3990
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3994
        ST_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x3998
        LD_LOCAL         R0, 272   # 0x399c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39a0
        ST_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x39a4
        LD_LOCAL         R0, 196   # 0x39a8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39ac
        ST_GLOBAL_IDX    R3, R1, R2, 0, 16   # 0x39b0
        ST_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x39b4
        LD_LOCAL         R0, 216   # 0x39b8
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39bc
        ST_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x39c0
        LD_LOCAL         R0, 260   # 0x39c4
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39c8
        ST_GLOBAL_IDX    R0, R1, R2, 0, 24   # 0x39cc
        LD_LOCAL         R0, 264   # 0x39d0
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39d4
        ST_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x39d8
        LD_LOCAL         R14, 240   # 0x39dc
        C_RET            224   # 0x39e0
        MOVI             R15, 2   # 0x39e2
        LD_GLOBAL        R15, R15, 24   # 0x39e6
        SRD              R14, 3   # 0x39ea
        C_ADD            R15, R14   # 0x39ec
        SRD              R8, 0   # 0x39ee
        SHLI             R0, R8, 15   # 0x39f0
        MOVI             R5, 2   # 0x39f4
        LD_GLOBAL        R2, R5, 52   # 0x39f8
        LD_GLOBAL        R1, R5, 48   # 0x39fc
        LD_GLOBAL        R9, R5, 44   # 0x3a00
        LD_GLOBAL        R6, R5, 40   # 0x3a04
        LD_GLOBAL        R3, R5, 36   # 0x3a08
        LD_GLOBAL        R4, R5, 32   # 0x3a0c
        LD_GLOBAL        R11, R5, 56   # 0x3a10
        MUL_LO           R5, R8, R11, R0   # 0x3a14
        SHLI             R10, R5, 3   # 0x3a18
        ST_LOCAL         R5, 284   # 0x3a1c
        SHLI             R5, R5, 12   # 0x3a20
        SETP_LT_NPI      P0, R0, R11, 1   # 0x3a24
        C_ADD            R2, R0   # 0x3a28
        C_ADD            R5, R3   # 0x3a2a
        ST_LOCAL         R6, 280   # 0x3a2c
        ST_LOCAL         R1, 288   # 0x3a30
        ST_LOCAL         R4, 292   # 0x3a34
        ST_LOCAL         R8, 324   # 0x3a38
        ST_LOCAL         R2, 296   # 0x3a3c
        ST_LOCAL         R5, 320   # 0x3a40
        ST_LOCAL         R9, 332   # 0x3a44
        ST_LOCAL         R10, 336   # 0x3a48
        BRA_PRED         0, L3aac   # 0x3a4c
        SHLI             R0, R10, 2   # 0x3a50
        C_ADD            R0, R9   # 0x3a54
        ST_GLOBAL        R0, R15, 4   # 0x3a56
        SRAI             R0, R8, 31   # 0x3a5a
        SHRI             R0, R0, 29   # 0x3a5e
        C_ADD            R0, R8   # 0x3a62
        ANDI             R0, R0, -8   # 0x3a64
        SUB              R3, R8, R0, R0   # 0x3a68
        LD_LOCAL         R5, 320   # 0x3a6c
        LD_LOCAL         R6, 280   # 0x3a70
        ST_LOCAL         R11, 300   # 0x3a74
        CALL             R14, 129522   # 0x3a78
        MOVI             R15, 2   # 0x3a7c
        LD_GLOBAL        R15, R15, 24   # 0x3a80
        SRD              R3, 3   # 0x3a84
        C_ADD            R15, R3   # 0x3a86
        LD_LOCAL         R11, 300   # 0x3a88
        LD_LOCAL         R10, 336   # 0x3a8c
        LD_LOCAL         R9, 332   # 0x3a90
        LD_LOCAL         R5, 320   # 0x3a94
        LD_LOCAL         R2, 296   # 0x3a98
        LD_LOCAL         R8, 324   # 0x3a9c
        LD_LOCAL         R4, 292   # 0x3aa0
        LD_LOCAL         R1, 288   # 0x3aa4
        LD_LOCAL         R6, 280   # 0x3aa8
L3aac:  SETP_LT_NPI      P0, R0, R11, 2   # 0x3aac
        BRA_PRED         0, L3c1c   # 0x3ab0
        MOVI             R7, 1   # 0x3ab4
        ADDI             R0, R11, -1   # 0x3ab8
        ANDI             R3, R0, 1   # 0x3abc
        ST_LOCAL         R3, 340   # 0x3ac0
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x3ac4
        BRA_PRED         0, L3bd0   # 0x3ac8
        LD_LOCAL         R6, 284   # 0x3acc
        C_SHLI           R6, 5   # 0x3ad0
        LD_LOCAL         R3, 332   # 0x3ad2
        C_ADD            R3, R6   # 0x3ad6
        MOVI             R9, 16   # 0x3ad8
        MOVI             R10, 0   # 0x3adc
        ANDI             R0, R0, -2   # 0x3ae0
        C_NEG            R0, R0   # 0x3ae4
        ST_LOCAL         R0, 328   # 0x3ae6
        ADDI             R3, R3, 64   # 0x3aea
L3aee:  ST_LOCAL         R3, 284   # 0x3aee
        ST_LOCAL         R10, 308   # 0x3af2
        ST_LOCAL         R9, 304   # 0x3af6
        ST_LOCAL         R7, 300   # 0x3afa
        ADDI             R0, R3, -32   # 0x3afe
        ST_GLOBAL        R0, R15, 4   # 0x3b02
        ADD              R3, R8, R7, R0   # 0x3b06
        ST_LOCAL         R3, 316   # 0x3b0a
        SRAI             R0, R3, 31   # 0x3b0e
        SHRI             R0, R0, 29   # 0x3b12
        C_ADD            R0, R3   # 0x3b16
        ANDI             R0, R0, -8   # 0x3b18
        C_SUB            R3, R0   # 0x3b1c
        ADD              R0, R5, R10, R0   # 0x3b1e
        ST_LOCAL         R0, 312   # 0x3b22
        ADDI48           R5, R0, 4096   # 0x3b26
        LD_LOCAL         R6, 280   # 0x3b2c
        CALL             R14, 129430   # 0x3b30
        MOVI             R15, 2   # 0x3b34
        LD_GLOBAL        R15, R15, 24   # 0x3b38
        SRD              R3, 3   # 0x3b3c
        C_ADD            R15, R3   # 0x3b3e
        LD_LOCAL         R0, 316   # 0x3b40
        C_ADDI           R0, 1   # 0x3b44
        SRAI             R1, R0, 31   # 0x3b46
        SHRI             R1, R1, 29   # 0x3b4a
        C_ADD            R1, R0   # 0x3b4e
        ANDI             R1, R1, -8   # 0x3b50
        SUB              R3, R0, R1, R0   # 0x3b54
        LD_LOCAL         R0, 312   # 0x3b58
        ADDI48           R5, R0, 8192   # 0x3b5c
        LD_LOCAL         R0, 284   # 0x3b62
        ST_GLOBAL        R0, R15, 4   # 0x3b66
        LD_LOCAL         R1, 288   # 0x3b6a
        LD_LOCAL         R2, 296   # 0x3b6e
        LD_LOCAL         R4, 292   # 0x3b72
        LD_LOCAL         R6, 280   # 0x3b76
        CALL             R14, 129393   # 0x3b7a
        MOVI             R15, 2   # 0x3b7e
        LD_GLOBAL        R15, R15, 24   # 0x3b82
        SRD              R3, 3   # 0x3b86
        C_ADD            R15, R3   # 0x3b88
        LD_LOCAL         R3, 284   # 0x3b8a
        LD_LOCAL         R10, 308   # 0x3b8e
        LD_LOCAL         R9, 304   # 0x3b92
        LD_LOCAL         R7, 300   # 0x3b96
        LD_LOCAL         R5, 320   # 0x3b9a
        LD_LOCAL         R2, 296   # 0x3b9e
        LD_LOCAL         R8, 324   # 0x3ba2
        LD_LOCAL         R4, 292   # 0x3ba6
        LD_LOCAL         R1, 288   # 0x3baa
        LD_LOCAL         R6, 280   # 0x3bae
        ADDI48           R10, R10, 8192   # 0x3bb2
        ADDI             R9, R9, 16   # 0x3bb8
        ADDI             R3, R3, 64   # 0x3bbc
        C_ADDI           R7, 2   # 0x3bc0
        LD_LOCAL         R0, 328   # 0x3bc2
        C_ADD            R0, R7   # 0x3bc6
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3bc8
        BRA_PRED         0, L3aee   # 0x3bcc
L3bd0:  LD_LOCAL         R0, 340   # 0x3bd0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3bd4
        LD_LOCAL         R0, 332   # 0x3bd8
        LD_LOCAL         R3, 336   # 0x3bdc
        BRA_PRED         0, L3c1c   # 0x3be0
        C_SHLI           R3, 2   # 0x3be4
        C_ADD            R0, R3   # 0x3be6
        SHLI             R3, R7, 5   # 0x3be8
        C_ADD            R0, R3   # 0x3bec
        ST_GLOBAL        R0, R15, 4   # 0x3bee
        ADD              R0, R7, R8, R0   # 0x3bf2
        SRAI             R3, R0, 31   # 0x3bf6
        SHRI             R3, R3, 29   # 0x3bfa
        C_ADD            R3, R0   # 0x3bfe
        ANDI             R3, R3, -8   # 0x3c00
        SUB              R3, R0, R3, R0   # 0x3c04
        C_SHLI           R7, 12   # 0x3c08
        C_ADD            R5, R7   # 0x3c0a
        CALL             R14, 129320   # 0x3c0c
        MOVI             R15, 2   # 0x3c10
        LD_GLOBAL        R15, R15, 24   # 0x3c14
        SRD              R3, 3   # 0x3c18
        C_ADD            R15, R3   # 0x3c1a
L3c1c:  C_EXIT           0   # 0x3c1c

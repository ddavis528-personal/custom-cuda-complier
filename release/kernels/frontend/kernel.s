# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x39ec.
        C_MOV            R0, R1   # 0x0000
        ADDI48           R7, R2, 23176   # 0x0002
        ANDI             R1, R6, 511   # 0x0008
        MOVI             R15, 24   # 0x000c
        C_BRA            L0024   # 0x0010
L0012:  MOVI             R9, 0   # 0x0012
        C_ADDI           R1, 1   # 0x0016
        ANDI             R1, R1, 511   # 0x0018
L001c:  SETP_EQ_NPI      P0, R0, R9, 0   # 0x001c
        BRA_PRED         4, L00a0   # 0x0020
L0024:  MADLO            R9, R1, R15, R2   # 0x0024
        LD_GLOBAL_IDX    R10, R0, R9, 0, 12   # 0x0028
        SETP_EQ_NPI      P0, R0, R10, 0   # 0x002c
        BRA_PRED         0, L0086   # 0x0030
        LD_GLOBAL_IDX    R10, R0, R9, 0, 0   # 0x0034
        SETP_NE_NP       P0, R0, R10, R6   # 0x0038
        BRA_PRED         0, L0012   # 0x003c
        LD_GLOBAL_IDX    R10, R0, R9, 0, 8   # 0x0040
        SETP_NE_NP       P0, R0, R10, R5   # 0x0044
        BRA_PRED         0, L0012   # 0x0048
        LD_GLOBAL_IDX    R9, R0, R9, 0, 4   # 0x004c
        SETP_LT_NPI      P0, R0, R5, 1   # 0x0050
        BRA_PRED         0, L008c   # 0x0054
        ADD              R10, R7, R9, R0   # 0x0058
        MOVI             R9, 0   # 0x005c
L0060:  ADD              R11, R4, R9, R0   # 0x0060
        SZ_GLOBAL_LD_U8  R11, R3, R11, 0, 0   # 0x0064
        ADD              R12, R10, R9, R0   # 0x0068
        SZ_GLOBAL_LD_U8  R12, R0, R12, 0, 0   # 0x006c
        SETP_NE_NP       P0, R0, R12, R11   # 0x0070
        BRA_PRED         0, L0090   # 0x0074
        C_ADDI           R9, 1   # 0x0078
        SETP_NE_NP       P0, R0, R5, R9   # 0x007a
        BRA_PRED         0, L0060   # 0x007e
        C_MOV            R9, R5   # 0x0082
        C_BRA            L0090   # 0x0084
L0086:  MOVI             R9, 2   # 0x0086
        C_BRA            L001c   # 0x008a
L008c:  MOVI             R9, 0   # 0x008c
L0090:  SETP_EQ_NP       P0, R0, R9, R5   # 0x0090
        MOVI             R9, 1   # 0x0094
        BRA_PRED         4, L0012   # 0x0098
        C_MOV            R8, R1   # 0x009c
        C_BRA            L001c   # 0x009e
L00a0:  SETP_NE_NPI      P0, R0, R9, 2   # 0x00a0
        BRA_PRED         0, L00f0   # 0x00a4
        ADDI48           R15, R2, 27276   # 0x00a8
        LD_GLOBAL_IDX    R8, R0, R15, 0, 0   # 0x00ae
        MOVI             R7, 383   # 0x00b2
        SETP_LT_NP       P0, R0, R7, R8   # 0x00b6
        BRA_PRED         0, L00d8   # 0x00ba
        ADDI48           R7, R2, 27272   # 0x00be
        LD_GLOBAL_IDX    R9, R0, R7, 0, 0   # 0x00c4
        ADD              R10, R9, R5, R0   # 0x00c8
        MOVI             R11, 4097   # 0x00cc
        SETP_LT_NP       P0, R0, R10, R11   # 0x00d0
        BRA_PRED         0, L00f4   # 0x00d4
L00d8:  MOVI             R1, 0   # 0x00d8
        ADDI48           R15, R2, 27324   # 0x00dc
L00e2:  LD_GLOBAL_IDX    R8, R0, R15, 0, 0   # 0x00e2
L00e6:  ADDI             R2, R8, 1   # 0x00e6
        ST_GLOBAL_IDX    R2, R0, R15, 0, 0   # 0x00ea
        C_RET            224   # 0x00ee
L00f0:  C_MOV            R1, R8   # 0x00f0
        C_RET            224   # 0x00f2
L00f4:  MOVI             R10, 24   # 0x00f4
        MADLO            R10, R1, R10, R2   # 0x00f8
        ST_GLOBAL_IDX    R6, R0, R10, 0, 0   # 0x00fc
        MOVI             R6, 0   # 0x0100
        ST_GLOBAL_IDX    R6, R0, R10, 0, 20   # 0x0104
        ST_GLOBAL_IDX    R6, R0, R10, 0, 16   # 0x0108
        MOVI             R6, 1   # 0x010c
        ST_GLOBAL_IDX    R6, R0, R10, 0, 12   # 0x0110
        ST_GLOBAL_IDX    R9, R0, R10, 0, 4   # 0x0114
        ST_GLOBAL_IDX    R5, R0, R10, 0, 8   # 0x0118
        SETP_LT_NPI      P0, R0, R5, 1   # 0x011c
        BRA_PRED         0, L00e6   # 0x0120
        MOVI             R6, 0   # 0x0124
        ANDI             R8, R5, 1   # 0x0128
        SETP_EQ_NPI      P0, R0, R5, 1   # 0x012c
        BRA_PRED         0, L0184   # 0x0130
        MOVI48           R15, 2147483646   # 0x0134
        C_AND            R5, R15   # 0x013a
L013c:  ADD              R15, R6, R4, R0   # 0x013c
        SZ_GLOBAL_LD_U8  R9, R3, R15, 0, 0   # 0x0140
        LD_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x0144
        ADDI             R11, R10, 1   # 0x0148
        ST_GLOBAL_IDX    R11, R0, R7, 0, 0   # 0x014c
        C_ADD            R10, R2   # 0x0150
        ADDI48           R10, R10, 23176   # 0x0152
        SZ_GLOBAL_ST_8   R9, R0, R10, 0, 0   # 0x0158
        C_ADDI           R15, 1   # 0x015c
        SZ_GLOBAL_LD_U8  R15, R3, R15, 0, 0   # 0x015e
        LD_GLOBAL_IDX    R9, R0, R7, 0, 0   # 0x0162
        ADDI             R10, R9, 1   # 0x0166
        ST_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x016a
        C_ADD            R9, R2   # 0x016e
        ADDI48           R9, R9, 23176   # 0x0170
        SZ_GLOBAL_ST_8   R15, R0, R9, 0, 0   # 0x0176
        C_ADDI           R6, 2   # 0x017a
        SETP_NE_NP       P0, R0, R5, R6   # 0x017c
        BRA_PRED         0, L013c   # 0x0180
L0184:  ADDI48           R15, R2, 27276   # 0x0184
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x018a
        BRA_PRED         0, L00e2   # 0x018e
        C_ADD            R4, R6   # 0x0192
        SZ_GLOBAL_LD_U8  R3, R3, R4, 0, 0   # 0x0194
        LD_GLOBAL_IDX    R4, R0, R7, 0, 0   # 0x0198
        ADDI             R5, R4, 1   # 0x019c
        ST_GLOBAL_IDX    R5, R0, R7, 0, 0   # 0x01a0
        C_ADD            R2, R4   # 0x01a4
        ADDI48           R2, R2, 23176   # 0x01a6
        SZ_GLOBAL_ST_8   R3, R0, R2, 0, 0   # 0x01ac
        C_BRA            L00e2   # 0x01b0
        ADDI48           R0, R2, 27308   # 0x01b2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x01b8
        SHLI             R0, R0, 16   # 0x01bc
        ADDI48           R3, R2, 27304   # 0x01c0
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x01c6
        SHRI             R3, R4, 16   # 0x01ca
        C_OR             R3, R0   # 0x01ce
        ADDI48           R8, R2, 27344   # 0x01d0
        LD_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x01d6
        MOVI             R0, 65535   # 0x01da
        AND              R10, R4, R0, R0   # 0x01de
        PMOV_IMM         P0, 0   # 0x01e2
        MOVI             R0, 12   # 0x01e8
        ADDI48           R4, R2, 27316   # 0x01ec
        PMOV_IMM         P1, 4294967295   # 0x01f2
        C_BRA            L0214   # 0x01f8
L01fa:  POR              P2, 0, 0   # 0x01fa
        BRA_PRED         2, L0214   # 0x01fc
        C_BRA            L027a   # 0x0200
L0202:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0202
        C_ADDI           R6, 1   # 0x0206
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0208
L020c:  C_ADDI           R13, 1   # 0x020c
L020e:  POR              P2, 1, 1   # 0x020e
        BRA_PRED         6, L027a   # 0x0210
L0214:  ADD              R7, R10, R13, R0   # 0x0214
        SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 0   # 0x0218
        SETP_LT_NP       P2, R0, R0, R6   # 0x021c
        BRA_PRED         6, L023e   # 0x0220
        SETP_EQ_NPI      P2, R0, R6, 13   # 0x0224
        BRA_PRED         2, L020c   # 0x0228
        SETP_EQ_NPI      P2, R0, R6, 47   # 0x022c
        BRA_PRED         2, L0250   # 0x0230
        SETP_NE_NPI      P2, R0, R6, 32   # 0x0234
        BRA_PRED         6, L020c   # 0x0238
        C_BRA            L01fa   # 0x023c
L023e:  SETP_EQ_NPI      P2, R0, R6, 9   # 0x023e
        BRA_PRED         2, L020c   # 0x0242
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x0246
        BRA_PRED         2, L0202   # 0x024a
        C_BRA            L01fa   # 0x024e
L0250:  SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 1   # 0x0250
        SETP_NE_NPI      P2, R0, R6, 47   # 0x0254
        BRA_PRED         2, L01fa   # 0x0258
        C_ADDI           R13, 2   # 0x025c
L025e:  ADD              R6, R10, R13, R0   # 0x025e
        SZ_GLOBAL_LD_U8  R6, R3, R6, 0, 0   # 0x0262
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x0266
        BRA_PRED         2, L020e   # 0x026a
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x026e
        BRA_PRED         2, L020e   # 0x0272
        C_ADDI           R13, 1   # 0x0276
        C_BRA            L025e   # 0x0278
L027a:  ADD              R4, R10, R13, R0   # 0x027a
        SZ_GLOBAL_LD_U8  R7, R3, R4, 0, 0   # 0x027e
        MOVI             R0, 0   # 0x0282
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x0286
        BRA_PRED         0, L0322   # 0x028a
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x028e
        BRA_PRED         0, L032a   # 0x0292
        SHLI             R6, R7, 24   # 0x0296
        SRAI             R6, R6, 24   # 0x029a
        ORI              R15, R6, 32   # 0x029e
        ADDI             R15, R15, -123   # 0x02a2
        SETP_LT_U_NPI    P0, R0, R15, -26   # 0x02a6
        BRA_PRED         4, L032a   # 0x02aa
        ADDI             R15, R6, -58   # 0x02ae
        SETP_LT_U_NPI    P0, R0, R15, -10   # 0x02b2
        BRA_PRED         4, L03de   # 0x02b6
        ADDI             R4, R13, 1   # 0x02ba
        ADD              R5, R10, R4, R0   # 0x02be
        SZ_GLOBAL_LD_U8  R5, R3, R5, 0, 0   # 0x02c2
        MOVI             R3, 46   # 0x02c6
        SETP_LT_NP       P0, R0, R3, R7   # 0x02ca
        MOVI             R3, 19   # 0x02ce
        BRA_PRED         4, L04a4   # 0x02d2
        MOVI             R6, 93   # 0x02d6
        SETP_LT_NP       P0, R0, R6, R7   # 0x02da
        BRA_PRED         0, L04dc   # 0x02de
        MOVI             R6, 59   # 0x02e2
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e6
        BRA_PRED         4, L055c   # 0x02ea
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02ee
        BRA_PRED         0, L05f8   # 0x02f2
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02f6
        BRA_PRED         0, L05ce   # 0x02fa
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x02fe
        BRA_PRED         4, L0612   # 0x0302
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0306
        BRA_PRED         0, L0650   # 0x030a
        MOVI             R3, 29   # 0x030e
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0312
        BRA_PRED         0, L0612   # 0x0316
        MOVI             R3, 32   # 0x031a
        BRA              L0654   # 0x031e
L0322:  MOVI             R3, 0   # 0x0322
        BRA              L047a   # 0x0326
L032a:  ST_LOCAL         R8, 24   # 0x032a
        ST_LOCAL         R14, 20   # 0x032e
        MOVI48           R6, 2166136261   # 0x0332
        MOVI             R5, 0   # 0x0338
        MOVI48           R0, 16777619   # 0x033c
        MOVI48           R14, 4294967269   # 0x0342
        MOVI48           R15, 4294967285   # 0x0348
L034e:  ANDI             R7, R7, 255   # 0x034e
        C_XOR            R6, R7   # 0x0352
        C_MUL_LO         R6, R0   # 0x0354
        ADD              R7, R13, R5, R0   # 0x0356
        C_ADD            R7, R10   # 0x035a
        C_ADDI           R7, 1   # 0x035c
        SZ_GLOBAL_LD_U8  R7, R3, R7, 0, 0   # 0x035e
        C_ADDI           R5, 1   # 0x0362
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x0364
        BRA_PRED         0, L034e   # 0x0368
        SHLI             R8, R7, 24   # 0x036c
        SRAI             R8, R8, 24   # 0x0370
        ORI              R9, R8, 32   # 0x0374
        ADDI             R9, R9, -123   # 0x0378
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x037c
        BRA_PRED         0, L034e   # 0x0380
        ADDI             R8, R8, -58   # 0x0384
        SETP_LT_U_NP     P0, R0, R15, R8   # 0x0388
        BRA_PRED         0, L034e   # 0x038c
        ST_LOCAL         R1, 12   # 0x0390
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
        C_BRA            L047a   # 0x03dc
L03de:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03de
        BRA_PRED         0, L044c   # 0x03e2
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03e6
        ANDI             R0, R0, 223   # 0x03ea
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03ee
        BRA_PRED         0, L044c   # 0x03f2
        MOVI             R0, 0   # 0x03f6
        C_ADDI           R13, 1   # 0x03fa
        MOVI             R4, 9   # 0x03fc
        PMOV_IMM         P0, 4294967295   # 0x0400
        C_BRA            L0428   # 0x0406
L0408:  ORI              R6, R7, 32   # 0x0408
        SHLI             R7, R0, 4   # 0x040c
        C_ADD            R7, R6   # 0x0410
        ADDI             R7, R7, -87   # 0x0412
        ADDI             R6, R6, -97   # 0x0416
        SETP_LT_U_NPI    P1, R0, R6, 6   # 0x041a
        MOV_P            R0, 1, R7, R0, R0   # 0x041e
        C_ADDI           R13, 1   # 0x0422
        BRA_PRED         5, L0476   # 0x0424
L0428:  ADD              R6, R13, R10, R0   # 0x0428
        C_ADDI           R6, 1   # 0x042c
        SZ_GLOBAL_LD_S8  R7, R3, R6, 0, 0   # 0x042e
        ADDI             R6, R7, -48   # 0x0432
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x0436
        BRA_PRED         1, L0408   # 0x043a
        C_SHLI           R0, 4   # 0x043e
        C_OR             R0, R6   # 0x0440
        POR              P1, 0, 0   # 0x0442
        C_ADDI           R13, 1   # 0x0444
        BRA_PRED         1, L0428   # 0x0446
        C_BRA            L0476   # 0x044a
L044c:  MOVI             R0, 0   # 0x044c
        ADDI             R7, R6, -48   # 0x0450
        MOVI             R4, 10   # 0x0454
        MOVI             R6, 9   # 0x0458
L045c:  MADLO            R0, R0, R4, R7   # 0x045c
        C_ADDI           R13, 1   # 0x0460
        ADD              R7, R10, R13, R0   # 0x0462
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x0466
        ADDI             R7, R7, -48   # 0x046a
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x046e
        BRA_PRED         4, L045c   # 0x0472
L0476:  MOVI             R3, 1   # 0x0476
L047a:  ST_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x047a
        ADDI48           R4, R2, 27340   # 0x047e
        ST_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x0484
        ADDI48           R0, R2, 27336   # 0x0488
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x048e
        ADDI48           R0, R2, 27320   # 0x0492
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0498
        C_ADDI           R2, 1   # 0x049c
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x049e
        C_RET            224   # 0x04a2
L04a4:  MOVI             R6, 40   # 0x04a4
        SETP_LT_NP       P0, R0, R6, R7   # 0x04a8
        BRA_PRED         4, L0508   # 0x04ac
        MOVI             R5, 42   # 0x04b0
        SETP_LT_NP       P0, R0, R5, R7   # 0x04b4
        BRA_PRED         4, L0544   # 0x04b8
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x04bc
        BRA_PRED         0, L05c4   # 0x04c0
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x04c4
        BRA_PRED         0, L05ba   # 0x04c8
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04cc
        BRA_PRED         4, L0612   # 0x04d0
        MOVI             R3, 34   # 0x04d4
        C_MOV            R13, R4   # 0x04d8
        C_BRA            L047a   # 0x04da
L04dc:  MOVI             R6, 123   # 0x04dc
        SETP_LT_NP       P0, R0, R6, R7   # 0x04e0
        BRA_PRED         4, L0574   # 0x04e4
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04e8
        BRA_PRED         0, L0618   # 0x04ec
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04f0
        BRA_PRED         0, L05e4   # 0x04f4
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x04f8
        BRA_PRED         4, L0612   # 0x04fc
        MOVI             R3, 18   # 0x0500
        C_MOV            R13, R4   # 0x0504
        C_BRA            L047a   # 0x0506
L0508:  MOVI             R6, 37   # 0x0508
        SETP_LT_NP       P0, R0, R6, R7   # 0x050c
        BRA_PRED         0, L052c   # 0x0510
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x0514
        BRA_PRED         0, L058e   # 0x0518
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x051c
        BRA_PRED         4, L0612   # 0x0520
        MOVI             R3, 37   # 0x0524
        C_MOV            R13, R4   # 0x0528
        C_BRA            L047a   # 0x052a
L052c:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x052c
        BRA_PRED         0, L05a4   # 0x0530
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x0534
        BRA_PRED         4, L0612   # 0x0538
        MOVI             R3, 10   # 0x053c
        C_MOV            R13, R4   # 0x0540
        C_BRA            L047a   # 0x0542
L0544:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x0544
        BRA_PRED         0, L05ee   # 0x0548
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x054c
        BRA_PRED         4, L0612   # 0x0550
        MOVI             R3, 35   # 0x0554
        C_MOV            R13, R4   # 0x0558
        C_BRA            L047a   # 0x055a
L055c:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x055c
        BRA_PRED         0, L0636   # 0x0560
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x0564
        BRA_PRED         4, L0612   # 0x0568
        MOVI             R3, 15   # 0x056c
        C_MOV            R13, R4   # 0x0570
        C_BRA            L047a   # 0x0572
L0574:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x0574
        BRA_PRED         0, L0640   # 0x0578
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x057c
        BRA_PRED         4, L0612   # 0x0580
        MOVI             R3, 12   # 0x0584
        C_MOV            R13, R4   # 0x0588
        BRA              L047a   # 0x058a
L058e:  ADDI             R3, R13, 2   # 0x058e
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x0592
        MOV_P            R4, 0, R3, R0, R0   # 0x0596
        MOVI             R5, 26   # 0x059a
        MOVI             R3, 17   # 0x059e
        C_BRA            L062c   # 0x05a2
L05a4:  ADDI             R3, R13, 2   # 0x05a4
        SETP_EQ_NPI      P0, R0, R5, 38   # 0x05a8
        MOV_P            R4, 0, R3, R0, R0   # 0x05ac
        MOVI             R5, 21   # 0x05b0
        MOVI             R3, 24   # 0x05b4
        C_BRA            L062c   # 0x05b8
L05ba:  MOVI             R3, 14   # 0x05ba
        C_MOV            R13, R4   # 0x05be
        BRA              L047a   # 0x05c0
L05c4:  MOVI             R3, 33   # 0x05c4
        C_MOV            R13, R4   # 0x05c8
        BRA              L047a   # 0x05ca
L05ce:  ADDI             R3, R13, 2   # 0x05ce
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x05d2
        MOV_P            R4, 0, R3, R0, R0   # 0x05d6
        MOVI             R5, 25   # 0x05da
        MOVI             R3, 16   # 0x05de
        C_BRA            L062c   # 0x05e2
L05e4:  MOVI             R3, 13   # 0x05e4
        C_MOV            R13, R4   # 0x05e8
        BRA              L047a   # 0x05ea
L05ee:  MOVI             R3, 11   # 0x05ee
        C_MOV            R13, R4   # 0x05f2
        BRA              L047a   # 0x05f4
L05f8:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x05f8
        BRA_PRED         0, L064a   # 0x05fc
        MOVI             R3, 27   # 0x0600
        SETP_NE_NPI      P0, R0, R5, 60   # 0x0604
        BRA_PRED         0, L0612   # 0x0608
        MOVI             R3, 31   # 0x060c
        C_BRA            L0654   # 0x0610
L0612:  C_MOV            R13, R4   # 0x0612
        BRA              L047a   # 0x0614
L0618:  ADDI             R3, R13, 2   # 0x0618
        SETP_EQ_NPI      P0, R0, R5, 124   # 0x061c
        MOV_P            R4, 0, R3, R0, R0   # 0x0620
        MOVI             R5, 20   # 0x0624
        MOVI             R3, 22   # 0x0628
L062c:  MOV_P            R3, 0, R5, R0, R0   # 0x062c
        C_MOV            R13, R4   # 0x0630
        BRA              L047a   # 0x0632
L0636:  MOVI             R3, 36   # 0x0636
        C_MOV            R13, R4   # 0x063a
        BRA              L047a   # 0x063c
L0640:  MOVI             R3, 23   # 0x0640
        C_MOV            R13, R4   # 0x0644
        BRA              L047a   # 0x0646
L064a:  MOVI             R3, 28   # 0x064a
        C_BRA            L0654   # 0x064e
L0650:  MOVI             R3, 30   # 0x0650
L0654:  C_ADDI           R13, 2   # 0x0654
        BRA              L047a   # 0x0656
        ADDI48           R0, R2, 27360   # 0x065a
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0660
        ADDI             R4, R3, 128   # 0x0664
        MOVI             R5, 255   # 0x0668
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x066c
        BRA_PRED         0, L06b4   # 0x0670
        MOVI             R4, 4095   # 0x0674
        SETP_LT_NP       P0, R0, R4, R6   # 0x0678
        BRA_PRED         0, L06fa   # 0x067c
        ADDI48           R4, R2, 27356   # 0x0680
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0686
        SHLI             R4, R4, 16   # 0x068a
        ADDI48           R5, R2, 27352   # 0x068e
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0694
        SHRI             R7, R5, 16   # 0x0698
        C_OR             R4, R7   # 0x069c
        MOVI             R7, 65535   # 0x069e
        C_AND            R5, R7   # 0x06a2
        C_ADD            R5, R6   # 0x06a4
        MOVI             R6, 1   # 0x06a6
        SZ_GLOBAL_ST_8   R6, R4, R5, 0, 0   # 0x06aa
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06ae
        C_BRA            L070a   # 0x06b2
L06b4:  MOVI             R4, 4095   # 0x06b4
        SETP_LT_NP       P0, R0, R4, R6   # 0x06b8
        ADDI48           R4, R2, 27324   # 0x06bc
        ADDI48           R5, R2, 27356   # 0x06c2
        ADDI48           R2, R2, 27352   # 0x06c8
        BRA_PRED         0, L0748   # 0x06ce
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x06d2
        SHLI             R7, R7, 16   # 0x06d6
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x06da
        SHRI             R8, R15, 16   # 0x06de
        C_OR             R7, R8   # 0x06e2
        MOVI             R8, 65535   # 0x06e4
        C_AND            R15, R8   # 0x06e8
        C_ADD            R6, R15   # 0x06ea
        MOVI             R15, 2   # 0x06ec
        SZ_GLOBAL_ST_8   R15, R7, R6, 0, 0   # 0x06f0
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06f4
        C_BRA            L0752   # 0x06f8
L06fa:  ADDI48           R4, R2, 27324   # 0x06fa
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0700
        C_ADDI           R5, 1   # 0x0704
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0706
L070a:  ADDI             R7, R6, 1   # 0x070a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x070e
        MOVI             R4, 4094   # 0x0712
        SETP_LT_NP       P0, R0, R4, R6   # 0x0716
        BRA_PRED         0, L078a   # 0x071a
        ADDI48           R4, R2, 27356   # 0x071e
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0724
        SHLI             R4, R4, 16   # 0x0728
        ADDI48           R2, R2, 27352   # 0x072c
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0732
        SHRI             R5, R2, 16   # 0x0736
        C_OR             R4, R5   # 0x073a
        MOVI             R5, 65535   # 0x073c
        C_AND            R2, R5   # 0x0740
        C_ADD            R2, R7   # 0x0742
        BRA              L0862   # 0x0744
L0748:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0748
        C_ADDI           R7, 1   # 0x074c
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x074e
L0752:  ADDI             R7, R6, 1   # 0x0752
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0756
        MOVI             R15, 4094   # 0x075a
        SETP_LT_NP       P0, R0, R15, R6   # 0x075e
        BRA_PRED         0, L079c   # 0x0762
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0766
        SHLI             R6, R6, 16   # 0x076a
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x076e
        SHRI             R8, R15, 16   # 0x0772
        C_OR             R6, R8   # 0x0776
        MOVI             R8, 65535   # 0x0778
        C_AND            R15, R8   # 0x077c
        C_ADD            R7, R15   # 0x077e
        SZ_GLOBAL_ST_8   R3, R6, R7, 0, 0   # 0x0780
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0784
        C_BRA            L07a6   # 0x0788
L078a:  ADDI48           R2, R2, 27324   # 0x078a
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0790
        C_ADDI           R3, 1   # 0x0794
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x0796
        C_BRA            L0876   # 0x079a
L079c:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x079c
        C_ADDI           R6, 1   # 0x07a0
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07a2
L07a6:  ADDI             R15, R7, 1   # 0x07a6
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07aa
        MOVI             R6, 4094   # 0x07ae
        SETP_LT_NP       P0, R0, R6, R7   # 0x07b2
        BRA_PRED         0, L07e2   # 0x07b6
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07ba
        SHLI             R6, R6, 16   # 0x07be
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07c2
        SHRI             R8, R7, 16   # 0x07c6
        C_OR             R6, R8   # 0x07ca
        MOVI             R8, 65535   # 0x07cc
        C_AND            R7, R8   # 0x07d0
        C_ADD            R7, R15   # 0x07d2
        SHRI             R15, R3, 8   # 0x07d4
        SZ_GLOBAL_ST_8   R15, R6, R7, 0, 0   # 0x07d8
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07dc
        C_BRA            L07ec   # 0x07e0
L07e2:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07e2
        C_ADDI           R6, 1   # 0x07e6
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07e8
L07ec:  ADDI             R6, R15, 1   # 0x07ec
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x07f0
        MOVI             R7, 4094   # 0x07f4
        SETP_LT_NP       P0, R0, R7, R15   # 0x07f8
        SRAI             R3, R3, 16   # 0x07fc
        BRA_PRED         0, L0828   # 0x0800
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x0804
        SHLI             R7, R7, 16   # 0x0808
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x080c
        SHRI             R8, R15, 16   # 0x0810
        C_OR             R7, R8   # 0x0814
        MOVI             R8, 65535   # 0x0816
        C_AND            R15, R8   # 0x081a
        C_ADD            R6, R15   # 0x081c
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x081e
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0822
        C_BRA            L0832   # 0x0826
L0828:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0828
        C_ADDI           R7, 1   # 0x082c
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x082e
L0832:  ADDI             R7, R6, 1   # 0x0832
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0836
        MOVI             R15, 4094   # 0x083a
        SETP_LT_NP       P0, R0, R15, R6   # 0x083e
        BRA_PRED         0, L086c   # 0x0842
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x0846
        SHLI             R4, R4, 16   # 0x084a
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x084e
        SHRI             R5, R2, 16   # 0x0852
        C_OR             R4, R5   # 0x0856
        MOVI             R5, 65535   # 0x0858
        C_AND            R2, R5   # 0x085c
        C_ADD            R2, R7   # 0x085e
        C_SHRI           R3, 8   # 0x0860
L0862:  SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x0862
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0866
        C_BRA            L0876   # 0x086a
L086c:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x086c
        C_ADDI           R2, 1   # 0x0870
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0872
L0876:  ADDI             R2, R7, 1   # 0x0876
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x087a
        C_RET            224   # 0x087e
        MOVI             R0, 1   # 0x0880
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x0884
        MOVI             R0, 29   # 0x0888
        SETP_LT_NP       P0, R0, R0, R1   # 0x088c
        BRA_PRED         0, L08c2   # 0x0890
        MOVI             R0, 25   # 0x0894
        SETP_LT_NP       P0, R0, R0, R1   # 0x0898
        BRA_PRED         0, L08f4   # 0x089c
        MOVI             R0, 23   # 0x08a0
        SETP_LT_NP       P0, R0, R0, R1   # 0x08a4
        BRA_PRED         0, L093a   # 0x08a8
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x08ac
        BRA_PRED         0, L0a08   # 0x08b0
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x08b4
        BRA_PRED         4, L0a5c   # 0x08b8
        XOR              R1, R3, R2, R0   # 0x08bc
        C_RET            224   # 0x08c0
L08c2:  MOVI             R0, 33   # 0x08c2
        SETP_LT_NP       P0, R0, R0, R1   # 0x08c6
        BRA_PRED         0, L0918   # 0x08ca
        MOVI             R0, 31   # 0x08ce
        SETP_LT_NP       P0, R0, R0, R1   # 0x08d2
        BRA_PRED         0, L0950   # 0x08d6
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x08da
        BRA_PRED         0, L0a0e   # 0x08de
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x08e2
        BRA_PRED         4, L0a5c   # 0x08e6
        ANDI             R0, R3, 31   # 0x08ea
        SHL              R1, R2, R0, R0   # 0x08ee
        C_RET            224   # 0x08f2
L08f4:  MOVI             R0, 27   # 0x08f4
        SETP_LT_NP       P0, R0, R0, R1   # 0x08f8
        BRA_PRED         0, L0966   # 0x08fc
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x0900
        BRA_PRED         0, L0a14   # 0x0904
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x0908
        BRA_PRED         4, L0a5c   # 0x090c
        SETP_LT_NP       P0, R0, R2, R3   # 0x0910
        BRA              L0a34   # 0x0914
L0918:  MOVI             R0, 35   # 0x0918
        SETP_LT_NP       P0, R0, R0, R1   # 0x091c
        BRA_PRED         0, L097c   # 0x0920
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x0924
        BRA_PRED         0, L0a1a   # 0x0928
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x092c
        BRA_PRED         4, L0a5c   # 0x0930
        MUL_LO           R1, R3, R2, R0   # 0x0934
        C_RET            224   # 0x0938
L093a:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x093a
        BRA_PRED         0, L0a20   # 0x093e
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x0942
        BRA_PRED         4, L0a5c   # 0x0946
        SETP_EQ_NP       P0, R0, R2, R3   # 0x094a
        C_BRA            L0a34   # 0x094e
L0950:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x0950
        BRA_PRED         0, L0a26   # 0x0954
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x0958
        BRA_PRED         4, L0a5c   # 0x095c
        ADD              R1, R3, R2, R0   # 0x0960
        C_RET            224   # 0x0964
L0966:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x0966
        BRA_PRED         0, L0a30   # 0x096a
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x096e
        BRA_PRED         4, L0a5c   # 0x0972
        SETP_LT_NP       P0, R0, R3, R2   # 0x0976
        C_BRA            L0a34   # 0x097a
L097c:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x097c
        BRA_PRED         0, L0a3e   # 0x0980
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x0984
        BRA_PRED         4, L0a5c   # 0x0988
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x098c
        BRA_PRED         0, L0a5c   # 0x0990
        MOVI48           R0, 2147483648   # 0x0994
        SETP_NE_NP       P0, R0, R2, R0   # 0x099a
        BRA_PRED         0, L09aa   # 0x099e
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x09a2
        BRA_PRED         0, L0a5c   # 0x09a6
L09aa:  SRAI             R0, R3, 31   # 0x09aa
        XOR              R1, R3, R0, R0   # 0x09ae
        SUB              R0, R1, R0, R0   # 0x09b2
        SRAI             R1, R2, 31   # 0x09b6
        XOR              R3, R2, R1, R0   # 0x09ba
        SUB              R1, R3, R1, R0   # 0x09be
        RCP_U32          R3, R0, R0, R0   # 0x09c2
        MUL_LO           R4, R3, R0, R0   # 0x09c6
        C_NEG            R4, R4   # 0x09ca
        MUL_HI_U         R4, R3, R4, R0   # 0x09cc
        C_ADD            R3, R4   # 0x09d0
        MUL_HI_U         R3, R1, R3, R0   # 0x09d2
        MUL_LO           R4, R3, R0, R0   # 0x09d6
        SUB              R4, R1, R4, R0   # 0x09da
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09de
        ADDI             R5, R3, 1   # 0x09e2
        MOV_P            R3, 0, R5, R0, R0   # 0x09e6
        SUB              R5, R4, R0, R0   # 0x09ea
        MOV_P            R4, 0, R5, R0, R0   # 0x09ee
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09f2
        ADDI             R4, R3, 1   # 0x09f6
        MOV_P            R3, 0, R4, R0, R0   # 0x09fa
        C_MUL_LO         R0, R3   # 0x09fe
        C_SUB            R1, R0   # 0x0a00
        SETP_LT_NPI      P0, R0, R2, 0   # 0x0a02
        C_BRA            L0abe   # 0x0a06
L0a08:  OR               R1, R3, R2, R0   # 0x0a08
        C_RET            224   # 0x0a0c
L0a0e:  SETP_LE_NP       P0, R0, R3, R2   # 0x0a0e
        C_BRA            L0a34   # 0x0a12
L0a14:  SETP_NE_NP       P0, R0, R2, R3   # 0x0a14
        C_BRA            L0a34   # 0x0a18
L0a1a:  SUB              R1, R2, R3, R0   # 0x0a1a
        C_RET            224   # 0x0a1e
L0a20:  AND              R1, R3, R2, R0   # 0x0a20
        C_RET            224   # 0x0a24
L0a26:  ANDI             R0, R3, 31   # 0x0a26
        SRA              R1, R2, R0, R0   # 0x0a2a
        C_RET            224   # 0x0a2e
L0a30:  SETP_LE_NP       P0, R0, R2, R3   # 0x0a30
L0a34:  MOVI             R1, 0   # 0x0a34
        ADDI_P           R1, 0, R1, 1   # 0x0a38
        C_RET            224   # 0x0a3c
L0a3e:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0a3e
        BRA_PRED         0, L0a5c   # 0x0a42
        MOVI48           R0, 2147483648   # 0x0a46
        SETP_NE_NP       P0, R0, R2, R0   # 0x0a4c
        BRA_PRED         0, L0a66   # 0x0a50
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0a54
        BRA_PRED         4, L0a66   # 0x0a58
L0a5c:  MOVI             R1, 0   # 0x0a5c
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a60
        C_RET            224   # 0x0a64
L0a66:  SRAI             R0, R3, 31   # 0x0a66
        XOR              R1, R3, R0, R0   # 0x0a6a
        SUB              R0, R1, R0, R0   # 0x0a6e
        SRAI             R1, R2, 31   # 0x0a72
        XOR              R4, R2, R1, R0   # 0x0a76
        C_SUB            R4, R1   # 0x0a7a
        RCP_U32          R1, R0, R0, R0   # 0x0a7c
        MUL_LO           R5, R1, R0, R0   # 0x0a80
        C_NEG            R5, R5   # 0x0a84
        MUL_HI_U         R5, R1, R5, R0   # 0x0a86
        C_ADD            R1, R5   # 0x0a8a
        MUL_HI_U         R1, R4, R1, R0   # 0x0a8c
        MUL_LO           R5, R1, R0, R0   # 0x0a90
        C_SUB            R4, R5   # 0x0a94
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a96
        ADDI             R5, R1, 1   # 0x0a9a
        MOV_P            R1, 0, R5, R0, R0   # 0x0a9e
        SUB              R5, R4, R0, R0   # 0x0aa2
        MOV_P            R4, 0, R5, R0, R0   # 0x0aa6
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0aaa
        ADDI             R0, R1, 1   # 0x0aae
        MOV_P            R1, 0, R0, R0, R0   # 0x0ab2
        XOR              R0, R2, R3, R0   # 0x0ab6
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0aba
L0abe:  C_NEG            R0, R1   # 0x0abe
        MOV_P            R1, 0, R0, R0, R0   # 0x0ac0
        C_RET            224   # 0x0ac4
        MOVI             R15, 2   # 0x0ac6
        LD_GLOBAL        R15, R15, 24   # 0x0aca
        SRD              R0, 3   # 0x0ace
        C_ADD            R15, R0   # 0x0ad0
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0ad2
        MOVI             R0, 21   # 0x0ad6
        SETP_LT_NP       P0, R0, R0, R6   # 0x0ada
        BRA_PRED         0, L0b54   # 0x0ade
        ANDI             R0, R6, -2   # 0x0ae2
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0ae6
        BRA_PRED         4, L0b54   # 0x0aea
        ADDI             R0, R6, -4   # 0x0aee
        MOVI             R3, 2   # 0x0af2
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0af6
        BRA_PRED         0, L0ea8   # 0x0afa
        ADDI48           R0, R2, 20352   # 0x0afe
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b04
        MOVI             R3, 0   # 0x0b08
        SETP_LT_NP       P0, R0, R3, R0   # 0x0b0c
        BRA_PRED         4, L0b6a   # 0x0b10
        ADDI             R0, R0, -1   # 0x0b14
        MOVI             R3, 12   # 0x0b18
        MADLO            R3, R0, R3, R2   # 0x0b1c
        ADDI48           R4, R3, 19204   # 0x0b20
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0b26
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0b2a
        BRA_PRED         0, L0db4   # 0x0b2e
        ADDI48           R3, R3, 19208   # 0x0b32
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b38
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0b3c
        BRA_PRED         0, L0e40   # 0x0b40
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0b44
        BRA_PRED         0, L0e50   # 0x0b48
        C_MOV            R10, R14   # 0x0b4c
        C_NEG            R9, R3   # 0x0b4e
        BRA              L0e54   # 0x0b50
L0b54:  ADDI48           R0, R2, 20352   # 0x0b54
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b5a
        MOVI             R7, 1   # 0x0b5e
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b62
        BRA_PRED         0, L0b7a   # 0x0b66
L0b6a:  ADDI48           R0, R2, 27324   # 0x0b6a
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b70
        C_ADDI           R2, 1   # 0x0b74
        BRA              L0ea4   # 0x0b76
L0b7a:  ADDI             R7, R5, -1   # 0x0b7a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b7e
        SETP_LT_NPI      P0, R0, R6, 22   # 0x0b82
        BRA_PRED         0, L0c32   # 0x0b86
        MOVI             R0, 12   # 0x0b8a
        MADLO            R0, R7, R0, R2   # 0x0b8e
        ADDI48           R3, R0, 19192   # 0x0b92
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b98
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0b9c
        BRA_PRED         0, L0cea   # 0x0ba0
        ADDI48           R0, R0, 19204   # 0x0ba4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0baa
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bae
        BRA_PRED         0, L0cea   # 0x0bb2
        MOVI             R0, 12   # 0x0bb6
        MADLO            R8, R7, R0, R2   # 0x0bba
        ADDI48           R0, R8, 19208   # 0x0bbe
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0bc4
        ADDI48           R10, R8, 19196   # 0x0bc8
        LD_GLOBAL_IDX    R0, R1, R10, 0, 0   # 0x0bce
        C_MOV            R12, R1   # 0x0bd2
        C_MOV            R1, R6   # 0x0bd4
        C_MOV            R9, R2   # 0x0bd6
        C_MOV            R2, R0   # 0x0bd8
        C_MOV            R4, R15   # 0x0bda
        MOVI             R5, 0   # 0x0bdc
        C_MOV            R11, R14   # 0x0be0
        CALL             R14, 130637   # 0x0be2
        MOVI             R15, 2   # 0x0be6
        LD_GLOBAL        R15, R15, 24   # 0x0bea
        SRD              R3, 3   # 0x0bee
        C_ADD            R15, R3   # 0x0bf0
        C_MOV            R2, R9   # 0x0bf2
        C_MOV            R14, R11   # 0x0bf4
        C_MOV            R9, R1   # 0x0bf6
        C_MOV            R1, R12   # 0x0bf8
        C_LD_GLOBAL      R0, R15   # 0x0bfa
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bfc
        BRA_PRED         0, L0cea   # 0x0c00
        ADDI48           R0, R8, 19188   # 0x0c04
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0c0a
        ADDI48           R3, R2, 27360   # 0x0c0e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0c14
        C_MOV            R3, R9   # 0x0c18
        CALL             R14, 130334   # 0x0c1a
        MOVI             R15, 2   # 0x0c1e
        LD_GLOBAL        R15, R15, 24   # 0x0c22
        SRD              R3, 3   # 0x0c26
        C_ADD            R15, R3   # 0x0c28
        C_MOV            R14, R11   # 0x0c2a
        ST_GLOBAL_IDX    R9, R1, R10, 0, 0   # 0x0c2c
        C_RET            224   # 0x0c30
L0c32:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0c32
        BRA_PRED         0, L0ca0   # 0x0c36
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0c3a
        MOVI             R5, 4094   # 0x0c3e
        SETP_LT_NP       P0, R0, R5, R0   # 0x0c42
        BRA_PRED         0, L0ca0   # 0x0c46
        ADDI48           R5, R2, 27356   # 0x0c4a
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0c50
        SHLI             R6, R6, 16   # 0x0c54
        ADDI48           R8, R2, 27352   # 0x0c58
        LD_GLOBAL_IDX    R9, R1, R8, 0, 0   # 0x0c5e
        SHRI             R10, R9, 16   # 0x0c62
        C_OR             R6, R10   # 0x0c66
        MOVI             R10, 65535   # 0x0c68
        C_AND            R9, R10   # 0x0c6c
        C_ADD            R9, R0   # 0x0c6e
        ADDI48           R11, R2, 27360   # 0x0c70
        LD_GLOBAL_IDX    R11, R1, R11, 0, 0   # 0x0c76
        C_SUB            R11, R0   # 0x0c7a
        ADDI             R11, R11, -2   # 0x0c7c
        SZ_GLOBAL_ST_8   R11, R6, R9, 0, 0   # 0x0c80
        LD_GLOBAL_IDX    R6, R1, R8, 0, 0   # 0x0c84
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0c88
        SHLI             R5, R5, 16   # 0x0c8c
        SHRI             R8, R6, 16   # 0x0c90
        C_OR             R5, R8   # 0x0c94
        C_AND            R6, R10   # 0x0c96
        C_ADD            R0, R6   # 0x0c98
        C_SHRI           R11, 8   # 0x0c9a
        SZ_GLOBAL_ST_8   R11, R5, R0, 0, 1   # 0x0c9c
L0ca0:  ADDI48           R0, R2, 27360   # 0x0ca0
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0ca6
        MOVI             R6, 4095   # 0x0caa
        SETP_LT_NP       P0, R0, R6, R5   # 0x0cae
        BRA_PRED         0, L0d34   # 0x0cb2
        ADDI48           R6, R2, 27356   # 0x0cb6
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cbc
        SHLI             R6, R6, 16   # 0x0cc0
        ADDI48           R8, R2, 27352   # 0x0cc4
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0cca
        SHRI             R9, R8, 16   # 0x0cce
        C_OR             R6, R9   # 0x0cd2
        MOVI             R9, 65535   # 0x0cd4
        C_AND            R8, R9   # 0x0cd8
        C_ADD            R5, R8   # 0x0cda
        MOVI             R8, 13   # 0x0cdc
        SZ_GLOBAL_ST_8   R8, R6, R5, 0, 0   # 0x0ce0
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0ce4
        C_BRA            L0d44   # 0x0ce8
L0cea:  ADDI48           R0, R2, 27360   # 0x0cea
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0cf0
        MOVI             R4, 4095   # 0x0cf4
        SETP_LT_NP       P0, R0, R4, R3   # 0x0cf8
        BRA_PRED         0, L0e16   # 0x0cfc
        ADDI48           R4, R2, 27356   # 0x0d00
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d06
        SHLI             R4, R4, 16   # 0x0d0a
        ADDI48           R5, R2, 27352   # 0x0d0e
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0d14
        SHRI             R8, R5, 16   # 0x0d18
        C_OR             R4, R8   # 0x0d1c
        MOVI             R8, 65535   # 0x0d1e
        C_AND            R5, R8   # 0x0d22
        C_ADD            R3, R5   # 0x0d24
        ADDI             R5, R6, 10   # 0x0d26
        SZ_GLOBAL_ST_8   R5, R4, R3, 0, 0   # 0x0d2a
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d2e
        C_BRA            L0e26   # 0x0d32
L0d34:  ADDI48           R6, R2, 27324   # 0x0d34
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d3a
        C_ADDI           R8, 1   # 0x0d3e
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d40
L0d44:  C_ADDI           R5, 1   # 0x0d44
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0d46
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0d4a
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0d4e
        BRA_PRED         0, L0e2c   # 0x0d52
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0d56
        MOVI             R3, 4094   # 0x0d5a
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d5e
        BRA_PRED         0, L0e2c   # 0x0d62
        ADDI48           R3, R2, 27356   # 0x0d66
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x0d6c
        SHLI             R4, R4, 16   # 0x0d70
        ADDI48           R6, R2, 27352   # 0x0d74
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d7a
        SHRI             R9, R8, 16   # 0x0d7e
        C_OR             R4, R9   # 0x0d82
        MOVI             R9, 65535   # 0x0d84
        C_AND            R8, R9   # 0x0d88
        C_ADD            R8, R0   # 0x0d8a
        C_SUB            R5, R0   # 0x0d8c
        ADDI             R5, R5, -2   # 0x0d8e
        SZ_GLOBAL_ST_8   R5, R4, R8, 0, 0   # 0x0d92
        LD_GLOBAL_IDX    R4, R1, R6, 0, 0   # 0x0d96
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0d9a
        SHLI             R3, R3, 16   # 0x0d9e
        SHRI             R6, R4, 16   # 0x0da2
        C_OR             R3, R6   # 0x0da6
        C_AND            R4, R9   # 0x0da8
        C_ADD            R0, R4   # 0x0daa
        C_SHRI           R5, 8   # 0x0dac
        SZ_GLOBAL_ST_8   R5, R3, R0, 0, 1   # 0x0dae
        C_BRA            L0e2c   # 0x0db2
L0db4:  ADDI48           R0, R2, 27360   # 0x0db4
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dba
        MOVI             R4, 4095   # 0x0dbe
        SETP_LT_NP       P0, R0, R4, R3   # 0x0dc2
        BRA_PRED         0, L0e90   # 0x0dc6
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0dca
        MOVI             R4, 15   # 0x0dce
        MOVI             R5, 16   # 0x0dd2
        MOV_P            R5, 0, R4, R0, R0   # 0x0dd6
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0dda
        MOVI             R4, 14   # 0x0dde
        MOV_P            R5, 0, R4, R0, R0   # 0x0de2
        ADDI48           R4, R2, 27356   # 0x0de6
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0dec
        SHLI             R4, R4, 16   # 0x0df0
        ADDI48           R2, R2, 27352   # 0x0df4
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0dfa
        SHRI             R6, R2, 16   # 0x0dfe
        C_OR             R4, R6   # 0x0e02
        MOVI             R6, 65535   # 0x0e04
        C_AND            R2, R6   # 0x0e08
        C_ADD            R2, R3   # 0x0e0a
        SZ_GLOBAL_ST_8   R5, R4, R2, 0, 0   # 0x0e0c
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e10
        C_BRA            L0ea0   # 0x0e14
L0e16:  ADDI48           R4, R2, 27324   # 0x0e16
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e1c
        C_ADDI           R5, 1   # 0x0e20
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e22
L0e26:  C_ADDI           R3, 1   # 0x0e26
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e28
L0e2c:  MOVI             R0, 12   # 0x0e2c
        MADLO            R0, R7, R0, R2   # 0x0e30
        ADDI48           R0, R0, 19192   # 0x0e34
        MOVI             R2, 0   # 0x0e3a
        C_BRA            L0ea4   # 0x0e3e
L0e40:  C_MOV            R10, R14   # 0x0e40
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e42
        MOVI             R9, 0   # 0x0e46
        ADDI_P           R9, 0, R9, 1   # 0x0e4a
        C_BRA            L0e54   # 0x0e4e
L0e50:  C_MOV            R10, R14   # 0x0e50
        C_NOT            R9, R3   # 0x0e52
L0e54:  MOVI             R3, 12   # 0x0e54
        MADLO            R11, R0, R3, R2   # 0x0e58
        ADDI48           R0, R11, 19200   # 0x0e5c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e62
        ADDI48           R3, R2, 27360   # 0x0e66
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e6c
        C_MOV            R3, R9   # 0x0e70
        CALL             R14, 130034   # 0x0e72
        MOVI             R15, 2   # 0x0e76
        LD_GLOBAL        R15, R15, 24   # 0x0e7a
        SRD              R3, 3   # 0x0e7e
        C_ADD            R15, R3   # 0x0e80
        ADDI48           R0, R11, 19208   # 0x0e82
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0e88
        C_MOV            R14, R10   # 0x0e8c
        C_RET            224   # 0x0e8e
L0e90:  ADDI48           R2, R2, 27324   # 0x0e90
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e96
        C_ADDI           R4, 1   # 0x0e9a
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0e9c
L0ea0:  ADDI             R2, R3, 1   # 0x0ea0
L0ea4:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0ea4
L0ea8:  C_RET            224   # 0x0ea8
        ST_LOCAL         R14, 84   # 0x0eaa
        C_MOV            R10, R2   # 0x0eae
        C_MOV            R9, R1   # 0x0eb0
        ADDI48           R6, R10, 20352   # 0x0eb2
        MOVI             R0, 0   # 0x0eb8
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0ebc
        ADDI48           R0, R10, 17664   # 0x0ec0
        MOVI             R1, 1   # 0x0ec6
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0eca
        ADDI48           R0, R10, 17648   # 0x0ece
        ST_LOCAL         R0, 64   # 0x0ed4
        ADDI48           R11, R10, 27328   # 0x0ed8
        PMOV_IMM         P0, 0   # 0x0ede
        ST_PRED_LOCAL    1, 56   # 0x0ee4
        PMOV_IMM         P0, 4294967295   # 0x0ee8
        ST_PRED_LOCAL    1, 60   # 0x0eee
        MOVI             R15, 1   # 0x0ef2
        ST_LOCAL         R9, 36   # 0x0ef6
        ST_LOCAL         R10, 40   # 0x0efa
        ST_LOCAL         R11, 48   # 0x0efe
        ST_LOCAL         R6, 52   # 0x0f02
L0f06:  MOVI             R0, 96   # 0x0f06
        SETP_LT_NP       P0, R0, R0, R15   # 0x0f0a
        MOVI             R0, 96   # 0x0f0e
        MOV_P            R0, 0, R15, R0, R0   # 0x0f12
        ST_LOCAL         R0, 44   # 0x0f16
        C_BRA            L0f5a   # 0x0f1a
L0f1c:  MOVI             R1, 5   # 0x0f1c
L0f20:  SHLI             R0, R15, 4   # 0x0f20
        C_ADD            R0, R10   # 0x0f24
        ADDI48           R0, R0, 17664   # 0x0f26
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0f2c
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x0f30
        ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f34
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0f38
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x0f3c
        C_MOV            R1, R9   # 0x0f40
        C_MOV            R2, R10   # 0x0f42
        CALL             R14, 129333   # 0x0f44
        LD_LOCAL         R15, 32   # 0x0f48
        LD_LOCAL         R11, 48   # 0x0f4c
        LD_LOCAL         R10, 40   # 0x0f50
        LD_LOCAL         R9, 36   # 0x0f54
        C_ADDI           R15, 1   # 0x0f58
L0f5a:  LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f5a
        MOVI             R1, 16   # 0x0f5e
        SETP_LT_NP       P0, R0, R1, R0   # 0x0f62
        ADDI48           R14, R10, 27336   # 0x0f66
        ADDI48           R6, R10, 27340   # 0x0f6c
        ADDI48           R7, R10, 27332   # 0x0f72
        ST_LOCAL         R15, 32   # 0x0f78
        BRA_PRED         4, L0f98   # 0x0f7c
        ADDI             R1, R0, -17   # 0x0f80
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0f84
        BRA_PRED         0, L0fa4   # 0x0f88
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0f8c
        BRA_PRED         4, L0fa4   # 0x0f90
        BRA              L1b42   # 0x0f94
L0f98:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0f98
        LD_LOCAL         R5, 52   # 0x0f9c
        BRA_PRED         4, L0fd6   # 0x0fa0
L0fa4:  LD_LOCAL         R1, 44   # 0x0fa4
        SETP_EQ_NP       P0, R0, R1, R15   # 0x0fa8
        BRA_PRED         0, L1b42   # 0x0fac
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0fb0
        BRA_PRED         0, L0f1c   # 0x0fb4
        MOVI             R1, 4   # 0x0fb8
        SETP_EQ_NPI      P0, R0, R0, 34   # 0x0fbc
        BRA_PRED         0, L0f20   # 0x0fc0
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0fc4
        MOVI             R1, 2   # 0x0fc8
        MOVI             R0, 6   # 0x0fcc
        MOV_P            R1, 0, R0, R0, R0   # 0x0fd0
        C_BRA            L0f20   # 0x0fd4
L0fd6:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0fd6
        ADDI48           R1, R10, 27360   # 0x0fda
        ST_LOCAL         R1, 88   # 0x0fe0
        ADDI48           R8, R10, 27356   # 0x0fe4
        ADDI48           R12, R10, 27352   # 0x0fea
        ST_LOCAL         R14, 72   # 0x0ff0
        ST_LOCAL         R8, 96   # 0x0ff4
        ST_LOCAL         R12, 92   # 0x0ff8
        BRA_PRED         0, L103c   # 0x0ffc
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1000
        BRA_PRED         4, L1b42   # 0x1004
        LD_GLOBAL_IDX    R1, R9, R7, 0, 0   # 0x1008
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x100c
        SETP_NE_NPI      P0, R0, R2, 10   # 0x1010
        BRA_PRED         0, L105e   # 0x1014
        MOVI             R0, 24   # 0x1018
        MADLO            R0, R1, R0, R10   # 0x101c
        LD_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x1020
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x1024
        BRA_PRED         0, L1194   # 0x1028
        SETP_NE_NPI      P0, R0, R2, 3   # 0x102c
        BRA_PRED         0, L11f2   # 0x1030
        LD_GLOBAL_IDX    R0, R9, R0, 0, 16   # 0x1034
        BRA              L1208   # 0x1038
L103c:  LD_GLOBAL_IDX    R3, R9, R7, 0, 0   # 0x103c
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1040
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1044
        BRA_PRED         0, L1084   # 0x1048
        C_MOV            R13, R7   # 0x104c
        C_MOV            R12, R6   # 0x104e
        ADDI48           R0, R10, 27324   # 0x1050
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1056
        C_ADDI           R1, 1   # 0x105a
        C_BRA            L10be   # 0x105c
L105e:  LD_LOCAL         R0, 88   # 0x105e
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1062
        LD_GLOBAL_IDX    R3, R9, R5, 0, 0   # 0x1066
        SETP_LT_NPI      P0, R0, R3, 96   # 0x106a
        BRA_PRED         0, L1102   # 0x106e
        ADDI48           R3, R10, 27324   # 0x1072
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1078
        C_ADDI           R4, 1   # 0x107c
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x107e
        C_BRA            L1134   # 0x1082
L1084:  C_MOV            R13, R7   # 0x1084
        C_MOV            R12, R6   # 0x1086
        ADDI             R1, R0, 1   # 0x1088
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x108c
        MOVI             R1, 12   # 0x1090
        MADLO            R0, R0, R1, R10   # 0x1094
        LD_LOCAL         R1, 88   # 0x1098
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x109c
        ADDI48           R2, R0, 19208   # 0x10a0
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x10a6
        ADDI48           R2, R0, 19204   # 0x10aa
        MOVI             R4, 1   # 0x10b0
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x10b4
        ADDI48           R0, R0, 19200   # 0x10b8
L10be:  ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x10be
        C_MOV            R1, R9   # 0x10c2
        C_MOV            R2, R10   # 0x10c4
        CALL             R14, 129736   # 0x10c6
        LD_LOCAL         R0, 72   # 0x10ca
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x10ce
        C_MOV            R6, R12   # 0x10d2
        C_MOV            R7, R13   # 0x10d4
L10d6:  ST_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x10d6
        ST_LOCAL         R6, 76   # 0x10da
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x10de
        ST_LOCAL         R7, 80   # 0x10e2
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x10e6
        C_MOV            R1, R9   # 0x10ea
        C_MOV            R2, R10   # 0x10ec
        CALL             R14, 129120   # 0x10ee
        LD_LOCAL         R10, 40   # 0x10f2
        LD_LOCAL         R9, 36   # 0x10f6
        LD_LOCAL         R15, 32   # 0x10fa
        BRA              L1356   # 0x10fe
L1102:  ADDI             R4, R3, 1   # 0x1102
        ST_GLOBAL_IDX    R4, R9, R5, 0, 0   # 0x1106
        MOVI             R4, 12   # 0x110a
        MADLO            R3, R3, R4, R10   # 0x110e
        ADDI48           R4, R3, 19208   # 0x1112
        MOVI             R5, 0   # 0x1118
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x111c
        ADDI48           R4, R3, 19204   # 0x1120
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x1126
        ADDI48           R3, R3, 19200   # 0x112a
        ST_GLOBAL_IDX    R0, R9, R3, 0, 0   # 0x1130
L1134:  MOVI             R3, 24   # 0x1134
        MADLO            R1, R1, R3, R10   # 0x1138
        LD_GLOBAL_IDX    R3, R9, R1, 0, 12   # 0x113c
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1140
        BRA_PRED         0, L1182   # 0x1144
        MOVI             R2, 4095   # 0x1148
        SETP_LT_NP       P0, R0, R2, R0   # 0x114c
        BRA_PRED         0, L1ad2   # 0x1150
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1154
        SHLI             R2, R2, 16   # 0x1158
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x115c
        SHRI             R4, R3, 16   # 0x1160
        C_OR             R2, R4   # 0x1164
        MOVI             R4, 65535   # 0x1166
        C_AND            R3, R4   # 0x116a
        C_ADD            R0, R3   # 0x116c
        MOVI             R3, 3   # 0x116e
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 0   # 0x1172
        LD_LOCAL         R5, 88   # 0x1176
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x117a
        BRA              L1ae6   # 0x117e
L1182:  ADDI48           R0, R10, 27324   # 0x1182
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1188
        C_ADDI           R1, 1   # 0x118c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x118e
        C_BRA            L10d6   # 0x1192
L1194:  ADDI48           R2, R10, 27280   # 0x1194
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x119a
        MOVI             R3, 63   # 0x119e
        SETP_LT_NP       P0, R0, R3, R4   # 0x11a2
        BRA_PRED         0, L11f2   # 0x11a6
        ADDI             R3, R4, 1   # 0x11aa
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x11ae
        MOVI             R2, 3   # 0x11b2
        ST_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x11b6
        ST_GLOBAL_IDX    R4, R9, R0, 0, 16   # 0x11ba
        ST_LOCAL         R4, 44   # 0x11be
        SHLI             R0, R4, 2   # 0x11c2
        C_ADD            R0, R10   # 0x11c6
        ADDI48           R2, R0, 20356   # 0x11c8
        ST_GLOBAL_IDX    R1, R9, R2, 0, 0   # 0x11ce
        ADDI48           R1, R0, 20612   # 0x11d2
        MOVI48           R2, 4294967295   # 0x11d8
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x11de
        ADDI48           R0, R0, 20868   # 0x11e2
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x11e8
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x11ec
        C_BRA            L1210   # 0x11f0
L11f2:  ADDI48           R0, R10, 27324   # 0x11f2
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11f8
        C_ADDI           R1, 1   # 0x11fc
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11fe
        MOVI48           R0, 4294967295   # 0x1202
L1208:  ST_LOCAL         R0, 44   # 0x1208
        MOVI             R0, 10   # 0x120c
L1210:  ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x1210
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1214
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1218
        C_MOV            R1, R9   # 0x121c
        C_MOV            R2, R10   # 0x121e
        ST_LOCAL         R6, 76   # 0x1220
        ST_LOCAL         R7, 80   # 0x1224
        CALL             R14, 128963   # 0x1228
        LD_LOCAL         R0, 72   # 0x122c
        LD_LOCAL         R1, 36   # 0x1230
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1234
        LD_LOCAL         R2, 48   # 0x1238
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x123c
        LD_LOCAL         R0, 76   # 0x1240
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1244
        LD_LOCAL         R2, 80   # 0x1248
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x124c
        LD_LOCAL         R2, 40   # 0x1250
        CALL             R14, 128941   # 0x1254
        LD_LOCAL         R15, 32   # 0x1258
        SETP_LT_NPI      P0, R0, R15, 96   # 0x125c
        BRA_PRED         0, L1292   # 0x1260
        LD_LOCAL         R10, 40   # 0x1264
        ADDI48           R0, R10, 27324   # 0x1268
        LD_LOCAL         R9, 36   # 0x126e
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1272
        C_ADDI           R1, 1   # 0x1276
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1278
        MOVI             R0, 1   # 0x127c
        LD_LOCAL         R6, 52   # 0x1280
        LD_LOCAL         R11, 48   # 0x1284
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1288
        BRA_PRED         4, L12f4   # 0x128c
        C_BRA            L1356   # 0x1290
L1292:  SHLI             R0, R15, 4   # 0x1292
        LD_LOCAL         R10, 40   # 0x1296
        C_ADD            R0, R10   # 0x129a
        ADDI48           R1, R0, 17672   # 0x129c
        LD_LOCAL         R2, 44   # 0x12a2
        LD_LOCAL         R9, 36   # 0x12a6
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x12aa
        ADDI48           R1, R0, 17664   # 0x12ae
        MOVI             R2, 3   # 0x12b4
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x12b8
        ADDI48           R0, R0, 17676   # 0x12bc
        LD_LOCAL         R11, 48   # 0x12c2
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x12c6
        SETP_EQ_NPI      P0, R0, R1, 11   # 0x12ca
        MOVI             R1, 0   # 0x12ce
        ADDI_P           R1, 0, R1, -1   # 0x12d2
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x12d6
        MOVI             R0, 3   # 0x12da
        MOVI             R1, 0   # 0x12de
        MOV_P            R0, 0, R1, R0, R0   # 0x12e2
        C_ADDI           R15, 1   # 0x12e6
        LD_LOCAL         R6, 52   # 0x12e8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x12ec
        BRA_PRED         0, L1356   # 0x12f0
L12f4:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x12f4
        BRA_PRED         0, L0f06   # 0x12f8
        BRA              L1b52   # 0x12fc
L1300:  ADDI48           R0, R10, 27324   # 0x1300
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1306
        C_ADDI           R1, 1   # 0x130a
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x130c
L1310:  ADDI             R0, R2, 1   # 0x1310
        ST_GLOBAL_IDX    R0, R9, R15, 0, 0   # 0x1314
L1318:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1318
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x131c
        LD_LOCAL         R0, 76   # 0x1320
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1324
        LD_LOCAL         R1, 80   # 0x1328
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x132c
        C_MOV            R1, R9   # 0x1330
        C_MOV            R2, R10   # 0x1332
        CALL             R14, 128829   # 0x1334
        LD_LOCAL         R10, 40   # 0x1338
        LD_LOCAL         R9, 36   # 0x133c
        MOVI             R0, 6   # 0x1340
        LD_LOCAL         R15, 32   # 0x1344
        C_ADDI           R15, 1   # 0x1348
L134a:  LD_LOCAL         R6, 52   # 0x134a
L134e:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x134e
        BRA_PRED         4, L1ac4   # 0x1352
L1356:  SHLI             R0, R15, 4   # 0x1356
        ADD              R1, R10, R0, R0   # 0x135a
        ADDI48           R1, R1, 17648   # 0x135e
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1364
        ADDI             R1, R1, -4   # 0x1368
        MOVI             R2, 2   # 0x136c
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1370
        BRA_PRED         0, L13c0   # 0x1374
        LD_LOCAL         R1, 64   # 0x1378
        ADD              R13, R1, R0, R0   # 0x137c
L1380:  ST_LOCAL         R15, 32   # 0x1380
        C_MOV            R1, R9   # 0x1384
        C_MOV            R2, R10   # 0x1386
        C_MOV            R3, R9   # 0x1388
        C_MOV            R4, R13   # 0x138a
        CALL             R14, 129947   # 0x138c
        LD_LOCAL         R15, 32   # 0x1390
        LD_LOCAL         R10, 40   # 0x1394
        LD_LOCAL         R9, 36   # 0x1398
        ADDI             R15, R15, -1   # 0x139c
        SHLI             R0, R15, 4   # 0x13a0
        C_ADD            R0, R10   # 0x13a4
        ADDI48           R0, R0, 17648   # 0x13a6
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x13ac
        ADDI             R13, R13, -16   # 0x13b0
        ADDI             R0, R0, -4   # 0x13b4
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x13b8
        BRA_PRED         0, L1380   # 0x13bc
L13c0:  LD_LOCAL         R0, 48   # 0x13c0
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x13c4
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x13c8
        BRA_PRED         0, L13de   # 0x13cc
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x13d0
        BRA_PRED         4, L13e4   # 0x13d4
        MOVI             R5, 2   # 0x13d8
        C_BRA            L143e   # 0x13dc
L13de:  MOVI             R5, 1   # 0x13de
        C_BRA            L143e   # 0x13e2
L13e4:  ADDI             R0, R2, -22   # 0x13e4
        MOVI             R1, 15   # 0x13e8
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x13ec
        MOVI             R5, 0   # 0x13f0
        BRA_PRED         0, L143e   # 0x13f4
        MOVI             R0, 24   # 0x13f8
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x13fc
        BRA_PRED         0, L140a   # 0x1400
        ADDI             R5, R2, -19   # 0x1404
        C_BRA            L143e   # 0x1408
L140a:  MOVI             R5, 6   # 0x140a
        SETP_LT_U_NPI    P0, R0, R2, 27   # 0x140e
        BRA_PRED         0, L143e   # 0x1412
        SETP_LT_U_NPI    P0, R0, R2, 35   # 0x1416
        MOVI             R5, 10   # 0x141a
        MOVI             R0, 9   # 0x141e
        MOV_P            R5, 0, R0, R0, R0   # 0x1422
        SETP_LT_U_NPI    P0, R0, R2, 33   # 0x1426
        MOVI             R0, 8   # 0x142a
        MOV_P            R5, 0, R0, R0, R0   # 0x142e
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x1432
        MOVI             R0, 7   # 0x1436
        MOV_P            R5, 0, R0, R0, R0   # 0x143a
L143e:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x143e
        BRA_PRED         0, L1534   # 0x1442
        ST_LOCAL         R2, 68   # 0x1446
        SHLI             R0, R15, 4   # 0x144a
        LD_LOCAL         R1, 64   # 0x144e
        ADD              R13, R1, R0, R0   # 0x1452
        ST_LOCAL         R5, 44   # 0x1456
L145a:  SHLI             R0, R15, 4   # 0x145a
        ADD              R1, R10, R0, R0   # 0x145e
        ADDI48           R0, R1, 17648   # 0x1462
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1468
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x146c
        BRA_PRED         0, L1482   # 0x1470
        SETP_EQ_NPI      P0, R0, R0, 21   # 0x1474
        BRA_PRED         4, L1488   # 0x1478
        MOVI             R2, 2   # 0x147c
        C_BRA            L14e2   # 0x1480
L1482:  MOVI             R2, 1   # 0x1482
        C_BRA            L14e2   # 0x1486
L1488:  ADDI             R2, R0, -22   # 0x1488
        MOVI             R3, 15   # 0x148c
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x1490
        MOVI             R2, 0   # 0x1494
        BRA_PRED         0, L14e2   # 0x1498
        MOVI             R2, 24   # 0x149c
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x14a0
        BRA_PRED         0, L14ae   # 0x14a4
        ADDI             R2, R0, -19   # 0x14a8
        C_BRA            L14e2   # 0x14ac
L14ae:  MOVI             R2, 6   # 0x14ae
        SETP_LT_U_NPI    P0, R0, R0, 27   # 0x14b2
        BRA_PRED         0, L14e2   # 0x14b6
        SETP_LT_U_NPI    P0, R0, R0, 35   # 0x14ba
        MOVI             R2, 10   # 0x14be
        MOVI             R3, 9   # 0x14c2
        MOV_P            R2, 0, R3, R0, R0   # 0x14c6
        SETP_LT_U_NPI    P0, R0, R0, 33   # 0x14ca
        MOVI             R3, 8   # 0x14ce
        MOV_P            R2, 0, R3, R0, R0   # 0x14d2
        SETP_LT_U_NPI    P0, R0, R0, 31   # 0x14d6
        MOVI             R0, 7   # 0x14da
        MOV_P            R2, 0, R0, R0, R0   # 0x14de
L14e2:  SETP_LT_U_NP     P0, R0, R2, R5   # 0x14e2
        ST_LOCAL         R15, 32   # 0x14e6
        BRA_PRED         0, L1514   # 0x14ea
        C_MOV            R1, R9   # 0x14ee
        C_MOV            R2, R10   # 0x14f0
        C_MOV            R3, R9   # 0x14f2
        C_MOV            R4, R13   # 0x14f4
        CALL             R14, 129766   # 0x14f6
        LD_LOCAL         R5, 44   # 0x14fa
        LD_LOCAL         R15, 32   # 0x14fe
        LD_LOCAL         R10, 40   # 0x1502
        LD_LOCAL         R9, 36   # 0x1506
        ADDI             R13, R13, -16   # 0x150a
        ADDI             R15, R15, -1   # 0x150e
        C_BRA            L145a   # 0x1512
L1514:  SETP_LT_NPI      P0, R0, R15, 96   # 0x1514
        BRA_PRED         0, L15c8   # 0x1518
        ADDI48           R0, R10, 27324   # 0x151c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1522
        C_ADDI           R1, 1   # 0x1526
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1528
        MOVI             R0, 1   # 0x152c
        BRA              L134a   # 0x1530
L1534:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x1534
        BRA_PRED         0, L1544   # 0x1538
        SETP_NE_NPI      P0, R0, R2, 11   # 0x153c
        BRA_PRED         0, L1980   # 0x1540
L1544:  ST_LOCAL         R2, 68   # 0x1544
        SHLI             R0, R15, 4   # 0x1548
        LD_LOCAL         R1, 64   # 0x154c
        ADD              R13, R1, R0, R0   # 0x1550
L1554:  SHLI             R0, R15, 4   # 0x1554
        ADD              R1, R10, R0, R0   # 0x1558
        ADDI48           R0, R1, 17648   # 0x155c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1562
        MOVI             R2, 1   # 0x1566
        ANDI             R3, R0, -2   # 0x156a
        SETP_EQ_NPI      P0, R0, R3, 20   # 0x156e
        BRA_PRED         0, L159a   # 0x1572
        ADDI             R2, R0, -22   # 0x1576
        MOVI             R3, 15   # 0x157a
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x157e
        MOVI             R2, 0   # 0x1582
        BRA_PRED         0, L159a   # 0x1586
        ADDI             R3, R0, -19   # 0x158a
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x158e
        MOVI             R2, 1   # 0x1592
        MOV_P            R2, 0, R3, R0, R0   # 0x1596
L159a:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x159a
        ST_LOCAL         R15, 32   # 0x159e
        BRA_PRED         0, L1648   # 0x15a2
        C_MOV            R1, R9   # 0x15a6
        C_MOV            R2, R10   # 0x15a8
        C_MOV            R3, R9   # 0x15aa
        C_MOV            R4, R13   # 0x15ac
        CALL             R14, 129674   # 0x15ae
        LD_LOCAL         R15, 32   # 0x15b2
        LD_LOCAL         R10, 40   # 0x15b6
        LD_LOCAL         R9, 36   # 0x15ba
        ADDI             R13, R13, -16   # 0x15be
        ADDI             R15, R15, -1   # 0x15c2
        C_BRA            L1554   # 0x15c6
L15c8:  ADDI48           R0, R1, 17668   # 0x15c8
        MOVI             R2, 0   # 0x15ce
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x15d2
        ADDI48           R1, R1, 17664   # 0x15d6
        LD_LOCAL         R2, 68   # 0x15dc
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x15e0
        ANDI             R1, R2, -2   # 0x15e4
        SETP_NE_NPI      P0, R0, R1, 20   # 0x15e8
        LD_LOCAL         R7, 48   # 0x15ec
        LD_LOCAL         R14, 72   # 0x15f0
        BRA_PRED         0, L1318   # 0x15f4
        LD_LOCAL         R15, 88   # 0x15f8
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x15fc
        MOVI             R1, 4095   # 0x1600
        SETP_LT_NP       P0, R0, R1, R3   # 0x1604
        LD_LOCAL         R8, 96   # 0x1608
        LD_LOCAL         R11, 92   # 0x160c
        BRA_PRED         0, L16d4   # 0x1610
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x1614
        MOVI             R1, 9   # 0x1618
        MOVI             R2, 8   # 0x161c
        MOV_P            R1, 0, R2, R0, R0   # 0x1620
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1624
        SHLI             R2, R2, 16   # 0x1628
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x162c
        SHRI             R5, R4, 16   # 0x1630
        C_OR             R2, R5   # 0x1634
        MOVI             R5, 65535   # 0x1636
        C_AND            R4, R5   # 0x163a
        C_ADD            R3, R4   # 0x163c
        SZ_GLOBAL_ST_8   R1, R2, R3, 0, 0   # 0x163e
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1642
        C_BRA            L16e4   # 0x1646
L1648:  LD_LOCAL         R2, 68   # 0x1648
        SETP_NE_NPI      P0, R0, R2, 11   # 0x164c
        BRA_PRED         0, L16a8   # 0x1650
        SETP_NE_NPI      P0, R0, R0, 2   # 0x1654
        BRA_PRED         0, L16a8   # 0x1658
        LD_LOCAL         R0, 72   # 0x165c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1660
        LD_LOCAL         R1, 48   # 0x1664
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1668
        LD_LOCAL         R0, 76   # 0x166c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1670
        LD_LOCAL         R1, 80   # 0x1674
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1678
        C_MOV            R1, R9   # 0x167c
        C_MOV            R2, R10   # 0x167e
        CALL             R14, 128407   # 0x1680
        LD_LOCAL         R15, 32   # 0x1684
        LD_LOCAL         R10, 40   # 0x1688
        LD_LOCAL         R9, 36   # 0x168c
        MOVI             R0, 7   # 0x1690
L1694:  ADDI             R15, R15, -1   # 0x1694
L1698:  LD_PRED_LOCAL    1, 56   # 0x1698
        LD_LOCAL         R6, 52   # 0x169c
        BRA_PRED         4, L134e   # 0x16a0
        BRA              L1980   # 0x16a4
L16a8:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x16a8
        LD_LOCAL         R7, 48   # 0x16ac
        LD_LOCAL         R14, 72   # 0x16b0
        BRA_PRED         0, L17c2   # 0x16b4
        SETP_NE_NPI      P0, R0, R0, 1   # 0x16b8
        LD_LOCAL         R6, 52   # 0x16bc
        BRA_PRED         0, L1964   # 0x16c0
        MOVI             R0, 0   # 0x16c4
        LD_PRED_LOCAL    1, 60   # 0x16c8
        BRA_PRED         4, L134e   # 0x16cc
        BRA              L1980   # 0x16d0
L16d4:  ADDI48           R1, R10, 27324   # 0x16d4
        LD_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16da
        C_ADDI           R2, 1   # 0x16de
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16e0
L16e4:  ADDI             R1, R3, 1   # 0x16e4
        ST_GLOBAL_IDX    R1, R9, R15, 0, 0   # 0x16e8
        MOVI48           R2, 4294967293   # 0x16ec
        C_SUB            R2, R3   # 0x16f2
        MOVI             R4, 4094   # 0x16f4
        SETP_LT_NP       P0, R0, R4, R3   # 0x16f8
        BRA_PRED         0, L1724   # 0x16fc
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x1700
        SHLI             R3, R3, 16   # 0x1704
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1708
        SHRI             R5, R4, 16   # 0x170c
        C_OR             R3, R5   # 0x1710
        MOVI             R5, 65535   # 0x1712
        C_AND            R4, R5   # 0x1716
        C_ADD            R4, R1   # 0x1718
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x171a
        LD_GLOBAL_IDX    R4, R9, R15, 0, 0   # 0x171e
        C_BRA            L1736   # 0x1722
L1724:  ADDI48           R3, R10, 27324   # 0x1724
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x172a
        C_ADDI           R4, 1   # 0x172e
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1730
        C_MOV            R4, R1   # 0x1734
L1736:  ADDI             R3, R4, 1   # 0x1736
        ST_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x173a
        MOVI             R5, 4094   # 0x173e
        SETP_LT_NP       P0, R0, R5, R4   # 0x1742
        BRA_PRED         0, L1770   # 0x1746
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x174a
        SHLI             R4, R4, 16   # 0x174e
        LD_GLOBAL_IDX    R5, R9, R11, 0, 0   # 0x1752
        SHRI             R6, R5, 16   # 0x1756
        C_OR             R4, R6   # 0x175a
        MOVI             R6, 65535   # 0x175c
        C_AND            R5, R6   # 0x1760
        C_ADD            R3, R5   # 0x1762
        C_SHRI           R2, 8   # 0x1764
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x1766
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x176a
        C_BRA            L1780   # 0x176e
L1770:  ADDI48           R2, R10, 27324   # 0x1770
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x1776
        C_ADDI           R4, 1   # 0x177a
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x177c
L1780:  ADDI             R2, R3, 1   # 0x1780
        ST_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x1784
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1788
        MOVI             R0, 4094   # 0x178c
        SETP_LT_NP       P0, R0, R0, R3   # 0x1790
        BRA_PRED         0, L1300   # 0x1794
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x1798
        SHLI             R0, R0, 16   # 0x179c
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x17a0
        SHRI             R3, R1, 16   # 0x17a4
        C_OR             R0, R3   # 0x17a8
        MOVI             R3, 65535   # 0x17aa
        C_AND            R1, R3   # 0x17ae
        C_ADD            R1, R2   # 0x17b0
        MOVI             R2, 5   # 0x17b2
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x17b6
        LD_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17ba
        BRA              L1310   # 0x17be
L17c2:  ADDI48           R0, R1, 17660   # 0x17c2
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x17c8
        C_ADDI           R2, 1   # 0x17cc
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x17ce
        LD_LOCAL         R3, 68   # 0x17d2
        SETP_NE_NPI      P0, R0, R3, 14   # 0x17d6
        BRA_PRED         0, L1812   # 0x17da
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x17de
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x17e2
        LD_LOCAL         R0, 76   # 0x17e6
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x17ea
        LD_LOCAL         R1, 80   # 0x17ee
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x17f2
        C_MOV            R1, R9   # 0x17f6
        C_MOV            R2, R10   # 0x17f8
        CALL             R14, 128218   # 0x17fa
        LD_LOCAL         R15, 32   # 0x17fe
        LD_LOCAL         R10, 40   # 0x1802
        LD_LOCAL         R9, 36   # 0x1806
        MOVI             R0, 6   # 0x180a
        BRA              L1698   # 0x180e
L1812:  ADDI48           R1, R1, 17656   # 0x1812
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1818
        SETP_LT_NPI      P0, R0, R3, 0   # 0x181c
        LD_LOCAL         R6, 52   # 0x1820
        LD_LOCAL         R11, 92   # 0x1824
        BRA_PRED         0, L1958   # 0x1828
        LD_LOCAL         R8, 88   # 0x182c
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1830
        MOVI             R3, 4095   # 0x1834
        SETP_LT_NP       P0, R0, R3, R2   # 0x1838
        BRA_PRED         0, L186c   # 0x183c
        LD_LOCAL         R3, 96   # 0x1840
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1844
        SHLI             R3, R3, 16   # 0x1848
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x184c
        SHRI             R5, R4, 16   # 0x1850
        C_OR             R3, R5   # 0x1854
        MOVI             R5, 65535   # 0x1856
        C_AND            R4, R5   # 0x185a
        C_ADD            R2, R4   # 0x185c
        MOVI             R4, 10   # 0x185e
        SZ_GLOBAL_ST_8   R4, R3, R2, 0, 0   # 0x1862
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1866
        C_BRA            L187c   # 0x186a
L186c:  ADDI48           R3, R10, 27324   # 0x186c
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1872
        C_ADDI           R4, 1   # 0x1876
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1878
L187c:  C_ADDI           R2, 1   # 0x187c
        ST_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x187e
        ADDI48           R4, R10, 23172   # 0x1882
        LD_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x1888
        MOVI             R5, 511   # 0x188c
        SETP_LT_NP       P0, R0, R5, R3   # 0x1890
        BRA_PRED         0, L18b2   # 0x1894
        ADDI             R5, R3, 1   # 0x1898
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x189c
        C_SHLI           R3, 2   # 0x18a0
        C_ADD            R3, R10   # 0x18a2
        ADDI48           R3, R3, 21124   # 0x18a4
        ST_GLOBAL_IDX    R2, R9, R3, 0, 0   # 0x18aa
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18ae
L18b2:  LD_LOCAL         R8, 96   # 0x18b2
        MOVI             R3, 4095   # 0x18b6
        SETP_LT_NP       P0, R0, R3, R2   # 0x18ba
        BRA_PRED         0, L18ee   # 0x18be
        LD_GLOBAL_IDX    R3, R9, R11, 0, 0   # 0x18c2
        MOVI             R4, 65535   # 0x18c6
        C_AND            R4, R3   # 0x18ca
        SHRI             R3, R3, 16   # 0x18cc
        LD_GLOBAL_IDX    R5, R9, R8, 0, 0   # 0x18d0
        SHLI             R5, R5, 16   # 0x18d4
        C_OR             R3, R5   # 0x18d8
        C_ADD            R2, R4   # 0x18da
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x18dc
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x18e0
        LD_LOCAL         R5, 88   # 0x18e4
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x18e8
        C_BRA            L1902   # 0x18ec
L18ee:  ADDI48           R1, R10, 27324   # 0x18ee
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x18f4
        C_ADDI           R3, 1   # 0x18f8
        ST_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x18fa
        LD_LOCAL         R5, 88   # 0x18fe
L1902:  ADDI             R1, R2, 1   # 0x1902
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1906
        MOVI             R3, 4094   # 0x190a
        SETP_LT_NP       P0, R0, R3, R2   # 0x190e
        BRA_PRED         0, L193e   # 0x1912
        LD_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1916
        MOVI             R3, 65535   # 0x191a
        C_AND            R3, R2   # 0x191e
        SHRI             R2, R2, 16   # 0x1920
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x1924
        SHLI             R4, R4, 16   # 0x1928
        C_OR             R2, R4   # 0x192c
        C_ADD            R1, R3   # 0x192e
        LD_GLOBAL_IDX    R3, R9, R0, 0, 0   # 0x1930
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x1934
        LD_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1938
        C_BRA            L194e   # 0x193c
L193e:  ADDI48           R2, R10, 27324   # 0x193e
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1944
        C_ADDI           R3, 1   # 0x1948
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x194a
L194e:  C_ADDI           R1, 1   # 0x194e
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1950
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1954
L1958:  LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1958
        SETP_LE_NP       P0, R0, R2, R0   # 0x195c
        BRA_PRED         0, L1a3e   # 0x1960
L1964:  ADDI48           R0, R10, 27324   # 0x1964
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x196a
        C_ADDI           R1, 1   # 0x196e
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1970
        MOVI             R0, 1   # 0x1974
        LD_PRED_LOCAL    1, 56   # 0x1978
        BRA_PRED         4, L134e   # 0x197c
L1980:  SHLI             R0, R15, 4   # 0x1980
        LD_LOCAL         R1, 64   # 0x1984
        ADD              R13, R1, R0, R0   # 0x1988
        ADDI             R3, R15, -1   # 0x198c
L1990:  SHLI             R0, R3, 4   # 0x1990
        C_ADD            R0, R10   # 0x1994
        ADDI48           R0, R0, 17664   # 0x1996
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x199c
        MOVI             R1, 1   # 0x19a0
        ANDI             R2, R0, -2   # 0x19a4
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x19a8
        BRA_PRED         0, L19d4   # 0x19ac
        ADDI             R1, R0, -22   # 0x19b0
        MOVI             R2, 15   # 0x19b4
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x19b8
        MOVI             R1, 0   # 0x19bc
        BRA_PRED         0, L19d4   # 0x19c0
        ADDI             R2, R0, -19   # 0x19c4
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x19c8
        MOVI             R1, 1   # 0x19cc
        MOV_P            R1, 0, R2, R0, R0   # 0x19d0
L19d4:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x19d4
        BRA_PRED         0, L1a02   # 0x19d8
        C_MOV            R1, R9   # 0x19dc
        C_MOV            R2, R10   # 0x19de
        ST_LOCAL         R3, 32   # 0x19e0
        C_MOV            R3, R9   # 0x19e4
        C_MOV            R4, R13   # 0x19e6
        CALL             R14, 129133   # 0x19e8
        LD_LOCAL         R3, 32   # 0x19ec
        LD_LOCAL         R10, 40   # 0x19f0
        LD_LOCAL         R9, 36   # 0x19f4
        ADDI             R13, R13, -16   # 0x19f8
        ADDI             R3, R3, -1   # 0x19fc
        C_BRA            L1990   # 0x1a00
L1a02:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1a02
        LD_LOCAL         R6, 52   # 0x1a06
        BRA_PRED         0, L1a22   # 0x1a0a
        LD_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1a0e
        MOVI             R0, 1   # 0x1a12
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1a16
        MOVI             R15, 1   # 0x1a1a
        BRA_PRED         0, L134e   # 0x1a1e
L1a22:  ADDI             R15, R3, 1   # 0x1a22
        ADDI48           R0, R10, 27324   # 0x1a26
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a2c
        C_ADDI           R1, 1   # 0x1a30
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a32
        MOVI             R0, 1   # 0x1a36
        BRA              L134e   # 0x1a3a
L1a3e:  C_SUB            R0, R2   # 0x1a3e
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1a40
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1a44
        BRA_PRED         0, L1a5e   # 0x1a48
        ADDI48           R0, R10, 27324   # 0x1a4c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a52
        C_ADDI           R1, 1   # 0x1a56
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a58
        C_BRA            L1a90   # 0x1a5c
L1a5e:  ADDI             R1, R0, 1   # 0x1a5e
        ST_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1a62
        MOVI             R1, 12   # 0x1a66
        MADLO            R0, R0, R1, R10   # 0x1a6a
        ADDI48           R1, R0, 19208   # 0x1a6e
        MOVI             R2, 0   # 0x1a74
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a78
        ADDI48           R1, R0, 19204   # 0x1a7c
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1a82
        ADDI48           R0, R0, 19200   # 0x1a86
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1a8c
L1a90:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1a90
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1a94
        LD_LOCAL         R0, 76   # 0x1a98
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1a9c
        LD_LOCAL         R1, 80   # 0x1aa0
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1aa4
        C_MOV            R1, R9   # 0x1aa8
        C_MOV            R2, R10   # 0x1aaa
        CALL             R14, 127873   # 0x1aac
        LD_LOCAL         R10, 40   # 0x1ab0
        LD_LOCAL         R9, 36   # 0x1ab4
        MOVI             R0, 7   # 0x1ab8
        LD_LOCAL         R15, 32   # 0x1abc
        BRA              L1694   # 0x1ac0
L1ac4:  SETP_EQ_NPI      P0, R0, R0, 6   # 0x1ac4
        LD_LOCAL         R11, 48   # 0x1ac8
        BRA_PRED         0, L0f06   # 0x1acc
        C_BRA            L1b52   # 0x1ad0
L1ad2:  ADDI48           R2, R10, 27324   # 0x1ad2
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1ad8
        C_ADDI           R3, 1   # 0x1adc
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1ade
        LD_LOCAL         R5, 88   # 0x1ae2
L1ae6:  ADDI             R2, R0, 1   # 0x1ae6
        ST_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1aea
        MOVI             R3, 4094   # 0x1aee
        SETP_LT_NP       P0, R0, R3, R0   # 0x1af2
        BRA_PRED         0, L1b22   # 0x1af6
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x1afa
        SHLI             R0, R0, 16   # 0x1afe
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1b02
        SHRI             R4, R3, 16   # 0x1b06
        C_OR             R0, R4   # 0x1b0a
        MOVI             R4, 65535   # 0x1b0c
        C_AND            R3, R4   # 0x1b10
        C_ADD            R2, R3   # 0x1b12
        LD_GLOBAL_IDX    R1, R9, R1, 0, 16   # 0x1b14
        SZ_GLOBAL_ST_8   R1, R0, R2, 0, 0   # 0x1b18
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1b1c
        C_BRA            L1b32   # 0x1b20
L1b22:  ADDI48           R0, R10, 27324   # 0x1b22
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b28
        C_ADDI           R1, 1   # 0x1b2c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b2e
L1b32:  ADDI             R0, R2, 1   # 0x1b32
        ST_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1b36
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1b3a
        BRA              L10d6   # 0x1b3e
L1b42:  ADDI48           R0, R10, 27324   # 0x1b42
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b48
        C_ADDI           R1, 1   # 0x1b4c
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b4e
L1b52:  LD_LOCAL         R14, 84   # 0x1b52
        C_RET            224   # 0x1b56
        ST_LOCAL         R14, 164   # 0x1b58
        ST_LOCAL         R3, 160   # 0x1b5c
        ST_LOCAL         R1, 128   # 0x1b60
        ADDI48           R0, R2, 16384   # 0x1b64
        MOVI             R3, 0   # 0x1b6a
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1b6e
        ADDI48           R0, R2, 27284   # 0x1b72
        ST_LOCAL         R0, 148   # 0x1b78
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b7c
        ADDI48           R3, R2, 16388   # 0x1b80
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b86
        ADDI48           R0, R2, 27292   # 0x1b8a
        ST_LOCAL         R0, 152   # 0x1b90
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1b94
        ADDI48           R3, R2, 16392   # 0x1b98
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1b9e
        ADDI48           R0, R2, 27336   # 0x1ba2
        ST_LOCAL         R0, 140   # 0x1ba8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bac
        ADDI48           R3, R2, 27328   # 0x1bb0
        ST_LOCAL         R3, 136   # 0x1bb6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bba
        ADDI48           R0, R2, 27340   # 0x1bbe
        ST_LOCAL         R0, 144   # 0x1bc4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bc8
        ADDI48           R3, R2, 27332   # 0x1bcc
        ST_LOCAL         R3, 124   # 0x1bd2
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bd6
        ADDI48           R3, R2, 27288   # 0x1bda
        ST_LOCAL         R2, 132   # 0x1be0
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1be4
        C_ADDI           R0, 1   # 0x1be8
        ST_LOCAL         R3, 156   # 0x1bea
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bee
        CALL             R14, 127710   # 0x1bf2
        LD_LOCAL         R11, 136   # 0x1bf6
        LD_LOCAL         R10, 128   # 0x1bfa
        LD_LOCAL         R9, 132   # 0x1bfe
        ADDI48           R0, R9, 27324   # 0x1c02
        ST_LOCAL         R0, 120   # 0x1c08
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c0c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c10
        BRA_PRED         4, L1c1e   # 0x1c14
L1c18:  LD_LOCAL         R14, 164   # 0x1c18
        C_RET            224   # 0x1c1c
L1c1e:  MOVI             R13, 20   # 0x1c1e
        MOVI             R14, 65535   # 0x1c22
        MOVI             R15, 4094   # 0x1c26
        MOVI48           R8, 4294967295   # 0x1c2a
        MOVI             R7, 1   # 0x1c30
        C_BRA            L1c46   # 0x1c34
L1c36:  LD_LOCAL         R0, 120   # 0x1c36
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c3a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1c3e
        BRA_PRED         4, L1c18   # 0x1c42
L1c46:  LD_GLOBAL_IDX    R4, R10, R11, 0, 0   # 0x1c46
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c4a
        BRA_PRED         0, L1c92   # 0x1c4e
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c52
        ADDI48           R6, R9, 27360   # 0x1c56
        ADDI48           R5, R9, 27352   # 0x1c5c
        ADDI48           R0, R9, 27356   # 0x1c62
        ST_LOCAL         R0, 100   # 0x1c68
        ST_LOCAL         R6, 108   # 0x1c6c
        ST_LOCAL         R5, 104   # 0x1c70
        BRA_PRED         0, L1cb0   # 0x1c74
        MADLO            R0, R7, R13, R9   # 0x1c78
        ADDI48           R0, R0, 16364   # 0x1c7c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c82
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1c86
        BRA_PRED         4, L1c9a   # 0x1c8a
        BRA              L261e   # 0x1c8e
L1c92:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1c92
        BRA_PRED         0, L1cfc   # 0x1c96
L1c9a:  MOVI             R0, 1   # 0x1c9a
        LD_LOCAL         R1, 120   # 0x1c9e
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1ca2
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1ca6
        BRA_PRED         4, L2c5c   # 0x1caa
        C_BRA            L1c36   # 0x1cae
L1cb0:  ST_LOCAL         R7, 116   # 0x1cb0
        MOVI             R0, 3   # 0x1cb4
        SETP_LT_NP       P0, R0, R0, R4   # 0x1cb8
        LD_LOCAL         R1, 140   # 0x1cbc
        LD_LOCAL         R7, 124   # 0x1cc0
        BRA_PRED         4, L1d8e   # 0x1cc4
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1cc8
        BRA_PRED         0, L1ce0   # 0x1ccc
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1cd0
        BRA_PRED         0, L1eda   # 0x1cd4
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1cd8
        BRA_PRED         0, L1fd8   # 0x1cdc
L1ce0:  LD_LOCAL         R0, 116   # 0x1ce0
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1ce4
        BRA_PRED         0, L1f44   # 0x1ce8
        MOVI             R0, 1   # 0x1cec
        LD_LOCAL         R1, 120   # 0x1cf0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1cf4
        BRA              L2e52   # 0x1cf8
L1cfc:  MADLO            R0, R7, R13, R9   # 0x1cfc
        ADDI48           R1, R0, 16384   # 0x1d00
        MOVI             R2, 1   # 0x1d06
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1d0a
        LD_LOCAL         R1, 148   # 0x1d0e
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d12
        ADDI48           R2, R0, 16388   # 0x1d16
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1d1c
        ADDI48           R0, R0, 16392   # 0x1d20
        LD_LOCAL         R1, 152   # 0x1d26
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d2a
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1d2e
        LD_LOCAL         R0, 140   # 0x1d32
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d36
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d3a
        LD_LOCAL         R0, 144   # 0x1d3e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d42
        LD_LOCAL         R1, 124   # 0x1d46
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d4a
        LD_LOCAL         R1, 156   # 0x1d4e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d52
        C_ADDI           R0, 1   # 0x1d56
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d58
        C_MOV            R1, R10   # 0x1d5c
        C_MOV            R2, R9   # 0x1d5e
        ST_LOCAL         R7, 116   # 0x1d60
        CALL             R14, 127525   # 0x1d64
        LD_LOCAL         R7, 116   # 0x1d68
        MOVI48           R8, 4294967295   # 0x1d6c
        MOVI             R15, 4094   # 0x1d72
        MOVI             R14, 65535   # 0x1d76
        MOVI             R13, 20   # 0x1d7a
        LD_LOCAL         R11, 136   # 0x1d7e
        LD_LOCAL         R10, 128   # 0x1d82
        LD_LOCAL         R9, 132   # 0x1d86
        BRA              L22b8   # 0x1d8a
L1d8e:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1d8e
        BRA_PRED         0, L1fac   # 0x1d92
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1d96
        BRA_PRED         4, L1fd8   # 0x1d9a
        LD_LOCAL         R0, 144   # 0x1d9e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1da2
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1da6
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1daa
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1dae
        C_MOV            R1, R10   # 0x1db2
        C_MOV            R2, R9   # 0x1db4
        CALL             R14, 127484   # 0x1db6
        LD_LOCAL         R11, 136   # 0x1dba
        LD_LOCAL         R10, 128   # 0x1dbe
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1dc2
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1dc6
        BRA_PRED         4, L22ca   # 0x1dca
        LD_LOCAL         R0, 144   # 0x1dce
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dd2
        LD_LOCAL         R2, 124   # 0x1dd6
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1dda
        ST_LOCAL         R1, 112   # 0x1dde
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x1de2
        LD_LOCAL         R0, 140   # 0x1de6
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dea
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1dee
        C_MOV            R1, R10   # 0x1df2
        LD_LOCAL         R2, 132   # 0x1df4
        CALL             R14, 127451   # 0x1df8
        LD_LOCAL         R11, 136   # 0x1dfc
        LD_LOCAL         R10, 128   # 0x1e00
        LD_GLOBAL_IDX    R12, R10, R11, 0, 0   # 0x1e04
        SETP_NE_NPI      P0, R0, R12, 16   # 0x1e08
        BRA_PRED         0, L1e52   # 0x1e0c
        LD_LOCAL         R0, 140   # 0x1e10
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e14
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1e18
        LD_LOCAL         R0, 144   # 0x1e1c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e20
        LD_LOCAL         R1, 124   # 0x1e24
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1e28
        C_MOV            R1, R10   # 0x1e2c
        LD_LOCAL         R2, 132   # 0x1e2e
        ST_LOCAL         R12, 168   # 0x1e32
        CALL             R14, 127420   # 0x1e36
        LD_LOCAL         R1, 128   # 0x1e3a
        LD_LOCAL         R2, 132   # 0x1e3e
        CALL             R14, 129074   # 0x1e42
        LD_LOCAL         R12, 168   # 0x1e46
        LD_LOCAL         R11, 136   # 0x1e4a
        LD_LOCAL         R10, 128   # 0x1e4e
L1e52:  MOVI             R0, 24   # 0x1e52
        LD_LOCAL         R1, 112   # 0x1e56
        LD_LOCAL         R9, 132   # 0x1e5a
        MADLO            R0, R1, R0, R9   # 0x1e5e
        LD_LOCAL         R3, 152   # 0x1e62
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x1e66
        ADDI             R2, R1, 1   # 0x1e6a
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1e6e
        LD_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x1e72
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1e76
        LD_LOCAL         R7, 124   # 0x1e7a
        MOVI             R13, 20   # 0x1e7e
        MOVI             R14, 65535   # 0x1e82
        MOVI             R15, 4094   # 0x1e86
        MOVI48           R8, 4294967295   # 0x1e8a
        LD_LOCAL         R6, 108   # 0x1e90
        BRA_PRED         0, L1ec8   # 0x1e94
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1e98
        BRA_PRED         0, L1eb4   # 0x1e9c
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x1ea0
        LD_LOCAL         R5, 156   # 0x1ea4
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x1ea8
        SETP_NE_NP       P0, R0, R4, R5   # 0x1eac
        BRA_PRED         4, L1ec8   # 0x1eb0
L1eb4:  LD_LOCAL         R4, 148   # 0x1eb4
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1eb8
        MOVI             R5, 256   # 0x1ebc
        SETP_LT_NP       P0, R0, R4, R5   # 0x1ec0
        BRA_PRED         0, L2474   # 0x1ec4
L1ec8:  LD_LOCAL         R4, 120   # 0x1ec8
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1ecc
        C_ADDI           R3, 1   # 0x1ed0
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1ed2
        BRA              L24d4   # 0x1ed6
L1eda:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1eda
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1ede
        LD_LOCAL         R0, 144   # 0x1ee2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1ee6
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1eea
        C_MOV            R1, R10   # 0x1eee
        C_MOV            R2, R9   # 0x1ef0
        CALL             R14, 127326   # 0x1ef2
        LD_LOCAL         R1, 128   # 0x1ef6
        LD_LOCAL         R2, 132   # 0x1efa
        CALL             R14, 128980   # 0x1efe
        LD_LOCAL         R6, 108   # 0x1f02
        LD_LOCAL         R10, 128   # 0x1f06
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1f0a
        MOVI             R0, 4095   # 0x1f0e
        SETP_LT_NP       P0, R0, R0, R1   # 0x1f12
        BRA_PRED         0, L20d0   # 0x1f16
        LD_LOCAL         R0, 100   # 0x1f1a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f1e
        SHLI             R0, R0, 16   # 0x1f22
        LD_LOCAL         R5, 104   # 0x1f26
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1f2a
        SHRI             R3, R2, 16   # 0x1f2e
        C_OR             R0, R3   # 0x1f32
        MOVI             R14, 65535   # 0x1f34
        C_AND            R2, R14   # 0x1f38
        C_ADD            R1, R2   # 0x1f3a
        MOVI             R2, 11   # 0x1f3c
        BRA              L20aa   # 0x1f40
L1f44:  ST_LOCAL         R4, 168   # 0x1f44
        LD_LOCAL         R0, 144   # 0x1f48
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f4c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f50
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f54
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f58
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1f5c
        ST_LOCAL         R0, 112   # 0x1f60
        C_MOV            R1, R10   # 0x1f64
        C_MOV            R2, R9   # 0x1f66
        CALL             R14, 127267   # 0x1f68
        LD_LOCAL         R3, 136   # 0x1f6c
        LD_LOCAL         R1, 128   # 0x1f70
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f74
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1f78
        BRA_PRED         4, L2104   # 0x1f7c
        LD_LOCAL         R0, 140   # 0x1f80
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f84
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1f88
        LD_LOCAL         R0, 144   # 0x1f8c
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1f90
        LD_LOCAL         R2, 124   # 0x1f94
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1f98
        LD_LOCAL         R2, 132   # 0x1f9c
        CALL             R14, 127239   # 0x1fa0
        LD_LOCAL         R1, 128   # 0x1fa4
        BRA              L2112   # 0x1fa8
L1fac:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1fac
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1fb0
        BRA_PRED         0, L1fd8   # 0x1fb4
        LD_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1fb8
        MOVI             R1, 24   # 0x1fbc
        MADLO            R0, R0, R1, R9   # 0x1fc0
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x1fc4
        SETP_NE_NPI      P0, R0, R1, 4   # 0x1fc8
        BRA_PRED         0, L2306   # 0x1fcc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x1fd0
        BRA              L2316   # 0x1fd4
L1fd8:  ANDI             R0, R4, -2   # 0x1fd8
        SETP_NE_NPI      P0, R0, R0, 8   # 0x1fdc
        BRA_PRED         0, L205c   # 0x1fe0
        LD_LOCAL         R1, 116   # 0x1fe4
L1fe8:  C_MOV            R3, R1   # 0x1fe8
        SETP_LT_NPI      P0, R0, R3, 2   # 0x1fea
        BRA_PRED         0, L22f6   # 0x1fee
        ADDI             R1, R3, -1   # 0x1ff2
        MADLO            R0, R1, R13, R9   # 0x1ff6
        ADDI48           R2, R0, 16384   # 0x1ffa
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2000
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x2004
        BRA_PRED         4, L1fe8   # 0x2008
        SETP_NE_NPI      P0, R0, R4, 9   # 0x200c
        ST_LOCAL         R3, 112   # 0x2010
        BRA_PRED         0, L243a   # 0x2014
        ADDI48           R0, R0, 16392   # 0x2018
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x201e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2022
        MOVI             R1, 4095   # 0x2026
        SETP_LT_NP       P0, R0, R1, R2   # 0x202a
        LD_LOCAL         R8, 100   # 0x202e
        BRA_PRED         0, L2c68   # 0x2032
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2036
        SHLI             R1, R1, 16   # 0x203a
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x203e
        SHRI             R4, R3, 16   # 0x2042
        C_OR             R1, R4   # 0x2046
        C_AND            R3, R14   # 0x2048
        C_ADD            R2, R3   # 0x204a
        MOVI             R3, 7   # 0x204c
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2050
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2054
        BRA              L2c74   # 0x2058
L205c:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x205c
        BRA_PRED         0, L25a4   # 0x2060
        C_MOV            R1, R10   # 0x2064
        C_MOV            R2, R9   # 0x2066
        CALL             R14, 128799   # 0x2068
        LD_LOCAL         R6, 108   # 0x206c
        LD_LOCAL         R10, 128   # 0x2070
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2074
        MOVI             R0, 4095   # 0x2078
        SETP_LT_NP       P0, R0, R0, R1   # 0x207c
        BRA_PRED         0, L20d0   # 0x2080
        LD_LOCAL         R0, 100   # 0x2084
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2088
        SHLI             R0, R0, 16   # 0x208c
        LD_LOCAL         R5, 104   # 0x2090
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2094
        SHRI             R3, R2, 16   # 0x2098
        C_OR             R0, R3   # 0x209c
        MOVI             R14, 65535   # 0x209e
        C_AND            R2, R14   # 0x20a2
        C_ADD            R1, R2   # 0x20a4
        MOVI             R2, 5   # 0x20a6
L20aa:  SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x20aa
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x20ae
        LD_LOCAL         R9, 132   # 0x20b2
        LD_LOCAL         R11, 136   # 0x20b6
        LD_LOCAL         R7, 124   # 0x20ba
        MOVI             R13, 20   # 0x20be
        MOVI             R15, 4094   # 0x20c2
        MOVI48           R8, 4294967295   # 0x20c6
        BRA              L259c   # 0x20cc
L20d0:  LD_LOCAL         R2, 120   # 0x20d0
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20d4
        C_ADDI           R0, 1   # 0x20d8
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x20da
        LD_LOCAL         R9, 132   # 0x20de
        LD_LOCAL         R11, 136   # 0x20e2
        LD_LOCAL         R7, 124   # 0x20e6
        MOVI             R13, 20   # 0x20ea
        MOVI             R14, 65535   # 0x20ee
        MOVI             R15, 4094   # 0x20f2
        MOVI48           R8, 4294967295   # 0x20f6
        LD_LOCAL         R5, 104   # 0x20fc
        BRA              L259c   # 0x2100
L2104:  LD_LOCAL         R2, 120   # 0x2104
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2108
        C_ADDI           R0, 1   # 0x210c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x210e
L2112:  LD_LOCAL         R2, 132   # 0x2112
        CALL             R14, 128712   # 0x2116
        LD_LOCAL         R10, 128   # 0x211a
        LD_LOCAL         R11, 136   # 0x211e
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2122
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x2126
        BRA_PRED         4, L215e   # 0x212a
        LD_LOCAL         R0, 140   # 0x212e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2132
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2136
        LD_LOCAL         R0, 144   # 0x213a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x213e
        LD_LOCAL         R1, 124   # 0x2142
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2146
        C_MOV            R1, R10   # 0x214a
        LD_LOCAL         R2, 132   # 0x214c
        CALL             R14, 127023   # 0x2150
        LD_LOCAL         R11, 136   # 0x2154
        LD_LOCAL         R10, 128   # 0x2158
        C_BRA            L216c   # 0x215c
L215e:  LD_LOCAL         R1, 120   # 0x215e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2162
        C_ADDI           R0, 1   # 0x2166
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2168
L216c:  MOVI             R13, 20   # 0x216c
        MOVI             R14, 65535   # 0x2170
        MOVI             R15, 4094   # 0x2174
        MOVI48           R8, 4294967295   # 0x2178
        LD_LOCAL         R7, 116   # 0x217e
        LD_LOCAL         R6, 108   # 0x2182
        LD_LOCAL         R5, 104   # 0x2186
        LD_LOCAL         R0, 168   # 0x218a
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x218e
        MOVI             R1, 4   # 0x2192
        MOVI             R0, 2   # 0x2196
        MOV_P            R1, 0, R0, R0, R0   # 0x219a
        LD_LOCAL         R9, 132   # 0x219e
        MADLO            R0, R7, R13, R9   # 0x21a2
        ADDI48           R2, R0, 16384   # 0x21a6
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21ac
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21b0
        MOVI             R1, 4095   # 0x21b4
        SETP_LT_NP       P0, R0, R1, R3   # 0x21b8
        BRA_PRED         0, L21e8   # 0x21bc
        LD_LOCAL         R1, 100   # 0x21c0
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x21c4
        SHLI             R1, R1, 16   # 0x21c8
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x21cc
        SHRI             R4, R2, 16   # 0x21d0
        C_OR             R1, R4   # 0x21d4
        C_AND            R2, R14   # 0x21d6
        C_ADD            R2, R3   # 0x21d8
        MOVI             R3, 6   # 0x21da
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x21de
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21e2
        C_BRA            L21f6   # 0x21e6
L21e8:  LD_LOCAL         R2, 120   # 0x21e8
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21ec
        C_ADDI           R1, 1   # 0x21f0
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21f2
L21f6:  ADDI             R1, R3, 1   # 0x21f6
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x21fa
        MOVI48           R2, 4294967293   # 0x21fe
        C_SUB            R2, R3   # 0x2204
        SETP_LT_NP       P0, R0, R15, R3   # 0x2206
        BRA_PRED         0, L2232   # 0x220a
        LD_LOCAL         R3, 100   # 0x220e
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2212
        SHLI             R3, R3, 16   # 0x2216
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x221a
        SHRI             R5, R4, 16   # 0x221e
        C_OR             R3, R5   # 0x2222
        C_AND            R4, R14   # 0x2224
        C_ADD            R4, R1   # 0x2226
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2228
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x222c
        C_BRA            L2242   # 0x2230
L2232:  LD_LOCAL         R4, 120   # 0x2232
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2236
        C_ADDI           R3, 1   # 0x223a
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x223c
        C_MOV            R4, R1   # 0x2240
L2242:  ADDI             R3, R4, 1   # 0x2242
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2246
        SETP_LT_NP       P0, R0, R15, R4   # 0x224a
        BRA_PRED         0, L2280   # 0x224e
        LD_LOCAL         R4, 100   # 0x2252
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2256
        SHLI             R4, R4, 16   # 0x225a
        LD_LOCAL         R5, 104   # 0x225e
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2262
        SHRI             R6, R5, 16   # 0x2266
        C_OR             R4, R6   # 0x226a
        LD_LOCAL         R6, 108   # 0x226c
        C_AND            R5, R14   # 0x2270
        C_ADD            R3, R5   # 0x2272
        C_SHRI           R2, 8   # 0x2274
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2276
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x227a
        C_BRA            L228e   # 0x227e
L2280:  LD_LOCAL         R4, 120   # 0x2280
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2284
        C_ADDI           R2, 1   # 0x2288
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x228a
L228e:  LD_LOCAL         R4, 112   # 0x228e
        ADDI             R2, R3, 1   # 0x2292
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2296
        ADDI48           R2, R0, 16396   # 0x229a
        ST_GLOBAL_IDX    R8, R10, R2, 0, 0   # 0x22a0
        ADDI48           R2, R0, 16392   # 0x22a4
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x22aa
        ADDI48           R0, R0, 16388   # 0x22ae
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22b4
L22b8:  MOVI             R0, 3   # 0x22b8
        C_ADDI           R7, 1   # 0x22bc
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x22be
        BRA_PRED         4, L2c5c   # 0x22c2
        BRA              L1c36   # 0x22c6
L22ca:  LD_LOCAL         R1, 120   # 0x22ca
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22ce
        C_ADDI           R0, 1   # 0x22d2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x22d4
        MOVI             R0, 1   # 0x22d8
        LD_LOCAL         R9, 132   # 0x22dc
        MOVI             R13, 20   # 0x22e0
        MOVI             R14, 65535   # 0x22e4
        MOVI             R15, 4094   # 0x22e8
        MOVI48           R8, 4294967295   # 0x22ec
        BRA              L2e52   # 0x22f2
L22f6:  LD_LOCAL         R0, 120   # 0x22f6
        MOVI             R1, 1   # 0x22fa
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22fe
        BRA              L2e46   # 0x2302
L2306:  LD_LOCAL         R0, 120   # 0x2306
        MOVI             R1, 1   # 0x230a
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x230e
        MOVI             R0, 0   # 0x2312
L2316:  ST_LOCAL         R0, 112   # 0x2316
        LD_LOCAL         R1, 144   # 0x231a
        MOVI             R0, 16   # 0x231e
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2322
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2326
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x232a
        C_MOV            R1, R10   # 0x232e
        C_MOV            R2, R9   # 0x2330
        CALL             R14, 126782   # 0x2332
        LD_LOCAL         R0, 128   # 0x2336
        LD_LOCAL         R1, 140   # 0x233a
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x233e
        LD_LOCAL         R1, 128   # 0x2342
        LD_LOCAL         R2, 136   # 0x2346
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x234a
        LD_LOCAL         R0, 128   # 0x234e
        LD_LOCAL         R1, 144   # 0x2352
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2356
        LD_LOCAL         R1, 128   # 0x235a
        LD_LOCAL         R2, 124   # 0x235e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2362
        LD_LOCAL         R1, 128   # 0x2366
        LD_LOCAL         R2, 132   # 0x236a
        CALL             R14, 126752   # 0x236e
        LD_LOCAL         R1, 128   # 0x2372
        LD_LOCAL         R2, 132   # 0x2376
        CALL             R14, 128406   # 0x237a
        LD_LOCAL         R10, 128   # 0x237e
        LD_LOCAL         R6, 108   # 0x2382
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2386
        MOVI             R1, 4095   # 0x238a
        SETP_LT_NP       P0, R0, R1, R0   # 0x238e
        BRA_PRED         0, L23d0   # 0x2392
        LD_LOCAL         R1, 100   # 0x2396
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x239a
        SHLI             R1, R1, 16   # 0x239e
        LD_LOCAL         R5, 104   # 0x23a2
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x23a6
        SHRI             R3, R2, 16   # 0x23aa
        C_OR             R1, R3   # 0x23ae
        MOVI             R14, 65535   # 0x23b0
        C_AND            R2, R14   # 0x23b4
        C_ADD            R0, R2   # 0x23b6
        MOVI             R2, 4   # 0x23b8
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x23bc
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x23c0
        MOVI             R15, 4094   # 0x23c4
        MOVI48           R8, 4294967295   # 0x23c8
        C_BRA            L23f0   # 0x23ce
L23d0:  LD_LOCAL         R2, 120   # 0x23d0
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23d4
        C_ADDI           R1, 1   # 0x23d8
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x23da
        MOVI             R14, 65535   # 0x23de
        MOVI             R15, 4094   # 0x23e2
        MOVI48           R8, 4294967295   # 0x23e6
        LD_LOCAL         R5, 104   # 0x23ec
L23f0:  ADDI             R1, R0, 1   # 0x23f0
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x23f4
        SETP_LT_NP       P0, R0, R15, R0   # 0x23f8
        LD_LOCAL         R9, 132   # 0x23fc
        LD_LOCAL         R11, 136   # 0x2400
        LD_LOCAL         R7, 124   # 0x2404
        MOVI             R13, 20   # 0x2408
        BRA_PRED         0, L258e   # 0x240c
        LD_LOCAL         R0, 100   # 0x2410
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2414
        SHLI             R0, R0, 16   # 0x2418
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x241c
        SHRI             R3, R2, 16   # 0x2420
        C_OR             R0, R3   # 0x2424
        C_AND            R2, R14   # 0x2426
        C_ADD            R1, R2   # 0x2428
        LD_LOCAL         R2, 112   # 0x242a
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x242e
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2432
        BRA              L259c   # 0x2436
L243a:  LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x243a
        MOVI             R1, 4095   # 0x243e
        SETP_LT_NP       P0, R0, R1, R3   # 0x2442
        LD_LOCAL         R8, 100   # 0x2446
        BRA_PRED         0, L2caa   # 0x244a
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x244e
        SHLI             R1, R1, 16   # 0x2452
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2456
        SHRI             R4, R2, 16   # 0x245a
        C_OR             R1, R4   # 0x245e
        C_AND            R2, R14   # 0x2460
        C_ADD            R2, R3   # 0x2462
        MOVI             R3, 7   # 0x2464
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2468
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x246c
        BRA              L2cb6   # 0x2470
L2474:  ADDI             R5, R4, 1   # 0x2474
        LD_LOCAL         R6, 148   # 0x2478
        ST_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x247c
        LD_LOCAL         R6, 108   # 0x2480
        C_SHLI           R4, 4   # 0x2484
        C_ADD            R4, R9   # 0x2486
        ADDI48           R5, R4, 12292   # 0x2488
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x248e
        ADDI48           R3, R4, 12288   # 0x2492
        LD_LOCAL         R5, 112   # 0x2498
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x249c
        LD_GLOBAL_IDX    R3, R10, R0, 0, 16   # 0x24a0
        ADDI48           R5, R4, 12296   # 0x24a4
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x24aa
        ADDI48           R3, R4, 12300   # 0x24ae
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x24b4
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24b8
        ST_GLOBAL_IDX    R1, R10, R0, 0, 16   # 0x24bc
        MOVI             R3, 4   # 0x24c0
        ST_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x24c4
        LD_LOCAL         R3, 156   # 0x24c8
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x24cc
        ST_GLOBAL_IDX    R3, R10, R0, 0, 20   # 0x24d0
L24d4:  ADDI48           R3, R9, 27296   # 0x24d4
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24da
        SETP_LT_NP       P0, R0, R1, R4   # 0x24de
        LD_LOCAL         R5, 104   # 0x24e2
        BRA_PRED         0, L24ee   # 0x24e6
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x24ea
L24ee:  MOVI             R2, 255   # 0x24ee
        SETP_LT_NP       P0, R0, R1, R2   # 0x24f2
        BRA_PRED         0, L2508   # 0x24f6
        LD_LOCAL         R2, 120   # 0x24fa
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x24fe
        C_ADDI           R1, 1   # 0x2502
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2504
L2508:  SETP_NE_NPI      P0, R0, R12, 16   # 0x2508
        BRA_PRED         0, L25a4   # 0x250c
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2510
        MOVI             R1, 4095   # 0x2514
        SETP_LT_NP       P0, R0, R1, R2   # 0x2518
        BRA_PRED         0, L2548   # 0x251c
        LD_LOCAL         R1, 100   # 0x2520
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2524
        SHLI             R1, R1, 16   # 0x2528
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x252c
        SHRI             R4, R3, 16   # 0x2530
        C_OR             R1, R4   # 0x2534
        C_AND            R3, R14   # 0x2536
        C_ADD            R2, R3   # 0x2538
        MOVI             R3, 4   # 0x253a
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x253e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2542
        C_BRA            L2556   # 0x2546
L2548:  LD_LOCAL         R3, 120   # 0x2548
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x254c
        C_ADDI           R1, 1   # 0x2550
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2552
L2556:  ADDI             R1, R2, 1   # 0x2556
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x255a
        SETP_LT_NP       P0, R0, R15, R2   # 0x255e
        BRA_PRED         0, L258e   # 0x2562
        LD_LOCAL         R2, 100   # 0x2566
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x256a
        SHLI             R2, R2, 16   # 0x256e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2572
        SHRI             R4, R3, 16   # 0x2576
        C_OR             R2, R4   # 0x257a
        C_AND            R3, R14   # 0x257c
        C_ADD            R1, R3   # 0x257e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x2580
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2584
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2588
        C_BRA            L259c   # 0x258c
L258e:  LD_LOCAL         R2, 120   # 0x258e
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2592
        C_ADDI           R0, 1   # 0x2596
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2598
L259c:  ADDI             R0, R1, 1   # 0x259c
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x25a0
L25a4:  LD_GLOBAL_IDX    R2, R10, R11, 0, 0   # 0x25a4
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x25a8
        BRA_PRED         4, L2600   # 0x25ac
        LD_LOCAL         R0, 140   # 0x25b0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x25b4
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x25b8
        LD_LOCAL         R0, 144   # 0x25bc
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x25c0
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x25c4
        C_MOV            R1, R10   # 0x25c8
        ST_LOCAL         R2, 112   # 0x25ca
        C_MOV            R2, R9   # 0x25ce
        CALL             R14, 126447   # 0x25d0
        LD_LOCAL         R2, 112   # 0x25d4
        LD_LOCAL         R5, 104   # 0x25d8
        LD_LOCAL         R6, 108   # 0x25dc
        MOVI48           R8, 4294967295   # 0x25e0
        MOVI             R15, 4094   # 0x25e6
        MOVI             R14, 65535   # 0x25ea
        MOVI             R13, 20   # 0x25ee
        LD_LOCAL         R11, 136   # 0x25f2
        LD_LOCAL         R10, 128   # 0x25f6
        LD_LOCAL         R9, 132   # 0x25fa
        C_BRA            L260e   # 0x25fe
L2600:  LD_LOCAL         R1, 120   # 0x2600
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2604
        C_ADDI           R0, 1   # 0x2608
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x260a
L260e:  LD_LOCAL         R7, 116   # 0x260e
        MOVI             R0, 1   # 0x2612
        SETP_NE_NPI      P0, R0, R2, 15   # 0x2616
        BRA_PRED         0, L2c54   # 0x261a
L261e:  LD_LOCAL         R12, 124   # 0x261e
L2622:  MADLO            R0, R7, R13, R9   # 0x2622
        ST_LOCAL         R0, 112   # 0x2626
        ADDI48           R0, R0, 16364   # 0x262a
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2630
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x2634
        BRA_PRED         0, L2694   # 0x2638
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x263c
        BRA_PRED         0, L2892   # 0x2640
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x2644
        BRA_PRED         4, L2990   # 0x2648
        LD_LOCAL         R0, 112   # 0x264c
        ADDI48           R0, R0, 16372   # 0x2650
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2656
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x265a
        MOVI             R1, 4095   # 0x265e
        SETP_LT_NP       P0, R0, R1, R2   # 0x2662
        BRA_PRED         0, L28d8   # 0x2666
        LD_LOCAL         R1, 100   # 0x266a
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x266e
        SHLI             R1, R1, 16   # 0x2672
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2676
        SHRI             R4, R3, 16   # 0x267a
        C_OR             R1, R4   # 0x267e
        C_AND            R3, R14   # 0x2680
        C_ADD            R2, R3   # 0x2682
        MOVI             R3, 7   # 0x2684
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2688
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x268c
        BRA              L28e6   # 0x2690
L2694:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2694
        MOVI             R0, 6   # 0x2698
        SETP_NE_NPI      P0, R0, R1, 13   # 0x269c
        BRA_PRED         0, L29f2   # 0x26a0
        LD_LOCAL         R0, 140   # 0x26a4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x26a8
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x26ac
        LD_LOCAL         R0, 144   # 0x26b0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x26b4
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x26b8
        C_MOV            R1, R10   # 0x26bc
        C_MOV            R2, R9   # 0x26be
        ST_LOCAL         R7, 116   # 0x26c0
        CALL             R14, 126325   # 0x26c4
        LD_LOCAL         R5, 104   # 0x26c8
        LD_LOCAL         R7, 116   # 0x26cc
        MOVI48           R8, 4294967295   # 0x26d0
        MOVI             R15, 4094   # 0x26d6
        MOVI             R14, 65535   # 0x26da
        LD_LOCAL         R10, 128   # 0x26de
        LD_LOCAL         R9, 132   # 0x26e2
        LD_LOCAL         R0, 112   # 0x26e6
        ADDI48           R0, R0, 16368   # 0x26ea
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x26f0
        LD_LOCAL         R1, 148   # 0x26f4
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x26f8
        SETP_LE_NP       P0, R0, R2, R0   # 0x26fc
        BRA_PRED         0, L27fa   # 0x2700
        SUB              R1, R2, R0, R0   # 0x2704
        C_ANDI           R1, 1   # 0x2708
        SETP_NE_NPI      P0, R0, R1, 0   # 0x270a
        C_MOV            R1, R2   # 0x270e
        MOVI             R6, 24   # 0x2710
        BRA_PRED         4, L275e   # 0x2714
        ADDI             R1, R2, -1   # 0x2718
        SHLI             R3, R1, 4   # 0x271c
        C_ADD            R3, R9   # 0x2720
        ADDI48           R4, R3, 12288   # 0x2722
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2728
        MADLO            R4, R4, R6, R9   # 0x272c
        ADDI48           R5, R3, 12292   # 0x2730
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2736
        ST_GLOBAL_IDX    R5, R10, R4, 0, 12   # 0x273a
        ADDI48           R5, R3, 12296   # 0x273e
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2744
        ST_GLOBAL_IDX    R5, R10, R4, 0, 16   # 0x2748
        LD_LOCAL         R5, 104   # 0x274c
        ADDI48           R3, R3, 12300   # 0x2750
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2756
        ST_GLOBAL_IDX    R3, R10, R4, 0, 20   # 0x275a
L275e:  ADDI             R3, R0, 1   # 0x275e
        SETP_EQ_NP       P0, R0, R2, R3   # 0x2762
        BRA_PRED         0, L27f2   # 0x2766
L276a:  SHLI             R2, R1, 4   # 0x276a
        C_ADD            R2, R9   # 0x276e
        ADDI48           R3, R2, 12272   # 0x2770
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2776
        MADLO            R3, R3, R6, R9   # 0x277a
        ADDI48           R4, R2, 12276   # 0x277e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2784
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2788
        ADDI48           R4, R2, 12280   # 0x278c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2792
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x2796
        ADDI48           R2, R2, 12284   # 0x279a
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x27a0
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x27a4
        ADDI             R1, R1, -2   # 0x27a8
        SHLI             R2, R1, 4   # 0x27ac
        C_ADD            R2, R9   # 0x27b0
        ADDI48           R3, R2, 12288   # 0x27b2
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x27b8
        MADLO            R3, R3, R6, R9   # 0x27bc
        ADDI48           R4, R2, 12292   # 0x27c0
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x27c6
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x27ca
        ADDI48           R4, R2, 12296   # 0x27ce
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x27d4
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x27d8
        ADDI48           R2, R2, 12300   # 0x27dc
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x27e2
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x27e6
        SETP_LT_NP       P0, R0, R0, R1   # 0x27ea
        BRA_PRED         0, L276a   # 0x27ee
L27f2:  LD_LOCAL         R1, 148   # 0x27f2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x27f6
L27fa:  LD_LOCAL         R0, 112   # 0x27fa
        ADDI48           R0, R0, 16372   # 0x27fe
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2804
        LD_LOCAL         R1, 152   # 0x2808
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x280c
        LD_LOCAL         R1, 156   # 0x2810
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2814
        ADDI             R0, R0, -1   # 0x2818
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x281c
        MOVI             R0, 7   # 0x2820
        ADDI             R7, R7, -1   # 0x2824
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2828
        LD_LOCAL         R11, 136   # 0x282c
        LD_LOCAL         R12, 124   # 0x2830
        MOVI             R13, 20   # 0x2834
        LD_LOCAL         R6, 108   # 0x2838
        BRA_PRED         0, L29f2   # 0x283c
        C_MOV            R1, R10   # 0x2840
        C_MOV            R2, R9   # 0x2842
        MOVI             R3, 0   # 0x2844
        CALL             R14, 126727   # 0x2848
        LD_LOCAL         R6, 108   # 0x284c
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2850
        MOVI             R1, 4095   # 0x2854
        SETP_LT_NP       P0, R0, R1, R0   # 0x2858
        BRA_PRED         0, L2bea   # 0x285c
        LD_LOCAL         R4, 100   # 0x2860
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x2864
        SHLI             R1, R1, 16   # 0x2868
        LD_LOCAL         R5, 104   # 0x286c
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2870
        SHRI             R3, R2, 16   # 0x2874
        C_OR             R1, R3   # 0x2878
        MOVI             R14, 65535   # 0x287a
        C_AND            R2, R14   # 0x287e
        C_ADD            R0, R2   # 0x2880
        MOVI             R2, 11   # 0x2882
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x2886
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x288a
        BRA              L2c04   # 0x288e
L2892:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x2892
        SETP_NE_NPI      P0, R0, R1, 5   # 0x2896
        BRA_PRED         0, L2990   # 0x289a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x289e
        MOVI             R1, 4095   # 0x28a2
        SETP_LT_NP       P0, R0, R1, R3   # 0x28a6
        BRA_PRED         0, L2a84   # 0x28aa
        LD_LOCAL         R8, 100   # 0x28ae
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x28b2
        SHLI             R1, R1, 16   # 0x28b6
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x28ba
        SHRI             R4, R2, 16   # 0x28be
        C_OR             R1, R4   # 0x28c2
        C_AND            R2, R14   # 0x28c4
        C_ADD            R2, R3   # 0x28c6
        MOVI             R3, 7   # 0x28c8
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x28cc
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x28d0
        BRA              L2a96   # 0x28d4
L28d8:  LD_LOCAL         R3, 120   # 0x28d8
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x28dc
        C_ADDI           R1, 1   # 0x28e0
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x28e2
L28e6:  ADDI             R1, R2, 1   # 0x28e6
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x28ea
        SETP_LT_NP       P0, R0, R15, R2   # 0x28ee
        C_SUB            R0, R2   # 0x28f2
        ADDI             R0, R0, -3   # 0x28f4
        BRA_PRED         0, L2920   # 0x28f8
        LD_LOCAL         R2, 100   # 0x28fc
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2900
        SHLI             R2, R2, 16   # 0x2904
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2908
        SHRI             R4, R3, 16   # 0x290c
        C_OR             R2, R4   # 0x2910
        C_AND            R3, R14   # 0x2912
        C_ADD            R1, R3   # 0x2914
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2916
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x291a
        C_BRA            L292e   # 0x291e
L2920:  LD_LOCAL         R3, 120   # 0x2920
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2924
        C_ADDI           R2, 1   # 0x2928
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x292a
L292e:  ADDI             R2, R1, 1   # 0x292e
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2932
        SETP_LT_NP       P0, R0, R15, R1   # 0x2936
        BRA_PRED         0, L2964   # 0x293a
        LD_LOCAL         R1, 100   # 0x293e
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2942
        SHLI             R1, R1, 16   # 0x2946
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x294a
        SHRI             R4, R3, 16   # 0x294e
        C_OR             R1, R4   # 0x2952
        C_AND            R3, R14   # 0x2954
        C_ADD            R2, R3   # 0x2956
        C_SHRI           R0, 8   # 0x2958
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x295a
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x295e
        C_BRA            L2972   # 0x2962
L2964:  LD_LOCAL         R1, 120   # 0x2964
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2968
        C_ADDI           R0, 1   # 0x296c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x296e
L2972:  ADDI             R0, R2, 1   # 0x2972
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2976
        LD_LOCAL         R0, 112   # 0x297a
        ADDI48           R0, R0, 16376   # 0x297e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2984
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2988
        BRA_PRED         4, L2a20   # 0x298c
L2990:  LD_LOCAL         R0, 112   # 0x2990
        ADDI48           R0, R0, 16368   # 0x2994
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x299a
        SETP_LT_NP       P0, R0, R15, R0   # 0x299e
        BRA_PRED         0, L29ea   # 0x29a2
        LD_LOCAL         R4, 100   # 0x29a6
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x29aa
        SHLI             R1, R1, 16   # 0x29ae
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x29b2
        SHRI             R3, R2, 16   # 0x29b6
        C_OR             R1, R3   # 0x29ba
        C_AND            R2, R14   # 0x29bc
        C_ADD            R2, R0   # 0x29be
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x29c0
        C_SUB            R3, R0   # 0x29c4
        ADDI             R3, R3, -2   # 0x29c6
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x29ca
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x29ce
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x29d2
        SHLI             R2, R2, 16   # 0x29d6
        SHRI             R4, R1, 16   # 0x29da
        C_OR             R2, R4   # 0x29de
        C_AND            R1, R14   # 0x29e0
        C_ADD            R0, R1   # 0x29e2
        C_SHRI           R3, 8   # 0x29e4
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 1   # 0x29e6
L29ea:  MOVI             R0, 0   # 0x29ea
        ADDI             R7, R7, -1   # 0x29ee
L29f2:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x29f2
        BRA_PRED         0, L2622   # 0x29f6
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x29fa
        BRA_PRED         0, L2622   # 0x29fe
        BRA              L2c48   # 0x2a02
L2a06:  C_SHLI           R2, 8   # 0x2a06
        OR               R0, R2, R1, R0   # 0x2a08
        SHLI             R1, R0, 16   # 0x2a0c
        SRAI             R1, R1, 16   # 0x2a10
        SETP_LT_NP       P0, R0, R8, R1   # 0x2a14
        LD_LOCAL         R5, 104   # 0x2a18
        BRA_PRED         4, L2990   # 0x2a1c
L2a20:  LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2a20
        LD_LOCAL         R2, 100   # 0x2a24
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2a28
        SHLI             R2, R2, 16   # 0x2a2c
        SHRI             R3, R1, 16   # 0x2a30
        C_OR             R3, R2   # 0x2a34
        C_AND            R1, R14   # 0x2a36
        ADD              R4, R1, R0, R0   # 0x2a38
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2a3c
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2a40
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x2a44
        BRA_PRED         0, L2a06   # 0x2a48
        LD_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2a4c
        C_SUB            R5, R0   # 0x2a50
        ADDI             R5, R5, -2   # 0x2a52
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2a56
        LD_LOCAL         R3, 104   # 0x2a5a
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2a5e
        LD_LOCAL         R4, 100   # 0x2a62
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2a66
        SHLI             R4, R4, 16   # 0x2a6a
        SHRI             R6, R3, 16   # 0x2a6e
        C_OR             R4, R6   # 0x2a72
        LD_LOCAL         R6, 108   # 0x2a74
        C_AND            R3, R14   # 0x2a78
        C_ADD            R0, R3   # 0x2a7a
        C_SHRI           R5, 8   # 0x2a7c
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2a7e
        C_BRA            L2a06   # 0x2a82
L2a84:  LD_LOCAL         R2, 120   # 0x2a84
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2a88
        C_ADDI           R1, 1   # 0x2a8c
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2a8e
        LD_LOCAL         R8, 100   # 0x2a92
L2a96:  ADDI             R1, R3, 1   # 0x2a96
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2a9a
        MOVI48           R2, 4294967293   # 0x2a9e
        C_SUB            R2, R3   # 0x2aa4
        SETP_LT_NP       P0, R0, R15, R3   # 0x2aa6
        BRA_PRED         0, L2ace   # 0x2aaa
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2aae
        SHLI             R3, R3, 16   # 0x2ab2
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2ab6
        SHRI             R5, R4, 16   # 0x2aba
        C_OR             R3, R5   # 0x2abe
        C_AND            R4, R14   # 0x2ac0
        C_ADD            R4, R1   # 0x2ac2
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2ac4
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2ac8
        C_BRA            L2ade   # 0x2acc
L2ace:  LD_LOCAL         R4, 120   # 0x2ace
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2ad2
        C_ADDI           R3, 1   # 0x2ad6
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2ad8
        C_MOV            R4, R1   # 0x2adc
L2ade:  ADDI             R3, R4, 1   # 0x2ade
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2ae2
        SETP_LT_NP       P0, R0, R15, R4   # 0x2ae6
        BRA_PRED         0, L2b18   # 0x2aea
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2aee
        SHLI             R4, R4, 16   # 0x2af2
        LD_LOCAL         R5, 104   # 0x2af6
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2afa
        SHRI             R6, R5, 16   # 0x2afe
        C_OR             R4, R6   # 0x2b02
        LD_LOCAL         R6, 108   # 0x2b04
        C_AND            R5, R14   # 0x2b08
        C_ADD            R3, R5   # 0x2b0a
        C_SHRI           R2, 8   # 0x2b0c
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2b0e
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2b12
        C_BRA            L2b26   # 0x2b16
L2b18:  LD_LOCAL         R4, 120   # 0x2b18
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2b1c
        C_ADDI           R2, 1   # 0x2b20
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2b22
L2b26:  ST_LOCAL         R7, 116   # 0x2b26
        ADDI             R4, R3, 1   # 0x2b2a
        ST_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2b2e
        LD_LOCAL         R2, 112   # 0x2b32
        ADDI48           R2, R2, 16368   # 0x2b36
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x2b3c
        SETP_LT_NP       P0, R0, R15, R3   # 0x2b40
        BRA_PRED         0, L2b88   # 0x2b44
        LD_GLOBAL_IDX    R5, R10, R8, 0, 0   # 0x2b48
        SHLI             R5, R5, 16   # 0x2b4c
        LD_LOCAL         R15, 104   # 0x2b50
        LD_GLOBAL_IDX    R6, R10, R15, 0, 0   # 0x2b54
        SHRI             R7, R6, 16   # 0x2b58
        C_OR             R5, R7   # 0x2b5c
        C_AND            R6, R14   # 0x2b5e
        C_ADD            R6, R3   # 0x2b60
        C_SUB            R4, R3   # 0x2b62
        ADDI             R4, R4, -2   # 0x2b64
        SZ_GLOBAL_ST_8   R4, R5, R6, 0, 0   # 0x2b68
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2b6c
        LD_GLOBAL_IDX    R6, R10, R8, 0, 0   # 0x2b70
        SHLI             R6, R6, 16   # 0x2b74
        SHRI             R7, R5, 16   # 0x2b78
        C_OR             R6, R7   # 0x2b7c
        C_AND            R5, R14   # 0x2b7e
        C_ADD            R3, R5   # 0x2b80
        C_SHRI           R4, 8   # 0x2b82
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2b84
L2b88:  ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2b88
        MOVI             R1, 3   # 0x2b8c
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2b90
        LD_LOCAL         R0, 140   # 0x2b94
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2b98
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2b9c
        LD_LOCAL         R0, 144   # 0x2ba0
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2ba4
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2ba8
        C_MOV            R1, R10   # 0x2bac
        C_MOV            R2, R9   # 0x2bae
        CALL             R14, 125695   # 0x2bb0
        MOVI             R14, 65535   # 0x2bb4
        LD_LOCAL         R12, 124   # 0x2bb8
        LD_LOCAL         R11, 136   # 0x2bbc
        LD_LOCAL         R10, 128   # 0x2bc0
        LD_LOCAL         R9, 132   # 0x2bc4
        MOVI             R0, 6   # 0x2bc8
        MOVI             R13, 20   # 0x2bcc
        MOVI             R15, 4094   # 0x2bd0
        MOVI48           R8, 4294967295   # 0x2bd4
        LD_LOCAL         R7, 116   # 0x2bda
        LD_LOCAL         R6, 108   # 0x2bde
        LD_LOCAL         R5, 104   # 0x2be2
        BRA              L29f2   # 0x2be6
L2bea:  LD_LOCAL         R2, 120   # 0x2bea
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2bee
        C_ADDI           R1, 1   # 0x2bf2
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2bf4
        MOVI             R14, 65535   # 0x2bf8
        LD_LOCAL         R5, 104   # 0x2bfc
        LD_LOCAL         R4, 100   # 0x2c00
L2c04:  C_ADDI           R0, 1   # 0x2c04
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2c06
        LD_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x2c0a
        SHLI             R0, R0, 16   # 0x2c0e
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2c12
        SHRI             R2, R1, 16   # 0x2c16
        C_OR             R0, R2   # 0x2c1a
        ADDI48           R2, R9, 27296   # 0x2c1c
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2c22
        C_AND            R1, R14   # 0x2c26
        LD_LOCAL         R3, 160   # 0x2c28
        C_ADD            R1, R3   # 0x2c2c
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 2   # 0x2c2e
        MOVI             R7, 0   # 0x2c32
        MOVI             R0, 1   # 0x2c36
        MOVI             R15, 4094   # 0x2c3a
        MOVI48           R8, 4294967295   # 0x2c3e
        BRA              L29f2   # 0x2c44
L2c48:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2c48
        BRA_PRED         0, L2c54   # 0x2c4c
        MOVI             R0, 0   # 0x2c50
L2c54:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2c54
        BRA_PRED         0, L1c36   # 0x2c58
L2c5c:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2c5c
        BRA_PRED         4, L1c36   # 0x2c60
        BRA              L1c18   # 0x2c64
L2c68:  LD_LOCAL         R1, 120   # 0x2c68
        MOVI             R3, 1   # 0x2c6c
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x2c70
L2c74:  ADDI             R1, R2, 1   # 0x2c74
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2c78
        SETP_LT_NP       P0, R0, R15, R2   # 0x2c7c
        C_SUB            R0, R2   # 0x2c80
        ADDI             R0, R0, -3   # 0x2c82
        BRA_PRED         0, L2cee   # 0x2c86
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2c8a
        SHLI             R2, R2, 16   # 0x2c8e
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2c92
        SHRI             R4, R3, 16   # 0x2c96
        C_OR             R2, R4   # 0x2c9a
        C_AND            R3, R14   # 0x2c9c
        C_ADD            R1, R3   # 0x2c9e
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2ca0
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2ca4
        C_BRA            L2cfc   # 0x2ca8
L2caa:  LD_LOCAL         R1, 120   # 0x2caa
        MOVI             R2, 1   # 0x2cae
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x2cb2
L2cb6:  ADDI             R1, R3, 1   # 0x2cb6
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2cba
        MOVI48           R2, 4294967293   # 0x2cbe
        C_SUB            R2, R3   # 0x2cc4
        SETP_LT_NP       P0, R0, R15, R3   # 0x2cc6
        BRA_PRED         0, L2d2e   # 0x2cca
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2cce
        SHLI             R3, R3, 16   # 0x2cd2
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2cd6
        SHRI             R5, R4, 16   # 0x2cda
        C_OR             R3, R5   # 0x2cde
        C_AND            R4, R14   # 0x2ce0
        C_ADD            R4, R1   # 0x2ce2
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2ce4
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2ce8
        C_BRA            L2d3e   # 0x2cec
L2cee:  LD_LOCAL         R3, 120   # 0x2cee
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2cf2
        C_ADDI           R2, 1   # 0x2cf6
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2cf8
L2cfc:  ADDI             R2, R1, 1   # 0x2cfc
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2d00
        SETP_LT_NP       P0, R0, R15, R1   # 0x2d04
        BRA_PRED         0, L2d7a   # 0x2d08
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2d0c
        SHLI             R1, R1, 16   # 0x2d10
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2d14
        SHRI             R4, R3, 16   # 0x2d18
        C_OR             R1, R4   # 0x2d1c
        C_AND            R3, R14   # 0x2d1e
        C_ADD            R2, R3   # 0x2d20
        C_SHRI           R0, 8   # 0x2d22
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2d24
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2d28
        C_BRA            L2d88   # 0x2d2c
L2d2e:  LD_LOCAL         R4, 120   # 0x2d2e
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2d32
        C_ADDI           R3, 1   # 0x2d36
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2d38
        C_MOV            R4, R1   # 0x2d3c
L2d3e:  ADDI             R3, R4, 1   # 0x2d3e
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2d42
        SETP_LT_NP       P0, R0, R15, R4   # 0x2d46
        BRA_PRED         0, L2d96   # 0x2d4a
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2d4e
        SHLI             R4, R4, 16   # 0x2d52
        LD_LOCAL         R15, 104   # 0x2d56
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2d5a
        SHRI             R6, R5, 16   # 0x2d5e
        C_OR             R4, R6   # 0x2d62
        LD_LOCAL         R6, 108   # 0x2d64
        C_AND            R5, R14   # 0x2d68
        C_ADD            R3, R5   # 0x2d6a
        C_MOV            R5, R15   # 0x2d6c
        C_SHRI           R2, 8   # 0x2d6e
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2d70
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2d74
        C_BRA            L2da8   # 0x2d78
L2d7a:  LD_LOCAL         R1, 120   # 0x2d7a
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2d7e
        C_ADDI           R0, 1   # 0x2d82
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2d84
L2d88:  LD_LOCAL         R1, 140   # 0x2d88
        ADDI             R0, R2, 1   # 0x2d8c
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2d90
        C_BRA            L2dfc   # 0x2d94
L2d96:  LD_LOCAL         R4, 120   # 0x2d96
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2d9a
        C_ADDI           R2, 1   # 0x2d9e
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2da0
        LD_LOCAL         R5, 104   # 0x2da4
L2da8:  ADDI             R2, R3, 1   # 0x2da8
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2dac
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2db0
        SHLI             R2, R2, 16   # 0x2db4
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2db8
        SHRI             R4, R3, 16   # 0x2dbc
        C_OR             R2, R4   # 0x2dc0
        ADDI48           R0, R0, 16396   # 0x2dc2
        C_AND            R3, R14   # 0x2dc8
        C_ADD            R3, R1   # 0x2dca
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2dcc
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 0   # 0x2dd0
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2dd4
        SHLI             R2, R2, 16   # 0x2dd8
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2ddc
        SHRI             R4, R3, 16   # 0x2de0
        C_OR             R2, R4   # 0x2de4
        C_AND            R3, R14   # 0x2de6
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2de8
        C_SHRI           R4, 8   # 0x2dec
        C_ADD            R3, R1   # 0x2dee
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 1   # 0x2df0
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2df4
        LD_LOCAL         R1, 140   # 0x2df8
L2dfc:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2dfc
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2e00
        LD_LOCAL         R0, 144   # 0x2e04
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2e08
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2e0c
        C_MOV            R1, R10   # 0x2e10
        C_MOV            R2, R9   # 0x2e12
        CALL             R14, 125389   # 0x2e14
        LD_LOCAL         R7, 124   # 0x2e18
        LD_LOCAL         R11, 136   # 0x2e1c
        LD_LOCAL         R10, 128   # 0x2e20
        LD_LOCAL         R9, 132   # 0x2e24
        MOVI             R13, 20   # 0x2e28
        MOVI             R14, 65535   # 0x2e2c
        MOVI             R15, 4094   # 0x2e30
        MOVI48           R8, 4294967295   # 0x2e34
        LD_LOCAL         R6, 108   # 0x2e3a
        LD_LOCAL         R5, 104   # 0x2e3e
        LD_LOCAL         R3, 112   # 0x2e42
L2e46:  MOVI             R0, 1   # 0x2e46
        SETP_LT_NP       P0, R0, R0, R3   # 0x2e4a
        BRA_PRED         0, L25a4   # 0x2e4e
L2e52:  LD_LOCAL         R7, 116   # 0x2e52
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2e56
        BRA_PRED         4, L2c5c   # 0x2e5a
        BRA              L1c36   # 0x2e5e
        MOVI             R15, 2   # 0x2e62
        LD_GLOBAL        R15, R15, 24   # 0x2e66
        SRD              R0, 3   # 0x2e6a
        C_ADD            R15, R0   # 0x2e6c
        ST_LOCAL         R14, 240   # 0x2e6e
        ST_LOCAL         R6, 244   # 0x2e72
        ST_LOCAL         R3, 192   # 0x2e76
        C_MOV            R7, R1   # 0x2e7a
        MOVI             R0, 7   # 0x2e7c
        LD_GLOBAL        R1, R15, 4   # 0x2e80
        ST_LOCAL         R1, 248   # 0x2e84
        MOVI             R1, 2   # 0x2e88
        LD_GLOBAL        R9, R1, 28   # 0x2e8c
        MOVI             R1, 24   # 0x2e90
        MOVI             R8, 0   # 0x2e94
        MOVI             R3, 519   # 0x2e98
L2e9c:  MADLO            R14, R0, R1, R2   # 0x2e9c
        ADDI             R6, R14, -168   # 0x2ea0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ea4
        ADDI             R6, R14, -144   # 0x2ea8
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eac
        ADDI             R6, R14, -120   # 0x2eb0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2eb4
        ADDI             R6, R14, -96   # 0x2eb8
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ebc
        ADDI             R6, R14, -72   # 0x2ec0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ec4
        ADDI             R6, R14, -48   # 0x2ec8
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ecc
        ADDI             R6, R14, -24   # 0x2ed0
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2ed4
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2ed8
        C_ADDI           R0, 8   # 0x2edc
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2ede
        BRA_PRED         4, L2e9c   # 0x2ee2
        ADDI48           R1, R2, 27316   # 0x2ee6
        MOVI             R0, 1   # 0x2eec
        ST_LOCAL         R1, 260   # 0x2ef0
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2ef4
        SHLI             R0, R4, 16   # 0x2ef8
        ADD              R1, R0, R5, R0   # 0x2efc
        ADDI48           R3, R2, 27352   # 0x2f00
        ST_LOCAL         R3, 232   # 0x2f06
        ST_GLOBAL_IDX    R1, R7, R3, 0, 0   # 0x2f0a
        OR               R3, R0, R5, R0   # 0x2f0e
        ANDN             R1, R3, R1, R0   # 0x2f12
        ST_LOCAL         R5, 252   # 0x2f16
        C_AND            R0, R5   # 0x2f1a
        C_OR             R0, R1   # 0x2f1c
        SHRI             R0, R0, 31   # 0x2f1e
        ST_LOCAL         R4, 256   # 0x2f22
        SHRI             R1, R4, 16   # 0x2f26
        C_ADD            R0, R1   # 0x2f2a
        ADDI48           R1, R2, 27356   # 0x2f2c
        ST_LOCAL         R1, 236   # 0x2f32
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f36
        ADDI48           R0, R2, 27360   # 0x2f3a
        MOVI             R4, 0   # 0x2f40
        ST_LOCAL         R0, 228   # 0x2f44
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f48
        ADDI48           R0, R2, 23172   # 0x2f4c
        ST_LOCAL         R0, 276   # 0x2f52
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f56
        ADDI48           R0, R2, 27324   # 0x2f5a
        ST_LOCAL         R0, 196   # 0x2f60
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f64
        ADDI48           R0, R2, 27320   # 0x2f68
        ST_LOCAL         R0, 268   # 0x2f6e
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f72
        ADDI48           R0, R2, 27272   # 0x2f76
        ST_LOCAL         R0, 264   # 0x2f7c
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f80
        ADDI48           R0, R2, 27276   # 0x2f84
        ST_LOCAL         R0, 272   # 0x2f8a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f8e
        ADDI48           R0, R2, 27280   # 0x2f92
        ST_LOCAL         R0, 216   # 0x2f98
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2f9c
        ADDI48           R0, R2, 27284   # 0x2fa0
        ST_LOCAL         R0, 208   # 0x2fa6
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2faa
        ADDI48           R0, R2, 27288   # 0x2fae
        ST_LOCAL         R0, 212   # 0x2fb4
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fb8
        MOVI             R0, 105   # 0x2fbc
        MOVI             R10, 32   # 0x2fc0
        MOVI             R11, 128   # 0x2fc4
        MOVI48           R12, 1090652232   # 0x2fc8
        MOVI             R3, 0   # 0x2fce
        ST_LOCAL         R7, 172   # 0x2fd2
        ST_LOCAL         R2, 176   # 0x2fd6
        ST_LOCAL         R9, 188   # 0x2fda
        C_BRA            L304a   # 0x2fde
L2fe0:  LD_LOCAL         R1, 172   # 0x2fe0
        C_MOV            R3, R9   # 0x2fe4
        C_MOV            R5, R13   # 0x2fe6
        ST_LOCAL         R4, 184   # 0x2fe8
        CALL             R14, 124936   # 0x2fec
        MOVI             R15, 2   # 0x2ff0
        LD_GLOBAL        R15, R15, 24   # 0x2ff4
        SRD              R3, 3   # 0x2ff8
        C_ADD            R15, R3   # 0x2ffa
        MOVI48           R12, 1090652232   # 0x2ffc
        MOVI             R11, 128   # 0x3002
        MOVI             R10, 32   # 0x3006
        LD_LOCAL         R9, 188   # 0x300a
        LD_LOCAL         R2, 176   # 0x300e
        LD_LOCAL         R7, 172   # 0x3012
        MOVI             R0, 24   # 0x3016
        MADLO            R0, R1, R0, R2   # 0x301a
        LD_LOCAL         R3, 180   # 0x301e
        ADDI             R1, R3, 3   # 0x3022
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x3026
        MOVI             R1, 2   # 0x302a
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x302e
        LD_LOCAL         R0, 184   # 0x3032
        C_ADD            R0, R13   # 0x3036
        C_ADDI           R3, 1   # 0x3038
        ADDI             R4, R0, 1   # 0x303a
        SZ_GLOBAL_LD_U8  R0, R9, R4, 0, 0   # 0x303e
        SETP_EQ_NPI      P0, R0, R4, 40   # 0x3042
        BRA_PRED         0, L30b8   # 0x3046
L304a:  ST_LOCAL         R3, 180   # 0x304a
        MOVI48           R6, 2166136261   # 0x304e
        ANDI             R1, R0, 255   # 0x3054
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x3058
        MOVI             R13, 0   # 0x305c
        MOVI48           R7, 16777619   # 0x3060
        BRA_PRED         0, L2fe0   # 0x3066
        ADDI             R1, R4, 1   # 0x306a
L306e:  ADD              R14, R1, R13, R0   # 0x306e
        SUB              R3, R10, R14, R0   # 0x3072
        SHL              R3, R11, R3, R0   # 0x3076
        SHR              R5, R12, R14, R0   # 0x307a
        C_OR             R3, R5   # 0x307e
        ADDI             R5, R14, -32   # 0x3080
        SHR              R8, R11, R5, R0   # 0x3084
        SETP_LT_U_NPI    P0, R0, R14, 32   # 0x3088
        MOV_P            R8, 0, R3, R0, R0   # 0x308c
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x3090
        MOV_P            R8, 0, R12, R0, R0   # 0x3094
        SZ_GLOBAL_LD_U8  R3, R9, R14, 0, 0   # 0x3098
        ANDI             R0, R0, 255   # 0x309c
        C_XOR            R0, R6   # 0x30a0
        MUL_LO           R6, R0, R7, R0   # 0x30a2
        C_ADDI           R13, 1   # 0x30a6
        ANDI             R0, R8, 1   # 0x30a8
        SETP_NE_NPI      P0, R0, R0, 0   # 0x30ac
        C_MOV            R0, R3   # 0x30b0
        BRA_PRED         4, L306e   # 0x30b2
        C_BRA            L2fe0   # 0x30b6
L30b8:  MOVI             R0, 2   # 0x30b8
        LD_GLOBAL        R0, R0, 28   # 0x30bc
        LD_LOCAL         R1, 192   # 0x30c0
        C_SHLI           R1, 2   # 0x30c4
        ADDI48           R1, R1, 18604   # 0x30c6
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x30cc
        ADDI48           R1, R2, 27344   # 0x30d0
        MOVI             R3, 0   # 0x30d6
        ST_GLOBAL_IDX    R3, R7, R1, 0, 0   # 0x30da
        ADDI             R0, R0, 41   # 0x30de
        SHLI             R1, R9, 16   # 0x30e2
        ADD              R4, R1, R0, R0   # 0x30e6
        ADDI48           R3, R2, 27304   # 0x30ea
        ST_GLOBAL_IDX    R4, R7, R3, 0, 0   # 0x30f0
        OR               R3, R1, R0, R0   # 0x30f4
        C_ANDN           R3, R4   # 0x30f8
        C_AND            R0, R1   # 0x30fa
        C_OR             R0, R3   # 0x30fc
        SHRI             R1, R9, 16   # 0x30fe
        SHRI             R0, R0, 31   # 0x3102
        C_ADD            R0, R1   # 0x3106
        ADDI48           R1, R2, 27308   # 0x3108
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x310e
        C_MOV            R1, R7   # 0x3112
        CALL             R14, 125005   # 0x3114
        MOVI             R15, 2   # 0x3118
        LD_GLOBAL        R15, R15, 24   # 0x311c
        SRD              R3, 3   # 0x3120
        C_ADD            R15, R3   # 0x3122
        LD_LOCAL         R0, 176   # 0x3124
        ADDI48           R1, R0, 27340   # 0x3128
        LD_LOCAL         R0, 172   # 0x312e
        ST_LOCAL         R1, 184   # 0x3132
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3136
        LD_LOCAL         R1, 176   # 0x313a
        ADDI48           R2, R1, 27332   # 0x313e
        LD_LOCAL         R1, 172   # 0x3144
        ST_LOCAL         R2, 192   # 0x3148
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x314c
        LD_LOCAL         R0, 176   # 0x3150
        ADDI48           R1, R0, 27336   # 0x3154
        LD_LOCAL         R0, 172   # 0x315a
        ST_LOCAL         R1, 188   # 0x315e
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3162
        LD_LOCAL         R1, 176   # 0x3166
        ADDI48           R2, R1, 27328   # 0x316a
        ST_LOCAL         R2, 180   # 0x3170
        LD_LOCAL         R1, 172   # 0x3174
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3178
        LD_LOCAL         R1, 172   # 0x317c
        LD_LOCAL         R2, 176   # 0x3180
        CALL             R14, 124949   # 0x3184
        MOVI             R15, 2   # 0x3188
        LD_GLOBAL        R15, R15, 24   # 0x318c
        SRD              R3, 3   # 0x3190
        C_ADD            R15, R3   # 0x3192
        LD_LOCAL         R5, 180   # 0x3194
        LD_LOCAL         R6, 176   # 0x3198
        LD_LOCAL         R14, 172   # 0x319c
        C_BRA            L31b6   # 0x31a0
L31a2:  LD_LOCAL         R0, 208   # 0x31a2
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x31a6
L31aa:  LD_LOCAL         R0, 212   # 0x31aa
        MOVI             R1, 0   # 0x31ae
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x31b2
L31b6:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31b6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x31ba
        BRA_PRED         0, L3842   # 0x31be
        LD_LOCAL         R1, 196   # 0x31c2
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x31c6
        SETP_NE_NPI      P0, R0, R1, 0   # 0x31ca
        BRA_PRED         0, L3842   # 0x31ce
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x31d2
        BRA_PRED         4, L322a   # 0x31d6
        LD_LOCAL         R0, 184   # 0x31da
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31de
        LD_LOCAL         R1, 192   # 0x31e2
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x31e6
        LD_LOCAL         R0, 188   # 0x31ea
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x31ee
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x31f2
        C_MOV            R1, R14   # 0x31f6
        C_MOV            R2, R6   # 0x31f8
        CALL             R14, 124890   # 0x31fa
        MOVI             R15, 2   # 0x31fe
        LD_GLOBAL        R15, R15, 24   # 0x3202
        SRD              R3, 3   # 0x3206
        C_ADD            R15, R3   # 0x3208
        LD_LOCAL         R5, 180   # 0x320a
        LD_LOCAL         R4, 192   # 0x320e
        LD_LOCAL         R6, 176   # 0x3212
        LD_LOCAL         R14, 172   # 0x3216
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x321a
        SETP_NE_NPI      P0, R0, R0, 2   # 0x321e
        BRA_PRED         4, L3242   # 0x3222
        BRA              L3834   # 0x3226
L322a:  LD_LOCAL         R1, 196   # 0x322a
        MOVI             R2, 1   # 0x322e
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3232
        LD_LOCAL         R4, 192   # 0x3236
        SETP_NE_NPI      P0, R0, R0, 2   # 0x323a
        BRA_PRED         0, L3834   # 0x323e
L3242:  LD_GLOBAL_IDX    R1, R14, R4, 0, 0   # 0x3242
        MOVI             R0, 24   # 0x3246
        MADLO            R0, R1, R0, R6   # 0x324a
        LD_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x324e
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x3252
        BRA_PRED         0, L3278   # 0x3256
        SETP_NE_NPI      P0, R0, R2, 3   # 0x325a
        BRA_PRED         0, L3834   # 0x325e
        LD_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x3262
        SHLI             R0, R7, 2   # 0x3266
        C_ADD            R0, R6   # 0x326a
        ADDI48           R0, R0, 20612   # 0x326c
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3272
        C_BRA            L32d0   # 0x3276
L3278:  LD_LOCAL         R2, 216   # 0x3278
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x327c
        MOVI             R2, 63   # 0x3280
        SETP_LT_NP       P0, R0, R2, R7   # 0x3284
        BRA_PRED         0, L3834   # 0x3288
        ADDI             R2, R7, 1   # 0x328c
        LD_LOCAL         R3, 216   # 0x3290
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x3294
        MOVI             R2, 3   # 0x3298
        ST_GLOBAL_IDX    R2, R14, R0, 0, 12   # 0x329c
        ST_GLOBAL_IDX    R7, R14, R0, 0, 16   # 0x32a0
        SHLI             R0, R7, 2   # 0x32a4
        ADD              R2, R6, R0, R0   # 0x32a8
        ADDI48           R0, R2, 20356   # 0x32ac
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x32b2
        ADDI48           R1, R2, 20612   # 0x32b6
        MOVI48           R0, 4294967295   # 0x32bc
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32c2
        ADDI48           R1, R2, 20868   # 0x32c6
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x32cc
L32d0:  MOVI48           R1, 4294967295   # 0x32d0
        SETP_LT_NP       P0, R0, R1, R0   # 0x32d6
        BRA_PRED         0, L3834   # 0x32da
        ST_LOCAL         R7, 220   # 0x32de
        LD_LOCAL         R0, 184   # 0x32e2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32e6
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32ea
        LD_LOCAL         R0, 188   # 0x32ee
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32f2
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x32f6
        C_MOV            R1, R14   # 0x32fa
        C_MOV            R2, R6   # 0x32fc
        CALL             R14, 124760   # 0x32fe
        MOVI             R15, 2   # 0x3302
        LD_GLOBAL        R15, R15, 24   # 0x3306
        SRD              R3, 3   # 0x330a
        C_ADD            R15, R3   # 0x330c
        LD_LOCAL         R10, 180   # 0x330e
        LD_LOCAL         R14, 172   # 0x3312
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3316
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x331a
        BRA_PRED         4, L3362   # 0x331e
        LD_LOCAL         R0, 184   # 0x3322
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3326
        LD_LOCAL         R1, 192   # 0x332a
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x332e
        LD_LOCAL         R0, 188   # 0x3332
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3336
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x333a
        C_MOV            R1, R14   # 0x333e
        LD_LOCAL         R2, 176   # 0x3340
        CALL             R14, 124725   # 0x3344
        MOVI             R15, 2   # 0x3348
        LD_GLOBAL        R15, R15, 24   # 0x334c
        SRD              R3, 3   # 0x3350
        C_ADD            R15, R3   # 0x3352
        LD_LOCAL         R10, 180   # 0x3354
        LD_LOCAL         R14, 172   # 0x3358
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x335c
        C_BRA            L3370   # 0x3360
L3362:  LD_LOCAL         R2, 196   # 0x3362
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3366
        C_ADDI           R1, 1   # 0x336a
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x336c
L3370:  LD_LOCAL         R1, 212   # 0x3370
        MOVI             R2, 1   # 0x3374
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x3378
        LD_LOCAL         R6, 176   # 0x337c
        ADDI48           R2, R6, 27296   # 0x3380
        MOVI             R1, 0   # 0x3386
        ST_LOCAL         R2, 200   # 0x338a
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x338e
        ADDI48           R2, R6, 27292   # 0x3392
        ST_LOCAL         R2, 204   # 0x3398
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x339c
        LD_LOCAL         R1, 208   # 0x33a0
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x33a4
        ST_LOCAL         R1, 224   # 0x33a8
        SETP_NE_NPI      P0, R0, R0, 3   # 0x33ac
        LD_LOCAL         R1, 184   # 0x33b0
        LD_LOCAL         R3, 192   # 0x33b4
        LD_LOCAL         R2, 188   # 0x33b8
        BRA_PRED         0, L358a   # 0x33bc
L33c0:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x33c0
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x33c4
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33c8
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33cc
        C_MOV            R1, R14   # 0x33d0
        C_MOV            R2, R6   # 0x33d2
        CALL             R14, 124653   # 0x33d4
        MOVI             R15, 2   # 0x33d8
        LD_GLOBAL        R15, R15, 24   # 0x33dc
        SRD              R3, 3   # 0x33e0
        C_ADD            R15, R3   # 0x33e2
        LD_LOCAL         R10, 180   # 0x33e4
        LD_LOCAL         R14, 172   # 0x33e8
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33ec
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x33f0
        BRA_PRED         4, L35cc   # 0x33f4
        LD_LOCAL         R2, 204   # 0x33f8
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x33fc
        ADDI             R1, R0, 1   # 0x3400
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3404
        LD_LOCAL         R9, 192   # 0x3408
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x340c
        MOVI             R2, 24   # 0x3410
        LD_LOCAL         R6, 176   # 0x3414
        MADLO            R7, R3, R2, R6   # 0x3418
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x341c
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x3420
        C_MOV            R2, R6   # 0x3424
        BRA_PRED         0, L345a   # 0x3426
        SETP_NE_NPI      P0, R0, R4, 4   # 0x342a
        BRA_PRED         0, L3446   # 0x342e
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x3432
        LD_LOCAL         R6, 212   # 0x3436
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x343a
        SETP_NE_NP       P0, R0, R5, R6   # 0x343e
        BRA_PRED         4, L345a   # 0x3442
L3446:  LD_LOCAL         R5, 208   # 0x3446
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x344a
        MOVI             R6, 256   # 0x344e
        SETP_LT_NP       P0, R0, R5, R6   # 0x3452
        BRA_PRED         0, L346a   # 0x3456
L345a:  LD_LOCAL         R3, 196   # 0x345a
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x345e
        C_ADDI           R4, 1   # 0x3462
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3464
        C_BRA            L34c2   # 0x3468
L346a:  ADDI             R6, R5, 1   # 0x346a
        LD_LOCAL         R8, 208   # 0x346e
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x3472
        C_SHLI           R5, 4   # 0x3476
        C_ADD            R5, R2   # 0x3478
        ADDI48           R6, R5, 12292   # 0x347a
        ST_GLOBAL_IDX    R4, R14, R6, 0, 0   # 0x3480
        ADDI48           R4, R5, 12288   # 0x3484
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x348a
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x348e
        ADDI48           R4, R5, 12296   # 0x3492
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3498
        ADDI48           R3, R5, 12300   # 0x349c
        LD_GLOBAL_IDX    R4, R14, R7, 0, 20   # 0x34a2
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x34a6
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x34aa
        MOVI             R3, 4   # 0x34ae
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x34b2
        LD_LOCAL         R3, 212   # 0x34b6
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x34ba
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x34be
L34c2:  LD_LOCAL         R3, 200   # 0x34c2
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x34c6
        SETP_LT_NP       P0, R0, R0, R3   # 0x34ca
        LD_LOCAL         R4, 188   # 0x34ce
        BRA_PRED         0, L34de   # 0x34d2
        LD_LOCAL         R3, 200   # 0x34d6
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x34da
L34de:  MOVI             R1, 255   # 0x34de
        SETP_LT_NP       P0, R0, R0, R1   # 0x34e2
        LD_LOCAL         R3, 184   # 0x34e6
        BRA_PRED         0, L34fc   # 0x34ea
        LD_LOCAL         R1, 196   # 0x34ee
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34f2
        C_ADDI           R0, 1   # 0x34f6
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x34f8
L34fc:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x34fc
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x3500
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x3504
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3508
        C_MOV            R1, R14   # 0x350c
        CALL             R14, 124496   # 0x350e
        MOVI             R15, 2   # 0x3512
        LD_GLOBAL        R15, R15, 24   # 0x3516
        SRD              R3, 3   # 0x351a
        C_ADD            R15, R3   # 0x351c
        LD_LOCAL         R4, 188   # 0x351e
        LD_LOCAL         R10, 180   # 0x3522
        LD_LOCAL         R3, 192   # 0x3526
        LD_LOCAL         R6, 176   # 0x352a
        LD_LOCAL         R14, 172   # 0x352e
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3532
        SETP_NE_NPI      P0, R0, R0, 14   # 0x3536
        LD_LOCAL         R1, 184   # 0x353a
        BRA_PRED         0, L358a   # 0x353e
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3542
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3546
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x354a
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x354e
        C_MOV            R1, R14   # 0x3552
        C_MOV            R2, R6   # 0x3554
        CALL             R14, 124460   # 0x3556
        MOVI             R15, 2   # 0x355a
        LD_GLOBAL        R15, R15, 24   # 0x355e
        SRD              R3, 3   # 0x3562
        C_ADD            R15, R3   # 0x3564
        LD_LOCAL         R2, 188   # 0x3566
        LD_LOCAL         R10, 180   # 0x356a
        LD_LOCAL         R3, 192   # 0x356e
        LD_LOCAL         R6, 176   # 0x3572
        LD_LOCAL         R14, 172   # 0x3576
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x357a
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x357e
        LD_LOCAL         R1, 184   # 0x3582
        BRA_PRED         0, L33c0   # 0x3586
L358a:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x358a
        BRA_PRED         4, L35ea   # 0x358e
L3592:  LD_LOCAL         R0, 188   # 0x3592
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3596
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x359a
        LD_LOCAL         R0, 184   # 0x359e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x35a2
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x35a6
        C_MOV            R1, R14   # 0x35aa
        C_MOV            R2, R6   # 0x35ac
        CALL             R14, 124416   # 0x35ae
        MOVI             R15, 2   # 0x35b2
        LD_GLOBAL        R15, R15, 24   # 0x35b6
        SRD              R3, 3   # 0x35ba
        C_ADD            R15, R3   # 0x35bc
        LD_LOCAL         R10, 180   # 0x35be
        LD_LOCAL         R6, 176   # 0x35c2
        LD_LOCAL         R14, 172   # 0x35c6
        C_BRA            L35f8   # 0x35ca
L35cc:  LD_LOCAL         R2, 196   # 0x35cc
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x35d0
        C_ADDI           R1, 1   # 0x35d4
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x35d6
        LD_LOCAL         R6, 176   # 0x35da
        LD_LOCAL         R3, 192   # 0x35de
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x35e2
        BRA_PRED         0, L3592   # 0x35e6
L35ea:  LD_LOCAL         R1, 196   # 0x35ea
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35ee
        C_ADDI           R0, 1   # 0x35f2
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35f4
L35f8:  LD_LOCAL         R5, 228   # 0x35f8
        LD_LOCAL         R7, 232   # 0x35fc
        LD_LOCAL         R8, 236   # 0x3600
        MOVI             R9, 65535   # 0x3604
        LD_LOCAL         R0, 220   # 0x3608
        C_SHLI           R0, 2   # 0x360c
        C_ADD            R0, R6   # 0x360e
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3610
        ADDI48           R2, R0, 20612   # 0x3614
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x361a
        LD_LOCAL         R1, 204   # 0x361e
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3622
        ADDI48           R0, R0, 20868   # 0x3626
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x362c
        LD_GLOBAL_IDX    R3, R14, R5, 0, 0   # 0x3630
        MOVI             R0, 4093   # 0x3634
        SETP_LT_NP       P0, R0, R0, R3   # 0x3638
        BRA_PRED         0, L3834   # 0x363c
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x3640
        SHLI             R0, R0, 16   # 0x3644
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x3648
        SHRI             R2, R1, 16   # 0x364c
        C_OR             R0, R2   # 0x3650
        C_AND            R1, R9   # 0x3652
        C_ADD            R1, R3   # 0x3654
        MOVI             R2, 12   # 0x3656
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x365a
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x365e
        ADDI             R0, R1, 1   # 0x3662
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3666
        MOVI             R2, 4094   # 0x366a
        SETP_LT_NP       P0, R0, R2, R1   # 0x366e
        BRA_PRED         0, L369e   # 0x3672
        LD_GLOBAL_IDX    R1, R14, R8, 0, 0   # 0x3676
        SHLI             R1, R1, 16   # 0x367a
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x367e
        SHRI             R4, R2, 16   # 0x3682
        C_OR             R1, R4   # 0x3686
        C_AND            R2, R9   # 0x3688
        C_ADD            R0, R2   # 0x368a
        LD_LOCAL         R2, 204   # 0x368c
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3690
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x3694
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3698
        C_BRA            L36ac   # 0x369c
L369e:  LD_LOCAL         R2, 196   # 0x369e
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x36a2
        C_ADDI           R1, 1   # 0x36a6
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x36a8
L36ac:  ADDI             R1, R0, 1   # 0x36ac
        ST_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36b0
        MOVI             R2, 4094   # 0x36b4
        SETP_LT_NP       P0, R0, R2, R0   # 0x36b8
        BRA_PRED         0, L36e4   # 0x36bc
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x36c0
        SHLI             R0, R0, 16   # 0x36c4
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x36c8
        SHRI             R4, R2, 16   # 0x36cc
        C_OR             R0, R4   # 0x36d0
        C_AND            R2, R9   # 0x36d2
        C_ADD            R1, R2   # 0x36d4
        MOVI             R2, 0   # 0x36d6
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x36da
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36de
        C_BRA            L36f2   # 0x36e2
L36e4:  LD_LOCAL         R2, 196   # 0x36e4
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36e8
        C_ADDI           R0, 1   # 0x36ec
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x36ee
L36f2:  ADDI             R0, R1, 1   # 0x36f2
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x36f6
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x36fa
        SETP_NE_NPI      P0, R0, R0, 12   # 0x36fe
        BRA_PRED         0, L3834   # 0x3702
        LD_LOCAL         R0, 212   # 0x3706
        MOVI             R1, 1   # 0x370a
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x370e
        C_MOV            R1, R14   # 0x3712
        C_MOV            R2, R6   # 0x3714
        CALL             R14, 127519   # 0x3716
        MOVI             R15, 2   # 0x371a
        LD_GLOBAL        R15, R15, 24   # 0x371e
        SRD              R3, 3   # 0x3722
        C_ADD            R15, R3   # 0x3724
        LD_LOCAL         R5, 180   # 0x3726
        LD_LOCAL         R6, 176   # 0x372a
        LD_LOCAL         R14, 172   # 0x372e
        LD_LOCAL         R0, 208   # 0x3732
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3736
        LD_LOCAL         R8, 224   # 0x373a
        SETP_LE_NP       P0, R0, R1, R8   # 0x373e
        MOVI             R7, 24   # 0x3742
        BRA_PRED         0, L31aa   # 0x3746
        SUB              R0, R1, R8, R0   # 0x374a
        C_ANDI           R0, 1   # 0x374e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3750
        C_MOV            R0, R1   # 0x3754
        BRA_PRED         4, L379c   # 0x3756
        ADDI             R0, R1, -1   # 0x375a
        SHLI             R2, R0, 4   # 0x375e
        C_ADD            R2, R6   # 0x3762
        ADDI48           R3, R2, 12288   # 0x3764
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x376a
        MADLO            R3, R3, R7, R6   # 0x376e
        ADDI48           R4, R2, 12292   # 0x3772
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3778
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x377c
        ADDI48           R4, R2, 12296   # 0x3780
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3786
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x378a
        ADDI48           R2, R2, 12300   # 0x378e
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3794
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x3798
L379c:  ADDI             R2, R8, 1   # 0x379c
        SETP_EQ_NP       P0, R0, R1, R2   # 0x37a0
        BRA_PRED         0, L31a2   # 0x37a4
L37a8:  SHLI             R1, R0, 4   # 0x37a8
        C_ADD            R1, R6   # 0x37ac
        ADDI48           R2, R1, 12272   # 0x37ae
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37b4
        MADLO            R2, R2, R7, R6   # 0x37b8
        ADDI48           R3, R1, 12276   # 0x37bc
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37c2
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x37c6
        ADDI48           R3, R1, 12280   # 0x37ca
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37d0
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x37d4
        ADDI48           R1, R1, 12284   # 0x37d8
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x37de
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x37e2
        ADDI             R0, R0, -2   # 0x37e6
        SHLI             R1, R0, 4   # 0x37ea
        C_ADD            R1, R6   # 0x37ee
        ADDI48           R2, R1, 12288   # 0x37f0
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x37f6
        MADLO            R2, R2, R7, R6   # 0x37fa
        ADDI48           R3, R1, 12292   # 0x37fe
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3804
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x3808
        ADDI48           R3, R1, 12296   # 0x380c
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3812
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x3816
        ADDI48           R1, R1, 12300   # 0x381a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3820
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x3824
        SETP_LT_NP       P0, R0, R8, R0   # 0x3828
        BRA_PRED         0, L37a8   # 0x382c
        BRA              L31a2   # 0x3830
L3834:  LD_LOCAL         R1, 196   # 0x3834
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3838
        C_ADDI           R0, 1   # 0x383c
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x383e
L3842:  LD_LOCAL         R0, 276   # 0x3842
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3846
        SETP_LT_NPI      P0, R0, R0, 1   # 0x384a
        LD_LOCAL         R8, 252   # 0x384e
        LD_LOCAL         R9, 256   # 0x3852
        BRA_PRED         0, L38da   # 0x3856
        MOVI             R1, 0   # 0x385a
        MOVI             R2, 4094   # 0x385e
        C_BRA            L387c   # 0x3862
L3864:  LD_LOCAL         R4, 196   # 0x3864
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x3868
        C_ADDI           R3, 1   # 0x386c
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x386e
L3872:  C_ADDI           R1, 1   # 0x3872
        SETP_NE_NP       P0, R0, R0, R1   # 0x3874
        BRA_PRED         4, L38da   # 0x3878
L387c:  SHLI             R3, R1, 2   # 0x387c
        C_ADD            R3, R6   # 0x3880
        ADDI48           R3, R3, 21124   # 0x3882
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3888
        SETP_LT_NP       P0, R0, R2, R3   # 0x388c
        BRA_PRED         0, L38da   # 0x3890
        ADD              R4, R8, R3, R0   # 0x3894
        SZ_GLOBAL_LD_U8  R3, R9, R4, 0, 1   # 0x3898
        SZ_GLOBAL_LD_U8  R4, R9, R4, 0, 0   # 0x389c
        LD_LOCAL         R5, 216   # 0x38a0
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x38a4
        SETP_LE_NP       P0, R0, R5, R4   # 0x38a8
        BRA_PRED         0, L3864   # 0x38ac
        C_SHLI           R4, 2   # 0x38b0
        C_ADD            R4, R6   # 0x38b2
        ADDI48           R5, R4, 20612   # 0x38b4
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x38ba
        SETP_LT_NPI      P0, R0, R5, 0   # 0x38be
        BRA_PRED         0, L3864   # 0x38c2
        ADDI48           R4, R4, 20868   # 0x38c6
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x38cc
        SETP_EQ_NP       P0, R0, R4, R3   # 0x38d0
        BRA_PRED         4, L3864   # 0x38d4
        C_BRA            L3872   # 0x38d8
L38da:  LD_LOCAL         R0, 228   # 0x38da
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38de
        MOVI             R2, 4096   # 0x38e2
        SETP_LT_NP       P0, R0, R0, R2   # 0x38e6
        MOV_P            R2, 0, R0, R0, R0   # 0x38ea
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38ee
        BRA_PRED         0, L390e   # 0x38f2
        ANDI             R1, R2, 3   # 0x38f6
        SETP_LT_NPI      P0, R0, R0, 4   # 0x38fa
        BRA_PRED         4, L3916   # 0x38fe
        MOVI48           R3, 2166136261   # 0x3902
        MOVI             R2, 0   # 0x3908
        C_BRA            L3966   # 0x390c
L390e:  MOVI48           R3, 2166136261   # 0x390e
        C_BRA            L398e   # 0x3914
L3916:  MOVI             R3, 8188   # 0x3916
        AND              R4, R2, R3, R0   # 0x391a
        MOVI48           R3, 2166136261   # 0x391e
        MOVI             R2, 0   # 0x3924
        MOVI48           R5, 16777619   # 0x3928
L392e:  ADD              R6, R2, R8, R0   # 0x392e
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x3932
        C_XOR            R3, R7   # 0x3936
        ADDI             R7, R6, 1   # 0x3938
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x393c
        C_MUL_LO         R3, R5   # 0x3940
        C_XOR            R3, R7   # 0x3942
        C_MUL_LO         R3, R5   # 0x3944
        ADDI             R7, R6, 2   # 0x3946
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x394a
        C_XOR            R3, R7   # 0x394e
        C_ADDI           R6, 3   # 0x3950
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x3952
        C_MUL_LO         R3, R5   # 0x3956
        C_XOR            R3, R6   # 0x3958
        C_MUL_LO         R3, R5   # 0x395a
        C_ADDI           R2, 4   # 0x395c
        SETP_EQ_NP       P0, R0, R4, R2   # 0x395e
        BRA_PRED         4, L392e   # 0x3962
L3966:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x3966
        BRA_PRED         0, L398e   # 0x396a
        MOVI48           R4, 16777619   # 0x396e
L3974:  ADD              R5, R8, R2, R0   # 0x3974
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x3978
        C_XOR            R3, R5   # 0x397c
        C_MUL_LO         R3, R4   # 0x397e
        C_ADDI           R2, 1   # 0x3980
        ADDI             R1, R1, -1   # 0x3982
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3986
        BRA_PRED         0, L3974   # 0x398a
L398e:  LD_LOCAL         R1, 244   # 0x398e
        LD_LOCAL         R2, 248   # 0x3992
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3996
        LD_LOCAL         R0, 268   # 0x399a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x399e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x39a2
        LD_LOCAL         R0, 272   # 0x39a6
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39aa
        ST_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x39ae
        LD_LOCAL         R0, 196   # 0x39b2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39b6
        ST_GLOBAL_IDX    R3, R1, R2, 0, 16   # 0x39ba
        ST_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x39be
        LD_LOCAL         R0, 216   # 0x39c2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39c6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x39ca
        LD_LOCAL         R0, 260   # 0x39ce
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39d2
        ST_GLOBAL_IDX    R0, R1, R2, 0, 24   # 0x39d6
        LD_LOCAL         R0, 264   # 0x39da
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x39de
        ST_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x39e2
        LD_LOCAL         R14, 240   # 0x39e6
        C_RET            224   # 0x39ea
        MOVI             R15, 2   # 0x39ec
        LD_GLOBAL        R15, R15, 24   # 0x39f0
        SRD              R14, 3   # 0x39f4
        C_ADD            R15, R14   # 0x39f6
        SRD              R8, 0   # 0x39f8
        SHLI             R0, R8, 15   # 0x39fa
        MOVI             R5, 2   # 0x39fe
        LD_GLOBAL        R2, R5, 52   # 0x3a02
        LD_GLOBAL        R1, R5, 48   # 0x3a06
        LD_GLOBAL        R9, R5, 44   # 0x3a0a
        LD_GLOBAL        R6, R5, 40   # 0x3a0e
        LD_GLOBAL        R3, R5, 36   # 0x3a12
        LD_GLOBAL        R4, R5, 32   # 0x3a16
        LD_GLOBAL        R11, R5, 56   # 0x3a1a
        MUL_LO           R5, R8, R11, R0   # 0x3a1e
        SHLI             R10, R5, 3   # 0x3a22
        ST_LOCAL         R5, 284   # 0x3a26
        SHLI             R5, R5, 12   # 0x3a2a
        SETP_LT_NPI      P0, R0, R11, 1   # 0x3a2e
        C_ADD            R2, R0   # 0x3a32
        C_ADD            R5, R3   # 0x3a34
        ST_LOCAL         R6, 280   # 0x3a36
        ST_LOCAL         R1, 288   # 0x3a3a
        ST_LOCAL         R4, 292   # 0x3a3e
        ST_LOCAL         R8, 324   # 0x3a42
        ST_LOCAL         R2, 296   # 0x3a46
        ST_LOCAL         R5, 320   # 0x3a4a
        ST_LOCAL         R9, 332   # 0x3a4e
        ST_LOCAL         R10, 336   # 0x3a52
        BRA_PRED         0, L3ab6   # 0x3a56
        SHLI             R0, R10, 2   # 0x3a5a
        C_ADD            R0, R9   # 0x3a5e
        ST_GLOBAL        R0, R15, 4   # 0x3a60
        SRAI             R0, R8, 31   # 0x3a64
        SHRI             R0, R0, 29   # 0x3a68
        C_ADD            R0, R8   # 0x3a6c
        ANDI             R0, R0, -8   # 0x3a6e
        SUB              R3, R8, R0, R0   # 0x3a72
        LD_LOCAL         R5, 320   # 0x3a76
        LD_LOCAL         R6, 280   # 0x3a7a
        ST_LOCAL         R11, 300   # 0x3a7e
        CALL             R14, 129518   # 0x3a82
        MOVI             R15, 2   # 0x3a86
        LD_GLOBAL        R15, R15, 24   # 0x3a8a
        SRD              R3, 3   # 0x3a8e
        C_ADD            R15, R3   # 0x3a90
        LD_LOCAL         R11, 300   # 0x3a92
        LD_LOCAL         R10, 336   # 0x3a96
        LD_LOCAL         R9, 332   # 0x3a9a
        LD_LOCAL         R5, 320   # 0x3a9e
        LD_LOCAL         R2, 296   # 0x3aa2
        LD_LOCAL         R8, 324   # 0x3aa6
        LD_LOCAL         R4, 292   # 0x3aaa
        LD_LOCAL         R1, 288   # 0x3aae
        LD_LOCAL         R6, 280   # 0x3ab2
L3ab6:  SETP_LT_NPI      P0, R0, R11, 2   # 0x3ab6
        BRA_PRED         0, L3c26   # 0x3aba
        MOVI             R7, 1   # 0x3abe
        ADDI             R0, R11, -1   # 0x3ac2
        ANDI             R3, R0, 1   # 0x3ac6
        ST_LOCAL         R3, 340   # 0x3aca
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x3ace
        BRA_PRED         0, L3bda   # 0x3ad2
        LD_LOCAL         R6, 284   # 0x3ad6
        C_SHLI           R6, 5   # 0x3ada
        LD_LOCAL         R3, 332   # 0x3adc
        C_ADD            R3, R6   # 0x3ae0
        MOVI             R9, 16   # 0x3ae2
        MOVI             R10, 0   # 0x3ae6
        ANDI             R0, R0, -2   # 0x3aea
        C_NEG            R0, R0   # 0x3aee
        ST_LOCAL         R0, 328   # 0x3af0
        ADDI             R3, R3, 64   # 0x3af4
L3af8:  ST_LOCAL         R3, 284   # 0x3af8
        ST_LOCAL         R10, 308   # 0x3afc
        ST_LOCAL         R9, 304   # 0x3b00
        ST_LOCAL         R7, 300   # 0x3b04
        ADDI             R0, R3, -32   # 0x3b08
        ST_GLOBAL        R0, R15, 4   # 0x3b0c
        ADD              R3, R8, R7, R0   # 0x3b10
        ST_LOCAL         R3, 316   # 0x3b14
        SRAI             R0, R3, 31   # 0x3b18
        SHRI             R0, R0, 29   # 0x3b1c
        C_ADD            R0, R3   # 0x3b20
        ANDI             R0, R0, -8   # 0x3b22
        C_SUB            R3, R0   # 0x3b26
        ADD              R0, R5, R10, R0   # 0x3b28
        ST_LOCAL         R0, 312   # 0x3b2c
        ADDI48           R5, R0, 4096   # 0x3b30
        LD_LOCAL         R6, 280   # 0x3b36
        CALL             R14, 129426   # 0x3b3a
        MOVI             R15, 2   # 0x3b3e
        LD_GLOBAL        R15, R15, 24   # 0x3b42
        SRD              R3, 3   # 0x3b46
        C_ADD            R15, R3   # 0x3b48
        LD_LOCAL         R0, 316   # 0x3b4a
        C_ADDI           R0, 1   # 0x3b4e
        SRAI             R1, R0, 31   # 0x3b50
        SHRI             R1, R1, 29   # 0x3b54
        C_ADD            R1, R0   # 0x3b58
        ANDI             R1, R1, -8   # 0x3b5a
        SUB              R3, R0, R1, R0   # 0x3b5e
        LD_LOCAL         R0, 312   # 0x3b62
        ADDI48           R5, R0, 8192   # 0x3b66
        LD_LOCAL         R0, 284   # 0x3b6c
        ST_GLOBAL        R0, R15, 4   # 0x3b70
        LD_LOCAL         R1, 288   # 0x3b74
        LD_LOCAL         R2, 296   # 0x3b78
        LD_LOCAL         R4, 292   # 0x3b7c
        LD_LOCAL         R6, 280   # 0x3b80
        CALL             R14, 129389   # 0x3b84
        MOVI             R15, 2   # 0x3b88
        LD_GLOBAL        R15, R15, 24   # 0x3b8c
        SRD              R3, 3   # 0x3b90
        C_ADD            R15, R3   # 0x3b92
        LD_LOCAL         R3, 284   # 0x3b94
        LD_LOCAL         R10, 308   # 0x3b98
        LD_LOCAL         R9, 304   # 0x3b9c
        LD_LOCAL         R7, 300   # 0x3ba0
        LD_LOCAL         R5, 320   # 0x3ba4
        LD_LOCAL         R2, 296   # 0x3ba8
        LD_LOCAL         R8, 324   # 0x3bac
        LD_LOCAL         R4, 292   # 0x3bb0
        LD_LOCAL         R1, 288   # 0x3bb4
        LD_LOCAL         R6, 280   # 0x3bb8
        ADDI48           R10, R10, 8192   # 0x3bbc
        ADDI             R9, R9, 16   # 0x3bc2
        ADDI             R3, R3, 64   # 0x3bc6
        C_ADDI           R7, 2   # 0x3bca
        LD_LOCAL         R0, 328   # 0x3bcc
        C_ADD            R0, R7   # 0x3bd0
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3bd2
        BRA_PRED         0, L3af8   # 0x3bd6
L3bda:  LD_LOCAL         R0, 340   # 0x3bda
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3bde
        LD_LOCAL         R0, 332   # 0x3be2
        LD_LOCAL         R3, 336   # 0x3be6
        BRA_PRED         0, L3c26   # 0x3bea
        C_SHLI           R3, 2   # 0x3bee
        C_ADD            R0, R3   # 0x3bf0
        SHLI             R3, R7, 5   # 0x3bf2
        C_ADD            R0, R3   # 0x3bf6
        ST_GLOBAL        R0, R15, 4   # 0x3bf8
        ADD              R0, R7, R8, R0   # 0x3bfc
        SRAI             R3, R0, 31   # 0x3c00
        SHRI             R3, R3, 29   # 0x3c04
        C_ADD            R3, R0   # 0x3c08
        ANDI             R3, R3, -8   # 0x3c0a
        SUB              R3, R0, R3, R0   # 0x3c0e
        C_SHLI           R7, 12   # 0x3c12
        C_ADD            R5, R7   # 0x3c14
        CALL             R14, 129316   # 0x3c16
        MOVI             R15, 2   # 0x3c1a
        LD_GLOBAL        R15, R15, 24   # 0x3c1e
        SRD              R3, 3   # 0x3c22
        C_ADD            R15, R3   # 0x3c24
L3c26:  C_EXIT           0   # 0x3c26

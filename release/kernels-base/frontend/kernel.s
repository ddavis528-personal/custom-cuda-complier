# frontend: test/frontend/kernel.cu, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;
# the kernel's entry is 0x3a6c.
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
        BRA_PRED         0, L0188   # 0x0130
        MOVI48           R15, 2147483646   # 0x0134
        C_AND            R5, R15   # 0x013a
L013c:  ADD              R15, R6, R4, R0   # 0x013c
        SZ_GLOBAL_LD_U8  R9, R3, R15, 0, 0   # 0x0140
        LD_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x0144
        ADDI             R11, R10, 1   # 0x0148
        ST_GLOBAL_IDX    R11, R0, R7, 0, 0   # 0x014c
        ADD              R10, R2, R10, R0   # 0x0150
        ADDI48           R10, R10, 23176   # 0x0154
        SZ_GLOBAL_ST_8   R9, R0, R10, 0, 0   # 0x015a
        C_ADDI           R15, 1   # 0x015e
        SZ_GLOBAL_LD_U8  R15, R3, R15, 0, 0   # 0x0160
        LD_GLOBAL_IDX    R9, R0, R7, 0, 0   # 0x0164
        ADDI             R10, R9, 1   # 0x0168
        ST_GLOBAL_IDX    R10, R0, R7, 0, 0   # 0x016c
        ADD              R9, R2, R9, R0   # 0x0170
        ADDI48           R9, R9, 23176   # 0x0174
        SZ_GLOBAL_ST_8   R15, R0, R9, 0, 0   # 0x017a
        C_ADDI           R6, 2   # 0x017e
        SETP_NE_NP       P0, R0, R5, R6   # 0x0180
        BRA_PRED         0, L013c   # 0x0184
L0188:  ADDI48           R15, R2, 27276   # 0x0188
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x018e
        BRA_PRED         0, L00e2   # 0x0192
        C_ADD            R4, R6   # 0x0196
        SZ_GLOBAL_LD_U8  R3, R3, R4, 0, 0   # 0x0198
        LD_GLOBAL_IDX    R4, R0, R7, 0, 0   # 0x019c
        ADDI             R5, R4, 1   # 0x01a0
        ST_GLOBAL_IDX    R5, R0, R7, 0, 0   # 0x01a4
        C_ADD            R2, R4   # 0x01a8
        ADDI48           R2, R2, 23176   # 0x01aa
        SZ_GLOBAL_ST_8   R3, R0, R2, 0, 0   # 0x01b0
        C_BRA            L00e2   # 0x01b4
        ADDI48           R0, R2, 27308   # 0x01b6
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x01bc
        SHLI             R0, R0, 16   # 0x01c0
        ADDI48           R3, R2, 27304   # 0x01c4
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x01ca
        SHRI             R3, R4, 16   # 0x01ce
        OR               R3, R0, R3, R0   # 0x01d2
        ADDI48           R8, R2, 27344   # 0x01d6
        LD_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x01dc
        MOVI             R0, 65535   # 0x01e0
        AND              R10, R4, R0, R0   # 0x01e4
        PMOV_IMM         P0, 0   # 0x01e8
        MOVI             R0, 12   # 0x01ee
        ADDI48           R4, R2, 27316   # 0x01f2
        PMOV_IMM         P1, 4294967295   # 0x01f8
        C_BRA            L021a   # 0x01fe
L0200:  POR              P2, 0, 0   # 0x0200
        BRA_PRED         2, L021a   # 0x0202
        C_BRA            L0280   # 0x0206
L0208:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x0208
        C_ADDI           R6, 1   # 0x020c
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x020e
L0212:  C_ADDI           R13, 1   # 0x0212
L0214:  POR              P2, 1, 1   # 0x0214
        BRA_PRED         6, L0280   # 0x0216
L021a:  ADD              R7, R10, R13, R0   # 0x021a
        SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 0   # 0x021e
        SETP_LT_NP       P2, R0, R0, R6   # 0x0222
        BRA_PRED         6, L0244   # 0x0226
        SETP_EQ_NPI      P2, R0, R6, 13   # 0x022a
        BRA_PRED         2, L0212   # 0x022e
        SETP_EQ_NPI      P2, R0, R6, 47   # 0x0232
        BRA_PRED         2, L0256   # 0x0236
        SETP_NE_NPI      P2, R0, R6, 32   # 0x023a
        BRA_PRED         6, L0212   # 0x023e
        C_BRA            L0200   # 0x0242
L0244:  SETP_EQ_NPI      P2, R0, R6, 9   # 0x0244
        BRA_PRED         2, L0212   # 0x0248
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x024c
        BRA_PRED         2, L0208   # 0x0250
        C_BRA            L0200   # 0x0254
L0256:  SZ_GLOBAL_LD_U8  R6, R3, R7, 0, 1   # 0x0256
        SETP_NE_NPI      P2, R0, R6, 47   # 0x025a
        BRA_PRED         2, L0200   # 0x025e
        C_ADDI           R13, 2   # 0x0262
L0264:  ADD              R6, R10, R13, R0   # 0x0264
        SZ_GLOBAL_LD_U8  R6, R3, R6, 0, 0   # 0x0268
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x026c
        BRA_PRED         2, L0214   # 0x0270
        SETP_EQ_NPI      P2, R0, R6, 10   # 0x0274
        BRA_PRED         2, L0214   # 0x0278
        C_ADDI           R13, 1   # 0x027c
        C_BRA            L0264   # 0x027e
L0280:  ADD              R4, R10, R13, R0   # 0x0280
        SZ_GLOBAL_LD_U8  R7, R3, R4, 0, 0   # 0x0284
        MOVI             R0, 0   # 0x0288
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x028c
        BRA_PRED         0, L0328   # 0x0290
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x0294
        BRA_PRED         0, L0330   # 0x0298
        SHLI             R6, R7, 24   # 0x029c
        SRAI             R6, R6, 24   # 0x02a0
        ORI              R15, R6, 32   # 0x02a4
        ADDI             R15, R15, -123   # 0x02a8
        SETP_LT_U_NPI    P0, R0, R15, -26   # 0x02ac
        BRA_PRED         4, L0330   # 0x02b0
        ADDI             R15, R6, -58   # 0x02b4
        SETP_LT_U_NPI    P0, R0, R15, -10   # 0x02b8
        BRA_PRED         4, L03e4   # 0x02bc
        ADDI             R4, R13, 1   # 0x02c0
        ADD              R5, R10, R4, R0   # 0x02c4
        SZ_GLOBAL_LD_U8  R5, R3, R5, 0, 0   # 0x02c8
        MOVI             R3, 46   # 0x02cc
        SETP_LT_NP       P0, R0, R3, R7   # 0x02d0
        MOVI             R3, 19   # 0x02d4
        BRA_PRED         4, L04ac   # 0x02d8
        MOVI             R6, 93   # 0x02dc
        SETP_LT_NP       P0, R0, R6, R7   # 0x02e0
        BRA_PRED         0, L04e4   # 0x02e4
        MOVI             R6, 59   # 0x02e8
        SETP_LT_NP       P0, R0, R6, R7   # 0x02ec
        BRA_PRED         4, L0564   # 0x02f0
        SETP_EQ_NPI      P0, R0, R7, 60   # 0x02f4
        BRA_PRED         0, L0600   # 0x02f8
        SETP_EQ_NPI      P0, R0, R7, 61   # 0x02fc
        BRA_PRED         0, L05d6   # 0x0300
        SETP_EQ_NPI      P0, R0, R7, 62   # 0x0304
        BRA_PRED         4, L061a   # 0x0308
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x030c
        BRA_PRED         0, L0658   # 0x0310
        MOVI             R3, 29   # 0x0314
        SETP_NE_NPI      P0, R0, R5, 62   # 0x0318
        BRA_PRED         0, L061a   # 0x031c
        MOVI             R3, 32   # 0x0320
        BRA              L065c   # 0x0324
L0328:  MOVI             R3, 0   # 0x0328
        BRA              L0482   # 0x032c
L0330:  ST_LOCAL         R8, 24   # 0x0330
        ST_LOCAL         R14, 20   # 0x0334
        MOVI48           R6, 2166136261   # 0x0338
        MOVI             R5, 0   # 0x033e
        MOVI48           R0, 16777619   # 0x0342
        MOVI48           R14, 4294967269   # 0x0348
        MOVI48           R15, 4294967285   # 0x034e
L0354:  ANDI             R7, R7, 255   # 0x0354
        C_XOR            R6, R7   # 0x0358
        C_MUL_LO         R6, R0   # 0x035a
        ADD              R7, R13, R5, R0   # 0x035c
        C_ADD            R7, R10   # 0x0360
        C_ADDI           R7, 1   # 0x0362
        SZ_GLOBAL_LD_U8  R7, R3, R7, 0, 0   # 0x0364
        C_ADDI           R5, 1   # 0x0368
        SETP_EQ_NPI      P0, R0, R7, 95   # 0x036a
        BRA_PRED         0, L0354   # 0x036e
        SHLI             R8, R7, 24   # 0x0372
        SRAI             R8, R8, 24   # 0x0376
        ORI              R9, R8, 32   # 0x037a
        ADDI             R9, R9, -123   # 0x037e
        SETP_LT_U_NP     P0, R0, R14, R9   # 0x0382
        BRA_PRED         0, L0354   # 0x0386
        ADDI             R8, R8, -58   # 0x038a
        SETP_LT_U_NP     P0, R0, R15, R8   # 0x038e
        BRA_PRED         0, L0354   # 0x0392
        ST_LOCAL         R1, 12   # 0x0396
        LD_LOCAL         R1, 12   # 0x039a
        ST_LOCAL         R2, 16   # 0x039e
        LD_LOCAL         R2, 16   # 0x03a2
        ST_LOCAL         R5, 28   # 0x03a6
        CALL             R14, 130601   # 0x03aa
        LD_LOCAL         R2, 16   # 0x03ae
        C_MOV            R0, R1   # 0x03b2
        LD_LOCAL         R1, 12   # 0x03b4
        LD_LOCAL         R3, 28   # 0x03b8
        C_ADD            R13, R3   # 0x03bc
        MOVI             R3, 24   # 0x03be
        MADLO            R4, R0, R3, R2   # 0x03c2
        LD_GLOBAL_IDX    R5, R1, R4, 0, 12   # 0x03c6
        MOVI             R3, 2   # 0x03ca
        SETP_NE_NPI      P0, R0, R5, 2   # 0x03ce
        BRA_PRED         0, L03da   # 0x03d2
        LD_GLOBAL_IDX    R3, R1, R4, 0, 16   # 0x03d6
L03da:  LD_LOCAL         R14, 20   # 0x03da
        LD_LOCAL         R8, 24   # 0x03de
        C_BRA            L0482   # 0x03e2
L03e4:  SETP_NE_NPI      P0, R0, R7, 48   # 0x03e4
        BRA_PRED         0, L0454   # 0x03e8
        SZ_GLOBAL_LD_U8  R0, R3, R4, 0, 1   # 0x03ec
        ANDI             R0, R0, 223   # 0x03f0
        SETP_NE_NPI      P0, R0, R0, 88   # 0x03f4
        BRA_PRED         0, L0454   # 0x03f8
        MOVI             R0, 0   # 0x03fc
        C_ADDI           R13, 1   # 0x0400
        MOVI             R4, 9   # 0x0402
        PMOV_IMM         P0, 4294967295   # 0x0406
        C_BRA            L042e   # 0x040c
L040e:  ORI              R6, R7, 32   # 0x040e
        C_MOV            R7, R0   # 0x0412
        C_SHLI           R7, 4   # 0x0414
        C_ADD            R7, R6   # 0x0416
        ADDI             R7, R7, -87   # 0x0418
        ADDI             R6, R6, -97   # 0x041c
        SETP_LT_U_NPI    P1, R0, R6, 6   # 0x0420
        MOV_P            R0, 1, R7, R0, R0   # 0x0424
        C_ADDI           R13, 1   # 0x0428
        BRA_PRED         5, L047e   # 0x042a
L042e:  ADD              R6, R13, R10, R0   # 0x042e
        C_ADDI           R6, 1   # 0x0432
        SZ_GLOBAL_LD_S8  R7, R3, R6, 0, 0   # 0x0434
        ADDI             R6, R7, -48   # 0x0438
        SETP_LT_U_NP     P1, R0, R4, R6   # 0x043c
        BRA_PRED         1, L040e   # 0x0440
        C_SHLI           R0, 4   # 0x0444
        OR               R0, R6, R0, R0   # 0x0446
        POR              P1, 0, 0   # 0x044a
        C_ADDI           R13, 1   # 0x044c
        BRA_PRED         1, L042e   # 0x044e
        C_BRA            L047e   # 0x0452
L0454:  MOVI             R0, 0   # 0x0454
        ADDI             R7, R6, -48   # 0x0458
        MOVI             R4, 10   # 0x045c
        MOVI             R6, 9   # 0x0460
L0464:  MADLO            R0, R0, R4, R7   # 0x0464
        C_ADDI           R13, 1   # 0x0468
        ADD              R7, R10, R13, R0   # 0x046a
        SZ_GLOBAL_LD_S8  R7, R3, R7, 0, 0   # 0x046e
        ADDI             R7, R7, -48   # 0x0472
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x0476
        BRA_PRED         4, L0464   # 0x047a
L047e:  MOVI             R3, 1   # 0x047e
L0482:  ST_GLOBAL_IDX    R13, R1, R8, 0, 0   # 0x0482
        ADDI48           R4, R2, 27340   # 0x0486
        ST_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x048c
        ADDI48           R0, R2, 27336   # 0x0490
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0496
        ADDI48           R0, R2, 27320   # 0x049a
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x04a0
        C_ADDI           R2, 1   # 0x04a4
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x04a6
        C_RET            224   # 0x04aa
L04ac:  MOVI             R6, 40   # 0x04ac
        SETP_LT_NP       P0, R0, R6, R7   # 0x04b0
        BRA_PRED         4, L0510   # 0x04b4
        MOVI             R5, 42   # 0x04b8
        SETP_LT_NP       P0, R0, R5, R7   # 0x04bc
        BRA_PRED         4, L054c   # 0x04c0
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x04c4
        BRA_PRED         0, L05cc   # 0x04c8
        SETP_EQ_NPI      P0, R0, R7, 44   # 0x04cc
        BRA_PRED         0, L05c2   # 0x04d0
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x04d4
        BRA_PRED         4, L061a   # 0x04d8
        MOVI             R3, 34   # 0x04dc
        C_MOV            R13, R4   # 0x04e0
        C_BRA            L0482   # 0x04e2
L04e4:  MOVI             R6, 123   # 0x04e4
        SETP_LT_NP       P0, R0, R6, R7   # 0x04e8
        BRA_PRED         4, L057c   # 0x04ec
        SETP_EQ_NPI      P0, R0, R7, 124   # 0x04f0
        BRA_PRED         0, L0620   # 0x04f4
        SETP_EQ_NPI      P0, R0, R7, 125   # 0x04f8
        BRA_PRED         0, L05ec   # 0x04fc
        SETP_EQ_NPI      P0, R0, R7, 126   # 0x0500
        BRA_PRED         4, L061a   # 0x0504
        MOVI             R3, 18   # 0x0508
        C_MOV            R13, R4   # 0x050c
        C_BRA            L0482   # 0x050e
L0510:  MOVI             R6, 37   # 0x0510
        SETP_LT_NP       P0, R0, R6, R7   # 0x0514
        BRA_PRED         0, L0534   # 0x0518
        SETP_EQ_NPI      P0, R0, R7, 33   # 0x051c
        BRA_PRED         0, L0596   # 0x0520
        SETP_EQ_NPI      P0, R0, R7, 37   # 0x0524
        BRA_PRED         4, L061a   # 0x0528
        MOVI             R3, 37   # 0x052c
        C_MOV            R13, R4   # 0x0530
        C_BRA            L0482   # 0x0532
L0534:  SETP_EQ_NPI      P0, R0, R7, 38   # 0x0534
        BRA_PRED         0, L05ac   # 0x0538
        SETP_EQ_NPI      P0, R0, R7, 40   # 0x053c
        BRA_PRED         4, L061a   # 0x0540
        MOVI             R3, 10   # 0x0544
        C_MOV            R13, R4   # 0x0548
        C_BRA            L0482   # 0x054a
L054c:  SETP_EQ_NPI      P0, R0, R7, 41   # 0x054c
        BRA_PRED         0, L05f6   # 0x0550
        SETP_EQ_NPI      P0, R0, R7, 42   # 0x0554
        BRA_PRED         4, L061a   # 0x0558
        MOVI             R3, 35   # 0x055c
        C_MOV            R13, R4   # 0x0560
        C_BRA            L0482   # 0x0562
L0564:  SETP_EQ_NPI      P0, R0, R7, 47   # 0x0564
        BRA_PRED         0, L063e   # 0x0568
        SETP_EQ_NPI      P0, R0, R7, 59   # 0x056c
        BRA_PRED         4, L061a   # 0x0570
        MOVI             R3, 15   # 0x0574
        C_MOV            R13, R4   # 0x0578
        C_BRA            L0482   # 0x057a
L057c:  SETP_EQ_NPI      P0, R0, R7, 94   # 0x057c
        BRA_PRED         0, L0648   # 0x0580
        SETP_EQ_NPI      P0, R0, R7, 123   # 0x0584
        BRA_PRED         4, L061a   # 0x0588
        MOVI             R3, 12   # 0x058c
        C_MOV            R13, R4   # 0x0590
        BRA              L0482   # 0x0592
L0596:  ADDI             R3, R13, 2   # 0x0596
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x059a
        MOV_P            R4, 0, R3, R0, R0   # 0x059e
        MOVI             R5, 26   # 0x05a2
        MOVI             R3, 17   # 0x05a6
        C_BRA            L0634   # 0x05aa
L05ac:  ADDI             R3, R13, 2   # 0x05ac
        SETP_EQ_NPI      P0, R0, R5, 38   # 0x05b0
        MOV_P            R4, 0, R3, R0, R0   # 0x05b4
        MOVI             R5, 21   # 0x05b8
        MOVI             R3, 24   # 0x05bc
        C_BRA            L0634   # 0x05c0
L05c2:  MOVI             R3, 14   # 0x05c2
        C_MOV            R13, R4   # 0x05c6
        BRA              L0482   # 0x05c8
L05cc:  MOVI             R3, 33   # 0x05cc
        C_MOV            R13, R4   # 0x05d0
        BRA              L0482   # 0x05d2
L05d6:  ADDI             R3, R13, 2   # 0x05d6
        SETP_EQ_NPI      P0, R0, R5, 61   # 0x05da
        MOV_P            R4, 0, R3, R0, R0   # 0x05de
        MOVI             R5, 25   # 0x05e2
        MOVI             R3, 16   # 0x05e6
        C_BRA            L0634   # 0x05ea
L05ec:  MOVI             R3, 13   # 0x05ec
        C_MOV            R13, R4   # 0x05f0
        BRA              L0482   # 0x05f2
L05f6:  MOVI             R3, 11   # 0x05f6
        C_MOV            R13, R4   # 0x05fa
        BRA              L0482   # 0x05fc
L0600:  SETP_EQ_NPI      P0, R0, R5, 61   # 0x0600
        BRA_PRED         0, L0652   # 0x0604
        MOVI             R3, 27   # 0x0608
        SETP_NE_NPI      P0, R0, R5, 60   # 0x060c
        BRA_PRED         0, L061a   # 0x0610
        MOVI             R3, 31   # 0x0614
        C_BRA            L065c   # 0x0618
L061a:  C_MOV            R13, R4   # 0x061a
        BRA              L0482   # 0x061c
L0620:  ADDI             R3, R13, 2   # 0x0620
        SETP_EQ_NPI      P0, R0, R5, 124   # 0x0624
        MOV_P            R4, 0, R3, R0, R0   # 0x0628
        MOVI             R5, 20   # 0x062c
        MOVI             R3, 22   # 0x0630
L0634:  MOV_P            R3, 0, R5, R0, R0   # 0x0634
        C_MOV            R13, R4   # 0x0638
        BRA              L0482   # 0x063a
L063e:  MOVI             R3, 36   # 0x063e
        C_MOV            R13, R4   # 0x0642
        BRA              L0482   # 0x0644
L0648:  MOVI             R3, 23   # 0x0648
        C_MOV            R13, R4   # 0x064c
        BRA              L0482   # 0x064e
L0652:  MOVI             R3, 28   # 0x0652
        C_BRA            L065c   # 0x0656
L0658:  MOVI             R3, 30   # 0x0658
L065c:  C_ADDI           R13, 2   # 0x065c
        BRA              L0482   # 0x065e
        ADDI48           R0, R2, 27360   # 0x0662
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0668
        ADDI             R4, R3, 128   # 0x066c
        MOVI             R5, 255   # 0x0670
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x0674
        BRA_PRED         0, L06bc   # 0x0678
        MOVI             R4, 4095   # 0x067c
        SETP_LT_NP       P0, R0, R4, R6   # 0x0680
        BRA_PRED         0, L0704   # 0x0684
        ADDI48           R4, R2, 27356   # 0x0688
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x068e
        SHLI             R4, R4, 16   # 0x0692
        ADDI48           R5, R2, 27352   # 0x0696
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x069c
        SHRI             R7, R5, 16   # 0x06a0
        C_OR             R4, R7   # 0x06a4
        MOVI             R7, 65535   # 0x06a6
        C_AND            R5, R7   # 0x06aa
        C_ADD            R5, R6   # 0x06ac
        MOVI             R6, 1   # 0x06ae
        SZ_GLOBAL_ST_8   R6, R4, R5, 0, 0   # 0x06b2
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06b6
        C_BRA            L0714   # 0x06ba
L06bc:  MOVI             R4, 4095   # 0x06bc
        SETP_LT_NP       P0, R0, R4, R6   # 0x06c0
        ADDI48           R4, R2, 27324   # 0x06c4
        ADDI48           R5, R2, 27356   # 0x06ca
        ADDI48           R2, R2, 27352   # 0x06d0
        BRA_PRED         0, L0752   # 0x06d6
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x06da
        SHLI             R7, R7, 16   # 0x06de
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x06e2
        SHRI             R8, R15, 16   # 0x06e6
        C_OR             R7, R8   # 0x06ea
        MOVI             R8, 65535   # 0x06ec
        C_AND            R15, R8   # 0x06f0
        ADD              R6, R15, R6, R0   # 0x06f2
        MOVI             R15, 2   # 0x06f6
        SZ_GLOBAL_ST_8   R15, R7, R6, 0, 0   # 0x06fa
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x06fe
        C_BRA            L075c   # 0x0702
L0704:  ADDI48           R4, R2, 27324   # 0x0704
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x070a
        C_ADDI           R5, 1   # 0x070e
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0710
L0714:  ADDI             R7, R6, 1   # 0x0714
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0718
        MOVI             R4, 4094   # 0x071c
        SETP_LT_NP       P0, R0, R4, R6   # 0x0720
        BRA_PRED         0, L0796   # 0x0724
        ADDI48           R4, R2, 27356   # 0x0728
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x072e
        SHLI             R4, R4, 16   # 0x0732
        ADDI48           R2, R2, 27352   # 0x0736
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x073c
        SHRI             R5, R2, 16   # 0x0740
        C_OR             R4, R5   # 0x0744
        MOVI             R5, 65535   # 0x0746
        C_AND            R2, R5   # 0x074a
        C_ADD            R2, R7   # 0x074c
        BRA              L0870   # 0x074e
L0752:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0752
        C_ADDI           R7, 1   # 0x0756
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0758
L075c:  ADDI             R7, R6, 1   # 0x075c
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0760
        MOVI             R15, 4094   # 0x0764
        SETP_LT_NP       P0, R0, R15, R6   # 0x0768
        BRA_PRED         0, L07a8   # 0x076c
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0770
        SHLI             R6, R6, 16   # 0x0774
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0778
        SHRI             R8, R15, 16   # 0x077c
        C_OR             R6, R8   # 0x0780
        MOVI             R8, 65535   # 0x0782
        C_AND            R15, R8   # 0x0786
        ADD              R7, R15, R7, R0   # 0x0788
        SZ_GLOBAL_ST_8   R3, R6, R7, 0, 0   # 0x078c
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0790
        C_BRA            L07b2   # 0x0794
L0796:  ADDI48           R2, R2, 27324   # 0x0796
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x079c
        C_ADDI           R3, 1   # 0x07a0
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x07a2
        C_BRA            L0884   # 0x07a6
L07a8:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07a8
        C_ADDI           R6, 1   # 0x07ac
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07ae
L07b2:  ADDI             R15, R7, 1   # 0x07b2
        ST_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07b6
        MOVI             R6, 4094   # 0x07ba
        SETP_LT_NP       P0, R0, R6, R7   # 0x07be
        BRA_PRED         0, L07ee   # 0x07c2
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x07c6
        SHLI             R6, R6, 16   # 0x07ca
        LD_GLOBAL_IDX    R7, R1, R2, 0, 0   # 0x07ce
        SHRI             R8, R7, 16   # 0x07d2
        C_OR             R6, R8   # 0x07d6
        MOVI             R8, 65535   # 0x07d8
        C_AND            R7, R8   # 0x07dc
        C_ADD            R7, R15   # 0x07de
        C_MOV            R15, R3   # 0x07e0
        C_SHRI           R15, 8   # 0x07e2
        SZ_GLOBAL_ST_8   R15, R6, R7, 0, 0   # 0x07e4
        LD_GLOBAL_IDX    R15, R1, R0, 0, 0   # 0x07e8
        C_BRA            L07f8   # 0x07ec
L07ee:  LD_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07ee
        C_ADDI           R6, 1   # 0x07f2
        ST_GLOBAL_IDX    R6, R1, R4, 0, 0   # 0x07f4
L07f8:  ADDI             R6, R15, 1   # 0x07f8
        ST_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x07fc
        MOVI             R7, 4094   # 0x0800
        SETP_LT_NP       P0, R0, R7, R15   # 0x0804
        SRAI             R3, R3, 16   # 0x0808
        BRA_PRED         0, L0836   # 0x080c
        LD_GLOBAL_IDX    R7, R1, R5, 0, 0   # 0x0810
        SHLI             R7, R7, 16   # 0x0814
        LD_GLOBAL_IDX    R15, R1, R2, 0, 0   # 0x0818
        SHRI             R8, R15, 16   # 0x081c
        C_OR             R7, R8   # 0x0820
        MOVI             R8, 65535   # 0x0822
        C_AND            R15, R8   # 0x0826
        ADD              R6, R15, R6, R0   # 0x0828
        SZ_GLOBAL_ST_8   R3, R7, R6, 0, 0   # 0x082c
        LD_GLOBAL_IDX    R6, R1, R0, 0, 0   # 0x0830
        C_BRA            L0840   # 0x0834
L0836:  LD_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x0836
        C_ADDI           R7, 1   # 0x083a
        ST_GLOBAL_IDX    R7, R1, R4, 0, 0   # 0x083c
L0840:  ADDI             R7, R6, 1   # 0x0840
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0844
        MOVI             R15, 4094   # 0x0848
        SETP_LT_NP       P0, R0, R15, R6   # 0x084c
        BRA_PRED         0, L087a   # 0x0850
        LD_GLOBAL_IDX    R4, R1, R5, 0, 0   # 0x0854
        SHLI             R4, R4, 16   # 0x0858
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x085c
        SHRI             R5, R2, 16   # 0x0860
        C_OR             R4, R5   # 0x0864
        MOVI             R5, 65535   # 0x0866
        C_AND            R2, R5   # 0x086a
        C_ADD            R2, R7   # 0x086c
        C_SHRI           R3, 8   # 0x086e
L0870:  SZ_GLOBAL_ST_8   R3, R4, R2, 0, 0   # 0x0870
        LD_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0874
        C_BRA            L0884   # 0x0878
L087a:  LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x087a
        C_ADDI           R2, 1   # 0x087e
        ST_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x0880
L0884:  ADDI             R2, R7, 1   # 0x0884
        ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0888
        C_RET            224   # 0x088c
        MOVI             R0, 1   # 0x088e
        ST_GLOBAL_IDX    R0, R4, R5, 0, 0   # 0x0892
        MOVI             R0, 29   # 0x0896
        SETP_LT_NP       P0, R0, R0, R1   # 0x089a
        BRA_PRED         0, L08d0   # 0x089e
        MOVI             R0, 25   # 0x08a2
        SETP_LT_NP       P0, R0, R0, R1   # 0x08a6
        BRA_PRED         0, L0902   # 0x08aa
        MOVI             R0, 23   # 0x08ae
        SETP_LT_NP       P0, R0, R0, R1   # 0x08b2
        BRA_PRED         0, L0948   # 0x08b6
        SETP_EQ_NPI      P0, R0, R1, 22   # 0x08ba
        BRA_PRED         0, L0a18   # 0x08be
        SETP_EQ_NPI      P0, R0, R1, 23   # 0x08c2
        BRA_PRED         4, L0a6c   # 0x08c6
        XOR              R1, R3, R2, R0   # 0x08ca
        C_RET            224   # 0x08ce
L08d0:  MOVI             R0, 33   # 0x08d0
        SETP_LT_NP       P0, R0, R0, R1   # 0x08d4
        BRA_PRED         0, L0926   # 0x08d8
        MOVI             R0, 31   # 0x08dc
        SETP_LT_NP       P0, R0, R0, R1   # 0x08e0
        BRA_PRED         0, L095e   # 0x08e4
        SETP_EQ_NPI      P0, R0, R1, 30   # 0x08e8
        BRA_PRED         0, L0a1e   # 0x08ec
        SETP_EQ_NPI      P0, R0, R1, 31   # 0x08f0
        BRA_PRED         4, L0a6c   # 0x08f4
        ANDI             R0, R3, 31   # 0x08f8
        SHL              R1, R2, R0, R0   # 0x08fc
        C_RET            224   # 0x0900
L0902:  MOVI             R0, 27   # 0x0902
        SETP_LT_NP       P0, R0, R0, R1   # 0x0906
        BRA_PRED         0, L0974   # 0x090a
        SETP_EQ_NPI      P0, R0, R1, 26   # 0x090e
        BRA_PRED         0, L0a24   # 0x0912
        SETP_EQ_NPI      P0, R0, R1, 27   # 0x0916
        BRA_PRED         4, L0a6c   # 0x091a
        SETP_LT_NP       P0, R0, R2, R3   # 0x091e
        BRA              L0a44   # 0x0922
L0926:  MOVI             R0, 35   # 0x0926
        SETP_LT_NP       P0, R0, R0, R1   # 0x092a
        BRA_PRED         0, L098a   # 0x092e
        SETP_EQ_NPI      P0, R0, R1, 34   # 0x0932
        BRA_PRED         0, L0a2a   # 0x0936
        SETP_EQ_NPI      P0, R0, R1, 35   # 0x093a
        BRA_PRED         4, L0a6c   # 0x093e
        MUL_LO           R1, R3, R2, R0   # 0x0942
        C_RET            224   # 0x0946
L0948:  SETP_EQ_NPI      P0, R0, R1, 24   # 0x0948
        BRA_PRED         0, L0a30   # 0x094c
        SETP_EQ_NPI      P0, R0, R1, 25   # 0x0950
        BRA_PRED         4, L0a6c   # 0x0954
        SETP_EQ_NP       P0, R0, R2, R3   # 0x0958
        C_BRA            L0a44   # 0x095c
L095e:  SETP_EQ_NPI      P0, R0, R1, 32   # 0x095e
        BRA_PRED         0, L0a36   # 0x0962
        SETP_EQ_NPI      P0, R0, R1, 33   # 0x0966
        BRA_PRED         4, L0a6c   # 0x096a
        ADD              R1, R3, R2, R0   # 0x096e
        C_RET            224   # 0x0972
L0974:  SETP_EQ_NPI      P0, R0, R1, 28   # 0x0974
        BRA_PRED         0, L0a40   # 0x0978
        SETP_EQ_NPI      P0, R0, R1, 29   # 0x097c
        BRA_PRED         4, L0a6c   # 0x0980
        SETP_LT_NP       P0, R0, R3, R2   # 0x0984
        C_BRA            L0a44   # 0x0988
L098a:  SETP_EQ_NPI      P0, R0, R1, 36   # 0x098a
        BRA_PRED         0, L0a4e   # 0x098e
        SETP_EQ_NPI      P0, R0, R1, 37   # 0x0992
        BRA_PRED         4, L0a6c   # 0x0996
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x099a
        BRA_PRED         0, L0a6c   # 0x099e
        MOVI48           R0, 2147483648   # 0x09a2
        SETP_NE_NP       P0, R0, R2, R0   # 0x09a8
        BRA_PRED         0, L09b8   # 0x09ac
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x09b0
        BRA_PRED         0, L0a6c   # 0x09b4
L09b8:  SRAI             R0, R3, 31   # 0x09b8
        XOR              R1, R3, R0, R0   # 0x09bc
        SUB              R0, R1, R0, R0   # 0x09c0
        SRAI             R1, R2, 31   # 0x09c4
        XOR              R3, R2, R1, R0   # 0x09c8
        SUB              R1, R3, R1, R0   # 0x09cc
        RCP_U32          R3, R0, R0, R0   # 0x09d0
        MUL_LO           R4, R3, R0, R0   # 0x09d4
        C_NEG            R4, R4   # 0x09d8
        MUL_HI_U         R4, R3, R4, R0   # 0x09da
        C_ADD            R3, R4   # 0x09de
        MUL_HI_U         R3, R1, R3, R0   # 0x09e0
        MUL_LO           R4, R3, R0, R0   # 0x09e4
        SUB              R4, R1, R4, R0   # 0x09e8
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x09ec
        ADDI             R5, R3, 1   # 0x09f0
        MOV_P            R3, 0, R5, R0, R0   # 0x09f4
        SUB              R5, R4, R0, R0   # 0x09f8
        MOV_P            R4, 0, R5, R0, R0   # 0x09fc
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0a00
        ADDI             R4, R3, 1   # 0x0a04
        MOV_P            R3, 0, R4, R0, R0   # 0x0a08
        MUL_LO           R0, R3, R0, R0   # 0x0a0c
        C_SUB            R1, R0   # 0x0a10
        SETP_LT_NPI      P0, R0, R2, 0   # 0x0a12
        C_BRA            L0ace   # 0x0a16
L0a18:  OR               R1, R3, R2, R0   # 0x0a18
        C_RET            224   # 0x0a1c
L0a1e:  SETP_LE_NP       P0, R0, R3, R2   # 0x0a1e
        C_BRA            L0a44   # 0x0a22
L0a24:  SETP_NE_NP       P0, R0, R2, R3   # 0x0a24
        C_BRA            L0a44   # 0x0a28
L0a2a:  SUB              R1, R2, R3, R0   # 0x0a2a
        C_RET            224   # 0x0a2e
L0a30:  AND              R1, R3, R2, R0   # 0x0a30
        C_RET            224   # 0x0a34
L0a36:  ANDI             R0, R3, 31   # 0x0a36
        SRA              R1, R2, R0, R0   # 0x0a3a
        C_RET            224   # 0x0a3e
L0a40:  SETP_LE_NP       P0, R0, R2, R3   # 0x0a40
L0a44:  MOVI             R1, 0   # 0x0a44
        ADDI_P           R1, 0, R1, 1   # 0x0a48
        C_RET            224   # 0x0a4c
L0a4e:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x0a4e
        BRA_PRED         0, L0a6c   # 0x0a52
        MOVI48           R0, 2147483648   # 0x0a56
        SETP_NE_NP       P0, R0, R2, R0   # 0x0a5c
        BRA_PRED         0, L0a76   # 0x0a60
        SETP_EQ_NPI      P0, R0, R3, -1   # 0x0a64
        BRA_PRED         4, L0a76   # 0x0a68
L0a6c:  MOVI             R1, 0   # 0x0a6c
        ST_GLOBAL_IDX    R1, R4, R5, 0, 0   # 0x0a70
        C_RET            224   # 0x0a74
L0a76:  SRAI             R0, R3, 31   # 0x0a76
        XOR              R1, R3, R0, R0   # 0x0a7a
        SUB              R0, R1, R0, R0   # 0x0a7e
        SRAI             R1, R2, 31   # 0x0a82
        XOR              R4, R2, R1, R0   # 0x0a86
        C_SUB            R4, R1   # 0x0a8a
        RCP_U32          R1, R0, R0, R0   # 0x0a8c
        MUL_LO           R5, R1, R0, R0   # 0x0a90
        C_NEG            R5, R5   # 0x0a94
        MUL_HI_U         R5, R1, R5, R0   # 0x0a96
        C_ADD            R1, R5   # 0x0a9a
        MUL_HI_U         R1, R4, R1, R0   # 0x0a9c
        MUL_LO           R5, R1, R0, R0   # 0x0aa0
        C_SUB            R4, R5   # 0x0aa4
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0aa6
        ADDI             R5, R1, 1   # 0x0aaa
        MOV_P            R1, 0, R5, R0, R0   # 0x0aae
        SUB              R5, R4, R0, R0   # 0x0ab2
        MOV_P            R4, 0, R5, R0, R0   # 0x0ab6
        SETP_LE_U_NP     P0, R0, R0, R4   # 0x0aba
        ADDI             R0, R1, 1   # 0x0abe
        MOV_P            R1, 0, R0, R0, R0   # 0x0ac2
        XOR              R0, R2, R3, R0   # 0x0ac6
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0aca
L0ace:  C_NEG            R0, R1   # 0x0ace
        MOV_P            R1, 0, R0, R0, R0   # 0x0ad0
        C_RET            224   # 0x0ad4
        MOVI             R15, 2   # 0x0ad6
        LD_GLOBAL        R15, R15, 24   # 0x0ada
        SRD              R0, 3   # 0x0ade
        C_ADD            R15, R0   # 0x0ae0
        LD_GLOBAL_IDX    R6, R3, R4, 0, 0   # 0x0ae2
        MOVI             R0, 21   # 0x0ae6
        SETP_LT_NP       P0, R0, R0, R6   # 0x0aea
        BRA_PRED         0, L0b64   # 0x0aee
        ANDI             R0, R6, -2   # 0x0af2
        SETP_NE_NPI      P0, R0, R0, 20   # 0x0af6
        BRA_PRED         4, L0b64   # 0x0afa
        ADDI             R0, R6, -4   # 0x0afe
        MOVI             R3, 2   # 0x0b02
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0b06
        BRA_PRED         0, L0ec0   # 0x0b0a
        ADDI48           R0, R2, 20352   # 0x0b0e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0b14
        MOVI             R3, 0   # 0x0b18
        SETP_LT_NP       P0, R0, R3, R0   # 0x0b1c
        BRA_PRED         4, L0b7a   # 0x0b20
        ADDI             R0, R0, -1   # 0x0b24
        MOVI             R3, 12   # 0x0b28
        MADLO            R3, R0, R3, R2   # 0x0b2c
        ADDI48           R4, R3, 19204   # 0x0b30
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0b36
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0b3a
        BRA_PRED         0, L0dcc   # 0x0b3e
        ADDI48           R3, R3, 19208   # 0x0b42
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0b48
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0b4c
        BRA_PRED         0, L0e58   # 0x0b50
        SETP_NE_NPI      P0, R0, R6, 4   # 0x0b54
        BRA_PRED         0, L0e68   # 0x0b58
        C_MOV            R10, R14   # 0x0b5c
        C_NEG            R9, R3   # 0x0b5e
        BRA              L0e6c   # 0x0b60
L0b64:  ADDI48           R0, R2, 20352   # 0x0b64
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0b6a
        MOVI             R7, 1   # 0x0b6e
        SETP_LT_NP       P0, R0, R7, R5   # 0x0b72
        BRA_PRED         0, L0b8a   # 0x0b76
L0b7a:  ADDI48           R0, R2, 27324   # 0x0b7a
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0b80
        C_ADDI           R2, 1   # 0x0b84
        BRA              L0ebc   # 0x0b86
L0b8a:  ADDI             R7, R5, -1   # 0x0b8a
        ST_GLOBAL_IDX    R7, R1, R0, 0, 0   # 0x0b8e
        SETP_LT_NPI      P0, R0, R6, 22   # 0x0b92
        BRA_PRED         0, L0c42   # 0x0b96
        MOVI             R0, 12   # 0x0b9a
        MADLO            R0, R7, R0, R2   # 0x0b9e
        ADDI48           R3, R0, 19192   # 0x0ba2
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0ba8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0bac
        BRA_PRED         0, L0cfe   # 0x0bb0
        ADDI48           R0, R0, 19204   # 0x0bb4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0bba
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0bbe
        BRA_PRED         0, L0cfe   # 0x0bc2
        MOVI             R0, 12   # 0x0bc6
        MADLO            R8, R7, R0, R2   # 0x0bca
        ADDI48           R0, R8, 19208   # 0x0bce
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0bd4
        ADDI48           R10, R8, 19196   # 0x0bd8
        LD_GLOBAL_IDX    R0, R1, R10, 0, 0   # 0x0bde
        C_MOV            R12, R1   # 0x0be2
        C_MOV            R1, R6   # 0x0be4
        C_MOV            R9, R2   # 0x0be6
        C_MOV            R2, R0   # 0x0be8
        C_MOV            R4, R15   # 0x0bea
        MOVI             R5, 0   # 0x0bec
        C_MOV            R11, R14   # 0x0bf0
        CALL             R14, 130636   # 0x0bf2
        MOVI             R15, 2   # 0x0bf6
        LD_GLOBAL        R15, R15, 24   # 0x0bfa
        SRD              R3, 3   # 0x0bfe
        C_ADD            R15, R3   # 0x0c00
        C_MOV            R2, R9   # 0x0c02
        C_MOV            R14, R11   # 0x0c04
        C_MOV            R9, R1   # 0x0c06
        C_MOV            R1, R12   # 0x0c08
        C_LD_GLOBAL      R0, R15   # 0x0c0a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0c0c
        BRA_PRED         0, L0cfe   # 0x0c10
        ADDI48           R0, R8, 19188   # 0x0c14
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0c1a
        ADDI48           R3, R2, 27360   # 0x0c1e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0c24
        C_MOV            R3, R9   # 0x0c28
        CALL             R14, 130330   # 0x0c2a
        MOVI             R15, 2   # 0x0c2e
        LD_GLOBAL        R15, R15, 24   # 0x0c32
        SRD              R3, 3   # 0x0c36
        C_ADD            R15, R3   # 0x0c38
        C_MOV            R14, R11   # 0x0c3a
        ST_GLOBAL_IDX    R9, R1, R10, 0, 0   # 0x0c3c
        C_RET            224   # 0x0c40
L0c42:  SETP_NE_NPI      P0, R0, R6, 20   # 0x0c42
        BRA_PRED         0, L0cb2   # 0x0c46
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0c4a
        MOVI             R5, 4094   # 0x0c4e
        SETP_LT_NP       P0, R0, R5, R0   # 0x0c52
        BRA_PRED         0, L0cb2   # 0x0c56
        ADDI48           R5, R2, 27356   # 0x0c5a
        LD_GLOBAL_IDX    R6, R1, R5, 0, 0   # 0x0c60
        SHLI             R6, R6, 16   # 0x0c64
        ADDI48           R8, R2, 27352   # 0x0c68
        LD_GLOBAL_IDX    R9, R1, R8, 0, 0   # 0x0c6e
        SHRI             R10, R9, 16   # 0x0c72
        C_OR             R6, R10   # 0x0c76
        MOVI             R10, 65535   # 0x0c78
        C_AND            R9, R10   # 0x0c7c
        C_ADD            R9, R0   # 0x0c7e
        ADDI48           R11, R2, 27360   # 0x0c80
        LD_GLOBAL_IDX    R11, R1, R11, 0, 0   # 0x0c86
        C_SUB            R11, R0   # 0x0c8a
        ADDI             R11, R11, -2   # 0x0c8c
        SZ_GLOBAL_ST_8   R11, R6, R9, 0, 0   # 0x0c90
        LD_GLOBAL_IDX    R6, R1, R8, 0, 0   # 0x0c94
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0c98
        SHLI             R5, R5, 16   # 0x0c9c
        SHRI             R8, R6, 16   # 0x0ca0
        C_OR             R5, R8   # 0x0ca4
        C_AND            R6, R10   # 0x0ca6
        ADD              R0, R6, R0, R0   # 0x0ca8
        C_SHRI           R11, 8   # 0x0cac
        SZ_GLOBAL_ST_8   R11, R5, R0, 0, 1   # 0x0cae
L0cb2:  ADDI48           R0, R2, 27360   # 0x0cb2
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cb8
        MOVI             R6, 4095   # 0x0cbc
        SETP_LT_NP       P0, R0, R6, R5   # 0x0cc0
        BRA_PRED         0, L0d4a   # 0x0cc4
        ADDI48           R6, R2, 27356   # 0x0cc8
        LD_GLOBAL_IDX    R6, R1, R6, 0, 0   # 0x0cce
        SHLI             R6, R6, 16   # 0x0cd2
        ADDI48           R8, R2, 27352   # 0x0cd6
        LD_GLOBAL_IDX    R8, R1, R8, 0, 0   # 0x0cdc
        SHRI             R9, R8, 16   # 0x0ce0
        C_OR             R6, R9   # 0x0ce4
        MOVI             R9, 65535   # 0x0ce6
        C_AND            R8, R9   # 0x0cea
        ADD              R5, R8, R5, R0   # 0x0cec
        MOVI             R8, 13   # 0x0cf0
        SZ_GLOBAL_ST_8   R8, R6, R5, 0, 0   # 0x0cf4
        LD_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0cf8
        C_BRA            L0d5a   # 0x0cfc
L0cfe:  ADDI48           R0, R2, 27360   # 0x0cfe
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d04
        MOVI             R4, 4095   # 0x0d08
        SETP_LT_NP       P0, R0, R4, R3   # 0x0d0c
        BRA_PRED         0, L0e2e   # 0x0d10
        ADDI48           R4, R2, 27356   # 0x0d14
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0d1a
        SHLI             R4, R4, 16   # 0x0d1e
        ADDI48           R5, R2, 27352   # 0x0d22
        LD_GLOBAL_IDX    R5, R1, R5, 0, 0   # 0x0d28
        SHRI             R8, R5, 16   # 0x0d2c
        C_OR             R4, R8   # 0x0d30
        MOVI             R8, 65535   # 0x0d32
        C_AND            R5, R8   # 0x0d36
        ADD              R3, R5, R3, R0   # 0x0d38
        ADDI             R5, R6, 10   # 0x0d3c
        SZ_GLOBAL_ST_8   R5, R4, R3, 0, 0   # 0x0d40
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0d44
        C_BRA            L0e3e   # 0x0d48
L0d4a:  ADDI48           R6, R2, 27324   # 0x0d4a
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d50
        C_ADDI           R8, 1   # 0x0d54
        ST_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d56
L0d5a:  C_ADDI           R5, 1   # 0x0d5a
        ST_GLOBAL_IDX    R5, R1, R0, 0, 0   # 0x0d5c
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x0d60
        SETP_NE_NPI      P0, R0, R0, 21   # 0x0d64
        BRA_PRED         0, L0e44   # 0x0d68
        LD_GLOBAL_IDX    R0, R3, R4, 0, 4   # 0x0d6c
        MOVI             R3, 4094   # 0x0d70
        SETP_LT_NP       P0, R0, R3, R0   # 0x0d74
        BRA_PRED         0, L0e44   # 0x0d78
        ADDI48           R3, R2, 27356   # 0x0d7c
        LD_GLOBAL_IDX    R4, R1, R3, 0, 0   # 0x0d82
        SHLI             R4, R4, 16   # 0x0d86
        ADDI48           R6, R2, 27352   # 0x0d8a
        LD_GLOBAL_IDX    R8, R1, R6, 0, 0   # 0x0d90
        SHRI             R9, R8, 16   # 0x0d94
        C_OR             R4, R9   # 0x0d98
        MOVI             R9, 65535   # 0x0d9a
        C_AND            R8, R9   # 0x0d9e
        C_ADD            R8, R0   # 0x0da0
        C_SUB            R5, R0   # 0x0da2
        ADDI             R5, R5, -2   # 0x0da4
        SZ_GLOBAL_ST_8   R5, R4, R8, 0, 0   # 0x0da8
        LD_GLOBAL_IDX    R4, R1, R6, 0, 0   # 0x0dac
        LD_GLOBAL_IDX    R3, R1, R3, 0, 0   # 0x0db0
        SHLI             R3, R3, 16   # 0x0db4
        SHRI             R6, R4, 16   # 0x0db8
        C_OR             R3, R6   # 0x0dbc
        C_AND            R4, R9   # 0x0dbe
        ADD              R0, R4, R0, R0   # 0x0dc0
        C_SHRI           R5, 8   # 0x0dc4
        SZ_GLOBAL_ST_8   R5, R3, R0, 0, 1   # 0x0dc6
        C_BRA            L0e44   # 0x0dca
L0dcc:  ADDI48           R0, R2, 27360   # 0x0dcc
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0dd2
        MOVI             R4, 4095   # 0x0dd6
        SETP_LT_NP       P0, R0, R4, R3   # 0x0dda
        BRA_PRED         0, L0ea8   # 0x0dde
        SETP_EQ_NPI      P0, R0, R6, 5   # 0x0de2
        MOVI             R4, 15   # 0x0de6
        MOVI             R5, 16   # 0x0dea
        MOV_P            R5, 0, R4, R0, R0   # 0x0dee
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x0df2
        MOVI             R4, 14   # 0x0df6
        MOV_P            R5, 0, R4, R0, R0   # 0x0dfa
        ADDI48           R4, R2, 27356   # 0x0dfe
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x0e04
        SHLI             R4, R4, 16   # 0x0e08
        ADDI48           R2, R2, 27352   # 0x0e0c
        LD_GLOBAL_IDX    R2, R1, R2, 0, 0   # 0x0e12
        SHRI             R6, R2, 16   # 0x0e16
        C_OR             R4, R6   # 0x0e1a
        MOVI             R6, 65535   # 0x0e1c
        C_AND            R2, R6   # 0x0e20
        C_ADD            R2, R3   # 0x0e22
        SZ_GLOBAL_ST_8   R5, R4, R2, 0, 0   # 0x0e24
        LD_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e28
        C_BRA            L0eb8   # 0x0e2c
L0e2e:  ADDI48           R4, R2, 27324   # 0x0e2e
        LD_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e34
        C_ADDI           R5, 1   # 0x0e38
        ST_GLOBAL_IDX    R5, R1, R4, 0, 0   # 0x0e3a
L0e3e:  C_ADDI           R3, 1   # 0x0e3e
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x0e40
L0e44:  MOVI             R0, 12   # 0x0e44
        MADLO            R0, R7, R0, R2   # 0x0e48
        ADDI48           R0, R0, 19192   # 0x0e4c
        MOVI             R2, 0   # 0x0e52
        C_BRA            L0ebc   # 0x0e56
L0e58:  C_MOV            R10, R14   # 0x0e58
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e5a
        MOVI             R9, 0   # 0x0e5e
        ADDI_P           R9, 0, R9, 1   # 0x0e62
        C_BRA            L0e6c   # 0x0e66
L0e68:  C_MOV            R10, R14   # 0x0e68
        C_NOT            R9, R3   # 0x0e6a
L0e6c:  MOVI             R3, 12   # 0x0e6c
        MADLO            R11, R0, R3, R2   # 0x0e70
        ADDI48           R0, R11, 19200   # 0x0e74
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x0e7a
        ADDI48           R3, R2, 27360   # 0x0e7e
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x0e84
        C_MOV            R3, R9   # 0x0e88
        CALL             R14, 130026   # 0x0e8a
        MOVI             R15, 2   # 0x0e8e
        LD_GLOBAL        R15, R15, 24   # 0x0e92
        SRD              R3, 3   # 0x0e96
        C_ADD            R15, R3   # 0x0e98
        ADDI48           R0, R11, 19208   # 0x0e9a
        ST_GLOBAL_IDX    R9, R1, R0, 0, 0   # 0x0ea0
        C_MOV            R14, R10   # 0x0ea4
        C_RET            224   # 0x0ea6
L0ea8:  ADDI48           R2, R2, 27324   # 0x0ea8
        LD_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0eae
        C_ADDI           R4, 1   # 0x0eb2
        ST_GLOBAL_IDX    R4, R1, R2, 0, 0   # 0x0eb4
L0eb8:  ADDI             R2, R3, 1   # 0x0eb8
L0ebc:  ST_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x0ebc
L0ec0:  C_RET            224   # 0x0ec0
        ST_LOCAL         R14, 84   # 0x0ec2
        C_MOV            R10, R2   # 0x0ec6
        C_MOV            R9, R1   # 0x0ec8
        ADDI48           R6, R10, 20352   # 0x0eca
        MOVI             R0, 0   # 0x0ed0
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0ed4
        ADDI48           R0, R10, 17664   # 0x0ed8
        MOVI             R1, 1   # 0x0ede
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0ee2
        ADDI48           R0, R10, 17648   # 0x0ee6
        ST_LOCAL         R0, 64   # 0x0eec
        ADDI48           R11, R10, 27328   # 0x0ef0
        PMOV_IMM         P0, 0   # 0x0ef6
        ST_PRED_LOCAL    1, 56   # 0x0efc
        PMOV_IMM         P0, 4294967295   # 0x0f00
        ST_PRED_LOCAL    1, 60   # 0x0f06
        MOVI             R15, 1   # 0x0f0a
        ST_LOCAL         R9, 36   # 0x0f0e
        ST_LOCAL         R10, 40   # 0x0f12
        ST_LOCAL         R11, 48   # 0x0f16
        ST_LOCAL         R6, 52   # 0x0f1a
L0f1e:  MOVI             R0, 96   # 0x0f1e
        SETP_LT_NP       P0, R0, R0, R15   # 0x0f22
        MOVI             R0, 96   # 0x0f26
        MOV_P            R0, 0, R15, R0, R0   # 0x0f2a
        ST_LOCAL         R0, 44   # 0x0f2e
        C_BRA            L0f74   # 0x0f32
L0f34:  MOVI             R1, 5   # 0x0f34
L0f38:  C_MOV            R0, R15   # 0x0f38
        C_SHLI           R0, 4   # 0x0f3a
        ADD              R0, R10, R0, R0   # 0x0f3c
        ADDI48           R0, R0, 17664   # 0x0f40
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x0f46
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x0f4a
        ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f4e
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x0f52
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x0f56
        C_MOV            R1, R9   # 0x0f5a
        C_MOV            R2, R10   # 0x0f5c
        CALL             R14, 129322   # 0x0f5e
        LD_LOCAL         R15, 32   # 0x0f62
        LD_LOCAL         R11, 48   # 0x0f66
        LD_LOCAL         R10, 40   # 0x0f6a
        LD_LOCAL         R9, 36   # 0x0f6e
        C_ADDI           R15, 1   # 0x0f72
L0f74:  LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x0f74
        MOVI             R1, 16   # 0x0f78
        SETP_LT_NP       P0, R0, R1, R0   # 0x0f7c
        ADDI48           R14, R10, 27336   # 0x0f80
        ADDI48           R6, R10, 27340   # 0x0f86
        ADDI48           R7, R10, 27332   # 0x0f8c
        ST_LOCAL         R15, 32   # 0x0f92
        BRA_PRED         4, L0fb2   # 0x0f96
        ADDI             R1, R0, -17   # 0x0f9a
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0f9e
        BRA_PRED         0, L0fbe   # 0x0fa2
        SETP_NE_NPI      P0, R0, R0, 34   # 0x0fa6
        BRA_PRED         4, L0fbe   # 0x0faa
        BRA              L1b78   # 0x0fae
L0fb2:  SETP_EQ_NPI      P0, R0, R0, 10   # 0x0fb2
        LD_LOCAL         R5, 52   # 0x0fb6
        BRA_PRED         4, L0ff0   # 0x0fba
L0fbe:  LD_LOCAL         R1, 44   # 0x0fbe
        SETP_EQ_NP       P0, R0, R1, R15   # 0x0fc2
        BRA_PRED         0, L1b78   # 0x0fc6
        SETP_EQ_NPI      P0, R0, R0, 17   # 0x0fca
        BRA_PRED         0, L0f34   # 0x0fce
        MOVI             R1, 4   # 0x0fd2
        SETP_EQ_NPI      P0, R0, R0, 34   # 0x0fd6
        BRA_PRED         0, L0f38   # 0x0fda
        SETP_EQ_NPI      P0, R0, R0, 18   # 0x0fde
        MOVI             R1, 2   # 0x0fe2
        MOVI             R0, 6   # 0x0fe6
        MOV_P            R1, 0, R0, R0, R0   # 0x0fea
        C_BRA            L0f38   # 0x0fee
L0ff0:  SETP_EQ_NPI      P0, R0, R0, 1   # 0x0ff0
        ADDI48           R1, R10, 27360   # 0x0ff4
        ST_LOCAL         R1, 88   # 0x0ffa
        ADDI48           R8, R10, 27356   # 0x0ffe
        ADDI48           R12, R10, 27352   # 0x1004
        ST_LOCAL         R14, 72   # 0x100a
        ST_LOCAL         R8, 96   # 0x100e
        ST_LOCAL         R12, 92   # 0x1012
        BRA_PRED         0, L1056   # 0x1016
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x101a
        BRA_PRED         4, L1b78   # 0x101e
        LD_GLOBAL_IDX    R1, R9, R7, 0, 0   # 0x1022
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1026
        SETP_NE_NPI      P0, R0, R2, 10   # 0x102a
        BRA_PRED         0, L1078   # 0x102e
        MOVI             R0, 24   # 0x1032
        MADLO            R0, R1, R0, R10   # 0x1036
        LD_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x103a
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x103e
        BRA_PRED         0, L11b0   # 0x1042
        SETP_NE_NPI      P0, R0, R2, 3   # 0x1046
        BRA_PRED         0, L1210   # 0x104a
        LD_GLOBAL_IDX    R0, R9, R0, 0, 16   # 0x104e
        BRA              L1226   # 0x1052
L1056:  LD_GLOBAL_IDX    R3, R9, R7, 0, 0   # 0x1056
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x105a
        SETP_LT_NPI      P0, R0, R0, 96   # 0x105e
        BRA_PRED         0, L109e   # 0x1062
        C_MOV            R13, R7   # 0x1066
        C_MOV            R12, R6   # 0x1068
        ADDI48           R0, R10, 27324   # 0x106a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1070
        C_ADDI           R1, 1   # 0x1074
        C_BRA            L10d8   # 0x1076
L1078:  LD_LOCAL         R0, 88   # 0x1078
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x107c
        LD_GLOBAL_IDX    R3, R9, R5, 0, 0   # 0x1080
        SETP_LT_NPI      P0, R0, R3, 96   # 0x1084
        BRA_PRED         0, L111c   # 0x1088
        ADDI48           R3, R10, 27324   # 0x108c
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1092
        C_ADDI           R4, 1   # 0x1096
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1098
        C_BRA            L114e   # 0x109c
L109e:  C_MOV            R13, R7   # 0x109e
        C_MOV            R12, R6   # 0x10a0
        ADDI             R1, R0, 1   # 0x10a2
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x10a6
        MOVI             R1, 12   # 0x10aa
        MADLO            R0, R0, R1, R10   # 0x10ae
        LD_LOCAL         R1, 88   # 0x10b2
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x10b6
        ADDI48           R2, R0, 19208   # 0x10ba
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x10c0
        ADDI48           R2, R0, 19204   # 0x10c4
        MOVI             R4, 1   # 0x10ca
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x10ce
        ADDI48           R0, R0, 19200   # 0x10d2
L10d8:  ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x10d8
        C_MOV            R1, R9   # 0x10dc
        C_MOV            R2, R10   # 0x10de
        CALL             R14, 129727   # 0x10e0
        LD_LOCAL         R0, 72   # 0x10e4
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x10e8
        C_MOV            R6, R12   # 0x10ec
        C_MOV            R7, R13   # 0x10ee
L10f0:  ST_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x10f0
        ST_LOCAL         R6, 76   # 0x10f4
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x10f8
        ST_LOCAL         R7, 80   # 0x10fc
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1100
        C_MOV            R1, R9   # 0x1104
        C_MOV            R2, R10   # 0x1106
        CALL             R14, 129109   # 0x1108
        LD_LOCAL         R10, 40   # 0x110c
        LD_LOCAL         R9, 36   # 0x1110
        LD_LOCAL         R15, 32   # 0x1114
        BRA              L1376   # 0x1118
L111c:  ADDI             R4, R3, 1   # 0x111c
        ST_GLOBAL_IDX    R4, R9, R5, 0, 0   # 0x1120
        MOVI             R4, 12   # 0x1124
        MADLO            R3, R3, R4, R10   # 0x1128
        ADDI48           R4, R3, 19208   # 0x112c
        MOVI             R5, 0   # 0x1132
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x1136
        ADDI48           R4, R3, 19204   # 0x113a
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x1140
        ADDI48           R3, R3, 19200   # 0x1144
        ST_GLOBAL_IDX    R0, R9, R3, 0, 0   # 0x114a
L114e:  MOVI             R3, 24   # 0x114e
        MADLO            R1, R1, R3, R10   # 0x1152
        LD_GLOBAL_IDX    R3, R9, R1, 0, 12   # 0x1156
        SETP_NE_NPI      P0, R0, R3, 4   # 0x115a
        BRA_PRED         0, L119e   # 0x115e
        MOVI             R2, 4095   # 0x1162
        SETP_LT_NP       P0, R0, R2, R0   # 0x1166
        BRA_PRED         0, L1b06   # 0x116a
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x116e
        SHLI             R2, R2, 16   # 0x1172
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1176
        SHRI             R4, R3, 16   # 0x117a
        C_OR             R2, R4   # 0x117e
        MOVI             R4, 65535   # 0x1180
        C_AND            R3, R4   # 0x1184
        ADD              R0, R3, R0, R0   # 0x1186
        MOVI             R3, 3   # 0x118a
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 0   # 0x118e
        LD_LOCAL         R5, 88   # 0x1192
        LD_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1196
        BRA              L1b1a   # 0x119a
L119e:  ADDI48           R0, R10, 27324   # 0x119e
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11a4
        C_ADDI           R1, 1   # 0x11a8
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x11aa
        C_BRA            L10f0   # 0x11ae
L11b0:  ADDI48           R2, R10, 27280   # 0x11b0
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x11b6
        MOVI             R3, 63   # 0x11ba
        SETP_LT_NP       P0, R0, R3, R4   # 0x11be
        BRA_PRED         0, L1210   # 0x11c2
        ADDI             R3, R4, 1   # 0x11c6
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x11ca
        MOVI             R2, 3   # 0x11ce
        ST_GLOBAL_IDX    R2, R9, R0, 0, 12   # 0x11d2
        ST_GLOBAL_IDX    R4, R9, R0, 0, 16   # 0x11d6
        ST_LOCAL         R4, 44   # 0x11da
        C_MOV            R0, R4   # 0x11de
        C_SHLI           R0, 2   # 0x11e0
        ADD              R0, R10, R0, R0   # 0x11e2
        ADDI48           R2, R0, 20356   # 0x11e6
        ST_GLOBAL_IDX    R1, R9, R2, 0, 0   # 0x11ec
        ADDI48           R1, R0, 20612   # 0x11f0
        MOVI48           R2, 4294967295   # 0x11f6
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x11fc
        ADDI48           R0, R0, 20868   # 0x1200
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1206
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x120a
        C_BRA            L122e   # 0x120e
L1210:  ADDI48           R0, R10, 27324   # 0x1210
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1216
        C_ADDI           R1, 1   # 0x121a
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x121c
        MOVI48           R0, 4294967295   # 0x1220
L1226:  ST_LOCAL         R0, 44   # 0x1226
        MOVI             R0, 10   # 0x122a
L122e:  ST_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x122e
        LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1232
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1236
        C_MOV            R1, R9   # 0x123a
        C_MOV            R2, R10   # 0x123c
        ST_LOCAL         R6, 76   # 0x123e
        ST_LOCAL         R7, 80   # 0x1242
        CALL             R14, 128950   # 0x1246
        LD_LOCAL         R0, 72   # 0x124a
        LD_LOCAL         R1, 36   # 0x124e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1252
        LD_LOCAL         R2, 48   # 0x1256
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x125a
        LD_LOCAL         R0, 76   # 0x125e
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1262
        LD_LOCAL         R2, 80   # 0x1266
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x126a
        LD_LOCAL         R2, 40   # 0x126e
        CALL             R14, 128928   # 0x1272
        LD_LOCAL         R15, 32   # 0x1276
        SETP_LT_NPI      P0, R0, R15, 96   # 0x127a
        BRA_PRED         0, L12b0   # 0x127e
        LD_LOCAL         R10, 40   # 0x1282
        ADDI48           R0, R10, 27324   # 0x1286
        LD_LOCAL         R9, 36   # 0x128c
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1290
        C_ADDI           R1, 1   # 0x1294
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1296
        MOVI             R0, 1   # 0x129a
        LD_LOCAL         R6, 52   # 0x129e
        LD_LOCAL         R11, 48   # 0x12a2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x12a6
        BRA_PRED         4, L1314   # 0x12aa
        C_BRA            L1376   # 0x12ae
L12b0:  C_MOV            R0, R15   # 0x12b0
        C_SHLI           R0, 4   # 0x12b2
        LD_LOCAL         R10, 40   # 0x12b4
        ADD              R0, R10, R0, R0   # 0x12b8
        ADDI48           R1, R0, 17672   # 0x12bc
        LD_LOCAL         R2, 44   # 0x12c2
        LD_LOCAL         R9, 36   # 0x12c6
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x12ca
        ADDI48           R1, R0, 17664   # 0x12ce
        MOVI             R2, 3   # 0x12d4
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x12d8
        ADDI48           R0, R0, 17676   # 0x12dc
        LD_LOCAL         R11, 48   # 0x12e2
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x12e6
        SETP_EQ_NPI      P0, R0, R1, 11   # 0x12ea
        MOVI             R1, 0   # 0x12ee
        ADDI_P           R1, 0, R1, -1   # 0x12f2
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x12f6
        MOVI             R0, 3   # 0x12fa
        MOVI             R1, 0   # 0x12fe
        MOV_P            R0, 0, R1, R0, R0   # 0x1302
        C_ADDI           R15, 1   # 0x1306
        LD_LOCAL         R6, 52   # 0x1308
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x130c
        BRA_PRED         0, L1376   # 0x1310
L1314:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x1314
        BRA_PRED         0, L0f1e   # 0x1318
        BRA              L1b88   # 0x131c
L1320:  ADDI48           R0, R10, 27324   # 0x1320
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1326
        C_ADDI           R1, 1   # 0x132a
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x132c
L1330:  ADDI             R0, R2, 1   # 0x1330
        ST_GLOBAL_IDX    R0, R9, R15, 0, 0   # 0x1334
L1338:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1338
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x133c
        LD_LOCAL         R0, 76   # 0x1340
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1344
        LD_LOCAL         R1, 80   # 0x1348
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x134c
        C_MOV            R1, R9   # 0x1350
        C_MOV            R2, R10   # 0x1352
        CALL             R14, 128815   # 0x1354
        LD_LOCAL         R10, 40   # 0x1358
        LD_LOCAL         R9, 36   # 0x135c
        MOVI             R0, 6   # 0x1360
        LD_LOCAL         R15, 32   # 0x1364
        C_ADDI           R15, 1   # 0x1368
L136a:  LD_LOCAL         R6, 52   # 0x136a
L136e:  SETP_EQ_NPI      P0, R0, R0, 7   # 0x136e
        BRA_PRED         4, L1af8   # 0x1372
L1376:  C_MOV            R0, R15   # 0x1376
        C_SHLI           R0, 4   # 0x1378
        ADD              R1, R10, R0, R0   # 0x137a
        ADDI48           R1, R1, 17648   # 0x137e
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1384
        ADDI             R1, R1, -4   # 0x1388
        MOVI             R2, 2   # 0x138c
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x1390
        BRA_PRED         0, L13e2   # 0x1394
        LD_LOCAL         R1, 64   # 0x1398
        ADD              R13, R1, R0, R0   # 0x139c
L13a0:  ST_LOCAL         R15, 32   # 0x13a0
        C_MOV            R1, R9   # 0x13a4
        C_MOV            R2, R10   # 0x13a6
        C_MOV            R3, R9   # 0x13a8
        C_MOV            R4, R13   # 0x13aa
        CALL             R14, 129939   # 0x13ac
        LD_LOCAL         R15, 32   # 0x13b0
        LD_LOCAL         R10, 40   # 0x13b4
        LD_LOCAL         R9, 36   # 0x13b8
        ADDI             R15, R15, -1   # 0x13bc
        C_MOV            R0, R15   # 0x13c0
        C_SHLI           R0, 4   # 0x13c2
        ADD              R0, R10, R0, R0   # 0x13c4
        ADDI48           R0, R0, 17648   # 0x13c8
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x13ce
        ADDI             R13, R13, -16   # 0x13d2
        ADDI             R0, R0, -4   # 0x13d6
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x13da
        BRA_PRED         0, L13a0   # 0x13de
L13e2:  LD_LOCAL         R0, 48   # 0x13e2
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x13e6
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x13ea
        BRA_PRED         0, L1400   # 0x13ee
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x13f2
        BRA_PRED         4, L1406   # 0x13f6
        MOVI             R5, 2   # 0x13fa
        C_BRA            L1460   # 0x13fe
L1400:  MOVI             R5, 1   # 0x1400
        C_BRA            L1460   # 0x1404
L1406:  ADDI             R0, R2, -22   # 0x1406
        MOVI             R1, 15   # 0x140a
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x140e
        MOVI             R5, 0   # 0x1412
        BRA_PRED         0, L1460   # 0x1416
        MOVI             R0, 24   # 0x141a
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x141e
        BRA_PRED         0, L142c   # 0x1422
        ADDI             R5, R2, -19   # 0x1426
        C_BRA            L1460   # 0x142a
L142c:  MOVI             R5, 6   # 0x142c
        SETP_LT_U_NPI    P0, R0, R2, 27   # 0x1430
        BRA_PRED         0, L1460   # 0x1434
        SETP_LT_U_NPI    P0, R0, R2, 35   # 0x1438
        MOVI             R5, 10   # 0x143c
        MOVI             R0, 9   # 0x1440
        MOV_P            R5, 0, R0, R0, R0   # 0x1444
        SETP_LT_U_NPI    P0, R0, R2, 33   # 0x1448
        MOVI             R0, 8   # 0x144c
        MOV_P            R5, 0, R0, R0, R0   # 0x1450
        SETP_LT_U_NPI    P0, R0, R2, 31   # 0x1454
        MOVI             R0, 7   # 0x1458
        MOV_P            R5, 0, R0, R0, R0   # 0x145c
L1460:  SETP_EQ_NPI      P0, R0, R5, 0   # 0x1460
        BRA_PRED         0, L1556   # 0x1464
        ST_LOCAL         R2, 68   # 0x1468
        C_MOV            R0, R15   # 0x146c
        C_SHLI           R0, 4   # 0x146e
        LD_LOCAL         R1, 64   # 0x1470
        ADD              R13, R1, R0, R0   # 0x1474
        ST_LOCAL         R5, 44   # 0x1478
L147c:  C_MOV            R0, R15   # 0x147c
        C_SHLI           R0, 4   # 0x147e
        ADD              R1, R10, R0, R0   # 0x1480
        ADDI48           R0, R1, 17648   # 0x1484
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x148a
        SETP_EQ_NPI      P0, R0, R0, 20   # 0x148e
        BRA_PRED         0, L14a4   # 0x1492
        SETP_EQ_NPI      P0, R0, R0, 21   # 0x1496
        BRA_PRED         4, L14aa   # 0x149a
        MOVI             R2, 2   # 0x149e
        C_BRA            L1504   # 0x14a2
L14a4:  MOVI             R2, 1   # 0x14a4
        C_BRA            L1504   # 0x14a8
L14aa:  ADDI             R2, R0, -22   # 0x14aa
        MOVI             R3, 15   # 0x14ae
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x14b2
        MOVI             R2, 0   # 0x14b6
        BRA_PRED         0, L1504   # 0x14ba
        MOVI             R2, 24   # 0x14be
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x14c2
        BRA_PRED         0, L14d0   # 0x14c6
        ADDI             R2, R0, -19   # 0x14ca
        C_BRA            L1504   # 0x14ce
L14d0:  MOVI             R2, 6   # 0x14d0
        SETP_LT_U_NPI    P0, R0, R0, 27   # 0x14d4
        BRA_PRED         0, L1504   # 0x14d8
        SETP_LT_U_NPI    P0, R0, R0, 35   # 0x14dc
        MOVI             R2, 10   # 0x14e0
        MOVI             R3, 9   # 0x14e4
        MOV_P            R2, 0, R3, R0, R0   # 0x14e8
        SETP_LT_U_NPI    P0, R0, R0, 33   # 0x14ec
        MOVI             R3, 8   # 0x14f0
        MOV_P            R2, 0, R3, R0, R0   # 0x14f4
        SETP_LT_U_NPI    P0, R0, R0, 31   # 0x14f8
        MOVI             R0, 7   # 0x14fc
        MOV_P            R2, 0, R0, R0, R0   # 0x1500
L1504:  SETP_LT_U_NP     P0, R0, R2, R5   # 0x1504
        ST_LOCAL         R15, 32   # 0x1508
        BRA_PRED         0, L1536   # 0x150c
        C_MOV            R1, R9   # 0x1510
        C_MOV            R2, R10   # 0x1512
        C_MOV            R3, R9   # 0x1514
        C_MOV            R4, R13   # 0x1516
        CALL             R14, 129757   # 0x1518
        LD_LOCAL         R5, 44   # 0x151c
        LD_LOCAL         R15, 32   # 0x1520
        LD_LOCAL         R10, 40   # 0x1524
        LD_LOCAL         R9, 36   # 0x1528
        ADDI             R13, R13, -16   # 0x152c
        ADDI             R15, R15, -1   # 0x1530
        C_BRA            L147c   # 0x1534
L1536:  SETP_LT_NPI      P0, R0, R15, 96   # 0x1536
        BRA_PRED         0, L15ea   # 0x153a
        ADDI48           R0, R10, 27324   # 0x153e
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1544
        C_ADDI           R1, 1   # 0x1548
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x154a
        MOVI             R0, 1   # 0x154e
        BRA              L136a   # 0x1552
L1556:  SETP_EQ_NPI      P0, R0, R2, 14   # 0x1556
        BRA_PRED         0, L1566   # 0x155a
        SETP_NE_NPI      P0, R0, R2, 11   # 0x155e
        BRA_PRED         0, L19b6   # 0x1562
L1566:  ST_LOCAL         R2, 68   # 0x1566
        C_MOV            R0, R15   # 0x156a
        C_SHLI           R0, 4   # 0x156c
        LD_LOCAL         R1, 64   # 0x156e
        ADD              R13, R1, R0, R0   # 0x1572
L1576:  C_MOV            R0, R15   # 0x1576
        C_SHLI           R0, 4   # 0x1578
        ADD              R1, R10, R0, R0   # 0x157a
        ADDI48           R0, R1, 17648   # 0x157e
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1584
        MOVI             R2, 1   # 0x1588
        ANDI             R3, R0, -2   # 0x158c
        SETP_EQ_NPI      P0, R0, R3, 20   # 0x1590
        BRA_PRED         0, L15bc   # 0x1594
        ADDI             R2, R0, -22   # 0x1598
        MOVI             R3, 15   # 0x159c
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x15a0
        MOVI             R2, 0   # 0x15a4
        BRA_PRED         0, L15bc   # 0x15a8
        ADDI             R3, R0, -19   # 0x15ac
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x15b0
        MOVI             R2, 1   # 0x15b4
        MOV_P            R2, 0, R3, R0, R0   # 0x15b8
L15bc:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x15bc
        ST_LOCAL         R15, 32   # 0x15c0
        BRA_PRED         0, L166c   # 0x15c4
        C_MOV            R1, R9   # 0x15c8
        C_MOV            R2, R10   # 0x15ca
        C_MOV            R3, R9   # 0x15cc
        C_MOV            R4, R13   # 0x15ce
        CALL             R14, 129665   # 0x15d0
        LD_LOCAL         R15, 32   # 0x15d4
        LD_LOCAL         R10, 40   # 0x15d8
        LD_LOCAL         R9, 36   # 0x15dc
        ADDI             R13, R13, -16   # 0x15e0
        ADDI             R15, R15, -1   # 0x15e4
        C_BRA            L1576   # 0x15e8
L15ea:  ADDI48           R0, R1, 17668   # 0x15ea
        MOVI             R2, 0   # 0x15f0
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x15f4
        ADDI48           R1, R1, 17664   # 0x15f8
        LD_LOCAL         R2, 68   # 0x15fe
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1602
        ANDI             R1, R2, -2   # 0x1606
        SETP_NE_NPI      P0, R0, R1, 20   # 0x160a
        LD_LOCAL         R7, 48   # 0x160e
        LD_LOCAL         R14, 72   # 0x1612
        BRA_PRED         0, L1338   # 0x1616
        LD_LOCAL         R15, 88   # 0x161a
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x161e
        MOVI             R1, 4095   # 0x1622
        SETP_LT_NP       P0, R0, R1, R3   # 0x1626
        LD_LOCAL         R8, 96   # 0x162a
        LD_LOCAL         R11, 92   # 0x162e
        BRA_PRED         0, L16f8   # 0x1632
        SETP_EQ_NPI      P0, R0, R2, 21   # 0x1636
        MOVI             R1, 9   # 0x163a
        MOVI             R2, 8   # 0x163e
        MOV_P            R1, 0, R2, R0, R0   # 0x1642
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1646
        SHLI             R2, R2, 16   # 0x164a
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x164e
        SHRI             R5, R4, 16   # 0x1652
        C_OR             R2, R5   # 0x1656
        MOVI             R5, 65535   # 0x1658
        C_AND            R4, R5   # 0x165c
        ADD              R3, R4, R3, R0   # 0x165e
        SZ_GLOBAL_ST_8   R1, R2, R3, 0, 0   # 0x1662
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1666
        C_BRA            L1708   # 0x166a
L166c:  LD_LOCAL         R2, 68   # 0x166c
        SETP_NE_NPI      P0, R0, R2, 11   # 0x1670
        BRA_PRED         0, L16cc   # 0x1674
        SETP_NE_NPI      P0, R0, R0, 2   # 0x1678
        BRA_PRED         0, L16cc   # 0x167c
        LD_LOCAL         R0, 72   # 0x1680
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1684
        LD_LOCAL         R1, 48   # 0x1688
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x168c
        LD_LOCAL         R0, 76   # 0x1690
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1694
        LD_LOCAL         R1, 80   # 0x1698
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x169c
        C_MOV            R1, R9   # 0x16a0
        C_MOV            R2, R10   # 0x16a2
        CALL             R14, 128391   # 0x16a4
        LD_LOCAL         R15, 32   # 0x16a8
        LD_LOCAL         R10, 40   # 0x16ac
        LD_LOCAL         R9, 36   # 0x16b0
        MOVI             R0, 7   # 0x16b4
L16b8:  ADDI             R15, R15, -1   # 0x16b8
L16bc:  LD_PRED_LOCAL    1, 56   # 0x16bc
        LD_LOCAL         R6, 52   # 0x16c0
        BRA_PRED         4, L136e   # 0x16c4
        BRA              L19b6   # 0x16c8
L16cc:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x16cc
        LD_LOCAL         R7, 48   # 0x16d0
        LD_LOCAL         R14, 72   # 0x16d4
        BRA_PRED         0, L17e8   # 0x16d8
        SETP_NE_NPI      P0, R0, R0, 1   # 0x16dc
        LD_LOCAL         R6, 52   # 0x16e0
        BRA_PRED         0, L199a   # 0x16e4
        MOVI             R0, 0   # 0x16e8
        LD_PRED_LOCAL    1, 60   # 0x16ec
        BRA_PRED         4, L136e   # 0x16f0
        BRA              L19b6   # 0x16f4
L16f8:  ADDI48           R1, R10, 27324   # 0x16f8
        LD_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x16fe
        C_ADDI           R2, 1   # 0x1702
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1704
L1708:  ADDI             R1, R3, 1   # 0x1708
        ST_GLOBAL_IDX    R1, R9, R15, 0, 0   # 0x170c
        MOVI48           R2, 4294967293   # 0x1710
        C_SUB            R2, R3   # 0x1716
        MOVI             R4, 4094   # 0x1718
        SETP_LT_NP       P0, R0, R4, R3   # 0x171c
        BRA_PRED         0, L1748   # 0x1720
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x1724
        SHLI             R3, R3, 16   # 0x1728
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x172c
        SHRI             R5, R4, 16   # 0x1730
        C_OR             R3, R5   # 0x1734
        MOVI             R5, 65535   # 0x1736
        C_AND            R4, R5   # 0x173a
        C_ADD            R4, R1   # 0x173c
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x173e
        LD_GLOBAL_IDX    R4, R9, R15, 0, 0   # 0x1742
        C_BRA            L175a   # 0x1746
L1748:  ADDI48           R3, R10, 27324   # 0x1748
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x174e
        C_ADDI           R4, 1   # 0x1752
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x1754
        C_MOV            R4, R1   # 0x1758
L175a:  ADDI             R3, R4, 1   # 0x175a
        ST_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x175e
        MOVI             R5, 4094   # 0x1762
        SETP_LT_NP       P0, R0, R5, R4   # 0x1766
        BRA_PRED         0, L1796   # 0x176a
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x176e
        SHLI             R4, R4, 16   # 0x1772
        LD_GLOBAL_IDX    R5, R9, R11, 0, 0   # 0x1776
        SHRI             R6, R5, 16   # 0x177a
        C_OR             R4, R6   # 0x177e
        MOVI             R6, 65535   # 0x1780
        C_AND            R5, R6   # 0x1784
        ADD              R3, R5, R3, R0   # 0x1786
        C_SHRI           R2, 8   # 0x178a
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x178c
        LD_GLOBAL_IDX    R3, R9, R15, 0, 0   # 0x1790
        C_BRA            L17a6   # 0x1794
L1796:  ADDI48           R2, R10, 27324   # 0x1796
        LD_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x179c
        C_ADDI           R4, 1   # 0x17a0
        ST_GLOBAL_IDX    R4, R9, R2, 0, 0   # 0x17a2
L17a6:  ADDI             R2, R3, 1   # 0x17a6
        ST_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17aa
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x17ae
        MOVI             R0, 4094   # 0x17b2
        SETP_LT_NP       P0, R0, R0, R3   # 0x17b6
        BRA_PRED         0, L1320   # 0x17ba
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x17be
        SHLI             R0, R0, 16   # 0x17c2
        LD_GLOBAL_IDX    R1, R9, R11, 0, 0   # 0x17c6
        SHRI             R3, R1, 16   # 0x17ca
        C_OR             R0, R3   # 0x17ce
        MOVI             R3, 65535   # 0x17d0
        C_AND            R1, R3   # 0x17d4
        C_ADD            R1, R2   # 0x17d6
        MOVI             R2, 5   # 0x17d8
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x17dc
        LD_GLOBAL_IDX    R2, R9, R15, 0, 0   # 0x17e0
        BRA              L1330   # 0x17e4
L17e8:  ADDI48           R0, R1, 17660   # 0x17e8
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x17ee
        C_ADDI           R2, 1   # 0x17f2
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x17f4
        LD_LOCAL         R3, 68   # 0x17f8
        SETP_NE_NPI      P0, R0, R3, 14   # 0x17fc
        BRA_PRED         0, L1838   # 0x1800
        LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1804
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1808
        LD_LOCAL         R0, 76   # 0x180c
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1810
        LD_LOCAL         R1, 80   # 0x1814
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1818
        C_MOV            R1, R9   # 0x181c
        C_MOV            R2, R10   # 0x181e
        CALL             R14, 128201   # 0x1820
        LD_LOCAL         R15, 32   # 0x1824
        LD_LOCAL         R10, 40   # 0x1828
        LD_LOCAL         R9, 36   # 0x182c
        MOVI             R0, 6   # 0x1830
        BRA              L16bc   # 0x1834
L1838:  ADDI48           R1, R1, 17656   # 0x1838
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x183e
        SETP_LT_NPI      P0, R0, R3, 0   # 0x1842
        LD_LOCAL         R6, 52   # 0x1846
        LD_LOCAL         R11, 92   # 0x184a
        BRA_PRED         0, L198e   # 0x184e
        LD_LOCAL         R8, 88   # 0x1852
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x1856
        MOVI             R3, 4095   # 0x185a
        SETP_LT_NP       P0, R0, R3, R2   # 0x185e
        BRA_PRED         0, L1894   # 0x1862
        LD_LOCAL         R3, 96   # 0x1866
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x186a
        SHLI             R3, R3, 16   # 0x186e
        LD_GLOBAL_IDX    R4, R9, R11, 0, 0   # 0x1872
        SHRI             R5, R4, 16   # 0x1876
        C_OR             R3, R5   # 0x187a
        MOVI             R5, 65535   # 0x187c
        C_AND            R4, R5   # 0x1880
        ADD              R2, R4, R2, R0   # 0x1882
        MOVI             R4, 10   # 0x1886
        SZ_GLOBAL_ST_8   R4, R3, R2, 0, 0   # 0x188a
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x188e
        C_BRA            L18a4   # 0x1892
L1894:  ADDI48           R3, R10, 27324   # 0x1894
        LD_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x189a
        C_ADDI           R4, 1   # 0x189e
        ST_GLOBAL_IDX    R4, R9, R3, 0, 0   # 0x18a0
L18a4:  C_ADDI           R2, 1   # 0x18a4
        ST_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18a6
        ADDI48           R4, R10, 23172   # 0x18aa
        LD_GLOBAL_IDX    R3, R9, R4, 0, 0   # 0x18b0
        MOVI             R5, 511   # 0x18b4
        SETP_LT_NP       P0, R0, R5, R3   # 0x18b8
        BRA_PRED         0, L18dc   # 0x18bc
        ADDI             R5, R3, 1   # 0x18c0
        ST_GLOBAL_IDX    R5, R9, R4, 0, 0   # 0x18c4
        C_SHLI           R3, 2   # 0x18c8
        ADD              R3, R10, R3, R0   # 0x18ca
        ADDI48           R3, R3, 21124   # 0x18ce
        ST_GLOBAL_IDX    R2, R9, R3, 0, 0   # 0x18d4
        LD_GLOBAL_IDX    R2, R9, R8, 0, 0   # 0x18d8
L18dc:  LD_LOCAL         R8, 96   # 0x18dc
        MOVI             R3, 4095   # 0x18e0
        SETP_LT_NP       P0, R0, R3, R2   # 0x18e4
        BRA_PRED         0, L191e   # 0x18e8
        LD_GLOBAL_IDX    R3, R9, R11, 0, 0   # 0x18ec
        MOVI             R4, 65535   # 0x18f0
        AND              R4, R3, R4, R0   # 0x18f4
        SHRI             R3, R3, 16   # 0x18f8
        LD_GLOBAL_IDX    R5, R9, R8, 0, 0   # 0x18fc
        SHLI             R5, R5, 16   # 0x1900
        OR               R3, R5, R3, R0   # 0x1904
        ADD              R2, R4, R2, R0   # 0x1908
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x190c
        SZ_GLOBAL_ST_8   R1, R3, R2, 0, 0   # 0x1910
        LD_LOCAL         R5, 88   # 0x1914
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1918
        C_BRA            L1932   # 0x191c
L191e:  ADDI48           R1, R10, 27324   # 0x191e
        LD_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x1924
        C_ADDI           R3, 1   # 0x1928
        ST_GLOBAL_IDX    R3, R9, R1, 0, 0   # 0x192a
        LD_LOCAL         R5, 88   # 0x192e
L1932:  ADDI             R1, R2, 1   # 0x1932
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1936
        MOVI             R3, 4094   # 0x193a
        SETP_LT_NP       P0, R0, R3, R2   # 0x193e
        BRA_PRED         0, L1974   # 0x1942
        LD_GLOBAL_IDX    R2, R9, R11, 0, 0   # 0x1946
        MOVI             R3, 65535   # 0x194a
        AND              R3, R2, R3, R0   # 0x194e
        SHRI             R2, R2, 16   # 0x1952
        LD_GLOBAL_IDX    R4, R9, R8, 0, 0   # 0x1956
        SHLI             R4, R4, 16   # 0x195a
        OR               R2, R4, R2, R0   # 0x195e
        ADD              R1, R3, R1, R0   # 0x1962
        LD_GLOBAL_IDX    R3, R9, R0, 0, 0   # 0x1966
        SZ_GLOBAL_ST_8   R3, R2, R1, 0, 0   # 0x196a
        LD_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x196e
        C_BRA            L1984   # 0x1972
L1974:  ADDI48           R2, R10, 27324   # 0x1974
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x197a
        C_ADDI           R3, 1   # 0x197e
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1980
L1984:  C_ADDI           R1, 1   # 0x1984
        ST_GLOBAL_IDX    R1, R9, R5, 0, 0   # 0x1986
        LD_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x198a
L198e:  LD_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x198e
        SETP_LE_NP       P0, R0, R2, R0   # 0x1992
        BRA_PRED         0, L1a72   # 0x1996
L199a:  ADDI48           R0, R10, 27324   # 0x199a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19a0
        C_ADDI           R1, 1   # 0x19a4
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x19a6
        MOVI             R0, 1   # 0x19aa
        LD_PRED_LOCAL    1, 56   # 0x19ae
        BRA_PRED         4, L136e   # 0x19b2
L19b6:  ADDI             R3, R15, -1   # 0x19b6
        C_SHLI           R15, 4   # 0x19ba
        LD_LOCAL         R0, 64   # 0x19bc
        ADD              R13, R0, R15, R0   # 0x19c0
L19c4:  C_MOV            R0, R3   # 0x19c4
        C_SHLI           R0, 4   # 0x19c6
        C_ADD            R0, R10   # 0x19c8
        ADDI48           R0, R0, 17664   # 0x19ca
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x19d0
        MOVI             R1, 1   # 0x19d4
        ANDI             R2, R0, -2   # 0x19d8
        SETP_EQ_NPI      P0, R0, R2, 20   # 0x19dc
        BRA_PRED         0, L1a08   # 0x19e0
        ADDI             R1, R0, -22   # 0x19e4
        MOVI             R2, 15   # 0x19e8
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x19ec
        MOVI             R1, 0   # 0x19f0
        BRA_PRED         0, L1a08   # 0x19f4
        ADDI             R2, R0, -19   # 0x19f8
        SETP_LT_U_NPI    P0, R0, R0, 25   # 0x19fc
        MOVI             R1, 1   # 0x1a00
        MOV_P            R1, 0, R2, R0, R0   # 0x1a04
L1a08:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x1a08
        BRA_PRED         0, L1a36   # 0x1a0c
        C_MOV            R1, R9   # 0x1a10
        C_MOV            R2, R10   # 0x1a12
        ST_LOCAL         R3, 32   # 0x1a14
        C_MOV            R3, R9   # 0x1a18
        C_MOV            R4, R13   # 0x1a1a
        CALL             R14, 129115   # 0x1a1c
        LD_LOCAL         R3, 32   # 0x1a20
        LD_LOCAL         R10, 40   # 0x1a24
        LD_LOCAL         R9, 36   # 0x1a28
        ADDI             R13, R13, -16   # 0x1a2c
        ADDI             R3, R3, -1   # 0x1a30
        C_BRA            L19c4   # 0x1a34
L1a36:  SETP_NE_NPI      P0, R0, R3, 0   # 0x1a36
        LD_LOCAL         R6, 52   # 0x1a3a
        BRA_PRED         0, L1a56   # 0x1a3e
        LD_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1a42
        MOVI             R0, 1   # 0x1a46
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x1a4a
        MOVI             R15, 1   # 0x1a4e
        BRA_PRED         0, L136e   # 0x1a52
L1a56:  ADDI             R15, R3, 1   # 0x1a56
        ADDI48           R0, R10, 27324   # 0x1a5a
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a60
        C_ADDI           R1, 1   # 0x1a64
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a66
        MOVI             R0, 1   # 0x1a6a
        BRA              L136e   # 0x1a6e
L1a72:  C_SUB            R0, R2   # 0x1a72
        ST_GLOBAL_IDX    R0, R9, R6, 0, 0   # 0x1a74
        SETP_LT_NPI      P0, R0, R0, 96   # 0x1a78
        BRA_PRED         0, L1a92   # 0x1a7c
        ADDI48           R0, R10, 27324   # 0x1a80
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a86
        C_ADDI           R1, 1   # 0x1a8a
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1a8c
        C_BRA            L1ac4   # 0x1a90
L1a92:  ADDI             R1, R0, 1   # 0x1a92
        ST_GLOBAL_IDX    R1, R9, R6, 0, 0   # 0x1a96
        MOVI             R1, 12   # 0x1a9a
        MADLO            R0, R0, R1, R10   # 0x1a9e
        ADDI48           R1, R0, 19208   # 0x1aa2
        MOVI             R2, 0   # 0x1aa8
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1aac
        ADDI48           R1, R0, 19204   # 0x1ab0
        ST_GLOBAL_IDX    R2, R9, R1, 0, 0   # 0x1ab6
        ADDI48           R0, R0, 19200   # 0x1aba
        ST_GLOBAL_IDX    R2, R9, R0, 0, 0   # 0x1ac0
L1ac4:  LD_GLOBAL_IDX    R0, R9, R14, 0, 0   # 0x1ac4
        ST_GLOBAL_IDX    R0, R9, R7, 0, 0   # 0x1ac8
        LD_LOCAL         R0, 76   # 0x1acc
        LD_GLOBAL_IDX    R0, R9, R0, 0, 0   # 0x1ad0
        LD_LOCAL         R1, 80   # 0x1ad4
        ST_GLOBAL_IDX    R0, R9, R1, 0, 0   # 0x1ad8
        C_MOV            R1, R9   # 0x1adc
        C_MOV            R2, R10   # 0x1ade
        CALL             R14, 127849   # 0x1ae0
        LD_LOCAL         R10, 40   # 0x1ae4
        LD_LOCAL         R9, 36   # 0x1ae8
        MOVI             R0, 7   # 0x1aec
        LD_LOCAL         R15, 32   # 0x1af0
        BRA              L16b8   # 0x1af4
L1af8:  SETP_EQ_NPI      P0, R0, R0, 6   # 0x1af8
        LD_LOCAL         R11, 48   # 0x1afc
        BRA_PRED         0, L0f1e   # 0x1b00
        C_BRA            L1b88   # 0x1b04
L1b06:  ADDI48           R2, R10, 27324   # 0x1b06
        LD_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1b0c
        C_ADDI           R3, 1   # 0x1b10
        ST_GLOBAL_IDX    R3, R9, R2, 0, 0   # 0x1b12
        LD_LOCAL         R5, 88   # 0x1b16
L1b1a:  ADDI             R2, R0, 1   # 0x1b1a
        ST_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1b1e
        MOVI             R3, 4094   # 0x1b22
        SETP_LT_NP       P0, R0, R3, R0   # 0x1b26
        BRA_PRED         0, L1b58   # 0x1b2a
        LD_GLOBAL_IDX    R0, R9, R8, 0, 0   # 0x1b2e
        SHLI             R0, R0, 16   # 0x1b32
        LD_GLOBAL_IDX    R3, R9, R12, 0, 0   # 0x1b36
        SHRI             R4, R3, 16   # 0x1b3a
        C_OR             R0, R4   # 0x1b3e
        MOVI             R4, 65535   # 0x1b40
        C_AND            R3, R4   # 0x1b44
        ADD              R2, R3, R2, R0   # 0x1b46
        LD_GLOBAL_IDX    R1, R9, R1, 0, 16   # 0x1b4a
        SZ_GLOBAL_ST_8   R1, R0, R2, 0, 0   # 0x1b4e
        LD_GLOBAL_IDX    R2, R9, R5, 0, 0   # 0x1b52
        C_BRA            L1b68   # 0x1b56
L1b58:  ADDI48           R0, R10, 27324   # 0x1b58
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b5e
        C_ADDI           R1, 1   # 0x1b62
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b64
L1b68:  ADDI             R0, R2, 1   # 0x1b68
        ST_GLOBAL_IDX    R0, R9, R5, 0, 0   # 0x1b6c
        LD_GLOBAL_IDX    R2, R9, R14, 0, 0   # 0x1b70
        BRA              L10f0   # 0x1b74
L1b78:  ADDI48           R0, R10, 27324   # 0x1b78
        LD_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b7e
        C_ADDI           R1, 1   # 0x1b82
        ST_GLOBAL_IDX    R1, R9, R0, 0, 0   # 0x1b84
L1b88:  LD_LOCAL         R14, 84   # 0x1b88
        C_RET            224   # 0x1b8c
        ST_LOCAL         R14, 164   # 0x1b8e
        ST_LOCAL         R3, 160   # 0x1b92
        ST_LOCAL         R1, 128   # 0x1b96
        ADDI48           R0, R2, 16384   # 0x1b9a
        MOVI             R3, 0   # 0x1ba0
        ST_GLOBAL_IDX    R3, R1, R0, 0, 0   # 0x1ba4
        ADDI48           R0, R2, 27284   # 0x1ba8
        ST_LOCAL         R0, 148   # 0x1bae
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bb2
        ADDI48           R3, R2, 16388   # 0x1bb6
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bbc
        ADDI48           R0, R2, 27292   # 0x1bc0
        ST_LOCAL         R0, 152   # 0x1bc6
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bca
        ADDI48           R3, R2, 16392   # 0x1bce
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bd4
        ADDI48           R0, R2, 27336   # 0x1bd8
        ST_LOCAL         R0, 140   # 0x1bde
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1be2
        ADDI48           R3, R2, 27328   # 0x1be6
        ST_LOCAL         R3, 136   # 0x1bec
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1bf0
        ADDI48           R0, R2, 27340   # 0x1bf4
        ST_LOCAL         R0, 144   # 0x1bfa
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1bfe
        ADDI48           R3, R2, 27332   # 0x1c02
        ST_LOCAL         R3, 124   # 0x1c08
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1c0c
        ADDI48           R3, R2, 27288   # 0x1c10
        ST_LOCAL         R2, 132   # 0x1c16
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1c1a
        C_ADDI           R0, 1   # 0x1c1e
        ST_LOCAL         R3, 156   # 0x1c20
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1c24
        CALL             R14, 127685   # 0x1c28
        LD_LOCAL         R11, 136   # 0x1c2c
        LD_LOCAL         R10, 128   # 0x1c30
        LD_LOCAL         R9, 132   # 0x1c34
        ADDI48           R0, R9, 27324   # 0x1c38
        ST_LOCAL         R0, 120   # 0x1c3e
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c42
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1c46
        BRA_PRED         4, L1c54   # 0x1c4a
L1c4e:  LD_LOCAL         R14, 164   # 0x1c4e
        C_RET            224   # 0x1c52
L1c54:  MOVI             R13, 20   # 0x1c54
        MOVI             R14, 65535   # 0x1c58
        MOVI             R15, 4094   # 0x1c5c
        MOVI48           R8, 4294967295   # 0x1c60
        MOVI             R7, 1   # 0x1c66
        C_BRA            L1c7c   # 0x1c6a
L1c6c:  LD_LOCAL         R0, 120   # 0x1c6c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1c70
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1c74
        BRA_PRED         4, L1c4e   # 0x1c78
L1c7c:  LD_GLOBAL_IDX    R4, R10, R11, 0, 0   # 0x1c7c
        SETP_EQ_NPI      P0, R0, R4, 12   # 0x1c80
        BRA_PRED         0, L1cc8   # 0x1c84
        SETP_NE_NPI      P0, R0, R4, 13   # 0x1c88
        ADDI48           R6, R9, 27360   # 0x1c8c
        ADDI48           R5, R9, 27352   # 0x1c92
        ADDI48           R0, R9, 27356   # 0x1c98
        ST_LOCAL         R0, 100   # 0x1c9e
        ST_LOCAL         R6, 108   # 0x1ca2
        ST_LOCAL         R5, 104   # 0x1ca6
        BRA_PRED         0, L1ce6   # 0x1caa
        MADLO            R0, R7, R13, R9   # 0x1cae
        ADDI48           R0, R0, 16364   # 0x1cb2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1cb8
        SETP_LT_U_NPI    P0, R0, R0, 2   # 0x1cbc
        BRA_PRED         4, L1cd0   # 0x1cc0
        BRA              L2666   # 0x1cc4
L1cc8:  SETP_LT_NPI      P0, R0, R7, 64   # 0x1cc8
        BRA_PRED         0, L1d32   # 0x1ccc
L1cd0:  MOVI             R0, 1   # 0x1cd0
        LD_LOCAL         R1, 120   # 0x1cd4
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1cd8
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x1cdc
        BRA_PRED         4, L2cba   # 0x1ce0
        C_BRA            L1c6c   # 0x1ce4
L1ce6:  ST_LOCAL         R7, 116   # 0x1ce6
        MOVI             R0, 3   # 0x1cea
        SETP_LT_NP       P0, R0, R0, R4   # 0x1cee
        LD_LOCAL         R1, 140   # 0x1cf2
        LD_LOCAL         R7, 124   # 0x1cf6
        BRA_PRED         4, L1dc4   # 0x1cfa
        SETP_EQ_NPI      P0, R0, R4, 4   # 0x1cfe
        BRA_PRED         0, L1d16   # 0x1d02
        SETP_EQ_NPI      P0, R0, R4, 7   # 0x1d06
        BRA_PRED         0, L1f10   # 0x1d0a
        SETP_NE_NPI      P0, R0, R4, 6   # 0x1d0e
        BRA_PRED         0, L2010   # 0x1d12
L1d16:  LD_LOCAL         R0, 116   # 0x1d16
        SETP_LT_NPI      P0, R0, R0, 64   # 0x1d1a
        BRA_PRED         0, L1f7c   # 0x1d1e
        MOVI             R0, 1   # 0x1d22
        LD_LOCAL         R1, 120   # 0x1d26
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d2a
        BRA              L2eb6   # 0x1d2e
L1d32:  MADLO            R0, R7, R13, R9   # 0x1d32
        ADDI48           R1, R0, 16384   # 0x1d36
        MOVI             R2, 1   # 0x1d3c
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x1d40
        LD_LOCAL         R1, 148   # 0x1d44
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d48
        ADDI48           R2, R0, 16388   # 0x1d4c
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1d52
        ADDI48           R0, R0, 16392   # 0x1d56
        LD_LOCAL         R1, 152   # 0x1d5c
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x1d60
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x1d64
        LD_LOCAL         R0, 140   # 0x1d68
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d6c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1d70
        LD_LOCAL         R0, 144   # 0x1d74
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1d78
        LD_LOCAL         R1, 124   # 0x1d7c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d80
        LD_LOCAL         R1, 156   # 0x1d84
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d88
        C_ADDI           R0, 1   # 0x1d8c
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1d8e
        C_MOV            R1, R10   # 0x1d92
        C_MOV            R2, R9   # 0x1d94
        ST_LOCAL         R7, 116   # 0x1d96
        CALL             R14, 127500   # 0x1d9a
        LD_LOCAL         R7, 116   # 0x1d9e
        MOVI48           R8, 4294967295   # 0x1da2
        MOVI             R15, 4094   # 0x1da8
        MOVI             R14, 65535   # 0x1dac
        MOVI             R13, 20   # 0x1db0
        LD_LOCAL         R11, 136   # 0x1db4
        LD_LOCAL         R10, 128   # 0x1db8
        LD_LOCAL         R9, 132   # 0x1dbc
        BRA              L22f6   # 0x1dc0
L1dc4:  SETP_EQ_NPI      P0, R0, R4, 2   # 0x1dc4
        BRA_PRED         0, L1fe4   # 0x1dc8
        SETP_EQ_NPI      P0, R0, R4, 3   # 0x1dcc
        BRA_PRED         4, L2010   # 0x1dd0
        LD_LOCAL         R0, 144   # 0x1dd4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1dd8
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1ddc
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1de0
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1de4
        C_MOV            R1, R10   # 0x1de8
        C_MOV            R2, R9   # 0x1dea
        CALL             R14, 127459   # 0x1dec
        LD_LOCAL         R11, 136   # 0x1df0
        LD_LOCAL         R10, 128   # 0x1df4
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1df8
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x1dfc
        BRA_PRED         4, L2308   # 0x1e00
        LD_LOCAL         R0, 144   # 0x1e04
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e08
        LD_LOCAL         R2, 124   # 0x1e0c
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x1e10
        ST_LOCAL         R1, 112   # 0x1e14
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x1e18
        LD_LOCAL         R0, 140   # 0x1e1c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e20
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1e24
        C_MOV            R1, R10   # 0x1e28
        LD_LOCAL         R2, 132   # 0x1e2a
        CALL             R14, 127426   # 0x1e2e
        LD_LOCAL         R11, 136   # 0x1e32
        LD_LOCAL         R10, 128   # 0x1e36
        LD_GLOBAL_IDX    R12, R10, R11, 0, 0   # 0x1e3a
        SETP_NE_NPI      P0, R0, R12, 16   # 0x1e3e
        BRA_PRED         0, L1e88   # 0x1e42
        LD_LOCAL         R0, 140   # 0x1e46
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e4a
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1e4e
        LD_LOCAL         R0, 144   # 0x1e52
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1e56
        LD_LOCAL         R1, 124   # 0x1e5a
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1e5e
        C_MOV            R1, R10   # 0x1e62
        LD_LOCAL         R2, 132   # 0x1e64
        ST_LOCAL         R12, 168   # 0x1e68
        CALL             R14, 127395   # 0x1e6c
        LD_LOCAL         R1, 128   # 0x1e70
        LD_LOCAL         R2, 132   # 0x1e74
        CALL             R14, 129059   # 0x1e78
        LD_LOCAL         R12, 168   # 0x1e7c
        LD_LOCAL         R11, 136   # 0x1e80
        LD_LOCAL         R10, 128   # 0x1e84
L1e88:  MOVI             R0, 24   # 0x1e88
        LD_LOCAL         R1, 112   # 0x1e8c
        LD_LOCAL         R9, 132   # 0x1e90
        MADLO            R0, R1, R0, R9   # 0x1e94
        LD_LOCAL         R3, 152   # 0x1e98
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x1e9c
        ADDI             R2, R1, 1   # 0x1ea0
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x1ea4
        LD_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x1ea8
        SETP_EQ_NPI      P0, R0, R3, 2   # 0x1eac
        LD_LOCAL         R7, 124   # 0x1eb0
        MOVI             R13, 20   # 0x1eb4
        MOVI             R14, 65535   # 0x1eb8
        MOVI             R15, 4094   # 0x1ebc
        MOVI48           R8, 4294967295   # 0x1ec0
        LD_LOCAL         R6, 108   # 0x1ec6
        BRA_PRED         0, L1efe   # 0x1eca
        SETP_NE_NPI      P0, R0, R3, 4   # 0x1ece
        BRA_PRED         0, L1eea   # 0x1ed2
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x1ed6
        LD_LOCAL         R5, 156   # 0x1eda
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x1ede
        SETP_NE_NP       P0, R0, R4, R5   # 0x1ee2
        BRA_PRED         4, L1efe   # 0x1ee6
L1eea:  LD_LOCAL         R4, 148   # 0x1eea
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x1eee
        MOVI             R5, 256   # 0x1ef2
        SETP_LT_NP       P0, R0, R4, R5   # 0x1ef6
        BRA_PRED         0, L24b6   # 0x1efa
L1efe:  LD_LOCAL         R4, 120   # 0x1efe
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1f02
        C_ADDI           R3, 1   # 0x1f06
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x1f08
        BRA              L2518   # 0x1f0c
L1f10:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f10
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f14
        LD_LOCAL         R0, 144   # 0x1f18
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f1c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f20
        C_MOV            R1, R10   # 0x1f24
        C_MOV            R2, R9   # 0x1f26
        CALL             R14, 127301   # 0x1f28
        LD_LOCAL         R1, 128   # 0x1f2c
        LD_LOCAL         R2, 132   # 0x1f30
        CALL             R14, 128965   # 0x1f34
        LD_LOCAL         R6, 108   # 0x1f38
        LD_LOCAL         R10, 128   # 0x1f3c
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x1f40
        MOVI             R0, 4095   # 0x1f44
        SETP_LT_NP       P0, R0, R0, R1   # 0x1f48
        BRA_PRED         0, L210c   # 0x1f4c
        LD_LOCAL         R0, 100   # 0x1f50
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f54
        SHLI             R0, R0, 16   # 0x1f58
        LD_LOCAL         R5, 104   # 0x1f5c
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x1f60
        SHRI             R3, R2, 16   # 0x1f64
        C_OR             R0, R3   # 0x1f68
        MOVI             R14, 65535   # 0x1f6a
        C_AND            R2, R14   # 0x1f6e
        ADD              R1, R2, R1, R0   # 0x1f70
        MOVI             R2, 11   # 0x1f74
        BRA              L20e6   # 0x1f78
L1f7c:  ST_LOCAL         R4, 168   # 0x1f7c
        LD_LOCAL         R0, 144   # 0x1f80
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x1f84
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1f88
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1f8c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x1f90
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x1f94
        ST_LOCAL         R0, 112   # 0x1f98
        C_MOV            R1, R10   # 0x1f9c
        C_MOV            R2, R9   # 0x1f9e
        CALL             R14, 127241   # 0x1fa0
        LD_LOCAL         R3, 136   # 0x1fa4
        LD_LOCAL         R1, 128   # 0x1fa8
        LD_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1fac
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x1fb0
        BRA_PRED         4, L2140   # 0x1fb4
        LD_LOCAL         R0, 140   # 0x1fb8
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1fbc
        ST_GLOBAL_IDX    R0, R1, R3, 0, 0   # 0x1fc0
        LD_LOCAL         R0, 144   # 0x1fc4
        LD_GLOBAL_IDX    R0, R1, R0, 0, 0   # 0x1fc8
        LD_LOCAL         R2, 124   # 0x1fcc
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x1fd0
        LD_LOCAL         R2, 132   # 0x1fd4
        CALL             R14, 127213   # 0x1fd8
        LD_LOCAL         R1, 128   # 0x1fdc
        BRA              L214e   # 0x1fe0
L1fe4:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x1fe4
        SETP_NE_NPI      P0, R0, R0, 16   # 0x1fe8
        BRA_PRED         0, L2010   # 0x1fec
        LD_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x1ff0
        MOVI             R1, 24   # 0x1ff4
        MADLO            R0, R0, R1, R9   # 0x1ff8
        LD_GLOBAL_IDX    R1, R10, R0, 0, 12   # 0x1ffc
        SETP_NE_NPI      P0, R0, R1, 4   # 0x2000
        BRA_PRED         0, L2344   # 0x2004
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x2008
        BRA              L2354   # 0x200c
L2010:  ANDI             R0, R4, -2   # 0x2010
        SETP_NE_NPI      P0, R0, R0, 8   # 0x2014
        BRA_PRED         0, L2096   # 0x2018
        LD_LOCAL         R1, 116   # 0x201c
L2020:  C_MOV            R3, R1   # 0x2020
        SETP_LT_NPI      P0, R0, R3, 2   # 0x2022
        BRA_PRED         0, L2334   # 0x2026
        ADDI             R1, R3, -1   # 0x202a
        MADLO            R0, R1, R13, R9   # 0x202e
        ADDI48           R2, R0, 16384   # 0x2032
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2038
        SETP_EQ_NPI      P0, R0, R2, 4   # 0x203c
        BRA_PRED         4, L2020   # 0x2040
        SETP_NE_NPI      P0, R0, R4, 9   # 0x2044
        ST_LOCAL         R3, 112   # 0x2048
        BRA_PRED         0, L247c   # 0x204c
        ADDI48           R0, R0, 16392   # 0x2050
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2056
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x205a
        MOVI             R1, 4095   # 0x205e
        SETP_LT_NP       P0, R0, R1, R2   # 0x2062
        LD_LOCAL         R8, 100   # 0x2066
        BRA_PRED         0, L2cc6   # 0x206a
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x206e
        SHLI             R1, R1, 16   # 0x2072
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2076
        SHRI             R4, R3, 16   # 0x207a
        C_OR             R1, R4   # 0x207e
        C_AND            R3, R14   # 0x2080
        ADD              R2, R3, R2, R0   # 0x2082
        MOVI             R3, 7   # 0x2086
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x208a
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x208e
        BRA              L2cd2   # 0x2092
L2096:  SETP_EQ_NPI      P0, R0, R4, 15   # 0x2096
        BRA_PRED         0, L25ec   # 0x209a
        C_MOV            R1, R10   # 0x209e
        C_MOV            R2, R9   # 0x20a0
        CALL             R14, 128782   # 0x20a2
        LD_LOCAL         R6, 108   # 0x20a6
        LD_LOCAL         R10, 128   # 0x20aa
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x20ae
        MOVI             R0, 4095   # 0x20b2
        SETP_LT_NP       P0, R0, R0, R1   # 0x20b6
        BRA_PRED         0, L210c   # 0x20ba
        LD_LOCAL         R0, 100   # 0x20be
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x20c2
        SHLI             R0, R0, 16   # 0x20c6
        LD_LOCAL         R5, 104   # 0x20ca
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x20ce
        SHRI             R3, R2, 16   # 0x20d2
        C_OR             R0, R3   # 0x20d6
        MOVI             R14, 65535   # 0x20d8
        C_AND            R2, R14   # 0x20dc
        ADD              R1, R2, R1, R0   # 0x20de
        MOVI             R2, 5   # 0x20e2
L20e6:  SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x20e6
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x20ea
        LD_LOCAL         R9, 132   # 0x20ee
        LD_LOCAL         R11, 136   # 0x20f2
        LD_LOCAL         R7, 124   # 0x20f6
        MOVI             R13, 20   # 0x20fa
        MOVI             R15, 4094   # 0x20fe
        MOVI48           R8, 4294967295   # 0x2102
        BRA              L25e4   # 0x2108
L210c:  LD_LOCAL         R2, 120   # 0x210c
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2110
        C_ADDI           R0, 1   # 0x2114
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x2116
        LD_LOCAL         R9, 132   # 0x211a
        LD_LOCAL         R11, 136   # 0x211e
        LD_LOCAL         R7, 124   # 0x2122
        MOVI             R13, 20   # 0x2126
        MOVI             R14, 65535   # 0x212a
        MOVI             R15, 4094   # 0x212e
        MOVI48           R8, 4294967295   # 0x2132
        LD_LOCAL         R5, 104   # 0x2138
        BRA              L25e4   # 0x213c
L2140:  LD_LOCAL         R2, 120   # 0x2140
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2144
        C_ADDI           R0, 1   # 0x2148
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x214a
L214e:  LD_LOCAL         R2, 132   # 0x214e
        CALL             R14, 128694   # 0x2152
        LD_LOCAL         R10, 128   # 0x2156
        LD_LOCAL         R11, 136   # 0x215a
        LD_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x215e
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x2162
        BRA_PRED         4, L219a   # 0x2166
        LD_LOCAL         R0, 140   # 0x216a
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x216e
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2172
        LD_LOCAL         R0, 144   # 0x2176
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x217a
        LD_LOCAL         R1, 124   # 0x217e
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2182
        C_MOV            R1, R10   # 0x2186
        LD_LOCAL         R2, 132   # 0x2188
        CALL             R14, 126995   # 0x218c
        LD_LOCAL         R11, 136   # 0x2190
        LD_LOCAL         R10, 128   # 0x2194
        C_BRA            L21a8   # 0x2198
L219a:  LD_LOCAL         R1, 120   # 0x219a
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x219e
        C_ADDI           R0, 1   # 0x21a2
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x21a4
L21a8:  MOVI             R13, 20   # 0x21a8
        MOVI             R14, 65535   # 0x21ac
        MOVI             R15, 4094   # 0x21b0
        MOVI48           R8, 4294967295   # 0x21b4
        LD_LOCAL         R7, 116   # 0x21ba
        LD_LOCAL         R6, 108   # 0x21be
        LD_LOCAL         R5, 104   # 0x21c2
        LD_LOCAL         R0, 168   # 0x21c6
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x21ca
        MOVI             R1, 4   # 0x21ce
        MOVI             R0, 2   # 0x21d2
        MOV_P            R1, 0, R0, R0, R0   # 0x21d6
        LD_LOCAL         R9, 132   # 0x21da
        MADLO            R0, R7, R13, R9   # 0x21de
        ADDI48           R2, R0, 16384   # 0x21e2
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x21e8
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x21ec
        MOVI             R1, 4095   # 0x21f0
        SETP_LT_NP       P0, R0, R1, R3   # 0x21f4
        BRA_PRED         0, L2224   # 0x21f8
        LD_LOCAL         R1, 100   # 0x21fc
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2200
        SHLI             R1, R1, 16   # 0x2204
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2208
        SHRI             R4, R2, 16   # 0x220c
        C_OR             R1, R4   # 0x2210
        C_AND            R2, R14   # 0x2212
        C_ADD            R2, R3   # 0x2214
        MOVI             R3, 6   # 0x2216
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x221a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x221e
        C_BRA            L2232   # 0x2222
L2224:  LD_LOCAL         R2, 120   # 0x2224
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2228
        C_ADDI           R1, 1   # 0x222c
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x222e
L2232:  ADDI             R1, R3, 1   # 0x2232
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2236
        MOVI48           R2, 4294967293   # 0x223a
        C_SUB            R2, R3   # 0x2240
        SETP_LT_NP       P0, R0, R15, R3   # 0x2242
        BRA_PRED         0, L226e   # 0x2246
        LD_LOCAL         R3, 100   # 0x224a
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x224e
        SHLI             R3, R3, 16   # 0x2252
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2256
        SHRI             R5, R4, 16   # 0x225a
        C_OR             R3, R5   # 0x225e
        C_AND            R4, R14   # 0x2260
        C_ADD            R4, R1   # 0x2262
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2264
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2268
        C_BRA            L227e   # 0x226c
L226e:  LD_LOCAL         R4, 120   # 0x226e
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2272
        C_ADDI           R3, 1   # 0x2276
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2278
        C_MOV            R4, R1   # 0x227c
L227e:  ADDI             R3, R4, 1   # 0x227e
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2282
        SETP_LT_NP       P0, R0, R15, R4   # 0x2286
        BRA_PRED         0, L22be   # 0x228a
        LD_LOCAL         R4, 100   # 0x228e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2292
        SHLI             R4, R4, 16   # 0x2296
        LD_LOCAL         R5, 104   # 0x229a
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x229e
        SHRI             R6, R5, 16   # 0x22a2
        C_OR             R4, R6   # 0x22a6
        LD_LOCAL         R6, 108   # 0x22a8
        C_AND            R5, R14   # 0x22ac
        ADD              R3, R5, R3, R0   # 0x22ae
        C_SHRI           R2, 8   # 0x22b2
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x22b4
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x22b8
        C_BRA            L22cc   # 0x22bc
L22be:  LD_LOCAL         R4, 120   # 0x22be
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x22c2
        C_ADDI           R2, 1   # 0x22c6
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x22c8
L22cc:  LD_LOCAL         R4, 112   # 0x22cc
        ADDI             R2, R3, 1   # 0x22d0
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x22d4
        ADDI48           R2, R0, 16396   # 0x22d8
        ST_GLOBAL_IDX    R8, R10, R2, 0, 0   # 0x22de
        ADDI48           R2, R0, 16392   # 0x22e2
        ST_GLOBAL_IDX    R4, R10, R2, 0, 0   # 0x22e8
        ADDI48           R0, R0, 16388   # 0x22ec
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x22f2
L22f6:  MOVI             R0, 3   # 0x22f6
        C_ADDI           R7, 1   # 0x22fa
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x22fc
        BRA_PRED         4, L2cba   # 0x2300
        BRA              L1c6c   # 0x2304
L2308:  LD_LOCAL         R1, 120   # 0x2308
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x230c
        C_ADDI           R0, 1   # 0x2310
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2312
        MOVI             R0, 1   # 0x2316
        LD_LOCAL         R9, 132   # 0x231a
        MOVI             R13, 20   # 0x231e
        MOVI             R14, 65535   # 0x2322
        MOVI             R15, 4094   # 0x2326
        MOVI48           R8, 4294967295   # 0x232a
        BRA              L2eb6   # 0x2330
L2334:  LD_LOCAL         R0, 120   # 0x2334
        MOVI             R1, 1   # 0x2338
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x233c
        BRA              L2eaa   # 0x2340
L2344:  LD_LOCAL         R0, 120   # 0x2344
        MOVI             R1, 1   # 0x2348
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x234c
        MOVI             R0, 0   # 0x2350
L2354:  ST_LOCAL         R0, 112   # 0x2354
        LD_LOCAL         R1, 144   # 0x2358
        MOVI             R0, 16   # 0x235c
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2360
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2364
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2368
        C_MOV            R1, R10   # 0x236c
        C_MOV            R2, R9   # 0x236e
        CALL             R14, 126753   # 0x2370
        LD_LOCAL         R0, 128   # 0x2374
        LD_LOCAL         R1, 140   # 0x2378
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x237c
        LD_LOCAL         R1, 128   # 0x2380
        LD_LOCAL         R2, 136   # 0x2384
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x2388
        LD_LOCAL         R0, 128   # 0x238c
        LD_LOCAL         R1, 144   # 0x2390
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x2394
        LD_LOCAL         R1, 128   # 0x2398
        LD_LOCAL         R2, 124   # 0x239c
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x23a0
        LD_LOCAL         R1, 128   # 0x23a4
        LD_LOCAL         R2, 132   # 0x23a8
        CALL             R14, 126723   # 0x23ac
        LD_LOCAL         R1, 128   # 0x23b0
        LD_LOCAL         R2, 132   # 0x23b4
        CALL             R14, 128387   # 0x23b8
        LD_LOCAL         R10, 128   # 0x23bc
        LD_LOCAL         R6, 108   # 0x23c0
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x23c4
        MOVI             R1, 4095   # 0x23c8
        SETP_LT_NP       P0, R0, R1, R0   # 0x23cc
        BRA_PRED         0, L2410   # 0x23d0
        LD_LOCAL         R1, 100   # 0x23d4
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x23d8
        SHLI             R1, R1, 16   # 0x23dc
        LD_LOCAL         R5, 104   # 0x23e0
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x23e4
        SHRI             R3, R2, 16   # 0x23e8
        C_OR             R1, R3   # 0x23ec
        MOVI             R14, 65535   # 0x23ee
        C_AND            R2, R14   # 0x23f2
        ADD              R0, R2, R0, R0   # 0x23f4
        MOVI             R2, 4   # 0x23f8
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x23fc
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2400
        MOVI             R15, 4094   # 0x2404
        MOVI48           R8, 4294967295   # 0x2408
        C_BRA            L2430   # 0x240e
L2410:  LD_LOCAL         R2, 120   # 0x2410
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2414
        C_ADDI           R1, 1   # 0x2418
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x241a
        MOVI             R14, 65535   # 0x241e
        MOVI             R15, 4094   # 0x2422
        MOVI48           R8, 4294967295   # 0x2426
        LD_LOCAL         R5, 104   # 0x242c
L2430:  ADDI             R1, R0, 1   # 0x2430
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2434
        SETP_LT_NP       P0, R0, R15, R0   # 0x2438
        LD_LOCAL         R9, 132   # 0x243c
        LD_LOCAL         R11, 136   # 0x2440
        LD_LOCAL         R7, 124   # 0x2444
        MOVI             R13, 20   # 0x2448
        BRA_PRED         0, L25d6   # 0x244c
        LD_LOCAL         R0, 100   # 0x2450
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2454
        SHLI             R0, R0, 16   # 0x2458
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x245c
        SHRI             R3, R2, 16   # 0x2460
        C_OR             R0, R3   # 0x2464
        C_AND            R2, R14   # 0x2466
        ADD              R1, R2, R1, R0   # 0x2468
        LD_LOCAL         R2, 112   # 0x246c
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x2470
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2474
        BRA              L25e4   # 0x2478
L247c:  LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x247c
        MOVI             R1, 4095   # 0x2480
        SETP_LT_NP       P0, R0, R1, R3   # 0x2484
        LD_LOCAL         R8, 100   # 0x2488
        BRA_PRED         0, L2d0a   # 0x248c
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2490
        SHLI             R1, R1, 16   # 0x2494
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2498
        SHRI             R4, R2, 16   # 0x249c
        C_OR             R1, R4   # 0x24a0
        C_AND            R2, R14   # 0x24a2
        C_ADD            R2, R3   # 0x24a4
        MOVI             R3, 7   # 0x24a6
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x24aa
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x24ae
        BRA              L2d16   # 0x24b2
L24b6:  ADDI             R5, R4, 1   # 0x24b6
        LD_LOCAL         R6, 148   # 0x24ba
        ST_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x24be
        LD_LOCAL         R6, 108   # 0x24c2
        C_SHLI           R4, 4   # 0x24c6
        ADD              R4, R9, R4, R0   # 0x24c8
        ADDI48           R5, R4, 12292   # 0x24cc
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x24d2
        ADDI48           R3, R4, 12288   # 0x24d6
        LD_LOCAL         R5, 112   # 0x24dc
        ST_GLOBAL_IDX    R5, R10, R3, 0, 0   # 0x24e0
        LD_GLOBAL_IDX    R3, R10, R0, 0, 16   # 0x24e4
        ADDI48           R5, R4, 12296   # 0x24e8
        ST_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x24ee
        ADDI48           R3, R4, 12300   # 0x24f2
        LD_GLOBAL_IDX    R4, R10, R0, 0, 20   # 0x24f8
        ST_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x24fc
        ST_GLOBAL_IDX    R1, R10, R0, 0, 16   # 0x2500
        MOVI             R3, 4   # 0x2504
        ST_GLOBAL_IDX    R3, R10, R0, 0, 12   # 0x2508
        LD_LOCAL         R3, 156   # 0x250c
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2510
        ST_GLOBAL_IDX    R3, R10, R0, 0, 20   # 0x2514
L2518:  ADDI48           R3, R9, 27296   # 0x2518
        LD_GLOBAL_IDX    R4, R10, R3, 0, 0   # 0x251e
        SETP_LT_NP       P0, R0, R1, R4   # 0x2522
        LD_LOCAL         R5, 104   # 0x2526
        BRA_PRED         0, L2532   # 0x252a
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x252e
L2532:  MOVI             R2, 255   # 0x2532
        SETP_LT_NP       P0, R0, R1, R2   # 0x2536
        BRA_PRED         0, L254c   # 0x253a
        LD_LOCAL         R2, 120   # 0x253e
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2542
        C_ADDI           R1, 1   # 0x2546
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2548
L254c:  SETP_NE_NPI      P0, R0, R12, 16   # 0x254c
        BRA_PRED         0, L25ec   # 0x2550
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2554
        MOVI             R1, 4095   # 0x2558
        SETP_LT_NP       P0, R0, R1, R2   # 0x255c
        BRA_PRED         0, L258e   # 0x2560
        LD_LOCAL         R1, 100   # 0x2564
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2568
        SHLI             R1, R1, 16   # 0x256c
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2570
        SHRI             R4, R3, 16   # 0x2574
        C_OR             R1, R4   # 0x2578
        C_AND            R3, R14   # 0x257a
        ADD              R2, R3, R2, R0   # 0x257c
        MOVI             R3, 4   # 0x2580
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2584
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2588
        C_BRA            L259c   # 0x258c
L258e:  LD_LOCAL         R3, 120   # 0x258e
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2592
        C_ADDI           R1, 1   # 0x2596
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2598
L259c:  ADDI             R1, R2, 1   # 0x259c
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25a0
        SETP_LT_NP       P0, R0, R15, R2   # 0x25a4
        BRA_PRED         0, L25d6   # 0x25a8
        LD_LOCAL         R2, 100   # 0x25ac
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x25b0
        SHLI             R2, R2, 16   # 0x25b4
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x25b8
        SHRI             R4, R3, 16   # 0x25bc
        C_OR             R2, R4   # 0x25c0
        C_AND            R3, R14   # 0x25c2
        ADD              R1, R3, R1, R0   # 0x25c4
        LD_GLOBAL_IDX    R0, R10, R0, 0, 16   # 0x25c8
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x25cc
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x25d0
        C_BRA            L25e4   # 0x25d4
L25d6:  LD_LOCAL         R2, 120   # 0x25d6
        LD_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x25da
        C_ADDI           R0, 1   # 0x25de
        ST_GLOBAL_IDX    R0, R10, R2, 0, 0   # 0x25e0
L25e4:  ADDI             R0, R1, 1   # 0x25e4
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x25e8
L25ec:  LD_GLOBAL_IDX    R2, R10, R11, 0, 0   # 0x25ec
        SETP_EQ_NPI      P0, R0, R2, 15   # 0x25f0
        BRA_PRED         4, L2648   # 0x25f4
        LD_LOCAL         R0, 140   # 0x25f8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x25fc
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2600
        LD_LOCAL         R0, 144   # 0x2604
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2608
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x260c
        C_MOV            R1, R10   # 0x2610
        ST_LOCAL         R2, 112   # 0x2612
        C_MOV            R2, R9   # 0x2616
        CALL             R14, 126413   # 0x2618
        LD_LOCAL         R2, 112   # 0x261c
        LD_LOCAL         R5, 104   # 0x2620
        LD_LOCAL         R6, 108   # 0x2624
        MOVI48           R8, 4294967295   # 0x2628
        MOVI             R15, 4094   # 0x262e
        MOVI             R14, 65535   # 0x2632
        MOVI             R13, 20   # 0x2636
        LD_LOCAL         R11, 136   # 0x263a
        LD_LOCAL         R10, 128   # 0x263e
        LD_LOCAL         R9, 132   # 0x2642
        C_BRA            L2656   # 0x2646
L2648:  LD_LOCAL         R1, 120   # 0x2648
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x264c
        C_ADDI           R0, 1   # 0x2650
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2652
L2656:  LD_LOCAL         R7, 116   # 0x2656
        MOVI             R0, 1   # 0x265a
        SETP_NE_NPI      P0, R0, R2, 15   # 0x265e
        BRA_PRED         0, L2cb2   # 0x2662
L2666:  LD_LOCAL         R12, 124   # 0x2666
L266a:  MADLO            R0, R7, R13, R9   # 0x266a
        ST_LOCAL         R0, 112   # 0x266e
        ADDI48           R0, R0, 16364   # 0x2672
        LD_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2678
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x267c
        BRA_PRED         0, L26de   # 0x2680
        SETP_EQ_NPI      P0, R0, R1, 2   # 0x2684
        BRA_PRED         0, L28e2   # 0x2688
        SETP_EQ_NPI      P0, R0, R1, 4   # 0x268c
        BRA_PRED         4, L29e4   # 0x2690
        LD_LOCAL         R0, 112   # 0x2694
        ADDI48           R0, R0, 16372   # 0x2698
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x269e
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x26a2
        MOVI             R1, 4095   # 0x26a6
        SETP_LT_NP       P0, R0, R1, R2   # 0x26aa
        BRA_PRED         0, L2928   # 0x26ae
        LD_LOCAL         R1, 100   # 0x26b2
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x26b6
        SHLI             R1, R1, 16   # 0x26ba
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x26be
        SHRI             R4, R3, 16   # 0x26c2
        C_OR             R1, R4   # 0x26c6
        C_AND            R3, R14   # 0x26c8
        ADD              R2, R3, R2, R0   # 0x26ca
        MOVI             R3, 7   # 0x26ce
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x26d2
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x26d6
        BRA              L2936   # 0x26da
L26de:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x26de
        MOVI             R0, 6   # 0x26e2
        SETP_NE_NPI      P0, R0, R1, 13   # 0x26e6
        BRA_PRED         0, L2a48   # 0x26ea
        LD_LOCAL         R0, 140   # 0x26ee
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x26f2
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x26f6
        LD_LOCAL         R0, 144   # 0x26fa
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x26fe
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2702
        C_MOV            R1, R10   # 0x2706
        C_MOV            R2, R9   # 0x2708
        ST_LOCAL         R7, 116   # 0x270a
        CALL             R14, 126290   # 0x270e
        LD_LOCAL         R5, 104   # 0x2712
        LD_LOCAL         R7, 116   # 0x2716
        MOVI48           R8, 4294967295   # 0x271a
        MOVI             R15, 4094   # 0x2720
        MOVI             R14, 65535   # 0x2724
        LD_LOCAL         R10, 128   # 0x2728
        LD_LOCAL         R9, 132   # 0x272c
        LD_LOCAL         R0, 112   # 0x2730
        ADDI48           R0, R0, 16368   # 0x2734
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x273a
        LD_LOCAL         R1, 148   # 0x273e
        LD_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x2742
        SETP_LE_NP       P0, R0, R2, R0   # 0x2746
        BRA_PRED         0, L2848   # 0x274a
        SUB              R1, R2, R0, R0   # 0x274e
        C_ANDI           R1, 1   # 0x2752
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2754
        C_MOV            R1, R2   # 0x2758
        MOVI             R6, 24   # 0x275a
        BRA_PRED         4, L27aa   # 0x275e
        ADDI             R1, R2, -1   # 0x2762
        C_MOV            R3, R1   # 0x2766
        C_SHLI           R3, 4   # 0x2768
        ADD              R3, R9, R3, R0   # 0x276a
        ADDI48           R4, R3, 12288   # 0x276e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2774
        MADLO            R4, R4, R6, R9   # 0x2778
        ADDI48           R5, R3, 12292   # 0x277c
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2782
        ST_GLOBAL_IDX    R5, R10, R4, 0, 12   # 0x2786
        ADDI48           R5, R3, 12296   # 0x278a
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2790
        ST_GLOBAL_IDX    R5, R10, R4, 0, 16   # 0x2794
        LD_LOCAL         R5, 104   # 0x2798
        ADDI48           R3, R3, 12300   # 0x279c
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x27a2
        ST_GLOBAL_IDX    R3, R10, R4, 0, 20   # 0x27a6
L27aa:  ADDI             R3, R0, 1   # 0x27aa
        SETP_EQ_NP       P0, R0, R2, R3   # 0x27ae
        BRA_PRED         0, L2840   # 0x27b2
L27b6:  C_MOV            R2, R1   # 0x27b6
        C_SHLI           R2, 4   # 0x27b8
        C_ADD            R2, R9   # 0x27ba
        ADDI48           R3, R2, 12272   # 0x27bc
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x27c2
        MADLO            R3, R3, R6, R9   # 0x27c6
        ADDI48           R4, R2, 12276   # 0x27ca
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x27d0
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x27d4
        ADDI48           R4, R2, 12280   # 0x27d8
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x27de
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x27e2
        ADDI48           R2, R2, 12284   # 0x27e6
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x27ec
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x27f0
        ADDI             R1, R1, -2   # 0x27f4
        C_MOV            R2, R1   # 0x27f8
        C_SHLI           R2, 4   # 0x27fa
        ADD              R2, R9, R2, R0   # 0x27fc
        ADDI48           R3, R2, 12288   # 0x2800
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2806
        MADLO            R3, R3, R6, R9   # 0x280a
        ADDI48           R4, R2, 12292   # 0x280e
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2814
        ST_GLOBAL_IDX    R4, R10, R3, 0, 12   # 0x2818
        ADDI48           R4, R2, 12296   # 0x281c
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2822
        ST_GLOBAL_IDX    R4, R10, R3, 0, 16   # 0x2826
        ADDI48           R2, R2, 12300   # 0x282a
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2830
        ST_GLOBAL_IDX    R2, R10, R3, 0, 20   # 0x2834
        SETP_LT_NP       P0, R0, R0, R1   # 0x2838
        BRA_PRED         0, L27b6   # 0x283c
L2840:  LD_LOCAL         R1, 148   # 0x2840
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2844
L2848:  LD_LOCAL         R0, 112   # 0x2848
        ADDI48           R0, R0, 16372   # 0x284c
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2852
        LD_LOCAL         R1, 152   # 0x2856
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x285a
        LD_LOCAL         R1, 156   # 0x285e
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2862
        ADDI             R0, R0, -1   # 0x2866
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x286a
        MOVI             R0, 7   # 0x286e
        ADDI             R7, R7, -1   # 0x2872
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2876
        LD_LOCAL         R11, 136   # 0x287a
        LD_LOCAL         R12, 124   # 0x287e
        MOVI             R13, 20   # 0x2882
        LD_LOCAL         R6, 108   # 0x2886
        BRA_PRED         0, L2a48   # 0x288a
        C_MOV            R1, R10   # 0x288e
        C_MOV            R2, R9   # 0x2890
        MOVI             R3, 0   # 0x2892
        CALL             R14, 126692   # 0x2896
        LD_LOCAL         R6, 108   # 0x289a
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x289e
        MOVI             R1, 4095   # 0x28a2
        SETP_LT_NP       P0, R0, R1, R0   # 0x28a6
        BRA_PRED         0, L2c48   # 0x28aa
        LD_LOCAL         R4, 100   # 0x28ae
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x28b2
        SHLI             R1, R1, 16   # 0x28b6
        LD_LOCAL         R5, 104   # 0x28ba
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x28be
        SHRI             R3, R2, 16   # 0x28c2
        C_OR             R1, R3   # 0x28c6
        MOVI             R14, 65535   # 0x28c8
        C_AND            R2, R14   # 0x28cc
        ADD              R0, R2, R0, R0   # 0x28ce
        MOVI             R2, 11   # 0x28d2
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x28d6
        LD_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x28da
        BRA              L2c62   # 0x28de
L28e2:  LD_GLOBAL_IDX    R1, R10, R11, 0, 0   # 0x28e2
        SETP_NE_NPI      P0, R0, R1, 5   # 0x28e6
        BRA_PRED         0, L29e4   # 0x28ea
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x28ee
        MOVI             R1, 4095   # 0x28f2
        SETP_LT_NP       P0, R0, R1, R3   # 0x28f6
        BRA_PRED         0, L2ade   # 0x28fa
        LD_LOCAL         R8, 100   # 0x28fe
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2902
        SHLI             R1, R1, 16   # 0x2906
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x290a
        SHRI             R4, R2, 16   # 0x290e
        C_OR             R1, R4   # 0x2912
        C_AND            R2, R14   # 0x2914
        C_ADD            R2, R3   # 0x2916
        MOVI             R3, 7   # 0x2918
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x291c
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2920
        BRA              L2af0   # 0x2924
L2928:  LD_LOCAL         R3, 120   # 0x2928
        LD_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x292c
        C_ADDI           R1, 1   # 0x2930
        ST_GLOBAL_IDX    R1, R10, R3, 0, 0   # 0x2932
L2936:  ADDI             R1, R2, 1   # 0x2936
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x293a
        SETP_LT_NP       P0, R0, R15, R2   # 0x293e
        C_SUB            R0, R2   # 0x2942
        ADDI             R0, R0, -3   # 0x2944
        BRA_PRED         0, L2972   # 0x2948
        LD_LOCAL         R2, 100   # 0x294c
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2950
        SHLI             R2, R2, 16   # 0x2954
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2958
        SHRI             R4, R3, 16   # 0x295c
        C_OR             R2, R4   # 0x2960
        C_AND            R3, R14   # 0x2962
        ADD              R1, R3, R1, R0   # 0x2964
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2968
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x296c
        C_BRA            L2980   # 0x2970
L2972:  LD_LOCAL         R3, 120   # 0x2972
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2976
        C_ADDI           R2, 1   # 0x297a
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x297c
L2980:  ADDI             R2, R1, 1   # 0x2980
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2984
        SETP_LT_NP       P0, R0, R15, R1   # 0x2988
        BRA_PRED         0, L29b8   # 0x298c
        LD_LOCAL         R1, 100   # 0x2990
        LD_GLOBAL_IDX    R1, R10, R1, 0, 0   # 0x2994
        SHLI             R1, R1, 16   # 0x2998
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x299c
        SHRI             R4, R3, 16   # 0x29a0
        C_OR             R1, R4   # 0x29a4
        C_AND            R3, R14   # 0x29a6
        ADD              R2, R3, R2, R0   # 0x29a8
        C_SHRI           R0, 8   # 0x29ac
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x29ae
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x29b2
        C_BRA            L29c6   # 0x29b6
L29b8:  LD_LOCAL         R1, 120   # 0x29b8
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29bc
        C_ADDI           R0, 1   # 0x29c0
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x29c2
L29c6:  ADDI             R0, R2, 1   # 0x29c6
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x29ca
        LD_LOCAL         R0, 112   # 0x29ce
        ADDI48           R0, R0, 16376   # 0x29d2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x29d8
        SETP_LT_NPI      P0, R0, R0, 0   # 0x29dc
        BRA_PRED         4, L2a76   # 0x29e0
L29e4:  LD_LOCAL         R0, 112   # 0x29e4
        ADDI48           R0, R0, 16368   # 0x29e8
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x29ee
        SETP_LT_NP       P0, R0, R15, R0   # 0x29f2
        BRA_PRED         0, L2a40   # 0x29f6
        LD_LOCAL         R4, 100   # 0x29fa
        LD_GLOBAL_IDX    R1, R10, R4, 0, 0   # 0x29fe
        SHLI             R1, R1, 16   # 0x2a02
        LD_GLOBAL_IDX    R2, R10, R5, 0, 0   # 0x2a06
        SHRI             R3, R2, 16   # 0x2a0a
        C_OR             R1, R3   # 0x2a0e
        C_AND            R2, R14   # 0x2a10
        C_ADD            R2, R0   # 0x2a12
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2a14
        C_SUB            R3, R0   # 0x2a18
        ADDI             R3, R3, -2   # 0x2a1a
        SZ_GLOBAL_ST_8   R3, R1, R2, 0, 0   # 0x2a1e
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2a22
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2a26
        SHLI             R2, R2, 16   # 0x2a2a
        SHRI             R4, R1, 16   # 0x2a2e
        C_OR             R2, R4   # 0x2a32
        C_AND            R1, R14   # 0x2a34
        ADD              R0, R1, R0, R0   # 0x2a36
        C_SHRI           R3, 8   # 0x2a3a
        SZ_GLOBAL_ST_8   R3, R2, R0, 0, 1   # 0x2a3c
L2a40:  MOVI             R0, 0   # 0x2a40
        ADDI             R7, R7, -1   # 0x2a44
L2a48:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2a48
        BRA_PRED         0, L266a   # 0x2a4c
        SETP_EQ_NPI      P0, R0, R0, 7   # 0x2a50
        BRA_PRED         0, L266a   # 0x2a54
        BRA              L2ca6   # 0x2a58
L2a5c:  C_SHLI           R2, 8   # 0x2a5c
        OR               R0, R2, R1, R0   # 0x2a5e
        SHLI             R1, R0, 16   # 0x2a62
        SRAI             R1, R1, 16   # 0x2a66
        SETP_LT_NP       P0, R0, R8, R1   # 0x2a6a
        LD_LOCAL         R5, 104   # 0x2a6e
        BRA_PRED         4, L29e4   # 0x2a72
L2a76:  LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2a76
        LD_LOCAL         R2, 100   # 0x2a7a
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2a7e
        SHLI             R2, R2, 16   # 0x2a82
        SHRI             R3, R1, 16   # 0x2a86
        OR               R3, R2, R3, R0   # 0x2a8a
        C_AND            R1, R14   # 0x2a8e
        ADD              R4, R1, R0, R0   # 0x2a90
        SZ_GLOBAL_LD_U8  R1, R3, R4, 0, 0   # 0x2a94
        SZ_GLOBAL_LD_U8  R2, R3, R4, 0, 1   # 0x2a98
        SETP_LT_U_NP     P0, R0, R15, R0   # 0x2a9c
        BRA_PRED         0, L2a5c   # 0x2aa0
        LD_GLOBAL_IDX    R5, R10, R6, 0, 0   # 0x2aa4
        C_SUB            R5, R0   # 0x2aa8
        ADDI             R5, R5, -2   # 0x2aaa
        SZ_GLOBAL_ST_8   R5, R3, R4, 0, 0   # 0x2aae
        LD_LOCAL         R3, 104   # 0x2ab2
        LD_GLOBAL_IDX    R3, R10, R3, 0, 0   # 0x2ab6
        LD_LOCAL         R4, 100   # 0x2aba
        LD_GLOBAL_IDX    R4, R10, R4, 0, 0   # 0x2abe
        SHLI             R4, R4, 16   # 0x2ac2
        SHRI             R6, R3, 16   # 0x2ac6
        C_OR             R4, R6   # 0x2aca
        LD_LOCAL         R6, 108   # 0x2acc
        C_AND            R3, R14   # 0x2ad0
        ADD              R0, R3, R0, R0   # 0x2ad2
        C_SHRI           R5, 8   # 0x2ad6
        SZ_GLOBAL_ST_8   R5, R4, R0, 0, 1   # 0x2ad8
        C_BRA            L2a5c   # 0x2adc
L2ade:  LD_LOCAL         R2, 120   # 0x2ade
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2ae2
        C_ADDI           R1, 1   # 0x2ae6
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2ae8
        LD_LOCAL         R8, 100   # 0x2aec
L2af0:  ADDI             R1, R3, 1   # 0x2af0
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2af4
        MOVI48           R2, 4294967293   # 0x2af8
        C_SUB            R2, R3   # 0x2afe
        SETP_LT_NP       P0, R0, R15, R3   # 0x2b00
        BRA_PRED         0, L2b28   # 0x2b04
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2b08
        SHLI             R3, R3, 16   # 0x2b0c
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2b10
        SHRI             R5, R4, 16   # 0x2b14
        C_OR             R3, R5   # 0x2b18
        C_AND            R4, R14   # 0x2b1a
        C_ADD            R4, R1   # 0x2b1c
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2b1e
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2b22
        C_BRA            L2b38   # 0x2b26
L2b28:  LD_LOCAL         R4, 120   # 0x2b28
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2b2c
        C_ADDI           R3, 1   # 0x2b30
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2b32
        C_MOV            R4, R1   # 0x2b36
L2b38:  ADDI             R3, R4, 1   # 0x2b38
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2b3c
        SETP_LT_NP       P0, R0, R15, R4   # 0x2b40
        BRA_PRED         0, L2b74   # 0x2b44
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2b48
        SHLI             R4, R4, 16   # 0x2b4c
        LD_LOCAL         R5, 104   # 0x2b50
        LD_GLOBAL_IDX    R5, R10, R5, 0, 0   # 0x2b54
        SHRI             R6, R5, 16   # 0x2b58
        C_OR             R4, R6   # 0x2b5c
        LD_LOCAL         R6, 108   # 0x2b5e
        C_AND            R5, R14   # 0x2b62
        ADD              R3, R5, R3, R0   # 0x2b64
        C_SHRI           R2, 8   # 0x2b68
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2b6a
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2b6e
        C_BRA            L2b82   # 0x2b72
L2b74:  LD_LOCAL         R4, 120   # 0x2b74
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2b78
        C_ADDI           R2, 1   # 0x2b7c
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2b7e
L2b82:  ST_LOCAL         R7, 116   # 0x2b82
        ADDI             R4, R3, 1   # 0x2b86
        ST_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2b8a
        LD_LOCAL         R2, 112   # 0x2b8e
        ADDI48           R2, R2, 16368   # 0x2b92
        LD_GLOBAL_IDX    R3, R10, R2, 0, 0   # 0x2b98
        SETP_LT_NP       P0, R0, R15, R3   # 0x2b9c
        BRA_PRED         0, L2be6   # 0x2ba0
        LD_GLOBAL_IDX    R5, R10, R8, 0, 0   # 0x2ba4
        SHLI             R5, R5, 16   # 0x2ba8
        LD_LOCAL         R15, 104   # 0x2bac
        LD_GLOBAL_IDX    R6, R10, R15, 0, 0   # 0x2bb0
        SHRI             R7, R6, 16   # 0x2bb4
        C_OR             R5, R7   # 0x2bb8
        C_AND            R6, R14   # 0x2bba
        C_ADD            R6, R3   # 0x2bbc
        C_SUB            R4, R3   # 0x2bbe
        ADDI             R4, R4, -2   # 0x2bc0
        SZ_GLOBAL_ST_8   R4, R5, R6, 0, 0   # 0x2bc4
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2bc8
        LD_GLOBAL_IDX    R6, R10, R8, 0, 0   # 0x2bcc
        SHLI             R6, R6, 16   # 0x2bd0
        SHRI             R7, R5, 16   # 0x2bd4
        C_OR             R6, R7   # 0x2bd8
        C_AND            R5, R14   # 0x2bda
        ADD              R3, R5, R3, R0   # 0x2bdc
        C_SHRI           R4, 8   # 0x2be0
        SZ_GLOBAL_ST_8   R4, R6, R3, 0, 1   # 0x2be2
L2be6:  ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2be6
        MOVI             R1, 3   # 0x2bea
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2bee
        LD_LOCAL         R0, 140   # 0x2bf2
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2bf6
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2bfa
        LD_LOCAL         R0, 144   # 0x2bfe
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2c02
        ST_GLOBAL_IDX    R0, R10, R12, 0, 0   # 0x2c06
        C_MOV            R1, R10   # 0x2c0a
        C_MOV            R2, R9   # 0x2c0c
        CALL             R14, 125650   # 0x2c0e
        MOVI             R14, 65535   # 0x2c12
        LD_LOCAL         R12, 124   # 0x2c16
        LD_LOCAL         R11, 136   # 0x2c1a
        LD_LOCAL         R10, 128   # 0x2c1e
        LD_LOCAL         R9, 132   # 0x2c22
        MOVI             R0, 6   # 0x2c26
        MOVI             R13, 20   # 0x2c2a
        MOVI             R15, 4094   # 0x2c2e
        MOVI48           R8, 4294967295   # 0x2c32
        LD_LOCAL         R7, 116   # 0x2c38
        LD_LOCAL         R6, 108   # 0x2c3c
        LD_LOCAL         R5, 104   # 0x2c40
        BRA              L2a48   # 0x2c44
L2c48:  LD_LOCAL         R2, 120   # 0x2c48
        LD_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c4c
        C_ADDI           R1, 1   # 0x2c50
        ST_GLOBAL_IDX    R1, R10, R2, 0, 0   # 0x2c52
        MOVI             R14, 65535   # 0x2c56
        LD_LOCAL         R5, 104   # 0x2c5a
        LD_LOCAL         R4, 100   # 0x2c5e
L2c62:  C_ADDI           R0, 1   # 0x2c62
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2c64
        LD_GLOBAL_IDX    R0, R10, R4, 0, 0   # 0x2c68
        SHLI             R0, R0, 16   # 0x2c6c
        LD_GLOBAL_IDX    R1, R10, R5, 0, 0   # 0x2c70
        SHRI             R2, R1, 16   # 0x2c74
        C_OR             R0, R2   # 0x2c78
        ADDI48           R2, R9, 27296   # 0x2c7a
        LD_GLOBAL_IDX    R2, R10, R2, 0, 0   # 0x2c80
        C_AND            R1, R14   # 0x2c84
        LD_LOCAL         R3, 160   # 0x2c86
        C_ADD            R1, R3   # 0x2c8a
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 2   # 0x2c8c
        MOVI             R7, 0   # 0x2c90
        MOVI             R0, 1   # 0x2c94
        MOVI             R15, 4094   # 0x2c98
        MOVI48           R8, 4294967295   # 0x2c9c
        BRA              L2a48   # 0x2ca2
L2ca6:  SETP_NE_NPI      P0, R0, R0, 6   # 0x2ca6
        BRA_PRED         0, L2cb2   # 0x2caa
        MOVI             R0, 0   # 0x2cae
L2cb2:  SETP_EQ_NPI      P0, R0, R0, 3   # 0x2cb2
        BRA_PRED         0, L1c6c   # 0x2cb6
L2cba:  SETP_NE_NPI      P0, R0, R0, 0   # 0x2cba
        BRA_PRED         4, L1c6c   # 0x2cbe
        BRA              L1c4e   # 0x2cc2
L2cc6:  LD_LOCAL         R1, 120   # 0x2cc6
        MOVI             R3, 1   # 0x2cca
        ST_GLOBAL_IDX    R3, R10, R1, 0, 0   # 0x2cce
L2cd2:  ADDI             R1, R2, 1   # 0x2cd2
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2cd6
        SETP_LT_NP       P0, R0, R15, R2   # 0x2cda
        C_SUB            R0, R2   # 0x2cde
        ADDI             R0, R0, -3   # 0x2ce0
        BRA_PRED         0, L2d4e   # 0x2ce4
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2ce8
        SHLI             R2, R2, 16   # 0x2cec
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2cf0
        SHRI             R4, R3, 16   # 0x2cf4
        C_OR             R2, R4   # 0x2cf8
        C_AND            R3, R14   # 0x2cfa
        ADD              R1, R3, R1, R0   # 0x2cfc
        SZ_GLOBAL_ST_8   R0, R2, R1, 0, 0   # 0x2d00
        LD_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2d04
        C_BRA            L2d5c   # 0x2d08
L2d0a:  LD_LOCAL         R1, 120   # 0x2d0a
        MOVI             R2, 1   # 0x2d0e
        ST_GLOBAL_IDX    R2, R10, R1, 0, 0   # 0x2d12
L2d16:  ADDI             R1, R3, 1   # 0x2d16
        ST_GLOBAL_IDX    R1, R10, R6, 0, 0   # 0x2d1a
        MOVI48           R2, 4294967293   # 0x2d1e
        C_SUB            R2, R3   # 0x2d24
        SETP_LT_NP       P0, R0, R15, R3   # 0x2d26
        BRA_PRED         0, L2d90   # 0x2d2a
        LD_GLOBAL_IDX    R3, R10, R8, 0, 0   # 0x2d2e
        SHLI             R3, R3, 16   # 0x2d32
        LD_GLOBAL_IDX    R4, R10, R5, 0, 0   # 0x2d36
        SHRI             R5, R4, 16   # 0x2d3a
        C_OR             R3, R5   # 0x2d3e
        C_AND            R4, R14   # 0x2d40
        C_ADD            R4, R1   # 0x2d42
        SZ_GLOBAL_ST_8   R2, R3, R4, 0, 0   # 0x2d44
        LD_GLOBAL_IDX    R4, R10, R6, 0, 0   # 0x2d48
        C_BRA            L2da0   # 0x2d4c
L2d4e:  LD_LOCAL         R3, 120   # 0x2d4e
        LD_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2d52
        C_ADDI           R2, 1   # 0x2d56
        ST_GLOBAL_IDX    R2, R10, R3, 0, 0   # 0x2d58
L2d5c:  ADDI             R2, R1, 1   # 0x2d5c
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2d60
        SETP_LT_NP       P0, R0, R15, R1   # 0x2d64
        BRA_PRED         0, L2dde   # 0x2d68
        LD_GLOBAL_IDX    R1, R10, R8, 0, 0   # 0x2d6c
        SHLI             R1, R1, 16   # 0x2d70
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2d74
        SHRI             R4, R3, 16   # 0x2d78
        C_OR             R1, R4   # 0x2d7c
        C_AND            R3, R14   # 0x2d7e
        ADD              R2, R3, R2, R0   # 0x2d80
        C_SHRI           R0, 8   # 0x2d84
        SZ_GLOBAL_ST_8   R0, R1, R2, 0, 0   # 0x2d86
        LD_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2d8a
        C_BRA            L2dec   # 0x2d8e
L2d90:  LD_LOCAL         R4, 120   # 0x2d90
        LD_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2d94
        C_ADDI           R3, 1   # 0x2d98
        ST_GLOBAL_IDX    R3, R10, R4, 0, 0   # 0x2d9a
        C_MOV            R4, R1   # 0x2d9e
L2da0:  ADDI             R3, R4, 1   # 0x2da0
        ST_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2da4
        SETP_LT_NP       P0, R0, R15, R4   # 0x2da8
        BRA_PRED         0, L2dfa   # 0x2dac
        LD_GLOBAL_IDX    R4, R10, R8, 0, 0   # 0x2db0
        SHLI             R4, R4, 16   # 0x2db4
        LD_LOCAL         R15, 104   # 0x2db8
        LD_GLOBAL_IDX    R5, R10, R15, 0, 0   # 0x2dbc
        SHRI             R6, R5, 16   # 0x2dc0
        C_OR             R4, R6   # 0x2dc4
        LD_LOCAL         R6, 108   # 0x2dc6
        C_AND            R5, R14   # 0x2dca
        ADD              R3, R5, R3, R0   # 0x2dcc
        C_MOV            R5, R15   # 0x2dd0
        C_SHRI           R2, 8   # 0x2dd2
        SZ_GLOBAL_ST_8   R2, R4, R3, 0, 0   # 0x2dd4
        LD_GLOBAL_IDX    R3, R10, R6, 0, 0   # 0x2dd8
        C_BRA            L2e0c   # 0x2ddc
L2dde:  LD_LOCAL         R1, 120   # 0x2dde
        LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2de2
        C_ADDI           R0, 1   # 0x2de6
        ST_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2de8
L2dec:  LD_LOCAL         R1, 140   # 0x2dec
        ADDI             R0, R2, 1   # 0x2df0
        ST_GLOBAL_IDX    R0, R10, R6, 0, 0   # 0x2df4
        C_BRA            L2e60   # 0x2df8
L2dfa:  LD_LOCAL         R4, 120   # 0x2dfa
        LD_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2dfe
        C_ADDI           R2, 1   # 0x2e02
        ST_GLOBAL_IDX    R2, R10, R4, 0, 0   # 0x2e04
        LD_LOCAL         R5, 104   # 0x2e08
L2e0c:  ADDI             R2, R3, 1   # 0x2e0c
        ST_GLOBAL_IDX    R2, R10, R6, 0, 0   # 0x2e10
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2e14
        SHLI             R2, R2, 16   # 0x2e18
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2e1c
        SHRI             R4, R3, 16   # 0x2e20
        C_OR             R2, R4   # 0x2e24
        ADDI48           R0, R0, 16396   # 0x2e26
        C_AND            R3, R14   # 0x2e2c
        C_ADD            R3, R1   # 0x2e2e
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2e30
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 0   # 0x2e34
        LD_GLOBAL_IDX    R2, R10, R8, 0, 0   # 0x2e38
        SHLI             R2, R2, 16   # 0x2e3c
        LD_GLOBAL_IDX    R3, R10, R5, 0, 0   # 0x2e40
        SHRI             R4, R3, 16   # 0x2e44
        C_OR             R2, R4   # 0x2e48
        C_AND            R3, R14   # 0x2e4a
        LD_GLOBAL_IDX    R4, R10, R0, 0, 0   # 0x2e4c
        C_SHRI           R4, 8   # 0x2e50
        C_ADD            R3, R1   # 0x2e52
        SZ_GLOBAL_ST_8   R4, R2, R3, 0, 1   # 0x2e54
        ST_GLOBAL_IDX    R1, R10, R0, 0, 0   # 0x2e58
        LD_LOCAL         R1, 140   # 0x2e5c
L2e60:  LD_GLOBAL_IDX    R0, R10, R1, 0, 0   # 0x2e60
        ST_GLOBAL_IDX    R0, R10, R11, 0, 0   # 0x2e64
        LD_LOCAL         R0, 144   # 0x2e68
        LD_GLOBAL_IDX    R0, R10, R0, 0, 0   # 0x2e6c
        ST_GLOBAL_IDX    R0, R10, R7, 0, 0   # 0x2e70
        C_MOV            R1, R10   # 0x2e74
        C_MOV            R2, R9   # 0x2e76
        CALL             R14, 125341   # 0x2e78
        LD_LOCAL         R7, 124   # 0x2e7c
        LD_LOCAL         R11, 136   # 0x2e80
        LD_LOCAL         R10, 128   # 0x2e84
        LD_LOCAL         R9, 132   # 0x2e88
        MOVI             R13, 20   # 0x2e8c
        MOVI             R14, 65535   # 0x2e90
        MOVI             R15, 4094   # 0x2e94
        MOVI48           R8, 4294967295   # 0x2e98
        LD_LOCAL         R6, 108   # 0x2e9e
        LD_LOCAL         R5, 104   # 0x2ea2
        LD_LOCAL         R3, 112   # 0x2ea6
L2eaa:  MOVI             R0, 1   # 0x2eaa
        SETP_LT_NP       P0, R0, R0, R3   # 0x2eae
        BRA_PRED         0, L25ec   # 0x2eb2
L2eb6:  LD_LOCAL         R7, 116   # 0x2eb6
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x2eba
        BRA_PRED         4, L2cba   # 0x2ebe
        BRA              L1c6c   # 0x2ec2
        MOVI             R15, 2   # 0x2ec6
        LD_GLOBAL        R15, R15, 24   # 0x2eca
        SRD              R0, 3   # 0x2ece
        C_ADD            R15, R0   # 0x2ed0
        ST_LOCAL         R14, 240   # 0x2ed2
        ST_LOCAL         R6, 244   # 0x2ed6
        ST_LOCAL         R3, 192   # 0x2eda
        C_MOV            R7, R1   # 0x2ede
        MOVI             R0, 7   # 0x2ee0
        LD_GLOBAL        R1, R15, 4   # 0x2ee4
        ST_LOCAL         R1, 248   # 0x2ee8
        MOVI             R1, 2   # 0x2eec
        LD_GLOBAL        R9, R1, 28   # 0x2ef0
        MOVI             R1, 24   # 0x2ef4
        MOVI             R8, 0   # 0x2ef8
        MOVI             R3, 519   # 0x2efc
L2f00:  MADLO            R14, R0, R1, R2   # 0x2f00
        ADDI             R6, R14, -168   # 0x2f04
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f08
        ADDI             R6, R14, -144   # 0x2f0c
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f10
        ADDI             R6, R14, -120   # 0x2f14
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f18
        ADDI             R6, R14, -96   # 0x2f1c
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f20
        ADDI             R6, R14, -72   # 0x2f24
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f28
        ADDI             R6, R14, -48   # 0x2f2c
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f30
        ADDI             R6, R14, -24   # 0x2f34
        ST_GLOBAL_IDX    R8, R7, R6, 0, 12   # 0x2f38
        ST_GLOBAL_IDX    R8, R7, R14, 0, 12   # 0x2f3c
        C_ADDI           R0, 8   # 0x2f40
        SETP_EQ_NP       P0, R0, R0, R3   # 0x2f42
        BRA_PRED         4, L2f00   # 0x2f46
        ADDI48           R1, R2, 27316   # 0x2f4a
        MOVI             R0, 1   # 0x2f50
        ST_LOCAL         R1, 260   # 0x2f54
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f58
        SHLI             R0, R4, 16   # 0x2f5c
        ADD              R1, R0, R5, R0   # 0x2f60
        ADDI48           R3, R2, 27352   # 0x2f64
        ST_LOCAL         R3, 232   # 0x2f6a
        ST_GLOBAL_IDX    R1, R7, R3, 0, 0   # 0x2f6e
        OR               R3, R0, R5, R0   # 0x2f72
        ANDN             R1, R3, R1, R0   # 0x2f76
        ST_LOCAL         R5, 252   # 0x2f7a
        C_AND            R0, R5   # 0x2f7e
        C_OR             R0, R1   # 0x2f80
        SHRI             R0, R0, 31   # 0x2f82
        ST_LOCAL         R4, 256   # 0x2f86
        SHRI             R1, R4, 16   # 0x2f8a
        ADD              R0, R1, R0, R0   # 0x2f8e
        ADDI48           R1, R2, 27356   # 0x2f92
        ST_LOCAL         R1, 236   # 0x2f98
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x2f9c
        ADDI48           R0, R2, 27360   # 0x2fa0
        MOVI             R4, 0   # 0x2fa6
        ST_LOCAL         R0, 228   # 0x2faa
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fae
        ADDI48           R0, R2, 23172   # 0x2fb2
        ST_LOCAL         R0, 276   # 0x2fb8
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fbc
        ADDI48           R0, R2, 27324   # 0x2fc0
        ST_LOCAL         R0, 196   # 0x2fc6
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fca
        ADDI48           R0, R2, 27320   # 0x2fce
        ST_LOCAL         R0, 268   # 0x2fd4
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fd8
        ADDI48           R0, R2, 27272   # 0x2fdc
        ST_LOCAL         R0, 264   # 0x2fe2
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2fe6
        ADDI48           R0, R2, 27276   # 0x2fea
        ST_LOCAL         R0, 272   # 0x2ff0
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x2ff4
        ADDI48           R0, R2, 27280   # 0x2ff8
        ST_LOCAL         R0, 216   # 0x2ffe
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x3002
        ADDI48           R0, R2, 27284   # 0x3006
        ST_LOCAL         R0, 208   # 0x300c
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x3010
        ADDI48           R0, R2, 27288   # 0x3014
        ST_LOCAL         R0, 212   # 0x301a
        ST_GLOBAL_IDX    R4, R7, R0, 0, 0   # 0x301e
        MOVI             R0, 105   # 0x3022
        MOVI             R10, 32   # 0x3026
        MOVI             R11, 128   # 0x302a
        MOVI48           R12, 1090652232   # 0x302e
        MOVI             R3, 0   # 0x3034
        ST_LOCAL         R7, 172   # 0x3038
        ST_LOCAL         R2, 176   # 0x303c
        ST_LOCAL         R9, 188   # 0x3040
        C_BRA            L30b0   # 0x3044
L3046:  LD_LOCAL         R1, 172   # 0x3046
        C_MOV            R3, R9   # 0x304a
        C_MOV            R5, R13   # 0x304c
        ST_LOCAL         R4, 184   # 0x304e
        CALL             R14, 124885   # 0x3052
        MOVI             R15, 2   # 0x3056
        LD_GLOBAL        R15, R15, 24   # 0x305a
        SRD              R3, 3   # 0x305e
        C_ADD            R15, R3   # 0x3060
        MOVI48           R12, 1090652232   # 0x3062
        MOVI             R11, 128   # 0x3068
        MOVI             R10, 32   # 0x306c
        LD_LOCAL         R9, 188   # 0x3070
        LD_LOCAL         R2, 176   # 0x3074
        LD_LOCAL         R7, 172   # 0x3078
        MOVI             R0, 24   # 0x307c
        MADLO            R0, R1, R0, R2   # 0x3080
        LD_LOCAL         R3, 180   # 0x3084
        ADDI             R1, R3, 3   # 0x3088
        ST_GLOBAL_IDX    R1, R7, R0, 0, 16   # 0x308c
        MOVI             R1, 2   # 0x3090
        ST_GLOBAL_IDX    R1, R7, R0, 0, 12   # 0x3094
        LD_LOCAL         R0, 184   # 0x3098
        C_ADD            R0, R13   # 0x309c
        C_ADDI           R3, 1   # 0x309e
        ADDI             R4, R0, 1   # 0x30a0
        SZ_GLOBAL_LD_U8  R0, R9, R4, 0, 0   # 0x30a4
        SETP_EQ_NPI      P0, R0, R4, 40   # 0x30a8
        BRA_PRED         0, L3122   # 0x30ac
L30b0:  ST_LOCAL         R3, 180   # 0x30b0
        MOVI48           R6, 2166136261   # 0x30b4
        ANDI             R1, R0, 255   # 0x30ba
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x30be
        MOVI             R13, 0   # 0x30c2
        MOVI48           R7, 16777619   # 0x30c6
        BRA_PRED         0, L3046   # 0x30cc
        ADDI             R1, R4, 1   # 0x30d0
L30d4:  ADD              R14, R1, R13, R0   # 0x30d4
        SUB              R3, R10, R14, R0   # 0x30d8
        SHL              R3, R11, R3, R0   # 0x30dc
        SHR              R5, R12, R14, R0   # 0x30e0
        OR               R3, R5, R3, R0   # 0x30e4
        ADDI             R5, R14, -32   # 0x30e8
        SHR              R8, R11, R5, R0   # 0x30ec
        SETP_LT_U_NPI    P0, R0, R14, 32   # 0x30f0
        MOV_P            R8, 0, R3, R0, R0   # 0x30f4
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x30f8
        MOV_P            R8, 0, R12, R0, R0   # 0x30fc
        SZ_GLOBAL_LD_U8  R3, R9, R14, 0, 0   # 0x3100
        ANDI             R0, R0, 255   # 0x3104
        XOR              R0, R6, R0, R0   # 0x3108
        MUL_LO           R6, R0, R7, R0   # 0x310c
        C_ADDI           R13, 1   # 0x3110
        ANDI             R0, R8, 1   # 0x3112
        SETP_NE_NPI      P0, R0, R0, 0   # 0x3116
        C_MOV            R0, R3   # 0x311a
        BRA_PRED         4, L30d4   # 0x311c
        C_BRA            L3046   # 0x3120
L3122:  MOVI             R0, 2   # 0x3122
        LD_GLOBAL        R0, R0, 28   # 0x3126
        LD_LOCAL         R1, 192   # 0x312a
        C_SHLI           R1, 2   # 0x312e
        ADDI48           R1, R1, 18604   # 0x3130
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x3136
        ADDI48           R1, R2, 27344   # 0x313a
        MOVI             R3, 0   # 0x3140
        ST_GLOBAL_IDX    R3, R7, R1, 0, 0   # 0x3144
        ADDI             R0, R0, 41   # 0x3148
        SHLI             R1, R9, 16   # 0x314c
        ADD              R4, R1, R0, R0   # 0x3150
        ADDI48           R3, R2, 27304   # 0x3154
        ST_GLOBAL_IDX    R4, R7, R3, 0, 0   # 0x315a
        OR               R3, R1, R0, R0   # 0x315e
        C_ANDN           R3, R4   # 0x3162
        AND              R0, R1, R0, R0   # 0x3164
        C_OR             R0, R3   # 0x3168
        SHRI             R1, R9, 16   # 0x316a
        SHRI             R0, R0, 31   # 0x316e
        ADD              R0, R1, R0, R0   # 0x3172
        ADDI48           R1, R2, 27308   # 0x3176
        ST_GLOBAL_IDX    R0, R7, R1, 0, 0   # 0x317c
        C_MOV            R1, R7   # 0x3180
        CALL             R14, 124952   # 0x3182
        MOVI             R15, 2   # 0x3186
        LD_GLOBAL        R15, R15, 24   # 0x318a
        SRD              R3, 3   # 0x318e
        C_ADD            R15, R3   # 0x3190
        LD_LOCAL         R0, 176   # 0x3192
        ADDI48           R1, R0, 27340   # 0x3196
        LD_LOCAL         R0, 172   # 0x319c
        ST_LOCAL         R1, 184   # 0x31a0
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x31a4
        LD_LOCAL         R1, 176   # 0x31a8
        ADDI48           R2, R1, 27332   # 0x31ac
        LD_LOCAL         R1, 172   # 0x31b2
        ST_LOCAL         R2, 192   # 0x31b6
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x31ba
        LD_LOCAL         R0, 176   # 0x31be
        ADDI48           R1, R0, 27336   # 0x31c2
        LD_LOCAL         R0, 172   # 0x31c8
        ST_LOCAL         R1, 188   # 0x31cc
        LD_GLOBAL_IDX    R0, R0, R1, 0, 0   # 0x31d0
        LD_LOCAL         R1, 176   # 0x31d4
        ADDI48           R2, R1, 27328   # 0x31d8
        ST_LOCAL         R2, 180   # 0x31de
        LD_LOCAL         R1, 172   # 0x31e2
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x31e6
        LD_LOCAL         R1, 172   # 0x31ea
        LD_LOCAL         R2, 176   # 0x31ee
        CALL             R14, 124896   # 0x31f2
        MOVI             R15, 2   # 0x31f6
        LD_GLOBAL        R15, R15, 24   # 0x31fa
        SRD              R3, 3   # 0x31fe
        C_ADD            R15, R3   # 0x3200
        LD_LOCAL         R5, 180   # 0x3202
        LD_LOCAL         R6, 176   # 0x3206
        LD_LOCAL         R14, 172   # 0x320a
        C_BRA            L3224   # 0x320e
L3210:  LD_LOCAL         R0, 208   # 0x3210
        ST_GLOBAL_IDX    R8, R14, R0, 0, 0   # 0x3214
L3218:  LD_LOCAL         R0, 212   # 0x3218
        MOVI             R1, 0   # 0x321c
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3220
L3224:  LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3224
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3228
        BRA_PRED         0, L38be   # 0x322c
        LD_LOCAL         R1, 196   # 0x3230
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3234
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3238
        BRA_PRED         0, L38be   # 0x323c
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x3240
        BRA_PRED         4, L3298   # 0x3244
        LD_LOCAL         R0, 184   # 0x3248
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x324c
        LD_LOCAL         R1, 192   # 0x3250
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3254
        LD_LOCAL         R0, 188   # 0x3258
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x325c
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3260
        C_MOV            R1, R14   # 0x3264
        C_MOV            R2, R6   # 0x3266
        CALL             R14, 124837   # 0x3268
        MOVI             R15, 2   # 0x326c
        LD_GLOBAL        R15, R15, 24   # 0x3270
        SRD              R3, 3   # 0x3274
        C_ADD            R15, R3   # 0x3276
        LD_LOCAL         R5, 180   # 0x3278
        LD_LOCAL         R4, 192   # 0x327c
        LD_LOCAL         R6, 176   # 0x3280
        LD_LOCAL         R14, 172   # 0x3284
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3288
        SETP_NE_NPI      P0, R0, R0, 2   # 0x328c
        BRA_PRED         4, L32b0   # 0x3290
        BRA              L38b0   # 0x3294
L3298:  LD_LOCAL         R1, 196   # 0x3298
        MOVI             R2, 1   # 0x329c
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x32a0
        LD_LOCAL         R4, 192   # 0x32a4
        SETP_NE_NPI      P0, R0, R0, 2   # 0x32a8
        BRA_PRED         0, L38b0   # 0x32ac
L32b0:  LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x32b0
        MOVI             R1, 24   # 0x32b4
        MADLO            R1, R0, R1, R6   # 0x32b8
        LD_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x32bc
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x32c0
        BRA_PRED         0, L32e8   # 0x32c4
        SETP_NE_NPI      P0, R0, R2, 3   # 0x32c8
        BRA_PRED         0, L38b0   # 0x32cc
        LD_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x32d0
        C_MOV            R0, R7   # 0x32d4
        C_SHLI           R0, 2   # 0x32d6
        ADD              R0, R6, R0, R0   # 0x32d8
        ADDI48           R0, R0, 20612   # 0x32dc
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x32e2
        C_BRA            L3340   # 0x32e6
L32e8:  LD_LOCAL         R2, 216   # 0x32e8
        LD_GLOBAL_IDX    R7, R14, R2, 0, 0   # 0x32ec
        MOVI             R2, 63   # 0x32f0
        SETP_LT_NP       P0, R0, R2, R7   # 0x32f4
        BRA_PRED         0, L38b0   # 0x32f8
        ADDI             R2, R7, 1   # 0x32fc
        LD_LOCAL         R3, 216   # 0x3300
        ST_GLOBAL_IDX    R2, R14, R3, 0, 0   # 0x3304
        MOVI             R2, 3   # 0x3308
        ST_GLOBAL_IDX    R2, R14, R1, 0, 12   # 0x330c
        ST_GLOBAL_IDX    R7, R14, R1, 0, 16   # 0x3310
        C_MOV            R1, R7   # 0x3314
        C_SHLI           R1, 2   # 0x3316
        ADD              R1, R6, R1, R0   # 0x3318
        ADDI48           R2, R1, 20356   # 0x331c
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3322
        ADDI48           R2, R1, 20612   # 0x3326
        MOVI48           R0, 4294967295   # 0x332c
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3332
        ADDI48           R1, R1, 20868   # 0x3336
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x333c
L3340:  MOVI48           R1, 4294967295   # 0x3340
        SETP_LT_NP       P0, R0, R1, R0   # 0x3346
        BRA_PRED         0, L38b0   # 0x334a
        ST_LOCAL         R7, 220   # 0x334e
        LD_LOCAL         R0, 184   # 0x3352
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3356
        ST_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x335a
        LD_LOCAL         R0, 188   # 0x335e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3362
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x3366
        C_MOV            R1, R14   # 0x336a
        C_MOV            R2, R6   # 0x336c
        CALL             R14, 124706   # 0x336e
        MOVI             R15, 2   # 0x3372
        LD_GLOBAL        R15, R15, 24   # 0x3376
        SRD              R3, 3   # 0x337a
        C_ADD            R15, R3   # 0x337c
        LD_LOCAL         R10, 180   # 0x337e
        LD_LOCAL         R14, 172   # 0x3382
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3386
        SETP_EQ_NPI      P0, R0, R0, 10   # 0x338a
        BRA_PRED         4, L33d2   # 0x338e
        LD_LOCAL         R0, 184   # 0x3392
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3396
        LD_LOCAL         R1, 192   # 0x339a
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x339e
        LD_LOCAL         R0, 188   # 0x33a2
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x33a6
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33aa
        C_MOV            R1, R14   # 0x33ae
        LD_LOCAL         R2, 176   # 0x33b0
        CALL             R14, 124671   # 0x33b4
        MOVI             R15, 2   # 0x33b8
        LD_GLOBAL        R15, R15, 24   # 0x33bc
        SRD              R3, 3   # 0x33c0
        C_ADD            R15, R3   # 0x33c2
        LD_LOCAL         R10, 180   # 0x33c4
        LD_LOCAL         R14, 172   # 0x33c8
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x33cc
        C_BRA            L33e0   # 0x33d0
L33d2:  LD_LOCAL         R2, 196   # 0x33d2
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33d6
        C_ADDI           R1, 1   # 0x33da
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33dc
L33e0:  LD_LOCAL         R1, 212   # 0x33e0
        MOVI             R2, 1   # 0x33e4
        ST_GLOBAL_IDX    R2, R14, R1, 0, 0   # 0x33e8
        LD_LOCAL         R6, 176   # 0x33ec
        ADDI48           R2, R6, 27296   # 0x33f0
        MOVI             R1, 0   # 0x33f6
        ST_LOCAL         R2, 200   # 0x33fa
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x33fe
        ADDI48           R2, R6, 27292   # 0x3402
        ST_LOCAL         R2, 204   # 0x3408
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x340c
        LD_LOCAL         R1, 208   # 0x3410
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3414
        ST_LOCAL         R1, 224   # 0x3418
        SETP_NE_NPI      P0, R0, R0, 3   # 0x341c
        LD_LOCAL         R1, 184   # 0x3420
        LD_LOCAL         R3, 192   # 0x3424
        LD_LOCAL         R2, 188   # 0x3428
        BRA_PRED         0, L35fc   # 0x342c
L3430:  LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3430
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3434
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3438
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x343c
        C_MOV            R1, R14   # 0x3440
        C_MOV            R2, R6   # 0x3442
        CALL             R14, 124599   # 0x3444
        MOVI             R15, 2   # 0x3448
        LD_GLOBAL        R15, R15, 24   # 0x344c
        SRD              R3, 3   # 0x3450
        C_ADD            R15, R3   # 0x3452
        LD_LOCAL         R10, 180   # 0x3454
        LD_LOCAL         R14, 172   # 0x3458
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x345c
        SETP_EQ_NPI      P0, R0, R0, 2   # 0x3460
        BRA_PRED         4, L363e   # 0x3464
        LD_LOCAL         R2, 204   # 0x3468
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x346c
        ADDI             R1, R0, 1   # 0x3470
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3474
        LD_LOCAL         R9, 192   # 0x3478
        LD_GLOBAL_IDX    R3, R14, R9, 0, 0   # 0x347c
        MOVI             R2, 24   # 0x3480
        LD_LOCAL         R6, 176   # 0x3484
        MADLO            R7, R3, R2, R6   # 0x3488
        LD_GLOBAL_IDX    R4, R14, R7, 0, 12   # 0x348c
        SETP_EQ_NPI      P0, R0, R4, 2   # 0x3490
        C_MOV            R2, R6   # 0x3494
        BRA_PRED         0, L34ca   # 0x3496
        SETP_NE_NPI      P0, R0, R4, 4   # 0x349a
        BRA_PRED         0, L34b6   # 0x349e
        LD_GLOBAL_IDX    R5, R14, R7, 0, 20   # 0x34a2
        LD_LOCAL         R6, 212   # 0x34a6
        LD_GLOBAL_IDX    R6, R14, R6, 0, 0   # 0x34aa
        SETP_NE_NP       P0, R0, R5, R6   # 0x34ae
        BRA_PRED         4, L34ca   # 0x34b2
L34b6:  LD_LOCAL         R5, 208   # 0x34b6
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x34ba
        MOVI             R6, 256   # 0x34be
        SETP_LT_NP       P0, R0, R5, R6   # 0x34c2
        BRA_PRED         0, L34da   # 0x34c6
L34ca:  LD_LOCAL         R3, 196   # 0x34ca
        LD_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x34ce
        C_ADDI           R4, 1   # 0x34d2
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x34d4
        C_BRA            L3534   # 0x34d8
L34da:  ADDI             R6, R5, 1   # 0x34da
        LD_LOCAL         R8, 208   # 0x34de
        ST_GLOBAL_IDX    R6, R14, R8, 0, 0   # 0x34e2
        C_SHLI           R5, 4   # 0x34e6
        ADD              R5, R2, R5, R0   # 0x34e8
        ADDI48           R6, R5, 12292   # 0x34ec
        ST_GLOBAL_IDX    R4, R14, R6, 0, 0   # 0x34f2
        ADDI48           R4, R5, 12288   # 0x34f6
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x34fc
        LD_GLOBAL_IDX    R3, R14, R7, 0, 16   # 0x3500
        ADDI48           R4, R5, 12296   # 0x3504
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x350a
        ADDI48           R3, R5, 12300   # 0x350e
        LD_GLOBAL_IDX    R4, R14, R7, 0, 20   # 0x3514
        ST_GLOBAL_IDX    R4, R14, R3, 0, 0   # 0x3518
        ST_GLOBAL_IDX    R0, R14, R7, 0, 16   # 0x351c
        MOVI             R3, 4   # 0x3520
        ST_GLOBAL_IDX    R3, R14, R7, 0, 12   # 0x3524
        LD_LOCAL         R3, 212   # 0x3528
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x352c
        ST_GLOBAL_IDX    R3, R14, R7, 0, 20   # 0x3530
L3534:  LD_LOCAL         R3, 200   # 0x3534
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3538
        SETP_LT_NP       P0, R0, R0, R3   # 0x353c
        LD_LOCAL         R4, 188   # 0x3540
        BRA_PRED         0, L3550   # 0x3544
        LD_LOCAL         R3, 200   # 0x3548
        ST_GLOBAL_IDX    R1, R14, R3, 0, 0   # 0x354c
L3550:  MOVI             R1, 255   # 0x3550
        SETP_LT_NP       P0, R0, R0, R1   # 0x3554
        LD_LOCAL         R3, 184   # 0x3558
        BRA_PRED         0, L356e   # 0x355c
        LD_LOCAL         R1, 196   # 0x3560
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3564
        C_ADDI           R0, 1   # 0x3568
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x356a
L356e:  LD_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x356e
        ST_GLOBAL_IDX    R0, R14, R9, 0, 0   # 0x3572
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x3576
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x357a
        C_MOV            R1, R14   # 0x357e
        CALL             R14, 124441   # 0x3580
        MOVI             R15, 2   # 0x3584
        LD_GLOBAL        R15, R15, 24   # 0x3588
        SRD              R3, 3   # 0x358c
        C_ADD            R15, R3   # 0x358e
        LD_LOCAL         R4, 188   # 0x3590
        LD_LOCAL         R10, 180   # 0x3594
        LD_LOCAL         R3, 192   # 0x3598
        LD_LOCAL         R6, 176   # 0x359c
        LD_LOCAL         R14, 172   # 0x35a0
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x35a4
        SETP_NE_NPI      P0, R0, R0, 14   # 0x35a8
        LD_LOCAL         R1, 184   # 0x35ac
        BRA_PRED         0, L35fc   # 0x35b0
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x35b4
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x35b8
        LD_GLOBAL_IDX    R0, R14, R4, 0, 0   # 0x35bc
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x35c0
        C_MOV            R1, R14   # 0x35c4
        C_MOV            R2, R6   # 0x35c6
        CALL             R14, 124405   # 0x35c8
        MOVI             R15, 2   # 0x35cc
        LD_GLOBAL        R15, R15, 24   # 0x35d0
        SRD              R3, 3   # 0x35d4
        C_ADD            R15, R3   # 0x35d6
        LD_LOCAL         R2, 188   # 0x35d8
        LD_LOCAL         R10, 180   # 0x35dc
        LD_LOCAL         R3, 192   # 0x35e0
        LD_LOCAL         R6, 176   # 0x35e4
        LD_LOCAL         R14, 172   # 0x35e8
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x35ec
        SETP_EQ_NPI      P0, R0, R0, 3   # 0x35f0
        LD_LOCAL         R1, 184   # 0x35f4
        BRA_PRED         0, L3430   # 0x35f8
L35fc:  SETP_EQ_NPI      P0, R0, R0, 11   # 0x35fc
        BRA_PRED         4, L365c   # 0x3600
L3604:  LD_LOCAL         R0, 188   # 0x3604
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3608
        ST_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x360c
        LD_LOCAL         R0, 184   # 0x3610
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3614
        ST_GLOBAL_IDX    R0, R14, R3, 0, 0   # 0x3618
        C_MOV            R1, R14   # 0x361c
        C_MOV            R2, R6   # 0x361e
        CALL             R14, 124361   # 0x3620
        MOVI             R15, 2   # 0x3624
        LD_GLOBAL        R15, R15, 24   # 0x3628
        SRD              R3, 3   # 0x362c
        C_ADD            R15, R3   # 0x362e
        LD_LOCAL         R10, 180   # 0x3630
        LD_LOCAL         R6, 176   # 0x3634
        LD_LOCAL         R14, 172   # 0x3638
        C_BRA            L366a   # 0x363c
L363e:  LD_LOCAL         R2, 196   # 0x363e
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3642
        C_ADDI           R1, 1   # 0x3646
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3648
        LD_LOCAL         R6, 176   # 0x364c
        LD_LOCAL         R3, 192   # 0x3650
        SETP_EQ_NPI      P0, R0, R0, 11   # 0x3654
        BRA_PRED         0, L3604   # 0x3658
L365c:  LD_LOCAL         R1, 196   # 0x365c
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3660
        C_ADDI           R0, 1   # 0x3664
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x3666
L366a:  LD_LOCAL         R5, 228   # 0x366a
        LD_LOCAL         R7, 232   # 0x366e
        LD_LOCAL         R8, 236   # 0x3672
        MOVI             R9, 65535   # 0x3676
        LD_LOCAL         R0, 220   # 0x367a
        C_SHLI           R0, 2   # 0x367e
        ADD              R0, R6, R0, R0   # 0x3680
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3684
        ADDI48           R2, R0, 20612   # 0x3688
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x368e
        LD_LOCAL         R1, 204   # 0x3692
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3696
        ADDI48           R0, R0, 20868   # 0x369a
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x36a0
        LD_GLOBAL_IDX    R3, R14, R5, 0, 0   # 0x36a4
        MOVI             R0, 4093   # 0x36a8
        SETP_LT_NP       P0, R0, R0, R3   # 0x36ac
        BRA_PRED         0, L38b0   # 0x36b0
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x36b4
        SHLI             R0, R0, 16   # 0x36b8
        LD_GLOBAL_IDX    R1, R14, R7, 0, 0   # 0x36bc
        SHRI             R2, R1, 16   # 0x36c0
        C_OR             R0, R2   # 0x36c4
        C_AND            R1, R9   # 0x36c6
        C_ADD            R1, R3   # 0x36c8
        MOVI             R2, 12   # 0x36ca
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x36ce
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x36d2
        ADDI             R0, R1, 1   # 0x36d6
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x36da
        MOVI             R2, 4094   # 0x36de
        SETP_LT_NP       P0, R0, R2, R1   # 0x36e2
        BRA_PRED         0, L3714   # 0x36e6
        LD_GLOBAL_IDX    R1, R14, R8, 0, 0   # 0x36ea
        SHLI             R1, R1, 16   # 0x36ee
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x36f2
        SHRI             R4, R2, 16   # 0x36f6
        C_OR             R1, R4   # 0x36fa
        C_AND            R2, R9   # 0x36fc
        ADD              R0, R2, R0, R0   # 0x36fe
        LD_LOCAL         R2, 204   # 0x3702
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3706
        SZ_GLOBAL_ST_8   R2, R1, R0, 0, 0   # 0x370a
        LD_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x370e
        C_BRA            L3722   # 0x3712
L3714:  LD_LOCAL         R2, 196   # 0x3714
        LD_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x3718
        C_ADDI           R1, 1   # 0x371c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 0   # 0x371e
L3722:  ADDI             R1, R0, 1   # 0x3722
        ST_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3726
        MOVI             R2, 4094   # 0x372a
        SETP_LT_NP       P0, R0, R2, R0   # 0x372e
        BRA_PRED         0, L375c   # 0x3732
        LD_GLOBAL_IDX    R0, R14, R8, 0, 0   # 0x3736
        SHLI             R0, R0, 16   # 0x373a
        LD_GLOBAL_IDX    R2, R14, R7, 0, 0   # 0x373e
        SHRI             R4, R2, 16   # 0x3742
        C_OR             R0, R4   # 0x3746
        C_AND            R2, R9   # 0x3748
        ADD              R1, R2, R1, R0   # 0x374a
        MOVI             R2, 0   # 0x374e
        SZ_GLOBAL_ST_8   R2, R0, R1, 0, 0   # 0x3752
        LD_GLOBAL_IDX    R1, R14, R5, 0, 0   # 0x3756
        C_BRA            L376a   # 0x375a
L375c:  LD_LOCAL         R2, 196   # 0x375c
        LD_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3760
        C_ADDI           R0, 1   # 0x3764
        ST_GLOBAL_IDX    R0, R14, R2, 0, 0   # 0x3766
L376a:  ADDI             R0, R1, 1   # 0x376a
        ST_GLOBAL_IDX    R0, R14, R5, 0, 0   # 0x376e
        LD_GLOBAL_IDX    R0, R14, R10, 0, 0   # 0x3772
        SETP_NE_NPI      P0, R0, R0, 12   # 0x3776
        BRA_PRED         0, L38b0   # 0x377a
        LD_LOCAL         R0, 212   # 0x377e
        MOVI             R1, 1   # 0x3782
        ST_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x3786
        C_MOV            R1, R14   # 0x378a
        C_MOV            R2, R6   # 0x378c
        CALL             R14, 127486   # 0x378e
        MOVI             R15, 2   # 0x3792
        LD_GLOBAL        R15, R15, 24   # 0x3796
        SRD              R3, 3   # 0x379a
        C_ADD            R15, R3   # 0x379c
        LD_LOCAL         R5, 180   # 0x379e
        LD_LOCAL         R6, 176   # 0x37a2
        LD_LOCAL         R14, 172   # 0x37a6
        LD_LOCAL         R0, 208   # 0x37aa
        LD_GLOBAL_IDX    R1, R14, R0, 0, 0   # 0x37ae
        LD_LOCAL         R8, 224   # 0x37b2
        SETP_LE_NP       P0, R0, R1, R8   # 0x37b6
        MOVI             R7, 24   # 0x37ba
        BRA_PRED         0, L3218   # 0x37be
        SUB              R0, R1, R8, R0   # 0x37c2
        C_ANDI           R0, 1   # 0x37c6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x37c8
        C_MOV            R0, R1   # 0x37cc
        BRA_PRED         4, L3816   # 0x37ce
        ADDI             R0, R1, -1   # 0x37d2
        C_MOV            R2, R0   # 0x37d6
        C_SHLI           R2, 4   # 0x37d8
        ADD              R2, R6, R2, R0   # 0x37da
        ADDI48           R3, R2, 12288   # 0x37de
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x37e4
        MADLO            R3, R3, R7, R6   # 0x37e8
        ADDI48           R4, R2, 12292   # 0x37ec
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x37f2
        ST_GLOBAL_IDX    R4, R14, R3, 0, 12   # 0x37f6
        ADDI48           R4, R2, 12296   # 0x37fa
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x3800
        ST_GLOBAL_IDX    R4, R14, R3, 0, 16   # 0x3804
        ADDI48           R2, R2, 12300   # 0x3808
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x380e
        ST_GLOBAL_IDX    R2, R14, R3, 0, 20   # 0x3812
L3816:  ADDI             R2, R8, 1   # 0x3816
        SETP_EQ_NP       P0, R0, R1, R2   # 0x381a
        BRA_PRED         0, L3210   # 0x381e
L3822:  C_MOV            R1, R0   # 0x3822
        C_SHLI           R1, 4   # 0x3824
        C_ADD            R1, R6   # 0x3826
        ADDI48           R2, R1, 12272   # 0x3828
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x382e
        MADLO            R2, R2, R7, R6   # 0x3832
        ADDI48           R3, R1, 12276   # 0x3836
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x383c
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x3840
        ADDI48           R3, R1, 12280   # 0x3844
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x384a
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x384e
        ADDI48           R1, R1, 12284   # 0x3852
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x3858
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x385c
        ADDI             R0, R0, -2   # 0x3860
        C_MOV            R1, R0   # 0x3864
        C_SHLI           R1, 4   # 0x3866
        ADD              R1, R6, R1, R0   # 0x3868
        ADDI48           R2, R1, 12288   # 0x386c
        LD_GLOBAL_IDX    R2, R14, R2, 0, 0   # 0x3872
        MADLO            R2, R2, R7, R6   # 0x3876
        ADDI48           R3, R1, 12292   # 0x387a
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3880
        ST_GLOBAL_IDX    R3, R14, R2, 0, 12   # 0x3884
        ADDI48           R3, R1, 12296   # 0x3888
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x388e
        ST_GLOBAL_IDX    R3, R14, R2, 0, 16   # 0x3892
        ADDI48           R1, R1, 12300   # 0x3896
        LD_GLOBAL_IDX    R1, R14, R1, 0, 0   # 0x389c
        ST_GLOBAL_IDX    R1, R14, R2, 0, 20   # 0x38a0
        SETP_LT_NP       P0, R0, R8, R0   # 0x38a4
        BRA_PRED         0, L3822   # 0x38a8
        BRA              L3210   # 0x38ac
L38b0:  LD_LOCAL         R1, 196   # 0x38b0
        LD_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x38b4
        C_ADDI           R0, 1   # 0x38b8
        ST_GLOBAL_IDX    R0, R14, R1, 0, 0   # 0x38ba
L38be:  LD_LOCAL         R0, 276   # 0x38be
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x38c2
        SETP_LT_NPI      P0, R0, R0, 1   # 0x38c6
        LD_LOCAL         R8, 252   # 0x38ca
        LD_LOCAL         R9, 256   # 0x38ce
        BRA_PRED         0, L395a   # 0x38d2
        MOVI             R1, 0   # 0x38d6
        MOVI             R2, 4094   # 0x38da
        C_BRA            L38f8   # 0x38de
L38e0:  LD_LOCAL         R4, 196   # 0x38e0
        LD_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38e4
        C_ADDI           R3, 1   # 0x38e8
        ST_GLOBAL_IDX    R3, R14, R4, 0, 0   # 0x38ea
L38ee:  C_ADDI           R1, 1   # 0x38ee
        SETP_NE_NP       P0, R0, R0, R1   # 0x38f0
        BRA_PRED         4, L395a   # 0x38f4
L38f8:  C_MOV            R3, R1   # 0x38f8
        C_SHLI           R3, 2   # 0x38fa
        ADD              R3, R6, R3, R0   # 0x38fc
        ADDI48           R3, R3, 21124   # 0x3900
        LD_GLOBAL_IDX    R3, R14, R3, 0, 0   # 0x3906
        SETP_LT_NP       P0, R0, R2, R3   # 0x390a
        BRA_PRED         0, L395a   # 0x390e
        ADD              R4, R8, R3, R0   # 0x3912
        SZ_GLOBAL_LD_U8  R3, R9, R4, 0, 1   # 0x3916
        SZ_GLOBAL_LD_U8  R4, R9, R4, 0, 0   # 0x391a
        LD_LOCAL         R5, 216   # 0x391e
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x3922
        SETP_LE_NP       P0, R0, R5, R4   # 0x3926
        BRA_PRED         0, L38e0   # 0x392a
        C_SHLI           R4, 2   # 0x392e
        ADD              R4, R6, R4, R0   # 0x3930
        ADDI48           R5, R4, 20612   # 0x3934
        LD_GLOBAL_IDX    R5, R14, R5, 0, 0   # 0x393a
        SETP_LT_NPI      P0, R0, R5, 0   # 0x393e
        BRA_PRED         0, L38e0   # 0x3942
        ADDI48           R4, R4, 20868   # 0x3946
        LD_GLOBAL_IDX    R4, R14, R4, 0, 0   # 0x394c
        SETP_EQ_NP       P0, R0, R4, R3   # 0x3950
        BRA_PRED         4, L38e0   # 0x3954
        C_BRA            L38ee   # 0x3958
L395a:  LD_LOCAL         R0, 228   # 0x395a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x395e
        MOVI             R2, 4096   # 0x3962
        SETP_LT_NP       P0, R0, R0, R2   # 0x3966
        MOV_P            R2, 0, R0, R0, R0   # 0x396a
        SETP_LT_NPI      P0, R0, R0, 1   # 0x396e
        BRA_PRED         0, L398e   # 0x3972
        ANDI             R1, R2, 3   # 0x3976
        SETP_LT_NPI      P0, R0, R0, 4   # 0x397a
        BRA_PRED         4, L3996   # 0x397e
        MOVI48           R3, 2166136261   # 0x3982
        MOVI             R2, 0   # 0x3988
        C_BRA            L39e6   # 0x398c
L398e:  MOVI48           R3, 2166136261   # 0x398e
        C_BRA            L3a0e   # 0x3994
L3996:  MOVI             R3, 8188   # 0x3996
        AND              R4, R2, R3, R0   # 0x399a
        MOVI48           R3, 2166136261   # 0x399e
        MOVI             R2, 0   # 0x39a4
        MOVI48           R5, 16777619   # 0x39a8
L39ae:  ADD              R6, R2, R8, R0   # 0x39ae
        SZ_GLOBAL_LD_U8  R7, R9, R6, 0, 0   # 0x39b2
        C_XOR            R3, R7   # 0x39b6
        ADDI             R7, R6, 1   # 0x39b8
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x39bc
        C_MUL_LO         R3, R5   # 0x39c0
        C_XOR            R3, R7   # 0x39c2
        C_MUL_LO         R3, R5   # 0x39c4
        ADDI             R7, R6, 2   # 0x39c6
        SZ_GLOBAL_LD_U8  R7, R9, R7, 0, 0   # 0x39ca
        C_XOR            R3, R7   # 0x39ce
        C_ADDI           R6, 3   # 0x39d0
        SZ_GLOBAL_LD_U8  R6, R9, R6, 0, 0   # 0x39d2
        C_MUL_LO         R3, R5   # 0x39d6
        C_XOR            R3, R6   # 0x39d8
        C_MUL_LO         R3, R5   # 0x39da
        C_ADDI           R2, 4   # 0x39dc
        SETP_EQ_NP       P0, R0, R4, R2   # 0x39de
        BRA_PRED         4, L39ae   # 0x39e2
L39e6:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x39e6
        BRA_PRED         0, L3a0e   # 0x39ea
        MOVI48           R4, 16777619   # 0x39ee
L39f4:  ADD              R5, R8, R2, R0   # 0x39f4
        SZ_GLOBAL_LD_U8  R5, R9, R5, 0, 0   # 0x39f8
        C_XOR            R3, R5   # 0x39fc
        C_MUL_LO         R3, R4   # 0x39fe
        C_ADDI           R2, 1   # 0x3a00
        ADDI             R1, R1, -1   # 0x3a02
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3a06
        BRA_PRED         0, L39f4   # 0x3a0a
L3a0e:  LD_LOCAL         R1, 244   # 0x3a0e
        LD_LOCAL         R2, 248   # 0x3a12
        ST_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x3a16
        LD_LOCAL         R0, 268   # 0x3a1a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a1e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x3a22
        LD_LOCAL         R0, 272   # 0x3a26
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a2a
        ST_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x3a2e
        LD_LOCAL         R0, 196   # 0x3a32
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a36
        ST_GLOBAL_IDX    R3, R1, R2, 0, 16   # 0x3a3a
        ST_GLOBAL_IDX    R0, R1, R2, 0, 12   # 0x3a3e
        LD_LOCAL         R0, 216   # 0x3a42
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a46
        ST_GLOBAL_IDX    R0, R1, R2, 0, 20   # 0x3a4a
        LD_LOCAL         R0, 260   # 0x3a4e
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a52
        ST_GLOBAL_IDX    R0, R1, R2, 0, 24   # 0x3a56
        LD_LOCAL         R0, 264   # 0x3a5a
        LD_GLOBAL_IDX    R0, R14, R0, 0, 0   # 0x3a5e
        ST_GLOBAL_IDX    R0, R1, R2, 0, 28   # 0x3a62
        LD_LOCAL         R14, 240   # 0x3a66
        C_RET            224   # 0x3a6a
        MOVI             R15, 2   # 0x3a6c
        LD_GLOBAL        R15, R15, 24   # 0x3a70
        SRD              R14, 3   # 0x3a74
        C_ADD            R15, R14   # 0x3a76
        SRD              R8, 0   # 0x3a78
        C_MOV            R0, R8   # 0x3a7a
        C_SHLI           R0, 15   # 0x3a7c
        MOVI             R5, 2   # 0x3a7e
        LD_GLOBAL        R2, R5, 52   # 0x3a82
        LD_GLOBAL        R1, R5, 48   # 0x3a86
        LD_GLOBAL        R9, R5, 44   # 0x3a8a
        LD_GLOBAL        R6, R5, 40   # 0x3a8e
        LD_GLOBAL        R3, R5, 36   # 0x3a92
        LD_GLOBAL        R4, R5, 32   # 0x3a96
        LD_GLOBAL        R11, R5, 56   # 0x3a9a
        MUL_LO           R5, R8, R11, R0   # 0x3a9e
        C_MOV            R10, R5   # 0x3aa2
        C_SHLI           R10, 3   # 0x3aa4
        ST_LOCAL         R5, 284   # 0x3aa6
        C_SHLI           R5, 12   # 0x3aaa
        SETP_LT_NPI      P0, R0, R11, 1   # 0x3aac
        C_ADD            R2, R0   # 0x3ab0
        ADD              R5, R3, R5, R0   # 0x3ab2
        ST_LOCAL         R6, 280   # 0x3ab6
        ST_LOCAL         R1, 288   # 0x3aba
        ST_LOCAL         R4, 292   # 0x3abe
        ST_LOCAL         R8, 324   # 0x3ac2
        ST_LOCAL         R2, 296   # 0x3ac6
        ST_LOCAL         R5, 320   # 0x3aca
        ST_LOCAL         R9, 332   # 0x3ace
        ST_LOCAL         R10, 336   # 0x3ad2
        BRA_PRED         0, L3b3a   # 0x3ad6
        C_MOV            R0, R10   # 0x3ada
        C_SHLI           R0, 2   # 0x3adc
        ADD              R0, R9, R0, R0   # 0x3ade
        ST_GLOBAL        R0, R15, 4   # 0x3ae2
        SRAI             R0, R8, 31   # 0x3ae6
        SHRI             R0, R0, 29   # 0x3aea
        ADD              R0, R8, R0, R0   # 0x3aee
        ANDI             R0, R0, -8   # 0x3af2
        SUB              R3, R8, R0, R0   # 0x3af6
        LD_LOCAL         R5, 320   # 0x3afa
        LD_LOCAL         R6, 280   # 0x3afe
        ST_LOCAL         R11, 300   # 0x3b02
        CALL             R14, 129502   # 0x3b06
        MOVI             R15, 2   # 0x3b0a
        LD_GLOBAL        R15, R15, 24   # 0x3b0e
        SRD              R3, 3   # 0x3b12
        C_ADD            R15, R3   # 0x3b14
        LD_LOCAL         R11, 300   # 0x3b16
        LD_LOCAL         R10, 336   # 0x3b1a
        LD_LOCAL         R9, 332   # 0x3b1e
        LD_LOCAL         R5, 320   # 0x3b22
        LD_LOCAL         R2, 296   # 0x3b26
        LD_LOCAL         R8, 324   # 0x3b2a
        LD_LOCAL         R4, 292   # 0x3b2e
        LD_LOCAL         R1, 288   # 0x3b32
        LD_LOCAL         R6, 280   # 0x3b36
L3b3a:  SETP_LT_NPI      P0, R0, R11, 2   # 0x3b3a
        BRA_PRED         0, L3cb0   # 0x3b3e
        MOVI             R7, 1   # 0x3b42
        ADDI             R0, R11, -1   # 0x3b46
        ANDI             R3, R0, 1   # 0x3b4a
        ST_LOCAL         R3, 340   # 0x3b4e
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x3b52
        BRA_PRED         0, L3c62   # 0x3b56
        LD_LOCAL         R6, 284   # 0x3b5a
        C_SHLI           R6, 5   # 0x3b5e
        LD_LOCAL         R3, 332   # 0x3b60
        C_ADD            R3, R6   # 0x3b64
        MOVI             R9, 16   # 0x3b66
        MOVI             R10, 0   # 0x3b6a
        ANDI             R0, R0, -2   # 0x3b6e
        C_NEG            R0, R0   # 0x3b72
        ST_LOCAL         R0, 328   # 0x3b74
        ADDI             R3, R3, 64   # 0x3b78
L3b7c:  ST_LOCAL         R3, 284   # 0x3b7c
        ST_LOCAL         R10, 308   # 0x3b80
        ST_LOCAL         R9, 304   # 0x3b84
        ST_LOCAL         R7, 300   # 0x3b88
        ADDI             R0, R3, -32   # 0x3b8c
        ST_GLOBAL        R0, R15, 4   # 0x3b90
        ADD              R3, R8, R7, R0   # 0x3b94
        ST_LOCAL         R3, 316   # 0x3b98
        SRAI             R0, R3, 31   # 0x3b9c
        SHRI             R0, R0, 29   # 0x3ba0
        ADD              R0, R3, R0, R0   # 0x3ba4
        ANDI             R0, R0, -8   # 0x3ba8
        C_SUB            R3, R0   # 0x3bac
        ADD              R0, R5, R10, R0   # 0x3bae
        ST_LOCAL         R0, 312   # 0x3bb2
        ADDI48           R5, R0, 4096   # 0x3bb6
        LD_LOCAL         R6, 280   # 0x3bbc
        CALL             R14, 129409   # 0x3bc0
        MOVI             R15, 2   # 0x3bc4
        LD_GLOBAL        R15, R15, 24   # 0x3bc8
        SRD              R3, 3   # 0x3bcc
        C_ADD            R15, R3   # 0x3bce
        LD_LOCAL         R0, 316   # 0x3bd0
        C_ADDI           R0, 1   # 0x3bd4
        SRAI             R1, R0, 31   # 0x3bd6
        SHRI             R1, R1, 29   # 0x3bda
        ADD              R1, R0, R1, R0   # 0x3bde
        ANDI             R1, R1, -8   # 0x3be2
        SUB              R3, R0, R1, R0   # 0x3be6
        LD_LOCAL         R0, 312   # 0x3bea
        ADDI48           R5, R0, 8192   # 0x3bee
        LD_LOCAL         R0, 284   # 0x3bf4
        ST_GLOBAL        R0, R15, 4   # 0x3bf8
        LD_LOCAL         R1, 288   # 0x3bfc
        LD_LOCAL         R2, 296   # 0x3c00
        LD_LOCAL         R4, 292   # 0x3c04
        LD_LOCAL         R6, 280   # 0x3c08
        CALL             R14, 129371   # 0x3c0c
        MOVI             R15, 2   # 0x3c10
        LD_GLOBAL        R15, R15, 24   # 0x3c14
        SRD              R3, 3   # 0x3c18
        C_ADD            R15, R3   # 0x3c1a
        LD_LOCAL         R3, 284   # 0x3c1c
        LD_LOCAL         R10, 308   # 0x3c20
        LD_LOCAL         R9, 304   # 0x3c24
        LD_LOCAL         R7, 300   # 0x3c28
        LD_LOCAL         R5, 320   # 0x3c2c
        LD_LOCAL         R2, 296   # 0x3c30
        LD_LOCAL         R8, 324   # 0x3c34
        LD_LOCAL         R4, 292   # 0x3c38
        LD_LOCAL         R1, 288   # 0x3c3c
        LD_LOCAL         R6, 280   # 0x3c40
        ADDI48           R10, R10, 8192   # 0x3c44
        ADDI             R9, R9, 16   # 0x3c4a
        ADDI             R3, R3, 64   # 0x3c4e
        C_ADDI           R7, 2   # 0x3c52
        LD_LOCAL         R0, 328   # 0x3c54
        C_ADD            R0, R7   # 0x3c58
        SETP_NE_NPI      P0, R0, R0, 1   # 0x3c5a
        BRA_PRED         0, L3b7c   # 0x3c5e
L3c62:  LD_LOCAL         R0, 340   # 0x3c62
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3c66
        LD_LOCAL         R0, 332   # 0x3c6a
        LD_LOCAL         R3, 336   # 0x3c6e
        BRA_PRED         0, L3cb0   # 0x3c72
        C_SHLI           R3, 2   # 0x3c76
        C_ADD            R0, R3   # 0x3c78
        C_MOV            R3, R7   # 0x3c7a
        C_SHLI           R3, 5   # 0x3c7c
        C_ADD            R0, R3   # 0x3c7e
        ST_GLOBAL        R0, R15, 4   # 0x3c80
        ADD              R0, R7, R8, R0   # 0x3c84
        SRAI             R3, R0, 31   # 0x3c88
        SHRI             R3, R3, 29   # 0x3c8c
        ADD              R3, R0, R3, R0   # 0x3c90
        ANDI             R3, R3, -8   # 0x3c94
        SUB              R3, R0, R3, R0   # 0x3c98
        C_SHLI           R7, 12   # 0x3c9c
        C_ADD            R5, R7   # 0x3c9e
        CALL             R14, 129297   # 0x3ca0
        MOVI             R15, 2   # 0x3ca4
        LD_GLOBAL        R15, R15, 24   # 0x3ca8
        SRD              R3, 3   # 0x3cac
        C_ADD            R15, R3   # 0x3cae
L3cb0:  C_EXIT           0   # 0x3cb0

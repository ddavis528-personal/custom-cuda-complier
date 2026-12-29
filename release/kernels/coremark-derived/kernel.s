# coremark-derived: test/coremark-derived, compiled; ccv-as source, reassembled
# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base
# (0x1000: function pointers are absolute); the kernel's entry is 0x32ce.
        MOVI48           R0, 3435973837   # 0x0000
        ST_LOCAL         R14, 44   # 0x0006
        C_MOV            R9, R4   # 0x000a
        C_MOV            R14, R3   # 0x000c
        MOVI             R13, 0   # 0x000e
        ST_GLOBAL_IDX    R13, R2, R14, 0, 0   # 0x0012
        MUL_HI_U         R8, R1, R0, R0   # 0x0016
        SHLI             R5, R2, 16   # 0x001a
        SHRI             R6, R2, 16   # 0x001e
        ST_GLOBAL_IDX    R13, R2, R14, 0, 4   # 0x0022
        C_SHRI           R8, 4   # 0x0026
        ADDI             R10, R8, -2   # 0x0028
        SHLI             R0, R10, 4   # 0x002c
        ADD              R12, R14, R0, R0   # 0x0030
        ADD              R15, R5, R12, R0   # 0x0034
        OR               R0, R5, R12, R0   # 0x0038
        AND              R3, R5, R12, R0   # 0x003c
        C_ANDN           R0, R15   # 0x0040
        C_OR             R0, R3   # 0x0042
        SHRI             R0, R0, 31   # 0x0044
        ADD              R11, R6, R0, R0   # 0x0048
        ST_LOCAL         R0, 20   # 0x004c
        MOVI             R0, 32896   # 0x0050
        ST_GLOBAL_IDX    R15, R2, R14, 0, 8   # 0x0054
        ST_GLOBAL_IDX    R11, R2, R14, 0, 12   # 0x0058
        SZ_GLOBAL_ST_16  R13, R2, R12, 0, 2   # 0x005c
        SZ_GLOBAL_ST_16  R0, R2, R12, 0, 0   # 0x0060
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0064
        ST_LOCAL         R2, 16   # 0x0068
        ST_LOCAL         R12, 24   # 0x006c
        BRA_PRED         0, L00de   # 0x0070
        MOVI             R0, 0   # 0x0074
        ST_GLOBAL_IDX    R0, R2, R14, 0, 16   # 0x0078
        ST_GLOBAL_IDX    R0, R2, R14, 0, 20   # 0x007c
        ADDI             R0, R14, 16   # 0x0080
        C_MOV            R13, R2   # 0x0084
        ADD              R3, R5, R0, R0   # 0x0086
        OR               R4, R5, R0, R0   # 0x008a
        AND              R7, R5, R0, R0   # 0x008e
        C_ANDN           R4, R3   # 0x0092
        ST_GLOBAL_IDX    R3, R13, R14, 0, 0   # 0x0094
        ADDI             R3, R12, 4   # 0x0098
        C_OR             R4, R7   # 0x009c
        OR               R7, R5, R3, R0   # 0x009e
        SHRI             R4, R4, 31   # 0x00a2
        C_ADD            R4, R6   # 0x00a6
        ST_GLOBAL_IDX    R4, R13, R14, 0, 4   # 0x00a8
        ADD              R4, R5, R3, R0   # 0x00ac
        C_AND            R3, R5   # 0x00b0
        C_ANDN           R7, R4   # 0x00b2
        ST_GLOBAL_IDX    R4, R13, R14, 0, 24   # 0x00b4
        ADDI             R4, R12, 8   # 0x00b8
        C_OR             R3, R7   # 0x00bc
        SHRI             R3, R3, 31   # 0x00be
        C_ADD            R3, R6   # 0x00c2
        ST_GLOBAL_IDX    R3, R13, R14, 0, 28   # 0x00c4
        MOVI             R3, 65535   # 0x00c8
        SZ_GLOBAL_ST_16  R3, R13, R12, 0, 4   # 0x00cc
        MOVI             R3, 32767   # 0x00d0
        SZ_GLOBAL_ST_16  R3, R13, R12, 0, 6   # 0x00d4
        ADDI             R12, R14, 32   # 0x00d8
        C_BRA            L00ea   # 0x00dc
L00de:  ADDI             R4, R12, 4   # 0x00de
        MOVI             R0, 0   # 0x00e2
        ADDI             R12, R14, 16   # 0x00e6
L00ea:  SETP_EQ_NPI      P0, R0, R10, 0   # 0x00ea
        ST_LOCAL         R14, 12   # 0x00ee
        BRA_PRED         0, L0126   # 0x00f2
        ADDI             R1, R1, -60   # 0x00f6
        MOVI             R2, 0   # 0x00fa
        ANDI             R7, R8, 1   # 0x00fe
        SETP_LT_U_NPI    P0, R0, R1, 20   # 0x0102
        SHLI             R1, R10, 2   # 0x0106
        ST_LOCAL         R1, 28   # 0x010a
        ST_LOCAL         R9, 40   # 0x010e
        ST_LOCAL         R10, 48   # 0x0112
        BRA_PRED         4, L012e   # 0x0116
        MOVI             R3, 0   # 0x011a
        MOVI             R1, 0   # 0x011e
        BRA              L03aa   # 0x0122
L0126:  C_MOV            R2, R13   # 0x0126
        C_MOV            R3, R0   # 0x0128
        BRA              L04f8   # 0x012a
L012e:  ANDI             R1, R10, -2   # 0x012e
        ST_LOCAL         R7, 52   # 0x0132
        ST_LOCAL         R1, 36   # 0x0136
        MOVI             R1, 0   # 0x013a
        ST_LOCAL         R11, 32   # 0x013e
L0142:  ADDI             R7, R12, 16   # 0x0142
        ADD              R2, R5, R7, R0   # 0x0146
        OR               R3, R5, R7, R0   # 0x014a
        AND              R10, R5, R7, R0   # 0x014e
        C_ANDN           R3, R2   # 0x0152
        SETP_LT_U_NP     P0, R0, R2, R15   # 0x0154
        LD_LOCAL         R2, 20   # 0x0158
        C_OR             R3, R10   # 0x015c
        SHRI             R3, R3, 31   # 0x015e
        ADD              R10, R6, R3, R0   # 0x0162
        SETP_EQ_NP       P1, R0, R3, R2   # 0x0166
        SETP_LT_U_NP     P2, R0, R10, R11   # 0x016a
        BRA_PRED         2, L017e   # 0x016e
        PAND             P0, 1, 0   # 0x0172
        BRA_PRED         0, L017e   # 0x0174
        C_MOV            R10, R4   # 0x0178
        C_MOV            R7, R12   # 0x017a
        C_BRA            L0266   # 0x017c
L017e:  LD_LOCAL         R2, 24   # 0x017e
        LD_LOCAL         R3, 28   # 0x0182
        ADDI             R10, R4, 4   # 0x0186
        OR               R14, R5, R10, R0   # 0x018a
        AND              R11, R5, R10, R0   # 0x018e
        C_ADD            R2, R3   # 0x0192
        ADD              R3, R5, R10, R0   # 0x0194
        ADD              R8, R5, R2, R0   # 0x0198
        OR               R9, R5, R2, R0   # 0x019c
        C_ANDN           R14, R3   # 0x01a0
        C_AND            R2, R5   # 0x01a2
        C_ANDN           R9, R8   # 0x01a4
        C_OR             R14, R11   # 0x01a6
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x01a8
        C_OR             R2, R9   # 0x01ac
        SHRI             R14, R14, 31   # 0x01ae
        SHRI             R2, R2, 31   # 0x01b2
        ADD              R11, R6, R14, R0   # 0x01b6
        ADD              R9, R6, R2, R0   # 0x01ba
        SETP_EQ_NP       P1, R0, R14, R2   # 0x01be
        SETP_LT_U_NP     P2, R0, R11, R9   # 0x01c2
        BRA_PRED         2, L01d6   # 0x01c6
        PAND             P0, 1, 0   # 0x01ca
        BRA_PRED         0, L01d6   # 0x01cc
        C_MOV            R10, R4   # 0x01d0
        C_MOV            R7, R12   # 0x01d2
        C_BRA            L0262   # 0x01d4
L01d6:  LD_LOCAL         R2, 40   # 0x01d6
        ANDI             R3, R1, 6   # 0x01da
        SHRI             R8, R13, 16   # 0x01de
        C_XOR            R2, R1   # 0x01e2
        C_SHLI           R2, 3   # 0x01e4
        ANDI             R2, R2, 120   # 0x01e6
        C_OR             R2, R3   # 0x01ea
        SHLI             R3, R13, 16   # 0x01ec
        LD_LOCAL         R13, 16   # 0x01f0
        ADD              R14, R3, R0, R0   # 0x01f4
        OR               R9, R3, R0, R0   # 0x01f8
        C_AND            R0, R3   # 0x01fc
        OR               R3, R5, R12, R0   # 0x01fe
        MULI             R2, R2, 257   # 0x0202
        C_ANDN           R9, R14   # 0x0206
        C_OR             R0, R9   # 0x0208
        ST_GLOBAL_IDX    R14, R13, R12, 0, 0   # 0x020a
        AND              R14, R5, R12, R0   # 0x020e
        SHRI             R0, R0, 31   # 0x0212
        C_ADD            R0, R8   # 0x0216
        ST_GLOBAL_IDX    R0, R13, R12, 0, 4   # 0x0218
        ADD              R0, R5, R12, R0   # 0x021c
        C_ANDN           R3, R0   # 0x0220
        C_OR             R3, R14   # 0x0222
        LD_LOCAL         R14, 12   # 0x0224
        SHRI             R3, R3, 31   # 0x0228
        C_ADD            R3, R6   # 0x022c
        ST_GLOBAL_IDX    R0, R13, R14, 0, 0   # 0x022e
        ST_GLOBAL_IDX    R3, R13, R14, 0, 4   # 0x0232
        ADD              R0, R5, R4, R0   # 0x0236
        OR               R3, R5, R4, R0   # 0x023a
        AND              R14, R5, R4, R0   # 0x023e
        C_ANDN           R3, R0   # 0x0242
        ST_GLOBAL_IDX    R0, R13, R12, 0, 8   # 0x0244
        MOVI             R0, 32767   # 0x0248
        C_OR             R3, R14   # 0x024c
        SHRI             R3, R3, 31   # 0x024e
        C_ADD            R3, R6   # 0x0252
        ST_GLOBAL_IDX    R3, R13, R12, 0, 12   # 0x0254
        SZ_GLOBAL_ST_16  R2, R13, R4, 0, 0   # 0x0258
        SZ_GLOBAL_ST_16  R0, R13, R4, 0, 2   # 0x025c
        C_MOV            R0, R12   # 0x0260
L0262:  LD_LOCAL         R11, 32   # 0x0262
L0266:  ADDI             R12, R7, 16   # 0x0266
        ADD              R2, R5, R12, R0   # 0x026a
        OR               R3, R5, R12, R0   # 0x026e
        AND              R4, R5, R12, R0   # 0x0272
        C_ANDN           R3, R2   # 0x0276
        SETP_LT_U_NP     P0, R0, R2, R15   # 0x0278
        LD_LOCAL         R2, 20   # 0x027c
        C_OR             R3, R4   # 0x0280
        SHRI             R3, R3, 31   # 0x0282
        ADD              R4, R6, R3, R0   # 0x0286
        SETP_EQ_NP       P1, R0, R3, R2   # 0x028a
        SETP_LT_U_NP     P2, R0, R4, R11   # 0x028e
        BRA_PRED         2, L02a2   # 0x0292
        PAND             P0, 1, 0   # 0x0296
        BRA_PRED         0, L02a2   # 0x0298
        C_MOV            R4, R10   # 0x029c
        C_MOV            R12, R7   # 0x029e
        C_BRA            L038c   # 0x02a0
L02a2:  LD_LOCAL         R2, 24   # 0x02a2
        LD_LOCAL         R3, 28   # 0x02a6
        ADDI             R4, R10, 4   # 0x02aa
        OR               R14, R5, R4, R0   # 0x02ae
        AND              R8, R5, R4, R0   # 0x02b2
        C_ADD            R2, R3   # 0x02b6
        ADD              R3, R5, R4, R0   # 0x02b8
        ADD              R9, R5, R2, R0   # 0x02bc
        OR               R11, R5, R2, R0   # 0x02c0
        C_ANDN           R14, R3   # 0x02c4
        C_AND            R2, R5   # 0x02c6
        C_ANDN           R11, R9   # 0x02c8
        C_OR             R14, R8   # 0x02ca
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x02cc
        C_OR             R2, R11   # 0x02d0
        SHRI             R14, R14, 31   # 0x02d2
        SHRI             R2, R2, 31   # 0x02d6
        ADD              R8, R6, R14, R0   # 0x02da
        ADD              R11, R6, R2, R0   # 0x02de
        SETP_EQ_NP       P1, R0, R14, R2   # 0x02e2
        SETP_LT_U_NP     P2, R0, R8, R11   # 0x02e6
        BRA_PRED         2, L02fa   # 0x02ea
        PAND             P0, 1, 0   # 0x02ee
        BRA_PRED         0, L02fa   # 0x02f0
        C_MOV            R4, R10   # 0x02f4
        C_MOV            R12, R7   # 0x02f6
        C_BRA            L0388   # 0x02f8
L02fa:  LD_LOCAL         R3, 40   # 0x02fa
        ORI              R2, R1, 1   # 0x02fe
        SHRI             R8, R13, 16   # 0x0302
        C_XOR            R3, R2   # 0x0306
        C_ANDI           R2, 7   # 0x0308
        C_SHLI           R3, 3   # 0x030a
        ANDI             R3, R3, 120   # 0x030c
        C_OR             R2, R3   # 0x0310
        SHLI             R3, R13, 16   # 0x0312
        LD_LOCAL         R13, 16   # 0x0316
        ADD              R14, R3, R0, R0   # 0x031a
        OR               R9, R3, R0, R0   # 0x031e
        C_AND            R0, R3   # 0x0322
        OR               R3, R5, R7, R0   # 0x0324
        MULI             R2, R2, 257   # 0x0328
        C_ANDN           R9, R14   # 0x032c
        C_OR             R0, R9   # 0x032e
        ST_GLOBAL_IDX    R14, R13, R7, 0, 0   # 0x0330
        AND              R14, R5, R7, R0   # 0x0334
        SHRI             R0, R0, 31   # 0x0338
        C_ADD            R0, R8   # 0x033c
        ST_GLOBAL_IDX    R0, R13, R7, 0, 4   # 0x033e
        ADD              R0, R5, R7, R0   # 0x0342
        C_ANDN           R3, R0   # 0x0346
        C_OR             R3, R14   # 0x0348
        LD_LOCAL         R14, 12   # 0x034a
        SHRI             R3, R3, 31   # 0x034e
        C_ADD            R3, R6   # 0x0352
        ST_GLOBAL_IDX    R0, R13, R14, 0, 0   # 0x0354
        ST_GLOBAL_IDX    R3, R13, R14, 0, 4   # 0x0358
        ADD              R0, R5, R10, R0   # 0x035c
        OR               R3, R5, R10, R0   # 0x0360
        AND              R14, R5, R10, R0   # 0x0364
        C_ANDN           R3, R0   # 0x0368
        ST_GLOBAL_IDX    R0, R13, R7, 0, 8   # 0x036a
        MOVI             R0, 32767   # 0x036e
        C_OR             R3, R14   # 0x0372
        SHRI             R3, R3, 31   # 0x0374
        C_ADD            R3, R6   # 0x0378
        ST_GLOBAL_IDX    R3, R13, R7, 0, 12   # 0x037a
        SZ_GLOBAL_ST_16  R2, R13, R10, 0, 0   # 0x037e
        SZ_GLOBAL_ST_16  R0, R13, R10, 0, 2   # 0x0382
        C_MOV            R0, R7   # 0x0386
L0388:  LD_LOCAL         R11, 32   # 0x0388
L038c:  LD_LOCAL         R2, 36   # 0x038c
        C_ADDI           R1, 2   # 0x0390
        SETP_EQ_NP       P0, R0, R2, R1   # 0x0392
        BRA_PRED         4, L0142   # 0x0396
        C_MOV            R2, R13   # 0x039a
        C_MOV            R3, R0   # 0x039c
        LD_LOCAL         R9, 40   # 0x039e
        LD_LOCAL         R10, 48   # 0x03a2
        LD_LOCAL         R7, 52   # 0x03a6
L03aa:  SETP_EQ_NPI      P0, R0, R7, 0   # 0x03aa
        BRA_PRED         0, L04f8   # 0x03ae
        ADDI             R2, R12, 16   # 0x03b2
        ADD              R3, R5, R2, R0   # 0x03b6
        OR               R7, R5, R2, R0   # 0x03ba
        C_AND            R2, R5   # 0x03be
        C_ANDN           R7, R3   # 0x03c0
        C_OR             R2, R7   # 0x03c2
        SHRI             R7, R2, 31   # 0x03c4
        ADD              R2, R6, R7, R0   # 0x03c8
        ST_LOCAL         R2, 32   # 0x03cc
        LD_LOCAL         R2, 24   # 0x03d0
        LD_LOCAL         R14, 28   # 0x03d4
        C_MOV            R8, R11   # 0x03d8
        ADDI             R11, R4, 4   # 0x03da
        ADD              R9, R5, R11, R0   # 0x03de
        ADD              R10, R2, R14, R0   # 0x03e2
        OR               R14, R5, R11, R0   # 0x03e6
        C_AND            R11, R5   # 0x03ea
        C_ANDN           R14, R9   # 0x03ec
        C_OR             R14, R11   # 0x03ee
        OR               R11, R5, R10, R0   # 0x03f0
        SHRI             R14, R14, 31   # 0x03f4
        ADD              R2, R6, R14, R0   # 0x03f8
        ST_LOCAL         R2, 24   # 0x03fc
        SETP_LE_U_NP     P0, R0, R15, R3   # 0x0400
        LD_LOCAL         R3, 20   # 0x0404
        ADD              R2, R5, R10, R0   # 0x0408
        C_AND            R10, R5   # 0x040c
        C_ANDN           R11, R2   # 0x040e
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
        SETP_EQ_NP       P2, R0, R14, R10   # 0x0436
        LD_LOCAL         R2, 24   # 0x043a
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x043e
        LD_PRED_LOCAL    2, 52   # 0x0442
        BRA_PRED         1, L04ec   # 0x0446
        LD_PRED_LOCAL    2, 56   # 0x044a
        LD_LOCAL         R9, 40   # 0x044e
        PAND             P1, 2, 1   # 0x0452
        POR              P0, 0, 1   # 0x0454
        BRA_PRED         4, L04e6   # 0x0456
        XOR              R2, R1, R9, R0   # 0x045a
        C_ANDI           R1, 7   # 0x045e
        SHRI             R7, R13, 16   # 0x0460
        C_SHLI           R2, 3   # 0x0464
        ANDI             R2, R2, 120   # 0x0466
        C_OR             R1, R2   # 0x046a
        SHLI             R2, R13, 16   # 0x046c
        ADD              R3, R2, R0, R0   # 0x0470
        OR               R14, R2, R0, R0   # 0x0474
        C_AND            R0, R2   # 0x0478
        OR               R2, R5, R12, R0   # 0x047a
        MULI             R1, R1, 257   # 0x047e
        C_ANDN           R14, R3   # 0x0482
        C_OR             R0, R14   # 0x0484
        SHRI             R0, R0, 31   # 0x0486
        C_ADD            R0, R7   # 0x048a
        LD_LOCAL         R7, 16   # 0x048c
        ST_GLOBAL_IDX    R3, R7, R12, 0, 0   # 0x0490
        ST_GLOBAL_IDX    R0, R7, R12, 0, 4   # 0x0494
        ADD              R0, R5, R12, R0   # 0x0498
        AND              R3, R5, R12, R0   # 0x049c
        C_ANDN           R2, R0   # 0x04a0
        C_OR             R2, R3   # 0x04a2
        LD_LOCAL         R3, 12   # 0x04a4
        SHRI             R2, R2, 31   # 0x04a8
        C_ADD            R2, R6   # 0x04ac
        ST_GLOBAL_IDX    R0, R7, R3, 0, 0   # 0x04ae
        ST_GLOBAL_IDX    R2, R7, R3, 0, 4   # 0x04b2
        ADD              R0, R5, R4, R0   # 0x04b6
        OR               R2, R5, R4, R0   # 0x04ba
        AND              R3, R5, R4, R0   # 0x04be
        C_ANDN           R2, R0   # 0x04c2
        ST_GLOBAL_IDX    R0, R7, R12, 0, 8   # 0x04c4
        MOVI             R0, 32767   # 0x04c8
        C_OR             R2, R3   # 0x04cc
        SHRI             R2, R2, 31   # 0x04ce
        C_ADD            R2, R6   # 0x04d2
        ST_GLOBAL_IDX    R2, R7, R12, 0, 12   # 0x04d4
        SZ_GLOBAL_ST_16  R1, R7, R4, 0, 0   # 0x04d8
        SZ_GLOBAL_ST_16  R0, R7, R4, 0, 2   # 0x04dc
        C_MOV            R2, R7   # 0x04e0
        C_MOV            R3, R12   # 0x04e2
        C_BRA            L04f4   # 0x04e4
L04e6:  C_MOV            R2, R13   # 0x04e6
        C_MOV            R3, R0   # 0x04e8
        C_BRA            L04f4   # 0x04ea
L04ec:  C_MOV            R2, R13   # 0x04ec
        C_MOV            R3, R0   # 0x04ee
        LD_LOCAL         R9, 40   # 0x04f0
L04f4:  LD_LOCAL         R10, 48   # 0x04f4
L04f8:  LD_GLOBAL_IDX    R0, R2, R3, 0, 0   # 0x04f8
        LD_GLOBAL_IDX    R4, R2, R3, 0, 4   # 0x04fc
        MOVI             R1, 65535   # 0x0500
        AND              R5, R4, R1, R0   # 0x0504
        C_OR             R5, R0   # 0x0508
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x050a
        BRA_PRED         0, L0596   # 0x050e
        SHRI             R5, R0, 16   # 0x0512
        MOVI             R14, 1   # 0x0516
        AND              R8, R0, R1, R0   # 0x051a
        MOVI48           R0, 3435973837   # 0x051e
        SHLI             R4, R4, 16   # 0x0524
        MUL_HI_U         R0, R10, R0, R0   # 0x0528
        OR               R15, R4, R5, R0   # 0x052c
        MOVI             R4, 16383   # 0x0530
        C_SHRI           R0, 2   # 0x0534
L0536:  C_MOV            R5, R8   # 0x0536
        C_MOV            R6, R15   # 0x0538
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x053a
        ADDI             R7, R14, 1   # 0x053e
        BRA_PRED         0, L0554   # 0x0542
        C_XOR            R14, R9   # 0x0546
        SHLI             R15, R7, 8   # 0x0548
        C_AND            R14, R4   # 0x054c
        ANDI             R15, R15, 1792   # 0x054e
        C_OR             R14, R15   # 0x0552
L0554:  LD_GLOBAL_IDX    R15, R2, R3, 0, 8   # 0x0554
        LD_GLOBAL_IDX    R2, R2, R3, 0, 12   # 0x0558
        SHRI             R3, R15, 16   # 0x055c
        SHLI             R2, R2, 16   # 0x0560
        C_OR             R2, R3   # 0x0564
        AND              R3, R15, R1, R0   # 0x0566
        SZ_GLOBAL_ST_16  R14, R2, R3, 0, 2   # 0x056a
        LD_GLOBAL_IDX    R2, R6, R5, 0, 0   # 0x056e
        LD_GLOBAL_IDX    R3, R6, R5, 0, 4   # 0x0572
        SHLI             R15, R3, 16   # 0x0576
        C_AND            R3, R1   # 0x057a
        SHRI             R14, R2, 16   # 0x057c
        AND              R8, R2, R1, R0   # 0x0580
        C_OR             R2, R3   # 0x0584
        C_OR             R15, R14   # 0x0586
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0588
        C_MOV            R2, R6   # 0x058c
        C_MOV            R3, R5   # 0x058e
        C_MOV            R14, R7   # 0x0590
        BRA_PRED         0, L0536   # 0x0592
L0596:  MOVI             R8, 1   # 0x0596
        MOVI             R4, 0   # 0x059a
L059e:  LD_LOCAL         R10, 16   # 0x059e
        LD_LOCAL         R9, 12   # 0x05a2
        MOVI             R2, 0   # 0x05a6
        ST_LOCAL         R2, 16   # 0x05aa
        MOVI             R7, 0   # 0x05ae
        MOVI             R14, 0   # 0x05b2
        MOVI             R0, 0   # 0x05b6
        ST_LOCAL         R2, 12   # 0x05ba
        ST_LOCAL         R8, 24   # 0x05be
L05c2:  SETP_LT_NPI      P0, R0, R8, 1   # 0x05c2
        BRA_PRED         0, L0606   # 0x05c6
        C_MOV            R11, R10   # 0x05ca
        MOVI             R2, 0   # 0x05cc
        C_MOV            R3, R9   # 0x05d0
L05d2:  LD_GLOBAL_IDX    R5, R11, R3, 0, 0   # 0x05d2
        LD_GLOBAL_IDX    R3, R11, R3, 0, 4   # 0x05d6
        AND              R6, R3, R1, R0   # 0x05da
        C_OR             R6, R5   # 0x05de
        SETP_NE_NPI      P0, R0, R6, 0   # 0x05e0
        BRA_PRED         4, L0610   # 0x05e4
        C_ADDI           R2, 1   # 0x05e8
        SHRI             R6, R5, 16   # 0x05ea
        SHLI             R3, R3, 16   # 0x05ee
        OR               R11, R3, R6, R0   # 0x05f2
        AND              R3, R5, R1, R0   # 0x05f6
        SETP_EQ_NP       P0, R0, R8, R2   # 0x05fa
        BRA_PRED         4, L05d2   # 0x05fe
        C_MOV            R15, R8   # 0x0602
        C_BRA            L061c   # 0x0604
L0606:  MOVI             R15, 0   # 0x0606
        C_MOV            R11, R10   # 0x060a
        C_MOV            R3, R9   # 0x060c
        C_BRA            L061c   # 0x060e
L0610:  ADDI             R15, R2, 1   # 0x0610
        MOVI             R11, 0   # 0x0614
        MOVI             R3, 0   # 0x0618
L061c:  ADDI             R2, R7, 1   # 0x061c
        ST_LOCAL         R7, 28   # 0x0620
        ST_LOCAL         R2, 20   # 0x0624
        C_MOV            R2, R10   # 0x0628
        C_MOV            R7, R9   # 0x062a
L062c:  C_MOV            R13, R2   # 0x062c
        C_MOV            R12, R7   # 0x062e
        C_MOV            R10, R11   # 0x0630
        C_MOV            R9, R3   # 0x0632
L0634:  SETP_LT_NP       P0, R0, R4, R15   # 0x0634
        BRA_PRED         0, L066a   # 0x0638
        SETP_LT_NPI      P0, R0, R8, 1   # 0x063c
        SHLI             R2, R10, 16   # 0x0640
        SHRI             R5, R10, 16   # 0x0644
        ADD              R3, R2, R9, R0   # 0x0648
        OR               R6, R2, R9, R0   # 0x064c
        C_AND            R2, R9   # 0x0650
        C_ANDN           R6, R3   # 0x0652
        C_OR             R2, R6   # 0x0654
        SHRI             R2, R2, 31   # 0x0656
        C_ADD            R2, R5   # 0x065a
        C_OR             R2, R3   # 0x065c
        BRA_PRED         0, L07bc   # 0x065e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0662
        BRA_PRED         0, L07bc   # 0x0666
L066a:  SETP_NE_NPI      P0, R0, R15, 0   # 0x066a
        BRA_PRED         4, L072a   # 0x066e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x0672
        BRA_PRED         0, L0706   # 0x0676
        SHLI             R2, R10, 16   # 0x067a
        SHRI             R5, R10, 16   # 0x067e
        ADD              R3, R2, R9, R0   # 0x0682
        OR               R6, R2, R9, R0   # 0x0686
        C_AND            R2, R9   # 0x068a
        C_ANDN           R6, R3   # 0x068c
        C_OR             R2, R6   # 0x068e
        SHRI             R2, R2, 31   # 0x0690
        C_ADD            R2, R5   # 0x0694
        C_OR             R2, R3   # 0x0696
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0698
        BRA_PRED         4, L0706   # 0x069c
        LD_GLOBAL_IDX    R2, R13, R12, 0, 8   # 0x06a0
        LD_GLOBAL_IDX    R3, R13, R12, 0, 12   # 0x06a4
        SHRI             R5, R2, 16   # 0x06a8
        SHLI             R3, R3, 16   # 0x06ac
        C_AND            R2, R1   # 0x06b0
        C_OR             R3, R5   # 0x06b2
        LD_GLOBAL_IDX    R5, R10, R9, 0, 8   # 0x06b4
        LD_GLOBAL_IDX    R6, R10, R9, 0, 12   # 0x06b8
        SHRI             R7, R5, 16   # 0x06bc
        SHLI             R6, R6, 16   # 0x06c0
        C_AND            R5, R1   # 0x06c4
        C_OR             R6, R7   # 0x06c6
        SZ_GLOBAL_LD_U8  R7, R3, R2, 0, 1   # 0x06c8
        SZ_GLOBAL_ST_8   R7, R3, R2, 0, 0   # 0x06cc
        SZ_GLOBAL_LD_U8  R7, R6, R5, 0, 1   # 0x06d0
        SZ_GLOBAL_ST_8   R7, R6, R5, 0, 0   # 0x06d4
        SZ_GLOBAL_LD_U16 R2, R3, R2, 0, 2   # 0x06d8
        SZ_GLOBAL_LD_U16 R3, R6, R5, 0, 2   # 0x06dc
        SHLI             R2, R2, 16   # 0x06e0
        SHLI             R3, R3, 16   # 0x06e4
        SRAI             R2, R2, 16   # 0x06e8
        SRAI             R3, R3, 16   # 0x06ec
        SETP_LT_NP       P0, R0, R3, R2   # 0x06f0
        BRA_PRED         4, L0706   # 0x06f4
        LD_GLOBAL_IDX    R2, R10, R9, 0, 0   # 0x06f8
        LD_GLOBAL_IDX    R3, R10, R9, 0, 4   # 0x06fc
        ADDI             R8, R8, -1   # 0x0700
        C_BRA            L073a   # 0x0704
L0706:  LD_GLOBAL_IDX    R3, R13, R12, 0, 0   # 0x0706
        LD_GLOBAL_IDX    R2, R13, R12, 0, 4   # 0x070a
        ADDI             R15, R15, -1   # 0x070e
        C_MOV            R11, R10   # 0x0712
        SHRI             R5, R3, 16   # 0x0714
        SHLI             R2, R2, 16   # 0x0718
        AND              R7, R3, R1, R0   # 0x071c
        C_MOV            R3, R9   # 0x0720
        C_OR             R2, R5   # 0x0722
        C_MOV            R5, R13   # 0x0724
        C_MOV            R6, R12   # 0x0726
        C_BRA            L0752   # 0x0728
L072a:  LD_GLOBAL_IDX    R2, R10, R9, 0, 0   # 0x072a
        LD_GLOBAL_IDX    R3, R10, R9, 0, 4   # 0x072e
        ADDI             R8, R8, -1   # 0x0732
        MOVI             R15, 0   # 0x0736
L073a:  SHRI             R5, R2, 16   # 0x073a
        SHLI             R3, R3, 16   # 0x073e
        OR               R11, R3, R5, R0   # 0x0742
        AND              R3, R2, R1, R0   # 0x0746
        C_MOV            R2, R13   # 0x074a
        C_MOV            R7, R12   # 0x074c
        C_MOV            R5, R10   # 0x074e
        C_MOV            R6, R9   # 0x0750
L0752:  SHLI             R9, R14, 16   # 0x0752
        SHRI             R12, R14, 16   # 0x0756
        ADD              R10, R9, R0, R0   # 0x075a
        OR               R13, R9, R0, R0   # 0x075e
        C_AND            R9, R0   # 0x0762
        C_ANDN           R13, R10   # 0x0764
        C_OR             R9, R13   # 0x0766
        SHRI             R9, R9, 31   # 0x0768
        C_ADD            R9, R12   # 0x076c
        C_OR             R9, R10   # 0x076e
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x0770
        BRA_PRED         0, L07ac   # 0x0774
        SHLI             R9, R5, 16   # 0x0778
        SHRI             R12, R5, 16   # 0x077c
        ADD              R10, R9, R6, R0   # 0x0780
        OR               R13, R9, R6, R0   # 0x0784
        C_AND            R9, R6   # 0x0788
        ST_GLOBAL_IDX    R10, R14, R0, 0, 0   # 0x078a
        C_ANDN           R13, R10   # 0x078e
        C_OR             R9, R13   # 0x0790
        SHRI             R9, R9, 31   # 0x0792
        C_ADD            R9, R12   # 0x0796
        ST_GLOBAL_IDX    R9, R14, R0, 0, 4   # 0x0798
        C_MOV            R13, R2   # 0x079c
        C_MOV            R12, R7   # 0x079e
        C_MOV            R10, R11   # 0x07a0
        C_MOV            R9, R3   # 0x07a2
        C_MOV            R14, R5   # 0x07a4
        C_MOV            R0, R6   # 0x07a6
        BRA              L0634   # 0x07a8
L07ac:  ST_LOCAL         R5, 16   # 0x07ac
        ST_LOCAL         R6, 12   # 0x07b0
        C_MOV            R14, R5   # 0x07b4
        C_MOV            R0, R6   # 0x07b6
        BRA              L062c   # 0x07b8
L07bc:  SETP_EQ_NPI      P0, R0, R2, 0   # 0x07bc
        LD_LOCAL         R8, 24   # 0x07c0
        LD_LOCAL         R7, 20   # 0x07c4
        BRA_PRED         4, L05c2   # 0x07c8
        ST_GLOBAL_IDX    R4, R14, R0, 0, 0   # 0x07cc
        ST_GLOBAL_IDX    R4, R14, R0, 0, 4   # 0x07d0
        C_SHLI           R8, 1   # 0x07d4
        LD_LOCAL         R0, 28   # 0x07d6
        SETP_NE_NPI      P0, R0, R0, 0   # 0x07da
        BRA_PRED         0, L059e   # 0x07de
        LD_LOCAL         R14, 44   # 0x07e2
        LD_LOCAL         R1, 16   # 0x07e6
        LD_LOCAL         R2, 12   # 0x07ea
        C_RET            224   # 0x07ee
        MOVI             R15, 1   # 0x07f0
        ST_LOCAL         R14, 48   # 0x07f4
        ST_LOCAL         R6, 52   # 0x07f8
        ST_LOCAL         R5, 56   # 0x07fc
        ST_LOCAL         R3, 24   # 0x0800
        C_MOV            R0, R1   # 0x0804
        SETP_LT_U_NP     P0, R0, R15, R4   # 0x0806
        MOV_P            R15, 0, R4, R0, R0   # 0x080a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x080e
        BRA_PRED         0, L0834   # 0x0812
        MOVI48           R7, 4294967295   # 0x0816
        MOVI             R3, 8   # 0x081c
L0820:  ADDI             R4, R7, 2   # 0x0820
        C_ADDI           R7, 1   # 0x0824
        C_MUL_LO         R4, R3   # 0x0826
        C_ADDI           R3, 8   # 0x0828
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x082a
        BRA_PRED         0, L0820   # 0x082e
        C_BRA            L083a   # 0x0832
L0834:  MOVI48           R7, 4294967295   # 0x0834
L083a:  LD_LOCAL         R0, 24   # 0x083a
        SHLI             R1, R2, 16   # 0x083e
        ST_LOCAL         R1, 60   # 0x0842
        SHRI             R4, R2, 16   # 0x0846
        C_ADD            R0, R1   # 0x084a
        C_NEG            R3, R0   # 0x084c
        ANDI             R5, R3, 3   # 0x084e
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x0852
        ST_LOCAL         R4, 64   # 0x0856
        C_MOV            R3, R4   # 0x085a
        ADD              R4, R0, R5, R0   # 0x085c
        ADDI_P           R3, 0, R3, 1   # 0x0860
        ST_LOCAL         R5, 32   # 0x0864
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0868
        MUL_LO           R0, R7, R7, R0   # 0x086c
        SHLI             R1, R0, 1   # 0x0870
        ADDI_P           R3, 0, R3, 1   # 0x0874
        SHRI             R0, R0, 31   # 0x0878
        ADD              R5, R4, R1, R0   # 0x087c
        ST_LOCAL         R1, 28   # 0x0880
        C_ADD            R0, R3   # 0x0884
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x0886
        ADDI_P           R0, 0, R0, 1   # 0x088a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x088e
        BRA_PRED         0, L09f8   # 0x0892
        LD_LOCAL         R1, 24   # 0x0896
        ANDI             R14, R7, 1   # 0x089a
        MOVI             R4, 1   # 0x089e
        MOVI48           R10, 4294901760   # 0x08a2
        ANDI             R9, R7, -2   # 0x08a8
        SHLI             R8, R7, 1   # 0x08ac
        MOVI             R12, 0   # 0x08b0
        C_NEG            R0, R1   # 0x08b4
        C_ANDI           R0, 3   # 0x08b6
        ADD              R11, R1, R0, R0   # 0x08b8
        LD_LOCAL         R0, 28   # 0x08bc
        ST_LOCAL         R7, 36   # 0x08c0
        ST_LOCAL         R14, 40   # 0x08c4
        ST_LOCAL         R8, 44   # 0x08c8
        ADD              R13, R11, R0, R0   # 0x08cc
        MOVI             R0, 0   # 0x08d0
L08d4:  SETP_EQ_NPI      P0, R0, R7, 1   # 0x08d4
        BRA_PRED         4, L08e2   # 0x08d8
        MOVI             R5, 0   # 0x08dc
        C_BRA            L099e   # 0x08e0
L08e2:  ST_LOCAL         R12, 20   # 0x08e2
        ST_LOCAL         R0, 16   # 0x08e6
        SHLI             R0, R4, 1   # 0x08ea
        MOVI             R3, 0   # 0x08ee
        MOVI             R5, 0   # 0x08f2
        ST_LOCAL         R0, 12   # 0x08f6
L08fa:  ADD              R7, R4, R5, R0   # 0x08fa
        MOVI48           R8, 4294901760   # 0x08fe
        C_MOV            R0, R9   # 0x0904
        LD_LOCAL         R1, 12   # 0x0906
        C_ADDI           R5, 2   # 0x090a
        MUL_LO           R9, R15, R7, R0   # 0x090c
        ADDI             R14, R7, 1   # 0x0910
        SRAI             R12, R9, 31   # 0x0914
        SHRI             R12, R12, 16   # 0x0918
        MADLO            R15, R15, R7, R12   # 0x091c
        ADD              R12, R13, R3, R0   # 0x0920
        C_AND            R15, R10   # 0x0924
        SUB              R15, R9, R15, R0   # 0x0926
        ADD              R9, R1, R3, R0   # 0x092a
        ADD              R1, R11, R3, R0   # 0x092e
        C_ADDI           R3, 4   # 0x0932
        C_ADD            R7, R15   # 0x0934
        ADD              R6, R9, R15, R0   # 0x0936
        SZ_GLOBAL_ST_16  R7, R2, R12, 0, 0   # 0x093a
        MUL_LO           R7, R15, R14, R0   # 0x093e
        ANDI             R6, R6, 255   # 0x0942
        SRAI             R10, R7, 31   # 0x0946
        SZ_GLOBAL_ST_16  R6, R2, R1, 0, 0   # 0x094a
        C_ADDI           R1, 2   # 0x094e
        SHRI             R6, R10, 16   # 0x0950
        ADDI             R10, R12, 2   # 0x0954
        MAD_ACC          R6, R15, R14   # 0x0958
        C_AND            R6, R8   # 0x095a
        SUB              R15, R7, R6, R0   # 0x095c
        ADD              R6, R14, R15, R0   # 0x0960
        ADD              R7, R9, R15, R0   # 0x0964
        C_MOV            R9, R0   # 0x0968
        SZ_GLOBAL_ST_16  R6, R2, R10, 0, 0   # 0x096a
        ADDI             R6, R7, 2   # 0x096e
        MOVI48           R10, 4294901760   # 0x0972
        ANDI             R6, R6, 255   # 0x0978
        SZ_GLOBAL_ST_16  R6, R2, R1, 0, 0   # 0x097c
        SETP_NE_NP       P0, R0, R9, R5   # 0x0980
        BRA_PRED         0, L08fa   # 0x0984
        LD_LOCAL         R7, 36   # 0x0988
        LD_LOCAL         R14, 40   # 0x098c
        LD_LOCAL         R8, 44   # 0x0990
        LD_LOCAL         R0, 16   # 0x0994
        LD_LOCAL         R12, 20   # 0x0998
        C_ADD            R4, R5   # 0x099c
L099e:  SETP_EQ_NPI      P0, R0, R14, 0   # 0x099e
        BRA_PRED         0, L09e8   # 0x09a2
        MUL_LO           R3, R15, R4, R0   # 0x09a6
        MUL_LO           R1, R12, R7, R0   # 0x09aa
        SRAI             R6, R3, 31   # 0x09ae
        C_ADD            R1, R5   # 0x09b2
        LD_LOCAL         R5, 24   # 0x09b4
        SHRI             R6, R6, 16   # 0x09b8
        C_SHLI           R1, 1   # 0x09bc
        MAD_ACC          R6, R15, R4   # 0x09be
        C_AND            R6, R10   # 0x09c0
        SUB              R15, R3, R6, R0   # 0x09c2
        LD_LOCAL         R6, 32   # 0x09c6
        ADD              R3, R15, R4, R0   # 0x09ca
        C_ADD            R5, R6   # 0x09ce
        C_ADD            R1, R5   # 0x09d0
        LD_LOCAL         R5, 28   # 0x09d2
        C_ADD            R5, R1   # 0x09d6
        SZ_GLOBAL_ST_16  R3, R2, R5, 0, 0   # 0x09d8
        C_ADD            R3, R4   # 0x09dc
        C_ADDI           R4, 1   # 0x09de
        ANDI             R3, R3, 255   # 0x09e0
        SZ_GLOBAL_ST_16  R3, R2, R1, 0, 0   # 0x09e4
L09e8:  C_ADDI           R12, 1   # 0x09e8
        C_ADD            R11, R8   # 0x09ea
        C_ADD            R13, R8   # 0x09ec
        C_ADD            R0, R7   # 0x09ee
        SETP_NE_NP       P0, R0, R12, R7   # 0x09f0
        BRA_PRED         0, L08d4   # 0x09f4
L09f8:  LD_LOCAL         R0, 24   # 0x09f8
        LD_LOCAL         R1, 32   # 0x09fc
        LD_LOCAL         R6, 60   # 0x0a00
        LD_LOCAL         R14, 64   # 0x0a04
        LD_LOCAL         R4, 52   # 0x0a08
        LD_LOCAL         R5, 56   # 0x0a0c
        C_ADD            R0, R1   # 0x0a10
        ADD              R1, R6, R0, R0   # 0x0a12
        OR               R2, R6, R0, R0   # 0x0a16
        AND              R3, R6, R0, R0   # 0x0a1a
        C_ANDN           R2, R1   # 0x0a1e
        ST_GLOBAL_IDX    R1, R5, R4, 0, 8   # 0x0a20
        C_OR             R2, R3   # 0x0a24
        SHRI             R2, R2, 31   # 0x0a26
        C_ADD            R2, R14   # 0x0a2a
        ST_GLOBAL_IDX    R2, R5, R4, 0, 12   # 0x0a2c
        LD_LOCAL         R15, 28   # 0x0a30
        C_ADD            R0, R15   # 0x0a34
        ADD              R1, R6, R0, R0   # 0x0a36
        OR               R2, R6, R0, R0   # 0x0a3a
        AND              R3, R6, R0, R0   # 0x0a3e
        C_ADD            R0, R15   # 0x0a42
        C_ANDN           R2, R1   # 0x0a44
        ST_GLOBAL_IDX    R1, R5, R4, 0, 16   # 0x0a46
        ADD              R1, R6, R0, R0   # 0x0a4a
        C_OR             R2, R3   # 0x0a4e
        C_NEG            R1, R1   # 0x0a50
        SHRI             R2, R2, 31   # 0x0a52
        C_ANDI           R1, 3   # 0x0a56
        C_ADD            R2, R14   # 0x0a58
        C_ADD            R0, R1   # 0x0a5a
        ST_GLOBAL_IDX    R2, R5, R4, 0, 20   # 0x0a5c
        ADD              R1, R6, R0, R0   # 0x0a60
        OR               R2, R6, R0, R0   # 0x0a64
        C_AND            R0, R6   # 0x0a68
        C_ANDN           R2, R1   # 0x0a6a
        ST_GLOBAL_IDX    R1, R5, R4, 0, 24   # 0x0a6c
        C_OR             R0, R2   # 0x0a70
        SHRI             R0, R0, 31   # 0x0a72
        C_ADD            R0, R14   # 0x0a76
        ST_GLOBAL_IDX    R0, R5, R4, 0, 28   # 0x0a78
        ST_GLOBAL_IDX    R7, R5, R4, 0, 0   # 0x0a7c
        LD_LOCAL         R14, 48   # 0x0a80
        C_MOV            R1, R7   # 0x0a84
        C_RET            224   # 0x0a86
        ADDI             R5, R1, -1   # 0x0a88
        ST_LOCAL         R14, 12   # 0x0a8c
        ST_LOCAL         R1, 16   # 0x0a90
        SETP_LT_U_NPI    P0, R0, R5, 2   # 0x0a94
        MOVI             R0, 0   # 0x0a98
        BRA_PRED         0, L0ba0   # 0x0a9c
        MOVI             R9, 0   # 0x0aa0
        MOVI             R6, 65535   # 0x0aa4
        MOVI             R7, 2   # 0x0aa8
        MOVI             R10, 0   # 0x0aac
        MOVI             R8, 0   # 0x0ab0
L0ab4:  SETP_EQ_NPI      P0, R0, R8, 0   # 0x0ab4
        BRA_PRED         0, L0b26   # 0x0ab8
        SETP_LT_U_NPI    P0, R0, R8, 4   # 0x0abc
        BRA_PRED         0, L0b16   # 0x0ac0
        ADD              R11, R4, R0, R0   # 0x0ac4
        MOVI             R12, 0   # 0x0ac8
L0acc:  ADD              R13, R12, R10, R0   # 0x0acc
        SZ_GLOBAL_LD_U8  R14, R9, R13, 0, 0   # 0x0ad0
        ADD              R15, R11, R12, R0   # 0x0ad4
        ADDI             R1, R15, 1   # 0x0ad8
        C_ADDI           R12, 4   # 0x0adc
        SZ_GLOBAL_ST_8   R14, R3, R15, 0, 0   # 0x0ade
        ADDI             R14, R13, 1   # 0x0ae2
        SZ_GLOBAL_LD_U8  R14, R9, R14, 0, 0   # 0x0ae6
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0aea
        ADDI             R1, R13, 2   # 0x0aee
        ADDI             R14, R15, 2   # 0x0af2
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0af6
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0afa
        ADDI             R1, R13, 3   # 0x0afe
        ADDI             R14, R15, 3   # 0x0b02
        SZ_GLOBAL_LD_U8  R1, R9, R1, 0, 0   # 0x0b06
        SZ_GLOBAL_ST_8   R1, R3, R14, 0, 0   # 0x0b0a
        SETP_NE_NP       P0, R0, R8, R12   # 0x0b0e
        BRA_PRED         0, L0acc   # 0x0b12
L0b16:  C_ADD            R0, R8   # 0x0b16
        MOVI             R14, 44   # 0x0b18
        ADD              R1, R0, R4, R0   # 0x0b1c
        C_ADDI           R0, 1   # 0x0b20
        SZ_GLOBAL_ST_8   R14, R3, R1, 0, 0   # 0x0b22
L0b26:  C_ADDI           R2, 1   # 0x0b26
        MOVI             R8, 4   # 0x0b28
        ANDI             R10, R2, 7   # 0x0b2c
        SETP_LT_NP       P0, R0, R8, R10   # 0x0b30
        BRA_PRED         0, L0b4e   # 0x0b34
        SETP_LT_U_NPI    P0, R0, R10, 3   # 0x0b38
        MOVI             R9, 0   # 0x0b3c
        BRA_PRED         0, L0b6c   # 0x0b40
        MOVI             R8, 8   # 0x0b44
        MOVI             R9, 32   # 0x0b48
        C_BRA            L0b6c   # 0x0b4c
L0b4e:  ADDI             R1, R10, -5   # 0x0b4e
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x0b52
        BRA_PRED         0, L0b64   # 0x0b56
        MOVI             R8, 8   # 0x0b5a
        MOVI             R9, 96   # 0x0b5e
        C_BRA            L0b6c   # 0x0b62
L0b64:  MOVI             R8, 8   # 0x0b64
        MOVI             R9, 64   # 0x0b68
L0b6c:  LD_GLOBAL        R14, R7, 28   # 0x0b6c
        AND              R1, R2, R6, R0   # 0x0b70
        ANDI             R1, R1, 24   # 0x0b74
        C_ADD            R1, R9   # 0x0b78
        LD_GLOBAL_IDX    R15, R14, R1, 0, 0   # 0x0b7a
        LD_GLOBAL_IDX    R1, R14, R1, 0, 4   # 0x0b7e
        SHRI             R14, R15, 16   # 0x0b82
        SHLI             R1, R1, 16   # 0x0b86
        AND              R10, R15, R6, R0   # 0x0b8a
        OR               R9, R1, R14, R0   # 0x0b8e
        ADD              R1, R0, R8, R0   # 0x0b92
        C_ADDI           R1, 1   # 0x0b96
        SETP_LT_U_NP     P0, R0, R1, R5   # 0x0b98
        BRA_PRED         0, L0ab4   # 0x0b9c
L0ba0:  LD_LOCAL         R1, 16   # 0x0ba0
        SETP_LE_U_NP     P0, R0, R1, R0   # 0x0ba4
        BRA_PRED         0, L0c42   # 0x0ba8
        SUB              R2, R1, R0, R0   # 0x0bac
        ANDI             R5, R2, 7   # 0x0bb0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0bb4
        C_MOV            R2, R0   # 0x0bb8
        BRA_PRED         0, L0bda   # 0x0bba
        C_MOV            R2, R0   # 0x0bbe
        MOVI             R6, 0   # 0x0bc0
L0bc4:  ADD              R7, R4, R2, R0   # 0x0bc4
        SZ_GLOBAL_ST_8   R6, R3, R7, 0, 0   # 0x0bc8
        ADDI             R5, R5, -1   # 0x0bcc
        C_ADDI           R2, 1   # 0x0bd0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0bd2
        BRA_PRED         0, L0bc4   # 0x0bd6
L0bda:  C_SUB            R0, R1   # 0x0bda
        MOVI48           R5, 4294967288   # 0x0bdc
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x0be2
        BRA_PRED         0, L0c42   # 0x0be6
        C_NEG            R0, R1   # 0x0bea
        ADDI             R1, R2, 7   # 0x0bec
        MOVI             R2, 0   # 0x0bf0
L0bf4:  ADD              R5, R4, R1, R0   # 0x0bf4
        C_ADDI           R1, 8   # 0x0bf8
        ADDI             R6, R5, -7   # 0x0bfa
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0bfe
        ADDI             R6, R5, -6   # 0x0c02
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c06
        ADDI             R6, R5, -5   # 0x0c0a
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c0e
        ADDI             R6, R5, -4   # 0x0c12
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c16
        ADDI             R6, R5, -3   # 0x0c1a
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c1e
        ADDI             R6, R5, -2   # 0x0c22
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c26
        ADDI             R6, R5, -1   # 0x0c2a
        SZ_GLOBAL_ST_8   R2, R3, R6, 0, 0   # 0x0c2e
        ADD              R6, R0, R1, R0   # 0x0c32
        SZ_GLOBAL_ST_8   R2, R3, R5, 0, 0   # 0x0c36
        SETP_NE_NPI      P0, R0, R6, 7   # 0x0c3a
        BRA_PRED         0, L0bf4   # 0x0c3e
L0c42:  LD_LOCAL         R14, 12   # 0x0c42
        C_RET            224   # 0x0c46
        MOVI             R0, 32768   # 0x0c48
        SHRI             R3, R1, 1   # 0x0c4c
        ANDI             R5, R1, 128   # 0x0c50
        AND              R4, R1, R0, R0   # 0x0c54
        XOR              R0, R1, R2, R0   # 0x0c58
        C_SHRI           R2, 1   # 0x0c5c
        C_SHRI           R5, 7   # 0x0c5e
        C_ANDI           R0, 1   # 0x0c60
        C_SHRI           R4, 15   # 0x0c62
        SETP_NE_NPI      P0, R0, R0, 0   # 0x0c64
        MOVI48           R0, 4294942721   # 0x0c68
        XOR              R6, R2, R0, R0   # 0x0c6e
        MOV_P            R2, 0, R6, R0, R0   # 0x0c72
        SHRI             R6, R1, 2   # 0x0c76
        C_XOR            R3, R2   # 0x0c7a
        C_SHRI           R2, 1   # 0x0c7c
        C_ANDI           R3, 1   # 0x0c7e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0c80
        MOVI             R3, 32767   # 0x0c84
        C_AND            R2, R3   # 0x0c88
        XOR              R7, R2, R0, R0   # 0x0c8a
        MOV_P            R2, 0, R7, R0, R0   # 0x0c8e
        SHRI             R7, R1, 3   # 0x0c92
        C_XOR            R6, R2   # 0x0c96
        C_SHRI           R2, 1   # 0x0c98
        C_ANDI           R6, 1   # 0x0c9a
        C_AND            R2, R3   # 0x0c9c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0c9e
        XOR              R6, R2, R0, R0   # 0x0ca2
        MOV_P            R2, 0, R6, R0, R0   # 0x0ca6
        XOR              R6, R7, R2, R0   # 0x0caa
        C_SHRI           R2, 1   # 0x0cae
        SHRI             R7, R1, 4   # 0x0cb0
        C_ANDI           R6, 1   # 0x0cb4
        C_AND            R2, R3   # 0x0cb6
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cb8
        XOR              R6, R2, R0, R0   # 0x0cbc
        MOV_P            R2, 0, R6, R0, R0   # 0x0cc0
        XOR              R6, R7, R2, R0   # 0x0cc4
        C_SHRI           R2, 1   # 0x0cc8
        SHRI             R7, R1, 5   # 0x0cca
        C_ANDI           R6, 1   # 0x0cce
        C_AND            R2, R3   # 0x0cd0
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cd2
        XOR              R6, R2, R0, R0   # 0x0cd6
        MOV_P            R2, 0, R6, R0, R0   # 0x0cda
        XOR              R6, R7, R2, R0   # 0x0cde
        C_SHRI           R2, 1   # 0x0ce2
        SHRI             R7, R1, 6   # 0x0ce4
        C_ANDI           R6, 1   # 0x0ce8
        C_AND            R2, R3   # 0x0cea
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0cec
        XOR              R6, R2, R0, R0   # 0x0cf0
        MOV_P            R2, 0, R6, R0, R0   # 0x0cf4
        XOR              R6, R7, R2, R0   # 0x0cf8
        C_SHRI           R2, 1   # 0x0cfc
        C_ANDI           R6, 1   # 0x0cfe
        C_AND            R2, R3   # 0x0d00
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0d02
        XOR              R6, R2, R0, R0   # 0x0d06
        MOV_P            R2, 0, R6, R0, R0   # 0x0d0a
        ANDI             R6, R2, 1   # 0x0d0e
        C_SHRI           R2, 1   # 0x0d12
        C_AND            R2, R3   # 0x0d14
        SETP_EQ_NP       P0, R0, R5, R6   # 0x0d16
        SHRI             R6, R1, 9   # 0x0d1a
        XOR              R5, R2, R0, R0   # 0x0d1e
        MOV_P            R5, 0, R2, R0, R0   # 0x0d22
        SHRI             R2, R1, 8   # 0x0d26
        C_XOR            R2, R5   # 0x0d2a
        C_SHRI           R5, 1   # 0x0d2c
        C_ANDI           R2, 1   # 0x0d2e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d30
        AND              R2, R5, R3, R0   # 0x0d34
        XOR              R5, R2, R0, R0   # 0x0d38
        MOV_P            R2, 0, R5, R0, R0   # 0x0d3c
        XOR              R5, R6, R2, R0   # 0x0d40
        C_SHRI           R2, 1   # 0x0d44
        SHRI             R6, R1, 10   # 0x0d46
        C_ANDI           R5, 1   # 0x0d4a
        C_AND            R2, R3   # 0x0d4c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d4e
        XOR              R5, R2, R0, R0   # 0x0d52
        MOV_P            R2, 0, R5, R0, R0   # 0x0d56
        XOR              R5, R6, R2, R0   # 0x0d5a
        C_SHRI           R2, 1   # 0x0d5e
        SHRI             R6, R1, 11   # 0x0d60
        C_ANDI           R5, 1   # 0x0d64
        C_AND            R2, R3   # 0x0d66
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d68
        XOR              R5, R2, R0, R0   # 0x0d6c
        MOV_P            R2, 0, R5, R0, R0   # 0x0d70
        XOR              R5, R6, R2, R0   # 0x0d74
        C_SHRI           R2, 1   # 0x0d78
        SHRI             R6, R1, 12   # 0x0d7a
        C_ANDI           R5, 1   # 0x0d7e
        C_AND            R2, R3   # 0x0d80
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d82
        XOR              R5, R2, R0, R0   # 0x0d86
        MOV_P            R2, 0, R5, R0, R0   # 0x0d8a
        XOR              R5, R6, R2, R0   # 0x0d8e
        C_SHRI           R2, 1   # 0x0d92
        SHRI             R6, R1, 13   # 0x0d94
        C_ANDI           R5, 1   # 0x0d98
        C_AND            R2, R3   # 0x0d9a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0d9c
        XOR              R5, R2, R0, R0   # 0x0da0
        MOV_P            R2, 0, R5, R0, R0   # 0x0da4
        XOR              R5, R6, R2, R0   # 0x0da8
        C_SHRI           R2, 1   # 0x0dac
        SHRI             R6, R1, 14   # 0x0dae
        C_ANDI           R5, 1   # 0x0db2
        C_AND            R2, R3   # 0x0db4
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0db6
        XOR              R5, R2, R0, R0   # 0x0dba
        MOV_P            R2, 0, R5, R0, R0   # 0x0dbe
        XOR              R5, R6, R2, R0   # 0x0dc2
        C_SHRI           R2, 1   # 0x0dc6
        C_ANDI           R5, 1   # 0x0dc8
        C_AND            R2, R3   # 0x0dca
        SETP_NE_NPI      P0, R0, R5, 0   # 0x0dcc
        XOR              R5, R2, R0, R0   # 0x0dd0
        MOV_P            R2, 0, R5, R0, R0   # 0x0dd4
        ANDI             R5, R2, 1   # 0x0dd8
        C_SHRI           R2, 1   # 0x0ddc
        C_AND            R2, R3   # 0x0dde
        SETP_EQ_NP       P0, R0, R4, R5   # 0x0de0
        SHRI             R5, R1, 17   # 0x0de4
        XOR              R4, R2, R0, R0   # 0x0de8
        MOV_P            R4, 0, R2, R0, R0   # 0x0dec
        SHRI             R2, R1, 16   # 0x0df0
        C_XOR            R2, R4   # 0x0df4
        C_SHRI           R4, 1   # 0x0df6
        C_ANDI           R2, 1   # 0x0df8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0dfa
        AND              R2, R4, R3, R0   # 0x0dfe
        XOR              R4, R2, R0, R0   # 0x0e02
        MOV_P            R2, 0, R4, R0, R0   # 0x0e06
        XOR              R4, R5, R2, R0   # 0x0e0a
        C_SHRI           R2, 1   # 0x0e0e
        SHRI             R5, R1, 18   # 0x0e10
        C_ANDI           R4, 1   # 0x0e14
        C_AND            R2, R3   # 0x0e16
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e18
        XOR              R4, R2, R0, R0   # 0x0e1c
        MOV_P            R2, 0, R4, R0, R0   # 0x0e20
        XOR              R4, R5, R2, R0   # 0x0e24
        C_SHRI           R2, 1   # 0x0e28
        SHRI             R5, R1, 19   # 0x0e2a
        C_ANDI           R4, 1   # 0x0e2e
        C_AND            R2, R3   # 0x0e30
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e32
        XOR              R4, R2, R0, R0   # 0x0e36
        MOV_P            R2, 0, R4, R0, R0   # 0x0e3a
        XOR              R4, R5, R2, R0   # 0x0e3e
        C_SHRI           R2, 1   # 0x0e42
        SHRI             R5, R1, 20   # 0x0e44
        C_ANDI           R4, 1   # 0x0e48
        C_AND            R2, R3   # 0x0e4a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e4c
        XOR              R4, R2, R0, R0   # 0x0e50
        MOV_P            R2, 0, R4, R0, R0   # 0x0e54
        XOR              R4, R5, R2, R0   # 0x0e58
        C_SHRI           R2, 1   # 0x0e5c
        SHRI             R5, R1, 21   # 0x0e5e
        C_ANDI           R4, 1   # 0x0e62
        C_AND            R2, R3   # 0x0e64
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e66
        XOR              R4, R2, R0, R0   # 0x0e6a
        MOV_P            R2, 0, R4, R0, R0   # 0x0e6e
        XOR              R4, R5, R2, R0   # 0x0e72
        C_SHRI           R2, 1   # 0x0e76
        SHRI             R5, R1, 22   # 0x0e78
        C_ANDI           R4, 1   # 0x0e7c
        C_AND            R2, R3   # 0x0e7e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e80
        XOR              R4, R2, R0, R0   # 0x0e84
        MOV_P            R2, 0, R4, R0, R0   # 0x0e88
        XOR              R4, R5, R2, R0   # 0x0e8c
        C_SHRI           R2, 1   # 0x0e90
        SHRI             R5, R1, 23   # 0x0e92
        C_ANDI           R4, 1   # 0x0e96
        C_AND            R2, R3   # 0x0e98
        C_ANDI           R5, 1   # 0x0e9a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0e9c
        XOR              R4, R2, R0, R0   # 0x0ea0
        MOV_P            R2, 0, R4, R0, R0   # 0x0ea4
        ANDI             R4, R2, 1   # 0x0ea8
        C_SHRI           R2, 1   # 0x0eac
        C_AND            R2, R3   # 0x0eae
        SETP_EQ_NP       P0, R0, R5, R4   # 0x0eb0
        SHRI             R5, R1, 25   # 0x0eb4
        XOR              R4, R2, R0, R0   # 0x0eb8
        MOV_P            R4, 0, R2, R0, R0   # 0x0ebc
        SHRI             R2, R1, 24   # 0x0ec0
        C_XOR            R2, R4   # 0x0ec4
        C_SHRI           R4, 1   # 0x0ec6
        C_ANDI           R2, 1   # 0x0ec8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0eca
        AND              R2, R4, R3, R0   # 0x0ece
        XOR              R4, R2, R0, R0   # 0x0ed2
        MOV_P            R2, 0, R4, R0, R0   # 0x0ed6
        XOR              R4, R5, R2, R0   # 0x0eda
        C_SHRI           R2, 1   # 0x0ede
        SHRI             R5, R1, 26   # 0x0ee0
        C_ANDI           R4, 1   # 0x0ee4
        C_AND            R2, R3   # 0x0ee6
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0ee8
        XOR              R4, R2, R0, R0   # 0x0eec
        MOV_P            R2, 0, R4, R0, R0   # 0x0ef0
        XOR              R4, R5, R2, R0   # 0x0ef4
        C_SHRI           R2, 1   # 0x0ef8
        SHRI             R5, R1, 27   # 0x0efa
        C_ANDI           R4, 1   # 0x0efe
        C_AND            R2, R3   # 0x0f00
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f02
        XOR              R4, R2, R0, R0   # 0x0f06
        MOV_P            R2, 0, R4, R0, R0   # 0x0f0a
        XOR              R4, R5, R2, R0   # 0x0f0e
        C_SHRI           R2, 1   # 0x0f12
        SHRI             R5, R1, 28   # 0x0f14
        C_ANDI           R4, 1   # 0x0f18
        C_AND            R2, R3   # 0x0f1a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f1c
        XOR              R4, R2, R0, R0   # 0x0f20
        MOV_P            R2, 0, R4, R0, R0   # 0x0f24
        XOR              R4, R5, R2, R0   # 0x0f28
        C_SHRI           R2, 1   # 0x0f2c
        SHRI             R5, R1, 29   # 0x0f2e
        C_ANDI           R4, 1   # 0x0f32
        C_AND            R2, R3   # 0x0f34
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f36
        XOR              R4, R2, R0, R0   # 0x0f3a
        MOV_P            R2, 0, R4, R0, R0   # 0x0f3e
        XOR              R4, R5, R2, R0   # 0x0f42
        C_SHRI           R2, 1   # 0x0f46
        SHRI             R5, R1, 30   # 0x0f48
        SHRI             R1, R1, 31   # 0x0f4c
        C_ANDI           R4, 1   # 0x0f50
        C_AND            R2, R3   # 0x0f52
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f54
        XOR              R4, R2, R0, R0   # 0x0f58
        MOV_P            R2, 0, R4, R0, R0   # 0x0f5c
        XOR              R4, R5, R2, R0   # 0x0f60
        C_SHRI           R2, 1   # 0x0f64
        C_ANDI           R4, 1   # 0x0f66
        C_AND            R2, R3   # 0x0f68
        SETP_NE_NPI      P0, R0, R4, 0   # 0x0f6a
        C_XOR            R0, R2   # 0x0f6e
        MOV_P            R2, 0, R0, R0, R0   # 0x0f70
        ANDI             R0, R2, 1   # 0x0f74
        C_SHRI           R2, 1   # 0x0f78
        SETP_EQ_NP       P0, R0, R1, R0   # 0x0f7a
        AND              R0, R2, R3, R0   # 0x0f7e
        MOVI             R1, 40961   # 0x0f82
        C_XOR            R1, R0   # 0x0f86
        MOV_P            R1, 0, R0, R0, R0   # 0x0f88
        C_RET            224   # 0x0f8c
        MOVI             R15, 2   # 0x0f8e
        LD_GLOBAL        R15, R15, 24   # 0x0f92
        SRD              R0, 3   # 0x0f96
        ST_LOCAL         R8, 68   # 0x0f98
        ST_LOCAL         R9, 72   # 0x0f9c
        ST_LOCAL         R10, 76   # 0x0fa0
        ST_LOCAL         R11, 80   # 0x0fa4
        ST_LOCAL         R12, 84   # 0x0fa8
        ST_LOCAL         R13, 88   # 0x0fac
        ST_LOCAL         R14, 52   # 0x0fb0
        ST_LOCAL         R6, 12   # 0x0fb4
        ST_LOCAL         R5, 16   # 0x0fb8
        ST_LOCAL         R4, 20   # 0x0fbc
        C_MOV            R9, R3   # 0x0fc0
        ST_LOCAL         R1, 48   # 0x0fc2
        MOVI             R5, 0   # 0x0fc6
        MOVI             R3, 0   # 0x0fca
        MOVI             R4, 0   # 0x0fce
        C_ADD            R15, R0   # 0x0fd2
        LD_GLOBAL        R0, R15, 32   # 0x0fd4
        ST_LOCAL         R0, 56   # 0x0fd8
        C_ST_GLOBAL      R5, R15   # 0x0fdc
        ST_GLOBAL        R5, R15, 4   # 0x0fde
        ST_GLOBAL        R5, R15, 8   # 0x0fe2
        ST_GLOBAL        R5, R15, 12   # 0x0fe6
        ST_GLOBAL        R5, R15, 16   # 0x0fea
        ST_GLOBAL        R5, R15, 20   # 0x0fee
        ST_GLOBAL        R5, R15, 24   # 0x0ff2
        ST_GLOBAL        R5, R15, 28   # 0x0ff6
        SZ_GLOBAL_LD_U8  R13, R2, R9, 0, 0   # 0x0ffa
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x0ffe
        MOVI             R0, 0   # 0x1002
        ST_LOCAL         R0, 28   # 0x1006
        ST_LOCAL         R0, 24   # 0x100a
        ST_LOCAL         R0, 36   # 0x100e
        ST_LOCAL         R0, 32   # 0x1012
        BRA_PRED         0, L123c   # 0x1016
        MOVI             R1, 0   # 0x101a
        ST_LOCAL         R1, 28   # 0x101e
        ST_LOCAL         R1, 24   # 0x1022
        ST_LOCAL         R1, 36   # 0x1026
        ST_LOCAL         R1, 32   # 0x102a
        C_MOV            R7, R13   # 0x102e
        C_MOV            R6, R9   # 0x1030
        MOVI             R0, 3   # 0x1032
        MOVI             R8, 0   # 0x1036
        MOVI             R10, 0   # 0x103a
        MOVI             R11, 0   # 0x103e
L1042:  ANDI             R14, R7, 255   # 0x1042
        SETP_NE_NPI      P0, R0, R14, 44   # 0x1046
        ADDI             R1, R6, 1   # 0x104a
        BRA_PRED         4, L121a   # 0x104e
        SETP_LT_NP       P0, R0, R0, R11   # 0x1052
        BRA_PRED         4, L108c   # 0x1056
        MOVI             R12, 5   # 0x105a
        SETP_LT_NP       P0, R0, R12, R11   # 0x105e
        BRA_PRED         0, L10c0   # 0x1062
        SETP_EQ_NPI      P0, R0, R11, 4   # 0x1066
        BRA_PRED         0, L1134   # 0x106a
        SETP_EQ_NPI      P0, R0, R11, 5   # 0x106e
        BRA_PRED         4, L1206   # 0x1072
        ANDI             R14, R7, 223   # 0x1076
        SETP_NE_NPI      P0, R0, R14, 69   # 0x107a
        BRA_PRED         0, L11b0   # 0x107e
        C_ADDI           R3, 1   # 0x1082
        MOVI             R11, 3   # 0x1084
        BRA              L1206   # 0x1088
L108c:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x108c
        BRA_PRED         0, L10fa   # 0x1090
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x1094
        BRA_PRED         0, L1160   # 0x1098
        SETP_EQ_NPI      P0, R0, R11, 3   # 0x109c
        BRA_PRED         4, L1206   # 0x10a0
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x10a4
        BRA_PRED         0, L10b4   # 0x10a8
        SETP_NE_NPI      P0, R0, R14, 43   # 0x10ac
        BRA_PRED         0, L11e0   # 0x10b0
L10b4:  LD_LOCAL         R7, 28   # 0x10b4
        MOVI             R11, 6   # 0x10b8
        BRA              L11e8   # 0x10bc
L10c0:  SETP_EQ_NPI      P0, R0, R11, 6   # 0x10c0
        BRA_PRED         0, L1144   # 0x10c4
        SETP_EQ_NPI      P0, R0, R11, 7   # 0x10c8
        BRA_PRED         4, L1206   # 0x10cc
        ADDI             R7, R7, -58   # 0x10d0
        MOVI             R14, 245   # 0x10d4
        MOVI             R11, 7   # 0x10d8
        ANDI             R7, R7, 255   # 0x10dc
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x10e0
        BRA_PRED         0, L1206   # 0x10e4
        LD_LOCAL         R7, 36   # 0x10e8
        MOVI             R11, 1   # 0x10ec
        C_ADDI           R7, 1   # 0x10f0
        ST_LOCAL         R7, 36   # 0x10f2
        BRA              L1206   # 0x10f6
L10fa:  ADDI             R7, R7, -58   # 0x10fa
        MOVI             R8, 245   # 0x10fe
        MOVI             R11, 4   # 0x1102
        ANDI             R7, R7, 255   # 0x1106
        SETP_LT_U_NP     P0, R0, R8, R7   # 0x110a
        BRA_PRED         0, L11fe   # 0x110e
        SETP_EQ_NPI      P0, R0, R14, 43   # 0x1112
        MOVI             R11, 2   # 0x1116
        BRA_PRED         0, L11fe   # 0x111a
        SETP_EQ_NPI      P0, R0, R14, 45   # 0x111e
        BRA_PRED         0, L11fe   # 0x1122
        SETP_NE_NPI      P0, R0, R14, 46   # 0x1126
        BRA_PRED         0, L11f0   # 0x112a
        MOVI             R11, 5   # 0x112e
        C_BRA            L11fe   # 0x1132
L1134:  SETP_NE_NPI      P0, R0, R14, 46   # 0x1134
        BRA_PRED         0, L1190   # 0x1138
        C_ADDI           R4, 1   # 0x113c
        MOVI             R11, 5   # 0x113e
        C_BRA            L1206   # 0x1142
L1144:  ADDI             R7, R7, -58   # 0x1144
        MOVI             R14, 246   # 0x1148
        C_ADDI           R5, 1   # 0x114c
        ANDI             R7, R7, 255   # 0x114e
        SETP_LT_U_NP     P0, R0, R7, R14   # 0x1152
        MOVI             R7, 1   # 0x1156
        MOVI             R14, 7   # 0x115a
        C_BRA            L118a   # 0x115e
L1160:  ADDI             R7, R7, -58   # 0x1160
        MOVI             R11, 246   # 0x1164
        ANDI             R7, R7, 255   # 0x1168
        SETP_LT_U_NP     P0, R0, R7, R11   # 0x116c
        BRA_PRED         4, L11d0   # 0x1170
        SETP_EQ_NPI      P0, R0, R14, 46   # 0x1174
        LD_LOCAL         R7, 24   # 0x1178
        MOVI             R14, 1   # 0x117c
        C_ADDI           R7, 1   # 0x1180
        ST_LOCAL         R7, 24   # 0x1182
        MOVI             R7, 5   # 0x1186
L118a:  SEL              R11, 0, R7, R14, R0   # 0x118a
        C_BRA            L1206   # 0x118e
L1190:  ADDI             R7, R7, -58   # 0x1190
        MOVI             R14, 245   # 0x1194
        MOVI             R11, 4   # 0x1198
        ANDI             R7, R7, 255   # 0x119c
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x11a0
        BRA_PRED         0, L1206   # 0x11a4
        C_ADDI           R4, 1   # 0x11a8
        MOVI             R11, 1   # 0x11aa
        C_BRA            L1206   # 0x11ae
L11b0:  ADDI             R7, R7, -58   # 0x11b0
        MOVI             R14, 245   # 0x11b4
        MOVI             R11, 5   # 0x11b8
        ANDI             R7, R7, 255   # 0x11bc
        SETP_LT_U_NP     P0, R0, R14, R7   # 0x11c0
        BRA_PRED         0, L1206   # 0x11c4
        C_ADDI           R3, 1   # 0x11c8
        MOVI             R11, 1   # 0x11ca
        C_BRA            L1206   # 0x11ce
L11d0:  LD_LOCAL         R7, 24   # 0x11d0
        MOVI             R11, 4   # 0x11d4
        C_ADDI           R7, 1   # 0x11d8
        ST_LOCAL         R7, 24   # 0x11da
        C_BRA            L1206   # 0x11de
L11e0:  LD_LOCAL         R7, 28   # 0x11e0
        MOVI             R11, 1   # 0x11e4
L11e8:  C_ADDI           R7, 1   # 0x11e8
        ST_LOCAL         R7, 28   # 0x11ea
        C_BRA            L1206   # 0x11ee
L11f0:  LD_LOCAL         R7, 36   # 0x11f0
        MOVI             R11, 1   # 0x11f4
        C_ADDI           R7, 1   # 0x11f8
        ST_LOCAL         R7, 36   # 0x11fa
L11fe:  C_ADDI           R10, 1   # 0x11fe
        C_MOV            R8, R10   # 0x1200
        ST_LOCAL         R10, 32   # 0x1202
L1206:  SZ_GLOBAL_LD_U8  R7, R2, R6, 0, 1   # 0x1206
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x120a
        BRA_PRED         0, L121a   # 0x120e
        SETP_EQ_NPI      P0, R0, R11, 1   # 0x1212
        BRA_PRED         4, L1236   # 0x1216
L121a:  LD_GLOBAL_IDX    R6, R15, R11, 1, 0   # 0x121a
        C_ADDI           R6, 1   # 0x121e
        ST_GLOBAL_IDX    R6, R15, R11, 1, 0   # 0x1220
        MOVI             R11, 0   # 0x1224
        SZ_GLOBAL_LD_U8  R7, R2, R1, 0, 0   # 0x1228
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x122c
        C_MOV            R10, R8   # 0x1230
        BRA_PRED         0, L123c   # 0x1232
L1236:  C_MOV            R6, R1   # 0x1236
        BRA              L1042   # 0x1238
L123c:  ST_LOCAL         R4, 44   # 0x123c
        ST_LOCAL         R3, 40   # 0x1240
        SHLI             R6, R2, 16   # 0x1244
        LD_LOCAL         R1, 48   # 0x1248
        SHRI             R3, R2, 16   # 0x124c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1250
        LD_LOCAL         R0, 12   # 0x1254
        ADD              R14, R9, R1, R0   # 0x1258
        ST_LOCAL         R2, 12   # 0x125c
        SHLI             R12, R0, 16   # 0x1260
        BRA_PRED         0, L12fc   # 0x1264
        SRAI             R1, R12, 16   # 0x1268
        ST_LOCAL         R5, 60   # 0x126c
        ST_LOCAL         R12, 64   # 0x1270
        ADD              R8, R9, R6, R0   # 0x1274
        C_MOV            R4, R9   # 0x1278
        C_ADD            R8, R1   # 0x127a
        ADD              R7, R1, R6, R0   # 0x127c
        C_NOT            R8, R8   # 0x1280
L1282:  SZ_GLOBAL_LD_U8  R10, R2, R9, 0, 0   # 0x1282
        SETP_EQ_NPI      P0, R0, R10, 44   # 0x1286
        BRA_PRED         0, L1298   # 0x128a
        LD_LOCAL         R0, 20   # 0x128e
        C_XOR            R10, R0   # 0x1292
        SZ_GLOBAL_ST_8   R10, R2, R9, 0, 0   # 0x1294
L1298:  ADD              R10, R1, R9, R0   # 0x1298
        ADD              R11, R7, R9, R0   # 0x129c
        ADD              R9, R6, R14, R0   # 0x12a0
        OR               R0, R6, R14, R0   # 0x12a4
        AND              R5, R6, R14, R0   # 0x12a8
        OR               R12, R6, R10, R0   # 0x12ac
        AND              R13, R6, R10, R0   # 0x12b0
        C_ANDN           R0, R9   # 0x12b4
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x12b6
        LD_LOCAL         R2, 12   # 0x12ba
        C_AND            R12, R8   # 0x12be
        C_OR             R0, R5   # 0x12c0
        C_SUB            R8, R1   # 0x12c2
        C_OR             R12, R13   # 0x12c4
        SHRI             R0, R0, 31   # 0x12c6
        SHRI             R12, R12, 31   # 0x12ca
        ADD              R5, R3, R0, R0   # 0x12ce
        ADD              R13, R3, R12, R0   # 0x12d2
        SETP_EQ_NP       P1, R0, R12, R0   # 0x12d6
        SETP_LT_U_NP     P2, R0, R13, R5   # 0x12da
        C_MOV            R9, R10   # 0x12de
        BRA_PRED         2, L12ec   # 0x12e0
        C_MOV            R9, R10   # 0x12e4
        PAND             P0, 1, 0   # 0x12e6
        BRA_PRED         4, L12ee   # 0x12e8
L12ec:  C_BRA            L1282   # 0x12ec
L12ee:  C_MOV            R9, R4   # 0x12ee
        SZ_GLOBAL_LD_U8  R13, R2, R9, 0, 0   # 0x12f0
        LD_LOCAL         R5, 60   # 0x12f4
        LD_LOCAL         R12, 64   # 0x12f8
L12fc:  SETP_EQ_NPI      P0, R0, R13, 0   # 0x12fc
        BRA_PRED         0, L151c   # 0x1300
        C_MOV            R8, R9   # 0x1304
        MOVI             R11, 0   # 0x1306
        MOVI             R4, 3   # 0x130a
        MOVI             R1, 5   # 0x130e
L1312:  ANDI             R7, R13, 255   # 0x1312
        ADDI             R10, R8, 1   # 0x1316
        SETP_NE_NPI      P0, R0, R7, 44   # 0x131a
        BRA_PRED         4, L14fc   # 0x131e
        SETP_LT_NP       P0, R0, R4, R11   # 0x1322
        BRA_PRED         4, L135a   # 0x1326
        SETP_LT_NP       P0, R0, R1, R11   # 0x132a
        BRA_PRED         0, L138e   # 0x132e
        SETP_EQ_NPI      P0, R0, R11, 4   # 0x1332
        BRA_PRED         0, L1402   # 0x1336
        SETP_EQ_NPI      P0, R0, R11, 5   # 0x133a
        BRA_PRED         4, L14e8   # 0x133e
        ANDI             R0, R13, 223   # 0x1342
        SETP_NE_NPI      P0, R0, R0, 69   # 0x1346
        BRA_PRED         0, L1488   # 0x134a
        LD_LOCAL         R0, 40   # 0x134e
        MOVI             R11, 3   # 0x1352
        BRA              L14a8   # 0x1356
L135a:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x135a
        BRA_PRED         0, L13c8   # 0x135e
        SETP_EQ_NPI      P0, R0, R11, 2   # 0x1362
        BRA_PRED         0, L1434   # 0x1366
        SETP_EQ_NPI      P0, R0, R11, 3   # 0x136a
        BRA_PRED         4, L14e8   # 0x136e
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x1372
        BRA_PRED         0, L1382   # 0x1376
        SETP_NE_NPI      P0, R0, R7, 43   # 0x137a
        BRA_PRED         0, L14c0   # 0x137e
L1382:  LD_LOCAL         R0, 28   # 0x1382
        MOVI             R11, 6   # 0x1386
        BRA              L14c8   # 0x138a
L138e:  SETP_EQ_NPI      P0, R0, R11, 6   # 0x138e
        BRA_PRED         0, L1414   # 0x1392
        SETP_EQ_NPI      P0, R0, R11, 7   # 0x1396
        BRA_PRED         4, L14e8   # 0x139a
        ADDI             R0, R13, -58   # 0x139e
        MOVI             R7, 245   # 0x13a2
        MOVI             R11, 7   # 0x13a6
        ANDI             R0, R0, 255   # 0x13aa
        SETP_LT_U_NP     P0, R0, R7, R0   # 0x13ae
        BRA_PRED         0, L14e8   # 0x13b2
        LD_LOCAL         R0, 36   # 0x13b6
        MOVI             R11, 1   # 0x13ba
        C_ADDI           R0, 1   # 0x13be
        ST_LOCAL         R0, 36   # 0x13c0
        BRA              L14e8   # 0x13c4
L13c8:  ADDI             R0, R13, -58   # 0x13c8
        MOVI             R11, 245   # 0x13cc
        ANDI             R0, R0, 255   # 0x13d0
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x13d4
        MOVI             R11, 4   # 0x13d8
        BRA_PRED         0, L14de   # 0x13dc
        SETP_EQ_NPI      P0, R0, R7, 43   # 0x13e0
        MOVI             R11, 2   # 0x13e4
        BRA_PRED         0, L14de   # 0x13e8
        SETP_EQ_NPI      P0, R0, R7, 45   # 0x13ec
        BRA_PRED         0, L14de   # 0x13f0
        SETP_NE_NPI      P0, R0, R7, 46   # 0x13f4
        BRA_PRED         0, L14d0   # 0x13f8
        MOVI             R11, 5   # 0x13fc
        C_BRA            L14de   # 0x1400
L1402:  SETP_NE_NPI      P0, R0, R7, 46   # 0x1402
        BRA_PRED         0, L1460   # 0x1406
        LD_LOCAL         R0, 44   # 0x140a
        MOVI             R11, 5   # 0x140e
        C_BRA            L1480   # 0x1412
L1414:  ADDI             R0, R13, -58   # 0x1414
        MOVI             R7, 246   # 0x1418
        C_ADDI           R5, 1   # 0x141c
        ANDI             R0, R0, 255   # 0x141e
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1422
        MOVI             R0, 1   # 0x1426
        MOVI             R7, 7   # 0x142a
        SEL              R11, 0, R0, R7, R0   # 0x142e
        C_BRA            L14e8   # 0x1432
L1434:  ADDI             R0, R13, -58   # 0x1434
        MOVI             R11, 246   # 0x1438
        ANDI             R0, R0, 255   # 0x143c
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x1440
        BRA_PRED         4, L14b0   # 0x1444
        SETP_EQ_NPI      P0, R0, R7, 46   # 0x1448
        LD_LOCAL         R0, 24   # 0x144c
        C_ADDI           R0, 1   # 0x1450
        ST_LOCAL         R0, 24   # 0x1452
        MOVI             R0, 1   # 0x1456
        SEL              R11, 0, R1, R0, R0   # 0x145a
        C_BRA            L14e8   # 0x145e
L1460:  ADDI             R0, R13, -58   # 0x1460
        MOVI             R7, 245   # 0x1464
        MOVI             R11, 4   # 0x1468
        ANDI             R0, R0, 255   # 0x146c
        SETP_LT_U_NP     P0, R0, R7, R0   # 0x1470
        BRA_PRED         0, L14e8   # 0x1474
        LD_LOCAL         R0, 44   # 0x1478
        MOVI             R11, 1   # 0x147c
L1480:  C_ADDI           R0, 1   # 0x1480
        ST_LOCAL         R0, 44   # 0x1482
        C_BRA            L14e8   # 0x1486
L1488:  ADDI             R0, R13, -58   # 0x1488
        MOVI             R7, 245   # 0x148c
        MOVI             R11, 5   # 0x1490
        ANDI             R0, R0, 255   # 0x1494
        SETP_LT_U_NP     P0, R0, R7, R0   # 0x1498
        BRA_PRED         0, L14e8   # 0x149c
        LD_LOCAL         R0, 40   # 0x14a0
        MOVI             R11, 1   # 0x14a4
L14a8:  C_ADDI           R0, 1   # 0x14a8
        ST_LOCAL         R0, 40   # 0x14aa
        C_BRA            L14e8   # 0x14ae
L14b0:  LD_LOCAL         R0, 24   # 0x14b0
        MOVI             R11, 4   # 0x14b4
        C_ADDI           R0, 1   # 0x14b8
        ST_LOCAL         R0, 24   # 0x14ba
        C_BRA            L14e8   # 0x14be
L14c0:  LD_LOCAL         R0, 28   # 0x14c0
        MOVI             R11, 1   # 0x14c4
L14c8:  C_ADDI           R0, 1   # 0x14c8
        ST_LOCAL         R0, 28   # 0x14ca
        C_BRA            L14e8   # 0x14ce
L14d0:  LD_LOCAL         R0, 36   # 0x14d0
        MOVI             R11, 1   # 0x14d4
        C_ADDI           R0, 1   # 0x14d8
        ST_LOCAL         R0, 36   # 0x14da
L14de:  LD_LOCAL         R0, 32   # 0x14de
        C_ADDI           R0, 1   # 0x14e2
        ST_LOCAL         R0, 32   # 0x14e4
L14e8:  SZ_GLOBAL_LD_U8  R13, R2, R8, 0, 1   # 0x14e8
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x14ec
        BRA_PRED         0, L14fc   # 0x14f0
        SETP_EQ_NPI      P0, R0, R11, 1   # 0x14f4
        BRA_PRED         4, L1516   # 0x14f8
L14fc:  LD_GLOBAL_IDX    R0, R15, R11, 1, 0   # 0x14fc
        C_ADDI           R0, 1   # 0x1500
        ST_GLOBAL_IDX    R0, R15, R11, 1, 0   # 0x1502
        MOVI             R11, 0   # 0x1506
        SZ_GLOBAL_LD_U8  R13, R2, R10, 0, 0   # 0x150a
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x150e
        BRA_PRED         0, L151c   # 0x1512
L1516:  C_MOV            R8, R10   # 0x1516
        BRA              L1312   # 0x1518
L151c:  C_MOV            R13, R5   # 0x151c
        LD_LOCAL         R0, 48   # 0x151e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1522
        BRA_PRED         0, L15a6   # 0x1526
        SRAI             R1, R12, 16   # 0x152a
        ADD              R0, R9, R6, R0   # 0x152e
        C_ADD            R0, R1   # 0x1532
        ADD              R4, R1, R6, R0   # 0x1534
        C_NOT            R7, R0   # 0x1538
L153a:  SZ_GLOBAL_LD_U8  R8, R2, R9, 0, 0   # 0x153a
        SETP_EQ_NPI      P0, R0, R8, 44   # 0x153e
        BRA_PRED         0, L1550   # 0x1542
        LD_LOCAL         R0, 16   # 0x1546
        C_XOR            R0, R8   # 0x154a
        SZ_GLOBAL_ST_8   R0, R2, R9, 0, 0   # 0x154c
L1550:  ADD              R8, R1, R9, R0   # 0x1550
        ADD              R10, R6, R14, R0   # 0x1554
        OR               R11, R6, R14, R0   # 0x1558
        ADD              R0, R4, R9, R0   # 0x155c
        AND              R12, R6, R14, R0   # 0x1560
        OR               R5, R6, R8, R0   # 0x1564
        AND              R9, R6, R8, R0   # 0x1568
        C_ANDN           R11, R10   # 0x156c
        SETP_LT_U_NP     P0, R0, R0, R10   # 0x156e
        C_AND            R5, R7   # 0x1572
        C_OR             R11, R12   # 0x1574
        C_SUB            R7, R1   # 0x1576
        C_OR             R5, R9   # 0x1578
        SHRI             R11, R11, 31   # 0x157a
        SHRI             R5, R5, 31   # 0x157e
        ADD              R12, R3, R11, R0   # 0x1582
        ADD              R9, R3, R5, R0   # 0x1586
        SETP_EQ_NP       P1, R0, R5, R11   # 0x158a
        SETP_LT_U_NP     P2, R0, R9, R12   # 0x158e
        LD_LOCAL         R2, 12   # 0x1592
        C_MOV            R9, R8   # 0x1596
        BRA_PRED         2, L15a4   # 0x1598
        C_MOV            R9, R8   # 0x159c
        PAND             P0, 1, 0   # 0x159e
        BRA_PRED         4, L15a6   # 0x15a0
L15a4:  C_BRA            L153a   # 0x15a4
L15a6:  C_LD_GLOBAL      R1, R15   # 0x15a6
        LD_LOCAL         R2, 56   # 0x15a8
        MOVI             R0, 65535   # 0x15ac
        C_AND            R2, R0   # 0x15b0
        CALL             R14, 129865   # 0x15b2
        MOVI             R15, 2   # 0x15b6
        LD_GLOBAL        R15, R15, 24   # 0x15ba
        SRD              R3, 3   # 0x15be
        C_MOV            R2, R1   # 0x15c0
        LD_LOCAL         R1, 32   # 0x15c2
        C_ADD            R15, R3   # 0x15c6
        CALL             R14, 129854   # 0x15c8
        MOVI             R15, 2   # 0x15cc
        LD_GLOBAL        R15, R15, 24   # 0x15d0
        SRD              R3, 3   # 0x15d4
        C_MOV            R2, R1   # 0x15d6
        C_ADD            R15, R3   # 0x15d8
        LD_GLOBAL        R1, R15, 4   # 0x15da
        CALL             R14, 129843   # 0x15de
        MOVI             R15, 2   # 0x15e2
        LD_GLOBAL        R15, R15, 24   # 0x15e6
        SRD              R3, 3   # 0x15ea
        C_MOV            R2, R1   # 0x15ec
        LD_LOCAL         R1, 36   # 0x15ee
        C_ADD            R15, R3   # 0x15f2
        CALL             R14, 129832   # 0x15f4
        MOVI             R15, 2   # 0x15f8
        LD_GLOBAL        R15, R15, 24   # 0x15fc
        SRD              R3, 3   # 0x1600
        C_MOV            R2, R1   # 0x1602
        C_ADD            R15, R3   # 0x1604
        LD_GLOBAL        R1, R15, 8   # 0x1606
        CALL             R14, 129821   # 0x160a
        MOVI             R15, 2   # 0x160e
        LD_GLOBAL        R15, R15, 24   # 0x1612
        SRD              R3, 3   # 0x1616
        C_MOV            R2, R1   # 0x1618
        LD_LOCAL         R1, 24   # 0x161a
        C_ADD            R15, R3   # 0x161e
        CALL             R14, 129810   # 0x1620
        MOVI             R15, 2   # 0x1624
        LD_GLOBAL        R15, R15, 24   # 0x1628
        SRD              R3, 3   # 0x162c
        C_MOV            R2, R1   # 0x162e
        C_ADD            R15, R3   # 0x1630
        LD_GLOBAL        R1, R15, 12   # 0x1632
        CALL             R14, 129799   # 0x1636
        MOVI             R15, 2   # 0x163a
        LD_GLOBAL        R15, R15, 24   # 0x163e
        SRD              R3, 3   # 0x1642
        C_MOV            R2, R1   # 0x1644
        LD_LOCAL         R1, 28   # 0x1646
        C_ADD            R15, R3   # 0x164a
        CALL             R14, 129788   # 0x164c
        MOVI             R15, 2   # 0x1650
        LD_GLOBAL        R15, R15, 24   # 0x1654
        SRD              R3, 3   # 0x1658
        C_MOV            R2, R1   # 0x165a
        C_ADD            R15, R3   # 0x165c
        LD_GLOBAL        R1, R15, 16   # 0x165e
        CALL             R14, 129777   # 0x1662
        MOVI             R15, 2   # 0x1666
        LD_GLOBAL        R15, R15, 24   # 0x166a
        SRD              R3, 3   # 0x166e
        C_MOV            R2, R1   # 0x1670
        LD_LOCAL         R1, 44   # 0x1672
        C_ADD            R15, R3   # 0x1676
        CALL             R14, 129766   # 0x1678
        MOVI             R15, 2   # 0x167c
        LD_GLOBAL        R15, R15, 24   # 0x1680
        SRD              R3, 3   # 0x1684
        C_MOV            R2, R1   # 0x1686
        C_ADD            R15, R3   # 0x1688
        LD_GLOBAL        R1, R15, 20   # 0x168a
        CALL             R14, 129755   # 0x168e
        MOVI             R15, 2   # 0x1692
        LD_GLOBAL        R15, R15, 24   # 0x1696
        SRD              R3, 3   # 0x169a
        C_MOV            R2, R1   # 0x169c
        LD_LOCAL         R1, 40   # 0x169e
        C_ADD            R15, R3   # 0x16a2
        CALL             R14, 129744   # 0x16a4
        MOVI             R15, 2   # 0x16a8
        LD_GLOBAL        R15, R15, 24   # 0x16ac
        SRD              R3, 3   # 0x16b0
        C_MOV            R2, R1   # 0x16b2
        C_ADD            R15, R3   # 0x16b4
        LD_GLOBAL        R1, R15, 24   # 0x16b6
        CALL             R14, 129733   # 0x16ba
        MOVI             R15, 2   # 0x16be
        LD_GLOBAL        R15, R15, 24   # 0x16c2
        SRD              R3, 3   # 0x16c6
        C_MOV            R2, R1   # 0x16c8
        C_MOV            R1, R13   # 0x16ca
        C_ADD            R15, R3   # 0x16cc
        CALL             R14, 129723   # 0x16ce
        MOVI             R15, 2   # 0x16d2
        LD_GLOBAL        R15, R15, 24   # 0x16d6
        SRD              R3, 3   # 0x16da
        C_MOV            R2, R1   # 0x16dc
        C_ADD            R15, R3   # 0x16de
        LD_GLOBAL        R1, R15, 28   # 0x16e0
        CALL             R14, 129712   # 0x16e4
        MOVI             R15, 2   # 0x16e8
        LD_GLOBAL        R15, R15, 24   # 0x16ec
        SRD              R3, 3   # 0x16f0
        C_MOV            R2, R1   # 0x16f2
        MOVI             R1, 0   # 0x16f4
        C_ADD            R15, R3   # 0x16f8
        CALL             R14, 129701   # 0x16fa
        MOVI             R15, 2   # 0x16fe
        LD_GLOBAL        R15, R15, 24   # 0x1702
        SRD              R3, 3   # 0x1706
        LD_LOCAL         R14, 52   # 0x1708
        LD_LOCAL         R13, 88   # 0x170c
        LD_LOCAL         R12, 84   # 0x1710
        LD_LOCAL         R11, 80   # 0x1714
        LD_LOCAL         R10, 76   # 0x1718
        LD_LOCAL         R9, 72   # 0x171c
        LD_LOCAL         R8, 68   # 0x1720
        C_ADD            R15, R3   # 0x1724
        C_RET            224   # 0x1726
        XOR              R3, R2, R1, R0   # 0x1728
        MOVI             R0, 32768   # 0x172c
        C_SHRI           R2, 1   # 0x1730
        SHRI             R4, R1, 1   # 0x1732
        ANDI             R5, R1, 128   # 0x1736
        C_AND            R0, R1   # 0x173a
        C_ANDI           R3, 1   # 0x173c
        C_SHRI           R5, 7   # 0x173e
        C_SHRI           R0, 15   # 0x1740
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1742
        MOVI48           R3, 4294942721   # 0x1746
        XOR              R6, R2, R3, R0   # 0x174c
        MOV_P            R2, 0, R6, R0, R0   # 0x1750
        SHRI             R6, R1, 2   # 0x1754
        C_XOR            R4, R2   # 0x1758
        C_SHRI           R2, 1   # 0x175a
        C_ANDI           R4, 1   # 0x175c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x175e
        MOVI             R4, 32767   # 0x1762
        C_AND            R2, R4   # 0x1766
        XOR              R7, R2, R3, R0   # 0x1768
        MOV_P            R2, 0, R7, R0, R0   # 0x176c
        SHRI             R7, R1, 3   # 0x1770
        C_XOR            R6, R2   # 0x1774
        C_SHRI           R2, 1   # 0x1776
        C_ANDI           R6, 1   # 0x1778
        C_AND            R2, R4   # 0x177a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x177c
        XOR              R6, R2, R3, R0   # 0x1780
        MOV_P            R2, 0, R6, R0, R0   # 0x1784
        XOR              R6, R7, R2, R0   # 0x1788
        C_SHRI           R2, 1   # 0x178c
        SHRI             R7, R1, 4   # 0x178e
        C_ANDI           R6, 1   # 0x1792
        C_AND            R2, R4   # 0x1794
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1796
        XOR              R6, R2, R3, R0   # 0x179a
        MOV_P            R2, 0, R6, R0, R0   # 0x179e
        XOR              R6, R7, R2, R0   # 0x17a2
        C_SHRI           R2, 1   # 0x17a6
        SHRI             R7, R1, 5   # 0x17a8
        C_ANDI           R6, 1   # 0x17ac
        C_AND            R2, R4   # 0x17ae
        SETP_NE_NPI      P0, R0, R6, 0   # 0x17b0
        XOR              R6, R2, R3, R0   # 0x17b4
        MOV_P            R2, 0, R6, R0, R0   # 0x17b8
        XOR              R6, R7, R2, R0   # 0x17bc
        C_SHRI           R2, 1   # 0x17c0
        SHRI             R7, R1, 6   # 0x17c2
        C_ANDI           R6, 1   # 0x17c6
        C_AND            R2, R4   # 0x17c8
        SETP_NE_NPI      P0, R0, R6, 0   # 0x17ca
        XOR              R6, R2, R3, R0   # 0x17ce
        MOV_P            R2, 0, R6, R0, R0   # 0x17d2
        XOR              R6, R7, R2, R0   # 0x17d6
        C_SHRI           R2, 1   # 0x17da
        C_ANDI           R6, 1   # 0x17dc
        C_AND            R2, R4   # 0x17de
        SETP_NE_NPI      P0, R0, R6, 0   # 0x17e0
        XOR              R6, R2, R3, R0   # 0x17e4
        MOV_P            R2, 0, R6, R0, R0   # 0x17e8
        ANDI             R6, R2, 1   # 0x17ec
        C_SHRI           R2, 1   # 0x17f0
        C_AND            R2, R4   # 0x17f2
        SETP_EQ_NP       P0, R0, R5, R6   # 0x17f4
        SHRI             R6, R1, 9   # 0x17f8
        XOR              R5, R2, R3, R0   # 0x17fc
        MOV_P            R5, 0, R2, R0, R0   # 0x1800
        SHRI             R2, R1, 8   # 0x1804
        C_XOR            R2, R5   # 0x1808
        C_SHRI           R5, 1   # 0x180a
        C_ANDI           R2, 1   # 0x180c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x180e
        AND              R2, R5, R4, R0   # 0x1812
        XOR              R5, R2, R3, R0   # 0x1816
        MOV_P            R2, 0, R5, R0, R0   # 0x181a
        XOR              R5, R6, R2, R0   # 0x181e
        C_SHRI           R2, 1   # 0x1822
        SHRI             R6, R1, 10   # 0x1824
        C_ANDI           R5, 1   # 0x1828
        C_AND            R2, R4   # 0x182a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x182c
        XOR              R5, R2, R3, R0   # 0x1830
        MOV_P            R2, 0, R5, R0, R0   # 0x1834
        XOR              R5, R6, R2, R0   # 0x1838
        C_SHRI           R2, 1   # 0x183c
        SHRI             R6, R1, 11   # 0x183e
        C_ANDI           R5, 1   # 0x1842
        C_AND            R2, R4   # 0x1844
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1846
        XOR              R5, R2, R3, R0   # 0x184a
        MOV_P            R2, 0, R5, R0, R0   # 0x184e
        XOR              R5, R6, R2, R0   # 0x1852
        C_SHRI           R2, 1   # 0x1856
        SHRI             R6, R1, 12   # 0x1858
        C_ANDI           R5, 1   # 0x185c
        C_AND            R2, R4   # 0x185e
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1860
        XOR              R5, R2, R3, R0   # 0x1864
        MOV_P            R2, 0, R5, R0, R0   # 0x1868
        XOR              R5, R6, R2, R0   # 0x186c
        C_SHRI           R2, 1   # 0x1870
        SHRI             R6, R1, 13   # 0x1872
        C_SHRI           R1, 14   # 0x1876
        C_ANDI           R5, 1   # 0x1878
        C_AND            R2, R4   # 0x187a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x187c
        XOR              R5, R2, R3, R0   # 0x1880
        MOV_P            R2, 0, R5, R0, R0   # 0x1884
        XOR              R5, R6, R2, R0   # 0x1888
        C_SHRI           R2, 1   # 0x188c
        C_ANDI           R5, 1   # 0x188e
        C_AND            R2, R4   # 0x1890
        SETP_NE_NPI      P0, R0, R5, 0   # 0x1892
        XOR              R5, R2, R3, R0   # 0x1896
        MOV_P            R2, 0, R5, R0, R0   # 0x189a
        C_XOR            R1, R2   # 0x189e
        C_SHRI           R2, 1   # 0x18a0
        C_ANDI           R1, 1   # 0x18a2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x18a4
        AND              R1, R2, R4, R0   # 0x18a8
        XOR              R2, R1, R3, R0   # 0x18ac
        MOV_P            R1, 0, R2, R0, R0   # 0x18b0
        ANDI             R2, R1, 1   # 0x18b4
        C_SHRI           R1, 1   # 0x18b8
        SETP_EQ_NP       P0, R0, R0, R2   # 0x18ba
        AND              R0, R1, R4, R0   # 0x18be
        MOVI             R1, 40961   # 0x18c2
        C_XOR            R1, R0   # 0x18c6
        MOV_P            R1, 0, R0, R0, R0   # 0x18c8
        C_RET            224   # 0x18cc
        ST_LOCAL         R8, 76   # 0x18ce
        ST_LOCAL         R9, 80   # 0x18d2
        ST_LOCAL         R10, 84   # 0x18d6
        ST_LOCAL         R11, 88   # 0x18da
        ST_LOCAL         R12, 92   # 0x18de
        ST_LOCAL         R13, 96   # 0x18e2
        ST_LOCAL         R14, 60   # 0x18e6
        ST_LOCAL         R4, 64   # 0x18ea
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x18ee
        LD_GLOBAL_IDX    R6, R1, R2, 0, 24   # 0x18f2
        LD_GLOBAL_IDX    R4, R1, R2, 0, 28   # 0x18f6
        MOVI             R14, 65535   # 0x18fa
        SHLI             R4, R4, 16   # 0x18fe
        SHRI             R5, R6, 16   # 0x1902
        ANDI             R10, R0, -2   # 0x1906
        OR               R7, R4, R5, R0   # 0x190a
        AND              R4, R6, R14, R0   # 0x190e
        ST_LOCAL         R4, 16   # 0x1912
        LD_GLOBAL_IDX    R6, R1, R2, 0, 8   # 0x1916
        LD_GLOBAL_IDX    R4, R1, R2, 0, 12   # 0x191a
        SHLI             R4, R4, 16   # 0x191e
        SHRI             R5, R6, 16   # 0x1922
        C_OR             R4, R5   # 0x1926
        AND              R5, R6, R14, R0   # 0x1928
        C_MOV            R14, R7   # 0x192c
        LD_GLOBAL_IDX    R6, R1, R2, 0, 16   # 0x192e
        LD_GLOBAL_IDX    R1, R1, R2, 0, 20   # 0x1932
        ANDI             R7, R0, -4   # 0x1936
        SHRI             R2, R6, 16   # 0x193a
        SHLI             R1, R1, 16   # 0x193e
        ST_LOCAL         R6, 36   # 0x1942
        MOVI             R6, 0   # 0x1946
        ST_LOCAL         R2, 52   # 0x194a
        ST_LOCAL         R1, 72   # 0x194e
        ORI              R1, R3, -4096   # 0x1952
        ST_LOCAL         R3, 56   # 0x1956
        ST_LOCAL         R1, 20   # 0x195a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x195e
        MOVI             R1, 0   # 0x1962
        ST_LOCAL         R1, 44   # 0x1966
        ADDI             R1, R0, -1   # 0x196a
        ST_LOCAL         R1, 24   # 0x196e
        ANDI             R1, R0, 1   # 0x1972
        ST_LOCAL         R1, 28   # 0x1976
        ST_LOCAL         R14, 12   # 0x197a
        ST_LOCAL         R7, 40   # 0x197e
        ST_LOCAL         R0, 48   # 0x1982
        BRA_PRED         0, L1c1c   # 0x1986
        LD_LOCAL         R6, 56   # 0x198a
        ANDI             R12, R0, 3   # 0x198e
        MOVI             R1, 0   # 0x1992
        MOVI             R2, 0   # 0x1996
L199a:  LD_LOCAL         R3, 24   # 0x199a
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x199e
        MOVI             R3, 0   # 0x19a2
        BRA_PRED         0, L19ee   # 0x19a6
L19aa:  ADD              R14, R1, R3, R0   # 0x19aa
        C_ADDI           R3, 4   # 0x19ae
        C_SHLI           R14, 1   # 0x19b0
        C_ADD            R14, R5   # 0x19b2
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x19b4
        ADDI             R9, R14, 2   # 0x19b8
        ADDI             R11, R14, 4   # 0x19bc
        C_ADD            R15, R6   # 0x19c0
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x19c2
        C_ADDI           R14, 6   # 0x19c6
        SZ_GLOBAL_LD_U16 R15, R4, R9, 0, 0   # 0x19c8
        C_ADD            R15, R6   # 0x19cc
        SZ_GLOBAL_ST_16  R15, R4, R9, 0, 0   # 0x19ce
        SZ_GLOBAL_LD_U16 R15, R4, R11, 0, 0   # 0x19d2
        C_ADD            R15, R6   # 0x19d6
        SZ_GLOBAL_ST_16  R15, R4, R11, 0, 0   # 0x19d8
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x19dc
        C_ADD            R15, R6   # 0x19e0
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x19e2
        SETP_NE_NP       P0, R0, R7, R3   # 0x19e6
        BRA_PRED         0, L19aa   # 0x19ea
L19ee:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x19ee
        BRA_PRED         0, L1a18   # 0x19f2
        C_ADD            R3, R1   # 0x19f6
        C_MOV            R14, R12   # 0x19f8
L19fa:  SHLI             R15, R3, 1   # 0x19fa
        ADDI             R14, R14, -1   # 0x19fe
        C_ADDI           R3, 1   # 0x1a02
        C_ADD            R15, R5   # 0x1a04
        SZ_GLOBAL_LD_U16 R9, R4, R15, 0, 0   # 0x1a06
        C_ADD            R9, R6   # 0x1a0a
        SZ_GLOBAL_ST_16  R9, R4, R15, 0, 0   # 0x1a0c
        SETP_NE_NPI      P0, R0, R14, 0   # 0x1a10
        BRA_PRED         0, L19fa   # 0x1a14
L1a18:  C_ADDI           R2, 1   # 0x1a18
        C_ADD            R1, R0   # 0x1a1a
        SETP_NE_NP       P0, R0, R2, R0   # 0x1a1c
        BRA_PRED         0, L199a   # 0x1a20
        SHLI             R1, R6, 16   # 0x1a24
        LD_LOCAL         R6, 12   # 0x1a28
        LD_LOCAL         R11, 16   # 0x1a2c
        MOVI             R2, 0   # 0x1a30
        MOVI             R15, 0   # 0x1a34
        SRAI             R1, R1, 16   # 0x1a38
L1a3c:  LD_LOCAL         R3, 24   # 0x1a3c
        MOVI             R14, 0   # 0x1a40
        SETP_LT_U_NPI    P0, R0, R3, 3   # 0x1a44
        BRA_PRED         0, L1ace   # 0x1a48
L1a4c:  ADD              R3, R2, R14, R0   # 0x1a4c
        C_ADDI           R14, 4   # 0x1a50
        SHLI             R9, R3, 1   # 0x1a52
        ADDI             R11, R3, 1   # 0x1a56
        SHLI             R13, R3, 2   # 0x1a5a
        C_ADD            R9, R5   # 0x1a5e
        SHLI             R8, R11, 1   # 0x1a60
        C_SHLI           R11, 2   # 0x1a64
        SZ_GLOBAL_LD_S16 R9, R4, R9, 0, 0   # 0x1a66
        LD_LOCAL         R7, 16   # 0x1a6a
        C_ADD            R8, R5   # 0x1a6e
        C_MUL_LO         R9, R1   # 0x1a70
        C_ADD            R13, R7   # 0x1a72
        ST_GLOBAL_IDX    R9, R6, R13, 0, 0   # 0x1a74
        ADDI             R9, R3, 2   # 0x1a78
        C_ADDI           R3, 3   # 0x1a7c
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1a7e
        LD_LOCAL         R7, 16   # 0x1a82
        SHLI             R13, R9, 1   # 0x1a86
        C_SHLI           R9, 2   # 0x1a8a
        C_MUL_LO         R8, R1   # 0x1a8c
        C_ADD            R11, R7   # 0x1a8e
        ST_GLOBAL_IDX    R8, R6, R11, 0, 0   # 0x1a90
        ADD              R8, R5, R13, R0   # 0x1a94
        SHLI             R11, R3, 1   # 0x1a98
        C_SHLI           R3, 2   # 0x1a9c
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1a9e
        LD_LOCAL         R7, 16   # 0x1aa2
        C_MUL_LO         R8, R1   # 0x1aa6
        C_ADD            R9, R7   # 0x1aa8
        ST_GLOBAL_IDX    R8, R6, R9, 0, 0   # 0x1aaa
        ADD              R8, R5, R11, R0   # 0x1aae
        LD_LOCAL         R11, 16   # 0x1ab2
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1ab6
        C_ADD            R3, R11   # 0x1aba
        C_MUL_LO         R8, R1   # 0x1abc
        ST_GLOBAL_IDX    R8, R6, R3, 0, 0   # 0x1abe
        LD_LOCAL         R3, 40   # 0x1ac2
        SETP_NE_NP       P0, R0, R3, R14   # 0x1ac6
        BRA_PRED         0, L1a4c   # 0x1aca
L1ace:  SETP_EQ_NPI      P0, R0, R12, 0   # 0x1ace
        BRA_PRED         0, L1b00   # 0x1ad2
        ADD              R3, R14, R2, R0   # 0x1ad6
        C_MOV            R14, R12   # 0x1ada
L1adc:  SHLI             R8, R3, 1   # 0x1adc
        SHLI             R9, R3, 2   # 0x1ae0
        ADDI             R14, R14, -1   # 0x1ae4
        C_ADDI           R3, 1   # 0x1ae8
        C_ADD            R8, R5   # 0x1aea
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1aec
        C_ADD            R9, R11   # 0x1af0
        C_MUL_LO         R8, R1   # 0x1af2
        ST_GLOBAL_IDX    R8, R6, R9, 0, 0   # 0x1af4
        SETP_NE_NPI      P0, R0, R14, 0   # 0x1af8
        BRA_PRED         0, L1adc   # 0x1afc
L1b00:  C_ADDI           R15, 1   # 0x1b00
        C_ADD            R2, R0   # 0x1b02
        SETP_NE_NP       P0, R0, R15, R0   # 0x1b04
        BRA_PRED         0, L1a3c   # 0x1b08
        MOVI             R8, 0   # 0x1b0c
        MOVI             R11, 0   # 0x1b10
        MOVI             R6, 0   # 0x1b14
        MOVI             R1, 0   # 0x1b18
        MOVI             R15, 0   # 0x1b1c
        MOVI             R13, 10   # 0x1b20
L1b24:  ST_LOCAL         R11, 32   # 0x1b24
        LD_LOCAL         R2, 24   # 0x1b28
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1b2c
        BRA_PRED         0, L1bb8   # 0x1b30
        LD_LOCAL         R2, 16   # 0x1b34
        LD_LOCAL         R0, 20   # 0x1b38
        LD_LOCAL         R0, 12   # 0x1b3c
        MOVI             R9, 0   # 0x1b40
L1b44:  LD_LOCAL         R2, 16   # 0x1b44
        C_MOV            R0, R6   # 0x1b48
        LD_LOCAL         R6, 12   # 0x1b4a
        MOVI             R12, 0   # 0x1b4e
        ADD              R3, R8, R9, R0   # 0x1b52
        C_ADDI           R9, 2   # 0x1b56
        C_SHLI           R3, 2   # 0x1b58
        C_ADD            R3, R2   # 0x1b5a
        LD_GLOBAL_IDX    R14, R6, R3, 0, 0   # 0x1b5c
        C_MOV            R7, R8   # 0x1b60
        LD_LOCAL         R11, 20   # 0x1b62
        MOVI             R8, 0   # 0x1b66
        C_ADDI           R3, 4   # 0x1b6a
        C_ADD            R15, R14   # 0x1b6c
        SETP_LT_NP       P0, R0, R11, R15   # 0x1b6e
        SETP_LT_NP       P1, R0, R1, R14   # 0x1b72
        MOVI             R1, 0   # 0x1b76
        ADDI_P           R8, 1, R8, 1   # 0x1b7a
        MOV_P            R15, 0, R1, R0, R0   # 0x1b7e
        MOV_P            R8, 0, R13, R0, R0   # 0x1b82
        ADD              R2, R8, R0, R0   # 0x1b86
        C_MOV            R8, R7   # 0x1b8a
        LD_GLOBAL_IDX    R1, R6, R3, 0, 0   # 0x1b8c
        MOVI             R0, 0   # 0x1b90
        C_ADD            R15, R1   # 0x1b94
        SETP_LT_NP       P0, R0, R11, R15   # 0x1b96
        SETP_LT_NP       P1, R0, R14, R1   # 0x1b9a
        ADDI_P           R12, 1, R12, 1   # 0x1b9e
        MOV_P            R15, 0, R0, R0, R0   # 0x1ba2
        MOV_P            R12, 0, R13, R0, R0   # 0x1ba6
        ADD              R6, R12, R2, R0   # 0x1baa
        SETP_NE_NP       P0, R0, R10, R9   # 0x1bae
        BRA_PRED         0, L1b44   # 0x1bb2
        C_BRA            L1bbc   # 0x1bb6
L1bb8:  MOVI             R9, 0   # 0x1bb8
L1bbc:  LD_LOCAL         R2, 28   # 0x1bbc
        MOVI             R7, 0   # 0x1bc0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1bc4
        LD_LOCAL         R11, 32   # 0x1bc8
        LD_LOCAL         R0, 48   # 0x1bcc
        MOVI             R14, 10   # 0x1bd0
        BRA_PRED         0, L1c10   # 0x1bd4
        LD_LOCAL         R3, 16   # 0x1bd8
        MUL_LO           R2, R11, R0, R0   # 0x1bdc
        C_ADD            R2, R9   # 0x1be0
        C_SHLI           R2, 2   # 0x1be2
        C_ADD            R2, R3   # 0x1be4
        LD_LOCAL         R3, 12   # 0x1be6
        LD_GLOBAL_IDX    R2, R3, R2, 0, 0   # 0x1bea
        LD_LOCAL         R3, 20   # 0x1bee
        C_ADD            R15, R2   # 0x1bf2
        SETP_LT_NP       P0, R0, R3, R15   # 0x1bf4
        SETP_LT_NP       P1, R0, R1, R2   # 0x1bf8
        MOVI             R1, 0   # 0x1bfc
        ADDI_P           R1, 1, R1, 1   # 0x1c00
        MOV_P            R15, 0, R7, R0, R0   # 0x1c04
        MOV_P            R1, 0, R14, R0, R0   # 0x1c08
        C_ADD            R6, R1   # 0x1c0c
        C_MOV            R1, R2   # 0x1c0e
L1c10:  C_ADDI           R11, 1   # 0x1c10
        C_ADD            R8, R0   # 0x1c12
        SETP_NE_NP       P0, R0, R11, R0   # 0x1c14
        BRA_PRED         0, L1b24   # 0x1c18
L1c1c:  ST_LOCAL         R6, 68   # 0x1c1c
        LD_LOCAL         R1, 52   # 0x1c20
        LD_LOCAL         R2, 72   # 0x1c24
        OR               R13, R2, R1, R0   # 0x1c28
        LD_LOCAL         R2, 36   # 0x1c2c
        MOVI             R1, 65535   # 0x1c30
        AND              R15, R2, R1, R0   # 0x1c34
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1c38
        LD_LOCAL         R6, 12   # 0x1c3c
        BRA_PRED         0, L1e02   # 0x1c40
        LD_LOCAL         R0, 48   # 0x1c44
        MOVI             R1, 0   # 0x1c48
        MOVI             R2, 0   # 0x1c4c
L1c50:  LD_LOCAL         R3, 24   # 0x1c50
        MOVI             R14, 0   # 0x1c54
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1c58
        MOVI             R3, 0   # 0x1c5c
        BRA_PRED         0, L1c96   # 0x1c60
L1c64:  ADD              R8, R1, R3, R0   # 0x1c64
        SHLI             R11, R3, 1   # 0x1c68
        C_ADDI           R3, 2   # 0x1c6c
        C_SHLI           R8, 1   # 0x1c6e
        C_ADD            R11, R15   # 0x1c70
        C_ADD            R8, R5   # 0x1c72
        SZ_GLOBAL_LD_S16 R9, R4, R8, 0, 0   # 0x1c74
        SZ_GLOBAL_LD_S16 R12, R13, R11, 0, 0   # 0x1c78
        C_ADDI           R8, 2   # 0x1c7c
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1c7e
        MAD_ACC          R14, R12, R9   # 0x1c82
        ADDI             R9, R11, 2   # 0x1c84
        SZ_GLOBAL_LD_S16 R9, R13, R9, 0, 0   # 0x1c88
        MAD_ACC          R14, R9, R8   # 0x1c8c
        SETP_NE_NP       P0, R0, R10, R3   # 0x1c8e
        BRA_PRED         0, L1c64   # 0x1c92
L1c96:  LD_LOCAL         R7, 28   # 0x1c96
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x1c9a
        BRA_PRED         0, L1cba   # 0x1c9e
        MUL_LO           R8, R2, R0, R0   # 0x1ca2
        C_ADD            R8, R3   # 0x1ca6
        C_SHLI           R3, 1   # 0x1ca8
        C_SHLI           R8, 1   # 0x1caa
        C_ADD            R3, R15   # 0x1cac
        C_ADD            R8, R5   # 0x1cae
        SZ_GLOBAL_LD_S16 R8, R4, R8, 0, 0   # 0x1cb0
        SZ_GLOBAL_LD_S16 R3, R13, R3, 0, 0   # 0x1cb4
        MAD_ACC          R14, R3, R8   # 0x1cb8
L1cba:  LD_LOCAL         R7, 16   # 0x1cba
        SHLI             R3, R2, 2   # 0x1cbe
        C_ADDI           R2, 1   # 0x1cc2
        C_ADD            R1, R0   # 0x1cc4
        C_ADD            R3, R7   # 0x1cc6
        ST_GLOBAL_IDX    R14, R6, R3, 0, 0   # 0x1cc8
        SETP_NE_NP       P0, R0, R2, R0   # 0x1ccc
        BRA_PRED         0, L1c50   # 0x1cd0
        MOVI             R7, 0   # 0x1cd4
        MOVI             R14, 0   # 0x1cd8
        MOVI             R12, 0   # 0x1cdc
        MOVI             R1, 0   # 0x1ce0
        ST_LOCAL         R1, 44   # 0x1ce4
        MOVI             R0, 0   # 0x1ce8
        MOVI             R11, 0   # 0x1cec
L1cf0:  ST_LOCAL         R12, 36   # 0x1cf0
        LD_LOCAL         R1, 24   # 0x1cf4
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1cf8
        BRA_PRED         0, L1d8c   # 0x1cfc
        LD_LOCAL         R1, 16   # 0x1d00
        LD_LOCAL         R1, 20   # 0x1d04
        LD_LOCAL         R6, 44   # 0x1d08
        LD_LOCAL         R1, 12   # 0x1d0c
        MOVI             R9, 0   # 0x1d10
        ST_LOCAL         R14, 32   # 0x1d14
L1d18:  LD_LOCAL         R1, 16   # 0x1d18
        LD_LOCAL         R12, 12   # 0x1d1c
        ADD              R3, R14, R9, R0   # 0x1d20
        MOVI             R2, 0   # 0x1d24
        C_ADDI           R9, 2   # 0x1d28
        C_SHLI           R3, 2   # 0x1d2a
        C_ADD            R3, R1   # 0x1d2c
        MOVI             R1, 0   # 0x1d2e
        LD_GLOBAL_IDX    R14, R12, R3, 0, 0   # 0x1d32
        LD_LOCAL         R7, 20   # 0x1d36
        C_ADDI           R3, 4   # 0x1d3a
        C_ADD            R11, R14   # 0x1d3c
        SETP_LT_NP       P0, R0, R7, R11   # 0x1d3e
        SETP_LT_NP       P1, R0, R0, R14   # 0x1d42
        MOVI             R0, 0   # 0x1d46
        MOVI             R8, 10   # 0x1d4a
        ADDI_P           R1, 1, R1, 1   # 0x1d4e
        MOV_P            R11, 0, R0, R0, R0   # 0x1d52
        MOV_P            R1, 0, R8, R0, R0   # 0x1d56
        LD_GLOBAL_IDX    R0, R12, R3, 0, 0   # 0x1d5a
        C_ADD            R1, R6   # 0x1d5e
        C_ADD            R11, R0   # 0x1d60
        SETP_LT_NP       P0, R0, R7, R11   # 0x1d62
        SETP_LT_NP       P1, R0, R14, R0   # 0x1d66
        LD_LOCAL         R14, 32   # 0x1d6a
        MOVI             R7, 0   # 0x1d6e
        ADDI_P           R2, 1, R2, 1   # 0x1d72
        MOV_P            R11, 0, R7, R0, R0   # 0x1d76
        MOV_P            R2, 0, R8, R0, R0   # 0x1d7a
        ADD              R6, R2, R1, R0   # 0x1d7e
        SETP_NE_NP       P0, R0, R10, R9   # 0x1d82
        BRA_PRED         0, L1d18   # 0x1d86
        C_BRA            L1d98   # 0x1d8a
L1d8c:  LD_LOCAL         R6, 44   # 0x1d8c
        LD_LOCAL         R1, 12   # 0x1d90
        MOVI             R9, 0   # 0x1d94
L1d98:  ST_LOCAL         R6, 44   # 0x1d98
        MOVI             R6, 10   # 0x1d9c
        LD_LOCAL         R1, 28   # 0x1da0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x1da4
        LD_LOCAL         R3, 12   # 0x1da8
        LD_LOCAL         R12, 36   # 0x1dac
        BRA_PRED         0, L1df2   # 0x1db0
        LD_LOCAL         R1, 48   # 0x1db4
        LD_LOCAL         R2, 16   # 0x1db8
        C_MUL_LO         R1, R12   # 0x1dbc
        C_ADD            R1, R9   # 0x1dbe
        C_SHLI           R1, 2   # 0x1dc0
        C_ADD            R1, R2   # 0x1dc2
        LD_GLOBAL_IDX    R1, R3, R1, 0, 0   # 0x1dc4
        LD_LOCAL         R2, 20   # 0x1dc8
        C_ADD            R11, R1   # 0x1dcc
        SETP_LT_NP       P0, R0, R2, R11   # 0x1dce
        SETP_LT_NP       P1, R0, R0, R1   # 0x1dd2
        MOVI             R2, 0   # 0x1dd6
        ADDI_P           R2, 1, R2, 1   # 0x1dda
        MOV_P            R11, 0, R7, R0, R0   # 0x1dde
        MOV_P            R2, 0, R6, R0, R0   # 0x1de2
        LD_LOCAL         R3, 44   # 0x1de6
        C_ADD            R3, R2   # 0x1dea
        ST_LOCAL         R3, 44   # 0x1dec
        C_MOV            R0, R1   # 0x1df0
L1df2:  LD_LOCAL         R1, 48   # 0x1df2
        C_ADDI           R12, 1   # 0x1df6
        C_ADD            R14, R1   # 0x1df8
        SETP_NE_NP       P0, R0, R12, R1   # 0x1dfa
        BRA_PRED         0, L1cf0   # 0x1dfe
L1e02:  LD_LOCAL         R1, 40   # 0x1e02
        LD_LOCAL         R0, 48   # 0x1e06
        MOVI             R8, 0   # 0x1e0a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x1e0e
        SHLI             R1, R0, 1   # 0x1e12
        BRA_PRED         0, L2006   # 0x1e16
        MOVI             R2, 0   # 0x1e1a
        MOVI             R7, 0   # 0x1e1e
L1e22:  MUL_LO           R11, R7, R0, R0   # 0x1e22
        MOVI             R8, 0   # 0x1e26
        ST_LOCAL         R7, 32   # 0x1e2a
L1e2e:  LD_LOCAL         R3, 24   # 0x1e2e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1e32
        BRA_PRED         0, L1e80   # 0x1e36
        C_MOV            R12, R8   # 0x1e3a
        MOVI             R14, 0   # 0x1e3c
        MOVI             R3, 0   # 0x1e40
L1e44:  ADD              R9, R2, R14, R0   # 0x1e44
        SHLI             R6, R12, 1   # 0x1e48
        C_ADDI           R14, 2   # 0x1e4c
        C_SHLI           R9, 1   # 0x1e4e
        C_ADD            R6, R15   # 0x1e50
        C_ADD            R9, R5   # 0x1e52
        SZ_GLOBAL_LD_S16 R7, R4, R9, 0, 0   # 0x1e54
        SZ_GLOBAL_LD_S16 R6, R13, R6, 0, 0   # 0x1e58
        MAD_ACC          R3, R6, R7   # 0x1e5c
        ADD              R6, R0, R12, R0   # 0x1e5e
        ADDI             R7, R9, 2   # 0x1e62
        C_ADD            R12, R1   # 0x1e66
        C_SHLI           R6, 1   # 0x1e68
        SZ_GLOBAL_LD_S16 R7, R4, R7, 0, 0   # 0x1e6a
        C_ADD            R6, R15   # 0x1e6e
        SZ_GLOBAL_LD_S16 R6, R13, R6, 0, 0   # 0x1e70
        MAD_ACC          R3, R6, R7   # 0x1e74
        SETP_NE_NP       P0, R0, R10, R14   # 0x1e76
        BRA_PRED         0, L1e44   # 0x1e7a
        C_BRA            L1e88   # 0x1e7e
L1e80:  MOVI             R14, 0   # 0x1e80
        MOVI             R3, 0   # 0x1e84
L1e88:  LD_LOCAL         R6, 28   # 0x1e88
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1e8c
        BRA_PRED         0, L1eae   # 0x1e90
        ADD              R6, R14, R11, R0   # 0x1e94
        MADLO            R7, R14, R0, R8   # 0x1e98
        C_SHLI           R6, 1   # 0x1e9c
        C_SHLI           R7, 1   # 0x1e9e
        C_ADD            R6, R5   # 0x1ea0
        C_ADD            R7, R15   # 0x1ea2
        SZ_GLOBAL_LD_S16 R6, R4, R6, 0, 0   # 0x1ea4
        SZ_GLOBAL_LD_S16 R7, R13, R7, 0, 0   # 0x1ea8
        MAD_ACC          R3, R7, R6   # 0x1eac
L1eae:  LD_LOCAL         R7, 16   # 0x1eae
        ADD              R6, R8, R11, R0   # 0x1eb2
        C_ADDI           R8, 1   # 0x1eb6
        C_SHLI           R6, 2   # 0x1eb8
        C_ADD            R6, R7   # 0x1eba
        LD_LOCAL         R7, 12   # 0x1ebc
        ST_GLOBAL_IDX    R3, R7, R6, 0, 0   # 0x1ec0
        C_MOV            R6, R7   # 0x1ec4
        SETP_NE_NP       P0, R0, R8, R0   # 0x1ec6
        BRA_PRED         0, L1e2e   # 0x1eca
        LD_LOCAL         R7, 32   # 0x1ece
        C_ADD            R2, R0   # 0x1ed2
        C_ADDI           R7, 1   # 0x1ed4
        SETP_NE_NP       P0, R0, R7, R0   # 0x1ed6
        BRA_PRED         0, L1e22   # 0x1eda
        MOVI             R7, 0   # 0x1ede
        MOVI             R2, 0   # 0x1ee2
        ST_LOCAL         R2, 52   # 0x1ee6
        MOVI             R8, 0   # 0x1eea
        MOVI             R12, 0   # 0x1eee
L1ef2:  LD_LOCAL         R3, 24   # 0x1ef2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1ef6
        BRA_PRED         0, L1f98   # 0x1efa
        LD_LOCAL         R3, 16   # 0x1efe
        LD_LOCAL         R3, 20   # 0x1f02
        MOVI             R14, 0   # 0x1f06
        ST_LOCAL         R7, 36   # 0x1f0a
L1f0e:  LD_LOCAL         R6, 16   # 0x1f0e
        ADD              R3, R7, R14, R0   # 0x1f12
        MOVI             R7, 0   # 0x1f16
        MOVI             R9, 0   # 0x1f1a
        C_ADDI           R14, 2   # 0x1f1e
        C_SHLI           R3, 2   # 0x1f20
        C_ADD            R3, R6   # 0x1f22
        LD_LOCAL         R6, 12   # 0x1f24
        LD_GLOBAL_IDX    R6, R6, R3, 0, 0   # 0x1f28
        C_ADDI           R3, 4   # 0x1f2c
        ST_LOCAL         R3, 32   # 0x1f2e
        C_MOV            R3, R8   # 0x1f32
        LD_LOCAL         R11, 20   # 0x1f34
        C_ADD            R2, R6   # 0x1f38
        SETP_LT_NP       P0, R0, R11, R2   # 0x1f3a
        SETP_LT_NP       P1, R0, R12, R6   # 0x1f3e
        MOVI             R8, 0   # 0x1f42
        ADDI_P           R7, 1, R7, 1   # 0x1f46
        MOV_P            R2, 0, R8, R0, R0   # 0x1f4a
        MOVI             R8, 10   # 0x1f4e
        MOV_P            R7, 0, R8, R0, R0   # 0x1f52
        LD_LOCAL         R8, 12   # 0x1f56
        C_ADD            R7, R3   # 0x1f5a
        LD_LOCAL         R3, 32   # 0x1f5c
        LD_GLOBAL_IDX    R12, R8, R3, 0, 0   # 0x1f60
        C_ADD            R2, R12   # 0x1f64
        SETP_LT_NP       P0, R0, R11, R2   # 0x1f66
        SETP_LT_NP       P1, R0, R6, R12   # 0x1f6a
        MOVI             R3, 0   # 0x1f6e
        LD_LOCAL         R6, 12   # 0x1f72
        ADDI_P           R9, 1, R9, 1   # 0x1f76
        MOV_P            R2, 0, R3, R0, R0   # 0x1f7a
        MOVI             R3, 10   # 0x1f7e
        MOV_P            R9, 0, R3, R0, R0   # 0x1f82
        ADD              R8, R9, R7, R0   # 0x1f86
        LD_LOCAL         R7, 36   # 0x1f8a
        SETP_NE_NP       P0, R0, R10, R14   # 0x1f8e
        BRA_PRED         0, L1f0e   # 0x1f92
        C_BRA            L1f9c   # 0x1f96
L1f98:  MOVI             R14, 0   # 0x1f98
L1f9c:  C_MOV            R11, R12   # 0x1f9c
        LD_LOCAL         R3, 28   # 0x1f9e
        MOVI             R12, 10   # 0x1fa2
        MOVI             R9, 0   # 0x1fa6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1faa
        BRA_PRED         0, L1ff0   # 0x1fae
        LD_LOCAL         R3, 52   # 0x1fb2
        C_MUL_LO         R3, R0   # 0x1fb6
        C_ADD            R3, R14   # 0x1fb8
        C_MOV            R14, R7   # 0x1fba
        LD_LOCAL         R7, 16   # 0x1fbc
        C_SHLI           R3, 2   # 0x1fc0
        C_ADD            R3, R7   # 0x1fc2
        C_MOV            R7, R14   # 0x1fc4
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x1fc6
        LD_LOCAL         R6, 20   # 0x1fca
        C_ADD            R2, R3   # 0x1fce
        SETP_LT_NP       P0, R0, R6, R2   # 0x1fd0
        SETP_LT_NP       P1, R0, R11, R3   # 0x1fd4
        MOVI             R6, 0   # 0x1fd8
        ADDI_P           R6, 1, R6, 1   # 0x1fdc
        MOV_P            R2, 0, R9, R0, R0   # 0x1fe0
        MOV_P            R6, 0, R12, R0, R0   # 0x1fe4
        C_ADD            R8, R6   # 0x1fe8
        LD_LOCAL         R6, 12   # 0x1fea
        C_MOV            R11, R3   # 0x1fee
L1ff0:  LD_LOCAL         R3, 52   # 0x1ff0
        C_ADD            R7, R0   # 0x1ff4
        C_ADDI           R3, 1   # 0x1ff6
        ST_LOCAL         R3, 52   # 0x1ff8
        SETP_NE_NP       P0, R0, R3, R0   # 0x1ffc
        C_MOV            R12, R11   # 0x2000
        BRA_PRED         0, L1ef2   # 0x2002
L2006:  ST_LOCAL         R8, 36   # 0x2006
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x200a
        MOVI             R8, 0   # 0x200e
        BRA_PRED         0, L221e   # 0x2012
        MOVI             R2, 0   # 0x2016
        MOVI             R6, 0   # 0x201a
L201e:  MUL_LO           R11, R6, R0, R0   # 0x201e
        MOVI             R3, 0   # 0x2022
        ST_LOCAL         R6, 32   # 0x2026
L202a:  LD_LOCAL         R6, 24   # 0x202a
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x202e
        BRA_PRED         0, L209a   # 0x2032
        C_MOV            R12, R3   # 0x2036
        MOVI             R14, 0   # 0x2038
        MOVI             R9, 0   # 0x203c
L2040:  ADD              R6, R2, R14, R0   # 0x2040
        SHLI             R8, R12, 1   # 0x2044
        C_ADDI           R14, 2   # 0x2048
        C_SHLI           R6, 1   # 0x204a
        C_ADD            R8, R15   # 0x204c
        C_ADD            R6, R5   # 0x204e
        SZ_GLOBAL_LD_U16 R7, R4, R6, 0, 0   # 0x2050
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x2054
        C_ADDI           R6, 2   # 0x2058
        SZ_GLOBAL_LD_U16 R6, R4, R6, 0, 0   # 0x205a
        C_MUL_LO         R7, R8   # 0x205e
        ADD              R8, R0, R12, R0   # 0x2060
        C_ADD            R12, R1   # 0x2064
        C_SHLI           R8, 1   # 0x2066
        C_ADD            R8, R15   # 0x2068
        SZ_GLOBAL_LD_U16 R8, R13, R8, 0, 0   # 0x206a
        C_MUL_LO         R6, R8   # 0x206e
        SHRI             R8, R7, 2   # 0x2070
        C_SHRI           R7, 5   # 0x2074
        C_ANDI           R8, 15   # 0x2076
        ANDI             R7, R7, 127   # 0x2078
        MADLO            R7, R8, R7, R9   # 0x207c
        SHRI             R8, R6, 2   # 0x2080
        C_SHRI           R6, 5   # 0x2084
        C_ANDI           R8, 15   # 0x2086
        ANDI             R6, R6, 127   # 0x2088
        MADLO            R9, R8, R6, R7   # 0x208c
        SETP_NE_NP       P0, R0, R10, R14   # 0x2090
        BRA_PRED         0, L2040   # 0x2094
        C_BRA            L20a2   # 0x2098
L209a:  MOVI             R14, 0   # 0x209a
        MOVI             R9, 0   # 0x209e
L20a2:  LD_LOCAL         R6, 28   # 0x20a2
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x20a6
        BRA_PRED         0, L20d6   # 0x20aa
        ADD              R6, R14, R11, R0   # 0x20ae
        MADLO            R7, R14, R0, R3   # 0x20b2
        C_SHLI           R6, 1   # 0x20b6
        C_SHLI           R7, 1   # 0x20b8
        C_ADD            R6, R5   # 0x20ba
        C_ADD            R7, R15   # 0x20bc
        SZ_GLOBAL_LD_U16 R6, R4, R6, 0, 0   # 0x20be
        SZ_GLOBAL_LD_U16 R7, R13, R7, 0, 0   # 0x20c2
        C_MUL_LO         R6, R7   # 0x20c6
        SHRI             R7, R6, 2   # 0x20c8
        C_SHRI           R6, 5   # 0x20cc
        C_ANDI           R7, 15   # 0x20ce
        ANDI             R6, R6, 127   # 0x20d0
        MAD_ACC          R9, R7, R6   # 0x20d4
L20d6:  LD_LOCAL         R7, 16   # 0x20d6
        ADD              R6, R3, R11, R0   # 0x20da
        C_ADDI           R3, 1   # 0x20de
        C_SHLI           R6, 2   # 0x20e0
        C_ADD            R6, R7   # 0x20e2
        LD_LOCAL         R7, 12   # 0x20e4
        ST_GLOBAL_IDX    R9, R7, R6, 0, 0   # 0x20e8
        SETP_NE_NP       P0, R0, R3, R0   # 0x20ec
        BRA_PRED         0, L202a   # 0x20f0
        LD_LOCAL         R6, 32   # 0x20f4
        C_ADD            R2, R0   # 0x20f8
        C_ADDI           R6, 1   # 0x20fa
        SETP_NE_NP       P0, R0, R6, R0   # 0x20fc
        BRA_PRED         0, L201e   # 0x2100
        LD_LOCAL         R6, 12   # 0x2104
        MOVI             R9, 0   # 0x2108
        MOVI             R11, 0   # 0x210c
        MOVI             R8, 0   # 0x2110
        MOVI             R13, 0   # 0x2114
        MOVI             R12, 0   # 0x2118
L211c:  ST_LOCAL         R11, 32   # 0x211c
        LD_LOCAL         R3, 24   # 0x2120
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2124
        BRA_PRED         0, L21ba   # 0x2128
        LD_LOCAL         R1, 16   # 0x212c
        LD_LOCAL         R1, 20   # 0x2130
        MOVI             R14, 0   # 0x2134
L2138:  LD_LOCAL         R2, 16   # 0x2138
        LD_LOCAL         R6, 12   # 0x213c
        ADD              R3, R9, R14, R0   # 0x2140
        MOVI             R7, 0   # 0x2144
        MOVI             R11, 0   # 0x2148
        C_ADDI           R14, 2   # 0x214c
        C_SHLI           R3, 2   # 0x214e
        C_ADD            R3, R2   # 0x2150
        LD_GLOBAL_IDX    R6, R6, R3, 0, 0   # 0x2152
        C_MOV            R2, R8   # 0x2156
        C_MOV            R15, R9   # 0x2158
        LD_LOCAL         R1, 20   # 0x215a
        C_ADDI           R3, 4   # 0x215e
        MOVI             R9, 0   # 0x2160
        ADD              R8, R6, R12, R0   # 0x2164
        SETP_LT_NP       P0, R0, R1, R8   # 0x2168
        SETP_LT_NP       P1, R0, R13, R6   # 0x216c
        MOVI             R12, 10   # 0x2170
        ADDI_P           R7, 1, R7, 1   # 0x2174
        MOV_P            R8, 0, R11, R0, R0   # 0x2178
        MOV_P            R7, 0, R12, R0, R0   # 0x217c
        LD_LOCAL         R12, 12   # 0x2180
        C_ADD            R7, R2   # 0x2184
        LD_GLOBAL_IDX    R13, R12, R3, 0, 0   # 0x2186
        ADD              R12, R13, R8, R0   # 0x218a
        SETP_LT_NP       P0, R0, R1, R12   # 0x218e
        SETP_LT_NP       P1, R0, R6, R13   # 0x2192
        LD_LOCAL         R6, 12   # 0x2196
        MOVI             R1, 10   # 0x219a
        ADDI_P           R9, 1, R9, 1   # 0x219e
        MOV_P            R12, 0, R11, R0, R0   # 0x21a2
        MOV_P            R9, 0, R1, R0, R0   # 0x21a6
        ADD              R8, R9, R7, R0   # 0x21aa
        C_MOV            R9, R15   # 0x21ae
        SETP_NE_NP       P0, R0, R10, R14   # 0x21b0
        BRA_PRED         0, L2138   # 0x21b4
        C_BRA            L21c2   # 0x21b8
L21ba:  LD_LOCAL         R1, 20   # 0x21ba
        MOVI             R14, 0   # 0x21be
L21c2:  LD_LOCAL         R3, 28   # 0x21c2
        MOVI             R2, 0   # 0x21c6
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x21ca
        LD_LOCAL         R1, 20   # 0x21ce
        LD_LOCAL         R11, 32   # 0x21d2
        MOVI             R15, 10   # 0x21d6
        BRA_PRED         0, L2212   # 0x21da
        LD_LOCAL         R7, 16   # 0x21de
        MUL_LO           R3, R11, R0, R0   # 0x21e2
        C_ADD            R3, R14   # 0x21e6
        C_SHLI           R3, 2   # 0x21e8
        C_ADD            R3, R7   # 0x21ea
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x21ec
        C_ADD            R12, R3   # 0x21f0
        SETP_LT_NP       P0, R0, R1, R12   # 0x21f2
        SETP_LT_NP       P1, R0, R13, R3   # 0x21f6
        MOVI             R6, 0   # 0x21fa
        ADDI_P           R6, 1, R6, 1   # 0x21fe
        MOV_P            R12, 0, R2, R0, R0   # 0x2202
        MOV_P            R6, 0, R15, R0, R0   # 0x2206
        C_ADD            R8, R6   # 0x220a
        LD_LOCAL         R6, 12   # 0x220c
        C_MOV            R13, R3   # 0x2210
L2212:  C_ADDI           R11, 1   # 0x2212
        C_ADD            R9, R0   # 0x2214
        SETP_NE_NP       P0, R0, R11, R0   # 0x2216
        BRA_PRED         0, L211c   # 0x221a
L221e:  C_MOV            R12, R8   # 0x221e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2220
        LD_LOCAL         R9, 56   # 0x2224
        LD_LOCAL         R11, 44   # 0x2228
        BRA_PRED         0, L22ca   # 0x222c
        ANDI             R1, R0, 3   # 0x2230
        MOVI             R2, 0   # 0x2234
        MOVI             R3, 0   # 0x2238
L223c:  LD_LOCAL         R6, 24   # 0x223c
        SETP_LT_U_NPI    P0, R0, R6, 3   # 0x2240
        LD_LOCAL         R10, 40   # 0x2244
        MOVI             R6, 0   # 0x2248
        BRA_PRED         0, L2294   # 0x224c
L2250:  ADD              R7, R2, R6, R0   # 0x2250
        C_ADDI           R6, 4   # 0x2254
        C_SHLI           R7, 1   # 0x2256
        C_ADD            R7, R5   # 0x2258
        SZ_GLOBAL_LD_U16 R14, R4, R7, 0, 0   # 0x225a
        ADDI             R15, R7, 2   # 0x225e
        ADDI             R8, R7, 4   # 0x2262
        C_SUB            R14, R9   # 0x2266
        SZ_GLOBAL_ST_16  R14, R4, R7, 0, 0   # 0x2268
        C_ADDI           R7, 6   # 0x226c
        SZ_GLOBAL_LD_U16 R14, R4, R15, 0, 0   # 0x226e
        C_SUB            R14, R9   # 0x2272
        SZ_GLOBAL_ST_16  R14, R4, R15, 0, 0   # 0x2274
        SZ_GLOBAL_LD_U16 R14, R4, R8, 0, 0   # 0x2278
        C_SUB            R14, R9   # 0x227c
        SZ_GLOBAL_ST_16  R14, R4, R8, 0, 0   # 0x227e
        SZ_GLOBAL_LD_U16 R14, R4, R7, 0, 0   # 0x2282
        C_SUB            R14, R9   # 0x2286
        SZ_GLOBAL_ST_16  R14, R4, R7, 0, 0   # 0x2288
        SETP_NE_NP       P0, R0, R10, R6   # 0x228c
        BRA_PRED         0, L2250   # 0x2290
L2294:  SETP_EQ_NPI      P0, R0, R1, 0   # 0x2294
        BRA_PRED         0, L22be   # 0x2298
        C_ADD            R6, R2   # 0x229c
        C_MOV            R7, R1   # 0x229e
L22a0:  SHLI             R14, R6, 1   # 0x22a0
        ADDI             R7, R7, -1   # 0x22a4
        C_ADDI           R6, 1   # 0x22a8
        C_ADD            R14, R5   # 0x22aa
        SZ_GLOBAL_LD_U16 R15, R4, R14, 0, 0   # 0x22ac
        C_SUB            R15, R9   # 0x22b0
        SZ_GLOBAL_ST_16  R15, R4, R14, 0, 0   # 0x22b2
        SETP_NE_NPI      P0, R0, R7, 0   # 0x22b6
        BRA_PRED         0, L22a0   # 0x22ba
L22be:  C_ADDI           R3, 1   # 0x22be
        C_ADD            R2, R0   # 0x22c0
        SETP_NE_NP       P0, R0, R3, R0   # 0x22c2
        BRA_PRED         0, L223c   # 0x22c6
L22ca:  LD_LOCAL         R0, 68   # 0x22ca
        MOVI             R2, 0   # 0x22ce
        SHLI             R0, R0, 16   # 0x22d2
        SRAI             R1, R0, 16   # 0x22d6
        CALL             R14, 129573   # 0x22da
        SHLI             R0, R11, 16   # 0x22de
        C_MOV            R2, R1   # 0x22e2
        SRAI             R1, R0, 16   # 0x22e4
        CALL             R14, 129566   # 0x22e8
        C_MOV            R2, R1   # 0x22ec
        LD_LOCAL         R0, 36   # 0x22ee
        SHLI             R0, R0, 16   # 0x22f2
        SRAI             R1, R0, 16   # 0x22f6
        CALL             R14, 129557   # 0x22fa
        SHLI             R0, R12, 16   # 0x22fe
        C_MOV            R2, R1   # 0x2302
        SRAI             R1, R0, 16   # 0x2304
        CALL             R14, 129550   # 0x2308
        LD_LOCAL         R2, 64   # 0x230c
        MOVI             R0, 65535   # 0x2310
        C_AND            R2, R0   # 0x2314
        SHLI             R0, R1, 16   # 0x2316
        SRAI             R1, R0, 16   # 0x231a
        CALL             R14, 129539   # 0x231e
        LD_LOCAL         R14, 60   # 0x2322
        LD_LOCAL         R13, 96   # 0x2326
        LD_LOCAL         R12, 92   # 0x232a
        LD_LOCAL         R11, 88   # 0x232e
        LD_LOCAL         R10, 84   # 0x2332
        LD_LOCAL         R9, 80   # 0x2336
        LD_LOCAL         R8, 76   # 0x233a
        C_RET            224   # 0x233e
        XOR              R0, R2, R1, R0   # 0x2340
        C_SHRI           R2, 1   # 0x2344
        SHRI             R3, R1, 1   # 0x2346
        ANDI             R4, R1, 128   # 0x234a
        C_ANDI           R0, 1   # 0x234e
        C_SHRI           R4, 7   # 0x2350
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2352
        MOVI48           R0, 4294942721   # 0x2356
        XOR              R5, R2, R0, R0   # 0x235c
        MOV_P            R2, 0, R5, R0, R0   # 0x2360
        SHRI             R5, R1, 2   # 0x2364
        C_XOR            R3, R2   # 0x2368
        C_SHRI           R2, 1   # 0x236a
        C_ANDI           R3, 1   # 0x236c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x236e
        MOVI             R3, 32767   # 0x2372
        C_AND            R2, R3   # 0x2376
        XOR              R6, R2, R0, R0   # 0x2378
        MOV_P            R2, 0, R6, R0, R0   # 0x237c
        SHRI             R6, R1, 3   # 0x2380
        C_XOR            R5, R2   # 0x2384
        C_SHRI           R2, 1   # 0x2386
        C_ANDI           R5, 1   # 0x2388
        C_AND            R2, R3   # 0x238a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x238c
        XOR              R5, R2, R0, R0   # 0x2390
        MOV_P            R2, 0, R5, R0, R0   # 0x2394
        XOR              R5, R6, R2, R0   # 0x2398
        C_SHRI           R2, 1   # 0x239c
        SHRI             R6, R1, 4   # 0x239e
        C_ANDI           R5, 1   # 0x23a2
        C_AND            R2, R3   # 0x23a4
        SETP_NE_NPI      P0, R0, R5, 0   # 0x23a6
        XOR              R5, R2, R0, R0   # 0x23aa
        MOV_P            R2, 0, R5, R0, R0   # 0x23ae
        XOR              R5, R6, R2, R0   # 0x23b2
        C_SHRI           R2, 1   # 0x23b6
        SHRI             R6, R1, 5   # 0x23b8
        C_ANDI           R5, 1   # 0x23bc
        C_AND            R2, R3   # 0x23be
        SETP_NE_NPI      P0, R0, R5, 0   # 0x23c0
        XOR              R5, R2, R0, R0   # 0x23c4
        MOV_P            R2, 0, R5, R0, R0   # 0x23c8
        XOR              R5, R6, R2, R0   # 0x23cc
        C_SHRI           R2, 1   # 0x23d0
        SHRI             R6, R1, 6   # 0x23d2
        C_ANDI           R5, 1   # 0x23d6
        C_AND            R2, R3   # 0x23d8
        SETP_NE_NPI      P0, R0, R5, 0   # 0x23da
        XOR              R5, R2, R0, R0   # 0x23de
        MOV_P            R2, 0, R5, R0, R0   # 0x23e2
        XOR              R5, R6, R2, R0   # 0x23e6
        C_SHRI           R2, 1   # 0x23ea
        C_ANDI           R5, 1   # 0x23ec
        C_AND            R2, R3   # 0x23ee
        SETP_NE_NPI      P0, R0, R5, 0   # 0x23f0
        XOR              R5, R2, R0, R0   # 0x23f4
        MOV_P            R2, 0, R5, R0, R0   # 0x23f8
        ANDI             R5, R2, 1   # 0x23fc
        C_SHRI           R2, 1   # 0x2400
        C_AND            R2, R3   # 0x2402
        SETP_EQ_NP       P0, R0, R4, R5   # 0x2404
        SHRI             R5, R1, 9   # 0x2408
        XOR              R4, R2, R0, R0   # 0x240c
        MOV_P            R4, 0, R2, R0, R0   # 0x2410
        SHRI             R2, R1, 8   # 0x2414
        C_XOR            R2, R4   # 0x2418
        C_SHRI           R4, 1   # 0x241a
        C_ANDI           R2, 1   # 0x241c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x241e
        AND              R2, R4, R3, R0   # 0x2422
        XOR              R4, R2, R0, R0   # 0x2426
        MOV_P            R2, 0, R4, R0, R0   # 0x242a
        XOR              R4, R5, R2, R0   # 0x242e
        C_SHRI           R2, 1   # 0x2432
        SHRI             R5, R1, 10   # 0x2434
        C_ANDI           R4, 1   # 0x2438
        C_AND            R2, R3   # 0x243a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x243c
        XOR              R4, R2, R0, R0   # 0x2440
        MOV_P            R2, 0, R4, R0, R0   # 0x2444
        XOR              R4, R5, R2, R0   # 0x2448
        C_SHRI           R2, 1   # 0x244c
        SHRI             R5, R1, 11   # 0x244e
        C_ANDI           R4, 1   # 0x2452
        C_AND            R2, R3   # 0x2454
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2456
        XOR              R4, R2, R0, R0   # 0x245a
        MOV_P            R2, 0, R4, R0, R0   # 0x245e
        XOR              R4, R5, R2, R0   # 0x2462
        C_SHRI           R2, 1   # 0x2466
        SHRI             R5, R1, 12   # 0x2468
        C_ANDI           R4, 1   # 0x246c
        C_AND            R2, R3   # 0x246e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2470
        XOR              R4, R2, R0, R0   # 0x2474
        MOV_P            R2, 0, R4, R0, R0   # 0x2478
        XOR              R4, R5, R2, R0   # 0x247c
        C_SHRI           R2, 1   # 0x2480
        SHRI             R5, R1, 13   # 0x2482
        C_ANDI           R4, 1   # 0x2486
        C_AND            R2, R3   # 0x2488
        SETP_NE_NPI      P0, R0, R4, 0   # 0x248a
        XOR              R4, R2, R0, R0   # 0x248e
        MOV_P            R2, 0, R4, R0, R0   # 0x2492
        XOR              R4, R5, R2, R0   # 0x2496
        C_SHRI           R2, 1   # 0x249a
        SHRI             R5, R1, 14   # 0x249c
        C_SHRI           R1, 15   # 0x24a0
        C_ANDI           R4, 1   # 0x24a2
        C_AND            R2, R3   # 0x24a4
        SETP_NE_NPI      P0, R0, R4, 0   # 0x24a6
        XOR              R4, R2, R0, R0   # 0x24aa
        MOV_P            R2, 0, R4, R0, R0   # 0x24ae
        XOR              R4, R5, R2, R0   # 0x24b2
        C_SHRI           R2, 1   # 0x24b6
        C_ANDI           R4, 1   # 0x24b8
        C_AND            R2, R3   # 0x24ba
        SETP_NE_NPI      P0, R0, R4, 0   # 0x24bc
        C_XOR            R0, R2   # 0x24c0
        MOV_P            R2, 0, R0, R0, R0   # 0x24c2
        ANDI             R0, R2, 1   # 0x24c6
        C_SHRI           R2, 1   # 0x24ca
        SETP_EQ_NP       P0, R0, R1, R0   # 0x24cc
        AND              R0, R2, R3, R0   # 0x24d0
        MOVI             R1, 40961   # 0x24d4
        C_XOR            R1, R0   # 0x24d8
        MOV_P            R1, 0, R0, R0, R0   # 0x24da
        C_RET            224   # 0x24de
        MOVI             R15, 2   # 0x24e0
        LD_GLOBAL        R15, R15, 24   # 0x24e4
        SRD              R0, 3   # 0x24e8
        ST_LOCAL         R8, 184   # 0x24ea
        ST_LOCAL         R9, 188   # 0x24ee
        ST_LOCAL         R10, 192   # 0x24f2
        ST_LOCAL         R11, 196   # 0x24f6
        ST_LOCAL         R12, 200   # 0x24fa
        ST_LOCAL         R13, 204   # 0x24fe
        ST_LOCAL         R14, 176   # 0x2502
        ST_LOCAL         R2, 112   # 0x2506
        ST_LOCAL         R1, 120   # 0x250a
        LD_GLOBAL_IDX    R4, R1, R2, 0, 56   # 0x250e
        C_ADD            R15, R0   # 0x2512
        LD_GLOBAL_IDX    R0, R1, R2, 0, 60   # 0x2514
        SHRI             R5, R4, 16   # 0x2518
        SHLI             R0, R0, 16   # 0x251c
        OR               R8, R0, R5, R0   # 0x2520
        MOVI             R0, 65535   # 0x2524
        AND              R14, R4, R0, R0   # 0x2528
        SZ_GLOBAL_LD_S16 R4, R1, R2, 0, 4   # 0x252c
        SETP_LT_NPI      P0, R0, R4, 1   # 0x2530
        BRA_PRED         0, L27fe   # 0x2534
        ADDI             R1, R4, 255   # 0x2538
        MOVI             R5, 0   # 0x253c
        MOVI             R7, 0   # 0x2540
        ST_LOCAL         R1, 128   # 0x2544
        MOVI             R1, 0   # 0x2548
        ST_LOCAL         R1, 104   # 0x254c
        ST_LOCAL         R1, 116   # 0x2550
        ST_LOCAL         R3, 124   # 0x2554
        C_MOV            R6, R3   # 0x2558
        ST_LOCAL         R4, 108   # 0x255a
L255e:  SHLI             R2, R6, 16   # 0x255e
        MOVI48           R1, 4294967295   # 0x2562
        SHRI             R10, R8, 16   # 0x2568
        SRAI             R2, R2, 16   # 0x256c
        SETP_LT_NP       P0, R0, R1, R2   # 0x2570
        SHLI             R2, R8, 16   # 0x2574
        ST_LOCAL         R7, 100   # 0x2578
        ADD              R9, R2, R14, R0   # 0x257c
        OR               R11, R2, R14, R0   # 0x2580
        C_AND            R2, R14   # 0x2584
        C_ANDN           R11, R9   # 0x2586
        C_OR             R2, R11   # 0x2588
        SHRI             R2, R2, 31   # 0x258a
        C_ADD            R2, R10   # 0x258e
        OR               R11, R9, R2, R0   # 0x2590
        BRA_PRED         4, L25f0   # 0x2594
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2598
        MOVI             R9, 0   # 0x259c
        BRA_PRED         0, L2648   # 0x25a0
        C_MOV            R12, R8   # 0x25a4
        C_MOV            R10, R14   # 0x25a6
L25a8:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x25a8
        LD_GLOBAL_IDX    R13, R12, R10, 0, 12   # 0x25ac
        SHRI             R7, R2, 16   # 0x25b0
        SHLI             R13, R13, 16   # 0x25b4
        C_AND            R2, R0   # 0x25b8
        C_OR             R7, R13   # 0x25ba
        SZ_GLOBAL_LD_U16 R2, R7, R2, 0, 2   # 0x25bc
        AND              R7, R6, R0, R0   # 0x25c0
        SETP_EQ_NP       P0, R0, R2, R7   # 0x25c4
        BRA_PRED         0, L264e   # 0x25c8
        LD_GLOBAL_IDX    R2, R12, R10, 0, 0   # 0x25cc
        LD_GLOBAL_IDX    R7, R12, R10, 0, 4   # 0x25d0
        SHRI             R10, R2, 16   # 0x25d4
        SHLI             R12, R7, 16   # 0x25d8
        C_AND            R7, R0   # 0x25dc
        C_OR             R12, R10   # 0x25de
        AND              R10, R2, R0, R0   # 0x25e0
        C_OR             R2, R7   # 0x25e4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x25e6
        BRA_PRED         4, L25a8   # 0x25ea
        C_BRA            L2648   # 0x25ee
L25f0:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x25f0
        MOVI             R9, 0   # 0x25f4
        C_MOV            R12, R8   # 0x25f8
        C_MOV            R10, R14   # 0x25fa
        BRA_PRED         0, L2648   # 0x25fc
L2600:  LD_GLOBAL_IDX    R2, R12, R10, 0, 8   # 0x2600
        LD_GLOBAL_IDX    R7, R12, R10, 0, 12   # 0x2604
        SHRI             R13, R2, 16   # 0x2608
        SHLI             R7, R7, 16   # 0x260c
        C_AND            R2, R0   # 0x2610
        C_OR             R7, R13   # 0x2612
        SZ_GLOBAL_LD_U16 R2, R7, R2, 0, 0   # 0x2614
        C_XOR            R2, R5   # 0x2618
        ANDI             R2, R2, 255   # 0x261a
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x261e
        BRA_PRED         0, L264e   # 0x2622
        LD_GLOBAL_IDX    R2, R12, R10, 0, 0   # 0x2626
        LD_GLOBAL_IDX    R7, R12, R10, 0, 4   # 0x262a
        SHRI             R10, R2, 16   # 0x262e
        SHLI             R12, R7, 16   # 0x2632
        C_AND            R7, R0   # 0x2636
        C_OR             R12, R10   # 0x2638
        AND              R10, R2, R0, R0   # 0x263a
        C_OR             R2, R7   # 0x263e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2640
        BRA_PRED         0, L2600   # 0x2644
L2648:  MOVI             R10, 0   # 0x2648
        C_BRA            L2650   # 0x264c
L264e:  C_MOV            R9, R12   # 0x264e
L2650:  ST_LOCAL         R6, 168   # 0x2650
        SETP_EQ_NPI      P0, R0, R11, 0   # 0x2654
        BRA_PRED         0, L26be   # 0x2658
        C_MOV            R6, R8   # 0x265c
        MOVI             R13, 0   # 0x265e
        MOVI             R2, 0   # 0x2662
        C_MOV            R12, R14   # 0x2666
L2668:  C_MOV            R4, R12   # 0x2668
        C_MOV            R11, R6   # 0x266a
        LD_GLOBAL_IDX    R7, R11, R4, 0, 0   # 0x266c
        LD_GLOBAL_IDX    R3, R11, R4, 0, 4   # 0x2670
        SHLI             R14, R13, 16   # 0x2674
        ADD              R8, R14, R2, R0   # 0x2678
        SHRI             R13, R13, 16   # 0x267c
        ST_GLOBAL_IDX    R8, R11, R4, 0, 0   # 0x2680
        SHRI             R1, R7, 16   # 0x2684
        SHLI             R12, R3, 16   # 0x2688
        OR               R6, R12, R1, R0   # 0x268c
        OR               R1, R14, R2, R0   # 0x2690
        C_AND            R2, R14   # 0x2694
        AND              R12, R7, R0, R0   # 0x2696
        C_ANDN           R1, R8   # 0x269a
        C_MOV            R8, R11   # 0x269c
        C_OR             R1, R2   # 0x269e
        SHRI             R1, R1, 31   # 0x26a0
        C_ADD            R1, R13   # 0x26a4
        ST_GLOBAL_IDX    R1, R8, R4, 0, 4   # 0x26a6
        AND              R1, R3, R0, R0   # 0x26aa
        C_OR             R1, R7   # 0x26ae
        SETP_NE_NPI      P0, R0, R1, 0   # 0x26b0
        C_MOV            R13, R8   # 0x26b4
        C_MOV            R2, R4   # 0x26b6
        BRA_PRED         0, L2668   # 0x26b8
        C_BRA            L26c6   # 0x26bc
L26be:  MOVI             R8, 0   # 0x26be
        MOVI             R4, 0   # 0x26c2
L26c6:  SHLI             R1, R9, 16   # 0x26c6
        SHRI             R3, R9, 16   # 0x26ca
        ADD              R2, R1, R10, R0   # 0x26ce
        OR               R7, R1, R10, R0   # 0x26d2
        C_AND            R1, R10   # 0x26d6
        C_ANDN           R7, R2   # 0x26d8
        C_OR             R1, R7   # 0x26da
        SHRI             R1, R1, 31   # 0x26dc
        C_ADD            R1, R3   # 0x26e0
        C_OR             R1, R2   # 0x26e2
        SETP_NE_NPI      P0, R0, R1, 0   # 0x26e4
        BRA_PRED         0, L2732   # 0x26e8
        LD_LOCAL         R1, 116   # 0x26ec
        C_ADDI           R1, 1   # 0x26f0
        ST_LOCAL         R1, 116   # 0x26f2
        LD_GLOBAL_IDX    R1, R8, R4, 0, 0   # 0x26f6
        LD_GLOBAL_IDX    R2, R8, R4, 0, 4   # 0x26fa
        SHRI             R3, R1, 16   # 0x26fe
        SHLI             R2, R2, 16   # 0x2702
        C_AND            R1, R0   # 0x2706
        C_OR             R2, R3   # 0x2708
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x270a
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x270e
        C_MOV            R14, R4   # 0x2712
        SHRI             R2, R3, 16   # 0x2714
        SHLI             R1, R1, 16   # 0x2718
        C_OR             R1, R2   # 0x271c
        AND              R2, R3, R0, R0   # 0x271e
        SZ_GLOBAL_LD_U16 R1, R1, R2, 0, 0   # 0x2722
        LD_LOCAL         R6, 168   # 0x2726
        C_SHRI           R1, 8   # 0x272a
        ANDI             R11, R1, 1   # 0x272c
        C_BRA            L27bc   # 0x2730
L2732:  LD_LOCAL         R1, 104   # 0x2732
        C_ADDI           R1, 1   # 0x2736
        ST_LOCAL         R1, 104   # 0x2738
        LD_GLOBAL_IDX    R1, R9, R10, 0, 8   # 0x273c
        LD_GLOBAL_IDX    R2, R9, R10, 0, 12   # 0x2740
        SHRI             R3, R1, 16   # 0x2744
        SHLI             R2, R2, 16   # 0x2748
        C_AND            R1, R0   # 0x274c
        C_OR             R2, R3   # 0x274e
        SZ_GLOBAL_LD_U16 R1, R2, R1, 0, 0   # 0x2750
        SHRI             R2, R1, 9   # 0x2754
        C_AND            R1, R2   # 0x2758
        LD_GLOBAL_IDX    R2, R9, R10, 0, 0   # 0x275a
        LD_GLOBAL_IDX    R12, R9, R10, 0, 4   # 0x275e
        ANDI             R11, R1, 1   # 0x2762
        AND              R1, R12, R0, R0   # 0x2766
        C_OR             R1, R2   # 0x276a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x276c
        LD_LOCAL         R6, 168   # 0x2770
        BRA_PRED         0, L27ba   # 0x2774
        SHRI             R1, R2, 16   # 0x2778
        SHLI             R3, R12, 16   # 0x277c
        C_AND            R2, R0   # 0x2780
        C_OR             R1, R3   # 0x2782
        LD_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x2784
        SZ_GLOBAL_LD_U16 R7, R1, R2, 0, 4   # 0x2788
        ST_GLOBAL_IDX    R3, R9, R10, 0, 0   # 0x278c
        ST_GLOBAL_IDX    R7, R9, R10, 0, 4   # 0x2790
        LD_GLOBAL_IDX    R3, R8, R4, 0, 0   # 0x2794
        SZ_GLOBAL_LD_U16 R7, R8, R4, 0, 4   # 0x2798
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x279c
        SHLI             R3, R1, 16   # 0x27a0
        ST_GLOBAL_IDX    R7, R1, R2, 0, 4   # 0x27a4
        C_MOV            R14, R4   # 0x27a8
        SHRI             R1, R1, 16   # 0x27aa
        C_OR             R2, R3   # 0x27ae
        ST_GLOBAL_IDX    R2, R8, R14, 0, 0   # 0x27b0
        ST_GLOBAL_IDX    R1, R8, R14, 0, 4   # 0x27b4
        C_BRA            L27bc   # 0x27b8
L27ba:  C_MOV            R14, R4   # 0x27ba
L27bc:  LD_LOCAL         R7, 100   # 0x27bc
        LD_LOCAL         R4, 108   # 0x27c0
        MOVI             R1, 32768   # 0x27c4
        C_ADDI           R5, 1   # 0x27c8
        C_ANDN           R1, R6   # 0x27ca
        C_SHRI           R1, 15   # 0x27cc
        C_ADD            R6, R1   # 0x27ce
        AND              R1, R5, R0, R0   # 0x27d0
        AND              R2, R4, R0, R0   # 0x27d4
        C_ADD            R7, R11   # 0x27d8
        SETP_NE_NP       P0, R0, R1, R2   # 0x27da
        BRA_PRED         0, L255e   # 0x27de
        LD_LOCAL         R0, 128   # 0x27e2
        ANDI             R1, R0, 255   # 0x27e6
        LD_LOCAL         R0, 104   # 0x27ea
        LD_LOCAL         R2, 116   # 0x27ee
        LD_LOCAL         R3, 124   # 0x27f2
        C_SHLI           R0, 2   # 0x27f6
        C_SUB            R0, R2   # 0x27f8
        C_ADD            R0, R7   # 0x27fa
        C_BRA            L2808   # 0x27fc
L27fe:  MOVI             R1, 0   # 0x27fe
        C_MOV            R6, R3   # 0x2802
        MOVI             R0, 0   # 0x2804
L2808:  ST_LOCAL         R1, 180   # 0x2808
        ST_LOCAL         R6, 168   # 0x280c
        ST_LOCAL         R0, 172   # 0x2810
        SHLI             R0, R3, 16   # 0x2814
        SRAI             R0, R0, 16   # 0x2818
        SETP_LT_NPI      P0, R0, R0, 1   # 0x281c
        BRA_PRED         0, L2d28   # 0x2820
        MOVI             R4, 1   # 0x2824
        MOVI             R10, 65535   # 0x2828
        MOVI             R9, 0   # 0x282c
L2830:  MOVI             R0, 0   # 0x2830
        ST_LOCAL         R0, 108   # 0x2834
        MOVI             R5, 0   # 0x2838
        MOVI             R13, 0   # 0x283c
        C_MOV            R11, R14   # 0x2840
        ST_LOCAL         R0, 148   # 0x2842
        ST_LOCAL         R0, 152   # 0x2846
        ST_LOCAL         R4, 160   # 0x284a
L284e:  SETP_LT_NPI      P0, R0, R4, 1   # 0x284e
        BRA_PRED         0, L2890   # 0x2852
        C_MOV            R0, R8   # 0x2856
        MOVI             R2, 0   # 0x2858
        C_MOV            R1, R11   # 0x285c
L285e:  LD_GLOBAL_IDX    R3, R0, R1, 0, 0   # 0x285e
        LD_GLOBAL_IDX    R0, R0, R1, 0, 4   # 0x2862
        AND              R1, R0, R10, R0   # 0x2866
        C_OR             R1, R3   # 0x286a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x286c
        BRA_PRED         4, L289a   # 0x2870
        C_ADDI           R2, 1   # 0x2874
        SHRI             R1, R3, 16   # 0x2876
        SHLI             R0, R0, 16   # 0x287a
        C_OR             R0, R1   # 0x287e
        AND              R1, R3, R10, R0   # 0x2880
        SETP_EQ_NP       P0, R0, R4, R2   # 0x2884
        BRA_PRED         4, L285e   # 0x2888
        C_MOV            R6, R4   # 0x288c
        C_BRA            L28a6   # 0x288e
L2890:  MOVI             R6, 0   # 0x2890
        C_MOV            R0, R8   # 0x2894
        C_MOV            R1, R11   # 0x2896
        C_BRA            L28a6   # 0x2898
L289a:  ADDI             R6, R2, 1   # 0x289a
        MOVI             R0, 0   # 0x289e
        MOVI             R1, 0   # 0x28a2
L28a6:  ADDI             R2, R5, 1   # 0x28a6
        ST_LOCAL         R5, 164   # 0x28aa
        ST_LOCAL         R2, 156   # 0x28ae
        C_MOV            R2, R8   # 0x28b2
        C_MOV            R3, R11   # 0x28b4
        ST_LOCAL         R4, 104   # 0x28b6
L28ba:  C_MOV            R12, R2   # 0x28ba
        C_MOV            R7, R3   # 0x28bc
        C_MOV            R8, R0   # 0x28be
        C_MOV            R11, R1   # 0x28c0
L28c2:  SETP_LT_NP       P0, R0, R9, R6   # 0x28c2
        BRA_PRED         0, L28fc   # 0x28c6
        LD_LOCAL         R0, 104   # 0x28ca
        SHRI             R2, R8, 16   # 0x28ce
        SETP_LT_NPI      P0, R0, R0, 1   # 0x28d2
        SHLI             R0, R8, 16   # 0x28d6
        ADD              R1, R0, R11, R0   # 0x28da
        OR               R3, R0, R11, R0   # 0x28de
        C_AND            R0, R11   # 0x28e2
        C_ANDN           R3, R1   # 0x28e4
        C_OR             R0, R3   # 0x28e6
        SHRI             R0, R0, 31   # 0x28e8
        C_ADD            R0, R2   # 0x28ec
        C_OR             R0, R1   # 0x28ee
        BRA_PRED         0, L2cf6   # 0x28f0
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x28f4
        BRA_PRED         0, L2cf6   # 0x28f8
L28fc:  SETP_NE_NPI      P0, R0, R6, 0   # 0x28fc
        BRA_PRED         4, L2a04   # 0x2900
        LD_LOCAL         R0, 104   # 0x2904
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2908
        BRA_PRED         0, L2a30   # 0x290c
        SHLI             R0, R8, 16   # 0x2910
        SHRI             R2, R8, 16   # 0x2914
        ADD              R1, R0, R11, R0   # 0x2918
        OR               R3, R0, R11, R0   # 0x291c
        C_AND            R0, R11   # 0x2920
        C_ANDN           R3, R1   # 0x2922
        C_OR             R0, R3   # 0x2924
        SHRI             R0, R0, 31   # 0x2926
        C_ADD            R0, R2   # 0x292a
        C_OR             R0, R1   # 0x292c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x292e
        BRA_PRED         4, L2a30   # 0x2932
        LD_GLOBAL_IDX    R0, R12, R7, 0, 8   # 0x2936
        LD_GLOBAL_IDX    R1, R12, R7, 0, 12   # 0x293a
        LD_GLOBAL_IDX    R3, R8, R11, 0, 8   # 0x293e
        SHRI             R2, R0, 16   # 0x2942
        SHLI             R1, R1, 16   # 0x2946
        AND              R4, R0, R10, R0   # 0x294a
        C_OR             R2, R1   # 0x294e
        LD_GLOBAL_IDX    R1, R8, R11, 0, 12   # 0x2950
        SZ_GLOBAL_LD_U16 R9, R2, R4, 0, 0   # 0x2954
        ANDI             R0, R9, 128   # 0x2958
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x295c
        ST_LOCAL         R6, 100   # 0x2960
        ST_LOCAL         R7, 116   # 0x2964
        BRA_PRED         4, L2a3c   # 0x2968
        SHRI             R0, R9, 3   # 0x296c
        ST_LOCAL         R4, 136   # 0x2970
        ST_LOCAL         R2, 132   # 0x2974
        ST_LOCAL         R1, 128   # 0x2978
        ST_LOCAL         R3, 124   # 0x297c
        C_ANDI           R0, 15   # 0x2980
        MULI             R3, R0, 17   # 0x2982
        ANDI             R0, R9, 7   # 0x2986
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x298a
        ST_LOCAL         R12, 140   # 0x298e
        BRA_PRED         0, L2a42   # 0x2992
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2996
        C_MOV            R1, R9   # 0x299a
        BRA_PRED         0, L2a78   # 0x299c
        MOVI             R1, 34   # 0x29a0
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x29a4
        MOVI             R4, 65535   # 0x29a8
        SEL              R6, 0, R3, R1, R0   # 0x29ac
        LD_LOCAL         R12, 112   # 0x29b0
        LD_LOCAL         R10, 120   # 0x29b4
        LD_GLOBAL_IDX    R1, R10, R12, 0, 40   # 0x29b8
        LD_GLOBAL_IDX    R0, R10, R12, 0, 32   # 0x29bc
        LD_GLOBAL_IDX    R2, R10, R12, 0, 36   # 0x29c0
        SZ_GLOBAL_LD_U16 R5, R10, R12, 0, 2   # 0x29c4
        SHRI             R3, R0, 16   # 0x29c8
        SHLI             R2, R2, 16   # 0x29cc
        C_OR             R2, R3   # 0x29d0
        AND              R3, R0, R4, R0   # 0x29d2
        SZ_GLOBAL_LD_U16 R4, R10, R12, 0, 0   # 0x29d6
        SZ_GLOBAL_LD_U16 R0, R10, R12, 0, 96   # 0x29da
        ST_GLOBAL        R0, R15, 32   # 0x29de
        CALL             R14, 127700   # 0x29e2
        MOVI             R15, 2   # 0x29e6
        LD_GLOBAL        R15, R15, 24   # 0x29ea
        SRD              R3, 3   # 0x29ee
        SZ_GLOBAL_LD_U16 R0, R10, R12, 0, 102   # 0x29f0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x29f4
        C_ADD            R15, R3   # 0x29f8
        BRA_PRED         0, L2a78   # 0x29fa
        SZ_GLOBAL_ST_16  R1, R10, R12, 0, 102   # 0x29fe
        C_BRA            L2a78   # 0x2a02
L2a04:  LD_GLOBAL_IDX    R1, R8, R11, 0, 0   # 0x2a04
        LD_GLOBAL_IDX    R0, R8, R11, 0, 4   # 0x2a08
        SHRI             R2, R1, 16   # 0x2a0c
        SHLI             R0, R0, 16   # 0x2a10
        C_AND            R1, R10   # 0x2a14
        C_OR             R0, R2   # 0x2a16
        LD_LOCAL         R2, 104   # 0x2a18
        ADDI             R2, R2, -1   # 0x2a1c
        ST_LOCAL         R2, 104   # 0x2a20
        MOVI             R2, 0   # 0x2a24
        ST_LOCAL         R2, 100   # 0x2a28
        BRA              L2c48   # 0x2a2c
L2a30:  LD_GLOBAL_IDX    R0, R12, R7, 0, 0   # 0x2a30
        LD_GLOBAL_IDX    R1, R12, R7, 0, 4   # 0x2a34
        BRA              L2c5e   # 0x2a38
L2a3c:  ANDI             R2, R9, 127   # 0x2a3c
        C_BRA            L2ad6   # 0x2a40
L2a42:  LD_LOCAL         R0, 112   # 0x2a42
        LD_LOCAL         R10, 120   # 0x2a46
        SZ_GLOBAL_LD_U16 R4, R10, R0, 0, 96   # 0x2a4a
        ADDI             R2, R0, 64   # 0x2a4e
        C_MOV            R1, R10   # 0x2a52
        CALL             R14, 128827   # 0x2a54
        MOVI             R15, 2   # 0x2a58
        LD_GLOBAL        R15, R15, 24   # 0x2a5c
        SRD              R3, 3   # 0x2a60
        LD_LOCAL         R2, 112   # 0x2a62
        SZ_GLOBAL_LD_U16 R0, R10, R2, 0, 100   # 0x2a66
        C_ADD            R15, R3   # 0x2a6a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2a6c
        BRA_PRED         0, L2a78   # 0x2a70
        SZ_GLOBAL_ST_16  R1, R10, R2, 0, 100   # 0x2a74
L2a78:  LD_LOCAL         R7, 112   # 0x2a78
        LD_LOCAL         R10, 120   # 0x2a7c
        MOVI             R0, 65535   # 0x2a80
        SZ_GLOBAL_LD_U16 R2, R10, R7, 0, 96   # 0x2a84
        C_MOV            R12, R1   # 0x2a88
        AND              R1, R12, R0, R0   # 0x2a8a
        CALL             R14, 130135   # 0x2a8e
        MOVI             R15, 2   # 0x2a92
        ANDI             R2, R12, 127   # 0x2a96
        LD_GLOBAL        R15, R15, 24   # 0x2a9a
        SRD              R3, 3   # 0x2a9e
        SZ_GLOBAL_ST_16  R1, R10, R7, 0, 96   # 0x2aa0
        MOVI             R0, 65280   # 0x2aa4
        C_AND            R0, R9   # 0x2aa8
        MOVI             R10, 65535   # 0x2aaa
        LD_LOCAL         R1, 132   # 0x2aae
        C_OR             R0, R2   # 0x2ab2
        ORI              R0, R0, 128   # 0x2ab4
        C_ADD            R15, R3   # 0x2ab8
        LD_LOCAL         R3, 136   # 0x2aba
        SZ_GLOBAL_ST_16  R0, R1, R3, 0, 0   # 0x2abe
        LD_LOCAL         R6, 100   # 0x2ac2
        LD_LOCAL         R7, 116   # 0x2ac6
        LD_LOCAL         R3, 124   # 0x2aca
        LD_LOCAL         R1, 128   # 0x2ace
        LD_LOCAL         R12, 140   # 0x2ad2
L2ad6:  SHRI             R0, R3, 16   # 0x2ad6
        SHLI             R1, R1, 16   # 0x2ada
        C_AND            R3, R10   # 0x2ade
        C_OR             R1, R0   # 0x2ae0
        SZ_GLOBAL_LD_U16 R9, R1, R3, 0, 0   # 0x2ae2
        ANDI             R0, R9, 128   # 0x2ae6
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2aea
        BRA_PRED         4, L2b86   # 0x2aee
        SHRI             R0, R9, 3   # 0x2af2
        ST_LOCAL         R3, 132   # 0x2af6
        ST_LOCAL         R1, 128   # 0x2afa
        ST_LOCAL         R2, 124   # 0x2afe
        C_ANDI           R0, 15   # 0x2b02
        MULI             R3, R0, 17   # 0x2b04
        ANDI             R0, R9, 7   # 0x2b08
        SETP_EQ_NPI      P0, R0, R0, 1   # 0x2b0c
        ST_LOCAL         R13, 144   # 0x2b10
        BRA_PRED         0, L2b8c   # 0x2b14
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b18
        C_MOV            R1, R9   # 0x2b1c
        BRA_PRED         0, L2bc2   # 0x2b1e
        MOVI             R1, 34   # 0x2b22
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2b26
        MOVI             R4, 65535   # 0x2b2a
        SEL              R6, 0, R3, R1, R0   # 0x2b2e
        LD_LOCAL         R13, 112   # 0x2b32
        LD_LOCAL         R10, 120   # 0x2b36
        LD_GLOBAL_IDX    R1, R10, R13, 0, 40   # 0x2b3a
        LD_GLOBAL_IDX    R0, R10, R13, 0, 32   # 0x2b3e
        LD_GLOBAL_IDX    R2, R10, R13, 0, 36   # 0x2b42
        SZ_GLOBAL_LD_U16 R5, R10, R13, 0, 2   # 0x2b46
        SHRI             R3, R0, 16   # 0x2b4a
        SHLI             R2, R2, 16   # 0x2b4e
        C_OR             R2, R3   # 0x2b52
        AND              R3, R0, R4, R0   # 0x2b54
        SZ_GLOBAL_LD_U16 R4, R10, R13, 0, 0   # 0x2b58
        SZ_GLOBAL_LD_U16 R0, R10, R13, 0, 96   # 0x2b5c
        ST_GLOBAL        R0, R15, 32   # 0x2b60
        CALL             R14, 127507   # 0x2b64
        MOVI             R15, 2   # 0x2b68
        LD_GLOBAL        R15, R15, 24   # 0x2b6c
        SRD              R3, 3   # 0x2b70
        SZ_GLOBAL_LD_U16 R0, R10, R13, 0, 102   # 0x2b72
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2b76
        C_ADD            R15, R3   # 0x2b7a
        BRA_PRED         0, L2bc2   # 0x2b7c
        SZ_GLOBAL_ST_16  R1, R10, R13, 0, 102   # 0x2b80
        C_BRA            L2bc2   # 0x2b84
L2b86:  ANDI             R0, R9, 127   # 0x2b86
        C_BRA            L2c18   # 0x2b8a
L2b8c:  LD_LOCAL         R0, 112   # 0x2b8c
        LD_LOCAL         R10, 120   # 0x2b90
        SZ_GLOBAL_LD_U16 R4, R10, R0, 0, 96   # 0x2b94
        ADDI             R2, R0, 64   # 0x2b98
        C_MOV            R1, R10   # 0x2b9c
        CALL             R14, 128662   # 0x2b9e
        MOVI             R15, 2   # 0x2ba2
        LD_GLOBAL        R15, R15, 24   # 0x2ba6
        SRD              R3, 3   # 0x2baa
        LD_LOCAL         R2, 112   # 0x2bac
        SZ_GLOBAL_LD_U16 R0, R10, R2, 0, 100   # 0x2bb0
        C_ADD            R15, R3   # 0x2bb4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2bb6
        BRA_PRED         0, L2bc2   # 0x2bba
        SZ_GLOBAL_ST_16  R1, R10, R2, 0, 100   # 0x2bbe
L2bc2:  LD_LOCAL         R7, 112   # 0x2bc2
        LD_LOCAL         R10, 120   # 0x2bc6
        MOVI             R0, 65535   # 0x2bca
        SZ_GLOBAL_LD_U16 R2, R10, R7, 0, 96   # 0x2bce
        C_MOV            R13, R1   # 0x2bd2
        AND              R1, R13, R0, R0   # 0x2bd4
        CALL             R14, 129970   # 0x2bd8
        MOVI             R15, 2   # 0x2bdc
        ANDI             R0, R13, 127   # 0x2be0
        LD_GLOBAL        R15, R15, 24   # 0x2be4
        SRD              R3, 3   # 0x2be8
        SZ_GLOBAL_ST_16  R1, R10, R7, 0, 96   # 0x2bea
        MOVI             R1, 65280   # 0x2bee
        LD_LOCAL         R2, 128   # 0x2bf2
        C_AND            R1, R9   # 0x2bf6
        C_OR             R1, R0   # 0x2bf8
        ORI              R1, R1, 128   # 0x2bfa
        C_ADD            R15, R3   # 0x2bfe
        LD_LOCAL         R3, 132   # 0x2c00
        SZ_GLOBAL_ST_16  R1, R2, R3, 0, 0   # 0x2c04
        LD_LOCAL         R6, 100   # 0x2c08
        LD_LOCAL         R7, 116   # 0x2c0c
        LD_LOCAL         R2, 124   # 0x2c10
        LD_LOCAL         R13, 144   # 0x2c14
L2c18:  SETP_LT_U_NP     P0, R0, R0, R2   # 0x2c18
        MOVI             R9, 0   # 0x2c1c
        BRA_PRED         4, L2c52   # 0x2c20
        LD_GLOBAL_IDX    R1, R8, R11, 0, 0   # 0x2c24
        LD_GLOBAL_IDX    R0, R8, R11, 0, 4   # 0x2c28
        MOVI             R10, 65535   # 0x2c2c
        SHRI             R2, R1, 16   # 0x2c30
        SHLI             R0, R0, 16   # 0x2c34
        C_AND            R1, R10   # 0x2c38
        C_OR             R0, R2   # 0x2c3a
        LD_LOCAL         R2, 104   # 0x2c3c
        ADDI             R2, R2, -1   # 0x2c40
        ST_LOCAL         R2, 104   # 0x2c44
L2c48:  C_MOV            R2, R12   # 0x2c48
        C_MOV            R3, R7   # 0x2c4a
        C_MOV            R4, R8   # 0x2c4c
        C_MOV            R5, R11   # 0x2c4e
        C_BRA            L2c7c   # 0x2c50
L2c52:  LD_GLOBAL_IDX    R0, R12, R7, 0, 0   # 0x2c52
        LD_GLOBAL_IDX    R1, R12, R7, 0, 4   # 0x2c56
        MOVI             R10, 65535   # 0x2c5a
L2c5e:  SHRI             R2, R0, 16   # 0x2c5e
        SHLI             R1, R1, 16   # 0x2c62
        C_OR             R2, R1   # 0x2c66
        ADDI             R6, R6, -1   # 0x2c68
        ST_LOCAL         R6, 100   # 0x2c6c
        AND              R3, R0, R10, R0   # 0x2c70
        C_MOV            R0, R8   # 0x2c74
        C_MOV            R1, R11   # 0x2c76
        C_MOV            R4, R12   # 0x2c78
        C_MOV            R5, R7   # 0x2c7a
L2c7c:  LD_LOCAL         R11, 108   # 0x2c7c
        SHLI             R6, R11, 16   # 0x2c80
        SHRI             R14, R11, 16   # 0x2c84
        ADD              R7, R6, R13, R0   # 0x2c88
        OR               R8, R6, R13, R0   # 0x2c8c
        C_AND            R6, R13   # 0x2c90
        C_ANDN           R8, R7   # 0x2c92
        C_OR             R6, R8   # 0x2c94
        SHRI             R6, R6, 31   # 0x2c96
        C_ADD            R6, R14   # 0x2c9a
        C_OR             R6, R7   # 0x2c9c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2c9e
        BRA_PRED         0, L2ce0   # 0x2ca2
        SHLI             R6, R4, 16   # 0x2ca6
        SHRI             R14, R4, 16   # 0x2caa
        ADD              R7, R6, R5, R0   # 0x2cae
        OR               R8, R6, R5, R0   # 0x2cb2
        C_AND            R6, R5   # 0x2cb6
        ST_GLOBAL_IDX    R7, R11, R13, 0, 0   # 0x2cb8
        C_ANDN           R8, R7   # 0x2cbc
        C_OR             R6, R8   # 0x2cbe
        SHRI             R6, R6, 31   # 0x2cc0
        C_ADD            R6, R14   # 0x2cc4
        ST_GLOBAL_IDX    R6, R11, R13, 0, 4   # 0x2cc6
        C_MOV            R12, R2   # 0x2cca
        C_MOV            R7, R3   # 0x2ccc
        C_MOV            R8, R0   # 0x2cce
        C_MOV            R11, R1   # 0x2cd0
        ST_LOCAL         R4, 108   # 0x2cd2
        C_MOV            R13, R5   # 0x2cd6
        LD_LOCAL         R6, 100   # 0x2cd8
        BRA              L28c2   # 0x2cdc
L2ce0:  ST_LOCAL         R4, 148   # 0x2ce0
        ST_LOCAL         R5, 152   # 0x2ce4
        ST_LOCAL         R4, 108   # 0x2ce8
        C_MOV            R13, R5   # 0x2cec
        LD_LOCAL         R6, 100   # 0x2cee
        BRA              L28ba   # 0x2cf2
L2cf6:  SETP_EQ_NPI      P0, R0, R0, 0   # 0x2cf6
        LD_LOCAL         R4, 160   # 0x2cfa
        LD_LOCAL         R5, 156   # 0x2cfe
        BRA_PRED         4, L284e   # 0x2d02
        LD_LOCAL         R0, 108   # 0x2d06
        C_SHLI           R4, 1   # 0x2d0a
        ST_GLOBAL_IDX    R9, R0, R13, 0, 0   # 0x2d0c
        ST_GLOBAL_IDX    R9, R0, R13, 0, 4   # 0x2d10
        LD_LOCAL         R0, 164   # 0x2d14
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2d18
        LD_LOCAL         R8, 148   # 0x2d1c
        LD_LOCAL         R14, 152   # 0x2d20
        BRA_PRED         0, L2830   # 0x2d24
L2d28:  LD_GLOBAL_IDX    R1, R8, R14, 0, 0   # 0x2d28
        LD_GLOBAL_IDX    R0, R8, R14, 0, 4   # 0x2d2c
        C_MOV            R12, R14   # 0x2d30
        SHRI             R2, R1, 16   # 0x2d32
        SHLI             R0, R0, 16   # 0x2d36
        OR               R3, R0, R2, R0   # 0x2d3a
        MOVI             R0, 65535   # 0x2d3e
        AND              R4, R1, R0, R0   # 0x2d42
        LD_GLOBAL_IDX    R1, R3, R4, 0, 0   # 0x2d46
        LD_GLOBAL_IDX    R2, R3, R4, 0, 4   # 0x2d4a
        C_MOV            R11, R8   # 0x2d4e
        SHRI             R5, R1, 16   # 0x2d50
        SHLI             R2, R2, 16   # 0x2d54
        AND              R9, R1, R0, R0   # 0x2d58
        LD_GLOBAL_IDX    R1, R3, R4, 0, 8   # 0x2d5c
        OR               R8, R2, R5, R0   # 0x2d60
        LD_GLOBAL_IDX    R2, R3, R4, 0, 12   # 0x2d64
        LD_GLOBAL_IDX    R5, R8, R9, 0, 8   # 0x2d68
        SZ_GLOBAL_LD_U16 R6, R8, R9, 0, 12   # 0x2d6c
        ST_GLOBAL_IDX    R5, R3, R4, 0, 8   # 0x2d70
        AND              R5, R2, R0, R0   # 0x2d74
        ST_GLOBAL_IDX    R6, R3, R4, 0, 12   # 0x2d78
        ST_GLOBAL_IDX    R1, R8, R9, 0, 8   # 0x2d7c
        ST_GLOBAL_IDX    R5, R8, R9, 0, 12   # 0x2d80
        LD_GLOBAL_IDX    R5, R8, R9, 0, 0   # 0x2d84
        SZ_GLOBAL_LD_U16 R6, R8, R9, 0, 4   # 0x2d88
        ST_GLOBAL_IDX    R5, R3, R4, 0, 0   # 0x2d8c
        ST_GLOBAL_IDX    R6, R3, R4, 0, 4   # 0x2d90
        MOVI             R3, 0   # 0x2d94
        MOVI48           R4, 4294967295   # 0x2d98
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x2d9e
        ST_GLOBAL_IDX    R3, R8, R9, 0, 4   # 0x2da2
        LD_LOCAL         R6, 168   # 0x2da6
        SHLI             R3, R6, 16   # 0x2daa
        SRAI             R3, R3, 16   # 0x2dae
        SETP_LT_NP       P0, R0, R4, R3   # 0x2db2
        ST_LOCAL         R11, 148   # 0x2db6
        ST_LOCAL         R12, 152   # 0x2dba
        BRA_PRED         4, L2e10   # 0x2dbe
L2dc2:  LD_GLOBAL_IDX    R3, R11, R12, 0, 8   # 0x2dc2
        LD_GLOBAL_IDX    R4, R11, R12, 0, 12   # 0x2dc6
        SHRI             R5, R3, 16   # 0x2dca
        SHLI             R4, R4, 16   # 0x2dce
        C_AND            R3, R0   # 0x2dd2
        C_OR             R4, R5   # 0x2dd4
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x2dd6
        AND              R4, R6, R0, R0   # 0x2dda
        SETP_EQ_NP       P0, R0, R3, R4   # 0x2dde
        BRA_PRED         0, L2e60   # 0x2de2
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2de6
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2dea
        SHRI             R5, R3, 16   # 0x2dee
        SHLI             R6, R4, 16   # 0x2df2
        C_AND            R4, R0   # 0x2df6
        AND              R12, R3, R0, R0   # 0x2df8
        OR               R11, R6, R5, R0   # 0x2dfc
        LD_LOCAL         R6, 168   # 0x2e00
        C_OR             R3, R4   # 0x2e04
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2e06
        BRA_PRED         4, L2dc2   # 0x2e0a
        C_BRA            L2e58   # 0x2e0e
L2e10:  LD_LOCAL         R7, 180   # 0x2e10
L2e14:  LD_GLOBAL_IDX    R3, R11, R12, 0, 8   # 0x2e14
        LD_GLOBAL_IDX    R4, R11, R12, 0, 12   # 0x2e18
        SHRI             R5, R3, 16   # 0x2e1c
        SHLI             R4, R4, 16   # 0x2e20
        C_AND            R3, R0   # 0x2e24
        C_OR             R4, R5   # 0x2e26
        SZ_GLOBAL_LD_U8  R3, R4, R3, 0, 0   # 0x2e28
        SETP_EQ_NP       P0, R0, R3, R7   # 0x2e2c
        BRA_PRED         0, L2e60   # 0x2e30
        LD_GLOBAL_IDX    R3, R11, R12, 0, 0   # 0x2e34
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2e38
        SHLI             R6, R4, 16   # 0x2e3c
        C_AND            R4, R0   # 0x2e40
        SHRI             R5, R3, 16   # 0x2e42
        AND              R12, R3, R0, R0   # 0x2e46
        C_OR             R3, R4   # 0x2e4a
        OR               R11, R6, R5, R0   # 0x2e4c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2e50
        BRA_PRED         0, L2e14   # 0x2e54
L2e58:  MOVI             R11, 0   # 0x2e58
        MOVI             R12, 0   # 0x2e5c
L2e60:  SHLI             R4, R11, 16   # 0x2e60
        SHRI             R6, R11, 16   # 0x2e64
        SHRI             R3, R1, 16   # 0x2e68
        SHLI             R2, R2, 16   # 0x2e6c
        ADD              R5, R4, R12, R0   # 0x2e70
        OR               R7, R4, R12, R0   # 0x2e74
        C_AND            R4, R12   # 0x2e78
        C_ANDN           R7, R5   # 0x2e7a
        C_OR             R4, R7   # 0x2e7c
        SHRI             R4, R4, 31   # 0x2e7e
        C_ADD            R4, R6   # 0x2e82
        C_OR             R4, R5   # 0x2e84
        SETP_NE_NPI      P0, R0, R4, 0   # 0x2e86
        BRA_PRED         0, L2eb2   # 0x2e8a
        LD_LOCAL         R5, 148   # 0x2e8e
        LD_LOCAL         R6, 152   # 0x2e92
        LD_GLOBAL_IDX    R4, R5, R6, 0, 0   # 0x2e96
        LD_GLOBAL_IDX    R5, R5, R6, 0, 4   # 0x2e9a
        SHRI             R6, R4, 16   # 0x2e9e
        SHLI             R5, R5, 16   # 0x2ea2
        OR               R11, R5, R6, R0   # 0x2ea6
        MOVI             R5, 65535   # 0x2eaa
        AND              R12, R4, R5, R0   # 0x2eae
L2eb2:  C_OR             R2, R3   # 0x2eb2
        ST_LOCAL         R2, 100   # 0x2eb4
        C_AND            R0, R1   # 0x2eb8
        ST_LOCAL         R0, 104   # 0x2eba
        SHLI             R0, R11, 16   # 0x2ebe
        SHRI             R2, R11, 16   # 0x2ec2
        ADD              R1, R0, R12, R0   # 0x2ec6
        OR               R3, R0, R12, R0   # 0x2eca
        C_AND            R0, R12   # 0x2ece
        C_ANDN           R3, R1   # 0x2ed0
        C_OR             R0, R3   # 0x2ed2
        SHRI             R0, R0, 31   # 0x2ed4
        C_ADD            R0, R2   # 0x2ed8
        C_OR             R0, R1   # 0x2eda
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x2edc
        BRA_PRED         0, L2f4a   # 0x2ee0
        LD_LOCAL         R1, 148   # 0x2ee4
        LD_LOCAL         R2, 152   # 0x2ee8
        MOVI             R13, 65535   # 0x2eec
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x2ef0
        LD_GLOBAL_IDX    R1, R1, R2, 0, 12   # 0x2ef4
        SHRI             R2, R0, 16   # 0x2ef8
        SHLI             R1, R1, 16   # 0x2efc
        C_AND            R0, R13   # 0x2f00
        C_OR             R1, R2   # 0x2f02
        SZ_GLOBAL_LD_S16 R10, R1, R0, 0, 0   # 0x2f04
        LD_LOCAL         R1, 172   # 0x2f08
L2f0c:  AND              R2, R1, R13, R0   # 0x2f0c
        C_MOV            R1, R10   # 0x2f10
        CALL             R14, 128009   # 0x2f12
        MOVI             R15, 2   # 0x2f16
        LD_GLOBAL        R15, R15, 24   # 0x2f1a
        SRD              R3, 3   # 0x2f1e
        LD_GLOBAL_IDX    R0, R11, R12, 0, 0   # 0x2f20
        LD_GLOBAL_IDX    R4, R11, R12, 0, 4   # 0x2f24
        C_ADD            R15, R3   # 0x2f28
        SHRI             R2, R0, 16   # 0x2f2a
        SHLI             R3, R4, 16   # 0x2f2e
        AND              R12, R0, R13, R0   # 0x2f32
        OR               R11, R3, R2, R0   # 0x2f36
        AND              R2, R4, R13, R0   # 0x2f3a
        C_OR             R0, R2   # 0x2f3e
        SETP_NE_NPI      P0, R0, R0, 0   # 0x2f40
        BRA_PRED         0, L2f0c   # 0x2f44
        C_BRA            L2f4e   # 0x2f48
L2f4a:  LD_LOCAL         R1, 172   # 0x2f4a
L2f4e:  ST_LOCAL         R1, 172   # 0x2f4e
        MOVI             R14, 1   # 0x2f52
        LD_LOCAL         R0, 148   # 0x2f56
        LD_LOCAL         R2, 152   # 0x2f5a
        LD_GLOBAL_IDX    R1, R0, R2, 0, 0   # 0x2f5e
        LD_GLOBAL_IDX    R0, R0, R2, 0, 4   # 0x2f62
        SHRI             R2, R1, 16   # 0x2f66
        SHLI             R0, R0, 16   # 0x2f6a
        C_OR             R2, R0   # 0x2f6e
        MOVI             R0, 65535   # 0x2f70
        C_AND            R1, R0   # 0x2f74
        LD_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2f76
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 12   # 0x2f7a
        ST_GLOBAL_IDX    R3, R8, R9, 0, 8   # 0x2f7e
        ST_GLOBAL_IDX    R4, R8, R9, 0, 12   # 0x2f82
        LD_LOCAL         R0, 100   # 0x2f86
        LD_LOCAL         R4, 104   # 0x2f8a
        SHLI             R3, R0, 16   # 0x2f8e
        C_OR             R3, R4   # 0x2f92
        SHRI             R4, R0, 16   # 0x2f94
        MOVI             R0, 0   # 0x2f98
        ST_GLOBAL_IDX    R3, R2, R1, 0, 8   # 0x2f9c
        ST_GLOBAL_IDX    R4, R2, R1, 0, 12   # 0x2fa0
        LD_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2fa4
        SZ_GLOBAL_LD_U16 R4, R2, R1, 0, 4   # 0x2fa8
        ST_GLOBAL_IDX    R3, R8, R9, 0, 0   # 0x2fac
        SHLI             R3, R8, 16   # 0x2fb0
        ST_GLOBAL_IDX    R4, R8, R9, 0, 4   # 0x2fb4
        SHRI             R4, R8, 16   # 0x2fb8
        C_OR             R3, R9   # 0x2fbc
        ST_GLOBAL_IDX    R3, R2, R1, 0, 0   # 0x2fbe
        ST_GLOBAL_IDX    R4, R2, R1, 0, 4   # 0x2fc2
L2fc6:  LD_LOCAL         R9, 148   # 0x2fc6
        LD_LOCAL         R8, 152   # 0x2fca
        MOVI             R3, 0   # 0x2fce
        ST_LOCAL         R3, 148   # 0x2fd2
        MOVI             R11, 0   # 0x2fd6
        MOVI             R1, 0   # 0x2fda
        MOVI             R2, 0   # 0x2fde
        ST_LOCAL         R3, 152   # 0x2fe2
        ST_LOCAL         R14, 104   # 0x2fe6
L2fea:  SETP_LT_NPI      P0, R0, R14, 1   # 0x2fea
        BRA_PRED         0, L3034   # 0x2fee
        C_MOV            R10, R9   # 0x2ff2
        MOVI             R3, 0   # 0x2ff4
        MOVI             R6, 65535   # 0x2ff8
        C_MOV            R13, R8   # 0x2ffc
L2ffe:  LD_GLOBAL_IDX    R4, R10, R13, 0, 0   # 0x2ffe
        LD_GLOBAL_IDX    R5, R10, R13, 0, 4   # 0x3002
        C_AND            R6, R5   # 0x3006
        C_OR             R6, R4   # 0x3008
        SETP_NE_NPI      P0, R0, R6, 0   # 0x300a
        BRA_PRED         4, L303e   # 0x300e
        SHRI             R6, R4, 16   # 0x3012
        SHLI             R5, R5, 16   # 0x3016
        C_ADDI           R3, 1   # 0x301a
        OR               R10, R5, R6, R0   # 0x301c
        MOVI             R6, 65535   # 0x3020
        AND              R13, R4, R6, R0   # 0x3024
        SETP_EQ_NP       P0, R0, R14, R3   # 0x3028
        BRA_PRED         4, L2ffe   # 0x302c
        C_MOV            R7, R14   # 0x3030
        C_BRA            L304a   # 0x3032
L3034:  MOVI             R7, 0   # 0x3034
        C_MOV            R10, R9   # 0x3038
        C_MOV            R13, R8   # 0x303a
        C_BRA            L304a   # 0x303c
L303e:  ADDI             R7, R3, 1   # 0x303e
        MOVI             R10, 0   # 0x3042
        MOVI             R13, 0   # 0x3046
L304a:  ADDI             R3, R11, 1   # 0x304a
        ST_LOCAL         R11, 108   # 0x304e
        ST_LOCAL         R3, 100   # 0x3052
        C_MOV            R5, R9   # 0x3056
        C_MOV            R6, R8   # 0x3058
L305a:  C_MOV            R12, R5   # 0x305a
        C_MOV            R11, R6   # 0x305c
        C_MOV            R9, R10   # 0x305e
        C_MOV            R8, R13   # 0x3060
L3062:  SETP_LT_NP       P0, R0, R0, R7   # 0x3062
        MOVI             R13, 65535   # 0x3066
        BRA_PRED         0, L309c   # 0x306a
        SETP_LT_NPI      P0, R0, R14, 1   # 0x306e
        SHLI             R3, R9, 16   # 0x3072
        SHRI             R5, R9, 16   # 0x3076
        ADD              R4, R3, R8, R0   # 0x307a
        OR               R6, R3, R8, R0   # 0x307e
        C_AND            R3, R8   # 0x3082
        C_ANDN           R6, R4   # 0x3084
        C_OR             R3, R6   # 0x3086
        SHRI             R3, R3, 31   # 0x3088
        C_ADD            R3, R5   # 0x308c
        C_OR             R3, R4   # 0x308e
        BRA_PRED         0, L31f2   # 0x3090
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3094
        BRA_PRED         0, L31f2   # 0x3098
L309c:  SETP_NE_NPI      P0, R0, R7, 0   # 0x309c
        BRA_PRED         4, L315c   # 0x30a0
        SETP_EQ_NPI      P0, R0, R14, 0   # 0x30a4
        BRA_PRED         0, L3138   # 0x30a8
        SHLI             R3, R9, 16   # 0x30ac
        SHRI             R5, R9, 16   # 0x30b0
        ADD              R4, R3, R8, R0   # 0x30b4
        OR               R6, R3, R8, R0   # 0x30b8
        C_AND            R3, R8   # 0x30bc
        C_ANDN           R6, R4   # 0x30be
        C_OR             R3, R6   # 0x30c0
        SHRI             R3, R3, 31   # 0x30c2
        C_ADD            R3, R5   # 0x30c6
        C_OR             R3, R4   # 0x30c8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x30ca
        BRA_PRED         4, L3138   # 0x30ce
        LD_GLOBAL_IDX    R3, R12, R11, 0, 8   # 0x30d2
        LD_GLOBAL_IDX    R4, R12, R11, 0, 12   # 0x30d6
        SHRI             R5, R3, 16   # 0x30da
        SHLI             R4, R4, 16   # 0x30de
        C_AND            R3, R13   # 0x30e2
        C_OR             R4, R5   # 0x30e4
        LD_GLOBAL_IDX    R5, R9, R8, 0, 8   # 0x30e6
        LD_GLOBAL_IDX    R6, R9, R8, 0, 12   # 0x30ea
        SHRI             R10, R5, 16   # 0x30ee
        SHLI             R6, R6, 16   # 0x30f2
        C_AND            R5, R13   # 0x30f6
        C_OR             R6, R10   # 0x30f8
        SZ_GLOBAL_LD_U8  R10, R4, R3, 0, 1   # 0x30fa
        SZ_GLOBAL_ST_8   R10, R4, R3, 0, 0   # 0x30fe
        SZ_GLOBAL_LD_U8  R10, R6, R5, 0, 1   # 0x3102
        SZ_GLOBAL_ST_8   R10, R6, R5, 0, 0   # 0x3106
        SZ_GLOBAL_LD_U16 R3, R4, R3, 0, 2   # 0x310a
        SZ_GLOBAL_LD_U16 R4, R6, R5, 0, 2   # 0x310e
        SHLI             R3, R3, 16   # 0x3112
        SHLI             R4, R4, 16   # 0x3116
        SRAI             R3, R3, 16   # 0x311a
        SRAI             R4, R4, 16   # 0x311e
        SETP_LT_NP       P0, R0, R4, R3   # 0x3122
        BRA_PRED         4, L3138   # 0x3126
        LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x312a
        LD_GLOBAL_IDX    R4, R9, R8, 0, 4   # 0x312e
        ADDI             R14, R14, -1   # 0x3132
        C_BRA            L316c   # 0x3136
L3138:  LD_GLOBAL_IDX    R3, R12, R11, 0, 0   # 0x3138
        LD_GLOBAL_IDX    R4, R12, R11, 0, 4   # 0x313c
        ADDI             R7, R7, -1   # 0x3140
        C_MOV            R10, R9   # 0x3144
        SHRI             R5, R3, 16   # 0x3146
        SHLI             R4, R4, 16   # 0x314a
        AND              R6, R3, R13, R0   # 0x314e
        C_MOV            R13, R8   # 0x3152
        C_MOV            R3, R12   # 0x3154
        C_OR             R5, R4   # 0x3156
        C_MOV            R4, R11   # 0x3158
        C_BRA            L3188   # 0x315a
L315c:  LD_GLOBAL_IDX    R3, R9, R8, 0, 0   # 0x315c
        LD_GLOBAL_IDX    R4, R9, R8, 0, 4   # 0x3160
        ADDI             R14, R14, -1   # 0x3164
        MOVI             R7, 0   # 0x3168
L316c:  SHRI             R5, R3, 16   # 0x316c
        SHLI             R4, R4, 16   # 0x3170
        OR               R10, R4, R5, R0   # 0x3174
        MOVI             R4, 65535   # 0x3178
        AND              R13, R3, R4, R0   # 0x317c
        C_MOV            R5, R12   # 0x3180
        C_MOV            R6, R11   # 0x3182
        C_MOV            R3, R9   # 0x3184
        C_MOV            R4, R8   # 0x3186
L3188:  SHLI             R8, R1, 16   # 0x3188
        SHRI             R11, R1, 16   # 0x318c
        ADD              R9, R8, R2, R0   # 0x3190
        OR               R12, R8, R2, R0   # 0x3194
        C_AND            R8, R2   # 0x3198
        C_ANDN           R12, R9   # 0x319a
        C_OR             R8, R12   # 0x319c
        SHRI             R8, R8, 31   # 0x319e
        C_ADD            R8, R11   # 0x31a2
        C_OR             R8, R9   # 0x31a4
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x31a6
        BRA_PRED         0, L31e2   # 0x31aa
        SHLI             R8, R3, 16   # 0x31ae
        SHRI             R11, R3, 16   # 0x31b2
        ADD              R9, R8, R4, R0   # 0x31b6
        OR               R12, R8, R4, R0   # 0x31ba
        C_AND            R8, R4   # 0x31be
        ST_GLOBAL_IDX    R9, R1, R2, 0, 0   # 0x31c0
        C_ANDN           R12, R9   # 0x31c4
        C_OR             R8, R12   # 0x31c6
        SHRI             R8, R8, 31   # 0x31c8
        C_ADD            R8, R11   # 0x31cc
        ST_GLOBAL_IDX    R8, R1, R2, 0, 4   # 0x31ce
        C_MOV            R12, R5   # 0x31d2
        C_MOV            R11, R6   # 0x31d4
        C_MOV            R9, R10   # 0x31d6
        C_MOV            R8, R13   # 0x31d8
        C_MOV            R1, R3   # 0x31da
        C_MOV            R2, R4   # 0x31dc
        BRA              L3062   # 0x31de
L31e2:  ST_LOCAL         R3, 148   # 0x31e2
        ST_LOCAL         R4, 152   # 0x31e6
        C_MOV            R1, R3   # 0x31ea
        C_MOV            R2, R4   # 0x31ec
        BRA              L305a   # 0x31ee
L31f2:  SETP_EQ_NPI      P0, R0, R3, 0   # 0x31f2
        LD_LOCAL         R14, 104   # 0x31f6
        LD_LOCAL         R11, 100   # 0x31fa
        BRA_PRED         4, L2fea   # 0x31fe
        MOVI             R3, 0   # 0x3202
        C_SHLI           R14, 1   # 0x3206
        ST_GLOBAL_IDX    R3, R1, R2, 0, 0   # 0x3208
        ST_GLOBAL_IDX    R3, R1, R2, 0, 4   # 0x320c
        MOVI             R0, 0   # 0x3210
        LD_LOCAL         R1, 108   # 0x3214
        SETP_NE_NPI      P0, R0, R1, 0   # 0x3218
        BRA_PRED         0, L2fc6   # 0x321c
        LD_LOCAL         R3, 148   # 0x3220
        LD_LOCAL         R4, 152   # 0x3224
        MOVI             R8, 65535   # 0x3228
        LD_GLOBAL_IDX    R0, R3, R4, 0, 0   # 0x322c
        LD_GLOBAL_IDX    R1, R3, R4, 0, 4   # 0x3230
        AND              R2, R1, R8, R0   # 0x3234
        C_OR             R2, R0   # 0x3238
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x323a
        BRA_PRED         0, L32ac   # 0x323e
        SHRI             R2, R0, 16   # 0x3242
        SHLI             R1, R1, 16   # 0x3246
        AND              R11, R0, R8, R0   # 0x324a
        LD_GLOBAL_IDX    R0, R3, R4, 0, 8   # 0x324e
        OR               R9, R1, R2, R0   # 0x3252
        LD_GLOBAL_IDX    R1, R3, R4, 0, 12   # 0x3256
        SHRI             R2, R0, 16   # 0x325a
        C_AND            R0, R8   # 0x325e
        SHLI             R1, R1, 16   # 0x3260
        C_OR             R1, R2   # 0x3264
        SZ_GLOBAL_LD_S16 R10, R1, R0, 0, 0   # 0x3266
        LD_LOCAL         R1, 172   # 0x326a
L326e:  AND              R2, R1, R8, R0   # 0x326e
        C_MOV            R1, R10   # 0x3272
        CALL             R14, 127576   # 0x3274
        MOVI             R15, 2   # 0x3278
        LD_GLOBAL        R15, R15, 24   # 0x327c
        SRD              R3, 3   # 0x3280
        LD_GLOBAL_IDX    R0, R9, R11, 0, 0   # 0x3282
        LD_GLOBAL_IDX    R4, R9, R11, 0, 4   # 0x3286
        C_ADD            R15, R3   # 0x328a
        SHRI             R2, R0, 16   # 0x328c
        SHLI             R3, R4, 16   # 0x3290
        AND              R11, R0, R8, R0   # 0x3294
        OR               R9, R3, R2, R0   # 0x3298
        AND              R2, R4, R8, R0   # 0x329c
        C_OR             R0, R2   # 0x32a0
        SETP_NE_NPI      P0, R0, R0, 0   # 0x32a2
        BRA_PRED         0, L326e   # 0x32a6
        C_BRA            L32b0   # 0x32aa
L32ac:  LD_LOCAL         R1, 172   # 0x32ac
L32b0:  LD_LOCAL         R14, 176   # 0x32b0
        LD_LOCAL         R13, 204   # 0x32b4
        LD_LOCAL         R12, 200   # 0x32b8
        LD_LOCAL         R11, 196   # 0x32bc
        LD_LOCAL         R10, 192   # 0x32c0
        LD_LOCAL         R9, 188   # 0x32c4
        LD_LOCAL         R8, 184   # 0x32c8
        C_RET            224   # 0x32cc
        MOVI             R15, 2   # 0x32ce
        LD_GLOBAL        R15, R15, 24   # 0x32d2
        MOVI             R0, 2   # 0x32d6
        SRD              R14, 3   # 0x32da
        LD_GLOBAL        R5, R0, 32   # 0x32dc
        LD_GLOBAL        R1, R0, 36   # 0x32e0
        LD_GLOBAL        R2, R0, 40   # 0x32e4
        MOVI             R3, 102   # 0x32e8
        ST_LOCAL         R2, 208   # 0x32ec
        C_ADD            R15, R14   # 0x32f0
        SHRI             R6, R5, 16   # 0x32f2
        LD_GLOBAL        R2, R0, 44   # 0x32f6
        ST_LOCAL         R2, 212   # 0x32fa
        MOVI             R2, 0   # 0x32fe
        LD_GLOBAL        R0, R0, 48   # 0x3302
        SRD              R4, 0   # 0x3306
        ST_GLOBAL        R2, R15, 36   # 0x3308
        MOVI             R2, 36   # 0x330c
        C_ADDI           R2, 4   # 0x3310
        SZ_GLOBAL_ST_16  R3, R15, R2, 0, 0   # 0x3312
        ST_GLOBAL        R0, R15, 80   # 0x3316
        MOVI             R0, 7   # 0x331a
        ST_GLOBAL        R0, R15, 84   # 0x331e
        MOVI             R0, 666   # 0x3322
        ST_GLOBAL        R0, R15, 76   # 0x3326
        MOVI             R0, 2000   # 0x332a
        ST_LOCAL         R4, 216   # 0x332e
        C_MOV            R2, R5   # 0x3332
        MADLO            R3, R4, R0, R1   # 0x3334
        SHLI             R0, R5, 16   # 0x3338
        ST_LOCAL         R2, 224   # 0x333c
        ADD              R1, R0, R3, R0   # 0x3340
        OR               R4, R0, R3, R0   # 0x3344
        AND              R5, R0, R3, R0   # 0x3348
        C_ANDN           R4, R1   # 0x334c
        ST_GLOBAL        R1, R15, 44   # 0x334e
        C_OR             R4, R5   # 0x3352
        ADDI             R5, R3, 666   # 0x3354
        SHRI             R4, R4, 31   # 0x3358
        C_ADD            R4, R6   # 0x335c
        ST_GLOBAL        R4, R15, 48   # 0x335e
        ST_GLOBAL        R1, R15, 52   # 0x3362
        ST_GLOBAL        R4, R15, 56   # 0x3366
        ADD              R1, R0, R5, R0   # 0x336a
        OR               R4, R0, R5, R0   # 0x336e
        ST_LOCAL         R5, 220   # 0x3372
        C_AND            R5, R0   # 0x3376
        C_ANDN           R4, R1   # 0x3378
        ST_GLOBAL        R1, R15, 60   # 0x337a
        ADDI             R1, R3, 1332   # 0x337e
        C_OR             R4, R5   # 0x3382
        OR               R5, R0, R1, R0   # 0x3384
        SHRI             R4, R4, 31   # 0x3388
        C_ADD            R4, R6   # 0x338c
        ST_GLOBAL        R4, R15, 64   # 0x338e
        ADD              R4, R0, R1, R0   # 0x3392
        C_AND            R0, R1   # 0x3396
        MOVI             R1, 666   # 0x3398
        C_ANDN           R5, R4   # 0x339c
        ST_GLOBAL        R4, R15, 68   # 0x339e
        MOVI             R4, 0   # 0x33a2
        C_OR             R0, R5   # 0x33a6
        SHRI             R0, R0, 31   # 0x33a8
        C_ADD            R0, R6   # 0x33ac
        ST_GLOBAL        R0, R15, 72   # 0x33ae
        CALL             R14, 124453   # 0x33b2
        MOVI             R15, 2   # 0x33b6
        LD_GLOBAL        R15, R15, 24   # 0x33ba
        SRD              R3, 3   # 0x33be
        C_MOV            R0, R1   # 0x33c0
        MOVI             R1, 666   # 0x33c2
        C_ADD            R15, R3   # 0x33c6
        SHLI             R3, R0, 16   # 0x33c8
        SHRI             R0, R0, 16   # 0x33cc
        ADD              R4, R3, R2, R0   # 0x33d0
        OR               R6, R3, R2, R0   # 0x33d4
        C_MOV            R5, R15   # 0x33d8
        C_AND            R2, R3   # 0x33da
        ST_GLOBAL        R4, R15, 92   # 0x33dc
        ANDN             R4, R6, R4, R0   # 0x33e0
        C_OR             R2, R4   # 0x33e4
        MOVI             R4, 0   # 0x33e6
        SHRI             R2, R2, 31   # 0x33ea
        C_ADD            R0, R2   # 0x33ee
        ST_GLOBAL        R0, R15, 96   # 0x33f0
        MOVI             R0, 36   # 0x33f4
        LD_LOCAL         R2, 224   # 0x33f8
        LD_LOCAL         R3, 220   # 0x33fc
        ADDI             R6, R0, 64   # 0x3400
        CALL             R14, 125428   # 0x3404
        MOVI             R15, 2   # 0x3408
        LD_GLOBAL        R15, R15, 24   # 0x340c
        SRD              R3, 3   # 0x3410
        C_ADD            R15, R3   # 0x3412
        LD_GLOBAL        R1, R15, 76   # 0x3414
        LD_GLOBAL        R0, R15, 68   # 0x3418
        LD_GLOBAL        R2, R15, 72   # 0x341c
        SHRI             R3, R0, 16   # 0x3420
        SHLI             R2, R2, 16   # 0x3424
        C_OR             R3, R2   # 0x3428
        MOVI             R2, 65535   # 0x342a
        AND              R4, R0, R2, R0   # 0x342e
        MOVI             R0, 36   # 0x3432
        SZ_GLOBAL_LD_U16 R2, R15, R0, 0, 0   # 0x3436
        CALL             R14, 125733   # 0x343a
        MOVI             R15, 2   # 0x343e
        LD_GLOBAL        R15, R15, 24   # 0x3442
        SRD              R3, 3   # 0x3446
        MOVI             R5, 0   # 0x3448
        MOVI             R2, 0   # 0x344c
        MOVI             R1, 0   # 0x3450
        C_ADD            R15, R3   # 0x3454
        ST_GLOBAL        R5, R15, 132   # 0x3456
        ST_GLOBAL        R5, R15, 136   # 0x345a
        LD_GLOBAL        R0, R15, 80   # 0x345e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3462
        MOVI             R0, 0   # 0x3466
        BRA_PRED         0, L35a4   # 0x346a
        C_MOV            R1, R15   # 0x346e
        MOVI             R2, 36   # 0x3470
        MOVI             R3, 1   # 0x3474
        MOVI             R8, 1   # 0x3478
        CALL             R14, 129072   # 0x347c
        MOVI             R15, 2   # 0x3480
        LD_GLOBAL        R15, R15, 24   # 0x3484
        SRD              R3, 3   # 0x3488
        MOVI             R10, 36   # 0x348a
        ADDI             R9, R10, 96   # 0x348e
        MOVI             R11, 65535   # 0x3492
        C_AND            R1, R11   # 0x3496
        C_ADD            R15, R3   # 0x3498
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x349a
        CALL             R14, 128847   # 0x349e
        MOVI             R15, 2   # 0x34a2
        LD_GLOBAL        R15, R15, 24   # 0x34a6
        SRD              R3, 3   # 0x34aa
        C_MOV            R0, R1   # 0x34ac
        MOVI             R2, 36   # 0x34ae
        C_ADD            R15, R3   # 0x34b2
        MOVI             R3, 65535   # 0x34b4
        C_MOV            R1, R15   # 0x34b8
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x34ba
        CALL             R14, 129039   # 0x34be
        MOVI             R15, 2   # 0x34c2
        C_AND            R1, R11   # 0x34c6
        LD_GLOBAL        R15, R15, 24   # 0x34c8
        SRD              R3, 3   # 0x34cc
        C_ADD            R15, R3   # 0x34ce
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x34d0
        CALL             R14, 128820   # 0x34d4
        MOVI             R15, 2   # 0x34d8
        LD_GLOBAL        R15, R15, 24   # 0x34dc
        SRD              R3, 3   # 0x34e0
        C_MOV            R0, R1   # 0x34e2
        ADDI             R1, R10, 98   # 0x34e4
        C_ADD            R15, R3   # 0x34e8
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x34ea
        SZ_GLOBAL_ST_16  R0, R15, R1, 0, 0   # 0x34ee
        LD_GLOBAL        R1, R15, 80   # 0x34f2
        SETP_LT_U_NPI    P0, R0, R1, 2   # 0x34f6
        C_MOV            R1, R0   # 0x34fa
        BRA_PRED         0, L3590   # 0x34fc
        MOVI             R0, 36   # 0x3500
        ADDI             R9, R0, 96   # 0x3504
        MOVI             R10, 65535   # 0x3508
L350c:  C_MOV            R1, R15   # 0x350c
        MOVI             R2, 36   # 0x350e
        MOVI             R3, 1   # 0x3512
        CALL             R14, 128995   # 0x3516
        MOVI             R15, 2   # 0x351a
        C_AND            R1, R10   # 0x351e
        LD_GLOBAL        R15, R15, 24   # 0x3520
        SRD              R3, 3   # 0x3524
        C_ADD            R15, R3   # 0x3526
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x3528
        CALL             R14, 128776   # 0x352c
        MOVI             R15, 2   # 0x3530
        LD_GLOBAL        R15, R15, 24   # 0x3534
        SRD              R3, 3   # 0x3538
        C_MOV            R0, R1   # 0x353a
        MOVI             R2, 36   # 0x353c
        C_ADD            R15, R3   # 0x3540
        MOVI             R3, 65535   # 0x3542
        C_MOV            R1, R15   # 0x3546
        SZ_GLOBAL_ST_16  R0, R15, R9, 0, 0   # 0x3548
        CALL             R14, 128968   # 0x354c
        MOVI             R15, 2   # 0x3550
        C_AND            R1, R10   # 0x3554
        LD_GLOBAL        R15, R15, 24   # 0x3556
        SRD              R3, 3   # 0x355a
        C_ADD            R15, R3   # 0x355c
        SZ_GLOBAL_LD_U16 R2, R15, R9, 0, 0   # 0x355e
        CALL             R14, 128749   # 0x3562
        MOVI             R15, 2   # 0x3566
        C_ADDI           R8, 1   # 0x356a
        LD_GLOBAL        R15, R15, 24   # 0x356c
        SRD              R3, 3   # 0x3570
        C_ADD            R15, R3   # 0x3572
        SZ_GLOBAL_ST_16  R1, R15, R9, 0, 0   # 0x3574
        LD_GLOBAL        R0, R15, 80   # 0x3578
        SETP_LT_U_NP     P0, R0, R8, R0   # 0x357c
        BRA_PRED         0, L350c   # 0x3580
        MOVI             R0, 36   # 0x3584
        ADDI             R0, R0, 98   # 0x3588
        SZ_GLOBAL_LD_U16 R0, R15, R0, 0, 0   # 0x358c
L3590:  MOVI             R3, 36   # 0x3590
        ADDI             R2, R3, 100   # 0x3594
        ADDI             R3, R3, 102   # 0x3598
        SZ_GLOBAL_LD_U16 R2, R15, R2, 0, 0   # 0x359c
        SZ_GLOBAL_LD_U16 R5, R15, R3, 0, 0   # 0x35a0
L35a4:  LD_LOCAL         R4, 216   # 0x35a4
        LD_LOCAL         R3, 212   # 0x35a8
        C_SHLI           R4, 3   # 0x35ac
        C_ADD            R3, R4   # 0x35ae
        LD_LOCAL         R4, 208   # 0x35b0
        SZ_GLOBAL_ST_16  R1, R4, R3, 0, 0   # 0x35b4
        ADDI             R1, R3, 2   # 0x35b8
        SZ_GLOBAL_ST_16  R0, R4, R1, 0, 0   # 0x35bc
        ADDI             R0, R3, 4   # 0x35c0
        SZ_GLOBAL_ST_16  R2, R4, R0, 0, 0   # 0x35c4
        ADDI             R0, R3, 6   # 0x35c8
        SZ_GLOBAL_ST_16  R5, R4, R0, 0, 0   # 0x35cc
        C_EXIT           0   # 0x35d0
